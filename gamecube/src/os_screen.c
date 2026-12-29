/* Text on the screen when the game cannot run. */
#include <gccore.h>
#include <tuxedo/sync.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "os.h"

static KMutex text_lock;        /* the library has only one place for text */

__attribute__((weak)) void audio_out_stop(void) {}

/* The game does not run (any more), so the picture can lie in its memory. */
#define PICTURE N64(0x80700000)

/* ---- Bars while the program starts ----
   One more for every step, written to the video hardware without the library. If the start stops somewhere, a photo of the
   TV shows where: after 1 the library starts, after 2 the game's memory is filled, after 3 our part of the system starts, after
   4 the game file is looked for (then there is text), after 5 GX starts, after 6 the memory card is read, after 7 the
   game's first files are read, after 8 the game starts, which wipes them away. */
#define VI ((vu16 *)0xCC002000)

void os_start_bar(int n)
{
    static const u32 colours[8] = { 0x4C554CFF, 0x952B9515, 0x1DFF1D6B, 0xE100E194, 0x69D469EA, 0xB2ABB200, 0xEB80EB80, 0x80808080 };
    vu32 *fb = MEM_K0_TO_K1(PICTURE);
    if (!(VI[1] & 1)) return;                   /* no picture yet */
    if (n == 1) {                               /* the loader's picture may lie where our program is now */
        u32 at = PICTURE & 0x3FFFFFF, top = (VI[14] & 0xFF) << 16 | VI[15], bottom = (VI[18] & 0xFF) << 16 | VI[19];
        if (VI[14] & 0x1000) top <<= 5;
        if (VI[18] & 0x1000) bottom <<= 5;
        u32 line = bottom - top;                /* the second field starts one line later */
        if (line > 0x1000) line = 0;
        DCInvalidateRange((void *)PICTURE, 0xC0000);
        for (int i = 0; i < 0xC0000 / 4; i++) fb[i] = 0x10801080;
        VI[14] = at >> 16; VI[15] = at & 0xFFFF;
        VI[18] = (at + line) >> 16; VI[19] = (at + line) & 0xFFFF;
    } else if (n > 4) {
        fb = VIDEO_GetNextFramebuffer();
        if (!fb) return;
        fb = (vu32 *)((u32)fb | 0xC0000000);    /* 0x80... or already 0xC0... */
    }
    fb += (40 + 24 * n) * 320;
    for (int i = 0; i < 12 * 320; i++) fb[i] = colours[n - 1];
}

/* The start code calls this first, when the processor is ready and before the variables are cleared. */
void __real___CheckARGV(void);
void __wrap___CheckARGV(void);
void __wrap___CheckARGV(void)
{
    os_start_bar(1);
    __real___CheckARGV();
}

static void show(const char *text)
{
    GXRModeObj *mode = VIDEO_GetPreferredMode(NULL);
    void *fb = MEM_K0_TO_K1(PICTURE);
    VIDEO_Configure(mode);
    DCInvalidateRange((void *)PICTURE, 0xA0000);
    VIDEO_ClearFrameBuffer(mode, fb, COLOR_BLACK);
    CON_Init(fb, 40, 40, mode->fbWidth - 80, mode->xfbHeight - 80, mode->fbWidth * VI_DISPLAY_PIX_SZ);
    printf("\n\n  Dinosaur Planet for the GameCube\n\n%s\n", text);
    fflush(stdout);
    VIDEO_SetNextFramebuffer(fb);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
}

void os_leave(void)
{
    audio_out_stop();
    VIDEO_SetBlack(TRUE);
    VIDEO_Flush();
    VIDEO_WaitVSync();
    exit(0);
}

void os_message_only(const char *text) { show(text); }

void os_message(const char *text)
{
    show(text);
    PAD_Init();
    for (;;) {
        KThreadSleepMs(20);
        PAD_ScanPads();
        if (SYS_ResetButtonDown()) os_leave();
        if ((PAD_ButtonsDown(0) | PAD_ButtonsDown(1) | PAD_ButtonsDown(2) | PAD_ButtonsDown(3)) & PAD_BUTTON_A) break;
    }
    printf("  ...\n");
}

/* A few words on the picture of the game while it has to wait; its next picture wipes them away. */
void os_notice(const char *text)
{
    GXRModeObj *mode = VIDEO_GetPreferredMode(NULL);
    u32 *fb = VIDEO_GetCurrentFramebuffer();
    SYS_Report("notice: %s\n", text);
    if (!fb) return;
    KMutexLock(&text_lock);
    fb = MEM_K0_TO_K1(fb);
    for (int i = 80 * mode->fbWidth / 2; i < 240 * mode->fbWidth / 2; i++) fb[i] = COLOR_BLACK;
    CON_Init(fb, 40, 80, mode->fbWidth - 80, 160, mode->fbWidth * VI_DISPLAY_PIX_SZ);
    printf("\n\n  %s", text);
    fflush(stdout);
    KMutexUnlock(&text_lock);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
}

/* A strip of text that stays on the pictures of the game for some seconds while it goes on. */
#define STRIP_W 640
#define STRIP_H 64
#define STRIP_Y 32
static u8 strip[STRIP_W * STRIP_H * 2] ATTRIBUTE_ALIGN(32);
static vu32 strip_until;

void os_warning(const char *text, int seconds)
{
    SYS_Report("warning: %s\n", text);
    strip_until = 0;
    KMutexLock(&text_lock);
    for (u32 i = 0; i < sizeof strip; i += 4) S32(strip + i, COLOR_BLACK);
    CON_Init(strip, 40, 0, STRIP_W - 80, STRIP_H, STRIP_W * VI_DISPLAY_PIX_SZ);
    printf("%s", text);
    fflush(stdout);
    KMutexUnlock(&text_lock);
    strip_until = (os_fields + seconds * 60) | 1;
}

/* Called with each picture before it goes to the TV */
void os_draw_warning(void *fb, u32 width)
{
    if (!strip_until || width < STRIP_W) return;
    if ((s32)(os_fields - strip_until) >= 0) {
        strip_until = 0;
        return;
    }
    u8 *to = (u8 *)fb + STRIP_Y * width * VI_DISPLAY_PIX_SZ;
    if (width == STRIP_W) memcpy(to, strip, sizeof strip);
    else for (u32 y = 0; y < STRIP_H; y++) memcpy(to + y * width * 2, strip + y * STRIP_W * 2, STRIP_W * 2);
    DCFlushRange(to, STRIP_H * width * VI_DISPLAY_PIX_SZ);
}

void os_fatal(const char *text)
{
    SYS_Report("fatal: %s\n", text);
    KThreadSetPrio(KThreadGetSelf(), 1);        /* nobody else runs from now on */
    audio_out_stop();
    show(text);
    printf("\n  Press the reset button to leave.\n");
    fflush(stdout);
    while (!SYS_ResetButtonDown()) ;
    os_leave();
    for (;;) ;
}
