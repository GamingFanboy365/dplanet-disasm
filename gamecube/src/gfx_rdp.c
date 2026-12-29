/* The RDP: colour combiner -> TEV stages, blender, depth, rectangles, and pictures drawn into other memory than the frame buffer. */
#include <malloc.h>
#include "gfx_int.h"

GfxState G;

/* ---- Colour combiner ----
   Each cycle of the RDP is (A - B) * C + D for colour and alpha. A TEV stage is D +- (A * (1 - C) + B * C). Most settings
   of the game fit into one stage; the others are split, with registers 1 and 2 in between. A stage reads one texture and
   one constant colour, so a second one is fetched by a stage before it. */
enum { O_ZERO, O_ONE, O_HALF, O_COMB, O_COMBA, O_T0, O_T1, O_T0A, O_T1A, O_RAMP, O_SHADE, O_SHADEA, O_ENV, O_ENVA, O_TMP1, O_TMP2,
       O_PRIM, O_PRIMA, O_FOG, O_FOGA, O_LODF, O_PLODF, O_K4, O_K5 };   /* the constants of GX are the ones from O_PRIM on */
#define TEX_OF(o) ((o) == O_T0 || (o) == O_T0A ? 0 : (o) == O_T1 || (o) == O_T1A ? 1 : (o) == O_RAMP ? 2 : -1)   /* O_RAMP: fog as alpha */

typedef struct { u8 in[4], sub, out, clamp; } Op;    /* in: a, b, c, d */
typedef struct {
    u8 cin[4], ain[4];
    u8 csub, asub, cout, aout, cclamp, aclamp;
    s8 tex;
    u8 kc, ka, ras;
} Stage;

typedef struct Program {
    u32 key[5];
    struct Program *next;
    u8 stages, tex_used;            /* bit 0: tile, bit 1: tile + 1, bit 2: fog */
    u8 blend, src, dst;             /* GX blending */
    u8 z_on, z_func, z_write, decal;
    u8 alpha_test, alpha_ref;       /* 0 none, 1 against alpha_ref, 2 against the blend colour */
    u8 fog;                         /* the fog of GX does the first cycle of the blender */
    u8 fog_is_blend;                /* the blender uses the blend colour as a source: it takes the place of the fog colour */
    Stage stage[12];
} Program;

#define PROGRAMS 192
static Program programs[PROGRAMS], *prog_hash[64], *now;
static int prog_n;

static u8 cc_in(int o)
{
    static const u8 t[] = { GX_CC_ZERO, GX_CC_ONE, GX_CC_HALF, GX_CC_CPREV, GX_CC_APREV, GX_CC_TEXC, GX_CC_TEXC, GX_CC_TEXA, GX_CC_TEXA, GX_CC_TEXA,
                            GX_CC_RASC, GX_CC_RASA, GX_CC_C0, GX_CC_A0, GX_CC_C1, GX_CC_C2 };
    return o >= O_PRIM ? GX_CC_KONST : t[o];
}

static u8 ca_in(int o)
{
    static const u8 t[] = { GX_CA_ZERO, GX_CA_KONST, GX_CA_KONST, GX_CA_APREV, GX_CA_APREV, GX_CA_TEXA, GX_CA_TEXA, GX_CA_TEXA, GX_CA_TEXA, GX_CA_TEXA,
                            GX_CA_RASA, GX_CA_RASA, GX_CA_A0, GX_CA_A0, GX_CA_A1, GX_CA_A2 };
    return o >= O_PRIM ? GX_CA_KONST : t[o];
}

static u8 konst_colour(int o)
{
    static const u8 t[] = { GX_TEV_KCSEL_K0, GX_TEV_KCSEL_K0_A, GX_TEV_KCSEL_K2, GX_TEV_KCSEL_K2_A, GX_TEV_KCSEL_K3_A, GX_TEV_KCSEL_K3_R,
                            GX_TEV_KCSEL_K3_G, GX_TEV_KCSEL_K3_B };
    return t[o - O_PRIM];
}

static u8 konst_alpha(int o)
{
    static const u8 t[] = { GX_TEV_KASEL_K0_A, GX_TEV_KASEL_K0_A, GX_TEV_KASEL_K2_A, GX_TEV_KASEL_K2_A, GX_TEV_KASEL_K3_A, GX_TEV_KASEL_K3_R,
                            GX_TEV_KASEL_K3_G, GX_TEV_KASEL_K3_B };
    return o == O_ONE ? GX_TEV_KASEL_1 : o == O_HALF ? GX_TEV_KASEL_1_2 : t[o - O_PRIM];
}

static int is_konst(int o, int alpha) { return o >= O_PRIM || (alpha && (o == O_ONE || o == O_HALF)); }

/* adds an operation; operands that do not fit into one stage are fetched before */
static void add_op(Op *list, int *n, int alpha, int a, int b, int c, int d, int sub, int out, int clamp)
{
    Op op = { { a, b, c, d }, sub, out, clamp };
    int tmp = O_TMP1;
    for (int kind = 0; kind < 2; kind++) {      /* textures, then constants */
        int first = -1;
        for (int i = 0; i < 4; i++) {
            int o = op.in[i], id = kind ? is_konst(o, alpha) ? alpha ? konst_alpha(o) : konst_colour(o) : -1 : TEX_OF(o);
            if (id < 0) continue;
            if (first < 0) { first = id; continue; }
            if (id == first) continue;
            Op get = { { O_ZERO, O_ZERO, O_ZERO, o }, 0, tmp, 0 };
            list[(*n)++] = get;
            for (int j = i; j < 4; j++) if (op.in[j] == o) op.in[j] = tmp;
            tmp = O_TMP2;
        }
    }
    list[(*n)++] = op;
}

static void add_cycle(Op *list, int *n, int alpha, int a, int b, int c, int d)
{
    if (c == O_ZERO || a == b) {
        if (d != O_COMB) add_op(list, n, alpha, O_ZERO, O_ZERO, O_ZERO, d, 0, O_COMB, 1);
    } else if (b == O_ZERO) add_op(list, n, alpha, O_ZERO, a, c, d, 0, O_COMB, 1);
    else if (b == d) add_op(list, n, alpha, b, a, c, O_ZERO, 0, O_COMB, 1);
    else if (a == O_ZERO) add_op(list, n, alpha, O_ZERO, b, c, d, 1, O_COMB, 1);
    else if (a == O_ONE && d == O_ZERO) add_op(list, n, alpha, O_ZERO, b, c, c, 1, O_COMB, 1);
    else {
        add_op(list, n, alpha, O_ZERO, a, c, d, 0, O_TMP2, 0);
        add_op(list, n, alpha, O_ZERO, b, c, O_TMP2, 1, O_COMB, 1);
    }
}

static int op_tex(const Op *o)
{
    for (int i = 0; i < 4; i++) if (TEX_OF(o->in[i]) >= 0) return TEX_OF(o->in[i]);
    return -1;
}

static u8 op_out(const Op *o) { return o->out == O_COMB ? GX_TEVPREV : o->out == O_TMP1 ? GX_TEVREG1 : GX_TEVREG2; }

/* puts the operations for colour and alpha side by side into stages */
static void add_stages(Program *p, const Op *col, int nc, const Op *alp, int na)
{
    int i = 0, j = 0;
    while ((i < nc || j < na) && p->stages < 12) {
        const Op *c = i < nc ? &col[i] : NULL, *a = j < na ? &alp[j] : NULL;
        if (c && a) {
            int tc = op_tex(c), ta = op_tex(a);
            if (tc >= 0 && ta >= 0 && tc != ta) a = NULL;
            else if (a->out == O_COMB)      /* the old alpha must stay as long as a later colour stage reads it */
                for (int k = i + 1; k < nc; k++)
                    for (int m = 0; m < 4; m++) if (col[k].in[m] == O_COMBA) a = NULL;
        }
        if (a == NULL && c == NULL) break;
        Stage *s = &p->stage[p->stages++];
        memset(s, 0, sizeof *s);
        s->tex = -1;
        memset(s->cin, GX_CC_ZERO, 4);
        memset(s->ain, GX_CA_ZERO, 4);
        s->cin[3] = GX_CC_CPREV;
        s->ain[3] = GX_CA_APREV;
        s->cout = s->aout = GX_TEVPREV;
        s->kc = GX_TEV_KCSEL_1;
        s->ka = GX_TEV_KASEL_1;
        if (c) {
            for (int k = 0; k < 4; k++) {
                int o = c->in[k];
                s->cin[k] = cc_in(o);
                if (is_konst(o, 0)) s->kc = konst_colour(o);
                if (o == O_SHADE || o == O_SHADEA) s->ras = 1;
            }
            s->csub = c->sub; s->cclamp = c->clamp; s->cout = op_out(c);
            s->tex = op_tex(c);
            i++;
        }
        if (a) {
            for (int k = 0; k < 4; k++) {
                int o = a->in[k];
                s->ain[k] = ca_in(o);
                if (is_konst(o, 1)) s->ka = konst_alpha(o);
                if (o == O_SHADE || o == O_SHADEA) s->ras = 1;
            }
            s->asub = a->sub; s->aclamp = a->clamp; s->aout = op_out(a);
            if (op_tex(a) >= 0) s->tex = op_tex(a);
            j++;
        }
        if (s->tex >= 0) p->tex_used |= 1 << s->tex;
    }
}

/* the numbers in the combiner command; `second`: in the second cycle the two textures have changed places */
static int fix(int o, int second, int first_of_two, int mip, int fog)
{
    if (first_of_two && (o == O_COMB || o == O_COMBA)) return O_ZERO;
    if (o == fog) return O_RAMP;        /* with fog on, the vertices have it in place of alpha */
    if (second) o = o == O_T0 ? O_T1 : o == O_T1 ? O_T0 : o == O_T0A ? O_T1A : o == O_T1A ? O_T0A : o;
    if (mip) o = o == O_T1 ? O_T0 : o == O_T1A ? O_T0A : o;     /* GX mixes the sizes of a texture by itself */
    return o;
}

static void combiner(Program *p, u32 w0, u32 w1, int cycles, int mip, int fog)
{
    static const u8 ca[16] = { O_COMB, O_T0, O_T1, O_PRIM, O_SHADE, O_ENV, O_ONE, O_HALF };
    static const u8 cb[16] = { O_COMB, O_T0, O_T1, O_PRIM, O_SHADE, O_ENV, O_ZERO, O_K4 };
    static const u8 cd[8] = { O_COMB, O_T0, O_T1, O_PRIM, O_SHADE, O_ENV, O_ONE, O_ZERO };
    static const u8 cc[32] = { O_COMB, O_T0, O_T1, O_PRIM, O_SHADE, O_ENV, O_ZERO, O_COMBA, O_T0A, O_T1A, O_PRIMA, O_SHADEA, O_ENVA, O_LODF, O_PLODF, O_K5 };
    static const u8 aa[8] = { O_COMB, O_T0, O_T1, O_PRIM, O_SHADE, O_ENV, O_ONE, O_ZERO };
    static const u8 ac[8] = { O_LODF, O_T0, O_T1, O_PRIM, O_SHADE, O_ENV, O_PLODF, O_ZERO };
    for (int cyc = 2 - cycles; cyc < 2; cyc++) {
        int two = cycles == 2 && cyc, one = cycles == 1 || !cyc, x[8];
        if (!cyc) {
            x[0] = ca[w0 >> 20 & 15]; x[1] = cb[w1 >> 28]; x[2] = cc[w0 >> 15 & 31]; x[3] = cd[w1 >> 15 & 7];
            x[4] = aa[w0 >> 12 & 7]; x[5] = aa[w1 >> 12 & 7]; x[6] = ac[w0 >> 9 & 7]; x[7] = aa[w1 >> 9 & 7];
        } else {
            x[0] = ca[w0 >> 5 & 15]; x[1] = cb[w1 >> 24 & 15]; x[2] = cc[w0 & 31]; x[3] = cd[w1 >> 6 & 7];
            x[4] = aa[w1 >> 21 & 7]; x[5] = aa[w1 >> 3 & 7]; x[6] = ac[w1 >> 18 & 7]; x[7] = aa[w1 & 7];
        }
        for (int i = 0; i < 8; i++) x[i] = fix(x[i], two, one, mip, !fog ? -1 : i < 4 ? O_SHADEA : O_SHADE);
        Op col[8], alp[8];
        int nc = 0, na = 0;
        add_cycle(col, &nc, 0, x[0], x[1], x[2], x[3]);
        add_cycle(alp, &na, 1, x[4], x[5], x[6], x[7]);
        add_stages(p, col, nc, alp, na);
    }
}

/* ---- Blender ---- */
enum { AA_EN = 8, Z_CMP = 0x10, Z_UPD = 0x20, IM_RD = 0x40, CVG_X_ALPHA = 0x1000, ALPHA_CVG = 0x2000, FORCE_BL = 0x4000 };

static void blender(Program *p, u32 low, int cycles, int fog)
{
    u32 m = low;
    /* P * A + M * B; P, M: 0 pixel, 1 memory, 2 blend colour, 3 fog colour; A: pixel, fog, shade alpha, 0; B: 1 - A, memory alpha, 1, 0 */
    Op op;
    int shade_a = fog ? O_RAMP : O_SHADEA;
    if (cycles == 2) {
        int P = m >> 30, A = m >> 26 & 3, M = m >> 22 & 3, B = m >> 18 & 3;
        int pc = P == 3 || P == 2 ? O_FOG : O_COMB, mc = M == 3 || M == 2 ? O_FOG : O_COMB;
        if ((P == 2 && A != 3) || (M == 2 && B != 3)) p->fog_is_blend = 1;
        int a = A == 0 ? O_COMBA : A == 1 ? O_FOGA : A == 2 ? shade_a : O_ZERO, n = 0;
        if (fog && P == 3 && A == 2 && M == 0 && B == 0) p->fog = 1;    /* the usual fog */
        else if (P != 1 && M != 1 && B == 0 && pc != mc) {
            Op l[4];
            add_op(l, &n, 0, mc, pc, a, O_ZERO, 0, O_COMB, 1);
            add_stages(p, l, n, NULL, 0);
        } else if (P != 1 && M != 1 && B == 2) {        /* P * A + M */
            Op l[4];
            if (a != O_ZERO) add_op(l, &n, 0, O_ZERO, pc, a, mc, 0, O_COMB, 1);
            else if (mc == O_FOG) add_op(l, &n, 0, O_ZERO, O_ZERO, O_ZERO, mc, 0, O_COMB, 1);
            add_stages(p, l, n, NULL, 0);
        }
        m <<= 2;
    }
    int P = m >> 30, A = m >> 26 & 3, M = m >> 22 & 3, B = m >> 18 & 3;
    int n = 0;
    if ((P & 2) && !(A == 3 && B == 2)) {               /* the colour of the pixel is a constant */
        if (P == 2) p->fog_is_blend = 1;
        add_op(&op, &n, 0, O_ZERO, O_ZERO, O_ZERO, O_FOG, 0, O_COMB, 0);
        add_stages(p, &op, n, NULL, 0);
    }
    p->blend = GX_BM_NONE;
    p->src = GX_BL_ONE; p->dst = GX_BL_ZERO;
    if (M == 1 && low & FORCE_BL && !(P == 1)) {
        p->blend = GX_BM_BLEND;
        p->src = A == 3 ? GX_BL_ZERO : GX_BL_SRCALPHA;
        p->dst = B == 0 ? A == 3 ? GX_BL_ONE : GX_BL_INVSRCALPHA : B == 3 ? GX_BL_ZERO : GX_BL_ONE;
        if (A == 1 || A == 2) {                         /* another alpha than that of the pixel */
            n = 0;
            add_op(&op, &n, 1, O_ZERO, O_ZERO, O_ZERO, A == 1 ? O_FOGA : shade_a, 0, O_COMB, 0);
            add_stages(p, NULL, 0, &op, n);
        }
    } else if (P == 1 && low & FORCE_BL && A == 3) {    /* leaves the picture as it is */
        p->blend = GX_BM_BLEND;
        p->src = GX_BL_ZERO; p->dst = GX_BL_ONE;
    }
}

static Program *compile(const u32 *key)
{
    u32 cc0 = key[0], cc1 = key[1], om0 = key[2], om1 = key[3], flags = key[4];
    int type = om0 >> 20 & 3;
    if (prog_n == PROGRAMS) { memset(prog_hash, 0, sizeof prog_hash); prog_n = 0; }
    Program *p = &programs[prog_n++];
    memset(p, 0, sizeof *p);
    memcpy(p->key, key, sizeof p->key);
    gfx_stats.programs++;

    if (type == 2) {                                    /* copy: the texture and nothing else */
        Op c = { { O_ZERO, O_ZERO, O_ZERO, O_T0 }, 0, O_COMB, 0 };
        add_stages(p, &c, 1, &c, 1);
        if (om1 & 3) { p->alpha_test = 1; p->alpha_ref = 0x80; }
        p->z_func = GX_ALWAYS;
        return p;
    }
    combiner(p, cc0, cc1, type == 1 ? 2 : 1, flags >> 1 & 1, flags & 4);
    blender(p, om1, type == 1 ? 2 : 1, flags & 4);
    if (!p->stages) {
        Op c = { { O_ZERO, O_ZERO, O_ZERO, O_ZERO }, 0, O_COMB, 0 };
        add_stages(p, &c, 1, &c, 1);
    }

    int zmode = om1 >> 10 & 3;
    if (flags & 1 || om1 & 4) {
        p->z_on = om1 & (Z_CMP | Z_UPD) ? 1 : 0;
        p->z_func = !(om1 & Z_CMP) ? GX_ALWAYS : zmode == 2 ? GX_LESS : GX_LEQUAL;    /* transparent things must be nearer */
        p->z_write = om1 & Z_UPD ? 1 : 0;
        p->decal = om1 & Z_CMP && zmode == 3;
    }
    if (om1 & 1 && !(om1 & 2)) p->alpha_test = 2;
    else if (om1 & CVG_X_ALPHA) { p->alpha_test = 1; p->alpha_ref = om1 & FORCE_BL ? 1 : om1 & ALPHA_CVG ? 0x60 : 0x20; }
    else if (p->blend == GX_BM_BLEND && p->src == GX_BL_SRCALPHA) { p->alpha_test = 1; p->alpha_ref = 1; }
    return p;
}

static int mode_2d;         /* drawing rectangles */

static void load_program(void)
{
    /* other modes that matter here: cycle type; all of the low word but the depth source */
    int mip = G.om0 >> 16 & 1 && G.tex_level && G.tex_on;
    u32 key[5] = { G.cc0, G.cc1, G.om0 & 0x300000, G.om1, (G.geo & 1) | mip << 1 | (mode_2d ? 0 : G.geo >> 14 & 4) };
    u32 h = key[0] ^ key[0] >> 9 ^ key[1] ^ key[1] >> 13 ^ key[2] >> 18 ^ key[3] ^ key[3] >> 11 ^ key[4] << 3;
    h = (h ^ h >> 6) & 63;
    Program *p = prog_hash[h];
    while (p && memcmp(p->key, key, sizeof key)) p = p->next;
    if (!p) {
        p = compile(key);
        p->next = prog_hash[h];
        prog_hash[h] = p;
        now = NULL;
    }
    if (p == now && p->alpha_test != 2) return;
    if (!now || now->fog_is_blend != p->fog_is_blend) G.dirty |= D_CONST;
    if (!now || now->tex_used != p->tex_used) G.dirty |= D_TEX;
    if (!now || now->decal != p->decal) G.dirty |= D_VIEW;
    if (!now || now->fog != p->fog || (now->tex_used ^ p->tex_used) & 4) G.dirty |= D_FOG;
    now = p;

    GX_SetNumTevStages(p->stages);
    for (int i = 0; i < p->stages; i++) {
        const Stage *s = &p->stage[i];
        GX_SetTevOrder(i, s->tex < 0 ? GX_TEXCOORDNULL : GX_TEXCOORD0 + s->tex, s->tex < 0 ? GX_TEXMAP_NULL : GX_TEXMAP0 + s->tex,
                       s->ras ? GX_COLOR0A0 : GX_COLORNULL);
        GX_SetTevColorIn(i, s->cin[0], s->cin[1], s->cin[2], s->cin[3]);
        GX_SetTevAlphaIn(i, s->ain[0], s->ain[1], s->ain[2], s->ain[3]);
        GX_SetTevColorOp(i, s->csub ? GX_TEV_SUB : GX_TEV_ADD, GX_TB_ZERO, GX_CS_SCALE_1, s->cclamp, s->cout);
        GX_SetTevAlphaOp(i, s->asub ? GX_TEV_SUB : GX_TEV_ADD, GX_TB_ZERO, GX_CS_SCALE_1, s->aclamp, s->aout);
        GX_SetTevKColorSel(i, s->kc);
        GX_SetTevKAlphaSel(i, s->ka);
    }
    GX_SetNumTexGens(p->tex_used & 4 ? 3 : p->tex_used & 2 ? 2 : p->tex_used);
    GX_SetZMode(p->z_on, p->z_func, p->z_write);
    GX_SetBlendMode(p->blend, p->src, p->dst, GX_LO_CLEAR);
    int ref = p->alpha_test == 2 ? G.blend & 0xFF : p->alpha_ref;
    if (p->alpha_test && ref) {
        GX_SetAlphaCompare(GX_GEQUAL, ref, GX_AOP_AND, GX_ALWAYS, 0);
        GX_SetZCompLoc(!p->z_write);        /* a pixel that is thrown away must not leave its depth */
    } else {
        GX_SetAlphaCompare(GX_ALWAYS, 0, GX_AOP_AND, GX_ALWAYS, 0);
        GX_SetZCompLoc(GX_TRUE);
    }
}

/* ---- Setting up GX before a primitive ---- */

static GXColor colour(u32 c) { GXColor g = { c >> 24, c >> 16, c >> 8, c }; return g; }

static void load_constants(void)
{
    GX_SetTevKColor(GX_KCOLOR0, colour(G.prim));
    GX_SetTevColor(GX_TEVREG0, colour(G.env));
    GX_SetTevKColor(GX_KCOLOR2, colour(now && now->fog_is_blend ? G.blend : G.fog));
    GXColor c = { G.lodfrac, G.k4, G.k5, 255 };
    GX_SetTevKColor(GX_KCOLOR3, c);
}

/* Where fog is used as alpha, it comes from a texture with the values 0 to 255. Its coordinate is made out of the position
   (which has the depth), so it is right for each pixel, also in triangles that reach behind the camera. */
static void load_ramp(void)
{
    static Mtx m ATTRIBUTE_ALIGN(32);
    f32 mul = G.fog_mul * (1 / 256.0f), off = (G.fog_off + 0.5f) * (1 / 256.0f);
    memset(m, 0, sizeof m);
    if (G.proj_type == GX_PERSPECTIVE) {        /* the third coordinate is -w; (za * w + zb) / w * mul + off */
        m[0][2] = -(G.za * mul + off);
        m[0][3] = G.zb * mul;
        m[1][2] = -0.5f;
        m[2][2] = -1;
    } else {                                    /* and here it is -z */
        m[0][2] = -mul;
        m[0][3] = off;
        m[1][3] = 0.5f;
        m[2][3] = 1;
    }
    GX_LoadTexMtxImm(m, GX_DTTMTX0, GX_MTX3x4);
}

/* The N64 works out fog from the depth on the screen, the same for each pixel as GX does it without perspective. */
static void load_fog(int rect)
{
    if (!rect && now->tex_used & 4) load_ramp();
    f32 a = 0, b = 1;       /* depth on the screen, 0 to 1, where fog starts and where it is full */
    if (rect || !now->fog || (!G.fog_mul && G.fog_off <= 0)) {
        GX_SetFog(GX_FOG_NONE, 0, 1, 0, 1, colour(G.fog));
        return;
    }
    if (G.fog_mul) {
        a = G.vp[5] - G.vp[2] * G.fog_off / G.fog_mul;
        b = a + G.vp[2] * 255 / G.fog_mul;
    } else {                /* the same everywhere */
        a = -1000;
        b = a + 1000.0f * 255 / G.fog_off;
    }
    GX_SetFog(GX_FOG_ORTHO_LIN, a, b, 0, 1, colour(G.fog));
}

static f32 shift_scale(int s) { return s <= 10 ? 1.0f / (1 << s) : (f32)(1 << (16 - s)); }

static void load_textures(int rect)
{
    static u8 white[32] ATTRIBUTE_ALIGN(32);
    int linear = (G.om0 >> 12 & 3) != 0 && (G.om0 >> 20 & 3) < 2;
    for (int i = 0; i < 2; i++) {
        if (!(now->tex_used >> i & 1)) continue;
        int tile = (G.tex_tile + i) & 7;
        const GfxTile *t = &G.tile[tile];
        f32 iw, ih;
        int mips = G.om0 >> 16 & 1 && !i && !rect ? G.tex_level : 0;
        if (!tex_bind(i, tile, mips, linear, &iw, &ih)) {   /* never loaded: a plain white one */
            GXTexObj o;
            memset(white, 0xFF, 32);
            DCFlushRange(white, 32);
            GX_InitTexObj(&o, white, 8, 4, GX_TF_I8, GX_REPEAT, GX_REPEAT, GX_FALSE);
            GX_LoadTexObj(&o, i ? GX_TEXMAP1 : GX_TEXMAP0);
            iw = ih = 1;
        }
        /* Vertices have 1/32 texels. The N64 has the middle of a texel at whole numbers, GX in between; for rectangles this
           cancels out with the place in the pixel where the coordinates are taken. */
        f32 half = linear && !rect ? 0.5f : 0;
        static Mtx m ATTRIBUTE_ALIGN(32);
        memset(m, 0, sizeof m);
        m[0][0] = shift_scale(t->shifts) * iw * (1 / 32.0f);
        m[0][3] = (half - t->uls * 0.25f) * iw;
        m[1][1] = shift_scale(t->shiftt) * ih * (1 / 32.0f);
        m[1][3] = (half - t->ult * 0.25f) * ih;
        GX_LoadTexMtxImm(m, i ? GX_TEXMTX1 : GX_TEXMTX0, GX_MTX2x4);
    }
}

/* A decal (a picture on a wall, a shadow) is drawn this much in front of the surface it lies on. With 0.00012 it also covered
   what stands just before the surface, as the pictures of distant screens. */
#define DECAL_BIAS 0.00004f

static void load_view(int rect)
{
    int prim_z = G.om1 & 4;
    f32 pz = (G.prim_depth & 0x7FFF) * (1 / 32768.0f);
    if (rect) {
        Mtx44 o;
        guOrtho(o, 0, 528, 0, 640, -1, 1);
        GX_LoadProjectionMtx(o, GX_ORTHOGRAPHIC);
        GX_SetViewport(0, 0, 640, 528, pz, pz);
    } else {
        f32 s = G.scale, n = G.vp[5] - G.vp[2], f = G.vp[5] + G.vp[2];
        if (now->decal) { n = n > DECAL_BIAS ? n - DECAL_BIAS : 0; f -= DECAL_BIAS; }
        if (prim_z) n = f = pz;
        GX_LoadProjectionMtx(G.proj, G.proj_type);
        GX_SetViewport((G.vp[3] - G.vp[0]) * s, (G.vp[4] - G.vp[1]) * s, 2 * G.vp[0] * s, 2 * G.vp[1] * s, n, f);
    }
}

static struct { u32 addr; int w, h, siz, on; } aux;     /* the small picture being drawn now */

static int scissor(int *to)
{
    int k = (int)G.scale, max_w = aux.on ? aux.w : EFB_W, max_h = aux.on ? aux.h : EFB_H;
    int x0 = G.sc[0] * k >> 2, y0 = G.sc[1] * k >> 2, x1 = (G.om0 >> 21 & 1 ? (G.sc[2] | 3) + 1 : G.sc[2]) * k >> 2, y1 = G.sc[3] * k >> 2;     /* fill and copy: with the last column */
    if (x1 > max_w) x1 = max_w;
    if (y1 > max_h) y1 = max_h;
    int some = x1 > x0 && y1 > y0;
    if (x1 <= x0) x0 = 0, x1 = 1;
    if (y1 <= y0) y0 = EFB_H + 8, y1 = y0 + 1;          /* nothing: a line that is not shown */
    to[0] = x0; to[1] = y0; to[2] = x1; to[3] = y1;
    return some;
}

static void load_scissor(void)
{
    int s[4];
    scissor(s);
    GX_SetScissor(s[0], s[1], s[2] - s[0], s[3] - s[1]);
}

void rdp_setup(int rect)
{
    if (rect != mode_2d) { mode_2d = rect; G.dirty |= D_VIEW | D_TEX | D_CULL | D_PROGRAM; }
    if (G.dirty & D_PROGRAM) load_program();
    if (G.dirty & D_CONST) load_constants();
    if (G.dirty & D_TEX) load_textures(rect);
    if (G.dirty & D_VIEW) load_view(rect);
    if (G.dirty & (D_FOG | D_VIEW)) load_fog(rect);
    if (G.dirty & D_SCISSOR) load_scissor();
    if (G.dirty & D_CULL) {
        int c = rect ? 0 : G.geo >> 9 & 3;
        GX_SetCullMode(c == 0 ? GX_CULL_NONE : c == 1 ? GX_CULL_BACK : c == 2 ? GX_CULL_FRONT : GX_CULL_ALL);
    }
    G.dirty = 0;
}

/* ---- Rectangles ---- */

static void quad(int x0, int y0, int x1, int y1, u32 c, const s16 *st)
{
    /* corners in N64 pixels with 2 binary places */
    static const u8 order[4][2] = { { 0, 0 }, { 1, 0 }, { 1, 1 }, { 0, 1 } };
    int k = (int)G.scale;
    volatile f64 *pipe = (volatile f64 *)wgPipe;
    x0 *= k; y0 *= k; x1 *= k; y1 *= k;
    GX_Begin(GX_QUADS, GX_VTXFMT1, 4);
    for (int i = 0; i < 4; i++) {
        GfxVtx v;
        v.mtx = PNMTX_2D; v.texmtx = PNMTX_2D;
        v.x = order[i][0] ? x1 : x0;
        v.y = order[i][1] ? y1 : y0;
        v.z = 0;
        v.rgba = c;
        v.s = st[i * 2]; v.t = st[i * 2 + 1];
        *pipe = v.d[0];
        *pipe = v.d[1];
    }
}

static const s16 no_st[8];

/* one colour, no combiner, no depth */
static void plain_rect(int x0, int y0, int x1, int y1, u32 c)
{
    rdp_setup(1);
    GX_SetNumTevStages(1);
    GX_SetNumTexGens(0);
    GX_SetTevOrder(0, GX_TEXCOORDNULL, GX_TEXMAP_NULL, GX_COLOR0A0);
    GX_SetTevOp(0, GX_PASSCLR);
    GX_SetBlendMode(GX_BM_NONE, GX_BL_ONE, GX_BL_ZERO, GX_LO_CLEAR);
    GX_SetAlphaCompare(GX_ALWAYS, 0, GX_AOP_AND, GX_ALWAYS, 0);
    GX_SetZCompLoc(GX_TRUE);
    GX_SetZMode(GX_FALSE, GX_ALWAYS, GX_FALSE);
    GX_SetFog(GX_FOG_NONE, 0, 1, 0, 1, colour(0));
    quad(x0, y0, x1, y1, c, no_st);
    now = NULL;
    G.dirty |= D_PROGRAM;
}

/* Depth is never cleared by drawing: a rectangle at the far end of the depth range did nothing on a real console, while
   Dolphin draws it. The chip clears what it copies, so we copy the place (in pixels of GX), as small as it can be, to a
   picture nobody looks at. Colours are only cleared (to black) if "both" is set. */
static u8 nowhere[(EFB_W / 2) * (EFB_H / 2) / 2] ATTRIBUTE_ALIGN(32);

static void clear_depth(int x0, int y0, int x1, int y1, u32 z24, int both)
{
    x0 &= ~1; y0 &= ~1; x1 = (x1 + 1) & ~1; y1 = (y1 + 1) & ~1;     /* only even numbers are allowed */
    if (x1 <= x0 || y1 <= y0) return;
    GX_SetZMode(GX_TRUE, GX_ALWAYS, GX_TRUE);
    GX_SetColorUpdate(both);
    GX_SetCopyFilter(GX_FALSE, NULL, GX_FALSE, NULL);
    GX_SetCopyClear((GXColor){ 0, 0, 0, 255 }, z24);
    GX_SetTexCopySrc(x0, y0, x1 - x0, y1 - y0);
    GX_SetTexCopyDst((x1 - x0) / 2, (y1 - y0) / 2, GX_CTF_R4, GX_TRUE);
    GX_CopyTex(nowhere, GX_TRUE);
    GX_PixModeSync();
    GX_SetColorUpdate(GX_TRUE);
    now = NULL;
    G.dirty |= D_PROGRAM;
}

static u32 from_5551(u32 c)
{
    u32 r = c >> 11 & 31, g = c >> 6 & 31, b = c >> 1 & 31;
    return (r << 3 | r >> 2) << 24 | (g << 3 | g >> 2) << 16 | (b << 3 | b >> 2) << 8 | (c & 1 ? 255 : 0);
}

/* the 14 bits of the depth buffer: 3 bits exponent, 11 bits mantissa -> 18 bits */
static u32 depth_18(u32 z14)
{
    static const u8 shift[8] = { 6, 5, 4, 3, 2, 1, 0, 0 };
    static const u32 base[8] = { 0, 0x20000, 0x30000, 0x38000, 0x3C000, 0x3E000, 0x3F000, 0x3F800 };
    return base[z14 >> 11 & 7] + ((z14 & 0x7FF) << shift[z14 >> 11 & 7]);
}

void rdp_fill_rect(u32 w0, u32 w1)
{
    int x1 = w0 >> 12 & 0xFFF, y1 = w0 & 0xFFF, x0 = w1 >> 12 & 0xFFF, y0 = w1 & 0xFFF, type = G.om0 >> 20 & 3;
    if (type >= 2) { x1 = (x1 | 3) + 1; y1 = (y1 | 3) + 1; x0 &= ~3; y0 &= ~3; }
    if (x1 <= x0 || y1 <= y0) return;
    if (type == 3) {
        /* The depth buffer is cleared as a picture. In 640 x 480 it shares its memory with one of the frame buffers, but there
           nobody clears a frame buffer with this value. */
        if (G.cimg == G.zimg && ((G.fill & 0xFFFF) >= 0xFF00 || G.cimg_w <= 320)) {
            int s[4], k = (int)G.scale;
            if (!scissor(s)) return;
            x0 = x0 * k >> 2; y0 = y0 * k >> 2; x1 = (x1 * k + 3) >> 2; y1 = (y1 * k + 3) >> 2;
            clear_depth(x0 > s[0] ? x0 : s[0], y0 > s[1] ? y0 : s[1], x1 < s[2] ? x1 : s[2], y1 < s[3] ? y1 : s[3],
                        (u32)((u64)depth_18((G.fill & 0xFFFF) >> 2) * 0xFFFFFF / 0x3FFFF), 0);
        } else plain_rect(x0, y0, x1, y1, G.cimg_siz == 1 ? (G.fill >> 24) * 0x01010101 : from_5551(G.fill & 0xFFFF));
        return;
    }
    rdp_setup(1);
    quad(x0, y0, x1, y1, 0, no_st);
}

void rdp_tex_rect(u32 w0, u32 w1, u32 st, u32 dst, int flip)
{
    int x1 = w0 >> 12 & 0xFFF, y1 = w0 & 0xFFF, x0 = w1 >> 12 & 0xFFF, y0 = w1 & 0xFFF, type = G.om0 >> 20 & 3;
    int s0 = (s16)(st >> 16), t0 = (s16)st, dsdx = (s16)(dst >> 16), dtdy = (s16)dst, tile = w1 >> 24 & 7;
    if (type >= 2) { x1 = (x1 | 3) + 1; y1 = (y1 | 3) + 1; dsdx >>= 2; }
    if (x1 <= x0 || y1 <= y0) return;
    if (tile != G.tex_tile) { G.tex_tile = tile; G.dirty |= D_TEX; }
    int w = flip ? y1 - y0 : x1 - x0, h = flip ? x1 - x0 : y1 - y0;
    int s1 = s0 + (w * dsdx >> 7), t1 = t0 + (h * dtdy >> 7);   /* 10.2 pixels times 5.10 -> 10.5 */
    s16 c[8] = { s0, t0, s1, t0, s1, t1, s0, t1 }, f[8] = { s0, t0, s0, t1, s1, t1, s1, t0 };
    rdp_setup(1);
    quad(x0, y0, x1, y1, 0, flip ? f : c);
}

/* ---- Drawing into other pictures ----
   The game draws the outlines of characters into pictures of 64 x 64 (8 or 16 bits) and makes shadows out of them with the
   CPU. They are drawn into a corner of the frame buffer of GX, whose contents are put away for the time and come back after. */
#define AUX_MAX 64
#define AUX_N 6
static struct { u32 addr; int w, h, siz; void *data; } done[AUX_N];
static int done_n;
static void *save_c, *save_z;

static void copy_out(void *to, int w, int h, u32 fmt, int clear)
{
    GX_SetTexCopySrc(0, 0, w, h);
    GX_SetTexCopyDst(w, h, fmt, GX_FALSE);
    GX_CopyTex(to, clear);
}

static void aux_start(void)
{
    GX_SetCopyFilter(GX_FALSE, NULL, GX_FALSE, NULL);
    GX_SetZMode(GX_TRUE, GX_ALWAYS, GX_TRUE);
    GX_SetColorUpdate(GX_TRUE);
    copy_out(save_c, AUX_MAX, AUX_MAX, GX_TF_RGBA8, GX_FALSE);
    GX_SetCopyClear((GXColor){ 0, 0, 0, 0 }, GX_MAX_Z24);
    copy_out(save_z, AUX_MAX, AUX_MAX, GX_TF_Z24X8, GX_TRUE);
    GX_PixModeSync();
    now = NULL;
    G.scale = 1;
    G.dirty = D_ALL;
}

/* Fills the top left corner, w x h pixels, with saved colours and depths (pictures of AUX_MAX x AUX_MAX) */
static void put_back(GXTexObj *c, GXTexObj *z, int w, int h)
{
    G.dirty = D_ALL;
    now = NULL;
    u32 om0 = G.om0, om1 = G.om1;
    f32 scale = G.scale;
    G.scale = 1;
    G.om0 = 0x300000; G.om1 = 0;
    load_program();
    load_view(1);
    mode_2d = 1;
    GX_SetScissor(0, 0, w, h);
    GX_SetCullMode(GX_CULL_NONE);
    GX_LoadTexObj(c, GX_TEXMAP0);
    GX_LoadTexObj(z, GX_TEXMAP1);
    static Mtx m;
    memset(m, 0, sizeof m);
    m[0][0] = m[1][1] = 1.0f / (32 * AUX_MAX);
    GX_LoadTexMtxImm(m, GX_TEXMTX0, GX_MTX2x4);
    GX_LoadTexMtxImm(m, GX_TEXMTX1, GX_MTX2x4);
    GX_SetNumTexGens(2);
    GX_SetNumTevStages(2);
    GX_SetTevOrder(0, GX_TEXCOORD0, GX_TEXMAP0, GX_COLORNULL);
    GX_SetTevOp(0, GX_REPLACE);
    GX_SetTevOrder(1, GX_TEXCOORD1, GX_TEXMAP1, GX_COLORNULL);
    GX_SetTevColorIn(1, GX_CC_ZERO, GX_CC_ZERO, GX_CC_ZERO, GX_CC_CPREV);
    GX_SetTevAlphaIn(1, GX_CA_ZERO, GX_CA_ZERO, GX_CA_ZERO, GX_CA_APREV);
    GX_SetTevColorOp(1, GX_TEV_ADD, GX_TB_ZERO, GX_CS_SCALE_1, GX_TRUE, GX_TEVPREV);
    GX_SetTevAlphaOp(1, GX_TEV_ADD, GX_TB_ZERO, GX_CS_SCALE_1, GX_TRUE, GX_TEVPREV);
    GX_SetFog(GX_FOG_NONE, 0, 1, 0, 1, colour(0));
    GX_SetZTexture(GX_ZT_REPLACE, GX_TF_Z24X8, 0);
    GX_SetZCompLoc(GX_FALSE);
    GX_SetZMode(GX_TRUE, GX_ALWAYS, GX_TRUE);
    GX_SetBlendMode(GX_BM_NONE, GX_BL_ONE, GX_BL_ZERO, GX_LO_CLEAR);
    GX_SetAlphaCompare(GX_ALWAYS, 0, GX_AOP_AND, GX_ALWAYS, 0);
    const s16 st[8] = { 0, 0, AUX_MAX * 32, 0, AUX_MAX * 32, AUX_MAX * 32, 0, AUX_MAX * 32 };
    quad(0, 0, w * 4, h * 4, 0, st);
    GX_SetZTexture(GX_ZT_DISABLE, GX_TF_Z24X8, 0);
    tex_forget();
    G.om0 = om0; G.om1 = om1;
    G.scale = scale;
    now = NULL;
    G.dirty = D_ALL;
}

#ifdef GFX_NOISE
/* For tests: every picture starts with random depths, as the memory of GX may have them on a console. It must look the same. */
static void noise(void)
{
    static u32 dots[AUX_MAX * AUX_MAX] ATTRIBUTE_ALIGN(32);
    static u32 seed = 1;
    GXTexObj z;
    for (int i = 0; i < AUX_MAX * AUX_MAX; i++) dots[i] = seed = seed * 1103515245 + 12345;
    DCFlushRange(dots, sizeof dots);
    GX_InitTexObj(&z, dots, AUX_MAX, AUX_MAX, GX_TF_Z24X8, GX_CLAMP, GX_CLAMP, GX_FALSE);
    GX_InitTexObjLOD(&z, GX_NEAR, GX_NEAR, 0, 0, 0, GX_DISABLE, GX_DISABLE, GX_ANISO_1);
    GX_InvalidateTexAll();
    GX_SetColorUpdate(GX_FALSE);
    put_back(&z, &z, EFB_W, EFB_H);
    GX_SetColorUpdate(GX_TRUE);
}
#endif

static void aux_stop(void)
{
    if (done_n == AUX_N) rdp_sync_aux(0, 0xFFFFFFFF);
    int fmt = aux.siz == 1 ? GX_CTF_R8 : GX_TF_RGB5A3;
    GX_SetZMode(GX_TRUE, GX_ALWAYS, GX_TRUE);
    copy_out(done[done_n].data, AUX_MAX, AUX_MAX, fmt, GX_FALSE);
    GX_PixModeSync();
    done[done_n].addr = aux.addr; done[done_n].w = aux.w; done[done_n].h = aux.h; done[done_n].siz = aux.siz;
    done_n++;
    aux.on = 0;

    /* colour and depth back */
    GXTexObj c, z;
    GX_InitTexObj(&c, save_c, AUX_MAX, AUX_MAX, GX_TF_RGBA8, GX_CLAMP, GX_CLAMP, GX_FALSE);
    GX_InitTexObj(&z, save_z, AUX_MAX, AUX_MAX, GX_TF_Z24X8, GX_CLAMP, GX_CLAMP, GX_FALSE);
    GX_InitTexObjLOD(&c, GX_NEAR, GX_NEAR, 0, 0, 0, GX_DISABLE, GX_DISABLE, GX_ANISO_1);
    GX_InitTexObjLOD(&z, GX_NEAR, GX_NEAR, 0, 0, 0, GX_DISABLE, GX_DISABLE, GX_ANISO_1);
    GX_InvalidateTexAll();
    put_back(&c, &z, AUX_MAX, AUX_MAX);
}

/* From the 32-byte blocks of GX to lines in the N64's RAM. The CPU of the game reads them after the list is done. */
static void aux_to_ram(int i)
{
    int w = done[i].w, h = done[i].h;
    DCInvalidateRange(done[i].data, AUX_MAX * AUX_MAX * 2);
    u8 *out = gfx_ptr(done[i].addr);
    if (done[i].siz == 1) {
        const u8 *in = done[i].data;
        for (int y = 0; y < h; y++)
            for (int x = 0; x < w; x += 8) memcpy(out + y * w + x, in + (y >> 2) * AUX_MAX * 4 + (x >> 3) * 32 + (y & 3) * 8, 8);
    } else {
        const u16 *in = done[i].data;
        u16 *o = (u16 *)out;
        for (int y = 0; y < h; y++)
            for (int x = 0; x < w; x++) {
                u32 c = in[(y >> 2) * AUX_MAX * 4 + (x >> 2) * 16 + (y & 3) * 4 + (x & 3)];
                c = c << 1 & 0xFFFE;
                o[y * w + x] = c ? c | 1 : 0;
            }
    }
}

void rdp_sync_aux(u32 lo, u32 hi)
{
    int hit = 0;
    for (int i = 0; i < done_n; i++) {
        u32 a = (u32)gfx_ptr(done[i].addr);
        if (a < hi && a + done[i].w * done[i].h * (done[i].siz == 1 ? 1 : 2) > lo) hit = 1;
    }
    if (!hit) return;
    gfx_wait();
    for (int i = 0; i < done_n; i++) aux_to_ram(i);
    done_n = 0;
}

void rdp_target(u32 addr, int fmt, int siz, int width)
{
    int small = width < 320;
    (void)fmt;
    if (G.cimg == addr && G.cimg_w == width && G.cimg_siz == siz) return;
    if (aux.on && !(small && aux.addr == addr)) aux_stop();
    G.cimg = addr;
    G.cimg_w = width;
    G.cimg_siz = siz;
    if (small) {
        if (aux.on) return;
        aux.on = 1;
        aux.addr = addr;
        aux.siz = siz;
        aux.w = width > AUX_MAX ? AUX_MAX : width;
        aux.h = aux.w;                  /* the game only has square ones */
        aux_start();
        return;
    }
    if (G.scale != EFB_W / width) { G.scale = EFB_W / width; G.dirty |= D_VIEW | D_SCISSOR; }     /* the depth buffer, too */
    if (addr != G.zimg || width > 320) {
        int other = gfx_frame(addr, width);
        if (other) clear_depth(0, 0, EFB_W, EFB_H, GX_MAX_Z24, 1);  /* the game does not draw every line, so nothing old may be left */
    }
}

/* ---- Start and end ---- */

static u8 ramp[1024] ATTRIBUTE_ALIGN(32);
static GXTexObj ramp_obj;

void rdp_init(void)
{
    for (int i = 0; i < 1024; i++) ramp[i] = (i >> 5) * 8 + (i & 7);    /* 256 x 4 in blocks of 8 x 4 */
    DCFlushRange(ramp, sizeof ramp);
    GX_InitTexObj(&ramp_obj, ramp, 256, 4, GX_TF_I8, GX_CLAMP, GX_CLAMP, GX_FALSE);
    DCInvalidateRange(nowhere, sizeof nowhere);
    save_c = memalign(32, AUX_MAX * AUX_MAX * 4);
    save_z = memalign(32, AUX_MAX * AUX_MAX * 4);
    /* GX writes these. Old data of the CPU's cache must not land on top of it later. */
    DCInvalidateRange(save_c, AUX_MAX * AUX_MAX * 4);
    DCInvalidateRange(save_z, AUX_MAX * AUX_MAX * 4);
    for (int i = 0; i < AUX_N; i++) {
        done[i].data = memalign(32, AUX_MAX * AUX_MAX * 2);
        DCInvalidateRange(done[i].data, AUX_MAX * AUX_MAX * 2);
    }
    G.scale = 2;
}

void rdp_begin(void)
{
    static Mtx unit;
    gfx_start_picture();
    GX_ClearVtxDesc();
    GX_SetVtxDesc(GX_VA_PTNMTXIDX, GX_DIRECT);
    GX_SetVtxDesc(GX_VA_TEX2MTXIDX, GX_DIRECT);     /* the same as the first one, for the fog texture */
    GX_SetVtxDesc(GX_VA_POS, GX_DIRECT);
    GX_SetVtxDesc(GX_VA_CLR0, GX_DIRECT);
    GX_SetVtxDesc(GX_VA_TEX0, GX_DIRECT);
    for (int i = 0; i < 3; i++) {       /* triangles, rectangles, triangles that the CPU has clipped */
        GX_SetVtxAttrFmt(GX_VTXFMT0 + i, GX_VA_POS, GX_POS_XYZ, i == 2 ? GX_F32 : GX_S16, i == 1 ? 2 : 0);
        GX_SetVtxAttrFmt(GX_VTXFMT0 + i, GX_VA_CLR0, GX_CLR_RGBA, GX_RGBA8, 0);
        GX_SetVtxAttrFmt(GX_VTXFMT0 + i, GX_VA_TEX0, GX_TEX_ST, GX_S16, 0);
    }
    GX_SetNumChans(1);
    GX_SetChanCtrl(GX_COLOR0A0, GX_DISABLE, GX_SRC_REG, GX_SRC_VTX, GX_LIGHTNULL, GX_DF_NONE, GX_AF_NONE);
    GX_SetTexCoordGen(GX_TEXCOORD0, GX_TG_MTX2x4, GX_TG_TEX0, GX_TEXMTX0);
    GX_SetTexCoordGen(GX_TEXCOORD1, GX_TG_MTX2x4, GX_TG_TEX0, GX_TEXMTX1);
    GX_SetTexCoordGen2(GX_TEXCOORD2, GX_TG_MTX3x4, GX_TG_POS, GX_TEXMTX0, GX_FALSE, GX_DTTMTX0);
    GX_LoadTexObj(&ramp_obj, GX_TEXMAP2);
    GX_SetColorUpdate(GX_TRUE);
    GX_SetAlphaUpdate(GX_FALSE);
    GX_SetDither(GX_FALSE);
    memset(unit, 0, sizeof unit);
    unit[0][0] = unit[1][1] = unit[2][2] = 1;
    GX_LoadPosMtxImm(unit, PNMTX_2D);
    now = NULL;
    mode_2d = 0;
    aux.on = 0;
    done_n = 0;
    G.cimg = G.zimg = 0xFFFFFFFF;
    G.cimg_w = 0;
    G.prim = G.env = G.fog = G.blend = 0;
    G.dirty = D_ALL;
#ifdef GFX_NOISE
    noise();
#endif
}

void rdp_end(void)
{
    if (aux.on) aux_stop();
    gfx_finish();
    for (int i = 0; i < done_n; i++) aux_to_ram(i);
    done_n = 0;
}
