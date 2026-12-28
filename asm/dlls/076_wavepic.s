# DLL 76 (id 0x4C): wavepic (pictures cut into waving pieces)
# text 0x2840, rodata 0x10, data 0x2D0, bss 0x30
.include "dll.inc"

dll_header 3, 1, 1
dll_ctor   wavepic_ctor
dll_dtor   wavepic_dtor
dll_export wavepicCreate  # 0
dll_export wavepicUpdate  # 1
dll_export wavepicDraw  # 2
dll_header_end

dll_got
got_import texFree, 0x10
got_import mmFree, 0x14
got_import mmAlloc, 0x18
got_import func_8003CD7C, 0x1C
got_import mathRnd, 0x20
got_import D_8008C950, 0x24
got_import sinCosF_A, 0x28
got_import camGetView, 0x2C
got_import camSetActive, 0x30
got_import func_800013F0, 0x34
got_import camSetFov, 0x38
got_import camSetAspect, 0x3C
got_import camSetOrtho, 0x40
got_import texDrawRects, 0x44
got_import vec3fRotate, 0x48
got_import camPushTransform, 0x4C
got_import dlSetPrimColour, 0x50
got_import dlSetEnvColour, 0x54
got_import dlClearGeometryFlags, 0x58
got_import dlSetGeometryMode, 0x5C
got_import dlSetCombine, 0x60
got_import dlSetOtherMode, 0x64
got_import dlTriangles, 0x68
got_import texSetup, 0x6C
got_import D_800BCE30, 0x70
got_import camApply, 0x74
dll_gp_relocs
    .word wavepic_ctor
    .word wavepic_dtor
    .word wavepicCreate
    .word wavepicUpdate
    .word wavepicDraw
dll_data_relocs
dll_got_end

dll_text

glabel wavepic_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ lw     $v0, GOT_bss($gp)
/* 0018 */ addiu  $v1, $v1, %lo(bss_8)
/* 001C */ addiu  $v0, $v0, %lo(bss_28)
.L20:
/* 0020 */ addiu  $v1, $v1, 0x10
/* 0024 */ sw     $zero, -0xC($v1)
/* 0028 */ sw     $zero, -0x8($v1)
/* 002C */ sw     $zero, -0x4($v1)
/* 0030 */ bne    $v1, $v0, .L20
/* 0034 */ sw     $zero, -0x10($v1)
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ sb     $zero, %lo(bss_0)($at)
/* 0040 */ jr     $ra
/* 0044 */ nop

glabel wavepic_dtor
/* 0048 */ lui    $gp, 0x0
/* 004C */ ori    $gp, $gp, 0x0
/* 0050 */ nop
/* 0054 */ addiu  $sp, $sp, -0x30
/* 0058 */ sw     $ra, 0x2C($sp)
/* 005C */ sw     $gp, 0x28($sp)
/* 0060 */ sw     $s3, 0x24($sp)
/* 0064 */ sw     $s2, 0x20($sp)
/* 0068 */ sw     $s1, 0x1C($sp)
/* 006C */ sw     $s0, 0x18($sp)
/* 0070 */ sw     $a0, 0x30($sp)
/* 0074 */ lw     $s2, GOT_bss($gp)
/* 0078 */ lw     $s3, GOT_bss($gp)
/* 007C */ addiu  $s2, $s2, %lo(bss_8)
/* 0080 */ addiu  $s3, $s3, %lo(bss_28)
/* 0084 */ lw     $a0, 0x0($s2)
.L88:
/* 0088 */ beql   $a0, $zero, .L124
/* 008C */ addiu  $s2, $s2, 0x4
/* 0090 */ lw     $t6, 0xC($a0)
/* 0094 */ andi   $t7, $t6, 0x1
/* 0098 */ beqz   $t7, .L10C
/* 009C */ nop
/* 00A0 */ lw     $a1, 0x8($a0)
/* 00A4 */ beqz   $a1, .L10C
/* 00A8 */ nop
/* 00AC */ lbu    $t8, 0x34($a0)
/* 00B0 */ or     $s0, $a1, $zero
/* 00B4 */ or     $s1, $zero, $zero
/* 00B8 */ blez   $t8, .LF4
/* 00BC */ nop
.LC0:
/* 00C0 */ lw     $t9, GOT_texFree($gp)
/* 00C4 */ lw     $a0, 0x0($s0)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $a0, 0x0($s2)
/* 00D4 */ addiu  $s1, $s1, 0x1
/* 00D8 */ lw     $gp, 0x28($sp)
/* 00DC */ lbu    $t9, 0x34($a0)
/* 00E0 */ addiu  $s0, $s0, 0xC
/* 00E4 */ slt    $at, $s1, $t9
/* 00E8 */ bnez   $at, .LC0
/* 00EC */ nop
/* 00F0 */ lw     $a1, 0x8($a0)
.LF4:
/* 00F4 */ lw     $t9, GOT_mmFree($gp)
/* 00F8 */ or     $a0, $a1, $zero
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ lw     $a0, 0x0($s2)
.L10C:
/* 010C */ lw     $t9, GOT_mmFree($gp)
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x28($sp)
/* 011C */ sw     $zero, 0x0($s2)
/* 0120 */ addiu  $s2, $s2, 0x4
.L124:
/* 0124 */ bnel   $s2, $s3, .L88
/* 0128 */ lw     $a0, 0x0($s2)
/* 012C */ lw     $ra, 0x2C($sp)
/* 0130 */ lw     $s0, 0x18($sp)
/* 0134 */ lw     $s1, 0x1C($sp)
/* 0138 */ lw     $s2, 0x20($sp)
/* 013C */ lw     $s3, 0x24($sp)
/* 0140 */ jr     $ra
/* 0144 */ addiu  $sp, $sp, 0x30

# Creates an effect of pictures cut into waving pieces, in one of 8 places.
# export 0
glabel wavepicCreate
/* 0148 */ lui    $gp, 0x0
/* 014C */ ori    $gp, $gp, 0x0
/* 0150 */ nop
/* 0154 */ addiu  $sp, $sp, -0xB8
/* 0158 */ sw     $s3, 0x20($sp)
/* 015C */ sll    $s3, $a3, 16
/* 0160 */ sra    $t6, $s3, 16
/* 0164 */ sw     $s4, 0x24($sp)
/* 0168 */ sw     $s2, 0x1C($sp)
/* 016C */ sw     $s1, 0x18($sp)
/* 0170 */ andi   $s1, $a2, 0xFF
/* 0174 */ or     $s2, $a0, $zero
/* 0178 */ or     $s4, $a1, $zero
/* 017C */ or     $s3, $t6, $zero
/* 0180 */ sw     $ra, 0x3C($sp)
/* 0184 */ sw     $fp, 0x38($sp)
/* 0188 */ sw     $gp, 0x34($sp)
/* 018C */ sw     $s7, 0x30($sp)
/* 0190 */ sw     $s6, 0x2C($sp)
/* 0194 */ sw     $s5, 0x28($sp)
/* 0198 */ sw     $s0, 0x14($sp)
/* 019C */ sw     $a2, 0xC0($sp)
/* 01A0 */ sw     $a3, 0xC4($sp)
/* 01A4 */ lbu    $v1, 0xDF($sp)
/* 01A8 */ lw     $t8, GOT_bss($gp)
/* 01AC */ or     $v0, $zero, $zero
/* 01B0 */ sll    $t7, $v1, 2
/* 01B4 */ addiu  $t8, $t8, %lo(bss_8)
/* 01B8 */ addu   $s0, $t7, $t8
/* 01BC */ lw     $t9, 0x0($s0)
/* 01C0 */ addiu  $a0, $zero, 0x3C
/* 01C4 */ sw     $v1, 0xB4($sp)
/* 01C8 */ bnez   $t9, .LD60
/* 01CC */ nop
/* 01D0 */ lw     $t9, GOT_mmAlloc($gp)
/* 01D4 */ addiu  $a1, $zero, 0x13
/* 01D8 */ or     $a2, $zero, $zero
/* 01DC */ jalr   $t9
/* 01E0 */ sw     $v1, 0x74($sp)
/* 01E4 */ mtc1   $zero, $f0
/* 01E8 */ lw     $a3, 0xD4($sp)
/* 01EC */ lw     $gp, 0x34($sp)
/* 01F0 */ sw     $v0, 0x0($s0)
/* 01F4 */ swc1   $f0, 0x38($v0)
/* 01F8 */ lw     $t1, 0x0($s0)
/* 01FC */ lui    $at, 0x3F80
/* 0200 */ mtc1   $at, $f4
/* 0204 */ sw     $s2, 0x14($t1)
/* 0208 */ lw     $a0, 0x0($s0)
/* 020C */ lw     $t2, 0x14($a0)
/* 0210 */ sw     $t2, 0x10($a0)
/* 0214 */ lw     $t3, 0x0($s0)
/* 0218 */ sll    $a0, $s1, 2
/* 021C */ subu   $a0, $a0, $s1
/* 0220 */ sw     $a3, 0xC($t3)
/* 0224 */ lw     $t4, 0x0($s0)
/* 0228 */ sll    $a0, $a0, 2
/* 022C */ sb     $s1, 0x34($t4)
/* 0230 */ lw     $t5, 0x0($s0)
/* 0234 */ swc1   $f4, 0x18($t5)
/* 0238 */ lw     $t6, 0x0($s0)
/* 023C */ swc1   $f0, 0x1C($t6)
/* 0240 */ lw     $t7, 0x0($s0)
/* 0244 */ sh     $s3, 0x2C($t7)
/* 0248 */ lw     $t9, 0x0($s0)
/* 024C */ lh     $t8, 0xCA($sp)
/* 0250 */ sh     $t8, 0x2E($t9)
/* 0254 */ lw     $t1, 0x0($s0)
/* 0258 */ lwc1   $f6, 0xCC($sp)
/* 025C */ swc1   $f6, 0x20($t1)
/* 0260 */ lw     $t2, 0x0($s0)
/* 0264 */ sw     $zero, 0x0($t2)
/* 0268 */ lw     $t3, 0x0($s0)
/* 026C */ lw     $v1, 0xD0($sp)
/* 0270 */ sw     $zero, 0x4($t3)
/* 0274 */ lw     $t4, 0x0($s0)
/* 0278 */ sh     $zero, 0x32($t4)
/* 027C */ lw     $t6, 0x0($s0)
/* 0280 */ lbu    $t5, 0xDB($sp)
/* 0284 */ beqz   $v1, .L2C0
/* 0288 */ sb     $t5, 0x36($t6)
/* 028C */ lbu    $t7, 0x0($v1)
/* 0290 */ lw     $t8, 0x0($s0)
/* 0294 */ sh     $t7, 0x24($t8)
/* 0298 */ lw     $t1, 0x0($s0)
/* 029C */ lbu    $t9, 0x1($v1)
/* 02A0 */ sh     $t9, 0x26($t1)
/* 02A4 */ lw     $t3, 0x0($s0)
/* 02A8 */ lbu    $t2, 0x2($v1)
/* 02AC */ sh     $t2, 0x28($t3)
/* 02B0 */ lw     $t5, 0x0($s0)
/* 02B4 */ lbu    $t4, 0x3($v1)
/* 02B8 */ b      .L2E4
/* 02BC */ sh     $t4, 0x2A($t5)
.L2C0:
/* 02C0 */ lw     $t6, 0x0($s0)
/* 02C4 */ addiu  $v0, $zero, 0xFF
/* 02C8 */ sh     $v0, 0x24($t6)
/* 02CC */ lw     $t7, 0x0($s0)
/* 02D0 */ sh     $v0, 0x26($t7)
/* 02D4 */ lw     $t8, 0x0($s0)
/* 02D8 */ sh     $v0, 0x28($t8)
/* 02DC */ lw     $t9, 0x0($s0)
/* 02E0 */ sh     $v0, 0x2A($t9)
.L2E4:
/* 02E4 */ andi   $t1, $a3, 0x1
/* 02E8 */ beqz   $t1, .L43C
/* 02EC */ andi   $t2, $a3, 0x2
/* 02F0 */ lw     $t9, GOT_mmAlloc($gp)
/* 02F4 */ addiu  $a0, $a0, 0xC
/* 02F8 */ addiu  $a1, $zero, 0x13
/* 02FC */ jalr   $t9
/* 0300 */ or     $a2, $zero, $zero
/* 0304 */ lw     $t2, 0x0($s0)
/* 0308 */ lw     $gp, 0x34($sp)
/* 030C */ sw     $v0, 0x8($t2)
/* 0310 */ lw     $a0, 0x0($s0)
/* 0314 */ lw     $a1, 0x8($a0)
/* 0318 */ bnel   $a1, $zero, .L32C
/* 031C */ lbu    $t3, 0x34($a0)
/* 0320 */ b      .LD74
/* 0324 */ addiu  $v0, $zero, -0x1
/* 0328 */ lbu    $t3, 0x34($a0)
.L32C:
/* 032C */ or     $s1, $a1, $zero
/* 0330 */ or     $a2, $zero, $zero
/* 0334 */ blez   $t3, .L3A8
/* 0338 */ lw     $t4, 0xB4($sp)
/* 033C */ lw     $t6, GOT_bss($gp)
/* 0340 */ sll    $t5, $t4, 2
/* 0344 */ or     $s2, $s4, $zero
/* 0348 */ addiu  $t6, $t6, %lo(bss_8)
/* 034C */ addu   $t7, $t5, $t6
/* 0350 */ sw     $t7, 0x68($sp)
/* 0354 */ sw     $zero, 0xB0($sp)
.L358:
/* 0358 */ lw     $t9, GOT_func_8003CD7C($gp)
/* 035C */ or     $a0, $s2, $zero
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $v1, 0xB0($sp)
/* 036C */ lw     $gp, 0x34($sp)
/* 0370 */ sw     $v0, 0x0($s1)
/* 0374 */ sw     $zero, 0x4($s1)
/* 0378 */ lw     $t8, 0x68($sp)
/* 037C */ addiu  $v1, $v1, 0x1
/* 0380 */ sw     $v1, 0xB0($sp)
/* 0384 */ lw     $t9, 0x0($t8)
/* 0388 */ addiu  $s2, $s2, 0x1
/* 038C */ addiu  $s1, $s1, 0xC
/* 0390 */ lbu    $t1, 0x34($t9)
/* 0394 */ slt    $at, $v1, $t1
/* 0398 */ bnez   $at, .L358
/* 039C */ nop
/* 03A0 */ sw     $zero, 0xB0($sp)
/* 03A4 */ or     $a2, $zero, $zero
.L3A8:
/* 03A8 */ sw     $zero, 0x0($s1)
/* 03AC */ lw     $a0, 0x0($s0)
/* 03B0 */ lbu    $v1, 0x34($a0)
/* 03B4 */ lw     $s1, 0x8($a0)
/* 03B8 */ bgez   $v1, .L3C8
/* 03BC */ sra    $a1, $v1, 1
/* 03C0 */ addiu  $at, $v1, 0x1
/* 03C4 */ sra    $a1, $at, 1
.L3C8:
/* 03C8 */ negu   $a1, $a1
/* 03CC */ lw     $t2, 0x0($s1)
/* 03D0 */ blez   $v1, .LD58
/* 03D4 */ lbu    $a3, 0x0($t2)
/* 03D8 */ multu  $a1, $a3
/* 03DC */ lw     $t3, 0xB4($sp)
/* 03E0 */ lw     $t5, GOT_bss($gp)
/* 03E4 */ sll    $t4, $t3, 2
/* 03E8 */ addiu  $t5, $t5, %lo(bss_8)
/* 03EC */ addu   $v1, $t4, $t5
/* 03F0 */ mflo   $v0
/* 03F4 */ nop
/* 03F8 */ nop
/* 03FC */ lw     $t6, 0x0($s1)
.L400:
/* 0400 */ addiu  $a2, $a2, 0x1
/* 0404 */ addiu  $a1, $a1, 0x1
/* 0408 */ lbu    $t7, 0x1($t6)
/* 040C */ sh     $v0, 0x8($s1)
/* 0410 */ addu   $v0, $v0, $a3
/* 0414 */ negu   $t8, $t7
/* 0418 */ sh     $t8, 0xA($s1)
/* 041C */ lw     $t9, 0x0($v1)
/* 0420 */ addiu  $s1, $s1, 0xC
/* 0424 */ lbu    $t1, 0x34($t9)
/* 0428 */ slt    $at, $a2, $t1
/* 042C */ bnel   $at, $zero, .L400
/* 0430 */ lw     $t6, 0x0($s1)
/* 0434 */ b      .LD5C
/* 0438 */ addiu  $v0, $zero, 0x1
.L43C:
/* 043C */ beqz   $t2, .LD58
/* 0440 */ sll    $a0, $s1, 2
/* 0444 */ lw     $t9, GOT_mmAlloc($gp)
/* 0448 */ subu   $a0, $a0, $s1
/* 044C */ sll    $a0, $a0, 2
/* 0450 */ addiu  $a0, $a0, 0xC
/* 0454 */ addiu  $a1, $zero, 0x13
/* 0458 */ jalr   $t9
/* 045C */ or     $a2, $zero, $zero
/* 0460 */ lw     $t3, 0x0($s0)
/* 0464 */ lw     $gp, 0x34($sp)
/* 0468 */ sw     $v0, 0x8($t3)
/* 046C */ lw     $a0, 0x0($s0)
/* 0470 */ lw     $t4, 0xD4($sp)
/* 0474 */ lw     $a1, 0x8($a0)
/* 0478 */ andi   $t5, $t4, 0x2000
/* 047C */ bnel   $a1, $zero, .L490
/* 0480 */ lbu    $v1, 0x34($a0)
/* 0484 */ b      .LD74
/* 0488 */ addiu  $v0, $zero, -0x1
/* 048C */ lbu    $v1, 0x34($a0)
.L490:
/* 0490 */ or     $s1, $a1, $zero
/* 0494 */ sw     $t5, 0x64($sp)
/* 0498 */ bgez   $v1, .L4A8
/* 049C */ sra    $v0, $v1, 1
/* 04A0 */ addiu  $at, $v1, 0x1
/* 04A4 */ sra    $v0, $at, 1
.L4A8:
/* 04A8 */ negu   $v0, $v0
/* 04AC */ bnez   $t5, .L55C
/* 04B0 */ addiu  $v0, $v0, -0x1
/* 04B4 */ blez   $v1, .L590
/* 04B8 */ sw     $zero, 0xB0($sp)
/* 04BC */ lw     $t6, 0xB4($sp)
/* 04C0 */ lw     $t8, GOT_bss($gp)
/* 04C4 */ or     $s2, $s4, $zero
/* 04C8 */ sll    $t7, $t6, 2
/* 04CC */ addiu  $t8, $t8, %lo(bss_8)
/* 04D0 */ addu   $t9, $t7, $t8
/* 04D4 */ sw     $t9, 0x68($sp)
/* 04D8 */ sw     $v0, 0xA0($sp)
.L4DC:
/* 04DC */ lw     $t9, GOT_func_8003CD7C($gp)
/* 04E0 */ or     $a0, $s2, $zero
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $v1, 0xA0($sp)
/* 04F0 */ lw     $a0, 0xB0($sp)
/* 04F4 */ lw     $gp, 0x34($sp)
/* 04F8 */ sw     $v0, 0x0($s1)
/* 04FC */ lbu    $t1, 0x1($v0)
/* 0500 */ addiu  $a0, $a0, 0x1
/* 0504 */ addiu  $s2, $s2, 0x1
/* 0508 */ negu   $t2, $t1
/* 050C */ sh     $t2, 0xA($s1)
/* 0510 */ lbu    $t3, 0x0($v0)
/* 0514 */ sw     $zero, 0x4($s1)
/* 0518 */ addiu  $s1, $s1, 0xC
/* 051C */ addiu  $t4, $t3, -0x1
/* 0520 */ multu  $t4, $v1
/* 0524 */ addiu  $v1, $v1, 0x1
/* 0528 */ mflo   $t5
/* 052C */ sh     $t5, -0x4($s1)
/* 0530 */ lw     $t6, 0x68($sp)
/* 0534 */ sw     $a0, 0xB0($sp)
/* 0538 */ sw     $v1, 0xA0($sp)
/* 053C */ lw     $t7, 0x0($t6)
/* 0540 */ lbu    $t8, 0x34($t7)
/* 0544 */ slt    $at, $a0, $t8
/* 0548 */ bnez   $at, .L4DC
/* 054C */ nop
/* 0550 */ lw     $t9, 0x0($s0)
/* 0554 */ b      .L590
/* 0558 */ lbu    $v1, 0x34($t9)
.L55C:
/* 055C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0560 */ or     $a0, $s4, $zero
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $gp, 0x34($sp)
/* 0570 */ addiu  $t1, $zero, -0x3F
/* 0574 */ addiu  $t2, $zero, 0x3F
/* 0578 */ sw     $v0, 0x0($s1)
/* 057C */ sh     $t1, 0xA($s1)
/* 0580 */ sh     $t2, 0x8($s1)
/* 0584 */ sw     $zero, 0x4($s1)
/* 0588 */ lw     $t3, 0x0($s0)
/* 058C */ lbu    $v1, 0x34($t3)
.L590:
/* 0590 */ lw     $t9, GOT_mmAlloc($gp)
/* 0594 */ sll    $a0, $v1, 10
/* 0598 */ addiu  $a1, $zero, 0x13
/* 059C */ jalr   $t9
/* 05A0 */ or     $a2, $zero, $zero
/* 05A4 */ lw     $t4, 0x0($s0)
/* 05A8 */ lw     $gp, 0x34($sp)
/* 05AC */ addiu  $a1, $zero, 0x13
/* 05B0 */ sw     $v0, 0x0($t4)
/* 05B4 */ lw     $t5, 0x0($s0)
/* 05B8 */ lw     $t9, GOT_mmAlloc($gp)
/* 05BC */ or     $a2, $zero, $zero
/* 05C0 */ lbu    $a0, 0x34($t5)
/* 05C4 */ sll    $t6, $a0, 2
/* 05C8 */ addu   $t6, $t6, $a0
/* 05CC */ sll    $t6, $t6, 3
/* 05D0 */ addu   $t6, $t6, $a0
/* 05D4 */ jalr   $t9
/* 05D8 */ sll    $a0, $t6, 5
/* 05DC */ lw     $t7, 0x0($s0)
/* 05E0 */ lw     $gp, 0x34($sp)
/* 05E4 */ sw     $v0, 0x4($t7)
/* 05E8 */ lw     $t8, 0x0($s0)
/* 05EC */ sb     $zero, 0x35($t8)
/* 05F0 */ lw     $a0, 0x0($s0)
/* 05F4 */ lw     $t9, 0x4($a0)
/* 05F8 */ beqz   $t9, .L60C
/* 05FC */ nop
/* 0600 */ lw     $t1, 0x0($a0)
/* 0604 */ bnez   $t1, .L614
/* 0608 */ nop
.L60C:
/* 060C */ b      .LD74
/* 0610 */ addiu  $v0, $zero, -0x1
.L614:
/* 0614 */ lw     $s6, GOT_data($gp)
/* 0618 */ sw     $zero, 0xA4($sp)
/* 061C */ addiu  $s7, $zero, 0xFF
/* 0620 */ addiu  $s6, $s6, %lo(data_2AC)
.L624:
/* 0624 */ lw     $a0, 0x0($s0)
/* 0628 */ sw     $zero, 0x88($sp)
/* 062C */ or     $a2, $zero, $zero
/* 0630 */ lbu    $v1, 0x34($a0)
/* 0634 */ lbu    $v0, 0x36($a0)
/* 0638 */ sw     $zero, 0x78($sp)
/* 063C */ sw     $zero, 0xB0($sp)
/* 0640 */ div    $zero, $v1, $v0
/* 0644 */ bnez   $v0, .L650
/* 0648 */ nop
/* 064C */ break  7
.L650:
/* 0650 */ addiu  $at, $zero, -0x1
/* 0654 */ bne    $v0, $at, .L668
/* 0658 */ lui    $at, 0x8000
/* 065C */ bne    $v1, $at, .L668
/* 0660 */ nop
/* 0664 */ break  6
.L668:
/* 0668 */ mflo   $a1
/* 066C */ addiu  $t4, $zero, -0x140
/* 0670 */ bgez   $a1, .L680
/* 0674 */ sra    $t2, $a1, 1
/* 0678 */ addiu  $at, $a1, 0x1
/* 067C */ sra    $t2, $at, 1
.L680:
/* 0680 */ or     $a1, $v0, $zero
/* 0684 */ bgez   $v1, .L698
/* 0688 */ andi   $t3, $v1, 0x1
/* 068C */ beqz   $t3, .L698
/* 0690 */ nop
/* 0694 */ addiu  $t3, $t3, -0x2
.L698:
/* 0698 */ beql   $t3, $zero, .L6A8
/* 069C */ lbu    $v0, 0x35($a0)
/* 06A0 */ sw     $t4, 0x88($sp)
/* 06A4 */ lbu    $v0, 0x35($a0)
.L6A8:
/* 06A8 */ addiu  $a3, $zero, 0x4
/* 06AC */ multu  $v0, $v1
/* 06B0 */ mflo   $t5
/* 06B4 */ sll    $t6, $t5, 2
/* 06B8 */ addu   $t6, $t6, $t5
/* 06BC */ sll    $t6, $t6, 3
/* 06C0 */ addu   $t6, $t6, $t5
/* 06C4 */ blez   $v1, .LD34
/* 06C8 */ sw     $t6, 0x84($sp)
/* 06CC */ lw     $t7, 0xB4($sp)
/* 06D0 */ lw     $t9, GOT_bss($gp)
/* 06D4 */ addiu  $t2, $zero, 0x29
/* 06D8 */ sll    $t8, $t7, 2
/* 06DC */ addiu  $t9, $t9, %lo(bss_8)
/* 06E0 */ addu   $t1, $t8, $t9
/* 06E4 */ sw     $t1, 0x68($sp)
/* 06E8 */ sw     $t2, 0x5C($sp)
/* 06EC */ sw     $zero, 0x44($sp)
/* 06F0 */ sw     $a1, 0xA0($sp)
/* 06F4 */ sw     $zero, 0x60($sp)
/* 06F8 */ lw     $t0, 0x60($sp)
.L6FC:
/* 06FC */ lw     $t3, 0x5C($sp)
/* 0700 */ or     $a0, $zero, $zero
/* 0704 */ or     $v0, $t0, $zero
/* 0708 */ slt    $at, $t0, $t3
/* 070C */ beqz   $at, .LB54
/* 0710 */ or     $s4, $t0, $zero
/* 0714 */ lw     $v1, 0x84($sp)
/* 0718 */ lw     $fp, 0xD4($sp)
/* 071C */ lw     $s3, GOT_data($gp)
/* 0720 */ addu   $s1, $s4, $v1
/* 0724 */ sll    $t4, $s1, 4
/* 0728 */ addiu  $t6, $v0, 0x29
/* 072C */ andi   $t5, $fp, 0x8000
/* 0730 */ or     $fp, $t5, $zero
/* 0734 */ sw     $t6, 0x40($sp)
/* 0738 */ or     $s1, $t4, $zero
/* 073C */ or     $s2, $zero, $zero
/* 0740 */ sll    $s5, $v1, 4
/* 0744 */ addiu  $s3, $s3, %lo(data_0)
/* 0748 */ lw     $t8, 0x64($sp)
.L74C:
/* 074C */ lw     $t7, 0x0($s0)
/* 0750 */ addiu  $v1, $zero, 0x3F
/* 0754 */ bnez   $t8, .L7D0
/* 0758 */ lw     $v0, 0x4($t7)
/* 075C */ lh     $t9, 0x0($s3)
/* 0760 */ addu   $t5, $v0, $s1
/* 0764 */ addiu  $s2, $s2, 0x4
/* 0768 */ addiu  $t3, $t9, -0x10
/* 076C */ sll    $t4, $t3, 2
/* 0770 */ subu   $t4, $t4, $t3
/* 0774 */ sll    $t4, $t4, 3
/* 0778 */ addu   $t4, $t4, $t3
/* 077C */ sll    $t4, $t4, 1
/* 0780 */ sh     $t4, 0x2($t5)
/* 0784 */ lw     $t8, 0xA0($sp)
/* 0788 */ lh     $t6, 0x2($s3)
/* 078C */ lw     $t2, 0x88($sp)
/* 0790 */ sll    $t9, $t8, 2
/* 0794 */ addu   $t9, $t9, $t8
/* 0798 */ sll    $t7, $t6, 2
/* 079C */ lw     $t8, 0x0($s0)
/* 07A0 */ addu   $t7, $t7, $t6
/* 07A4 */ sll    $t7, $t7, 1
/* 07A8 */ sll    $t9, $t9, 6
/* 07AC */ addu   $t1, $t7, $t9
/* 07B0 */ lw     $t7, 0x4($t8)
/* 07B4 */ subu   $t5, $t1, $t2
/* 07B8 */ sll    $t6, $t5, 2
/* 07BC */ addu   $t6, $t6, $t5
/* 07C0 */ addu   $t9, $t7, $s1
/* 07C4 */ sh     $t6, 0x0($t9)
/* 07C8 */ b      .L854
/* 07CC */ addiu  $s3, $s3, 0x4
.L7D0:
/* 07D0 */ multu  $a2, $v1
/* 07D4 */ lh     $t1, 0x0($s3)
/* 07D8 */ addiu  $a0, $zero, 0xA
/* 07DC */ addiu  $a1, $zero, 0x5
/* 07E0 */ addu   $t6, $v0, $s1
/* 07E4 */ addiu  $s2, $s2, 0x4
/* 07E8 */ addiu  $s3, $s3, 0x4
/* 07EC */ mflo   $t2
/* 07F0 */ addu   $t3, $t1, $t2
/* 07F4 */ nop
/* 07F8 */ multu  $t3, $a0
/* 07FC */ mflo   $t4
/* 0800 */ sll    $t5, $t4, 16
/* 0804 */ sra    $t8, $t5, 16
/* 0808 */ multu  $t8, $a1
/* 080C */ mflo   $t7
/* 0810 */ sh     $t7, 0x2($t6)
/* 0814 */ lw     $t1, 0xA0($sp)
/* 0818 */ lh     $t9, -0x2($s3)
/* 081C */ lw     $t6, 0x0($s0)
/* 0820 */ multu  $t1, $v1
/* 0824 */ lw     $t1, 0x4($t6)
/* 0828 */ mflo   $t2
/* 082C */ addu   $t3, $t9, $t2
/* 0830 */ addu   $t9, $t1, $s1
/* 0834 */ multu  $t3, $a0
/* 0838 */ mflo   $t4
/* 083C */ sll    $t5, $t4, 16
/* 0840 */ sra    $t8, $t5, 16
/* 0844 */ multu  $t8, $a1
/* 0848 */ mflo   $t7
/* 084C */ sh     $t7, 0x0($t9)
/* 0850 */ nop
.L854:
/* 0854 */ lw     $t3, 0x0($s0)
/* 0858 */ sll    $t5, $s4, 4
/* 085C */ addiu  $t2, $zero, 0x320
/* 0860 */ lw     $t4, 0x4($t3)
/* 0864 */ addu   $t8, $t4, $t5
/* 0868 */ addu   $t6, $t8, $s5
/* 086C */ sh     $t2, 0x4($t6)
/* 0870 */ lw     $a0, 0x0($s0)
/* 0874 */ lbu    $t1, 0x35($a0)
/* 0878 */ beql   $t1, $zero, .L8D0
/* 087C */ lw     $t3, 0xC($a0)
/* 0880 */ lw     $v0, 0x4($a0)
/* 0884 */ sll    $v1, $s4, 4
/* 0888 */ addu   $t7, $v0, $v1
/* 088C */ lbu    $t9, 0xC($t7)
/* 0890 */ addu   $t3, $v0, $s1
/* 0894 */ sb     $t9, 0xC($t3)
/* 0898 */ lw     $t4, 0x0($s0)
/* 089C */ lw     $v0, 0x4($t4)
/* 08A0 */ addu   $t5, $v0, $v1
/* 08A4 */ lbu    $t8, 0xD($t5)
/* 08A8 */ addu   $t2, $v0, $s1
/* 08AC */ sb     $t8, 0xD($t2)
/* 08B0 */ lw     $t6, 0x0($s0)
/* 08B4 */ lw     $v0, 0x4($t6)
/* 08B8 */ addu   $t1, $v0, $v1
/* 08BC */ lbu    $t7, 0xE($t1)
/* 08C0 */ addu   $t9, $v0, $s1
/* 08C4 */ b      .L9AC
/* 08C8 */ sb     $t7, 0xE($t9)
/* 08CC */ lw     $t3, 0xC($a0)
.L8D0:
/* 08D0 */ andi   $t4, $t3, 0x4000
/* 08D4 */ beql   $t4, $zero, .L984
/* 08D8 */ lw     $t2, 0x4($a0)
/* 08DC */ lw     $t9, GOT_mathRnd($gp)
/* 08E0 */ or     $a0, $zero, $zero
/* 08E4 */ addiu  $a1, $zero, 0x14
/* 08E8 */ jalr   $t9
/* 08EC */ sw     $a2, 0x7C($sp)
/* 08F0 */ lw     $t8, 0x0($s0)
/* 08F4 */ sll    $t6, $s4, 4
/* 08F8 */ lw     $gp, 0x34($sp)
/* 08FC */ lw     $t2, 0x4($t8)
/* 0900 */ addiu  $t5, $v0, 0xEB
/* 0904 */ or     $a0, $zero, $zero
/* 0908 */ addu   $t1, $t2, $t6
/* 090C */ addu   $t7, $t1, $s5
/* 0910 */ sb     $t5, 0xC($t7)
/* 0914 */ lw     $t9, GOT_mathRnd($gp)
/* 0918 */ addiu  $a1, $zero, 0x14
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $t3, 0x0($s0)
/* 0928 */ sll    $t8, $s4, 4
/* 092C */ lw     $gp, 0x34($sp)
/* 0930 */ lw     $t4, 0x4($t3)
/* 0934 */ addiu  $t9, $v0, 0xEB
/* 0938 */ or     $a0, $zero, $zero
/* 093C */ addu   $t2, $t4, $t8
/* 0940 */ addu   $t6, $t2, $s5
/* 0944 */ sb     $t9, 0xD($t6)
/* 0948 */ lw     $t9, GOT_mathRnd($gp)
/* 094C */ addiu  $a1, $zero, 0x14
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ lw     $t5, 0x0($s0)
/* 095C */ sll    $t3, $s4, 4
/* 0960 */ lw     $gp, 0x34($sp)
/* 0964 */ lw     $t7, 0x4($t5)
/* 0968 */ lw     $a2, 0x7C($sp)
/* 096C */ addiu  $t1, $v0, 0xEB
/* 0970 */ addu   $t4, $t7, $t3
/* 0974 */ addu   $t8, $t4, $s5
/* 0978 */ b      .L9AC
/* 097C */ sb     $t1, 0xE($t8)
/* 0980 */ lw     $t2, 0x4($a0)
.L984:
/* 0984 */ addu   $t9, $t2, $s1
/* 0988 */ sb     $s7, 0xC($t9)
/* 098C */ lw     $t6, 0x0($s0)
/* 0990 */ lw     $t5, 0x4($t6)
/* 0994 */ addu   $t7, $t5, $s1
/* 0998 */ sb     $s7, 0xD($t7)
/* 099C */ lw     $t3, 0x0($s0)
/* 09A0 */ lw     $t4, 0x4($t3)
/* 09A4 */ addu   $t1, $t4, $s1
/* 09A8 */ sb     $s7, 0xE($t1)
.L9AC:
/* 09AC */ lw     $t8, 0x0($s0)
/* 09B0 */ sll    $t9, $s4, 4
/* 09B4 */ lw     $t2, 0x4($t8)
/* 09B8 */ addu   $t6, $t2, $t9
/* 09BC */ addu   $t5, $t6, $s5
/* 09C0 */ sb     $s7, 0xF($t5)
/* 09C4 */ lw     $t7, 0x64($sp)
/* 09C8 */ bnez   $t7, .LA64
/* 09CC */ nop
/* 09D0 */ bnez   $fp, .L9E4
/* 09D4 */ lw     $t3, 0xD4($sp)
/* 09D8 */ sll    $t4, $t3, 13
/* 09DC */ bgez   $t4, .LA24
/* 09E0 */ nop
.L9E4:
/* 09E4 */ lw     $t1, GOT_data($gp)
/* 09E8 */ lw     $t9, 0x0($s0)
/* 09EC */ addiu  $t1, $t1, %lo(data_148)
/* 09F0 */ addu   $v0, $s2, $t1
/* 09F4 */ lh     $t8, -0x2($v0)
/* 09F8 */ lw     $t6, 0x4($t9)
/* 09FC */ sll    $t2, $t8, 5
/* 0A00 */ addu   $t5, $t6, $s1
/* 0A04 */ sh     $t2, 0x8($t5)
/* 0A08 */ lw     $t4, 0x0($s0)
/* 0A0C */ lh     $t7, -0x4($v0)
/* 0A10 */ lw     $t1, 0x4($t4)
/* 0A14 */ sll    $t3, $t7, 5
/* 0A18 */ addu   $t8, $t1, $s1
/* 0A1C */ b      .LB18
/* 0A20 */ sh     $t3, 0xA($t8)
.LA24:
/* 0A24 */ lw     $t9, GOT_data($gp)
/* 0A28 */ lw     $t5, 0x0($s0)
/* 0A2C */ addiu  $t9, $t9, %lo(data_A4)
/* 0A30 */ addu   $v0, $s2, $t9
/* 0A34 */ lh     $t6, -0x2($v0)
/* 0A38 */ lw     $t7, 0x4($t5)
/* 0A3C */ sll    $t2, $t6, 5
/* 0A40 */ addu   $t4, $t7, $s1
/* 0A44 */ sh     $t2, 0x8($t4)
/* 0A48 */ lw     $t8, 0x0($s0)
/* 0A4C */ lh     $t1, -0x4($v0)
/* 0A50 */ lw     $t9, 0x4($t8)
/* 0A54 */ sll    $t3, $t1, 5
/* 0A58 */ addu   $t6, $t9, $s1
/* 0A5C */ b      .LB18
/* 0A60 */ sh     $t3, 0xA($t6)
.LA64:
/* 0A64 */ bnez   $fp, .LA78
/* 0A68 */ lw     $t5, 0xD4($sp)
/* 0A6C */ sll    $t7, $t5, 13
/* 0A70 */ bgez   $t7, .LAC8
/* 0A74 */ nop
.LA78:
/* 0A78 */ lw     $t2, GOT_data($gp)
/* 0A7C */ lw     $t3, 0x0($s0)
/* 0A80 */ lw     $t1, 0x44($sp)
/* 0A84 */ addiu  $t2, $t2, %lo(data_148)
/* 0A88 */ addu   $v0, $s2, $t2
/* 0A8C */ lh     $t4, -0x2($v0)
/* 0A90 */ lw     $t6, 0x4($t3)
/* 0A94 */ sll    $t2, $a2, 6
/* 0A98 */ addu   $t8, $t4, $t1
/* 0A9C */ sll    $t9, $t8, 5
/* 0AA0 */ addu   $t5, $t6, $s1
/* 0AA4 */ sh     $t9, 0x8($t5)
/* 0AA8 */ lw     $t8, 0x0($s0)
/* 0AAC */ lh     $t7, -0x4($v0)
/* 0AB0 */ lw     $t3, 0x4($t8)
/* 0AB4 */ addu   $t4, $t7, $t2
/* 0AB8 */ sll    $t1, $t4, 5
/* 0ABC */ addu   $t6, $t3, $s1
/* 0AC0 */ b      .LB18
/* 0AC4 */ sh     $t1, 0xA($t6)
.LAC8:
/* 0AC8 */ lw     $t9, GOT_data($gp)
/* 0ACC */ lw     $t3, 0x0($s0)
/* 0AD0 */ lw     $t7, 0xB0($sp)
/* 0AD4 */ addiu  $t9, $t9, %lo(data_A4)
/* 0AD8 */ addu   $v0, $s2, $t9
/* 0ADC */ lh     $t5, -0x2($v0)
/* 0AE0 */ lw     $t1, 0x4($t3)
/* 0AE4 */ sll    $t2, $t7, 5
/* 0AE8 */ addu   $t4, $t5, $t2
/* 0AEC */ sll    $t8, $t4, 5
/* 0AF0 */ addu   $t6, $t1, $s1
/* 0AF4 */ sh     $t8, 0x8($t6)
/* 0AF8 */ lw     $t4, 0x0($s0)
/* 0AFC */ lh     $t9, -0x4($v0)
/* 0B00 */ sll    $t7, $a2, 5
/* 0B04 */ lw     $t3, 0x4($t4)
/* 0B08 */ addu   $t5, $t9, $t7
/* 0B0C */ sll    $t2, $t5, 5
/* 0B10 */ addu   $t1, $t3, $s1
/* 0B14 */ sh     $t2, 0xA($t1)
.LB18:
/* 0B18 */ lw     $t8, 0x0($s0)
/* 0B1C */ sll    $t9, $s4, 4
/* 0B20 */ addiu  $s4, $s4, 0x1
/* 0B24 */ lw     $t6, 0x4($t8)
/* 0B28 */ addiu  $s1, $s1, 0x10
/* 0B2C */ or     $a0, $zero, $zero
/* 0B30 */ addu   $t7, $t6, $t9
/* 0B34 */ addu   $t5, $t7, $s5
/* 0B38 */ sh     $zero, 0x6($t5)
/* 0B3C */ lw     $t4, 0x40($sp)
/* 0B40 */ lw     $t0, 0x60($sp)
/* 0B44 */ addiu  $a3, $zero, 0x4
/* 0B48 */ slt    $at, $s4, $t4
/* 0B4C */ bnel   $at, $zero, .L74C
/* 0B50 */ lw     $t8, 0x64($sp)
.LB54:
/* 0B54 */ lw     $t3, 0xA0($sp)
/* 0B58 */ or     $s4, $zero, $zero
/* 0B5C */ addiu  $t2, $t3, -0x1
/* 0B60 */ sw     $t2, 0xA0($sp)
.LB64:
/* 0B64 */ lw     $t1, 0x44($sp)
/* 0B68 */ lw     $v0, GOT_data($gp)
/* 0B6C */ or     $a1, $zero, $zero
/* 0B70 */ addu   $v1, $a0, $t1
/* 0B74 */ sll    $t8, $v1, 4
/* 0B78 */ or     $v1, $t8, $zero
/* 0B7C */ addiu  $v0, $v0, %lo(data_1EC)
.LB80:
/* 0B80 */ lw     $t7, 0x0($s0)
/* 0B84 */ lw     $t6, 0x0($v0)
/* 0B88 */ addiu  $v0, $v0, 0x30
/* 0B8C */ lw     $t5, 0x0($t7)
/* 0B90 */ addiu  $t9, $t6, -0x1
/* 0B94 */ addu   $t4, $t5, $v1
/* 0B98 */ sb     $t9, 0x1($t4)
/* 0B9C */ lw     $t1, 0x0($s0)
/* 0BA0 */ lw     $t3, -0x2C($v0)
/* 0BA4 */ lw     $t8, 0x0($t1)
/* 0BA8 */ addiu  $t2, $t3, -0x1
/* 0BAC */ addu   $t6, $t8, $v1
/* 0BB0 */ sb     $t2, 0x2($t6)
/* 0BB4 */ lw     $t9, 0x0($s0)
/* 0BB8 */ lw     $t7, -0x28($v0)
/* 0BBC */ lw     $t4, 0x0($t9)
/* 0BC0 */ addiu  $t5, $t7, -0x1
/* 0BC4 */ addu   $t3, $t4, $v1
/* 0BC8 */ sb     $t5, 0x3($t3)
/* 0BCC */ lw     $t2, 0x0($s0)
/* 0BD0 */ lw     $t1, -0x24($v0)
/* 0BD4 */ lw     $t6, 0x0($t2)
/* 0BD8 */ addiu  $t8, $t1, -0x1
/* 0BDC */ addu   $t7, $t6, $v1
/* 0BE0 */ sb     $t8, 0x11($t7)
/* 0BE4 */ lw     $t5, 0x0($s0)
/* 0BE8 */ lw     $t9, -0x20($v0)
/* 0BEC */ lw     $t3, 0x0($t5)
/* 0BF0 */ addiu  $t4, $t9, -0x1
/* 0BF4 */ addu   $t1, $t3, $v1
/* 0BF8 */ sb     $t4, 0x12($t1)
/* 0BFC */ lw     $t8, 0x0($s0)
/* 0C00 */ lw     $t2, -0x1C($v0)
/* 0C04 */ lw     $t7, 0x0($t8)
/* 0C08 */ addiu  $t6, $t2, -0x1
/* 0C0C */ addu   $t9, $t7, $v1
/* 0C10 */ sb     $t6, 0x13($t9)
/* 0C14 */ lw     $t4, 0x0($s0)
/* 0C18 */ lw     $t5, -0x18($v0)
/* 0C1C */ lw     $t1, 0x0($t4)
/* 0C20 */ addiu  $t3, $t5, -0x1
/* 0C24 */ addu   $t2, $t1, $v1
/* 0C28 */ sb     $t3, 0x21($t2)
/* 0C2C */ lw     $t6, 0x0($s0)
/* 0C30 */ lw     $t8, -0x14($v0)
/* 0C34 */ lw     $t9, 0x0($t6)
/* 0C38 */ addiu  $t7, $t8, -0x1
/* 0C3C */ addu   $t5, $t9, $v1
/* 0C40 */ sb     $t7, 0x22($t5)
/* 0C44 */ lw     $t3, 0x0($s0)
/* 0C48 */ lw     $t4, -0x10($v0)
/* 0C4C */ lw     $t2, 0x0($t3)
/* 0C50 */ addiu  $t1, $t4, -0x1
/* 0C54 */ addu   $t8, $t2, $v1
/* 0C58 */ sb     $t1, 0x23($t8)
/* 0C5C */ lw     $t7, 0x0($s0)
/* 0C60 */ lw     $t6, -0xC($v0)
/* 0C64 */ lw     $t5, 0x0($t7)
/* 0C68 */ addiu  $t9, $t6, -0x1
/* 0C6C */ addu   $t4, $t5, $v1
/* 0C70 */ sb     $t9, 0x31($t4)
/* 0C74 */ lw     $t1, 0x0($s0)
/* 0C78 */ lw     $t3, -0x8($v0)
/* 0C7C */ lw     $t8, 0x0($t1)
/* 0C80 */ addiu  $t2, $t3, -0x1
/* 0C84 */ addu   $t6, $t8, $v1
/* 0C88 */ sb     $t2, 0x32($t6)
/* 0C8C */ lw     $t9, 0x0($s0)
/* 0C90 */ lw     $t7, -0x4($v0)
/* 0C94 */ lw     $t4, 0x0($t9)
/* 0C98 */ addiu  $t5, $t7, -0x1
/* 0C9C */ addu   $t3, $t4, $v1
/* 0CA0 */ sb     $t5, 0x33($t3)
/* 0CA4 */ bne    $v0, $s6, .LB80
/* 0CA8 */ addiu  $v1, $v1, 0x40
/* 0CAC */ addiu  $s4, $s4, 0x1
/* 0CB0 */ bne    $s4, $a3, .LB64
/* 0CB4 */ addiu  $a0, $a0, 0x10
/* 0CB8 */ lw     $t1, 0x78($sp)
/* 0CBC */ lw     $a0, 0x0($s0)
/* 0CC0 */ sw     $t0, 0x60($sp)
/* 0CC4 */ addiu  $t8, $t1, 0x1
/* 0CC8 */ sw     $t8, 0x78($sp)
/* 0CCC */ lbu    $v0, 0x36($a0)
/* 0CD0 */ slt    $at, $t8, $v0
/* 0CD4 */ bnel   $at, $zero, .LCEC
/* 0CD8 */ lw     $t2, 0xB0($sp)
/* 0CDC */ sw     $zero, 0x78($sp)
/* 0CE0 */ addiu  $a2, $a2, 0x1
/* 0CE4 */ sw     $v0, 0xA0($sp)
/* 0CE8 */ lw     $t2, 0xB0($sp)
.LCEC:
/* 0CEC */ lw     $t7, 0x60($sp)
/* 0CF0 */ lw     $t4, 0x5C($sp)
/* 0CF4 */ lw     $t3, 0x44($sp)
/* 0CF8 */ lw     $t8, 0x68($sp)
/* 0CFC */ addiu  $t6, $t2, 0x1
/* 0D00 */ addiu  $t9, $t7, 0x29
/* 0D04 */ addiu  $t5, $t4, 0x29
/* 0D08 */ addiu  $t1, $t3, 0x40
/* 0D0C */ sw     $t1, 0x44($sp)
/* 0D10 */ sw     $t5, 0x5C($sp)
/* 0D14 */ sw     $t9, 0x60($sp)
/* 0D18 */ sw     $t6, 0xB0($sp)
/* 0D1C */ lw     $t2, 0x0($t8)
/* 0D20 */ lbu    $t7, 0x34($t2)
/* 0D24 */ slt    $at, $t6, $t7
/* 0D28 */ bnel   $at, $zero, .L6FC
/* 0D2C */ lw     $t0, 0x60($sp)
/* 0D30 */ lbu    $v0, 0x35($a0)
.LD34:
/* 0D34 */ addiu  $t9, $zero, 0x1
/* 0D38 */ subu   $t4, $t9, $v0
/* 0D3C */ sb     $t4, 0x35($a0)
/* 0D40 */ lw     $t5, 0xA4($sp)
/* 0D44 */ addiu  $at, $zero, 0x2
/* 0D48 */ addiu  $a3, $zero, 0x4
/* 0D4C */ addiu  $t3, $t5, 0x1
/* 0D50 */ bne    $t3, $at, .L624
/* 0D54 */ sw     $t3, 0xA4($sp)
.LD58:
/* 0D58 */ addiu  $v0, $zero, 0x1
.LD5C:
/* 0D5C */ lw     $v1, 0x74($sp)
.LD60:
/* 0D60 */ beql   $v0, $zero, .LD74
/* 0D64 */ addiu  $v0, $zero, -0x1
/* 0D68 */ b      .LD74
/* 0D6C */ or     $v0, $v1, $zero
/* 0D70 */ addiu  $v0, $zero, -0x1
.LD74:
/* 0D74 */ lw     $ra, 0x3C($sp)
/* 0D78 */ lw     $s0, 0x14($sp)
/* 0D7C */ lw     $s1, 0x18($sp)
/* 0D80 */ lw     $s2, 0x1C($sp)
/* 0D84 */ lw     $s3, 0x20($sp)
/* 0D88 */ lw     $s4, 0x24($sp)
/* 0D8C */ lw     $s5, 0x28($sp)
/* 0D90 */ lw     $s6, 0x2C($sp)
/* 0D94 */ lw     $s7, 0x30($sp)
/* 0D98 */ lw     $fp, 0x38($sp)
/* 0D9C */ jr     $ra
/* 0DA0 */ addiu  $sp, $sp, 0xB8

# Per frame: colours and opacity of all points; frees effects that have ended.
# export 1
glabel wavepicUpdate
/* 0DA4 */ lui    $gp, 0x0
/* 0DA8 */ ori    $gp, $gp, 0x0
/* 0DAC */ nop
/* 0DB0 */ addiu  $sp, $sp, -0xC0
/* 0DB4 */ sw     $ra, 0x6C($sp)
/* 0DB8 */ sw     $fp, 0x68($sp)
/* 0DBC */ sw     $gp, 0x64($sp)
/* 0DC0 */ sw     $s7, 0x60($sp)
/* 0DC4 */ sw     $s6, 0x5C($sp)
/* 0DC8 */ sw     $s5, 0x58($sp)
/* 0DCC */ sw     $s4, 0x54($sp)
/* 0DD0 */ sw     $s3, 0x50($sp)
/* 0DD4 */ sw     $s2, 0x4C($sp)
/* 0DD8 */ sw     $s1, 0x48($sp)
/* 0DDC */ sw     $s0, 0x44($sp)
/* 0DE0 */ sdc1   $f30, 0x38($sp)
/* 0DE4 */ sdc1   $f28, 0x30($sp)
/* 0DE8 */ sdc1   $f26, 0x28($sp)
/* 0DEC */ sdc1   $f24, 0x20($sp)
/* 0DF0 */ sdc1   $f22, 0x18($sp)
/* 0DF4 */ sdc1   $f20, 0x10($sp)
/* 0DF8 */ lui    $at, 0x428C
/* 0DFC */ mtc1   $at, $f30
/* 0E00 */ lui    $at, 0x42F0
/* 0E04 */ mtc1   $at, $f28
/* 0E08 */ lui    $at, 0x4270
/* 0E0C */ mtc1   $at, $f26
/* 0E10 */ lui    $at, 0x42C8
/* 0E14 */ mtc1   $at, $f24
/* 0E18 */ lui    $at, 0x3F00
/* 0E1C */ lw     $s3, GOT_bss($gp)
/* 0E20 */ mtc1   $at, $f22
/* 0E24 */ lui    $at, 0x3F80
/* 0E28 */ mtc1   $at, $f20
/* 0E2C */ addiu  $fp, $zero, 0x29
/* 0E30 */ addiu  $s5, $zero, 0xFF
/* 0E34 */ lw     $s1, GOT_D_8008C950($gp)
/* 0E38 */ addiu  $s3, $s3, %lo(bss_8)
/* 0E3C */ lw     $a1, 0x0($s3)
.LE40:
/* 0E40 */ beqz   $a1, .L17BC
/* 0E44 */ nop
/* 0E48 */ lw     $t6, 0x10($a1)
/* 0E4C */ lbu    $t7, 0x0($s1)
/* 0E50 */ subu   $t8, $t6, $t7
/* 0E54 */ sw     $t8, 0x10($a1)
/* 0E58 */ lw     $a1, 0x0($s3)
/* 0E5C */ lw     $t9, 0x10($a1)
/* 0E60 */ bgtzl  $t9, .LFCC
/* 0E64 */ lw     $v0, 0xC($a1)
/* 0E68 */ lw     $v0, 0xC($a1)
/* 0E6C */ andi   $t6, $v0, 0x1
/* 0E70 */ beql   $t6, $zero, .LEE8
/* 0E74 */ andi   $t9, $v0, 0x2
/* 0E78 */ lw     $a0, 0x8($a1)
/* 0E7C */ beql   $a0, $zero, .LEE8
/* 0E80 */ andi   $t9, $v0, 0x2
/* 0E84 */ lbu    $t7, 0x34($a1)
/* 0E88 */ or     $s0, $a0, $zero
/* 0E8C */ or     $s6, $zero, $zero
/* 0E90 */ blez   $t7, .LECC
/* 0E94 */ nop
.LE98:
/* 0E98 */ lw     $t9, GOT_texFree($gp)
/* 0E9C */ lw     $a0, 0x0($s0)
/* 0EA0 */ jalr   $t9
/* 0EA4 */ nop
/* 0EA8 */ lw     $a1, 0x0($s3)
/* 0EAC */ addiu  $s6, $s6, 0x1
/* 0EB0 */ lw     $gp, 0x64($sp)
/* 0EB4 */ lbu    $t8, 0x34($a1)
/* 0EB8 */ addiu  $s0, $s0, 0xC
/* 0EBC */ slt    $at, $s6, $t8
/* 0EC0 */ bnez   $at, .LE98
/* 0EC4 */ nop
/* 0EC8 */ lw     $a0, 0x8($a1)
.LECC:
/* 0ECC */ lw     $t9, GOT_mmFree($gp)
/* 0ED0 */ jalr   $t9
/* 0ED4 */ nop
/* 0ED8 */ lw     $a1, 0x0($s3)
/* 0EDC */ lw     $gp, 0x64($sp)
/* 0EE0 */ lw     $v0, 0xC($a1)
/* 0EE4 */ andi   $t9, $v0, 0x2
.LEE8:
/* 0EE8 */ beql   $t9, $zero, .LF9C
/* 0EEC */ sw     $zero, 0x8($a1)
/* 0EF0 */ lw     $a0, 0x8($a1)
/* 0EF4 */ andi   $t6, $v0, 0x2000
/* 0EF8 */ beqz   $a0, .LF98
/* 0EFC */ or     $s0, $a0, $zero
/* 0F00 */ beqz   $t6, .LF14
/* 0F04 */ or     $s6, $zero, $zero
/* 0F08 */ addiu  $t7, $zero, 0x1
/* 0F0C */ sb     $t7, 0x34($a1)
/* 0F10 */ lw     $a1, 0x0($s3)
.LF14:
/* 0F14 */ lbu    $t8, 0x34($a1)
/* 0F18 */ blez   $t8, .LF50
/* 0F1C */ nop
.LF20:
/* 0F20 */ lw     $t9, GOT_texFree($gp)
/* 0F24 */ lw     $a0, 0x0($s0)
/* 0F28 */ jalr   $t9
/* 0F2C */ nop
/* 0F30 */ lw     $a1, 0x0($s3)
/* 0F34 */ addiu  $s6, $s6, 0x1
/* 0F38 */ lw     $gp, 0x64($sp)
/* 0F3C */ lbu    $t9, 0x34($a1)
/* 0F40 */ addiu  $s0, $s0, 0xC
/* 0F44 */ slt    $at, $s6, $t9
/* 0F48 */ bnez   $at, .LF20
/* 0F4C */ nop
.LF50:
/* 0F50 */ lw     $t9, GOT_mmFree($gp)
/* 0F54 */ lw     $a0, 0x8($a1)
/* 0F58 */ jalr   $t9
/* 0F5C */ nop
/* 0F60 */ lw     $gp, 0x64($sp)
/* 0F64 */ lw     $t6, 0x0($s3)
/* 0F68 */ lw     $t9, GOT_mmFree($gp)
/* 0F6C */ lw     $a0, 0x0($t6)
/* 0F70 */ jalr   $t9
/* 0F74 */ nop
/* 0F78 */ lw     $gp, 0x64($sp)
/* 0F7C */ lw     $t7, 0x0($s3)
/* 0F80 */ lw     $t9, GOT_mmFree($gp)
/* 0F84 */ lw     $a0, 0x4($t7)
/* 0F88 */ jalr   $t9
/* 0F8C */ nop
/* 0F90 */ lw     $gp, 0x64($sp)
/* 0F94 */ lw     $a1, 0x0($s3)
.LF98:
/* 0F98 */ sw     $zero, 0x8($a1)
.LF9C:
/* 0F9C */ lw     $t8, 0x0($s3)
/* 0FA0 */ sw     $zero, 0x0($t8)
/* 0FA4 */ lw     $t9, 0x0($s3)
/* 0FA8 */ sw     $zero, 0x4($t9)
/* 0FAC */ lw     $t9, GOT_mmFree($gp)
/* 0FB0 */ lw     $a0, 0x0($s3)
/* 0FB4 */ jalr   $t9
/* 0FB8 */ nop
/* 0FBC */ lw     $gp, 0x64($sp)
/* 0FC0 */ b      .L17C0
/* 0FC4 */ sw     $zero, 0x0($s3)
/* 0FC8 */ lw     $v0, 0xC($a1)
.LFCC:
/* 0FCC */ andi   $v1, $v0, 0x2
/* 0FD0 */ beqz   $v1, .L1424
/* 0FD4 */ andi   $t6, $v0, 0x100
/* 0FD8 */ beqz   $t6, .L1424
/* 0FDC */ nop
/* 0FE0 */ lh     $t8, 0x32($a1)
/* 0FE4 */ lbu    $v0, 0x34($a1)
/* 0FE8 */ lbu    $t7, 0x35($a1)
/* 0FEC */ mtc1   $t8, $f4
/* 0FF0 */ multu  $v0, $fp
/* 0FF4 */ or     $s6, $zero, $zero
/* 0FF8 */ cvt.s.w $f6, $f4
/* 0FFC */ or     $s1, $zero, $zero
/* 1000 */ mflo   $v1
/* 1004 */ mtc1   $v1, $f10
/* 1008 */ nop
/* 100C */ multu  $t7, $v1
/* 1010 */ cvt.s.w $f16, $f10
/* 1014 */ mflo   $s4
/* 1018 */ bgez   $v0, .L1028
/* 101C */ sra    $a0, $v0, 1
/* 1020 */ addiu  $at, $v0, 0x1
/* 1024 */ sra    $a0, $at, 1
.L1028:
/* 1028 */ lui    $at, 0x437F
/* 102C */ mtc1   $at, $f8
/* 1030 */ nop
/* 1034 */ div.s  $f0, $f6, $f8
/* 1038 */ sub.s  $f0, $f20, $f0
/* 103C */ mul.s  $f18, $f16, $f0
/* 1040 */ trunc.w.s $f4, $f18
/* 1044 */ mfc1   $s7, $f4
/* 1048 */ blez   $v0, .L17BC
/* 104C */ or     $s2, $zero, $zero
.L1050:
/* 1050 */ sw     $zero, 0xA4($sp)
/* 1054 */ or     $t5, $zero, $zero
.L1058:
/* 1058 */ lw     $t6, 0xA4($sp)
/* 105C */ bnez   $t6, .L1238
/* 1060 */ nop
/* 1064 */ lw     $a1, GOT_data($gp)
/* 1068 */ lw     $t9, GOT_sinCosF_A($gp)
/* 106C */ sll    $s0, $s4, 4
/* 1070 */ lw     $a1, %lo(data_2AC)($a1)
/* 1074 */ sw     $t5, 0x74($sp)
/* 1078 */ addu   $a0, $t5, $a1
/* 107C */ sll    $t7, $a0, 16
/* 1080 */ jalr   $t9
/* 1084 */ sra    $a0, $t7, 16
/* 1088 */ lw     $gp, 0x64($sp)
/* 108C */ addiu  $t3, $zero, 0x5
/* 1090 */ lw     $t5, 0x74($sp)
/* 1094 */ addiu  $ra, $zero, -0x190
/* 1098 */ or     $a0, $zero, $zero
/* 109C */ lw     $t9, 0x0($s3)
.L10A0:
/* 10A0 */ sll    $t7, $s1, 4
/* 10A4 */ lw     $t6, 0x4($t9)
/* 10A8 */ sll    $t9, $a0, 4
/* 10AC */ addu   $t8, $t6, $t7
/* 10B0 */ addu   $t6, $t8, $t9
/* 10B4 */ sll    $t7, $s2, 4
/* 10B8 */ addu   $t8, $t6, $t7
/* 10BC */ addu   $t9, $t8, $s0
/* 10C0 */ sh     $ra, 0x4($t9)
/* 10C4 */ lw     $a1, 0x0($s3)
/* 10C8 */ lw     $v0, 0xC($a1)
/* 10CC */ andi   $t6, $v0, 0x4000
/* 10D0 */ bnel   $t6, $zero, .L1154
/* 10D4 */ andi   $t9, $v0, 0x20
/* 10D8 */ add.s  $f6, $f0, $f20
/* 10DC */ addu   $t7, $s1, $a0
/* 10E0 */ addu   $t8, $t7, $s2
/* 10E4 */ addu   $v1, $t8, $s4
/* 10E8 */ mul.s  $f2, $f6, $f22
/* 10EC */ lw     $t6, 0x4($a1)
/* 10F0 */ sll    $t9, $v1, 4
/* 10F4 */ or     $v1, $t9, $zero
/* 10F8 */ addu   $t7, $t6, $v1
/* 10FC */ mul.s  $f8, $f28, $f2
/* 1100 */ trunc.w.s $f10, $f8
/* 1104 */ mul.s  $f16, $f30, $f2
/* 1108 */ mfc1   $t8, $f10
/* 110C */ nop
/* 1110 */ addiu  $t9, $t8, 0x41
/* 1114 */ sb     $t9, 0xC($t7)
/* 1118 */ lw     $t6, 0x0($s3)
/* 111C */ trunc.w.s $f18, $f16
/* 1120 */ addiu  $t8, $t8, 0x7D
/* 1124 */ lw     $t9, 0x4($t6)
/* 1128 */ addu   $t7, $t9, $v1
/* 112C */ sb     $t8, 0xD($t7)
/* 1130 */ lw     $t9, 0x0($s3)
/* 1134 */ mfc1   $t7, $f18
/* 1138 */ lw     $t8, 0x4($t9)
/* 113C */ addiu  $t6, $t7, 0xB9
/* 1140 */ addu   $t7, $t8, $v1
/* 1144 */ sb     $t6, 0xE($t7)
/* 1148 */ lw     $a1, 0x0($s3)
/* 114C */ lw     $v0, 0xC($a1)
/* 1150 */ andi   $t9, $v0, 0x20
.L1154:
/* 1154 */ beqz   $t9, .L11C0
/* 1158 */ andi   $t8, $v0, 0x40
/* 115C */ add.s  $f4, $f0, $f20
/* 1160 */ lh     $t8, 0x32($a1)
/* 1164 */ mul.s  $f6, $f4, $f22
/* 1168 */ nop
/* 116C */ mul.s  $f8, $f24, $f6
/* 1170 */ trunc.w.s $f10, $f8
/* 1174 */ mfc1   $t6, $f10
/* 1178 */ nop
/* 117C */ addu   $v0, $t8, $t6
/* 1180 */ sll    $t7, $v0, 16
/* 1184 */ sra    $v0, $t7, 16
/* 1188 */ slti   $at, $v0, 0x100
/* 118C */ bnez   $at, .L1198
/* 1190 */ nop
/* 1194 */ addiu  $v0, $zero, 0xFF
.L1198:
/* 1198 */ lw     $t8, 0x4($a1)
/* 119C */ sll    $t6, $s1, 4
/* 11A0 */ sll    $t9, $a0, 4
/* 11A4 */ addu   $t7, $t8, $t6
/* 11A8 */ addu   $t8, $t7, $t9
/* 11AC */ sll    $t6, $s2, 4
/* 11B0 */ addu   $t7, $t8, $t6
/* 11B4 */ addu   $t9, $t7, $s0
/* 11B8 */ b      .L1224
/* 11BC */ sb     $v0, 0xF($t9)
.L11C0:
/* 11C0 */ beqz   $t8, .L1224
/* 11C4 */ addu   $t6, $s1, $a0
/* 11C8 */ addu   $t7, $t6, $s2
/* 11CC */ slt    $at, $s7, $t7
/* 11D0 */ bnel   $at, $zero, .L1204
/* 11D4 */ lw     $t9, 0x4($a1)
/* 11D8 */ lw     $t9, 0x4($a1)
/* 11DC */ sll    $t8, $s1, 4
/* 11E0 */ sll    $t7, $a0, 4
/* 11E4 */ addu   $t6, $t9, $t8
/* 11E8 */ addu   $t9, $t6, $t7
/* 11EC */ sll    $t8, $s2, 4
/* 11F0 */ addu   $t6, $t9, $t8
/* 11F4 */ addu   $t7, $t6, $s0
/* 11F8 */ b      .L1224
/* 11FC */ sb     $s5, 0xF($t7)
/* 1200 */ lw     $t9, 0x4($a1)
.L1204:
/* 1204 */ sll    $t8, $s1, 4
/* 1208 */ sll    $t7, $a0, 4
/* 120C */ addu   $t6, $t9, $t8
/* 1210 */ addu   $t9, $t6, $t7
/* 1214 */ sll    $t8, $s2, 4
/* 1218 */ addu   $t6, $t9, $t8
/* 121C */ addu   $t7, $t6, $s0
/* 1220 */ sb     $zero, 0xF($t7)
.L1224:
/* 1224 */ addiu  $a0, $a0, 0x1
/* 1228 */ bnel   $a0, $t3, .L10A0
/* 122C */ lw     $t9, 0x0($s3)
/* 1230 */ b      .L13E0
/* 1234 */ addiu  $s2, $s2, 0x5
.L1238:
/* 1238 */ lw     $a1, GOT_data($gp)
/* 123C */ sw     $t5, 0x74($sp)
/* 1240 */ lw     $a1, %lo(data_2AC)($a1)
/* 1244 */ addu   $a0, $t5, $a1
/* 1248 */ sll    $t9, $a0, 16
/* 124C */ sra    $a0, $t9, 16
/* 1250 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1254 */ jalr   $t9
/* 1258 */ nop
/* 125C */ add.s  $f16, $f0, $f20
/* 1260 */ addu   $a3, $s1, $s2
/* 1264 */ addu   $v1, $a3, $s4
/* 1268 */ sll    $t6, $v1, 4
/* 126C */ mul.s  $f2, $f16, $f22
/* 1270 */ lw     $gp, 0x64($sp)
/* 1274 */ addiu  $t4, $zero, 0x4
/* 1278 */ lw     $t5, 0x74($sp)
/* 127C */ or     $v1, $t6, $zero
/* 1280 */ or     $a0, $zero, $zero
/* 1284 */ mul.s  $f18, $f28, $f2
/* 1288 */ nop
/* 128C */ mul.s  $f6, $f30, $f2
/* 1290 */ trunc.w.s $f4, $f18
/* 1294 */ trunc.w.s $f8, $f6
/* 1298 */ mfc1   $a2, $f4
/* 129C */ mfc1   $t2, $f8
/* 12A0 */ sll    $t9, $a2, 16
/* 12A4 */ sra    $t8, $t9, 16
/* 12A8 */ sll    $t7, $t2, 16
/* 12AC */ sra    $t9, $t7, 16
/* 12B0 */ addiu  $t2, $t9, 0xB9
/* 12B4 */ addiu  $t0, $t8, 0x41
/* 12B8 */ addiu  $t1, $t8, 0x7D
.L12BC:
/* 12BC */ lw     $t6, 0x0($s3)
/* 12C0 */ addiu  $t8, $zero, 0x190
/* 12C4 */ lw     $t7, 0x4($t6)
/* 12C8 */ addu   $t9, $t7, $v1
/* 12CC */ sh     $t8, 0x4($t9)
/* 12D0 */ lw     $t6, 0x0($s3)
/* 12D4 */ lw     $t7, 0x4($t6)
/* 12D8 */ addu   $t8, $t7, $v1
/* 12DC */ sb     $t0, 0xC($t8)
/* 12E0 */ lw     $t9, 0x0($s3)
/* 12E4 */ lw     $t6, 0x4($t9)
/* 12E8 */ addu   $t7, $t6, $v1
/* 12EC */ sb     $t1, 0xD($t7)
/* 12F0 */ lw     $t8, 0x0($s3)
/* 12F4 */ lw     $t9, 0x4($t8)
/* 12F8 */ addu   $t6, $t9, $v1
/* 12FC */ sb     $t2, 0xE($t6)
/* 1300 */ lw     $a1, 0x0($s3)
/* 1304 */ addiu  $v1, $v1, 0x10
/* 1308 */ lw     $v0, 0xC($a1)
/* 130C */ andi   $t7, $v0, 0x20
/* 1310 */ beqz   $t7, .L1374
/* 1314 */ andi   $t8, $v0, 0x40
/* 1318 */ mul.s  $f10, $f26, $f2
/* 131C */ lh     $t8, 0x32($a1)
/* 1320 */ sll    $s0, $s4, 4
/* 1324 */ trunc.w.s $f16, $f10
/* 1328 */ mfc1   $t9, $f16
/* 132C */ nop
/* 1330 */ addu   $v0, $t8, $t9
/* 1334 */ sll    $t6, $v0, 16
/* 1338 */ sra    $v0, $t6, 16
/* 133C */ slti   $at, $v0, 0x100
/* 1340 */ bnel   $at, $zero, .L1350
/* 1344 */ lw     $t8, 0x4($a1)
/* 1348 */ addiu  $v0, $zero, 0xFF
/* 134C */ lw     $t8, 0x4($a1)
.L1350:
/* 1350 */ sll    $t9, $s1, 4
/* 1354 */ sll    $t7, $a0, 4
/* 1358 */ addu   $t6, $t8, $t9
/* 135C */ addu   $t8, $t6, $t7
/* 1360 */ sll    $t9, $s2, 4
/* 1364 */ addu   $t6, $t8, $t9
/* 1368 */ addu   $t7, $t6, $s0
/* 136C */ b      .L13D0
/* 1370 */ sb     $v0, 0xF($t7)
.L1374:
/* 1374 */ beqz   $t8, .L13D0
/* 1378 */ slt    $at, $s7, $a3
/* 137C */ bnez   $at, .L13AC
/* 1380 */ sll    $s0, $s4, 4
/* 1384 */ lw     $t9, 0x4($a1)
/* 1388 */ sll    $t6, $s1, 4
/* 138C */ sll    $t8, $a0, 4
/* 1390 */ addu   $t7, $t9, $t6
/* 1394 */ addu   $t9, $t7, $t8
/* 1398 */ sll    $t6, $s2, 4
/* 139C */ addu   $t7, $t9, $t6
/* 13A0 */ addu   $t8, $t7, $s0
/* 13A4 */ b      .L13D0
/* 13A8 */ sb     $s5, 0xF($t8)
.L13AC:
/* 13AC */ lw     $t9, 0x4($a1)
/* 13B0 */ sll    $t6, $s1, 4
/* 13B4 */ sll    $t8, $a0, 4
/* 13B8 */ addu   $t7, $t9, $t6
/* 13BC */ addu   $t9, $t7, $t8
/* 13C0 */ sll    $t6, $s2, 4
/* 13C4 */ addu   $t7, $t9, $t6
/* 13C8 */ addu   $t8, $t7, $s0
/* 13CC */ sb     $zero, 0xF($t8)
.L13D0:
/* 13D0 */ addiu  $a0, $a0, 0x1
/* 13D4 */ bne    $a0, $t4, .L12BC
/* 13D8 */ addiu  $a3, $a3, 0x1
/* 13DC */ addiu  $s2, $s2, 0x4
.L13E0:
/* 13E0 */ lw     $t9, 0xA4($sp)
/* 13E4 */ lui    $at, 0x1
/* 13E8 */ addiu  $t6, $zero, 0x1
/* 13EC */ ori    $at, $at, 0x1FF7
/* 13F0 */ addiu  $t5, $t5, 0x1FFF
/* 13F4 */ subu   $t7, $t6, $t9
/* 13F8 */ bne    $t5, $at, .L1058
/* 13FC */ sw     $t7, 0xA4($sp)
/* 1400 */ lw     $a1, 0x0($s3)
/* 1404 */ addiu  $s6, $s6, 0x1
/* 1408 */ addiu  $s1, $s1, 0x29
/* 140C */ lbu    $t8, 0x34($a1)
/* 1410 */ slt    $at, $s6, $t8
/* 1414 */ bnel   $at, $zero, .L1050
/* 1418 */ or     $s2, $zero, $zero
/* 141C */ b      .L17BC
/* 1420 */ nop
.L1424:
/* 1424 */ beqz   $v1, .L17BC
/* 1428 */ nop
/* 142C */ lh     $t9, 0x32($a1)
/* 1430 */ lbu    $v0, 0x34($a1)
/* 1434 */ lbu    $t6, 0x35($a1)
/* 1438 */ mtc1   $t9, $f18
/* 143C */ multu  $v0, $fp
/* 1440 */ or     $s6, $zero, $zero
/* 1444 */ cvt.s.w $f4, $f18
/* 1448 */ mflo   $v1
/* 144C */ mtc1   $v1, $f8
/* 1450 */ nop
/* 1454 */ multu  $t6, $v1
/* 1458 */ cvt.s.w $f10, $f8
/* 145C */ mflo   $s4
/* 1460 */ bgez   $v0, .L1470
/* 1464 */ sra    $a0, $v0, 1
/* 1468 */ addiu  $at, $v0, 0x1
/* 146C */ sra    $a0, $at, 1
.L1470:
/* 1470 */ lui    $at, 0x437F
/* 1474 */ mtc1   $at, $f6
/* 1478 */ nop
/* 147C */ div.s  $f0, $f4, $f6
/* 1480 */ sub.s  $f0, $f20, $f0
/* 1484 */ mul.s  $f16, $f10, $f0
/* 1488 */ trunc.w.s $f18, $f16
/* 148C */ mfc1   $s7, $f18
/* 1490 */ blez   $v0, .L17BC
/* 1494 */ or     $s2, $zero, $zero
.L1498:
/* 1498 */ sw     $zero, 0xA4($sp)
/* 149C */ or     $t5, $zero, $zero
.L14A0:
/* 14A0 */ lw     $t8, 0xA4($sp)
/* 14A4 */ bnez   $t8, .L1648
/* 14A8 */ nop
/* 14AC */ lw     $a1, GOT_data($gp)
/* 14B0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 14B4 */ sw     $t5, 0x74($sp)
/* 14B8 */ lw     $a1, %lo(data_2AC)($a1)
/* 14BC */ addu   $a0, $t5, $a1
/* 14C0 */ sll    $t6, $a0, 16
/* 14C4 */ jalr   $t9
/* 14C8 */ sra    $a0, $t6, 16
/* 14CC */ lw     $gp, 0x64($sp)
/* 14D0 */ addiu  $t3, $zero, 0x5
/* 14D4 */ lw     $t5, 0x74($sp)
/* 14D8 */ or     $a0, $zero, $zero
/* 14DC */ lw     $a1, 0x0($s3)
.L14E0:
/* 14E0 */ lw     $v0, 0xC($a1)
/* 14E4 */ andi   $t7, $v0, 0x4000
/* 14E8 */ bnel   $t7, $zero, .L1544
/* 14EC */ andi   $t8, $v0, 0x20
/* 14F0 */ multu  $s6, $fp
/* 14F4 */ mflo   $t8
/* 14F8 */ addu   $t6, $t8, $a0
/* 14FC */ lw     $t8, 0x4($a1)
/* 1500 */ addu   $t9, $t6, $s2
/* 1504 */ addu   $v1, $t9, $s4
/* 1508 */ sll    $t7, $v1, 4
/* 150C */ addu   $t6, $t8, $t7
/* 1510 */ sb     $s5, 0xC($t6)
/* 1514 */ lw     $t9, 0x0($s3)
/* 1518 */ or     $v1, $t7, $zero
/* 151C */ lw     $t7, 0x4($t9)
/* 1520 */ addu   $t8, $t7, $v1
/* 1524 */ sb     $s5, 0xD($t8)
/* 1528 */ lw     $t6, 0x0($s3)
/* 152C */ lw     $t9, 0x4($t6)
/* 1530 */ addu   $t7, $t9, $v1
/* 1534 */ sb     $s5, 0xE($t7)
/* 1538 */ lw     $a1, 0x0($s3)
/* 153C */ lw     $v0, 0xC($a1)
/* 1540 */ andi   $t8, $v0, 0x20
.L1544:
/* 1544 */ beqz   $t8, .L15C0
/* 1548 */ andi   $t6, $v0, 0x40
/* 154C */ add.s  $f4, $f0, $f20
/* 1550 */ lh     $t6, 0x32($a1)
/* 1554 */ sll    $s1, $s6, 2
/* 1558 */ addu   $s1, $s1, $s6
/* 155C */ mul.s  $f6, $f4, $f22
/* 1560 */ sll    $s1, $s1, 3
/* 1564 */ addu   $s1, $s1, $s6
/* 1568 */ sll    $s0, $s4, 4
/* 156C */ mul.s  $f8, $f24, $f6
/* 1570 */ trunc.w.s $f10, $f8
/* 1574 */ mfc1   $t9, $f10
/* 1578 */ nop
/* 157C */ addu   $v0, $t6, $t9
/* 1580 */ sll    $t7, $v0, 16
/* 1584 */ sra    $v0, $t7, 16
/* 1588 */ slti   $at, $v0, 0x100
/* 158C */ bnel   $at, $zero, .L159C
/* 1590 */ lw     $t6, 0x4($a1)
/* 1594 */ addiu  $v0, $zero, 0xFF
/* 1598 */ lw     $t6, 0x4($a1)
.L159C:
/* 159C */ sll    $t9, $s1, 4
/* 15A0 */ sll    $t8, $a0, 4
/* 15A4 */ addu   $t7, $t6, $t9
/* 15A8 */ addu   $t6, $t7, $t8
/* 15AC */ sll    $t9, $s2, 4
/* 15B0 */ addu   $t7, $t6, $t9
/* 15B4 */ addu   $t8, $t7, $s0
/* 15B8 */ b      .L1634
/* 15BC */ sb     $v0, 0xF($t8)
.L15C0:
/* 15C0 */ beql   $t6, $zero, .L1638
/* 15C4 */ addiu  $a0, $a0, 0x1
/* 15C8 */ multu  $s6, $fp
/* 15CC */ sll    $s0, $s4, 4
/* 15D0 */ mflo   $s1
/* 15D4 */ addu   $t9, $s1, $a0
/* 15D8 */ addu   $t7, $t9, $s2
/* 15DC */ slt    $at, $s7, $t7
/* 15E0 */ bnel   $at, $zero, .L1614
/* 15E4 */ lw     $t8, 0x4($a1)
/* 15E8 */ lw     $t8, 0x4($a1)
/* 15EC */ sll    $t6, $s1, 4
/* 15F0 */ sll    $t7, $a0, 4
/* 15F4 */ addu   $t9, $t8, $t6
/* 15F8 */ addu   $t8, $t9, $t7
/* 15FC */ sll    $t6, $s2, 4
/* 1600 */ addu   $t9, $t8, $t6
/* 1604 */ addu   $t7, $t9, $s0
/* 1608 */ b      .L1634
/* 160C */ sb     $s5, 0xF($t7)
/* 1610 */ lw     $t8, 0x4($a1)
.L1614:
/* 1614 */ sll    $t6, $s1, 4
/* 1618 */ sll    $t7, $a0, 4
/* 161C */ addu   $t9, $t8, $t6
/* 1620 */ addu   $t8, $t9, $t7
/* 1624 */ sll    $t6, $s2, 4
/* 1628 */ addu   $t9, $t8, $t6
/* 162C */ addu   $t7, $t9, $s0
/* 1630 */ sb     $zero, 0xF($t7)
.L1634:
/* 1634 */ addiu  $a0, $a0, 0x1
.L1638:
/* 1638 */ bnel   $a0, $t3, .L14E0
/* 163C */ lw     $a1, 0x0($s3)
/* 1640 */ b      .L1784
/* 1644 */ addiu  $s2, $s2, 0x5
.L1648:
/* 1648 */ lw     $a1, GOT_data($gp)
/* 164C */ lw     $t9, GOT_sinCosF_A($gp)
/* 1650 */ sw     $t5, 0x74($sp)
/* 1654 */ lw     $a1, %lo(data_2AC)($a1)
/* 1658 */ addu   $a0, $t5, $a1
/* 165C */ sll    $t8, $a0, 16
/* 1660 */ jalr   $t9
/* 1664 */ sra    $a0, $t8, 16
/* 1668 */ lw     $gp, 0x64($sp)
/* 166C */ addiu  $t4, $zero, 0x4
/* 1670 */ lw     $t5, 0x74($sp)
/* 1674 */ or     $a0, $zero, $zero
/* 1678 */ lw     $a1, 0x0($s3)
.L167C:
/* 167C */ lw     $v0, 0xC($a1)
/* 1680 */ andi   $t9, $v0, 0x20
/* 1684 */ beqz   $t9, .L1700
/* 1688 */ andi   $t7, $v0, 0x40
/* 168C */ add.s  $f16, $f0, $f20
/* 1690 */ lh     $t7, 0x32($a1)
/* 1694 */ sll    $s1, $s6, 2
/* 1698 */ addu   $s1, $s1, $s6
/* 169C */ mul.s  $f18, $f16, $f22
/* 16A0 */ sll    $s1, $s1, 3
/* 16A4 */ addu   $s1, $s1, $s6
/* 16A8 */ sll    $s0, $s4, 4
/* 16AC */ mul.s  $f4, $f26, $f18
/* 16B0 */ trunc.w.s $f6, $f4
/* 16B4 */ mfc1   $t8, $f6
/* 16B8 */ nop
/* 16BC */ addu   $v0, $t7, $t8
/* 16C0 */ sll    $t6, $v0, 16
/* 16C4 */ sra    $v0, $t6, 16
/* 16C8 */ slti   $at, $v0, 0x100
/* 16CC */ bnel   $at, $zero, .L16DC
/* 16D0 */ lw     $t7, 0x4($a1)
/* 16D4 */ addiu  $v0, $zero, 0xFF
/* 16D8 */ lw     $t7, 0x4($a1)
.L16DC:
/* 16DC */ sll    $t8, $s1, 4
/* 16E0 */ sll    $t9, $a0, 4
/* 16E4 */ addu   $t6, $t7, $t8
/* 16E8 */ addu   $t7, $t6, $t9
/* 16EC */ sll    $t8, $s2, 4
/* 16F0 */ addu   $t6, $t7, $t8
/* 16F4 */ addu   $t9, $t6, $s0
/* 16F8 */ b      .L1774
/* 16FC */ sb     $v0, 0xF($t9)
.L1700:
/* 1700 */ beql   $t7, $zero, .L1778
/* 1704 */ addiu  $a0, $a0, 0x1
/* 1708 */ multu  $s6, $fp
/* 170C */ sll    $s0, $s4, 4
/* 1710 */ mflo   $s1
/* 1714 */ addu   $t8, $s1, $a0
/* 1718 */ addu   $t6, $t8, $s2
/* 171C */ slt    $at, $s7, $t6
/* 1720 */ bnel   $at, $zero, .L1754
/* 1724 */ lw     $t9, 0x4($a1)
/* 1728 */ lw     $t9, 0x4($a1)
/* 172C */ sll    $t7, $s1, 4
/* 1730 */ sll    $t6, $a0, 4
/* 1734 */ addu   $t8, $t9, $t7
/* 1738 */ addu   $t9, $t8, $t6
/* 173C */ sll    $t7, $s2, 4
/* 1740 */ addu   $t8, $t9, $t7
/* 1744 */ addu   $t6, $t8, $s0
/* 1748 */ b      .L1774
/* 174C */ sb     $s5, 0xF($t6)
/* 1750 */ lw     $t9, 0x4($a1)
.L1754:
/* 1754 */ sll    $t7, $s1, 4
/* 1758 */ sll    $t6, $a0, 4
/* 175C */ addu   $t8, $t9, $t7
/* 1760 */ addu   $t9, $t8, $t6
/* 1764 */ sll    $t7, $s2, 4
/* 1768 */ addu   $t8, $t9, $t7
/* 176C */ addu   $t6, $t8, $s0
/* 1770 */ sb     $zero, 0xF($t6)
.L1774:
/* 1774 */ addiu  $a0, $a0, 0x1
.L1778:
/* 1778 */ bnel   $a0, $t4, .L167C
/* 177C */ lw     $a1, 0x0($s3)
/* 1780 */ addiu  $s2, $s2, 0x4
.L1784:
/* 1784 */ lw     $t9, 0xA4($sp)
/* 1788 */ lui    $at, 0x1
/* 178C */ addiu  $t7, $zero, 0x1
/* 1790 */ ori    $at, $at, 0x1FF7
/* 1794 */ addiu  $t5, $t5, 0x1FFF
/* 1798 */ subu   $t8, $t7, $t9
/* 179C */ bne    $t5, $at, .L14A0
/* 17A0 */ sw     $t8, 0xA4($sp)
/* 17A4 */ lw     $a1, 0x0($s3)
/* 17A8 */ addiu  $s6, $s6, 0x1
/* 17AC */ lbu    $t6, 0x34($a1)
/* 17B0 */ slt    $at, $s6, $t6
/* 17B4 */ bnel   $at, $zero, .L1498
/* 17B8 */ or     $s2, $zero, $zero
.L17BC:
/* 17BC */ lw     $s1, GOT_D_8008C950($gp)
.L17C0:
/* 17C0 */ lw     $t7, GOT_bss($gp)
/* 17C4 */ addiu  $s3, $s3, 0x4
/* 17C8 */ addiu  $t7, $t7, %lo(bss_28)
/* 17CC */ bnel   $s3, $t7, .LE40
/* 17D0 */ lw     $a1, 0x0($s3)
/* 17D4 */ lbu    $v0, 0x0($s1)
/* 17D8 */ lw     $a1, GOT_data($gp)
/* 17DC */ lw     $v1, GOT_data($gp)
/* 17E0 */ sll    $t9, $v0, 2
/* 17E4 */ addu   $t9, $t9, $v0
/* 17E8 */ sll    $t9, $t9, 2
/* 17EC */ subu   $t9, $t9, $v0
/* 17F0 */ lw     $a1, %lo(data_2AC)($a1)
/* 17F4 */ sll    $t9, $t9, 2
/* 17F8 */ lw     $at, GOT_data($gp)
/* 17FC */ subu   $t9, $t9, $v0
/* 1800 */ sll    $t9, $t9, 2
/* 1804 */ addu   $a1, $a1, $t9
/* 1808 */ lw     $v1, %lo(data_2B0)($v1)
/* 180C */ ori    $a0, $zero, 0xFFFF
/* 1810 */ sw     $a1, %lo(data_2AC)($at)
/* 1814 */ slt    $at, $a1, $a0
/* 1818 */ bnez   $at, .L1834
/* 181C */ addu   $v1, $v1, $t9
/* 1820 */ lui    $at, 0xFFFF
/* 1824 */ ori    $at, $at, 0x1
/* 1828 */ addu   $a1, $a1, $at
/* 182C */ lw     $at, GOT_data($gp)
/* 1830 */ sw     $a1, %lo(data_2AC)($at)
.L1834:
/* 1834 */ lw     $at, GOT_data($gp)
/* 1838 */ sw     $v1, %lo(data_2B0)($at)
/* 183C */ slt    $at, $v1, $a0
/* 1840 */ bnez   $at, .L1858
/* 1844 */ lui    $at, 0xFFFF
/* 1848 */ ori    $at, $at, 0x1
/* 184C */ addu   $v1, $v1, $at
/* 1850 */ lw     $at, GOT_data($gp)
/* 1854 */ sw     $v1, %lo(data_2B0)($at)
.L1858:
/* 1858 */ lw     $at, GOT_bss($gp)
/* 185C */ ldc1   $f20, 0x10($sp)
/* 1860 */ ldc1   $f22, 0x18($sp)
/* 1864 */ sb     $zero, %lo(bss_0)($at)
/* 1868 */ lw     $ra, 0x6C($sp)
/* 186C */ ldc1   $f24, 0x20($sp)
/* 1870 */ ldc1   $f26, 0x28($sp)
/* 1874 */ ldc1   $f28, 0x30($sp)
/* 1878 */ ldc1   $f30, 0x38($sp)
/* 187C */ lw     $s0, 0x44($sp)
/* 1880 */ lw     $s1, 0x48($sp)
/* 1884 */ lw     $s2, 0x4C($sp)
/* 1888 */ lw     $s3, 0x50($sp)
/* 188C */ lw     $s4, 0x54($sp)
/* 1890 */ lw     $s5, 0x58($sp)
/* 1894 */ lw     $s6, 0x5C($sp)
/* 1898 */ lw     $s7, 0x60($sp)
/* 189C */ lw     $fp, 0x68($sp)
/* 18A0 */ jr     $ra
/* 18A4 */ addiu  $sp, $sp, 0xC0

# Draws all effects with a view of their own.
# export 2
glabel wavepicDraw
/* 18A8 */ lui    $gp, 0x0
/* 18AC */ ori    $gp, $gp, 0x0
/* 18B0 */ nop
/* 18B4 */ addiu  $sp, $sp, -0x190
/* 18B8 */ sw     $s3, 0x40($sp)
/* 18BC */ or     $s3, $a0, $zero
/* 18C0 */ sw     $ra, 0x5C($sp)
/* 18C4 */ sw     $fp, 0x58($sp)
/* 18C8 */ sw     $gp, 0x54($sp)
/* 18CC */ sw     $s7, 0x50($sp)
/* 18D0 */ sw     $s6, 0x4C($sp)
/* 18D4 */ sw     $s5, 0x48($sp)
/* 18D8 */ sw     $s4, 0x44($sp)
/* 18DC */ sw     $s2, 0x3C($sp)
/* 18E0 */ sw     $s1, 0x38($sp)
/* 18E4 */ sw     $s0, 0x34($sp)
/* 18E8 */ sdc1   $f22, 0x28($sp)
/* 18EC */ sdc1   $f20, 0x20($sp)
/* 18F0 */ sw     $a1, 0x194($sp)
/* 18F4 */ lw     $t9, GOT_camGetView($gp)
/* 18F8 */ jalr   $t9
/* 18FC */ nop
/* 1900 */ lw     $gp, 0x54($sp)
/* 1904 */ or     $s0, $v0, $zero
/* 1908 */ addiu  $t7, $zero, 0x1
/* 190C */ lw     $v1, GOT_bss($gp)
/* 1910 */ addiu  $v1, $v1, %lo(bss_0)
/* 1914 */ lbu    $t6, 0x0($v1)
/* 1918 */ beql   $t6, $zero, .L192C
/* 191C */ sb     $t7, 0x0($v1)
/* 1920 */ b      .L2800
/* 1924 */ or     $v0, $zero, $zero
/* 1928 */ sb     $t7, 0x0($v1)
.L192C:
/* 192C */ lw     $t9, GOT_camSetActive($gp)
/* 1930 */ or     $a0, $zero, $zero
/* 1934 */ jalr   $t9
/* 1938 */ nop
/* 193C */ lw     $gp, 0x54($sp)
/* 1940 */ lw     $t9, GOT_camGetView($gp)
/* 1944 */ jalr   $t9
/* 1948 */ nop
/* 194C */ lw     $gp, 0x54($sp)
/* 1950 */ sw     $v0, 0x130($sp)
/* 1954 */ lw     $t9, GOT_func_800013F0($gp)
/* 1958 */ jalr   $t9
/* 195C */ nop
/* 1960 */ lw     $gp, 0x54($sp)
/* 1964 */ lui    $at, 0x428C
/* 1968 */ mtc1   $at, $f12
/* 196C */ lw     $t9, GOT_camSetFov($gp)
/* 1970 */ swc1   $f0, 0x110($sp)
/* 1974 */ jalr   $t9
/* 1978 */ nop
/* 197C */ lw     $gp, 0x54($sp)
/* 1980 */ lui    $at, 0x3F80
/* 1984 */ mtc1   $at, $f20
/* 1988 */ lw     $t9, GOT_camSetAspect($gp)
/* 198C */ mov.s  $f12, $f20
/* 1990 */ jalr   $t9
/* 1994 */ nop
/* 1998 */ lw     $v0, 0x130($sp)
/* 199C */ lw     $gp, 0x54($sp)
/* 19A0 */ lwc1   $f4, 0xC($v0)
/* 19A4 */ swc1   $f4, 0x128($sp)
/* 19A8 */ lwc1   $f6, 0x10($v0)
/* 19AC */ swc1   $f6, 0x124($sp)
/* 19B0 */ lwc1   $f8, 0x14($v0)
/* 19B4 */ swc1   $f8, 0x120($sp)
/* 19B8 */ lh     $t8, 0x2($s0)
/* 19BC */ sw     $t8, 0x11C($sp)
/* 19C0 */ lh     $t9, 0x0($s0)
/* 19C4 */ sw     $t9, 0x118($sp)
/* 19C8 */ lw     $t9, GOT_camGetView($gp)
/* 19CC */ lh     $t5, 0x4($s0)
/* 19D0 */ jalr   $t9
/* 19D4 */ sw     $t5, 0x114($sp)
/* 19D8 */ lw     $v1, 0x130($sp)
/* 19DC */ sw     $v0, 0x12C($sp)
/* 19E0 */ lw     $gp, 0x54($sp)
/* 19E4 */ lh     $t6, 0x2($v1)
/* 19E8 */ or     $a0, $zero, $zero
/* 19EC */ sh     $t6, 0x2($v0)
/* 19F0 */ lwc1   $f10, 0x44($v1)
/* 19F4 */ swc1   $f10, 0xC($v0)
/* 19F8 */ lwc1   $f16, 0x48($v1)
/* 19FC */ swc1   $f16, 0x10($v0)
/* 1A00 */ lwc1   $f18, 0x4C($v1)
/* 1A04 */ swc1   $f18, 0x14($v0)
/* 1A08 */ lw     $t9, GOT_camSetActive($gp)
/* 1A0C */ jalr   $t9
/* 1A10 */ nop
/* 1A14 */ lw     $gp, 0x54($sp)
/* 1A18 */ lui    $a2, 0xC2F0
/* 1A1C */ lui    $a3, 0x42F0
/* 1A20 */ lw     $at, GOT_ro($gp)
/* 1A24 */ lw     $t9, GOT_camSetOrtho($gp)
/* 1A28 */ lwc1   $f12, %lo(ro_0)($at)
/* 1A2C */ lw     $at, GOT_ro($gp)
/* 1A30 */ jalr   $t9
/* 1A34 */ lwc1   $f14, %lo(ro_4)($at)
/* 1A38 */ lw     $gp, 0x54($sp)
/* 1A3C */ lui    $at, 0x4220
/* 1A40 */ lui    $s6, 0x100
/* 1A44 */ lw     $t7, GOT_bss($gp)
/* 1A48 */ mtc1   $at, $f12
/* 1A4C */ mtc1   $zero, $f22
/* 1A50 */ addiu  $t7, $t7, %lo(bss_8)
/* 1A54 */ sw     $t7, 0x84($sp)
/* 1A58 */ ori    $s6, $s6, 0xE01C
/* 1A5C */ addiu  $fp, $zero, 0x4
/* 1A60 */ lui    $s7, 0x8000
.L1A64:
/* 1A64 */ lw     $t8, 0x84($sp)
/* 1A68 */ lw     $v0, 0x0($t8)
/* 1A6C */ beqz   $v0, .L275C
/* 1A70 */ nop
/* 1A74 */ lw     $a3, 0x14($v0)
/* 1A78 */ lw     $v1, 0xC($v0)
/* 1A7C */ lw     $a0, 0x10($v0)
/* 1A80 */ andi   $t0, $v1, 0x10
/* 1A84 */ subu   $t1, $a3, $a0
/* 1A88 */ bgez   $a3, .L1A98
/* 1A8C */ sra    $a1, $a3, 2
/* 1A90 */ addiu  $at, $a3, 0x3
/* 1A94 */ sra    $a1, $at, 2
.L1A98:
/* 1A98 */ bgez   $a3, .L1AA8
/* 1A9C */ sra    $a2, $a3, 1
/* 1AA0 */ addiu  $at, $a3, 0x1
/* 1AA4 */ sra    $a2, $at, 1
.L1AA8:
/* 1AA8 */ beqz   $t0, .L1B20
/* 1AAC */ slt    $at, $a1, $a0
/* 1AB0 */ bnez   $at, .L1B20
/* 1AB4 */ subu   $t9, $a1, $a0
/* 1AB8 */ mtc1   $t9, $f4
/* 1ABC */ mtc1   $a1, $f8
/* 1AC0 */ cvt.s.w $f6, $f4
/* 1AC4 */ cvt.s.w $f10, $f8
/* 1AC8 */ div.s  $f16, $f6, $f10
/* 1ACC */ sub.s  $f0, $f20, $f16
/* 1AD0 */ c.lt.s $f0, $f22
/* 1AD4 */ nop
/* 1AD8 */ bc1fl  .L1AEC
/* 1ADC */ c.lt.s $f20, $f0
/* 1AE0 */ b      .L1AFC
/* 1AE4 */ mov.s  $f0, $f22
/* 1AE8 */ c.lt.s $f20, $f0
.L1AEC:
/* 1AEC */ nop
/* 1AF0 */ bc1fl  .L1B00
/* 1AF4 */ lh     $t5, 0x2A($v0)
/* 1AF8 */ mov.s  $f0, $f20
.L1AFC:
/* 1AFC */ lh     $t5, 0x2A($v0)
.L1B00:
/* 1B00 */ mtc1   $t5, $f18
/* 1B04 */ nop
/* 1B08 */ cvt.s.w $f4, $f18
/* 1B0C */ mul.s  $f8, $f4, $f0
/* 1B10 */ trunc.w.s $f6, $f8
/* 1B14 */ mfc1   $s0, $f6
/* 1B18 */ b      .L1D88
/* 1B1C */ nop
.L1B20:
/* 1B20 */ beqz   $t0, .L1BA0
/* 1B24 */ sll    $t0, $a1, 2
/* 1B28 */ subu   $t0, $t0, $a1
/* 1B2C */ slt    $at, $a0, $t0
/* 1B30 */ bnez   $at, .L1BA0
/* 1B34 */ subu   $t7, $a0, $t0
/* 1B38 */ mtc1   $t7, $f10
/* 1B3C */ mtc1   $a1, $f18
/* 1B40 */ cvt.s.w $f16, $f10
/* 1B44 */ cvt.s.w $f4, $f18
/* 1B48 */ div.s  $f8, $f16, $f4
/* 1B4C */ sub.s  $f0, $f20, $f8
/* 1B50 */ c.lt.s $f0, $f22
/* 1B54 */ nop
/* 1B58 */ bc1fl  .L1B6C
/* 1B5C */ c.lt.s $f20, $f0
/* 1B60 */ b      .L1B7C
/* 1B64 */ mov.s  $f0, $f22
/* 1B68 */ c.lt.s $f20, $f0
.L1B6C:
/* 1B6C */ nop
/* 1B70 */ bc1fl  .L1B80
/* 1B74 */ lh     $t8, 0x2A($v0)
/* 1B78 */ mov.s  $f0, $f20
.L1B7C:
/* 1B7C */ lh     $t8, 0x2A($v0)
.L1B80:
/* 1B80 */ mtc1   $t8, $f6
/* 1B84 */ nop
/* 1B88 */ cvt.s.w $f10, $f6
/* 1B8C */ mul.s  $f18, $f10, $f0
/* 1B90 */ trunc.w.s $f16, $f18
/* 1B94 */ mfc1   $s0, $f16
/* 1B98 */ b      .L1D88
/* 1B9C */ nop
.L1BA0:
/* 1BA0 */ andi   $a1, $v1, 0x80
/* 1BA4 */ beqz   $a1, .L1C1C
/* 1BA8 */ slt    $at, $a2, $a0
/* 1BAC */ bnez   $at, .L1C1C
/* 1BB0 */ subu   $t5, $a2, $a0
/* 1BB4 */ mtc1   $t5, $f4
/* 1BB8 */ mtc1   $a2, $f6
/* 1BBC */ cvt.s.w $f8, $f4
/* 1BC0 */ cvt.s.w $f10, $f6
/* 1BC4 */ div.s  $f18, $f8, $f10
/* 1BC8 */ sub.s  $f0, $f20, $f18
/* 1BCC */ c.lt.s $f0, $f22
/* 1BD0 */ nop
/* 1BD4 */ bc1fl  .L1BE8
/* 1BD8 */ c.lt.s $f20, $f0
/* 1BDC */ b      .L1BF8
/* 1BE0 */ mov.s  $f0, $f22
/* 1BE4 */ c.lt.s $f20, $f0
.L1BE8:
/* 1BE8 */ nop
/* 1BEC */ bc1fl  .L1BFC
/* 1BF0 */ lh     $t6, 0x2A($v0)
/* 1BF4 */ mov.s  $f0, $f20
.L1BF8:
/* 1BF8 */ lh     $t6, 0x2A($v0)
.L1BFC:
/* 1BFC */ mtc1   $t6, $f16
/* 1C00 */ nop
/* 1C04 */ cvt.s.w $f4, $f16
/* 1C08 */ mul.s  $f6, $f4, $f0
/* 1C0C */ trunc.w.s $f8, $f6
/* 1C10 */ mfc1   $s0, $f8
/* 1C14 */ b      .L1D88
/* 1C18 */ nop
.L1C1C:
/* 1C1C */ beqz   $a1, .L1C94
/* 1C20 */ slt    $at, $a0, $a2
/* 1C24 */ bnez   $at, .L1C94
/* 1C28 */ subu   $t8, $a0, $a2
/* 1C2C */ mtc1   $t8, $f10
/* 1C30 */ mtc1   $a2, $f16
/* 1C34 */ cvt.s.w $f18, $f10
/* 1C38 */ cvt.s.w $f4, $f16
/* 1C3C */ div.s  $f6, $f18, $f4
/* 1C40 */ sub.s  $f0, $f20, $f6
/* 1C44 */ c.lt.s $f0, $f22
/* 1C48 */ nop
/* 1C4C */ bc1fl  .L1C60
/* 1C50 */ c.lt.s $f20, $f0
/* 1C54 */ b      .L1C70
/* 1C58 */ mov.s  $f0, $f22
/* 1C5C */ c.lt.s $f20, $f0
.L1C60:
/* 1C60 */ nop
/* 1C64 */ bc1fl  .L1C74
/* 1C68 */ lh     $t9, 0x2A($v0)
/* 1C6C */ mov.s  $f0, $f20
.L1C70:
/* 1C70 */ lh     $t9, 0x2A($v0)
.L1C74:
/* 1C74 */ mtc1   $t9, $f8
/* 1C78 */ nop
/* 1C7C */ cvt.s.w $f10, $f8
/* 1C80 */ mul.s  $f16, $f10, $f0
/* 1C84 */ trunc.w.s $f18, $f16
/* 1C88 */ mfc1   $s0, $f18
/* 1C8C */ b      .L1D88
/* 1C90 */ nop
.L1C94:
/* 1C94 */ andi   $a0, $v1, 0x200
/* 1C98 */ beqz   $a0, .L1D14
/* 1C9C */ addiu  $t6, $a3, -0x28
/* 1CA0 */ slt    $at, $t1, $t6
/* 1CA4 */ bnez   $at, .L1D14
/* 1CA8 */ subu   $t7, $t1, $a3
/* 1CAC */ addiu  $t8, $t7, 0x28
/* 1CB0 */ mtc1   $t8, $f4
/* 1CB4 */ nop
/* 1CB8 */ cvt.s.w $f6, $f4
/* 1CBC */ div.s  $f8, $f6, $f12
/* 1CC0 */ sub.s  $f0, $f20, $f8
/* 1CC4 */ c.lt.s $f0, $f22
/* 1CC8 */ nop
/* 1CCC */ bc1fl  .L1CE0
/* 1CD0 */ c.lt.s $f20, $f0
/* 1CD4 */ b      .L1CF0
/* 1CD8 */ mov.s  $f0, $f22
/* 1CDC */ c.lt.s $f20, $f0
.L1CE0:
/* 1CE0 */ nop
/* 1CE4 */ bc1fl  .L1CF4
/* 1CE8 */ lh     $t9, 0x2A($v0)
/* 1CEC */ mov.s  $f0, $f20
.L1CF0:
/* 1CF0 */ lh     $t9, 0x2A($v0)
.L1CF4:
/* 1CF4 */ mtc1   $t9, $f10
/* 1CF8 */ nop
/* 1CFC */ cvt.s.w $f16, $f10
/* 1D00 */ mul.s  $f18, $f16, $f0
/* 1D04 */ trunc.w.s $f4, $f18
/* 1D08 */ mfc1   $s0, $f4
/* 1D0C */ b      .L1D88
/* 1D10 */ nop
.L1D14:
/* 1D14 */ beqz   $a0, .L1D84
/* 1D18 */ slti   $at, $t1, 0x29
/* 1D1C */ beql   $at, $zero, .L1D88
/* 1D20 */ lh     $s0, 0x2A($v0)
/* 1D24 */ mtc1   $t1, $f6
/* 1D28 */ nop
/* 1D2C */ cvt.s.w $f8, $f6
/* 1D30 */ div.s  $f2, $f8, $f12
/* 1D34 */ c.lt.s $f2, $f22
/* 1D38 */ mov.s  $f0, $f2
/* 1D3C */ bc1fl  .L1D50
/* 1D40 */ c.lt.s $f20, $f2
/* 1D44 */ b      .L1D60
/* 1D48 */ mov.s  $f0, $f22
/* 1D4C */ c.lt.s $f20, $f2
.L1D50:
/* 1D50 */ nop
/* 1D54 */ bc1fl  .L1D64
/* 1D58 */ lh     $t6, 0x2A($v0)
/* 1D5C */ mov.s  $f0, $f20
.L1D60:
/* 1D60 */ lh     $t6, 0x2A($v0)
.L1D64:
/* 1D64 */ mtc1   $t6, $f10
/* 1D68 */ nop
/* 1D6C */ cvt.s.w $f16, $f10
/* 1D70 */ mul.s  $f18, $f16, $f0
/* 1D74 */ trunc.w.s $f4, $f18
/* 1D78 */ mfc1   $s0, $f4
/* 1D7C */ b      .L1D88
/* 1D80 */ nop
.L1D84:
/* 1D84 */ lh     $s0, 0x2A($v0)
.L1D88:
/* 1D88 */ bgez   $s0, .L1D98
/* 1D8C */ andi   $t8, $v1, 0x20
/* 1D90 */ b      .L1DA8
/* 1D94 */ or     $s0, $zero, $zero
.L1D98:
/* 1D98 */ slti   $at, $s0, 0x100
/* 1D9C */ bnez   $at, .L1DA8
/* 1DA0 */ nop
/* 1DA4 */ addiu  $s0, $zero, 0xFF
.L1DA8:
/* 1DA8 */ bnez   $t8, .L1DB8
/* 1DAC */ andi   $t9, $v1, 0x40
/* 1DB0 */ beql   $t9, $zero, .L1DDC
/* 1DB4 */ andi   $t7, $v1, 0x1
.L1DB8:
/* 1DB8 */ sh     $s0, 0x32($v0)
/* 1DBC */ lw     $t5, 0x84($sp)
/* 1DC0 */ lw     $v0, 0x0($t5)
/* 1DC4 */ lw     $v1, 0xC($v0)
/* 1DC8 */ andi   $t6, $v1, 0x20
/* 1DCC */ beql   $t6, $zero, .L1DDC
/* 1DD0 */ andi   $t7, $v1, 0x1
/* 1DD4 */ addiu  $s0, $zero, 0xFF
/* 1DD8 */ andi   $t7, $v1, 0x1
.L1DDC:
/* 1DDC */ beqz   $t7, .L1E78
/* 1DE0 */ andi   $t6, $v1, 0x2
/* 1DE4 */ lw     $a1, 0x8($v0)
/* 1DE8 */ andi   $t8, $v1, 0x1000
/* 1DEC */ beqz   $a1, .L1E78
/* 1DF0 */ nop
/* 1DF4 */ beql   $t8, $zero, .L1E38
/* 1DF8 */ lh     $t7, 0x24($v0)
/* 1DFC */ lh     $t9, 0x24($v0)
/* 1E00 */ lh     $a2, 0x2C($v0)
/* 1E04 */ lh     $a3, 0x2E($v0)
/* 1E08 */ sw     $t9, 0x10($sp)
/* 1E0C */ lh     $t5, 0x26($v0)
/* 1E10 */ lw     $t9, GOT_texDrawRects($gp)
/* 1E14 */ or     $a0, $s3, $zero
/* 1E18 */ sw     $t5, 0x14($sp)
/* 1E1C */ lh     $t6, 0x28($v0)
/* 1E20 */ sw     $s0, 0x1C($sp)
/* 1E24 */ jalr   $t9
/* 1E28 */ sw     $t6, 0x18($sp)
/* 1E2C */ b      .L1E6C
/* 1E30 */ lw     $gp, 0x54($sp)
/* 1E34 */ lh     $t7, 0x24($v0)
.L1E38:
/* 1E38 */ lh     $a2, 0x2C($v0)
/* 1E3C */ lh     $a3, 0x2E($v0)
/* 1E40 */ sw     $t7, 0x10($sp)
/* 1E44 */ lh     $t8, 0x26($v0)
/* 1E48 */ or     $a0, $s3, $zero
/* 1E4C */ sw     $t8, 0x14($sp)
/* 1E50 */ lh     $t9, 0x28($v0)
/* 1E54 */ sw     $s0, 0x1C($sp)
/* 1E58 */ sw     $t9, 0x18($sp)
/* 1E5C */ lw     $t9, GOT_texDrawRects($gp)
/* 1E60 */ jalr   $t9
/* 1E64 */ nop
/* 1E68 */ lw     $gp, 0x54($sp)
.L1E6C:
/* 1E6C */ lw     $t5, 0x84($sp)
/* 1E70 */ b      .L2744
/* 1E74 */ lw     $v0, 0x0($t5)
.L1E78:
/* 1E78 */ beql   $t6, $zero, .L2748
/* 1E7C */ lbu    $t7, 0x35($v0)
/* 1E80 */ lbu    $v1, 0x34($v0)
/* 1E84 */ lbu    $t7, 0x35($v0)
/* 1E88 */ lw     $t6, 0x8($v0)
/* 1E8C */ sll    $a2, $v1, 2
/* 1E90 */ addu   $a2, $a2, $v1
/* 1E94 */ sll    $a2, $a2, 3
/* 1E98 */ lw     $t5, 0x4($v0)
/* 1E9C */ lw     $s2, 0x0($v0)
/* 1EA0 */ addu   $a2, $a2, $v1
/* 1EA4 */ multu  $t7, $a2
/* 1EA8 */ sw     $t6, 0x178($sp)
/* 1EAC */ lh     $t7, 0x2C($v0)
/* 1EB0 */ lwc1   $f6, 0x38($v0)
/* 1EB4 */ lw     $at, GOT_ro($gp)
/* 1EB8 */ mtc1   $t7, $f8
/* 1EBC */ lw     $a3, GOT_data($gp)
/* 1EC0 */ lwc1   $f0, %lo(ro_8)($at)
/* 1EC4 */ cvt.s.w $f10, $f8
/* 1EC8 */ addiu  $a3, $a3, %lo(data_2B4)
/* 1ECC */ lwc1   $f4, 0x0($a3)
/* 1ED0 */ mflo   $t8
/* 1ED4 */ sll    $t9, $t8, 4
/* 1ED8 */ lw     $at, GOT_data($gp)
/* 1EDC */ add.s  $f16, $f6, $f10
/* 1EE0 */ addu   $s1, $t9, $t5
/* 1EE4 */ lw     $t9, 0x130($sp)
/* 1EE8 */ lw     $t6, 0x12C($sp)
/* 1EEC */ mul.s  $f18, $f16, $f0
/* 1EF0 */ addiu  $a0, $sp, 0x144
/* 1EF4 */ addiu  $a1, $sp, 0x134
/* 1EF8 */ or     $s5, $zero, $zero
/* 1EFC */ add.s  $f8, $f18, $f4
/* 1F00 */ lwc1   $f18, 0x4($a3)
/* 1F04 */ swc1   $f8, 0x134($sp)
/* 1F08 */ lh     $t8, 0x2E($v0)
/* 1F0C */ lwc1   $f8, 0x8($a3)
/* 1F10 */ swc1   $f22, 0x150($sp)
/* 1F14 */ mtc1   $t8, $f6
/* 1F18 */ swc1   $f22, 0x154($sp)
/* 1F1C */ swc1   $f22, 0x158($sp)
/* 1F20 */ cvt.s.w $f10, $f6
/* 1F24 */ lwc1   $f6, %lo(data_2C0)($at)
/* 1F28 */ swc1   $f20, 0x14C($sp)
/* 1F2C */ sh     $zero, 0x148($sp)
/* 1F30 */ ori    $t8, $zero, 0xFFFF
/* 1F34 */ mul.s  $f16, $f10, $f0
/* 1F38 */ add.s  $f10, $f8, $f6
/* 1F3C */ swc1   $f10, 0x13C($sp)
/* 1F40 */ add.s  $f4, $f16, $f18
/* 1F44 */ swc1   $f4, 0x138($sp)
/* 1F48 */ lh     $t5, 0x2($t9)
/* 1F4C */ sh     $t5, 0x146($sp)
/* 1F50 */ lh     $t7, 0x0($t6)
/* 1F54 */ subu   $t9, $t8, $t7
/* 1F58 */ sh     $t9, 0x144($sp)
/* 1F5C */ lw     $t9, GOT_vec3fRotate($gp)
/* 1F60 */ jalr   $t9
/* 1F64 */ nop
/* 1F68 */ lw     $v0, 0x12C($sp)
/* 1F6C */ lwc1   $f16, 0x134($sp)
/* 1F70 */ lwc1   $f8, 0x138($sp)
/* 1F74 */ lwc1   $f18, 0xC($v0)
/* 1F78 */ lw     $gp, 0x54($sp)
/* 1F7C */ lw     $t5, 0x84($sp)
/* 1F80 */ add.s  $f4, $f16, $f18
/* 1F84 */ lwc1   $f16, 0x13C($sp)
/* 1F88 */ lw     $at, GOT_ro($gp)
/* 1F8C */ ori    $t9, $zero, 0xFFFF
/* 1F90 */ swc1   $f4, 0x150($sp)
/* 1F94 */ lwc1   $f6, 0x10($v0)
/* 1F98 */ mfc1   $a3, $f20
/* 1F9C */ or     $a0, $s3, $zero
/* 1FA0 */ add.s  $f10, $f8, $f6
/* 1FA4 */ lwc1   $f6, %lo(ro_C)($at)
/* 1FA8 */ lw     $a1, 0x194($sp)
/* 1FAC */ addiu  $a2, $sp, 0x144
/* 1FB0 */ swc1   $f10, 0x154($sp)
/* 1FB4 */ lwc1   $f18, 0x14($v0)
/* 1FB8 */ add.s  $f4, $f16, $f18
/* 1FBC */ mtc1   $zero, $f16
/* 1FC0 */ swc1   $f4, 0x158($sp)
/* 1FC4 */ lw     $t6, 0x0($t5)
/* 1FC8 */ lwc1   $f8, 0x20($t6)
/* 1FCC */ sh     $zero, 0x148($sp)
/* 1FD0 */ mul.s  $f10, $f8, $f6
/* 1FD4 */ swc1   $f10, 0x14C($sp)
/* 1FD8 */ lh     $t8, 0x2($v0)
/* 1FDC */ sh     $t8, 0x146($sp)
/* 1FE0 */ lh     $t7, 0x0($v0)
/* 1FE4 */ sw     $zero, 0x14($sp)
/* 1FE8 */ swc1   $f16, 0x10($sp)
/* 1FEC */ subu   $t5, $t9, $t7
/* 1FF0 */ lw     $t9, GOT_camPushTransform($gp)
/* 1FF4 */ sh     $t5, 0x144($sp)
/* 1FF8 */ jalr   $t9
/* 1FFC */ nop
/* 2000 */ lw     $t6, 0x84($sp)
/* 2004 */ lw     $gp, 0x54($sp)
/* 2008 */ or     $a0, $s3, $zero
/* 200C */ lw     $v0, 0x0($t6)
/* 2010 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 2014 */ lbu    $a1, 0x25($v0)
/* 2018 */ lbu    $a2, 0x27($v0)
/* 201C */ lbu    $a3, 0x29($v0)
/* 2020 */ jalr   $t9
/* 2024 */ sw     $s0, 0x10($sp)
/* 2028 */ lw     $gp, 0x54($sp)
/* 202C */ addiu  $t8, $zero, 0xFF
/* 2030 */ sw     $t8, 0x10($sp)
/* 2034 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 2038 */ or     $a0, $s3, $zero
/* 203C */ addiu  $a1, $zero, 0xFF
/* 2040 */ addiu  $a2, $zero, 0xFF
/* 2044 */ jalr   $t9
/* 2048 */ addiu  $a3, $zero, 0xFF
/* 204C */ lw     $gp, 0x54($sp)
/* 2050 */ or     $a0, $s3, $zero
/* 2054 */ addiu  $a1, $zero, 0x400
/* 2058 */ lw     $t9, GOT_dlClearGeometryFlags($gp)
/* 205C */ jalr   $t9
/* 2060 */ nop
/* 2064 */ lw     $gp, 0x54($sp)
/* 2068 */ lw     $v0, 0x0($s3)
/* 206C */ lui    $t7, 0x20
/* 2070 */ ori    $t7, $t7, 0x5
/* 2074 */ lui    $t9, 0xD900
/* 2078 */ sw     $t9, 0x0($v0)
/* 207C */ sw     $t7, 0x4($v0)
/* 2080 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 2084 */ or     $a0, $s3, $zero
/* 2088 */ jalr   $t9
/* 208C */ nop
/* 2090 */ lw     $t5, 0x84($sp)
/* 2094 */ lui    $t9, 0xFC12
/* 2098 */ lw     $gp, 0x54($sp)
/* 209C */ lw     $t6, 0x0($t5)
/* 20A0 */ ori    $t9, $t9, 0x6803
/* 20A4 */ lw     $v1, 0xC($t6)
/* 20A8 */ sll    $t8, $v1, 14
/* 20AC */ bltzl  $t8, .L2114
/* 20B0 */ sll    $t8, $v1, 13
/* 20B4 */ lw     $v0, 0x0($s3)
/* 20B8 */ lui    $t7, 0xFF0F
/* 20BC */ ori    $t7, $t7, 0xFFFF
/* 20C0 */ sw     $t7, 0x4($v0)
/* 20C4 */ sw     $t9, 0x0($v0)
/* 20C8 */ lw     $t9, GOT_dlSetCombine($gp)
/* 20CC */ or     $a0, $s3, $zero
/* 20D0 */ jalr   $t9
/* 20D4 */ nop
/* 20D8 */ lw     $gp, 0x54($sp)
/* 20DC */ lw     $v0, 0x0($s3)
/* 20E0 */ lui    $t5, 0xEF18
/* 20E4 */ lui    $t6, 0x10
/* 20E8 */ ori    $t6, $t6, 0x4340
/* 20EC */ ori    $t5, $t5, 0x2C00
/* 20F0 */ sw     $t5, 0x0($v0)
/* 20F4 */ sw     $t6, 0x4($v0)
/* 20F8 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 20FC */ or     $a0, $s3, $zero
/* 2100 */ jalr   $t9
/* 2104 */ nop
/* 2108 */ b      .L21DC
/* 210C */ lw     $gp, 0x54($sp)
/* 2110 */ sll    $t8, $v1, 13
.L2114:
/* 2114 */ bgez   $t8, .L2180
/* 2118 */ lui    $t9, 0xFF0F
/* 211C */ lw     $v0, 0x0($s3)
/* 2120 */ lui    $t9, 0xFC12
/* 2124 */ lui    $t7, 0xFF0F
/* 2128 */ ori    $t7, $t7, 0xFFFF
/* 212C */ ori    $t9, $t9, 0x1803
/* 2130 */ sw     $t9, 0x0($v0)
/* 2134 */ sw     $t7, 0x4($v0)
/* 2138 */ lw     $t9, GOT_dlSetCombine($gp)
/* 213C */ or     $a0, $s3, $zero
/* 2140 */ jalr   $t9
/* 2144 */ nop
/* 2148 */ lw     $gp, 0x54($sp)
/* 214C */ lw     $v0, 0x0($s3)
/* 2150 */ lui    $t5, 0xEF18
/* 2154 */ lui    $t6, 0x10
/* 2158 */ ori    $t6, $t6, 0x4340
/* 215C */ ori    $t5, $t5, 0x2C00
/* 2160 */ sw     $t5, 0x0($v0)
/* 2164 */ sw     $t6, 0x4($v0)
/* 2168 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 216C */ or     $a0, $s3, $zero
/* 2170 */ jalr   $t9
/* 2174 */ nop
/* 2178 */ b      .L21DC
/* 217C */ lw     $gp, 0x54($sp)
.L2180:
/* 2180 */ lw     $v0, 0x0($s3)
/* 2184 */ lui    $t8, 0xFC12
/* 2188 */ ori    $t8, $t8, 0x1803
/* 218C */ ori    $t9, $t9, 0xFFFF
/* 2190 */ sw     $t9, 0x4($v0)
/* 2194 */ sw     $t8, 0x0($v0)
/* 2198 */ lw     $t9, GOT_dlSetCombine($gp)
/* 219C */ or     $a0, $s3, $zero
/* 21A0 */ jalr   $t9
/* 21A4 */ nop
/* 21A8 */ lw     $gp, 0x54($sp)
/* 21AC */ lw     $v0, 0x0($s3)
/* 21B0 */ lui    $t7, 0xEF18
/* 21B4 */ lui    $t5, 0x10
/* 21B8 */ ori    $t5, $t5, 0x4340
/* 21BC */ ori    $t7, $t7, 0x2C00
/* 21C0 */ sw     $t7, 0x0($v0)
/* 21C4 */ sw     $t5, 0x4($v0)
/* 21C8 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 21CC */ or     $a0, $s3, $zero
/* 21D0 */ jalr   $t9
/* 21D4 */ nop
/* 21D8 */ lw     $gp, 0x54($sp)
.L21DC:
/* 21DC */ lw     $t6, 0x178($sp)
/* 21E0 */ lw     $t5, 0x84($sp)
/* 21E4 */ lw     $v1, 0x0($t6)
/* 21E8 */ lw     $v0, 0x0($t5)
/* 21EC */ lbu    $t8, 0x1B($v1)
/* 21F0 */ lw     $t6, 0xC($v0)
/* 21F4 */ lbu    $a0, 0x0($v1)
/* 21F8 */ andi   $t9, $t8, 0xF0
/* 21FC */ sll    $t7, $t9, 4
/* 2200 */ andi   $t8, $t6, 0x2000
/* 2204 */ beqz   $t8, .L269C
/* 2208 */ or     $a0, $a0, $t7
/* 220C */ sw     $zero, 0x100($sp)
/* 2210 */ lbu    $t9, 0x34($v0)
/* 2214 */ addiu  $t7, $a0, -0x1
/* 2218 */ or     $s4, $zero, $zero
/* 221C */ blez   $t9, .L2744
/* 2220 */ andi   $t5, $t7, 0xFFF
/* 2224 */ sw     $t5, 0x7C($sp)
/* 2228 */ lw     $v1, 0xC($v0)
.L222C:
/* 222C */ sll    $a3, $s4, 6
/* 2230 */ subu   $a3, $a3, $s4
/* 2234 */ andi   $t6, $v1, 0x8000
/* 2238 */ beqz   $t6, .L2380
/* 223C */ or     $s0, $zero, $zero
/* 2240 */ lw     $v0, 0x0($s3)
/* 2244 */ lui    $at, 0xFD88
/* 2248 */ sll    $v1, $s5, 6
/* 224C */ addiu  $t8, $v0, 0x8
/* 2250 */ sw     $t8, 0x0($s3)
/* 2254 */ lw     $t9, 0x7C($sp)
/* 2258 */ subu   $t3, $v1, $v1
/* 225C */ addiu  $t3, $t3, 0x47
/* 2260 */ or     $t7, $t9, $at
/* 2264 */ sw     $t7, 0x0($v0)
/* 2268 */ lw     $t5, 0x178($sp)
/* 226C */ sra    $t7, $t3, 3
/* 2270 */ lui    $at, 0xF588
/* 2274 */ lw     $t6, 0x0($t5)
/* 2278 */ andi   $t5, $t7, 0x1FF
/* 227C */ sll    $t0, $a3, 2
/* 2280 */ addiu  $t8, $t6, 0x20
/* 2284 */ sw     $t8, 0x4($v0)
/* 2288 */ lw     $v0, 0x0($s3)
/* 228C */ sll    $t6, $t5, 9
/* 2290 */ or     $t3, $t6, $at
/* 2294 */ addiu  $t9, $v0, 0x8
/* 2298 */ sw     $t9, 0x0($s3)
/* 229C */ lui    $t9, 0x708
/* 22A0 */ ori    $t9, $t9, 0x200
/* 22A4 */ sw     $t9, 0x4($v0)
/* 22A8 */ sw     $t3, 0x0($v0)
/* 22AC */ lw     $v0, 0x0($s3)
/* 22B0 */ lui    $t5, 0xE600
/* 22B4 */ andi   $t6, $t0, 0xFFF
/* 22B8 */ addiu  $t7, $v0, 0x8
/* 22BC */ sw     $t7, 0x0($s3)
/* 22C0 */ sw     $zero, 0x4($v0)
/* 22C4 */ sw     $t5, 0x0($v0)
/* 22C8 */ lw     $v0, 0x0($s3)
/* 22CC */ addiu  $t2, $a3, 0x3F
/* 22D0 */ sll    $a0, $v1, 2
/* 22D4 */ andi   $t5, $a0, 0xFFF
/* 22D8 */ sll    $t8, $t2, 2
/* 22DC */ addiu  $t1, $v1, 0x3F
/* 22E0 */ addiu  $t7, $v0, 0x8
/* 22E4 */ sw     $t7, 0x0($s3)
/* 22E8 */ sll    $a1, $t1, 2
/* 22EC */ andi   $t2, $t8, 0xFFF
/* 22F0 */ sll    $a0, $t5, 12
/* 22F4 */ lui    $at, 0xF400
/* 22F8 */ or     $t8, $a0, $at
/* 22FC */ andi   $t7, $a1, 0xFFF
/* 2300 */ or     $t0, $t6, $zero
/* 2304 */ sll    $a1, $t7, 12
/* 2308 */ lui    $at, 0x700
/* 230C */ or     $t6, $a1, $at
/* 2310 */ or     $t9, $t8, $t0
/* 2314 */ or     $t8, $t6, $t2
/* 2318 */ sw     $t8, 0x4($v0)
/* 231C */ sw     $t9, 0x0($v0)
/* 2320 */ lw     $v0, 0x0($s3)
/* 2324 */ lui    $t7, 0xE700
/* 2328 */ lui    $at, 0xF200
/* 232C */ addiu  $t9, $v0, 0x8
/* 2330 */ sw     $t9, 0x0($s3)
/* 2334 */ sw     $zero, 0x4($v0)
/* 2338 */ sw     $t7, 0x0($v0)
/* 233C */ lw     $v0, 0x0($s3)
/* 2340 */ lui    $t6, 0x8
/* 2344 */ ori    $t6, $t6, 0x200
/* 2348 */ addiu  $t5, $v0, 0x8
/* 234C */ sw     $t5, 0x0($s3)
/* 2350 */ sw     $t6, 0x4($v0)
/* 2354 */ sw     $t3, 0x0($v0)
/* 2358 */ lw     $v0, 0x0($s3)
/* 235C */ or     $t9, $a0, $at
/* 2360 */ or     $t7, $t9, $t0
/* 2364 */ addiu  $t8, $v0, 0x8
/* 2368 */ sw     $t8, 0x0($s3)
/* 236C */ or     $t5, $a1, $t2
/* 2370 */ sw     $t5, 0x4($v0)
/* 2374 */ sw     $t7, 0x0($v0)
/* 2378 */ b      .L2610
/* 237C */ nop
.L2380:
/* 2380 */ sll    $t6, $v1, 13
/* 2384 */ bgez   $t6, .L24D4
/* 2388 */ sll    $a2, $s5, 5
/* 238C */ lw     $v0, 0x0($s3)
/* 2390 */ lui    $at, 0xFD68
/* 2394 */ sll    $v1, $s5, 6
/* 2398 */ addiu  $t8, $v0, 0x8
/* 239C */ sw     $t8, 0x0($s3)
/* 23A0 */ lw     $t9, 0x7C($sp)
/* 23A4 */ subu   $t3, $v1, $v1
/* 23A8 */ addiu  $t3, $t3, 0x47
/* 23AC */ or     $t7, $t9, $at
/* 23B0 */ sw     $t7, 0x0($v0)
/* 23B4 */ lw     $t5, 0x178($sp)
/* 23B8 */ sra    $t7, $t3, 3
/* 23BC */ lui    $at, 0xF568
/* 23C0 */ lw     $t6, 0x0($t5)
/* 23C4 */ andi   $t5, $t7, 0x1FF
/* 23C8 */ sll    $a3, $s4, 6
/* 23CC */ addiu  $t8, $t6, 0x20
/* 23D0 */ sw     $t8, 0x4($v0)
/* 23D4 */ lw     $v0, 0x0($s3)
/* 23D8 */ sll    $t6, $t5, 9
/* 23DC */ or     $t3, $t6, $at
/* 23E0 */ addiu  $t9, $v0, 0x8
/* 23E4 */ sw     $t9, 0x0($s3)
/* 23E8 */ lui    $t9, 0x708
/* 23EC */ ori    $t9, $t9, 0x200
/* 23F0 */ sw     $t9, 0x4($v0)
/* 23F4 */ sw     $t3, 0x0($v0)
/* 23F8 */ lw     $v0, 0x0($s3)
/* 23FC */ lui    $t5, 0xE600
/* 2400 */ subu   $a3, $a3, $s4
/* 2404 */ addiu  $t7, $v0, 0x8
/* 2408 */ sw     $t7, 0x0($s3)
/* 240C */ sw     $zero, 0x4($v0)
/* 2410 */ sw     $t5, 0x0($v0)
/* 2414 */ lw     $v0, 0x0($s3)
/* 2418 */ addiu  $t2, $a3, 0x3F
/* 241C */ sll    $a0, $v1, 2
/* 2420 */ andi   $t5, $a0, 0xFFF
/* 2424 */ sll    $t8, $t2, 2
/* 2428 */ sll    $t0, $a3, 2
/* 242C */ addiu  $t1, $v1, 0x3F
/* 2430 */ addiu  $t7, $v0, 0x8
/* 2434 */ sw     $t7, 0x0($s3)
/* 2438 */ sll    $a1, $t1, 2
/* 243C */ andi   $t6, $t0, 0xFFF
/* 2440 */ andi   $t2, $t8, 0xFFF
/* 2444 */ sll    $a0, $t5, 12
/* 2448 */ lui    $at, 0xF400
/* 244C */ or     $t8, $a0, $at
/* 2450 */ or     $t0, $t6, $zero
/* 2454 */ andi   $t7, $a1, 0xFFF
/* 2458 */ sll    $a1, $t7, 12
/* 245C */ lui    $at, 0x700
/* 2460 */ or     $t6, $a1, $at
/* 2464 */ or     $t9, $t8, $t0
/* 2468 */ or     $t8, $t6, $t2
/* 246C */ sw     $t8, 0x4($v0)
/* 2470 */ sw     $t9, 0x0($v0)
/* 2474 */ lw     $v0, 0x0($s3)
/* 2478 */ lui    $t7, 0xE700
/* 247C */ lui    $at, 0xF200
/* 2480 */ addiu  $t9, $v0, 0x8
/* 2484 */ sw     $t9, 0x0($s3)
/* 2488 */ sw     $zero, 0x4($v0)
/* 248C */ sw     $t7, 0x0($v0)
/* 2490 */ lw     $v0, 0x0($s3)
/* 2494 */ lui    $t6, 0x8
/* 2498 */ ori    $t6, $t6, 0x200
/* 249C */ addiu  $t5, $v0, 0x8
/* 24A0 */ sw     $t5, 0x0($s3)
/* 24A4 */ sw     $t6, 0x4($v0)
/* 24A8 */ sw     $t3, 0x0($v0)
/* 24AC */ lw     $v0, 0x0($s3)
/* 24B0 */ or     $t9, $a0, $at
/* 24B4 */ or     $t7, $t9, $t0
/* 24B8 */ addiu  $t8, $v0, 0x8
/* 24BC */ sw     $t8, 0x0($s3)
/* 24C0 */ or     $t5, $a1, $t2
/* 24C4 */ sw     $t5, 0x4($v0)
/* 24C8 */ sw     $t7, 0x0($v0)
/* 24CC */ b      .L2610
/* 24D0 */ nop
.L24D4:
/* 24D4 */ lw     $v0, 0x0($s3)
/* 24D8 */ lui    $at, 0xFD18
/* 24DC */ subu   $t0, $a2, $a2
/* 24E0 */ addiu  $t6, $v0, 0x8
/* 24E4 */ sw     $t6, 0x0($s3)
/* 24E8 */ lw     $t8, 0x7C($sp)
/* 24EC */ sll    $a3, $s4, 5
/* 24F0 */ sll    $t2, $a3, 2
/* 24F4 */ or     $t9, $t8, $at
/* 24F8 */ sw     $t9, 0x0($v0)
/* 24FC */ lw     $t7, 0x178($sp)
/* 2500 */ sll    $t9, $t0, 1
/* 2504 */ addiu  $t0, $t9, 0x47
/* 2508 */ lw     $t5, 0x0($t7)
/* 250C */ sra    $t7, $t0, 3
/* 2510 */ lui    $at, 0xF518
/* 2514 */ addiu  $t6, $t5, 0x20
/* 2518 */ sw     $t6, 0x4($v0)
/* 251C */ lw     $v0, 0x0($s3)
/* 2520 */ andi   $t5, $t7, 0x1FF
/* 2524 */ sll    $t6, $t5, 9
/* 2528 */ addiu  $t8, $v0, 0x8
/* 252C */ sw     $t8, 0x0($s3)
/* 2530 */ lui    $t9, 0x708
/* 2534 */ ori    $t9, $t9, 0x200
/* 2538 */ or     $t0, $t6, $at
/* 253C */ sw     $t0, 0x0($v0)
/* 2540 */ sw     $t9, 0x4($v0)
/* 2544 */ lw     $v0, 0x0($s3)
/* 2548 */ lui    $t5, 0xE600
/* 254C */ andi   $t6, $t2, 0xFFF
/* 2550 */ addiu  $t7, $v0, 0x8
/* 2554 */ sw     $t7, 0x0($s3)
/* 2558 */ sw     $zero, 0x4($v0)
/* 255C */ sw     $t5, 0x0($v0)
/* 2560 */ lw     $v0, 0x0($s3)
/* 2564 */ addiu  $t3, $a3, 0x1F
/* 2568 */ sll    $a1, $a2, 2
/* 256C */ andi   $t5, $a1, 0xFFF
/* 2570 */ sll    $t8, $t3, 2
/* 2574 */ addiu  $t4, $a2, 0x1F
/* 2578 */ addiu  $t7, $v0, 0x8
/* 257C */ sw     $t7, 0x0($s3)
/* 2580 */ sll    $a3, $t4, 2
/* 2584 */ andi   $t3, $t8, 0xFFF
/* 2588 */ sll    $a1, $t5, 12
/* 258C */ lui    $at, 0xF400
/* 2590 */ or     $t8, $a1, $at
/* 2594 */ andi   $t7, $a3, 0xFFF
/* 2598 */ or     $t2, $t6, $zero
/* 259C */ sll    $a3, $t7, 12
/* 25A0 */ lui    $at, 0x700
/* 25A4 */ or     $t6, $a3, $at
/* 25A8 */ or     $t9, $t8, $t2
/* 25AC */ or     $t8, $t6, $t3
/* 25B0 */ sw     $t8, 0x4($v0)
/* 25B4 */ sw     $t9, 0x0($v0)
/* 25B8 */ lw     $v0, 0x0($s3)
/* 25BC */ lui    $t7, 0xE700
/* 25C0 */ lui    $at, 0xF200
/* 25C4 */ addiu  $t9, $v0, 0x8
/* 25C8 */ sw     $t9, 0x0($s3)
/* 25CC */ sw     $zero, 0x4($v0)
/* 25D0 */ sw     $t7, 0x0($v0)
/* 25D4 */ lw     $v0, 0x0($s3)
/* 25D8 */ lui    $t6, 0x8
/* 25DC */ ori    $t6, $t6, 0x200
/* 25E0 */ addiu  $t5, $v0, 0x8
/* 25E4 */ sw     $t5, 0x0($s3)
/* 25E8 */ sw     $t6, 0x4($v0)
/* 25EC */ sw     $t0, 0x0($v0)
/* 25F0 */ lw     $v0, 0x0($s3)
/* 25F4 */ or     $t9, $a1, $at
/* 25F8 */ or     $t7, $t9, $t2
/* 25FC */ addiu  $t8, $v0, 0x8
/* 2600 */ sw     $t8, 0x0($s3)
/* 2604 */ or     $t5, $a3, $t3
/* 2608 */ sw     $t5, 0x4($v0)
/* 260C */ sw     $t7, 0x0($v0)
.L2610:
/* 2610 */ lw     $v0, 0x0($s3)
/* 2614 */ addu   $t8, $s1, $s7
/* 2618 */ addiu  $t6, $v0, 0x8
/* 261C */ sw     $t6, 0x0($s3)
/* 2620 */ sw     $t8, 0x4($v0)
/* 2624 */ sw     $s6, 0x0($v0)
/* 2628 */ lw     $t9, GOT_dlTriangles($gp)
/* 262C */ or     $a0, $s3, $zero
/* 2630 */ or     $a1, $s2, $zero
/* 2634 */ jalr   $t9
/* 2638 */ addiu  $a2, $zero, 0x10
/* 263C */ addiu  $s0, $s0, 0x1
/* 2640 */ lw     $gp, 0x54($sp)
/* 2644 */ addiu  $s1, $s1, 0x90
/* 2648 */ bne    $s0, $fp, .L2610
/* 264C */ addiu  $s2, $s2, 0x100
/* 2650 */ lw     $t9, 0x84($sp)
/* 2654 */ lw     $v1, 0x100($sp)
/* 2658 */ addiu  $s1, $s1, 0x50
/* 265C */ lw     $v0, 0x0($t9)
/* 2660 */ addiu  $v1, $v1, 0x1
/* 2664 */ sw     $v1, 0x100($sp)
/* 2668 */ lbu    $t7, 0x36($v0)
/* 266C */ slt    $at, $v1, $t7
/* 2670 */ bnel   $at, $zero, .L2684
/* 2674 */ lbu    $t5, 0x34($v0)
/* 2678 */ sw     $zero, 0x100($sp)
/* 267C */ addiu  $s4, $s4, 0x1
/* 2680 */ lbu    $t5, 0x34($v0)
.L2684:
/* 2684 */ addiu  $s5, $s5, 0x1
/* 2688 */ slt    $at, $s5, $t5
/* 268C */ bnel   $at, $zero, .L222C
/* 2690 */ lw     $v1, 0xC($v0)
/* 2694 */ b      .L2748
/* 2698 */ lbu    $t7, 0x35($v0)
.L269C:
/* 269C */ lbu    $t6, 0x34($v0)
/* 26A0 */ blezl  $t6, .L2748
/* 26A4 */ lbu    $t7, 0x35($v0)
/* 26A8 */ lw     $t8, 0x178($sp)
.L26AC:
/* 26AC */ lw     $t9, GOT_texSetup($gp)
/* 26B0 */ or     $a0, $s3, $zero
/* 26B4 */ lw     $a1, 0x0($t8)
/* 26B8 */ sw     $zero, 0x18($sp)
/* 26BC */ sw     $zero, 0x14($sp)
/* 26C0 */ sw     $zero, 0x10($sp)
/* 26C4 */ or     $a2, $zero, $zero
/* 26C8 */ jalr   $t9
/* 26CC */ or     $a3, $zero, $zero
/* 26D0 */ lw     $t9, 0x178($sp)
/* 26D4 */ lw     $gp, 0x54($sp)
/* 26D8 */ or     $s0, $zero, $zero
/* 26DC */ addiu  $t7, $t9, 0xC
/* 26E0 */ sw     $t7, 0x178($sp)
.L26E4:
/* 26E4 */ lw     $v0, 0x0($s3)
/* 26E8 */ addu   $t6, $s1, $s7
/* 26EC */ addiu  $t5, $v0, 0x8
/* 26F0 */ sw     $t5, 0x0($s3)
/* 26F4 */ sw     $t6, 0x4($v0)
/* 26F8 */ sw     $s6, 0x0($v0)
/* 26FC */ lw     $t9, GOT_dlTriangles($gp)
/* 2700 */ or     $a0, $s3, $zero
/* 2704 */ or     $a1, $s2, $zero
/* 2708 */ jalr   $t9
/* 270C */ addiu  $a2, $zero, 0x10
/* 2710 */ addiu  $s0, $s0, 0x1
/* 2714 */ lw     $gp, 0x54($sp)
/* 2718 */ addiu  $s1, $s1, 0x90
/* 271C */ bne    $s0, $fp, .L26E4
/* 2720 */ addiu  $s2, $s2, 0x100
/* 2724 */ lw     $t8, 0x84($sp)
/* 2728 */ addiu  $s5, $s5, 0x1
/* 272C */ addiu  $s1, $s1, 0x50
/* 2730 */ lw     $v0, 0x0($t8)
/* 2734 */ lbu    $t9, 0x34($v0)
/* 2738 */ slt    $at, $s5, $t9
/* 273C */ bnel   $at, $zero, .L26AC
/* 2740 */ lw     $t8, 0x178($sp)
.L2744:
/* 2744 */ lbu    $t7, 0x35($v0)
.L2748:
/* 2748 */ lui    $at, 0x4220
/* 274C */ addiu  $t5, $zero, 0x1
/* 2750 */ subu   $t6, $t5, $t7
/* 2754 */ mtc1   $at, $f12
/* 2758 */ sb     $t6, 0x35($v0)
.L275C:
/* 275C */ lw     $t8, GOT_bss($gp)
/* 2760 */ lw     $v0, 0x84($sp)
/* 2764 */ addiu  $t8, $t8, %lo(bss_28)
/* 2768 */ addiu  $v0, $v0, 0x4
/* 276C */ bne    $v0, $t8, .L1A64
/* 2770 */ sw     $v0, 0x84($sp)
/* 2774 */ lw     $v0, 0x130($sp)
/* 2778 */ lwc1   $f18, 0x128($sp)
/* 277C */ or     $a0, $zero, $zero
/* 2780 */ swc1   $f18, 0xC($v0)
/* 2784 */ lwc1   $f4, 0x124($sp)
/* 2788 */ swc1   $f4, 0x10($v0)
/* 278C */ lwc1   $f8, 0x120($sp)
/* 2790 */ swc1   $f8, 0x14($v0)
/* 2794 */ lw     $t9, 0x11C($sp)
/* 2798 */ sh     $t9, 0x2($v0)
/* 279C */ lw     $t5, 0x118($sp)
/* 27A0 */ sh     $t5, 0x0($v0)
/* 27A4 */ lw     $t7, 0x114($sp)
/* 27A8 */ sh     $t7, 0x4($v0)
/* 27AC */ lw     $t9, GOT_camSetActive($gp)
/* 27B0 */ jalr   $t9
/* 27B4 */ nop
/* 27B8 */ lw     $gp, 0x54($sp)
/* 27BC */ lwc1   $f12, 0x110($sp)
/* 27C0 */ lw     $t9, GOT_camSetFov($gp)
/* 27C4 */ jalr   $t9
/* 27C8 */ nop
/* 27CC */ lw     $gp, 0x54($sp)
/* 27D0 */ lw     $t9, GOT_camSetAspect($gp)
/* 27D4 */ lw     $at, GOT_D_800BCE30($gp)
/* 27D8 */ jalr   $t9
/* 27DC */ lwc1   $f12, 0x0($at)
/* 27E0 */ lw     $gp, 0x54($sp)
/* 27E4 */ or     $a0, $s3, $zero
/* 27E8 */ lw     $a1, 0x194($sp)
/* 27EC */ lw     $t9, GOT_camApply($gp)
/* 27F0 */ jalr   $t9
/* 27F4 */ nop
/* 27F8 */ lw     $gp, 0x54($sp)
/* 27FC */ addiu  $v0, $zero, 0x1
.L2800:
/* 2800 */ lw     $ra, 0x5C($sp)
/* 2804 */ ldc1   $f20, 0x20($sp)
/* 2808 */ ldc1   $f22, 0x28($sp)
/* 280C */ lw     $s0, 0x34($sp)
/* 2810 */ lw     $s1, 0x38($sp)
/* 2814 */ lw     $s2, 0x3C($sp)
/* 2818 */ lw     $s3, 0x40($sp)
/* 281C */ lw     $s4, 0x44($sp)
/* 2820 */ lw     $s5, 0x48($sp)
/* 2824 */ lw     $s6, 0x4C($sp)
/* 2828 */ lw     $s7, 0x50($sp)
/* 282C */ lw     $fp, 0x58($sp)
/* 2830 */ jr     $ra
/* 2834 */ addiu  $sp, $sp, 0x190
/* 2838 */ nop
/* 283C */ nop

dll_rodata
ro_0:
    .word 0xC3208000  # -160.5f
ro_4:
    .word 0x43208000  # 160.5f
ro_8:
    .word 0x3E6E978D  # 0.233f
ro_C:
    .word 0x3C23D70A  # 0.01f

dll_data
data_0:
    .word 0x003F003F
    .word 0x002F003F
    .word 0x001F003F
    .word 0x000F003F
    .word 0x0000003F
    .word 0x00370037
    .word 0x00270037
    .word 0x00170037
    .word 0x00070037
    .word 0x003F002F
    .word 0x002F002F
    .word 0x001F002F
    .word 0x000F002F
    .word 0x0000002F
    .word 0x00370027
    .word 0x00270027
    .word 0x00170027
    .word 0x00070027
    .word 0x003F001F
    .word 0x002F001F
    .word 0x001F001F
    .word 0x000F001F
    .word 0x0000001F
    .word 0x00370017
    .word 0x00270017
    .word 0x00170017
    .word 0x00070017
    .word 0x003F000F
    .word 0x002F000F
    .word 0x001F000F
    .word 0x000F000F
    .word 0x0000000F
    .word 0x00370007
    .word 0x00270007
    .word 0x00170007
    .word 0x00070007
    .word 0x003F0000
    .word 0x002F0000
    .word 0x001F0000
    .word 0x000F0000
    .word 0x00000000
data_A4:
    .word 0x001F0000
    .word 0x00170000
    .word 0x000F0000
    .word 0x00070000
    .word 0x00000000
    .word 0x001B0003
    .word 0x00130003
    .word 0x000B0003
    .word 0x00030003
    .word 0x001F0007
    .word 0x00170007
    .word 0x000F0007
    .word 0x00070007
    .word 0x00000007
    .word 0x001B000B
    .word 0x0013000B
    .word 0x000B000B
    .word 0x0003000B
    .word 0x001F000F
    .word 0x0017000F
    .word 0x000F000F
    .word 0x0007000F
    .word 0x0000000F
    .word 0x001B0013
    .word 0x00130013
    .word 0x000B0013
    .word 0x00030013
    .word 0x001F0017
    .word 0x00170017
    .word 0x000F0017
    .word 0x00070017
    .word 0x00000017
    .word 0x001B001B
    .word 0x0013001B
    .word 0x000B001B
    .word 0x0003001B
    .word 0x001F001F
    .word 0x0017001F
    .word 0x000F001F
    .word 0x0007001F
    .word 0x0000001F
data_148:
    .word 0x003F0000
    .word 0x002F0000
    .word 0x001F0000
    .word 0x000F0000
    .word 0x00000000
    .word 0x00370007
    .word 0x00270007
    .word 0x00170007
    .word 0x00070007
    .word 0x003F000F
    .word 0x002F000F
    .word 0x001F000F
    .word 0x000F000F
    .word 0x0000000F
    .word 0x00370017
    .word 0x00270017
    .word 0x00170017
    .word 0x00070017
    .word 0x003F001F
    .word 0x002F001F
    .word 0x001F001F
    .word 0x000F001F
    .word 0x0000001F
    .word 0x00370027
    .word 0x00270027
    .word 0x00170027
    .word 0x00070027
    .word 0x003F002F
    .word 0x002F002F
    .word 0x001F002F
    .word 0x000F002F
    .word 0x0000002F
    .word 0x00370037
    .word 0x00270037
    .word 0x00170037
    .word 0x00070037
    .word 0x003F003F
    .word 0x002F003F
    .word 0x001F003F
    .word 0x000F003F
    .word 0x0000003F
data_1EC:
    .word 0x00000001
    .word 0x00000002
    .word 0x00000006
    .word 0x00000002
    .word 0x00000003
    .word 0x00000007
    .word 0x00000003
    .word 0x00000004
    .word 0x00000008
    .word 0x00000004
    .word 0x00000005
    .word 0x00000009
    .word 0x00000001
    .word 0x00000006
    .word 0x0000000A
    .word 0x00000002
    .word 0x0000000B
    .word 0x00000006
    .word 0x00000002
    .word 0x00000007
    .word 0x0000000B
    .word 0x00000003
    .word 0x0000000C
    .word 0x00000007
    .word 0x00000003
    .word 0x00000008
    .word 0x0000000C
    .word 0x00000004
    .word 0x0000000D
    .word 0x00000008
    .word 0x00000004
    .word 0x00000009
    .word 0x0000000D
    .word 0x00000005
    .word 0x0000000E
    .word 0x00000009
    .word 0x00000006
    .word 0x0000000B
    .word 0x0000000A
    .word 0x00000007
    .word 0x0000000C
    .word 0x0000000B
    .word 0x00000008
    .word 0x0000000D
    .word 0x0000000C
    .word 0x00000009
    .word 0x0000000E
    .word 0x0000000D
data_2AC:
    .word 0x00000000
data_2B0:
    .word 0x00000000
data_2B4:
    .word 0x00000000
    .word 0xC2300000  # -44f
    .word 0x42C80000  # 100f
data_2C0:
    .word 0x00000000  # 0f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x20
bss_28: .space 0x8
