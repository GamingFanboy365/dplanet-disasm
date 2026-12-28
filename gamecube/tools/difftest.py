#!/usr/bin/env python3
"""Checks the translation: runs the original code and the translated code on the same memory and compares.

    DINO_GC_SHIFT=0 DINO_GC_OUT=DIR python3 gamecube/tools/difftest.py [--build] [--rom ROM] DUMP... [--call NAME] [--frames N]

DUMP is a copy of the Nintendo 64's 8 MB taken from an emulator while the game (ROM) runs. The original runs in
the emulator library Unicorn as a MIPS program, the translation as a PowerPC program at the same game addresses.
Calls of the operating system do nothing on either side, except copies from the cartridge.
After each frame the memory has to be the same, apart from the stack and the code."""
import argparse
import os
import struct
import subprocess
import sys
from pathlib import Path

if os.environ.get("DINO_GC_SHIFT") != "0" or not os.environ.get("DINO_GC_OUT"):
    raise SystemExit(__doc__)
sys.path.insert(0, str(Path(__file__).parent))
import build  # noqa: E402
from game import INNER, OUT, ROOT, core_symbols  # noqa: E402
from unicorn import UC_ARCH_MIPS, UC_ARCH_PPC, UC_HOOK_BLOCK, UC_HOOK_CODE, UC_MODE_32, UC_MODE_BIG_ENDIAN, UC_MODE_MIPS64, UC_MODE_PPC32, Uc, UcError  # noqa: E402
from unicorn import mips_const as M  # noqa: E402
from unicorn import ppc_const as P  # noqa: E402

RAM, SIZE = 0x80000000, 0x800000
X = 0xFFFFFFFF00000000       # addresses of the MIPS are sign-extended
PROGRAM = 0x90000000
STACK = 0x807F8000          # for the test, in a part of the memory that is free or a frame buffer
AT = int(os.environ.get("AT", 0))      # number of the call for --find, if known
KEEP = {"osVirtualToPhysical", "osCreateMesgQueue", "osSyncPrintf"}
ASSET_QUEUE = 0x800ACB48
LOADED, LOADED_COUNT = 0x800A7D10, 0x800A7D14


def stubs():
    names = [s.name for a, s in core_symbols().items() if 0x80000400 <= a < 0x80089750]
    out = {n for n in names if n.lstrip("_").startswith("os") and n not in KEEP}
    return sorted(out | {"osPiStartDma", "crashInit", "rcpFlush"} & set(names))


def build_test(rom, env):
    """The translated game as a program without any system, linked at PROGRAM."""
    names = stubs()
    OUT.mkdir(parents=True, exist_ok=True)
    src = OUT / "test.c"
    text = '#include "recomp.h"\nvoid SYS_Report(const char *f, ...) {}\nvoid __eabi(void) {}\n'
    # loads that go through the asset thread are done at once
    text += "extern F(g_assetRunSync);\nextern F(g_assetRunAsync);\nF(g_osSendMesg) {\n"
    text += f"if (a0 == {ASSET_QUEUE:#x}u) return (L8(a1) ? g_assetRunSync : g_assetRunAsync)(a1, a1, a2, a3, sp, F12, F14);\nreturn a2 ? 0 : -1; }}\n"
    names.remove("osSendMesg")
    text += "".join(f"F(g_{n}) {{ __asm__ volatile(\"\" : \"+r\"(a0) :: \"memory\"); return a0; }}\n" for n in names)
    src.write_text(text)
    native = {f"g_{n}" for n in names} | {"g_osSendMesg"} | {"g_dllRelocate"}
    core, made, tables, dlls = build.translate_all(rom, native, False)
    game = (ROOT / "gamecube/src/game.c").read_text().replace("#include <gccore.h>", "extern void SYS_Report(const char *, ...);")
    (OUT / "game_test.c").write_text(game[:game.index("extern F(g_mmInitPool)")])
    made |= {"test": src, "game_test": OUT / "game_test.c"}
    env = dict(env, GCFLAGS=env["GCFLAGS"] + (os.environ.get("DINO_GC_TRACE") and " -fno-inline -fno-ipa-pure-const -fno-ipa-icf -fno-ipa-cp -fno-ipa-sra -fno-ipa-modref -fno-ipa-ra" or "") + " -DN64_RAM=0x80000000u")
    objects = build.compile_all(made, env, 4)
    elf = OUT / "test.elf"
    r = subprocess.run([env["DEVKITPPC"] + "/bin/powerpc-eabi-gcc", "-mcpu=750", "-meabi", "-mhard-float", "-nostartfiles", "-nostdlib",
                        f"-Wl,-Ttext={PROGRAM:#x},-e,g_osInitialize,--no-warn-rwx-segments", "-o", str(elf),
                        *map(str, objects), "-lgcc", "-lm", "-lc", "-lsysbase", "-lgcc"], capture_output=True, text=True)
    if r.returncode:
        raise SystemExit(r.stderr[:4000])
    addresses = build.native_addresses(elf, env)
    subprocess.run([env["DEVKITPPC"] + "/bin/powerpc-eabi-objcopy", "-O", "binary", str(elf), str(OUT / "test.bin")], check=True)
    (OUT / "test.z64").write_bytes(build.patched_rom(rom, tables, dlls, 0, addresses))
    import pickle
    (OUT / "test.pickle").write_bytes(pickle.dumps((tables, {d.num: (d.header_size, len(d.code)) for d in dlls}, addresses)))


def sign(v):
    return v | X if v >> 31 else v


class Machine:
    """What both processors have in common."""
    def __init__(self, dump, rom):
        self.rom, self.dma, self.log, self.limit = rom, 0, [], 1 << 60

    def service(self, name, a):
        if name in ("osPiStartDma", "osEPiStartDma"):
            sp = self.sp()
            if name == "osPiStartDma":
                dev, ram, size = a[3], *struct.unpack(">2I", self.read(sp + 16, 8))
                direction = a[2]
            else:
                ram, dev, size = struct.unpack(">3I", self.read(a[1] + 8, 12))
                direction = a[2]
            if direction == 0:
                data = self.rom[dev & 0x0FFFFFFF:][:size]
                self.write(ram & 0x1FFFFFFF | 0x80000000, data)
                self.dma += 1
            return 0
        if name == "osRecvMesg":
            return 0 if a[2] else 0xFFFFFFFF
        return 0


class Mips(Machine):
    def __init__(self, dump, rom, addresses):
        super().__init__(dump, rom)
        self.uc = uc = Uc(UC_ARCH_MIPS, UC_MODE_MIPS64 | UC_MODE_BIG_ENDIAN)
        uc.ctl_set_cpu_model(M.UC_CPU_MIPS64_R4000)
        uc.mem_map(0, SIZE)
        uc.mem_map(0x1F000000, 0x1000)
        uc.mem_map(0x04500000, 0x1000)          # registers of the audio output, for amHandleFrame: always 0
        uc.mem_write(0, dump)
        uc.reg_write(M.UC_MIPS_REG_CP0_STATUS, uc.reg_read(M.UC_MIPS_REG_CP0_STATUS) | 0x200000E0)
        at = {s.name: a for a, s in core_symbols().items()}
        # osSendMesg: to the queue of the asset thread -> jump to its load function; else 0 (blocking) or -1
        sync, later = (0x08000000 | (at[n] & 0xFFFFFFF) >> 2 for n in ("assetRunSync", "assetRunAsync"))
        send = struct.pack(">17I", 0x3C080000 | ASSET_QUEUE >> 16, 0x35080000 | ASSET_QUEUE & 0xFFFF, 0x14880008, 0,
                           0x90A90000, 0x11200003, 0, sync, 0x00A02025, later, 0, 0x00001025, 0x14C00002, 0, 0x2402FFFF, 0x03E00008, 0)
        uc.mem_write(at["osSendMesg"] - RAM, send)
        for n in stubs():
            if n == "osSendMesg":
                continue
            uc.mem_write(at[n] - RAM, struct.pack(">2I", 0x03E00008, 0))
            uc.hook_add(UC_HOOK_CODE, lambda u, pc, s, n: u.reg_write(M.UC_MIPS_REG_2, sign(self.service(n, self.args()))), n, X | at[n], X | at[n])
        self.functions = at

    def args(self):
        return [self.uc.reg_read(M.UC_MIPS_REG_4 + i) & 0xFFFFFFFF for i in range(4)]

    def sp(self):
        return self.uc.reg_read(M.UC_MIPS_REG_29) & 0xFFFFFFFF

    def read(self, a, n):
        return bytes(self.uc.mem_read(a - RAM, n))

    def write(self, a, b):
        self.uc.mem_write(a - RAM, bytes(b))

    def call(self, address, args, sp):
        uc = self.uc
        for i in range(4):
            uc.reg_write(M.UC_MIPS_REG_4 + i, args[i] | (X if args[i] >> 31 else 0) if i < len(args) else 0)
        uc.reg_write(M.UC_MIPS_REG_29, X | sp)
        uc.reg_write(M.UC_MIPS_REG_31, X | 0xBF000000)
        uc.emu_start(X | address, X | 0xBF000000, count=0, timeout=40_000_000)
        pc = uc.reg_read(M.UC_MIPS_REG_PC) & 0xFFFFFFFF
        if pc != 0xBF000000:
            raise UcError(1)
        return uc.reg_read(M.UC_MIPS_REG_2) & 0xFFFFFFFF


class Gekko(Machine):
    def __init__(self, dump, rom, addresses, program):
        super().__init__(dump, rom)
        self.uc = uc = Uc(UC_ARCH_PPC, UC_MODE_PPC32 | UC_MODE_BIG_ENDIAN)
        uc.mem_map(RAM, SIZE)
        uc.mem_map(PROGRAM, 0x1000000)
        uc.mem_map(0xA4500000, 0x1000)
        uc.mem_write(RAM, dump)
        uc.mem_write(PROGRAM, program)
        uc.reg_write(P.UC_PPC_REG_MSR, uc.reg_read(P.UC_PPC_REG_MSR) | 1 << 13)
        for n in stubs():
            if n == "osSendMesg":
                continue
            a = addresses["g_" + n]
            uc.hook_add(UC_HOOK_CODE, lambda u, pc, s, n: u.reg_write(P.UC_PPC_REG_3, self.service(n, self.args())), n, a + 0, a + 0)
        self.addresses = addresses

    def args(self):
        return [self.uc.reg_read(P.UC_PPC_REG_3 + i) for i in range(4)]

    def sp(self):
        return self.uc.reg_read(P.UC_PPC_REG_7)

    def read(self, a, n):
        return bytes(self.uc.mem_read(a, n))

    def write(self, a, b):
        self.uc.mem_write(a, bytes(b))

    def call(self, address, args, sp):
        uc = self.uc
        for i in range(4):
            uc.reg_write(P.UC_PPC_REG_3 + i, args[i] if i < len(args) else 0)
        uc.reg_write(P.UC_PPC_REG_7, sp)
        uc.reg_write(P.UC_PPC_REG_1, PROGRAM + 0xFFF000)
        uc.reg_write(P.UC_PPC_REG_2, self.addresses.get("_SDA2_BASE_", 0))
        uc.reg_write(P.UC_PPC_REG_13, self.addresses.get("_SDA_BASE_", 0))
        uc.reg_write(P.UC_PPC_REG_LR, PROGRAM + 0xFFFF00)
        uc.emu_start(address, PROGRAM + 0xFFFF00, timeout=40_000_000)
        if uc.reg_read(P.UC_PPC_REG_PC) != PROGRAM + 0xFFFF00:
            raise UcError(1)
        return uc.reg_read(P.UC_PPC_REG_3)


def images(ram, sizes):
    """DLLs in memory: number, address of the image, address and size of the code"""
    tab, n = struct.unpack_from(">2I", ram, LOADED - RAM)
    out = []
    for i in range(n):
        num, refs, exports, end = struct.unpack_from(">4I", ram, tab - RAM + 16 * i)
        if num in sizes and num != 0xFFFFFFFF:
            image = exports - 0x18
            code = image + struct.unpack_from(">I", ram, image - RAM)[0]
            out.append((num, image, code, sizes[num][1]))
    return out


def prepare(dump, tables, sizes, addresses):
    """The dump as the translated code needs it: addresses of the translated functions in their first words."""
    ram = bytearray(dump)
    gps = []
    for a, n in tables["core"].items():
        if n in addresses:
            struct.pack_into(">I", ram, a - RAM, addresses[n])
    for num, image, code, _ in images(dump, sizes):
        for a, n in tables[num].items():
            struct.pack_into(">I", ram, code + a - RAM, addresses[n])
        struct.pack_into(">H", ram, image - RAM + 0xE, num)
        got = struct.unpack_from(">I", ram, image - RAM + 8)[0]
        if got != 0xFFFFFFFF:
            gps.append((addresses[f"gp_{num}"], image + got))
    return bytes(ram), gps


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("dumps", type=Path, nargs="*")
    p.add_argument("--rom", type=Path, default=ROOT / "build/fixed_disc/dino.z64")
    p.add_argument("--build", action="store_true")
    p.add_argument("--call", default="mainRunFrame")
    p.add_argument("--arg", action="append", default=[], type=lambda x: int(x, 16))
    p.add_argument("--first", action="append", default=[], metavar="NAME:HEX", help="a call before the first frame, with one argument")
    p.add_argument("--frames", type=int, default=1)
    p.add_argument("--sync", type=int, nargs="?", const=8, default=0, metavar="N", help="after a frame with up to N (8) different words, go on with those of the original "
                   "(the game stores variables it never set in some places)")
    p.add_argument("--find", action="store_true", help="find the first call at which the memory differs (build with DINO_GC_TRACE=1)")
    p.add_argument("--trace", action="store_true", help="find the first call that differs")
    args = p.parse_args()
    rom = args.rom.read_bytes()
    if args.build:
        build_test(rom, build.environment())
    import pickle
    tables, sizes, addresses = pickle.loads((OUT / "test.pickle").read_bytes())
    program, rom2 = (OUT / "test.bin").read_bytes(), (OUT / "test.z64").read_bytes()
    names = {a: s.name for a, s in core_symbols().items()}
    bad = 0
    for path in args.dumps:
        dump = path.read_bytes()
        ram2, gps = prepare(dump, tables, sizes, addresses)

        def make():
            a, b = Mips(dump, rom, addresses), Gekko(ram2, rom2, addresses, program)
            for at, value in gps:
                b.write(at, struct.pack(">I", value))
            return a, b
        a, b = make()
        start = a.functions[args.call]
        if args.trace:
            watch(a, b, tables, sizes, addresses)
        if args.find:
            bisect(make, start, args.call, args.arg, tables, sizes, names)
            continue
        total = 0
        first = [(n, [int(x, 16)] if x else []) for n, _, x in (f.partition(":") for f in args.first)]
        for frame in range(-len(first), args.frames):
            name, arg = (args.call, args.arg) if frame >= 0 else first[frame]
            res = []
            for m, at in ((a, a.functions[name]), (b, addresses["g_" + name])):
                try:
                    res.append(m.call(at, arg, STACK))
                except UcError as e:
                    pc = m.uc.reg_read(M.UC_MIPS_REG_PC) & 0xFFFFFFFF if m is a else m.uc.reg_read(P.UC_PPC_REG_PC)
                    if m is a and pc < RAM:
                        pc = m.uc.reg_read(M.UC_MIPS_REG_31) & 0xFFFFFFFF
                    res.append(f"stopped at {where(pc, m, tables, sizes, addresses)}: {e}")
            x, y = a.read(RAM, SIZE), b.read(RAM, SIZE)
            diff = compare(x, y, tables, sizes)
            print(f"{path.stem} frame {frame}: {name} -> {res[0] if isinstance(res[0], str) else hex(res[0])} / "
                  f"{res[1] if isinstance(res[1], str) else hex(res[1])}, {a.dma}/{b.dma} reads, {len(diff)} words differ")
            for d in diff[:12]:
                n = max((k for k in names if k <= d), default=0)
                print(f"   {d:08X} {names.get(n)}+{d - n:X}: {x[d - RAM:d - RAM + 4].hex()} / {y[d - RAM:d - RAM + 4].hex()}")
            if args.trace:
                first_difference(a, b)
            if args.sync and 0 < len(diff) <= args.sync and not isinstance(res[0], str) and not isinstance(res[1], str):
                for d in diff:
                    b.write(d, x[d - RAM:d - RAM + 4])
                total += len(diff)
                continue
            if diff or isinstance(res[0], str) or isinstance(res[1], str):
                bad += 1
                print(f"{path.stem}: DIFFERENT in frame {frame}")
                break
        else:
            print(f"{path.stem}: same for {args.frames} frames" + (f", {total} words taken over" if total else ""))
    sys.exit(bool(bad))


def compare(x, y, tables, sizes):
    if x == y:
        return []
    skip = bytearray(SIZE // 4)
    def hide(a, b):
        skip[(a - RAM) // 4:(b - RAM + 3) // 4] = b"\1" * ((b - RAM + 3) // 4 - (a - RAM) // 4)
    hide(0x80000400, 0x80089750)
    hide(STACK - 0x8000, STACK + 0x100)
    for num, image, code, size in images(x, sizes):
        hide(image, code + size)
    out = []
    for p in range(0, SIZE, 4096):
        if x[p:p + 4096] != y[p:p + 4096]:
            out += [RAM + i for i in range(p, p + 4096, 4) if x[i:i + 4] != y[i:i + 4] and not skip[i // 4]]
    return out


def where(pc, m, tables, sizes, addresses):
    if isinstance(m, Gekko):
        best = max(((a, n) for n, a in addresses.items() if a <= pc), default=(0, "?"))
        return f"{best[1]}+{pc - best[0]:X}"
    for num, image, code, size in images(m.read(RAM, SIZE), sizes):
        if code <= pc < code + size:
            a = max(k for k in tables[num] if k <= pc - code)
            return f"{tables[num][a]}+{pc - code - a:X}"
    a = max((k for k in tables["core"] if k <= pc), default=0)
    return f"{tables['core'].get(a)}+{pc - a:X}"


def watch(a, b, tables, sizes, addresses):
    """Notes each function that is entered, with its arguments."""
    core = {x: n for x, n in tables["core"].items() if n[2:] not in INNER}
    a.log, b.log = [], []
    back = {v: n for n, v in addresses.items() if n[0] in "gd" and "_" in n}
    state, areas = {}, []

    def learn():
        areas[:] = [(code, code + size) for _, _, code, size in images(a.read(RAM, SIZE), sizes)]
        state.update({code + f: name for num, image, code, _ in images(a.read(RAM, SIZE), sizes) for f, name in tables[num].items()})
    learn()

    def mips(uc, pc, size, _):
        pc &= 0xFFFFFFFF
        n = core.get(pc)
        if n is None and pc >= 0x800D4370:
            n = state.get(pc)
            if n is None and not any(x <= pc < y for x, y in areas):
                learn()
                n = state.get(pc)
        if n:
            a.log.append((n, *a.args()))
            if len(a.log) > a.limit:
                uc.emu_stop()

    def ppc(uc, pc, size, _):
        if pc in back:
            b.log.append((back[pc], *b.args()))
            if len(b.log) > b.limit:
                uc.emu_stop()
    a.uc.hook_add(UC_HOOK_BLOCK, mips)
    b.uc.hook_add(UC_HOOK_BLOCK, ppc)


def bisect(make, start, call, args, tables, sizes, names):
    """The first call at whose start the memory differs. The machines stop at call number n of their logs."""
    def run(n):
        a, b = make()
        watch(a, b, tables, sizes, b.addresses)
        out = []
        for m, at in ((a, start), (b, b.addresses["g_" + call])):
            m.limit = n
            try:
                m.call(at, args, STACK)
            except UcError:
                pass
            out.append(m.read(RAM, SIZE))
        return compare(*out, tables, sizes), a, b, out
    a, b = run(1 << 60)[1:3]
    same = next((i for i, (x, y) in enumerate(zip(a.log, b.log)) if x[0] != y[0]), min(len(a.log), len(b.log)))
    lo, hi = 1, same            # memory is the same at the start of call lo, perhaps not at hi
    if AT:
        lo, hi = AT - 1, AT
    elif not run(hi)[0]:
        print(f"   the memory is the same up to call {hi}")
        lo = hi
    while hi - lo > 1:
        mid = (lo + hi) // 2
        if run(mid)[0]:
            hi = mid
        else:
            lo = mid
    diff, x, y, (m1, m2) = run(hi)
    print(f"   call {hi} is the first with a difference:")
    for q in range(max(0, hi - 12), min(hi + 1, len(x.log), len(y.log))):
        print(f"     {q}", *(f"{v[0]}({', '.join(f'{k:X}' for k in v[1:])})" for v in (x.log[q], y.log[q])), sep="  ")
    for d in diff[:12]:
        n = max((k for k in names if k <= d), default=0)
        print(f"   {d:08X} {names.get(n)}+{d - n:X}: {m1[d - RAM:d - RAM + 4].hex()} / {m2[d - RAM:d - RAM + 4].hex()}")
    sp = x.sp()
    print("   stack (saved registers differ, too):", " ".join(
        f"+{i:X}:{m1[sp + i - RAM:][:4].hex()}/{m2[sp + i - RAM:][:4].hex()}" for i in range(0, STACK - sp, 4)
        if m1[sp + i - RAM:][:4] != m2[sp + i - RAM:][:4])[:3000], f"{sp:X}")


def first_difference(a, b):
    """Registers that are no arguments differ, so only the names are compared; the arguments are shown."""
    for i, (x, y) in enumerate(zip(a.log, b.log)):
        if x[0] != y[0]:
            print(f"   call {i} differs:")
            for q in range(max(0, i - 6), i + 2):
                print("     ", *(f"{v[0]}({', '.join(f'{k:X}' for k in v[1:])})" for v in (a.log[q], b.log[q])), sep="  ")
            return
    print(f"   {len(a.log)} / {len(b.log)} calls, same order; the last:")
    for x, y in list(zip(a.log, b.log))[-8:]:
        print("     ", *(f"{v[0]}({', '.join(f'{k:X}' for k in v[1:])})" for v in (x, y)), sep="  ")
    print("     ", [x[0] for x in (a.log if len(a.log) > len(b.log) else b.log)[min(len(a.log), len(b.log)):][:8]])


if __name__ == "__main__":
    main()
