/* Pictures on the TV: video mode, the two frame buffers, and ways for the CPU to look into a picture and to change it. */
#include <malloc.h>
#include <ogc/lwp_watchdog.h>
#include <tuxedo/tick.h>
#include <tuxedo/thread.h>
#include "os.h"
#include "gfx_int.h"

#define FIFO_SIZE 0x40000
#define CACHE_SIZE 0x1A0000             /* textures: 1.6 MB */

static GXRModeObj *mode;
static struct { u32 addr; int width; void *xfb; } fb[2];    /* which picture of the game is in which frame buffer */
static int drawing = -1, showing = -1;

/* ---- Waiting for GX, but not for ever ---- */
static KThrQueue wait_queue;
static vu8 gx_done, gx_late;

static void on_done(void) { gx_done = 1; KThrQueueUnblockAllByValue(&wait_queue, 1); }
static void on_late(KTickTask *t) { (void)t; gx_late = 1; KThrQueueUnblockAllByValue(&wait_queue, 1); }

static void *fifo;
static u16 token;                      /* parts of lists given to GX */

/* Each of our three textures (two of the game, one for fog) has its own part of the texture memory. The library hands out
   eight parts in turn, so that both textures of a triangle can end up in the same one. */
static GXTexRegion *region(GXTexObj *o, u8 map)
{
    static GXTexRegion r[8];
    (void)o;
    GX_InitTexCacheRegion(&r[map & 7], GX_FALSE, (map & 7) << 16, GX_TEXCACHE_32K, 0x80000 + ((map & 7) << 16), GX_TEXCACHE_32K);
    return &r[map & 7];
}

/* What never changes, but is sent again for every picture, so that a lost command cannot spoil all that follow */
void gfx_start_picture(void)
{
    GX_SetPixelFmt(GX_PF_RGB8_Z24, GX_ZC_LINEAR);
    GX_SetDispCopySrc(0, 0, EFB_W, EFB_H);
    GX_SetDispCopyDst(mode->fbWidth, mode->xfbHeight);
    GX_SetDispCopyYScale(GX_GetYScaleFactor(EFB_H, mode->xfbHeight));
    GX_SetFieldMode(mode->field_rendering, mode->viHeight == 2 * mode->xfbHeight ? GX_ENABLE : GX_DISABLE);
    GX_SetDispCopyGamma(GX_GM_1_0);
}

static void start_gx(void)
{
    GX_Init(fifo, FIFO_SIZE);
    GX_SetTexRegionCallback(region);
    GX_SetDrawDoneCallback(on_done);
    gfx_start_picture();
    token = 0;
    GX_SetDrawSync(0);
}

static void hang(void)
{
    static u32 hangs;
    u8 over, under, read_idle, idle, brk;
    GX_GetGPStatus(&over, &under, &read_idle, &idle, &brk);
    SYS_Report("gfx: GX hangs (%u), picture %u, command %u: over %d under %d read idle %d idle %d break %d\n", (unsigned)++hangs,
               (unsigned)gfx_stats.frames, (unsigned)gfx_stats.commands, over, under, read_idle, idle, brk);
    GX_AbortFrame();
    start_gx();                         /* the rest of this picture is lost, the next one starts anew */
}

int gfx_wait(void)
{
    static KTickTask timer;
    gx_done = gx_late = 0;
    GX_SetDrawDone();
    KTickTaskStart(&timer, on_late, PPCMsToTicks(1000), 0);
    u32 irq = PPCIrqLockByMsr();
    while (!gx_done && !gx_late) KThrQueueBlock(&wait_queue, 1);
    PPCIrqUnlockByMsr(irq);
    KTickTaskStop(&timer);
    if (gx_done) return 1;

    hang();
    return 0;
}

/* Keeps the CPU at most three parts of the list ahead of GX. The command buffer never gets full that way: the library would stop
   this thread then, without a time limit. */
int gfx_pace(void)
{
    u64 start = gettime();
    GX_SetDrawSync(++token);
    while ((s16)(token - 2 - GX_GetDrawSync()) > 0) {
        if (gettime() - start > PPCMsToTicks(1000)) { hang(); return 0; }
        KThreadSleepUs(100);
    }
    return 1;
}

void gfx_init(void)
{
    /* VIDEO_Init has been called before. The game counts in fields of 1/60 s, so PAL sets get 60 Hz too. */
    mode = VIDEO_GetPreferredMode(NULL);
    if ((mode->viTVMode >> 2) == VI_PAL) mode = &TVEurgb60Hz480IntDf;
    for (int i = 0; i < 2; i++) {
        fb[i].xfb = SYS_AllocateFramebuffer(mode);
        fb[i].addr = 0xFFFFFFFF;
        DCInvalidateRange(fb[i].xfb, EFB_W * EFB_H * 2);
        VIDEO_ClearFrameBuffer(mode, MEM_K0_TO_K1(fb[i].xfb), COLOR_BLACK);
    }
    VIDEO_Configure(mode);
    VIDEO_SetNextFramebuffer(fb[0].xfb);
    VIDEO_Flush();

    fifo = memalign(32, FIFO_SIZE);
    memset(fifo, 0, FIFO_SIZE);
    DCFlushRange(fifo, FIFO_SIZE);
    start_gx();
    /* The memory of GX holds anything after power on: one copy that clears it, to a picture that is not on the TV */
    GX_SetCopyClear((GXColor){ 0, 0, 0, 255 }, GX_MAX_Z24);
    GX_SetZMode(GX_TRUE, GX_ALWAYS, GX_TRUE);
    GX_SetColorUpdate(GX_TRUE);
    GX_CopyDisp(fb[1].xfb, GX_TRUE);
    gfx_wait();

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

int gfx_frame(u32 a, int width)
{
    static int last_width;
    int i = find(a), other = width != last_width;
    if (i < 0) {
        i = fb[0].addr == 0xFFFFFFFF ? 0 : showing == 0 ? 1 : 0;
        fb[i].addr = a & 0x7FFFFF;
    }
    fb[i].width = last_width = width;
    drawing = i;
    return other;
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
    gfx_wait();
    if (drawing >= 0) os_draw_warning(fb[drawing].xfb, mode->fbWidth);
}

void gfx_swap(u32 a)
{
    int i = find(a);
    if (i < 0) return;
    showing = i;
    os_start_step(0);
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

void gfx_mix(u32 to, u32 from)
{
    int i = find(to), j = find(from);
    if (i < 0 || j < 0 || i == j) return;
    u32 *p = fb[i].xfb;
    const u32 *q = fb[j].xfb;
    DCInvalidateRange(p, EFB_W * EFB_H * 2);
    DCInvalidateRange(fb[j].xfb, EFB_W * EFB_H * 2);
    for (int n = 0; n < EFB_W * EFB_H / 2; n++) p[n] = (p[n] & q[n]) + (((p[n] ^ q[n]) & 0xFEFEFEFE) >> 1);
    DCFlushRange(p, EFB_W * EFB_H * 2);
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
