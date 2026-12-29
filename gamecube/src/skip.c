/* Start skips a scene, if the makers allowed it for that scene: 29 have the mark, the opening of a new game among them. On the
   Nintendo 64 the L button does it, at once, and nothing says so. Here the first press only shows how for five seconds, and a
   second press in that time skips.

   The game's own way (DLL 3, animseqUpdateActor) fades out, carries out everything the rest of the scene would have done and ends
   it. tools/build.py makes the DLL ask skip_pressed for the buttons. */
#include <gccore.h>
#include "recomp.h"

extern F(g_joyGetPressed);
extern F(g_joyMaskButtons);
extern F(g_menuClearBounds);
extern F(g_menuChange);
extern F(g_fontLoad);
extern F(g_fontUnload);
extern F(g_fontSetWindowFont);
extern F(g_fontSetWindowTextColour);
extern F(g_fontDrawTextAt);
extern F(d003_animseqCheckButton_game);

enum { N_START = 0x1000, N_L = 0x20, FONT = 1, SHOWN = 300, FADING = 150 };    /* DinoSubtitleFont1; 1/60 s */
#define MENU L32(0x808A7D54)             /* the DLL of the menu that is open */
#define EXPORT(dll, n) CALL(L32(L32(dll) + 4 * (n)))
#define TIME LF(0x8088C958)             /* length of the last picture in 1/60 s */

static int allowed, in_condition, skip, loaded;     /* allowed: a scene that can be skipped played in this picture */
static f32 left;                                    /* how long the notice still stays */
static f32 fading;                                  /* since a skip: the game does not ask for buttons then */

/* Conditions inside a scene ask for buttons, too. */
F(d003_animseqCheckButton)
{
    in_condition++;
    u32 r = d003_animseqCheckButton_game(a0, a1, a2, a3, sp, F12, F14);
    in_condition--;
    return r;
}

F(skip_pressed)             /* asked by every actor of the scene */
{
    u32 pressed = g_joyGetPressed(a0, a1, a2, a3, sp, F12, F14);
    if (in_condition) return pressed;
    allowed = 1;
    return skip ? pressed | N_L : pressed;
}

F(g_menuControl)            /* once for each picture, before the scenes */
{
    int now = allowed;
    allowed = skip = 0;
    if (left > 0) left -= TIME;
    if (fading > 0) {               /* a third press would open the pause menu on a black picture */
        fading -= TIME;
        left = 0;
        g_joyMaskButtons(0, N_START, 0, 0, sp, 0, 0);
    } else if (!now) left = 0;
    else if (g_joyGetPressed(0, 0, 0, 0, sp, 0, 0) & N_START) {
        skip = left > 0;
        left = skip ? 0 : SHOWN;
        fading = skip ? FADING : 0;
        g_joyMaskButtons(0, N_START, 0, 0, sp, 0, 0);       /* or the game would open the pause menu */
    }
    if (loaded != (left > 0)) {
        loaded = !loaded;
        (loaded ? g_fontLoad : g_fontUnload)(FONT, 0, 0, 0, sp, 0, 0);
    }
    /* from here as in the game */
    g_menuClearBounds(0, 0, 0, 0, sp, 0, 0);
    u32 r = MENU ? EXPORT(MENU, 1)(0, 0, 0, 0, sp, 0, 0) : 0;
    g_menuChange(0, 0, 0, 0, sp, 0, 0);
    return r;
}

static void text(u32 list, s32 x, s32 y, u32 r, u32 g, u32 b, u32 alpha, u32 string, u32 sp)
{
    S32(sp + 0x10, alpha);
    S32(sp + 0x14, 255);
    g_fontSetWindowTextColour(0, r, g, b, sp, 0, 0);
    S32(sp + 0x10, string);
    S32(sp + 0x14, 4);                  /* x is the middle */
    g_fontDrawTextAt(list, 0, x, y, sp, 0, 0);
}

F(g_menuDraw)               /* the last thing drawn */
{
    static const char notice[] = "Start - Skip cutscene";
    if (MENU) EXPORT(MENU, 3)(a0, a1, a2, a3, sp, 0, 0);
    if (left > 0 && loaded) {
        u32 frame = sp - 0x60, string = sp - 0x30, list = L32(a0), alpha = left < 20 ? left * 12 : 255;
        for (int i = 0; i < sizeof notice; i++) S8(string + i, notice[i]);
        S32(list, 0xED000000);          /* the whole screen: scenes only draw between their black bars */
        S32(list + 4, 320 * 4 << 12 | 240 * 4);
        S32(a0, list + 8);
        g_fontSetWindowFont(0, FONT, 0, 0, frame, 0, 0);
        SF(L32(0x808A7D38) + 0x20, 0);  /* the space between letters: the game sets it for the other windows only */
        text(a0, 161, 19, 255, 176, 72, alpha, string, frame);      /* twice, as the letters are thin */
        text(a0, 160, 19, 255, 255, 255, alpha, string, frame);
    }
    return 0;
}
