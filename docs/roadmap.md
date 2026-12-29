# Roadmap

Work goes in this order. A stage starts when the one before it is finished.

## 1. Disassembly (now)

* Done: the code is fully split and rebuilds the original ROM, all functions have
  a name, all DLLs are identified and all 74 files are described in
  [file formats](file_formats.md). The table in the [README](../README.md) counts this.
* Left: names of variables and structures, fields marked "unknown", and names that later
  reading shows to be wrong. Names of functions say what the code does; only a few are Rare's own.

## 2. Documentation (now, alongside)

* Engine, objects, maps and scripts in `docs/`.
* Articles on the game in `wiki/`.
* Unused content and what later versions kept.

## 3. Fixed version for the Nintendo 64 (started)

The ROM is an unfinished prototype, with bugs. This stage makes a [fixed version](fixed_version.md)
of it, published as one patch in the BPS format: bugs repaired, Sabre as the hero, and playable from start to end.

* **A list of bugs first.** They are collected while the code is being read. Each
  entry says where the bug is, what goes wrong and how to see it, and is tried in
  the [emulator](emulator.md) before and after the fix.
* **Fixes.** Crashes, wrong results, dead ends and broken scripts.
* **Memory.** A request for memory could fail while another heap had room. Now every heap is tried. Left to do: requests that
  fail are often not checked. No map tested so far runs out of memory. In Diamond Bay (map 35), one of the fullest, the unchanged game kept
  at least 817 KB of the main heap free, in three runs of 30 to 70 seconds with both heroes. An earlier version of this page said that this map crashes. That was
  **wrong**: the test had jumped there from the game select screen without freeing its 614 KB of pictures. Diamond Bay does have a crash, but
  for another reason: a list of collision faces is too short when a saved game with Tricky is loaded there. It was seen in an emulator that is as strict as a console
  and is [fixed](fixed_version.md#too-many-collision-faces-at-one-place). The cause,
  a missing call in `Tricky_setup`, is [fixed](fixed_version.md#tricky-starts-where-he-stands) as well. Left to do: the setup of seven other objects has the same gap (DLLs 280
  `SidekickBall`, 358, 369, 381, 505, 615 and 793). The longer list protects them, and no crash with them has been seen.
* **Sabre is back.** Done: model, texts and voices. Where a character never says "Sabre" in any recording, the name is [left out](fixed_version.md#sabre-is-back).
* **From start to end.** Done as far as known: the [ten places where the story breaks](story.md) are closed, with Rare's own scenes and levels where the ROM has them. Left to
  do: a real playthrough, because each step was only tried by itself.
* One candidate for later: the
  [finished cave of Diamond Bay](kiosk_leftovers.md#mod49bin-diamond-bay-in-nintendo-64-format) on the demo disc has the ROM's vertex format.
* **With the newer files of the demo disc.** Done as a [second version](fixed_version.md#with-the-newer-files-of-the-e3-2002-disc): all fixes, Sabre, and
  the newer sounds, speech, texts and code modules that Rare left on the *Star Fox Adventures* demo of E3 2002. Users build it from their own ROM and disc. Its
  patch holds Rare's newer code and sounds, so it is not in this repository.
* One more candidate from the disc: the ROM never starts the last scene at the three shrine pillars of Golden Plains, and the disc's newer level control does
  (bit 0x7D0). It could be a fix for the first version too.
* **Real hardware.** The patch has to avoid what only works in emulators. It cannot be tried on a console here, so it is checked by reading and
  in an emulator that runs the original microcode.
* **It must start anywhere.** The original wipes its memory without a certain
  cartridge ([why](emulator.md#the-byte-identical-rom-does-not-boot)); the fixed version does not.
* **Fixes are source code** in `fixes/`, built with `make fixed`. The
  normal build keeps matching the original ROM byte for byte.
* **Why BPS:** the file holds checksums of the ROM it expects and of the result
  ([format](https://gist.github.com/anonymous/bd56fc12003b3fde03f122d681828040)), so it cannot be
  applied to a wrong ROM unnoticed. Only the patch is published, never a ROM.

## 4. Nintendo GameCube port (in progress)

A version of *Dinosaur Planet* that runs on a GameCube, **made from the fixed
version** of stage 3, so that both have the same fixes and Sabre as the hero.
It is in [`gamecube/`](../gamecube/README.md).

**Why it is possible**

* The GameCube has [24 MB of main memory](https://en.wikipedia.org/wiki/GameCube_technical_specifications);
  the game was made for 8 MB. The complete 8 MB of the Nintendo 64 fit in, next to the port's own program.
* Both processors are big-endian, so the game's data can stay as it is.
* Rare moved this engine to the GameCube itself for *Star Fox Adventures*.

**Where it stands**

* [x] The code: all of the game is translated from MIPS to C by a tool, and compiled for the PowerPC.
  A test runs both versions side by side: the memory is the same after each frame in all 53 maps that were tried.
* [x] It runs in the emulator Dolphin from the logos over the menus into the opening scene, with controller, pause menu and saving.
* [x] Two editions: the fixed version, and the same with the newer files of the E3 2002 disc.
* [x] The game's 74 files are files of the GameCube disc; there is no Nintendo 64 ROM inside any more. Single files can be exchanged.
* [x] Checksums find a damaged copy while the game loads, and the saved game has pictures for the memory card screen.
* [x] Each edition is one file, a `.gcm` image, and reads the game from there, on an SD card (tested with a simulated card) or from a disc.
* [x] Sound: music, effects and speech, compared with the Nintendo 64. Later maps have not been listened to.
* [x] Controls of the GameCube: its buttons in pictures and texts, items on X, Y and Z, and [the camera on the C Stick](../gamecube/README.md#controls).
* [x] All 53 maps, played in the emulator as Sabre and as Krystal by a program that presses buttons at random.
  Eight crashes and other serious faults of the original game were found this way and repaired for both consoles.
* [ ] Files in formats of the GameCube. Now the port converts textures while it runs; doing this when the disc is built would save time and memory.
* [ ] Playing in the emulator, from the title to the credits.
* [x] The start as a player expects it: black, logos, title screen with the logo of the game, game select; START skips the opening scene.
* [ ] A real GameCube. The game runs there and was tried up to the options and the first scene. Longer play is still to be tested.
  What was measured: [hardware check](gamecube_hardware.md). The port was compared with the checklist of a second project, which had
  run on a console. That changed how the depth buffer is cleared, the start code, the limits for waiting and the texture memory.

**Rules**

* Every fix goes into the Nintendo 64 patch and the port alike. Fixes that only the port needs stay there.
* The disassembly itself stays byte-matching. Everything of the port is in `gamecube/`.
* No game data is distributed. Users supply their own ROM.
* The edition with the newer files of the demo disc needs the user's own disc, as on the Nintendo 64. No code or files of
  *Star Fox Adventures* go into the repository.
