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

## 3. Bugfix patch for the Nintendo 64 (later)

The ROM is an unfinished prototype, with bugs. This stage makes a fixed version
of it, published as a patch in the BPS format.

* **A list of bugs first.** They are collected while the code is being read. Each
  entry says where the bug is, what goes wrong and how to see it, and is tried in
  the [emulator](emulator.md) before and after the fix.
* **Fixes.** Crashes, wrong results, dead ends and broken scripts.
* **Memory.** The game can run out of it even with the Expansion Pak. Example: Diamond Bay
  (map 35), started as from the level select, crashes while loading. Of the 4,006,080 bytes of
  the main heap 6,208 were free, in pieces of up to 2,992, when the sword asked for 15,000; `sword_setup`
  does not check the answer and writes to address 1. The fixed version has to need less memory
  and to survive a failed request.
* **Sabre is back.** In this build the second hero looks like Fox McCloud: `Sabre` and
  `AnimSabre` use models 7 and 8. The complete Sabre models, 9 and 10, are still in the ROM, with the
  same joints. A test with only the model numbers changed runs in SwapStone Hollow. Still
  to do: model 9 lacks 61 animations that model 7 has and 10 has almost none, so they need the full
  list; the texts that name Fox need Sabre's name.
* Other cut content is not completed or brought back in this patch. One candidate for later: the
  [finished cave of Diamond Bay](kiosk_leftovers.md#mod49bin-diamond-bay-in-nintendo-64-format) on the demo disc has the ROM's vertex format.
* **It must start anywhere.** The original wipes its memory without a certain
  cartridge ([why](emulator.md#the-byte-identical-rom-does-not-boot)); the fixed version does not.
* **Fixes are source code** in this repository, built with an option of its own. The
  normal build keeps matching the original ROM byte for byte.
* **Why BPS:** the file holds checksums of the ROM it expects and of the result
  ([format](https://gist.github.com/anonymous/bd56fc12003b3fde03f122d681828040)), so it cannot be
  applied to a wrong ROM unnoticed. Only the patch is published, never a ROM.

## 4. Nintendo GameCube port (later)

A version of *Dinosaur Planet* that runs on a GameCube, **made from the fixed
version** of stage 3, so that both have the same fixes and Sabre as the hero. Nothing has been started,
and it waits until the stages before it are complete.

**Why it is plausible**

* The GameCube has [24 MB of main memory](https://en.wikipedia.org/wiki/GameCube_technical_specifications);
  the core and its data were made for a Nintendo 64 with far less.
* Rare moved this engine to the GameCube itself for *Star Fox Adventures*. Some
  data files, such as `LACTIONS.bin` and `SKYANIM.bin`, are byte-identical in
  the N64 ROM and on the GameCube kiosk disc, so not all data needs converting.

**What it needs first**

* **Portable code.** A disassembly is MIPS assembly, and the GameCube has a
  PowerPC processor. The code has to become C, either by decompiling it by hand
  or by static recompilation, as [N64Recomp](https://github.com/N64Recomp/N64Recomp)
  does. Which one is an open question.
* **DLLs.** The 796 overlays must be loaded or linked another way.
* **Graphics.** RSP microcode and RDP commands have to be replaced by drawing
  code for the GameCube's graphics chip.
* **Sound, controller, saves.** These drivers talk to N64 hardware.
* **Streaming.** The 64 MB of game data does not fit in memory and has to be read
  as needed.

**Rules**

* Every fix goes into the Nintendo 64 patch and the port alike. Fixes that only the port needs stay there.
* It becomes a repository of its own; this one stays a byte-matching
  disassembly.
* No game data is distributed. Users supply their own ROM.
* *Star Fox Adventures* code and files are for comparison only and do not go
  into the port.
