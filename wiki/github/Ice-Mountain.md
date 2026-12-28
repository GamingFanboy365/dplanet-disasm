# Ice Mountain

Three maps, one above the other, where [Sabre](Sabre.md) races a SharpClaw on
bikes. The map names are `NewIceMt1` to `NewIceMt3`.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 23 | `NewIceMt1` | 5 x 6 | 14 | 14 | 64 | -2, 3, 2 |
| 24 | `NewIceMt2` | 6 x 5 | 18 | 18 | 49 | 2, 8, 1 |
| 25 | `NewIceMt3` | 4 x 9 | 20 | 20 | 79 | -4, 8, 0 |

The bottom of the mountain meets the [Northern Wastes](Northern-Wastes.md).

## In the story

* Prince [Tricky](Tricky.md) is held here. The switch is above the prison door
  (text 251).
* A SharpClaw calls Sabre slow and wants to race "first to bottom" (texts 61 to
  63). To win the race of the task list, Sabre has to overtake the second
  SharpClaw (text 252).
* There were to be more challenges: a harder race and one in which all crates
  must be smashed (texts 64 to 66). The prize of text 67 is not named.
* Tricky then digs a tunnel out of the area (text 253).

Text 596 explains the jet bike: push forward to go faster, pull back to slow
down, dodge left and right.

## Objects

| Object | Count | What |
|---|---:|---|
| `checkpoint4` | 82 | Checkpoints of the race, on all three maps |
| `IMSnowBike` | 1 | Sabre's bike |
| `IMSnowClaw`, `IMSnowClaw2` | 1, 1 | The two rivals |
| `IMSnowClawBike`, `IMSnowClawBike2` | 1, 1 | Their bikes |
| `IMPrisonGate` | 1 | Tricky's prison |
| `IMAnimSpaceCraf` | 1 | A space craft, with rings and thrusters as separate objects |
| `IMIcicle` | 13 | Icicles |
| `SnowWormSmall` | 4 | |

DLL 4 works out the positions in the race from the checkpoints. The same library serves the race
in [CloudRunner Fortress](CloudRunner-Fortress.md).

## Sources

* The ROM: texts 61 to 67, 251 to 253, 596; map data; DLL 4.

<!-- categories: Places -->
