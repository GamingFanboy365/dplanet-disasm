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

## In the data

* Some textures are identical, for example large orange digits, a wheel, white smoke and
  a blade of grass.
* A good part of the instrument samples is identical.

## In the game

* A [race](Ice-Mountain.md) is part of the story in two places, and more were begun.
  See [CloudRunner Fortress](CloudRunner-Fortress.md) and
  [Golden Plains](Golden-Plains.md).
* DLL 4 is a checkpoint library for races.

## Sources

* The ROM, compared with *Diddy Kong Racing* (US version 1.1).
* Web pages linked above.

<!-- categories: Development, Technical -->
