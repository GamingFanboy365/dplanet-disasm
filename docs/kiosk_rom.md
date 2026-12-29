# A playable ROM with the data of the E3 2002 disc

The Star Fox Adventures demo disc of E3 2002 carries [Nintendo 64 files of *Dinosaur Planet*](kiosk_leftovers.md)
that are a month newer than the known ROM. `tools/kiosk_rom.py` puts them into a ROM that runs.

The result is a **mix, made today** from two sources. It is not a prototype that was found somewhere, and nobody at
Rare ever built or played exactly this version.

You need your own copy of both: the ROM (`baserom.z64`) and an image of the disc (game id `GSAJ01`). The tool checks
both, contains no data of either and needs only Python.

```bash
python3 tools/kiosk_rom.py disc.iso
python3 tools/kiosk_rom.py disc.iso --build disc
python3 tools/kiosk_rom.py disc.iso --check
```

| | `update` (default) | `disc` |
|---|---|---|
| Idea | Your ROM, with the newer data of the disc | Everything that the disc has in Nintendo 64 form, the ROM only for the rest |
| Output | `build/dino_update.z64` | `build/dino_disc.z64` |
| Files from the disc, wholly or partly | 11 of 74 | 24 of 74, 10 of them the same in both |
| Code modules | the ROM's 796 | the disc's 800: 712 the same, 84 newer, 4 new |
| Bytes from the disc | 24.4 of 62.2 million (39 %) | 35.7 of 62.2 million (57 %) |
| Use it | to try the new data | to see how the project went on |

A third build, `converted`, is [a trial](#trial-landscapes-back-from-the-gamecube-form).

`make kiosk-rom DISC=disc.iso` does the same (`BUILD=disc` for the second build).

| Option | |
|---|---|
| `--list` | Shows the source of each of the 74 files and, for `disc`, of each of the 800 modules. Writes nothing |
| `--check` | Compares the build `disc` with your ROM and shows [how much the disc gives back](#cross-check-with-the-rom). Writes nothing |
| `--only data`, `--only code` | `disc` only: takes one half from the disc |
| `--keep GROUP,...` | Leaves groups of files as they are, such as `"texts,camera actions"` |
| `--keep-modules 9-11,210` | Leaves code modules as they are |
| `--no-boot-fix` | Leaves the cartridge check in, which [stops emulators](emulator.md) |

The tool works out the header checksum again. Emulators do not know the changed ROM; the game needs 8 MB of memory and
Flash RAM for its savegames ([settings](emulator.md#settings-that-matter)).

The bugs of the ROM are still in all three. The [fixed version](fixed_version.md#with-the-newer-files-of-the-e3-2002-disc) can be built with these files too; that one is the best to play.

## What is new in both builds

| Group | Files | New |
|---|---|---|
| Sounds and speech | `AUDIO`, `SFX`, `MPEG` | 10 more sound effects (the 977 old ones are the same), 4 more speech clips (numbers 669, 670, 748, 749), 23 changed sound settings. Two of the new clips are used by sounds 3057 and 3058. 68 sounds that nothing uses have become empty |
| Music actions | `MUSICACTIONS.bin` | 2 more records, 308 and 309 |
| Camera actions | `CAMACTIONS.bin` | 10 changed or new records |
| Sky effects | `ENVFXACT.bin` | 6 changed records. Records 305 and 306 are blank on the disc, so the ROM's stay |
| Texts | `GAMETEXT` | 43 of 610 texts |

In the texts, "Fox Mcloud" is now "Fox McCloud", Warlock Mountain is Krazoa Palace in two texts, SWAPSTONE HOLLOW is
THORNTAIL HOLLOW and DESERT FORCE is OCEAN FORCE; the WarpStone explains more, gems power weapons instead of spells, "hit him with your sword" is
"with your staff", and many spelling mistakes are gone. The other texts of the disc are the same, have another number of lines, or belong to
other places in the game. A text is taken only if the fonts of the ROM have all its letters: the disc uses `{` and `}`
for GameCube buttons, and a letter that is missing in a font **crashes the game**. Texts 236, 237 and 239 did.

## What you can see

Compared picture by picture with the unchanged ROM, in the emulator. The test runs without sound, so the new sounds have
**not been heard** in the game. None of the changed texts came up in the tests either; that they can be shown was only checked
letter by letter against the fonts.

| Build | Where | Difference |
|---|---|---|
| both | the caves of maps 51 and 54, and map 53 | The camera stands at another angle: Krystal is lower in the picture, and more of the room above her can be seen |
| both | the other maps that were visited | The same picture. What differs is the phase of moving things, such as rain |
| `disc` | opening flight and outdoor maps | Other colours of sky and light at the same moment. The day goes on by itself, and the game clock is 12 seconds ahead of the ROM's (1:09 instead of 0:57 in the pause menu) |
| `disc` | cutscenes in maps 5, 8, 14 and 23 | At another point after the same time |

So the newer data change little that catches the eye. Most of the 84 newer modules concern enemies and places that these
tests do not reach.

## The code modules of the disc

`DLLS.bin` holds 800 modules in the ROM's [format](dll_format.md) but without the table that says where they begin, and
they were made for a core program that is not on the disc. The tool adapts them:

| Problem | Solution | Evidence |
|---|---|---|
| No table of modules | Found by their headers | 800 headers, no gap between them |
| Which is which | Same order as in the ROM. New: 186, 530, 552 and 695, counted on the disc | Similarity of the code. Five modules were rewritten so far that only their neighbours prove their place: 247, 248, 250, 549 and 688 |
| Other numbers for core functions | 19 runs of numbers are translated | Almost all come from places where the code of both is the same, without a contradiction. Three are less sure: 375 and 376 follow from the order and the way they are called, and for 489 (`objFindNearestOtherInGroup`) two places disagreed, so its neighbours decided. After it, 712 modules equal the ROM's byte for byte |
| Three functions that this core does not have | 109 and 240 print messages; the ROM has an empty function for that. 447 creates an object from a placement: the tool adds 12 instructions that call the usual function | 447: the ROM's versions of its two callers, 303 and 305, call `objSetupObject` there, with the same values |
| The player module (210) has four new functions in the middle, and the core calls the ones behind them by number | They move to the end of its table, and 124 calls in other modules are changed | All 124 calls differ from the ROM's by exactly 4 places. Nothing calls the new ones |
| The HUD (1) puts everything at the right and bottom as far away as the screen is larger than 320 x 240, but asks for the size only when it is loaded. With this core that is during the logos, which are 640 wide: the item buttons, the item list and the picture of a found item were outside of the picture | Both distances are 0, as in the ROM's module | Seen in the emulator, before and after |
| Object groups from 0x3D on are one higher, and the core has no room for one more | One less in 17 places of 8 modules | The same instructions in both, always one apart |
| Sizes of the working memory are lost | The ROM's; more for modules 1, 14 and 688 | The highest address that the code uses |
| 14 more game flags | Added at the end of `BITTABLE.bin`, in free bits. **Not the disc's own places**, which would move the flags of old savegames | The ROM has 2,336, the modules use up to 2,349 |

The import table of the disc, `DLLSIMPORTTAB.bin`, does not help. It has 586 addresses, but the modules use only 521 numbers,
and the addresses do not fit the functions behind them. It belongs to yet another build.

Imports 321 and 508 to 510 of the ROM end in a deliberate crash. Only modules 68, 70, 71 and 727 use them, in both
versions, and those four are the same in both.

### The 84 newer modules

| Kind | Modules |
|---|---|
| System and menus | 1 `hud`, 3 `animseq`, 5 `amseq`, 9 `newclouds`, 10 `newstars`, 11 `newlfx`, 12 `minic`, 13 `expgfx`, 14 `modgfx`, 15 `projgfx`, 24 `waterfx`, 26 `curves`, 27 `objcollide`, 29 `gameplay`, 33 `baddiecontrol`, 41 `partfx_850`, 53 `movelib`, 54 `carryable`, 56 `foodbag`, 59 `minimap`, 65 `menu_options`, 66 `menu_pause`, 74 `picmenu`, 79 `menu_warp`, 89 `cam_path`, 100 `camaim`, 107 `modgfx03`, 180 `modgfx76` |
| Heroes and helpers | 210 `Sabre`, 211 `Tricky`, 212 `Kyte` |
| Enemies | 215 `ClubSharpClaw`, 216 `SandEels`, 217 `GuardClaw`, 222 `SnowWormSmall`, 226 `TumbleWeedBush`, 230 `SandGrabber`, 245 `BalloonBaddie`, 247 `PinPonBaddie`, 248 `PirahnaBaddie`, 250 `TurtleBaddie` |
| Objects used in many places | 266 `sfxPlayer`, 272 `CFPrisonKey`, 274 `DIMPushBlock`, 291 `MagicDust`, 295 `SmallBasket`, 297 `Blue_bean`, 298 `ZBomb`, 303 `FireFlyLantern`, 305 `PortalSpellDoor`, 317 `DB_fruittree`, 321 `Duster`, 344 `SpellOverlay`, 351 `GroundAnimator`, 353 `HitAnimator` |
| CloudRunner Fortress | 369 `CFGuardian`, 370 `CFWindLift`, 373 `CFCloudBaby`, 381 `RobotAnimPatrol`, 386 `CFWindSwitch`, 388 `CFbarrel`, 389 `CFBlastedRoof`, 390 `CFExplodeWall`, 392 `CFForceFieldCon`, 393 `CFSlideDoor1`, 394 `CFTreasureDoor`, 397 `CFTreasRobo`, 398 `CFMagicWall`, 401 `CFRemovalSharpy`, 402 `CFChuckObj1` |
| Other places | 439 `EWTrobotpatrolB`, 496 `NWmammothhelp`, 515 `SHswapstone`, 547 `GP_LevelControl`, 549 `GP_ShrinePillar`, 657 `DB_RockFallgen`, 662 `DB_egg`, 679 `DBshooterball`, 688 `DBstealerworm`, 718 `PerchObject`, 732 `CRSnow`, 733 `DR_LaserCannon`, 744 `DR_Chimmey`, 745 `DR_Cage` |

In the ROM, the three enemies 247, 248 and 250 are copies of the same code. On the disc each has its own.
`DBstealerworm` grew by more than half.

The four new ones follow behind the others:

| Number here | On the disc | What it is |
|---:|---:|---|
| 797 | 186 | Effect module, loaded by `ZBomb` (298) as number 0x1052 |
| 798 | 530 | Object. No object of the ROM uses it |
| 799 | 552 | Object. No object of the ROM uses it |
| 800 | 695 | Object about eggs: "Sending Out A Sand Thief", " FREE EGGS ". No object of the ROM uses it |

All other modules, 2, 4, 6-8, 16-23, 25, 28, 30-32, 34-40, 42-52, 55, 57-58, 60-64, 67-73, 75-78, 80-88, 90-99, 101-106, 108-179, 181-209, 213-214, 218-221, 223-225, 227-229, 231-244, 246, 249, 251-265, 267-271, 273, 275-290, 292-294, 296, 299-302, 304, 306-316, 318-320, 322-343, 345-350, 352, 354-368, 371-372, 374-380, 382-385, 387, 391, 395-396, 399-400, 403-438, 440-495, 497-514, 516-546, 548, 550-656, 658-661, 663-678, 680-687, 689-717, 719-731, 734-743, 746-796, are the same in both.

## Where every file comes from

For the build `disc`. "Same" means that the disc has exactly the contents of the ROM.

| File | Bytes | From the disc | Source |
|---|---:|---:|---|
| Core program and boot code | 674,464 | 0 | ROM: the disc has only the GameCube program |
| `AUDIO.tab` | 108 | 108 | Disc |
| `AUDIO.bin` | 1,170,816 | 1,170,816 | Disc |
| `SFX.tab` | 16 | 16 | Disc |
| `SFX.bin` | 8,597,984 | 8,597,984 | Disc |
| `AMBIENT.tab` | 16 | 16 | Disc, the same in the ROM |
| `AMBIENT.bin` | 1,232,408 | 1,232,408 | Disc, the same in the ROM |
| `MUSIC.tab` | 16 | 16 | Disc, the same in the ROM |
| `MUSIC.bin` | 5,898,472 | 5,898,472 | Disc, the same in the ROM |
| `MPEG.tab` | 4,152 | 4,152 | Disc |
| `MPEG.bin` | 14,482,272 | 14,482,272 | Disc |
| `MUSICACTIONS.bin` | 16,384 | 16,384 | Disc |
| `CAMACTIONS.bin` | 2,048 | 2,048 | Disc |
| `LACTIONS.bin` | 40,960 | 40,960 | Disc, the same in the ROM |
| `ANIMCURVES.bin` | 1,483,540 | 1,085,908 | Both |
| `ANIMCURVES.tab` | 62,424 | 0 | Both |
| `OBJSEQ2CURVE.tab` | 4,098 | 0 | ROM: positions in ANIMCURVES of the ROM |
| `FONTS.bin` | 13,444 | 0 | ROM: the disc's names pictures of its own TEX0.bin |
| `CACHEFON.bin` | 0 | 0 | ROM: empty in both |
| `CACHEFON2.bin` | 0 | 0 | ROM: empty in both |
| `GAMETEXT.bin` | 69,740 | 34,806 | Both |
| `GAMETEXT.tab` | 18,328 | 0 | Both |
| `globalma.bin` | 588 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `TABLES.bin` | 780 | 0 | ROM: older on the disc, with picture numbers of its own TEX1.bin |
| `TABLES.tab` | 68 | 0 | ROM: belongs to TABLES.bin |
| `SCREENS.bin` | 307,232 | 0 | ROM: the same two pictures, but in a GameCube format |
| `SCREENS.tab` | 16 | 16 | Disc, the same in the ROM |
| `SKYANIM.bin` | 8,448 | 8,448 | Disc, the same in the ROM |
| `SKYANIM.tab` | 6 | 6 | Disc, the same in the ROM |
| `VOXMAP.tab` | 4,416 | 0 | ROM: belongs to VOXMAP.bin |
| `VOXMAP.bin` | 585,552 | 0 | ROM: empty on the disc |
| `WARPTAB.bin` | 1,536 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `MAPS.bin` | 750,576 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `MAPS.tab` | 2,752 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `MAPINFO.bin` | 3,136 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `MAPSETUP.ind` | 200 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `MAPSETUP.tab` | 3,372 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `TEX1.bin` | 8,226,592 | 0 | ROM: only in a GameCube format on the disc |
| `TEX1.tab` | 14,616 | 0 | ROM: only in a GameCube format on the disc |
| `TEXTABLE.bin` | 2,832 | 0 | ROM: numbers of TEX0 and TEX1 |
| `TEX0.bin` | 3,490,176 | 0 | ROM: only in a GameCube format on the disc |
| `TEX0.tab` | 4,188 | 0 | ROM: only in a GameCube format on the disc |
| `BLOCKS.bin` | 5,849,138 | 0 | ROM: only in a GameCube format on the disc |
| `BLOCKS.tab` | 4,416 | 0 | ROM: only in a GameCube format on the disc |
| `TRKBLK.tab` | 112 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `HITS.bin` | 166,016 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `HITS.tab` | 4,412 | 0 | ROM: the disc's belongs to its own, later world, whose models and terrain are in GameCube formats |
| `MODELS.tab` | 4,120 | 0 | ROM: only in a GameCube format on the disc |
| `MODELS.bin` | 2,014,032 | 0 | ROM: only in a GameCube format on the disc |
| `MODELIND.bin` | 2,838 | 0 | ROM: belongs to the models, which are in a GameCube format |
| `MODANIM.tab` | 2,058 | 0 | ROM: belongs to the models, which are in a GameCube format |
| `MODANIM.bin` | 11,014 | 0 | ROM: belongs to the models, which are in a GameCube format |
| `ANIM.tab` | 9,188 | 0 | ROM: only in a GameCube format on the disc |
| `ANIM.bin` | 3,330,048 | 0 | ROM: only in a GameCube format on the disc |
| `AMAP.tab` | 4,116 | 0 | ROM: belongs to the models, which are in a GameCube format |
| `AMAP.bin` | 209,408 | 0 | ROM: belongs to the models, which are in a GameCube format |
| `BITTABLE.bin` | 9,400 | 0 | ROM, and 14 more flags for the disc's modules |
| `WEAPONDATA.bin` | 11,832 | 0 | ROM: the disc has all lists of the ROM, but in the order of its own objects |
| `VOXOBJ.tab` | 8 | 8 | Disc, the same in the ROM |
| `VOXOBJ.bin` | 0 | 0 | ROM: empty in both |
| `MODLINES.bin` | 6,496 | 0 | ROM: three of the 40 lists differ on the disc, probably for its own models |
| `MODLINES.tab` | 168 | 0 | ROM: belongs to MODLINES.bin |
| `SAVEGAME.bin` | 6,144 | 0 | ROM: belongs to the game flags |
| `SAVEGAME.tab` | 12 | 12 | Disc, the same in the ROM |
| `OBJSEQ.bin` | 24,712 | 0 | ROM: the disc's belongs to its own object definitions, which have the GameCube layout |
| `OBJSEQ.tab` | 2,212 | 0 | ROM: the disc's belongs to its own object definitions, which have the GameCube layout |
| `OBJECTS.tab` | 5,084 | 0 | ROM: the disc's belongs to its own object definitions, which have the GameCube layout |
| `OBJECTS.bin` | 249,796 | 0 | ROM: the disc's belongs to its own object definitions, which have the GameCube layout |
| `OBJINDEX.bin` | 2,934 | 0 | ROM: the disc's belongs to its own object definitions, which have the GameCube layout |
| `OBJEVENT.bin` | 4,376 | 0 | ROM: the disc has all lists of the ROM, but in the order of its own objects |
| `OBJHITS.bin` | 16,440 | 0 | ROM: the disc's belongs to its own object definitions, which have the GameCube layout |
| `DLLS.bin` | 2,979,472 | 2,979,472 | Disc |
| `DLLS.tab` | 6,432 | 0 | Made here |
| `DLLSIMPORTTAB.bin` | 2,072 | 0 | ROM: addresses in the core; the disc's belong to another core program |
| `ENVFXACT.bin` | 98,304 | 98,112 | Both |
| **Together** | **62,215,582** | **35,652,440** | 57.3 % |

Three files of the disc are **older** than the ROM's. `CAMACTIONS.bin` and `MUSICACTIONS.bin` have newer copies with
short names, `CAMACTIO.bin` and `MUSICACT.bin`, and the tool takes those. The movements of the cutscenes,
`ANIMCURVES.bin`, are from 21 November 2000 and have no newer copy. `update` therefore leaves them out. `disc` takes 1,043 of 1,104
scenes: 985 are the same and 58 are older drafts, some of them much shorter. `--keep cutscenes` leaves the ROM's. Of the other
61, three (167, 1097, 1098) are empty templates on the disc and the rest have another number of actors or share them.

## Cross-check with the ROM

```bash
python3 tools/kiosk_rom.py disc.iso --check
```

This builds the ROM of the build `disc` in memory and compares it with yours, file by file. Only what comes from the disc counts. Files and parts that the
tool copied from the ROM give nothing, although they are of course the same.

**The disc gives back 35,168,832 of the 61,317,716 bytes in the ROM's files, 57.4 %.** With the core program and the boot code it is 56.7 %.

| File | Bytes in the ROM | Given back | | What differs |
|---|---:|---:|---:|---|
| `AUDIO.tab` | 108 | 8 | 7.4 % | Newer |
| `AUDIO.bin` | 1,156,476 | 1,151,672 | 99.6 % | Newer |
| `SFX.tab` | 16 | 8 | 50.0 % | Newer |
| `SFX.bin` | 8,484,152 | 8,484,108 | 100.0 % | Newer |
| `AMBIENT.tab` | 16 | 16 | 100.0 % | Equal |
| `AMBIENT.bin` | 1,232,408 | 1,232,408 | 100.0 % | Equal |
| `MUSIC.tab` | 16 | 16 | 100.0 % | Equal |
| `MUSIC.bin` | 5,898,472 | 5,898,472 | 100.0 % | Equal |
| `MPEG.tab` | 4,136 | 2,680 | 64.8 % | Newer |
| `MPEG.bin` | 14,444,228 | 14,444,228 | 100.0 % | Newer |
| `MUSICACTIONS.bin` | 16,384 | 16,320 | 99.6 % | Newer |
| `CAMACTIONS.bin` | 2,048 | 1,888 | 92.2 % | Newer |
| `LACTIONS.bin` | 40,960 | 40,960 | 100.0 % | Equal |
| `ANIMCURVES.bin` | 1,443,656 | 904,668 | 62.7 % | Older: 985 of 1104 scenes are the same |
| `GAMETEXT.bin` | 69,566 | 25,894 | 37.2 % | Newer: 303 of 610 English texts are the same |
| `SCREENS.tab` | 16 | 16 | 100.0 % | Equal |
| `SKYANIM.bin` | 8,448 | 8,448 | 100.0 % | Equal |
| `SKYANIM.tab` | 6 | 6 | 100.0 % | Equal |
| `VOXOBJ.tab` | 8 | 8 | 100.0 % | Equal |
| `SAVEGAME.tab` | 12 | 12 | 100.0 % | Equal |
| `DLLS.bin` | 2,962,448 | 2,859,460 | 96.5 % | 712 modules equal (2,104,592 bytes), 84 newer (754,868 bytes of them the same), 4 new |
| `ENVFXACT.bin` | 98,304 | 97,536 | 99.2 % | Newer |
| The other 49 files with contents | 25,455,832 | 0 | 0 % | Not on the disc in this form; the reason for each is in the [table of sources](#where-every-file-comes-from) |
| Core program and boot code | 674,464 | 0 | 0 % | On the disc in no form |

Counted are records that are the same in the same place, or, in the sound files and the newer modules, equal stretches of at least 32 or 16 bytes, wherever they stand.

Of the 84 newer modules, 45 are at least 90 % the same. The most rewritten are 248 `PirahnaBaddie` (19.6 %), 250 `TurtleBaddie` (19.6 %), 247 `PinPonBaddie` (21.0 %), 688 `DBstealerworm` (39.5 %), 549 `GP_ShrinePillar` (42.0 %), 718 `PerchObject` (43.2 %), 100 `camaim` (45.1 %), 291 `MagicDust` (45.5 %), 298 `ZBomb` (47.3 %), 394 `CFTreasureDoor` (47.6 %). The tool prints all 84.

How independent is this? The contents are the disc's, but the tables that translate the numbers of core functions were found by comparing with the ROM. That they are right shows in the
result: 422 of these numbers fill 7,558 places in the 712 equal modules, and all fit. Of the 422, 298 are used by two or more modules; the others rest on one module
each. The sizes of the modules' working memory come from the ROM too, but they are in `DLLS.tab`, which does not count.

**How far this can go.** The core program and the boot code, 674,464 bytes, are on the disc in no form: no copy, no older version, no listing. No conversion can bring them back, so a ROM
from the disc alone will never start. What could still grow is the part that exists there only in GameCube form.

### Trial: landscapes back from the GameCube form

The ROM is the answer sheet here, so this was tried with `BLOCKS.bin`. The disc has the pieces of landscape in an early GameCube format. For 262 of the ROM's 1,102
pieces it has nearly the same piece (at least 90 % the same triangles). `--build converted` turns those back into Nintendo 64 pieces and puts them into the build `disc`:

```bash
python3 tools/kiosk_rom.py disc.iso --build converted
```

| What | How much agrees with the ROM |
|---|---|
| Triangles | 36,795 of 36,811; 226 pieces have exactly the ROM's triangles. These are the pieces chosen for being alike. Over all disc pieces with any partner in the ROM it is 78 % of the ROM's triangles |
| Texture coordinates | 96.0 % within the rounding of the disc, which has 256 steps per picture |
| Vertex colours | 92.2 % within the rounding of the disc, which keeps 4 of 8 bits |
| Whole corners, every value exact | 6.3 % |
| Unpacked pieces, in equal stretches of at least 16 bytes | 10.0 %, 186,057 of 1,855,096 bytes |
| Which texture | Taken from the ROM. The disc has its own numbers; the most frequent partner of each is right for about 85 % |
| Drawing settings | Taken from the ROM. Guessed from the settings on the disc, fewer than half are right |
| Animation groups and the unknown fields | Taken from the ROM |

So the **shape** of these places can be won back and the **exact file** cannot: colours and coordinates were rounded for the GameCube, and the rest is missing.
That is why the numbers above do not count it. It adds nothing for a player either, since the ROM has the better original of each piece. The other pieces of the
disc are changed too much, or belong to the later world.

Textures were not tried. Neither were models and animations.

## Why the disc alone is not enough

There is no Nintendo 64 program on it: neither the boot code nor the core, the 674,464 bytes that start the game, draw, and load
everything else. The only programs on the disc are for the GameCube, and the import table names addresses
in a core that is missing. Models, textures, animations and terrain are there only after their conversion for the
GameCube, and `VOXMAP.bin`, which tells enemies where they can walk, is empty. The maps and objects of the disc are those of a later,
rebuilt world and need these models. So more than half of the files have to come from the ROM.

## Tests

With `tools/emulator.py`, always next to the unchanged ROM:

| Test | Unchanged ROM | `update` | `disc` |
|---|---|---|---|
| Logos, GAME SELECT, name, new game, 90 s | runs | runs | runs |
| 48 maps, 14 s each, entered by a jump | 44 run | 44 run | 45 run |
| Maps where the jump crashes | 15, 24, 25, 44 | 15, 24, 25, 44 | 24, 25, 44 |
| Playing in SwapStone Hollow (7) and Diamond Bay (35), 50 s each: running, staff, C buttons, pause menu, saving the game | runs | runs | runs |
| The same as the second hero, in SwapStone Hollow (7) and Walled City (13) | runs | runs | runs |
| Options menu | runs | runs | runs |
| Most memory used in a map, of 4,014,080 bytes | 3,065,008 | 3,004,820 | 3,012,692 |

The jumps start inside a new game, not on the game select screen, whose pictures would fill the heap. The four crashes are not a lack of memory:
in every one the main heap still had more than 970,000 bytes free. They read from invalid addresses: in the control code of an object (15), at the same
place in the core (24 and 25) and while an object is set up (44). The jump skips the usual way into a map, which probably causes them. The new data does
not, since the unchanged ROM has them too. The memory in use at one moment differs by at most about 80,000 bytes between the builds.

The build `converted` was tested less: the same 48 maps, with the same result as `disc`, and playing in Willow Grove (37), which is made only of converted pieces, and in
SwapStone Hollow (7). The heroes stand and walk on the converted ground. The pictures look the same but for slight tints in dark places.

Not tested: a real Nintendo 64, a whole playthrough, the bosses, most enemies, and sound. Without any file or module of the
disc, the tool gives the [ROM that boots](emulator.md#the-byte-identical-rom-does-not-boot), byte for byte up to the end of the last
file (`0x3B1ECF4`), so its packing changes nothing by itself. Behind it the original has [remains of an older build](rom_layout.md)
where the tool writes `FF`. The "unchanged ROM" of these tests is that one.
