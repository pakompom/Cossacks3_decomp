# Linux and FPC matching

The Steam Linux release is an i386 ELF built with Ubuntu's
**FPC 3.0.0+dfsg-2** and **Lazarus 1.6 GTK2**. The source uses Delphi mode,
`-O4` and x87 floating point. The release has no DWARF records or regular symbol
table, but its dynamic symbols retain unit and class names, overloaded and nested
routines, VMTs, RTTI and globals.

The same recovered Pascal builds for Windows and Linux. Conditional source
accounts for the shipped networking, windowing and platform behavior. Matching
both builds supplies evidence for types, local variables, expression order and
class members that one compiler alone may leave ambiguous.

## Build

Place the shipped Linux executable at `game/linux/cossacks`. The target comes
from Steam depot 333429, manifest `5623946577972340106`, dated 2018-09-25.
Install Docker and build the shared Rust CLI through the normal setup or with
`cargo build --manifest-path pasmatch/Cargo.toml --locked --release --bin pasmatch`.

```sh
docker build --platform linux/amd64 -t cossacks3-fpc:lcl-i386 tools/fpc
tools/fpc/build.sh
./pasmatch/pasmatch match --fpc --all --source-pairs
```

The image supplies the original i386 FPC and LCL libraries. The first build
creates an amd64-hosted i386 compiler from the matching Ubuntu source package
inside a persistent container. Apple Silicon can use OrbStack's x86-64 support.
The release GCC startup objects are selected separately because Xenial's later
GCC package produces different `crtbegin` and `crtend` contributions.

The default container is `cossacks3-decomp-fpc`. Set `COSSACKS_FPC_CONTAINER` to a
different name for another checkout. The script checks the container's image
and mounted project before reusing it. Compiler access is serialized inside the
container, and the source checkout is mounted read-only.

```sh
tools/fpc/build.sh --unit XHash
tools/fpc/build.sh --units
```

`--unit` recompiles a selected unit and its affected dependencies. `--units`
builds a census, retaining objects completed before any later dependency failure.
Compiler diagnostics live in `.local/fpc/logs/`. Omit the arguments for a program
link. The linked outputs are `.local/fpc/engine` and the symbol-bearing
`.local/fpc/engine.unstripped`. Unit objects are published in `.local/fpc/units/`.

Each program link recompiles project units and records their completion order.
Dependency cycles can change which empty methods are visible and how exported
anonymous RTTI names are numbered. Single-unit builds use the recorded order.
An unchanged completed program can be reused.

FPC chooses the object files, startup objects and libraries. The build applies
`reference/fpc/unit-order.txt` to Pascal objects in the GNU linker response. The
order was recovered from exported symbols in the release. Equal-address markers
leave a few ties, which retain compiler order. This controls physical placement
independently of FPC's initialization sequence.

## Compare routines

```sh
./pasmatch/pasmatch match --fpc XHash
./pasmatch/pasmatch match --fpc 089E9570 --details
./pasmatch/pasmatch match --fpc --all --source-pairs
./pasmatch/pasmatch match --fpc --all --objects .local/fpc/engine
```

The default comparison uses emitted unit objects. After a program link, it also
includes the FPC and Lazarus objects actually selected by the linker. Their
relocation records identify call and data targets that a stripped executable
cannot identify on its own. Pass `--objects .local/fpc/engine` for a comparison
between the two linked executables.

The matcher pairs case-sensitive ELF symbols and checks each complete function's
size, bytes, relocation destinations and addends. The report at
`.local/fpc/report.json` lists every sized native function, emitted functions
without a native counterpart, and the first difference or unresolved reference
for each paired body. `--source-pairs` also looks up qualified Pascal declarations
in shipped symbols before their declaring unit has compiled.

Overload suggestions require a unique body with the same class or unit and
signature, including its resolved relocations. A long FPC symbol may replace its
parameter signature with a CRC32. The matcher derives that signature from the
Pascal declaration when resolving the export.

## Private objects

Public symbols and reviewed roots seed a shared address graph. Bound objects
and independently matched callers contribute relocation evidence for private
objects. The graph compares initialized bytes and relocation targets, and checks
section intervals, object overlap and competing candidates before publishing
new bindings. A routine cannot prove its own referenced object through its own
comparison.

`reference/fpc/private-data.tsv` supplies reviewed bindings for objects whose
stripped names or duplicate values leave them ambiguous. Its `built_symbol` and
`native_address` columns identify the rebuilt ELF symbol and its native address. The matcher verifies complete initializers, including
managed-string pointers, before using these identities.
A rejected or ambiguous binding remains visible as an unresolved reference.

## Results

About **99% of named function bytes** verify, both in the game units and across
the full set of named, sized functions. The remaining routines have differing
bodies or unresolved references. The denominator includes unpaired named
functions. `game_units` and `project_units` in the JSON report provide the game
and project subtotals.
Project ownership includes the game, engine and unresolved categories in the
ownership catalog, plus the Pascal units under `source/linux/`.

All named, sized functions appear in release order, with no missing or surplus
functions in the linked layout. Code, addresses and initialized data still
differ, including when Steam's `.bind` section is excluded.
`cmp game/linux/cossacks .local/fpc/engine` checks full-file equality directly.

## Using Linux symbols during recovery

The Python inspection tools inspect the original executables without
running them. Install `capstone`, `pefile` and `pyelftools` in your chosen Python
environment to use these commands:

```sh
python3 tools/linux_symbols.py TXTerrain.RayCastIntersect --asm
python3 tools/linux_symbols.py --class XTerrain.TXTerrain
python3 tools/script_callbacks.py GetYear
python3 tools/script_callbacks.py --check
python3 tools/linux_identities.py --output .local/linux-pairs.tsv
```

`linux_symbols.py` reads symbol names, VMT slots and published properties.
`script_callbacks.py` compares script registration signatures between Windows and
Linux. The 22 registrars share 4,856 literal signatures in the same order, at
4,854 distinct callback addresses in each build. `linux_identities.py` combines
registrations, class metadata, signatures, literals and independently paired call
edges. Its `--holdout` option measures recovery with selected known pairs hidden.

Shared signatures can have different platform behavior. For example, the Linux
`HTTPGetData` entry leaves its string result untouched, while the Windows body
uses WinINet. Check the native implementation for the target you are recovering.
The [platform comparison](platforms.md) records these differences.
