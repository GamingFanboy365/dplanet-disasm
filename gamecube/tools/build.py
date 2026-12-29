#!/usr/bin/env python3
"""Build the GameCube version: build/gamecube/dino.dol and dino.gcm

    make fixed && python3 gamecube/tools/build.py [--e3] [--rom ROM] [--jobs N] [--core-only]

The ROM is build/fixed/dino.z64. --e3 makes the version with the newer files of the E3 2002 disc from
build/fixed_disc/dino.z64: build/gamecube_e3/dino_e3.dol and dino_e3.gcm. The disc has the 74 files of the ROM
as files of its own. Needs devkitPPC with libogc ($DEVKITPRO).
$DINO_GC_OUT is another folder for the results."""
import argparse
import hashlib
import os
import re
import struct
import subprocess
import sys
from concurrent.futures import ThreadPoolExecutor
from pathlib import Path

E3 = "--e3" in sys.argv
if E3:
    os.environ.setdefault("DINO_GC_OUT", str(Path(__file__).resolve().parents[2] / "build/gamecube_e3"))   # game.py reads it
sys.path.insert(0, str(Path(__file__).parent))
import mkiso  # noqa: E402
import pack  # noqa: E402
from game import BASE, OUT, ROOT, SHIFT, TEXT_END, Core, CoreUnit, DllDisassembler, DllUnit, load_dlls, translate  # noqa: E402
from dino import dll  # noqa: E402
from dino.rom import FileSystem, file_names  # noqa: E402

GC = ROOT / "gamecube"
HEAD = "/* translated from the game: do not edit */\n#include \"recomp.h\"\n"
SIG = "(u32, u32, u32, u32, u32, f64, f64);\n"


def environment():
    out = subprocess.run(["bash", "-c", f". {GC}/env.sh && env -0"], capture_output=True, text=True, check=True).stdout
    env = dict(x.split("=", 1) for x in out.split("\0") if "=" in x)
    if not Path(env["DEVKITPPC"], "bin/powerpc-eabi-gcc").exists():
        raise SystemExit("devkitPPC not found: set DEVKITPRO")
    os.environ["DEVKITPPC"] = env["DEVKITPPC"]
    return env


EXPORTS = {"d074_picmenuDraw": 2 + 3}     # name: place in the list of exports, which starts with two of its own

# DLL: {function of the core: the one of src/ that this DLL calls instead}
INSTEAD = {1: {"g_texDrawRectWhole": "hud_drawWhole", "g_texDrawRects": "hud_drawRects"}, 3: {"g_joyGetPressed": "skip_pressed"}}


def natives():
    """Functions of the core (g_...) and of the DLLs (d084_...) that src/ has versions of its own of"""
    names = set()
    for f in (GC / "src").glob("*.c"):
        names |= set(re.findall(r"^\s*(?:STUB|F|FW)\(((?:g|d\d{3})_\w+)\)", f.read_text(), re.M))
    return names


def write(path, text):
    if not path.exists() or path.read_text() != text:
        path.write_text(text)


def core_files():
    """Start addresses of the source files of the core, for C files of the same names."""
    out = []
    for f in (ROOT / "asm/core").glob("text_*.s"):
        out.append((int(f.stem[5:], 16) - 0x1000 + BASE, f.stem))
    return sorted(out)


def translate_all(rom, native, only_core):
    c = OUT / "c"
    c.mkdir(parents=True, exist_ok=True)
    core = Core()
    unit = CoreUnit(core)
    done, failed = translate(unit, list(core.funcs), native)
    files = core_files()
    parts = {}
    for a in sorted(set(done) | set(failed)):
        name = [n for at, n in files if at <= a][-1] if a >= files[0][0] else "entry"
        text = done.get(a) or f"F({unit.names[a]}) {{ missing(\"{unit.names[a]}: {failed[a]}\"); return 0; }}\n"
        parts.setdefault(name, []).append(text)
    decl = "".join(f"extern u32 {n}{SIG}" for n in sorted(set(unit.names.values())))
    write(c / "core.h", "extern void missing(const char *);\n" + decl)
    made = {}
    for name, texts in parts.items():
        write(c / f"{name}.c", HEAD + '#include "core.h"\n' + "\n".join(texts))
        made[name] = c / f"{name}.c"
    print(f"core: {len(done)} functions, not translated: {', '.join(unit.names[a][2:] for a in failed) or 'none'}")
    tables = {"core": {a: unit.names[a] for a in core.funcs}}
    if only_core:
        return core, made, tables, None
    dlls, imports, infos, names, syms = load_dlls(rom, core)
    total = 0
    for d in dlls:
        info = infos.get(d.num)
        dis = DllDisassembler(d, syms, imports, names.get(d.num) if info else None, info.name.split("_")[0] if info else None)
        u = DllUnit(d, dis, core, imports)
        for name, number in EXPORTS.items():        # some DLLs of the E3 disc have them at other places
            if name.startswith(u.prefix):
                u.names[d.exports[number]] = name
        done, failed = translate(u, [a for a, _ in dis.funcs])
        text = HEAD + '#include "core.h"\n' + f"u32 gp_{d.num};\n#define GP gp_{d.num}\n"
        data = u.ro_at() + len(d.rodata) - len(d.code)
        text += f"const u32 data_{d.num} = {data}, bss_{d.num} = {data + len(d.data)};\t/* from there, for src/ */\n"
        text += "".join(f"u32 {n}{SIG}" for n in u.names.values())
        text += "".join(f"u32 {new}{SIG}#define {old} {new}\n" for old, new in INSTEAD.get(d.num, {}).items())
        ours = native & set(u.names.values())       # the game's own version stays under the name ..._game
        text += "".join(f"u32 {n}_game{SIG}" for n in ours)
        for a in sorted(set(done) | set(failed)):
            body = (done.get(a) or f"F({u.names[a]}) {{ missing(\"{u.names[a]}: {failed[a]}\"); return 0; }}\n")
            text += "\n" + (body.replace(f"F({u.names[a]})", f"F({u.names[a]}_game)", 1) if u.names[a] in ours else body)
            if a in failed:
                print(f"DLL {d.num}: {u.names[a]}: {failed[a]}")
        stem = f"dll_{d.num:03d}"
        write(c / f"{stem}.c", text)
        made[stem] = c / f"{stem}.c"
        tables[d.num] = {a: n for a, n in u.names.items() if (a in done or a in failed) and a < len(d.code)}
        total += len(done)
    write(c / "dlls.c", dll_table(dlls, tables))
    made["dlls"] = c / "dlls.c"
    print(f"DLLs: {total} functions in {len(dlls)} modules")
    return core, made, tables, dlls


def dll_table(dlls, tables):
    """For src/game.c: where the functions of each DLL are, and a checksum of their first words"""
    text = HEAD + '#include "core.h"\ntypedef struct { u32 *gp; const u32 *code; u32 count, sum; } DllCode;\n'
    rows = []
    for d in dlls:
        code = sorted(tables[d.num].items())
        total = 0
        for a, _ in code:
            total = (total * 31 + struct.unpack_from(">I", d.code, a)[0]) & 0xFFFFFFFF
        text += f"extern u32 gp_{d.num};\n" + "".join(f"u32 {n}{SIG}" for _, n in code)
        text += f"static const u32 code_{d.num}[] = {{ " + ", ".join(f"{a}, (u32){n}" for a, n in code) + " };\n"
        rows.append(f"{{ &gp_{d.num}, code_{d.num}, {len(code)}, {total:#x}u }},\n")
    return text + f"const DllCode dll_code[{len(dlls) + 1}] = {{ {{ 0, 0, 0, 0 }},\n" + "".join(rows) + "};\n"


def compile_all(sources, env, jobs):
    obj = OUT / "obj"
    obj.mkdir(exist_ok=True)
    head = b"".join((GC / "src" / n).read_bytes() for n in ("recomp.h",))
    own_heads = b"".join(p.read_bytes() for p in sorted((GC / "src").glob("*.h")))
    core_h = (OUT / "c/core.h").read_bytes()

    def one(item):
        name, src = item
        own = src.parent == GC / "src"
        cmd = [env["DEVKITPPC"] + "/bin/powerpc-eabi-gcc", *env["GCFLAGS"].split(), "-I", str(GC / "src"), "-I", str(OUT / "c")]
        cmd += [] if own else ["-w", "-fno-asynchronous-unwind-tables", "-fno-unwind-tables"]
        key = hashlib.sha1(" ".join(cmd).encode() + src.read_bytes() + (own_heads if own else head + core_h)).hexdigest()
        o, k = obj / f"{name}.o", obj / f"{name}.key"
        if o.exists() and k.exists() and k.read_text() == key:
            return o, ""
        r = subprocess.run([*cmd, "-c", "-o", str(o), str(src)], capture_output=True, text=True)
        if r.returncode:
            return None, f"{src}\n{r.stderr[:1500]}"
        k.write_text(key)
        return o, r.stderr
    with ThreadPoolExecutor(jobs) as pool:
        res = list(pool.map(one, sorted(sources.items(), key=lambda x: -x[1].stat().st_size)))
    for _, err in res:
        if err:
            print(err, file=sys.stderr)
    bad = sum(o is None for o, _ in res)
    if bad:
        raise SystemExit(f"{bad} files failed")
    return sorted(o for o, _ in res)


def native_addresses(elf_path, env):
    out = subprocess.run([env["DEVKITPPC"] + "/bin/powerpc-eabi-nm", str(elf_path)], capture_output=True, text=True, check=True).stdout
    return {p[2]: int(p[0], 16) for p in (x.split() for x in out.splitlines()) if len(p) == 3}


def main():
    p = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    p.add_argument("--rom", type=Path, default=ROOT / ("build/fixed_disc" if E3 else "build/fixed") / "dino.z64")
    p.add_argument("--e3", action="store_true")
    p.add_argument("--jobs", type=int, default=os.cpu_count())
    p.add_argument("--core-only", action="store_true")
    p.add_argument("--no-iso", action="store_true")
    args = p.parse_args()
    env = environment()
    rom = args.rom.read_bytes()
    native = natives()
    core, made, tables, dlls = translate_all(rom, native, args.core_only)
    for f in (GC / "src").glob("*.c"):
        made["src_" + f.stem] = f
    objects = compile_all(made, env, args.jobs)
    # the core's data and the places of its functions; game_load_image() copies it into the game's RAM
    (OUT / "core.bin").write_bytes(core.image)
    (OUT / "image.s").write_text(f'.section .rodata\n.balign 32\n.globl n64_core, n64_core_end\n'
                                 f'n64_core: .incbin "{OUT}/core.bin"\nn64_core_end: .balign 4\n'
                                 # for os_file.c: the files on the disc, and what BUILD.id there must hold
                                 f'.globl game_file_names, game_build_id\n'
                                 f'game_build_id: .byte {", ".join(map(str, mkiso.build_id(rom)))}\n'
                                 f'game_file_names: {"".join(f""".asciz "{n}"; """ for n, _ in file_names())}\n')
    with open(OUT / "image.s", "a") as f:       # for save.c
        (OUT / "save.pic").write_bytes(mkiso.save_pictures(mkiso.logo(mkiso.files_of(rom))))
        f.write(f'.balign 32\n.globl save_pictures\nsave_pictures: .incbin "{OUT}/save.pic"\n')
        game_id, title, _ = mkiso.TITLES[E3]    # each edition has a file of its own
        for symbol, text in (("save_id", game_id[:4].decode()), ("save_title", title.decode()),
                             ("save_card_name", "DinosaurPlanetE3" if E3 else "DinosaurPlanet"), ("save_sd_name", "save_e3" if E3 else "save")):
            f.write(f'.globl {symbol}\n{symbol}: .asciz "{text}"\n')
    cc = env["DEVKITPPC"] + "/bin/powerpc-eabi-"
    subprocess.run([cc + "as", "-o", OUT / "image.o", OUT / "image.s"], check=True)
    subprocess.run([cc + "as", "-mgekko", "-mregnames", "-o", OUT / "start.o", GC / "asm/start.s"], check=True)
    elf = OUT / "dino.elf"
    script = (Path(env["DEVKITPPC"]) / "powerpc-eabi/lib/gcn.ld").read_text()
    (OUT / "gcn.ld").write_text(script)
    cmd = [cc + "gcc", "-DGEKKO", "-mogc", "-mcpu=750", "-meabi", "-mhard-float", f"-Wl,-Map,{OUT}/dino.map",
           "-Wl,--no-warn-rwx-segments", "-Wl,--no-gc-sections", "-Wl,--wrap=PPCEarlyInit",
           "-Wl,--wrap=__CheckARGV", "-o", str(elf), *map(str, objects), str(OUT / "image.o"), str(OUT / "start.o"), *env["GCLIBS"].split()]
    r = subprocess.run(cmd, capture_output=True, text=True)
    if r.returncode:
        raise SystemExit(r.stderr[:6000])
    addresses = native_addresses(elf, env)
    image = bytearray(core.image)
    lost = []
    for a, n in tables["core"].items():
        if n in addresses:
            struct.pack_into(">I", image, a - BASE, addresses[n])
        else:
            lost.append(n)
    if lost:
        print("functions without code:", " ".join(lost[:20]))
    data = elf.read_bytes().replace(bytes(core.image), bytes(image))
    assert bytes(image) in data
    elf.write_bytes(data)
    name = "dino_e3" if E3 else "dino"
    dol = OUT / f"{name}.dol"
    subprocess.run([env["DEVKITPRO"] + "/tools/bin/elf2dol", str(elf), str(dol)], check=True)
    dol.write_bytes(pack.pack(dol.read_bytes()))
    print(subprocess.run([cc + "size", str(elf)], capture_output=True, text=True).stdout)
    if dlls and not args.no_iso:
        mkiso.build(OUT / f"{name}.gcm", dol, rom, e3=E3)
        print(f"{OUT}/{name}.gcm")


if __name__ == "__main__":
    main()
