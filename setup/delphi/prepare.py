"""Build the game-specific RTL/VCL units and compiler copy."""

import csv
import json
from pathlib import Path
import shutil
import subprocess
import tempfile

from . import inputs, linker, update


def program_layout(root, program):
    if program == "engine":
        catalog = json.loads((root / "reference/unit_ownership.json").read_text())
        entries = catalog["startup"]["entries"]
        physical = sorted(entries, key=lambda entry: int(entry["fini"], 16))
        startup = sorted(entries, key=lambda entry: entry["index"])
        return ([entry["unit"] for entry in physical], catalog["modules"],
                [entry["unit"] for entry in startup])

    # The companions store one row per physical unit, with the two
    # independent zero-based ordinals emitted by Delphi's metadata writers.
    with (root / "reference" / f"{program}-units.tsv").open(encoding="ascii") as stream:
        rows = list(csv.DictReader(stream, delimiter="\t"))

    def ordered(column):
        indices = [int(row[column]) for row in rows]
        if sorted(indices) != list(range(len(rows))):
            raise ValueError(f"Invalid {program} {column} order")
        return [row["unit"] for _, row in sorted(zip(indices, rows))]

    package = ordered("package")
    if not package or package[0] != program:
        raise ValueError(f"Expected {program} as package root")
    return [row["unit"] for row in rows], package, ordered("startup")


def prepare_linker(root, compiler, work, destination, *, program="engine"):
    linker_dir = Path(__file__).resolve().parent
    assembly = linker.unit_layout(linker_dir, *program_layout(root, program))
    timestamp = {
        "engine": "0x4d32874f",
        "editor": "0x4d328886",
        "config": "0x4d328697",
        "modman": "0x4d328656",
    }[program]
    assembly += (linker_dir / "build_metadata.s").read_text().replace("DOS_TIMESTAMP", timestamp)
    hooks = [(0x620D6, 0x2A8C4, b"out_pri")]
    if program == "engine":
        assembly += (root / "reference/synedit_ir.s").read_text()
        hooks.append((0x6462A, 0x644B4, b"syn_ir"))
    else:
        assembly += "\n.equ COMPANION,1\n"
    assembly += (root / "reference/search-record-priority.s").read_text()
    staged = work / "linker/DCC32.EXE"
    linker.write_compiler(compiler, staged, assembly, hooks)
    destination.mkdir(exist_ok=True, parents=True)
    staged.with_name("rlink32.dll").replace(destination / "rlink32.dll")
    translator = staged.with_name("lnkdfm70.dll")
    shutil.copy2(compiler.with_name(translator.name), translator)
    translator.replace(destination / translator.name)
    staged.replace(destination / "DCC32.EXE")


def apply_source_patch(source, patch):
    original = source.read_bytes()
    source.write_bytes(original.replace(b"\r\n", b"\n"))
    with patch.open("rb") as changes:
        subprocess.run(["patch", "-f", "-F", "0", source.name], cwd=source.parent,
                       stdin=changes, check=True)
    if b"\r\n" in original:
        source.write_bytes(source.read_bytes().replace(b"\n", b"\r\n"))


def install_overrides(work, base, destination, dcus):
    destination.parent.mkdir(parents=True, exist_ok=True)
    if destination.exists():
        for dcu in dcus:
            dcu.replace(destination / dcu.name)
    else:
        staged = work / destination.parent.name
        shutil.copytree(base, staged)
        for dcu in dcus:
            dcu.replace(staged / dcu.name)
        staged.rename(destination)
    print(f"Prepared {destination}")



def prepare(runner, enterprise_iso=None, professional_iso=None):
    root = inputs.ROOT
    local = inputs.LOCAL / 'toolchains'
    local.mkdir(parents=True, exist_ok=True)
    inputs.enterprise(enterprise_iso)
    release_compiler = inputs.professional(professional_iso)
    update_compiler = update.install_compiler(runner)
    update.install_libraries(runner)
    win = update.windows_path
    base = update.TARGET / 'lib'
    with tempfile.TemporaryDirectory(dir=local) as tmp:
        work = Path(tmp)
        deltas = work / "deltas"
        update.run(inputs.sevenzip(), "e", "-y", "-bso0", str(update.patch_cabinet()),
                  "Graphics.pas", "System.pas", "-o" + str(deltas))
        update.prepare_patch_reader(work, runner)
        system_sources = inputs.case_path(inputs.STOCK, "source", "rtl", "sys")
        overrides = work / "overrides"
        overrides.mkdir()
        search = win(overrides) + ";" + win(base)
        for unit in ("System", "Graphics", "Controls", "Clipbrd"):
            is_system = unit == "System"
            build = work / unit
            build.mkdir()
            source = build / f"{unit}.pas"
            source_dir = system_sources if is_system else inputs.case_path(inputs.STOCK, "source", "vcl")
            origin = inputs.case_path(source_dir, source.name)
            if unit in ("System", "Graphics"):
                update.apply_delta(work, runner, origin, source, [deltas / source.name])
            else:
                shutil.copyfile(origin, source)
            library = "cossacks-rtl" if is_system else "cossacks-vcl"
            apply_source_patch(source, root / "reference" / library / f"{unit}.patch")
            if is_system:
                shutil.copyfile(inputs.case_path(system_sources, "SysInit.pas"), build / "SysInit.pas")
                include = next(p for p in system_sources.iterdir() if p.name.lower() == "getmem.inc")
                shutil.copyfile(include, build / "getmem.inc")
                compiler = update_compiler
                extra = ["-Y", "-I" + win(build)]
            else:
                compiler = release_compiler
                extra = []
            subprocess.run([*runner, str(compiler), "-B", "-Q", "-GD", "-$O+", "-$R-",
                            "-$Q-", "-$B-", "-U" + search, "-R" + win(base),
                            "-N" + win(build), *extra, source.name], cwd=build, check=True)
            (build / f"{unit}.dcu").replace(overrides / f"{unit}.dcu")
        install_overrides(work, base, local / "cossacks/lib", overrides.glob("*.dcu"))
        prepare_linker(root, release_compiler, work, local / "cossacks/bin")
        for program in ("editor", "config", "modman"):
            prepare_linker(root, release_compiler, work, local / program / "bin", program=program)
