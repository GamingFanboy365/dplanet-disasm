/* Functions of the game's core that work differently on the GameCube. */
#include <gccore.h>
#include <string.h>
#include "recomp.h"

typedef struct { u32 *gp; const u32 *code; u32 count, sum; } DllCode;   /* code: pairs of offset, translated function */
extern const DllCode dll_code[];

void missing(const char *what)
{
    SYS_Report("not translated: %s\n", what);
}

/* "break" in the game's code: division by zero, or a stop of its own */
void game_break(void)
{
    SYS_Report("break at %p\n", __builtin_return_address(0));
}

/* A DLL that does not belong to this program: the ROM file is another version. os.c shows the text. */
extern void os_fatal(const char *text) __attribute__((weak));

static void wrong_rom(u32 num)
{
    SYS_Report("DLL %u is not the one this program was made from\n", (unsigned)num);
    if (os_fatal) os_fatal("This ROM file does not belong to this program.");
    for (;;) ;
}

/* Relocates a DLL (docs/dll_format.md). The code is part of our program, so only the pointers to it are set: each
   function in the image gets the address of the translated one as its first word. dll_code has the places
   (tools/build.py), and a checksum of the words that were there, to notice a wrong ROM.
   The code finds its data through gp_<number>; a DLL is never in memory twice. */
static void relocate(u32 num, u32 image)
{
    const DllCode *d = &dll_code[num];
    u32 code = image + L32(image), list = L32(image + 8), tab = L32(N64(0x800A7D20)), w, sum = 0;
    for (u32 i = 0; i < d->count; i++) sum = sum * 31 + L32(code + d->code[2 * i]);
    if (sum != d->sum) wrong_rom(num);
    for (u32 i = 0; i < d->count; i++) S32(code + d->code[2 * i], d->code[2 * i + 1]);
    S32(image + 0x10, L32(image + 0x10) + code);
    S32(image + 0x14, L32(image + 0x14) + code);
    for (u32 i = 0; i < L16(image + 0xC); i++)
        S32(image + 0x1C + 4 * i, L32(image + 0x1C + 4 * i) + code);
    if (list == 0xFFFFFFFF) return;
    list += image;
    *d->gp = list;
    for (; (w = L32(list)) != 0xFFFFFFFE; list += 4)
        S32(list, w >> 31 ? N64(L32(tab + ((w & 0x7FFFFFFF) - 1) * 4)) : w + code);
    while (L32(list) != 0xFFFFFFFD) list += 4;
    u32 data = image + L32(image + 4);
    for (list += 4; (w = L32(list)) != 0xFFFFFFFF; list += 4)
        S32(data + (w & ~3u), L32(data + (w & ~3u)) + data);
}

extern F(g_mmAlloc);
extern F(g_romReadFilePart);

/* number, where to store the size: reads a DLL from the ROM, returns its address */
F(g_dllReadImage)
{
    u32 num = a0 & 0xFFFF, entry = L32(N64(0x800A7D18)) + 8 * (num + 1);    /* gDllsTab */
    u32 from = L32(entry), bss = L32(entry + 4), size = L32(entry + 8) - from;
    u32 image = g_mmAlloc(size + bss, 4, 0, 0, sp - 0x38, 0, 0);
    if (!image) return 0;
    g_romReadFilePart(70, image, from, size, sp - 0x38, 0, 0);
    if (bss) memset((void *)(image + size), 0, bss);
    relocate(num, image);
    S32(a1, size + bss);
    return image;
}
F(g_dllRelocate) { return 0; }     /* done above */

extern F(g_mmInitPool);
extern F(g_mmFreeTimer);

/* The three memory pools at the places they have on a Nintendo 64 with 8 MB. The original clears the memory up to
   "size of the memory + 0x80000000", which is not the end of the game's RAM here. */
F(g_mmInit)
{
    u32 end = N64(0x800D4370);
    for (u32 p = end; p < N64_RAM_END; p += 4) S32(p, 0);
    S8(N64(0x800B0A70), 0);
    g_mmInitPool(N64(0x8042C000), 0x3D4000, 400, 0, sp - 32, 0, 0);
    g_mmInitPool(N64(0x80245000), 0x1E7000, 800, 0, sp - 32, 0, 0);
    g_mmInitPool(end, N64(0x80119000) - end, 1200, 0, sp - 32, 0, 0);
    g_mmFreeTimer(2, 0, 0, 0, sp - 32, 0, 0);
    S16(N64(0x800B1798), 0);
    return 0;
}

/* The game's core as it lies in the ROM, with the addresses of the translated functions. It is copied to its place in the
   game's 8 MB at the start, so that the program file is one ordinary block for every loader. */
extern const u8 n64_core[], n64_core_end[];

void game_load_image(void)
{
    memcpy((void *)N64(0x80000400), n64_core, n64_core_end - n64_core);
}
