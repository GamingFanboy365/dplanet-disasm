# BlackWater Canyon

A canyon with a river between [SwapStone Circle](SwapStone-Circle.md),
[Cape Claw](Cape-Claw.md) and [Discovery Falls](Discovery-Falls.md).

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 38 | `BlackWater Canyon` | 10 x 7 | 50 | 50 | 534 | 0, 32, 0 |

No task and no other text mentions it. It has 16 river currents,
a log to ride (`BWLog`), 10 small crates and
10 magic plants, but no characters. In SwapStone Circle a door
named `SC_BWC_door` should lead here.

The level select has BLACKWATER CANYON and BLACKWATER BOSS. Neither can be chosen.
Which boss that was is unknown.

DLL 793 handles the log and prints "Water too high" in one error case. DLL 794
animates transparency (its error message names the file `BWalphaanim.c`), and DLL
795 runs the level.

On a later *Star Fox Adventures* disc the map slot is used for a different level,
an Arwing flight.

## Sources

* The ROM: map data; DLLs 70, 793, 794 and 795.

<!-- categories: Places -->
