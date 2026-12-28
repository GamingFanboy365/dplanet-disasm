# DLL 65 (id 0x41): menu_options (options, cheats, cinema: texts 239, 501-503)
# text 0x36D0, rodata 0x60, data 0x890, bss 0x150
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   menu_options_ctor
dll_dtor   menu_options_dtor
dll_export menuOptionsUpdate  # 0
dll_export menuOptionsEmptyExport1  # 1
dll_export menuOptionsDraw  # 2
dll_header_end

dll_got
got_import gDLL_screenfade, 0x10
got_import texLoad, 0x14
got_import gDLL_gametext, 0x18
got_import gDLL_gameplay, 0x1C
got_import D_8008C950, 0x20
got_import gDLL_picmenu, 0x24
got_import mainGetScheduler, 0x28
got_import viInit, 0x2C
got_import trackSetDepthBuffer, 0x30
got_import trackSetSky, 0x34
got_import mainResetNewGameStage, 0x38
got_import mainStartNewGame, 0x3C
got_import menuRequest, 0x40
got_import gDLL_cmdmenu, 0x44
got_import texFreeTexture, 0x48
got_import joyGetStickSteps, 0x4C
got_import gDLL_amsfx, 0x50
got_import viSetOffset, 0x54
got_import joyResetStickRepeat, 0x58
got_import viGetSize, 0x5C
got_import fontSetWindowCoords, 0x60
got_import fontClearWindow, 0x64
got_import texDrawRectWhole, 0x68
got_import fontSetWindowFont, 0x6C
got_import fontSetWindowTextColour, 0x70
got_import fontAddText, 0x74
got_import menuGetBounds, 0x78
got_import texDrawRectRows, 0x7C
got_import fontDrawWindow, 0x80
got_import sprintf, 0x84
got_import joySetStickRepeat, 0x88
got_import gDLL_subtitles, 0x8C
got_import gDLL_hud, 0x90
got_import gDLL_camcontrol, 0x94
got_import joyGetPressed, 0x98
got_import amSetSpeakers, 0x9C
got_import gDLL_amseq, 0xA0
got_import mmFree, 0xA4
dll_gp_relocs
    .word menu_options_ctor
    .word menuOptionsUpdate
    .word menuOptionsDraw
    .word menuOptionsSetTexts
    .word menuOptionsOpenMain
    .word menuOptionsOpenDisplay
    .word menuOptionsOpenControl
    .word menuOptionsOpenCheats
    .word menuOptionsOpenVideo
    .word menuOptionsOpenAudio
    .word menuOptionsOpenLayout
    .word menuOptionsOpenPosition
    .word menuOptionsMainChosen
    .word menuOptionsDisplayChanged
    .word menuOptionsControlChanged
    .word menuOptionsCheatsChanged
    .word menuOptionsVideoChanged
    .word menuOptionsAudioChanged
    .word menuOptionsFree
    .word menuOptionsDrawPanel
dll_data_relocs
    .word data_28C
    .word data_3B8
    .word data_704
    .word data_708
    .word data_714
    .word data_718
    .word data_724
    .word data_728
    .word data_734
    .word data_738
    .word data_744
    .word data_748
    .word data_754
    .word data_764
    .word data_774
    .word data_778
    .word data_784
    .word data_788
dll_got_end

dll_text

glabel menu_options_ctor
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
/* 0028 */ lw     $t6, GOT_gDLL_screenfade($gp)
/* 002C */ addiu  $a0, $zero, 0x14
/* 0030 */ addiu  $a1, $zero, 0x1
/* 0034 */ lw     $t6, 0x0($t6)
/* 0038 */ lw     $t7, 0x0($t6)
/* 003C */ lw     $t9, 0xC($t7)  # gDLL_screenfade[2]
/* 0040 */ jalr   $t9
/* 0044 */ nop
/* 0048 */ lw     $gp, 0x20($sp)
/* 004C */ addiu  $a0, $zero, 0x2DF
/* 0050 */ lw     $t9, GOT_texLoad($gp)
/* 0054 */ jalr   $t9
/* 0058 */ nop
/* 005C */ lw     $gp, 0x20($sp)
/* 0060 */ addiu  $a0, $zero, 0x30E
/* 0064 */ lw     $t9, GOT_texLoad($gp)
/* 0068 */ lw     $at, GOT_bss($gp)
/* 006C */ jalr   $t9
/* 0070 */ sw     $v0, %lo(bss_118)($at)
/* 0074 */ lw     $gp, 0x20($sp)
/* 0078 */ addiu  $a0, $zero, 0x30D
/* 007C */ lw     $t9, GOT_texLoad($gp)
/* 0080 */ lw     $at, GOT_bss($gp)
/* 0084 */ jalr   $t9
/* 0088 */ sw     $v0, %lo(bss_120)($at)
/* 008C */ lw     $gp, 0x20($sp)
/* 0090 */ lw     $s1, GOT_data($gp)
/* 0094 */ lw     $at, GOT_bss($gp)
/* 0098 */ addiu  $s1, $s1, %lo(data_794)
/* 009C */ sw     $v0, %lo(bss_11C)($at)
/* 00A0 */ lw     $t8, 0x0($s1)
/* 00A4 */ bnez   $t8, .LD0
/* 00A8 */ nop
/* 00AC */ lw     $s0, GOT_gDLL_gametext($gp)
/* 00B0 */ addiu  $a0, $zero, 0xEF
/* 00B4 */ lw     $t0, 0x0($s0)
/* 00B8 */ lw     $t1, 0x0($t0)
/* 00BC */ lw     $t9, 0x14($t1)  # gDLL_gametext[4]
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ sw     $v0, 0x0($s1)
.LD0:
/* 00D0 */ lw     $s0, GOT_gDLL_gametext($gp)
/* 00D4 */ addiu  $a0, $zero, 0x1F5
/* 00D8 */ lw     $t2, 0x0($s0)
/* 00DC */ lw     $t3, 0x0($t2)
/* 00E0 */ lw     $t9, 0x14($t3)  # gDLL_gametext[4]
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x20($sp)
/* 00F0 */ addiu  $a0, $zero, 0x1F6
/* 00F4 */ lw     $at, GOT_data($gp)
/* 00F8 */ sw     $v0, %lo(data_798)($at)
/* 00FC */ lw     $t4, 0x0($s0)
/* 0100 */ lw     $t5, 0x0($t4)
/* 0104 */ lw     $t9, 0x14($t5)  # gDLL_gametext[4]
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x20($sp)
/* 0114 */ addiu  $a0, $zero, 0x1F7
/* 0118 */ lw     $at, GOT_bss($gp)
/* 011C */ sw     $v0, %lo(bss_128)($at)
/* 0120 */ lw     $t6, 0x0($s0)
/* 0124 */ lw     $t7, 0x0($t6)
/* 0128 */ lw     $t9, 0x14($t7)  # gDLL_gametext[4]
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $gp, 0x20($sp)
/* 0138 */ lw     $at, GOT_bss($gp)
/* 013C */ lw     $s1, GOT_data($gp)
/* 0140 */ lw     $s0, GOT_bss($gp)
/* 0144 */ lw     $s2, GOT_bss($gp)
/* 0148 */ sw     $v0, %lo(bss_124)($at)
/* 014C */ addiu  $s1, $s1, %lo(data_80C)
/* 0150 */ addiu  $s0, $s0, %lo(bss_D0)
/* 0154 */ addiu  $s2, $s2, %lo(bss_118)
.L158:
/* 0158 */ lw     $t9, GOT_texLoad($gp)
/* 015C */ lh     $a0, 0x0($s1)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ addiu  $s0, $s0, 0x4
/* 016C */ addiu  $s1, $s1, 0x2
/* 0170 */ lw     $gp, 0x20($sp)
/* 0174 */ bne    $s0, $s2, .L158
/* 0178 */ sw     $v0, -0x4($s0)
/* 017C */ lw     $t9, GOT_text($gp)
/* 0180 */ addiu  $t9, $t9, %lo(menuOptionsOpenMain)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ lw     $at, GOT_bss($gp)
/* 0194 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 0198 */ sb     $zero, %lo(bss_12C)($at)
/* 019C */ lw     $at, GOT_bss($gp)
/* 01A0 */ lw     $t8, 0x0($t8)
/* 01A4 */ sb     $zero, %lo(bss_12D)($at)
/* 01A8 */ lw     $t0, 0x0($t8)
/* 01AC */ lw     $t9, 0x3C($t0)  # gDLL_gameplay[14]
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x20($sp)
/* 01BC */ addiu  $t1, $zero, 0x2
/* 01C0 */ lw     $s0, 0x14($sp)
/* 01C4 */ lw     $at, GOT_bss($gp)
/* 01C8 */ lw     $ra, 0x24($sp)
/* 01CC */ sw     $v0, %lo(bss_148)($at)
/* 01D0 */ lw     $at, GOT_bss($gp)
/* 01D4 */ sb     $t1, %lo(bss_0)($at)
/* 01D8 */ lw     $at, GOT_bss($gp)
/* 01DC */ sb     $zero, %lo(bss_2)($at)
/* 01E0 */ lw     $s1, 0x18($sp)
/* 01E4 */ lw     $s2, 0x1C($sp)
/* 01E8 */ jr     $ra
/* 01EC */ addiu  $sp, $sp, 0x28

glabel menu_options_dtor
/* 01F0 */ sw     $a0, 0x0($sp)
/* 01F4 */ jr     $ra
/* 01F8 */ nop

# Per frame: reads the list and calls the function of the open page.
# export 0
glabel menuOptionsUpdate
/* 01FC */ lui    $gp, 0x0
/* 0200 */ ori    $gp, $gp, 0x0
/* 0204 */ nop
/* 0208 */ addiu  $sp, $sp, -0x60
/* 020C */ sw     $s0, 0x24($sp)
/* 0210 */ lw     $s0, GOT_bss($gp)
/* 0214 */ sw     $ra, 0x34($sp)
/* 0218 */ sw     $gp, 0x30($sp)
/* 021C */ sw     $s2, 0x2C($sp)
/* 0220 */ sw     $s1, 0x28($sp)
/* 0224 */ addiu  $s0, $s0, %lo(bss_3)
/* 0228 */ lw     $v1, GOT_D_8008C950($gp)
/* 022C */ lb     $v0, 0x0($s0)
/* 0230 */ lbu    $v1, 0x0($v1)
/* 0234 */ sll    $s1, $v0, 24
/* 0238 */ sra    $t6, $s1, 24
/* 023C */ slti   $at, $v1, 0x4
/* 0240 */ bnez   $at, .L24C
/* 0244 */ or     $s1, $t6, $zero
/* 0248 */ addiu  $v1, $zero, 0x3
.L24C:
/* 024C */ blez   $v0, .L258
/* 0250 */ subu   $t7, $v0, $v1
/* 0254 */ sb     $t7, 0x0($s0)
.L258:
/* 0258 */ lw     $t8, GOT_gDLL_screenfade($gp)
/* 025C */ lw     $t8, 0x0($t8)
/* 0260 */ lw     $t9, 0x0($t8)
/* 0264 */ lw     $t9, 0x14($t9)  # gDLL_screenfade[4]
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ bnez   $v0, .L2A0
/* 0274 */ lw     $gp, 0x30($sp)
/* 0278 */ lw     $s2, GOT_gDLL_picmenu($gp)
/* 027C */ lw     $t0, 0x0($s2)
/* 0280 */ lw     $t1, 0x0($t0)
/* 0284 */ lw     $t9, 0x34($t1)  # gDLL_picmenu[12]
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x30($sp)
/* 0294 */ addiu  $t2, $zero, 0x2
/* 0298 */ lw     $at, GOT_bss($gp)
/* 029C */ sb     $t2, %lo(bss_0)($at)
.L2A0:
/* 02A0 */ lw     $t3, GOT_bss($gp)
/* 02A4 */ lw     $s2, GOT_gDLL_picmenu($gp)
/* 02A8 */ slti   $at, $s1, 0xD
/* 02AC */ lb     $t3, %lo(bss_2)($t3)
/* 02B0 */ beql   $t3, $zero, .L3C4
/* 02B4 */ lw     $t5, 0x0($s2)
/* 02B8 */ bnel   $at, $zero, .L348
/* 02BC */ lb     $v0, 0x0($s0)
/* 02C0 */ lb     $t4, 0x0($s0)
/* 02C4 */ slti   $at, $t4, 0xD
/* 02C8 */ beql   $at, $zero, .L348
/* 02CC */ lb     $v0, 0x0($s0)
/* 02D0 */ lw     $t9, GOT_mainGetScheduler($gp)
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x30($sp)
/* 02E0 */ addiu  $a0, $zero, 0x1
/* 02E4 */ or     $a1, $v0, $zero
/* 02E8 */ lw     $t9, GOT_viInit($gp)
/* 02EC */ or     $a2, $zero, $zero
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x30($sp)
/* 02FC */ lw     $t9, GOT_text($gp)
/* 0300 */ addiu  $t9, $t9, %lo(menuOptionsFree)
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x30($sp)
/* 0310 */ addiu  $a0, $zero, 0x1
/* 0314 */ lw     $t9, GOT_trackSetDepthBuffer($gp)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x30($sp)
/* 0324 */ addiu  $a0, $zero, 0x1
/* 0328 */ lw     $t9, GOT_trackSetSky($gp)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x30($sp)
/* 0338 */ lw     $v0, GOT_bss($gp)
/* 033C */ b      .L3A4
/* 0340 */ lb     $v0, %lo(bss_3)($v0)
/* 0344 */ lb     $v0, 0x0($s0)
.L348:
/* 0348 */ bgtzl  $v0, .L3A8
/* 034C */ slti   $at, $v0, 0xD
/* 0350 */ lw     $t9, GOT_mainResetNewGameStage($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x30($sp)
/* 0360 */ lui    $a2, 0xC5D1
/* 0364 */ ori    $a2, $a2, 0x132F
/* 0368 */ lw     $at, GOT_ro($gp)
/* 036C */ lw     $t9, GOT_mainStartNewGame($gp)
/* 0370 */ addiu  $a3, $zero, 0x1
/* 0374 */ lwc1   $f12, %lo(ro_20)($at)
/* 0378 */ lw     $at, GOT_ro($gp)
/* 037C */ jalr   $t9
/* 0380 */ lwc1   $f14, %lo(ro_24)($at)
/* 0384 */ lw     $gp, 0x30($sp)
/* 0388 */ addiu  $a0, $zero, 0x4
/* 038C */ lw     $t9, GOT_menuRequest($gp)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x30($sp)
/* 039C */ lw     $v0, GOT_bss($gp)
/* 03A0 */ lb     $v0, %lo(bss_3)($v0)
.L3A4:
/* 03A4 */ slti   $at, $v0, 0xD
.L3A8:
/* 03A8 */ beqz   $at, .L3B8
/* 03AC */ nop
/* 03B0 */ b      .LB6C
/* 03B4 */ addiu  $v0, $zero, 0x1
.L3B8:
/* 03B8 */ b      .LB6C
/* 03BC */ or     $v0, $zero, $zero
/* 03C0 */ lw     $t5, 0x0($s2)
.L3C4:
/* 03C4 */ lw     $t6, 0x0($t5)
/* 03C8 */ lw     $t9, 0xC($t6)  # gDLL_picmenu[2]
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $t7, 0x0($s2)
/* 03D8 */ lw     $gp, 0x30($sp)
/* 03DC */ or     $s0, $v0, $zero
/* 03E0 */ lw     $t8, 0x0($t7)
/* 03E4 */ lw     $t9, 0x14($t8)  # gDLL_picmenu[4]
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x30($sp)
/* 03F4 */ sw     $v0, 0x58($sp)
/* 03F8 */ lw     $v1, GOT_data($gp)
/* 03FC */ lb     $v1, %lo(data_79C)($v1)
/* 0400 */ sltiu  $at, $v1, 0x9
/* 0404 */ beqz   $at, .LAB8
/* 0408 */ nop
/* 040C */ lw     $at, GOT_ro($gp)
/* 0410 */ sll    $t0, $v1, 2
/* 0414 */ addu   $at, $at, $t0
/* 0418 */ lw     $t0, %lo(jtbl_28)($at)
/* 041C */ addu   $t0, $t0, $gp
/* 0420 */ jr     $t0
/* 0424 */ nop
.L428:
/* 0428 */ lw     $t9, GOT_text($gp)
/* 042C */ lw     $a1, 0x58($sp)
/* 0430 */ lw     $at, GOT_bss($gp)
/* 0434 */ addiu  $t9, $t9, %lo(menuOptionsMainChosen)
/* 0438 */ or     $a0, $s0, $zero
/* 043C */ jalr   $t9
/* 0440 */ sb     $a1, %lo(bss_12D)($at)
/* 0444 */ beqz   $v0, .L454
/* 0448 */ lw     $gp, 0x30($sp)
/* 044C */ b      .LB6C
/* 0450 */ or     $v0, $zero, $zero
.L454:
/* 0454 */ lw     $v1, GOT_data($gp)
/* 0458 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 045C */ b      .LABC
/* 0460 */ lb     $v1, %lo(data_79C)($v1)
.L464:
/* 0464 */ lw     $t9, GOT_text($gp)
/* 0468 */ or     $a0, $s0, $zero
/* 046C */ lw     $a1, 0x58($sp)
/* 0470 */ addiu  $t9, $t9, %lo(menuOptionsDisplayChanged)
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ bnez   $s0, .L4F4
/* 0480 */ lw     $gp, 0x30($sp)
/* 0484 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 0488 */ lw     $s0, GOT_bss($gp)
/* 048C */ lw     $t2, 0x0($s2)
/* 0490 */ addiu  $s0, $s0, %lo(bss_130)
/* 0494 */ lw     $a0, 0x0($s0)
/* 0498 */ lw     $t3, 0x0($t2)
/* 049C */ lw     $t9, 0x24($t3)  # gDLL_cmdmenu[8]
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x30($sp)
/* 04AC */ lw     $s1, GOT_bss($gp)
/* 04B0 */ addiu  $s1, $s1, %lo(bss_148)
/* 04B4 */ lw     $t4, 0x0($s1)
/* 04B8 */ sb     $v0, 0x1($t4)
/* 04BC */ lw     $t5, 0x0($s2)
/* 04C0 */ lw     $a0, 0x4($s0)
/* 04C4 */ lw     $t6, 0x0($t5)
/* 04C8 */ lw     $t9, 0x24($t6)  # gDLL_cmdmenu[8]
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x30($sp)
/* 04D8 */ lw     $t7, 0x0($s1)
/* 04DC */ lw     $t9, GOT_text($gp)
/* 04E0 */ sb     $v0, 0x2($t7)
/* 04E4 */ addiu  $t9, $t9, %lo(menuOptionsOpenMain)
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ lw     $gp, 0x30($sp)
.L4F4:
/* 04F4 */ lw     $v1, GOT_data($gp)
/* 04F8 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 04FC */ b      .LABC
/* 0500 */ lb     $v1, %lo(data_79C)($v1)
.L504:
/* 0504 */ lw     $t9, GOT_text($gp)
/* 0508 */ or     $a0, $s0, $zero
/* 050C */ lw     $a1, 0x58($sp)
/* 0510 */ addiu  $t9, $t9, %lo(menuOptionsControlChanged)
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ bnez   $s0, .L56C
/* 0520 */ lw     $gp, 0x30($sp)
/* 0524 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 0528 */ lw     $s0, GOT_bss($gp)
/* 052C */ lw     $t8, 0x0($s2)
/* 0530 */ addiu  $s0, $s0, %lo(bss_130)
/* 0534 */ lw     $a0, 0x0($s0)
/* 0538 */ lw     $t0, 0x0($t8)
/* 053C */ lw     $t9, 0x24($t0)  # gDLL_cmdmenu[8]
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $gp, 0x30($sp)
/* 054C */ lw     $s1, GOT_bss($gp)
/* 0550 */ lw     $t9, GOT_text($gp)
/* 0554 */ addiu  $s1, $s1, %lo(bss_148)
/* 0558 */ lw     $t1, 0x0($s1)
/* 055C */ addiu  $t9, $t9, %lo(menuOptionsOpenMain)
/* 0560 */ jalr   $t9
/* 0564 */ sb     $v0, 0x3($t1)
/* 0568 */ lw     $gp, 0x30($sp)
.L56C:
/* 056C */ lw     $v1, GOT_data($gp)
/* 0570 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 0574 */ b      .LABC
/* 0578 */ lb     $v1, %lo(data_79C)($v1)
.L57C:
/* 057C */ lw     $t9, GOT_text($gp)
/* 0580 */ or     $a0, $s0, $zero
/* 0584 */ lw     $a1, 0x58($sp)
/* 0588 */ addiu  $t9, $t9, %lo(menuOptionsCheatsChanged)
/* 058C */ jalr   $t9
/* 0590 */ nop
/* 0594 */ bnez   $s0, .L620
/* 0598 */ lw     $gp, 0x30($sp)
/* 059C */ lw     $s1, GOT_bss($gp)
/* 05A0 */ or     $s0, $zero, $zero
/* 05A4 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 05A8 */ addiu  $s1, $s1, %lo(bss_130)
.L5AC:
/* 05AC */ lw     $t2, 0x0($s2)
/* 05B0 */ lw     $a0, 0x4($s1)
/* 05B4 */ lw     $t3, 0x0($t2)
/* 05B8 */ lw     $t9, 0x24($t3)  # gDLL_cmdmenu[8]
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $gp, 0x30($sp)
/* 05C8 */ andi   $a1, $v0, 0xFF
/* 05CC */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 05D0 */ lw     $t4, GOT_bss($gp)
/* 05D4 */ lw     $t6, 0x0($t6)
/* 05D8 */ lb     $t4, %lo(bss_1)($t4)
/* 05DC */ lw     $t7, 0x0($t6)
/* 05E0 */ addu   $a0, $t4, $s0
/* 05E4 */ andi   $t5, $a0, 0xFF
/* 05E8 */ lw     $t9, 0xBC($t7)  # gDLL_gameplay[46]
/* 05EC */ or     $a0, $t5, $zero
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ addiu  $s0, $s0, 0x1
/* 05FC */ addiu  $at, $zero, 0x4
/* 0600 */ addiu  $s1, $s1, 0x4
/* 0604 */ bne    $s0, $at, .L5AC
/* 0608 */ lw     $gp, 0x30($sp)
/* 060C */ lw     $t9, GOT_text($gp)
/* 0610 */ addiu  $t9, $t9, %lo(menuOptionsOpenMain)
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x30($sp)
.L620:
/* 0620 */ lw     $v1, GOT_data($gp)
/* 0624 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 0628 */ b      .LABC
/* 062C */ lb     $v1, %lo(data_79C)($v1)
.L630:
/* 0630 */ lw     $t9, GOT_text($gp)
/* 0634 */ or     $a0, $s0, $zero
/* 0638 */ lw     $a1, 0x58($sp)
/* 063C */ addiu  $t9, $t9, %lo(menuOptionsVideoChanged)
/* 0640 */ jalr   $t9
/* 0644 */ nop
/* 0648 */ bnez   $s0, .L6C0
/* 064C */ lw     $gp, 0x30($sp)
/* 0650 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 0654 */ lw     $s0, GOT_bss($gp)
/* 0658 */ lw     $t8, 0x0($s2)
/* 065C */ addiu  $s0, $s0, %lo(bss_130)
/* 0660 */ lw     $a0, 0x0($s0)
/* 0664 */ lw     $t0, 0x0($t8)
/* 0668 */ lw     $t9, 0x24($t0)  # gDLL_cmdmenu[8]
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x30($sp)
/* 0678 */ lw     $s1, GOT_bss($gp)
/* 067C */ addiu  $s1, $s1, %lo(bss_148)
/* 0680 */ lw     $t1, 0x0($s1)
/* 0684 */ sb     $v0, 0x4($t1)
/* 0688 */ lw     $t2, 0x0($s2)
/* 068C */ lw     $a0, 0x4($s0)
/* 0690 */ lw     $t3, 0x0($t2)
/* 0694 */ lw     $t9, 0x24($t3)  # gDLL_cmdmenu[8]
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x30($sp)
/* 06A4 */ lw     $t4, 0x0($s1)
/* 06A8 */ lw     $t9, GOT_text($gp)
/* 06AC */ sb     $v0, 0x5($t4)
/* 06B0 */ addiu  $t9, $t9, %lo(menuOptionsOpenMain)
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ lw     $gp, 0x30($sp)
.L6C0:
/* 06C0 */ lw     $v1, GOT_data($gp)
/* 06C4 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 06C8 */ b      .LABC
/* 06CC */ lb     $v1, %lo(data_79C)($v1)
.L6D0:
/* 06D0 */ lw     $t9, GOT_text($gp)
/* 06D4 */ or     $a0, $s0, $zero
/* 06D8 */ lw     $a1, 0x58($sp)
/* 06DC */ addiu  $t9, $t9, %lo(menuOptionsAudioChanged)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ bnez   $s0, .L784
/* 06EC */ lw     $gp, 0x30($sp)
/* 06F0 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 06F4 */ lw     $s0, GOT_bss($gp)
/* 06F8 */ lw     $t5, 0x0($s2)
/* 06FC */ addiu  $s0, $s0, %lo(bss_130)
/* 0700 */ lw     $a0, 0x0($s0)
/* 0704 */ lw     $t6, 0x0($t5)
/* 0708 */ lw     $t9, 0x24($t6)  # gDLL_cmdmenu[8]
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x30($sp)
/* 0718 */ lw     $s1, GOT_bss($gp)
/* 071C */ addiu  $s1, $s1, %lo(bss_148)
/* 0720 */ lw     $t7, 0x0($s1)
/* 0724 */ sb     $v0, 0x7($t7)
/* 0728 */ lw     $t8, 0x0($s2)
/* 072C */ lw     $a0, 0x4($s0)
/* 0730 */ lw     $t0, 0x0($t8)
/* 0734 */ lw     $t9, 0x24($t0)  # gDLL_cmdmenu[8]
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $t1, 0x0($s1)
/* 0744 */ lw     $gp, 0x30($sp)
/* 0748 */ sb     $v0, 0x8($t1)
/* 074C */ lw     $t2, 0x0($s2)
/* 0750 */ lw     $a0, 0x8($s0)
/* 0754 */ lw     $t3, 0x0($t2)
/* 0758 */ lw     $t9, 0x24($t3)  # gDLL_cmdmenu[8]
/* 075C */ jalr   $t9
/* 0760 */ nop
/* 0764 */ lw     $gp, 0x30($sp)
/* 0768 */ lw     $t4, 0x0($s1)
/* 076C */ lw     $t9, GOT_text($gp)
/* 0770 */ sb     $v0, 0x9($t4)
/* 0774 */ addiu  $t9, $t9, %lo(menuOptionsOpenMain)
/* 0778 */ jalr   $t9
/* 077C */ nop
/* 0780 */ lw     $gp, 0x30($sp)
.L784:
/* 0784 */ lw     $v1, GOT_data($gp)
/* 0788 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 078C */ b      .LABC
/* 0790 */ lb     $v1, %lo(data_79C)($v1)
.L794:
/* 0794 */ lw     $t9, GOT_text($gp)
/* 0798 */ or     $a0, $s0, $zero
/* 079C */ lw     $a1, 0x58($sp)
/* 07A0 */ addiu  $t9, $t9, %lo(menuOptionsCinemaChanged)
/* 07A4 */ jalr   $t9
/* 07A8 */ nop
/* 07AC */ bnez   $s0, .L7C8
/* 07B0 */ lw     $gp, 0x30($sp)
/* 07B4 */ lw     $t9, GOT_text($gp)
/* 07B8 */ addiu  $t9, $t9, %lo(menuOptionsOpenMain)
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x30($sp)
.L7C8:
/* 07C8 */ lw     $v1, GOT_data($gp)
/* 07CC */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 07D0 */ b      .LABC
/* 07D4 */ lb     $v1, %lo(data_79C)($v1)
.L7D8:
/* 07D8 */ addiu  $at, $zero, -0x1
/* 07DC */ beq    $s0, $at, .L834
/* 07E0 */ nop
/* 07E4 */ lw     $s0, GOT_bss($gp)
/* 07E8 */ lw     $t9, GOT_texFreeTexture($gp)
/* 07EC */ addiu  $s0, $s0, %lo(bss_118)
/* 07F0 */ jalr   $t9
/* 07F4 */ lw     $a0, 0x0($s0)
/* 07F8 */ lw     $gp, 0x30($sp)
/* 07FC */ addiu  $a0, $zero, 0x2DF
/* 0800 */ lw     $t9, GOT_texLoad($gp)
/* 0804 */ jalr   $t9
/* 0808 */ nop
/* 080C */ lw     $gp, 0x30($sp)
/* 0810 */ sw     $v0, 0x0($s0)
/* 0814 */ addiu  $a0, $zero, 0x1
/* 0818 */ lw     $t9, GOT_text($gp)
/* 081C */ addiu  $t9, $t9, %lo(menuOptionsOpenControl)
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ lw     $gp, 0x30($sp)
/* 082C */ b      .LB6C
/* 0830 */ or     $v0, $zero, $zero
.L834:
/* 0834 */ b      .LABC
/* 0838 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
.L83C:
/* 083C */ lw     $t9, GOT_joyGetStickSteps($gp)
/* 0840 */ or     $a0, $zero, $zero
/* 0844 */ addiu  $a1, $sp, 0x53
/* 0848 */ jalr   $t9
/* 084C */ addiu  $a2, $sp, 0x52
/* 0850 */ lb     $t5, 0x53($sp)
/* 0854 */ lw     $gp, 0x30($sp)
/* 0858 */ blezl  $t5, .L8D8
/* 085C */ lb     $t3, 0x53($sp)
/* 0860 */ lw     $s2, GOT_gDLL_amsfx($gp)
/* 0864 */ sw     $zero, 0x10($sp)
/* 0868 */ sw     $zero, 0x14($sp)
/* 086C */ lw     $t6, 0x0($s2)
/* 0870 */ sw     $zero, 0x18($sp)
/* 0874 */ or     $a0, $zero, $zero
/* 0878 */ lw     $t7, 0x0($t6)
/* 087C */ addiu  $a1, $zero, 0x5D5
/* 0880 */ addiu  $a2, $zero, 0x7F
/* 0884 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0888 */ or     $a3, $zero, $zero
/* 088C */ jalr   $t9
/* 0890 */ nop
/* 0894 */ lw     $gp, 0x30($sp)
/* 0898 */ addiu  $t2, $zero, 0x7
/* 089C */ lw     $s1, GOT_bss($gp)
/* 08A0 */ addiu  $s1, $s1, %lo(bss_148)
/* 08A4 */ lw     $v1, 0x0($s1)
/* 08A8 */ lb     $t8, 0xB($v1)
/* 08AC */ addiu  $t0, $t8, 0x1
/* 08B0 */ sb     $t0, 0xB($v1)
/* 08B4 */ lw     $v1, 0x0($s1)
/* 08B8 */ lb     $t1, 0xB($v1)
/* 08BC */ slti   $at, $t1, 0x8
/* 08C0 */ bnel   $at, $zero, .L954
/* 08C4 */ lb     $v0, 0x52($sp)
/* 08C8 */ sb     $t2, 0xB($v1)
/* 08CC */ b      .L950
/* 08D0 */ sb     $zero, 0x53($sp)
/* 08D4 */ lb     $t3, 0x53($sp)
.L8D8:
/* 08D8 */ bgezl  $t3, .L954
/* 08DC */ lb     $v0, 0x52($sp)
/* 08E0 */ lw     $s2, GOT_gDLL_amsfx($gp)
/* 08E4 */ sw     $zero, 0x10($sp)
/* 08E8 */ sw     $zero, 0x14($sp)
/* 08EC */ lw     $t4, 0x0($s2)
/* 08F0 */ sw     $zero, 0x18($sp)
/* 08F4 */ or     $a0, $zero, $zero
/* 08F8 */ lw     $t5, 0x0($t4)
/* 08FC */ addiu  $a1, $zero, 0x5D5
/* 0900 */ addiu  $a2, $zero, 0x7F
/* 0904 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0908 */ or     $a3, $zero, $zero
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ lw     $gp, 0x30($sp)
/* 0918 */ addiu  $t0, $zero, -0x7
/* 091C */ lw     $s1, GOT_bss($gp)
/* 0920 */ addiu  $s1, $s1, %lo(bss_148)
/* 0924 */ lw     $v1, 0x0($s1)
/* 0928 */ lb     $t6, 0xB($v1)
/* 092C */ addiu  $t7, $t6, -0x1
/* 0930 */ sb     $t7, 0xB($v1)
/* 0934 */ lw     $v1, 0x0($s1)
/* 0938 */ lb     $t8, 0xB($v1)
/* 093C */ slti   $at, $t8, -0x7
/* 0940 */ beql   $at, $zero, .L954
/* 0944 */ lb     $v0, 0x52($sp)
/* 0948 */ sb     $t0, 0xB($v1)
/* 094C */ sb     $zero, 0x53($sp)
.L950:
/* 0950 */ lb     $v0, 0x52($sp)
.L954:
/* 0954 */ lw     $s1, GOT_bss($gp)
/* 0958 */ lw     $s2, GOT_gDLL_amsfx($gp)
/* 095C */ blez   $v0, .L9CC
/* 0960 */ addiu  $s1, $s1, %lo(bss_148)
/* 0964 */ lw     $t1, 0x0($s2)
/* 0968 */ sw     $zero, 0x10($sp)
/* 096C */ sw     $zero, 0x14($sp)
/* 0970 */ sw     $zero, 0x18($sp)
/* 0974 */ lw     $t2, 0x0($t1)
/* 0978 */ or     $a0, $zero, $zero
/* 097C */ addiu  $a1, $zero, 0x5D5
/* 0980 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0984 */ addiu  $a2, $zero, 0x7F
/* 0988 */ or     $a3, $zero, $zero
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $v1, 0x0($s1)
/* 0998 */ lw     $gp, 0x30($sp)
/* 099C */ addiu  $t6, $zero, -0x7
/* 09A0 */ lb     $t3, 0xC($v1)
/* 09A4 */ addiu  $t4, $t3, -0x1
/* 09A8 */ sb     $t4, 0xC($v1)
/* 09AC */ lw     $v1, 0x0($s1)
/* 09B0 */ lb     $t5, 0xC($v1)
/* 09B4 */ slti   $at, $t5, -0x7
/* 09B8 */ beql   $at, $zero, .LA3C
/* 09BC */ lb     $t4, 0x53($sp)
/* 09C0 */ sb     $t6, 0xC($v1)
/* 09C4 */ b      .LA38
/* 09C8 */ sb     $zero, 0x52($sp)
.L9CC:
/* 09CC */ bgezl  $v0, .LA3C
/* 09D0 */ lb     $t4, 0x53($sp)
/* 09D4 */ lw     $t7, 0x0($s2)
/* 09D8 */ sw     $zero, 0x10($sp)
/* 09DC */ sw     $zero, 0x14($sp)
/* 09E0 */ sw     $zero, 0x18($sp)
/* 09E4 */ lw     $t8, 0x0($t7)
/* 09E8 */ or     $a0, $zero, $zero
/* 09EC */ addiu  $a1, $zero, 0x5D5
/* 09F0 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 09F4 */ addiu  $a2, $zero, 0x7F
/* 09F8 */ or     $a3, $zero, $zero
/* 09FC */ jalr   $t9
/* 0A00 */ nop
/* 0A04 */ lw     $v1, 0x0($s1)
/* 0A08 */ lw     $gp, 0x30($sp)
/* 0A0C */ addiu  $t3, $zero, 0x7
/* 0A10 */ lb     $t0, 0xC($v1)
/* 0A14 */ addiu  $t1, $t0, 0x1
/* 0A18 */ sb     $t1, 0xC($v1)
/* 0A1C */ lw     $v1, 0x0($s1)
/* 0A20 */ lb     $t2, 0xC($v1)
/* 0A24 */ slti   $at, $t2, 0x8
/* 0A28 */ bnel   $at, $zero, .LA3C
/* 0A2C */ lb     $t4, 0x53($sp)
/* 0A30 */ sb     $t3, 0xC($v1)
/* 0A34 */ sb     $zero, 0x52($sp)
.LA38:
/* 0A38 */ lb     $t4, 0x53($sp)
.LA3C:
/* 0A3C */ lb     $v0, 0x52($sp)
/* 0A40 */ bnel   $t4, $zero, .LA54
/* 0A44 */ lw     $v1, 0x0($s1)
/* 0A48 */ beql   $v0, $zero, .LA70
/* 0A4C */ addiu  $at, $zero, -0x1
/* 0A50 */ lw     $v1, 0x0($s1)
.LA54:
/* 0A54 */ lw     $t9, GOT_viSetOffset($gp)
/* 0A58 */ addiu  $a0, $zero, 0x1
/* 0A5C */ lb     $a1, 0xB($v1)
/* 0A60 */ jalr   $t9
/* 0A64 */ lb     $a2, 0xC($v1)
/* 0A68 */ lw     $gp, 0x30($sp)
/* 0A6C */ addiu  $at, $zero, -0x1
.LA70:
/* 0A70 */ beq    $s0, $at, .LAA8
/* 0A74 */ nop
/* 0A78 */ lw     $t9, GOT_joyResetStickRepeat($gp)
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ lw     $gp, 0x30($sp)
/* 0A88 */ addiu  $a0, $zero, 0x2
/* 0A8C */ lw     $t9, GOT_text($gp)
/* 0A90 */ addiu  $t9, $t9, %lo(menuOptionsOpenVideo)
/* 0A94 */ jalr   $t9
/* 0A98 */ nop
/* 0A9C */ lw     $gp, 0x30($sp)
/* 0AA0 */ b      .LB6C
/* 0AA4 */ or     $v0, $zero, $zero
.LAA8:
/* 0AA8 */ lw     $v1, GOT_data($gp)
/* 0AAC */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 0AB0 */ b      .LABC
/* 0AB4 */ lb     $v1, %lo(data_79C)($v1)
.LAB8:
/* 0AB8 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
.LABC:
/* 0ABC */ beql   $v1, $zero, .LB6C
/* 0AC0 */ or     $v0, $zero, $zero
/* 0AC4 */ lw     $v0, GOT_bss($gp)
/* 0AC8 */ or     $s0, $zero, $zero
/* 0ACC */ lb     $v0, %lo(bss_12C)($v0)
/* 0AD0 */ blezl  $v0, .LB6C
/* 0AD4 */ or     $v0, $zero, $zero
/* 0AD8 */ lw     $s1, GOT_bss($gp)
/* 0ADC */ addiu  $s1, $s1, %lo(bss_130)
.LAE0:
/* 0AE0 */ lw     $a0, 0x0($s1)
/* 0AE4 */ lw     $t5, 0x58($sp)
/* 0AE8 */ beql   $a0, $zero, .LB5C
/* 0AEC */ addiu  $s0, $s0, 0x1
/* 0AF0 */ bnel   $s0, $t5, .LB1C
/* 0AF4 */ lw     $t8, 0x0($s2)
/* 0AF8 */ lw     $t6, 0x0($s2)
/* 0AFC */ addiu  $a1, $zero, 0x1
/* 0B00 */ lw     $t7, 0x0($t6)
/* 0B04 */ lw     $t9, 0x20($t7)  # gDLL_cmdmenu[7]
/* 0B08 */ jalr   $t9
/* 0B0C */ nop
/* 0B10 */ b      .LB34
/* 0B14 */ lw     $gp, 0x30($sp)
/* 0B18 */ lw     $t8, 0x0($s2)
.LB1C:
/* 0B1C */ or     $a1, $zero, $zero
/* 0B20 */ lw     $t0, 0x0($t8)
/* 0B24 */ lw     $t9, 0x20($t0)  # gDLL_cmdmenu[7]
/* 0B28 */ jalr   $t9
/* 0B2C */ nop
/* 0B30 */ lw     $gp, 0x30($sp)
.LB34:
/* 0B34 */ lw     $t1, 0x0($s2)
/* 0B38 */ lw     $a0, 0x0($s1)
/* 0B3C */ lw     $t2, 0x0($t1)
/* 0B40 */ lw     $t9, 0x14($t2)  # gDLL_cmdmenu[4]
/* 0B44 */ jalr   $t9
/* 0B48 */ nop
/* 0B4C */ lw     $gp, 0x30($sp)
/* 0B50 */ lw     $v0, GOT_bss($gp)
/* 0B54 */ lb     $v0, %lo(bss_12C)($v0)
/* 0B58 */ addiu  $s0, $s0, 0x1
.LB5C:
/* 0B5C */ slt    $at, $s0, $v0
/* 0B60 */ bnez   $at, .LAE0
/* 0B64 */ addiu  $s1, $s1, 0x4
/* 0B68 */ or     $v0, $zero, $zero
.LB6C:
/* 0B6C */ lw     $ra, 0x34($sp)
/* 0B70 */ lw     $s0, 0x24($sp)
/* 0B74 */ lw     $s1, 0x28($sp)
/* 0B78 */ lw     $s2, 0x2C($sp)
/* 0B7C */ jr     $ra
/* 0B80 */ addiu  $sp, $sp, 0x60

# does nothing
# export 1
glabel menuOptionsEmptyExport1
/* 0B84 */ jr     $ra
/* 0B88 */ nop

# Draws the open page.
# export 2
glabel menuOptionsDraw
/* 0B8C */ lui    $gp, 0x0
/* 0B90 */ ori    $gp, $gp, 0x0
/* 0B94 */ nop
/* 0B98 */ addiu  $sp, $sp, -0x88
/* 0B9C */ sw     $s2, 0x30($sp)
/* 0BA0 */ lw     $s2, GOT_data($gp)
/* 0BA4 */ sw     $ra, 0x44($sp)
/* 0BA8 */ sw     $gp, 0x40($sp)
/* 0BAC */ sw     $s5, 0x3C($sp)
/* 0BB0 */ sw     $s4, 0x38($sp)
/* 0BB4 */ sw     $s3, 0x34($sp)
/* 0BB8 */ sw     $s1, 0x2C($sp)
/* 0BBC */ sw     $s0, 0x28($sp)
/* 0BC0 */ sw     $a0, 0x88($sp)
/* 0BC4 */ sw     $a1, 0x8C($sp)
/* 0BC8 */ sw     $a2, 0x90($sp)
/* 0BCC */ addiu  $s2, $s2, %lo(data_79C)
/* 0BD0 */ lw     $t9, GOT_bss($gp)
/* 0BD4 */ lb     $t6, 0x0($s2)
/* 0BD8 */ lw     $t8, GOT_data($gp)
/* 0BDC */ lb     $t9, %lo(bss_2)($t9)
/* 0BE0 */ sll    $t7, $t6, 4
/* 0BE4 */ addiu  $t8, $t8, %lo(data_704)
/* 0BE8 */ beqz   $t9, .LC04
/* 0BEC */ addu   $s0, $t7, $t8
/* 0BF0 */ lw     $t0, GOT_bss($gp)
/* 0BF4 */ lb     $t0, %lo(bss_3)($t0)
/* 0BF8 */ slti   $at, $t0, 0xB
/* 0BFC */ bnel   $at, $zero, .L1684
/* 0C00 */ lw     $ra, 0x44($sp)
.LC04:
/* 0C04 */ lw     $t9, GOT_viGetSize($gp)
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ lw     $gp, 0x40($sp)
/* 0C14 */ or     $s1, $v0, $zero
/* 0C18 */ lw     $t9, GOT_viGetSize($gp)
/* 0C1C */ jalr   $t9
/* 0C20 */ nop
/* 0C24 */ lw     $gp, 0x40($sp)
/* 0C28 */ srl    $t1, $v0, 16
/* 0C2C */ sw     $t1, 0x10($sp)
/* 0C30 */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 0C34 */ addiu  $a0, $zero, 0x1
/* 0C38 */ or     $a1, $zero, $zero
/* 0C3C */ or     $a2, $zero, $zero
/* 0C40 */ jalr   $t9
/* 0C44 */ andi   $a3, $s1, 0xFFFF
/* 0C48 */ lw     $gp, 0x40($sp)
/* 0C4C */ addiu  $a0, $zero, 0x1
/* 0C50 */ lw     $t9, GOT_fontClearWindow($gp)
/* 0C54 */ jalr   $t9
/* 0C58 */ nop
/* 0C5C */ lb     $v0, 0x0($s2)
/* 0C60 */ addiu  $at, $zero, 0x8
/* 0C64 */ lw     $gp, 0x40($sp)
/* 0C68 */ bne    $v0, $at, .LEA0
/* 0C6C */ lw     $a0, 0x88($sp)
/* 0C70 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0C74 */ lw     $a1, GOT_bss($gp)
/* 0C78 */ addiu  $t2, $zero, 0xFF
/* 0C7C */ addiu  $t3, $zero, 0x2
/* 0C80 */ sw     $t3, 0x1C($sp)
/* 0C84 */ sw     $t2, 0x18($sp)
/* 0C88 */ or     $a2, $zero, $zero
/* 0C8C */ or     $a3, $zero, $zero
/* 0C90 */ sw     $zero, 0x10($sp)
/* 0C94 */ sw     $zero, 0x14($sp)
/* 0C98 */ jalr   $t9
/* 0C9C */ lw     $a1, %lo(bss_118)($a1)
/* 0CA0 */ lw     $gp, 0x40($sp)
/* 0CA4 */ addiu  $t4, $zero, 0xFF
/* 0CA8 */ addiu  $t5, $zero, 0x1
/* 0CAC */ lw     $s0, GOT_bss($gp)
/* 0CB0 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0CB4 */ sw     $t5, 0x1C($sp)
/* 0CB8 */ addiu  $s0, $s0, %lo(bss_11C)
/* 0CBC */ lw     $a1, 0x0($s0)
/* 0CC0 */ sw     $t4, 0x18($sp)
/* 0CC4 */ lw     $a0, 0x88($sp)
/* 0CC8 */ addiu  $a2, $zero, 0x26
/* 0CCC */ addiu  $a3, $zero, 0x24
/* 0CD0 */ sw     $zero, 0x10($sp)
/* 0CD4 */ jalr   $t9
/* 0CD8 */ sw     $zero, 0x14($sp)
/* 0CDC */ lw     $gp, 0x40($sp)
/* 0CE0 */ addiu  $t6, $zero, 0xFF
/* 0CE4 */ addiu  $t7, $zero, 0x1
/* 0CE8 */ lw     $s1, GOT_bss($gp)
/* 0CEC */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0CF0 */ sw     $t7, 0x1C($sp)
/* 0CF4 */ addiu  $s1, $s1, %lo(bss_120)
/* 0CF8 */ lw     $a1, 0x0($s1)
/* 0CFC */ sw     $t6, 0x18($sp)
/* 0D00 */ lw     $a0, 0x88($sp)
/* 0D04 */ addiu  $a2, $zero, 0x26
/* 0D08 */ addiu  $a3, $zero, 0x24
/* 0D0C */ sw     $zero, 0x10($sp)
/* 0D10 */ jalr   $t9
/* 0D14 */ sw     $zero, 0x14($sp)
/* 0D18 */ lw     $gp, 0x40($sp)
/* 0D1C */ addiu  $t9, $zero, 0x1
/* 0D20 */ sw     $t9, 0x1C($sp)
/* 0D24 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0D28 */ addiu  $t8, $zero, 0xFF
/* 0D2C */ sw     $t8, 0x18($sp)
/* 0D30 */ lw     $a0, 0x88($sp)
/* 0D34 */ lw     $a1, 0x0($s0)
/* 0D38 */ addiu  $a2, $zero, 0x257
/* 0D3C */ addiu  $a3, $zero, 0x24
/* 0D40 */ sw     $zero, 0x10($sp)
/* 0D44 */ jalr   $t9
/* 0D48 */ sw     $zero, 0x14($sp)
/* 0D4C */ lw     $gp, 0x40($sp)
/* 0D50 */ addiu  $t0, $zero, 0xFF
/* 0D54 */ addiu  $t1, $zero, 0x1
/* 0D58 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0D5C */ sw     $t1, 0x1C($sp)
/* 0D60 */ sw     $t0, 0x18($sp)
/* 0D64 */ lw     $a0, 0x88($sp)
/* 0D68 */ lw     $a1, 0x0($s1)
/* 0D6C */ addiu  $a2, $zero, 0x26
/* 0D70 */ addiu  $a3, $zero, 0x1B6
/* 0D74 */ sw     $zero, 0x10($sp)
/* 0D78 */ jalr   $t9
/* 0D7C */ sw     $zero, 0x14($sp)
/* 0D80 */ lw     $gp, 0x40($sp)
/* 0D84 */ addiu  $a0, $zero, 0x1
/* 0D88 */ addiu  $a1, $zero, 0x4
/* 0D8C */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0D90 */ jalr   $t9
/* 0D94 */ nop
/* 0D98 */ lw     $gp, 0x40($sp)
/* 0D9C */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 0DA0 */ lw     $t2, 0x0($t2)
/* 0DA4 */ lw     $t3, 0x0($t2)
/* 0DA8 */ lw     $t9, 0x28($t3)  # gDLL_picmenu[9]
/* 0DAC */ jalr   $t9
/* 0DB0 */ nop
/* 0DB4 */ lw     $gp, 0x40($sp)
/* 0DB8 */ addiu  $a0, $zero, 0x1
/* 0DBC */ addiu  $a1, $zero, 0xFF
/* 0DC0 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0DC4 */ addiu  $a2, $zero, 0xFF
/* 0DC8 */ addiu  $a3, $zero, 0xFF
/* 0DCC */ sw     $zero, 0x10($sp)
/* 0DD0 */ jalr   $t9
/* 0DD4 */ sw     $v0, 0x14($sp)
/* 0DD8 */ lw     $gp, 0x40($sp)
/* 0DDC */ addiu  $t4, $zero, 0x1
/* 0DE0 */ addiu  $t5, $zero, 0x4
/* 0DE4 */ lw     $t9, GOT_fontAddText($gp)
/* 0DE8 */ lw     $a3, GOT_data($gp)
/* 0DEC */ sw     $t5, 0x14($sp)
/* 0DF0 */ sw     $t4, 0x10($sp)
/* 0DF4 */ addiu  $a0, $zero, 0x1
/* 0DF8 */ addiu  $a1, $zero, 0x140
/* 0DFC */ addiu  $a2, $zero, 0x2A
/* 0E00 */ jalr   $t9
/* 0E04 */ addiu  $a3, $a3, %lo(data_0)
/* 0E08 */ lw     $gp, 0x40($sp)
/* 0E0C */ addiu  $t6, $zero, 0x1
/* 0E10 */ addiu  $t7, $zero, 0x4
/* 0E14 */ lw     $t9, GOT_fontAddText($gp)
/* 0E18 */ lw     $a3, GOT_data($gp)
/* 0E1C */ sw     $t7, 0x14($sp)
/* 0E20 */ sw     $t6, 0x10($sp)
/* 0E24 */ addiu  $a0, $zero, 0x1
/* 0E28 */ addiu  $a1, $zero, 0x140
/* 0E2C */ addiu  $a2, $zero, 0x190
/* 0E30 */ jalr   $t9
/* 0E34 */ addiu  $a3, $a3, %lo(data_4)
/* 0E38 */ lw     $gp, 0x40($sp)
/* 0E3C */ addiu  $t8, $zero, 0x1
/* 0E40 */ sw     $t8, 0x10($sp)
/* 0E44 */ lw     $t9, GOT_fontAddText($gp)
/* 0E48 */ lw     $a3, GOT_data($gp)
/* 0E4C */ addiu  $a0, $zero, 0x1
/* 0E50 */ addiu  $a1, $zero, 0x30
/* 0E54 */ addiu  $a2, $zero, 0xEB
/* 0E58 */ sw     $zero, 0x14($sp)
/* 0E5C */ jalr   $t9
/* 0E60 */ addiu  $a3, $a3, %lo(data_8)
/* 0E64 */ lw     $gp, 0x40($sp)
/* 0E68 */ addiu  $t0, $zero, 0x1
/* 0E6C */ sw     $t0, 0x10($sp)
/* 0E70 */ lw     $t9, GOT_fontAddText($gp)
/* 0E74 */ lw     $a3, GOT_data($gp)
/* 0E78 */ addiu  $a0, $zero, 0x1
/* 0E7C */ addiu  $a1, $zero, 0x242
/* 0E80 */ addiu  $a2, $zero, 0xEB
/* 0E84 */ sw     $zero, 0x14($sp)
/* 0E88 */ jalr   $t9
/* 0E8C */ addiu  $a3, $a3, %lo(data_C)
/* 0E90 */ lw     $gp, 0x40($sp)
/* 0E94 */ lw     $s4, GOT_bss($gp)
/* 0E98 */ b      .L1624
/* 0E9C */ addiu  $s4, $s4, %lo(bss_0)
.LEA0:
/* 0EA0 */ addiu  $at, $zero, 0x7
/* 0EA4 */ bne    $v0, $at, .L1110
/* 0EA8 */ lw     $a0, 0x88($sp)
/* 0EAC */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0EB0 */ lw     $a1, GOT_bss($gp)
/* 0EB4 */ addiu  $t1, $zero, 0xFF
/* 0EB8 */ addiu  $t2, $zero, 0x2
/* 0EBC */ sw     $t2, 0x1C($sp)
/* 0EC0 */ sw     $t1, 0x18($sp)
/* 0EC4 */ or     $a2, $zero, $zero
/* 0EC8 */ or     $a3, $zero, $zero
/* 0ECC */ sw     $zero, 0x10($sp)
/* 0ED0 */ sw     $zero, 0x14($sp)
/* 0ED4 */ jalr   $t9
/* 0ED8 */ lw     $a1, %lo(bss_118)($a1)
/* 0EDC */ lw     $gp, 0x40($sp)
/* 0EE0 */ addiu  $a0, $zero, 0x1
/* 0EE4 */ or     $a1, $zero, $zero
/* 0EE8 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0EEC */ jalr   $t9
/* 0EF0 */ nop
/* 0EF4 */ lw     $gp, 0x40($sp)
/* 0EF8 */ addiu  $s5, $zero, 0xB
/* 0EFC */ or     $s3, $zero, $zero
/* 0F00 */ lw     $s1, GOT_data($gp)
/* 0F04 */ lw     $s4, GOT_data($gp)
/* 0F08 */ or     $s2, $zero, $zero
/* 0F0C */ addiu  $s1, $s1, %lo(data_7A0)
/* 0F10 */ addiu  $s4, $s4, %lo(data_798)
.LF14:
/* 0F14 */ addiu  $t9, $zero, 0xFF
/* 0F18 */ sw     $t9, 0x14($sp)
/* 0F1C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0F20 */ addiu  $t3, $zero, 0xFF
/* 0F24 */ sw     $t3, 0x10($sp)
/* 0F28 */ addiu  $a0, $zero, 0x1
/* 0F2C */ addiu  $a1, $zero, 0xE1
/* 0F30 */ addiu  $a2, $zero, 0xAB
/* 0F34 */ jalr   $t9
/* 0F38 */ addiu  $a3, $zero, 0x61
/* 0F3C */ lw     $t4, 0x0($s4)
/* 0F40 */ lw     $gp, 0x40($sp)
/* 0F44 */ addiu  $t7, $zero, 0x1
/* 0F48 */ lw     $t5, 0x8($t4)
/* 0F4C */ lw     $t9, GOT_fontAddText($gp)
/* 0F50 */ addiu  $a0, $zero, 0x1
/* 0F54 */ addu   $t6, $t5, $s2
/* 0F58 */ lw     $a3, 0x0($t6)
/* 0F5C */ sw     $zero, 0x14($sp)
/* 0F60 */ sw     $t7, 0x10($sp)
/* 0F64 */ lh     $a1, 0x0($s1)
/* 0F68 */ jalr   $t9
/* 0F6C */ lh     $a2, 0x2($s1)
/* 0F70 */ lw     $gp, 0x40($sp)
/* 0F74 */ addiu  $t8, $zero, 0xFF
/* 0F78 */ addiu  $t0, $zero, 0x96
/* 0F7C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 0F80 */ sw     $t0, 0x14($sp)
/* 0F84 */ sw     $t8, 0x10($sp)
/* 0F88 */ addiu  $a0, $zero, 0x1
/* 0F8C */ or     $a1, $zero, $zero
/* 0F90 */ or     $a2, $zero, $zero
/* 0F94 */ jalr   $t9
/* 0F98 */ or     $a3, $zero, $zero
/* 0F9C */ lw     $t1, 0x0($s4)
/* 0FA0 */ lw     $gp, 0x40($sp)
/* 0FA4 */ addiu  $t9, $zero, 0x2
/* 0FA8 */ lw     $t2, 0x8($t1)
/* 0FAC */ lh     $a1, 0x0($s1)
/* 0FB0 */ lh     $a2, 0x2($s1)
/* 0FB4 */ addu   $t3, $t2, $s2
/* 0FB8 */ lw     $a3, 0x0($t3)
/* 0FBC */ sw     $t9, 0x10($sp)
/* 0FC0 */ lw     $t9, GOT_fontAddText($gp)
/* 0FC4 */ sw     $zero, 0x14($sp)
/* 0FC8 */ addiu  $a0, $zero, 0x1
/* 0FCC */ addiu  $a1, $a1, -0x1
/* 0FD0 */ jalr   $t9
/* 0FD4 */ addiu  $a2, $a2, -0x1
/* 0FD8 */ addiu  $s3, $s3, 0x1
/* 0FDC */ slt    $at, $s3, $s5
/* 0FE0 */ lw     $gp, 0x40($sp)
/* 0FE4 */ addiu  $s2, $s2, 0x4
/* 0FE8 */ bnez   $at, .LF14
/* 0FEC */ addiu  $s1, $s1, 0x4
/* 0FF0 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0FF4 */ addiu  $a0, $zero, 0x1
/* 0FF8 */ addiu  $a1, $zero, 0x1
/* 0FFC */ jalr   $t9
/* 1000 */ nop
/* 1004 */ addiu  $s5, $zero, 0x1B
/* 1008 */ slt    $at, $s3, $s5
/* 100C */ beqz   $at, .L1104
/* 1010 */ lw     $gp, 0x40($sp)
/* 1014 */ lw     $s3, GOT_data($gp)
/* 1018 */ lw     $s0, GOT_data($gp)
/* 101C */ addiu  $s3, $s3, %lo(data_7A0)
/* 1020 */ addiu  $s3, $s3, 0x6C
/* 1024 */ addiu  $s0, $s0, %lo(data_7CC)
.L1028:
/* 1028 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 102C */ addiu  $t4, $zero, 0xFF
/* 1030 */ addiu  $t5, $zero, 0xFF
/* 1034 */ sw     $t5, 0x14($sp)
/* 1038 */ sw     $t4, 0x10($sp)
/* 103C */ addiu  $a0, $zero, 0x1
/* 1040 */ addiu  $a1, $zero, 0xB7
/* 1044 */ addiu  $a2, $zero, 0x8B
/* 1048 */ jalr   $t9
/* 104C */ addiu  $a3, $zero, 0x61
/* 1050 */ lw     $t6, 0x0($s4)
/* 1054 */ lw     $gp, 0x40($sp)
/* 1058 */ addiu  $t0, $zero, 0x1
/* 105C */ lw     $t7, 0x8($t6)
/* 1060 */ lw     $t9, GOT_fontAddText($gp)
/* 1064 */ addiu  $a0, $zero, 0x1
/* 1068 */ addu   $t8, $t7, $s2
/* 106C */ lw     $a3, 0x0($t8)
/* 1070 */ sw     $zero, 0x14($sp)
/* 1074 */ sw     $t0, 0x10($sp)
/* 1078 */ lh     $a1, 0x0($s0)
/* 107C */ jalr   $t9
/* 1080 */ lh     $a2, 0x2($s0)
/* 1084 */ lw     $gp, 0x40($sp)
/* 1088 */ addiu  $t1, $zero, 0xFF
/* 108C */ addiu  $t2, $zero, 0x96
/* 1090 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1094 */ sw     $t2, 0x14($sp)
/* 1098 */ sw     $t1, 0x10($sp)
/* 109C */ addiu  $a0, $zero, 0x1
/* 10A0 */ or     $a1, $zero, $zero
/* 10A4 */ or     $a2, $zero, $zero
/* 10A8 */ jalr   $t9
/* 10AC */ or     $a3, $zero, $zero
/* 10B0 */ lw     $t3, 0x0($s4)
/* 10B4 */ lw     $gp, 0x40($sp)
/* 10B8 */ lh     $a1, 0x0($s0)
/* 10BC */ lw     $t9, 0x8($t3)
/* 10C0 */ lh     $a2, 0x2($s0)
/* 10C4 */ addiu  $t5, $zero, 0x2
/* 10C8 */ addu   $t4, $t9, $s2
/* 10CC */ lw     $t9, GOT_fontAddText($gp)
/* 10D0 */ lw     $a3, 0x0($t4)
/* 10D4 */ sw     $zero, 0x14($sp)
/* 10D8 */ sw     $t5, 0x10($sp)
/* 10DC */ addiu  $a0, $zero, 0x1
/* 10E0 */ addiu  $a1, $a1, -0x1
/* 10E4 */ jalr   $t9
/* 10E8 */ addiu  $a2, $a2, -0x1
/* 10EC */ addiu  $s1, $s1, 0x4
/* 10F0 */ sltu   $at, $s1, $s3
/* 10F4 */ lw     $gp, 0x40($sp)
/* 10F8 */ addiu  $s2, $s2, 0x4
/* 10FC */ bnez   $at, .L1028
/* 1100 */ addiu  $s0, $s0, 0x4
.L1104:
/* 1104 */ lw     $s4, GOT_bss($gp)
/* 1108 */ b      .L1624
/* 110C */ addiu  $s4, $s4, %lo(bss_0)
.L1110:
/* 1110 */ lw     $s4, GOT_bss($gp)
/* 1114 */ or     $a2, $zero, $zero
/* 1118 */ or     $a3, $zero, $zero
/* 111C */ addiu  $s4, $s4, %lo(bss_0)
/* 1120 */ lb     $t6, 0x0($s4)
/* 1124 */ addiu  $t7, $zero, 0xFF
/* 1128 */ addiu  $t8, $zero, 0x2
/* 112C */ beqz   $t6, .L1444
/* 1130 */ addiu  $a0, $sp, 0x74
/* 1134 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 1138 */ lw     $a1, GOT_bss($gp)
/* 113C */ lw     $a0, 0x88($sp)
/* 1140 */ sw     $zero, 0x10($sp)
/* 1144 */ sw     $zero, 0x14($sp)
/* 1148 */ sw     $t7, 0x18($sp)
/* 114C */ sw     $t8, 0x1C($sp)
/* 1150 */ jalr   $t9
/* 1154 */ lw     $a1, %lo(bss_118)($a1)
/* 1158 */ lw     $gp, 0x40($sp)
/* 115C */ addiu  $a0, $zero, 0x1
/* 1160 */ addiu  $a1, $zero, 0x4
/* 1164 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 1168 */ jalr   $t9
/* 116C */ nop
/* 1170 */ lw     $gp, 0x40($sp)
/* 1174 */ addiu  $t0, $zero, 0xFF
/* 1178 */ sw     $t0, 0x14($sp)
/* 117C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1180 */ addiu  $a0, $zero, 0x1
/* 1184 */ addiu  $a1, $zero, 0xFF
/* 1188 */ addiu  $a2, $zero, 0xFF
/* 118C */ addiu  $a3, $zero, 0xFF
/* 1190 */ jalr   $t9
/* 1194 */ sw     $zero, 0x10($sp)
/* 1198 */ lw     $gp, 0x40($sp)
/* 119C */ addiu  $t9, $zero, 0x1
/* 11A0 */ addiu  $t3, $zero, 0x1
/* 11A4 */ lw     $s1, GOT_data($gp)
/* 11A8 */ addiu  $a0, $zero, 0x1
/* 11AC */ addiu  $a1, $zero, 0x238
/* 11B0 */ addiu  $s1, $s1, %lo(data_794)
/* 11B4 */ lw     $t1, 0x0($s1)
/* 11B8 */ addiu  $a2, $zero, 0x3F
/* 11BC */ lw     $t2, 0x8($t1)
/* 11C0 */ lw     $a3, 0x4($t2)
/* 11C4 */ sw     $t9, 0x14($sp)
/* 11C8 */ lw     $t9, GOT_fontAddText($gp)
/* 11CC */ sw     $t3, 0x10($sp)
/* 11D0 */ jalr   $t9
/* 11D4 */ nop
/* 11D8 */ lw     $gp, 0x40($sp)
/* 11DC */ addiu  $t4, $zero, 0xFF
/* 11E0 */ addiu  $t5, $zero, 0xFF
/* 11E4 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 11E8 */ sw     $t5, 0x14($sp)
/* 11EC */ sw     $t4, 0x10($sp)
/* 11F0 */ addiu  $a0, $zero, 0x1
/* 11F4 */ or     $a1, $zero, $zero
/* 11F8 */ or     $a2, $zero, $zero
/* 11FC */ jalr   $t9
/* 1200 */ or     $a3, $zero, $zero
/* 1204 */ lw     $t6, 0x0($s1)
/* 1208 */ lw     $gp, 0x40($sp)
/* 120C */ addiu  $t8, $zero, 0x2
/* 1210 */ lw     $t7, 0x8($t6)
/* 1214 */ lw     $t9, GOT_fontAddText($gp)
/* 1218 */ addiu  $t0, $zero, 0x1
/* 121C */ lw     $a3, 0x4($t7)
/* 1220 */ sw     $t0, 0x14($sp)
/* 1224 */ sw     $t8, 0x10($sp)
/* 1228 */ addiu  $a0, $zero, 0x1
/* 122C */ addiu  $a1, $zero, 0x233
/* 1230 */ jalr   $t9
/* 1234 */ addiu  $a2, $zero, 0x3A
/* 1238 */ lb     $t1, 0x9($s0)
/* 123C */ addiu  $s3, $zero, -0x1
/* 1240 */ lw     $gp, 0x40($sp)
/* 1244 */ beq    $s3, $t1, .L1314
/* 1248 */ addiu  $a0, $zero, 0x1
/* 124C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1250 */ addiu  $t2, $zero, 0xFF
/* 1254 */ sw     $t2, 0x14($sp)
/* 1258 */ addiu  $a1, $zero, 0xFF
/* 125C */ addiu  $a2, $zero, 0xFF
/* 1260 */ addiu  $a3, $zero, 0xFF
/* 1264 */ jalr   $t9
/* 1268 */ sw     $zero, 0x10($sp)
/* 126C */ lw     $t3, 0x0($s1)
/* 1270 */ lb     $t4, 0x9($s0)
/* 1274 */ lw     $gp, 0x40($sp)
/* 1278 */ lw     $t9, 0x8($t3)
/* 127C */ sll    $t5, $t4, 2
/* 1280 */ addiu  $t7, $zero, 0x1
/* 1284 */ addu   $t6, $t9, $t5
/* 1288 */ lw     $t9, GOT_fontAddText($gp)
/* 128C */ lw     $a3, 0x0($t6)
/* 1290 */ sw     $zero, 0x14($sp)
/* 1294 */ sw     $t7, 0x10($sp)
/* 1298 */ addiu  $a0, $zero, 0x1
/* 129C */ addiu  $a1, $zero, 0x53
/* 12A0 */ jalr   $t9
/* 12A4 */ addiu  $a2, $zero, 0xB2
/* 12A8 */ lw     $gp, 0x40($sp)
/* 12AC */ addiu  $t8, $zero, 0xFF
/* 12B0 */ addiu  $t0, $zero, 0xFF
/* 12B4 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 12B8 */ sw     $t0, 0x14($sp)
/* 12BC */ sw     $t8, 0x10($sp)
/* 12C0 */ addiu  $a0, $zero, 0x1
/* 12C4 */ or     $a1, $zero, $zero
/* 12C8 */ or     $a2, $zero, $zero
/* 12CC */ jalr   $t9
/* 12D0 */ or     $a3, $zero, $zero
/* 12D4 */ lw     $t1, 0x0($s1)
/* 12D8 */ lb     $t3, 0x9($s0)
/* 12DC */ lw     $gp, 0x40($sp)
/* 12E0 */ lw     $t2, 0x8($t1)
/* 12E4 */ sll    $t4, $t3, 2
/* 12E8 */ addiu  $t5, $zero, 0x2
/* 12EC */ addu   $t9, $t2, $t4
/* 12F0 */ lw     $a3, 0x0($t9)
/* 12F4 */ lw     $t9, GOT_fontAddText($gp)
/* 12F8 */ sw     $zero, 0x14($sp)
/* 12FC */ sw     $t5, 0x10($sp)
/* 1300 */ addiu  $a0, $zero, 0x1
/* 1304 */ addiu  $a1, $zero, 0x4E
/* 1308 */ jalr   $t9
/* 130C */ addiu  $a2, $zero, 0xAD
/* 1310 */ lw     $gp, 0x40($sp)
.L1314:
/* 1314 */ lb     $t6, 0xA($s0)
/* 1318 */ beql   $s3, $t6, .L1414
/* 131C */ lb     $t5, 0x9($s0)
/* 1320 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 1324 */ addiu  $a0, $zero, 0x1
/* 1328 */ or     $a1, $zero, $zero
/* 132C */ jalr   $t9
/* 1330 */ nop
/* 1334 */ lw     $gp, 0x40($sp)
/* 1338 */ addiu  $t7, $zero, 0xFF
/* 133C */ addiu  $t8, $zero, 0xFF
/* 1340 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1344 */ sw     $t8, 0x14($sp)
/* 1348 */ sw     $t7, 0x10($sp)
/* 134C */ addiu  $a0, $zero, 0x1
/* 1350 */ addiu  $a1, $zero, 0xB7
/* 1354 */ addiu  $a2, $zero, 0x8B
/* 1358 */ jalr   $t9
/* 135C */ addiu  $a3, $zero, 0x61
/* 1360 */ lw     $t0, 0x0($s1)
/* 1364 */ lb     $t3, 0xA($s0)
/* 1368 */ lw     $gp, 0x40($sp)
/* 136C */ lw     $t1, 0x8($t0)
/* 1370 */ sll    $t2, $t3, 2
/* 1374 */ addiu  $t9, $zero, 0x1
/* 1378 */ addu   $t4, $t1, $t2
/* 137C */ lw     $a3, 0x0($t4)
/* 1380 */ sw     $t9, 0x10($sp)
/* 1384 */ lw     $t9, GOT_fontAddText($gp)
/* 1388 */ addiu  $t5, $zero, 0x4
/* 138C */ sw     $t5, 0x14($sp)
/* 1390 */ addiu  $a0, $zero, 0x1
/* 1394 */ addiu  $a1, $zero, 0x140
/* 1398 */ jalr   $t9
/* 139C */ addiu  $a2, $zero, 0x195
/* 13A0 */ lw     $gp, 0x40($sp)
/* 13A4 */ addiu  $t6, $zero, 0xFF
/* 13A8 */ addiu  $t7, $zero, 0xFF
/* 13AC */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 13B0 */ sw     $t7, 0x14($sp)
/* 13B4 */ sw     $t6, 0x10($sp)
/* 13B8 */ addiu  $a0, $zero, 0x1
/* 13BC */ or     $a1, $zero, $zero
/* 13C0 */ or     $a2, $zero, $zero
/* 13C4 */ jalr   $t9
/* 13C8 */ or     $a3, $zero, $zero
/* 13CC */ lw     $t8, 0x0($s1)
/* 13D0 */ lb     $t3, 0xA($s0)
/* 13D4 */ lw     $gp, 0x40($sp)
/* 13D8 */ lw     $t0, 0x8($t8)
/* 13DC */ sll    $t1, $t3, 2
/* 13E0 */ addiu  $t9, $zero, 0x4
/* 13E4 */ addu   $t2, $t0, $t1
/* 13E8 */ lw     $a3, 0x0($t2)
/* 13EC */ sw     $t9, 0x14($sp)
/* 13F0 */ lw     $t9, GOT_fontAddText($gp)
/* 13F4 */ addiu  $t4, $zero, 0x2
/* 13F8 */ sw     $t4, 0x10($sp)
/* 13FC */ addiu  $a0, $zero, 0x1
/* 1400 */ addiu  $a1, $zero, 0x13E
/* 1404 */ jalr   $t9
/* 1408 */ addiu  $a2, $zero, 0x193
/* 140C */ lw     $gp, 0x40($sp)
/* 1410 */ lb     $t5, 0x9($s0)
.L1414:
/* 1414 */ lw     $a0, 0x88($sp)
/* 1418 */ addiu  $a1, $zero, 0x38
/* 141C */ beq    $s3, $t5, .L15C4
/* 1420 */ addiu  $a2, $zero, 0xDC
/* 1424 */ lw     $t9, GOT_text($gp)
/* 1428 */ addiu  $t6, $zero, 0x1E0
/* 142C */ sw     $t6, 0x10($sp)
/* 1430 */ addiu  $t9, $t9, %lo(menuOptionsDrawPanel)
/* 1434 */ jalr   $t9
/* 1438 */ or     $a3, $zero, $zero
/* 143C */ b      .L15C4
/* 1440 */ lw     $gp, 0x40($sp)
.L1444:
/* 1444 */ lw     $t9, GOT_menuGetBounds($gp)
/* 1448 */ addiu  $a1, $sp, 0x70
/* 144C */ addiu  $a2, $sp, 0x7C
/* 1450 */ jalr   $t9
/* 1454 */ addiu  $a3, $sp, 0x78
/* 1458 */ lw     $gp, 0x40($sp)
/* 145C */ lw     $t7, 0x7C($sp)
/* 1460 */ lw     $t8, 0x78($sp)
/* 1464 */ lw     $t9, GOT_texDrawRectRows($gp)
/* 1468 */ lw     $a1, GOT_bss($gp)
/* 146C */ addiu  $t3, $zero, 0xFF
/* 1470 */ addiu  $t0, $zero, 0x2
/* 1474 */ sw     $t0, 0x1C($sp)
/* 1478 */ sw     $t3, 0x18($sp)
/* 147C */ lw     $a0, 0x88($sp)
/* 1480 */ or     $a2, $zero, $zero
/* 1484 */ or     $a3, $zero, $zero
/* 1488 */ sw     $t7, 0x10($sp)
/* 148C */ sw     $t8, 0x14($sp)
/* 1490 */ jalr   $t9
/* 1494 */ lw     $a1, %lo(bss_118)($a1)
/* 1498 */ lb     $t1, 0x9($s0)
/* 149C */ addiu  $s3, $zero, -0x1
/* 14A0 */ lw     $gp, 0x40($sp)
/* 14A4 */ beq    $s3, $t1, .L14D0
/* 14A8 */ lw     $a0, 0x88($sp)
/* 14AC */ lw     $t9, GOT_text($gp)
/* 14B0 */ lw     $t2, 0x78($sp)
/* 14B4 */ addiu  $a1, $zero, 0x38
/* 14B8 */ addiu  $t9, $t9, %lo(menuOptionsDrawPanel)
/* 14BC */ addiu  $a2, $zero, 0xDC
/* 14C0 */ lw     $a3, 0x7C($sp)
/* 14C4 */ jalr   $t9
/* 14C8 */ sw     $t2, 0x10($sp)
/* 14CC */ lw     $gp, 0x40($sp)
.L14D0:
/* 14D0 */ lb     $t4, 0x0($s2)
/* 14D4 */ lw     $t9, 0x7C($sp)
/* 14D8 */ bnez   $t4, .L15C4
/* 14DC */ slti   $at, $t9, 0x64
/* 14E0 */ beqz   $at, .L15C4
/* 14E4 */ nop
/* 14E8 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 14EC */ addiu  $a0, $zero, 0x1
/* 14F0 */ addiu  $a1, $zero, 0x4
/* 14F4 */ jalr   $t9
/* 14F8 */ nop
/* 14FC */ lw     $gp, 0x40($sp)
/* 1500 */ addiu  $t5, $zero, 0xFF
/* 1504 */ sw     $t5, 0x14($sp)
/* 1508 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 150C */ addiu  $a0, $zero, 0x1
/* 1510 */ addiu  $a1, $zero, 0xFF
/* 1514 */ addiu  $a2, $zero, 0xFF
/* 1518 */ addiu  $a3, $zero, 0xFF
/* 151C */ jalr   $t9
/* 1520 */ sw     $zero, 0x10($sp)
/* 1524 */ lw     $gp, 0x40($sp)
/* 1528 */ addiu  $t8, $zero, 0x1
/* 152C */ addiu  $t3, $zero, 0x1
/* 1530 */ lw     $s1, GOT_data($gp)
/* 1534 */ lw     $t9, GOT_fontAddText($gp)
/* 1538 */ addiu  $a0, $zero, 0x1
/* 153C */ addiu  $s1, $s1, %lo(data_794)
/* 1540 */ lw     $t6, 0x0($s1)
/* 1544 */ addiu  $a1, $zero, 0x238
/* 1548 */ addiu  $a2, $zero, 0x3F
/* 154C */ lw     $t7, 0x8($t6)
/* 1550 */ lw     $a3, 0x4($t7)
/* 1554 */ sw     $t3, 0x14($sp)
/* 1558 */ jalr   $t9
/* 155C */ sw     $t8, 0x10($sp)
/* 1560 */ lw     $gp, 0x40($sp)
/* 1564 */ addiu  $t0, $zero, 0xFF
/* 1568 */ addiu  $t1, $zero, 0xFF
/* 156C */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 1570 */ sw     $t1, 0x14($sp)
/* 1574 */ sw     $t0, 0x10($sp)
/* 1578 */ addiu  $a0, $zero, 0x1
/* 157C */ or     $a1, $zero, $zero
/* 1580 */ or     $a2, $zero, $zero
/* 1584 */ jalr   $t9
/* 1588 */ or     $a3, $zero, $zero
/* 158C */ lw     $t2, 0x0($s1)
/* 1590 */ lw     $gp, 0x40($sp)
/* 1594 */ addiu  $t9, $zero, 0x2
/* 1598 */ lw     $t4, 0x8($t2)
/* 159C */ addiu  $t5, $zero, 0x1
/* 15A0 */ addiu  $a0, $zero, 0x1
/* 15A4 */ lw     $a3, 0x4($t4)
/* 15A8 */ sw     $t9, 0x10($sp)
/* 15AC */ lw     $t9, GOT_fontAddText($gp)
/* 15B0 */ sw     $t5, 0x14($sp)
/* 15B4 */ addiu  $a1, $zero, 0x233
/* 15B8 */ jalr   $t9
/* 15BC */ addiu  $a2, $zero, 0x3A
/* 15C0 */ lw     $gp, 0x40($sp)
.L15C4:
/* 15C4 */ lw     $v0, GOT_bss($gp)
/* 15C8 */ or     $s3, $zero, $zero
/* 15CC */ lb     $v0, %lo(bss_12C)($v0)
/* 15D0 */ blez   $v0, .L1624
/* 15D4 */ nop
/* 15D8 */ lw     $s0, GOT_bss($gp)
/* 15DC */ lw     $s1, GOT_gDLL_cmdmenu($gp)
/* 15E0 */ addiu  $s0, $s0, %lo(bss_130)
.L15E4:
/* 15E4 */ lw     $a0, 0x0($s0)
/* 15E8 */ beql   $a0, $zero, .L1618
/* 15EC */ addiu  $s3, $s3, 0x1
/* 15F0 */ lw     $t6, 0x0($s1)
/* 15F4 */ lw     $a1, 0x88($sp)
/* 15F8 */ lw     $t7, 0x0($t6)
/* 15FC */ lw     $t9, 0x18($t7)  # gDLL_cmdmenu[5]
/* 1600 */ jalr   $t9
/* 1604 */ nop
/* 1608 */ lw     $gp, 0x40($sp)
/* 160C */ lw     $v0, GOT_bss($gp)
/* 1610 */ lb     $v0, %lo(bss_12C)($v0)
/* 1614 */ addiu  $s3, $s3, 0x1
.L1618:
/* 1618 */ slt    $at, $s3, $v0
/* 161C */ bnez   $at, .L15E4
/* 1620 */ addiu  $s0, $s0, 0x4
.L1624:
/* 1624 */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 1628 */ lw     $a0, 0x88($sp)
/* 162C */ lw     $t8, 0x0($t8)
/* 1630 */ lw     $t3, 0x0($t8)
/* 1634 */ lw     $t9, 0x10($t3)  # gDLL_picmenu[3]
/* 1638 */ jalr   $t9
/* 163C */ nop
/* 1640 */ lw     $gp, 0x40($sp)
/* 1644 */ lw     $a0, 0x88($sp)
/* 1648 */ or     $a1, $zero, $zero
/* 164C */ lw     $t9, GOT_fontDrawWindow($gp)
/* 1650 */ or     $a2, $zero, $zero
/* 1654 */ addiu  $a3, $zero, 0x1
/* 1658 */ jalr   $t9
/* 165C */ nop
/* 1660 */ lb     $t0, 0x0($s4)
/* 1664 */ lw     $gp, 0x40($sp)
/* 1668 */ addiu  $t1, $t0, -0x1
/* 166C */ sb     $t1, 0x0($s4)
/* 1670 */ lb     $t2, 0x0($s4)
/* 1674 */ bgezl  $t2, .L1684
/* 1678 */ lw     $ra, 0x44($sp)
/* 167C */ sb     $zero, 0x0($s4)
/* 1680 */ lw     $ra, 0x44($sp)
.L1684:
/* 1684 */ lw     $s0, 0x28($sp)
/* 1688 */ lw     $s1, 0x2C($sp)
/* 168C */ lw     $s2, 0x30($sp)
/* 1690 */ lw     $s3, 0x34($sp)
/* 1694 */ lw     $s4, 0x38($sp)
/* 1698 */ lw     $s5, 0x3C($sp)
/* 169C */ jr     $ra
/* 16A0 */ addiu  $sp, $sp, 0x88

# Texts of a page.
glabel menuOptionsSetTexts
/* 16A4 */ lui    $gp, 0x0
/* 16A8 */ ori    $gp, $gp, 0x0
/* 16AC */ nop
/* 16B0 */ lbu    $t6, 0x8($a0)
/* 16B4 */ or     $v0, $zero, $zero
/* 16B8 */ blez   $t6, .L1710
/* 16BC */ nop
/* 16C0 */ lw     $a1, GOT_data($gp)
/* 16C4 */ or     $v1, $zero, $zero
/* 16C8 */ addiu  $a1, $a1, %lo(data_794)
/* 16CC */ lw     $t9, 0x4($a0)
.L16D0:
/* 16D0 */ lw     $t7, 0x0($a1)
/* 16D4 */ lw     $t5, 0x0($a0)
/* 16D8 */ addu   $t0, $t9, $v0
/* 16DC */ lb     $t1, 0x0($t0)
/* 16E0 */ lw     $t8, 0x8($t7)
/* 16E4 */ addu   $t6, $t5, $v1
/* 16E8 */ sll    $t2, $t1, 2
/* 16EC */ addu   $t3, $t8, $t2
/* 16F0 */ lw     $t4, 0x0($t3)
/* 16F4 */ addiu  $v0, $v0, 0x1
/* 16F8 */ addiu  $v1, $v1, 0x3C
/* 16FC */ sw     $t4, 0x0($t6)
/* 1700 */ lbu    $t7, 0x8($a0)
/* 1704 */ slt    $at, $v0, $t7
/* 1708 */ bnel   $at, $zero, .L16D0
/* 170C */ lw     $t9, 0x4($a0)
.L1710:
/* 1710 */ jr     $ra
/* 1714 */ nop

# Page 0: list of pages.
glabel menuOptionsOpenMain
/* 1718 */ lui    $gp, 0x0
/* 171C */ ori    $gp, $gp, 0x0
/* 1720 */ nop
/* 1724 */ addiu  $sp, $sp, -0x48
/* 1728 */ sw     $s1, 0x38($sp)
/* 172C */ lw     $s1, GOT_data($gp)
/* 1730 */ sw     $ra, 0x44($sp)
/* 1734 */ sw     $gp, 0x40($sp)
/* 1738 */ sw     $s2, 0x3C($sp)
/* 173C */ sw     $s0, 0x34($sp)
/* 1740 */ addiu  $s1, $s1, %lo(data_79C)
/* 1744 */ lb     $t6, 0x0($s1)
/* 1748 */ addiu  $at, $zero, -0x1
/* 174C */ beql   $t6, $at, .L1774
/* 1750 */ sb     $zero, 0x0($s1)
/* 1754 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 1758 */ lw     $t7, 0x0($t7)
/* 175C */ lw     $t8, 0x0($t7)
/* 1760 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1764 */ jalr   $t9
/* 1768 */ nop
/* 176C */ lw     $gp, 0x40($sp)
/* 1770 */ sb     $zero, 0x0($s1)
.L1774:
/* 1774 */ lb     $t0, 0x0($s1)
/* 1778 */ lw     $t2, GOT_data($gp)
/* 177C */ lw     $t9, GOT_text($gp)
/* 1780 */ sll    $t1, $t0, 4
/* 1784 */ addiu  $t2, $t2, %lo(data_704)
/* 1788 */ addu   $s0, $t1, $t2
/* 178C */ addiu  $t9, $t9, %lo(menuOptionsSetTexts)
/* 1790 */ jalr   $t9
/* 1794 */ or     $a0, $s0, $zero
/* 1798 */ lbu    $t3, 0xC($s0)
/* 179C */ lw     $a0, 0x0($s0)
/* 17A0 */ lbu    $a1, 0x8($s0)
/* 17A4 */ lw     $gp, 0x40($sp)
/* 17A8 */ sw     $t3, 0x10($sp)
/* 17AC */ lbu    $t4, 0xD($s0)
/* 17B0 */ lw     $t1, GOT_gDLL_picmenu($gp)
/* 17B4 */ addiu  $t5, $zero, 0xB7
/* 17B8 */ addiu  $t6, $zero, 0x8B
/* 17BC */ lw     $t1, 0x0($t1)
/* 17C0 */ addiu  $t7, $zero, 0x61
/* 17C4 */ addiu  $t8, $zero, 0xFF
/* 17C8 */ addiu  $t9, $zero, 0xD7
/* 17CC */ addiu  $t0, $zero, 0x3D
/* 17D0 */ sw     $t0, 0x2C($sp)
/* 17D4 */ sw     $t9, 0x28($sp)
/* 17D8 */ sw     $t8, 0x24($sp)
/* 17DC */ sw     $t7, 0x20($sp)
/* 17E0 */ sw     $t6, 0x1C($sp)
/* 17E4 */ sw     $t5, 0x18($sp)
/* 17E8 */ sw     $t4, 0x14($sp)
/* 17EC */ lw     $t2, 0x0($t1)
/* 17F0 */ lw     $a2, GOT_bss($gp)
/* 17F4 */ or     $a3, $zero, $zero
/* 17F8 */ lw     $t9, 0x4($t2)  # gDLL_picmenu[0]
/* 17FC */ lb     $a2, %lo(bss_12D)($a2)
/* 1800 */ jalr   $t9
/* 1804 */ nop
/* 1808 */ lw     $gp, 0x40($sp)
/* 180C */ or     $s1, $zero, $zero
/* 1810 */ lw     $v0, GOT_bss($gp)
/* 1814 */ lb     $v0, %lo(bss_12C)($v0)
/* 1818 */ blez   $v0, .L186C
/* 181C */ nop
/* 1820 */ lw     $s0, GOT_bss($gp)
/* 1824 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 1828 */ addiu  $s0, $s0, %lo(bss_130)
.L182C:
/* 182C */ lw     $a0, 0x0($s0)
/* 1830 */ beql   $a0, $zero, .L185C
/* 1834 */ addiu  $s1, $s1, 0x1
/* 1838 */ lw     $t3, 0x0($s2)
/* 183C */ lw     $t4, 0x0($t3)
/* 1840 */ lw     $t9, 0x10($t4)  # gDLL_cmdmenu[3]
/* 1844 */ jalr   $t9
/* 1848 */ nop
/* 184C */ lw     $gp, 0x40($sp)
/* 1850 */ lw     $v0, GOT_bss($gp)
/* 1854 */ lb     $v0, %lo(bss_12C)($v0)
/* 1858 */ addiu  $s1, $s1, 0x1
.L185C:
/* 185C */ slt    $at, $s1, $v0
/* 1860 */ addiu  $s0, $s0, 0x4
/* 1864 */ bnez   $at, .L182C
/* 1868 */ sw     $zero, -0x4($s0)
.L186C:
/* 186C */ lw     $at, GOT_bss($gp)
/* 1870 */ addiu  $t5, $zero, 0x2
/* 1874 */ lw     $s0, 0x34($sp)
/* 1878 */ sb     $zero, %lo(bss_12C)($at)
/* 187C */ lw     $at, GOT_bss($gp)
/* 1880 */ lw     $ra, 0x44($sp)
/* 1884 */ sb     $t5, %lo(bss_0)($at)
/* 1888 */ lw     $s1, 0x38($sp)
/* 188C */ lw     $s2, 0x3C($sp)
/* 1890 */ jr     $ra
/* 1894 */ addiu  $sp, $sp, 0x48

# Page 3, DISPLAY: subtitles and instruments.
glabel menuOptionsOpenDisplay
/* 1898 */ lui    $gp, 0x0
/* 189C */ ori    $gp, $gp, 0x0
/* 18A0 */ nop
/* 18A4 */ lw     $v0, GOT_data($gp)
/* 18A8 */ addiu  $sp, $sp, -0x40
/* 18AC */ sw     $ra, 0x3C($sp)
/* 18B0 */ sw     $gp, 0x38($sp)
/* 18B4 */ sw     $s0, 0x34($sp)
/* 18B8 */ addiu  $v0, $v0, %lo(data_79C)
/* 18BC */ lb     $t6, 0x0($v0)
/* 18C0 */ addiu  $at, $zero, -0x1
/* 18C4 */ beql   $t6, $at, .L18F4
/* 18C8 */ addiu  $t1, $zero, 0x3
/* 18CC */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 18D0 */ lw     $t7, 0x0($t7)
/* 18D4 */ lw     $t8, 0x0($t7)
/* 18D8 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 18DC */ jalr   $t9
/* 18E0 */ nop
/* 18E4 */ lw     $gp, 0x38($sp)
/* 18E8 */ lw     $v0, GOT_data($gp)
/* 18EC */ addiu  $v0, $v0, %lo(data_79C)
/* 18F0 */ addiu  $t1, $zero, 0x3
.L18F4:
/* 18F4 */ sb     $t1, 0x0($v0)
/* 18F8 */ lb     $t2, 0x0($v0)
/* 18FC */ lw     $t4, GOT_data($gp)
/* 1900 */ lw     $t9, GOT_text($gp)
/* 1904 */ sll    $t3, $t2, 4
/* 1908 */ addiu  $t4, $t4, %lo(data_704)
/* 190C */ addu   $s0, $t3, $t4
/* 1910 */ addiu  $t9, $t9, %lo(menuOptionsSetTexts)
/* 1914 */ jalr   $t9
/* 1918 */ or     $a0, $s0, $zero
/* 191C */ lbu    $t5, 0xC($s0)
/* 1920 */ lw     $a0, 0x0($s0)
/* 1924 */ lbu    $a1, 0x8($s0)
/* 1928 */ lw     $gp, 0x38($sp)
/* 192C */ sw     $t5, 0x10($sp)
/* 1930 */ lbu    $t6, 0xD($s0)
/* 1934 */ lw     $t4, GOT_gDLL_picmenu($gp)
/* 1938 */ addiu  $t7, $zero, 0xB7
/* 193C */ addiu  $t8, $zero, 0x8B
/* 1940 */ lw     $t4, 0x0($t4)
/* 1944 */ addiu  $t9, $zero, 0x61
/* 1948 */ addiu  $t1, $zero, 0xFF
/* 194C */ addiu  $t2, $zero, 0xD7
/* 1950 */ addiu  $t3, $zero, 0x3D
/* 1954 */ sw     $t3, 0x2C($sp)
/* 1958 */ sw     $t2, 0x28($sp)
/* 195C */ sw     $t1, 0x24($sp)
/* 1960 */ sw     $t9, 0x20($sp)
/* 1964 */ sw     $t8, 0x1C($sp)
/* 1968 */ sw     $t7, 0x18($sp)
/* 196C */ sw     $t6, 0x14($sp)
/* 1970 */ lw     $t5, 0x0($t4)
/* 1974 */ or     $a2, $zero, $zero
/* 1978 */ or     $a3, $zero, $zero
/* 197C */ lw     $t9, 0x4($t5)  # gDLL_picmenu[0]
/* 1980 */ jalr   $t9
/* 1984 */ nop
/* 1988 */ lw     $gp, 0x38($sp)
/* 198C */ addiu  $t4, $zero, 0x32
/* 1990 */ addiu  $a0, $zero, 0x1DC
/* 1994 */ lw     $v0, GOT_data($gp)
/* 1998 */ lw     $v1, GOT_data($gp)
/* 199C */ lw     $t2, GOT_bss($gp)
/* 19A0 */ lw     $v0, %lo(data_794)($v0)
/* 19A4 */ addiu  $v1, $v1, %lo(data_1FC)
/* 19A8 */ lw     $at, GOT_bss($gp)
/* 19AC */ lw     $t6, 0x8($v0)
/* 19B0 */ lw     $t5, GOT_gDLL_cmdmenu($gp)
/* 19B4 */ addiu  $a1, $zero, 0xFE
/* 19B8 */ lw     $t7, 0x28($t6)
/* 19BC */ or     $a2, $zero, $zero
/* 19C0 */ addiu  $a3, $zero, 0x1
/* 19C4 */ sw     $t7, 0x0($v1)
/* 19C8 */ lw     $t8, 0x8($v0)
/* 19CC */ lw     $t1, 0x24($t8)
/* 19D0 */ sw     $t1, 0x4($v1)
/* 19D4 */ lw     $t2, %lo(bss_148)($t2)
/* 19D8 */ sb     $zero, %lo(bss_12C)($at)
/* 19DC */ lw     $t5, 0x0($t5)
/* 19E0 */ lbu    $t3, 0x1($t2)
/* 19E4 */ sw     $t4, 0x18($sp)
/* 19E8 */ sw     $v1, 0x14($sp)
/* 19EC */ sw     $t3, 0x10($sp)
/* 19F0 */ lw     $t9, 0x0($t5)
/* 19F4 */ lw     $t9, 0xC($t9)  # gDLL_cmdmenu[2]
/* 19F8 */ jalr   $t9
/* 19FC */ nop
/* 1A00 */ lw     $gp, 0x38($sp)
/* 1A04 */ addiu  $t4, $zero, 0x32
/* 1A08 */ addiu  $a0, $zero, 0x1DC
/* 1A0C */ lw     $t0, GOT_bss($gp)
/* 1A10 */ lw     $t7, GOT_bss($gp)
/* 1A14 */ lw     $t2, GOT_bss($gp)
/* 1A18 */ addiu  $t0, $t0, %lo(bss_12C)
/* 1A1C */ lb     $s0, 0x0($t0)
/* 1A20 */ addiu  $t7, $t7, %lo(bss_130)
/* 1A24 */ lw     $t5, GOT_gDLL_cmdmenu($gp)
/* 1A28 */ sll    $t6, $s0, 2
/* 1A2C */ addu   $t8, $t6, $t7
/* 1A30 */ sw     $v0, 0x0($t8)
/* 1A34 */ addiu  $t1, $s0, 0x1
/* 1A38 */ sb     $t1, 0x0($t0)
/* 1A3C */ lw     $t2, %lo(bss_148)($t2)
/* 1A40 */ lw     $v1, GOT_data($gp)
/* 1A44 */ lw     $t5, 0x0($t5)
/* 1A48 */ lbu    $t3, 0x2($t2)
/* 1A4C */ addiu  $v1, $v1, %lo(data_1FC)
/* 1A50 */ sw     $v1, 0x14($sp)
/* 1A54 */ sw     $t4, 0x18($sp)
/* 1A58 */ sw     $t3, 0x10($sp)
/* 1A5C */ lw     $t9, 0x0($t5)
/* 1A60 */ addiu  $a1, $zero, 0x116
/* 1A64 */ or     $a2, $zero, $zero
/* 1A68 */ lw     $t9, 0xC($t9)  # gDLL_cmdmenu[2]
/* 1A6C */ addiu  $a3, $zero, 0x1
/* 1A70 */ jalr   $t9
/* 1A74 */ nop
/* 1A78 */ lw     $gp, 0x38($sp)
/* 1A7C */ addiu  $a1, $zero, 0x1
/* 1A80 */ lw     $t0, GOT_bss($gp)
/* 1A84 */ lw     $v1, GOT_bss($gp)
/* 1A88 */ lw     $t1, GOT_gDLL_cmdmenu($gp)
/* 1A8C */ addiu  $t0, $t0, %lo(bss_12C)
/* 1A90 */ lb     $s0, 0x0($t0)
/* 1A94 */ addiu  $v1, $v1, %lo(bss_130)
/* 1A98 */ sll    $t6, $s0, 2
/* 1A9C */ addu   $t7, $v1, $t6
/* 1AA0 */ sw     $v0, 0x0($t7)
/* 1AA4 */ addiu  $t8, $s0, 0x1
/* 1AA8 */ sb     $t8, 0x0($t0)
/* 1AAC */ lw     $t1, 0x0($t1)
/* 1AB0 */ lw     $a0, 0x0($v1)
/* 1AB4 */ lw     $t2, 0x0($t1)
/* 1AB8 */ lw     $t9, 0x20($t2)  # gDLL_cmdmenu[7]
/* 1ABC */ jalr   $t9
/* 1AC0 */ nop
/* 1AC4 */ lw     $gp, 0x38($sp)
/* 1AC8 */ addiu  $t3, $zero, 0x2
/* 1ACC */ lw     $ra, 0x3C($sp)
/* 1AD0 */ lw     $at, GOT_bss($gp)
/* 1AD4 */ sb     $t3, %lo(bss_0)($at)
/* 1AD8 */ lw     $s0, 0x34($sp)
/* 1ADC */ jr     $ra
/* 1AE0 */ addiu  $sp, $sp, 0x40

# Page 4, CONTROL: Z button by tap or hold, and VIEW LAYOUT.
glabel menuOptionsOpenControl
/* 1AE4 */ lui    $gp, 0x0
/* 1AE8 */ ori    $gp, $gp, 0x0
/* 1AEC */ nop
/* 1AF0 */ addiu  $sp, $sp, -0x40
/* 1AF4 */ lw     $v0, GOT_data($gp)
/* 1AF8 */ sw     $ra, 0x3C($sp)
/* 1AFC */ sw     $gp, 0x38($sp)
/* 1B00 */ sw     $s0, 0x34($sp)
/* 1B04 */ sw     $a0, 0x40($sp)
/* 1B08 */ addiu  $v0, $v0, %lo(data_79C)
/* 1B0C */ lb     $t6, 0x0($v0)
/* 1B10 */ addiu  $at, $zero, -0x1
/* 1B14 */ beql   $t6, $at, .L1B44
/* 1B18 */ addiu  $t0, $zero, 0x4
/* 1B1C */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 1B20 */ lw     $t7, 0x0($t7)
/* 1B24 */ lw     $t8, 0x0($t7)
/* 1B28 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1B2C */ jalr   $t9
/* 1B30 */ nop
/* 1B34 */ lw     $gp, 0x38($sp)
/* 1B38 */ lw     $v0, GOT_data($gp)
/* 1B3C */ addiu  $v0, $v0, %lo(data_79C)
/* 1B40 */ addiu  $t0, $zero, 0x4
.L1B44:
/* 1B44 */ sb     $t0, 0x0($v0)
/* 1B48 */ lb     $t1, 0x0($v0)
/* 1B4C */ lw     $t3, GOT_data($gp)
/* 1B50 */ lw     $t9, GOT_text($gp)
/* 1B54 */ sll    $t2, $t1, 4
/* 1B58 */ addiu  $t3, $t3, %lo(data_704)
/* 1B5C */ addu   $s0, $t2, $t3
/* 1B60 */ addiu  $t9, $t9, %lo(menuOptionsSetTexts)
/* 1B64 */ jalr   $t9
/* 1B68 */ or     $a0, $s0, $zero
/* 1B6C */ lbu    $t4, 0xC($s0)
/* 1B70 */ lw     $a0, 0x0($s0)
/* 1B74 */ lbu    $a1, 0x8($s0)
/* 1B78 */ lw     $gp, 0x38($sp)
/* 1B7C */ sw     $t4, 0x10($sp)
/* 1B80 */ lbu    $t5, 0xD($s0)
/* 1B84 */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 1B88 */ addiu  $t6, $zero, 0xB7
/* 1B8C */ addiu  $t7, $zero, 0x8B
/* 1B90 */ lw     $t2, 0x0($t2)
/* 1B94 */ addiu  $t8, $zero, 0x61
/* 1B98 */ addiu  $t9, $zero, 0xFF
/* 1B9C */ addiu  $t0, $zero, 0xD7
/* 1BA0 */ addiu  $t1, $zero, 0x3D
/* 1BA4 */ sw     $t1, 0x2C($sp)
/* 1BA8 */ sw     $t0, 0x28($sp)
/* 1BAC */ sw     $t9, 0x24($sp)
/* 1BB0 */ sw     $t8, 0x20($sp)
/* 1BB4 */ sw     $t7, 0x1C($sp)
/* 1BB8 */ sw     $t6, 0x18($sp)
/* 1BBC */ sw     $t5, 0x14($sp)
/* 1BC0 */ lw     $t3, 0x0($t2)
/* 1BC4 */ lw     $a2, 0x40($sp)
/* 1BC8 */ or     $a3, $zero, $zero
/* 1BCC */ lw     $t9, 0x4($t3)  # gDLL_picmenu[0]
/* 1BD0 */ jalr   $t9
/* 1BD4 */ nop
/* 1BD8 */ lw     $gp, 0x38($sp)
/* 1BDC */ addiu  $t3, $zero, 0x64
/* 1BE0 */ addiu  $a0, $zero, 0x1AA
/* 1BE4 */ lw     $v0, GOT_data($gp)
/* 1BE8 */ lw     $v1, GOT_data($gp)
/* 1BEC */ lw     $s0, GOT_bss($gp)
/* 1BF0 */ lw     $v0, %lo(data_794)($v0)
/* 1BF4 */ addiu  $v1, $v1, %lo(data_280)
/* 1BF8 */ lw     $t1, GOT_bss($gp)
/* 1BFC */ lw     $t4, 0x8($v0)
/* 1C00 */ addiu  $s0, $s0, %lo(bss_12C)
/* 1C04 */ lw     $t9, GOT_gDLL_cmdmenu($gp)
/* 1C08 */ lw     $t5, 0x38($t4)
/* 1C0C */ addiu  $a1, $zero, 0xFE
/* 1C10 */ or     $a2, $zero, $zero
/* 1C14 */ sw     $t5, 0x0($v1)
/* 1C18 */ lw     $t6, 0x8($v0)
/* 1C1C */ addiu  $a3, $zero, 0x2
/* 1C20 */ lw     $t7, 0x3C($t6)
/* 1C24 */ sw     $t7, 0x4($v1)
/* 1C28 */ lw     $t8, 0x8($v0)
/* 1C2C */ lw     $t0, 0x40($t8)
/* 1C30 */ sb     $zero, 0x0($s0)
/* 1C34 */ sw     $t0, 0x8($v1)
/* 1C38 */ lw     $t1, %lo(bss_148)($t1)
/* 1C3C */ lw     $t9, 0x0($t9)
/* 1C40 */ lbu    $t2, 0x3($t1)
/* 1C44 */ sw     $t3, 0x18($sp)
/* 1C48 */ sw     $v1, 0x14($sp)
/* 1C4C */ sw     $t2, 0x10($sp)
/* 1C50 */ lw     $t4, 0x0($t9)
/* 1C54 */ lw     $t9, 0xC($t4)  # gDLL_cmdmenu[2]
/* 1C58 */ jalr   $t9
/* 1C5C */ nop
/* 1C60 */ lw     $gp, 0x38($sp)
/* 1C64 */ lb     $v1, 0x0($s0)
/* 1C68 */ lw     $a0, GOT_bss($gp)
/* 1C6C */ sll    $t5, $v1, 2
/* 1C70 */ addiu  $t7, $v1, 0x1
/* 1C74 */ addiu  $a0, $a0, %lo(bss_130)
/* 1C78 */ addu   $t6, $a0, $t5
/* 1C7C */ sw     $v0, 0x0($t6)
/* 1C80 */ sb     $t7, 0x0($s0)
/* 1C84 */ lb     $v1, 0x0($s0)
/* 1C88 */ sll    $t8, $v1, 2
/* 1C8C */ addu   $t0, $a0, $t8
/* 1C90 */ sw     $zero, 0x0($t0)
/* 1C94 */ lw     $t2, 0x40($sp)
/* 1C98 */ addiu  $t1, $v1, 0x1
/* 1C9C */ sb     $t1, 0x0($s0)
/* 1CA0 */ sll    $t3, $t2, 2
/* 1CA4 */ addu   $t4, $a0, $t3
/* 1CA8 */ lw     $a2, 0x0($t4)
/* 1CAC */ beqz   $a2, .L1CD8
/* 1CB0 */ nop
/* 1CB4 */ lw     $t9, GOT_gDLL_cmdmenu($gp)
/* 1CB8 */ or     $a0, $a2, $zero
/* 1CBC */ addiu  $a1, $zero, 0x1
/* 1CC0 */ lw     $t9, 0x0($t9)
/* 1CC4 */ lw     $t5, 0x0($t9)
/* 1CC8 */ lw     $t9, 0x20($t5)  # gDLL_cmdmenu[7]
/* 1CCC */ jalr   $t9
/* 1CD0 */ nop
/* 1CD4 */ lw     $gp, 0x38($sp)
.L1CD8:
/* 1CD8 */ lw     $at, GOT_bss($gp)
/* 1CDC */ addiu  $t6, $zero, 0x2
/* 1CE0 */ lw     $ra, 0x3C($sp)
/* 1CE4 */ sb     $t6, %lo(bss_0)($at)
/* 1CE8 */ lw     $s0, 0x34($sp)
/* 1CEC */ jr     $ra
/* 1CF0 */ addiu  $sp, $sp, 0x40

# Page 5, CHEATS: four cheats at a time (text 502).
glabel menuOptionsOpenCheats
/* 1CF4 */ lui    $gp, 0x0
/* 1CF8 */ ori    $gp, $gp, 0x0
/* 1CFC */ nop
/* 1D00 */ addiu  $sp, $sp, -0x60
/* 1D04 */ sw     $fp, 0x58($sp)
/* 1D08 */ lw     $fp, GOT_data($gp)
/* 1D0C */ sw     $ra, 0x5C($sp)
/* 1D10 */ sw     $gp, 0x54($sp)
/* 1D14 */ sw     $s7, 0x50($sp)
/* 1D18 */ sw     $s6, 0x4C($sp)
/* 1D1C */ sw     $s5, 0x48($sp)
/* 1D20 */ sw     $s4, 0x44($sp)
/* 1D24 */ sw     $s3, 0x40($sp)
/* 1D28 */ sw     $s2, 0x3C($sp)
/* 1D2C */ sw     $s1, 0x38($sp)
/* 1D30 */ sw     $s0, 0x34($sp)
/* 1D34 */ addiu  $fp, $fp, %lo(data_79C)
/* 1D38 */ lb     $t6, 0x0($fp)
/* 1D3C */ addiu  $at, $zero, -0x1
/* 1D40 */ beq    $t6, $at, .L1D64
/* 1D44 */ nop
/* 1D48 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 1D4C */ lw     $t7, 0x0($t7)
/* 1D50 */ lw     $t8, 0x0($t7)
/* 1D54 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 1D58 */ jalr   $t9
/* 1D5C */ nop
/* 1D60 */ lw     $gp, 0x54($sp)
.L1D64:
/* 1D64 */ lw     $s6, GOT_bss($gp)
/* 1D68 */ lw     $s5, GOT_bss($gp)
/* 1D6C */ lw     $t5, GOT_bss($gp)
/* 1D70 */ addiu  $s6, $s6, %lo(bss_12C)
/* 1D74 */ sb     $zero, 0x0($s6)
/* 1D78 */ lb     $v1, 0x0($s6)
/* 1D7C */ addiu  $t0, $zero, 0x5
/* 1D80 */ sb     $t0, 0x0($fp)
/* 1D84 */ lb     $t1, 0x0($fp)
/* 1D88 */ lw     $t3, GOT_data($gp)
/* 1D8C */ lw     $t8, GOT_bss($gp)
/* 1D90 */ addiu  $s5, $s5, %lo(bss_1)
/* 1D94 */ addiu  $t5, $t5, %lo(bss_130)
/* 1D98 */ sll    $t4, $v1, 2
/* 1D9C */ sb     $zero, 0x0($s5)
/* 1DA0 */ addu   $t6, $t4, $t5
/* 1DA4 */ sw     $zero, 0x0($t6)
/* 1DA8 */ addiu  $t7, $v1, 0x1
/* 1DAC */ sll    $t2, $t1, 4
/* 1DB0 */ addiu  $t3, $t3, %lo(data_704)
/* 1DB4 */ addiu  $s4, $t8, %lo(bss_8)
/* 1DB8 */ addu   $s2, $t2, $t3
/* 1DBC */ addiu  $s7, $zero, 0xFC
/* 1DC0 */ sb     $t7, 0x0($s6)
/* 1DC4 */ or     $s3, $s4, $zero
/* 1DC8 */ or     $s0, $zero, $zero
/* 1DCC */ or     $s1, $zero, $zero
.L1DD0:
/* 1DD0 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 1DD4 */ lb     $t9, 0x0($s5)
/* 1DD8 */ lw     $t1, 0x0($t1)
/* 1DDC */ addu   $a0, $t9, $s0
/* 1DE0 */ andi   $t0, $a0, 0xFF
/* 1DE4 */ lw     $t2, 0x0($t1)
/* 1DE8 */ or     $a0, $t0, $zero
/* 1DEC */ lw     $t9, 0xB0($t2)  # gDLL_gameplay[43]
/* 1DF0 */ jalr   $t9
/* 1DF4 */ nop
/* 1DF8 */ lw     $gp, 0x54($sp)
/* 1DFC */ beqz   $v0, .L1E64
/* 1E00 */ or     $fp, $v0, $zero
/* 1E04 */ lw     $t4, GOT_bss($gp)
/* 1E08 */ lb     $t3, 0x0($s5)
/* 1E0C */ lw     $t9, GOT_sprintf($gp)
/* 1E10 */ lw     $t4, %lo(bss_128)($t4)
/* 1E14 */ addu   $v0, $t3, $s0
/* 1E18 */ lw     $a1, GOT_ro($gp)
/* 1E1C */ lw     $t5, 0x8($t4)
/* 1E20 */ sll    $t6, $v0, 2
/* 1E24 */ addiu  $a2, $v0, 0x1
/* 1E28 */ addu   $t7, $t5, $t6
/* 1E2C */ lw     $a3, 0x0($t7)
/* 1E30 */ or     $a0, $s3, $zero
/* 1E34 */ jalr   $t9
/* 1E38 */ addiu  $a1, $a1, %lo(ro_0)
/* 1E3C */ lw     $t8, 0x0($s2)
/* 1E40 */ lw     $gp, 0x54($sp)
/* 1E44 */ addu   $t0, $t8, $s1
/* 1E48 */ sw     $s4, 0x3C($t0)
/* 1E4C */ lw     $t1, 0x0($s2)
/* 1E50 */ addu   $v1, $t1, $s1
/* 1E54 */ lhu    $t2, 0x52($v1)
/* 1E58 */ andi   $t9, $t2, 0xF7DF
/* 1E5C */ b      .L1EA8
/* 1E60 */ sh     $t9, 0x52($v1)
.L1E64:
/* 1E64 */ lb     $t3, 0x0($s5)
/* 1E68 */ lw     $t9, GOT_sprintf($gp)
/* 1E6C */ lw     $a1, GOT_ro($gp)
/* 1E70 */ addu   $a2, $t3, $s0
/* 1E74 */ addiu  $a2, $a2, 0x1
/* 1E78 */ or     $a0, $s3, $zero
/* 1E7C */ jalr   $t9
/* 1E80 */ addiu  $a1, $a1, %lo(ro_8)
/* 1E84 */ lw     $t4, 0x0($s2)
/* 1E88 */ lw     $gp, 0x54($sp)
/* 1E8C */ addu   $t5, $t4, $s1
/* 1E90 */ sw     $s4, 0x3C($t5)
/* 1E94 */ lw     $t6, 0x0($s2)
/* 1E98 */ addu   $v1, $t6, $s1
/* 1E9C */ lhu    $t7, 0x52($v1)
/* 1EA0 */ ori    $t8, $t7, 0x820
/* 1EA4 */ sh     $t8, 0x52($v1)
.L1EA8:
/* 1EA8 */ lw     $t2, GOT_gDLL_gameplay($gp)
/* 1EAC */ lb     $t0, 0x0($s5)
/* 1EB0 */ lw     $t2, 0x0($t2)
/* 1EB4 */ addu   $a0, $t0, $s0
/* 1EB8 */ andi   $t1, $a0, 0xFF
/* 1EBC */ lw     $t9, 0x0($t2)
/* 1EC0 */ or     $a0, $t1, $zero
/* 1EC4 */ lw     $t9, 0xB8($t9)  # gDLL_gameplay[45]
/* 1EC8 */ jalr   $t9
/* 1ECC */ nop
/* 1ED0 */ beqz   $v0, .L1EE0
/* 1ED4 */ lw     $gp, 0x54($sp)
/* 1ED8 */ b      .L1EE4
/* 1EDC */ addiu  $v0, $zero, 0x1
.L1EE0:
/* 1EE0 */ or     $v0, $zero, $zero
.L1EE4:
/* 1EE4 */ lw     $t4, GOT_gDLL_cmdmenu($gp)
/* 1EE8 */ sw     $v0, 0x10($sp)
/* 1EEC */ sll    $a1, $s7, 16
/* 1EF0 */ lw     $t4, 0x0($t4)
/* 1EF4 */ sra    $t3, $a1, 16
/* 1EF8 */ or     $a1, $t3, $zero
/* 1EFC */ lw     $t5, 0x0($t4)
/* 1F00 */ addiu  $a0, $zero, 0x201
/* 1F04 */ or     $a2, $zero, $zero
/* 1F08 */ lw     $t9, 0x8($t5)  # gDLL_cmdmenu[1]
/* 1F0C */ addiu  $a3, $zero, 0x1
/* 1F10 */ jalr   $t9
/* 1F14 */ nop
/* 1F18 */ lw     $gp, 0x54($sp)
/* 1F1C */ lb     $v1, 0x0($s6)
/* 1F20 */ or     $a1, $fp, $zero
/* 1F24 */ lw     $a2, GOT_bss($gp)
/* 1F28 */ sll    $t6, $v1, 2
/* 1F2C */ lw     $t3, GOT_gDLL_cmdmenu($gp)
/* 1F30 */ addiu  $a2, $a2, %lo(bss_130)
/* 1F34 */ addu   $t7, $a2, $t6
/* 1F38 */ sw     $v0, 0x0($t7)
/* 1F3C */ addiu  $t8, $v1, 0x1
/* 1F40 */ sb     $t8, 0x0($s6)
/* 1F44 */ lw     $t3, 0x0($t3)
/* 1F48 */ lb     $t0, 0x0($s6)
/* 1F4C */ lw     $t4, 0x0($t3)
/* 1F50 */ sll    $t1, $t0, 2
/* 1F54 */ addu   $t2, $a2, $t1
/* 1F58 */ lw     $t9, 0x30($t4)  # gDLL_cmdmenu[11]
/* 1F5C */ lw     $a0, -0x4($t2)
/* 1F60 */ jalr   $t9
/* 1F64 */ nop
/* 1F68 */ addiu  $s0, $s0, 0x1
/* 1F6C */ addiu  $at, $zero, 0x4
/* 1F70 */ addiu  $s3, $s3, 0x32
/* 1F74 */ addiu  $s1, $s1, 0x3C
/* 1F78 */ addiu  $s4, $s4, 0x32
/* 1F7C */ lw     $gp, 0x54($sp)
/* 1F80 */ bne    $s0, $at, .L1DD0
/* 1F84 */ addiu  $s7, $s7, 0x1A
/* 1F88 */ lb     $v1, 0x0($s6)
/* 1F8C */ lw     $t6, GOT_bss($gp)
/* 1F90 */ addiu  $t4, $zero, 0xB7
/* 1F94 */ sll    $t5, $v1, 2
/* 1F98 */ addiu  $t6, $t6, %lo(bss_130)
/* 1F9C */ addu   $t7, $t5, $t6
/* 1FA0 */ sw     $zero, 0x0($t7)
/* 1FA4 */ addiu  $t8, $v1, 0x1
/* 1FA8 */ sb     $t8, 0x0($s6)
/* 1FAC */ lw     $v0, 0x0($s2)
/* 1FB0 */ addiu  $t8, $zero, 0x3D
/* 1FB4 */ addiu  $t7, $zero, 0xD7
/* 1FB8 */ lhu    $t0, 0x16($v0)
/* 1FBC */ addiu  $t6, $zero, 0xFF
/* 1FC0 */ addiu  $t5, $zero, 0x61
/* 1FC4 */ ori    $t1, $t0, 0x1000
/* 1FC8 */ sh     $t1, 0x16($v0)
/* 1FCC */ lbu    $t2, 0xC($s2)
/* 1FD0 */ lbu    $a1, 0x8($s2)
/* 1FD4 */ lw     $a0, 0x0($s2)
/* 1FD8 */ sw     $t2, 0x10($sp)
/* 1FDC */ lbu    $t3, 0xD($s2)
/* 1FE0 */ lw     $t0, GOT_gDLL_picmenu($gp)
/* 1FE4 */ addiu  $t9, $zero, 0x8B
/* 1FE8 */ sw     $t9, 0x1C($sp)
/* 1FEC */ lw     $t0, 0x0($t0)
/* 1FF0 */ sw     $t8, 0x2C($sp)
/* 1FF4 */ sw     $t7, 0x28($sp)
/* 1FF8 */ sw     $t6, 0x24($sp)
/* 1FFC */ sw     $t5, 0x20($sp)
/* 2000 */ sw     $t4, 0x18($sp)
/* 2004 */ sw     $t3, 0x14($sp)
/* 2008 */ lw     $t1, 0x0($t0)
/* 200C */ addiu  $a2, $zero, 0x1
/* 2010 */ or     $a3, $zero, $zero
/* 2014 */ lw     $t9, 0x4($t1)  # gDLL_picmenu[0]
/* 2018 */ jalr   $t9
/* 201C */ nop
/* 2020 */ lw     $gp, 0x54($sp)
/* 2024 */ addiu  $a1, $zero, 0x1
/* 2028 */ lw     $t2, GOT_gDLL_cmdmenu($gp)
/* 202C */ lw     $a0, GOT_bss($gp)
/* 2030 */ lw     $t2, 0x0($t2)
/* 2034 */ lw     $a0, %lo(bss_134)($a0)
/* 2038 */ lw     $t3, 0x0($t2)
/* 203C */ lw     $t9, 0x20($t3)  # gDLL_cmdmenu[7]
/* 2040 */ jalr   $t9
/* 2044 */ nop
/* 2048 */ lw     $gp, 0x54($sp)
/* 204C */ addiu  $t4, $zero, 0x2
/* 2050 */ lw     $s0, 0x34($sp)
/* 2054 */ lw     $at, GOT_bss($gp)
/* 2058 */ lw     $s1, 0x38($sp)
/* 205C */ lw     $s2, 0x3C($sp)
/* 2060 */ sb     $t4, %lo(bss_0)($at)
/* 2064 */ lw     $ra, 0x5C($sp)
/* 2068 */ lw     $s3, 0x40($sp)
/* 206C */ lw     $s4, 0x44($sp)
/* 2070 */ lw     $s5, 0x48($sp)
/* 2074 */ lw     $s6, 0x4C($sp)
/* 2078 */ lw     $s7, 0x50($sp)
/* 207C */ lw     $fp, 0x58($sp)
/* 2080 */ jr     $ra
/* 2084 */ addiu  $sp, $sp, 0x60

# Page 1, VIDEO: screen size, ratio and screen position.
glabel menuOptionsOpenVideo
/* 2088 */ lui    $gp, 0x0
/* 208C */ ori    $gp, $gp, 0x0
/* 2090 */ nop
/* 2094 */ addiu  $sp, $sp, -0x48
/* 2098 */ sw     $ra, 0x3C($sp)
/* 209C */ sw     $gp, 0x38($sp)
/* 20A0 */ sw     $s0, 0x34($sp)
/* 20A4 */ sw     $a0, 0x48($sp)
/* 20A8 */ lw     $t6, GOT_gDLL_gametext($gp)
/* 20AC */ lw     $t6, 0x0($t6)
/* 20B0 */ lw     $t7, 0x0($t6)
/* 20B4 */ lw     $t9, 0x10($t7)  # gDLL_gametext[3]
/* 20B8 */ jalr   $t9
/* 20BC */ nop
/* 20C0 */ lw     $gp, 0x38($sp)
/* 20C4 */ addiu  $at, $zero, -0x1
/* 20C8 */ sb     $v0, 0x43($sp)
/* 20CC */ lw     $v1, GOT_data($gp)
/* 20D0 */ addiu  $v1, $v1, %lo(data_79C)
/* 20D4 */ lb     $t8, 0x0($v1)
/* 20D8 */ beql   $t8, $at, .L2108
/* 20DC */ addiu  $t4, $zero, 0x1
/* 20E0 */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 20E4 */ lw     $t2, 0x0($t2)
/* 20E8 */ lw     $t3, 0x0($t2)
/* 20EC */ lw     $t9, 0x8($t3)  # gDLL_picmenu[1]
/* 20F0 */ jalr   $t9
/* 20F4 */ nop
/* 20F8 */ lw     $gp, 0x38($sp)
/* 20FC */ lw     $v1, GOT_data($gp)
/* 2100 */ addiu  $v1, $v1, %lo(data_79C)
/* 2104 */ addiu  $t4, $zero, 0x1
.L2108:
/* 2108 */ sb     $t4, 0x0($v1)
/* 210C */ lb     $t5, 0x0($v1)
/* 2110 */ lw     $t7, GOT_data($gp)
/* 2114 */ lw     $t9, GOT_text($gp)
/* 2118 */ sll    $t6, $t5, 4
/* 211C */ addiu  $t7, $t7, %lo(data_704)
/* 2120 */ addu   $s0, $t6, $t7
/* 2124 */ addiu  $t9, $t9, %lo(menuOptionsSetTexts)
/* 2128 */ jalr   $t9
/* 212C */ or     $a0, $s0, $zero
/* 2130 */ lbu    $t8, 0xC($s0)
/* 2134 */ lw     $a0, 0x0($s0)
/* 2138 */ lbu    $a1, 0x8($s0)
/* 213C */ lw     $gp, 0x38($sp)
/* 2140 */ sw     $t8, 0x10($sp)
/* 2144 */ lbu    $t2, 0xD($s0)
/* 2148 */ lw     $t8, GOT_gDLL_picmenu($gp)
/* 214C */ addiu  $t3, $zero, 0xB7
/* 2150 */ addiu  $t9, $zero, 0x8B
/* 2154 */ lw     $t8, 0x0($t8)
/* 2158 */ addiu  $t4, $zero, 0x61
/* 215C */ addiu  $t5, $zero, 0xFF
/* 2160 */ addiu  $t6, $zero, 0xD7
/* 2164 */ addiu  $t7, $zero, 0x3D
/* 2168 */ sw     $t7, 0x2C($sp)
/* 216C */ sw     $t6, 0x28($sp)
/* 2170 */ sw     $t5, 0x24($sp)
/* 2174 */ sw     $t4, 0x20($sp)
/* 2178 */ sw     $t9, 0x1C($sp)
/* 217C */ sw     $t3, 0x18($sp)
/* 2180 */ sw     $t2, 0x14($sp)
/* 2184 */ lw     $t2, 0x0($t8)
/* 2188 */ lw     $a2, 0x48($sp)
/* 218C */ or     $a3, $zero, $zero
/* 2190 */ lw     $t9, 0x4($t2)  # gDLL_picmenu[0]
/* 2194 */ jalr   $t9
/* 2198 */ nop
/* 219C */ lw     $gp, 0x38($sp)
/* 21A0 */ lbu    $a0, 0x43($sp)
/* 21A4 */ addiu  $at, $zero, 0x3
/* 21A8 */ lw     $v0, GOT_data($gp)
/* 21AC */ lw     $v1, GOT_data($gp)
/* 21B0 */ lw     $t1, GOT_data($gp)
/* 21B4 */ lw     $v0, %lo(data_794)($v0)
/* 21B8 */ addiu  $v1, $v1, %lo(data_4E8)
/* 21BC */ addiu  $t1, $t1, %lo(data_4F4)
/* 21C0 */ lw     $t3, 0x8($v0)
/* 21C4 */ lw     $s0, GOT_bss($gp)
/* 21C8 */ lw     $t4, 0x58($t3)
/* 21CC */ addiu  $s0, $s0, %lo(bss_12C)
/* 21D0 */ sw     $t4, 0x0($v1)
/* 21D4 */ lw     $t5, 0x8($v0)
/* 21D8 */ lw     $t6, 0x5C($t5)
/* 21DC */ sw     $t6, 0x4($v1)
/* 21E0 */ lw     $t7, 0x8($v0)
/* 21E4 */ lw     $t8, 0x60($t7)
/* 21E8 */ sw     $t8, 0x8($v1)
/* 21EC */ lw     $t2, 0x8($v0)
/* 21F0 */ lw     $t9, 0x68($t2)
/* 21F4 */ sw     $t9, 0x0($t1)
/* 21F8 */ lw     $t3, 0x8($v0)
/* 21FC */ lw     $t4, 0x6C($t3)
/* 2200 */ sb     $zero, 0x0($s0)
/* 2204 */ beq    $a0, $at, .L2218
/* 2208 */ sw     $t4, 0x4($t1)
/* 220C */ addiu  $at, $zero, 0x4
/* 2210 */ bne    $a0, $at, .L22F4
/* 2214 */ nop
.L2218:
/* 2218 */ lw     $t5, GOT_bss($gp)
/* 221C */ lw     $t8, GOT_gDLL_cmdmenu($gp)
/* 2220 */ addiu  $t7, $zero, 0x4B
/* 2224 */ lw     $t5, %lo(bss_148)($t5)
/* 2228 */ lw     $t8, 0x0($t8)
/* 222C */ addiu  $a0, $zero, 0x1C3
/* 2230 */ lbu    $t6, 0x4($t5)
/* 2234 */ sw     $t7, 0x18($sp)
/* 2238 */ sw     $v1, 0x14($sp)
/* 223C */ sw     $t6, 0x10($sp)
/* 2240 */ lw     $t2, 0x0($t8)
/* 2244 */ addiu  $a1, $zero, 0xFE
/* 2248 */ or     $a2, $zero, $zero
/* 224C */ lw     $t9, 0xC($t2)  # gDLL_cmdmenu[2]
/* 2250 */ addiu  $a3, $zero, 0x2
/* 2254 */ jalr   $t9
/* 2258 */ nop
/* 225C */ lw     $gp, 0x38($sp)
/* 2260 */ lb     $v1, 0x0($s0)
/* 2264 */ addiu  $t2, $zero, 0x4B
/* 2268 */ lw     $t4, GOT_bss($gp)
/* 226C */ sll    $t3, $v1, 2
/* 2270 */ lw     $t7, GOT_bss($gp)
/* 2274 */ addiu  $t4, $t4, %lo(bss_130)
/* 2278 */ addu   $t5, $t3, $t4
/* 227C */ sw     $v0, 0x0($t5)
/* 2280 */ addiu  $t6, $v1, 0x1
/* 2284 */ sb     $t6, 0x0($s0)
/* 2288 */ lw     $t7, %lo(bss_148)($t7)
/* 228C */ lw     $t9, GOT_gDLL_cmdmenu($gp)
/* 2290 */ lw     $t1, GOT_data($gp)
/* 2294 */ lbu    $t8, 0x5($t7)
/* 2298 */ lw     $t9, 0x0($t9)
/* 229C */ addiu  $t1, $t1, %lo(data_4F4)
/* 22A0 */ sw     $t1, 0x14($sp)
/* 22A4 */ sw     $t2, 0x18($sp)
/* 22A8 */ sw     $t8, 0x10($sp)
/* 22AC */ lw     $t3, 0x0($t9)
/* 22B0 */ addiu  $a0, $zero, 0x1C3
/* 22B4 */ addiu  $a1, $zero, 0x116
/* 22B8 */ lw     $t9, 0xC($t3)  # gDLL_cmdmenu[2]
/* 22BC */ or     $a2, $zero, $zero
/* 22C0 */ addiu  $a3, $zero, 0x1
/* 22C4 */ jalr   $t9
/* 22C8 */ nop
/* 22CC */ lw     $gp, 0x38($sp)
/* 22D0 */ lb     $v1, 0x0($s0)
/* 22D4 */ lw     $t0, GOT_bss($gp)
/* 22D8 */ sll    $t4, $v1, 2
/* 22DC */ addiu  $t6, $v1, 0x1
/* 22E0 */ addiu  $t0, $t0, %lo(bss_130)
/* 22E4 */ addu   $t5, $t0, $t4
/* 22E8 */ sw     $v0, 0x0($t5)
/* 22EC */ b      .L23CC
/* 22F0 */ sb     $t6, 0x0($s0)
.L22F4:
/* 22F4 */ lw     $t7, GOT_bss($gp)
/* 22F8 */ lw     $t3, GOT_gDLL_cmdmenu($gp)
/* 22FC */ addiu  $t2, $zero, 0x64
/* 2300 */ lw     $t7, %lo(bss_148)($t7)
/* 2304 */ lw     $t3, 0x0($t3)
/* 2308 */ addiu  $a0, $zero, 0x1AA
/* 230C */ lbu    $t8, 0x4($t7)
/* 2310 */ sw     $t2, 0x18($sp)
/* 2314 */ sw     $v1, 0x14($sp)
/* 2318 */ sw     $t8, 0x10($sp)
/* 231C */ lw     $t9, 0x0($t3)
/* 2320 */ addiu  $a1, $zero, 0xFE
/* 2324 */ or     $a2, $zero, $zero
/* 2328 */ lw     $t9, 0xC($t9)  # gDLL_cmdmenu[2]
/* 232C */ addiu  $a3, $zero, 0x2
/* 2330 */ jalr   $t9
/* 2334 */ nop
/* 2338 */ lw     $gp, 0x38($sp)
/* 233C */ lb     $v1, 0x0($s0)
/* 2340 */ addiu  $t2, $zero, 0x64
/* 2344 */ lw     $t0, GOT_bss($gp)
/* 2348 */ sll    $t4, $v1, 2
/* 234C */ lw     $t7, GOT_bss($gp)
/* 2350 */ addiu  $t0, $t0, %lo(bss_130)
/* 2354 */ addu   $t5, $t0, $t4
/* 2358 */ sw     $v0, 0x0($t5)
/* 235C */ addiu  $t6, $v1, 0x1
/* 2360 */ sb     $t6, 0x0($s0)
/* 2364 */ lw     $t7, %lo(bss_148)($t7)
/* 2368 */ lw     $t3, GOT_gDLL_cmdmenu($gp)
/* 236C */ lw     $t1, GOT_data($gp)
/* 2370 */ lbu    $t8, 0x5($t7)
/* 2374 */ lw     $t3, 0x0($t3)
/* 2378 */ addiu  $t1, $t1, %lo(data_4F4)
/* 237C */ sw     $t1, 0x14($sp)
/* 2380 */ sw     $t2, 0x18($sp)
/* 2384 */ sw     $t8, 0x10($sp)
/* 2388 */ lw     $t9, 0x0($t3)
/* 238C */ addiu  $a0, $zero, 0x1AA
/* 2390 */ addiu  $a1, $zero, 0x116
/* 2394 */ lw     $t9, 0xC($t9)  # gDLL_cmdmenu[2]
/* 2398 */ or     $a2, $zero, $zero
/* 239C */ addiu  $a3, $zero, 0x1
/* 23A0 */ jalr   $t9
/* 23A4 */ nop
/* 23A8 */ lw     $gp, 0x38($sp)
/* 23AC */ lb     $v1, 0x0($s0)
/* 23B0 */ lw     $t0, GOT_bss($gp)
/* 23B4 */ sll    $t4, $v1, 2
/* 23B8 */ addiu  $t6, $v1, 0x1
/* 23BC */ addiu  $t0, $t0, %lo(bss_130)
/* 23C0 */ addu   $t5, $t0, $t4
/* 23C4 */ sw     $v0, 0x0($t5)
/* 23C8 */ sb     $t6, 0x0($s0)
.L23CC:
/* 23CC */ lb     $v1, 0x0($s0)
/* 23D0 */ sll    $t7, $v1, 2
/* 23D4 */ addu   $t8, $t0, $t7
/* 23D8 */ sw     $zero, 0x0($t8)
/* 23DC */ lw     $t3, 0x48($sp)
/* 23E0 */ addiu  $t2, $v1, 0x1
/* 23E4 */ sb     $t2, 0x0($s0)
/* 23E8 */ sll    $t9, $t3, 2
/* 23EC */ addu   $t4, $t0, $t9
/* 23F0 */ lw     $a0, 0x0($t4)
/* 23F4 */ beqz   $a0, .L241C
/* 23F8 */ nop
/* 23FC */ lw     $t5, GOT_gDLL_cmdmenu($gp)
/* 2400 */ addiu  $a1, $zero, 0x1
/* 2404 */ lw     $t5, 0x0($t5)
/* 2408 */ lw     $t6, 0x0($t5)
/* 240C */ lw     $t9, 0x20($t6)  # gDLL_cmdmenu[7]
/* 2410 */ jalr   $t9
/* 2414 */ nop
/* 2418 */ lw     $gp, 0x38($sp)
.L241C:
/* 241C */ lw     $at, GOT_bss($gp)
/* 2420 */ addiu  $t7, $zero, 0x2
/* 2424 */ lw     $ra, 0x3C($sp)
/* 2428 */ sb     $t7, %lo(bss_0)($at)
/* 242C */ lw     $s0, 0x34($sp)
/* 2430 */ jr     $ra
/* 2434 */ addiu  $sp, $sp, 0x48

# Page 2, AUDIO: kind of speakers, music and effects volume.
glabel menuOptionsOpenAudio
/* 2438 */ lui    $gp, 0x0
/* 243C */ ori    $gp, $gp, 0x0
/* 2440 */ nop
/* 2444 */ lw     $v0, GOT_data($gp)
/* 2448 */ addiu  $sp, $sp, -0x40
/* 244C */ sw     $ra, 0x3C($sp)
/* 2450 */ sw     $gp, 0x38($sp)
/* 2454 */ sw     $s0, 0x34($sp)
/* 2458 */ addiu  $v0, $v0, %lo(data_79C)
/* 245C */ lb     $t6, 0x0($v0)
/* 2460 */ addiu  $at, $zero, -0x1
/* 2464 */ beql   $t6, $at, .L2494
/* 2468 */ addiu  $t0, $zero, 0x2
/* 246C */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 2470 */ lw     $t7, 0x0($t7)
/* 2474 */ lw     $t8, 0x0($t7)
/* 2478 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 247C */ jalr   $t9
/* 2480 */ nop
/* 2484 */ lw     $gp, 0x38($sp)
/* 2488 */ lw     $v0, GOT_data($gp)
/* 248C */ addiu  $v0, $v0, %lo(data_79C)
/* 2490 */ addiu  $t0, $zero, 0x2
.L2494:
/* 2494 */ sb     $t0, 0x0($v0)
/* 2498 */ lb     $t1, 0x0($v0)
/* 249C */ lw     $t3, GOT_data($gp)
/* 24A0 */ lw     $t9, GOT_text($gp)
/* 24A4 */ sll    $t2, $t1, 4
/* 24A8 */ addiu  $t3, $t3, %lo(data_704)
/* 24AC */ addu   $s0, $t2, $t3
/* 24B0 */ addiu  $t9, $t9, %lo(menuOptionsSetTexts)
/* 24B4 */ jalr   $t9
/* 24B8 */ or     $a0, $s0, $zero
/* 24BC */ lbu    $t4, 0xC($s0)
/* 24C0 */ lw     $a0, 0x0($s0)
/* 24C4 */ lbu    $a1, 0x8($s0)
/* 24C8 */ lw     $gp, 0x38($sp)
/* 24CC */ sw     $t4, 0x10($sp)
/* 24D0 */ lbu    $t5, 0xD($s0)
/* 24D4 */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 24D8 */ addiu  $t6, $zero, 0xB7
/* 24DC */ addiu  $t7, $zero, 0x8B
/* 24E0 */ lw     $t2, 0x0($t2)
/* 24E4 */ addiu  $t8, $zero, 0x61
/* 24E8 */ addiu  $t9, $zero, 0xFF
/* 24EC */ addiu  $t0, $zero, 0xD7
/* 24F0 */ addiu  $t1, $zero, 0x3D
/* 24F4 */ sw     $t1, 0x2C($sp)
/* 24F8 */ sw     $t0, 0x28($sp)
/* 24FC */ sw     $t9, 0x24($sp)
/* 2500 */ sw     $t8, 0x20($sp)
/* 2504 */ sw     $t7, 0x1C($sp)
/* 2508 */ sw     $t6, 0x18($sp)
/* 250C */ sw     $t5, 0x14($sp)
/* 2510 */ lw     $t3, 0x0($t2)
/* 2514 */ or     $a2, $zero, $zero
/* 2518 */ or     $a3, $zero, $zero
/* 251C */ lw     $t9, 0x4($t3)  # gDLL_picmenu[0]
/* 2520 */ jalr   $t9
/* 2524 */ nop
/* 2528 */ lw     $gp, 0x38($sp)
/* 252C */ addiu  $a0, $zero, 0x1AA
/* 2530 */ addiu  $a1, $zero, 0xFE
/* 2534 */ lw     $v0, GOT_data($gp)
/* 2538 */ lw     $v1, GOT_data($gp)
/* 253C */ lw     $s0, GOT_bss($gp)
/* 2540 */ lw     $v0, %lo(data_794)($v0)
/* 2544 */ addiu  $v1, $v1, %lo(data_5F0)
/* 2548 */ lw     $t3, GOT_bss($gp)
/* 254C */ lw     $t4, 0x8($v0)
/* 2550 */ addiu  $s0, $s0, %lo(bss_12C)
/* 2554 */ or     $a2, $zero, $zero
/* 2558 */ lw     $t5, 0x7C($t4)
/* 255C */ addiu  $t4, $zero, 0x64
/* 2560 */ addiu  $a3, $zero, 0x3
/* 2564 */ sw     $t5, 0x0($v1)
/* 2568 */ lw     $t6, 0x8($v0)
/* 256C */ lw     $t5, GOT_gDLL_cmdmenu($gp)
/* 2570 */ lw     $t7, 0x80($t6)
/* 2574 */ sw     $t7, 0x4($v1)
/* 2578 */ lw     $t8, 0x8($v0)
/* 257C */ lw     $t0, 0x84($t8)
/* 2580 */ sw     $t0, 0x8($v1)
/* 2584 */ lw     $t1, 0x8($v0)
/* 2588 */ lw     $t2, 0x88($t1)
/* 258C */ sb     $zero, 0x0($s0)
/* 2590 */ sw     $t2, 0xC($v1)
/* 2594 */ lw     $t3, %lo(bss_148)($t3)
/* 2598 */ lw     $t5, 0x0($t5)
/* 259C */ lbu    $t9, 0x7($t3)
/* 25A0 */ sw     $t4, 0x18($sp)
/* 25A4 */ sw     $v1, 0x14($sp)
/* 25A8 */ sw     $t9, 0x10($sp)
/* 25AC */ lw     $t6, 0x0($t5)
/* 25B0 */ lw     $t9, 0xC($t6)  # gDLL_cmdmenu[2]
/* 25B4 */ jalr   $t9
/* 25B8 */ nop
/* 25BC */ lw     $gp, 0x38($sp)
/* 25C0 */ lb     $v1, 0x0($s0)
/* 25C4 */ addiu  $a0, $zero, 0x13E
/* 25C8 */ lw     $t8, GOT_bss($gp)
/* 25CC */ sll    $t7, $v1, 2
/* 25D0 */ lw     $t2, GOT_bss($gp)
/* 25D4 */ addiu  $t8, $t8, %lo(bss_130)
/* 25D8 */ addu   $t0, $t7, $t8
/* 25DC */ sw     $v0, 0x0($t0)
/* 25E0 */ addiu  $t1, $v1, 0x1
/* 25E4 */ sb     $t1, 0x0($s0)
/* 25E8 */ lw     $t2, %lo(bss_148)($t2)
/* 25EC */ lw     $t4, GOT_gDLL_cmdmenu($gp)
/* 25F0 */ addiu  $a1, $zero, 0x11D
/* 25F4 */ lbu    $t3, 0x8($t2)
/* 25F8 */ lw     $t4, 0x0($t4)
/* 25FC */ or     $a2, $zero, $zero
/* 2600 */ sw     $t3, 0x10($sp)
/* 2604 */ lw     $t5, 0x0($t4)
/* 2608 */ addiu  $a3, $zero, 0xFF
/* 260C */ lw     $t9, 0x4($t5)  # gDLL_cmdmenu[0]
/* 2610 */ jalr   $t9
/* 2614 */ nop
/* 2618 */ lw     $gp, 0x38($sp)
/* 261C */ lb     $v1, 0x0($s0)
/* 2620 */ addiu  $a0, $zero, 0x13E
/* 2624 */ lw     $t7, GOT_bss($gp)
/* 2628 */ sll    $t6, $v1, 2
/* 262C */ lw     $t1, GOT_bss($gp)
/* 2630 */ addiu  $t7, $t7, %lo(bss_130)
/* 2634 */ addu   $t8, $t6, $t7
/* 2638 */ sw     $v0, 0x0($t8)
/* 263C */ addiu  $t0, $v1, 0x1
/* 2640 */ sb     $t0, 0x0($s0)
/* 2644 */ lw     $t1, %lo(bss_148)($t1)
/* 2648 */ lw     $t3, GOT_gDLL_cmdmenu($gp)
/* 264C */ addiu  $a1, $zero, 0x135
/* 2650 */ lbu    $t2, 0x9($t1)
/* 2654 */ lw     $t3, 0x0($t3)
/* 2658 */ or     $a2, $zero, $zero
/* 265C */ sw     $t2, 0x10($sp)
/* 2660 */ lw     $t4, 0x0($t3)
/* 2664 */ addiu  $a3, $zero, 0x7F
/* 2668 */ lw     $t9, 0x4($t4)  # gDLL_cmdmenu[0]
/* 266C */ jalr   $t9
/* 2670 */ nop
/* 2674 */ lw     $gp, 0x38($sp)
/* 2678 */ lb     $v1, 0x0($s0)
/* 267C */ addiu  $a1, $zero, 0x1
/* 2680 */ lw     $a2, GOT_bss($gp)
/* 2684 */ sll    $t5, $v1, 2
/* 2688 */ lw     $t8, GOT_gDLL_cmdmenu($gp)
/* 268C */ addiu  $a2, $a2, %lo(bss_130)
/* 2690 */ addu   $t6, $a2, $t5
/* 2694 */ sw     $v0, 0x0($t6)
/* 2698 */ addiu  $t7, $v1, 0x1
/* 269C */ sb     $t7, 0x0($s0)
/* 26A0 */ lw     $t8, 0x0($t8)
/* 26A4 */ lw     $a0, 0x0($a2)
/* 26A8 */ lw     $t0, 0x0($t8)
/* 26AC */ lw     $t9, 0x20($t0)  # gDLL_cmdmenu[7]
/* 26B0 */ jalr   $t9
/* 26B4 */ nop
/* 26B8 */ lw     $gp, 0x38($sp)
/* 26BC */ addiu  $t1, $zero, 0x2
/* 26C0 */ lw     $ra, 0x3C($sp)
/* 26C4 */ lw     $at, GOT_bss($gp)
/* 26C8 */ sb     $t1, %lo(bss_0)($at)
/* 26CC */ lw     $s0, 0x34($sp)
/* 26D0 */ jr     $ra
/* 26D4 */ addiu  $sp, $sp, 0x40

# Page 7: picture of the controller with labels (text 501).
glabel menuOptionsOpenLayout
/* 26D8 */ lui    $gp, 0x0
/* 26DC */ ori    $gp, $gp, 0x0
/* 26E0 */ nop
/* 26E4 */ addiu  $sp, $sp, -0x48
/* 26E8 */ sw     $s1, 0x38($sp)
/* 26EC */ lw     $s1, GOT_data($gp)
/* 26F0 */ sw     $ra, 0x44($sp)
/* 26F4 */ sw     $gp, 0x40($sp)
/* 26F8 */ sw     $s2, 0x3C($sp)
/* 26FC */ sw     $s0, 0x34($sp)
/* 2700 */ addiu  $s1, $s1, %lo(data_79C)
/* 2704 */ lb     $t6, 0x0($s1)
/* 2708 */ addiu  $at, $zero, -0x1
/* 270C */ beql   $t6, $at, .L2734
/* 2710 */ addiu  $t0, $zero, 0x7
/* 2714 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 2718 */ lw     $t7, 0x0($t7)
/* 271C */ lw     $t8, 0x0($t7)
/* 2720 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 2724 */ jalr   $t9
/* 2728 */ nop
/* 272C */ lw     $gp, 0x40($sp)
/* 2730 */ addiu  $t0, $zero, 0x7
.L2734:
/* 2734 */ sb     $t0, 0x0($s1)
/* 2738 */ lb     $t1, 0x0($s1)
/* 273C */ lw     $t3, GOT_data($gp)
/* 2740 */ lw     $t9, GOT_text($gp)
/* 2744 */ sll    $t2, $t1, 4
/* 2748 */ addiu  $t3, $t3, %lo(data_704)
/* 274C */ addu   $s0, $t2, $t3
/* 2750 */ addiu  $t9, $t9, %lo(menuOptionsSetTexts)
/* 2754 */ jalr   $t9
/* 2758 */ or     $a0, $s0, $zero
/* 275C */ lbu    $t4, 0xC($s0)
/* 2760 */ lw     $a0, 0x0($s0)
/* 2764 */ lbu    $a1, 0x8($s0)
/* 2768 */ lw     $gp, 0x40($sp)
/* 276C */ sw     $t4, 0x10($sp)
/* 2770 */ lbu    $t5, 0xD($s0)
/* 2774 */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 2778 */ addiu  $t6, $zero, 0xB7
/* 277C */ addiu  $t7, $zero, 0x8B
/* 2780 */ lw     $t2, 0x0($t2)
/* 2784 */ addiu  $t8, $zero, 0x61
/* 2788 */ addiu  $t9, $zero, 0xFF
/* 278C */ addiu  $t0, $zero, 0xD7
/* 2790 */ addiu  $t1, $zero, 0x3D
/* 2794 */ sw     $t1, 0x2C($sp)
/* 2798 */ sw     $t0, 0x28($sp)
/* 279C */ sw     $t9, 0x24($sp)
/* 27A0 */ sw     $t8, 0x20($sp)
/* 27A4 */ sw     $t7, 0x1C($sp)
/* 27A8 */ sw     $t6, 0x18($sp)
/* 27AC */ sw     $t5, 0x14($sp)
/* 27B0 */ lw     $t3, 0x0($t2)
/* 27B4 */ or     $a2, $zero, $zero
/* 27B8 */ or     $a3, $zero, $zero
/* 27BC */ lw     $t9, 0x4($t3)  # gDLL_picmenu[0]
/* 27C0 */ jalr   $t9
/* 27C4 */ nop
/* 27C8 */ lw     $gp, 0x40($sp)
/* 27CC */ or     $s1, $zero, $zero
/* 27D0 */ lw     $v0, GOT_bss($gp)
/* 27D4 */ lb     $v0, %lo(bss_12C)($v0)
/* 27D8 */ blez   $v0, .L282C
/* 27DC */ nop
/* 27E0 */ lw     $s0, GOT_bss($gp)
/* 27E4 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 27E8 */ addiu  $s0, $s0, %lo(bss_130)
.L27EC:
/* 27EC */ lw     $a0, 0x0($s0)
/* 27F0 */ beql   $a0, $zero, .L281C
/* 27F4 */ addiu  $s1, $s1, 0x1
/* 27F8 */ lw     $t4, 0x0($s2)
/* 27FC */ lw     $t5, 0x0($t4)
/* 2800 */ lw     $t9, 0x10($t5)  # gDLL_cmdmenu[3]
/* 2804 */ jalr   $t9
/* 2808 */ nop
/* 280C */ lw     $gp, 0x40($sp)
/* 2810 */ lw     $v0, GOT_bss($gp)
/* 2814 */ lb     $v0, %lo(bss_12C)($v0)
/* 2818 */ addiu  $s1, $s1, 0x1
.L281C:
/* 281C */ slt    $at, $s1, $v0
/* 2820 */ addiu  $s0, $s0, 0x4
/* 2824 */ bnez   $at, .L27EC
/* 2828 */ sw     $zero, -0x4($s0)
.L282C:
/* 282C */ lw     $s0, GOT_bss($gp)
/* 2830 */ lw     $t9, GOT_texFreeTexture($gp)
/* 2834 */ addiu  $s0, $s0, %lo(bss_118)
/* 2838 */ jalr   $t9
/* 283C */ lw     $a0, 0x0($s0)
/* 2840 */ lw     $gp, 0x40($sp)
/* 2844 */ addiu  $a0, $zero, 0x2E0
/* 2848 */ lw     $t9, GOT_texLoad($gp)
/* 284C */ jalr   $t9
/* 2850 */ nop
/* 2854 */ lw     $gp, 0x40($sp)
/* 2858 */ sw     $v0, 0x0($s0)
/* 285C */ addiu  $t6, $zero, 0x2
/* 2860 */ lw     $at, GOT_bss($gp)
/* 2864 */ lw     $ra, 0x44($sp)
/* 2868 */ lw     $s0, 0x34($sp)
/* 286C */ sb     $zero, %lo(bss_12C)($at)
/* 2870 */ lw     $at, GOT_bss($gp)
/* 2874 */ sb     $t6, %lo(bss_0)($at)
/* 2878 */ lw     $s1, 0x38($sp)
/* 287C */ lw     $s2, 0x3C($sp)
/* 2880 */ jr     $ra
/* 2884 */ addiu  $sp, $sp, 0x48

# Page 8: move the picture on the television.
glabel menuOptionsOpenPosition
/* 2888 */ lui    $gp, 0x0
/* 288C */ ori    $gp, $gp, 0x0
/* 2890 */ nop
/* 2894 */ addiu  $sp, $sp, -0x48
/* 2898 */ sw     $s1, 0x38($sp)
/* 289C */ lw     $s1, GOT_data($gp)
/* 28A0 */ sw     $ra, 0x44($sp)
/* 28A4 */ sw     $gp, 0x40($sp)
/* 28A8 */ sw     $s2, 0x3C($sp)
/* 28AC */ sw     $s0, 0x34($sp)
/* 28B0 */ addiu  $s1, $s1, %lo(data_79C)
/* 28B4 */ lb     $t6, 0x0($s1)
/* 28B8 */ addiu  $at, $zero, -0x1
/* 28BC */ beql   $t6, $at, .L28E4
/* 28C0 */ addiu  $t0, $zero, 0x8
/* 28C4 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 28C8 */ lw     $t7, 0x0($t7)
/* 28CC */ lw     $t8, 0x0($t7)
/* 28D0 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 28D4 */ jalr   $t9
/* 28D8 */ nop
/* 28DC */ lw     $gp, 0x40($sp)
/* 28E0 */ addiu  $t0, $zero, 0x8
.L28E4:
/* 28E4 */ sb     $t0, 0x0($s1)
/* 28E8 */ lb     $t1, 0x0($s1)
/* 28EC */ lw     $t3, GOT_data($gp)
/* 28F0 */ lw     $t9, GOT_text($gp)
/* 28F4 */ sll    $t2, $t1, 4
/* 28F8 */ addiu  $t3, $t3, %lo(data_704)
/* 28FC */ addu   $s0, $t2, $t3
/* 2900 */ addiu  $t9, $t9, %lo(menuOptionsSetTexts)
/* 2904 */ jalr   $t9
/* 2908 */ or     $a0, $s0, $zero
/* 290C */ lbu    $t4, 0xC($s0)
/* 2910 */ lw     $a0, 0x0($s0)
/* 2914 */ lbu    $a1, 0x8($s0)
/* 2918 */ lw     $gp, 0x40($sp)
/* 291C */ sw     $t4, 0x10($sp)
/* 2920 */ lbu    $t5, 0xD($s0)
/* 2924 */ lw     $t2, GOT_gDLL_picmenu($gp)
/* 2928 */ addiu  $t6, $zero, 0xB7
/* 292C */ addiu  $t7, $zero, 0x8B
/* 2930 */ lw     $t2, 0x0($t2)
/* 2934 */ addiu  $t8, $zero, 0x61
/* 2938 */ addiu  $t9, $zero, 0xFF
/* 293C */ addiu  $t0, $zero, 0xD7
/* 2940 */ addiu  $t1, $zero, 0x3D
/* 2944 */ sw     $t1, 0x2C($sp)
/* 2948 */ sw     $t0, 0x28($sp)
/* 294C */ sw     $t9, 0x24($sp)
/* 2950 */ sw     $t8, 0x20($sp)
/* 2954 */ sw     $t7, 0x1C($sp)
/* 2958 */ sw     $t6, 0x18($sp)
/* 295C */ sw     $t5, 0x14($sp)
/* 2960 */ lw     $t3, 0x0($t2)
/* 2964 */ or     $a2, $zero, $zero
/* 2968 */ or     $a3, $zero, $zero
/* 296C */ lw     $t9, 0x4($t3)  # gDLL_picmenu[0]
/* 2970 */ jalr   $t9
/* 2974 */ nop
/* 2978 */ lw     $gp, 0x40($sp)
/* 297C */ or     $s1, $zero, $zero
/* 2980 */ lw     $v0, GOT_bss($gp)
/* 2984 */ lb     $v0, %lo(bss_12C)($v0)
/* 2988 */ blez   $v0, .L29DC
/* 298C */ nop
/* 2990 */ lw     $s0, GOT_bss($gp)
/* 2994 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 2998 */ addiu  $s0, $s0, %lo(bss_130)
.L299C:
/* 299C */ lw     $a0, 0x0($s0)
/* 29A0 */ beql   $a0, $zero, .L29CC
/* 29A4 */ addiu  $s1, $s1, 0x1
/* 29A8 */ lw     $t4, 0x0($s2)
/* 29AC */ lw     $t5, 0x0($t4)
/* 29B0 */ lw     $t9, 0x10($t5)  # gDLL_cmdmenu[3]
/* 29B4 */ jalr   $t9
/* 29B8 */ nop
/* 29BC */ lw     $gp, 0x40($sp)
/* 29C0 */ lw     $v0, GOT_bss($gp)
/* 29C4 */ lb     $v0, %lo(bss_12C)($v0)
/* 29C8 */ addiu  $s1, $s1, 0x1
.L29CC:
/* 29CC */ slt    $at, $s1, $v0
/* 29D0 */ addiu  $s0, $s0, 0x4
/* 29D4 */ bnez   $at, .L299C
/* 29D8 */ sw     $zero, -0x4($s0)
.L29DC:
/* 29DC */ lw     $t9, GOT_joySetStickRepeat($gp)
/* 29E0 */ addiu  $a0, $zero, 0xF
/* 29E4 */ jalr   $t9
/* 29E8 */ nop
/* 29EC */ lw     $gp, 0x40($sp)
/* 29F0 */ addiu  $t6, $zero, 0x2
/* 29F4 */ lw     $s0, 0x34($sp)
/* 29F8 */ lw     $at, GOT_bss($gp)
/* 29FC */ lw     $ra, 0x44($sp)
/* 2A00 */ sb     $zero, %lo(bss_12C)($at)
/* 2A04 */ lw     $at, GOT_bss($gp)
/* 2A08 */ sb     $t6, %lo(bss_0)($at)
/* 2A0C */ lw     $s1, 0x38($sp)
/* 2A10 */ lw     $s2, 0x3C($sp)
/* 2A14 */ jr     $ra
/* 2A18 */ addiu  $sp, $sp, 0x48

# Answer on page 0: opens the page.
glabel menuOptionsMainChosen
/* 2A1C */ lui    $gp, 0x0
/* 2A20 */ ori    $gp, $gp, 0x0
/* 2A24 */ nop
/* 2A28 */ addiu  $sp, $sp, -0x20
/* 2A2C */ sw     $ra, 0x1C($sp)
/* 2A30 */ sw     $gp, 0x18($sp)
/* 2A34 */ addiu  $at, $zero, 0x1
/* 2A38 */ bne    $a0, $at, .L2AF8
/* 2A3C */ sltiu  $at, $a1, 0x5
/* 2A40 */ beql   $at, $zero, .L2B40
/* 2A44 */ or     $v0, $zero, $zero
/* 2A48 */ lw     $at, GOT_ro($gp)
/* 2A4C */ sll    $t6, $a1, 2
/* 2A50 */ addu   $at, $at, $t6
/* 2A54 */ lw     $t6, %lo(jtbl_4C)($at)
/* 2A58 */ addu   $t6, $t6, $gp
/* 2A5C */ jr     $t6
/* 2A60 */ nop
.L2A64:
/* 2A64 */ lw     $t9, GOT_text($gp)
/* 2A68 */ addiu  $t9, $t9, %lo(menuOptionsOpenDisplay)
/* 2A6C */ jalr   $t9
/* 2A70 */ nop
/* 2A74 */ lw     $gp, 0x18($sp)
/* 2A78 */ b      .L2B40
/* 2A7C */ addiu  $v0, $zero, 0x1
.L2A80:
/* 2A80 */ lw     $t9, GOT_text($gp)
/* 2A84 */ or     $a0, $zero, $zero
/* 2A88 */ addiu  $t9, $t9, %lo(menuOptionsOpenControl)
/* 2A8C */ jalr   $t9
/* 2A90 */ nop
/* 2A94 */ lw     $gp, 0x18($sp)
/* 2A98 */ b      .L2B40
/* 2A9C */ addiu  $v0, $zero, 0x1
.L2AA0:
/* 2AA0 */ lw     $t9, GOT_text($gp)
/* 2AA4 */ addiu  $t9, $t9, %lo(menuOptionsOpenCheats)
/* 2AA8 */ jalr   $t9
/* 2AAC */ nop
/* 2AB0 */ lw     $gp, 0x18($sp)
/* 2AB4 */ b      .L2B40
/* 2AB8 */ addiu  $v0, $zero, 0x1
.L2ABC:
/* 2ABC */ lw     $t9, GOT_text($gp)
/* 2AC0 */ or     $a0, $zero, $zero
/* 2AC4 */ addiu  $t9, $t9, %lo(menuOptionsOpenVideo)
/* 2AC8 */ jalr   $t9
/* 2ACC */ nop
/* 2AD0 */ lw     $gp, 0x18($sp)
/* 2AD4 */ b      .L2B40
/* 2AD8 */ addiu  $v0, $zero, 0x1
.L2ADC:
/* 2ADC */ lw     $t9, GOT_text($gp)
/* 2AE0 */ addiu  $t9, $t9, %lo(menuOptionsOpenAudio)
/* 2AE4 */ jalr   $t9
/* 2AE8 */ nop
/* 2AEC */ lw     $gp, 0x18($sp)
/* 2AF0 */ b      .L2B40
/* 2AF4 */ addiu  $v0, $zero, 0x1
.L2AF8:
/* 2AF8 */ bnel   $a0, $zero, .L2B40
/* 2AFC */ or     $v0, $zero, $zero
/* 2B00 */ lw     $t7, GOT_gDLL_screenfade($gp)
/* 2B04 */ addiu  $a0, $zero, 0x14
/* 2B08 */ addiu  $a1, $zero, 0x1
/* 2B0C */ lw     $t7, 0x0($t7)
/* 2B10 */ lw     $t8, 0x0($t7)
/* 2B14 */ lw     $t9, 0x8($t8)  # gDLL_screenfade[1]
/* 2B18 */ jalr   $t9
/* 2B1C */ nop
/* 2B20 */ lw     $gp, 0x18($sp)
/* 2B24 */ addiu  $t0, $zero, 0x23
/* 2B28 */ addiu  $t1, $zero, 0x1
/* 2B2C */ lw     $at, GOT_bss($gp)
/* 2B30 */ sb     $t0, %lo(bss_3)($at)
/* 2B34 */ lw     $at, GOT_bss($gp)
/* 2B38 */ sb     $t1, %lo(bss_2)($at)
/* 2B3C */ or     $v0, $zero, $zero
.L2B40:
/* 2B40 */ lw     $ra, 0x1C($sp)
/* 2B44 */ addiu  $sp, $sp, 0x20
/* 2B48 */ jr     $ra
/* 2B4C */ nop

# Answer on page 3.
glabel menuOptionsDisplayChanged
/* 2B50 */ lui    $gp, 0x0
/* 2B54 */ ori    $gp, $gp, 0x0
/* 2B58 */ nop
/* 2B5C */ addiu  $sp, $sp, -0x30
/* 2B60 */ sw     $ra, 0x1C($sp)
/* 2B64 */ sw     $gp, 0x18($sp)
/* 2B68 */ sw     $a0, 0x30($sp)
/* 2B6C */ lw     $t7, GOT_bss($gp)
/* 2B70 */ lw     $t8, GOT_gDLL_cmdmenu($gp)
/* 2B74 */ sll    $t6, $a1, 2
/* 2B78 */ addiu  $t7, $t7, %lo(bss_130)
/* 2B7C */ lw     $t8, 0x0($t8)
/* 2B80 */ addu   $v1, $t6, $t7
/* 2B84 */ sw     $v1, 0x24($sp)
/* 2B88 */ sw     $a1, 0x34($sp)
/* 2B8C */ lw     $t9, 0x0($t8)
/* 2B90 */ lw     $a0, 0x0($v1)
/* 2B94 */ lw     $t9, 0x2C($t9)  # gDLL_cmdmenu[10]
/* 2B98 */ jalr   $t9
/* 2B9C */ nop
/* 2BA0 */ lw     $gp, 0x18($sp)
/* 2BA4 */ lw     $v1, 0x24($sp)
/* 2BA8 */ lw     $a1, 0x34($sp)
/* 2BAC */ beqz   $v0, .L2C48
/* 2BB0 */ lw     $a2, GOT_gDLL_cmdmenu($gp)
/* 2BB4 */ beqz   $a1, .L2BCC
/* 2BB8 */ addiu  $at, $zero, 0x1
/* 2BBC */ beql   $a1, $at, .L2C10
/* 2BC0 */ lw     $t4, 0x0($a2)
/* 2BC4 */ b      .L2C4C
/* 2BC8 */ lw     $ra, 0x1C($sp)
.L2BCC:
/* 2BCC */ lw     $t0, 0x0($a2)
/* 2BD0 */ lw     $a0, 0x0($v1)
/* 2BD4 */ lw     $t1, 0x0($t0)
/* 2BD8 */ lw     $t9, 0x24($t1)  # gDLL_cmdmenu[8]
/* 2BDC */ jalr   $t9
/* 2BE0 */ nop
/* 2BE4 */ lw     $gp, 0x18($sp)
/* 2BE8 */ or     $a0, $v0, $zero
/* 2BEC */ lw     $t2, GOT_gDLL_subtitles($gp)
/* 2BF0 */ lw     $t2, 0x0($t2)
/* 2BF4 */ lw     $t3, 0x0($t2)
/* 2BF8 */ lw     $t9, 0x4($t3)  # gDLL_subtitles[0]
/* 2BFC */ jalr   $t9
/* 2C00 */ nop
/* 2C04 */ b      .L2C48
/* 2C08 */ lw     $gp, 0x18($sp)
/* 2C0C */ lw     $t4, 0x0($a2)
.L2C10:
/* 2C10 */ lw     $a0, 0x0($v1)
/* 2C14 */ lw     $t5, 0x0($t4)
/* 2C18 */ lw     $t9, 0x24($t5)  # gDLL_cmdmenu[8]
/* 2C1C */ jalr   $t9
/* 2C20 */ nop
/* 2C24 */ lw     $gp, 0x18($sp)
/* 2C28 */ andi   $a0, $v0, 0xFF
/* 2C2C */ lw     $t6, GOT_gDLL_hud($gp)
/* 2C30 */ lw     $t6, 0x0($t6)
/* 2C34 */ lw     $t7, 0x0($t6)
/* 2C38 */ lw     $t9, 0x50($t7)  # gDLL_hud[19]
/* 2C3C */ jalr   $t9
/* 2C40 */ nop
/* 2C44 */ lw     $gp, 0x18($sp)
.L2C48:
/* 2C48 */ lw     $ra, 0x1C($sp)
.L2C4C:
/* 2C4C */ addiu  $sp, $sp, 0x30
/* 2C50 */ jr     $ra
/* 2C54 */ nop

# Answer on page 4.
glabel menuOptionsControlChanged
/* 2C58 */ lui    $gp, 0x0
/* 2C5C */ ori    $gp, $gp, 0x0
/* 2C60 */ nop
/* 2C64 */ addiu  $sp, $sp, -0x28
/* 2C68 */ sw     $ra, 0x1C($sp)
/* 2C6C */ sw     $gp, 0x18($sp)
/* 2C70 */ bnez   $a1, .L2CF8
/* 2C74 */ addiu  $at, $zero, 0x1
/* 2C78 */ lw     $t7, GOT_bss($gp)
/* 2C7C */ lw     $t8, GOT_gDLL_cmdmenu($gp)
/* 2C80 */ sll    $t6, $a1, 2
/* 2C84 */ addiu  $t7, $t7, %lo(bss_130)
/* 2C88 */ lw     $t8, 0x0($t8)
/* 2C8C */ addu   $v1, $t6, $t7
/* 2C90 */ sw     $v1, 0x20($sp)
/* 2C94 */ lw     $t9, 0x0($t8)
/* 2C98 */ lw     $a0, 0x0($v1)
/* 2C9C */ lw     $t9, 0x2C($t9)  # gDLL_cmdmenu[10]
/* 2CA0 */ jalr   $t9
/* 2CA4 */ nop
/* 2CA8 */ lw     $gp, 0x18($sp)
/* 2CAC */ beqz   $v0, .L2D40
/* 2CB0 */ lw     $v1, 0x20($sp)
/* 2CB4 */ lw     $t0, GOT_gDLL_cmdmenu($gp)
/* 2CB8 */ lw     $a0, 0x0($v1)
/* 2CBC */ lw     $t0, 0x0($t0)
/* 2CC0 */ lw     $t1, 0x0($t0)
/* 2CC4 */ lw     $t9, 0x24($t1)  # gDLL_cmdmenu[8]
/* 2CC8 */ jalr   $t9
/* 2CCC */ nop
/* 2CD0 */ lw     $gp, 0x18($sp)
/* 2CD4 */ or     $a0, $v0, $zero
/* 2CD8 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 2CDC */ lw     $t2, 0x0($t2)
/* 2CE0 */ lw     $t3, 0x0($t2)
/* 2CE4 */ lw     $t9, 0x68($t3)  # gDLL_camcontrol[25]
/* 2CE8 */ jalr   $t9
/* 2CEC */ nop
/* 2CF0 */ b      .L2D40
/* 2CF4 */ lw     $gp, 0x18($sp)
.L2CF8:
/* 2CF8 */ bnel   $a0, $at, .L2D44
/* 2CFC */ lw     $ra, 0x1C($sp)
/* 2D00 */ lw     $t4, GOT_gDLL_cmdmenu($gp)
/* 2D04 */ lw     $a0, GOT_bss($gp)
/* 2D08 */ lw     $t4, 0x0($t4)
/* 2D0C */ lw     $a0, %lo(bss_130)($a0)
/* 2D10 */ lw     $t5, 0x0($t4)
/* 2D14 */ lw     $t9, 0x24($t5)  # gDLL_cmdmenu[8]
/* 2D18 */ jalr   $t9
/* 2D1C */ nop
/* 2D20 */ lw     $gp, 0x18($sp)
/* 2D24 */ lw     $t6, GOT_bss($gp)
/* 2D28 */ lw     $t9, GOT_text($gp)
/* 2D2C */ lw     $t6, %lo(bss_148)($t6)
/* 2D30 */ addiu  $t9, $t9, %lo(menuOptionsOpenLayout)
/* 2D34 */ jalr   $t9
/* 2D38 */ sb     $v0, 0x3($t6)
/* 2D3C */ lw     $gp, 0x18($sp)
.L2D40:
/* 2D40 */ lw     $ra, 0x1C($sp)
.L2D44:
/* 2D44 */ addiu  $sp, $sp, 0x28
/* 2D48 */ jr     $ra
/* 2D4C */ nop

# Answer on page 5.
glabel menuOptionsCheatsChanged
/* 2D50 */ lui    $gp, 0x0
/* 2D54 */ ori    $gp, $gp, 0x0
/* 2D58 */ nop
/* 2D5C */ addiu  $sp, $sp, -0x40
/* 2D60 */ sw     $s1, 0x18($sp)
/* 2D64 */ sw     $s0, 0x14($sp)
/* 2D68 */ or     $s0, $a1, $zero
/* 2D6C */ or     $s1, $a0, $zero
/* 2D70 */ sw     $ra, 0x3C($sp)
/* 2D74 */ sw     $fp, 0x38($sp)
/* 2D78 */ sw     $gp, 0x34($sp)
/* 2D7C */ sw     $s7, 0x30($sp)
/* 2D80 */ sw     $s6, 0x2C($sp)
/* 2D84 */ sw     $s5, 0x28($sp)
/* 2D88 */ sw     $s4, 0x24($sp)
/* 2D8C */ sw     $s3, 0x20($sp)
/* 2D90 */ sw     $s2, 0x1C($sp)
/* 2D94 */ lw     $t9, GOT_joyGetPressed($gp)
/* 2D98 */ or     $a0, $zero, $zero
/* 2D9C */ jalr   $t9
/* 2DA0 */ nop
/* 2DA4 */ andi   $t6, $v0, 0x1
/* 2DA8 */ beqz   $t6, .L2DE4
/* 2DAC */ lw     $gp, 0x34($sp)
/* 2DB0 */ lw     $fp, GOT_gDLL_gameplay($gp)
/* 2DB4 */ lw     $s7, GOT_bss($gp)
/* 2DB8 */ lw     $t9, 0x0($fp)
/* 2DBC */ addiu  $s7, $s7, %lo(bss_1)
/* 2DC0 */ lb     $t7, 0x0($s7)
/* 2DC4 */ lw     $t0, 0x0($t9)
/* 2DC8 */ addu   $a0, $t7, $s0
/* 2DCC */ lw     $t9, 0xB4($t0)  # gDLL_gameplay[44]
/* 2DD0 */ addiu  $a0, $a0, -0x1
/* 2DD4 */ andi   $t8, $a0, 0xFF
/* 2DD8 */ jalr   $t9
/* 2DDC */ or     $a0, $t8, $zero
/* 2DE0 */ lw     $gp, 0x34($sp)
.L2DE4:
/* 2DE4 */ lw     $s7, GOT_bss($gp)
/* 2DE8 */ addiu  $at, $zero, 0x1
/* 2DEC */ lw     $fp, GOT_gDLL_gameplay($gp)
/* 2DF0 */ bne    $s1, $at, .L31DC
/* 2DF4 */ addiu  $s7, $s7, %lo(bss_1)
/* 2DF8 */ lb     $v1, 0x0($s7)
/* 2DFC */ or     $v0, $zero, $zero
/* 2E00 */ bnez   $s0, .L2E2C
/* 2E04 */ andi   $a1, $v1, 0xFF
/* 2E08 */ addiu  $t1, $v1, -0x4
/* 2E0C */ sb     $t1, 0x0($s7)
/* 2E10 */ lb     $t2, 0x0($s7)
/* 2E14 */ bgez   $t2, .L2E24
/* 2E18 */ nop
/* 2E1C */ b      .L2E5C
/* 2E20 */ sb     $zero, 0x0($s7)
.L2E24:
/* 2E24 */ b      .L2E5C
/* 2E28 */ addiu  $v0, $zero, 0x1
.L2E2C:
/* 2E2C */ addiu  $at, $zero, 0x5
/* 2E30 */ bne    $s0, $at, .L2E5C
/* 2E34 */ addiu  $t3, $v1, 0x4
/* 2E38 */ sb     $t3, 0x0($s7)
/* 2E3C */ lb     $t4, 0x0($s7)
/* 2E40 */ addiu  $t5, $zero, 0x1C
/* 2E44 */ slti   $at, $t4, 0x1D
/* 2E48 */ bnel   $at, $zero, .L2E5C
/* 2E4C */ addiu  $v0, $zero, 0x1
/* 2E50 */ b      .L2E5C
/* 2E54 */ sb     $t5, 0x0($s7)
/* 2E58 */ addiu  $v0, $zero, 0x1
.L2E5C:
/* 2E5C */ beqz   $v0, .L31DC
/* 2E60 */ addiu  $at, $zero, 0x1C
/* 2E64 */ lw     $t6, GOT_data($gp)
/* 2E68 */ lw     $t8, GOT_data($gp)
/* 2E6C */ or     $s0, $zero, $zero
/* 2E70 */ lb     $t6, %lo(data_79C)($t6)
/* 2E74 */ addiu  $t8, $t8, %lo(data_704)
/* 2E78 */ sll    $t7, $t6, 4
/* 2E7C */ addu   $s6, $t7, $t8
/* 2E80 */ lw     $v0, 0x0($s6)
/* 2E84 */ lhu    $t0, 0x16($v0)
/* 2E88 */ andi   $t9, $t0, 0xEFFF
/* 2E8C */ sh     $t9, 0x16($v0)
/* 2E90 */ lw     $v0, 0x0($s6)
/* 2E94 */ lhu    $t1, 0x142($v0)
/* 2E98 */ andi   $t2, $t1, 0xEFFF
/* 2E9C */ sh     $t2, 0x142($v0)
/* 2EA0 */ lb     $v1, 0x0($s7)
/* 2EA4 */ bnez   $v1, .L2EC0
/* 2EA8 */ nop
/* 2EAC */ lw     $v0, 0x0($s6)
/* 2EB0 */ lhu    $t3, 0x16($v0)
/* 2EB4 */ ori    $t4, $t3, 0x1000
/* 2EB8 */ sh     $t4, 0x16($v0)
/* 2EBC */ lb     $v1, 0x0($s7)
.L2EC0:
/* 2EC0 */ bne    $v1, $at, .L2ED8
/* 2EC4 */ nop
/* 2EC8 */ lw     $v0, 0x0($s6)
/* 2ECC */ lhu    $t5, 0x142($v0)
/* 2ED0 */ ori    $t6, $t5, 0x1000
/* 2ED4 */ sh     $t6, 0x142($v0)
.L2ED8:
/* 2ED8 */ lw     $s1, GOT_bss($gp)
/* 2EDC */ or     $s2, $a1, $zero
/* 2EE0 */ lw     $s5, GOT_gDLL_cmdmenu($gp)
/* 2EE4 */ addiu  $s1, $s1, %lo(bss_130)
.L2EE8:
/* 2EE8 */ lw     $t7, 0x0($s5)
/* 2EEC */ lw     $a0, 0x4($s1)
/* 2EF0 */ lw     $t8, 0x0($t7)
/* 2EF4 */ lw     $t9, 0x24($t8)  # gDLL_cmdmenu[8]
/* 2EF8 */ jalr   $t9
/* 2EFC */ nop
/* 2F00 */ lw     $t1, 0x0($fp)
/* 2F04 */ addu   $a0, $s2, $s0
/* 2F08 */ andi   $t0, $a0, 0xFF
/* 2F0C */ lw     $t2, 0x0($t1)
/* 2F10 */ or     $a0, $t0, $zero
/* 2F14 */ lw     $gp, 0x34($sp)
/* 2F18 */ lw     $t9, 0xBC($t2)  # gDLL_gameplay[46]
/* 2F1C */ andi   $a1, $v0, 0xFF
/* 2F20 */ jalr   $t9
/* 2F24 */ nop
/* 2F28 */ addiu  $s0, $s0, 0x1
/* 2F2C */ slti   $at, $s0, 0x4
/* 2F30 */ addiu  $s1, $s1, 0x4
/* 2F34 */ bnez   $at, .L2EE8
/* 2F38 */ lw     $gp, 0x34($sp)
/* 2F3C */ lw     $t3, GOT_bss($gp)
/* 2F40 */ lw     $s1, GOT_bss($gp)
/* 2F44 */ or     $s0, $zero, $zero
/* 2F48 */ addiu  $s4, $t3, %lo(bss_8)
/* 2F4C */ or     $s3, $s4, $zero
/* 2F50 */ or     $s2, $zero, $zero
/* 2F54 */ addiu  $s1, $s1, %lo(bss_130)
.L2F58:
/* 2F58 */ lw     $t6, 0x0($fp)
/* 2F5C */ lb     $t4, 0x0($s7)
/* 2F60 */ lw     $t7, 0x0($t6)
/* 2F64 */ addu   $a0, $t4, $s0
/* 2F68 */ andi   $t5, $a0, 0xFF
/* 2F6C */ lw     $t9, 0xB0($t7)  # gDLL_gameplay[43]
/* 2F70 */ or     $a0, $t5, $zero
/* 2F74 */ jalr   $t9
/* 2F78 */ nop
/* 2F7C */ beqz   $v0, .L3058
/* 2F80 */ lw     $gp, 0x34($sp)
/* 2F84 */ lw     $t0, GOT_bss($gp)
/* 2F88 */ lb     $t8, 0x0($s7)
/* 2F8C */ lw     $t9, GOT_sprintf($gp)
/* 2F90 */ lw     $t0, %lo(bss_128)($t0)
/* 2F94 */ addu   $v0, $t8, $s0
/* 2F98 */ lw     $a1, GOT_ro($gp)
/* 2F9C */ lw     $t1, 0x8($t0)
/* 2FA0 */ sll    $t2, $v0, 2
/* 2FA4 */ addiu  $a2, $v0, 0x1
/* 2FA8 */ addu   $t3, $t1, $t2
/* 2FAC */ lw     $a3, 0x0($t3)
/* 2FB0 */ or     $a0, $s3, $zero
/* 2FB4 */ jalr   $t9
/* 2FB8 */ addiu  $a1, $a1, %lo(ro_10)
/* 2FBC */ lw     $t4, 0x0($s6)
/* 2FC0 */ lw     $gp, 0x34($sp)
/* 2FC4 */ addiu  $a1, $zero, 0x1
/* 2FC8 */ addu   $t5, $t4, $s2
/* 2FCC */ sw     $s4, 0x3C($t5)
/* 2FD0 */ lw     $t6, 0x0($s6)
/* 2FD4 */ addu   $v1, $t6, $s2
/* 2FD8 */ lhu    $t7, 0x52($v1)
/* 2FDC */ andi   $t9, $t7, 0xF7DF
/* 2FE0 */ sh     $t9, 0x52($v1)
/* 2FE4 */ lw     $t8, 0x0($s5)
/* 2FE8 */ lw     $a0, 0x4($s1)
/* 2FEC */ lw     $t0, 0x0($t8)
/* 2FF0 */ lw     $t9, 0x30($t0)  # gDLL_cmdmenu[11]
/* 2FF4 */ jalr   $t9
/* 2FF8 */ nop
/* 2FFC */ lw     $t3, 0x0($fp)
/* 3000 */ lb     $t1, 0x0($s7)
/* 3004 */ lw     $gp, 0x34($sp)
/* 3008 */ lw     $t4, 0x0($t3)
/* 300C */ addu   $a0, $t1, $s0
/* 3010 */ andi   $t2, $a0, 0xFF
/* 3014 */ lw     $t9, 0xB8($t4)  # gDLL_gameplay[45]
/* 3018 */ or     $a0, $t2, $zero
/* 301C */ jalr   $t9
/* 3020 */ nop
/* 3024 */ beqz   $v0, .L3034
/* 3028 */ lw     $gp, 0x34($sp)
/* 302C */ b      .L3038
/* 3030 */ addiu  $a1, $zero, 0x1
.L3034:
/* 3034 */ or     $a1, $zero, $zero
.L3038:
/* 3038 */ lw     $t5, 0x0($s5)
/* 303C */ lw     $a0, 0x4($s1)
/* 3040 */ lw     $t6, 0x0($t5)
/* 3044 */ lw     $t9, 0x28($t6)  # gDLL_cmdmenu[9]
/* 3048 */ jalr   $t9
/* 304C */ nop
/* 3050 */ b      .L30DC
/* 3054 */ lw     $gp, 0x34($sp)
.L3058:
/* 3058 */ lb     $t7, 0x0($s7)
/* 305C */ lw     $t9, GOT_sprintf($gp)
/* 3060 */ lw     $a1, GOT_ro($gp)
/* 3064 */ addu   $a2, $t7, $s0
/* 3068 */ addiu  $a2, $a2, 0x1
/* 306C */ or     $a0, $s3, $zero
/* 3070 */ jalr   $t9
/* 3074 */ addiu  $a1, $a1, %lo(ro_18)
/* 3078 */ lw     $t8, 0x0($s6)
/* 307C */ lw     $gp, 0x34($sp)
/* 3080 */ or     $a1, $zero, $zero
/* 3084 */ addu   $t0, $t8, $s2
/* 3088 */ sw     $s4, 0x3C($t0)
/* 308C */ lw     $t1, 0x0($s6)
/* 3090 */ addu   $v1, $t1, $s2
/* 3094 */ lhu    $t2, 0x52($v1)
/* 3098 */ ori    $t3, $t2, 0x820
/* 309C */ sh     $t3, 0x52($v1)
/* 30A0 */ lw     $t4, 0x0($s5)
/* 30A4 */ lw     $a0, 0x4($s1)
/* 30A8 */ lw     $t5, 0x0($t4)
/* 30AC */ lw     $t9, 0x30($t5)  # gDLL_cmdmenu[11]
/* 30B0 */ jalr   $t9
/* 30B4 */ nop
/* 30B8 */ lw     $t6, 0x0($s5)
/* 30BC */ lw     $gp, 0x34($sp)
/* 30C0 */ lw     $a0, 0x4($s1)
/* 30C4 */ lw     $t7, 0x0($t6)
/* 30C8 */ or     $a1, $zero, $zero
/* 30CC */ lw     $t9, 0x28($t7)  # gDLL_cmdmenu[9]
/* 30D0 */ jalr   $t9
/* 30D4 */ nop
/* 30D8 */ lw     $gp, 0x34($sp)
.L30DC:
/* 30DC */ addiu  $s0, $s0, 0x1
/* 30E0 */ addiu  $at, $zero, 0x4
/* 30E4 */ addiu  $s1, $s1, 0x4
/* 30E8 */ addiu  $s3, $s3, 0x32
/* 30EC */ addiu  $s2, $s2, 0x3C
/* 30F0 */ bne    $s0, $at, .L2F58
/* 30F4 */ addiu  $s4, $s4, 0x32
/* 30F8 */ lw     $s0, GOT_gDLL_picmenu($gp)
/* 30FC */ lw     $a0, 0x0($s6)
/* 3100 */ lw     $t8, 0x0($s0)
/* 3104 */ lw     $t0, 0x0($t8)
/* 3108 */ lw     $t9, 0x24($t0)  # gDLL_picmenu[8]
/* 310C */ jalr   $t9
/* 3110 */ nop
/* 3114 */ lw     $t1, 0x0($s0)
/* 3118 */ lw     $gp, 0x34($sp)
/* 311C */ lw     $a0, 0x0($s6)
/* 3120 */ lw     $t2, 0x0($t1)
/* 3124 */ lw     $t9, 0x2C($t2)  # gDLL_picmenu[10]
/* 3128 */ jalr   $t9
/* 312C */ nop
/* 3130 */ lb     $v1, 0x0($s7)
/* 3134 */ lw     $gp, 0x34($sp)
/* 3138 */ addiu  $at, $zero, 0x1C
/* 313C */ bnez   $v1, .L3188
/* 3140 */ nop
/* 3144 */ lw     $t3, 0x0($s5)
/* 3148 */ lw     $a0, GOT_bss($gp)
/* 314C */ addiu  $a1, $zero, 0x1
/* 3150 */ lw     $t4, 0x0($t3)
/* 3154 */ lw     $a0, %lo(bss_134)($a0)
/* 3158 */ lw     $t9, 0x20($t4)  # gDLL_cmdmenu[7]
/* 315C */ jalr   $t9
/* 3160 */ nop
/* 3164 */ lw     $t5, 0x0($s0)
/* 3168 */ lw     $gp, 0x34($sp)
/* 316C */ addiu  $a0, $zero, 0x1
/* 3170 */ lw     $t6, 0x0($t5)
/* 3174 */ lw     $t9, 0x18($t6)  # gDLL_picmenu[5]
/* 3178 */ jalr   $t9
/* 317C */ nop
/* 3180 */ b      .L31D0
/* 3184 */ lw     $gp, 0x34($sp)
.L3188:
/* 3188 */ bne    $v1, $at, .L31D0
/* 318C */ nop
/* 3190 */ lw     $t7, 0x0($s5)
/* 3194 */ lw     $a0, GOT_bss($gp)
/* 3198 */ addiu  $a1, $zero, 0x1
/* 319C */ lw     $t8, 0x0($t7)
/* 31A0 */ lw     $a0, %lo(bss_140)($a0)
/* 31A4 */ lw     $t9, 0x20($t8)  # gDLL_cmdmenu[7]
/* 31A8 */ jalr   $t9
/* 31AC */ nop
/* 31B0 */ lw     $t0, 0x0($s0)
/* 31B4 */ lw     $gp, 0x34($sp)
/* 31B8 */ addiu  $a0, $zero, 0x4
/* 31BC */ lw     $t1, 0x0($t0)
/* 31C0 */ lw     $t9, 0x18($t1)  # gDLL_picmenu[5]
/* 31C4 */ jalr   $t9
/* 31C8 */ nop
/* 31CC */ lw     $gp, 0x34($sp)
.L31D0:
/* 31D0 */ lw     $at, GOT_bss($gp)
/* 31D4 */ addiu  $t2, $zero, 0x2
/* 31D8 */ sb     $t2, %lo(bss_0)($at)
.L31DC:
/* 31DC */ lw     $ra, 0x3C($sp)
/* 31E0 */ lw     $s0, 0x14($sp)
/* 31E4 */ lw     $s1, 0x18($sp)
/* 31E8 */ lw     $s2, 0x1C($sp)
/* 31EC */ lw     $s3, 0x20($sp)
/* 31F0 */ lw     $s4, 0x24($sp)
/* 31F4 */ lw     $s5, 0x28($sp)
/* 31F8 */ lw     $s6, 0x2C($sp)
/* 31FC */ lw     $s7, 0x30($sp)
/* 3200 */ lw     $fp, 0x38($sp)
/* 3204 */ jr     $ra
/* 3208 */ addiu  $sp, $sp, 0x40

# Answer on page 1.
glabel menuOptionsVideoChanged
/* 320C */ lui    $gp, 0x0
/* 3210 */ ori    $gp, $gp, 0x0
/* 3214 */ nop
/* 3218 */ addiu  $sp, $sp, -0x20
/* 321C */ sw     $ra, 0x1C($sp)
/* 3220 */ sw     $gp, 0x18($sp)
/* 3224 */ addiu  $at, $zero, 0x1
/* 3228 */ bne    $a0, $at, .L32A8
/* 322C */ addiu  $at, $zero, 0x2
/* 3230 */ bnel   $a1, $at, .L32AC
/* 3234 */ lw     $ra, 0x1C($sp)
/* 3238 */ lw     $t6, GOT_gDLL_cmdmenu($gp)
/* 323C */ lw     $a0, GOT_bss($gp)
/* 3240 */ lw     $t6, 0x0($t6)
/* 3244 */ lw     $a0, %lo(bss_130)($a0)
/* 3248 */ lw     $t7, 0x0($t6)
/* 324C */ lw     $t9, 0x24($t7)  # gDLL_cmdmenu[8]
/* 3250 */ jalr   $t9
/* 3254 */ nop
/* 3258 */ lw     $gp, 0x18($sp)
/* 325C */ lw     $t8, GOT_bss($gp)
/* 3260 */ lw     $t0, GOT_gDLL_cmdmenu($gp)
/* 3264 */ lw     $a0, GOT_bss($gp)
/* 3268 */ lw     $t8, %lo(bss_148)($t8)
/* 326C */ sb     $v0, 0x4($t8)
/* 3270 */ lw     $t0, 0x0($t0)
/* 3274 */ lw     $a0, %lo(bss_134)($a0)
/* 3278 */ lw     $t1, 0x0($t0)
/* 327C */ lw     $t9, 0x24($t1)  # gDLL_cmdmenu[8]
/* 3280 */ jalr   $t9
/* 3284 */ nop
/* 3288 */ lw     $gp, 0x18($sp)
/* 328C */ lw     $t2, GOT_bss($gp)
/* 3290 */ lw     $t9, GOT_text($gp)
/* 3294 */ lw     $t2, %lo(bss_148)($t2)
/* 3298 */ addiu  $t9, $t9, %lo(menuOptionsOpenPosition)
/* 329C */ jalr   $t9
/* 32A0 */ sb     $v0, 0x5($t2)
/* 32A4 */ lw     $gp, 0x18($sp)
.L32A8:
/* 32A8 */ lw     $ra, 0x1C($sp)
.L32AC:
/* 32AC */ addiu  $sp, $sp, 0x20
/* 32B0 */ jr     $ra
/* 32B4 */ nop

# Answer on page 2: speakers, music and effects volume.
glabel menuOptionsAudioChanged
/* 32B8 */ lui    $gp, 0x0
/* 32BC */ ori    $gp, $gp, 0x0
/* 32C0 */ nop
/* 32C4 */ addiu  $sp, $sp, -0x30
/* 32C8 */ sw     $ra, 0x1C($sp)
/* 32CC */ sw     $gp, 0x18($sp)
/* 32D0 */ sw     $a0, 0x30($sp)
/* 32D4 */ lw     $a2, GOT_gDLL_cmdmenu($gp)
/* 32D8 */ lw     $t7, GOT_bss($gp)
/* 32DC */ lw     $t8, 0x0($a2)
/* 32E0 */ sll    $t6, $a1, 2
/* 32E4 */ addiu  $t7, $t7, %lo(bss_130)
/* 32E8 */ addu   $v1, $t6, $t7
/* 32EC */ sw     $v1, 0x24($sp)
/* 32F0 */ sw     $a1, 0x34($sp)
/* 32F4 */ lw     $t9, 0x0($t8)
/* 32F8 */ lw     $a0, 0x0($v1)
/* 32FC */ lw     $t9, 0x2C($t9)  # gDLL_cmdmenu[10]
/* 3300 */ jalr   $t9
/* 3304 */ nop
/* 3308 */ lw     $gp, 0x18($sp)
/* 330C */ lw     $v1, 0x24($sp)
/* 3310 */ lw     $a1, 0x34($sp)
/* 3314 */ beqz   $v0, .L33F4
/* 3318 */ lw     $a2, GOT_gDLL_cmdmenu($gp)
/* 331C */ beqz   $a1, .L333C
/* 3320 */ addiu  $at, $zero, 0x1
/* 3324 */ beq    $a1, $at, .L33B8
/* 3328 */ addiu  $at, $zero, 0x2
/* 332C */ beql   $a1, $at, .L337C
/* 3330 */ lw     $t4, 0x0($a2)
/* 3334 */ b      .L33F8
/* 3338 */ lw     $ra, 0x1C($sp)
.L333C:
/* 333C */ lw     $t0, 0x0($a2)
/* 3340 */ lw     $a0, 0x0($v1)
/* 3344 */ lw     $t1, 0x0($t0)
/* 3348 */ lw     $t9, 0x24($t1)  # gDLL_cmdmenu[8]
/* 334C */ jalr   $t9
/* 3350 */ nop
/* 3354 */ lw     $gp, 0x18($sp)
/* 3358 */ lw     $t2, GOT_data($gp)
/* 335C */ lw     $t9, GOT_amSetSpeakers($gp)
/* 3360 */ addiu  $t2, $t2, %lo(data_88C)
/* 3364 */ addu   $t3, $v0, $t2
/* 3368 */ jalr   $t9
/* 336C */ lbu    $a0, 0x0($t3)
/* 3370 */ b      .L33F4
/* 3374 */ lw     $gp, 0x18($sp)
/* 3378 */ lw     $t4, 0x0($a2)
.L337C:
/* 337C */ lw     $a0, 0x0($v1)
/* 3380 */ lw     $t5, 0x0($t4)
/* 3384 */ lw     $t9, 0x24($t5)  # gDLL_cmdmenu[8]
/* 3388 */ jalr   $t9
/* 338C */ nop
/* 3390 */ lw     $gp, 0x18($sp)
/* 3394 */ andi   $a0, $v0, 0xFF
/* 3398 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 339C */ lw     $t6, 0x0($t6)
/* 33A0 */ lw     $t7, 0x0($t6)
/* 33A4 */ lw     $t9, 0x10($t7)  # gDLL_amsfx[3]
/* 33A8 */ jalr   $t9
/* 33AC */ nop
/* 33B0 */ b      .L33F4
/* 33B4 */ lw     $gp, 0x18($sp)
.L33B8:
/* 33B8 */ lw     $t8, 0x0($a2)
/* 33BC */ lw     $a0, 0x0($v1)
/* 33C0 */ lw     $t0, 0x0($t8)
/* 33C4 */ lw     $t9, 0x24($t0)  # gDLL_cmdmenu[8]
/* 33C8 */ jalr   $t9
/* 33CC */ nop
/* 33D0 */ lw     $gp, 0x18($sp)
/* 33D4 */ or     $a0, $v0, $zero
/* 33D8 */ lw     $t1, GOT_gDLL_amseq($gp)
/* 33DC */ lw     $t1, 0x0($t1)
/* 33E0 */ lw     $t2, 0x0($t1)
/* 33E4 */ lw     $t9, 0x28($t2)  # gDLL_amseq[9]
/* 33E8 */ jalr   $t9
/* 33EC */ nop
/* 33F0 */ lw     $gp, 0x18($sp)
.L33F4:
/* 33F4 */ lw     $ra, 0x1C($sp)
.L33F8:
/* 33F8 */ addiu  $sp, $sp, 0x30
/* 33FC */ jr     $ra
/* 3400 */ nop

# answer on page 6, between CHEATS (5) and layout (7): empty, so CINEMA was never finished
glabel menuOptionsCinemaChanged
/* 3404 */ sw     $a0, 0x0($sp)
/* 3408 */ sw     $a1, 0x4($sp)
/* 340C */ jr     $ra
/* 3410 */ nop

# Frees texts, list and textures.
glabel menuOptionsFree
/* 3414 */ lui    $gp, 0x0
/* 3418 */ ori    $gp, $gp, 0x0
/* 341C */ nop
/* 3420 */ addiu  $sp, $sp, -0x28
/* 3424 */ sw     $s0, 0x14($sp)
/* 3428 */ lw     $s0, GOT_data($gp)
/* 342C */ sw     $ra, 0x24($sp)
/* 3430 */ sw     $gp, 0x20($sp)
/* 3434 */ sw     $s2, 0x1C($sp)
/* 3438 */ sw     $s1, 0x18($sp)
/* 343C */ addiu  $s0, $s0, %lo(data_794)
/* 3440 */ lw     $a0, 0x0($s0)
/* 3444 */ beqz   $a0, .L3460
/* 3448 */ nop
/* 344C */ lw     $t9, GOT_mmFree($gp)
/* 3450 */ jalr   $t9
/* 3454 */ nop
/* 3458 */ lw     $gp, 0x20($sp)
/* 345C */ sw     $zero, 0x0($s0)
.L3460:
/* 3460 */ lw     $t9, GOT_mmFree($gp)
/* 3464 */ lw     $a0, GOT_data($gp)
/* 3468 */ jalr   $t9
/* 346C */ lw     $a0, %lo(data_798)($a0)
/* 3470 */ lw     $gp, 0x20($sp)
/* 3474 */ lw     $t9, GOT_mmFree($gp)
/* 3478 */ lw     $a0, GOT_bss($gp)
/* 347C */ jalr   $t9
/* 3480 */ lw     $a0, %lo(bss_128)($a0)
/* 3484 */ lw     $gp, 0x20($sp)
/* 3488 */ lw     $t9, GOT_mmFree($gp)
/* 348C */ lw     $a0, GOT_bss($gp)
/* 3490 */ jalr   $t9
/* 3494 */ lw     $a0, %lo(bss_124)($a0)
/* 3498 */ lw     $gp, 0x20($sp)
/* 349C */ addiu  $s0, $zero, -0x1
/* 34A0 */ lw     $s1, GOT_data($gp)
/* 34A4 */ addiu  $s1, $s1, %lo(data_79C)
/* 34A8 */ lb     $t6, 0x0($s1)
/* 34AC */ beq    $s0, $t6, .L34D4
/* 34B0 */ nop
/* 34B4 */ lw     $t7, GOT_gDLL_picmenu($gp)
/* 34B8 */ lw     $t7, 0x0($t7)
/* 34BC */ lw     $t8, 0x0($t7)
/* 34C0 */ lw     $t9, 0x8($t8)  # gDLL_picmenu[1]
/* 34C4 */ jalr   $t9
/* 34C8 */ nop
/* 34CC */ lw     $gp, 0x20($sp)
/* 34D0 */ sb     $s0, 0x0($s1)
.L34D4:
/* 34D4 */ lw     $s0, GOT_bss($gp)
/* 34D8 */ lw     $s1, GOT_bss($gp)
/* 34DC */ addiu  $s0, $s0, %lo(bss_D0)
/* 34E0 */ addiu  $s1, $s1, %lo(bss_118)
/* 34E4 */ lw     $a0, 0x0($s0)
.L34E8:
/* 34E8 */ beql   $a0, $zero, .L3508
/* 34EC */ addiu  $s0, $s0, 0x4
/* 34F0 */ lw     $t9, GOT_texFreeTexture($gp)
/* 34F4 */ jalr   $t9
/* 34F8 */ nop
/* 34FC */ lw     $gp, 0x20($sp)
/* 3500 */ sw     $zero, 0x0($s0)
/* 3504 */ addiu  $s0, $s0, 0x4
.L3508:
/* 3508 */ sltu   $at, $s0, $s1
/* 350C */ bnel   $at, $zero, .L34E8
/* 3510 */ lw     $a0, 0x0($s0)
/* 3514 */ lw     $t9, GOT_texFreeTexture($gp)
/* 3518 */ lw     $a0, GOT_bss($gp)
/* 351C */ jalr   $t9
/* 3520 */ lw     $a0, %lo(bss_118)($a0)
/* 3524 */ lw     $gp, 0x20($sp)
/* 3528 */ lw     $t9, GOT_texFreeTexture($gp)
/* 352C */ lw     $a0, GOT_bss($gp)
/* 3530 */ jalr   $t9
/* 3534 */ lw     $a0, %lo(bss_120)($a0)
/* 3538 */ lw     $gp, 0x20($sp)
/* 353C */ lw     $t9, GOT_texFreeTexture($gp)
/* 3540 */ lw     $a0, GOT_bss($gp)
/* 3544 */ jalr   $t9
/* 3548 */ lw     $a0, %lo(bss_11C)($a0)
/* 354C */ lw     $gp, 0x20($sp)
/* 3550 */ or     $s1, $zero, $zero
/* 3554 */ lw     $v0, GOT_bss($gp)
/* 3558 */ lb     $v0, %lo(bss_12C)($v0)
/* 355C */ blez   $v0, .L35B0
/* 3560 */ nop
/* 3564 */ lw     $s0, GOT_bss($gp)
/* 3568 */ lw     $s2, GOT_gDLL_cmdmenu($gp)
/* 356C */ addiu  $s0, $s0, %lo(bss_130)
.L3570:
/* 3570 */ lw     $a0, 0x0($s0)
/* 3574 */ beql   $a0, $zero, .L35A0
/* 3578 */ addiu  $s1, $s1, 0x1
/* 357C */ lw     $t0, 0x0($s2)
/* 3580 */ lw     $t1, 0x0($t0)
/* 3584 */ lw     $t9, 0x10($t1)  # gDLL_cmdmenu[3]
/* 3588 */ jalr   $t9
/* 358C */ nop
/* 3590 */ lw     $gp, 0x20($sp)
/* 3594 */ lw     $v0, GOT_bss($gp)
/* 3598 */ lb     $v0, %lo(bss_12C)($v0)
/* 359C */ addiu  $s1, $s1, 0x1
.L35A0:
/* 35A0 */ slt    $at, $s1, $v0
/* 35A4 */ addiu  $s0, $s0, 0x4
/* 35A8 */ bnez   $at, .L3570
/* 35AC */ sw     $zero, -0x4($s0)
.L35B0:
/* 35B0 */ lw     $at, GOT_bss($gp)
/* 35B4 */ lw     $s0, 0x14($sp)
/* 35B8 */ lw     $ra, 0x24($sp)
/* 35BC */ sb     $zero, %lo(bss_12C)($at)
/* 35C0 */ lw     $s1, 0x18($sp)
/* 35C4 */ lw     $s2, 0x1C($sp)
/* 35C8 */ jr     $ra
/* 35CC */ addiu  $sp, $sp, 0x28

# Draws a panel from square pieces.
glabel menuOptionsDrawPanel
/* 35D0 */ lui    $gp, 0x0
/* 35D4 */ ori    $gp, $gp, 0x0
/* 35D8 */ nop
/* 35DC */ addiu  $sp, $sp, -0x50
/* 35E0 */ sw     $s7, 0x40($sp)
/* 35E4 */ or     $s7, $a1, $zero
/* 35E8 */ sw     $ra, 0x4C($sp)
/* 35EC */ sw     $fp, 0x48($sp)
/* 35F0 */ sw     $gp, 0x44($sp)
/* 35F4 */ sw     $s6, 0x3C($sp)
/* 35F8 */ sw     $s5, 0x38($sp)
/* 35FC */ sw     $s4, 0x34($sp)
/* 3600 */ sw     $s3, 0x30($sp)
/* 3604 */ sw     $s2, 0x2C($sp)
/* 3608 */ sw     $s1, 0x28($sp)
/* 360C */ sw     $s0, 0x24($sp)
/* 3610 */ sw     $a0, 0x50($sp)
/* 3614 */ sw     $a3, 0x5C($sp)
/* 3618 */ lw     $t6, GOT_data($gp)
/* 361C */ lw     $s5, GOT_bss($gp)
/* 3620 */ or     $s0, $s7, $zero
/* 3624 */ addiu  $s1, $t6, %lo(data_830)
/* 3628 */ or     $s2, $a2, $zero
/* 362C */ addiu  $fp, $s1, 0x5A
/* 3630 */ addiu  $s4, $zero, -0x1
/* 3634 */ lw     $s3, 0x60($sp)
/* 3638 */ addiu  $s5, $s5, %lo(bss_D0)
/* 363C */ lh     $v0, 0x0($s1)
.L3640:
/* 3640 */ lw     $a0, 0x50($sp)
/* 3644 */ or     $a2, $s0, $zero
/* 3648 */ bne    $s4, $v0, .L365C
/* 364C */ sll    $t7, $v0, 2
/* 3650 */ or     $s0, $s7, $zero
/* 3654 */ b      .L3690
/* 3658 */ addiu  $s2, $s2, 0x20
.L365C:
/* 365C */ lw     $t9, 0x5C($sp)
/* 3660 */ addu   $t8, $s5, $t7
/* 3664 */ lw     $a1, 0x0($t8)
/* 3668 */ sw     $t9, 0x10($sp)
/* 366C */ lw     $t9, GOT_texDrawRectRows($gp)
/* 3670 */ addiu  $t0, $zero, 0xFF
/* 3674 */ sw     $t0, 0x18($sp)
/* 3678 */ sw     $zero, 0x1C($sp)
/* 367C */ sw     $s3, 0x14($sp)
/* 3680 */ jalr   $t9
/* 3684 */ or     $a3, $s2, $zero
/* 3688 */ lw     $gp, 0x44($sp)
/* 368C */ addiu  $s0, $s0, 0x40
.L3690:
/* 3690 */ addiu  $s1, $s1, 0x2
/* 3694 */ sltu   $at, $s1, $fp
/* 3698 */ bnel   $at, $zero, .L3640
/* 369C */ lh     $v0, 0x0($s1)
/* 36A0 */ lw     $ra, 0x4C($sp)
/* 36A4 */ lw     $s0, 0x24($sp)
/* 36A8 */ lw     $s1, 0x28($sp)
/* 36AC */ lw     $s2, 0x2C($sp)
/* 36B0 */ lw     $s3, 0x30($sp)
/* 36B4 */ lw     $s4, 0x34($sp)
/* 36B8 */ lw     $s5, 0x38($sp)
/* 36BC */ lw     $s6, 0x3C($sp)
/* 36C0 */ lw     $s7, 0x40($sp)
/* 36C4 */ lw     $fp, 0x48($sp)
/* 36C8 */ jr     $ra
/* 36CC */ addiu  $sp, $sp, 0x50

dll_rodata
ro_0:
    .asciz "%2d: %s"
    .balign 4
ro_8:
    .asciz "%2d:"
    .balign 4
ro_10:
    .asciz "%2d: %s"
    .balign 4
ro_18:
    .asciz "%2d:"
    .balign 4
ro_20:
    .word 0x4642A466  # 12457.1f
ro_24:
    .word 0xC4B85C00  # -1474.88f
jtbl_28:
    .gpword .L428
    .gpword .L630
    .gpword .L6D0
    .gpword .L464
    .gpword .L504
    .gpword .L57C
    .gpword .L794
    .gpword .L7D8
    .gpword .L83C
jtbl_4C:
    .gpword .L2ABC
    .gpword .L2ADC
    .gpword .L2A64
    .gpword .L2A80
    .gpword .L2AA0

dll_data
data_0:
    .word 0xAB000000
data_4:
    .word 0xBB000000  # -0.00195312f
data_8:
    .word 0x3C000000  # 0.0078125f
data_C:
    .word 0x3E000000  # 0.125f
data_10:
    .word 0x00000000
    .word 0x00530040
    .word 0x0000003B
    .word 0x00340000
    .word 0xFFFFFFFF
    .word 0x00000015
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
    .word 0x00530076
    .word 0x0000003B
    .word 0x006A0000
    .word 0xFFFFFFFF
    .word 0x00000015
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
    .word 0x005300AC
    .word 0x0000003B
    .word 0x00A00000
    .word 0xFFFFFFFF
    .word 0x00000015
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
    .word 0x005300E2
    .word 0x0000003B
    .word 0x00D60000
    .word 0xFFFFFFFF
    .word 0x00000015
    .word 0x05040204
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00530118
    .word 0x0000003B
    .word 0x010C0000
    .word 0xFFFFFFFF
    .word 0x00000015
    .word 0x05040305
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0053014E
    .word 0x0000003B
    .word 0x01420000
    .word 0xFFFFFFFF
    .word 0x00000015
    .word 0x050404FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_178:
    .word 0x05060203
    .word 0x04070000
data_180:
    .word 0x00000000
    .word 0x005300FE
    .word 0x00000053
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x000001A1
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
    .word 0x00530116
    .word 0x00000053
    .word 0x01160000
    .word 0xFFFFFFFF
    .word 0x000001A1
    .word 0x000000FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_1F8:
    .word 0x080B0000
data_1FC:
    .word 0x00000000
    .word 0x00000000
data_204:
    .word 0x00000000
    .word 0x005300FE
    .word 0x00000053
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x000001A1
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
    .word 0x00530116
    .word 0x00000053
    .word 0x01160000
    .word 0xFFFFFFFF
    .word 0x00000181
    .word 0x000000FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_27C:
    .word 0x0D110000
data_280:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_28C:
    .word data_0
    .word 0x013600D2
    .word 0x00000136
    .word 0x00D20000
    .word 0xFFFFFFFF
    .word 0x00000182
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
    .word 0x005300FE
    .word 0x00000053
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x00000181
    .word 0x00000002
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00530118
    .word 0x00000053
    .word 0x01180000
    .word 0xFFFFFFFF
    .word 0x00000181
    .word 0x00000103
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00530132
    .word 0x00000053
    .word 0x01320000
    .word 0xFFFFFFFF
    .word 0x00000181
    .word 0x00000204
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0053014C
    .word 0x00000053
    .word 0x014C0000
    .word 0xFFFFFFFF
    .word 0x00000181
    .word 0x00000305
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_3B8:
    .word data_4
    .word 0x01360164
    .word 0x00000136
    .word 0x01640000
    .word 0xFFFFFFFF
    .word 0x00000182
    .word 0x050404FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_3F4:
    .word 0x00000000
    .word 0x005300FE
    .word 0x00000053
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x000001A1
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
    .word 0x00530116
    .word 0x00000053
    .word 0x01160000
    .word 0xFFFFFFFF
    .word 0x000001A1
    .word 0x00000002
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0053012E
    .word 0x00000053
    .word 0x012E0000
    .word 0xFFFFFFFF
    .word 0x00000181
    .word 0x000001FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00530146
    .word 0x00000053
    .word 0x01460000
    .word 0xFFFFFFFF
    .word 0x000001A1
    .word 0x000002FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_4E4:
    .word 0x15191C1D
data_4E8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_4F4:
    .word 0x00000000
    .word 0x00000000
data_4FC:
    .word 0x00000000
    .word 0x005300FE
    .word 0x00000053
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x000001A1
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
    .word 0x00530116
    .word 0x00000053
    .word 0x01160000
    .word 0xFFFFFFFF
    .word 0x000001A1
    .word 0x00000002
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0053012E
    .word 0x00000053
    .word 0x012E0000
    .word 0xFFFFFFFF
    .word 0x000001A1
    .word 0x000001FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00530146
    .word 0x00000053
    .word 0x01460000
    .word 0xFFFFFFFF
    .word 0x000001A1
    .word 0x000002FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_5EC:
    .word 0x1E232425
data_5F0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_600:
    .word 0x00000000
    .word 0x005300FE
    .word 0x00000053
    .word 0x00FE0000
    .word 0xFFFFFFFF
    .word 0x00000181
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
    .word 0x00530116
    .word 0x00000053
    .word 0x01160000
    .word 0xFFFFFFFF
    .word 0x00000181
    .word 0x000000FF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_684:
    .word 0x00000000
    .word 0x01090188
    .word 0x00000109
    .word 0x017C0000
    .word 0xFFFFFFFF
    .word 0x00000016
    .word 0x0504FFFF
    .word 0xFFFFFF00
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_6C0:
    .word 0x28000000
data_6C4:
    .word 0x00000000
    .word 0x014000ED
    .word 0x00000140
    .word 0x00E10000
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
data_700:
    .word 0x28000000
data_704:
    .word data_10
data_708:
    .word data_178
    .word 0x06FF0004
    .word 0x05040000
data_714:
    .word data_3F4
data_718:
    .word data_4E4
    .word 0x03050003
    .word 0x00000000
data_724:
    .word data_4FC
data_728:
    .word data_5EC
    .word 0x03060003
    .word 0x00000000
data_734:
    .word data_180
data_738:
    .word data_1F8
    .word 0x02020003
    .word 0x00000000
data_744:
    .word data_204
data_748:
    .word data_27C
    .word 0x02030003
    .word 0x00000000
data_754:
    .word data_28C
    .word 0x00000000
    .word 0x06040003
    .word 0x00000000
data_764:
    .word data_600
    .word 0x00000000
    .word 0x02070003
    .word 0x00000000
data_774:
    .word data_684
data_778:
    .word data_6C0
    .word 0x01FFFF05
    .word 0x05040000
data_784:
    .word data_6C4
data_788:
    .word data_700
    .word 0x01FFFF05
    .word 0x05040000
data_794:
    .word 0x00000000
data_798:
    .word 0x00000000
data_79C:
    .word 0xFF000000
data_7A0:
    .word 0x01D600C4
    .word 0x01D0011C
    .word 0x01CC003E
    .word 0x019B0175
    .word 0x003F008D
    .word 0x003F013F
    .word 0x013A003E
    .word 0x01D90096
    .word 0x01D90071
    .word 0x01D6005C
    .word 0x01D60082
data_7CC:
    .word 0x01EA0059
    .word 0x01EA0073
    .word 0x01EA0086
    .word 0x01EA0098
    .word 0x01D800DE
    .word 0x01D800EF
    .word 0x01CE0100
    .word 0x01CC0133
    .word 0x01C60145
    .word 0x01EF0154
    .word 0x019D018A
    .word 0x019D0199
    .word 0x00410153
    .word 0x00410162
    .word 0x004100A3
    .word 0x01310053
data_80C:
    .word 0x032002F5
    .word 0x02F602F7
    .word 0x02F802F9
    .word 0x02FA02FB
    .word 0x02FC0313
    .word 0x02FD02FE
    .word 0x02FF0300
    .word 0x03010302
    .word 0x03030304
data_830:
    .word 0x00040010
    .word 0x00110011
    .word 0x00100011
    .word 0x00110005
    .word 0xFFFF0006
    .word 0x0009000C
    .word 0x0009000B
    .word 0x000A0009
    .word 0x000DFFFF
    .word 0x00070009
    .word 0x000B0009
    .word 0x0009000C
    .word 0x000A000E
    .word 0xFFFF0008
    .word 0x000A0009
    .word 0x000C000A
    .word 0x0009000B
    .word 0x000FFFFF
    .word 0x00020000
    .word 0x00010000
    .word 0x00010001
    .word 0x00000003
    .word 0xFFFF0000
data_88C:
    .word 0x02040103

dll_bss
bss_0: .space 0x1
bss_1: .space 0x1
bss_2: .space 0x1
bss_3: .space 0x5
bss_8: .space 0xC8
bss_D0: .space 0x48
bss_118: .space 0x4
bss_11C: .space 0x4
bss_120: .space 0x4
bss_124: .space 0x4
bss_128: .space 0x4
bss_12C: .space 0x1
bss_12D: .space 0x3
bss_130: .space 0x4
bss_134: .space 0xC
bss_140: .space 0x8
bss_148: .space 0x8
