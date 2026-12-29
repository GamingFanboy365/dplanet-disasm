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
