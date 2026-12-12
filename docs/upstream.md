# Upstream sources

The recovered framework combines GLScene-derived OSW code with third-party
libraries and game-specific changes. Directly compiled third-party sources live
under `vendor/`, with their original headers and license files. Adapted OSW units
live under `source/framework/`; `reference/stock/` contains programs used to
identify the linked library contributions.

## GLScene and OSW

[GLScene SVN r3483](https://github.com/svn2github/glscene-trunk/tree/3b4e225dc59ded6f1ef530563a76750f3896d582/Source)
is the closest common source for the coordinate hierarchy, vector lists, scene
objects, meshes, movement, particles and imposters. OSW changes field order and
adds resource streams and render state. Several components follow other revisions:

| Component | Source basis and adaptation |
| --- | --- |
| 3DS support | [2003-12-31 snapshot](https://github.com/svn2github/glscene-trunk/tree/bc9aa7cc6720c4df3b790ed765783bc18f7ba5fb/Source/FileFormats): record layouts, chunk identifiers and resource strings |
| Atmosphere | [February 2007 classes](https://github.com/svn2github/glscene-trunk/blob/9af1a7671e064428c0c4285740123962439777e4/Source/GLAtmosphere.pas) |
| Color, texture and material | [September 2008 combined texture unit](https://github.com/svn2github/glscene-trunk/blob/a84e73c59315e95e257a2d68e8e4c33a976dfb82/Source/GLTexture.pas) |
| OpenGL | [2011 entry points](https://github.com/svn2github/glscene-trunk/blob/5539e74121f27147c9897d072203f06dbba2f1ae/Source/Base/OpenGL1x.pas) and [tokens](https://github.com/svn2github/glscene-trunk/blob/da9077c85b416b63c69467ef101bdc85147fa32f/Source/Basis/OpenGLTokens.pas), with native lookup order and fallback behavior |
| FMOD | [March 2008 binding](https://github.com/svn2github/glscene-trunk/blob/054adaf93a5d4937ca5fb64892037dbebfee4ba1/Source/SoundAPIs/fmoddyn.pas) and [sound manager](https://github.com/svn2github/glscene-trunk/blob/a84e73c59315e95e257a2d68e8e4c33a976dfb82/Source/GLSMFMOD.pas); the assertion identifies the Windows build's logical source path |
| OpenAL and Vorbis | Loaders in `vendor/glscene-audio/`, with OSW sound managers in `source/framework/`; see the [OggStream archive](https://www.delphigl.de/files/OpenAL_OggStream.zip) |

GLScene's contemporary distribution includes a [Delphi 7 package](https://github.com/svn2github/glscene-trunk/blob/3b4e225dc59ded6f1ef530563a76750f3896d582/Delphi7/GLScene7.dpk)
and identifies the Mozilla Public License. Individual source headers carry the
applicable notices.

## Vendored libraries

| Directory | Version and project changes |
| --- | --- |
| `vendor/fastmm4/` | [FastMM4 4.99](https://github.com/pleriche/FastMM4/tree/6b374787314666c502efb1179712c3462c7d2c3c), using System.Move for variable-size moves with leak reporting disabled |
| `vendor/fastcode/` | [Historical Fastcode units](https://github.com/talos-gis/delphi-fastcode/tree/3f1384dc5ce5d2e5d83a34e0bda9dd942d77f4ab) named by PACKAGEINFO, including both AnsiStringReplace units and FastMove 3.03 |
| `vendor/synedit/` | [SynEdit 2.0.3](https://sourceforge.net/projects/synedit/files/2%20-%20Old%20Releases/SynEdit-2_0_3.zip/download), with the game's `Unicorn\Unicor` registry strings and the [compiler hook](compiler.md#compiler-compatibility-hooks) for `LoadNewStyle` |
| `vendor/tntunicode/` | [TntUnicode 2.3.0](https://github.com/rofl0r/TntUnicode/tree/56395c8bda4eeb33561fcaca3176ffb523627683), including the Delphi 7 combo-box patch and controls used by `frmConfig` |
| `vendor/clootie-directx9/` | [JEDI/Clootie DirectX 9 headers](https://clootie.narod.ru/delphi/DX90/Clootie_DirectX90_Small.zip), 2004-07-28 |
| `vendor/tregexpr/` | [Sorokin's 0.947 source](https://github.com/iMega/devium-cms/blob/0f4d5a9f04892f5b2a461da8539fae72c9a80cba/Source/Common/RegExpr.pas) adapted to the native `OSWRegExpr` opcodes and parser state; its exact historical release is unidentified |
| `vendor/lnet/` | [lNet 0.6.5](https://github.com/almindor/lnet/tree/4b6773ff57060cb800b093f79cbab76c1fa42d28/lib), with socket behavior shared by the [FPC 3.0.0 copy](https://github.com/fpc/FPCSource/tree/release_3_0_0/utils/fppkg/lnet) |

The editor uses the [FastMM4 usage tracker](https://github.com/pleriche/FastMM4/blob/6b374787314666c502efb1179712c3462c7d2c3c/Demos/Usage%20Tracker/FastMMUsageTracker.pas)
in `companions/editor/` and the C++ highlighter in `vendor/synedit/`.
Both come from the versions listed above.

FastMM4 offers MPL 1.1 or LGPL 2.1. Fastcode's license and FastMove's separate
permission notice remain with their sources. SynEdit headers describe its
MPL/GPL terms; `SynRegExpr` retains Sorokin's separate notice. TntUnicode's
license is in `vendor/tntunicode/License.rtf`, and its streaming implementation
credits Maël Hörz. The [Delphi 7 design package](https://github.com/rofl0r/TntUnicode/tree/56395c8bda4eeb33561fcaca3176ffb523627683/Delphi/d7)
is used to edit `frmConfig` in the IDE.

lNet's modified LGPL and linking exception are in `vendor/lnet/LICENSE` and
`LICENSE.ADDON`. The game adds a binary IPv4 getter, retains address reuse on
`TLTcp`, and reads and resets the eventer's loop flag while polling.

## Other source references

- [Indy 9](https://github.com/IndySockets/Indy9/tree/853621a57783c731c0ec4b5cd8ea8546c3a2f675/Indy%209)
  supplies the Windows UDP classes and WinSock support through Delphi's DCUs.
- The ZIP reader follows SciZipFile code preserved in
  [SXZipUtils](https://github.com/coderserdar/DelphiComponents/blob/a6771efe25cf3c8ba308fac8a005907eb45c30e8/Torry%27s%20Delphi%20Pages/Component%20Pack/sxskincomponents_1.2.1_full/SXSkinComponents/SXZipUtils.pas).
- Ken Henderson's [SndKey32](https://github.com/mmfbr/theunknownones/blob/a42a5698b3e65d3b7fe409523c684503b2e90c96/Libraries/CommonTools/sndkey32.pas)
  supplies the Windows script editor's key-name parser.
- `XMonitorApi` uses the process-awareness query from
  [PerMonitorApi](https://github.com/ThePacielloGroup/aviewer/blob/4ac66f5d71ceea624397dd824756bfad9ff90507/PerMonitorApi.pas),
  with caching and exception handling in the game.
- The Windows version reader shares its version-word expressions with the
  [IBConsole helper](https://github.com/FirebirdSQL/x-cvs-ibconsole/blob/b96f82660b2184cfb45267f330d722706f86778f/frmuAbout.pas).

Public [Quality of Life scripts](https://github.com/Lolner95/cossacks-3-quality-of-life-improvements/tree/930d34b2aa3f13ff50fe9629056e7dda01ec3d5e/mods/Perf/data/scripts)
and the [Cossacks 3 Almanac](https://github.com/anyalink99/cossacks-3-almanac/tree/83ba869b5eb86b2b26915307ee1a7e4c138282b7)
provide call sites for the script bindings. The Linux release supplies additional
names and signatures used by [FPC matching](fpc.md).
