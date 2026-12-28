# DLL 555 (id 0x815A): DIM2FlameBurst (objects: DIM2FlameBurst)
# text 0xBD0, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DIM2FlameBurst_ctor
dll_dtor   DIM2FlameBurst_dtor
dll_export DIM2FlameBurst_setup  # 0
dll_export DIM2FlameBurst_control  # 1
dll_export DIM2FlameBurst_update  # 2
dll_export DIM2FlameBurst_print  # 3
dll_export DIM2FlameBurst_free  # 4
dll_export DIM2FlameBurst_getModelFlags  # 5
dll_export DIM2FlameBurst_getStateSize  # 6
dll_header_end

dll_got
got_import modelSetMorph, 0x10
got_import modelSetMorphAmount, 0x14
got_import bitTableGet, 0x18
got_import mmAlloc, 0x1C
got_import queueReadFilePart, 0x20
got_import mathRnd, 0x24
got_import gDLL_newlfx, 0x28
got_import D_8008C950, 0x2C
got_import gDLL_amsfx, 0x30
got_import objFindTexture, 0x34
got_import objGetPlayer, 0x38
got_import mtxfFromInverseTransform, 0x3C
got_import mtxfTransformPoint, 0x40
got_import objAddHit, 0x44
got_import D_8008C958, 0x48
got_import objDrawModel, 0x4C
got_import mmFree, 0x50
dll_gp_relocs
    .word DIM2FlameBurst_setup
    .word DIM2FlameBurst_control
    .word DIM2FlameBurst_print
    .word DIM2FlameBurst_free
    .word DIM2FlameBurst_updateLight
dll_data_relocs
dll_got_end

dll_text

glabel DIM2FlameBurst_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2FlameBurst_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2FlameBurst_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x48
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a1, 0x4C($sp)
/* 0040 */ sw     $a2, 0x50($sp)
/* 0044 */ lw     $t6, 0x4C($sp)
/* 0048 */ lb     $t2, 0xAD($s1)
/* 004C */ lw     $t9, 0x7C($s1)
/* 0050 */ lb     $t7, 0x18($t6)
/* 0054 */ sll    $t3, $t2, 2
/* 0058 */ addu   $t4, $t9, $t3
/* 005C */ sll    $t8, $t7, 8
/* 0060 */ sh     $t8, 0x0($s1)
/* 0064 */ lw     $a0, 0x0($t4)
/* 0068 */ lw     $t9, GOT_modelSetMorph($gp)
/* 006C */ lw     $s0, 0xB8($s1)
/* 0070 */ lw     $t1, 0x0($a0)
/* 0074 */ sw     $zero, 0x14($sp)
/* 0078 */ sw     $zero, 0x10($sp)
/* 007C */ addiu  $a1, $zero, -0x1
/* 0080 */ or     $a2, $zero, $zero
/* 0084 */ addiu  $a3, $zero, 0x0
/* 0088 */ sw     $a0, 0x44($sp)
/* 008C */ jalr   $t9
/* 0090 */ sw     $t1, 0x40($sp)
/* 0094 */ lw     $gp, 0x28($sp)
/* 0098 */ lw     $a0, 0x44($sp)
/* 009C */ or     $a1, $zero, $zero
/* 00A0 */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 00A4 */ lui    $a2, 0x3F80
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $v0, 0x4C($sp)
/* 00B4 */ lw     $gp, 0x28($sp)
/* 00B8 */ lw     $t1, 0x40($sp)
/* 00BC */ lh     $t5, 0x1A($v0)
/* 00C0 */ sh     $t5, 0x1C($s0)
/* 00C4 */ lh     $t6, 0x1C($s0)
/* 00C8 */ slti   $at, $t6, 0xF
/* 00CC */ beqz   $at, .LD8
/* 00D0 */ addiu  $t7, $zero, 0xF
/* 00D4 */ sh     $t7, 0x1C($s0)
.LD8:
/* 00D8 */ lh     $t8, 0x1C($v0)
/* 00DC */ addiu  $t9, $zero, 0xF
/* 00E0 */ sh     $t8, 0x1E($s0)
/* 00E4 */ lh     $t2, 0x1E($s0)
/* 00E8 */ slti   $at, $t2, 0xF
/* 00EC */ beql   $at, $zero, .LFC
/* 00F0 */ lh     $a3, 0x62($t1)
/* 00F4 */ sh     $t9, 0x1E($s0)
/* 00F8 */ lh     $a3, 0x62($t1)
.LFC:
/* 00FC */ or     $t0, $zero, $zero
/* 0100 */ or     $a2, $zero, $zero
/* 0104 */ blez   $a3, .L15C
/* 0108 */ or     $v1, $zero, $zero
/* 010C */ or     $a1, $zero, $zero
.L110:
/* 0110 */ lw     $t3, 0x4($t1)
/* 0114 */ addu   $a0, $t3, $a1
/* 0118 */ lh     $v0, 0x4($a0)
/* 011C */ slt    $at, $a2, $v0
/* 0120 */ beql   $at, $zero, .L130
/* 0124 */ lh     $v0, 0x0($a0)
/* 0128 */ or     $a2, $v0, $zero
/* 012C */ lh     $v0, 0x0($a0)
.L130:
/* 0130 */ slt    $at, $t0, $v0
/* 0134 */ beql   $at, $zero, .L14C
/* 0138 */ addiu  $v1, $v1, 0x1
/* 013C */ sb     $v1, 0x22($s0)
/* 0140 */ or     $t0, $v0, $zero
/* 0144 */ lh     $a3, 0x62($t1)
/* 0148 */ addiu  $v1, $v1, 0x1
.L14C:
/* 014C */ slt    $at, $v1, $a3
/* 0150 */ bnez   $at, .L110
/* 0154 */ addiu  $a1, $a1, 0x10
/* 0158 */ or     $v1, $zero, $zero
.L15C:
/* 015C */ mtc1   $a2, $f4
/* 0160 */ lwc1   $f6, 0x8($s1)
/* 0164 */ lui    $at, 0x40A0
/* 0168 */ cvt.s.w $f0, $f4
/* 016C */ mtc1   $at, $f16
/* 0170 */ addiu  $a0, $zero, 0x1F0
/* 0174 */ mul.s  $f8, $f0, $f6
/* 0178 */ swc1   $f8, 0x8($s0)
/* 017C */ lwc1   $f2, 0x8($s0)
/* 0180 */ mul.s  $f10, $f2, $f2
/* 0184 */ swc1   $f10, 0x8($s0)
/* 0188 */ mul.s  $f18, $f0, $f16
/* 018C */ lwc1   $f4, 0x8($s1)
/* 0190 */ mul.s  $f6, $f18, $f4
/* 0194 */ swc1   $f6, 0xC($s0)
/* 0198 */ lwc1   $f12, 0xC($s0)
/* 019C */ mul.s  $f8, $f12, $f12
/* 01A0 */ swc1   $f8, 0xC($s0)
/* 01A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A8 */ sw     $v1, 0x30($sp)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ beqz   $v0, .L1CC
/* 01BC */ lw     $v1, 0x30($sp)
/* 01C0 */ addiu  $t4, $zero, 0x2
/* 01C4 */ b      .L1D0
/* 01C8 */ sb     $t4, 0x21($s0)
.L1CC:
/* 01CC */ sb     $zero, 0x21($s0)
.L1D0:
/* 01D0 */ lw     $a0, GOT_data($gp)
/* 01D4 */ addiu  $a1, $zero, 0x1
/* 01D8 */ addiu  $a0, $a0, %lo(data_8)
/* 01DC */ addu   $v0, $a0, $v1
.L1E0:
/* 01E0 */ lbu    $t5, 0x0($v0)
/* 01E4 */ bnel   $t5, $zero, .L1FC
/* 01E8 */ addiu  $v1, $v1, 0x1
/* 01EC */ sb     $a1, 0x0($v0)
/* 01F0 */ sb     $v1, 0x23($s0)
/* 01F4 */ addiu  $v1, $zero, 0x4
/* 01F8 */ addiu  $v1, $v1, 0x1
.L1FC:
/* 01FC */ slti   $at, $v1, 0x4
/* 0200 */ bnel   $at, $zero, .L1E0
/* 0204 */ addu   $v0, $a0, $v1
/* 0208 */ lw     $t9, GOT_mmAlloc($gp)
/* 020C */ addiu  $a0, $zero, 0x28
/* 0210 */ addiu  $a1, $zero, 0x12
/* 0214 */ jalr   $t9
/* 0218 */ or     $a2, $zero, $zero
/* 021C */ lw     $gp, 0x28($sp)
/* 0220 */ lbu    $t6, 0x23($s0)
/* 0224 */ sw     $v0, 0x0($s0)
/* 0228 */ lw     $t8, GOT_data($gp)
/* 022C */ sll    $t7, $t6, 1
/* 0230 */ or     $a0, $v0, $zero
/* 0234 */ addiu  $t8, $t8, %lo(data_0)
/* 0238 */ addu   $t2, $t7, $t8
/* 023C */ lh     $a2, 0x0($t2)
/* 0240 */ addiu  $a1, $zero, 0xC
/* 0244 */ addiu  $a3, $zero, 0x28
/* 0248 */ sll    $t9, $a2, 2
/* 024C */ addu   $t9, $t9, $a2
/* 0250 */ sll    $a2, $t9, 3
/* 0254 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lw     $gp, 0x28($sp)
/* 0264 */ addiu  $a0, $zero, 0x28
/* 0268 */ addiu  $a1, $zero, 0x12
/* 026C */ lw     $t9, GOT_mmAlloc($gp)
/* 0270 */ or     $a2, $zero, $zero
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $gp, 0x28($sp)
/* 0280 */ lbu    $t3, 0x23($s0)
/* 0284 */ sw     $v0, 0x4($s0)
/* 0288 */ lw     $t5, GOT_data($gp)
/* 028C */ sll    $t4, $t3, 1
/* 0290 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0294 */ addiu  $t5, $t5, %lo(data_0)
/* 0298 */ addu   $t6, $t4, $t5
/* 029C */ lh     $a2, 0x0($t6)
/* 02A0 */ or     $a0, $v0, $zero
/* 02A4 */ addiu  $a1, $zero, 0xC
/* 02A8 */ sll    $t7, $a2, 2
/* 02AC */ addu   $t7, $t7, $a2
/* 02B0 */ sll    $t7, $t7, 3
/* 02B4 */ addiu  $a2, $t7, 0x28
/* 02B8 */ jalr   $t9
/* 02BC */ addiu  $a3, $zero, 0x28
/* 02C0 */ lhu    $t8, 0xB0($s1)
/* 02C4 */ lw     $gp, 0x28($sp)
/* 02C8 */ ori    $t2, $t8, 0x2000
/* 02CC */ sh     $t2, 0xB0($s1)
/* 02D0 */ lw     $ra, 0x2C($sp)
/* 02D4 */ lw     $s0, 0x20($sp)
/* 02D8 */ lw     $s1, 0x24($sp)
/* 02DC */ jr     $ra
/* 02E0 */ addiu  $sp, $sp, 0x48

# export 1
glabel DIM2FlameBurst_control
/* 02E4 */ lui    $gp, 0x0
/* 02E8 */ ori    $gp, $gp, 0x0
/* 02EC */ nop
/* 02F0 */ addiu  $sp, $sp, -0xC8
/* 02F4 */ sw     $s1, 0x2C($sp)
/* 02F8 */ or     $s1, $a0, $zero
/* 02FC */ sw     $ra, 0x34($sp)
/* 0300 */ sw     $gp, 0x30($sp)
/* 0304 */ sw     $s0, 0x28($sp)
/* 0308 */ lw     $t6, 0x4C($s1)
/* 030C */ sw     $t6, 0xAC($sp)
/* 0310 */ lw     $s0, 0xB8($s1)
/* 0314 */ lbu    $v0, 0x21($s0)
/* 0318 */ andi   $t7, $v0, 0x1
/* 031C */ beqz   $t7, .L504
/* 0320 */ andi   $t8, $v0, 0x4
/* 0324 */ bnez   $t8, .L3B8
/* 0328 */ ori    $t9, $v0, 0x4
/* 032C */ sb     $t9, 0x21($s0)
/* 0330 */ lw     $t9, GOT_mathRnd($gp)
/* 0334 */ addiu  $a0, $zero, 0x14
/* 0338 */ addiu  $a1, $zero, 0x28
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ mtc1   $v0, $f4
/* 0348 */ lw     $gp, 0x30($sp)
/* 034C */ addiu  $a0, $zero, 0x6
/* 0350 */ cvt.s.w $f6, $f4
/* 0354 */ addiu  $a1, $zero, 0xA
/* 0358 */ swc1   $f6, 0x10($s0)
/* 035C */ lw     $t9, GOT_mathRnd($gp)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ mtc1   $v0, $f8
/* 036C */ lui    $at, 0x41A0
/* 0370 */ mtc1   $at, $f16
/* 0374 */ cvt.s.w $f10, $f8
/* 0378 */ lw     $gp, 0x30($sp)
/* 037C */ lw     $a2, 0x0($s0)
/* 0380 */ or     $a0, $s1, $zero
/* 0384 */ lw     $t0, GOT_gDLL_newlfx($gp)
/* 0388 */ or     $a1, $s1, $zero
/* 038C */ div.s  $f18, $f10, $f16
/* 0390 */ or     $a3, $zero, $zero
/* 0394 */ swc1   $f18, 0x14($s0)
/* 0398 */ lw     $t0, 0x0($t0)
/* 039C */ sw     $zero, 0x14($sp)
/* 03A0 */ sw     $zero, 0x10($sp)
/* 03A4 */ lw     $t1, 0x0($t0)
/* 03A8 */ lw     $t9, 0x4($t1)  # gDLL_newlfx[0]
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ lw     $gp, 0x30($sp)
.L3B8:
/* 03B8 */ lw     $v0, GOT_D_8008C950($gp)
/* 03BC */ lh     $t2, 0x1E($s0)
/* 03C0 */ lb     $t5, 0x20($s0)
/* 03C4 */ lbu    $t3, 0x0($v0)
/* 03C8 */ subu   $t4, $t2, $t3
/* 03CC */ sh     $t4, 0x1E($s0)
/* 03D0 */ lbu    $t6, 0x0($v0)
/* 03D4 */ subu   $t7, $t5, $t6
/* 03D8 */ sb     $t7, 0x20($s0)
/* 03DC */ lb     $t8, 0x20($s0)
/* 03E0 */ bgtzl  $t8, .L430
/* 03E4 */ lh     $t2, 0x1E($s0)
/* 03E8 */ lw     $t0, 0x18($s0)
/* 03EC */ bnel   $t0, $zero, .L430
/* 03F0 */ lh     $t2, 0x1E($s0)
/* 03F4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 03F8 */ sw     $zero, 0x10($sp)
/* 03FC */ sw     $zero, 0x14($sp)
/* 0400 */ lw     $t1, 0x0($t1)
/* 0404 */ sw     $zero, 0x18($sp)
/* 0408 */ or     $a0, $s1, $zero
/* 040C */ lw     $t9, 0x0($t1)
/* 0410 */ addiu  $a1, $zero, 0x3C6
/* 0414 */ addiu  $a2, $zero, 0x7F
/* 0418 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 041C */ addiu  $a3, $s0, 0x18
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x30($sp)
/* 042C */ lh     $t2, 0x1E($s0)
.L430:
/* 0430 */ addiu  $a1, $zero, -0x1
/* 0434 */ or     $a2, $zero, $zero
/* 0438 */ bgtz   $t2, .L63C
/* 043C */ lui    $a3, 0x3DCC
/* 0440 */ lb     $t4, 0xAD($s1)
/* 0444 */ lw     $t3, 0x7C($s1)
/* 0448 */ lw     $t9, GOT_modelSetMorph($gp)
/* 044C */ sll    $t5, $t4, 2
/* 0450 */ addu   $t6, $t3, $t5
/* 0454 */ lw     $a0, 0x0($t6)
/* 0458 */ addiu  $t7, $zero, 0x10
/* 045C */ sw     $t7, 0x14($sp)
/* 0460 */ sw     $zero, 0x10($sp)
/* 0464 */ jalr   $t9
/* 0468 */ ori    $a3, $a3, 0xCCCD
/* 046C */ lw     $t8, 0xAC($sp)
/* 0470 */ lw     $gp, 0x30($sp)
/* 0474 */ addiu  $t9, $zero, 0xF
/* 0478 */ lh     $t0, 0x1A($t8)
/* 047C */ sh     $t0, 0x1C($s0)
/* 0480 */ lh     $t1, 0x1C($s0)
/* 0484 */ slti   $at, $t1, 0xF
/* 0488 */ beql   $at, $zero, .L498
/* 048C */ lbu    $t2, 0x21($s0)
/* 0490 */ sh     $t9, 0x1C($s0)
/* 0494 */ lbu    $t2, 0x21($s0)
.L498:
/* 0498 */ lw     $a0, 0x18($s0)
/* 049C */ andi   $t4, $t2, 0xFFFE
/* 04A0 */ beqz   $a0, .L4C8
/* 04A4 */ sb     $t4, 0x21($s0)
/* 04A8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 04AC */ lw     $t3, 0x0($t3)
/* 04B0 */ lw     $t5, 0x0($t3)
/* 04B4 */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x30($sp)
/* 04C4 */ sw     $zero, 0x18($s0)
.L4C8:
/* 04C8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 04CC */ sw     $zero, 0x10($sp)
/* 04D0 */ sw     $zero, 0x14($sp)
/* 04D4 */ lw     $t6, 0x0($t6)
/* 04D8 */ sw     $zero, 0x18($sp)
/* 04DC */ or     $a0, $s1, $zero
/* 04E0 */ lw     $t7, 0x0($t6)
/* 04E4 */ addiu  $a1, $zero, 0x3C7
/* 04E8 */ addiu  $a2, $zero, 0x7F
/* 04EC */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 04F0 */ or     $a3, $zero, $zero
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ b      .L63C
/* 0500 */ lw     $gp, 0x30($sp)
.L504:
/* 0504 */ lb     $t0, 0xAD($s1)
/* 0508 */ lw     $t8, 0x7C($s1)
/* 050C */ andi   $t5, $v0, 0x4
/* 0510 */ sll    $t1, $t0, 2
/* 0514 */ addu   $t2, $t8, $t1
/* 0518 */ lw     $t4, 0x0($t2)
/* 051C */ lui    $at, 0x3F80
/* 0520 */ sw     $t4, 0xC4($sp)
/* 0524 */ beqz   $t5, .L580
/* 0528 */ lw     $v1, 0x30($t4)
/* 052C */ lwc1   $f4, 0x0($v1)
/* 0530 */ mtc1   $at, $f6
/* 0534 */ andi   $t6, $v0, 0xFFFB
/* 0538 */ c.le.s $f6, $f4
/* 053C */ nop
/* 0540 */ bc1f   .L580
/* 0544 */ nop
/* 0548 */ lw     $t7, GOT_gDLL_newlfx($gp)
/* 054C */ sb     $t6, 0x21($s0)
/* 0550 */ lw     $a2, 0x4($s0)
/* 0554 */ lw     $t7, 0x0($t7)
/* 0558 */ sw     $zero, 0x14($sp)
/* 055C */ sw     $zero, 0x10($sp)
/* 0560 */ lw     $t9, 0x0($t7)
/* 0564 */ or     $a0, $s1, $zero
/* 0568 */ or     $a1, $s1, $zero
/* 056C */ lw     $t9, 0x4($t9)  # gDLL_newlfx[0]
/* 0570 */ or     $a3, $zero, $zero
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lw     $gp, 0x30($sp)
.L580:
/* 0580 */ lw     $v0, GOT_D_8008C950($gp)
/* 0584 */ lh     $t0, 0x1C($s0)
/* 0588 */ lui    $a3, 0xBDCC
/* 058C */ lbu    $t8, 0x0($v0)
/* 0590 */ ori    $a3, $a3, 0xCCCD
/* 0594 */ addiu  $a1, $zero, -0x1
/* 0598 */ subu   $t1, $t0, $t8
/* 059C */ sh     $t1, 0x1C($s0)
/* 05A0 */ lh     $t2, 0x1C($s0)
/* 05A4 */ lw     $a0, 0xC4($sp)
/* 05A8 */ or     $a2, $zero, $zero
/* 05AC */ bgtz   $t2, .L63C
/* 05B0 */ nop
/* 05B4 */ lw     $t9, GOT_modelSetMorph($gp)
/* 05B8 */ addiu  $t4, $zero, 0x10
/* 05BC */ sw     $t4, 0x14($sp)
/* 05C0 */ jalr   $t9
/* 05C4 */ sw     $zero, 0x10($sp)
/* 05C8 */ lw     $t3, 0xAC($sp)
/* 05CC */ lw     $gp, 0x30($sp)
/* 05D0 */ addiu  $t7, $zero, 0xF
/* 05D4 */ lh     $t5, 0x1C($t3)
/* 05D8 */ sh     $t5, 0x1E($s0)
/* 05DC */ lh     $t6, 0x1E($s0)
/* 05E0 */ slti   $at, $t6, 0xF
/* 05E4 */ beql   $at, $zero, .L5F4
/* 05E8 */ lbu    $t9, 0x21($s0)
/* 05EC */ sh     $t7, 0x1E($s0)
/* 05F0 */ lbu    $t9, 0x21($s0)
.L5F4:
/* 05F4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 05F8 */ or     $a0, $s1, $zero
/* 05FC */ ori    $t0, $t9, 0x1
/* 0600 */ sb     $t0, 0x21($s0)
/* 0604 */ lw     $t8, 0x0($t8)
/* 0608 */ sw     $zero, 0x18($sp)
/* 060C */ sw     $zero, 0x14($sp)
/* 0610 */ sw     $zero, 0x10($sp)
/* 0614 */ lw     $t1, 0x0($t8)
/* 0618 */ addiu  $a1, $zero, 0x3C5
/* 061C */ addiu  $a2, $zero, 0x7F
/* 0620 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0624 */ or     $a3, $zero, $zero
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $gp, 0x30($sp)
/* 0634 */ addiu  $t2, $zero, 0x14
/* 0638 */ sb     $t2, 0x20($s0)
.L63C:
/* 063C */ lw     $t9, GOT_objFindTexture($gp)
/* 0640 */ or     $a0, $s1, $zero
/* 0644 */ or     $a1, $zero, $zero
/* 0648 */ jalr   $t9
/* 064C */ or     $a2, $zero, $zero
/* 0650 */ lh     $v1, 0xA($v0)
/* 0654 */ lw     $gp, 0x30($sp)
/* 0658 */ or     $a3, $v0, $zero
/* 065C */ negu   $t3, $v1
/* 0660 */ addiu  $v1, $t3, 0x100
/* 0664 */ sll    $t5, $v1, 16
/* 0668 */ sra    $t6, $t5, 16
/* 066C */ slti   $at, $t6, 0x801
/* 0670 */ bnez   $at, .L684
/* 0674 */ or     $v1, $t6, $zero
/* 0678 */ addiu  $v1, $t6, -0x800
/* 067C */ sll    $t7, $v1, 16
/* 0680 */ sra    $v1, $t7, 16
.L684:
/* 0684 */ negu   $t8, $v1
/* 0688 */ sh     $t8, 0xA($a3)
/* 068C */ lw     $t9, GOT_objFindTexture($gp)
/* 0690 */ or     $a0, $s1, $zero
/* 0694 */ addiu  $a1, $zero, 0x1
/* 0698 */ jalr   $t9
/* 069C */ or     $a2, $zero, $zero
/* 06A0 */ lh     $v1, 0xA($v0)
/* 06A4 */ lw     $gp, 0x30($sp)
/* 06A8 */ or     $a3, $v0, $zero
/* 06AC */ negu   $t9, $v1
/* 06B0 */ addiu  $v1, $t9, 0xA0
/* 06B4 */ sll    $t2, $v1, 16
/* 06B8 */ sra    $t4, $t2, 16
/* 06BC */ slti   $at, $t4, 0x801
/* 06C0 */ bnez   $at, .L6D4
/* 06C4 */ or     $v1, $t4, $zero
/* 06C8 */ addiu  $v1, $t4, -0x800
/* 06CC */ sll    $t3, $v1, 16
/* 06D0 */ sra    $v1, $t3, 16
.L6D4:
/* 06D4 */ negu   $t6, $v1
/* 06D8 */ sh     $t6, 0xA($a3)
/* 06DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ sw     $v0, 0xA8($sp)
/* 06EC */ lwc1   $f8, 0xC($s1)
/* 06F0 */ lw     $gp, 0x30($sp)
/* 06F4 */ addiu  $a0, $sp, 0x50
/* 06F8 */ neg.s  $f10, $f8
/* 06FC */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 0700 */ swc1   $f10, 0x9C($sp)
/* 0704 */ lwc1   $f16, 0x10($s1)
/* 0708 */ addiu  $a1, $sp, 0x90
/* 070C */ neg.s  $f18, $f16
/* 0710 */ swc1   $f18, 0xA0($sp)
/* 0714 */ lwc1   $f4, 0x14($s1)
/* 0718 */ neg.s  $f6, $f4
/* 071C */ swc1   $f6, 0xA4($sp)
/* 0720 */ lh     $t7, 0x0($s1)
/* 0724 */ sh     $zero, 0x92($sp)
/* 0728 */ sh     $zero, 0x94($sp)
/* 072C */ negu   $t0, $t7
/* 0730 */ jalr   $t9
/* 0734 */ sh     $t0, 0x90($sp)
/* 0738 */ lw     $v0, 0xA8($sp)
/* 073C */ lw     $gp, 0x30($sp)
/* 0740 */ addiu  $t9, $sp, 0x44
/* 0744 */ lw     $a1, 0xC($v0)
/* 0748 */ lw     $a2, 0x10($v0)
/* 074C */ lw     $a3, 0x14($v0)
/* 0750 */ sw     $t9, 0x18($sp)
/* 0754 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0758 */ addiu  $t8, $sp, 0x4C
/* 075C */ addiu  $t1, $sp, 0x48
/* 0760 */ sw     $t1, 0x14($sp)
/* 0764 */ sw     $t8, 0x10($sp)
/* 0768 */ jalr   $t9
/* 076C */ addiu  $a0, $sp, 0x50
/* 0770 */ lbu    $t2, 0x21($s0)
/* 0774 */ lw     $gp, 0x30($sp)
/* 0778 */ lw     $a0, 0xA8($sp)
/* 077C */ andi   $t4, $t2, 0x2
/* 0780 */ beqz   $t4, .L870
/* 0784 */ lui    $at, 0x4248
/* 0788 */ lwc1   $f8, 0x10($s1)
/* 078C */ lwc1   $f10, 0x10($a0)
/* 0790 */ mtc1   $zero, $f4
/* 0794 */ sub.s  $f16, $f8, $f10
/* 0798 */ mtc1   $at, $f10
/* 079C */ swc1   $f16, 0x48($sp)
/* 07A0 */ lwc1   $f18, 0x48($sp)
/* 07A4 */ c.lt.s $f18, $f4
/* 07A8 */ nop
/* 07AC */ bc1fl  .L7C0
/* 07B0 */ lwc1   $f8, 0x48($sp)
/* 07B4 */ neg.s  $f6, $f18
/* 07B8 */ swc1   $f6, 0x48($sp)
/* 07BC */ lwc1   $f8, 0x48($sp)
.L7C0:
/* 07C0 */ lwc1   $f16, 0x44($sp)
/* 07C4 */ c.lt.s $f8, $f10
/* 07C8 */ nop
/* 07CC */ bc1fl  .L874
/* 07D0 */ lbu    $t7, 0x21($s0)
/* 07D4 */ mul.s  $f4, $f16, $f16
/* 07D8 */ swc1   $f4, 0x44($sp)
/* 07DC */ lwc1   $f18, 0x8($s0)
/* 07E0 */ c.le.s $f4, $f18
/* 07E4 */ nop
/* 07E8 */ bc1fl  .L874
/* 07EC */ lbu    $t7, 0x21($s0)
/* 07F0 */ lb     $t5, 0xAD($s1)
/* 07F4 */ lw     $t3, 0x7C($s1)
/* 07F8 */ lbu    $t4, 0x22($s0)
/* 07FC */ sll    $t6, $t5, 2
/* 0800 */ addu   $t7, $t3, $t6
/* 0804 */ lw     $v1, 0x0($t7)
/* 0808 */ sll    $t5, $t4, 4
/* 080C */ lwc1   $f10, 0x8($s1)
/* 0810 */ lhu    $t0, 0x34($v1)
/* 0814 */ lwc1   $f18, 0x4C($sp)
/* 0818 */ or     $a1, $s1, $zero
/* 081C */ sra    $t8, $t0, 1
/* 0820 */ andi   $t1, $t8, 0x1
/* 0824 */ sll    $t9, $t1, 2
/* 0828 */ addu   $t2, $v1, $t9
/* 082C */ lw     $v0, 0x4($t2)
/* 0830 */ addu   $t3, $v0, $t5
/* 0834 */ lh     $t6, 0x0($t3)
/* 0838 */ mtc1   $t6, $f6
/* 083C */ nop
/* 0840 */ cvt.s.w $f8, $f6
/* 0844 */ mul.s  $f16, $f8, $f10
/* 0848 */ c.le.s $f18, $f16
/* 084C */ nop
/* 0850 */ bc1fl  .L874
/* 0854 */ lbu    $t7, 0x21($s0)
/* 0858 */ lw     $t9, GOT_objAddHit($gp)
/* 085C */ addiu  $a2, $zero, 0xB
/* 0860 */ addiu  $a3, $zero, 0x4
/* 0864 */ jalr   $t9
/* 0868 */ sw     $zero, 0x10($sp)
/* 086C */ lw     $gp, 0x30($sp)
.L870:
/* 0870 */ lbu    $t7, 0x21($s0)
.L874:
/* 0874 */ andi   $t0, $t7, 0x4
/* 0878 */ beqz   $t0, .L974
/* 087C */ nop
/* 0880 */ lw     $at, GOT_D_8008C958($gp)
/* 0884 */ lwc1   $f4, 0x14($s0)
/* 0888 */ lwc1   $f10, 0x10($s0)
/* 088C */ lwc1   $f6, 0x0($at)
/* 0890 */ lui    $at, 0x4220
/* 0894 */ mtc1   $at, $f18
/* 0898 */ mul.s  $f8, $f4, $f6
/* 089C */ lui    $at, 0x41A0
/* 08A0 */ add.s  $f16, $f10, $f8
/* 08A4 */ swc1   $f16, 0x10($s0)
/* 08A8 */ lwc1   $f0, 0x10($s0)
/* 08AC */ c.lt.s $f18, $f0
/* 08B0 */ nop
/* 08B4 */ bc1fl  .L908
/* 08B8 */ mtc1   $at, $f4
/* 08BC */ lw     $t9, GOT_mathRnd($gp)
/* 08C0 */ addiu  $a0, $zero, 0x6
/* 08C4 */ addiu  $a1, $zero, 0xA
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ mtc1   $v0, $f4
/* 08D4 */ lui    $at, 0x41A0
/* 08D8 */ mtc1   $at, $f8
/* 08DC */ cvt.s.w $f6, $f4
/* 08E0 */ lui    $at, 0x4220
/* 08E4 */ mtc1   $at, $f18
/* 08E8 */ lw     $gp, 0x30($sp)
/* 08EC */ swc1   $f18, 0x10($s0)
/* 08F0 */ neg.s  $f10, $f6
/* 08F4 */ lwc1   $f0, 0x10($s0)
/* 08F8 */ div.s  $f16, $f10, $f8
/* 08FC */ b      .L958
/* 0900 */ swc1   $f16, 0x14($s0)
/* 0904 */ mtc1   $at, $f4
.L908:
/* 0908 */ nop
/* 090C */ c.lt.s $f0, $f4
/* 0910 */ nop
/* 0914 */ bc1f   .L958
/* 0918 */ nop
/* 091C */ lw     $t9, GOT_mathRnd($gp)
/* 0920 */ addiu  $a0, $zero, 0x6
/* 0924 */ addiu  $a1, $zero, 0xA
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ mtc1   $v0, $f6
/* 0934 */ lui    $at, 0x41A0
/* 0938 */ mtc1   $at, $f8
/* 093C */ cvt.s.w $f10, $f6
/* 0940 */ mtc1   $at, $f18
/* 0944 */ lw     $gp, 0x30($sp)
/* 0948 */ swc1   $f18, 0x10($s0)
/* 094C */ lwc1   $f0, 0x10($s0)
/* 0950 */ div.s  $f16, $f10, $f8
/* 0954 */ swc1   $f16, 0x14($s0)
.L958:
/* 0958 */ lw     $t9, GOT_text($gp)
/* 095C */ mfc1   $a2, $f0
/* 0960 */ or     $a0, $s1, $zero
/* 0964 */ addiu  $t9, $t9, %lo(DIM2FlameBurst_updateLight)
/* 0968 */ jalr   $t9
/* 096C */ lw     $a1, 0x0($s0)
/* 0970 */ lw     $gp, 0x30($sp)
.L974:
/* 0974 */ lw     $t9, GOT_bitTableGet($gp)
/* 0978 */ addiu  $a0, $zero, 0x1F0
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ beqz   $v0, .L99C
/* 0988 */ lw     $gp, 0x30($sp)
/* 098C */ lbu    $t8, 0x21($s0)
/* 0990 */ ori    $t1, $t8, 0x2
/* 0994 */ b      .L9A8
/* 0998 */ sb     $t1, 0x21($s0)
.L99C:
/* 099C */ lbu    $t9, 0x21($s0)
/* 09A0 */ andi   $t2, $t9, 0xFFFD
/* 09A4 */ sb     $t2, 0x21($s0)
.L9A8:
/* 09A8 */ lw     $ra, 0x34($sp)
/* 09AC */ lw     $s0, 0x28($sp)
/* 09B0 */ lw     $s1, 0x2C($sp)
/* 09B4 */ jr     $ra
/* 09B8 */ addiu  $sp, $sp, 0xC8

# export 2
glabel DIM2FlameBurst_update
/* 09BC */ sw     $a0, 0x0($sp)
/* 09C0 */ jr     $ra
/* 09C4 */ nop

# export 3
glabel DIM2FlameBurst_print
/* 09C8 */ lui    $gp, 0x0
/* 09CC */ ori    $gp, $gp, 0x0
/* 09D0 */ nop
/* 09D4 */ addiu  $sp, $sp, -0x28
/* 09D8 */ sw     $ra, 0x24($sp)
/* 09DC */ sw     $gp, 0x20($sp)
/* 09E0 */ lb     $t6, 0x3F($sp)
/* 09E4 */ lw     $t7, 0x38($sp)
/* 09E8 */ lui    $at, 0x3F80
/* 09EC */ beql   $t6, $zero, .LA10
/* 09F0 */ lw     $ra, 0x24($sp)
/* 09F4 */ lw     $t9, GOT_objDrawModel($gp)
/* 09F8 */ mtc1   $at, $f18
/* 09FC */ sw     $t7, 0x10($sp)
/* 0A00 */ jalr   $t9
/* 0A04 */ swc1   $f18, 0x14($sp)
/* 0A08 */ lw     $gp, 0x20($sp)
/* 0A0C */ lw     $ra, 0x24($sp)
.LA10:
/* 0A10 */ addiu  $sp, $sp, 0x28
/* 0A14 */ jr     $ra
/* 0A18 */ nop

# export 4
glabel DIM2FlameBurst_free
/* 0A1C */ lui    $gp, 0x0
/* 0A20 */ ori    $gp, $gp, 0x0
/* 0A24 */ nop
/* 0A28 */ addiu  $sp, $sp, -0x28
/* 0A2C */ sw     $ra, 0x24($sp)
/* 0A30 */ sw     $gp, 0x20($sp)
/* 0A34 */ sw     $s0, 0x1C($sp)
/* 0A38 */ sw     $a1, 0x2C($sp)
/* 0A3C */ lw     $s0, 0xB8($a0)
/* 0A40 */ lbu    $v0, 0x21($s0)
/* 0A44 */ andi   $t6, $v0, 0x4
/* 0A48 */ beqz   $t6, .LA84
/* 0A4C */ andi   $t7, $v0, 0xFFFB
/* 0A50 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 0A54 */ sb     $t7, 0x21($s0)
/* 0A58 */ lw     $a2, 0x4($s0)
/* 0A5C */ lw     $t8, 0x0($t8)
/* 0A60 */ sw     $zero, 0x14($sp)
/* 0A64 */ sw     $zero, 0x10($sp)
/* 0A68 */ lw     $t9, 0x0($t8)
/* 0A6C */ or     $a1, $a0, $zero
/* 0A70 */ or     $a3, $zero, $zero
/* 0A74 */ lw     $t9, 0x4($t9)  # gDLL_newlfx[0]
/* 0A78 */ jalr   $t9
/* 0A7C */ nop
/* 0A80 */ lw     $gp, 0x20($sp)
.LA84:
/* 0A84 */ lw     $a0, 0x18($s0)
/* 0A88 */ beqz   $a0, .LAB0
/* 0A8C */ nop
/* 0A90 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0A94 */ lw     $t0, 0x0($t0)
/* 0A98 */ lw     $t1, 0x0($t0)
/* 0A9C */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ lw     $gp, 0x20($sp)
/* 0AAC */ sw     $zero, 0x18($s0)
.LAB0:
/* 0AB0 */ lw     $t9, GOT_mmFree($gp)
/* 0AB4 */ lw     $a0, 0x0($s0)
/* 0AB8 */ jalr   $t9
/* 0ABC */ nop
/* 0AC0 */ lw     $gp, 0x20($sp)
/* 0AC4 */ lw     $a0, 0x4($s0)
/* 0AC8 */ lw     $t9, GOT_mmFree($gp)
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ lw     $gp, 0x20($sp)
/* 0AD8 */ lbu    $t2, 0x23($s0)
/* 0ADC */ lw     $t3, GOT_data($gp)
/* 0AE0 */ addiu  $t3, $t3, %lo(data_8)
/* 0AE4 */ addu   $t4, $t2, $t3
/* 0AE8 */ sb     $zero, 0x0($t4)
/* 0AEC */ lw     $ra, 0x24($sp)
/* 0AF0 */ lw     $s0, 0x1C($sp)
/* 0AF4 */ jr     $ra
/* 0AF8 */ addiu  $sp, $sp, 0x28

# export 5
glabel DIM2FlameBurst_getModelFlags
/* 0AFC */ sw     $a0, 0x0($sp)
/* 0B00 */ or     $v0, $zero, $zero
/* 0B04 */ jr     $ra
/* 0B08 */ nop

# export 6
glabel DIM2FlameBurst_getStateSize
/* 0B0C */ sw     $a0, 0x0($sp)
/* 0B10 */ sw     $a1, 0x4($sp)
/* 0B14 */ addiu  $v0, $zero, 0x24
/* 0B18 */ jr     $ra
/* 0B1C */ nop

# sets the range of its light and starts it again with the change flags on
glabel DIM2FlameBurst_updateLight
/* 0B20 */ lui    $gp, 0x0
/* 0B24 */ ori    $gp, $gp, 0x0
/* 0B28 */ nop
/* 0B2C */ addiu  $sp, $sp, -0x28
/* 0B30 */ mtc1   $a2, $f12
/* 0B34 */ or     $a2, $a1, $zero
/* 0B38 */ sw     $ra, 0x24($sp)
/* 0B3C */ sw     $gp, 0x20($sp)
/* 0B40 */ sw     $a1, 0x2C($sp)
/* 0B44 */ trunc.w.s $f4, $f12
/* 0B48 */ lbu    $t6, 0x12($a2)
/* 0B4C */ lbu    $t8, 0x13($a2)
/* 0B50 */ lw     $t2, GOT_gDLL_newlfx($gp)
/* 0B54 */ mfc1   $t1, $f4
/* 0B58 */ ori    $t7, $t6, 0x1
/* 0B5C */ ori    $t9, $t8, 0x8
/* 0B60 */ sb     $zero, 0x1B($a2)
/* 0B64 */ sb     $t7, 0x12($a2)
/* 0B68 */ sb     $t9, 0x13($a2)
/* 0B6C */ sh     $t1, 0x4($a2)
/* 0B70 */ lw     $t2, 0x0($t2)
/* 0B74 */ sw     $a2, 0x2C($sp)
/* 0B78 */ sw     $zero, 0x14($sp)
/* 0B7C */ sw     $zero, 0x10($sp)
/* 0B80 */ lw     $t3, 0x0($t2)
/* 0B84 */ or     $a1, $a0, $zero
/* 0B88 */ or     $a3, $zero, $zero
/* 0B8C */ lw     $t9, 0x4($t3)  # gDLL_newlfx[0]
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ lw     $a2, 0x2C($sp)
/* 0B9C */ lw     $gp, 0x20($sp)
/* 0BA0 */ lbu    $t4, 0x12($a2)
/* 0BA4 */ lbu    $t6, 0x13($a2)
/* 0BA8 */ xori   $t5, $t4, 0x1
/* 0BAC */ xori   $t7, $t6, 0x8
/* 0BB0 */ sb     $t5, 0x12($a2)
/* 0BB4 */ sb     $t7, 0x13($a2)
/* 0BB8 */ lw     $ra, 0x24($sp)
/* 0BBC */ jr     $ra
/* 0BC0 */ addiu  $sp, $sp, 0x28
/* 0BC4 */ nop
/* 0BC8 */ nop
/* 0BCC */ nop

dll_data
data_0:
    .word 0x010A014F
    .word 0x01510153
data_8:
    .word 0x00000000
    .word 0x00000000
