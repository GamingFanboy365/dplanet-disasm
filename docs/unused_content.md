# Unused content and leftovers

What the ROM of 1 December 2000 contains but does not use, as far as its files
and code show. The game is unfinished: "not used" can also mean "not used yet".

This page keeps three things apart:

| Part | Meaning |
|---|---|
| [1. Proven unused](#1-proven-unused) | Every way the game could reach it was checked, and there is none |
| [2. Not placed in any map](#2-not-placed-in-any-map) | No map, cutscene or readable creation call uses it. Code may still do it in a way that was missed |
| [3. Leftover data](#3-leftover-data) | Remains of tools, tests, older builds and *Diddy Kong Racing* |

[Part 4](#4-looks-unused-but-is-not) lists things that look unused and are not.

Numbers are the numbers used in the [object](tables/objects.md),
[DLL](tables/dlls.md) and [map](tables/maps.md) tables. ROM offsets are for the
unmodified ROM. What the pictures and models show was seen after decoding them; a
name in quotes is in the data, any other description is ours.

## 1. Proven unused

### Menus

Menus are opened with `menuRequest(n)`. `n` is looked up in the table `D_8008C840`
(ROM 0x8D440). Every call in the core and in all DLLs was followed, also those that go through
the map loader (0x800141A4, last argument). Five numbers are never asked for by the running game:

| Menu | DLL | Contents | Why it is not reached |
|---:|---:|---|---|
| 10 | 71 | Pause-like menu: "CONTINUE", "SWAP", "TO WARLOCK" | Never requested |
| 11 | 68 | Old title page: draws "PRESS START" (game text 5); START opens the level select | Never requested |
| 12 | 69 | Three empty functions | Never requested |
| 13 | 70 | Level select | Requested only by DLL 68 |
| 17 | 80 | Three empty functions | Never requested |

DLLs 68, 70 and 71 could not run even if they were opened. They draw through import
321, a DLL that is no longer there: its slot points to the stub `dllMissingImport`
(0x8000C3BC). Forcing menus 10, 11 and 13 open in an emulator stops the game at once; for the level
select the game's own crash screen names DLL 70 and the first call into the missing DLL.
DLL 68 also asks for full-screen picture 2, but `SCREENS.bin` holds only pictures 0 and 1.

**Level select (DLL 70).** Its list is older than the map names of this build:

* "NEW GAME" and "LOAD GAME".
* 25 levels and shrines from "SWAPSTONE HOLLOW" to "TEST OF MAGIC", then bosses, the race and the two
  force points.
* "DARKICE MINES TWO" leads to map 26, which is now called `Animtest`.
* "ICE MOUNTAIN" leads to map 23.
* "EARTHWALKER TEMPLE" and "ENERGY DEMO" lead to map 36 with setups 1 and 5. That map is
  no longer part of the world (see below).
* "EARTHWALKER ACT TWO" and "WARLOCK ACT ONE" to "WARLOCK ACT SIX" jump to points in the story.
* "LEVEL NOT AVAILABLE" is the answer for Walled City, Dragon Rock, Krazoa Palace,
  BlackWater Canyon, and the bosses "GENERAL SCALES BOSS", "BLACKWATER BOSS" and "KAMERIA DRAGON BOSS".

### Maps outside the world

`globalma.bin` puts maps on the world grid. Of the 55 real levels (0 to 54) seven are not on it. The
game cannot walk into them. When map 36 was loaded in an emulator, no scenery appeared and the
player fell for ever:

| Map | Name | Size | Blocks | Objects | Note |
|---:|---|---|---|---:|---|
| 1 | Front End2 | 2 x 5 | 864-869, shared with `DFShrine` | 1 | Not unused: menu DLLs 60 and 62 load it |
| 17 | CloudRunner - TrapRooms | 6 x 4 | 6, between 661 and 667 | 0 | Scenery only |
| 20 | Krazoa Shrine | 2 x 4 | 755-760 | 46 | |
| 22 | krazchamber | 2 x 4 | 775-780 | 1 | |
| 36 | EarthWalker Temple | 8 x 8 | 36, between 1010 and 1048 | 283 | 38 of the objects have no definition any more |
| 45 | WMinsert | 3 x 3 | 407-410 | 4 | A piece of Warlock Mountain, judging by the name |
| 49 | MikesLava | 3 x 2 | 752-754, shared with map 47 | 1 | Lava test |

Some of them were seen in an emulator after small changes to the ROM (for example by writing their number over
that of `Animtest` in `globalma.bin`):

* Map 17: finished rooms one can stand in, among them one with a winding path, one with a plank path over a pit,
  one with platforms and round shafts. Only the traps and all other objects are missing.
* Map 22: a round chamber with an octagonal stone disc and a corridor.
* Map 36: a mossy stone path between carved walls, wide steps and a gate with glowing eyes. With setup 5
  a dark hall with an octagonal opening.
* Map 45: a snowy landscape with some untextured surfaces.
* Map 49: one bright lava surface, without a start point.

Maps 55 to 97 are not on the grid either. That is normal: they are moving
pieces (a raft, a lift, a galleon) that objects carry around.

### Scenery blocks

130 of the 1,102 blocks in `BLOCKS.bin` are in no cell of any map, whether that map is on the
world grid or not. Two whole texture groups are among them: group 8 (245-274) and
group 17 (507-549). Group 36 has only the unused blocks 858 and 859.

```
67 68 131 132 154 155 163 164 204 238 245-274 367 430 474-476 480 482 486
495-501 507-549 551 565 577 578 637 664 672-675 677 678 682 688 690 691
693-696 698 699 858 859 997-1001 1019 1026 1031
```

### Code

| What | Where | Evidence |
|---|---|---|
| `dllLoadFromMemory` | 0x8000C0B8 | No call, no pointer, not in `DLLSIMPORTTAB.bin`. It would run a DLL from RAM instead of the ROM |
| 4 dead imports | Numbers 321, 508, 509, 510 | All point to the stub. 321: DLLs 68, 70, 71. 508-510: DLL 727 (`KyteCurveCreate`) |
| 12 object DLLs | 209, 213, 288, 326, 335, 359, 365, 368, 385, 597, 671, 792 | No object names them and no code loads them. 671 has the debug text "Beam Cont %i" |
| DLL 23 | Engine slot 23 | 8 functions, all empty |
| The dump output of DLL 32 | Its read-only data | The strings "static float scal[]={", "static float zscal[]={" and "%fF," would print a table as C source. No instruction refers to them. The rest of the DLL is used by the player code |
| 12 functions | See below | Local functions in DLLs that nothing calls or points to |

The 12 functions: `savegame_func_638`, `menu_startup_func_D0C`, `dll82_func_30`,
`TDtextureCreato_func_874`, `CFGuardian_func_26F0`, `_26F8` and `_2770`,
`CFTreasRobo_func_14A4`, `EWTrobotpatrolB_func_1D0` and `_88C`,
`DIMLogFire_func_8E8`, `WL_deaddino_func_8E4`.

### Scarab counter

The HUD (DLL 1, `hudDrawStatus`) can draw a scarab icon with ten frames and a number at
screen position 252, 198. It does so only while game bit 0x919 is set. No code
sets this bit, no map object has it, and it is 0 in the new-game save, so the counter
never shows. (A cutscene or curve event that sets it was not found, but those lists
are not fully understood yet.)

### GameCube controller code

The core can talk to a GameCube controller. Four functions do it, and nothing in the core or in any
DLL calls or points to them from outside:

| Function | Address | What it does |
|---|---|---|
| `gcJoyDetect` | 0x80011370 | Asks each port what is plugged in; notes 1 for a Nintendo 64 controller (0x0500), 2 for a GameCube controller (0x0900), otherwise 0 |
| `gcJoySend` | 0x80011490 | Sends each port the 3-byte command 0x40, with the rumble bit, and waits for 8 bytes |
| `gcJoyTransfer` | 0x800112F0 | Does the transfer |
| `gcJoyRead` | 0x80011588 | Splits the answer into buttons, both sticks and the two analogue triggers. A trigger counts as pressed from 211 (0xD3) of 255 |

0x0900 is the number of the standard GameCube controller, and 0x40 the command with which that console reads it
([Yet Another GameCube Documentation](https://www.gc-forever.com/yagcd/chap9.html)). The console was
shown to the public in August 2000 ([PC Watch, in Japanese](https://pc.watch.impress.co.jp/docs/article/20000824/nintendo.htm)),
about three months before this build. So the team was already trying the new controller on
the Nintendo 64. Why is not known; preparing the move to the GameCube is a guess.

### Debug camera

DLL 88 (`camorbit`) is a camera mode that circles the player: the C buttons turn it, the D-pad
changes the distance from 20 to 2000, and L leaves it. All other camera modes from 84 to 103 are
asked for by number somewhere except this one and mode 97. Three calls take the number from a variable,
so this is not a full proof.

### Cinema page and cheat shortcut

* The list of the options menu shows "CINEMA", and the menu loads the names "CINEMA 1" to "CINEMA 5". But
  there are functions for five pages only (`menuOptionsMainChosen`): choosing the sixth line does nothing.
* On the cheats page the right C button unlocks the chosen cheat (`menuOptionsCheatsChanged`). It is
  probably a shortcut for the developers; nothing on the screen mentions it. Tried in an emulator: "BIG HEAD" is
  there from the start, the other lines are blank, and C right on line 2 brings up "GIANT HEAD" the next time the
  page is opened. The sixth line of the menu, CINEMA, did nothing.

### Textures and models

* **42 textures** in `TEX0.bin` cannot be reached. Texture numbers in code go through `TEXTABLE.bin`,
  and these are missing there: 8-34 (small star-shaped flashes in several colours), 36-46
  (white smoke puffs), 220, 292 (blue flame), 629 and 630 (a golden stone). This does not
  cover code that builds a direct texture number.
* **84 of the 1,028 models** are named by no object definition. Only two models are loaded by number from
  code (996 and 1003, by DLL 325), and neither is among the 84.

```
2 10 18 31 66 123 126 127 131 132 137 147 152 153 159 162 164 169 199 234 242
327 376 424 482 499 500 535 565 573 585 587-590 592 596 598 604-607 609 610 612
614 615 617 618 622 629-632 649 650 659 660 675 687 742 746 755 769-774 782 783
843 863 886 919 920 980 995 997-999 1002 1004 1005
```

Some that are easy to recognise:

| Models | What they show |
|---|---|
| 2 | Another model of Krystal |
| 10 | Sabre, complete. Model 9 is Sabre too, with a longer list of animations; the object `Sabre` lists it third, but the game shows its first models, 7 and 8, which are Fox |
| 18, 153 | A galleon; a raft with sails and a black flag |
| 127 | A planet with ice and orange land |
| 585, 587, 588, 589 | Doors from *Diddy Kong Racing* (see [part 3](#diddy-kong-racing)) |
| 592 | Two palm trees with a "PARTY" banner, also *Diddy Kong Racing* |
| 604-607, 618 | Dead trees and posts |
| 614 | A cannon |
| 649, 650 | A chest, closed and open |
| 742, 746 | A round table with a carved map; a sheet with a map |
| 995, 997, 998, 999 | Signs "CAMERA", "MODE", "EXIT" and "BONUS" |

### Animations

306 of the 2,295 animations in `ANIM.tab` are in no model's list in `MODANIM.bin`. They take
473,320 of 3,330,048 bytes. 149 of them are byte-for-byte copies of an animation
that is used, so about half are only duplicates.

<details><summary>The 306 numbers</summary>

```
12-13 32 34 89 100 144 436 521-522 538-544 568 589-599 601-611 613-619 625-760
762-764 768-769 828 832-833 888-891 895-904 906-910 926 945-946 965-966 1082
1159-1160 1183 1186 1189 1255-1285 1288-1289 1292 1296-1297 1308-1309 1363-1365
1370 1396-1400 1413 1430-1431 1449-1460 1521 1615 1709 1802-1803 1818 1820-1821
1823 1861 1942-1944 1949-1950 2176 2179-2183 2244 2257
```

</details>

### Speech

`MPEG.bin` holds 1,033 recordings. The sound DLL plays them through sound effect records in `AUDIO.bin`, and
only 672 recordings have such a record. The other 361 take 5,686,008 of 14,444,228 bytes, about 39 % of all speech.

The player function (0x80012464) has one more caller: an event in the music player, which can start a recording by a one-byte
number. Whether any music uses it was not checked. It could only reach recordings 1 to 256, so 243 of the
361 have no way to be played, and the other 118 are only probably unused. What is said in them was not written down.

<details><summary>The 361 recordings, counted from 1</summary>

```
1-64 80-103 155 158-161 164-166 168-169 171 187-188 196 201 206 208-212 215-216
231-235 255-260 292 332 338 364 378-379 395 415 418-419 421-422 436-478 480 525
549-550 555-564 594 608-611 633 646-647 650 659-663 690-692 694 703-712 719 731
733 740-746 748 791 798 800-810 838 861 894-895 906-950 953-967 971-987 989-1009
1018-1033
```

</details>

## 2. Not placed in any map

467 of the 1,269 objects are placed in no map. Most are in use all the same: cutscenes
(`OBJSEQ.bin`) name many of them as actors, and code creates others.

For the rest, every call to the function that prepares a new object (0x800233F4) was read, including the ones
that take the number from a table. The food bag, for example, creates six kinds of
food from a table in DLLs 314 and 315. **186 objects** are in no map, in no
cutscene and in no creation call. They are probably unused, but this is weaker than part 1.

### Krazoa text

Object 1244, `KrazoaText`, is one of these. Its DLL 283 writes game text 1 ("THE GREAT BATTLE", "THE MAJESTIC A")
with 26 pictures instead of a font: one yellow Krazoa glyph for each letter from A to Z,
16 x 16 pixels each. They are entries 0x187 to 0x1A0 of `TEXTABLE.bin`, textures 0x1E9
to 0x202 in `TEX0.bin`. No other DLL loads them.

### Objects worth a look

| Objects | What they are |
|---|---|
| 56-60 `SwarmBaddie`, `PinPonBaddie`, `PirahnaBaddie`, `WispBaddie`, `TurtleBaddie` | Five enemies with their own DLLs, 246 to 250. The later disc no longer has the DLLs of three of them ([details](kiosk_leftovers.md#code-dllsbin)) |
| 27 `SandSnakes`, 31 `SnowWormLarge`, 32 `WallCrawler`, 34 `Swoop`, 41 `BassaltWeavel`, 47 `WG_Triffid` | More enemies |
| 80 `SpaceShip` | An actor. A spaceship also appears in the [storyboards](kiosk_leftovers.md#storyboards) |
| 118 `Mammoth`, 119 `Trex1`, 1068 `Bronto` | Early dinosaurs, judging by their names |
| 181, 182 `CFBrickTest`, 656 `AnimTest` | Tests |
| 321 `DIMBigTent` | A pyramid-shaped tent, model 887. Shares DLL 545 with the small tent, which is used |
| 585-602 `KP_...` | 16 objects for Krazoa Palace: coloured orbs, four consoles and four text blocks for the elements, a red Krazoa |
| 738 `WM_PlanetsSun` | A flat yellow sun, model 439 |
| 748 `WMinroom` | A room whose texture is 200 x 200 pixels with 32 bits. That is 160,000 bytes; the texture memory of the N64 holds 4,096 |
| 1109 `Cannon` | DLL 252 |
| 1132 `KrystalArms`, 1133 `SabreArms` | Models of arms only |
| 1169 `Dynamite`, 1173 `IllusionSpell`, 1174 `FireSpell`, 1175 `EarthQuakSpell`, 1176 `WeaponUp` | Pickups that share DLL 272 with the keys |
| 1238 `ExplodingWall` | Uses model 586, a *Diddy Kong Racing* door |
| 829 `Rarelogo`, 830 `N64logo` | The N64 logo is also the model of `WarpPoint` and others, but `WarpPoint` never draws it |

<details><summary>All 186 objects</summary>

Without a DLL (24): `DummyObject` 0, `DustDevil` 54, `BossDrakorQuake` 96, `CFPuzzleSwitch` 189,
`RobotLaserFire` 220, `WCFlameBurst` 278, `WCFlameSource` 279, `KP_red_orb` 586, `KP_red_green` 587,
`KP_red_blue` 588, `KP_red_yellow` 589, `KP_red_purple` 590, `SC_DinoMole` 633, `rgbalight` 1107,
`SecretPoint` 1128, `KrystalArms` 1132, `SabreArms` 1133, `EnergyPlant1` 1179, `EnergyPlant2` 1180,
`xyzpoint` 1246, `WalkCamera` 1248, `DigHole` 1259, `DigTunnel` 1260, `GroundQuake` 1261.
`DummyObject` is the engine's stand-in for unknown objects.

Cutscene actors, DLL 214, that no cutscene names (29): `AnimSnowClaw` 79, `SpaceShip` 80, `Mammoth` 118,
`CFAnimSnowBike` 150, `CFSeqRobotPatro` 180, `CFPowerRoomKeyA` 213, `WGblackeyePod` 403,
`IMSpaceTractor` 421, `KP_RedKrazoa` 592, `WMBossDrakorhea` 740, `Rarelogo` 829, `N64logo` 830,
`DFSH_SpiritGift` 837, `NWSH_Tricky` 906, `DR_LiftLever` 981, `SB_CloudrunnerA` 1066, `Bronto` 1068,
`Red_scarabAnim` 1153, `Gold_scarabAnim` 1154, `beanAnim` 1209, `mushroomAnim` 1212, `fishAnim` 1213,
`MagicDustSmallA` 1224, `MagicDustMidAni` 1226, `MagicDustHugeAn` 1230, `IceBerg1` 1236, `PadLock` 1237,
`ExplodingWall` 1238, `SidekickBallAni` 1263.

Other (133): `EneryCoil` 17, `SCguardclaw` 21, `SandSnakes` 27, `SnowWormLarge` 31, `WallCrawler` 32,
`Swoop` 34, `BassaltWeavel` 41, `WG_Triffid` 47, `SwarmBaddie` 56, `PinPonBaddie` 57, `PirahnaBaddie` 58,
`WispBaddie` 59, `TurtleBaddie` 60, `Tumbleweed1` 70, `Tumbleweed3` 72, `Trex1` 119, `PineCone` 121,
`CloudPrisonCont` 123, `CloudShipContro` 124, `CF_ObjCreator` 125, `CFProjectileFra` 135, `CFCageDoor` 140,
`CFTreasureChest` 161, `CFBigTreasureCh` 164, `CFBrickTest` 181, `CFBrickTest2` 182, `CFTrPuzzleDoor` 188,
`LaserBeam` 190, `CFseqobjectlev` 205, `CFPowerRoomKey` 207, `RobotPatrol` 214, `CFIllusionClaw` 223,
`WCBouncyCrate` 250, `WCTeethBowl` 251, `DIMMagicLight` 293, `DIMLogFireRefle` 315, `DIMBigTent` 321,
`DIMTorch` 339, `DIM2FlameHole` 351, `DIM2CellKey` 354, `DIM2LiftSwitch` 378, `IMIcePillar` 409,
`DFdebris3xxxx` 493, `DFmoondoor` 496, `NWreplaymedal` 552, `SHboulder` 583, `KP_sequences` 585,
`KP_console_fire` 594, `KP_console_eart` 595, `KP_console_wate` 596, `KP_console_magi` 597,
`KP_textblock_fi` 598, `KP_textblock_ea` 599, `KP_textblock_wa` 600, `KP_textblock_ma` 601,
`KP_SectionDoor` 602, `SB_DeckDoor3` 650, `AnimTest` 656, `VFP_statue` 689, `VFP_Door2` 694,
`DFP_PerchBase` 712, `DFP_DoorSwitch2` 729, `WM_PlanetsSun` 738, `WMtesla` 746, `WMinroom` 748,
`WM_MovePlatform` 757, `WL_Column_lump` 765, `WL_PlanetMoon` 769, `WL_Column` 787, `SPTranslator` 820,
`FElevControl` 827, `DBSH_Force` 888, `NWSH_Fire` 896, `NWSH_Door1` 907, `DBFireBall` 921,
`DB_WaterGate` 922, `DBFloodWater` 935, `DBmap` 939, `DBExpWall` 944, `DBExpbit` 947, `DBwhitehole` 948,
`DBwaterplant` 951, `DBwaterspray` 952, `DBWaterCurve` 953, `DBplatform` 954, `DBSupShield` 962,
`DBkillboulder` 965, `DB_FakeHorizon` 971, `DR_Lever_OnePre` 980, `DR_FootClamp` 982, `DR_IonCannonPol` 987,
`DR_SmallSkeetla` 1001, `SpellOverlay` 1079, `FlameWall` 1098, `KyteCurveCreate` 1103, `animator` 1104,
`Cannon` 1109, `LaserEmitter` 1111, `EnvEmitter` 1118, `Beacon` 1120, `FireFly` 1122, `EnergyGem2` 1159,
`EnergyGem3` 1160, `EnergyGem4` 1161, `EnergyGem5` 1162, `EnergyGem6` 1163, `beanPickup` 1166,
`PadlockKey` 1167, `GuardPass` 1168, `Dynamite` 1169, `IllusionSpell` 1173, `FireSpell` 1174,
`EarthQuakSpell` 1175, `WeaponUp` 1176, `foodbagSmall` 1181, `foodbagGreenApp` 1187, `foodbagBrownApp` 1189,
`foodbagSmokedFi` 1191, `foodbagOldMeat` 1193, `foodbagRedBean` 1195, `foodbagBrownBea` 1196,
`foodbagBlueBean` 1197, `foodbagRedMushr` 1199, `foodbagOldMushr` 1200, `foodbagRedGrub` 1202,
`foodbagOldGrub` 1203, `FireNut` 1215, `fruitBranchRock` 1219, `KrazoaText` 1244, `TriggerTime` 1253,
`TriggerButton` 1254, `TriggerCurve` 1257, `Area` 1258.

</details>

198 of the 1,467 entries in `OBJINDEX.bin` are 65535: objects whose definition is gone.

## 3. Leftover data

### Texts

`GAMETEXT.bin` has 610 texts.

| Texts | What they are |
|---|---|
| 4, 14, 15 | Test pages for subtitles, text colours and the character set |
| 93 | "Gametext requested is not there.", a message from the developers to each other |
| 299, 351-499 | 150 placeholder tasks, "TASK n NAME" and "TASK n CLUE". 437 mixes up the numbers 193 and 194 |
| 502 | Cheat names; after "BIG HEAD" and "GIANT HEAD" come "BLANK 1" to "BLANK 5" |
| 505-508 | "BridgeCode1 Downloaded !" and similar. Probably a link to a Game Boy: the [name list on the disc](kiosk_leftovers.md#name-lists-of-1999) has `TXT_GAMEBOY`. No DLL that uses the text system contains these numbers |
| 3 | Among item descriptions some for items that seem to be gone, such as "Warp Activator", "Snowbike Key", "Horn of Truth" and "Warlock Replay Disk" |
| 541-543, 549, 563, 601-605, 607 | Empty |

French, German, Spanish and Italian exist only for menu texts 236 to 239 and 501. The sixth
language, Japanese, is empty.

### Star Fox

Five texts already name Fox: 56 ("I am Fox Mcloud, Royal Knight of the Lylat System"), 143,
202, 517 and 595. 517 also names General Pepper. Text 595 is a tutorial for
pushing blocks. No object or DLL of this build is named after Fox, but models 7 and 8, which the object `Sabre` uses, show him. How far these
texts can be seen in play was not checked. They show that the change to *Star Fox* had begun by
1 December 2000.

### Debug output

* **`diPrintf` is switched off.** The function at 0x80060B20 now only returns 0. 57 DLLs still call it, and
  their messages are still in the ROM. So the following texts never appear on screen: "Randorn... Are You There ??"
  (DLL 611, `WL_seqpoint`), "Hit Krystal" and "NoPass Vine" (DLL 331) and "RAN OUT OF FUEL" (DLL 732, `CRSnow`).
* **Messages about files.** Hundreds of warnings of the core are left, such as "Unknown object type" with the
  number of the `DummyObject` (ROM 0x9A154) and "warning: using default DLL entry point." (0x99428).
* **"krystal.c"** is named in the messages of DLL 210, which now runs both heroes.

### Crash screen and debugging tools

These are not dead: the crash screen appears after a crash. But they were meant for developers.

| ROM | What it is |
|---|---|
| 0x9AC78 | Pages about the graphics chip, with "CODE: Version" (0x9AF18) and a version line of 14 December 1998 |
| 0x9BF4C | "CPU+DLL INFO" |
| 0x9C140 | "STACK TRACE" |
| 0x9C1D4 | "FPU INFO"; the register dump is off: "FPU Register dump diabled" (0x9C204) |
| 0x9BC70 | Messages for switching debugging on and off |
| 0x9C320 | Messages of a link to a developer's PC, with a list of user names before them |
| 0xA35D0 | Texts of Nintendo's debug monitor; its main function is at 0x8008773C |
| 0x99D0E | Build strings: "1(1.3623", "01/12/00 09:19" and "dragon1" |
| 0x99D30 | "main/main.c" |

The game also checks for a development cartridge, in the core (0x800145AC) and in DLLs 3 and 210. That is why the
unmodified ROM stays black in an emulator. See [ROM layout](rom_layout.md).

### Marker models

Invisible helper objects have models with a label on them, so that they could be seen in an
editor. The models are in use by definitions, but not meant for players.

| Model | Label | Model | Label |
|---:|---|---:|---|
| 996 | "MIDI FADE" | 1017 | "VIS ANIM" |
| 1001 | White arrow with green and red sides (69 objects) | 1018 | "RGBA LIGHT" |
| 1007, 1008 | Clapperboard, for sequences | 1019 | "GRND ANIM" |
| 1009 | "LEV CTRL" (48 objects) | 1020-1023 | "TRIG AREA", "TRIG CURVE" |
| 1010 | "LEV NAME" | 1024 | "OVER RIDE" |
| 1011 | "OBJ CTRL" | 1025 | "AREA" |
| 1012 | "FX" (20 objects) | 1026 | "HIT ANIM" |
| 1013 | "TEX SCRL" | 1027 | Light bulb, "LIGHT" |
| 1014 | "RE START POINT" | | |
| 1015, 1016 | "WAVE ANIM", "ALPHA ANIM" | | |

### An effect in the middle of nowhere

One of the invisible effect emitters (`FXEmit`) of CloudRunner Fortress, map 12, has foreign data in its place in the object list (`MAPS.bin` 0x4304C): where its third coordinate, its number and
its settings should be, there are the bytes `66886688 67776777 6688A4A4 6688A4A4`. So the game puts it 3 x 10^23 units away. Nothing of it can be seen or heard, and nothing goes wrong.
What the bytes belonged to is not known.

### Files

* `CACHEFON.bin`, `CACHEFON2.bin` and `VOXOBJ.bin` are empty (0 bytes).
* `AUDIO.bin` ends with 21 blocks of 396 bytes (ROM file offset 0x1184FC on) that contain the names of
  background sounds, among them "tester", "wtrtest1" and "silence1". Most blocks repeat the same list.

### Diddy Kong Racing

The engine of this game grew out of Rare's *Diddy Kong Racing* (1997). The ROM was compared with four
versions of that game (USA 1.0 and 1.1, Japan, Europe 1.1). A picture-by-picture list with the numbers on the other
side is in [dkr64-disasm](https://github.com/GamingFanboy365/dkr64-disasm/blob/main/docs/dinosaur_planet.md).

| What | Amount |
|---|---|
| Object models | 23: 585 to 596, 994 and 996 to 1005. 20 have the same corner points, 594 is moved up, 590 got joints, 585 is 10 % larger |
| Textures with the same pixels | 65 (81 pictures), and 24 pictures of smoke that are only turned upside down |
| Fonts | 2: the font of the debug text, and `SubtitleFont` with all 71 letters |
| Sample data | 70 instrument samples in `MUSIC.bin` (225,276 bytes) and 2 in `AMBIENT.bin` (13,564 bytes). Three sound effects are the same recordings, encoded again |
| Functions of the core with exactly the same code | 184: mathematics, decompression, scheduler, camera, fonts and more |

The models:

| Models | What they show | Status |
|---|---|---|
| 585-589 | Wooden doors with golden balloons, which open when you have enough balloons | Only 586 is named by an object, `ExplodingWall`, which is placed nowhere |
| 590 | Yellow dinosaur, head and neck | No object |
| 591 | Nintendo 64 logo | `N64logo` is placed nowhere, but it is the model of `WarpPoint` and four other objects. The drawing function of `WarpPoint` (DLL 275) is empty, so it is not seen there |
| 593 | Rare logo | `Rarelogo` is placed nowhere |
| 592 | Two palm trees with a "PARTY" banner | No object |
| 594 | The key of a world, 40 units higher | `PadlockKey`, which is placed nowhere |
| 595 | White and red pyramid | Stands in for the invisible `EffectBox` |
| 596 | Wooden frame | No object |
| 994, 996-999 | Signs "CHECK", "MIDI FADE", "MODE", "EXIT", "BONUS" | 994 and 996 stand in for the invisible `checkpoint4` and `TriggerPlane` |
| 1000 | Camera | Stands in for `AnimCamera` and two more |
| 1001 | Arrow | Stands in for 69 objects without a picture |
| 1002-1005 | Blue box, ball, cylinder and cone | 1003 stands in for the triggers |

So the helpers of the older game's level editor moved over with the engine. The sign 995 "CAMERA" is not in the older game.

**Still in use** are mostly things nobody would recognise: the smoke in `TEX0` 0x99, 0xC6 and 0xC7 appears in many particle effects, the mist
`TEX1` 0x62E is also there with other colours (0x69E, 0x7A0, 0xA68, 0xA69; DarkIce Mines and Diamond Bay), and 75 sounds of the instrument
bank play samples of the older game under the same instrument number. The two samples in `AMBIENT.bin`, one of them the cheering of a crowd, are used by no ambient sequence. No tune and no
track of the older game is left.

The three sound effects are samples 123, 141 and 465 of `SFX.bin` (a failing ship, a rocket engine, an explosion). No record of the effects
table uses 465. Both games may have them from the same sound library.

**Dead code for four players.** These core functions split the screen or share out the controllers. *Diddy Kong Racing* uses
them; here nothing calls them: `camUpdateUserViews`, `camEnableUserView`, `camSetUserView`, `camSetViewportProperties`,
`camGetViewportBounds`, `camGetViewportSize`, `camViewIsOn`, `joyAssignPlayers`, `joyGetPlayerId` and `joySwapPlayers`.

**Two things that game never used live on here:** its loader for full-screen pictures shows the title cards in
`SCREENS.bin`, in the same file format, and its object `InfoPoint` is placed eight times, with new code. On those maps
`SubtitleFont` is loaded, but no text is drawn with it.

DLL 73 (`textlist`), a list of choices for dialogues, also seems to descend from that game. It is not in the menu table, and nothing loads it.

### An older, bigger build behind the last file

After the last file (0x3B1ECF4) the ROM still holds the end of an older image, up to 0x3B4FFDF. It
was larger, so its end sticks out.

| ROM | What it is |
|---|---|
| 0x3B1ECF4 | The last 0x16F88 bytes of its `DLLS.bin`: DLLs 757 to 796 complete, and the end of 756 |
| 0x3B35C7C | Its `DLLS.tab`. Same 796 DLLs, 0x3044B0 bytes of code against 0x2D3410 |
| 0x3B3757C | Its `DLLSIMPORTTAB.bin`: 593 words (518 now). Its highest address is 0x801024D0, against 0x800BCE30 |
| 0x3B37EC0 | `ENVFXACT.bin`, the same as today's |

542 DLLs were bigger, 241 the same size and 13 smaller. **It was a debug build:** in the DLLs that survived,
calls for sound and music also pass the source file, the line and the name of the constant. The
code of this build has none of this. It gives us real names:

| DLL | Source file | Constants |
|---:|---|---|
| 756 | `objects/dragrock/DRcollpieace.c` | `SFX_BigSlabHit1` |
| 759 | `DRcavein.c` | `SFX_DR_CaveinRumble1` 2238, `...2` 2239 |
| 763 | `DRhalolight.c` | |
| 768 | `objects/shop/SPshop.c` | |
| 769 | `SPshopkeeper.c` | |
| 770 | `SPscarab.c` | `SFX_scarabpickup` 1738 |
| 771 | `SPdrape.c` | `SFX_SHOP_CurtainOpen` 2201, `CurtainLoop` 2202, `CurtainRustle` 2203 |
| 779 | `objects/wallcity/WClevcontrol.c` | `MUSIC_WALLEDCITY_MAIN` 260, `MUSIC_WALLEDCITY_CLOCK` 262 |
| 780 | `WCbeacon.c` | `SFX_FIRENORM` 1290, `SFX_FIREROAR` 1291 |
| 781 | `WCpressureswitch.c` | `SFX_SWITCH_PRESS` 2458 |
| 782 | `WCpushblock.c` | `SFX_BLOCK_MOVE` 2489, `HIT` 2490, `LOCK` 2491, `DISAPPEAR` 2501, `APPEAR` 2502 |
| 788 | `WClaser.c` | `LASERSTRIKE` 552, `LASEROFF` 699, `LASERON` 2553, `LASERHUM` 2554 |
| 789 | `WCdial.c` | `AMSFX_DEFAULT_CORRECT_ACTION` 1944, `..._INCORRECT_ACTION` 2322 |
| 791 | `WCfloortile.c` | `SFX_WALLCITY_FloorFall` 2577 |
| 793 | `objects/vehicles/BWlog.c` | `SFX_DF_LogBump` 1901, `SFX_SPLASHIN` 2676, `SFX_SPLASHOUT` 2677, `SFX_INWATER` 2679 |

## 4. Looks unused, but is not

| What | Why it is used |
|---|---|
| `SCREENS.bin`: "SABRE'S ADVENTURE..." and "KRYSTAL'S ADVENTURE..." | Shown by DLL 515 (the Swapstone in SwapStone Hollow) and DLL 590 (`SB_ShipShadow`) |
| DLL 56 | Loaded at boot into a variable nobody reads. But the food bags (DLLs 314 and 315) load it themselves and use it |
| `MODELIND.bin` | Only DLL 325 needs it. Object definitions name models directly |
| "GIANT HEAD" | The options menu shows it as the second cheat |

## Not settled

* Whether sound effect records that hold speech are themselves all used.
* Whether an older opening scene is left. Nothing in the files proves it. The start page plays the map
  `Rolling Demo`, which is in use.
