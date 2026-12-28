# DLL 421 (id 0x80D4): DFcradle (objects: DFcradle)
# text 0xA50, rodata 0x30, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DFcradle_ctor
dll_dtor   DFcradle_dtor
dll_export DFcradle_setup  # 0
dll_export DFcradle_control  # 1
dll_export DFcradle_update  # 2
dll_export DFcradle_print  # 3
dll_export DFcradle_free  # 4
dll_export DFcradle_getModelFlags  # 5
dll_export DFcradle_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_curves, 0x10
got_import mmAlloc, 0x14
got_import curveEvalHermite, 0x18
got_import curveCoefHermite, 0x1C
got_import curveMoveInit, 0x20
got_import bitTableGet, 0x24
got_import objFindByPlacementId, 0x28
got_import mathRnd, 0x2C
got_import gDLL_amsfx, 0x30
got_import objGetPlayer, 0x34
got_import bitTableSet, 0x38
got_import objGetGroup, 0x3C
got_import D_8008C958, 0x40
got_import vec3fDistance, 0x44
got_import curveMoveAdvance, 0x48
got_import arctan2f, 0x4C
got_import objDrawModel, 0x50
dll_gp_relocs
    .word DFcradle_setup
    .word DFcradle_control
    .word DFcradle_print
    .word DFcradle_getZone
dll_data_relocs
dll_got_end

dll_text

glabel DFcradle_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFcradle_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFcradle_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sw     $s0, 0x1C($sp)
/* 0034 */ sw     $a2, 0x48($sp)
/* 0038 */ addiu  $a3, $sp, 0x38
/* 003C */ lw     $t6, GOT_data($gp)
/* 0040 */ lw     $s0, 0xB8($a0)
/* 0044 */ addiu  $t8, $zero, 0x1
/* 0048 */ addiu  $t6, $t6, %lo(data_18)
/* 004C */ lw     $at, 0x0($t6)
/* 0050 */ lw     $t6, GOT_gDLL_curves($gp)
/* 0054 */ addiu  $t7, $zero, -0x1
/* 0058 */ sw     $at, 0x0($a3)
/* 005C */ lbu    $t0, 0x18($a1)
/* 0060 */ lw     $a2, 0x14($a0)
/* 0064 */ lwc1   $f14, 0x10($a0)
/* 0068 */ sll    $t1, $t0, 8
/* 006C */ sh     $t1, 0x4($a0)
/* 0070 */ lbu    $t2, 0x19($a1)
/* 0074 */ lwc1   $f12, 0xC($a0)
/* 0078 */ sll    $t3, $t2, 8
/* 007C */ sh     $t3, 0x2($a0)
/* 0080 */ lbu    $t4, 0x1A($a1)
/* 0084 */ sll    $t5, $t4, 8
/* 0088 */ sh     $t5, 0x0($a0)
/* 008C */ lw     $t6, 0x0($t6)
/* 0090 */ sw     $t7, 0x14($sp)
/* 0094 */ sw     $t8, 0x10($sp)
/* 0098 */ lw     $t9, 0x0($t6)
/* 009C */ lw     $t9, 0x14($t9)  # gDLL_curves[4]
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x20($sp)
/* 00AC */ beqz   $v0, .L1A0
/* 00B0 */ or     $a0, $v0, $zero
/* 00B4 */ lw     $t0, GOT_gDLL_curves($gp)
/* 00B8 */ lw     $t0, 0x0($t0)
/* 00BC */ lw     $t1, 0x0($t0)
/* 00C0 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $gp, 0x20($sp)
/* 00D0 */ sw     $v0, 0x2C($sp)
/* 00D4 */ or     $a0, $v0, $zero
/* 00D8 */ lw     $t2, GOT_gDLL_curves($gp)
/* 00DC */ lw     $t2, 0x0($t2)
/* 00E0 */ lw     $t3, 0x0($t2)
/* 00E4 */ lw     $t9, 0x74($t3)  # gDLL_curves[28]
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x20($sp)
/* 00F4 */ addiu  $v1, $v0, -0x1
/* 00F8 */ sll    $t4, $v1, 2
/* 00FC */ lw     $t9, GOT_mmAlloc($gp)
/* 0100 */ sll    $a0, $t4, 2
/* 0104 */ subu   $a0, $a0, $t4
/* 0108 */ sll    $t5, $a0, 2
/* 010C */ sw     $t4, 0x30($sp)
/* 0110 */ or     $a0, $t5, $zero
/* 0114 */ addiu  $a1, $zero, 0xFF
/* 0118 */ jalr   $t9
/* 011C */ or     $a2, $zero, $zero
/* 0120 */ lw     $gp, 0x20($sp)
/* 0124 */ sw     $v0, 0xA0($s0)
/* 0128 */ lw     $v1, 0x30($sp)
/* 012C */ lw     $t7, GOT_curveEvalHermite($gp)
/* 0130 */ lw     $t6, GOT_curveCoefHermite($gp)
/* 0134 */ sll    $t8, $v1, 2
/* 0138 */ addu   $a2, $v0, $t8
/* 013C */ lw     $t0, GOT_gDLL_curves($gp)
/* 0140 */ addu   $a3, $a2, $t8
/* 0144 */ sw     $a2, 0xA4($s0)
/* 0148 */ sw     $a3, 0xA8($s0)
/* 014C */ sw     $v0, 0x84($s0)
/* 0150 */ sw     $a2, 0x88($s0)
/* 0154 */ sw     $a3, 0x8C($s0)
/* 0158 */ sw     $zero, 0x80($s0)
/* 015C */ sw     $t7, 0x94($s0)
/* 0160 */ sw     $t6, 0x98($s0)
/* 0164 */ lw     $t0, 0x0($t0)
/* 0168 */ sw     $zero, 0x10($sp)
/* 016C */ lw     $a0, 0x2C($sp)
/* 0170 */ lw     $t1, 0x0($t0)
/* 0174 */ or     $a1, $v0, $zero
/* 0178 */ lw     $t9, 0x78($t1)  # gDLL_curves[29]
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x20($sp)
/* 0188 */ sw     $v0, 0x90($s0)
/* 018C */ or     $a0, $s0, $zero
/* 0190 */ lw     $t9, GOT_curveMoveInit($gp)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x20($sp)
.L1A0:
/* 01A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 01A4 */ addiu  $a0, $zero, 0x19
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lw     $gp, 0x20($sp)
/* 01B4 */ mtc1   $zero, $f4
/* 01B8 */ addiu  $t2, $zero, 0x1
/* 01BC */ sb     $v0, 0xB4($s0)
/* 01C0 */ sb     $t2, 0xB5($s0)
/* 01C4 */ sb     $zero, 0xB6($s0)
/* 01C8 */ sb     $zero, 0xB8($s0)
/* 01CC */ swc1   $f4, 0x9C($s0)
/* 01D0 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 01D4 */ addiu  $a0, $zero, 0x208E
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x20($sp)
/* 01E4 */ lwc1   $f6, 0x20($v0)
/* 01E8 */ lwc1   $f16, 0x18($v0)
/* 01EC */ lw     $at, GOT_ro($gp)
/* 01F0 */ addiu  $a0, $zero, 0x208F
/* 01F4 */ lwc1   $f8, %lo(ro_0)($at)
/* 01F8 */ mul.s  $f10, $f6, $f8
/* 01FC */ add.s  $f18, $f16, $f10
/* 0200 */ swc1   $f18, 0xAC($s0)
/* 0204 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 0208 */ jalr   $t9
/* 020C */ nop
/* 0210 */ lw     $gp, 0x20($sp)
/* 0214 */ lwc1   $f4, 0x20($v0)
/* 0218 */ lwc1   $f16, 0x18($v0)
/* 021C */ lw     $at, GOT_ro($gp)
/* 0220 */ lwc1   $f6, %lo(ro_4)($at)
/* 0224 */ mul.s  $f8, $f4, $f6
/* 0228 */ add.s  $f10, $f16, $f8
/* 022C */ swc1   $f10, 0xB0($s0)
/* 0230 */ lw     $ra, 0x24($sp)
/* 0234 */ lw     $s0, 0x1C($sp)
/* 0238 */ jr     $ra
/* 023C */ addiu  $sp, $sp, 0x40

# export 1
glabel DFcradle_control
/* 0240 */ lui    $gp, 0x0
/* 0244 */ ori    $gp, $gp, 0x0
/* 0248 */ nop
/* 024C */ addiu  $sp, $sp, -0x80
/* 0250 */ sw     $ra, 0x34($sp)
/* 0254 */ sw     $gp, 0x30($sp)
/* 0258 */ sw     $s1, 0x2C($sp)
/* 025C */ sw     $s0, 0x28($sp)
/* 0260 */ sw     $a0, 0x80($sp)
/* 0264 */ lw     $t6, 0x80($sp)
/* 0268 */ lw     $s1, 0xB8($t6)
/* 026C */ lb     $t7, 0xB4($s1)
/* 0270 */ beqz   $t7, .L8AC
/* 0274 */ nop
/* 0278 */ lb     $v0, 0xB8($s1)
/* 027C */ addiu  $t8, $v0, -0x1
/* 0280 */ bgez   $v0, .L304
/* 0284 */ sb     $t8, 0xB8($s1)
/* 0288 */ lw     $t9, GOT_mathRnd($gp)
/* 028C */ or     $a0, $zero, $zero
/* 0290 */ addiu  $a1, $zero, 0x2
/* 0294 */ jalr   $t9
/* 0298 */ nop
/* 029C */ lw     $gp, 0x30($sp)
/* 02A0 */ sll    $t9, $v0, 1
/* 02A4 */ lw     $a0, 0x80($sp)
/* 02A8 */ lw     $t1, GOT_data($gp)
/* 02AC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 02B0 */ addiu  $a2, $zero, 0x7F
/* 02B4 */ addiu  $t1, $t1, %lo(data_0)
/* 02B8 */ addu   $t2, $t9, $t1
/* 02BC */ lhu    $a1, 0x0($t2)
/* 02C0 */ lw     $t3, 0x0($t3)
/* 02C4 */ sw     $zero, 0x18($sp)
/* 02C8 */ sw     $zero, 0x14($sp)
/* 02CC */ sw     $zero, 0x10($sp)
/* 02D0 */ lw     $t4, 0x0($t3)
/* 02D4 */ or     $a3, $zero, $zero
/* 02D8 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ lw     $gp, 0x30($sp)
/* 02E8 */ addiu  $a0, $zero, 0x28
/* 02EC */ addiu  $a1, $zero, 0x3C
/* 02F0 */ lw     $t9, GOT_mathRnd($gp)
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x30($sp)
/* 0300 */ sb     $v0, 0xB8($s1)
.L304:
/* 0304 */ lbu    $v1, 0xB6($s1)
/* 0308 */ beqz   $v1, .L314
/* 030C */ addiu  $t5, $v1, -0x1
/* 0310 */ sb     $t5, 0xB6($s1)
.L314:
/* 0314 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x30($sp)
/* 0324 */ beqz   $v0, .L8F4
/* 0328 */ or     $s0, $v0, $zero
/* 032C */ lw     $t9, GOT_text($gp)
/* 0330 */ lw     $a0, 0x80($sp)
/* 0334 */ lw     $a1, 0x18($v0)
/* 0338 */ addiu  $t9, $t9, %lo(DFcradle_getZone)
/* 033C */ lw     $a2, 0x20($v0)
/* 0340 */ jalr   $t9
/* 0344 */ addiu  $a3, $zero, 0x1
/* 0348 */ lw     $gp, 0x30($sp)
/* 034C */ lw     $a0, 0x80($sp)
/* 0350 */ sb     $v0, 0x69($sp)
/* 0354 */ lw     $t9, GOT_text($gp)
/* 0358 */ or     $a3, $zero, $zero
/* 035C */ lw     $a2, 0x20($a0)
/* 0360 */ addiu  $t9, $t9, %lo(DFcradle_getZone)
/* 0364 */ jalr   $t9
/* 0368 */ lw     $a1, 0x18($a0)
/* 036C */ lbu    $a1, 0x69($sp)
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ lw     $a2, 0x80($sp)
/* 0378 */ slt    $at, $a1, $v0
/* 037C */ beqz   $at, .L394
/* 0380 */ andi   $t7, $v0, 0xFF
/* 0384 */ lb     $a0, 0xB5($s1)
/* 0388 */ slt    $t6, $zero, $a0
/* 038C */ bnez   $t6, .L3AC
/* 0390 */ or     $a0, $t6, $zero
.L394:
/* 0394 */ slt    $a0, $t7, $a1
/* 0398 */ beql   $a0, $zero, .L3B0
/* 039C */ lwc1   $f4, 0x18($a2)
/* 03A0 */ lb     $a0, 0xB5($s1)
/* 03A4 */ slti   $t8, $a0, 0x0
/* 03A8 */ or     $a0, $t8, $zero
.L3AC:
/* 03AC */ lwc1   $f4, 0x18($a2)
.L3B0:
/* 03B0 */ lwc1   $f6, 0x18($s0)
/* 03B4 */ andi   $a1, $v0, 0xFF
/* 03B8 */ sub.s  $f8, $f4, $f6
/* 03BC */ swc1   $f8, 0x64($sp)
/* 03C0 */ lwc1   $f16, 0x1C($s0)
/* 03C4 */ lwc1   $f10, 0x1C($a2)
/* 03C8 */ lwc1   $f6, 0x64($sp)
/* 03CC */ lwc1   $f4, 0x20($s0)
/* 03D0 */ sub.s  $f0, $f10, $f16
/* 03D4 */ mul.s  $f8, $f6, $f6
/* 03D8 */ lwc1   $f18, 0x20($a2)
/* 03DC */ mul.s  $f10, $f0, $f0
/* 03E0 */ sub.s  $f2, $f18, $f4
/* 03E4 */ mul.s  $f18, $f2, $f2
/* 03E8 */ add.s  $f16, $f8, $f10
/* 03EC */ add.s  $f4, $f16, $f18
/* 03F0 */ swc1   $f4, 0x64($sp)
/* 03F4 */ lbu    $v1, 0xB6($s1)
/* 03F8 */ bnel   $v1, $zero, .L444
/* 03FC */ addiu  $at, $zero, 0xA
/* 0400 */ lbu    $t1, 0xB7($s1)
/* 0404 */ beql   $t1, $a1, .L444
/* 0408 */ addiu  $at, $zero, 0xA
/* 040C */ lw     $at, GOT_ro($gp)
/* 0410 */ addiu  $t3, $zero, 0xA
/* 0414 */ addiu  $t2, $zero, 0x28
/* 0418 */ lwc1   $f6, %lo(ro_8)($at)
/* 041C */ andi   $v1, $t3, 0xFF
/* 0420 */ c.lt.s $f4, $f6
/* 0424 */ nop
/* 0428 */ bc1fl  .L440
/* 042C */ sb     $t3, 0xB6($s1)
/* 0430 */ sb     $t2, 0xB6($s1)
/* 0434 */ b      .L440
/* 0438 */ andi   $v1, $t2, 0xFF
/* 043C */ sb     $t3, 0xB6($s1)
.L440:
/* 0440 */ addiu  $at, $zero, 0xA
.L444:
/* 0444 */ sb     $a1, 0xB7($s1)
/* 0448 */ bne    $v1, $at, .L4BC
/* 044C */ or     $v0, $v1, $zero
/* 0450 */ lw     $t4, 0x30($s0)
/* 0454 */ andi   $t9, $a0, 0xFF
/* 0458 */ beql   $a2, $t4, .L4C0
/* 045C */ slti   $at, $v0, 0xB
/* 0460 */ beql   $t9, $zero, .L4C0
/* 0464 */ slti   $at, $v0, 0xB
/* 0468 */ lb     $t5, 0xB5($s1)
/* 046C */ negu   $t6, $t5
/* 0470 */ sb     $t6, 0xB5($s1)
/* 0474 */ lb     $t7, 0xB5($s1)
/* 0478 */ blez   $t7, .L4A0
/* 047C */ nop
/* 0480 */ lw     $t9, GOT_bitTableSet($gp)
/* 0484 */ addiu  $a0, $zero, 0x1C
/* 0488 */ or     $a1, $zero, $zero
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $gp, 0x30($sp)
/* 0498 */ b      .L4BC
/* 049C */ lbu    $v0, 0xB6($s1)
.L4A0:
/* 04A0 */ lw     $t9, GOT_bitTableSet($gp)
/* 04A4 */ addiu  $a0, $zero, 0x1C
/* 04A8 */ addiu  $a1, $zero, 0x1
/* 04AC */ jalr   $t9
/* 04B0 */ nop
/* 04B4 */ lw     $gp, 0x30($sp)
/* 04B8 */ lbu    $v0, 0xB6($s1)
.L4BC:
/* 04BC */ slti   $at, $v0, 0xB
.L4C0:
/* 04C0 */ beql   $at, $zero, .L848
/* 04C4 */ sb     $zero, 0x52($sp)
/* 04C8 */ lw     $t9, GOT_objGetGroup($gp)
/* 04CC */ addiu  $a0, $zero, 0x1A
/* 04D0 */ addiu  $a1, $sp, 0x70
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $t8, 0x70($sp)
/* 04E0 */ lw     $gp, 0x30($sp)
/* 04E4 */ or     $t0, $v0, $zero
/* 04E8 */ blez   $t8, .L57C
/* 04EC */ or     $a2, $zero, $zero
/* 04F0 */ lui    $at, 0x43FA
/* 04F4 */ mtc1   $at, $f0
/* 04F8 */ or     $a0, $v0, $zero
/* 04FC */ lw     $a1, GOT_D_8008C958($gp)
/* 0500 */ lb     $t1, 0xB5($s1)
.L504:
/* 0504 */ lwc1   $f8, 0x9C($s1)
/* 0508 */ lw     $v1, 0x0($a0)
/* 050C */ mtc1   $t1, $f16
/* 0510 */ mul.s  $f10, $f8, $f0
/* 0514 */ lhu    $t2, 0xB0($v1)
/* 0518 */ lwc1   $f6, 0x0($a1)
/* 051C */ lh     $t5, 0x0($v1)
/* 0520 */ andi   $t3, $t2, 0x1
/* 0524 */ sll    $t4, $t3, 1
/* 0528 */ cvt.s.w $f18, $f16
/* 052C */ addiu  $t9, $t4, -0x1
/* 0530 */ mtc1   $t9, $f16
/* 0534 */ addiu  $a2, $a2, 0x1
/* 0538 */ addiu  $a0, $a0, 0x4
/* 053C */ mul.s  $f4, $f10, $f18
/* 0540 */ cvt.s.w $f10, $f16
/* 0544 */ mul.s  $f8, $f4, $f6
/* 0548 */ mtc1   $t5, $f4
/* 054C */ nop
/* 0550 */ cvt.s.w $f6, $f4
/* 0554 */ mul.s  $f18, $f8, $f10
/* 0558 */ sub.s  $f16, $f6, $f18
/* 055C */ trunc.w.s $f8, $f16
/* 0560 */ mfc1   $t7, $f8
/* 0564 */ nop
/* 0568 */ sh     $t7, 0x0($v1)
/* 056C */ lw     $t8, 0x70($sp)
/* 0570 */ slt    $at, $a2, $t8
/* 0574 */ bnel   $at, $zero, .L504
/* 0578 */ lb     $t1, 0xB5($s1)
.L57C:
/* 057C */ lw     $t9, GOT_bitTableGet($gp)
/* 0580 */ addiu  $a0, $zero, 0x1C
/* 0584 */ sw     $t0, 0x78($sp)
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ andi   $t1, $v0, 0xFF
/* 0594 */ lw     $gp, 0x30($sp)
/* 0598 */ lw     $t0, 0x78($sp)
/* 059C */ bnez   $t1, .L5B4
/* 05A0 */ andi   $v1, $v0, 0xFF
/* 05A4 */ lb     $t2, 0xB5($s1)
/* 05A8 */ bnez   $t2, .L5B4
/* 05AC */ nop
/* 05B0 */ or     $v1, $zero, $zero
.L5B4:
/* 05B4 */ beqz   $v1, .L5D0
/* 05B8 */ lw     $t9, 0x70($sp)
/* 05BC */ lb     $t3, 0xB5($s1)
/* 05C0 */ addiu  $at, $zero, -0x1
/* 05C4 */ bne    $t3, $at, .L5D0
/* 05C8 */ nop
/* 05CC */ or     $v1, $zero, $zero
.L5D0:
/* 05D0 */ beqz   $v1, .L614
/* 05D4 */ addiu  $a3, $zero, 0x2710
/* 05D8 */ lw     $at, GOT_ro($gp)
/* 05DC */ lwc1   $f0, 0x9C($s1)
/* 05E0 */ lb     $v0, 0xB5($s1)
/* 05E4 */ lwc1   $f10, %lo(ro_C)($at)
/* 05E8 */ negu   $t4, $v0
/* 05EC */ c.lt.s $f0, $f10
/* 05F0 */ nop
/* 05F4 */ bc1fl  .L6EC
/* 05F8 */ lui    $at, 0xC254
/* 05FC */ mtc1   $zero, $f2
/* 0600 */ sb     $t4, 0xB5($s1)
/* 0604 */ lb     $v0, 0xB5($s1)
/* 0608 */ swc1   $f2, 0x9C($s1)
/* 060C */ b      .L6E8
/* 0610 */ lwc1   $f0, 0x9C($s1)
.L614:
/* 0614 */ blez   $t9, .L684
/* 0618 */ or     $a2, $zero, $zero
/* 061C */ lw     $s0, 0x80($sp)
/* 0620 */ or     $v0, $t0, $zero
/* 0624 */ addiu  $s0, $s0, 0x18
.L628:
/* 0628 */ lw     $a1, 0x0($v0)
/* 062C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0630 */ sw     $a3, 0x4C($sp)
/* 0634 */ sw     $a2, 0x6C($sp)
/* 0638 */ sw     $v0, 0x40($sp)
/* 063C */ or     $a0, $s0, $zero
/* 0640 */ jalr   $t9
/* 0644 */ addiu  $a1, $a1, 0x18
/* 0648 */ trunc.w.s $f4, $f0
/* 064C */ lw     $a3, 0x4C($sp)
/* 0650 */ lw     $t6, 0x70($sp)
/* 0654 */ lw     $gp, 0x30($sp)
/* 0658 */ mfc1   $v1, $f4
/* 065C */ lw     $v0, 0x40($sp)
/* 0660 */ lw     $a2, 0x6C($sp)
/* 0664 */ slt    $at, $v1, $a3
/* 0668 */ beql   $at, $zero, .L678
/* 066C */ addiu  $a2, $a2, 0x1
/* 0670 */ or     $a3, $v1, $zero
/* 0674 */ addiu  $a2, $a2, 0x1
.L678:
/* 0678 */ slt    $at, $a2, $t6
/* 067C */ bnez   $at, .L628
/* 0680 */ addiu  $v0, $v0, 0x4
.L684:
/* 0684 */ slti   $at, $a3, 0x15
/* 0688 */ beql   $at, $zero, .L698
/* 068C */ slti   $at, $a3, 0x78
/* 0690 */ addiu  $a3, $zero, 0x14
/* 0694 */ slti   $at, $a3, 0x78
.L698:
/* 0698 */ bnel   $at, $zero, .L6A8
/* 069C */ mtc1   $a3, $f6
/* 06A0 */ addiu  $a3, $zero, 0x78
/* 06A4 */ mtc1   $a3, $f6
.L6A8:
/* 06A8 */ lui    $at, 0x41A0
/* 06AC */ mtc1   $at, $f16
/* 06B0 */ cvt.s.w $f18, $f6
/* 06B4 */ lw     $at, GOT_ro($gp)
/* 06B8 */ lwc1   $f10, %lo(ro_10)($at)
/* 06BC */ lui    $at, 0x42C8
/* 06C0 */ sub.s  $f8, $f18, $f16
/* 06C4 */ mtc1   $at, $f6
/* 06C8 */ lw     $at, GOT_ro($gp)
/* 06CC */ mul.s  $f4, $f8, $f10
/* 06D0 */ lwc1   $f16, %lo(ro_14)($at)
/* 06D4 */ div.s  $f18, $f4, $f6
/* 06D8 */ add.s  $f8, $f18, $f16
/* 06DC */ swc1   $f8, 0x9C($s1)
/* 06E0 */ lb     $v0, 0xB5($s1)
/* 06E4 */ lwc1   $f0, 0x9C($s1)
.L6E8:
/* 06E8 */ lui    $at, 0xC254
.L6EC:
/* 06EC */ mtc1   $at, $f10
/* 06F0 */ mtc1   $v0, $f6
/* 06F4 */ lui    $at, 0x4254
/* 06F8 */ mul.s  $f4, $f0, $f10
/* 06FC */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0700 */ or     $a0, $s1, $zero
/* 0704 */ cvt.s.w $f18, $f6
/* 0708 */ mul.s  $f16, $f4, $f18
/* 070C */ mtc1   $at, $f4
/* 0710 */ trunc.w.s $f8, $f16
/* 0714 */ mfc1   $v1, $f8
/* 0718 */ nop
/* 071C */ sll    $t8, $v1, 24
/* 0720 */ sra    $t1, $t8, 24
/* 0724 */ negu   $t2, $t1
/* 0728 */ mtc1   $t2, $f10
/* 072C */ sb     $t1, 0x52($sp)
/* 0730 */ cvt.s.w $f6, $f10
/* 0734 */ div.s  $f18, $f6, $f4
/* 0738 */ mfc1   $a1, $f18
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ beqz   $v0, .L7D4
/* 0748 */ lw     $gp, 0x30($sp)
/* 074C */ lb     $t3, 0xB5($s1)
/* 0750 */ mtc1   $zero, $f0
/* 0754 */ lw     $at, GOT_ro($gp)
/* 0758 */ negu   $t4, $t3
/* 075C */ sb     $t4, 0xB5($s1)
/* 0760 */ swc1   $f0, 0x9C($s1)
/* 0764 */ lwc1   $f16, 0x64($sp)
/* 0768 */ lwc1   $f8, %lo(ro_18)($at)
/* 076C */ addiu  $t9, $zero, 0x3C
/* 0770 */ addiu  $t5, $zero, 0x14
/* 0774 */ c.lt.s $f16, $f8
/* 0778 */ nop
/* 077C */ bc1fl  .L790
/* 0780 */ sb     $t5, 0xB6($s1)
/* 0784 */ b      .L790
/* 0788 */ sb     $t9, 0xB6($s1)
/* 078C */ sb     $t5, 0xB6($s1)
.L790:
/* 0790 */ lb     $t6, 0xB5($s1)
/* 0794 */ blez   $t6, .L7B8
/* 0798 */ nop
/* 079C */ lw     $t9, GOT_bitTableSet($gp)
/* 07A0 */ addiu  $a0, $zero, 0x1C
/* 07A4 */ or     $a1, $zero, $zero
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ b      .L824
/* 07B4 */ lw     $gp, 0x30($sp)
.L7B8:
/* 07B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 07BC */ addiu  $a0, $zero, 0x1C
/* 07C0 */ addiu  $a1, $zero, 0x1
/* 07C4 */ jalr   $t9
/* 07C8 */ nop
/* 07CC */ b      .L824
/* 07D0 */ lw     $gp, 0x30($sp)
.L7D4:
/* 07D4 */ mtc1   $zero, $f0
/* 07D8 */ lwc1   $f12, 0x74($s1)
/* 07DC */ c.eq.s $f0, $f12
/* 07E0 */ nop
/* 07E4 */ bc1f   .L800
/* 07E8 */ nop
/* 07EC */ lwc1   $f10, 0x7C($s1)
/* 07F0 */ c.eq.s $f0, $f10
/* 07F4 */ nop
/* 07F8 */ bc1tl  .L828
/* 07FC */ lwc1   $f6, 0x68($s1)
.L800:
/* 0800 */ lw     $t9, GOT_arctan2f($gp)
/* 0804 */ lwc1   $f14, 0x7C($s1)
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $t8, 0x80($sp)
/* 0814 */ ori    $at, $zero, 0x8000
/* 0818 */ addu   $t7, $v0, $at
/* 081C */ lw     $gp, 0x30($sp)
/* 0820 */ sh     $t7, 0x0($t8)
.L824:
/* 0824 */ lwc1   $f6, 0x68($s1)
.L828:
/* 0828 */ lw     $t1, 0x80($sp)
/* 082C */ swc1   $f6, 0xC($t1)
/* 0830 */ lwc1   $f4, 0x6C($s1)
/* 0834 */ swc1   $f4, 0x10($t1)
/* 0838 */ lwc1   $f18, 0x70($s1)
/* 083C */ b      .L848
/* 0840 */ swc1   $f18, 0x14($t1)
/* 0844 */ sb     $zero, 0x52($sp)
.L848:
/* 0848 */ or     $s0, $zero, $zero
.L84C:
/* 084C */ lw     $t3, GOT_data($gp)
/* 0850 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 0854 */ sll    $t2, $s0, 2
/* 0858 */ addiu  $t3, $t3, %lo(data_8)
/* 085C */ addu   $t4, $t2, $t3
/* 0860 */ jalr   $t9
/* 0864 */ lw     $a0, 0x0($t4)
/* 0868 */ lw     $gp, 0x30($sp)
/* 086C */ beqz   $v0, .L890
/* 0870 */ or     $a0, $v0, $zero
/* 0874 */ lw     $t9, 0x68($v0)
/* 0878 */ lb     $a1, 0x52($sp)
/* 087C */ lw     $t5, 0x0($t9)
/* 0880 */ lw     $t9, 0x20($t5)
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x30($sp)
.L890:
/* 0890 */ addiu  $s0, $s0, 0x1
/* 0894 */ andi   $t6, $s0, 0xFF
/* 0898 */ slti   $at, $t6, 0x4
/* 089C */ bnez   $at, .L84C
/* 08A0 */ or     $s0, $t6, $zero
/* 08A4 */ b      .L8F8
/* 08A8 */ lw     $ra, 0x34($sp)
.L8AC:
/* 08AC */ lw     $t9, GOT_bitTableGet($gp)
/* 08B0 */ addiu  $a0, $zero, 0x19
/* 08B4 */ jalr   $t9
/* 08B8 */ nop
/* 08BC */ mtc1   $zero, $f2
/* 08C0 */ lwc1   $f0, 0x9C($s1)
/* 08C4 */ lw     $gp, 0x30($sp)
/* 08C8 */ sb     $v0, 0xB4($s1)
/* 08CC */ c.lt.s $f2, $f0
/* 08D0 */ nop
/* 08D4 */ bc1fl  .L8F4
/* 08D8 */ swc1   $f2, 0x9C($s1)
/* 08DC */ lw     $at, GOT_ro($gp)
/* 08E0 */ lwc1   $f16, %lo(ro_1C)($at)
/* 08E4 */ sub.s  $f8, $f0, $f16
/* 08E8 */ b      .L8F4
/* 08EC */ swc1   $f8, 0x9C($s1)
/* 08F0 */ swc1   $f2, 0x9C($s1)
.L8F4:
/* 08F4 */ lw     $ra, 0x34($sp)
.L8F8:
/* 08F8 */ lw     $s0, 0x28($sp)
/* 08FC */ lw     $s1, 0x2C($sp)
/* 0900 */ jr     $ra
/* 0904 */ addiu  $sp, $sp, 0x80

# export 2
glabel DFcradle_update
/* 0908 */ sw     $a0, 0x0($sp)
/* 090C */ jr     $ra
/* 0910 */ nop

# export 3
glabel DFcradle_print
/* 0914 */ lui    $gp, 0x0
/* 0918 */ ori    $gp, $gp, 0x0
/* 091C */ nop
/* 0920 */ addiu  $sp, $sp, -0x28
/* 0924 */ sw     $ra, 0x24($sp)
/* 0928 */ sw     $gp, 0x20($sp)
/* 092C */ lb     $t6, 0x3F($sp)
/* 0930 */ lw     $t7, 0x38($sp)
/* 0934 */ lui    $at, 0x3F80
/* 0938 */ beql   $t6, $zero, .L95C
/* 093C */ lw     $ra, 0x24($sp)
/* 0940 */ lw     $t9, GOT_objDrawModel($gp)
/* 0944 */ mtc1   $at, $f18
/* 0948 */ sw     $t7, 0x10($sp)
/* 094C */ jalr   $t9
/* 0950 */ swc1   $f18, 0x14($sp)
/* 0954 */ lw     $gp, 0x20($sp)
/* 0958 */ lw     $ra, 0x24($sp)
.L95C:
/* 095C */ addiu  $sp, $sp, 0x28
/* 0960 */ jr     $ra
/* 0964 */ nop

# export 4
glabel DFcradle_free
/* 0968 */ sw     $a0, 0x0($sp)
/* 096C */ sw     $a1, 0x4($sp)
/* 0970 */ jr     $ra
/* 0974 */ nop

# export 5
glabel DFcradle_getModelFlags
/* 0978 */ sw     $a0, 0x0($sp)
/* 097C */ or     $v0, $zero, $zero
/* 0980 */ jr     $ra
/* 0984 */ nop

# export 6
glabel DFcradle_getStateSize
/* 0988 */ sw     $a0, 0x0($sp)
/* 098C */ sw     $a1, 0x4($sp)
/* 0990 */ addiu  $v0, $zero, 0xBC
/* 0994 */ jr     $ra
/* 0998 */ nop

# 0, 1 or 2: on which side of two lines across the river a position is; margin of 80 for the player.
glabel DFcradle_getZone
/* 099C */ lui    $gp, 0x0
/* 09A0 */ ori    $gp, $gp, 0x0
/* 09A4 */ nop
/* 09A8 */ sw     $a3, 0xC($sp)
/* 09AC */ andi   $t6, $a3, 0xFF
/* 09B0 */ mtc1   $a1, $f14
/* 09B4 */ mtc1   $a2, $f12
/* 09B8 */ or     $a3, $t6, $zero
/* 09BC */ lw     $at, GOT_ro($gp)
/* 09C0 */ sll    $t7, $a3, 2
/* 09C4 */ addu   $t7, $t7, $a3
/* 09C8 */ lwc1   $f6, %lo(ro_20)($at)
/* 09CC */ sll    $t7, $t7, 4
/* 09D0 */ mtc1   $t7, $f4
/* 09D4 */ mul.s  $f8, $f12, $f6
/* 09D8 */ lw     $v0, 0xB8($a0)
/* 09DC */ cvt.s.w $f0, $f4
/* 09E0 */ lwc1   $f4, 0xAC($v0)
/* 09E4 */ add.s  $f10, $f8, $f14
/* 09E8 */ add.s  $f6, $f4, $f0
/* 09EC */ trunc.w.s $f16, $f10
/* 09F0 */ mfc1   $t9, $f16
/* 09F4 */ nop
/* 09F8 */ mtc1   $t9, $f18
/* 09FC */ nop
/* 0A00 */ cvt.s.w $f2, $f18
/* 0A04 */ c.lt.s $f6, $f2
/* 0A08 */ nop
/* 0A0C */ bc1fl  .LA20
/* 0A10 */ lwc1   $f8, 0xB0($v0)
/* 0A14 */ jr     $ra
/* 0A18 */ or     $v0, $zero, $zero
/* 0A1C */ lwc1   $f8, 0xB0($v0)
.LA20:
/* 0A20 */ addiu  $v0, $zero, 0x2
/* 0A24 */ add.s  $f10, $f8, $f0
/* 0A28 */ c.lt.s $f10, $f2
/* 0A2C */ nop
/* 0A30 */ bc1f   .LA40
/* 0A34 */ nop
/* 0A38 */ jr     $ra
/* 0A3C */ addiu  $v0, $zero, 0x1
.LA40:
/* 0A40 */ jr     $ra
/* 0A44 */ nop
/* 0A48 */ nop
/* 0A4C */ nop

dll_rodata
ro_0:
    .word 0x3ECCCCCD  # 0.4f
ro_4:
    .word 0x3ECCCCCD  # 0.4f
ro_8:
    .word 0x471C4000  # 40000f
ro_C:
    .word 0x3CA3D70A  # 0.02f
ro_10:
    .word 0x3FE66666  # 1.8f
ro_14:
    .word 0x3E4CCCCD  # 0.2f
ro_18:
    .word 0x471C4000  # 40000f
ro_1C:
    .word 0x3CA3D70A  # 0.02f
ro_20:
    .word 0x3ECCCCCD  # 0.4f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x07830784
    .word 0x07850000
data_8:
    .word 0x0003254B
    .word 0x0003254F
    .word 0x00032562
    .word 0x00032563
data_18:
    .word 0x00000001
    .word 0x00000000
