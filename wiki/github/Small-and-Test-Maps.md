# Small and Test Maps

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 1 | `Front End2` | 2 x 5 | 6 | 6 | 1 | none |
| 5 | `Rolling Demo` | 8 x 8 | 22 | 22 | 49 | 17, -16, 0 |
| 26 | `Animtest` | 8 x 7 | 22 | 21 | 16 | 2, -27, 0 |
| 49 | `MikesLava` | 3 x 2 | 3 | 3 | 1 | none |
| 54 | `Magic Cave - Small` | 2 x 5 | 1 | 1 | 6 | -3, -27, 0 |

* **Front End2** (1) holds one object, a cutscene camera. It has no place in the
  world.
* **Rolling Demo** (5) is a stage for a scene that plays by itself: two T. rex, a
  running log, General Scales, two CloudRunners, a HighTop and
  4 SharpClaw. A creature named `Nutter` is placed only here.
* **Animtest** (26) has one of many things: crates, a basket, magic plants, a
  SharpClaw, a boulder, a barrel. The name says that it was for testing. It has a
  place in the world grid, far from the land. The level select sends DARKICE MINES
  TWO here.
* **MikesLava** (49) has three blocks and no objects but the start point. It is not
  in the world.
* **Magic Cave - Small** (54) is one block with a magic plant. Its exit leads to
  warp 95, a point in the [Northern Wastes](Northern-Wastes.md). It is the only
  magic cave in the ROM.

The empty map `CloudRunner - TrapRooms` is described in
[CloudRunner Fortress](CloudRunner-Fortress.md), `WMinsert` in
[Warlock Mountain](Warlock-Mountain.md).

## Sources

* The ROM: map data; `WARPTAB.bin`; DLL 70. See also
  [Unused content](../../docs/unused_content.md).

<!-- categories: Places, Unused -->
