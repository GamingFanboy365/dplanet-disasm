# Menus and Cheats

Each menu is a DLL (code overlay). The words come from the game texts.

| DLL | Menu | Texts |
|---:|---|---|
| 60 | First screen: Expansion Pak check, sound credits | 242, 243 |
| 61 | Logos of Nintendo 64 and Rare | - |
| 62 | Language list and PRESS START | 238 |
| 63 | Game select: new, copy, erase, play time | 236 |
| 64 | Name entry: A to Z, `.`, `!` and END | 237 |
| 65 | Options | 239, 501 to 503 |
| 66 | Pause | 0 |
| 67 | Game over: continue, save, use a Duster | 512 |
| 70 | Level select | own text |
| 71 | Small menu: CONTINUE, SWAP, TO WARLOCK | own text |
| 75 | The menu on the C buttons during play | 3 |
| 78 | Credits | 509 |
| 79 | SwapStone menu: WARP, SWAP, SHOP | 511 |

The language list has English, French, German, Spanish, Italian and Japanese. In
the data, texts 236 to 239 are translated into the four other European languages,
and text 501 only into German. Japanese is empty.

## Title screen

The title screen (DLL 62) cannot be reached in the ROM. It has two pages: PRESS START, and then START, OPTIONS and the language. Behind them
the game plays scenes from five places.

* PRESS START is only used when the logos were the screen before it. So Rare meant it to follow the logos, but they lead to the
  game select screen.
* The game select screen says B-CANCEL and the way back is complete, but nothing ever starts it.
* The logo of the game is loaded at once but only drawn after all five scenes, which takes minutes.
* The settings are never loaded after a start.

The [fixed version](../../docs/fixed_version.md) repairs all four: logos, title screen with the logo at the top, game select.

## Skipping scenes

The L button ends a scene, if the scene has a mark for it. 29 of the 866 scenes have one, such as the opening of a new game with Krystal on
the CloudRunner. The game never says so. The [GameCube port](GameCube-Port.md) shows "Start - Skip cutscene" when START is pressed.

## Options

Text 239 lists them: DISPLAY, CONTROL, CHEATS, VIDEO, AUDIO, CINEMA, SUBTITLES and
INSTRUMENTS.

* **Video**: screen size full, wide or cinema; ratio normal or 16:9; screen
  position; brightness.
* **Audio**: stereo, surround, mono or headphones; levels for music, effects and
  speech.
* **Control**: which button, tap or hold for the lock, and a view of the layout.
* **Instruments** is a developer option: DLL 19 prints numbers on the screen.

## Controls

Text 501 names the functions for the layout screen: action, select, attack, cancel,
jump and avoid while locked, camera, magic spells, sidekick, objects, head cam,
lock, pause and an info display. From the tutorial texts:

| Button | In the [GameCube port](GameCube-Port.md) | Use | Text |
|---|---|---|---:|
| Left C | Y | Spell menu | 589 |
| Right C | X | Object menu | 591 |
| Down C | Z | Commands for the sidekick | - |
| Up C | Control Pad up | Look around | - |
| Z | L | Tap or hold to lock the camera; ready spell | 583, 589 |
| A | A | Attack, speak, use, grab | 583, 594, 595 |
| B | B | Dodge while locked; cancel a spell | 583, 589 |

In the port the page CONTROL opens the layout screen at once.

## Cheats and cinema

Text 502 has seven cheat names. Two are real: BIG HEAD and GIANT HEAD. The others are
BLANK 1 to BLANK 5. Text 503 has CINEMA 1 to CINEMA 5. The game state DLL (29) keeps
a flag for each cheat and cinema and prints "CHEAT OUT OF RANGE" for a wrong number.
How players were to unlock them is not known. The replay disks of the
[Swap Store](Swap-Store.md) sound like a way to unlock scenes, but this is a guess.

BIG HEAD is unlocked from the start. On a blank line of the cheats page the right C button
(X in the GameCube port) unlocks the cheat, which appears when the page is opened again. The game does not say so.
CINEMA is in the list of the options menu, but choosing it does nothing: the page is
missing.

## Level select

DLL 70 is a menu for the developers with 44 entries. Each entry asks the engine for a
map, so it is good evidence for what the maps are.

| Entries | Map |
|---|---|
| SWAPSTONE HOLLOW, SWAPSTONE CIRCLE | 7, 14 |
| DARKICE MINES, DARKICE MINES TWO | 19, 26 (the animation test map) |
| CLOUDRUNNER FORTRESS, CLOUDRUNNER RACE | 12, 43 |
| NORTHERN WASTES, EARTHWALKER TEMPLE, WILLOW GROVE | 10, 36, 37 |
| DIAMOND BAY, DISCOVERY FALLS, MOON MOUNTAIN PASS | 35, 6, 18 |
| CAPE CLAW, GOLDEN PLAINS, ICE MOUNTAIN | 29, 9, 23 |
| DESERT FORCE POINT, VOLCANO FORCE POINT | 21, 4 |
| TEST OF COMBAT, STRENGTH, FEAR, CHARACTER | 31, 39, 32, 41 |
| TEST OF KNOWLEDGE, SACRIFICE, SKILL, MAGIC | 34, 40, 33, 42 |
| DARKICE BOSS, DRAKOR FINAL BOSS | 28, 44 |
| ENERGY DEMO | 36 |
| WALLED CITY, DRAGON ROCK, KRAZOA PALACE, BLACKWATER CANYON, GENERAL SCALES BOSS, BLACKWATER BOSS, KAMERIA DRAGON BOSS | message "LEVEL NOT AVAILABLE" |
| EARTHWALKER ACT TWO, WARLOCK ACT ONE to SIX | saved game states 8 and 10 to 15 |
| NEW GAME, LOAD GAME | |

The menu draws its text through a library that is no longer in the ROM: its import 321
points to a stub that writes to address 0. So it most likely cannot run as it is. See
[DLL format](../../docs/dll_format.md).

## Test pages

Several texts are for the developers: 4 explains the subtitle commands, 14 shows
colours, 15 the character set, and 93 scolds whoever forgot to update the text file.
See [Unused Content](Unused-Content.md).

## Sources

* The ROM: the texts and DLLs named above.

<!-- categories: Gameplay, Technical -->
