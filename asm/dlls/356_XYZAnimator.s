# DLL 356 (id 0x8093): XYZAnimator (objects: XYZAnimator)
# text 0x1C00, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   XYZAnimator_ctor
dll_dtor   XYZAnimator_dtor
dll_export XYZAnimator_setup  # 0
dll_export XYZAnimator_control  # 1
dll_export XYZAnimator_update  # 2
dll_export XYZAnimator_print  # 3
dll_export XYZAnimator_free  # 4
dll_export XYZAnimator_getModelFlags  # 5
dll_export XYZAnimator_getStateSize  # 6
dll_header_end

dll_got
got_import trackFindBlock, 0x10
got_import trackGetBlockByIndex, 0x14
got_import blockCountVertices, 0x18
got_import blockCountShapes, 0x1C
got_import bitTableGet, 0x20
got_import mmAlloc, 0x24
got_import D_8008C950, 0x28
got_import bitTableSet, 0x2C
got_import D_8008C958, 0x30
got_import objDrawModel, 0x34
got_import mmFree, 0x38
got_import D_80092A70, 0x3C
got_import func_8001647C, 0x40
got_import D_80092A74, 0x44
got_import sqrtf, 0x48
dll_gp_relocs
    .word XYZAnimator_control
    .word XYZAnimator_apply
    .word XYZAnimator_print
    .word XYZAnimator_free
    .word XYZAnimator_measure
    .word XYZAnimator_saveShapes
dll_data_relocs
dll_got_end

dll_text

glabel XYZAnimator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel XYZAnimator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel XYZAnimator_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ addiu  $t6, $zero, -0x1
/* 0028 */ sb     $t6, 0x43($v0)
/* 002C */ jr     $ra
/* 0030 */ nop

# export 1
glabel XYZAnimator_control
/* 0034 */ lui    $gp, 0x0
/* 0038 */ ori    $gp, $gp, 0x0
/* 003C */ nop
/* 0040 */ addiu  $sp, $sp, -0x30
/* 0044 */ sw     $ra, 0x1C($sp)
/* 0048 */ sw     $gp, 0x18($sp)
/* 004C */ sw     $s0, 0x14($sp)
/* 0050 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0054 */ lw     $a3, 0x4C($a0)
/* 0058 */ lw     $s0, 0xB8($a0)
/* 005C */ lwc1   $f12, 0xC($a0)
/* 0060 */ lwc1   $f14, 0x10($a0)
/* 0064 */ lw     $a2, 0x14($a0)
/* 0068 */ sw     $a0, 0x30($sp)
/* 006C */ jalr   $t9
/* 0070 */ sw     $a3, 0x2C($sp)
/* 0074 */ lw     $gp, 0x18($sp)
/* 0078 */ or     $a0, $v0, $zero
/* 007C */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $a3, 0x2C($sp)
/* 0090 */ bnez   $v0, .LA0
/* 0094 */ sw     $v0, 0x24($sp)
/* 0098 */ b      .L1160
/* 009C */ sb     $zero, 0x42($s0)
.LA0:
/* 00A0 */ lh     $t6, 0x30($v0)
/* 00A4 */ andi   $t7, $t6, 0x8
/* 00A8 */ beql   $t7, $zero, .L1164
/* 00AC */ lw     $ra, 0x1C($sp)
/* 00B0 */ lw     $t8, 0x4($s0)
/* 00B4 */ bnel   $t8, $zero, .L430
/* 00B8 */ lb     $t7, 0x40($s0)
/* 00BC */ lb     $t9, 0x28($a3)
/* 00C0 */ sb     $t9, 0x40($s0)
/* 00C4 */ andi   $a1, $t9, 0xFF
/* 00C8 */ lw     $t9, GOT_blockCountVertices($gp)
/* 00CC */ sw     $a3, 0x2C($sp)
/* 00D0 */ lw     $a0, 0x30($sp)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lw     $gp, 0x18($sp)
/* 00E0 */ sw     $v0, 0x4($s0)
/* 00E4 */ lw     $a0, 0x30($sp)
/* 00E8 */ lw     $t9, GOT_blockCountShapes($gp)
/* 00EC */ lbu    $a1, 0x40($s0)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $t0, 0x4($s0)
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lw     $a3, 0x2C($sp)
/* 0104 */ bnez   $t0, .L110
/* 0108 */ sw     $v0, 0x0($s0)
/* 010C */ sb     $zero, 0x40($s0)
.L110:
/* 0110 */ lb     $t1, 0x40($s0)
/* 0114 */ beql   $t1, $zero, .L1164
/* 0118 */ lw     $ra, 0x1C($sp)
/* 011C */ mtc1   $zero, $f0
/* 0120 */ nop
/* 0124 */ swc1   $f0, 0x8($s0)
/* 0128 */ swc1   $f0, 0xC($s0)
/* 012C */ lhu    $t2, 0x2E($a3)
/* 0130 */ mtc1   $t2, $f4
/* 0134 */ bgez   $t2, .L14C
/* 0138 */ cvt.s.w $f6, $f4
/* 013C */ lui    $at, 0x4F80
/* 0140 */ mtc1   $at, $f8
/* 0144 */ nop
/* 0148 */ add.s  $f6, $f6, $f8
.L14C:
/* 014C */ swc1   $f6, 0x10($s0)
/* 0150 */ lh     $a0, 0x18($a3)
/* 0154 */ addiu  $at, $zero, -0x1
/* 0158 */ bne    $a0, $at, .L168
/* 015C */ addiu  $t3, $zero, 0x1
/* 0160 */ b      .L184
/* 0164 */ sb     $t3, 0x41($s0)
.L168:
/* 0168 */ lw     $t9, GOT_bitTableGet($gp)
/* 016C */ sw     $a3, 0x2C($sp)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x18($sp)
/* 017C */ lw     $a3, 0x2C($sp)
/* 0180 */ sb     $v0, 0x41($s0)
.L184:
/* 0184 */ lh     $t4, 0x1C($a3)
/* 0188 */ addiu  $at, $zero, -0x1
/* 018C */ mtc1   $t4, $f10
/* 0190 */ nop
/* 0194 */ cvt.s.w $f16, $f10
/* 0198 */ swc1   $f16, 0x34($s0)
/* 019C */ lh     $t5, 0x1E($a3)
/* 01A0 */ mtc1   $t5, $f18
/* 01A4 */ nop
/* 01A8 */ cvt.s.w $f4, $f18
/* 01AC */ swc1   $f4, 0x38($s0)
/* 01B0 */ lh     $t6, 0x20($a3)
/* 01B4 */ mtc1   $t6, $f8
/* 01B8 */ nop
/* 01BC */ cvt.s.w $f6, $f8
/* 01C0 */ swc1   $f6, 0x3C($s0)
/* 01C4 */ lh     $a0, 0x1A($a3)
/* 01C8 */ beql   $a0, $at, .L248
/* 01CC */ lbu    $t1, 0x2C($a3)
/* 01D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01D4 */ sw     $a3, 0x2C($sp)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ beqz   $v0, .L244
/* 01E8 */ lw     $a3, 0x2C($sp)
/* 01EC */ lh     $t7, 0x22($a3)
/* 01F0 */ lui    $at, 0x3F80
/* 01F4 */ addiu  $t0, $zero, 0x1
/* 01F8 */ mtc1   $t7, $f10
/* 01FC */ nop
/* 0200 */ cvt.s.w $f16, $f10
/* 0204 */ lwc1   $f10, 0x10($s0)
/* 0208 */ swc1   $f16, 0x34($s0)
/* 020C */ lh     $t8, 0x24($a3)
/* 0210 */ mtc1   $at, $f16
/* 0214 */ mtc1   $t8, $f18
/* 0218 */ nop
/* 021C */ cvt.s.w $f4, $f18
/* 0220 */ add.s  $f18, $f10, $f16
/* 0224 */ swc1   $f4, 0x38($s0)
/* 0228 */ lh     $t9, 0x26($a3)
/* 022C */ sb     $t0, 0x41($s0)
/* 0230 */ swc1   $f18, 0x8($s0)
/* 0234 */ mtc1   $t9, $f8
/* 0238 */ nop
/* 023C */ cvt.s.w $f6, $f8
/* 0240 */ swc1   $f6, 0x3C($s0)
.L244:
/* 0244 */ lbu    $t1, 0x2C($a3)
.L248:
/* 0248 */ addiu  $at, $zero, 0x3
/* 024C */ addiu  $a1, $zero, 0x5
/* 0250 */ bne    $t1, $at, .L298
/* 0254 */ or     $a2, $zero, $zero
/* 0258 */ lw     $a0, 0x4($s0)
/* 025C */ lw     $t9, GOT_mmAlloc($gp)
/* 0260 */ sw     $a3, 0x2C($sp)
/* 0264 */ sll    $t2, $a0, 2
/* 0268 */ jalr   $t9
/* 026C */ or     $a0, $t2, $zero
/* 0270 */ lw     $gp, 0x18($sp)
/* 0274 */ sw     $v0, 0x14($s0)
/* 0278 */ lw     $a0, 0x30($sp)
/* 027C */ lw     $t9, GOT_text($gp)
/* 0280 */ or     $a1, $s0, $zero
/* 0284 */ addiu  $t9, $t9, %lo(XYZAnimator_measure)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x18($sp)
/* 0294 */ lw     $a3, 0x2C($sp)
.L298:
/* 0298 */ lw     $a0, 0x4($s0)
/* 029C */ lw     $t9, GOT_mmAlloc($gp)
/* 02A0 */ sw     $a3, 0x2C($sp)
/* 02A4 */ sll    $t3, $a0, 2
/* 02A8 */ subu   $t3, $t3, $a0
/* 02AC */ sll    $a0, $t3, 1
/* 02B0 */ addiu  $a1, $zero, 0x5
/* 02B4 */ jalr   $t9
/* 02B8 */ or     $a2, $zero, $zero
/* 02BC */ lw     $gp, 0x18($sp)
/* 02C0 */ lw     $a0, 0x0($s0)
/* 02C4 */ sw     $v0, 0x18($s0)
/* 02C8 */ lw     $t9, GOT_mmAlloc($gp)
/* 02CC */ sll    $t4, $a0, 1
/* 02D0 */ or     $a0, $t4, $zero
/* 02D4 */ addiu  $a1, $zero, 0x5
/* 02D8 */ jalr   $t9
/* 02DC */ or     $a2, $zero, $zero
/* 02E0 */ lw     $gp, 0x18($sp)
/* 02E4 */ lw     $a0, 0x0($s0)
/* 02E8 */ sw     $v0, 0x1C($s0)
/* 02EC */ lw     $t9, GOT_mmAlloc($gp)
/* 02F0 */ sll    $t5, $a0, 1
/* 02F4 */ or     $a0, $t5, $zero
/* 02F8 */ addiu  $a1, $zero, 0x5
/* 02FC */ jalr   $t9
/* 0300 */ or     $a2, $zero, $zero
/* 0304 */ lw     $gp, 0x18($sp)
/* 0308 */ lw     $a0, 0x0($s0)
/* 030C */ sw     $v0, 0x20($s0)
/* 0310 */ lw     $t9, GOT_mmAlloc($gp)
/* 0314 */ sll    $t6, $a0, 1
/* 0318 */ or     $a0, $t6, $zero
/* 031C */ addiu  $a1, $zero, 0x5
/* 0320 */ jalr   $t9
/* 0324 */ or     $a2, $zero, $zero
/* 0328 */ lw     $gp, 0x18($sp)
/* 032C */ lw     $a0, 0x0($s0)
/* 0330 */ sw     $v0, 0x24($s0)
/* 0334 */ lw     $t9, GOT_mmAlloc($gp)
/* 0338 */ sll    $t7, $a0, 1
/* 033C */ or     $a0, $t7, $zero
/* 0340 */ addiu  $a1, $zero, 0x5
/* 0344 */ jalr   $t9
/* 0348 */ or     $a2, $zero, $zero
/* 034C */ lw     $gp, 0x18($sp)
/* 0350 */ lw     $a0, 0x0($s0)
/* 0354 */ sw     $v0, 0x28($s0)
/* 0358 */ lw     $t9, GOT_mmAlloc($gp)
/* 035C */ sll    $t8, $a0, 1
/* 0360 */ or     $a0, $t8, $zero
/* 0364 */ addiu  $a1, $zero, 0x5
/* 0368 */ jalr   $t9
/* 036C */ or     $a2, $zero, $zero
/* 0370 */ lw     $a0, 0x0($s0)
/* 0374 */ lw     $gp, 0x18($sp)
/* 0378 */ sw     $v0, 0x2C($s0)
/* 037C */ sll    $t9, $a0, 1
/* 0380 */ or     $a0, $t9, $zero
/* 0384 */ lw     $t9, GOT_mmAlloc($gp)
/* 0388 */ addiu  $a1, $zero, 0x5
/* 038C */ or     $a2, $zero, $zero
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x18($sp)
/* 039C */ sw     $v0, 0x30($s0)
/* 03A0 */ lw     $a0, 0x30($sp)
/* 03A4 */ lw     $t9, GOT_text($gp)
/* 03A8 */ or     $a1, $s0, $zero
/* 03AC */ addiu  $t9, $t9, %lo(XYZAnimator_saveShapes)
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $a3, 0x2C($sp)
/* 03BC */ addiu  $at, $zero, 0x4
/* 03C0 */ lw     $gp, 0x18($sp)
/* 03C4 */ lbu    $t0, 0x2C($a3)
/* 03C8 */ or     $a0, $s0, $zero
/* 03CC */ beql   $t0, $at, .L430
/* 03D0 */ lb     $t7, 0x40($s0)
/* 03D4 */ lw     $t9, GOT_text($gp)
/* 03D8 */ or     $a1, $a3, $zero
/* 03DC */ lw     $a2, 0x24($sp)
/* 03E0 */ addiu  $t9, $t9, %lo(XYZAnimator_apply)
/* 03E4 */ jalr   $t9
/* 03E8 */ sw     $a3, 0x2C($sp)
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ lw     $a2, 0x24($sp)
/* 03F4 */ lw     $a1, 0x2C($sp)
/* 03F8 */ lw     $t9, GOT_text($gp)
/* 03FC */ lh     $t2, 0x30($a2)
/* 0400 */ or     $a0, $s0, $zero
/* 0404 */ addiu  $t9, $t9, %lo(XYZAnimator_apply)
/* 0408 */ xori   $t3, $t2, 0x1
/* 040C */ jalr   $t9
/* 0410 */ sh     $t3, 0x30($a2)
/* 0414 */ lw     $t4, 0x24($sp)
/* 0418 */ lw     $gp, 0x18($sp)
/* 041C */ lw     $a3, 0x2C($sp)
/* 0420 */ lh     $t5, 0x30($t4)
/* 0424 */ xori   $t6, $t5, 0x1
/* 0428 */ sh     $t6, 0x30($t4)
/* 042C */ lb     $t7, 0x40($s0)
.L430:
/* 0430 */ beql   $t7, $zero, .L1164
/* 0434 */ lw     $ra, 0x1C($sp)
/* 0438 */ lbu    $t8, 0x2C($a3)
/* 043C */ addiu  $at, $zero, 0x2
/* 0440 */ bnel   $t8, $at, .L4A8
/* 0444 */ lb     $t0, 0x42($s0)
/* 0448 */ lw     $t9, GOT_bitTableGet($gp)
/* 044C */ lh     $a0, 0x18($a3)
/* 0450 */ sw     $a3, 0x2C($sp)
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lb     $v1, 0x42($s0)
/* 0460 */ lw     $gp, 0x18($sp)
/* 0464 */ lw     $a3, 0x2C($sp)
/* 0468 */ slti   $at, $v1, 0x3
/* 046C */ bnez   $at, .L490
/* 0470 */ sb     $v0, 0x41($s0)
/* 0474 */ lb     $v0, 0x41($s0)
/* 0478 */ lb     $t9, 0x43($s0)
/* 047C */ beql   $t9, $v0, .L494
/* 0480 */ slti   $at, $v1, 0x3
/* 0484 */ sb     $zero, 0x42($s0)
/* 0488 */ lb     $v1, 0x42($s0)
/* 048C */ sb     $v0, 0x43($s0)
.L490:
/* 0490 */ slti   $at, $v1, 0x3
.L494:
/* 0494 */ bnel   $at, $zero, .L4F0
/* 0498 */ lbu    $t1, 0x2C($a3)
/* 049C */ b      .L1164
/* 04A0 */ lw     $ra, 0x1C($sp)
/* 04A4 */ lb     $t0, 0x42($s0)
.L4A8:
/* 04A8 */ slti   $at, $t0, 0x3
/* 04AC */ beql   $at, $zero, .L1164
/* 04B0 */ lw     $ra, 0x1C($sp)
/* 04B4 */ lb     $t2, 0x41($s0)
/* 04B8 */ bnel   $t2, $zero, .L4F0
/* 04BC */ lbu    $t1, 0x2C($a3)
/* 04C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 04C4 */ lh     $a0, 0x18($a3)
/* 04C8 */ sw     $a3, 0x2C($sp)
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x18($sp)
/* 04D8 */ lw     $a3, 0x2C($sp)
/* 04DC */ sb     $v0, 0x41($s0)
/* 04E0 */ lb     $t3, 0x41($s0)
/* 04E4 */ beql   $t3, $zero, .L1164
/* 04E8 */ lw     $ra, 0x1C($sp)
/* 04EC */ lbu    $t1, 0x2C($a3)
.L4F0:
/* 04F0 */ sltiu  $at, $t1, 0x5
/* 04F4 */ beqz   $at, .L1144
/* 04F8 */ nop
/* 04FC */ lw     $at, GOT_ro($gp)
/* 0500 */ sll    $t1, $t1, 2
/* 0504 */ addu   $at, $at, $t1
/* 0508 */ lw     $t1, %lo(jtbl_0)($at)
/* 050C */ addu   $t1, $t1, $gp
/* 0510 */ jr     $t1
/* 0514 */ nop
.L518:
/* 0518 */ lh     $t5, 0x22($a3)
/* 051C */ lh     $t6, 0x1C($a3)
/* 0520 */ or     $v0, $zero, $zero
/* 0524 */ slt    $at, $t5, $t6
/* 0528 */ beqz   $at, .L598
/* 052C */ nop
/* 0530 */ lw     $a0, GOT_D_8008C950($gp)
/* 0534 */ lb     $t4, 0x29($a3)
/* 0538 */ lw     $at, GOT_ro($gp)
/* 053C */ lbu    $t7, 0x0($a0)
/* 0540 */ lwc1   $f10, 0x34($s0)
/* 0544 */ lwc1   $f12, %lo(ro_14)($at)
/* 0548 */ multu  $t4, $t7
/* 054C */ mflo   $t8
/* 0550 */ mtc1   $t8, $f4
/* 0554 */ nop
/* 0558 */ cvt.s.w $f8, $f4
/* 055C */ mul.s  $f6, $f8, $f12
/* 0560 */ sub.s  $f16, $f10, $f6
/* 0564 */ swc1   $f16, 0x34($s0)
/* 0568 */ lh     $t9, 0x22($a3)
/* 056C */ lwc1   $f4, 0x34($s0)
/* 0570 */ mtc1   $t9, $f18
/* 0574 */ nop
/* 0578 */ cvt.s.w $f0, $f18
/* 057C */ c.le.s $f4, $f0
/* 0580 */ nop
/* 0584 */ bc1fl  .L600
/* 0588 */ lh     $t5, 0x24($a3)
/* 058C */ swc1   $f0, 0x34($s0)
/* 0590 */ b      .L5FC
/* 0594 */ addiu  $v0, $zero, 0x1
.L598:
/* 0598 */ lw     $a0, GOT_D_8008C950($gp)
/* 059C */ lb     $t0, 0x29($a3)
/* 05A0 */ lw     $at, GOT_ro($gp)
/* 05A4 */ lbu    $t2, 0x0($a0)
/* 05A8 */ lwc1   $f16, 0x34($s0)
/* 05AC */ lwc1   $f12, %lo(ro_18)($at)
/* 05B0 */ multu  $t0, $t2
/* 05B4 */ mflo   $t3
/* 05B8 */ mtc1   $t3, $f8
/* 05BC */ nop
/* 05C0 */ cvt.s.w $f10, $f8
/* 05C4 */ mul.s  $f6, $f10, $f12
/* 05C8 */ add.s  $f18, $f16, $f6
/* 05CC */ swc1   $f18, 0x34($s0)
/* 05D0 */ lh     $t1, 0x22($a3)
/* 05D4 */ lwc1   $f8, 0x34($s0)
/* 05D8 */ mtc1   $t1, $f4
/* 05DC */ nop
/* 05E0 */ cvt.s.w $f0, $f4
/* 05E4 */ c.le.s $f0, $f8
/* 05E8 */ nop
/* 05EC */ bc1fl  .L600
/* 05F0 */ lh     $t5, 0x24($a3)
/* 05F4 */ swc1   $f0, 0x34($s0)
/* 05F8 */ addiu  $v0, $zero, 0x1
.L5FC:
/* 05FC */ lh     $t5, 0x24($a3)
.L600:
/* 0600 */ lh     $t6, 0x1E($a3)
/* 0604 */ slt    $at, $t5, $t6
/* 0608 */ beql   $at, $zero, .L670
/* 060C */ lb     $t0, 0x2A($a3)
/* 0610 */ lb     $t4, 0x2A($a3)
/* 0614 */ lbu    $t7, 0x0($a0)
/* 0618 */ lwc1   $f18, 0x38($s0)
/* 061C */ multu  $t4, $t7
/* 0620 */ mflo   $t8
/* 0624 */ mtc1   $t8, $f10
/* 0628 */ nop
/* 062C */ cvt.s.w $f16, $f10
/* 0630 */ mul.s  $f6, $f16, $f12
/* 0634 */ sub.s  $f4, $f18, $f6
/* 0638 */ swc1   $f4, 0x38($s0)
/* 063C */ lh     $t9, 0x24($a3)
/* 0640 */ lwc1   $f10, 0x38($s0)
/* 0644 */ mtc1   $t9, $f8
/* 0648 */ nop
/* 064C */ cvt.s.w $f0, $f8
/* 0650 */ c.le.s $f10, $f0
/* 0654 */ nop
/* 0658 */ bc1fl  .L6C8
/* 065C */ lh     $t5, 0x26($a3)
/* 0660 */ swc1   $f0, 0x38($s0)
/* 0664 */ b      .L6C4
/* 0668 */ addiu  $v0, $v0, 0x1
/* 066C */ lb     $t0, 0x2A($a3)
.L670:
/* 0670 */ lbu    $t2, 0x0($a0)
/* 0674 */ lwc1   $f4, 0x38($s0)
/* 0678 */ multu  $t0, $t2
/* 067C */ mflo   $t3
/* 0680 */ mtc1   $t3, $f16
/* 0684 */ nop
/* 0688 */ cvt.s.w $f18, $f16
/* 068C */ mul.s  $f6, $f18, $f12
/* 0690 */ add.s  $f8, $f4, $f6
/* 0694 */ swc1   $f8, 0x38($s0)
/* 0698 */ lh     $t1, 0x24($a3)
/* 069C */ lwc1   $f16, 0x38($s0)
/* 06A0 */ mtc1   $t1, $f10
/* 06A4 */ nop
/* 06A8 */ cvt.s.w $f0, $f10
/* 06AC */ c.le.s $f0, $f16
/* 06B0 */ nop
/* 06B4 */ bc1fl  .L6C8
/* 06B8 */ lh     $t5, 0x26($a3)
/* 06BC */ swc1   $f0, 0x38($s0)
/* 06C0 */ addiu  $v0, $v0, 0x1
.L6C4:
/* 06C4 */ lh     $t5, 0x26($a3)
.L6C8:
/* 06C8 */ lh     $t6, 0x20($a3)
/* 06CC */ slt    $at, $t5, $t6
/* 06D0 */ beql   $at, $zero, .L738
/* 06D4 */ lb     $t0, 0x2B($a3)
/* 06D8 */ lb     $t4, 0x2B($a3)
/* 06DC */ lbu    $t7, 0x0($a0)
/* 06E0 */ lwc1   $f8, 0x3C($s0)
/* 06E4 */ multu  $t4, $t7
/* 06E8 */ mflo   $t8
/* 06EC */ mtc1   $t8, $f18
/* 06F0 */ nop
/* 06F4 */ cvt.s.w $f4, $f18
/* 06F8 */ mul.s  $f6, $f4, $f12
/* 06FC */ sub.s  $f10, $f8, $f6
/* 0700 */ swc1   $f10, 0x3C($s0)
/* 0704 */ lh     $t9, 0x26($a3)
/* 0708 */ lwc1   $f18, 0x3C($s0)
/* 070C */ mtc1   $t9, $f16
/* 0710 */ nop
/* 0714 */ cvt.s.w $f0, $f16
/* 0718 */ c.le.s $f18, $f0
/* 071C */ nop
/* 0720 */ bc1fl  .L790
/* 0724 */ addiu  $at, $zero, 0x3
/* 0728 */ swc1   $f0, 0x3C($s0)
/* 072C */ b      .L78C
/* 0730 */ addiu  $v0, $v0, 0x1
/* 0734 */ lb     $t0, 0x2B($a3)
.L738:
/* 0738 */ lbu    $t2, 0x0($a0)
/* 073C */ lwc1   $f10, 0x3C($s0)
/* 0740 */ multu  $t0, $t2
/* 0744 */ mflo   $t3
/* 0748 */ mtc1   $t3, $f4
/* 074C */ nop
/* 0750 */ cvt.s.w $f8, $f4
/* 0754 */ mul.s  $f6, $f8, $f12
/* 0758 */ add.s  $f16, $f10, $f6
/* 075C */ swc1   $f16, 0x3C($s0)
/* 0760 */ lh     $t1, 0x26($a3)
/* 0764 */ lwc1   $f4, 0x3C($s0)
/* 0768 */ mtc1   $t1, $f18
/* 076C */ nop
/* 0770 */ cvt.s.w $f0, $f18
/* 0774 */ c.le.s $f0, $f4
/* 0778 */ nop
/* 077C */ bc1fl  .L790
/* 0780 */ addiu  $at, $zero, 0x3
/* 0784 */ swc1   $f0, 0x3C($s0)
/* 0788 */ addiu  $v0, $v0, 0x1
.L78C:
/* 078C */ addiu  $at, $zero, 0x3
.L790:
/* 0790 */ bne    $v0, $at, .L1144
/* 0794 */ nop
/* 0798 */ lh     $a0, 0x1A($a3)
/* 079C */ addiu  $at, $zero, -0x1
/* 07A0 */ beql   $a0, $at, .L7C8
/* 07A4 */ lb     $t5, 0x42($s0)
/* 07A8 */ lw     $t9, GOT_bitTableSet($gp)
/* 07AC */ addiu  $a1, $zero, 0x1
/* 07B0 */ sw     $a3, 0x2C($sp)
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ lw     $gp, 0x18($sp)
/* 07C0 */ lw     $a3, 0x2C($sp)
/* 07C4 */ lb     $t5, 0x42($s0)
.L7C8:
/* 07C8 */ addiu  $t6, $t5, 0x1
/* 07CC */ b      .L1144
/* 07D0 */ sb     $t6, 0x42($s0)
.L7D4:
/* 07D4 */ lh     $t4, 0x22($a3)
/* 07D8 */ lh     $t7, 0x1C($a3)
/* 07DC */ slt    $at, $t4, $t7
/* 07E0 */ beqz   $at, .L870
/* 07E4 */ nop
/* 07E8 */ lw     $a0, GOT_D_8008C950($gp)
/* 07EC */ lb     $t8, 0x29($a3)
/* 07F0 */ lw     $at, GOT_ro($gp)
/* 07F4 */ lbu    $t9, 0x0($a0)
/* 07F8 */ lwc1   $f16, 0x34($s0)
/* 07FC */ lwc1   $f12, %lo(ro_1C)($at)
/* 0800 */ multu  $t8, $t9
/* 0804 */ mflo   $t0
/* 0808 */ mtc1   $t0, $f8
/* 080C */ nop
/* 0810 */ cvt.s.w $f10, $f8
/* 0814 */ mul.s  $f6, $f10, $f12
/* 0818 */ sub.s  $f18, $f16, $f6
/* 081C */ swc1   $f18, 0x34($s0)
/* 0820 */ lh     $t2, 0x22($a3)
/* 0824 */ lwc1   $f2, 0x34($s0)
/* 0828 */ mtc1   $t2, $f4
/* 082C */ nop
/* 0830 */ cvt.s.w $f0, $f4
/* 0834 */ c.lt.s $f2, $f0
/* 0838 */ nop
/* 083C */ bc1fl  .L904
/* 0840 */ lh     $t2, 0x24($a3)
/* 0844 */ sub.s  $f8, $f0, $f2
/* 0848 */ lh     $t1, 0x1C($a3)
/* 084C */ trunc.w.s $f10, $f8
/* 0850 */ mfc1   $v1, $f10
/* 0854 */ nop
/* 0858 */ subu   $t5, $t1, $v1
/* 085C */ mtc1   $t5, $f16
/* 0860 */ nop
/* 0864 */ cvt.s.w $f6, $f16
/* 0868 */ b      .L900
/* 086C */ swc1   $f6, 0x34($s0)
.L870:
/* 0870 */ lw     $a0, GOT_D_8008C950($gp)
/* 0874 */ lb     $t6, 0x29($a3)
/* 0878 */ lw     $at, GOT_ro($gp)
/* 087C */ lbu    $t4, 0x0($a0)
/* 0880 */ lwc1   $f10, 0x34($s0)
/* 0884 */ lwc1   $f12, %lo(ro_20)($at)
/* 0888 */ multu  $t6, $t4
/* 088C */ mflo   $t7
/* 0890 */ mtc1   $t7, $f18
/* 0894 */ nop
/* 0898 */ cvt.s.w $f4, $f18
/* 089C */ mul.s  $f8, $f4, $f12
/* 08A0 */ add.s  $f16, $f10, $f8
/* 08A4 */ swc1   $f16, 0x34($s0)
/* 08A8 */ lh     $t8, 0x1C($a3)
/* 08AC */ lwc1   $f2, 0x34($s0)
/* 08B0 */ mtc1   $t8, $f6
/* 08B4 */ nop
/* 08B8 */ cvt.s.w $f18, $f6
/* 08BC */ c.lt.s $f18, $f2
/* 08C0 */ nop
/* 08C4 */ bc1fl  .L904
/* 08C8 */ lh     $t2, 0x24($a3)
/* 08CC */ lh     $v0, 0x22($a3)
/* 08D0 */ mtc1   $v0, $f4
/* 08D4 */ nop
/* 08D8 */ cvt.s.w $f10, $f4
/* 08DC */ sub.s  $f8, $f2, $f10
/* 08E0 */ trunc.w.s $f16, $f8
/* 08E4 */ mfc1   $v1, $f16
/* 08E8 */ nop
/* 08EC */ addu   $t0, $v0, $v1
/* 08F0 */ mtc1   $t0, $f6
/* 08F4 */ nop
/* 08F8 */ cvt.s.w $f18, $f6
/* 08FC */ swc1   $f18, 0x34($s0)
.L900:
/* 0900 */ lh     $t2, 0x24($a3)
.L904:
/* 0904 */ lh     $t3, 0x1E($a3)
/* 0908 */ slt    $at, $t2, $t3
/* 090C */ beql   $at, $zero, .L99C
/* 0910 */ lb     $t9, 0x2A($a3)
/* 0914 */ lb     $t1, 0x2A($a3)
/* 0918 */ lbu    $t5, 0x0($a0)
/* 091C */ lwc1   $f16, 0x38($s0)
/* 0920 */ multu  $t1, $t5
/* 0924 */ mflo   $t6
/* 0928 */ mtc1   $t6, $f4
/* 092C */ nop
/* 0930 */ cvt.s.w $f10, $f4
/* 0934 */ mul.s  $f8, $f10, $f12
/* 0938 */ sub.s  $f6, $f16, $f8
/* 093C */ swc1   $f6, 0x38($s0)
/* 0940 */ lh     $t4, 0x24($a3)
/* 0944 */ lwc1   $f2, 0x38($s0)
/* 0948 */ mtc1   $t4, $f18
/* 094C */ nop
/* 0950 */ cvt.s.w $f0, $f18
/* 0954 */ c.lt.s $f2, $f0
/* 0958 */ nop
/* 095C */ bc1fl  .LA20
/* 0960 */ lh     $t6, 0x26($a3)
/* 0964 */ sub.s  $f4, $f0, $f2
/* 0968 */ lh     $t8, 0x1E($a3)
/* 096C */ trunc.w.s $f10, $f4
/* 0970 */ mtc1   $t8, $f16
/* 0974 */ mfc1   $v1, $f10
/* 0978 */ cvt.s.w $f8, $f16
/* 097C */ mtc1   $v1, $f6
/* 0980 */ nop
/* 0984 */ cvt.s.w $f18, $f6
/* 0988 */ mul.s  $f4, $f18, $f12
/* 098C */ sub.s  $f10, $f8, $f4
/* 0990 */ b      .LA1C
/* 0994 */ swc1   $f10, 0x38($s0)
/* 0998 */ lb     $t9, 0x2A($a3)
.L99C:
/* 099C */ lbu    $t0, 0x0($a0)
/* 09A0 */ lwc1   $f8, 0x38($s0)
/* 09A4 */ multu  $t9, $t0
/* 09A8 */ mflo   $t2
/* 09AC */ mtc1   $t2, $f16
/* 09B0 */ nop
/* 09B4 */ cvt.s.w $f6, $f16
/* 09B8 */ mul.s  $f18, $f6, $f12
/* 09BC */ add.s  $f4, $f8, $f18
/* 09C0 */ swc1   $f4, 0x38($s0)
/* 09C4 */ lh     $t3, 0x1E($a3)
/* 09C8 */ lwc1   $f2, 0x38($s0)
/* 09CC */ mtc1   $t3, $f10
/* 09D0 */ nop
/* 09D4 */ cvt.s.w $f16, $f10
/* 09D8 */ c.lt.s $f16, $f2
/* 09DC */ nop
/* 09E0 */ bc1fl  .LA20
/* 09E4 */ lh     $t6, 0x26($a3)
/* 09E8 */ lh     $v0, 0x24($a3)
/* 09EC */ mtc1   $v0, $f6
/* 09F0 */ nop
/* 09F4 */ cvt.s.w $f8, $f6
/* 09F8 */ sub.s  $f18, $f2, $f8
/* 09FC */ trunc.w.s $f4, $f18
/* 0A00 */ mfc1   $v1, $f4
/* 0A04 */ nop
/* 0A08 */ addu   $t5, $v0, $v1
/* 0A0C */ mtc1   $t5, $f10
/* 0A10 */ nop
/* 0A14 */ cvt.s.w $f16, $f10
/* 0A18 */ swc1   $f16, 0x38($s0)
.LA1C:
/* 0A1C */ lh     $t6, 0x26($a3)
.LA20:
/* 0A20 */ lh     $t4, 0x20($a3)
/* 0A24 */ slt    $at, $t6, $t4
/* 0A28 */ beql   $at, $zero, .LAB0
/* 0A2C */ lb     $t5, 0x2B($a3)
/* 0A30 */ lb     $t7, 0x2B($a3)
/* 0A34 */ lbu    $t8, 0x0($a0)
/* 0A38 */ lwc1   $f4, 0x3C($s0)
/* 0A3C */ multu  $t7, $t8
/* 0A40 */ mflo   $t9
/* 0A44 */ mtc1   $t9, $f6
/* 0A48 */ nop
/* 0A4C */ cvt.s.w $f8, $f6
/* 0A50 */ mul.s  $f18, $f8, $f12
/* 0A54 */ sub.s  $f10, $f4, $f18
/* 0A58 */ swc1   $f10, 0x3C($s0)
/* 0A5C */ lh     $t0, 0x26($a3)
/* 0A60 */ lwc1   $f2, 0x3C($s0)
/* 0A64 */ mtc1   $t0, $f16
/* 0A68 */ nop
/* 0A6C */ cvt.s.w $f0, $f16
/* 0A70 */ c.lt.s $f2, $f0
/* 0A74 */ nop
/* 0A78 */ bc1f   .L1144
/* 0A7C */ nop
/* 0A80 */ sub.s  $f6, $f0, $f2
/* 0A84 */ lh     $t3, 0x20($a3)
/* 0A88 */ trunc.w.s $f8, $f6
/* 0A8C */ mfc1   $v1, $f8
/* 0A90 */ nop
/* 0A94 */ subu   $t1, $t3, $v1
/* 0A98 */ mtc1   $t1, $f4
/* 0A9C */ nop
/* 0AA0 */ cvt.s.w $f18, $f4
/* 0AA4 */ b      .L1144
/* 0AA8 */ swc1   $f18, 0x3C($s0)
/* 0AAC */ lb     $t5, 0x2B($a3)
.LAB0:
/* 0AB0 */ lbu    $t6, 0x0($a0)
/* 0AB4 */ lwc1   $f8, 0x3C($s0)
/* 0AB8 */ multu  $t5, $t6
/* 0ABC */ mflo   $t4
/* 0AC0 */ mtc1   $t4, $f10
/* 0AC4 */ nop
/* 0AC8 */ cvt.s.w $f16, $f10
/* 0ACC */ mul.s  $f6, $f16, $f12
/* 0AD0 */ add.s  $f4, $f8, $f6
/* 0AD4 */ swc1   $f4, 0x3C($s0)
/* 0AD8 */ lh     $t7, 0x20($a3)
/* 0ADC */ lwc1   $f2, 0x3C($s0)
/* 0AE0 */ mtc1   $t7, $f18
/* 0AE4 */ nop
/* 0AE8 */ cvt.s.w $f10, $f18
/* 0AEC */ c.lt.s $f10, $f2
/* 0AF0 */ nop
/* 0AF4 */ bc1f   .L1144
/* 0AF8 */ nop
/* 0AFC */ lh     $v0, 0x26($a3)
/* 0B00 */ mtc1   $v0, $f16
/* 0B04 */ nop
/* 0B08 */ cvt.s.w $f8, $f16
/* 0B0C */ sub.s  $f6, $f2, $f8
/* 0B10 */ trunc.w.s $f4, $f6
/* 0B14 */ mfc1   $v1, $f4
/* 0B18 */ nop
/* 0B1C */ addu   $t9, $v0, $v1
/* 0B20 */ mtc1   $t9, $f18
/* 0B24 */ nop
/* 0B28 */ cvt.s.w $f10, $f18
/* 0B2C */ b      .L1144
/* 0B30 */ swc1   $f10, 0x3C($s0)
.LB34:
/* 0B34 */ lb     $t0, 0x41($s0)
/* 0B38 */ or     $v0, $zero, $zero
/* 0B3C */ beql   $t0, $zero, .LE00
/* 0B40 */ lh     $t1, 0x22($a3)
/* 0B44 */ lh     $t2, 0x22($a3)
/* 0B48 */ lh     $t3, 0x1C($a3)
/* 0B4C */ slt    $at, $t2, $t3
/* 0B50 */ beqz   $at, .LBC0
/* 0B54 */ nop
/* 0B58 */ lw     $a0, GOT_D_8008C950($gp)
/* 0B5C */ lb     $t1, 0x29($a3)
/* 0B60 */ lw     $at, GOT_ro($gp)
/* 0B64 */ lbu    $t5, 0x0($a0)
/* 0B68 */ lwc1   $f4, 0x34($s0)
/* 0B6C */ lwc1   $f12, %lo(ro_24)($at)
/* 0B70 */ multu  $t1, $t5
/* 0B74 */ mflo   $t6
/* 0B78 */ mtc1   $t6, $f16
/* 0B7C */ nop
/* 0B80 */ cvt.s.w $f8, $f16
/* 0B84 */ mul.s  $f6, $f8, $f12
/* 0B88 */ sub.s  $f18, $f4, $f6
/* 0B8C */ swc1   $f18, 0x34($s0)
/* 0B90 */ lh     $t4, 0x22($a3)
/* 0B94 */ lwc1   $f16, 0x34($s0)
/* 0B98 */ mtc1   $t4, $f10
/* 0B9C */ nop
/* 0BA0 */ cvt.s.w $f0, $f10
/* 0BA4 */ c.le.s $f16, $f0
/* 0BA8 */ nop
/* 0BAC */ bc1fl  .LC28
/* 0BB0 */ lh     $t2, 0x24($a3)
/* 0BB4 */ swc1   $f0, 0x34($s0)
/* 0BB8 */ b      .LC24
/* 0BBC */ addiu  $v0, $zero, 0x1
.LBC0:
/* 0BC0 */ lw     $a0, GOT_D_8008C950($gp)
/* 0BC4 */ lb     $t7, 0x29($a3)
/* 0BC8 */ lw     $at, GOT_ro($gp)
/* 0BCC */ lbu    $t8, 0x0($a0)
/* 0BD0 */ lwc1   $f18, 0x34($s0)
/* 0BD4 */ lwc1   $f12, %lo(ro_28)($at)
/* 0BD8 */ multu  $t7, $t8
/* 0BDC */ mflo   $t9
/* 0BE0 */ mtc1   $t9, $f8
/* 0BE4 */ nop
/* 0BE8 */ cvt.s.w $f4, $f8
/* 0BEC */ mul.s  $f6, $f4, $f12
/* 0BF0 */ add.s  $f10, $f18, $f6
/* 0BF4 */ swc1   $f10, 0x34($s0)
/* 0BF8 */ lh     $t0, 0x22($a3)
/* 0BFC */ lwc1   $f8, 0x34($s0)
/* 0C00 */ mtc1   $t0, $f16
/* 0C04 */ nop
/* 0C08 */ cvt.s.w $f0, $f16
/* 0C0C */ c.le.s $f0, $f8
/* 0C10 */ nop
/* 0C14 */ bc1fl  .LC28
/* 0C18 */ lh     $t2, 0x24($a3)
/* 0C1C */ swc1   $f0, 0x34($s0)
/* 0C20 */ addiu  $v0, $zero, 0x1
.LC24:
/* 0C24 */ lh     $t2, 0x24($a3)
.LC28:
/* 0C28 */ lh     $t3, 0x1E($a3)
/* 0C2C */ slt    $at, $t2, $t3
/* 0C30 */ beql   $at, $zero, .LC98
/* 0C34 */ lb     $t7, 0x2A($a3)
/* 0C38 */ lb     $t1, 0x2A($a3)
/* 0C3C */ lbu    $t5, 0x0($a0)
/* 0C40 */ lwc1   $f10, 0x38($s0)
/* 0C44 */ multu  $t1, $t5
/* 0C48 */ mflo   $t6
/* 0C4C */ mtc1   $t6, $f4
/* 0C50 */ nop
/* 0C54 */ cvt.s.w $f18, $f4
/* 0C58 */ mul.s  $f6, $f18, $f12
/* 0C5C */ sub.s  $f16, $f10, $f6
/* 0C60 */ swc1   $f16, 0x38($s0)
/* 0C64 */ lh     $t4, 0x24($a3)
/* 0C68 */ lwc1   $f4, 0x38($s0)
/* 0C6C */ mtc1   $t4, $f8
/* 0C70 */ nop
/* 0C74 */ cvt.s.w $f0, $f8
/* 0C78 */ c.le.s $f4, $f0
/* 0C7C */ nop
/* 0C80 */ bc1fl  .LCF0
/* 0C84 */ lh     $t2, 0x26($a3)
/* 0C88 */ swc1   $f0, 0x38($s0)
/* 0C8C */ b      .LCEC
/* 0C90 */ addiu  $v0, $v0, 0x1
/* 0C94 */ lb     $t7, 0x2A($a3)
.LC98:
/* 0C98 */ lbu    $t8, 0x0($a0)
/* 0C9C */ lwc1   $f16, 0x38($s0)
/* 0CA0 */ multu  $t7, $t8
/* 0CA4 */ mflo   $t9
/* 0CA8 */ mtc1   $t9, $f18
/* 0CAC */ nop
/* 0CB0 */ cvt.s.w $f10, $f18
/* 0CB4 */ mul.s  $f6, $f10, $f12
/* 0CB8 */ add.s  $f8, $f16, $f6
/* 0CBC */ swc1   $f8, 0x38($s0)
/* 0CC0 */ lh     $t0, 0x24($a3)
/* 0CC4 */ lwc1   $f18, 0x38($s0)
/* 0CC8 */ mtc1   $t0, $f4
/* 0CCC */ nop
/* 0CD0 */ cvt.s.w $f0, $f4
/* 0CD4 */ c.le.s $f0, $f18
/* 0CD8 */ nop
/* 0CDC */ bc1fl  .LCF0
/* 0CE0 */ lh     $t2, 0x26($a3)
/* 0CE4 */ swc1   $f0, 0x38($s0)
/* 0CE8 */ addiu  $v0, $v0, 0x1
.LCEC:
/* 0CEC */ lh     $t2, 0x26($a3)
.LCF0:
/* 0CF0 */ lh     $t3, 0x20($a3)
/* 0CF4 */ slt    $at, $t2, $t3
/* 0CF8 */ beql   $at, $zero, .LD60
/* 0CFC */ lb     $t7, 0x2B($a3)
/* 0D00 */ lb     $t1, 0x2B($a3)
/* 0D04 */ lbu    $t5, 0x0($a0)
/* 0D08 */ lwc1   $f8, 0x3C($s0)
/* 0D0C */ multu  $t1, $t5
/* 0D10 */ mflo   $t6
/* 0D14 */ mtc1   $t6, $f10
/* 0D18 */ nop
/* 0D1C */ cvt.s.w $f16, $f10
/* 0D20 */ mul.s  $f6, $f16, $f12
/* 0D24 */ sub.s  $f4, $f8, $f6
/* 0D28 */ swc1   $f4, 0x3C($s0)
/* 0D2C */ lh     $t4, 0x26($a3)
/* 0D30 */ lwc1   $f10, 0x3C($s0)
/* 0D34 */ mtc1   $t4, $f18
/* 0D38 */ nop
/* 0D3C */ cvt.s.w $f0, $f18
/* 0D40 */ c.le.s $f10, $f0
/* 0D44 */ nop
/* 0D48 */ bc1fl  .LDB8
/* 0D4C */ addiu  $at, $zero, 0x3
/* 0D50 */ swc1   $f0, 0x3C($s0)
/* 0D54 */ b      .LDB4
/* 0D58 */ addiu  $v0, $v0, 0x1
/* 0D5C */ lb     $t7, 0x2B($a3)
.LD60:
/* 0D60 */ lbu    $t8, 0x0($a0)
/* 0D64 */ lwc1   $f4, 0x3C($s0)
/* 0D68 */ multu  $t7, $t8
/* 0D6C */ mflo   $t9
/* 0D70 */ mtc1   $t9, $f16
/* 0D74 */ nop
/* 0D78 */ cvt.s.w $f8, $f16
/* 0D7C */ mul.s  $f6, $f8, $f12
/* 0D80 */ add.s  $f18, $f4, $f6
/* 0D84 */ swc1   $f18, 0x3C($s0)
/* 0D88 */ lh     $t0, 0x26($a3)
/* 0D8C */ lwc1   $f16, 0x3C($s0)
/* 0D90 */ mtc1   $t0, $f10
/* 0D94 */ nop
/* 0D98 */ cvt.s.w $f0, $f10
/* 0D9C */ c.le.s $f0, $f16
/* 0DA0 */ nop
/* 0DA4 */ bc1fl  .LDB8
/* 0DA8 */ addiu  $at, $zero, 0x3
/* 0DAC */ swc1   $f0, 0x3C($s0)
/* 0DB0 */ addiu  $v0, $v0, 0x1
.LDB4:
/* 0DB4 */ addiu  $at, $zero, 0x3
.LDB8:
/* 0DB8 */ bne    $v0, $at, .L1144
/* 0DBC */ nop
/* 0DC0 */ lh     $a0, 0x1A($a3)
/* 0DC4 */ addiu  $at, $zero, -0x1
/* 0DC8 */ beql   $a0, $at, .LDF0
/* 0DCC */ lb     $t2, 0x42($s0)
/* 0DD0 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DD4 */ addiu  $a1, $zero, 0x1
/* 0DD8 */ sw     $a3, 0x2C($sp)
/* 0DDC */ jalr   $t9
/* 0DE0 */ nop
/* 0DE4 */ lw     $gp, 0x18($sp)
/* 0DE8 */ lw     $a3, 0x2C($sp)
/* 0DEC */ lb     $t2, 0x42($s0)
.LDF0:
/* 0DF0 */ addiu  $t3, $t2, 0x1
/* 0DF4 */ b      .L1144
/* 0DF8 */ sb     $t3, 0x42($s0)
/* 0DFC */ lh     $t1, 0x22($a3)
.LE00:
/* 0E00 */ lh     $t5, 0x1C($a3)
/* 0E04 */ slt    $at, $t1, $t5
/* 0E08 */ beqz   $at, .LE78
/* 0E0C */ nop
/* 0E10 */ lw     $a0, GOT_D_8008C950($gp)
/* 0E14 */ lb     $t6, 0x29($a3)
/* 0E18 */ lw     $at, GOT_ro($gp)
/* 0E1C */ lbu    $t4, 0x0($a0)
/* 0E20 */ lwc1   $f18, 0x34($s0)
/* 0E24 */ lwc1   $f12, %lo(ro_2C)($at)
/* 0E28 */ multu  $t6, $t4
/* 0E2C */ mflo   $t7
/* 0E30 */ mtc1   $t7, $f8
/* 0E34 */ nop
/* 0E38 */ cvt.s.w $f4, $f8
/* 0E3C */ mul.s  $f6, $f4, $f12
/* 0E40 */ add.s  $f10, $f18, $f6
/* 0E44 */ swc1   $f10, 0x34($s0)
/* 0E48 */ lh     $t8, 0x1C($a3)
/* 0E4C */ lwc1   $f8, 0x34($s0)
/* 0E50 */ mtc1   $t8, $f16
/* 0E54 */ nop
/* 0E58 */ cvt.s.w $f0, $f16
/* 0E5C */ c.le.s $f0, $f8
/* 0E60 */ nop
/* 0E64 */ bc1fl  .LEE0
/* 0E68 */ lh     $t1, 0x24($a3)
/* 0E6C */ swc1   $f0, 0x34($s0)
/* 0E70 */ b      .LEDC
/* 0E74 */ addiu  $v0, $zero, 0x1
.LE78:
/* 0E78 */ lw     $a0, GOT_D_8008C950($gp)
/* 0E7C */ lb     $t9, 0x29($a3)
/* 0E80 */ lw     $at, GOT_ro($gp)
/* 0E84 */ lbu    $t0, 0x0($a0)
/* 0E88 */ lwc1   $f10, 0x34($s0)
/* 0E8C */ lwc1   $f12, %lo(ro_30)($at)
/* 0E90 */ multu  $t9, $t0
/* 0E94 */ mflo   $t2
/* 0E98 */ mtc1   $t2, $f4
/* 0E9C */ nop
/* 0EA0 */ cvt.s.w $f18, $f4
/* 0EA4 */ mul.s  $f6, $f18, $f12
/* 0EA8 */ sub.s  $f16, $f10, $f6
/* 0EAC */ swc1   $f16, 0x34($s0)
/* 0EB0 */ lh     $t3, 0x1C($a3)
/* 0EB4 */ lwc1   $f4, 0x34($s0)
/* 0EB8 */ mtc1   $t3, $f8
/* 0EBC */ nop
/* 0EC0 */ cvt.s.w $f0, $f8
/* 0EC4 */ c.le.s $f4, $f0
/* 0EC8 */ nop
/* 0ECC */ bc1fl  .LEE0
/* 0ED0 */ lh     $t1, 0x24($a3)
/* 0ED4 */ swc1   $f0, 0x34($s0)
/* 0ED8 */ addiu  $v0, $zero, 0x1
.LEDC:
/* 0EDC */ lh     $t1, 0x24($a3)
.LEE0:
/* 0EE0 */ lh     $t5, 0x1E($a3)
/* 0EE4 */ slt    $at, $t1, $t5
/* 0EE8 */ beql   $at, $zero, .LF50
/* 0EEC */ lb     $t9, 0x2A($a3)
/* 0EF0 */ lb     $t6, 0x2A($a3)
/* 0EF4 */ lbu    $t4, 0x0($a0)
/* 0EF8 */ lwc1   $f16, 0x38($s0)
/* 0EFC */ multu  $t6, $t4
/* 0F00 */ mflo   $t7
/* 0F04 */ mtc1   $t7, $f18
/* 0F08 */ nop
/* 0F0C */ cvt.s.w $f10, $f18
/* 0F10 */ mul.s  $f6, $f10, $f12
/* 0F14 */ add.s  $f8, $f16, $f6
/* 0F18 */ swc1   $f8, 0x38($s0)
/* 0F1C */ lh     $t8, 0x1E($a3)
/* 0F20 */ lwc1   $f18, 0x38($s0)
/* 0F24 */ mtc1   $t8, $f4
/* 0F28 */ nop
/* 0F2C */ cvt.s.w $f0, $f4
/* 0F30 */ c.le.s $f0, $f18
/* 0F34 */ nop
/* 0F38 */ bc1fl  .LFA8
/* 0F3C */ lh     $t1, 0x26($a3)
/* 0F40 */ swc1   $f0, 0x38($s0)
/* 0F44 */ b      .LFA4
/* 0F48 */ addiu  $v0, $v0, 0x1
/* 0F4C */ lb     $t9, 0x2A($a3)
.LF50:
/* 0F50 */ lbu    $t0, 0x0($a0)
/* 0F54 */ lwc1   $f8, 0x38($s0)
/* 0F58 */ multu  $t9, $t0
/* 0F5C */ mflo   $t2
/* 0F60 */ mtc1   $t2, $f10
/* 0F64 */ nop
/* 0F68 */ cvt.s.w $f16, $f10
/* 0F6C */ mul.s  $f6, $f16, $f12
/* 0F70 */ sub.s  $f4, $f8, $f6
/* 0F74 */ swc1   $f4, 0x38($s0)
/* 0F78 */ lh     $t3, 0x1E($a3)
/* 0F7C */ lwc1   $f10, 0x38($s0)
/* 0F80 */ mtc1   $t3, $f18
/* 0F84 */ nop
/* 0F88 */ cvt.s.w $f0, $f18
/* 0F8C */ c.le.s $f10, $f0
/* 0F90 */ nop
/* 0F94 */ bc1fl  .LFA8
/* 0F98 */ lh     $t1, 0x26($a3)
/* 0F9C */ swc1   $f0, 0x38($s0)
/* 0FA0 */ addiu  $v0, $v0, 0x1
.LFA4:
/* 0FA4 */ lh     $t1, 0x26($a3)
.LFA8:
/* 0FA8 */ lh     $t5, 0x20($a3)
/* 0FAC */ slt    $at, $t1, $t5
/* 0FB0 */ beql   $at, $zero, .L1018
/* 0FB4 */ lb     $t9, 0x2B($a3)
/* 0FB8 */ lb     $t6, 0x2B($a3)
/* 0FBC */ lbu    $t4, 0x0($a0)
/* 0FC0 */ lwc1   $f4, 0x3C($s0)
/* 0FC4 */ multu  $t6, $t4
/* 0FC8 */ mflo   $t7
/* 0FCC */ mtc1   $t7, $f16
/* 0FD0 */ nop
/* 0FD4 */ cvt.s.w $f8, $f16
/* 0FD8 */ mul.s  $f6, $f8, $f12
/* 0FDC */ add.s  $f18, $f4, $f6
/* 0FE0 */ swc1   $f18, 0x3C($s0)
/* 0FE4 */ lh     $t8, 0x20($a3)
/* 0FE8 */ lwc1   $f16, 0x3C($s0)
/* 0FEC */ mtc1   $t8, $f10
/* 0FF0 */ nop
/* 0FF4 */ cvt.s.w $f0, $f10
/* 0FF8 */ c.le.s $f0, $f16
/* 0FFC */ nop
/* 1000 */ bc1fl  .L1070
/* 1004 */ addiu  $at, $zero, 0x3
/* 1008 */ swc1   $f0, 0x3C($s0)
/* 100C */ b      .L106C
/* 1010 */ addiu  $v0, $v0, 0x1
/* 1014 */ lb     $t9, 0x2B($a3)
.L1018:
/* 1018 */ lbu    $t0, 0x0($a0)
/* 101C */ lwc1   $f18, 0x3C($s0)
/* 1020 */ multu  $t9, $t0
/* 1024 */ mflo   $t2
/* 1028 */ mtc1   $t2, $f8
/* 102C */ nop
/* 1030 */ cvt.s.w $f4, $f8
/* 1034 */ mul.s  $f6, $f4, $f12
/* 1038 */ sub.s  $f10, $f18, $f6
/* 103C */ swc1   $f10, 0x3C($s0)
/* 1040 */ lh     $t3, 0x20($a3)
/* 1044 */ lwc1   $f8, 0x3C($s0)
/* 1048 */ mtc1   $t3, $f16
/* 104C */ nop
/* 1050 */ cvt.s.w $f0, $f16
/* 1054 */ c.le.s $f8, $f0
/* 1058 */ nop
/* 105C */ bc1fl  .L1070
/* 1060 */ addiu  $at, $zero, 0x3
/* 1064 */ swc1   $f0, 0x3C($s0)
/* 1068 */ addiu  $v0, $v0, 0x1
.L106C:
/* 106C */ addiu  $at, $zero, 0x3
.L1070:
/* 1070 */ bne    $v0, $at, .L1144
/* 1074 */ nop
/* 1078 */ lh     $a0, 0x1A($a3)
/* 107C */ addiu  $at, $zero, -0x1
/* 1080 */ beql   $a0, $at, .L10A8
/* 1084 */ lb     $t1, 0x42($s0)
/* 1088 */ lw     $t9, GOT_bitTableSet($gp)
/* 108C */ addiu  $a1, $zero, 0x1
/* 1090 */ sw     $a3, 0x2C($sp)
/* 1094 */ jalr   $t9
/* 1098 */ nop
/* 109C */ lw     $gp, 0x18($sp)
/* 10A0 */ lw     $a3, 0x2C($sp)
/* 10A4 */ lb     $t1, 0x42($s0)
.L10A8:
/* 10A8 */ addiu  $t5, $t1, 0x1
/* 10AC */ b      .L1144
/* 10B0 */ sb     $t5, 0x42($s0)
.L10B4:
/* 10B4 */ lb     $t6, 0x29($a3)
/* 10B8 */ lw     $at, GOT_ro($gp)
/* 10BC */ lwc1   $f8, 0x8($s0)
/* 10C0 */ mtc1   $t6, $f4
/* 10C4 */ lwc1   $f12, %lo(ro_34)($at)
/* 10C8 */ lw     $at, GOT_D_8008C958($gp)
/* 10CC */ cvt.s.w $f18, $f4
/* 10D0 */ lwc1   $f2, 0x10($s0)
/* 10D4 */ lwc1   $f6, 0x0($at)
/* 10D8 */ mul.s  $f10, $f18, $f6
/* 10DC */ nop
/* 10E0 */ mul.s  $f16, $f10, $f12
/* 10E4 */ add.s  $f4, $f8, $f16
/* 10E8 */ swc1   $f4, 0x8($s0)
/* 10EC */ lwc1   $f0, 0x8($s0)
/* 10F0 */ c.lt.s $f2, $f0
/* 10F4 */ nop
/* 10F8 */ bc1f   .L1130
/* 10FC */ nop
/* 1100 */ swc1   $f2, 0x8($s0)
/* 1104 */ lw     $t9, GOT_bitTableSet($gp)
/* 1108 */ lh     $a0, 0x1A($a3)
/* 110C */ sw     $a3, 0x2C($sp)
/* 1110 */ jalr   $t9
/* 1114 */ addiu  $a1, $zero, 0x1
/* 1118 */ lb     $t4, 0x42($s0)
/* 111C */ lw     $gp, 0x18($sp)
/* 1120 */ lw     $a3, 0x2C($sp)
/* 1124 */ addiu  $t7, $t4, 0x1
/* 1128 */ sb     $t7, 0x42($s0)
/* 112C */ lwc1   $f0, 0x8($s0)
.L1130:
/* 1130 */ lui    $at, 0x4248
/* 1134 */ mtc1   $at, $f18
/* 1138 */ nop
/* 113C */ sub.s  $f6, $f0, $f18
/* 1140 */ swc1   $f6, 0xC($s0)
.L1144:
/* 1144 */ lw     $t9, GOT_text($gp)
/* 1148 */ or     $a0, $s0, $zero
/* 114C */ or     $a1, $a3, $zero
/* 1150 */ addiu  $t9, $t9, %lo(XYZAnimator_apply)
/* 1154 */ jalr   $t9
/* 1158 */ lw     $a2, 0x24($sp)
/* 115C */ lw     $gp, 0x18($sp)
.L1160:
/* 1160 */ lw     $ra, 0x1C($sp)
.L1164:
/* 1164 */ lw     $s0, 0x14($sp)
/* 1168 */ addiu  $sp, $sp, 0x30
/* 116C */ jr     $ra
/* 1170 */ nop

# moves the vertices and bounds of its shapes, evenly or by distance
glabel XYZAnimator_apply
/* 1174 */ lui    $gp, 0x0
/* 1178 */ ori    $gp, $gp, 0x0
/* 117C */ nop
/* 1180 */ addiu  $sp, $sp, -0x8
/* 1184 */ sw     $s0, 0x4($sp)
/* 1188 */ or     $s0, $a1, $zero
/* 118C */ lh     $t6, 0x30($a2)
/* 1190 */ or     $v1, $zero, $zero
/* 1194 */ or     $a3, $zero, $zero
/* 1198 */ andi   $t7, $t6, 0x1
/* 119C */ lh     $t6, 0x36($a2)
/* 11A0 */ sll    $t8, $t7, 2
/* 11A4 */ addu   $t9, $a2, $t8
/* 11A8 */ lw     $v0, 0x20($t9)
/* 11AC */ or     $t0, $zero, $zero
/* 11B0 */ blez   $t6, .L15D0
/* 11B4 */ lw     $t1, 0xC($a2)
/* 11B8 */ lui    $at, 0x3F80
/* 11BC */ mtc1   $at, $f12
/* 11C0 */ lw     $at, GOT_ro($gp)
/* 11C4 */ mtc1   $zero, $f14
/* 11C8 */ or     $a1, $t1, $zero
/* 11CC */ addiu  $t5, $zero, 0x3
/* 11D0 */ lwc1   $f2, %lo(ro_38)($at)
/* 11D4 */ lb     $t7, 0x40($a0)
.L11D8:
/* 11D8 */ lbu    $t8, 0x14($a1)
/* 11DC */ bnel   $t7, $t8, .L15BC
/* 11E0 */ lh     $t6, 0x36($a2)
/* 11E4 */ lw     $t9, 0x1C($a0)
/* 11E8 */ sll    $t1, $t0, 1
/* 11EC */ lwc1   $f8, 0x38($a0)
/* 11F0 */ addu   $t6, $t9, $t1
/* 11F4 */ lh     $t7, 0x0($t6)
/* 11F8 */ lh     $t3, 0x4($a1)
/* 11FC */ sll    $t4, $a3, 2
/* 1200 */ mtc1   $t7, $f4
/* 1204 */ addiu  $t0, $t0, 0x1
/* 1208 */ subu   $t4, $t4, $a3
/* 120C */ cvt.s.w $f6, $f4
/* 1210 */ add.s  $f10, $f6, $f8
/* 1214 */ trunc.w.s $f16, $f10
/* 1218 */ mfc1   $t9, $f16
/* 121C */ nop
/* 1220 */ sh     $t9, 0x8($a1)
/* 1224 */ lw     $t6, 0x24($a0)
/* 1228 */ lwc1   $f6, 0x34($a0)
/* 122C */ addu   $t7, $t6, $t1
/* 1230 */ lh     $t8, 0x0($t7)
/* 1234 */ mtc1   $t8, $f18
/* 1238 */ nop
/* 123C */ cvt.s.w $f4, $f18
/* 1240 */ add.s  $f8, $f4, $f6
/* 1244 */ trunc.w.s $f10, $f8
/* 1248 */ mfc1   $t7, $f10
/* 124C */ nop
/* 1250 */ sra    $t8, $t7, 2
/* 1254 */ andi   $t9, $t7, 0x3
/* 1258 */ sb     $t8, 0xC($a1)
/* 125C */ sb     $t9, 0x17($a1)
/* 1260 */ lw     $t6, 0x2C($a0)
/* 1264 */ lwc1   $f4, 0x3C($a0)
/* 1268 */ addu   $t7, $t6, $t1
/* 126C */ lh     $t8, 0x0($t7)
/* 1270 */ mtc1   $t8, $f16
/* 1274 */ nop
/* 1278 */ cvt.s.w $f18, $f16
/* 127C */ add.s  $f6, $f18, $f4
/* 1280 */ trunc.w.s $f8, $f6
/* 1284 */ mfc1   $t7, $f8
/* 1288 */ nop
/* 128C */ sra    $t8, $t7, 2
/* 1290 */ andi   $t6, $t7, 0x3
/* 1294 */ sb     $t8, 0xE($a1)
/* 1298 */ sll    $t7, $t6, 2
/* 129C */ or     $t8, $t9, $t7
/* 12A0 */ sb     $t8, 0x17($a1)
/* 12A4 */ lw     $t6, 0x20($a0)
/* 12A8 */ lwc1   $f18, 0x38($a0)
/* 12AC */ addu   $t9, $t6, $t1
/* 12B0 */ lh     $t7, 0x0($t9)
/* 12B4 */ mtc1   $t7, $f10
/* 12B8 */ nop
/* 12BC */ cvt.s.w $f16, $f10
/* 12C0 */ add.s  $f4, $f16, $f18
/* 12C4 */ trunc.w.s $f6, $f4
/* 12C8 */ mfc1   $t6, $f6
/* 12CC */ nop
/* 12D0 */ sh     $t6, 0xA($a1)
/* 12D4 */ lw     $t9, 0x28($a0)
/* 12D8 */ lwc1   $f16, 0x34($a0)
/* 12DC */ lbu    $t6, 0x17($a1)
/* 12E0 */ addu   $t7, $t9, $t1
/* 12E4 */ lh     $t8, 0x0($t7)
/* 12E8 */ mtc1   $t8, $f8
/* 12EC */ nop
/* 12F0 */ cvt.s.w $f10, $f8
/* 12F4 */ add.s  $f18, $f10, $f16
/* 12F8 */ trunc.w.s $f4, $f18
/* 12FC */ mfc1   $t7, $f4
/* 1300 */ nop
/* 1304 */ sra    $t8, $t7, 2
/* 1308 */ andi   $t9, $t7, 0x3
/* 130C */ sb     $t8, 0xD($a1)
/* 1310 */ sll    $t7, $t9, 4
/* 1314 */ or     $t8, $t6, $t7
/* 1318 */ sb     $t8, 0x17($a1)
/* 131C */ lw     $t9, 0x30($a0)
/* 1320 */ lwc1   $f10, 0x3C($a0)
/* 1324 */ addu   $t6, $t9, $t1
/* 1328 */ lh     $t7, 0x0($t6)
/* 132C */ sll    $t1, $t3, 4
/* 1330 */ addu   $t2, $v0, $t1
/* 1334 */ mtc1   $t7, $f6
/* 1338 */ nop
/* 133C */ cvt.s.w $f8, $f6
/* 1340 */ add.s  $f16, $f8, $f10
/* 1344 */ trunc.w.s $f18, $f16
/* 1348 */ mfc1   $t9, $f18
/* 134C */ nop
/* 1350 */ sra    $t7, $t9, 2
/* 1354 */ sll    $t6, $t9, 6
/* 1358 */ lh     $t9, 0x1C($a1)
/* 135C */ sb     $t7, 0xF($a1)
/* 1360 */ or     $t7, $t8, $t6
/* 1364 */ slt    $at, $t3, $t9
/* 1368 */ beqz   $at, .L15B8
/* 136C */ sb     $t7, 0x17($a1)
/* 1370 */ sll    $t8, $t4, 1
/* 1374 */ or     $t4, $t8, $zero
.L1378:
/* 1378 */ lbu    $t6, 0x2C($s0)
/* 137C */ addiu  $t3, $t3, 0x1
/* 1380 */ beql   $t5, $t6, .L1450
/* 1384 */ lw     $t6, 0x14($a0)
/* 1388 */ lw     $t7, 0x18($a0)
/* 138C */ lwc1   $f8, 0x34($a0)
/* 1390 */ addu   $t9, $t7, $t4
/* 1394 */ lh     $t8, 0x0($t9)
/* 1398 */ mtc1   $t8, $f4
/* 139C */ nop
/* 13A0 */ cvt.s.w $f6, $f4
/* 13A4 */ add.s  $f10, $f6, $f8
/* 13A8 */ trunc.w.s $f16, $f10
/* 13AC */ mfc1   $t7, $f16
/* 13B0 */ nop
/* 13B4 */ sh     $t7, 0x0($t2)
/* 13B8 */ lw     $t9, 0x18($a0)
/* 13BC */ lwc1   $f6, 0x38($a0)
/* 13C0 */ addu   $t8, $t9, $t4
/* 13C4 */ lh     $t6, 0x2($t8)
/* 13C8 */ mtc1   $t6, $f18
/* 13CC */ nop
/* 13D0 */ cvt.s.w $f4, $f18
/* 13D4 */ add.s  $f8, $f4, $f6
/* 13D8 */ trunc.w.s $f10, $f8
/* 13DC */ mfc1   $t9, $f10
/* 13E0 */ nop
/* 13E4 */ sh     $t9, 0x2($t2)
/* 13E8 */ lw     $t8, 0x18($a0)
/* 13EC */ lwc1   $f4, 0x3C($a0)
/* 13F0 */ addu   $t6, $t8, $t4
/* 13F4 */ lh     $t7, 0x4($t6)
/* 13F8 */ lh     $t6, 0x0($t2)
/* 13FC */ mtc1   $t7, $f16
/* 1400 */ nop
/* 1404 */ cvt.s.w $f18, $f16
/* 1408 */ add.s  $f6, $f18, $f4
/* 140C */ trunc.w.s $f8, $f6
/* 1410 */ mfc1   $t8, $f8
/* 1414 */ nop
/* 1418 */ sh     $t8, 0x4($t2)
/* 141C */ lw     $t7, 0x4($a2)
/* 1420 */ addu   $t9, $t7, $t1
/* 1424 */ sh     $t6, 0x0($t9)
/* 1428 */ lw     $t7, 0x4($a2)
/* 142C */ lh     $t8, 0x2($t2)
/* 1430 */ addu   $t6, $t7, $t1
/* 1434 */ sh     $t8, 0x2($t6)
/* 1438 */ lw     $t7, 0x4($a2)
/* 143C */ lh     $t9, 0x4($t2)
/* 1440 */ addu   $t8, $t7, $t1
/* 1444 */ b      .L159C
/* 1448 */ sh     $t9, 0x4($t8)
/* 144C */ lw     $t6, 0x14($a0)
.L1450:
/* 1450 */ sll    $t7, $a3, 2
/* 1454 */ lwc1   $f16, 0xC($a0)
/* 1458 */ addu   $t9, $t6, $t7
/* 145C */ lwc1   $f10, 0x0($t9)
/* 1460 */ sub.s  $f18, $f10, $f16
/* 1464 */ mul.s  $f0, $f18, $f2
/* 1468 */ c.lt.s $f12, $f0
/* 146C */ nop
/* 1470 */ bc1fl  .L1484
/* 1474 */ c.lt.s $f0, $f14
/* 1478 */ b      .L1494
/* 147C */ mov.s  $f0, $f12
/* 1480 */ c.lt.s $f0, $f14
.L1484:
/* 1484 */ nop
/* 1488 */ bc1fl  .L1498
/* 148C */ lw     $t8, 0x18($a0)
/* 1490 */ mov.s  $f0, $f14
.L1494:
/* 1494 */ lw     $t8, 0x18($a0)
.L1498:
/* 1498 */ lh     $t9, 0x22($s0)
/* 149C */ lwc1   $f8, 0x34($a0)
/* 14A0 */ addu   $t6, $t8, $t4
/* 14A4 */ lh     $t8, 0x1C($s0)
/* 14A8 */ lh     $t7, 0x0($t6)
/* 14AC */ subu   $t6, $t9, $t8
/* 14B0 */ mtc1   $t6, $f16
/* 14B4 */ mtc1   $t7, $f4
/* 14B8 */ cvt.s.w $f18, $f16
/* 14BC */ cvt.s.w $f6, $f4
/* 14C0 */ mul.s  $f4, $f0, $f18
/* 14C4 */ add.s  $f10, $f6, $f8
/* 14C8 */ add.s  $f6, $f10, $f4
/* 14CC */ trunc.w.s $f8, $f6
/* 14D0 */ mfc1   $t9, $f8
/* 14D4 */ nop
/* 14D8 */ sh     $t9, 0x0($t2)
/* 14DC */ lw     $t8, 0x18($a0)
/* 14E0 */ lh     $t9, 0x24($s0)
/* 14E4 */ lwc1   $f10, 0x38($a0)
/* 14E8 */ addu   $t6, $t8, $t4
/* 14EC */ lh     $t8, 0x1E($s0)
/* 14F0 */ lh     $t7, 0x2($t6)
/* 14F4 */ subu   $t6, $t9, $t8
/* 14F8 */ mtc1   $t6, $f6
/* 14FC */ mtc1   $t7, $f16
/* 1500 */ cvt.s.w $f8, $f6
/* 1504 */ cvt.s.w $f18, $f16
/* 1508 */ mul.s  $f16, $f0, $f8
/* 150C */ add.s  $f4, $f18, $f10
/* 1510 */ add.s  $f18, $f4, $f16
/* 1514 */ trunc.w.s $f10, $f18
/* 1518 */ mfc1   $t9, $f10
/* 151C */ nop
/* 1520 */ sh     $t9, 0x2($t2)
/* 1524 */ lw     $t8, 0x18($a0)
/* 1528 */ lh     $t9, 0x26($s0)
/* 152C */ lwc1   $f4, 0x3C($a0)
/* 1530 */ addu   $t6, $t8, $t4
/* 1534 */ lh     $t8, 0x20($s0)
/* 1538 */ lh     $t7, 0x4($t6)
/* 153C */ subu   $t6, $t9, $t8
/* 1540 */ mtc1   $t6, $f18
/* 1544 */ mtc1   $t7, $f6
/* 1548 */ lh     $t8, 0x0($t2)
/* 154C */ cvt.s.w $f10, $f18
/* 1550 */ cvt.s.w $f8, $f6
/* 1554 */ mul.s  $f6, $f0, $f10
/* 1558 */ add.s  $f16, $f8, $f4
/* 155C */ add.s  $f8, $f16, $f6
/* 1560 */ trunc.w.s $f4, $f8
/* 1564 */ mfc1   $t9, $f4
/* 1568 */ nop
/* 156C */ sh     $t9, 0x4($t2)
/* 1570 */ lw     $t6, 0x4($a2)
/* 1574 */ addu   $t7, $t6, $t1
/* 1578 */ sh     $t8, 0x0($t7)
/* 157C */ lw     $t6, 0x4($a2)
/* 1580 */ lh     $t9, 0x2($t2)
/* 1584 */ addu   $t8, $t6, $t1
/* 1588 */ sh     $t9, 0x2($t8)
/* 158C */ lw     $t6, 0x4($a2)
/* 1590 */ lh     $t7, 0x4($t2)
/* 1594 */ addu   $t9, $t6, $t1
/* 1598 */ sh     $t7, 0x4($t9)
.L159C:
/* 159C */ lh     $t8, 0x1C($a1)
/* 15A0 */ addiu  $t1, $t1, 0x10
/* 15A4 */ addiu  $t2, $t2, 0x10
/* 15A8 */ slt    $at, $t3, $t8
/* 15AC */ addiu  $a3, $a3, 0x1
/* 15B0 */ bnez   $at, .L1378
/* 15B4 */ addiu  $t4, $t4, 0x6
.L15B8:
/* 15B8 */ lh     $t6, 0x36($a2)
.L15BC:
/* 15BC */ addiu  $v1, $v1, 0x1
/* 15C0 */ addiu  $a1, $a1, 0x18
/* 15C4 */ slt    $at, $v1, $t6
/* 15C8 */ bnel   $at, $zero, .L11D8
/* 15CC */ lb     $t7, 0x40($a0)
.L15D0:
/* 15D0 */ lw     $s0, 0x4($sp)
/* 15D4 */ jr     $ra
/* 15D8 */ addiu  $sp, $sp, 0x8

# export 2
glabel XYZAnimator_update
/* 15DC */ sw     $a0, 0x0($sp)
/* 15E0 */ jr     $ra
/* 15E4 */ nop

# export 3
glabel XYZAnimator_print
/* 15E8 */ lui    $gp, 0x0
/* 15EC */ ori    $gp, $gp, 0x0
/* 15F0 */ nop
/* 15F4 */ addiu  $sp, $sp, -0x28
/* 15F8 */ sw     $ra, 0x24($sp)
/* 15FC */ sw     $gp, 0x20($sp)
/* 1600 */ lb     $t6, 0x3F($sp)
/* 1604 */ lw     $t7, 0x38($sp)
/* 1608 */ lui    $at, 0x3F80
/* 160C */ beql   $t6, $zero, .L1630
/* 1610 */ lw     $ra, 0x24($sp)
/* 1614 */ lw     $t9, GOT_objDrawModel($gp)
/* 1618 */ mtc1   $at, $f18
/* 161C */ sw     $t7, 0x10($sp)
/* 1620 */ jalr   $t9
/* 1624 */ swc1   $f18, 0x14($sp)
/* 1628 */ lw     $gp, 0x20($sp)
/* 162C */ lw     $ra, 0x24($sp)
.L1630:
/* 1630 */ addiu  $sp, $sp, 0x28
/* 1634 */ jr     $ra
/* 1638 */ nop

# export 4
glabel XYZAnimator_free
/* 163C */ lui    $gp, 0x0
/* 1640 */ ori    $gp, $gp, 0x0
/* 1644 */ nop
/* 1648 */ addiu  $sp, $sp, -0x30
/* 164C */ mtc1   $zero, $f0
/* 1650 */ sw     $ra, 0x1C($sp)
/* 1654 */ sw     $gp, 0x18($sp)
/* 1658 */ sw     $s0, 0x14($sp)
/* 165C */ lw     $s0, 0xB8($a0)
/* 1660 */ lw     $t6, 0x4C($a0)
/* 1664 */ sw     $t6, 0x24($sp)
/* 1668 */ swc1   $f0, 0x34($s0)
/* 166C */ swc1   $f0, 0x38($s0)
/* 1670 */ bnez   $a1, .L16D4
/* 1674 */ swc1   $f0, 0x3C($s0)
/* 1678 */ lw     $t9, GOT_trackFindBlock($gp)
/* 167C */ lwc1   $f12, 0xC($a0)
/* 1680 */ lwc1   $f14, 0x10($a0)
/* 1684 */ jalr   $t9
/* 1688 */ lw     $a2, 0x14($a0)
/* 168C */ lw     $gp, 0x18($sp)
/* 1690 */ or     $a0, $v0, $zero
/* 1694 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 1698 */ jalr   $t9
/* 169C */ nop
/* 16A0 */ lw     $gp, 0x18($sp)
/* 16A4 */ beqz   $v0, .L16D4
/* 16A8 */ or     $a2, $v0, $zero
/* 16AC */ lw     $t7, 0x4($s0)
/* 16B0 */ beql   $t7, $zero, .L16D8
/* 16B4 */ lw     $a0, 0x14($s0)
/* 16B8 */ lw     $t9, GOT_text($gp)
/* 16BC */ or     $a0, $s0, $zero
/* 16C0 */ lw     $a1, 0x24($sp)
/* 16C4 */ addiu  $t9, $t9, %lo(XYZAnimator_apply)
/* 16C8 */ jalr   $t9
/* 16CC */ nop
/* 16D0 */ lw     $gp, 0x18($sp)
.L16D4:
/* 16D4 */ lw     $a0, 0x14($s0)
.L16D8:
/* 16D8 */ beql   $a0, $zero, .L16F4
/* 16DC */ lw     $a0, 0x18($s0)
/* 16E0 */ lw     $t9, GOT_mmFree($gp)
/* 16E4 */ jalr   $t9
/* 16E8 */ nop
/* 16EC */ lw     $gp, 0x18($sp)
/* 16F0 */ lw     $a0, 0x18($s0)
.L16F4:
/* 16F4 */ beql   $a0, $zero, .L1710
/* 16F8 */ lw     $a0, 0x1C($s0)
/* 16FC */ lw     $t9, GOT_mmFree($gp)
/* 1700 */ jalr   $t9
/* 1704 */ nop
/* 1708 */ lw     $gp, 0x18($sp)
/* 170C */ lw     $a0, 0x1C($s0)
.L1710:
/* 1710 */ beql   $a0, $zero, .L172C
/* 1714 */ lw     $a0, 0x20($s0)
/* 1718 */ lw     $t9, GOT_mmFree($gp)
/* 171C */ jalr   $t9
/* 1720 */ nop
/* 1724 */ lw     $gp, 0x18($sp)
/* 1728 */ lw     $a0, 0x20($s0)
.L172C:
/* 172C */ beql   $a0, $zero, .L1748
/* 1730 */ lw     $a0, 0x24($s0)
/* 1734 */ lw     $t9, GOT_mmFree($gp)
/* 1738 */ jalr   $t9
/* 173C */ nop
/* 1740 */ lw     $gp, 0x18($sp)
/* 1744 */ lw     $a0, 0x24($s0)
.L1748:
/* 1748 */ beql   $a0, $zero, .L1764
/* 174C */ lw     $a0, 0x28($s0)
/* 1750 */ lw     $t9, GOT_mmFree($gp)
/* 1754 */ jalr   $t9
/* 1758 */ nop
/* 175C */ lw     $gp, 0x18($sp)
/* 1760 */ lw     $a0, 0x28($s0)
.L1764:
/* 1764 */ beql   $a0, $zero, .L1780
/* 1768 */ lw     $a0, 0x2C($s0)
/* 176C */ lw     $t9, GOT_mmFree($gp)
/* 1770 */ jalr   $t9
/* 1774 */ nop
/* 1778 */ lw     $gp, 0x18($sp)
/* 177C */ lw     $a0, 0x2C($s0)
.L1780:
/* 1780 */ beql   $a0, $zero, .L179C
/* 1784 */ lw     $a0, 0x30($s0)
/* 1788 */ lw     $t9, GOT_mmFree($gp)
/* 178C */ jalr   $t9
/* 1790 */ nop
/* 1794 */ lw     $gp, 0x18($sp)
/* 1798 */ lw     $a0, 0x30($s0)
.L179C:
/* 179C */ beql   $a0, $zero, .L17B8
/* 17A0 */ lw     $ra, 0x1C($sp)
/* 17A4 */ lw     $t9, GOT_mmFree($gp)
/* 17A8 */ jalr   $t9
/* 17AC */ nop
/* 17B0 */ lw     $gp, 0x18($sp)
/* 17B4 */ lw     $ra, 0x1C($sp)
.L17B8:
/* 17B8 */ lw     $s0, 0x14($sp)
/* 17BC */ addiu  $sp, $sp, 0x30
/* 17C0 */ jr     $ra
/* 17C4 */ nop

# export 5
glabel XYZAnimator_getModelFlags
/* 17C8 */ sw     $a0, 0x0($sp)
/* 17CC */ or     $v0, $zero, $zero
/* 17D0 */ jr     $ra
/* 17D4 */ nop

# export 6
glabel XYZAnimator_getStateSize
/* 17D8 */ sw     $a0, 0x0($sp)
/* 17DC */ sw     $a1, 0x4($sp)
/* 17E0 */ addiu  $v0, $zero, 0x44
/* 17E4 */ jr     $ra
/* 17E8 */ nop

# stores the distance of each vertex of its shapes
glabel XYZAnimator_measure
/* 17EC */ lui    $gp, 0x0
/* 17F0 */ ori    $gp, $gp, 0x0
/* 17F4 */ nop
/* 17F8 */ addiu  $sp, $sp, -0x50
/* 17FC */ sw     $s6, 0x40($sp)
/* 1800 */ sw     $s0, 0x28($sp)
/* 1804 */ or     $s0, $a0, $zero
/* 1808 */ or     $s6, $a1, $zero
/* 180C */ sw     $ra, 0x4C($sp)
/* 1810 */ sw     $gp, 0x48($sp)
/* 1814 */ sw     $s7, 0x44($sp)
/* 1818 */ sw     $s5, 0x3C($sp)
/* 181C */ sw     $s4, 0x38($sp)
/* 1820 */ sw     $s3, 0x34($sp)
/* 1824 */ sw     $s2, 0x30($sp)
/* 1828 */ sw     $s1, 0x2C($sp)
/* 182C */ sdc1   $f22, 0x20($sp)
/* 1830 */ sdc1   $f20, 0x18($sp)
/* 1834 */ lw     $t9, GOT_trackFindBlock($gp)
/* 1838 */ lwc1   $f12, 0xC($s0)
/* 183C */ lwc1   $f14, 0x10($s0)
/* 1840 */ jalr   $t9
/* 1844 */ lw     $a2, 0x14($s0)
/* 1848 */ lw     $gp, 0x48($sp)
/* 184C */ or     $a0, $v0, $zero
/* 1850 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 1854 */ jalr   $t9
/* 1858 */ nop
/* 185C */ lw     $gp, 0x48($sp)
/* 1860 */ beqz   $v0, .L19D0
/* 1864 */ or     $s5, $v0, $zero
/* 1868 */ lh     $t6, 0x30($v0)
/* 186C */ andi   $t7, $t6, 0x8
/* 1870 */ beql   $t7, $zero, .L19D4
/* 1874 */ lw     $ra, 0x4C($sp)
/* 1878 */ lw     $s2, GOT_D_80092A70($gp)
/* 187C */ lwc1   $f4, 0xC($s0)
/* 1880 */ lw     $t9, GOT_func_8001647C($gp)
/* 1884 */ lwc1   $f6, 0x0($s2)
/* 1888 */ lui    $at, 0x4420
/* 188C */ mtc1   $at, $f10
/* 1890 */ sub.s  $f8, $f4, $f6
/* 1894 */ jalr   $t9
/* 1898 */ div.s  $f12, $f8, $f10
/* 189C */ lw     $gp, 0x48($sp)
/* 18A0 */ lwc1   $f16, 0x14($s0)
/* 18A4 */ lui    $at, 0x4420
/* 18A8 */ lw     $s4, GOT_D_80092A74($gp)
/* 18AC */ lw     $t9, GOT_func_8001647C($gp)
/* 18B0 */ mtc1   $at, $f6
/* 18B4 */ lwc1   $f18, 0x0($s4)
/* 18B8 */ or     $s1, $v0, $zero
/* 18BC */ sub.s  $f4, $f16, $f18
/* 18C0 */ jalr   $t9
/* 18C4 */ div.s  $f12, $f4, $f6
/* 18C8 */ mtc1   $s1, $f8
/* 18CC */ lui    $at, 0x4420
/* 18D0 */ mtc1   $at, $f0
/* 18D4 */ cvt.s.w $f10, $f8
/* 18D8 */ mtc1   $v0, $f8
/* 18DC */ lwc1   $f18, 0x0($s2)
/* 18E0 */ lwc1   $f6, 0xC($s0)
/* 18E4 */ lh     $v1, 0x36($s5)
/* 18E8 */ lw     $a0, 0xC($s5)
/* 18EC */ mul.s  $f16, $f10, $f0
/* 18F0 */ lw     $gp, 0x48($sp)
/* 18F4 */ or     $s7, $zero, $zero
/* 18F8 */ or     $s3, $zero, $zero
/* 18FC */ cvt.s.w $f10, $f8
/* 1900 */ add.s  $f4, $f16, $f18
/* 1904 */ mul.s  $f16, $f10, $f0
/* 1908 */ lwc1   $f18, 0x0($s4)
/* 190C */ or     $s4, $a0, $zero
/* 1910 */ sub.s  $f20, $f6, $f4
/* 1914 */ lwc1   $f4, 0x14($s0)
/* 1918 */ add.s  $f6, $f16, $f18
/* 191C */ blez   $v1, .L19D0
/* 1920 */ sub.s  $f22, $f4, $f6
.L1924:
/* 1924 */ lb     $t8, 0x40($s6)
/* 1928 */ lbu    $t9, 0x14($s4)
/* 192C */ bnel   $t8, $t9, .L19C4
/* 1930 */ addiu  $s7, $s7, 0x1
/* 1934 */ lh     $s0, 0x4($s4)
/* 1938 */ lh     $t0, 0x1C($s4)
/* 193C */ sll    $s2, $s3, 2
/* 1940 */ sll    $s1, $s0, 4
/* 1944 */ slt    $at, $s0, $t0
/* 1948 */ beql   $at, $zero, .L19C4
/* 194C */ addiu  $s7, $s7, 0x1
.L1950:
/* 1950 */ lw     $t1, 0x4($s5)
/* 1954 */ lw     $t9, GOT_sqrtf($gp)
/* 1958 */ addu   $v0, $t1, $s1
/* 195C */ lh     $t2, 0x0($v0)
/* 1960 */ lh     $t3, 0x4($v0)
/* 1964 */ mtc1   $t2, $f8
/* 1968 */ mtc1   $t3, $f10
/* 196C */ cvt.s.w $f0, $f8
/* 1970 */ cvt.s.w $f2, $f10
/* 1974 */ sub.s  $f0, $f0, $f20
/* 1978 */ sub.s  $f2, $f2, $f22
/* 197C */ mul.s  $f16, $f0, $f0
/* 1980 */ nop
/* 1984 */ mul.s  $f18, $f2, $f2
/* 1988 */ jalr   $t9
/* 198C */ add.s  $f12, $f16, $f18
/* 1990 */ lw     $t4, 0x14($s6)
/* 1994 */ lw     $gp, 0x48($sp)
/* 1998 */ addiu  $s0, $s0, 0x1
/* 199C */ addu   $t5, $t4, $s2
/* 19A0 */ swc1   $f0, 0x0($t5)
/* 19A4 */ lh     $t6, 0x1C($s4)
/* 19A8 */ addiu  $s1, $s1, 0x10
/* 19AC */ addiu  $s2, $s2, 0x4
/* 19B0 */ slt    $at, $s0, $t6
/* 19B4 */ bnez   $at, .L1950
/* 19B8 */ addiu  $s3, $s3, 0x1
/* 19BC */ lh     $v1, 0x36($s5)
/* 19C0 */ addiu  $s7, $s7, 0x1
.L19C4:
/* 19C4 */ slt    $at, $s7, $v1
/* 19C8 */ bnez   $at, .L1924
/* 19CC */ addiu  $s4, $s4, 0x18
.L19D0:
/* 19D0 */ lw     $ra, 0x4C($sp)
.L19D4:
/* 19D4 */ ldc1   $f20, 0x18($sp)
/* 19D8 */ ldc1   $f22, 0x20($sp)
/* 19DC */ lw     $s0, 0x28($sp)
/* 19E0 */ lw     $s1, 0x2C($sp)
/* 19E4 */ lw     $s2, 0x30($sp)
/* 19E8 */ lw     $s3, 0x34($sp)
/* 19EC */ lw     $s4, 0x38($sp)
/* 19F0 */ lw     $s5, 0x3C($sp)
/* 19F4 */ lw     $s6, 0x40($sp)
/* 19F8 */ lw     $s7, 0x44($sp)
/* 19FC */ jr     $ra
/* 1A00 */ addiu  $sp, $sp, 0x50

# keeps the first positions and bounds of its shapes
glabel XYZAnimator_saveShapes
/* 1A04 */ lui    $gp, 0x0
/* 1A08 */ ori    $gp, $gp, 0x0
/* 1A0C */ nop
/* 1A10 */ addiu  $sp, $sp, -0x20
/* 1A14 */ sw     $ra, 0x1C($sp)
/* 1A18 */ sw     $gp, 0x18($sp)
/* 1A1C */ or     $a3, $a1, $zero
/* 1A20 */ lw     $t9, GOT_trackFindBlock($gp)
/* 1A24 */ lwc1   $f12, 0xC($a0)
/* 1A28 */ lwc1   $f14, 0x10($a0)
/* 1A2C */ lw     $a2, 0x14($a0)
/* 1A30 */ jalr   $t9
/* 1A34 */ sw     $a3, 0x24($sp)
/* 1A38 */ lw     $gp, 0x18($sp)
/* 1A3C */ or     $a0, $v0, $zero
/* 1A40 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 1A44 */ jalr   $t9
/* 1A48 */ nop
/* 1A4C */ lw     $gp, 0x18($sp)
/* 1A50 */ lw     $a3, 0x24($sp)
/* 1A54 */ beqz   $v0, .L1BF0
/* 1A58 */ or     $t3, $v0, $zero
/* 1A5C */ lh     $t6, 0x30($v0)
/* 1A60 */ or     $t1, $zero, $zero
/* 1A64 */ andi   $t7, $t6, 0x8
/* 1A68 */ beql   $t7, $zero, .L1BF4
/* 1A6C */ lw     $ra, 0x1C($sp)
/* 1A70 */ lh     $t8, 0x36($v0)
/* 1A74 */ or     $t0, $zero, $zero
/* 1A78 */ or     $t2, $zero, $zero
/* 1A7C */ blez   $t8, .L1BF0
/* 1A80 */ lw     $v1, 0xC($v0)
/* 1A84 */ or     $a2, $v1, $zero
/* 1A88 */ lb     $t9, 0x40($a3)
.L1A8C:
/* 1A8C */ lbu    $t4, 0x14($a2)
/* 1A90 */ bnel   $t9, $t4, .L1BDC
/* 1A94 */ lh     $t4, 0x36($t3)
/* 1A98 */ lw     $t6, 0x1C($a3)
/* 1A9C */ lh     $t5, 0x8($a2)
/* 1AA0 */ sll    $v1, $t2, 1
/* 1AA4 */ addu   $t7, $t6, $v1
/* 1AA8 */ sh     $t5, 0x0($t7)
/* 1AAC */ lw     $t9, 0x20($a3)
/* 1AB0 */ lh     $t8, 0xA($a2)
/* 1AB4 */ addiu  $t2, $t2, 0x1
/* 1AB8 */ addu   $t4, $t9, $v1
/* 1ABC */ sh     $t8, 0x0($t4)
/* 1AC0 */ lbu    $t6, 0x17($a2)
/* 1AC4 */ lbu    $t7, 0xC($a2)
/* 1AC8 */ lw     $t4, 0x24($a3)
/* 1ACC */ andi   $t5, $t6, 0x3
/* 1AD0 */ sll    $t9, $t7, 2
/* 1AD4 */ or     $t8, $t5, $t9
/* 1AD8 */ addu   $t6, $t4, $v1
/* 1ADC */ sh     $t8, 0x0($t6)
/* 1AE0 */ lbu    $t7, 0x17($a2)
/* 1AE4 */ lbu    $t4, 0xD($a2)
/* 1AE8 */ sra    $t5, $t7, 4
/* 1AEC */ lw     $t7, 0x28($a3)
/* 1AF0 */ andi   $t9, $t5, 0x3
/* 1AF4 */ sll    $t8, $t4, 2
/* 1AF8 */ or     $t6, $t9, $t8
/* 1AFC */ addu   $t5, $t7, $v1
/* 1B00 */ sh     $t6, 0x0($t5)
/* 1B04 */ lbu    $t4, 0x17($a2)
/* 1B08 */ lbu    $t7, 0xE($a2)
/* 1B0C */ sra    $t9, $t4, 2
/* 1B10 */ lw     $t4, 0x2C($a3)
/* 1B14 */ andi   $t8, $t9, 0x3
/* 1B18 */ sll    $t6, $t7, 2
/* 1B1C */ or     $t5, $t8, $t6
/* 1B20 */ addu   $t9, $t4, $v1
/* 1B24 */ sh     $t5, 0x0($t9)
/* 1B28 */ lbu    $t7, 0x17($a2)
/* 1B2C */ lbu    $t4, 0xF($a2)
/* 1B30 */ sra    $t8, $t7, 6
/* 1B34 */ lw     $t7, 0x30($a3)
/* 1B38 */ andi   $t6, $t8, 0x3
/* 1B3C */ sll    $t5, $t4, 2
/* 1B40 */ or     $t9, $t6, $t5
/* 1B44 */ addu   $t8, $t7, $v1
/* 1B48 */ sh     $t9, 0x0($t8)
/* 1B4C */ lh     $t4, 0x1C($a2)
/* 1B50 */ lh     $a1, 0x4($a2)
/* 1B54 */ sll    $v1, $t0, 2
/* 1B58 */ subu   $v1, $v1, $t0
/* 1B5C */ slt    $at, $a1, $t4
/* 1B60 */ beqz   $at, .L1BD8
/* 1B64 */ sll    $t6, $v1, 1
/* 1B68 */ or     $v1, $t6, $zero
/* 1B6C */ sll    $a0, $a1, 4
/* 1B70 */ lw     $t5, 0x4($v0)
.L1B74:
/* 1B74 */ lw     $t8, 0x18($a3)
/* 1B78 */ addiu  $a1, $a1, 0x1
/* 1B7C */ addu   $t7, $t5, $a0
/* 1B80 */ lh     $t9, 0x0($t7)
/* 1B84 */ addu   $t4, $t8, $v1
/* 1B88 */ addiu  $t0, $t0, 0x1
/* 1B8C */ sh     $t9, 0x0($t4)
/* 1B90 */ lw     $t6, 0x4($v0)
/* 1B94 */ lw     $t8, 0x18($a3)
/* 1B98 */ addu   $t5, $t6, $a0
/* 1B9C */ lh     $t7, 0x2($t5)
/* 1BA0 */ addu   $t9, $t8, $v1
/* 1BA4 */ sh     $t7, 0x2($t9)
/* 1BA8 */ lw     $t4, 0x4($v0)
/* 1BAC */ lw     $t8, 0x18($a3)
/* 1BB0 */ addu   $t6, $t4, $a0
/* 1BB4 */ lh     $t5, 0x4($t6)
/* 1BB8 */ addu   $t7, $t8, $v1
/* 1BBC */ addiu  $a0, $a0, 0x10
/* 1BC0 */ sh     $t5, 0x4($t7)
/* 1BC4 */ lh     $t9, 0x1C($a2)
/* 1BC8 */ addiu  $v1, $v1, 0x6
/* 1BCC */ slt    $at, $a1, $t9
/* 1BD0 */ bnel   $at, $zero, .L1B74
/* 1BD4 */ lw     $t5, 0x4($v0)
.L1BD8:
/* 1BD8 */ lh     $t4, 0x36($t3)
.L1BDC:
/* 1BDC */ addiu  $t1, $t1, 0x1
/* 1BE0 */ addiu  $a2, $a2, 0x18
/* 1BE4 */ slt    $at, $t1, $t4
/* 1BE8 */ bnel   $at, $zero, .L1A8C
/* 1BEC */ lb     $t9, 0x40($a3)
.L1BF0:
/* 1BF0 */ lw     $ra, 0x1C($sp)
.L1BF4:
/* 1BF4 */ addiu  $sp, $sp, 0x20
/* 1BF8 */ jr     $ra
/* 1BFC */ nop

dll_rodata
jtbl_0:
    .gpword .L518
    .gpword .L7D4
    .gpword .LB34
    .gpword .L10B4
    .gpword .L518
ro_14:
    .word 0x3DCCCCCD  # 0.1f
ro_18:
    .word 0x3DCCCCCD  # 0.1f
ro_1C:
    .word 0x3DCCCCCD  # 0.1f
ro_20:
    .word 0x3DCCCCCD  # 0.1f
ro_24:
    .word 0x3DCCCCCD  # 0.1f
ro_28:
    .word 0x3DCCCCCD  # 0.1f
ro_2C:
    .word 0x3DCCCCCD  # 0.1f
ro_30:
    .word 0x3DCCCCCD  # 0.1f
ro_34:
    .word 0x3DCCCCCD  # 0.1f
ro_38:
    .word 0x3CA3D70A  # 0.02f
    .word 0x00000000
