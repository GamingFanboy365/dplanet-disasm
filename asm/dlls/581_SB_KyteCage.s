# DLL 581 (id 0x8174): SB_KyteCage (objects: SB_KyteCage)
# text 0x900, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   SB_KyteCage_ctor
dll_dtor   SB_KyteCage_dtor
dll_export SB_KyteCage_setup  # 0
dll_export SB_KyteCage_control  # 1
dll_export SB_KyteCage_update  # 2
dll_export SB_KyteCage_print  # 3
dll_export SB_KyteCage_free  # 4
dll_export SB_KyteCage_getModelFlags  # 5
dll_export SB_KyteCage_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import envLightFxStart, 0x14
got_import objGetList, 0x18
got_import objFindJoint, 0x1C
got_import objSetAnim, 0x20
got_import D_8008C950, 0x24
got_import objAdvanceAnim, 0x28
got_import objDrawModel, 0x2C
got_import mtxfFromTransform, 0x30
got_import mtxfMulAffine, 0x34
got_import objSetNextMatrix, 0x38
got_import mtxfTransformPoint, 0x3C
got_import vec3fRotate, 0x40
got_import D_80092A70, 0x44
got_import D_80092A74, 0x48
got_import dllLoad, 0x4C
got_import dllFree, 0x50
dll_gp_relocs
    .word SB_KyteCage_setup
    .word SB_KyteCage_control
    .word SB_KyteCage_print
dll_data_relocs
dll_got_end

dll_text

glabel SB_KyteCage_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel SB_KyteCage_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel SB_KyteCage_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a2, 0x30($sp)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lw     $v0, 0xB8($s0)
/* 0044 */ addiu  $a0, $zero, 0x75
/* 0048 */ addiu  $t6, $t6, %lo(SB_KyteCage_seqCallback)
/* 004C */ sw     $t6, 0xBC($s0)
/* 0050 */ lb     $t7, 0x18($a1)
/* 0054 */ sll    $t8, $t7, 8
/* 0058 */ sh     $t8, 0x0($s0)
/* 005C */ sb     $zero, 0x4($v0)
/* 0060 */ lw     $t9, GOT_bitTableGet($gp)
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ bnez   $v0, .LBC
/* 0070 */ lw     $gp, 0x20($sp)
/* 0074 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0078 */ or     $a0, $s0, $zero
/* 007C */ or     $a1, $s0, $zero
/* 0080 */ addiu  $a2, $zero, 0x58
/* 0084 */ or     $a3, $zero, $zero
/* 0088 */ sw     $zero, 0x10($sp)
/* 008C */ jalr   $t9
/* 0090 */ sw     $zero, 0x14($sp)
/* 0094 */ lw     $gp, 0x20($sp)
/* 0098 */ or     $a0, $s0, $zero
/* 009C */ or     $a1, $s0, $zero
/* 00A0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 00A4 */ addiu  $a2, $zero, 0x6D
/* 00A8 */ or     $a3, $zero, $zero
/* 00AC */ sw     $zero, 0x10($sp)
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $zero, 0x14($sp)
/* 00B8 */ lw     $gp, 0x20($sp)
.LBC:
/* 00BC */ lw     $ra, 0x24($sp)
/* 00C0 */ lw     $s0, 0x1C($sp)
/* 00C4 */ addiu  $sp, $sp, 0x28
/* 00C8 */ jr     $ra
/* 00CC */ nop

# export 1
glabel SB_KyteCage_control
/* 00D0 */ lui    $gp, 0x0
/* 00D4 */ ori    $gp, $gp, 0x0
/* 00D8 */ nop
/* 00DC */ addiu  $sp, $sp, -0x40
/* 00E0 */ sw     $s0, 0x14($sp)
/* 00E4 */ or     $s0, $a0, $zero
/* 00E8 */ sw     $ra, 0x1C($sp)
/* 00EC */ sw     $gp, 0x18($sp)
/* 00F0 */ lw     $a2, 0xB8($s0)
/* 00F4 */ lw     $t6, 0x0($a2)
/* 00F8 */ bnel   $t6, $zero, .L174
/* 00FC */ lw     $t5, 0xDC($s0)
/* 0100 */ lw     $t9, GOT_objGetList($gp)
/* 0104 */ addiu  $a0, $sp, 0x30
/* 0108 */ addiu  $a1, $sp, 0x34
/* 010C */ jalr   $t9
/* 0110 */ sw     $a2, 0x3C($sp)
/* 0114 */ lw     $t7, 0x34($sp)
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lw     $a2, 0x3C($sp)
/* 0120 */ blez   $t7, .L170
/* 0124 */ sw     $zero, 0x30($sp)
/* 0128 */ sw     $zero, 0x30($sp)
/* 012C */ addiu  $a0, $zero, 0x121
.L130:
/* 0130 */ lw     $t8, 0x30($sp)
/* 0134 */ sll    $t9, $t8, 2
/* 0138 */ addu   $t1, $v0, $t9
/* 013C */ lw     $v1, 0x0($t1)
/* 0140 */ lh     $t2, 0x46($v1)
/* 0144 */ bnel   $a0, $t2, .L15C
/* 0148 */ lw     $v1, 0x30($sp)
/* 014C */ sw     $v1, 0x0($a2)
/* 0150 */ lw     $t3, 0x34($sp)
/* 0154 */ sw     $t3, 0x30($sp)
/* 0158 */ lw     $v1, 0x30($sp)
.L15C:
/* 015C */ lw     $t4, 0x34($sp)
/* 0160 */ addiu  $v1, $v1, 0x1
/* 0164 */ slt    $at, $v1, $t4
/* 0168 */ bnez   $at, .L130
/* 016C */ sw     $v1, 0x30($sp)
.L170:
/* 0170 */ lw     $t5, 0xDC($s0)
.L174:
/* 0174 */ addiu  $t6, $zero, 0x1
/* 0178 */ or     $a0, $s0, $zero
/* 017C */ bnel   $t5, $zero, .L18C
/* 0180 */ lw     $v0, 0x30($s0)
/* 0184 */ sw     $t6, 0xDC($s0)
/* 0188 */ lw     $v0, 0x30($s0)
.L18C:
/* 018C */ beqz   $v0, .L23C
/* 0190 */ nop
/* 0194 */ lw     $t9, GOT_objFindJoint($gp)
/* 0198 */ lw     $v1, 0xDC($v0)
/* 019C */ or     $a1, $zero, $zero
/* 01A0 */ jalr   $t9
/* 01A4 */ sw     $v1, 0x2C($sp)
/* 01A8 */ lw     $v1, 0x2C($sp)
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ or     $t0, $v0, $zero
/* 01B4 */ slti   $at, $v1, 0x9
/* 01B8 */ beql   $at, $zero, .L204
/* 01BC */ slti   $at, $v1, 0x9
/* 01C0 */ lh     $t7, 0xA0($s0)
/* 01C4 */ addiu  $at, $zero, 0x5
/* 01C8 */ beql   $t7, $at, .L204
/* 01CC */ slti   $at, $v1, 0x9
/* 01D0 */ lw     $t8, 0x30($s0)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ addiu  $a1, $zero, 0x5
/* 01DC */ lh     $t9, 0x4($t8)
/* 01E0 */ addiu  $a2, $zero, 0x0
/* 01E4 */ or     $a3, $zero, $zero
/* 01E8 */ sh     $t9, 0x4($v0)
/* 01EC */ lw     $t9, GOT_objSetAnim($gp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ b      .L23C
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ slti   $at, $v1, 0x9
.L204:
/* 0204 */ bnez   $at, .L23C
/* 0208 */ nop
/* 020C */ lh     $t1, 0xA0($s0)
/* 0210 */ addiu  $at, $zero, 0x9
/* 0214 */ or     $a0, $s0, $zero
/* 0218 */ beq    $t1, $at, .L23C
/* 021C */ nop
/* 0220 */ sh     $zero, 0x4($t0)
/* 0224 */ lw     $t9, GOT_objSetAnim($gp)
/* 0228 */ addiu  $a1, $zero, 0x9
/* 022C */ addiu  $a2, $zero, 0x0
/* 0230 */ jalr   $t9
/* 0234 */ or     $a3, $zero, $zero
/* 0238 */ lw     $gp, 0x18($sp)
.L23C:
/* 023C */ lw     $t2, GOT_D_8008C950($gp)
/* 0240 */ lui    $a1, 0x3B83
/* 0244 */ ori    $a1, $a1, 0x126F
/* 0248 */ lbu    $t2, 0x0($t2)
/* 024C */ or     $a0, $s0, $zero
/* 0250 */ lui    $at, 0x4F80
/* 0254 */ mtc1   $t2, $f4
/* 0258 */ bgez   $t2, .L26C
/* 025C */ cvt.s.w $f4, $f4
/* 0260 */ mtc1   $at, $f6
/* 0264 */ nop
/* 0268 */ add.s  $f4, $f4, $f6
.L26C:
/* 026C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0270 */ mfc1   $a2, $f4
/* 0274 */ or     $a3, $zero, $zero
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x18($sp)
/* 0284 */ lw     $ra, 0x1C($sp)
/* 0288 */ lw     $s0, 0x14($sp)
/* 028C */ addiu  $sp, $sp, 0x40
/* 0290 */ jr     $ra
/* 0294 */ nop

# export 2
glabel SB_KyteCage_update
/* 0298 */ sw     $a0, 0x0($sp)
/* 029C */ jr     $ra
/* 02A0 */ nop

# export 3
glabel SB_KyteCage_print
/* 02A4 */ lui    $gp, 0x0
/* 02A8 */ ori    $gp, $gp, 0x0
/* 02AC */ nop
/* 02B0 */ addiu  $sp, $sp, -0xC8
/* 02B4 */ sw     $s0, 0x24($sp)
/* 02B8 */ or     $s0, $a0, $zero
/* 02BC */ sw     $ra, 0x2C($sp)
/* 02C0 */ sw     $gp, 0x28($sp)
/* 02C4 */ sw     $a1, 0xCC($sp)
/* 02C8 */ sw     $a2, 0xD0($sp)
/* 02CC */ sw     $a3, 0xD4($sp)
/* 02D0 */ lb     $t6, 0xDF($sp)
/* 02D4 */ beql   $t6, $zero, .L838
/* 02D8 */ lw     $ra, 0x2C($sp)
/* 02DC */ lw     $t9, GOT_bitTableGet($gp)
/* 02E0 */ addiu  $a0, $zero, 0xD0
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ bnez   $v0, .L834
/* 02F0 */ lw     $gp, 0x28($sp)
/* 02F4 */ lw     $t9, GOT_objDrawModel($gp)
/* 02F8 */ lui    $at, 0x3F80
/* 02FC */ mtc1   $at, $f4
/* 0300 */ lw     $t7, 0xD8($sp)
/* 0304 */ or     $a0, $s0, $zero
/* 0308 */ lw     $a1, 0xCC($sp)
/* 030C */ lw     $a2, 0xD0($sp)
/* 0310 */ lw     $a3, 0xD4($sp)
/* 0314 */ sw     $t7, 0x10($sp)
/* 0318 */ jalr   $t9
/* 031C */ swc1   $f4, 0x14($sp)
/* 0320 */ lw     $t8, 0xB8($s0)
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ sw     $t8, 0xC4($sp)
/* 032C */ beqz   $t8, .L834
/* 0330 */ or     $t9, $t8, $zero
/* 0334 */ lw     $v0, 0x0($t8)
/* 0338 */ beql   $v0, $zero, .L838
/* 033C */ lw     $ra, 0x2C($sp)
/* 0340 */ lhu    $t2, 0xB0($v0)
/* 0344 */ or     $t1, $v0, $zero
/* 0348 */ andi   $t3, $t2, 0x40
/* 034C */ beql   $t3, $zero, .L35C
/* 0350 */ lw     $a2, 0x50($s0)
/* 0354 */ sw     $zero, 0x0($t8)
/* 0358 */ lw     $a2, 0x50($s0)
.L35C:
/* 035C */ lb     $a3, 0xAD($s0)
/* 0360 */ lw     $t4, 0x7C($s0)
/* 0364 */ lbu    $t7, 0x70($a2)
/* 0368 */ sll    $t5, $a3, 2
/* 036C */ addu   $t6, $t4, $t5
/* 0370 */ beqz   $t7, .L490
/* 0374 */ lw     $v1, 0x0($t6)
/* 0378 */ lhu    $t0, 0x34($v1)
/* 037C */ lui    $at, 0x4348
/* 0380 */ addiu  $a0, $sp, 0x70
/* 0384 */ andi   $t8, $t0, 0x8
/* 0388 */ beqz   $t8, .L488
/* 038C */ addiu  $a1, $sp, 0x40
/* 0390 */ lw     $t2, 0x2C($a2)
/* 0394 */ mtc1   $at, $f6
/* 0398 */ andi   $t9, $t0, 0x1
/* 039C */ sll    $t4, $t9, 2
/* 03A0 */ lui    $at, 0xC348
/* 03A4 */ mtc1   $at, $f10
/* 03A8 */ addu   $t5, $v1, $t4
/* 03AC */ addu   $t3, $t2, $a3
/* 03B0 */ lb     $t7, 0x2A($t3)
/* 03B4 */ lw     $t6, 0xC($t5)
/* 03B8 */ lw     $at, GOT_ro($gp)
/* 03BC */ mtc1   $zero, $f8
/* 03C0 */ sll    $t8, $t7, 6
/* 03C4 */ lwc1   $f16, %lo(ro_0)($at)
/* 03C8 */ addu   $t2, $t6, $t8
/* 03CC */ sw     $t2, 0xB0($sp)
/* 03D0 */ swc1   $f6, 0x4C($sp)
/* 03D4 */ swc1   $f10, 0x54($sp)
/* 03D8 */ swc1   $f8, 0x50($sp)
/* 03DC */ swc1   $f16, 0x48($sp)
/* 03E0 */ lh     $t9, 0x0($s0)
/* 03E4 */ lh     $t3, 0x0($t1)
/* 03E8 */ sh     $zero, 0x42($sp)
/* 03EC */ sh     $zero, 0x44($sp)
/* 03F0 */ subu   $t4, $t3, $t9
/* 03F4 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 03F8 */ sh     $t4, 0x40($sp)
/* 03FC */ sw     $t1, 0xC0($sp)
/* 0400 */ jalr   $t9
/* 0404 */ sw     $v1, 0xB8($sp)
/* 0408 */ lw     $gp, 0x28($sp)
/* 040C */ addiu  $a0, $sp, 0x70
/* 0410 */ or     $a2, $a0, $zero
/* 0414 */ lw     $t9, GOT_mtxfMulAffine($gp)
/* 0418 */ lw     $a1, 0xB0($sp)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ addiu  $a0, $sp, 0x70
/* 042C */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ lw     $gp, 0x28($sp)
/* 043C */ lui    $at, 0x3F80
/* 0440 */ mtc1   $at, $f18
/* 0444 */ lw     $t9, GOT_objDrawModel($gp)
/* 0448 */ lw     $t5, 0xD8($sp)
/* 044C */ lw     $a0, 0xC0($sp)
/* 0450 */ lw     $a1, 0xCC($sp)
/* 0454 */ lw     $a2, 0xD0($sp)
/* 0458 */ lw     $a3, 0xD4($sp)
/* 045C */ swc1   $f18, 0x14($sp)
/* 0460 */ jalr   $t9
/* 0464 */ sw     $t5, 0x10($sp)
/* 0468 */ lw     $gp, 0x28($sp)
/* 046C */ or     $a0, $zero, $zero
/* 0470 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x28($sp)
/* 0480 */ lw     $v1, 0xB8($sp)
/* 0484 */ lw     $t1, 0xC0($sp)
.L488:
/* 0488 */ addiu  $t7, $zero, 0x2
/* 048C */ sw     $t7, 0xDC($t1)
.L490:
/* 0490 */ lw     $t6, 0xC4($sp)
/* 0494 */ addiu  $at, $zero, 0x1
/* 0498 */ lbu    $v0, 0x4($t6)
/* 049C */ bnel   $v0, $at, .L668
/* 04A0 */ addiu  $at, $zero, 0x2
/* 04A4 */ mtc1   $zero, $f0
/* 04A8 */ lui    $at, 0x3F80
/* 04AC */ mtc1   $at, $f2
/* 04B0 */ sh     $zero, 0x5C($sp)
/* 04B4 */ sh     $zero, 0x5A($sp)
/* 04B8 */ sh     $zero, 0x58($sp)
/* 04BC */ swc1   $f0, 0x64($sp)
/* 04C0 */ swc1   $f0, 0x68($sp)
/* 04C4 */ swc1   $f0, 0x6C($sp)
/* 04C8 */ swc1   $f2, 0x60($sp)
/* 04CC */ lw     $t8, 0x50($s0)
/* 04D0 */ lhu    $t3, 0x34($v1)
/* 04D4 */ lw     $t2, 0x2C($t8)
/* 04D8 */ andi   $t9, $t3, 0x1
/* 04DC */ sll    $t4, $t9, 2
/* 04E0 */ addu   $t5, $v1, $t4
/* 04E4 */ lw     $t7, 0xC($t5)
/* 04E8 */ lb     $t6, 0x12($t2)
/* 04EC */ sh     $zero, 0x40($sp)
/* 04F0 */ sh     $zero, 0x44($sp)
/* 04F4 */ sh     $zero, 0x42($sp)
/* 04F8 */ swc1   $f2, 0x48($sp)
/* 04FC */ lw     $t2, 0x50($s0)
/* 0500 */ sll    $t8, $t6, 6
/* 0504 */ addu   $a0, $t7, $t8
/* 0508 */ lw     $t3, 0x2C($t2)
/* 050C */ addiu  $t2, $sp, 0x54
/* 0510 */ addiu  $t8, $sp, 0x50
/* 0514 */ lwc1   $f4, 0x0($t3)
/* 0518 */ addiu  $t7, $sp, 0x4C
/* 051C */ swc1   $f4, 0x4C($sp)
/* 0520 */ lw     $t9, 0x50($s0)
/* 0524 */ lw     $a1, 0x4C($sp)
/* 0528 */ lw     $t4, 0x2C($t9)
/* 052C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0530 */ lwc1   $f6, 0x4($t4)
/* 0534 */ swc1   $f6, 0x50($sp)
/* 0538 */ lw     $t5, 0x50($s0)
/* 053C */ lw     $a2, 0x50($sp)
/* 0540 */ lw     $t6, 0x2C($t5)
/* 0544 */ lwc1   $f8, 0x8($t6)
/* 0548 */ sw     $t2, 0x18($sp)
/* 054C */ sw     $t8, 0x14($sp)
/* 0550 */ swc1   $f8, 0x54($sp)
/* 0554 */ lw     $a3, 0x54($sp)
/* 0558 */ jalr   $t9
/* 055C */ sw     $t7, 0x10($sp)
/* 0560 */ lw     $v0, 0x30($s0)
/* 0564 */ lw     $gp, 0x28($sp)
/* 0568 */ addiu  $a0, $sp, 0x58
/* 056C */ beqz   $v0, .L5CC
/* 0570 */ nop
/* 0574 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0578 */ lh     $t3, 0x0($v0)
/* 057C */ addiu  $a1, $sp, 0x4C
/* 0580 */ jalr   $t9
/* 0584 */ sh     $t3, 0x58($sp)
/* 0588 */ lw     $t9, 0x30($s0)
/* 058C */ lwc1   $f10, 0x4C($sp)
/* 0590 */ lwc1   $f4, 0x50($sp)
/* 0594 */ lwc1   $f16, 0xC($t9)
/* 0598 */ lw     $gp, 0x28($sp)
/* 059C */ add.s  $f18, $f10, $f16
/* 05A0 */ lwc1   $f10, 0x54($sp)
/* 05A4 */ swc1   $f18, 0x4C($sp)
/* 05A8 */ lw     $t4, 0x30($s0)
/* 05AC */ lwc1   $f6, 0x10($t4)
/* 05B0 */ add.s  $f8, $f4, $f6
/* 05B4 */ swc1   $f8, 0x50($sp)
/* 05B8 */ lw     $t5, 0x30($s0)
/* 05BC */ lwc1   $f16, 0x14($t5)
/* 05C0 */ add.s  $f18, $f10, $f16
/* 05C4 */ b      .L5F4
/* 05C8 */ swc1   $f18, 0x54($sp)
.L5CC:
/* 05CC */ lw     $at, GOT_D_80092A70($gp)
/* 05D0 */ lwc1   $f4, 0x4C($sp)
/* 05D4 */ lwc1   $f10, 0x54($sp)
/* 05D8 */ lwc1   $f6, 0x0($at)
/* 05DC */ lw     $at, GOT_D_80092A74($gp)
/* 05E0 */ add.s  $f8, $f4, $f6
/* 05E4 */ lwc1   $f16, 0x0($at)
/* 05E8 */ add.s  $f18, $f10, $f16
/* 05EC */ swc1   $f8, 0x4C($sp)
/* 05F0 */ swc1   $f18, 0x54($sp)
.L5F4:
/* 05F4 */ lw     $t6, 0xC4($sp)
/* 05F8 */ addiu  $a0, $zero, 0x200D
/* 05FC */ addiu  $a1, $zero, 0x1
/* 0600 */ sb     $zero, 0x4($t6)
/* 0604 */ lw     $t9, GOT_dllLoad($gp)
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ addiu  $t7, $zero, -0x1
/* 0614 */ addiu  $t8, $zero, 0xD
/* 0618 */ sw     $v0, 0x3C($sp)
/* 061C */ sw     $t8, 0x14($sp)
/* 0620 */ sw     $t7, 0x10($sp)
/* 0624 */ sw     $zero, 0x18($sp)
/* 0628 */ lw     $t2, 0x0($v0)
/* 062C */ lw     $gp, 0x28($sp)
/* 0630 */ or     $a0, $s0, $zero
/* 0634 */ lw     $t9, 0x4($t2)
/* 0638 */ or     $a1, $zero, $zero
/* 063C */ addiu  $a2, $sp, 0x40
/* 0640 */ jalr   $t9
/* 0644 */ addiu  $a3, $zero, 0x1
/* 0648 */ lw     $gp, 0x28($sp)
/* 064C */ lw     $a0, 0x3C($sp)
/* 0650 */ lw     $t9, GOT_dllFree($gp)
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ b      .L834
/* 0660 */ lw     $gp, 0x28($sp)
/* 0664 */ addiu  $at, $zero, 0x2
.L668:
/* 0668 */ bne    $v0, $at, .L834
/* 066C */ lui    $at, 0x3F80
/* 0670 */ mtc1   $zero, $f4
/* 0674 */ mtc1   $zero, $f6
/* 0678 */ mtc1   $zero, $f8
/* 067C */ mtc1   $at, $f10
/* 0680 */ sh     $zero, 0x5C($sp)
/* 0684 */ sh     $zero, 0x5A($sp)
/* 0688 */ sh     $zero, 0x58($sp)
/* 068C */ swc1   $f4, 0x64($sp)
/* 0690 */ swc1   $f6, 0x68($sp)
/* 0694 */ swc1   $f8, 0x6C($sp)
/* 0698 */ swc1   $f10, 0x60($sp)
/* 069C */ lw     $t3, 0x50($s0)
/* 06A0 */ lhu    $t5, 0x34($v1)
/* 06A4 */ mtc1   $at, $f16
/* 06A8 */ lw     $t4, 0x2C($t3)
/* 06AC */ andi   $t6, $t5, 0x1
/* 06B0 */ sll    $t7, $t6, 2
/* 06B4 */ addu   $t8, $v1, $t7
/* 06B8 */ lw     $t2, 0xC($t8)
/* 06BC */ lb     $t9, 0x12($t4)
/* 06C0 */ sh     $zero, 0x40($sp)
/* 06C4 */ sh     $zero, 0x44($sp)
/* 06C8 */ sh     $zero, 0x42($sp)
/* 06CC */ swc1   $f16, 0x48($sp)
/* 06D0 */ lw     $t4, 0x50($s0)
/* 06D4 */ sll    $t3, $t9, 6
/* 06D8 */ addu   $a0, $t2, $t3
/* 06DC */ lw     $t5, 0x2C($t4)
/* 06E0 */ addiu  $t4, $sp, 0x54
/* 06E4 */ addiu  $t3, $sp, 0x50
/* 06E8 */ lwc1   $f18, 0x0($t5)
/* 06EC */ addiu  $t2, $sp, 0x4C
/* 06F0 */ swc1   $f18, 0x4C($sp)
/* 06F4 */ lw     $t6, 0x50($s0)
/* 06F8 */ lw     $a1, 0x4C($sp)
/* 06FC */ lw     $t7, 0x2C($t6)
/* 0700 */ lwc1   $f4, 0x4($t7)
/* 0704 */ swc1   $f4, 0x50($sp)
/* 0708 */ lw     $t8, 0x50($s0)
/* 070C */ lw     $a2, 0x50($sp)
/* 0710 */ lw     $t9, 0x2C($t8)
/* 0714 */ lwc1   $f6, 0x8($t9)
/* 0718 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 071C */ sw     $t4, 0x18($sp)
/* 0720 */ swc1   $f6, 0x54($sp)
/* 0724 */ lw     $a3, 0x54($sp)
/* 0728 */ sw     $t3, 0x14($sp)
/* 072C */ jalr   $t9
/* 0730 */ sw     $t2, 0x10($sp)
/* 0734 */ lw     $v0, 0x30($s0)
/* 0738 */ lw     $gp, 0x28($sp)
/* 073C */ addiu  $a0, $sp, 0x58
/* 0740 */ beqz   $v0, .L7A0
/* 0744 */ nop
/* 0748 */ lw     $t9, GOT_vec3fRotate($gp)
/* 074C */ lh     $t5, 0x0($v0)
/* 0750 */ addiu  $a1, $sp, 0x4C
/* 0754 */ jalr   $t9
/* 0758 */ sh     $t5, 0x58($sp)
/* 075C */ lw     $t6, 0x30($s0)
/* 0760 */ lwc1   $f8, 0x4C($sp)
/* 0764 */ lwc1   $f18, 0x50($sp)
/* 0768 */ lwc1   $f10, 0xC($t6)
/* 076C */ lw     $gp, 0x28($sp)
/* 0770 */ add.s  $f16, $f8, $f10
/* 0774 */ lwc1   $f8, 0x54($sp)
/* 0778 */ swc1   $f16, 0x4C($sp)
/* 077C */ lw     $t7, 0x30($s0)
/* 0780 */ lwc1   $f4, 0x10($t7)
/* 0784 */ add.s  $f6, $f18, $f4
/* 0788 */ swc1   $f6, 0x50($sp)
/* 078C */ lw     $t8, 0x30($s0)
/* 0790 */ lwc1   $f10, 0x14($t8)
/* 0794 */ add.s  $f16, $f8, $f10
/* 0798 */ b      .L7C8
/* 079C */ swc1   $f16, 0x54($sp)
.L7A0:
/* 07A0 */ lw     $at, GOT_D_80092A70($gp)
/* 07A4 */ lwc1   $f18, 0x4C($sp)
/* 07A8 */ lwc1   $f8, 0x54($sp)
/* 07AC */ lwc1   $f4, 0x0($at)
/* 07B0 */ lw     $at, GOT_D_80092A74($gp)
/* 07B4 */ add.s  $f6, $f18, $f4
/* 07B8 */ lwc1   $f10, 0x0($at)
/* 07BC */ add.s  $f16, $f8, $f10
/* 07C0 */ swc1   $f6, 0x4C($sp)
/* 07C4 */ swc1   $f16, 0x54($sp)
.L7C8:
/* 07C8 */ lw     $t9, 0xC4($sp)
/* 07CC */ addiu  $a0, $zero, 0x200F
/* 07D0 */ addiu  $a1, $zero, 0x1
/* 07D4 */ sb     $zero, 0x4($t9)
/* 07D8 */ lw     $t9, GOT_dllLoad($gp)
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ addiu  $t2, $zero, -0x1
/* 07E8 */ addiu  $t3, $zero, 0xF
/* 07EC */ sw     $v0, 0x3C($sp)
/* 07F0 */ sw     $t3, 0x14($sp)
/* 07F4 */ sw     $t2, 0x10($sp)
/* 07F8 */ sw     $zero, 0x18($sp)
/* 07FC */ lw     $t4, 0x0($v0)
/* 0800 */ lw     $gp, 0x28($sp)
/* 0804 */ or     $a0, $s0, $zero
/* 0808 */ lw     $t9, 0x4($t4)
/* 080C */ or     $a1, $zero, $zero
/* 0810 */ addiu  $a2, $sp, 0x40
/* 0814 */ jalr   $t9
/* 0818 */ addiu  $a3, $zero, 0x1
/* 081C */ lw     $gp, 0x28($sp)
/* 0820 */ lw     $a0, 0x3C($sp)
/* 0824 */ lw     $t9, GOT_dllFree($gp)
/* 0828 */ jalr   $t9
/* 082C */ nop
/* 0830 */ lw     $gp, 0x28($sp)
.L834:
/* 0834 */ lw     $ra, 0x2C($sp)
.L838:
/* 0838 */ lw     $s0, 0x24($sp)
/* 083C */ addiu  $sp, $sp, 0xC8
/* 0840 */ jr     $ra
/* 0844 */ nop

# export 4
glabel SB_KyteCage_free
/* 0848 */ sw     $a0, 0x0($sp)
/* 084C */ sw     $a1, 0x4($sp)
/* 0850 */ jr     $ra
/* 0854 */ nop

# export 5
glabel SB_KyteCage_getModelFlags
/* 0858 */ sw     $a0, 0x0($sp)
/* 085C */ or     $v0, $zero, $zero
/* 0860 */ jr     $ra
/* 0864 */ nop

# export 6
glabel SB_KyteCage_getStateSize
/* 0868 */ sw     $a0, 0x0($sp)
/* 086C */ sw     $a1, 0x4($sp)
/* 0870 */ addiu  $v0, $zero, 0x8
/* 0874 */ jr     $ra
/* 0878 */ nop

# sequence callback; events 1 and 2 set the state in field 4
glabel SB_KyteCage_seqCallback
/* 087C */ sw     $a1, 0x4($sp)
/* 0880 */ sw     $a3, 0xC($sp)
/* 0884 */ lbu    $a1, 0x98($a2)
/* 0888 */ lw     $v0, 0xB8($a0)
/* 088C */ or     $v1, $zero, $zero
/* 0890 */ blez   $a1, .L8E4
/* 0894 */ addiu  $t6, $zero, -0x4
/* 0898 */ or     $a0, $a2, $zero
/* 089C */ addiu  $t3, $zero, 0x2
/* 08A0 */ addiu  $t2, $zero, 0x2
/* 08A4 */ addiu  $t1, $zero, 0x1
/* 08A8 */ addiu  $t0, $zero, 0x1
.L8AC:
/* 08AC */ lbu    $a3, 0x8E($a0)
/* 08B0 */ addiu  $v1, $v1, 0x1
/* 08B4 */ bne    $t0, $a3, .L8C8
/* 08B8 */ nop
/* 08BC */ sb     $t1, 0x4($v0)
/* 08C0 */ b      .L8D8
/* 08C4 */ lbu    $a1, 0x98($a2)
.L8C8:
/* 08C8 */ bnel   $t2, $a3, .L8DC
/* 08CC */ slt    $at, $v1, $a1
/* 08D0 */ sb     $t3, 0x4($v0)
/* 08D4 */ lbu    $a1, 0x98($a2)
.L8D8:
/* 08D8 */ slt    $at, $v1, $a1
.L8DC:
/* 08DC */ bnez   $at, .L8AC
/* 08E0 */ addiu  $a0, $a0, 0x1
.L8E4:
/* 08E4 */ sh     $t6, 0x7A($a2)
/* 08E8 */ sb     $zero, 0x62($a2)
/* 08EC */ or     $v0, $zero, $zero
/* 08F0 */ jr     $ra
/* 08F4 */ nop
/* 08F8 */ nop
/* 08FC */ nop

dll_rodata
ro_0:
    .word 0x3F4CCCCD  # 0.8f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
