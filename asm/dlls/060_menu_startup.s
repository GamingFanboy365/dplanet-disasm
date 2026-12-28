# DLL 60 (id 0x3C): menu_startup (first screen: Expansion Pak check, credits of the sound system: texts 242, 243)
# text 0xD20, rodata 0x10, data 0x20, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_startup_ctor
dll_dtor   menu_startup_dtor
dll_export menuStartupUpdate  # 0
dll_export menuStartupEmptyExport1  # 1
dll_export menuStartupDraw  # 2
dll_header_end

dll_got
got_import fontLoad, 0x10
got_import osMemSize, 0x14
got_import texLoad, 0x18
got_import gDLL_gametext, 0x1C
got_import loadMenuDlls, 0x20
got_import mainStartMap, 0x24
got_import gDLL_amseq, 0x28
got_import bitTableSet, 0x2C
got_import gDLL_camcontrol, 0x30
got_import gDLL_gameplay, 0x34
got_import texFreeTexture, 0x38
got_import mmFree, 0x3C
got_import D_8008C958, 0x40
got_import gDLL_screenfade, 0x44
got_import menuRequest, 0x48
got_import viGetSize, 0x4C
got_import fontSetWindowCoords, 0x50
got_import fontClearWindow, 0x54
got_import fontSetWindowFont, 0x58
got_import rcpClearBuffers, 0x5C
got_import fontGetLineHeight, 0x60
got_import fontSetWindowTextColour, 0x64
got_import fontAddText, 0x68
got_import texDrawRectWhole, 0x6C
got_import gDLL_wavepic, 0x70
got_import fontSetWindowWrap, 0x74
got_import fontDrawWindow, 0x78
dll_gp_relocs
    .word menu_startup_ctor
    .word menu_startup_dtor
    .word menuStartupUpdate
    .word menuStartupDraw
dll_data_relocs
dll_got_end

dll_text

glabel menu_startup_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x28
/* 0010 */ sw     $ra, 0x24($sp)
/* 0014 */ sw     $gp, 0x20($sp)
/* 0018 */ sw     $a0, 0x28($sp)
/* 001C */ lw     $t9, GOT_fontLoad($gp)
/* 0020 */ or     $a0, $zero, $zero
/* 0024 */ jalr   $t9
/* 0028 */ nop
/* 002C */ lw     $gp, 0x20($sp)
/* 0030 */ lui    $at, 0x80
/* 0034 */ lw     $t6, GOT_osMemSize($gp)
/* 0038 */ lw     $t6, 0x0($t6)
/* 003C */ beq    $t6, $at, .L94
/* 0040 */ nop
/* 0044 */ lw     $t9, GOT_texLoad($gp)
/* 0048 */ lw     $at, GOT_data($gp)
/* 004C */ addiu  $t7, $zero, 0x1
/* 0050 */ addiu  $a0, $zero, 0x2DA
/* 0054 */ jalr   $t9
/* 0058 */ sb     $t7, %lo(data_4)($at)
/* 005C */ lw     $gp, 0x20($sp)
/* 0060 */ addiu  $a0, $zero, 0xF3
/* 0064 */ lw     $t8, GOT_gDLL_gametext($gp)
/* 0068 */ lw     $at, GOT_data($gp)
/* 006C */ lw     $t8, 0x0($t8)
/* 0070 */ sw     $v0, %lo(data_10)($at)
/* 0074 */ lw     $t9, 0x0($t8)
/* 0078 */ lw     $t9, 0x14($t9)  # gDLL_gametext[4]
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x20($sp)
/* 0088 */ lw     $at, GOT_bss($gp)
/* 008C */ b      .L214
/* 0090 */ sw     $v0, %lo(bss_14)($at)
.L94:
/* 0094 */ lw     $at, GOT_bss($gp)
/* 0098 */ lw     $t9, GOT_fontLoad($gp)
/* 009C */ mtc1   $zero, $f4
/* 00A0 */ sb     $zero, %lo(bss_4)($at)
/* 00A4 */ lw     $at, GOT_bss($gp)
/* 00A8 */ addiu  $a0, $zero, 0x4
/* 00AC */ jalr   $t9
/* 00B0 */ swc1   $f4, %lo(bss_0)($at)
/* 00B4 */ lw     $gp, 0x20($sp)
/* 00B8 */ addiu  $a0, $zero, 0x5
/* 00BC */ lw     $t9, GOT_fontLoad($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ lw     $t9, GOT_loadMenuDlls($gp)
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x20($sp)
/* 00DC */ addiu  $a0, $zero, 0x1
/* 00E0 */ or     $a1, $zero, $zero
/* 00E4 */ lw     $t9, GOT_mainStartMap($gp)
/* 00E8 */ lw     $at, GOT_data($gp)
/* 00EC */ addiu  $a2, $zero, -0x1
/* 00F0 */ addiu  $a3, $zero, -0x1
/* 00F4 */ jalr   $t9
/* 00F8 */ sb     $zero, %lo(data_4)($at)
/* 00FC */ lw     $gp, 0x20($sp)
/* 0100 */ sw     $zero, 0x10($sp)
/* 0104 */ or     $a0, $zero, $zero
/* 0108 */ lw     $t0, GOT_gDLL_amseq($gp)
/* 010C */ addiu  $a1, $zero, 0x20
/* 0110 */ or     $a2, $zero, $zero
/* 0114 */ lw     $t0, 0x0($t0)
/* 0118 */ addiu  $a3, $zero, 0x2F
/* 011C */ lw     $t1, 0x0($t0)
/* 0120 */ lw     $t9, 0x4($t1)  # gDLL_amseq[0]
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x20($sp)
/* 0130 */ addiu  $a0, $zero, 0x44F
/* 0134 */ addiu  $a1, $zero, 0x1
/* 0138 */ lw     $t9, GOT_bitTableSet($gp)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x20($sp)
/* 0148 */ addiu  $a0, $zero, 0x1E
/* 014C */ addiu  $a1, $zero, 0x1
/* 0150 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 0154 */ lw     $t2, 0x0($t2)
/* 0158 */ lw     $t3, 0x0($t2)
/* 015C */ lw     $t9, 0x58($t3)  # gDLL_camcontrol[21]
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x20($sp)
/* 016C */ addiu  $a0, $zero, 0x2D2
/* 0170 */ lw     $t9, GOT_texLoad($gp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x20($sp)
/* 0180 */ addiu  $a0, $zero, 0x2D3
/* 0184 */ lw     $t9, GOT_texLoad($gp)
/* 0188 */ lw     $at, GOT_data($gp)
/* 018C */ jalr   $t9
/* 0190 */ sw     $v0, %lo(data_8)($at)
/* 0194 */ lw     $gp, 0x20($sp)
/* 0198 */ addiu  $a0, $zero, 0x2DB
/* 019C */ lw     $t9, GOT_texLoad($gp)
/* 01A0 */ lw     $at, GOT_data($gp)
/* 01A4 */ jalr   $t9
/* 01A8 */ sw     $v0, %lo(data_C)($at)
/* 01AC */ lw     $gp, 0x20($sp)
/* 01B0 */ addiu  $a0, $zero, 0x2DC
/* 01B4 */ lw     $t9, GOT_texLoad($gp)
/* 01B8 */ lw     $at, GOT_bss($gp)
/* 01BC */ jalr   $t9
/* 01C0 */ sw     $v0, %lo(bss_18)($at)
/* 01C4 */ lw     $gp, 0x20($sp)
/* 01C8 */ addiu  $a0, $zero, 0xF2
/* 01CC */ lw     $t4, GOT_gDLL_gametext($gp)
/* 01D0 */ lw     $at, GOT_bss($gp)
/* 01D4 */ lw     $t4, 0x0($t4)
/* 01D8 */ sw     $v0, %lo(bss_1C)($at)
/* 01DC */ lw     $t5, 0x0($t4)
/* 01E0 */ lw     $t9, 0x14($t5)  # gDLL_gametext[4]
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 01F4 */ lw     $at, GOT_bss($gp)
/* 01F8 */ lw     $t6, 0x0($t6)
/* 01FC */ sw     $v0, %lo(bss_14)($at)
/* 0200 */ lw     $t7, 0x0($t6)
/* 0204 */ lw     $t9, 0x3C($t7)  # gDLL_gameplay[14]
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x20($sp)
.L214:
/* 0214 */ lw     $at, GOT_bss($gp)
/* 0218 */ addiu  $t8, $zero, 0x2
/* 021C */ lw     $ra, 0x24($sp)
/* 0220 */ sb     $zero, %lo(bss_6)($at)
/* 0224 */ lw     $at, GOT_bss($gp)
/* 0228 */ sb     $t8, %lo(bss_5)($at)
/* 022C */ jr     $ra
/* 0230 */ addiu  $sp, $sp, 0x28

glabel menu_startup_dtor
/* 0234 */ lui    $gp, 0x0
/* 0238 */ ori    $gp, $gp, 0x0
/* 023C */ nop
/* 0240 */ addiu  $sp, $sp, -0x20
/* 0244 */ sw     $ra, 0x1C($sp)
/* 0248 */ sw     $gp, 0x18($sp)
/* 024C */ sw     $a0, 0x20($sp)
/* 0250 */ lw     $t6, GOT_data($gp)
/* 0254 */ addiu  $at, $zero, 0x1
/* 0258 */ lbu    $t6, %lo(data_4)($t6)
/* 025C */ bne    $t6, $at, .L27C
/* 0260 */ nop
/* 0264 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0268 */ lw     $a0, GOT_data($gp)
/* 026C */ jalr   $t9
/* 0270 */ lw     $a0, %lo(data_10)($a0)
/* 0274 */ b      .L2CC
/* 0278 */ lw     $gp, 0x18($sp)
.L27C:
/* 027C */ lw     $t9, GOT_texFreeTexture($gp)
/* 0280 */ lw     $a0, GOT_data($gp)
/* 0284 */ jalr   $t9
/* 0288 */ lw     $a0, %lo(data_8)($a0)
/* 028C */ lw     $gp, 0x18($sp)
/* 0290 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0294 */ lw     $a0, GOT_data($gp)
/* 0298 */ jalr   $t9
/* 029C */ lw     $a0, %lo(data_C)($a0)
/* 02A0 */ lw     $gp, 0x18($sp)
/* 02A4 */ lw     $t9, GOT_texFreeTexture($gp)
/* 02A8 */ lw     $a0, GOT_bss($gp)
/* 02AC */ jalr   $t9
/* 02B0 */ lw     $a0, %lo(bss_18)($a0)
/* 02B4 */ lw     $gp, 0x18($sp)
/* 02B8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 02BC */ lw     $a0, GOT_bss($gp)
/* 02C0 */ jalr   $t9
/* 02C4 */ lw     $a0, %lo(bss_1C)($a0)
/* 02C8 */ lw     $gp, 0x18($sp)
.L2CC:
/* 02CC */ lw     $t9, GOT_mmFree($gp)
/* 02D0 */ lw     $a0, GOT_bss($gp)
/* 02D4 */ jalr   $t9
/* 02D8 */ lw     $a0, %lo(bss_14)($a0)
/* 02DC */ lw     $gp, 0x18($sp)
/* 02E0 */ lw     $ra, 0x1C($sp)
/* 02E4 */ addiu  $sp, $sp, 0x20
/* 02E8 */ jr     $ra
/* 02EC */ nop

# Per frame: times, fades and the change to the next screen.
# export 0
glabel menuStartupUpdate
/* 02F0 */ lui    $gp, 0x0
/* 02F4 */ ori    $gp, $gp, 0x0
/* 02F8 */ nop
/* 02FC */ addiu  $sp, $sp, -0x20
/* 0300 */ sw     $ra, 0x1C($sp)
/* 0304 */ sw     $gp, 0x18($sp)
/* 0308 */ addiu  $a2, $zero, 0x1
/* 030C */ lw     $t6, GOT_data($gp)
/* 0310 */ lbu    $t6, %lo(data_4)($t6)
/* 0314 */ bne    $a2, $t6, .L324
/* 0318 */ nop
/* 031C */ b      .L4EC
/* 0320 */ or     $v0, $zero, $zero
.L324:
/* 0324 */ lw     $t0, GOT_bss($gp)
/* 0328 */ lw     $a3, GOT_D_8008C958($gp)
/* 032C */ lw     $v0, GOT_bss($gp)
/* 0330 */ addiu  $t0, $t0, %lo(bss_0)
/* 0334 */ lwc1   $f4, 0x0($t0)
/* 0338 */ lwc1   $f6, 0x0($a3)
/* 033C */ lui    $at, 0x434D
/* 0340 */ add.s  $f8, $f4, $f6
/* 0344 */ swc1   $f8, 0x0($t0)
/* 0348 */ lb     $v0, %lo(bss_6)($v0)
/* 034C */ bnez   $v0, .L3B0
/* 0350 */ nop
/* 0354 */ mtc1   $at, $f10
/* 0358 */ lwc1   $f16, 0x0($t0)
/* 035C */ c.lt.s $f10, $f16
/* 0360 */ nop
/* 0364 */ bc1f   .L3B0
/* 0368 */ nop
/* 036C */ lw     $t7, GOT_gDLL_screenfade($gp)
/* 0370 */ addiu  $a0, $zero, 0x1E
/* 0374 */ or     $a1, $a2, $zero
/* 0378 */ lw     $t7, 0x0($t7)
/* 037C */ lw     $t8, 0x0($t7)
/* 0380 */ lw     $t9, 0x8($t8)  # gDLL_screenfade[1]
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ addiu  $a2, $zero, 0x1
/* 0394 */ lw     $t0, GOT_bss($gp)
/* 0398 */ lw     $at, GOT_bss($gp)
/* 039C */ lw     $a3, GOT_D_8008C958($gp)
/* 03A0 */ addiu  $t0, $t0, %lo(bss_0)
/* 03A4 */ sb     $a2, %lo(bss_6)($at)
/* 03A8 */ b      .L418
/* 03AC */ lwc1   $f0, 0x0($t0)
.L3B0:
/* 03B0 */ bne    $a2, $v0, .L418
/* 03B4 */ lwc1   $f0, 0x0($t0)
/* 03B8 */ lui    $at, 0x4375
/* 03BC */ mtc1   $at, $f18
/* 03C0 */ nop
/* 03C4 */ c.lt.s $f18, $f0
/* 03C8 */ nop
/* 03CC */ bc1f   .L418
/* 03D0 */ nop
/* 03D4 */ lw     $t1, GOT_gDLL_screenfade($gp)
/* 03D8 */ addiu  $a0, $zero, 0x1E
/* 03DC */ or     $a1, $a2, $zero
/* 03E0 */ lw     $t1, 0x0($t1)
/* 03E4 */ lw     $t2, 0x0($t1)
/* 03E8 */ lw     $t9, 0xC($t2)  # gDLL_screenfade[2]
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x18($sp)
/* 03F8 */ addiu  $t3, $zero, 0x2
/* 03FC */ addiu  $a2, $zero, 0x1
/* 0400 */ lw     $t0, GOT_bss($gp)
/* 0404 */ lw     $at, GOT_bss($gp)
/* 0408 */ lw     $a3, GOT_D_8008C958($gp)
/* 040C */ addiu  $t0, $t0, %lo(bss_0)
/* 0410 */ sb     $t3, %lo(bss_6)($at)
/* 0414 */ lwc1   $f0, 0x0($t0)
.L418:
/* 0418 */ lw     $v0, GOT_data($gp)
/* 041C */ lbu    $v0, %lo(data_0)($v0)
/* 0420 */ slti   $at, $v0, 0x2
/* 0424 */ bnel   $at, $zero, .L448
/* 0428 */ slti   $at, $v0, 0x3
/* 042C */ lw     $v1, GOT_bss($gp)
/* 0430 */ lwc1   $f6, 0x0($a3)
/* 0434 */ addiu  $v1, $v1, %lo(bss_8)
/* 0438 */ lwc1   $f4, 0x0($v1)
/* 043C */ sub.s  $f8, $f4, $f6
/* 0440 */ swc1   $f8, 0x0($v1)
/* 0444 */ slti   $at, $v0, 0x3
.L448:
/* 0448 */ bnel   $at, $zero, .L46C
/* 044C */ slti   $at, $v0, 0x4
/* 0450 */ lw     $v1, GOT_bss($gp)
/* 0454 */ lwc1   $f16, 0x0($a3)
/* 0458 */ addiu  $v1, $v1, %lo(bss_C)
/* 045C */ lwc1   $f10, 0x0($v1)
/* 0460 */ sub.s  $f18, $f10, $f16
/* 0464 */ swc1   $f18, 0x0($v1)
/* 0468 */ slti   $at, $v0, 0x4
.L46C:
/* 046C */ bnel   $at, $zero, .L490
/* 0470 */ lui    $at, 0x4434
/* 0474 */ lw     $v0, GOT_bss($gp)
/* 0478 */ lwc1   $f6, 0x0($a3)
/* 047C */ addiu  $v0, $v0, %lo(bss_10)
/* 0480 */ lwc1   $f4, 0x0($v0)
/* 0484 */ sub.s  $f8, $f4, $f6
/* 0488 */ swc1   $f8, 0x0($v0)
/* 048C */ lui    $at, 0x4434
.L490:
/* 0490 */ mtc1   $at, $f10
/* 0494 */ nop
/* 0498 */ c.lt.s $f10, $f0
/* 049C */ nop
/* 04A0 */ bc1f   .L4B4
/* 04A4 */ nop
/* 04A8 */ lw     $v0, GOT_bss($gp)
/* 04AC */ addiu  $v0, $v0, %lo(bss_4)
/* 04B0 */ sb     $a2, 0x0($v0)
.L4B4:
/* 04B4 */ lw     $v0, GOT_bss($gp)
/* 04B8 */ addiu  $v0, $v0, %lo(bss_4)
/* 04BC */ lb     $t4, 0x0($v0)
/* 04C0 */ beql   $t4, $zero, .L4EC
/* 04C4 */ or     $v0, $zero, $zero
/* 04C8 */ mtc1   $zero, $f16
/* 04CC */ sb     $zero, 0x0($v0)
/* 04D0 */ addiu  $a0, $zero, 0x3
/* 04D4 */ swc1   $f16, 0x0($t0)
/* 04D8 */ lw     $t9, GOT_menuRequest($gp)
/* 04DC */ jalr   $t9
/* 04E0 */ nop
/* 04E4 */ lw     $gp, 0x18($sp)
/* 04E8 */ or     $v0, $zero, $zero
.L4EC:
/* 04EC */ lw     $ra, 0x1C($sp)
/* 04F0 */ addiu  $sp, $sp, 0x20
/* 04F4 */ jr     $ra
/* 04F8 */ nop

# does nothing
# export 1
glabel menuStartupEmptyExport1
/* 04FC */ jr     $ra
/* 0500 */ nop

# Draws the first screens.
# export 2
glabel menuStartupDraw
/* 0504 */ lui    $gp, 0x0
/* 0508 */ ori    $gp, $gp, 0x0
/* 050C */ nop
/* 0510 */ addiu  $sp, $sp, -0x60
/* 0514 */ sw     $ra, 0x3C($sp)
/* 0518 */ sw     $gp, 0x38($sp)
/* 051C */ sw     $a0, 0x60($sp)
/* 0520 */ sw     $a1, 0x64($sp)
/* 0524 */ sw     $a2, 0x68($sp)
/* 0528 */ lw     $t6, GOT_data($gp)
/* 052C */ lw     $t9, GOT_viGetSize($gp)
/* 0530 */ lw     $t6, %lo(data_18)($t6)
/* 0534 */ jalr   $t9
/* 0538 */ sw     $t6, 0x5C($sp)
/* 053C */ lw     $gp, 0x38($sp)
/* 0540 */ sw     $v0, 0x48($sp)
/* 0544 */ lw     $t9, GOT_viGetSize($gp)
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x38($sp)
/* 0554 */ lw     $a3, 0x48($sp)
/* 0558 */ srl    $t8, $v0, 16
/* 055C */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0560 */ andi   $t7, $a3, 0xFFFF
/* 0564 */ addiu  $a3, $t7, -0x32
/* 0568 */ sw     $t8, 0x10($sp)
/* 056C */ addiu  $a0, $zero, 0x2
/* 0570 */ or     $a1, $zero, $zero
/* 0574 */ jalr   $t9
/* 0578 */ or     $a2, $zero, $zero
/* 057C */ lw     $gp, 0x38($sp)
/* 0580 */ addiu  $a0, $zero, 0x2
/* 0584 */ lw     $t9, GOT_fontClearWindow($gp)
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lw     $gp, 0x38($sp)
/* 0594 */ addiu  $a0, $zero, 0x2
/* 0598 */ or     $a1, $zero, $zero
/* 059C */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $gp, 0x38($sp)
/* 05AC */ lw     $a0, 0x60($sp)
/* 05B0 */ lw     $a1, 0x64($sp)
/* 05B4 */ lw     $t9, GOT_rcpClearBuffers($gp)
/* 05B8 */ addiu  $a2, $zero, 0x1
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $gp, 0x38($sp)
/* 05C8 */ addiu  $at, $zero, 0x1
/* 05CC */ lw     $t9, GOT_data($gp)
/* 05D0 */ lbu    $t9, %lo(data_4)($t9)
/* 05D4 */ bne    $t9, $at, .L780
/* 05D8 */ nop
/* 05DC */ lw     $t9, GOT_fontGetLineHeight($gp)
/* 05E0 */ or     $a0, $zero, $zero
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x38($sp)
/* 05F0 */ addiu  $t0, $zero, 0xFF
/* 05F4 */ addiu  $t1, $zero, 0xFF
/* 05F8 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 05FC */ sw     $v0, 0x50($sp)
/* 0600 */ sw     $t1, 0x14($sp)
/* 0604 */ sw     $t0, 0x10($sp)
/* 0608 */ addiu  $a0, $zero, 0x2
/* 060C */ addiu  $a1, $zero, 0xB7
/* 0610 */ addiu  $a2, $zero, 0x8B
/* 0614 */ jalr   $t9
/* 0618 */ addiu  $a3, $zero, 0x61
/* 061C */ lw     $gp, 0x38($sp)
/* 0620 */ addiu  $t4, $zero, 0x1
/* 0624 */ addiu  $t5, $zero, 0x4
/* 0628 */ lw     $t2, GOT_bss($gp)
/* 062C */ lw     $t9, GOT_fontAddText($gp)
/* 0630 */ addiu  $a0, $zero, 0x2
/* 0634 */ lw     $t2, %lo(bss_14)($t2)
/* 0638 */ addiu  $a1, $zero, 0x140
/* 063C */ addiu  $a2, $zero, 0xC6
/* 0640 */ lw     $t3, 0x8($t2)
/* 0644 */ lw     $a3, 0x0($t3)
/* 0648 */ sw     $t5, 0x14($sp)
/* 064C */ jalr   $t9
/* 0650 */ sw     $t4, 0x10($sp)
/* 0654 */ lw     $gp, 0x38($sp)
/* 0658 */ addiu  $t9, $zero, 0x4
/* 065C */ addiu  $t8, $zero, 0x1
/* 0660 */ lw     $t6, GOT_bss($gp)
/* 0664 */ addiu  $a0, $zero, 0x2
/* 0668 */ addiu  $a1, $zero, 0x140
/* 066C */ lw     $t6, %lo(bss_14)($t6)
/* 0670 */ addiu  $a2, $zero, 0x110
/* 0674 */ lw     $t7, 0x8($t6)
/* 0678 */ lw     $a3, 0x4($t7)
/* 067C */ sw     $t9, 0x14($sp)
/* 0680 */ lw     $t9, GOT_fontAddText($gp)
/* 0684 */ sw     $t8, 0x10($sp)
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ lw     $gp, 0x38($sp)
/* 0694 */ lw     $a2, 0x50($sp)
/* 0698 */ addiu  $t2, $zero, 0x1
/* 069C */ lw     $t0, GOT_bss($gp)
/* 06A0 */ lw     $t9, GOT_fontAddText($gp)
/* 06A4 */ addiu  $t3, $zero, 0x4
/* 06A8 */ lw     $t0, %lo(bss_14)($t0)
/* 06AC */ addiu  $a0, $zero, 0x2
/* 06B0 */ addiu  $a1, $zero, 0x140
/* 06B4 */ lw     $t1, 0x8($t0)
/* 06B8 */ addiu  $a2, $a2, 0x110
/* 06BC */ lw     $a3, 0x8($t1)
/* 06C0 */ sw     $t3, 0x14($sp)
/* 06C4 */ jalr   $t9
/* 06C8 */ sw     $t2, 0x10($sp)
/* 06CC */ lw     $gp, 0x38($sp)
/* 06D0 */ addiu  $t6, $zero, 0x1
/* 06D4 */ addiu  $t7, $zero, 0x4
/* 06D8 */ lw     $t4, GOT_bss($gp)
/* 06DC */ lw     $t9, GOT_fontAddText($gp)
/* 06E0 */ addiu  $a0, $zero, 0x2
/* 06E4 */ lw     $t4, %lo(bss_14)($t4)
/* 06E8 */ addiu  $a1, $zero, 0x140
/* 06EC */ addiu  $a2, $zero, 0x164
/* 06F0 */ lw     $t5, 0x8($t4)
/* 06F4 */ lw     $a3, 0xC($t5)
/* 06F8 */ sw     $t7, 0x14($sp)
/* 06FC */ jalr   $t9
/* 0700 */ sw     $t6, 0x10($sp)
/* 0704 */ lw     $gp, 0x38($sp)
/* 0708 */ lw     $a2, 0x50($sp)
/* 070C */ addiu  $t0, $zero, 0x1
/* 0710 */ lw     $t8, GOT_bss($gp)
/* 0714 */ addiu  $t1, $zero, 0x4
/* 0718 */ addiu  $a0, $zero, 0x2
/* 071C */ lw     $t8, %lo(bss_14)($t8)
/* 0720 */ addiu  $a1, $zero, 0x140
/* 0724 */ addiu  $a2, $a2, 0x164
/* 0728 */ lw     $t9, 0x8($t8)
/* 072C */ lw     $a3, 0x10($t9)
/* 0730 */ lw     $t9, GOT_fontAddText($gp)
/* 0734 */ sw     $t1, 0x14($sp)
/* 0738 */ sw     $t0, 0x10($sp)
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ lw     $gp, 0x38($sp)
/* 0748 */ addiu  $t2, $zero, 0xFF
/* 074C */ sw     $t2, 0x18($sp)
/* 0750 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0754 */ lw     $a1, GOT_data($gp)
/* 0758 */ lw     $a0, 0x60($sp)
/* 075C */ addiu  $a2, $zero, 0xFD
/* 0760 */ addiu  $a3, $zero, 0x42
/* 0764 */ sw     $zero, 0x10($sp)
/* 0768 */ sw     $zero, 0x14($sp)
/* 076C */ sw     $zero, 0x1C($sp)
/* 0770 */ jalr   $t9
/* 0774 */ lw     $a1, %lo(data_10)($a1)
/* 0778 */ b      .LCBC
/* 077C */ lw     $gp, 0x38($sp)
.L780:
/* 0780 */ lw     $t3, GOT_gDLL_wavepic($gp)
/* 0784 */ lw     $a0, 0x60($sp)
/* 0788 */ lw     $a1, 0x64($sp)
/* 078C */ lw     $t3, 0x0($t3)
/* 0790 */ lw     $t4, 0x0($t3)
/* 0794 */ lw     $t9, 0xC($t4)  # gDLL_wavepic[2]
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lw     $gp, 0x38($sp)
/* 07A4 */ lw     $at, GOT_bss($gp)
/* 07A8 */ lwc1   $f0, %lo(bss_0)($at)
/* 07AC */ lui    $at, 0x4370
/* 07B0 */ mtc1   $at, $f4
/* 07B4 */ nop
/* 07B8 */ c.lt.s $f0, $f4
/* 07BC */ nop
/* 07C0 */ bc1fl  .L984
/* 07C4 */ lui    $at, 0x4370
/* 07C8 */ lw     $t9, GOT_fontSetWindowWrap($gp)
/* 07CC */ addiu  $a0, $zero, 0x2
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $gp, 0x38($sp)
/* 07DC */ addiu  $t5, $zero, 0xFF
/* 07E0 */ addiu  $t6, $zero, 0xFF
/* 07E4 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 07E8 */ sw     $t6, 0x14($sp)
/* 07EC */ sw     $t5, 0x10($sp)
/* 07F0 */ addiu  $a0, $zero, 0x2
/* 07F4 */ addiu  $a1, $zero, 0xB7
/* 07F8 */ addiu  $a2, $zero, 0x8B
/* 07FC */ jalr   $t9
/* 0800 */ addiu  $a3, $zero, 0x61
/* 0804 */ lw     $gp, 0x38($sp)
/* 0808 */ addiu  $t0, $zero, 0x1
/* 080C */ addiu  $a0, $zero, 0x2
/* 0810 */ lw     $t7, GOT_bss($gp)
/* 0814 */ lw     $t9, GOT_fontAddText($gp)
/* 0818 */ addiu  $a1, $zero, 0x39
/* 081C */ lw     $t7, %lo(bss_14)($t7)
/* 0820 */ addiu  $a2, $zero, 0x36
/* 0824 */ lw     $t8, 0x8($t7)
/* 0828 */ lw     $a3, 0x0($t8)
/* 082C */ sw     $zero, 0x14($sp)
/* 0830 */ jalr   $t9
/* 0834 */ sw     $t0, 0x10($sp)
/* 0838 */ lw     $gp, 0x38($sp)
/* 083C */ addiu  $t3, $zero, 0x1
/* 0840 */ addiu  $a0, $zero, 0x2
/* 0844 */ lw     $t1, GOT_bss($gp)
/* 0848 */ lw     $t9, GOT_fontAddText($gp)
/* 084C */ addiu  $a1, $zero, 0xB3
/* 0850 */ lw     $t1, %lo(bss_14)($t1)
/* 0854 */ addiu  $a2, $zero, 0x58
/* 0858 */ lw     $t2, 0x8($t1)
/* 085C */ lw     $a3, 0x4($t2)
/* 0860 */ sw     $zero, 0x14($sp)
/* 0864 */ jalr   $t9
/* 0868 */ sw     $t3, 0x10($sp)
/* 086C */ lw     $gp, 0x38($sp)
/* 0870 */ addiu  $t5, $zero, 0x1
/* 0874 */ addiu  $a0, $zero, 0x2
/* 0878 */ lw     $t4, GOT_bss($gp)
/* 087C */ addiu  $a1, $zero, 0x39
/* 0880 */ addiu  $a2, $zero, 0xAC
/* 0884 */ lw     $t4, %lo(bss_14)($t4)
/* 0888 */ lw     $t9, 0x8($t4)
/* 088C */ lw     $a3, 0x8($t9)
/* 0890 */ lw     $t9, GOT_fontAddText($gp)
/* 0894 */ sw     $zero, 0x14($sp)
/* 0898 */ sw     $t5, 0x10($sp)
/* 089C */ jalr   $t9
/* 08A0 */ nop
/* 08A4 */ lw     $gp, 0x38($sp)
/* 08A8 */ addiu  $t8, $zero, 0x1
/* 08AC */ addiu  $a0, $zero, 0x2
/* 08B0 */ lw     $t6, GOT_bss($gp)
/* 08B4 */ lw     $t9, GOT_fontAddText($gp)
/* 08B8 */ addiu  $a1, $zero, 0x39
/* 08BC */ lw     $t6, %lo(bss_14)($t6)
/* 08C0 */ addiu  $a2, $zero, 0xDE
/* 08C4 */ lw     $t7, 0x8($t6)
/* 08C8 */ lw     $a3, 0xC($t7)
/* 08CC */ sw     $zero, 0x14($sp)
/* 08D0 */ jalr   $t9
/* 08D4 */ sw     $t8, 0x10($sp)
/* 08D8 */ lw     $gp, 0x38($sp)
/* 08DC */ addiu  $t2, $zero, 0x1
/* 08E0 */ addiu  $a0, $zero, 0x2
/* 08E4 */ lw     $t0, GOT_bss($gp)
/* 08E8 */ lw     $t9, GOT_fontAddText($gp)
/* 08EC */ addiu  $a1, $zero, 0x39
/* 08F0 */ lw     $t0, %lo(bss_14)($t0)
/* 08F4 */ addiu  $a2, $zero, 0x17D
/* 08F8 */ lw     $t1, 0x8($t0)
/* 08FC */ lw     $a3, 0x10($t1)
/* 0900 */ sw     $zero, 0x14($sp)
/* 0904 */ jalr   $t9
/* 0908 */ sw     $t2, 0x10($sp)
/* 090C */ lw     $gp, 0x38($sp)
/* 0910 */ addiu  $t3, $zero, 0xFF
/* 0914 */ sw     $t3, 0x18($sp)
/* 0918 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 091C */ lw     $a1, GOT_bss($gp)
/* 0920 */ lw     $a0, 0x60($sp)
/* 0924 */ addiu  $a2, $zero, 0x3A
/* 0928 */ addiu  $a3, $zero, 0x65
/* 092C */ sw     $zero, 0x10($sp)
/* 0930 */ sw     $zero, 0x14($sp)
/* 0934 */ sw     $zero, 0x1C($sp)
/* 0938 */ jalr   $t9
/* 093C */ lw     $a1, %lo(bss_18)($a1)
/* 0940 */ lw     $gp, 0x38($sp)
/* 0944 */ addiu  $t4, $zero, 0xFF
/* 0948 */ sw     $t4, 0x18($sp)
/* 094C */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0950 */ lw     $a1, GOT_bss($gp)
/* 0954 */ lw     $a0, 0x60($sp)
/* 0958 */ addiu  $a2, $zero, 0x16D
/* 095C */ addiu  $a3, $zero, 0x68
/* 0960 */ sw     $zero, 0x10($sp)
/* 0964 */ sw     $zero, 0x14($sp)
/* 0968 */ sw     $zero, 0x1C($sp)
/* 096C */ jalr   $t9
/* 0970 */ lw     $a1, %lo(bss_1C)($a1)
/* 0974 */ lw     $gp, 0x38($sp)
/* 0978 */ lw     $at, GOT_bss($gp)
/* 097C */ lwc1   $f0, %lo(bss_0)($at)
/* 0980 */ lui    $at, 0x4370
.L984:
/* 0984 */ mtc1   $at, $f6
/* 0988 */ nop
/* 098C */ c.lt.s $f6, $f0
/* 0990 */ nop
/* 0994 */ bc1fl  .LA28
/* 0998 */ lui    $at, 0x3F80
/* 099C */ lw     $v1, GOT_data($gp)
/* 09A0 */ lui    $at, 0x3F80
/* 09A4 */ addiu  $t5, $zero, 0x1
/* 09A8 */ addiu  $v1, $v1, %lo(data_0)
/* 09AC */ lbu    $t9, 0x0($v1)
/* 09B0 */ addiu  $t6, $zero, -0x12
/* 09B4 */ addiu  $t7, $sp, 0x5C
/* 09B8 */ bnez   $t9, .LA24
/* 09BC */ ori    $t8, $zero, 0xE002
/* 09C0 */ lw     $t2, GOT_gDLL_wavepic($gp)
/* 09C4 */ mtc1   $at, $f14
/* 09C8 */ sb     $t5, 0x0($v1)
/* 09CC */ lw     $t2, 0x0($t2)
/* 09D0 */ addiu  $t0, $zero, 0x5
/* 09D4 */ addiu  $t1, $zero, 0x1
/* 09D8 */ sw     $t1, 0x24($sp)
/* 09DC */ sw     $t0, 0x20($sp)
/* 09E0 */ sw     $t6, 0x10($sp)
/* 09E4 */ sw     $t7, 0x18($sp)
/* 09E8 */ sw     $t8, 0x1C($sp)
/* 09EC */ sw     $zero, 0x28($sp)
/* 09F0 */ sw     $zero, 0x2C($sp)
/* 09F4 */ swc1   $f14, 0x14($sp)
/* 09F8 */ lw     $t3, 0x0($t2)
/* 09FC */ addiu  $a0, $zero, 0x41A
/* 0A00 */ addiu  $a1, $zero, 0x2C9
/* 0A04 */ lw     $t9, 0x4($t3)  # gDLL_wavepic[0]
/* 0A08 */ addiu  $a2, $zero, 0xF
/* 0A0C */ addiu  $a3, $zero, -0x1D6
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lw     $gp, 0x38($sp)
/* 0A1C */ lw     $at, GOT_bss($gp)
/* 0A20 */ lwc1   $f0, %lo(bss_0)($at)
.LA24:
/* 0A24 */ lui    $at, 0x3F80
.LA28:
/* 0A28 */ mtc1   $at, $f14
/* 0A2C */ lui    $at, 0x438C
/* 0A30 */ mtc1   $at, $f8
/* 0A34 */ lw     $v1, GOT_data($gp)
/* 0A38 */ addiu  $at, $zero, 0x1
/* 0A3C */ c.lt.s $f8, $f0
/* 0A40 */ addiu  $v1, $v1, %lo(data_0)
/* 0A44 */ lbu    $v0, 0x0($v1)
/* 0A48 */ bc1fl  .LA78
/* 0A4C */ lui    $at, 0x43E1
/* 0A50 */ bnel   $v0, $at, .LA78
/* 0A54 */ lui    $at, 0x43E1
/* 0A58 */ lw     $at, GOT_ro($gp)
/* 0A5C */ addiu  $t4, $zero, 0x3
/* 0A60 */ sb     $t4, 0x0($v1)
/* 0A64 */ lwc1   $f10, %lo(ro_0)($at)
/* 0A68 */ lw     $at, GOT_bss($gp)
/* 0A6C */ swc1   $f10, %lo(bss_8)($at)
/* 0A70 */ lbu    $v0, 0x0($v1)
/* 0A74 */ lui    $at, 0x43E1
.LA78:
/* 0A78 */ mtc1   $at, $f18
/* 0A7C */ addiu  $at, $zero, 0x3
/* 0A80 */ c.lt.s $f18, $f0
/* 0A84 */ nop
/* 0A88 */ bc1fl  .LAB4
/* 0A8C */ slti   $at, $v0, 0x4
/* 0A90 */ bne    $v0, $at, .LAB0
/* 0A94 */ lui    $at, 0x4348
/* 0A98 */ mtc1   $at, $f4
/* 0A9C */ lw     $at, GOT_bss($gp)
/* 0AA0 */ addiu  $t5, $zero, 0x4
/* 0AA4 */ sb     $t5, 0x0($v1)
/* 0AA8 */ swc1   $f4, %lo(bss_10)($at)
/* 0AAC */ lbu    $v0, 0x0($v1)
.LAB0:
/* 0AB0 */ slti   $at, $v0, 0x4
.LAB4:
/* 0AB4 */ bnez   $at, .LB84
/* 0AB8 */ lui    $at, 0x42C8
/* 0ABC */ mtc1   $at, $f12
/* 0AC0 */ lw     $at, GOT_bss($gp)
/* 0AC4 */ mtc1   $zero, $f16
/* 0AC8 */ lwc1   $f2, %lo(bss_10)($at)
/* 0ACC */ lui    $at, 0x437F
/* 0AD0 */ mtc1   $at, $f4
/* 0AD4 */ c.le.s $f2, $f12
/* 0AD8 */ nop
/* 0ADC */ bc1fl  .LAF8
/* 0AE0 */ sub.s  $f10, $f2, $f12
/* 0AE4 */ sub.s  $f6, $f12, $f2
/* 0AE8 */ div.s  $f8, $f6, $f12
/* 0AEC */ b      .LB00
/* 0AF0 */ sub.s  $f0, $f14, $f8
/* 0AF4 */ sub.s  $f10, $f2, $f12
.LAF8:
/* 0AF8 */ div.s  $f18, $f10, $f12
/* 0AFC */ sub.s  $f0, $f14, $f18
.LB00:
/* 0B00 */ c.lt.s $f0, $f16
/* 0B04 */ nop
/* 0B08 */ bc1fl  .LB1C
/* 0B0C */ c.lt.s $f14, $f0
/* 0B10 */ b      .LB2C
/* 0B14 */ mov.s  $f0, $f16
/* 0B18 */ c.lt.s $f14, $f0
.LB1C:
/* 0B1C */ nop
/* 0B20 */ bc1f   .LB2C
/* 0B24 */ nop
/* 0B28 */ mov.s  $f0, $f14
.LB2C:
/* 0B2C */ mul.s  $f6, $f4, $f0
/* 0B30 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0B34 */ lw     $a1, GOT_data($gp)
/* 0B38 */ lw     $a0, 0x60($sp)
/* 0B3C */ addiu  $a2, $zero, 0x5D
/* 0B40 */ addiu  $a3, $zero, 0xC6
/* 0B44 */ sw     $zero, 0x10($sp)
/* 0B48 */ trunc.w.s $f8, $f6
/* 0B4C */ sw     $zero, 0x14($sp)
/* 0B50 */ sw     $zero, 0x1C($sp)
/* 0B54 */ lw     $a1, %lo(data_C)($a1)
/* 0B58 */ mfc1   $t7, $f8
/* 0B5C */ nop
/* 0B60 */ sll    $t8, $t7, 16
/* 0B64 */ sra    $t0, $t8, 16
/* 0B68 */ jalr   $t9
/* 0B6C */ sw     $t0, 0x18($sp)
/* 0B70 */ lw     $gp, 0x38($sp)
/* 0B74 */ lui    $at, 0x3F80
/* 0B78 */ mtc1   $at, $f14
/* 0B7C */ lw     $v0, GOT_data($gp)
/* 0B80 */ lbu    $v0, %lo(data_0)($v0)
.LB84:
/* 0B84 */ mtc1   $zero, $f16
/* 0B88 */ slti   $at, $v0, 0x2
/* 0B8C */ bnez   $at, .LCBC
/* 0B90 */ lui    $at, 0x42D4
/* 0B94 */ mtc1   $at, $f12
/* 0B98 */ lw     $at, GOT_bss($gp)
/* 0B9C */ lwc1   $f2, %lo(bss_8)($at)
/* 0BA0 */ c.le.s $f2, $f12
/* 0BA4 */ nop
/* 0BA8 */ bc1f   .LBC0
/* 0BAC */ nop
/* 0BB0 */ sub.s  $f10, $f12, $f2
/* 0BB4 */ div.s  $f18, $f10, $f12
/* 0BB8 */ b      .LBD4
/* 0BBC */ sub.s  $f0, $f14, $f18
.LBC0:
/* 0BC0 */ lw     $at, GOT_ro($gp)
/* 0BC4 */ lwc1   $f4, %lo(ro_4)($at)
/* 0BC8 */ sub.s  $f6, $f2, $f4
/* 0BCC */ div.s  $f8, $f6, $f12
/* 0BD0 */ sub.s  $f0, $f14, $f8
.LBD4:
/* 0BD4 */ c.lt.s $f0, $f16
/* 0BD8 */ lui    $at, 0x437F
/* 0BDC */ mtc1   $at, $f10
/* 0BE0 */ lui    $at, 0x4F00
/* 0BE4 */ bc1fl  .LBF8
/* 0BE8 */ c.lt.s $f14, $f0
/* 0BEC */ b      .LC08
/* 0BF0 */ mov.s  $f0, $f16
/* 0BF4 */ c.lt.s $f14, $f0
.LBF8:
/* 0BF8 */ nop
/* 0BFC */ bc1f   .LC08
/* 0C00 */ nop
/* 0C04 */ mov.s  $f0, $f14
.LC08:
/* 0C08 */ mul.s  $f18, $f10, $f0
/* 0C0C */ addiu  $t2, $zero, 0x1
/* 0C10 */ lw     $a1, GOT_data($gp)
/* 0C14 */ lw     $a0, 0x60($sp)
/* 0C18 */ addiu  $a2, $zero, 0x5F
/* 0C1C */ addiu  $a3, $zero, 0xC8
/* 0C20 */ sw     $zero, 0x10($sp)
/* 0C24 */ cfc1   $t1, $31
/* 0C28 */ ctc1   $t2, $31
/* 0C2C */ sw     $zero, 0x14($sp)
/* 0C30 */ lw     $a1, %lo(data_8)($a1)
/* 0C34 */ cvt.w.s $f4, $f18
/* 0C38 */ cfc1   $t2, $31
/* 0C3C */ nop
/* 0C40 */ andi   $t2, $t2, 0x78
/* 0C44 */ beql   $t2, $zero, .LC94
/* 0C48 */ mfc1   $t2, $f4
/* 0C4C */ mtc1   $at, $f4
/* 0C50 */ addiu  $t2, $zero, 0x1
/* 0C54 */ sub.s  $f4, $f18, $f4
/* 0C58 */ ctc1   $t2, $31
/* 0C5C */ nop
/* 0C60 */ cvt.w.s $f4, $f4
/* 0C64 */ cfc1   $t2, $31
/* 0C68 */ nop
/* 0C6C */ andi   $t2, $t2, 0x78
/* 0C70 */ bnez   $t2, .LC88
/* 0C74 */ nop
/* 0C78 */ mfc1   $t2, $f4
/* 0C7C */ lui    $at, 0x8000
/* 0C80 */ b      .LCA0
/* 0C84 */ or     $t2, $t2, $at
.LC88:
/* 0C88 */ b      .LCA0
/* 0C8C */ addiu  $t2, $zero, -0x1
/* 0C90 */ mfc1   $t2, $f4
.LC94:
/* 0C94 */ nop
/* 0C98 */ bltz   $t2, .LC88
/* 0C9C */ nop
.LCA0:
/* 0CA0 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0CA4 */ ctc1   $t1, $31
/* 0CA8 */ andi   $t3, $t2, 0xFF
/* 0CAC */ sw     $t3, 0x18($sp)
/* 0CB0 */ jalr   $t9
/* 0CB4 */ sw     $zero, 0x1C($sp)
/* 0CB8 */ lw     $gp, 0x38($sp)
.LCBC:
/* 0CBC */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0CC0 */ lw     $a0, 0x60($sp)
/* 0CC4 */ or     $a1, $zero, $zero
/* 0CC8 */ or     $a2, $zero, $zero
/* 0CCC */ jalr   $t9
/* 0CD0 */ addiu  $a3, $zero, 0x2
/* 0CD4 */ lw     $gp, 0x38($sp)
/* 0CD8 */ lw     $v0, GOT_bss($gp)
/* 0CDC */ addiu  $v0, $v0, %lo(bss_5)
/* 0CE0 */ lb     $t9, 0x0($v0)
/* 0CE4 */ addiu  $t4, $t9, -0x1
/* 0CE8 */ sb     $t4, 0x0($v0)
/* 0CEC */ lb     $t5, 0x0($v0)
/* 0CF0 */ bgezl  $t5, .LD00
/* 0CF4 */ lw     $ra, 0x3C($sp)
/* 0CF8 */ sb     $zero, 0x0($v0)
/* 0CFC */ lw     $ra, 0x3C($sp)
.LD00:
/* 0D00 */ addiu  $sp, $sp, 0x60
/* 0D04 */ jr     $ra
/* 0D08 */ nop

# does nothing and is neither exported nor called
glabel menuStartupEmptyUnused
/* 0D0C */ jr     $ra
/* 0D10 */ nop
/* 0D14 */ nop
/* 0D18 */ nop
/* 0D1C */ nop

dll_rodata
ro_0:
    .word 0x43D48000  # 425f
ro_4:
    .word 0x439F8000  # 319f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000
data_10:
    .word 0x00000000
    .word 0x02040103
data_18:
    .word 0xE49C44FF
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x1
bss_5: .space 0x1
bss_6: .space 0x2
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x4
bss_1C: .space 0x4
