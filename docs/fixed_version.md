# The fixed version

A patch that repairs bugs of the 1 December 2000 build, starts on any cartridge and brings
[Sabre](../wiki/github/Sabre.md) back in the place of Fox McCloud. It is **work in progress**: more fixes are being added, and the goal is a game
that can be completed from start to end. See the [roadmap](roadmap.md).

## Applying the patch

[`patches/dinosaur_planet_fixed.bps`](../patches/dinosaur_planet_fixed.bps) works on the unmodified ROM with the SHA-1
`cb9760b49198f7b754593a01c8ed642211caacde`. Any program for BPS patches can apply it.
A BPS file holds checksums of both ROMs, so it refuses a wrong one, such as a ROM that was already "cracked".

To build the ROM and the patch from the source:

```bash
make fixed
```

`make run-fixed` starts it. `python3 tools/fix_rom.py --only TEXT` builds with only the fixes whose name contains the text, for tests.

## Sabre is back

* **Model.** `Sabre` and `AnimSabre` use models 7 and 8, which show Fox. Both now contain the shape of model 10, Rare's own complete Sabre, which no object
  used. It has the same 36 joints. The number of animations stays as it was, so he has all 589 of them.
* **Texts.** Five English texts called the hero Fox. In 143, 202 and 595 only the name is changed. In two others the story of *Star Fox* was written in, and **the new words are
  ours, not Rare's**:

  | Text | Before | Now |
  |---:|---|---|
  | 56 | "I am Fox Mcloud, Royal Knight of the Lylat System. I've come ..." | "I am Sabre. I've come ..." |
  | 517 | "... that I was able to contact, General Pepper." | "... that I was able to contact your father." |

* **Voices are not done yet.** Some recordings still say "Fox".

Nothing of this is stored in the repository: `tools/dino/restore.py` takes it from your ROM.

## Bugs fixed in the code

The fixes are assembly in [`fixes/`](../fixes). "Tested in the code only" means: the fault is plain in the disassembly and the fixed
ROM runs, but the scene itself was not played.

<!-- fixes -->

### The swoop bird aims at its path

* **Where:** DLL 235 `Swoop_flyAlongCurve` 0x1520
* **Bug:** The distance on the ground was the root of dx * dx * dz * dz.
* **Now:** It is the root of dx * dx + dz * dz.
* **Tested:** in the code only

### The Kamerian dragon loses energy only from real hits

* **Where:** DLL 707 `KamerianBoss_control` 0x1B8C
* **Bug:** Hits on a part that is still closed ran on into the code that takes energy away, and the energy could fall below nothing and become full again.
* **Now:** Such hits end there, and at nothing it stops.
* **Tested:** in the code only

### Starts on any cartridge

* **Where:** core `mainCheckDevCart` 0x800145AC; DLL 3 `animseq` 0x645C; DLL 210 `Sabre` 0xA670
* **Bug:** The game reads a mark from a development cartridge and clears its own memory when the mark is missing, so the screen stays black.
* **Now:** The three places act as if the mark had been found.
* **Tested:** in the game

### Memory: every heap is tried

* **Where:** core `mmAlloc` 0x80016AA8
* **Bug:** The game has three heaps. A request of 4,500 bytes or more looked only in the first and second, one of 1,024 or more only in the second and third, a smaller one only in the third. So a request could fail while 100 KB lay free. No map was seen to get that far in normal play.
* **Now:** The order is the same, but the heaps that are left are tried too.
* **Tested:** in the code only

### The mist on two-layer ground is drawn the plain way

* **Where:** core `trackDrawList` 0x800435B0
* **Bug:** Not a fault on the console. Ground that mixes two textures, such as rock that goes over into grass, gets its mist as a third layer. That layer is plain white, and only the last stage of the graphics chip puts the colour of the fog in its place. Simple video plugins such as `rice` skip that and show large white surfaces.
* **Now:** The layer has the colour of the fog from the start and is laid over the ground in the usual way.
* **Tested:** in the game

### A lost sound does not stop the game

* **Where:** core `osSyncPrintf` 0x800815D4
* **Bug:** The game has 32 places for playing sounds. When all are taken it writes a line to the port of the development board and waits until the board has read it. Without the board that wait never ends.
* **Now:** The function returns at once; the sound is left out.
* **Tested:** in an emulator that is as strict as a console (ares)

### Free memory starts empty

* **Where:** core `mmInit` 0x80016900
* **Bug:** The loop that fills the free memory at the start compares an address with a size and never runs. Emulators start with zeros there, a console does not.
* **Now:** The loop runs up to the end of the memory and writes zeros.
* **Tested:** in an emulator that is as strict as a console (ares)

### Two loads at the same time

* **Where:** core `fsReadRom` 0x8003734C
* **Bug:** The main program and the loading thread use the same request block and the same answer queue. When both read from the cartridge at once, one read is lost or answered too early.
* **Now:** Each call has its own block and queue on its stack.
* **Tested:** in the code only

### The save chip is recognised

* **Where:** DLL 31 `savegame`, savegameFlashReadId 0x7A0
* **Bug:** Before it reads the name of the save chip the game writes the buffer back to memory instead of marking it as out of date. The processor can then see old bytes, take the wrong kind of chip and read saves from wrong places.
* **Now:** The buffer is marked as out of date.
* **Tested:** in the code only

### No writing to the cartridge

* **Where:** core `mainWriteDevCart` 0x80014598
* **Bug:** The first thing the game does is to write to an address of the development cartridge.
* **Now:** It does not.
* **Tested:** in the game

### Numbers the console cannot calculate with

* **Where:** core exception handler, jump at 0x80080704; the new code lies in `__osRdbSend` 0x800826C0, which only a development board needs
* **Bug:** The processor of the console stops at some calculations: with a number that is not valid or extremely small, and when a number that is too large is turned into an integer. The game then shows its crash screen. Most emulators go on.
* **Now:** The bad number is replaced and the calculation is done again: by zero, or for the change to an integer by the smallest integer, which is what emulators on a PC give.
* **Tested:** in an emulator that is as strict as a console (ares)

### Magic walls without a sidekick

* **Where:** DLL 398 `CFMagicWall_control` 0xE4 (CloudRunner Fortress)
* **Bug:** The wall measures its distance to the sidekick also when there is none, and the game crashes.
* **Now:** Only the player counts then.
* **Tested:** in an emulator that is as strict as a console (ares)

### The picture after the last boss

* **Where:** DLL 702 `KT_Rex_logicDead` 0x2E00
* **Bug:** The game goes back to the start map but does not ask for the start menu, as the game over screen does. The picture stays black for ever.
* **Now:** The logos and the title follow.
* **Tested:** in an emulator that is as strict as a console (ares), with a jump instead of the fight

### Two programs share the odd floating point registers

* **Where:** core exception handler 0x80080690 and `__osDispatchThread` 0x80080D9C; the new code lies in `osMotorInit` 0x8007E394, which is never used
* **Bug:** The game switches the processor to 32 floating point registers (osCreateThread, status 0x0400FF03), and the hand-written functions for matrices, animation and distances use all of them. When a program is interrupted, only the 16 even ones are kept. The loading program and the sound program have a higher priority than the game and also use odd ones, so a joint or a distance the game is just working on can get a wrong value for one picture.
* **Now:** The odd ones are kept too, below the stack of the interrupted program.
* **Tested:** in the code only

### Too many collision faces at one place

* **Where:** core `hitTrackInit` 0x80053318, `hitTrackCollect` 0x80053804, end of a face in `hitTrackCollectBlocks` 0x8005464C and `hitTrackCollectModel` 0x80054D6C; the new code lies in `rdbPutString` 0x800813BC, which nothing needs after the fix "A lost sound does not stop the game"
* **Bug:** The list of the faces near a character has room for 250. The end of the list is stored (0x800BB260) but never looked at. Loading a saved game in Diamond Bay with Tricky stops the console: `Tricky_setup` does not call `objcollideReset`, so in his first frame he is moved from the origin of the world to his place, and 274 faces are found on the way. They are written over the list of the walls behind it, whose numbers are then not valid. Most emulators do not notice that. Coming from another map through a warp without Tricky did not stop it.
* **Now:** Room for 500, and more than that are left out.
* **Tested:** in an emulator that is as strict as a console (ares)

### Objects whose own map is empty

* **Where:** core `mapScanRecords` 0x80046010
* **Bug:** Some objects carry a small map with objects. Two of these maps are empty (91, the flat rock of the boss Drakor, and 95, the column of the Kamerian). For an empty map the length of the list was not set, and the length of the object before it was used: the game read whatever was in memory as a list of objects. The console stops there.
* **Now:** The length is 0.
* **Tested:** in an emulator that is as strict as a console (ares)

### The wall crawler ends its leap, the lamps of the ship swing

* **Where:** DLL 219 `WallCrawler_statePounce` 0x1080; DLL 331 `CFTreasureChest_shared_control` 0x1BF8 (object SB_Lamp)
* **Bug:** These two places calculate with 64-bit numbers and put the upper half into an odd register. The game runs with 32 separate registers, so the number becomes 0: the speed of the leap is compared with 0 and not with 0.25, and the lamps do not turn against the camera by 1.5 times its angle.
* **Now:** 32-bit numbers.
* **Tested:** in the code only

### Pressure plates go back to their place

* **Where:** DLL 287 `WCTemplePressur_seqCallback` 0x7CC; DLL 781 `WCPressureSwitc_seqCallback` 0x780
* **Bug:** When a scene resets the plate, its x position was written into z and then lost.
* **Now:** It goes into x.
* **Tested:** in the code only

### Particle emitters in world space send out their own effect

* **Where:** DLL 332 `FXEmit_emit` 0xA9C
* **Bug:** One of the branches read the wrong field and always started effect 0.
* **Now:** It reads the number of the effect, as the others do.
* **Tested:** in the code only

### The bone dust scene waits for the last piece

* **Where:** DLL 548 `GPBoneHead_isAllTaken` 0x13AC
* **Bug:** The check for pieces that are left never looked at the first one.
* **Now:** It looks at all.
* **Tested:** in the code only

### Log fires keep their sound

* **Where:** DLL 531 `DIMLogFire_seqCallback` 0x690, 0x7C4
* **Bug:** After the sound of a fire was stopped the game still thought it was playing. It never came back, and the next stop could cut off the sound of something else.
* **Now:** The note about the sound is cleared.
* **Tested:** in the code only

### The boulder does not listen to the second controller

* **Where:** DLL 536 `DIMBoulder_control` 0x144
* **Bug:** Holding A on controller 2 let the boulder go. This was a help for testing.
* **Now:** Only a hit does.
* **Tested:** in the code only

### The galleon does not listen to the D-pad

* **Where:** DLL 572 `SB_Galleon_updateBattle` 0x13C8
* **Bug:** Up on the D-pad counted as a hit on the ship. This was a help for testing.
* **Now:** Only a hit does.
* **Tested:** in the code only

### The cage falls silent when it is opened

* **Where:** DLL 745 `DR_Cage_control` 0x218, 0x390
* **Bug:** The test was the wrong way round: the sound was stopped only when it was not playing.
* **Now:** It is stopped when it plays.
* **Tested:** in the code only

### The falling tunnel flickers

* **Where:** DLL 757 `DR_CollapseTube_animateTexture` 0x31C, 0x324
* **Bug:** The picture chosen for the flicker was replaced at once by a value that was never set.
* **Now:** The chosen picture stays.
* **Tested:** in the code only

### Blocked stone blocks stay where they are

* **Where:** DLL 782 `WCPushBlock_control` 0x670
* **Bug:** To see whether a block had somewhere to go, its height was compared with the z of the goal. A block with no way out still began to slide.
* **Now:** z is compared with z.
* **Tested:** in the code only

### The smoke ring fades away

* **Where:** DLL 136 `modgfx32_start` 0x334
* **Bug:** The last of twelve steps of this effect was not counted, so the smoke of logs, rock falls and fires in Diamond Bay vanished at once.
* **Now:** All twelve run.
* **Tested:** in the code only

### No crash without a sidekick or a path

* **Where:** DLL 516 `SC_lightfoot_logicWork` 0x1CF8; DLL 721 `SC_beacon` 0x9A4; DLL 722 `MMP_mseedrecept` 0xE20; DLL 723 `GPbonfire` 0xBE8; DLL 708 `Nurse_stateFly` 0xBB8
* **Bug:** The answer of a search was used without a look whether anything had been found.
* **Now:** The step is left out when there is nothing.
* **Tested:** in the code only

### Speeder bikes straighten up

* **Where:** DLL 711 `IMSnow` 0x21B8 and DLL 732 `CRSnow` 0x25C0, `movePlayerBike`
* **Bug:** When the lean of the bike should go back to nothing it grew instead.
* **Now:** It goes back.
* **Tested:** in the code only

### No free scarabs on the D-pad

* **Where:** DLL 210 `Sabre_control` 0x9B4
* **Bug:** Holding up on the D-pad gives the hero a scarab in every picture. This was a help for testing.
* **Now:** The button does nothing.
* **Tested:** in the code only

### Hurting ground works at one speed

* **Where:** DLL 210 `Sabre_updateStep` 0x150C, 0x15B0
* **Bug:** The time until ground of types 6 and 26 hurts again was counted twice when the game was slow: at two frames per picture it hurt after half the time, at three after a third.
* **Now:** Every step takes off one, because the function already runs once per frame.
* **Tested:** in the code only

### The first look at an item waits for the dark screen

* **Where:** DLL 210 `Sabre_stateCollectFirst` 0x163FC
* **Bug:** The code looked at the address of the function that says whether a fade is over and never called it, so the scene could start while the screen was still fading.
* **Now:** The function is called.
* **Tested:** in the code only

### Tricky's food is used up

* **Where:** DLL 211 `Tricky_stateFollow` 0x1BF4
* **Bug:** There are two food bags. Feeding Tricky from the second one never used it up and wrote its count into the first.
* **Now:** The count goes back to the bag it came from.
* **Tested:** in the code only

### Tricky starts where he stands

* **Where:** DLL 211 `Tricky_setup` 0x330
* **Bug:** The setup of Tricky does not call `objcollideReset`, as that of the other animals does. The old places of his feet and body stay at 0, 0, 0, so his first step goes from the origin of the world to where he stands. Every face on the way is collected, too many for the list in Diamond Bay (see "Too many collision faces at one place").
* **Now:** The call is there, and the old places are where he stands.
* **Tested:** in an emulator that is as strict as a console (ares)

<!-- /fixes -->

## White surfaces

In some emulators large parts of the landscape are plain white. The cause is the video plugin, which leaves out a step of the console's graphics chip, but the fixed
version also avoids that step now, so that the white is gone or much weaker there. With `GLideN64` the landscape is right with either ROM.
[Emulator](emulator.md#white-surfaces) explains the cause and names an emulator to use.

## Real hardware

It has **not been tried on a console**. It was tested in [ares](https://github.com/ares-emulator/ares), set up to be as strict as a console: maps 2 to 54 were each run for
10 seconds after a jump to them, without a crash. Maps 7, 35 and 37 were run again after the change to the mist was added. None of this is a complete playthrough. The fixes marked "as strict as a console" were found this way.

* **Expansion Pak:** needed, as for the original.
* **Saving:** the game uses Flash RAM of 1 Mbit. The ID of the ROM is still `NDPE`; a flash cartridge that does not know it must be set to *FlashRAM 1 Mbit* by hand.
* **If it stops:** a screen with "SP CRASHED" or "DP CRASHED" is the game's own report that the graphics chip hangs. A photo of it helps.

## Adding a fix

The format is explained at the top of `tools/dino/fixes.py`. This list is made from the comments in the fix files by `make docs`.
