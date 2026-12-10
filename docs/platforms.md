# Windows and Linux differences

The recovered source builds both shipped versions. Most game logic is shared;
platform branches reproduce differences in the Windows GOG executable and the
Steam i386 Linux executable listed in the [README](../README.md#targets-and-results).
This guide explains those branches and the behavior that matters when changing
them. Windows addresses are recorded in Pascal annotations; Linux names can be
inspected with `python3 tools/linux_symbols.py NAME --asm`.

## Multiplayer and replay

Windows uses VCL TCP sockets and Indy UDP discovery. Linux uses lNet `TLTCP`
objects, with nonblocking writes queued by `TXPackageWriter.WriteDataToSocket`
and drained by `TXLan.OnCanSend`. `XRecordManager.BeginFrame` and `EndFrame`
pump the Linux network client through `TXLan.PublicCallAction`.

Both versions use TCP port 31523, protocol version 200002 and a 14-byte packet
header: size at +0, kind at +4, sender at +6 and recipient at +10. Cross-platform
sessions have not been exercised.

Two Linux behaviors are deliberate reproductions of the release:

- `DScriptLanSetSendDataThreadEnabled` always clears the field, even when passed
  true.
- Server-list refresh builds and frees the discovery request without sending it.
  Windows broadcasts the request on UDP port 31524. Linux still implements direct
  joining, hosting and public-server connections.

Linux initializes its local host identity to `127.0.0.1`; Windows obtains the
machine name and resolves it through WinSock.

## Windowing, input and rendering

| Area | Windows | Linux |
| --- | --- | --- |
| Application startup | DEP policy, named mutex and `WinExec` restart | LCL startup; restart through `TProcess` with `-restart` |
| Updates and preview video | Updater and DirectShow intro playlist in `WinMain` | Those startup blocks are omitted |
| OpenGL context | `OSWWin32Viewer`, `OSWWin32Context` and WGL | `OSWLCLViewer`, `OSWWidgetContext`, GTK2 and GLX, including shared pbuffer contexts |
| Fullscreen and vsync | Win32 display modes and WGL | XF86VidMode, pointer grab and `glXSwapIntervalSGI` |
| Mouse wheel | `OnMouseWheel` | Also binds `OnMouseWheelDown` and `OnMouseWheelUp` in `TXViewer` |
| Keyboard state | One `GetKeyboardState` call | `LCLIntf.GetKeyState` for each key code |
| Key-to-character conversion | `MapVirtualKey` and `ToAscii` | Low-byte conversion with Caps Lock and Shift handling |
| Injected editor input | Windows APIs | XTest |
| Print Screen hotkey | Registered by `WinMain` | Empty registration and removal routines |

The Linux `TXViewer` class includes two additional method fields for its wheel
events. FPC also emits published RTTI for the class-reference property
`TXTerrain.TerrainBorders`, which Delphi 7 omits; both builds use the terrain
border object.

## Files and libraries

| Area | Shipped behavior |
| --- | --- |
| Saves and profiles | Windows starts from Documents with an executable-directory fallback. Linux uses the home directory; its default save path is `$HOME/cossacks/`. Both honor `GameSaveDirectoryPath`. |
| Paths and file operations | Linux normalizes separators and uses Lazarus UTF-8 file APIs. Windows uses Win32 and Delphi `SysUtils`. |
| ZIP compression | Delphi ZLib streams on Windows; FPC `ZStream` on Linux. |
| OSW graphic registration | Windows registers WMF, EMF, BMP, ICO and JPG. Linux's OSW list contains ICO and JPG. |
| Font files | Windows installs fonts and broadcasts `WM_FONTCHANGE`. Linux stores the filename and logs that font installation is unimplemented. Its glyph cache omits the GDI query and WGL generation calls. |
| Audio | Both prefer OpenAL. Linux availability probes return true, then activation loads `libopenal.so` or `.so.1` and `libvorbisfile.so` or `.so.3`. The FMOD loader remains available. |
| Steam wrapper | `steamwrap.dll` on Windows and `steamwrap.so` on Linux. The separate legacy `XSteamApp` loader still defaults to `steamapp.dll` on Linux. |

The map/save and resource formats share their markers and read sequences across
both builds. Their recovered declarations use the Linux names, including
`GenerateMapWithBorders` for the complete map-generation job, `GenerateMap` for
the elevation helper and `TXLODActorLibItem.Load` for the asset loader.

## Script-visible behavior

The two builds register the same script signatures in the same order, but several
Linux callbacks differ behind that interface. Use
`python3 tools/script_callbacks.py NAME` to inspect both registered targets.

| Script API | Linux behavior |
| --- | --- |
| `HTTPGetData`, `HTTPGetPars` | Return without a request, leaving the result or parser untouched. |
| `GetProcessID`, `IsProcessesExist` | Return false; `GetProcessID` leaves the output ID unchanged. |
| `GetWin32VideoControllerInfo`, `ProcessesToParserStruct` | Leave the parser untouched. |
| `WindowsRegistryReadString` | Assigns an empty string. |
| Monitor DPI queries | Support predicates return false; numeric queries return zero. |
| `SetFullScreenMode`, `GUIShowCursor` | Do nothing. The engine's fullscreen implementation remains active. |
| `ConsoleClear` | Clears the console string, without the Windows scroll and cursor reset. |
| `WideStringToString` | Its underlying conversion routine leaves the result untouched. `WideStringLoadToString` does perform a conversion. |
| `OpenURL` | Calls `xdg-open` instead of `ShellExecute`. |

Linux also checks object handles in sound, particle, behaviour and group callbacks
through `XDMScript.IsValidObject`. The script engine's executable buffers use
`mprotect` and aligned allocation on Linux, versus `VirtualProtect` and
`ReallocMem` on Windows.

## Other runtime differences

- Hardware reporting uses Direct3D9 on Windows; Linux retains the OpenGL probe
  and uses libc `sysinfo` for RAM information.
- `OSWCrossPlatform.MemoryUsed` measures the Windows working set or FPC heap usage.
- Windows OpenAL initialization changes and later restores the x87 control word.
  Linux only registers the library finalizer.
- `OSWTime` uses local-time milliseconds on Windows and `fpgettimeofday` on Linux.
  The cadencer uses a separate frequency-scaled counter on both.
- Linux `OSWGetFileVersionParts` returns true without writing its four outputs.
  Windows reads the PE version resource.
