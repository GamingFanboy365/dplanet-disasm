# DLL 703 (id 0x81EE): KT_RexFloorSwit (objects: KT_RexFloorSwit)
# text 0xB30, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   KT_RexFloorSwit_ctor
dll_dtor   KT_RexFloorSwit_dtor
dll_export KT_RexFloorSwit_setup  # 0
dll_export KT_RexFloorSwit_control  # 1
dll_export KT_RexFloorSwit_update  # 2
dll_export KT_RexFloorSwit_print  # 3
dll_export KT_RexFloorSwit_free  # 4
dll_export KT_RexFloorSwit_getModelFlags  # 5
dll_export KT_RexFloorSwit_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFindTexture, 0x14
got_import D_8008C958, 0x18
got_import gDLL_partfx, 0x1C
got_import bitTableSet, 0x20
got_import gDLL_amsfx, 0x24
got_import objSetNextTint, 0x28
got_import objDrawModel, 0x2C
got_import gDLL_curves, 0x30
dll_gp_relocs
    .word KT_RexFloorSwit_setup
    .word KT_RexFloorSwit_control
    .word KT_RexFloorSwit_print
    .word KT_RexFloorSwit_free
    .word KT_RexFloorSwit_moveToCurve
dll_data_relocs
dll_got_end

dll_text

glabel KT_RexFloorSwit_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KT_RexFloorSwit_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel KT_RexFloorSwit_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x24($sp)
/* 003C */ addiu  $v1, $zero, 0x1
/* 0040 */ lbu    $t6, 0x18($a2)
/* 0044 */ sw     $v1, 0xE0($a0)
/* 0048 */ sw     $v1, 0xDC($a0)
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ sh     $t7, 0x0($a0)
/* 0054 */ lbu    $t8, 0x19($a2)
/* 0058 */ lw     $v0, 0xB8($a0)
/* 005C */ lui    $at, 0x4F80
/* 0060 */ mtc1   $t8, $f4
/* 0064 */ bgez   $t8, .L78
/* 0068 */ cvt.s.w $f6, $f4
/* 006C */ mtc1   $at, $f8
/* 0070 */ nop
/* 0074 */ add.s  $f6, $f6, $f8
.L78:
/* 0078 */ lw     $t9, GOT_text($gp)
/* 007C */ swc1   $f6, 0xC($v0)
/* 0080 */ or     $a1, $zero, $zero
/* 0084 */ addiu  $t9, $t9, %lo(KT_RexFloorSwit_moveToCurve)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ lw     $ra, 0x1C($sp)
/* 0098 */ addiu  $sp, $sp, 0x20
/* 009C */ jr     $ra
/* 00A0 */ nop

# export 1
glabel KT_RexFloorSwit_control
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x58
/* 00B4 */ sw     $s1, 0x2C($sp)
/* 00B8 */ or     $s1, $a0, $zero
/* 00BC */ sw     $ra, 0x34($sp)
/* 00C0 */ sw     $gp, 0x30($sp)
/* 00C4 */ sw     $s0, 0x28($sp)
/* 00C8 */ lw     $t6, 0xDC($s1)
/* 00CC */ lw     $v0, 0x4C($s1)
/* 00D0 */ lw     $s0, 0xB8($s1)
/* 00D4 */ sw     $t6, 0xE0($s1)
/* 00D8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00DC */ lh     $a0, 0x1C($v0)
/* 00E0 */ sw     $v0, 0x54($sp)
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x30($sp)
/* 00F0 */ sw     $v0, 0xDC($s1)
/* 00F4 */ or     $a0, $s1, $zero
/* 00F8 */ lw     $t9, GOT_objFindTexture($gp)
/* 00FC */ or     $a1, $zero, $zero
/* 0100 */ or     $a2, $zero, $zero
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ sw     $v0, 0x3C($sp)
/* 0110 */ lw     $t7, 0xDC($s1)
/* 0114 */ lw     $gp, 0x30($sp)
/* 0118 */ slti   $at, $t7, 0x2
/* 011C */ beql   $at, $zero, .L1EC
/* 0120 */ lw     $t7, 0xE0($s1)
/* 0124 */ sw     $zero, 0x0($v0)
/* 0128 */ lw     $v1, 0xDC($s1)
/* 012C */ bnez   $v1, .L150
/* 0130 */ nop
/* 0134 */ lw     $t8, 0xE0($s1)
/* 0138 */ beqz   $t8, .L150
/* 013C */ nop
/* 0140 */ lbu    $t9, 0x14($s0)
/* 0144 */ ori    $t0, $t9, 0x4
/* 0148 */ sb     $t0, 0x14($s0)
/* 014C */ lw     $v1, 0xDC($s1)
.L150:
/* 0150 */ beql   $v1, $zero, .L1D4
/* 0154 */ lbu    $t5, 0x14($s0)
/* 0158 */ lw     $t1, 0xE0($s1)
/* 015C */ bnel   $t1, $zero, .L1D4
/* 0160 */ lbu    $t5, 0x14($s0)
/* 0164 */ lbu    $t2, 0x14($s0)
/* 0168 */ lw     $v0, 0x54($sp)
/* 016C */ lui    $at, 0x4F80
/* 0170 */ ori    $t3, $t2, 0x2
/* 0174 */ sb     $t3, 0x14($s0)
/* 0178 */ lbu    $t4, 0x1F($v0)
/* 017C */ lwc1   $f4, 0xC($v0)
/* 0180 */ mtc1   $t4, $f6
/* 0184 */ bgez   $t4, .L198
/* 0188 */ cvt.s.w $f8, $f6
/* 018C */ mtc1   $at, $f10
/* 0190 */ nop
/* 0194 */ add.s  $f8, $f8, $f10
.L198:
/* 0198 */ sub.s  $f16, $f4, $f8
/* 019C */ addiu  $a0, $zero, 0x572
/* 01A0 */ swc1   $f16, 0x10($s1)
/* 01A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x30($sp)
/* 01B4 */ or     $a0, $s1, $zero
/* 01B8 */ srl    $a1, $v0, 1
/* 01BC */ lw     $t9, GOT_text($gp)
/* 01C0 */ addiu  $t9, $t9, %lo(KT_RexFloorSwit_moveToCurve)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x30($sp)
/* 01D0 */ lbu    $t5, 0x14($s0)
.L1D4:
/* 01D4 */ andi   $t6, $t5, 0x6
/* 01D8 */ bnel   $t6, $zero, .L27C
/* 01DC */ lb     $t5, 0x8($s0)
/* 01E0 */ b      .L950
/* 01E4 */ lw     $ra, 0x34($sp)
/* 01E8 */ lw     $t7, 0xE0($s1)
.L1EC:
/* 01EC */ addiu  $t8, $zero, 0x100
/* 01F0 */ beql   $t7, $zero, .L210
/* 01F4 */ lbu    $t1, 0x14($s0)
/* 01F8 */ sw     $t8, 0x0($v0)
/* 01FC */ lbu    $t9, 0x14($s0)
/* 0200 */ andi   $t0, $t9, 0xFFFE
/* 0204 */ b      .L278
/* 0208 */ sb     $t0, 0x14($s0)
/* 020C */ lbu    $t1, 0x14($s0)
.L210:
/* 0210 */ lui    $at, 0x4F80
/* 0214 */ ori    $t2, $t1, 0x2
/* 0218 */ sb     $t2, 0x14($s0)
/* 021C */ lw     $t3, 0x54($sp)
/* 0220 */ lbu    $t4, 0x1F($t3)
/* 0224 */ lwc1   $f18, 0xC($t3)
/* 0228 */ mtc1   $t4, $f6
/* 022C */ bgez   $t4, .L240
/* 0230 */ cvt.s.w $f10, $f6
/* 0234 */ mtc1   $at, $f4
/* 0238 */ nop
/* 023C */ add.s  $f10, $f10, $f4
.L240:
/* 0240 */ sub.s  $f8, $f18, $f10
/* 0244 */ addiu  $a0, $zero, 0x572
/* 0248 */ swc1   $f8, 0x10($s1)
/* 024C */ lw     $t9, GOT_bitTableGet($gp)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x30($sp)
/* 025C */ or     $a0, $s1, $zero
/* 0260 */ srl    $a1, $v0, 1
/* 0264 */ lw     $t9, GOT_text($gp)
/* 0268 */ addiu  $t9, $t9, %lo(KT_RexFloorSwit_moveToCurve)
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x30($sp)
.L278:
/* 0278 */ lb     $t5, 0x8($s0)
.L27C:
/* 027C */ addiu  $t6, $t5, -0x1
/* 0280 */ sb     $t6, 0x8($s0)
/* 0284 */ lb     $t7, 0x8($s0)
/* 0288 */ bgezl  $t7, .L298
/* 028C */ lw     $t8, 0x58($s1)
/* 0290 */ sb     $zero, 0x8($s0)
/* 0294 */ lw     $t8, 0x58($s1)
.L298:
/* 0298 */ lb     $t9, 0x10F($t8)
/* 029C */ blezl  $t9, .L2C0
/* 02A0 */ sb     $zero, 0x4B($sp)
/* 02A4 */ lw     $t0, 0xDC($s1)
/* 02A8 */ addiu  $at, $zero, 0x2
/* 02AC */ addiu  $t1, $zero, 0x5
/* 02B0 */ bnel   $t0, $at, .L2C0
/* 02B4 */ sb     $zero, 0x4B($sp)
/* 02B8 */ sb     $t1, 0x8($s0)
/* 02BC */ sb     $zero, 0x4B($sp)
.L2C0:
/* 02C0 */ lbu    $v1, 0x14($s0)
/* 02C4 */ lw     $t3, 0x54($sp)
/* 02C8 */ andi   $t2, $v1, 0x4
/* 02CC */ beqz   $t2, .L3A0
/* 02D0 */ andi   $t1, $v1, 0x2
/* 02D4 */ lbu    $t4, 0x1F($t3)
/* 02D8 */ lwc1   $f16, 0xC($t3)
/* 02DC */ lui    $at, 0x4F80
/* 02E0 */ mtc1   $t4, $f6
/* 02E4 */ bgez   $t4, .L2F8
/* 02E8 */ cvt.s.w $f4, $f6
/* 02EC */ mtc1   $at, $f18
/* 02F0 */ nop
/* 02F4 */ add.s  $f4, $f4, $f18
.L2F8:
/* 02F8 */ sub.s  $f0, $f16, $f4
/* 02FC */ lwc1   $f2, 0x10($s1)
/* 0300 */ c.lt.s $f0, $f2
/* 0304 */ nop
/* 0308 */ bc1fl  .L5F4
/* 030C */ andi   $t3, $v1, 0x8
/* 0310 */ lw     $at, GOT_ro($gp)
/* 0314 */ addiu  $t7, $zero, 0x1
/* 0318 */ lwc1   $f10, %lo(ro_1C)($at)
/* 031C */ lw     $at, GOT_D_8008C958($gp)
/* 0320 */ lwc1   $f8, 0x0($at)
/* 0324 */ mul.s  $f6, $f10, $f8
/* 0328 */ sub.s  $f18, $f2, $f6
/* 032C */ swc1   $f18, 0x10($s1)
/* 0330 */ lwc1   $f16, 0x10($s1)
/* 0334 */ c.le.s $f16, $f0
/* 0338 */ nop
/* 033C */ bc1f   .L35C
/* 0340 */ nop
/* 0344 */ swc1   $f0, 0x10($s1)
/* 0348 */ lbu    $t5, 0x14($s0)
/* 034C */ andi   $t6, $t5, 0xFFFB
/* 0350 */ sb     $t6, 0x14($s0)
/* 0354 */ b      .L5F0
/* 0358 */ andi   $v1, $t6, 0xFF
.L35C:
/* 035C */ lw     $t9, GOT_gDLL_partfx($gp)
/* 0360 */ addiu  $t8, $zero, -0x1
/* 0364 */ sb     $t7, 0x4B($sp)
/* 0368 */ lw     $t9, 0x0($t9)
/* 036C */ sw     $t8, 0x10($sp)
/* 0370 */ sw     $zero, 0x14($sp)
/* 0374 */ lw     $t0, 0x0($t9)
/* 0378 */ or     $a0, $s1, $zero
/* 037C */ addiu  $a1, $zero, 0x488
/* 0380 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0384 */ or     $a2, $zero, $zero
/* 0388 */ addiu  $a3, $zero, 0x2
/* 038C */ jalr   $t9
/* 0390 */ nop
/* 0394 */ lw     $gp, 0x30($sp)
/* 0398 */ b      .L5F0
/* 039C */ lbu    $v1, 0x14($s0)
.L3A0:
/* 03A0 */ beqz   $t1, .L458
/* 03A4 */ lw     $t2, 0x54($sp)
/* 03A8 */ lwc1   $f2, 0x10($s1)
/* 03AC */ lwc1   $f4, 0xC($t2)
/* 03B0 */ c.lt.s $f2, $f4
/* 03B4 */ nop
/* 03B8 */ bc1fl  .L5F4
/* 03BC */ andi   $t3, $v1, 0x8
/* 03C0 */ lw     $at, GOT_ro($gp)
/* 03C4 */ addiu  $t6, $zero, 0x1
/* 03C8 */ lwc1   $f10, %lo(ro_20)($at)
/* 03CC */ lw     $at, GOT_D_8008C958($gp)
/* 03D0 */ lwc1   $f8, 0x0($at)
/* 03D4 */ mul.s  $f6, $f10, $f8
/* 03D8 */ add.s  $f18, $f2, $f6
/* 03DC */ swc1   $f18, 0x10($s1)
/* 03E0 */ lw     $t3, 0x54($sp)
/* 03E4 */ lwc1   $f16, 0x10($s1)
/* 03E8 */ lwc1   $f0, 0xC($t3)
/* 03EC */ c.le.s $f0, $f16
/* 03F0 */ nop
/* 03F4 */ bc1f   .L414
/* 03F8 */ nop
/* 03FC */ swc1   $f0, 0x10($s1)
/* 0400 */ lbu    $t4, 0x14($s0)
/* 0404 */ andi   $t5, $t4, 0xFFFD
/* 0408 */ sb     $t5, 0x14($s0)
/* 040C */ b      .L5F0
/* 0410 */ andi   $v1, $t5, 0xFF
.L414:
/* 0414 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0418 */ addiu  $t7, $zero, -0x1
/* 041C */ sb     $t6, 0x4B($sp)
/* 0420 */ lw     $t8, 0x0($t8)
/* 0424 */ sw     $t7, 0x10($sp)
/* 0428 */ sw     $zero, 0x14($sp)
/* 042C */ lw     $t0, 0x0($t8)
/* 0430 */ or     $a0, $s1, $zero
/* 0434 */ addiu  $a1, $zero, 0x488
/* 0438 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 043C */ or     $a2, $zero, $zero
/* 0440 */ addiu  $a3, $zero, 0x2
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x30($sp)
/* 0450 */ b      .L5F0
/* 0454 */ lbu    $v1, 0x14($s0)
.L458:
/* 0458 */ lb     $t1, 0x8($s0)
/* 045C */ andi   $t2, $v1, 0x1
/* 0460 */ lui    $at, 0x3E00
/* 0464 */ beql   $t1, $zero, .L5A4
/* 0468 */ mtc1   $at, $f8
/* 046C */ bnez   $t2, .L5A0
/* 0470 */ lw     $v0, 0x54($sp)
/* 0474 */ lbu    $t3, 0x1E($v0)
/* 0478 */ lwc1   $f4, 0xC($v0)
/* 047C */ lui    $at, 0x4F80
/* 0480 */ mtc1   $t3, $f10
/* 0484 */ bgez   $t3, .L498
/* 0488 */ cvt.s.w $f8, $f10
/* 048C */ mtc1   $at, $f6
/* 0490 */ nop
/* 0494 */ add.s  $f8, $f8, $f6
.L498:
/* 0498 */ sub.s  $f0, $f4, $f8
/* 049C */ lwc1   $f2, 0x10($s1)
/* 04A0 */ mtc1   $zero, $f8
/* 04A4 */ lui    $at, 0x3E00
/* 04A8 */ c.lt.s $f0, $f2
/* 04AC */ nop
/* 04B0 */ bc1fl  .L4F8
/* 04B4 */ lwc1   $f0, 0xC($s0)
/* 04B8 */ mtc1   $at, $f18
/* 04BC */ lw     $at, GOT_D_8008C958($gp)
/* 04C0 */ addiu  $t4, $zero, 0x1
/* 04C4 */ lwc1   $f16, 0x0($at)
/* 04C8 */ mul.s  $f10, $f18, $f16
/* 04CC */ sub.s  $f6, $f2, $f10
/* 04D0 */ swc1   $f6, 0x10($s1)
/* 04D4 */ lwc1   $f4, 0x10($s1)
/* 04D8 */ c.lt.s $f4, $f0
/* 04DC */ nop
/* 04E0 */ bc1fl  .L4F4
/* 04E4 */ sb     $t4, 0x4B($sp)
/* 04E8 */ b      .L4F4
/* 04EC */ swc1   $f0, 0x10($s1)
/* 04F0 */ sb     $t4, 0x4B($sp)
.L4F4:
/* 04F4 */ lwc1   $f0, 0xC($s0)
.L4F8:
/* 04F8 */ c.lt.s $f0, $f8
/* 04FC */ nop
/* 0500 */ bc1f   .L588
/* 0504 */ nop
/* 0508 */ lbu    $t5, 0x19($v0)
/* 050C */ lui    $at, 0x4F80
/* 0510 */ mtc1   $t5, $f18
/* 0514 */ bgez   $t5, .L528
/* 0518 */ cvt.s.w $f16, $f18
/* 051C */ mtc1   $at, $f10
/* 0520 */ nop
/* 0524 */ add.s  $f16, $f16, $f10
.L528:
/* 0528 */ swc1   $f16, 0xC($s0)
/* 052C */ lw     $t9, GOT_bitTableGet($gp)
/* 0530 */ lh     $a0, 0x1A($v0)
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ andi   $t6, $v0, 0xFF
/* 0540 */ slti   $at, $t6, 0xF
/* 0544 */ lw     $gp, 0x30($sp)
/* 0548 */ beqz   $at, .L578
/* 054C */ andi   $a1, $v0, 0xFF
/* 0550 */ lw     $t9, GOT_bitTableSet($gp)
/* 0554 */ lw     $t7, 0x54($sp)
/* 0558 */ addiu  $a1, $a1, 0x1
/* 055C */ andi   $t8, $a1, 0xFF
/* 0560 */ or     $a1, $t8, $zero
/* 0564 */ jalr   $t9
/* 0568 */ lh     $a0, 0x1A($t7)
/* 056C */ lw     $gp, 0x30($sp)
/* 0570 */ b      .L588
/* 0574 */ lwc1   $f0, 0xC($s0)
.L578:
/* 0578 */ lbu    $t0, 0x14($s0)
/* 057C */ lwc1   $f0, 0xC($s0)
/* 0580 */ ori    $t9, $t0, 0x9
/* 0584 */ sb     $t9, 0x14($s0)
.L588:
/* 0588 */ lw     $at, GOT_D_8008C958($gp)
/* 058C */ lbu    $v1, 0x14($s0)
/* 0590 */ lwc1   $f6, 0x0($at)
/* 0594 */ sub.s  $f4, $f0, $f6
/* 0598 */ b      .L5F0
/* 059C */ swc1   $f4, 0xC($s0)
.L5A0:
/* 05A0 */ mtc1   $at, $f8
.L5A4:
/* 05A4 */ lw     $at, GOT_D_8008C958($gp)
/* 05A8 */ lwc1   $f16, 0x10($s1)
/* 05AC */ addiu  $t2, $zero, 0x1
/* 05B0 */ lwc1   $f18, 0x0($at)
/* 05B4 */ mul.s  $f10, $f8, $f18
/* 05B8 */ add.s  $f6, $f16, $f10
/* 05BC */ swc1   $f6, 0x10($s1)
/* 05C0 */ lw     $t1, 0x54($sp)
/* 05C4 */ lwc1   $f4, 0x10($s1)
/* 05C8 */ lwc1   $f0, 0xC($t1)
/* 05CC */ c.lt.s $f0, $f4
/* 05D0 */ nop
/* 05D4 */ bc1fl  .L5EC
/* 05D8 */ sb     $t2, 0x4B($sp)
/* 05DC */ swc1   $f0, 0x10($s1)
/* 05E0 */ b      .L5F0
/* 05E4 */ lbu    $v1, 0x14($s0)
/* 05E8 */ sb     $t2, 0x4B($sp)
.L5EC:
/* 05EC */ lbu    $v1, 0x14($s0)
.L5F0:
/* 05F0 */ andi   $t3, $v1, 0x8
.L5F4:
/* 05F4 */ beql   $t3, $zero, .L6BC
/* 05F8 */ lb     $t7, 0x8($s0)
/* 05FC */ lw     $t9, GOT_bitTableGet($gp)
/* 0600 */ addiu  $a0, $zero, 0x55A
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ beqz   $v0, .L648
/* 0610 */ lw     $gp, 0x30($sp)
/* 0614 */ lw     $t9, GOT_bitTableSet($gp)
/* 0618 */ addiu  $a0, $zero, 0x55A
/* 061C */ or     $a1, $zero, $zero
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $gp, 0x30($sp)
/* 062C */ addiu  $a0, $zero, 0x55B
/* 0630 */ addiu  $a1, $zero, 0x1
/* 0634 */ lw     $t9, GOT_bitTableSet($gp)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ b      .L678
/* 0644 */ lw     $gp, 0x30($sp)
.L648:
/* 0648 */ lw     $t9, GOT_bitTableSet($gp)
/* 064C */ addiu  $a0, $zero, 0x55A
/* 0650 */ addiu  $a1, $zero, 0x1
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lw     $gp, 0x30($sp)
/* 0660 */ addiu  $a0, $zero, 0x55B
/* 0664 */ or     $a1, $zero, $zero
/* 0668 */ lw     $t9, GOT_bitTableSet($gp)
/* 066C */ jalr   $t9
/* 0670 */ nop
/* 0674 */ lw     $gp, 0x30($sp)
.L678:
/* 0678 */ lw     $t9, GOT_bitTableSet($gp)
/* 067C */ addiu  $a0, $zero, 0x55C
/* 0680 */ addiu  $a1, $zero, 0x1
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ lbu    $t4, 0x14($s0)
/* 0690 */ lw     $gp, 0x30($sp)
/* 0694 */ or     $a1, $zero, $zero
/* 0698 */ andi   $t5, $t4, 0xFFF7
/* 069C */ sb     $t5, 0x14($s0)
/* 06A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 06A4 */ lw     $t6, 0x54($sp)
/* 06A8 */ jalr   $t9
/* 06AC */ lh     $a0, 0x1A($t6)
/* 06B0 */ b      .L6E0
/* 06B4 */ lw     $gp, 0x30($sp)
/* 06B8 */ lb     $t7, 0x8($s0)
.L6BC:
/* 06BC */ lb     $t8, 0x9($s0)
/* 06C0 */ beql   $t7, $t8, .L6E4
/* 06C4 */ lb     $t9, 0x4B($sp)
/* 06C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 06CC */ lw     $t0, 0x54($sp)
/* 06D0 */ or     $a1, $zero, $zero
/* 06D4 */ jalr   $t9
/* 06D8 */ lh     $a0, 0x1A($t0)
/* 06DC */ lw     $gp, 0x30($sp)
.L6E0:
/* 06E0 */ lb     $t9, 0x4B($sp)
.L6E4:
/* 06E4 */ beql   $t9, $zero, .L738
/* 06E8 */ lw     $a0, 0x0($s0)
/* 06EC */ lw     $t1, 0x0($s0)
/* 06F0 */ bnel   $t1, $zero, .L764
/* 06F4 */ lw     $t6, 0xDC($s1)
/* 06F8 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 06FC */ sw     $zero, 0x10($sp)
/* 0700 */ sw     $zero, 0x14($sp)
/* 0704 */ lw     $t2, 0x0($t2)
/* 0708 */ sw     $zero, 0x18($sp)
/* 070C */ or     $a0, $s1, $zero
/* 0710 */ lw     $t3, 0x0($t2)
/* 0714 */ addiu  $a1, $zero, 0x6E2
/* 0718 */ addiu  $a2, $zero, 0x7F
/* 071C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0720 */ or     $a3, $s0, $zero
/* 0724 */ jalr   $t9
/* 0728 */ nop
/* 072C */ b      .L760
/* 0730 */ lw     $gp, 0x30($sp)
/* 0734 */ lw     $a0, 0x0($s0)
.L738:
/* 0738 */ beql   $a0, $zero, .L764
/* 073C */ lw     $t6, 0xDC($s1)
/* 0740 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0744 */ lw     $t4, 0x0($t4)
/* 0748 */ lw     $t5, 0x0($t4)
/* 074C */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $gp, 0x30($sp)
/* 075C */ sw     $zero, 0x0($s0)
.L760:
/* 0760 */ lw     $t6, 0xDC($s1)
.L764:
/* 0764 */ addiu  $at, $zero, 0x2
/* 0768 */ lw     $t5, 0x3C($sp)
/* 076C */ bnel   $t6, $at, .L8DC
/* 0770 */ lw     $v1, 0x0($t5)
/* 0774 */ lb     $t7, 0x8($s0)
/* 0778 */ lw     $t5, 0x3C($sp)
/* 077C */ beqz   $t7, .L820
/* 0780 */ nop
/* 0784 */ lwc1   $f0, 0x10($s0)
/* 0788 */ mtc1   $zero, $f8
/* 078C */ lui    $at, 0x4100
/* 0790 */ addiu  $t2, $zero, 0x400
/* 0794 */ c.eq.s $f8, $f0
/* 0798 */ nop
/* 079C */ bc1fl  .L7B8
/* 07A0 */ lw     $t8, 0x3C($sp)
/* 07A4 */ mtc1   $at, $f18
/* 07A8 */ nop
/* 07AC */ swc1   $f18, 0x10($s0)
/* 07B0 */ lwc1   $f0, 0x10($s0)
/* 07B4 */ lw     $t8, 0x3C($sp)
.L7B8:
/* 07B8 */ lw     $at, GOT_D_8008C958($gp)
/* 07BC */ lw     $t0, 0x0($t8)
/* 07C0 */ lwc1   $f6, 0x0($at)
/* 07C4 */ mtc1   $t0, $f16
/* 07C8 */ mul.s  $f4, $f6, $f0
/* 07CC */ cvt.s.w $f10, $f16
/* 07D0 */ add.s  $f8, $f10, $f4
/* 07D4 */ trunc.w.s $f18, $f8
/* 07D8 */ mfc1   $v0, $f18
/* 07DC */ nop
/* 07E0 */ slti   $at, $v0, 0x201
/* 07E4 */ bnel   $at, $zero, .L800
/* 07E8 */ slti   $at, $v0, 0x100
/* 07EC */ neg.s  $f16, $f0
/* 07F0 */ subu   $v0, $t2, $v0
/* 07F4 */ b      .L814
/* 07F8 */ swc1   $f16, 0x10($s0)
/* 07FC */ slti   $at, $v0, 0x100
.L800:
/* 0800 */ beqz   $at, .L814
/* 0804 */ addiu  $t3, $zero, 0x200
/* 0808 */ neg.s  $f6, $f0
/* 080C */ subu   $v0, $t3, $v0
/* 0810 */ swc1   $f6, 0x10($s0)
.L814:
/* 0814 */ lw     $t4, 0x3C($sp)
/* 0818 */ b      .L88C
/* 081C */ sw     $v0, 0x0($t4)
.L820:
/* 0820 */ lw     $at, GOT_D_8008C958($gp)
/* 0824 */ lw     $t9, 0x0($t5)
/* 0828 */ lwc1   $f0, 0x10($s0)
/* 082C */ lwc1   $f8, 0x0($at)
/* 0830 */ mtc1   $t9, $f10
/* 0834 */ addiu  $t7, $zero, 0x400
/* 0838 */ mul.s  $f18, $f8, $f0
/* 083C */ cvt.s.w $f4, $f10
/* 0840 */ add.s  $f16, $f4, $f18
/* 0844 */ trunc.w.s $f6, $f16
/* 0848 */ mfc1   $v0, $f6
/* 084C */ nop
/* 0850 */ slti   $at, $v0, 0x201
/* 0854 */ bnel   $at, $zero, .L870
/* 0858 */ slti   $at, $v0, 0x100
/* 085C */ neg.s  $f10, $f0
/* 0860 */ subu   $v0, $t7, $v0
/* 0864 */ b      .L884
/* 0868 */ swc1   $f10, 0x10($s0)
/* 086C */ slti   $at, $v0, 0x100
.L870:
/* 0870 */ beql   $at, $zero, .L888
/* 0874 */ lw     $t8, 0x3C($sp)
/* 0878 */ mtc1   $zero, $f8
/* 087C */ addiu  $v0, $zero, 0x100
/* 0880 */ swc1   $f8, 0x10($s0)
.L884:
/* 0884 */ lw     $t8, 0x3C($sp)
.L888:
/* 0888 */ sw     $v0, 0x0($t8)
.L88C:
/* 088C */ lbu    $t0, 0x14($s0)
/* 0890 */ andi   $t1, $t0, 0x6
/* 0894 */ bnel   $t1, $zero, .L948
/* 0898 */ lb     $t0, 0x8($s0)
/* 089C */ lw     $t3, GOT_gDLL_partfx($gp)
/* 08A0 */ addiu  $t2, $zero, -0x1
/* 08A4 */ sw     $t2, 0x10($sp)
/* 08A8 */ lw     $t3, 0x0($t3)
/* 08AC */ sw     $zero, 0x14($sp)
/* 08B0 */ or     $a0, $s1, $zero
/* 08B4 */ lw     $t4, 0x0($t3)
/* 08B8 */ addiu  $a1, $zero, 0x486
/* 08BC */ or     $a2, $zero, $zero
/* 08C0 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 08C4 */ addiu  $a3, $zero, 0x2
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ b      .L944
/* 08D4 */ lw     $gp, 0x30($sp)
/* 08D8 */ lw     $v1, 0x0($t5)
.L8DC:
/* 08DC */ beql   $v1, $zero, .L948
/* 08E0 */ lb     $t0, 0x8($s0)
/* 08E4 */ lw     $at, GOT_D_8008C958($gp)
/* 08E8 */ lwc1   $f0, 0x10($s0)
/* 08EC */ mtc1   $v1, $f4
/* 08F0 */ lwc1   $f16, 0x0($at)
/* 08F4 */ addiu  $t7, $zero, 0x400
/* 08F8 */ cvt.s.w $f18, $f4
/* 08FC */ mul.s  $f6, $f16, $f0
/* 0900 */ add.s  $f10, $f18, $f6
/* 0904 */ trunc.w.s $f8, $f10
/* 0908 */ mfc1   $v0, $f8
/* 090C */ nop
/* 0910 */ slti   $at, $v0, 0x201
/* 0914 */ bnel   $at, $zero, .L930
/* 0918 */ slti   $at, $v0, 0x100
/* 091C */ neg.s  $f4, $f0
/* 0920 */ subu   $v0, $t7, $v0
/* 0924 */ b      .L93C
/* 0928 */ swc1   $f4, 0x10($s0)
/* 092C */ slti   $at, $v0, 0x100
.L930:
/* 0930 */ beql   $at, $zero, .L940
/* 0934 */ lw     $t8, 0x3C($sp)
/* 0938 */ or     $v0, $zero, $zero
.L93C:
/* 093C */ lw     $t8, 0x3C($sp)
.L940:
/* 0940 */ sw     $v0, 0x0($t8)
.L944:
/* 0944 */ lb     $t0, 0x8($s0)
.L948:
/* 0948 */ sb     $t0, 0x9($s0)
/* 094C */ lw     $ra, 0x34($sp)
.L950:
/* 0950 */ lw     $s0, 0x28($sp)
/* 0954 */ lw     $s1, 0x2C($sp)
/* 0958 */ jr     $ra
/* 095C */ addiu  $sp, $sp, 0x58

# export 2
glabel KT_RexFloorSwit_update
/* 0960 */ sw     $a0, 0x0($sp)
/* 0964 */ jr     $ra
/* 0968 */ nop

# export 3
glabel KT_RexFloorSwit_print
/* 096C */ lui    $gp, 0x0
/* 0970 */ ori    $gp, $gp, 0x0
/* 0974 */ nop
/* 0978 */ addiu  $sp, $sp, -0x28
/* 097C */ sw     $ra, 0x24($sp)
/* 0980 */ sw     $gp, 0x20($sp)
/* 0984 */ sw     $a0, 0x28($sp)
/* 0988 */ sw     $a1, 0x2C($sp)
/* 098C */ sw     $a2, 0x30($sp)
/* 0990 */ sw     $a3, 0x34($sp)
/* 0994 */ lb     $t7, 0x3F($sp)
/* 0998 */ lw     $t6, 0x28($sp)
/* 099C */ beqz   $t7, .L9EC
/* 09A0 */ lw     $v0, 0x4C($t6)
/* 09A4 */ lw     $t9, GOT_objSetNextTint($gp)
/* 09A8 */ lbu    $a0, 0x20($v0)
/* 09AC */ lbu    $a1, 0x21($v0)
/* 09B0 */ jalr   $t9
/* 09B4 */ lbu    $a2, 0x22($v0)
/* 09B8 */ lw     $gp, 0x20($sp)
/* 09BC */ lui    $at, 0x3F80
/* 09C0 */ mtc1   $at, $f4
/* 09C4 */ lw     $t9, GOT_objDrawModel($gp)
/* 09C8 */ lw     $t8, 0x38($sp)
/* 09CC */ lw     $a0, 0x28($sp)
/* 09D0 */ lw     $a1, 0x2C($sp)
/* 09D4 */ lw     $a2, 0x30($sp)
/* 09D8 */ lw     $a3, 0x34($sp)
/* 09DC */ swc1   $f4, 0x14($sp)
/* 09E0 */ jalr   $t9
/* 09E4 */ sw     $t8, 0x10($sp)
/* 09E8 */ lw     $gp, 0x20($sp)
.L9EC:
/* 09EC */ lw     $ra, 0x24($sp)
/* 09F0 */ addiu  $sp, $sp, 0x28
/* 09F4 */ jr     $ra
/* 09F8 */ nop

# export 4
glabel KT_RexFloorSwit_free
/* 09FC */ lui    $gp, 0x0
/* 0A00 */ ori    $gp, $gp, 0x0
/* 0A04 */ nop
/* 0A08 */ addiu  $sp, $sp, -0x20
/* 0A0C */ sw     $ra, 0x1C($sp)
/* 0A10 */ sw     $gp, 0x18($sp)
/* 0A14 */ sw     $a1, 0x24($sp)
/* 0A18 */ lw     $v0, 0xB8($a0)
/* 0A1C */ lw     $a1, 0x0($v0)
/* 0A20 */ beql   $a1, $zero, .LA4C
/* 0A24 */ lw     $ra, 0x1C($sp)
/* 0A28 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0A2C */ or     $a0, $a1, $zero
/* 0A30 */ lw     $t6, 0x0($t6)
/* 0A34 */ lw     $t7, 0x0($t6)
/* 0A38 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $gp, 0x18($sp)
/* 0A48 */ lw     $ra, 0x1C($sp)
.LA4C:
/* 0A4C */ addiu  $sp, $sp, 0x20
/* 0A50 */ jr     $ra
/* 0A54 */ nop

# export 5
glabel KT_RexFloorSwit_getModelFlags
/* 0A58 */ sw     $a0, 0x0($sp)
/* 0A5C */ or     $v0, $zero, $zero
/* 0A60 */ jr     $ra
/* 0A64 */ nop

# export 6
glabel KT_RexFloorSwit_getStateSize
/* 0A68 */ sw     $a0, 0x0($sp)
/* 0A6C */ sw     $a1, 0x4($sp)
/* 0A70 */ addiu  $v0, $zero, 0x18
/* 0A74 */ jr     $ra
/* 0A78 */ nop

# moves to the nearest curve point of a type
glabel KT_RexFloorSwit_moveToCurve
/* 0A7C */ lui    $gp, 0x0
/* 0A80 */ ori    $gp, $gp, 0x0
/* 0A84 */ nop
/* 0A88 */ addiu  $sp, $sp, -0x28
/* 0A8C */ sw     $ra, 0x24($sp)
/* 0A90 */ sw     $gp, 0x20($sp)
/* 0A94 */ sw     $a0, 0x28($sp)
/* 0A98 */ lw     $t6, 0x28($sp)
/* 0A9C */ lw     $t8, GOT_gDLL_curves($gp)
/* 0AA0 */ addiu  $t7, $zero, 0x1
/* 0AA4 */ lw     $v0, 0x4C($t6)
/* 0AA8 */ lw     $t8, 0x0($t8)
/* 0AAC */ lw     $a3, GOT_data($gp)
/* 0AB0 */ lwc1   $f12, 0x8($v0)
/* 0AB4 */ lwc1   $f14, 0xC($v0)
/* 0AB8 */ lw     $a2, 0x10($v0)
/* 0ABC */ sw     $a1, 0x14($sp)
/* 0AC0 */ sw     $t7, 0x10($sp)
/* 0AC4 */ lw     $t9, 0x0($t8)
/* 0AC8 */ addiu  $a3, $a3, %lo(data_0)
/* 0ACC */ lw     $t9, 0x14($t9)  # gDLL_curves[4]
/* 0AD0 */ jalr   $t9
/* 0AD4 */ nop
/* 0AD8 */ addiu  $at, $zero, -0x1
/* 0ADC */ lw     $gp, 0x20($sp)
/* 0AE0 */ beq    $v0, $at, .LB1C
/* 0AE4 */ or     $a0, $v0, $zero
/* 0AE8 */ lw     $t0, GOT_gDLL_curves($gp)
/* 0AEC */ lw     $t0, 0x0($t0)
/* 0AF0 */ lw     $t1, 0x0($t0)
/* 0AF4 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 0AF8 */ jalr   $t9
/* 0AFC */ nop
/* 0B00 */ beqz   $v0, .LB1C
/* 0B04 */ lw     $gp, 0x20($sp)
/* 0B08 */ lw     $v1, 0x28($sp)
/* 0B0C */ lwc1   $f4, 0x8($v0)
/* 0B10 */ swc1   $f4, 0xC($v1)
/* 0B14 */ lwc1   $f6, 0x10($v0)
/* 0B18 */ swc1   $f6, 0x14($v1)
.LB1C:
/* 0B1C */ lw     $ra, 0x24($sp)
/* 0B20 */ addiu  $sp, $sp, 0x28
/* 0B24 */ jr     $ra
/* 0B28 */ nop
/* 0B2C */ nop

dll_rodata
ro_0:
    .asciz "Could not find node [%d]\n"
    .balign 4
ro_1C:
    .word 0x3D99999A  # 0.075f
ro_20:
    .word 0x3D99999A  # 0.075f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000019
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
