# DLL 66 (id 0x42): menu_pause (pause screens; prints a play time)
# text 0xD90, rodata 0x30, data 0x90, bss 0x30
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_pause_ctor
dll_dtor   menu_pause_dtor
dll_export menuPauseUpdate  # 0
dll_export menuPauseEmptyExport1  # 1
dll_export menuPauseDraw  # 2
dll_header_end

dll_got
got_import func_8003CD7C, 0x10
got_import gDLL_gametext, 0x14
got_import fontLoad, 0x18
got_import gDLL_picmenu, 0x1C
got_import texFree, 0x20
got_import mmFree, 0x24
got_import fontUnload, 0x28
got_import gDLL_amsfx, 0x2C
got_import menuRequest, 0x30
got_import func_8001442C, 0x34
got_import joyMaskButtons, 0x38
got_import gDLL_gameplay, 0x3C
got_import D_8008C958, 0x40
got_import D_8008C950, 0x44
got_import camGetViewArea, 0x48
got_import dlSetCombine, 0x4C
got_import dlSetOtherMode, 0x50
got_import dlSetPrimColour, 0x54
got_import D_80092A90, 0x58
got_import viGetSize, 0x5C
got_import fontSetWindowCoords, 0x60
got_import fontClearWindow, 0x64
got_import fontSetWindowTextColour, 0x68
got_import fontSetWindowFont, 0x6C
got_import fontAddText, 0x70
got_import func_8003825C, 0x74
got_import gDLL_tasktext, 0x78
got_import func_8005F6DC, 0x7C
got_import gDLL_newday, 0x80
got_import fontDrawWindow, 0x84
dll_gp_relocs
    .word menu_pause_ctor
    .word menu_pause_dtor
    .word menuPauseUpdate
    .word menuPauseDraw
dll_data_relocs
dll_got_end

dll_text

glabel menu_pause_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x40
/* 0010 */ sw     $ra, 0x3C($sp)
/* 0014 */ sw     $gp, 0x38($sp)
/* 0018 */ sw     $a0, 0x40($sp)
/* 001C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0020 */ addiu  $a0, $zero, 0x31E
/* 0024 */ jalr   $t9
/* 0028 */ nop
/* 002C */ lw     $gp, 0x38($sp)
/* 0030 */ addiu  $a0, $zero, 0x310
/* 0034 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ jalr   $t9
/* 0040 */ sw     $v0, %lo(bss_4)($at)
/* 0044 */ lw     $gp, 0x38($sp)
/* 0048 */ addiu  $a0, $zero, 0x31F
/* 004C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0050 */ lw     $at, GOT_bss($gp)
/* 0054 */ jalr   $t9
/* 0058 */ sw     $v0, %lo(bss_8)($at)
/* 005C */ lw     $gp, 0x38($sp)
/* 0060 */ or     $a0, $zero, $zero
/* 0064 */ lw     $t6, GOT_gDLL_gametext($gp)
/* 0068 */ lw     $at, GOT_bss($gp)
/* 006C */ lw     $t6, 0x0($t6)
/* 0070 */ sw     $v0, %lo(bss_C)($at)
/* 0074 */ lw     $t7, 0x0($t6)
/* 0078 */ lw     $t9, 0x14($t7)  # gDLL_gametext[4]
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x38($sp)
/* 0088 */ or     $a0, $zero, $zero
/* 008C */ lw     $a1, GOT_bss($gp)
/* 0090 */ lw     $a2, GOT_data($gp)
/* 0094 */ addiu  $a1, $a1, %lo(bss_0)
/* 0098 */ sw     $v0, 0x0($a1)
/* 009C */ lw     $t8, 0x8($v0)
/* 00A0 */ addiu  $a2, $a2, %lo(data_0)
/* 00A4 */ lw     $t0, 0x0($t8)
/* 00A8 */ sw     $t0, 0x0($a2)
/* 00AC */ lw     $t1, 0x8($v0)
/* 00B0 */ lw     $t2, 0x4($t1)
/* 00B4 */ sw     $t2, 0x3C($a2)
/* 00B8 */ lw     $t9, GOT_fontLoad($gp)
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $gp, 0x38($sp)
/* 00C8 */ addiu  $t3, $zero, 0x5B
/* 00CC */ addiu  $t4, $zero, 0x45
/* 00D0 */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 00D4 */ addiu  $t5, $zero, 0x30
/* 00D8 */ addiu  $t6, $zero, 0xFF
/* 00DC */ lw     $t8, 0x0($t8)
/* 00E0 */ addiu  $t7, $zero, 0xD7
/* 00E4 */ addiu  $t9, $zero, 0x3D
/* 00E8 */ sw     $t9, 0x2C($sp)
/* 00EC */ sw     $t7, 0x28($sp)
/* 00F0 */ sw     $t6, 0x24($sp)
/* 00F4 */ sw     $t5, 0x20($sp)
/* 00F8 */ sw     $t4, 0x1C($sp)
/* 00FC */ sw     $t3, 0x18($sp)
/* 0100 */ sw     $zero, 0x10($sp)
/* 0104 */ sw     $zero, 0x14($sp)
/* 0108 */ lw     $t0, 0x0($t8)
/* 010C */ lw     $a0, GOT_data($gp)
/* 0110 */ lw     $a3, GOT_data($gp)
/* 0114 */ lw     $t9, 0x4($t0)  # gDLL_picmenu[0]
/* 0118 */ addiu  $a1, $zero, 0x2
/* 011C */ or     $a2, $zero, $zero
/* 0120 */ addiu  $a0, $a0, %lo(data_0)
/* 0124 */ jalr   $t9
/* 0128 */ addiu  $a3, $a3, %lo(data_78)
/* 012C */ lw     $gp, 0x38($sp)
/* 0130 */ lw     $ra, 0x3C($sp)
/* 0134 */ lw     $at, GOT_bss($gp)
/* 0138 */ sh     $zero, %lo(bss_2C)($at)
/* 013C */ lw     $at, GOT_bss($gp)
/* 0140 */ sb     $zero, %lo(bss_2A)($at)
/* 0144 */ jr     $ra
/* 0148 */ addiu  $sp, $sp, 0x40

glabel menu_pause_dtor
/* 014C */ lui    $gp, 0x0
/* 0150 */ ori    $gp, $gp, 0x0
/* 0154 */ nop
/* 0158 */ addiu  $sp, $sp, -0x20
/* 015C */ sw     $ra, 0x1C($sp)
/* 0160 */ sw     $gp, 0x18($sp)
/* 0164 */ sw     $a0, 0x20($sp)
/* 0168 */ lw     $t9, GOT_texFree($gp)
/* 016C */ lw     $a0, GOT_bss($gp)
/* 0170 */ jalr   $t9
/* 0174 */ lw     $a0, %lo(bss_4)($a0)
/* 0178 */ lw     $gp, 0x18($sp)
/* 017C */ lw     $t9, GOT_texFree($gp)
/* 0180 */ lw     $a0, GOT_bss($gp)
/* 0184 */ jalr   $t9
/* 0188 */ lw     $a0, %lo(bss_8)($a0)
/* 018C */ lw     $gp, 0x18($sp)
/* 0190 */ lw     $t9, GOT_texFree($gp)
/* 0194 */ lw     $a0, GOT_bss($gp)
/* 0198 */ jalr   $t9
/* 019C */ lw     $a0, %lo(bss_C)($a0)
/* 01A0 */ lw     $gp, 0x18($sp)
/* 01A4 */ lw     $t9, GOT_mmFree($gp)
/* 01A8 */ lw     $a0, GOT_bss($gp)
/* 01AC */ jalr   $t9
/* 01B0 */ lw     $a0, %lo(bss_0)($a0)
/* 01B4 */ lw     $gp, 0x18($sp)
/* 01B8 */ or     $a0, $zero, $zero
/* 01BC */ lw     $t9, GOT_fontUnload($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x18($sp)
/* 01CC */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 01D0 */ lw     $t6, 0x0($t6)
/* 01D4 */ lw     $t7, 0x0($t6)
/* 01D8 */ lw     $t9, 0x8($t7)  # gDLL_picmenu[1]
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lw     $gp, 0x18($sp)
/* 01E8 */ lw     $ra, 0x1C($sp)
/* 01EC */ addiu  $sp, $sp, 0x20
/* 01F0 */ jr     $ra
/* 01F4 */ nop

# Per frame: go on, or save the game with a wait of 120 frames.
# export 0
glabel menuPauseUpdate
/* 01F8 */ lui    $gp, 0x0
/* 01FC */ ori    $gp, $gp, 0x0
/* 0200 */ nop
/* 0204 */ addiu  $sp, $sp, -0x38
/* 0208 */ sw     $ra, 0x2C($sp)
/* 020C */ sw     $gp, 0x28($sp)
/* 0210 */ lw     $v0, GOT_bss($gp)
/* 0214 */ addiu  $at, $zero, 0x1
/* 0218 */ lbu    $v0, %lo(bss_2A)($v0)
/* 021C */ bnez   $v0, .L3D4
/* 0220 */ nop
/* 0224 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 0228 */ lw     $t6, 0x0($t6)
/* 022C */ lw     $t7, 0x0($t6)
/* 0230 */ lw     $t9, 0xC($t7)  # gDLL_picmenu[2]
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $gp, 0x28($sp)
/* 0240 */ sw     $v0, 0x34($sp)
/* 0244 */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 0248 */ lw     $t8, 0x0($t8)
/* 024C */ lw     $t0, 0x0($t8)
/* 0250 */ lw     $t9, 0x14($t0)  # gDLL_picmenu[4]
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $v1, 0x34($sp)
/* 0260 */ addiu  $at, $zero, 0x1
/* 0264 */ lw     $gp, 0x28($sp)
/* 0268 */ bne    $v1, $at, .L38C
/* 026C */ nop
/* 0270 */ bnez   $v0, .L2F0
/* 0274 */ nop
/* 0278 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 027C */ sw     $zero, 0x10($sp)
/* 0280 */ sw     $zero, 0x14($sp)
/* 0284 */ lw     $t1, 0x0($t1)
/* 0288 */ sw     $zero, 0x18($sp)
/* 028C */ or     $a0, $zero, $zero
/* 0290 */ lw     $t2, 0x0($t1)
/* 0294 */ addiu  $a1, $zero, 0xB73
/* 0298 */ addiu  $a2, $zero, 0x7F
/* 029C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 02A0 */ or     $a3, $zero, $zero
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ addiu  $a0, $zero, 0x1
/* 02B4 */ lw     $t9, GOT_menuRequest($gp)
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lw     $gp, 0x28($sp)
/* 02C4 */ lw     $t9, GOT_func_8001442C($gp)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x28($sp)
/* 02D4 */ or     $a0, $zero, $zero
/* 02D8 */ ori    $a1, $zero, 0xC000
/* 02DC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ b      .L4D8
/* 02EC */ lw     $gp, 0x28($sp)
.L2F0:
/* 02F0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 02F4 */ sw     $zero, 0x10($sp)
/* 02F8 */ sw     $zero, 0x14($sp)
/* 02FC */ lw     $t3, 0x0($t3)
/* 0300 */ sw     $zero, 0x18($sp)
/* 0304 */ or     $a0, $zero, $zero
/* 0308 */ lw     $t4, 0x0($t3)
/* 030C */ addiu  $a1, $zero, 0xB72
/* 0310 */ addiu  $a2, $zero, 0x7F
/* 0314 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0318 */ or     $a3, $zero, $zero
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ addiu  $t5, $zero, 0x1
/* 032C */ lw     $a1, GOT_bss($gp)
/* 0330 */ lw     $at, GOT_bss($gp)
/* 0334 */ lw     $v1, GOT_data($gp)
/* 0338 */ lw     $v0, GOT_data($gp)
/* 033C */ addiu  $a1, $a1, %lo(bss_2B)
/* 0340 */ sb     $zero, 0x0($a1)
/* 0344 */ sb     $t5, %lo(bss_2A)($at)
/* 0348 */ addiu  $v1, $v1, %lo(data_0)
/* 034C */ addiu  $v0, $v0, %lo(data_78)
.L350:
/* 0350 */ lhu    $t6, 0x16($v1)
/* 0354 */ addiu  $v1, $v1, 0x3C
/* 0358 */ ori    $t7, $t6, 0x1000
/* 035C */ bne    $v1, $v0, .L350
/* 0360 */ sh     $t7, -0x26($v1)
/* 0364 */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 0368 */ lw     $a0, GOT_data($gp)
/* 036C */ lw     $t8, 0x0($t8)
/* 0370 */ addiu  $a0, $a0, %lo(data_0)
/* 0374 */ lw     $t0, 0x0($t8)
/* 0378 */ lw     $t9, 0x2C($t0)  # gDLL_picmenu[10]
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ b      .L4D8
/* 0388 */ lw     $gp, 0x28($sp)
.L38C:
/* 038C */ bnez   $v1, .L4D8
/* 0390 */ nop
/* 0394 */ lw     $t9, GOT_menuRequest($gp)
/* 0398 */ addiu  $a0, $zero, 0x1
/* 039C */ jalr   $t9
/* 03A0 */ nop
/* 03A4 */ lw     $gp, 0x28($sp)
/* 03A8 */ lw     $t9, GOT_func_8001442C($gp)
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ lw     $gp, 0x28($sp)
/* 03B8 */ or     $a0, $zero, $zero
/* 03BC */ ori    $a1, $zero, 0xC000
/* 03C0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 03C4 */ jalr   $t9
/* 03C8 */ nop
/* 03CC */ b      .L4D8
/* 03D0 */ lw     $gp, 0x28($sp)
.L3D4:
/* 03D4 */ bne    $v0, $at, .L4D8
/* 03D8 */ nop
/* 03DC */ lw     $a1, GOT_bss($gp)
/* 03E0 */ addiu  $a1, $a1, %lo(bss_2B)
/* 03E4 */ lb     $v0, 0x0($a1)
/* 03E8 */ bnel   $v0, $zero, .L41C
/* 03EC */ mtc1   $v0, $f4
/* 03F0 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 03F4 */ lw     $t1, 0x0($t1)
/* 03F8 */ lw     $t2, 0x0($t1)
/* 03FC */ lw     $t9, 0x14($t2)  # gDLL_gameplay[4]
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lw     $gp, 0x28($sp)
/* 040C */ lw     $a1, GOT_bss($gp)
/* 0410 */ addiu  $a1, $a1, %lo(bss_2B)
/* 0414 */ lb     $v0, 0x0($a1)
/* 0418 */ mtc1   $v0, $f4
.L41C:
/* 041C */ lw     $at, GOT_D_8008C958($gp)
/* 0420 */ addiu  $v0, $zero, -0x1001
/* 0424 */ cvt.s.w $f6, $f4
/* 0428 */ lwc1   $f8, 0x0($at)
/* 042C */ lui    $at, 0x42F0
/* 0430 */ add.s  $f10, $f6, $f8
/* 0434 */ mtc1   $at, $f6
/* 0438 */ trunc.w.s $f16, $f10
/* 043C */ mfc1   $t4, $f16
/* 0440 */ nop
/* 0444 */ sb     $t4, 0x0($a1)
/* 0448 */ lb     $t5, 0x0($a1)
/* 044C */ mtc1   $t5, $f18
/* 0450 */ nop
/* 0454 */ cvt.s.w $f4, $f18
/* 0458 */ c.le.s $f6, $f4
/* 045C */ nop
/* 0460 */ bc1f   .L4D8
/* 0464 */ nop
/* 0468 */ lw     $at, GOT_bss($gp)
/* 046C */ lw     $v1, GOT_data($gp)
/* 0470 */ lw     $a0, GOT_data($gp)
/* 0474 */ sb     $zero, %lo(bss_2A)($at)
/* 0478 */ addiu  $v1, $v1, %lo(data_0)
/* 047C */ addiu  $a0, $a0, %lo(data_78)
.L480:
/* 0480 */ lhu    $t6, 0x16($v1)
/* 0484 */ addiu  $v1, $v1, 0x3C
/* 0488 */ and    $t7, $t6, $v0
/* 048C */ bne    $v1, $a0, .L480
/* 0490 */ sh     $t7, -0x26($v1)
/* 0494 */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 0498 */ lw     $a0, GOT_data($gp)
/* 049C */ lw     $t8, 0x0($t8)
/* 04A0 */ addiu  $a0, $a0, %lo(data_0)
/* 04A4 */ lw     $t0, 0x0($t8)
/* 04A8 */ lw     $t9, 0x2C($t0)  # gDLL_picmenu[10]
/* 04AC */ jalr   $t9
/* 04B0 */ nop
/* 04B4 */ lw     $gp, 0x28($sp)
/* 04B8 */ or     $a0, $zero, $zero
/* 04BC */ lw     $t1, GOT_gDLL_picmenu($gp)
/* 04C0 */ lw     $t1, 0x0($t1)
/* 04C4 */ lw     $t2, 0x0($t1)
/* 04C8 */ lw     $t9, 0x18($t2)  # gDLL_picmenu[5]
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x28($sp)
.L4D8:
/* 04D8 */ lw     $v0, GOT_bss($gp)
/* 04DC */ lw     $t4, GOT_D_8008C950($gp)
/* 04E0 */ addiu  $t8, $zero, 0x8C
/* 04E4 */ addiu  $v0, $v0, %lo(bss_2C)
/* 04E8 */ lbu    $t4, 0x0($t4)
/* 04EC */ lh     $t3, 0x0($v0)
/* 04F0 */ sll    $t5, $t4, 3
/* 04F4 */ addu   $t6, $t3, $t5
/* 04F8 */ sh     $t6, 0x0($v0)
/* 04FC */ lh     $t7, 0x0($v0)
/* 0500 */ slti   $at, $t7, 0x8D
/* 0504 */ bnel   $at, $zero, .L514
/* 0508 */ or     $v0, $zero, $zero
/* 050C */ sh     $t8, 0x0($v0)
/* 0510 */ or     $v0, $zero, $zero
.L514:
/* 0514 */ lw     $ra, 0x2C($sp)
/* 0518 */ addiu  $sp, $sp, 0x38
/* 051C */ jr     $ra
/* 0520 */ nop

# does nothing
# export 1
glabel menuPauseEmptyExport1
/* 0524 */ jr     $ra
/* 0528 */ nop

# Darkens the view and draws the list, percent done and play time.
# export 2
glabel menuPauseDraw
/* 052C */ lui    $gp, 0x0
/* 0530 */ ori    $gp, $gp, 0x0
/* 0534 */ nop
/* 0538 */ addiu  $sp, $sp, -0x78
/* 053C */ sw     $ra, 0x2C($sp)
/* 0540 */ sw     $gp, 0x28($sp)
/* 0544 */ sw     $a0, 0x78($sp)
/* 0548 */ sw     $a1, 0x7C($sp)
/* 054C */ sw     $a2, 0x80($sp)
/* 0550 */ lw     $t9, GOT_camGetViewArea($gp)
/* 0554 */ addiu  $a0, $sp, 0x74
/* 0558 */ addiu  $a1, $sp, 0x70
/* 055C */ addiu  $a2, $sp, 0x6C
/* 0560 */ jalr   $t9
/* 0564 */ addiu  $a3, $sp, 0x68
/* 0568 */ lw     $gp, 0x28($sp)
/* 056C */ lw     $a0, 0x78($sp)
/* 0570 */ lw     $v0, 0x0($a0)
/* 0574 */ lui    $t6, 0xFCFF
/* 0578 */ lui    $t7, 0xFFFD
/* 057C */ ori    $t7, $t7, 0xF6FB
/* 0580 */ ori    $t6, $t6, 0xFFFF
/* 0584 */ sw     $t6, 0x0($v0)
/* 0588 */ sw     $t7, 0x4($v0)
/* 058C */ lw     $t9, GOT_dlSetCombine($gp)
/* 0590 */ jalr   $t9
/* 0594 */ nop
/* 0598 */ lw     $gp, 0x28($sp)
/* 059C */ lw     $a0, 0x78($sp)
/* 05A0 */ lw     $v0, 0x0($a0)
/* 05A4 */ lui    $t8, 0xEF00
/* 05A8 */ lui    $t9, 0x50
/* 05AC */ ori    $t9, $t9, 0x4340
/* 05B0 */ ori    $t8, $t8, 0x2C00
/* 05B4 */ sw     $t8, 0x0($v0)
/* 05B8 */ sw     $t9, 0x4($v0)
/* 05BC */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ lw     $gp, 0x28($sp)
/* 05CC */ lw     $a0, 0x78($sp)
/* 05D0 */ or     $a1, $zero, $zero
/* 05D4 */ lw     $t0, GOT_bss($gp)
/* 05D8 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 05DC */ or     $a2, $zero, $zero
/* 05E0 */ lh     $t0, %lo(bss_2C)($t0)
/* 05E4 */ or     $a3, $zero, $zero
/* 05E8 */ jalr   $t9
/* 05EC */ sw     $t0, 0x10($sp)
/* 05F0 */ lw     $gp, 0x28($sp)
/* 05F4 */ lw     $a0, 0x78($sp)
/* 05F8 */ lw     $v0, 0x0($a0)
/* 05FC */ lui    $at, 0xF600
/* 0600 */ addiu  $t1, $v0, 0x8
/* 0604 */ sw     $t1, 0x0($a0)
/* 0608 */ lw     $t2, 0x6C($sp)
/* 060C */ lw     $t6, 0x68($sp)
/* 0610 */ andi   $t3, $t2, 0x3FF
/* 0614 */ sll    $t4, $t3, 14
/* 0618 */ andi   $t7, $t6, 0x3FF
/* 061C */ sll    $t8, $t7, 2
/* 0620 */ or     $t5, $t4, $at
/* 0624 */ or     $t9, $t5, $t8
/* 0628 */ sw     $t9, 0x0($v0)
/* 062C */ lw     $t3, 0x70($sp)
/* 0630 */ lw     $t0, 0x74($sp)
/* 0634 */ andi   $t4, $t3, 0x3FF
/* 0638 */ andi   $t1, $t0, 0x3FF
/* 063C */ sll    $t2, $t1, 14
/* 0640 */ sll    $t6, $t4, 2
/* 0644 */ or     $t7, $t2, $t6
/* 0648 */ sw     $t7, 0x4($v0)
/* 064C */ lw     $t8, GOT_D_80092A90($gp)
/* 0650 */ addiu  $t5, $zero, 0x1
/* 0654 */ lw     $t8, 0x0($t8)
/* 0658 */ sb     $t5, 0x28($t8)
/* 065C */ lw     $t9, GOT_viGetSize($gp)
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x28($sp)
/* 066C */ sw     $v0, 0x44($sp)
/* 0670 */ lw     $t9, GOT_viGetSize($gp)
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $a3, 0x44($sp)
/* 0680 */ lw     $gp, 0x28($sp)
/* 0684 */ srl    $t0, $v0, 16
/* 0688 */ andi   $t9, $a3, 0xFFFF
/* 068C */ or     $a3, $t9, $zero
/* 0690 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0694 */ sw     $t0, 0x10($sp)
/* 0698 */ addiu  $a0, $zero, 0x1
/* 069C */ or     $a1, $zero, $zero
/* 06A0 */ jalr   $t9
/* 06A4 */ or     $a2, $zero, $zero
/* 06A8 */ lw     $gp, 0x28($sp)
/* 06AC */ addiu  $a0, $zero, 0x1
/* 06B0 */ lw     $t9, GOT_fontClearWindow($gp)
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ lw     $gp, 0x28($sp)
/* 06C0 */ lui    $at, 0x430C
/* 06C4 */ mtc1   $at, $f8
/* 06C8 */ lw     $t1, GOT_bss($gp)
/* 06CC */ lui    $at, 0x437F
/* 06D0 */ mtc1   $at, $f16
/* 06D4 */ lh     $t1, %lo(bss_2C)($t1)
/* 06D8 */ addiu  $a0, $zero, 0x1
/* 06DC */ lui    $at, 0x4F00
/* 06E0 */ mtc1   $t1, $f4
/* 06E4 */ nop
/* 06E8 */ cvt.s.w $f6, $f4
/* 06EC */ div.s  $f10, $f6, $f8
/* 06F0 */ mul.s  $f0, $f10, $f16
/* 06F4 */ cfc1   $t3, $31
/* 06F8 */ ctc1   $a0, $31
/* 06FC */ nop
/* 0700 */ cvt.w.s $f18, $f0
/* 0704 */ cfc1   $a0, $31
/* 0708 */ nop
/* 070C */ andi   $a0, $a0, 0x78
/* 0710 */ beql   $a0, $zero, .L760
/* 0714 */ mfc1   $a0, $f18
/* 0718 */ mtc1   $at, $f18
/* 071C */ addiu  $a0, $zero, 0x1
/* 0720 */ sub.s  $f18, $f0, $f18
/* 0724 */ ctc1   $a0, $31
/* 0728 */ nop
/* 072C */ cvt.w.s $f18, $f18
/* 0730 */ cfc1   $a0, $31
/* 0734 */ nop
/* 0738 */ andi   $a0, $a0, 0x78
/* 073C */ bnez   $a0, .L754
/* 0740 */ nop
/* 0744 */ mfc1   $a0, $f18
/* 0748 */ lui    $at, 0x8000
/* 074C */ b      .L76C
/* 0750 */ or     $a0, $a0, $at
.L754:
/* 0754 */ b      .L76C
/* 0758 */ addiu  $a0, $zero, -0x1
/* 075C */ mfc1   $a0, $f18
.L760:
/* 0760 */ nop
/* 0764 */ bltz   $a0, .L754
/* 0768 */ nop
.L76C:
/* 076C */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 0770 */ andi   $t4, $a0, 0xFF
/* 0774 */ sw     $t4, 0x3C($sp)
/* 0778 */ lw     $t2, 0x0($t2)
/* 077C */ swc1   $f0, 0x5C($sp)
/* 0780 */ ctc1   $t3, $31
/* 0784 */ lw     $t6, 0x0($t2)
/* 0788 */ or     $a0, $t4, $zero
/* 078C */ lw     $t9, 0x30($t6)  # gDLL_picmenu[11]
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ lw     $gp, 0x28($sp)
/* 079C */ lw     $a0, 0x78($sp)
/* 07A0 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 07A4 */ lw     $t7, 0x0($t7)
/* 07A8 */ lw     $t5, 0x0($t7)
/* 07AC */ lw     $t9, 0x10($t5)  # gDLL_picmenu[3]
/* 07B0 */ jalr   $t9
/* 07B4 */ nop
/* 07B8 */ lwc1   $f4, 0x5C($sp)
/* 07BC */ lw     $gp, 0x28($sp)
/* 07C0 */ addiu  $t8, $zero, 0xFF
/* 07C4 */ trunc.w.s $f6, $f4
/* 07C8 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 07CC */ sw     $t8, 0x10($sp)
/* 07D0 */ addiu  $a0, $zero, 0x1
/* 07D4 */ mfc1   $v0, $f6
/* 07D8 */ addiu  $a1, $zero, 0xB7
/* 07DC */ addiu  $a2, $zero, 0x8B
/* 07E0 */ addiu  $a3, $zero, 0x61
/* 07E4 */ sw     $v0, 0x14($sp)
/* 07E8 */ jalr   $t9
/* 07EC */ sw     $v0, 0x38($sp)
/* 07F0 */ lw     $gp, 0x28($sp)
/* 07F4 */ addiu  $a0, $zero, 0x1
/* 07F8 */ or     $a1, $zero, $zero
/* 07FC */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0800 */ jalr   $t9
/* 0804 */ nop
/* 0808 */ lw     $gp, 0x28($sp)
/* 080C */ addiu  $at, $zero, 0x1
/* 0810 */ lw     $a0, 0x78($sp)
/* 0814 */ lw     $t1, GOT_bss($gp)
/* 0818 */ addiu  $a2, $zero, 0x2C
/* 081C */ addiu  $a3, $zero, 0x88
/* 0820 */ lbu    $t1, %lo(bss_2A)($t1)
/* 0824 */ bne    $t1, $at, .L8EC
/* 0828 */ nop
/* 082C */ lw     $t3, GOT_bss($gp)
/* 0830 */ lw     $t9, GOT_fontAddText($gp)
/* 0834 */ addiu  $t2, $zero, 0x1
/* 0838 */ lw     $t3, %lo(bss_0)($t3)
/* 083C */ addiu  $t6, $zero, 0x4
/* 0840 */ addiu  $a0, $zero, 0x1
/* 0844 */ lw     $t4, 0x8($t3)
/* 0848 */ addiu  $a1, $zero, 0xA0
/* 084C */ addiu  $a2, $zero, 0x73
/* 0850 */ lw     $a3, 0x10($t4)
/* 0854 */ sw     $t6, 0x14($sp)
/* 0858 */ jalr   $t9
/* 085C */ sw     $t2, 0x10($sp)
/* 0860 */ lw     $t5, 0x3C($sp)
/* 0864 */ lw     $gp, 0x28($sp)
/* 0868 */ addiu  $t7, $zero, 0xFF
/* 086C */ sll    $t9, $t5, 2
/* 0870 */ addu   $t9, $t9, $t5
/* 0874 */ sll    $t9, $t9, 2
/* 0878 */ subu   $t9, $t9, $t5
/* 087C */ sll    $t9, $t9, 2
/* 0880 */ subu   $t9, $t9, $t5
/* 0884 */ sll    $t9, $t9, 1
/* 0888 */ sra    $t8, $t9, 8
/* 088C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0890 */ sw     $t8, 0x14($sp)
/* 0894 */ sw     $t7, 0x10($sp)
/* 0898 */ addiu  $a0, $zero, 0x1
/* 089C */ or     $a1, $zero, $zero
/* 08A0 */ or     $a2, $zero, $zero
/* 08A4 */ jalr   $t9
/* 08A8 */ or     $a3, $zero, $zero
/* 08AC */ lw     $gp, 0x28($sp)
/* 08B0 */ addiu  $t3, $zero, 0x1
/* 08B4 */ addiu  $t4, $zero, 0x4
/* 08B8 */ lw     $t0, GOT_bss($gp)
/* 08BC */ lw     $t9, GOT_fontAddText($gp)
/* 08C0 */ addiu  $a0, $zero, 0x1
/* 08C4 */ lw     $t0, %lo(bss_0)($t0)
/* 08C8 */ addiu  $a1, $zero, 0x9F
/* 08CC */ addiu  $a2, $zero, 0x72
/* 08D0 */ lw     $t1, 0x8($t0)
/* 08D4 */ lw     $a3, 0x10($t1)
/* 08D8 */ sw     $t4, 0x14($sp)
/* 08DC */ jalr   $t9
/* 08E0 */ sw     $t3, 0x10($sp)
/* 08E4 */ b      .LD64
/* 08E8 */ lw     $gp, 0x28($sp)
.L8EC:
/* 08EC */ lw     $t9, GOT_func_8003825C($gp)
/* 08F0 */ lw     $a1, GOT_bss($gp)
/* 08F4 */ lw     $t2, 0x38($sp)
/* 08F8 */ sw     $zero, 0x10($sp)
/* 08FC */ sw     $zero, 0x14($sp)
/* 0900 */ sw     $zero, 0x1C($sp)
/* 0904 */ lw     $a1, %lo(bss_4)($a1)
/* 0908 */ jalr   $t9
/* 090C */ sw     $t2, 0x18($sp)
/* 0910 */ lw     $gp, 0x28($sp)
/* 0914 */ lw     $t6, 0x38($sp)
/* 0918 */ lw     $a0, 0x78($sp)
/* 091C */ lw     $t9, GOT_func_8003825C($gp)
/* 0920 */ lw     $a1, GOT_bss($gp)
/* 0924 */ addiu  $a2, $zero, 0x7F
/* 0928 */ addiu  $a3, $zero, 0xA2
/* 092C */ sw     $zero, 0x10($sp)
/* 0930 */ sw     $zero, 0x14($sp)
/* 0934 */ sw     $zero, 0x1C($sp)
/* 0938 */ sw     $t6, 0x18($sp)
/* 093C */ jalr   $t9
/* 0940 */ lw     $a1, %lo(bss_8)($a1)
/* 0944 */ lw     $gp, 0x28($sp)
/* 0948 */ lw     $t7, 0x38($sp)
/* 094C */ lw     $a0, 0x78($sp)
/* 0950 */ lw     $t9, GOT_func_8003825C($gp)
/* 0954 */ lw     $a1, GOT_bss($gp)
/* 0958 */ addiu  $a2, $zero, 0xD8
/* 095C */ addiu  $a3, $zero, 0x89
/* 0960 */ sw     $zero, 0x10($sp)
/* 0964 */ sw     $zero, 0x14($sp)
/* 0968 */ sw     $zero, 0x1C($sp)
/* 096C */ sw     $t7, 0x18($sp)
/* 0970 */ jalr   $t9
/* 0974 */ lw     $a1, %lo(bss_C)($a1)
/* 0978 */ lw     $gp, 0x28($sp)
/* 097C */ lw     $t5, GOT_gDLL_tasktext($gp)
/* 0980 */ lw     $t5, 0x0($t5)
/* 0984 */ lw     $t9, 0x0($t5)
/* 0988 */ lw     $t9, 0x18($t9)  # gDLL_tasktext[5]
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $gp, 0x28($sp)
/* 0998 */ or     $a2, $v0, $zero
/* 099C */ lw     $t9, GOT_func_8005F6DC($gp)
/* 09A0 */ lw     $a0, GOT_bss($gp)
/* 09A4 */ lw     $a1, GOT_ro($gp)
/* 09A8 */ addiu  $a0, $a0, %lo(bss_24)
/* 09AC */ jalr   $t9
/* 09B0 */ addiu  $a1, $a1, %lo(ro_0)
/* 09B4 */ lw     $gp, 0x28($sp)
/* 09B8 */ addiu  $t8, $zero, 0x1
/* 09BC */ addiu  $t0, $zero, 0x4
/* 09C0 */ lw     $t9, GOT_fontAddText($gp)
/* 09C4 */ lw     $a3, GOT_bss($gp)
/* 09C8 */ sw     $t0, 0x14($sp)
/* 09CC */ sw     $t8, 0x10($sp)
/* 09D0 */ addiu  $a0, $zero, 0x1
/* 09D4 */ addiu  $a1, $zero, 0x108
/* 09D8 */ addiu  $a2, $zero, 0x24
/* 09DC */ jalr   $t9
/* 09E0 */ addiu  $a3, $a3, %lo(bss_24)
/* 09E4 */ lw     $gp, 0x28($sp)
/* 09E8 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 09EC */ lw     $t1, 0x0($t1)
/* 09F0 */ lw     $t3, 0x0($t1)
/* 09F4 */ lw     $t9, 0xAC($t3)  # gDLL_gameplay[42]
/* 09F8 */ jalr   $t9
/* 09FC */ nop
/* 0A00 */ mtc1   $v0, $f8
/* 0A04 */ lw     $gp, 0x28($sp)
/* 0A08 */ bgez   $v0, .LA20
/* 0A0C */ cvt.s.w $f12, $f8
/* 0A10 */ lui    $at, 0x4F80
/* 0A14 */ mtc1   $at, $f10
/* 0A18 */ nop
/* 0A1C */ add.s  $f12, $f12, $f10
.LA20:
/* 0A20 */ lw     $t4, GOT_gDLL_newday($gp)
/* 0A24 */ addiu  $a1, $sp, 0x66
/* 0A28 */ addiu  $a2, $sp, 0x64
/* 0A2C */ lw     $t4, 0x0($t4)
/* 0A30 */ addiu  $a3, $sp, 0x62
/* 0A34 */ lw     $t2, 0x0($t4)
/* 0A38 */ lw     $t9, 0x30($t2)  # gDLL_newday[11]
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $gp, 0x28($sp)
/* 0A48 */ lh     $t6, 0x62($sp)
/* 0A4C */ lh     $a2, 0x66($sp)
/* 0A50 */ lw     $t9, GOT_func_8005F6DC($gp)
/* 0A54 */ lw     $a0, GOT_bss($gp)
/* 0A58 */ lw     $a1, GOT_ro($gp)
/* 0A5C */ lh     $a3, 0x64($sp)
/* 0A60 */ sw     $t6, 0x10($sp)
/* 0A64 */ addiu  $a0, $a0, %lo(bss_10)
/* 0A68 */ jalr   $t9
/* 0A6C */ addiu  $a1, $a1, %lo(ro_8)
/* 0A70 */ lw     $gp, 0x28($sp)
/* 0A74 */ addiu  $t7, $zero, 0x1
/* 0A78 */ addiu  $t5, $zero, 0x4
/* 0A7C */ lw     $t9, GOT_fontAddText($gp)
/* 0A80 */ lw     $a3, GOT_bss($gp)
/* 0A84 */ sw     $t5, 0x14($sp)
/* 0A88 */ sw     $t7, 0x10($sp)
/* 0A8C */ addiu  $a0, $zero, 0x1
/* 0A90 */ addiu  $a1, $zero, 0x4A
/* 0A94 */ addiu  $a2, $zero, 0x24
/* 0A98 */ jalr   $t9
/* 0A9C */ addiu  $a3, $a3, %lo(bss_10)
/* 0AA0 */ lw     $v1, 0x3C($sp)
/* 0AA4 */ lw     $gp, 0x28($sp)
/* 0AA8 */ addiu  $t8, $zero, 0xFF
/* 0AAC */ sll    $t0, $v1, 2
/* 0AB0 */ addu   $t0, $t0, $v1
/* 0AB4 */ sll    $t0, $t0, 2
/* 0AB8 */ subu   $t0, $t0, $v1
/* 0ABC */ sll    $t0, $t0, 2
/* 0AC0 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0AC4 */ subu   $t0, $t0, $v1
/* 0AC8 */ sll    $t0, $t0, 1
/* 0ACC */ sra    $v1, $t0, 8
/* 0AD0 */ sw     $v1, 0x14($sp)
/* 0AD4 */ sw     $v1, 0x34($sp)
/* 0AD8 */ sw     $t8, 0x10($sp)
/* 0ADC */ addiu  $a0, $zero, 0x1
/* 0AE0 */ or     $a1, $zero, $zero
/* 0AE4 */ or     $a2, $zero, $zero
/* 0AE8 */ jalr   $t9
/* 0AEC */ or     $a3, $zero, $zero
/* 0AF0 */ lw     $gp, 0x28($sp)
/* 0AF4 */ addiu  $t3, $zero, 0x2
/* 0AF8 */ addiu  $t4, $zero, 0x4
/* 0AFC */ lw     $t9, GOT_fontAddText($gp)
/* 0B00 */ lw     $a3, GOT_bss($gp)
/* 0B04 */ sw     $t4, 0x14($sp)
/* 0B08 */ sw     $t3, 0x10($sp)
/* 0B0C */ addiu  $a0, $zero, 0x1
/* 0B10 */ addiu  $a1, $zero, 0x49
/* 0B14 */ addiu  $a2, $zero, 0x23
/* 0B18 */ jalr   $t9
/* 0B1C */ addiu  $a3, $a3, %lo(bss_10)
/* 0B20 */ lw     $gp, 0x28($sp)
/* 0B24 */ addiu  $a0, $zero, 0x1
/* 0B28 */ addiu  $a1, $zero, 0x1
/* 0B2C */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0B30 */ jalr   $t9
/* 0B34 */ nop
/* 0B38 */ lw     $gp, 0x28($sp)
/* 0B3C */ or     $a2, $zero, $zero
/* 0B40 */ lw     $t9, GOT_func_8005F6DC($gp)
/* 0B44 */ lw     $a0, GOT_bss($gp)
/* 0B48 */ lw     $a1, GOT_ro($gp)
/* 0B4C */ addiu  $a0, $a0, %lo(bss_1C)
/* 0B50 */ jalr   $t9
/* 0B54 */ addiu  $a1, $a1, %lo(ro_18)
/* 0B58 */ lw     $gp, 0x28($sp)
/* 0B5C */ addiu  $t2, $zero, 0x1
/* 0B60 */ sw     $t2, 0x10($sp)
/* 0B64 */ lw     $t9, GOT_fontAddText($gp)
/* 0B68 */ lw     $a3, GOT_bss($gp)
/* 0B6C */ addiu  $a0, $zero, 0x1
/* 0B70 */ addiu  $a1, $zero, 0x55
/* 0B74 */ addiu  $a2, $zero, 0x9C
/* 0B78 */ sw     $zero, 0x14($sp)
/* 0B7C */ jalr   $t9
/* 0B80 */ addiu  $a3, $a3, %lo(bss_1C)
/* 0B84 */ lw     $gp, 0x28($sp)
/* 0B88 */ or     $a2, $zero, $zero
/* 0B8C */ lw     $t9, GOT_func_8005F6DC($gp)
/* 0B90 */ lw     $a0, GOT_bss($gp)
/* 0B94 */ lw     $a1, GOT_ro($gp)
/* 0B98 */ addiu  $a0, $a0, %lo(bss_1E)
/* 0B9C */ jalr   $t9
/* 0BA0 */ addiu  $a1, $a1, %lo(ro_1C)
/* 0BA4 */ lw     $gp, 0x28($sp)
/* 0BA8 */ addiu  $t9, $zero, 0x1
/* 0BAC */ sw     $t9, 0x10($sp)
/* 0BB0 */ lw     $t9, GOT_fontAddText($gp)
/* 0BB4 */ lw     $a3, GOT_bss($gp)
/* 0BB8 */ addiu  $t6, $zero, 0x1
/* 0BBC */ sw     $t6, 0x14($sp)
/* 0BC0 */ addiu  $a0, $zero, 0x1
/* 0BC4 */ addiu  $a1, $zero, 0xB6
/* 0BC8 */ addiu  $a2, $zero, 0xB8
/* 0BCC */ jalr   $t9
/* 0BD0 */ addiu  $a3, $a3, %lo(bss_1E)
/* 0BD4 */ lw     $gp, 0x28($sp)
/* 0BD8 */ or     $a2, $zero, $zero
/* 0BDC */ lw     $t9, GOT_func_8005F6DC($gp)
/* 0BE0 */ lw     $a0, GOT_bss($gp)
/* 0BE4 */ lw     $a1, GOT_ro($gp)
/* 0BE8 */ addiu  $a0, $a0, %lo(bss_1A)
/* 0BEC */ jalr   $t9
/* 0BF0 */ addiu  $a1, $a1, %lo(ro_20)
/* 0BF4 */ lw     $gp, 0x28($sp)
/* 0BF8 */ addiu  $t7, $zero, 0x1
/* 0BFC */ sw     $t7, 0x10($sp)
/* 0C00 */ lw     $t9, GOT_fontAddText($gp)
/* 0C04 */ lw     $a3, GOT_bss($gp)
/* 0C08 */ addiu  $a0, $zero, 0x1
/* 0C0C */ addiu  $a1, $zero, 0xE8
/* 0C10 */ addiu  $a2, $zero, 0x9C
/* 0C14 */ sw     $zero, 0x14($sp)
/* 0C18 */ jalr   $t9
/* 0C1C */ addiu  $a3, $a3, %lo(bss_1A)
/* 0C20 */ lw     $gp, 0x28($sp)
/* 0C24 */ lw     $t8, 0x38($sp)
/* 0C28 */ addiu  $t5, $zero, 0xFF
/* 0C2C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0C30 */ sw     $t5, 0x10($sp)
/* 0C34 */ addiu  $a0, $zero, 0x1
/* 0C38 */ addiu  $a1, $zero, 0xB7
/* 0C3C */ addiu  $a2, $zero, 0x8B
/* 0C40 */ addiu  $a3, $zero, 0x61
/* 0C44 */ jalr   $t9
/* 0C48 */ sw     $t8, 0x14($sp)
/* 0C4C */ lw     $gp, 0x28($sp)
/* 0C50 */ addiu  $t3, $zero, 0x2
/* 0C54 */ addiu  $t4, $zero, 0x4
/* 0C58 */ lw     $t0, GOT_bss($gp)
/* 0C5C */ lw     $t9, GOT_fontAddText($gp)
/* 0C60 */ addiu  $a0, $zero, 0x1
/* 0C64 */ lw     $t0, %lo(bss_0)($t0)
/* 0C68 */ addiu  $a1, $zero, 0x108
/* 0C6C */ addiu  $a2, $zero, 0x15
/* 0C70 */ lw     $t1, 0x8($t0)
/* 0C74 */ lw     $a3, 0xC($t1)
/* 0C78 */ sw     $t4, 0x14($sp)
/* 0C7C */ jalr   $t9
/* 0C80 */ sw     $t3, 0x10($sp)
/* 0C84 */ lw     $gp, 0x28($sp)
/* 0C88 */ addiu  $t6, $zero, 0x2
/* 0C8C */ addiu  $t7, $zero, 0x4
/* 0C90 */ lw     $t2, GOT_bss($gp)
/* 0C94 */ addiu  $a0, $zero, 0x1
/* 0C98 */ addiu  $a1, $zero, 0x4A
/* 0C9C */ lw     $t2, %lo(bss_0)($t2)
/* 0CA0 */ addiu  $a2, $zero, 0x15
/* 0CA4 */ lw     $t9, 0x8($t2)
/* 0CA8 */ lw     $a3, 0x8($t9)
/* 0CAC */ lw     $t9, GOT_fontAddText($gp)
/* 0CB0 */ sw     $t7, 0x14($sp)
/* 0CB4 */ sw     $t6, 0x10($sp)
/* 0CB8 */ jalr   $t9
/* 0CBC */ nop
/* 0CC0 */ lw     $gp, 0x28($sp)
/* 0CC4 */ lw     $t8, 0x34($sp)
/* 0CC8 */ addiu  $t5, $zero, 0xFF
/* 0CCC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0CD0 */ sw     $t5, 0x10($sp)
/* 0CD4 */ addiu  $a0, $zero, 0x1
/* 0CD8 */ or     $a1, $zero, $zero
/* 0CDC */ or     $a2, $zero, $zero
/* 0CE0 */ or     $a3, $zero, $zero
/* 0CE4 */ jalr   $t9
/* 0CE8 */ sw     $t8, 0x14($sp)
/* 0CEC */ lw     $gp, 0x28($sp)
/* 0CF0 */ addiu  $t3, $zero, 0x2
/* 0CF4 */ addiu  $t4, $zero, 0x4
/* 0CF8 */ lw     $t0, GOT_bss($gp)
/* 0CFC */ lw     $t9, GOT_fontAddText($gp)
/* 0D00 */ addiu  $a0, $zero, 0x1
/* 0D04 */ lw     $t0, %lo(bss_0)($t0)
/* 0D08 */ addiu  $a1, $zero, 0x107
/* 0D0C */ addiu  $a2, $zero, 0x14
/* 0D10 */ lw     $t1, 0x8($t0)
/* 0D14 */ lw     $a3, 0xC($t1)
/* 0D18 */ sw     $t4, 0x14($sp)
/* 0D1C */ jalr   $t9
/* 0D20 */ sw     $t3, 0x10($sp)
/* 0D24 */ lw     $gp, 0x28($sp)
/* 0D28 */ addiu  $t6, $zero, 0x2
/* 0D2C */ addiu  $t7, $zero, 0x4
/* 0D30 */ lw     $t2, GOT_bss($gp)
/* 0D34 */ addiu  $a0, $zero, 0x1
/* 0D38 */ addiu  $a1, $zero, 0x49
/* 0D3C */ lw     $t2, %lo(bss_0)($t2)
/* 0D40 */ addiu  $a2, $zero, 0x14
/* 0D44 */ lw     $t9, 0x8($t2)
/* 0D48 */ lw     $a3, 0x8($t9)
/* 0D4C */ lw     $t9, GOT_fontAddText($gp)
/* 0D50 */ sw     $t7, 0x14($sp)
/* 0D54 */ sw     $t6, 0x10($sp)
/* 0D58 */ jalr   $t9
/* 0D5C */ nop
/* 0D60 */ lw     $gp, 0x28($sp)
.LD64:
/* 0D64 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0D68 */ lw     $a0, 0x78($sp)
/* 0D6C */ or     $a1, $zero, $zero
/* 0D70 */ or     $a2, $zero, $zero
/* 0D74 */ jalr   $t9
/* 0D78 */ addiu  $a3, $zero, 0x1
/* 0D7C */ lw     $gp, 0x28($sp)
/* 0D80 */ lw     $ra, 0x2C($sp)
/* 0D84 */ addiu  $sp, $sp, 0x78
/* 0D88 */ jr     $ra
/* 0D8C */ nop

dll_rodata
ro_0:
    .asciz "%3d%%"
    .balign 4
ro_8:
    .asciz "%3d:%02d:%02d"
    .balign 4
ro_18:
    .word 0x25316400
ro_1C:
    .word 0x25316400
ro_20:
    .word 0x25316400
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00A10056
    .word 0x000000A1
    .word 0x00560000
    .word 0xFFFFFFFF
    .word 0x00000382
    .word 0x0000FF01
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00A1006D
    .word 0x000000A1
    .word 0x00560000
    .word 0xFFFFFFFF
    .word 0x00000382
    .word 0x000000FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_78:
    .word 0x000005D5
    .word 0xFFFFFFFF
    .word 0x000005D4
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0xA
bss_1A: .space 0x2
bss_1C: .space 0x2
bss_1E: .space 0x6
bss_24: .space 0x6
bss_2A: .space 0x1
bss_2B: .space 0x1
bss_2C: .space 0x4
