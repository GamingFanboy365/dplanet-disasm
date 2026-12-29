# Dinosaur Planet for the GameCube

A port of the [fixed version](../docs/fixed_version.md) of *Dinosaur Planet* to the Nintendo GameCube:
the same bug fixes, the same complete story, and Sabre as the hero. **Work in progress.**

No part of the game is in this repository. You build the port from your own ROM.

## How it works

The game's own code is translated, not rewritten.

| Part | What happens to it |
|---|---|
| Core and the 796 DLLs (800 with the files of the disc) | `tools/recomp.py` turns every MIPS function into a C function; devkitPPC compiles them for the GameCube |
| Memory | The 8 MB of the Nintendo 64 lie at `0x80800000`-`0x81000000`. Both processors are big-endian, so data needs no conversion. The core is linked 8 MB higher than in the ROM, so every address in the game is a real address on the GameCube |
| Function pointers | The first word of each original function holds the address of the translated one (`tools/build.py` and `src/game.c` write it) |
| DLLs | Their data is still loaded and freed as on the Nintendo 64; their code is part of the program (`src/game.c`) |
| Game data | The 74 files of the ROM are files of the GameCube disc, see [the disc](#the-disc). Textures and sounds are still in Nintendo 64 formats. Only the pictures and texts that show the controller are changed, see [controls](#controls) |
| Operating system | `src/os*.c`, `src/main.c`: threads, messages, timers, controllers, reading the game data |
| Saves | `src/save.c` |
| Controls | `src/os_pad.c`, `src/camera.c`, `src/hud.c`, `src/menus.c` and `tools/controls.py` |
| Graphics | `src/gfx*.c` reads the game's display lists and draws them with the GameCube's graphics chip |
| Sound | `src/audio*.c` does the work of the Nintendo 64's signal processor |

Some things the translator has to take care of:

* **Hand-written functions** pass values in registers of their own choice (the animation and MPEG decoders). They are
  translated as a part of each function that calls them. Others count on `f0` surviving a call of `sins` or `coss`.
* **Fixes in unused functions.** Some fixes put their code into functions nobody calls and jump back into the middle of
  another one. The translator follows such jumps.
* **Addresses written as numbers.** The game's memory lies 8 MB higher than on the Nintendo 64. The linker moves all
  addresses it knows. A few are plain numbers in the code (the frame buffers, for example), and so are those in the
  fixes for DLLs. `tools/game.py` moves them, and the build stops if it finds one in the main program that it does not
  know.
* **`$ra` as a variable.** A few compiled functions use the register of the return address for something else.

## Building

You need [devkitPPC with libogc](https://devkitpro.org/wiki/Getting_Started), and the tools the rest of this repository uses.

```bash
export DEVKITPRO=/opt/devkitpro
```

```bash
make gamecube
```

There are two editions, as on the Nintendo 64:

| | Fixed version | With the newer files of the E3 2002 disc |
|---|---|---|
| Command | `make gamecube` | `make gamecube-disc DISC=disc.iso` |
| Made from | your ROM | your ROM and your image of the disc |
| Disc image | `build/gamecube/dino.gcm` | `build/gamecube_e3/dino_e3.gcm` |
| Program alone | `build/gamecube/dino.dol` | `build/gamecube_e3/dino_e3.dol` |
| Game files from | `build/fixed/dino.z64` | `build/fixed_disc/dino.z64` |
| Name in a loader | Dinosaur Planet | Dinosaur Planet (E3 2002) |
| Disc id | `DPLE01` | `DPEE01` |

What differs between the two is in [fixed version](../docs/fixed_version.md#with-the-newer-files-of-the-e3-2002-disc). Each command
also builds the ROM it needs. An image is one file with the program and the game, about 67 MB. **It contains the data of your ROM:
do not share it.**

Both can lie on the same SD card: a program accepts only the image that was made with it, and passes over the other one. **Each has
its own file for saved games** ([where](#playing-from-an-sd-card)), because the newer edition has a few more game bits. Up to 29 December 2026 both used the one of the fixed version.

In Dolphin, open the image like any other game.

### The disc

The image holds no Nintendo 64 ROM. `tools/mkiso.py` takes the 74 files out of it and stores them as normal files in the first folder of
the disc, as the *Star Fox Adventures* discs do with the later versions of the same files:

| On the disc | What it is |
|---|---|
| Main program | The game's code in translated form, and the port |
| `opening.bnr` | The banner, see below |
| `BUILD.id` | 32 bytes, the same as in the program: they show that program and disc belong together |
| `SUMS.bin` | A checksum for each 8 KiB of the 74 files, see below |
| `START.bin` | Copies of the pieces that the game needs first, see [the start](#the-start) |
| `AUDIO.tab` ... `ENVFXACT.bin` | The 74 files, with the names of [`config/files.txt`](../config/files.txt) and the contents of the ROM ([file formats](../docs/file_formats.md)). Changed for the controls: `TEX0`, `GAMETEXT` and `MODELS`, each with its `.tab` |

What stays behind is what only the cartridge needs: its header and start code, the Nintendo 64 program, the file table, remains of an older build
and 5 MB of empty space.

The original knows its files by number and adds up addresses in the cartridge. The port answers with the disc's own list of files
(`src/os_file.c`): it finds each file by name, wherever it lies and however long it is, and gives it an address of its own
for the game's calculations. So **files can be exchanged**, also for longer ones (all together up to 128 MB):

* When building, name the file behind the ROM:

  ```bash
  python3 gamecube/tools/mkiso.py my.gcm build/gamecube/dino.dol build/fixed/dino.z64 TEX1.bin=my_textures.bin
  ```

* Or with a tool for GameCube discs. The order and the places of the files do not matter, as long as each begins at a multiple of 4.
  Such a tool does not renew `SUMS.bin`. If the new file has another size, the game leaves it unchecked. If it has the same size, the game takes it for damaged and says
  so, but uses it. Without `SUMS.bin` on the disc nothing is checked.

A `.bin` and its `.tab` belong together. `DLLS.bin` cannot be exchanged alone, because its code is part of the program: the
game stops with a message when it loads a module that differs.

**Damaged copies.** Checking all files at the start would take about half a minute from an SD card. So the game checks each block when it loads it. If the checksum is wrong,
it reads the block again. If the same wrong data comes twice, the copy itself is damaged: a line at the top of the picture names the file and asks for a
new copy, and the game goes on. The program itself, which the loader reads, is not checked.

### The banner

Loaders and Dolphin show a picture of 96 x 32 pixels, `opening.bnr`. `tools/mkiso.py` makes it from **the logo in your own ROM**,
so the repository holds no picture of the game:

1. It unpacks texture 705 of `TEX0.bin`, the logo of the title screen (see [file formats](../docs/file_formats.md)).
2. It cuts off the empty and nearly empty edges and shrinks the logo to 80 x 30 pixels. Each pixel is the average of 16 points.
3. It puts the logo in the middle of a blue gradient: 8 pixels are free on the left and right, 1 at the top and bottom.
4. It stores the picture in the GameCube's format RGB5A3, in tiles of 4 x 4 pixels, and adds the name of the edition.

The console's memory card screen does not show this file but **pictures inside the saved game**. The same tool makes them: the banner again, and
an icon of 32 x 32 pixels with 256 colours. `src/save.c` puts them into the first block of the file, which holds no saved game.
A file from an older version of the port gets them with the next save.

## Controls

| GameCube | Nintendo 64 | In the game |
|---|---|---|
| Control Stick, A, B, START, R | the same | the same |
| L | Z | Lock the camera, aim |
| X | Right C | Items |
| Y | Left C | Spells |
| Z | Down C | Commands for Tricky or Kyte |
| Control Pad up | Up C | Look around |
| START, twice | L | Skips a scene that allows it, see below; Control Pad left does it at once |
| C Stick | - | Turns the camera around the hero, raises and lowers it |

**Camera.** On the Nintendo 64 the player can only put the camera behind the hero or look through the hero's eyes. The C Stick is new
(`src/camera.c`): it moves the place of the normal camera before the game's own code runs, so walls and ceilings still stop it. It does
nothing while the camera is locked or a scene is shown.

**Skipping scenes.** Rare built this in: L on the Nintendo 64 ends a scene, if the scene has a mark for it. 29 of the 866 scenes have the mark, among them the
opening of a new game. Nothing tells the player. In the port START shows "Start - Skip cutscene" at the top of the picture. The words fade after five
seconds, and START brings them back. START while they are there skips the scene, and the game goes on where it would have ended (`src/skip.c`). In a
scene without the mark START does what it always did.

**Pictures and texts.** `tools/controls.py` changes them while the disc is built, from the files of your ROM:

* The buttons in texts and menus are those of the GameCube, and texts name them ("LEFT C BUTTON" is now "Y BUTTON").
* The page CONTROL of the options shows a sketch of a GameCube controller. Its words are part of the picture, in the large letters of the
  subtitles, because the small ones of the original cannot be read on a tube TV. The page opens at once. On the Nintendo 64 there is a page
  before it with VIEW LAYOUT and the choice between tapping and holding Z. The port keeps the setting of the fixed version, where both work.
* The first screen no longer speaks of the Expansion Pak, and its picture is gone. Nothing else in the game asks for a pak.
* The logo screen shows the GameCube logo. The model of the Nintendo 64 logo is a GameCube cube. No map shows it, see
  [unused content](../docs/unused_content.md).

**Item buttons.** While R is held, the game shows what the C buttons do. In the port X, Y and Z stand in a row at the top right, each in the
middle below its picture (`src/hud.c`). A picture appears once there is something to choose. For Tricky that is after his first lesson in the
SnowHorn Wastes (game bit `0x4E4`), for Kyte game bit `0x3CB`.

**Lists.** The chosen line went from tan to gold and back, which is hard to see on brown paper. Now it is light blue with a navy edge
(`src/menus.c`).

To look at all changed pictures:

```bash
python3 gamecube/tools/controls.py build/fixed/dino.z64 build/controls
```

**Where the logos come from.** The buttons and the controller are drawn by the tool. The two logos in `art/` are from Wikimedia
Commons: the [symbol](https://commons.wikimedia.org/wiki/File:Nintendo_GameCube_symbol_logo.svg), which its uploader released under CC0, and the
[name](https://commons.wikimedia.org/wiki/File:Nintendo_GameCube_Official_Logo.svg), which counts there as too simple for copyright. Both are
still trademarks of Nintendo. This project has no connection to Nintendo.

**A trap for changed files.** The game unpacks a file in the memory it was read into: the packed data lies at the end, and the unpacked data grows
towards it. If useless bytes follow the packed data, the end is overwritten before it is read. The first cube model had 1,000 zeros behind it and
crashed every map with a warp point. `controls.py` now checks this for every file it packs.

## Playing from an SD card

**With a loader that starts disc images**, such as [Swiss](https://github.com/emukidid/swiss-gc): copy `dino.gcm` or `dino_e3.gcm` to a FAT32
card and start it. Nothing else is needed.

Such a loader redirects only the disc functions of Nintendo's own library to the card. This program uses another library, so it
opens its own image on the card by itself: first under the path the loader gives it, then in the first folder of each card and
in the folder `dinosaur_planet`.

**With a loader that starts only programs:**

1. Copy the program (`dino.dol` or `dino_e3.dol`) to the card, where your loader finds it.
2. Copy **the image that was made with it** to the first folder of the card or to the folder `dinosaur_planet`. Another file name is fine, as long as it
   ends in `.gcm` or `.iso`. The ROM (`.z64`) is of no use here. If the image does not fit, the program says why.
3. Start the program.

The adapter can be in memory card slot B, slot A or serial port 2; they are tried in this order, and then the disc drive.
Saves go to a normal memory card in slot A, or to the folder `dinosaur_planet` of the SD card if there is none. A slot with an SD
card is never treated as a memory card. Each edition has a file of 9 blocks:

| | Fixed version | With the files of the E3 2002 disc |
|---|---|---|
| Memory card | `DinosaurPlanet`, code `DPLE` | `DinosaurPlanetE3`, code `DPEE` |
| Name on the memory card screen | Dinosaur Planet | Dinosaur Planet (E3 2002) |
| SD card | `save.bin` | `save_e3.bin` |

If the image is missing, the screen says where the program looked. A tries again, the reset button leaves the program.

If the card has a bad contact or is taken out, the game waits and goes on when the card is back. If a game cannot be saved, a
line at the top of the picture says so.

## The start

The screen stays black until the first picture of the game. In Dolphin, which can imitate the speed of the disc drive, that took about eight seconds at first, because the
game picks about 270 small pieces out of 40 files, and the drive needs a tenth of a second to find each place. Now `START.bin` on the disc holds copies of these
pieces in one go, and the first picture comes after three seconds. `tools/start_blocks.py` made the list of them (`start_blocks.txt`) from a run
of each edition. The pieces for the title screen are read while the logos are shown. Each copy is used only if it matches the
checksum of the file it stands for, so files can still be exchanged.

**Why it is not instant.** Knowing where everything lies saves the searching, but the bytes still have to come through. An SD card in a memory card slot is connected
by a single data line, and the console read about 1.3 MB per second from it with the library's driver. Until the first picture that was 5.6 MB of program, read by the loader before
anything of ours runs, and then 4.5 MB of game. Three things make this shorter:

| | Before | Now |
|---|---|---|
| Program that the loader has to read | 5.6 MB | 2.8 MB: it is packed and unpacks itself in 0.3 seconds (`asm/unpack.s`, `asm/unpack.c`, `tools/pack.py`) |
| Data before the first picture | 4.5 MB | 2.8 MB: the rest of `START.bin` is read while the logos are shown |
| Clock of the card (`src/os_file.c`) | 16 MHz | 32 MHz for reading. After two read errors it goes back to 16 MHz, and saving always uses 16 MHz |

From the start of our program to the first picture it took 6.9 seconds before and 3.4 seconds now (4.2 with a card that fails at 32 MHz). This was measured in Dolphin with a simulated
card that is as slow as [the one measured on a console](../docs/gamecube_hardware.md#sd-card-in-a-memory-card-slot). The time of the loader comes on top, and was not measured.
On a real console the black screen is much shorter than before, too (seen, not timed).

After the logos comes the title screen, and START leads to the game select screen, as in the [fixed version](../docs/fixed_version.md).

**If it hangs.** Nothing is shown when all goes well. If a step takes more than 20 seconds, coloured bars appear from top to bottom, and the last one says
where it stopped. While the game file is looked for there is a text instead, after three seconds.

| Bar | Colour | What it was doing |
|---|---|---|
| 1, 2 | red, green | filling the game's memory |
| 3 | blue | starting threads and video |
| (text) | | looking for the game file |
| 4, 5 | yellow, pink | starting the graphics chip |
| 6 | light blue | reading the memory card |
| 7 | white | reading the first files of the game |
| 8 | grey | the game starts, but shows no picture |

If the screen stays black for longer than that, the program did not get as far as its own code.

**State on a real GameCube:** the disc image runs there. On 29 December 2026 it was started on a console with a tube TV and used up to the
options and the first scene. Saving works there, too. What came back from that test is in this version: no bars at the start, the title screen, larger words on the page CONTROL and a way to skip the
first scene. Later the same day a fight on the galleon showed that [swings with the staff were lost](../docs/fixed_version.md#hits-count-on-a-ship-and-on-other-things-that-move);
that was a fault of the original game and is repaired in the N64 version as well. The repaired version was played on the console: the hits count. Longer play, the speed in large maps and the sound on a console are still to be tested.

## Made for the console, not for the emulator

[Dolphin](https://dolphin-emu.org/) forgives mistakes that stop a real GameCube. Both columns for Dolphin were measured with
small test programs. What was measured on a console is in the [hardware check](../docs/gamecube_hardware.md):

| Mistake | Dolphin as usual | Dolphin in strict mode | Console |
|---|---|---|---|
| Float access at an address that is not a multiple of 4 | works | stops | stops (measured) |
| `lmw`/`stmw` at such an address | works | stops | stops (expected) |
| A device reads or writes memory that is still in the processor's cache | works | wrong data | wrong data (expected) |
| Memory that was never written | always 0 | always 0 | anything (measured) |

So the port is tested in strict mode, too: `CPUCore=0` (the interpreter) and `AccurateCPUCache=True` in the section `Core` of
Dolphin's settings. For the third line there is a test disc that fills the memory with random numbers before the program starts:

```bash
python3 gamecube/tools/mkiso.py --garbage test.gcm build/gamecube/dino.dol build/fixed/dino.z64
```

What no emulator shows is the real speed of the processor's memory and of an SD adapter.

## The picture

The game's display lists were drawn with the port and with the emulator [ares](https://ares-emu.net/), which imitates the
Nintendo 64's graphics chip, and compared: title, menus, SwapStone Hollow, Diamond Bay, interiors, fog, water, the pause
menu. Known differences and open points:

* Thin edges of leaves and fences differ by a pixel, because the two chips smooth edges in different ways.
* Not tried yet: two of the screen effects (12 and 14), PAL and progressive scan.
* The game reads the depth of the picture to see if the sun or a lamp is hidden. In Dolphin this needs the setting
  `EFBAccessEnable=True` in the section `Hacks` of the graphics settings.
* The pause menu shows the darkened picture of the game behind it. The port reads that picture from memory, where a console always puts it. Dolphin leaves it on the
  graphics card unless `XFBToTextureEnable=False` stands in the section `Hacks` of its graphics settings ("Store XFB Copies to Texture Only" in the menu), and
  then the background is purple.
* If the graphics chip hangs, the port waits one second, reports it and starts the chip again. This was tested by
  stopping the chip on purpose.

## The sound

The Nintendo 64's signal processor turns lists of simple commands into sound: `src/audio.c` does that work on the GameCube's main
processor. `src/audio_out.c` converts the result from the game's 22,018 Hz to the console's rate, and `src/audio_dma.c` reads the samples.

It was compared with recordings from the emulator [ares](https://ares-emu.net/), which runs the original's own program for that chip:

| What | Result |
|---|---|
| Commands | An exact version of `audio.c` gave the same bytes in four recordings (about 2,450 lists). The faster version in use gives the same on samples of them; in 60,000 random commands it differs in 58, only where numbers overflow |
| Speech, two lines | The same in all blocks that were logged (159 and 123) |
| Title screen, 30 seconds | Loudness within 1 %, each range of pitch within about 0.3 dB |
| Pitch of the output | A tone of 1,000 Hz comes out at 1,000.06 Hz |
| Gaps | None in the game runs, including the loading of the first map |

A list usually takes 1 to 3.5 ms in Dolphin, 30 times a second. A console will need longer, because Dolphin does not count the time
for memory.

Open points: **left and right may be swapped on a console**, because the library's example and Dolphin contradict each other and the
port follows Dolphin. No map after the first one has been listened to.

## Playing all maps

A test build starts the game in each of the 53 maps (2 to 54), once as Sabre and once as Krystal, and presses buttons and moves
the stick at random for about 40 seconds in Dolphin. A log shows crashes, a hanging graphics chip, gaps in the sound and objects in impossible places. Each
edition was played this way, and once more from other places in the larger maps.

These runs found eight crashes and other serious faults **of the original game**. They are repaired in the fixed version for both
consoles; [its list](../docs/fixed_version.md) has the details:

| Where | What happened |
|---|---|
| Snow bikes and animals to ride | Getting on while the vehicle was out of sight moved the hero to the middle of the world |
| The name screen, after playing for a while | A picture that found no room in memory was used anyway |
| River logs | Falling into the water too fast threw the log and its rider out of the world |
| Tricky, with two maps loaded | Some of his walking areas have the same numbers in both, and the game then looked for the ends of a passage for ever |
| Tricky, when the player is suddenly far away | He went on to a point of his way that was no longer in memory, and his place became no number at all |
| SwapStone Circle | The totem poles went on calling an object that had left the memory |
| Dragon Rock, ground floor | The shadows of many creatures ran over the drawing commands behind them |
| Dragon Rock, ground floor | The sounds of many creatures ran over the program of the health display |

After the new [controls](#controls) both editions were played this way again: 212 runs of about 30 seconds without a crash. One object was in an impossible place, and
that is so in the original's own data ([an effect in the middle of nowhere](../docs/unused_content.md#an-effect-in-the-middle-of-nowhere)).

The port had one serious mistake of its own: its store of game data began right behind the program, where the library already kept
its own data, such as the timer of the disc drive. Both wrote over each other, and now and then a piece of landscape was read wrong
and crashed the game later. The store now begins behind the library's data
(see the [hardware check](../docs/gamecube_hardware.md#processor-and-memory)).

The other mistakes of the port were in the picture: the brightness of ground and clouds that reach out of the screen, the edges of
leaves, and small pictures on distant screens, which were hidden.

A player that presses buttons at random does not solve puzzles. The story has **not** been played from start to end on the port.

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
