# Running the ROM in an emulator

```bash
sudo apt install mupen64plus-ui-console mupen64plus-video-rice mupen64plus-audio-sdl mupen64plus-input-sdl mupen64plus-rsp-hle xvfb xauth
```

```bash
make run
```

```bash
make test-boot
```

`make run` plays the rebuilt game in a window. `make test-boot` starts it
without a screen, saves screenshots in `build/emulator/` and fails if the game
crashes, hangs or stays blank. Both use `tools/emulator.py`
(`--help` lists its options).

## The byte-identical ROM does not boot

`build/dino.z64` and the original dump show a black screen in an emulator.
This is not a fault of the build.

`mainCheckDevCart` in the core reads four bytes at `0xBC000000`, on the cartridge
bus but outside the game's ROM. If they are not `LSFS` or `MPFS`, it clears the
first 4 MB of RAM, itself included. Two DLLs contain the same check: 3
(`animseq`) and 210 (`Sabre`). It is probably there so that the game only runs
on development cartridges.

`tools/emulator.py` therefore runs a copy, `build/emulator/dino.z64`, in which
the three places load the constant `LSFS` instead:

| ROM offset | Where | Original | Copy |
|---|---|---|---|
| `0x10` | header checksum | `D0F6A741 7D57761E` | `906C3F77 CE495EA1` |
| `0x151B0` | core | `85C20000` | `34024C53` |
| `0x151B8` | core | `87190002` | `34194653` |
| `0x151E0`–`0x151FB` | core, the loop that clears RAM | 7 instructions | zero |
| `0x3842840` | DLL 3 + `0x6504` | `85E20000` | `34024C53` |
| `0x3842848` | DLL 3 + `0x650C` | `87280002` | `34084653` |
| `0x3923C40` | DLL 210 + `0xA7D4` | `85420000` | `34024C53` |
| `0x3923C48` | DLL 210 + `0xA7DC` | `858D0002` | `340D4653` |

The repository's own ROM is never changed. The copy can also be opened in other
emulators. Its MD5 is `c4c1b52f9c4469c6c747942891de3cfd`, the one that
mupen64plus has in its database as "Dinosaur Planet (Dec 2000 Beta)".

## Installing mupen64plus

| System | How |
|---|---|
| Debian, Ubuntu | the `apt` line above; tested with 2.5.9 on Ubuntu 24.04 |
| macOS | `brew install mupen64plus` ([formula](https://formulae.brew.sh/formula/mupen64plus)) |
| Windows, other Linux | the bundle on the [release page](https://github.com/mupen64plus/mupen64plus-core/releases/latest); set `MUPEN64PLUS_HOME` to the unpacked folder |

Only the Ubuntu packages have been tested with `tools/emulator.py`. On Windows
and macOS, `--test` opens a window, because `xvfb` is for Linux.

[ares](https://github.com/ares-emulator/ares/releases) is another emulator for
all three systems. It has not been tested here; open `build/emulator/dino.z64`.

## Settings that matter

| Setting | Value | Why |
|---|---|---|
| Memory | 8 MB (Expansion Pak) | without it the game stops at "N64 EXPANSION PAK NOT INSTALLED". mupen64plus: `DisableExtraMem = False`, the default |
| Save type | Flash RAM | mupen64plus finds it by the MD5 of the ROM. A changed ROM is "unknown" and gets none, so the tool adds an entry for its copy |
| Boot chip | CIC-6102 / 7101 | the header checksum must fit after any change to ROM `0x1000`–`0x100FFF`; the tool corrects it |
| Video plugin | `GLideN64` | the tool takes it if it is installed, else `rice`, which [draws some surfaces wrong](#white-surfaces) |

## Headless test

```bash
python3 tools/emulator.py --test --seconds 60 --every 5
```

Input is a list of `TIME BUTTON [SECONDS]`. This starts a new game:

```bash
python3 tools/emulator.py --test --seconds 90 --input "28 a; 36.5 a; 38 down 0.1; 39 down 0.1; 40 down 0.1; 41.5 right 0.1; 42.5 right 0.1; 43.2 right 0.1; 45 a; 50 a"
```

* Times count the pictures that the game draws, 30 for a second. Runs repeat
  exactly and are several times faster than real time.
* Buttons: `a b start z l r`, stick `up down left right`, D-pad `dup ddown
  dleft dright`, C buttons `cup cdown cleft cright`.
* `--patch OFFSET=HEX` changes the copy of the ROM, `--poke TIME:ADDRESS=HEX`
  writes to RAM, `--watch ADDRESS` prints a word with every screenshot.
* When the game crashes, its own crash screen is saved as `boot_crash.png`. The
  DLL numbers on it are those of `config/dlls.txt`. `boot_crash.ram` is the whole
  memory at that moment (8 MB, big-endian).

Example: show the options menu. The game changes menus when `0x800A7D80` holds
a menu number plus one:

```bash
python3 tools/emulator.py --test --seconds 40 --poke 28:800A7D80=00000008
```

| Menu | DLL | | Menu | DLL |
|---:|---|---|---:|---|
| 2 | 60 first screen | | 9 | 67 game over |
| 3 | 61 logos | | 10 | 71 "TO WARLOCK": crashes |
| 4 | 62 start page | | 11 | 68: crashes |
| 5 | 63 game select | | 13 | 70 level select: crashes |
| 6 | 64 enter name | | 14 | 77 |
| 7 | 65 options | | 15 | 78 credits |
| 8 | 66 pause | | 16 | 79 warp |

The three that crash call a DLL that no longer exists
(`dllMissingImport_321`).

## What you should see

| Time | Screen |
|---:|---|
| 1 s | "EXPANSION PAK - DETECTED", Dolby, Miles and MPEG notices |
| 6 s | Nintendo 64 logo |
| 14 s | Rareware logo |
| 24 s | GAME SELECT; in the [fixed version](fixed_version.md) the title screen, and START leads on |

## White surfaces

Large white areas in the landscape are a fault of simple video plugins, not of the game. `rice` shows them, and `arachnoid` too. `rice` is the plugin in the
packages of Ubuntu. The same ROM at the same place is right with `GLideN64` and with `softrdp`, which copies the graphics chip of the console.

**What to use:** an emulator with `GLideN64` or `ParaLLEl-RDP`, for example [RMG](https://github.com/Rosalie241/RMG)
([its plugins](https://emulation.gametechwiki.com/index.php/RMG)). Open `build/emulator/dino.z64` or the [fixed version](fixed_version.md) in it.

**Why it happens:** ground that mixes two textures, such as rock that goes over into grass, is drawn three times by `trackDrawList`: the first texture, the
second one, and the mist. The mist layer is plain white. Only the last stage of the graphics chip (the blender) puts the colour of the fog in the place of the white, and
the share of fog in the place of its strength. `rice` does not do either.

The fixed version gives the mist layer its colour from the start. With `softrdp` and `GLideN64` the picture stays the same. In `rice` the hard white is gone, but a
veil in the colour of the fog remains: `rice` takes the distance itself for the share of fog
([source](https://github.com/mupen64plus/mupen64plus-video-rice/blob/master/src/RenderBase.cpp), `ReplaceAlphaWithFogFactor`), and a ROM cannot change that. Where the fog is white the veil is
white too.

## Known problems

Seen with mupen64plus 2.5.9 and software OpenGL (llvmpipe):

| Problem | |
|---|---|
| `glide64mk2`, the default video plugin of mupen64plus | black picture. It may work on a real graphics card |
| `z64` video plugin | garbage |
| `arachnoid` video plugin | works, but the player disappears in some maps and coloured boxes cover the corner |
| `rice` video plugin | parts of the landscape are plain white: see [below](#white-surfaces) |
| `softrdp` video with the `parallel` RSP plugin, as included in RMG | draws like the console's chip; right in Diamond Bay and SwapStone Hollow, but slower than real time on a small machine |
| Jumping from a menu to a map by hand | the menus run in 640 x 480, where picture and depth buffer share memory, so characters get holes. The game calls `viInit(1)` and `trackSetDepthBuffer(1)` before it starts a map; do the same |
| No sound device | `make run` took about half a minute to show the first screen; the headless test plays no sound and is not affected |
