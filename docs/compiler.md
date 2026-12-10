# Compiler and matching

The Windows target is GOG **2.2.3.92.6008**, a 5,621,248-byte PE32 executable
whose file version is `2.0.0.1199`. Its export directory retains the module name
`engine.exe`. Delphi's compiler generates the recovered application, resources,
libraries, relocations and link metadata.

The Steam Windows executable from depot `333422`, manifest
`2225822104918458162`, contains the same Delphi output. Every byte after the PE
headers through the end of the GOG executable is identical, including code,
data, resources and relocations. Steam adds a `.bind` section and changes the
section count, entry point and image size in the headers. Whole-file verification
targets the GOG executable; the Steam wrapper is outside that target.

## Compiler inputs

The application compiler is Delphi 7 Professional **7.0.4.453**. Its code section
matches the Enterprise release, while its 16-byte `DVCLAL` resource identifies
the Professional edition. Update 1 **7.0.8.1** emits different application code.
For example, `TXCameraList.GetState` occupies 19 bytes in the target and with the
release compiler, and 43 bytes with Update 1.

The library search path starts from the official Update 1 DCUs. Four units are
rebuilt with the changes recovered in the game:

| Unit | Source and compiler |
| --- | --- |
| `System` | Update 1 source and compiler, with the game's Unicorn registry paths |
| `Graphics` | Update 1 source with release compiler, and the game's bitmap-header test |
| `Controls` | Release source and compiler, with the `Unicor` window-atom prefix |
| `Clipbrd` | Release source and compiler, with the game's clipboard-format names |

The patches live in `reference/cossacks-rtl/` and `reference/cossacks-vcl/`.
Setup extracts the media as data and applies Delphi Update 1 deltas through
a small locally compiled patch helper. The helper uses Microsoft's patch API
because Wine's built-in implementation rejects these PA19 deltas.

Application compilation enables optimization and disables range checking,
overflow checking, complete Boolean evaluation and assertions. Individual units
can refine these defaults. The FMOD vendor unit enables assertions locally. Its
assertion records line 576 and the original logical source path, configured in
`compiler.vendor_source_aliases`.

## Link metadata

`setup/delphi/linker.py` prepares a separate compiler copy. The assembly hooks
read the recovered unit, initialization and package order in
`reference/unit_ownership.json`. The resource callback supplies the release's
DOS timestamp, `0x4D32874F`. The program directives reproduce the 16 MiB stack
reservation, 15 MiB initial commitment and large-address-aware PE flag.

The source includes explicit enum widths, field padding and declaration order.
The linked program is compared with the target SHA-256 by `./pasmatch/pasmatch verify`.

## Compiler compatibility hooks

Two scoped hooks initialize compiler fields whose stock values depend on prior
allocation history. Each checks the relevant compiler state before supplying the
value required by the native code.

`reference/synedit_ir.s` handles the managed result of `TRegistry.ReadString`
assigned directly to SynEdit's `bgDefault`. Delphi leaves the call node's result
location byte at `+$0C` uninitialized on that path. Its later register-dependency
lookup affects exception-frame removal. The native ten-byte teardown requires
ECX to remain occupied after the string assignment.

`reference/search-record-priority.s` supplies the scheduling priority for
managed `TSearchRec` cleanup at the recovered `OSWFindFirst` calls. The
`OSWMod.CountFilesInDir` call requires the opposite argument order and has an
explicit guard. These controls make the compiler reproduce the source's native
instruction order consistently.

## Matching evidence

The native catalog records routine ranges and identities recovered from VMT
slots, published methods, initialization entries, calls and third-party source
comparisons. It supports matching without an IDA installation. Reviewed inline
data and split routine spans live in `reference/native_code_evidence.json`.

`./pasmatch/pasmatch match` verifies complete routines using both rebuilt and native bytes,
relocations and resolved targets. `./pasmatch/pasmatch layout` exposes physical placement
and data differences. These diagnostics support edits before whole-file equality
is reached. See [pasmatch matching guide](https://github.com/pakompom/pasmatch/blob/main/docs/matching.md).

The Linux executable provides an independent compiler view of the shared source.
Its retained names, signatures and RTTI distinguish declarations that can emit
the same Delphi code. See [FPC matching](fpc.md) and
[shipped platform differences](platforms.md).
