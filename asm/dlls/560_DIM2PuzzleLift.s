# DLL 560 (id 0x815F): DIM2PuzzleLift (objects: DIM2PuzzleLift)
# text 0x670, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM2PuzzleLift_ctor
dll_dtor   DIM2PuzzleLift_dtor
dll_export DIM2PuzzleLift_setup  # 0
dll_export DIM2PuzzleLift_control  # 1
dll_export DIM2PuzzleLift_update  # 2
dll_export DIM2PuzzleLift_print  # 3
dll_export DIM2PuzzleLift_free  # 4
dll_export DIM2PuzzleLift_getModelFlags  # 5
dll_export DIM2PuzzleLift_getStateSize  # 6
dll_header_end

dll_got
got_import func_800147EC, 0x10
got_import func_80023914, 0x14
got_import gDLL_amsfx, 0x18
got_import func_80014670, 0x1C
got_import D_8008C958, 0x20
got_import func_80035000, 0x24
dll_gp_relocs
    .word DIM2PuzzleLift_setup
    .word DIM2PuzzleLift_control
    .word DIM2PuzzleLift_print
dll_data_relocs
dll_got_end

dll_text

glabel DIM2PuzzleLift_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2PuzzleLift_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2PuzzleLift_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ lb     $t6, 0x18($a1)
/* 0040 */ lw     $v1, 0xB8($a2)
/* 0044 */ sll    $t7, $t6, 8
/* 0048 */ sh     $t7, 0x0($a2)
/* 004C */ lw     $t9, GOT_func_800147EC($gp)
/* 0050 */ lh     $a0, 0x1E($a1)
/* 0054 */ sw     $a2, 0x28($sp)
/* 0058 */ jalr   $t9
/* 005C */ sw     $v1, 0x24($sp)
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $v1, 0x24($sp)
/* 0068 */ beqz   $v0, .L7C
/* 006C */ lw     $a2, 0x28($sp)
/* 0070 */ addiu  $t8, $zero, 0x2
/* 0074 */ b      .L84
/* 0078 */ sb     $t8, 0x8($v1)
.L7C:
/* 007C */ addiu  $t9, $zero, 0x1
/* 0080 */ sb     $t9, 0x8($v1)
.L84:
/* 0084 */ lhu    $t0, 0xB0($a2)
/* 0088 */ ori    $t1, $t0, 0x2000
/* 008C */ sh     $t1, 0xB0($a2)
/* 0090 */ lw     $ra, 0x1C($sp)
/* 0094 */ jr     $ra
/* 0098 */ addiu  $sp, $sp, 0x28

# export 1
glabel DIM2PuzzleLift_control
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x40
/* 00AC */ sw     $ra, 0x2C($sp)
/* 00B0 */ sw     $gp, 0x28($sp)
/* 00B4 */ sw     $s0, 0x24($sp)
/* 00B8 */ sw     $a0, 0x40($sp)
/* 00BC */ lw     $t9, GOT_func_80023914($gp)
/* 00C0 */ lw     $t6, 0x40($sp)
/* 00C4 */ jalr   $t9
/* 00C8 */ lw     $s0, 0xB8($t6)
/* 00CC */ lw     $t7, 0x40($sp)
/* 00D0 */ lw     $gp, 0x28($sp)
/* 00D4 */ or     $t0, $zero, $zero
/* 00D8 */ lw     $t8, 0x4C($t7)
/* 00DC */ or     $v1, $zero, $zero
/* 00E0 */ sw     $t8, 0x38($sp)
/* 00E4 */ lw     $a2, 0x58($t7)
/* 00E8 */ lb     $a1, 0x10F($a2)
/* 00EC */ or     $a0, $a2, $zero
/* 00F0 */ blezl  $a1, .L120
/* 00F4 */ lbu    $v0, 0x8($s0)
.LF8:
/* 00F8 */ lw     $t9, 0x100($a0)
/* 00FC */ addiu  $v1, $v1, 0x1
/* 0100 */ slt    $at, $v1, $a1
/* 0104 */ bne    $v0, $t9, .L114
/* 0108 */ nop
/* 010C */ b      .L11C
/* 0110 */ addiu  $t0, $zero, 0x1
.L114:
/* 0114 */ bnez   $at, .LF8
/* 0118 */ addiu  $a0, $a0, 0x4
.L11C:
/* 011C */ lbu    $v0, 0x8($s0)
.L120:
/* 0120 */ addiu  $at, $zero, 0x1
/* 0124 */ beq    $v0, $at, .L14C
/* 0128 */ addiu  $at, $zero, 0x2
/* 012C */ beq    $v0, $at, .L26C
/* 0130 */ addiu  $at, $zero, 0x3
/* 0134 */ beq    $v0, $at, .L3B4
/* 0138 */ addiu  $at, $zero, 0x4
/* 013C */ beql   $v0, $at, .L494
/* 0140 */ lui    $at, 0xBFC0
/* 0144 */ b      .L5CC
/* 0148 */ lw     $ra, 0x2C($sp)
.L14C:
/* 014C */ lw     $a0, 0x4($s0)
/* 0150 */ beqz   $a0, .L180
/* 0154 */ nop
/* 0158 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 015C */ sw     $t0, 0x30($sp)
/* 0160 */ lw     $t1, 0x0($t1)
/* 0164 */ lw     $t2, 0x0($t1)
/* 0168 */ lw     $t9, 0x1C($t2)  # gDLL_amsfx[6]
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x28($sp)
/* 0178 */ lw     $t0, 0x30($sp)
/* 017C */ sw     $zero, 0x4($s0)
.L180:
/* 0180 */ bnez   $t0, .L190
/* 0184 */ addiu  $v1, $zero, 0x1
/* 0188 */ b      .L1FC
/* 018C */ sb     $v1, 0xA($s0)
.L190:
/* 0190 */ lbu    $t3, 0xA($s0)
/* 0194 */ beqz   $t3, .L1FC
/* 0198 */ nop
/* 019C */ lbu    $t4, 0x9($s0)
/* 01A0 */ beqz   $t4, .L1FC
/* 01A4 */ nop
/* 01A8 */ lw     $t5, 0x4($s0)
/* 01AC */ bnel   $t5, $zero, .L1F0
/* 01B0 */ mtc1   $zero, $f4
/* 01B4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 01B8 */ sw     $zero, 0x10($sp)
/* 01BC */ sw     $zero, 0x14($sp)
/* 01C0 */ lw     $t6, 0x0($t6)
/* 01C4 */ sw     $zero, 0x18($sp)
/* 01C8 */ lw     $a0, 0x40($sp)
/* 01CC */ lw     $t8, 0x0($t6)
/* 01D0 */ addiu  $a1, $zero, 0x3FA
/* 01D4 */ addiu  $a2, $zero, 0x7F
/* 01D8 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 01DC */ addiu  $a3, $s0, 0x4
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x28($sp)
/* 01EC */ mtc1   $zero, $f4
.L1F0:
/* 01F0 */ addiu  $t7, $zero, 0x4
/* 01F4 */ sb     $t7, 0x8($s0)
/* 01F8 */ swc1   $f4, 0x0($s0)
.L1FC:
/* 01FC */ lw     $t9, GOT_func_800147EC($gp)
/* 0200 */ lw     $t1, 0x38($sp)
/* 0204 */ jalr   $t9
/* 0208 */ lh     $a0, 0x20($t1)
/* 020C */ beqz   $v0, .L5C8
/* 0210 */ lw     $gp, 0x28($sp)
/* 0214 */ lw     $t2, 0x4($s0)
/* 0218 */ bnel   $t2, $zero, .L25C
/* 021C */ mtc1   $zero, $f6
/* 0220 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0224 */ sw     $zero, 0x10($sp)
/* 0228 */ sw     $zero, 0x14($sp)
/* 022C */ lw     $t3, 0x0($t3)
/* 0230 */ sw     $zero, 0x18($sp)
/* 0234 */ lw     $a0, 0x40($sp)
/* 0238 */ lw     $t4, 0x0($t3)
/* 023C */ addiu  $a1, $zero, 0x3FA
/* 0240 */ addiu  $a2, $zero, 0x7F
/* 0244 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0248 */ addiu  $a3, $s0, 0x4
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x28($sp)
/* 0258 */ mtc1   $zero, $f6
.L25C:
/* 025C */ addiu  $t5, $zero, 0x4
/* 0260 */ sb     $t5, 0x8($s0)
/* 0264 */ b      .L5C8
/* 0268 */ swc1   $f6, 0x0($s0)
.L26C:
/* 026C */ lw     $a0, 0x4($s0)
/* 0270 */ beql   $a0, $zero, .L2A4
/* 0274 */ lbu    $t7, 0x9($s0)
/* 0278 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 027C */ sw     $t0, 0x30($sp)
/* 0280 */ lw     $t6, 0x0($t6)
/* 0284 */ lw     $t8, 0x0($t6)
/* 0288 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ lw     $t0, 0x30($sp)
/* 029C */ sw     $zero, 0x4($s0)
/* 02A0 */ lbu    $t7, 0x9($s0)
.L2A4:
/* 02A4 */ beqz   $t7, .L328
/* 02A8 */ nop
/* 02AC */ bnel   $t0, $zero, .L5CC
/* 02B0 */ lw     $ra, 0x2C($sp)
/* 02B4 */ lw     $t1, 0x4($s0)
/* 02B8 */ bnel   $t1, $zero, .L2FC
/* 02BC */ mtc1   $zero, $f8
/* 02C0 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 02C4 */ sw     $zero, 0x10($sp)
/* 02C8 */ sw     $zero, 0x14($sp)
/* 02CC */ lw     $t2, 0x0($t2)
/* 02D0 */ sw     $zero, 0x18($sp)
/* 02D4 */ lw     $a0, 0x40($sp)
/* 02D8 */ lw     $t3, 0x0($t2)
/* 02DC */ addiu  $a1, $zero, 0x3FA
/* 02E0 */ addiu  $a2, $zero, 0x7F
/* 02E4 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02E8 */ addiu  $a3, $s0, 0x4
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ lw     $gp, 0x28($sp)
/* 02F8 */ mtc1   $zero, $f8
.L2FC:
/* 02FC */ addiu  $t4, $zero, 0x3
/* 0300 */ sb     $t4, 0x8($s0)
/* 0304 */ sb     $zero, 0x9($s0)
/* 0308 */ swc1   $f8, 0x0($s0)
/* 030C */ lw     $t9, GOT_func_80014670($gp)
/* 0310 */ lw     $t5, 0x38($sp)
/* 0314 */ or     $a1, $zero, $zero
/* 0318 */ jalr   $t9
/* 031C */ lh     $a0, 0x1E($t5)
/* 0320 */ b      .L5C8
/* 0324 */ lw     $gp, 0x28($sp)
.L328:
/* 0328 */ lw     $t9, GOT_func_800147EC($gp)
/* 032C */ lw     $t6, 0x38($sp)
/* 0330 */ jalr   $t9
/* 0334 */ lh     $a0, 0x20($t6)
/* 0338 */ bnez   $v0, .L5C8
/* 033C */ lw     $gp, 0x28($sp)
/* 0340 */ lw     $t8, 0x4($s0)
/* 0344 */ bnel   $t8, $zero, .L388
/* 0348 */ mtc1   $zero, $f10
/* 034C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0350 */ sw     $zero, 0x10($sp)
/* 0354 */ sw     $zero, 0x14($sp)
/* 0358 */ lw     $t7, 0x0($t7)
/* 035C */ sw     $zero, 0x18($sp)
/* 0360 */ lw     $a0, 0x40($sp)
/* 0364 */ lw     $t1, 0x0($t7)
/* 0368 */ addiu  $a1, $zero, 0x3FA
/* 036C */ addiu  $a2, $zero, 0x7F
/* 0370 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0374 */ addiu  $a3, $s0, 0x4
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x28($sp)
/* 0384 */ mtc1   $zero, $f10
.L388:
/* 0388 */ addiu  $t2, $zero, 0x3
/* 038C */ sb     $t2, 0x8($s0)
/* 0390 */ sb     $zero, 0x9($s0)
/* 0394 */ swc1   $f10, 0x0($s0)
/* 0398 */ lw     $t9, GOT_func_80014670($gp)
/* 039C */ lw     $t3, 0x38($sp)
/* 03A0 */ or     $a1, $zero, $zero
/* 03A4 */ jalr   $t9
/* 03A8 */ lh     $a0, 0x1E($t3)
/* 03AC */ b      .L5C8
/* 03B0 */ lw     $gp, 0x28($sp)
.L3B4:
/* 03B4 */ lui    $at, 0x3FC0
/* 03B8 */ mtc1   $at, $f2
/* 03BC */ lw     $v0, GOT_D_8008C958($gp)
/* 03C0 */ lw     $at, GOT_ro($gp)
/* 03C4 */ lwc1   $f6, 0x0($s0)
/* 03C8 */ lwc1   $f18, 0x0($v0)
/* 03CC */ lwc1   $f16, %lo(ro_0)($at)
/* 03D0 */ mul.s  $f4, $f16, $f18
/* 03D4 */ add.s  $f8, $f6, $f4
/* 03D8 */ swc1   $f8, 0x0($s0)
/* 03DC */ lwc1   $f0, 0x0($s0)
/* 03E0 */ c.lt.s $f2, $f0
/* 03E4 */ nop
/* 03E8 */ bc1fl  .L3FC
/* 03EC */ lwc1   $f16, 0x0($v0)
/* 03F0 */ swc1   $f2, 0x0($s0)
/* 03F4 */ lwc1   $f0, 0x0($s0)
/* 03F8 */ lwc1   $f16, 0x0($v0)
.L3FC:
/* 03FC */ lw     $t4, 0x40($sp)
/* 0400 */ mul.s  $f18, $f0, $f16
/* 0404 */ lwc1   $f10, 0x10($t4)
/* 0408 */ add.s  $f6, $f10, $f18
/* 040C */ swc1   $f6, 0x10($t4)
/* 0410 */ lw     $t5, 0x38($sp)
/* 0414 */ lwc1   $f4, 0xC($t5)
/* 0418 */ c.lt.s $f4, $f6
/* 041C */ nop
/* 0420 */ bc1fl  .L5CC
/* 0424 */ lw     $ra, 0x2C($sp)
/* 0428 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 042C */ sw     $zero, 0x10($sp)
/* 0430 */ sw     $zero, 0x14($sp)
/* 0434 */ lw     $t6, 0x0($t6)
/* 0438 */ sw     $zero, 0x18($sp)
/* 043C */ sw     $t0, 0x30($sp)
/* 0440 */ lw     $t8, 0x0($t6)
/* 0444 */ or     $a0, $t4, $zero
/* 0448 */ addiu  $a1, $zero, 0x3FB
/* 044C */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0450 */ addiu  $a2, $zero, 0x7F
/* 0454 */ or     $a3, $zero, $zero
/* 0458 */ jalr   $t9
/* 045C */ nop
/* 0460 */ lw     $t7, 0x38($sp)
/* 0464 */ lw     $t1, 0x40($sp)
/* 0468 */ lw     $t0, 0x30($sp)
/* 046C */ lwc1   $f8, 0xC($t7)
/* 0470 */ lw     $gp, 0x28($sp)
/* 0474 */ addiu  $v1, $zero, 0x1
/* 0478 */ swc1   $f8, 0x10($t1)
/* 047C */ beqz   $t0, .L5C8
/* 0480 */ sb     $v1, 0x8($s0)
/* 0484 */ sb     $v1, 0x9($s0)
/* 0488 */ b      .L5C8
/* 048C */ sb     $zero, 0xA($s0)
/* 0490 */ lui    $at, 0xBFC0
.L494:
/* 0494 */ mtc1   $at, $f2
/* 0498 */ lw     $v0, GOT_D_8008C958($gp)
/* 049C */ lw     $at, GOT_ro($gp)
/* 04A0 */ lwc1   $f4, 0x0($s0)
/* 04A4 */ lwc1   $f10, 0x0($v0)
/* 04A8 */ lwc1   $f16, %lo(ro_4)($at)
/* 04AC */ mul.s  $f18, $f16, $f10
/* 04B0 */ add.s  $f6, $f4, $f18
/* 04B4 */ swc1   $f6, 0x0($s0)
/* 04B8 */ lwc1   $f0, 0x0($s0)
/* 04BC */ c.lt.s $f0, $f2
/* 04C0 */ nop
/* 04C4 */ bc1fl  .L4D8
/* 04C8 */ lwc1   $f16, 0x0($v0)
/* 04CC */ swc1   $f2, 0x0($s0)
/* 04D0 */ lwc1   $f0, 0x0($s0)
/* 04D4 */ lwc1   $f16, 0x0($v0)
.L4D8:
/* 04D8 */ lw     $t2, 0x40($sp)
/* 04DC */ lw     $at, GOT_ro($gp)
/* 04E0 */ mul.s  $f10, $f0, $f16
/* 04E4 */ lwc1   $f8, 0x10($t2)
/* 04E8 */ add.s  $f4, $f8, $f10
/* 04EC */ swc1   $f4, 0x10($t2)
/* 04F0 */ lw     $t3, 0x38($sp)
/* 04F4 */ lwc1   $f6, %lo(ro_8)($at)
/* 04F8 */ lwc1   $f18, 0xC($t3)
/* 04FC */ sub.s  $f16, $f18, $f6
/* 0500 */ c.lt.s $f4, $f16
/* 0504 */ nop
/* 0508 */ bc1fl  .L588
/* 050C */ lbu    $t3, 0x9($s0)
/* 0510 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 0514 */ sw     $zero, 0x10($sp)
/* 0518 */ sw     $zero, 0x14($sp)
/* 051C */ lw     $t5, 0x0($t5)
/* 0520 */ sw     $zero, 0x18($sp)
/* 0524 */ or     $a0, $t2, $zero
/* 0528 */ lw     $t4, 0x0($t5)
/* 052C */ addiu  $a1, $zero, 0x3FB
/* 0530 */ addiu  $a2, $zero, 0x7F
/* 0534 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0538 */ or     $a3, $zero, $zero
/* 053C */ jalr   $t9
/* 0540 */ nop
/* 0544 */ lw     $gp, 0x28($sp)
/* 0548 */ lw     $t6, 0x38($sp)
/* 054C */ lw     $t8, 0x40($sp)
/* 0550 */ lw     $at, GOT_ro($gp)
/* 0554 */ lwc1   $f8, 0xC($t6)
/* 0558 */ addiu  $t7, $zero, 0x2
/* 055C */ lwc1   $f10, %lo(ro_C)($at)
/* 0560 */ addiu  $a1, $zero, 0x1
/* 0564 */ sub.s  $f18, $f8, $f10
/* 0568 */ swc1   $f18, 0x10($t8)
/* 056C */ sb     $t7, 0x8($s0)
/* 0570 */ lw     $t9, GOT_func_80014670($gp)
/* 0574 */ lw     $t1, 0x38($sp)
/* 0578 */ jalr   $t9
/* 057C */ lh     $a0, 0x1E($t1)
/* 0580 */ lw     $gp, 0x28($sp)
/* 0584 */ lbu    $t3, 0x9($s0)
.L588:
/* 0588 */ bnel   $t3, $zero, .L5CC
/* 058C */ lw     $ra, 0x2C($sp)
/* 0590 */ lw     $t9, GOT_func_800147EC($gp)
/* 0594 */ lw     $t2, 0x38($sp)
/* 0598 */ jalr   $t9
/* 059C */ lh     $a0, 0x20($t2)
/* 05A0 */ bnez   $v0, .L5C8
/* 05A4 */ lw     $gp, 0x28($sp)
/* 05A8 */ addiu  $t5, $zero, 0x3
/* 05AC */ sb     $t5, 0x8($s0)
/* 05B0 */ lw     $t9, GOT_func_80014670($gp)
/* 05B4 */ lw     $t4, 0x38($sp)
/* 05B8 */ or     $a1, $zero, $zero
/* 05BC */ jalr   $t9
/* 05C0 */ lh     $a0, 0x1E($t4)
/* 05C4 */ lw     $gp, 0x28($sp)
.L5C8:
/* 05C8 */ lw     $ra, 0x2C($sp)
.L5CC:
/* 05CC */ lw     $s0, 0x24($sp)
/* 05D0 */ addiu  $sp, $sp, 0x40
/* 05D4 */ jr     $ra
/* 05D8 */ nop

# export 2
glabel DIM2PuzzleLift_update
/* 05DC */ sw     $a0, 0x0($sp)
/* 05E0 */ jr     $ra
/* 05E4 */ nop

# export 3
glabel DIM2PuzzleLift_print
/* 05E8 */ lui    $gp, 0x0
/* 05EC */ ori    $gp, $gp, 0x0
/* 05F0 */ nop
/* 05F4 */ addiu  $sp, $sp, -0x28
/* 05F8 */ sw     $ra, 0x24($sp)
/* 05FC */ sw     $gp, 0x20($sp)
/* 0600 */ lb     $t6, 0x3F($sp)
/* 0604 */ lw     $t7, 0x38($sp)
/* 0608 */ lui    $at, 0x3F80
/* 060C */ beql   $t6, $zero, .L630
/* 0610 */ lw     $ra, 0x24($sp)
/* 0614 */ lw     $t9, GOT_func_80035000($gp)
/* 0618 */ mtc1   $at, $f18
/* 061C */ sw     $t7, 0x10($sp)
/* 0620 */ jalr   $t9
/* 0624 */ swc1   $f18, 0x14($sp)
/* 0628 */ lw     $gp, 0x20($sp)
/* 062C */ lw     $ra, 0x24($sp)
.L630:
/* 0630 */ addiu  $sp, $sp, 0x28
/* 0634 */ jr     $ra
/* 0638 */ nop

# export 4
glabel DIM2PuzzleLift_free
/* 063C */ sw     $a0, 0x0($sp)
/* 0640 */ sw     $a1, 0x4($sp)
/* 0644 */ jr     $ra
/* 0648 */ nop

# export 5
glabel DIM2PuzzleLift_getModelFlags
/* 064C */ sw     $a0, 0x0($sp)
/* 0650 */ or     $v0, $zero, $zero
/* 0654 */ jr     $ra
/* 0658 */ nop

# export 6
glabel DIM2PuzzleLift_getStateSize
/* 065C */ sw     $a0, 0x0($sp)
/* 0660 */ sw     $a1, 0x4($sp)
/* 0664 */ addiu  $v0, $zero, 0xC
/* 0668 */ jr     $ra
/* 066C */ nop

dll_rodata
ro_0:
    .word 0x3CA3D70A  # 0.02f
ro_4:
    .word 0xBCA3D70A  # -0.02f
ro_8:
    .word 0x436B8000  # 235.5f
ro_C:
    .word 0x436B8000  # 235.5f
