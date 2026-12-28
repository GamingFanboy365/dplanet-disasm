# Krazoa Shrines

Each of the eight shrines tests the hero and gives a
[Krazoa spirit](Krazoa.md). The map names only have the letters of a place. The
level select in DLL 70 lists the tests by name together with the map numbers, so
the pairs in this table are certain.

| Test | Map | Name in the ROM | Place |
|---|---:|---|---|
| Combat | 31 | `DFShrine` | [Discovery Falls](Discovery-Falls.md) |
| Strength | 39 | `DBShrine` | [Diamond Bay](Diamond-Bay.md) |
| Fear | 32 | `MMShrine` | [Moon Mountain Pass](Moon-Mountain-Pass.md) |
| Skill | 33 | `ECShrine` | [Walled City](Walled-City.md) by the task list; transporter in the [EarthWalker Temple](EarthWalker-Temple.md) map |
| Knowledge | 34 | `GPShrine` | probably [Golden Plains](Golden-Plains.md) |
| Character | 41 | `CCShrine` | probably [Cape Claw](Cape-Claw.md) |
| Sacrifice | 40 | `NWShrine` | probably [Northern Wastes](Northern-Wastes.md) |
| Magic | 42 | `WGShrine` | probably [Willow Grove](Willow-Grove.md) |

"Probably" means that only the letters of the map name point to the place. For the
first four, the transporters and the tasks confirm it. The transporters of the
others lead to unused entries of `WARPTAB.bin`.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 31 | `DFShrine` | 2 x 5 | 6 | 6 | 67 | 24, -27, 0 |
| 32 | `MMShrine` | 2 x 5 | 6 | 6 | 57 | 21, -27, 0 |
| 33 | `ECShrine` | 2 x 4 | 6 | 6 | 62 | 21, -21, 0 |
| 34 | `GPShrine` | 2 x 4 | 6 | 6 | 95 | 24, -21, 0 |
| 39 | `DBShrine` | 2 x 5 | 6 | 6 | 66 | 18, -27, 0 |
| 40 | `NWShrine` | 2 x 5 | 6 | 6 | 62 | 18, -21, 0 |
| 41 | `CCShrine` | 2 x 5 | 6 | 6 | 59 | 15, -27, 0 |
| 42 | `WGShrine` | 2 x 5 | 6 | 6 | 58 | 15, -21, 0 |
| 20 | `Krazoa Shrine` | 2 x 4 | 6 | 6 | 46 | none |
| 22 | `krazchamber` | 2 x 4 | 6 | 6 | 1 | none |

All shrines have the same ground plan of six blocks and stand in a group at the
edge of the world grid. `Krazoa Shrine` (map 20) and `krazchamber` (map 22) have no
place in the world and look like earlier versions; map 22 is empty except for a
start point.

## The tests

* **Combat**: fighting skill is rewarded (text 268).
* **Strength**: press the A button fast (text 296).
* **Fear**: "Never run from your fears" (text 339). `MMSH_Scales`, a figure of
  [General Scales](General-Scales.md), belongs to it.
* **Skill**: watch closely (text 347). There are 6 cups, and one
  object is called `ECSH_SpiritCup`: the spirit hides in one of them.
* **Knowledge**: 6 scenes and six things to choose from. Debug
  text in DLL 474 tells where to put the root, nugget, egg, gem, barrel and plant.
  Each belongs to an event of the story.
* **Sacrifice**: `NWSH_Sacrifice` and a cutscene actor `NWSH_Tricky`. What has to
  be done is not in the texts.
* **Character**: things to move and a laser beam. The texts say nothing more.
* **Magic**: torches and flying enemies (`WGSH_Torch`, `WGSH_flybaddie`).

Texts 530 to 536 are short sayings that may belong to the shrines, such as
"Fighting isn't always the answer".

## Sources

* The ROM: texts 268, 296, 339, 347, 530 to 536; map data; DLLs 70, 434 to 436 and
  466 to 492.

<!-- categories: Places, Story -->
