/* Textures: a model of the texture memory (TMEM) of the N64, decoding, and a cache of finished textures.

   The model does not copy anything: it notes which part of RAM each load command has put where. A tile then leads back
   to the texels in RAM. The cache compares a check sum over these texels once per picture, so textures that the game
   changes in RAM, or memory that it uses for something else, are found out. */
#include "gfx_int.h"

/* ---- Texture memory ---- */

typedef struct {
    const u8 *src;
    u16 tmem, words;        /* place, in 64-bit words */
    u16 line;               /* G_LOADTILE: words per line, 0 for a block */
    u32 stride;             /* and bytes per line in RAM */
    u8 swapped;             /* the lines in RAM are plain. Otherwise every other line lies in RAM as TMEM wants it, with its words swapped */
    u8 wide;                /* 32-bit texels: a word of TMEM stands for 16 bytes, one half in each bank */
} Load;
#define LOADS 16
static Load load[LOADS];    /* the newest is at load_at - 1 */
static int load_at;
static const u8 *palette[16];   /* 16 colours each */

static Load *new_load(int tile)
{
    Load *l = &load[load_at++ & (LOADS - 1)];
    l->tmem = G.tile[tile].tmem;
    l->line = 0;
    l->wide = G.timg_siz == 3;
    G.dirty |= D_TEX;
    return l;
}

static void check_aux(const u8 *p, u32 size)
{
    rdp_sync_aux((u32)p, (u32)p + size);
}

void tex_load_block(int tile, u32 uls, u32 ult, u32 lrs, u32 dxt)
{
    u32 n = lrs >= uls ? lrs - uls + 1 : 0, bytes = n << G.timg_siz >> 1;
    Load *l = new_load(tile);
    l->src = gfx_ptr(G.timg) + ((ult * G.timg_w + uls) << G.timg_siz >> 1);
    l->words = l->wide ? (bytes + 15) >> 4 : (bytes + 7) >> 3;
    l->swapped = dxt != 0;
    check_aux(l->src, bytes);
}

void tex_load_tile(int tile, u32 uls, u32 ult, u32 lrs, u32 lrt)
{
    GfxTile *t = &G.tile[tile];
    Load *l = new_load(tile);
    u32 rows = ((lrt - ult) >> 2 & 0x3FF) + 1;
    t->uls = uls; t->ult = ult; t->lrs = lrs; t->lrt = lrt;
    l->stride = G.timg_w << G.timg_siz >> 1;
    l->src = gfx_ptr(G.timg) + (ult >> 2) * l->stride + ((uls >> 2) << G.timg_siz >> 1);
    l->line = t->line ? t->line : 1;
    l->words = rows * l->line;
    l->swapped = 1;
    check_aux(l->src, rows * l->stride);
}

void tex_load_tlut(int tile, u32 uls, u32 ult, u32 lrs, u32 lrt)
{
    int n = ((lrs - uls) >> 2 & 0x3FF) + 1, at = (G.tile[tile].tmem - 256) >> 4;
    const u8 *p = gfx_ptr(G.timg) + (ult >> 2) * G.timg_w * 2 + (uls >> 2) * 2;
    (void)lrt;
    for (int i = 0; i * 16 < n; i++, p += 32) if (at + i >= 0 && at + i < 16) palette[at + i] = p;
    G.dirty |= D_TEX;
}

static const Load *find_load(u32 word)
{
    for (int i = 1; i <= LOADS; i++) {
        const Load *l = &load[(load_at - i) & (LOADS - 1)];
        if (word >= l->tmem && word < (u32)l->tmem + l->words) return l;
    }
    return NULL;
}

/* where a line of a tile is in RAM */
static const u8 *line_in_ram(const GfxTile *t, int row, int *swap)
{
    u32 word = t->tmem + row * t->line;
    const Load *l = find_load(word);
    if (!l) return NULL;
    word -= l->tmem;
    *swap = (row & 1) && !l->swapped;
    if (l->line) return l->src + word / l->line * l->stride + (word % l->line << (3 + l->wide));
    return l->src + (word << (3 + l->wide));
}

/* ---- Cache ---- */

typedef struct {
    const u8 *first, *last, *pal;   /* first and last line in RAM, palette */
    u16 w, h, line;
    u8 fmt, siz, mips, swap;
    u8 wrap_s, wrap_t, mask_s, mask_t;  /* mask: repeats or mirrors inside the picture (bit 7: mirror), else 0 */
} Key;

typedef struct Entry {
    Key key;
    struct Entry *next;             /* same place in the hash table */
    u32 sum, frame, size;
    u8 *data;
    u8 linear, gxfmt;
    GXTexObj obj;
} Entry;

#define ENTRIES 512
#define BUCKETS 256
static Entry entries[ENTRIES], *bucket[BUCKETS];
static u8 *cache;
static u32 cache_size;

/* Memory is handed out in a circle: the oldest textures make room, but those of this and the last picture are passed over.
   order[] has the entries by their place in memory. */
static u16 order[ENTRIES];
static int order_n, order_at;

static Entry *bound[2];             /* what the two texture maps of GX hold */
static u32 frame;

void tex_init(void *memory, u32 size)
{
    cache = memory;
    cache_size = size;
}

void tex_begin(void)
{
    frame++;
    bound[0] = bound[1] = NULL;
    memset(load, 0, sizeof load);
    GX_InvalidateTexAll();
}

void tex_forget(void) { bound[0] = bound[1] = NULL; }

static u32 hash_key(const Key *k)
{
    u32 h = (u32)k->first >> 3 ^ (u32)k->pal >> 5 ^ k->w << 3 ^ k->h ^ k->siz << 5 ^ k->wrap_s << 2 ^ k->wrap_t << 6;
    return (h ^ h >> 8) & (BUCKETS - 1);
}

static void remove_entry(int at)
{
    Entry *e = &entries[order[at]], **p = &bucket[hash_key(&e->key)];
    while (*p && *p != e) p = &(*p)->next;
    if (*p) *p = e->next;
    if (bound[0] == e) bound[0] = NULL;
    if (bound[1] == e) bound[1] = NULL;
    e->data = NULL;
    memmove(&order[at], &order[at + 1], (order_n - at - 1) * sizeof order[0]);
    order_n--;
    gfx_stats.evictions++;
}

/* finds room for `size` bytes and an entry for it; order_at is the first entry behind the last one handed out */
static Entry *new_entry(u32 size, const Entry *keep)      /* keep: in use by the same triangles */
{
    if (size > cache_size) return NULL;
    for (int pass = 0; pass < 2; pass++) {
        u32 at = order_at ? (u32)(entries[order[order_at - 1]].data - cache) + entries[order[order_at - 1]].size : 0;
        int wraps = 0;
        while (wraps < 2) {
            if (at + size > cache_size) { at = 0; order_at = 0; wraps++; continue; }
            if (order_at == order_n) {
                if (order_n < ENTRIES) goto found;
                order_at = 0; at = 0; wraps++;
                if (wraps == 2) break;
                /* no free entry: the first one that is not in use goes */
                for (int i = 0; i < order_n; i++)
                    if ((pass && &entries[order[i]] != keep) || entries[order[i]].frame + 1 < frame) { remove_entry(i); break; }
                continue;
            }
            Entry *o = &entries[order[order_at]];
            if ((u32)(o->data - cache) >= at + size && order_n < ENTRIES) goto found;
            if ((pass && o != keep) || o->frame + 1 < frame) remove_entry(order_at);
            else { at = (u32)(o->data - cache) + o->size; order_at++; }
        }
        if (pass) break;
        /* everything is in use in this picture: let GX finish, then take the oldest */
        gfx_wait();
        continue;
found:
        for (int i = 0; i < ENTRIES; i++) {
            static int look;
            look = look + 1 == ENTRIES ? 0 : look + 1;
            if (entries[look].data) continue;
            memmove(&order[order_at + 1], &order[order_at], (order_n - order_at) * sizeof order[0]);
            order[order_at++] = look;
            order_n++;
            entries[look].data = cache + at;
            entries[look].size = size;
            return &entries[look];
        }
    }
    return NULL;
}

/* ---- Check sum ---- */

static u32 sum_bytes(const u8 *p, u32 bytes, u32 h)
{
    const u32 *w = (const u32 *)((u32)p & ~3);
    u32 n = (bytes + 31) >> 5, g = ~h;
    gfx_stats.hashed_bytes += bytes;
    while (n--) {
        __asm__ __volatile__("dcbt %0,%1" : : "b"(w), "r"(64));
        h = (h << 5 | h >> 27) + w[0]; g = (g << 7 | g >> 25) + w[1];
        h = (h << 5 | h >> 27) + w[2]; g = (g << 7 | g >> 25) + w[3];
        h = (h << 5 | h >> 27) + w[4]; g = (g << 7 | g >> 25) + w[5];
        h = (h << 5 | h >> 27) + w[6]; g = (g << 7 | g >> 25) + w[7];
        w += 8;
    }
    return h ^ (g << 16 | g >> 16);
}

static u32 row_bytes(const GfxTile *t, int w) { return ((w << t->siz) + 1) >> 1; }

/* number of lines that a tile takes from TMEM: with a mask not more than the mask covers */
static u32 check_sum(const Key *k, const GfxTile *t, int lines, int width)
{
    u32 h = 0, unit = k->siz == 3 ? 16 : 8, line = t->line * unit;
    if (k->last == k->first + (lines - 1) * line) {
        u32 bytes = lines * line;
        const Load *l = find_load(t->tmem);
        if (k->mips && l) bytes = (l->words - (t->tmem - l->tmem)) * unit;
        if (!line) bytes = row_bytes(t, width);
        h = sum_bytes(k->first, bytes, h);
    } else
        for (int i = 0; i < lines; i++) {
            int swap;
            const u8 *p = line_in_ram(t, i, &swap);
            if (p) h = sum_bytes(p, row_bytes(t, width), h);
        }
    if (k->pal) h = sum_bytes(k->pal, k->siz ? 512 : 32, h);
    return h;
}

/* ---- Decoding ---- */

static u16 to_rgb5a3(u32 c) { return c & 1 ? 0x8000 | c >> 1 : (c >> 4 & 0xF00) | (c >> 3 & 0xF0) | (c >> 2 & 0xF); }

static void build_map(u16 *map, int n, int mask)
{
    int size = 1 << (mask & 15);
    for (int i = 0; i < n; i++) {
        if (!(mask & 15)) map[i] = i;
        else map[i] = mask & 0x80 && i & size ? size - 1 - (i & (size - 1)) : i & (size - 1);
    }
}

/* One picture: line by line to plain texels, then into the 32-byte blocks of GX. */
static void decode(u8 *out, const GfxTile *t, const Key *k, int w, int h)
{
    static u32 raw[1024 + 8], texel32[1024];
    static u16 smap[1024], tmap[1024], pal[256];
    u16 *texel16 = (u16 *)texel32;
    u8 *texel8 = (u8 *)texel32;
    int src_w = k->mask_s ? 1 << (k->mask_s & 15) : w, bytes = row_bytes(t, src_w);
    int ci = k->pal != NULL;
    build_map(smap, w, k->mask_s);
    build_map(tmap, h, k->mask_t);
    if (ci) {
        const u16 *p = (const u16 *)k->pal;
        int ia = (G.om0 >> 14 & 3) == 3;
        for (int i = 0; i < (t->siz ? 256 : 16); i++) {
            u32 c = p[i];
            if (!ia) pal[i] = to_rgb5a3(c);
            else { u32 y = c >> 12, a = c >> 5 & 7; pal[i] = a << 12 | y << 8 | y << 4 | y; }
        }
    }
    int kind = ci ? 2 : t->siz == 3 ? 3 : t->siz == 2 ? 2 : t->siz == 1 ? 1 : t->fmt == 3 ? 1 : 0;   /* 4, 8, 16, 32 bits in GX */
    int bw = kind == 0 ? 8 : kind == 1 ? 8 : 4, bh = kind == 0 ? 8 : 4;     /* size of a block in texels */
    int pw = (w + bw - 1) & ~(bw - 1), blocks = pw / bw;
    u32 row_size = blocks * (kind == 3 ? 64 : 32);
    memset(out, 0, row_size * ((h + bh - 1) / bh));

    for (int y = 0; y < h; y++) {
        int swap = 0;
        const u8 *src = line_in_ram(t, tmap[y], &swap);
        const u32 *s = (const u32 *)src;
        if (src) {
            int n = (bytes + 7) >> 3;
            if ((u32)src & 3 || swap) {
                if (swap && t->siz == 3) for (int i = 0; i < (bytes + 15) >> 4; i++) {
                    raw[i * 4] = s[i * 4 + 2]; raw[i * 4 + 1] = s[i * 4 + 3]; raw[i * 4 + 2] = s[i * 4]; raw[i * 4 + 3] = s[i * 4 + 1];
                }
                else if (swap) for (int i = 0; i < n; i++) { u32 a = s[i * 2]; raw[i * 2] = s[i * 2 + 1]; raw[i * 2 + 1] = a; }
                else memcpy(raw, src, t->siz == 3 ? bytes : n * 8);
                s = raw;
            }
        } else if (!y) memset(raw, 0, bytes), s = raw;
        else s = raw;
        const u8 *s8 = (const u8 *)s;
        const u16 *s16 = (const u16 *)s;
        u8 *row = out + (y / bh) * row_size;
        int sub = y % bh;

        switch (kind) {
        case 0:     /* I4 */
            for (int x = 0; x < w; x++) { int i = smap[x]; texel8[x] = s8[i >> 1] >> (i & 1 ? 0 : 4) & 15; }
            for (int x = w; x < pw; x++) texel8[x] = texel8[w - 1];
            for (int b = 0; b < blocks; b++) {
                u8 *d = row + b * 32 + sub * 4;
                const u8 *p = texel8 + b * 8;
                for (int i = 0; i < 4; i++) d[i] = p[i * 2] << 4 | p[i * 2 + 1];
            }
            break;
        case 1:     /* I8, IA8, IA4 */
            if (t->siz == 0) for (int x = 0; x < w; x++) {
                int i = smap[x], c = s8[i >> 1] >> (i & 1 ? 0 : 4) & 15;
                texel8[x] = (c & 1 ? 0xF0 : 0) | (c & 14) | c >> 3;
            }
            else if (t->fmt == 3) for (int x = 0; x < w; x++) { u32 c = s8[smap[x]]; texel8[x] = c << 4 | c >> 4; }
            else for (int x = 0; x < w; x++) texel8[x] = s8[smap[x]];
            for (int x = w; x < pw; x++) texel8[x] = texel8[w - 1];
            for (int b = 0; b < blocks; b++) {
                u32 *d = (u32 *)(row + b * 32 + sub * 8), *p = texel32 + b * 2;
                d[0] = p[0]; d[1] = p[1];
            }
            break;
        case 2:     /* RGBA16, IA16, palettes */
            if (ci && t->siz == 0) for (int x = 0; x < w; x++) { int i = smap[x]; texel16[x] = pal[s8[i >> 1] >> (i & 1 ? 0 : 4) & 15]; }
            else if (ci) for (int x = 0; x < w; x++) texel16[x] = pal[s8[smap[x] << (t->siz - 1)]];
            else if (t->fmt == 3) for (int x = 0; x < w; x++) { u32 c = s16[smap[x]]; texel16[x] = c << 8 | c >> 8; }
            else for (int x = 0; x < w; x++) texel16[x] = to_rgb5a3(s16[smap[x]]);
            for (int x = w; x < pw; x++) texel16[x] = texel16[w - 1];
            for (int b = 0; b < blocks; b++) {
                u32 *d = (u32 *)(row + b * 32 + sub * 8), *p = texel32 + b * 2;
                d[0] = p[0]; d[1] = p[1];
            }
            break;
        default:    /* RGBA32: alpha and red in the first half of a block, green and blue in the second */
            for (int x = 0; x < w; x++) texel32[x] = s[smap[x]];
            for (int x = w; x < pw; x++) texel32[x] = texel32[w - 1];
            for (int b = 0; b < blocks; b++) {
                u16 *d = (u16 *)(row + b * 64 + sub * 8);
                for (int i = 0; i < 4; i++) {
                    u32 c = texel32[b * 4 + i];
                    d[i] = c << 8 | c >> 24;
                    d[i + 16] = c >> 8;
                }
            }
        }
    }
}

static int gx_format(const GfxTile *t, int ci)
{
    if (ci) return GX_TF_RGB5A3;
    switch (t->siz) {
    case 0: return t->fmt == 3 ? GX_TF_IA4 : GX_TF_I4;
    case 1: return t->fmt == 3 ? GX_TF_IA4 : GX_TF_I8;
    case 2: return t->fmt == 3 ? GX_TF_IA8 : GX_TF_RGB5A3;
    default: return GX_TF_RGBA8;
    }
}

/* ---- From a tile to a texture ---- */

/* One direction of a tile: size of the picture, how GX repeats it, and what has to be repeated inside of it */
static void direction(int lo, int hi, int cm, int mask, int limit, u16 *size, u8 *wrap, u8 *inner)
{
    int n = ((hi - lo) >> 2) + 1, period = 1 << mask;
    if (n < 1) n = 1;
    *inner = 0;
    if (mask > 10 || !mask) {               /* clamped to the tile */
        *size = n < limit ? n : limit;
        *wrap = GX_CLAMP;
    } else if (cm & 2 && n <= period) {
        *size = n;
        *wrap = GX_CLAMP;
    } else if (cm & 2 && n <= 256) {        /* repeats, but not for ever */
        *size = n;
        *wrap = GX_CLAMP;
        *inner = mask | (cm & 1) << 7;
    } else {
        *size = period;
        *wrap = cm & 1 ? GX_MIRROR : GX_REPEAT;
    }
}

int tex_bind(int map, int tile, int mips, int linear, f32 *inv_w, f32 *inv_h)
{
    const GfxTile *t = &G.tile[tile & 7];
    Key k;
    int swap = 0, bits = 4 << t->siz;
    int ci = G.om0 >> 14 & 2 && t->siz < 2;
    memset(&k, 0, sizeof k);
    k.first = line_in_ram(t, 0, &swap);
    if (!k.first) return 0;
    const Load *l = find_load(t->tmem);
    int unit = t->siz == 3 ? 128 : 64;      /* bits of a line per word of TMEM */
    int max_w = t->line ? t->line * unit / bits : 1024;
    int max_h = t->line ? (l->tmem + l->words - t->tmem) / t->line : 1;
    if (max_h < 1) max_h = 1;
    if (max_w > 1024) max_w = 1024;
    if (max_h > 1024) max_h = 1024;
    direction(t->uls, t->lrs, t->cms, t->masks, max_w, &k.w, &k.wrap_s, &k.mask_s);
    direction(t->ult, t->lrt, t->cmt, t->maskt, max_h, &k.h, &k.wrap_t, &k.mask_t);
    k.line = t->line;
    k.fmt = t->fmt; k.siz = t->siz;
    k.swap = l->swapped;
    if (ci) {
        k.pal = palette[t->siz ? 0 : t->pal];
        k.fmt = 8 | (G.om0 >> 14 & 3);
    }
    int lines = k.mask_t ? 1 << (k.mask_t & 15) : k.h, width = k.mask_s ? 1 << (k.mask_s & 15) : k.w;
    if (lines > max_h) lines = max_h;
    k.last = line_in_ram(t, lines - 1, &swap);

    /* smaller sizes: only where each tile really is half as large, as GX has it */
    if (mips) {
        int n = 0;
        if (!(k.w & (k.w - 1)) && !(k.h & (k.h - 1)) && !k.mask_s && !k.mask_t)
            for (; n < mips && tile + n + 1 < 8; n++) {
                const GfxTile *u = &G.tile[tile + n + 1];
                int w = k.w >> (n + 1), h = k.h >> (n + 1);
                if (w < 1 || h < 1 || u->shifts != t->shifts + n + 1 || u->siz != t->siz || u->fmt != t->fmt || !find_load(u->tmem)) break;
            }
        k.mips = n;
    }

    *inv_w = 1.0f / k.w;
    *inv_h = 1.0f / k.h;
    gfx_stats.textures++;

    Entry *e = bound[map];
    if (!e || memcmp(&e->key, &k, sizeof k)) {
        for (e = bucket[hash_key(&k)]; e; e = e->next) if (!memcmp(&e->key, &k, sizeof k)) break;
    }
    int fresh = 0;
    if (!e) {
        int fmt = gx_format(t, ci);
        e = new_entry(GX_GetTexBufferSize(k.w, k.h, fmt, k.mips != 0, k.mips + 1), map ? bound[0] : NULL);
        if (!e) return 0;
        e->key = k;
        e->next = bucket[hash_key(&k)];
        bucket[hash_key(&k)] = e;
        e->gxfmt = fmt;
        e->sum = check_sum(&k, t, lines, width);
        fresh = 1;
    } else if (e->frame != frame) {
        u32 sum = check_sum(&k, t, lines, width);
        fresh = sum != e->sum;
        e->sum = sum;
    }
    e->frame = frame;
    if (fresh) {
        u8 *d = e->data;
        gfx_stats.decoded++;
        for (int i = 0; i <= k.mips; i++) {
            int w = k.w >> i, h = k.h >> i;
            decode(d, &G.tile[tile + i], &k, w, h);
            d += GX_GetTexBufferSize(w, h, e->gxfmt, GX_FALSE, 0);
        }
        DCFlushRange(e->data, e->size);
        GX_InvalidateTexAll();
        GX_InitTexObj(&e->obj, e->data, k.w, k.h, e->gxfmt, k.wrap_s, k.wrap_t, k.mips != 0);
        e->linear = 2;
        bound[0] = bound[1] = NULL;
    }
    if (e->linear != linear) {
        e->linear = linear;
        GX_InitTexObjLOD(&e->obj, k.mips ? linear ? GX_LIN_MIP_LIN : GX_NEAR_MIP_NEAR : linear ? GX_LINEAR : GX_NEAR, linear ? GX_LINEAR : GX_NEAR,
                         0, k.mips, 0, GX_DISABLE, GX_DISABLE, GX_ANISO_1);
        bound[0] = bound[1] = NULL;
    }
    if (bound[map] != e) {
        bound[map] = e;
        GX_LoadTexObj(&e->obj, map ? GX_TEXMAP1 : GX_TEXMAP0);
    }
    return 1;
}
