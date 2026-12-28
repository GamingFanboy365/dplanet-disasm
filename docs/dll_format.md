# DLLs

`DLLS.bin` holds 796 relocatable code overlays, which the game's own debug
strings call DLLs. They are not Windows DLLs: the format is Rare's own.
Source: `dllInit` to `dllRelocate` in `asm/core/text_0BC10.s` and following.
The full list is in [tables/dlls.md](tables/dlls.md).

## Numbers and ids

Code asks for a DLL by id. `dllLoadActual` turns it into a number:

| Id | Number | Used for |
|---|---|---|
| 0x0001-0x0067 | 1-103 | Engine modules, particle sets, menus, cameras |
| 0x1000 + n | 104 + n (up to 185) | Model effects (`modgfx`) |
| 0x2000 + n | 186 + n (up to 208) | Projected effects (`projgfx`) |
| 0x8000 + n | 209 + n (up to 796) | Game objects; the id is in the object definition |

`DLLS.tab` starts with four words (0x67, 0xB9, 0, 0xD1), the bank limits,
followed by two words per DLL: offset in `DLLS.bin` and size of its bss.

## Image

| Offset | Type | Meaning |
|---|---|---|
| 0x00 | u32 | Offset of the code (= size of this header) |
| 0x04 | u32 | Offset of the data, or -1 |
| 0x08 | u32 | Offset of the GOT, relocations and read-only data, or -1 |
| 0x0C | u16 | Number of exports |
| 0x0E | u16 | 0 |
| 0x10 | u32 | Constructor |
| 0x14 | u32 | Destructor |
| 0x18 | u32 | 0 |
| 0x1C | u32[] | Exports, then a 0 word |

Function offsets are relative to the start of the code. After the header come
code, relocation tables, read-only data and data, padded to 16 bytes.

The tables sit in front of the read-only data:

1. **Global offset table**, ends with -2. The first four slots become the
   addresses of code, read-only data, data and bss. An entry with bit 31 set is
   an import: the rest is a 1-based index into `DLLSIMPORTTAB.bin`, a list of
   518 core addresses. Other entries are offsets into the code.
2. **gp list**, ends with -3: functions that begin with `lui`/`ori`/`nop`. The
   loader writes the address of the GOT into the first two instructions.
3. **Data list**, ends with -1: words in the data section that hold addresses.

DLLs never jump to core functions directly. They load the address from the
GOT, so the assembly reads `lw $t9, GOT_name($gp)` and `jalr $t9`.

## Loading

1. `dllLoad(id, exports)` queues the work on the asset thread, which calls
   `dllLoadActual`.
2. If the DLL is loaded already, its reference count goes up. Otherwise the
   image and its bss are read into fresh memory and `dllRelocate` patches them.
   At most 128 DLLs can be loaded.
3. On the first reference the constructor runs.
4. The caller gets a handle: a pointer to a pointer to the image + 0x18.
   Export *n* is therefore at `(*handle)[n + 1]`, and each call through a
   handle ends in an offset of 4 × (n + 1).
5. `dllFree` drops a reference. The last one runs the destructor, fills the
   memory with `break` instructions, so stale calls crash at once, and frees it.

`gameInit` loads the engine DLLs and stores the handles in the `gDLL_*`
variables at 0x8008C974-0x8008CA14.

## Oddities

* Four imports (321 and 508-510) point to `dllMissingImport`, which writes to
  address 0. They stand for functions that had been removed; DLLs 68, 70, 71 and
  727 still list them.
* `dllLoadFromMemory`, which registers an image that is already in RAM, has no
  caller.

## Rebuilding

`tools/split_dlls.py` turns each DLL into one file in `asm/dlls/`, using the
macros of [`include/dll.inc`](../include/dll.inc). `tools/build_dlls.py`
assembles them again, recreates `DLLS.tab`, and must give the same bytes.
