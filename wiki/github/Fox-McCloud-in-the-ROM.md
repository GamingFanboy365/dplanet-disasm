# Fox McCloud in the ROM

This Nintendo 64 build already contains the hero of *Star Fox*. Work on joining
the two games had begun before the move to the GameCube
([Kotaku](https://kotaku.com/a-fully-playable-build-of-rares-unreleased-n64-game-din-1846315648),
[Wikipedia](https://en.wikipedia.org/wiki/Star_Fox_Adventures)).

## Lines

| Text | What it shows |
|---:|---|
| 56 | "I am Fox Mcloud, Royal Knight of the Lylat System." He has come for the prince. |
| 143 | Tricky's mother thanks Fox. |
| 145 to 150 | She asks for his help. Randorn has warned her what he would be like. |
| 202 | He gives his name to the SnowHorn Belina Te. |
| 517 | The King EarthWalker greets Fox and says that he had contacted General Pepper. |
| 595 | Tutorial: "Fox will grab the block". |

The rewrite was not finished:

* In text 150 the queen still says "Your father" has been wounded by Scales, and
  in text 517 Fox asks the king about "my Father". So Fox had taken over
  [Sabre's](Sabre.md) place as the son of [Randorn](Randorn.md), at least in
  these scenes.
* Texts 193 to 200 (Garunda Te), 538 and 539 (the queen) and 524 (the king)
  still speak to Sabre.
* Text 56 makes Fox a royal knight. The word Arwing does not occur in any
  text.

## Voices

The speech was recorded for both heroes. In 21 recordings that the game can
play, somebody says "Fox" or speaks of *Star Fox*. Others still say "Sabre".

| Recording | What it shows |
|---:|---|
| 426 | The hero introduces himself as Fox McCloud, royal knight of the Lylat system. |
| 403 | [Kyte](Kyte.md) is surprised: "But you're not Fox!" |
| 812 | The King EarthWalker says that he contacted General Pepper. |
| 889 | [Randorn](Randorn.md) blames himself for what Andross did to the hero's father, and names the Star Fox team and Pigma. |
| 899 | Somebody remembers General Pepper. |
| 798, 790 | Two takes of the same line by Drakor. One says "Fox" and is used, the other says "Sabre" and is never played. |

The [fixed version](../../docs/fixed_version.md#sabre-is-back) uses such
recordings to give Sabre his name back.

## Model and objects

The build shows a model of Fox in Sabre's place
([Wikipedia](https://en.wikipedia.org/wiki/Star_Fox_Adventures)). No object is
named after Fox. The player object is still called `Sabre`.

| Model | Shows | Used by |
|---:|---|---|
| 7 | Fox, green vest | `Sabre`, `AnimSabre`, `SabreBaddie`, `WCSabreChase` |
| 8 | Fox, brown vest | `Sabre`, `AnimSabre` |
| 9 | [Sabre](Sabre.md), complete | `Sabre` lists it, third of four |
| 10 | Sabre, complete | No object |
| 11 | A shadow | `Sabre` |

All of them have the same 36 joints. The
[fixed version](../../docs/fixed_version.md) uses this to put Sabre back in the
place of Fox.

## Sources

* The ROM: the texts and recordings named above; object list.
* Web pages linked above.

See also [Star Fox Adventures Connection](Star-Fox-Adventures-Connection.md).

<!-- categories: Characters, Star Fox -->
