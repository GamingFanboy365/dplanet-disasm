# DLL 79 (id 0x4F): menu_warp (WARP / SWAP / SHOP: text 511)
# text 0x1360, rodata 0x0, data 0x10, bss 0x30
.include "dll.inc"

dll_header 4, 1, 1
dll_ctor   menu_warp_ctor
dll_dtor   menu_warp_dtor
dll_export menuWarpUpdate  # 0
dll_export menuWarpEmptyExport1  # 1
dll_export menuWarpDraw  # 2
dll_export menuWarpSetPage  # 3
dll_header_end

dll_got
got_import texLoad, 0x10
got_import gDLL_gametext, 0x14
got_import texFreeTexture, 0x18
got_import mmFree, 0x1C
got_import D_8008C958, 0x20
got_import viGetSize, 0x24
got_import fontSetWindowCoords, 0x28
got_import fontClearWindow, 0x2C
got_import fontSetWindowFont, 0x30
got_import texDrawRectWhole, 0x34
got_import fontSetWindowTextColour, 0x38
got_import fontAddText, 0x3C
got_import fontDrawWindow, 0x40
dll_gp_relocs
    .word menu_warp_ctor
    .word menu_warp_dtor
    .word menuWarpUpdate
    .word menuWarpDraw
    .word menuWarpSetPage
dll_data_relocs
dll_got_end

dll_text

glabel menu_warp_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_texLoad($gp)
/* 0020 */ addiu  $a0, $zero, 0x274
/* 0024 */ jalr   $t9
/* 0028 */ nop
/* 002C */ lw     $gp, 0x18($sp)
/* 0030 */ addiu  $t6, $zero, 0x28
/* 0034 */ lui    $t8, 0x4
/* 0038 */ lw     $v1, GOT_bss($gp)
/* 003C */ lw     $at, GOT_bss($gp)
/* 0040 */ addiu  $a0, $zero, 0x275
/* 0044 */ addiu  $v1, $v1, %lo(bss_4)
/* 0048 */ sw     $v0, 0x0($v1)
/* 004C */ sh     $t6, 0xE($v0)
/* 0050 */ lw     $t9, GOT_texLoad($gp)
/* 0054 */ sw     $t8, %lo(bss_10)($at)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ addiu  $t9, $zero, 0x28
/* 0068 */ lui    $t1, 0x4
/* 006C */ lw     $v1, GOT_bss($gp)
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ addiu  $a0, $zero, 0x4FA
/* 0078 */ addiu  $v1, $v1, %lo(bss_8)
/* 007C */ sw     $v0, 0x0($v1)
/* 0080 */ sh     $t9, 0xE($v0)
/* 0084 */ lw     $t9, GOT_texLoad($gp)
/* 0088 */ sw     $t1, %lo(bss_14)($at)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ addiu  $t2, $zero, 0x28
/* 009C */ lui    $t4, 0x4
/* 00A0 */ lw     $v1, GOT_bss($gp)
/* 00A4 */ lw     $t5, GOT_gDLL_gametext($gp)
/* 00A8 */ lw     $at, GOT_bss($gp)
/* 00AC */ addiu  $v1, $v1, %lo(bss_C)
/* 00B0 */ sw     $v0, 0x0($v1)
/* 00B4 */ sh     $t2, 0xE($v0)
/* 00B8 */ lw     $t5, 0x0($t5)
/* 00BC */ sw     $t4, %lo(bss_18)($at)
/* 00C0 */ addiu  $a0, $zero, 0x1FF
/* 00C4 */ lw     $t6, 0x0($t5)
/* 00C8 */ lw     $t9, 0x14($t6)  # gDLL_gametext[4]
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ mtc1   $zero, $f4
/* 00DC */ lw     $ra, 0x1C($sp)
/* 00E0 */ lw     $at, GOT_bss($gp)
/* 00E4 */ sw     $v0, %lo(bss_1C)($at)
/* 00E8 */ lw     $at, GOT_bss($gp)
/* 00EC */ swc1   $f4, %lo(bss_20)($at)
/* 00F0 */ jr     $ra
/* 00F4 */ addiu  $sp, $sp, 0x20

glabel menu_warp_dtor
/* 00F8 */ lui    $gp, 0x0
/* 00FC */ ori    $gp, $gp, 0x0
/* 0100 */ nop
/* 0104 */ addiu  $sp, $sp, -0x20
/* 0108 */ sw     $ra, 0x1C($sp)
/* 010C */ sw     $gp, 0x18($sp)
/* 0110 */ sw     $a0, 0x20($sp)
/* 0114 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0118 */ lw     $a0, GOT_bss($gp)
/* 011C */ jalr   $t9
/* 0120 */ lw     $a0, %lo(bss_4)($a0)
/* 0124 */ lw     $gp, 0x18($sp)
/* 0128 */ lw     $t9, GOT_texFreeTexture($gp)
/* 012C */ lw     $a0, GOT_bss($gp)
/* 0130 */ jalr   $t9
/* 0134 */ lw     $a0, %lo(bss_8)($a0)
/* 0138 */ lw     $gp, 0x18($sp)
/* 013C */ lw     $t9, GOT_texFreeTexture($gp)
/* 0140 */ lw     $a0, GOT_bss($gp)
/* 0144 */ jalr   $t9
/* 0148 */ lw     $a0, %lo(bss_C)($a0)
/* 014C */ lw     $gp, 0x18($sp)
/* 0150 */ lw     $t9, GOT_mmFree($gp)
/* 0154 */ lw     $a0, GOT_bss($gp)
/* 0158 */ jalr   $t9
/* 015C */ lw     $a0, %lo(bss_1C)($a0)
/* 0160 */ lw     $gp, 0x18($sp)
/* 0164 */ lw     $ra, 0x1C($sp)
/* 0168 */ addiu  $sp, $sp, 0x20
/* 016C */ jr     $ra
/* 0170 */ nop

# Per frame: opacity.
# export 0
glabel menuWarpUpdate
/* 0174 */ lui    $gp, 0x0
/* 0178 */ ori    $gp, $gp, 0x0
/* 017C */ nop
/* 0180 */ lw     $t6, GOT_bss($gp)
/* 0184 */ lbu    $t6, %lo(bss_0)($t6)
/* 0188 */ bnez   $t6, .L1BC
/* 018C */ nop
/* 0190 */ lw     $at, GOT_D_8008C958($gp)
/* 0194 */ lw     $v0, GOT_bss($gp)
/* 0198 */ lwc1   $f4, 0x0($at)
/* 019C */ lui    $at, 0x4100
/* 01A0 */ mtc1   $at, $f6
/* 01A4 */ addiu  $v0, $v0, %lo(bss_20)
/* 01A8 */ lwc1   $f10, 0x0($v0)
/* 01AC */ mul.s  $f8, $f4, $f6
/* 01B0 */ sub.s  $f16, $f10, $f8
/* 01B4 */ b      .L1E4
/* 01B8 */ swc1   $f16, 0x0($v0)
.L1BC:
/* 01BC */ lw     $at, GOT_D_8008C958($gp)
/* 01C0 */ lw     $v0, GOT_bss($gp)
/* 01C4 */ lwc1   $f18, 0x0($at)
/* 01C8 */ lui    $at, 0x4100
/* 01CC */ mtc1   $at, $f4
/* 01D0 */ addiu  $v0, $v0, %lo(bss_20)
/* 01D4 */ lwc1   $f10, 0x0($v0)
/* 01D8 */ mul.s  $f6, $f18, $f4
/* 01DC */ add.s  $f8, $f10, $f6
/* 01E0 */ swc1   $f8, 0x0($v0)
.L1E4:
/* 01E4 */ lui    $at, 0x437F
/* 01E8 */ mtc1   $at, $f2
/* 01EC */ lwc1   $f0, 0x0($v0)
/* 01F0 */ c.lt.s $f2, $f0
/* 01F4 */ nop
/* 01F8 */ bc1fl  .L20C
/* 01FC */ mtc1   $zero, $f2
/* 0200 */ b      .L224
/* 0204 */ swc1   $f2, 0x0($v0)
/* 0208 */ mtc1   $zero, $f2
.L20C:
/* 020C */ nop
/* 0210 */ c.lt.s $f0, $f2
/* 0214 */ nop
/* 0218 */ bc1fl  .L228
/* 021C */ or     $v0, $zero, $zero
/* 0220 */ swc1   $f2, 0x0($v0)
.L224:
/* 0224 */ or     $v0, $zero, $zero
.L228:
/* 0228 */ jr     $ra
/* 022C */ nop

# does nothing
# export 1
glabel menuWarpEmptyExport1
/* 0230 */ jr     $ra
/* 0234 */ nop

# Draws the hints of the open page.
# export 2
glabel menuWarpDraw
/* 0238 */ lui    $gp, 0x0
/* 023C */ ori    $gp, $gp, 0x0
/* 0240 */ nop
/* 0244 */ addiu  $sp, $sp, -0x30
/* 0248 */ sw     $ra, 0x2C($sp)
/* 024C */ sw     $gp, 0x28($sp)
/* 0250 */ sw     $s0, 0x24($sp)
/* 0254 */ sw     $a0, 0x30($sp)
/* 0258 */ sw     $a1, 0x34($sp)
/* 025C */ sw     $a2, 0x38($sp)
/* 0260 */ lw     $t9, GOT_viGetSize($gp)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ or     $s0, $v0, $zero
/* 0274 */ lw     $t9, GOT_viGetSize($gp)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x28($sp)
/* 0284 */ srl    $t6, $v0, 16
/* 0288 */ sw     $t6, 0x10($sp)
/* 028C */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0290 */ addiu  $a0, $zero, 0x1
/* 0294 */ or     $a1, $zero, $zero
/* 0298 */ or     $a2, $zero, $zero
/* 029C */ jalr   $t9
/* 02A0 */ andi   $a3, $s0, 0xFFFF
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ addiu  $a0, $zero, 0x1
/* 02AC */ lw     $t9, GOT_fontClearWindow($gp)
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ lw     $gp, 0x28($sp)
/* 02BC */ addiu  $a0, $zero, 0x1
/* 02C0 */ addiu  $a1, $zero, 0x1
/* 02C4 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x28($sp)
/* 02D4 */ addiu  $at, $zero, 0x1
/* 02D8 */ lw     $a0, 0x30($sp)
/* 02DC */ lw     $v0, GOT_bss($gp)
/* 02E0 */ addiu  $a2, $zero, 0x9D
/* 02E4 */ addiu  $t4, $zero, 0x1
/* 02E8 */ lbu    $v0, %lo(bss_0)($v0)
/* 02EC */ beq    $v0, $at, .LAB0
/* 02F0 */ addiu  $at, $zero, 0x2
/* 02F4 */ beq    $v0, $at, .L6E8
/* 02F8 */ lw     $a0, 0x30($sp)
/* 02FC */ addiu  $at, $zero, 0x3
/* 0300 */ beq    $v0, $at, .L31C
/* 0304 */ lw     $a0, 0x30($sp)
/* 0308 */ addiu  $at, $zero, 0x4
/* 030C */ beq    $v0, $at, .LE28
/* 0310 */ lw     $a0, 0x30($sp)
/* 0314 */ b      .L1310
/* 0318 */ nop
.L31C:
/* 031C */ lw     $at, GOT_bss($gp)
/* 0320 */ cfc1   $t9, $31
/* 0324 */ addiu  $t0, $zero, 0x1
/* 0328 */ ctc1   $t0, $31
/* 032C */ lwc1   $f4, %lo(bss_20)($at)
/* 0330 */ lw     $t7, GOT_data($gp)
/* 0334 */ lw     $a1, GOT_bss($gp)
/* 0338 */ cvt.w.s $f6, $f4
/* 033C */ lw     $t7, %lo(data_4)($t7)
/* 0340 */ addiu  $a2, $zero, 0x1E
/* 0344 */ addiu  $a3, $zero, 0x8E
/* 0348 */ cfc1   $t0, $31
/* 034C */ sra    $t8, $t7, 8
/* 0350 */ sw     $t8, 0x14($sp)
/* 0354 */ andi   $t0, $t0, 0x78
/* 0358 */ sw     $zero, 0x10($sp)
/* 035C */ beqz   $t0, .L3AC
/* 0360 */ lw     $a1, %lo(bss_8)($a1)
/* 0364 */ lui    $at, 0x4F00
/* 0368 */ mtc1   $at, $f6
/* 036C */ addiu  $t0, $zero, 0x1
/* 0370 */ sub.s  $f6, $f4, $f6
/* 0374 */ ctc1   $t0, $31
/* 0378 */ nop
/* 037C */ cvt.w.s $f6, $f6
/* 0380 */ cfc1   $t0, $31
/* 0384 */ nop
/* 0388 */ andi   $t0, $t0, 0x78
/* 038C */ bnez   $t0, .L3A4
/* 0390 */ nop
/* 0394 */ mfc1   $t0, $f6
/* 0398 */ lui    $at, 0x8000
/* 039C */ b      .L3BC
/* 03A0 */ or     $t0, $t0, $at
.L3A4:
/* 03A4 */ b      .L3BC
/* 03A8 */ addiu  $t0, $zero, -0x1
.L3AC:
/* 03AC */ mfc1   $t0, $f6
/* 03B0 */ nop
/* 03B4 */ bltz   $t0, .L3A4
/* 03B8 */ nop
.L3BC:
/* 03BC */ ctc1   $t9, $31
/* 03C0 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 03C4 */ andi   $t1, $t0, 0xFF
/* 03C8 */ sw     $t1, 0x18($sp)
/* 03CC */ jalr   $t9
/* 03D0 */ sw     $zero, 0x1C($sp)
/* 03D4 */ lw     $gp, 0x28($sp)
/* 03D8 */ cfc1   $t4, $31
/* 03DC */ addiu  $t5, $zero, 0x1
/* 03E0 */ lw     $at, GOT_bss($gp)
/* 03E4 */ ctc1   $t5, $31
/* 03E8 */ lw     $t2, GOT_data($gp)
/* 03EC */ lwc1   $f8, %lo(bss_20)($at)
/* 03F0 */ lw     $a1, GOT_bss($gp)
/* 03F4 */ lw     $t2, %lo(data_0)($t2)
/* 03F8 */ cvt.w.s $f10, $f8
/* 03FC */ lw     $a0, 0x30($sp)
/* 0400 */ sra    $t3, $t2, 8
/* 0404 */ sw     $t3, 0x14($sp)
/* 0408 */ cfc1   $t5, $31
/* 040C */ addiu  $a2, $zero, 0x1E
/* 0410 */ addiu  $a3, $zero, 0xA8
/* 0414 */ andi   $t5, $t5, 0x78
/* 0418 */ sw     $zero, 0x10($sp)
/* 041C */ beqz   $t5, .L46C
/* 0420 */ lw     $a1, %lo(bss_4)($a1)
/* 0424 */ lui    $at, 0x4F00
/* 0428 */ mtc1   $at, $f10
/* 042C */ addiu  $t5, $zero, 0x1
/* 0430 */ sub.s  $f10, $f8, $f10
/* 0434 */ ctc1   $t5, $31
/* 0438 */ nop
/* 043C */ cvt.w.s $f10, $f10
/* 0440 */ cfc1   $t5, $31
/* 0444 */ nop
/* 0448 */ andi   $t5, $t5, 0x78
/* 044C */ bnez   $t5, .L464
/* 0450 */ nop
/* 0454 */ mfc1   $t5, $f10
/* 0458 */ lui    $at, 0x8000
/* 045C */ b      .L47C
/* 0460 */ or     $t5, $t5, $at
.L464:
/* 0464 */ b      .L47C
/* 0468 */ addiu  $t5, $zero, -0x1
.L46C:
/* 046C */ mfc1   $t5, $f10
/* 0470 */ nop
/* 0474 */ bltz   $t5, .L464
/* 0478 */ nop
.L47C:
/* 047C */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0480 */ ctc1   $t4, $31
/* 0484 */ andi   $t6, $t5, 0xFF
/* 0488 */ sw     $t6, 0x18($sp)
/* 048C */ jalr   $t9
/* 0490 */ sw     $zero, 0x1C($sp)
/* 0494 */ lw     $gp, 0x28($sp)
/* 0498 */ cfc1   $t8, $31
/* 049C */ addiu  $t9, $zero, 0x1
/* 04A0 */ lw     $at, GOT_bss($gp)
/* 04A4 */ ctc1   $t9, $31
/* 04A8 */ addiu  $t7, $zero, 0xFF
/* 04AC */ lwc1   $f16, %lo(bss_20)($at)
/* 04B0 */ lui    $at, 0x4F00
/* 04B4 */ sw     $t7, 0x10($sp)
/* 04B8 */ cvt.w.s $f18, $f16
/* 04BC */ addiu  $a0, $zero, 0x1
/* 04C0 */ addiu  $a1, $zero, 0xFF
/* 04C4 */ addiu  $a2, $zero, 0xD7
/* 04C8 */ cfc1   $t9, $31
/* 04CC */ addiu  $a3, $zero, 0x3D
/* 04D0 */ andi   $t9, $t9, 0x78
/* 04D4 */ beql   $t9, $zero, .L524
/* 04D8 */ mfc1   $t9, $f18
/* 04DC */ mtc1   $at, $f18
/* 04E0 */ addiu  $t9, $zero, 0x1
/* 04E4 */ sub.s  $f18, $f16, $f18
/* 04E8 */ ctc1   $t9, $31
/* 04EC */ nop
/* 04F0 */ cvt.w.s $f18, $f18
/* 04F4 */ cfc1   $t9, $31
/* 04F8 */ nop
/* 04FC */ andi   $t9, $t9, 0x78
/* 0500 */ bnez   $t9, .L518
/* 0504 */ nop
/* 0508 */ mfc1   $t9, $f18
/* 050C */ lui    $at, 0x8000
/* 0510 */ b      .L530
/* 0514 */ or     $t9, $t9, $at
.L518:
/* 0518 */ b      .L530
/* 051C */ addiu  $t9, $zero, -0x1
/* 0520 */ mfc1   $t9, $f18
.L524:
/* 0524 */ nop
/* 0528 */ bltz   $t9, .L518
/* 052C */ nop
.L530:
/* 0530 */ andi   $t0, $t9, 0xFF
/* 0534 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0538 */ ctc1   $t8, $31
/* 053C */ sw     $t0, 0x14($sp)
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $gp, 0x28($sp)
/* 054C */ addiu  $t3, $zero, 0x1
/* 0550 */ addiu  $a0, $zero, 0x1
/* 0554 */ lw     $s0, GOT_bss($gp)
/* 0558 */ lw     $t9, GOT_fontAddText($gp)
/* 055C */ addiu  $a1, $zero, 0x38
/* 0560 */ addiu  $s0, $s0, %lo(bss_1C)
/* 0564 */ lw     $t1, 0x0($s0)
/* 0568 */ addiu  $a2, $zero, 0x94
/* 056C */ lw     $t2, 0x8($t1)
/* 0570 */ lw     $a3, 0x10($t2)
/* 0574 */ sw     $zero, 0x14($sp)
/* 0578 */ jalr   $t9
/* 057C */ sw     $t3, 0x10($sp)
/* 0580 */ lw     $t4, 0x0($s0)
/* 0584 */ lw     $gp, 0x28($sp)
/* 0588 */ addiu  $t6, $zero, 0x1
/* 058C */ lw     $t5, 0x8($t4)
/* 0590 */ lw     $t9, GOT_fontAddText($gp)
/* 0594 */ addiu  $a0, $zero, 0x1
/* 0598 */ lw     $a3, 0xC($t5)
/* 059C */ sw     $zero, 0x14($sp)
/* 05A0 */ sw     $t6, 0x10($sp)
/* 05A4 */ addiu  $a1, $zero, 0x38
/* 05A8 */ jalr   $t9
/* 05AC */ addiu  $a2, $zero, 0xAE
/* 05B0 */ lw     $gp, 0x28($sp)
/* 05B4 */ cfc1   $t8, $31
/* 05B8 */ addiu  $t9, $zero, 0x1
/* 05BC */ lw     $at, GOT_bss($gp)
/* 05C0 */ ctc1   $t9, $31
/* 05C4 */ addiu  $t7, $zero, 0xFF
/* 05C8 */ lwc1   $f4, %lo(bss_20)($at)
/* 05CC */ lui    $at, 0x4F00
/* 05D0 */ sw     $t7, 0x10($sp)
/* 05D4 */ cvt.w.s $f6, $f4
/* 05D8 */ addiu  $a0, $zero, 0x1
/* 05DC */ or     $a1, $zero, $zero
/* 05E0 */ or     $a2, $zero, $zero
/* 05E4 */ cfc1   $t9, $31
/* 05E8 */ or     $a3, $zero, $zero
/* 05EC */ andi   $t9, $t9, 0x78
/* 05F0 */ beql   $t9, $zero, .L640
/* 05F4 */ mfc1   $t9, $f6
/* 05F8 */ mtc1   $at, $f6
/* 05FC */ addiu  $t9, $zero, 0x1
/* 0600 */ sub.s  $f6, $f4, $f6
/* 0604 */ ctc1   $t9, $31
/* 0608 */ nop
/* 060C */ cvt.w.s $f6, $f6
/* 0610 */ cfc1   $t9, $31
/* 0614 */ nop
/* 0618 */ andi   $t9, $t9, 0x78
/* 061C */ bnez   $t9, .L634
/* 0620 */ nop
/* 0624 */ mfc1   $t9, $f6
/* 0628 */ lui    $at, 0x8000
/* 062C */ b      .L64C
/* 0630 */ or     $t9, $t9, $at
.L634:
/* 0634 */ b      .L64C
/* 0638 */ addiu  $t9, $zero, -0x1
/* 063C */ mfc1   $t9, $f6
.L640:
/* 0640 */ nop
/* 0644 */ bltz   $t9, .L634
/* 0648 */ nop
.L64C:
/* 064C */ andi   $t0, $t9, 0xFF
/* 0650 */ sll    $t1, $t0, 2
/* 0654 */ addu   $t1, $t1, $t0
/* 0658 */ sll    $t1, $t1, 2
/* 065C */ subu   $t1, $t1, $t0
/* 0660 */ sll    $t1, $t1, 2
/* 0664 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0668 */ subu   $t1, $t1, $t0
/* 066C */ sll    $t1, $t1, 1
/* 0670 */ sra    $t2, $t1, 8
/* 0674 */ ctc1   $t8, $31
/* 0678 */ jalr   $t9
/* 067C */ sw     $t2, 0x14($sp)
/* 0680 */ lw     $t3, 0x0($s0)
/* 0684 */ lw     $gp, 0x28($sp)
/* 0688 */ addiu  $t5, $zero, 0x2
/* 068C */ lw     $t4, 0x8($t3)
/* 0690 */ lw     $t9, GOT_fontAddText($gp)
/* 0694 */ addiu  $a0, $zero, 0x1
/* 0698 */ lw     $a3, 0x10($t4)
/* 069C */ sw     $zero, 0x14($sp)
/* 06A0 */ sw     $t5, 0x10($sp)
/* 06A4 */ addiu  $a1, $zero, 0x37
/* 06A8 */ jalr   $t9
/* 06AC */ addiu  $a2, $zero, 0x93
/* 06B0 */ lw     $t6, 0x0($s0)
/* 06B4 */ lw     $gp, 0x28($sp)
/* 06B8 */ addiu  $t8, $zero, 0x2
/* 06BC */ lw     $t7, 0x8($t6)
/* 06C0 */ lw     $t9, GOT_fontAddText($gp)
/* 06C4 */ addiu  $a0, $zero, 0x1
/* 06C8 */ lw     $a3, 0xC($t7)
/* 06CC */ sw     $zero, 0x14($sp)
/* 06D0 */ sw     $t8, 0x10($sp)
/* 06D4 */ addiu  $a1, $zero, 0x37
/* 06D8 */ jalr   $t9
/* 06DC */ addiu  $a2, $zero, 0xAD
/* 06E0 */ b      .L1310
/* 06E4 */ lw     $gp, 0x28($sp)
.L6E8:
/* 06E8 */ lw     $at, GOT_bss($gp)
/* 06EC */ cfc1   $t1, $31
/* 06F0 */ addiu  $t2, $zero, 0x1
/* 06F4 */ ctc1   $t2, $31
/* 06F8 */ lwc1   $f8, %lo(bss_20)($at)
/* 06FC */ lw     $t9, GOT_data($gp)
/* 0700 */ lw     $a1, GOT_bss($gp)
/* 0704 */ cvt.w.s $f10, $f8
/* 0708 */ lw     $t9, %lo(data_4)($t9)
/* 070C */ addiu  $a2, $zero, 0xDA
/* 0710 */ addiu  $a3, $zero, 0x8E
/* 0714 */ cfc1   $t2, $31
/* 0718 */ sra    $t0, $t9, 8
/* 071C */ sw     $t0, 0x14($sp)
/* 0720 */ andi   $t2, $t2, 0x78
/* 0724 */ sw     $zero, 0x10($sp)
/* 0728 */ beqz   $t2, .L778
/* 072C */ lw     $a1, %lo(bss_8)($a1)
/* 0730 */ lui    $at, 0x4F00
/* 0734 */ mtc1   $at, $f10
/* 0738 */ addiu  $t2, $zero, 0x1
/* 073C */ sub.s  $f10, $f8, $f10
/* 0740 */ ctc1   $t2, $31
/* 0744 */ nop
/* 0748 */ cvt.w.s $f10, $f10
/* 074C */ cfc1   $t2, $31
/* 0750 */ nop
/* 0754 */ andi   $t2, $t2, 0x78
/* 0758 */ bnez   $t2, .L770
/* 075C */ nop
/* 0760 */ mfc1   $t2, $f10
/* 0764 */ lui    $at, 0x8000
/* 0768 */ b      .L788
/* 076C */ or     $t2, $t2, $at
.L770:
/* 0770 */ b      .L788
/* 0774 */ addiu  $t2, $zero, -0x1
.L778:
/* 0778 */ mfc1   $t2, $f10
/* 077C */ nop
/* 0780 */ bltz   $t2, .L770
/* 0784 */ nop
.L788:
/* 0788 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 078C */ ctc1   $t1, $31
/* 0790 */ andi   $t3, $t2, 0xFF
/* 0794 */ sw     $t3, 0x18($sp)
/* 0798 */ jalr   $t9
/* 079C */ sw     $zero, 0x1C($sp)
/* 07A0 */ lw     $gp, 0x28($sp)
/* 07A4 */ cfc1   $t6, $31
/* 07A8 */ addiu  $t7, $zero, 0x1
/* 07AC */ lw     $at, GOT_bss($gp)
/* 07B0 */ ctc1   $t7, $31
/* 07B4 */ lw     $t4, GOT_data($gp)
/* 07B8 */ lwc1   $f16, %lo(bss_20)($at)
/* 07BC */ lw     $a1, GOT_bss($gp)
/* 07C0 */ lw     $t4, %lo(data_0)($t4)
/* 07C4 */ cvt.w.s $f18, $f16
/* 07C8 */ lw     $a0, 0x30($sp)
/* 07CC */ sra    $t5, $t4, 8
/* 07D0 */ sw     $t5, 0x14($sp)
/* 07D4 */ cfc1   $t7, $31
/* 07D8 */ addiu  $a2, $zero, 0xDA
/* 07DC */ addiu  $a3, $zero, 0xA8
/* 07E0 */ andi   $t7, $t7, 0x78
/* 07E4 */ sw     $zero, 0x10($sp)
/* 07E8 */ beqz   $t7, .L838
/* 07EC */ lw     $a1, %lo(bss_4)($a1)
/* 07F0 */ lui    $at, 0x4F00
/* 07F4 */ mtc1   $at, $f18
/* 07F8 */ addiu  $t7, $zero, 0x1
/* 07FC */ sub.s  $f18, $f16, $f18
/* 0800 */ ctc1   $t7, $31
/* 0804 */ nop
/* 0808 */ cvt.w.s $f18, $f18
/* 080C */ cfc1   $t7, $31
/* 0810 */ nop
/* 0814 */ andi   $t7, $t7, 0x78
/* 0818 */ bnez   $t7, .L830
/* 081C */ nop
/* 0820 */ mfc1   $t7, $f18
/* 0824 */ lui    $at, 0x8000
/* 0828 */ b      .L848
/* 082C */ or     $t7, $t7, $at
.L830:
/* 0830 */ b      .L848
/* 0834 */ addiu  $t7, $zero, -0x1
.L838:
/* 0838 */ mfc1   $t7, $f18
/* 083C */ nop
/* 0840 */ bltz   $t7, .L830
/* 0844 */ nop
.L848:
/* 0848 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 084C */ ctc1   $t6, $31
/* 0850 */ andi   $t8, $t7, 0xFF
/* 0854 */ sw     $t8, 0x18($sp)
/* 0858 */ jalr   $t9
/* 085C */ sw     $zero, 0x1C($sp)
/* 0860 */ lw     $gp, 0x28($sp)
/* 0864 */ cfc1   $t0, $31
/* 0868 */ addiu  $t1, $zero, 0x1
/* 086C */ lw     $at, GOT_bss($gp)
/* 0870 */ ctc1   $t1, $31
/* 0874 */ addiu  $t9, $zero, 0xFF
/* 0878 */ lwc1   $f4, %lo(bss_20)($at)
/* 087C */ lui    $at, 0x4F00
/* 0880 */ sw     $t9, 0x10($sp)
/* 0884 */ cvt.w.s $f6, $f4
/* 0888 */ addiu  $a0, $zero, 0x1
/* 088C */ addiu  $a1, $zero, 0xFF
/* 0890 */ addiu  $a2, $zero, 0xD7
/* 0894 */ cfc1   $t1, $31
/* 0898 */ addiu  $a3, $zero, 0x3D
/* 089C */ andi   $t1, $t1, 0x78
/* 08A0 */ beql   $t1, $zero, .L8F0
/* 08A4 */ mfc1   $t1, $f6
/* 08A8 */ mtc1   $at, $f6
/* 08AC */ addiu  $t1, $zero, 0x1
/* 08B0 */ sub.s  $f6, $f4, $f6
/* 08B4 */ ctc1   $t1, $31
/* 08B8 */ nop
/* 08BC */ cvt.w.s $f6, $f6
/* 08C0 */ cfc1   $t1, $31
/* 08C4 */ nop
/* 08C8 */ andi   $t1, $t1, 0x78
/* 08CC */ bnez   $t1, .L8E4
/* 08D0 */ nop
/* 08D4 */ mfc1   $t1, $f6
/* 08D8 */ lui    $at, 0x8000
/* 08DC */ b      .L8FC
/* 08E0 */ or     $t1, $t1, $at
.L8E4:
/* 08E4 */ b      .L8FC
/* 08E8 */ addiu  $t1, $zero, -0x1
/* 08EC */ mfc1   $t1, $f6
.L8F0:
/* 08F0 */ nop
/* 08F4 */ bltz   $t1, .L8E4
/* 08F8 */ nop
.L8FC:
/* 08FC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0900 */ ctc1   $t0, $31
/* 0904 */ andi   $t2, $t1, 0xFF
/* 0908 */ jalr   $t9
/* 090C */ sw     $t2, 0x14($sp)
/* 0910 */ lw     $gp, 0x28($sp)
/* 0914 */ addiu  $t5, $zero, 0x1
/* 0918 */ addiu  $a0, $zero, 0x1
/* 091C */ lw     $s0, GOT_bss($gp)
/* 0920 */ lw     $t9, GOT_fontAddText($gp)
/* 0924 */ addiu  $a1, $zero, 0xF4
/* 0928 */ addiu  $s0, $s0, %lo(bss_1C)
/* 092C */ lw     $t3, 0x0($s0)
/* 0930 */ addiu  $a2, $zero, 0x94
/* 0934 */ lw     $t4, 0x8($t3)
/* 0938 */ lw     $a3, 0x10($t4)
/* 093C */ sw     $zero, 0x14($sp)
/* 0940 */ jalr   $t9
/* 0944 */ sw     $t5, 0x10($sp)
/* 0948 */ lw     $t6, 0x0($s0)
/* 094C */ lw     $gp, 0x28($sp)
/* 0950 */ addiu  $t8, $zero, 0x1
/* 0954 */ lw     $t7, 0x8($t6)
/* 0958 */ lw     $t9, GOT_fontAddText($gp)
/* 095C */ addiu  $a0, $zero, 0x1
/* 0960 */ lw     $a3, 0xC($t7)
/* 0964 */ sw     $zero, 0x14($sp)
/* 0968 */ sw     $t8, 0x10($sp)
/* 096C */ addiu  $a1, $zero, 0xF4
/* 0970 */ jalr   $t9
/* 0974 */ addiu  $a2, $zero, 0xAE
/* 0978 */ lw     $gp, 0x28($sp)
/* 097C */ cfc1   $t0, $31
/* 0980 */ addiu  $t1, $zero, 0x1
/* 0984 */ lw     $at, GOT_bss($gp)
/* 0988 */ ctc1   $t1, $31
/* 098C */ addiu  $t9, $zero, 0xFF
/* 0990 */ lwc1   $f8, %lo(bss_20)($at)
/* 0994 */ lui    $at, 0x4F00
/* 0998 */ sw     $t9, 0x10($sp)
/* 099C */ cvt.w.s $f10, $f8
/* 09A0 */ addiu  $a0, $zero, 0x1
/* 09A4 */ or     $a1, $zero, $zero
/* 09A8 */ or     $a2, $zero, $zero
/* 09AC */ cfc1   $t1, $31
/* 09B0 */ or     $a3, $zero, $zero
/* 09B4 */ andi   $t1, $t1, 0x78
/* 09B8 */ beql   $t1, $zero, .LA08
/* 09BC */ mfc1   $t1, $f10
/* 09C0 */ mtc1   $at, $f10
/* 09C4 */ addiu  $t1, $zero, 0x1
/* 09C8 */ sub.s  $f10, $f8, $f10
/* 09CC */ ctc1   $t1, $31
/* 09D0 */ nop
/* 09D4 */ cvt.w.s $f10, $f10
/* 09D8 */ cfc1   $t1, $31
/* 09DC */ nop
/* 09E0 */ andi   $t1, $t1, 0x78
/* 09E4 */ bnez   $t1, .L9FC
/* 09E8 */ nop
/* 09EC */ mfc1   $t1, $f10
/* 09F0 */ lui    $at, 0x8000
/* 09F4 */ b      .LA14
/* 09F8 */ or     $t1, $t1, $at
.L9FC:
/* 09FC */ b      .LA14
/* 0A00 */ addiu  $t1, $zero, -0x1
/* 0A04 */ mfc1   $t1, $f10
.LA08:
/* 0A08 */ nop
/* 0A0C */ bltz   $t1, .L9FC
/* 0A10 */ nop
.LA14:
/* 0A14 */ andi   $t2, $t1, 0xFF
/* 0A18 */ sll    $t3, $t2, 2
/* 0A1C */ addu   $t3, $t3, $t2
/* 0A20 */ sll    $t3, $t3, 2
/* 0A24 */ subu   $t3, $t3, $t2
/* 0A28 */ sll    $t3, $t3, 2
/* 0A2C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0A30 */ subu   $t3, $t3, $t2
/* 0A34 */ sll    $t3, $t3, 1
/* 0A38 */ sra    $t4, $t3, 8
/* 0A3C */ ctc1   $t0, $31
/* 0A40 */ jalr   $t9
/* 0A44 */ sw     $t4, 0x14($sp)
/* 0A48 */ lw     $t5, 0x0($s0)
/* 0A4C */ lw     $gp, 0x28($sp)
/* 0A50 */ addiu  $t7, $zero, 0x2
/* 0A54 */ lw     $t6, 0x8($t5)
/* 0A58 */ lw     $t9, GOT_fontAddText($gp)
/* 0A5C */ addiu  $a0, $zero, 0x1
/* 0A60 */ lw     $a3, 0x10($t6)
/* 0A64 */ sw     $zero, 0x14($sp)
/* 0A68 */ sw     $t7, 0x10($sp)
/* 0A6C */ addiu  $a1, $zero, 0xF3
/* 0A70 */ jalr   $t9
/* 0A74 */ addiu  $a2, $zero, 0x93
/* 0A78 */ lw     $t8, 0x0($s0)
/* 0A7C */ lw     $gp, 0x28($sp)
/* 0A80 */ addiu  $t0, $zero, 0x2
/* 0A84 */ lw     $t9, 0x8($t8)
/* 0A88 */ addiu  $a0, $zero, 0x1
/* 0A8C */ addiu  $a1, $zero, 0xF3
/* 0A90 */ lw     $a3, 0xC($t9)
/* 0A94 */ lw     $t9, GOT_fontAddText($gp)
/* 0A98 */ sw     $zero, 0x14($sp)
/* 0A9C */ sw     $t0, 0x10($sp)
/* 0AA0 */ jalr   $t9
/* 0AA4 */ addiu  $a2, $zero, 0xAD
/* 0AA8 */ b      .L1310
/* 0AAC */ lw     $gp, 0x28($sp)
.LAB0:
/* 0AB0 */ lw     $at, GOT_bss($gp)
/* 0AB4 */ cfc1   $t3, $31
/* 0AB8 */ ctc1   $t4, $31
/* 0ABC */ lwc1   $f16, %lo(bss_20)($at)
/* 0AC0 */ lw     $t1, GOT_data($gp)
/* 0AC4 */ lw     $a1, GOT_bss($gp)
/* 0AC8 */ cvt.w.s $f18, $f16
/* 0ACC */ lw     $t1, %lo(data_8)($t1)
/* 0AD0 */ addiu  $a3, $zero, 0x4E
/* 0AD4 */ sw     $zero, 0x10($sp)
/* 0AD8 */ cfc1   $t4, $31
/* 0ADC */ sra    $t2, $t1, 8
/* 0AE0 */ sw     $t2, 0x14($sp)
/* 0AE4 */ andi   $t4, $t4, 0x78
/* 0AE8 */ beqz   $t4, .LB38
/* 0AEC */ lw     $a1, %lo(bss_C)($a1)
/* 0AF0 */ lui    $at, 0x4F00
/* 0AF4 */ mtc1   $at, $f18
/* 0AF8 */ addiu  $t4, $zero, 0x1
/* 0AFC */ sub.s  $f18, $f16, $f18
/* 0B00 */ ctc1   $t4, $31
/* 0B04 */ nop
/* 0B08 */ cvt.w.s $f18, $f18
/* 0B0C */ cfc1   $t4, $31
/* 0B10 */ nop
/* 0B14 */ andi   $t4, $t4, 0x78
/* 0B18 */ bnez   $t4, .LB30
/* 0B1C */ nop
/* 0B20 */ mfc1   $t4, $f18
/* 0B24 */ lui    $at, 0x8000
/* 0B28 */ b      .LB48
/* 0B2C */ or     $t4, $t4, $at
.LB30:
/* 0B30 */ b      .LB48
/* 0B34 */ addiu  $t4, $zero, -0x1
.LB38:
/* 0B38 */ mfc1   $t4, $f18
/* 0B3C */ nop
/* 0B40 */ bltz   $t4, .LB30
/* 0B44 */ nop
.LB48:
/* 0B48 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0B4C */ ctc1   $t3, $31
/* 0B50 */ andi   $t5, $t4, 0xFF
/* 0B54 */ sw     $t5, 0x18($sp)
/* 0B58 */ jalr   $t9
/* 0B5C */ sw     $zero, 0x1C($sp)
/* 0B60 */ lw     $gp, 0x28($sp)
/* 0B64 */ cfc1   $t7, $31
/* 0B68 */ addiu  $t8, $zero, 0x1
/* 0B6C */ lw     $at, GOT_bss($gp)
/* 0B70 */ ctc1   $t8, $31
/* 0B74 */ addiu  $t6, $zero, 0xFF
/* 0B78 */ lwc1   $f4, %lo(bss_20)($at)
/* 0B7C */ sw     $t6, 0x10($sp)
/* 0B80 */ addiu  $a0, $zero, 0x1
/* 0B84 */ cvt.w.s $f6, $f4
/* 0B88 */ addiu  $a1, $zero, 0xFF
/* 0B8C */ addiu  $a2, $zero, 0xD7
/* 0B90 */ addiu  $a3, $zero, 0x3D
/* 0B94 */ cfc1   $t8, $31
/* 0B98 */ nop
/* 0B9C */ andi   $t8, $t8, 0x78
/* 0BA0 */ beqz   $t8, .LBEC
/* 0BA4 */ lui    $at, 0x4F00
/* 0BA8 */ mtc1   $at, $f6
/* 0BAC */ addiu  $t8, $zero, 0x1
/* 0BB0 */ sub.s  $f6, $f4, $f6
/* 0BB4 */ ctc1   $t8, $31
/* 0BB8 */ nop
/* 0BBC */ cvt.w.s $f6, $f6
/* 0BC0 */ cfc1   $t8, $31
/* 0BC4 */ nop
/* 0BC8 */ andi   $t8, $t8, 0x78
/* 0BCC */ bnez   $t8, .LBE4
/* 0BD0 */ nop
/* 0BD4 */ mfc1   $t8, $f6
/* 0BD8 */ lui    $at, 0x8000
/* 0BDC */ b      .LBFC
/* 0BE0 */ or     $t8, $t8, $at
.LBE4:
/* 0BE4 */ b      .LBFC
/* 0BE8 */ addiu  $t8, $zero, -0x1
.LBEC:
/* 0BEC */ mfc1   $t8, $f6
/* 0BF0 */ nop
/* 0BF4 */ bltz   $t8, .LBE4
/* 0BF8 */ nop
.LBFC:
/* 0BFC */ andi   $t9, $t8, 0xFF
/* 0C00 */ sw     $t9, 0x14($sp)
/* 0C04 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0C08 */ ctc1   $t7, $31
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ lw     $gp, 0x28($sp)
/* 0C18 */ addiu  $t2, $zero, 0x1
/* 0C1C */ addiu  $a0, $zero, 0x1
/* 0C20 */ lw     $s0, GOT_bss($gp)
/* 0C24 */ lw     $t9, GOT_fontAddText($gp)
/* 0C28 */ addiu  $a1, $zero, 0xBB
/* 0C2C */ addiu  $s0, $s0, %lo(bss_1C)
/* 0C30 */ lw     $t0, 0x0($s0)
/* 0C34 */ addiu  $a2, $zero, 0x54
/* 0C38 */ lw     $t1, 0x8($t0)
/* 0C3C */ lw     $a3, 0x0($t1)
/* 0C40 */ sw     $zero, 0x14($sp)
/* 0C44 */ jalr   $t9
/* 0C48 */ sw     $t2, 0x10($sp)
/* 0C4C */ lw     $t3, 0x0($s0)
/* 0C50 */ lw     $gp, 0x28($sp)
/* 0C54 */ addiu  $t5, $zero, 0x1
/* 0C58 */ lw     $t4, 0x8($t3)
/* 0C5C */ lw     $t9, GOT_fontAddText($gp)
/* 0C60 */ addiu  $t6, $zero, 0x1
/* 0C64 */ lw     $a3, 0x4($t4)
/* 0C68 */ sw     $t6, 0x14($sp)
/* 0C6C */ sw     $t5, 0x10($sp)
/* 0C70 */ addiu  $a0, $zero, 0x1
/* 0C74 */ addiu  $a1, $zero, 0x95
/* 0C78 */ jalr   $t9
/* 0C7C */ addiu  $a2, $zero, 0x54
/* 0C80 */ lw     $t7, 0x0($s0)
/* 0C84 */ lw     $gp, 0x28($sp)
/* 0C88 */ addiu  $t9, $zero, 0x1
/* 0C8C */ lw     $t8, 0x8($t7)
/* 0C90 */ addiu  $t0, $zero, -0x8000
/* 0C94 */ addiu  $a0, $zero, 0x1
/* 0C98 */ lw     $a3, 0x8($t8)
/* 0C9C */ sw     $t9, 0x10($sp)
/* 0CA0 */ lw     $t9, GOT_fontAddText($gp)
/* 0CA4 */ sw     $t0, 0x14($sp)
/* 0CA8 */ addiu  $a1, $zero, 0x99
/* 0CAC */ jalr   $t9
/* 0CB0 */ addiu  $a2, $zero, 0x42
/* 0CB4 */ lw     $gp, 0x28($sp)
/* 0CB8 */ cfc1   $t2, $31
/* 0CBC */ addiu  $t3, $zero, 0x1
/* 0CC0 */ lw     $at, GOT_bss($gp)
/* 0CC4 */ ctc1   $t3, $31
/* 0CC8 */ addiu  $t1, $zero, 0xFF
/* 0CCC */ lwc1   $f8, %lo(bss_20)($at)
/* 0CD0 */ lui    $at, 0x4F00
/* 0CD4 */ sw     $t1, 0x10($sp)
/* 0CD8 */ cvt.w.s $f10, $f8
/* 0CDC */ addiu  $a0, $zero, 0x1
/* 0CE0 */ or     $a1, $zero, $zero
/* 0CE4 */ or     $a2, $zero, $zero
/* 0CE8 */ cfc1   $t3, $31
/* 0CEC */ or     $a3, $zero, $zero
/* 0CF0 */ andi   $t3, $t3, 0x78
/* 0CF4 */ beql   $t3, $zero, .LD44
/* 0CF8 */ mfc1   $t3, $f10
/* 0CFC */ mtc1   $at, $f10
/* 0D00 */ addiu  $t3, $zero, 0x1
/* 0D04 */ sub.s  $f10, $f8, $f10
/* 0D08 */ ctc1   $t3, $31
/* 0D0C */ nop
/* 0D10 */ cvt.w.s $f10, $f10
/* 0D14 */ cfc1   $t3, $31
/* 0D18 */ nop
/* 0D1C */ andi   $t3, $t3, 0x78
/* 0D20 */ bnez   $t3, .LD38
/* 0D24 */ nop
/* 0D28 */ mfc1   $t3, $f10
/* 0D2C */ lui    $at, 0x8000
/* 0D30 */ b      .LD50
/* 0D34 */ or     $t3, $t3, $at
.LD38:
/* 0D38 */ b      .LD50
/* 0D3C */ addiu  $t3, $zero, -0x1
/* 0D40 */ mfc1   $t3, $f10
.LD44:
/* 0D44 */ nop
/* 0D48 */ bltz   $t3, .LD38
/* 0D4C */ nop
.LD50:
/* 0D50 */ andi   $t4, $t3, 0xFF
/* 0D54 */ sll    $t5, $t4, 2
/* 0D58 */ addu   $t5, $t5, $t4
/* 0D5C */ sll    $t5, $t5, 2
/* 0D60 */ subu   $t5, $t5, $t4
/* 0D64 */ sll    $t5, $t5, 2
/* 0D68 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0D6C */ subu   $t5, $t5, $t4
/* 0D70 */ sll    $t5, $t5, 1
/* 0D74 */ sra    $t6, $t5, 8
/* 0D78 */ ctc1   $t2, $31
/* 0D7C */ jalr   $t9
/* 0D80 */ sw     $t6, 0x14($sp)
/* 0D84 */ lw     $t7, 0x0($s0)
/* 0D88 */ lw     $gp, 0x28($sp)
/* 0D8C */ addiu  $t9, $zero, 0x2
/* 0D90 */ lw     $t8, 0x8($t7)
/* 0D94 */ addiu  $a0, $zero, 0x1
/* 0D98 */ addiu  $a1, $zero, 0xBA
/* 0D9C */ lw     $a3, 0x0($t8)
/* 0DA0 */ sw     $t9, 0x10($sp)
/* 0DA4 */ lw     $t9, GOT_fontAddText($gp)
/* 0DA8 */ sw     $zero, 0x14($sp)
/* 0DAC */ addiu  $a2, $zero, 0x53
/* 0DB0 */ jalr   $t9
/* 0DB4 */ nop
/* 0DB8 */ lw     $t0, 0x0($s0)
/* 0DBC */ lw     $gp, 0x28($sp)
/* 0DC0 */ addiu  $t2, $zero, 0x2
/* 0DC4 */ lw     $t1, 0x8($t0)
/* 0DC8 */ lw     $t9, GOT_fontAddText($gp)
/* 0DCC */ addiu  $t3, $zero, 0x1
/* 0DD0 */ lw     $a3, 0x4($t1)
/* 0DD4 */ sw     $t3, 0x14($sp)
/* 0DD8 */ sw     $t2, 0x10($sp)
/* 0DDC */ addiu  $a0, $zero, 0x1
/* 0DE0 */ addiu  $a1, $zero, 0x94
/* 0DE4 */ jalr   $t9
/* 0DE8 */ addiu  $a2, $zero, 0x53
/* 0DEC */ lw     $t4, 0x0($s0)
/* 0DF0 */ lw     $gp, 0x28($sp)
/* 0DF4 */ addiu  $t6, $zero, 0x2
/* 0DF8 */ lw     $t5, 0x8($t4)
/* 0DFC */ lw     $t9, GOT_fontAddText($gp)
/* 0E00 */ addiu  $t7, $zero, -0x8000
/* 0E04 */ lw     $a3, 0x8($t5)
/* 0E08 */ sw     $t7, 0x14($sp)
/* 0E0C */ sw     $t6, 0x10($sp)
/* 0E10 */ addiu  $a0, $zero, 0x1
/* 0E14 */ addiu  $a1, $zero, 0x98
/* 0E18 */ jalr   $t9
/* 0E1C */ addiu  $a2, $zero, 0x41
/* 0E20 */ b      .L1310
/* 0E24 */ lw     $gp, 0x28($sp)
.LE28:
/* 0E28 */ lw     $at, GOT_bss($gp)
/* 0E2C */ cfc1   $t0, $31
/* 0E30 */ addiu  $t1, $zero, 0x1
/* 0E34 */ ctc1   $t1, $31
/* 0E38 */ lwc1   $f16, %lo(bss_20)($at)
/* 0E3C */ lw     $t8, GOT_data($gp)
/* 0E40 */ lw     $a1, GOT_bss($gp)
/* 0E44 */ cvt.w.s $f18, $f16
/* 0E48 */ lw     $t8, %lo(data_8)($t8)
/* 0E4C */ addiu  $a2, $zero, 0xDA
/* 0E50 */ addiu  $a3, $zero, 0x2A
/* 0E54 */ cfc1   $t1, $31
/* 0E58 */ sra    $t9, $t8, 8
/* 0E5C */ sw     $t9, 0x14($sp)
/* 0E60 */ andi   $t1, $t1, 0x78
/* 0E64 */ sw     $zero, 0x10($sp)
/* 0E68 */ beqz   $t1, .LEB8
/* 0E6C */ lw     $a1, %lo(bss_C)($a1)
/* 0E70 */ lui    $at, 0x4F00
/* 0E74 */ mtc1   $at, $f18
/* 0E78 */ addiu  $t1, $zero, 0x1
/* 0E7C */ sub.s  $f18, $f16, $f18
/* 0E80 */ ctc1   $t1, $31
/* 0E84 */ nop
/* 0E88 */ cvt.w.s $f18, $f18
/* 0E8C */ cfc1   $t1, $31
/* 0E90 */ nop
/* 0E94 */ andi   $t1, $t1, 0x78
/* 0E98 */ bnez   $t1, .LEB0
/* 0E9C */ nop
/* 0EA0 */ mfc1   $t1, $f18
/* 0EA4 */ lui    $at, 0x8000
/* 0EA8 */ b      .LEC8
/* 0EAC */ or     $t1, $t1, $at
.LEB0:
/* 0EB0 */ b      .LEC8
/* 0EB4 */ addiu  $t1, $zero, -0x1
.LEB8:
/* 0EB8 */ mfc1   $t1, $f18
/* 0EBC */ nop
/* 0EC0 */ bltz   $t1, .LEB0
/* 0EC4 */ nop
.LEC8:
/* 0EC8 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0ECC */ ctc1   $t0, $31
/* 0ED0 */ andi   $t2, $t1, 0xFF
/* 0ED4 */ sw     $t2, 0x18($sp)
/* 0ED8 */ jalr   $t9
/* 0EDC */ sw     $zero, 0x1C($sp)
/* 0EE0 */ lw     $gp, 0x28($sp)
/* 0EE4 */ cfc1   $t5, $31
/* 0EE8 */ addiu  $t6, $zero, 0x1
/* 0EEC */ lw     $at, GOT_bss($gp)
/* 0EF0 */ ctc1   $t6, $31
/* 0EF4 */ lw     $t3, GOT_data($gp)
/* 0EF8 */ lwc1   $f4, %lo(bss_20)($at)
/* 0EFC */ lw     $a1, GOT_bss($gp)
/* 0F00 */ lw     $t3, %lo(data_4)($t3)
/* 0F04 */ cvt.w.s $f6, $f4
/* 0F08 */ lw     $a0, 0x30($sp)
/* 0F0C */ sra    $t4, $t3, 8
/* 0F10 */ sw     $t4, 0x14($sp)
/* 0F14 */ cfc1   $t6, $31
/* 0F18 */ addiu  $a2, $zero, 0xDA
/* 0F1C */ addiu  $a3, $zero, 0x44
/* 0F20 */ andi   $t6, $t6, 0x78
/* 0F24 */ sw     $zero, 0x10($sp)
/* 0F28 */ beqz   $t6, .LF78
/* 0F2C */ lw     $a1, %lo(bss_8)($a1)
/* 0F30 */ lui    $at, 0x4F00
/* 0F34 */ mtc1   $at, $f6
/* 0F38 */ addiu  $t6, $zero, 0x1
/* 0F3C */ sub.s  $f6, $f4, $f6
/* 0F40 */ ctc1   $t6, $31
/* 0F44 */ nop
/* 0F48 */ cvt.w.s $f6, $f6
/* 0F4C */ cfc1   $t6, $31
/* 0F50 */ nop
/* 0F54 */ andi   $t6, $t6, 0x78
/* 0F58 */ bnez   $t6, .LF70
/* 0F5C */ nop
/* 0F60 */ mfc1   $t6, $f6
/* 0F64 */ lui    $at, 0x8000
/* 0F68 */ b      .LF88
/* 0F6C */ or     $t6, $t6, $at
.LF70:
/* 0F70 */ b      .LF88
/* 0F74 */ addiu  $t6, $zero, -0x1
.LF78:
/* 0F78 */ mfc1   $t6, $f6
/* 0F7C */ nop
/* 0F80 */ bltz   $t6, .LF70
/* 0F84 */ nop
.LF88:
/* 0F88 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0F8C */ ctc1   $t5, $31
/* 0F90 */ andi   $t7, $t6, 0xFF
/* 0F94 */ sw     $t7, 0x18($sp)
/* 0F98 */ jalr   $t9
/* 0F9C */ sw     $zero, 0x1C($sp)
/* 0FA0 */ lw     $gp, 0x28($sp)
/* 0FA4 */ cfc1   $t0, $31
/* 0FA8 */ addiu  $t1, $zero, 0x1
/* 0FAC */ lw     $at, GOT_bss($gp)
/* 0FB0 */ ctc1   $t1, $31
/* 0FB4 */ lw     $t8, GOT_data($gp)
/* 0FB8 */ lwc1   $f8, %lo(bss_20)($at)
/* 0FBC */ lw     $a1, GOT_bss($gp)
/* 0FC0 */ lw     $t8, %lo(data_0)($t8)
/* 0FC4 */ cvt.w.s $f10, $f8
/* 0FC8 */ lw     $a0, 0x30($sp)
/* 0FCC */ sra    $t9, $t8, 8
/* 0FD0 */ sw     $t9, 0x14($sp)
/* 0FD4 */ cfc1   $t1, $31
/* 0FD8 */ addiu  $a2, $zero, 0xDA
/* 0FDC */ addiu  $a3, $zero, 0x5E
/* 0FE0 */ andi   $t1, $t1, 0x78
/* 0FE4 */ sw     $zero, 0x10($sp)
/* 0FE8 */ beqz   $t1, .L1038
/* 0FEC */ lw     $a1, %lo(bss_4)($a1)
/* 0FF0 */ lui    $at, 0x4F00
/* 0FF4 */ mtc1   $at, $f10
/* 0FF8 */ addiu  $t1, $zero, 0x1
/* 0FFC */ sub.s  $f10, $f8, $f10
/* 1000 */ ctc1   $t1, $31
/* 1004 */ nop
/* 1008 */ cvt.w.s $f10, $f10
/* 100C */ cfc1   $t1, $31
/* 1010 */ nop
/* 1014 */ andi   $t1, $t1, 0x78
/* 1018 */ bnez   $t1, .L1030
/* 101C */ nop
/* 1020 */ mfc1   $t1, $f10
/* 1024 */ lui    $at, 0x8000
/* 1028 */ b      .L1048
/* 102C */ or     $t1, $t1, $at
.L1030:
/* 1030 */ b      .L1048
/* 1034 */ addiu  $t1, $zero, -0x1
.L1038:
/* 1038 */ mfc1   $t1, $f10
/* 103C */ nop
/* 1040 */ bltz   $t1, .L1030
/* 1044 */ nop
.L1048:
/* 1048 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 104C */ ctc1   $t0, $31
/* 1050 */ andi   $t2, $t1, 0xFF
/* 1054 */ sw     $t2, 0x18($sp)
/* 1058 */ jalr   $t9
/* 105C */ sw     $zero, 0x1C($sp)
/* 1060 */ lw     $gp, 0x28($sp)
/* 1064 */ cfc1   $t4, $31
/* 1068 */ addiu  $t5, $zero, 0x1
/* 106C */ lw     $at, GOT_bss($gp)
/* 1070 */ ctc1   $t5, $31
/* 1074 */ addiu  $t3, $zero, 0xFF
/* 1078 */ lwc1   $f16, %lo(bss_20)($at)
/* 107C */ sw     $t3, 0x10($sp)
/* 1080 */ addiu  $a0, $zero, 0x1
/* 1084 */ cvt.w.s $f18, $f16
/* 1088 */ addiu  $a1, $zero, 0xFF
/* 108C */ addiu  $a2, $zero, 0xD7
/* 1090 */ addiu  $a3, $zero, 0x3D
/* 1094 */ cfc1   $t5, $31
/* 1098 */ nop
/* 109C */ andi   $t5, $t5, 0x78
/* 10A0 */ beqz   $t5, .L10EC
/* 10A4 */ lui    $at, 0x4F00
/* 10A8 */ mtc1   $at, $f18
/* 10AC */ addiu  $t5, $zero, 0x1
/* 10B0 */ sub.s  $f18, $f16, $f18
/* 10B4 */ ctc1   $t5, $31
/* 10B8 */ nop
/* 10BC */ cvt.w.s $f18, $f18
/* 10C0 */ cfc1   $t5, $31
/* 10C4 */ nop
/* 10C8 */ andi   $t5, $t5, 0x78
/* 10CC */ bnez   $t5, .L10E4
/* 10D0 */ nop
/* 10D4 */ mfc1   $t5, $f18
/* 10D8 */ lui    $at, 0x8000
/* 10DC */ b      .L10FC
/* 10E0 */ or     $t5, $t5, $at
.L10E4:
/* 10E4 */ b      .L10FC
/* 10E8 */ addiu  $t5, $zero, -0x1
.L10EC:
/* 10EC */ mfc1   $t5, $f18
/* 10F0 */ nop
/* 10F4 */ bltz   $t5, .L10E4
/* 10F8 */ nop
.L10FC:
/* 10FC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1100 */ ctc1   $t4, $31
/* 1104 */ andi   $t6, $t5, 0xFF
/* 1108 */ jalr   $t9
/* 110C */ sw     $t6, 0x14($sp)
/* 1110 */ lw     $gp, 0x28($sp)
/* 1114 */ addiu  $t9, $zero, 0x1
/* 1118 */ addiu  $a0, $zero, 0x1
/* 111C */ lw     $s0, GOT_bss($gp)
/* 1120 */ addiu  $a1, $zero, 0xF4
/* 1124 */ addiu  $a2, $zero, 0x30
/* 1128 */ addiu  $s0, $s0, %lo(bss_1C)
/* 112C */ lw     $t7, 0x0($s0)
/* 1130 */ lw     $t8, 0x8($t7)
/* 1134 */ lw     $a3, 0x14($t8)
/* 1138 */ sw     $t9, 0x10($sp)
/* 113C */ lw     $t9, GOT_fontAddText($gp)
/* 1140 */ sw     $zero, 0x14($sp)
/* 1144 */ jalr   $t9
/* 1148 */ nop
/* 114C */ lw     $t0, 0x0($s0)
/* 1150 */ lw     $gp, 0x28($sp)
/* 1154 */ addiu  $t2, $zero, 0x1
/* 1158 */ lw     $t1, 0x8($t0)
/* 115C */ lw     $t9, GOT_fontAddText($gp)
/* 1160 */ addiu  $a0, $zero, 0x1
/* 1164 */ lw     $a3, 0x10($t1)
/* 1168 */ sw     $zero, 0x14($sp)
/* 116C */ sw     $t2, 0x10($sp)
/* 1170 */ addiu  $a1, $zero, 0xF4
/* 1174 */ jalr   $t9
/* 1178 */ addiu  $a2, $zero, 0x4A
/* 117C */ lw     $t3, 0x0($s0)
/* 1180 */ lw     $gp, 0x28($sp)
/* 1184 */ addiu  $t5, $zero, 0x1
/* 1188 */ lw     $t4, 0x8($t3)
/* 118C */ lw     $t9, GOT_fontAddText($gp)
/* 1190 */ addiu  $a0, $zero, 0x1
/* 1194 */ lw     $a3, 0xC($t4)
/* 1198 */ sw     $zero, 0x14($sp)
/* 119C */ sw     $t5, 0x10($sp)
/* 11A0 */ addiu  $a1, $zero, 0xF4
/* 11A4 */ jalr   $t9
/* 11A8 */ addiu  $a2, $zero, 0x64
/* 11AC */ lw     $gp, 0x28($sp)
/* 11B0 */ cfc1   $t7, $31
/* 11B4 */ addiu  $t8, $zero, 0x1
/* 11B8 */ lw     $at, GOT_bss($gp)
/* 11BC */ ctc1   $t8, $31
/* 11C0 */ addiu  $t6, $zero, 0xFF
/* 11C4 */ lwc1   $f4, %lo(bss_20)($at)
/* 11C8 */ lui    $at, 0x4F00
/* 11CC */ sw     $t6, 0x10($sp)
/* 11D0 */ cvt.w.s $f6, $f4
/* 11D4 */ addiu  $a0, $zero, 0x1
/* 11D8 */ or     $a1, $zero, $zero
/* 11DC */ or     $a2, $zero, $zero
/* 11E0 */ cfc1   $t8, $31
/* 11E4 */ or     $a3, $zero, $zero
/* 11E8 */ andi   $t8, $t8, 0x78
/* 11EC */ beql   $t8, $zero, .L123C
/* 11F0 */ mfc1   $t8, $f6
/* 11F4 */ mtc1   $at, $f6
/* 11F8 */ addiu  $t8, $zero, 0x1
/* 11FC */ sub.s  $f6, $f4, $f6
/* 1200 */ ctc1   $t8, $31
/* 1204 */ nop
/* 1208 */ cvt.w.s $f6, $f6
/* 120C */ cfc1   $t8, $31
/* 1210 */ nop
/* 1214 */ andi   $t8, $t8, 0x78
/* 1218 */ bnez   $t8, .L1230
/* 121C */ nop
/* 1220 */ mfc1   $t8, $f6
/* 1224 */ lui    $at, 0x8000
/* 1228 */ b      .L1248
/* 122C */ or     $t8, $t8, $at
.L1230:
/* 1230 */ b      .L1248
/* 1234 */ addiu  $t8, $zero, -0x1
/* 1238 */ mfc1   $t8, $f6
.L123C:
/* 123C */ nop
/* 1240 */ bltz   $t8, .L1230
/* 1244 */ nop
.L1248:
/* 1248 */ andi   $t9, $t8, 0xFF
/* 124C */ sll    $t0, $t9, 2
/* 1250 */ addu   $t0, $t0, $t9
/* 1254 */ sll    $t0, $t0, 2
/* 1258 */ subu   $t0, $t0, $t9
/* 125C */ sll    $t0, $t0, 2
/* 1260 */ subu   $t0, $t0, $t9
/* 1264 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1268 */ sll    $t0, $t0, 1
/* 126C */ sra    $t1, $t0, 8
/* 1270 */ ctc1   $t7, $31
/* 1274 */ jalr   $t9
/* 1278 */ sw     $t1, 0x14($sp)
/* 127C */ lw     $t2, 0x0($s0)
/* 1280 */ lw     $gp, 0x28($sp)
/* 1284 */ addiu  $t4, $zero, 0x1
/* 1288 */ lw     $t3, 0x8($t2)
/* 128C */ lw     $t9, GOT_fontAddText($gp)
/* 1290 */ addiu  $a0, $zero, 0x1
/* 1294 */ lw     $a3, 0x14($t3)
/* 1298 */ sw     $zero, 0x14($sp)
/* 129C */ sw     $t4, 0x10($sp)
/* 12A0 */ addiu  $a1, $zero, 0xF3
/* 12A4 */ jalr   $t9
/* 12A8 */ addiu  $a2, $zero, 0x2F
/* 12AC */ lw     $t5, 0x0($s0)
/* 12B0 */ lw     $gp, 0x28($sp)
/* 12B4 */ addiu  $t7, $zero, 0x2
/* 12B8 */ lw     $t6, 0x8($t5)
/* 12BC */ lw     $t9, GOT_fontAddText($gp)
/* 12C0 */ addiu  $a0, $zero, 0x1
/* 12C4 */ lw     $a3, 0x10($t6)
/* 12C8 */ sw     $zero, 0x14($sp)
/* 12CC */ sw     $t7, 0x10($sp)
/* 12D0 */ addiu  $a1, $zero, 0xF3
/* 12D4 */ jalr   $t9
/* 12D8 */ addiu  $a2, $zero, 0x49
/* 12DC */ lw     $t8, 0x0($s0)
/* 12E0 */ lw     $gp, 0x28($sp)
/* 12E4 */ addiu  $t0, $zero, 0x2
/* 12E8 */ lw     $t9, 0x8($t8)
/* 12EC */ addiu  $a0, $zero, 0x1
/* 12F0 */ addiu  $a1, $zero, 0xF3
/* 12F4 */ lw     $a3, 0xC($t9)
/* 12F8 */ lw     $t9, GOT_fontAddText($gp)
/* 12FC */ sw     $zero, 0x14($sp)
/* 1300 */ sw     $t0, 0x10($sp)
/* 1304 */ jalr   $t9
/* 1308 */ addiu  $a2, $zero, 0x63
/* 130C */ lw     $gp, 0x28($sp)
.L1310:
/* 1310 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 1314 */ lw     $a0, 0x30($sp)
/* 1318 */ or     $a1, $zero, $zero
/* 131C */ or     $a2, $zero, $zero
/* 1320 */ jalr   $t9
/* 1324 */ addiu  $a3, $zero, 0x1
/* 1328 */ lw     $gp, 0x28($sp)
/* 132C */ lw     $ra, 0x2C($sp)
/* 1330 */ lw     $s0, 0x24($sp)
/* 1334 */ addiu  $sp, $sp, 0x30
/* 1338 */ jr     $ra
/* 133C */ nop

# Sets the open page, 0 for none.
# export 3
glabel menuWarpSetPage
/* 1340 */ lui    $gp, 0x0
/* 1344 */ ori    $gp, $gp, 0x0
/* 1348 */ nop
/* 134C */ lw     $at, GOT_bss($gp)
/* 1350 */ sb     $a0, %lo(bss_0)($at)
/* 1354 */ jr     $ra
/* 1358 */ nop
/* 135C */ nop

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x4
bss_1C: .space 0x4
bss_20: .space 0x10
