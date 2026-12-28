# Volcano Force Point

One of the Force Point Temples, in a volcano next to
[Diamond Bay](Diamond-Bay.md). The temples draw magic energy from inside the
planet. [SpellStones](SpellStones.md) stop the flow (texts 146 and 148).

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 4 | `Volcano Force Point` | 7 x 10 | 33 | 33 | 648 | -25, -5, 0 |

## In the story

* The gateway lies beyond Diamond Bay. The PointBack's gift opens it (texts 291
  and 546).
* Each SpellStone opens its own path through the temple. Sabre places the first
  stone on the first visit (texts 292 to 294) and the third on the second (texts
  332 to 334).

## Objects

| Object | Count | What |
|---|---:|---|
| `VFP_SpellPlace` | 2 | Places for a SpellStone |
| `VFP_statuea`, `VFP_statueb`, `VFP_statueball` | 6, 4, 2 | Statues; the clue of text 292 is to look at them closely |
| `VFPDragHead` | 12 | Dragon heads that breathe fire (`VFPDragBreath`) |
| `VFP_lavapool`, `VFP_flamepoint` | 14, 4 | |
| `VFPLift1`, `VFPLift2`, `VFPLift3` | 1, 2, 1 | Lifts |
| `BigScorpionRobo`, `ScorpionRobot` | 5, 2 | Robots |

Object number 699, `VFP_ObjCreator`, makes more objects during play.

## Sources

* The ROM: texts 146, 148, 291 to 294, 332 to 334, 546, 554; map data.

<!-- categories: Places -->
