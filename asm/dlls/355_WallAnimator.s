# DLL 355 (id 0x8092): WallAnimator (objects: WallAnimator)
# text 0xC50, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 10, 1, 0
dll_ctor   WallAnimator_ctor
dll_dtor   WallAnimator_dtor
dll_export WallAnimator_setup  # 0
dll_export WallAnimator_control  # 1
dll_export WallAnimator_update  # 2
dll_export WallAnimator_print  # 3
dll_export WallAnimator_free  # 4
dll_export WallAnimator_getModelFlags  # 5
dll_export WallAnimator_getStateSize  # 6
dll_export WallAnimator_dig  # 7
dll_export WallAnimator_isDug  # 8
dll_export WallAnimator_getType  # 9
dll_header_end

dll_got
got_import blockCountVertices, 0x10
got_import sinCosF_A, 0x14
got_import sinCosF_B, 0x18
got_import mmAlloc, 0x1C
got_import bitTableGet, 0x20
got_import objAddToGroup, 0x24
got_import objGetPlayer, 0x28
got_import func_8002394C, 0x2C
got_import objFindNearestInGroup, 0x30
got_import vec3fDistanceSquared, 0x34
got_import trackFindBlock, 0x38
got_import trackGetBlockByIndex, 0x3C
got_import bitTableSet, 0x40
got_import gDLL_amsfx, 0x44
got_import objDrawModel, 0x48
got_import mmFree, 0x4C
got_import objRemoveFromGroup, 0x50
got_import D_80092A70, 0x54
got_import func_8001647C, 0x58
got_import D_80092A74, 0x5C
dll_gp_relocs
    .word WallAnimator_setup
    .word WallAnimator_control
    .word WallAnimator_print
    .word WallAnimator_free
    .word WallAnimator_measure
    .word WallAnimator_dig
dll_data_relocs
dll_got_end

dll_text

glabel WallAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WallAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WallAnimator_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s2, 0x1C($sp)
/* 002C */ sw     $s1, 0x18($sp)
/* 0030 */ or     $s1, $a1, $zero
/* 0034 */ or     $s2, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sw     $s0, 0x14($sp)
/* 0044 */ sw     $a2, 0x40($sp)
/* 0048 */ lh     $t6, 0x24($s1)
/* 004C */ lw     $s0, 0xB8($s2)
/* 0050 */ addiu  $t9, $zero, -0x1
/* 0054 */ sh     $t6, 0x0($s2)
/* 0058 */ lbu    $t7, 0x23($s1)
/* 005C */ lui    $at, 0x4F80
/* 0060 */ sb     $t7, 0x2D($s0)
/* 0064 */ lh     $t8, 0x1C($s1)
/* 0068 */ sw     $zero, 0x20($s0)
/* 006C */ sb     $t9, 0x2C($s0)
/* 0070 */ sb     $t8, 0x2E($s0)
/* 0074 */ lbu    $t0, 0x21($s1)
/* 0078 */ mtc1   $t0, $f4
/* 007C */ bgez   $t0, .L90
/* 0080 */ cvt.s.w $f6, $f4
/* 0084 */ mtc1   $at, $f8
/* 0088 */ nop
/* 008C */ add.s  $f6, $f6, $f8
.L90:
/* 0090 */ swc1   $f6, 0x24($s0)
/* 0094 */ lh     $t1, 0x18($s1)
/* 0098 */ lui    $at, 0x4F80
/* 009C */ sh     $t1, 0x32($s0)
/* 00A0 */ lbu    $t2, 0x26($s1)
/* 00A4 */ mtc1   $t2, $f10
/* 00A8 */ bgez   $t2, .LBC
/* 00AC */ cvt.s.w $f16, $f10
/* 00B0 */ mtc1   $at, $f18
/* 00B4 */ nop
/* 00B8 */ add.s  $f16, $f16, $f18
.LBC:
/* 00BC */ swc1   $f16, 0x28($s0)
/* 00C0 */ lw     $t9, GOT_blockCountVertices($gp)
/* 00C4 */ or     $a0, $s2, $zero
/* 00C8 */ lbu    $a1, 0x2D($s0)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x20($sp)
/* 00D8 */ bnez   $v0, .LE4
/* 00DC */ sw     $v0, 0x2C($sp)
/* 00E0 */ sb     $zero, 0x2D($s0)
.LE4:
/* 00E4 */ lbu    $t3, 0x2D($s0)
/* 00E8 */ beql   $t3, $zero, .L1D4
/* 00EC */ lw     $ra, 0x24($sp)
/* 00F0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 00F4 */ lh     $a0, 0x0($s2)
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ lw     $gp, 0x20($sp)
/* 0104 */ mtc1   $zero, $f4
/* 0108 */ swc1   $f0, 0x0($s0)
/* 010C */ swc1   $f4, 0x4($s0)
/* 0110 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0114 */ lh     $a0, 0x0($s2)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ mtc1   $zero, $f8
/* 0124 */ lw     $gp, 0x20($sp)
/* 0128 */ swc1   $f0, 0x8($s0)
/* 012C */ swc1   $f8, 0xC($s0)
/* 0130 */ lw     $t4, 0x40($sp)
/* 0134 */ lw     $a0, 0x2C($sp)
/* 0138 */ bnez   $t4, .L178
/* 013C */ sll    $t5, $a0, 2
/* 0140 */ lw     $t9, GOT_mmAlloc($gp)
/* 0144 */ or     $a0, $t5, $zero
/* 0148 */ addiu  $a1, $zero, 0x5
/* 014C */ jalr   $t9
/* 0150 */ or     $a2, $zero, $zero
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ sw     $v0, 0x10($s0)
/* 015C */ or     $a0, $s2, $zero
/* 0160 */ lw     $t9, GOT_text($gp)
/* 0164 */ or     $a1, $s0, $zero
/* 0168 */ addiu  $t9, $t9, %lo(WallAnimator_measure)
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x20($sp)
.L178:
/* 0178 */ lw     $t9, GOT_bitTableGet($gp)
/* 017C */ lh     $a0, 0x18($s1)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ beqz   $v0, .L1A0
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ addiu  $t6, $zero, 0x1
/* 0194 */ addiu  $t7, $zero, 0xBB8
/* 0198 */ sb     $t6, 0x30($s0)
/* 019C */ sw     $t7, 0x20($s0)
.L1A0:
/* 01A0 */ lw     $t9, GOT_objAddToGroup($gp)
/* 01A4 */ or     $a0, $s2, $zero
/* 01A8 */ addiu  $a1, $zero, 0x33
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x20($sp)
/* 01B8 */ or     $a0, $s2, $zero
/* 01BC */ addiu  $a1, $zero, 0x25
/* 01C0 */ lw     $t9, GOT_objAddToGroup($gp)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x20($sp)
/* 01D0 */ lw     $ra, 0x24($sp)
.L1D4:
/* 01D4 */ lw     $s0, 0x14($sp)
/* 01D8 */ lw     $s1, 0x18($sp)
/* 01DC */ lw     $s2, 0x1C($sp)
/* 01E0 */ jr     $ra
/* 01E4 */ addiu  $sp, $sp, 0x38

# export 1
glabel WallAnimator_control
/* 01E8 */ lui    $gp, 0x0
/* 01EC */ ori    $gp, $gp, 0x0
/* 01F0 */ nop
/* 01F4 */ addiu  $sp, $sp, -0x80
/* 01F8 */ sw     $ra, 0x2C($sp)
/* 01FC */ sw     $gp, 0x28($sp)
/* 0200 */ sw     $s0, 0x24($sp)
/* 0204 */ lw     $t2, 0xB8($a0)
/* 0208 */ lbu    $t6, 0x2D($t2)
/* 020C */ beql   $t6, $zero, .L6D8
/* 0210 */ lw     $ra, 0x2C($sp)
/* 0214 */ lw     $t7, 0x4C($a0)
/* 0218 */ sw     $a0, 0x80($sp)
/* 021C */ addiu  $at, $zero, 0xBB8
/* 0220 */ sw     $t7, 0x74($sp)
/* 0224 */ lw     $t8, 0x20($t2)
/* 0228 */ beql   $t8, $at, .L330
/* 022C */ lw     $t6, 0x20($t2)
/* 0230 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0234 */ sw     $a0, 0x80($sp)
/* 0238 */ sw     $t2, 0x7C($sp)
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ lw     $gp, 0x28($sp)
/* 0248 */ sw     $v0, 0x50($sp)
/* 024C */ lw     $t9, GOT_func_8002394C($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ or     $s0, $v0, $zero
/* 0260 */ addiu  $a0, $zero, 0x6
/* 0264 */ lw     $at, GOT_ro($gp)
/* 0268 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 026C */ lw     $a1, 0x80($sp)
/* 0270 */ lwc1   $f4, %lo(ro_0)($at)
/* 0274 */ addiu  $a2, $sp, 0x58
/* 0278 */ jalr   $t9
/* 027C */ swc1   $f4, 0x58($sp)
/* 0280 */ lw     $gp, 0x28($sp)
/* 0284 */ beqz   $s0, .L32C
/* 0288 */ lw     $t2, 0x7C($sp)
/* 028C */ beqz   $v0, .L2B4
/* 0290 */ lw     $a0, 0x80($sp)
/* 0294 */ beqz   $v0, .L32C
/* 0298 */ lui    $at, 0x420C
/* 029C */ mtc1   $at, $f6
/* 02A0 */ lwc1   $f8, 0x58($sp)
/* 02A4 */ c.lt.s $f6, $f8
/* 02A8 */ nop
/* 02AC */ bc1fl  .L330
/* 02B0 */ lw     $t6, 0x20($t2)
.L2B4:
/* 02B4 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 02B8 */ lw     $a1, 0x50($sp)
/* 02BC */ addiu  $a0, $a0, 0x18
/* 02C0 */ sw     $t2, 0x7C($sp)
/* 02C4 */ jalr   $t9
/* 02C8 */ addiu  $a1, $a1, 0x18
/* 02CC */ lw     $t9, 0x74($sp)
/* 02D0 */ swc1   $f0, 0x58($sp)
/* 02D4 */ lw     $gp, 0x28($sp)
/* 02D8 */ lbu    $v0, 0x20($t9)
/* 02DC */ lw     $t2, 0x7C($sp)
/* 02E0 */ multu  $v0, $v0
/* 02E4 */ mflo   $t6
/* 02E8 */ mtc1   $t6, $f10
/* 02EC */ nop
/* 02F0 */ cvt.s.w $f18, $f10
/* 02F4 */ c.le.s $f0, $f18
/* 02F8 */ nop
/* 02FC */ bc1fl  .L330
/* 0300 */ lw     $t6, 0x20($t2)
/* 0304 */ sw     $t2, 0x7C($sp)
/* 0308 */ lw     $t7, 0x68($s0)
/* 030C */ or     $a0, $s0, $zero
/* 0310 */ addiu  $a1, $zero, 0x1
/* 0314 */ lw     $t8, 0x0($t7)
/* 0318 */ lw     $t9, 0x3C($t8)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ lw     $t2, 0x7C($sp)
.L32C:
/* 032C */ lw     $t6, 0x20($t2)
.L330:
/* 0330 */ lw     $a0, 0x80($sp)
/* 0334 */ beql   $t6, $zero, .L6D8
/* 0338 */ lw     $ra, 0x2C($sp)
/* 033C */ lw     $t9, GOT_trackFindBlock($gp)
/* 0340 */ lwc1   $f12, 0xC($a0)
/* 0344 */ lwc1   $f14, 0x10($a0)
/* 0348 */ lw     $a2, 0x14($a0)
/* 034C */ sw     $t2, 0x7C($sp)
/* 0350 */ jalr   $t9
/* 0354 */ sw     $a0, 0x80($sp)
/* 0358 */ lw     $gp, 0x28($sp)
/* 035C */ or     $a0, $v0, $zero
/* 0360 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lw     $gp, 0x28($sp)
/* 0370 */ lw     $t2, 0x7C($sp)
/* 0374 */ beqz   $v0, .L6D4
/* 0378 */ or     $t0, $v0, $zero
/* 037C */ lh     $t7, 0x30($v0)
/* 0380 */ andi   $t8, $t7, 0x8
/* 0384 */ beql   $t8, $zero, .L6D8
/* 0388 */ lw     $ra, 0x2C($sp)
/* 038C */ lw     $v0, 0x20($t2)
/* 0390 */ lb     $t9, 0x2C($t2)
/* 0394 */ addiu  $t6, $zero, 0x2
/* 0398 */ slti   $at, $v0, 0xBB8
/* 039C */ beql   $t9, $v0, .L3B0
/* 03A0 */ lbu    $v1, 0x2F($t2)
/* 03A4 */ sb     $t6, 0x2F($t2)
/* 03A8 */ sb     $v0, 0x2C($t2)
/* 03AC */ lbu    $v1, 0x2F($t2)
.L3B0:
/* 03B0 */ beqz   $v1, .L6D4
/* 03B4 */ addiu  $t7, $v1, -0x1
/* 03B8 */ bnez   $at, .L434
/* 03BC */ sb     $t7, 0x2F($t2)
/* 03C0 */ lbu    $t8, 0x30($t2)
/* 03C4 */ addiu  $t9, $zero, 0x1
/* 03C8 */ addiu  $t6, $zero, 0xBB8
/* 03CC */ bnez   $t8, .L434
/* 03D0 */ addiu  $a1, $zero, 0x1
/* 03D4 */ sb     $t9, 0x30($t2)
/* 03D8 */ sw     $t6, 0x20($t2)
/* 03DC */ lw     $t9, GOT_bitTableSet($gp)
/* 03E0 */ lh     $a0, 0x32($t2)
/* 03E4 */ sw     $t2, 0x7C($sp)
/* 03E8 */ jalr   $t9
/* 03EC */ sw     $t0, 0x78($sp)
/* 03F0 */ lw     $gp, 0x28($sp)
/* 03F4 */ sw     $zero, 0x10($sp)
/* 03F8 */ sw     $zero, 0x14($sp)
/* 03FC */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0400 */ sw     $zero, 0x18($sp)
/* 0404 */ lw     $a0, 0x80($sp)
/* 0408 */ lw     $t7, 0x0($t7)
/* 040C */ addiu  $a1, $zero, 0xB01
/* 0410 */ addiu  $a2, $zero, 0x7F
/* 0414 */ lw     $t8, 0x0($t7)
/* 0418 */ or     $a3, $zero, $zero
/* 041C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ lw     $t0, 0x78($sp)
/* 0430 */ lw     $t2, 0x7C($sp)
.L434:
/* 0434 */ lh     $t6, 0x30($t0)
/* 0438 */ lh     $v0, 0x36($t0)
/* 043C */ or     $s0, $zero, $zero
/* 0440 */ andi   $t7, $t6, 0x1
/* 0444 */ sll    $t8, $t7, 2
/* 0448 */ addu   $t9, $t0, $t8
/* 044C */ lw     $t4, 0x20($t9)
/* 0450 */ or     $t3, $zero, $zero
/* 0454 */ blez   $v0, .L6D4
/* 0458 */ lw     $v1, 0xC($t0)
/* 045C */ lui    $at, 0x437F
/* 0460 */ mtc1   $at, $f16
/* 0464 */ lui    $at, 0x41F0
/* 0468 */ mtc1   $at, $f14
/* 046C */ lui    $at, 0x42C8
/* 0470 */ mtc1   $at, $f12
/* 0474 */ mtc1   $zero, $f2
/* 0478 */ or     $t1, $v1, $zero
/* 047C */ addiu  $ra, $zero, 0xFF
/* 0480 */ lui    $t5, 0x2000
.L484:
/* 0484 */ lbu    $t6, 0x2D($t2)
/* 0488 */ lbu    $t7, 0x14($t1)
/* 048C */ addiu  $s0, $s0, 0x1
/* 0490 */ bnel   $t6, $t7, .L6CC
/* 0494 */ slt    $at, $s0, $v0
/* 0498 */ lh     $a1, 0x4($t1)
/* 049C */ lh     $a2, 0x1C($t1)
/* 04A0 */ sll    $a3, $t3, 2
/* 04A4 */ slt    $at, $a1, $a2
/* 04A8 */ beql   $at, $zero, .L6CC
/* 04AC */ slt    $at, $s0, $v0
.L4B0:
/* 04B0 */ lw     $t8, 0x10($t2)
/* 04B4 */ addiu  $t3, $t3, 0x1
/* 04B8 */ addu   $t9, $t8, $a3
/* 04BC */ lwc1   $f4, 0x0($t9)
/* 04C0 */ c.lt.s $f2, $f4
/* 04C4 */ nop
/* 04C8 */ bc1fl  .L6B8
/* 04CC */ addiu  $a1, $a1, 0x1
/* 04D0 */ lw     $t6, 0x20($t2)
/* 04D4 */ lw     $t7, 0x0($t1)
/* 04D8 */ sll    $v1, $a1, 4
/* 04DC */ mtc1   $t6, $f6
/* 04E0 */ and    $t8, $t7, $t5
/* 04E4 */ addu   $a0, $t4, $v1
/* 04E8 */ cvt.s.w $f8, $f6
/* 04EC */ lui    $at, 0x4F00
/* 04F0 */ beqz   $t8, .L560
/* 04F4 */ div.s  $f0, $f8, $f12
/* 04F8 */ lw     $t9, 0x4($t0)
/* 04FC */ lwc1   $f4, 0x0($t2)
/* 0500 */ addu   $t6, $t9, $v1
/* 0504 */ lh     $t7, 0x0($t6)
/* 0508 */ mul.s  $f6, $f0, $f4
/* 050C */ mtc1   $t7, $f10
/* 0510 */ nop
/* 0514 */ cvt.s.w $f18, $f10
/* 0518 */ add.s  $f8, $f18, $f6
/* 051C */ trunc.w.s $f10, $f8
/* 0520 */ mfc1   $t9, $f10
/* 0524 */ nop
/* 0528 */ sh     $t9, 0x0($a0)
/* 052C */ lw     $t6, 0x4($t0)
/* 0530 */ lwc1   $f6, 0x8($t2)
/* 0534 */ addu   $t7, $t6, $v1
/* 0538 */ lh     $t8, 0x4($t7)
/* 053C */ mul.s  $f8, $f0, $f6
/* 0540 */ mtc1   $t8, $f4
/* 0544 */ nop
/* 0548 */ cvt.s.w $f18, $f4
/* 054C */ add.s  $f10, $f18, $f8
/* 0550 */ trunc.w.s $f4, $f10
/* 0554 */ mfc1   $t6, $f4
/* 0558 */ b      .L5C8
/* 055C */ sh     $t6, 0x4($a0)
.L560:
/* 0560 */ lw     $t7, 0x4($t0)
/* 0564 */ lwc1   $f8, 0x0($t2)
/* 0568 */ addu   $t8, $t7, $v1
/* 056C */ lh     $t9, 0x0($t8)
/* 0570 */ mul.s  $f10, $f0, $f8
/* 0574 */ mtc1   $t9, $f6
/* 0578 */ nop
/* 057C */ cvt.s.w $f18, $f6
/* 0580 */ add.s  $f4, $f18, $f10
/* 0584 */ trunc.w.s $f6, $f4
/* 0588 */ mfc1   $t7, $f6
/* 058C */ nop
/* 0590 */ sh     $t7, 0x0($a0)
/* 0594 */ lw     $t8, 0x4($t0)
/* 0598 */ lwc1   $f10, 0x8($t2)
/* 059C */ addu   $t9, $t8, $v1
/* 05A0 */ lh     $t6, 0x4($t9)
/* 05A4 */ mul.s  $f4, $f0, $f10
/* 05A8 */ mtc1   $t6, $f8
/* 05AC */ nop
/* 05B0 */ cvt.s.w $f18, $f8
/* 05B4 */ add.s  $f6, $f18, $f4
/* 05B8 */ trunc.w.s $f8, $f6
/* 05BC */ mfc1   $t8, $f8
/* 05C0 */ nop
/* 05C4 */ sh     $t8, 0x4($a0)
.L5C8:
/* 05C8 */ div.s  $f0, $f0, $f14
/* 05CC */ addiu  $t6, $zero, 0x1
/* 05D0 */ mul.s  $f10, $f0, $f16
/* 05D4 */ cfc1   $t9, $31
/* 05D8 */ ctc1   $t6, $31
/* 05DC */ nop
/* 05E0 */ cvt.w.s $f18, $f10
/* 05E4 */ cfc1   $t6, $31
/* 05E8 */ nop
/* 05EC */ andi   $t6, $t6, 0x78
/* 05F0 */ beql   $t6, $zero, .L640
/* 05F4 */ mfc1   $t6, $f18
/* 05F8 */ mtc1   $at, $f18
/* 05FC */ addiu  $t6, $zero, 0x1
/* 0600 */ sub.s  $f18, $f10, $f18
/* 0604 */ ctc1   $t6, $31
/* 0608 */ nop
/* 060C */ cvt.w.s $f18, $f18
/* 0610 */ cfc1   $t6, $31
/* 0614 */ nop
/* 0618 */ andi   $t6, $t6, 0x78
/* 061C */ bnez   $t6, .L634
/* 0620 */ nop
/* 0624 */ mfc1   $t6, $f18
/* 0628 */ lui    $at, 0x8000
/* 062C */ b      .L64C
/* 0630 */ or     $t6, $t6, $at
.L634:
/* 0634 */ b      .L64C
/* 0638 */ addiu  $t6, $zero, -0x1
/* 063C */ mfc1   $t6, $f18
.L640:
/* 0640 */ nop
/* 0644 */ bltz   $t6, .L634
/* 0648 */ nop
.L64C:
/* 064C */ lw     $t8, 0x4($t0)
/* 0650 */ ctc1   $t9, $31
/* 0654 */ andi   $t7, $t6, 0xFF
/* 0658 */ addu   $t9, $t8, $v1
/* 065C */ lbu    $t6, 0xC($t9)
/* 0660 */ subu   $v0, $ra, $t7
/* 0664 */ multu  $t6, $v0
/* 0668 */ mflo   $t7
/* 066C */ sra    $t8, $t7, 8
/* 0670 */ sb     $t8, 0xC($a0)
/* 0674 */ lw     $t9, 0x4($t0)
/* 0678 */ addu   $t6, $t9, $v1
/* 067C */ lbu    $t7, 0xD($t6)
/* 0680 */ multu  $t7, $v0
/* 0684 */ mflo   $t8
/* 0688 */ sra    $t9, $t8, 8
/* 068C */ sb     $t9, 0xD($a0)
/* 0690 */ lw     $t6, 0x4($t0)
/* 0694 */ addu   $t7, $t6, $v1
/* 0698 */ lbu    $t8, 0xE($t7)
/* 069C */ sb     $v0, 0xF($a0)
/* 06A0 */ multu  $t8, $v0
/* 06A4 */ mflo   $t9
/* 06A8 */ sra    $t6, $t9, 8
/* 06AC */ sb     $t6, 0xE($a0)
/* 06B0 */ lh     $a2, 0x1C($t1)
/* 06B4 */ addiu  $a1, $a1, 0x1
.L6B8:
/* 06B8 */ slt    $at, $a1, $a2
/* 06BC */ bnez   $at, .L4B0
/* 06C0 */ addiu  $a3, $a3, 0x4
/* 06C4 */ lh     $v0, 0x36($t0)
/* 06C8 */ slt    $at, $s0, $v0
.L6CC:
/* 06CC */ bnez   $at, .L484
/* 06D0 */ addiu  $t1, $t1, 0x18
.L6D4:
/* 06D4 */ lw     $ra, 0x2C($sp)
.L6D8:
/* 06D8 */ lw     $s0, 0x24($sp)
/* 06DC */ addiu  $sp, $sp, 0x80
/* 06E0 */ jr     $ra
/* 06E4 */ nop

# export 2
glabel WallAnimator_update
/* 06E8 */ sw     $a0, 0x0($sp)
/* 06EC */ jr     $ra
/* 06F0 */ nop

# export 3
glabel WallAnimator_print
/* 06F4 */ lui    $gp, 0x0
/* 06F8 */ ori    $gp, $gp, 0x0
/* 06FC */ nop
/* 0700 */ addiu  $sp, $sp, -0x28
/* 0704 */ sw     $ra, 0x24($sp)
/* 0708 */ sw     $gp, 0x20($sp)
/* 070C */ lb     $t6, 0x3F($sp)
/* 0710 */ lw     $t7, 0x38($sp)
/* 0714 */ lui    $at, 0x3F80
/* 0718 */ beql   $t6, $zero, .L73C
/* 071C */ lw     $ra, 0x24($sp)
/* 0720 */ lw     $t9, GOT_objDrawModel($gp)
/* 0724 */ mtc1   $at, $f18
/* 0728 */ sw     $t7, 0x10($sp)
/* 072C */ jalr   $t9
/* 0730 */ swc1   $f18, 0x14($sp)
/* 0734 */ lw     $gp, 0x20($sp)
/* 0738 */ lw     $ra, 0x24($sp)
.L73C:
/* 073C */ addiu  $sp, $sp, 0x28
/* 0740 */ jr     $ra
/* 0744 */ nop

# export 4
glabel WallAnimator_free
/* 0748 */ lui    $gp, 0x0
/* 074C */ ori    $gp, $gp, 0x0
/* 0750 */ nop
/* 0754 */ addiu  $sp, $sp, -0x20
/* 0758 */ sw     $ra, 0x1C($sp)
/* 075C */ sw     $gp, 0x18($sp)
/* 0760 */ sw     $a0, 0x20($sp)
/* 0764 */ sw     $a1, 0x24($sp)
/* 0768 */ lw     $t6, 0x20($sp)
/* 076C */ lw     $v0, 0xB8($t6)
/* 0770 */ lw     $a1, 0x10($v0)
/* 0774 */ beqz   $a1, .L790
/* 0778 */ nop
/* 077C */ lw     $t9, GOT_mmFree($gp)
/* 0780 */ or     $a0, $a1, $zero
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ lw     $gp, 0x18($sp)
.L790:
/* 0790 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0794 */ lw     $a0, 0x20($sp)
/* 0798 */ addiu  $a1, $zero, 0x33
/* 079C */ jalr   $t9
/* 07A0 */ nop
/* 07A4 */ lw     $gp, 0x18($sp)
/* 07A8 */ lw     $a0, 0x20($sp)
/* 07AC */ addiu  $a1, $zero, 0x25
/* 07B0 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ lw     $gp, 0x18($sp)
/* 07C0 */ lw     $ra, 0x1C($sp)
/* 07C4 */ addiu  $sp, $sp, 0x20
/* 07C8 */ jr     $ra
/* 07CC */ nop

# export 5
glabel WallAnimator_getModelFlags
/* 07D0 */ sw     $a0, 0x0($sp)
/* 07D4 */ or     $v0, $zero, $zero
/* 07D8 */ jr     $ra
/* 07DC */ nop

# export 6
glabel WallAnimator_getStateSize
/* 07E0 */ sw     $a0, 0x0($sp)
/* 07E4 */ sw     $a1, 0x4($sp)
/* 07E8 */ addiu  $v0, $zero, 0x34
/* 07EC */ jr     $ra
/* 07F0 */ nop

# finds the nearest vertex and stores the weight of the others around it
glabel WallAnimator_measure
/* 07F4 */ lui    $gp, 0x0
/* 07F8 */ ori    $gp, $gp, 0x0
/* 07FC */ nop
/* 0800 */ addiu  $sp, $sp, -0x70
/* 0804 */ sw     $ra, 0x2C($sp)
/* 0808 */ sw     $gp, 0x28($sp)
/* 080C */ sdc1   $f22, 0x20($sp)
/* 0810 */ sdc1   $f20, 0x18($sp)
/* 0814 */ or     $a3, $a1, $zero
/* 0818 */ lw     $t9, GOT_trackFindBlock($gp)
/* 081C */ lwc1   $f12, 0xC($a0)
/* 0820 */ lwc1   $f14, 0x10($a0)
/* 0824 */ lw     $a2, 0x14($a0)
/* 0828 */ sw     $a3, 0x74($sp)
/* 082C */ jalr   $t9
/* 0830 */ sw     $a0, 0x70($sp)
/* 0834 */ lw     $gp, 0x28($sp)
/* 0838 */ or     $a0, $v0, $zero
/* 083C */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0840 */ jalr   $t9
/* 0844 */ nop
/* 0848 */ lw     $gp, 0x28($sp)
/* 084C */ beqz   $v0, .LB40
/* 0850 */ lw     $a3, 0x74($sp)
/* 0854 */ lh     $t6, 0x30($v0)
/* 0858 */ lui    $at, 0x4420
/* 085C */ lw     $t8, 0x70($sp)
/* 0860 */ andi   $t7, $t6, 0x8
/* 0864 */ beql   $t7, $zero, .LB44
/* 0868 */ lw     $ra, 0x2C($sp)
/* 086C */ mtc1   $at, $f20
/* 0870 */ lw     $at, GOT_D_80092A70($gp)
/* 0874 */ lwc1   $f4, 0xC($t8)
/* 0878 */ lw     $t9, GOT_func_8001647C($gp)
/* 087C */ lwc1   $f6, 0x0($at)
/* 0880 */ sw     $v0, 0x34($sp)
/* 0884 */ sw     $a3, 0x74($sp)
/* 0888 */ sub.s  $f8, $f4, $f6
/* 088C */ jalr   $t9
/* 0890 */ div.s  $f12, $f8, $f20
/* 0894 */ lw     $gp, 0x28($sp)
/* 0898 */ lw     $t9, 0x70($sp)
/* 089C */ sw     $v0, 0x40($sp)
/* 08A0 */ lw     $at, GOT_D_80092A74($gp)
/* 08A4 */ lwc1   $f10, 0x14($t9)
/* 08A8 */ lw     $t9, GOT_func_8001647C($gp)
/* 08AC */ lwc1   $f4, 0x0($at)
/* 08B0 */ sub.s  $f6, $f10, $f4
/* 08B4 */ jalr   $t9
/* 08B8 */ div.s  $f12, $f6, $f20
/* 08BC */ lw     $t4, 0x40($sp)
/* 08C0 */ lw     $gp, 0x28($sp)
/* 08C4 */ lw     $t5, 0x70($sp)
/* 08C8 */ mtc1   $t4, $f8
/* 08CC */ lw     $at, GOT_D_80092A70($gp)
/* 08D0 */ lw     $t1, 0x34($sp)
/* 08D4 */ cvt.s.w $f10, $f8
/* 08D8 */ lwc1   $f6, 0x0($at)
/* 08DC */ lw     $at, GOT_D_80092A74($gp)
/* 08E0 */ lh     $a0, 0x36($t1)
/* 08E4 */ lw     $v1, 0xC($t1)
/* 08E8 */ lw     $a3, 0x74($sp)
/* 08EC */ mul.s  $f4, $f10, $f20
/* 08F0 */ lwc1   $f10, 0xC($t5)
/* 08F4 */ sll    $t3, $a0, 2
/* 08F8 */ subu   $t3, $t3, $a0
/* 08FC */ or     $t2, $zero, $zero
/* 0900 */ addiu  $a1, $zero, -0x1
/* 0904 */ sll    $t3, $t3, 3
/* 0908 */ add.s  $f8, $f4, $f6
/* 090C */ mtc1   $v0, $f4
/* 0910 */ or     $a2, $zero, $zero
/* 0914 */ or     $t0, $v1, $zero
/* 0918 */ cvt.s.w $f6, $f4
/* 091C */ sub.s  $f16, $f10, $f8
/* 0920 */ mul.s  $f10, $f6, $f20
/* 0924 */ lwc1   $f8, 0x0($at)
/* 0928 */ lw     $at, GOT_ro($gp)
/* 092C */ lwc1   $f6, 0x14($t5)
/* 0930 */ lwc1   $f14, %lo(ro_4)($at)
/* 0934 */ add.s  $f4, $f10, $f8
/* 0938 */ blez   $a0, .L9DC
/* 093C */ sub.s  $f18, $f6, $f4
/* 0940 */ lbu    $t2, 0x2D($a3)
.L944:
/* 0944 */ lbu    $t6, 0x14($t0)
/* 0948 */ addiu  $a2, $a2, 0x18
/* 094C */ bnel   $t2, $t6, .L9D0
/* 0950 */ slt    $at, $a2, $t3
/* 0954 */ lh     $v1, 0x4($t0)
/* 0958 */ lh     $a0, 0x1C($t0)
/* 095C */ slt    $at, $v1, $a0
/* 0960 */ beql   $at, $zero, .L9D0
/* 0964 */ slt    $at, $a2, $t3
/* 0968 */ lw     $t7, 0x4($t1)
/* 096C */ sll    $t8, $v1, 4
/* 0970 */ addu   $v0, $t7, $t8
.L974:
/* 0974 */ lh     $t9, 0x0($v0)
/* 0978 */ lh     $t4, 0x4($v0)
/* 097C */ mtc1   $t9, $f10
/* 0980 */ mtc1   $t4, $f8
/* 0984 */ cvt.s.w $f0, $f10
/* 0988 */ cvt.s.w $f2, $f8
/* 098C */ sub.s  $f0, $f0, $f16
/* 0990 */ sub.s  $f2, $f2, $f18
/* 0994 */ mul.s  $f6, $f0, $f0
/* 0998 */ nop
/* 099C */ mul.s  $f4, $f2, $f2
/* 09A0 */ add.s  $f12, $f6, $f4
/* 09A4 */ c.lt.s $f12, $f14
/* 09A8 */ nop
/* 09AC */ bc1f   .L9BC
/* 09B0 */ nop
/* 09B4 */ mov.s  $f14, $f12
/* 09B8 */ or     $a1, $v1, $zero
.L9BC:
/* 09BC */ addiu  $v1, $v1, 0x1
/* 09C0 */ slt    $at, $v1, $a0
/* 09C4 */ bnez   $at, .L974
/* 09C8 */ addiu  $v0, $v0, 0x10
/* 09CC */ slt    $at, $a2, $t3
.L9D0:
/* 09D0 */ bnez   $at, .L944
/* 09D4 */ addiu  $t0, $t0, 0x18
/* 09D8 */ or     $t2, $zero, $zero
.L9DC:
/* 09DC */ lw     $t5, 0x4($t1)
/* 09E0 */ sll    $v0, $a1, 4
/* 09E4 */ or     $a2, $zero, $zero
/* 09E8 */ addu   $t6, $t5, $v0
/* 09EC */ lh     $t7, 0x0($t6)
/* 09F0 */ lui    $at, 0x3F80
/* 09F4 */ mtc1   $t7, $f10
/* 09F8 */ nop
/* 09FC */ cvt.s.w $f8, $f10
/* 0A00 */ swc1   $f8, 0x14($a3)
/* 0A04 */ lw     $t8, 0x4($t1)
/* 0A08 */ addu   $t9, $t8, $v0
/* 0A0C */ lh     $t4, 0x2($t9)
/* 0A10 */ mtc1   $t4, $f6
/* 0A14 */ nop
/* 0A18 */ cvt.s.w $f4, $f6
/* 0A1C */ swc1   $f4, 0x18($a3)
/* 0A20 */ lw     $t5, 0x4($t1)
/* 0A24 */ addu   $t6, $t5, $v0
/* 0A28 */ lh     $t7, 0x4($t6)
/* 0A2C */ mtc1   $t7, $f10
/* 0A30 */ nop
/* 0A34 */ cvt.s.w $f8, $f10
/* 0A38 */ swc1   $f8, 0x1C($a3)
/* 0A3C */ lh     $a0, 0x36($t1)
/* 0A40 */ lw     $v1, 0xC($t1)
/* 0A44 */ blezl  $a0, .LB44
/* 0A48 */ lw     $ra, 0x2C($sp)
/* 0A4C */ mtc1   $at, $f22
/* 0A50 */ or     $t0, $v1, $zero
.LA54:
/* 0A54 */ lbu    $t8, 0x2D($a3)
/* 0A58 */ lbu    $t9, 0x14($t0)
/* 0A5C */ addiu  $t2, $t2, 0x1
/* 0A60 */ bnel   $t8, $t9, .LB38
/* 0A64 */ slt    $at, $t2, $a0
/* 0A68 */ lh     $v1, 0x4($t0)
/* 0A6C */ lh     $t4, 0x1C($t0)
/* 0A70 */ sll    $a1, $a2, 2
/* 0A74 */ slt    $at, $v1, $t4
/* 0A78 */ beql   $at, $zero, .LB38
/* 0A7C */ slt    $at, $t2, $a0
/* 0A80 */ sll    $a0, $v1, 4
/* 0A84 */ lw     $t5, 0x4($t1)
.LA88:
/* 0A88 */ lwc1   $f8, 0x14($a3)
/* 0A8C */ lwc1   $f16, 0x24($a3)
/* 0A90 */ addu   $v0, $t5, $a0
/* 0A94 */ lh     $t6, 0x0($v0)
/* 0A98 */ lh     $t7, 0x2($v0)
/* 0A9C */ lh     $t8, 0x4($v0)
/* 0AA0 */ mtc1   $t6, $f6
/* 0AA4 */ mtc1   $t7, $f4
/* 0AA8 */ mtc1   $t8, $f10
/* 0AAC */ cvt.s.w $f0, $f6
/* 0AB0 */ lwc1   $f6, 0x18($a3)
/* 0AB4 */ cvt.s.w $f14, $f4
/* 0AB8 */ lwc1   $f4, 0x1C($a3)
/* 0ABC */ sub.s  $f0, $f0, $f8
/* 0AC0 */ cvt.s.w $f2, $f10
/* 0AC4 */ mul.s  $f10, $f0, $f0
/* 0AC8 */ sub.s  $f14, $f14, $f6
/* 0ACC */ sub.s  $f2, $f2, $f4
/* 0AD0 */ mul.s  $f8, $f14, $f14
/* 0AD4 */ add.s  $f6, $f10, $f8
/* 0AD8 */ mul.s  $f4, $f2, $f2
/* 0ADC */ add.s  $f18, $f6, $f4
/* 0AE0 */ mul.s  $f20, $f16, $f16
/* 0AE4 */ div.s  $f12, $f18, $f20
/* 0AE8 */ c.lt.s $f22, $f12
/* 0AEC */ nop
/* 0AF0 */ bc1f   .LAFC
/* 0AF4 */ nop
/* 0AF8 */ mov.s  $f12, $f22
.LAFC:
/* 0AFC */ mul.s  $f12, $f12, $f12
/* 0B00 */ lw     $t9, 0x10($a3)
/* 0B04 */ addiu  $v1, $v1, 0x1
/* 0B08 */ addiu  $a0, $a0, 0x10
/* 0B0C */ addu   $t4, $t9, $a1
/* 0B10 */ addiu  $a1, $a1, 0x4
/* 0B14 */ addiu  $a2, $a2, 0x1
/* 0B18 */ sub.s  $f12, $f22, $f12
/* 0B1C */ swc1   $f12, 0x0($t4)
/* 0B20 */ lh     $t5, 0x1C($t0)
/* 0B24 */ slt    $at, $v1, $t5
/* 0B28 */ bnel   $at, $zero, .LA88
/* 0B2C */ lw     $t5, 0x4($t1)
/* 0B30 */ lh     $a0, 0x36($t1)
/* 0B34 */ slt    $at, $t2, $a0
.LB38:
/* 0B38 */ bnez   $at, .LA54
/* 0B3C */ addiu  $t0, $t0, 0x18
.LB40:
/* 0B40 */ lw     $ra, 0x2C($sp)
.LB44:
/* 0B44 */ ldc1   $f20, 0x18($sp)
/* 0B48 */ ldc1   $f22, 0x20($sp)
/* 0B4C */ jr     $ra
/* 0B50 */ addiu  $sp, $sp, 0x70

# digger in reach: 60 of 3000 further, returns the part done
# export 7
glabel WallAnimator_dig
/* 0B54 */ lui    $gp, 0x0
/* 0B58 */ ori    $gp, $gp, 0x0
/* 0B5C */ nop
/* 0B60 */ lwc1   $f4, 0x10($a1)
/* 0B64 */ lwc1   $f6, 0x10($a0)
/* 0B68 */ lui    $at, 0xC1A0
/* 0B6C */ mtc1   $at, $f8
/* 0B70 */ sub.s  $f0, $f4, $f6
/* 0B74 */ lw     $v0, 0xB8($a0)
/* 0B78 */ lui    $at, 0x41A0
/* 0B7C */ c.lt.s $f0, $f8
/* 0B80 */ nop
/* 0B84 */ bc1tl  .LBA8
/* 0B88 */ mtc1   $zero, $f0
/* 0B8C */ mtc1   $at, $f10
/* 0B90 */ nop
/* 0B94 */ c.lt.s $f10, $f0
/* 0B98 */ nop
/* 0B9C */ bc1fl  .LBB4
/* 0BA0 */ lwc1   $f16, 0xC($a1)
/* 0BA4 */ mtc1   $zero, $f0
.LBA8:
/* 0BA8 */ jr     $ra
/* 0BAC */ nop
/* 0BB0 */ lwc1   $f16, 0xC($a1)
.LBB4:
/* 0BB4 */ lwc1   $f18, 0xC($a0)
/* 0BB8 */ lwc1   $f4, 0x14($a1)
/* 0BBC */ lwc1   $f6, 0x14($a0)
/* 0BC0 */ sub.s  $f0, $f16, $f18
/* 0BC4 */ lw     $at, GOT_ro($gp)
/* 0BC8 */ sub.s  $f2, $f4, $f6
/* 0BCC */ mul.s  $f10, $f0, $f0
/* 0BD0 */ lwc1   $f8, %lo(ro_8)($at)
/* 0BD4 */ mul.s  $f16, $f2, $f2
/* 0BD8 */ add.s  $f18, $f10, $f16
/* 0BDC */ c.lt.s $f8, $f18
/* 0BE0 */ nop
/* 0BE4 */ bc1fl  .LBFC
/* 0BE8 */ lw     $t6, 0x20($v0)
/* 0BEC */ mtc1   $zero, $f0
/* 0BF0 */ jr     $ra
/* 0BF4 */ nop
/* 0BF8 */ lw     $t6, 0x20($v0)
.LBFC:
/* 0BFC */ lw     $at, GOT_ro($gp)
/* 0C00 */ addiu  $t8, $t6, 0x3C
/* 0C04 */ mtc1   $t8, $f4
/* 0C08 */ sw     $t8, 0x20($v0)
/* 0C0C */ lwc1   $f10, %lo(ro_C)($at)
/* 0C10 */ cvt.s.w $f6, $f4
/* 0C14 */ div.s  $f0, $f6, $f10
/* 0C18 */ jr     $ra
/* 0C1C */ nop

# is the wall dug through (3000)?
# export 8
glabel WallAnimator_isDug
/* 0C20 */ lw     $v1, 0xB8($a0)
/* 0C24 */ lw     $v0, 0x20($v1)
/* 0C28 */ slti   $t6, $v0, 0xBB8
/* 0C2C */ xori   $t6, $t6, 0x1
/* 0C30 */ andi   $v0, $t6, 0xFF
/* 0C34 */ jr     $ra
/* 0C38 */ nop

# returns a byte from the placement
# export 9
glabel WallAnimator_getType
/* 0C3C */ lw     $v1, 0xB8($a0)
/* 0C40 */ lbu    $v0, 0x2E($v1)
/* 0C44 */ jr     $ra
/* 0C48 */ nop
/* 0C4C */ nop

dll_rodata
ro_0:
    .word 0x7F7FFFFF  # 3.40282e+38f
ro_4:
    .word 0x461C4000  # 10000f
ro_8:
    .word 0x451C4000  # 2500f
ro_C:
    .word 0x453B8000  # 3000f
