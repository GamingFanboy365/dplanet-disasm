# SharpClaw

The SharpClaw are the tribe and army of [General Scales](General-Scales.md)
and the most common enemies in the game. Their speech is broken: "Me like
Shiney things" (text 73).

## Kinds

| Object | DLL | Placed in |
|---|---:|---|
| `ClubSharpClaw` | 215 | Volcano Force Point (2), Rolling Demo (4), Discovery Falls (6), SwapStone Hollow 2 (1), Golden Plains (2), Northern Wastes (1), Warlock Mountain (9), CloudRunner Fortress (3), Walled City (2), Moon Mountain Pass (3), Krazoa Shrine (1), Desert Force Point, lower part (1), Animtest (1), Cape Claw (11), Test of Combat (1), Test of Fear (1), Diamond Bay (1), Test of Sacrifice (1), Test of Character (1), CloudRunner race (1), galleon deck (1) |
| `SnowClaw` | 215 | Northern Wastes (3), DarkIce Mines 1 (1), DarkIce Mines 2 (2) |
| `GuardClaw` | 217 | Northern Wastes (1), Warlock Mountain (3), CloudRunner Fortress (1), CloudRunner treasure caves (1), DarkIce Mines 1 (1), Cape Claw (2), Test of Fear (1) |
| `SCguardclaw` | 217 | not placed in a map |
| `CannonClaw` | 223 | mine cannon (1) |
| `IMSnowClaw`, `IMSnowClaw2` | 411 | Ice Mountain 1 (2), on bikes in the race |
| `CRSnowClaw`, `CRSnowClaw2`, `CRSnowClaw3` | 728 | Golden Plains (5), CloudRunner race (2), on bikes |
| `CFPrisonGuard` | 375 | CloudRunner dungeon (1) |
| `CFRemovalSharpy` | 401 | CloudRunner Fortress (1), Inside Galleon (1) |
| `DR_NiceSharpy` | 739 | Dragon Rock, bottom (1) |
| `DR_SupGuardClaw` | 739 | Dragon Rock, top (1) |

The number in brackets is the number of placements. Code can create more.
Several DLLs create objects while the game runs, so "not placed in a map" does
not prove that something is unused.

## Facts

* Hit them with the sword and dodge with B (text 583).
* **GuardClaws** block the way. They cannot resist Tricky's DISTRACT command
  (text 3).
* The **Illusion Spell** makes them take the player for one of their own (texts
  3 and 305).
* Some can be bribed: a guard at [Cape Claw](Cape-Claw.md) wants something shiny
  and asks Krystal not to tell the boss (texts 72 to 75 and 259).
* One buys his freedom with a food bag. He adds that SharpClaw have no friends
  (text 181).
* `DR_NiceSharpy` in [Dragon Rock](Dragon-Rock.md) checks which food it is
  given, according to the debug messages of DLL 739.
* They race Sabre in [Ice Mountain](Ice-Mountain.md) (texts 61 to 67) and
  Krystal in [CloudRunner Fortress](CloudRunner-Fortress.md).

## Sources

* The ROM: texts 3, 61 to 75, 181, 259, 305, 583; object placement; DLL 739.

<!-- categories: Tribes, Enemies -->
