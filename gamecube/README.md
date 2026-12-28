# Dinosaur Planet for the GameCube

A port of the [fixed version](../docs/fixed_version.md) of *Dinosaur Planet* to the Nintendo GameCube:
the same bug fixes, the same complete story, and Sabre as the hero. **Work in progress.**

No part of the game is in this repository. You build the port from your own ROM.

## How it works

The game's own code is translated, not rewritten.

| Part | What happens to it |
|---|---|
| Core and the 796 DLLs | `tools/recomp.py` turns every MIPS function into a C function; devkitPPC compiles them for the GameCube |
| Memory | The 8 MB of the Nintendo 64 lie at `0x80800000`-`0x81000000`. Both processors are big-endian, so data needs no conversion. The core is linked 8 MB higher than in the ROM, so every address in the game is a real address on the GameCube |
| Function pointers | The first word of each original function holds the address of the translated one (`tools/build.py` writes it) |
| DLLs | Their data is still loaded and freed as on the Nintendo 64; their code is part of the program (`src/game.c`) |
| Operating system | `src/os*.c`, `src/main.c`: threads, messages, timers, controllers, reading the game data from disc |
| Saves | `src/save.c` |
| Graphics | `src/gfx*.c` reads the game's display lists and draws them with the GameCube's graphics chip |
| Sound | `src/audio*.c` does the work of the Nintendo 64's signal processor |

Some things the translator has to take care of:

* **Hand-written functions** pass values in registers of their own choice (the animation and MPEG decoders). They are
  translated as a part of each function that calls them. Others count on `f0` surviving a call of `sins` or `coss`.
* **Fixes in unused functions.** Some fixes put their code into functions nobody calls and jump back into the middle of
  another one. The translator follows such jumps.
* **`$ra` as a variable.** A few compiled functions use the register of the return address for something else.

## Building

You need [devkitPPC with libogc](https://devkitpro.org/wiki/Getting_Started), and the tools the rest of this repository uses.

```bash
export DEVKITPRO=/opt/devkitpro
```

```bash
make gamecube
```

This makes the fixed ROM and then `build/gamecube/dino.iso`. For the version with the newer files of the E3 2002 disc,
build `make fixed-disc DISC=disc.iso` first, and then:

```bash
python3 gamecube/tools/build.py --rom build/fixed_disc/dino.z64
```

The disc image contains your ROM's data. Do not share it.

## Checking the translation

`tools/difftest.py` runs the original code and the translated code on the same copy of the Nintendo 64's memory, one as a
MIPS program and one as a PowerPC program, in the emulator library [Unicorn](https://www.unicorn-engine.org/). After each
frame of the game the two memories have to be the same.

Result so far: **the same, byte for byte, in all 53 maps that were tried** (maps 2 to 54, three
to twenty frames each, some as Krystal and some as Sabre). This covers game logic, collision, animation and the display lists.
In a few maps one to eight words per frame differ because the original stores variables it never set, which hold whatever
was on the stack before.

The music player and the speech decoder were compared the same way for 60 sound frames, once with music alone and twice
with a line of speech. All that differs is unused bytes of the player's events, again leftovers from the stack.

Not covered: the replaced parts, which are the operating system, the drawing and the work of the signal processor.
