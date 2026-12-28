# Golden Plains

Sandy plains between [SwapStone Circle](SwapStone-Circle.md) and the
[Desert Force Point](Desert-Force-Point.md).

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 9 | `Golden Plains` | 6 x 7 | 30 | 30 | 425 | -6, 19, 0 |

## In the story

* "The sands lead the way" (text 313).
* In the rocky outcrops Krystal finds the Portal Spell, called Portable Hole Spell
  in text 314. The pickup `PortalSpell` is placed here and nowhere else.
* The Test of Knowledge should belong here: its map is called `GPShrine`, and the
  plains have shrine pillars. The `Transporter` of the plains points to an unused
  entry of `WARPTAB.bin`, so the link was not finished. No task sends the player
  there.
* The three shrine pillars have a last scene that waits for bit 0x7D0. Nothing in
  this ROM sets it. A [version of the code that is about a month newer](../../docs/kiosk_leftovers.md)
  does, once all three pillars are done.

## Objects

| Object | Count | What |
|---|---:|---|
| `GPBoneHead` | 2 | Bonehead of the [CloudRunner](CloudRunner.md); by its debug text he hands over things |
| `GP_ShrinePillar`, `GP_PillarDoor` | 3, 3 | Pillars around the shrine |
| `GPbonfire`, `PerchObject` | 1, 3 | A bonfire and perches for Kyte |
| `Caictua` | 6 | A cactus-like enemy that throws thorns |
| `GP_ChimneySwipe` | 1 | Enemy |
| `checkpoint4` | 18 | Checkpoints of a race |
| `CRSnowClaw`, `CRSnowBike` | 3, 2 | Riders and bikes |

The checkpoints, riders, bikes and a `CRSpellstone` show that a race on the plains
was built or at least begun. The task list does not mention it.

On a later *Star Fox Adventures* disc the map slot has another use, MazeTest.

## Sources

* The ROM: texts 313, 314, 562; map data; DLL 548.

<!-- categories: Places -->
