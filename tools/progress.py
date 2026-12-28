#!/usr/bin/env python3
"""Measure progress from the committed sources; no ROM needed.

  progress.py           print, and refresh README.md / docs/progress.json
  progress.py --check   fail if the committed numbers are out of date
"""
import json
import re
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).parent))
from dino import dll  # noqa: E402
from dino.rom import CORE_TEXT_END, CORE_ROM, ROOT, file_names  # noqa: E402

AUTO = re.compile(r"^(?:func|D|jtbl|text|ro|data|bss|jpt)_[0-9A-F]+$|_func_[0-9A-F]+$")
BEGIN, END = "<!-- progress -->", "<!-- /progress -->"
# Weight of each part in the headline figure.
WEIGHTS = {"Code disassembled": 30, "Functions named (by size)": 40, "DLLs identified": 15,
           "Asset files documented": 15}


def functions(path, instr):
    """-> [(name, bytes)]"""
    out, name, size = [], None, 0
    for line in path.open():
        if line.startswith("glabel "):
            if name:
                out.append((name, size))
            name, size = line.split()[1], 0
        elif instr.match(line):
            size += 4
        elif line in ("dll_rodata\n", "dll_data\n", "dll_bss\n"):
            break
    if name:
        out.append((name, size))
    return out


def measure():
    core_ins = re.compile(r"^\s+/\* [0-9A-F]+ 8[0-9A-F]{7} ")
    dll_ins = re.compile(r"^/\* [0-9A-F]+ \*/")
    core = [f for p in sorted((ROOT / "asm/core").glob("*.s")) for f in functions(p, core_ins)]
    dlls = {int(p.name[:3]): functions(p, dll_ins) for p in sorted((ROOT / "asm/dlls").glob("*.s"))}
    dll_fn = [f for v in dlls.values() for f in v]
    fns = core + dll_fn
    named = [f for f in fns if not AUTO.search(f[0])]
    text = sum(s for _, s in fns)
    infos = dll.dll_infos()
    files = file_names()
    formats = documented_files()
    r = {}

    def add(key, done, total, unit):
        r[key] = {"done": done, "total": total, "unit": unit, "percent": round(100 * done / total, 2)}

    # Code size is fixed by the original ROM.
    core_total = CORE_TEXT_END - CORE_ROM
    dll_total = 0x28797C
    add("Code disassembled", min(text_bytes(core_ins, dll_ins), core_total + dll_total), core_total + dll_total, "bytes")
    add("Functions named", len(named), len(fns), "functions")
    add("Functions named (by size)", sum(s for _, s in named), text, "bytes")
    add("Core functions named", sum(not AUTO.search(n) for n, _ in core), len(core), "functions")
    add("DLL functions named", sum(not AUTO.search(n) for n, _ in dll_fn), len(dll_fn), "functions")
    add("DLLs identified", sum(i.name not in ("unk", "unused") for i in infos.values()), len(infos), "DLLs")
    add("Asset files documented", sum(n in formats for n, _ in files), len(files), "files")
    total = sum(WEIGHTS[k] * r[k]["percent"] for k in WEIGHTS) / sum(WEIGHTS.values())
    return {"overall": round(total, 2), "parts": r}


def text_bytes(core_ins, dll_ins):
    n = 0
    for pat, rx in (("asm/core/*.s", core_ins), ("asm/dlls/*.s", dll_ins)):
        for p in ROOT.glob(pat):
            n += 4 * sum(1 for line in p.open() if rx.match(line))
    return n


def documented_files():
    """Files whose layout has a section in docs/file_formats.md."""
    p = ROOT / "docs/file_formats.md"
    if not p.exists():
        return set()
    out = set()
    for h in re.findall(r"^#+ (.*)$", p.read_text(), re.M):
        out.update(re.findall(r"`([\w.]+)`", h))
    return out


def bar(p, width=25):
    n = int(p * width / 100)
    return "█" * n + "░" * (width - n)


def table(m):
    o = [f"**Overall: {m['overall']:.2f}%** `{bar(m['overall'])}`", "",
         "| Part | Progress | | Done |", "|---|---|---:|---:|"]
    for k, v in m["parts"].items():
        o.append(f"| {k} | `{bar(v['percent'])}` | {v['percent']:.2f}% | {v['done']:,} / {v['total']:,} {v['unit']} |")
    w = ", ".join(f"{k[0].lower() + k[1:] if k[1].islower() else k} {v}%" for k, v in WEIGHTS.items())
    o += ["", f"Overall is a weighted average: {w}. Run `make progress` to refresh.",
          "Names generated from an address do not count as named."]
    return "\n".join(o)


def main():
    m = measure()
    text = table(m)
    readme = ROOT / "README.md"
    old = readme.read_text()
    a, b = old.index(BEGIN) + len(BEGIN), old.index(END)
    new = old[:a] + "\n" + text + "\n" + old[b:]
    js = ROOT / "docs/progress.json"
    blob = json.dumps(m, indent=2) + "\n"
    if "--check" in sys.argv:
        if new != old or not js.exists() or js.read_text() != blob:
            raise SystemExit("progress is out of date: run 'make progress'")
        return
    readme.write_text(new)
    js.write_text(blob)
    print(text)


if __name__ == "__main__":
    main()
