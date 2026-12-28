# Dragon Rock

A stronghold with cannons, mine carts and prisoners. It is not part of the task
list, which ends before it. The [Kamerian Dragon](Bosses.md) waits there.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 2 | `Dragon Rock - Top` | 11 x 8 | 49 | 49 | 480 | -6, -10, 0 |
| 52 | `Dragon Rock - Bottom` | 8 x 8 | 23 | 23 | 340 | 2, -8, -1 |
| 53 | `BOSS Kamerian Dragon` | 2 x 5 | 4 | 4 | 23 | 2, -8, 0 |

The bottom part lies under the top part, and the boss map meets both. The top part
borders on [Willow Grove](Willow-Grove.md).

## In the story

The texts do not name the place in dialogue. These lines fit it:

* Text 504: somebody knows a way into "the rock" and must be protected on the way
  across the plain.
* Text 231: a prisoner would help if the chains were off. Text 233: the freed
  prisoner takes Sabre on his back "to stop the dragon".
* Text 510: Sabre and Tricky find "the last SpellStone" and take it to the
  guardian.

## Objects

| Object | Map | Count | What |
|---|---:|---:|---|
| `DR_EarthWarrior` | 2, 52 | 3, 1 | An [EarthWalker](EarthWalker.md) to ride; the DLL counts his energy |
| `DR_CloudRunner` | 2 | 1 | A [CloudRunner](CloudRunner.md) |
| `DR_HighTop` | 2 | 1 | A [HighTop](HighTop.md) |
| `DR_EarthCallPad`, `DR_CloudCallPad` | 2 | 2, 4 | Pads that call one of them |
| `DR_Shackle`, `DR_BigShackle`, `DR_Cage` | 52, 2, 2 | 2, 2, 1 | Chains and a cage |
| `DR_LaserCannon`, `DR_IonCannon` | 2 | 3, 3 | Cannons |
| `DR_PushCart`, `DR_TrackLever` | 2, 52 | 1, 3 | A mine cart and levers for its track |
| `DR_NiceSharpy` | 52 | 1 | A SharpClaw who takes food |
| `DR_BigSkeetla` | 52 | 4 | |
| `KamerianBoss`, `Nurse` | 53 | 2, 1 | The boss map |

DRAGON ROCK is in the level select but cannot be chosen.

## Sources

* The ROM: texts 231, 233, 504, 510, 553; map data; DLLs 70, 713, 734 and 739.

<!-- categories: Places -->
