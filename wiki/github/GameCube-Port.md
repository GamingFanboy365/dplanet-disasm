# GameCube Port

The GameCube port is a fan project in this repository, not something Rare made. It brings the
[fixed version](../../docs/fixed_version.md) of *Dinosaur Planet* to the GameCube, with
[Sabre](Sabre.md) as the hero. It is **work in progress**. For what the ROM itself has to do with that
console, see [Star Fox Adventures Connection](Star-Fox-Adventures-Connection.md).

## Editions

| Edition | Contents | Needs |
|---|---|---|
| Fixed version | Bug fixes, the complete story, Sabre as the hero | Your own ROM |
| Fixed version with files of E3 2002 | The same, with newer code, sounds and texts from a later disc | Your own ROM and disc |

Each is one disc image. It holds no ROM: the 74 files of the game are normal files of the GameCube disc, with
the names their later versions have on the *Star Fox Adventures* discs, so single files can be exchanged. The repository holds neither the game nor the images; everyone builds their own.
It starts with a black screen, the logos and the [title screen](Menus-and-Cheats.md). Even the banner in a loader's menu is made from the logo in the ROM.

## How it works

The game's code is not rewritten. A tool translates each function from the Nintendo 64's processor to C, and a
compiler makes GameCube code from it. The game still sees the 8 MB of memory it was made for. Only what
talks to the console is new: graphics, sound, controllers, saved games and reading the data.

## Controls

| GameCube | Use |
|---|---|
| L | Lock the camera (Z on the Nintendo 64) |
| X, Y, Z | Items, spells, commands for [Tricky](Tricky.md) or [Kyte](Kyte.md) (the C buttons) |
| C Stick | Turns, raises and lowers the camera; new in the port |
| Control Pad up | Look around |
| START, twice | Skip a scene, such as the opening of a new game |

Pictures and texts show the buttons of the GameCube. While R is held, X, Y and Z stand in a row at the top right, each below
the picture of what it opens. The screen about the Expansion Pak is gone.

## State

| Part | State |
|---|---|
| Game code | The same memory as the original after each frame, in 53 maps |
| Logos, menus, opening scene | Run in the emulator Dolphin |
| All 53 maps | Played in Dolphin by a program that presses buttons at random, as Sabre and as Krystal |
| Saved games | On a memory card, with the logo as banner and icon, or on an SD card; each edition has its own file; tried in the emulator |
| Damaged copies | Found by checksums while the game loads; the screen names the file |
| Sound | Music, effects and speech, compared with the original in the first scenes |
| A real GameCube | The game runs; tried up to the options and the first scene |
| From start to end | Not played through yet |

Details are in the [port's own page](../../gamecube/README.md), and what a real console does differently from an
emulator is in the [hardware check](../../docs/gamecube_hardware.md).
