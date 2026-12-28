# EarthWalker Temple

A temple map that is not joined to the world. It has a name and
283 objects, but no place on the world grid, so the player cannot walk
there.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 36 | `EarthWalker Temple` | 8 x 8 | 36 | 36 | 283 | none |

* 38 of its objects use definitions that no longer exist. They are gaps
  from an older state of the game.
* It shares many objects with the [Walled City](Walled-City.md): a sun stone, a
  moon stone, aperture, dial, bridge, laser beams.
* 8 patrol robots (`EWTrobotpatrolB`) guard it.
* It holds the only placed fishing net (`fishingnetColle`), an item the texts call
  Fishing Net.
* Its `Transporter` leads to warp 40, the Test of Skill. See
  [Krazoa Shrines](Krazoa-Shrines.md).

The level select still knows it: EARTHWALKER TEMPLE and ENERGY DEMO both ask for
this map, the second with a different start value.

In the story, Randorn arrived in a chamber under an EarthWalker temple (text 71),
and the king used one to call for help (text 517).

## Sources

* The ROM: texts 3, 71 and 517; map data; DLL 70.

<!-- categories: Places, Unused -->
