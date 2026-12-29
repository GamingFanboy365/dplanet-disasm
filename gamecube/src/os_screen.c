/* Text on the screen when the game cannot run. */
#include <gccore.h>
#include <stdio.h>
#include <stdlib.h>
#include "os.h"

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
    fb = MEM_K0_TO_K1(fb);
    for (int i = 80 * mode->fbWidth / 2; i < 240 * mode->fbWidth / 2; i++) fb[i] = COLOR_BLACK;
    CON_Init(fb, 40, 80, mode->fbWidth - 80, 160, mode->fbWidth * VI_DISPLAY_PIX_SZ);
    printf("\n\n  %s", text);
    fflush(stdout);
    VIDEO_SetBlack(FALSE);
    VIDEO_Flush();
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
