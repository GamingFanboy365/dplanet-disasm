# GameCube hardware check

What a real GameCube does differently from an emulator, for anybody who writes or ports a program for it. It was collected
while [Dinosaur Planet was ported](../gamecube/README.md). Each line says where it comes from:

* **console**: measured by a test program on a real NTSC GameCube, started with an Action Replay disc from an SD card in slot B
* **library**: read in the source of [libogc](https://github.com/devkitPro/libogc), the library of devkitPro
* **Dolphin**: measured in the emulator [Dolphin](https://dolphin-emu.org/)
* **loader**: read in the source of [Swiss](https://github.com/emukidid/swiss-gc)
* **simulated**: seen with a simulated SD card below the real driver of the library

One console with one card and one adapter was measured. Others can differ.

## Checklist

1. **Never write single bytes to uncached memory** (addresses from `0xC0000000` on). Write whole aligned words, or write to
   cached memory and flush it.
2. **Never load or store a float at an address that is not a multiple of 4.** Integers may lie anywhere.
3. **Fill your memory yourself.** Nothing is 0 at the start except the variables the start code clears.
4. **Do not use the memory right behind your program** (`__bss_end`) as if it were free. libogc takes memory there before `main`
   starts. Ask `SYS_GetArena1Lo()` at the start of `main`.
5. **Flush before a device reads memory, invalidate before a device writes it**, and give such buffers whole cache lines
   (32 bytes, aligned).
6. **Wait for the memory card slots.** For the first 300 ms the library answers "nothing there" although a card is in.
7. **Expect a card that is in the middle of something.** The loader before you, or an error, can leave it so.
8. **Expect every read to fail once**, and start the card again. Test this on purpose.
9. **Read SD cards with the processor, not with DMA.**
10. **Support both kinds of SD addressing**: old cards up to 2 GB count bytes, newer ones count sectors of 512 bytes.
11. **Do not count on 32000 or 48000 Hz.** Let the fill level of your sound buffer correct the speed.
12. **Expect a foreign disc in the drive**, such as the one of the loader.
13. **Do not count on the disc functions when a loader starts your image from a card.** Open the image on the card yourself.
14. **Say on the screen what is wrong**, slot by slot. A console has no log, and a photo of the TV may be all you get.

## Processor and memory

| What | Result | From |
|---|---|---|
| Uncached byte write of `AA` into the word `11223344` | the word becomes `FFAAFFFF` and not `11AA3344`: the neighbours are destroyed | console |
| 16-bit write to uncached memory | not measured; avoid it, too | |
| Integer at an odd address | works | console |
| `lfs` (float) 1 byte off | stops with an alignment exception | console |
| `lfd` (double) at a multiple of 4 that is not one of 8 | works | console |
| `lfd` 1 byte off | stops with an alignment exception | console |
| The same accesses in Dolphin with its normal settings | all work, so the mistake stays hidden | Dolphin |
| Reading an address without memory (`0x40000000`) | exception | console |
| Memory at the start | not empty | console |
| Memory at the start in Dolphin | always 0 | Dolphin |
| Data in the cache while a device reads or writes the memory | real: without flush or invalidate the data is wrong. Dolphin shows it only with `AccurateCPUCache` | console, Dolphin |
| Memory between `__bss_end` and `SYS_GetArena1Lo()` | in use: the library keeps its timers and other data there. Writing there broke data now and then, long before anything crashed | Dolphin |
| "Not a number" converted to an integer | `80000000` | console |

| Speed | Measured on the console |
|---|---|
| Processor, bus, timer | 486 MHz, 162 MHz, 40.5 MHz |
| A load from first cache, second cache, memory | 4.1, 23.6, 100.2 ns |
| Copying, reading memory | 141, 313 MB/s |
| Sound memory (ARAM, 16 MB), writing and reading | 64, 67 MB/s; 2 KB take 32 us |
| Filling pixels | 625 million per second |

## Picture and sound

| What | Result | From |
|---|---|---|
| Picture rate, NTSC | 60.0 per second | console |
| Copy from the graphics chip to memory | right colours | console |
| Sound rates | 32028 and 48042 Hz | console |

### Colours are blended differently

The two consoles do not draw the same triangle in the same way. (seen by comparing the pictures of an N64 emulator and Dolphin)

* The Nintendo 64 runs the colours in a straight line over the picture, from corner to corner, without regard to the depth.
  The GameCube takes the depth into account.
* So on the Nintendo 64 it matters *where* a triangle that reaches out of the picture is cut off: every new corner changes
  the colours of what is left. Its signal processor cuts at the near plane and at a multiple of the picture's size
  (the game sets 3), and the drawing chip leaves out the rest.
* If the GameCube does the cutting, large ground and sky triangles come out too dark or too bright. The port therefore cuts triangles
  of more than one colour itself, at the same places, and gives the graphics chip only what is in the picture.
* Even the order counts. The colours agree when the edges are walked from the last corner to the first, the planes are
  taken in the order near, left, right, bottom, top, and the rest is divided into triangles around the *last* corner.

## SD card in a memory card slot

The card reports 1882 MB and byte addressing.

| What | Result | From |
|---|---|---|
| The library's driver | 1259 KB/s | console |
| Own driver, processor moves the data, 16 MHz | 1341 KB/s; 512 bytes in 1.7 ms, 4 KB in 4.3 ms, 32 KB in 25 ms | console |
| The same at 32 MHz | 2183 KB/s; 1.6 ms, 3.1 ms, 16 ms | console |
| Own driver with DMA, 16 and 32 MHz | read errors | console |
| Id of the slot with an SD card | `FFFFFFFF` | console |

### "No SD card" although there is one

The first test of this port on the console ended with this message. The cause, from the source of the library:

* `EXI_GetID` returns 0 and leaves the id alone during the first 300 ms after a slot was looked at for the first time.
* `sdgecko_initIO` ignores this result, compares the id it never got with `FFFFFFFF`, and reports "no card".

So a program that asks early and only once finds nothing. The cure is to call `EXI_ProbeEx` until it does not return 0,
for at most a second, and only then `startup()`. The corrected version still has to be confirmed on the console.

### After an error

* `startup()` alone does nothing, because the driver believes that the card is ready. Call `shutdown()` first. (library)
* A card that was interrupted while it sent data goes on sending. It hears only the command to stop (CMD12). Without it,
  starting it again failed, and the program crashed some seconds later. We did not find the exact cause of the crash; with
  the command it did not come back. (simulated)
* `EXI_GetID` remembers its first answer until `EXI_ProbeReset`. If the card was still sending, this answer is garbage. (library)
* A file that had one read error stays unreadable, even with the card back in its slot. Open it again. (simulated)

### Waiting for a thread that reads

If one thread asks and another one reads, the reader can be finished *before* the first one goes to sleep, and the wake-up is
lost. The game then hangs with a black screen. Keep a "done" mark in the request, and check it in a loop around the waiting.
(simulated; with a disc it never happened, because the drive is slower)

## Disc images (.gcm) started from an SD card

* Swiss reads the main program of the image itself and copies it to memory; the image's own start loader does not run. (loader)
* It then searches the program for the disc functions of Nintendo's library and redirects them to the card. A program made with
  libogc has others, so its disc commands go to the real drive, where the loader's disc lies. (loader; that our program is not
  redirected is a conclusion, not a measurement)
* It passes the path of the image to the program as its first argument, for example `cardb:/games/dino.gcm`, if the program has
  the usual place for arguments. The image can be opened there with the SD functions. (loader)
* The image does not need the full size of a disc. Only known dumps of commercial games are checked for it. (loader)
* What the image needs: the magic number `C2339F3D` at 0x1C, the places of the program and of the file list at 0x420, and for the
  loader's menu `opening.bnr`. `gamecube/tools/mkiso.py` writes all of it; the layout was compared with a commercial disc.
* `opening.bnr` has 0x1960 bytes: `BNR1`, zeros up to 0x20, a picture of 96 x 32 pixels (RGB5A3, tiles of 4 x 4), and from 0x1820
  five texts of 0x20, 0x20, 0x40, 0x40 and 0x80 bytes: short name, short maker, name, maker, description. (loader)
* Give each edition of a program its own disc id and name, and let the program check that the data beside it is its own. Otherwise
  two images on one card get mixed up.

## How to test without a console

* **Strict Dolphin:** `CPUCore=0` (interpreter) and `AccurateCPUCache=True` in the section `Core` show alignment and cache mistakes.
* **Random memory:** `gamecube/tools/mkiso.py --garbage` makes a disc that fills the memory with random numbers first.
* **Simulated card:** Dolphin has no SD adapter in a memory card slot. The linker option `--wrap` can put a simulated one below the
  library's driver. Let it do these: answer late, use byte addressing, be busy at the start, give a wrong checksum every 300
  blocks, and disappear for some seconds, both while the file is opened and in the game.

Not covered by any of this: the real speed of the game on a console, other adapters, PAL, progressive scan, and pulling the
card while a game is saved.
