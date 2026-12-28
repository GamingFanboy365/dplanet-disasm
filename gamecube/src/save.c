/* The save chip: 128 KB of flash memory in 8 sectors of 16 KB. The game talks to it with commands, erases a sector and
   writes pages of 128 bytes; it uses at most the first 8 KB of a sector. These are kept in one file on a memory card.
   Without a card the game can save too, but only until the console is switched off. */
#include <gccore.h>
#include <malloc.h>
#include <string.h>
#include "os.h"

#define SECTORS 8
#define SECTOR 0x4000u
#define KEPT 0x2000u        /* also the size of a block of the card */
#define PAGE 128u
#define FILE_NAME "DinosaurPlanet"
#define FILE_SIZE (KEPT * (1 + SECTORS))

static u8 image[SECTORS * KEPT] ATTRIBUTE_ALIGN(32);
static u8 page[PAGE];
static u32 mode, status, erase;
static vu32 dirty, changed;     /* bits of changed sectors; time of the last change */

/* The chip is seen at two addresses: commands at +0x10000, status and data at +0 */
void flash_command(u32 at, u32 value)
{
    u32 n = value & 0xFFFF;
    if (!(at & 0x10000)) {
        if (!value) status = 0;
        return;
    }
    mode = value >> 24;
    switch (mode) {
    case 0x4B:                  /* page in the sector to erase */
        erase = n / (SECTOR / PAGE);
        break;
    case 0x3C:                  /* everything */
        erase = SECTORS;
        break;
    case 0x78:
        if (erase == SECTORS) memset(image, 0xFF, sizeof image);
        else if (erase < SECTORS) memset(image + erase * KEPT, 0xFF, KEPT);
        dirty |= erase == SECTORS ? (1 << SECTORS) - 1 : 1 << erase;
        changed = os_fields;
        status = 8;
        break;
    case 0xA5: {                /* write the page sent before */
        u32 sector = n / (SECTOR / PAGE), in = n % (SECTOR / PAGE) * PAGE;
        if (sector < SECTORS && in < KEPT) {
            for (u32 i = 0; i < PAGE; i++) image[sector * KEPT + in + i] &= page[i];
            dirty |= 1 << sector;
            changed = os_fields;
        } else SYS_Report("save: page %u is not kept\n", (unsigned)n);
        status = 4;
        break;
    }
    }
}

u32 flash_status(void) { return status; }

void flash_dma(u32 at, u32 ram, u32 size, int write)
{
    if (write) {
        memcpy(page, (void *)ram, size < PAGE ? size : PAGE);
        return;
    }
    if (mode == 0xE1) {         /* number of the chip: the kind with addresses in bytes */
        S32(ram, 0x11118001);
        S32(ram + 4, 0x00C2001D);
        return;
    }
    at &= 0x1FFFF;
    for (u32 i = 0; i < size; i++, at = (at + 1) & 0x1FFFF)
        S8(ram + i, at % SECTOR < KEPT ? image[at / SECTOR * KEPT + at % SECTOR] : 0xFF);
}

/* ---- Memory card ---- */
static void *work;

static int mount(int slot)
{
    s32 size, sector;
    if (CARD_ProbeEx(slot, &size, &sector) == CARD_ERROR_NOCARD) return 0;
    if (!work) work = memalign(32, CARD_WORKAREA_SIZE);
    s32 r = CARD_Mount(slot, work, NULL);
    if (r == CARD_ERROR_READY && CARD_GetSectorSize(slot, (u32 *)&sector) == CARD_ERROR_READY && sector == KEPT) return 1;
    if (r != CARD_ERROR_NOCARD) SYS_Report("save: card %c cannot be used (%d)\n", 'A' + slot, (int)r);
    CARD_Unmount(slot);
    return 0;
}

/* the first block of the file: what the card screen of the console shows */
static void describe(int slot, card_file *file, u8 *block)
{
    memset(block, 0, KEPT);
    strcpy((char *)block, "Dinosaur Planet");
    strcpy((char *)block + 32, "Saved games");
    if (CARD_Write(file, block, KEPT, 0) != CARD_ERROR_READY) return;
    card_stat st;
    if (CARD_GetStatus(slot, file->filenum, &st) != CARD_ERROR_READY) return;
    st.comment_addr = 0;
    st.icon_addr = -1;
    CARD_SetStatus(slot, file->filenum, &st);
}

/* Files of the saves on the card: read (write = 0) or write the sectors in "bits". 0 if there is no such card. */
static int transfer(int slot, u32 bits, int write)
{
    card_file file;
    int ok = 0;
    if (!mount(slot)) return 0;
    u8 *block = memalign(32, KEPT);
    s32 r = CARD_Open(slot, FILE_NAME, &file);
    if (r == CARD_ERROR_NOFILE && write) {
        r = CARD_Create(slot, FILE_NAME, FILE_SIZE, &file);
        if (r == CARD_ERROR_READY) {
            describe(slot, &file, block);
            bits = (1 << SECTORS) - 1;
        }
    }
    if (r == CARD_ERROR_READY) {
        ok = 1;
        for (int i = 0; i < SECTORS && ok; i++) {
            if (!(bits >> i & 1)) continue;
            u32 at = KEPT * (1 + i);
            if (write) memcpy(block, image + i * KEPT, KEPT);
            r = write ? CARD_Write(&file, block, KEPT, at) : CARD_Read(&file, block, KEPT, at);
            if (r != CARD_ERROR_READY) ok = 0;
            else if (!write) memcpy(image + i * KEPT, block, KEPT);
        }
        CARD_Close(&file);
    }
    if (r != CARD_ERROR_READY && r != CARD_ERROR_NOFILE) SYS_Report("save: card %c, error %d\n", 'A' + slot, (int)r);
    CARD_Unmount(slot);
    free(block);
    return ok;
}

static int card;                /* the slot that was used last */

void save_init(void)
{
    memset(image, 0xFF, sizeof image);
    CARD_Init("DPLE", "01");
    for (int slot = 0; slot < 2; slot++)
        if (transfer(slot, (1 << SECTORS) - 1, 0)) {
            card = slot;
            return;
        }
}

void save_tick(void)
{
    static u32 tried;
    if (!dirty || os_fields - changed < 30 || (tried && os_fields - tried < 300)) return;
    u32 bits = dirty;
    dirty = 0;
    tried = 0;
    if (transfer(card, bits, 1)) return;
    if (transfer(card ^ 1, (1 << SECTORS) - 1, 1)) {
        card ^= 1;
        return;
    }
    dirty |= bits;              /* later, perhaps somebody puts in a card */
    tried = os_fields | 1;
}
