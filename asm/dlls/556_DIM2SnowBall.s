# DLL 556 (id 0x815B): DIM2SnowBall (objects: DIM2SnowBall)
# text 0x8F0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM2SnowBall_ctor
dll_dtor   DIM2SnowBall_dtor
dll_export DIM2SnowBall_setup  # 0
dll_export DIM2SnowBall_control  # 1
dll_export DIM2SnowBall_update  # 2
dll_export DIM2SnowBall_print  # 3
dll_export DIM2SnowBall_free  # 4
dll_export DIM2SnowBall_getModelFlags  # 5
dll_export DIM2SnowBall_getStateSize  # 6
dll_header_end

dll_got
got_import objFindByPlacementId, 0x10
got_import D_8008C950, 0x14
got_import curveEvalHermite, 0x18
got_import curveCoefHermite, 0x1C
got_import curveMoveInit, 0x20
got_import gDLL_amsfx, 0x24
got_import gDLL_partfx, 0x28
got_import objFreeObject, 0x2C
got_import D_8008C958, 0x30
got_import objMove, 0x34
got_import hitLinesMove, 0x38
got_import curveMoveAdvance, 0x3C
got_import arctan2f, 0x40
got_import D_8008C960, 0x44
got_import bitTableGet, 0x48
got_import hitTrackGetHeights, 0x4C
got_import objGetPlayer, 0x50
got_import vec3fDistance, 0x54
got_import objSetNextTint, 0x58
got_import objDrawModel, 0x5C
got_import objGetList, 0x60
dll_gp_relocs
    .word DIM2SnowBall_setup
    .word DIM2SnowBall_control
    .word DIM2SnowBall_print
    .word DIM2SnowBall_findLavaControl
dll_data_relocs
dll_got_end

dll_text

glabel DIM2SnowBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2SnowBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2SnowBall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lw     $v1, 0xB8($a2)
/* 0040 */ lw     $t6, 0x14($a1)
/* 0044 */ addiu  $t9, $zero, -0x1
/* 0048 */ lbu    $t7, 0xB0($v1)
/* 004C */ sw     $t6, 0xA0($v1)
/* 0050 */ ori    $t8, $t7, 0x4
/* 0054 */ sb     $t8, 0xB0($v1)
/* 0058 */ lb     $t0, 0x18($a1)
/* 005C */ sw     $t9, 0x14($a1)
/* 0060 */ lw     $v0, 0x64($a2)
/* 0064 */ sll    $t1, $t0, 8
/* 0068 */ sh     $t1, 0x0($a2)
/* 006C */ beqz   $v0, .L9C
/* 0070 */ sb     $zero, 0x36($a2)
/* 0074 */ lw     $t2, 0x30($v0)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ ori    $t3, $t2, 0xA10
/* 0080 */ sw     $t3, 0x30($v0)
/* 0084 */ lw     $t4, 0x50($a2)
/* 0088 */ lwc1   $f6, %lo(ro_0)($at)
/* 008C */ lw     $t5, 0x64($a2)
/* 0090 */ lwc1   $f4, 0x0($t4)
/* 0094 */ mul.s  $f8, $f4, $f6
/* 0098 */ swc1   $f8, 0x2C($t5)
.L9C:
/* 009C */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 00A0 */ lw     $a0, 0xA0($v1)
/* 00A4 */ sw     $a2, 0x28($sp)
/* 00A8 */ jalr   $t9
/* 00AC */ sw     $v1, 0x24($sp)
/* 00B0 */ lw     $v1, 0x24($sp)
/* 00B4 */ lw     $a2, 0x28($sp)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ sw     $v0, 0x9C($v1)
/* 00C0 */ lhu    $t6, 0xB0($a2)
/* 00C4 */ ori    $t7, $t6, 0x2000
/* 00C8 */ sh     $t7, 0xB0($a2)
/* 00CC */ lw     $ra, 0x1C($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIM2SnowBall_control
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x88
/* 00E8 */ sw     $s0, 0x30($sp)
/* 00EC */ or     $s0, $a0, $zero
/* 00F0 */ sw     $ra, 0x3C($sp)
/* 00F4 */ sw     $gp, 0x38($sp)
/* 00F8 */ sw     $s1, 0x34($sp)
/* 00FC */ lw     $s1, 0xB8($s0)
/* 0100 */ lbu    $v1, 0xB0($s1)
/* 0104 */ andi   $t6, $v1, 0x4
/* 0108 */ beqz   $t6, .L148
/* 010C */ andi   $t1, $v1, 0x8
/* 0110 */ lw     $t8, GOT_D_8008C950($gp)
/* 0114 */ lbu    $t7, 0x36($s0)
/* 0118 */ andi   $t0, $v1, 0xFFFB
/* 011C */ lbu    $t8, 0x0($t8)
/* 0120 */ sll    $t9, $t8, 1
/* 0124 */ addu   $v0, $t7, $t9
/* 0128 */ slti   $at, $v0, 0x100
/* 012C */ bnel   $at, $zero, .L140
/* 0130 */ sb     $v0, 0x36($s0)
/* 0134 */ addiu  $v0, $zero, 0xFF
/* 0138 */ sb     $t0, 0xB0($s1)
/* 013C */ sb     $v0, 0x36($s0)
.L140:
/* 0140 */ b      .L180
/* 0144 */ lbu    $v1, 0xB0($s1)
.L148:
/* 0148 */ beql   $t1, $zero, .L184
/* 014C */ andi   $t6, $v1, 0x1
/* 0150 */ lw     $t3, GOT_D_8008C950($gp)
/* 0154 */ lbu    $t2, 0x36($s0)
/* 0158 */ andi   $t5, $v1, 0xFFF7
/* 015C */ lbu    $t3, 0x0($t3)
/* 0160 */ sll    $t4, $t3, 1
/* 0164 */ subu   $v0, $t2, $t4
/* 0168 */ bgezl  $v0, .L17C
/* 016C */ sb     $v0, 0x36($s0)
/* 0170 */ or     $v0, $zero, $zero
/* 0174 */ sb     $t5, 0xB0($s1)
/* 0178 */ sb     $v0, 0x36($s0)
.L17C:
/* 017C */ lbu    $v1, 0xB0($s1)
.L180:
/* 0180 */ andi   $t6, $v1, 0x1
.L184:
/* 0184 */ bnel   $t6, $zero, .L1FC
/* 0188 */ andi   $t4, $v1, 0x2
/* 018C */ lw     $a0, 0x9C($s1)
/* 0190 */ addiu  $t8, $s1, 0xAC
/* 0194 */ sw     $t8, 0x10($sp)
/* 0198 */ lw     $t7, 0x68($a0)
/* 019C */ addiu  $a1, $s1, 0x84
/* 01A0 */ addiu  $a2, $s1, 0x88
/* 01A4 */ lw     $t9, 0x0($t7)
/* 01A8 */ addiu  $a3, $s1, 0x8C
/* 01AC */ lw     $t9, 0x20($t9)
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x38($sp)
/* 01BC */ sw     $v0, 0x90($s1)
/* 01C0 */ sw     $zero, 0x80($s1)
/* 01C4 */ lw     $t0, GOT_curveEvalHermite($gp)
/* 01C8 */ lw     $t1, GOT_curveCoefHermite($gp)
/* 01CC */ or     $a0, $s1, $zero
/* 01D0 */ sw     $t0, 0x94($s1)
/* 01D4 */ sw     $t1, 0x98($s1)
/* 01D8 */ lw     $t9, GOT_curveMoveInit($gp)
/* 01DC */ jalr   $t9
/* 01E0 */ nop
/* 01E4 */ lbu    $t3, 0xB0($s1)
/* 01E8 */ lw     $gp, 0x38($sp)
/* 01EC */ ori    $t2, $t3, 0x1
/* 01F0 */ sb     $t2, 0xB0($s1)
/* 01F4 */ andi   $v1, $t2, 0xFF
/* 01F8 */ andi   $t4, $v1, 0x2
.L1FC:
/* 01FC */ beqz   $t4, .L4A4
/* 0200 */ nop
/* 0204 */ lwc1   $f4, 0x10($s0)
/* 0208 */ lwc1   $f6, 0xA8($s1)
/* 020C */ c.lt.s $f4, $f6
/* 0210 */ nop
/* 0214 */ bc1f   .L3A4
/* 0218 */ nop
/* 021C */ lw     $at, GOT_ro($gp)
/* 0220 */ lwc1   $f8, 0x24($s0)
/* 0224 */ lwc1   $f18, 0x2C($s0)
/* 0228 */ lwc1   $f0, %lo(ro_4)($at)
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ mul.s  $f10, $f8, $f0
/* 0234 */ swc1   $f10, 0x24($s0)
/* 0238 */ mul.s  $f4, $f18, $f0
/* 023C */ lwc1   $f16, %lo(ro_8)($at)
/* 0240 */ swc1   $f16, 0x28($s0)
/* 0244 */ swc1   $f4, 0x2C($s0)
/* 0248 */ lbu    $t5, 0xB0($s1)
/* 024C */ andi   $t6, $t5, 0x10
/* 0250 */ bnel   $t6, $zero, .L2F0
/* 0254 */ lwc1   $f18, 0xC($s0)
/* 0258 */ lw     $at, GOT_ro($gp)
/* 025C */ lwc1   $f6, 0x24($s0)
/* 0260 */ lwc1   $f10, 0x2C($s0)
/* 0264 */ lwc1   $f0, %lo(ro_C)($at)
/* 0268 */ lw     $t9, GOT_text($gp)
/* 026C */ mul.s  $f8, $f6, $f0
/* 0270 */ addiu  $t9, $t9, %lo(DIM2SnowBall_findLavaControl)
/* 0274 */ mul.s  $f16, $f10, $f0
/* 0278 */ swc1   $f8, 0x24($s0)
/* 027C */ swc1   $f16, 0x2C($s0)
/* 0280 */ lbu    $t8, 0xB0($s1)
/* 0284 */ ori    $t7, $t8, 0x18
/* 0288 */ jalr   $t9
/* 028C */ sb     $t7, 0xB0($s1)
/* 0290 */ lw     $gp, 0x38($sp)
/* 0294 */ beqz   $v0, .L2B4
/* 0298 */ or     $a0, $v0, $zero
/* 029C */ lw     $t9, 0x68($v0)
/* 02A0 */ lw     $t0, 0x0($t9)
/* 02A4 */ lw     $t9, 0x20($t0)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x38($sp)
.L2B4:
/* 02B4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 02B8 */ sw     $zero, 0x10($sp)
/* 02BC */ sw     $zero, 0x14($sp)
/* 02C0 */ lw     $t1, 0x0($t1)
/* 02C4 */ sw     $zero, 0x18($sp)
/* 02C8 */ or     $a0, $s0, $zero
/* 02CC */ lw     $t3, 0x0($t1)
/* 02D0 */ addiu  $a1, $zero, 0x3E0
/* 02D4 */ addiu  $a2, $zero, 0x7F
/* 02D8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02DC */ or     $a3, $zero, $zero
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lw     $gp, 0x38($sp)
/* 02EC */ lwc1   $f18, 0xC($s0)
.L2F0:
/* 02F0 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 02F4 */ addiu  $t2, $zero, -0x1
/* 02F8 */ swc1   $f18, 0x60($sp)
/* 02FC */ lwc1   $f4, 0x10($s0)
/* 0300 */ lw     $t4, 0x0($t4)
/* 0304 */ or     $a0, $s0, $zero
/* 0308 */ swc1   $f4, 0x64($sp)
/* 030C */ lwc1   $f6, 0x14($s0)
/* 0310 */ sw     $zero, 0x14($sp)
/* 0314 */ sw     $t2, 0x10($sp)
/* 0318 */ swc1   $f6, 0x68($sp)
/* 031C */ lw     $t5, 0x0($t4)
/* 0320 */ addiu  $a1, $zero, 0x206
/* 0324 */ addiu  $a2, $sp, 0x54
/* 0328 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 032C */ addiu  $a3, $zero, 0x4
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lbu    $t6, 0x36($s0)
/* 033C */ lw     $gp, 0x38($sp)
/* 0340 */ bnez   $t6, .L35C
/* 0344 */ nop
/* 0348 */ lw     $t9, GOT_objFreeObject($gp)
/* 034C */ or     $a0, $s0, $zero
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x38($sp)
.L35C:
/* 035C */ lw     $v0, GOT_D_8008C958($gp)
/* 0360 */ lwc1   $f8, 0x24($s0)
/* 0364 */ lwc1   $f16, 0x28($s0)
/* 0368 */ lwc1   $f0, 0x0($v0)
/* 036C */ lwc1   $f4, 0x2C($s0)
/* 0370 */ lw     $t9, GOT_objMove($gp)
/* 0374 */ mul.s  $f10, $f8, $f0
/* 0378 */ or     $a0, $s0, $zero
/* 037C */ mul.s  $f18, $f16, $f0
/* 0380 */ nop
/* 0384 */ mul.s  $f6, $f4, $f0
/* 0388 */ mfc1   $a1, $f10
/* 038C */ mfc1   $a2, $f18
/* 0390 */ mfc1   $a3, $f6
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ b      .L684
/* 03A0 */ lw     $gp, 0x38($sp)
.L3A4:
/* 03A4 */ lw     $at, GOT_ro($gp)
/* 03A8 */ lwc1   $f8, 0x24($s0)
/* 03AC */ lw     $v0, GOT_D_8008C958($gp)
/* 03B0 */ lwc1   $f2, %lo(ro_10)($at)
/* 03B4 */ lw     $at, GOT_ro($gp)
/* 03B8 */ lwc1   $f6, 0x28($s0)
/* 03BC */ mul.s  $f10, $f8, $f2
/* 03C0 */ or     $a0, $s0, $zero
/* 03C4 */ swc1   $f10, 0x24($s0)
/* 03C8 */ lwc1   $f18, 0x0($v0)
/* 03CC */ lwc1   $f16, %lo(ro_14)($at)
/* 03D0 */ lwc1   $f10, 0x2C($s0)
/* 03D4 */ mul.s  $f4, $f16, $f18
/* 03D8 */ lwc1   $f18, 0x24($s0)
/* 03DC */ mul.s  $f16, $f10, $f2
/* 03E0 */ sub.s  $f8, $f6, $f4
/* 03E4 */ swc1   $f16, 0x2C($s0)
/* 03E8 */ lwc1   $f10, 0x2C($s0)
/* 03EC */ swc1   $f8, 0x28($s0)
/* 03F0 */ lwc1   $f0, 0x0($v0)
/* 03F4 */ lwc1   $f4, 0x28($s0)
/* 03F8 */ lw     $t9, GOT_objMove($gp)
/* 03FC */ mul.s  $f6, $f18, $f0
/* 0400 */ nop
/* 0404 */ mul.s  $f8, $f4, $f0
/* 0408 */ nop
/* 040C */ mul.s  $f16, $f10, $f0
/* 0410 */ mfc1   $a1, $f6
/* 0414 */ mfc1   $a2, $f8
/* 0418 */ mfc1   $a3, $f16
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x38($sp)
/* 0428 */ addiu  $t8, $zero, 0x8
/* 042C */ addiu  $t7, $zero, -0x1
/* 0430 */ lw     $t9, GOT_hitLinesMove($gp)
/* 0434 */ sw     $t7, 0x1C($sp)
/* 0438 */ sw     $t8, 0x18($sp)
/* 043C */ addiu  $a0, $s0, 0x80
/* 0440 */ addiu  $a1, $s0, 0xC
/* 0444 */ lui    $a2, 0x4210
/* 0448 */ or     $a3, $zero, $zero
/* 044C */ sw     $zero, 0x10($sp)
/* 0450 */ sw     $s0, 0x14($sp)
/* 0454 */ sw     $zero, 0x20($sp)
/* 0458 */ jalr   $t9
/* 045C */ sw     $zero, 0x24($sp)
/* 0460 */ beqz   $v0, .L684
/* 0464 */ lw     $gp, 0x38($sp)
/* 0468 */ lwc1   $f18, 0x24($s0)
/* 046C */ lwc1   $f4, 0x2C($s0)
/* 0470 */ lui    $at, 0x3F40
/* 0474 */ neg.s  $f6, $f18
/* 0478 */ mtc1   $at, $f0
/* 047C */ swc1   $f6, 0x24($s0)
/* 0480 */ lwc1   $f10, 0x24($s0)
/* 0484 */ neg.s  $f8, $f4
/* 0488 */ swc1   $f8, 0x2C($s0)
/* 048C */ mul.s  $f16, $f10, $f0
/* 0490 */ lwc1   $f18, 0x2C($s0)
/* 0494 */ mul.s  $f6, $f18, $f0
/* 0498 */ swc1   $f16, 0x24($s0)
/* 049C */ b      .L684
/* 04A0 */ swc1   $f6, 0x2C($s0)
.L4A4:
/* 04A4 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 04A8 */ lui    $a1, 0x4006
/* 04AC */ ori    $a1, $a1, 0x6666
/* 04B0 */ jalr   $t9
/* 04B4 */ or     $a0, $s1, $zero
/* 04B8 */ sw     $v0, 0x80($sp)
/* 04BC */ lwc1   $f4, 0x68($s1)
/* 04C0 */ lw     $gp, 0x38($sp)
/* 04C4 */ lui    $at, 0x41F0
/* 04C8 */ swc1   $f4, 0xC($s0)
/* 04CC */ lwc1   $f8, 0x6C($s1)
/* 04D0 */ mtc1   $at, $f10
/* 04D4 */ nop
/* 04D8 */ add.s  $f16, $f8, $f10
/* 04DC */ swc1   $f16, 0x10($s0)
/* 04E0 */ lwc1   $f18, 0x70($s1)
/* 04E4 */ swc1   $f18, 0x14($s0)
/* 04E8 */ lw     $t9, GOT_arctan2f($gp)
/* 04EC */ lwc1   $f14, 0x7C($s1)
/* 04F0 */ lwc1   $f12, 0x74($s1)
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ lw     $gp, 0x38($sp)
/* 0500 */ sh     $v0, 0x0($s0)
/* 0504 */ lh     $t0, 0x2($s0)
/* 0508 */ lw     $t1, GOT_D_8008C950($gp)
/* 050C */ lwc1   $f6, 0xC($s0)
/* 0510 */ lwc1   $f4, 0x80($s0)
/* 0514 */ lbu    $t1, 0x0($t1)
/* 0518 */ lw     $v1, GOT_D_8008C960($gp)
/* 051C */ sub.s  $f8, $f6, $f4
/* 0520 */ sll    $t3, $t1, 2
/* 0524 */ subu   $t3, $t3, $t1
/* 0528 */ sll    $t3, $t3, 3
/* 052C */ addu   $t3, $t3, $t1
/* 0530 */ sll    $t3, $t3, 5
/* 0534 */ addu   $t2, $t0, $t3
/* 0538 */ sh     $t2, 0x2($s0)
/* 053C */ lwc1   $f10, 0x0($v1)
/* 0540 */ mtc1   $zero, $f18
/* 0544 */ lwc1   $f4, 0x88($s0)
/* 0548 */ mul.s  $f16, $f8, $f10
/* 054C */ lwc1   $f6, 0x14($s0)
/* 0550 */ swc1   $f18, 0x28($s0)
/* 0554 */ sub.s  $f8, $f6, $f4
/* 0558 */ swc1   $f16, 0x24($s0)
/* 055C */ lwc1   $f10, 0x0($v1)
/* 0560 */ mul.s  $f16, $f8, $f10
/* 0564 */ swc1   $f16, 0x2C($s0)
/* 0568 */ lw     $t4, 0x80($sp)
/* 056C */ beql   $t4, $zero, .L58C
/* 0570 */ lw     $t9, 0x10($s1)
/* 0574 */ lw     $t9, GOT_objFreeObject($gp)
/* 0578 */ or     $a0, $s0, $zero
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x38($sp)
/* 0588 */ lw     $t9, 0x10($s1)
.L58C:
/* 058C */ lw     $t5, 0xAC($s1)
/* 0590 */ addiu  $at, $zero, 0x20
/* 0594 */ sra    $t6, $t9, 2
/* 0598 */ addu   $t8, $t5, $t6
/* 059C */ lbu    $t7, 0x0($t8)
/* 05A0 */ bnel   $t7, $at, .L688
/* 05A4 */ lbu    $t5, 0x36($s0)
/* 05A8 */ lw     $t9, GOT_bitTableGet($gp)
/* 05AC */ addiu  $a0, $zero, 0x288
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ beqz   $v0, .L684
/* 05BC */ lw     $gp, 0x38($sp)
/* 05C0 */ lbu    $t1, 0xB0($s1)
/* 05C4 */ addiu  $t3, $sp, 0x70
/* 05C8 */ or     $a0, $s0, $zero
/* 05CC */ ori    $t0, $t1, 0x2
/* 05D0 */ sb     $t0, 0xB0($s1)
/* 05D4 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 05D8 */ lw     $a3, 0x14($s0)
/* 05DC */ lw     $a2, 0x10($s0)
/* 05E0 */ lw     $a1, 0xC($s0)
/* 05E4 */ sw     $zero, 0x18($sp)
/* 05E8 */ sw     $zero, 0x14($sp)
/* 05EC */ jalr   $t9
/* 05F0 */ sw     $t3, 0x10($sp)
/* 05F4 */ lwc1   $f18, 0x10($s0)
/* 05F8 */ lw     $gp, 0x38($sp)
/* 05FC */ or     $v1, $v0, $zero
/* 0600 */ blez   $v0, .L660
/* 0604 */ swc1   $f18, 0xA8($s1)
/* 0608 */ addiu  $a2, $zero, 0x8
/* 060C */ addiu  $a1, $zero, 0x1A
/* 0610 */ lw     $t2, 0x70($sp)
.L614:
/* 0614 */ addiu  $v1, $v1, -0x1
/* 0618 */ sll    $t4, $v1, 2
/* 061C */ addu   $t9, $t2, $t4
/* 0620 */ lw     $v0, 0x0($t9)
/* 0624 */ lwc1   $f6, 0x10($s0)
/* 0628 */ lwc1   $f0, 0x0($v0)
/* 062C */ c.lt.s $f0, $f6
/* 0630 */ nop
/* 0634 */ bc1f   .L658
/* 0638 */ nop
/* 063C */ lb     $a0, 0x14($v0)
/* 0640 */ beql   $a1, $a0, .L654
/* 0644 */ swc1   $f0, 0xA8($s1)
/* 0648 */ bne    $a2, $a0, .L658
/* 064C */ nop
/* 0650 */ swc1   $f0, 0xA8($s1)
.L654:
/* 0654 */ or     $v1, $zero, $zero
.L658:
/* 0658 */ bgtzl  $v1, .L614
/* 065C */ lw     $t2, 0x70($sp)
.L660:
/* 0660 */ lui    $at, 0x3F40
/* 0664 */ mtc1   $at, $f0
/* 0668 */ lwc1   $f4, 0x24($s0)
/* 066C */ lwc1   $f10, 0x2C($s0)
/* 0670 */ mul.s  $f8, $f4, $f0
/* 0674 */ nop
/* 0678 */ mul.s  $f16, $f10, $f0
/* 067C */ swc1   $f8, 0x24($s0)
/* 0680 */ swc1   $f16, 0x2C($s0)
.L684:
/* 0684 */ lbu    $t5, 0x36($s0)
.L688:
/* 0688 */ addiu  $at, $zero, 0xFF
/* 068C */ bne    $t5, $at, .L6C4
/* 0690 */ nop
/* 0694 */ lw     $v0, 0x54($s0)
/* 0698 */ addiu  $v1, $zero, 0x10
/* 069C */ addiu  $t7, $zero, 0x4
/* 06A0 */ beqz   $v0, .L6C4
/* 06A4 */ addiu  $t1, $zero, 0x2
/* 06A8 */ lh     $t6, 0x58($v0)
/* 06AC */ sb     $t7, 0x5F($v0)
/* 06B0 */ sb     $t1, 0x60($v0)
/* 06B4 */ ori    $t8, $t6, 0x1
/* 06B8 */ sh     $t8, 0x58($v0)
/* 06BC */ sw     $v1, 0x40($v0)
/* 06C0 */ sw     $v1, 0x44($v0)
.L6C4:
/* 06C4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x38($sp)
/* 06D4 */ addiu  $a0, $s0, 0x18
/* 06D8 */ addiu  $a1, $v0, 0x18
/* 06DC */ lw     $t9, GOT_vec3fDistance($gp)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lui    $at, 0x43C8
/* 06EC */ mtc1   $at, $f18
/* 06F0 */ lw     $gp, 0x38($sp)
/* 06F4 */ c.lt.s $f0, $f18
/* 06F8 */ nop
/* 06FC */ bc1fl  .L768
/* 0700 */ lw     $ra, 0x3C($sp)
/* 0704 */ lw     $t3, GOT_D_8008C950($gp)
/* 0708 */ lb     $t0, 0xB1($s1)
/* 070C */ lbu    $t3, 0x0($t3)
/* 0710 */ subu   $t2, $t0, $t3
/* 0714 */ sb     $t2, 0xB1($s1)
/* 0718 */ lb     $t4, 0xB1($s1)
/* 071C */ bgtzl  $t4, .L768
/* 0720 */ lw     $ra, 0x3C($sp)
/* 0724 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0728 */ sw     $zero, 0x10($sp)
/* 072C */ sw     $zero, 0x14($sp)
/* 0730 */ lw     $t9, 0x0($t9)
/* 0734 */ sw     $zero, 0x18($sp)
/* 0738 */ or     $a0, $s0, $zero
/* 073C */ lw     $t5, 0x0($t9)
/* 0740 */ addiu  $a1, $zero, 0x111
/* 0744 */ addiu  $a2, $zero, 0x7F
/* 0748 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 074C */ or     $a3, $zero, $zero
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $gp, 0x38($sp)
/* 075C */ addiu  $t6, $zero, 0x78
/* 0760 */ sb     $t6, 0xB1($s1)
/* 0764 */ lw     $ra, 0x3C($sp)
.L768:
/* 0768 */ lw     $s0, 0x30($sp)
/* 076C */ lw     $s1, 0x34($sp)
/* 0770 */ jr     $ra
/* 0774 */ addiu  $sp, $sp, 0x88

# export 2
glabel DIM2SnowBall_update
/* 0778 */ sw     $a0, 0x0($sp)
/* 077C */ jr     $ra
/* 0780 */ nop

# export 3
glabel DIM2SnowBall_print
/* 0784 */ lui    $gp, 0x0
/* 0788 */ ori    $gp, $gp, 0x0
/* 078C */ nop
/* 0790 */ addiu  $sp, $sp, -0x28
/* 0794 */ sw     $ra, 0x24($sp)
/* 0798 */ sw     $gp, 0x20($sp)
/* 079C */ sw     $a0, 0x28($sp)
/* 07A0 */ sw     $a1, 0x2C($sp)
/* 07A4 */ sw     $a2, 0x30($sp)
/* 07A8 */ sw     $a3, 0x34($sp)
/* 07AC */ lb     $t6, 0x3F($sp)
/* 07B0 */ beql   $t6, $zero, .L804
/* 07B4 */ lw     $ra, 0x24($sp)
/* 07B8 */ lw     $t9, GOT_objSetNextTint($gp)
/* 07BC */ addiu  $a0, $zero, 0x23
/* 07C0 */ addiu  $a1, $zero, 0x17
/* 07C4 */ jalr   $t9
/* 07C8 */ addiu  $a2, $zero, 0x19
/* 07CC */ lw     $gp, 0x20($sp)
/* 07D0 */ lui    $at, 0x3F80
/* 07D4 */ mtc1   $at, $f4
/* 07D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 07DC */ lw     $t7, 0x38($sp)
/* 07E0 */ lw     $a0, 0x28($sp)
/* 07E4 */ lw     $a1, 0x2C($sp)
/* 07E8 */ lw     $a2, 0x30($sp)
/* 07EC */ lw     $a3, 0x34($sp)
/* 07F0 */ swc1   $f4, 0x14($sp)
/* 07F4 */ jalr   $t9
/* 07F8 */ sw     $t7, 0x10($sp)
/* 07FC */ lw     $gp, 0x20($sp)
/* 0800 */ lw     $ra, 0x24($sp)
.L804:
/* 0804 */ addiu  $sp, $sp, 0x28
/* 0808 */ jr     $ra
/* 080C */ nop

# export 4
glabel DIM2SnowBall_free
/* 0810 */ sw     $a0, 0x0($sp)
/* 0814 */ sw     $a1, 0x4($sp)
/* 0818 */ jr     $ra
/* 081C */ nop

# export 5
glabel DIM2SnowBall_getModelFlags
/* 0820 */ sw     $a0, 0x0($sp)
/* 0824 */ or     $v0, $zero, $zero
/* 0828 */ jr     $ra
/* 082C */ nop

# export 6
glabel DIM2SnowBall_getStateSize
/* 0830 */ sw     $a0, 0x0($sp)
/* 0834 */ sw     $a1, 0x4($sp)
/* 0838 */ addiu  $v0, $zero, 0xB4
/* 083C */ jr     $ra
/* 0840 */ nop

# walks the object list for id 0xD6, DIM2LavaControl
glabel DIM2SnowBall_findLavaControl
/* 0844 */ lui    $gp, 0x0
/* 0848 */ ori    $gp, $gp, 0x0
/* 084C */ nop
/* 0850 */ addiu  $sp, $sp, -0x38
/* 0854 */ sw     $ra, 0x1C($sp)
/* 0858 */ sw     $gp, 0x18($sp)
/* 085C */ lw     $t9, GOT_objGetList($gp)
/* 0860 */ addiu  $a0, $sp, 0x34
/* 0864 */ addiu  $a1, $sp, 0x30
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $a1, 0x34($sp)
/* 0874 */ lw     $t6, 0x30($sp)
/* 0878 */ lw     $gp, 0x18($sp)
/* 087C */ or     $a3, $v0, $zero
/* 0880 */ slt    $at, $a1, $t6
/* 0884 */ beqz   $at, .L8D0
/* 0888 */ sll    $a0, $a1, 2
/* 088C */ addu   $v1, $v0, $a0
/* 0890 */ addiu  $a2, $zero, 0xD6
.L894:
/* 0894 */ lw     $t7, 0x0($v1)
/* 0898 */ lw     $a1, 0x34($sp)
/* 089C */ lh     $t8, 0x46($t7)
/* 08A0 */ addiu  $a1, $a1, 0x1
/* 08A4 */ bnel   $a2, $t8, .L8BC
/* 08A8 */ lw     $t0, 0x30($sp)
/* 08AC */ addu   $t9, $a3, $a0
/* 08B0 */ b      .L8D4
/* 08B4 */ lw     $v0, 0x0($t9)
/* 08B8 */ lw     $t0, 0x30($sp)
.L8BC:
/* 08BC */ addiu  $a0, $a0, 0x4
/* 08C0 */ addiu  $v1, $v1, 0x4
/* 08C4 */ slt    $at, $a1, $t0
/* 08C8 */ bnez   $at, .L894
/* 08CC */ sw     $a1, 0x34($sp)
.L8D0:
/* 08D0 */ or     $v0, $zero, $zero
.L8D4:
/* 08D4 */ lw     $ra, 0x1C($sp)
/* 08D8 */ addiu  $sp, $sp, 0x38
/* 08DC */ jr     $ra
/* 08E0 */ nop
/* 08E4 */ nop
/* 08E8 */ nop
/* 08EC */ nop

dll_rodata
ro_0:
    .word 0x3F333333  # 0.7f
ro_4:
    .word 0x3F666666  # 0.9f
ro_8:
    .word 0xBDCCCCCD  # -0.1f
ro_C:
    .word 0x3D4CCCCD  # 0.05f
ro_10:
    .word 0x3F7AE148  # 0.98f
ro_14:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
