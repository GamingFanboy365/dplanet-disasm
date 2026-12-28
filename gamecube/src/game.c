/* Functions of the game's core that work differently on the GameCube. */
#include <gccore.h>
#include "recomp.h"

extern u32 *const dll_gp[];

void missing(const char *what)
{
    SYS_Report("not translated: %s\n", what);
}

/* "break" in the game's code: division by zero, or a stop of its own */
void game_break(void)
{
    SYS_Report("break at %p\n", __builtin_return_address(0));
}

/* Relocates a DLL (docs/dll_format.md). The code is part of our program, so only the pointers to it are set:
   each function in the image starts with the address of the translated one (tools/build.py).
   The code finds its data through gp_<number>; a DLL is never in memory twice. */
F(g_dllRelocate)
{
    u32 image = a0, code = image + L32(image), list = L32(image + 8), tab = L32(N64(0x800A7D20)), w;
    S32(image + 0x10, L32(image + 0x10) + code);
    S32(image + 0x14, L32(image + 0x14) + code);
    for (u32 i = 0; i < L16(image + 0xC); i++)
        S32(image + 0x1C + 4 * i, L32(image + 0x1C + 4 * i) + code);
    if (list == 0xFFFFFFFF) return 0;
    list += image;
    *dll_gp[L16(image + 0xE)] = list;
    for (; (w = L32(list)) != 0xFFFFFFFE; list += 4)
        S32(list, w >> 31 ? L32(tab + ((w & 0x7FFFFFFF) - 1) * 4) : w + code);
    while (L32(list) != 0xFFFFFFFD) list += 4;
    u32 data = image + L32(image + 4);
    for (list += 4; (w = L32(list)) != 0xFFFFFFFF; list += 4)
        S32(data + (w & ~3u), L32(data + (w & ~3u)) + data);
    return 0;
}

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
