/* The interpreter for the display lists: does the work of the RSP code F3DEX2 2.08.
   GX transforms and clips. The CPU multiplies the matrices, works out light, fog and texture coordinates of the vertices,
   and hands over the triangles. */
#include <math.h>
#include <ogc/lwp_watchdog.h>
#include "gfx_int.h"

enum { G_ZBUFFER = 1, G_SHADE = 4, G_CULL_FRONT = 0x200, G_CULL_BACK = 0x400, G_FOG = 0x10000, G_LIGHTING = 0x20000,
       G_TEXTURE_GEN = 0x40000, G_TEXTURE_GEN_LINEAR = 0x80000, G_SMOOTH = 0x200000 };

GfxStats gfx_stats;

#define MV_DEPTH 18
#define SLOTS 17                        /* position matrices in GX: rows 0-27 and 36-54, the texture matrices lie between */
#define SLOT_ROW(i) ((i) < 10 ? (i) * 3 : 36 + ((i) - 10) * 3)

typedef struct { f32 m[4][4]; } M4;

static struct {
    M4 mv[MV_DEPTH], p;
    M4 whole;                           /* model, view and projection at once, given by G_MV_MATRIX until the next G_MTX */
    u8 forced;
    int sp;
    u8 mv_dirty, light_dirty;
    int slot;                           /* of the current matrix */
    f32 row[SLOTS][4][4];               /* clip w, z, x and y of a vertex for each matrix in GX */
    f32 clip_ratio;
    u8 out[64] ATTRIBUTE_ALIGN(4);      /* behind which sides of the picture the loaded vertices are, 1 = near */
    u16 scale_s, scale_t;
    u8 num_lights;
    struct { s8 dir[3]; u8 col[3]; f32 l[3], c[3]; } light[10]; /* 0, 1: look-at x and y, then the lights, the last is ambient */
    u8 vslot[64];
    u32 half1, half2;
    u32 seg[16];
    GfxVtx v[64] ATTRIBUTE_ALIGN(32);
} R;

static inline u32 seg_addr(u32 a) { return (R.seg[a >> 24 & 15] + a) & 0x00FFFFFF; }

static inline u8 to_u8(f32 v) { s32 i = v; return i < 0 ? 0 : i > 255 ? 255 : i; }

/* ---- Matrices ---- */

static void read_matrix(M4 *d, const u8 *p)
{
    const s16 *hi = (const s16 *)p;
    const u16 *lo = (const u16 *)(p + 32);
    f32 *f = &d->m[0][0];
    for (int i = 0; i < 16; i++) f[i] = (f32)((s32)hi[i] << 16 | lo[i]) * (1.0f / 65536.0f);
}

static void multiply(M4 *d, const M4 *a, const M4 *b)
{
    M4 r;
    for (int i = 0; i < 4; i++)
        for (int j = 0; j < 4; j++)
            r.m[i][j] = a->m[i][0] * b->m[0][j] + a->m[i][1] * b->m[1][j] + a->m[i][2] * b->m[2][j] + a->m[i][3] * b->m[3][j];
    *d = r;
}

/* The game puts view and projection into one matrix. GX wants a matrix of its own for each vertex group and a projection
   of a fixed form. So the first gives (clip x, clip y, -clip w) and the second makes the depth out of w:
   for every perspective, z = za * w + zb. Without perspective w is constant and z goes through as it is. */
static void set_projection(const M4 *p)
{
    const f32 (*m)[4] = p->m;
    f32 ww = m[0][3] * m[0][3] + m[1][3] * m[1][3] + m[2][3] * m[2][3];
    memset(G.proj, 0, sizeof G.proj);
    G.proj[0][0] = G.proj[1][1] = 1;
    if (ww > 1e-8f) {
        G.za = (m[0][2] * m[0][3] + m[1][2] * m[1][3] + m[2][2] * m[2][3]) / ww;
        G.zb = m[3][2] - G.za * m[3][3];
        G.proj_type = GX_PERSPECTIVE;
        G.proj[2][2] = (1 - G.za) * 0.5f;       /* GX: -1 at the near, 0 at the far plane; the N64 has -1 to 1 */
        G.proj[2][3] = G.zb * 0.5f;
        G.proj[3][2] = -1;
    } else {
        G.proj_type = GX_ORTHOGRAPHIC;
        G.proj[2][2] = -0.5f;
        G.proj[2][3] = -0.5f;
        G.proj[3][3] = 1;
    }
    G.dirty |= D_VIEW;
}

static void update_matrix(void)
{
    static const M4 unit = { { { 1, 0, 0, 0 }, { 0, 1, 0, 0 }, { 0, 0, 1, 0 }, { 0, 0, 0, 1 } } };
    const M4 *a = R.forced ? &unit : &R.mv[R.sp];
    const f32 (*p)[4] = R.forced ? R.whole.m : R.p.m;
    static Mtx out ATTRIBUTE_ALIGN(32);
    int tries = SLOTS;
    /* the next place in GX that no loaded vertex uses */
    do {
        R.slot = R.slot + 1 == SLOTS ? 0 : R.slot + 1;
        int row = SLOT_ROW(R.slot), i;
        for (i = 0; i < 32 && R.v[i].mtx != row; i++);
        if (i == 32) break;
    } while (--tries);
    f32 w[4], z[4], ow = 1;
    int persp = G.proj_type == GX_PERSPECTIVE;
    if (!persp && p[3][3] != 0) ow = 1 / p[3][3];
    for (int i = 0; i < 4; i++) {
        f32 a0 = a->m[i][0], a1 = a->m[i][1], a2 = a->m[i][2], a3 = a->m[i][3];
        out[0][i] = (a0 * p[0][0] + a1 * p[1][0] + a2 * p[2][0] + a3 * p[3][0]) * ow;
        out[1][i] = (a0 * p[0][1] + a1 * p[1][1] + a2 * p[2][1] + a3 * p[3][1]) * ow;
        z[i] = a0 * p[0][2] + a1 * p[1][2] + a2 * p[2][2] + a3 * p[3][2];
        w[i] = a0 * p[0][3] + a1 * p[1][3] + a2 * p[2][3] + a3 * p[3][3];
        out[2][i] = persp ? -w[i] : -z[i] * ow;
        R.row[R.slot][2][i] = out[0][i];
        R.row[R.slot][3][i] = out[1][i];
        R.row[R.slot][0][i] = w[i];
        R.row[R.slot][1][i] = z[i];
    }
    GX_LoadPosMtxImm(out, SLOT_ROW(R.slot));
    gfx_stats.matrices++;
    R.mv_dirty = 0;
}

/* ---- Light ---- */

static void update_lights(void)
{
    const M4 *a = &R.mv[R.sp];
    for (int i = 0; i < R.num_lights + 2; i++) {
        f32 x = R.light[i].dir[0], y = R.light[i].dir[1], z = R.light[i].dir[2], l[3], n = 0;
        if (i < 2 && !(R.light[i].dir[0] | R.light[i].dir[1] | R.light[i].dir[2])) { x = i == 0; y = i == 1; }
        for (int k = 0; k < 3; k++) {
            l[k] = a->m[k][0] * x + a->m[k][1] * y + a->m[k][2] * z;
            n += l[k] * l[k];
        }
        n = n > 0 ? 1.0f / (127.0f * sqrtf(n)) : 0;     /* normals are bytes, 127 = 1 */
        for (int k = 0; k < 3; k++) R.light[i].l[k] = l[k] * n;
    }
    for (int i = 2; i < R.num_lights + 3; i++)
        for (int k = 0; k < 3; k++) R.light[i].c[k] = R.light[i].col[k];
    R.light_dirty = 0;
}

static void light_vertex(GfxVtx *v, const s8 *n)
{
    f32 x = n[0], y = n[1], z = n[2];
    f32 r = R.light[R.num_lights + 2].c[0], g = R.light[R.num_lights + 2].c[1], b = R.light[R.num_lights + 2].c[2];
    for (int i = 2; i < R.num_lights + 2; i++) {
        f32 d = x * R.light[i].l[0] + y * R.light[i].l[1] + z * R.light[i].l[2];
        if (d <= 0) continue;
        r += d * R.light[i].c[0];
        g += d * R.light[i].c[1];
        b += d * R.light[i].c[2];
    }
    v->r = to_u8(r);
    v->g = to_u8(g);
    v->b = to_u8(b);
    if (G.geo & G_TEXTURE_GEN) {
        f32 s = x * R.light[0].l[0] + y * R.light[0].l[1] + z * R.light[0].l[2];
        f32 t = x * R.light[1].l[0] + y * R.light[1].l[1] + z * R.light[1].l[2];
        if (G.geo & G_TEXTURE_GEN_LINEAR) {
            s = s > 1 ? 1 : s < -1 ? -1 : s;
            t = t > 1 ? 1 : t < -1 ? -1 : t;
            s = 1 - acosf(s) * (2 / 3.14159265f);
            t = 1 - acosf(t) * (2 / 3.14159265f);
        }
        v->s = (s32)((s + 1) * 16383.0f) * R.scale_s >> 16;
        v->t = (s32)((t + 1) * 16383.0f) * R.scale_t >> 16;
    }
}

/* ---- Vertices ---- */

static void load_vertices(u32 w0, u32 w1)
{
    int n = w0 >> 12 & 0xFF, at = (w0 >> 1 & 0x7F) - n;
    const u8 *p = gfx_ptr(seg_addr(w1));
    if (at < 0 || at + n > 64) return;
    if (R.mv_dirty) update_matrix();
    if (R.light_dirty && G.geo & G_LIGHTING) update_lights();
    gfx_stats.vertices += n;

    GfxVtx *v = &R.v[at];
    u32 head = (u32)SLOT_ROW(R.slot) * 0x01010000, lit = G.geo & G_LIGHTING, ss = R.scale_s, st = R.scale_t;
    for (int i = 0; i < n; i++, v++, p += 16) {
        const u32 *q = (const u32 *)p;
        R.vslot[at + i] = R.slot;
        v->w0 = head | q[0] >> 16;
        v->w1 = q[0] << 16 | q[1] >> 16;
        v->rgba = q[3];
        if (ss == 0xFFFF && st == 0xFFFF) v->st = q[2];
        else {
            v->s = (s32)(s16)(q[2] >> 16) * (s32)ss >> 16;
            v->t = (s32)(s16)q[2] * (s32)st >> 16;
        }
        if (lit) light_vertex(v, (const s8 *)p + 12);
    }
    v -= n;
    if (G.proj_type != GX_PERSPECTIVE) { memset(&R.out[at], 0, n); return; }
    const f32 (*c)[4] = R.row[R.slot];
    for (int i = 0; i < n; i++, v++) {
        f32 x = v->x, y = v->y, z = v->z;
        f32 cw = (x * c[0][0] + y * c[0][1] + z * c[0][2] + c[0][3]), cz = x * c[1][0] + y * c[1][1] + z * c[1][2] + c[1][3];
        f32 cx = x * c[2][0] + y * c[2][1] + z * c[2][2] + c[2][3], cy = x * c[3][0] + y * c[3][1] + z * c[3][2] + c[3][3];
        u32 o = (cz < -cw) | (cx < -cw) << 1 | (cx > cw) << 2 | (cy < -cw) << 3 | (cy > cw) << 4;
        R.out[at + i] = o;
    }
}

/* clip coordinates of a loaded vertex, for the few commands that ask for them */
static void clip_position(int i, f32 *z, f32 *w)
{
    const GfxVtx *v = &R.v[i & 63];
    const f32 (*r)[4] = R.row[R.vslot[i & 63]];
    *w = v->x * r[0][0] + v->y * r[0][1] + v->z * r[0][2] + r[0][3];
    *z = v->x * r[1][0] + v->y * r[1][1] + v->z * r[1][2] + r[1][3];
}

/* G_CULLDL: only the near and the far plane are tested here; more is only a matter of speed */
static int all_outside(int from, int to)
{
    int out = 3;
    for (int i = from; i <= to && out; i++) {
        f32 z, w;
        clip_position(i, &z, &w);
        out &= (z < -w ? 1 : 0) | (z > w ? 2 : 0);
    }
    return out;
}

static void modify_vertex(u32 w0, u32 w1)
{
    GfxVtx *v = &R.v[(w0 & 0xFFFF) >> 1 & 63];
    switch (w0 >> 16 & 0xFF) {
    case 0x10: v->rgba = w1; break;
    case 0x14: v->st = w1; break;
    }
}

/* ---- Triangles ---- */

static inline void send(const GfxVtx *v)
{
    volatile f64 *pipe = (volatile f64 *)wgPipe;
    *pipe = v->d[0];
    *pipe = v->d[1];
}

/* Triangles that reach beyond the picture. The RSP cuts them off at the near plane and at `clip_ratio` times the size of the
   picture, and the RDP draws the rest. GX would cut them too, but elsewhere, and that can be seen: colours run in a straight
   line over the picture from corner to corner, without regard to the depth, so a corner in another place changes them. The
   clouds over the camera came out much too bright. So triangles with more than one colour are cut here, in the way of the N64. */
typedef struct { f32 x, y, z, w, c[4], s, t; } ClipVtx;

static void clip_vertex(ClipVtx *d, const GfxVtx *v)
{
    const f32 (*m)[4] = R.row[R.vslot[v - R.v]];
    f32 x = v->x, y = v->y, z = v->z;
    d->w = x * m[0][0] + y * m[0][1] + z * m[0][2] + m[0][3];
    d->z = x * m[1][0] + y * m[1][1] + z * m[1][2] + m[1][3];
    d->x = x * m[2][0] + y * m[2][1] + z * m[2][2] + m[2][3];
    d->y = x * m[3][0] + y * m[3][1] + z * m[3][2] + m[3][3];
    for (int i = 0; i < 4; i++) d->c[i] = v->rgba >> (24 - 8 * i) & 0xFF;
    d->s = v->s;
    d->t = v->t;
}

/* Cuts a polygon at one side of the picture, `ratio` times as far out as the edge (plane 1 to 4), or at the near plane (0).
   `flat` says how the colours of the new corners come about: in space, as the RSP does it, or along the line in the picture,
   as they would come out there without the cut. */
static int clip_polygon(ClipVtx *to, const ClipVtx *from, int n, int plane, f32 ratio, int flat)
{
    int m = 0;
    f32 d[12], sign = plane & 1 ? 1 : -1;
    for (int i = 0; i < n; i++)
        d[i] = plane ? from[i].w * ratio + sign * (plane < 3 ? from[i].x : from[i].y) : from[i].w + from[i].z;
    for (int i = 0; i < n; i++) {
        int h = i ? i - 1 : n - 1;      /* from the last corner to the first, as the RSP goes: the order decides how the rest is divided */
        const ClipVtx *p = &from[h], *q = &from[i];
        if ((d[h] >= 0) == (d[i] >= 0)) { if (d[i] >= 0) to[m++] = *q; continue; }
        f32 k = d[h] / (d[h] - d[i]), kc = k;
        ClipVtx *v = &to[m++];
        v->x = p->x + k * (q->x - p->x);
        v->y = p->y + k * (q->y - p->y);
        v->z = p->z + k * (q->z - p->z);
        v->w = p->w + k * (q->w - p->w);
        v->s = p->s + k * (q->s - p->s);
        v->t = p->t + k * (q->t - p->t);
        if (flat && v->w > 0) kc = k * q->w / v->w;
        for (int c = 0; c < 4; c++) v->c[c] = p->c[c] + kc * (q->c[c] - p->c[c]);
        if (d[i] >= 0) to[m++] = *q;
    }
    return m;
}

static void draw_clipped(const GfxVtx *a, const GfxVtx *b, const GfxVtx *c)
{
    ClipVtx whole[2][12], part[2][12];
    int n = 3, side = 0;
    clip_vertex(&whole[0][0], a);
    clip_vertex(&whole[0][1], b);
    clip_vertex(&whole[0][2], c);
    for (int plane = 0; plane < 5 && n >= 3; plane++, side ^= 1) n = clip_polygon(whole[side ^ 1], whole[side], n, plane, R.clip_ratio, 0);
    /* what is left is a fan of triangles around the last corner; of each one the part in the picture */
    for (int k = 0; k + 2 < n; k++) {
        int m = 3, s = 0;
        part[0][0] = whole[side][n - 1];
        part[0][1] = whole[side][k];
        part[0][2] = whole[side][k + 1];
        for (int plane = 1; plane < 5 && m >= 3; plane++, s ^= 1) m = clip_polygon(part[s ^ 1], part[s], m, plane, 1, 1);
        if (m < 3) continue;
        GX_Begin(GX_TRIANGLEFAN, GX_VTXFMT2, m);
        for (int i = 0; i < m; i++) {
            const ClipVtx *v = &part[s][i];
            wgPipe->U16 = PNMTX_2D << 8 | PNMTX_2D;
            wgPipe->F32 = v->x;
            wgPipe->F32 = v->y;
            wgPipe->F32 = -v->w;
            for (int j = 0; j < 4; j++) wgPipe->U8 = to_u8(v->c[j] + 0.5f);
            wgPipe->S16 = v->s;
            wgPipe->S16 = v->t;
        }
    }
}

/* Draws a row of triangles of which some have to be clipped, in their order. */
static void draw_mixed(const u32 *pc, const u32 *e)
{
#define I(k, s) (pc[k] >> (s) & 0x7E) >> 1
    const GfxVtx *run[128][3];
    int n = 0;
    for (;; pc += 2) {
        for (int k = 0; k < 2; k++) {
            const GfxVtx *a = 0, *b = 0, *c = 0;
            int cut = 0;
            if (pc < e) {
                if (k && pc[0] >> 24 == 5) continue;
                u32 i = I(k, 16), j = I(k, 8), l = I(k, 0);
                a = &R.v[i & 63]; b = &R.v[j & 63]; c = &R.v[l & 63];
                if (R.out[i & 63] & R.out[j & 63] & R.out[l & 63]) continue;        /* nothing of it can be seen */
                cut = (R.out[i & 63] | R.out[j & 63] | R.out[l & 63]) && G.geo & G_SMOOTH && (a->rgba != b->rgba || a->rgba != c->rgba);
            }
            if (n && (!a || cut || n == 128)) {
                GX_Begin(GX_TRIANGLES, GX_VTXFMT0, n * 3);
                for (int q = 0; q < n; q++) {
                    if (G.geo & G_SMOOTH) { send(run[q][0]); send(run[q][1]); send(run[q][2]); }
                    else {
                        GfxVtx t[2] = { *run[q][1], *run[q][2] };
                        t[0].rgba = t[1].rgba = run[q][0]->rgba;
                        send(run[q][0]); send(&t[0]); send(&t[1]);
                    }
                }
                n = 0;
            }
            if (!a) return;
            if (cut) draw_clipped(a, b, c);
            else { run[n][0] = a; run[n][1] = b; run[n][2] = c; n++; }
        }
    }
#undef I
}

/* Draws all triangles from here on that follow each other without another command. */
static const u32 *draw_triangles(const u32 *pc)
{
    const u32 *e = pc;
    int n = 0;
    for (;;) {
        u32 op = *e >> 24;
        if (op == 5) n += 3;
        else if (op == 6 || op == 7) n += 6;
        else break;
        e += 2;
        if (n > 60000) break;
    }
    gfx_stats.triangles += n / 3;
    if ((G.geo & (G_CULL_FRONT | G_CULL_BACK)) == (G_CULL_FRONT | G_CULL_BACK)) return e;
    if (G.dirty) rdp_setup(0);
    u32 cut = 0;
    for (int i = 0; i < 16; i++) cut |= ((const u32 __attribute__((may_alias)) *)R.out)[i];
    if (cut) { draw_mixed(pc, e); return e; }
    GX_Begin(GX_TRIANGLES, GX_VTXFMT0, n);
    const u8 *base = (const u8 *)R.v;
#define V(w, s) ((const GfxVtx *)(base + (((w) >> (s) & 0x7E) << 3)))
    if (G.geo & G_SMOOTH) {
        for (; pc < e; pc += 2) {
            u32 a = pc[0], b = pc[1];
            send(V(a, 16)); send(V(a, 8)); send(V(a, 0));
            if (a >> 24 != 5) { send(V(b, 16)); send(V(b, 8)); send(V(b, 0)); }
        }
    } else {
        for (; pc < e; pc += 2)
            for (int k = 0; k < (pc[0] >> 24 == 5 ? 1 : 2); k++) {
                GfxVtx t[3] = { *V(pc[k], 16), *V(pc[k], 8), *V(pc[k], 0) };
                t[1].rgba = t[2].rgba = t[0].rgba;
                send(&t[0]); send(&t[1]); send(&t[2]);
            }
    }
#undef V
    return e;
}

/* ---- Smaller commands ---- */

static void move_word(u32 w0, u32 w1)
{
    u32 off = w0 & 0xFFFF;
    switch (w0 >> 16 & 0xFF) {
    case 0x02: R.num_lights = w1 / 24 > 7 ? 7 : w1 / 24; R.light_dirty = 1; break;
    case 0x04: if (off == 4) R.clip_ratio = (s16)w1 > 0 ? (s16)w1 : 1; break;
    case 0x06: R.seg[off >> 2 & 15] = w1 & 0x00FFFFFF; break;
    case 0x08: G.fog_mul = (s16)(w1 >> 16); G.fog_off = (s16)w1; G.dirty |= D_FOG; break;
    case 0x0A: {
        int i = off / 24 + 2;
        if (i < 10 && off % 24 == 0) {
            R.light[i].col[0] = w1 >> 24; R.light[i].col[1] = w1 >> 16; R.light[i].col[2] = w1 >> 8;
            R.light_dirty = 1;
        }
        break;
    }
    }
}

static void move_mem(u32 w0, u32 w1)
{
    const u8 *p = gfx_ptr(seg_addr(w1));
    int off = (w0 >> 8 & 0xFF) * 8;
    switch (w0 & 0xFF) {
    case 8: {
        const s16 *v = (const s16 *)p;
        G.vp[0] = v[0] * 0.25f; G.vp[1] = v[1] * 0.25f; G.vp[2] = v[2] / 1024.0f;
        G.vp[3] = v[4] * 0.25f; G.vp[4] = v[5] * 0.25f; G.vp[5] = v[6] / 1024.0f;
        G.dirty |= D_VIEW;
        break;
    }
    case 10: {
        int i = off / 24;
        if (i >= 10) break;
        memcpy(R.light[i].col, p, 3);
        memcpy(R.light[i].dir, p + 8, 3);
        R.light_dirty = 1;
        break;
    }
    case 14:
        read_matrix(&R.whole, p);
        R.forced = R.mv_dirty = 1;
        set_projection(&R.whole);
        break;
    }
}

static void set_matrix(u32 w0, u32 w1)
{
    const u8 *p = gfx_ptr(seg_addr(w1));
    M4 t;
    if (w0 & 4) {
        if (w0 & 2) read_matrix(&R.p, p);
        else { read_matrix(&t, p); multiply(&R.p, &t, &R.p); }
        R.forced = 1;                   /* so that it is worked out below */
    } else {
        if (!(w0 & 1) && R.sp + 1 < MV_DEPTH) { R.mv[R.sp + 1] = R.mv[R.sp]; R.sp++; }
        if (w0 & 2) read_matrix(&R.mv[R.sp], p);
        else { read_matrix(&t, p); multiply(&R.mv[R.sp], &t, &R.mv[R.sp]); }
        R.light_dirty = 1;
    }
    if (R.forced) { R.forced = 0; set_projection(&R.p); }
    R.mv_dirty = 1;
}

static void set_other_mode(u32 *word, u32 w0, u32 w1)
{
    int len = (w0 & 0xFF) + 1, shift = 32 - (w0 >> 8 & 0xFF) - len;
    u32 mask = (len >= 32 ? 0xFFFFFFFF : (1u << len) - 1) << (shift & 31);
    u32 v = (*word & ~mask) | (w1 & mask);
    if (v == *word) return;
    *word = v;
    G.dirty |= D_SCISSOR;
    G.dirty |= D_PROGRAM | D_TEX;
}

static void set_tile(u32 w0, u32 w1)
{
    GfxTile *t = &G.tile[w1 >> 24 & 7];
    t->fmt = w0 >> 21 & 7; t->siz = w0 >> 19 & 3; t->line = w0 >> 9 & 0x1FF; t->tmem = w0 & 0x1FF;
    t->pal = w1 >> 20 & 15;
    t->cmt = w1 >> 18 & 3; t->maskt = w1 >> 14 & 15; t->shiftt = w1 >> 10 & 15;
    t->cms = w1 >> 8 & 3; t->masks = w1 >> 4 & 15; t->shifts = w1 & 15;
    G.dirty |= D_TEX;
}

#define SET(field, value, flag) do { u32 v_ = (value); if (G.field != v_) { G.field = v_; G.dirty |= (flag); } } while (0)

static void run(const u32 *pc)
{
    const u32 *stack[32];
    int depth = 0;
    u32 count = 0, sent = 0;
    for (;;) {
        u32 w0 = pc[0], w1 = pc[1];
        pc += 2;
        if (++count > 200000) { SYS_Report("gfx: list without an end\n"); break; }
        switch (w0 >> 24) {
        case 0x01: load_vertices(w0, w1); break;
        case 0x02: modify_vertex(w0, w1); break;
        case 0x03:
            if (all_outside((w0 & 0xFFFF) >> 1, (w1 & 0xFFFF) >> 1)) { if (!depth) goto end; pc = stack[--depth]; }
            break;
        case 0x04: {
            f32 z, w;
            clip_position((w0 & 0xFFF) >> 1, &z, &w);
            z = w > 0 ? (z / w * G.vp[2] + G.vp[5]) * (1024.0f * 32 * 65536) : 0;
            if (z <= (f32)w1) pc = (const u32 *)gfx_ptr(seg_addr(R.half1));
            break;
        }
        case 0x05: case 0x06: case 0x07: pc = draw_triangles(pc - 2); break;

        case 0xD7:
            R.scale_s = w1 >> 16; R.scale_t = w1;
            G.tex_level = w0 >> 11 & 7; G.tex_tile = w0 >> 8 & 7; G.tex_on = (w0 >> 1 & 0x7F) != 0;
            G.dirty |= D_TEX | D_PROGRAM;
            break;
        case 0xD8:
            R.sp -= w1 >> 6;
            if (R.sp < 0) R.sp = 0;
            R.mv_dirty = R.light_dirty = 1;
            break;
        case 0xD9: {
            u32 v = (G.geo & w0 & 0x00FFFFFF) | w1, d = v ^ G.geo;
            G.geo = v;
            if (d & (G_CULL_FRONT | G_CULL_BACK)) G.dirty |= D_CULL;
            if (d & (G_ZBUFFER | G_FOG)) G.dirty |= D_PROGRAM;
            break;
        }
        case 0xDA: set_matrix(w0, w1); break;
        case 0xDB: move_word(w0, w1); break;
        case 0xDC: move_mem(w0, w1); break;
        case 0xDE:
            if (!(w0 >> 16 & 0xFF)) { if (depth == 32) goto end; stack[depth++] = pc; }
            pc = (const u32 *)gfx_ptr(seg_addr(w1));
            break;
        case 0xDF:
            if (!depth) goto end;
            pc = stack[--depth];
            break;
        case 0xE1: R.half1 = w1; break;
        case 0xF1: R.half2 = w1; break;
        case 0xE2: set_other_mode(&G.om1, w0, w1); break;
        case 0xE3: set_other_mode(&G.om0, w0, w1); break;
        case 0xEF:
            if (((G.om0 ^ w0) & 0xFFFFFF) || G.om1 != w1) {
                if ((G.om0 ^ w0) & 0x200000) G.dirty |= D_SCISSOR;
                G.om0 = w0 & 0xFFFFFF; G.om1 = w1;
                G.dirty |= D_PROGRAM | D_TEX;
            }
            break;
        case 0xE4: case 0xE5: {
            /* the two halves of the texture coordinates follow as RDPHALF_1 and RDPHALF_2 */
            u32 st = pc[1], dst = pc[3];
            pc += 4;
            rdp_tex_rect(w0, w1, st, dst, w0 >> 24 == 0xE5);
            break;
        }
        case 0xED: {
            u16 s[4] = { w0 >> 12 & 0xFFF, w0 & 0xFFF, w1 >> 12 & 0xFFF, w1 & 0xFFF };
            if (memcmp(s, G.sc, sizeof s)) { memcpy(G.sc, s, sizeof s); G.dirty |= D_SCISSOR; }
            break;
        }
        case 0xEE: SET(prim_depth, w1 >> 16, D_VIEW); break;
        case 0xF0: tex_load_tlut(w1 >> 24 & 7, w0 >> 12 & 0xFFF, w0 & 0xFFF, w1 >> 12 & 0xFFF, w1 & 0xFFF); break;
        case 0xF2: {
            GfxTile *t = &G.tile[w1 >> 24 & 7];
            t->uls = w0 >> 12 & 0xFFF; t->ult = w0 & 0xFFF; t->lrs = w1 >> 12 & 0xFFF; t->lrt = w1 & 0xFFF;
            G.dirty |= D_TEX;
            break;
        }
        case 0xF3: tex_load_block(w1 >> 24 & 7, w0 >> 12 & 0xFFF, w0 & 0xFFF, w1 >> 12 & 0xFFF, w1 & 0xFFF); break;
        case 0xF4: tex_load_tile(w1 >> 24 & 7, w0 >> 12 & 0xFFF, w0 & 0xFFF, w1 >> 12 & 0xFFF, w1 & 0xFFF); break;
        case 0xF5: set_tile(w0, w1); break;
        case 0xF6: rdp_fill_rect(w0, w1); break;
        case 0xF7: G.fill = w1; break;
        case 0xF8: SET(fog, w1, D_CONST | D_FOG); break;
        case 0xF9: SET(blend, w1, D_CONST | D_PROGRAM); break;
        case 0xFA: SET(prim, w1, D_CONST); SET(lodfrac, w0 & 0xFF, D_CONST); break;
        case 0xFB: SET(env, w1, D_CONST); break;
        case 0xFC:
            if (G.cc0 != (w0 & 0xFFFFFF) || G.cc1 != w1) { G.cc0 = w0 & 0xFFFFFF; G.cc1 = w1; G.dirty |= D_PROGRAM | D_TEX; }
            break;
        case 0xFD: G.timg = seg_addr(w1); G.timg_siz = w0 >> 19 & 3; G.timg_w = (w0 & 0xFFF) + 1; break;
        case 0xFE: G.zimg = seg_addr(w1); break;
        case 0xFF: rdp_target(seg_addr(w1), w0 >> 21 & 7, w0 >> 19 & 3, (w0 & 0xFFF) + 1); break;
        }
        /* a triangle has 48 bytes, everything else has about 40 for each command */
        if (gfx_stats.triangles * 48 + count * 40 - sent > 0xC000) {
            sent = gfx_stats.triangles * 48 + count * 40;
            gfx_stats.commands = count;
            if (!gfx_pace()) break;
        }
    }
end:
    gfx_stats.commands = count;
}

void gfx_run(u32 list)
{
    u64 t0 = gettime(), t1;
    u32 frames = gfx_stats.frames;
    memset(&gfx_stats, 0, sizeof gfx_stats);
    gfx_stats.frames = frames + 1;
    GX_SetCurrentGXThread();            /* the one that has to wait when the command buffer is full */
    memset(R.seg, 0, sizeof R.seg);
    memset(R.out, 0, sizeof R.out);
    R.clip_ratio = 2;
    memset(R.v, 0xFF, sizeof R.v);      /* no matrix of an old list is in use */
    R.sp = 0;
    R.mv_dirty = R.light_dirty = 1;
    R.forced = 0;
    R.scale_s = R.scale_t = 0xFFFF;
    G.geo = 0;
    rdp_begin();
    tex_begin();
    run((const u32 *)gfx_ptr(list));
    t1 = gettime();
    rdp_end();
    gfx_stats.us_cpu = ticks_to_microsecs(t1 - t0);
    gfx_stats.us_total = ticks_to_microsecs(gettime() - t0);
#ifdef GFX_TRACE
    static u32 n, cpu, all, most;
    cpu += gfx_stats.us_cpu; all += gfx_stats.us_total;
    if (gfx_stats.us_total > most) most = gfx_stats.us_total;
    if (++n == 60) {
        SYS_Report("gfx: list %u us, with GX %u, most %u; %u triangles, %u textures, %u decoded\n", (unsigned)(cpu / n), (unsigned)(all / n), (unsigned)most,
                   (unsigned)gfx_stats.triangles, (unsigned)gfx_stats.textures, (unsigned)gfx_stats.decoded);
        n = cpu = all = most = 0;
    }
#endif
}
