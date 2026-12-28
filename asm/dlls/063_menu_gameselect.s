# DLL 63 (id 0x3F): menu_gameselect (save slots, copy, erase, play time: text 236)
# text 0x2630, rodata 0x50, data 0x5B0, bss 0xD0
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_gameselect_ctor
dll_dtor   menu_gameselect_dtor
dll_export menuGameselectUpdate  # 0
dll_export menuGameselectEmptyExport1  # 1
dll_export menuGameselectDraw  # 2
dll_header_end

dll_got
got_import texLoad, 0x10
got_import gDLL_gametext, 0x14
got_import menuGetPrevious, 0x18
got_import gDLL_screenfade, 0x1C
got_import menuGetSaveSlot, 0x20
got_import D_8008C950, 0x24
got_import gDLL_picmenu, 0x28
got_import mainGetScheduler, 0x2C
got_import viInit, 0x30
got_import trackSetDepthBuffer, 0x34
got_import trackSetSky, 0x38
got_import gDLL_gameplay, 0x3C
got_import mainResetNewGameStage, 0x40
got_import mainStartNewGame, 0x44
got_import menuRequest, 0x48
got_import viGetSize, 0x4C
got_import fontSetWindowCoords, 0x50
got_import fontClearWindow, 0x54
got_import texDrawRectWhole, 0x58
got_import gDLL_tasktext, 0x5C
got_import fontSetWindowWrap, 0x60
got_import fontSetWindowFont, 0x64
got_import fontSetWindowTextColour, 0x68
got_import sprintf, 0x6C
got_import fontAddText, 0x70
got_import fontDrawWindow, 0x74
got_import menuGetBounds, 0x78
got_import texDrawRectRows, 0x7C
got_import mmFree, 0x80
got_import texFreeTexture, 0x84
got_import fontUnload, 0x88
got_import freeMenuDlls, 0x8C
got_import bzero, 0x90
got_import bitTableGet, 0x94
got_import gDLL_newday, 0x98
got_import bcopy, 0x9C
got_import menuSetSaveSlot, 0xA0
got_import gDLL_amseq, 0xA4
dll_gp_relocs
    .word menu_gameselect_ctor
    .word menuGameselectUpdate
    .word menuGameselectDraw
    .word menuGameselectFree
    .word menuGameselectOpenSlots
    .word menuGameselectReadSlots
    .word menuGameselectOpenPlay
    .word menuGameselectOpenCopyFrom
    .word menuGameselectOpenCopyTo
    .word menuGameselectOpenCopyConfirm
    .word menuGameselectOpenErase
    .word menuGameselectOpenEraseConfirm
    .word menuGameselectOpenTasks
    .word menuGameselectSetTexts
    .word menuGameselectSlotsChosen
    .word menuGameselectPlayChosen
    .word menuGameselectTasksChosen
    .word menuGameselectCopyFromChosen
    .word menuGameselectCopyToChosen
    .word menuGameselectCopyConfirmed
    .word menuGameselectEraseChosen
    .word menuGameselectEraseConfirmed
    .word menuGameselectDrawSlot
dll_data_relocs
    .word data_4D4
    .word data_4D8
    .word data_4E0
    .word data_4E4
    .word data_4EC
    .word data_4F0
    .word data_4F8
    .word data_4FC
    .word data_504
    .word data_508
    .word data_510
    .word data_514
    .word data_51C
    .word data_520
    .word data_528
    .word data_52C
dll_got_end

dll_text

glabel menu_gameselect_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x28
/* 0010 */ sw     $ra, 0x24($sp)
/* 0014 */ sw     $gp, 0x20($sp)
/* 0018 */ sw     $s2, 0x1C($sp)
/* 001C */ sw     $s1, 0x18($sp)
/* 0020 */ sw     $s0, 0x14($sp)
/* 0024 */ sw     $a0, 0x28($sp)
/* 0028 */ lw     $t9, GOT_texLoad($gp)
/* 002C */ addiu  $a0, $zero, 0x2DD
/* 0030 */ jalr   $t9
/* 0034 */ nop
/* 0038 */ lw     $gp, 0x20($sp)
/* 003C */ addiu  $a0, $zero, 0xC5
/* 0040 */ lw     $t9, GOT_texLoad($gp)
/* 0044 */ lw     $at, GOT_bss($gp)
/* 0048 */ jalr   $t9
/* 004C */ sw     $v0, %lo(bss_50)($at)
/* 0050 */ lw     $gp, 0x20($sp)
/* 0054 */ addiu  $a0, $zero, 0x2E1
/* 0058 */ lw     $t9, GOT_texLoad($gp)
/* 005C */ lw     $at, GOT_bss($gp)
/* 0060 */ jalr   $t9
/* 0064 */ sw     $v0, %lo(bss_54)($at)
/* 0068 */ lw     $gp, 0x20($sp)
/* 006C */ lw     $s0, GOT_data($gp)
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ addiu  $s0, $s0, %lo(data_540)
/* 0078 */ sw     $v0, %lo(bss_58)($at)
/* 007C */ lw     $t6, 0x0($s0)
/* 0080 */ bnez   $t6, .LAC
/* 0084 */ nop
/* 0088 */ lw     $t7, GOT_gDLL_gametext($gp)
/* 008C */ addiu  $a0, $zero, 0xEC
/* 0090 */ lw     $t7, 0x0($t7)
/* 0094 */ lw     $t8, 0x0($t7)
/* 0098 */ lw     $t9, 0x14($t8)  # gDLL_gametext[4]
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x20($sp)
/* 00A8 */ sw     $v0, 0x0($s0)
.LAC:
/* 00AC */ lw     $s1, GOT_data($gp)
/* 00B0 */ lw     $s0, GOT_bss($gp)
/* 00B4 */ lw     $s2, GOT_bss($gp)
/* 00B8 */ addiu  $s1, $s1, %lo(data_558)
/* 00BC */ addiu  $s0, $s0, %lo(bss_80)
/* 00C0 */ addiu  $s2, $s2, %lo(bss_C8)
.LC4:
/* 00C4 */ lw     $t9, GOT_texLoad($gp)
/* 00C8 */ lh     $a0, 0x0($s1)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ addiu  $s0, $s0, 0x4
/* 00D8 */ sltu   $at, $s0, $s2
/* 00DC */ addiu  $s1, $s1, 0x2
/* 00E0 */ lw     $gp, 0x20($sp)
/* 00E4 */ bnez   $at, .LC4
/* 00E8 */ sw     $v0, -0x4($s0)
/* 00EC */ lw     $s1, GOT_data($gp)
/* 00F0 */ lw     $s0, GOT_bss($gp)
/* 00F4 */ lw     $s2, GOT_bss($gp)
/* 00F8 */ addiu  $s1, $s1, %lo(data_550)
/* 00FC */ addiu  $s0, $s0, %lo(bss_70)
/* 0100 */ addiu  $s2, $s2, %lo(bss_80)
.L104:
/* 0104 */ lw     $t9, GOT_texLoad($gp)
/* 0108 */ lh     $a0, 0x0($s1)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ addiu  $s0, $s0, 0x4
/* 0118 */ addiu  $s1, $s1, 0x2
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ bne    $s0, $s2, .L104
/* 0124 */ sw     $v0, -0x4($s0)
/* 0128 */ lw     $t9, GOT_menuGetPrevious($gp)
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ addiu  $at, $zero, 0x6
/* 0138 */ beq    $v0, $at, .L180
/* 013C */ lw     $gp, 0x20($sp)
/* 0140 */ lw     $t0, GOT_gDLL_screenfade($gp)
/* 0144 */ addiu  $a0, $zero, 0x14
/* 0148 */ addiu  $a1, $zero, 0x1
/* 014C */ lw     $t0, 0x0($t0)
/* 0150 */ lw     $t1, 0x0($t0)
/* 0154 */ lw     $t9, 0xC($t1)  # gDLL_screenfade[2]
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x20($sp)
/* 0164 */ addiu  $a0, $zero, 0x1
/* 0168 */ lw     $t9, GOT_text($gp)
/* 016C */ addiu  $t9, $t9, %lo(menuGameselectOpenSlots)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ b      .L1D4
/* 017C */ lw     $gp, 0x20($sp)
.L180:
/* 0180 */ lw     $t9, GOT_menuGetSaveSlot($gp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ addiu  $t2, $zero, 0x38
/* 0194 */ addiu  $t3, $zero, 0xB3
/* 0198 */ lw     $at, GOT_data($gp)
/* 019C */ lw     $t9, GOT_text($gp)
/* 01A0 */ sb     $v0, %lo(data_548)($at)
/* 01A4 */ lw     $at, GOT_bss($gp)
/* 01A8 */ addiu  $t9, $t9, %lo(menuGameselectReadSlots)
/* 01AC */ sh     $t2, %lo(bss_3A)($at)
/* 01B0 */ lw     $at, GOT_bss($gp)
/* 01B4 */ jalr   $t9
/* 01B8 */ sh     $t3, %lo(bss_3C)($at)
/* 01BC */ lw     $gp, 0x20($sp)
/* 01C0 */ lw     $t9, GOT_text($gp)
/* 01C4 */ addiu  $t9, $t9, %lo(menuGameselectOpenPlay)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x20($sp)
.L1D4:
/* 01D4 */ lw     $v0, GOT_bss($gp)
/* 01D8 */ lw     $at, GOT_bss($gp)
/* 01DC */ addiu  $t5, $zero, 0x4
/* 01E0 */ addiu  $v0, $v0, %lo(bss_4F)
/* 01E4 */ sb     $zero, 0x0($v0)
/* 01E8 */ sb     $zero, %lo(bss_4E)($at)
/* 01EC */ lw     $at, GOT_bss($gp)
/* 01F0 */ lw     $ra, 0x24($sp)
/* 01F4 */ lw     $s0, 0x14($sp)
/* 01F8 */ sb     $zero, %lo(bss_38)($at)
/* 01FC */ lw     $at, GOT_bss($gp)
/* 0200 */ sb     $t5, %lo(bss_39)($at)
/* 0204 */ lw     $s1, 0x18($sp)
/* 0208 */ lw     $s2, 0x1C($sp)
/* 020C */ jr     $ra
/* 0210 */ addiu  $sp, $sp, 0x28

glabel menu_gameselect_dtor
/* 0214 */ sw     $a0, 0x0($sp)
/* 0218 */ jr     $ra
/* 021C */ nop

# Per frame: reads the list and calls the function of the open page.
# export 0
glabel menuGameselectUpdate
/* 0220 */ lui    $gp, 0x0
/* 0224 */ ori    $gp, $gp, 0x0
/* 0228 */ nop
/* 022C */ lw     $a0, GOT_bss($gp)
/* 0230 */ addiu  $sp, $sp, -0x30
/* 0234 */ sw     $ra, 0x1C($sp)
/* 0238 */ sw     $gp, 0x18($sp)
/* 023C */ addiu  $a0, $a0, %lo(bss_38)
/* 0240 */ lw     $v1, GOT_D_8008C950($gp)
/* 0244 */ lb     $v0, 0x0($a0)
/* 0248 */ lbu    $v1, 0x0($v1)
/* 024C */ sb     $v0, 0x27($sp)
/* 0250 */ slti   $at, $v1, 0x4
/* 0254 */ bnez   $at, .L260
/* 0258 */ nop
/* 025C */ addiu  $v1, $zero, 0x3
.L260:
/* 0260 */ blez   $v0, .L26C
/* 0264 */ subu   $t6, $v0, $v1
/* 0268 */ sb     $t6, 0x0($a0)
.L26C:
/* 026C */ lw     $t7, GOT_gDLL_screenfade($gp)
/* 0270 */ lw     $t7, 0x0($t7)
/* 0274 */ lw     $t8, 0x0($t7)
/* 0278 */ lw     $t9, 0x14($t8)  # gDLL_screenfade[4]
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x18($sp)
/* 0288 */ lw     $a0, GOT_bss($gp)
/* 028C */ bnez   $v0, .L2C4
/* 0290 */ addiu  $a0, $a0, %lo(bss_38)
/* 0294 */ lw     $t0, GOT_gDLL_picmenu($gp)
/* 0298 */ lw     $t0, 0x0($t0)
/* 029C */ lw     $t1, 0x0($t0)
/* 02A0 */ lw     $t9, 0x34($t1)  # gDLL_picmenu[12]
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x18($sp)
/* 02B0 */ addiu  $t2, $zero, 0x4
/* 02B4 */ lw     $a0, GOT_bss($gp)
/* 02B8 */ lw     $at, GOT_bss($gp)
/* 02BC */ addiu  $a0, $a0, %lo(bss_38)
/* 02C0 */ sb     $t2, %lo(bss_39)($at)
.L2C4:
/* 02C4 */ lw     $v1, GOT_bss($gp)
/* 02C8 */ lb     $t4, 0x27($sp)
/* 02CC */ lbu    $v1, %lo(bss_4E)($v1)
/* 02D0 */ slti   $at, $t4, 0xD
/* 02D4 */ bnez   $v1, .L2EC
/* 02D8 */ nop
/* 02DC */ lw     $t3, GOT_bss($gp)
/* 02E0 */ lbu    $t3, %lo(bss_4F)($t3)
/* 02E4 */ beqz   $t3, .L454
/* 02E8 */ nop
.L2EC:
/* 02EC */ bnel   $at, $zero, .L3AC
/* 02F0 */ lb     $v0, 0x0($a0)
/* 02F4 */ lb     $t5, 0x0($a0)
/* 02F8 */ slti   $at, $t5, 0xD
/* 02FC */ beql   $at, $zero, .L3AC
/* 0300 */ lb     $v0, 0x0($a0)
/* 0304 */ lw     $t9, GOT_mainGetScheduler($gp)
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x18($sp)
/* 0314 */ addiu  $a0, $zero, 0x1
/* 0318 */ or     $a1, $v0, $zero
/* 031C */ lw     $t9, GOT_viInit($gp)
/* 0320 */ or     $a2, $zero, $zero
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x18($sp)
/* 0330 */ lw     $t6, GOT_bss($gp)
/* 0334 */ lbu    $t6, %lo(bss_4E)($t6)
/* 0338 */ beqz   $t6, .L35C
/* 033C */ nop
/* 0340 */ lw     $t9, GOT_text($gp)
/* 0344 */ addiu  $a0, $zero, 0x1
/* 0348 */ addiu  $t9, $t9, %lo(menuGameselectFree)
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ b      .L374
/* 0358 */ lw     $gp, 0x18($sp)
.L35C:
/* 035C */ lw     $t9, GOT_text($gp)
/* 0360 */ or     $a0, $zero, $zero
/* 0364 */ addiu  $t9, $t9, %lo(menuGameselectFree)
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x18($sp)
.L374:
/* 0374 */ lw     $t9, GOT_trackSetDepthBuffer($gp)
/* 0378 */ addiu  $a0, $zero, 0x1
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lw     $gp, 0x18($sp)
/* 0388 */ addiu  $a0, $zero, 0x1
/* 038C */ lw     $t9, GOT_trackSetSky($gp)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x18($sp)
/* 039C */ lw     $v0, GOT_bss($gp)
/* 03A0 */ b      .L438
/* 03A4 */ lb     $v0, %lo(bss_38)($v0)
/* 03A8 */ lb     $v0, 0x0($a0)
.L3AC:
/* 03AC */ bgtzl  $v0, .L43C
/* 03B0 */ slti   $at, $v0, 0xD
/* 03B4 */ beqz   $v1, .L3E4
/* 03B8 */ nop
/* 03BC */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 03C0 */ lw     $t7, 0x0($t7)
/* 03C4 */ lw     $t8, 0x0($t7)
/* 03C8 */ lw     $t9, 0x20($t8)  # gDLL_gameplay[7]
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x18($sp)
/* 03D8 */ lw     $v0, GOT_bss($gp)
/* 03DC */ b      .L438
/* 03E0 */ lb     $v0, %lo(bss_38)($v0)
.L3E4:
/* 03E4 */ lw     $t9, GOT_mainResetNewGameStage($gp)
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x18($sp)
/* 03F4 */ lui    $a2, 0xC5D1
/* 03F8 */ ori    $a2, $a2, 0x132F
/* 03FC */ lw     $at, GOT_ro($gp)
/* 0400 */ lw     $t9, GOT_mainStartNewGame($gp)
/* 0404 */ addiu  $a3, $zero, 0x1
/* 0408 */ lwc1   $f12, %lo(ro_28)($at)
/* 040C */ lw     $at, GOT_ro($gp)
/* 0410 */ jalr   $t9
/* 0414 */ lwc1   $f14, %lo(ro_2C)($at)
/* 0418 */ lw     $gp, 0x18($sp)
/* 041C */ addiu  $a0, $zero, 0x4
/* 0420 */ lw     $t9, GOT_menuRequest($gp)
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lw     $v0, GOT_bss($gp)
/* 0434 */ lb     $v0, %lo(bss_38)($v0)
.L438:
/* 0438 */ slti   $at, $v0, 0xD
.L43C:
/* 043C */ beqz   $at, .L44C
/* 0440 */ nop
/* 0444 */ b      .L590
/* 0448 */ addiu  $v0, $zero, 0x1
.L44C:
/* 044C */ b      .L590
/* 0450 */ or     $v0, $zero, $zero
.L454:
/* 0454 */ lw     $t0, GOT_gDLL_picmenu($gp)
/* 0458 */ lw     $t0, 0x0($t0)
/* 045C */ lw     $t1, 0x0($t0)
/* 0460 */ lw     $t9, 0xC($t1)  # gDLL_picmenu[2]
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ addiu  $at, $zero, -0x1
/* 0470 */ beq    $v0, $at, .L58C
/* 0474 */ lw     $gp, 0x18($sp)
/* 0478 */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 047C */ sw     $v0, 0x2C($sp)
/* 0480 */ lw     $t2, 0x0($t2)
/* 0484 */ lw     $t3, 0x0($t2)
/* 0488 */ lw     $t9, 0x14($t3)  # gDLL_picmenu[4]
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $gp, 0x18($sp)
/* 0498 */ lw     $a0, 0x2C($sp)
/* 049C */ or     $a1, $v0, $zero
/* 04A0 */ lw     $t4, GOT_data($gp)
/* 04A4 */ lbu    $t4, %lo(data_544)($t4)
/* 04A8 */ sltiu  $at, $t4, 0x8
/* 04AC */ beql   $at, $zero, .L590
/* 04B0 */ or     $v0, $zero, $zero
/* 04B4 */ lw     $at, GOT_ro($gp)
/* 04B8 */ sll    $t4, $t4, 2
/* 04BC */ addu   $at, $at, $t4
/* 04C0 */ lw     $t4, %lo(jtbl_30)($at)
/* 04C4 */ addu   $t4, $t4, $gp
/* 04C8 */ jr     $t4
/* 04CC */ nop
.L4D0:
/* 04D0 */ lw     $t9, GOT_text($gp)
/* 04D4 */ addiu  $t9, $t9, %lo(menuGameselectSlotsChosen)
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ b      .L58C
/* 04E4 */ lw     $gp, 0x18($sp)
.L4E8:
/* 04E8 */ lw     $t9, GOT_text($gp)
/* 04EC */ addiu  $t9, $t9, %lo(menuGameselectPlayChosen)
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ b      .L58C
/* 04FC */ lw     $gp, 0x18($sp)
.L500:
/* 0500 */ lw     $t9, GOT_text($gp)
/* 0504 */ addiu  $t9, $t9, %lo(menuGameselectCopyFromChosen)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ b      .L58C
/* 0514 */ lw     $gp, 0x18($sp)
.L518:
/* 0518 */ lw     $t9, GOT_text($gp)
/* 051C */ addiu  $t9, $t9, %lo(menuGameselectCopyToChosen)
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ b      .L58C
/* 052C */ lw     $gp, 0x18($sp)
.L530:
/* 0530 */ lw     $t9, GOT_text($gp)
/* 0534 */ addiu  $t9, $t9, %lo(menuGameselectCopyConfirmed)
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ b      .L58C
/* 0544 */ lw     $gp, 0x18($sp)
.L548:
/* 0548 */ lw     $t9, GOT_text($gp)
/* 054C */ addiu  $t9, $t9, %lo(menuGameselectEraseChosen)
/* 0550 */ jalr   $t9
/* 0554 */ nop
/* 0558 */ b      .L58C
/* 055C */ lw     $gp, 0x18($sp)
.L560:
/* 0560 */ lw     $t9, GOT_text($gp)
/* 0564 */ addiu  $t9, $t9, %lo(menuGameselectEraseConfirmed)
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ b      .L58C
/* 0574 */ lw     $gp, 0x18($sp)
.L578:
/* 0578 */ lw     $t9, GOT_text($gp)
/* 057C */ addiu  $t9, $t9, %lo(menuGameselectTasksChosen)
/* 0580 */ jalr   $t9
/* 0584 */ nop
/* 0588 */ lw     $gp, 0x18($sp)
.L58C:
/* 058C */ or     $v0, $zero, $zero
.L590:
/* 0590 */ lw     $ra, 0x1C($sp)
/* 0594 */ addiu  $sp, $sp, 0x30
/* 0598 */ jr     $ra
/* 059C */ nop

# does nothing
# export 1
glabel menuGameselectEmptyExport1
/* 05A0 */ jr     $ra
/* 05A4 */ nop

# Draws the open page.
# export 2
glabel menuGameselectDraw
/* 05A8 */ lui    $gp, 0x0
/* 05AC */ ori    $gp, $gp, 0x0
/* 05B0 */ nop
/* 05B4 */ addiu  $sp, $sp, -0x80
/* 05B8 */ sw     $s1, 0x28($sp)
/* 05BC */ lw     $s1, GOT_data($gp)
/* 05C0 */ sw     $ra, 0x44($sp)
/* 05C4 */ sw     $gp, 0x40($sp)
/* 05C8 */ sw     $s6, 0x3C($sp)
/* 05CC */ sw     $s5, 0x38($sp)
/* 05D0 */ sw     $s4, 0x34($sp)
/* 05D4 */ sw     $s3, 0x30($sp)
/* 05D8 */ sw     $s2, 0x2C($sp)
/* 05DC */ sw     $s0, 0x24($sp)
/* 05E0 */ sw     $a0, 0x80($sp)
/* 05E4 */ sw     $a1, 0x84($sp)
/* 05E8 */ sw     $a2, 0x88($sp)
/* 05EC */ addiu  $s1, $s1, %lo(data_544)
/* 05F0 */ lb     $t6, 0x0($s1)
/* 05F4 */ lw     $t0, GOT_bss($gp)
/* 05F8 */ lw     $t8, GOT_data($gp)
/* 05FC */ sll    $t7, $t6, 2
/* 0600 */ lbu    $t0, %lo(bss_4E)($t0)
/* 0604 */ subu   $t7, $t7, $t6
/* 0608 */ sll    $t7, $t7, 2
/* 060C */ addiu  $t8, $t8, %lo(data_4D4)
/* 0610 */ addu   $t9, $t7, $t8
/* 0614 */ bnez   $t0, .L62C
/* 0618 */ sw     $t9, 0x60($sp)
/* 061C */ lw     $t1, GOT_bss($gp)
/* 0620 */ lbu    $t1, %lo(bss_4F)($t1)
/* 0624 */ beqz   $t1, .L640
/* 0628 */ nop
.L62C:
/* 062C */ lw     $t2, GOT_bss($gp)
/* 0630 */ lb     $t2, %lo(bss_38)($t2)
/* 0634 */ slti   $at, $t2, 0xB
/* 0638 */ bnel   $at, $zero, .LE04
/* 063C */ lw     $ra, 0x44($sp)
.L640:
/* 0640 */ lw     $t9, GOT_viGetSize($gp)
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $gp, 0x40($sp)
/* 0650 */ or     $s0, $v0, $zero
/* 0654 */ lw     $t9, GOT_viGetSize($gp)
/* 0658 */ jalr   $t9
/* 065C */ nop
/* 0660 */ lw     $gp, 0x40($sp)
/* 0664 */ andi   $a3, $s0, 0xFFFF
/* 0668 */ srl    $t3, $v0, 16
/* 066C */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0670 */ sw     $t3, 0x10($sp)
/* 0674 */ addiu  $a3, $a3, -0x64
/* 0678 */ addiu  $a0, $zero, 0x1
/* 067C */ or     $a1, $zero, $zero
/* 0680 */ jalr   $t9
/* 0684 */ or     $a2, $zero, $zero
/* 0688 */ lw     $gp, 0x40($sp)
/* 068C */ addiu  $a0, $zero, 0x1
/* 0690 */ lw     $t9, GOT_fontClearWindow($gp)
/* 0694 */ jalr   $t9
/* 0698 */ nop
/* 069C */ lw     $gp, 0x40($sp)
/* 06A0 */ lw     $t9, GOT_viGetSize($gp)
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x40($sp)
/* 06B0 */ or     $s0, $v0, $zero
/* 06B4 */ lw     $t9, GOT_viGetSize($gp)
/* 06B8 */ jalr   $t9
/* 06BC */ nop
/* 06C0 */ lw     $gp, 0x40($sp)
/* 06C4 */ andi   $a3, $s0, 0xFFFF
/* 06C8 */ srl    $t4, $v0, 16
/* 06CC */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 06D0 */ sw     $t4, 0x10($sp)
/* 06D4 */ addiu  $a3, $a3, -0xC8
/* 06D8 */ addiu  $a0, $zero, 0x3
/* 06DC */ addiu  $a1, $zero, 0x69
/* 06E0 */ jalr   $t9
/* 06E4 */ or     $a2, $zero, $zero
/* 06E8 */ lw     $gp, 0x40($sp)
/* 06EC */ addiu  $a0, $zero, 0x3
/* 06F0 */ lw     $t9, GOT_fontClearWindow($gp)
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ lw     $gp, 0x40($sp)
/* 0700 */ or     $a2, $zero, $zero
/* 0704 */ or     $a3, $zero, $zero
/* 0708 */ lw     $t5, GOT_bss($gp)
/* 070C */ addiu  $t6, $zero, 0xFF
/* 0710 */ addiu  $t7, $zero, 0x2
/* 0714 */ lb     $t5, %lo(bss_39)($t5)
/* 0718 */ addiu  $a0, $sp, 0x70
/* 071C */ beqz   $t5, .LD24
/* 0720 */ nop
/* 0724 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0728 */ lw     $a1, GOT_bss($gp)
/* 072C */ lw     $a0, 0x80($sp)
/* 0730 */ sw     $zero, 0x10($sp)
/* 0734 */ sw     $zero, 0x14($sp)
/* 0738 */ sw     $t6, 0x18($sp)
/* 073C */ sw     $t7, 0x1C($sp)
/* 0740 */ jalr   $t9
/* 0744 */ lw     $a1, %lo(bss_50)($a1)
/* 0748 */ lb     $t8, 0x0($s1)
/* 074C */ addiu  $at, $zero, 0x7
/* 0750 */ lw     $gp, 0x40($sp)
/* 0754 */ bne    $t8, $at, .LA54
/* 0758 */ addiu  $t9, $zero, 0xFF
/* 075C */ sw     $t9, 0x18($sp)
/* 0760 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0764 */ lw     $a1, GOT_bss($gp)
/* 0768 */ lw     $a0, 0x80($sp)
/* 076C */ addiu  $a2, $zero, 0x77
/* 0770 */ addiu  $a3, $zero, 0x5C
/* 0774 */ sw     $zero, 0x10($sp)
/* 0778 */ sw     $zero, 0x14($sp)
/* 077C */ sw     $zero, 0x1C($sp)
/* 0780 */ jalr   $t9
/* 0784 */ lw     $a1, %lo(bss_58)($a1)
/* 0788 */ lw     $gp, 0x40($sp)
/* 078C */ addiu  $t0, $zero, 0xFF
/* 0790 */ sw     $t0, 0x18($sp)
/* 0794 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0798 */ lw     $a1, GOT_bss($gp)
/* 079C */ lw     $a0, 0x80($sp)
/* 07A0 */ addiu  $a2, $zero, 0x81
/* 07A4 */ addiu  $a3, $zero, 0x64
/* 07A8 */ sw     $zero, 0x10($sp)
/* 07AC */ sw     $zero, 0x14($sp)
/* 07B0 */ sw     $zero, 0x1C($sp)
/* 07B4 */ jalr   $t9
/* 07B8 */ lw     $a1, %lo(bss_54)($a1)
/* 07BC */ lw     $gp, 0x40($sp)
/* 07C0 */ lw     $s6, GOT_gDLL_tasktext($gp)
/* 07C4 */ lw     $t1, 0x0($s6)
/* 07C8 */ lw     $t2, 0x0($t1)
/* 07CC */ lw     $t9, 0xC($t2)  # gDLL_tasktext[2]
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ slti   $at, $v0, 0x4
/* 07DC */ lw     $gp, 0x40($sp)
/* 07E0 */ bnez   $at, .L7EC
/* 07E4 */ or     $s5, $v0, $zero
/* 07E8 */ addiu  $s5, $zero, 0x3
.L7EC:
/* 07EC */ lw     $t9, GOT_fontSetWindowWrap($gp)
/* 07F0 */ addiu  $a0, $zero, 0x3
/* 07F4 */ jalr   $t9
/* 07F8 */ nop
/* 07FC */ lw     $gp, 0x40($sp)
/* 0800 */ addiu  $a0, $zero, 0x1
/* 0804 */ or     $a1, $zero, $zero
/* 0808 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lw     $gp, 0x40($sp)
/* 0818 */ addiu  $a0, $zero, 0x3
/* 081C */ or     $a1, $zero, $zero
/* 0820 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $gp, 0x40($sp)
/* 0830 */ addiu  $t3, $zero, 0xFF
/* 0834 */ addiu  $t4, $zero, 0xFF
/* 0838 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 083C */ sw     $t4, 0x14($sp)
/* 0840 */ sw     $t3, 0x10($sp)
/* 0844 */ addiu  $a0, $zero, 0x1
/* 0848 */ addiu  $a1, $zero, 0xB7
/* 084C */ addiu  $a2, $zero, 0x8B
/* 0850 */ jalr   $t9
/* 0854 */ addiu  $a3, $zero, 0x61
/* 0858 */ lw     $gp, 0x40($sp)
/* 085C */ addiu  $t5, $zero, 0xFF
/* 0860 */ addiu  $t6, $zero, 0xFF
/* 0864 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0868 */ sw     $t6, 0x14($sp)
/* 086C */ sw     $t5, 0x10($sp)
/* 0870 */ addiu  $a0, $zero, 0x3
/* 0874 */ addiu  $a1, $zero, 0xB7
/* 0878 */ addiu  $a2, $zero, 0x8B
/* 087C */ jalr   $t9
/* 0880 */ addiu  $a3, $zero, 0x61
/* 0884 */ lw     $gp, 0x40($sp)
/* 0888 */ addiu  $s4, $zero, 0xE8
/* 088C */ blez   $s5, .L944
/* 0890 */ or     $s1, $zero, $zero
/* 0894 */ lw     $s0, GOT_bss($gp)
/* 0898 */ lw     $s3, GOT_ro($gp)
/* 089C */ addiu  $s0, $s0, %lo(bss_60)
/* 08A0 */ addiu  $s3, $s3, %lo(ro_0)
.L8A4:
/* 08A4 */ lw     $t9, GOT_sprintf($gp)
/* 08A8 */ addiu  $s2, $s1, 0x1
/* 08AC */ or     $a2, $s2, $zero
/* 08B0 */ or     $a0, $s0, $zero
/* 08B4 */ jalr   $t9
/* 08B8 */ or     $a1, $s3, $zero
/* 08BC */ lw     $gp, 0x40($sp)
/* 08C0 */ addiu  $t7, $zero, 0x1
/* 08C4 */ sw     $t7, 0x10($sp)
/* 08C8 */ lw     $t9, GOT_fontAddText($gp)
/* 08CC */ addiu  $a0, $zero, 0x1
/* 08D0 */ addiu  $a1, $zero, 0x4B
/* 08D4 */ or     $a2, $s4, $zero
/* 08D8 */ or     $a3, $s0, $zero
/* 08DC */ jalr   $t9
/* 08E0 */ sw     $zero, 0x14($sp)
/* 08E4 */ lw     $t8, 0x0($s6)
/* 08E8 */ lw     $gp, 0x40($sp)
/* 08EC */ andi   $a0, $s1, 0xFF
/* 08F0 */ lw     $t0, 0x0($t8)
/* 08F4 */ lw     $t9, 0x10($t0)  # gDLL_tasktext[3]
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ lw     $gp, 0x40($sp)
/* 0904 */ addiu  $t1, $zero, 0x1
/* 0908 */ sw     $t1, 0x10($sp)
/* 090C */ lw     $t9, GOT_fontAddText($gp)
/* 0910 */ addiu  $a0, $zero, 0x3
/* 0914 */ addiu  $a1, $zero, 0x2
/* 0918 */ or     $a2, $s4, $zero
/* 091C */ or     $a3, $v0, $zero
/* 0920 */ jalr   $t9
/* 0924 */ sw     $zero, 0x14($sp)
/* 0928 */ or     $s1, $s2, $zero
/* 092C */ addiu  $s0, $s0, 0x4
/* 0930 */ lw     $gp, 0x40($sp)
/* 0934 */ bne    $s2, $s5, .L8A4
/* 0938 */ addiu  $s4, $s4, 0x28
/* 093C */ addiu  $s4, $zero, 0xE8
/* 0940 */ or     $s1, $zero, $zero
.L944:
/* 0944 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0948 */ addiu  $t2, $zero, 0xFF
/* 094C */ addiu  $t3, $zero, 0xFF
/* 0950 */ sw     $t3, 0x14($sp)
/* 0954 */ sw     $t2, 0x10($sp)
/* 0958 */ addiu  $a0, $zero, 0x1
/* 095C */ or     $a1, $zero, $zero
/* 0960 */ or     $a2, $zero, $zero
/* 0964 */ jalr   $t9
/* 0968 */ or     $a3, $zero, $zero
/* 096C */ lw     $gp, 0x40($sp)
/* 0970 */ addiu  $t4, $zero, 0xFF
/* 0974 */ addiu  $t5, $zero, 0xFF
/* 0978 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 097C */ sw     $t5, 0x14($sp)
/* 0980 */ sw     $t4, 0x10($sp)
/* 0984 */ addiu  $a0, $zero, 0x3
/* 0988 */ or     $a1, $zero, $zero
/* 098C */ or     $a2, $zero, $zero
/* 0990 */ jalr   $t9
/* 0994 */ or     $a3, $zero, $zero
/* 0998 */ blez   $s5, .LA48
/* 099C */ lw     $gp, 0x40($sp)
/* 09A0 */ lw     $s0, GOT_bss($gp)
/* 09A4 */ addiu  $s0, $s0, %lo(bss_60)
.L9A8:
/* 09A8 */ lw     $t9, GOT_sprintf($gp)
/* 09AC */ lw     $a1, GOT_ro($gp)
/* 09B0 */ addiu  $s2, $s1, 0x1
/* 09B4 */ or     $a2, $s2, $zero
/* 09B8 */ or     $a0, $s0, $zero
/* 09BC */ jalr   $t9
/* 09C0 */ addiu  $a1, $a1, %lo(ro_8)
/* 09C4 */ lw     $gp, 0x40($sp)
/* 09C8 */ addiu  $s3, $s4, -0x2
/* 09CC */ addiu  $t6, $zero, 0x1
/* 09D0 */ lw     $t9, GOT_fontAddText($gp)
/* 09D4 */ sw     $t6, 0x10($sp)
/* 09D8 */ or     $a2, $s3, $zero
/* 09DC */ addiu  $a0, $zero, 0x1
/* 09E0 */ addiu  $a1, $zero, 0x49
/* 09E4 */ or     $a3, $s0, $zero
/* 09E8 */ jalr   $t9
/* 09EC */ sw     $zero, 0x14($sp)
/* 09F0 */ lw     $t7, 0x0($s6)
/* 09F4 */ lw     $gp, 0x40($sp)
/* 09F8 */ andi   $a0, $s1, 0xFF
/* 09FC */ lw     $t8, 0x0($t7)
/* 0A00 */ lw     $t9, 0x10($t8)  # gDLL_tasktext[3]
/* 0A04 */ jalr   $t9
/* 0A08 */ nop
/* 0A0C */ lw     $gp, 0x40($sp)
/* 0A10 */ addiu  $t0, $zero, 0x1
/* 0A14 */ sw     $t0, 0x10($sp)
/* 0A18 */ lw     $t9, GOT_fontAddText($gp)
/* 0A1C */ addiu  $a0, $zero, 0x3
/* 0A20 */ or     $a1, $zero, $zero
/* 0A24 */ or     $a2, $s3, $zero
/* 0A28 */ or     $a3, $v0, $zero
/* 0A2C */ jalr   $t9
/* 0A30 */ sw     $zero, 0x14($sp)
/* 0A34 */ or     $s1, $s2, $zero
/* 0A38 */ addiu  $s0, $s0, 0x4
/* 0A3C */ lw     $gp, 0x40($sp)
/* 0A40 */ bne    $s2, $s5, .L9A8
/* 0A44 */ addiu  $s4, $s4, 0x28
.LA48:
/* 0A48 */ lw     $s1, GOT_data($gp)
/* 0A4C */ b      .LBA0
/* 0A50 */ addiu  $s1, $s1, %lo(data_540)
.LA54:
/* 0A54 */ lw     $v0, GOT_data($gp)
/* 0A58 */ addiu  $at, $zero, -0x1
/* 0A5C */ lw     $a0, 0x80($sp)
/* 0A60 */ lb     $v0, %lo(data_548)($v0)
/* 0A64 */ beq    $v0, $at, .LAA0
/* 0A68 */ sll    $t1, $v0, 3
/* 0A6C */ lw     $t2, GOT_bss($gp)
/* 0A70 */ lw     $t9, GOT_text($gp)
/* 0A74 */ lw     $a1, GOT_bss($gp)
/* 0A78 */ lw     $a2, GOT_bss($gp)
/* 0A7C */ addu   $t1, $t1, $v0
/* 0A80 */ sll    $t1, $t1, 1
/* 0A84 */ addiu  $t2, $t2, %lo(bss_0)
/* 0A88 */ addiu  $t9, $t9, %lo(menuGameselectDrawSlot)
/* 0A8C */ addu   $a3, $t1, $t2
/* 0A90 */ lh     $a1, %lo(bss_3A)($a1)
/* 0A94 */ jalr   $t9
/* 0A98 */ lh     $a2, %lo(bss_3C)($a2)
/* 0A9C */ lw     $gp, 0x40($sp)
.LAA0:
/* 0AA0 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0AA4 */ addiu  $a0, $zero, 0x1
/* 0AA8 */ or     $a1, $zero, $zero
/* 0AAC */ jalr   $t9
/* 0AB0 */ nop
/* 0AB4 */ lw     $gp, 0x40($sp)
/* 0AB8 */ addiu  $t3, $zero, 0xFF
/* 0ABC */ addiu  $t4, $zero, 0xFF
/* 0AC0 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0AC4 */ sw     $t4, 0x14($sp)
/* 0AC8 */ sw     $t3, 0x10($sp)
/* 0ACC */ addiu  $a0, $zero, 0x1
/* 0AD0 */ addiu  $a1, $zero, 0xB7
/* 0AD4 */ addiu  $a2, $zero, 0x8B
/* 0AD8 */ jalr   $t9
/* 0ADC */ addiu  $a3, $zero, 0x61
/* 0AE0 */ lw     $gp, 0x40($sp)
/* 0AE4 */ lw     $t7, 0x60($sp)
/* 0AE8 */ addiu  $t1, $zero, 0x1
/* 0AEC */ lw     $s1, GOT_data($gp)
/* 0AF0 */ lbu    $t8, 0xA($t7)
/* 0AF4 */ addiu  $t2, $zero, 0x4
/* 0AF8 */ addiu  $s1, $s1, %lo(data_540)
/* 0AFC */ lw     $t5, 0x0($s1)
/* 0B00 */ sll    $t9, $t8, 2
/* 0B04 */ addiu  $a0, $zero, 0x1
/* 0B08 */ lw     $t6, 0x8($t5)
/* 0B0C */ addiu  $a1, $zero, 0x140
/* 0B10 */ addiu  $a2, $zero, 0x195
/* 0B14 */ addu   $t0, $t6, $t9
/* 0B18 */ lw     $t9, GOT_fontAddText($gp)
/* 0B1C */ lw     $a3, 0x0($t0)
/* 0B20 */ sw     $t2, 0x14($sp)
/* 0B24 */ jalr   $t9
/* 0B28 */ sw     $t1, 0x10($sp)
/* 0B2C */ lw     $gp, 0x40($sp)
/* 0B30 */ addiu  $t3, $zero, 0xFF
/* 0B34 */ addiu  $t4, $zero, 0xFF
/* 0B38 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0B3C */ sw     $t4, 0x14($sp)
/* 0B40 */ sw     $t3, 0x10($sp)
/* 0B44 */ addiu  $a0, $zero, 0x1
/* 0B48 */ or     $a1, $zero, $zero
/* 0B4C */ or     $a2, $zero, $zero
/* 0B50 */ jalr   $t9
/* 0B54 */ or     $a3, $zero, $zero
/* 0B58 */ lw     $t8, 0x60($sp)
/* 0B5C */ lw     $t5, 0x0($s1)
/* 0B60 */ lw     $gp, 0x40($sp)
/* 0B64 */ lbu    $t6, 0xA($t8)
/* 0B68 */ lw     $t7, 0x8($t5)
/* 0B6C */ addiu  $t1, $zero, 0x2
/* 0B70 */ sll    $t9, $t6, 2
/* 0B74 */ addu   $t0, $t7, $t9
/* 0B78 */ lw     $t9, GOT_fontAddText($gp)
/* 0B7C */ lw     $a3, 0x0($t0)
/* 0B80 */ addiu  $t2, $zero, 0x4
/* 0B84 */ sw     $t2, 0x14($sp)
/* 0B88 */ sw     $t1, 0x10($sp)
/* 0B8C */ addiu  $a0, $zero, 0x1
/* 0B90 */ addiu  $a1, $zero, 0x13E
/* 0B94 */ jalr   $t9
/* 0B98 */ addiu  $a2, $zero, 0x193
/* 0B9C */ lw     $gp, 0x40($sp)
.LBA0:
/* 0BA0 */ lw     $t9, GOT_viGetSize($gp)
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ lw     $gp, 0x40($sp)
/* 0BB0 */ or     $s0, $v0, $zero
/* 0BB4 */ lw     $t9, GOT_viGetSize($gp)
/* 0BB8 */ jalr   $t9
/* 0BBC */ nop
/* 0BC0 */ lw     $gp, 0x40($sp)
/* 0BC4 */ andi   $a3, $s0, 0xFFFF
/* 0BC8 */ srl    $t3, $v0, 16
/* 0BCC */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0BD0 */ sw     $t3, 0x10($sp)
/* 0BD4 */ addiu  $a3, $a3, -0x64
/* 0BD8 */ addiu  $a0, $zero, 0x2
/* 0BDC */ or     $a1, $zero, $zero
/* 0BE0 */ jalr   $t9
/* 0BE4 */ or     $a2, $zero, $zero
/* 0BE8 */ lw     $gp, 0x40($sp)
/* 0BEC */ addiu  $a0, $zero, 0x2
/* 0BF0 */ lw     $t9, GOT_fontClearWindow($gp)
/* 0BF4 */ jalr   $t9
/* 0BF8 */ nop
/* 0BFC */ lw     $gp, 0x40($sp)
/* 0C00 */ addiu  $a0, $zero, 0x2
/* 0C04 */ addiu  $a1, $zero, 0x4
/* 0C08 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0C0C */ jalr   $t9
/* 0C10 */ nop
/* 0C14 */ lw     $gp, 0x40($sp)
/* 0C18 */ addiu  $a0, $zero, 0x2
/* 0C1C */ lw     $t9, GOT_fontSetWindowWrap($gp)
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ lw     $gp, 0x40($sp)
/* 0C2C */ addiu  $t4, $zero, 0xFF
/* 0C30 */ sw     $t4, 0x14($sp)
/* 0C34 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0C38 */ addiu  $a0, $zero, 0x2
/* 0C3C */ addiu  $a1, $zero, 0xFF
/* 0C40 */ addiu  $a2, $zero, 0xFF
/* 0C44 */ addiu  $a3, $zero, 0xFF
/* 0C48 */ jalr   $t9
/* 0C4C */ sw     $zero, 0x10($sp)
/* 0C50 */ lw     $t6, 0x60($sp)
/* 0C54 */ lw     $t5, 0x0($s1)
/* 0C58 */ lw     $gp, 0x40($sp)
/* 0C5C */ lbu    $t7, 0x9($t6)
/* 0C60 */ lw     $t8, 0x8($t5)
/* 0C64 */ addiu  $t1, $zero, 0x1
/* 0C68 */ sll    $t9, $t7, 2
/* 0C6C */ addu   $t0, $t8, $t9
/* 0C70 */ lw     $t9, GOT_fontAddText($gp)
/* 0C74 */ lw     $a3, 0x0($t0)
/* 0C78 */ sw     $zero, 0x14($sp)
/* 0C7C */ sw     $t1, 0x10($sp)
/* 0C80 */ addiu  $a0, $zero, 0x2
/* 0C84 */ addiu  $a1, $zero, 0x45
/* 0C88 */ jalr   $t9
/* 0C8C */ addiu  $a2, $zero, 0x3D
/* 0C90 */ lw     $gp, 0x40($sp)
/* 0C94 */ addiu  $t2, $zero, 0xFF
/* 0C98 */ addiu  $t3, $zero, 0xFF
/* 0C9C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0CA0 */ sw     $t3, 0x14($sp)
/* 0CA4 */ sw     $t2, 0x10($sp)
/* 0CA8 */ addiu  $a0, $zero, 0x2
/* 0CAC */ or     $a1, $zero, $zero
/* 0CB0 */ or     $a2, $zero, $zero
/* 0CB4 */ jalr   $t9
/* 0CB8 */ or     $a3, $zero, $zero
/* 0CBC */ lw     $t6, 0x60($sp)
/* 0CC0 */ lw     $t4, 0x0($s1)
/* 0CC4 */ lw     $gp, 0x40($sp)
/* 0CC8 */ lbu    $t7, 0x9($t6)
/* 0CCC */ lw     $t5, 0x8($t4)
/* 0CD0 */ addiu  $t0, $zero, 0x2
/* 0CD4 */ sll    $t8, $t7, 2
/* 0CD8 */ addu   $t9, $t5, $t8
/* 0CDC */ lw     $a3, 0x0($t9)
/* 0CE0 */ lw     $t9, GOT_fontAddText($gp)
/* 0CE4 */ sw     $zero, 0x14($sp)
/* 0CE8 */ sw     $t0, 0x10($sp)
/* 0CEC */ addiu  $a0, $zero, 0x2
/* 0CF0 */ addiu  $a1, $zero, 0x40
/* 0CF4 */ jalr   $t9
/* 0CF8 */ addiu  $a2, $zero, 0x38
/* 0CFC */ lw     $gp, 0x40($sp)
/* 0D00 */ lw     $a0, 0x80($sp)
/* 0D04 */ or     $a1, $zero, $zero
/* 0D08 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0D0C */ or     $a2, $zero, $zero
/* 0D10 */ addiu  $a3, $zero, 0x2
/* 0D14 */ jalr   $t9
/* 0D18 */ nop
/* 0D1C */ b      .LD7C
/* 0D20 */ lw     $gp, 0x40($sp)
.LD24:
/* 0D24 */ lw     $t9, GOT_menuGetBounds($gp)
/* 0D28 */ addiu  $a1, $sp, 0x6C
/* 0D2C */ addiu  $a2, $sp, 0x78
/* 0D30 */ jalr   $t9
/* 0D34 */ addiu  $a3, $sp, 0x74
/* 0D38 */ lw     $gp, 0x40($sp)
/* 0D3C */ lw     $t1, 0x78($sp)
/* 0D40 */ lw     $t2, 0x74($sp)
/* 0D44 */ lw     $t9, GOT_texDrawRectRows($gp)
/* 0D48 */ lw     $a1, GOT_bss($gp)
/* 0D4C */ addiu  $t3, $zero, 0xFF
/* 0D50 */ addiu  $t4, $zero, 0x2
/* 0D54 */ sw     $t4, 0x1C($sp)
/* 0D58 */ sw     $t3, 0x18($sp)
/* 0D5C */ lw     $a0, 0x80($sp)
/* 0D60 */ or     $a2, $zero, $zero
/* 0D64 */ or     $a3, $zero, $zero
/* 0D68 */ sw     $t1, 0x10($sp)
/* 0D6C */ sw     $t2, 0x14($sp)
/* 0D70 */ jalr   $t9
/* 0D74 */ lw     $a1, %lo(bss_50)($a1)
/* 0D78 */ lw     $gp, 0x40($sp)
.LD7C:
/* 0D7C */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 0D80 */ lw     $a0, 0x80($sp)
/* 0D84 */ lw     $t6, 0x0($t6)
/* 0D88 */ lw     $t7, 0x0($t6)
/* 0D8C */ lw     $t9, 0x10($t7)  # gDLL_picmenu[3]
/* 0D90 */ jalr   $t9
/* 0D94 */ nop
/* 0D98 */ lw     $gp, 0x40($sp)
/* 0D9C */ lw     $a0, 0x80($sp)
/* 0DA0 */ or     $a1, $zero, $zero
/* 0DA4 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0DA8 */ or     $a2, $zero, $zero
/* 0DAC */ addiu  $a3, $zero, 0x1
/* 0DB0 */ jalr   $t9
/* 0DB4 */ nop
/* 0DB8 */ lw     $gp, 0x40($sp)
/* 0DBC */ lw     $a0, 0x80($sp)
/* 0DC0 */ or     $a1, $zero, $zero
/* 0DC4 */ lw     $t9, GOT_fontDrawWindow($gp)
/* 0DC8 */ or     $a2, $zero, $zero
/* 0DCC */ addiu  $a3, $zero, 0x3
/* 0DD0 */ jalr   $t9
/* 0DD4 */ nop
/* 0DD8 */ lw     $gp, 0x40($sp)
/* 0DDC */ lw     $v0, GOT_bss($gp)
/* 0DE0 */ addiu  $v0, $v0, %lo(bss_39)
/* 0DE4 */ lb     $t5, 0x0($v0)
/* 0DE8 */ addiu  $t8, $t5, -0x1
/* 0DEC */ sb     $t8, 0x0($v0)
/* 0DF0 */ lb     $t0, 0x0($v0)
/* 0DF4 */ bgezl  $t0, .LE04
/* 0DF8 */ lw     $ra, 0x44($sp)
/* 0DFC */ sb     $zero, 0x0($v0)
/* 0E00 */ lw     $ra, 0x44($sp)
.LE04:
/* 0E04 */ lw     $s0, 0x24($sp)
/* 0E08 */ lw     $s1, 0x28($sp)
/* 0E0C */ lw     $s2, 0x2C($sp)
/* 0E10 */ lw     $s3, 0x30($sp)
/* 0E14 */ lw     $s4, 0x34($sp)
/* 0E18 */ lw     $s5, 0x38($sp)
/* 0E1C */ lw     $s6, 0x3C($sp)
/* 0E20 */ jr     $ra
/* 0E24 */ addiu  $sp, $sp, 0x80

# Frees text, list and textures.
glabel menuGameselectFree
/* 0E28 */ lui    $gp, 0x0
/* 0E2C */ ori    $gp, $gp, 0x0
/* 0E30 */ nop
/* 0E34 */ addiu  $sp, $sp, -0x28
/* 0E38 */ sw     $s0, 0x18($sp)
/* 0E3C */ lw     $s0, GOT_data($gp)
/* 0E40 */ sw     $ra, 0x24($sp)
/* 0E44 */ sw     $gp, 0x20($sp)
/* 0E48 */ sw     $s1, 0x1C($sp)
/* 0E4C */ sw     $a0, 0x28($sp)
/* 0E50 */ addiu  $s0, $s0, %lo(data_540)
/* 0E54 */ lw     $a1, 0x0($s0)
/* 0E58 */ beqz   $a1, .LE78
/* 0E5C */ nop
/* 0E60 */ lw     $t9, GOT_mmFree($gp)
/* 0E64 */ or     $a0, $a1, $zero
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ lw     $gp, 0x20($sp)
/* 0E74 */ sw     $zero, 0x0($s0)
.LE78:
/* 0E78 */ lw     $s1, GOT_data($gp)
/* 0E7C */ addiu  $s0, $zero, -0x1
/* 0E80 */ addiu  $s1, $s1, %lo(data_544)
/* 0E84 */ lb     $t6, 0x0($s1)
/* 0E88 */ beq    $s0, $t6, .LEB0
/* 0E8C */ nop
/* 0E90 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 0E94 */ lw     $t7, 0x0($t7)
/* 0E98 */ lw     $t8, 0x0($t7)
/* 0E9C */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 0EA0 */ jalr   $t9
/* 0EA4 */ nop
/* 0EA8 */ lw     $gp, 0x20($sp)
/* 0EAC */ sb     $s0, 0x0($s1)
.LEB0:
/* 0EB0 */ lw     $s0, GOT_bss($gp)
/* 0EB4 */ lw     $s1, GOT_bss($gp)
/* 0EB8 */ addiu  $s0, $s0, %lo(bss_80)
/* 0EBC */ addiu  $s1, $s1, %lo(bss_C8)
/* 0EC0 */ lw     $a0, 0x0($s0)
.LEC4:
/* 0EC4 */ beql   $a0, $zero, .LEE4
/* 0EC8 */ addiu  $s0, $s0, 0x4
/* 0ECC */ lw     $t9, GOT_texFreeTexture($gp)
/* 0ED0 */ jalr   $t9
/* 0ED4 */ nop
/* 0ED8 */ lw     $gp, 0x20($sp)
/* 0EDC */ sw     $zero, 0x0($s0)
/* 0EE0 */ addiu  $s0, $s0, 0x4
.LEE4:
/* 0EE4 */ sltu   $at, $s0, $s1
/* 0EE8 */ bnel   $at, $zero, .LEC4
/* 0EEC */ lw     $a0, 0x0($s0)
/* 0EF0 */ lw     $s0, GOT_bss($gp)
/* 0EF4 */ lw     $s1, GOT_bss($gp)
/* 0EF8 */ addiu  $s0, $s0, %lo(bss_70)
/* 0EFC */ addiu  $s1, $s1, %lo(bss_80)
/* 0F00 */ lw     $a0, 0x0($s0)
.LF04:
/* 0F04 */ beql   $a0, $zero, .LF24
/* 0F08 */ addiu  $s0, $s0, 0x4
/* 0F0C */ lw     $t9, GOT_texFreeTexture($gp)
/* 0F10 */ jalr   $t9
/* 0F14 */ nop
/* 0F18 */ lw     $gp, 0x20($sp)
/* 0F1C */ sw     $zero, 0x0($s0)
/* 0F20 */ addiu  $s0, $s0, 0x4
.LF24:
/* 0F24 */ bnel   $s0, $s1, .LF04
/* 0F28 */ lw     $a0, 0x0($s0)
/* 0F2C */ lw     $t9, GOT_texFreeTexture($gp)
/* 0F30 */ lw     $a0, GOT_bss($gp)
/* 0F34 */ jalr   $t9
/* 0F38 */ lw     $a0, %lo(bss_50)($a0)
/* 0F3C */ lw     $gp, 0x20($sp)
/* 0F40 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0F44 */ lw     $a0, GOT_bss($gp)
/* 0F48 */ jalr   $t9
/* 0F4C */ lw     $a0, %lo(bss_54)($a0)
/* 0F50 */ lw     $gp, 0x20($sp)
/* 0F54 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0F58 */ lw     $a0, GOT_bss($gp)
/* 0F5C */ jalr   $t9
/* 0F60 */ lw     $a0, %lo(bss_58)($a0)
/* 0F64 */ lw     $t0, 0x28($sp)
/* 0F68 */ lw     $gp, 0x20($sp)
/* 0F6C */ beql   $t0, $zero, .LFC4
/* 0F70 */ lw     $ra, 0x24($sp)
/* 0F74 */ lw     $t9, GOT_fontUnload($gp)
/* 0F78 */ addiu  $a0, $zero, 0x4
/* 0F7C */ jalr   $t9
/* 0F80 */ nop
/* 0F84 */ lw     $gp, 0x20($sp)
/* 0F88 */ addiu  $a0, $zero, 0x5
/* 0F8C */ lw     $t9, GOT_fontUnload($gp)
/* 0F90 */ jalr   $t9
/* 0F94 */ nop
/* 0F98 */ lw     $gp, 0x20($sp)
/* 0F9C */ or     $a0, $zero, $zero
/* 0FA0 */ lw     $t9, GOT_fontUnload($gp)
/* 0FA4 */ jalr   $t9
/* 0FA8 */ nop
/* 0FAC */ lw     $gp, 0x20($sp)
/* 0FB0 */ lw     $t9, GOT_freeMenuDlls($gp)
/* 0FB4 */ jalr   $t9
/* 0FB8 */ nop
/* 0FBC */ lw     $gp, 0x20($sp)
/* 0FC0 */ lw     $ra, 0x24($sp)
.LFC4:
/* 0FC4 */ lw     $s0, 0x18($sp)
/* 0FC8 */ lw     $s1, 0x1C($sp)
/* 0FCC */ jr     $ra
/* 0FD0 */ addiu  $sp, $sp, 0x28

# Page 0: the three slots, copy and erase.
glabel menuGameselectOpenSlots
/* 0FD4 */ lui    $gp, 0x0
/* 0FD8 */ ori    $gp, $gp, 0x0
/* 0FDC */ nop
/* 0FE0 */ lw     $v0, GOT_data($gp)
/* 0FE4 */ addiu  $sp, $sp, -0x48
/* 0FE8 */ sw     $ra, 0x3C($sp)
/* 0FEC */ sw     $gp, 0x38($sp)
/* 0FF0 */ sw     $a0, 0x48($sp)
/* 0FF4 */ addiu  $v0, $v0, %lo(data_544)
/* 0FF8 */ lb     $t6, 0x0($v0)
/* 0FFC */ addiu  $at, $zero, -0x1
/* 1000 */ beq    $t6, $at, .L102C
/* 1004 */ nop
/* 1008 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 100C */ lw     $t7, 0x0($t7)
/* 1010 */ lw     $t8, 0x0($t7)
/* 1014 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1018 */ jalr   $t9
/* 101C */ nop
/* 1020 */ lw     $gp, 0x38($sp)
/* 1024 */ lw     $v0, GOT_data($gp)
/* 1028 */ addiu  $v0, $v0, %lo(data_544)
.L102C:
/* 102C */ lw     $at, GOT_data($gp)
/* 1030 */ sb     $zero, 0x0($v0)
/* 1034 */ addiu  $t0, $zero, -0x1
/* 1038 */ sb     $t0, %lo(data_548)($at)
/* 103C */ lb     $t1, 0x0($v0)
/* 1040 */ lw     $t3, GOT_data($gp)
/* 1044 */ lw     $t9, GOT_text($gp)
/* 1048 */ sll    $t2, $t1, 2
/* 104C */ subu   $t2, $t2, $t1
/* 1050 */ sll    $t2, $t2, 2
/* 1054 */ addiu  $t3, $t3, %lo(data_4D4)
/* 1058 */ addu   $t4, $t2, $t3
/* 105C */ addiu  $t9, $t9, %lo(menuGameselectReadSlots)
/* 1060 */ jalr   $t9
/* 1064 */ sw     $t4, 0x44($sp)
/* 1068 */ lw     $gp, 0x38($sp)
/* 106C */ lw     $a0, 0x44($sp)
/* 1070 */ lw     $t9, GOT_text($gp)
/* 1074 */ addiu  $t9, $t9, %lo(menuGameselectSetTexts)
/* 1078 */ jalr   $t9
/* 107C */ nop
/* 1080 */ lw     $v0, 0x44($sp)
/* 1084 */ lw     $gp, 0x38($sp)
/* 1088 */ addiu  $t5, $zero, 0x5
/* 108C */ lw     $a0, 0x0($v0)
/* 1090 */ lbu    $a1, 0x8($v0)
/* 1094 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 1098 */ addiu  $t6, $zero, 0x4
/* 109C */ sw     $t6, 0x14($sp)
/* 10A0 */ lw     $t7, 0x0($t7)
/* 10A4 */ sw     $zero, 0x2C($sp)
/* 10A8 */ sw     $zero, 0x28($sp)
/* 10AC */ sw     $zero, 0x24($sp)
/* 10B0 */ sw     $zero, 0x20($sp)
/* 10B4 */ sw     $zero, 0x1C($sp)
/* 10B8 */ sw     $zero, 0x18($sp)
/* 10BC */ sw     $t5, 0x10($sp)
/* 10C0 */ lw     $t8, 0x0($t7)
/* 10C4 */ or     $a2, $zero, $zero
/* 10C8 */ or     $a3, $zero, $zero
/* 10CC */ lw     $t9, 0x4($t8)  # gDLL_picmenu[0]
/* 10D0 */ jalr   $t9
/* 10D4 */ nop
/* 10D8 */ lw     $gp, 0x38($sp)
/* 10DC */ addiu  $t0, $zero, 0x2
/* 10E0 */ lw     $ra, 0x3C($sp)
/* 10E4 */ lw     $at, GOT_bss($gp)
/* 10E8 */ sb     $t0, %lo(bss_39)($at)
/* 10EC */ jr     $ra
/* 10F0 */ addiu  $sp, $sp, 0x48

# Loads each slot and keeps player, name and play time.
glabel menuGameselectReadSlots
/* 10F4 */ lui    $gp, 0x0
/* 10F8 */ ori    $gp, $gp, 0x0
/* 10FC */ nop
/* 1100 */ addiu  $sp, $sp, -0x40
/* 1104 */ sw     $ra, 0x3C($sp)
/* 1108 */ sw     $fp, 0x38($sp)
/* 110C */ sw     $gp, 0x34($sp)
/* 1110 */ sw     $s7, 0x30($sp)
/* 1114 */ sw     $s6, 0x2C($sp)
/* 1118 */ sw     $s5, 0x28($sp)
/* 111C */ sw     $s4, 0x24($sp)
/* 1120 */ sw     $s3, 0x20($sp)
/* 1124 */ sw     $s2, 0x1C($sp)
/* 1128 */ sw     $s1, 0x18($sp)
/* 112C */ sw     $s0, 0x14($sp)
/* 1130 */ lw     $s0, GOT_bss($gp)
/* 1134 */ or     $s6, $zero, $zero
/* 1138 */ addiu  $fp, $zero, 0x1
/* 113C */ lw     $s7, GOT_gDLL_gameplay($gp)
/* 1140 */ addiu  $s0, $s0, %lo(bss_0)
.L1144:
/* 1144 */ lw     $t8, 0x0($s7)
/* 1148 */ sll    $s1, $s6, 24
/* 114C */ sra    $t6, $s1, 24
/* 1150 */ lw     $t9, 0x0($t8)
/* 1154 */ sll    $a0, $t6, 24
/* 1158 */ sra    $t7, $a0, 24
/* 115C */ lw     $t9, 0xC($t9)  # gDLL_gameplay[2]
/* 1160 */ or     $a0, $t7, $zero
/* 1164 */ or     $s1, $t6, $zero
/* 1168 */ jalr   $t9
/* 116C */ or     $a1, $zero, $zero
/* 1170 */ andi   $t0, $v0, 0xFF
/* 1174 */ bnez   $t0, .L11C0
/* 1178 */ lw     $gp, 0x34($sp)
/* 117C */ lw     $t2, 0x0($s7)
/* 1180 */ sll    $a0, $s1, 24
/* 1184 */ sra    $t1, $a0, 24
/* 1188 */ lw     $t3, 0x0($t2)
/* 118C */ or     $a0, $t1, $zero
/* 1190 */ lw     $t9, 0x4($t3)  # gDLL_gameplay[0]
/* 1194 */ jalr   $t9
/* 1198 */ nop
/* 119C */ lw     $gp, 0x34($sp)
/* 11A0 */ or     $a0, $s0, $zero
/* 11A4 */ addiu  $a1, $zero, 0x12
/* 11A8 */ lw     $t9, GOT_bzero($gp)
/* 11AC */ jalr   $t9
/* 11B0 */ nop
/* 11B4 */ lw     $gp, 0x34($sp)
/* 11B8 */ b      .L1284
/* 11BC */ sb     $fp, 0x0($s0)
.L11C0:
/* 11C0 */ lw     $t4, 0x0($s7)
/* 11C4 */ lw     $t5, 0x0($t4)
/* 11C8 */ lw     $t9, 0x88($t5)  # gDLL_gameplay[33]
/* 11CC */ jalr   $t9
/* 11D0 */ nop
/* 11D4 */ lbu    $t6, 0x2F6($v0)
/* 11D8 */ lw     $gp, 0x34($sp)
/* 11DC */ or     $s1, $v0, $zero
/* 11E0 */ bnez   $t6, .L1268
/* 11E4 */ nop
/* 11E8 */ lbu    $t7, 0x2F7($v0)
/* 11EC */ addiu  $a0, $zero, 0x489
/* 11F0 */ addiu  $s2, $s0, 0xC
/* 11F4 */ sb     $t7, 0x1($s0)
/* 11F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 11FC */ addiu  $s3, $s0, 0x4
/* 1200 */ addiu  $s4, $s0, 0x6
/* 1204 */ jalr   $t9
/* 1208 */ addiu  $s5, $s0, 0x8
/* 120C */ lw     $gp, 0x34($sp)
/* 1210 */ sb     $v0, 0x2($s0)
/* 1214 */ sb     $zero, 0x3($s0)
/* 1218 */ lw     $t8, GOT_gDLL_newday($gp)
/* 121C */ lwc1   $f12, 0x2FC($s1)
/* 1220 */ or     $a1, $s3, $zero
/* 1224 */ lw     $t8, 0x0($t8)
/* 1228 */ or     $a2, $s4, $zero
/* 122C */ or     $a3, $s5, $zero
/* 1230 */ lw     $t0, 0x0($t8)
/* 1234 */ lw     $t9, 0x30($t0)  # gDLL_newday[11]
/* 1238 */ jalr   $t9
/* 123C */ nop
/* 1240 */ lw     $gp, 0x34($sp)
/* 1244 */ sh     $zero, 0xA($s0)
/* 1248 */ sb     $zero, 0x0($s0)
/* 124C */ lw     $t9, GOT_bcopy($gp)
/* 1250 */ addiu  $a0, $s1, 0x2F0
/* 1254 */ or     $a1, $s2, $zero
/* 1258 */ jalr   $t9
/* 125C */ addiu  $a2, $zero, 0x5
/* 1260 */ b      .L1284
/* 1264 */ lw     $gp, 0x34($sp)
.L1268:
/* 1268 */ lw     $t9, GOT_bzero($gp)
/* 126C */ or     $a0, $s0, $zero
/* 1270 */ addiu  $a1, $zero, 0x12
/* 1274 */ jalr   $t9
/* 1278 */ nop
/* 127C */ lw     $gp, 0x34($sp)
/* 1280 */ sb     $fp, 0x0($s0)
.L1284:
/* 1284 */ addiu  $s6, $s6, 0x1
/* 1288 */ addiu  $at, $zero, 0x3
/* 128C */ bne    $s6, $at, .L1144
/* 1290 */ addiu  $s0, $s0, 0x12
/* 1294 */ lw     $ra, 0x3C($sp)
/* 1298 */ lw     $s0, 0x14($sp)
/* 129C */ lw     $s1, 0x18($sp)
/* 12A0 */ lw     $s2, 0x1C($sp)
/* 12A4 */ lw     $s3, 0x20($sp)
/* 12A8 */ lw     $s4, 0x24($sp)
/* 12AC */ lw     $s5, 0x28($sp)
/* 12B0 */ lw     $s6, 0x2C($sp)
/* 12B4 */ lw     $s7, 0x30($sp)
/* 12B8 */ lw     $fp, 0x38($sp)
/* 12BC */ jr     $ra
/* 12C0 */ addiu  $sp, $sp, 0x40

# Page 1: PLAY THIS GAME?
glabel menuGameselectOpenPlay
/* 12C4 */ lui    $gp, 0x0
/* 12C8 */ ori    $gp, $gp, 0x0
/* 12CC */ nop
/* 12D0 */ lw     $v0, GOT_data($gp)
/* 12D4 */ addiu  $sp, $sp, -0x48
/* 12D8 */ sw     $ra, 0x3C($sp)
/* 12DC */ sw     $gp, 0x38($sp)
/* 12E0 */ addiu  $v0, $v0, %lo(data_544)
/* 12E4 */ lb     $t6, 0x0($v0)
/* 12E8 */ addiu  $at, $zero, -0x1
/* 12EC */ beql   $t6, $at, .L131C
/* 12F0 */ addiu  $t0, $zero, 0x1
/* 12F4 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 12F8 */ lw     $t7, 0x0($t7)
/* 12FC */ lw     $t8, 0x0($t7)
/* 1300 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1304 */ jalr   $t9
/* 1308 */ nop
/* 130C */ lw     $gp, 0x38($sp)
/* 1310 */ lw     $v0, GOT_data($gp)
/* 1314 */ addiu  $v0, $v0, %lo(data_544)
/* 1318 */ addiu  $t0, $zero, 0x1
.L131C:
/* 131C */ sb     $t0, 0x0($v0)
/* 1320 */ lb     $t1, 0x0($v0)
/* 1324 */ lw     $t3, GOT_data($gp)
/* 1328 */ lw     $t9, GOT_text($gp)
/* 132C */ sll    $t2, $t1, 2
/* 1330 */ subu   $t2, $t2, $t1
/* 1334 */ sll    $t2, $t2, 2
/* 1338 */ addiu  $t3, $t3, %lo(data_4D4)
/* 133C */ addu   $a0, $t2, $t3
/* 1340 */ addiu  $t9, $t9, %lo(menuGameselectSetTexts)
/* 1344 */ jalr   $t9
/* 1348 */ sw     $a0, 0x44($sp)
/* 134C */ lw     $v0, 0x44($sp)
/* 1350 */ lw     $gp, 0x38($sp)
/* 1354 */ addiu  $t4, $zero, 0x5
/* 1358 */ lw     $a0, 0x0($v0)
/* 135C */ lbu    $a1, 0x8($v0)
/* 1360 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 1364 */ addiu  $t5, $zero, 0x4
/* 1368 */ sw     $t5, 0x14($sp)
/* 136C */ lw     $t6, 0x0($t6)
/* 1370 */ sw     $zero, 0x2C($sp)
/* 1374 */ sw     $zero, 0x28($sp)
/* 1378 */ sw     $zero, 0x24($sp)
/* 137C */ sw     $zero, 0x20($sp)
/* 1380 */ sw     $zero, 0x1C($sp)
/* 1384 */ sw     $zero, 0x18($sp)
/* 1388 */ sw     $t4, 0x10($sp)
/* 138C */ lw     $t7, 0x0($t6)
/* 1390 */ or     $a2, $zero, $zero
/* 1394 */ or     $a3, $zero, $zero
/* 1398 */ lw     $t9, 0x4($t7)  # gDLL_picmenu[0]
/* 139C */ jalr   $t9
/* 13A0 */ nop
/* 13A4 */ lw     $gp, 0x38($sp)
/* 13A8 */ addiu  $t8, $zero, 0x2
/* 13AC */ lw     $ra, 0x3C($sp)
/* 13B0 */ lw     $at, GOT_bss($gp)
/* 13B4 */ sb     $t8, %lo(bss_39)($at)
/* 13B8 */ jr     $ra
/* 13BC */ addiu  $sp, $sp, 0x48

# Page 2: which slot to copy.
glabel menuGameselectOpenCopyFrom
/* 13C0 */ lui    $gp, 0x0
/* 13C4 */ ori    $gp, $gp, 0x0
/* 13C8 */ nop
/* 13CC */ lw     $a1, GOT_data($gp)
/* 13D0 */ addiu  $sp, $sp, -0x40
/* 13D4 */ sw     $ra, 0x3C($sp)
/* 13D8 */ sw     $gp, 0x38($sp)
/* 13DC */ sw     $s0, 0x34($sp)
/* 13E0 */ addiu  $a1, $a1, %lo(data_544)
/* 13E4 */ lb     $t6, 0x0($a1)
/* 13E8 */ addiu  $at, $zero, -0x1
/* 13EC */ beq    $t6, $at, .L1418
/* 13F0 */ nop
/* 13F4 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 13F8 */ lw     $t7, 0x0($t7)
/* 13FC */ lw     $t8, 0x0($t7)
/* 1400 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1404 */ jalr   $t9
/* 1408 */ nop
/* 140C */ lw     $gp, 0x38($sp)
/* 1410 */ lw     $a1, GOT_data($gp)
/* 1414 */ addiu  $a1, $a1, %lo(data_544)
.L1418:
/* 1418 */ lw     $at, GOT_data($gp)
/* 141C */ addiu  $t0, $zero, 0x2
/* 1420 */ sb     $t0, 0x0($a1)
/* 1424 */ addiu  $t1, $zero, -0x1
/* 1428 */ sb     $t1, %lo(data_548)($at)
/* 142C */ lb     $t2, 0x0($a1)
/* 1430 */ lw     $t4, GOT_data($gp)
/* 1434 */ lw     $a0, GOT_bss($gp)
/* 1438 */ sll    $t3, $t2, 2
/* 143C */ subu   $t3, $t3, $t2
/* 1440 */ sll    $t3, $t3, 2
/* 1444 */ addiu  $t4, $t4, %lo(data_4D4)
/* 1448 */ addu   $s0, $t3, $t4
/* 144C */ addiu  $a1, $zero, 0xB4
/* 1450 */ or     $v1, $zero, $zero
/* 1454 */ addiu  $a2, $zero, -0x821
/* 1458 */ addiu  $a0, $a0, %lo(bss_0)
.L145C:
/* 145C */ lbu    $t5, 0x0($a0)
/* 1460 */ beql   $t5, $zero, .L1484
/* 1464 */ lw     $t9, 0x0($s0)
/* 1468 */ lw     $t6, 0x0($s0)
/* 146C */ addu   $v0, $t6, $v1
/* 1470 */ lhu    $t7, 0x16($v0)
/* 1474 */ ori    $t8, $t7, 0x820
/* 1478 */ b      .L1494
/* 147C */ sh     $t8, 0x16($v0)
/* 1480 */ lw     $t9, 0x0($s0)
.L1484:
/* 1484 */ addu   $v0, $t9, $v1
/* 1488 */ lhu    $t0, 0x16($v0)
/* 148C */ and    $t1, $t0, $a2
/* 1490 */ sh     $t1, 0x16($v0)
.L1494:
/* 1494 */ addiu  $v1, $v1, 0x3C
/* 1498 */ bne    $v1, $a1, .L145C
/* 149C */ addiu  $a0, $a0, 0x12
/* 14A0 */ lw     $t9, GOT_text($gp)
/* 14A4 */ or     $a0, $s0, $zero
/* 14A8 */ addiu  $t9, $t9, %lo(menuGameselectSetTexts)
/* 14AC */ jalr   $t9
/* 14B0 */ nop
/* 14B4 */ lw     $gp, 0x38($sp)
/* 14B8 */ lw     $a0, 0x0($s0)
/* 14BC */ lbu    $a1, 0x8($s0)
/* 14C0 */ lw     $t4, GOT_gDLL_picmenu($gp)
/* 14C4 */ addiu  $t2, $zero, 0x5
/* 14C8 */ addiu  $t3, $zero, 0x4
/* 14CC */ lw     $t4, 0x0($t4)
/* 14D0 */ sw     $t3, 0x14($sp)
/* 14D4 */ sw     $t2, 0x10($sp)
/* 14D8 */ sw     $zero, 0x2C($sp)
/* 14DC */ sw     $zero, 0x28($sp)
/* 14E0 */ sw     $zero, 0x24($sp)
/* 14E4 */ sw     $zero, 0x20($sp)
/* 14E8 */ sw     $zero, 0x1C($sp)
/* 14EC */ sw     $zero, 0x18($sp)
/* 14F0 */ lw     $t5, 0x0($t4)
/* 14F4 */ or     $a2, $zero, $zero
/* 14F8 */ or     $a3, $zero, $zero
/* 14FC */ lw     $t9, 0x4($t5)  # gDLL_picmenu[0]
/* 1500 */ jalr   $t9
/* 1504 */ nop
/* 1508 */ lw     $gp, 0x38($sp)
/* 150C */ addiu  $t6, $zero, 0x2
/* 1510 */ lw     $ra, 0x3C($sp)
/* 1514 */ lw     $at, GOT_bss($gp)
/* 1518 */ sb     $t6, %lo(bss_39)($at)
/* 151C */ lw     $s0, 0x34($sp)
/* 1520 */ jr     $ra
/* 1524 */ addiu  $sp, $sp, 0x40

# Page 3: where to copy it; leaves out the source.
glabel menuGameselectOpenCopyTo
/* 1528 */ lui    $gp, 0x0
/* 152C */ ori    $gp, $gp, 0x0
/* 1530 */ nop
/* 1534 */ lw     $v0, GOT_data($gp)
/* 1538 */ addiu  $sp, $sp, -0x40
/* 153C */ sw     $ra, 0x3C($sp)
/* 1540 */ sw     $gp, 0x38($sp)
/* 1544 */ sw     $s0, 0x34($sp)
/* 1548 */ addiu  $v0, $v0, %lo(data_544)
/* 154C */ lb     $t6, 0x0($v0)
/* 1550 */ addiu  $at, $zero, -0x1
/* 1554 */ beql   $t6, $at, .L1584
/* 1558 */ addiu  $a3, $zero, 0x3
/* 155C */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 1560 */ lw     $t7, 0x0($t7)
/* 1564 */ lw     $t8, 0x0($t7)
/* 1568 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 156C */ jalr   $t9
/* 1570 */ nop
/* 1574 */ lw     $gp, 0x38($sp)
/* 1578 */ lw     $v0, GOT_data($gp)
/* 157C */ addiu  $v0, $v0, %lo(data_544)
/* 1580 */ addiu  $a3, $zero, 0x3
.L1584:
/* 1584 */ sb     $a3, 0x0($v0)
/* 1588 */ lb     $t4, 0x0($v0)
/* 158C */ lw     $t6, GOT_data($gp)
/* 1590 */ lw     $t1, GOT_bss($gp)
/* 1594 */ lw     $t0, GOT_data($gp)
/* 1598 */ sll    $t5, $t4, 2
/* 159C */ subu   $t5, $t5, $t4
/* 15A0 */ sll    $t5, $t5, 2
/* 15A4 */ addiu  $t6, $t6, %lo(data_4D4)
/* 15A8 */ addu   $s0, $t5, $t6
/* 15AC */ or     $a1, $zero, $zero
/* 15B0 */ or     $v1, $zero, $zero
/* 15B4 */ addiu  $t3, $zero, -0x821
/* 15B8 */ addiu  $t2, $zero, 0x12
/* 15BC */ addiu  $t1, $t1, %lo(bss_0)
/* 15C0 */ addiu  $t0, $t0, %lo(data_548)
/* 15C4 */ lb     $t7, 0x0($t0)
.L15C8:
/* 15C8 */ beql   $v1, $t7, .L1648
/* 15CC */ addiu  $v1, $v1, 0x1
/* 15D0 */ multu  $v1, $t2
/* 15D4 */ lw     $t4, 0x4($s0)
/* 15D8 */ addiu  $t8, $zero, -0x1
/* 15DC */ subu   $t9, $t8, $v1
/* 15E0 */ lw     $t6, GOT_bss($gp)
/* 15E4 */ addu   $t5, $t4, $a1
/* 15E8 */ sb     $t9, 0x0($t5)
/* 15EC */ sll    $a2, $a1, 4
/* 15F0 */ addiu  $t6, $t6, %lo(bss_36)
/* 15F4 */ addu   $a0, $a1, $t6
/* 15F8 */ mflo   $t7
/* 15FC */ addu   $t8, $t1, $t7
/* 1600 */ lbu    $t4, 0x0($t8)
/* 1604 */ subu   $a2, $a2, $a1
/* 1608 */ sll    $a2, $a2, 2
/* 160C */ bnez   $t4, .L162C
/* 1610 */ addiu  $a1, $a1, 0x1
/* 1614 */ lw     $t9, 0x0($s0)
/* 1618 */ addu   $v0, $t9, $a2
/* 161C */ lhu    $t5, 0x16($v0)
/* 1620 */ ori    $t6, $t5, 0x820
/* 1624 */ b      .L1640
/* 1628 */ sh     $t6, 0x16($v0)
.L162C:
/* 162C */ lw     $t7, 0x0($s0)
/* 1630 */ addu   $v0, $t7, $a2
/* 1634 */ lhu    $t8, 0x16($v0)
/* 1638 */ and    $t4, $t8, $t3
/* 163C */ sh     $t4, 0x16($v0)
.L1640:
/* 1640 */ sb     $v1, 0x0($a0)
/* 1644 */ addiu  $v1, $v1, 0x1
.L1648:
/* 1648 */ bnel   $v1, $a3, .L15C8
/* 164C */ lb     $t7, 0x0($t0)
/* 1650 */ lw     $t9, GOT_text($gp)
/* 1654 */ or     $a0, $s0, $zero
/* 1658 */ addiu  $t9, $t9, %lo(menuGameselectSetTexts)
/* 165C */ jalr   $t9
/* 1660 */ nop
/* 1664 */ lw     $gp, 0x38($sp)
/* 1668 */ lw     $a0, 0x0($s0)
/* 166C */ lbu    $a1, 0x8($s0)
/* 1670 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 1674 */ addiu  $t9, $zero, 0x5
/* 1678 */ addiu  $t5, $zero, 0x4
/* 167C */ lw     $t6, 0x0($t6)
/* 1680 */ sw     $t5, 0x14($sp)
/* 1684 */ sw     $t9, 0x10($sp)
/* 1688 */ sw     $zero, 0x2C($sp)
/* 168C */ sw     $zero, 0x28($sp)
/* 1690 */ sw     $zero, 0x24($sp)
/* 1694 */ sw     $zero, 0x20($sp)
/* 1698 */ sw     $zero, 0x1C($sp)
/* 169C */ sw     $zero, 0x18($sp)
/* 16A0 */ lw     $t7, 0x0($t6)
/* 16A4 */ or     $a2, $zero, $zero
/* 16A8 */ or     $a3, $zero, $zero
/* 16AC */ lw     $t9, 0x4($t7)  # gDLL_picmenu[0]
/* 16B0 */ jalr   $t9
/* 16B4 */ nop
/* 16B8 */ lw     $gp, 0x38($sp)
/* 16BC */ addiu  $t8, $zero, 0x2
/* 16C0 */ lw     $ra, 0x3C($sp)
/* 16C4 */ lw     $at, GOT_bss($gp)
/* 16C8 */ sb     $t8, %lo(bss_39)($at)
/* 16CC */ lw     $s0, 0x34($sp)
/* 16D0 */ jr     $ra
/* 16D4 */ addiu  $sp, $sp, 0x40

# Page 4: copy, yes or no.
glabel menuGameselectOpenCopyConfirm
/* 16D8 */ lui    $gp, 0x0
/* 16DC */ ori    $gp, $gp, 0x0
/* 16E0 */ nop
/* 16E4 */ lw     $v0, GOT_data($gp)
/* 16E8 */ addiu  $sp, $sp, -0x48
/* 16EC */ sw     $ra, 0x3C($sp)
/* 16F0 */ sw     $gp, 0x38($sp)
/* 16F4 */ addiu  $v0, $v0, %lo(data_544)
/* 16F8 */ lb     $t6, 0x0($v0)
/* 16FC */ addiu  $at, $zero, -0x1
/* 1700 */ beql   $t6, $at, .L1730
/* 1704 */ addiu  $t0, $zero, 0x4
/* 1708 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 170C */ lw     $t7, 0x0($t7)
/* 1710 */ lw     $t8, 0x0($t7)
/* 1714 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1718 */ jalr   $t9
/* 171C */ nop
/* 1720 */ lw     $gp, 0x38($sp)
/* 1724 */ lw     $v0, GOT_data($gp)
/* 1728 */ addiu  $v0, $v0, %lo(data_544)
/* 172C */ addiu  $t0, $zero, 0x4
.L1730:
/* 1730 */ sb     $t0, 0x0($v0)
/* 1734 */ lb     $t1, 0x0($v0)
/* 1738 */ lw     $t3, GOT_data($gp)
/* 173C */ lw     $t9, GOT_text($gp)
/* 1740 */ sll    $t2, $t1, 2
/* 1744 */ subu   $t2, $t2, $t1
/* 1748 */ sll    $t2, $t2, 2
/* 174C */ addiu  $t3, $t3, %lo(data_4D4)
/* 1750 */ addu   $a0, $t2, $t3
/* 1754 */ addiu  $t9, $t9, %lo(menuGameselectSetTexts)
/* 1758 */ jalr   $t9
/* 175C */ sw     $a0, 0x44($sp)
/* 1760 */ lw     $v0, 0x44($sp)
/* 1764 */ lw     $gp, 0x38($sp)
/* 1768 */ addiu  $t4, $zero, 0x5
/* 176C */ lw     $a0, 0x0($v0)
/* 1770 */ lbu    $a1, 0x8($v0)
/* 1774 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 1778 */ addiu  $t5, $zero, 0x4
/* 177C */ sw     $t5, 0x14($sp)
/* 1780 */ lw     $t6, 0x0($t6)
/* 1784 */ sw     $zero, 0x2C($sp)
/* 1788 */ sw     $zero, 0x28($sp)
/* 178C */ sw     $zero, 0x24($sp)
/* 1790 */ sw     $zero, 0x20($sp)
/* 1794 */ sw     $zero, 0x1C($sp)
/* 1798 */ sw     $zero, 0x18($sp)
/* 179C */ sw     $t4, 0x10($sp)
/* 17A0 */ lw     $t7, 0x0($t6)
/* 17A4 */ or     $a2, $zero, $zero
/* 17A8 */ or     $a3, $zero, $zero
/* 17AC */ lw     $t9, 0x4($t7)  # gDLL_picmenu[0]
/* 17B0 */ jalr   $t9
/* 17B4 */ nop
/* 17B8 */ lw     $gp, 0x38($sp)
/* 17BC */ addiu  $t8, $zero, 0x2
/* 17C0 */ lw     $ra, 0x3C($sp)
/* 17C4 */ lw     $at, GOT_bss($gp)
/* 17C8 */ sb     $t8, %lo(bss_39)($at)
/* 17CC */ jr     $ra
/* 17D0 */ addiu  $sp, $sp, 0x48

# Page 5: which slot to erase.
glabel menuGameselectOpenErase
/* 17D4 */ lui    $gp, 0x0
/* 17D8 */ ori    $gp, $gp, 0x0
/* 17DC */ nop
/* 17E0 */ lw     $v0, GOT_data($gp)
/* 17E4 */ addiu  $sp, $sp, -0x40
/* 17E8 */ sw     $ra, 0x3C($sp)
/* 17EC */ sw     $gp, 0x38($sp)
/* 17F0 */ sw     $s0, 0x34($sp)
/* 17F4 */ addiu  $v0, $v0, %lo(data_544)
/* 17F8 */ lb     $t6, 0x0($v0)
/* 17FC */ addiu  $at, $zero, -0x1
/* 1800 */ beq    $t6, $at, .L182C
/* 1804 */ nop
/* 1808 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 180C */ lw     $t7, 0x0($t7)
/* 1810 */ lw     $t8, 0x0($t7)
/* 1814 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1818 */ jalr   $t9
/* 181C */ nop
/* 1820 */ lw     $gp, 0x38($sp)
/* 1824 */ lw     $v0, GOT_data($gp)
/* 1828 */ addiu  $v0, $v0, %lo(data_544)
.L182C:
/* 182C */ lw     $at, GOT_data($gp)
/* 1830 */ addiu  $t0, $zero, 0x5
/* 1834 */ sb     $t0, 0x0($v0)
/* 1838 */ addiu  $t1, $zero, -0x1
/* 183C */ sb     $t1, %lo(data_548)($at)
/* 1840 */ lb     $t2, 0x0($v0)
/* 1844 */ lw     $t4, GOT_data($gp)
/* 1848 */ lw     $t9, GOT_text($gp)
/* 184C */ sll    $t3, $t2, 2
/* 1850 */ subu   $t3, $t3, $t2
/* 1854 */ sll    $t3, $t3, 2
/* 1858 */ addiu  $t4, $t4, %lo(data_4D4)
/* 185C */ addu   $s0, $t3, $t4
/* 1860 */ addiu  $t9, $t9, %lo(menuGameselectSetTexts)
/* 1864 */ jalr   $t9
/* 1868 */ or     $a0, $s0, $zero
/* 186C */ lw     $gp, 0x38($sp)
/* 1870 */ or     $v1, $zero, $zero
/* 1874 */ addiu  $a2, $zero, -0x821
/* 1878 */ lw     $a0, GOT_bss($gp)
/* 187C */ addiu  $a1, $zero, 0xB4
/* 1880 */ addiu  $t2, $zero, 0x5
/* 1884 */ addiu  $a0, $a0, %lo(bss_0)
.L1888:
/* 1888 */ lbu    $t5, 0x0($a0)
/* 188C */ beql   $t5, $zero, .L18B0
/* 1890 */ lw     $t9, 0x0($s0)
/* 1894 */ lw     $t6, 0x0($s0)
/* 1898 */ addu   $v0, $t6, $v1
/* 189C */ lhu    $t7, 0x16($v0)
/* 18A0 */ ori    $t8, $t7, 0x820
/* 18A4 */ b      .L18C0
/* 18A8 */ sh     $t8, 0x16($v0)
/* 18AC */ lw     $t9, 0x0($s0)
.L18B0:
/* 18B0 */ addu   $v0, $t9, $v1
/* 18B4 */ lhu    $t0, 0x16($v0)
/* 18B8 */ and    $t1, $t0, $a2
/* 18BC */ sh     $t1, 0x16($v0)
.L18C0:
/* 18C0 */ addiu  $v1, $v1, 0x3C
/* 18C4 */ bne    $v1, $a1, .L1888
/* 18C8 */ addiu  $a0, $a0, 0x12
/* 18CC */ lw     $a0, 0x0($s0)
/* 18D0 */ lbu    $a1, 0x8($s0)
/* 18D4 */ lw     $t4, GOT_gDLL_picmenu($gp)
/* 18D8 */ addiu  $t3, $zero, 0x4
/* 18DC */ sw     $t3, 0x14($sp)
/* 18E0 */ lw     $t4, 0x0($t4)
/* 18E4 */ sw     $zero, 0x2C($sp)
/* 18E8 */ sw     $zero, 0x28($sp)
/* 18EC */ sw     $zero, 0x24($sp)
/* 18F0 */ sw     $zero, 0x20($sp)
/* 18F4 */ sw     $zero, 0x1C($sp)
/* 18F8 */ sw     $zero, 0x18($sp)
/* 18FC */ sw     $t2, 0x10($sp)
/* 1900 */ lw     $t5, 0x0($t4)
/* 1904 */ or     $a2, $zero, $zero
/* 1908 */ or     $a3, $zero, $zero
/* 190C */ lw     $t9, 0x4($t5)  # gDLL_picmenu[0]
/* 1910 */ jalr   $t9
/* 1914 */ nop
/* 1918 */ lw     $gp, 0x38($sp)
/* 191C */ addiu  $t6, $zero, 0x2
/* 1920 */ lw     $ra, 0x3C($sp)
/* 1924 */ lw     $at, GOT_bss($gp)
/* 1928 */ sb     $t6, %lo(bss_39)($at)
/* 192C */ lw     $s0, 0x34($sp)
/* 1930 */ jr     $ra
/* 1934 */ addiu  $sp, $sp, 0x40

# Page 6: erase, yes or no.
glabel menuGameselectOpenEraseConfirm
/* 1938 */ lui    $gp, 0x0
/* 193C */ ori    $gp, $gp, 0x0
/* 1940 */ nop
/* 1944 */ lw     $v0, GOT_data($gp)
/* 1948 */ addiu  $sp, $sp, -0x48
/* 194C */ sw     $ra, 0x3C($sp)
/* 1950 */ sw     $gp, 0x38($sp)
/* 1954 */ addiu  $v0, $v0, %lo(data_544)
/* 1958 */ lb     $t6, 0x0($v0)
/* 195C */ addiu  $at, $zero, -0x1
/* 1960 */ beql   $t6, $at, .L1990
/* 1964 */ addiu  $t0, $zero, 0x6
/* 1968 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 196C */ lw     $t7, 0x0($t7)
/* 1970 */ lw     $t8, 0x0($t7)
/* 1974 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1978 */ jalr   $t9
/* 197C */ nop
/* 1980 */ lw     $gp, 0x38($sp)
/* 1984 */ lw     $v0, GOT_data($gp)
/* 1988 */ addiu  $v0, $v0, %lo(data_544)
/* 198C */ addiu  $t0, $zero, 0x6
.L1990:
/* 1990 */ sb     $t0, 0x0($v0)
/* 1994 */ lb     $t1, 0x0($v0)
/* 1998 */ lw     $t3, GOT_data($gp)
/* 199C */ lw     $t9, GOT_text($gp)
/* 19A0 */ sll    $t2, $t1, 2
/* 19A4 */ subu   $t2, $t2, $t1
/* 19A8 */ sll    $t2, $t2, 2
/* 19AC */ addiu  $t3, $t3, %lo(data_4D4)
/* 19B0 */ addu   $a0, $t2, $t3
/* 19B4 */ addiu  $t9, $t9, %lo(menuGameselectSetTexts)
/* 19B8 */ jalr   $t9
/* 19BC */ sw     $a0, 0x44($sp)
/* 19C0 */ lw     $v0, 0x44($sp)
/* 19C4 */ lw     $gp, 0x38($sp)
/* 19C8 */ addiu  $t4, $zero, 0x5
/* 19CC */ lw     $a0, 0x0($v0)
/* 19D0 */ lbu    $a1, 0x8($v0)
/* 19D4 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 19D8 */ addiu  $t5, $zero, 0x4
/* 19DC */ sw     $t5, 0x14($sp)
/* 19E0 */ lw     $t6, 0x0($t6)
/* 19E4 */ sw     $zero, 0x2C($sp)
/* 19E8 */ sw     $zero, 0x28($sp)
/* 19EC */ sw     $zero, 0x24($sp)
/* 19F0 */ sw     $zero, 0x20($sp)
/* 19F4 */ sw     $zero, 0x1C($sp)
/* 19F8 */ sw     $zero, 0x18($sp)
/* 19FC */ sw     $t4, 0x10($sp)
/* 1A00 */ lw     $t7, 0x0($t6)
/* 1A04 */ addiu  $a2, $zero, 0x1
/* 1A08 */ or     $a3, $zero, $zero
/* 1A0C */ lw     $t9, 0x4($t7)  # gDLL_picmenu[0]
/* 1A10 */ jalr   $t9
/* 1A14 */ nop
/* 1A18 */ lw     $gp, 0x38($sp)
/* 1A1C */ addiu  $t8, $zero, 0x2
/* 1A20 */ lw     $ra, 0x3C($sp)
/* 1A24 */ lw     $at, GOT_bss($gp)
/* 1A28 */ sb     $t8, %lo(bss_39)($at)
/* 1A2C */ jr     $ra
/* 1A30 */ addiu  $sp, $sp, 0x48

# Page 7: the last tasks, before the game goes on.
glabel menuGameselectOpenTasks
/* 1A34 */ lui    $gp, 0x0
/* 1A38 */ ori    $gp, $gp, 0x0
/* 1A3C */ nop
/* 1A40 */ lw     $v0, GOT_data($gp)
/* 1A44 */ addiu  $sp, $sp, -0x48
/* 1A48 */ sw     $ra, 0x3C($sp)
/* 1A4C */ sw     $gp, 0x38($sp)
/* 1A50 */ addiu  $v0, $v0, %lo(data_544)
/* 1A54 */ lb     $t6, 0x0($v0)
/* 1A58 */ addiu  $at, $zero, -0x1
/* 1A5C */ beql   $t6, $at, .L1A8C
/* 1A60 */ addiu  $t0, $zero, 0x7
/* 1A64 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 1A68 */ lw     $t7, 0x0($t7)
/* 1A6C */ lw     $t8, 0x0($t7)
/* 1A70 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1A74 */ jalr   $t9
/* 1A78 */ nop
/* 1A7C */ lw     $gp, 0x38($sp)
/* 1A80 */ lw     $v0, GOT_data($gp)
/* 1A84 */ addiu  $v0, $v0, %lo(data_544)
/* 1A88 */ addiu  $t0, $zero, 0x7
.L1A8C:
/* 1A8C */ sb     $t0, 0x0($v0)
/* 1A90 */ lb     $t1, 0x0($v0)
/* 1A94 */ lw     $t3, GOT_data($gp)
/* 1A98 */ lw     $t9, GOT_text($gp)
/* 1A9C */ sll    $t2, $t1, 2
/* 1AA0 */ subu   $t2, $t2, $t1
/* 1AA4 */ sll    $t2, $t2, 2
/* 1AA8 */ addiu  $t3, $t3, %lo(data_4D4)
/* 1AAC */ addu   $a0, $t2, $t3
/* 1AB0 */ addiu  $t9, $t9, %lo(menuGameselectSetTexts)
/* 1AB4 */ jalr   $t9
/* 1AB8 */ sw     $a0, 0x44($sp)
/* 1ABC */ lw     $v0, 0x44($sp)
/* 1AC0 */ lw     $gp, 0x38($sp)
/* 1AC4 */ addiu  $t4, $zero, 0x5
/* 1AC8 */ lw     $a0, 0x0($v0)
/* 1ACC */ lbu    $a1, 0x8($v0)
/* 1AD0 */ lw     $t6, GOT_gDLL_picmenu($gp)
/* 1AD4 */ addiu  $t5, $zero, 0x4
/* 1AD8 */ sw     $t5, 0x14($sp)
/* 1ADC */ lw     $t6, 0x0($t6)
/* 1AE0 */ sw     $zero, 0x2C($sp)
/* 1AE4 */ sw     $zero, 0x28($sp)
/* 1AE8 */ sw     $zero, 0x24($sp)
/* 1AEC */ sw     $zero, 0x20($sp)
/* 1AF0 */ sw     $zero, 0x1C($sp)
/* 1AF4 */ sw     $zero, 0x18($sp)
/* 1AF8 */ sw     $t4, 0x10($sp)
/* 1AFC */ lw     $t7, 0x0($t6)
/* 1B00 */ lw     $a3, GOT_data($gp)
/* 1B04 */ or     $a2, $zero, $zero
/* 1B08 */ lw     $t9, 0x4($t7)  # gDLL_picmenu[0]
/* 1B0C */ addiu  $a3, $a3, %lo(data_534)
/* 1B10 */ jalr   $t9
/* 1B14 */ nop
/* 1B18 */ lw     $gp, 0x38($sp)
/* 1B1C */ addiu  $t8, $zero, 0x2
/* 1B20 */ lw     $ra, 0x3C($sp)
/* 1B24 */ lw     $at, GOT_bss($gp)
/* 1B28 */ sb     $t8, %lo(bss_39)($at)
/* 1B2C */ jr     $ra
/* 1B30 */ addiu  $sp, $sp, 0x48

# Texts and slot names of a page.
glabel menuGameselectSetTexts
/* 1B34 */ lui    $gp, 0x0
/* 1B38 */ ori    $gp, $gp, 0x0
/* 1B3C */ nop
/* 1B40 */ addiu  $sp, $sp, -0x8
/* 1B44 */ sw     $s0, 0x4($sp)
/* 1B48 */ lbu    $t6, 0x8($a0)
/* 1B4C */ or     $v0, $zero, $zero
/* 1B50 */ or     $a1, $zero, $zero
/* 1B54 */ blez   $t6, .L1C90
/* 1B58 */ addiu  $t5, $zero, -0x3
/* 1B5C */ lw     $s0, GOT_data($gp)
/* 1B60 */ lw     $t1, GOT_bss($gp)
/* 1B64 */ lw     $t0, GOT_data($gp)
/* 1B68 */ addiu  $t4, $zero, -0x1
/* 1B6C */ addiu  $t3, $zero, -0x2
/* 1B70 */ addiu  $t2, $zero, 0x12
/* 1B74 */ addiu  $s0, $s0, %lo(data_550)
/* 1B78 */ addiu  $t1, $t1, %lo(bss_0)
/* 1B7C */ addiu  $t0, $t0, %lo(data_540)
/* 1B80 */ lw     $t7, 0x4($a0)
.L1B84:
/* 1B84 */ addu   $t8, $t7, $v0
/* 1B88 */ lb     $v1, 0x0($t8)
/* 1B8C */ bltz   $v1, .L1BB8
/* 1B90 */ negu   $t8, $v1
/* 1B94 */ lw     $t9, 0x0($t0)
/* 1B98 */ sll    $t7, $v1, 2
/* 1B9C */ lw     $t6, 0x8($t9)
/* 1BA0 */ addu   $t8, $t6, $t7
/* 1BA4 */ lw     $t6, 0x0($a0)
/* 1BA8 */ lw     $t9, 0x0($t8)
/* 1BAC */ addu   $t7, $t6, $a1
/* 1BB0 */ b      .L1C78
/* 1BB4 */ sw     $t9, 0x0($t7)
.L1BB8:
/* 1BB8 */ multu  $t8, $t2
/* 1BBC */ mflo   $t6
/* 1BC0 */ addu   $a2, $t1, $t6
/* 1BC4 */ lbu    $t9, -0x12($a2)
/* 1BC8 */ beql   $t9, $zero, .L1C24
/* 1BCC */ lw     $t9, 0x0($a0)
/* 1BD0 */ lw     $t7, 0x0($t0)
/* 1BD4 */ lw     $t9, 0x0($a0)
/* 1BD8 */ lw     $t8, 0x8($t7)
/* 1BDC */ addu   $t7, $t9, $a1
/* 1BE0 */ lw     $t6, 0x10($t8)
/* 1BE4 */ sw     $t6, 0x0($t7)
/* 1BE8 */ lw     $t8, 0x0($a0)
/* 1BEC */ addu   $v1, $t8, $a1
/* 1BF0 */ lhu    $t9, 0x16($v1)
/* 1BF4 */ and    $t6, $t9, $t3
/* 1BF8 */ sh     $t6, 0x16($v1)
/* 1BFC */ lw     $t7, 0x0($a0)
/* 1C00 */ addu   $v1, $t7, $a1
/* 1C04 */ lhu    $t8, 0x16($v1)
/* 1C08 */ ori    $t9, $t8, 0x2
/* 1C0C */ sh     $t9, 0x16($v1)
/* 1C10 */ lw     $t6, 0x0($a0)
/* 1C14 */ addu   $t7, $t6, $a1
/* 1C18 */ b      .L1C78
/* 1C1C */ sw     $t4, 0x10($t7)
/* 1C20 */ lw     $t9, 0x0($a0)
.L1C24:
/* 1C24 */ addiu  $a3, $a2, -0x12
/* 1C28 */ addiu  $t8, $a3, 0xC
/* 1C2C */ addu   $t6, $t9, $a1
/* 1C30 */ sw     $t8, 0x0($t6)
/* 1C34 */ lw     $t7, 0x0($a0)
/* 1C38 */ addu   $v1, $t7, $a1
/* 1C3C */ lhu    $t9, 0x16($v1)
/* 1C40 */ and    $t8, $t9, $t5
/* 1C44 */ sh     $t8, 0x16($v1)
/* 1C48 */ lw     $t6, 0x0($a0)
/* 1C4C */ addu   $v1, $t6, $a1
/* 1C50 */ lhu    $t7, 0x16($v1)
/* 1C54 */ ori    $t9, $t7, 0x1
/* 1C58 */ sh     $t9, 0x16($v1)
/* 1C5C */ lbu    $t8, 0x1($a3)
/* 1C60 */ sll    $t6, $t8, 1
/* 1C64 */ lw     $t8, 0x0($a0)
/* 1C68 */ addu   $t7, $s0, $t6
/* 1C6C */ lh     $t9, 0x0($t7)
/* 1C70 */ addu   $t6, $t8, $a1
/* 1C74 */ sw     $t9, 0x10($t6)
.L1C78:
/* 1C78 */ lbu    $t7, 0x8($a0)
/* 1C7C */ addiu  $v0, $v0, 0x1
/* 1C80 */ addiu  $a1, $a1, 0x3C
/* 1C84 */ slt    $at, $v0, $t7
/* 1C88 */ bnel   $at, $zero, .L1B84
/* 1C8C */ lw     $t7, 0x4($a0)
.L1C90:
/* 1C90 */ lw     $s0, 0x4($sp)
/* 1C94 */ jr     $ra
/* 1C98 */ addiu  $sp, $sp, 0x8

# Answer on page 0.
glabel menuGameselectSlotsChosen
/* 1C9C */ lui    $gp, 0x0
/* 1CA0 */ ori    $gp, $gp, 0x0
/* 1CA4 */ nop
/* 1CA8 */ addiu  $sp, $sp, -0x20
/* 1CAC */ sw     $ra, 0x1C($sp)
/* 1CB0 */ sw     $gp, 0x18($sp)
/* 1CB4 */ addiu  $at, $zero, 0x3
/* 1CB8 */ beq    $a1, $at, .L1CE8
/* 1CBC */ addiu  $at, $zero, 0x4
/* 1CC0 */ bne    $a1, $at, .L1D0C
/* 1CC4 */ addiu  $at, $zero, 0x1
/* 1CC8 */ bnel   $a0, $at, .L1DB4
/* 1CCC */ lw     $ra, 0x1C($sp)
/* 1CD0 */ lw     $t9, GOT_text($gp)
/* 1CD4 */ addiu  $t9, $t9, %lo(menuGameselectOpenErase)
/* 1CD8 */ jalr   $t9
/* 1CDC */ nop
/* 1CE0 */ b      .L1DB0
/* 1CE4 */ lw     $gp, 0x18($sp)
.L1CE8:
/* 1CE8 */ addiu  $at, $zero, 0x1
/* 1CEC */ bnel   $a0, $at, .L1DB4
/* 1CF0 */ lw     $ra, 0x1C($sp)
/* 1CF4 */ lw     $t9, GOT_text($gp)
/* 1CF8 */ addiu  $t9, $t9, %lo(menuGameselectOpenCopyFrom)
/* 1CFC */ jalr   $t9
/* 1D00 */ nop
/* 1D04 */ b      .L1DB0
/* 1D08 */ lw     $gp, 0x18($sp)
.L1D0C:
/* 1D0C */ addiu  $at, $zero, 0x1
/* 1D10 */ bne    $a0, $at, .L1DB0
/* 1D14 */ sll    $t6, $a1, 3
/* 1D18 */ lw     $t7, GOT_bss($gp)
/* 1D1C */ addu   $t6, $t6, $a1
/* 1D20 */ sll    $t6, $t6, 1
/* 1D24 */ addiu  $t7, $t7, %lo(bss_0)
/* 1D28 */ addu   $t8, $t6, $t7
/* 1D2C */ lbu    $t9, 0x0($t8)
/* 1D30 */ beqz   $t9, .L1D80
/* 1D34 */ nop
/* 1D38 */ lw     $t9, GOT_text($gp)
/* 1D3C */ or     $a0, $zero, $zero
/* 1D40 */ sw     $a1, 0x24($sp)
/* 1D44 */ addiu  $t9, $t9, %lo(menuGameselectFree)
/* 1D48 */ jalr   $t9
/* 1D4C */ nop
/* 1D50 */ lw     $gp, 0x18($sp)
/* 1D54 */ lw     $a0, 0x24($sp)
/* 1D58 */ lw     $t9, GOT_menuSetSaveSlot($gp)
/* 1D5C */ jalr   $t9
/* 1D60 */ nop
/* 1D64 */ lw     $gp, 0x18($sp)
/* 1D68 */ addiu  $a0, $zero, 0x6
/* 1D6C */ lw     $t9, GOT_menuRequest($gp)
/* 1D70 */ jalr   $t9
/* 1D74 */ nop
/* 1D78 */ b      .L1DB0
/* 1D7C */ lw     $gp, 0x18($sp)
.L1D80:
/* 1D80 */ lw     $at, GOT_data($gp)
/* 1D84 */ lw     $t9, GOT_text($gp)
/* 1D88 */ addiu  $t0, $zero, 0x38
/* 1D8C */ sb     $a1, %lo(data_548)($at)
/* 1D90 */ lw     $at, GOT_bss($gp)
/* 1D94 */ addiu  $t1, $zero, 0xB3
/* 1D98 */ addiu  $t9, $t9, %lo(menuGameselectOpenPlay)
/* 1D9C */ sh     $t0, %lo(bss_3A)($at)
/* 1DA0 */ lw     $at, GOT_bss($gp)
/* 1DA4 */ jalr   $t9
/* 1DA8 */ sh     $t1, %lo(bss_3C)($at)
/* 1DAC */ lw     $gp, 0x18($sp)
.L1DB0:
/* 1DB0 */ lw     $ra, 0x1C($sp)
.L1DB4:
/* 1DB4 */ addiu  $sp, $sp, 0x20
/* 1DB8 */ jr     $ra
/* 1DBC */ nop

# Answer on page 1: loads the slot.
glabel menuGameselectPlayChosen
/* 1DC0 */ lui    $gp, 0x0
/* 1DC4 */ ori    $gp, $gp, 0x0
/* 1DC8 */ nop
/* 1DCC */ addiu  $sp, $sp, -0x20
/* 1DD0 */ sw     $ra, 0x1C($sp)
/* 1DD4 */ sw     $gp, 0x18($sp)
/* 1DD8 */ beqz   $a0, .L1DE8
/* 1DDC */ addiu  $at, $zero, 0x1
/* 1DE0 */ bne    $a1, $at, .L1E04
/* 1DE4 */ nop
.L1DE8:
/* 1DE8 */ lw     $t9, GOT_text($gp)
/* 1DEC */ or     $a0, $zero, $zero
/* 1DF0 */ addiu  $t9, $t9, %lo(menuGameselectOpenSlots)
/* 1DF4 */ jalr   $t9
/* 1DF8 */ nop
/* 1DFC */ b      .L1F3C
/* 1E00 */ lw     $gp, 0x18($sp)
.L1E04:
/* 1E04 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 1E08 */ lw     $a0, GOT_data($gp)
/* 1E0C */ or     $a1, $zero, $zero
/* 1E10 */ lw     $t6, 0x0($t6)
/* 1E14 */ lb     $a0, %lo(data_548)($a0)
/* 1E18 */ lw     $t7, 0x0($t6)
/* 1E1C */ lw     $t9, 0xC($t7)  # gDLL_gameplay[2]
/* 1E20 */ jalr   $t9
/* 1E24 */ nop
/* 1E28 */ lw     $gp, 0x18($sp)
/* 1E2C */ lw     $t8, GOT_gDLL_tasktext($gp)
/* 1E30 */ lw     $t8, 0x0($t8)
/* 1E34 */ lw     $t0, 0x0($t8)
/* 1E38 */ lw     $t9, 0x4($t0)  # gDLL_tasktext[0]
/* 1E3C */ jalr   $t9
/* 1E40 */ nop
/* 1E44 */ lw     $gp, 0x18($sp)
/* 1E48 */ lw     $t1, GOT_gDLL_tasktext($gp)
/* 1E4C */ lw     $t1, 0x0($t1)
/* 1E50 */ lw     $t2, 0x0($t1)
/* 1E54 */ lw     $t9, 0xC($t2)  # gDLL_tasktext[2]
/* 1E58 */ jalr   $t9
/* 1E5C */ nop
/* 1E60 */ beqz   $v0, .L1E80
/* 1E64 */ lw     $gp, 0x18($sp)
/* 1E68 */ lw     $t9, GOT_text($gp)
/* 1E6C */ addiu  $t9, $t9, %lo(menuGameselectOpenTasks)
/* 1E70 */ jalr   $t9
/* 1E74 */ nop
/* 1E78 */ b      .L1F3C
/* 1E7C */ lw     $gp, 0x18($sp)
.L1E80:
/* 1E80 */ lw     $t4, GOT_gDLL_screenfade($gp)
/* 1E84 */ lw     $at, GOT_bss($gp)
/* 1E88 */ addiu  $t3, $zero, 0x1
/* 1E8C */ lw     $t4, 0x0($t4)
/* 1E90 */ sb     $t3, %lo(bss_4E)($at)
/* 1E94 */ addiu  $a0, $zero, 0x14
/* 1E98 */ lw     $t5, 0x0($t4)
/* 1E9C */ addiu  $a1, $zero, 0x1
/* 1EA0 */ lw     $t9, 0x8($t5)  # gDLL_screenfade[1]
/* 1EA4 */ jalr   $t9
/* 1EA8 */ nop
/* 1EAC */ lw     $gp, 0x18($sp)
/* 1EB0 */ or     $a0, $zero, $zero
/* 1EB4 */ lw     $t6, GOT_gDLL_amseq($gp)
/* 1EB8 */ lw     $t6, 0x0($t6)
/* 1EBC */ lw     $t7, 0x0($t6)
/* 1EC0 */ lw     $t9, 0x1C($t7)  # gDLL_amseq[6]
/* 1EC4 */ jalr   $t9
/* 1EC8 */ nop
/* 1ECC */ lw     $gp, 0x18($sp)
/* 1ED0 */ addiu  $a0, $zero, 0x1
/* 1ED4 */ lw     $t8, GOT_gDLL_amseq($gp)
/* 1ED8 */ lw     $t8, 0x0($t8)
/* 1EDC */ lw     $t0, 0x0($t8)
/* 1EE0 */ lw     $t9, 0x1C($t0)  # gDLL_amseq[6]
/* 1EE4 */ jalr   $t9
/* 1EE8 */ nop
/* 1EEC */ lw     $gp, 0x18($sp)
/* 1EF0 */ addiu  $a0, $zero, 0x2
/* 1EF4 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 1EF8 */ lw     $t1, 0x0($t1)
/* 1EFC */ lw     $t2, 0x0($t1)
/* 1F00 */ lw     $t9, 0x1C($t2)  # gDLL_amseq[6]
/* 1F04 */ jalr   $t9
/* 1F08 */ nop
/* 1F0C */ lw     $gp, 0x18($sp)
/* 1F10 */ addiu  $a0, $zero, 0x3
/* 1F14 */ lw     $t3, GOT_gDLL_amseq($gp)
/* 1F18 */ lw     $t3, 0x0($t3)
/* 1F1C */ lw     $t4, 0x0($t3)
/* 1F20 */ lw     $t9, 0x1C($t4)  # gDLL_amseq[6]
/* 1F24 */ jalr   $t9
/* 1F28 */ nop
/* 1F2C */ lw     $gp, 0x18($sp)
/* 1F30 */ addiu  $t5, $zero, 0x23
/* 1F34 */ lw     $at, GOT_bss($gp)
/* 1F38 */ sb     $t5, %lo(bss_38)($at)
.L1F3C:
/* 1F3C */ lw     $ra, 0x1C($sp)
/* 1F40 */ addiu  $sp, $sp, 0x20
/* 1F44 */ jr     $ra
/* 1F48 */ nop

# Answer on page 7: fades out and starts.
glabel menuGameselectTasksChosen
/* 1F4C */ lui    $gp, 0x0
/* 1F50 */ ori    $gp, $gp, 0x0
/* 1F54 */ nop
/* 1F58 */ addiu  $sp, $sp, -0x20
/* 1F5C */ sw     $ra, 0x1C($sp)
/* 1F60 */ sw     $gp, 0x18($sp)
/* 1F64 */ bnez   $a0, .L1FA0
/* 1F68 */ addiu  $at, $zero, 0x1
/* 1F6C */ lw     $at, GOT_data($gp)
/* 1F70 */ lw     $t9, GOT_text($gp)
/* 1F74 */ addiu  $t6, $zero, 0x38
/* 1F78 */ sb     $a1, %lo(data_548)($at)
/* 1F7C */ lw     $at, GOT_bss($gp)
/* 1F80 */ addiu  $t7, $zero, 0xB3
/* 1F84 */ addiu  $t9, $t9, %lo(menuGameselectOpenPlay)
/* 1F88 */ sh     $t6, %lo(bss_3A)($at)
/* 1F8C */ lw     $at, GOT_bss($gp)
/* 1F90 */ jalr   $t9
/* 1F94 */ sh     $t7, %lo(bss_3C)($at)
/* 1F98 */ b      .L2064
/* 1F9C */ lw     $gp, 0x18($sp)
.L1FA0:
/* 1FA0 */ bnel   $a0, $at, .L2068
/* 1FA4 */ lw     $ra, 0x1C($sp)
/* 1FA8 */ lw     $t9, GOT_gDLL_screenfade($gp)
/* 1FAC */ lw     $at, GOT_bss($gp)
/* 1FB0 */ addiu  $t8, $zero, 0x1
/* 1FB4 */ lw     $t9, 0x0($t9)
/* 1FB8 */ sb     $t8, %lo(bss_4E)($at)
/* 1FBC */ addiu  $a0, $zero, 0x14
/* 1FC0 */ lw     $t0, 0x0($t9)
/* 1FC4 */ addiu  $a1, $zero, 0x1
/* 1FC8 */ lw     $t9, 0x8($t0)  # gDLL_screenfade[1]
/* 1FCC */ jalr   $t9
/* 1FD0 */ nop
/* 1FD4 */ lw     $gp, 0x18($sp)
/* 1FD8 */ or     $a0, $zero, $zero
/* 1FDC */ lw     $t1, GOT_gDLL_amseq($gp)
/* 1FE0 */ lw     $t1, 0x0($t1)
/* 1FE4 */ lw     $t2, 0x0($t1)
/* 1FE8 */ lw     $t9, 0x1C($t2)  # gDLL_amseq[6]
/* 1FEC */ jalr   $t9
/* 1FF0 */ nop
/* 1FF4 */ lw     $gp, 0x18($sp)
/* 1FF8 */ addiu  $a0, $zero, 0x1
/* 1FFC */ lw     $t3, GOT_gDLL_amseq($gp)
/* 2000 */ lw     $t3, 0x0($t3)
/* 2004 */ lw     $t4, 0x0($t3)
/* 2008 */ lw     $t9, 0x1C($t4)  # gDLL_amseq[6]
/* 200C */ jalr   $t9
/* 2010 */ nop
/* 2014 */ lw     $gp, 0x18($sp)
/* 2018 */ addiu  $a0, $zero, 0x2
/* 201C */ lw     $t5, GOT_gDLL_amseq($gp)
/* 2020 */ lw     $t5, 0x0($t5)
/* 2024 */ lw     $t6, 0x0($t5)
/* 2028 */ lw     $t9, 0x1C($t6)  # gDLL_amseq[6]
/* 202C */ jalr   $t9
/* 2030 */ nop
/* 2034 */ lw     $gp, 0x18($sp)
/* 2038 */ addiu  $a0, $zero, 0x3
/* 203C */ lw     $t7, GOT_gDLL_amseq($gp)
/* 2040 */ lw     $t7, 0x0($t7)
/* 2044 */ lw     $t8, 0x0($t7)
/* 2048 */ lw     $t9, 0x1C($t8)  # gDLL_amseq[6]
/* 204C */ jalr   $t9
/* 2050 */ nop
/* 2054 */ lw     $gp, 0x18($sp)
/* 2058 */ addiu  $t0, $zero, 0x23
/* 205C */ lw     $at, GOT_bss($gp)
/* 2060 */ sb     $t0, %lo(bss_38)($at)
.L2064:
/* 2064 */ lw     $ra, 0x1C($sp)
.L2068:
/* 2068 */ addiu  $sp, $sp, 0x20
/* 206C */ jr     $ra
/* 2070 */ nop

# Answer on page 2.
glabel menuGameselectCopyFromChosen
/* 2074 */ lui    $gp, 0x0
/* 2078 */ ori    $gp, $gp, 0x0
/* 207C */ nop
/* 2080 */ addiu  $sp, $sp, -0x20
/* 2084 */ sw     $ra, 0x1C($sp)
/* 2088 */ sw     $gp, 0x18($sp)
/* 208C */ bnez   $a0, .L20B0
/* 2090 */ nop
/* 2094 */ lw     $t9, GOT_text($gp)
/* 2098 */ or     $a0, $zero, $zero
/* 209C */ addiu  $t9, $t9, %lo(menuGameselectOpenSlots)
/* 20A0 */ jalr   $t9
/* 20A4 */ nop
/* 20A8 */ b      .L20E0
/* 20AC */ lw     $gp, 0x18($sp)
.L20B0:
/* 20B0 */ lw     $at, GOT_data($gp)
/* 20B4 */ lw     $t9, GOT_text($gp)
/* 20B8 */ addiu  $t6, $zero, 0x3A
/* 20BC */ sb     $a1, %lo(data_548)($at)
/* 20C0 */ lw     $at, GOT_bss($gp)
/* 20C4 */ addiu  $t7, $zero, 0x92
/* 20C8 */ addiu  $t9, $t9, %lo(menuGameselectOpenCopyTo)
/* 20CC */ sh     $t6, %lo(bss_3A)($at)
/* 20D0 */ lw     $at, GOT_bss($gp)
/* 20D4 */ jalr   $t9
/* 20D8 */ sh     $t7, %lo(bss_3C)($at)
/* 20DC */ lw     $gp, 0x18($sp)
.L20E0:
/* 20E0 */ lw     $ra, 0x1C($sp)
/* 20E4 */ addiu  $sp, $sp, 0x20
/* 20E8 */ jr     $ra
/* 20EC */ nop

# Answer on page 3.
glabel menuGameselectCopyToChosen
/* 20F0 */ lui    $gp, 0x0
/* 20F4 */ ori    $gp, $gp, 0x0
/* 20F8 */ nop
/* 20FC */ addiu  $sp, $sp, -0x20
/* 2100 */ sw     $ra, 0x1C($sp)
/* 2104 */ sw     $gp, 0x18($sp)
/* 2108 */ bnez   $a0, .L2128
/* 210C */ nop
/* 2110 */ lw     $t9, GOT_text($gp)
/* 2114 */ addiu  $t9, $t9, %lo(menuGameselectOpenCopyFrom)
/* 2118 */ jalr   $t9
/* 211C */ nop
/* 2120 */ b      .L2150
/* 2124 */ lw     $gp, 0x18($sp)
.L2128:
/* 2128 */ lw     $t6, GOT_bss($gp)
/* 212C */ lw     $t9, GOT_text($gp)
/* 2130 */ lw     $at, GOT_data($gp)
/* 2134 */ addiu  $t6, $t6, %lo(bss_36)
/* 2138 */ addu   $t7, $a1, $t6
/* 213C */ lb     $t8, 0x0($t7)
/* 2140 */ addiu  $t9, $t9, %lo(menuGameselectOpenCopyConfirm)
/* 2144 */ jalr   $t9
/* 2148 */ sb     $t8, %lo(data_54C)($at)
/* 214C */ lw     $gp, 0x18($sp)
.L2150:
/* 2150 */ lw     $ra, 0x1C($sp)
/* 2154 */ addiu  $sp, $sp, 0x20
/* 2158 */ jr     $ra
/* 215C */ nop

# Answer on page 4: copies the slot.
glabel menuGameselectCopyConfirmed
/* 2160 */ lui    $gp, 0x0
/* 2164 */ ori    $gp, $gp, 0x0
/* 2168 */ nop
/* 216C */ addiu  $sp, $sp, -0x20
/* 2170 */ sw     $ra, 0x1C($sp)
/* 2174 */ sw     $gp, 0x18($sp)
/* 2178 */ beqz   $a0, .L2188
/* 217C */ addiu  $at, $zero, 0x1
/* 2180 */ bne    $a1, $at, .L21A0
/* 2184 */ nop
.L2188:
/* 2188 */ lw     $t9, GOT_text($gp)
/* 218C */ addiu  $t9, $t9, %lo(menuGameselectOpenCopyTo)
/* 2190 */ jalr   $t9
/* 2194 */ nop
/* 2198 */ b      .L21E4
/* 219C */ lw     $gp, 0x18($sp)
.L21A0:
/* 21A0 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 21A4 */ lw     $a0, GOT_data($gp)
/* 21A8 */ lw     $a1, GOT_data($gp)
/* 21AC */ lw     $t6, 0x0($t6)
/* 21B0 */ lb     $a0, %lo(data_548)($a0)
/* 21B4 */ lb     $a1, %lo(data_54C)($a1)
/* 21B8 */ lw     $t7, 0x0($t6)
/* 21BC */ lw     $t9, 0x10($t7)  # gDLL_gameplay[3]
/* 21C0 */ jalr   $t9
/* 21C4 */ nop
/* 21C8 */ lw     $gp, 0x18($sp)
/* 21CC */ or     $a0, $zero, $zero
/* 21D0 */ lw     $t9, GOT_text($gp)
/* 21D4 */ addiu  $t9, $t9, %lo(menuGameselectOpenSlots)
/* 21D8 */ jalr   $t9
/* 21DC */ nop
/* 21E0 */ lw     $gp, 0x18($sp)
.L21E4:
/* 21E4 */ lw     $ra, 0x1C($sp)
/* 21E8 */ addiu  $sp, $sp, 0x20
/* 21EC */ jr     $ra
/* 21F0 */ nop

# Answer on page 5.
glabel menuGameselectEraseChosen
/* 21F4 */ lui    $gp, 0x0
/* 21F8 */ ori    $gp, $gp, 0x0
/* 21FC */ nop
/* 2200 */ addiu  $sp, $sp, -0x20
/* 2204 */ sw     $ra, 0x1C($sp)
/* 2208 */ sw     $gp, 0x18($sp)
/* 220C */ bnez   $a0, .L2230
/* 2210 */ nop
/* 2214 */ lw     $t9, GOT_text($gp)
/* 2218 */ or     $a0, $zero, $zero
/* 221C */ addiu  $t9, $t9, %lo(menuGameselectOpenSlots)
/* 2220 */ jalr   $t9
/* 2224 */ nop
/* 2228 */ b      .L2260
/* 222C */ lw     $gp, 0x18($sp)
.L2230:
/* 2230 */ lw     $at, GOT_data($gp)
/* 2234 */ lw     $t9, GOT_text($gp)
/* 2238 */ addiu  $t6, $zero, 0x38
/* 223C */ sb     $a1, %lo(data_548)($at)
/* 2240 */ lw     $at, GOT_bss($gp)
/* 2244 */ addiu  $t7, $zero, 0xB3
/* 2248 */ addiu  $t9, $t9, %lo(menuGameselectOpenEraseConfirm)
/* 224C */ sh     $t6, %lo(bss_3A)($at)
/* 2250 */ lw     $at, GOT_bss($gp)
/* 2254 */ jalr   $t9
/* 2258 */ sh     $t7, %lo(bss_3C)($at)
/* 225C */ lw     $gp, 0x18($sp)
.L2260:
/* 2260 */ lw     $ra, 0x1C($sp)
/* 2264 */ addiu  $sp, $sp, 0x20
/* 2268 */ jr     $ra
/* 226C */ nop

# Answer on page 6: erases the slot.
glabel menuGameselectEraseConfirmed
/* 2270 */ lui    $gp, 0x0
/* 2274 */ ori    $gp, $gp, 0x0
/* 2278 */ nop
/* 227C */ addiu  $sp, $sp, -0x20
/* 2280 */ sw     $ra, 0x1C($sp)
/* 2284 */ sw     $gp, 0x18($sp)
/* 2288 */ beqz   $a0, .L2298
/* 228C */ addiu  $at, $zero, 0x1
/* 2290 */ bne    $a1, $at, .L22B0
/* 2294 */ nop
.L2298:
/* 2298 */ lw     $t9, GOT_text($gp)
/* 229C */ addiu  $t9, $t9, %lo(menuGameselectOpenErase)
/* 22A0 */ jalr   $t9
/* 22A4 */ nop
/* 22A8 */ b      .L22EC
/* 22AC */ lw     $gp, 0x18($sp)
.L22B0:
/* 22B0 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 22B4 */ lw     $a0, GOT_data($gp)
/* 22B8 */ lw     $t6, 0x0($t6)
/* 22BC */ lb     $a0, %lo(data_548)($a0)
/* 22C0 */ lw     $t7, 0x0($t6)
/* 22C4 */ lw     $t9, 0x4($t7)  # gDLL_gameplay[0]
/* 22C8 */ jalr   $t9
/* 22CC */ nop
/* 22D0 */ lw     $gp, 0x18($sp)
/* 22D4 */ or     $a0, $zero, $zero
/* 22D8 */ lw     $t9, GOT_text($gp)
/* 22DC */ addiu  $t9, $t9, %lo(menuGameselectOpenSlots)
/* 22E0 */ jalr   $t9
/* 22E4 */ nop
/* 22E8 */ lw     $gp, 0x18($sp)
.L22EC:
/* 22EC */ lw     $ra, 0x1C($sp)
/* 22F0 */ addiu  $sp, $sp, 0x20
/* 22F4 */ jr     $ra
/* 22F8 */ nop

# Draws the panel of a slot with name and play time.
glabel menuGameselectDrawSlot
/* 22FC */ lui    $gp, 0x0
/* 2300 */ ori    $gp, $gp, 0x0
/* 2304 */ nop
/* 2308 */ addiu  $sp, $sp, -0x50
/* 230C */ sw     $fp, 0x48($sp)
/* 2310 */ sw     $s7, 0x40($sp)
/* 2314 */ or     $s7, $a0, $zero
/* 2318 */ or     $fp, $a1, $zero
/* 231C */ sw     $ra, 0x4C($sp)
/* 2320 */ sw     $gp, 0x44($sp)
/* 2324 */ sw     $s6, 0x3C($sp)
/* 2328 */ sw     $s5, 0x38($sp)
/* 232C */ sw     $s4, 0x34($sp)
/* 2330 */ sw     $s3, 0x30($sp)
/* 2334 */ sw     $s2, 0x2C($sp)
/* 2338 */ sw     $s1, 0x28($sp)
/* 233C */ sw     $s0, 0x24($sp)
/* 2340 */ sw     $a2, 0x58($sp)
/* 2344 */ sw     $a3, 0x5C($sp)
/* 2348 */ lw     $t6, GOT_data($gp)
/* 234C */ lw     $s4, GOT_bss($gp)
/* 2350 */ or     $s1, $fp, $zero
/* 2354 */ addiu  $s0, $t6, %lo(data_57C)
/* 2358 */ lw     $s2, 0x58($sp)
/* 235C */ addiu  $s6, $s0, 0x30
/* 2360 */ addiu  $s3, $zero, -0x1
/* 2364 */ addiu  $s4, $s4, %lo(bss_80)
/* 2368 */ lh     $v0, 0x0($s0)
.L236C:
/* 236C */ or     $a0, $s7, $zero
/* 2370 */ or     $a2, $s1, $zero
/* 2374 */ bne    $s3, $v0, .L2388
/* 2378 */ sll    $t7, $v0, 2
/* 237C */ or     $s1, $fp, $zero
/* 2380 */ b      .L23B8
/* 2384 */ addiu  $s2, $s2, 0x20
.L2388:
/* 2388 */ addu   $t8, $s4, $t7
/* 238C */ lw     $a1, 0x0($t8)
/* 2390 */ addiu  $t9, $zero, 0xFF
/* 2394 */ sw     $t9, 0x18($sp)
/* 2398 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 239C */ sw     $zero, 0x1C($sp)
/* 23A0 */ sw     $zero, 0x14($sp)
/* 23A4 */ sw     $zero, 0x10($sp)
/* 23A8 */ jalr   $t9
/* 23AC */ or     $a3, $s2, $zero
/* 23B0 */ lw     $gp, 0x44($sp)
/* 23B4 */ addiu  $s1, $s1, 0x40
.L23B8:
/* 23B8 */ addiu  $s0, $s0, 0x2
/* 23BC */ sltu   $at, $s0, $s6
/* 23C0 */ bnel   $at, $zero, .L236C
/* 23C4 */ lh     $v0, 0x0($s0)
/* 23C8 */ lw     $t0, 0x5C($sp)
/* 23CC */ lw     $s2, GOT_bss($gp)
/* 23D0 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 23D4 */ lbu    $t1, 0x1($t0)
/* 23D8 */ addiu  $s2, $s2, %lo(bss_70)
/* 23DC */ lw     $a3, 0x58($sp)
/* 23E0 */ sll    $t2, $t1, 2
/* 23E4 */ addu   $t3, $s2, $t2
/* 23E8 */ lw     $a1, 0x0($t3)
/* 23EC */ addiu  $t4, $zero, 0xFF
/* 23F0 */ sw     $t4, 0x18($sp)
/* 23F4 */ sw     $zero, 0x1C($sp)
/* 23F8 */ sw     $zero, 0x14($sp)
/* 23FC */ sw     $zero, 0x10($sp)
/* 2400 */ or     $a0, $s7, $zero
/* 2404 */ addiu  $a2, $fp, 0xE
/* 2408 */ jalr   $t9
/* 240C */ addiu  $a3, $a3, 0x8
/* 2410 */ lw     $gp, 0x44($sp)
/* 2414 */ lw     $s0, 0x58($sp)
/* 2418 */ addiu  $t5, $zero, 0xFF
/* 241C */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 2420 */ addiu  $s0, $s0, 0x47
/* 2424 */ or     $a3, $s0, $zero
/* 2428 */ sw     $t5, 0x18($sp)
/* 242C */ or     $a0, $s7, $zero
/* 2430 */ lw     $a1, 0x8($s2)
/* 2434 */ addiu  $a2, $fp, 0xF1
/* 2438 */ sw     $zero, 0x10($sp)
/* 243C */ sw     $zero, 0x14($sp)
/* 2440 */ jalr   $t9
/* 2444 */ sw     $zero, 0x1C($sp)
/* 2448 */ lw     $gp, 0x44($sp)
/* 244C */ addiu  $t6, $zero, 0xFF
/* 2450 */ sw     $t6, 0x18($sp)
/* 2454 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 2458 */ or     $a0, $s7, $zero
/* 245C */ lw     $a1, 0xC($s2)
/* 2460 */ addiu  $a2, $s1, 0xE
/* 2464 */ or     $a3, $s0, $zero
/* 2468 */ sw     $zero, 0x10($sp)
/* 246C */ sw     $zero, 0x14($sp)
/* 2470 */ jalr   $t9
/* 2474 */ sw     $zero, 0x1C($sp)
/* 2478 */ lw     $gp, 0x44($sp)
/* 247C */ addiu  $a0, $zero, 0x1
/* 2480 */ addiu  $a1, $zero, 0x4
/* 2484 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 2488 */ jalr   $t9
/* 248C */ nop
/* 2490 */ lw     $gp, 0x44($sp)
/* 2494 */ addiu  $t7, $zero, 0xFF
/* 2498 */ sw     $t7, 0x14($sp)
/* 249C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 24A0 */ addiu  $a0, $zero, 0x1
/* 24A4 */ addiu  $a1, $zero, 0xFF
/* 24A8 */ addiu  $a2, $zero, 0xFF
/* 24AC */ addiu  $a3, $zero, 0xFF
/* 24B0 */ jalr   $t9
/* 24B4 */ sw     $zero, 0x10($sp)
/* 24B8 */ lw     $gp, 0x44($sp)
/* 24BC */ lw     $a2, 0x58($sp)
/* 24C0 */ lw     $a3, 0x5C($sp)
/* 24C4 */ lw     $t9, GOT_fontAddText($gp)
/* 24C8 */ addiu  $t8, $zero, 0x1
/* 24CC */ sw     $t8, 0x10($sp)
/* 24D0 */ addiu  $a0, $zero, 0x1
/* 24D4 */ addiu  $a1, $fp, 0x40
/* 24D8 */ sw     $zero, 0x14($sp)
/* 24DC */ addiu  $a2, $a2, 0x12
/* 24E0 */ jalr   $t9
/* 24E4 */ addiu  $a3, $a3, 0xC
/* 24E8 */ lw     $t9, 0x5C($sp)
/* 24EC */ lw     $gp, 0x44($sp)
/* 24F0 */ lh     $t0, 0x8($t9)
/* 24F4 */ lw     $s0, GOT_bss($gp)
/* 24F8 */ lh     $a2, 0x4($t9)
/* 24FC */ lh     $a3, 0x6($t9)
/* 2500 */ lw     $t9, GOT_sprintf($gp)
/* 2504 */ lw     $a1, GOT_ro($gp)
/* 2508 */ addiu  $s0, $s0, %lo(bss_40)
/* 250C */ or     $a0, $s0, $zero
/* 2510 */ sw     $t0, 0x10($sp)
/* 2514 */ jalr   $t9
/* 2518 */ addiu  $a1, $a1, %lo(ro_10)
/* 251C */ lw     $gp, 0x44($sp)
/* 2520 */ lw     $a2, 0x58($sp)
/* 2524 */ addiu  $t1, $zero, 0x1
/* 2528 */ lw     $t9, GOT_fontAddText($gp)
/* 252C */ addiu  $t2, $zero, 0x4
/* 2530 */ sw     $t2, 0x14($sp)
/* 2534 */ sw     $t1, 0x10($sp)
/* 2538 */ addiu  $a0, $zero, 0x1
/* 253C */ addiu  $a1, $fp, 0x9C
/* 2540 */ or     $a3, $s0, $zero
/* 2544 */ jalr   $t9
/* 2548 */ addiu  $a2, $a2, 0x31
/* 254C */ lw     $gp, 0x44($sp)
/* 2550 */ or     $a2, $zero, $zero
/* 2554 */ lw     $s1, GOT_bss($gp)
/* 2558 */ lw     $t9, GOT_sprintf($gp)
/* 255C */ lw     $a1, GOT_ro($gp)
/* 2560 */ addiu  $s1, $s1, %lo(bss_4A)
/* 2564 */ or     $a0, $s1, $zero
/* 2568 */ jalr   $t9
/* 256C */ addiu  $a1, $a1, %lo(ro_20)
/* 2570 */ lw     $gp, 0x44($sp)
/* 2574 */ lw     $s0, 0x58($sp)
/* 2578 */ addiu  $t3, $zero, 0x1
/* 257C */ lw     $t9, GOT_fontAddText($gp)
/* 2580 */ addiu  $t4, $zero, 0x4
/* 2584 */ addiu  $s0, $s0, 0x51
/* 2588 */ or     $a2, $s0, $zero
/* 258C */ sw     $t4, 0x14($sp)
/* 2590 */ sw     $t3, 0x10($sp)
/* 2594 */ addiu  $a0, $zero, 0x1
/* 2598 */ addiu  $a1, $fp, 0xEA
/* 259C */ jalr   $t9
/* 25A0 */ or     $a3, $s1, $zero
/* 25A4 */ lw     $gp, 0x44($sp)
/* 25A8 */ or     $a2, $zero, $zero
/* 25AC */ lw     $s1, GOT_bss($gp)
/* 25B0 */ lw     $t9, GOT_sprintf($gp)
/* 25B4 */ lw     $a1, GOT_ro($gp)
/* 25B8 */ addiu  $s1, $s1, %lo(bss_4C)
/* 25BC */ or     $a0, $s1, $zero
/* 25C0 */ jalr   $t9
/* 25C4 */ addiu  $a1, $a1, %lo(ro_24)
/* 25C8 */ lw     $gp, 0x44($sp)
/* 25CC */ addiu  $t5, $zero, 0x1
/* 25D0 */ addiu  $t6, $zero, 0x4
/* 25D4 */ lw     $t9, GOT_fontAddText($gp)
/* 25D8 */ sw     $t6, 0x14($sp)
/* 25DC */ sw     $t5, 0x10($sp)
/* 25E0 */ addiu  $a0, $zero, 0x1
/* 25E4 */ addiu  $a1, $fp, 0x54
/* 25E8 */ or     $a2, $s0, $zero
/* 25EC */ jalr   $t9
/* 25F0 */ or     $a3, $s1, $zero
/* 25F4 */ lw     $gp, 0x44($sp)
/* 25F8 */ lw     $ra, 0x4C($sp)
/* 25FC */ lw     $s0, 0x24($sp)
/* 2600 */ lw     $s1, 0x28($sp)
/* 2604 */ lw     $s2, 0x2C($sp)
/* 2608 */ lw     $s3, 0x30($sp)
/* 260C */ lw     $s4, 0x34($sp)
/* 2610 */ lw     $s5, 0x38($sp)
/* 2614 */ lw     $s6, 0x3C($sp)
/* 2618 */ lw     $s7, 0x40($sp)
/* 261C */ lw     $fp, 0x48($sp)
/* 2620 */ jr     $ra
/* 2624 */ addiu  $sp, $sp, 0x50
/* 2628 */ nop
/* 262C */ nop

dll_rodata
ro_0:
    .asciz "%1d."
    .balign 4
ro_8:
    .asciz "%1d."
    .balign 4
ro_10:
    .asciz "%3d:%02d:%02d"
    .balign 4
ro_20:
    .word 0x25316400
ro_24:
    .word 0x25316400
ro_28:
    .word 0x4642A466  # 12457.1f
ro_2C:
    .word 0xC4B85C00  # -1474.88f
jtbl_30:
    .gpword .L4D0
    .gpword .L4E8
    .gpword .L500
    .gpword .L518
    .gpword .L530
    .gpword .L548
    .gpword .L560
    .gpword .L578

dll_data
data_0:
    .word 0x00000000
    .word 0x0077009E
    .word 0x0140003A
    .word 0x00920000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x0504FF01
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x007700D4
    .word 0x0140003A
    .word 0x00C80000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x05040002
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0077010A
    .word 0x0140003A
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x05040103
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00770144
    .word 0x0000003A
    .word 0x01380000
    .word 0xFFFFFFFF
    .word 0x00000016
    .word 0x050402FF
    .word 0xFF04FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00770144
    .word 0x0000003A
    .word 0x01380000
    .word 0xFFFFFFFF
    .word 0x0000001E
    .word 0x050402FF
    .word 0x03FFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_12C:
    .word 0xFFFEFD05
    .word 0x06000000
data_134:
    .word 0x00000000
    .word 0x0077009E
    .word 0x0140003A
    .word 0x00920000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x0504FF01
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x007700D4
    .word 0x0140003A
    .word 0x00C80000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x05040002
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0077010A
    .word 0x0140003A
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x050401FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_1E8:
    .word 0xFFFEFD00
data_1EC:
    .word 0x00000000
    .word 0x0077011C
    .word 0x0140003A
    .word 0x01100000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x0504FF01
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00770152
    .word 0x0140003A
    .word 0x01460000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x050400FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_264:
    .word 0xFFFE0000
data_268:
    .word 0x00000000
    .word 0x003A0144
    .word 0x0000003A
    .word 0x01380000
    .word 0xFFFFFFFF
    .word 0x00000016
    .word 0x0504FFFF
    .word 0xFF01FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x003A0144
    .word 0x0000003A
    .word 0x01380000
    .word 0xFFFFFFFF
    .word 0x0000001E
    .word 0x0504FFFF
    .word 0x00FFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_2E0:
    .word 0x01020000
data_2E4:
    .word 0x00000000
    .word 0x0077009E
    .word 0x0140003A
    .word 0x00920000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x0504FF01
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x007700D4
    .word 0x0140003A
    .word 0x00C80000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x05040002
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0077010A
    .word 0x0140003A
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x01400004
    .word 0x050401FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_398:
    .word 0xFFFEFD00
data_39C:
    .word 0x00000000
    .word 0x003A0144
    .word 0x0000003A
    .word 0x01380000
    .word 0xFFFFFFFF
    .word 0x00000016
    .word 0x0504FFFF
    .word 0xFF01FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x003A0144
    .word 0x0000003A
    .word 0x01380000
    .word 0xFFFFFFFF
    .word 0x0000001E
    .word 0x0504FFFF
    .word 0x00FFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_414:
    .word 0x01020000
data_418:
    .word 0x00000000
    .word 0x003A0144
    .word 0x0000003A
    .word 0x01380000
    .word 0xFFFFFFFF
    .word 0x00000016
    .word 0x0504FFFF
    .word 0xFF01FF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x003A0144
    .word 0x0000003A
    .word 0x01380000
    .word 0xFFFFFFFF
    .word 0x0000001E
    .word 0x0504FFFF
    .word 0x00FFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_490:
    .word 0x01020000
data_494:
    .word 0x00000000
    .word 0x0140017E
    .word 0x00000140
    .word 0x01720000
    .word 0xFFFFFFFF
    .word 0x00000416
    .word 0x0504FFFF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_4D0:
    .word 0x0E000000
data_4D4:
    .word data_0
data_4D8:
    .word data_12C
    .word 0x05030002
data_4E0:
    .word data_418
data_4E4:
    .word data_490
    .word 0x02070002
data_4EC:
    .word data_134
data_4F0:
    .word data_1E8
    .word 0x03080002
data_4F8:
    .word data_1EC
data_4FC:
    .word data_264
    .word 0x02090002
data_504:
    .word data_268
data_508:
    .word data_2E0
    .word 0x020A0002
data_510:
    .word data_2E4
data_514:
    .word data_398
    .word 0x030B0002
data_51C:
    .word data_39C
data_520:
    .word data_414
    .word 0x020C0002
data_528:
    .word data_494
data_52C:
    .word data_4D0
    .word 0x010DFF02
data_534:
    .word 0x000005D5
    .word 0x000005D6
    .word 0x000005D4
data_540:
    .word 0x00000000
data_544:
    .word 0xFF000000
data_548:
    .word 0xFF000000
data_54C:
    .word 0xFF000000
data_550:
    .word 0x031D031C
    .word 0x031F031E
data_558:
    .word 0x032002F5
    .word 0x02F602F7
    .word 0x02F802F9
    .word 0x02FA02FB
    .word 0x02FC0313
    .word 0x02FD02FE
    .word 0x02FF0300
    .word 0x03010302
    .word 0x03030304
data_57C:
    .word 0x00040011
    .word 0x00100011
    .word 0x0005FFFF
    .word 0x0006000A
    .word 0x0009000B
    .word 0x000DFFFF
    .word 0x0007000B
    .word 0x000C0009
    .word 0x000EFFFF
    .word 0x00020001
    .word 0x00000001
    .word 0x0003FFFF
    .word 0x00000000

dll_bss
bss_0: .space 0x36
bss_36: .space 0x2
bss_38: .space 0x1
bss_39: .space 0x1
bss_3A: .space 0x2
bss_3C: .space 0x4
bss_40: .space 0xA
bss_4A: .space 0x2
bss_4C: .space 0x2
bss_4E: .space 0x1
bss_4F: .space 0x1
bss_50: .space 0x4
bss_54: .space 0x4
bss_58: .space 0x8
bss_60: .space 0x10
bss_70: .space 0x10
bss_80: .space 0x48
bss_C8: .space 0x8
