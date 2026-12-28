#!/usr/bin/env python3
"""Disassemble DLLS.bin into asm/dlls/ and write the import table include."""
import multiprocessing
import struct
import sys

sys.path.insert(0, str(__import__("pathlib").Path(__file__).parent))
from dino import dll, dlldis  # noqa: E402
from dino.rom import ROOT, FileSystem, load_baserom  # noqa: E402
from dino.symbols import core_symbols, dll_symbols  # noqa: E402

_ctx = {}


def _init(core, imports, names, infos):
    _ctx.update(core=core, imports=imports, names=names, infos=infos)


def _one(d):
    info = _ctx["infos"].get(d.num)
    title = info.name + (f" ({info.note})" if info.note else "") if info else ""
    dis = dlldis.DllDisassembler(d, _ctx["core"], _ctx["imports"], _ctx["names"].get(d.num),
                                   None if not info or info.name in ("unk", "unused") else info.name)
    return dll.stem(d.num, _ctx["infos"]), dis.emit(title)


def main():
    fs = FileSystem(load_baserom())
    tab = fs.read("DLLSIMPORTTAB.bin")
    imports = struct.unpack(f">{len(tab) // 4}I", tab)
    core = core_symbols()
    dlls = dll.parse_all(fs.read("DLLS.bin"), fs.read("DLLS.tab"))
    only = {int(a) for a in sys.argv[1:]}

    lines = ["# DLLSIMPORTTAB.bin: index of each core symbol that DLLs can import."]
    for i in range(1, len(imports) + 1):
        lines.append(f".set IMPORT_{dlldis.import_name(i, imports, core)}, 0x{i:X}")
    (ROOT / "include/imports.inc").write_text("\n".join(lines) + "\n")

    out = ROOT / "asm/dlls"
    out.mkdir(parents=True, exist_ok=True)
    infos = dll.dll_infos()
    keep = {dll.stem(d.num, infos) + ".s" for d in dlls}
    for f in out.glob("*.s"):
        if f.name not in keep:
            f.unlink()
    todo = [d for d in dlls if not only or d.num in only]
    with multiprocessing.Pool(initializer=_init, initargs=(core, imports, dll_symbols(), infos)) as p:
        for name, text in p.imap_unordered(_one, todo, chunksize=4):
            path = out / f"{name}.s"
            if not path.exists() or path.read_text() != text:
                path.write_text(text)
    print(f"asm/dlls: {len(todo)} DLLs")


if __name__ == "__main__":
    main()
