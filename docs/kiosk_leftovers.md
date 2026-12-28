# Dinosaur Planet on the Star Fox Adventures demo disc

*Dinosaur Planet* became *Star Fox Adventures* for the GameCube
([Wikipedia](https://en.wikipedia.org/wiki/Star_Fox_Adventures)). A demo disc for shops from E3 2002
still carries a large part of the Nintendo 64 project. This page lists what it says about
*Dinosaur Planet*. The later game itself is not the subject.

"ROM" is the Nintendo 64 build of 1 December 2000, "disc" is the demo disc. All numbers were
measured on the files of both. The disc has 2,916 files.

## Overview

| Find | Why it matters |
|---|---|
| [`DLLS.bin`](#code-dllsbin) | A complete Nintendo 64 code file from another build, close to the ROM's |
| [`.changed` files](#dates) | Show when Nintendo 64 files were last changed: November 2000 to 3 January 2001 |
| [`STORYBOARD.bin`](#storyboards) | 92 drawings of the CloudRunner Fortress story with Krystal and Kyte |
| [`INCLUDE.bin`, `LEVELNAMES.bin`](#name-lists-of-1999) | Names of objects, levels, DLLs and game bits from early 1999, when the hero was Timber |
| [`MAPINFO.bin`, `OBJECTS.bin`, `GAMETEXT.bin`](#maps-objects-and-texts) | What was kept, renamed or cut |
| [`MPEG.bin`](#sound) | All speech clips of the ROM, plus four |
| [`default.dol`](#defaultdol) | A GameCube program of May 2001 that still calls itself "Dino Planet" |
| [Textures](#pictures) | N64 buttons, unchanged item icons, "SABRE'S ADVENTURE..." |
| [Racing game files](#diddy-kong-racing) | Files that go back to *Diddy Kong Racing* |

## Dates

69 files end in `.changed`. Each holds four bytes: the time of the last change of the file next to it, in seconds
since 1970. The proof is `SKYANIM.bin.changed`: it gives 9 July 2000, 23:17 UTC, and
the file listing `out` on the same disc says "Jul 10 00:17" for that file.

| Date (UTC) | Files |
|---|---|
| 9 July 2000 | `SKYANIM` |
| 16-29 November 2000 | `TABLES`, `ANIMCURVES`, `OBJSEQ2CURVE`, `VOXMAP`, `CAMACTIONS`, `LACTIONS` |
| 1 December 2000, 16:57 | `FONTS`, `CACHEFONTS...` (the ROM was built at 09:19 that day) |
| 7 December 2000 | `SFX`, `AMBIENT`, `MUSIC`, `AUDIO`, `MUSICACTIONS` |
| 3 January 2001, 14:49-15:03 | `SCREENS`, `TEXTABLE`, `ANIM`, `MODELS`, `MAPS`, `BLOCKS`, `MPEG`, `GAMETEXT` and others |
| 3 January 2001, 16:04-16:05 | `DLLS`, `DLLSIMPORTTAB`, `OBJECTS`, `OBJSEQ`, `SAVEGAMES` and others |

So the Nintendo 64 files were rebuilt on 3 January 2001, about a month after the ROM. The
times belong to the originals. Some of the files next to them were converted for
the GameCube later (`MODELS`, `BLOCKS`, `TEX0`, `ANIM`), so a file is not always as old as its date.

**`out`** is a listing of the project folder as it was on 7 August 2000, with files from January 1999 on. It gives the
long names that are cut to 8 letters elsewhere, for example `CACHEFONTSTAB.bin`,
`OBJEVENTS.bin`, `ENVFXACTIONS.bin` and `SAVEGAMES.bin`.

## Code: `DLLS.bin`

2,979,392 bytes of big-endian MIPS code: DLLs in the [same format](dll_format.md) as the ROM's.
The GameCube cannot run it, so it is a true leftover. `DLLS.tab` beside it is only 32 bytes, a header without a table.
The DLLs can still be found by their own headers.

| | ROM | Disc |
|---|---:|---:|
| DLLs | 796 | 800 |
| Import table, addresses | 518 | 586 |
| Highest import address | 0x800BCE30 | 0x80101BE0 |

* 790 DLLs exist in both. 663 of them are the same apart from addresses, 741 are more than 95 % alike, and
  19 are less than 80 % alike.
* The high import addresses mean that the core of that build was as large as that of the older debug
  build [behind the last file of the ROM](unused_content.md#an-older-bigger-build-behind-the-last-file).
* The date above, 3 January 2001, fits a build that is slightly newer than the ROM.

Only in the ROM: DLLs 100, 247 (`PinPonBaddie`), 248 (`PirahnaBaddie`), 250 (`TurtleBaddie`), 549
(`GP_ShrinePillar`) and 688 (`DBstealerworm`). The three enemies are [placed nowhere in the ROM](unused_content.md#2-not-placed-in-any-map).

Only on the disc: ten DLLs. Two can be named:

| Offset | What it is |
|---|---|
| 0x27CAA0 | 4,980 instructions, with the text "BADDIE:SnowWorm Unknown message". Probably the rewritten `DBstealerworm` |
| 0x2839A0 | "Sending Out A Sand Thief": the thieves of Diamond Bay |
| 0xBDAD0, 0xE0930, 0x1521C0, 0x1535E0, 0x154BF0, 0x214A40, 0x2206D0, 0x220DB0 | Not identified |

Most rewritten, with the share of code that stayed the same:

| DLL | Same | DLL | Same |
|---|---:|---|---:|
| `MagicDust` | 39 % | `CFBlastedRoof` | 59 % |
| `CFTreasureDoor` | 43 % | `CFbarrel` | 60 % |
| `ZBomb` | 46 % | `menu_pause` | 62 % |
| `DB_egg` | 47 % | `hud` | 65 % |
| `PerchObject` | 50 % | `GP_LevelControl` | 67 % |
| `CFSlideDoor1` | 56 % | `menu_warp` | 71 % |

The names Fox, Arwing, Andross, Slippy and Pepper do not occur in this code.

## Files that did not change

| File | Compared with the ROM |
|---|---|
| `AMBIENT`, `MUSIC`, `SKYANIM` (`.bin` and `.tab`), `LACTIONS.bin`, `SAVEGAME.tab`, `SCREENS.tab` | The same, apart from zero bytes at the end |
| `VOXOBJ`, `CACHEFONTS...` | Empty in both |
| `SFX.bin`, `AUDIO.bin`, `ENVFXACTIONS.bin` | 99 % of the disc's data is also in the ROM |
| `ANIMCURVES.bin`, `CAMACTIONS.bin` | 98 % |
| `MUSICACTIONS.bin` | 95 % |
| `MPEG.bin` | 92 % by blocks; by clips see [Sound](#sound) |
| `MODLINES.bin` | 81 % |
| `GAMETEXT.bin` | 44 % |
| `HITS.bin`, `MAPS.bin` | 20 %, 6 % |
| `MODELS`, `TEX0`, `TEX1`, `BLOCKS`, `ANIM` | 0 %: converted to GameCube formats |

The percentages are shares of 32-byte blocks. The compressed Nintendo 64 sound and music files are probably not used by the
GameCube game, which has its own sound folders.

## Storyboards

`STORYBOARD.bin` (794,292 bytes, 22 March 1999 in `out`) holds 92 drawings of 320 x 240 pixels. Each is packed like other files of the
game and has 3 bits of grey per pixel. They tell the story of CloudRunner Fortress, with **Krystal and Kyte** as the
heroes. There is no Fox. Scenes 2, 7, 9, 10 and 17 have no drawings, and one of 5 and 6 is missing too.

| Scene | Drawings | What happens |
|---|---:|---|
| 1 | 18 | In a canyon a CloudRunner flies towards Krystal and Kyte. An angular spaceship shoots it down. Dying, it says that General Scales and his army are in the fortress and that Kyte's mother needs her |
| 3 | 1 | In a tunnel Krystal says that General Scales "doesn't have technology like this!" |
| 4 | 22 | From a hiding place they see Scales ask the CloudRunner Queen for the SpellStone. "You will never know." She is struck down and dies; her last words are: "No Krystal, your time has arrived. You must revive the Krazoa. Remember the Krazoa." Kyte is beside herself. A hovering robot shoots Krystal |
| 5 or 6 | 3 | Krystal wakes up in a cell. A spiny Guardian is a prisoner too |
| 8 | 5 | She frees him. He could have freed himself: "I needed to know you could be trusted". He is blind |
| 11 | 6 | Kyte tells of her uncle, cast out of the tribe long ago because he wanted the fortress for himself. He now helps Scales, and Krystal has just helped him escape |
| 12 | 9 | Through a grate they watch the treasure being taken away, and hear that Scales will get rid of the uncle later. Kyte has an idea: "I think we're going to need that dynamite" |
| 13 | 7 | The uncle meets Kyte after some 200 years in the wilderness. Scales orders him to take back "what's rightfully yours" |
| 14 | 13 | Krystal beats the uncle in a fight. Scales watches: "saves me the trouble". The uncle is sorry, takes the dynamite and runs after Scales into a tunnel, which explodes |
| 15 | 1 | "We've collected everything, let's return to the Guardian" |
| 16 | 2 | The Guardian sends Krystal to her last test: "Enter the trap rooms" to find the SpellStone |
| 18 | 5 | Scales is alive and holds the Guardian. Without him the SpellStone cannot be used |

What the ROM still has of this:

| In the drawings | In the ROM |
|---|---|
| Trap rooms | Map 17, `CloudRunner - TrapRooms`: finished rooms without a single object, outside the world |
| Treasure rooms, dungeon | Maps 15 and 16 |
| Guardian, uncle | Objects `CFGuardian` and `CFPrisonUncle` |
| Hovering robot | Objects `RobotPatrol` and `RobotLaserFire` (placed nowhere) |
| Spaceship | Object `SpaceShip`, number 80 (placed nowhere) |
| Dynamite | Object `Dynamite`, number 1169 (placed nowhere) |

## Name lists of 1999

**`INCLUDE.bin`** (24 February 1999) holds 446 names with numbers, sorted by prefix. They look like
constants for a script tool.

| Prefix | Names | Contents |
|---|---:|---|
| `OBJ_` | 163 | Objects. **Number 0 is `Timber`**, 31 is `Krystal`; there is no Sabre. Also `BigDino`, `NastyTrain`, `GrumpyMammoth`, `FieldGun`, `SphereTest`, `XmasTree`, `MammothCart` |
| `CNT_` | 77 | Kinds of objects |
| `DLL_` | 62 | Engine DLLs: `NEWDAY`, `NEWFOG`, `PARTFX`, `GAMETEXT`, `EEPROM`, `RUMBLE`, `SIDEKICKS`, `CURVES` and others. The source of many names in [this repository](tables/dlls.md) |
| `BIT_` | 50 | Game bits, such as `CanSwapToTimber`, `CanSwapToKrystal`, `NW_grumpyfed` |
| `TXT_` | 37 | Menu texts, among them `TIMBER`, `GAMEBOY`, `MULTIPLAYER`, `CHARSELECT` and Controller Pak messages |
| `LEV_` | 26 | Levels, among them `Yeti_Mountain`, `Snowball_Mines`, `Krazoa_Hall`, `Test_Room` |
| `TAB_` | 23 | Tables, such as `growth_ages`, `cheatcodes`, `weaponstable` |
| `FSA_` | 8 | Characters with behaviour tables: Timber, Krystal, Tricky, Kyte, SharpClaw, SnowWorm, ThornTail, Swapstone |

Timber the tiger, from *Diddy Kong Racing*, was the first hero of the game
([Nintendo Life](https://www.nintendolife.com/news/2021/02/rares_cancelled_n64_project_dinosaur_planet_originally_starred_the_cute_tiger_from_diddy_kong_racing)).
This file shows that he still was in February 1999, beside Krystal and with the swapping of heroes already planned.
No later file on the disc has his full name, except for an empty `TIMBERHELP.bin` next to an empty `KRYSTALHELP.bin`.

**`LEVELNAMES.bin`** (21 March 1999) lists the levels in four languages, of which three are English
and the fourth just says "Japanese". Names not used later: "Yeti Mountain", "Snowball Mines", "Test Room", "Force Point 1", "Krazoa Hall".

**`animtest.sqs`** names 18 test sequences. Among them `sabre_mindread`, `sabre_portalSpell`, `sabre_giveit`,
`dim_play_truth_horn`, `krystal_playcloudcall`, `krystal_snuffit`, `krystal_deathbydrowning`, `kry_heatExhaustion`
and `hologram_blast`.

## Maps, objects and texts

### Maps

`MAPINFO.bin` has 117 entries (98 in the ROM). The first 55 have the same order in both. Twenty of
them are marked "ZNot Used":

| Map | Name in the ROM | Map | Name in the ROM |
|---:|---|---:|---|
| 1 | Front End2 | 36 | EarthWalker Temple |
| 3 | Krazoa Palace | 37 | Willow Grove |
| 6 | Discovery Falls | 42 | WGShrine |
| 15 | CloudRunner - Treasure | 45 | WMinsert |
| 17 | CloudRunner - TrapRooms | 46 | DarkIce Mines - Caves |
| 20 | Krazoa Shrine | 47 | DarkIce Mines - Lava |
| 24 | NewIceMt2 | 49 | MikesLava |
| 25 | NewIceMt3 | 53 | BOSS Kamerian Dragon |
| 30 | InsideGalleon | 55 | (new entry) Duster Cave |
| 35 | Diamond Bay | 57 | (new entry) a link named "CloudRunner2Rac..." |

Six of the seven levels that were already [outside the world](unused_content.md#maps-outside-the-world) in the ROM
are marked: 1, 17, 20, 36, 45 and 49. The seventh, `krazchamber` (22), is not.

Renamed:

| Map | ROM | Disc |
|---:|---|---|
| 0 | Front End | Ship Battle |
| 5 | Rolling Demo | Rolling Demo - Just In Case |
| 7, 8 | SwapStone Hollow, SwapStone Hollow 2 | ThornTail Hollow, and its underground part |
| 9 | Golden Plains | MazeTest |
| 10 | Northern Wastes | SnowHorn Wastes |
| 11 | Warlock Mountain | Krazoa Palace |
| 14 | SwapStone Circle | LightFoot Village |
| 21, 50 | Desert Force Point | Ocean Force Point |
| 28 | BOSS Galdon DIM3 | BOSS DarkIce |
| 31, 32, 33, 34, 39 | DFShrine, MMShrine, ECShrine, GPShrine, DBShrine | Test Of Combat, Fear, Skill, Knowledge, Strength |
| 38 | BlackWater Canyon | ArWing Level - Andross |
| 40 | NWShrine | BOSS Scales |
| 41 | CCShrine | World Map |
| 51 | Swap Store | Shop |
| 54 | Magic Cave - Small | Magic Cave - Small\Big |

The names of the tests fit the ROM: its level select calls the same shrines "TEST OF COMBAT", "TEST OF FEAR" and so on.

### Objects

`OBJECTS.bin` on the disc has 1,526 objects (1,269 in the ROM), with names cut to 11 characters. 476 names of the ROM are gone and
728 are new. Still there:

* `Sabre`, `Krystal` and `Tricky`, objects 2 to 4. No object is called just `Fox`; his name is only in others, such as `fox_shield`,
  `FrontFox` and `ARWArwingFo`. So the place of the hero is probably still `Sabre`.
* `AnimSabre`, `AnimKyte`, `KytesMum`.
* The shrines of Willow Grove (`WGSH_...`) and Diamond Bay (`DBSH_...`), and the Diamond Bay eggs and thieves.
* `SpaceShip`, `N64logo`, `Rarelogo`.

Gone are among others `Kyte` as a sidekick, the fishing net, the food bags, most of Willow Grove, and `KrazoaText`.

`OBJECTS.bin2` (49,152 bytes) is a second, shorter object file that starts with `DummyObject`.

### Texts

`GAMETEXT.bin` has 688 texts (610 in the ROM). 301 of the first 610 are exactly the same. How many texts contain a name:

| Name | ROM | Disc |
|---|---:|---:|
| Sabre | 24 | 11 |
| Krystal | 28 | 14 |
| Kyte | 13 | 4 |
| Randorn | 11 | 3 |
| Swapstone | 15 | 3 |
| Warlock | 16 | 5 |
| Fox | 5 | 72 |

Some old lines that were missed in the rewriting:

* "Good, now let's swap to Sabre."
* "Use the Horn wisely Sabre. It will summon help in times of need."
* "I think you'll make a wonderful queen Kyte,"
* "Krystal!  Try shooting the cannon!"
* "I sure hope Randorn's right about this place."
* "You must be Fox, Randorn spoke very highly of you." In the last one the new hero meets the old wizard.
* "N64 EXPANSION PAK NOT INSTALLED."

The newer texts in the folder `gametext` no longer name Sabre, Kyte or Randorn.

## Sound

* **`MPEG.bin`**: the ROM has 1,033 speech clips. Every one of them is on the disc, byte for byte. The disc has four more:
  numbers 669, 670, 748 and 749.
* **`MUSIC.bin`, `AMBIENT.bin`**: the same as in the ROM.
* **`musyxbin/starfox/starfox.h`**, made on 2 January or 1 February 2001 ("2/1/2001"), lists 861 sound names for the GameCube.
  Many are from the older game: `kyte_help`, `kyte_wizzard`, `sabrepush161`, groups starting with `sa_` and `kr_`, and even
  `timb_...`, which look like sounds of Timber. Songs in it include `swapstone_circle`, `discovery_falls_theme`,
  `inside_warlock`, `mammoth_theme` and `test_of_sacrifice`.

## Pictures

* **`SCREENS.bin`** has the same two pictures as the ROM, "SABRE'S ADVENTURE..." and "KRYSTAL'S ADVENTURE...",
  converted to the GameCube's pixel format. So these were still being converted after the change to the GameCube.
* **`frontend/TEX0.bin`** keeps the icons of the Nintendo 64 HUD:
  * 515 to 519 and 522 to 525: yellow C buttons of the Nintendo 64 controller, alone and together with icons for Kyte, Tricky, the bag and the
    book. The ROM has the same pictures as 546 to 548 and 551 to 554.
  * 526 to 528: square portraits. The ROM has Krystal, Kyte, Sabre and Tricky (555 to 558). On the disc Kyte and
    Tricky are the same, and **Fox stands where Sabre was**.
  * Item icons as in the ROM: fish, meat, SpellStones, moon and sun stones, T. rex teeth, coins and spells.
  * 884 to 1014: 131 pieces of the small maps, in the order of the ROM's 912 to 1042. 130 have the same size.
* The texture folders `swaphol`, `cloudtreasure` and `Copy of swaphol` have GameCube buttons instead. In all of
  them the first pictures are still the fonts and aiming frames that come from *Diddy Kong Racing*.

## `default.dol`

The disc has two programs. The game is `_main.dol`. `default.dol` (3,336,256 bytes) is an older one, with library
dates of 22 and 23 May 2001. It is not needed by the game.

* It gives "Dino Planet" as its name.
* It contains the names of some 370 source files. Many belong to DLLs of the ROM, such as `camcontrol.c`, `objfsa.c`,
  `cagekyte.c`, `WMlevcontrol.c` and `sharpClaw.c`. They helped to name DLLs here.
* Texts of the old story are still in it: "What's happening to you Randorn?", "Sabre Is Just Glad Your Alive",
  "You Followed Later With Sabre", "Krystal! How Is My Son?" and "And Arrived On Dinosaur Planet".
  Level names include "SwapStone Circle" and "Warlock-Mountain".
* It mixes both games: it also has briefings that mention an "E3 mission".

In an emulator it starts and sets up sound, then looks for the sound files `/audio/starfox.poo`, `.pro`, `.sdi` and `.sam`,
which are not on the disc. It loads the texts, maps, objects and even the Nintendo 64 DLL tables (`DLLS.tab`, `DLLSIMPO.bin`).
Then it stops with the error "GXInitTexObj: width too large" before any picture appears. Probably the data files on the disc are newer than
the program. `DLLSIMPO.bin`, the short-named copy of the import table, contains only zeros.

## Diddy Kong Racing

Files that go back to Rare's racing game of 1997. `out` dates most of them to January to March 1999:

| File | Bytes | Contents |
|---|---:|---|
| `FRONTTEXT.bin` | 11,104 | Menu texts of *Diddy Kong Racing* in four languages, 186 per language: "HI, I'M TT.", "SILVER COIN", "TROPHY RACE", "HOVERCRAFT", ghost data on the Controller Pak. Most of its bytes are also in that game's ROM |
| `TEX.bin` | 2,249,728 | 850 textures. 427 are in the released game, 423 are in no version of it: earlier characters, signs and race display |
| `TRACKS.bin` | 54,544 | Four level models. Two are those of the released game; the other two were most likely made after it |
| `PARTICLES.bin` | 1,896 | 79 kinds of particles; the released game has 70 |
| `TRIGGERS.bin` | 19,200 | 120 kinds of object behaviour; the released game has 75 |
| `WEATHERTEX.bin` | 28 | List of the six pictures for the weather, with other numbers |
| `LEVELS.bin`, `CAMANIMS.bin`, `OBJFSAS.bin`, `SFXEVENTS.bin` | | Two of them (`CAMANIMS`, `SFXEVENTS`) are from September 1999. No block of them was found in the racing game's ROM |

The comparison texture by texture is in
[dkr64-disasm](https://github.com/GamingFanboy365/dkr64-disasm/blob/main/docs/star_fox_adventures_demo.md).
None of these files is in the ROM of December 2000. For what the ROM itself keeps of that game, see
[unused content](unused_content.md#diddy-kong-racing).

The file formats of the disc are described in
[sfa-e32002-disasm](https://github.com/GamingFanboy365/sfa-e32002-disasm/blob/main/docs/formats.md), the project for that game.

## Smaller things

* `mod6` and `mod36` (`.tex`, `.blk`) list source names of textures, such as `DFwaterfallnew3`, `MMProcktotemple` and `DIMBOSScrkflr01`.
* Empty folders `dbay` and `dfalls`, probably Diamond Bay and Discovery Falls. The folders `swaphol`, `Copy of swaphol` and `swapholbot` still use
  the old name of SwapStone Hollow, as does the file `swaphollow`.
* `LEMMINGDLLS.tab` is filled with 0xFF. What it was for is unknown.
* `modules/dino.str` holds one line, "baddies/testmod.plf".

## Not found

* No separate Nintendo 64 program or ROM image, and no core code to go with `DLLS.bin`.
* No Nintendo 64 models, blocks or textures: those files are all converted.
