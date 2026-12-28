# DLL 67 (id 0x43): menu_gameover (CONTINUE PLAYING? / GAME OVER: text 512)
# text 0x1280, rodata 0x10, data 0xF0, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_gameover_ctor
dll_dtor   menu_gameover_dtor
dll_export menuGameoverUpdate  # 0
dll_export menuGameoverEmptyExport1  # 1
dll_export menuGameoverDraw  # 2
dll_header_end

dll_got
got_import gDLL_gameplay, 0x10
got_import texLoad, 0x14
got_import fontLoad, 0x18
got_import gDLL_gametext, 0x1C
got_import menuGetCanContinue, 0x20
got_import gDLL_picmenu, 0x24
got_import texFreeTexture, 0x28
got_import fontUnload, 0x2C
got_import mmFree, 0x30
got_import objGetPlayer, 0x34
got_import D_8008C950, 0x38
got_import gDLL_screenfade, 0x3C
got_import mainReturnToTitle, 0x40
got_import menuRequest, 0x44
got_import D_8008C958, 0x48
got_import camGetViewArea, 0x4C
got_import dlSetCombine, 0x50
got_import dlSetOtherMode, 0x54
got_import dlSetPrimColour, 0x58
got_import D_80092A90, 0x5C
got_import viGetSize, 0x60
got_import fontSetWindowCoords, 0x64
got_import fontClearWindow, 0x68
got_import fontSetWindowFont, 0x6C
got_import fontSetWindowTextColour, 0x70
got_import fontAddText, 0x74
got_import texDrawRectWhole, 0x78
got_import sprintf, 0x7C
got_import fontDrawWindow, 0x80
dll_gp_relocs
    .word menu_gameover_ctor
    .word menu_gameover_dtor
    .word menuGameoverUpdate
    .word menuGameoverDraw
dll_data_relocs
dll_got_end

dll_text

glabel menu_gameover_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x48
/* 0010 */ sw     $ra, 0x3C($sp)
/* 0014 */ sw     $gp, 0x38($sp)
/* 0018 */ sw     $a0, 0x48($sp)
/* 001C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0020 */ lw     $t6, 0x0($t6)
/* 0024 */ lw     $t7, 0x0($t6)
/* 0028 */ lw     $t9, 0x8C($t7)  # gDLL_gameplay[34]
/* 002C */ jalr   $t9
/* 0030 */ nop
/* 0034 */ lw     $gp, 0x38($sp)
/* 0038 */ sw     $v0, 0x44($sp)
/* 003C */ addiu  $a0, $zero, 0x310
/* 0040 */ lw     $t9, GOT_texLoad($gp)
/* 0044 */ jalr   $t9
/* 0048 */ nop
/* 004C */ lw     $gp, 0x38($sp)
/* 0050 */ or     $a0, $zero, $zero
/* 0054 */ lw     $t9, GOT_fontLoad($gp)
/* 0058 */ lw     $at, GOT_bss($gp)
/* 005C */ jalr   $t9
/* 0060 */ sw     $v0, %lo(bss_4)($at)
/* 0064 */ lw     $gp, 0x38($sp)
/* 0068 */ addiu  $a0, $zero, 0x200
/* 006C */ lw     $t8, GOT_gDLL_gametext($gp)
/* 0070 */ lw     $t8, 0x0($t8)
/* 0074 */ lw     $t0, 0x0($t8)
/* 0078 */ lw     $t9, 0x14($t0)  # gDLL_gametext[4]
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x38($sp)
/* 0088 */ lw     $t2, 0x44($sp)
/* 008C */ addiu  $t1, $zero, 0x1
/* 0090 */ lw     $at, GOT_bss($gp)
/* 0094 */ sw     $v0, %lo(bss_0)($at)
/* 0098 */ sb     $t1, 0xB($t2)
/* 009C */ lw     $t9, GOT_menuGetCanContinue($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ addiu  $v1, $zero, 0x1
/* 00AC */ bne    $v0, $v1, .LE4
/* 00B0 */ lw     $gp, 0x38($sp)
/* 00B4 */ lw     $t3, 0x44($sp)
/* 00B8 */ lb     $t4, 0xB($t3)
/* 00BC */ blez   $t4, .LE4
/* 00C0 */ nop
/* 00C4 */ lw     $a0, GOT_data($gp)
/* 00C8 */ lw     $at, GOT_bss($gp)
/* 00CC */ addiu  $a0, $a0, %lo(data_0)
/* 00D0 */ sb     $zero, %lo(bss_14)($at)
/* 00D4 */ lhu    $t5, 0x16($a0)
/* 00D8 */ ori    $t6, $t5, 0x1000
/* 00DC */ b      .LF8
/* 00E0 */ sh     $t6, 0x16($a0)
.LE4:
/* 00E4 */ lw     $at, GOT_bss($gp)
/* 00E8 */ lw     $a0, GOT_data($gp)
/* 00EC */ addiu  $t7, $zero, 0x2
/* 00F0 */ sb     $t7, %lo(bss_14)($at)
/* 00F4 */ addiu  $a0, $a0, %lo(data_0)
.LF8:
/* 00F8 */ lw     $v0, GOT_bss($gp)
/* 00FC */ addiu  $t4, $zero, 0xB7
/* 0100 */ addiu  $t5, $zero, 0x8B
/* 0104 */ lw     $v0, %lo(bss_0)($v0)
/* 0108 */ addiu  $t6, $zero, 0x61
/* 010C */ addiu  $t7, $zero, 0xFF
/* 0110 */ lw     $t8, 0x8($v0)
/* 0114 */ addiu  $a1, $zero, 0x4
/* 0118 */ addiu  $a2, $zero, 0x3
/* 011C */ lw     $t0, 0x8($t8)
/* 0120 */ addiu  $t8, $zero, 0xD7
/* 0124 */ or     $a3, $zero, $zero
/* 0128 */ sw     $t0, 0x0($a0)
/* 012C */ lw     $t9, 0x8($v0)
/* 0130 */ addiu  $t0, $zero, 0x3D
/* 0134 */ lw     $t1, 0x1C($t9)
/* 0138 */ lw     $t9, GOT_gDLL_picmenu($gp)
/* 013C */ sw     $t1, 0x3C($a0)
/* 0140 */ lw     $t2, 0x8($v0)
/* 0144 */ lw     $t3, 0x20($t2)
/* 0148 */ sb     $v1, 0xD2($a0)
/* 014C */ sw     $t0, 0x2C($sp)
/* 0150 */ sw     $t3, 0x78($a0)
/* 0154 */ lw     $t9, 0x0($t9)
/* 0158 */ sw     $t8, 0x28($sp)
/* 015C */ sw     $t7, 0x24($sp)
/* 0160 */ sw     $t6, 0x20($sp)
/* 0164 */ sw     $t5, 0x1C($sp)
/* 0168 */ sw     $t4, 0x18($sp)
/* 016C */ sw     $zero, 0x14($sp)
/* 0170 */ sw     $zero, 0x10($sp)
/* 0174 */ lw     $t1, 0x0($t9)
/* 0178 */ lw     $t9, 0x4($t1)  # gDLL_picmenu[0]
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x38($sp)
/* 0188 */ lw     $ra, 0x3C($sp)
/* 018C */ addiu  $sp, $sp, 0x48
/* 0190 */ jr     $ra
/* 0194 */ nop

glabel menu_gameover_dtor
/* 0198 */ lui    $gp, 0x0
/* 019C */ ori    $gp, $gp, 0x0
/* 01A0 */ nop
/* 01A4 */ addiu  $sp, $sp, -0x20
/* 01A8 */ sw     $ra, 0x1C($sp)
/* 01AC */ sw     $gp, 0x18($sp)
/* 01B0 */ sw     $a0, 0x20($sp)
/* 01B4 */ lw     $t9, GOT_texFreeTexture($gp)
/* 01B8 */ lw     $a0, GOT_bss($gp)
/* 01BC */ jalr   $t9
/* 01C0 */ lw     $a0, %lo(bss_4)($a0)
/* 01C4 */ lw     $gp, 0x18($sp)
/* 01C8 */ or     $a0, $zero, $zero
/* 01CC */ lw     $t9, GOT_fontUnload($gp)
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x18($sp)
/* 01DC */ lw     $t9, GOT_mmFree($gp)
/* 01E0 */ lw     $a0, GOT_bss($gp)
/* 01E4 */ jalr   $t9
/* 01E8 */ lw     $a0, %lo(bss_0)($a0)
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ lw     $ra, 0x1C($sp)
/* 01F4 */ addiu  $sp, $sp, 0x20
/* 01F8 */ jr     $ra
/* 01FC */ nop

# Per frame: use a Duster, go on from the save point, save or end.
# export 0
glabel menuGameoverUpdate
/* 0200 */ lui    $gp, 0x0
/* 0204 */ ori    $gp, $gp, 0x0
/* 0208 */ nop
/* 020C */ addiu  $sp, $sp, -0x30
/* 0210 */ sw     $ra, 0x1C($sp)
/* 0214 */ sw     $gp, 0x18($sp)
/* 0218 */ lw     $t9, GOT_objGetPlayer($gp)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x18($sp)
/* 0228 */ sw     $v0, 0x20($sp)
/* 022C */ lw     $a3, GOT_bss($gp)
/* 0230 */ lw     $a0, GOT_D_8008C950($gp)
/* 0234 */ addiu  $a3, $a3, %lo(bss_16)
/* 0238 */ lb     $v1, 0x0($a3)
/* 023C */ lbu    $a0, 0x0($a0)
/* 0240 */ sll    $a1, $v1, 24
/* 0244 */ sra    $t6, $a1, 24
/* 0248 */ slti   $at, $a0, 0x4
/* 024C */ bnez   $at, .L258
/* 0250 */ or     $a1, $t6, $zero
/* 0254 */ addiu  $a0, $zero, 0x3
.L258:
/* 0258 */ blez   $v1, .L264
/* 025C */ subu   $t7, $v1, $a0
/* 0260 */ sb     $t7, 0x0($a3)
.L264:
/* 0264 */ lw     $v0, GOT_bss($gp)
/* 0268 */ addiu  $a2, $zero, 0x1
/* 026C */ addiu  $at, $zero, 0x3
/* 0270 */ lbu    $v0, %lo(bss_15)($v0)
/* 0274 */ bne    $a2, $v0, .L2C0
/* 0278 */ nop
/* 027C */ lw     $t8, GOT_gDLL_screenfade($gp)
/* 0280 */ lw     $t8, 0x0($t8)
/* 0284 */ lw     $t9, 0x0($t8)
/* 0288 */ lw     $t9, 0x14($t9)  # gDLL_screenfade[4]
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ beqz   $v0, .L2B8
/* 0298 */ lw     $gp, 0x18($sp)
/* 029C */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 02A0 */ lw     $t0, 0x0($t0)
/* 02A4 */ lw     $t1, 0x0($t0)
/* 02A8 */ lw     $t9, 0x20($t1)  # gDLL_gameplay[7]
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lw     $gp, 0x18($sp)
.L2B8:
/* 02B8 */ b      .L858
/* 02BC */ or     $v0, $zero, $zero
.L2C0:
/* 02C0 */ bnel   $v0, $at, .L2D4
/* 02C4 */ addiu  $at, $zero, 0x2
/* 02C8 */ b      .L858
/* 02CC */ or     $v0, $zero, $zero
/* 02D0 */ addiu  $at, $zero, 0x2
.L2D4:
/* 02D4 */ bne    $v0, $at, .L354
/* 02D8 */ nop
/* 02DC */ lw     $v1, GOT_bss($gp)
/* 02E0 */ slti   $at, $a1, 0xD
/* 02E4 */ bnez   $at, .L314
/* 02E8 */ lb     $v1, %lo(bss_16)($v1)
/* 02EC */ slti   $at, $v1, 0xD
/* 02F0 */ beqz   $at, .L314
/* 02F4 */ nop
/* 02F8 */ lw     $t9, GOT_mainReturnToTitle($gp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x18($sp)
/* 0308 */ lw     $v1, GOT_bss($gp)
/* 030C */ b      .L338
/* 0310 */ lb     $v1, %lo(bss_16)($v1)
.L314:
/* 0314 */ bgtzl  $v1, .L33C
/* 0318 */ slti   $at, $v1, 0xD
/* 031C */ lw     $t9, GOT_menuRequest($gp)
/* 0320 */ addiu  $a0, $zero, 0x2
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ lw     $v1, GOT_bss($gp)
/* 0334 */ lb     $v1, %lo(bss_16)($v1)
.L338:
/* 0338 */ slti   $at, $v1, 0xD
.L33C:
/* 033C */ beqz   $at, .L34C
/* 0340 */ nop
/* 0344 */ b      .L858
/* 0348 */ addiu  $v0, $zero, 0x1
.L34C:
/* 034C */ b      .L858
/* 0350 */ or     $v0, $zero, $zero
.L354:
/* 0354 */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 0358 */ lw     $t2, 0x0($t2)
/* 035C */ lw     $t3, 0x0($t2)
/* 0360 */ lw     $t9, 0xC($t3)  # gDLL_picmenu[2]
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ addiu  $at, $zero, -0x1
/* 0370 */ beq    $v0, $at, .L6D0
/* 0374 */ lw     $gp, 0x18($sp)
/* 0378 */ lw     $t4, GOT_gDLL_picmenu($gp)
/* 037C */ sw     $v0, 0x2C($sp)
/* 0380 */ lw     $t4, 0x0($t4)
/* 0384 */ lw     $t5, 0x0($t4)
/* 0388 */ lw     $t9, 0x14($t5)  # gDLL_picmenu[4]
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x18($sp)
/* 0398 */ lw     $a0, 0x2C($sp)
/* 039C */ addiu  $a2, $zero, 0x1
/* 03A0 */ lw     $v1, GOT_bss($gp)
/* 03A4 */ or     $a1, $v0, $zero
/* 03A8 */ lbu    $v1, %lo(bss_14)($v1)
/* 03AC */ beqz   $v1, .L588
/* 03B0 */ nop
/* 03B4 */ beq    $v1, $a2, .L3CC
/* 03B8 */ addiu  $at, $zero, 0x2
/* 03BC */ beq    $v1, $at, .L470
/* 03C0 */ nop
/* 03C4 */ b      .L6D0
/* 03C8 */ nop
.L3CC:
/* 03CC */ bne    $a0, $a2, .L6D0
/* 03D0 */ nop
/* 03D4 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 03D8 */ or     $a0, $a1, $zero
/* 03DC */ lw     $t6, 0x0($t6)
/* 03E0 */ lw     $t7, 0x0($t6)
/* 03E4 */ lw     $t9, 0x1C($t7)  # gDLL_picmenu[6]
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ addiu  $a2, $zero, 0x1
/* 03F4 */ bne    $v0, $a2, .L430
/* 03F8 */ lw     $gp, 0x18($sp)
/* 03FC */ lw     $t8, GOT_gDLL_screenfade($gp)
/* 0400 */ addiu  $a0, $zero, 0x1E
/* 0404 */ addiu  $a1, $zero, 0x1
/* 0408 */ lw     $t8, 0x0($t8)
/* 040C */ lw     $t0, 0x0($t8)
/* 0410 */ lw     $t9, 0x8($t0)  # gDLL_screenfade[1]
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ lw     $gp, 0x18($sp)
/* 0420 */ addiu  $t1, $zero, 0x1
/* 0424 */ lw     $at, GOT_bss($gp)
/* 0428 */ b      .L6D0
/* 042C */ sb     $t1, %lo(bss_15)($at)
.L430:
/* 0430 */ lw     $t2, GOT_gDLL_screenfade($gp)
/* 0434 */ addiu  $a0, $zero, 0x1E
/* 0438 */ addiu  $a1, $zero, 0x1
/* 043C */ lw     $t2, 0x0($t2)
/* 0440 */ lw     $t3, 0x0($t2)
/* 0444 */ lw     $t9, 0x8($t3)  # gDLL_screenfade[1]
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lw     $gp, 0x18($sp)
/* 0454 */ addiu  $t4, $zero, 0x2
/* 0458 */ addiu  $t5, $zero, 0x2D
/* 045C */ lw     $at, GOT_bss($gp)
/* 0460 */ sb     $t4, %lo(bss_15)($at)
/* 0464 */ lw     $at, GOT_bss($gp)
/* 0468 */ b      .L6D0
/* 046C */ sb     $t5, %lo(bss_16)($at)
.L470:
/* 0470 */ bne    $a0, $a2, .L6D0
/* 0474 */ nop
/* 0478 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 047C */ or     $a0, $a1, $zero
/* 0480 */ lw     $t6, 0x0($t6)
/* 0484 */ lw     $t7, 0x0($t6)
/* 0488 */ lw     $t9, 0x1C($t7)  # gDLL_picmenu[6]
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ addiu  $a2, $zero, 0x1
/* 0498 */ bne    $v0, $a2, .L554
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ mtc1   $zero, $f4
/* 04A4 */ lw     $at, GOT_bss($gp)
/* 04A8 */ lw     $t0, GOT_data($gp)
/* 04AC */ addiu  $t8, $zero, 0x3
/* 04B0 */ swc1   $f4, %lo(bss_10)($at)
/* 04B4 */ lw     $at, GOT_bss($gp)
/* 04B8 */ lhu    $t0, %lo(data_14+2)($t0)
/* 04BC */ lw     $t2, GOT_data($gp)
/* 04C0 */ sb     $t8, %lo(bss_14)($at)
/* 04C4 */ lw     $at, GOT_data($gp)
/* 04C8 */ ori    $t1, $t0, 0x1000
/* 04CC */ lw     $t4, GOT_data($gp)
/* 04D0 */ sh     $t1, %lo(data_14+2)($at)
/* 04D4 */ lhu    $t2, %lo(data_50+2)($t2)
/* 04D8 */ lw     $at, GOT_data($gp)
/* 04DC */ lw     $t6, GOT_data($gp)
/* 04E0 */ ori    $t3, $t2, 0x1000
/* 04E4 */ sh     $t3, %lo(data_50+2)($at)
/* 04E8 */ lhu    $t4, %lo(data_8C+2)($t4)
/* 04EC */ lw     $at, GOT_data($gp)
/* 04F0 */ lw     $t9, GOT_gDLL_picmenu($gp)
/* 04F4 */ ori    $t5, $t4, 0x1000
/* 04F8 */ sh     $t5, %lo(data_8C+2)($at)
/* 04FC */ lhu    $t6, %lo(data_C8+2)($t6)
/* 0500 */ lw     $at, GOT_data($gp)
/* 0504 */ lw     $t9, 0x0($t9)
/* 0508 */ ori    $t7, $t6, 0x1000
/* 050C */ sh     $t7, %lo(data_C8+2)($at)
/* 0510 */ lw     $t8, 0x0($t9)
/* 0514 */ addiu  $a0, $zero, 0x3
/* 0518 */ addiu  $a1, $zero, 0x1
/* 051C */ lw     $t9, 0x20($t8)  # gDLL_picmenu[7]
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lw     $gp, 0x18($sp)
/* 052C */ lw     $t0, GOT_gDLL_picmenu($gp)
/* 0530 */ lw     $a0, GOT_data($gp)
/* 0534 */ lw     $t0, 0x0($t0)
/* 0538 */ addiu  $a0, $a0, %lo(data_0)
/* 053C */ lw     $t1, 0x0($t0)
/* 0540 */ lw     $t9, 0x2C($t1)  # gDLL_picmenu[10]
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ b      .L6D0
/* 0550 */ lw     $gp, 0x18($sp)
.L554:
/* 0554 */ lw     $t3, GOT_gDLL_picmenu($gp)
/* 0558 */ lw     $at, GOT_bss($gp)
/* 055C */ addiu  $t2, $zero, 0x1
/* 0560 */ lw     $t3, 0x0($t3)
/* 0564 */ sb     $t2, %lo(bss_14)($at)
/* 0568 */ addiu  $a0, $zero, 0x3
/* 056C */ lw     $t4, 0x0($t3)
/* 0570 */ addiu  $a1, $zero, 0x1
/* 0574 */ lw     $t9, 0x20($t4)  # gDLL_picmenu[7]
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ b      .L6D0
/* 0584 */ lw     $gp, 0x18($sp)
.L588:
/* 0588 */ bne    $a0, $a2, .L6D0
/* 058C */ nop
/* 0590 */ lw     $t5, GOT_gDLL_picmenu($gp)
/* 0594 */ or     $a0, $a1, $zero
/* 0598 */ lw     $t5, 0x0($t5)
/* 059C */ lw     $t6, 0x0($t5)
/* 05A0 */ lw     $t9, 0x1C($t6)  # gDLL_picmenu[6]
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ addiu  $a2, $zero, 0x1
/* 05B0 */ bne    $v0, $a2, .L668
/* 05B4 */ lw     $gp, 0x18($sp)
/* 05B8 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 05BC */ lw     $t7, 0x0($t7)
/* 05C0 */ lw     $t8, 0x0($t7)
/* 05C4 */ lw     $t9, 0x8C($t8)  # gDLL_gameplay[34]
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ lb     $t0, 0xB($v0)
/* 05D4 */ lw     $a0, 0x20($sp)
/* 05D8 */ lw     $gp, 0x18($sp)
/* 05DC */ addiu  $t1, $t0, -0x1
/* 05E0 */ sb     $t1, 0xB($v0)
/* 05E4 */ lw     $t2, 0x68($a0)
/* 05E8 */ lw     $t3, 0x0($t2)
/* 05EC */ lw     $t9, 0x70($t3)
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $a0, 0x20($sp)
/* 05FC */ lw     $gp, 0x18($sp)
/* 0600 */ or     $a1, $v0, $zero
/* 0604 */ lw     $t4, 0x68($a0)
/* 0608 */ lw     $t5, 0x0($t4)
/* 060C */ lw     $t9, 0x5C($t5)
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $a0, 0x20($sp)
/* 061C */ lw     $gp, 0x18($sp)
/* 0620 */ lw     $t6, 0x68($a0)
/* 0624 */ lw     $t7, 0x0($t6)
/* 0628 */ lw     $t9, 0x48($t7)
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $a0, 0x20($sp)
/* 0638 */ lw     $gp, 0x18($sp)
/* 063C */ or     $a1, $v0, $zero
/* 0640 */ lw     $t0, 0x68($a0)
/* 0644 */ lw     $t1, 0x0($t0)
/* 0648 */ lw     $t9, 0x34($t1)
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x18($sp)
/* 0658 */ addiu  $t2, $zero, 0x3
/* 065C */ lw     $at, GOT_bss($gp)
/* 0660 */ b      .L6D0
/* 0664 */ sb     $t2, %lo(bss_15)($at)
.L668:
/* 0668 */ lw     $at, GOT_bss($gp)
/* 066C */ lw     $t4, GOT_data($gp)
/* 0670 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 0674 */ addiu  $t3, $zero, 0x2
/* 0678 */ lhu    $t4, %lo(data_14+2)($t4)
/* 067C */ sb     $t3, %lo(bss_14)($at)
/* 0680 */ lw     $at, GOT_data($gp)
/* 0684 */ lw     $t6, 0x0($t6)
/* 0688 */ andi   $t5, $t4, 0xEFFF
/* 068C */ sh     $t5, %lo(data_14+2)($at)
/* 0690 */ lw     $t7, 0x0($t6)
/* 0694 */ addiu  $a0, $zero, 0x3
/* 0698 */ addiu  $a1, $zero, 0x1
/* 069C */ lw     $t9, 0x20($t7)  # gDLL_picmenu[7]
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $gp, 0x18($sp)
/* 06AC */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 06B0 */ lw     $a0, GOT_data($gp)
/* 06B4 */ lw     $t8, 0x0($t8)
/* 06B8 */ addiu  $a0, $a0, %lo(data_0)
/* 06BC */ lw     $t0, 0x0($t8)
/* 06C0 */ lw     $t9, 0x2C($t0)  # gDLL_picmenu[10]
/* 06C4 */ jalr   $t9
/* 06C8 */ nop
/* 06CC */ lw     $gp, 0x18($sp)
.L6D0:
/* 06D0 */ lw     $t1, GOT_bss($gp)
/* 06D4 */ addiu  $at, $zero, 0x3
/* 06D8 */ addiu  $v0, $zero, -0x1001
/* 06DC */ lbu    $t1, %lo(bss_14)($t1)
/* 06E0 */ bnel   $t1, $at, .L7E4
/* 06E4 */ lui    $at, 0x4270
/* 06E8 */ lw     $v1, GOT_bss($gp)
/* 06EC */ mtc1   $zero, $f6
/* 06F0 */ addiu  $v1, $v1, %lo(bss_10)
/* 06F4 */ lwc1   $f0, 0x0($v1)
/* 06F8 */ c.eq.s $f6, $f0
/* 06FC */ nop
/* 0700 */ bc1f   .L734
/* 0704 */ nop
/* 0708 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 070C */ lw     $t2, 0x0($t2)
/* 0710 */ lw     $t3, 0x0($t2)
/* 0714 */ lw     $t9, 0x14($t3)  # gDLL_gameplay[4]
/* 0718 */ jalr   $t9
/* 071C */ nop
/* 0720 */ lw     $gp, 0x18($sp)
/* 0724 */ addiu  $v0, $zero, -0x1001
/* 0728 */ lw     $at, GOT_bss($gp)
/* 072C */ lwc1   $f0, %lo(bss_10)($at)
/* 0730 */ addiu  $v1, $at, %lo(bss_10)
.L734:
/* 0734 */ lw     $at, GOT_D_8008C958($gp)
/* 0738 */ addiu  $t4, $zero, 0x1
/* 073C */ lwc1   $f8, 0x0($at)
/* 0740 */ lui    $at, 0x42F0
/* 0744 */ mtc1   $at, $f18
/* 0748 */ add.s  $f10, $f0, $f8
/* 074C */ swc1   $f10, 0x0($v1)
/* 0750 */ lwc1   $f16, 0x0($v1)
/* 0754 */ c.le.s $f18, $f16
/* 0758 */ nop
/* 075C */ bc1fl  .L7E4
/* 0760 */ lui    $at, 0x4270
/* 0764 */ lw     $at, GOT_bss($gp)
/* 0768 */ lw     $t5, GOT_data($gp)
/* 076C */ lw     $t7, GOT_data($gp)
/* 0770 */ sb     $t4, %lo(bss_14)($at)
/* 0774 */ lhu    $t5, %lo(data_14+2)($t5)
/* 0778 */ lw     $at, GOT_data($gp)
/* 077C */ lw     $t0, GOT_data($gp)
/* 0780 */ and    $t6, $t5, $v0
/* 0784 */ sh     $t6, %lo(data_14+2)($at)
/* 0788 */ lhu    $t7, %lo(data_50+2)($t7)
/* 078C */ lw     $at, GOT_data($gp)
/* 0790 */ lw     $t2, GOT_data($gp)
/* 0794 */ and    $t8, $t7, $v0
/* 0798 */ sh     $t8, %lo(data_50+2)($at)
/* 079C */ lhu    $t0, %lo(data_8C+2)($t0)
/* 07A0 */ lw     $at, GOT_data($gp)
/* 07A4 */ lw     $t9, GOT_gDLL_picmenu($gp)
/* 07A8 */ and    $t1, $t0, $v0
/* 07AC */ sh     $t1, %lo(data_8C+2)($at)
/* 07B0 */ lhu    $t2, %lo(data_C8+2)($t2)
/* 07B4 */ lw     $at, GOT_data($gp)
/* 07B8 */ lw     $t9, 0x0($t9)
/* 07BC */ and    $t3, $t2, $v0
/* 07C0 */ sh     $t3, %lo(data_C8+2)($at)
/* 07C4 */ lw     $t4, 0x0($t9)
/* 07C8 */ lw     $a0, GOT_data($gp)
/* 07CC */ lw     $t9, 0x2C($t4)  # gDLL_picmenu[10]
/* 07D0 */ addiu  $a0, $a0, %lo(data_0)
/* 07D4 */ jalr   $t9
/* 07D8 */ nop
/* 07DC */ lw     $gp, 0x18($sp)
/* 07E0 */ lui    $at, 0x4270
.L7E4:
/* 07E4 */ mtc1   $at, $f0
/* 07E8 */ lw     $v0, GOT_bss($gp)
/* 07EC */ lw     $at, GOT_D_8008C958($gp)
/* 07F0 */ addiu  $v0, $v0, %lo(bss_C)
/* 07F4 */ lwc1   $f4, 0x0($v0)
/* 07F8 */ lwc1   $f6, 0x0($at)
/* 07FC */ add.s  $f8, $f4, $f6
/* 0800 */ swc1   $f8, 0x0($v0)
/* 0804 */ lwc1   $f10, 0x0($v0)
/* 0808 */ c.le.s $f0, $f10
/* 080C */ nop
/* 0810 */ bc1fl  .L858
/* 0814 */ or     $v0, $zero, $zero
/* 0818 */ lw     $v1, GOT_bss($gp)
/* 081C */ lw     $t6, GOT_D_8008C950($gp)
/* 0820 */ addiu  $t1, $zero, 0x8C
/* 0824 */ addiu  $v1, $v1, %lo(bss_8)
/* 0828 */ lbu    $t6, 0x0($t6)
/* 082C */ lh     $t5, 0x0($v1)
/* 0830 */ sll    $t7, $t6, 2
/* 0834 */ addu   $t8, $t5, $t7
/* 0838 */ sh     $t8, 0x0($v1)
/* 083C */ lh     $t0, 0x0($v1)
/* 0840 */ slti   $at, $t0, 0x8D
/* 0844 */ bnel   $at, $zero, .L854
/* 0848 */ swc1   $f0, 0x0($v0)
/* 084C */ sh     $t1, 0x0($v1)
/* 0850 */ swc1   $f0, 0x0($v0)
.L854:
/* 0854 */ or     $v0, $zero, $zero
.L858:
/* 0858 */ lw     $ra, 0x1C($sp)
/* 085C */ addiu  $sp, $sp, 0x30
/* 0860 */ jr     $ra
/* 0864 */ nop

# does nothing
# export 1
glabel menuGameoverEmptyExport1
/* 0868 */ jr     $ra
/* 086C */ nop

# Darkens the view and draws the open page.
# export 2
glabel menuGameoverDraw
/* 0870 */ lui    $gp, 0x0
/* 0874 */ ori    $gp, $gp, 0x0
/* 0878 */ nop
/* 087C */ addiu  $sp, $sp, -0x68
/* 0880 */ sw     $ra, 0x2C($sp)
/* 0884 */ sw     $gp, 0x28($sp)
/* 0888 */ sw     $a0, 0x68($sp)
/* 088C */ sw     $a1, 0x6C($sp)
/* 0890 */ sw     $a2, 0x70($sp)
/* 0894 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0898 */ lw     $t6, 0x0($t6)
/* 089C */ lw     $t7, 0x0($t6)
/* 08A0 */ lw     $t9, 0x8C($t7)  # gDLL_gameplay[34]
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lw     $gp, 0x28($sp)
/* 08B0 */ addiu  $at, $zero, 0x2
/* 08B4 */ sw     $v0, 0x50($sp)
/* 08B8 */ lw     $t8, GOT_bss($gp)
/* 08BC */ lbu    $t8, %lo(bss_15)($t8)
/* 08C0 */ bne    $t8, $at, .L8DC
/* 08C4 */ nop
/* 08C8 */ lw     $t0, GOT_bss($gp)
/* 08CC */ lb     $t0, %lo(bss_16)($t0)
/* 08D0 */ slti   $at, $t0, 0xB
/* 08D4 */ bnel   $at, $zero, .L1268
/* 08D8 */ lw     $ra, 0x2C($sp)
.L8DC:
/* 08DC */ lw     $t1, GOT_bss($gp)
/* 08E0 */ lui    $at, 0x430C
/* 08E4 */ mtc1   $at, $f8
/* 08E8 */ lh     $t1, %lo(bss_8)($t1)
/* 08EC */ lui    $at, 0x437F
/* 08F0 */ mtc1   $at, $f16
/* 08F4 */ mtc1   $t1, $f4
/* 08F8 */ lw     $t9, GOT_camGetViewArea($gp)
/* 08FC */ addiu  $a0, $sp, 0x64
/* 0900 */ cvt.s.w $f6, $f4
/* 0904 */ addiu  $a1, $sp, 0x60
/* 0908 */ addiu  $a2, $sp, 0x5C
/* 090C */ addiu  $a3, $sp, 0x58
/* 0910 */ div.s  $f10, $f6, $f8
/* 0914 */ mul.s  $f18, $f10, $f16
/* 0918 */ jalr   $t9
/* 091C */ swc1   $f18, 0x54($sp)
/* 0920 */ lw     $gp, 0x28($sp)
/* 0924 */ lw     $a0, 0x68($sp)
/* 0928 */ lw     $v0, 0x0($a0)
/* 092C */ lui    $t2, 0xFCFF
/* 0930 */ lui    $t3, 0xFFFD
/* 0934 */ ori    $t3, $t3, 0xF6FB
/* 0938 */ ori    $t2, $t2, 0xFFFF
/* 093C */ sw     $t2, 0x0($v0)
/* 0940 */ sw     $t3, 0x4($v0)
/* 0944 */ lw     $t9, GOT_dlSetCombine($gp)
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x28($sp)
/* 0954 */ lw     $a0, 0x68($sp)
/* 0958 */ lw     $v0, 0x0($a0)
/* 095C */ lui    $t4, 0xEF00
/* 0960 */ lui    $t5, 0x50
/* 0964 */ ori    $t5, $t5, 0x4340
/* 0968 */ ori    $t4, $t4, 0x2C00
/* 096C */ sw     $t4, 0x0($v0)
/* 0970 */ sw     $t5, 0x4($v0)
/* 0974 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 0978 */ jalr   $t9
/* 097C */ nop
/* 0980 */ lw     $gp, 0x28($sp)
/* 0984 */ lw     $a0, 0x68($sp)
/* 0988 */ or     $a1, $zero, $zero
/* 098C */ lw     $t6, GOT_bss($gp)
/* 0990 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0994 */ or     $a2, $zero, $zero
/* 0998 */ lh     $t6, %lo(bss_8)($t6)
/* 099C */ or     $a3, $zero, $zero
/* 09A0 */ jalr   $t9
/* 09A4 */ sw     $t6, 0x10($sp)
/* 09A8 */ lw     $gp, 0x28($sp)
/* 09AC */ lw     $a0, 0x68($sp)
/* 09B0 */ lw     $v0, 0x0($a0)
/* 09B4 */ lui    $at, 0xF600
/* 09B8 */ addiu  $t7, $v0, 0x8
/* 09BC */ sw     $t7, 0x0($a0)
/* 09C0 */ lw     $t9, 0x5C($sp)
/* 09C4 */ lw     $t2, 0x58($sp)
/* 09C8 */ andi   $t8, $t9, 0x3FF
/* 09CC */ sll    $t0, $t8, 14
/* 09D0 */ andi   $t3, $t2, 0x3FF
/* 09D4 */ sll    $t4, $t3, 2
/* 09D8 */ or     $t1, $t0, $at
/* 09DC */ or     $t5, $t1, $t4
/* 09E0 */ sw     $t5, 0x0($v0)
/* 09E4 */ lw     $t8, 0x60($sp)
/* 09E8 */ lw     $t6, 0x64($sp)
/* 09EC */ andi   $t0, $t8, 0x3FF
/* 09F0 */ andi   $t7, $t6, 0x3FF
/* 09F4 */ sll    $t9, $t7, 14
/* 09F8 */ sll    $t2, $t0, 2
/* 09FC */ or     $t3, $t9, $t2
/* 0A00 */ sw     $t3, 0x4($v0)
/* 0A04 */ lw     $t4, GOT_D_80092A90($gp)
/* 0A08 */ addiu  $t1, $zero, 0x1
/* 0A0C */ lw     $t4, 0x0($t4)
/* 0A10 */ sb     $t1, 0x28($t4)
/* 0A14 */ lw     $t9, GOT_viGetSize($gp)
/* 0A18 */ jalr   $t9
/* 0A1C */ nop
/* 0A20 */ lw     $gp, 0x28($sp)
/* 0A24 */ sw     $v0, 0x3C($sp)
/* 0A28 */ lw     $t9, GOT_viGetSize($gp)
/* 0A2C */ jalr   $t9
/* 0A30 */ nop
/* 0A34 */ lw     $gp, 0x28($sp)
/* 0A38 */ lw     $a3, 0x3C($sp)
/* 0A3C */ srl    $t6, $v0, 16
/* 0A40 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0A44 */ andi   $t5, $a3, 0xFFFF
/* 0A48 */ or     $a3, $t5, $zero
/* 0A4C */ sw     $t6, 0x10($sp)
/* 0A50 */ addiu  $a0, $zero, 0x1
/* 0A54 */ or     $a1, $zero, $zero
/* 0A58 */ jalr   $t9
/* 0A5C */ or     $a2, $zero, $zero
/* 0A60 */ lw     $gp, 0x28($sp)
/* 0A64 */ addiu  $a0, $zero, 0x1
/* 0A68 */ lw     $t9, GOT_fontClearWindow($gp)
/* 0A6C */ jalr   $t9
/* 0A70 */ nop
/* 0A74 */ lw     $gp, 0x28($sp)
/* 0A78 */ addiu  $a0, $zero, 0x1
/* 0A7C */ or     $a1, $zero, $zero
/* 0A80 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0A84 */ jalr   $t9
/* 0A88 */ nop
/* 0A8C */ lwc1   $f4, 0x54($sp)
/* 0A90 */ lw     $gp, 0x28($sp)
/* 0A94 */ addiu  $t7, $zero, 0xFF
/* 0A98 */ trunc.w.s $f6, $f4
/* 0A9C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0AA0 */ sw     $t7, 0x10($sp)
/* 0AA4 */ addiu  $a0, $zero, 0x1
/* 0AA8 */ mfc1   $v0, $f6
/* 0AAC */ addiu  $a1, $zero, 0xB7
/* 0AB0 */ addiu  $a2, $zero, 0x8B
/* 0AB4 */ addiu  $a3, $zero, 0x61
/* 0AB8 */ sw     $v0, 0x14($sp)
/* 0ABC */ jalr   $t9
/* 0AC0 */ sw     $v0, 0x38($sp)
/* 0AC4 */ lw     $gp, 0x28($sp)
/* 0AC8 */ lw     $v0, GOT_bss($gp)
/* 0ACC */ lbu    $v0, %lo(bss_14)($v0)
/* 0AD0 */ beqz   $v0, .L102C
/* 0AD4 */ addiu  $at, $zero, 0x1
/* 0AD8 */ beq    $v0, $at, .LB7C
/* 0ADC */ addiu  $at, $zero, 0x2
/* 0AE0 */ beq    $v0, $at, .LD2C
/* 0AE4 */ addiu  $at, $zero, 0x3
/* 0AE8 */ beq    $v0, $at, .LEE8
/* 0AEC */ lwc1   $f8, 0x54($sp)
/* 0AF0 */ cfc1   $t0, $31
/* 0AF4 */ addiu  $t9, $zero, 0x1
/* 0AF8 */ ctc1   $t9, $31
/* 0AFC */ lui    $at, 0x4F00
/* 0B00 */ cvt.w.s $f10, $f8
/* 0B04 */ cfc1   $t9, $31
/* 0B08 */ nop
/* 0B0C */ andi   $t9, $t9, 0x78
/* 0B10 */ beql   $t9, $zero, .LB60
/* 0B14 */ mfc1   $t9, $f10
/* 0B18 */ mtc1   $at, $f10
/* 0B1C */ addiu  $t9, $zero, 0x1
/* 0B20 */ sub.s  $f10, $f8, $f10
/* 0B24 */ ctc1   $t9, $31
/* 0B28 */ nop
/* 0B2C */ cvt.w.s $f10, $f10
/* 0B30 */ cfc1   $t9, $31
/* 0B34 */ nop
/* 0B38 */ andi   $t9, $t9, 0x78
/* 0B3C */ bnez   $t9, .LB54
/* 0B40 */ nop
/* 0B44 */ mfc1   $t9, $f10
/* 0B48 */ lui    $at, 0x8000
/* 0B4C */ b      .LB6C
/* 0B50 */ or     $t9, $t9, $at
.LB54:
/* 0B54 */ b      .LB6C
/* 0B58 */ addiu  $t9, $zero, -0x1
/* 0B5C */ mfc1   $t9, $f10
.LB60:
/* 0B60 */ nop
/* 0B64 */ bltz   $t9, .LB54
/* 0B68 */ nop
.LB6C:
/* 0B6C */ ctc1   $t0, $31
/* 0B70 */ andi   $t2, $t9, 0xFF
/* 0B74 */ b      .L1204
/* 0B78 */ sw     $t2, 0x34($sp)
.LB7C:
/* 0B7C */ lw     $t3, GOT_bss($gp)
/* 0B80 */ lw     $t9, GOT_fontAddText($gp)
/* 0B84 */ addiu  $t4, $zero, 0x1
/* 0B88 */ lw     $t3, %lo(bss_0)($t3)
/* 0B8C */ addiu  $t5, $zero, 0x4
/* 0B90 */ addiu  $a0, $zero, 0x1
/* 0B94 */ lw     $t1, 0x8($t3)
/* 0B98 */ addiu  $a1, $zero, 0xA0
/* 0B9C */ addiu  $a2, $zero, 0x61
/* 0BA0 */ lw     $a3, 0x0($t1)
/* 0BA4 */ sw     $t5, 0x14($sp)
/* 0BA8 */ jalr   $t9
/* 0BAC */ sw     $t4, 0x10($sp)
/* 0BB0 */ lw     $gp, 0x28($sp)
/* 0BB4 */ addiu  $t8, $zero, 0x1
/* 0BB8 */ addiu  $t0, $zero, 0x4
/* 0BBC */ lw     $t6, GOT_bss($gp)
/* 0BC0 */ lw     $t9, GOT_fontAddText($gp)
/* 0BC4 */ addiu  $a0, $zero, 0x1
/* 0BC8 */ lw     $t6, %lo(bss_0)($t6)
/* 0BCC */ addiu  $a1, $zero, 0xA0
/* 0BD0 */ addiu  $a2, $zero, 0x7B
/* 0BD4 */ lw     $t7, 0x8($t6)
/* 0BD8 */ lw     $a3, 0x4($t7)
/* 0BDC */ sw     $t0, 0x14($sp)
/* 0BE0 */ jalr   $t9
/* 0BE4 */ sw     $t8, 0x10($sp)
/* 0BE8 */ cfc1   $t2, $31
/* 0BEC */ addiu  $t3, $zero, 0x1
/* 0BF0 */ ctc1   $t3, $31
/* 0BF4 */ lwc1   $f16, 0x54($sp)
/* 0BF8 */ addiu  $t9, $zero, 0xFF
/* 0BFC */ lw     $gp, 0x28($sp)
/* 0C00 */ cvt.w.s $f18, $f16
/* 0C04 */ sw     $t9, 0x10($sp)
/* 0C08 */ addiu  $a0, $zero, 0x1
/* 0C0C */ or     $a1, $zero, $zero
/* 0C10 */ cfc1   $t3, $31
/* 0C14 */ or     $a2, $zero, $zero
/* 0C18 */ or     $a3, $zero, $zero
/* 0C1C */ andi   $t3, $t3, 0x78
/* 0C20 */ beqz   $t3, .LC6C
/* 0C24 */ lui    $at, 0x4F00
/* 0C28 */ mtc1   $at, $f18
/* 0C2C */ addiu  $t3, $zero, 0x1
/* 0C30 */ sub.s  $f18, $f16, $f18
/* 0C34 */ ctc1   $t3, $31
/* 0C38 */ nop
/* 0C3C */ cvt.w.s $f18, $f18
/* 0C40 */ cfc1   $t3, $31
/* 0C44 */ nop
/* 0C48 */ andi   $t3, $t3, 0x78
/* 0C4C */ bnez   $t3, .LC64
/* 0C50 */ nop
/* 0C54 */ mfc1   $t3, $f18
/* 0C58 */ lui    $at, 0x8000
/* 0C5C */ b      .LC7C
/* 0C60 */ or     $t3, $t3, $at
.LC64:
/* 0C64 */ b      .LC7C
/* 0C68 */ addiu  $t3, $zero, -0x1
.LC6C:
/* 0C6C */ mfc1   $t3, $f18
/* 0C70 */ nop
/* 0C74 */ bltz   $t3, .LC64
/* 0C78 */ nop
.LC7C:
/* 0C7C */ andi   $t1, $t3, 0xFF
/* 0C80 */ sll    $t4, $t1, 2
/* 0C84 */ addu   $t4, $t4, $t1
/* 0C88 */ sll    $t4, $t4, 2
/* 0C8C */ subu   $t4, $t4, $t1
/* 0C90 */ sll    $t4, $t4, 2
/* 0C94 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0C98 */ subu   $t4, $t4, $t1
/* 0C9C */ sll    $t4, $t4, 1
/* 0CA0 */ sra    $t5, $t4, 8
/* 0CA4 */ ctc1   $t2, $31
/* 0CA8 */ sw     $t5, 0x14($sp)
/* 0CAC */ jalr   $t9
/* 0CB0 */ sw     $t1, 0x34($sp)
/* 0CB4 */ lw     $gp, 0x28($sp)
/* 0CB8 */ addiu  $t8, $zero, 0x1
/* 0CBC */ addiu  $t0, $zero, 0x4
/* 0CC0 */ lw     $t6, GOT_bss($gp)
/* 0CC4 */ lw     $t9, GOT_fontAddText($gp)
/* 0CC8 */ addiu  $a0, $zero, 0x1
/* 0CCC */ lw     $t6, %lo(bss_0)($t6)
/* 0CD0 */ addiu  $a1, $zero, 0x9F
/* 0CD4 */ addiu  $a2, $zero, 0x60
/* 0CD8 */ lw     $t7, 0x8($t6)
/* 0CDC */ lw     $a3, 0x0($t7)
/* 0CE0 */ sw     $t0, 0x14($sp)
/* 0CE4 */ jalr   $t9
/* 0CE8 */ sw     $t8, 0x10($sp)
/* 0CEC */ lw     $gp, 0x28($sp)
/* 0CF0 */ addiu  $t3, $zero, 0x1
/* 0CF4 */ addiu  $t1, $zero, 0x4
/* 0CF8 */ lw     $t9, GOT_bss($gp)
/* 0CFC */ addiu  $a0, $zero, 0x1
/* 0D00 */ addiu  $a1, $zero, 0x9F
/* 0D04 */ lw     $t9, %lo(bss_0)($t9)
/* 0D08 */ addiu  $a2, $zero, 0x7A
/* 0D0C */ lw     $t2, 0x8($t9)
/* 0D10 */ lw     $t9, GOT_fontAddText($gp)
/* 0D14 */ lw     $a3, 0x4($t2)
/* 0D18 */ sw     $t1, 0x14($sp)
/* 0D1C */ jalr   $t9
/* 0D20 */ sw     $t3, 0x10($sp)
/* 0D24 */ b      .L1204
/* 0D28 */ lw     $gp, 0x28($sp)
.LD2C:
/* 0D2C */ lw     $t4, GOT_bss($gp)
/* 0D30 */ lw     $t9, GOT_fontAddText($gp)
/* 0D34 */ addiu  $t6, $zero, 0x1
/* 0D38 */ lw     $t4, %lo(bss_0)($t4)
/* 0D3C */ addiu  $t7, $zero, 0x4
/* 0D40 */ addiu  $a0, $zero, 0x1
/* 0D44 */ lw     $t5, 0x8($t4)
/* 0D48 */ addiu  $a1, $zero, 0xA0
/* 0D4C */ addiu  $a2, $zero, 0x61
/* 0D50 */ lw     $a3, 0xC($t5)
/* 0D54 */ sw     $t7, 0x14($sp)
/* 0D58 */ jalr   $t9
/* 0D5C */ sw     $t6, 0x10($sp)
/* 0D60 */ lw     $gp, 0x28($sp)
/* 0D64 */ addiu  $t9, $zero, 0x1
/* 0D68 */ addiu  $t2, $zero, 0x4
/* 0D6C */ lw     $t8, GOT_bss($gp)
/* 0D70 */ addiu  $a0, $zero, 0x1
/* 0D74 */ addiu  $a1, $zero, 0xA0
/* 0D78 */ lw     $t8, %lo(bss_0)($t8)
/* 0D7C */ addiu  $a2, $zero, 0x7B
/* 0D80 */ lw     $t0, 0x8($t8)
/* 0D84 */ lw     $a3, 0x10($t0)
/* 0D88 */ sw     $t9, 0x10($sp)
/* 0D8C */ lw     $t9, GOT_fontAddText($gp)
/* 0D90 */ sw     $t2, 0x14($sp)
/* 0D94 */ jalr   $t9
/* 0D98 */ nop
/* 0D9C */ cfc1   $t1, $31
/* 0DA0 */ addiu  $v1, $zero, 0x1
/* 0DA4 */ ctc1   $v1, $31
/* 0DA8 */ lwc1   $f4, 0x54($sp)
/* 0DAC */ addiu  $t3, $zero, 0xFF
/* 0DB0 */ lw     $gp, 0x28($sp)
/* 0DB4 */ cvt.w.s $f6, $f4
/* 0DB8 */ sw     $t3, 0x10($sp)
/* 0DBC */ addiu  $a0, $zero, 0x1
/* 0DC0 */ or     $a1, $zero, $zero
/* 0DC4 */ cfc1   $v1, $31
/* 0DC8 */ or     $a2, $zero, $zero
/* 0DCC */ or     $a3, $zero, $zero
/* 0DD0 */ andi   $v1, $v1, 0x78
/* 0DD4 */ beqz   $v1, .LE20
/* 0DD8 */ lui    $at, 0x4F00
/* 0DDC */ mtc1   $at, $f6
/* 0DE0 */ addiu  $v1, $zero, 0x1
/* 0DE4 */ sub.s  $f6, $f4, $f6
/* 0DE8 */ ctc1   $v1, $31
/* 0DEC */ nop
/* 0DF0 */ cvt.w.s $f6, $f6
/* 0DF4 */ cfc1   $v1, $31
/* 0DF8 */ nop
/* 0DFC */ andi   $v1, $v1, 0x78
/* 0E00 */ bnez   $v1, .LE18
/* 0E04 */ nop
/* 0E08 */ mfc1   $v1, $f6
/* 0E0C */ lui    $at, 0x8000
/* 0E10 */ b      .LE30
/* 0E14 */ or     $v1, $v1, $at
.LE18:
/* 0E18 */ b      .LE30
/* 0E1C */ addiu  $v1, $zero, -0x1
.LE20:
/* 0E20 */ mfc1   $v1, $f6
/* 0E24 */ nop
/* 0E28 */ bltz   $v1, .LE18
/* 0E2C */ nop
.LE30:
/* 0E30 */ andi   $t4, $v1, 0xFF
/* 0E34 */ sll    $t5, $t4, 2
/* 0E38 */ addu   $t5, $t5, $t4
/* 0E3C */ sll    $t5, $t5, 2
/* 0E40 */ subu   $t5, $t5, $t4
/* 0E44 */ sll    $t5, $t5, 2
/* 0E48 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0E4C */ subu   $t5, $t5, $t4
/* 0E50 */ sll    $t5, $t5, 1
/* 0E54 */ sra    $t6, $t5, 8
/* 0E58 */ ctc1   $t1, $31
/* 0E5C */ sw     $t6, 0x14($sp)
/* 0E60 */ or     $v1, $t4, $zero
/* 0E64 */ jalr   $t9
/* 0E68 */ sw     $t4, 0x34($sp)
/* 0E6C */ lw     $gp, 0x28($sp)
/* 0E70 */ addiu  $t9, $zero, 0x4
/* 0E74 */ addiu  $t0, $zero, 0x1
/* 0E78 */ lw     $t7, GOT_bss($gp)
/* 0E7C */ addiu  $a0, $zero, 0x1
/* 0E80 */ addiu  $a1, $zero, 0x9F
/* 0E84 */ lw     $t7, %lo(bss_0)($t7)
/* 0E88 */ addiu  $a2, $zero, 0x60
/* 0E8C */ lw     $t8, 0x8($t7)
/* 0E90 */ lw     $a3, 0xC($t8)
/* 0E94 */ sw     $t9, 0x14($sp)
/* 0E98 */ lw     $t9, GOT_fontAddText($gp)
/* 0E9C */ sw     $t0, 0x10($sp)
/* 0EA0 */ jalr   $t9
/* 0EA4 */ nop
/* 0EA8 */ lw     $gp, 0x28($sp)
/* 0EAC */ addiu  $t1, $zero, 0x1
/* 0EB0 */ addiu  $t4, $zero, 0x4
/* 0EB4 */ lw     $t2, GOT_bss($gp)
/* 0EB8 */ lw     $t9, GOT_fontAddText($gp)
/* 0EBC */ addiu  $a0, $zero, 0x1
/* 0EC0 */ lw     $t2, %lo(bss_0)($t2)
/* 0EC4 */ addiu  $a1, $zero, 0x9F
/* 0EC8 */ addiu  $a2, $zero, 0x7A
/* 0ECC */ lw     $t3, 0x8($t2)
/* 0ED0 */ lw     $a3, 0x10($t3)
/* 0ED4 */ sw     $t4, 0x14($sp)
/* 0ED8 */ jalr   $t9
/* 0EDC */ sw     $t1, 0x10($sp)
/* 0EE0 */ b      .L1204
/* 0EE4 */ lw     $gp, 0x28($sp)
.LEE8:
/* 0EE8 */ lw     $t5, GOT_bss($gp)
/* 0EEC */ lw     $t9, GOT_fontAddText($gp)
/* 0EF0 */ addiu  $t7, $zero, 0x1
/* 0EF4 */ lw     $t5, %lo(bss_0)($t5)
/* 0EF8 */ addiu  $t8, $zero, 0x4
/* 0EFC */ addiu  $a0, $zero, 0x1
/* 0F00 */ lw     $t6, 0x8($t5)
/* 0F04 */ addiu  $a1, $zero, 0xA0
/* 0F08 */ addiu  $a2, $zero, 0x73
/* 0F0C */ lw     $a3, 0x14($t6)
/* 0F10 */ sw     $t8, 0x14($sp)
/* 0F14 */ jalr   $t9
/* 0F18 */ sw     $t7, 0x10($sp)
/* 0F1C */ cfc1   $t9, $31
/* 0F20 */ addiu  $v1, $zero, 0x1
/* 0F24 */ ctc1   $v1, $31
/* 0F28 */ lwc1   $f8, 0x54($sp)
/* 0F2C */ addiu  $t0, $zero, 0xFF
/* 0F30 */ lw     $gp, 0x28($sp)
/* 0F34 */ cvt.w.s $f10, $f8
/* 0F38 */ sw     $t0, 0x10($sp)
/* 0F3C */ addiu  $a0, $zero, 0x1
/* 0F40 */ or     $a1, $zero, $zero
/* 0F44 */ cfc1   $v1, $31
/* 0F48 */ or     $a2, $zero, $zero
/* 0F4C */ or     $a3, $zero, $zero
/* 0F50 */ andi   $v1, $v1, 0x78
/* 0F54 */ beqz   $v1, .LFA0
/* 0F58 */ lui    $at, 0x4F00
/* 0F5C */ mtc1   $at, $f10
/* 0F60 */ addiu  $v1, $zero, 0x1
/* 0F64 */ sub.s  $f10, $f8, $f10
/* 0F68 */ ctc1   $v1, $31
/* 0F6C */ nop
/* 0F70 */ cvt.w.s $f10, $f10
/* 0F74 */ cfc1   $v1, $31
/* 0F78 */ nop
/* 0F7C */ andi   $v1, $v1, 0x78
/* 0F80 */ bnez   $v1, .LF98
/* 0F84 */ nop
/* 0F88 */ mfc1   $v1, $f10
/* 0F8C */ lui    $at, 0x8000
/* 0F90 */ b      .LFB0
/* 0F94 */ or     $v1, $v1, $at
.LF98:
/* 0F98 */ b      .LFB0
/* 0F9C */ addiu  $v1, $zero, -0x1
.LFA0:
/* 0FA0 */ mfc1   $v1, $f10
/* 0FA4 */ nop
/* 0FA8 */ bltz   $v1, .LF98
/* 0FAC */ nop
.LFB0:
/* 0FB0 */ andi   $t2, $v1, 0xFF
/* 0FB4 */ sll    $t3, $t2, 2
/* 0FB8 */ addu   $t3, $t3, $t2
/* 0FBC */ sll    $t3, $t3, 2
/* 0FC0 */ subu   $t3, $t3, $t2
/* 0FC4 */ sll    $t3, $t3, 2
/* 0FC8 */ ctc1   $t9, $31
/* 0FCC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0FD0 */ subu   $t3, $t3, $t2
/* 0FD4 */ sll    $t3, $t3, 1
/* 0FD8 */ sra    $t1, $t3, 8
/* 0FDC */ sw     $t1, 0x14($sp)
/* 0FE0 */ or     $v1, $t2, $zero
/* 0FE4 */ jalr   $t9
/* 0FE8 */ sw     $t2, 0x34($sp)
/* 0FEC */ lw     $gp, 0x28($sp)
/* 0FF0 */ addiu  $t6, $zero, 0x1
/* 0FF4 */ addiu  $t7, $zero, 0x4
/* 0FF8 */ lw     $t4, GOT_bss($gp)
/* 0FFC */ lw     $t9, GOT_fontAddText($gp)
/* 1000 */ addiu  $a0, $zero, 0x1
/* 1004 */ lw     $t4, %lo(bss_0)($t4)
/* 1008 */ addiu  $a1, $zero, 0x9F
/* 100C */ addiu  $a2, $zero, 0x72
/* 1010 */ lw     $t5, 0x8($t4)
/* 1014 */ lw     $a3, 0x14($t5)
/* 1018 */ sw     $t7, 0x14($sp)
/* 101C */ jalr   $t9
/* 1020 */ sw     $t6, 0x10($sp)
/* 1024 */ b      .L1204
/* 1028 */ lw     $gp, 0x28($sp)
.L102C:
/* 102C */ lw     $t8, GOT_bss($gp)
/* 1030 */ addiu  $t9, $zero, 0x1
/* 1034 */ addiu  $a0, $zero, 0x1
/* 1038 */ lw     $t8, %lo(bss_0)($t8)
/* 103C */ addiu  $a1, $zero, 0x12
/* 1040 */ addiu  $a2, $zero, 0x12
/* 1044 */ lw     $t0, 0x8($t8)
/* 1048 */ lw     $a3, 0x18($t0)
/* 104C */ sw     $t9, 0x10($sp)
/* 1050 */ lw     $t9, GOT_fontAddText($gp)
/* 1054 */ sw     $zero, 0x14($sp)
/* 1058 */ jalr   $t9
/* 105C */ nop
/* 1060 */ cfc1   $t3, $31
/* 1064 */ addiu  $t1, $zero, 0x1
/* 1068 */ ctc1   $t1, $31
/* 106C */ lwc1   $f16, 0x54($sp)
/* 1070 */ addiu  $t2, $zero, 0xFF
/* 1074 */ lw     $gp, 0x28($sp)
/* 1078 */ cvt.w.s $f18, $f16
/* 107C */ sw     $t2, 0x10($sp)
/* 1080 */ addiu  $a0, $zero, 0x1
/* 1084 */ or     $a1, $zero, $zero
/* 1088 */ cfc1   $t1, $31
/* 108C */ or     $a2, $zero, $zero
/* 1090 */ or     $a3, $zero, $zero
/* 1094 */ andi   $t1, $t1, 0x78
/* 1098 */ beqz   $t1, .L10E4
/* 109C */ lui    $at, 0x4F00
/* 10A0 */ mtc1   $at, $f18
/* 10A4 */ addiu  $t1, $zero, 0x1
/* 10A8 */ sub.s  $f18, $f16, $f18
/* 10AC */ ctc1   $t1, $31
/* 10B0 */ nop
/* 10B4 */ cvt.w.s $f18, $f18
/* 10B8 */ cfc1   $t1, $31
/* 10BC */ nop
/* 10C0 */ andi   $t1, $t1, 0x78
/* 10C4 */ bnez   $t1, .L10DC
/* 10C8 */ nop
/* 10CC */ mfc1   $t1, $f18
/* 10D0 */ lui    $at, 0x8000
/* 10D4 */ b      .L10F4
/* 10D8 */ or     $t1, $t1, $at
.L10DC:
/* 10DC */ b      .L10F4
/* 10E0 */ addiu  $t1, $zero, -0x1
.L10E4:
/* 10E4 */ mfc1   $t1, $f18
/* 10E8 */ nop
/* 10EC */ bltz   $t1, .L10DC
/* 10F0 */ nop
.L10F4:
/* 10F4 */ andi   $t4, $t1, 0xFF
/* 10F8 */ sll    $t5, $t4, 2
/* 10FC */ addu   $t5, $t5, $t4
/* 1100 */ sll    $t5, $t5, 2
/* 1104 */ subu   $t5, $t5, $t4
/* 1108 */ sll    $t5, $t5, 2
/* 110C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1110 */ subu   $t5, $t5, $t4
/* 1114 */ sll    $t5, $t5, 1
/* 1118 */ sra    $t6, $t5, 8
/* 111C */ ctc1   $t3, $31
/* 1120 */ sw     $t6, 0x14($sp)
/* 1124 */ jalr   $t9
/* 1128 */ sw     $t4, 0x34($sp)
/* 112C */ lw     $gp, 0x28($sp)
/* 1130 */ addiu  $t0, $zero, 0x1
/* 1134 */ addiu  $a0, $zero, 0x1
/* 1138 */ lw     $t7, GOT_bss($gp)
/* 113C */ lw     $t9, GOT_fontAddText($gp)
/* 1140 */ addiu  $a1, $zero, 0x11
/* 1144 */ lw     $t7, %lo(bss_0)($t7)
/* 1148 */ addiu  $a2, $zero, 0x11
/* 114C */ lw     $t8, 0x8($t7)
/* 1150 */ lw     $a3, 0x18($t8)
/* 1154 */ sw     $zero, 0x14($sp)
/* 1158 */ jalr   $t9
/* 115C */ sw     $t0, 0x10($sp)
/* 1160 */ lw     $t9, 0x38($sp)
/* 1164 */ lw     $gp, 0x28($sp)
/* 1168 */ lw     $a0, 0x68($sp)
/* 116C */ sw     $t9, 0x18($sp)
/* 1170 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 1174 */ lw     $a1, GOT_bss($gp)
/* 1178 */ addiu  $a2, $zero, 0xF
/* 117C */ addiu  $a3, $zero, 0x24
/* 1180 */ sw     $zero, 0x10($sp)
/* 1184 */ sw     $zero, 0x14($sp)
/* 1188 */ sw     $zero, 0x1C($sp)
/* 118C */ jalr   $t9
/* 1190 */ lw     $a1, %lo(bss_4)($a1)
/* 1194 */ lw     $gp, 0x28($sp)
/* 1198 */ addiu  $a0, $zero, 0x1
/* 119C */ addiu  $a1, $zero, 0x1
/* 11A0 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 11A4 */ jalr   $t9
/* 11A8 */ nop
/* 11AC */ lw     $gp, 0x28($sp)
/* 11B0 */ lw     $t2, 0x50($sp)
/* 11B4 */ lw     $t9, GOT_sprintf($gp)
/* 11B8 */ lw     $a0, GOT_bss($gp)
/* 11BC */ lw     $a1, GOT_ro($gp)
/* 11C0 */ lb     $a2, 0xB($t2)
/* 11C4 */ addiu  $a0, $a0, %lo(bss_18)
/* 11C8 */ jalr   $t9
/* 11CC */ addiu  $a1, $a1, %lo(ro_0)
/* 11D0 */ lw     $gp, 0x28($sp)
/* 11D4 */ addiu  $t3, $zero, 0x1
/* 11D8 */ addiu  $t1, $zero, 0x1
/* 11DC */ lw     $t9, GOT_fontAddText($gp)
/* 11E0 */ lw     $a3, GOT_bss($gp)
/* 11E4 */ sw     $t1, 0x14($sp)
/* 11E8 */ sw     $t3, 0x10($sp)
/* 11EC */ addiu  $a0, $zero, 0x1
/* 11F0 */ addiu  $a1, $zero, 0x46
/* 11F4 */ addiu  $a2, $zero, 0x3A
/* 11F8 */ jalr   $t9
/* 11FC */ addiu  $a3, $a3, %lo(bss_18)
/* 1200 */ lw     $gp, 0x28($sp)
.L1204:
/* 1204 */ lw     $t4, GOT_gDLL_picmenu($gp)
/* 1208 */ lbu    $a0, 0x37($sp)
/* 120C */ lw     $t4, 0x0($t4)
/* 1210 */ lw     $t5, 0x0($t4)
/* 1214 */ lw     $t9, 0x30($t5)  # gDLL_picmenu[11]
/* 1218 */ jalr   $t9
/* 121C */ nop
/* 1220 */ lw     $gp, 0x28($sp)
/* 1224 */ lw     $a0, 0x68($sp)
/* 1228 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 122C */ lw     $t6, 0x0($t6)
/* 1230 */ lw     $t7, 0x0($t6)
/* 1234 */ lw     $t9, 0x10($t7)  # gDLL_picmenu[3]
/* 1238 */ jalr   $t9
/* 123C */ nop
/* 1240 */ lw     $gp, 0x28($sp)
/* 1244 */ lw     $a0, 0x68($sp)
/* 1248 */ or     $a1, $zero, $zero
/* 124C */ lw     $t9, GOT_fontDrawWindow($gp)
/* 1250 */ or     $a2, $zero, $zero
/* 1254 */ addiu  $a3, $zero, 0x1
/* 1258 */ jalr   $t9
/* 125C */ nop
/* 1260 */ lw     $gp, 0x28($sp)
/* 1264 */ lw     $ra, 0x2C($sp)
.L1268:
/* 1268 */ addiu  $sp, $sp, 0x68
/* 126C */ jr     $ra
/* 1270 */ nop
/* 1274 */ nop
/* 1278 */ nop
/* 127C */ nop

dll_rodata
ro_0:
    .asciz "%02d"
    .balign 4
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00A00028
    .word 0x000000A0
    .word 0x00140000
    .word 0xFFFFFFFF
data_14:
    .word 0x00000796
    .word 0x0000FFFF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000C0
    .word 0x000000A0
    .word 0x00AC0000
    .word 0xFFFFFFFF
data_50:
    .word 0x006405D6
    .word 0x0000FFFF
    .word 0x0202FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000C0
    .word 0x000000A0
    .word 0x00AC0000
    .word 0xFFFFFFFF
data_8C:
    .word 0x006405D6
    .word 0x0000FFFF
    .word 0x0101FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000C0
    .word 0x000000A0
    .word 0x00AC0000
    .word 0xFFFFFFFF
data_C8:
    .word 0x00000782
    .word 0x0000FFFF
    .word 0xFFFF0100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x1
bss_15: .space 0x1
bss_16: .space 0x2
bss_18: .space 0x8
