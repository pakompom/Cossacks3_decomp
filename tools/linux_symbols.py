"""Inspect FPC 3.0 i386 ELF exports, class layouts and published properties."""

import argparse
import re
import struct
import sys
from collections import defaultdict
from dataclasses import dataclass
from pathlib import Path

from elftools.common.exceptions import ELFError
from elftools.elf.elffile import ELFFile


@dataclass(frozen=True)
class Symbol:
    address: int
    size: int
    name: str
    kind: str

    @property
    def display(self):
        if self.kind != "STT_FUNC":
            return self.name
        owner, sep, suffix = self.name.rpartition("_$$_")
        if not sep or not suffix:
            return self.name
        # Class scopes end in _$_ even when the procedure has no enclosing routine.
        scope = owner.replace("$_$", ".", 1).replace("_$_", ".").rstrip(".")
        name, sep, result = suffix.partition("$$")
        method, *args = name.split("$")
        if len(args) == 1 and re.fullmatch(r"crc[0-9A-Fa-f]{8}", args[0]):
            return f"{scope}.{method} [signature {args[0]}]"
        params = f"({', '.join(args)})" if args else ""
        return f"{scope}.{method}{params}" + (f": {result}" if sep else "")


def short_string(data, offset):
    if offset >= len(data) or offset + 1 + data[offset] > len(data):
        raise ValueError(f"short string exceeds record at +0x{offset:x}")
    end = offset + 1 + data[offset]
    return data[offset + 1 : end].decode("latin-1"), end


class Image:
    def __init__(self, stream):
        elf = ELFFile(stream)
        if (elf.elfclass, elf.little_endian, elf["e_machine"], elf["e_type"]) != (
            32,
            True,
            "EM_386",
            "ET_EXEC",
        ):
            raise ValueError("expected a linked little-endian i386 ELF executable")
        table = elf.get_section_by_name(".dynsym")
        if table is None:
            raise ValueError("missing .dynsym")
        self.segments = [
            (s["p_vaddr"], s.data())
            for s in elf.iter_segments()
            if s["p_type"] == "PT_LOAD"
        ]
        self.symbols = []
        self.by_address = defaultdict(list)
        for entry in table.iter_symbols():
            if entry["st_shndx"] == "SHN_UNDEF":
                continue
            sym = Symbol(
                entry["st_value"],
                entry["st_size"],
                entry.name,
                entry["st_info"]["type"],
            )
            self.symbols.append(sym)
            self.by_address[sym.address].append(sym)
        self.symbols.sort(key=lambda s: (s.address, s.name))

    def read(self, address, size):
        for start, data in self.segments:
            offset = address - start
            if 0 <= offset and offset + size <= len(data):
                return data[offset : offset + size]
        raise ValueError(f"no file-backed mapping for 0x{address:08x} + {size}")

    def string_at(self, address):
        n = self.read(address, 1)[0]
        return self.read(address + 1, n).decode("latin-1")

    def labels(self, address, kind=None):
        labels = [
            s.display
            for s in self.by_address.get(address, ())
            if kind is None or s.kind == kind
        ]
        return " / ".join(sorted(labels)) or f"0x{address:08x}"

    def assembly(self, sym):
        from capstone import CS_ARCH_X86, CS_MODE_32, Cs
        from capstone.x86_const import X86_OP_IMM, X86_OP_MEM

        decoder = Cs(CS_ARCH_X86, CS_MODE_32)
        decoder.detail = True
        end = sym.address
        for ins in decoder.disasm(self.read(sym.address, sym.size), sym.address):
            end = ins.address + ins.size
            labels = []
            for op in ins.operands:
                if op.type == X86_OP_IMM:
                    target = op.imm & 0xFFFFFFFF
                elif op.type == X86_OP_MEM and not (
                    op.mem.base or op.mem.index or op.mem.segment
                ):
                    target = op.mem.disp & 0xFFFFFFFF
                else:
                    continue
                if target in self.by_address:
                    labels.append(self.labels(target))
            comment = "  # " + ", ".join(labels) if labels else ""
            yield f"  {ins.address:08x}  {ins.mnemonic:7} {ins.op_str}{comment}".rstrip()
        if end < sym.address + sym.size:
            yield f"  {end:08x}  (disassembly stopped, {sym.address + sym.size - end} bytes left)"

    def version(self):
        for _, data in self.segments:
            version = re.search(
                rb"FPC [0-9]+\.[0-9]+\.[0-9]+[^\x00\r\n]{0,80}? for i386 - Linux", data
            )
            if version:
                return version[0].decode("ascii")
        return "FPC version unavailable"

    def summary(self):
        funcs = [s for s in self.symbols if s.kind == "STT_FUNC"]
        vmts = sum(s.name.startswith("VMT_$") for s in self.symbols)
        types = sum(s.name.startswith("RTTI_$") for s in self.symbols)
        return (
            f"{self.version()}\n{len(funcs):,} defined function symbols at "
            f"{len({s.address for s in funcs}):,} addresses\n"
            f"{vmts:,} VMT symbols, {types:,} RTTI symbols"
        )

    def slots(self, sym):
        data = self.read(sym.address, sym.size)
        if len(data) < 16 or len(data) % 4:
            raise ValueError(f"unexpected VMT size for {sym.name}")
        words = struct.unpack(f"<{len(data) // 4}I", data)
        if (words[0] + words[1]) & 0xFFFFFFFF or words[-1] != 0:
            raise ValueError(f"invalid instance size or terminator in {sym.name}")
        return words

    def class_info(self, sym):
        words = self.slots(sym)
        # FPC also emits shorter VMTs for old-style Pascal objects.
        if len(words) < 13:
            yield f"{sym.name} at 0x{sym.address:08x}, object size 0x{words[0]:x}"
            return
        name = self.string_at(words[3])
        parent = self.labels(words[2]) if words[2] else "(none)"
        yield f"{name} at 0x{sym.address:08x}, instance size 0x{words[0]:x}, parent {parent}"
        for i in range(12, len(words) - 1):
            target = words[i]
            yield f"  VMT +0x{i * 4:03x}  0x{target:08x}  {self.labels(target, 'STT_FUNC')}"
        if words[7]:
            yield from self.class_properties(sym, words)

    def class_properties(self, vmt, words):
        address = words[7]
        types = [
            s for s in self.by_address.get(address, ()) if s.name.startswith("RTTI_$")
        ]
        if not types:
            yield f"  class RTTI at 0x{address:08x} has no exported extent"
            return
        data = self.read(address, types[0].size)
        if data[0] != 15:  # FPC 3.0 tkClass
            raise ValueError(f"unexpected class RTTI kind at 0x{address:x}")
        name, offset = short_string(data, 1)
        owner, _, total = struct.unpack_from("<IIH", data, offset)
        if owner != vmt.address:
            raise ValueError(f"VMT and class RTTI disagree at 0x{address:x}")
        unit, offset = short_string(data, offset + 10)
        (count,) = struct.unpack_from("<H", data, offset)
        offset += 2
        yield f"  RTTI 0x{address:08x} {unit}.{name}, {count} local properties ({total} including inherited)"
        for _ in range(count):
            prop_type, get, set_, stored, index, default, _, flags = struct.unpack_from(
                "<IIIIiiHB", data, offset
            )
            prop, offset = short_string(data, offset + 27)
            desc = []
            for role, value, shift in (
                ("read", get, 0),
                ("write", set_, 2),
                ("stored", stored, 4),
            ):
                kind = (flags >> shift) & 3
                if kind == 0:
                    detail = f"field +0x{value:x}"
                elif kind == 1:
                    detail = self.labels(value, "STT_FUNC")
                elif kind == 2:
                    if value % 4 or not 48 <= value < (len(words) - 1) * 4:
                        raise ValueError(
                            f"invalid {role} VMT offset 0x{value:x} in {name}.{prop}"
                        )
                    detail = (
                        f"VMT +0x{value:x} {self.labels(words[value // 4], 'STT_FUNC')}"
                    )
                elif shift < 4 and value == 0:
                    continue
                else:
                    detail = str(value)
                desc.append(f"{role} {detail}")
            if flags & 64:
                desc.append(f"index {index}")
            if default != -2147483648:
                desc.append(f"default {default}")
            yield f"    {prop}: {self.string_at(prop_type + 1)}  {', '.join(desc)}"


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument(
        "--binary",
        type=Path,
        default=Path(__file__).resolve().parents[1] / "game/linux/cossacks",
    )
    group = parser.add_mutually_exclusive_group()
    group.add_argument(
        "query", nargs="?", help="case-insensitive name fragment or hexadecimal VA"
    )
    group.add_argument(
        "--class", dest="class_name", help="exact class or Unit.Class for VMT and RTTI"
    )
    parser.add_argument(
        "--asm", action="store_true", help="show i386 instructions and referenced ELF symbols"
    )
    args = parser.parse_args()
    if args.asm and not args.query:
        parser.error("--asm needs a function name or address")
    with args.binary.open("rb") as stream:
        image = Image(stream)
    if args.class_name:
        query = args.class_name.upper()
        matches = [
            s
            for s in image.symbols
            if s.name.startswith("VMT_$")
            and query in (s.name.rsplit("_$$_", 1)[-1], s.name[5:].replace("_$$_", "."))
        ]
        if not matches:
            parser.exit(1, f"No VMT for {args.class_name}\n")
        for sym in matches:
            print("\n".join(image.class_info(sym)))
    elif args.query:
        query = args.query.casefold()
        if query.startswith(("0x", "$")):
            address = int(query.removeprefix("0x").removeprefix("$"), 16)
            matches = [
                s
                for s in image.symbols
                if s.address <= address < s.address + max(1, s.size)
            ]
        else:
            matches = [
                s
                for s in image.symbols
                if query in s.name.casefold() or query in s.display.casefold()
            ]
        if args.asm:
            matches = [sym for sym in matches if sym.kind == "STT_FUNC" and sym.size]
        if not matches:
            parser.exit(1, f"No symbols for {args.query}\n")
        for sym in matches:
            print(f"0x{sym.address:08x} {sym.size:6d}  {sym.display}")
            if args.asm:
                for line in image.assembly(sym):
                    print(line)
    else:
        print(image.summary())


if __name__ == "__main__":
    try:
        main()
    except (ELFError, OSError, ValueError, IndexError, struct.error) as error:
        sys.exit(f"Linux symbol lookup failed: {error}")
