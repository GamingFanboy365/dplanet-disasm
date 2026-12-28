# ROM layout

The ROM is 64 MB (0x4000000 bytes), big-endian. All of it is accounted for, and
`tools/build_rom.py` puts it back together from the pieces below.

| ROM | Size | Contents |
|---|---:|---|
| 0x0000000 | 0x40 | Header: name `DINO PLANET` |
| 0x0000040 | 0xFC0 | Boot code (IPL3) |
| 0x0001000 | 0x89350 | Core executable: MIPS code, loaded at 0x80000400 |
| 0x008A350 | 0x2DB0 | RSP microcode |
| 0x008D100 | 0xBD10 | Core data |
| 0x0098E10 | 0xBB60 | Core read-only data and data of the microcode |
| 0x00A4970 | 0x130 | File table |
| 0x00A4AA0 | 0x3A7A254 | The 74 files, see [file formats](file_formats.md) |
| 0x3B1ECF4 | 0x312EC | Remains of an older build, see below |
| 0x3B4FFE0 | to the end | 0xFF |

RAM behind the core, 0x800A3D70 to 0x800D4370, is its zero-initialised data (bss).

## File table

A 32-bit count (74) and then 75 offsets relative to 0xA4AA0; each file ends
where the next one starts. The ROM has no file names. The names in
[`config/files.txt`](../config/files.txt) are those of the matching files on
the *Star Fox Adventures* discs, whose engine asks for the same files in the
same order.

Most data comes in pairs: `NAME.bin` holds the entries, `NAME.tab` their
offsets.

## Code

* The **core** holds the engine that is always needed: memory, files, maths,
  models, textures, map drawing, text, objects, scheduler, sound driver,
  crash screen and libultra. It is split into source-file-sized pieces at the
  16-byte padding the linker left between object files.
* Everything else is in **796 overlays** ("DLLs") in `DLLS.bin`: menus,
  cameras, particle effects and one DLL per kind of game object. See
  [DLL format](dll_format.md).

The code was compiled with SGI's IDO compiler. 184 core functions are the same
as in Rare's *Diddy Kong Racing*, whose engine this one grew out of; names
taken from there say so in `config/core_symbols.txt`.

## Two dumps

The prototype is found in two forms. This project uses the original one. The
other, usually called the "crack", differs in 55 bytes: at 0x151B0-0x151BB,
0x151E0-0x151FB, 0x3842840-0x384284B and 0x3923C40-0x3923C4B. The changes switch off
checks that keep the original from running on ordinary hardware.

## Remains of an older build

The older image that was in this space was larger, so its end shows behind the
last file:

| ROM | What it is |
|---|---|
| 0x3B1ECF4 | The last 0x16F88 bytes of an older `DLLS.bin` |
| 0x3B35C7C | Its `DLLS.tab`: the same 796 DLLs, but 0x3044B0 bytes of them against 0x2D3410 now |
| 0x3B3757C | Its `DLLSIMPORTTAB.bin`: 593 entries against 518 now |
| 0x3B37EC0 | `ENVFXACT.bin`, the same as today's |

See [unused content](unused_content.md) for what the difference shows.
