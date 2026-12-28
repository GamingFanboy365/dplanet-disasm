# Tricky

Tricky is [Sabre's](Sabre.md) sidekick: the young prince of the
[EarthWalker](EarthWalker.md) tribe and the son of its king and queen.

## In the story

* [General Scales'](General-Scales.md) SharpClaw hold him prisoner at
  [Ice Mountain](Ice-Mountain.md). Sabre frees him (text 251).
* His mother is ill. He and Sabre collect ten white mushrooms for her (texts 94
  and 95).
* His father is a prisoner in the [Walled City](Walled-City.md) and turns out
  to be a guardian of a [SpellStone](SpellStones.md). Tricky is to take on that
  duty one day (text 517).

## Commands

Text 3 holds the names and descriptions. Text 100 is the lesson in which Tricky
explains the menu.

| Command | Text 3 | Use |
|---|---|---|
| HEEL | Returns your sidekick back to you | |
| FIND | Uncover the things only sidekicks can | Digs through cracks and snow (texts 253 and 283) |
| FLAME | Set fire to stuff | Starts the RedEye chase in the Walled City (text 321) |
| DISTRACT | GuardClaws cannot resist this | Taught in text 540, needed for text 272 |
| GUARD | Stops baddies nicking stuff | A gift from his father (text 524) |
| PLAY | Throw the ball and watch him go | Needs the ball |

RIDE also stands in the list, without a description. Which animal it was meant
for is unknown.

Tricky's food is the blue mushroom (texts 3 and 599). The red mushroom is
described as "Flame Fuel".

## In the ROM

| Object | Number | Notes |
|---|---:|---|
| `Tricky` | 3 | The sidekick, DLL 211 |
| `AnimTricky` | 4 | Actor for cutscenes, DLL 214 |
| `SHtricky` | 559 | SwapStone Hollow |
| `NWtricky` | 551 | Northern Wastes; its code handles the menu lesson |
| `NWtrickyball` | 538 | The ball |
| `TrickyGuard` | 1232 | A spot for the GUARD command, placed in Dragon Rock |
| `NWSH_Tricky` | 906 | Test of Sacrifice, not placed in a map |

Debug messages in DLL 211 name his states: spot finding and distracting,
walking to the edge to flame, guarding, growling, and warning of enemies with a
bark. He moves inside "walk groups", areas of the map that DLL 25 looks up, and
is pushed back when he leaves them.

## Sources

* The ROM: texts 3, 94, 95, 100, 251, 253, 272, 283, 321, 517, 524, 540, 599;
  DLLs 25, 211 and 497.

<!-- categories: Characters -->
