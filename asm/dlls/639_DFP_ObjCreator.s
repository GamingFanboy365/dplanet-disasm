# DLL 639 (id 0x81AE): DFP_ObjCreator (objects: DFP_ObjCreator)
# text 0xF50, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DFP_ObjCreator_ctor
dll_dtor   DFP_ObjCreator_dtor
dll_export DFP_ObjCreator_setup  # 0
dll_export DFP_ObjCreator_control  # 1
dll_export DFP_ObjCreator_update  # 2
dll_export DFP_ObjCreator_print  # 3
dll_export DFP_ObjCreator_free  # 4
dll_export DFP_ObjCreator_getModelFlags  # 5
dll_export DFP_ObjCreator_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import D_8008C9A4, 0x14
got_import func_800233F4, 0x18
got_import func_800213EC, 0x1C
got_import func_80015DAC, 0x20
got_import dllLoad, 0x24
got_import dllFree, 0x28
got_import func_80014670, 0x2C
got_import D_8008C958, 0x30
got_import D_8008C9C4, 0x34
got_import func_800155C4, 0x38
got_import func_80022338, 0x3C
dll_gp_relocs
    .word DFP_ObjCreator_control
    .word DFP_ObjCreator_update
    .word DFP_ObjCreator_free
dll_data_relocs
dll_got_end

dll_text

glabel DFP_ObjCreator_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFP_ObjCreator_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFP_ObjCreator_setup
/* 0018 */ sw     $a2, 0x8($sp)
/* 001C */ lb     $t6, 0x1E($a1)
/* 0020 */ lw     $v0, 0xB8($a0)
/* 0024 */ addiu  $t4, $zero, 0x64
/* 0028 */ sll    $t7, $t6, 8
/* 002C */ sh     $t7, 0x0($a0)
/* 0030 */ lh     $t8, 0x18($a1)
/* 0034 */ sh     $t8, 0xC($v0)
/* 0038 */ lh     $t9, 0x1C($a1)
/* 003C */ sh     $t9, 0xE($v0)
/* 0040 */ lh     $t0, 0xE($v0)
/* 0044 */ sh     $t0, 0x10($v0)
/* 0048 */ lb     $t1, 0x1F($a1)
/* 004C */ sh     $t1, 0x12($v0)
/* 0050 */ lbu    $t2, 0x20($a1)
/* 0054 */ sh     $t4, 0x16($v0)
/* 0058 */ sll    $t3, $t2, 1
/* 005C */ sh     $t3, 0x14($v0)
/* 0060 */ jr     $ra
/* 0064 */ nop

# export 1
glabel DFP_ObjCreator_control
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x78
/* 0078 */ sw     $s1, 0x28($sp)
/* 007C */ or     $s1, $a0, $zero
/* 0080 */ sw     $ra, 0x34($sp)
/* 0084 */ sw     $gp, 0x30($sp)
/* 0088 */ sw     $s2, 0x2C($sp)
/* 008C */ sw     $s0, 0x24($sp)
/* 0090 */ lw     $s0, 0x4C($s1)
/* 0094 */ lw     $s2, 0xB8($s1)
/* 0098 */ lhu    $t6, 0x1A($s0)
/* 009C */ sltiu  $at, $t6, 0x7
/* 00A0 */ beql   $at, $zero, .LCA8
/* 00A4 */ lw     $ra, 0x34($sp)
/* 00A8 */ lw     $at, GOT_ro($gp)
/* 00AC */ sll    $t6, $t6, 2
/* 00B0 */ addu   $at, $at, $t6
/* 00B4 */ lw     $t6, %lo(jtbl_0)($at)
/* 00B8 */ addu   $t6, $t6, $gp
/* 00BC */ jr     $t6
/* 00C0 */ nop
.LC4:
/* 00C4 */ lw     $t7, 0xE0($s1)
/* 00C8 */ bnel   $t7, $zero, .LCA8
/* 00CC */ lw     $ra, 0x34($sp)
/* 00D0 */ lw     $t9, GOT_func_800147EC($gp)
/* 00D4 */ lh     $a0, 0xC($s2)
/* 00D8 */ jalr   $t9
/* 00DC */ nop
/* 00E0 */ beqz   $v0, .LCA4
/* 00E4 */ lw     $gp, 0x30($sp)
/* 00E8 */ lb     $a0, 0x1F($s0)
/* 00EC */ lw     $t9, GOT_func_800147EC($gp)
/* 00F0 */ sll    $t8, $a0, 1
/* 00F4 */ jalr   $t9
/* 00F8 */ addiu  $a0, $t8, 0x798
/* 00FC */ bnez   $v0, .LCA4
/* 0100 */ lw     $gp, 0x30($sp)
/* 0104 */ lw     $t9, GOT_D_8008C9A4($gp)
/* 0108 */ sw     $zero, 0x10($sp)
/* 010C */ sw     $zero, 0x14($sp)
/* 0110 */ lw     $t9, 0x0($t9)
/* 0114 */ sw     $zero, 0x18($sp)
/* 0118 */ or     $a0, $zero, $zero
/* 011C */ lw     $t0, 0x0($t9)
/* 0120 */ addiu  $a1, $zero, 0x303
/* 0124 */ addiu  $a2, $zero, 0x7F
/* 0128 */ lw     $t9, 0xC($t0)  # D_8008C9A4[2]
/* 012C */ or     $a3, $zero, $zero
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ lw     $gp, 0x30($sp)
/* 013C */ addiu  $v1, $zero, 0x1
/* 0140 */ sw     $v1, 0xE0($s1)
/* 0144 */ lw     $t9, GOT_func_800233F4($gp)
/* 0148 */ addiu  $a0, $zero, 0x24
/* 014C */ addiu  $a1, $zero, 0x4DD
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lwc1   $f4, 0x8($s0)
/* 015C */ lw     $gp, 0x30($sp)
/* 0160 */ addiu  $v1, $zero, 0x1
/* 0164 */ swc1   $f4, 0x8($v0)
/* 0168 */ lwc1   $f6, 0xC($s0)
/* 016C */ or     $a0, $v0, $zero
/* 0170 */ addiu  $a1, $zero, 0x5
/* 0174 */ swc1   $f6, 0xC($v0)
/* 0178 */ lwc1   $f8, 0x10($s0)
/* 017C */ addiu  $a3, $zero, -0x1
/* 0180 */ swc1   $f8, 0x10($v0)
/* 0184 */ lbu    $t1, 0x4($s0)
/* 0188 */ sb     $t1, 0x4($v0)
/* 018C */ lbu    $t2, 0x5($s0)
/* 0190 */ sb     $t2, 0x5($v0)
/* 0194 */ lbu    $t3, 0x6($s0)
/* 0198 */ sb     $t3, 0x6($v0)
/* 019C */ lbu    $t4, 0x7($s0)
/* 01A0 */ sb     $v1, 0x19($v0)
/* 01A4 */ sb     $t4, 0x7($v0)
/* 01A8 */ lb     $t5, 0x1F($s0)
/* 01AC */ sll    $t6, $t5, 1
/* 01B0 */ addiu  $t7, $t6, 0x798
/* 01B4 */ sh     $t7, 0x1E($v0)
/* 01B8 */ lb     $t8, 0x1F($s0)
/* 01BC */ sll    $t0, $t8, 1
/* 01C0 */ addiu  $t9, $t0, 0x797
/* 01C4 */ sh     $t9, 0x20($v0)
/* 01C8 */ lh     $t1, 0x0($s1)
/* 01CC */ sra    $t2, $t1, 8
/* 01D0 */ sb     $t2, 0x18($v0)
/* 01D4 */ lw     $t9, GOT_func_800213EC($gp)
/* 01D8 */ lw     $t3, 0x30($s1)
/* 01DC */ lb     $a2, 0xAC($s1)
/* 01E0 */ jalr   $t9
/* 01E4 */ sw     $t3, 0x10($sp)
/* 01E8 */ lh     $t4, 0x0($s1)
/* 01EC */ lw     $gp, 0x30($sp)
/* 01F0 */ mtc1   $zero, $f0
/* 01F4 */ sh     $t4, 0x0($v0)
/* 01F8 */ lh     $t5, 0x14($s2)
/* 01FC */ lui    $at, 0xBF80
/* 0200 */ mtc1   $at, $f10
/* 0204 */ swc1   $f0, 0x24($v0)
/* 0208 */ swc1   $f0, 0x28($v0)
/* 020C */ sw     $t5, 0xDC($v0)
/* 0210 */ swc1   $f10, 0x2C($v0)
/* 0214 */ lui    $at, 0x3F80
/* 0218 */ mtc1   $at, $f16
/* 021C */ lw     $t9, GOT_func_80015DAC($gp)
/* 0220 */ sh     $zero, 0x4C($sp)
/* 0224 */ sh     $zero, 0x4A($sp)
/* 0228 */ swc1   $f0, 0x54($sp)
/* 022C */ swc1   $f0, 0x58($sp)
/* 0230 */ swc1   $f0, 0x5C($sp)
/* 0234 */ swc1   $f16, 0x50($sp)
/* 0238 */ lh     $t6, 0x0($s1)
/* 023C */ addiu  $a0, $sp, 0x48
/* 0240 */ addiu  $a1, $v0, 0x24
/* 0244 */ jalr   $t9
/* 0248 */ sh     $t6, 0x48($sp)
/* 024C */ lw     $gp, 0x30($sp)
/* 0250 */ addiu  $a0, $zero, 0x24
/* 0254 */ addiu  $a1, $zero, 0x4DD
/* 0258 */ lw     $t9, GOT_func_800233F4($gp)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lwc1   $f18, 0x8($s0)
/* 0268 */ lw     $gp, 0x30($sp)
/* 026C */ lui    $at, 0x4348
/* 0270 */ swc1   $f18, 0x8($v0)
/* 0274 */ lwc1   $f4, 0xC($s0)
/* 0278 */ mtc1   $at, $f6
/* 027C */ or     $a0, $v0, $zero
/* 0280 */ addiu  $a1, $zero, 0x5
/* 0284 */ add.s  $f8, $f4, $f6
/* 0288 */ addiu  $a3, $zero, -0x1
/* 028C */ swc1   $f8, 0xC($v0)
/* 0290 */ lwc1   $f10, 0x10($s0)
/* 0294 */ sb     $zero, 0x19($v0)
/* 0298 */ swc1   $f10, 0x10($v0)
/* 029C */ lbu    $t7, 0x4($s0)
/* 02A0 */ sb     $t7, 0x4($v0)
/* 02A4 */ lbu    $t8, 0x5($s0)
/* 02A8 */ sb     $t8, 0x5($v0)
/* 02AC */ lbu    $t0, 0x6($s0)
/* 02B0 */ sb     $t0, 0x6($v0)
/* 02B4 */ lbu    $t9, 0x7($s0)
/* 02B8 */ sb     $t9, 0x7($v0)
/* 02BC */ lb     $t1, 0x1F($s0)
/* 02C0 */ sll    $t2, $t1, 1
/* 02C4 */ addiu  $t3, $t2, 0x797
/* 02C8 */ sh     $t3, 0x1E($v0)
/* 02CC */ lh     $t4, 0x0($s1)
/* 02D0 */ sra    $t5, $t4, 8
/* 02D4 */ sb     $t5, 0x18($v0)
/* 02D8 */ lw     $t9, GOT_func_800213EC($gp)
/* 02DC */ lw     $t6, 0x30($s1)
/* 02E0 */ lb     $a2, 0xAC($s1)
/* 02E4 */ jalr   $t9
/* 02E8 */ sw     $t6, 0x10($sp)
/* 02EC */ lw     $gp, 0x30($sp)
/* 02F0 */ addiu  $t7, $zero, 0x7FFF
/* 02F4 */ sh     $t7, 0x4($v0)
/* 02F8 */ lh     $t8, 0x0($s1)
/* 02FC */ mtc1   $zero, $f0
/* 0300 */ lui    $at, 0xBF80
/* 0304 */ sh     $t8, 0x0($v0)
/* 0308 */ lh     $t0, 0x14($s2)
/* 030C */ mtc1   $at, $f16
/* 0310 */ swc1   $f0, 0x24($v0)
/* 0314 */ swc1   $f0, 0x28($v0)
/* 0318 */ sw     $t0, 0xDC($v0)
/* 031C */ swc1   $f16, 0x2C($v0)
/* 0320 */ lui    $at, 0x3F80
/* 0324 */ mtc1   $at, $f18
/* 0328 */ sh     $zero, 0x4C($sp)
/* 032C */ sh     $zero, 0x4A($sp)
/* 0330 */ swc1   $f0, 0x54($sp)
/* 0334 */ swc1   $f0, 0x58($sp)
/* 0338 */ swc1   $f0, 0x5C($sp)
/* 033C */ swc1   $f18, 0x50($sp)
/* 0340 */ lh     $t9, 0x0($s1)
/* 0344 */ addiu  $a0, $sp, 0x48
/* 0348 */ addiu  $a1, $v0, 0x24
/* 034C */ sh     $t9, 0x48($sp)
/* 0350 */ lw     $t9, GOT_func_80015DAC($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ b      .LCA4
/* 0360 */ lw     $gp, 0x30($sp)
.L364:
/* 0364 */ lw     $t1, 0xE0($s1)
/* 0368 */ bnel   $t1, $zero, .L474
/* 036C */ lh     $v0, 0x18($s2)
/* 0370 */ lw     $t9, GOT_func_800147EC($gp)
/* 0374 */ lh     $a0, 0xC($s2)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ beqz   $v0, .L470
/* 0384 */ lw     $gp, 0x30($sp)
/* 0388 */ lw     $t9, GOT_dllLoad($gp)
/* 038C */ addiu  $a0, $zero, 0x102A
/* 0390 */ addiu  $a1, $zero, 0x1
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ addiu  $t2, $zero, -0x1
/* 03A0 */ sw     $v0, 0x40($sp)
/* 03A4 */ sw     $t2, 0x10($sp)
/* 03A8 */ sw     $zero, 0x14($sp)
/* 03AC */ lw     $t3, 0x0($v0)
/* 03B0 */ lw     $gp, 0x30($sp)
/* 03B4 */ or     $a0, $s1, $zero
/* 03B8 */ lw     $t9, 0x4($t3)
/* 03BC */ or     $a1, $zero, $zero
/* 03C0 */ or     $a2, $zero, $zero
/* 03C4 */ jalr   $t9
/* 03C8 */ addiu  $a3, $zero, 0x1
/* 03CC */ lw     $t5, 0x40($sp)
/* 03D0 */ addiu  $t4, $zero, -0x1
/* 03D4 */ sw     $t4, 0x10($sp)
/* 03D8 */ sw     $zero, 0x14($sp)
/* 03DC */ lw     $t6, 0x0($t5)
/* 03E0 */ lw     $gp, 0x30($sp)
/* 03E4 */ or     $a0, $s1, $zero
/* 03E8 */ lw     $t9, 0x4($t6)
/* 03EC */ addiu  $a1, $zero, 0x1
/* 03F0 */ or     $a2, $zero, $zero
/* 03F4 */ jalr   $t9
/* 03F8 */ addiu  $a3, $zero, 0x1
/* 03FC */ lw     $gp, 0x30($sp)
/* 0400 */ sw     $zero, 0x10($sp)
/* 0404 */ sw     $zero, 0x14($sp)
/* 0408 */ lw     $t7, GOT_D_8008C9A4($gp)
/* 040C */ sw     $zero, 0x18($sp)
/* 0410 */ or     $a0, $zero, $zero
/* 0414 */ lw     $t7, 0x0($t7)
/* 0418 */ addiu  $a1, $zero, 0x303
/* 041C */ addiu  $a2, $zero, 0x7F
/* 0420 */ lw     $t8, 0x0($t7)
/* 0424 */ or     $a3, $zero, $zero
/* 0428 */ lw     $t9, 0xC($t8)  # D_8008C9A4[2]
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ lw     $gp, 0x30($sp)
/* 0438 */ lw     $a0, 0x40($sp)
/* 043C */ lw     $t9, GOT_dllFree($gp)
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $gp, 0x30($sp)
/* 044C */ addiu  $v1, $zero, 0x1
/* 0450 */ sh     $v1, 0x18($s2)
/* 0454 */ sw     $v1, 0xE0($s1)
/* 0458 */ lw     $t9, GOT_func_80014670($gp)
/* 045C */ lh     $a0, 0xC($s2)
/* 0460 */ or     $a1, $zero, $zero
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x30($sp)
.L470:
/* 0470 */ lh     $v0, 0x18($s2)
.L474:
/* 0474 */ beql   $v0, $zero, .L4B0
/* 0478 */ lh     $t7, 0x16($s2)
/* 047C */ lw     $at, GOT_D_8008C958($gp)
/* 0480 */ lh     $t0, 0x16($s2)
/* 0484 */ lwc1   $f4, 0x0($at)
/* 0488 */ trunc.w.s $f6, $f4
/* 048C */ mfc1   $t2, $f6
/* 0490 */ nop
/* 0494 */ sll    $t3, $t2, 16
/* 0498 */ sra    $t4, $t3, 16
/* 049C */ multu  $v0, $t4
/* 04A0 */ mflo   $t5
/* 04A4 */ subu   $t6, $t0, $t5
/* 04A8 */ sh     $t6, 0x16($s2)
/* 04AC */ lh     $t7, 0x16($s2)
.L4B0:
/* 04B0 */ bgtzl  $t7, .LCA8
/* 04B4 */ lw     $ra, 0x34($sp)
/* 04B8 */ lw     $t9, GOT_func_800233F4($gp)
/* 04BC */ addiu  $a0, $zero, 0x38
/* 04C0 */ addiu  $a1, $zero, 0x427
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lwc1   $f8, 0x8($s0)
/* 04D0 */ lw     $gp, 0x30($sp)
/* 04D4 */ addiu  $t3, $zero, 0x3
/* 04D8 */ swc1   $f8, 0x8($v0)
/* 04DC */ lwc1   $f10, 0xC($s0)
/* 04E0 */ addiu  $a3, $zero, -0x1
/* 04E4 */ addiu  $t7, $zero, 0x2
/* 04E8 */ swc1   $f10, 0xC($v0)
/* 04EC */ lwc1   $f16, 0x10($s0)
/* 04F0 */ or     $a0, $v0, $zero
/* 04F4 */ addiu  $a1, $zero, 0x5
/* 04F8 */ swc1   $f16, 0x10($v0)
/* 04FC */ lbu    $t8, 0x4($s0)
/* 0500 */ sb     $t8, 0x4($v0)
/* 0504 */ lbu    $t9, 0x5($s0)
/* 0508 */ addiu  $t8, $zero, 0x19
/* 050C */ sb     $t9, 0x5($v0)
/* 0510 */ lbu    $t1, 0x6($s0)
/* 0514 */ ori    $t9, $zero, 0xFFFF
/* 0518 */ sb     $t1, 0x6($v0)
/* 051C */ lbu    $t2, 0x7($s0)
/* 0520 */ sb     $t3, 0x27($v0)
/* 0524 */ sb     $t2, 0x7($v0)
/* 0528 */ lb     $t4, 0x1F($s0)
/* 052C */ sh     $a3, 0x30($v0)
/* 0530 */ addiu  $t0, $t4, 0x5EE
/* 0534 */ sh     $t0, 0x18($v0)
/* 0538 */ lh     $t5, 0x0($s1)
/* 053C */ sb     $t7, 0x2B($v0)
/* 0540 */ sh     $a3, 0x22($v0)
/* 0544 */ sra    $t6, $t5, 8
/* 0548 */ sb     $t6, 0x2A($v0)
/* 054C */ sb     $t8, 0x29($v0)
/* 0550 */ sb     $a3, 0x2E($v0)
/* 0554 */ sh     $t9, 0x34($v0)
/* 0558 */ sb     $zero, 0x32($v0)
/* 055C */ lw     $t9, GOT_func_800213EC($gp)
/* 0560 */ lw     $t1, 0x30($s1)
/* 0564 */ lb     $a2, 0xAC($s1)
/* 0568 */ jalr   $t9
/* 056C */ sw     $t1, 0x10($sp)
/* 0570 */ beqz   $v0, .L584
/* 0574 */ lw     $gp, 0x30($sp)
/* 0578 */ lw     $v1, 0xB8($v0)
/* 057C */ addiu  $t2, $zero, 0x20
/* 0580 */ sb     $t2, 0x3B0($v1)
.L584:
/* 0584 */ addiu  $t3, $zero, 0x64
/* 0588 */ sh     $t3, 0x16($s2)
/* 058C */ b      .LCA4
/* 0590 */ sh     $zero, 0x18($s2)
.L594:
/* 0594 */ lw     $t4, 0xE0($s1)
/* 0598 */ bnel   $t4, $zero, .L68C
/* 059C */ lh     $v0, 0x18($s2)
/* 05A0 */ lw     $t9, GOT_func_800147EC($gp)
/* 05A4 */ lh     $a0, 0xC($s2)
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ beqz   $v0, .L688
/* 05B4 */ lw     $gp, 0x30($sp)
/* 05B8 */ lw     $t9, GOT_dllLoad($gp)
/* 05BC */ addiu  $a0, $zero, 0x102A
/* 05C0 */ addiu  $a1, $zero, 0x1
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ addiu  $t0, $zero, -0x1
/* 05D0 */ sw     $v0, 0x40($sp)
/* 05D4 */ sw     $t0, 0x10($sp)
/* 05D8 */ sw     $zero, 0x14($sp)
/* 05DC */ lw     $t5, 0x0($v0)
/* 05E0 */ lw     $gp, 0x30($sp)
/* 05E4 */ or     $a0, $s1, $zero
/* 05E8 */ lw     $t9, 0x4($t5)
/* 05EC */ or     $a1, $zero, $zero
/* 05F0 */ or     $a2, $zero, $zero
/* 05F4 */ jalr   $t9
/* 05F8 */ addiu  $a3, $zero, 0x1
/* 05FC */ lw     $t7, 0x40($sp)
/* 0600 */ addiu  $t6, $zero, -0x1
/* 0604 */ sw     $t6, 0x10($sp)
/* 0608 */ sw     $zero, 0x14($sp)
/* 060C */ lw     $t8, 0x0($t7)
/* 0610 */ lw     $gp, 0x30($sp)
/* 0614 */ or     $a0, $s1, $zero
/* 0618 */ lw     $t9, 0x4($t8)
/* 061C */ addiu  $a1, $zero, 0x1
/* 0620 */ or     $a2, $zero, $zero
/* 0624 */ jalr   $t9
/* 0628 */ addiu  $a3, $zero, 0x1
/* 062C */ lw     $gp, 0x30($sp)
/* 0630 */ sw     $zero, 0x10($sp)
/* 0634 */ sw     $zero, 0x14($sp)
/* 0638 */ lw     $t1, GOT_D_8008C9A4($gp)
/* 063C */ sw     $zero, 0x18($sp)
/* 0640 */ or     $a0, $zero, $zero
/* 0644 */ lw     $t1, 0x0($t1)
/* 0648 */ addiu  $a1, $zero, 0x303
/* 064C */ addiu  $a2, $zero, 0x7F
/* 0650 */ lw     $t2, 0x0($t1)
/* 0654 */ or     $a3, $zero, $zero
/* 0658 */ lw     $t9, 0xC($t2)  # D_8008C9A4[2]
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lw     $gp, 0x30($sp)
/* 0668 */ lw     $a0, 0x40($sp)
/* 066C */ lw     $t9, GOT_dllFree($gp)
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lw     $gp, 0x30($sp)
/* 067C */ addiu  $v1, $zero, 0x1
/* 0680 */ sh     $v1, 0x18($s2)
/* 0684 */ sw     $v1, 0xE0($s1)
.L688:
/* 0688 */ lh     $v0, 0x18($s2)
.L68C:
/* 068C */ beql   $v0, $zero, .L6C8
/* 0690 */ lh     $t1, 0x16($s2)
/* 0694 */ lw     $at, GOT_D_8008C958($gp)
/* 0698 */ lh     $t3, 0x16($s2)
/* 069C */ lwc1   $f18, 0x0($at)
/* 06A0 */ trunc.w.s $f4, $f18
/* 06A4 */ mfc1   $t0, $f4
/* 06A8 */ nop
/* 06AC */ sll    $t5, $t0, 16
/* 06B0 */ sra    $t6, $t5, 16
/* 06B4 */ multu  $v0, $t6
/* 06B8 */ mflo   $t7
/* 06BC */ subu   $t8, $t3, $t7
/* 06C0 */ sh     $t8, 0x16($s2)
/* 06C4 */ lh     $t1, 0x16($s2)
.L6C8:
/* 06C8 */ bgtzl  $t1, .LCA8
/* 06CC */ lw     $ra, 0x34($sp)
/* 06D0 */ lw     $t9, GOT_func_800233F4($gp)
/* 06D4 */ addiu  $a0, $zero, 0x38
/* 06D8 */ addiu  $a1, $zero, 0x427
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lwc1   $f6, 0x8($s0)
/* 06E8 */ lw     $gp, 0x30($sp)
/* 06EC */ addiu  $t5, $zero, 0x3
/* 06F0 */ swc1   $f6, 0x8($v0)
/* 06F4 */ lwc1   $f8, 0xC($s0)
/* 06F8 */ addiu  $a3, $zero, -0x1
/* 06FC */ addiu  $t1, $zero, 0x2
/* 0700 */ swc1   $f8, 0xC($v0)
/* 0704 */ lwc1   $f10, 0x10($s0)
/* 0708 */ or     $a0, $v0, $zero
/* 070C */ addiu  $a1, $zero, 0x5
/* 0710 */ swc1   $f10, 0x10($v0)
/* 0714 */ lbu    $t2, 0x4($s0)
/* 0718 */ sb     $t2, 0x4($v0)
/* 071C */ lbu    $t9, 0x5($s0)
/* 0720 */ addiu  $t2, $zero, 0x19
/* 0724 */ sb     $t9, 0x5($v0)
/* 0728 */ lbu    $t4, 0x6($s0)
/* 072C */ ori    $t9, $zero, 0xFFFF
/* 0730 */ sb     $t4, 0x6($v0)
/* 0734 */ lbu    $t0, 0x7($s0)
/* 0738 */ sb     $t5, 0x27($v0)
/* 073C */ sb     $t0, 0x7($v0)
/* 0740 */ lb     $t6, 0x1F($s0)
/* 0744 */ sh     $a3, 0x30($v0)
/* 0748 */ addiu  $t3, $t6, 0x78E
/* 074C */ sh     $t3, 0x18($v0)
/* 0750 */ lh     $t7, 0x0($s1)
/* 0754 */ sb     $t1, 0x2B($v0)
/* 0758 */ sh     $a3, 0x22($v0)
/* 075C */ sra    $t8, $t7, 8
/* 0760 */ sb     $t8, 0x2A($v0)
/* 0764 */ sb     $t2, 0x29($v0)
/* 0768 */ sb     $a3, 0x2E($v0)
/* 076C */ sh     $t9, 0x34($v0)
/* 0770 */ sb     $zero, 0x32($v0)
/* 0774 */ lw     $t9, GOT_func_800213EC($gp)
/* 0778 */ lw     $t4, 0x30($s1)
/* 077C */ lb     $a2, 0xAC($s1)
/* 0780 */ jalr   $t9
/* 0784 */ sw     $t4, 0x10($sp)
/* 0788 */ beqz   $v0, .L79C
/* 078C */ lw     $gp, 0x30($sp)
/* 0790 */ lw     $v1, 0xB8($v0)
/* 0794 */ addiu  $t0, $zero, 0x20
/* 0798 */ sb     $t0, 0x3B0($v1)
.L79C:
/* 079C */ addiu  $t5, $zero, 0x64
/* 07A0 */ sh     $t5, 0x16($s2)
/* 07A4 */ b      .LCA4
/* 07A8 */ sh     $zero, 0x18($s2)
.L7AC:
/* 07AC */ lw     $at, GOT_D_8008C958($gp)
/* 07B0 */ lh     $t6, 0x10($s2)
/* 07B4 */ lwc1   $f16, 0x0($at)
/* 07B8 */ trunc.w.s $f18, $f16
/* 07BC */ mfc1   $t1, $f18
/* 07C0 */ nop
/* 07C4 */ subu   $t2, $t6, $t1
/* 07C8 */ sh     $t2, 0x10($s2)
/* 07CC */ lh     $t9, 0x10($s2)
/* 07D0 */ bgtzl  $t9, .LCA8
/* 07D4 */ lw     $ra, 0x34($sp)
/* 07D8 */ lh     $t4, 0xE($s2)
/* 07DC */ addiu  $a0, $zero, 0x24
/* 07E0 */ addiu  $a1, $zero, 0x4FA
/* 07E4 */ sh     $t4, 0x10($s2)
/* 07E8 */ lw     $t9, GOT_func_800233F4($gp)
/* 07EC */ jalr   $t9
/* 07F0 */ nop
/* 07F4 */ lwc1   $f4, 0x8($s0)
/* 07F8 */ lw     $gp, 0x30($sp)
/* 07FC */ addiu  $a3, $zero, -0x1
/* 0800 */ swc1   $f4, 0x8($v0)
/* 0804 */ lwc1   $f6, 0xC($s0)
/* 0808 */ or     $a0, $v0, $zero
/* 080C */ addiu  $a1, $zero, 0x5
/* 0810 */ swc1   $f6, 0xC($v0)
/* 0814 */ lwc1   $f8, 0x10($s0)
/* 0818 */ swc1   $f8, 0x10($v0)
/* 081C */ lbu    $t0, 0x4($s0)
/* 0820 */ sb     $t0, 0x4($v0)
/* 0824 */ lbu    $t5, 0x5($s0)
/* 0828 */ sb     $t5, 0x5($v0)
/* 082C */ lbu    $t3, 0x6($s0)
/* 0830 */ sb     $t3, 0x6($v0)
/* 0834 */ lbu    $t7, 0x7($s0)
/* 0838 */ sh     $a3, 0x1E($v0)
/* 083C */ sh     $a3, 0x20($v0)
/* 0840 */ sb     $t7, 0x7($v0)
/* 0844 */ lw     $t9, GOT_func_800213EC($gp)
/* 0848 */ lw     $t8, 0x30($s1)
/* 084C */ lb     $a2, 0xAC($s1)
/* 0850 */ jalr   $t9
/* 0854 */ sw     $t8, 0x10($sp)
/* 0858 */ beqz   $v0, .LCA4
/* 085C */ lw     $gp, 0x30($sp)
/* 0860 */ mtc1   $zero, $f0
/* 0864 */ lui    $at, 0x4020
/* 0868 */ mtc1   $at, $f10
/* 086C */ addiu  $t6, $zero, 0x1F4
/* 0870 */ sw     $t6, 0xE0($v0)
/* 0874 */ swc1   $f0, 0x28($v0)
/* 0878 */ swc1   $f0, 0x24($v0)
/* 087C */ swc1   $f10, 0x2C($v0)
/* 0880 */ lui    $at, 0x3F80
/* 0884 */ mtc1   $at, $f16
/* 0888 */ lw     $t9, GOT_func_80015DAC($gp)
/* 088C */ sh     $zero, 0x4C($sp)
/* 0890 */ sh     $zero, 0x4A($sp)
/* 0894 */ swc1   $f0, 0x54($sp)
/* 0898 */ swc1   $f0, 0x58($sp)
/* 089C */ swc1   $f0, 0x5C($sp)
/* 08A0 */ swc1   $f16, 0x50($sp)
/* 08A4 */ lh     $t1, 0x0($s1)
/* 08A8 */ sw     $v0, 0x64($sp)
/* 08AC */ addiu  $a0, $sp, 0x48
/* 08B0 */ addiu  $a1, $v0, 0x24
/* 08B4 */ jalr   $t9
/* 08B8 */ sh     $t1, 0x48($sp)
/* 08BC */ lw     $gp, 0x30($sp)
/* 08C0 */ sw     $zero, 0x10($sp)
/* 08C4 */ sw     $zero, 0x14($sp)
/* 08C8 */ lw     $t2, GOT_D_8008C9A4($gp)
/* 08CC */ sw     $zero, 0x18($sp)
/* 08D0 */ lw     $s0, 0x64($sp)
/* 08D4 */ lw     $t2, 0x0($t2)
/* 08D8 */ addiu  $a1, $zero, 0x994
/* 08DC */ addiu  $a2, $zero, 0x7F
/* 08E0 */ lw     $t9, 0x0($t2)
/* 08E4 */ or     $a3, $zero, $zero
/* 08E8 */ or     $a0, $s0, $zero
/* 08EC */ lw     $t9, 0xC($t9)  # D_8008C9A4[2]
/* 08F0 */ jalr   $t9
/* 08F4 */ nop
/* 08F8 */ lw     $gp, 0x30($sp)
/* 08FC */ addiu  $t4, $zero, -0x1
/* 0900 */ sw     $t4, 0x10($sp)
/* 0904 */ lw     $s1, GOT_D_8008C9C4($gp)
/* 0908 */ sw     $zero, 0x14($sp)
/* 090C */ lui    $s2, 0x1
/* 0910 */ lw     $t0, 0x0($s1)
/* 0914 */ ori    $s2, $s2, 0x2
/* 0918 */ or     $a3, $s2, $zero
/* 091C */ lw     $t5, 0x0($t0)
/* 0920 */ or     $a0, $s0, $zero
/* 0924 */ addiu  $a1, $zero, 0x5F0
/* 0928 */ lw     $t9, 0x8($t5)  # D_8008C9C4[1]
/* 092C */ or     $a2, $zero, $zero
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ lw     $t7, 0x0($s1)
/* 093C */ addiu  $t3, $zero, -0x1
/* 0940 */ sw     $t3, 0x10($sp)
/* 0944 */ sw     $zero, 0x14($sp)
/* 0948 */ lw     $t8, 0x0($t7)
/* 094C */ lw     $gp, 0x30($sp)
/* 0950 */ or     $a0, $s0, $zero
/* 0954 */ lw     $t9, 0x8($t8)  # D_8008C9C4[1]
/* 0958 */ addiu  $a1, $zero, 0x5F1
/* 095C */ or     $a2, $zero, $zero
/* 0960 */ jalr   $t9
/* 0964 */ or     $a3, $s2, $zero
/* 0968 */ lw     $t1, 0x0($s1)
/* 096C */ addiu  $t6, $zero, -0x1
/* 0970 */ sw     $t6, 0x10($sp)
/* 0974 */ sw     $zero, 0x14($sp)
/* 0978 */ lw     $t2, 0x0($t1)
/* 097C */ lw     $gp, 0x30($sp)
/* 0980 */ or     $a0, $s0, $zero
/* 0984 */ lw     $t9, 0x8($t2)  # D_8008C9C4[1]
/* 0988 */ addiu  $a1, $zero, 0x5F2
/* 098C */ or     $a2, $zero, $zero
/* 0990 */ jalr   $t9
/* 0994 */ or     $a3, $s2, $zero
/* 0998 */ b      .LCA4
/* 099C */ lw     $gp, 0x30($sp)
.L9A0:
/* 09A0 */ lw     $t9, GOT_func_800147EC($gp)
/* 09A4 */ lh     $a0, 0xC($s2)
/* 09A8 */ jalr   $t9
/* 09AC */ nop
/* 09B0 */ beqz   $v0, .L9C8
/* 09B4 */ lw     $gp, 0x30($sp)
/* 09B8 */ lh     $t4, 0xC($s2)
/* 09BC */ addiu  $v1, $zero, -0x1
/* 09C0 */ bnel   $v1, $t4, .LCA8
/* 09C4 */ lw     $ra, 0x34($sp)
.L9C8:
/* 09C8 */ lw     $at, GOT_D_8008C958($gp)
/* 09CC */ lh     $t0, 0x10($s2)
/* 09D0 */ lwc1   $f18, 0x0($at)
/* 09D4 */ trunc.w.s $f4, $f18
/* 09D8 */ mfc1   $t8, $f4
/* 09DC */ nop
/* 09E0 */ subu   $t6, $t0, $t8
/* 09E4 */ sh     $t6, 0x10($s2)
/* 09E8 */ lh     $t1, 0x10($s2)
/* 09EC */ bgtzl  $t1, .LCA8
/* 09F0 */ lw     $ra, 0x34($sp)
/* 09F4 */ lh     $t2, 0xE($s2)
/* 09F8 */ addiu  $a0, $zero, 0x28
/* 09FC */ addiu  $a1, $zero, 0x263
/* 0A00 */ sh     $t2, 0x10($s2)
/* 0A04 */ lw     $t9, GOT_func_800233F4($gp)
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $gp, 0x30($sp)
/* 0A14 */ addiu  $a2, $zero, 0xFF
/* 0A18 */ addiu  $t9, $zero, 0x2
/* 0A1C */ addiu  $t4, $zero, 0x1
/* 0A20 */ sb     $a2, 0x6($v0)
/* 0A24 */ sb     $a2, 0x7($v0)
/* 0A28 */ sb     $t9, 0x4($v0)
/* 0A2C */ sb     $t4, 0x5($v0)
/* 0A30 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A34 */ lh     $a1, 0x14($s2)
/* 0A38 */ or     $s0, $v0, $zero
/* 0A3C */ jalr   $t9
/* 0A40 */ negu   $a0, $a1
/* 0A44 */ mtc1   $v0, $f6
/* 0A48 */ lwc1   $f10, 0xC($s1)
/* 0A4C */ lw     $gp, 0x30($sp)
/* 0A50 */ cvt.s.w $f8, $f6
/* 0A54 */ or     $a0, $zero, $zero
/* 0A58 */ addiu  $a1, $zero, 0x1
/* 0A5C */ add.s  $f16, $f8, $f10
/* 0A60 */ swc1   $f16, 0x8($s0)
/* 0A64 */ lw     $t9, GOT_func_800155C4($gp)
/* 0A68 */ jalr   $t9
/* 0A6C */ nop
/* 0A70 */ lw     $gp, 0x30($sp)
/* 0A74 */ beqz   $v0, .LA94
/* 0A78 */ sw     $v0, 0x60($sp)
/* 0A7C */ lui    $at, 0x4348
/* 0A80 */ mtc1   $at, $f4
/* 0A84 */ lwc1   $f18, 0x10($s1)
/* 0A88 */ sub.s  $f6, $f18, $f4
/* 0A8C */ b      .LAA8
/* 0A90 */ swc1   $f6, 0xC($s0)
.LA94:
/* 0A94 */ lui    $at, 0x4348
/* 0A98 */ mtc1   $at, $f10
/* 0A9C */ lwc1   $f8, 0x10($s1)
/* 0AA0 */ add.s  $f16, $f8, $f10
/* 0AA4 */ swc1   $f16, 0xC($s0)
.LAA8:
/* 0AA8 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AAC */ lh     $a1, 0x14($s2)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ negu   $a0, $a1
/* 0AB8 */ mtc1   $v0, $f18
/* 0ABC */ lwc1   $f6, 0x14($s1)
/* 0AC0 */ lw     $gp, 0x30($sp)
/* 0AC4 */ cvt.s.w $f4, $f18
/* 0AC8 */ addiu  $v1, $zero, -0x1
/* 0ACC */ addiu  $t5, $zero, 0x64
/* 0AD0 */ addiu  $t3, $zero, 0x21C
/* 0AD4 */ sh     $t5, 0x20($s0)
/* 0AD8 */ sh     $t3, 0x1E($s0)
/* 0ADC */ add.s  $f8, $f4, $f6
/* 0AE0 */ sh     $v1, 0x22($s0)
/* 0AE4 */ addiu  $a0, $zero, -0x1F4
/* 0AE8 */ addiu  $a1, $zero, 0x1F4
/* 0AEC */ swc1   $f8, 0x10($s0)
/* 0AF0 */ lw     $t9, GOT_func_800155C4($gp)
/* 0AF4 */ jalr   $t9
/* 0AF8 */ nop
/* 0AFC */ lw     $gp, 0x30($sp)
/* 0B00 */ addiu  $t7, $v0, 0x5DC
/* 0B04 */ sh     $t7, 0x18($s0)
/* 0B08 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B0C */ addiu  $a0, $zero, -0x1F4
/* 0B10 */ addiu  $a1, $zero, 0x1F4
/* 0B14 */ jalr   $t9
/* 0B18 */ nop
/* 0B1C */ lw     $gp, 0x30($sp)
/* 0B20 */ addiu  $t0, $v0, 0x5DC
/* 0B24 */ sh     $t0, 0x1A($s0)
/* 0B28 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B2C */ addiu  $a0, $zero, -0x1F4
/* 0B30 */ addiu  $a1, $zero, 0x1F4
/* 0B34 */ jalr   $t9
/* 0B38 */ nop
/* 0B3C */ lw     $gp, 0x30($sp)
/* 0B40 */ addiu  $t8, $v0, 0x5DC
/* 0B44 */ sh     $t8, 0x1C($s0)
/* 0B48 */ sb     $zero, 0x24($s0)
/* 0B4C */ lw     $t9, GOT_func_800213EC($gp)
/* 0B50 */ lw     $t6, 0x30($s1)
/* 0B54 */ lb     $a2, 0xAC($s1)
/* 0B58 */ or     $a0, $s0, $zero
/* 0B5C */ addiu  $a1, $zero, 0x5
/* 0B60 */ addiu  $a3, $zero, -0x1
/* 0B64 */ jalr   $t9
/* 0B68 */ sw     $t6, 0x10($sp)
/* 0B6C */ lw     $gp, 0x30($sp)
/* 0B70 */ beqz   $v0, .LCA4
/* 0B74 */ or     $s0, $v0, $zero
/* 0B78 */ lw     $t1, 0x60($sp)
/* 0B7C */ beqz   $t1, .LBC4
/* 0B80 */ nop
/* 0B84 */ lw     $t9, GOT_func_800155C4($gp)
/* 0B88 */ or     $a0, $zero, $zero
/* 0B8C */ addiu  $a1, $zero, 0xA
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ lw     $gp, 0x30($sp)
/* 0B9C */ mtc1   $v0, $f10
/* 0BA0 */ lw     $at, GOT_ro($gp)
/* 0BA4 */ cvt.s.w $f16, $f10
/* 0BA8 */ lwc1   $f18, %lo(ro_1C)($at)
/* 0BAC */ lui    $at, 0x4080
/* 0BB0 */ mtc1   $at, $f6
/* 0BB4 */ mul.s  $f4, $f16, $f18
/* 0BB8 */ add.s  $f8, $f4, $f6
/* 0BBC */ b      .LC00
/* 0BC0 */ swc1   $f8, 0x28($s0)
.LBC4:
/* 0BC4 */ lw     $t9, GOT_func_800155C4($gp)
/* 0BC8 */ or     $a0, $zero, $zero
/* 0BCC */ addiu  $a1, $zero, 0xA
/* 0BD0 */ jalr   $t9
/* 0BD4 */ nop
/* 0BD8 */ lw     $gp, 0x30($sp)
/* 0BDC */ mtc1   $v0, $f10
/* 0BE0 */ lw     $at, GOT_ro($gp)
/* 0BE4 */ cvt.s.w $f16, $f10
/* 0BE8 */ lwc1   $f18, %lo(ro_20)($at)
/* 0BEC */ lui    $at, 0xC080
/* 0BF0 */ mtc1   $at, $f6
/* 0BF4 */ mul.s  $f4, $f16, $f18
/* 0BF8 */ add.s  $f8, $f4, $f6
/* 0BFC */ swc1   $f8, 0x28($s0)
.LC00:
/* 0C00 */ mtc1   $zero, $f0
/* 0C04 */ lw     $s1, GOT_D_8008C9C4($gp)
/* 0C08 */ addiu  $t2, $zero, -0x1
/* 0C0C */ swc1   $f0, 0x24($s0)
/* 0C10 */ swc1   $f0, 0x2C($s0)
/* 0C14 */ lw     $t9, 0x0($s1)
/* 0C18 */ sw     $zero, 0x14($sp)
/* 0C1C */ sw     $t2, 0x10($sp)
/* 0C20 */ lw     $t4, 0x0($t9)
/* 0C24 */ or     $a0, $s0, $zero
/* 0C28 */ addiu  $a1, $zero, 0x5E3
/* 0C2C */ lw     $t9, 0x8($t4)  # D_8008C9C4[1]
/* 0C30 */ or     $a2, $zero, $zero
/* 0C34 */ addiu  $a3, $zero, 0x2
/* 0C38 */ jalr   $t9
/* 0C3C */ nop
/* 0C40 */ lw     $t3, 0x0($s1)
/* 0C44 */ addiu  $t5, $zero, -0x1
/* 0C48 */ sw     $t5, 0x10($sp)
/* 0C4C */ sw     $zero, 0x14($sp)
/* 0C50 */ lw     $t7, 0x0($t3)
/* 0C54 */ lw     $gp, 0x30($sp)
/* 0C58 */ or     $a0, $s0, $zero
/* 0C5C */ lw     $t9, 0x8($t7)  # D_8008C9C4[1]
/* 0C60 */ addiu  $a1, $zero, 0x5E4
/* 0C64 */ or     $a2, $zero, $zero
/* 0C68 */ jalr   $t9
/* 0C6C */ addiu  $a3, $zero, 0x2
/* 0C70 */ lw     $t8, 0x0($s1)
/* 0C74 */ addiu  $t0, $zero, -0x1
/* 0C78 */ sw     $t0, 0x10($sp)
/* 0C7C */ sw     $zero, 0x14($sp)
/* 0C80 */ lw     $t6, 0x0($t8)
/* 0C84 */ lw     $gp, 0x30($sp)
/* 0C88 */ or     $a0, $s0, $zero
/* 0C8C */ lw     $t9, 0x8($t6)  # D_8008C9C4[1]
/* 0C90 */ addiu  $a1, $zero, 0x5E5
/* 0C94 */ or     $a2, $zero, $zero
/* 0C98 */ jalr   $t9
/* 0C9C */ addiu  $a3, $zero, 0x2
/* 0CA0 */ lw     $gp, 0x30($sp)
.LCA4:
/* 0CA4 */ lw     $ra, 0x34($sp)
.LCA8:
/* 0CA8 */ lw     $s0, 0x24($sp)
/* 0CAC */ lw     $s1, 0x28($sp)
/* 0CB0 */ lw     $s2, 0x2C($sp)
/* 0CB4 */ jr     $ra
/* 0CB8 */ addiu  $sp, $sp, 0x78

# export 2
glabel DFP_ObjCreator_update
/* 0CBC */ lui    $gp, 0x0
/* 0CC0 */ ori    $gp, $gp, 0x0
/* 0CC4 */ nop
/* 0CC8 */ addiu  $sp, $sp, -0x28
/* 0CCC */ sw     $ra, 0x1C($sp)
/* 0CD0 */ sw     $gp, 0x18($sp)
/* 0CD4 */ lw     $v1, 0xB8($a0)
/* 0CD8 */ lw     $v0, 0x0($v1)
/* 0CDC */ beql   $v0, $zero, .LD74
/* 0CE0 */ lw     $v0, 0x4($v1)
/* 0CE4 */ lw     $at, GOT_D_8008C958($gp)
/* 0CE8 */ lw     $t6, 0xE0($v0)
/* 0CEC */ lwc1   $f4, 0x0($at)
/* 0CF0 */ trunc.w.s $f6, $f4
/* 0CF4 */ mfc1   $t8, $f6
/* 0CF8 */ nop
/* 0CFC */ subu   $t9, $t6, $t8
/* 0D00 */ sw     $t9, 0xE0($v0)
/* 0D04 */ lw     $v0, 0x0($v1)
/* 0D08 */ lw     $a0, 0xE0($v0)
/* 0D0C */ slti   $at, $a0, 0x100
/* 0D10 */ beql   $at, $zero, .LD2C
/* 0D14 */ lhu    $t0, 0xB0($v0)
/* 0D18 */ bltzl  $a0, .LD2C
/* 0D1C */ lhu    $t0, 0xB0($v0)
/* 0D20 */ sb     $a0, 0x36($v0)
/* 0D24 */ lw     $v0, 0x0($v1)
/* 0D28 */ lhu    $t0, 0xB0($v0)
.LD2C:
/* 0D2C */ andi   $t1, $t0, 0x40
/* 0D30 */ beql   $t1, $zero, .LD44
/* 0D34 */ lw     $t2, 0xE0($v0)
/* 0D38 */ b      .LD70
/* 0D3C */ sw     $zero, 0x0($v1)
/* 0D40 */ lw     $t2, 0xE0($v0)
.LD44:
/* 0D44 */ bgtzl  $t2, .LD74
/* 0D48 */ lw     $v0, 0x4($v1)
/* 0D4C */ sw     $zero, 0xE0($v0)
/* 0D50 */ lw     $t9, GOT_func_80022338($gp)
/* 0D54 */ lw     $a0, 0x0($v1)
/* 0D58 */ sw     $v1, 0x24($sp)
/* 0D5C */ jalr   $t9
/* 0D60 */ nop
/* 0D64 */ lw     $v1, 0x24($sp)
/* 0D68 */ lw     $gp, 0x18($sp)
/* 0D6C */ sw     $zero, 0x0($v1)
.LD70:
/* 0D70 */ lw     $v0, 0x4($v1)
.LD74:
/* 0D74 */ beql   $v0, $zero, .LE0C
/* 0D78 */ lw     $v0, 0x8($v1)
/* 0D7C */ lw     $at, GOT_D_8008C958($gp)
/* 0D80 */ lw     $t3, 0xE0($v0)
/* 0D84 */ lwc1   $f8, 0x0($at)
/* 0D88 */ trunc.w.s $f10, $f8
/* 0D8C */ mfc1   $t5, $f10
/* 0D90 */ nop
/* 0D94 */ subu   $t7, $t3, $t5
/* 0D98 */ sw     $t7, 0xE0($v0)
/* 0D9C */ lw     $v0, 0x4($v1)
/* 0DA0 */ lw     $a0, 0xE0($v0)
/* 0DA4 */ slti   $at, $a0, 0x100
/* 0DA8 */ beql   $at, $zero, .LDC4
/* 0DAC */ lhu    $t6, 0xB0($v0)
/* 0DB0 */ bltzl  $a0, .LDC4
/* 0DB4 */ lhu    $t6, 0xB0($v0)
/* 0DB8 */ sb     $a0, 0x36($v0)
/* 0DBC */ lw     $v0, 0x4($v1)
/* 0DC0 */ lhu    $t6, 0xB0($v0)
.LDC4:
/* 0DC4 */ andi   $t8, $t6, 0x40
/* 0DC8 */ beql   $t8, $zero, .LDDC
/* 0DCC */ lw     $t9, 0xE0($v0)
/* 0DD0 */ b      .LE08
/* 0DD4 */ sw     $zero, 0x4($v1)
/* 0DD8 */ lw     $t9, 0xE0($v0)
.LDDC:
/* 0DDC */ bgtzl  $t9, .LE0C
/* 0DE0 */ lw     $v0, 0x8($v1)
/* 0DE4 */ sw     $zero, 0xE0($v0)
/* 0DE8 */ lw     $t9, GOT_func_80022338($gp)
/* 0DEC */ lw     $a0, 0x4($v1)
/* 0DF0 */ sw     $v1, 0x24($sp)
/* 0DF4 */ jalr   $t9
/* 0DF8 */ nop
/* 0DFC */ lw     $v1, 0x24($sp)
/* 0E00 */ lw     $gp, 0x18($sp)
/* 0E04 */ sw     $zero, 0x4($v1)
.LE08:
/* 0E08 */ lw     $v0, 0x8($v1)
.LE0C:
/* 0E0C */ beql   $v0, $zero, .LEA4
/* 0E10 */ lw     $ra, 0x1C($sp)
/* 0E14 */ lw     $at, GOT_D_8008C958($gp)
/* 0E18 */ lw     $t0, 0xE0($v0)
/* 0E1C */ lwc1   $f16, 0x0($at)
/* 0E20 */ trunc.w.s $f18, $f16
/* 0E24 */ mfc1   $t2, $f18
/* 0E28 */ nop
/* 0E2C */ subu   $t4, $t0, $t2
/* 0E30 */ sw     $t4, 0xE0($v0)
/* 0E34 */ lw     $v0, 0x8($v1)
/* 0E38 */ lw     $a0, 0xE0($v0)
/* 0E3C */ slti   $at, $a0, 0x100
/* 0E40 */ beql   $at, $zero, .LE5C
/* 0E44 */ lhu    $t3, 0xB0($v0)
/* 0E48 */ bltzl  $a0, .LE5C
/* 0E4C */ lhu    $t3, 0xB0($v0)
/* 0E50 */ sb     $a0, 0x36($v0)
/* 0E54 */ lw     $v0, 0x8($v1)
/* 0E58 */ lhu    $t3, 0xB0($v0)
.LE5C:
/* 0E5C */ andi   $t5, $t3, 0x40
/* 0E60 */ beql   $t5, $zero, .LE74
/* 0E64 */ lw     $t7, 0xE0($v0)
/* 0E68 */ b      .LEA0
/* 0E6C */ sw     $zero, 0x8($v1)
/* 0E70 */ lw     $t7, 0xE0($v0)
.LE74:
/* 0E74 */ bgtzl  $t7, .LEA4
/* 0E78 */ lw     $ra, 0x1C($sp)
/* 0E7C */ sw     $zero, 0xE0($v0)
/* 0E80 */ lw     $t9, GOT_func_80022338($gp)
/* 0E84 */ lw     $a0, 0x8($v1)
/* 0E88 */ sw     $v1, 0x24($sp)
/* 0E8C */ jalr   $t9
/* 0E90 */ nop
/* 0E94 */ lw     $v1, 0x24($sp)
/* 0E98 */ lw     $gp, 0x18($sp)
/* 0E9C */ sw     $zero, 0x8($v1)
.LEA0:
/* 0EA0 */ lw     $ra, 0x1C($sp)
.LEA4:
/* 0EA4 */ addiu  $sp, $sp, 0x28
/* 0EA8 */ jr     $ra
/* 0EAC */ nop

# export 3
glabel DFP_ObjCreator_print
/* 0EB0 */ sw     $a0, 0x0($sp)
/* 0EB4 */ sw     $a1, 0x4($sp)
/* 0EB8 */ sw     $a2, 0x8($sp)
/* 0EBC */ sw     $a3, 0xC($sp)
/* 0EC0 */ jr     $ra
/* 0EC4 */ nop

# export 4
glabel DFP_ObjCreator_free
/* 0EC8 */ lui    $gp, 0x0
/* 0ECC */ ori    $gp, $gp, 0x0
/* 0ED0 */ nop
/* 0ED4 */ addiu  $sp, $sp, -0x28
/* 0ED8 */ sw     $ra, 0x1C($sp)
/* 0EDC */ sw     $gp, 0x18($sp)
/* 0EE0 */ bnez   $a1, .LF10
/* 0EE4 */ lw     $v0, 0xB8($a0)
/* 0EE8 */ lw     $a0, 0x0($v0)
/* 0EEC */ beql   $a0, $zero, .LF14
/* 0EF0 */ lw     $ra, 0x1C($sp)
/* 0EF4 */ lw     $t9, GOT_func_80022338($gp)
/* 0EF8 */ sw     $v0, 0x24($sp)
/* 0EFC */ jalr   $t9
/* 0F00 */ nop
/* 0F04 */ lw     $v0, 0x24($sp)
/* 0F08 */ lw     $gp, 0x18($sp)
/* 0F0C */ sw     $zero, 0x0($v0)
.LF10:
/* 0F10 */ lw     $ra, 0x1C($sp)
.LF14:
/* 0F14 */ addiu  $sp, $sp, 0x28
/* 0F18 */ jr     $ra
/* 0F1C */ nop

# export 5
glabel DFP_ObjCreator_getModelFlags
/* 0F20 */ sw     $a0, 0x0($sp)
/* 0F24 */ or     $v0, $zero, $zero
/* 0F28 */ jr     $ra
/* 0F2C */ nop

# export 6
glabel DFP_ObjCreator_getStateSize
/* 0F30 */ sw     $a0, 0x0($sp)
/* 0F34 */ sw     $a1, 0x4($sp)
/* 0F38 */ addiu  $v0, $zero, 0x1C
/* 0F3C */ jr     $ra
/* 0F40 */ nop
/* 0F44 */ nop
/* 0F48 */ nop
/* 0F4C */ nop

dll_rodata
jtbl_0:
    .gpword .L9A0
    .gpword .LCA4
    .gpword .L364
    .gpword .L594
    .gpword .LC4
    .gpword .LCA4
    .gpword .L7AC
ro_1C:
    .word 0x3ED70A3D  # 0.42f
ro_20:
    .word 0xBED70A3D  # -0.42f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
