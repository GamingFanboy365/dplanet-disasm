# DarkIce Mines

A mine in the ice, run by the [SharpClaw](SharpClaw.md) with enslaved
[SnowHorn](SnowHorn.md). The first [SpellStone](SpellStones.md) is at the
bottom.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 19 | `DarkIce Mines Level 1` | 7 x 11 | 38 | 38 | 643 | -12, 8, 0 |
| 27 | `DarkIce Mines Level 2` | 6 x 6 | 24 | 24 | 780 | -12, 11, -1 |
| 28 | `BOSS Galdon DIM3` | 3 x 2 | 5 | 5 | 67 | -11, 12, -2 |
| 46 | `DarkIce Mines - Caves` | 3 x 2 | 3 | 3 | 3 | -11, 6, -1 |
| 47 | `DarkIce Mines - Lava` | 3 x 2 | 3 | 3 | 1 | -10, 4, -1 |

The parts lie one below the other: the first level on layer 0, the second on
layer -1, the boss on layer -2. Maps 46 and 47 are small and nearly empty. The
entrance is in the [Northern Wastes](Northern-Wastes.md).

## In the story

* A broken bridge leads in (text 274). A SnowHorn in chains is freed with a key
  and carries Sabre through the main gate (texts 275 and 276).
* The Horn of Truth lies across a ravine that only a believer can cross: "step
  into the void" (texts 198 and 278). `DIMMagicBridge` is the likely object.
* With the horn Sabre calls a SnowHorn and rides through a blizzard, then takes a
  bike into the mine (texts 279 and 280).
* On the second level he finds Belina Te in a cell (texts 202 and 281) and
  reaches the bottom (text 282).
* Tricky digs the tunnel to the boss (text 283). See [Bosses](Bosses.md).

## Objects

| Object | Map | Count | What |
|---|---:|---:|---|
| `DIMSnowHorn1` | 19 | 4 | SnowHorn to ride |
| `DIMAlpineRoot`, `DIMAlpineRoot2` | 19 | 2, 9 | Their food |
| `DIMTent` | 19 | 12 | SharpClaw camp |
| `DIMCannon` | 19 | 1 | A cannon on a moving map part (`dimcannon`, map 72) |
| `DIMBridgeCogMai` | 19 | 2 | Cog machine of the bridges |
| `DIMTruthHornPli` | 19 | 1 | Plinth for the horn |
| `IMSnowBike` | 19 | 2 | Bikes |
| `DIM2PrisonMammo` | 27 | 2 | Prisoners |
| `DIM2Conveyor`, `DIM2FlameBurst` | 27 | 1, 4 | Machines and traps |
| `DIM2PuzzleRock`, `DIM2PuzzlePad`, `DIM2PuzzleDoor` | 27 | 1, 1, 2 | A puzzle |
| `DIM_Boss` | 28 | 1 | Galadon |
| `Spellstone` | 28 | 1 | The first SpellStone |

In the level select, DARKICE MINES TWO asks for map 26, the animation test map,
and not for map 27. The number was probably never updated.

## Sources

* The ROM: texts 3, 175, 186, 198 to 203, 274 to 284, 565; map data; DLL 70.

<!-- categories: Places -->
