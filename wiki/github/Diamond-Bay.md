# Diamond Bay

A coast with a tide, a [Krazoa shrine](Krazoa-Shrines.md) and the way to the
[Volcano Force Point](Volcano-Force-Point.md). The river from
[SwapStone Hollow](SwapStone-Hollow.md) ends here (text 139).

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 35 | `Diamond Bay` | 6 x 9 | 31 | 31 | 651 | -15, -1, 0 |

It borders on SwapStone Hollow, the [Walled City](Walled-City.md) and the
Volcano Force Point.

## In the story

* Sabre arrives on a log (text 288).
* A PointBack dinosaur has lost her eggs to rising water and thieves (texts 76
  and 124 to 128). For an egg she helps the hero into the temple; she asks again
  at every visit with a [SpellStone](SpellStones.md) (texts 290, 330, 331 and
  546).
* The map shows the place of a magic diamond, which opens the route to the volcano
  (texts 81 and 82).
* The shrine opens when some enemies are beaten (text 295). It holds the Test of
  Strength (text 296).

## Objects

| Object | Count | What |
|---|---:|---|
| `DBPointMum`, `DB_egg`, `DBbignest` | 1, 9, 1 | The PointBack, her eggs and the nest |
| `DBstealerworm` | 2 | By its name, an egg thief |
| `DBDiamond` | 4 | Diamonds |
| `DBlgtbeam`, `DBScaleTile`, `DBSpike` | 4, 6, 10 | Traps and puzzles |
| `DBKillBot`, `DBNatShield`, `DBshooterball` | 1, 3, 3 | A robot, shields and turrets |
| `SandGrabber`, `WG_Tentacle`, `WG_PollenCannon` | 5, 3, 3 | Enemies |
| `ZBomb` | 6 | Bombs |

Debug messages in DLL 663 print a flood level and the case that no eggs are left.
DLL 662 prints when an egg is stolen.

## After this ROM

On a later *Star Fox Adventures* disc the map is labelled as not used, and all but one of its 651
objects are gone. But the disc also has a version of its landscape, still in Nintendo 64 format, that is
probably newer than this ROM. The domed cave, here an empty shell of 88 triangles, is finished there: 530 triangles
with a round pedestal in the middle, strips of stone on the floor, brackets on the walls and a skylight. Details are in
[docs/kiosk_leftovers.md](../../docs/kiosk_leftovers.md#mod49bin-diamond-bay-in-nintendo-64-format).

## Sources

* The ROM: texts 76 to 82, 124 to 128, 139, 288 to 296, 328 to 332, 527, 546,
  551; map data; DLLs 658, 662 and 663.

<!-- categories: Places -->
