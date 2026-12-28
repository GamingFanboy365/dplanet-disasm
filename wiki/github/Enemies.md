# Enemies

The table lists the enemy objects and how often each is placed in a map. Code
can create more, so "not placed in a map" does not mean unused. The
[SharpClaw](SharpClaw.md) and the [Bosses](Bosses.md) have their own articles.

| Object | DLL | Placed in |
|---|---:|---|
| `BalloonBaddie` | 245 | Warlock Mountain (1) |
| `BassaltWeavel` | 229 | not placed in a map |
| `BigScorpionRobo` | 233 | Volcano Force Point (5) |
| `Caictua` | 228 | Golden Plains (6) |
| `Chuka` | 220 | Northern Wastes (7), DarkIce Mines 1 (1) |
| `DBKillBot` | 682 | Diamond Bay (1) |
| `DBstealerworm` | 688 | Diamond Bay (2) |
| `DR_BigSkeetla`, `DR_SmallSkeetla` | 615 | Dragon Rock, bottom (4) |
| `EWTrobotpatrolB` | 439 | CloudRunner Fortress (1), EarthWalker Temple (8) |
| `GP_ChimneySwipe` | 242 | Golden Plains (1) |
| `Lunaimar` | 243 | Moon Mountain Pass (13) |
| `PinPonBaddie` | 247 | not placed in a map |
| `PirahnaBaddie` | 248 | not placed in a map |
| `RobotAnimPatrol`, `RobotAnimPatro2` | 381 | CloudRunner Fortress (9) |
| `RopeBaddie` | 224 | Discovery Falls (2) |
| `SabreBaddie` | 225 | not placed in a map |
| `SandEels`, `SandSnakes` | 216 | Cape Claw (5), Diamond Bay (1) |
| `SandGrabber` | 230 | Diamond Bay (5) |
| `ScorpionRobot` | 234 | Volcano Force Point (2), Cape Claw (2), Desert Force Point, upper part (2) |
| `SHkillermushroo` | 503 | Krazoa Palace (1), SwapStone Hollow 2 (13), Walled City (4), DarkIce Mines 1 (4), DarkIce Mines 2 (7), Diamond Bay (3), BlackWater Canyon (2) |
| `Skeetla` | 240 | not placed in a map |
| `SkeetlaWall` | 241 | Warlock Mountain (1) |
| `SnowWormSmall` | 222 | Northern Wastes (4), DarkIce Mines 1 (6), Ice Mountain 1 (4), DarkIce Mines 2 (6) |
| `SnowWormMed`, `SnowWormLarge` | 216 | Northern Wastes (1), DarkIce Mines 1 (3), DarkIce Mines 2 (7) |
| `SwarmBaddie` | 246 | not placed in a map |
| `Swoop` | 235 | not placed in a map |
| `Tentacle` | 231 | Diamond Bay (1) |
| `TurtleBaddie` | 250 | not placed in a map |
| `VampireBat` | 232 | Discovery Falls (1), Warlock Mountain (9), Walled City (8), SwapStone Circle (3), DarkIce Mines 1 (1), DarkIce Mines 2 (2), Cape Claw (5), BlackWater Canyon (4) |
| `WallCrawler` | 219 | not placed in a map |
| `WaterBaddie` | 218 | Discovery Falls (12), SwapStone Circle (2), Diamond Bay (2) |
| `WG_PollenCannon`, `WG_PollenPod` | 237, 236 | Walled City (3), Diamond Bay (3), Willow Grove (2) |
| `WG_Tentacle`, `WG_Triffid` | 239, 238 | Diamond Bay (3) |
| `WispBaddie` | 249 | not placed in a map |
| `WL_Worm` | 605 | Warlock Mountain (1) |
| `WM_WallCrawler` | 615 | Warlock Mountain (29) |

## Notes

* **Skeetlas** are killed by light. Text 57 advises to stay near a lit torch.
  `WM_WallCrawler`, `DR_BigSkeetla` and `DR_SmallSkeetla` share one DLL.
* **RedEyes** in the [Walled City](Walled-City.md) are the object `WCTrex`;
  2 are placed there. They are of use only when they are angry (text 321).
* **Worms**: the DLL of `DBstealerworm` calls itself a snow worm in an error message
  and names its moves: pop out of the ground, burst into the ground, bite, stand and
  spit.
* Enemies run on two shared libraries: DLL 18, a state machine, and DLL 33,
  common enemy behaviour.
* Defeated enemies can leave magic gems (text 584).

## Sources

* The ROM: texts 57, 321, 584; object list and placement; DLLs 18, 33, 611, 615
  and 688.

<!-- categories: Enemies -->
