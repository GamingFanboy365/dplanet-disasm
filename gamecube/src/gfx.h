/* Pictures: runs the display lists of the game (RSP code F3DEX2 2.08 and the RDP behind it) with GX.
   Addresses are those of the game: K0 or "physical", p & 0x00FFFFFF, plus 0x00800000 if that is below the game's RAM. */
#ifndef GFX_H
#define GFX_H
#include <gctypes.h>

void gfx_init(void);              /* video mode, GX, memory (about 3.3 MB of the heap) */
void gfx_run(u32 list);           /* draws one display list; returns when the picture is finished */
void gfx_present(u32 colour_buffer); /* osViSwapBuffer: from the next field on the TV shows this picture */
void gfx_swap(u32 colour_buffer); /* the same, without the VIDEO_Flush */
void gfx_blank(int on);           /* osViBlack */

/* For code of the game that looks into the picture with the CPU: */
void gfx_to_ram(u32 colour_buffer);   /* writes the finished picture into the N64 frame buffer (RGBA16) */
void gfx_from_ram(u32 colour_buffer); /* the other way: shows what the CPU changed there */
void gfx_mix(u32 to, u32 from);         /* makes `to` the average of both */
u32 gfx_depth(int x, int y);          /* depth at a place of the last picture, 18 bits like in the RDP; x, y in N64 pixels */

typedef struct {
    u32 frames, commands, triangles, vertices, matrices, programs, textures, decoded, hashed_bytes, evictions;
    u32 us_cpu, us_total;             /* time in the interpreter, and until GX was done */
} GfxStats;
extern GfxStats gfx_stats;            /* of the last list */
#endif
