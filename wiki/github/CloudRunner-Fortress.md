# CloudRunner Fortress

The seat of the [CloudRunner](CloudRunner.md) queen, high above
[Moon Mountain Pass](Moon-Mountain-Pass.md). The [SharpClaw](SharpClaw.md) have
taken it when [Krystal](Krystal.md) arrives.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 12 | `CloudRunner Fortress` | 10 x 6 | 30 | 30 | 910 | -15, 29, 0 |
| 15 | `CloudRunner - Treasure` | 5 x 4 | 7 | 6 | 130 | -20, 28, -1 |
| 16 | `CloudRunner - Dungeon` | 2 x 2 | 2 | 2 | 137 | -18, 31, 0 |
| 17 | `CloudRunner - TrapRooms` | 6 x 4 | 6 | 6 | 0 | none |
| 43 | `CloudRunner - Race` | 10 x 6 | 24 | 24 | 137 | -20, 29, -2 |

The treasure caves and the race lie below the fortress. Map 17, the trap rooms,
has six blocks of scenery and no objects, and it has no place in the world. It is
unused.

## In the story

* [General Scales](General-Scales.md) asks the queen for the SpellStone and kills
  her (texts 16 to 20 and 304).
* Krystal is locked up, meets the guardian Bonehead and escapes with the Illusion
  Spell (text 305).
* She restores the power with crystals (text 306), rescues
  [Kyte](Kyte.md) from the royal chambers (text 307) and five babies (text 308).
* She stops the SharpClaw who are carrying off the gold (text 309).
* Through a drained pool she reaches the treasure caves (text 310). Scales has
  waited for her to do the work and takes the stone (text 49). She wins it back in
  a jet bike race (text 311), and Bonehead activates it (text 312).

## Objects

| Object | Map | Count | What |
|---|---:|---:|---|
| `CFWindLift`, `CFWindSwitch` | 12 | 3, 11 | Lifts on wind |
| `CFPowerBase` | 12 | 3 | Bases for the three power crystals |
| `CFCloudBaby` | 12, 15 | 3, 1 | Babies. The fifth is in the galleon (map 30) |
| `CFGoldenPerch`, `CFKyteGoldPerch` | 12 | 5, 1 | Golden perches |
| `RobotAnimPatrol`, `RobotAnimPatro2` | 12 | 6, 3 | Patrol robots with a beam |
| `InfoPoint` | 12, 16 | 6, 2 | Signs (texts 573 to 580) |
| `CFSupTreasureCh`, `CFTreasureChest` | 15 | 5, 1 | Treasure chests |
| `CFPrisonCage`, `CFPrisonGuard`, `CFPrisonUncle` | 16 | 4, 1, 1 | Cages, a guard and "uncle" |
| `CFGuardian` | 16, 43 | 1, 1 | Bonehead |
| `CRFuelTank`, `CRSpellstone` | 43 | 13, 1 | Fuel for the bike and the prize |

The bike's DLL has the debug text "RAN OUT OF FUEL". It is never shown: the function
that would print it is switched off in this build.

## Storyboards

92 drawings of the fortress's story from March 1999 survive on a later *Star Fox
Adventures* demo disc. In them the CloudRunner Queen, Kyte's mother, dies, Kyte's
uncle sides with General Scales and is sorry in the end, and the way to the
SpellStone leads through the trap rooms. The scenes are listed in
[Star Fox Adventures leftovers](../../docs/kiosk_leftovers.md#storyboards).

## Sources

* The ROM: texts 3, 16 to 26, 49, 241, 303 to 312, 552, 573 to 580; map data;
  DLL 732.

<!-- categories: Places -->
