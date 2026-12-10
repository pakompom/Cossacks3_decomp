"""Install recovered unit order and compiler hooks into Delphi 7."""

from pathlib import Path
import json
import shutil
import struct
import subprocess

import pefile


def align(value, alignment):
    return (value + alignment - 1) & -alignment


def root_check(name):
    # Only read bytes inside the NUL-terminated module identifier.
    name = name.lower().encode("ascii") + b"\0"
    offset = 0
    check = []
    while offset < len(name):
        size = next(size for size in (4, 2, 1) if size <= len(name) - offset)
        part = name[offset:offset + size]
        operand = {4: "mov edx,", 2: "movzx edx,word ptr ", 1: "movzx edx,byte ptr "}[size]
        fold = bytes(32 if 97 <= char <= 122 else 0 for char in part)
        check.append(f" {operand}[eax+{32 + offset}]")
        if any(fold):
            check.append(f" or edx,{int.from_bytes(fold, 'little')}")
        check.extend((f" cmp edx,{int.from_bytes(part, 'little')}", " jne meta_bad"))
        offset += size
    return "\n".join(check)


def unit_layout(here, names, package, startup):
    if (len(names) != len(set(names)) or len(names) != len(package)
            or set(names) != set(package) or sorted(package) != sorted(startup)):
        raise ValueError("Physical, startup and package orders must identify the same distinct units")
    assembly = (here / "unit_order.s").read_text()
    assembly += "".join(" .asciz " + json.dumps(name) + "\n" for name in names) + " .byte 0\n"
    assembly += (here / "metadata_order.s").read_text().replace("META_COUNT", str(len(package))).replace(
        "CHECK_ROOT", root_check(package[0])
    )
    indices = {name: i for i, name in enumerate(package)}
    assembly += "\npackage_keys:\n" + "".join(f" .long HOOK_RVA+meta_u{i}-start\n" for i in range(len(package)))
    assembly += "init_keys:\n" + "".join(f" .long HOOK_RVA+meta_u{indices[name]}-start\n" for name in startup)
    assembly += "".join(f"meta_u{i}: .asciz " + json.dumps(name) + "\n" for i, name in enumerate(package))
    return assembly


def write_compiler(source, output, assembly, extra_calls=()):
    data = bytearray(source.read_bytes())
    pe = pefile.PE(data=data)
    call_rva = 0x24AD9
    call = pe.get_offset_from_rva(call_rva)
    assert data[call : call + 5] == bytes.fromhex("e8 12 f7 ff ff"), "Expected stock D7 7.0.4.453"
    assert pe.OPTIONAL_HEADER.ImageBase == 0x400000
    rva = align(pe.sections[-1].VirtualAddress + pe.sections[-1].Misc_VirtualSize, pe.OPTIONAL_HEADER.SectionAlignment)
    raw = align(len(data), pe.OPTIONAL_HEADER.FileAlignment)
    output.parent.mkdir(parents=True, exist_ok=True)
    asm = output.parent / "unit_order.s"
    obj = output.parent / "unit_order.obj"
    asm.write_text(assembly.replace("HOOK_RVA", str(rva)))
    subprocess.run(["clang", "-target", "i686-pc-windows-msvc", "-c", str(asm), "-o", str(obj)], check=True)
    coff = obj.read_bytes()
    header = 20 + struct.unpack_from("<H", coff, 16)[0]
    assert coff[header : header + 8].rstrip(b"\0") == b".text"
    assert struct.unpack_from("<H", coff, header + 32)[0] == 0, "Unresolved hook relocation"
    length, pointer = struct.unpack_from("<II", coff, header + 16)
    code = coff[pointer : pointer + length]
    symbol_table, symbol_count = struct.unpack_from("<II", coff, 8)
    calls = [
        (0xFB81, 0xF710, b"meta_ini"),
        (0xFC32, 0xF5F8, b"meta_pkg"),
        *extra_calls,
    ]
    hook_names = {name for _, _, name in calls} | {b"ref_put", b"rs_time"}
    hooks = {}
    for i in range(symbol_count):
        entry = symbol_table + 18 * i
        name = coff[entry : entry + 8].rstrip(b"\0")
        if name in hook_names:
            hooks[name] = struct.unpack_from("<I", coff, entry + 8)[0]
    for _, _, name in extra_calls:
        if name not in hooks:
            raise ValueError(f"Missing compiler hook symbol {name!r}")
    size = align(len(code), pe.OPTIONAL_HEADER.FileAlignment)
    section = pe.sections[-1].get_file_offset() + 40
    assert section + 40 <= pe.sections[0].PointerToRawData
    data[section : section + 40] = struct.pack(
        "<8sIIIIIIHHI", b".lnkord\0", len(code), rva, size, raw, 0, 0, 0, 0, 0x60000020
    )
    struct.pack_into(
        "<H", data, pe.FILE_HEADER.get_field_absolute_offset("NumberOfSections"), pe.FILE_HEADER.NumberOfSections + 1
    )
    for field, value in [
        ("SizeOfImage", align(rva + len(code), pe.OPTIONAL_HEADER.SectionAlignment)),
        ("SizeOfCode", pe.OPTIONAL_HEADER.SizeOfCode + size),
    ]:
        struct.pack_into("<I", data, pe.OPTIONAL_HEADER.get_field_absolute_offset(field), value)
    data[call : call + 5] = b"\xe8" + struct.pack("<i", rva - call_rva - 5)
    for site_rva, original, hook in calls:
        if hook not in hooks:
            continue
        offset = pe.get_offset_from_rva(site_rva)
        assert data[offset : offset + 5] == b"\xe8" + struct.pack("<i", original - site_rva - 5)
        data[offset : offset + 5] = b"\xe8" + struct.pack("<i", rva + hooks[hook] - site_rva - 5)
    if b"ref_put" in hooks:
        site_rva = 0x231D2
        offset = pe.get_offset_from_rva(site_rva)
        assert data[offset : offset + 5] == bytes.fromhex("89 16 83 c6 04")
        data[offset : offset + 5] = b"\xe8" + struct.pack("<i", rva + hooks[b"ref_put"] - site_rva - 5)
    # This callback pointer already carries a HIGHLOW relocation in stock D7.
    callback = pe.get_offset_from_rva(0x29AF6)
    assert struct.unpack_from("<I", data, callback)[0] == 0x4299CC
    assert any(e.type == 3 and e.rva == 0x29AF6 for block in pe.DIRECTORY_ENTRY_BASERELOC for e in block.entries)
    struct.pack_into("<I", data, callback, 0x400000 + rva + hooks[b"rs_time"])
    data.extend(bytes(raw - len(data)))
    data.extend(code)
    data.extend(bytes(size - len(code)))
    output.write_bytes(data)
    shutil.copy2(source.parent / "rlink32.dll", output.parent / "rlink32.dll")
