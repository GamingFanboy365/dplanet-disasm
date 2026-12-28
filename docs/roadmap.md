# Roadmap

Work goes in this order. A stage starts when the one before it is finished.

## 1. Disassembly (now)

* Name every function and variable. The code itself is fully split and rebuilds
  the original ROM; the progress table in the [README](../README.md) shows how
  much has a real name.
* Identify the remaining DLLs.
* Describe all 74 files of the ROM in [file formats](file_formats.md).

## 2. Documentation (now, alongside)

* Engine, objects, maps and scripts in `docs/`.
* Articles on the game in `wiki/`.
* Unused content and what later versions kept.

## 3. Nintendo GameCube port (later)

A version of *Dinosaur Planet* that runs on a GameCube. Nothing has been
started, and it waits until stages 1 and 2 are complete.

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

* It becomes a repository of its own; this one stays a byte-matching
  disassembly.
* No game data is distributed. Users supply their own ROM.
* *Star Fox Adventures* code and files are for comparison only and do not go
  into the port.
