# The fixed version

A patch that repairs bugs of the 1 December 2000 build, starts on any cartridge, brings [Sabre](../wiki/github/Sabre.md) back in the place of Fox McCloud and
closes the gaps in the story, so that the game **should be possible to complete**. Nobody has played it through yet. It is **work in progress**, see the [roadmap](roadmap.md).

What a player notices most:

* **The story goes on to the credits.** [Ten breaks](story.md) are closed, from key items that crashed the game to an ending that was never started.
* **Title screen, options and language.** The title screen with the logo of the game comes after the logos, and B on the game select screen leads back to it; before, nothing led
  there. Settings are saved and loaded.
* **Crashes are gone** in the Walled City, Moon Mountain Pass, CloudRunner Fortress, Drakor's arena, after a jetbike race, when A is pressed on arrival, and when
  a saved game with Tricky is loaded in Diamond Bay.
* **Sabre is the hero again.**
* **No white landscape** in simple emulators, and a list of dangers for a real console is removed.

## Applying the patch

[`patches/dinosaur_planet_fixed.bps`](../patches/dinosaur_planet_fixed.bps) works on the unmodified ROM with the SHA-1
`cb9760b49198f7b754593a01c8ed642211caacde`. Any program for BPS patches can apply it.
A BPS file holds checksums of both ROMs, so it refuses a wrong one, such as a ROM that was already "cracked".

To build the ROM and the patch from the source:

```bash
make fixed
```

`make run-fixed` starts it. `python3 tools/fix_rom.py --only TEXT` builds with only the fixes whose name contains the text, for tests.

## With the newer files of the E3 2002 disc

There is a second version, with everything above **and** the [newer Nintendo 64 files](kiosk_rom.md) that Rare left on the *Star Fox Adventures* demo disc of
E3 2002. You need your own image of that disc (game id `GSAJ01`):

```bash
make fixed-disc DISC=disc.iso
```

This writes `build/fixed_disc/dino.z64` and a patch of its own, `build/fixed_disc/dinosaur_planet_fixed_e3.bps`, for the same unmodified ROM. The patch is **not in
this repository**, because it holds code and sounds of Rare's that are not in the ROM. The two patches cannot be put on top of each other: use one or the other.

Both versions can also be built [for the GameCube](../gamecube/README.md#building).

| From the disc | |
|---|---|
| Code modules | 87: 83 newer ones and 4 new ones. The other 713 are the ROM's, with the fixes |
| Sounds and speech | All, with four new recordings |
| Texts | 34 corrections |
| Actions for music, camera and environment | All |

What stays as it is in the first version:

* **Sabre.** Nine changed texts of the disc are left out: they are not corrections but new names for *Star Fox Adventures* ("ThornTail", "Krazoa Palace", a staff in place of the
  sword), or have a new mistake. The changes to texts and recordings that call him Fox are made in the disc's files too.
* **The story.** Placements, bits and models are the ROM's.
* **Scenes.** The disc's movements are older drafts (21 November 2000), so they are not taken.

**The fixes in Rare's newer code.** Fifteen fixes touch modules that Rare had changed. `tools/dino/e3.py` compares both versions of a module, finds the place of each
fix in the newer one and stops if the code there is different. What had to be decided by hand is in `fixes/*.s` as `@disc`:

* **Rare had repaired two of the bugs too**: the [sliding door](#no-crash-without-a-sidekick-or-before-the-player-is-there) no longer looks for the player while the map is loaded, and the
  [magic wall](#magic-walls-without-a-sidekick) asks whether there is a sidekick. The [check for a development cartridge](#starts-on-any-cartridge) is gone from two modules.
* **One newer module has a new bug.** `CFPrisonKey` (272) lost the line that reads the number of the item's bit, so the player would get whatever lay in memory for every
  key item. The rest of it is the same, so the ROM's module with its fix is used.
* The [settings](#settings-are-loaded-when-the-game-starts) needed a version of their own.
* **The newer HUD drew the item buttons, the item list and the picture of a found item outside of the screen.** It asks for the size of the screen only once, while the logos
  are shown, which are 640 wide. `tools/kiosk_rom.py` [repairs this](kiosk_rom.md#the-code-modules-of-the-disc), so the builds of that tool have it too. Copies of this version built before
  29 December 2026 still have the fault.

**What Rare repaired besides**, seen while comparing: the ROM counts the second SpellStone as placed as soon as the player enters Golden Plains, probably a leftover of testing; the
newer `GP_LevelControl` does not. It also starts the scene at the three shrine pillars there, which the ROM never starts.

**Tested** like the first version: the nine places where the original crashes or used to, maps 2 to 54 for 10 seconds each in the emulator that is as strict as a console, the
four of these and map 9 with Sabre too, the gold nugget of Cape Claw, and the end of the game from the dragon to GAME SELECT, with both fights marked as won by hand. No crash. The newer recordings were
checked for the name Fox. **Not tested:** a playthrough, the newer modules in the places where they matter (such as the thief worms of Diamond Bay), and a real console.

## Sabre is back

* **Model.** `Sabre` and `AnimSabre` use models 7 and 8, which show Fox. Both now contain the shape of model 10, Rare's own complete Sabre, which no object
  used. It has the same 36 joints. The number of animations stays as it was, so he has all 589 of them.
  This older model does not set the light for the sword in his hand, so one of the fixes below does it.
* **Texts.** Five English texts called the hero Fox. In 143 and 595 only the name is changed. In the other three the words around the name are gone too, so that
  the texts match the voices. No word is added.

  | Text | Before | Now |
  |---:|---|---|
  | 56 | "I am Fox Mcloud, Royal Knight of the Lylat System. I've come to take the Prince back ..." | "I've come to take the Prince back ..." |
  | 202 | "My name is Fox, and this is the Crown Prince of the EarthWalkers." | "This is the Crown Prince of the EarthWalkers." |
  | 517 | "You must be Fox, Randorn spoke very highly of you." | "Randorn spoke very highly of you." |
  | 517 | "it was from there that I was able to contact, General Pepper." | Left out |

* **Voices.** In 21 recordings that the game can play, somebody says "Fox" or tells of *Star Fox*. None of them does now. No voice is imitated: every word is
  Rare's own recording of the same character.

  | Recording | Who | Now | How |
  |---:|---|---|---|
  | 196 | Belina Te | "**Sabre!** You made it!" | "Sabre" from 199 |
  | 264 | Tricky | "Show her, **Sabre!** Show her the SpellStone!" | "Sabre" from 275 |
  | 312 | Tricky | "**Sabre,** look!" | "Sabre" from 275 |
  | 501 | Tricky | "This is my friend **Sabre!** ..." | "Sabre" from 787 |
  | 674 | The queen of the EarthWalkers | "Thank you, **Sabre.**" | "Sabre" from 827 |
  | 826 | The queen of the EarthWalkers | "Be strong, **Sabre.** Be strong." | "Sabre" from 827 |
  | 416 | Krazoa | "Time is running short! **Sabre** must hurry!" | "Sabre" from 34 |
  | 883 | Probably Randorn | "**Sabre!**" | "Sabre" from 901 |
  | 887 | Randorn | "Krystal. How is **Sabre?**" | "Sabre" from 901 |
  | 888 | Krystal | "**Sabre's** fine. He's just happy that you're alive." | "Sabre's" from 35 |
  | 798 | Drakor | "... Tell him, **Sabre.** Tell him how you destroyed his god." | The whole line from 790, a take that the game never plays |
  | 889 | Randorn | "I have had enough of these constant battles. I blamed myself." | He spoke of Andross, the Star Fox team and Pigma. The first sentence is from 894, which the game never plays |
  | 899 | Probably Krystal | "Of course I remember." | The rest, about General Pepper, is silent |
  | 189 | The hero | "This is the Crown Prince of the EarthWalkers. ..." | "My name is Fox, and" is silent |
  | 426 | The hero | "I've come to take the prince back ..." | The introduction as Fox McCloud is silent |
  | 896 | The hero | "Can you hear me? It's me!" | The name is silent |
  | 318, 343 | EarthWarrior | "You are very brave to help us. ...", "Hurry! I won't ..." | The name is silent |
  | 403 | Kyte | "But you're not ...!" | Both names are silent |
  | 811 | The king of the EarthWalkers | "Randorn spoke very highly of you." | "You must be Fox" is silent |
  | 812 | The king of the EarthWalkers | "... uncovered a chamber beneath this very temple." | The sentence about General Pepper is silent |

  Where a line is only shortened, no recording of that character says "Sabre". Each recording keeps its length, so everything after it stays in time, and
  mouths stay shut in the silent parts. The sound is not compressed a second time: whole frames of 26 ms are moved
  (`tools/dino/speech.py`). 17 more recordings say "Fox", but no sound uses them, so they are unchanged.

  *Tested:* the game's own player played all 21 in an emulator. Speech recognition finds no "Fox" in them any more. Nobody has judged by ear yet how natural the joins sound.

Nothing of this is stored in the repository: `tools/dino/restore.py` takes it from your ROM.

## Bugs fixed in the code

The fixes are assembly in [`fixes/`](../fixes). "Tested in the code only" means: the fault is plain in the disassembly and the fixed
ROM runs, but the scene itself was not played. In the fixes for the story "in the game" means that the repaired step was seen, started by
setting game bits or by a warp; see [the story from start to end](story.md).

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

### No crash without a sidekick or before the player is there

* **Where:** DLL 243 `Lunaimar_updateActive` 0xD00 (Moon Mountain Pass); DLL 393 `CFSlideDoor1_setup` 0xB8 (CloudRunner Fortress); DLL 223 `CannonClaw_control` 0x120
* **Bug:** Lunaimar measures the distance to the sidekick, and the gunner of the cannon in DarkIce Mines tells the sidekick that he was hit, also when there is none. The sliding door measures the distance to the player while the map is loaded, when he is not made yet. Each of them then reads from an address near 0: a crash.
* **Now:** Lunaimar goes for the player, nobody is told, and the door starts closed.
* **Tested:** in the game, the gunner in the code only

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

### The picture fades out before a warp

* **Where:** core `mapWarp` 0x8004D1D4, `mapWarpUpdate` 0x8004D3C4
* **Bug:** A warp with a fade starts the fade and then waits for its end. The question "is the fade at its end" was asked in the same frame, when the answer still belonged to the fade before. So the place changed at once with a hard cut, and only then the screen went black and came back.
* **Now:** The question is asked from the next frame on. A warp that is under way is not started again.
* **Tested:** in the game

### Memory: one thread at a time

* **Where:** core `interruptsDisable` 0x80014E70, `interruptsEnable` 0x80014E9C; `mmAllocFromPool` 0x8001705C
* **Bug:** The heap and the loading queue are guarded by a pair of functions that do nothing, because the byte that switches them on is never set. The loading thread can run in the middle of an allocation of the main thread and damage the lists. When no block was free, the guard was not even released.
* **Now:** The pair raises the priority of the thread that is inside above that of the others that use the heap, and sets it back. Interrupts and sound go on.
* **Tested:** in the code only

### Unpacking: one thread at a time

* **Where:** core `rzipUncompress` 0x8003A4B4
* **Bug:** The unpacker keeps its places in the packed and the unpacked data in global variables, and both the main thread and the loading thread use it. When one interrupts the other in the middle of a file, the rest of that file becomes garbage.
* **Now:** The guard of the heap (see above) holds for the unpacker too.
* **Tested:** in the code only

### A scene goes on without an actor that has no memory

* **Where:** DLL 3 `animseqPlay` 0x8C18, 0x8DE0
* **Bug:** A scene makes its actors when it starts. When the memory is full there is no actor, but his state was written all the same, at address 0. No map was seen to fill the memory in normal play; a test that kept the picture of the game select screen in memory did it.
* **Now:** The actor is left out.
* **Tested:** in the code only

### The list of memory to be freed later can no longer run over

* **Where:** core `mmFreeQueue` 0x800175D4
* **Bug:** The list has room for 420 blocks and nobody checked it. The next blocks overwrite the counter of the list and the pointer to the table of loaded models behind it; the game then crashes in `ModFreeModel`.
* **Now:** When the list is full the block is freed at once.
* **Tested:** in the code only

### A picture that finds no room is loaded again after a clean-up

* **Where:** core `texLoad` 0x8003CD7C, new code in `animUnpackBits` 0x800204FC
* **Bug:** Memory that is given back stays taken for two more frames, because the graphics chip may still read it. The background of the name screen needs 614 KB in one piece, and so does that of the game select screen before it. After playing for a while there is only one such piece. The second picture is then missing, and drawing a picture that is not there divides by zero: the console stops when a new game is started.
* **Now:** When a picture finds no room, the game waits for the graphics chip, frees at once what is waiting to be freed and tries again.
* **Tested:** in the game

### Enough room for the shadows of many objects

* **Where:** core `shadowInit` 0x8004D484
* **Bug:** Drawn shadows use six buffers in one piece of memory. It is 0x8020 bytes long, but the last buffer starts at 0x76C0 and may hold 0x1900 bytes, so 0x8FC0 are needed. With more than 150 shadow corners on the screen, in every other picture, the rest is written over the drawing commands of the simple shadows. The graphics chip then gets corners for commands: it can hang or draw into any place in memory. Seen on the ground floor of Dragon Rock with a crowd of creatures.
* **Now:** The piece is as long as its buffers.
* **Tested:** in the game

### Enough room for the sound commands of a crowd

* **Where:** core `amInit` 0x80011940
* **Bug:** For every picture the game writes a list of commands for sound. Each of the two buffers has room for 2,048 commands, and nothing checks this. 32 sounds at once and the music need more: 2,063 were counted on the ground floor of Dragon Rock. The rest is written over whatever lies behind, there the program of the health display, and the game crashes in the next picture.
* **Now:** Room for 4,096 commands. The most seen were 2,158, with 59 voices; the game plays at most 72.
* **Tested:** in the game

### The mist on two-layer ground is drawn the plain way

* **Where:** core `trackDrawList` 0x800435B0
* **Bug:** Not a fault on the console. Ground that mixes two textures, such as rock that goes over into grass, gets its mist as a third layer. That layer is plain white, and only the last stage of the graphics chip puts the colour of the fog in its place. Simple video plugins such as `rice` skip that and show large white surfaces.
* **Now:** The layer has the colour of the fog from the start and is laid over the ground in the usual way.
* **Tested:** in the game

### The light on what the hero holds

* **Where:** core `objDrawModel` 0x80035558
* **Bug:** Weapons are drawn in a colour that the model of their holder must set first, and only models with bit 4 of the byte 0x71 do so. Fox's models have it, Sabre's older one does not, so his sword was plain white. The original game does not show this, it comes from the change of the hero.
* **Now:** The colour is also set by every object that holds something.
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

### The title screen comes after the logos

* **Where:** DLL 61 `menuLogoUpdate` 0x1B0
* **Bug:** After the logos came the game select screen, with nothing but the files. The title screen (DLL 62) has a page with PRESS START that it only shows when the logos were the screen before it, but nothing led there.
* **Now:** The logos lead to the title screen, in the way the game select screen does: low resolution, and the place of a new game is loaded as its background. START leads to the game select screen.
* **Tested:** in the game

### The title screen shows the logo of the game from the start

* **Where:** DLL 62 `menuStartpageDraw` 0x844
* **Bug:** The title screen loads the logo (texture 0xC5) but only draws it once the scenes behind it have been through all five places, which takes minutes. It was also 6 pixels right of the middle.
* **Now:** The logo is there at once, in the middle and a little higher, so that it hides less of the scene.
* **Tested:** in the game

### B on the game select screen goes to the title screen

* **Where:** DLL 63 `menuGameselectSlotsChosen` 0x1CB4
* **Bug:** The screen says B-CANCEL, and the way from there to the title screen (START, OPTIONS, language) is complete, but nothing ever set the byte that starts it. The title screen and all settings could not be reached.
* **Now:** B sets it.
* **Tested:** in the game

### Settings are loaded when the game starts

* **Where:** DLL 60 `menu_startup_ctor` 0x204; DLL 29 `gameplayLoadOptions` 0x7F8 and `gameplaySaveOptions` 0x90C
* **Bug:** The options menu saved the settings, but nothing ever loaded them again: the first screen called the function that returns the settings in place of the one that loads them. The settings were then what happened to lie in memory, for example music at 0, and the menu showed and saved that. An empty save chip was not noticed either.
* **Now:** The first screen loads the settings and sets subtitles, instruments, Z button, speakers, volumes and picture position. A word at the end of the saved settings tells them from an empty chip; without it the values are those with which the game starts (subtitles on, full volume).
* **Tested:** in the game

### Saving takes a third of the time, and a failed try is repeated

* **Where:** DLL 31 `savegameWrite` 0x2C0
* **Bug:** Erasing and writing are tried up to three times, but the loop never ended early: every save was written three times, and one bad try of the three made the whole save count as failed.
* **Now:** It ends after the first good try. A bad try is followed by the next.
* **Tested:** in the game

### The setting of the Z button is kept, and can be changed back

* **Where:** DLL 2 `camcontrolInit` 0x118 and 0x144, `camcontrolSetTargetButton` 0x15B4
* **Bug:** The choice (hold or press Z to keep a target) lies in the record of the camera, which every start of a map clears. The new value was also added to the old one bit by bit, so after a change to the second choice the first one did not come back.
* **Now:** Its two bits live on when the record is cleared, and the old value is cleared before a new one is set.
* **Tested:** in the game, by the value in memory

### No crash when the snow bike of CloudRunner disappears

* **Where:** DLL 1 `hudBarFree` 0x7570; called by DLL 732 `CRSnow_free` 0x187C (object 908, map 43)
* **Bug:** When the player's snow bike is removed it always takes the bar of the race away, also when the bar was never shown or is gone already. The game then writes to address 0x14 and crashes.
* **Now:** Without a bar nothing happens.
* **Tested:** in the game

### No crash when START is pressed on an empty slot of the pages ERASE and COPY

* **Where:** core `mainRunFrame` 0x80013E34, new code in `mainLinkUnused` 0x80014558
* **Bug:** The list of the menu ignores START on a grey entry, and then the general code takes it: it pauses a game that does not run. The background of the pause menu is copied to a place that is not set yet (address 0), and the console stops.
* **Now:** No pause in the menus 2 to 7 (first screen, logos, title, game select, name, options).
* **Tested:** in the game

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

### Objects that do not exist are left out

* **Where:** core `objDefLoad` 0x80022AC8, `objFinishCreate` 0x80021A84
* **Bug:** Object 822 stands in the Walled City and 904 on Warlock Mountain, but the table has no definition for them (-1). The test against the number of definitions let -1 pass, so a definition was read from a wrong place in memory: the Walled City crashed when it was loaded. An object that could not be made was also finished like any other, at address 0.
* **Now:** Such an object is not made, and `objFinishCreate` does nothing without an object.
* **Tested:** in the game

### The push blocks of the Walled City

* **Where:** core `hitLinesMove` 0x80059D88; DLL 782 `WCPushBlock_setup` 0x4C
* **Bug:** A push block has two models and loads only the one it needs, but the collision always asked for the first. For the blocks that use the second one `hitLinesMove` read from address 0 when anything moved near them: the Walled City crashed while it was loaded.
* **Now:** The block tells the collision which model it uses, and `hitLinesMove` passes over an object without a model, as `hitTrackCollect` does. (The crash was seen; the walls of a block with the second model only read.)
* **Tested:** in the game

### No endless loop when Tricky enters a map

* **Where:** DLL 25 `walkgroupsBuild` 0xA38-0xB34, 0xBB0-0xCA8
* **Bug:** Tricky's walking areas are numbered within a map, and maps that are far apart use the same numbers. With two of them loaded, such as Northern Wastes and Walled City after a fall out of the world, one replaces areas of the other. The ends of a passage are then moved, a twentieth of its length at a time, until they are in an area that is somewhere else. That never ends, and the console stops.
* **Now:** An end moves twenty steps at most, which is the whole length of the passage.
* **Tested:** in the game

### Getting on a snow bike or an animal that is out of sight

* **Where:** `getSeatPos` of DLL 711 `IMSnow` 0x1510, 712 `DIMSnowHorn1` 0x1274, 713 `DR_EarthWarrior` 0x19B8, 714 `DR_CloudRunner` 0x10E4 and 732 `CRSnow` 0x1990
* **Bug:** The place of the rider is worked out while the bike or the animal is drawn. If the player gets on while the camera has not shown it yet, the place is still 0, 0, 0: the hero is moved to the middle of the world, the vehicle is unloaded because it is far away, and the game crashes.
* **Now:** Until it has been drawn, the place of the vehicle itself is used.
* **Tested:** in the game

### The river logs no longer shoot out of the world

* **Where:** DLL 793 `BWLog_floatEnd` 0x147C and 0x1548, DLL 417 `DFlog_updateMotion` 0x14E8
* **Bug:** Water slows a log down by the square of its speed. Above a certain speed this takes away more than twice the speed, so the log turns round and is faster than before, and so on. A log that lies on the bank never stops falling as far as its speed is concerned, although the ground holds it. When the current pulls it back into the water, its height goes from -1,606 to -7 x 10^25 within three pictures and is then no number at all. The log and its rider are gone.
* **Now:** The water can stop a log, but not turn it round. Below that speed nothing changes.
* **Tested:** in the game, only `BWLog`; `DFlog` uses the same formula

### The totem poles of SwapStone Circle look for their level control

* **Where:** DLL 521 `SC_totempole_control` 0xC4
* **Bug:** A pole looks for the object that controls the level once and keeps its address. That object belongs to another part of the map, and when it leaves the memory first, the pole calls a function through what is left at the old address: the game crashes. If there is no such object at all, the pole reads from address 0.
* **Now:** The pole looks each time, and does nothing while there is none.
* **Tested:** in the game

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

### No crash when A is pressed at the moment of an arrival

* **Where:** DLL 210 `Sabre_control` 0x9E8
* **Bug:** The weapon of a new player was made at the end of his first frame, after his actions of that frame. When A started an attack in that very frame, `Sabre_stateAttack` read the weapon from address 0x44: a crash.
* **Now:** The weapon is made before the first action.
* **Tested:** in the game

### Tricky forgets a way whose points are gone

* **Where:** DLL 211 `Tricky_moveToTarget` 0x5410
* **Bug:** On a longer way Tricky keeps the address of the route point he is walking to. The points belong to a map and leave the memory with it. When the player is far away by then, Tricky goes on to whatever lies at the old address: his place becomes no number at all, faces are looked for in wrong places of the memory and it is written over.
* **Now:** Before every step the points are looked up by their number. When one is gone, he looks for a new way.
* **Tested:** in the game

### Hits count on a ship and on other things that move

* **Where:** core `hitCheckAttackSwept` 0x800297D4
* **Bug:** Between two pictures the game works out where a swung weapon was, so that a fast swing cannot pass through somebody. It takes the origin of the map off the hero's place. On a ship or another carrier that place is already counted from the carrier, not from the map (`objGetMatrix` makes the difference, this function does not), so the weapon seems to come from about 28,000 units away. The way from there leads through the ship: the swing counts as one that has hit a wall, and is lost. On the galleon most swings at the SharpClaw of the deck went that way.
* **Now:** The origin is only taken off when the hero does not stand on a carrier.
* **Tested:** in the game, on the galleon of the GameCube version, also on a real console

### Sabre no longer falls out of the world after the first boss

* **Where:** DLL 325 `Trigger_updatePlane` 0x25E0
* **Bug:** In the scene after Galdon the avalanche throws Sabre through a doorway that switches to the layer of the world above. There is no map there, so everything is unloaded and he falls to his death.
* **Now:** A doorway does nothing when the layer it leads to has no map at that place.
* **Tested:** in the game

### The first boss gives the first spellstone

* **Where:** DLL 565 `DIM_Boss_seqCallback` 0x0EB0
* **Bug:** Nothing in the game sets bit 0x123, the first spellstone. The boss here clears a bit whose number is always -1, so the call does nothing. Only a test aid in the Volcano Force Point gives the stone.
* **Now:** The boss sets bit 0x123.
* **Tested:** in the game

### The Volcano Force Point knows which visit it is

* **Where:** DLL 619 `VFP_LevelContro_setup` 0x005C
* **Bug:** The act of the temple is set to 1 on every visit, so the ways for the third and fifth stone (acts 2 and 3) are never there.
* **Now:** The act is 1, plus one for each stone already placed there (bits 0x877 and 0x878).
* **Tested:** in the game

### The game goes on after the T. rex

* **Where:** DLL 702 `KT_Rex_logicDead` 0x2DCC
* **Bug:** When the T. rex is beaten the game goes back to the title screen. The scene in which Sabre takes the third spellstone is in the ROM, but nothing starts it.
* **Now:** The boss sets bit 0x820, which starts that scene (a change to the data goes with this), and gives the stone, bit 0x83B.
* **Tested:** in the game

### The second visit to the Walled City

* **Where:** DLL 779 `WCLevelControl_setup` 0x0070
* **Bug:** Act 2 of the city, with the sun stone and the moon stone, is never set, and nothing sets the bits of the two gates to the temples (0x814 and 0x815).
* **Now:** When the third spirit is home (bit 0x317) the city is in act 2 and both gates open.
* **Tested:** in the game

### The Kamerian Dragon can be beaten

* **Where:** DLL 707 `KamerianBoss_control` 0x1BB4, 0x1BC4
* **Bug:** Each hit takes one from its strength (10 at the start), but nobody asks if it is 0. The next hit makes it 255.
* **Now:** At 0 the dragon stops its attacks and bit 0x4D7 starts the talk with Drakor, which is in the ROM.
* **Tested:** in the game

### The end of the game

* **Where:** DLL 692 `BossDrakorLevel_control` 0x0140, DLL 78 `menuCreditsUpdate` 0x0550
* **Bug:** After Drakor's last words nothing happens. The credits (menu 15) are complete, but nothing shows them, and after the last page they stay for ever.
* **Now:** Drakor's end scene leads to the credits, with Warlock Mountain behind them, and these to the first screen.
* **Tested:** in the game

### Picking up a key item does not crash the game

* **Where:** DLL 272 `CFPrisonKey_control` 0x93C
* **Bug:** The first time an item is picked up a scene shows it. The object to show stands in the item's definition, but only the alpine root, Tricky's ball and the meat have one. For all others it is 0, and object 0 is Sabre himself: the scene tries to make a second player, does not get it and the game crashes. So the keys, gears and roots of the DarkIce Mines, the gold of Cape Claw, the tyrannosaur teeth, sun and moon stone, ... could not be picked up.
* **Now:** An item without an object for the scene is picked up at once, as the game does with items seen before (bit 0x95 is always set).
* **Tested:** in the game

### The SwapStone takes the third and fourth spirit to their places

* **Where:** DLL 515 `SHswapstone_seqCallback` 0x082C, 0x0890
* **Bug:** Whoever comes with a spirit is always sent to act 2 (Krystal) or 3 (Sabre) of Warlock Mountain. There only the places of the first and second spirit are open. The shrine had already set the right act, 4 or 5; after the way through the SwapStone the third or fourth spirit can not be given back any more.
* **Now:** Spirit 4 goes to act 4, spirit 8 to act 5.
* **Tested:** in the game

<!-- /fixes -->

## White surfaces

In some emulators large parts of the landscape are plain white. The cause is the video plugin, which leaves out a step of the console's graphics chip, but the fixed
version also avoids that step now, so that the white is gone or much weaker there. With `GLideN64` the landscape is right with either ROM.
[Emulator](emulator.md#white-surfaces) explains the cause and names an emulator to use.

## Real hardware

It has **not been tried on a console**. It was tested in [ares](https://github.com/ares-emulator/ares), set up to be as strict as a console: maps 2 to 54 were each run for
10 seconds after a jump to them, without a crash. After the last change, to the light on the sword, maps 7, 13, 19, 35, 37 and 44 were run again. None of this is a complete playthrough. The fixes marked "as strict as a console" were found this way.

* **Expansion Pak:** needed, as for the original.
* **Saving:** the game uses Flash RAM of 1 Mbit. The ID of the ROM is still `NDPE`; a flash cartridge that does not know it must be set to *FlashRAM 1 Mbit* by hand.
* **If it stops:** a screen with "SP CRASHED" or "DP CRASHED" is the game's own report that the graphics chip hangs. A photo of it helps.

## Adding a fix

The format is explained at the top of `tools/dino/fixes.py`. This list is made from the comments in the fix files by `make docs`.
