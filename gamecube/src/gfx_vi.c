/* Pictures on the TV: video mode, the two frame buffers, and ways for the CPU to look into a picture and to change it. */
#include <malloc.h>
#include "gfx_int.h"

#define FIFO_SIZE 0x40000
#define CACHE_SIZE 0x1A0000             /* textures: 1.6 MB */

static GXRModeObj *mode;
static struct { u32 addr; int width; void *xfb; } fb[2];    /* which picture of the game is in which frame buffer */
static int drawing = -1, showing = -1;

void gfx_init(void)
{
    /* VIDEO_Init has been called before. The game counts in fields of 1/60 s, so PAL sets get 60 Hz too. */
    mode = VIDEO_GetPreferredMode(NULL);
    if ((mode->viTVMode >> 2) == VI_PAL) mode = &TVEurgb60Hz480IntDf;
    for (int i = 0; i < 2; i++) {
        fb[i].xfb = SYS_AllocateFramebuffer(mode);
        fb[i].addr = 0xFFFFFFFF;
        VIDEO_ClearFrameBuffer(mode, MEM_K0_TO_K1(fb[i].xfb), COLOR_BLACK);
    }
    VIDEO_Configure(mode);
    VIDEO_SetNextFramebuffer(fb[0].xfb);
    VIDEO_Flush();

    void *fifo = memalign(32, FIFO_SIZE);
    memset(fifo, 0, FIFO_SIZE);
    GX_Init(fifo, FIFO_SIZE);
    GX_SetPixelFmt(GX_PF_RGB8_Z24, GX_ZC_LINEAR);
    GX_SetDispCopySrc(0, 0, EFB_W, EFB_H);
    GX_SetDispCopyDst(mode->fbWidth, mode->xfbHeight);
    GX_SetDispCopyYScale(GX_GetYScaleFactor(EFB_H, mode->xfbHeight));
    GX_SetFieldMode(mode->field_rendering, mode->viHeight == 2 * mode->xfbHeight ? GX_ENABLE : GX_DISABLE);
    GX_SetDispCopyGamma(GX_GM_1_0);
    GX_SetCopyClear((GXColor){ 0, 0, 0, 255 }, GX_MAX_Z24);
    GX_SetColorUpdate(GX_TRUE);
    GX_CopyDisp(fb[0].xfb, GX_TRUE);
    GX_DrawDone();

    void *cache = memalign(32, CACHE_SIZE);
    if (!cache) SYS_Report("gfx: no memory for textures\n");
    tex_init(cache, cache ? CACHE_SIZE : 0);
    rdp_init();
}

static int find(u32 a)
{
    a &= 0x7FFFFF;
    return fb[0].addr == a ? 0 : fb[1].addr == a ? 1 : -1;
}

void gfx_frame(u32 a, int width)
{
    int i = find(a);
    if (i < 0) {
        i = fb[0].addr == 0xFFFFFFFF ? 0 : showing == 0 ? 1 : 0;
        fb[i].addr = a & 0x7FFFFF;
    }
    if (fb[i].width != width) {
        fb[i].width = width;
        VIDEO_ClearFrameBuffer(mode, MEM_K0_TO_K1(fb[i].xfb), COLOR_BLACK);
    }
    drawing = i;
}

void gfx_finish(void)
{
    if (drawing >= 0) {
        GX_SetCopyFilter(mode->aa, mode->sample_pattern, GX_TRUE, mode->vfilter);
        GX_SetZMode(GX_TRUE, GX_ALWAYS, GX_TRUE);
        GX_SetColorUpdate(GX_TRUE);
        /* the picture stays: the menus of the game only draw what has changed */
        GX_CopyDisp(fb[drawing].xfb, GX_FALSE);
    }
    GX_DrawDone();
}

void gfx_swap(u32 a)
{
    int i = find(a);
    if (i < 0) return;
    showing = i;
    VIDEO_SetNextFramebuffer(fb[i].xfb);
}

void gfx_present(u32 a)
{
    gfx_swap(a);
    VIDEO_Flush();
}

void gfx_blank(int on)
{
    VIDEO_SetBlack(on);
    VIDEO_Flush();
}

/* ---- For the CPU of the game ---- */

static inline int clamp(int v) { return v < 0 ? 0 : v > 255 ? 255 : v; }

void gfx_to_ram(u32 a)
{
    int i = find(a);
    if (i < 0 || !fb[i].width) return;
    int w = fb[i].width, h = w * 3 / 4, k = EFB_W / w;
    u16 *out = (u16 *)gfx_ptr(a);
    const u8 *x = fb[i].xfb;
    DCInvalidateRange(fb[i].xfb, EFB_W * EFB_H * 2);
    for (int row = 0; row < h; row++, out += w) {
        const u8 *p = x + row * k * EFB_W * 2, *q = p + (k - 1) * EFB_W * 2;
        for (int n = 0; n < w; n++) {
            const u8 *c = p + (n * k & ~1) * 2;
            int y = k == 2 ? p[n * 4] + p[n * 4 + 2] + q[n * 4] + q[n * 4 + 2] : p[n * 2] * 4;
            int u = c[1] - 128, v = c[3] - 128;
            y = (y - 64) * 75;                          /* 1.164 / 4 * 256 */
            int r = clamp((y + 409 * v + 128) >> 8), g = clamp((y - 100 * u - 208 * v + 128) >> 8), b = clamp((y + 517 * u + 128) >> 8);
            out[n] = (r >> 3) << 11 | (g >> 3) << 6 | (b >> 3) << 1 | 1;
        }
    }
}

void gfx_from_ram(u32 a)
{
    int i = find(a);
    if (i < 0 || !fb[i].width) return;
    int w = fb[i].width, h = w * 3 / 4, k = EFB_W / w;
    const u16 *in = (const u16 *)gfx_ptr(a);
    for (int row = 0; row < h; row++, in += w) {
        u32 *p = (u32 *)((u8 *)fb[i].xfb + row * k * EFB_W * 2), *q = p + EFB_W / 2;
        for (int n = 0; n < EFB_W / 2; n++) {
            u32 c = in[k == 2 ? n : n * 2], d = in[k == 2 ? n : n * 2 + 1];
            int r = c >> 8 & 0xF8, g = c >> 3 & 0xF8, b = c << 2 & 0xF8, r2 = d >> 8 & 0xF8, g2 = d >> 3 & 0xF8, b2 = d << 2 & 0xF8;
            r |= r >> 5; g |= g >> 5; b |= b >> 5; r2 |= r2 >> 5; g2 |= g2 >> 5; b2 |= b2 >> 5;
            u32 y = (66 * r + 129 * g + 25 * b + 0x1080) >> 8, y2 = (66 * r2 + 129 * g2 + 25 * b2 + 0x1080) >> 8;
            u32 u = (-38 * r - 74 * g + 112 * b + 0x8080) >> 8, v = (112 * r - 94 * g - 18 * b + 0x8080) >> 8;
            p[n] = y << 24 | u << 16 | y2 << 8 | v;
        }
        if (k == 2) memcpy(q, p, EFB_W * 2);
    }
    DCFlushRange(fb[i].xfb, EFB_W * EFB_H * 2);
}

u32 gfx_depth(int x, int y)
{
    int k = drawing >= 0 && fb[drawing].width ? EFB_W / fb[drawing].width : 2;
    u32 z;
    x *= k; y *= k;
    if (x < 0 || y < 0 || x >= EFB_W || y >= EFB_H) return 0;
    GX_PeekZ(x, y, &z);
    return (z & 0xFFFFFF) >> 6;
}
