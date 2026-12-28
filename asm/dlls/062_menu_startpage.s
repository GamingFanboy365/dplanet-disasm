# DLL 62 (id 0x3E): menu_startpage (language list and PRESS START: text 238)
# text 0x920, rodata 0x0, data 0x230, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_startpage_ctor
dll_dtor   menu_startpage_dtor
dll_export menuStartpageUpdate  # 0
dll_export menuStartpageEmptyExport1  # 1
dll_export menuStartpageDraw  # 2
dll_header_end

dll_got
got_import texLoad, 0x10
got_import rcpSetFillColour, 0x14
got_import gDLL_gameplay, 0x18
got_import gDLL_gametext, 0x1C
got_import menuGetPrevious, 0x20
got_import gDLL_picmenu, 0x24
got_import D_8008C950, 0x28
got_import mainGetScheduler, 0x2C
got_import viInit, 0x30
got_import trackSetDepthBuffer, 0x34
got_import trackSetSky, 0x38
got_import mainStartMap, 0x3C
got_import gDLL_screenfade, 0x40
got_import mmFree, 0x44
got_import viGetSize, 0x48
got_import fontSetWindowCoords, 0x4C
got_import fontClearWindow, 0x50
got_import mainNewGameStagesDone, 0x54
got_import texDrawRectWhole, 0x58
got_import fontDrawWindow, 0x5C
got_import texFreeTexture, 0x60
dll_gp_relocs
    .word menu_startpage_ctor
    .word menuStartpageUpdate
    .word menuStartpageDraw
    .word menuStartpageFree
dll_data_relocs
dll_got_end

dll_text

glabel menu_startpage_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x40
/* 0010 */ sw     $ra, 0x3C($sp)
/* 0014 */ sw     $gp, 0x38($sp)
/* 0018 */ sw     $s0, 0x34($sp)
/* 001C */ sw     $a0, 0x40($sp)
/* 0020 */ lw     $t9, GOT_texLoad($gp)
/* 0024 */ addiu  $s0, $zero, 0x8
/* 0028 */ addiu  $a0, $zero, 0xC5
/* 002C */ jalr   $t9
/* 0030 */ nop
/* 0034 */ lw     $gp, 0x38($sp)
/* 0038 */ or     $a0, $zero, $zero
/* 003C */ or     $a1, $zero, $zero
/* 0040 */ lw     $t9, GOT_rcpSetFillColour($gp)
/* 0044 */ lw     $at, GOT_bss($gp)
/* 0048 */ or     $a2, $zero, $zero
/* 004C */ jalr   $t9
/* 0050 */ sw     $v0, %lo(bss_10)($at)
/* 0054 */ lw     $gp, 0x38($sp)
/* 0058 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 005C */ lw     $t6, 0x0($t6)
/* 0060 */ lw     $t7, 0x0($t6)
/* 0064 */ lw     $t9, 0x3C($t7)  # gDLL_gameplay[14]
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x38($sp)
/* 0074 */ lw     $v1, GOT_bss($gp)
/* 0078 */ lw     $t0, GOT_gDLL_gametext($gp)
/* 007C */ addiu  $v1, $v1, %lo(bss_8)
/* 0080 */ sw     $v0, 0x0($v1)
/* 0084 */ lw     $t0, 0x0($t0)
/* 0088 */ lb     $a0, 0x0($v0)
/* 008C */ lw     $t1, 0x0($t0)
/* 0090 */ lw     $t9, 0xC($t1)  # gDLL_gametext[2]
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x38($sp)
/* 00A0 */ addiu  $a0, $zero, 0xEE
/* 00A4 */ lw     $t2, GOT_gDLL_gametext($gp)
/* 00A8 */ lw     $t2, 0x0($t2)
/* 00AC */ lw     $t3, 0x0($t2)
/* 00B0 */ lw     $t9, 0x14($t3)  # gDLL_gametext[4]
/* 00B4 */ jalr   $t9
/* 00B8 */ nop
/* 00BC */ lw     $gp, 0x38($sp)
/* 00C0 */ sll    $t6, $zero, 4
/* 00C4 */ subu   $t6, $t6, $zero
/* 00C8 */ lw     $v1, GOT_bss($gp)
/* 00CC */ lw     $at, GOT_data($gp)
/* 00D0 */ or     $a0, $v0, $zero
/* 00D4 */ addiu  $v1, $v1, %lo(bss_4)
/* 00D8 */ sw     $v0, 0x0($v1)
/* 00DC */ lw     $t4, 0x8($v0)
/* 00E0 */ sll    $t6, $t6, 2
/* 00E4 */ or     $a1, $zero, $zero
/* 00E8 */ lw     $t5, 0x18($t4)
/* 00EC */ or     $a2, $zero, $zero
/* 00F0 */ b      .L148
/* 00F4 */ sw     $t5, %lo(data_0)($at)
/* 00F8 */ lw     $t7, GOT_data($gp)
/* 00FC */ lw     $t0, GOT_data($gp)
/* 0100 */ sll    $t8, $zero, 1
/* 0104 */ addiu  $t7, $t7, 0x3C
/* 0108 */ addiu  $t0, $t0, 0x21C
/* 010C */ addu   $v0, $t8, $t0
/* 0110 */ addu   $v1, $t6, $t7
.L114:
/* 0114 */ lh     $t2, 0x0($v0)
/* 0118 */ lw     $t1, 0x8($a0)
/* 011C */ addiu  $a1, $a1, 0x1
/* 0120 */ sll    $t3, $t2, 2
/* 0124 */ addu   $t9, $t1, $t3
/* 0128 */ lw     $t4, 0x0($t9)
/* 012C */ addiu  $v1, $v1, 0x3C
/* 0130 */ addiu  $v0, $v0, 0x2
/* 0134 */ bne    $a2, $a1, .L114
/* 0138 */ sw     $t4, -0x3C($v1)
/* 013C */ addiu  $at, $zero, 0x8
/* 0140 */ beq    $a1, $at, .L1E4
/* 0144 */ nop
.L148:
/* 0148 */ lw     $t8, GOT_data($gp)
/* 014C */ lw     $t6, GOT_data($gp)
/* 0150 */ sll    $t5, $a1, 4
/* 0154 */ subu   $t5, $t5, $a1
/* 0158 */ addiu  $t8, $t8, %lo(data_21C)
/* 015C */ sll    $t5, $t5, 2
/* 0160 */ sll    $t7, $a1, 1
/* 0164 */ sll    $t0, $s0, 1
/* 0168 */ addiu  $t6, $t6, %lo(data_3C)
/* 016C */ addu   $v1, $t5, $t6
/* 0170 */ addu   $a2, $t0, $t8
/* 0174 */ addu   $v0, $t7, $t8
.L178:
/* 0178 */ lh     $t1, 0x0($v0)
/* 017C */ lw     $t2, 0x8($a0)
/* 0180 */ lh     $t6, 0x2($v0)
/* 0184 */ sll    $t3, $t1, 2
/* 0188 */ addu   $t9, $t2, $t3
/* 018C */ lw     $t4, 0x0($t9)
/* 0190 */ sll    $t7, $t6, 2
/* 0194 */ lh     $t2, 0x4($v0)
/* 0198 */ sw     $t4, 0x0($v1)
/* 019C */ lw     $t5, 0x8($a0)
/* 01A0 */ sll    $t3, $t2, 2
/* 01A4 */ addiu  $v0, $v0, 0x8
/* 01A8 */ addu   $t0, $t5, $t7
/* 01AC */ lw     $t8, 0x0($t0)
/* 01B0 */ lh     $t5, -0x2($v0)
/* 01B4 */ addiu  $v1, $v1, 0xF0
/* 01B8 */ sw     $t8, -0xB4($v1)
/* 01BC */ lw     $t1, 0x8($a0)
/* 01C0 */ sll    $t7, $t5, 2
/* 01C4 */ addu   $t9, $t1, $t3
/* 01C8 */ lw     $t4, 0x0($t9)
/* 01CC */ sw     $t4, -0x78($v1)
/* 01D0 */ lw     $t6, 0x8($a0)
/* 01D4 */ addu   $t0, $t6, $t7
/* 01D8 */ lw     $t8, 0x0($t0)
/* 01DC */ bne    $v0, $a2, .L178
/* 01E0 */ sw     $t8, -0x3C($v1)
.L1E4:
/* 01E4 */ lw     $t9, GOT_menuGetPrevious($gp)
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ addiu  $at, $zero, 0x3
/* 01F4 */ bne    $v0, $at, .L26C
/* 01F8 */ lw     $gp, 0x38($sp)
/* 01FC */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 0200 */ addiu  $t2, $zero, 0xB7
/* 0204 */ addiu  $t1, $zero, 0x8B
/* 0208 */ lw     $t6, 0x0($t6)
/* 020C */ addiu  $t3, $zero, 0x61
/* 0210 */ addiu  $t9, $zero, 0xFF
/* 0214 */ addiu  $t4, $zero, 0xD7
/* 0218 */ addiu  $t5, $zero, 0x3D
/* 021C */ sw     $t5, 0x2C($sp)
/* 0220 */ sw     $t4, 0x28($sp)
/* 0224 */ sw     $t9, 0x24($sp)
/* 0228 */ sw     $t3, 0x20($sp)
/* 022C */ sw     $t1, 0x1C($sp)
/* 0230 */ sw     $t2, 0x18($sp)
/* 0234 */ sw     $zero, 0x10($sp)
/* 0238 */ sw     $zero, 0x14($sp)
/* 023C */ lw     $t7, 0x0($t6)
/* 0240 */ lw     $a0, GOT_data($gp)
/* 0244 */ addiu  $a1, $zero, 0x1
/* 0248 */ lw     $t9, 0x4($t7)  # gDLL_picmenu[0]
/* 024C */ or     $a2, $zero, $zero
/* 0250 */ or     $a3, $zero, $zero
/* 0254 */ jalr   $t9
/* 0258 */ addiu  $a0, $a0, %lo(data_0)
/* 025C */ lw     $gp, 0x38($sp)
/* 0260 */ lw     $at, GOT_bss($gp)
/* 0264 */ b      .L2F0
/* 0268 */ sb     $zero, %lo(bss_0)($at)
.L26C:
/* 026C */ lw     $t0, GOT_bss($gp)
/* 0270 */ lw     $a0, GOT_data($gp)
/* 0274 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 0278 */ lw     $t0, %lo(bss_8)($t0)
/* 027C */ addiu  $a0, $a0, %lo(data_3C)
/* 0280 */ addiu  $t2, $zero, 0xB7
/* 0284 */ lbu    $t8, 0x0($t0)
/* 0288 */ addiu  $t1, $zero, 0x8B
/* 028C */ addiu  $t3, $zero, 0x61
/* 0290 */ sb     $t8, 0x1C2($a0)
/* 0294 */ lw     $t7, 0x0($t7)
/* 0298 */ addiu  $t4, $zero, 0xFF
/* 029C */ addiu  $t5, $zero, 0xD7
/* 02A0 */ addiu  $t6, $zero, 0x3D
/* 02A4 */ sw     $t6, 0x2C($sp)
/* 02A8 */ sw     $t5, 0x28($sp)
/* 02AC */ sw     $t4, 0x24($sp)
/* 02B0 */ sw     $t3, 0x20($sp)
/* 02B4 */ sw     $t1, 0x1C($sp)
/* 02B8 */ sw     $t2, 0x18($sp)
/* 02BC */ sw     $zero, 0x14($sp)
/* 02C0 */ sw     $zero, 0x10($sp)
/* 02C4 */ lw     $t9, 0x0($t7)
/* 02C8 */ addiu  $a1, $zero, 0x8
/* 02CC */ addiu  $a2, $zero, 0x5
/* 02D0 */ lw     $t9, 0x4($t9)  # gDLL_picmenu[0]
/* 02D4 */ or     $a3, $zero, $zero
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x38($sp)
/* 02E4 */ addiu  $t0, $zero, 0x1
/* 02E8 */ lw     $at, GOT_bss($gp)
/* 02EC */ sb     $t0, %lo(bss_0)($at)
.L2F0:
/* 02F0 */ lw     $at, GOT_bss($gp)
/* 02F4 */ lw     $ra, 0x3C($sp)
/* 02F8 */ sb     $zero, %lo(bss_D)($at)
/* 02FC */ lw     $at, GOT_bss($gp)
/* 0300 */ sb     $zero, %lo(bss_C)($at)
/* 0304 */ lw     $s0, 0x34($sp)
/* 0308 */ jr     $ra
/* 030C */ addiu  $sp, $sp, 0x40

glabel menu_startpage_dtor
/* 0310 */ sw     $a0, 0x0($sp)
/* 0314 */ jr     $ra
/* 0318 */ nop

# Per frame: language list and start button.
# export 0
glabel menuStartpageUpdate
/* 031C */ lui    $gp, 0x0
/* 0320 */ ori    $gp, $gp, 0x0
/* 0324 */ nop
/* 0328 */ lw     $a1, GOT_bss($gp)
/* 032C */ addiu  $sp, $sp, -0x40
/* 0330 */ sw     $ra, 0x3C($sp)
/* 0334 */ sw     $gp, 0x38($sp)
/* 0338 */ addiu  $a1, $a1, %lo(bss_C)
/* 033C */ lw     $v1, GOT_D_8008C950($gp)
/* 0340 */ lb     $v0, 0x0($a1)
/* 0344 */ lbu    $v1, 0x0($v1)
/* 0348 */ sll    $a0, $v0, 24
/* 034C */ sra    $t6, $a0, 24
/* 0350 */ slti   $at, $v1, 0x4
/* 0354 */ bnez   $at, .L360
/* 0358 */ or     $a0, $t6, $zero
/* 035C */ addiu  $v1, $zero, 0x3
.L360:
/* 0360 */ blez   $v0, .L36C
/* 0364 */ subu   $t7, $v0, $v1
/* 0368 */ sb     $t7, 0x0($a1)
.L36C:
/* 036C */ lw     $a3, GOT_bss($gp)
/* 0370 */ lb     $a3, %lo(bss_D)($a3)
/* 0374 */ beqz   $a3, .L480
/* 0378 */ nop
/* 037C */ lw     $v0, GOT_bss($gp)
/* 0380 */ slti   $at, $a0, 0xD
/* 0384 */ bnez   $at, .L43C
/* 0388 */ lb     $v0, %lo(bss_C)($v0)
/* 038C */ slti   $at, $v0, 0xD
/* 0390 */ beqz   $at, .L43C
/* 0394 */ nop
/* 0398 */ lw     $t9, GOT_mainGetScheduler($gp)
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lw     $gp, 0x38($sp)
/* 03A8 */ addiu  $a0, $zero, 0xE
/* 03AC */ or     $a1, $v0, $zero
/* 03B0 */ lw     $t9, GOT_viInit($gp)
/* 03B4 */ or     $a2, $zero, $zero
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $gp, 0x38($sp)
/* 03C4 */ lw     $t9, GOT_text($gp)
/* 03C8 */ addiu  $t9, $t9, %lo(menuStartpageFree)
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x38($sp)
/* 03D8 */ or     $a0, $zero, $zero
/* 03DC */ lw     $t9, GOT_trackSetDepthBuffer($gp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x38($sp)
/* 03EC */ or     $a0, $zero, $zero
/* 03F0 */ lw     $t9, GOT_trackSetSky($gp)
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x38($sp)
/* 0400 */ addiu  $at, $zero, 0x5
/* 0404 */ lw     $t8, GOT_bss($gp)
/* 0408 */ lb     $t8, %lo(bss_D)($t8)
/* 040C */ bne    $t8, $at, .L430
/* 0410 */ nop
/* 0414 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 0418 */ lw     $t9, 0x0($t9)
/* 041C */ lw     $t1, 0x0($t9)
/* 0420 */ lw     $t9, 0x34($t1)  # gDLL_gameplay[12]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x38($sp)
.L430:
/* 0430 */ lw     $v0, GOT_bss($gp)
/* 0434 */ b      .L464
/* 0438 */ lb     $v0, %lo(bss_C)($v0)
.L43C:
/* 043C */ bgtzl  $v0, .L468
/* 0440 */ slti   $at, $v0, 0xD
/* 0444 */ lw     $t9, GOT_mainStartMap($gp)
/* 0448 */ addiu  $a0, $zero, 0x1
/* 044C */ or     $a1, $zero, $zero
/* 0450 */ jalr   $t9
/* 0454 */ addiu  $a2, $zero, 0x1
/* 0458 */ lw     $gp, 0x38($sp)
/* 045C */ lw     $v0, GOT_bss($gp)
/* 0460 */ lb     $v0, %lo(bss_C)($v0)
.L464:
/* 0464 */ slti   $at, $v0, 0xD
.L468:
/* 0468 */ beqz   $at, .L478
/* 046C */ nop
/* 0470 */ b      .L754
/* 0474 */ addiu  $v0, $zero, 0x1
.L478:
/* 0478 */ b      .L754
/* 047C */ or     $v0, $zero, $zero
.L480:
/* 0480 */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 0484 */ lw     $t2, 0x0($t2)
/* 0488 */ lw     $t3, 0x0($t2)
/* 048C */ lw     $t9, 0xC($t3)  # gDLL_picmenu[2]
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $gp, 0x38($sp)
/* 049C */ addiu  $at, $zero, 0x1
/* 04A0 */ lw     $t4, GOT_bss($gp)
/* 04A4 */ lbu    $t4, %lo(bss_0)($t4)
/* 04A8 */ bnez   $t4, .L560
/* 04AC */ nop
/* 04B0 */ addiu  $at, $zero, 0x1
/* 04B4 */ bnel   $v0, $at, .L754
/* 04B8 */ or     $v0, $zero, $zero
/* 04BC */ lw     $t5, GOT_gDLL_picmenu($gp)
/* 04C0 */ lw     $t5, 0x0($t5)
/* 04C4 */ lw     $t6, 0x0($t5)
/* 04C8 */ lw     $t9, 0x8($t6)  # gDLL_picmenu[1]
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x38($sp)
/* 04D8 */ addiu  $t1, $zero, 0xB7
/* 04DC */ addiu  $t2, $zero, 0x8B
/* 04E0 */ lw     $t7, GOT_bss($gp)
/* 04E4 */ lw     $a0, GOT_data($gp)
/* 04E8 */ lw     $t9, GOT_gDLL_picmenu($gp)
/* 04EC */ lw     $t7, %lo(bss_8)($t7)
/* 04F0 */ addiu  $a0, $a0, %lo(data_3C)
/* 04F4 */ addiu  $t3, $zero, 0x61
/* 04F8 */ lbu    $t8, 0x0($t7)
/* 04FC */ addiu  $t4, $zero, 0xFF
/* 0500 */ addiu  $t5, $zero, 0xD7
/* 0504 */ sb     $t8, 0x1C2($a0)
/* 0508 */ lw     $t9, 0x0($t9)
/* 050C */ addiu  $t6, $zero, 0x3D
/* 0510 */ sw     $t6, 0x2C($sp)
/* 0514 */ sw     $t5, 0x28($sp)
/* 0518 */ sw     $t4, 0x24($sp)
/* 051C */ sw     $t3, 0x20($sp)
/* 0520 */ sw     $t2, 0x1C($sp)
/* 0524 */ sw     $t1, 0x18($sp)
/* 0528 */ sw     $zero, 0x14($sp)
/* 052C */ sw     $zero, 0x10($sp)
/* 0530 */ lw     $t7, 0x0($t9)
/* 0534 */ addiu  $a1, $zero, 0x8
/* 0538 */ addiu  $a2, $zero, 0x5
/* 053C */ lw     $t9, 0x4($t7)  # gDLL_picmenu[0]
/* 0540 */ or     $a3, $zero, $zero
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x38($sp)
/* 0550 */ addiu  $t8, $zero, 0x1
/* 0554 */ lw     $at, GOT_bss($gp)
/* 0558 */ b      .L750
/* 055C */ sb     $t8, %lo(bss_0)($at)
.L560:
/* 0560 */ bne    $v0, $at, .L628
/* 0564 */ nop
/* 0568 */ lw     $t1, GOT_gDLL_picmenu($gp)
/* 056C */ lw     $t1, 0x0($t1)
/* 0570 */ lw     $t2, 0x0($t1)
/* 0574 */ lw     $t9, 0x14($t2)  # gDLL_picmenu[4]
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ addiu  $at, $zero, 0x5
/* 0584 */ beq    $v0, $at, .L5A0
/* 0588 */ lw     $gp, 0x38($sp)
/* 058C */ addiu  $at, $zero, 0x6
/* 0590 */ beq    $v0, $at, .L5E4
/* 0594 */ nop
/* 0598 */ b      .L628
/* 059C */ nop
.L5A0:
/* 05A0 */ lw     $t3, GOT_gDLL_screenfade($gp)
/* 05A4 */ addiu  $a0, $zero, 0x14
/* 05A8 */ addiu  $a1, $zero, 0x1
/* 05AC */ lw     $t3, 0x0($t3)
/* 05B0 */ lw     $t4, 0x0($t3)
/* 05B4 */ lw     $t9, 0x8($t4)  # gDLL_screenfade[1]
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lw     $gp, 0x38($sp)
/* 05C4 */ addiu  $t5, $zero, 0x5
/* 05C8 */ addiu  $t6, $zero, 0x23
/* 05CC */ lw     $at, GOT_bss($gp)
/* 05D0 */ or     $v0, $zero, $zero
/* 05D4 */ sb     $t5, %lo(bss_D)($at)
/* 05D8 */ lw     $at, GOT_bss($gp)
/* 05DC */ b      .L754
/* 05E0 */ sb     $t6, %lo(bss_C)($at)
.L5E4:
/* 05E4 */ lw     $t7, GOT_gDLL_screenfade($gp)
/* 05E8 */ addiu  $a0, $zero, 0x14
/* 05EC */ addiu  $a1, $zero, 0x1
/* 05F0 */ lw     $t7, 0x0($t7)
/* 05F4 */ lw     $t8, 0x0($t7)
/* 05F8 */ lw     $t9, 0x8($t8)  # gDLL_screenfade[1]
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x38($sp)
/* 0608 */ addiu  $t1, $zero, 0x7
/* 060C */ addiu  $t2, $zero, 0x23
/* 0610 */ lw     $at, GOT_bss($gp)
/* 0614 */ or     $v0, $zero, $zero
/* 0618 */ sb     $t1, %lo(bss_D)($at)
/* 061C */ lw     $at, GOT_bss($gp)
/* 0620 */ b      .L754
/* 0624 */ sb     $t2, %lo(bss_C)($at)
.L628:
/* 0628 */ lw     $t3, GOT_gDLL_picmenu($gp)
/* 062C */ addiu  $a0, $zero, 0x7
/* 0630 */ lw     $t3, 0x0($t3)
/* 0634 */ lw     $t4, 0x0($t3)
/* 0638 */ lw     $t9, 0x1C($t4)  # gDLL_picmenu[6]
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lw     $gp, 0x38($sp)
/* 0648 */ lw     $t5, GOT_bss($gp)
/* 064C */ lw     $t6, GOT_gDLL_gametext($gp)
/* 0650 */ lw     $t5, %lo(bss_8)($t5)
/* 0654 */ sb     $v0, 0x0($t5)
/* 0658 */ lw     $t6, 0x0($t6)
/* 065C */ lw     $t7, 0x0($t6)
/* 0660 */ lw     $t9, 0x10($t7)  # gDLL_gametext[3]
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x38($sp)
/* 0670 */ lw     $t8, GOT_bss($gp)
/* 0674 */ lw     $t8, %lo(bss_8)($t8)
/* 0678 */ lbu    $v1, 0x0($t8)
/* 067C */ beql   $v0, $v1, .L754
/* 0680 */ or     $v0, $zero, $zero
/* 0684 */ lw     $t2, GOT_gDLL_gametext($gp)
/* 0688 */ sll    $a0, $v1, 24
/* 068C */ sra    $t1, $a0, 24
/* 0690 */ lw     $t2, 0x0($t2)
/* 0694 */ or     $a0, $t1, $zero
/* 0698 */ lw     $t3, 0x0($t2)
/* 069C */ lw     $t9, 0xC($t3)  # gDLL_gametext[2]
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lw     $gp, 0x38($sp)
/* 06AC */ lw     $t9, GOT_mmFree($gp)
/* 06B0 */ lw     $a0, GOT_bss($gp)
/* 06B4 */ jalr   $t9
/* 06B8 */ lw     $a0, %lo(bss_4)($a0)
/* 06BC */ lw     $gp, 0x38($sp)
/* 06C0 */ addiu  $a0, $zero, 0xEE
/* 06C4 */ lw     $t4, GOT_gDLL_gametext($gp)
/* 06C8 */ lw     $t4, 0x0($t4)
/* 06CC */ lw     $t5, 0x0($t4)
/* 06D0 */ lw     $t9, 0x14($t5)  # gDLL_gametext[4]
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ lw     $gp, 0x38($sp)
/* 06E0 */ lw     $at, GOT_bss($gp)
/* 06E4 */ lw     $t6, GOT_data($gp)
/* 06E8 */ lw     $a2, GOT_bss($gp)
/* 06EC */ lw     $a0, GOT_data($gp)
/* 06F0 */ sw     $v0, %lo(bss_4)($at)
/* 06F4 */ addiu  $v1, $t6, %lo(data_21C)
/* 06F8 */ addiu  $a3, $v1, 0x10
/* 06FC */ lw     $a2, %lo(bss_4)($a2)
/* 0700 */ addiu  $a0, $a0, %lo(data_3C)
.L704:
/* 0704 */ lh     $t8, 0x0($v1)
/* 0708 */ lw     $t7, 0x8($a2)
/* 070C */ addiu  $v1, $v1, 0x2
/* 0710 */ sll    $t1, $t8, 2
/* 0714 */ addu   $t2, $t7, $t1
/* 0718 */ lw     $t3, 0x0($t2)
/* 071C */ sltu   $at, $v1, $a3
/* 0720 */ addiu  $a0, $a0, 0x3C
/* 0724 */ bnez   $at, .L704
/* 0728 */ sw     $t3, -0x3C($a0)
/* 072C */ lw     $t4, GOT_gDLL_picmenu($gp)
/* 0730 */ lw     $a0, GOT_data($gp)
/* 0734 */ lw     $t4, 0x0($t4)
/* 0738 */ addiu  $a0, $a0, %lo(data_3C)
/* 073C */ lw     $t5, 0x0($t4)
/* 0740 */ lw     $t9, 0x24($t5)  # gDLL_picmenu[8]
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ lw     $gp, 0x38($sp)
.L750:
/* 0750 */ or     $v0, $zero, $zero
.L754:
/* 0754 */ lw     $ra, 0x3C($sp)
/* 0758 */ addiu  $sp, $sp, 0x40
/* 075C */ jr     $ra
/* 0760 */ nop

# does nothing
# export 1
glabel menuStartpageEmptyExport1
/* 0764 */ jr     $ra
/* 0768 */ nop

# Draws the list.
# export 2
glabel menuStartpageDraw
/* 076C */ lui    $gp, 0x0
/* 0770 */ ori    $gp, $gp, 0x0
/* 0774 */ nop
/* 0778 */ addiu  $sp, $sp, -0x38
/* 077C */ sw     $ra, 0x2C($sp)
/* 0780 */ sw     $gp, 0x28($sp)
/* 0784 */ sw     $a0, 0x38($sp)
/* 0788 */ sw     $a1, 0x3C($sp)
/* 078C */ sw     $a2, 0x40($sp)
/* 0790 */ lw     $t6, GOT_bss($gp)
/* 0794 */ lb     $t6, %lo(bss_D)($t6)
/* 0798 */ beqz   $t6, .L7B4
/* 079C */ nop
/* 07A0 */ lw     $t7, GOT_bss($gp)
/* 07A4 */ lb     $t7, %lo(bss_C)($t7)
/* 07A8 */ slti   $at, $t7, 0xB
/* 07AC */ bnel   $at, $zero, .L8A0
/* 07B0 */ lw     $ra, 0x2C($sp)
.L7B4:
/* 07B4 */ lw     $t9, GOT_viGetSize($gp)
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x28($sp)
/* 07C4 */ sw     $v0, 0x30($sp)
/* 07C8 */ lw     $t9, GOT_viGetSize($gp)
/* 07CC */ jalr   $t9
/* 07D0 */ nop
/* 07D4 */ lw     $gp, 0x28($sp)
/* 07D8 */ srl    $t9, $v0, 16
/* 07DC */ lw     $a3, 0x30($sp)
/* 07E0 */ sw     $t9, 0x10($sp)
/* 07E4 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 07E8 */ andi   $t8, $a3, 0xFFFF
/* 07EC */ or     $a3, $t8, $zero
/* 07F0 */ addiu  $a0, $zero, 0x1
/* 07F4 */ or     $a1, $zero, $zero
/* 07F8 */ jalr   $t9
/* 07FC */ or     $a2, $zero, $zero
/* 0800 */ lw     $gp, 0x28($sp)
/* 0804 */ addiu  $a0, $zero, 0x1
/* 0808 */ lw     $t9, GOT_fontClearWindow($gp)
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lw     $gp, 0x28($sp)
/* 0818 */ lw     $a0, 0x38($sp)
/* 081C */ lw     $t0, GOT_gDLL_picmenu($gp)
/* 0820 */ lw     $t0, 0x0($t0)
/* 0824 */ lw     $t1, 0x0($t0)
/* 0828 */ lw     $t9, 0x10($t1)  # gDLL_picmenu[3]
/* 082C */ jalr   $t9
/* 0830 */ nop
/* 0834 */ lw     $gp, 0x28($sp)
/* 0838 */ lw     $t9, GOT_mainNewGameStagesDone($gp)
/* 083C */ jalr   $t9
/* 0840 */ nop
/* 0844 */ beqz   $v0, .L880
/* 0848 */ lw     $gp, 0x28($sp)
/* 084C */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0850 */ lw     $a1, GOT_bss($gp)
/* 0854 */ addiu  $t2, $zero, 0xFF
/* 0858 */ sw     $t2, 0x18($sp)
/* 085C */ lw     $a0, 0x38($sp)
/* 0860 */ addiu  $a2, $zero, 0x32
/* 0864 */ addiu  $a3, $zero, 0x32
/* 0868 */ sw     $zero, 0x10($sp)
/* 086C */ sw     $zero, 0x14($sp)
/* 0870 */ sw     $zero, 0x1C($sp)
/* 0874 */ jalr   $t9
/* 0878 */ lw     $a1, %lo(bss_10)($a1)
/* 087C */ lw     $gp, 0x28($sp)
.L880:
/* 0880 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0884 */ lw     $a0, 0x38($sp)
/* 0888 */ or     $a1, $zero, $zero
/* 088C */ or     $a2, $zero, $zero
/* 0890 */ jalr   $t9
/* 0894 */ addiu  $a3, $zero, 0x1
/* 0898 */ lw     $gp, 0x28($sp)
/* 089C */ lw     $ra, 0x2C($sp)
.L8A0:
/* 08A0 */ addiu  $sp, $sp, 0x38
/* 08A4 */ jr     $ra
/* 08A8 */ nop

# Frees texture, list and text.
glabel menuStartpageFree
/* 08AC */ lui    $gp, 0x0
/* 08B0 */ ori    $gp, $gp, 0x0
/* 08B4 */ nop
/* 08B8 */ addiu  $sp, $sp, -0x20
/* 08BC */ sw     $ra, 0x1C($sp)
/* 08C0 */ sw     $gp, 0x18($sp)
/* 08C4 */ lw     $t9, GOT_texFreeTexture($gp)
/* 08C8 */ lw     $a0, GOT_bss($gp)
/* 08CC */ jalr   $t9
/* 08D0 */ lw     $a0, %lo(bss_10)($a0)
/* 08D4 */ lw     $gp, 0x18($sp)
/* 08D8 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 08DC */ lw     $t6, 0x0($t6)
/* 08E0 */ lw     $t7, 0x0($t6)
/* 08E4 */ lw     $t9, 0x8($t7)  # gDLL_picmenu[1]
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ lw     $gp, 0x18($sp)
/* 08F4 */ lw     $t9, GOT_mmFree($gp)
/* 08F8 */ lw     $a0, GOT_bss($gp)
/* 08FC */ jalr   $t9
/* 0900 */ lw     $a0, %lo(bss_4)($a0)
/* 0904 */ lw     $gp, 0x18($sp)
/* 0908 */ lw     $ra, 0x1C($sp)
/* 090C */ addiu  $sp, $sp, 0x20
/* 0910 */ jr     $ra
/* 0914 */ nop
/* 0918 */ nop
/* 091C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00A000A5
    .word 0x000000A0
    .word 0x00AF0000
    .word 0xFFFFFFFF
    .word 0x00000382
    .word 0x0000FFFF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_3C:
    .word 0x00000000
    .word 0x00A000B4
    .word 0x000000A0
    .word 0x00BB0000
    .word 0xFFFFFFFF
    .word 0x000001C2
    .word 0x0000FFFF
    .word 0x0401FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000B4
    .word 0x000000A0
    .word 0x00BB0000
    .word 0xFFFFFFFF
    .word 0x000001C2
    .word 0x0000FFFF
    .word 0x0002FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000B4
    .word 0x000000A0
    .word 0x00BB0000
    .word 0xFFFFFFFF
    .word 0x000001C2
    .word 0x0000FFFF
    .word 0x0103FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000B4
    .word 0x000000A0
    .word 0x00BB0000
    .word 0xFFFFFFFF
    .word 0x000001C2
    .word 0x0000FFFF
    .word 0x0204FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000B4
    .word 0x000000A0
    .word 0x00BB0000
    .word 0xFFFFFFFF
    .word 0x000001C2
    .word 0x0000FFFF
    .word 0x0300FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A00096
    .word 0x000000A0
    .word 0x00B40000
    .word 0xFFFFFFFF
    .word 0x00000382
    .word 0x0000FF06
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000A5
    .word 0x000000A0
    .word 0x00BB0000
    .word 0xFFFFFFFF
    .word 0x00000382
    .word 0x00000507
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A000B4
    .word 0x000000A0
    .word 0x00BB0000
    .word 0xFFFFFFFF
    .word 0x00000382
    .word 0x000006FF
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_21C:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040007
    .word 0x00080000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x1
bss_D: .space 0x3
bss_10: .space 0x10
