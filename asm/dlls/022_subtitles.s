# DLL 22 (id 0x16): subtitles ("subtitles error: sentence has a delay less than %d ms")
# text 0x2280, rodata 0xA0, data 0x70, bss 0x7C0
.include "dll.inc"

dll_header 10, 1, 1
dll_ctor   subtitles_ctor
dll_dtor   subtitles_dtor
dll_export subtitlesSetOn  # 0
dll_export subtitlesIsVisible  # 1
dll_export subtitlesSetPosition  # 2
dll_export subtitlesStart  # 3
dll_export subtitlesStop  # 4
dll_export subtitlesUpdate  # 5
dll_export subtitlesDraw  # 6
dll_export subtitlesGetObjectText  # 7
dll_export subtitlesSetObjectText  # 8
dll_export subtitlesSetShaking  # 9
dll_header_end

dll_got
got_import fontLoad, 0x10
got_func   subtitlesSetPosition, 0x14
got_import texLoad, 0x18
got_import fontUnload, 0x1C
got_import texFreeTexture, 0x20
got_func   subtitlesStop, 0x24
got_import gDLL_gametext, 0x28
got_import mmFree, 0x2C
got_import joyGetButtons, 0x30
got_func   subtitlesSetOn, 0x34
got_import D_8008C958, 0x38
got_import viGetSize, 0x3C
got_import fontSetWindowFont, 0x40
got_import camGetBarHeight, 0x44
got_import texDrawRects, 0x48
got_import fontSetWindowCoords, 0x4C
got_import fontSetWindowCursor, 0x50
got_import fontSetWindowTextColour, 0x54
got_import fontDrawText, 0x58
got_import mathRnd, 0x5C
got_import strlen, 0x60
got_import fontGetTextWidth, 0x64
dll_gp_relocs
    .word subtitles_ctor
    .word subtitles_dtor
    .word subtitlesSetOn
    .word subtitlesIsVisible
    .word subtitlesSetPosition
    .word subtitlesStart
    .word subtitlesStop
    .word subtitlesUpdate
    .word subtitlesDraw
    .word subtitlesCalcPosition
    .word subtitlesFadeStart
    .word subtitlesFadeChange
    .word subtitlesAnimatePictures
    .word subtitlesDrawWindow
    .word subtitlesDrawPart
    .word subtitlesDrawLine
    .word subtitlesNextPart
    .word subtitlesParse
    .word subtitlesAddWord
    .word subtitlesDecodeColour
    .word subtitlesGetFrameTime
    .word subtitlesGetObjectText
    .word subtitlesSetObjectText
    .word subtitlesSetShaking
dll_data_relocs
dll_got_end

dll_text

glabel subtitles_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $at, GOT_bss($gp)
/* 0020 */ addiu  $t6, $zero, 0x1
/* 0024 */ lw     $t9, GOT_fontLoad($gp)
/* 0028 */ sw     $t6, %lo(bss_0)($at)
/* 002C */ lw     $at, GOT_bss($gp)
/* 0030 */ addiu  $t7, $zero, 0x6
/* 0034 */ addiu  $a0, $zero, 0x1
/* 0038 */ jalr   $t9
/* 003C */ sw     $t7, %lo(bss_4)($at)
/* 0040 */ lw     $gp, 0x18($sp)
/* 0044 */ addiu  $t1, $zero, 0x1
/* 0048 */ addiu  $a0, $zero, 0xC
/* 004C */ lw     $v0, GOT_bss($gp)
/* 0050 */ lw     $t8, GOT_bss($gp)
/* 0054 */ lw     $t9, GOT_bss($gp)
/* 0058 */ lw     $t0, GOT_bss($gp)
/* 005C */ addiu  $v0, $v0, %lo(bss_780)
/* 0060 */ addiu  $t8, $t8, %lo(bss_38)
/* 0064 */ addiu  $t9, $t9, %lo(bss_2A4)
/* 0068 */ addiu  $t0, $t0, %lo(bss_510)
/* 006C */ sw     $t8, 0x0($v0)
/* 0070 */ sw     $t9, 0x4($v0)
/* 0074 */ sw     $t0, 0x8($v0)
/* 0078 */ lw     $t9, GOT_subtitlesSetPosition($gp)
/* 007C */ lw     $at, GOT_data($gp)
/* 0080 */ addiu  $a1, $zero, 0x1C
/* 0084 */ jalr   $t9
/* 0088 */ sw     $t1, %lo(data_38)($at)
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ addiu  $a0, $zero, 0x8
/* 0094 */ lw     $at, GOT_data($gp)
/* 0098 */ lw     $a1, GOT_bss($gp)
/* 009C */ lw     $a2, GOT_bss($gp)
/* 00A0 */ sw     $zero, %lo(data_40)($at)
/* 00A4 */ addiu  $a1, $a1, %lo(bss_38)
/* 00A8 */ addiu  $a2, $a2, %lo(bss_77C)
/* 00AC */ or     $v1, $zero, $zero
.LB0:
/* 00B0 */ or     $v0, $a1, $zero
.LB4:
/* 00B4 */ addiu  $v1, $v1, 0x4
/* 00B8 */ sw     $zero, 0xE0($v0)
/* 00BC */ sw     $zero, 0x1A0($v0)
/* 00C0 */ sw     $zero, 0xEC($v0)
/* 00C4 */ sw     $zero, 0x1AC($v0)
/* 00C8 */ sh     $zero, 0xE8($v0)
/* 00CC */ sh     $zero, 0x1A8($v0)
/* 00D0 */ sh     $zero, 0xEA($v0)
/* 00D4 */ sh     $zero, 0x1AA($v0)
/* 00D8 */ sw     $zero, 0xF8($v0)
/* 00DC */ sw     $zero, 0x1B8($v0)
/* 00E0 */ sw     $zero, 0x104($v0)
/* 00E4 */ sw     $zero, 0x1C4($v0)
/* 00E8 */ sh     $zero, 0x100($v0)
/* 00EC */ sh     $zero, 0x1C0($v0)
/* 00F0 */ sh     $zero, 0x102($v0)
/* 00F4 */ sh     $zero, 0x1C2($v0)
/* 00F8 */ sw     $zero, 0x110($v0)
/* 00FC */ sw     $zero, 0x1D0($v0)
/* 0100 */ sw     $zero, 0x11C($v0)
/* 0104 */ sw     $zero, 0x1DC($v0)
/* 0108 */ sh     $zero, 0x118($v0)
/* 010C */ sh     $zero, 0x1D8($v0)
/* 0110 */ sh     $zero, 0x11A($v0)
/* 0114 */ sh     $zero, 0x1DA($v0)
/* 0118 */ addiu  $v0, $v0, 0x60
/* 011C */ sw     $zero, 0x68($v0)
/* 0120 */ sw     $zero, 0x128($v0)
/* 0124 */ sw     $zero, 0x74($v0)
/* 0128 */ sw     $zero, 0x134($v0)
/* 012C */ sh     $zero, 0x70($v0)
/* 0130 */ sh     $zero, 0x130($v0)
/* 0134 */ sh     $zero, 0x72($v0)
/* 0138 */ bne    $v1, $a0, .LB4
/* 013C */ sh     $zero, 0x132($v0)
/* 0140 */ addiu  $a1, $a1, 0x26C
/* 0144 */ bnel   $a1, $a2, .LB0
/* 0148 */ or     $v1, $zero, $zero
/* 014C */ lw     $t9, GOT_texLoad($gp)
/* 0150 */ addiu  $a0, $zero, 0x27B
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ addiu  $a0, $zero, 0x27C
/* 0164 */ lw     $v1, GOT_bss($gp)
/* 0168 */ addiu  $v1, $v1, %lo(bss_10)
/* 016C */ sw     $v0, 0x0($v1)
/* 0170 */ lw     $t9, GOT_texLoad($gp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ addiu  $a1, $zero, -0x2
/* 0184 */ lw     $v1, GOT_bss($gp)
/* 0188 */ lw     $at, GOT_bss($gp)
/* 018C */ addiu  $v1, $v1, %lo(bss_10)
/* 0190 */ lw     $a0, 0x0($v1)
/* 0194 */ sw     $v0, 0xC($v1)
/* 0198 */ sw     $zero, 0x18($v1)
/* 019C */ sh     $zero, 0x8($v1)
/* 01A0 */ lbu    $t2, 0x0($a0)
/* 01A4 */ sh     $t2, 0x14($v1)
/* 01A8 */ lbu    $t4, 0x0($v0)
/* 01AC */ lbu    $t5, 0x0($a0)
/* 01B0 */ addu   $t6, $t4, $t5
/* 01B4 */ sb     $t6, %lo(bss_7A3)($at)
/* 01B8 */ sh     $a1, 0xA($v1)
/* 01BC */ sh     $a1, 0x16($v1)
/* 01C0 */ sw     $zero, 0x4($v1)
/* 01C4 */ sw     $zero, 0x10($v1)
/* 01C8 */ lw     $ra, 0x1C($sp)
/* 01CC */ jr     $ra
/* 01D0 */ addiu  $sp, $sp, 0x20

glabel subtitles_dtor
/* 01D4 */ lui    $gp, 0x0
/* 01D8 */ ori    $gp, $gp, 0x0
/* 01DC */ nop
/* 01E0 */ addiu  $sp, $sp, -0x30
/* 01E4 */ sw     $ra, 0x2C($sp)
/* 01E8 */ sw     $gp, 0x28($sp)
/* 01EC */ sw     $s4, 0x24($sp)
/* 01F0 */ sw     $s3, 0x20($sp)
/* 01F4 */ sw     $s2, 0x1C($sp)
/* 01F8 */ sw     $s1, 0x18($sp)
/* 01FC */ sw     $s0, 0x14($sp)
/* 0200 */ sw     $a0, 0x30($sp)
/* 0204 */ lw     $t9, GOT_fontUnload($gp)
/* 0208 */ addiu  $a0, $zero, 0x1
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x28($sp)
/* 0218 */ addiu  $s2, $zero, 0xC0
/* 021C */ lw     $s3, GOT_bss($gp)
/* 0220 */ lw     $s4, GOT_bss($gp)
/* 0224 */ addiu  $s3, $s3, %lo(bss_38)
/* 0228 */ addiu  $s4, $s4, %lo(bss_77C)
/* 022C */ or     $s1, $zero, $zero
.L230:
/* 0230 */ or     $s0, $s3, $zero
.L234:
/* 0234 */ lw     $a0, 0xC8($s0)
/* 0238 */ beql   $a0, $zero, .L254
/* 023C */ lw     $a0, 0x188($s0)
/* 0240 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ lw     $a0, 0x188($s0)
.L254:
/* 0254 */ beql   $a0, $zero, .L270
/* 0258 */ addiu  $s1, $s1, 0x18
/* 025C */ lw     $t9, GOT_texFreeTexture($gp)
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ lw     $gp, 0x28($sp)
/* 026C */ addiu  $s1, $s1, 0x18
.L270:
/* 0270 */ bne    $s1, $s2, .L234
/* 0274 */ addiu  $s0, $s0, 0x18
/* 0278 */ addiu  $s3, $s3, 0x26C
/* 027C */ bnel   $s3, $s4, .L230
/* 0280 */ or     $s1, $zero, $zero
/* 0284 */ lw     $s0, GOT_bss($gp)
/* 0288 */ lw     $t9, GOT_texFreeTexture($gp)
/* 028C */ addiu  $s0, $s0, %lo(bss_10)
/* 0290 */ jalr   $t9
/* 0294 */ lw     $a0, 0x0($s0)
/* 0298 */ lw     $gp, 0x28($sp)
/* 029C */ lw     $a0, 0xC($s0)
/* 02A0 */ lw     $t9, GOT_texFreeTexture($gp)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ lw     $ra, 0x2C($sp)
/* 02B4 */ lw     $s0, 0x14($sp)
/* 02B8 */ lw     $s1, 0x18($sp)
/* 02BC */ lw     $s2, 0x1C($sp)
/* 02C0 */ lw     $s3, 0x20($sp)
/* 02C4 */ lw     $s4, 0x24($sp)
/* 02C8 */ jr     $ra
/* 02CC */ addiu  $sp, $sp, 0x30

# Setting SUBTITLES; returns the old value.
# export 0
glabel subtitlesSetOn
/* 02D0 */ lui    $gp, 0x0
/* 02D4 */ ori    $gp, $gp, 0x0
/* 02D8 */ nop
/* 02DC */ lw     $a1, GOT_data($gp)
/* 02E0 */ addiu  $a1, $a1, %lo(data_38)
/* 02E4 */ lw     $v0, 0x0($a1)
/* 02E8 */ sw     $a0, 0x0($a1)
/* 02EC */ jr     $ra
/* 02F0 */ nop

# is a text open and its opacity not 0?
# export 1
glabel subtitlesIsVisible
/* 02F4 */ lui    $gp, 0x0
/* 02F8 */ ori    $gp, $gp, 0x0
/* 02FC */ nop
/* 0300 */ lw     $v0, GOT_data($gp)
/* 0304 */ lw     $v0, %lo(data_34)($v0)
/* 0308 */ sltu   $t6, $zero, $v0
/* 030C */ beqz   $t6, .L324
/* 0310 */ or     $v0, $t6, $zero
/* 0314 */ lw     $v0, GOT_data($gp)
/* 0318 */ lw     $v0, %lo(data_40)($v0)
/* 031C */ sltu   $t7, $zero, $v0
/* 0320 */ or     $v0, $t7, $zero
.L324:
/* 0324 */ jr     $ra
/* 0328 */ nop

# Height above the lower edge and a second value.
# export 2
glabel subtitlesSetPosition
/* 032C */ lui    $gp, 0x0
/* 0330 */ ori    $gp, $gp, 0x0
/* 0334 */ nop
/* 0338 */ sw     $a0, 0x0($sp)
/* 033C */ andi   $t6, $a0, 0xFF
/* 0340 */ sw     $a1, 0x4($sp)
/* 0344 */ andi   $t7, $a1, 0xFF
/* 0348 */ or     $a1, $t7, $zero
/* 034C */ or     $a0, $t6, $zero
/* 0350 */ lw     $at, GOT_bss($gp)
/* 0354 */ sw     $a0, %lo(bss_790)($at)
/* 0358 */ lw     $at, GOT_bss($gp)
/* 035C */ sb     $a1, %lo(bss_7A2)($at)
/* 0360 */ jr     $ra
/* 0364 */ nop

# Loads a text and starts to show it, or goes on with it if it is the same.
# export 3
glabel subtitlesStart
/* 0368 */ lui    $gp, 0x0
/* 036C */ ori    $gp, $gp, 0x0
/* 0370 */ nop
/* 0374 */ addiu  $sp, $sp, -0x20
/* 0378 */ sw     $ra, 0x1C($sp)
/* 037C */ sw     $gp, 0x18($sp)
/* 0380 */ sw     $a0, 0x20($sp)
/* 0384 */ lw     $t6, GOT_data($gp)
/* 0388 */ lw     $t6, %lo(data_34)($t6)
/* 038C */ beqz   $t6, .L3EC
/* 0390 */ nop
/* 0394 */ lw     $t7, GOT_bss($gp)
/* 0398 */ lhu    $t8, 0x22($sp)
/* 039C */ lhu    $t7, %lo(bss_7B0)($t7)
/* 03A0 */ bne    $t7, $t8, .L3DC
/* 03A4 */ nop
/* 03A8 */ lw     $t9, GOT_bss($gp)
/* 03AC */ lui    $at, 0x4F80
/* 03B0 */ lw     $t9, %lo(bss_780)($t9)
/* 03B4 */ lhu    $t0, 0x268($t9)
/* 03B8 */ mtc1   $t0, $f4
/* 03BC */ bgez   $t0, .L3D0
/* 03C0 */ cvt.s.w $f6, $f4
/* 03C4 */ mtc1   $at, $f8
/* 03C8 */ nop
/* 03CC */ add.s  $f6, $f6, $f8
.L3D0:
/* 03D0 */ lw     $at, GOT_data($gp)
/* 03D4 */ b      .L438
/* 03D8 */ swc1   $f6, %lo(data_48)($at)
.L3DC:
/* 03DC */ lw     $t9, GOT_subtitlesStop($gp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x18($sp)
.L3EC:
/* 03EC */ lw     $at, GOT_data($gp)
/* 03F0 */ lw     $t3, GOT_gDLL_gametext($gp)
/* 03F4 */ addiu  $t1, $zero, 0x1
/* 03F8 */ sw     $t1, %lo(data_34)($at)
/* 03FC */ lw     $at, GOT_bss($gp)
/* 0400 */ lw     $t3, 0x0($t3)
/* 0404 */ addiu  $t2, $zero, -0xFF
/* 0408 */ sw     $t2, %lo(bss_7A8)($at)
/* 040C */ lw     $t4, 0x0($t3)
/* 0410 */ lhu    $a0, 0x22($sp)
/* 0414 */ lw     $t9, 0x14($t4)  # gDLL_gametext[4]
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $gp, 0x18($sp)
/* 0424 */ lhu    $t5, 0x22($sp)
/* 0428 */ lw     $at, GOT_bss($gp)
/* 042C */ sw     $v0, %lo(bss_7AC)($at)
/* 0430 */ lw     $at, GOT_bss($gp)
/* 0434 */ sh     $t5, %lo(bss_7B0)($at)
.L438:
/* 0438 */ lw     $ra, 0x1C($sp)
/* 043C */ addiu  $sp, $sp, 0x20
/* 0440 */ jr     $ra
/* 0444 */ nop

# Ends and frees the text.
# export 4
glabel subtitlesStop
/* 0448 */ lui    $gp, 0x0
/* 044C */ ori    $gp, $gp, 0x0
/* 0450 */ nop
/* 0454 */ addiu  $sp, $sp, -0x20
/* 0458 */ mtc1   $zero, $f0
/* 045C */ sw     $ra, 0x1C($sp)
/* 0460 */ sw     $gp, 0x18($sp)
/* 0464 */ lw     $at, GOT_data($gp)
/* 0468 */ lw     $a0, GOT_bss($gp)
/* 046C */ sw     $zero, %lo(data_44)($at)
/* 0470 */ lw     $at, GOT_data($gp)
/* 0474 */ lw     $a0, %lo(bss_7AC)($a0)
/* 0478 */ swc1   $f0, %lo(data_48)($at)
/* 047C */ lw     $at, GOT_data($gp)
/* 0480 */ swc1   $f0, %lo(data_4C)($at)
/* 0484 */ lw     $at, GOT_data($gp)
/* 0488 */ beqz   $a0, .L4A8
/* 048C */ sw     $zero, %lo(data_34)($at)
/* 0490 */ lw     $t9, GOT_mmFree($gp)
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lw     $gp, 0x18($sp)
/* 04A0 */ lw     $at, GOT_bss($gp)
/* 04A4 */ sw     $zero, %lo(bss_7AC)($at)
.L4A8:
/* 04A8 */ lw     $t6, GOT_bss($gp)
/* 04AC */ lw     $t6, %lo(bss_780)($t6)
/* 04B0 */ sw     $zero, 0x0($t6)
/* 04B4 */ lw     $ra, 0x1C($sp)
/* 04B8 */ jr     $ra
/* 04BC */ addiu  $sp, $sp, 0x20

# R button changes a setting while held.
# export 5
glabel subtitlesUpdate
/* 04C0 */ lui    $gp, 0x0
/* 04C4 */ ori    $gp, $gp, 0x0
/* 04C8 */ nop
/* 04CC */ addiu  $sp, $sp, -0x20
/* 04D0 */ sw     $ra, 0x1C($sp)
/* 04D4 */ sw     $gp, 0x18($sp)
/* 04D8 */ lw     $t6, GOT_data($gp)
/* 04DC */ lbu    $t6, %lo(data_54)($t6)
/* 04E0 */ bnez   $t6, .L530
/* 04E4 */ nop
/* 04E8 */ lw     $t9, GOT_joyGetButtons($gp)
/* 04EC */ or     $a0, $zero, $zero
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ andi   $t7, $v0, 0x10
/* 04FC */ beqz   $t7, .L568
/* 0500 */ lw     $gp, 0x18($sp)
/* 0504 */ lw     $t9, GOT_subtitlesSetOn($gp)
/* 0508 */ addiu  $a0, $zero, 0x1
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x18($sp)
/* 0518 */ addiu  $t8, $zero, 0x1
/* 051C */ lw     $at, GOT_bss($gp)
/* 0520 */ sb     $v0, %lo(bss_7B2)($at)
/* 0524 */ lw     $at, GOT_data($gp)
/* 0528 */ b      .L568
/* 052C */ sb     $t8, %lo(data_54)($at)
.L530:
/* 0530 */ lw     $t9, GOT_joyGetButtons($gp)
/* 0534 */ or     $a0, $zero, $zero
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ andi   $t9, $v0, 0x10
/* 0544 */ bnez   $t9, .L568
/* 0548 */ lw     $gp, 0x18($sp)
/* 054C */ lw     $t9, GOT_subtitlesSetOn($gp)
/* 0550 */ lw     $a0, GOT_bss($gp)
/* 0554 */ jalr   $t9
/* 0558 */ lbu    $a0, %lo(bss_7B2)($a0)
/* 055C */ lw     $gp, 0x18($sp)
/* 0560 */ lw     $at, GOT_data($gp)
/* 0564 */ sb     $zero, %lo(data_54)($at)
.L568:
/* 0568 */ lw     $ra, 0x1C($sp)
/* 056C */ addiu  $sp, $sp, 0x20
/* 0570 */ jr     $ra
/* 0574 */ nop

# Per frame: times, movement and drawing of the lines.
# export 6
glabel subtitlesDraw
/* 0578 */ lui    $gp, 0x0
/* 057C */ ori    $gp, $gp, 0x0
/* 0580 */ nop
/* 0584 */ addiu  $sp, $sp, -0x20
/* 0588 */ sw     $ra, 0x1C($sp)
/* 058C */ sw     $gp, 0x18($sp)
/* 0590 */ sw     $a0, 0x20($sp)
/* 0594 */ lw     $at, GOT_D_8008C958($gp)
/* 0598 */ lw     $t7, GOT_data($gp)
/* 059C */ lwc1   $f4, 0x0($at)
/* 05A0 */ lui    $at, 0x42C8
/* 05A4 */ mtc1   $at, $f6
/* 05A8 */ lui    $at, 0x41F0
/* 05AC */ mtc1   $at, $f10
/* 05B0 */ mul.s  $f8, $f4, $f6
/* 05B4 */ lw     $t7, %lo(data_38)($t7)
/* 05B8 */ div.s  $f16, $f8, $f10
/* 05BC */ trunc.w.s $f18, $f16
/* 05C0 */ mfc1   $v1, $f18
/* 05C4 */ beqz   $t7, .L5F4
/* 05C8 */ nop
/* 05CC */ lw     $v0, GOT_data($gp)
/* 05D0 */ addiu  $t1, $zero, 0x64
/* 05D4 */ addiu  $v0, $v0, %lo(data_40)
/* 05D8 */ lw     $t8, 0x0($v0)
/* 05DC */ addu   $t9, $t8, $v1
/* 05E0 */ slti   $at, $t9, 0x65
/* 05E4 */ bnez   $at, .L610
/* 05E8 */ sw     $t9, 0x0($v0)
/* 05EC */ b      .L610
/* 05F0 */ sw     $t1, 0x0($v0)
.L5F4:
/* 05F4 */ lw     $v0, GOT_data($gp)
/* 05F8 */ addiu  $v0, $v0, %lo(data_40)
/* 05FC */ lw     $t2, 0x0($v0)
/* 0600 */ subu   $t3, $t2, $v1
/* 0604 */ bgez   $t3, .L610
/* 0608 */ sw     $t3, 0x0($v0)
/* 060C */ sw     $zero, 0x0($v0)
.L610:
/* 0610 */ lw     $t9, GOT_text($gp)
/* 0614 */ addiu  $t9, $t9, %lo(subtitlesCalcPosition)
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x18($sp)
/* 0624 */ lw     $t5, GOT_data($gp)
/* 0628 */ lw     $t5, %lo(data_34)($t5)
/* 062C */ beql   $t5, $zero, .L8E8
/* 0630 */ lw     $ra, 0x1C($sp)
/* 0634 */ lw     $t9, GOT_viGetSize($gp)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x18($sp)
/* 0644 */ or     $t6, $v0, $zero
/* 0648 */ andi   $v1, $t6, 0xFFFF
/* 064C */ lw     $a1, GOT_bss($gp)
/* 0650 */ lw     $t7, GOT_bss($gp)
/* 0654 */ lw     $a2, GOT_bss($gp)
/* 0658 */ addiu  $a1, $a1, %lo(bss_7A0)
/* 065C */ sh     $t6, 0x0($a1)
/* 0660 */ lbu    $t7, %lo(bss_7A2)($t7)
/* 0664 */ lw     $a0, GOT_data($gp)
/* 0668 */ addiu  $a2, $a2, %lo(bss_79C)
/* 066C */ sll    $t8, $t7, 1
/* 0670 */ subu   $t9, $v1, $t8
/* 0674 */ subu   $t1, $v1, $t9
/* 0678 */ sw     $t9, 0x0($a2)
/* 067C */ mtc1   $zero, $f12
/* 0680 */ addiu  $a0, $a0, %lo(data_4C)
/* 0684 */ or     $t0, $t9, $zero
/* 0688 */ bgez   $t1, .L698
/* 068C */ sra    $t2, $t1, 1
/* 0690 */ addiu  $at, $t1, 0x1
/* 0694 */ sra    $t2, $at, 1
.L698:
/* 0698 */ lw     $at, GOT_bss($gp)
/* 069C */ sw     $t2, %lo(bss_798)($at)
/* 06A0 */ lwc1   $f4, 0x0($a0)
/* 06A4 */ c.le.s $f4, $f12
/* 06A8 */ nop
/* 06AC */ bc1f   .L780
/* 06B0 */ nop
/* 06B4 */ lw     $t9, GOT_text($gp)
/* 06B8 */ addiu  $t9, $t9, %lo(subtitlesNextPart)
/* 06BC */ jalr   $t9
/* 06C0 */ nop
/* 06C4 */ trunc.w.s $f6, $f0
/* 06C8 */ mtc1   $zero, $f12
/* 06CC */ lw     $gp, 0x18($sp)
/* 06D0 */ lui    $at, 0x4416
/* 06D4 */ mfc1   $t4, $f6
/* 06D8 */ lw     $a0, GOT_data($gp)
/* 06DC */ mtc1   $t4, $f8
/* 06E0 */ addiu  $a0, $a0, %lo(data_4C)
/* 06E4 */ cvt.s.w $f2, $f8
/* 06E8 */ c.eq.s $f12, $f2
/* 06EC */ nop
/* 06F0 */ bc1fl  .L710
/* 06F4 */ mtc1   $at, $f0
/* 06F8 */ lw     $t9, GOT_subtitlesStop($gp)
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ b      .L8E4
/* 0708 */ lw     $gp, 0x18($sp)
/* 070C */ mtc1   $at, $f0
.L710:
/* 0710 */ lwc1   $f18, 0x0($a0)
/* 0714 */ lw     $t6, GOT_bss($gp)
/* 0718 */ sub.s  $f10, $f2, $f0
/* 071C */ add.s  $f4, $f18, $f0
/* 0720 */ trunc.w.s $f16, $f10
/* 0724 */ swc1   $f4, 0x0($a0)
/* 0728 */ lw     $t6, %lo(bss_780)($t6)
/* 072C */ mfc1   $v0, $f16
/* 0730 */ lhu    $t7, 0x26A($t6)
/* 0734 */ andi   $t8, $t7, 0x1
/* 0738 */ beql   $t8, $zero, .L768
/* 073C */ mtc1   $v0, $f4
/* 0740 */ mtc1   $v0, $f6
/* 0744 */ lw     $at, GOT_data($gp)
/* 0748 */ addiu  $t9, $zero, 0x258
/* 074C */ cvt.s.w $f8, $f6
/* 0750 */ sw     $t9, %lo(data_44)($at)
/* 0754 */ sub.s  $f10, $f8, $f0
/* 0758 */ trunc.w.s $f16, $f10
/* 075C */ mfc1   $v0, $f16
/* 0760 */ nop
/* 0764 */ mtc1   $v0, $f4
.L768:
/* 0768 */ lw     $v1, GOT_data($gp)
/* 076C */ cvt.s.w $f6, $f4
/* 0770 */ addiu  $v1, $v1, %lo(data_48)
/* 0774 */ lwc1   $f18, 0x0($v1)
/* 0778 */ add.s  $f8, $f18, $f6
/* 077C */ swc1   $f8, 0x0($v1)
.L780:
/* 0780 */ lw     $t1, GOT_data($gp)
/* 0784 */ lw     $v1, GOT_data($gp)
/* 0788 */ lw     $t1, %lo(data_44)($t1)
/* 078C */ addiu  $v1, $v1, %lo(data_48)
/* 0790 */ mtc1   $t1, $f10
/* 0794 */ nop
/* 0798 */ cvt.s.w $f16, $f10
/* 079C */ c.lt.s $f12, $f16
/* 07A0 */ nop
/* 07A4 */ bc1fl  .L800
/* 07A8 */ lwc1   $f10, 0x0($v1)
/* 07AC */ lw     $t9, GOT_text($gp)
/* 07B0 */ addiu  $t9, $t9, %lo(subtitlesGetFrameTime)
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ lw     $gp, 0x18($sp)
/* 07C0 */ lw     $v0, GOT_data($gp)
/* 07C4 */ lw     $t9, GOT_text($gp)
/* 07C8 */ addiu  $v0, $v0, %lo(data_44)
/* 07CC */ lw     $t2, 0x0($v0)
/* 07D0 */ addiu  $t9, $t9, %lo(subtitlesFadeStart)
/* 07D4 */ mtc1   $t2, $f4
/* 07D8 */ nop
/* 07DC */ cvt.s.w $f18, $f4
/* 07E0 */ sub.s  $f6, $f18, $f0
/* 07E4 */ trunc.w.s $f8, $f6
/* 07E8 */ mfc1   $t4, $f8
/* 07EC */ jalr   $t9
/* 07F0 */ sw     $t4, 0x0($v0)
/* 07F4 */ b      .L8B8
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ lwc1   $f10, 0x0($v1)
.L800:
/* 0800 */ c.lt.s $f12, $f10
/* 0804 */ nop
/* 0808 */ bc1fl  .L870
/* 080C */ lwc1   $f18, 0x0($a0)
/* 0810 */ lw     $t9, GOT_text($gp)
/* 0814 */ addiu  $t9, $t9, %lo(subtitlesGetFrameTime)
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $gp, 0x18($sp)
/* 0824 */ addiu  $t5, $zero, 0xFF
/* 0828 */ addiu  $t6, $zero, 0x17
/* 082C */ lw     $v1, GOT_data($gp)
/* 0830 */ lw     $at, GOT_data($gp)
/* 0834 */ lw     $v0, GOT_bss($gp)
/* 0838 */ addiu  $v1, $v1, %lo(data_48)
/* 083C */ lwc1   $f16, 0x0($v1)
/* 0840 */ addiu  $v0, $v0, %lo(bss_78C)
/* 0844 */ addiu  $t7, $zero, 0xC7
/* 0848 */ sub.s  $f4, $f16, $f0
/* 084C */ swc1   $f4, 0x0($v1)
/* 0850 */ sw     $zero, %lo(data_3C)($at)
/* 0854 */ lw     $at, GOT_bss($gp)
/* 0858 */ sb     $t5, 0x0($v0)
/* 085C */ sb     $t6, 0x1($v0)
/* 0860 */ sb     $zero, 0x2($v0)
/* 0864 */ b      .L8B8
/* 0868 */ sb     $t7, %lo(bss_7A4)($at)
/* 086C */ lwc1   $f18, 0x0($a0)
.L870:
/* 0870 */ c.lt.s $f12, $f18
/* 0874 */ nop
/* 0878 */ bc1f   .L8B8
/* 087C */ nop
/* 0880 */ lw     $t9, GOT_text($gp)
/* 0884 */ addiu  $t9, $t9, %lo(subtitlesGetFrameTime)
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $gp, 0x18($sp)
/* 0894 */ lw     $a0, GOT_data($gp)
/* 0898 */ lw     $t9, GOT_text($gp)
/* 089C */ addiu  $a0, $a0, %lo(data_4C)
/* 08A0 */ lwc1   $f6, 0x0($a0)
/* 08A4 */ addiu  $t9, $t9, %lo(subtitlesFadeChange)
/* 08A8 */ sub.s  $f8, $f6, $f0
/* 08AC */ jalr   $t9
/* 08B0 */ swc1   $f8, 0x0($a0)
/* 08B4 */ lw     $gp, 0x18($sp)
.L8B8:
/* 08B8 */ lw     $t9, GOT_text($gp)
/* 08BC */ addiu  $t9, $t9, %lo(subtitlesAnimatePictures)
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x18($sp)
/* 08CC */ lw     $a0, 0x20($sp)
/* 08D0 */ lw     $t9, GOT_text($gp)
/* 08D4 */ addiu  $t9, $t9, %lo(subtitlesDrawWindow)
/* 08D8 */ jalr   $t9
/* 08DC */ nop
/* 08E0 */ lw     $gp, 0x18($sp)
.L8E4:
/* 08E4 */ lw     $ra, 0x1C($sp)
.L8E8:
/* 08E8 */ addiu  $sp, $sp, 0x20
/* 08EC */ jr     $ra
/* 08F0 */ nop

# Height on the screen from the screen size.
glabel subtitlesCalcPosition
/* 08F4 */ lui    $gp, 0x0
/* 08F8 */ ori    $gp, $gp, 0x0
/* 08FC */ nop
/* 0900 */ addiu  $sp, $sp, -0x20
/* 0904 */ sw     $ra, 0x1C($sp)
/* 0908 */ sw     $gp, 0x18($sp)
/* 090C */ lw     $t9, GOT_viGetSize($gp)
/* 0910 */ jalr   $t9
/* 0914 */ nop
/* 0918 */ lw     $gp, 0x18($sp)
/* 091C */ srl    $t6, $v0, 16
/* 0920 */ lw     $v1, GOT_bss($gp)
/* 0924 */ lw     $t8, GOT_bss($gp)
/* 0928 */ addiu  $v1, $v1, %lo(bss_794)
/* 092C */ sw     $t6, 0x0($v1)
/* 0930 */ lw     $t8, %lo(bss_790)($t8)
/* 0934 */ subu   $t9, $t6, $t8
/* 0938 */ addiu  $t0, $t9, -0x18
/* 093C */ sw     $t0, 0x0($v1)
/* 0940 */ lw     $ra, 0x1C($sp)
/* 0944 */ jr     $ra
/* 0948 */ addiu  $sp, $sp, 0x20

# Opacity of the three lines at the start of a text.
glabel subtitlesFadeStart
/* 094C */ lui    $gp, 0x0
/* 0950 */ ori    $gp, $gp, 0x0
/* 0954 */ nop
/* 0958 */ lw     $t6, GOT_data($gp)
/* 095C */ mtc1   $zero, $f6
/* 0960 */ lw     $at, GOT_data($gp)
/* 0964 */ lw     $t6, %lo(data_44)($t6)
/* 0968 */ addiu  $t3, $zero, 0xFF
/* 096C */ sw     $zero, %lo(data_3C)($at)
/* 0970 */ mtc1   $t6, $f4
/* 0974 */ lui    $at, 0x4416
/* 0978 */ addiu  $t4, $zero, 0x17
/* 097C */ cvt.s.w $f0, $f4
/* 0980 */ c.lt.s $f6, $f0
/* 0984 */ nop
/* 0988 */ bc1f   .LA80
/* 098C */ nop
/* 0990 */ mtc1   $at, $f12
/* 0994 */ lui    $at, 0x437F
/* 0998 */ mtc1   $at, $f8
/* 099C */ sub.s  $f2, $f12, $f0
/* 09A0 */ lui    $at, 0x41B8
/* 09A4 */ mtc1   $at, $f4
/* 09A8 */ lui    $at, 0x4347
/* 09AC */ mul.s  $f10, $f8, $f2
/* 09B0 */ addiu  $t2, $zero, 0x1
/* 09B4 */ lw     $v0, GOT_bss($gp)
/* 09B8 */ mul.s  $f6, $f4, $f2
/* 09BC */ addiu  $v0, $v0, %lo(bss_78C)
/* 09C0 */ sb     $zero, 0x2($v0)
/* 09C4 */ div.s  $f16, $f10, $f12
/* 09C8 */ div.s  $f8, $f6, $f12
/* 09CC */ trunc.w.s $f18, $f16
/* 09D0 */ mtc1   $at, $f16
/* 09D4 */ lui    $at, 0x4F00
/* 09D8 */ mfc1   $t8, $f18
/* 09DC */ nop
/* 09E0 */ sb     $t8, 0x0($v0)
/* 09E4 */ mul.s  $f18, $f16, $f2
/* 09E8 */ trunc.w.s $f10, $f8
/* 09EC */ mfc1   $t0, $f10
/* 09F0 */ div.s  $f4, $f18, $f12
/* 09F4 */ sb     $t0, 0x1($v0)
/* 09F8 */ cfc1   $t1, $31
/* 09FC */ ctc1   $t2, $31
/* 0A00 */ nop
/* 0A04 */ cvt.w.s $f6, $f4
/* 0A08 */ cfc1   $t2, $31
/* 0A0C */ nop
/* 0A10 */ andi   $t2, $t2, 0x78
/* 0A14 */ beql   $t2, $zero, .LA64
/* 0A18 */ mfc1   $t2, $f6
/* 0A1C */ mtc1   $at, $f6
/* 0A20 */ addiu  $t2, $zero, 0x1
/* 0A24 */ sub.s  $f6, $f4, $f6
/* 0A28 */ ctc1   $t2, $31
/* 0A2C */ nop
/* 0A30 */ cvt.w.s $f6, $f6
/* 0A34 */ cfc1   $t2, $31
/* 0A38 */ nop
/* 0A3C */ andi   $t2, $t2, 0x78
/* 0A40 */ bnez   $t2, .LA58
/* 0A44 */ nop
/* 0A48 */ mfc1   $t2, $f6
/* 0A4C */ lui    $at, 0x8000
/* 0A50 */ b      .LA70
/* 0A54 */ or     $t2, $t2, $at
.LA58:
/* 0A58 */ b      .LA70
/* 0A5C */ addiu  $t2, $zero, -0x1
/* 0A60 */ mfc1   $t2, $f6
.LA64:
/* 0A64 */ nop
/* 0A68 */ bltz   $t2, .LA58
/* 0A6C */ nop
.LA70:
/* 0A70 */ lw     $at, GOT_bss($gp)
/* 0A74 */ ctc1   $t1, $31
/* 0A78 */ jr     $ra
/* 0A7C */ sb     $t2, %lo(bss_7A4)($at)
.LA80:
/* 0A80 */ lw     $v0, GOT_bss($gp)
/* 0A84 */ lw     $at, GOT_bss($gp)
/* 0A88 */ addiu  $t5, $zero, 0xC7
/* 0A8C */ addiu  $v0, $v0, %lo(bss_78C)
/* 0A90 */ sb     $t3, 0x0($v0)
/* 0A94 */ sb     $t4, 0x1($v0)
/* 0A98 */ sb     $zero, 0x2($v0)
/* 0A9C */ sb     $t5, %lo(bss_7A4)($at)
/* 0AA0 */ jr     $ra
/* 0AA4 */ nop

# Opacity and movement at the change to the next line.
glabel subtitlesFadeChange
/* 0AA8 */ lui    $gp, 0x0
/* 0AAC */ ori    $gp, $gp, 0x0
/* 0AB0 */ nop
/* 0AB4 */ lw     $at, GOT_data($gp)
/* 0AB8 */ mtc1   $zero, $f4
/* 0ABC */ sw     $zero, %lo(data_3C)($at)
/* 0AC0 */ lw     $at, GOT_data($gp)
/* 0AC4 */ lwc1   $f0, %lo(data_4C)($at)
/* 0AC8 */ c.lt.s $f4, $f0
/* 0ACC */ nop
/* 0AD0 */ bc1f   .LC14
/* 0AD4 */ nop
/* 0AD8 */ lw     $t6, GOT_bss($gp)
/* 0ADC */ lui    $at, 0x4416
/* 0AE0 */ lw     $t6, %lo(bss_784)($t6)
/* 0AE4 */ lw     $t7, 0x0($t6)
/* 0AE8 */ bnel   $t7, $zero, .LB48
/* 0AEC */ mtc1   $at, $f12
/* 0AF0 */ lui    $at, 0x4416
/* 0AF4 */ mtc1   $at, $f12
/* 0AF8 */ lui    $at, 0x437F
/* 0AFC */ mtc1   $at, $f6
/* 0B00 */ lui    $at, 0x4347
/* 0B04 */ mtc1   $at, $f4
/* 0B08 */ mul.s  $f8, $f6, $f0
/* 0B0C */ lw     $v0, GOT_bss($gp)
/* 0B10 */ lw     $at, GOT_bss($gp)
/* 0B14 */ mul.s  $f6, $f4, $f0
/* 0B18 */ addiu  $v0, $v0, %lo(bss_78C)
/* 0B1C */ div.s  $f10, $f8, $f12
/* 0B20 */ div.s  $f8, $f6, $f12
/* 0B24 */ trunc.w.s $f18, $f10
/* 0B28 */ mfc1   $t9, $f18
/* 0B2C */ nop
/* 0B30 */ sb     $t9, 0x0($v0)
/* 0B34 */ trunc.w.s $f10, $f8
/* 0B38 */ mfc1   $t1, $f10
/* 0B3C */ jr     $ra
/* 0B40 */ sb     $t1, %lo(bss_7A4)($at)
/* 0B44 */ mtc1   $at, $f12
.LB48:
/* 0B48 */ lui    $at, 0x41B8
/* 0B4C */ mtc1   $at, $f14
/* 0B50 */ div.s  $f2, $f0, $f12
/* 0B54 */ lw     $at, GOT_ro($gp)
/* 0B58 */ lw     $v0, GOT_bss($gp)
/* 0B5C */ addiu  $t4, $zero, 0x17
/* 0B60 */ lwc1   $f16, %lo(ro_90)($at)
/* 0B64 */ addiu  $v0, $v0, %lo(bss_78C)
/* 0B68 */ addiu  $t6, $zero, 0x17
/* 0B6C */ lui    $at, 0x4368
/* 0B70 */ mul.s  $f18, $f14, $f2
/* 0B74 */ c.lt.s $f16, $f2
/* 0B78 */ trunc.w.s $f4, $f18
/* 0B7C */ mfc1   $t3, $f4
/* 0B80 */ nop
/* 0B84 */ subu   $t5, $t4, $t3
/* 0B88 */ bc1f   .LB98
/* 0B8C */ sb     $t5, 0x2($v0)
/* 0B90 */ b      .LBC0
/* 0B94 */ sb     $t6, 0x1($v0)
.LB98:
/* 0B98 */ sub.s  $f6, $f16, $f2
/* 0B9C */ mtc1   $at, $f8
/* 0BA0 */ nop
/* 0BA4 */ mul.s  $f10, $f6, $f8
/* 0BA8 */ div.s  $f18, $f10, $f16
/* 0BAC */ add.s  $f4, $f18, $f14
/* 0BB0 */ trunc.w.s $f6, $f4
/* 0BB4 */ mfc1   $t8, $f6
/* 0BB8 */ nop
/* 0BBC */ sb     $t8, 0x1($v0)
.LBC0:
/* 0BC0 */ lw     $at, GOT_ro($gp)
/* 0BC4 */ lwc1   $f0, %lo(ro_94)($at)
/* 0BC8 */ lui    $at, 0x437F
/* 0BCC */ c.lt.s $f0, $f2
/* 0BD0 */ nop
/* 0BD4 */ bc1fl  .LC04
/* 0BD8 */ sb     $zero, 0x0($v0)
/* 0BDC */ sub.s  $f8, $f2, $f0
/* 0BE0 */ mtc1   $at, $f10
/* 0BE4 */ nop
/* 0BE8 */ mul.s  $f18, $f8, $f10
/* 0BEC */ div.s  $f4, $f18, $f16
/* 0BF0 */ trunc.w.s $f6, $f4
/* 0BF4 */ mfc1   $t0, $f6
/* 0BF8 */ b      .LC04
/* 0BFC */ sb     $t0, 0x0($v0)
/* 0C00 */ sb     $zero, 0x0($v0)
.LC04:
/* 0C04 */ lw     $at, GOT_bss($gp)
/* 0C08 */ addiu  $t1, $zero, 0xC7
/* 0C0C */ jr     $ra
/* 0C10 */ sb     $t1, %lo(bss_7A4)($at)
.LC14:
/* 0C14 */ lw     $v0, GOT_bss($gp)
/* 0C18 */ lw     $t2, GOT_bss($gp)
/* 0C1C */ addiu  $t3, $zero, 0xC7
/* 0C20 */ addiu  $v0, $v0, %lo(bss_78C)
/* 0C24 */ sb     $zero, 0x0($v0)
/* 0C28 */ lw     $t2, %lo(bss_784)($t2)
/* 0C2C */ lw     $t4, 0x0($t2)
/* 0C30 */ bnez   $t4, .LC44
/* 0C34 */ nop
/* 0C38 */ lw     $at, GOT_bss($gp)
/* 0C3C */ jr     $ra
/* 0C40 */ sb     $zero, %lo(bss_7A4)($at)
.LC44:
/* 0C44 */ lw     $at, GOT_bss($gp)
/* 0C48 */ addiu  $t5, $zero, 0xFF
/* 0C4C */ addiu  $t6, $zero, 0x17
/* 0C50 */ sb     $t3, %lo(bss_7A4)($at)
/* 0C54 */ sb     $t5, 0x1($v0)
/* 0C58 */ sb     $t6, 0x2($v0)
/* 0C5C */ jr     $ra
/* 0C60 */ nop

# frame of the pictures inside the lines goes 0-3 and back, one step in 10 ticks
glabel subtitlesAnimatePictures
/* 0C64 */ lui    $gp, 0x0
/* 0C68 */ ori    $gp, $gp, 0x0
/* 0C6C */ nop
/* 0C70 */ lw     $at, GOT_data($gp)
/* 0C74 */ addiu  $a2, $zero, 0x8
/* 0C78 */ lwc1   $f0, %lo(data_60)($at)
/* 0C7C */ lw     $t6, GOT_data($gp)
/* 0C80 */ lw     $at, GOT_D_8008C958($gp)
/* 0C84 */ lb     $t6, %lo(data_5C)($t6)
/* 0C88 */ lwc1   $f4, 0x0($at)
/* 0C8C */ lui    $at, 0x4120
/* 0C90 */ beqz   $t6, .LCF4
/* 0C94 */ add.s  $f0, $f0, $f4
/* 0C98 */ lui    $at, 0x4120
/* 0C9C */ mtc1   $at, $f2
/* 0CA0 */ lw     $at, GOT_data($gp)
/* 0CA4 */ c.lt.s $f2, $f0
/* 0CA8 */ swc1   $f0, %lo(data_60)($at)
/* 0CAC */ bc1f   .LD44
/* 0CB0 */ nop
/* 0CB4 */ lw     $t7, GOT_data($gp)
/* 0CB8 */ lw     $at, GOT_data($gp)
/* 0CBC */ sub.s  $f0, $f0, $f2
/* 0CC0 */ lb     $t7, %lo(data_58)($t7)
/* 0CC4 */ addiu  $t8, $t7, 0x1
/* 0CC8 */ sb     $t8, %lo(data_58)($at)
/* 0CCC */ lw     $at, GOT_data($gp)
/* 0CD0 */ sll    $t9, $t8, 24
/* 0CD4 */ sra    $t0, $t9, 24
/* 0CD8 */ swc1   $f0, %lo(data_60)($at)
/* 0CDC */ addiu  $at, $zero, 0x3
/* 0CE0 */ bne    $t0, $at, .LD44
/* 0CE4 */ nop
/* 0CE8 */ lw     $at, GOT_data($gp)
/* 0CEC */ b      .LD44
/* 0CF0 */ sb     $zero, %lo(data_5C)($at)
.LCF4:
/* 0CF4 */ mtc1   $at, $f2
/* 0CF8 */ lw     $at, GOT_data($gp)
/* 0CFC */ c.lt.s $f2, $f0
/* 0D00 */ swc1   $f0, %lo(data_60)($at)
/* 0D04 */ bc1f   .LD44
/* 0D08 */ nop
/* 0D0C */ lw     $t1, GOT_data($gp)
/* 0D10 */ lw     $at, GOT_data($gp)
/* 0D14 */ sub.s  $f0, $f0, $f2
/* 0D18 */ lb     $t1, %lo(data_58)($t1)
/* 0D1C */ addiu  $t2, $t1, -0x1
/* 0D20 */ sb     $t2, %lo(data_58)($at)
/* 0D24 */ lw     $at, GOT_data($gp)
/* 0D28 */ sll    $t3, $t2, 24
/* 0D2C */ sra    $t4, $t3, 24
/* 0D30 */ bnez   $t4, .LD44
/* 0D34 */ swc1   $f0, %lo(data_60)($at)
/* 0D38 */ lw     $at, GOT_data($gp)
/* 0D3C */ addiu  $t5, $zero, 0x1
/* 0D40 */ sb     $t5, %lo(data_5C)($at)
.LD44:
/* 0D44 */ lw     $a1, GOT_data($gp)
/* 0D48 */ lw     $v1, GOT_bss($gp)
/* 0D4C */ lw     $a3, GOT_bss($gp)
/* 0D50 */ lb     $a1, %lo(data_58)($a1)
/* 0D54 */ addiu  $v1, $v1, %lo(bss_38)
/* 0D58 */ addiu  $a3, $a3, %lo(bss_77C)
/* 0D5C */ sll    $t6, $a1, 8
/* 0D60 */ or     $a1, $t6, $zero
/* 0D64 */ or     $v0, $zero, $zero
.LD68:
/* 0D68 */ or     $a0, $v1, $zero
.LD6C:
/* 0D6C */ addiu  $v0, $v0, 0x4
/* 0D70 */ sw     $a1, 0xE4($a0)
/* 0D74 */ sw     $a1, 0xFC($a0)
/* 0D78 */ sw     $a1, 0x114($a0)
/* 0D7C */ addiu  $a0, $a0, 0x60
/* 0D80 */ bne    $v0, $a2, .LD6C
/* 0D84 */ sw     $a1, 0x6C($a0)
/* 0D88 */ addiu  $v1, $v1, 0x26C
/* 0D8C */ bnel   $v1, $a3, .LD68
/* 0D90 */ or     $v0, $zero, $zero
/* 0D94 */ jr     $ra
/* 0D98 */ nop

# Sets font and window and draws the three parts of the text.
glabel subtitlesDrawWindow
/* 0D9C */ lui    $gp, 0x0
/* 0DA0 */ ori    $gp, $gp, 0x0
/* 0DA4 */ nop
/* 0DA8 */ addiu  $sp, $sp, -0x70
/* 0DAC */ sw     $s7, 0x40($sp)
/* 0DB0 */ or     $s7, $a0, $zero
/* 0DB4 */ sw     $ra, 0x4C($sp)
/* 0DB8 */ sw     $fp, 0x48($sp)
/* 0DBC */ sw     $gp, 0x44($sp)
/* 0DC0 */ sw     $s6, 0x3C($sp)
/* 0DC4 */ sw     $s5, 0x38($sp)
/* 0DC8 */ sw     $s4, 0x34($sp)
/* 0DCC */ sw     $s3, 0x30($sp)
/* 0DD0 */ sw     $s2, 0x2C($sp)
/* 0DD4 */ sw     $s1, 0x28($sp)
/* 0DD8 */ sw     $s0, 0x24($sp)
/* 0DDC */ lw     $t6, GOT_data($gp)
/* 0DE0 */ sw     $zero, 0x6C($sp)
/* 0DE4 */ lw     $t6, %lo(data_40)($t6)
/* 0DE8 */ beql   $t6, $zero, .L109C
/* 0DEC */ lw     $ra, 0x4C($sp)
/* 0DF0 */ lw     $t9, GOT_fontSetWindowFont($gp)
/* 0DF4 */ lw     $a0, GOT_bss($gp)
/* 0DF8 */ lw     $a1, GOT_bss($gp)
/* 0DFC */ lw     $a0, %lo(bss_4)($a0)
/* 0E00 */ jalr   $t9
/* 0E04 */ lw     $a1, %lo(bss_0)($a1)
/* 0E08 */ lw     $gp, 0x44($sp)
/* 0E0C */ lw     $a1, GOT_bss($gp)
/* 0E10 */ lw     $t7, GOT_data($gp)
/* 0E14 */ lw     $s1, GOT_bss($gp)
/* 0E18 */ lw     $a1, %lo(bss_794)($a1)
/* 0E1C */ lw     $t7, %lo(data_3C)($t7)
/* 0E20 */ lw     $fp, GOT_bss($gp)
/* 0E24 */ lw     $v1, GOT_bss($gp)
/* 0E28 */ lw     $a0, GOT_bss($gp)
/* 0E2C */ addu   $a2, $a1, $t7
/* 0E30 */ addiu  $s1, $s1, %lo(bss_C)
/* 0E34 */ addiu  $fp, $fp, %lo(bss_8)
/* 0E38 */ sw     $a2, 0x0($fp)
/* 0E3C */ sw     $a2, 0x0($s1)
/* 0E40 */ addiu  $v1, $v1, %lo(bss_780)
/* 0E44 */ addiu  $a0, $a0, %lo(bss_78C)
/* 0E48 */ lw     $v0, 0x0($v1)
.LE4C:
/* 0E4C */ addiu  $v1, $v1, 0x4
/* 0E50 */ sltu   $at, $v1, $a0
/* 0E54 */ lw     $t9, 0x0($v0)
/* 0E58 */ beql   $t9, $zero, .LE70
/* 0E5C */ lw     $t2, 0x20($v0)
/* 0E60 */ lw     $t0, 0x0($s1)
/* 0E64 */ addiu  $t1, $t0, 0xC
/* 0E68 */ sw     $t1, 0x0($s1)
/* 0E6C */ lw     $t2, 0x20($v0)
.LE70:
/* 0E70 */ beqz   $t2, .LE84
/* 0E74 */ nop
/* 0E78 */ lw     $t3, 0x0($s1)
/* 0E7C */ addiu  $t4, $t3, 0xC
/* 0E80 */ sw     $t4, 0x0($s1)
.LE84:
/* 0E84 */ bnel   $at, $zero, .LE4C
/* 0E88 */ lw     $v0, 0x0($v1)
/* 0E8C */ slt    $at, $a2, $a1
/* 0E90 */ beql   $at, $zero, .LEA0
/* 0E94 */ lw     $t5, 0x0($s1)
/* 0E98 */ sw     $a1, 0x0($fp)
/* 0E9C */ lw     $t5, 0x0($s1)
.LEA0:
/* 0EA0 */ addiu  $v0, $a1, 0x18
/* 0EA4 */ slt    $at, $v0, $t5
/* 0EA8 */ beqz   $at, .LEB4
/* 0EAC */ nop
/* 0EB0 */ sw     $v0, 0x0($s1)
.LEB4:
/* 0EB4 */ lw     $t9, GOT_camGetBarHeight($gp)
/* 0EB8 */ jalr   $t9
/* 0EBC */ nop
/* 0EC0 */ bnez   $v0, .L1034
/* 0EC4 */ lw     $gp, 0x44($sp)
/* 0EC8 */ lw     $s2, GOT_bss($gp)
/* 0ECC */ lui    $at, 0x4080
/* 0ED0 */ mtc1   $at, $f0
/* 0ED4 */ addiu  $s2, $s2, %lo(bss_7A0)
/* 0ED8 */ lw     $v1, 0x0($s7)
/* 0EDC */ lui    $at, 0xED00
/* 0EE0 */ addiu  $s5, $zero, 0x64
/* 0EE4 */ addiu  $t6, $v1, 0x8
/* 0EE8 */ sw     $t6, 0x0($s7)
/* 0EEC */ lw     $t7, 0x0($fp)
/* 0EF0 */ or     $v0, $v1, $zero
/* 0EF4 */ addiu  $t8, $t7, -0x2
/* 0EF8 */ mtc1   $t8, $f4
/* 0EFC */ nop
/* 0F00 */ cvt.s.w $f6, $f4
/* 0F04 */ mul.s  $f8, $f6, $f0
/* 0F08 */ trunc.w.s $f10, $f8
/* 0F0C */ mfc1   $t0, $f10
/* 0F10 */ nop
/* 0F14 */ andi   $t1, $t0, 0xFFF
/* 0F18 */ or     $t2, $t1, $at
/* 0F1C */ sw     $t2, 0x0($v1)
/* 0F20 */ lhu    $t3, 0x0($s2)
/* 0F24 */ lw     $t9, 0x0($s1)
/* 0F28 */ addiu  $t4, $t3, -0x1
/* 0F2C */ mtc1   $t4, $f16
/* 0F30 */ addiu  $t0, $t9, 0x2
/* 0F34 */ mtc1   $t0, $f8
/* 0F38 */ cvt.s.w $f18, $f16
/* 0F3C */ cvt.s.w $f10, $f8
/* 0F40 */ mul.s  $f4, $f18, $f0
/* 0F44 */ nop
/* 0F48 */ mul.s  $f16, $f10, $f0
/* 0F4C */ trunc.w.s $f6, $f4
/* 0F50 */ trunc.w.s $f18, $f16
/* 0F54 */ mfc1   $t6, $f6
/* 0F58 */ mfc1   $t2, $f18
/* 0F5C */ andi   $t7, $t6, 0xFFF
/* 0F60 */ sll    $t8, $t7, 12
/* 0F64 */ andi   $t3, $t2, 0xFFF
/* 0F68 */ or     $t4, $t8, $t3
/* 0F6C */ sw     $t4, 0x4($v1)
/* 0F70 */ lhu    $t5, 0x0($s2)
/* 0F74 */ or     $s0, $zero, $zero
/* 0F78 */ blez   $t5, .L1034
/* 0F7C */ nop
/* 0F80 */ lw     $s6, GOT_bss($gp)
/* 0F84 */ lw     $s4, GOT_bss($gp)
/* 0F88 */ lw     $s3, GOT_bss($gp)
/* 0F8C */ addiu  $s6, $s6, %lo(bss_7A3)
/* 0F90 */ addiu  $s4, $s4, %lo(bss_7A4)
/* 0F94 */ addiu  $s3, $s3, %lo(bss_10)
.LF98:
/* 0F98 */ lw     $t1, GOT_data($gp)
/* 0F9C */ lbu    $t0, 0x0($s4)
/* 0FA0 */ addiu  $t9, $zero, 0x7F
/* 0FA4 */ lw     $t1, %lo(data_40)($t1)
/* 0FA8 */ sw     $t9, 0x18($sp)
/* 0FAC */ lw     $t9, GOT_texDrawRects($gp)
/* 0FB0 */ multu  $t0, $t1
/* 0FB4 */ addiu  $t6, $zero, 0x7F
/* 0FB8 */ addiu  $t7, $zero, 0x7F
/* 0FBC */ sw     $t7, 0x14($sp)
/* 0FC0 */ sw     $t6, 0x10($sp)
/* 0FC4 */ or     $a0, $s7, $zero
/* 0FC8 */ or     $a1, $s3, $zero
/* 0FCC */ or     $a2, $s0, $zero
/* 0FD0 */ lw     $a3, 0x0($fp)
/* 0FD4 */ mflo   $t2
/* 0FD8 */ nop
/* 0FDC */ nop
/* 0FE0 */ div    $zero, $t2, $s5
/* 0FE4 */ mflo   $t8
/* 0FE8 */ sw     $t8, 0x1C($sp)
/* 0FEC */ bnez   $s5, .LFF8
/* 0FF0 */ nop
/* 0FF4 */ break  7
.LFF8:
/* 0FF8 */ addiu  $at, $zero, -0x1
/* 0FFC */ bne    $s5, $at, .L1010
/* 1000 */ lui    $at, 0x8000
/* 1004 */ bne    $t2, $at, .L1010
/* 1008 */ nop
/* 100C */ break  6
.L1010:
/* 1010 */ jalr   $t9
/* 1014 */ nop
/* 1018 */ lbu    $t3, 0x0($s6)
/* 101C */ lhu    $t4, 0x0($s2)
/* 1020 */ lw     $gp, 0x44($sp)
/* 1024 */ addu   $s0, $s0, $t3
/* 1028 */ slt    $at, $s0, $t4
/* 102C */ bnez   $at, .LF98
/* 1030 */ nop
.L1034:
/* 1034 */ lw     $a1, GOT_bss($gp)
/* 1038 */ lw     $t5, GOT_bss($gp)
/* 103C */ lw     $t9, GOT_fontSetWindowCoords($gp)
/* 1040 */ lw     $a0, GOT_bss($gp)
/* 1044 */ lw     $t6, 0x0($s1)
/* 1048 */ lw     $a1, %lo(bss_798)($a1)
/* 104C */ lw     $t5, %lo(bss_79C)($t5)
/* 1050 */ lw     $a2, 0x0($fp)
/* 1054 */ or     $s0, $zero, $zero
/* 1058 */ lw     $a0, %lo(bss_4)($a0)
/* 105C */ sw     $t6, 0x10($sp)
/* 1060 */ jalr   $t9
/* 1064 */ addu   $a3, $a1, $t5
/* 1068 */ lw     $gp, 0x44($sp)
/* 106C */ addiu  $s2, $zero, 0x3
/* 1070 */ addiu  $s1, $sp, 0x6C
.L1074:
/* 1074 */ lw     $t9, GOT_text($gp)
/* 1078 */ or     $a0, $s1, $zero
/* 107C */ andi   $a1, $s0, 0xFF
/* 1080 */ addiu  $t9, $t9, %lo(subtitlesDrawPart)
/* 1084 */ jalr   $t9
/* 1088 */ or     $a2, $s7, $zero
/* 108C */ addiu  $s0, $s0, 0x1
/* 1090 */ bne    $s0, $s2, .L1074
/* 1094 */ lw     $gp, 0x44($sp)
/* 1098 */ lw     $ra, 0x4C($sp)
.L109C:
/* 109C */ lw     $s0, 0x24($sp)
/* 10A0 */ lw     $s1, 0x28($sp)
/* 10A4 */ lw     $s2, 0x2C($sp)
/* 10A8 */ lw     $s3, 0x30($sp)
/* 10AC */ lw     $s4, 0x34($sp)
/* 10B0 */ lw     $s5, 0x38($sp)
/* 10B4 */ lw     $s6, 0x3C($sp)
/* 10B8 */ lw     $s7, 0x40($sp)
/* 10BC */ lw     $fp, 0x48($sp)
/* 10C0 */ jr     $ra
/* 10C4 */ addiu  $sp, $sp, 0x70

# Draws up to two lines of a part.
glabel subtitlesDrawPart
/* 10C8 */ lui    $gp, 0x0
/* 10CC */ ori    $gp, $gp, 0x0
/* 10D0 */ nop
/* 10D4 */ addiu  $sp, $sp, -0x20
/* 10D8 */ sw     $s0, 0x14($sp)
/* 10DC */ or     $s0, $a0, $zero
/* 10E0 */ sw     $ra, 0x1C($sp)
/* 10E4 */ sw     $gp, 0x18($sp)
/* 10E8 */ sw     $a1, 0x24($sp)
/* 10EC */ sw     $a2, 0x28($sp)
/* 10F0 */ lw     $t9, GOT_text($gp)
/* 10F4 */ sw     $zero, 0x0($s0)
/* 10F8 */ lw     $a3, 0x28($sp)
/* 10FC */ addiu  $t9, $t9, %lo(subtitlesDrawLine)
/* 1100 */ lbu    $a1, 0x27($sp)
/* 1104 */ or     $a0, $zero, $zero
/* 1108 */ jalr   $t9
/* 110C */ or     $a2, $zero, $zero
/* 1110 */ beqz   $v0, .L1150
/* 1114 */ lw     $gp, 0x18($sp)
/* 1118 */ lw     $t6, 0x0($s0)
/* 111C */ lw     $t9, GOT_text($gp)
/* 1120 */ addiu  $a2, $zero, 0x1
/* 1124 */ addiu  $a0, $t6, 0x1
/* 1128 */ sw     $a0, 0x0($s0)
/* 112C */ addiu  $t9, $t9, %lo(subtitlesDrawLine)
/* 1130 */ lw     $a3, 0x28($sp)
/* 1134 */ jalr   $t9
/* 1138 */ lbu    $a1, 0x27($sp)
/* 113C */ beqz   $v0, .L1150
/* 1140 */ lw     $gp, 0x18($sp)
/* 1144 */ lw     $t8, 0x0($s0)
/* 1148 */ addiu  $t9, $t8, 0x1
/* 114C */ sw     $t9, 0x0($s0)
.L1150:
/* 1150 */ lw     $ra, 0x1C($sp)
/* 1154 */ lw     $s0, 0x14($sp)
/* 1158 */ addiu  $sp, $sp, 0x20
/* 115C */ jr     $ra
/* 1160 */ nop

# Draws the words, colours and pictures of a line.
glabel subtitlesDrawLine
/* 1164 */ lui    $gp, 0x0
/* 1168 */ ori    $gp, $gp, 0x0
/* 116C */ nop
/* 1170 */ addiu  $sp, $sp, -0xA0
/* 1174 */ sw     $s1, 0x30($sp)
/* 1178 */ andi   $s1, $a2, 0xFF
/* 117C */ sw     $ra, 0x54($sp)
/* 1180 */ sw     $fp, 0x50($sp)
/* 1184 */ sw     $gp, 0x4C($sp)
/* 1188 */ sw     $s7, 0x48($sp)
/* 118C */ sw     $s6, 0x44($sp)
/* 1190 */ sw     $s5, 0x40($sp)
/* 1194 */ sw     $s4, 0x3C($sp)
/* 1198 */ sw     $s3, 0x38($sp)
/* 119C */ sw     $s2, 0x34($sp)
/* 11A0 */ sw     $s0, 0x2C($sp)
/* 11A4 */ sdc1   $f20, 0x20($sp)
/* 11A8 */ sw     $a0, 0xA0($sp)
/* 11AC */ sw     $a1, 0xA4($sp)
/* 11B0 */ sw     $a2, 0xA8($sp)
/* 11B4 */ sw     $a3, 0xAC($sp)
/* 11B8 */ lbu    $t6, 0xA7($sp)
/* 11BC */ lw     $t8, GOT_bss($gp)
/* 11C0 */ sll    $t5, $s1, 5
/* 11C4 */ sll    $t7, $t6, 2
/* 11C8 */ addiu  $t8, $t8, %lo(bss_780)
/* 11CC */ addu   $s2, $t7, $t8
/* 11D0 */ lw     $t9, 0x0($s2)
/* 11D4 */ or     $fp, $zero, $zero
/* 11D8 */ or     $s4, $zero, $zero
/* 11DC */ addu   $t6, $t9, $t5
/* 11E0 */ lw     $t7, 0x0($t6)
/* 11E4 */ or     $v0, $zero, $zero
/* 11E8 */ beqz   $t7, .L166C
/* 11EC */ nop
/* 11F0 */ lw     $s3, GOT_bss($gp)
/* 11F4 */ lui    $at, 0x4080
/* 11F8 */ mtc1   $at, $f20
/* 11FC */ addiu  $s3, $s3, %lo(bss_4)
.L1200:
/* 1200 */ lw     $v0, 0x0($s2)
/* 1204 */ sll    $t8, $s1, 5
/* 1208 */ lbu    $t7, 0xA7($sp)
/* 120C */ addu   $t9, $v0, $t8
/* 1210 */ addu   $s0, $t9, $s4
/* 1214 */ lw     $t5, 0x0($s0)
/* 1218 */ addiu  $at, $zero, 0xFF
/* 121C */ sll    $t0, $fp, 1
/* 1220 */ beqz   $t5, .L164C
/* 1224 */ sll    $t3, $s1, 1
/* 1228 */ lw     $t8, GOT_bss($gp)
/* 122C */ lbu    $t6, 0x43($s0)
/* 1230 */ addu   $v1, $v0, $t3
/* 1234 */ addiu  $t8, $t8, %lo(bss_78C)
/* 1238 */ addu   $t9, $t7, $t8
/* 123C */ lbu    $t5, 0x0($t9)
/* 1240 */ sll    $t8, $s1, 4
/* 1244 */ addu   $t9, $v0, $t8
/* 1248 */ multu  $t6, $t5
/* 124C */ addu   $t6, $t9, $t0
/* 1250 */ lhu    $t5, 0xA0($t6)
/* 1254 */ lhu    $t7, 0xC0($v1)
/* 1258 */ lw     $t4, 0xA0($sp)
/* 125C */ lhu    $t6, 0xC4($v1)
/* 1260 */ addu   $t1, $t5, $t7
/* 1264 */ lw     $t5, GOT_data($gp)
/* 1268 */ sll    $t9, $t4, 2
/* 126C */ subu   $t9, $t9, $t4
/* 1270 */ mflo   $s5
/* 1274 */ lw     $t5, %lo(data_3C)($t5)
/* 1278 */ sll    $t9, $t9, 2
/* 127C */ div    $zero, $s5, $at
/* 1280 */ addu   $t7, $t6, $t5
/* 1284 */ addu   $t2, $t7, $t9
/* 1288 */ or     $t4, $t9, $zero
/* 128C */ sll    $t9, $fp, 2
/* 1290 */ subu   $t9, $t9, $fp
/* 1294 */ sll    $t9, $t9, 3
/* 1298 */ sw     $t9, 0x5C($sp)
/* 129C */ lw     $t9, GOT_fontSetWindowCursor($gp)
/* 12A0 */ mflo   $s5
/* 12A4 */ andi   $a1, $t1, 0xFFFF
/* 12A8 */ andi   $a2, $t2, 0xFFFF
/* 12AC */ or     $s7, $a2, $zero
/* 12B0 */ or     $s6, $a1, $zero
/* 12B4 */ sw     $t4, 0x68($sp)
/* 12B8 */ sw     $t3, 0x6C($sp)
/* 12BC */ sw     $t0, 0x70($sp)
/* 12C0 */ lw     $a0, 0x0($s3)
/* 12C4 */ jalr   $t9
/* 12C8 */ or     $a3, $zero, $zero
/* 12CC */ lw     $gp, 0x4C($sp)
/* 12D0 */ lw     $t6, 0x0($s2)
/* 12D4 */ sll    $t5, $s1, 5
/* 12D8 */ lw     $t9, GOT_data($gp)
/* 12DC */ addu   $t7, $t6, $t5
/* 12E0 */ addiu  $at, $zero, 0x64
/* 12E4 */ lw     $t9, %lo(data_40)($t9)
/* 12E8 */ addu   $s0, $t7, $s4
/* 12EC */ lbu    $a1, 0x40($s0)
/* 12F0 */ multu  $s5, $t9
/* 12F4 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 12F8 */ lbu    $a2, 0x41($s0)
/* 12FC */ lbu    $a3, 0x42($s0)
/* 1300 */ addiu  $t8, $zero, 0xFF
/* 1304 */ sw     $t8, 0x10($sp)
/* 1308 */ lw     $a0, 0x0($s3)
/* 130C */ mflo   $t6
/* 1310 */ nop
/* 1314 */ nop
/* 1318 */ div    $zero, $t6, $at
/* 131C */ mflo   $t5
/* 1320 */ sw     $t5, 0x14($sp)
/* 1324 */ jalr   $t9
/* 1328 */ nop
/* 132C */ lw     $t7, 0x0($s2)
/* 1330 */ lw     $gp, 0x4C($sp)
/* 1334 */ sll    $t8, $s1, 5
/* 1338 */ addu   $t9, $t7, $t8
/* 133C */ addu   $t6, $t9, $s4
/* 1340 */ lw     $t9, GOT_fontDrawText($gp)
/* 1344 */ lw     $a2, 0x0($t6)
/* 1348 */ lw     $a0, 0xAC($sp)
/* 134C */ lw     $a1, 0x0($s3)
/* 1350 */ jalr   $t9
/* 1354 */ or     $a3, $zero, $zero
/* 1358 */ lw     $gp, 0x4C($sp)
/* 135C */ addiu  $at, $zero, 0x1
/* 1360 */ lw     $t5, GOT_data($gp)
/* 1364 */ lbu    $t5, %lo(data_50)($t5)
/* 1368 */ bnel   $t5, $at, .L148C
/* 136C */ lw     $v0, 0x0($s2)
/* 1370 */ lw     $t9, GOT_mathRnd($gp)
/* 1374 */ addiu  $a0, $zero, -0x2
/* 1378 */ addiu  $a1, $zero, 0x2
/* 137C */ jalr   $t9
/* 1380 */ nop
/* 1384 */ lw     $gp, 0x4C($sp)
/* 1388 */ or     $s0, $v0, $zero
/* 138C */ addiu  $a0, $zero, -0x2
/* 1390 */ lw     $t9, GOT_mathRnd($gp)
/* 1394 */ addiu  $a1, $zero, 0x2
/* 1398 */ jalr   $t9
/* 139C */ nop
/* 13A0 */ lw     $gp, 0x4C($sp)
/* 13A4 */ lw     $a0, 0x0($s3)
/* 13A8 */ addu   $a1, $s0, $s6
/* 13AC */ lw     $t9, GOT_fontSetWindowCursor($gp)
/* 13B0 */ addu   $a2, $v0, $s7
/* 13B4 */ or     $a3, $zero, $zero
/* 13B8 */ jalr   $t9
/* 13BC */ nop
/* 13C0 */ lw     $gp, 0x4C($sp)
/* 13C4 */ addiu  $a0, $zero, 0xA
/* 13C8 */ addiu  $a1, $zero, 0x32
/* 13CC */ lw     $t9, GOT_mathRnd($gp)
/* 13D0 */ jalr   $t9
/* 13D4 */ nop
/* 13D8 */ lw     $gp, 0x4C($sp)
/* 13DC */ lw     $t9, 0x0($s2)
/* 13E0 */ sll    $t6, $s1, 5
/* 13E4 */ lw     $t7, GOT_data($gp)
/* 13E8 */ addu   $t5, $t9, $t6
/* 13EC */ addu   $s0, $t5, $s4
/* 13F0 */ lw     $t7, %lo(data_40)($t7)
/* 13F4 */ lw     $t9, GOT_fontSetWindowTextColour($gp)
/* 13F8 */ lbu    $a1, 0x40($s0)
/* 13FC */ multu  $s5, $t7
/* 1400 */ addiu  $t7, $zero, 0xFF
/* 1404 */ lbu    $a2, 0x41($s0)
/* 1408 */ lbu    $a3, 0x42($s0)
/* 140C */ sw     $t7, 0x10($sp)
/* 1410 */ lw     $a0, 0x0($s3)
/* 1414 */ mflo   $t8
/* 1418 */ nop
/* 141C */ nop
/* 1420 */ div    $zero, $t8, $v0
/* 1424 */ mflo   $v1
/* 1428 */ sw     $v1, 0x14($sp)
/* 142C */ bnez   $v0, .L1438
/* 1430 */ nop
/* 1434 */ break  7
.L1438:
/* 1438 */ addiu  $at, $zero, -0x1
/* 143C */ bne    $v0, $at, .L1450
/* 1440 */ lui    $at, 0x8000
/* 1444 */ bne    $t8, $at, .L1450
/* 1448 */ nop
/* 144C */ break  6
.L1450:
/* 1450 */ jalr   $t9
/* 1454 */ nop
/* 1458 */ lw     $t8, 0x0($s2)
/* 145C */ lw     $gp, 0x4C($sp)
/* 1460 */ sll    $t9, $s1, 5
/* 1464 */ addu   $t6, $t8, $t9
/* 1468 */ lw     $t9, GOT_fontDrawText($gp)
/* 146C */ addu   $t5, $t6, $s4
/* 1470 */ lw     $a2, 0x0($t5)
/* 1474 */ lw     $a0, 0xAC($sp)
/* 1478 */ lw     $a1, 0x0($s3)
/* 147C */ jalr   $t9
/* 1480 */ or     $a3, $zero, $zero
/* 1484 */ lw     $gp, 0x4C($sp)
/* 1488 */ lw     $v0, 0x0($s2)
.L148C:
/* 148C */ sll    $t7, $s1, 2
/* 1490 */ lw     $t9, 0x5C($sp)
/* 1494 */ subu   $t7, $t7, $s1
/* 1498 */ sll    $t7, $t7, 6
/* 149C */ addu   $t8, $v0, $t7
/* 14A0 */ addu   $t6, $t8, $t9
/* 14A4 */ lw     $t5, 0xC8($t6)
/* 14A8 */ sll    $t7, $s1, 4
/* 14AC */ lw     $a0, 0xAC($sp)
/* 14B0 */ beqz   $t5, .L1654
/* 14B4 */ addu   $t8, $v0, $t7
/* 14B8 */ lw     $t9, 0x70($sp)
/* 14BC */ lw     $t7, 0x6C($sp)
/* 14C0 */ lw     $t3, GOT_bss($gp)
/* 14C4 */ addu   $t6, $t8, $t9
/* 14C8 */ addu   $t8, $v0, $t7
/* 14CC */ lhu    $t9, 0xC0($t8)
/* 14D0 */ lhu    $t5, 0x248($t6)
/* 14D4 */ lw     $t4, GOT_bss($gp)
/* 14D8 */ addiu  $t3, $t3, %lo(bss_798)
/* 14DC */ addu   $t6, $t5, $t9
/* 14E0 */ lw     $t7, 0x0($t3)
/* 14E4 */ lw     $t9, GOT_data($gp)
/* 14E8 */ addiu  $t4, $t4, %lo(bss_8)
/* 14EC */ lw     $t5, 0x0($t4)
/* 14F0 */ lw     $t9, %lo(data_3C)($t9)
/* 14F4 */ addu   $t1, $t6, $t7
/* 14F8 */ lw     $t7, 0x68($sp)
/* 14FC */ andi   $t8, $t1, 0xFFFF
/* 1500 */ addu   $t6, $t5, $t9
/* 1504 */ or     $t1, $t8, $zero
/* 1508 */ addu   $t2, $t6, $t7
/* 150C */ andi   $t8, $t2, 0xFFFF
/* 1510 */ or     $t2, $t8, $zero
/* 1514 */ lw     $t0, 0x0($a0)
/* 1518 */ lui    $at, 0xED00
/* 151C */ addiu  $t5, $t0, 0x8
/* 1520 */ sw     $t5, 0x0($a0)
/* 1524 */ lw     $t9, 0x0($t3)
/* 1528 */ lw     $t6, 0x0($t4)
/* 152C */ mtc1   $t9, $f4
/* 1530 */ mtc1   $t6, $f16
/* 1534 */ cvt.s.w $f6, $f4
/* 1538 */ cvt.s.w $f18, $f16
/* 153C */ mul.s  $f8, $f6, $f20
/* 1540 */ trunc.w.s $f10, $f8
/* 1544 */ mul.s  $f4, $f18, $f20
/* 1548 */ mfc1   $t7, $f10
/* 154C */ nop
/* 1550 */ andi   $t8, $t7, 0xFFF
/* 1554 */ trunc.w.s $f6, $f4
/* 1558 */ sll    $t5, $t8, 12
/* 155C */ or     $t9, $t5, $at
/* 1560 */ mfc1   $t8, $f6
/* 1564 */ nop
/* 1568 */ andi   $t5, $t8, 0xFFF
/* 156C */ lw     $t8, GOT_bss($gp)
/* 1570 */ or     $t6, $t9, $t5
/* 1574 */ sw     $t6, 0x0($t0)
/* 1578 */ lw     $t7, 0x0($t3)
/* 157C */ lw     $t8, %lo(bss_79C)($t8)
/* 1580 */ addu   $t9, $t7, $t8
/* 1584 */ mtc1   $t9, $f8
/* 1588 */ lw     $t9, GOT_bss($gp)
/* 158C */ cvt.s.w $f10, $f8
/* 1590 */ lw     $t9, %lo(bss_C)($t9)
/* 1594 */ mtc1   $t9, $f4
/* 1598 */ mul.s  $f16, $f10, $f20
/* 159C */ cvt.s.w $f6, $f4
/* 15A0 */ trunc.w.s $f18, $f16
/* 15A4 */ mul.s  $f8, $f6, $f20
/* 15A8 */ mfc1   $t6, $f18
/* 15AC */ nop
/* 15B0 */ andi   $t7, $t6, 0xFFF
/* 15B4 */ trunc.w.s $f10, $f8
/* 15B8 */ sll    $t8, $t7, 12
/* 15BC */ mfc1   $t6, $f10
/* 15C0 */ nop
/* 15C4 */ andi   $t7, $t6, 0xFFF
/* 15C8 */ or     $t9, $t8, $t7
/* 15CC */ sw     $t9, 0x4($t0)
/* 15D0 */ lw     $t5, 0x0($s2)
/* 15D4 */ sll    $t6, $s1, 2
/* 15D8 */ lw     $t7, 0x5C($sp)
/* 15DC */ subu   $t6, $t6, $s1
/* 15E0 */ sll    $t6, $t6, 6
/* 15E4 */ addu   $t8, $t5, $t6
/* 15E8 */ addu   $a1, $t8, $t7
/* 15EC */ lw     $t8, GOT_data($gp)
/* 15F0 */ addiu  $at, $zero, 0x64
/* 15F4 */ addiu  $t9, $zero, 0xFF
/* 15F8 */ lw     $t8, %lo(data_40)($t8)
/* 15FC */ sw     $t9, 0x10($sp)
/* 1600 */ addiu  $t6, $zero, 0xFF
/* 1604 */ multu  $s5, $t8
/* 1608 */ addiu  $t5, $zero, 0xFF
/* 160C */ sw     $t5, 0x14($sp)
/* 1610 */ sw     $t6, 0x18($sp)
/* 1614 */ addiu  $a1, $a1, 0xC8
/* 1618 */ or     $a2, $t1, $zero
/* 161C */ or     $a3, $t2, $zero
/* 1620 */ mflo   $t7
/* 1624 */ nop
/* 1628 */ nop
/* 162C */ div    $zero, $t7, $at
/* 1630 */ mflo   $t9
/* 1634 */ sw     $t9, 0x1C($sp)
/* 1638 */ lw     $t9, GOT_texDrawRects($gp)
/* 163C */ jalr   $t9
/* 1640 */ nop
/* 1644 */ b      .L1654
/* 1648 */ lw     $gp, 0x4C($sp)
.L164C:
/* 164C */ b      .L166C
/* 1650 */ addiu  $v0, $zero, 0x1
.L1654:
/* 1654 */ addiu  $fp, $fp, 0x1
/* 1658 */ addiu  $at, $zero, 0x8
/* 165C */ bne    $fp, $at, .L1200
/* 1660 */ addiu  $s4, $s4, 0x4
/* 1664 */ b      .L166C
/* 1668 */ addiu  $v0, $zero, 0x1
.L166C:
/* 166C */ lw     $ra, 0x54($sp)
/* 1670 */ ldc1   $f20, 0x20($sp)
/* 1674 */ lw     $s0, 0x2C($sp)
/* 1678 */ lw     $s1, 0x30($sp)
/* 167C */ lw     $s2, 0x34($sp)
/* 1680 */ lw     $s3, 0x38($sp)
/* 1684 */ lw     $s4, 0x3C($sp)
/* 1688 */ lw     $s5, 0x40($sp)
/* 168C */ lw     $s6, 0x44($sp)
/* 1690 */ lw     $s7, 0x48($sp)
/* 1694 */ lw     $fp, 0x50($sp)
/* 1698 */ jr     $ra
/* 169C */ addiu  $sp, $sp, 0xA0

# Turns the three parts round and prepares the next one.
glabel subtitlesNextPart
/* 16A0 */ lui    $gp, 0x0
/* 16A4 */ ori    $gp, $gp, 0x0
/* 16A8 */ nop
/* 16AC */ addiu  $sp, $sp, -0x20
/* 16B0 */ sw     $s0, 0x14($sp)
/* 16B4 */ lw     $s0, GOT_bss($gp)
/* 16B8 */ sw     $ra, 0x1C($sp)
/* 16BC */ sw     $gp, 0x18($sp)
/* 16C0 */ addiu  $s0, $s0, %lo(bss_780)
/* 16C4 */ lw     $a2, 0x0($s0)
/* 16C8 */ lw     $t6, 0x0($a2)
/* 16CC */ or     $a0, $a2, $zero
/* 16D0 */ bnez   $t6, .L1738
/* 16D4 */ nop
/* 16D8 */ lw     $t9, GOT_text($gp)
/* 16DC */ lw     $at, GOT_bss($gp)
/* 16E0 */ lw     $a1, GOT_bss($gp)
/* 16E4 */ addiu  $t9, $t9, %lo(subtitlesParse)
/* 16E8 */ or     $a0, $a2, $zero
/* 16EC */ sw     $zero, %lo(bss_7B4)($at)
/* 16F0 */ jalr   $t9
/* 16F4 */ addiu  $a1, $a1, %lo(bss_7B4)
/* 16F8 */ lw     $gp, 0x18($sp)
/* 16FC */ lw     $a0, 0x4($s0)
/* 1700 */ lw     $t9, GOT_text($gp)
/* 1704 */ lw     $a1, GOT_bss($gp)
/* 1708 */ addiu  $t9, $t9, %lo(subtitlesParse)
/* 170C */ jalr   $t9
/* 1710 */ addiu  $a1, $a1, %lo(bss_7B4)
/* 1714 */ lw     $gp, 0x18($sp)
/* 1718 */ lw     $a0, 0x8($s0)
/* 171C */ lw     $t9, GOT_text($gp)
/* 1720 */ lw     $a1, GOT_bss($gp)
/* 1724 */ addiu  $t9, $t9, %lo(subtitlesParse)
/* 1728 */ jalr   $t9
/* 172C */ addiu  $a1, $a1, %lo(bss_7B4)
/* 1730 */ b      .L1764
/* 1734 */ lw     $gp, 0x18($sp)
.L1738:
/* 1738 */ lw     $t9, GOT_text($gp)
/* 173C */ lw     $t7, 0x4($s0)
/* 1740 */ lw     $t8, 0x8($s0)
/* 1744 */ lw     $a1, GOT_bss($gp)
/* 1748 */ addiu  $t9, $t9, %lo(subtitlesParse)
/* 174C */ sw     $a2, 0x8($s0)
/* 1750 */ sw     $t7, 0x0($s0)
/* 1754 */ sw     $t8, 0x4($s0)
/* 1758 */ jalr   $t9
/* 175C */ addiu  $a1, $a1, %lo(bss_7B4)
/* 1760 */ lw     $gp, 0x18($sp)
.L1764:
/* 1764 */ lw     $t9, 0x0($s0)
/* 1768 */ lw     $ra, 0x1C($sp)
/* 176C */ lui    $at, 0x4F80
/* 1770 */ lhu    $t0, 0x268($t9)
/* 1774 */ mtc1   $t0, $f4
/* 1778 */ bgez   $t0, .L178C
/* 177C */ cvt.s.w $f0, $f4
/* 1780 */ mtc1   $at, $f6
/* 1784 */ nop
/* 1788 */ add.s  $f0, $f0, $f6
.L178C:
/* 178C */ lw     $s0, 0x14($sp)
/* 1790 */ jr     $ra
/* 1794 */ addiu  $sp, $sp, 0x20

# Splits a line into pieces with time, colour, picture and line breaks.
glabel subtitlesParse
/* 1798 */ lui    $gp, 0x0
/* 179C */ ori    $gp, $gp, 0x0
/* 17A0 */ nop
/* 17A4 */ addiu  $sp, $sp, -0x60
/* 17A8 */ sw     $s5, 0x30($sp)
/* 17AC */ sw     $s3, 0x28($sp)
/* 17B0 */ or     $s3, $a0, $zero
/* 17B4 */ or     $s5, $a1, $zero
/* 17B8 */ sw     $ra, 0x44($sp)
/* 17BC */ sw     $fp, 0x40($sp)
/* 17C0 */ sw     $gp, 0x3C($sp)
/* 17C4 */ sw     $s7, 0x38($sp)
/* 17C8 */ sw     $s6, 0x34($sp)
/* 17CC */ sw     $s4, 0x2C($sp)
/* 17D0 */ sw     $s2, 0x24($sp)
/* 17D4 */ sw     $s1, 0x20($sp)
/* 17D8 */ sw     $s0, 0x1C($sp)
/* 17DC */ addiu  $t6, $zero, 0x1
/* 17E0 */ sb     $t6, 0x5D($sp)
/* 17E4 */ or     $s4, $zero, $zero
/* 17E8 */ or     $s1, $zero, $zero
/* 17EC */ addiu  $s6, $zero, 0x18
.L17F0:
/* 17F0 */ multu  $s1, $s6
/* 17F4 */ sll    $t7, $s1, 2
/* 17F8 */ addu   $s2, $s3, $t7
/* 17FC */ sll    $t8, $s1, 1
/* 1800 */ sw     $zero, 0x0($s2)
/* 1804 */ sw     $zero, 0x20($s2)
/* 1808 */ addu   $t2, $s3, $t8
/* 180C */ sh     $zero, 0x80($t2)
/* 1810 */ sh     $zero, 0x90($t2)
/* 1814 */ mflo   $t9
/* 1818 */ addu   $s0, $s3, $t9
/* 181C */ lw     $a0, 0xC8($s0)
/* 1820 */ beql   $a0, $zero, .L1840
/* 1824 */ lw     $a0, 0x188($s0)
/* 1828 */ lw     $t9, GOT_texFreeTexture($gp)
/* 182C */ jalr   $t9
/* 1830 */ nop
/* 1834 */ lw     $gp, 0x3C($sp)
/* 1838 */ sw     $zero, 0xC8($s0)
/* 183C */ lw     $a0, 0x188($s0)
.L1840:
/* 1840 */ beql   $a0, $zero, .L1860
/* 1844 */ addiu  $s1, $s1, 0x1
/* 1848 */ lw     $t9, GOT_texFreeTexture($gp)
/* 184C */ jalr   $t9
/* 1850 */ nop
/* 1854 */ lw     $gp, 0x3C($sp)
/* 1858 */ sw     $zero, 0x188($s0)
/* 185C */ addiu  $s1, $s1, 0x1
.L1860:
/* 1860 */ sll    $t3, $s1, 16
/* 1864 */ sra    $s1, $t3, 16
/* 1868 */ slti   $at, $s1, 0x8
/* 186C */ bnez   $at, .L17F0
/* 1870 */ nop
/* 1874 */ lw     $fp, GOT_bss($gp)
/* 1878 */ sh     $zero, 0xC0($s3)
/* 187C */ sh     $zero, 0xC2($s3)
/* 1880 */ sh     $zero, 0xC4($s3)
/* 1884 */ sh     $zero, 0xC6($s3)
/* 1888 */ addiu  $fp, $fp, %lo(bss_7AC)
/* 188C */ lw     $v0, 0x0($fp)
/* 1890 */ lw     $s1, 0x0($s5)
/* 1894 */ lbu    $t5, 0x0($v0)
/* 1898 */ bnel   $t5, $s1, .L18B0
/* 189C */ lw     $t6, 0x4($v0)
/* 18A0 */ sh     $zero, 0x268($s3)
/* 18A4 */ b      .L1F14
/* 18A8 */ sh     $zero, 0x26A($s3)
/* 18AC */ lw     $t6, 0x4($v0)
.L18B0:
/* 18B0 */ sll    $t7, $s1, 1
/* 18B4 */ addiu  $t4, $zero, 0x1
/* 18B8 */ addu   $t8, $t6, $t7
/* 18BC */ lh     $t9, 0x0($t8)
/* 18C0 */ sh     $t9, 0x268($s3)
/* 18C4 */ lw     $t3, 0x0($s5)
/* 18C8 */ bnel   $t3, $zero, .L18DC
/* 18CC */ sh     $zero, 0x26A($s3)
/* 18D0 */ b      .L18DC
/* 18D4 */ sh     $t4, 0x26A($s3)
/* 18D8 */ sh     $zero, 0x26A($s3)
.L18DC:
/* 18DC */ lw     $t5, 0x0($fp)
/* 18E0 */ lw     $s1, 0x0($s5)
/* 18E4 */ lw     $s7, GOT_bss($gp)
/* 18E8 */ lw     $t6, 0x8($t5)
/* 18EC */ sll    $t7, $s1, 2
/* 18F0 */ addiu  $s7, $s7, %lo(bss_7A8)
/* 18F4 */ addu   $t8, $t6, $t7
/* 18F8 */ lw     $a1, 0x0($t8)
/* 18FC */ sw     $zero, 0x10($sp)
/* 1900 */ lw     $a2, 0x0($s7)
/* 1904 */ addiu  $t9, $s1, 0x1
/* 1908 */ sw     $t9, 0x0($s5)
/* 190C */ lw     $t9, GOT_text($gp)
/* 1910 */ or     $a0, $s3, $zero
/* 1914 */ or     $a3, $zero, $zero
/* 1918 */ addiu  $t9, $t9, %lo(subtitlesAddWord)
/* 191C */ jalr   $t9
/* 1920 */ addiu  $s0, $zero, 0x1
/* 1924 */ lw     $v0, 0x0($fp)
/* 1928 */ lw     $s1, 0x0($s5)
/* 192C */ lw     $gp, 0x3C($sp)
/* 1930 */ lw     $t3, 0x4($v0)
/* 1934 */ sll    $t4, $s1, 1
/* 1938 */ addu   $t5, $t3, $t4
/* 193C */ lh     $a2, 0x0($t5)
/* 1940 */ bgtzl  $a2, .L1BCC
/* 1944 */ sltiu  $v0, $s4, 0x1
/* 1948 */ lbu    $t6, 0x0($v0)
/* 194C */ beql   $t6, $s1, .L1BCC
/* 1950 */ sltiu  $v0, $s4, 0x1
/* 1954 */ lw     $s2, GOT_data($gp)
/* 1958 */ addiu  $s6, $zero, 0x18
/* 195C */ addiu  $s2, $s2, %lo(data_0)
.L1960:
/* 1960 */ bnez   $a2, .L19B4
/* 1964 */ slti   $at, $a2, -0xFF
/* 1968 */ lw     $t8, 0x8($v0)
/* 196C */ sll    $t9, $s1, 2
/* 1970 */ addiu  $s4, $s4, 0x1
/* 1974 */ addu   $t3, $t8, $t9
/* 1978 */ lw     $t9, GOT_text($gp)
/* 197C */ lw     $a1, 0x0($t3)
/* 1980 */ andi   $t7, $s4, 0xFF
/* 1984 */ sw     $zero, 0x10($sp)
/* 1988 */ lw     $a2, 0x0($s7)
/* 198C */ addiu  $t4, $s1, 0x1
/* 1990 */ addiu  $t9, $t9, %lo(subtitlesAddWord)
/* 1994 */ addiu  $s0, $zero, 0x1
/* 1998 */ or     $s4, $t7, $zero
/* 199C */ sw     $t4, 0x0($s5)
/* 19A0 */ andi   $a3, $t7, 0xFF
/* 19A4 */ jalr   $t9
/* 19A8 */ or     $a0, $s3, $zero
/* 19AC */ b      .L1B9C
/* 19B0 */ lw     $gp, 0x3C($sp)
.L19B4:
/* 19B4 */ bnel   $at, $zero, .L1A04
/* 19B8 */ addiu  $at, $zero, -0x100
/* 19BC */ lw     $t5, 0x8($v0)
/* 19C0 */ sll    $t6, $s1, 2
/* 19C4 */ addiu  $t8, $s1, 0x1
/* 19C8 */ addu   $t7, $t5, $t6
/* 19CC */ lw     $a1, 0x0($t7)
/* 19D0 */ sw     $s0, 0x10($sp)
/* 19D4 */ addiu  $s0, $s0, 0x1
/* 19D8 */ andi   $t9, $s0, 0xFF
/* 19DC */ or     $s0, $t9, $zero
/* 19E0 */ lw     $t9, GOT_text($gp)
/* 19E4 */ sw     $t8, 0x0($s5)
/* 19E8 */ or     $a0, $s3, $zero
/* 19EC */ addiu  $t9, $t9, %lo(subtitlesAddWord)
/* 19F0 */ jalr   $t9
/* 19F4 */ andi   $a3, $s4, 0xFF
/* 19F8 */ b      .L1B9C
/* 19FC */ lw     $gp, 0x3C($sp)
/* 1A00 */ addiu  $at, $zero, -0x100
.L1A04:
/* 1A04 */ bne    $a2, $at, .L1A68
/* 1A08 */ or     $a0, $s3, $zero
/* 1A0C */ lw     $t3, 0x8($v0)
/* 1A10 */ sll    $t4, $s1, 2
/* 1A14 */ lw     $a2, 0x0($s7)
/* 1A18 */ addu   $t5, $t3, $t4
/* 1A1C */ lw     $a1, 0x0($t5)
/* 1A20 */ sw     $s0, 0x10($sp)
/* 1A24 */ addiu  $t6, $s1, 0x1
/* 1A28 */ sll    $t8, $s4, 1
/* 1A2C */ addu   $t9, $s3, $t8
/* 1A30 */ sw     $t6, 0x0($s5)
/* 1A34 */ sw     $t9, 0x48($sp)
/* 1A38 */ lw     $t9, GOT_text($gp)
/* 1A3C */ addiu  $s0, $s0, 0x1
/* 1A40 */ andi   $t7, $s0, 0xFF
/* 1A44 */ addiu  $t9, $t9, %lo(subtitlesAddWord)
/* 1A48 */ or     $s0, $t7, $zero
/* 1A4C */ jalr   $t9
/* 1A50 */ andi   $a3, $s4, 0xFF
/* 1A54 */ lw     $t4, 0x48($sp)
/* 1A58 */ lw     $gp, 0x3C($sp)
/* 1A5C */ addiu  $t3, $zero, 0x6
/* 1A60 */ b      .L1B9C
/* 1A64 */ sh     $t3, 0xC4($t4)
.L1A68:
/* 1A68 */ addiu  $at, $zero, -0x101
/* 1A6C */ bne    $a2, $at, .L1AC0
/* 1A70 */ sll    $t3, $s4, 4
/* 1A74 */ sb     $zero, 0x5D($sp)
/* 1A78 */ lw     $t5, 0x8($v0)
/* 1A7C */ sll    $t6, $s1, 2
/* 1A80 */ lw     $a2, 0x0($s7)
/* 1A84 */ addu   $t7, $t5, $t6
/* 1A88 */ lw     $a1, 0x0($t7)
/* 1A8C */ sw     $s0, 0x10($sp)
/* 1A90 */ addiu  $s0, $s0, 0x1
/* 1A94 */ andi   $t9, $s0, 0xFF
/* 1A98 */ or     $s0, $t9, $zero
/* 1A9C */ lw     $t9, GOT_text($gp)
/* 1AA0 */ addiu  $t8, $s1, 0x1
/* 1AA4 */ sw     $t8, 0x0($s5)
/* 1AA8 */ addiu  $t9, $t9, %lo(subtitlesAddWord)
/* 1AAC */ or     $a0, $s3, $zero
/* 1AB0 */ jalr   $t9
/* 1AB4 */ andi   $a3, $s4, 0xFF
/* 1AB8 */ b      .L1B9C
/* 1ABC */ lw     $gp, 0x3C($sp)
.L1AC0:
/* 1AC0 */ addu   $t4, $s3, $t3
/* 1AC4 */ sll    $t5, $s0, 1
/* 1AC8 */ addu   $t6, $t4, $t5
/* 1ACC */ sh     $s6, 0x80($t6)
/* 1AD0 */ lw     $t7, 0x0($fp)
/* 1AD4 */ lw     $t9, 0x0($s5)
/* 1AD8 */ sll    $t5, $s4, 2
/* 1ADC */ lw     $t8, 0x4($t7)
/* 1AE0 */ subu   $t5, $t5, $s4
/* 1AE4 */ sll    $t3, $t9, 1
/* 1AE8 */ sll    $t5, $t5, 6
/* 1AEC */ addu   $t4, $t8, $t3
/* 1AF0 */ or     $s1, $zero, $zero
/* 1AF4 */ lh     $a2, 0x0($t4)
/* 1AF8 */ addu   $a1, $s3, $t5
.L1AFC:
/* 1AFC */ sll    $t6, $s1, 2
/* 1B00 */ addu   $v0, $s2, $t6
/* 1B04 */ lh     $t7, 0x0($v0)
/* 1B08 */ addiu  $s1, $s1, 0x1
/* 1B0C */ sll    $t3, $s1, 16
/* 1B10 */ bne    $t7, $a2, .L1B50
/* 1B14 */ nop
/* 1B18 */ lw     $t9, GOT_texLoad($gp)
/* 1B1C */ lh     $a0, 0x2($v0)
/* 1B20 */ sw     $a1, 0x4C($sp)
/* 1B24 */ jalr   $t9
/* 1B28 */ nop
/* 1B2C */ multu  $s0, $s6
/* 1B30 */ lw     $a1, 0x4C($sp)
/* 1B34 */ lw     $gp, 0x3C($sp)
/* 1B38 */ or     $a0, $s3, $zero
/* 1B3C */ andi   $a3, $s4, 0xFF
/* 1B40 */ mflo   $t9
/* 1B44 */ addu   $t8, $a1, $t9
/* 1B48 */ b      .L1B58
/* 1B4C */ sw     $v0, 0xC8($t8)
.L1B50:
/* 1B50 */ b      .L1AFC
/* 1B54 */ sra    $s1, $t3, 16
.L1B58:
/* 1B58 */ lw     $t5, 0x0($fp)
/* 1B5C */ lw     $s1, 0x0($s5)
/* 1B60 */ lw     $a2, 0x0($s7)
/* 1B64 */ lw     $t6, 0x8($t5)
/* 1B68 */ sll    $t7, $s1, 2
/* 1B6C */ addiu  $t8, $s1, 0x1
/* 1B70 */ addu   $t9, $t6, $t7
/* 1B74 */ lw     $a1, 0x0($t9)
/* 1B78 */ lw     $t9, GOT_text($gp)
/* 1B7C */ sw     $s0, 0x10($sp)
/* 1B80 */ addiu  $s0, $s0, 0x1
/* 1B84 */ andi   $t3, $s0, 0xFF
/* 1B88 */ addiu  $t9, $t9, %lo(subtitlesAddWord)
/* 1B8C */ or     $s0, $t3, $zero
/* 1B90 */ jalr   $t9
/* 1B94 */ sw     $t8, 0x0($s5)
/* 1B98 */ lw     $gp, 0x3C($sp)
.L1B9C:
/* 1B9C */ lw     $v0, 0x0($fp)
/* 1BA0 */ lw     $s1, 0x0($s5)
/* 1BA4 */ lw     $t4, 0x4($v0)
/* 1BA8 */ sll    $t5, $s1, 1
/* 1BAC */ addu   $t6, $t4, $t5
/* 1BB0 */ lh     $a2, 0x0($t6)
/* 1BB4 */ bgtzl  $a2, .L1BCC
/* 1BB8 */ sltiu  $v0, $s4, 0x1
/* 1BBC */ lbu    $t7, 0x0($v0)
/* 1BC0 */ bne    $t7, $s1, .L1960
/* 1BC4 */ nop
/* 1BC8 */ sltiu  $v0, $s4, 0x1
.L1BCC:
/* 1BCC */ addiu  $s6, $zero, 0x18
/* 1BD0 */ beqz   $v0, .L1DE8
/* 1BD4 */ or     $s4, $zero, $zero
/* 1BD8 */ or     $t0, $zero, $zero
/* 1BDC */ or     $s1, $zero, $zero
.L1BE0:
/* 1BE0 */ sll    $t9, $s1, 2
/* 1BE4 */ addu   $t8, $s3, $t9
/* 1BE8 */ lw     $t3, 0x0($t8)
/* 1BEC */ sll    $t6, $s1, 1
/* 1BF0 */ addu   $t7, $s3, $t6
/* 1BF4 */ bnel   $t3, $zero, .L1C10
/* 1BF8 */ lhu    $t9, 0x80($t7)
/* 1BFC */ addiu  $s1, $s1, -0x1
/* 1C00 */ sll    $t4, $s1, 16
/* 1C04 */ b      .L1C30
/* 1C08 */ sra    $s1, $t4, 16
/* 1C0C */ lhu    $t9, 0x80($t7)
.L1C10:
/* 1C10 */ addiu  $s1, $s1, 0x1
/* 1C14 */ sll    $t4, $s1, 16
/* 1C18 */ sra    $s1, $t4, 16
/* 1C1C */ addu   $t0, $t0, $t9
/* 1C20 */ slti   $at, $s1, 0x8
/* 1C24 */ sll    $t8, $t0, 16
/* 1C28 */ bnez   $at, .L1BE0
/* 1C2C */ sra    $t0, $t8, 16
.L1C30:
/* 1C30 */ lw     $fp, GOT_bss($gp)
/* 1C34 */ sll    $t7, $s1, 2
/* 1C38 */ addiu  $fp, $fp, %lo(bss_79C)
/* 1C3C */ lw     $t6, 0x0($fp)
/* 1C40 */ slt    $at, $t6, $t0
/* 1C44 */ beql   $at, $zero, .L1DEC
/* 1C48 */ lbu    $t4, 0x5D($sp)
/* 1C4C */ lw     $t9, GOT_strlen($gp)
/* 1C50 */ addu   $s2, $s3, $t7
/* 1C54 */ lw     $a0, 0x0($s2)
/* 1C58 */ jalr   $t9
/* 1C5C */ sh     $t0, 0x58($sp)
/* 1C60 */ lw     $v1, 0x0($s2)
/* 1C64 */ addiu  $a0, $v0, 0x1
/* 1C68 */ sll    $t8, $a0, 16
/* 1C6C */ sra    $t3, $t8, 16
/* 1C70 */ addu   $t4, $v1, $t3
/* 1C74 */ lbu    $t5, 0x0($t4)
/* 1C78 */ sll    $s0, $a0, 16
/* 1C7C */ sra    $t9, $s0, 16
/* 1C80 */ addiu  $t1, $zero, 0x20
/* 1C84 */ or     $s0, $t9, $zero
/* 1C88 */ lw     $gp, 0x3C($sp)
/* 1C8C */ beq    $t1, $t5, .L1CB0
/* 1C90 */ lh     $t0, 0x58($sp)
/* 1C94 */ addiu  $s0, $s0, -0x1
.L1C98:
/* 1C98 */ sll    $t6, $s0, 16
/* 1C9C */ sra    $s0, $t6, 16
/* 1CA0 */ addu   $t9, $v1, $s0
/* 1CA4 */ lbu    $t8, 0x0($t9)
/* 1CA8 */ bnel   $t1, $t8, .L1C98
/* 1CAC */ addiu  $s0, $s0, -0x1
.L1CB0:
/* 1CB0 */ addu   $t3, $v1, $s0
/* 1CB4 */ lw     $s5, GOT_bss($gp)
/* 1CB8 */ sb     $zero, 0x0($t3)
/* 1CBC */ lw     $t9, GOT_fontGetTextWidth($gp)
/* 1CC0 */ lw     $a1, 0x0($s2)
/* 1CC4 */ addiu  $s5, $s5, %lo(bss_0)
/* 1CC8 */ lw     $a3, 0x0($s5)
/* 1CCC */ sh     $t0, 0x58($sp)
/* 1CD0 */ or     $a0, $zero, $zero
/* 1CD4 */ jalr   $t9
/* 1CD8 */ or     $a2, $zero, $zero
/* 1CDC */ sll    $t4, $s1, 1
/* 1CE0 */ addu   $t2, $s3, $t4
/* 1CE4 */ lhu    $a2, 0x80($t2)
/* 1CE8 */ lh     $t0, 0x58($sp)
/* 1CEC */ lw     $t7, 0x0($fp)
/* 1CF0 */ subu   $v1, $a2, $v0
/* 1CF4 */ sll    $t5, $v1, 16
/* 1CF8 */ sra    $v1, $t5, 16
/* 1CFC */ subu   $t9, $t0, $v1
/* 1D00 */ slt    $at, $t7, $t9
/* 1D04 */ lw     $gp, 0x3C($sp)
/* 1D08 */ beqz   $at, .L1DB4
/* 1D0C */ addiu  $t1, $zero, 0x20
/* 1D10 */ addiu  $s1, $zero, 0x20
/* 1D14 */ lw     $t8, 0x0($s2)
.L1D18:
/* 1D18 */ or     $a0, $zero, $zero
/* 1D1C */ or     $a2, $zero, $zero
/* 1D20 */ addu   $t3, $t8, $s0
/* 1D24 */ sb     $s1, 0x0($t3)
/* 1D28 */ lw     $v1, 0x0($s2)
/* 1D2C */ addiu  $s0, $s0, -0x1
/* 1D30 */ sll    $t4, $s0, 16
/* 1D34 */ sra    $s0, $t4, 16
/* 1D38 */ addu   $v0, $v1, $s0
/* 1D3C */ lbu    $t6, 0x0($v0)
/* 1D40 */ beql   $t1, $t6, .L1D68
/* 1D44 */ sb     $zero, 0x0($v0)
/* 1D48 */ addiu  $s0, $s0, -0x1
.L1D4C:
/* 1D4C */ sll    $t7, $s0, 16
/* 1D50 */ sra    $s0, $t7, 16
/* 1D54 */ addu   $v0, $v1, $s0
/* 1D58 */ lbu    $t8, 0x0($v0)
/* 1D5C */ bnel   $t1, $t8, .L1D4C
/* 1D60 */ addiu  $s0, $s0, -0x1
/* 1D64 */ sb     $zero, 0x0($v0)
.L1D68:
/* 1D68 */ lw     $t9, GOT_fontGetTextWidth($gp)
/* 1D6C */ lw     $a1, 0x0($s2)
/* 1D70 */ sw     $t2, 0x4C($sp)
/* 1D74 */ sh     $t0, 0x58($sp)
/* 1D78 */ jalr   $t9
/* 1D7C */ lw     $a3, 0x0($s5)
/* 1D80 */ lw     $t2, 0x4C($sp)
/* 1D84 */ lh     $t0, 0x58($sp)
/* 1D88 */ lw     $t5, 0x0($fp)
/* 1D8C */ lhu    $a2, 0x80($t2)
/* 1D90 */ lw     $gp, 0x3C($sp)
/* 1D94 */ addiu  $t1, $zero, 0x20
/* 1D98 */ subu   $v1, $a2, $v0
/* 1D9C */ sll    $t3, $v1, 16
/* 1DA0 */ sra    $v1, $t3, 16
/* 1DA4 */ subu   $t6, $t0, $v1
/* 1DA8 */ slt    $at, $t5, $t6
/* 1DAC */ bnel   $at, $zero, .L1D18
/* 1DB0 */ lw     $t8, 0x0($s2)
.L1DB4:
/* 1DB4 */ subu   $t7, $a2, $v1
/* 1DB8 */ sh     $t7, 0x80($t2)
/* 1DBC */ lw     $t9, 0x0($s2)
/* 1DC0 */ sh     $v1, 0x90($s3)
/* 1DC4 */ addiu  $a0, $s3, 0x60
/* 1DC8 */ addu   $t8, $t9, $s0
/* 1DCC */ lw     $t9, GOT_text($gp)
/* 1DD0 */ addiu  $t3, $t8, 0x1
/* 1DD4 */ sw     $t3, 0x20($s3)
/* 1DD8 */ addiu  $t9, $t9, %lo(subtitlesDecodeColour)
/* 1DDC */ jalr   $t9
/* 1DE0 */ lw     $a1, 0x0($s7)
/* 1DE4 */ lw     $gp, 0x3C($sp)
.L1DE8:
/* 1DE8 */ lbu    $t4, 0x5D($sp)
.L1DEC:
/* 1DEC */ or     $t0, $zero, $zero
/* 1DF0 */ or     $s0, $zero, $zero
/* 1DF4 */ beqz   $t4, .L1E5C
/* 1DF8 */ addiu  $v1, $zero, 0x1
/* 1DFC */ lw     $v0, GOT_bss($gp)
/* 1E00 */ sll    $t5, $s4, 4
/* 1E04 */ addu   $a0, $s3, $t5
/* 1E08 */ lw     $v0, %lo(bss_79C)($v0)
.L1E0C:
/* 1E0C */ sll    $t6, $s0, 1
/* 1E10 */ addu   $t7, $a0, $t6
/* 1E14 */ lhu    $t9, 0x80($t7)
/* 1E18 */ addiu  $s0, $s0, 0x1
/* 1E1C */ andi   $t4, $s0, 0xFF
/* 1E20 */ addu   $t0, $t0, $t9
/* 1E24 */ sll    $t8, $t0, 16
/* 1E28 */ slti   $at, $t4, 0x8
/* 1E2C */ sra    $t3, $t8, 16
/* 1E30 */ or     $s0, $t4, $zero
/* 1E34 */ bnez   $at, .L1E0C
/* 1E38 */ or     $t0, $t3, $zero
/* 1E3C */ subu   $t5, $v0, $t3
/* 1E40 */ sll    $t7, $s4, 1
/* 1E44 */ addu   $t9, $s3, $t7
/* 1E48 */ bgez   $t5, .L1E58
/* 1E4C */ sra    $t6, $t5, 1
/* 1E50 */ addiu  $at, $t5, 0x1
/* 1E54 */ sra    $t6, $at, 1
.L1E58:
/* 1E58 */ sh     $t6, 0xC0($t9)
.L1E5C:
/* 1E5C */ sll    $t8, $s4, 4
/* 1E60 */ addu   $t3, $s3, $t8
/* 1E64 */ sll    $t4, $s4, 4
/* 1E68 */ sh     $zero, 0xA0($t3)
/* 1E6C */ addu   $a0, $s3, $t4
/* 1E70 */ addiu  $s0, $zero, 0x1
.L1E74:
/* 1E74 */ sll    $t5, $v1, 1
/* 1E78 */ addu   $v0, $a0, $t5
/* 1E7C */ lhu    $t7, 0x7E($v0)
/* 1E80 */ lhu    $t6, 0x9E($v0)
/* 1E84 */ sll    $t8, $s0, 1
/* 1E88 */ addiu  $s0, $s0, 0x1
/* 1E8C */ andi   $v1, $s0, 0xFF
/* 1E90 */ slti   $at, $v1, 0x8
/* 1E94 */ addu   $t3, $a0, $t8
/* 1E98 */ addu   $t9, $t7, $t6
/* 1E9C */ or     $s0, $v1, $zero
/* 1EA0 */ bnez   $at, .L1E74
/* 1EA4 */ sh     $t9, 0xA0($t3)
/* 1EA8 */ sll    $t5, $s4, 2
/* 1EAC */ subu   $t5, $t5, $s4
/* 1EB0 */ sll    $t5, $t5, 6
/* 1EB4 */ addu   $a1, $s3, $t5
/* 1EB8 */ or     $s0, $zero, $zero
.L1EBC:
/* 1EBC */ multu  $s0, $s6
/* 1EC0 */ mflo   $t7
/* 1EC4 */ addu   $t6, $a1, $t7
/* 1EC8 */ lw     $t8, 0xC8($t6)
/* 1ECC */ beql   $t8, $zero, .L1EF0
/* 1ED0 */ addiu  $s0, $s0, 0x1
/* 1ED4 */ sll    $t9, $s0, 1
/* 1ED8 */ addu   $v0, $a0, $t9
/* 1EDC */ lhu    $v1, 0xA0($v0)
/* 1EE0 */ addiu  $t3, $v1, 0x18
/* 1EE4 */ sh     $t3, 0xA0($v0)
/* 1EE8 */ sh     $v1, 0x248($v0)
/* 1EEC */ addiu  $s0, $s0, 0x1
.L1EF0:
/* 1EF0 */ andi   $t4, $s0, 0xFF
/* 1EF4 */ slti   $at, $t4, 0x8
/* 1EF8 */ bnez   $at, .L1EBC
/* 1EFC */ or     $s0, $t4, $zero
/* 1F00 */ addiu  $s4, $s4, 0x1
/* 1F04 */ andi   $t5, $s4, 0xFF
/* 1F08 */ slti   $at, $t5, 0x2
/* 1F0C */ bnez   $at, .L1DE8
/* 1F10 */ or     $s4, $t5, $zero
.L1F14:
/* 1F14 */ lw     $ra, 0x44($sp)
/* 1F18 */ lw     $s0, 0x1C($sp)
/* 1F1C */ lw     $s1, 0x20($sp)
/* 1F20 */ lw     $s2, 0x24($sp)
/* 1F24 */ lw     $s3, 0x28($sp)
/* 1F28 */ lw     $s4, 0x2C($sp)
/* 1F2C */ lw     $s5, 0x30($sp)
/* 1F30 */ lw     $s6, 0x34($sp)
/* 1F34 */ lw     $s7, 0x38($sp)
/* 1F38 */ lw     $fp, 0x40($sp)
/* 1F3C */ jr     $ra
/* 1F40 */ addiu  $sp, $sp, 0x60

# Adds a piece of text to a line and adds up the width.
glabel subtitlesAddWord
/* 1F44 */ lui    $gp, 0x0
/* 1F48 */ ori    $gp, $gp, 0x0
/* 1F4C */ nop
/* 1F50 */ addiu  $sp, $sp, -0x28
/* 1F54 */ sw     $ra, 0x1C($sp)
/* 1F58 */ sw     $gp, 0x18($sp)
/* 1F5C */ sw     $a0, 0x28($sp)
/* 1F60 */ sw     $a2, 0x30($sp)
/* 1F64 */ sw     $a3, 0x34($sp)
/* 1F68 */ lbu    $t7, 0x37($sp)
/* 1F6C */ lw     $t6, 0x28($sp)
/* 1F70 */ lbu    $t1, 0x3B($sp)
/* 1F74 */ sll    $t8, $t7, 5
/* 1F78 */ addu   $t9, $t6, $t8
/* 1F7C */ sll    $t2, $t1, 2
/* 1F80 */ addu   $t0, $t9, $t2
/* 1F84 */ sw     $a1, 0x0($t0)
/* 1F88 */ lw     $t9, GOT_fontGetTextWidth($gp)
/* 1F8C */ lw     $a3, GOT_bss($gp)
/* 1F90 */ sw     $t0, 0x20($sp)
/* 1F94 */ or     $a0, $zero, $zero
/* 1F98 */ or     $a2, $zero, $zero
/* 1F9C */ jalr   $t9
/* 1FA0 */ lw     $a3, %lo(bss_0)($a3)
/* 1FA4 */ lbu    $t4, 0x37($sp)
/* 1FA8 */ lw     $t3, 0x28($sp)
/* 1FAC */ lbu    $t6, 0x3B($sp)
/* 1FB0 */ sll    $t5, $t4, 4
/* 1FB4 */ addu   $t7, $t3, $t5
/* 1FB8 */ sll    $t8, $t6, 1
/* 1FBC */ addu   $v1, $t7, $t8
/* 1FC0 */ lhu    $t1, 0x80($v1)
/* 1FC4 */ lw     $gp, 0x18($sp)
/* 1FC8 */ lw     $t0, 0x20($sp)
/* 1FCC */ addu   $t9, $t1, $v0
/* 1FD0 */ sh     $t9, 0x80($v1)
/* 1FD4 */ lw     $t9, GOT_text($gp)
/* 1FD8 */ lw     $a1, 0x30($sp)
/* 1FDC */ addiu  $a0, $t0, 0x40
/* 1FE0 */ addiu  $t9, $t9, %lo(subtitlesDecodeColour)
/* 1FE4 */ jalr   $t9
/* 1FE8 */ nop
/* 1FEC */ lw     $gp, 0x18($sp)
/* 1FF0 */ lw     $ra, 0x1C($sp)
/* 1FF4 */ addiu  $sp, $sp, 0x28
/* 1FF8 */ jr     $ra
/* 1FFC */ nop

# Colour from a number: 2 bits for each part.
glabel subtitlesDecodeColour
/* 2000 */ lui    $gp, 0x0
/* 2004 */ ori    $gp, $gp, 0x0
/* 2008 */ nop
/* 200C */ addiu  $sp, $sp, -0x28
/* 2010 */ sw     $s2, 0x1C($sp)
/* 2014 */ or     $s2, $a1, $zero
/* 2018 */ sw     $ra, 0x24($sp)
/* 201C */ sw     $gp, 0x20($sp)
/* 2020 */ sw     $s1, 0x18($sp)
/* 2024 */ sw     $s0, 0x14($sp)
/* 2028 */ lw     $at, GOT_bss($gp)
/* 202C */ addiu  $t6, $zero, 0x3F
/* 2030 */ addiu  $s0, $zero, 0x2
/* 2034 */ sw     $s2, %lo(bss_7A8)($at)
/* 2038 */ negu   $s2, $s2
/* 203C */ andi   $v0, $s2, 0x3
/* 2040 */ beqz   $v0, .L2068
/* 2044 */ addiu  $s1, $a0, 0x2
/* 2048 */ addiu  $at, $zero, 0x1
/* 204C */ beq    $v0, $at, .L2070
/* 2050 */ addiu  $t7, $zero, 0x7F
/* 2054 */ addiu  $at, $zero, 0x2
/* 2058 */ beq    $v0, $at, .L2078
/* 205C */ addiu  $t8, $zero, 0xBF
/* 2060 */ b      .L2080
/* 2064 */ addiu  $t9, $zero, 0xFF
.L2068:
/* 2068 */ b      .L2084
/* 206C */ sb     $t6, 0x3($a0)
.L2070:
/* 2070 */ b      .L2084
/* 2074 */ sb     $t7, 0x3($a0)
.L2078:
/* 2078 */ b      .L2084
/* 207C */ sb     $t8, 0x3($a0)
.L2080:
/* 2080 */ sb     $t9, 0x3($a0)
.L2084:
/* 2084 */ lw     $t9, GOT_text($gp)
/* 2088 */ sra    $a0, $s2, 2
/* 208C */ or     $s2, $a0, $zero
/* 2090 */ andi   $t1, $a0, 0x3
/* 2094 */ addiu  $t9, $t9, %lo(subtitlesColourPart)
/* 2098 */ jalr   $t9
/* 209C */ or     $a0, $t1, $zero
/* 20A0 */ addiu  $s0, $s0, -0x1
/* 20A4 */ lw     $gp, 0x20($sp)
/* 20A8 */ addiu  $s1, $s1, -0x1
/* 20AC */ bgez   $s0, .L2084
/* 20B0 */ sb     $v0, 0x1($s1)
/* 20B4 */ lw     $ra, 0x24($sp)
/* 20B8 */ lw     $s0, 0x14($sp)
/* 20BC */ lw     $s1, 0x18($sp)
/* 20C0 */ lw     $s2, 0x1C($sp)
/* 20C4 */ jr     $ra
/* 20C8 */ addiu  $sp, $sp, 0x28

# 0, 0x3F, 0x7F or 0xFF from a 2-bit value.
glabel subtitlesColourPart
/* 20CC */ sw     $a0, 0x0($sp)
/* 20D0 */ andi   $t6, $a0, 0xFF
/* 20D4 */ or     $a0, $t6, $zero
/* 20D8 */ beqz   $a0, .L20F8
/* 20DC */ addiu  $at, $zero, 0x1
/* 20E0 */ beq    $a0, $at, .L2100
/* 20E4 */ addiu  $at, $zero, 0x2
/* 20E8 */ beq    $a0, $at, .L2108
/* 20EC */ addiu  $v0, $zero, 0xFF
/* 20F0 */ b      .L2110
/* 20F4 */ nop
.L20F8:
/* 20F8 */ jr     $ra
/* 20FC */ or     $v0, $zero, $zero
.L2100:
/* 2100 */ jr     $ra
/* 2104 */ addiu  $v0, $zero, 0x3F
.L2108:
/* 2108 */ jr     $ra
/* 210C */ addiu  $v0, $zero, 0x7F
.L2110:
/* 2110 */ jr     $ra
/* 2114 */ nop

# Length of this frame in milliseconds.
glabel subtitlesGetFrameTime
/* 2118 */ lui    $gp, 0x0
/* 211C */ ori    $gp, $gp, 0x0
/* 2120 */ nop
/* 2124 */ lui    $at, 0x447A
/* 2128 */ mtc1   $at, $f4
/* 212C */ lw     $at, GOT_D_8008C958($gp)
/* 2130 */ lwc1   $f6, 0x0($at)
/* 2134 */ lui    $at, 0x4270
/* 2138 */ mtc1   $at, $f10
/* 213C */ mul.s  $f8, $f4, $f6
/* 2140 */ div.s  $f0, $f8, $f10
/* 2144 */ jr     $ra
/* 2148 */ nop

# text number for one of three objects (0x438, 0x416, 0x459) from a table, else 0xCD
# export 7
glabel subtitlesGetObjectText
/* 214C */ lui    $gp, 0x0
/* 2150 */ ori    $gp, $gp, 0x0
/* 2154 */ nop
/* 2158 */ lw     $t6, GOT_data($gp)
/* 215C */ or     $v1, $zero, $zero
/* 2160 */ lw     $t6, %lo(data_1C)($t6)
/* 2164 */ beq    $a0, $t6, .L2194
/* 2168 */ nop
/* 216C */ lw     $a1, GOT_data($gp)
/* 2170 */ addiu  $a1, $a1, %lo(data_1C)
/* 2174 */ addiu  $v1, $v1, 0x1
.L2178:
/* 2178 */ sltiu  $at, $v1, 0x3
/* 217C */ beqz   $at, .L2194
/* 2180 */ sll    $t7, $v1, 3
/* 2184 */ addu   $t8, $a1, $t7
/* 2188 */ lw     $t9, 0x0($t8)
/* 218C */ bnel   $a0, $t9, .L2178
/* 2190 */ addiu  $v1, $v1, 0x1
.L2194:
/* 2194 */ lw     $a1, GOT_data($gp)
/* 2198 */ addiu  $at, $zero, 0x3
/* 219C */ bne    $v1, $at, .L21AC
/* 21A0 */ addiu  $a1, $a1, %lo(data_1C)
/* 21A4 */ jr     $ra
/* 21A8 */ addiu  $v0, $zero, 0xCD
.L21AC:
/* 21AC */ sll    $t0, $v1, 3
/* 21B0 */ addu   $t1, $a1, $t0
/* 21B4 */ lh     $v0, 0x4($t1)
/* 21B8 */ jr     $ra
/* 21BC */ nop

# changes the text number of one of these three objects
# export 8
glabel subtitlesSetObjectText
/* 21C0 */ lui    $gp, 0x0
/* 21C4 */ ori    $gp, $gp, 0x0
/* 21C8 */ nop
/* 21CC */ sw     $a1, 0x4($sp)
/* 21D0 */ sll    $t6, $a1, 16
/* 21D4 */ sra    $a1, $t6, 16
/* 21D8 */ lw     $t8, GOT_data($gp)
/* 21DC */ or     $v1, $zero, $zero
/* 21E0 */ addiu  $v0, $zero, 0x1
/* 21E4 */ lw     $t8, %lo(data_1C)($t8)
/* 21E8 */ beq    $a0, $t8, .L221C
/* 21EC */ nop
/* 21F0 */ lw     $a2, GOT_data($gp)
/* 21F4 */ addiu  $a2, $a2, %lo(data_1C)
/* 21F8 */ addiu  $v1, $v1, 0x1
.L21FC:
/* 21FC */ sltiu  $at, $v1, 0x3
/* 2200 */ beqz   $at, .L221C
/* 2204 */ nop
/* 2208 */ sll    $t9, $v1, 3
/* 220C */ addu   $t0, $a2, $t9
/* 2210 */ lw     $t1, 0x0($t0)
/* 2214 */ bnel   $a0, $t1, .L21FC
/* 2218 */ addiu  $v1, $v1, 0x1
.L221C:
/* 221C */ lw     $a2, GOT_data($gp)
/* 2220 */ addiu  $at, $zero, 0x3
/* 2224 */ bne    $v1, $at, .L2234
/* 2228 */ addiu  $a2, $a2, %lo(data_1C)
/* 222C */ jr     $ra
/* 2230 */ or     $v0, $zero, $zero
.L2234:
/* 2234 */ sll    $t2, $v1, 3
/* 2238 */ addu   $t3, $a2, $t2
/* 223C */ sh     $a1, 0x4($t3)
/* 2240 */ jr     $ra
/* 2244 */ nop

# 1: every word is drawn a second time, shifted and faded by chance
# export 9
glabel subtitlesSetShaking
/* 2248 */ lui    $gp, 0x0
/* 224C */ ori    $gp, $gp, 0x0
/* 2250 */ nop
/* 2254 */ sw     $a0, 0x0($sp)
/* 2258 */ andi   $t6, $a0, 0xFF
/* 225C */ or     $a0, $t6, $zero
/* 2260 */ lw     $at, GOT_data($gp)
/* 2264 */ addiu  $v0, $zero, 0x1
/* 2268 */ sb     $a0, %lo(data_50)($at)
/* 226C */ jr     $ra
/* 2270 */ nop
/* 2274 */ nop
/* 2278 */ nop
/* 227C */ nop

dll_rodata
ro_0:
    .asciz "subtitles error: sentence has a delay less than %d ms\n"
    .balign 4
    .asciz "Can't have more than one new line in a subtitle sentence, not enough space on screen\n"
    .balign 4
ro_90:
    .word 0x3F19999A  # 0.6f
ro_94:
    .word 0x3ECCCCCD  # 0.4f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFEFE0274
    .word 0xFEFD0275
    .word 0xFEFC0276
    .word 0xFEFB0277
    .word 0xFEFA0278
    .word 0xFEF90279
    .word 0xFFFFFFFF
data_1C:
    .word 0x00000438
    .word 0x00CC0000
    .word 0x00000416
    .word 0x00CE0000
    .word 0x00000459
    .word 0x00D10000
data_34:
    .word 0x00000000
data_38:
    .word 0x00000001
data_3C:
    .word 0x00000000
data_40:
    .word 0x00000000
data_44:
    .word 0x00000000
data_48:
    .word 0x00000000
data_4C:
    .word 0x00000000  # 0f
data_50:
    .word 0x00000000
data_54:
    .word 0x00000000
data_58:
    .word 0x00000000
data_5C:
    .word 0x01000000
data_60:
    .word 0x00000000  # 0f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x28
bss_38: .space 0x26C
bss_2A4: .space 0x26C
bss_510: .space 0x26C
bss_77C: .space 0x4
bss_780: .space 0x4
bss_784: .space 0x8
bss_78C: .space 0x4
bss_790: .space 0x4
bss_794: .space 0x4
bss_798: .space 0x4
bss_79C: .space 0x4
bss_7A0: .space 0x2
bss_7A2: .space 0x1
bss_7A3: .space 0x1
bss_7A4: .space 0x4
bss_7A8: .space 0x4
bss_7AC: .space 0x4
bss_7B0: .space 0x2
bss_7B2: .space 0x2
bss_7B4: .space 0xC
