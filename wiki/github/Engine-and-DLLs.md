# Engine and DLLs

The game is split in two. A core of about 560,000 bytes of code stays in memory: the
engine, libultra and the loader. Everything else sits in 796 overlays, which the
strings in the ROM call DLLs. They are loaded when needed and can be placed at any
address.

| DLLs | Number | What |
|---|---:|---|
| 1 to 103 | 103 | Engine modules, menus, cameras |
| 104 to 185 | 82 | Effect scripts for `modgfx` |
| 186 to 208 | 23 | Effect scripts for `projgfx` |
| 209 to 796 | 588 | Behaviour of objects |

## Main modules

| DLL | Name | Job |
|---:|---|---|
| 1 | hud | Displays during play |
| 2 | camcontrol | Picks the camera (DLLs 84 to 103) |
| 3 | animseq | Plays cutscenes |
| 4 | race | Checkpoints and positions |
| 5, 6 | amseq, amsfx | Music and sound effects |
| 7 to 11 | newday, newfog, newclouds, newstars, newlfx | Day and night, fog, clouds, stars, light effects |
| 13 to 17 | expgfx, modgfx, projgfx, partfx | Particles and effects |
| 18, 33 | objfsa, baddiecontrol | State machines, enemies |
| 21, 22 | gametext, subtitles | Texts |
| 26 | curves | Paths |
| 29, 31 | gameplay, savegame | Game state, saves |
| 30 | tasktext | Names and clues of the tasks |

The names of the modules come from strings in the ROM and from a list on a later
*Star Fox Adventures* disc.

## Objects

Everything placed in a map is an object: characters, doors, triggers, lamps. There are
1,269 definitions, and 1,238 of them name a DLL. The maps hold 13,870 placements.
Object names are at most 15 letters long, so many are cut off, such as
`SHqueenearthwal`. Most start with a short code for the place:

| Code | Place | Code | Place |
|---|---|---|---|
| `BW` | BlackWater Canyon | `KT` | RedEye boss |
| `CC` | Cape Claw | `MMP` | Moon Mountain Pass |
| `CF` | CloudRunner Fortress | `NW` | Northern Wastes |
| `CR` | CloudRunner race | `RD` | Rolling Demo |
| `DB` | Diamond Bay | `SB` | Galleon |
| `DF` | Discovery Falls | `SC` | SwapStone Circle |
| `DFP` | Desert Force Point | `SH` | SwapStone Hollow |
| `DIM`, `DIM2` | DarkIce Mines | `SP` | Swap Store |
| `DR` | Dragon Rock | `VFP` | Volcano Force Point |
| `GP` | Golden Plains | `WC` | Walled City |
| `IM` | Ice Mountain | `WG` | Willow Grove |
| `KP` | Krazoa Palace | `WL`, `WM` | Warlock Mountain |

`SH` after a code (`DFSH`, `MMSH` and so on) stands for the
[shrine](Krazoa-Shrines.md) of that place.

## Texts and speech

`GAMETEXT.bin` holds 610 texts in six languages. Only English is complete. In
subtitles each line has a time in milliseconds or a command, as text 4 explains.
Speech is stored as MPEG audio. The ROM credits the Miles Sound System for it (text
242).

## Debug text

Many DLLs still hold messages for the developers, though the code that printed them is
mostly gone. They tell what the DLL does and sometimes name the source file, for
example `gameplay.c`, `curves.c` and `krystal.c`.

## More

* [ROM layout](../../docs/rom_layout.md)
* [DLL format and loader](../../docs/dll_format.md)
* [Objects](../../docs/objects.md) and [File formats](../../docs/file_formats.md)
* [Emulator](../../docs/emulator.md)
* [Diddy Kong Racing Heritage](Diddy-Kong-Racing-Heritage.md)

## Sources

* The ROM: core, DLLs, object list; text 242.

<!-- categories: Technical -->
