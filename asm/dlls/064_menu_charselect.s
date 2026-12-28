# DLL 64 (id 0x40): menu_charselect (letters for a player name: text 237)
# text 0xA40, rodata 0x0, data 0x710, bss 0x20
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_charselect_ctor
dll_dtor   menu_charselect_dtor
dll_export menuCharselectUpdate  # 0
dll_export menuCharselectEmptyExport1  # 1
dll_export menuCharselectDraw  # 2
dll_header_end

dll_got
got_import texLoad, 0x10
got_import gDLL_gametext, 0x14
got_import gDLL_picmenu, 0x18
got_import bcopy, 0x1C
got_import menuGetSaveSlot, 0x20
got_import gDLL_gameplay, 0x24
got_import menuRequest, 0x28
got_import viGetSize, 0x2C
got_import fontSetWindowCoords, 0x30
got_import fontClearWindow, 0x34
got_import fontSetWindowFont, 0x38
got_import texDrawRectWhole, 0x3C
got_import fontSetWindowTextColour, 0x40
got_import fontAddText, 0x44
got_import menuGetBounds, 0x48
got_import texDrawRectRows, 0x4C
got_import fontDrawWindow, 0x50
got_import mmFree, 0x54
got_import texFreeTexture, 0x58
dll_gp_relocs
    .word menu_charselect_ctor
    .word menu_charselect_dtor
    .word menuCharselectUpdate
    .word menuCharselectDraw
    .word menuCharselectFree
    .word menuCharselectDrawName
dll_data_relocs
dll_got_end

dll_text

glabel menu_charselect_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x48
/* 0010 */ sw     $ra, 0x3C($sp)
/* 0014 */ sw     $gp, 0x38($sp)
/* 0018 */ sw     $a0, 0x48($sp)
/* 001C */ lw     $t9, GOT_texLoad($gp)
/* 0020 */ addiu  $a3, $zero, 0x1E
/* 0024 */ sw     $a3, 0x44($sp)
/* 0028 */ jalr   $t9
/* 002C */ addiu  $a0, $zero, 0x2DE
/* 0030 */ lw     $gp, 0x38($sp)
/* 0034 */ lw     $a3, 0x44($sp)
/* 0038 */ lw     $t6, GOT_data($gp)
/* 003C */ lw     $at, GOT_bss($gp)
/* 0040 */ lw     $t6, %lo(data_708)($t6)
/* 0044 */ sw     $v0, %lo(bss_14)($at)
/* 0048 */ bnez   $t6, .L80
/* 004C */ nop
/* 0050 */ lw     $t7, GOT_gDLL_gametext($gp)
/* 0054 */ sw     $a3, 0x44($sp)
/* 0058 */ addiu  $a0, $zero, 0xED
/* 005C */ lw     $t7, 0x0($t7)
/* 0060 */ lw     $t8, 0x0($t7)
/* 0064 */ lw     $t9, 0x14($t8)  # gDLL_gametext[4]
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x38($sp)
/* 0074 */ lw     $a3, 0x44($sp)
/* 0078 */ lw     $at, GOT_data($gp)
/* 007C */ sw     $v0, %lo(data_708)($at)
.L80:
/* 0080 */ lw     $a0, GOT_data($gp)
/* 0084 */ addiu  $a2, $zero, 0x2
/* 0088 */ or     $a1, $zero, $zero
/* 008C */ beqz   $a2, .LE0
/* 0090 */ lw     $a0, %lo(data_708)($a0)
/* 0094 */ lw     $t1, GOT_data($gp)
/* 0098 */ sll    $t0, $zero, 4
/* 009C */ subu   $t0, $t0, $zero
/* 00A0 */ sll    $t0, $t0, 2
/* 00A4 */ addiu  $t1, $t1, %lo(data_0)
/* 00A8 */ addu   $v1, $t0, $t1
/* 00AC */ addiu  $a2, $zero, 0x2
/* 00B0 */ sll    $v0, $zero, 2
.LB4:
/* 00B4 */ lw     $t2, 0x8($a0)
/* 00B8 */ addiu  $a1, $a1, 0x1
/* 00BC */ addiu  $v1, $v1, 0x3C
/* 00C0 */ addu   $t3, $t2, $v0
/* 00C4 */ lw     $t4, 0x0($t3)
/* 00C8 */ addiu  $v0, $v0, 0x4
/* 00CC */ bne    $a2, $a1, .LB4
/* 00D0 */ sw     $t4, -0x3C($v1)
/* 00D4 */ addiu  $at, $zero, 0x1E
/* 00D8 */ beq    $a1, $at, .L14C
/* 00DC */ nop
.LE0:
/* 00E0 */ lw     $t6, GOT_data($gp)
/* 00E4 */ sll    $t5, $a1, 4
/* 00E8 */ subu   $t5, $t5, $a1
/* 00EC */ sll    $t5, $t5, 2
/* 00F0 */ addiu  $t6, $t6, %lo(data_0)
/* 00F4 */ addu   $v1, $t5, $t6
/* 00F8 */ sll    $v0, $a1, 2
/* 00FC */ sll    $a2, $a3, 2
.L100:
/* 0100 */ lw     $t7, 0x8($a0)
/* 0104 */ addiu  $v1, $v1, 0xF0
/* 0108 */ addu   $t8, $t7, $v0
/* 010C */ lw     $t9, 0x0($t8)
/* 0110 */ sw     $t9, -0xF0($v1)
/* 0114 */ lw     $t0, 0x8($a0)
/* 0118 */ addu   $t1, $t0, $v0
/* 011C */ lw     $t2, 0x4($t1)
/* 0120 */ sw     $t2, -0xB4($v1)
/* 0124 */ lw     $t3, 0x8($a0)
/* 0128 */ addu   $t4, $t3, $v0
/* 012C */ lw     $t5, 0x8($t4)
/* 0130 */ sw     $t5, -0x78($v1)
/* 0134 */ lw     $t6, 0x8($a0)
/* 0138 */ addu   $t7, $t6, $v0
/* 013C */ lw     $t8, 0xC($t7)
/* 0140 */ addiu  $v0, $v0, 0x10
/* 0144 */ bne    $v0, $a2, .L100
/* 0148 */ sw     $t8, -0x3C($v1)
.L14C:
/* 014C */ lw     $t9, GOT_texLoad($gp)
/* 0150 */ addiu  $a0, $zero, 0x316
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x38($sp)
/* 0160 */ addiu  $t9, $zero, 0x5
/* 0164 */ addiu  $t0, $zero, 0x4
/* 0168 */ lw     $t1, GOT_gDLL_picmenu($gp)
/* 016C */ lw     $at, GOT_bss($gp)
/* 0170 */ sw     $t0, 0x14($sp)
/* 0174 */ lw     $t1, 0x0($t1)
/* 0178 */ sw     $t9, 0x10($sp)
/* 017C */ sw     $zero, 0x18($sp)
/* 0180 */ sw     $zero, 0x1C($sp)
/* 0184 */ sw     $zero, 0x20($sp)
/* 0188 */ sw     $zero, 0x24($sp)
/* 018C */ sw     $zero, 0x28($sp)
/* 0190 */ sw     $zero, 0x2C($sp)
/* 0194 */ sw     $v0, %lo(bss_0)($at)
/* 0198 */ lw     $t2, 0x0($t1)
/* 019C */ lw     $a0, GOT_data($gp)
/* 01A0 */ addiu  $a1, $zero, 0x1E
/* 01A4 */ lw     $t9, 0x4($t2)  # gDLL_picmenu[0]
/* 01A8 */ or     $a2, $zero, $zero
/* 01AC */ or     $a3, $zero, $zero
/* 01B0 */ jalr   $t9
/* 01B4 */ addiu  $a0, $a0, %lo(data_0)
/* 01B8 */ lw     $gp, 0x38($sp)
/* 01BC */ addiu  $t3, $zero, 0x2
/* 01C0 */ lw     $v0, GOT_bss($gp)
/* 01C4 */ lw     $at, GOT_bss($gp)
/* 01C8 */ addiu  $v0, $v0, %lo(bss_13)
/* 01CC */ sb     $t3, 0x0($v0)
/* 01D0 */ lb     $t4, 0x0($v0)
/* 01D4 */ lw     $ra, 0x3C($sp)
/* 01D8 */ sb     $t4, %lo(bss_12)($at)
/* 01DC */ jr     $ra
/* 01E0 */ addiu  $sp, $sp, 0x48

glabel menu_charselect_dtor
/* 01E4 */ lui    $gp, 0x0
/* 01E8 */ ori    $gp, $gp, 0x0
/* 01EC */ nop
/* 01F0 */ addiu  $sp, $sp, -0x20
/* 01F4 */ sw     $ra, 0x1C($sp)
/* 01F8 */ sw     $gp, 0x18($sp)
/* 01FC */ sw     $a0, 0x20($sp)
/* 0200 */ lw     $t9, GOT_text($gp)
/* 0204 */ addiu  $t9, $t9, %lo(menuCharselectFree)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ lw     $ra, 0x1C($sp)
/* 0218 */ addiu  $sp, $sp, 0x20
/* 021C */ jr     $ra
/* 0220 */ nop

# Per frame: adds or deletes letters; the last entry starts the game.
# export 0
glabel menuCharselectUpdate
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x48
/* 0234 */ sw     $ra, 0x1C($sp)
/* 0238 */ sw     $gp, 0x18($sp)
/* 023C */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 0240 */ lw     $t6, 0x0($t6)
/* 0244 */ lw     $t7, 0x0($t6)
/* 0248 */ lw     $t9, 0xC($t7)  # gDLL_picmenu[2]
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ addiu  $at, $zero, -0x1
/* 0258 */ beq    $v0, $at, .L418
/* 025C */ lw     $gp, 0x18($sp)
/* 0260 */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 0264 */ sw     $v0, 0x44($sp)
/* 0268 */ lw     $t8, 0x0($t8)
/* 026C */ lw     $t2, 0x0($t8)
/* 0270 */ lw     $t9, 0x14($t2)  # gDLL_picmenu[4]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $v1, 0x44($sp)
/* 0280 */ addiu  $at, $zero, 0x1
/* 0284 */ lw     $gp, 0x18($sp)
/* 0288 */ bne    $v1, $at, .L3F4
/* 028C */ or     $t1, $v0, $zero
/* 0290 */ slti   $at, $v0, 0x1C
/* 0294 */ beqz   $at, .L310
/* 0298 */ nop
/* 029C */ lw     $v1, GOT_bss($gp)
/* 02A0 */ sll    $t3, $t1, 4
/* 02A4 */ subu   $t3, $t3, $t1
/* 02A8 */ addiu  $v1, $v1, %lo(bss_4)
/* 02AC */ lbu    $a3, 0x0($v1)
/* 02B0 */ sll    $t3, $t3, 2
/* 02B4 */ addiu  $a2, $zero, 0x2
/* 02B8 */ slti   $at, $a3, 0x5
/* 02BC */ beqz   $at, .L310
/* 02C0 */ sll    $t6, $a3, 1
/* 02C4 */ lw     $t4, GOT_data($gp)
/* 02C8 */ lw     $t0, GOT_bss($gp)
/* 02CC */ lw     $t9, GOT_bcopy($gp)
/* 02D0 */ addiu  $t4, $t4, %lo(data_0)
/* 02D4 */ addu   $t5, $t3, $t4
/* 02D8 */ addiu  $t0, $t0, %lo(bss_8)
/* 02DC */ addu   $a1, $t0, $t6
/* 02E0 */ jalr   $t9
/* 02E4 */ lw     $a0, 0x0($t5)
/* 02E8 */ lw     $gp, 0x18($sp)
/* 02EC */ addiu  $t2, $zero, 0x2
/* 02F0 */ lw     $v1, GOT_bss($gp)
/* 02F4 */ lw     $at, GOT_bss($gp)
/* 02F8 */ addiu  $v1, $v1, %lo(bss_4)
/* 02FC */ lbu    $t7, 0x0($v1)
/* 0300 */ addiu  $t8, $t7, 0x1
/* 0304 */ sb     $t8, 0x0($v1)
/* 0308 */ b      .L418
/* 030C */ sb     $t2, %lo(bss_13)($at)
.L310:
/* 0310 */ lw     $v1, GOT_bss($gp)
/* 0314 */ addiu  $at, $zero, 0x1C
/* 0318 */ bne    $v0, $at, .L344
/* 031C */ addiu  $v1, $v1, %lo(bss_4)
/* 0320 */ lbu    $a0, 0x0($v1)
/* 0324 */ addiu  $t3, $zero, 0x2
/* 0328 */ beql   $a0, $zero, .L348
/* 032C */ addiu  $at, $zero, 0x1D
/* 0330 */ lw     $at, GOT_bss($gp)
/* 0334 */ addiu  $t9, $a0, -0x1
/* 0338 */ sb     $t9, 0x0($v1)
/* 033C */ b      .L418
/* 0340 */ sb     $t3, %lo(bss_13)($at)
.L344:
/* 0344 */ addiu  $at, $zero, 0x1D
.L348:
/* 0348 */ bne    $v0, $at, .L418
/* 034C */ addiu  $t7, $sp, 0x34
/* 0350 */ lbu    $a0, 0x0($v1)
/* 0354 */ or     $v0, $zero, $zero
/* 0358 */ blez   $a0, .L38C
/* 035C */ or     $a3, $a0, $zero
/* 0360 */ lw     $t0, GOT_bss($gp)
/* 0364 */ addiu  $v1, $sp, 0x34
/* 0368 */ addiu  $t0, $t0, %lo(bss_8)
.L36C:
/* 036C */ sll    $t4, $v0, 1
/* 0370 */ addu   $t5, $t0, $t4
/* 0374 */ lbu    $t6, 0x0($t5)
/* 0378 */ addiu  $v0, $v0, 0x1
/* 037C */ slt    $at, $v0, $a3
/* 0380 */ addiu  $v1, $v1, 0x1
/* 0384 */ bnez   $at, .L36C
/* 0388 */ sb     $t6, -0x1($v1)
.L38C:
/* 038C */ addu   $t8, $a0, $t7
/* 0390 */ sb     $zero, 0x0($t8)
/* 0394 */ lw     $t9, GOT_menuGetSaveSlot($gp)
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ lw     $gp, 0x18($sp)
/* 03A4 */ sll    $a0, $v0, 24
/* 03A8 */ sra    $t2, $a0, 24
/* 03AC */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 03B0 */ or     $a0, $t2, $zero
/* 03B4 */ addiu  $a1, $sp, 0x34
/* 03B8 */ lw     $t9, 0x0($t9)
/* 03BC */ lw     $t3, 0x0($t9)
/* 03C0 */ lw     $t9, 0x8($t3)  # gDLL_gameplay[1]
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ lw     $gp, 0x18($sp)
/* 03D0 */ addiu  $a0, $zero, 0x5
/* 03D4 */ lw     $t9, GOT_menuRequest($gp)
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $gp, 0x18($sp)
/* 03E4 */ addiu  $t4, $zero, 0x2
/* 03E8 */ lw     $at, GOT_bss($gp)
/* 03EC */ b      .L418
/* 03F0 */ sb     $t4, %lo(bss_13)($at)
.L3F4:
/* 03F4 */ lw     $v1, GOT_bss($gp)
/* 03F8 */ addiu  $v1, $v1, %lo(bss_4)
/* 03FC */ lbu    $a0, 0x0($v1)
/* 0400 */ beqz   $a0, .L418
/* 0404 */ addiu  $t5, $a0, -0x1
/* 0408 */ lw     $at, GOT_bss($gp)
/* 040C */ sb     $t5, 0x0($v1)
/* 0410 */ addiu  $t6, $zero, 0x2
/* 0414 */ sb     $t6, %lo(bss_13)($at)
.L418:
/* 0418 */ or     $v0, $zero, $zero
/* 041C */ lw     $ra, 0x1C($sp)
/* 0420 */ addiu  $sp, $sp, 0x48
/* 0424 */ jr     $ra
/* 0428 */ nop

# does nothing
# export 1
glabel menuCharselectEmptyExport1
/* 042C */ jr     $ra
/* 0430 */ nop

# Draws background, letters and name.
# export 2
glabel menuCharselectDraw
/* 0434 */ lui    $gp, 0x0
/* 0438 */ ori    $gp, $gp, 0x0
/* 043C */ nop
/* 0440 */ addiu  $sp, $sp, -0x48
/* 0444 */ sw     $ra, 0x2C($sp)
/* 0448 */ sw     $gp, 0x28($sp)
/* 044C */ sw     $a0, 0x48($sp)
/* 0450 */ sw     $a1, 0x4C($sp)
/* 0454 */ sw     $a2, 0x50($sp)
/* 0458 */ lw     $t9, GOT_viGetSize($gp)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x28($sp)
/* 0468 */ sw     $v0, 0x30($sp)
/* 046C */ lw     $t9, GOT_viGetSize($gp)
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x28($sp)
/* 047C */ lw     $a3, 0x30($sp)
/* 0480 */ srl    $t7, $v0, 16
/* 0484 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0488 */ andi   $t6, $a3, 0xFFFF
/* 048C */ or     $a3, $t6, $zero
/* 0490 */ sw     $t7, 0x10($sp)
/* 0494 */ addiu  $a0, $zero, 0x1
/* 0498 */ or     $a1, $zero, $zero
/* 049C */ jalr   $t9
/* 04A0 */ or     $a2, $zero, $zero
/* 04A4 */ lw     $gp, 0x28($sp)
/* 04A8 */ addiu  $a0, $zero, 0x1
/* 04AC */ lw     $t9, GOT_fontClearWindow($gp)
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ addiu  $a0, $zero, 0x1
/* 04C0 */ addiu  $a1, $zero, 0x4
/* 04C4 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x28($sp)
/* 04D4 */ or     $a2, $zero, $zero
/* 04D8 */ or     $a3, $zero, $zero
/* 04DC */ lw     $t8, GOT_bss($gp)
/* 04E0 */ addiu  $t9, $zero, 0xFF
/* 04E4 */ addiu  $t0, $zero, 0x2
/* 04E8 */ lb     $t8, %lo(bss_12)($t8)
/* 04EC */ addiu  $a0, $sp, 0x44
/* 04F0 */ beqz   $t8, .L6CC
/* 04F4 */ nop
/* 04F8 */ sw     $t9, 0x18($sp)
/* 04FC */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0500 */ lw     $a1, GOT_bss($gp)
/* 0504 */ lw     $a0, 0x48($sp)
/* 0508 */ sw     $zero, 0x10($sp)
/* 050C */ sw     $zero, 0x14($sp)
/* 0510 */ sw     $t0, 0x1C($sp)
/* 0514 */ jalr   $t9
/* 0518 */ lw     $a1, %lo(bss_14)($a1)
/* 051C */ lw     $gp, 0x28($sp)
/* 0520 */ addiu  $t1, $zero, 0xFF
/* 0524 */ sw     $t1, 0x14($sp)
/* 0528 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 052C */ addiu  $a0, $zero, 0x1
/* 0530 */ addiu  $a1, $zero, 0xFF
/* 0534 */ addiu  $a2, $zero, 0xFF
/* 0538 */ addiu  $a3, $zero, 0xFF
/* 053C */ jalr   $t9
/* 0540 */ sw     $zero, 0x10($sp)
/* 0544 */ lw     $gp, 0x28($sp)
/* 0548 */ addiu  $t4, $zero, 0x1
/* 054C */ addiu  $t5, $zero, 0x4
/* 0550 */ lw     $t2, GOT_data($gp)
/* 0554 */ lw     $t9, GOT_fontAddText($gp)
/* 0558 */ addiu  $a0, $zero, 0x1
/* 055C */ lw     $t2, %lo(data_708)($t2)
/* 0560 */ addiu  $a1, $zero, 0x140
/* 0564 */ addiu  $a2, $zero, 0x49
/* 0568 */ lw     $t3, 0x8($t2)
/* 056C */ lw     $a3, 0x78($t3)
/* 0570 */ sw     $t5, 0x14($sp)
/* 0574 */ jalr   $t9
/* 0578 */ sw     $t4, 0x10($sp)
/* 057C */ lw     $gp, 0x28($sp)
/* 0580 */ addiu  $t6, $zero, 0xFF
/* 0584 */ addiu  $t7, $zero, 0xFF
/* 0588 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 058C */ sw     $t7, 0x14($sp)
/* 0590 */ sw     $t6, 0x10($sp)
/* 0594 */ addiu  $a0, $zero, 0x1
/* 0598 */ or     $a1, $zero, $zero
/* 059C */ or     $a2, $zero, $zero
/* 05A0 */ jalr   $t9
/* 05A4 */ or     $a3, $zero, $zero
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ addiu  $t0, $zero, 0x2
/* 05B0 */ addiu  $t1, $zero, 0x4
/* 05B4 */ lw     $t8, GOT_data($gp)
/* 05B8 */ addiu  $a0, $zero, 0x1
/* 05BC */ addiu  $a1, $zero, 0x13B
/* 05C0 */ lw     $t8, %lo(data_708)($t8)
/* 05C4 */ addiu  $a2, $zero, 0x44
/* 05C8 */ lw     $t9, 0x8($t8)
/* 05CC */ lw     $a3, 0x78($t9)
/* 05D0 */ lw     $t9, GOT_fontAddText($gp)
/* 05D4 */ sw     $t1, 0x14($sp)
/* 05D8 */ sw     $t0, 0x10($sp)
/* 05DC */ jalr   $t9
/* 05E0 */ nop
/* 05E4 */ lw     $gp, 0x28($sp)
/* 05E8 */ addiu  $a0, $zero, 0x1
/* 05EC */ or     $a1, $zero, $zero
/* 05F0 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lw     $gp, 0x28($sp)
/* 0600 */ addiu  $t2, $zero, 0xFF
/* 0604 */ addiu  $t3, $zero, 0xFF
/* 0608 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 060C */ sw     $t3, 0x14($sp)
/* 0610 */ sw     $t2, 0x10($sp)
/* 0614 */ addiu  $a0, $zero, 0x1
/* 0618 */ addiu  $a1, $zero, 0xB7
/* 061C */ addiu  $a2, $zero, 0x8B
/* 0620 */ jalr   $t9
/* 0624 */ addiu  $a3, $zero, 0x61
/* 0628 */ lw     $gp, 0x28($sp)
/* 062C */ addiu  $t6, $zero, 0x1
/* 0630 */ addiu  $t7, $zero, 0x4
/* 0634 */ lw     $t4, GOT_data($gp)
/* 0638 */ lw     $t9, GOT_fontAddText($gp)
/* 063C */ addiu  $a0, $zero, 0x1
/* 0640 */ lw     $t4, %lo(data_708)($t4)
/* 0644 */ addiu  $a1, $zero, 0x140
/* 0648 */ addiu  $a2, $zero, 0x195
/* 064C */ lw     $t5, 0x8($t4)
/* 0650 */ lw     $a3, 0x7C($t5)
/* 0654 */ sw     $t7, 0x14($sp)
/* 0658 */ jalr   $t9
/* 065C */ sw     $t6, 0x10($sp)
/* 0660 */ lw     $gp, 0x28($sp)
/* 0664 */ addiu  $t9, $zero, 0xFF
/* 0668 */ sw     $t9, 0x14($sp)
/* 066C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0670 */ addiu  $t8, $zero, 0xFF
/* 0674 */ sw     $t8, 0x10($sp)
/* 0678 */ addiu  $a0, $zero, 0x1
/* 067C */ or     $a1, $zero, $zero
/* 0680 */ or     $a2, $zero, $zero
/* 0684 */ jalr   $t9
/* 0688 */ or     $a3, $zero, $zero
/* 068C */ lw     $gp, 0x28($sp)
/* 0690 */ addiu  $t2, $zero, 0x2
/* 0694 */ addiu  $t3, $zero, 0x4
/* 0698 */ lw     $t0, GOT_data($gp)
/* 069C */ lw     $t9, GOT_fontAddText($gp)
/* 06A0 */ addiu  $a0, $zero, 0x1
/* 06A4 */ lw     $t0, %lo(data_708)($t0)
/* 06A8 */ addiu  $a1, $zero, 0x13E
/* 06AC */ addiu  $a2, $zero, 0x193
/* 06B0 */ lw     $t1, 0x8($t0)
/* 06B4 */ lw     $a3, 0x7C($t1)
/* 06B8 */ sw     $t3, 0x14($sp)
/* 06BC */ jalr   $t9
/* 06C0 */ sw     $t2, 0x10($sp)
/* 06C4 */ b      .L724
/* 06C8 */ lw     $gp, 0x28($sp)
.L6CC:
/* 06CC */ lw     $t9, GOT_menuGetBounds($gp)
/* 06D0 */ addiu  $a1, $sp, 0x40
/* 06D4 */ addiu  $a2, $sp, 0x3C
/* 06D8 */ jalr   $t9
/* 06DC */ addiu  $a3, $sp, 0x38
/* 06E0 */ lw     $gp, 0x28($sp)
/* 06E4 */ lw     $t4, 0x3C($sp)
/* 06E8 */ lw     $t5, 0x38($sp)
/* 06EC */ lw     $t9, GOT_texDrawRectRows($gp)
/* 06F0 */ lw     $a1, GOT_bss($gp)
/* 06F4 */ addiu  $t6, $zero, 0xFF
/* 06F8 */ addiu  $t7, $zero, 0x2
/* 06FC */ sw     $t7, 0x1C($sp)
/* 0700 */ sw     $t6, 0x18($sp)
/* 0704 */ lw     $a0, 0x48($sp)
/* 0708 */ or     $a2, $zero, $zero
/* 070C */ or     $a3, $zero, $zero
/* 0710 */ sw     $t4, 0x10($sp)
/* 0714 */ sw     $t5, 0x14($sp)
/* 0718 */ jalr   $t9
/* 071C */ lw     $a1, %lo(bss_14)($a1)
/* 0720 */ lw     $gp, 0x28($sp)
.L724:
/* 0724 */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 0728 */ lw     $a0, 0x48($sp)
/* 072C */ lw     $t8, 0x0($t8)
/* 0730 */ lw     $t9, 0x0($t8)
/* 0734 */ lw     $t9, 0x10($t9)  # gDLL_picmenu[3]
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $gp, 0x28($sp)
/* 0744 */ lw     $v1, GOT_bss($gp)
/* 0748 */ addiu  $v1, $v1, %lo(bss_13)
/* 074C */ lb     $t0, 0x0($v1)
/* 0750 */ beqz   $t0, .L7E4
/* 0754 */ nop
/* 0758 */ lw     $t1, GOT_bss($gp)
/* 075C */ or     $a2, $zero, $zero
/* 0760 */ or     $a3, $zero, $zero
/* 0764 */ lb     $t1, %lo(bss_12)($t1)
/* 0768 */ addiu  $t7, $zero, 0x6E
/* 076C */ addiu  $t0, $zero, 0xFF
/* 0770 */ bnez   $t1, .L7C8
/* 0774 */ nop
/* 0778 */ lw     $v0, GOT_bss($gp)
/* 077C */ lw     $a1, GOT_bss($gp)
/* 0780 */ addiu  $t1, $zero, 0x2
/* 0784 */ lw     $v0, %lo(bss_0)($v0)
/* 0788 */ lw     $a0, 0x48($sp)
/* 078C */ lw     $a1, %lo(bss_14)($a1)
/* 0790 */ lbu    $t3, 0x1B($v0)
/* 0794 */ lbu    $t2, 0x1($v0)
/* 0798 */ sw     $t1, 0x1C($sp)
/* 079C */ andi   $t4, $t3, 0xF
/* 07A0 */ sll    $t5, $t4, 8
/* 07A4 */ or     $t6, $t2, $t5
/* 07A8 */ addiu  $t9, $t6, 0x6E
/* 07AC */ sw     $t9, 0x14($sp)
/* 07B0 */ lw     $t9, GOT_texDrawRectRows($gp)
/* 07B4 */ sw     $t6, 0x38($sp)
/* 07B8 */ sw     $t0, 0x18($sp)
/* 07BC */ jalr   $t9
/* 07C0 */ sw     $t7, 0x10($sp)
/* 07C4 */ lw     $gp, 0x28($sp)
.L7C8:
/* 07C8 */ lw     $t9, GOT_text($gp)
/* 07CC */ lw     $a0, 0x48($sp)
/* 07D0 */ addiu  $a1, $zero, 0xB3
/* 07D4 */ addiu  $t9, $t9, %lo(menuCharselectDrawName)
/* 07D8 */ jalr   $t9
/* 07DC */ addiu  $a2, $zero, 0x6E
/* 07E0 */ lw     $gp, 0x28($sp)
.L7E4:
/* 07E4 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 07E8 */ lw     $a0, 0x48($sp)
/* 07EC */ or     $a1, $zero, $zero
/* 07F0 */ or     $a2, $zero, $zero
/* 07F4 */ jalr   $t9
/* 07F8 */ addiu  $a3, $zero, 0x1
/* 07FC */ lw     $gp, 0x28($sp)
/* 0800 */ lw     $t3, GOT_bss($gp)
/* 0804 */ lw     $v1, GOT_bss($gp)
/* 0808 */ lw     $at, GOT_bss($gp)
/* 080C */ lb     $t3, %lo(bss_12)($t3)
/* 0810 */ addiu  $v1, $v1, %lo(bss_13)
/* 0814 */ addiu  $t4, $t3, -0x1
/* 0818 */ sll    $t2, $t4, 24
/* 081C */ sra    $t5, $t2, 24
/* 0820 */ bgez   $t5, .L830
/* 0824 */ sb     $t4, %lo(bss_12)($at)
/* 0828 */ lw     $at, GOT_bss($gp)
/* 082C */ sb     $zero, %lo(bss_12)($at)
.L830:
/* 0830 */ lb     $t6, 0x0($v1)
/* 0834 */ addiu  $t7, $t6, -0x1
/* 0838 */ sb     $t7, 0x0($v1)
/* 083C */ lb     $t8, 0x0($v1)
/* 0840 */ bgezl  $t8, .L850
/* 0844 */ lw     $ra, 0x2C($sp)
/* 0848 */ sb     $zero, 0x0($v1)
/* 084C */ lw     $ra, 0x2C($sp)
.L850:
/* 0850 */ addiu  $sp, $sp, 0x48
/* 0854 */ jr     $ra
/* 0858 */ nop

# Frees list, text and textures.
glabel menuCharselectFree
/* 085C */ lui    $gp, 0x0
/* 0860 */ ori    $gp, $gp, 0x0
/* 0864 */ nop
/* 0868 */ addiu  $sp, $sp, -0x20
/* 086C */ sw     $ra, 0x1C($sp)
/* 0870 */ sw     $gp, 0x18($sp)
/* 0874 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 0878 */ lw     $t6, 0x0($t6)
/* 087C */ lw     $t7, 0x0($t6)
/* 0880 */ lw     $t9, 0x8($t7)  # gDLL_picmenu[1]
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x18($sp)
/* 0890 */ lw     $t9, GOT_mmFree($gp)
/* 0894 */ lw     $a0, GOT_data($gp)
/* 0898 */ jalr   $t9
/* 089C */ lw     $a0, %lo(data_708)($a0)
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ lw     $t9, GOT_texFreeTexture($gp)
/* 08A8 */ lw     $a0, GOT_bss($gp)
/* 08AC */ jalr   $t9
/* 08B0 */ lw     $a0, %lo(bss_0)($a0)
/* 08B4 */ lw     $gp, 0x18($sp)
/* 08B8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 08BC */ lw     $a0, GOT_bss($gp)
/* 08C0 */ jalr   $t9
/* 08C4 */ lw     $a0, %lo(bss_14)($a0)
/* 08C8 */ lw     $gp, 0x18($sp)
/* 08CC */ lw     $ra, 0x1C($sp)
/* 08D0 */ addiu  $sp, $sp, 0x20
/* 08D4 */ jr     $ra
/* 08D8 */ nop

# Draws five fields and the letters typed.
glabel menuCharselectDrawName
/* 08DC */ lui    $gp, 0x0
/* 08E0 */ ori    $gp, $gp, 0x0
/* 08E4 */ nop
/* 08E8 */ addiu  $sp, $sp, -0x48
/* 08EC */ sw     $s5, 0x3C($sp)
/* 08F0 */ sw     $s3, 0x34($sp)
/* 08F4 */ or     $s3, $a0, $zero
/* 08F8 */ or     $s5, $a2, $zero
/* 08FC */ sw     $ra, 0x44($sp)
/* 0900 */ sw     $gp, 0x40($sp)
/* 0904 */ sw     $s4, 0x38($sp)
/* 0908 */ sw     $s2, 0x30($sp)
/* 090C */ sw     $s1, 0x2C($sp)
/* 0910 */ sw     $s0, 0x28($sp)
/* 0914 */ sw     $a1, 0x4C($sp)
/* 0918 */ lw     $s2, GOT_bss($gp)
/* 091C */ lw     $s4, GOT_bss($gp)
/* 0920 */ lw     $s0, 0x4C($sp)
/* 0924 */ or     $s1, $zero, $zero
/* 0928 */ addiu  $s2, $s2, %lo(bss_8)
/* 092C */ addiu  $s4, $s4, %lo(bss_0)
.L930:
/* 0930 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0934 */ addiu  $t6, $zero, 0xFF
/* 0938 */ sw     $t6, 0x18($sp)
/* 093C */ or     $a0, $s3, $zero
/* 0940 */ lw     $a1, 0x0($s4)
/* 0944 */ or     $a2, $s0, $zero
/* 0948 */ or     $a3, $s5, $zero
/* 094C */ sw     $zero, 0x10($sp)
/* 0950 */ sw     $zero, 0x14($sp)
/* 0954 */ jalr   $t9
/* 0958 */ sw     $zero, 0x1C($sp)
/* 095C */ addiu  $s1, $s1, 0x1
/* 0960 */ slti   $at, $s1, 0x5
/* 0964 */ lw     $gp, 0x40($sp)
/* 0968 */ bnez   $at, .L930
/* 096C */ addiu  $s0, $s0, 0x34
/* 0970 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0974 */ addiu  $a0, $zero, 0x1
/* 0978 */ addiu  $a1, $zero, 0x4
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ lw     $gp, 0x40($sp)
/* 0988 */ addiu  $t7, $zero, 0xFF
/* 098C */ sw     $t7, 0x14($sp)
/* 0990 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0994 */ addiu  $a0, $zero, 0x1
/* 0998 */ addiu  $a1, $zero, 0xFF
/* 099C */ addiu  $a2, $zero, 0xFF
/* 09A0 */ addiu  $a3, $zero, 0xFF
/* 09A4 */ jalr   $t9
/* 09A8 */ sw     $zero, 0x10($sp)
/* 09AC */ lw     $gp, 0x40($sp)
/* 09B0 */ lw     $s0, 0x4C($sp)
/* 09B4 */ or     $s1, $zero, $zero
/* 09B8 */ lw     $s4, GOT_bss($gp)
/* 09BC */ addiu  $s3, $s5, 0xC
/* 09C0 */ addiu  $s4, $s4, %lo(bss_4)
/* 09C4 */ lbu    $t8, 0x0($s4)
/* 09C8 */ blezl  $t8, .LA18
/* 09CC */ lw     $ra, 0x44($sp)
.L9D0:
/* 09D0 */ addiu  $t9, $zero, 0x2
/* 09D4 */ sw     $t9, 0x10($sp)
/* 09D8 */ lw     $t9, GOT_fontAddText($gp)
/* 09DC */ addiu  $t0, $zero, 0x4
/* 09E0 */ sw     $t0, 0x14($sp)
/* 09E4 */ addiu  $a0, $zero, 0x1
/* 09E8 */ addiu  $a1, $s0, 0x1E
/* 09EC */ or     $a2, $s3, $zero
/* 09F0 */ jalr   $t9
/* 09F4 */ or     $a3, $s2, $zero
/* 09F8 */ lbu    $t1, 0x0($s4)
/* 09FC */ addiu  $s1, $s1, 0x1
/* 0A00 */ lw     $gp, 0x40($sp)
/* 0A04 */ slt    $at, $s1, $t1
/* 0A08 */ addiu  $s0, $s0, 0x34
/* 0A0C */ bnez   $at, .L9D0
/* 0A10 */ addiu  $s2, $s2, 0x2
/* 0A14 */ lw     $ra, 0x44($sp)
.LA18:
/* 0A18 */ lw     $s0, 0x28($sp)
/* 0A1C */ lw     $s1, 0x2C($sp)
/* 0A20 */ lw     $s2, 0x30($sp)
/* 0A24 */ lw     $s3, 0x34($sp)
/* 0A28 */ lw     $s4, 0x38($sp)
/* 0A2C */ lw     $s5, 0x3C($sp)
/* 0A30 */ jr     $ra
/* 0A34 */ addiu  $sp, $sp, 0x48
/* 0A38 */ nop
/* 0A3C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x004D00C2
    .word 0x003C004D
    .word 0x00B60000
    .word 0x00000316
    .word 0x00340002
    .word 0x0504FF09
    .word 0x0801FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000C2
    .word 0x003C0000
    .word 0x00B60000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504FF0A
    .word 0x0002FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000C2
    .word 0x003C0000
    .word 0x00B60000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504FF0B
    .word 0x0103FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000C2
    .word 0x003C0000
    .word 0x00B60000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504FF0C
    .word 0x0204FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000C2
    .word 0x003C0000
    .word 0x00B60000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504FF0D
    .word 0x0305FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000C2
    .word 0x003C0000
    .word 0x00B60000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504FF0E
    .word 0x0406FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000C2
    .word 0x003C0000
    .word 0x00B60000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504FF0F
    .word 0x0507FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000C2
    .word 0x003C0000
    .word 0x00B60000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504FF10
    .word 0x0608FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000C2
    .word 0x003C0000
    .word 0x00B60000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504FF10
    .word 0x0700FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x005C00F8
    .word 0x003C005C
    .word 0x00EC0000
    .word 0x00000316
    .word 0x00340002
    .word 0x05040011
    .word 0x100AFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000F8
    .word 0x003C0000
    .word 0x00EC0000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040112
    .word 0x090BFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000F8
    .word 0x003C0000
    .word 0x00EC0000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040213
    .word 0x0A0CFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000F8
    .word 0x003C0000
    .word 0x00EC0000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040314
    .word 0x0B0DFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000F8
    .word 0x003B0000
    .word 0x00EC0000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040415
    .word 0x0C0EFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000F8
    .word 0x003C0000
    .word 0x00EC0000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040516
    .word 0x0D0FFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000F8
    .word 0x003C0000
    .word 0x00EC0000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040617
    .word 0x0E10FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000000F8
    .word 0x003C0000
    .word 0x00EC0000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040718
    .word 0x0F09FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x004D012E
    .word 0x003C004D
    .word 0x01220000
    .word 0x00000316
    .word 0x00340002
    .word 0x0504091A
    .word 0x1912FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000012E
    .word 0x003C0000
    .word 0x01220000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040A1A
    .word 0x1113FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000012E
    .word 0x003C0000
    .word 0x01220000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040B1A
    .word 0x1214FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000012E
    .word 0x003C0000
    .word 0x01220000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040C1B
    .word 0x1315FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000012E
    .word 0x003C0000
    .word 0x01220000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040D1C
    .word 0x1416FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000012E
    .word 0x003C0000
    .word 0x01220000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040E1C
    .word 0x1517FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000012E
    .word 0x003C0000
    .word 0x01220000
    .word 0x00000316
    .word 0x0034000A
    .word 0x05040F1D
    .word 0x1618FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000012E
    .word 0x003C0000
    .word 0x01220000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504101D
    .word 0x1719FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000012E
    .word 0x003C0000
    .word 0x01220000
    .word 0x00000316
    .word 0x0034000A
    .word 0x0504101D
    .word 0x1811FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A60164
    .word 0x003C00A6
    .word 0x01580000
    .word 0x00000316
    .word 0x00340002
    .word 0x050413FF
    .word 0x1D1BFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000164
    .word 0x003C0000
    .word 0x01580000
    .word 0x00000316
    .word 0x0034000A
    .word 0x050414FF
    .word 0x1A1CFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000164
    .word 0x00000000
    .word 0x01580000
    .word 0xFFFFFFFF
    .word 0x0000001E
    .word 0x050415FF
    .word 0x1B1DFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000164
    .word 0x00000000
    .word 0x01580000
    .word 0xFFFFFFFF
    .word 0x0000001E
    .word 0x050417FF
    .word 0x1C1AFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_708:
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0xA
bss_12: .space 0x1
bss_13: .space 0x1
bss_14: .space 0xC
