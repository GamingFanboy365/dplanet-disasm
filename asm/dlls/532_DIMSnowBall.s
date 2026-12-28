# DLL 532 (id 0x8143): DIMSnowBall (objects: DIMSnowBall)
# text 0x5C0, rodata 0x0, data 0x1890, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DIMSnowBall_ctor
dll_dtor   DIMSnowBall_dtor
dll_export DIMSnowBall_setup  # 0
dll_export DIMSnowBall_control  # 1
dll_export DIMSnowBall_update  # 2
dll_export DIMSnowBall_print  # 3
dll_export DIMSnowBall_free  # 4
dll_export DIMSnowBall_getModelFlags  # 5
dll_export DIMSnowBall_getStateSize  # 6
dll_header_end

dll_got
got_import objFindByPlacementId, 0x10
got_import objGetPlayer, 0x14
got_import objFreeObject, 0x18
got_import D_8008C950, 0x1C
got_import sqrtf, 0x20
got_import gDLL_amsfx, 0x24
got_import D_8008C960, 0x28
got_import objDrawModel, 0x2C
dll_gp_relocs
    .word DIMSnowBall_setup
    .word DIMSnowBall_control
    .word DIMSnowBall_print
dll_data_relocs
dll_got_end

dll_text

glabel DIMSnowBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMSnowBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMSnowBall_setup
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
/* 0044 */ addiu  $t7, $zero, -0x1
/* 0048 */ sw     $t6, 0x4($v1)
/* 004C */ sw     $t7, 0x14($a1)
/* 0050 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 0054 */ lw     $a0, 0x4($v1)
/* 0058 */ sw     $a2, 0x28($sp)
/* 005C */ jalr   $t9
/* 0060 */ sw     $v1, 0x24($sp)
/* 0064 */ lw     $v1, 0x24($sp)
/* 0068 */ lw     $a2, 0x28($sp)
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ sw     $v0, 0x0($v1)
/* 0074 */ lw     $a0, 0x54($a2)
/* 0078 */ beql   $a0, $zero, .L88
/* 007C */ lw     $v0, 0x64($a2)
/* 0080 */ sb     $zero, 0x5B($a0)
/* 0084 */ lw     $v0, 0x64($a2)
.L88:
/* 0088 */ beql   $v0, $zero, .LA0
/* 008C */ lhu    $t0, 0xB0($a2)
/* 0090 */ lw     $t8, 0x30($v0)
/* 0094 */ ori    $t9, $t8, 0x810
/* 0098 */ sw     $t9, 0x30($v0)
/* 009C */ lhu    $t0, 0xB0($a2)
.LA0:
/* 00A0 */ ori    $t1, $t0, 0x4000
/* 00A4 */ sh     $t1, 0xB0($a2)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ jr     $ra
/* 00B0 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIMSnowBall_control
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0xA0
/* 00C4 */ sw     $s0, 0x24($sp)
/* 00C8 */ or     $s0, $a0, $zero
/* 00CC */ sw     $ra, 0x2C($sp)
/* 00D0 */ sw     $gp, 0x28($sp)
/* 00D4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 00D8 */ lw     $t4, 0xB8($s0)
/* 00DC */ jalr   $t9
/* 00E0 */ sw     $t4, 0x90($sp)
/* 00E4 */ lw     $t4, 0x90($sp)
/* 00E8 */ lw     $gp, 0x28($sp)
/* 00EC */ or     $ra, $v0, $zero
/* 00F0 */ lw     $t6, 0x0($t4)
/* 00F4 */ bnel   $t6, $zero, .L118
/* 00F8 */ lw     $t7, 0x8($t4)
/* 00FC */ lw     $t9, GOT_objFreeObject($gp)
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ b      .L500
/* 0110 */ lw     $gp, 0x28($sp)
/* 0114 */ lw     $t7, 0x8($t4)
.L118:
/* 0118 */ lw     $v0, GOT_data($gp)
/* 011C */ lw     $t5, GOT_D_8008C950($gp)
/* 0120 */ sh     $t7, 0x7A($sp)
/* 0124 */ lh     $v0, %lo(data_1884)($v0)
/* 0128 */ lh     $t8, 0x7A($sp)
/* 012C */ lh     $a0, 0x7A($sp)
/* 0130 */ addiu  $v1, $v0, -0x1
/* 0134 */ slt    $at, $t8, $v1
/* 0138 */ bnez   $at, .L158
/* 013C */ lbu    $t5, 0x0($t5)
/* 0140 */ lw     $t9, GOT_objFreeObject($gp)
/* 0144 */ or     $a0, $s0, $zero
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ b      .L500
/* 0154 */ lw     $gp, 0x28($sp)
.L158:
/* 0158 */ addiu  $a1, $a0, -0x1
/* 015C */ sll    $t9, $a1, 16
/* 0160 */ sra    $t6, $t9, 16
/* 0164 */ bgez   $t6, .L170
/* 0168 */ sh     $t6, 0x78($sp)
/* 016C */ sh     $zero, 0x78($sp)
.L170:
/* 0170 */ addiu  $a1, $a0, 0x1
/* 0174 */ sll    $t7, $a1, 16
/* 0178 */ sra    $t8, $t7, 16
/* 017C */ slt    $at, $t8, $v0
/* 0180 */ bnez   $at, .L18C
/* 0184 */ sh     $t8, 0x7C($sp)
/* 0188 */ sh     $v1, 0x7C($sp)
.L18C:
/* 018C */ addiu  $a1, $a0, 0x2
/* 0190 */ sll    $t6, $a1, 16
/* 0194 */ sra    $t7, $t6, 16
/* 0198 */ slt    $at, $t7, $v0
/* 019C */ bnez   $at, .L1A8
/* 01A0 */ sh     $t7, 0x7E($sp)
/* 01A4 */ sh     $v1, 0x7E($sp)
.L1A8:
/* 01A8 */ lw     $t1, GOT_data($gp)
/* 01AC */ lui    $at, 0x3D80
/* 01B0 */ mtc1   $at, $f0
/* 01B4 */ or     $a1, $zero, $zero
/* 01B8 */ addiu  $t3, $sp, 0x40
/* 01BC */ addiu  $t2, $sp, 0x50
/* 01C0 */ addiu  $t0, $sp, 0x60
/* 01C4 */ addiu  $a3, $zero, 0x3
/* 01C8 */ addiu  $a2, $sp, 0x78
/* 01CC */ addiu  $t1, $t1, %lo(data_0)
.L1D0:
/* 01D0 */ sll    $t9, $a1, 1
/* 01D4 */ addu   $v0, $a2, $t9
/* 01D8 */ lh     $t6, 0x0($v0)
/* 01DC */ sll    $v1, $a1, 2
/* 01E0 */ addiu  $a1, $a1, 0x1
/* 01E4 */ multu  $t6, $a3
/* 01E8 */ mflo   $t7
/* 01EC */ sh     $t7, 0x0($v0)
/* 01F0 */ lh     $t8, 0x0($v0)
/* 01F4 */ addu   $t7, $t0, $v1
/* 01F8 */ sll    $t9, $t8, 1
/* 01FC */ addu   $a0, $t1, $t9
/* 0200 */ lh     $t6, 0x0($a0)
/* 0204 */ addu   $t9, $t2, $v1
/* 0208 */ mtc1   $t6, $f4
/* 020C */ nop
/* 0210 */ cvt.s.w $f6, $f4
/* 0214 */ mul.s  $f8, $f6, $f0
/* 0218 */ swc1   $f8, 0x0($t7)
/* 021C */ lh     $t8, 0x2($a0)
/* 0220 */ addu   $t7, $t3, $v1
/* 0224 */ mtc1   $t8, $f10
/* 0228 */ sll    $t8, $a1, 16
/* 022C */ sra    $a1, $t8, 16
/* 0230 */ cvt.s.w $f16, $f10
/* 0234 */ slti   $at, $a1, 0x4
/* 0238 */ mul.s  $f18, $f16, $f0
/* 023C */ swc1   $f18, 0x0($t9)
/* 0240 */ lh     $t6, 0x4($a0)
/* 0244 */ mtc1   $t6, $f4
/* 0248 */ nop
/* 024C */ cvt.s.w $f6, $f4
/* 0250 */ mul.s  $f8, $f6, $f0
/* 0254 */ bnez   $at, .L1D0
/* 0258 */ swc1   $f8, 0x0($t7)
/* 025C */ lwc1   $f10, 0x58($sp)
/* 0260 */ lwc1   $f16, 0x5C($sp)
/* 0264 */ mtc1   $zero, $f2
/* 0268 */ lwc1   $f18, 0x54($sp)
/* 026C */ sub.s  $f0, $f10, $f16
/* 0270 */ lwc1   $f4, 0x50($sp)
/* 0274 */ c.le.s $f0, $f2
/* 0278 */ swc1   $f0, 0x38($sp)
/* 027C */ sub.s  $f6, $f18, $f4
/* 0280 */ bc1f   .L37C
/* 0284 */ swc1   $f6, 0x3C($sp)
/* 0288 */ c.le.s $f6, $f2
/* 028C */ nop
/* 0290 */ bc1fl  .L380
/* 0294 */ mtc1   $zero, $f16
/* 0298 */ lb     $t6, 0xC($t4)
/* 029C */ bgtzl  $t6, .L380
/* 02A0 */ mtc1   $zero, $f16
/* 02A4 */ lwc1   $f2, 0x24($s0)
/* 02A8 */ lwc1   $f14, 0x28($s0)
/* 02AC */ lwc1   $f0, 0x2C($s0)
/* 02B0 */ mul.s  $f8, $f2, $f2
/* 02B4 */ lw     $t9, GOT_sqrtf($gp)
/* 02B8 */ sw     $ra, 0x84($sp)
/* 02BC */ mul.s  $f10, $f14, $f14
/* 02C0 */ sw     $t5, 0x88($sp)
/* 02C4 */ sw     $t4, 0x90($sp)
/* 02C8 */ mul.s  $f18, $f0, $f0
/* 02CC */ add.s  $f16, $f8, $f10
/* 02D0 */ jalr   $t9
/* 02D4 */ add.s  $f12, $f18, $f16
/* 02D8 */ lui    $at, 0x3F00
/* 02DC */ mtc1   $at, $f4
/* 02E0 */ lui    $at, 0x42FE
/* 02E4 */ mtc1   $at, $f8
/* 02E8 */ mul.s  $f6, $f0, $f4
/* 02EC */ lw     $gp, 0x28($sp)
/* 02F0 */ lw     $t4, 0x90($sp)
/* 02F4 */ lw     $t5, 0x88($sp)
/* 02F8 */ lw     $ra, 0x84($sp)
/* 02FC */ mul.s  $f10, $f6, $f8
/* 0300 */ trunc.w.s $f18, $f10
/* 0304 */ mfc1   $v1, $f18
/* 0308 */ nop
/* 030C */ slti   $at, $v1, 0x80
/* 0310 */ bnel   $at, $zero, .L320
/* 0314 */ lhu    $t8, 0xB0($ra)
/* 0318 */ addiu  $v1, $zero, 0x7F
/* 031C */ lhu    $t8, 0xB0($ra)
.L320:
/* 0320 */ andi   $t9, $t8, 0x1000
/* 0324 */ bnel   $t9, $zero, .L378
/* 0328 */ addiu  $t8, $zero, 0x1E
/* 032C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0330 */ sw     $zero, 0x10($sp)
/* 0334 */ sw     $zero, 0x14($sp)
/* 0338 */ lw     $t6, 0x0($t6)
/* 033C */ sw     $zero, 0x18($sp)
/* 0340 */ sw     $t4, 0x90($sp)
/* 0344 */ sw     $t5, 0x88($sp)
/* 0348 */ lw     $t7, 0x0($t6)
/* 034C */ or     $a0, $s0, $zero
/* 0350 */ addiu  $a1, $zero, 0x111
/* 0354 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0358 */ andi   $a2, $v1, 0xFF
/* 035C */ or     $a3, $zero, $zero
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ lw     $t4, 0x90($sp)
/* 0370 */ lw     $t5, 0x88($sp)
/* 0374 */ addiu  $t8, $zero, 0x1E
.L378:
/* 0378 */ sb     $t8, 0xC($t4)
.L37C:
/* 037C */ mtc1   $zero, $f16
.L380:
/* 0380 */ lui    $at, 0x3F80
/* 0384 */ mtc1   $at, $f6
/* 0388 */ cvt.s.w $f4, $f16
/* 038C */ lwc1   $f8, 0x68($sp)
/* 0390 */ lwc1   $f10, 0x64($sp)
/* 0394 */ lw     $v0, GOT_D_8008C960($gp)
/* 0398 */ lui    $at, 0x447A
/* 039C */ sub.s  $f18, $f8, $f10
/* 03A0 */ mul.s  $f0, $f4, $f6
/* 03A4 */ addiu  $v1, $zero, 0x10
/* 03A8 */ mul.s  $f16, $f18, $f0
/* 03AC */ add.s  $f4, $f16, $f10
/* 03B0 */ swc1   $f4, 0xC($s0)
/* 03B4 */ lwc1   $f8, 0x54($sp)
/* 03B8 */ lwc1   $f6, 0x58($sp)
/* 03BC */ sub.s  $f18, $f6, $f8
/* 03C0 */ mul.s  $f16, $f18, $f0
/* 03C4 */ add.s  $f10, $f16, $f8
/* 03C8 */ swc1   $f10, 0x10($s0)
/* 03CC */ lwc1   $f6, 0x44($sp)
/* 03D0 */ lwc1   $f4, 0x48($sp)
/* 03D4 */ lwc1   $f10, 0xC($s0)
/* 03D8 */ sub.s  $f18, $f4, $f6
/* 03DC */ mul.s  $f16, $f18, $f0
/* 03E0 */ add.s  $f8, $f16, $f6
/* 03E4 */ lwc1   $f16, 0x10($s0)
/* 03E8 */ swc1   $f8, 0x14($s0)
/* 03EC */ lw     $t6, 0x0($t4)
/* 03F0 */ lwc1   $f4, 0xC($t6)
/* 03F4 */ add.s  $f18, $f10, $f4
/* 03F8 */ lwc1   $f10, 0x14($s0)
/* 03FC */ swc1   $f18, 0xC($s0)
/* 0400 */ lw     $t7, 0x0($t4)
/* 0404 */ lwc1   $f6, 0x10($t7)
/* 0408 */ add.s  $f8, $f16, $f6
/* 040C */ lwc1   $f6, 0x80($s0)
/* 0410 */ lwc1   $f16, 0xC($s0)
/* 0414 */ swc1   $f8, 0x10($s0)
/* 0418 */ lw     $t9, 0x0($t4)
/* 041C */ sub.s  $f8, $f16, $f6
/* 0420 */ lwc1   $f16, 0x84($s0)
/* 0424 */ lwc1   $f4, 0x14($t9)
/* 0428 */ add.s  $f18, $f10, $f4
/* 042C */ swc1   $f18, 0x14($s0)
/* 0430 */ lwc1   $f10, 0x0($v0)
/* 0434 */ lwc1   $f18, 0x10($s0)
/* 0438 */ mul.s  $f4, $f8, $f10
/* 043C */ sub.s  $f6, $f18, $f16
/* 0440 */ lwc1   $f18, 0x88($s0)
/* 0444 */ swc1   $f4, 0x24($s0)
/* 0448 */ lwc1   $f8, 0x0($v0)
/* 044C */ lwc1   $f4, 0x14($s0)
/* 0450 */ mul.s  $f10, $f6, $f8
/* 0454 */ sub.s  $f16, $f4, $f18
/* 0458 */ swc1   $f10, 0x28($s0)
/* 045C */ lwc1   $f6, 0x0($v0)
/* 0460 */ mul.s  $f8, $f16, $f6
/* 0464 */ swc1   $f8, 0x2C($s0)
/* 0468 */ lw     $t8, 0x8($t4)
/* 046C */ lb     $v0, 0xC($t4)
/* 0470 */ addu   $t6, $t8, $t5
/* 0474 */ blez   $v0, .L484
/* 0478 */ sw     $t6, 0x8($t4)
/* 047C */ subu   $t7, $v0, $t5
/* 0480 */ sb     $t7, 0xC($t4)
.L484:
/* 0484 */ lwc1   $f2, 0x2C($s0)
/* 0488 */ lh     $t9, 0x2($s0)
/* 048C */ mtc1   $at, $f12
/* 0490 */ neg.s  $f2, $f2
/* 0494 */ mtc1   $t9, $f10
/* 0498 */ mul.s  $f18, $f2, $f12
/* 049C */ lh     $t7, 0x4($s0)
/* 04A0 */ lwc1   $f0, 0x24($s0)
/* 04A4 */ lw     $v0, 0x54($s0)
/* 04A8 */ mtc1   $t7, $f8
/* 04AC */ cvt.s.w $f4, $f10
/* 04B0 */ cvt.s.w $f10, $f8
/* 04B4 */ sub.s  $f16, $f4, $f18
/* 04B8 */ mul.s  $f4, $f0, $f12
/* 04BC */ trunc.w.s $f6, $f16
/* 04C0 */ sub.s  $f18, $f10, $f4
/* 04C4 */ mfc1   $t6, $f6
/* 04C8 */ trunc.w.s $f16, $f18
/* 04CC */ sh     $t6, 0x2($s0)
/* 04D0 */ mfc1   $t8, $f16
/* 04D4 */ beqz   $v0, .L500
/* 04D8 */ sh     $t8, 0x4($s0)
/* 04DC */ lh     $t6, 0x58($v0)
/* 04E0 */ addiu  $t9, $zero, 0x4
/* 04E4 */ addiu  $t8, $zero, 0x2
/* 04E8 */ ori    $t7, $t6, 0x1
/* 04EC */ sh     $t7, 0x58($v0)
/* 04F0 */ sb     $t9, 0x5F($v0)
/* 04F4 */ sb     $t8, 0x60($v0)
/* 04F8 */ sw     $v1, 0x40($v0)
/* 04FC */ sw     $v1, 0x44($v0)
.L500:
/* 0500 */ lw     $ra, 0x2C($sp)
/* 0504 */ lw     $s0, 0x24($sp)
/* 0508 */ addiu  $sp, $sp, 0xA0
/* 050C */ jr     $ra
/* 0510 */ nop

# export 2
glabel DIMSnowBall_update
/* 0514 */ lw     $v0, 0xB8($a0)
/* 0518 */ lw     $t6, 0x0($v0)
/* 051C */ lhu    $t7, 0xB0($t6)
/* 0520 */ andi   $t8, $t7, 0x40
/* 0524 */ beqz   $t8, .L530
/* 0528 */ nop
/* 052C */ sw     $zero, 0x0($v0)
.L530:
/* 0530 */ jr     $ra
/* 0534 */ nop

# export 3
glabel DIMSnowBall_print
/* 0538 */ lui    $gp, 0x0
/* 053C */ ori    $gp, $gp, 0x0
/* 0540 */ nop
/* 0544 */ addiu  $sp, $sp, -0x28
/* 0548 */ sw     $ra, 0x24($sp)
/* 054C */ sw     $gp, 0x20($sp)
/* 0550 */ lb     $t6, 0x3F($sp)
/* 0554 */ lw     $t7, 0x38($sp)
/* 0558 */ lui    $at, 0x3F80
/* 055C */ beql   $t6, $zero, .L580
/* 0560 */ lw     $ra, 0x24($sp)
/* 0564 */ lw     $t9, GOT_objDrawModel($gp)
/* 0568 */ mtc1   $at, $f18
/* 056C */ sw     $t7, 0x10($sp)
/* 0570 */ jalr   $t9
/* 0574 */ swc1   $f18, 0x14($sp)
/* 0578 */ lw     $gp, 0x20($sp)
/* 057C */ lw     $ra, 0x24($sp)
.L580:
/* 0580 */ addiu  $sp, $sp, 0x28
/* 0584 */ jr     $ra
/* 0588 */ nop

# export 4
glabel DIMSnowBall_free
/* 058C */ sw     $a0, 0x0($sp)
/* 0590 */ sw     $a1, 0x4($sp)
/* 0594 */ jr     $ra
/* 0598 */ nop

# export 5
glabel DIMSnowBall_getModelFlags
/* 059C */ sw     $a0, 0x0($sp)
/* 05A0 */ addiu  $v0, $zero, 0x2
/* 05A4 */ jr     $ra
/* 05A8 */ nop

# export 6
glabel DIMSnowBall_getStateSize
/* 05AC */ sw     $a0, 0x0($sp)
/* 05B0 */ sw     $a1, 0x4($sp)
/* 05B4 */ addiu  $v0, $zero, 0x10
/* 05B8 */ jr     $ra
/* 05BC */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFE4
    .word 0x0000FFFC
    .word 0xFFC70000
    .word 0xFFF8FFAA
    .word 0x0000FFF2
    .word 0xFF8D0000
    .word 0xFFEBFF70
    .word 0x0000FFE2
    .word 0xFF540000
    .word 0xFFD8FF37
    .word 0x0000FFCD
    .word 0xFF1A0000
    .word 0xFFC0FEFD
    .word 0x0000FFB1
    .word 0xFEE00000
    .word 0xFFA1FEC4
    .word 0x0000FF90
    .word 0xFEA70000
    .word 0xFF7DFE8A
    .word 0x0000FF69
    .word 0xFE6D0000
    .word 0xFF54FE50
    .word 0x0000FF3D
    .word 0xFE330000
    .word 0xFF24FE17
    .word 0x0000FF0A
    .word 0xFDFA0000
    .word 0xFEEFFDDD
    .word 0x0000FED2
    .word 0xFDC00000
    .word 0xFEB4FDA3
    .word 0x0000FE94
    .word 0xFD870000
    .word 0xFE73FD6A
    .word 0x0000FE50
    .word 0xFD4D0000
    .word 0xFE2CFD30
    .word 0x0000FE07
    .word 0xFD130000
    .word 0xFDE0FCF7
    .word 0x0000FDB8
    .word 0xFCDA0000
    .word 0xFD8EFCBD
    .word 0x0000FD63
    .word 0xFCA00000
    .word 0xFD36FC83
    .word 0x0000FD08
    .word 0xFC660000
    .word 0xFCD9FC4A
    .word 0x0000FCA8
    .word 0xFC2D0000
    .word 0xFC75FC10
    .word 0x0000FC41
    .word 0xFBF30000
    .word 0xFC0CFBD6
    .word 0x0000FBD5
    .word 0xFBBA0000
    .word 0xFB9DFB9D
    .word 0x0000FB64
    .word 0xFB800000
    .word 0xFB29FB63
    .word 0x0000FAEC
    .word 0xFB460002
    .word 0xFAB0FB28
    .word 0x0018FA84
    .word 0xFAFF002E
    .word 0xFA57FAD6
    .word 0x0044FA28
    .word 0xFAAC005A
    .word 0xF9F8FA83
    .word 0x0070F9C6
    .word 0xFA5A0086
    .word 0xF993FA31
    .word 0x009CF95F
    .word 0xFA0800B2
    .word 0xF929F9DE
    .word 0x00C7F8F1
    .word 0xF9B500DD
    .word 0xF8B9F98C
    .word 0x00F3F87E
    .word 0xF9630109
    .word 0xF843F93A
    .word 0x011FF806
    .word 0xF9110135
    .word 0xF7C7F8E7
    .word 0x014BF787
    .word 0xF8BE0161
    .word 0xF746F895
    .word 0x0177F703
    .word 0xF86C018D
    .word 0xF6BFF843
    .word 0x01A3F679
    .word 0xF81901B8
    .word 0xF632F7F0
    .word 0x01CEF5E9
    .word 0xF7C701E4
    .word 0xF59FF79E
    .word 0x01FAF553
    .word 0xF7750210
    .word 0xF506F74B
    .word 0x0226F4B8
    .word 0xF722023C
    .word 0xF4A7F6F0
    .word 0x0252F4DD
    .word 0xF6B20268
    .word 0xF512F675
    .word 0x027EF545
    .word 0xF6370293
    .word 0xF577F5F9
    .word 0x02A9F5A7
    .word 0xF5BB02BF
    .word 0xF5D6F57E
    .word 0x02D5F603
    .word 0xF54002EB
    .word 0xF62FF502
    .word 0x0301F659
    .word 0xF4C40317
    .word 0xF682F487
    .word 0x032DF6AA
    .word 0xF4490343
    .word 0xF6D0F40B
    .word 0x0359F6F5
    .word 0xF3CD036F
    .word 0xF718F390
    .word 0x0384F73A
    .word 0xF352039A
    .word 0xF75AF314
    .word 0x03B0F779
    .word 0xF2D603C6
    .word 0xF797F299
    .word 0x03DCF7B3
    .word 0xF25B03F2
    .word 0xF7CEF21D
    .word 0x0408F7E7
    .word 0xF1DF041E
    .word 0xF7FEF1A2
    .word 0x0434F815
    .word 0xF164044A
    .word 0xF82AF126
    .word 0x0460F83D
    .word 0xF0E80475
    .word 0xF84FF0AB
    .word 0x048BF860
    .word 0xF06D04A1
    .word 0xF86FF02F
    .word 0x04B7F87C
    .word 0xEFF104CD
    .word 0xF889EFB4
    .word 0x04E3F893
    .word 0xEF7604F9
    .word 0xF89DEF38
    .word 0x050FF8A5
    .word 0xEEFA0525
    .word 0xF8ABEEBD
    .word 0x053BF8B0
    .word 0xEE7F0550
    .word 0xF8B4EE41
    .word 0x0566F8B6
    .word 0xEE03057C
    .word 0xF8B7EDC6
    .word 0x0592F8B6
    .word 0xED8805A8
    .word 0xF8B4ED4A
    .word 0x05BEF8B0
    .word 0xED0C05D4
    .word 0xF8ABECCF
    .word 0x05EAF8A5
    .word 0xEC910600
    .word 0xF89DEC53
    .word 0x0616F893
    .word 0xEC15062C
    .word 0xF888EBD8
    .word 0x0641F87C
    .word 0xEB9A0657
    .word 0xF86FEB5C
    .word 0x066DF85F
    .word 0xEB1E0683
    .word 0xF84FEAE1
    .word 0x0699F83D
    .word 0xEAA306AF
    .word 0xF829EA65
    .word 0x06C5F814
    .word 0xEA2706DB
    .word 0xF7FEE9EA
    .word 0x06F1F7E6
    .word 0xE9AC0707
    .word 0xF7CDE96E
    .word 0x071DF7B2
    .word 0xE9300732
    .word 0xF796E8F3
    .word 0x0748F779
    .word 0xE8B5075E
    .word 0xF75AE877
    .word 0x0774F739
    .word 0xE839078A
    .word 0xF718E7FC
    .word 0x07A0F6F4
    .word 0xE7BE07B6
    .word 0xF6D0E780
    .word 0x07CCF6A9
    .word 0xE74207E2
    .word 0xF682E705
    .word 0x07F8F659
    .word 0xE6C7080D
    .word 0xF62EE689
    .word 0x0823F602
    .word 0xE64B0839
    .word 0xF5D5E60E
    .word 0x084FF5A6
    .word 0xE5D00865
    .word 0xF576E592
    .word 0x087BF544
    .word 0xE5540891
    .word 0xF511E517
    .word 0x08A7F4DD
    .word 0xE4D908BD
    .word 0xF4A7E49B
    .word 0x08D3F46F
    .word 0xE45D08E9
    .word 0xF436E420
    .word 0x08FEF3FC
    .word 0xE3E20914
    .word 0xF3EDE3A6
    .word 0x092AF41E
    .word 0xE3680940
    .word 0xF44EE32A
    .word 0x0956F47C
    .word 0xE2EC096C
    .word 0xF4A9E2AF
    .word 0x0982F4D5
    .word 0xE2710998
    .word 0xF4FFE233
    .word 0x09AEF528
    .word 0xE1F509C4
    .word 0xF54FE1B8
    .word 0x09DAF575
    .word 0xE17A09EF
    .word 0xF599E13C
    .word 0x0A05F5BC
    .word 0xE0FE0A1B
    .word 0xF5DEE0C1
    .word 0x0A31F5FE
    .word 0xE0830A47
    .word 0xF61DE045
    .word 0x0A5DF63A
    .word 0xE0070A73
    .word 0xF656DFCA
    .word 0x0A89F670
    .word 0xDF8C0A9F
    .word 0xF689DF4E
    .word 0x0AB5F6A0
    .word 0xDF100ACA
    .word 0xF6B6DED3
    .word 0x0AE0F6CB
    .word 0xDE950AF6
    .word 0xF6DEDE57
    .word 0x0B0CF6F0
    .word 0xDE190B22
    .word 0xF700DDDC
    .word 0x0B38F70F
    .word 0xDD9E0B4E
    .word 0xF71CDD60
    .word 0x0B64F728
    .word 0xDD220B7A
    .word 0xF732DCE5
    .word 0x0B90F73C
    .word 0xDCA70BA6
    .word 0xF743DC69
    .word 0x0BBBF749
    .word 0xDC2B0BD1
    .word 0xF74EDBEE
    .word 0x0BE7F751
    .word 0xDBB00BFD
    .word 0xF753DB72
    .word 0x0C13F754
    .word 0xDB340C29
    .word 0xF753DAF7
    .word 0x0C3FF750
    .word 0xDAB90C5E
    .word 0xF755DA8D
    .word 0x0C99F76B
    .word 0xDA960CD3
    .word 0xF781DA9F
    .word 0x0D0DF795
    .word 0xDAA80D48
    .word 0xF7A7DAB1
    .word 0x0D82F7B8
    .word 0xDABA0DBD
    .word 0xF7C8DAC3
    .word 0x0DF7F7D6
    .word 0xDACC0E31
    .word 0xF7E3DAD5
    .word 0x0E6CF7EE
    .word 0xDADE0EA6
    .word 0xF7F8DAE7
    .word 0x0EE1F800
    .word 0xDAF00F1B
    .word 0xF807DAF9
    .word 0x0F55F80D
    .word 0xDB020F90
    .word 0xF811DB0B
    .word 0x0FCAF814
    .word 0xDB141005
    .word 0xF815DB1D
    .word 0x103FF815
    .word 0xDB261079
    .word 0xF813DB2F
    .word 0x10B4F810
    .word 0xDB3810EE
    .word 0xF80BDB41
    .word 0x1128F805
    .word 0xDB4A1163
    .word 0xF7FEDB53
    .word 0x119DF7F5
    .word 0xDB5C11D8
    .word 0xF7EBDB65
    .word 0x1212F7DF
    .word 0xDB6E124C
    .word 0xF7D2DB77
    .word 0x1287F7C3
    .word 0xDB8012C1
    .word 0xF7B3DB89
    .word 0x12FCF7A2
    .word 0xDB921336
    .word 0xF78FDB9B
    .word 0x1370F77B
    .word 0xDBA413AB
    .word 0xF765DBAD
    .word 0x13E5F74D
    .word 0xDBB61420
    .word 0xF735DBBF
    .word 0x145AF71B
    .word 0xDBC81494
    .word 0xF6FFDBD1
    .word 0x14CFF6E2
    .word 0xDBDA1509
    .word 0xF6C4DBE3
    .word 0x1543F6A4
    .word 0xDBEC157E
    .word 0xF682DBF5
    .word 0x15B8F660
    .word 0xDBFE15F3
    .word 0xF63BDC07
    .word 0x162DF616
    .word 0xDC101667
    .word 0xF5EFDC19
    .word 0x16A2F5C6
    .word 0xDC2216DC
    .word 0xF59CDC2B
    .word 0x1717F571
    .word 0xDC341751
    .word 0xF544DC3D
    .word 0x177AF521
    .word 0xDC321770
    .word 0xF51FDBE8
    .word 0x1765F51C
    .word 0xDB9D175A
    .word 0xF517DB53
    .word 0x174FF511
    .word 0xDB091745
    .word 0xF50ADABF
    .word 0x173AF501
    .word 0xDA74172F
    .word 0xF4F6DA2A
    .word 0x1724F4EA
    .word 0xD9E0171A
    .word 0xF4DDD995
    .word 0x170FF4CE
    .word 0xD94B1704
    .word 0xF4BED901
    .word 0x16F9F4AD
    .word 0xD8B716EF
    .word 0xF499D86C
    .word 0x16E4F485
    .word 0xD82216D9
    .word 0xF46FD7D8
    .word 0x16CEF458
    .word 0xD78E16C4
    .word 0xF43FD743
    .word 0x16B9F425
    .word 0xD6F916AE
    .word 0xF409D6AF
    .word 0x16A4F402
    .word 0xD66416A6
    .word 0xF42FD62B
    .word 0x16B1F465
    .word 0xD60016BD
    .word 0xF49AD5D6
    .word 0x16C9F4CD
    .word 0xD5AB16D5
    .word 0xF4FED580
    .word 0x16E0F52F
    .word 0xD55616EC
    .word 0xF55DD52B
    .word 0x16F8F58B
    .word 0xD5011704
    .word 0xF5B7D4D6
    .word 0x170FF5E1
    .word 0xD4AB171B
    .word 0xF60AD481
    .word 0x1727F632
    .word 0xD4561735
    .word 0xF659D42E
    .word 0x1744F67A
    .word 0xD4061754
    .word 0xF699D3DF
    .word 0x1763F6B7
    .word 0xD3B81776
    .word 0xF6D5D393
    .word 0x1788F6ED
    .word 0xD36E179A
    .word 0xF704D349
    .word 0x17ACF719
    .word 0xD32417C2
    .word 0xF72FD302
    .word 0x17D7F740
    .word 0xD2E017EC
    .word 0xF74FD2BD
    .word 0x1801F75D
    .word 0xD29B1816
    .word 0xF769D278
    .word 0x182EF776
    .word 0xD2581846
    .word 0xF77FD238
    .word 0x185EF787
    .word 0xD2181876
    .word 0xF78DD1F8
    .word 0x188DF792
    .word 0xD1D818A5
    .word 0xF795D1B8
    .word 0x18C0F799
    .word 0xD19B18DB
    .word 0xF79BD17D
    .word 0x18F6F79B
    .word 0xD1601910
    .word 0xF79AD142
    .word 0x192BF797
    .word 0xD1251946
    .word 0xF793D107
    .word 0x1961F78D
    .word 0xD0EA197C
    .word 0xF786D0CC
    .word 0x199AF780
    .word 0xD0B219B8
    .word 0xF779D097
    .word 0x19D6F770
    .word 0xD07D19F4
    .word 0xF767D063
    .word 0x1A13F75B
    .word 0xD0481A31
    .word 0xF74FD02E
    .word 0x1A4FF741
    .word 0xD0131A6E
    .word 0xF731CFF9
    .word 0x1A91F724
    .word 0xCFE41AB8
    .word 0xF71BCFD2
    .word 0x1ADEF710
    .word 0xCFC11B05
    .word 0xF703CFAF
    .word 0x1B2CF6F5
    .word 0xCF9D1B53
    .word 0xF6E6CF8C
    .word 0x1B79F6D5
    .word 0xCF7A1BA0
    .word 0xF6C3CF68
    .word 0x1BC7F6AF
    .word 0xCF571BED
    .word 0xF69ACF45
    .word 0x1C14F683
    .word 0xCF341C3B
    .word 0xF66BCF22
    .word 0x1C62F652
    .word 0xCF101C88
    .word 0xF637CEFF
    .word 0x1CAFF61A
    .word 0xCEED1CD6
    .word 0xF5FCCEDB
    .word 0x1CFCF5DD
    .word 0xCECA1D23
    .word 0xF5BCCEB8
    .word 0x1D50F5A0
    .word 0xCEAE1D80
    .word 0xF58ACEA8
    .word 0x1DB1F573
    .word 0xCEA21DE1
    .word 0xF55ACE9C
    .word 0x1E12F53F
    .word 0xCE961E42
    .word 0xF523CE90
    .word 0x1E73F506
    .word 0xCE8B1EA3
    .word 0xF4E7CE85
    .word 0x1ED4F4C7
    .word 0xCE7F1F04
    .word 0xF4A6CE79
    .word 0x1F35F483
    .word 0xCE731F65
    .word 0xF45ECE6E
    .word 0x1F96F438
    .word 0xCE681FC6
    .word 0xF411CE62
    .word 0x1FF6F401
    .word 0xCE5C2026
    .word 0xF423CE54
    .word 0x2055F444
    .word 0xCE4D2084
    .word 0xF463CE45
    .word 0x20B3F481
    .word 0xCE3E20E3
    .word 0xF49ECE36
    .word 0x2112F4B9
    .word 0xCE2F2141
    .word 0xF4D2CE28
    .word 0x2170F4EA
    .word 0xCE2021A0
    .word 0xF501CE19
    .word 0x21CFF516
    .word 0xCE1121FE
    .word 0xF52ACE0A
    .word 0x222EF53C
    .word 0xCE02225D
    .word 0xF54DCDFB
    .word 0x228CF55D
    .word 0xCDF422BB
    .word 0xF56BCDEC
    .word 0x22EBF577
    .word 0xCDE5231A
    .word 0xF583CDDD
    .word 0x2349F58C
    .word 0xCDD62379
    .word 0xF595CDCE
    .word 0x23A8F59B
    .word 0xCDC723D7
    .word 0xF5A1CDBF
    .word 0x2406F5A5
    .word 0xCDB82436
    .word 0xF5A7CDB1
    .word 0x2465F5A8
    .word 0xCDA92494
    .word 0xF5A8CDA2
    .word 0x24C4F5A6
    .word 0xCD9A24F3
    .word 0xF5A3CD93
    .word 0x2522F59E
    .word 0xCD8B2551
    .word 0xF598CD84
    .word 0x2581F590
    .word 0xCD7D25B0
    .word 0xF587CD75
    .word 0x25DFF57D
    .word 0xCD6E260F
    .word 0xF571CD66
    .word 0x263EF564
    .word 0xCD5F266D
    .word 0xF555CD57
    .word 0x269CF545
    .word 0xCD5026CC
    .word 0xF533CD48
    .word 0x26FBF520
    .word 0xCD41272A
    .word 0xF50CCD3A
    .word 0x2759F4F6
    .word 0xCD322789
    .word 0xF4DECD2B
    .word 0x27B8F4C5
    .word 0xCD2327E7
    .word 0xF4ABCD1C
    .word 0x2817F48F
    .word 0xCD142846
    .word 0xF472CD0D
    .word 0x2875F454
    .word 0xCD0628A4
    .word 0xF433CCFE
    .word 0x28D4F412
    .word 0xCCF72903
    .word 0xF3FDCCEF
    .word 0x2933F418
    .word 0xCCE72962
    .word 0xF433CCDF
    .word 0x2992F44C
    .word 0xCCD729C1
    .word 0xF463CCCF
    .word 0x29F1F479
    .word 0xCCC72A20
    .word 0xF48ECCBF
    .word 0x2A50F4A1
    .word 0xCCB72A7F
    .word 0xF4B3CCAF
    .word 0x2AAFF4C3
    .word 0xCCA72ADE
    .word 0xF4D2CC9E
    .word 0x2B0EF4DF
    .word 0xCC962B3D
    .word 0xF4EBCC8E
    .word 0x2B6DF4F6
    .word 0xCC862B9D
    .word 0xF4FFCC7E
    .word 0x2BCCF507
    .word 0xCC762BFC
    .word 0xF50DCC6E
    .word 0x2C2BF512
    .word 0xCC662C5B
    .word 0xF515CC5E
    .word 0x2C8AF517
    .word 0xCC562CBA
    .word 0xF518CC4E
    .word 0x2CE9F517
    .word 0xCC462D19
    .word 0xF514CC3E
    .word 0x2D48F510
    .word 0xCC362D78
    .word 0xF50BCC2E
    .word 0x2DA7F504
    .word 0xCC262DD7
    .word 0xF4FCCC1D
    .word 0x2E06F4F3
    .word 0xCC152E36
    .word 0xF4E7CC0D
    .word 0x2E65F4DB
    .word 0xCC052E95
    .word 0xF4CDCBFD
    .word 0x2EC5F4BE
    .word 0xCBF52EF4
    .word 0xF4ADCBED
    .word 0x2F24F49B
    .word 0xCBE52F53
    .word 0xF487CBDD
    .word 0x2F83F472
    .word 0xCBD52FB2
    .word 0xF45BCBCD
    .word 0x2FE2F443
    .word 0xCBC53011
    .word 0xF42ACBBD
    .word 0x3041F40F
    .word 0xCBB53070
    .word 0xF3F3CBAD
    .word 0x30A0F3D5
    .word 0xCBA530CF
    .word 0xF3B6CB9C
    .word 0x3100F3B0
    .word 0xCB943133
    .word 0xF3C6CB8C
    .word 0x3166F3DA
    .word 0xCB843199
    .word 0xF3EDCB7C
    .word 0x31CCF3FE
    .word 0xCB7431FF
    .word 0xF40ECB6C
    .word 0x3232F41C
    .word 0xCB643264
    .word 0xF429CB5C
    .word 0x3297F435
    .word 0xCB5432CA
    .word 0xF43FCB4C
    .word 0x32FDF448
    .word 0xCB443330
    .word 0xF44FCB3C
    .word 0x3363F455
    .word 0xCB343396
    .word 0xF459CB2C
    .word 0x33C8F45C
    .word 0xCB2433FB
    .word 0xF45ECB1B
    .word 0x342EF45E
    .word 0xCB133461
    .word 0xF45CCB0B
    .word 0x3494F45A
    .word 0xCB0334C7
    .word 0xF455CAFB
    .word 0x34FAF450
    .word 0xCAF3352C
    .word 0xF449CAEB
    .word 0x355FF440
    .word 0xCAE33592
    .word 0xF436CADB
    .word 0x35C5F42A
    .word 0xCAD335F8
    .word 0xF41ECACB
    .word 0x362BF40F
    .word 0xCAC3365E
    .word 0xF3FFCABB
    .word 0x3690F3EE
    .word 0xCAB336C3
    .word 0xF3DCCAAB
    .word 0x36F6F3C8
    .word 0xCAA33729
    .word 0xF3B2CA9A
    .word 0x375CF39B
    .word 0xCA92378F
    .word 0xF383CA8A
    .word 0x37C2F369
    .word 0xCA8237F5
    .word 0xF357CA7A
    .word 0x382AF368
    .word 0xCA72385F
    .word 0xF378CA6A
    .word 0x3895F387
    .word 0xCA6238CA
    .word 0xF394CA5A
    .word 0x38FFF3A0
    .word 0xCA523934
    .word 0xF3AACA4A
    .word 0x3969F3B3
    .word 0xCA42399F
    .word 0xF3BBCA3A
    .word 0x39D4F3C1
    .word 0xCA323A09
    .word 0xF3C6CA2A
    .word 0x3A3EF3C9
    .word 0xCA223A73
    .word 0xF3CACA19
    .word 0x3AA9F3CB  # 0.00129663f
    .word 0xCA113ADE
    .word 0xF3CACA09
    .word 0x3B13F3C7  # 0.00225757f
    .word 0xCA013B48
    .word 0xF3C3C9F9
    .word 0x3B7DF3BE  # 0.003875f
    .word 0xC9F13BB3
    .word 0xF3B7C9E9
    .word 0x3BE8F3AE  # 0.00710913f
    .word 0xC9E13C1D
    .word 0xF3A5C9D9
    .word 0x3C52F399  # 0.0128755f
    .word 0xC9D13C87
    .word 0xF38DC9C9
    .word 0x3CBDF37F  # 0.0231874f
    .word 0xC9C13CF2
    .word 0xF36FC9B9
    .word 0x3D27F35E  # 0.0410036f
    .word 0xC9B13D5C
    .word 0xF34CC9A9
    .word 0x3D91F338  # 0.0712647f
    .word 0xC9A13DC7
    .word 0xF322C998
    .word 0x3DFCF30C  # 0.12351f
    .word 0xC9903E32
    .word 0xF306C988
    .word 0x3E6AF314  # 0.229443f
    .word 0xC9803EA1
    .word 0xF321C978
    .word 0x3ED9F32C  # 0.425683f
    .word 0xC9703F10
    .word 0xF336C968
    .word 0x3F48F33E  # 0.784962f
    .word 0xC9603F7F
    .word 0xF345C958
    .word 0x3FB7F34B  # 1.43711f
    .word 0xC9503FEE
    .word 0xF34FC948
    .word 0x4026F351  # 2.6086f
    .word 0xC940405D
    .word 0xF352C938
    .word 0x4095F352  # 4.68595f
    .word 0xC93040CC
    .word 0xF350C928
    .word 0x4104F34D  # 8.3094f
    .word 0xC920413B
    .word 0xF349C917
    .word 0x4173F342  # 15.2469f
    .word 0xC90F41AA
    .word 0xF33BC907
    .word 0x41E2F332  # 28.3687f
    .word 0xC8FF4219
    .word 0xF328C8F7
    .word 0x4251F31C  # 52.4874f
    .word 0xC8EF4288
    .word 0xF30FC8E7
    .word 0x42C0F300  # 96.4746f
    .word 0xC8DF42F7
    .word 0xF2F0C8D7
    .word 0x432FF2DE  # 175.949f
    .word 0xC8CF4366
    .word 0xF2CBC8C7
    .word 0x439EF2B9  # 317.896f
    .word 0xC8BF43D7
    .word 0xF2C4C8B7
    .word 0x4410F2CD  # 579.794f
    .word 0xC8AF444A
    .word 0xF2D5C8A7
    .word 0x4483F2DC  # 1055.59f
    .word 0xC89F44BD
    .word 0xF2E1C896
    .word 0x44F6F2E4  # 1975.59f
    .word 0xC88E452F
    .word 0xF2E6C886
    .word 0x4569F2E7  # 3743.18f
    .word 0xC87E45A2
    .word 0xF2E6C876
    .word 0x45DCF2E4
    .word 0xC86E4615
    .word 0xF2E0C866
    .word 0x464EF2DB
    .word 0xC85E4688
    .word 0xF2D5C856
    .word 0x46C1F2CD
    .word 0xC84E46FB
    .word 0xF2C3C846
    .word 0x4734F2B9
    .word 0xC83E476D
    .word 0xF2B7C836
    .word 0x47A7F2BF
    .word 0xC82D47E1
    .word 0xF2C6C825
    .word 0x481AF2CB
    .word 0xC81D4854
    .word 0xF2CFC814
    .word 0x488DF2D1
    .word 0xC80C48C7
    .word 0xF2D2C804
    .word 0x4900F2D2
    .word 0xC7FB493A
    .word 0xF2D0C7F3
    .word 0x4973F2D2
    .word 0xC7EF49AB
    .word 0xF2DEC7F4
    .word 0x49E3F2E8
    .word 0xC7F84A1B
    .word 0xF2F1C7FD
    .word 0x4A53F2F8
    .word 0xC8024A8B
    .word 0xF2FEC806
    .word 0x4AC3F303
    .word 0xC80B4AFB
    .word 0xF306C810
    .word 0x4B33F307
    .word 0xC8144B6B
    .word 0xF308C819
    .word 0x4BA3F306
    .word 0xC81E4BDB
    .word 0xF304C822
    .word 0x4C13F300
    .word 0xC8274C4B
    .word 0xF2FAC82C
    .word 0x4C83F2F3
    .word 0xC8314CB7
    .word 0xF2F8C83E
    .word 0x4CE7F308
    .word 0xC8554D17
    .word 0xF316C86D
    .word 0x4D46F322
    .word 0xC8844D76
    .word 0xF32DC89B
    .word 0x4DA6F337
    .word 0xC8B34DD6
    .word 0xF33FC8CA
    .word 0x4E06F346
    .word 0xC8E14E36
    .word 0xF34CC8F9
    .word 0x4E65F34F
    .word 0xC9104E95
    .word 0xF352C927
    .word 0x4EC5F353
    .word 0xC93F4EF5
    .word 0xF353C956
    .word 0x4F25F351
    .word 0xC96D4F55
    .word 0xF34EC984
    .word 0x4F84F349
    .word 0xC99C4FB4
    .word 0xF343C9B3
    .word 0x4FE4F33B
    .word 0xC9CA5014
    .word 0xF332C9E2
    .word 0x5044F328
    .word 0xC9F95074
    .word 0xF31CCA10
    .word 0x50A3F30F
    .word 0xCA2850D3
    .word 0xF300CA3F
    .word 0x5103F2F0
    .word 0xCA565133
    .word 0xF2DECA6E
    .word 0x5161F2CF
    .word 0xCA88518B
    .word 0xF2D1CAAE
    .word 0x51B4F2D2
    .word 0xCAD551DD
    .word 0xF2D1CAFB
    .word 0x5206F2CE
    .word 0xCB22522F
    .word 0xF2CBCB48
    .word 0x5259F2C5
    .word 0xCB6F5282
    .word 0xF2BFCB95
    .word 0x52ABF2B7
    .word 0xCBBC52D4
    .word 0xF2ADCBE2
    .word 0x52FDF2A2
    .word 0xCC095327
    .word 0xF2A5CC2F
    .word 0x5350F2AE
    .word 0xCC55537A
    .word 0xF2B6CC7B
    .word 0x53A3F2BD
    .word 0xCCA253CD
    .word 0xF2C1CCC8
    .word 0x53F6F2C5
    .word 0xCCEE5420
    .word 0xF2C7CD14
    .word 0x5449F2C7
    .word 0xCD3A5473
    .word 0xF2C6CD60
    .word 0x549CF2C4
    .word 0xCD8654C6
    .word 0xF2C0CDAC
    .word 0x54EFF2BB
    .word 0xCDD25519
    .word 0xF2B4CDF8
    .word 0x5543F2AC
    .word 0xCE1E556C
    .word 0xF2A3CE45
    .word 0x5596F29C
    .word 0xCE6B55C0
    .word 0xF2A0CE91
    .word 0x55EBF2A3
    .word 0xCEB75615
    .word 0xF2A5CEDD
    .word 0x5640F2A5
    .word 0xCF03566A
    .word 0xF2A3CF29
    .word 0x5694F2A0
    .word 0xCF4F56BF
    .word 0xF29CCF75
    .word 0x56E9F296
    .word 0xCF9B5714
    .word 0xF28FCFC2
    .word 0x573EF287
    .word 0xCFE85769
    .word 0xF285D00E
    .word 0x5794F288
    .word 0xD03457BF
    .word 0xF28AD05A
    .word 0x57EBF28B
    .word 0xD0805816
    .word 0xF28AD0A6
    .word 0x5841F288
    .word 0xD0CC586C
    .word 0xF284D0F2
    .word 0x5898F27F
    .word 0xD11858C3
    .word 0xF278D13E
    .word 0x58EEF270
    .word 0xD164591A
    .word 0xF26FD18A
    .word 0x5946F272
    .word 0xD1B05972
    .word 0xF274D1D6
    .word 0x599EF274
    .word 0xD1FD59CA
    .word 0xF272D223
    .word 0x59F6F270
    .word 0xD2495A22
    .word 0xF26BD26F
    .word 0x5A4EF266
    .word 0xD2955A7A
    .word 0xF25FD2BB
    .word 0x5AA6F25B
    .word 0xD2E15AD2
    .word 0xF25CD307
    .word 0x5AFFF25C
    .word 0xD32D5B2B
    .word 0xF25BD353
    .word 0x5B58F259
    .word 0xD37A5B85
    .word 0xF254D3A0
    .word 0x5BB1F24F
    .word 0xD3C65BDE
    .word 0xF248D3EC
    .word 0x5C0BF247
    .word 0xD4125C38
    .word 0xF248D438
    .word 0x5C65F248
    .word 0xD45F5C92
    .word 0xF249D485
    .word 0x5CBFF24B
    .word 0xD4AB5CEC
    .word 0xF24DD4D1
    .word 0x5D19F24D
    .word 0xD4F75D46
    .word 0xF250D51D
    .word 0x5D73F253
    .word 0xD5435DA0
    .word 0xF254D569
    .word 0x5DCDF254
    .word 0xD58E5DFA
    .word 0xF257D5B4
    .word 0x5E27F25A
    .word 0xD5DA5E54
    .word 0xF25BD5FF
    .word 0x5E81F25B
    .word 0xD6255EAE
    .word 0xF260D64A
    .word 0x5EDAF263
    .word 0xD6705F07
    .word 0xF264D695
    .word 0x5F25F268
    .word 0xD6C35F2F
    .word 0xF265D6FC
    .word 0x5F39F269
    .word 0xD7365F43
    .word 0xF26FD76F
    .word 0x5F4DF274
    .word 0xD7A85F57
    .word 0xF277D7E1
    .word 0x5F61F279
    .word 0xD81A5F6B
    .word 0xF279D853
    .word 0x5F75F278
    .word 0xD88C5F7F
    .word 0xF279D8C4
    .word 0x5F89F286
    .word 0xD8FA5F93
    .word 0xF292D931
    .word 0x5F9CF29C
    .word 0xD9675FA6
    .word 0xF2A5D99E
    .word 0x5FB0F2AC
    .word 0xD9D45FBA
    .word 0xF2B2DA0B
    .word 0x5FC4F2B7
    .word 0xDA415FCE
    .word 0xF2BADA77
    .word 0x5FD8F2BC
    .word 0xDAAE5FE2
    .word 0xF2BCDAE4
    .word 0x5FECF2BB
    .word 0xDB1B5FF6
    .word 0xF2B8DB51
    .word 0x6000F2B4
    .word 0xDB886009
    .word 0xF2AEDBBE
    .word 0x6013F2A7
    .word 0xDBF5601D
    .word 0xF29FDC2B
    .word 0x6027F295
    .word 0xDC616031
    .word 0xF289DC98
    .word 0x603BF27D
    .word 0xDCCE6046
    .word 0xF27DDD05
    .word 0x6051F286
    .word 0xDD3B605C
    .word 0xF28EDD72
    .word 0x6067F294
    .word 0xDDA96073
    .word 0xF299DDDF
    .word 0x607EF29D
    .word 0xDE166089
    .word 0xF29FDE4C
    .word 0x6095F29F
    .word 0xDE8360A0
    .word 0xF29EDEBA
    .word 0x60ABF29C
    .word 0xDEF060B6
    .word 0xF298DF27
    .word 0x60C2F293
    .word 0xDF5D60CD
    .word 0xF28CDF94
    .word 0x60D8F284
    .word 0xDFCB60E4
    .word 0xF27BE001
    .word 0x60EFF270
    .word 0xE03860FB
    .word 0xF26FE06E
    .word 0x6107F276
    .word 0xE0A56114
    .word 0xF27CE0DC
    .word 0x6120F281
    .word 0xE113612D
    .word 0xF284E149
    .word 0x6139F286
    .word 0xE1806146
    .word 0xF286E1B7
    .word 0x6152F285
    .word 0xE1ED615E
    .word 0xF283E224
    .word 0x616BF27F
    .word 0xE25B6177
    .word 0xF279E292
    .word 0x6184F272
    .word 0xE2C86190
    .word 0xF26AE2FF
    .word 0x619DF26E
    .word 0xE33561AB
    .word 0xF278E36B
    .word 0x61B9F281
    .word 0xE3A061C7
    .word 0xF289E3D6
    .word 0x61D4F28F
    .word 0xE40B61E2
    .word 0xF293E441
    .word 0x61F0F297
    .word 0xE47661FD
    .word 0xF298E4AC
    .word 0x620BF299
    .word 0xE4E16219
    .word 0xF297E517
    .word 0x6226F295
    .word 0xE54C6234
    .word 0xF291E582
    .word 0x6242F28C
    .word 0xE5B76250
    .word 0xF287E5ED
    .word 0x625EF28E
    .word 0xE621626D
    .word 0xF295E656
    .word 0x627BF29A
    .word 0xE68B628A
    .word 0xF29DE6BF
    .word 0x6298F29F
    .word 0xE6F462A7
    .word 0xF2A0E729
    .word 0x62B6F29F
    .word 0xE75D62C4
    .word 0xF29CE792
    .word 0x62D3F299
    .word 0xE7C662E2
    .word 0xF297E7FB
    .word 0x62F1F29C
    .word 0xE82F6300
    .word 0xF2A0E863
    .word 0x630FF2A3
    .word 0xE897631E
    .word 0xF2A4E8CB
    .word 0x632DF2A4
    .word 0xE8FF633C
    .word 0xF2A2E933
    .word 0x634CF2A3
    .word 0xE967635B
    .word 0xF2A6E99B
    .word 0x636BF2A9
    .word 0xE9CF637A
    .word 0xF2AAEA02
    .word 0x638AF2A9
    .word 0xEA366399
    .word 0xF2A7EA6A
    .word 0x63A9F2AA
    .word 0xEA9D63B9
    .word 0xF2AEEAD0
    .word 0x63C9F2B0
    .word 0xEB0463D9
    .word 0xF2B1EB37
    .word 0x63E9F2B1
    .word 0xEB6A63F9
    .word 0xF2B1EB9E
    .word 0x6409F2B3
    .word 0xEBD16419
    .word 0xF2B5EC04
    .word 0x6429F2B4
    .word 0xEC376439
    .word 0xF2B2EC6A
    .word 0x644AF2AF
    .word 0xEC9D645A
    .word 0xF2AAECD0
    .word 0x646AF2A4
    .word 0xED03647A
    .word 0xF2A0ED36
    .word 0x648BF29E
    .word 0xED6A649C
    .word 0xF29BED9D
    .word 0x64ADF296
    .word 0xEDD064BD
    .word 0xF28FEE04
    .word 0x64CEF28B
    .word 0xEE3864E0
    .word 0xF289EE6B
    .word 0x64F1F286
    .word 0xEE9F6502
    .word 0xF281EED3
    .word 0x6514F27A
    .word 0xEF076525
    .word 0xF273EF3B
    .word 0x6537F271
    .word 0xEF6F6549
    .word 0xF270EFA3
    .word 0x655BF26E
    .word 0xEFD8656D
    .word 0xF26AF00C
    .word 0x6580F265
    .word 0xF0406592
    .word 0xF25EF075
    .word 0x65A4F256
    .word 0xF0A965B6
    .word 0xF252F0DE
    .word 0x65C9F250
    .word 0xF11365DC
    .word 0xF24DF148
    .word 0x65EFF249
    .word 0xF17D6602
    .word 0xF243F1B2
    .word 0x6614F23C
    .word 0xF1E76627
    .word 0xF233F21C
    .word 0x663AF22F
    .word 0xF251664E
    .word 0xF22EF287
    .word 0x6662F22B
    .word 0xF2BD6675
    .word 0xF227F2F2
    .word 0x6689F222
    .word 0xF328669C
    .word 0xF21BF35E
    .word 0x66B0F212
    .word 0xF39366C4
    .word 0xF208F3C9
    .word 0x66D7F1FD
    .word 0xF3FF66EB
    .word 0xF1F0F434
    .word 0x66FEF1E2
    .word 0xF46A6712
    .word 0xF1D2F4A0
    .word 0x6726F1C6
    .word 0xF4D6673B
    .word 0xF1BFF50E
    .word 0x674FF1B6
    .word 0xF5456764
    .word 0xF1ACF57D
    .word 0x6779F1A0
    .word 0xF5B4678D
    .word 0xF193F5EC
    .word 0x67A2F185
    .word 0xF62467B7
    .word 0xF175F65B
    .word 0x67CBF163
    .word 0xF69367E1
    .word 0xF158F6CB
    .word 0x67F3F154
    .word 0xF70667F4
    .word 0xF15EF743
    .word 0x67F6F165
    .word 0xF78067F7
    .word 0xF16CF7BD
    .word 0x67F8F171
    .word 0xF7FA67FA
    .word 0xF174F836
    .word 0x67FBF176
    .word 0xF87367FC
    .word 0xF177F8B0
    .word 0x67FEF176
    .word 0xF8ED67FF
    .word 0xF174F92A
    .word 0x6800F170
    .word 0xF9676802
    .word 0xF16BF9A4
    .word 0x6803F164
    .word 0xF9E16804
    .word 0xF15CFA1E
    .word 0x6806F153
    .word 0xFA5B6807
    .word 0xF148FA98
    .word 0x6808F13B
    .word 0xFAD5680A
    .word 0xF12DFB12
    .word 0x680BF11E
    .word 0xFB4F680C
    .word 0xF10EFB8C
    .word 0x680EF0FB
    .word 0xFBC9680F
    .word 0xF0E8FC05
    .word 0x6810F0D3
    .word 0xFC426812
    .word 0xF0BCFC7F
    .word 0x6813F0A4
    .word 0xFCBC6814
    .word 0xF08BFCF9
    .word 0x6806F073
    .word 0xFD3467ED
    .word 0xF05FFD6D
    .word 0x67D3F049
    .word 0xFDA767BA
    .word 0xF031FDE0
    .word 0x67A0F019
    .word 0xFE196787
    .word 0xEFFFFE53
    .word 0x676DEFE3
    .word 0xFE8C6754
    .word 0xEFC6FEC5
    .word 0x673AEFA8
    .word 0xFEFF6721
    .word 0xEF88FF38
    .word 0x6707EF66
    .word 0xFF7166EE
    .word 0xEF44FFAB
    .word 0x66D4EF1F
    .word 0xFFE466BB
    .word 0xEEFA001C
    .word 0x66A1EED3
    .word 0x00566688
    .word 0xEEB40092
    .word 0x6671EEB2
    .word 0x00D96659
    .word 0xEEAF0120
    .word 0x6641EEAB
    .word 0x0167662A
    .word 0xEEA501AD
    .word 0x6612EE9D
    .word 0x01F465FA
    .word 0xEE94023B
    .word 0x65E3EE8A
    .word 0x028265CB
    .word 0xEE7E02C9
    .word 0x65B3EE71
    .word 0x030F659C
    .word 0xEE630356
    .word 0x6584EE53
    .word 0x039D656C
    .word 0xEE4103E4
    .word 0x6555EE2E
    .word 0x042B653D
    .word 0xEE1A0471
    .word 0x6525EE04
    .word 0x04B8650E
    .word 0xEDED04FF
    .word 0x64F6EDD4
    .word 0x054664DE
    .word 0xEDBA058D
    .word 0x64C7ED9F
    .word 0x05D464AF
    .word 0xED82061A
    .word 0x6497ED63
    .word 0x06616480
    .word 0xED4306A8
    .word 0x6468ED22
    .word 0x06EF6450
    .word 0xECFF0736
    .word 0x6439ECDB
    .word 0x077C6421
    .word 0xECB507C3
    .word 0x6409EC8E
    .word 0x080A63F2
    .word 0xEC660851
    .word 0x63DAEC3C
    .word 0x089863C2
    .word 0xEC1008DE
    .word 0x639FEBED
    .word 0x0924636A
    .word 0xEBDB0966
    .word 0x6335EBC8
    .word 0x09A86300
    .word 0xEBB309EA
    .word 0x62CBEB9C
    .word 0x0A2C6296
    .word 0xEB840A6E
    .word 0x6260EB6B
    .word 0x0AB0622B
    .word 0xEB500AF3
    .word 0x61F6EB34
    .word 0x0B3561C1
    .word 0xEB170B77
    .word 0x618CEAF8
    .word 0x0BB96156
    .word 0xEAD70BFB
    .word 0x6121EAB5
    .word 0x0C3D60EB
    .word 0xEA980C7E
    .word 0x60ABEAC3
    .word 0x0CA6606B
    .word 0xEAEC0CCD
    .word 0x602AEB14
    .word 0x0CF55FEA
    .word 0xEB3B0D1D
    .word 0x5FA9EB60
    .word 0x0D455F69
    .word 0xEB840D6C
    .word 0x5F29EBA6
    .word 0x0D945EE8
    .word 0xEBC70DBC
    .word 0x5EA8EBE6
    .word 0x0DE45E67
    .word 0xEC040E0B
    .word 0x5E27EC21
    .word 0x0E335DE7
    .word 0xEC3C0E5B
    .word 0x5DA6EC55
    .word 0x0E835D66
    .word 0xEC6E0EAA
    .word 0x5D25EC84
    .word 0x0ED25CE5
    .word 0xEC9A0EFA
    .word 0x5CA5ECAE
    .word 0x0F225C64
    .word 0xECC00F49
    .word 0x5C24ECD1
    .word 0x0F715BE4
    .word 0xECE10F99
    .word 0x5BA3ECEF
    .word 0x0FC15B63
    .word 0xECFC0FE8
    .word 0x5B22ED07
    .word 0x10105AE2
    .word 0xED111038
    .word 0x5AA9ED1D
    .word 0x10615AAF
    .word 0xED46109B
    .word 0x5AB5ED6D
    .word 0x10D45ABC
    .word 0xED93110E
    .word 0x5AC2EDB7
    .word 0x11485AC9
    .word 0xEDDA1181
    .word 0x5ACFEDFB
    .word 0x11BB5AD6
    .word 0xEE1B11F4
    .word 0x5ADCEE39
    .word 0x122E5AE2
    .word 0xEE561267
    .word 0x5AE9EE72
    .word 0x12A15AEF
    .word 0xEE8C12DA
    .word 0x5AF6EEA5
    .word 0x13145AFC
    .word 0xEEBC134D
    .word 0x5B03EED2
    .word 0x13875B09
    .word 0xEEE713C0
    .word 0x5B10EEFA
    .word 0x13FA5B16
    .word 0xEF0B1433
    .word 0x5B1CEF1B
    .word 0x146D5B23
    .word 0xEF2A14A6
    .word 0x5B29EF37
    .word 0x14E05B30
    .word 0xEF43151A
    .word 0x5B36EF4D
    .word 0x15535B3D
    .word 0xEF56158D
    .word 0x5B43EF5E
    .word 0x15C65B49
    .word 0xEF641600
    .word 0x5B50EF68
    .word 0x16395B56
    .word 0xEF6B1673
    .word 0x5B5DEF6D
    .word 0x16AC5B63
    .word 0xEF6D16E6
    .word 0x5B6AEF6C
    .word 0x171F5B70
    .word 0xEF691759
    .word 0x5B77EF65
    .word 0x17925B7D
    .word 0xEF6017CC
    .word 0x5B69EF69
    .word 0x17F35B38
    .word 0xEF7D1805
    .word 0x5B07EF90
    .word 0x18185AD6
    .word 0xEFA2182A
    .word 0x5AA6EFB2
    .word 0x183D5A75
    .word 0xEFC1184F
    .word 0x5A44EFCE
    .word 0x18625A13
    .word 0xEFDA1874
    .word 0x59E2EFE4
    .word 0x188759B1
    .word 0xEFED1899
    .word 0x5980EFF4
    .word 0x18AC594F
    .word 0xEFFB18BE
    .word 0x591FEFFF
    .word 0x18D158EE
    .word 0xF00218E3
    .word 0x58BDF004
    .word 0x18F6588C
    .word 0xF0041908
    .word 0x585BF003
    .word 0x191B582A
    .word 0xF001192D
    .word 0x57F9EFFD
    .word 0x194057C8
    .word 0xEFF71952
    .word 0x5798EFF0
    .word 0x19655767
    .word 0xEFE81977
    .word 0x5736EFDE
    .word 0x198A5705
    .word 0xEFD3199C
    .word 0x56D4EFC7
    .word 0x19AF56A3
    .word 0xEFB819C1
    .word 0x5672EFA9
    .word 0x19D45641
    .word 0xEF9819E6
    .word 0x5611EF86
    .word 0x19F955E0
    .word 0xEF721A0B
    .word 0x55AFEF5C
    .word 0x1A1E557E
    .word 0xEF461A30
    .word 0x554DEF2E
    .word 0x1A43551C
    .word 0xEF141A55
    .word 0x54EBEEF9
    .word 0x1A6854BA
    .word 0xEEDC1A7A
    .word 0x548AEEBF
    .word 0x1A8D5459
    .word 0xEE9F1A9F
    .word 0x5428EE7E
    .word 0x1AB253F7
    .word 0xEE5C1AC4
    .word 0x53C6EE38
    .word 0x1AD75395
    .word 0xEE131AE9
    .word 0x5364EDED
    .word 0x1AFC5333
    .word 0xEDC51B0E
    .word 0x5303ED9B
    .word 0x1B2152D2
    .word 0xED701B33
    .word 0x52A1ED44
    .word 0x1B465270
    .word 0xED161B58
    .word 0x523FECE7
    .word 0x1B6B520E
    .word 0xECB61B7D
    .word 0x51DDEC84
    .word 0x1B9051AC
    .word 0xEC511BA2
    .word 0x517CEC1C
    .word 0x1BB5514B
    .word 0xEBE61BC7
    .word 0x511AEBAE
    .word 0x1BDA50E9
    .word 0xEB741BEC
    .word 0x50B8EB3A
    .word 0x1BFF5087
    .word 0xEAFE1C11
    .word 0x5056EAC0
    .word 0x1C245025
    .word 0xEA811C36
    .word 0x4FF5EA40
    .word 0x1C494FC4
    .word 0xE9FE1C5B
    .word 0x4F93E9BB
    .word 0x1C6E4F62
    .word 0xE9761C80
    .word 0x4F31E930
    .word 0x1C934F00
    .word 0xE8E81CA5
    .word 0x4ECFE89F
    .word 0x1CB84E9E
    .word 0xE8551CCA
    .word 0x4E6EE809
    .word 0x1CDD4E3D
    .word 0xE7BB1CEF
    .word 0x4E0CE76C
    .word 0x1D024DDB
    .word 0xE71C1D14
    .word 0x4DAAE6CA
    .word 0x1D274D79
    .word 0xE6771D39
    .word 0x4D48E622
    .word 0x1D4C4D17
    .word 0xE5CC1D5E
    .word 0x4CE7E575
    .word 0x1D714CB6
    .word 0xE51C1D83
    .word 0x4C85E4C1
    .word 0x1D964C54
    .word 0xE4661DA8
    .word 0x4C23E408
    .word 0x1DBB4BF2
    .word 0xE3AA1DCD
data_1884:
    .word 0x04160000
    .word 0x00000000
    .word 0x00000000
