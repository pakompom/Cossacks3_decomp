"""Apply the official Delphi 7 Update 1 compiler and library deltas."""

from pathlib import Path
import shutil
import struct
import subprocess
import tempfile

from .inputs import ROOT, STOCK, LOCAL, download as fetch, sevenzip

TARGET = LOCAL / 'toolchains/delphi7-update1'
URL = "https://altd.embarcadero.com/devsupport/delphi/d7/update1r2/Delphi_71_Ent_Update_Inline/d7_ent_upd1_1.exe"
# Microsoft's x86 patch API, Windows 10 1607. Wine's implementation rejects
# this valid PA19 delta with ERROR_PATCH_CORRUPT. Loaded beside the helper only.
PATCH_API_URL = "https://msdl.microsoft.com/download/symbols/mspatcha.dll/57898D8Ed000/mspatcha.dll"
PATCHER = """program ApplyUpdate;
{$APPTYPE CONSOLE}
uses Windows, SysUtils;
function ApplyPatchToFileA(Patch, OldFile, NewFile: PAnsiChar; Flags: DWORD): BOOL; stdcall;
  external 'mspatcha.dll' name 'ApplyPatchToFileA';
begin
  if ParamCount <> 3 then Halt(2);
  if not ApplyPatchToFileA(PAnsiChar(ParamStr(1)), PAnsiChar(ParamStr(2)), PAnsiChar(ParamStr(3)), 0) then
  begin
    Writeln('ApplyPatchToFileA error ', GetLastError);
    Halt(1);
  end;
end.
"""


def unpack_patch(data):
    # Verified in this wrapper: $41112B/$411310 describe the overlay records;
    # $4013BF/$4014A4 decode each file using its name and a four-byte key.
    pe = struct.unpack_from("<I", data, 60)[0]
    count = struct.unpack_from("<H", data, pe + 6)[0]
    sections = pe + 24 + struct.unpack_from("<H", data, pe + 20)[0]
    overlay = max(sum(struct.unpack_from("<II", data, sections + i * 40 + 16)) for i in range(count))
    assert data[overlay : overlay + 14] == b"InstallShield\0"
    offset = overlay + 46
    for _ in range(struct.unpack_from("<H", data, overlay + 14)[0]):
        header = data[offset : offset + 312]
        name = header[:260].split(b"\0")[0]
        flags, size = struct.unpack_from("<I4xI", header, 260)
        offset += 312
        body = data[offset : offset + size]
        offset += size
        if name != b"Delphi 7 Update 1 Enterprise.msp":
            continue
        assert flags & 2
        key = bytes(c ^ (19, 53, 134, 7)[i % 4] for i, c in enumerate(name))
        return bytes(~(key[i % len(key)] ^ ((c << 4) | (c >> 4))) & 255 for i, c in enumerate(body))
    raise SystemExit("The official update's MSP payload was not found")


def run(*args):
    subprocess.run(args, cwd=ROOT, check=True)


def windows_path(path):
    return "Z:" + str(path).replace("/", "\\")


def patch_cabinet():
    cabinet = TARGET / "PCW_CAB_Family1"
    if cabinet.is_file():
        return cabinet
    TARGET.mkdir(parents=True, exist_ok=True)
    archive = fetch(URL, TARGET / "update.exe")
    patch = TARGET / "update.msp"
    patch.write_bytes(unpack_patch(archive.read_bytes()))
    run(sevenzip(), "e", "-y", str(patch), cabinet.name, "-o" + str(TARGET))
    return cabinet


def prepare_patch_reader(work, runner):
    import pefile

    runtime = TARGET / "mspatcha-microsoft.dll"
    if not runtime.is_file():
        download = work / runtime.name
        fetch(PATCH_API_URL, download).replace(runtime)
    # Route the patch reader's API-set imports to their kernel32 exports.
    dll = pefile.PE(str(runtime))
    image = bytearray(runtime.read_bytes())
    for entry in dll.DIRECTORY_ENTRY_IMPORT:
        if entry.dll.startswith(b"api-ms-win-core-"):
            start = dll.get_offset_from_rva(entry.struct.Name)
            image[start:start + len(entry.dll)] = b"kernel32.dll".ljust(len(entry.dll), b"\0")
    (work / "mspatcha.dll").write_bytes(image)
    (work / "ApplyUpdate.dpr").write_text(PATCHER)
    subprocess.run([*runner, STOCK / "bin/DCC32.EXE", "-Q", "-U" + windows_path(STOCK / "lib"),
                    "ApplyUpdate.dpr"], cwd=work, check=True)


def apply_delta(work, runner, original, output, candidates):
    # The cabinet carries separate debug and release DCU deltas. The patch API
    # validates the input file and the decompressed output for each candidate.
    for patch in candidates:
        if patch.is_file():
            result = subprocess.run([*runner, "ApplyUpdate.exe", windows_path(patch),
                                     windows_path(original), windows_path(output)],
                                    cwd=work, capture_output=True, check=False)
            if result.returncode == 0:
                return
    raise SystemExit(f"No Update 1 delta applies to {original}")


def install_libraries(runner):
    """Apply the shipped Update 1 DCU deltas to the Enterprise libraries."""
    stock_lib = STOCK / "lib"
    if not (stock_lib / "System.dcu").is_file():
        raise SystemExit("Prepare the Enterprise compiler inputs first")
    base = stock_lib
    destination = TARGET / "lib"
    if all((destination / name).is_file() for name in ("System.dcu", "Forms.dcu", "Controls.dcu")):
        print(f"Delphi 7 libraries are available at {destination}")
        return
    cabinet = patch_cabinet()
    with tempfile.TemporaryDirectory(dir=TARGET) as directory:
        work = Path(directory)
        patches = work / "patches"
        patterns = ["*.dcu", "*.dcu_1"]
        run(sevenzip(), "e", "-y", "-bso0", str(cabinet), *patterns, "-o" + str(patches))
        prepare_patch_reader(work, runner)
        staged = work / "lib"
        staged.mkdir()
        for original in base.iterdir():
            if original.is_file():
                shutil.copy2(original, staged / original.name)

        if not all((patches / name).is_file() for name in ("System.dcu", "Forms.dcu")):
            raise SystemExit("The cabinet does not contain the Update 1 Win32 library deltas")
        for patch in sorted(patches.glob("*.dcu")):
            original = stock_lib / patch.name
            if original.is_file():
                output = work / patch.name
                apply_delta(work, runner, original, output, [patch, patch.with_suffix(".dcu_1")])
                output.replace(staged / patch.name)
        staged.rename(destination)
    print(f"Prepared Delphi 7 libraries at {destination}")



def install_compiler(runner):
    destination = TARGET / 'bin'
    names = ('DCC32.EXE', 'DCC70.DLL', 'rlink32.dll', 'borlndmm.dll')
    if all((destination / name).is_file() for name in names):
        return destination / names[0]
    cabinet = patch_cabinet()
    with tempfile.TemporaryDirectory(dir=TARGET) as temporary:
        work = Path(temporary)
        deltas = work / 'deltas'
        run(sevenzip(), 'e', '-y', '-bso0', str(cabinet), 'DCC32.EXE', 'DCC70.DLL', '-o' + str(deltas))
        prepare_patch_reader(work, runner)
        staged = work / 'bin'
        staged.mkdir()
        for name in names[:2]:
            apply_delta(work, runner, STOCK / 'bin' / name, staged / name, [deltas / name])
        for name in names[2:]:
            shutil.copy2(STOCK / 'bin' / name, staged / name)
        if destination.exists():
            shutil.copytree(staged, destination, dirs_exist_ok=True)
        else:
            staged.rename(destination)
    return destination / names[0]
