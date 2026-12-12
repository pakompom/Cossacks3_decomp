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

`setup/delphi/prepare.py` prepares a compiler copy for each Windows program
with its original resource timestamp and link order. The game's unit order
comes from `reference/unit_ownership.json`. For the [Windows companions](development.md#windows-companions),
rows in `reference/<program>-units.tsv` follow physical link order. The
`startup` and `package` columns give the zero-based indices in the
`SysInit.@InitExe` startup table and the `PACKAGEINFO` resource.

The program directives reproduce the 16 MiB stack reservation, 15 MiB
initial commitment and large-address-aware PE flag.

## Compiler compatibility hooks

Two scoped hooks initialize compiler fields whose stock values depend on prior
allocation history. Each checks the relevant compiler state before supplying the
value required by the native code.

The game alone uses `reference/synedit_ir.s` for the result of
`TRegistry.ReadString` assigned directly to SynEdit's `bgDefault`. Delphi
leaves the call node's result location byte at `+$0C` uninitialized on
that path. The native exception-frame teardown requires ECX to remain
occupied after the string assignment.

All four programs use `reference/search-record-priority.s` for managed
`TSearchRec` cleanup at `OSWFindFirst` calls. DCC32's offset constructor
at `$412556` leaves the priority word at `+$0E` unwritten, so reused
memory can change argument order. The hook schedules the record address
first in `OSWMod.CountFilesInDir` and, for the companions, in
`TOSWModLibrary.Update`. Other calls pass the type first.

## Editor source layout

Delphi 7 can generate different code when units or class members change
order. Keep `frmConfig` before `debug` in the editor so the Tnt units
compile before `XHash`. For a single-operand `push`, DCC32 reads the
previous second operand's width at `$475FA3`. The CL operand in `XHash.ROR`
therefore affects register allocation in `XDMScript`.

Declaring `TXMainWallBlockItem.Destroy` before `Create` preserves register
allocation in `TPaletteForm.ButtonDeleteObjectClick`. DCC32 uses the
method's position in the class when calculating register pressure.

The unused scan variables in `GenerateRivers` preserve the editor's stack
layout. Delphi tracks only the first 31 candidates individually, so some
unused locals still occupy stack space. Their names and types are inferred
from `FindRiverKeyPoints` and the Windows and Linux stack layouts.

## Matching evidence

The native catalog records routine ranges and identities recovered from VMT
slots, published methods, initialization entries, calls and third-party source
comparisons. It supports matching without an IDA installation. Reviewed inline
data and split routine spans live in `reference/native_code_evidence.json`.

For the game, `./pasmatch/pasmatch match` checks routine bytes, relocations
and resolved targets. `./pasmatch/pasmatch layout` shows where code and data
differ. See the [pasmatch matching guide](https://github.com/pakompom/pasmatch/blob/main/docs/matching.md).

The Linux executable provides an independent compiler view of the shared source.
Its retained names, signatures and RTTI distinguish declarations that can emit
the same Delphi code. See [FPC matching](fpc.md) and
[shipped platform differences](platforms.md).
