# DLL 59 (id 0x3B): minimap (draws the map piece at the player; item 0x57D switches it)
# text 0x980, rodata 0x10, data 0xCF0, bss 0x0
.include "dll.inc"

dll_header 2, 1, 1
dll_ctor   minimap_ctor
dll_dtor   minimap_dtor
dll_export minimapCheckItem  # 0
dll_export minimapDraw  # 1
dll_header_end

dll_got
got_import texLoad, 0x10
got_import texFreeTexture, 0x14
got_import gDLL_hud, 0x18
got_import objGetPlayer, 0x1C
got_import objGetSidekick, 0x20
got_import trackGetMapAt, 0x24
got_import bitTableGet, 0x28
got_import bitTableSet, 0x2C
got_import camGetBarHeight, 0x30
got_import texDrawRectWhole, 0x34
dll_gp_relocs
    .word minimap_ctor
    .word minimap_dtor
    .word minimapCheckItem
    .word minimapDraw
dll_data_relocs
    .word data_BF8
    .word data_C00
    .word data_C08
    .word data_C10
    .word data_C18
    .word data_C20
    .word data_C28
    .word data_C30
    .word data_C38
    .word data_C40
    .word data_C48
    .word data_C50
    .word data_C58
    .word data_C60
    .word data_C68
    .word data_C70
    .word data_C78
    .word data_C80
    .word data_C88
    .word data_C90
    .word data_C98
    .word data_CA0
    .word data_CA8
    .word data_CB0
    .word data_CB8
    .word data_CC0
    .word data_CC8
    .word data_CD0
    .word data_CD8
    .word data_CE0
dll_got_end

dll_text

glabel minimap_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $a0, 0x20($sp)
/* 001C */ lw     $t9, GOT_texLoad($gp)
/* 0020 */ addiu  $a0, $zero, 0x3E1
/* 0024 */ jalr   $t9
/* 0028 */ nop
/* 002C */ lw     $gp, 0x18($sp)
/* 0030 */ addiu  $a0, $zero, 0x467
/* 0034 */ lw     $t9, GOT_texLoad($gp)
/* 0038 */ lw     $at, GOT_data($gp)
/* 003C */ jalr   $t9
/* 0040 */ sw     $v0, %lo(data_10)($at)
/* 0044 */ lw     $gp, 0x18($sp)
/* 0048 */ lw     $ra, 0x1C($sp)
/* 004C */ lw     $at, GOT_data($gp)
/* 0050 */ sw     $v0, %lo(data_14)($at)
/* 0054 */ jr     $ra
/* 0058 */ addiu  $sp, $sp, 0x20

glabel minimap_dtor
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x20
/* 006C */ sw     $ra, 0x1C($sp)
/* 0070 */ sw     $gp, 0x18($sp)
/* 0074 */ sw     $a0, 0x20($sp)
/* 0078 */ lw     $a0, GOT_data($gp)
/* 007C */ lw     $a0, %lo(data_C)($a0)
/* 0080 */ beqz   $a0, .L98
/* 0084 */ nop
/* 0088 */ lw     $t9, GOT_texFreeTexture($gp)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x18($sp)
.L98:
/* 0098 */ lw     $t9, GOT_texFreeTexture($gp)
/* 009C */ lw     $a0, GOT_data($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ lw     $a0, %lo(data_10)($a0)
/* 00A8 */ lw     $gp, 0x18($sp)
/* 00AC */ lw     $t9, GOT_texFreeTexture($gp)
/* 00B0 */ lw     $a0, GOT_data($gp)
/* 00B4 */ jalr   $t9
/* 00B8 */ lw     $a0, %lo(data_14)($a0)
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ lw     $ra, 0x1C($sp)
/* 00C4 */ lw     $at, GOT_data($gp)
/* 00C8 */ sw     $zero, %lo(data_C)($at)
/* 00CC */ lw     $at, GOT_data($gp)
/* 00D0 */ sw     $zero, %lo(data_10)($at)
/* 00D4 */ lw     $at, GOT_data($gp)
/* 00D8 */ sw     $zero, %lo(data_14)($at)
/* 00DC */ jr     $ra
/* 00E0 */ addiu  $sp, $sp, 0x20

# Switches the map on or off when item 0x57D was used.
# export 0
glabel minimapCheckItem
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x20
/* 00F4 */ sw     $ra, 0x1C($sp)
/* 00F8 */ sw     $gp, 0x18($sp)
/* 00FC */ lw     $t6, GOT_gDLL_hud($gp)
/* 0100 */ addiu  $a0, $zero, 0x57D
/* 0104 */ lw     $t6, 0x0($t6)
/* 0108 */ lw     $t7, 0x0($t6)
/* 010C */ lw     $t9, 0x20($t7)  # gDLL_hud[7]
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ beqz   $v0, .L138
/* 011C */ lw     $gp, 0x18($sp)
/* 0120 */ lw     $v0, GOT_data($gp)
/* 0124 */ addiu  $t0, $zero, 0x1
/* 0128 */ addiu  $v0, $v0, %lo(data_4)
/* 012C */ lbu    $t8, 0x0($v0)
/* 0130 */ subu   $t1, $t0, $t8
/* 0134 */ sb     $t1, 0x0($v0)
.L138:
/* 0138 */ lw     $ra, 0x1C($sp)
/* 013C */ addiu  $sp, $sp, 0x20
/* 0140 */ jr     $ra
/* 0144 */ nop

# Finds the map piece at the player and draws it with marks for player and helper.
# export 1
glabel minimapDraw
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0x68
/* 0158 */ sw     $ra, 0x34($sp)
/* 015C */ sw     $gp, 0x30($sp)
/* 0160 */ sw     $s1, 0x2C($sp)
/* 0164 */ sw     $s0, 0x28($sp)
/* 0168 */ sw     $a0, 0x68($sp)
/* 016C */ sw     $a1, 0x6C($sp)
/* 0170 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0174 */ sw     $zero, 0x5C($sp)
/* 0178 */ or     $s1, $zero, $zero
/* 017C */ sb     $zero, 0x55($sp)
/* 0180 */ jalr   $t9
/* 0184 */ sb     $zero, 0x54($sp)
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ sw     $v0, 0x64($sp)
/* 0190 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $t6, 0x64($sp)
/* 01A0 */ lw     $gp, 0x30($sp)
/* 01A4 */ lbu    $v1, 0x55($sp)
/* 01A8 */ lbu    $t1, 0x54($sp)
/* 01AC */ beqz   $t6, .L964
/* 01B0 */ sw     $v0, 0x60($sp)
/* 01B4 */ lw     $v0, 0x30($t6)
/* 01B8 */ lw     $t7, 0x64($sp)
/* 01BC */ beqz   $v0, .L1CC
/* 01C0 */ nop
/* 01C4 */ b      .L1F4
/* 01C8 */ lbu    $a0, 0xAC($v0)
.L1CC:
/* 01CC */ lw     $t9, GOT_trackGetMapAt($gp)
/* 01D0 */ lwc1   $f12, 0xC($t7)
/* 01D4 */ lwc1   $f14, 0x14($t7)
/* 01D8 */ sb     $t1, 0x54($sp)
/* 01DC */ jalr   $t9
/* 01E0 */ sb     $v1, 0x55($sp)
/* 01E4 */ lw     $gp, 0x30($sp)
/* 01E8 */ lbu    $v1, 0x55($sp)
/* 01EC */ lbu    $t1, 0x54($sp)
/* 01F0 */ andi   $a0, $v0, 0xFF
.L1F4:
/* 01F4 */ or     $v0, $a0, $zero
/* 01F8 */ lw     $a0, GOT_data($gp)
/* 01FC */ addiu  $a0, $a0, %lo(data_BF8)
/* 0200 */ sll    $t8, $v1, 3
.L204:
/* 0204 */ addu   $t9, $a0, $t8
/* 0208 */ lbu    $t6, 0x6($t9)
/* 020C */ bnel   $v0, $t6, .L220
/* 0210 */ addiu  $v1, $v1, 0x1
/* 0214 */ b      .L228
/* 0218 */ addiu  $s1, $zero, 0x1
/* 021C */ addiu  $v1, $v1, 0x1
.L220:
/* 0220 */ andi   $t7, $v1, 0xFF
/* 0224 */ or     $v1, $t7, $zero
.L228:
/* 0228 */ bnez   $s1, .L238
/* 022C */ sltiu  $at, $v1, 0x1E
/* 0230 */ bnel   $at, $zero, .L204
/* 0234 */ sll    $t8, $v1, 3
.L238:
/* 0238 */ lw     $a0, GOT_data($gp)
/* 023C */ lw     $t8, 0x64($sp)
/* 0240 */ beqz   $s1, .L570
/* 0244 */ addiu  $a0, $a0, %lo(data_BF8)
/* 0248 */ lwc1   $f4, 0x18($t8)
/* 024C */ lwc1   $f8, 0x20($t8)
/* 0250 */ lwc1   $f16, 0x1C($t8)
/* 0254 */ trunc.w.s $f6, $f4
/* 0258 */ sll    $t8, $v1, 3
/* 025C */ addu   $t2, $a0, $t8
/* 0260 */ trunc.w.s $f10, $f8
/* 0264 */ mfc1   $a2, $f6
/* 0268 */ lbu    $t9, 0x7($t2)
/* 026C */ trunc.w.s $f18, $f16
/* 0270 */ mfc1   $a3, $f10
/* 0274 */ sll    $t6, $a2, 16
/* 0278 */ sra    $a2, $t6, 16
/* 027C */ mfc1   $t0, $f18
/* 0280 */ sll    $t6, $a3, 16
/* 0284 */ sra    $a3, $t6, 16
/* 0288 */ sll    $t6, $t0, 16
/* 028C */ sra    $t0, $t6, 16
/* 0290 */ lw     $t4, 0x0($t2)
/* 0294 */ blez   $t9, .L570
/* 0298 */ or     $s1, $zero, $zero
/* 029C */ addiu  $t3, $zero, 0x12
.L2A0:
/* 02A0 */ multu  $t1, $t3
/* 02A4 */ mflo   $t6
/* 02A8 */ addu   $a1, $t4, $t6
/* 02AC */ lh     $t7, 0x0($a1)
/* 02B0 */ slt    $at, $a2, $t7
/* 02B4 */ bnel   $at, $zero, .L55C
/* 02B8 */ lbu    $t7, 0x7($t2)
/* 02BC */ lh     $t8, 0x2($a1)
/* 02C0 */ slt    $at, $a2, $t8
/* 02C4 */ beql   $at, $zero, .L55C
/* 02C8 */ lbu    $t7, 0x7($t2)
/* 02CC */ lh     $t9, 0x4($a1)
/* 02D0 */ slt    $at, $a3, $t9
/* 02D4 */ bnel   $at, $zero, .L55C
/* 02D8 */ lbu    $t7, 0x7($t2)
/* 02DC */ lh     $t6, 0x6($a1)
/* 02E0 */ slt    $at, $a3, $t6
/* 02E4 */ beql   $at, $zero, .L55C
/* 02E8 */ lbu    $t7, 0x7($t2)
/* 02EC */ lh     $t7, 0x8($a1)
/* 02F0 */ slt    $at, $t0, $t7
/* 02F4 */ bnel   $at, $zero, .L55C
/* 02F8 */ lbu    $t7, 0x7($t2)
/* 02FC */ lh     $t8, 0xA($a1)
/* 0300 */ slt    $at, $t0, $t8
/* 0304 */ beql   $at, $zero, .L55C
/* 0308 */ lbu    $t7, 0x7($t2)
/* 030C */ lhu    $a0, 0xC($a1)
/* 0310 */ lw     $t9, GOT_bitTableGet($gp)
/* 0314 */ sw     $t4, 0x4C($sp)
/* 0318 */ sw     $t2, 0x44($sp)
/* 031C */ sb     $t1, 0x54($sp)
/* 0320 */ sh     $t0, 0x56($sp)
/* 0324 */ sh     $a3, 0x58($sp)
/* 0328 */ sh     $a2, 0x5A($sp)
/* 032C */ jalr   $t9
/* 0330 */ sw     $a1, 0x3C($sp)
/* 0334 */ lw     $gp, 0x30($sp)
/* 0338 */ lw     $a1, 0x3C($sp)
/* 033C */ lh     $a2, 0x5A($sp)
/* 0340 */ lh     $a3, 0x58($sp)
/* 0344 */ lh     $t0, 0x56($sp)
/* 0348 */ lbu    $t1, 0x54($sp)
/* 034C */ lw     $t2, 0x44($sp)
/* 0350 */ addiu  $t3, $zero, 0x12
/* 0354 */ beqz   $v0, .L558
/* 0358 */ lw     $t4, 0x4C($sp)
/* 035C */ lhu    $v0, 0x10($a1)
/* 0360 */ or     $a2, $zero, $zero
/* 0364 */ addiu  $s1, $zero, 0x1
/* 0368 */ beqz   $v0, .L374
/* 036C */ addiu  $v1, $zero, 0x7FFF
/* 0370 */ sw     $v0, 0x5C($sp)
.L374:
/* 0374 */ lw     $t9, GOT_data($gp)
/* 0378 */ lw     $t9, %lo(data_0)($t9)
/* 037C */ bne    $t9, $v0, .L550
/* 0380 */ nop
/* 0384 */ lw     $t1, GOT_data($gp)
/* 0388 */ lw     $t5, GOT_data($gp)
/* 038C */ lw     $ra, GOT_data($gp)
/* 0390 */ lw     $s0, GOT_data($gp)
/* 0394 */ lbu    $a3, 0x7($t2)
/* 0398 */ addiu  $v0, $zero, -0x8000
/* 039C */ addiu  $t1, $t1, %lo(data_28)
/* 03A0 */ addiu  $t5, $t5, %lo(data_30)
/* 03A4 */ addiu  $ra, $ra, %lo(data_2C)
/* 03A8 */ addiu  $s0, $s0, %lo(data_34)
/* 03AC */ sh     $v0, 0x0($t1)
/* 03B0 */ sh     $v0, 0x0($ra)
/* 03B4 */ sh     $v1, 0x0($t5)
/* 03B8 */ blez   $a3, .L470
/* 03BC */ sh     $v1, 0x0($s0)
.L3C0:
/* 03C0 */ multu  $a2, $t3
/* 03C4 */ lw     $t7, 0x5C($sp)
/* 03C8 */ addiu  $a2, $a2, 0x1
/* 03CC */ andi   $t9, $a2, 0xFF
/* 03D0 */ mflo   $t6
/* 03D4 */ addu   $v1, $t4, $t6
/* 03D8 */ lhu    $t8, 0x10($v1)
/* 03DC */ bnel   $t7, $t8, .L468
/* 03E0 */ slt    $at, $t9, $a3
/* 03E4 */ lh     $v0, 0x0($v1)
/* 03E8 */ lh     $a0, 0x0($t5)
/* 03EC */ slt    $at, $v0, $a0
/* 03F0 */ beql   $at, $zero, .L404
/* 03F4 */ sh     $a0, 0x0($t5)
/* 03F8 */ b      .L404
/* 03FC */ sh     $v0, 0x0($t5)
/* 0400 */ sh     $a0, 0x0($t5)
.L404:
/* 0404 */ lh     $t0, 0x0($t1)
/* 0408 */ lh     $v0, 0x2($v1)
/* 040C */ slt    $at, $t0, $v0
/* 0410 */ beql   $at, $zero, .L424
/* 0414 */ sh     $t0, 0x0($t1)
/* 0418 */ b      .L424
/* 041C */ sh     $v0, 0x0($t1)
/* 0420 */ sh     $t0, 0x0($t1)
.L424:
/* 0424 */ lh     $v0, 0x4($v1)
/* 0428 */ lh     $a0, 0x0($s0)
/* 042C */ slt    $at, $v0, $a0
/* 0430 */ beql   $at, $zero, .L444
/* 0434 */ sh     $a0, 0x0($s0)
/* 0438 */ b      .L444
/* 043C */ sh     $v0, 0x0($s0)
/* 0440 */ sh     $a0, 0x0($s0)
.L444:
/* 0444 */ lh     $v0, 0x0($ra)
/* 0448 */ lh     $a0, 0x6($v1)
/* 044C */ slt    $at, $v0, $a0
/* 0450 */ beql   $at, $zero, .L464
/* 0454 */ sh     $v0, 0x0($ra)
/* 0458 */ b      .L464
/* 045C */ sh     $a0, 0x0($ra)
/* 0460 */ sh     $v0, 0x0($ra)
.L464:
/* 0464 */ slt    $at, $t9, $a3
.L468:
/* 0468 */ bnez   $at, .L3C0
/* 046C */ or     $a2, $t9, $zero
.L470:
/* 0470 */ lh     $t6, 0x0($t1)
/* 0474 */ lh     $t7, 0x0($t5)
/* 0478 */ addiu  $v1, $zero, 0x280
/* 047C */ subu   $t8, $t6, $t7
/* 0480 */ sll    $t9, $t8, 3
/* 0484 */ div    $zero, $t9, $v1
/* 0488 */ bnez   $v1, .L494
/* 048C */ nop
/* 0490 */ break  7
.L494:
/* 0494 */ addiu  $at, $zero, -0x1
/* 0498 */ bne    $v1, $at, .L4AC
/* 049C */ lui    $at, 0x8000
/* 04A0 */ bne    $t9, $at, .L4AC
/* 04A4 */ nop
/* 04A8 */ break  6
.L4AC:
/* 04AC */ lw     $at, GOT_data($gp)
/* 04B0 */ mflo   $t6
/* 04B4 */ andi   $t7, $t6, 0xFF
/* 04B8 */ sb     $t6, %lo(data_20)($at)
/* 04BC */ slti   $at, $t7, 0x19
/* 04C0 */ bnel   $at, $zero, .L4D8
/* 04C4 */ lh     $t9, 0x0($ra)
/* 04C8 */ lw     $at, GOT_data($gp)
/* 04CC */ addiu  $t8, $zero, 0x18
/* 04D0 */ sb     $t8, %lo(data_20)($at)
/* 04D4 */ lh     $t9, 0x0($ra)
.L4D8:
/* 04D8 */ lh     $t6, 0x0($s0)
/* 04DC */ subu   $t7, $t9, $t6
/* 04E0 */ sll    $t8, $t7, 3
/* 04E4 */ div    $zero, $t8, $v1
/* 04E8 */ bnez   $v1, .L4F4
/* 04EC */ nop
/* 04F0 */ break  7
.L4F4:
/* 04F4 */ addiu  $at, $zero, -0x1
/* 04F8 */ bne    $v1, $at, .L50C
/* 04FC */ lui    $at, 0x8000
/* 0500 */ bne    $t8, $at, .L50C
/* 0504 */ nop
/* 0508 */ break  6
.L50C:
/* 050C */ lw     $at, GOT_data($gp)
/* 0510 */ mflo   $t9
/* 0514 */ andi   $v0, $t9, 0xFF
/* 0518 */ sb     $t9, %lo(data_24)($at)
/* 051C */ slti   $at, $v0, 0x19
/* 0520 */ bnel   $at, $zero, .L53C
/* 0524 */ lb     $t8, 0xE($a1)
/* 0528 */ lw     $at, GOT_data($gp)
/* 052C */ sll    $t6, $v0, 1
/* 0530 */ addiu  $t7, $t6, -0x18
/* 0534 */ sb     $t7, %lo(data_24)($at)
/* 0538 */ lb     $t8, 0xE($a1)
.L53C:
/* 053C */ lw     $at, GOT_data($gp)
/* 0540 */ sb     $t8, %lo(data_18)($at)
/* 0544 */ lb     $t9, 0xF($a1)
/* 0548 */ lw     $at, GOT_data($gp)
/* 054C */ sb     $t9, %lo(data_1C)($at)
.L550:
/* 0550 */ b      .L570
/* 0554 */ nop
.L558:
/* 0558 */ lbu    $t7, 0x7($t2)
.L55C:
/* 055C */ addiu  $t1, $t1, 0x1
/* 0560 */ andi   $t6, $t1, 0xFF
/* 0564 */ slt    $at, $t6, $t7
/* 0568 */ bnez   $at, .L2A0
/* 056C */ or     $t1, $t6, $zero
.L570:
/* 0570 */ lw     $t9, GOT_bitTableSet($gp)
/* 0574 */ lw     $s0, GOT_data($gp)
/* 0578 */ addiu  $a0, $zero, 0x57D
/* 057C */ or     $a1, $s1, $zero
/* 0580 */ jalr   $t9
/* 0584 */ addiu  $s0, $s0, %lo(data_34)
/* 0588 */ lw     $gp, 0x30($sp)
/* 058C */ lw     $t8, GOT_data($gp)
/* 0590 */ lbu    $t8, %lo(data_4)($t8)
/* 0594 */ beql   $t8, $zero, .L5B8
/* 0598 */ sw     $zero, 0x5C($sp)
/* 059C */ lw     $t9, GOT_bitTableGet($gp)
/* 05A0 */ addiu  $a0, $zero, 0x58D
/* 05A4 */ jalr   $t9
/* 05A8 */ nop
/* 05AC */ beqz   $v0, .L5B8
/* 05B0 */ lw     $gp, 0x30($sp)
/* 05B4 */ sw     $zero, 0x5C($sp)
.L5B8:
/* 05B8 */ lw     $t9, GOT_camGetBarHeight($gp)
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ beqz   $v0, .L5DC
/* 05C8 */ lw     $gp, 0x30($sp)
/* 05CC */ lw     $s1, GOT_data($gp)
/* 05D0 */ sw     $zero, 0x5C($sp)
/* 05D4 */ addiu  $s1, $s1, %lo(data_8)
/* 05D8 */ sh     $zero, 0x0($s1)
.L5DC:
/* 05DC */ lw     $t6, GOT_data($gp)
/* 05E0 */ lw     $t9, 0x5C($sp)
/* 05E4 */ lw     $s1, GOT_data($gp)
/* 05E8 */ lw     $t6, %lo(data_0)($t6)
/* 05EC */ addiu  $s1, $s1, %lo(data_8)
/* 05F0 */ bnel   $t9, $t6, .L624
/* 05F4 */ lh     $t7, 0x0($s1)
/* 05F8 */ lh     $t7, 0x0($s1)
/* 05FC */ addiu  $t6, $zero, 0xFF
/* 0600 */ addiu  $t8, $t7, 0x20
/* 0604 */ sh     $t8, 0x0($s1)
/* 0608 */ lh     $t9, 0x0($s1)
/* 060C */ slti   $at, $t9, 0x100
/* 0610 */ bnez   $at, .L6BC
/* 0614 */ nop
/* 0618 */ b      .L6BC
/* 061C */ sh     $t6, 0x0($s1)
/* 0620 */ lh     $t7, 0x0($s1)
.L624:
/* 0624 */ addiu  $t8, $t7, -0x20
/* 0628 */ sh     $t8, 0x0($s1)
/* 062C */ lh     $t9, 0x0($s1)
/* 0630 */ bgez   $t9, .L6BC
/* 0634 */ nop
/* 0638 */ lw     $a1, GOT_data($gp)
/* 063C */ sh     $zero, 0x0($s1)
/* 0640 */ lw     $t6, 0x5C($sp)
/* 0644 */ lw     $a1, %lo(data_C)($a1)
/* 0648 */ beql   $a1, $zero, .L68C
/* 064C */ lw     $t8, 0x5C($sp)
/* 0650 */ bnez   $t6, .L664
/* 0654 */ nop
/* 0658 */ lh     $t7, 0x0($s1)
/* 065C */ bnel   $t7, $zero, .L68C
/* 0660 */ lw     $t8, 0x5C($sp)
.L664:
/* 0664 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0668 */ or     $a0, $a1, $zero
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x30($sp)
/* 0678 */ lw     $at, GOT_data($gp)
/* 067C */ sw     $zero, %lo(data_C)($at)
/* 0680 */ lw     $at, GOT_data($gp)
/* 0684 */ sw     $zero, %lo(data_0)($at)
/* 0688 */ lw     $t8, 0x5C($sp)
.L68C:
/* 068C */ beqz   $t8, .L6BC
/* 0690 */ nop
/* 0694 */ lw     $t9, GOT_texLoad($gp)
/* 0698 */ or     $a0, $t8, $zero
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ lw     $gp, 0x30($sp)
/* 06A8 */ lw     $t9, 0x5C($sp)
/* 06AC */ lw     $at, GOT_data($gp)
/* 06B0 */ sw     $v0, %lo(data_C)($at)
/* 06B4 */ lw     $at, GOT_data($gp)
/* 06B8 */ sw     $t9, %lo(data_0)($at)
.L6BC:
/* 06BC */ lw     $a1, GOT_data($gp)
/* 06C0 */ lw     $a1, %lo(data_C)($a1)
/* 06C4 */ beql   $a1, $zero, .L968
/* 06C8 */ or     $v0, $zero, $zero
/* 06CC */ lh     $v0, 0x0($s1)
/* 06D0 */ lw     $a0, 0x68($sp)
/* 06D4 */ beql   $v0, $zero, .L968
/* 06D8 */ or     $v0, $zero, $zero
/* 06DC */ lw     $t8, GOT_data($gp)
/* 06E0 */ lw     $t9, GOT_data($gp)
/* 06E4 */ lw     $t6, GOT_data($gp)
/* 06E8 */ lw     $t7, GOT_data($gp)
/* 06EC */ lb     $t8, %lo(data_1C)($t8)
/* 06F0 */ lbu    $t9, %lo(data_24)($t9)
/* 06F4 */ lb     $t6, %lo(data_18)($t6)
/* 06F8 */ lbu    $t7, %lo(data_20)($t7)
/* 06FC */ subu   $a3, $t8, $t9
/* 0700 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 0704 */ subu   $a2, $t6, $t7
/* 0708 */ addiu  $a2, $a2, 0x32
/* 070C */ addiu  $a3, $a3, 0xC8
/* 0710 */ sw     $zero, 0x10($sp)
/* 0714 */ sw     $zero, 0x14($sp)
/* 0718 */ sw     $v0, 0x18($sp)
/* 071C */ jalr   $t9
/* 0720 */ sw     $zero, 0x1C($sp)
/* 0724 */ lw     $gp, 0x30($sp)
/* 0728 */ lw     $t6, 0x64($sp)
/* 072C */ addiu  $t9, $zero, 0x32
/* 0730 */ lw     $t1, GOT_data($gp)
/* 0734 */ lw     $t8, GOT_data($gp)
/* 0738 */ lwc1   $f4, 0x18($t6)
/* 073C */ addiu  $t1, $t1, %lo(data_28)
/* 0740 */ lh     $t7, 0x0($t1)
/* 0744 */ lw     $at, GOT_ro($gp)
/* 0748 */ lbu    $t8, %lo(data_20)($t8)
/* 074C */ mtc1   $t7, $f6
/* 0750 */ lwc1   $f12, %lo(ro_0)($at)
/* 0754 */ subu   $t7, $t9, $t8
/* 0758 */ cvt.s.w $f8, $f6
/* 075C */ mtc1   $t7, $f18
/* 0760 */ lw     $ra, GOT_data($gp)
/* 0764 */ lui    $at, 0x4080
/* 0768 */ mtc1   $at, $f14
/* 076C */ cvt.s.w $f6, $f18
/* 0770 */ addiu  $ra, $ra, %lo(data_2C)
/* 0774 */ lh     $t8, 0x0($ra)
/* 0778 */ lw     $t7, GOT_data($gp)
/* 077C */ lwc1   $f18, 0x20($t6)
/* 0780 */ sub.s  $f10, $f4, $f8
/* 0784 */ lbu    $t7, %lo(data_24)($t7)
/* 0788 */ addiu  $t9, $zero, 0xC8
/* 078C */ lw     $a1, GOT_data($gp)
/* 0790 */ mul.s  $f16, $f10, $f12
/* 0794 */ subu   $t6, $t9, $t7
/* 0798 */ lh     $t9, 0x0($s1)
/* 079C */ sw     $zero, 0x1C($sp)
/* 07A0 */ sw     $zero, 0x14($sp)
/* 07A4 */ sw     $t9, 0x18($sp)
/* 07A8 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 07AC */ sub.s  $f4, $f6, $f16
/* 07B0 */ mtc1   $t8, $f6
/* 07B4 */ sw     $zero, 0x10($sp)
/* 07B8 */ lw     $a0, 0x68($sp)
/* 07BC */ sub.s  $f8, $f4, $f14
/* 07C0 */ lw     $a1, %lo(data_14)($a1)
/* 07C4 */ cvt.s.w $f16, $f6
/* 07C8 */ trunc.w.s $f10, $f8
/* 07CC */ sub.s  $f4, $f18, $f16
/* 07D0 */ mfc1   $a2, $f10
/* 07D4 */ mtc1   $t6, $f10
/* 07D8 */ mul.s  $f8, $f4, $f12
/* 07DC */ cvt.s.w $f6, $f10
/* 07E0 */ sub.s  $f18, $f6, $f8
/* 07E4 */ sub.s  $f16, $f18, $f14
/* 07E8 */ trunc.w.s $f4, $f16
/* 07EC */ mfc1   $a3, $f4
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ lw     $gp, 0x30($sp)
/* 07FC */ lw     $t7, 0x60($sp)
/* 0800 */ lw     $at, GOT_ro($gp)
/* 0804 */ lw     $t1, GOT_data($gp)
/* 0808 */ lw     $t5, GOT_data($gp)
/* 080C */ lwc1   $f12, %lo(ro_4)($at)
/* 0810 */ lw     $ra, GOT_data($gp)
/* 0814 */ lui    $at, 0x4080
/* 0818 */ mtc1   $at, $f14
/* 081C */ addiu  $t1, $t1, %lo(data_28)
/* 0820 */ addiu  $t5, $t5, %lo(data_30)
/* 0824 */ beqz   $t7, .L964
/* 0828 */ addiu  $ra, $ra, %lo(data_2C)
/* 082C */ lh     $t6, 0x0($t5)
/* 0830 */ lwc1   $f0, 0x18($t7)
/* 0834 */ addiu  $t8, $t6, -0x140
/* 0838 */ mtc1   $t8, $f10
/* 083C */ nop
/* 0840 */ cvt.s.w $f6, $f10
/* 0844 */ c.lt.s $f6, $f0
/* 0848 */ nop
/* 084C */ bc1fl  .L968
/* 0850 */ or     $v0, $zero, $zero
/* 0854 */ lh     $t0, 0x0($t1)
/* 0858 */ addiu  $t9, $t0, 0x140
/* 085C */ mtc1   $t9, $f8
/* 0860 */ nop
/* 0864 */ cvt.s.w $f18, $f8
/* 0868 */ c.lt.s $f0, $f18
/* 086C */ nop
/* 0870 */ bc1fl  .L968
/* 0874 */ or     $v0, $zero, $zero
/* 0878 */ lh     $t6, 0x0($s0)
/* 087C */ lwc1   $f2, 0x20($t7)
/* 0880 */ addiu  $t8, $t6, -0x140
/* 0884 */ mtc1   $t8, $f16
/* 0888 */ nop
/* 088C */ cvt.s.w $f4, $f16
/* 0890 */ c.lt.s $f4, $f2
/* 0894 */ nop
/* 0898 */ bc1fl  .L968
/* 089C */ or     $v0, $zero, $zero
/* 08A0 */ lh     $v0, 0x0($ra)
/* 08A4 */ addiu  $t9, $v0, 0x140
/* 08A8 */ mtc1   $t9, $f10
/* 08AC */ nop
/* 08B0 */ cvt.s.w $f6, $f10
/* 08B4 */ c.lt.s $f2, $f6
/* 08B8 */ nop
/* 08BC */ bc1fl  .L968
/* 08C0 */ or     $v0, $zero, $zero
/* 08C4 */ mtc1   $t0, $f16
/* 08C8 */ lw     $t7, GOT_data($gp)
/* 08CC */ addiu  $t6, $zero, 0x32
/* 08D0 */ cvt.s.w $f4, $f16
/* 08D4 */ lbu    $t7, %lo(data_20)($t7)
/* 08D8 */ lw     $t9, GOT_texDrawRectWhole($gp)
/* 08DC */ lw     $a1, GOT_data($gp)
/* 08E0 */ subu   $t8, $t6, $t7
/* 08E4 */ mtc1   $t8, $f8
/* 08E8 */ sub.s  $f10, $f0, $f4
/* 08EC */ lw     $t6, GOT_data($gp)
/* 08F0 */ addiu  $t7, $zero, 0xC8
/* 08F4 */ cvt.s.w $f18, $f8
/* 08F8 */ mul.s  $f6, $f10, $f12
/* 08FC */ lbu    $t6, %lo(data_24)($t6)
/* 0900 */ lw     $a0, 0x68($sp)
/* 0904 */ sw     $zero, 0x10($sp)
/* 0908 */ subu   $t8, $t7, $t6
/* 090C */ mtc1   $t8, $f10
/* 0910 */ lh     $t7, 0x0($s1)
/* 0914 */ sub.s  $f8, $f18, $f6
/* 0918 */ mtc1   $v0, $f6
/* 091C */ sw     $zero, 0x14($sp)
/* 0920 */ cvt.s.w $f18, $f10
/* 0924 */ sw     $zero, 0x1C($sp)
/* 0928 */ lw     $a1, %lo(data_10)($a1)
/* 092C */ sw     $t7, 0x18($sp)
/* 0930 */ sub.s  $f16, $f8, $f14
/* 0934 */ cvt.s.w $f8, $f6
/* 0938 */ trunc.w.s $f4, $f16
/* 093C */ sub.s  $f16, $f2, $f8
/* 0940 */ mfc1   $a2, $f4
/* 0944 */ mul.s  $f4, $f16, $f12
/* 0948 */ sub.s  $f10, $f18, $f4
/* 094C */ sub.s  $f6, $f10, $f14
/* 0950 */ trunc.w.s $f8, $f6
/* 0954 */ mfc1   $a3, $f8
/* 0958 */ jalr   $t9
/* 095C */ nop
/* 0960 */ lw     $gp, 0x30($sp)
.L964:
/* 0964 */ or     $v0, $zero, $zero
.L968:
/* 0968 */ lw     $ra, 0x34($sp)
/* 096C */ lw     $s0, 0x28($sp)
/* 0970 */ lw     $s1, 0x2C($sp)
/* 0974 */ jr     $ra
/* 0978 */ addiu  $sp, $sp, 0x68
/* 097C */ nop

dll_rodata
ro_0:
    .word 0x3CCCCCCD  # 0.025f
ro_4:
    .word 0x3CCCCCCD  # 0.025f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x01000000
data_8:
    .word 0x00000000
data_C:
    .word 0x00000000
data_10:
    .word 0x00000000
data_14:
    .word 0x00000000
data_18:
    .word 0x00000000
data_1C:
    .word 0x00000000
data_20:
    .word 0x00000000
data_24:
    .word 0x00000000
data_28:
    .word 0x00000000
data_2C:
    .word 0x00000000
data_30:
    .word 0x7FFF0000
data_34:
    .word 0x7FFF0000
data_38:
    .word 0xCE00D080
    .word 0xF300FD80
    .word 0x8000FB1E
    .word 0x00950000
    .word 0x03E0CB80
    .word 0xCE00F380
    .word 0xFD808000
    .word 0xFB1E0095
    .word 0x000003E0
    .word 0xC180CB80  # -16.0994f
    .word 0xF6000000
    .word 0x8000FB1E
    .word 0x00950000
    .word 0x0415C680
    .word 0xD080F100
    .word 0xF6008000
    .word 0xFB1E0095
    .word 0x00000416
    .word 0xC900D080
    .word 0xF6000000
    .word 0xFB1E7FFF
    .word 0x00950000
    .word 0x0417C400
    .word 0xC900F880
    .word 0xFD80FB1E
    .word 0x7FFF0095
    .word 0x00000418
    .word 0xBF00C400  # -0.502991f
    .word 0xF6000000
    .word 0xFB1E7FFF
    .word 0x00950000
    .word 0x04190000
data_B8:
    .word 0xE420E700
    .word 0x0C801180
    .word 0x8000FB1E
    .word 0x00950000
    .word 0x041EDF80
    .word 0xE2400F00
    .word 0x1180FA83
    .word 0xFB140095
    .word 0x0000041F
    .word 0xDF80E480
    .word 0x0C801180
    .word 0x8000FA88
    .word 0x00950000
    .word 0x0420DF80
    .word 0xE3C00780
    .word 0x14008000
    .word 0x7FFF0095
    .word 0x0000041A
    .word 0xE3C0E700
    .word 0x07801338
    .word 0x80007FFF
    .word 0x00950000
    .word 0x041ADA80
    .word 0xE2001AC0
    .word 0x1B808000
    .word 0x7FFF0095
    .word 0xF000041C
    .word 0xDE40E0C0
    .word 0x1A401B80
    .word 0x80007FFF
    .word 0x0095F000
    .word 0x041CDA80
    .word 0xDF801900
    .word 0x1B808000
    .word 0x7FFF0095
    .word 0xF000041C
    .word 0xDA80DD00
    .word 0x19001D80
    .word 0x80007FFF
    .word 0x0095F000
    .word 0x041CDA80
    .word 0xE2001900
    .word 0x1A408000
    .word 0xFB6E0095
    .word 0xF000041C
    .word 0xE080E200
    .word 0x19001B00
    .word 0x8000FB96
    .word 0x0095F000
    .word 0x041CE200
    .word 0xE7001B13
    .word 0x1E008000
    .word 0x7FFF0095
    .word 0x0000041D
    .word 0xDF80E980
    .word 0x11801E00
    .word 0x80007FFF
    .word 0x00950005
    .word 0x041B0000
data_1A4:
    .word 0xDA80DD40
    .word 0x16801940
    .word 0xF7367FFF
    .word 0x00950000
    .word 0x0442DA80
    .word 0xDF801400
    .word 0x1BC0F736
    .word 0x7FFF0095
    .word 0xFF090443
    .word 0xDF80E700
    .word 0x14002080
    .word 0xF7367FFF
    .word 0x00950000
    .word 0x0444DF08
    .word 0xE6881400
    .word 0x1B808000
    .word 0xF7360095
    .word 0x03000447
    .word 0xDA80E200
    .word 0x11801B80
    .word 0x8000F736
    .word 0x00950000
    .word 0x0445E200
    .word 0xE9801180
    .word 0x1B808000
    .word 0xF7360095
    .word 0x00000446
data_210:
    .word 0xDF80E480
    .word 0x1B802080
    .word 0x80007FFF
    .word 0x00950000
    .word 0x04410000
data_224:
    .word 0xE200EC00
    .word 0xFD800780
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0448EE80
    .word 0xF380FD80
    .word 0x02808000
    .word 0x7FFF0095
    .word 0x0000044A
    .word 0xEC00F100
    .word 0xFD800780
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0449F380
    .word 0xF880FD80
    .word 0x07808000
    .word 0x7FFF0095
    .word 0x0000044B
    .word 0xE700EE80
    .word 0x07801180
    .word 0x80007FFF
    .word 0x00950000
    .word 0x044C0000
data_280:
    .word 0xF380F880
    .word 0xFD800780
    .word 0x80007FFF
    .word 0x00950000
    .word 0x044B0000
data_294:
    .word 0xF380F880
    .word 0xFD800780
    .word 0x80007FFF
    .word 0x00950000
    .word 0x044B0000
data_2A8:
    .word 0xC900D1F4
    .word 0x43804D80  # 256.605f
    .word 0x07D07FFF
    .word 0x00950000
    .word 0x044FD080
    .word 0xD8004380
    .word 0x4D800708
    .word 0x7FFF0095
    .word 0x00000450
    .word 0xD580DD00
    .word 0x43804D80  # 256.605f
    .word 0x80000708
    .word 0x00950000
    .word 0x0451CB80
    .word 0xD0804600
    .word 0x4D808000
    .word 0x07D00095
    .word 0x0000044D
    .word 0xD080D580
    .word 0x4B005000
    .word 0x80000708
    .word 0x00950000
    .word 0x044E0000
data_304:
    .word 0xF8800000
    .word 0x3C004880  # 0.00782979f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x04520000
    .word 0x05004380
    .word 0x48808000
    .word 0x7FFF058F
    .word 0x00000454
    .word 0x00000500
    .word 0x41004880  # 8.0177f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x04530000
data_33C:
    .word 0xDD00E480
    .word 0xF100F880
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0455DD00
    .word 0xE480F880
    .word 0x00008000
    .word 0x7FFF0095
    .word 0x00000457
    .word 0xE480EE80
    .word 0xFA80FD80
    .word 0x8000FD94
    .word 0x00950000
    .word 0x0458E840
    .word 0xEE80F380
    .word 0xFD808000
    .word 0xFD760095
    .word 0x00000458
    .word 0xE480EC00
    .word 0xF100FD80
    .word 0x80007FFF
    .word 0x00950000
    .word 0x04560000
data_398:
    .word 0xDF80E200
    .word 0xF880FB00
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0459DF80
    .word 0xE480F600
    .word 0xFB00FC36
    .word 0x7FFF0095
    .word 0x00000459
    .word 0xDF80E480
    .word 0xF6000000
    .word 0x80007FFF
    .word 0x00950000
    .word 0x045A0000
data_3D0:
    .word 0xF600F880
    .word 0x41004380  # 8.01648f
    .word 0x00A07FFF
    .word 0x00950000
    .word 0x0552F600
    .word 0xF8804100
    .word 0x43808000  # 257f
    .word 0x00A00095
    .word 0x0000045F
    .word 0xEE80F600
    .word 0x43804600  # 256.547f
    .word 0x800001E0
    .word 0x00950000
    .word 0x045DEF27
    .word 0xF6004380
    .word 0x460001E0
    .word 0x7FFF0095
    .word 0x0000045D
    .word 0xF100F600
    .word 0x41004380  # 8.01648f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x045DEE80
    .word 0xF6004600
    .word 0x4D808000
    .word 0x7FFF0095
    .word 0x0000045D
    .word 0xE980F380
    .word 0x3E804600  # 0.250534f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x045CF600
    .word 0xF8804600
    .word 0x4D808000
    .word 0x7FFF0095
    .word 0x0000045E
    .word 0xF600F880
    .word 0x43804600  # 256.547f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x04640000
data_474:
    .word 0xC900D080
    .word 0x43805000  # 256.625f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0460C180
    .word 0xC9004380
    .word 0x50008000
    .word 0x7FFF0095
    .word 0x00000461
data_498:
    .word 0xEE80F600
    .word 0xDD00E200
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0501EE80
    .word 0xFB00E200
    .word 0xE7008000
    .word 0x7FFF0095
    .word 0x00000502
    .word 0xFB000500
    .word 0xE200E700
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0503EE80
    .word 0xFB00E700
    .word 0xF1008000
    .word 0x7FFF0095
    .word 0x00000504
    .word 0xFB000500
    .word 0xE700EE80
    .word 0x80007FFF
    .word 0x00950000
    .word 0x05050000
data_4F4:
    .word 0xF880FD80
    .word 0xE480E688
    .word 0xF9CA7FFF
    .word 0x009500FD
    .word 0x0508F600
    .word 0xFD80DF80
    .word 0xEC008000
    .word 0x7FFF0095
    .word 0x00000506
    .word 0xFD800A00
    .word 0xE480EC00
    .word 0x80007FFF
    .word 0x00950000
    .word 0x05070000
data_52C:
    .word 0xFB000000
    .word 0x32003700
    .word 0x8000FEB6
    .word 0x00950000
    .word 0x050CFB00
    .word 0x00003200
    .word 0x35008000
    .word 0x014A0095
    .word 0x0000050C
    .word 0xF880FD80
    .word 0x2F803C00
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0509FD80
    .word 0x05002F80
    .word 0x3C008000  # 0.00784302f
    .word 0x7FFF0095
    .word 0x0000050A
    .word 0x02800780
    .word 0x2A803200
    .word 0x80007FFF
    .word 0x00950000
    .word 0x050B0000
data_588:
    .word 0x00000500
    .word 0x48804D80
    .word 0x000A7FFF
    .word 0x00950000
    .word 0x050D0000
    .word 0x02804880
    .word 0x4D808000
    .word 0x7FFF0095
    .word 0x0000050D
    .word 0xFD800500
    .word 0x48805000
    .word 0x80007FFF
    .word 0x00950000
    .word 0x050EEC00
    .word 0xF3804D80
    .word 0x52808000
    .word 0x7FFF0095
    .word 0x00000514
    .word 0xEC00F880
    .word 0x4D805280
    .word 0x8000FF9C
    .word 0x00950000
    .word 0x0514F380
    .word 0xFD804880
    .word 0x52808000
    .word 0x7FFF0095
    .word 0x0000050F
    .word 0xFD800500
    .word 0x50005A00
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0510F880
    .word 0xFD805280
    .word 0x57808000
    .word 0x7FFF0095
    .word 0x00000511
    .word 0xF380FD80
    .word 0x52805500
    .word 0x8000008C
    .word 0x00950000
    .word 0x0511F100
    .word 0xFD805500
    .word 0x57808000
    .word 0x00000095
    .word 0x00000511
    .word 0xF100F880
    .word 0x52805A00
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0512EC00
    .word 0xF1005280
    .word 0x57808000
    .word 0x7FFF0095
    .word 0x00000513
data_660:
    .word 0x11801E00
    .word 0x57805F00
    .word 0x80000384
    .word 0x00950000
    .word 0x05151180
    .word 0x1B805000
    .word 0x57808000
    .word 0x01900095
    .word 0x00000516
    .word 0x1E002300
    .word 0x50005A00
    .word 0x80000190
    .word 0x00950000
    .word 0x05171E00
    .word 0x25805000
    .word 0x57808000
    .word 0x01900095
    .word 0x00000517
    .word 0x11801B80
    .word 0x5F006680
    .word 0x80000190
    .word 0x00950000
    .word 0x05181E00
    .word 0x25805C80
    .word 0x66808000
    .word 0x01900095
    .word 0x00000519
    .word 0x23002A80
    .word 0x57805C80
    .word 0x80007FFF
    .word 0x00950000
    .word 0x051A0F00
    .word 0x14005780
    .word 0x5F008000
    .word 0x7FFF0095
    .word 0x0000051B
data_6F0:
    .word 0xEC00F100
    .word 0xEE80F380
    .word 0xFD1C7FFF
    .word 0x00950000
    .word 0x051CE980
    .word 0xF100EE80
    .word 0xF380FC7C
    .word 0x7FFF0095
    .word 0x0000051D
    .word 0xE980F100
    .word 0xEE80F380
    .word 0xFBB47FFF
    .word 0x00950000
    .word 0x051EEC00
    .word 0xF100EE80
    .word 0xF1C88000
    .word 0xFACE0095
    .word 0x00F50520
    .word 0xEC00F100
    .word 0xF600F880
    .word 0x8000FACE
    .word 0x00950000
    .word 0x0521E980
    .word 0xF100EE80
    .word 0xF8808000
    .word 0x7FFF0095
    .word 0x0000051F
data_75C:
    .word 0x02800780
    .word 0x23002A80
    .word 0x80007FFF
    .word 0x00950000
    .word 0x05220000
data_770:
    .word 0xFB000A00
    .word 0x20802800
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0523FD80
    .word 0x07802800
    .word 0x2A808000
    .word 0x7FFF0095
    .word 0x00000524
data_794:
    .word 0xDF9AE1E7
    .word 0xE200E480
    .word 0xFC3BFD8A
    .word 0x00950000
    .word 0x052FDEED
    .word 0xE294E200
    .word 0xE480FC3B
    .word 0xFCF40095
    .word 0x0000052F
    .word 0xDD00E480
    .word 0xE200E480
    .word 0xFC3BFC90
    .word 0x00950000
    .word 0x052FDD00
    .word 0xDD80E480
    .word 0xE594FC3B
    .word 0xFD0D0095
    .word 0x0000052F
    .word 0xE400E480
    .word 0xE0EDE200
    .word 0xFC3BFD0D
    .word 0x00950000
    .word 0x052FD800
    .word 0xD940DEC0
    .word 0xE0408000
    .word 0xFC720095
    .word 0x0000052C
    .word 0xD580DA80
    .word 0xDD00E480
    .word 0x8000FC04
    .word 0x00950000
    .word 0x052CE840
    .word 0xE900E640
    .word 0xE7C08000
    .word 0xFC720095
    .word 0x0000052E
    .word 0xE700EC00
    .word 0xE200E980
    .word 0x8000FC04
    .word 0x00950000
    .word 0x052EDD00
    .word 0xE480E700
    .word 0xF100FC90
    .word 0x7FFF0095
    .word 0x00000533
    .word 0xDD00E480
    .word 0xDF80E700
    .word 0xFC907FFF
    .word 0x00950000
    .word 0x0534DF80
    .word 0xE200DD00
    .word 0xDF80FC90
    .word 0x7FFF0095
    .word 0x00000534
    .word 0xD580DA80
    .word 0xDD00E480
    .word 0xFC047FFF
    .word 0x00950000
    .word 0x0535DA80
    .word 0xDD00E2C0
    .word 0xE3C0FC86
    .word 0xFD120095
    .word 0x00000535
    .word 0xE700EC00
    .word 0xE200E980
    .word 0xFC047FFF
    .word 0x00950000
    .word 0x0536E480
    .word 0xE700E200
    .word 0xE480FC04
    .word 0x7FFF0095
    .word 0x00000536
    .word 0xDF80E200
    .word 0xDF80E480
    .word 0x80007FFF
    .word 0x00950000
    .word 0x052DE480
    .word 0xE980DD00
    .word 0xE9808000
    .word 0x7FFF0095
    .word 0x00000530
    .word 0xDA80E480
    .word 0xDA80DF80
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0531D800
    .word 0xDD00DF80
    .word 0xE9808000
    .word 0x7FFF0095
    .word 0x00000532
data_8FC:
    .word 0xD080D2E0
    .word 0xF100F380
    .word 0x8000FA4C
    .word 0x00950000
    .word 0x0558D080
    .word 0xD300F380
    .word 0xF8808000
    .word 0x7FFF0095
    .word 0x00000558
    .word 0xD800DF80
    .word 0xF600FD80
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0555D080
    .word 0xD800F600
    .word 0xFD808000
    .word 0x7FFF0095
    .word 0x00000556
    .word 0xD080DA80
    .word 0xEC00F600
    .word 0x80007FFF
    .word 0x00950000
    .word 0x05570000
data_958:
    .word 0x0A000C80
    .word 0x41004380  # 8.01648f
    .word 0x8000FF60
    .word 0x00950000
    .word 0x05391400
    .word 0x16804100
    .word 0x46008000  # 8224f
    .word 0xFF88083D
    .word 0x0000053A
    .word 0x0F001400
    .word 0x43804600  # 256.547f
    .word 0x8000FFB0
    .word 0x00950000
    .word 0x053B0D00
    .word 0x0F0046C0
    .word 0x48808000
    .word 0xFF880095
    .word 0x0000053C
    .word 0x0C800F00
    .word 0x48804B00
    .word 0xFF387FFF
    .word 0x00950000
    .word 0x053C0A00
    .word 0x0F004100
    .word 0x43808000  # 257f
    .word 0x7FFF0839
    .word 0x00000537
    .word 0x0A000F00
    .word 0x3C004100  # 0.007828f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x05370F00
    .word 0x19003C00
    .word 0x43808000  # 257f
    .word 0xFF6A0095
    .word 0x00000538
    .word 0x0C801900
    .word 0x3C004100  # 0.007828f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x053D0780
    .word 0x0A003E80
    .word 0x41008000  # 8.03125f
    .word 0x7FFF0095
    .word 0x0000053E
    .word 0x05000C80
    .word 0x41004D80  # 8.01892f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x053F0C80
    .word 0x14004100
    .word 0x4D808000
    .word 0x7FFF0095
    .word 0x00000540
    .word 0x14001900
    .word 0x41004D80  # 8.01892f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x05410000
data_A44:
    .word 0xE700EE80
    .word 0x48804B00
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0559DD00
    .word 0xE7004600
    .word 0x4B008000
    .word 0x7FFF0095
    .word 0x0000055A
    .word 0xDD00E700
    .word 0x3C004600  # 0.00782919f
    .word 0x80007FFF
    .word 0x00950000
    .word 0x055BE200
    .word 0xE4803700
    .word 0x3C008000  # 0.00784302f
    .word 0x7FFF0095
    .word 0x0000055C
data_A8C:
    .word 0x00000280
    .word 0x07800A00
    .word 0x8000193C
    .word 0x00950000
    .word 0x0543FB00
    .word 0x05000500
    .word 0x0F008000
    .word 0x7FFF0095
    .word 0x00000542
    .word 0x05000780
    .word 0x0C801900
    .word 0x80007FFF
    .word 0x00950000
    .word 0x05440280
    .word 0x05000F00
    .word 0x19008000
    .word 0x7FFF0095
    .word 0x00000545
    .word 0x02800500
    .word 0x16801900
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0546F600
    .word 0x02800F00
    .word 0x16808000
    .word 0x7FFF0095
    .word 0x00000547
    .word 0xF380F880
    .word 0x0F001680
    .word 0x80007FFF
    .word 0x00950000
    .word 0x0548F600
    .word 0xFD800780
    .word 0x11808000
    .word 0x7FFF0095
    .word 0x00000549
    .word 0xF600FD80
    .word 0x0C801180
    .word 0x80007FFF
    .word 0x00950000
    .word 0x054A0000
data_B30:
    .word 0x32003700
    .word 0x02800940
    .word 0x01AE0316
    .word 0x00950000
    .word 0x05513200
    .word 0x34800940
    .word 0x0A0001AE
    .word 0x03160095
    .word 0x00000551
    .word 0x34803700
    .word 0x02800340
    .word 0x02BC0316
    .word 0x00950000
    .word 0x05513200
    .word 0x3700FD80
    .word 0x050002EE
    .word 0x7FFF0095
    .word 0x00000553
    .word 0x32003700
    .word 0x05000C80
    .word 0x02267FFF
    .word 0x00950000
    .word 0x05543480
    .word 0x3700FD80
    .word 0x02800172
    .word 0x7FFF0095
    .word 0x00000550
    .word 0x32003E80
    .word 0x02800A00
    .word 0x80007FFF
    .word 0x00950000
    .word 0x054D3200
    .word 0x3980FD80
    .word 0x05008000
    .word 0x7FFF0095
    .word 0x0000054B
    .word 0x2A803200
    .word 0x00000780
    .word 0x80007FFF
    .word 0x00950000
    .word 0x054C2800
    .word 0x32000780
    .word 0x11808000
    .word 0x7FFF0095
    .word 0x0000054E
    .word 0x32003E80
    .word 0x0A001180
    .word 0x80007FFF
    .word 0x00950000
    .word 0x054F0000
data_BF8:
    .word data_38
    .word 0x059D0407
data_C00:
    .word data_B8
    .word 0x059E130D
data_C08:
    .word data_B8
    .word 0x059E2E0D
data_C10:
    .word data_1A4
    .word 0x059F1B06
data_C18:
    .word data_210
    .word 0x059F1C01
data_C20:
    .word data_224
    .word 0x05A00A05
data_C28:
    .word data_280
    .word 0x00951901
data_C30:
    .word data_294
    .word 0x0095FF01
data_C38:
    .word data_2A8
    .word 0x05A10C05
data_C40:
    .word data_2A8
    .word 0x05A11005
data_C48:
    .word data_2A8
    .word 0x05A10F05
data_C50:
    .word data_304
    .word 0x05A20E03
data_C58:
    .word data_33C
    .word 0x05A30705
data_C60:
    .word data_398
    .word 0x05A30803
data_C68:
    .word data_3D0
    .word 0x05A40609
data_C70:
    .word data_474
    .word 0x05A12B02
data_C78:
    .word data_498
    .word 0x07DD0205
data_C80:
    .word data_4F4
    .word 0x07DE3403
data_C88:
    .word data_52C
    .word 0x07E00905
data_C90:
    .word data_588
    .word 0x07E1260C
data_C98:
    .word data_660
    .word 0x07E50308
data_CA0:
    .word data_6F0
    .word 0x07E62506
data_CA8:
    .word data_75C
    .word 0x07E93201
data_CB0:
    .word data_770
    .word 0x07E91502
data_CB8:
    .word data_794
    .word 0x082E0D14
data_CC0:
    .word data_8FC
    .word 0x08322305
data_CC8:
    .word data_958
    .word 0x082F1D0D
data_CD0:
    .word data_A44
    .word 0x08351204
data_CD8:
    .word data_B30
    .word 0x08310B0B
data_CE0:
    .word data_A8C
    .word 0x08301709
    .word 0x00000000
    .word 0x00000000
