# Dinosaur Planet disassembly

A disassembly of *Dinosaur Planet*, Rare's unreleased Nintendo 64 adventure
that was reworked into *Star Fox Adventures*. It covers the 1 December 2000
build, and **rebuilds a byte-identical ROM**.

| | |
|---|---|
| ROM | 64 MB, internal name `DINO PLANET` |
| SHA-1 | `cb9760b49198f7b754593a01c8ed642211caacde` |
| MD5 | `49f7bb346ade39d1915c22e090ffd748` |

No game data is stored here: you need your own dump.

## Progress

<!-- progress -->
**Overall: 100.00%** `█████████████████████████`

| Part | Progress | | Done |
|---|---|---:|---:|
| Code disassembled | `█████████████████████████` | 100.00% | 3,214,540 / 3,214,540 bytes |
| Functions named | `█████████████████████████` | 100.00% | 10,978 / 10,978 functions |
| Functions named (by size) | `█████████████████████████` | 100.00% | 3,214,540 / 3,214,540 bytes |
| Core functions named | `█████████████████████████` | 100.00% | 1,715 / 1,715 functions |
| DLL functions named | `█████████████████████████` | 100.00% | 9,263 / 9,263 functions |
| DLLs identified | `█████████████████████████` | 100.00% | 796 / 796 DLLs |
| Asset files documented | `█████████████████████████` | 100.00% | 74 / 74 files |

Overall is a weighted average: code disassembled 30%, functions named (by size) 40%, DLLs identified 15%, asset files documented 15%. Run `make progress` to refresh.
Names generated from an address do not count as named.
<!-- /progress -->

## Building

You need Python 3.10+, GNU make and MIPS binutils.

```bash
sudo apt install make python3-pip binutils-mips-linux-gnu
```

```bash
pip install -r requirements.txt
```

Put the original ROM (the unmodified one, not a "crack") in the root of the
repository as `baserom.z64`, then:

```bash
make setup
```

```bash
make -j8
```

The last line should say that `build/dino.z64` matches the original ROM.

## Playing it

```bash
make run
```

This starts the rebuilt game in the mupen64plus emulator; `make test-boot` checks
without a screen that it still boots. See [emulator](docs/emulator.md) for what to
install, and for why the byte-identical ROM needs a small change in a copy first.

## Extracting the assets

```bash
python3 tools/extract.py my_rom.z64
```

This writes models, maps, textures, animations, sound, speech, music and texts from your own ROM to
`extracted/` as `.obj`, `.png`, `.wav`, `.mid`, `.mp3` and `.json`, with a picture of every model. It works
without building anything. See [extracting](docs/extracting.md).

## Layout

| Path | Contents |
|---|---|
| `asm/core/` | The main executable: engine, libultra, data |
| `asm/dlls/` | The 796 overlays ("DLLs"): one file each, relocatable |
| `config/` | Names and descriptions. **Edit these, not `asm/`** |
| `fixes/`, `patches/` | Bug fixes as source, and the finished BPS patch |
| `docs/` | How the engine, the DLLs and the ROM work; unused content |
| `gamecube/` | The GameCube port: a translator for the game's code, and the parts written for that console |
| `wiki/` | Articles on the game, as GitHub Markdown and as MediaWiki markup |
| `tools/` | Splitting, building, progress, documentation |
| `include/` | Assembler macros |

`asm/` is generated from the ROM and `config/` by `make split`. To name
something, add it to `config/core_symbols.txt`, `config/dll_symbols.txt` or
`config/dlls.txt` and run `make split all progress`.

## Documentation

* [ROM layout](docs/rom_layout.md)
* [DLL format and loader](docs/dll_format.md)
* [Objects](docs/objects.md)
* [File formats](docs/file_formats.md)
* [Extracting the assets](docs/extracting.md)
* [Emulator](docs/emulator.md)
* [Fixed version](docs/fixed_version.md): a patch with bug fixes and Sabre as the hero
* [GameCube port](gamecube/README.md) of the fixed version, in progress: how it works, building, SD cards
* [The story from start to end](docs/story.md): every step, where the original breaks, and what closes the gaps
* [Unused content](docs/unused_content.md)
* [Links to Star Fox Adventures](docs/kiosk_leftovers.md): what the E3 2002
  kiosk demo still contains of this game
* [A ROM with the data of that demo](docs/kiosk_rom.md): puts the demo's newer Nintendo 64 files into your ROM,
  also [together with the fixes](docs/fixed_version.md#with-the-newer-files-of-the-e3-2002-disc)
* [Wiki](wiki/README.md)
* [GameCube hardware check](docs/gamecube_hardware.md): what a real console does differently from an emulator
* [Roadmap](docs/roadmap.md): what is next, for the fixed N64 version and the GameCube port

## Legal

The tools, documentation and configuration files are released under
[CC0](LICENSE). The game itself, including the code that `asm/` is a
disassembly of, belongs to its owners; CC0 does not and cannot apply to it.
This project is not affiliated with Rare, Nintendo or Microsoft.
