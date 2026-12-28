# DLL 650 (id 0x81B9): DFP_TargetBlock (objects: DFP_TargetBlock)
# text 0x10C0, rodata 0x40, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFP_TargetBlock_ctor
dll_dtor   DFP_TargetBlock_dtor
dll_export DFP_TargetBlock_setup  # 0
dll_export DFP_TargetBlock_control  # 1
dll_export DFP_TargetBlock_update  # 2
dll_export DFP_TargetBlock_print  # 3
dll_export DFP_TargetBlock_free  # 4
dll_export DFP_TargetBlock_getModelFlags  # 5
dll_export DFP_TargetBlock_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import gDLL_amsfx, 0x14
got_import D_8008C958, 0x18
got_import bitTableSet, 0x1C
got_import gDLL_objcollide, 0x20
got_import objGetHit, 0x24
got_import gDLL_gameplay, 0x28
got_import sqrtf, 0x2C
got_import gDLL_partfx, 0x30
got_import objDrawModel, 0x34
got_import hitLinesMove, 0x38
dll_gp_relocs
    .word DFP_TargetBlock_setup
    .word DFP_TargetBlock_control
    .word DFP_TargetBlock_update
    .word DFP_TargetBlock_print
    .word DFP_TargetBlock_free
    .word DFP_TargetBlock_checkWalls
dll_data_relocs
dll_got_end

dll_text

glabel DFP_TargetBlock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_TargetBlock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_TargetBlock_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lb     $t7, 0xAD($s0)
/* 0044 */ lw     $t6, 0x7C($s0)
/* 0048 */ addiu  $at, $zero, 0x4E0
/* 004C */ sll    $t8, $t7, 2
/* 0050 */ addu   $t9, $t6, $t8
/* 0054 */ lw     $v0, 0x0($t9)
/* 0058 */ lhu    $t7, 0xB0($s0)
/* 005C */ lh     $t8, 0x46($s0)
/* 0060 */ lw     $t3, 0x0($v0)
/* 0064 */ ori    $t6, $t7, 0x4000
/* 0068 */ lw     $t1, 0xB8($s0)
/* 006C */ bne    $t8, $at, .LB8
/* 0070 */ sh     $t6, 0xB0($s0)
/* 0074 */ lwc1   $f4, 0xC($s0)
/* 0078 */ lw     $v0, GOT_data($gp)
/* 007C */ trunc.w.s $f6, $f4
/* 0080 */ addiu  $v0, $v0, %lo(data_10)
/* 0084 */ mfc1   $t7, $f6
/* 0088 */ nop
/* 008C */ sw     $t7, 0x0($v0)
/* 0090 */ lwc1   $f8, 0x10($s0)
/* 0094 */ trunc.w.s $f10, $f8
/* 0098 */ mfc1   $t8, $f10
/* 009C */ nop
/* 00A0 */ sw     $t8, 0x4($v0)
/* 00A4 */ lwc1   $f16, 0x14($s0)
/* 00A8 */ trunc.w.s $f18, $f16
/* 00AC */ mfc1   $t7, $f18
/* 00B0 */ b      .L2C8
/* 00B4 */ sw     $t7, 0x8($v0)
.LB8:
/* 00B8 */ lh     $ra, 0x62($t3)
/* 00BC */ addiu  $t5, $zero, 0x2710
/* 00C0 */ or     $t4, $zero, $zero
/* 00C4 */ blez   $ra, .LFC
/* 00C8 */ or     $t2, $zero, $zero
/* 00CC */ lw     $a3, 0x4($t3)
/* 00D0 */ sll    $v1, $ra, 4
.LD4:
/* 00D4 */ lh     $v0, 0x2($a3)
/* 00D8 */ addiu  $t2, $t2, 0x10
/* 00DC */ slt    $at, $v0, $t5
/* 00E0 */ beql   $at, $zero, .LF0
/* 00E4 */ slt    $at, $t2, $v1
/* 00E8 */ or     $t5, $v0, $zero
/* 00EC */ slt    $at, $t2, $v1
.LF0:
/* 00F0 */ bnez   $at, .LD4
/* 00F4 */ addiu  $a3, $a3, 0x10
/* 00F8 */ or     $t4, $zero, $zero
.LFC:
/* 00FC */ blez   $ra, .L22C
/* 0100 */ or     $t2, $zero, $zero
/* 0104 */ addiu  $t0, $zero, 0xC
.L108:
/* 0108 */ lw     $t6, 0x4($t3)
/* 010C */ addiu  $t4, $t4, 0x1
/* 0110 */ addu   $a3, $t6, $t2
/* 0114 */ lh     $t8, 0x2($a3)
/* 0118 */ bnel   $t5, $t8, .L224
/* 011C */ slt    $at, $t4, $ra
/* 0120 */ lb     $a0, 0x70($t1)
/* 0124 */ or     $a2, $zero, $zero
/* 0128 */ or     $v0, $zero, $zero
/* 012C */ blez   $a0, .L190
/* 0130 */ nop
/* 0134 */ lh     $a1, 0x0($a3)
.L138:
/* 0138 */ multu  $v0, $t0
/* 013C */ mflo   $t9
/* 0140 */ addu   $v1, $t1, $t9
/* 0144 */ lwc1   $f4, 0x4($v1)
/* 0148 */ trunc.w.s $f6, $f4
/* 014C */ mfc1   $t6, $f6
/* 0150 */ nop
/* 0154 */ bnel   $a1, $t6, .L184
/* 0158 */ addiu  $v0, $v0, 0x1
/* 015C */ lwc1   $f8, 0xC($v1)
/* 0160 */ lh     $t8, 0x4($a3)
/* 0164 */ trunc.w.s $f10, $f8
/* 0168 */ mfc1   $t7, $f10
/* 016C */ nop
/* 0170 */ bnel   $t8, $t7, .L184
/* 0174 */ addiu  $v0, $v0, 0x1
/* 0178 */ addiu  $a2, $zero, 0x1
/* 017C */ or     $v0, $a0, $zero
/* 0180 */ addiu  $v0, $v0, 0x1
.L184:
/* 0184 */ slt    $at, $v0, $a0
/* 0188 */ bnez   $at, .L138
/* 018C */ nop
.L190:
/* 0190 */ bnel   $a2, $zero, .L224
/* 0194 */ slt    $at, $t4, $ra
/* 0198 */ multu  $a0, $t0
/* 019C */ lh     $t6, 0x0($a3)
/* 01A0 */ mtc1   $t6, $f16
/* 01A4 */ nop
/* 01A8 */ cvt.s.w $f18, $f16
/* 01AC */ mflo   $t9
/* 01B0 */ addu   $t8, $t1, $t9
/* 01B4 */ swc1   $f18, 0x4($t8)
/* 01B8 */ lw     $t7, 0x4($t3)
/* 01BC */ lb     $t8, 0x70($t1)
/* 01C0 */ addu   $t6, $t7, $t2
/* 01C4 */ multu  $t8, $t0
/* 01C8 */ lh     $t9, 0x2($t6)
/* 01CC */ mtc1   $t9, $f4
/* 01D0 */ nop
/* 01D4 */ cvt.s.w $f6, $f4
/* 01D8 */ mflo   $t7
/* 01DC */ addu   $t6, $t1, $t7
/* 01E0 */ swc1   $f6, 0x8($t6)
/* 01E4 */ lw     $t9, 0x4($t3)
/* 01E8 */ lb     $t6, 0x70($t1)
/* 01EC */ addu   $t8, $t9, $t2
/* 01F0 */ multu  $t6, $t0
/* 01F4 */ lh     $t7, 0x4($t8)
/* 01F8 */ mtc1   $t7, $f8
/* 01FC */ nop
/* 0200 */ cvt.s.w $f10, $f8
/* 0204 */ mflo   $t9
/* 0208 */ addu   $t8, $t1, $t9
/* 020C */ swc1   $f10, 0xC($t8)
/* 0210 */ lb     $t7, 0x70($t1)
/* 0214 */ addiu  $t6, $t7, 0x1
/* 0218 */ sb     $t6, 0x70($t1)
/* 021C */ lh     $ra, 0x62($t3)
/* 0220 */ slt    $at, $t4, $ra
.L224:
/* 0224 */ bnez   $at, .L108
/* 0228 */ addiu  $t2, $t2, 0x10
.L22C:
/* 022C */ sb     $zero, 0x71($t1)
/* 0230 */ lui    $at, 0x42A0
/* 0234 */ mtc1   $at, $f18
/* 0238 */ lwc1   $f16, 0x10($s0)
/* 023C */ sub.s  $f4, $f16, $f18
/* 0240 */ swc1   $f4, 0x10($s0)
/* 0244 */ lw     $t9, 0x2C($sp)
/* 0248 */ lh     $t8, 0x1E($t9)
/* 024C */ sh     $t8, 0x6E($t1)
/* 0250 */ lw     $t7, 0x2C($sp)
/* 0254 */ lh     $a0, 0x6E($t1)
/* 0258 */ lh     $t6, 0x20($t7)
/* 025C */ sh     $t6, 0x6C($t1)
/* 0260 */ lw     $t9, GOT_bitTableGet($gp)
/* 0264 */ sw     $t1, 0x24($sp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $t1, 0x24($sp)
/* 0274 */ lw     $gp, 0x18($sp)
/* 0278 */ sb     $v0, 0x73($t1)
/* 027C */ lw     $t9, GOT_bitTableGet($gp)
/* 0280 */ lh     $a0, 0x6C($t1)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $t1, 0x24($sp)
/* 0290 */ lw     $gp, 0x18($sp)
/* 0294 */ lbu    $t9, 0x73($t1)
/* 0298 */ sb     $v0, 0x72($t1)
/* 029C */ beqz   $t9, .L2C8
/* 02A0 */ lui    $at, 0x435B
/* 02A4 */ mtc1   $at, $f8
/* 02A8 */ lui    $at, 0xC31E
/* 02AC */ lwc1   $f6, 0xC($s0)
/* 02B0 */ mtc1   $at, $f18
/* 02B4 */ lwc1   $f16, 0x14($s0)
/* 02B8 */ add.s  $f10, $f6, $f8
/* 02BC */ add.s  $f4, $f16, $f18
/* 02C0 */ swc1   $f10, 0xC($s0)
/* 02C4 */ swc1   $f4, 0x14($s0)
.L2C8:
/* 02C8 */ lw     $ra, 0x1C($sp)
/* 02CC */ lw     $s0, 0x14($sp)
/* 02D0 */ addiu  $sp, $sp, 0x28
/* 02D4 */ jr     $ra
/* 02D8 */ nop

# export 1
glabel DFP_TargetBlock_control
/* 02DC */ lui    $gp, 0x0
/* 02E0 */ ori    $gp, $gp, 0x0
/* 02E4 */ nop
/* 02E8 */ addiu  $sp, $sp, -0x40
/* 02EC */ sw     $s1, 0x2C($sp)
/* 02F0 */ or     $s1, $a0, $zero
/* 02F4 */ sw     $ra, 0x34($sp)
/* 02F8 */ sw     $gp, 0x30($sp)
/* 02FC */ sw     $s0, 0x28($sp)
/* 0300 */ lh     $t6, 0x46($s1)
/* 0304 */ addiu  $at, $zero, 0x4E0
/* 0308 */ lw     $s0, 0xB8($s1)
/* 030C */ beq    $t6, $at, .L634
/* 0310 */ lw     $v1, 0x4C($s1)
/* 0314 */ lbu    $t7, 0x73($s0)
/* 0318 */ bnel   $t7, $zero, .L344
/* 031C */ lbu    $t8, 0x72($s0)
/* 0320 */ lw     $t9, GOT_bitTableGet($gp)
/* 0324 */ lh     $a0, 0x6E($s0)
/* 0328 */ sw     $v1, 0x38($sp)
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x30($sp)
/* 0338 */ lw     $v1, 0x38($sp)
/* 033C */ sb     $v0, 0x73($s0)
/* 0340 */ lbu    $t8, 0x72($s0)
.L344:
/* 0344 */ bnel   $t8, $zero, .L370
/* 0348 */ lbu    $t9, 0x73($s0)
/* 034C */ lw     $t9, GOT_bitTableGet($gp)
/* 0350 */ lh     $a0, 0x6C($s0)
/* 0354 */ sw     $v1, 0x38($sp)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x30($sp)
/* 0364 */ lw     $v1, 0x38($sp)
/* 0368 */ sb     $v0, 0x72($s0)
/* 036C */ lbu    $t9, 0x73($s0)
.L370:
/* 0370 */ bnel   $t9, $zero, .L638
/* 0374 */ lw     $ra, 0x34($sp)
/* 0378 */ lbu    $t0, 0x72($s0)
/* 037C */ beql   $t0, $zero, .L638
/* 0380 */ lw     $ra, 0x34($sp)
/* 0384 */ lbu    $v0, 0x71($s0)
/* 0388 */ addiu  $at, $zero, 0x4
/* 038C */ beql   $v0, $at, .L638
/* 0390 */ lw     $ra, 0x34($sp)
/* 0394 */ beqz   $v0, .L3A4
/* 0398 */ addiu  $at, $zero, 0x2
/* 039C */ bnel   $v0, $at, .L48C
/* 03A0 */ addiu  $at, $zero, 0x3
.L3A4:
/* 03A4 */ lwc1   $f0, 0x10($s1)
/* 03A8 */ lwc1   $f4, 0xC($v1)
/* 03AC */ c.le.s $f0, $f4
/* 03B0 */ nop
/* 03B4 */ bc1fl  .L638
/* 03B8 */ lw     $ra, 0x34($sp)
/* 03BC */ lw     $t1, 0x68($s0)
/* 03C0 */ bnez   $t1, .L40C
/* 03C4 */ nop
/* 03C8 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 03CC */ sw     $zero, 0x10($sp)
/* 03D0 */ sw     $zero, 0x14($sp)
/* 03D4 */ lw     $t2, 0x0($t2)
/* 03D8 */ sw     $zero, 0x18($sp)
/* 03DC */ sw     $v1, 0x38($sp)
/* 03E0 */ lw     $t3, 0x0($t2)
/* 03E4 */ or     $a0, $s1, $zero
/* 03E8 */ addiu  $a1, $zero, 0x99C
/* 03EC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 03F0 */ addiu  $a2, $zero, 0x64
/* 03F4 */ addiu  $a3, $s0, 0x68
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x30($sp)
/* 0404 */ lw     $v1, 0x38($sp)
/* 0408 */ lwc1   $f0, 0x10($s1)
.L40C:
/* 040C */ lw     $at, GOT_D_8008C958($gp)
/* 0410 */ lwc1   $f6, 0x0($at)
/* 0414 */ lw     $at, GOT_ro($gp)
/* 0418 */ lwc1   $f8, %lo(ro_2C)($at)
/* 041C */ mul.s  $f10, $f6, $f8
/* 0420 */ add.s  $f16, $f0, $f10
/* 0424 */ swc1   $f16, 0x10($s1)
/* 0428 */ lwc1   $f18, 0x10($s1)
/* 042C */ lwc1   $f2, 0xC($v1)
/* 0430 */ c.le.s $f2, $f18
/* 0434 */ nop
/* 0438 */ bc1fl  .L638
/* 043C */ lw     $ra, 0x34($sp)
/* 0440 */ lw     $a0, 0x68($s0)
/* 0444 */ beql   $a0, $zero, .L47C
/* 0448 */ swc1   $f2, 0x10($s1)
/* 044C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0450 */ sw     $v1, 0x38($sp)
/* 0454 */ lw     $t4, 0x0($t4)
/* 0458 */ lw     $t5, 0x0($t4)
/* 045C */ lw     $t9, 0x1C($t5)  # gDLL_amsfx[6]
/* 0460 */ jalr   $t9
/* 0464 */ nop
/* 0468 */ lw     $v1, 0x38($sp)
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ sw     $zero, 0x68($s0)
/* 0474 */ lwc1   $f2, 0xC($v1)
/* 0478 */ swc1   $f2, 0x10($s1)
.L47C:
/* 047C */ addiu  $t6, $zero, 0x1
/* 0480 */ b      .L634
/* 0484 */ sb     $t6, 0x71($s0)
/* 0488 */ addiu  $at, $zero, 0x3
.L48C:
/* 048C */ bne    $v0, $at, .L5B0
/* 0490 */ lui    $at, 0x42A0
/* 0494 */ mtc1   $at, $f6
/* 0498 */ lwc1   $f4, 0xC($v1)
/* 049C */ lwc1   $f0, 0x10($s1)
/* 04A0 */ sub.s  $f8, $f4, $f6
/* 04A4 */ c.le.s $f8, $f0
/* 04A8 */ nop
/* 04AC */ bc1fl  .L638
/* 04B0 */ lw     $ra, 0x34($sp)
/* 04B4 */ lw     $t7, 0x68($s0)
/* 04B8 */ bnez   $t7, .L504
/* 04BC */ nop
/* 04C0 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 04C4 */ sw     $zero, 0x10($sp)
/* 04C8 */ sw     $zero, 0x14($sp)
/* 04CC */ lw     $t8, 0x0($t8)
/* 04D0 */ sw     $zero, 0x18($sp)
/* 04D4 */ sw     $v1, 0x38($sp)
/* 04D8 */ lw     $t0, 0x0($t8)
/* 04DC */ or     $a0, $s1, $zero
/* 04E0 */ addiu  $a1, $zero, 0x99C
/* 04E4 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 04E8 */ addiu  $a2, $zero, 0x64
/* 04EC */ addiu  $a3, $s0, 0x68
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ lw     $gp, 0x30($sp)
/* 04FC */ lw     $v1, 0x38($sp)
/* 0500 */ lwc1   $f0, 0x10($s1)
.L504:
/* 0504 */ lw     $at, GOT_D_8008C958($gp)
/* 0508 */ lwc1   $f10, 0x0($at)
/* 050C */ lw     $at, GOT_ro($gp)
/* 0510 */ lwc1   $f16, %lo(ro_30)($at)
/* 0514 */ lui    $at, 0x42A0
/* 0518 */ mtc1   $at, $f8
/* 051C */ mul.s  $f18, $f10, $f16
/* 0520 */ add.s  $f4, $f0, $f18
/* 0524 */ swc1   $f4, 0x10($s1)
/* 0528 */ lwc1   $f6, 0xC($v1)
/* 052C */ lwc1   $f10, 0x10($s1)
/* 0530 */ sub.s  $f2, $f6, $f8
/* 0534 */ c.le.s $f10, $f2
/* 0538 */ nop
/* 053C */ bc1fl  .L638
/* 0540 */ lw     $ra, 0x34($sp)
/* 0544 */ lw     $a0, 0x68($s0)
/* 0548 */ beql   $a0, $zero, .L58C
/* 054C */ swc1   $f2, 0x10($s1)
/* 0550 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0554 */ sw     $v1, 0x38($sp)
/* 0558 */ lw     $t1, 0x0($t1)
/* 055C */ lw     $t2, 0x0($t1)
/* 0560 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $v1, 0x38($sp)
/* 0570 */ lw     $gp, 0x30($sp)
/* 0574 */ sw     $zero, 0x68($s0)
/* 0578 */ lui    $at, 0x42A0
/* 057C */ mtc1   $at, $f18
/* 0580 */ lwc1   $f16, 0xC($v1)
/* 0584 */ sub.s  $f2, $f16, $f18
/* 0588 */ swc1   $f2, 0x10($s1)
.L58C:
/* 058C */ addiu  $t3, $zero, 0x4
/* 0590 */ sb     $t3, 0x71($s0)
/* 0594 */ lw     $t9, GOT_bitTableSet($gp)
/* 0598 */ lh     $a0, 0x6E($s0)
/* 059C */ addiu  $a1, $zero, 0x1
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ b      .L634
/* 05AC */ lw     $gp, 0x30($sp)
.L5B0:
/* 05B0 */ lw     $a1, 0x0($s0)
/* 05B4 */ beql   $a1, $zero, .L638
/* 05B8 */ lw     $ra, 0x34($sp)
/* 05BC */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 05C0 */ lw     $a2, GOT_D_8008C958($gp)
/* 05C4 */ or     $a0, $s1, $zero
/* 05C8 */ lw     $t4, 0x0($t4)
/* 05CC */ lw     $a2, 0x0($a2)
/* 05D0 */ lw     $t5, 0x0($t4)
/* 05D4 */ lw     $t9, 0x10($t5)  # gDLL_objcollide[3]
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ lw     $gp, 0x30($sp)
/* 05E4 */ or     $a0, $s1, $zero
/* 05E8 */ lw     $a1, 0x0($s0)
/* 05EC */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 05F0 */ lw     $t6, 0x0($t6)
/* 05F4 */ lw     $t7, 0x0($t6)
/* 05F8 */ lw     $t9, 0x14($t7)  # gDLL_objcollide[4]
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $gp, 0x30($sp)
/* 0608 */ or     $a0, $s1, $zero
/* 060C */ lw     $a1, 0x0($s0)
/* 0610 */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 0614 */ lw     $a2, GOT_D_8008C958($gp)
/* 0618 */ lw     $t8, 0x0($t8)
/* 061C */ lw     $a2, 0x0($a2)
/* 0620 */ lw     $t0, 0x0($t8)
/* 0624 */ lw     $t9, 0x18($t0)  # gDLL_objcollide[5]
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $gp, 0x30($sp)
.L634:
/* 0634 */ lw     $ra, 0x34($sp)
.L638:
/* 0638 */ lw     $s0, 0x28($sp)
/* 063C */ lw     $s1, 0x2C($sp)
/* 0640 */ jr     $ra
/* 0644 */ addiu  $sp, $sp, 0x40

# export 2
glabel DFP_TargetBlock_update
/* 0648 */ lui    $gp, 0x0
/* 064C */ ori    $gp, $gp, 0x0
/* 0650 */ nop
/* 0654 */ addiu  $sp, $sp, -0x78
/* 0658 */ sw     $s0, 0x24($sp)
/* 065C */ or     $s0, $a0, $zero
/* 0660 */ sw     $ra, 0x2C($sp)
/* 0664 */ sw     $gp, 0x28($sp)
/* 0668 */ addiu  $t6, $zero, -0x1
/* 066C */ sw     $t6, 0x68($sp)
/* 0670 */ lh     $t7, 0x46($s0)
/* 0674 */ addiu  $at, $zero, 0x4E0
/* 0678 */ lw     $v1, 0xB8($s0)
/* 067C */ bne    $t7, $at, .L6A0
/* 0680 */ lw     $t0, 0x4C($s0)
/* 0684 */ lwc1   $f4, 0xC($s0)
/* 0688 */ lw     $at, GOT_data($gp)
/* 068C */ swc1   $f4, %lo(data_1C)($at)
/* 0690 */ lwc1   $f6, 0x14($s0)
/* 0694 */ lw     $at, GOT_data($gp)
/* 0698 */ b      .LD60
/* 069C */ swc1   $f6, %lo(data_20)($at)
.L6A0:
/* 06A0 */ lbu    $t8, 0x73($v1)
/* 06A4 */ bnel   $t8, $zero, .LD64
/* 06A8 */ lw     $ra, 0x2C($sp)
/* 06AC */ lbu    $t9, 0x72($v1)
/* 06B0 */ beql   $t9, $zero, .LD64
/* 06B4 */ lw     $ra, 0x2C($sp)
/* 06B8 */ lbu    $v0, 0x71($v1)
/* 06BC */ addiu  $at, $zero, 0x4
/* 06C0 */ beq    $v0, $at, .LD60
/* 06C4 */ addiu  $at, $zero, 0x3
/* 06C8 */ beq    $v0, $at, .LD60
/* 06CC */ or     $a0, $s0, $zero
/* 06D0 */ lwc1   $f8, 0xC($s0)
/* 06D4 */ lwc1   $f10, 0x10($s0)
/* 06D8 */ lwc1   $f16, 0x14($s0)
/* 06DC */ swc1   $f8, 0x80($s0)
/* 06E0 */ swc1   $f10, 0x84($s0)
/* 06E4 */ swc1   $f16, 0x88($s0)
/* 06E8 */ lw     $t9, GOT_objGetHit($gp)
/* 06EC */ sw     $zero, 0x6C($sp)
/* 06F0 */ sw     $t0, 0x54($sp)
/* 06F4 */ sw     $v1, 0x58($sp)
/* 06F8 */ addiu  $a1, $sp, 0x6C
/* 06FC */ addiu  $a2, $sp, 0x68
/* 0700 */ jalr   $t9
/* 0704 */ or     $a3, $zero, $zero
/* 0708 */ lw     $gp, 0x28($sp)
/* 070C */ beqz   $v0, .L894
/* 0710 */ lw     $t0, 0x54($sp)
/* 0714 */ lw     $t1, 0x6C($sp)
/* 0718 */ addiu  $v1, $zero, 0xF
/* 071C */ beqz   $t1, .L894
/* 0720 */ nop
/* 0724 */ bne    $v0, $v1, .L894
/* 0728 */ nop
/* 072C */ bne    $v0, $v1, .L894
/* 0730 */ nop
/* 0734 */ mtc1   $zero, $f12
/* 0738 */ lwc1   $f0, 0x24($t1)
/* 073C */ lwc1   $f2, 0x2C($t1)
/* 0740 */ lui    $at, 0xBF80
/* 0744 */ c.lt.s $f0, $f12
/* 0748 */ lw     $t2, 0x6C($sp)
/* 074C */ lw     $t3, 0x6C($sp)
/* 0750 */ bc1fl  .L76C
/* 0754 */ c.lt.s $f2, $f12
/* 0758 */ mtc1   $at, $f18
/* 075C */ nop
/* 0760 */ mul.s  $f0, $f0, $f18
/* 0764 */ nop
/* 0768 */ c.lt.s $f2, $f12
.L76C:
/* 076C */ lui    $at, 0xBF80
/* 0770 */ bc1fl  .L78C
/* 0774 */ c.lt.s $f2, $f0
/* 0778 */ mtc1   $at, $f4
/* 077C */ nop
/* 0780 */ mul.s  $f2, $f2, $f4
/* 0784 */ nop
/* 0788 */ c.lt.s $f2, $f0
.L78C:
/* 078C */ nop
/* 0790 */ bc1fl  .L7A4
/* 0794 */ swc1   $f12, 0x24($t3)
/* 0798 */ b      .L7A4
/* 079C */ swc1   $f12, 0x2C($t2)
/* 07A0 */ swc1   $f12, 0x24($t3)
.L7A4:
/* 07A4 */ lw     $t4, 0x6C($sp)
/* 07A8 */ lui    $at, 0x3E80
/* 07AC */ mtc1   $at, $f0
/* 07B0 */ lwc1   $f6, 0x24($t4)
/* 07B4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 07B8 */ or     $a0, $s0, $zero
/* 07BC */ mul.s  $f8, $f6, $f0
/* 07C0 */ addiu  $a1, $zero, 0x6B5
/* 07C4 */ addiu  $a2, $zero, 0x7F
/* 07C8 */ or     $a3, $zero, $zero
/* 07CC */ swc1   $f8, 0x24($s0)
/* 07D0 */ lw     $t5, 0x6C($sp)
/* 07D4 */ lwc1   $f10, 0x2C($t5)
/* 07D8 */ mul.s  $f16, $f10, $f0
/* 07DC */ swc1   $f16, 0x2C($s0)
/* 07E0 */ lw     $t6, 0x0($t6)
/* 07E4 */ sw     $t0, 0x54($sp)
/* 07E8 */ sw     $zero, 0x18($sp)
/* 07EC */ sw     $zero, 0x14($sp)
/* 07F0 */ sw     $zero, 0x10($sp)
/* 07F4 */ lw     $t7, 0x0($t6)
/* 07F8 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ lw     $gp, 0x28($sp)
/* 0808 */ sw     $zero, 0x10($sp)
/* 080C */ sw     $zero, 0x14($sp)
/* 0810 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0814 */ sw     $zero, 0x18($sp)
/* 0818 */ or     $a0, $s0, $zero
/* 081C */ lw     $t8, 0x0($t8)
/* 0820 */ addiu  $a1, $zero, 0x6B4
/* 0824 */ addiu  $a2, $zero, 0x4D
/* 0828 */ lw     $t1, 0x0($t8)
/* 082C */ or     $a3, $zero, $zero
/* 0830 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0834 */ jalr   $t9
/* 0838 */ nop
/* 083C */ lw     $t2, 0x58($sp)
/* 0840 */ lw     $gp, 0x28($sp)
/* 0844 */ lw     $t0, 0x54($sp)
/* 0848 */ lw     $t3, 0x64($t2)
/* 084C */ bnez   $t3, .L894
/* 0850 */ nop
/* 0854 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0858 */ sw     $zero, 0x10($sp)
/* 085C */ sw     $zero, 0x14($sp)
/* 0860 */ lw     $t4, 0x0($t4)
/* 0864 */ sw     $zero, 0x18($sp)
/* 0868 */ sw     $t0, 0x54($sp)
/* 086C */ lw     $t5, 0x0($t4)
/* 0870 */ or     $a0, $s0, $zero
/* 0874 */ addiu  $a1, $zero, 0x8AF
/* 0878 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 087C */ addiu  $a2, $zero, 0x39
/* 0880 */ addiu  $a3, $t2, 0x64
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x28($sp)
/* 0890 */ lw     $t0, 0x54($sp)
.L894:
/* 0894 */ lw     $v0, GOT_D_8008C958($gp)
/* 0898 */ lwc1   $f0, 0x24($s0)
/* 089C */ lwc1   $f18, 0xC($s0)
/* 08A0 */ lwc1   $f4, 0x0($v0)
/* 08A4 */ lwc1   $f10, 0x2C($s0)
/* 08A8 */ mtc1   $zero, $f12
/* 08AC */ mul.s  $f6, $f0, $f4
/* 08B0 */ c.eq.s $f12, $f0
/* 08B4 */ add.s  $f8, $f18, $f6
/* 08B8 */ lwc1   $f18, 0x14($s0)
/* 08BC */ swc1   $f8, 0xC($s0)
/* 08C0 */ lwc1   $f16, 0x0($v0)
/* 08C4 */ mul.s  $f4, $f10, $f16
/* 08C8 */ add.s  $f6, $f18, $f4
/* 08CC */ bc1t   .L930
/* 08D0 */ swc1   $f6, 0x14($s0)
/* 08D4 */ c.lt.s $f0, $f12
/* 08D8 */ nop
/* 08DC */ bc1fl  .L908
/* 08E0 */ c.lt.s $f12, $f0
/* 08E4 */ swc1   $f0, 0x24($s0)
/* 08E8 */ lwc1   $f8, 0x24($s0)
/* 08EC */ c.le.s $f12, $f8
/* 08F0 */ nop
/* 08F4 */ bc1fl  .L934
/* 08F8 */ lwc1   $f0, 0x2C($s0)
/* 08FC */ b      .L930
/* 0900 */ swc1   $f12, 0x24($s0)
/* 0904 */ c.lt.s $f12, $f0
.L908:
/* 0908 */ nop
/* 090C */ bc1fl  .L934
/* 0910 */ lwc1   $f0, 0x2C($s0)
/* 0914 */ swc1   $f0, 0x24($s0)
/* 0918 */ lwc1   $f10, 0x24($s0)
/* 091C */ c.le.s $f10, $f12
/* 0920 */ nop
/* 0924 */ bc1fl  .L934
/* 0928 */ lwc1   $f0, 0x2C($s0)
/* 092C */ swc1   $f12, 0x24($s0)
.L930:
/* 0930 */ lwc1   $f0, 0x2C($s0)
.L934:
/* 0934 */ c.eq.s $f12, $f0
/* 0938 */ nop
/* 093C */ bc1t   .L9A0
/* 0940 */ nop
/* 0944 */ c.lt.s $f0, $f12
/* 0948 */ nop
/* 094C */ bc1fl  .L978
/* 0950 */ c.lt.s $f12, $f0
/* 0954 */ swc1   $f0, 0x2C($s0)
/* 0958 */ lwc1   $f16, 0x2C($s0)
/* 095C */ c.le.s $f12, $f16
/* 0960 */ nop
/* 0964 */ bc1f   .L9A0
/* 0968 */ nop
/* 096C */ b      .L9A0
/* 0970 */ swc1   $f12, 0x2C($s0)
/* 0974 */ c.lt.s $f12, $f0
.L978:
/* 0978 */ nop
/* 097C */ bc1f   .L9A0
/* 0980 */ nop
/* 0984 */ swc1   $f0, 0x2C($s0)
/* 0988 */ lwc1   $f18, 0x2C($s0)
/* 098C */ c.le.s $f18, $f12
/* 0990 */ nop
/* 0994 */ bc1f   .L9A0
/* 0998 */ nop
/* 099C */ swc1   $f12, 0x2C($s0)
.L9A0:
/* 09A0 */ lw     $t9, GOT_text($gp)
/* 09A4 */ or     $a0, $s0, $zero
/* 09A8 */ lw     $a1, 0x58($sp)
/* 09AC */ addiu  $t9, $t9, %lo(DFP_TargetBlock_checkWalls)
/* 09B0 */ jalr   $t9
/* 09B4 */ sw     $t0, 0x54($sp)
/* 09B8 */ lw     $t0, 0x54($sp)
/* 09BC */ lw     $gp, 0x28($sp)
/* 09C0 */ lwc1   $f6, 0xC($s0)
/* 09C4 */ lwc1   $f10, 0x14($s0)
/* 09C8 */ lwc1   $f4, 0x8($t0)
/* 09CC */ lwc1   $f8, 0x10($t0)
/* 09D0 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 09D4 */ sub.s  $f0, $f4, $f6
/* 09D8 */ lb     $a0, 0xAC($s0)
/* 09DC */ lw     $t6, 0x0($t6)
/* 09E0 */ sub.s  $f2, $f8, $f10
/* 09E4 */ swc1   $f0, 0x64($sp)
/* 09E8 */ swc1   $f2, 0x60($sp)
/* 09EC */ lw     $t7, 0x0($t6)
/* 09F0 */ lw     $t9, 0x40($t7)  # gDLL_gameplay[15]
/* 09F4 */ jalr   $t9
/* 09F8 */ nop
/* 09FC */ sll    $v1, $v0, 16
/* 0A00 */ mtc1   $zero, $f12
/* 0A04 */ sra    $t8, $v1, 16
/* 0A08 */ addiu  $at, $zero, 0x1
/* 0A0C */ lw     $gp, 0x28($sp)
/* 0A10 */ lw     $t0, 0x54($sp)
/* 0A14 */ lwc1   $f0, 0x64($sp)
/* 0A18 */ lwc1   $f2, 0x60($sp)
/* 0A1C */ bne    $t8, $at, .LB80
/* 0A20 */ or     $v1, $t8, $zero
/* 0A24 */ lw     $at, GOT_ro($gp)
/* 0A28 */ lwc1   $f16, %lo(ro_34)($at)
/* 0A2C */ lui    $at, 0xC130
/* 0A30 */ c.lt.s $f16, $f0
/* 0A34 */ nop
/* 0A38 */ bc1tl  .LA8C
/* 0A3C */ lwc1   $f8, 0x8($t0)
/* 0A40 */ mtc1   $at, $f18
/* 0A44 */ lui    $at, 0xC343
/* 0A48 */ c.lt.s $f0, $f18
/* 0A4C */ nop
/* 0A50 */ bc1tl  .LA8C
/* 0A54 */ lwc1   $f8, 0x8($t0)
/* 0A58 */ mtc1   $at, $f4
/* 0A5C */ lui    $at, 0x4180
/* 0A60 */ c.lt.s $f2, $f4
/* 0A64 */ nop
/* 0A68 */ bc1tl  .LA8C
/* 0A6C */ lwc1   $f8, 0x8($t0)
/* 0A70 */ mtc1   $at, $f6
/* 0A74 */ nop
/* 0A78 */ c.lt.s $f6, $f2
/* 0A7C */ nop
/* 0A80 */ bc1f   .LAFC
/* 0A84 */ nop
/* 0A88 */ lwc1   $f8, 0x8($t0)
.LA8C:
/* 0A8C */ addiu  $t1, $zero, 0x2
/* 0A90 */ lui    $at, 0x42A0
/* 0A94 */ swc1   $f8, 0xC($s0)
/* 0A98 */ lwc1   $f10, 0x10($t0)
/* 0A9C */ swc1   $f12, 0x24($s0)
/* 0AA0 */ swc1   $f12, 0x2C($s0)
/* 0AA4 */ swc1   $f10, 0x14($s0)
/* 0AA8 */ lw     $t3, 0x58($sp)
/* 0AAC */ mtc1   $at, $f18
/* 0AB0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0AB4 */ sb     $t1, 0x71($t3)
/* 0AB8 */ lwc1   $f16, 0xC($t0)
/* 0ABC */ or     $a0, $s0, $zero
/* 0AC0 */ addiu  $a1, $zero, 0x9A2
/* 0AC4 */ sub.s  $f4, $f16, $f18
/* 0AC8 */ addiu  $a2, $zero, 0x7F
/* 0ACC */ or     $a3, $zero, $zero
/* 0AD0 */ swc1   $f4, 0x10($s0)
/* 0AD4 */ lw     $t2, 0x0($t2)
/* 0AD8 */ sw     $zero, 0x18($sp)
/* 0ADC */ sw     $zero, 0x14($sp)
/* 0AE0 */ sw     $zero, 0x10($sp)
/* 0AE4 */ lw     $t4, 0x0($t2)
/* 0AE8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ mtc1   $zero, $f12
/* 0AF8 */ lw     $gp, 0x28($sp)
.LAFC:
/* 0AFC */ lw     $at, GOT_data($gp)
/* 0B00 */ lwc1   $f6, 0xC($s0)
/* 0B04 */ lwc1   $f10, 0x14($s0)
/* 0B08 */ lwc1   $f8, %lo(data_1C)($at)
/* 0B0C */ lw     $at, GOT_data($gp)
/* 0B10 */ sub.s  $f0, $f6, $f8
/* 0B14 */ lwc1   $f16, %lo(data_20)($at)
/* 0B18 */ c.eq.s $f0, $f12
/* 0B1C */ sub.s  $f2, $f10, $f16
/* 0B20 */ bc1f   .LB38
/* 0B24 */ nop
/* 0B28 */ c.eq.s $f2, $f12
/* 0B2C */ lw     $t8, 0x58($sp)
/* 0B30 */ bc1tl  .LB78
/* 0B34 */ addiu  $t7, $zero, 0x3
.LB38:
/* 0B38 */ mul.s  $f18, $f0, $f0
/* 0B3C */ lw     $t9, GOT_sqrtf($gp)
/* 0B40 */ mul.s  $f4, $f2, $f2
/* 0B44 */ jalr   $t9
/* 0B48 */ add.s  $f12, $f18, $f4
/* 0B4C */ lui    $at, 0x41A0
/* 0B50 */ mtc1   $at, $f6
/* 0B54 */ lw     $gp, 0x28($sp)
/* 0B58 */ lw     $t6, 0x58($sp)
/* 0B5C */ c.lt.s $f0, $f6
/* 0B60 */ nop
/* 0B64 */ bc1f   .LD60
/* 0B68 */ addiu  $t5, $zero, 0x3
/* 0B6C */ b      .LD60
/* 0B70 */ sb     $t5, 0x71($t6)
/* 0B74 */ addiu  $t7, $zero, 0x3
.LB78:
/* 0B78 */ b      .LD60
/* 0B7C */ sb     $t7, 0x71($t8)
.LB80:
/* 0B80 */ addiu  $at, $zero, 0x2
/* 0B84 */ bne    $v1, $at, .LD60
/* 0B88 */ lui    $at, 0x41F0
/* 0B8C */ mtc1   $at, $f8
/* 0B90 */ lui    $at, 0xC372
/* 0B94 */ c.lt.s $f8, $f0
/* 0B98 */ nop
/* 0B9C */ bc1tl  .LBF0
/* 0BA0 */ lwc1   $f4, 0x8($t0)
/* 0BA4 */ mtc1   $at, $f10
/* 0BA8 */ lui    $at, 0xC343
/* 0BAC */ c.lt.s $f0, $f10
/* 0BB0 */ nop
/* 0BB4 */ bc1tl  .LBF0
/* 0BB8 */ lwc1   $f4, 0x8($t0)
/* 0BBC */ mtc1   $at, $f16
/* 0BC0 */ lui    $at, 0x40C0
/* 0BC4 */ c.lt.s $f2, $f16
/* 0BC8 */ nop
/* 0BCC */ bc1tl  .LBF0
/* 0BD0 */ lwc1   $f4, 0x8($t0)
/* 0BD4 */ mtc1   $at, $f18
/* 0BD8 */ nop
/* 0BDC */ c.lt.s $f18, $f2
/* 0BE0 */ nop
/* 0BE4 */ bc1f   .LCE0
/* 0BE8 */ nop
/* 0BEC */ lwc1   $f4, 0x8($t0)
.LBF0:
/* 0BF0 */ addiu  $t1, $zero, 0x2
/* 0BF4 */ lui    $at, 0x42A0
/* 0BF8 */ swc1   $f4, 0xC($s0)
/* 0BFC */ lwc1   $f6, 0x10($t0)
/* 0C00 */ swc1   $f12, 0x24($s0)
/* 0C04 */ swc1   $f12, 0x2C($s0)
/* 0C08 */ swc1   $f6, 0x14($s0)
/* 0C0C */ lw     $t3, 0x58($sp)
/* 0C10 */ mtc1   $at, $f10
/* 0C14 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0C18 */ sb     $t1, 0x71($t3)
/* 0C1C */ lwc1   $f8, 0xC($t0)
/* 0C20 */ or     $a0, $s0, $zero
/* 0C24 */ addiu  $a1, $zero, 0x9A2
/* 0C28 */ sub.s  $f16, $f8, $f10
/* 0C2C */ addiu  $a2, $zero, 0x7F
/* 0C30 */ or     $a3, $zero, $zero
/* 0C34 */ swc1   $f16, 0x10($s0)
/* 0C38 */ lw     $t2, 0x0($t2)
/* 0C3C */ sw     $zero, 0x18($sp)
/* 0C40 */ sw     $zero, 0x14($sp)
/* 0C44 */ sw     $zero, 0x10($sp)
/* 0C48 */ lw     $t4, 0x0($t2)
/* 0C4C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0C50 */ jalr   $t9
/* 0C54 */ nop
/* 0C58 */ lwc1   $f18, 0xC($s0)
/* 0C5C */ lui    $at, 0x3F80
/* 0C60 */ mtc1   $at, $f8
/* 0C64 */ swc1   $f18, 0x44($sp)
/* 0C68 */ lwc1   $f4, 0x10($s0)
/* 0C6C */ lw     $gp, 0x28($sp)
/* 0C70 */ addiu  $v1, $zero, 0x14
/* 0C74 */ swc1   $f4, 0x48($sp)
/* 0C78 */ lwc1   $f6, 0x14($s0)
/* 0C7C */ sh     $zero, 0x3C($sp)
/* 0C80 */ sh     $zero, 0x3A($sp)
/* 0C84 */ sh     $zero, 0x38($sp)
/* 0C88 */ swc1   $f8, 0x40($sp)
/* 0C8C */ swc1   $f6, 0x4C($sp)
.LC90:
/* 0C90 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0C94 */ addiu  $t5, $zero, -0x1
/* 0C98 */ sw     $t5, 0x10($sp)
/* 0C9C */ lw     $t6, 0x0($t6)
/* 0CA0 */ sw     $zero, 0x14($sp)
/* 0CA4 */ sw     $v1, 0x70($sp)
/* 0CA8 */ lw     $t7, 0x0($t6)
/* 0CAC */ lui    $a3, 0x20
/* 0CB0 */ ori    $a3, $a3, 0x1
/* 0CB4 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 0CB8 */ or     $a0, $s0, $zero
/* 0CBC */ addiu  $a1, $zero, 0x5F5
/* 0CC0 */ jalr   $t9
/* 0CC4 */ addiu  $a2, $sp, 0x38
/* 0CC8 */ lw     $v1, 0x70($sp)
/* 0CCC */ mtc1   $zero, $f12
/* 0CD0 */ lw     $gp, 0x28($sp)
/* 0CD4 */ addiu  $v1, $v1, -0x1
/* 0CD8 */ bnez   $v1, .LC90
/* 0CDC */ nop
.LCE0:
/* 0CE0 */ lw     $at, GOT_data($gp)
/* 0CE4 */ lwc1   $f10, 0xC($s0)
/* 0CE8 */ lwc1   $f18, 0x14($s0)
/* 0CEC */ lwc1   $f16, %lo(data_1C)($at)
/* 0CF0 */ lw     $at, GOT_data($gp)
/* 0CF4 */ sub.s  $f0, $f10, $f16
/* 0CF8 */ lwc1   $f4, %lo(data_20)($at)
/* 0CFC */ c.eq.s $f0, $f12
/* 0D00 */ sub.s  $f2, $f18, $f4
/* 0D04 */ bc1f   .LD1C
/* 0D08 */ nop
/* 0D0C */ c.eq.s $f2, $f12
/* 0D10 */ lw     $t2, 0x58($sp)
/* 0D14 */ bc1tl  .LD5C
/* 0D18 */ addiu  $t3, $zero, 0x3
.LD1C:
/* 0D1C */ mul.s  $f6, $f0, $f0
/* 0D20 */ lw     $t9, GOT_sqrtf($gp)
/* 0D24 */ mul.s  $f8, $f2, $f2
/* 0D28 */ jalr   $t9
/* 0D2C */ add.s  $f12, $f6, $f8
/* 0D30 */ lui    $at, 0x41A0
/* 0D34 */ mtc1   $at, $f10
/* 0D38 */ lw     $gp, 0x28($sp)
/* 0D3C */ lw     $t1, 0x58($sp)
/* 0D40 */ c.lt.s $f0, $f10
/* 0D44 */ nop
/* 0D48 */ bc1f   .LD60
/* 0D4C */ addiu  $t8, $zero, 0x3
/* 0D50 */ b      .LD60
/* 0D54 */ sb     $t8, 0x71($t1)
/* 0D58 */ addiu  $t3, $zero, 0x3
.LD5C:
/* 0D5C */ sb     $t3, 0x71($t2)
.LD60:
/* 0D60 */ lw     $ra, 0x2C($sp)
.LD64:
/* 0D64 */ lw     $s0, 0x24($sp)
/* 0D68 */ addiu  $sp, $sp, 0x78
/* 0D6C */ jr     $ra
/* 0D70 */ nop

# export 3
glabel DFP_TargetBlock_print
/* 0D74 */ lui    $gp, 0x0
/* 0D78 */ ori    $gp, $gp, 0x0
/* 0D7C */ nop
/* 0D80 */ addiu  $sp, $sp, -0x28
/* 0D84 */ sw     $ra, 0x24($sp)
/* 0D88 */ sw     $gp, 0x20($sp)
/* 0D8C */ lw     $v0, 0xB8($a0)
/* 0D90 */ lbu    $t6, 0x73($v0)
/* 0D94 */ bnel   $t6, $zero, .LDE0
/* 0D98 */ lw     $ra, 0x24($sp)
/* 0D9C */ lbu    $t7, 0x72($v0)
/* 0DA0 */ beql   $t7, $zero, .LDE0
/* 0DA4 */ lw     $ra, 0x24($sp)
/* 0DA8 */ lbu    $t8, 0x71($v0)
/* 0DAC */ addiu  $at, $zero, 0x4
/* 0DB0 */ beql   $t8, $at, .LDE0
/* 0DB4 */ lw     $ra, 0x24($sp)
/* 0DB8 */ lw     $t9, 0x38($sp)
/* 0DBC */ lui    $at, 0x3F80
/* 0DC0 */ mtc1   $at, $f4
/* 0DC4 */ sw     $t9, 0x10($sp)
/* 0DC8 */ lw     $t9, GOT_objDrawModel($gp)
/* 0DCC */ swc1   $f4, 0x14($sp)
/* 0DD0 */ jalr   $t9
/* 0DD4 */ nop
/* 0DD8 */ lw     $gp, 0x20($sp)
/* 0DDC */ lw     $ra, 0x24($sp)
.LDE0:
/* 0DE0 */ addiu  $sp, $sp, 0x28
/* 0DE4 */ jr     $ra
/* 0DE8 */ nop

# export 4
glabel DFP_TargetBlock_free
/* 0DEC */ lui    $gp, 0x0
/* 0DF0 */ ori    $gp, $gp, 0x0
/* 0DF4 */ nop
/* 0DF8 */ addiu  $sp, $sp, -0x28
/* 0DFC */ sw     $ra, 0x1C($sp)
/* 0E00 */ sw     $gp, 0x18($sp)
/* 0E04 */ sw     $a1, 0x2C($sp)
/* 0E08 */ lw     $v0, 0xB8($a0)
/* 0E0C */ lw     $a1, 0x64($v0)
/* 0E10 */ beql   $a1, $zero, .LE48
/* 0E14 */ lw     $a0, 0x68($v0)
/* 0E18 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0E1C */ sw     $v0, 0x24($sp)
/* 0E20 */ or     $a0, $a1, $zero
/* 0E24 */ lw     $t6, 0x0($t6)
/* 0E28 */ lw     $t7, 0x0($t6)
/* 0E2C */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0E30 */ jalr   $t9
/* 0E34 */ nop
/* 0E38 */ lw     $v0, 0x24($sp)
/* 0E3C */ lw     $gp, 0x18($sp)
/* 0E40 */ sw     $zero, 0x64($v0)
/* 0E44 */ lw     $a0, 0x68($v0)
.LE48:
/* 0E48 */ beql   $a0, $zero, .LE7C
/* 0E4C */ lw     $ra, 0x1C($sp)
/* 0E50 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0E54 */ sw     $v0, 0x24($sp)
/* 0E58 */ lw     $t8, 0x0($t8)
/* 0E5C */ lw     $t0, 0x0($t8)
/* 0E60 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0E64 */ jalr   $t9
/* 0E68 */ nop
/* 0E6C */ lw     $v0, 0x24($sp)
/* 0E70 */ lw     $gp, 0x18($sp)
/* 0E74 */ sw     $zero, 0x68($v0)
/* 0E78 */ lw     $ra, 0x1C($sp)
.LE7C:
/* 0E7C */ addiu  $sp, $sp, 0x28
/* 0E80 */ jr     $ra
/* 0E84 */ nop

# export 5
glabel DFP_TargetBlock_getModelFlags
/* 0E88 */ sw     $a0, 0x0($sp)
/* 0E8C */ or     $v0, $zero, $zero
/* 0E90 */ jr     $ra
/* 0E94 */ nop

# export 6
glabel DFP_TargetBlock_getStateSize
/* 0E98 */ sw     $a0, 0x0($sp)
/* 0E9C */ sw     $a1, 0x4($sp)
/* 0EA0 */ addiu  $v0, $zero, 0x74
/* 0EA4 */ jr     $ra
/* 0EA8 */ nop

# tests each of its corner points against the hit lines and stops the block there
glabel DFP_TargetBlock_checkWalls
/* 0EAC */ lui    $gp, 0x0
/* 0EB0 */ ori    $gp, $gp, 0x0
/* 0EB4 */ nop
/* 0EB8 */ addiu  $sp, $sp, -0xD8
/* 0EBC */ sw     $s6, 0x4C($sp)
/* 0EC0 */ sw     $s2, 0x3C($sp)
/* 0EC4 */ or     $s2, $a0, $zero
/* 0EC8 */ or     $s6, $a1, $zero
/* 0ECC */ sw     $ra, 0x54($sp)
/* 0ED0 */ sw     $gp, 0x50($sp)
/* 0ED4 */ sw     $s5, 0x48($sp)
/* 0ED8 */ sw     $s4, 0x44($sp)
/* 0EDC */ sw     $s3, 0x40($sp)
/* 0EE0 */ sw     $s1, 0x38($sp)
/* 0EE4 */ sw     $s0, 0x34($sp)
/* 0EE8 */ sdc1   $f20, 0x28($sp)
/* 0EEC */ sw     $zero, 0xD0($sp)
/* 0EF0 */ lb     $t6, 0x70($s6)
/* 0EF4 */ or     $s1, $zero, $zero
/* 0EF8 */ or     $s0, $s6, $zero
/* 0EFC */ blez   $t6, .L108C
/* 0F00 */ addiu  $s3, $s2, 0xC
/* 0F04 */ lui    $at, 0x3F00
/* 0F08 */ mtc1   $at, $f20
/* 0F0C */ addiu  $s5, $sp, 0x64
/* 0F10 */ addiu  $s4, $sp, 0xC4
/* 0F14 */ lwc1   $f4, 0x4($s0)
.LF18:
/* 0F18 */ lwc1   $f6, 0xC($s2)
/* 0F1C */ lw     $t9, GOT_hitLinesMove($gp)
/* 0F20 */ mfc1   $a2, $f20
/* 0F24 */ add.s  $f0, $f4, $f6
/* 0F28 */ addiu  $t7, $zero, 0x8
/* 0F2C */ addiu  $t8, $zero, -0x1
/* 0F30 */ or     $a0, $s3, $zero
/* 0F34 */ swc1   $f0, 0xC4($sp)
/* 0F38 */ swc1   $f0, 0xB8($sp)
/* 0F3C */ lwc1   $f10, 0x10($s2)
/* 0F40 */ lwc1   $f8, 0x8($s0)
/* 0F44 */ or     $a1, $s4, $zero
/* 0F48 */ addiu  $a3, $zero, 0x1
/* 0F4C */ add.s  $f0, $f8, $f10
/* 0F50 */ swc1   $f0, 0xC8($sp)
/* 0F54 */ swc1   $f0, 0xBC($sp)
/* 0F58 */ lwc1   $f18, 0x14($s2)
/* 0F5C */ lwc1   $f16, 0xC($s0)
/* 0F60 */ sw     $zero, 0x24($sp)
/* 0F64 */ sw     $zero, 0x20($sp)
/* 0F68 */ add.s  $f0, $f16, $f18
/* 0F6C */ sw     $t8, 0x1C($sp)
/* 0F70 */ sw     $t7, 0x18($sp)
/* 0F74 */ sw     $s2, 0x14($sp)
/* 0F78 */ swc1   $f0, 0xCC($sp)
/* 0F7C */ swc1   $f0, 0xC0($sp)
/* 0F80 */ jalr   $t9
/* 0F84 */ sw     $s5, 0x10($sp)
/* 0F88 */ beqz   $v0, .L1074
/* 0F8C */ lw     $gp, 0x50($sp)
/* 0F90 */ lwc1   $f4, 0xC4($sp)
/* 0F94 */ lwc1   $f6, 0xB8($sp)
/* 0F98 */ lwc1   $f10, 0xCC($sp)
/* 0F9C */ lwc1   $f16, 0xC0($sp)
/* 0FA0 */ sub.s  $f8, $f4, $f6
/* 0FA4 */ addiu  $t9, $zero, 0x1
/* 0FA8 */ sw     $t9, 0xD0($sp)
/* 0FAC */ sub.s  $f18, $f10, $f16
/* 0FB0 */ swc1   $f8, 0xB8($sp)
/* 0FB4 */ mtc1   $zero, $f0
/* 0FB8 */ swc1   $f18, 0xC0($sp)
/* 0FBC */ lwc1   $f4, 0x24($s2)
/* 0FC0 */ c.eq.s $f0, $f4
/* 0FC4 */ nop
/* 0FC8 */ bc1tl  .LFE0
/* 0FCC */ lwc1   $f16, 0x2C($s2)
/* 0FD0 */ lwc1   $f6, 0xC($s2)
/* 0FD4 */ add.s  $f10, $f6, $f8
/* 0FD8 */ swc1   $f10, 0xC($s2)
/* 0FDC */ lwc1   $f16, 0x2C($s2)
.LFE0:
/* 0FE0 */ lwc1   $f4, 0xC0($sp)
/* 0FE4 */ c.eq.s $f0, $f16
/* 0FE8 */ nop
/* 0FEC */ bc1tl  .L1004
/* 0FF0 */ swc1   $f0, 0x24($s2)
/* 0FF4 */ lwc1   $f18, 0x14($s2)
/* 0FF8 */ add.s  $f6, $f18, $f4
/* 0FFC */ swc1   $f6, 0x14($s2)
/* 1000 */ swc1   $f0, 0x24($s2)
.L1004:
/* 1004 */ swc1   $f0, 0x28($s2)
/* 1008 */ swc1   $f0, 0x2C($s2)
/* 100C */ lw     $t0, 0x64($s6)
/* 1010 */ beql   $t0, $zero, .L1090
/* 1014 */ lw     $ra, 0x54($sp)
/* 1018 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 101C */ sw     $zero, 0x10($sp)
/* 1020 */ sw     $zero, 0x14($sp)
/* 1024 */ lw     $t1, 0x0($s0)
/* 1028 */ sw     $zero, 0x18($sp)
/* 102C */ or     $a0, $s2, $zero
/* 1030 */ lw     $t2, 0x0($t1)
/* 1034 */ addiu  $a1, $zero, 0x6B5
/* 1038 */ addiu  $a2, $zero, 0x7F
/* 103C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1040 */ or     $a3, $zero, $zero
/* 1044 */ jalr   $t9
/* 1048 */ nop
/* 104C */ lw     $t3, 0x0($s0)
/* 1050 */ lw     $gp, 0x50($sp)
/* 1054 */ lw     $a0, 0x64($s6)
/* 1058 */ lw     $t4, 0x0($t3)
/* 105C */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 1060 */ jalr   $t9
/* 1064 */ nop
/* 1068 */ lw     $gp, 0x50($sp)
/* 106C */ b      .L108C
/* 1070 */ sw     $zero, 0x64($s6)
.L1074:
/* 1074 */ lb     $t5, 0x70($s6)
/* 1078 */ addiu  $s1, $s1, 0x1
/* 107C */ addiu  $s0, $s0, 0xC
/* 1080 */ slt    $at, $s1, $t5
/* 1084 */ bnel   $at, $zero, .LF18
/* 1088 */ lwc1   $f4, 0x4($s0)
.L108C:
/* 108C */ lw     $ra, 0x54($sp)
.L1090:
/* 1090 */ ldc1   $f20, 0x28($sp)
/* 1094 */ lw     $s0, 0x34($sp)
/* 1098 */ lw     $s1, 0x38($sp)
/* 109C */ lw     $s2, 0x3C($sp)
/* 10A0 */ lw     $s3, 0x40($sp)
/* 10A4 */ lw     $s4, 0x44($sp)
/* 10A8 */ lw     $s5, 0x48($sp)
/* 10AC */ lw     $s6, 0x4C($sp)
/* 10B0 */ jr     $ra
/* 10B4 */ addiu  $sp, $sp, 0xD8
/* 10B8 */ nop
/* 10BC */ nop

dll_rodata
ro_0:
    .asciz "move %f %f\n"
    .balign 4
    .asciz "2was %f %f %f   now %f %f %f\n"
    .balign 4
ro_2C:
    .word 0x3DCCCCCD  # 0.1f
ro_30:
    .word 0xBDCCCCCD  # -0.1f
ro_34:
    .word 0x43828000  # 261f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41200000  # 10f
data_10:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_1C:
    .word 0x00000000  # 0f
data_20:
    .word 0x00000000  # 0f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
