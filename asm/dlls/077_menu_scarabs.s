# DLL 77 (id 0x4D): menu_scarabs (menu 14: scarab icon and number still to catch in the ShopKeeper's scarab game (SPShopKeeper asks for it))
# text 0x2C0, rodata 0x10, data 0x0, bss 0x10
.include "dll.inc"

dll_header 3, 1, 0
dll_ctor   menu_scarabs_ctor
dll_dtor   menu_scarabs_dtor
dll_export menuScarabsEmptyUpdate  # 0
dll_export menuScarabsEmptyExport1  # 1
dll_export menuScarabsDraw  # 2
dll_header_end

dll_got
got_import texLoad, 0x10
got_import texFreeTexture, 0x14
got_import D_800A7D94, 0x18
got_import fontFormatNumber, 0x1C
got_import objGetPlayer, 0x20
got_import objGetNearestType, 0x24
got_import texDrawRectWhole, 0x28
got_import sprintf, 0x2C
got_import viGetSize, 0x30
got_import fontSetWindowCoords, 0x34
got_import fontClearWindow, 0x38
got_import fontSetWindowFont, 0x3C
got_import fontSetWindowTextColour, 0x40
got_import fontAddText, 0x44
got_import fontDrawWindow, 0x48
dll_gp_relocs
    .word menu_scarabs_ctor
    .word menu_scarabs_dtor
    .word menuScarabsDraw
dll_data_relocs
dll_got_end

dll_text

glabel menu_scarabs_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_texLoad($gp)
/* 0020 */ addiu  $a0, $zero, 0x47A
/* 0024 */ jalr   $t9
/* 0028 */ nop
/* 002C */ lw     $gp, 0x18($sp)
/* 0030 */ lw     $ra, 0x1C($sp)
/* 0034 */ lw     $at, GOT_bss($gp)
/* 0038 */ sw     $v0, %lo(bss_0)($at)
/* 003C */ jr     $ra
/* 0040 */ addiu  $sp, $sp, 0x20

glabel menu_scarabs_dtor
/* 0044 */ lui    $gp, 0x0
/* 0048 */ ori    $gp, $gp, 0x0
/* 004C */ nop
/* 0050 */ addiu  $sp, $sp, -0x20
/* 0054 */ sw     $ra, 0x1C($sp)
/* 0058 */ sw     $gp, 0x18($sp)
/* 005C */ sw     $a0, 0x20($sp)
/* 0060 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0064 */ lw     $a0, GOT_bss($gp)
/* 0068 */ jalr   $t9
/* 006C */ lw     $a0, %lo(bss_0)($a0)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ lw     $ra, 0x1C($sp)
/* 0078 */ addiu  $sp, $sp, 0x20
/* 007C */ jr     $ra
/* 0080 */ nop

# export 0, called per frame: returns 0
# export 0
glabel menuScarabsEmptyUpdate
/* 0084 */ or     $v0, $zero, $zero
/* 0088 */ jr     $ra
/* 008C */ nop

# does nothing
# export 1
glabel menuScarabsEmptyExport1
/* 0090 */ jr     $ra
/* 0094 */ nop

# Draws a number that it gets from the nearest object of group 0xA.
# export 2
glabel menuScarabsDraw
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x50
/* 00A8 */ sw     $ra, 0x2C($sp)
/* 00AC */ sw     $gp, 0x28($sp)
/* 00B0 */ sw     $a0, 0x50($sp)
/* 00B4 */ sw     $a1, 0x54($sp)
/* 00B8 */ sw     $a2, 0x58($sp)
/* 00BC */ lw     $t6, GOT_D_800A7D94($gp)
/* 00C0 */ lw     $at, GOT_ro($gp)
/* 00C4 */ sw     $zero, 0x40($sp)
/* 00C8 */ lb     $t6, 0x0($t6)
/* 00CC */ lwc1   $f4, %lo(ro_4)($at)
/* 00D0 */ sw     $zero, 0x38($sp)
/* 00D4 */ sw     $zero, 0x3C($sp)
/* 00D8 */ beqz   $t6, .LF4
/* 00DC */ swc1   $f4, 0x48($sp)
/* 00E0 */ lw     $t9, GOT_fontFormatNumber($gp)
/* 00E4 */ lw     $a0, 0x50($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x28($sp)
.LF4:
/* 00F4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x28($sp)
/* 0104 */ addiu  $a0, $zero, 0xA
/* 0108 */ or     $a1, $v0, $zero
/* 010C */ lw     $t9, GOT_objGetNearestType($gp)
/* 0110 */ addiu  $a2, $sp, 0x48
/* 0114 */ jalr   $t9
/* 0118 */ nop
/* 011C */ lw     $gp, 0x28($sp)
/* 0120 */ beqz   $v0, .L14C
/* 0124 */ or     $a0, $v0, $zero
/* 0128 */ lw     $t7, 0x68($v0)
/* 012C */ addiu  $a1, $sp, 0x40
/* 0130 */ addiu  $a2, $sp, 0x3C
/* 0134 */ lw     $t8, 0x0($t7)
/* 0138 */ addiu  $a3, $sp, 0x38
/* 013C */ lw     $t9, 0x54($t8)
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x28($sp)
.L14C:
/* 014C */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0150 */ lw     $a1, GOT_bss($gp)
/* 0154 */ addiu  $t0, $zero, 0xFF
/* 0158 */ sw     $t0, 0x18($sp)
/* 015C */ lw     $a0, 0x50($sp)
/* 0160 */ addiu  $a2, $zero, 0xFC
/* 0164 */ addiu  $a3, $zero, 0xC6
/* 0168 */ sw     $zero, 0x10($sp)
/* 016C */ sw     $zero, 0x14($sp)
/* 0170 */ sw     $zero, 0x1C($sp)
/* 0174 */ jalr   $t9
/* 0178 */ lw     $a1, %lo(bss_0)($a1)
/* 017C */ lw     $a3, 0x3C($sp)
/* 0180 */ lw     $t1, 0x38($sp)
/* 0184 */ lw     $t3, 0x40($sp)
/* 0188 */ lw     $gp, 0x28($sp)
/* 018C */ subu   $t2, $t1, $a3
/* 0190 */ addu   $a3, $t2, $t3
/* 0194 */ bgez   $a3, .L1A0
/* 0198 */ addiu  $a0, $sp, 0x4C
/* 019C */ or     $a3, $zero, $zero
.L1A0:
/* 01A0 */ lw     $t9, GOT_sprintf($gp)
/* 01A4 */ lw     $a1, GOT_ro($gp)
/* 01A8 */ or     $a2, $a3, $zero
/* 01AC */ sw     $a3, 0x3C($sp)
/* 01B0 */ jalr   $t9
/* 01B4 */ addiu  $a1, $a1, %lo(ro_0)
/* 01B8 */ lw     $gp, 0x28($sp)
/* 01BC */ lw     $t9, GOT_viGetSize($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x28($sp)
/* 01CC */ sw     $v0, 0x30($sp)
/* 01D0 */ lw     $t9, GOT_viGetSize($gp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x28($sp)
/* 01E0 */ lw     $a3, 0x30($sp)
/* 01E4 */ srl    $t5, $v0, 16
/* 01E8 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 01EC */ andi   $t4, $a3, 0xFFFF
/* 01F0 */ or     $a3, $t4, $zero
/* 01F4 */ sw     $t5, 0x10($sp)
/* 01F8 */ addiu  $a0, $zero, 0x1
/* 01FC */ or     $a1, $zero, $zero
/* 0200 */ jalr   $t9
/* 0204 */ or     $a2, $zero, $zero
/* 0208 */ lw     $gp, 0x28($sp)
/* 020C */ addiu  $a0, $zero, 0x1
/* 0210 */ lw     $t9, GOT_fontClearWindow($gp)
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ addiu  $a0, $zero, 0x1
/* 0224 */ addiu  $a1, $zero, 0x1
/* 0228 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x28($sp)
/* 0238 */ addiu  $t6, $zero, 0xFF
/* 023C */ addiu  $t7, $zero, 0xFF
/* 0240 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0244 */ sw     $t7, 0x14($sp)
/* 0248 */ sw     $t6, 0x10($sp)
/* 024C */ addiu  $a0, $zero, 0x1
/* 0250 */ addiu  $a1, $zero, 0xFF
/* 0254 */ addiu  $a2, $zero, 0xFF
/* 0258 */ jalr   $t9
/* 025C */ addiu  $a3, $zero, 0xFF
/* 0260 */ lw     $gp, 0x28($sp)
/* 0264 */ addiu  $t8, $zero, 0x1
/* 0268 */ sw     $t8, 0x10($sp)
/* 026C */ lw     $t9, GOT_fontAddText($gp)
/* 0270 */ addiu  $a0, $zero, 0x1
/* 0274 */ addiu  $a1, $zero, 0x10E
/* 0278 */ addiu  $a2, $zero, 0xCA
/* 027C */ addiu  $a3, $sp, 0x4C
/* 0280 */ jalr   $t9
/* 0284 */ sw     $zero, 0x14($sp)
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ lw     $a0, 0x50($sp)
/* 0290 */ lw     $a1, 0x54($sp)
/* 0294 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0298 */ lw     $a2, 0x58($sp)
/* 029C */ addiu  $a3, $zero, 0x1
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x28($sp)
/* 02AC */ lw     $ra, 0x2C($sp)
/* 02B0 */ addiu  $sp, $sp, 0x50
/* 02B4 */ jr     $ra
/* 02B8 */ nop
/* 02BC */ nop

dll_rodata
ro_0:
    .word 0x25326400
ro_4:
    .word 0x461C4000  # 10000f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
