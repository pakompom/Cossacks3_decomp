# Cossacks 3 - Decompilation

This project reconstructs Cossacks 3, its editor, the Mod Manager and the
configuration utility from the released binaries. All four Windows programs
share the same Pascal source tree. The game also builds for Linux with Free Pascal.

## Targets and results

| Target | Release | Result |
| --- | --- | --- |
| Windows (Delphi) | GOG **2.2.3.92.6008** | **All four executables match byte for byte.** |
| Linux (Free Pascal) | Steam build **3154226**, 2018-09-25 | **About 99%** of named function bytes match. |

The Steam version of the Windows game has the same code and data as GOG,
with an added `.bind` wrapper and different PE headers.

<details>
<summary>Game executable checksums (SHA-256)</summary>

```text
60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178  game/cossacks.exe
17623e5f83d382a48552215bc3649c4729e6154142fb8eb7bccb4d999e6d4aae  game/linux/cossacks
```

</details>

## Build and verify

To build and verify the Windows game, install the
[prerequisites](docs/development.md#setup) and initialize the
[shared toolchain](docs/development.md#shared-toolchain).

```sh
python3 setup/setup.py
./pasmatch/pasmatch verify
```

Setup prepares the Delphi compiler and builds pasmatch. The `verify` command
checks the rebuilt game against the GOG checksum. Game data comes from your
installed copy.

- [Build and compare the editor, Mod Manager and configuration utility](docs/development.md#windows-companions)
- [Build and compare the Linux game](docs/fpc.md)
- [Development guide](docs/development.md) and [Pascal annotations](https://github.com/pakompom/pasmatch/blob/main/docs/declarations.md)

## About

**AI disclosure:** This decompilation project was carried out almost entirely
by GPT-6 and GPT-6.2 Astra in Codex, with some human steering.

Unofficial and unaffiliated with the game's developers or publisher.
See [rights and attribution](NOTICE.md) and the [tooling license](LICENSE).
