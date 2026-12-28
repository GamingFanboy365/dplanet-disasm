# DLL 789 (id 0x8244): WCTempleDial (objects: WCTempleDial)
# text 0x620, rodata 0x10, data 0x30, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WCTempleDial_ctor
dll_dtor   WCTempleDial_dtor
dll_export WCTempleDial_setup  # 0
dll_export WCTempleDial_control  # 1
dll_export WCTempleDial_update  # 2
dll_export WCTempleDial_print  # 3
dll_export WCTempleDial_free  # 4
dll_export WCTempleDial_getModelFlags  # 5
dll_export WCTempleDial_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import D_8008C958, 0x14
got_import gDLL_amsfx, 0x18
got_import bitTableSet, 0x1C
got_import objDrawModel, 0x20
got_import trackFindBlock, 0x24
got_import trackGetBlockByIndex, 0x28
got_import blockFindShapeByTag, 0x2C
got_import func_8004A2CC, 0x30
dll_gp_relocs
    .word WCTempleDial_setup
    .word WCTempleDial_control
    .word WCTempleDial_print
    .word WCTempleDial_showProgress
dll_data_relocs
dll_got_end

dll_text

glabel WCTempleDial_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCTempleDial_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCTempleDial_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s4, 0x24($sp)
/* 002C */ or     $s4, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s3, 0x20($sp)
/* 003C */ sw     $s2, 0x1C($sp)
/* 0040 */ sw     $s1, 0x18($sp)
/* 0044 */ sw     $s0, 0x14($sp)
/* 0048 */ sw     $a2, 0x38($sp)
/* 004C */ lb     $t6, 0x18($a1)
/* 0050 */ lw     $t9, 0x50($s4)
/* 0054 */ lw     $s2, 0xB8($s4)
/* 0058 */ sll    $t7, $t6, 8
/* 005C */ sh     $t7, 0x0($s4)
/* 0060 */ lb     $t8, 0x19($a1)
/* 0064 */ or     $s0, $zero, $zero
/* 0068 */ or     $s1, $zero, $zero
/* 006C */ sb     $t8, 0xAD($s4)
/* 0070 */ lb     $v0, 0xAD($s4)
/* 0074 */ lb     $t0, 0x5D($t9)
/* 0078 */ addiu  $s3, $zero, 0x3
/* 007C */ slt    $at, $v0, $t0
/* 0080 */ bnez   $at, .L90
/* 0084 */ nop
/* 0088 */ sb     $zero, 0xAD($s4)
/* 008C */ lb     $v0, 0xAD($s4)
.L90:
/* 0090 */ bnez   $v0, .LB4
/* 0094 */ nop
/* 0098 */ lw     $t1, GOT_data($gp)
/* 009C */ lw     $t2, GOT_data($gp)
/* 00A0 */ addiu  $t1, $t1, %lo(data_0)
/* 00A4 */ addiu  $t2, $t2, %lo(data_10)
/* 00A8 */ sw     $t1, 0x10($s2)
/* 00AC */ b      .LCC
/* 00B0 */ sw     $t2, 0xC($s2)
.LB4:
/* 00B4 */ lw     $t3, GOT_data($gp)
/* 00B8 */ lw     $t4, GOT_data($gp)
/* 00BC */ addiu  $t3, $t3, %lo(data_8)
/* 00C0 */ addiu  $t4, $t4, %lo(data_1C)
/* 00C4 */ sw     $t3, 0x10($s2)
/* 00C8 */ sw     $t4, 0xC($s2)
.LCC:
/* 00CC */ sw     $a1, 0x34($sp)
.LD0:
/* 00D0 */ lw     $t5, 0x10($s2)
/* 00D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00D8 */ addu   $t6, $t5, $s1
/* 00DC */ jalr   $t9
/* 00E0 */ lh     $a0, 0x0($t6)
/* 00E4 */ beqz   $v0, .L100
/* 00E8 */ lw     $gp, 0x28($sp)
/* 00EC */ lbu    $t7, 0x8($s2)
/* 00F0 */ addiu  $t8, $zero, 0x1
/* 00F4 */ sllv   $t9, $t8, $s0
/* 00F8 */ or     $t0, $t7, $t9
/* 00FC */ sb     $t0, 0x8($s2)
.L100:
/* 0100 */ addiu  $s0, $s0, 0x1
/* 0104 */ bne    $s0, $s3, .LD0
/* 0108 */ addiu  $s1, $s1, 0x2
/* 010C */ lw     $t9, GOT_bitTableGet($gp)
/* 0110 */ lw     $t1, 0x34($sp)
/* 0114 */ jalr   $t9
/* 0118 */ lh     $a0, 0x1E($t1)
/* 011C */ beqz   $v0, .L138
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ lbu    $t3, 0x9($s2)
/* 0128 */ addiu  $t2, $zero, 0x7
/* 012C */ sb     $t2, 0x8($s2)
/* 0130 */ ori    $t4, $t3, 0x1
/* 0134 */ sb     $t4, 0x9($s2)
.L138:
/* 0138 */ lbu    $v0, 0x8($s2)
/* 013C */ or     $a0, $s4, $zero
/* 0140 */ andi   $t5, $v0, 0x2
/* 0144 */ beqz   $t5, .L15C
/* 0148 */ andi   $t8, $v0, 0x1
/* 014C */ lw     $t6, 0xC($s2)
/* 0150 */ lwc1   $f4, 0x8($t6)
/* 0154 */ b      .L180
/* 0158 */ swc1   $f4, 0x0($s2)
.L15C:
/* 015C */ beql   $t8, $zero, .L178
/* 0160 */ lw     $t9, 0xC($s2)
/* 0164 */ lw     $t7, 0xC($s2)
/* 0168 */ lwc1   $f6, 0x4($t7)
/* 016C */ b      .L180
/* 0170 */ swc1   $f6, 0x0($s2)
/* 0174 */ lw     $t9, 0xC($s2)
.L178:
/* 0178 */ lwc1   $f8, 0x0($t9)
/* 017C */ swc1   $f8, 0x0($s2)
.L180:
/* 0180 */ lw     $t9, GOT_text($gp)
/* 0184 */ lwc1   $f10, 0x0($s2)
/* 0188 */ lbu    $a1, 0x8($s2)
/* 018C */ addiu  $t9, $t9, %lo(WCTempleDial_showProgress)
/* 0190 */ jalr   $t9
/* 0194 */ swc1   $f10, 0x4($s2)
/* 0198 */ lw     $gp, 0x28($sp)
/* 019C */ lw     $ra, 0x2C($sp)
/* 01A0 */ lw     $s0, 0x14($sp)
/* 01A4 */ lw     $s1, 0x18($sp)
/* 01A8 */ lw     $s2, 0x1C($sp)
/* 01AC */ lw     $s3, 0x20($sp)
/* 01B0 */ lw     $s4, 0x24($sp)
/* 01B4 */ jr     $ra
/* 01B8 */ addiu  $sp, $sp, 0x30

# export 1
glabel WCTempleDial_control
/* 01BC */ lui    $gp, 0x0
/* 01C0 */ ori    $gp, $gp, 0x0
/* 01C4 */ nop
/* 01C8 */ addiu  $sp, $sp, -0x60
/* 01CC */ sw     $s3, 0x34($sp)
/* 01D0 */ or     $s3, $a0, $zero
/* 01D4 */ sw     $ra, 0x44($sp)
/* 01D8 */ sw     $gp, 0x40($sp)
/* 01DC */ sw     $s5, 0x3C($sp)
/* 01E0 */ sw     $s4, 0x38($sp)
/* 01E4 */ sw     $s2, 0x30($sp)
/* 01E8 */ sw     $s1, 0x2C($sp)
/* 01EC */ sw     $s0, 0x28($sp)
/* 01F0 */ lw     $t6, 0x4C($s3)
/* 01F4 */ lw     $s1, 0xB8($s3)
/* 01F8 */ sw     $t6, 0x4C($sp)
/* 01FC */ lbu    $t7, 0x9($s1)
/* 0200 */ andi   $t8, $t7, 0x1
/* 0204 */ beql   $t8, $zero, .L230
/* 0208 */ lwc1   $f0, 0x0($s1)
/* 020C */ lw     $t9, GOT_text($gp)
/* 0210 */ or     $a0, $s3, $zero
/* 0214 */ lbu    $a1, 0x8($s1)
/* 0218 */ addiu  $t9, $t9, %lo(WCTempleDial_showProgress)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ b      .L440
/* 0228 */ lw     $gp, 0x40($sp)
/* 022C */ lwc1   $f0, 0x0($s1)
.L230:
/* 0230 */ lwc1   $f4, 0x4($s1)
/* 0234 */ lw     $at, GOT_ro($gp)
/* 0238 */ lw     $v0, GOT_D_8008C958($gp)
/* 023C */ sub.s  $f6, $f4, $f0
/* 0240 */ lwc1   $f8, %lo(ro_0)($at)
/* 0244 */ lwc1   $f16, 0x0($v0)
/* 0248 */ or     $s0, $zero, $zero
/* 024C */ mul.s  $f10, $f6, $f8
/* 0250 */ lw     $s5, GOT_gDLL_amsfx($gp)
/* 0254 */ addiu  $s4, $zero, 0x1
/* 0258 */ mul.s  $f18, $f10, $f16
/* 025C */ add.s  $f4, $f0, $f18
/* 0260 */ swc1   $f4, 0x0($s1)
/* 0264 */ lh     $t9, 0x4($s3)
/* 0268 */ lwc1   $f8, 0x0($s1)
/* 026C */ lwc1   $f6, 0x0($v0)
/* 0270 */ mtc1   $t9, $f16
/* 0274 */ mul.s  $f10, $f6, $f8
/* 0278 */ cvt.s.w $f18, $f16
/* 027C */ add.s  $f4, $f18, $f10
/* 0280 */ trunc.w.s $f6, $f4
/* 0284 */ mfc1   $t1, $f6
/* 0288 */ nop
/* 028C */ sh     $t1, 0x4($s3)
/* 0290 */ lbu    $a1, 0x8($s1)
.L294:
/* 0294 */ addiu  $t2, $zero, 0x1
/* 0298 */ sllv   $s2, $t2, $s0
/* 029C */ and    $t3, $a1, $s2
/* 02A0 */ bnel   $t3, $zero, .L3E8
/* 02A4 */ addiu  $s0, $s0, 0x1
/* 02A8 */ lw     $t4, 0x10($s1)
/* 02AC */ lw     $t9, GOT_bitTableGet($gp)
/* 02B0 */ sll    $t5, $s0, 1
/* 02B4 */ addu   $t6, $t4, $t5
/* 02B8 */ jalr   $t9
/* 02BC */ lh     $a0, 0x0($t6)
/* 02C0 */ beqz   $v0, .L3E4
/* 02C4 */ lw     $gp, 0x40($sp)
/* 02C8 */ or     $a0, $zero, $zero
/* 02CC */ blez   $s0, .L2FC
/* 02D0 */ or     $v0, $zero, $zero
/* 02D4 */ lbu    $v1, 0x8($s1)
/* 02D8 */ addiu  $t7, $zero, 0x1
.L2DC:
/* 02DC */ sllv   $t8, $t7, $v0
/* 02E0 */ and    $t9, $v1, $t8
/* 02E4 */ bnez   $t9, .L2F4
/* 02E8 */ addiu  $v0, $v0, 0x1
/* 02EC */ b      .L2FC
/* 02F0 */ or     $a0, $s4, $zero
.L2F4:
/* 02F4 */ bnel   $v0, $s0, .L2DC
/* 02F8 */ addiu  $t7, $zero, 0x1
.L2FC:
/* 02FC */ beql   $a0, $zero, .L380
/* 0300 */ lw     $t5, 0x0($s5)
/* 0304 */ or     $s0, $zero, $zero
/* 0308 */ addiu  $s2, $zero, 0x6
.L30C:
/* 030C */ lw     $t0, 0x10($s1)
/* 0310 */ lw     $t9, GOT_bitTableSet($gp)
/* 0314 */ or     $a1, $zero, $zero
/* 0318 */ addu   $t1, $t0, $s0
/* 031C */ jalr   $t9
/* 0320 */ lh     $a0, 0x0($t1)
/* 0324 */ addiu  $s0, $s0, 0x2
/* 0328 */ bne    $s0, $s2, .L30C
/* 032C */ lw     $gp, 0x40($sp)
/* 0330 */ lw     $t2, 0x0($s5)
/* 0334 */ sw     $zero, 0x10($sp)
/* 0338 */ sw     $zero, 0x14($sp)
/* 033C */ sw     $zero, 0x18($sp)
/* 0340 */ lw     $t3, 0x0($t2)
/* 0344 */ or     $a0, $s3, $zero
/* 0348 */ addiu  $a1, $zero, 0x912
/* 034C */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0350 */ addiu  $a2, $zero, 0x7F
/* 0354 */ or     $a3, $zero, $zero
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $t4, 0xC($s1)
/* 0364 */ lw     $gp, 0x40($sp)
/* 0368 */ sb     $zero, 0x8($s1)
/* 036C */ lwc1   $f8, 0x0($t4)
/* 0370 */ andi   $a1, $zero, 0xFF
/* 0374 */ b      .L3F4
/* 0378 */ swc1   $f8, 0x4($s1)
/* 037C */ lw     $t5, 0x0($s5)
.L380:
/* 0380 */ sw     $zero, 0x10($sp)
/* 0384 */ sw     $zero, 0x14($sp)
/* 0388 */ sw     $zero, 0x18($sp)
/* 038C */ lw     $t6, 0x0($t5)
/* 0390 */ or     $a0, $s3, $zero
/* 0394 */ addiu  $a1, $zero, 0x798
/* 0398 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 039C */ addiu  $a2, $zero, 0x7F
/* 03A0 */ or     $a3, $zero, $zero
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lbu    $t7, 0x8($s1)
/* 03B0 */ lw     $gp, 0x40($sp)
/* 03B4 */ or     $t8, $t7, $s2
/* 03B8 */ bnez   $s0, .L3D0
/* 03BC */ sb     $t8, 0x8($s1)
/* 03C0 */ lw     $t0, 0xC($s1)
/* 03C4 */ lwc1   $f16, 0x4($t0)
/* 03C8 */ b      .L3E4
/* 03CC */ swc1   $f16, 0x4($s1)
.L3D0:
/* 03D0 */ bnel   $s0, $s4, .L3E8
/* 03D4 */ addiu  $s0, $s0, 0x1
/* 03D8 */ lw     $t1, 0xC($s1)
/* 03DC */ lwc1   $f18, 0x8($t1)
/* 03E0 */ swc1   $f18, 0x4($s1)
.L3E4:
/* 03E4 */ addiu  $s0, $s0, 0x1
.L3E8:
/* 03E8 */ slti   $at, $s0, 0x3
/* 03EC */ bnez   $at, .L294
/* 03F0 */ lbu    $a1, 0x8($s1)
.L3F4:
/* 03F4 */ lw     $t9, GOT_text($gp)
/* 03F8 */ or     $a0, $s3, $zero
/* 03FC */ addiu  $t9, $t9, %lo(WCTempleDial_showProgress)
/* 0400 */ jalr   $t9
/* 0404 */ nop
/* 0408 */ lbu    $t2, 0x8($s1)
/* 040C */ addiu  $at, $zero, 0x7
/* 0410 */ lw     $gp, 0x40($sp)
/* 0414 */ bnel   $t2, $at, .L444
/* 0418 */ lw     $ra, 0x44($sp)
/* 041C */ lw     $t9, GOT_bitTableSet($gp)
/* 0420 */ lw     $t3, 0x4C($sp)
/* 0424 */ addiu  $a1, $zero, 0x1
/* 0428 */ jalr   $t9
/* 042C */ lh     $a0, 0x1E($t3)
/* 0430 */ lbu    $t4, 0x9($s1)
/* 0434 */ lw     $gp, 0x40($sp)
/* 0438 */ ori    $t5, $t4, 0x1
/* 043C */ sb     $t5, 0x9($s1)
.L440:
/* 0440 */ lw     $ra, 0x44($sp)
.L444:
/* 0444 */ lw     $s0, 0x28($sp)
/* 0448 */ lw     $s1, 0x2C($sp)
/* 044C */ lw     $s2, 0x30($sp)
/* 0450 */ lw     $s3, 0x34($sp)
/* 0454 */ lw     $s4, 0x38($sp)
/* 0458 */ lw     $s5, 0x3C($sp)
/* 045C */ jr     $ra
/* 0460 */ addiu  $sp, $sp, 0x60

# export 2
glabel WCTempleDial_update
/* 0464 */ sw     $a0, 0x0($sp)
/* 0468 */ jr     $ra
/* 046C */ nop

# export 3
glabel WCTempleDial_print
/* 0470 */ lui    $gp, 0x0
/* 0474 */ ori    $gp, $gp, 0x0
/* 0478 */ nop
/* 047C */ addiu  $sp, $sp, -0x28
/* 0480 */ sw     $ra, 0x24($sp)
/* 0484 */ sw     $gp, 0x20($sp)
/* 0488 */ lb     $t6, 0x3F($sp)
/* 048C */ lw     $t7, 0x38($sp)
/* 0490 */ lui    $at, 0x3F80
/* 0494 */ beql   $t6, $zero, .L4B8
/* 0498 */ lw     $ra, 0x24($sp)
/* 049C */ lw     $t9, GOT_objDrawModel($gp)
/* 04A0 */ mtc1   $at, $f18
/* 04A4 */ sw     $t7, 0x10($sp)
/* 04A8 */ jalr   $t9
/* 04AC */ swc1   $f18, 0x14($sp)
/* 04B0 */ lw     $gp, 0x20($sp)
/* 04B4 */ lw     $ra, 0x24($sp)
.L4B8:
/* 04B8 */ addiu  $sp, $sp, 0x28
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 4
glabel WCTempleDial_free
/* 04C4 */ sw     $a0, 0x0($sp)
/* 04C8 */ sw     $a1, 0x4($sp)
/* 04CC */ jr     $ra
/* 04D0 */ nop

# export 5
glabel WCTempleDial_getModelFlags
/* 04D4 */ lw     $v0, 0x4C($a0)
/* 04D8 */ lw     $t6, 0x50($a0)
/* 04DC */ lb     $v1, 0x19($v0)
/* 04E0 */ lb     $t7, 0x5D($t6)
/* 04E4 */ slt    $at, $v1, $t7
/* 04E8 */ bnel   $at, $zero, .L4F8
/* 04EC */ sll    $v0, $v1, 11
/* 04F0 */ or     $v1, $zero, $zero
/* 04F4 */ sll    $v0, $v1, 11
.L4F8:
/* 04F8 */ ori    $t8, $v0, 0x400
/* 04FC */ or     $v0, $t8, $zero
/* 0500 */ jr     $ra
/* 0504 */ nop

# export 6
glabel WCTempleDial_getStateSize
/* 0508 */ sw     $a0, 0x0($sp)
/* 050C */ sw     $a1, 0x4($sp)
/* 0510 */ addiu  $v0, $zero, 0x14
/* 0514 */ jr     $ra
/* 0518 */ nop

# lights the three lamps in the map block by the mask of right moves
glabel WCTempleDial_showProgress
/* 051C */ lui    $gp, 0x0
/* 0520 */ ori    $gp, $gp, 0x0
/* 0524 */ nop
/* 0528 */ addiu  $sp, $sp, -0x38
/* 052C */ sw     $s5, 0x2C($sp)
/* 0530 */ andi   $s5, $a1, 0xFF
/* 0534 */ sw     $ra, 0x34($sp)
/* 0538 */ sw     $gp, 0x30($sp)
/* 053C */ sw     $s4, 0x28($sp)
/* 0540 */ sw     $s3, 0x24($sp)
/* 0544 */ sw     $s2, 0x20($sp)
/* 0548 */ sw     $s1, 0x1C($sp)
/* 054C */ sw     $s0, 0x18($sp)
/* 0550 */ sw     $a1, 0x3C($sp)
/* 0554 */ lw     $t9, GOT_trackFindBlock($gp)
/* 0558 */ lwc1   $f12, 0xC($a0)
/* 055C */ lwc1   $f14, 0x10($a0)
/* 0560 */ jalr   $t9
/* 0564 */ lw     $a2, 0x14($a0)
/* 0568 */ lw     $gp, 0x30($sp)
/* 056C */ or     $a0, $v0, $zero
/* 0570 */ lw     $t9, GOT_trackGetBlockByIndex($gp)
/* 0574 */ jalr   $t9
/* 0578 */ nop
/* 057C */ lw     $gp, 0x30($sp)
/* 0580 */ beqz   $v0, .L5F4
/* 0584 */ or     $s2, $v0, $zero
/* 0588 */ addiu  $s0, $zero, 0x1
/* 058C */ addiu  $s4, $zero, 0x4
/* 0590 */ addiu  $s3, $zero, 0x100
.L594:
/* 0594 */ lw     $t9, GOT_blockFindShapeByTag($gp)
/* 0598 */ or     $a0, $s2, $zero
/* 059C */ or     $a1, $s0, $zero
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ beqz   $v0, .L5E8
/* 05AC */ lw     $gp, 0x30($sp)
/* 05B0 */ lw     $t9, GOT_func_8004A2CC($gp)
/* 05B4 */ lh     $a0, 0x0($v0)
/* 05B8 */ or     $s1, $s5, $zero
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ addiu  $t6, $s0, 0x1F
/* 05C8 */ addiu  $t7, $zero, 0x1
/* 05CC */ sllv   $t8, $t7, $t6
/* 05D0 */ and    $t9, $s1, $t8
/* 05D4 */ beqz   $t9, .L5E4
/* 05D8 */ lw     $gp, 0x30($sp)
/* 05DC */ b      .L5E8
/* 05E0 */ sw     $s3, 0x4($v0)
.L5E4:
/* 05E4 */ sw     $zero, 0x4($v0)
.L5E8:
/* 05E8 */ addiu  $s0, $s0, 0x1
/* 05EC */ bne    $s0, $s4, .L594
/* 05F0 */ nop
.L5F4:
/* 05F4 */ lw     $ra, 0x34($sp)
/* 05F8 */ lw     $s0, 0x18($sp)
/* 05FC */ lw     $s1, 0x1C($sp)
/* 0600 */ lw     $s2, 0x20($sp)
/* 0604 */ lw     $s3, 0x24($sp)
/* 0608 */ lw     $s4, 0x28($sp)
/* 060C */ lw     $s5, 0x2C($sp)
/* 0610 */ jr     $ra
/* 0614 */ addiu  $sp, $sp, 0x38
/* 0618 */ nop
/* 061C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x02F802D1
    .word 0x02D20000
data_8:
    .word 0x020302EC
    .word 0x02EF0000
data_10:
    .word 0x42000000  # 32f
    .word 0x42800000  # 64f
    .word 0x43000000  # 128f
data_1C:
    .word 0xC2000000  # -32f
    .word 0xC2800000  # -64f
    .word 0xC3000000  # -128f
    .word 0x00000000
    .word 0x00000000
