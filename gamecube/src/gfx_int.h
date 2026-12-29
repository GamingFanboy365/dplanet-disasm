/* Shared by the parts of the graphics code; nobody else needs this. */
#ifndef GFX_INT_H
#define GFX_INT_H
#include <gccore.h>
#include <string.h>
#include "gfx.h"

#define EFB_W 640
#define EFB_H 480

/* address without segment -> pointer */
static inline u8 *gfx_ptr(u32 a)
{
    a &= 0x00FFFFFF;
    if (a < 0x00800000) a += 0x00800000;
    return (u8 *)(0x80000000u | a);
}

/* A vertex as GX gets it: 16 bytes, written with two stores. */
typedef union {
    struct { u8 mtx, texmtx; s16 x, y, z; u8 r, g, b, a; s16 s, t; };
    struct { u32 w0, w1, rgba, st; };
    f64 d[2];
} GfxVtx;

/* ---- State of the RDP (gfx_rdp.c) ---- */
typedef struct {
    u8 fmt, siz, pal, cms, cmt, masks, maskt, shifts, shiftt;
    u16 line, tmem, uls, ult, lrs, lrt;
} GfxTile;

enum { /* what has to be set up again before the next primitive */
    D_PROGRAM = 1,      /* combiner, blender, depth, alpha compare */
    D_CONST = 2,        /* colour registers */
    D_TEX = 4,          /* tiles, texture memory, texture on/off */
    D_VIEW = 8,         /* projection, viewport */
    D_SCISSOR = 16,
    D_CULL = 32,
    D_FOG = 64, D_ALL = 127
};

typedef struct {
    u32 dirty;
    u32 cc0, cc1;                       /* G_SETCOMBINE */
    u32 om0, om1;                       /* other modes, high and low word */
    u32 geo;                            /* geometry mode of the RSP */
    u32 prim, env, fog, blend, fill;    /* colours, RGBA */
    u8 lodfrac, minlod, k4, k5;
    u16 prim_depth;
    f32 za, zb;                 /* perspective: clip z = za * clip w + zb */
    int fog_mul, fog_off;       /* fog = z / w * mul + off, 0 to 255 */
    GfxTile tile[8];
    u8 tex_tile, tex_level, tex_on;     /* G_TEXTURE */
    u16 sc[4];                          /* scissor, 10.2 */
    u32 cimg, zimg, timg;               /* addresses without segment */
    u16 cimg_w, timg_w;
    u8 cimg_siz, timg_siz;
    f32 scale;                          /* pixels of the frame buffer in the GameCube per N64 pixel */
    f32 vp[6];                          /* viewport: x, y, z scale, x, y, z offset, in N64 pixels, z 0-1 */
    Mtx44 proj;                         /* GX projection for the triangles */
    u8 proj_type;
} GfxState;
extern GfxState G;

#define PNMTX_2D 57                     /* identity, for rectangles */

void rdp_init(void);
void rdp_begin(void);                   /* start of a list */
void rdp_end(void);                     /* everything is drawn: results for the CPU */
void rdp_target(u32 addr, int fmt, int siz, int width);
void rdp_setup(int rect);               /* before a primitive */
void rdp_fill_rect(u32 w0, u32 w1);
void rdp_tex_rect(u32 w0, u32 w1, u32 st, u32 dst, int flip);
void rdp_sync_aux(u32 lo, u32 hi);      /* small pictures drawn in this list are needed in RAM now */

/* ---- Picture on the TV (gfx_vi.c) ---- */
int gfx_frame(u32 colour_buffer, int width);    /* the list draws into this frame buffer; 1 if the size is another than before */
int gfx_wait(void);                     /* until GX has done all of its work; 0 if it hangs */
int gfx_pace(void);                     /* after every 48 KB of commands; 0 if GX hangs */
void gfx_start_picture(void);
void gfx_finish(void);                  /* copies it for the TV and waits until GX is done */

/* ---- Textures (gfx_tex.c) ---- */
void tex_init(void *cache, u32 size);
void tex_begin(void);
void tex_forget(void);                 /* other textures are in the maps of GX now */
void tex_load_block(int tile, u32 uls, u32 ult, u32 lrs, u32 dxt);
void tex_load_tile(int tile, u32 uls, u32 ult, u32 lrs, u32 lrt);
void tex_load_tlut(int tile, u32 uls, u32 ult, u32 lrs, u32 lrt);
/* makes the texture of a tile ready in a GX map; mips: tiles of smaller sizes behind it; returns 0 if there is none */
int tex_bind(int map, int tile, int mips, int linear, f32 *inv_w, f32 *inv_h);

#endif
