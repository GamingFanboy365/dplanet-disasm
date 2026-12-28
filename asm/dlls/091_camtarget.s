# DLL 91 (id 0x5B): camtarget (camera mode: keeps player and target in view until Z)
# text 0xF10, rodata 0x40, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camtarget_ctor
dll_dtor   camtarget_dtor
dll_export camTargetStart  # 0
dll_export camTargetUpdate  # 1
dll_export camTargetEnd  # 2
dll_export camTargetEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import sqrtf, 0x14
got_import joyGetPressed, 0x18
got_import joyGetButtons, 0x1C
got_import joyGetReleased, 0x20
got_import D_8008C950, 0x24
got_import gDLL_baddiecontrol, 0x28
got_import arctan2f, 0x2C
got_import D_8008C958, 0x30
got_import sinCosF_A, 0x34
got_import sinCosF_B, 0x38
got_import mmFree, 0x3C
got_import gDLL_camcontrol, 0x40
got_import geomBoxOfSpheres, 0x44
got_import hitTrackCollect, 0x48
got_import hitTrackMoveSpheres, 0x4C
dll_gp_relocs
    .word camTargetStart
    .word camTargetUpdate
    .word camTargetEnd
    .word camTargetRelease
    .word camTargetCollide
    .word camTargetGetOffset
dll_data_relocs
dll_got_end

dll_text

glabel camtarget_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camtarget_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Takes the target and measures the distance.
# export 0
glabel camTargetStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x28($sp)
/* 0034 */ sw     $a1, 0x2C($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, 0x30($sp)
/* 0040 */ lw     $t8, 0x28($sp)
/* 0044 */ addiu  $a0, $zero, 0x1C
/* 0048 */ lw     $t7, 0x0($t6)
/* 004C */ lw     $a3, 0xA0($t8)
/* 0050 */ addiu  $a1, $zero, 0xF
/* 0054 */ sw     $t7, 0x10C($t8)
/* 0058 */ lw     $t9, GOT_mmAlloc($gp)
/* 005C */ or     $a2, $zero, $zero
/* 0060 */ sw     $a3, 0x20($sp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ mtc1   $zero, $f0
/* 0074 */ lw     $a3, 0x20($sp)
/* 0078 */ lw     $a0, GOT_bss($gp)
/* 007C */ lui    $at, 0x3F80
/* 0080 */ mtc1   $at, $f4
/* 0084 */ addiu  $a0, $a0, %lo(bss_0)
/* 0088 */ sw     $v0, 0x0($a0)
/* 008C */ swc1   $f0, 0x4($v0)
/* 0090 */ lw     $t0, 0x0($a0)
/* 0094 */ addiu  $v1, $zero, 0x1
/* 0098 */ addiu  $at, $zero, 0x1
/* 009C */ swc1   $f4, 0x8($t0)
/* 00A0 */ lw     $t1, 0x0($a0)
/* 00A4 */ or     $t9, $v0, $zero
/* 00A8 */ sb     $zero, 0x12($t1)
/* 00AC */ lw     $t2, 0x0($a0)
/* 00B0 */ sb     $zero, 0x11($t2)
/* 00B4 */ lw     $t3, 0x0($a0)
/* 00B8 */ sb     $v1, 0x13($t3)
/* 00BC */ lw     $t4, 0x0($a0)
/* 00C0 */ sb     $v1, 0x14($t4)
/* 00C4 */ lw     $t5, 0x0($a0)
/* 00C8 */ swc1   $f0, 0x18($t5)
/* 00CC */ lh     $t6, 0x44($a3)
/* 00D0 */ lw     $t8, 0x28($sp)
/* 00D4 */ beql   $t6, $at, .LEC
/* 00D8 */ lw     $v0, 0x10C($t8)
/* 00DC */ lw     $t7, 0x0($a0)
/* 00E0 */ b      .L1A8
/* 00E4 */ sb     $v1, 0x12($t7)
/* 00E8 */ lw     $v0, 0x10C($t8)
.LEC:
/* 00EC */ bnel   $v0, $zero, .L104
/* 00F0 */ lw     $a1, 0x74($v0)
/* 00F4 */ lw     $t9, 0x0($a0)
/* 00F8 */ b      .L1A8
/* 00FC */ sb     $v1, 0x12($t9)
/* 0100 */ lw     $a1, 0x74($v0)
.L104:
/* 0104 */ bnel   $a1, $zero, .L12C
/* 0108 */ lbu    $t0, 0xD4($v0)
/* 010C */ lwc1   $f6, 0xC($a3)
/* 0110 */ lwc1   $f8, 0x18($v0)
/* 0114 */ lwc1   $f10, 0x14($a3)
/* 0118 */ lwc1   $f16, 0x20($v0)
/* 011C */ sub.s  $f0, $f6, $f8
/* 0120 */ b      .L154
/* 0124 */ sub.s  $f2, $f10, $f16
/* 0128 */ lbu    $t0, 0xD4($v0)
.L12C:
/* 012C */ lwc1   $f4, 0x18($a3)
/* 0130 */ lwc1   $f8, 0x20($a3)
/* 0134 */ sll    $t1, $t0, 2
/* 0138 */ subu   $t1, $t1, $t0
/* 013C */ sll    $t1, $t1, 3
/* 0140 */ addu   $v1, $a1, $t1
/* 0144 */ lwc1   $f18, 0xC($v1)
/* 0148 */ lwc1   $f6, 0x14($v1)
/* 014C */ sub.s  $f0, $f18, $f4
/* 0150 */ sub.s  $f2, $f6, $f8
.L154:
/* 0154 */ lh     $t2, 0x44($v0)
/* 0158 */ addiu  $at, $zero, 0x78
/* 015C */ beql   $t2, $at, .L194
/* 0160 */ lui    $at, 0x4348
/* 0164 */ mul.s  $f10, $f0, $f0
/* 0168 */ lw     $t9, GOT_sqrtf($gp)
/* 016C */ mul.s  $f16, $f2, $f2
/* 0170 */ jalr   $t9
/* 0174 */ add.s  $f12, $f10, $f16
/* 0178 */ lw     $gp, 0x18($sp)
/* 017C */ lw     $a0, GOT_bss($gp)
/* 0180 */ addiu  $a0, $a0, %lo(bss_0)
/* 0184 */ lw     $t3, 0x0($a0)
/* 0188 */ b      .L1A0
/* 018C */ swc1   $f0, 0x0($t3)
/* 0190 */ lui    $at, 0x4348
.L194:
/* 0194 */ mtc1   $at, $f18
/* 0198 */ lw     $t4, 0x0($a0)
/* 019C */ swc1   $f18, 0x0($t4)
.L1A0:
/* 01A0 */ lw     $t5, 0x0($a0)
/* 01A4 */ sb     $zero, 0x10($t5)
.L1A8:
/* 01A8 */ lw     $ra, 0x1C($sp)
/* 01AC */ addiu  $sp, $sp, 0x28
/* 01B0 */ jr     $ra
/* 01B4 */ nop

# Per frame: keeps player and target in view; the Z button ends it.
# export 1
glabel camTargetUpdate
/* 01B8 */ lui    $gp, 0x0
/* 01BC */ ori    $gp, $gp, 0x0
/* 01C0 */ nop
/* 01C4 */ addiu  $sp, $sp, -0x98
/* 01C8 */ sw     $s0, 0x1C($sp)
/* 01CC */ or     $s0, $a0, $zero
/* 01D0 */ sw     $ra, 0x24($sp)
/* 01D4 */ sw     $gp, 0x20($sp)
/* 01D8 */ lw     $t6, GOT_bss($gp)
/* 01DC */ lw     $t6, %lo(bss_0)($t6)
/* 01E0 */ lbu    $t7, 0x12($t6)
/* 01E4 */ beql   $t7, $zero, .L20C
/* 01E8 */ lw     $t8, 0xA0($s0)
/* 01EC */ lw     $t9, GOT_text($gp)
/* 01F0 */ or     $a0, $s0, $zero
/* 01F4 */ addiu  $t9, $t9, %lo(camTargetRelease)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ b      .LB50
/* 0204 */ lw     $gp, 0x20($sp)
/* 0208 */ lw     $t8, 0xA0($s0)
.L20C:
/* 020C */ addiu  $at, $zero, 0x1
/* 0210 */ sw     $t8, 0x3C($sp)
/* 0214 */ lh     $t0, 0x44($t8)
/* 0218 */ or     $t9, $t8, $zero
/* 021C */ bnel   $t0, $at, .L264
/* 0220 */ lw     $a1, 0x10C($s0)
/* 0224 */ lw     $t1, 0x68($t8)
/* 0228 */ or     $a0, $t8, $zero
/* 022C */ lw     $t2, 0x0($t1)
/* 0230 */ lw     $t9, 0xF4($t2)
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ bnez   $v0, .L260
/* 0240 */ lw     $gp, 0x20($sp)
/* 0244 */ lw     $t9, GOT_text($gp)
/* 0248 */ or     $a0, $s0, $zero
/* 024C */ addiu  $t9, $t9, %lo(camTargetRelease)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ b      .LB50
/* 025C */ lw     $gp, 0x20($sp)
.L260:
/* 0260 */ lw     $a1, 0x10C($s0)
.L264:
/* 0264 */ beqz   $a1, .L28C
/* 0268 */ nop
/* 026C */ lhu    $t3, 0xB0($a1)
/* 0270 */ andi   $t4, $t3, 0x40
/* 0274 */ bnez   $t4, .L28C
/* 0278 */ nop
/* 027C */ lbu    $t5, 0xAF($a1)
/* 0280 */ andi   $t6, $t5, 0x28
/* 0284 */ beql   $t6, $zero, .L2AC
/* 0288 */ lw     $a2, 0x74($a1)
.L28C:
/* 028C */ lw     $t9, GOT_text($gp)
/* 0290 */ or     $a0, $s0, $zero
/* 0294 */ addiu  $t9, $t9, %lo(camTargetRelease)
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ b      .LB50
/* 02A4 */ lw     $gp, 0x20($sp)
/* 02A8 */ lw     $a2, 0x74($a1)
.L2AC:
/* 02AC */ beql   $a2, $zero, .LB54
/* 02B0 */ lw     $ra, 0x24($sp)
/* 02B4 */ lw     $t7, 0x50($a1)
/* 02B8 */ addiu  $at, $zero, 0x1
/* 02BC */ lw     $v0, 0x40($t7)
/* 02C0 */ lbu    $t8, 0xD($v0)
/* 02C4 */ sll    $t0, $t8, 2
/* 02C8 */ mtc1   $t0, $f4
/* 02CC */ nop
/* 02D0 */ cvt.s.w $f6, $f4
/* 02D4 */ swc1   $f6, 0x68($sp)
/* 02D8 */ lh     $v1, 0x6($s0)
/* 02DC */ andi   $t1, $v1, 0x18
/* 02E0 */ sra    $t2, $t1, 3
/* 02E4 */ andi   $a0, $t2, 0xFFFF
/* 02E8 */ bnel   $a0, $at, .L31C
/* 02EC */ addiu  $at, $zero, 0x2
/* 02F0 */ lw     $t9, GOT_joyGetPressed($gp)
/* 02F4 */ or     $a0, $zero, $zero
/* 02F8 */ sw     $a1, 0x94($sp)
/* 02FC */ jalr   $t9
/* 0300 */ sw     $a2, 0x44($sp)
/* 0304 */ lw     $gp, 0x20($sp)
/* 0308 */ lw     $a1, 0x94($sp)
/* 030C */ lw     $a2, 0x44($sp)
/* 0310 */ b      .L3A0
/* 0314 */ or     $v1, $v0, $zero
/* 0318 */ addiu  $at, $zero, 0x2
.L31C:
/* 031C */ bne    $a0, $at, .L34C
/* 0320 */ nop
/* 0324 */ lw     $t9, GOT_joyGetButtons($gp)
/* 0328 */ or     $a0, $zero, $zero
/* 032C */ sw     $a1, 0x94($sp)
/* 0330 */ jalr   $t9
/* 0334 */ sw     $a2, 0x44($sp)
/* 0338 */ lw     $gp, 0x20($sp)
/* 033C */ lw     $a1, 0x94($sp)
/* 0340 */ lw     $a2, 0x44($sp)
/* 0344 */ b      .L3A0
/* 0348 */ not    $v1, $v0
.L34C:
/* 034C */ lw     $v0, GOT_bss($gp)
/* 0350 */ lw     $v0, %lo(bss_0)($v0)
/* 0354 */ lbu    $a0, 0x10($v0)
/* 0358 */ slti   $at, $a0, 0xD
/* 035C */ bnez   $at, .L38C
/* 0360 */ nop
/* 0364 */ lw     $t9, GOT_joyGetReleased($gp)
/* 0368 */ or     $a0, $zero, $zero
/* 036C */ sw     $a1, 0x94($sp)
/* 0370 */ jalr   $t9
/* 0374 */ sw     $a2, 0x44($sp)
/* 0378 */ lw     $gp, 0x20($sp)
/* 037C */ lw     $a1, 0x94($sp)
/* 0380 */ lw     $a2, 0x44($sp)
/* 0384 */ b      .L3A0
/* 0388 */ or     $v1, $v0, $zero
.L38C:
/* 038C */ lw     $t3, GOT_D_8008C950($gp)
/* 0390 */ or     $v1, $zero, $zero
/* 0394 */ lbu    $t3, 0x0($t3)
/* 0398 */ addu   $t4, $a0, $t3
/* 039C */ sb     $t4, 0x10($v0)
.L3A0:
/* 03A0 */ andi   $t5, $v1, 0x2000
/* 03A4 */ beql   $t5, $zero, .L3E0
/* 03A8 */ lw     $t8, 0x3C($sp)
/* 03AC */ lw     $t9, GOT_text($gp)
/* 03B0 */ or     $a0, $s0, $zero
/* 03B4 */ sw     $a1, 0x94($sp)
/* 03B8 */ addiu  $t9, $t9, %lo(camTargetRelease)
/* 03BC */ jalr   $t9
/* 03C0 */ sw     $a2, 0x44($sp)
/* 03C4 */ lbu    $t6, 0x11B($s0)
/* 03C8 */ lw     $gp, 0x20($sp)
/* 03CC */ lw     $a1, 0x94($sp)
/* 03D0 */ andi   $t7, $t6, 0x2
/* 03D4 */ beqz   $t7, .LB50
/* 03D8 */ lw     $a2, 0x44($sp)
/* 03DC */ lw     $t8, 0x3C($sp)
.L3E0:
/* 03E0 */ lui    $at, 0x41A0
/* 03E4 */ mtc1   $at, $f2
/* 03E8 */ lwc1   $f8, 0x1C($t8)
/* 03EC */ addiu  $at, $zero, 0x1D
/* 03F0 */ add.s  $f10, $f8, $f2
/* 03F4 */ swc1   $f10, 0x5C($sp)
/* 03F8 */ lh     $v0, 0x44($a1)
/* 03FC */ beq    $v0, $at, .L40C
/* 0400 */ addiu  $at, $zero, 0x78
/* 0404 */ bne    $v0, $at, .L508
/* 0408 */ lw     $t6, 0x3C($sp)
.L40C:
/* 040C */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 0410 */ sw     $a1, 0x94($sp)
/* 0414 */ sw     $a2, 0x44($sp)
/* 0418 */ lw     $t0, 0x0($t0)
/* 041C */ or     $a0, $a1, $zero
/* 0420 */ lw     $t1, 0x0($t0)
/* 0424 */ lw     $t9, 0x24($t1)  # gDLL_baddiecontrol[8]
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lui    $at, 0x41A0
/* 0434 */ mtc1   $at, $f2
/* 0438 */ lw     $gp, 0x20($sp)
/* 043C */ lw     $a1, 0x94($sp)
/* 0440 */ c.lt.s $f2, $f0
/* 0444 */ lw     $a2, 0x44($sp)
/* 0448 */ lw     $t2, 0x3C($sp)
/* 044C */ or     $a0, $s0, $zero
/* 0450 */ bc1f   .L464
/* 0454 */ addiu  $a3, $sp, 0x54
/* 0458 */ lwc1   $f4, 0x1C($t2)
/* 045C */ add.s  $f6, $f4, $f0
/* 0460 */ swc1   $f6, 0x5C($sp)
.L464:
/* 0464 */ lw     $t3, 0x50($a1)
/* 0468 */ addiu  $t5, $sp, 0x5C
/* 046C */ lbu    $t4, 0x9B($t3)
/* 0470 */ slti   $at, $t4, 0x2
/* 0474 */ bnel   $at, $zero, .L4A0
/* 0478 */ lbu    $t6, 0xD4($a1)
/* 047C */ lw     $t9, GOT_text($gp)
/* 0480 */ addiu  $a1, $sp, 0x58
/* 0484 */ addiu  $a2, $sp, 0x80
/* 0488 */ addiu  $t9, $t9, %lo(camTargetGetOffset)
/* 048C */ jalr   $t9
/* 0490 */ sw     $t5, 0x10($sp)
/* 0494 */ b      .L574
/* 0498 */ lw     $gp, 0x20($sp)
/* 049C */ lbu    $t6, 0xD4($a1)
.L4A0:
/* 04A0 */ addiu  $v0, $zero, 0x18
/* 04A4 */ lw     $t0, 0x3C($sp)
/* 04A8 */ multu  $t6, $v0
/* 04AC */ lwc1   $f10, 0x18($t0)
/* 04B0 */ mflo   $t7
/* 04B4 */ addu   $t8, $a2, $t7
/* 04B8 */ lwc1   $f8, 0xC($t8)
/* 04BC */ sub.s  $f4, $f8, $f10
/* 04C0 */ lwc1   $f8, 0x5C($sp)
/* 04C4 */ swc1   $f4, 0x58($sp)
/* 04C8 */ lbu    $t1, 0xD4($a1)
/* 04CC */ multu  $t1, $v0
/* 04D0 */ mflo   $t9
/* 04D4 */ addu   $t2, $a2, $t9
/* 04D8 */ lwc1   $f6, 0x10($t2)
/* 04DC */ sub.s  $f10, $f6, $f8
/* 04E0 */ swc1   $f10, 0x80($sp)
/* 04E4 */ lbu    $t3, 0xD4($a1)
/* 04E8 */ lwc1   $f6, 0x20($t0)
/* 04EC */ multu  $t3, $v0
/* 04F0 */ mflo   $t4
/* 04F4 */ addu   $t5, $a2, $t4
/* 04F8 */ lwc1   $f4, 0x14($t5)
/* 04FC */ sub.s  $f8, $f4, $f6
/* 0500 */ b      .L574
/* 0504 */ swc1   $f8, 0x54($sp)
.L508:
/* 0508 */ lwc1   $f10, 0x1C($t6)
/* 050C */ addiu  $v0, $zero, 0x18
/* 0510 */ add.s  $f4, $f10, $f2
/* 0514 */ swc1   $f4, 0x5C($sp)
/* 0518 */ lbu    $t7, 0xD4($a1)
/* 051C */ lwc1   $f8, 0x18($t6)
/* 0520 */ multu  $t7, $v0
/* 0524 */ mflo   $t8
/* 0528 */ addu   $t1, $a2, $t8
/* 052C */ lwc1   $f6, 0xC($t1)
/* 0530 */ sub.s  $f10, $f6, $f8
/* 0534 */ swc1   $f10, 0x58($sp)
/* 0538 */ lbu    $t9, 0xD4($a1)
/* 053C */ multu  $t9, $v0
/* 0540 */ mflo   $t2
/* 0544 */ addu   $t3, $a2, $t2
/* 0548 */ lwc1   $f6, 0x10($t3)
/* 054C */ sub.s  $f8, $f6, $f4
/* 0550 */ swc1   $f8, 0x80($sp)
/* 0554 */ lbu    $t4, 0xD4($a1)
/* 0558 */ lwc1   $f6, 0x20($t6)
/* 055C */ multu  $t4, $v0
/* 0560 */ mflo   $t5
/* 0564 */ addu   $t0, $a2, $t5
/* 0568 */ lwc1   $f10, 0x14($t0)
/* 056C */ sub.s  $f4, $f10, $f6
/* 0570 */ swc1   $f4, 0x54($sp)
.L574:
/* 0574 */ lwc1   $f0, 0x58($sp)
/* 0578 */ lwc1   $f2, 0x54($sp)
/* 057C */ lw     $t9, GOT_sqrtf($gp)
/* 0580 */ mul.s  $f8, $f0, $f0
/* 0584 */ nop
/* 0588 */ mul.s  $f10, $f2, $f2
/* 058C */ jalr   $t9
/* 0590 */ add.s  $f12, $f8, $f10
/* 0594 */ lw     $gp, 0x20($sp)
/* 0598 */ swc1   $f0, 0x78($sp)
/* 059C */ addiu  $t7, $zero, 0x18
/* 05A0 */ addiu  $t8, $zero, 0x1
/* 05A4 */ sb     $t7, 0x115($s0)
/* 05A8 */ sb     $t8, 0x116($s0)
/* 05AC */ lwc1   $f6, 0x68($sp)
/* 05B0 */ c.lt.s $f6, $f0
/* 05B4 */ nop
/* 05B8 */ bc1f   .L5DC
/* 05BC */ nop
/* 05C0 */ lw     $t9, GOT_text($gp)
/* 05C4 */ or     $a0, $s0, $zero
/* 05C8 */ addiu  $t9, $t9, %lo(camTargetRelease)
/* 05CC */ jalr   $t9
/* 05D0 */ nop
/* 05D4 */ b      .LB50
/* 05D8 */ lw     $gp, 0x20($sp)
.L5DC:
/* 05DC */ lw     $at, GOT_ro($gp)
/* 05E0 */ lwc1   $f12, 0x58($sp)
/* 05E4 */ lw     $t1, 0x3C($sp)
/* 05E8 */ lwc1   $f0, %lo(ro_0)($at)
/* 05EC */ lui    $at, 0x40A0
/* 05F0 */ lwc1   $f4, 0x18($t1)
/* 05F4 */ mul.s  $f10, $f12, $f0
/* 05F8 */ lwc1   $f14, 0x54($sp)
/* 05FC */ lw     $t9, GOT_arctan2f($gp)
/* 0600 */ add.s  $f6, $f4, $f10
/* 0604 */ mtc1   $at, $f10
/* 0608 */ lwc1   $f4, 0x5C($sp)
/* 060C */ swc1   $f6, 0x90($sp)
/* 0610 */ add.s  $f6, $f4, $f10
/* 0614 */ swc1   $f6, 0x8C($sp)
/* 0618 */ mul.s  $f6, $f14, $f0
/* 061C */ lwc1   $f4, 0x20($t1)
/* 0620 */ add.s  $f4, $f4, $f6
/* 0624 */ jalr   $t9
/* 0628 */ swc1   $f4, 0x88($sp)
/* 062C */ lh     $a0, 0x0($s0)
/* 0630 */ negu   $t9, $v0
/* 0634 */ andi   $t2, $t9, 0xFFFF
/* 0638 */ ori    $at, $zero, 0x8001
/* 063C */ subu   $v1, $a0, $t2
/* 0640 */ slt    $at, $v1, $at
/* 0644 */ bnez   $at, .L658
/* 0648 */ lw     $gp, 0x20($sp)
/* 064C */ lui    $at, 0xFFFF
/* 0650 */ ori    $at, $at, 0x1
/* 0654 */ addu   $v1, $v1, $at
.L658:
/* 0658 */ slti   $at, $v1, -0x8000
/* 065C */ beqz   $at, .L668
/* 0660 */ ori    $at, $zero, 0xFFFF
/* 0664 */ addu   $v1, $v1, $at
.L668:
/* 0668 */ slti   $at, $v1, 0x2329
/* 066C */ bnel   $at, $zero, .L6AC
/* 0670 */ slti   $at, $v1, -0x2328
/* 0674 */ lw     $a2, GOT_D_8008C950($gp)
/* 0678 */ addiu  $t3, $v1, -0x2328
/* 067C */ addiu  $at, $zero, 0xC
/* 0680 */ lbu    $t4, 0x0($a2)
/* 0684 */ multu  $t3, $t4
/* 0688 */ mflo   $t5
/* 068C */ nop
/* 0690 */ nop
/* 0694 */ div    $zero, $t5, $at
/* 0698 */ mflo   $t0
/* 069C */ subu   $t6, $a0, $t0
/* 06A0 */ b      .L6E4
/* 06A4 */ sh     $t6, 0x0($s0)
/* 06A8 */ slti   $at, $v1, -0x2328
.L6AC:
/* 06AC */ beql   $at, $zero, .L6E8
/* 06B0 */ slti   $at, $v1, 0xBB8
/* 06B4 */ lw     $t8, GOT_D_8008C950($gp)
/* 06B8 */ addiu  $t7, $v1, 0x2328
/* 06BC */ addiu  $at, $zero, 0xC
/* 06C0 */ lbu    $t8, 0x0($t8)
/* 06C4 */ multu  $t7, $t8
/* 06C8 */ mflo   $t1
/* 06CC */ nop
/* 06D0 */ nop
/* 06D4 */ div    $zero, $t1, $at
/* 06D8 */ mflo   $t9
/* 06DC */ subu   $t2, $a0, $t9
/* 06E0 */ sh     $t2, 0x0($s0)
.L6E4:
/* 06E4 */ slti   $at, $v1, 0xBB8
.L6E8:
/* 06E8 */ beqz   $at, .L768
/* 06EC */ lw     $a2, GOT_D_8008C950($gp)
/* 06F0 */ blezl  $v1, .L76C
/* 06F4 */ slti   $at, $v1, -0xBB7
/* 06F8 */ lw     $v0, GOT_bss($gp)
/* 06FC */ lh     $a0, 0x0($s0)
/* 0700 */ lw     $v0, %lo(bss_4)($v0)
/* 0704 */ slti   $at, $v0, 0xBB8
/* 0708 */ beqz   $at, .L744
/* 070C */ slti   $at, $v1, 0x3E8
/* 0710 */ beqz   $at, .L744
/* 0714 */ slt    $at, $v1, $v0
/* 0718 */ beql   $at, $zero, .L748
/* 071C */ lbu    $t9, 0x0($a2)
/* 0720 */ lbu    $t5, 0x0($a2)
/* 0724 */ addiu  $t3, $zero, -0xBB8
/* 0728 */ subu   $t4, $t3, $v1
/* 072C */ multu  $t4, $t5
/* 0730 */ mflo   $t0
/* 0734 */ sra    $t6, $t0, 7
/* 0738 */ addu   $t7, $a0, $t6
/* 073C */ b      .L7E8
/* 0740 */ sh     $t7, 0x0($s0)
.L744:
/* 0744 */ lbu    $t9, 0x0($a2)
.L748:
/* 0748 */ addiu  $t8, $zero, 0xBB8
/* 074C */ subu   $t1, $t8, $v1
/* 0750 */ multu  $t1, $t9
/* 0754 */ mflo   $t2
/* 0758 */ sra    $t3, $t2, 7
/* 075C */ addu   $t4, $a0, $t3
/* 0760 */ b      .L7E8
/* 0764 */ sh     $t4, 0x0($s0)
.L768:
/* 0768 */ slti   $at, $v1, -0xBB7
.L76C:
/* 076C */ bnez   $at, .L7E8
/* 0770 */ nop
/* 0774 */ bgez   $v1, .L7E8
/* 0778 */ nop
/* 077C */ lw     $v0, GOT_bss($gp)
/* 0780 */ lh     $a0, 0x0($s0)
/* 0784 */ lw     $v0, %lo(bss_4)($v0)
/* 0788 */ slti   $at, $v0, -0xBB7
/* 078C */ bnez   $at, .L7C8
/* 0790 */ slti   $at, $v1, -0x3E7
/* 0794 */ bnez   $at, .L7C8
/* 0798 */ slt    $at, $v0, $v1
/* 079C */ beql   $at, $zero, .L7CC
/* 07A0 */ lbu    $t3, 0x0($a2)
/* 07A4 */ lbu    $t6, 0x0($a2)
/* 07A8 */ addiu  $t5, $zero, 0xBB8
/* 07AC */ subu   $t0, $t5, $v1
/* 07B0 */ multu  $t0, $t6
/* 07B4 */ mflo   $t7
/* 07B8 */ sra    $t8, $t7, 7
/* 07BC */ addu   $t1, $a0, $t8
/* 07C0 */ b      .L7E8
/* 07C4 */ sh     $t1, 0x0($s0)
.L7C8:
/* 07C8 */ lbu    $t3, 0x0($a2)
.L7CC:
/* 07CC */ addiu  $t9, $zero, -0xBB8
/* 07D0 */ subu   $t2, $t9, $v1
/* 07D4 */ multu  $t2, $t3
/* 07D8 */ mflo   $t4
/* 07DC */ sra    $t5, $t4, 7
/* 07E0 */ addu   $t0, $a0, $t5
/* 07E4 */ sh     $t0, 0x0($s0)
.L7E8:
/* 07E8 */ lw     $at, GOT_bss($gp)
/* 07EC */ bgez   $v1, .L7F8
/* 07F0 */ sw     $v1, %lo(bss_4)($at)
/* 07F4 */ negu   $v1, $v1
.L7F8:
/* 07F8 */ slti   $at, $v1, 0x2329
/* 07FC */ bnez   $at, .L808
/* 0800 */ nop
/* 0804 */ addiu  $v1, $zero, 0x2328
.L808:
/* 0808 */ lw     $v0, GOT_bss($gp)
/* 080C */ lui    $at, 0x41F0
/* 0810 */ mtc1   $at, $f6
/* 0814 */ lw     $v0, %lo(bss_0)($v0)
/* 0818 */ lw     $a1, GOT_D_8008C958($gp)
/* 081C */ lw     $at, GOT_ro($gp)
/* 0820 */ lwc1   $f0, 0x4($v0)
/* 0824 */ lwc1   $f8, 0x0($a1)
/* 0828 */ addiu  $t6, $zero, 0x2328
/* 082C */ sub.s  $f4, $f6, $f0
/* 0830 */ lwc1   $f6, %lo(ro_4)($at)
/* 0834 */ subu   $v1, $t6, $v1
/* 0838 */ lw     $at, GOT_ro($gp)
/* 083C */ mul.s  $f10, $f4, $f8
/* 0840 */ nop
/* 0844 */ mul.s  $f4, $f10, $f6
/* 0848 */ mtc1   $v1, $f10
/* 084C */ nop
/* 0850 */ cvt.s.w $f6, $f10
/* 0854 */ add.s  $f8, $f0, $f4
/* 0858 */ swc1   $f8, 0x4($v0)
/* 085C */ lwc1   $f4, %lo(ro_8)($at)
/* 0860 */ lui    $at, 0x3F80
/* 0864 */ mtc1   $at, $f10
/* 0868 */ div.s  $f8, $f6, $f4
/* 086C */ lw     $at, GOT_ro($gp)
/* 0870 */ lw     $v0, GOT_bss($gp)
/* 0874 */ lwc1   $f4, %lo(ro_C)($at)
/* 0878 */ lw     $at, GOT_ro($gp)
/* 087C */ lw     $v0, %lo(bss_0)($v0)
/* 0880 */ lwc1   $f2, 0x8($v0)
/* 0884 */ sub.s  $f6, $f10, $f8
/* 0888 */ lwc1   $f8, %lo(ro_10)($at)
/* 088C */ lw     $at, GOT_ro($gp)
/* 0890 */ add.s  $f10, $f6, $f4
/* 0894 */ div.s  $f6, $f10, $f8
/* 0898 */ lwc1   $f10, 0x0($a1)
/* 089C */ sub.s  $f4, $f6, $f2
/* 08A0 */ lwc1   $f6, %lo(ro_14)($at)
/* 08A4 */ mul.s  $f8, $f4, $f10
/* 08A8 */ nop
/* 08AC */ mul.s  $f4, $f8, $f6
/* 08B0 */ add.s  $f10, $f2, $f4
/* 08B4 */ swc1   $f10, 0x8($v0)
/* 08B8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 08BC */ lh     $a0, 0x0($s0)
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x20($sp)
/* 08CC */ swc1   $f0, 0x6C($sp)
/* 08D0 */ lh     $a0, 0x0($s0)
/* 08D4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 08D8 */ jalr   $t9
/* 08DC */ nop
/* 08E0 */ lw     $gp, 0x20($sp)
/* 08E4 */ lwc1   $f8, 0x6C($sp)
/* 08E8 */ lwc1   $f18, 0x90($sp)
/* 08EC */ lw     $t7, GOT_bss($gp)
/* 08F0 */ lw     $at, GOT_ro($gp)
/* 08F4 */ lw     $t8, GOT_bss($gp)
/* 08F8 */ lw     $t7, %lo(bss_0)($t7)
/* 08FC */ lw     $t9, GOT_text($gp)
/* 0900 */ mfc1   $a1, $f18
/* 0904 */ lwc1   $f12, 0x0($t7)
/* 0908 */ addiu  $t9, $t9, %lo(camTargetCollide)
/* 090C */ or     $a0, $s0, $zero
/* 0910 */ mul.s  $f14, $f12, $f8
/* 0914 */ add.s  $f6, $f18, $f14
/* 0918 */ mul.s  $f16, $f12, $f0
/* 091C */ swc1   $f6, 0xC($s0)
/* 0920 */ lwc1   $f4, 0x88($sp)
/* 0924 */ sub.s  $f10, $f4, $f16
/* 0928 */ swc1   $f10, 0x14($s0)
/* 092C */ lwc1   $f8, 0x80($sp)
/* 0930 */ lwc1   $f6, %lo(ro_18)($at)
/* 0934 */ lwc1   $f10, 0x5C($sp)
/* 0938 */ lw     $t8, %lo(bss_0)($t8)
/* 093C */ mul.s  $f4, $f8, $f6
/* 0940 */ lw     $at, GOT_D_8008C958($gp)
/* 0944 */ sub.s  $f8, $f10, $f4
/* 0948 */ swc1   $f4, 0x80($sp)
/* 094C */ swc1   $f8, 0x80($sp)
/* 0950 */ lwc1   $f6, 0x4($t8)
/* 0954 */ add.s  $f10, $f8, $f6
/* 0958 */ lwc1   $f8, 0x0($at)
/* 095C */ lw     $at, GOT_ro($gp)
/* 0960 */ swc1   $f10, 0x80($sp)
/* 0964 */ lwc1   $f2, 0x10($s0)
/* 0968 */ sub.s  $f4, $f2, $f10
/* 096C */ lwc1   $f10, %lo(ro_1C)($at)
/* 0970 */ mul.s  $f6, $f4, $f8
/* 0974 */ nop
/* 0978 */ mul.s  $f4, $f6, $f10
/* 097C */ sub.s  $f8, $f2, $f4
/* 0980 */ swc1   $f8, 0x10($s0)
/* 0984 */ lw     $a3, 0x88($sp)
/* 0988 */ jalr   $t9
/* 098C */ lw     $a2, 0x10($s0)
/* 0990 */ lw     $gp, 0x20($sp)
/* 0994 */ lwc1   $f10, 0x58($sp)
/* 0998 */ lw     $t1, 0x3C($sp)
/* 099C */ lw     $at, GOT_ro($gp)
/* 09A0 */ lw     $t9, GOT_sqrtf($gp)
/* 09A4 */ lwc1   $f6, 0x18($t1)
/* 09A8 */ lwc1   $f0, %lo(ro_20)($at)
/* 09AC */ lwc1   $f8, 0x20($t1)
/* 09B0 */ mul.s  $f4, $f10, $f0
/* 09B4 */ lwc1   $f10, 0x54($sp)
/* 09B8 */ add.s  $f2, $f6, $f4
/* 09BC */ mul.s  $f6, $f10, $f0
/* 09C0 */ lwc1   $f10, 0x10($s0)
/* 09C4 */ lwc1   $f4, 0xC($s0)
/* 09C8 */ sub.s  $f14, $f4, $f2
/* 09CC */ add.s  $f18, $f8, $f6
/* 09D0 */ lwc1   $f8, 0x8C($sp)
/* 09D4 */ sub.s  $f6, $f10, $f8
/* 09D8 */ mul.s  $f10, $f14, $f14
/* 09DC */ swc1   $f6, 0x80($sp)
/* 09E0 */ lwc1   $f4, 0x14($s0)
/* 09E4 */ sub.s  $f16, $f4, $f18
/* 09E8 */ mul.s  $f8, $f16, $f16
/* 09EC */ jalr   $t9
/* 09F0 */ add.s  $f12, $f10, $f8
/* 09F4 */ lw     $gp, 0x20($sp)
/* 09F8 */ lwc1   $f12, 0x80($sp)
/* 09FC */ mov.s  $f14, $f0
/* 0A00 */ lw     $t9, GOT_arctan2f($gp)
/* 0A04 */ jalr   $t9
/* 0A08 */ nop
/* 0A0C */ lh     $a0, 0x2($s0)
/* 0A10 */ ori    $at, $zero, 0x8001
/* 0A14 */ lw     $gp, 0x20($sp)
/* 0A18 */ andi   $t9, $a0, 0xFFFF
/* 0A1C */ subu   $v1, $v0, $t9
/* 0A20 */ slt    $at, $v1, $at
/* 0A24 */ bnez   $at, .LA34
/* 0A28 */ lui    $at, 0xFFFF
/* 0A2C */ ori    $at, $at, 0x1
/* 0A30 */ addu   $v1, $v1, $at
.LA34:
/* 0A34 */ slti   $at, $v1, -0x8000
/* 0A38 */ beqz   $at, .LA44
/* 0A3C */ ori    $at, $zero, 0xFFFF
/* 0A40 */ addu   $v1, $v1, $at
.LA44:
/* 0A44 */ lw     $t2, GOT_D_8008C950($gp)
/* 0A48 */ lui    $at, 0x428C
/* 0A4C */ mtc1   $at, $f12
/* 0A50 */ lbu    $t2, 0x0($t2)
/* 0A54 */ lui    $at, 0x4120
/* 0A58 */ mtc1   $at, $f4
/* 0A5C */ multu  $v1, $t2
/* 0A60 */ lui    $at, 0x435C
/* 0A64 */ mtc1   $at, $f2
/* 0A68 */ lui    $at, 0x40A0
/* 0A6C */ mflo   $t3
/* 0A70 */ sra    $t4, $t3, 3
/* 0A74 */ addu   $t5, $a0, $t4
/* 0A78 */ sh     $t5, 0x2($s0)
/* 0A7C */ lwc1   $f6, 0x78($sp)
/* 0A80 */ add.s  $f0, $f6, $f4
/* 0A84 */ c.lt.s $f0, $f12
/* 0A88 */ nop
/* 0A8C */ bc1fl  .LA9C
/* 0A90 */ c.lt.s $f2, $f0
/* 0A94 */ mov.s  $f0, $f12
/* 0A98 */ c.lt.s $f2, $f0
.LA9C:
/* 0A9C */ nop
/* 0AA0 */ bc1fl  .LAB0
/* 0AA4 */ mtc1   $at, $f2
/* 0AA8 */ mov.s  $f0, $f2
/* 0AAC */ mtc1   $at, $f2
.LAB0:
/* 0AB0 */ lw     $at, GOT_D_8008C958($gp)
/* 0AB4 */ lw     $v0, GOT_bss($gp)
/* 0AB8 */ lwc1   $f10, 0x0($at)
/* 0ABC */ lw     $at, GOT_ro($gp)
/* 0AC0 */ lw     $v0, %lo(bss_0)($v0)
/* 0AC4 */ lwc1   $f8, %lo(ro_24)($at)
/* 0AC8 */ lwc1   $f12, 0x0($v0)
/* 0ACC */ mul.s  $f6, $f10, $f8
/* 0AD0 */ sub.s  $f0, $f0, $f12
/* 0AD4 */ mul.s  $f0, $f0, $f6
/* 0AD8 */ c.lt.s $f2, $f0
/* 0ADC */ nop
/* 0AE0 */ bc1fl  .LAF4
/* 0AE4 */ lui    $at, 0xC0A0
/* 0AE8 */ b      .LB10
/* 0AEC */ mov.s  $f0, $f2
/* 0AF0 */ lui    $at, 0xC0A0
.LAF4:
/* 0AF4 */ mtc1   $at, $f2
/* 0AF8 */ nop
/* 0AFC */ c.lt.s $f0, $f2
/* 0B00 */ nop
/* 0B04 */ bc1f   .LB10
/* 0B08 */ nop
/* 0B0C */ mov.s  $f0, $f2
.LB10:
/* 0B10 */ lw     $at, GOT_ro($gp)
/* 0B14 */ lwc1   $f4, %lo(ro_28)($at)
/* 0B18 */ c.lt.s $f4, $f0
/* 0B1C */ nop
/* 0B20 */ bc1fl  .LB4C
/* 0B24 */ add.s  $f8, $f12, $f0
/* 0B28 */ lw     $at, GOT_ro($gp)
/* 0B2C */ lwc1   $f10, %lo(ro_2C)($at)
/* 0B30 */ c.lt.s $f0, $f10
/* 0B34 */ nop
/* 0B38 */ bc1fl  .LB4C
/* 0B3C */ add.s  $f8, $f12, $f0
/* 0B40 */ mtc1   $zero, $f0
/* 0B44 */ nop
/* 0B48 */ add.s  $f8, $f12, $f0
.LB4C:
/* 0B4C */ swc1   $f8, 0x0($v0)
.LB50:
/* 0B50 */ lw     $ra, 0x24($sp)
.LB54:
/* 0B54 */ lw     $s0, 0x1C($sp)
/* 0B58 */ addiu  $sp, $sp, 0x98
/* 0B5C */ jr     $ra
/* 0B60 */ nop

# Lets the target go and frees the record.
# export 2
glabel camTargetEnd
/* 0B64 */ lui    $gp, 0x0
/* 0B68 */ ori    $gp, $gp, 0x0
/* 0B6C */ nop
/* 0B70 */ addiu  $sp, $sp, -0x20
/* 0B74 */ sw     $ra, 0x1C($sp)
/* 0B78 */ sw     $gp, 0x18($sp)
/* 0B7C */ lw     $t6, 0x10C($a0)
/* 0B80 */ beqz   $t6, .LB8C
/* 0B84 */ nop
/* 0B88 */ sw     $zero, 0x10C($a0)
.LB8C:
/* 0B8C */ lw     $t9, GOT_mmFree($gp)
/* 0B90 */ lw     $a0, GOT_bss($gp)
/* 0B94 */ jalr   $t9
/* 0B98 */ lw     $a0, %lo(bss_0)($a0)
/* 0B9C */ lw     $gp, 0x18($sp)
/* 0BA0 */ lw     $ra, 0x1C($sp)
/* 0BA4 */ addiu  $sp, $sp, 0x20
/* 0BA8 */ jr     $ra
/* 0BAC */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camTargetEmptySetValues
/* 0BB0 */ sw     $a0, 0x0($sp)
/* 0BB4 */ sw     $a1, 0x4($sp)
/* 0BB8 */ jr     $ra
/* 0BBC */ nop

# Lets the target go and goes back to the normal mode.
glabel camTargetRelease
/* 0BC0 */ lui    $gp, 0x0
/* 0BC4 */ ori    $gp, $gp, 0x0
/* 0BC8 */ nop
/* 0BCC */ addiu  $sp, $sp, -0x30
/* 0BD0 */ sw     $ra, 0x2C($sp)
/* 0BD4 */ sw     $gp, 0x28($sp)
/* 0BD8 */ lw     $v0, 0x10C($a0)
/* 0BDC */ addiu  $t0, $zero, 0x3C
/* 0BE0 */ beqz   $v0, .LC0C
/* 0BE4 */ nop
/* 0BE8 */ lbu    $t6, 0xAF($v0)
/* 0BEC */ andi   $t7, $t6, 0x40
/* 0BF0 */ bnel   $t7, $zero, .LC4C
/* 0BF4 */ lw     $ra, 0x2C($sp)
/* 0BF8 */ lbu    $t8, 0x11B($a0)
/* 0BFC */ andi   $t9, $t8, 0x2
/* 0C00 */ bnel   $t9, $zero, .LC4C
/* 0C04 */ lw     $ra, 0x2C($sp)
/* 0C08 */ sw     $zero, 0x10C($a0)
.LC0C:
/* 0C0C */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 0C10 */ addiu  $t1, $zero, 0xFE
/* 0C14 */ sw     $t1, 0x18($sp)
/* 0C18 */ lw     $t2, 0x0($t2)
/* 0C1C */ sw     $zero, 0x10($sp)
/* 0C20 */ sw     $t0, 0x14($sp)
/* 0C24 */ lw     $t3, 0x0($t2)
/* 0C28 */ addiu  $a0, $zero, 0x54
/* 0C2C */ or     $a1, $zero, $zero
/* 0C30 */ lw     $t9, 0x1C($t3)  # gDLL_camcontrol[6]
/* 0C34 */ addiu  $a2, $zero, 0x1
/* 0C38 */ or     $a3, $zero, $zero
/* 0C3C */ jalr   $t9
/* 0C40 */ nop
/* 0C44 */ lw     $gp, 0x28($sp)
/* 0C48 */ lw     $ra, 0x2C($sp)
.LC4C:
/* 0C4C */ addiu  $sp, $sp, 0x30
/* 0C50 */ jr     $ra
/* 0C54 */ nop

# Moves the camera to its place with a test against the track.
glabel camTargetCollide
/* 0C58 */ lui    $gp, 0x0
/* 0C5C */ ori    $gp, $gp, 0x0
/* 0C60 */ nop
/* 0C64 */ addiu  $sp, $sp, -0xC0
/* 0C68 */ mtc1   $a1, $f12
/* 0C6C */ mtc1   $a2, $f14
/* 0C70 */ sw     $ra, 0x24($sp)
/* 0C74 */ sw     $gp, 0x20($sp)
/* 0C78 */ sw     $a0, 0xC0($sp)
/* 0C7C */ sw     $a3, 0xCC($sp)
/* 0C80 */ lw     $a2, 0xC0($sp)
/* 0C84 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 0C88 */ lui    $at, 0x4090
/* 0C8C */ lwc1   $f4, 0xCC($sp)
/* 0C90 */ mtc1   $at, $f6
/* 0C94 */ addiu  $t6, $zero, -0x1
/* 0C98 */ addiu  $t7, $zero, 0x4
/* 0C9C */ addiu  $t8, $zero, 0x1
/* 0CA0 */ addiu  $a2, $a2, 0xC
/* 0CA4 */ swc1   $f12, 0x30($sp)
/* 0CA8 */ swc1   $f14, 0x34($sp)
/* 0CAC */ sb     $t6, 0xA4($sp)
/* 0CB0 */ sb     $t7, 0xA8($sp)
/* 0CB4 */ sw     $a2, 0x2C($sp)
/* 0CB8 */ sw     $t8, 0x10($sp)
/* 0CBC */ addiu  $a0, $sp, 0x3C
/* 0CC0 */ addiu  $a1, $sp, 0x30
/* 0CC4 */ addiu  $a3, $sp, 0x94
/* 0CC8 */ swc1   $f4, 0x38($sp)
/* 0CCC */ jalr   $t9
/* 0CD0 */ swc1   $f6, 0x94($sp)
/* 0CD4 */ lw     $t9, 0xC0($sp)
/* 0CD8 */ lw     $gp, 0x20($sp)
/* 0CDC */ addiu  $a1, $sp, 0x3C
/* 0CE0 */ lw     $a0, 0xA0($t9)
/* 0CE4 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 0CE8 */ or     $a2, $zero, $zero
/* 0CEC */ jalr   $t9
/* 0CF0 */ nop
/* 0CF4 */ lw     $gp, 0x20($sp)
/* 0CF8 */ lw     $t0, 0xC0($sp)
/* 0CFC */ addiu  $t1, $sp, 0x54
/* 0D00 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 0D04 */ lw     $a0, 0xA0($t0)
/* 0D08 */ sw     $zero, 0x14($sp)
/* 0D0C */ sw     $t1, 0x10($sp)
/* 0D10 */ addiu  $a1, $sp, 0x30
/* 0D14 */ lw     $a2, 0x2C($sp)
/* 0D18 */ jalr   $t9
/* 0D1C */ addiu  $a3, $zero, 0x1
/* 0D20 */ lw     $gp, 0x20($sp)
/* 0D24 */ lw     $ra, 0x24($sp)
/* 0D28 */ addiu  $sp, $sp, 0xC0
/* 0D2C */ jr     $ra
/* 0D30 */ nop

# From player to target; blends when another part of it is aimed at.
glabel camTargetGetOffset
/* 0D34 */ lui    $gp, 0x0
/* 0D38 */ ori    $gp, $gp, 0x0
/* 0D3C */ nop
/* 0D40 */ lw     $t3, GOT_bss($gp)
/* 0D44 */ addiu  $sp, $sp, -0x28
/* 0D48 */ sw     $a1, 0x2C($sp)
/* 0D4C */ addiu  $t3, $t3, %lo(bss_0)
/* 0D50 */ lw     $v0, 0x10C($a0)
/* 0D54 */ lw     $t1, 0x0($t3)
/* 0D58 */ mtc1   $zero, $f2
/* 0D5C */ lbu    $t6, 0xD4($v0)
/* 0D60 */ lbu    $t2, 0x14($t1)
/* 0D64 */ lw     $v1, 0xA0($a0)
/* 0D68 */ lui    $at, 0x3F80
/* 0D6C */ beq    $t2, $t6, .LD8C
/* 0D70 */ lw     $t0, 0x74($v0)
/* 0D74 */ sb     $t2, 0x13($t1)
/* 0D78 */ lw     $t7, 0x0($t3)
/* 0D7C */ mtc1   $at, $f4
/* 0D80 */ nop
/* 0D84 */ swc1   $f4, 0x18($t7)
/* 0D88 */ lw     $t1, 0x0($t3)
.LD8C:
/* 0D8C */ lwc1   $f0, 0x18($t1)
/* 0D90 */ c.lt.s $f2, $f0
/* 0D94 */ nop
/* 0D98 */ bc1fl  .LE88
/* 0D9C */ lbu    $t4, 0xD4($v0)
/* 0DA0 */ lw     $at, GOT_ro($gp)
/* 0DA4 */ lwc1   $f6, %lo(ro_30)($at)
/* 0DA8 */ lw     $at, GOT_D_8008C958($gp)
/* 0DAC */ lwc1   $f8, 0x0($at)
/* 0DB0 */ mul.s  $f10, $f6, $f8
/* 0DB4 */ sub.s  $f4, $f0, $f10
/* 0DB8 */ swc1   $f4, 0x18($t1)
/* 0DBC */ lw     $t1, 0x0($t3)
/* 0DC0 */ lwc1   $f0, 0x18($t1)
/* 0DC4 */ c.lt.s $f0, $f2
/* 0DC8 */ nop
/* 0DCC */ bc1fl  .LDF0
/* 0DD0 */ lbu    $t4, 0x13($t1)
/* 0DD4 */ swc1   $f2, 0x18($t1)
/* 0DD8 */ lw     $t9, 0x0($t3)
/* 0DDC */ lbu    $t8, 0xD4($v0)
/* 0DE0 */ sb     $t8, 0x13($t9)
/* 0DE4 */ lw     $t1, 0x0($t3)
/* 0DE8 */ lwc1   $f0, 0x18($t1)
/* 0DEC */ lbu    $t4, 0x13($t1)
.LDF0:
/* 0DF0 */ addiu  $t2, $zero, 0x18
/* 0DF4 */ lbu    $t6, 0xD4($v0)
/* 0DF8 */ multu  $t4, $t2
/* 0DFC */ lw     $t8, 0x2C($sp)
/* 0E00 */ mflo   $t5
/* 0E04 */ addu   $a0, $t0, $t5
/* 0E08 */ lwc1   $f6, 0xC($a0)
/* 0E0C */ multu  $t6, $t2
/* 0E10 */ lwc1   $f8, 0x10($a0)
/* 0E14 */ mflo   $t7
/* 0E18 */ addu   $a1, $t0, $t7
/* 0E1C */ lwc1   $f12, 0xC($a1)
/* 0E20 */ lwc1   $f10, 0x14($a1)
/* 0E24 */ lwc1   $f16, 0x10($a1)
/* 0E28 */ sub.s  $f2, $f6, $f12
/* 0E2C */ swc1   $f10, 0x0($sp)
/* 0E30 */ lwc1   $f6, 0x0($sp)
/* 0E34 */ sub.s  $f14, $f8, $f16
/* 0E38 */ mul.s  $f2, $f2, $f0
/* 0E3C */ lwc1   $f4, 0x14($a0)
/* 0E40 */ lwc1   $f8, 0x18($v1)
/* 0E44 */ mul.s  $f14, $f14, $f0
/* 0E48 */ sub.s  $f18, $f4, $f6
/* 0E4C */ add.s  $f2, $f2, $f12
/* 0E50 */ mul.s  $f18, $f18, $f0
/* 0E54 */ add.s  $f14, $f14, $f16
/* 0E58 */ sub.s  $f10, $f2, $f8
/* 0E5C */ add.s  $f18, $f18, $f6
/* 0E60 */ swc1   $f10, 0x0($t8)
/* 0E64 */ lw     $t9, 0x38($sp)
/* 0E68 */ lwc1   $f4, 0x0($t9)
/* 0E6C */ sub.s  $f6, $f14, $f4
/* 0E70 */ swc1   $f6, 0x0($a2)
/* 0E74 */ lwc1   $f8, 0x20($v1)
/* 0E78 */ sub.s  $f10, $f18, $f8
/* 0E7C */ b      .LEF0
/* 0E80 */ swc1   $f10, 0x0($a3)
/* 0E84 */ lbu    $t4, 0xD4($v0)
.LE88:
/* 0E88 */ addiu  $t2, $zero, 0x18
/* 0E8C */ lwc1   $f6, 0x18($v1)
/* 0E90 */ multu  $t4, $t2
/* 0E94 */ lw     $t7, 0x2C($sp)
/* 0E98 */ mflo   $t5
/* 0E9C */ addu   $t6, $t0, $t5
/* 0EA0 */ lwc1   $f4, 0xC($t6)
/* 0EA4 */ sub.s  $f8, $f4, $f6
/* 0EA8 */ swc1   $f8, 0x0($t7)
/* 0EAC */ lbu    $t8, 0xD4($v0)
/* 0EB0 */ lw     $t5, 0x38($sp)
/* 0EB4 */ multu  $t8, $t2
/* 0EB8 */ lwc1   $f4, 0x0($t5)
/* 0EBC */ mflo   $t9
/* 0EC0 */ addu   $t4, $t0, $t9
/* 0EC4 */ lwc1   $f10, 0x10($t4)
/* 0EC8 */ sub.s  $f6, $f10, $f4
/* 0ECC */ swc1   $f6, 0x0($a2)
/* 0ED0 */ lbu    $t6, 0xD4($v0)
/* 0ED4 */ lwc1   $f10, 0x20($v1)
/* 0ED8 */ multu  $t6, $t2
/* 0EDC */ mflo   $t7
/* 0EE0 */ addu   $t8, $t0, $t7
/* 0EE4 */ lwc1   $f8, 0x14($t8)
/* 0EE8 */ sub.s  $f4, $f8, $f10
/* 0EEC */ swc1   $f4, 0x0($a3)
.LEF0:
/* 0EF0 */ lbu    $t9, 0xD4($v0)
/* 0EF4 */ lw     $t4, 0x0($t3)
/* 0EF8 */ sb     $t9, 0x14($t4)
/* 0EFC */ jr     $ra
/* 0F00 */ addiu  $sp, $sp, 0x28
/* 0F04 */ nop
/* 0F08 */ nop
/* 0F0C */ nop

dll_rodata
ro_0:
    .word 0x3EB33333  # 0.35f
ro_4:
    .word 0x3D23D70A  # 0.04f
ro_8:
    .word 0x460CA000  # 9000f
ro_C:
    .word 0x3F4CCCCD  # 0.8f
ro_10:
    .word 0x3FE66666  # 1.8f
ro_14:
    .word 0x3DCCCCCD  # 0.1f
ro_18:
    .word 0x3F19999A  # 0.6f
ro_1C:
    .word 0x3D4CCCCD  # 0.05f
ro_20:
    .word 0x3DCCCCCD  # 0.1f
ro_24:
    .word 0x3D23D70A  # 0.04f
ro_28:
    .word 0xBE4CCCCD  # -0.2f
ro_2C:
    .word 0x3E4CCCCD  # 0.2f
ro_30:
    .word 0x3CA3D70A  # 0.02f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
