"""Look up script registrations in the Windows and Linux Cossacks 3 executables."""

import argparse
import json
import re
import sys
from collections import Counter, defaultdict
from dataclasses import dataclass
from pathlib import Path

try:
    import capstone
    import pefile
    from capstone import x86_const as x86
    from elftools.common.exceptions import ELFError
    from elftools.elf.elffile import ELFFile
except ModuleNotFoundError as error:
    raise SystemExit("script_callbacks.py requires capstone, pefile and pyelftools") from error


SIGNATURE = re.compile(r"\s*(?:function|procedure)\s+(\w+)\b", re.IGNORECASE | re.ASCII)
ROUTINE = re.compile(r"\{\s*@routine\s+\$([0-9A-Fa-f]+)\s+(\w+)")
DECLARATION = re.compile(r"^\s*(?:function|procedure)\s+(\w+).*?@addr\s+\$([0-9A-Fa-f]+)", re.IGNORECASE)
REGISTER = re.compile(r"\bCreateFunction\s*\(\s*'\s*(?:function|procedure)\b", re.IGNORECASE)
ARGUMENT_REGISTERS = {
    register: group
    for group, registers in enumerate((
        (x86.X86_REG_ECX, x86.X86_REG_CX, x86.X86_REG_CL, x86.X86_REG_CH),
        (x86.X86_REG_EDX, x86.X86_REG_DX, x86.X86_REG_DL, x86.X86_REG_DH),
    ))
    for register in registers
}


class AuditError(ValueError):
    pass


@dataclass(frozen=True)
class Target:
    address: int
    size: int
    symbols: tuple[str, ...]


@dataclass(frozen=True)
class Registration:
    site: int
    signature: str
    public_name: str
    target: Target


@dataclass(frozen=True)
class Comparison:
    unit: str
    windows: Registration | None
    linux: Registration | None

    @property
    def names(self):
        for row in (self.windows, self.linux):
            if row:
                yield row.public_name
                yield f"{self.unit}.{row.public_name}"
                yield from row.target.symbols
                for symbol in row.target.symbols:
                    if "_$$_" in symbol:
                        yield symbol.split("_$$_", 1)[1].split("$", 1)[0]
                    else:
                        yield f"{self.unit}.{symbol}"

    @property
    def addresses(self):
        return tuple(row.target.address if row else None for row in (self.windows, self.linux))


def windows_registrars(source):
    """Use the annotated source to find registrar entry points and Pascal names."""
    for path in sorted(source.glob("XD*Script*.pas")):
        routines = set()
        symbols = {}
        routine = None
        body = []
        for line in path.read_text().splitlines():
            marker = ROUTINE.search(line)
            declaration = DECLARATION.search(line)
            if marker or "@end $" in line:
                if routine and REGISTER.search("\n".join(body)):
                    routines.add(routine)
                body.clear()
                routine = (int(marker[1], 16), marker[2]) if marker else None
            elif routine and not line.lstrip().startswith("//"):
                body.append(line)
            if declaration:
                name, address = declaration.groups()
                symbols[int(address, 16)] = name
        if routine and REGISTER.search("\n".join(body)):
            routines.add(routine)
        for address, name in sorted(routines):
            yield path.stem, address, name, symbols


def elf_registrar_name(unit, routine):
    if unit == "XDMScript":
        return "XDMSCRIPT$_$TXDMSCRIPT_$__$$_REGISTERUNITS"
    return f"{unit.upper()}_$$_{routine.upper()}$TDSUNIT$$BOOLEAN"


def decode_registrations(disasm, read, start, size, vmt_slot, targets):
    """Read the immediate code and AnsiString pointers passed at each virtual call."""
    arguments = [None, None]
    registrations = []
    code = read(start, size)
    if len(code) != size:
        raise AuditError(f"cannot read registrar at 0x{start:08X}")
    for instruction in disasm.disasm(code, start):
        operands = instruction.operands
        if instruction.id == x86.X86_INS_CALL:
            operand = operands[0]
            if (operand.type == x86.X86_OP_MEM and operand.mem.disp == vmt_slot
                    and operand.mem.base and not operand.mem.index):
                callback, literal = arguments
                if callback not in targets or literal is None:
                    raise AuditError(f"invalid callback operands at 0x{instruction.address:08X}")
                length_field = read(literal - 4, 4)
                length = int.from_bytes(length_field, "little")
                literal_data = read(literal, length + 1) if 0 < length < 4096 else b""
                if len(literal_data) != length + 1 or literal_data[-1] != 0:
                    raise AuditError(f"invalid signature string at 0x{literal:08X}")
                signature = literal_data[:-1].decode("latin-1")
                match = SIGNATURE.match(signature)
                if not match:
                    raise AuditError(f"invalid script signature at 0x{literal:08X}")
                registrations.append(Registration(instruction.address, signature, match[1], targets[callback]))
            arguments[:] = [None, None]
            continue

        _, written = instruction.regs_access()
        for register in written:
            if register in ARGUMENT_REGISTERS:
                arguments[ARGUMENT_REGISTERS[register]] = None
        if instruction.id == x86.X86_INS_MOV and operands[0].type == x86.X86_OP_REG:
            register = operands[0].reg
            if register in (x86.X86_REG_ECX, x86.X86_REG_EDX) and operands[1].type == x86.X86_OP_IMM:
                arguments[ARGUMENT_REGISTERS[register]] = operands[1].imm
    return registrations


def compare_registrations(unit, windows, linux):
    """Join by exact signature, then by unambiguous public name within a registrar."""
    matches = {}
    remaining = set(range(len(linux)))
    for key in (lambda row: row.signature, lambda row: row.public_name.casefold()):
        windows_keys = defaultdict(list)
        linux_keys = defaultdict(list)
        for index, row in enumerate(windows):
            if index not in matches:
                windows_keys[key(row)].append(index)
        for index in sorted(remaining):
            linux_keys[key(linux[index])].append(index)
        for name, win_indices in windows_keys.items():
            lin_indices = linux_keys[name]
            if len(win_indices) == len(lin_indices) == 1:
                matches[win_indices[0]] = lin_indices[0]
                remaining.remove(lin_indices[0])
    return [Comparison(unit, row, linux[matches[i]] if i in matches else None) for i, row in enumerate(windows)] + [
        Comparison(unit, None, linux[index]) for index in sorted(remaining)
    ]


def audit(root, linux_path):
    native = json.loads((root / "reference/native_ranges.json").read_text())["ranges"]
    ranges = {int(address): row["chunks"] for address, row in native.items()}
    win_targets = {
        int(address): Target(int(address), sum(c["end"] - c["start"] for c in row["chunks"]), (row["name"],))
        for address, row in native.items()
    }
    with pefile.PE(str(root / "game/cossacks.exe"), fast_load=True) as pe:
        if pe.FILE_HEADER.Machine != 0x14C:
            raise AuditError("the Windows executable must be a 32-bit x86 PE")
        win_base = pe.OPTIONAL_HEADER.ImageBase
        win_data = pe.get_memory_mapped_image()

    def read_windows(address, size):
        offset = address - win_base
        return win_data[offset:offset + size] if offset >= 0 else b""

    with linux_path.open("rb") as stream:
        elf = ELFFile(stream)
        if elf["e_machine"] != "EM_386" or elf.elfclass != 32 or not elf.little_endian:
            raise AuditError("the Linux executable must be a little-endian 32-bit x86 ELF")
        dynamic = elf.get_section_by_name(".dynsym")
        if dynamic is None:
            raise AuditError("the Linux executable has no .dynsym")
        segments = [(s["p_vaddr"], s.data()) for s in elf.iter_segments() if s["p_type"] == "PT_LOAD"]
        elf_symbols = defaultdict(list)
        elf_functions = {}
        for symbol in dynamic.iter_symbols():
            if symbol["st_info"]["type"] != "STT_FUNC" or symbol["st_shndx"] == "SHN_UNDEF":
                continue
            address, size = symbol["st_value"], symbol["st_size"]
            elf_symbols[address].append(symbol.name)
            elf_functions[symbol.name] = (address, size)

    def read_linux(address, size):
        for base, data in segments:
            if base <= address and address + size <= base + len(data):
                offset = address - base
                return data[offset:offset + size]
        return b""

    lin_targets = {
        address: Target(address, max(elf_functions[symbol][1] for symbol in symbols), tuple(sorted(symbols)))
        for address, symbols in elf_symbols.items()
    }
    disasm = capstone.Cs(capstone.CS_ARCH_X86, capstone.CS_MODE_32)
    disasm.detail = True
    pairs = []
    order_differences = []
    count = 0
    for unit, address, name, symbols in windows_registrars(root / "source/game"):
        if address not in ranges:
            raise AuditError(f"the native index has no registrar at 0x{address:08X}")
        windows = []
        for chunk in ranges[address]:
            start = chunk["start"]
            windows.extend(decode_registrations(disasm, read_windows, start, chunk["end"] - start, 0x30, win_targets))
        if not windows:
            raise AuditError(f"no Windows registrations found for {unit}.{name}")
        for i, row in enumerate(windows):
            target = row.target
            if symbol := symbols.get(target.address):
                windows[i] = Registration(row.site, row.signature, row.public_name,
                                          Target(target.address, target.size, (symbol,)))
        elf_name = elf_registrar_name(unit, name)
        linux = []
        if elf_name in elf_functions:
            start, size = elf_functions[elf_name]
            linux = decode_registrations(disasm, read_linux, start, size, 0x94, lin_targets)
            if not linux:
                raise AuditError(f"no Linux registrations found for {elf_name}")
        if [row.signature for row in windows] != [row.signature for row in linux]:
            order_differences.append(f"{unit}.{name}")
        pairs.extend(compare_registrations(unit, windows, linux))
        count += 1
    if not count:
        raise AuditError("no annotated script registrars found in source/game")
    return pairs, count, order_differences


def fmt(address):
    return f"0x{address:08X}"


def short_name(pair):
    registration = pair.windows or pair.linux
    return f"{pair.unit}.{registration.public_name}"


def display(pair):
    print(short_name(pair))
    same = pair.windows and pair.linux and pair.windows.signature == pair.linux.signature
    if same:
        print(f"  Signature  {pair.windows.signature.strip()}")
    for platform, row in (("Windows", pair.windows), ("Linux", pair.linux)):
        if row is None:
            print(f"  {platform:<7}  No unambiguous registration found")
            continue
        if not same:
            print(f"  {platform:<7}  Signature  {row.signature!r}")
        target = row.target
        symbols = ", ".join(target.symbols)
        print(f"  {platform:<7}  {fmt(target.address)}  {symbols}  ({target.size} bytes, registered at {fmt(row.site)})")


def search(pairs, query):
    query = query.casefold()
    exact = [pair for pair in pairs if any(query == name.casefold() for name in pair.names)]
    if exact:
        return exact
    address = re.fullmatch(r"(?:0x|\$)([0-9a-f]+)|([0-9a-f]{6,8})", query, re.ASCII)
    if address:
        value = int(address[1] or address[2], 16)
        return [pair for pair in pairs if value in pair.addresses]
    return [pair for pair in pairs if any(query in name.casefold() for name in pair.names)]


def display_audit(pairs, count, differences):
    windows = Counter(pair.windows.target.address for pair in pairs if pair.windows)
    linux = Counter(pair.linux.target.address for pair in pairs if pair.linux)
    unchanged = sum(pair.windows.signature == pair.linux.signature for pair in pairs if pair.windows and pair.linux)
    print(f"Inspected {count} registrar routines")
    print(f"Windows  {sum(windows.values()):,} registrations at {len(windows):,} callback addresses")
    print(f"Linux    {sum(linux.values()):,} registrations at {len(linux):,} callback addresses")
    print(f"{unchanged:,} identical signature pairs")
    if differences:
        print("Registrars with differing signature sequences")
        for difference in differences:
            print(f"  {difference}")
    for pair in pairs:
        if not pair.windows or not pair.linux or pair.windows.signature != pair.linux.signature:
            display(pair)
    windows_links = defaultdict(set)
    linux_links = defaultdict(set)
    for pair in pairs:
        win_address, lin_address = pair.addresses
        if win_address is not None and lin_address is not None:
            windows_links[win_address].add(lin_address)
            linux_links[lin_address].add(win_address)
    for platform, links in (("Windows", windows_links), ("Linux", linux_links)):
        for address, counterparts in sorted(links.items()):
            if len(counterparts) > 1:
                formatted = ", ".join(fmt(item) for item in sorted(counterparts))
                print(f"{platform} alias group at {fmt(address)} maps to distinct callbacks at {formatted}")


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("query", nargs="?", help="script name, Pascal or ELF symbol, or hexadecimal callback address")
    parser.add_argument("--project-root", type=Path, default=Path(__file__).resolve().parents[1])
    parser.add_argument("--linux", type=Path, help="Linux ELF path (default game/linux/cossacks under the project root)")
    parser.add_argument("--unit", help="filter lookup by script unit")
    parser.add_argument("--check", action="store_true", help="audit all paired registrations")
    args = parser.parse_args()
    if bool(args.query) == args.check or (args.check and args.unit):
        parser.error("provide a query with an optional --unit, or use --check")
    try:
        pairs, count, differences = audit(args.project_root, args.linux or args.project_root / "game/linux/cossacks")
    except (AuditError, ELFError, OSError, json.JSONDecodeError, pefile.PEFormatError) as error:
        parser.exit(2, f"script_callbacks.py: {error}\n")
    if args.check:
        display_audit(pairs, count, differences)
        return 0
    if args.unit:
        pairs = [pair for pair in pairs if pair.unit.casefold() == args.unit.casefold()]
    matches = search(pairs, args.query)
    if not matches:
        parser.exit(1, f"No callback matched {args.query!r}\n")
    if len({pair.addresses for pair in matches}) > 1:
        print(f"Multiple callbacks matched {args.query!r}. Use an exact name, --unit, or an address.", file=sys.stderr)
        for pair in matches:
            addresses = " / ".join(fmt(address) for address in pair.addresses if address is not None)
            print(f"  {short_name(pair)}  {addresses}", file=sys.stderr)
        return 2
    for pair in matches:
        display(pair)
    return 0


if __name__ == "__main__":
    sys.exit(main())
