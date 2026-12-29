/* Changes to the menus.

   The page CONTROL of the options (DLL 65) shows the controller with labels. tools/controls.py draws another picture and
   changes the texts; here the texts get their places, in the numbers of its list and of its lines.

   The chosen line of all lists (DLL 74) went from tan to gold and back, which is hard to see on brown paper. */
#include <gccore.h>
#include "recomp.h"

extern u32 gp_65, gp_74;
extern const u32 data_65, bss_74;
extern F(d065_menuOptionsOpenMain);
extern F(d065_menuOptionsOpenLayout_game);
extern F(d074_picmenuDraw_game);
extern F(g_fontSetWindowTextColour);
extern F(g_fontSetWindowFont);
extern F(g_fontAddText);

static const s16 places[27][2] = {
    { 478, 212 }, { 478, 296 }, { 384, 385 }, { 40, 52 }, { 285, 336 }, { 14, 122 }, { 340, 52 },   /* A, B, C stick, L, Start, stick, R */
    { 478, 108 }, { 478, 160 }, { 96, 385 }, { 478, 56 },                                          /* Y, X, control pad, Z */
    { 96, 405 }, { 480, 180 }, { 480, 76 }, { 480, 128 }, { 480, 232 }, { 480, 248 }, { 480, 264 },  /* Head Cam to Attack */
    { 480, 316 }, { 480, 332 }, { 480, 348 }, { 384, 405 }, { 40, 72 }, { 14, 142 }, { 14, 158 }, { 285, 356 }, { 340, 72 },
};

F(d065_menuOptionsOpenLayout)
{
    u32 at = gp_65 + data_65 + 0x7A0;
    if (L32(at) == 0x01D600C4)          /* the first place of the Nintendo 64 */
        for (int i = 0; i < 27; i++) S16(at + 4 * i, places[i][0]), S16(at + 4 * i + 2, places[i][1]);
    return d065_menuOptionsOpenLayout_game(a0, a1, a2, a3, sp, F12, F14);
}

/* CONTROL in the list of pages leads to that page at once (0), and the page back to the list (1). In between was a page with
   VIEW LAYOUT and the way the L button works: tap, hold or, as it is set from the start, both. */
F(d065_menuOptionsOpenControl)
{
    return a0 ? d065_menuOptionsOpenMain(0, 0, 0, 0, sp, 0, 0) : d065_menuOptionsOpenLayout(0, 0, 0, 0, sp, 0, 0);
}

#define LIST (gp_74 + bss_74)           /* bss_0 of DLL 74: the lines, 60 bytes each */
#define CHOSEN (LIST + 0x972)           /* s16 red, green, blue of the chosen line */
#define PULSE (LIST + 0x964)            /* s16: 0 the usual colour, 255 that of the chosen line */

static const u8 navy[3] = { 0, 0, 128 }, shine[3] = { 150, 200, 255 }, on_title[3] = { 110, 230, 255 };       /* the title is over a dark sea */

/* Another text at the place of a line, over the usual one: order 0 is drawn last */
static void shine_on(u32 line, u32 flags, u32 font, const u8 *c, s32 opacity, s32 x, s32 y, u32 sp)
{
    S32(sp + 0x10, 255), S32(sp + 0x14, opacity);
    g_fontSetWindowTextColour(1, c[0], c[1], c[2], sp, 0, 0);
    g_fontSetWindowFont(1, font, 0, 0, sp, 0, 0);
    S32(sp + 0x10, 0), S32(sp + 0x14, flags & 2 ? 4 : 0);
    g_fontAddText(1, L16S(line + 4) + x, L16S(line + 6) + y, L32(line), sp, 0, 0);
}

F(d074_picmenuDraw)
{
    u32 line = LIST + 60 * L8S(LIST + 0x961);
    s32 pulse = L16S(PULSE), much = 190 + pulse * 65 / 255;
    int now = L8S(LIST + 0x962) > 0 && !(L16(line + 0x16) & 0x1040) && (L8S(line + 0x38) || L16(line + 0x16) & 0x200);     /* drawn this time */
    if (L8S(line + 0x1E) != -1) line = LIST + 60 * L8S(line + 0x1E);            /* the choice shown there */
    u32 flags = L16(line + 0x16);
    int title = (flags & 2) && !L8(line + 0x18);
    const u8 *c = title ? on_title : navy;
    for (int i = 0; i < 3; i++) S16(CHOSEN + 2 * i, c[i]);
    if (now && !title)                  /* navy alone is as dark as the signs: it becomes the edge of light letters */
        for (int i = 0; i < 2; i++) {
            if (L8(line + 0x18)) shine_on(line, flags, L8(line + 0x19), shine, L16S(LIST + 0x966), 0, 0, sp - 64);
            else shine_on(line, flags, 0, shine, L16S(LIST + 0x966), 1, i, sp - 64);
        }
    S16(PULSE, title ? much : 255);     /* it still pulses, but no longer down to the usual colour */
    S16(line + 0x16, flags | 0x80);     /* on the signs the letters are pictures in gold: in one colour here, too */
    u32 r = d074_picmenuDraw_game(a0, a1, a2, a3, sp, F12, F14);
    S16(line + 0x16, flags);
    S16(PULSE, pulse);
    return r;
}
