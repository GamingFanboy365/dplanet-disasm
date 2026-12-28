# The story from start to end

Can *Dinosaur Planet* be completed? **The ROM of 1 December 2000 cannot.** The story breaks in ten places, the first of them early in Cape Claw. The
[fixed version](fixed_version.md) closes all that are known.

**Nobody has played it in one piece yet.** The steps marked "seen" were watched in the emulator, but each was started by setting game bits or by a warp, and the bosses were beaten by
writing their state, not by fighting. "Read" means concluded from data and code. So there can be more gaps.

```
Krystal: galleon - Warlock Mountain - (Sabre: Ice Mountain - Hollow) - Cape Claw - Discovery Falls - SPIRIT 1
Sabre:   Northern Wastes - DarkIce Mines - STONE 1 - Diamond Bay - Volcano - SPIRIT 2
Krystal: Moon Mountain - CloudRunner Fortress - STONE 2 - Golden Plains - Desert Force Point
Sabre:   Walled City - T. rex - STONE 3 - Diamond Bay - Volcano - moon seeds
Krystal: Moon Mountain Pass - SPIRIT 3
Sabre:   Walled City (sun, moon) - SPIRIT 4 - Dragon Rock - LAST STONE - dragon - Drakor - credits
```

## The ten breaks

| Break | What happened | What the fixed version does | Whose idea |
|---|---|---|---|
| Key items | Picking up most key items for the first time crashed the game: gold nugget, keys, cogs, crystals, T. rex teeth, sun and moon stone. The scene that shows the item needs an object that they do not have. (Crash seen for the nugget and the sun stone; the others by their data.) | They are picked up without a scene, as items seen before are | Ours |
| First stone | The boss of the DarkIce Mines never gave the first SpellStone | He does | Rare's stone; the place where it is given is ours |
| No fall | After that boss Sabre fell out of the world | A doorway to a layer without a map does nothing | Bug fix |
| Volcano act 2 | The Volcano Force Point was in act 1 on every visit, and three robots of act 2 had records in an older layout | The act follows the stones already placed; the robots have the newer layout | Rare's level; the rule for the act is concluded |
| T. rex | Its death led back to the title screen | Rare's scene with the third stone plays, then Sabre is back in the Walled City | Rare's scene, our link |
| Moon seeds | Four seeds are counted and planted, but none exist | Four seeds lie in the tree hollow of SwapStone Hollow after the third stone is placed | **Ours**: the objects (the unused `FireNut`) and their places. The hints in text and speech are Rare's |
| SwapStone | It sent the third and fourth spirit to acts of Warlock Mountain where they have no place | It uses acts 4 and 5, as the shrines do | Rare's acts |
| City act 2 | The second visit to the Walled City was never set, and no way led to the shrine | It is set after the third spirit; the door for sun and moon stone leads to the shrine | Rare's act, stones and shrine. **Ours**: the copied door and the warp |
| To the dragon | No warp, path or doorway leads to the arena of the Kamerian Dragon | The scene of the last stone in Dragon Rock leads there | **Ours**: the warp |
| The end | The dragon could not die, the arena of Drakor crashed, and nothing started the credits or ended them | Dragon, talk, Drakor, last scene, credits, first screen | Rare's fights, scenes and credits. **Ours**: the links and the place behind the credits |

The code is in [`fixes/story.s`](../fixes/story.s), the changes to the data in `story()` of [`tools/dino/restore.py`](../tools/dino/restore.py).

## Step by step

Bits are hexadecimal, maps are the numbers in [maps](tables/maps.md). "Tasks" are the game's own numbers; their texts are listed in [Story and Quest](../wiki/github/Story-and-Quest.md).

| # | Tasks | Who | Where | What happens | Break | Checked |
|---:|---|---|---|---|---|---|
| 1 | 1-2 | Krystal | 0 galleon -> 11 Warlock Mountain | Shoot the galleon, meet Kyte (0A0, 0D0). | - | seen: new game, intro, galleon, landing (sure) |
| 2 | 3-5 | Krystal | 11 Warlock Mountain act 1 | Randorn gives the projectile spell (2D), warp crystal (0B4), door above the dock. | - | read (probable) |
| 3 | 6 | Sabre | 23 Ice Mountain | Arrival by the warp (070). | - | read (probable) |
| 4 | 7-9 | Sabre | 23-25 Ice Mountain | Free Tricky (37A), sled race (4D3), Tricky digs (0AB). | - | read (probable) |
| 5 | 10-12 | Sabre | 10 Northern Wastes, 7 SwapStone Hollow | Queen EarthWalker asks for white mushrooms (0BF). The text says ten, the code accepts one or more. | - | seen: the scene with the queen; the rest read (probable) |
| 6 | 13-14 | Sabre -> Krystal | 7 SwapStone Hollow | SwapStone awake: 15A and 887; swap: case 6 of its scene. | - | read; the menu of the stone seen (probable) |
| 7 | 15-18 | Krystal | 14 SwapStone Circle act 1, 29 Cape Claw | Scarabs for the guard (088), gold nugget (395), cage and shield spell (3B0, 1D7), cell key and Kyte (2C5), portcullis (615). | Key items | seen: crash at the nugget in the original, picked up after the repair; the rest read (sure) |
| 8 | 19-20 | Krystal | 14 SwapStone Circle acts 3, 8 | LightFoot fight, beacons. | - | read (probable) |
| 9 | 21-24 | Krystal | 6 Discovery Falls, 31 DFShrine | Test of combat; spirit 1 (FD), Warlock Mountain act 2. | - | read (probable) |
| 10 | 25-26 | Krystal | 14 SwapStone, 11 Warlock Mountain act 2 | SwapStone sends to Warlock Mountain; place of spirit 1 sets 277. | - | menu and warp of the stone seen (with spirit 2, 4, 8), placing read (probable) |
| 11 | 27-30 | Sabre | 10 Northern Wastes act 1/2 | SnowHorn guardian, frost weeds (22B), mine door (104). | - | read (probable) |
| 12 | 31-39 | Sabre | 19 DarkIce Mines | Shackle key, bridge cogs, truth horn, cell key, way down (22E). | Key items | read (keys have no scene object); shackle key: the test could not aim at it (probable) |
| 13 | 40 | Sabre | 28 DarkIce boss | Boss sets 210; should give stone 1 (123). | First stone | seen: 123, 46D, 210 set, warp 55 (end state of the boss set by hand) (sure) |
| 14 | 41-42 | Sabre | 27/19 tunnel, 10 Northern Wastes | Warp 55 arrives in the tunnel under the mine; guardian activates the stone. | No fall | seen: Sabre fell out of the world, now stands; guardian read (sure) |
| 15 | 43-46 | Sabre | 35 Diamond Bay act 1 | Log, PointBack, egg. | - | read (probable) |
| 16 | 47-50 | Sabre | 4 Volcano Force Point act 1 | Stone 1 placed: 877 (SpellPlace #151). The temple itself gives 123, 83B, 22B, 83C, 4E9, 63C (test aid left in). | - | read (probable) |
| 17 | 51-54 | Sabre | 39 DBShrine, 11 Warlock Mountain act 3 | Test of strength, spirit 2, placed: 316. | - | SwapStone to act 3 seen, rest read (probable) |
| 18 | 56-58 | Krystal | 14 SwapStone Circle act 9, 12 Moon Mountain Pass | Chief gives the key (611). (Task 55 has no text.) | - | read (probable) |
| 19 | 59-68 | Krystal | 43 CloudRunner Fortress | Prison key, power crystals, five babies, treasure, race: stone 2 (2E8). | Key items | read: keys and crystals have no scene object; other events wait for 8FC, 51-53, which the repair sets (probable) |
| 20 | 69-70 | Krystal | 9 Golden Plains | Portal spell (5BD). | Key items | read: PortalSpell has no scene object (probable) |
| 21 | 71-73 | Krystal | 21 Desert Force Point act 1 | Block, power ducts, stone 2 placed (5F3). Only act 1 is ever used; that is enough. | - | read (probable) |
| 22 | 74 | Krystal -> Sabre | 9 Golden Plains, 14 SwapStone Circle | Mirage, 4B8, swap. | - | read (probable) |
| 23 | 75-81 | Sabre | 36 EarthWalker Temple, 13 Walled City act 1 | King, beacons 7F9/7FA (switches 7ED/7EE), two T. rex teeth 81E/81D, door 25A/25B. | Key items | read: teeth have no scene object (probable) |
| 24 | 82 | Sabre | 48 T. rex | The dead T. rex threw the game back to the title page. | T. rex | seen: 820, 83B, scene 723, back in Walled City (death set by hand) (sure) |
| 25 | 83 | Sabre | 13 Walled City | King activates stone 3. His scene (948) is placed nowhere; stone 3 works without it. | - | read; scene missing, the chain goes on (probable) |
| 26 | 84-88 | Sabre | 35 Diamond Bay act 2+, 4 Volcano Force Point | Second log and egg, 63C/63D. | - | read (probable) |
| 27 | 89-90 | Sabre | 4 Volcano Force Point act 2 | Act always 1; robots of act 2 had an old record layout. Robots give 4F1, 4F2, 4F5 -> lifts and pads -> SpellPlace #123 -> 878. | Volcano act 2 | seen: act 2 after 877, robot carries 4F1; robot fight, lifts and pads read (sure) |
| 28 | 91-92 | Sabre -> Krystal | 8 SwapStone Hollow, lower floor (tree hollow) | Four moon seeds counted in 86A: nothing gave them. | Moon seeds | seen: four seeds appear after 878, 86A = 4 (sure) |
| 29 | 93-95 | Krystal | 12 Moon Mountain Pass, 32 MMShrine | Plant seeds, gas vents move the asteroid (88B, 88C, 88A), test of fear. Shrine sets Warlock Mountain act 4. | - | read; the shrine does not give the spirit, act 4 of Warlock Mountain does (probable) |
| 30 | 96-97 | Krystal | 11 Warlock Mountain act 4 | Spirit 3 placed: 317. | SwapStone | dead end only when she goes back through the SwapStone; seen: act 4 after the repair (sure) |
| 31 | 98-102 | Sabre | 13 Walled City act 2 | Sun and moon stone (201, 202/243), gates (814/815), shrine: act 2 was never set and there was no door and no way to the shrine. | City act 2, Key items | seen: crash at the sun stone in the original; act 2, gates, door 81A, warp to the shrine after the repair (sure) |
| 32 | 103-105 | Sabre | 33 ECShrine, 11 Warlock Mountain act 5 | Test of skill, spirit 4 placed: 318. | SwapStone | as 96-97; seen: act 5 after the repair; test and placing read (sure) |
| 33 | 106 | Sabre -> Krystal | 7 SwapStone Hollow | Last task with a text. SwapStone Circle act 7 is set by nothing found; not needed. | - | read (probable) |
| 34 | - | Sabre | 37 Willow Grove, 2/52 Dragon Rock | From SwapStone Hollow through Willow Grove (only a test set-up) on foot. EarthWarrior, HighTop, CloudRunner, cannon; the last spellstone: scene 858 (7CC -> 7CD). | - | floors joined by calculation (walls not looked at); scene 858 seen; the way through Dragon Rock read; whether Sabre may use the portal spell there: not checked (probable) |
| 35 | - | Sabre | 53 Kamerian Dragon | No path and no warp led into the arena; the dragon could not die; its end led nowhere. | To the dragon, The end | seen: 7CD -> arena, ten simulated hits -> 4D7 -> talk 996 -> 81F -> Drakor (sure) |
| 36 | - | Sabre | 44 Drakor | Flying maps 91 and 95 have no record: crash. End scene set its bit at the start. | The end | seen: fight runs; end after a simulated hit: 929, diamond 7AE, 919 (sure) |
| 37 | - | - | menu 15 credits, 11 Warlock Mountain | Credits ran over no map and never ended. | The end | seen: all pages, then Game Select (sure) |

## Worth knowing

* The task list ends at 106. For Dragon Rock, the dragon and Drakor there are scenes and speech but no tasks.
* The scene of the last stone says that it must go back to the Guardian. Nothing for that was found in the ROM, and the fixed version skips it.
* Dragon Rock can probably be reached early on foot through Willow Grove, so the ending could be reached without most of the game. This is calculated from the floors only. There is no lock.
* Help for testing was left in: the Volcano Force Point gives several items at its start, the Desert Force Point and the Golden Plains one each. It makes some gaps softer.
* The queen EarthWalker's text says ten white mushrooms, the code is content with one.

## Not checked

* Playing any level from start to end, and all steps marked "read".
* Beating the bosses and robots by fighting.
* The shackle key in the DarkIce Mines: the test could not aim at it.
* The Volcano Force Point behind the first robot of act 2, and Dragon Rock between arrival and the last stone.
* Saving and loading between the steps that use new bits (81A, 81F, 820, 821, 701, 706, 709, 70B).
* A real console.
