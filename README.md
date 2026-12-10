# Cossacks 3 - Decompilation

A decompilation project recovering the game's Delphi source code, targeting the
latest released Windows and Linux binaries. The same Pascal source builds with
Delphi for Windows and Free Pascal for Linux.

## Targets and results

| Target | Release | Result |
| --- | --- | --- |
| Windows (Delphi) | GOG **2.2.3.92.6008** | **Byte-for-byte identical** executable. |
| Linux (Free Pascal) | Steam build **3154226**, 2018-09-25 | **About 99%** of named function bytes match. |

Steam's Windows executable has identical code and data to GOG, with an added
`.bind` wrapper and PE header changes. Whole-file verification therefore targets
GOG. The Linux target is the latest public Steam executable.

SHA-256 of the reference executables:

```text
60cec73b8cb61cbf4f4d75a5f4467f9c3c31f2622c56a0a1e7b504ecf888d178  game/cossacks.exe
17623e5f83d382a48552215bc3649c4729e6154142fb8eb7bccb4d999e6d4aae  game/linux/cossacks
```

## Build and verify

Install the [prerequisites](docs/development.md#setup), initialize the
[shared toolchain](docs/development.md#shared-toolchain), then run:

```sh
python3 setup/setup.py
./pasmatch/pasmatch verify
```

Setup prepares the Delphi compiler and builds the shared CLI. Verification
checks the whole executable against the original SHA-256. Game data comes from
your installed game.

[Development and progress reports](docs/development.md) ·
[Pascal annotations](https://github.com/pakompom/pasmatch/blob/main/docs/declarations.md) ·
[Linux and FPC matching](docs/fpc.md)

## About

**AI disclosure:** This decompilation project was carried out almost entirely
by GPT-6 and GPT-6.2 Astra in Codex, with some human steering.

Unofficial and unaffiliated with the game's developers or publisher.
See [rights and attribution](NOTICE.md) and the [tooling license](LICENSE).
