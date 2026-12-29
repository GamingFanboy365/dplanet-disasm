/* Unpacks the program (the format is "deflate", RFC 1951) and returns where it starts. A loader needs half the time to read a
   packed program from an SD card. Nothing in here counts on memory being 0 or on a library. */
typedef unsigned char u8;
typedef unsigned short u16;
typedef unsigned int u32;

extern u32 arguments[6];
extern const u32 packed[];              /* address and size of the program, where it starts, then the packed bytes */

static const u8 *in;
static u32 bits, count;
#define FILL() while (count <= 24) bits |= (u32)*in++ << count, count += 8
static inline u32 take(u32 n) { u32 v = bits & ((1u << n) - 1); bits >>= n; count -= n; return v; }

/* All codes have up to 15 bits, so one look finds the symbol: symbol << 4 | length */
static u16 symbols[1 << 15], distances[1 << 15];
static inline u32 look(const u16 *table) { u32 e = table[bits & 0x7FFF]; bits >>= e & 15; count -= e & 15; return e >> 4; }

static void make(u16 *table, const u8 *length, u32 n)
{
    u32 code = 0;
    for (u32 size = 1; size < 16; size++, code <<= 1)
        for (u32 s = 0; s < n; s++) {
            if (length[s] != size) continue;
            u32 turned = 0;
            for (u32 b = 0; b < size; b++) turned |= (code >> b & 1) << (size - 1 - b);
            for (; turned < 1 << 15; turned += 1u << size) table[turned] = s << 4 | size;
            code++;
        }
}

static void read_codes(void)
{
    static const u8 order[19] = { 16, 17, 18, 0, 8, 7, 9, 6, 10, 5, 11, 4, 12, 3, 13, 2, 14, 1, 15 };
    static u8 length[320];
    FILL();
    u32 a = take(5) + 257, b = take(5) + 1, c = take(4) + 4, n = 0;
    for (u32 i = 0; i < 19; i++) {
        FILL();
        length[order[i]] = i < c ? take(3) : 0;
    }
    make(symbols, length, 19);
    while (n < a + b) {
        FILL();
        u32 s = look(symbols), value = 0, times = 1;
        if (s < 16) value = s;
        else if (s == 16) value = length[n - 1], times = 3 + take(2);
        else times = s == 17 ? 3 + take(3) : 11 + take(7);
        while (times--) length[n++] = value;
    }
    make(distances, length + a, b);
    make(symbols, length, a);
}

static void fixed_codes(void)
{
    static u8 length[288];
    for (u32 i = 0; i < 288; i++) length[i] = i < 144 ? 8 : i < 256 ? 9 : i < 280 ? 7 : 8;
    make(symbols, length, 288);
    for (u32 i = 0; i < 30; i++) length[i] = 5;
    make(distances, length, 30);
}

u32 unpack(void)
{
    u8 *start = (u8 *)packed[0], *end = start + packed[1], *to = start;
    in = (const u8 *)(packed + 3);
    bits = count = 0;
    for (u32 last = 0; !last;) {
        FILL();
        last = take(1);
        u32 kind = take(2);
        if (!kind) {
            in -= count >> 3;           /* not packed: goes on at the next whole byte */
            bits = count = 0;
            u32 n = in[0] | in[1] << 8;
            for (in += 4; n; n--) *to++ = *in++;
            continue;
        }
        if (kind == 2) read_codes();
        else fixed_codes();
        for (;;) {
            FILL();
            u32 s = look(symbols);
            if (s < 256) { *to++ = s; continue; }
            if (s == 256) break;
            u32 n, d, more;
            s -= 257;
            more = s < 8 || s == 28 ? 0 : (s >> 2) - 1;
            n = s < 8 ? s + 3 : s == 28 ? 258 : 3 + ((4 + (s & 3)) << more) + take(more);
            FILL();
            d = look(distances);
            FILL();
            more = d < 4 ? 0 : (d >> 1) - 1;
            d = d < 4 ? d + 1 : 1 + ((2 + (d & 1)) << more) + take(more);
            for (const u8 *from = to - d; n; n--) *to++ = *from++;
        }
    }
    u32 *into = (u32 *)packed[2];
    if (into[1] == 0x5F617267)          /* "_arg" */
        for (int i = 0; i < 6; i++) into[2 + i] = arguments[i];
    for (u8 *p = start; p < end; p += 32) __asm__ volatile("dcbst 0, %0" : : "r"(p));
    __asm__ volatile("sync");
    for (u8 *p = start; p < end; p += 32) __asm__ volatile("icbi 0, %0" : : "r"(p));
    __asm__ volatile("sync; isync");
    return packed[2];
}
