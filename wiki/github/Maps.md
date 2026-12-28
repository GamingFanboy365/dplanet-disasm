# Maps

The ROM has 98 maps. Maps 0 to 54 are places. Maps 55 to 97 are small moving parts,
such as lifts, blocks and a ship's deck, which the engine carries around as
objects.

A map is a grid of cells, each 640 units wide. A cell holds one block of scenery
or nothing. One block can be used in several cells. "Objects" counts every entry
of the object list, including triggers, paths and lights that the player never
sees.

"World position" is the place of the map's origin on the world grid: x, z and
layer. Layer 0 is the main level, higher numbers are above it. "None" means that
the map is not in the world.

## Places

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position | Article |
|---:|---|---|---:|---:|---:|---|---|
| 0 | `Front End` | 12 x 7 | 84 | 1 | 5 | -23, -24, 0 | [General Scales Galleon](General-Scales-Galleon.md) |
| 1 | `Front End2` | 2 x 5 | 6 | 6 | 1 | none | [Small and Test Maps](Small-and-Test-Maps.md) |
| 2 | `Dragon Rock - Top` | 11 x 8 | 49 | 49 | 480 | -6, -10, 0 | [Dragon Rock](Dragon-Rock.md) |
| 3 | `Krazoa Palace` | 14 x 9 | 59 | 59 | 415 | 10, 35, 0 | [Krazoa Palace](Krazoa-Palace.md) |
| 4 | `Volcano Force Point` | 7 x 10 | 33 | 33 | 648 | -25, -5, 0 | [Volcano Force Point](Volcano-Force-Point.md) |
| 5 | `Rolling Demo` | 8 x 8 | 22 | 22 | 49 | 17, -16, 0 | [Small and Test Maps](Small-and-Test-Maps.md) |
| 6 | `Discovery Falls` | 6 x 6 | 26 | 26 | 946 | -5, 28, 0 | [Discovery Falls](Discovery-Falls.md) |
| 7 | `SwapStone Hollow` | 7 x 6 | 24 | 24 | 479 | -14, -5, 0 | [SwapStone Hollow](SwapStone-Hollow.md) |
| 8 | `SwapStone Hollow 2` | 2 x 5 | 7 | 7 | 57 | -13, -4, -1 | [SwapStone Hollow](SwapStone-Hollow.md) |
| 9 | `Golden Plains` | 6 x 7 | 30 | 30 | 425 | -6, 19, 0 | [Golden Plains](Golden-Plains.md) |
| 10 | `Northern Wastes` | 8 x 8 | 34 | 34 | 534 | -12, -2, 0 | [Northern Wastes](Northern-Wastes.md) |
| 11 | `Warlock Mountain` | 12 x 13 | 83 | 57 | 720 | 19, -1, 0 | [Warlock Mountain](Warlock-Mountain.md) |
| 12 | `CloudRunner Fortress` | 10 x 6 | 30 | 30 | 910 | -15, 29, 0 | [CloudRunner Fortress](CloudRunner-Fortress.md) |
| 13 | `Walled City` | 9 x 13 | 52 | 52 | 614 | -14, -4, 0 | [Walled City](Walled-City.md) |
| 14 | `SwapStone Circle` | 6 x 5 | 18 | 18 | 445 | -3, 24, 0 | [SwapStone Circle](SwapStone-Circle.md) |
| 15 | `CloudRunner - Treasure` | 5 x 4 | 7 | 6 | 130 | -20, 28, -1 | [CloudRunner Fortress](CloudRunner-Fortress.md) |
| 16 | `CloudRunner - Dungeon` | 2 x 2 | 2 | 2 | 137 | -18, 31, 0 | [CloudRunner Fortress](CloudRunner-Fortress.md) |
| 17 | `CloudRunner - TrapRooms` | 6 x 4 | 6 | 6 | 0 | none | [CloudRunner Fortress](CloudRunner-Fortress.md) |
| 18 | `Moon Mountain Pass` | 9 x 8 | 22 | 22 | 555 | -9, 29, 0 | [Moon Mountain Pass](Moon-Mountain-Pass.md) |
| 19 | `DarkIce Mines Level 1` | 7 x 11 | 38 | 38 | 643 | -12, 8, 0 | [DarkIce Mines](DarkIce-Mines.md) |
| 20 | `Krazoa Shrine` | 2 x 4 | 6 | 6 | 46 | none | [Krazoa Shrines](Krazoa-Shrines.md) |
| 21 | `Desert Force Point Bottom` | 5 x 5 | 14 | 14 | 475 | 1, 16, -1 | [Desert Force Point](Desert-Force-Point.md) |
| 22 | `krazchamber` | 2 x 4 | 6 | 6 | 1 | none | [Krazoa Shrines](Krazoa-Shrines.md) |
| 23 | `NewIceMt1` | 5 x 6 | 14 | 14 | 64 | -2, 3, 2 | [Ice Mountain](Ice-Mountain.md) |
| 24 | `NewIceMt2` | 6 x 5 | 18 | 18 | 49 | 2, 8, 1 | [Ice Mountain](Ice-Mountain.md) |
| 25 | `NewIceMt3` | 4 x 9 | 20 | 20 | 79 | -4, 8, 0 | [Ice Mountain](Ice-Mountain.md) |
| 26 | `Animtest` | 8 x 7 | 22 | 21 | 16 | 2, -27, 0 | [Small and Test Maps](Small-and-Test-Maps.md) |
| 27 | `DarkIce Mines Level 2` | 6 x 6 | 24 | 24 | 780 | -12, 11, -1 | [DarkIce Mines](DarkIce-Mines.md) |
| 28 | `BOSS Galdon DIM3` | 3 x 2 | 5 | 5 | 67 | -11, 12, -2 | [DarkIce Mines](DarkIce-Mines.md) |
| 29 | `CapeClaw` | 10 x 10 | 96 | 62 | 873 | 2, 26, 0 | [Cape Claw](Cape-Claw.md) |
| 30 | `InsideGalleon` | 1 x 3 | 3 | 3 | 58 | -7, -28, 0 | [General Scales Galleon](General-Scales-Galleon.md) |
| 31 | `DFShrine` | 2 x 5 | 6 | 6 | 67 | 24, -27, 0 | [Krazoa Shrines](Krazoa-Shrines.md) |
| 32 | `MMShrine` | 2 x 5 | 6 | 6 | 57 | 21, -27, 0 | [Krazoa Shrines](Krazoa-Shrines.md) |
| 33 | `ECShrine` | 2 x 4 | 6 | 6 | 62 | 21, -21, 0 | [Krazoa Shrines](Krazoa-Shrines.md) |
| 34 | `GPShrine` | 2 x 4 | 6 | 6 | 95 | 24, -21, 0 | [Krazoa Shrines](Krazoa-Shrines.md) |
| 35 | `Diamond Bay` | 6 x 9 | 31 | 31 | 651 | -15, -1, 0 | [Diamond Bay](Diamond-Bay.md) |
| 36 | `EarthWalker Temple` | 8 x 8 | 36 | 36 | 283 | none | [EarthWalker Temple](EarthWalker-Temple.md) |
| 37 | `Willow Grove` | 4 x 5 | 13 | 13 | 174 | -8, -4, 0 | [Willow Grove](Willow-Grove.md) |
| 38 | `BlackWater Canyon` | 10 x 7 | 50 | 50 | 534 | 0, 32, 0 | [BlackWater Canyon](BlackWater-Canyon.md) |
| 39 | `DBShrine` | 2 x 5 | 6 | 6 | 66 | 18, -27, 0 | [Krazoa Shrines](Krazoa-Shrines.md) |
| 40 | `NWShrine` | 2 x 5 | 6 | 6 | 62 | 18, -21, 0 | [Krazoa Shrines](Krazoa-Shrines.md) |
| 41 | `CCShrine` | 2 x 5 | 6 | 6 | 59 | 15, -27, 0 | [Krazoa Shrines](Krazoa-Shrines.md) |
| 42 | `WGShrine` | 2 x 5 | 6 | 6 | 58 | 15, -21, 0 | [Krazoa Shrines](Krazoa-Shrines.md) |
| 43 | `CloudRunner - Race` | 10 x 6 | 24 | 24 | 137 | -20, 29, -2 | [CloudRunner Fortress](CloudRunner-Fortress.md) |
| 44 | `BOSS Drakor` | 5 x 4 | 9 | 9 | 14 | 7, 8, 0 | [Bosses](Bosses.md) |
| 45 | `WMinsert` | 3 x 3 | 4 | 4 | 4 | none | [Warlock Mountain](Warlock-Mountain.md) |
| 46 | `DarkIce Mines - Caves` | 3 x 2 | 3 | 3 | 3 | -11, 6, -1 | [DarkIce Mines](DarkIce-Mines.md) |
| 47 | `DarkIce Mines - Lava` | 3 x 2 | 3 | 3 | 1 | -10, 4, -1 | [DarkIce Mines](DarkIce-Mines.md) |
| 48 | `BOSS TRex` | 4 x 5 | 16 | 16 | 175 | -22, -13, 0 | [Walled City](Walled-City.md) |
| 49 | `MikesLava` | 3 x 2 | 3 | 3 | 1 | none | [Small and Test Maps](Small-and-Test-Maps.md) |
| 50 | `Desert Force Point Top` | 2 x 5 | 6 | 6 | 89 | 1, 17, 0 | [Desert Force Point](Desert-Force-Point.md) |
| 51 | `Swap Store` | 3 x 3 | 5 | 5 | 112 | -1, -1, 0 | [Swap Store](Swap-Store.md) |
| 52 | `Dragon Rock - Bottom` | 8 x 8 | 23 | 23 | 340 | 2, -8, -1 | [Dragon Rock](Dragon-Rock.md) |
| 53 | `BOSS Kamerian Dragon` | 2 x 5 | 4 | 4 | 23 | 2, -8, 0 | [Dragon Rock](Dragon-Rock.md) |
| 54 | `Magic Cave - Small` | 2 x 5 | 1 | 1 | 6 | -3, -27, 0 | [Small and Test Maps](Small-and-Test-Maps.md) |

Notes:

* Not on the world grid: 1, 17, 20, 22, 36, 45 and 49.
* The player sees other names in a few places: SNOWHORN WASTES for map 10 (text
  559), and VOLCANO FORCE POINT TEMPLE for map 4 (text 554). Texts 551 to 567 are
  the signs. 13 maps have a `LevelName` object that shows one. There is a
  sign text for the Desert Force Point, Warlock Mountain and Golden Plains too,
  but no `LevelName` object in those maps.
* 130 of the 1,102 blocks are not used by any map.

## How the places are joined

Neighbours on the same layer of the world grid:

| Place | Borders on |
|---|---|
| [SwapStone Hollow](SwapStone-Hollow.md) | Northern Wastes, Walled City, Diamond Bay, Willow Grove |
| [Northern Wastes](Northern-Wastes.md) | SwapStone Hollow, DarkIce Mines, Ice Mountain |
| [Diamond Bay](Diamond-Bay.md) | SwapStone Hollow, Walled City, Volcano Force Point |
| [Willow Grove](Willow-Grove.md) | SwapStone Hollow, Dragon Rock |
| [SwapStone Circle](SwapStone-Circle.md) | Discovery Falls, Golden Plains, Cape Claw, BlackWater Canyon |
| [Discovery Falls](Discovery-Falls.md) | SwapStone Circle, Moon Mountain Pass, BlackWater Canyon |
| [Moon Mountain Pass](Moon-Mountain-Pass.md) | Discovery Falls, CloudRunner Fortress |
| [Golden Plains](Golden-Plains.md) | SwapStone Circle, Desert Force Point |
| [Cape Claw](Cape-Claw.md) | SwapStone Circle, BlackWater Canyon, Krazoa Palace |

So the world has two halves that do not touch: Sabre's around SwapStone Hollow and
Krystal's around SwapStone Circle. [Warlock Mountain](Warlock-Mountain.md) and the
[SwapStones](SwapStones-and-Warpstones.md) join them.

## Moving parts

| Map | Name in the ROM | Blocks | Objects |
|---:|---|---:|---:|
| 55 | `dfpodium` | 1 | 1 |
| 56 | `dfcradle` | 1 | 1 |
| 57 | `dfcavehatch1` | 1 | 1 |
| 58 | `dfcavehatch2` | 1 | 1 |
| 59 | `scstatue` | 1 | 2 |
| 60 | `galleonship` | 1 | 36 |
| 61 | `cfgalleon` | 1 | 2 |
| 62 | `cfgangplank` | 1 | 1 |
| 63 | `nwtreebridge` | 1 | 1 |
| 64 | `cfdungeonblock` | 1 | 1 |
| 65 | `cloudrunnermap` | 1 | 1 |
| 66 | `cfledge` | 1 | 1 |
| 67 | `cfcolumn` | 1 | 1 |
| 68 | `nwboulder` | 1 | 1 |
| 69 | `cfprisondoor` | 1 | 1 |
| 70 | `cfprisoncage` | 1 | 1 |
| 71 | `nwtreebridge2` | 1 | 1 |
| 72 | `dimcannon` | 1 | 2 |
| 73 | `dimpushblock` | 1 | 1 |
| 74 | `dimcannonbase` | 1 | 1 |
| 75 | `dimhornplinth` | 1 | 2 |
| 76 | `nwshcolpush` | 1 | 1 |
| 77 | `dim2lift` | 1 | 1 |
| 78 | `dim2icefloe` | 1 | 1 |
| 79 | `dim2icefloe1` | 1 | 1 |
| 80 | `dim2icefloe2` | 1 | 1 |
| 81 | `cfliftplat` | 1 | 1 |
| 82 | `imspacecraft` | 1 | 8 |
| 83 | `dimbossgut` | 1 | 0 |
| 84 | `shlily` | 1 | 1 |
| 85 | `vfpslide1` | 1 | 1 |
| 86 | `vfpslide2` | 1 | 1 |
| 87 | `drpushcart` | 1 | 7 |
| 88 | `drliftplat` | 1 | 5 |
| 89 | `drhighplat` | 1 | 1 |
| 90 | `dim2stonepillar` | 1 | 1 |
| 91 | `bossdrakorrock` | 3 | 0 |
| 92 | `wcbouncycrate` | 1 | 1 |
| 93 | `wcpushblock` | 1 | 1 |
| 94 | `wctemplelift` | 1 | 1 |
| 95 | `kameriancolumn` | 1 | 0 |
| 96 | `dbstepstone` | 0 | 1 |
| 97 | `vfppushblock` | 1 | 1 |

Four of them have odd data: 83, 91 and 95 have no objects, and 96 has no block.

## Sources

* The ROM: `MAPINFO.bin`, `MAPS.bin`, `globalma.bin`, `WARPTAB.bin`. The formats are
  in [File formats](../../docs/file_formats.md).

<!-- categories: Places, Technical -->
