# Diddy Kong Racing Heritage

*Dinosaur Planet* grew out of the team and the technology of *Diddy Kong Racing*
(1997). Its first idea was a mix of that game and an adventure
([Nintendo Life](https://www.nintendolife.com/news/2013/11/rare_originally_conceived_dinosaur_planet_as_a_racing_and_adventure_crossover)),
and its first hero was Timber, one of the racers
([VGC](https://www.videogameschronicle.com/features/opinion/dinosaur-planet-leak/)).

## In the code

The core of the ROM was compared with a disassembly of *Diddy Kong Racing*, one
function at a time, with addresses left out. 184 functions are the same in both. Many
others are close. The shared parts are:

* mathematics: vectors, matrices, random numbers, sine tables
* unpacking of compressed files
* the task scheduler and the video code
* camera set-up
* fonts and text
* sound playback

Names found in this way carry the note "DKR" and a percentage in
[`config/core_symbols.txt`](../../config/core_symbols.txt).

The crash screen for the graphics chip gives its own version: 2.8, of 14 December 1998,
by L. Schuneman. So it is older than the game around it.

Not everything is used. The functions that split the screen for up to four players and
share out the controllers are still there, but nothing calls them.

## In the data

* 23 models come from the older game. Among them are five wooden doors with golden
  balloons, two palm trees with a "PARTY" banner, the head of a yellow dinosaur, a key,
  the Nintendo 64 logo and the Rare logo. None of them is seen in the game.
* The signs, the arrow and the blue shapes that stand in for invisible objects such as
  triggers and cameras come from it too.
* 65 textures and two fonts are identical. The smoke in many effects is the smoke of the
  older game, turned upside down.
* 70 instrument samples and two ambient samples are identical. No tune and no track is left.

The list with all numbers is in [unused content](../../docs/unused_content.md#diddy-kong-racing).

## Could the racing game be rebuilt from this one?

No, only its foundations are here. Of the 1,627 functions of *Diddy Kong Racing* itself about 143 can be recognised, 6 % of the
code: start-up, memory, unpacking, fonts, matrices, camera and sound. The code for driving, items, bosses, computer racers, race display and menus is not
here, and neither is any course. Together with the files on a later
[*Star Fox Adventures* disc](Star-Fox-Adventures-Connection.md), 16 % of its 3D textures and 29 % of its 2D textures can be found.

The [disassembly of *Diddy Kong Racing*](https://github.com/GamingFanboy365/dkr64-disasm/blob/main/docs/dinosaur_planet.md) has the full table, and a
tool that puts the older pictures from both games into one's own ROM of the racing game.

## In the game

* A [race](Ice-Mountain.md) is part of the story in two places, and more were begun.
  See [CloudRunner Fortress](CloudRunner-Fortress.md) and
  [Golden Plains](Golden-Plains.md).
* DLL 4 is a checkpoint library for races. The idea is the same, numbered gates that
  decide the places, but the code is new.

## Sources

* The ROM, compared with four versions of *Diddy Kong Racing*.
* Web pages linked above.

<!-- categories: Development, Technical -->
