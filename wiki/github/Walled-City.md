# Walled City

An old city of temples, now the home of the RedEyes. The
[SharpClaw](SharpClaw.md) hold the King [EarthWalker](EarthWalker.md) here.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 13 | `Walled City` | 9 x 13 | 52 | 52 | 614 | -14, -4, 0 |
| 48 | `BOSS TRex` | 4 x 5 | 16 | 16 | 175 | -22, -13, 0 |

It borders on [SwapStone Hollow](SwapStone-Hollow.md) and
[Diamond Bay](Diamond-Bay.md). Map 48 is the arena of the RedEye leader; warps
join the two maps.

## In the story

* Tricky's mother opens the way (texts 319 and 538).
* Tricky's FLAME makes a RedEye angry and starts a chase (text 321). Ten teeth
  open the city (text 322).
* The king is found outside the temple (text 323). He says that the RedEye leader
  has the [SpellStone](SpellStones.md) (text 517).
* Sun and moon beacons are lit (text 324), teeth open the boss door (text 325).
  See [Bosses](Bosses.md).
* On the second visit Sabre collects the sun stone and the moon stone. The moon
  stone only shows at night (texts 344 and 345). Both open the shrine of the
  Test of Skill (texts 346 and 347).

## Objects

| Object | Count | What |
|---|---:|---|
| `WCKingEarthWalk` | 1 | The king |
| `WCTrex` | 2 | RedEyes |
| `WCTrexTooth`, `WCTrexStatue` | 2, 2 | Silver and gold teeth and two statues |
| `WCSunStone`, `WCMoonStone`, `WCBeacon` | 2, 2, 2 | Stones and beacons |
| `WCPushBlock`, `WCTile` | 8, 8 | Sun and moon block puzzles, checked by DLL 779 |
| `WCFloorTile`, `WCSunTempleLase` | 24, 10 | Floor tiles and laser beams |
| `WCTempleBridge`, `WCTempleDial` | 2, 2 | |
| `VampireBat`, `SHkillermushroo` | 8, 4 | Enemies |

Many of the same temple objects stand in the unused map
[EarthWalker Temple](EarthWalker-Temple.md). The transporter to the Test of Skill
is in that map too, not in the Walled City. So the temple was probably moved here
from there.

## Sources

* The ROM: texts 3, 319 to 327, 343 to 347, 517, 538; map data; DLL 779.

<!-- categories: Places -->
