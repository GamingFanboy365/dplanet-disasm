/* The pictures of the item buttons at the top right (DLL 1). The Nintendo 64 shows them as its group of C buttons, two of them in
   one picture. Here X, Y and Z stand in a row, each button under what it does: the bag, the spell book, the sidekick.

   tools/build.py makes the DLL call hud_drawWhole and hud_drawRects in place of the functions of the core. They know the group by
   its pictures, whose numbers in the list of the DLL are below; tools/controls.py draws new ones. */
#include <gccore.h>
#include "recomp.h"

extern u32 gp_1;
extern const u32 data_1, bss_1;
extern F(g_texDrawRectWhole);
extern F(g_texDrawRects);
extern F(g_objGetSidekick);
extern F(d001_hudCountItems) __attribute__((weak));     /* the names in the fixed version and in the one with the files of the E3 disc */
extern F(d001_hud_func_37A4) __attribute__((weak));

enum { BAG = 47, BOOK = 48, KYTE = 38, TRICKY = 43, X_BUTTON = 41, Y_BUTTON = 39, Z_BUTTON = 37, PAIR = 41 };
enum { X_PLACE = 232, Y_PLACE = 262, Z_PLACE = 292, ART_TOP = 18, BUTTON_MIDDLE = 55 };     /* the middle of each, in 320 x 240 */

static u32 e3(void) { return d001_hudCountItems ? 0 : 1; }     /* its data is 8 bytes later, its variables 16 */
static u32 texture(int i) { return L32(gp_1 + bss_1 + 0x5C8 + 16 * e3() + 4 * i); }
static u32 rects(int i) { return gp_1 + bss_1 + 0x6B8 + 16 * e3() + 24 * i; }

static void one(u32 list, int i, s32 x, s32 y, u32 alpha, u32 sp)
{
    for (int k = 0; k < 3; k++) S32(sp + 0x10 + 4 * k, 255);
    S32(sp + 0x1C, alpha);
    g_texDrawRects(list, rects(i), x, y, sp, 0, 0);
}

static void place(u32 list, int art, int button, s32 middle, u32 alpha, u32 sp)
{
    /* The middle of the round base of each picture is above the middle of the button: the strap of the bag and the like stand out. */
    if (art) one(list, art, middle - (art == BAG ? 10 : art == BOOK ? 14 : 13), art == BAG || art == BOOK ? ART_TOP : ART_TOP - 7, alpha, sp);
    one(list, button, middle - (button == Y_BUTTON ? 8 : 10), BUTTON_MIDDLE - (button == Y_BUTTON ? 8 : button == X_BUTTON ? 9 : 10), alpha, sp);
}

F(hud_drawWhole)
{
    u32 frame = sp - 64, alpha = L32(sp + 0x18);
    if (a1 == texture(BAG)) {
        place(a0, BAG, X_BUTTON, X_PLACE + a2 - 275, alpha, frame);
        return 0;
    }
    if (a1 != texture(KYTE) && a1 != texture(TRICKY) && a1 != texture(BOOK) && a1 != texture(PAIR))
        return g_texDrawRectWhole(a0, a1, a2, a3, sp, F12, F14);
    /* Spells or a sidekick with commands. For a sidekick alone the game took a picture of the book. */
    u32 spells = (e3() ? d001_hud_func_37A4 : d001_hudCountItems)(L32(gp_1 + data_1 + 0x950 + 8 * e3()), 0, 0, 0, frame, 0, 0);
    int face = a1 == texture(KYTE) ? KYTE : a1 == texture(TRICKY) ? TRICKY : 0;
    if (!face && !spells) {
        u32 o = g_objGetSidekick(0, 0, 0, 0, frame, 0, 0);
        if (o) face = L16S(o + 0x46) == 0x25 ? KYTE : TRICKY;
    }
    place(a0, spells ? BOOK : 0, Y_BUTTON, Y_PLACE + a2 - 245, alpha, frame);
    place(a0, face, Z_BUTTON, Z_PLACE + a2 - 245, alpha, frame);
    return 0;
}

F(hud_drawRects)            /* buttons without use */
{
    int i = a1 == rects(X_BUTTON) ? X_BUTTON : a1 == rects(Y_BUTTON) ? Y_BUTTON : a1 == rects(Z_BUTTON) ? Z_BUTTON : 0;
    if (!i) return g_texDrawRects(a0, a1, a2, a3, sp, F12, F14);
    place(a0, 0, i, a2 + (i == X_BUTTON ? X_PLACE - 274 : i == Y_BUTTON ? Y_PLACE - 246 : Z_PLACE - 252), L32(sp + 0x1C), sp - 64);
    return 0;
}
