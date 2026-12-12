# Development

## Setup

Python 3.11+, Rust 1.90+, Clang, 7-Zip and `patch` are required. The Windows
compiler runs through Wine with 32-bit support. Apple Silicon requires
Rosetta 2 for an x86-64 runner. Delphi uses the `ru_RU.UTF-8` locale.

Ubuntu 24.04, x86-64:

```sh
sudo dpkg --add-architecture i386
sudo apt-get update
sudo apt-get install --no-install-recommends build-essential clang python3 python3-venv p7zip-full patch wine wine32:i386 xvfb xauth locales
sudo locale-gen ru_RU.UTF-8
```

macOS, with Homebrew and the command-line developer tools:

```sh
brew install python rust sevenzip
```

Install Wine separately, initialize [pasmatch](#shared-toolchain), and run
`python3 setup/setup.py`. Setup downloads the official
Delphi 7 Enterprise and Professional media and Update 1, extracts the compiler
and libraries, and prepares the game's four modified RTL/VCL units. It installs
`pefile` in `.local/python`, prepares the compiler hooks and builds pasmatch.

Existing English media can be supplied with
`python3 setup/setup.py --enterprise-iso PATH --professional-iso PATH`. Compiler inputs,
downloads and generated files live under `.local/`; Rust output goes under
`pasmatch/target/`.

The default `compiler.wine = "wine"` uses PATH; `WINE` selects another executable.
The project uses its own `.local/wineprefix`. During compilation, pasmatch maps
the staged FMOD source to its original `D:` path so the embedded assertion
filename matches the target, then restores the previous drive mapping.

## Shared toolchain

[pasmatch](https://github.com/pakompom/pasmatch) is pinned as a submodule in
`pasmatch/`. Clone this project with `--recurse-submodules`, or initialize an
existing checkout with `git submodule update --init`. For local toolchain work,
`PASMATCH_HOME` selects a separate checkout and `PASMATCH_BIN` an already-built
CLI. See the [pasmatch development guide](https://github.com/pakompom/pasmatch/blob/main/docs/development.md)
for building and updating it.

## Build and match

```sh
./pasmatch/pasmatch check
./pasmatch/pasmatch verify
```

`check` validates declarations and recovered bodies. `verify` builds
`.local/build/layout/engine.exe`, checks the whole file against `project.toml`
and writes `.local/verification.json`. It also compares with
`game/cossacks.exe` when present; the pinned checksum is sufficient otherwise.

For function diagnostics, place the GOG executable at `game/cossacks.exe`:

```sh
./pasmatch/pasmatch match --all
./pasmatch/pasmatch match TXPackage.WriteDataToSocket
./pasmatch/pasmatch match 5B41B8
./pasmatch/pasmatch layout
```

`match` compares bodies and references, reporting differing or unresolved
instructions under `.local/match/`. The Windows source comparison verifies
19,427 addressed routines. `layout` audits physical placement, resources and
library contributions. See the [matching guide](https://github.com/pakompom/pasmatch/blob/main/docs/matching.md)
for interpreting evidence and diagnostics.

The compiler worker starts automatically for Wine. Stop it with
`./pasmatch/pasmatch worker stop` after changing compiler inputs or Wine, and run compiler
commands serially. On headless Linux, use `xvfb-run -a ./pasmatch/pasmatch verify`.
The [FPC workflow](fpc.md) builds the same source with the original Linux compiler
and retains object relocations for matching.

`./pasmatch/pasmatch report` shows the last full Windows comparison, or runs one if no
compatible report is saved. Refresh it after edits with `./pasmatch/pasmatch match --all`.
The Linux report is separate, at `.local/fpc/report.json`.

## Windows companions

After [setup](#setup), run `./pasmatch/pasmatch build --program editor` to
build the editor. Substitute `modman` or `config` for the other utilities.
Each build writes its executable to `.local/workers/<name>/build/<name>/`.

To compare a program with its GOG release, put the corresponding original
executable in `game/` (`editor.exe`, `modman.exe` or `config.exe`). Each
command below builds the program and compares it with the original.

```sh
./pasmatch/pasmatch match --program editor --all
./pasmatch/pasmatch match --program modman --all
./pasmatch/pasmatch match --program config --all
```

Read the final `Whole file` line for byte-for-byte agreement. To inspect
a unit without rebuilding, run
`./pasmatch/pasmatch match --program editor --existing frmCapture`.
The [matching guide](https://github.com/pakompom/pasmatch/blob/main/docs/matching.md#named-programs)
explains the routine totals and code coverage.

All three programs share `source/framework/` and `source/game/`. A unit
in `companions/<name>/` takes precedence over a shared unit with the same
name, as with the editor's `WinMain`. The builds define `COMPANION` and
one of `EDITOR`, `MODMAN` or `CONFIG`. ModMan and Config also define
`UTILITY` for their shared differences from the editor and game. These
include file-only logging, mouse coordinates passed directly to
`mouse_event`, and rendering children without recursing into grandchildren.

## Source and compiler

`source/engine.dpr` is the program entry point. Directly compiled units are
organized under `source/game/`, `source/framework/`, `source/runtime/` and
`source/linux/`. `vendor/` holds third-party implementations, while corresponding
framework declarations identify their native symbols for matching and IDA.
The unlinked `source/engine.pas` describes native program symbols.

Addresses, field offsets, sizes and VMT slots refer to the Windows executable.
Keep padding, enum widths, declaration order and dependencies explicit in Pascal.
`DECOMP_METADATA` declarations describe symbols omitted from the Windows link;
`FPC` branches express Linux differences. Linux symbol matching also uses
parameter and result types. Windows overloads use `@identity` to distinguish
otherwise identical qualified names, with the same key in each body marker.
The [annotation reference](https://github.com/pakompom/pasmatch/blob/main/docs/declarations.md)
covers the shared syntax.

The 14 forms in `source/game/` use standard text `.dfm` files, compiled through
`{$R *.dfm}`. Edit controls and events there, or open the unit in Delphi 7 and
press F12. Thirteen forms use stock components; `frmConfig` also needs the
TntUnicode 2.3.0 Delphi 7 design package.

`reference/` contains native ranges, unit ownership, reviewed library identities,
compiler patches and small stock-library identification programs. Build and
inspection helpers live in `tools/`. See [compiler details](compiler.md),
[upstream sources](upstream.md) and [platform differences](platforms.md).

## IDA and maintenance

IDA integration is optional. Set `project.database` to the original executable's
IDA database (default `.local/cossacks.i64`) and follow the
[IDAPython workflow](https://github.com/pakompom/pasmatch/blob/main/docs/matching.md#ida)
for declaration synchronization and native indexing.

Run project checks with:

```sh
python3 -m unittest discover -s tests -p 'test_*.py'
```

CI tests project setup, prepares Delphi and verifies the whole Windows executable
on Ubuntu with Wine and Xvfb. It runs on pushes and pull requests without custom
repository variables. The Linux comparison uses a locally supplied game executable
and the [Docker workflow](fpc.md#build).
