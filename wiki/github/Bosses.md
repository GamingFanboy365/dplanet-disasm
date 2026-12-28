# Bosses

| Boss | Map | Sign in the game | Main objects |
|---|---:|---|---|
| Galadon | 28 `BOSS Galdon DIM3` | BOSS GALADON (text 565) | `DIM_Boss`, `DIM_BossGut`, `DIM_BossTonsil`, `DIM_BossGutSpik` |
| Klanadack, the RedEye leader | 48 `BOSS TRex` | BOSS KLANADACK (text 566) | `KT_Rex` |
| Kamerian Dragon | 53 `BOSS Kamerian Dragon` | none | `KamerianBoss`, `KamColumn`, `KamSwitch` |
| Drakor | 44 `BOSS Drakor` | BOSS DRAKOR (text 567) | `BossDrakor` |
| Sand worm | 29 `CapeClaw` | none | `CCsandwormBoss` |

The three signs are `LevelName` objects placed in the boss maps.

| Map | Name in the ROM | Grid | Cells in use | Blocks | Objects | World position |
|---:|---|---|---:|---:|---:|---|
| 28 | `BOSS Galdon DIM3` | 3 x 2 | 5 | 5 | 67 | -11, 12, -2 |
| 44 | `BOSS Drakor` | 5 x 4 | 9 | 9 | 14 | 7, 8, 0 |
| 48 | `BOSS TRex` | 4 x 5 | 16 | 16 | 175 | -22, -13, 0 |
| 53 | `BOSS Kamerian Dragon` | 2 x 5 | 4 | 4 | 23 | 2, -8, 0 |

## Galadon

The monster below the [DarkIce Mines](DarkIce-Mines.md) has the first
[SpellStone](SpellStones.md). The clue of text 284 is to use Tricky's DISTRACT
command. The objects for its gut, tonsil and gut spikes, and a moving map part
named `dimbossgut`, show that a part of the fight takes place inside it.

Text 526 calls the monster in this mine by another name: Garunda Te says that he
once froze "the CLANNAD-ack" in a waterfall. That sounds like Klanadack, the
name on the sign of the other boss. So the two names may have changed places
during development. The map name is spelled Galdon, the sign Galadon.

## Klanadack

The leader of the RedEye tribe has the third SpellStone (text 517). The door to
him opens with RedEye teeth (text 325; `WCTrexTooth`: Walled City (2)).
His arena has 8 floor switches, 16
laser walls and falling rocks. The clue of text 326 says that it is all down to
timing.

## Kamerian Dragon

The dinosaurs believe that this dragon made their world (text 608). The map lies
at [Dragon Rock](Dragon-Rock.md). The dragon spits acid and fire
(`KamerianAcid`, `KamerianFlame`). An object called `Nurse` (DLL 708) is placed
there too; the texts do not mention it. In text 519 the heroes have just
destroyed "the great Kamerian Heart".

## Drakor

Drakor is behind [General Scales](General-Scales.md) (text 16) and is called
the final boss in the level select. Drakor speaks for
the Kamerians (texts 518 to 521). His map has a galaxy, a nebula, diamonds and a rock instead of
ground, so the fight is probably set in space. DRAKOR FINAL BOSS in the level select asks for
this map.

## Sand worm

A big worm in [Cape Claw](Cape-Claw.md). Debug messages of DLL 461 say that it
attacks from under the ground, eats the player and eats barrels, and that it
watches how near Kyte is.

## Names without a map

The level select also lists GENERAL SCALES BOSS and BLACKWATER BOSS. Neither can
be chosen, and no map or object belongs to them for certain.

## Sources

* The ROM: texts 16, 284, 325, 326, 517 to 521, 526, 565 to 567, 608; map names;
  object placement; DLLs 70 and 461.

<!-- categories: Enemies -->
