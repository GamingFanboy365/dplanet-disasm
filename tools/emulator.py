#!/usr/bin/env python3
"""Run the rebuilt ROM in an N64 emulator.  See docs/emulator.md.

    tools/emulator.py                       play it in a window
    tools/emulator.py --test                boot without a screen, save screenshots, check them
    tools/emulator.py --test --seconds 60 --input "28 a; 36 a; 40 down 0.1"

The game wipes its own memory unless it reads a signature that no normal
cartridge has (probably that of a development cartridge), so a byte-identical
ROM does not run in an emulator.  This tool runs a copy in build/emulator/ with
that check answered; build/dino.z64 is never changed.
"""
import argparse
import ctypes
import ctypes.util
import hashlib
import os
import shutil
import struct
import subprocess
import sys
import threading
import time
import zlib
from pathlib import Path

from dino.rom import ROOT, u32

OUT = ROOT / "build/emulator"  # changed by --out
RATE = 30  # pictures the game draws per second when it is not slowed down

# What the game wants to find at 0xBC000000: see docs/emulator.md.  The three
# places that look for "LSFS" or "MPFS" (core, DLL 3, DLL 210) load the constants
# 'LS' and 'FS' instead of reading the cartridge.
DEV_CART_CHECK = {
    0x151B0: "34024C53", 0x151B8: "34194653", 0x151E0: "00" * 28,
    0x3842840: "34024C53", 0x3842848: "34084653",
    0x3923C40: "34024C53", 0x3923C48: "340D4653",
}


# ---- ROM copy

def header_crc(rom):
    """The two checksum words at 0x10 that the boot code (CIC-6102) verifies."""
    mask = 0xFFFFFFFF
    a1 = a2 = a3 = t1 = t2 = t3 = 0xF8CA4DDC
    for (d,) in struct.iter_unpack(">I", rom[0x1000:0x101000]):
        if t1 + d > mask:
            t2 = (t2 + 1) & mask
        t1 = (t1 + d) & mask
        t3 ^= d
        r = ((d << (d & 31)) | (d >> (32 - (d & 31)))) & mask
        a1 = (a1 + r) & mask
        a2 ^= r if a2 > d else t1 ^ d
        a3 = (a3 + (a1 ^ d)) & mask
    return struct.pack(">II", t1 ^ t2 ^ t3, a1 ^ a2 ^ a3)


def make_copy(source, patches, dev_cart_fix=True):
    rom = bytearray(source.read_bytes())
    todo = dict(DEV_CART_CHECK) if dev_cart_fix else {}
    todo.update(patches)
    for offset, data in todo.items():
        data = bytes.fromhex(data)
        rom[offset:offset + len(data)] = data
    rom[0x10:0x18] = header_crc(rom)
    OUT.mkdir(parents=True, exist_ok=True)
    path = OUT / "dino.z64"
    path.write_bytes(rom)
    return path, rom


def write_database(data_dir, rom):
    """mupen64plus looks the save type up by MD5; tell it about this copy."""
    out = OUT / "data"
    out.mkdir(exist_ok=True)
    for f in data_dir.iterdir():
        if f.is_file():
            shutil.copyfile(f, out / f.name)
    crc1, crc2 = u32(rom, 0x10), u32(rom, 0x14)
    with open(out / "mupen64plus.ini", "a") as f:
        f.write(f"\n[{hashlib.md5(rom).hexdigest().upper()}]\nGoodName=Dinosaur Planet\n"
                f"CRC={crc1:08X} {crc2:08X}\nPlayers=1\nSaveType=Flash RAM\nRumble=Yes\n")
    return out


# ---- Finding mupen64plus

def find_file(names, patterns):
    for name in names:
        if name and Path(name).exists():
            return Path(name)
    for base, pattern in patterns:
        for p in sorted(Path(base).glob(pattern)):
            return p
    return None


def find_mupen():
    exe = shutil.which("mupen64plus") or shutil.which("mupen64plus", path="/usr/games:/usr/local/bin:/opt/homebrew/bin")
    home = os.environ.get("MUPEN64PLUS_HOME")  # folder of a zip release
    if home:
        exe = shutil.which("mupen64plus", path=home) or shutil.which("mupen64plus-ui-console", path=home) or exe
    if not exe:
        raise SystemExit("mupen64plus not found: see docs/emulator.md (or set MUPEN64PLUS_HOME to its folder)")
    roots = [home or "/nonexistent", Path(exe).resolve().parent, "/usr", "/usr/local", "/opt/homebrew"]
    data = find_file([], [(r, p) for r in roots for p in
                          ("mupen64plus.ini", "share/games/mupen64plus/mupen64plus.ini", "share/mupen64plus/mupen64plus.ini")])
    return exe, data and data.parent, roots


PLUGIN_FOLDERS = ("", "lib/mupen64plus/", "lib/*/mupen64plus/")


def find_plugin(roots, name):
    return find_file([], [(r, f"{p}mupen64plus-{name}.*") for r in roots for p in PLUGIN_FOLDERS])


def best_video(roots):
    """GLideN64 draws this game right. rice, the one in the packages of Ubuntu, does not: see docs/emulator.md."""
    return "GLideN64" if find_plugin(roots, "video-GLideN64") else "rice"


# ---- Playing in a window

def play(args, rom_path, data):
    exe = find_mupen()[0]
    cmd = [exe, "--datadir", str(data), "--gfx", f"mupen64plus-video-{args.video}", "--windowed",
           "--resolution", args.size, "--nosaveoptions", "--set", "Core[DisableExtraMem]=False", str(rom_path)]
    print(" ".join(cmd))
    return subprocess.call(cmd)


# ---- Headless test: talks to the mupen64plus library directly, so that input
# and screenshots happen on exact frames

ROM_OPEN, ROM_CLOSE, EXECUTE, STOP, STATE_QUERY = 1, 2, 5, 6, 9
KEY_DOWN, KEY_UP, FRAME_CALLBACK, STATE_SET, READ_SCREEN = 13, 14, 15, 17, 18
SPEED_LIMITER, VIDEO_SIZE = 5, 6
RSP, GFX, INPUT = 1, 2, 4
RDRAM, VI_REGISTERS = 1, 4  # areas of memory
HANG = 10  # seconds without a new picture that count as a crash

# N64 control -> SDL scancode of the key in the default keyboard layout
KEYS = {"a": 225, "b": 224, "start": 40, "z": 29, "l": 27, "r": 6,
        "up": 82, "down": 81, "left": 80, "right": 79,
        "dup": 26, "ddown": 22, "dleft": 4, "dright": 7,
        "cup": 12, "cdown": 14, "cleft": 13, "cright": 15}


def parse_input(text):
    """'TIME BUTTON [SECONDS]; ...' -> {frame: [(command, scancode)]}"""
    events = {}
    for part in filter(str.strip, text.split(";")):
        when, button, *length = part.split()
        if button not in KEYS:
            raise SystemExit(f"--input: unknown button {button}; use one of {' '.join(KEYS)}")
        start = round(float(when) * RATE)
        end = start + max(1, round(float(length[0]) * RATE)) if length else start + 6
        events.setdefault(start, []).append((KEY_DOWN, KEYS[button]))
        events.setdefault(end, []).append((KEY_UP, KEYS[button]))
    return events


def parse_pokes(pokes):
    """'TIME:ADDRESS=HEX' -> {frame: [(offset in RAM, bytes)]}"""
    events = {}
    for text in pokes:
        when, rest = text.split(":")
        address, data = rest.split("=")
        events.setdefault(round(float(when) * RATE), []).append((int(address, 16) & 0x7FFFFF, bytes.fromhex(data)))
    return events


def write_png(path, width, height, rgb):
    """rgb: rows from bottom to top, as OpenGL gives them."""
    rows = b"".join(b"\0" + rgb[y * width * 3:(y + 1) * width * 3] for y in reversed(range(height)))

    def chunk(kind, data):
        return struct.pack(">I", len(data)) + kind + data + struct.pack(">I", zlib.crc32(kind + data))

    path.write_bytes(b"\x89PNG\r\n\x1a\n" + chunk(b"IHDR", struct.pack(">IIBBBBB", width, height, 8, 2, 0, 0, 0))
                     + chunk(b"IDAT", zlib.compress(rows)) + chunk(b"IEND", b""))


def test(args, rom_path, data):
    exe, _, roots = find_mupen()
    lib = "libmupen64plus.*" if os.name == "posix" else "mupen64plus.dll"
    core_path = find_file([], [(r, p + lib) for r in roots for p in ("", "lib/", "lib/*/")]) \
        or ctypes.util.find_library("mupen64plus")
    if not core_path:
        raise SystemExit("the mupen64plus core library was not found")
    core = ctypes.CDLL(str(core_path))
    core.DebugMemGetPointer.restype = ctypes.c_void_p
    log = open(OUT / "log.txt", "w")
    debug_type = ctypes.CFUNCTYPE(None, ctypes.c_void_p, ctypes.c_int, ctypes.c_char_p)
    debug = debug_type(lambda ctx, level, msg: level <= 4 and print(ctx, level, msg.decode(errors="replace"), file=log))
    config = OUT / "config"
    shutil.rmtree(config, ignore_errors=True)  # always the same settings and no saved games
    config.mkdir()

    def check(error, what):
        if error:
            raise SystemExit(f"{what} failed with error {error}; see {OUT / 'log.txt'}")

    def command(number, value=0, pointer=None):
        return core.CoreDoCommand(number, value, pointer)

    check(core.CoreStartup(0x020001, str(config).encode(), str(data).encode(), b"core", debug, None, None), "CoreStartup")
    check(core.ConfigOverrideUserPaths(f"{config}/".encode(), f"{config}/".encode()), "ConfigOverrideUserPaths")
    rom = rom_path.read_bytes()
    check(command(ROM_OPEN, len(rom), rom), "opening the ROM")
    plugins = []
    for kind, name in ((GFX, f"video-{args.video}"), (INPUT, "input-sdl"), (RSP, "rsp-hle")):
        path = find_plugin(roots, name)
        if not path:
            raise SystemExit(f"plugin mupen64plus-{name} not found")
        plugin = ctypes.CDLL(str(path))
        check(plugin.PluginStartup(ctypes.c_void_p(core._handle), name.encode(), debug), name)
        check(core.CoreAttachPlugin(kind, ctypes.c_void_p(plugin._handle)), name)
        plugins.append(plugin)
    command(STATE_SET, SPEED_LIMITER, ctypes.byref(ctypes.c_int(0)))

    last = round(args.seconds * RATE)
    shots = {round(float(t) * RATE) for t in args.shots.split(",")} if args.shots else \
        set(range(round(args.every * RATE), last + 1, round(args.every * RATE)))
    inputs, pokes = parse_input(args.input), parse_pokes(args.poke)
    colours = {}
    seen = [0, time.monotonic()]  # last frame and when it came

    @ctypes.CFUNCTYPE(None, ctypes.c_uint)
    def on_frame(frame):
        seen[:] = frame, time.monotonic()
        for number, key in inputs.get(frame, ()):
            command(number, key)
        for offset, value in pokes.get(frame, ()):
            ram = core.DebugMemGetPointer(RDRAM)
            for i, byte in enumerate(value):  # RAM is kept as 32-bit words of this machine
                ctypes.c_ubyte.from_address(ram + ((offset + i) ^ 3)).value = byte
        if frame in shots:
            size = ctypes.c_int()
            command(STATE_QUERY, VIDEO_SIZE, ctypes.byref(size))
            width, height = size.value >> 16, size.value & 0xFFFF
            pixels = ctypes.create_string_buffer(width * height * 3)
            command(READ_SCREEN, 0, pixels)
            raw = pixels.raw
            colours[frame] = len({raw[i:i + 3] for i in range(0, len(raw), 3 * 7)})
            write_png(OUT / f"{args.name}_{frame / RATE:06.1f}s.png", width, height, raw)
            words = [f"{a}={ctypes.string_at(core.DebugMemGetPointer(RDRAM) + (int(a, 16) & 0x7FFFFC), 4)[::-1].hex()}"
                     for a in args.watch]
            print(f"{frame / RATE:6.1f} s: {colours[frame]} colours", *words)
        if frame >= last:
            command(STOP)

    def watchdog():
        """The game's crash screen is drawn by the CPU, so no new pictures are reported: read it from RAM."""
        while time.monotonic() - seen[1] < HANG:
            time.sleep(1)
        ram = ctypes.string_at(core.DebugMemGetPointer(RDRAM), 0x800000)
        vi = ctypes.cast(core.DebugMemGetPointer(VI_REGISTERS), ctypes.POINTER(ctypes.c_uint32))
        start, width = vi[1] & 0x7FFFFF, vi[2] & 0xFFF
        height = width * 3 // 4
        rgb = bytearray()
        for y in reversed(range(height)):
            for x in range(width):
                offset = (start + 2 * (y * width + x)) % 0x800000 ^ 2
                pixel = ram[offset] | ram[offset + 1] << 8
                rgb += bytes(((pixel >> shift) & 31) << 3 for shift in (11, 6, 1))
        path = OUT / f"{args.name}_crash.png"
        write_png(path, width, height, rgb)
        words = struct.unpack("<2097152I", ram)  # RAM is kept as 32-bit words of this machine
        path.with_suffix(".ram").write_bytes(struct.pack(">2097152I", *words))
        print(f"no new picture for {HANG} s after frame {seen[0]} ({seen[0] / RATE:.1f} s): the game crashed or hung.\n"
              f"What it left on the screen: {path}\nIts memory: {path.with_suffix('.ram')}", flush=True)
        os._exit(1)

    command(FRAME_CALLBACK, 0, on_frame)
    threading.Thread(target=watchdog, daemon=True).start()
    check(command(EXECUTE), "running the ROM")
    command(ROM_CLOSE)

    print(f"{seen[0]} frames, {len(colours)} screenshots in {OUT}")
    blank = [f for f, n in colours.items() if n < 3]
    if seen[0] < last:
        raise SystemExit(f"the emulator stopped after {seen[0]} of {last} frames; see {OUT / 'log.txt'}")
    if len(blank) == len(colours):
        raise SystemExit("every screenshot is blank: the game did not boot")


def main():
    global OUT
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--rom", type=Path, default=ROOT / "build/dino.z64")
    p.add_argument("--video", help="video plugin: GLideN64, rice, glide64mk2 ... (default: GLideN64 if it is installed, else rice)")
    p.add_argument("--size", default="640x480", help="size of the window")
    p.add_argument("--patch", action="append", default=[], metavar="OFFSET=HEX",
                   help="change bytes of the copy, e.g. 0x3B1A0=00000000; the checksum is corrected")
    p.add_argument("--original", action="store_true", help="leave the cartridge check in (will not boot)")
    p.add_argument("--test", action="store_true", help="run without a screen and check the picture")
    p.add_argument("--seconds", type=float, default=30, help="how long to run, in game time")
    p.add_argument("--every", type=float, default=5, help="seconds between screenshots")
    p.add_argument("--shots", help="screenshot times in seconds instead of --every, e.g. 1,2.5,30")
    p.add_argument("--out", type=Path, default=OUT, help="folder for the ROM copy, settings and screenshots")
    p.add_argument("--name", default="boot", help="start of the screenshot names")
    p.add_argument("--input", default="", metavar="SCRIPT",
                   help=f"'TIME BUTTON [SECONDS]; ...' with buttons {' '.join(KEYS)}")
    p.add_argument("--poke", action="append", default=[], metavar="TIME:ADDRESS=HEX", help="write to RAM while running")
    p.add_argument("--watch", action="append", default=[], metavar="ADDRESS", help="print this word at every screenshot")
    args = p.parse_args()
    OUT = args.out.resolve()
    if not args.rom.exists():
        raise SystemExit(f"{args.rom} not found: run make first")
    if args.test and sys.platform == "linux" and not os.environ.get("DINO_XVFB"):
        if not shutil.which("xvfb-run"):
            raise SystemExit("xvfb-run not found: apt install xvfb xauth")
        return subprocess.call(["xvfb-run", "-a", "-s", "-screen 0 1280x960x24", sys.executable, *sys.argv],
                               env=dict(os.environ, DINO_XVFB="1"))

    patches = {int(o, 16): d for o, d in (t.split("=") for t in args.patch)}
    rom_path, rom = make_copy(args.rom, patches, not args.original)
    _, data_dir, roots = find_mupen()
    args.video = args.video or best_video(roots)
    if not data_dir:
        raise SystemExit("mupen64plus.ini not found next to mupen64plus")
    data = write_database(data_dir, rom)
    return test(args, rom_path, data) if args.test else play(args, rom_path, data)


if __name__ == "__main__":
    sys.exit(main())
