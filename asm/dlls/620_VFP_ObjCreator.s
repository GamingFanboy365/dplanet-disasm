# DLL 620 (id 0x819B): VFP_ObjCreator (objects: VFP_ObjCreator)
# text 0x710, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   VFP_ObjCreator_ctor
dll_dtor   VFP_ObjCreator_dtor
dll_export VFP_ObjCreator_setup  # 0
dll_export VFP_ObjCreator_control  # 1
dll_export VFP_ObjCreator_update  # 2
dll_export VFP_ObjCreator_print  # 3
dll_export VFP_ObjCreator_free  # 4
dll_export VFP_ObjCreator_getModelFlags  # 5
dll_export VFP_ObjCreator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C958, 0x14
got_import func_800233F4, 0x18
got_import func_800155C4, 0x1C
got_import func_800213EC, 0x20
got_import D_8008C9C4, 0x24
got_import func_80015DAC, 0x28
got_import D_8008C9A4, 0x2C
dll_gp_relocs
    .word VFP_ObjCreator_control
dll_data_relocs
dll_got_end

dll_text

glabel VFP_ObjCreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel VFP_ObjCreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel VFP_ObjCreator_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x1E($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ sll    $t7, $t6, 8
/* 0028 */ sh     $t7, 0x0($a0)
/* 002C */ lh     $t8, 0x18($a1)
/* 0030 */ sh     $t8, 0x0($v0)
/* 0034 */ lh     $t9, 0x1C($a1)
/* 0038 */ sh     $t9, 0x2($v0)
/* 003C */ lh     $t0, 0x2($v0)
/* 0040 */ sh     $t0, 0x4($v0)
/* 0044 */ lb     $t1, 0x1F($a1)
/* 0048 */ sh     $t1, 0x6($v0)
/* 004C */ lbu    $t2, 0x20($a1)
/* 0050 */ sh     $t2, 0x8($v0)
/* 0054 */ lhu    $t3, 0xB0($a0)
/* 0058 */ ori    $t4, $t3, 0x2000
/* 005C */ sh     $t4, 0xB0($a0)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 1
glabel VFP_ObjCreator_control
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x78
/* 0078 */ sw     $s2, 0x2C($sp)
/* 007C */ or     $s2, $a0, $zero
/* 0080 */ sw     $ra, 0x34($sp)
/* 0084 */ sw     $gp, 0x30($sp)
/* 0088 */ sw     $s1, 0x28($sp)
/* 008C */ sw     $s0, 0x24($sp)
/* 0090 */ lw     $s1, 0x4C($s2)
/* 0094 */ lw     $s0, 0xB8($s2)
/* 0098 */ addiu  $at, $zero, 0x1
/* 009C */ lh     $v0, 0x1A($s1)
/* 00A0 */ beqz   $v0, .L30C
/* 00A4 */ nop
/* 00A8 */ beq    $v0, $at, .LC0
/* 00AC */ addiu  $at, $zero, 0x6
/* 00B0 */ beq    $v0, $at, .L4B4
/* 00B4 */ nop
/* 00B8 */ b      .L69C
/* 00BC */ lw     $ra, 0x34($sp)
.LC0:
/* 00C0 */ lw     $t9, GOT_func_800147EC($gp)
/* 00C4 */ lh     $a0, 0x0($s0)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ bnez   $v0, .LE8
/* 00D4 */ lw     $gp, 0x30($sp)
/* 00D8 */ lh     $t6, 0x0($s0)
/* 00DC */ addiu  $at, $zero, -0x1
/* 00E0 */ bnel   $t6, $at, .L69C
/* 00E4 */ lw     $ra, 0x34($sp)
.LE8:
/* 00E8 */ lw     $at, GOT_D_8008C958($gp)
/* 00EC */ lh     $t7, 0x4($s0)
/* 00F0 */ lwc1   $f4, 0x0($at)
/* 00F4 */ trunc.w.s $f6, $f4
/* 00F8 */ mfc1   $t9, $f6
/* 00FC */ nop
/* 0100 */ subu   $t2, $t7, $t9
/* 0104 */ sh     $t2, 0x4($s0)
/* 0108 */ lh     $t3, 0x4($s0)
/* 010C */ bgtzl  $t3, .L69C
/* 0110 */ lw     $ra, 0x34($sp)
/* 0114 */ lh     $t4, 0x2($s0)
/* 0118 */ addiu  $a0, $zero, 0x28
/* 011C */ addiu  $a1, $zero, 0x263
/* 0120 */ sh     $t4, 0x4($s0)
/* 0124 */ lw     $t9, GOT_func_800233F4($gp)
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x30($sp)
/* 0134 */ addiu  $v1, $zero, 0xFF
/* 0138 */ addiu  $t5, $zero, 0x2
/* 013C */ addiu  $t6, $zero, 0x1
/* 0140 */ sb     $v1, 0x6($v0)
/* 0144 */ sb     $v1, 0x7($v0)
/* 0148 */ sb     $t5, 0x4($v0)
/* 014C */ sb     $t6, 0x5($v0)
/* 0150 */ lw     $t9, GOT_func_800155C4($gp)
/* 0154 */ lh     $a1, 0x8($s0)
/* 0158 */ or     $s1, $v0, $zero
/* 015C */ jalr   $t9
/* 0160 */ negu   $a0, $a1
/* 0164 */ mtc1   $v0, $f8
/* 0168 */ lwc1   $f16, 0xC($s2)
/* 016C */ lw     $gp, 0x30($sp)
/* 0170 */ cvt.s.w $f10, $f8
/* 0174 */ add.s  $f18, $f10, $f16
/* 0178 */ swc1   $f18, 0x8($s1)
/* 017C */ lwc1   $f4, 0x10($s2)
/* 0180 */ swc1   $f4, 0xC($s1)
/* 0184 */ lw     $t9, GOT_func_800155C4($gp)
/* 0188 */ lh     $a1, 0x8($s0)
/* 018C */ jalr   $t9
/* 0190 */ negu   $a0, $a1
/* 0194 */ mtc1   $v0, $f6
/* 0198 */ lwc1   $f10, 0x14($s2)
/* 019C */ lw     $gp, 0x30($sp)
/* 01A0 */ cvt.s.w $f8, $f6
/* 01A4 */ addiu  $t8, $zero, 0x50
/* 01A8 */ sh     $t8, 0x20($s1)
/* 01AC */ or     $a0, $zero, $zero
/* 01B0 */ addiu  $a1, $zero, 0x2
/* 01B4 */ add.s  $f16, $f8, $f10
/* 01B8 */ swc1   $f16, 0x10($s1)
/* 01BC */ lw     $t9, GOT_func_800155C4($gp)
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x30($sp)
/* 01CC */ addiu  $t9, $v0, 0x16A
/* 01D0 */ addiu  $t0, $zero, -0x1
/* 01D4 */ sh     $t9, 0x1E($s1)
/* 01D8 */ sh     $t0, 0x22($s1)
/* 01DC */ lw     $t9, GOT_func_800155C4($gp)
/* 01E0 */ addiu  $a0, $zero, -0x1F4
/* 01E4 */ addiu  $a1, $zero, 0x1F4
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x30($sp)
/* 01F4 */ addiu  $t7, $v0, 0x5DC
/* 01F8 */ sh     $t7, 0x18($s1)
/* 01FC */ lw     $t9, GOT_func_800155C4($gp)
/* 0200 */ addiu  $a0, $zero, -0x1F4
/* 0204 */ addiu  $a1, $zero, 0x1F4
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x30($sp)
/* 0214 */ addiu  $t1, $v0, 0x5DC
/* 0218 */ sh     $t1, 0x1A($s1)
/* 021C */ lw     $t9, GOT_func_800155C4($gp)
/* 0220 */ addiu  $a0, $zero, -0x1F4
/* 0224 */ addiu  $a1, $zero, 0x1F4
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x30($sp)
/* 0234 */ addiu  $t2, $v0, 0x5DC
/* 0238 */ sh     $t2, 0x1C($s1)
/* 023C */ sb     $zero, 0x24($s1)
/* 0240 */ lw     $t9, GOT_func_800213EC($gp)
/* 0244 */ lw     $t3, 0x30($s2)
/* 0248 */ lb     $a2, 0xAC($s2)
/* 024C */ or     $a0, $s1, $zero
/* 0250 */ addiu  $a1, $zero, 0x5
/* 0254 */ addiu  $a3, $zero, -0x1
/* 0258 */ jalr   $t9
/* 025C */ sw     $t3, 0x10($sp)
/* 0260 */ lw     $gp, 0x30($sp)
/* 0264 */ beqz   $v0, .L698
/* 0268 */ or     $s1, $v0, $zero
/* 026C */ lw     $t9, GOT_func_800155C4($gp)
/* 0270 */ or     $a0, $zero, $zero
/* 0274 */ addiu  $a1, $zero, 0xA
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $gp, 0x30($sp)
/* 0284 */ mtc1   $v0, $f18
/* 0288 */ addiu  $a0, $zero, -0xA
/* 028C */ lw     $at, GOT_ro($gp)
/* 0290 */ cvt.s.w $f4, $f18
/* 0294 */ addiu  $a1, $zero, 0xA
/* 0298 */ lwc1   $f6, %lo(ro_0)($at)
/* 029C */ lw     $at, GOT_ro($gp)
/* 02A0 */ mul.s  $f8, $f4, $f6
/* 02A4 */ lwc1   $f10, %lo(ro_4)($at)
/* 02A8 */ add.s  $f16, $f8, $f10
/* 02AC */ swc1   $f16, 0x28($s1)
/* 02B0 */ lw     $t9, GOT_func_800155C4($gp)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x30($sp)
/* 02C0 */ mtc1   $v0, $f18
/* 02C4 */ addiu  $a0, $zero, -0xA
/* 02C8 */ lw     $at, GOT_ro($gp)
/* 02CC */ cvt.s.w $f4, $f18
/* 02D0 */ addiu  $a1, $zero, 0xA
/* 02D4 */ lwc1   $f6, %lo(ro_8)($at)
/* 02D8 */ mul.s  $f8, $f4, $f6
/* 02DC */ swc1   $f8, 0x24($s1)
/* 02E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $gp, 0x30($sp)
/* 02F0 */ mtc1   $v0, $f10
/* 02F4 */ lw     $at, GOT_ro($gp)
/* 02F8 */ cvt.s.w $f16, $f10
/* 02FC */ lwc1   $f18, %lo(ro_C)($at)
/* 0300 */ mul.s  $f4, $f16, $f18
/* 0304 */ b      .L698
/* 0308 */ swc1   $f4, 0x2C($s1)
.L30C:
/* 030C */ lw     $at, GOT_D_8008C958($gp)
/* 0310 */ lh     $t4, 0x4($s0)
/* 0314 */ lwc1   $f6, 0x0($at)
/* 0318 */ trunc.w.s $f8, $f6
/* 031C */ mfc1   $t6, $f8
/* 0320 */ nop
/* 0324 */ sll    $t8, $t6, 16
/* 0328 */ sra    $t9, $t8, 16
/* 032C */ subu   $t0, $t4, $t9
/* 0330 */ sh     $t0, 0x4($s0)
/* 0334 */ lh     $t7, 0x4($s0)
/* 0338 */ bgtzl  $t7, .L69C
/* 033C */ lw     $ra, 0x34($sp)
/* 0340 */ lh     $t1, 0x2($s0)
/* 0344 */ addiu  $a0, $zero, 0x18
/* 0348 */ addiu  $a1, $zero, 0x3A0
/* 034C */ sh     $t1, 0x4($s0)
/* 0350 */ lw     $t9, GOT_func_800233F4($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x30($sp)
/* 0360 */ or     $s0, $v0, $zero
/* 0364 */ addiu  $a0, $zero, -0x96
/* 0368 */ lw     $t9, GOT_func_800155C4($gp)
/* 036C */ addiu  $a1, $zero, 0x96
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ mtc1   $v0, $f10
/* 037C */ lwc1   $f18, 0xC($s2)
/* 0380 */ lw     $gp, 0x30($sp)
/* 0384 */ cvt.s.w $f16, $f10
/* 0388 */ addiu  $a0, $zero, -0x96
/* 038C */ addiu  $a1, $zero, 0x96
/* 0390 */ add.s  $f4, $f16, $f18
/* 0394 */ swc1   $f4, 0x8($s0)
/* 0398 */ lwc1   $f6, 0x10($s2)
/* 039C */ swc1   $f6, 0xC($s0)
/* 03A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ mtc1   $v0, $f8
/* 03B0 */ lwc1   $f16, 0x14($s2)
/* 03B4 */ lw     $gp, 0x30($sp)
/* 03B8 */ cvt.s.w $f10, $f8
/* 03BC */ addiu  $v1, $zero, 0xFF
/* 03C0 */ addiu  $t2, $zero, 0x2
/* 03C4 */ addiu  $t3, $zero, 0x1
/* 03C8 */ sb     $t2, 0x4($s0)
/* 03CC */ sb     $t3, 0x5($s0)
/* 03D0 */ add.s  $f18, $f10, $f16
/* 03D4 */ sb     $v1, 0x6($s0)
/* 03D8 */ sb     $v1, 0x7($s0)
/* 03DC */ or     $a0, $s0, $zero
/* 03E0 */ swc1   $f18, 0x10($s0)
/* 03E4 */ lw     $t9, GOT_func_800213EC($gp)
/* 03E8 */ lb     $a2, 0xAC($s2)
/* 03EC */ sw     $zero, 0x10($sp)
/* 03F0 */ addiu  $a1, $zero, 0x5
/* 03F4 */ jalr   $t9
/* 03F8 */ addiu  $a3, $zero, -0x1
/* 03FC */ mtc1   $zero, $f0
/* 0400 */ lw     $gp, 0x30($sp)
/* 0404 */ lui    $at, 0x3F80
/* 0408 */ swc1   $f0, 0x28($v0)
/* 040C */ swc1   $f0, 0x24($v0)
/* 0410 */ swc1   $f0, 0x2C($v0)
/* 0414 */ lwc1   $f4, 0x10($s2)
/* 0418 */ mtc1   $at, $f2
/* 041C */ addiu  $v1, $zero, 0x5
/* 0420 */ trunc.w.s $f6, $f4
/* 0424 */ mfc1   $t6, $f6
/* 0428 */ nop
/* 042C */ sw     $t6, 0xDC($v0)
/* 0430 */ sh     $zero, 0x44($sp)
/* 0434 */ sh     $zero, 0x46($sp)
/* 0438 */ sh     $zero, 0x48($sp)
/* 043C */ swc1   $f2, 0x4C($sp)
/* 0440 */ lwc1   $f10, 0xC($s2)
/* 0444 */ lwc1   $f8, 0x8($s0)
/* 0448 */ sub.s  $f16, $f8, $f10
/* 044C */ swc1   $f16, 0x50($sp)
/* 0450 */ lwc1   $f4, 0x14($s2)
/* 0454 */ lwc1   $f18, 0x10($s0)
/* 0458 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 045C */ sub.s  $f6, $f18, $f4
/* 0460 */ swc1   $f6, 0x58($sp)
/* 0464 */ lw     $t4, 0x0($s0)
.L468:
/* 0468 */ addiu  $t8, $zero, -0x1
/* 046C */ sw     $t8, 0x10($sp)
/* 0470 */ sw     $zero, 0x14($sp)
/* 0474 */ sw     $v1, 0x5C($sp)
/* 0478 */ lw     $t9, 0x0($t4)
/* 047C */ or     $a0, $s2, $zero
/* 0480 */ addiu  $a1, $zero, 0x38D
/* 0484 */ lw     $t9, 0x8($t9)  # D_8008C9C4[1]
/* 0488 */ addiu  $a2, $sp, 0x44
/* 048C */ addiu  $a3, $zero, 0x2
/* 0490 */ jalr   $t9
/* 0494 */ nop
/* 0498 */ lw     $v1, 0x5C($sp)
/* 049C */ lw     $gp, 0x30($sp)
/* 04A0 */ addiu  $v1, $v1, -0x1
/* 04A4 */ bnel   $v1, $zero, .L468
/* 04A8 */ lw     $t4, 0x0($s0)
/* 04AC */ b      .L69C
/* 04B0 */ lw     $ra, 0x34($sp)
.L4B4:
/* 04B4 */ lw     $at, GOT_D_8008C958($gp)
/* 04B8 */ lh     $t0, 0x4($s0)
/* 04BC */ lwc1   $f8, 0x0($at)
/* 04C0 */ trunc.w.s $f10, $f8
/* 04C4 */ mfc1   $t3, $f10
/* 04C8 */ nop
/* 04CC */ subu   $t5, $t0, $t3
/* 04D0 */ sh     $t5, 0x4($s0)
/* 04D4 */ lh     $t6, 0x4($s0)
/* 04D8 */ bgtzl  $t6, .L69C
/* 04DC */ lw     $ra, 0x34($sp)
/* 04E0 */ lh     $t8, 0x2($s0)
/* 04E4 */ addiu  $a0, $zero, 0x24
/* 04E8 */ addiu  $a1, $zero, 0x549
/* 04EC */ sh     $t8, 0x4($s0)
/* 04F0 */ lw     $t9, GOT_func_800233F4($gp)
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ lwc1   $f16, 0x8($s1)
/* 0500 */ lw     $gp, 0x30($sp)
/* 0504 */ addiu  $a3, $zero, -0x1
/* 0508 */ swc1   $f16, 0x8($v0)
/* 050C */ lwc1   $f18, 0xC($s1)
/* 0510 */ or     $a0, $v0, $zero
/* 0514 */ addiu  $a1, $zero, 0x5
/* 0518 */ swc1   $f18, 0xC($v0)
/* 051C */ lwc1   $f4, 0x10($s1)
/* 0520 */ swc1   $f4, 0x10($v0)
/* 0524 */ lbu    $t4, 0x4($s1)
/* 0528 */ sb     $t4, 0x4($v0)
/* 052C */ lbu    $t9, 0x5($s1)
/* 0530 */ sb     $t9, 0x5($v0)
/* 0534 */ lbu    $t7, 0x6($s1)
/* 0538 */ sb     $t7, 0x6($v0)
/* 053C */ lbu    $t1, 0x7($s1)
/* 0540 */ sh     $a3, 0x1E($v0)
/* 0544 */ sh     $a3, 0x20($v0)
/* 0548 */ sb     $t1, 0x7($v0)
/* 054C */ lw     $t9, GOT_func_800213EC($gp)
/* 0550 */ lw     $t2, 0x30($s2)
/* 0554 */ lb     $a2, 0xAC($s2)
/* 0558 */ jalr   $t9
/* 055C */ sw     $t2, 0x10($sp)
/* 0560 */ lw     $gp, 0x30($sp)
/* 0564 */ beqz   $v0, .L698
/* 0568 */ or     $s1, $v0, $zero
/* 056C */ mtc1   $zero, $f0
/* 0570 */ lui    $at, 0x3F80
/* 0574 */ mtc1   $at, $f2
/* 0578 */ addiu  $t0, $zero, 0x1F4
/* 057C */ sw     $t0, 0xE0($v0)
/* 0580 */ swc1   $f0, 0x28($v0)
/* 0584 */ swc1   $f0, 0x24($v0)
/* 0588 */ swc1   $f2, 0x2C($v0)
/* 058C */ lw     $t9, GOT_func_80015DAC($gp)
/* 0590 */ sh     $zero, 0x48($sp)
/* 0594 */ sh     $zero, 0x46($sp)
/* 0598 */ swc1   $f0, 0x50($sp)
/* 059C */ swc1   $f0, 0x54($sp)
/* 05A0 */ swc1   $f0, 0x58($sp)
/* 05A4 */ swc1   $f2, 0x4C($sp)
/* 05A8 */ lh     $t3, 0x0($s2)
/* 05AC */ addiu  $a0, $sp, 0x44
/* 05B0 */ addiu  $a1, $v0, 0x24
/* 05B4 */ jalr   $t9
/* 05B8 */ sh     $t3, 0x44($sp)
/* 05BC */ lw     $gp, 0x30($sp)
/* 05C0 */ sw     $zero, 0x10($sp)
/* 05C4 */ sw     $zero, 0x14($sp)
/* 05C8 */ lw     $t5, GOT_D_8008C9A4($gp)
/* 05CC */ sw     $zero, 0x18($sp)
/* 05D0 */ or     $a0, $s1, $zero
/* 05D4 */ lw     $t5, 0x0($t5)
/* 05D8 */ addiu  $a1, $zero, 0x994
/* 05DC */ addiu  $a2, $zero, 0x50
/* 05E0 */ lw     $t6, 0x0($t5)
/* 05E4 */ or     $a3, $zero, $zero
/* 05E8 */ lw     $t9, 0xC($t6)  # D_8008C9A4[2]
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $gp, 0x30($sp)
/* 05F8 */ addiu  $t8, $zero, -0x1
/* 05FC */ sw     $t8, 0x10($sp)
/* 0600 */ lw     $s0, GOT_D_8008C9C4($gp)
/* 0604 */ sw     $zero, 0x14($sp)
/* 0608 */ lui    $s2, 0x1
/* 060C */ lw     $t4, 0x0($s0)
/* 0610 */ ori    $s2, $s2, 0x2
/* 0614 */ or     $a3, $s2, $zero
/* 0618 */ lw     $t7, 0x0($t4)
/* 061C */ or     $a0, $s1, $zero
/* 0620 */ addiu  $a1, $zero, 0x39A
/* 0624 */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 0628 */ or     $a2, $zero, $zero
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lw     $t2, 0x0($s0)
/* 0638 */ addiu  $t1, $zero, -0x1
/* 063C */ sw     $t1, 0x10($sp)
/* 0640 */ sw     $zero, 0x14($sp)
/* 0644 */ lw     $t0, 0x0($t2)
/* 0648 */ lw     $gp, 0x30($sp)
/* 064C */ or     $a0, $s1, $zero
/* 0650 */ lw     $t9, 0x8($t0)  # D_8008C9C4[1]
/* 0654 */ addiu  $a1, $zero, 0x39B
/* 0658 */ or     $a2, $zero, $zero
/* 065C */ jalr   $t9
/* 0660 */ or     $a3, $s2, $zero
/* 0664 */ lw     $t5, 0x0($s0)
/* 0668 */ addiu  $t3, $zero, -0x1
/* 066C */ sw     $t3, 0x10($sp)
/* 0670 */ sw     $zero, 0x14($sp)
/* 0674 */ lw     $t6, 0x0($t5)
/* 0678 */ lw     $gp, 0x30($sp)
/* 067C */ or     $a0, $s1, $zero
/* 0680 */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 0684 */ addiu  $a1, $zero, 0x39C
/* 0688 */ or     $a2, $zero, $zero
/* 068C */ jalr   $t9
/* 0690 */ or     $a3, $s2, $zero
/* 0694 */ lw     $gp, 0x30($sp)
.L698:
/* 0698 */ lw     $ra, 0x34($sp)
.L69C:
/* 069C */ lw     $s0, 0x24($sp)
/* 06A0 */ lw     $s1, 0x28($sp)
/* 06A4 */ lw     $s2, 0x2C($sp)
/* 06A8 */ jr     $ra
/* 06AC */ addiu  $sp, $sp, 0x78

# export 2
glabel VFP_ObjCreator_update
/* 06B0 */ sw     $a0, 0x0($sp)
/* 06B4 */ jr     $ra
/* 06B8 */ nop

# export 3
glabel VFP_ObjCreator_print
/* 06BC */ sw     $a0, 0x0($sp)
/* 06C0 */ sw     $a1, 0x4($sp)
/* 06C4 */ sw     $a2, 0x8($sp)
/* 06C8 */ sw     $a3, 0xC($sp)
/* 06CC */ jr     $ra
/* 06D0 */ nop

# export 4
glabel VFP_ObjCreator_free
/* 06D4 */ sw     $a0, 0x0($sp)
/* 06D8 */ sw     $a1, 0x4($sp)
/* 06DC */ jr     $ra
/* 06E0 */ nop

# export 5
glabel VFP_ObjCreator_getModelFlags
/* 06E4 */ sw     $a0, 0x0($sp)
/* 06E8 */ or     $v0, $zero, $zero
/* 06EC */ jr     $ra
/* 06F0 */ nop

# export 6
glabel VFP_ObjCreator_getStateSize
/* 06F4 */ sw     $a0, 0x0($sp)
/* 06F8 */ sw     $a1, 0x4($sp)
/* 06FC */ addiu  $v0, $zero, 0xA
/* 0700 */ jr     $ra
/* 0704 */ nop
/* 0708 */ nop
/* 070C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3E4CCCCD  # 0.2f
ro_C:
    .word 0x3E4CCCCD  # 0.2f
