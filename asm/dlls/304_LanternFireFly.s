# DLL 304 (id 0x805F): LanternFireFly (objects: LanternFireFly)
# text 0xE80, rodata 0x60, data 0x10, bss 0x0
.include "dll.inc"

dll_header 10, 1, 1
dll_ctor   LanternFireFly_ctor
dll_dtor   LanternFireFly_dtor
dll_export LanternFireFly_setup  # 0
dll_export LanternFireFly_control  # 1
dll_export LanternFireFly_update  # 2
dll_export LanternFireFly_print  # 3
dll_export LanternFireFly_free  # 4
dll_export LanternFireFly_getModelFlags  # 5
dll_export LanternFireFly_getStateSize  # 6
dll_export LanternFireFly_setTarget  # 7
dll_export LanternFireFly_release  # 8
dll_export LanternFireFly_setCentre  # 9
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import mathRnd, 0x14
got_import objGetPlayer, 0x18
got_import curveEvalBSpline, 0x1C
got_import vec3fDistance, 0x20
got_import D_8008C958, 0x24
got_import objNewPlacement, 0x28
got_import objSetupObject, 0x2C
got_import sqrtf, 0x30
got_import gDLL_amsfx, 0x34
got_import diPrintf, 0x38
got_import gDLL_partfx, 0x3C
got_import D_8008C950, 0x40
got_import bitTableDecrement, 0x44
got_import objFreeObject, 0x48
got_func   LanternFireFly_setCentre, 0x4C
got_import mathSinF, 0x50
got_import gDLL_newlfx, 0x54
got_import objDrawModel, 0x58
got_import objFreeObjectType, 0x5C
got_import gDLL_expgfx, 0x60
got_import vec3fRotate, 0x64
got_import objSetCarrier, 0x68
got_func   LanternFireFly_setTarget, 0x6C
got_import bitTableIncrement, 0x70
dll_gp_relocs
    .word LanternFireFly_setup
    .word LanternFireFly_control
    .word LanternFireFly_print
    .word LanternFireFly_free
    .word LanternFireFly_shiftPath
    .word LanternFireFly_pickTarget
    .word LanternFireFly_release
dll_data_relocs
dll_got_end

dll_text

glabel LanternFireFly_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel LanternFireFly_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel LanternFireFly_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a1, 0x34($sp)
/* 0038 */ sw     $a2, 0x38($sp)
/* 003C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0040 */ lw     $s0, 0xB8($a0)
/* 0044 */ addiu  $a1, $zero, 0x32
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ mtc1   $zero, $f0
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ addiu  $a0, $zero, 0x1F4
/* 005C */ swc1   $f0, 0x20($sp)
/* 0060 */ lwc1   $f4, 0x20($sp)
/* 0064 */ swc1   $f0, 0x24($sp)
/* 0068 */ swc1   $f0, 0x28($sp)
/* 006C */ swc1   $f4, 0x4($s0)
/* 0070 */ lwc1   $f6, 0x24($sp)
/* 0074 */ lw     $at, GOT_ro($gp)
/* 0078 */ addiu  $a1, $zero, 0x5DC
/* 007C */ swc1   $f6, 0x14($s0)
/* 0080 */ lwc1   $f8, 0x28($sp)
/* 0084 */ swc1   $f8, 0x24($s0)
/* 0088 */ lwc1   $f10, 0x20($sp)
/* 008C */ swc1   $f10, 0x8($s0)
/* 0090 */ lwc1   $f16, 0x24($sp)
/* 0094 */ swc1   $f16, 0x18($s0)
/* 0098 */ lwc1   $f18, 0x28($sp)
/* 009C */ swc1   $f18, 0x28($s0)
/* 00A0 */ lwc1   $f4, 0x20($sp)
/* 00A4 */ swc1   $f4, 0xC($s0)
/* 00A8 */ lwc1   $f6, 0x24($sp)
/* 00AC */ swc1   $f6, 0x1C($s0)
/* 00B0 */ lwc1   $f8, 0x28($sp)
/* 00B4 */ swc1   $f8, 0x2C($s0)
/* 00B8 */ lwc1   $f10, 0x20($sp)
/* 00BC */ swc1   $f10, 0x10($s0)
/* 00C0 */ lwc1   $f16, 0x24($sp)
/* 00C4 */ swc1   $f16, 0x20($s0)
/* 00C8 */ lwc1   $f18, 0x28($sp)
/* 00CC */ sw     $zero, 0x0($s0)
/* 00D0 */ sb     $zero, 0x72($s0)
/* 00D4 */ swc1   $f18, 0x30($s0)
/* 00D8 */ lwc1   $f4, %lo(ro_38)($at)
/* 00DC */ lw     $at, GOT_ro($gp)
/* 00E0 */ swc1   $f4, 0x44($s0)
/* 00E4 */ lwc1   $f6, %lo(ro_3C)($at)
/* 00E8 */ lui    $at, 0x3F80
/* 00EC */ mtc1   $at, $f8
/* 00F0 */ sb     $zero, 0x70($s0)
/* 00F4 */ sb     $zero, 0x6F($s0)
/* 00F8 */ swc1   $f6, 0x48($s0)
/* 00FC */ swc1   $f8, 0x40($s0)
/* 0100 */ lw     $t9, GOT_mathRnd($gp)
/* 0104 */ jalr   $t9
/* 0108 */ nop
/* 010C */ lw     $gp, 0x18($sp)
/* 0110 */ sh     $v0, 0x6A($s0)
/* 0114 */ or     $a0, $zero, $zero
/* 0118 */ lw     $t9, GOT_mathRnd($gp)
/* 011C */ ori    $a1, $zero, 0xFDE8
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $v1, 0x34($sp)
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ addiu  $t6, $zero, 0x4
/* 0134 */ sh     $v0, 0x68($s0)
/* 0138 */ sh     $t6, 0x6C($s0)
/* 013C */ lui    $at, 0x40A0
/* 0140 */ mtc1   $zero, $f10
/* 0144 */ mtc1   $at, $f16
/* 0148 */ lb     $t7, 0x19($v1)
/* 014C */ swc1   $f10, 0x4C($s0)
/* 0150 */ swc1   $f16, 0x50($s0)
/* 0154 */ sb     $t7, 0x6E($s0)
/* 0158 */ lwc1   $f18, 0x8($v1)
/* 015C */ lbu    $t8, 0x74($s0)
/* 0160 */ swc1   $f18, 0x54($s0)
/* 0164 */ lwc1   $f4, 0xC($v1)
/* 0168 */ andi   $t9, $t8, 0xFF3F
/* 016C */ swc1   $f4, 0x58($s0)
/* 0170 */ lwc1   $f6, 0x10($v1)
/* 0174 */ sb     $zero, 0x73($s0)
/* 0178 */ sb     $t9, 0x74($s0)
/* 017C */ swc1   $f6, 0x5C($s0)
/* 0180 */ lw     $ra, 0x1C($sp)
/* 0184 */ lw     $s0, 0x14($sp)
/* 0188 */ jr     $ra
/* 018C */ addiu  $sp, $sp, 0x30

# export 1
glabel LanternFireFly_control
/* 0190 */ lui    $gp, 0x0
/* 0194 */ ori    $gp, $gp, 0x0
/* 0198 */ nop
/* 019C */ addiu  $sp, $sp, -0x90
/* 01A0 */ sw     $s2, 0x28($sp)
/* 01A4 */ or     $s2, $a0, $zero
/* 01A8 */ sw     $ra, 0x34($sp)
/* 01AC */ sw     $gp, 0x30($sp)
/* 01B0 */ sw     $s3, 0x2C($sp)
/* 01B4 */ sw     $s1, 0x24($sp)
/* 01B8 */ sw     $s0, 0x20($sp)
/* 01BC */ lw     $t9, GOT_objGetPlayer($gp)
/* 01C0 */ lw     $s3, 0xB8($s2)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ sw     $v0, 0x88($sp)
/* 01D0 */ lwc1   $f8, 0x14($s2)
/* 01D4 */ lwc1   $f6, 0x10($s2)
/* 01D8 */ lwc1   $f4, 0xC($s2)
/* 01DC */ lw     $gp, 0x30($sp)
/* 01E0 */ lui    $at, 0x3F80
/* 01E4 */ swc1   $f8, 0x88($s2)
/* 01E8 */ swc1   $f6, 0x84($s2)
/* 01EC */ swc1   $f4, 0x80($s2)
/* 01F0 */ lwc1   $f0, 0x40($s3)
/* 01F4 */ mtc1   $at, $f10
/* 01F8 */ nop
/* 01FC */ c.lt.s $f10, $f0
/* 0200 */ nop
/* 0204 */ bc1f   .L274
/* 0208 */ lui    $at, 0x3F80
/* 020C */ mtc1   $at, $f16
/* 0210 */ lbu    $v0, 0x70($s3)
/* 0214 */ sub.s  $f18, $f0, $f16
/* 0218 */ slti   $at, $v0, 0x4
/* 021C */ bnez   $at, .L240
/* 0220 */ swc1   $f18, 0x40($s3)
/* 0224 */ addiu  $at, $zero, 0x7
/* 0228 */ beq    $v0, $at, .L238
/* 022C */ addiu  $t6, $v0, 0x1
/* 0230 */ b      .L258
/* 0234 */ sb     $t6, 0x70($s3)
.L238:
/* 0238 */ b      .L258
/* 023C */ sb     $zero, 0x70($s3)
.L240:
/* 0240 */ lw     $t9, GOT_text($gp)
/* 0244 */ or     $a0, $s2, $zero
/* 0248 */ addiu  $t9, $t9, %lo(LanternFireFly_pickTarget)
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x30($sp)
.L258:
/* 0258 */ lw     $t9, GOT_text($gp)
/* 025C */ or     $a0, $s2, $zero
/* 0260 */ addiu  $t9, $t9, %lo(LanternFireFly_shiftPath)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ lwc1   $f0, 0x40($s3)
.L274:
/* 0274 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0278 */ mfc1   $a1, $f0
/* 027C */ addiu  $a0, $s3, 0x4
/* 0280 */ jalr   $t9
/* 0284 */ or     $a2, $zero, $zero
/* 0288 */ lwc1   $f4, 0x54($s3)
/* 028C */ lw     $gp, 0x30($sp)
/* 0290 */ addiu  $a0, $s3, 0x14
/* 0294 */ add.s  $f6, $f0, $f4
/* 0298 */ or     $a2, $zero, $zero
/* 029C */ swc1   $f6, 0xC($s2)
/* 02A0 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 02A4 */ lw     $a1, 0x40($s3)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lwc1   $f8, 0x58($s3)
/* 02B4 */ lw     $gp, 0x30($sp)
/* 02B8 */ addiu  $a0, $s3, 0x24
/* 02BC */ add.s  $f10, $f0, $f8
/* 02C0 */ or     $a2, $zero, $zero
/* 02C4 */ swc1   $f10, 0x10($s2)
/* 02C8 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 02CC */ lw     $a1, 0x40($s3)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lwc1   $f16, 0x5C($s3)
/* 02DC */ lw     $gp, 0x30($sp)
/* 02E0 */ addiu  $s1, $zero, 0x1
/* 02E4 */ add.s  $f18, $f0, $f16
/* 02E8 */ swc1   $f18, 0x14($s2)
/* 02EC */ lw     $t7, 0x74($s3)
/* 02F0 */ srl    $t8, $t7, 30
/* 02F4 */ bne    $s1, $t8, .L340
/* 02F8 */ nop
/* 02FC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0300 */ jalr   $t9
/* 0304 */ nop
/* 0308 */ lw     $gp, 0x30($sp)
/* 030C */ addiu  $a0, $s2, 0x18
/* 0310 */ addiu  $a1, $v0, 0x18
/* 0314 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x30($sp)
/* 0324 */ lw     $at, GOT_ro($gp)
/* 0328 */ lwc1   $f4, %lo(ro_40)($at)
/* 032C */ lw     $at, GOT_ro($gp)
/* 0330 */ mul.s  $f6, $f0, $f4
/* 0334 */ lwc1   $f8, %lo(ro_44)($at)
/* 0338 */ add.s  $f10, $f6, $f8
/* 033C */ swc1   $f10, 0x44($s3)
.L340:
/* 0340 */ lw     $at, GOT_D_8008C958($gp)
/* 0344 */ lwc1   $f16, 0x44($s3)
/* 0348 */ lwc1   $f6, 0x40($s3)
/* 034C */ lwc1   $f18, 0x0($at)
/* 0350 */ lw     $v0, 0x0($s3)
/* 0354 */ addiu  $at, $zero, 0x4
/* 0358 */ mul.s  $f4, $f16, $f18
/* 035C */ add.s  $f8, $f6, $f4
/* 0360 */ beqz   $v0, .L380
/* 0364 */ swc1   $f8, 0x40($s3)
/* 0368 */ lhu    $t9, 0xB0($v0)
/* 036C */ andi   $t0, $t9, 0x40
/* 0370 */ beql   $t0, $zero, .L384
/* 0374 */ lbu    $v0, 0x6E($s3)
/* 0378 */ sb     $zero, 0x72($s3)
/* 037C */ sw     $zero, 0x0($s3)
.L380:
/* 0380 */ lbu    $v0, 0x6E($s3)
.L384:
/* 0384 */ beql   $s1, $v0, .L398
/* 0388 */ lw     $t1, 0x74($s3)
/* 038C */ bnel   $v0, $at, .L4A0
/* 0390 */ lwc1   $f10, 0xC($s2)
/* 0394 */ lw     $t1, 0x74($s3)
.L398:
/* 0398 */ srl    $t2, $t1, 30
/* 039C */ bne    $s1, $t2, .L3B0
/* 03A0 */ nop
/* 03A4 */ lbu    $t3, 0x72($s3)
/* 03A8 */ beql   $t3, $zero, .L3C0
/* 03AC */ addiu  $t5, $zero, 0x1
.L3B0:
/* 03B0 */ lw     $t4, GOT_data($gp)
/* 03B4 */ lbu    $t4, %lo(data_4)($t4)
/* 03B8 */ bnez   $t4, .L470
/* 03BC */ addiu  $t5, $zero, 0x1
.L3C0:
/* 03C0 */ sb     $t5, 0x72($s3)
/* 03C4 */ lw     $t9, GOT_objNewPlacement($gp)
/* 03C8 */ addiu  $a0, $zero, 0x28
/* 03CC */ addiu  $a1, $zero, 0x263
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x30($sp)
/* 03DC */ addiu  $t6, $zero, 0x2
/* 03E0 */ sb     $t6, 0x4($v0)
/* 03E4 */ lwc1   $f10, 0xC($s2)
/* 03E8 */ or     $s0, $v0, $zero
/* 03EC */ or     $a0, $zero, $zero
/* 03F0 */ swc1   $f10, 0x8($v0)
/* 03F4 */ lwc1   $f16, 0x10($s2)
/* 03F8 */ or     $a1, $s1, $zero
/* 03FC */ swc1   $f16, 0xC($v0)
/* 0400 */ lwc1   $f18, 0x14($s2)
/* 0404 */ swc1   $f18, 0x10($v0)
/* 0408 */ lw     $t9, GOT_mathRnd($gp)
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x30($sp)
/* 0418 */ addiu  $t7, $v0, 0x1AA
/* 041C */ addiu  $t8, $zero, -0x1
/* 0420 */ sh     $t7, 0x1E($s0)
/* 0424 */ sh     $t8, 0x22($s0)
/* 0428 */ lw     $t9, 0x30($s2)
/* 042C */ lb     $a2, 0xAC($s2)
/* 0430 */ or     $a0, $s0, $zero
/* 0434 */ sw     $t9, 0x10($sp)
/* 0438 */ lw     $t9, GOT_objSetupObject($gp)
/* 043C */ addiu  $a1, $zero, 0x5
/* 0440 */ addiu  $a3, $zero, -0x1
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $t0, 0x74($s3)
/* 0450 */ lw     $gp, 0x30($sp)
/* 0454 */ sw     $v0, 0x0($s3)
/* 0458 */ srl    $t1, $t0, 30
/* 045C */ beql   $s1, $t1, .L474
/* 0460 */ lw     $v0, 0x0($s3)
/* 0464 */ lw     $at, GOT_data($gp)
/* 0468 */ addiu  $t2, $zero, 0x1
/* 046C */ sb     $t2, %lo(data_4)($at)
.L470:
/* 0470 */ lw     $v0, 0x0($s3)
.L474:
/* 0474 */ beql   $v0, $zero, .L4A0
/* 0478 */ lwc1   $f10, 0xC($s2)
/* 047C */ lwc1   $f6, 0xC($s2)
/* 0480 */ swc1   $f6, 0xC($v0)
/* 0484 */ lw     $t3, 0x0($s3)
/* 0488 */ lwc1   $f4, 0x10($s2)
/* 048C */ swc1   $f4, 0x10($t3)
/* 0490 */ lw     $t4, 0x0($s3)
/* 0494 */ lwc1   $f8, 0x14($s2)
/* 0498 */ swc1   $f8, 0x14($t4)
/* 049C */ lwc1   $f10, 0xC($s2)
.L4A0:
/* 04A0 */ lwc1   $f16, 0x80($s2)
/* 04A4 */ lw     $t9, GOT_sqrtf($gp)
/* 04A8 */ sub.s  $f18, $f10, $f16
/* 04AC */ swc1   $f18, 0x74($sp)
/* 04B0 */ lwc1   $f4, 0x84($s2)
/* 04B4 */ lwc1   $f6, 0x10($s2)
/* 04B8 */ sub.s  $f8, $f6, $f4
/* 04BC */ lwc1   $f6, 0x74($sp)
/* 04C0 */ swc1   $f8, 0x78($sp)
/* 04C4 */ lwc1   $f16, 0x88($s2)
/* 04C8 */ lwc1   $f10, 0x14($s2)
/* 04CC */ mul.s  $f4, $f6, $f6
/* 04D0 */ lwc1   $f8, 0x78($sp)
/* 04D4 */ sub.s  $f18, $f10, $f16
/* 04D8 */ mul.s  $f10, $f8, $f8
/* 04DC */ swc1   $f18, 0x7C($sp)
/* 04E0 */ lwc1   $f18, 0x7C($sp)
/* 04E4 */ mul.s  $f6, $f18, $f18
/* 04E8 */ add.s  $f16, $f4, $f10
/* 04EC */ jalr   $t9
/* 04F0 */ add.s  $f12, $f6, $f16
/* 04F4 */ lui    $at, 0x4020
/* 04F8 */ mtc1   $at, $f8
/* 04FC */ lui    $at, 0x3F80
/* 0500 */ mtc1   $at, $f18
/* 0504 */ div.s  $f4, $f0, $f8
/* 0508 */ lwc1   $f8, 0x74($sp)
/* 050C */ sh     $zero, 0x50($sp)
/* 0510 */ sh     $zero, 0x52($sp)
/* 0514 */ sh     $zero, 0x54($sp)
/* 0518 */ lw     $gp, 0x30($sp)
/* 051C */ trunc.w.s $f10, $f4
/* 0520 */ mfc1   $v0, $f10
/* 0524 */ lwc1   $f10, 0x78($sp)
/* 0528 */ addiu  $v0, $v0, 0x1
/* 052C */ mtc1   $v0, $f6
/* 0530 */ sw     $v0, 0x68($sp)
/* 0534 */ sll    $v1, $v0, 4
/* 0538 */ cvt.s.w $f16, $f6
/* 053C */ subu   $v1, $v1, $v0
/* 0540 */ sll    $v1, $v1, 1
/* 0544 */ div.s  $f2, $f18, $f16
/* 0548 */ lwc1   $f18, 0x7C($sp)
/* 054C */ mul.s  $f4, $f8, $f2
/* 0550 */ mtc1   $at, $f8
/* 0554 */ slti   $at, $v1, 0x14
/* 0558 */ mul.s  $f6, $f10, $f2
/* 055C */ swc1   $f8, 0x58($sp)
/* 0560 */ mul.s  $f16, $f18, $f2
/* 0564 */ swc1   $f4, 0x74($sp)
/* 0568 */ swc1   $f6, 0x78($sp)
/* 056C */ swc1   $f16, 0x7C($sp)
/* 0570 */ lwc1   $f4, 0x80($s2)
/* 0574 */ swc1   $f4, 0x5C($sp)
/* 0578 */ lwc1   $f10, 0x84($s2)
/* 057C */ swc1   $f10, 0x60($sp)
/* 0580 */ lwc1   $f6, 0x88($s2)
/* 0584 */ swc1   $f6, 0x64($sp)
/* 0588 */ lw     $a0, 0x64($s3)
/* 058C */ beqz   $a0, .L5DC
/* 0590 */ nop
/* 0594 */ beql   $at, $zero, .L5A8
/* 0598 */ slti   $at, $v1, 0x80
/* 059C */ b      .L5BC
/* 05A0 */ addiu  $v1, $zero, 0x14
/* 05A4 */ slti   $at, $v1, 0x80
.L5A8:
/* 05A8 */ bnez   $at, .L5B8
/* 05AC */ or     $v0, $v1, $zero
/* 05B0 */ b      .L5B8
/* 05B4 */ addiu  $v0, $zero, 0x7F
.L5B8:
/* 05B8 */ or     $v1, $v0, $zero
.L5BC:
/* 05BC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 05C0 */ andi   $a1, $v1, 0xFF
/* 05C4 */ lw     $t6, 0x0($t6)
/* 05C8 */ lw     $t7, 0x0($t6)
/* 05CC */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x30($sp)
.L5DC:
/* 05DC */ lw     $t9, GOT_diPrintf($gp)
/* 05E0 */ lw     $a0, GOT_ro($gp)
/* 05E4 */ lw     $a1, 0x68($sp)
/* 05E8 */ jalr   $t9
/* 05EC */ addiu  $a0, $a0, %lo(ro_14)
/* 05F0 */ lw     $t8, 0x74($s3)
/* 05F4 */ lw     $gp, 0x30($sp)
/* 05F8 */ srl    $t0, $t8, 30
/* 05FC */ bnel   $s1, $t0, .L834
/* 0600 */ lw     $ra, 0x34($sp)
/* 0604 */ lbu    $v0, 0x6E($s3)
/* 0608 */ addiu  $at, $zero, 0x4
/* 060C */ lw     $t1, 0x68($sp)
/* 0610 */ beq    $s1, $v0, .L620
/* 0614 */ nop
/* 0618 */ bne    $v0, $at, .L6D8
/* 061C */ nop
.L620:
/* 0620 */ blez   $t1, .L740
/* 0624 */ or     $s0, $zero, $zero
/* 0628 */ lw     $s1, GOT_gDLL_partfx($gp)
.L62C:
/* 062C */ lw     $t3, 0x0($s1)
/* 0630 */ addiu  $t2, $zero, -0x1
/* 0634 */ sw     $t2, 0x10($sp)
/* 0638 */ sw     $zero, 0x14($sp)
/* 063C */ lw     $t4, 0x0($t3)
/* 0640 */ lui    $a3, 0x20
/* 0644 */ ori    $a3, $a3, 0x1
/* 0648 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 064C */ or     $a0, $s2, $zero
/* 0650 */ addiu  $a1, $zero, 0x1A0
/* 0654 */ jalr   $t9
/* 0658 */ addiu  $a2, $sp, 0x50
/* 065C */ lw     $t6, 0x0($s1)
/* 0660 */ addiu  $t5, $zero, -0x1
/* 0664 */ sw     $t5, 0x10($sp)
/* 0668 */ sw     $zero, 0x14($sp)
/* 066C */ lw     $t7, 0x0($t6)
/* 0670 */ lui    $a3, 0x20
/* 0674 */ lw     $gp, 0x30($sp)
/* 0678 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 067C */ ori    $a3, $a3, 0x1
/* 0680 */ or     $a0, $s2, $zero
/* 0684 */ addiu  $a1, $zero, 0x19E
/* 0688 */ jalr   $t9
/* 068C */ addiu  $a2, $sp, 0x50
/* 0690 */ lwc1   $f18, 0x74($sp)
/* 0694 */ lwc1   $f16, 0x5C($sp)
/* 0698 */ lwc1   $f4, 0x78($sp)
/* 069C */ lwc1   $f10, 0x60($sp)
/* 06A0 */ add.s  $f8, $f18, $f16
/* 06A4 */ lwc1   $f16, 0x64($sp)
/* 06A8 */ lwc1   $f18, 0x7C($sp)
/* 06AC */ add.s  $f6, $f4, $f10
/* 06B0 */ swc1   $f8, 0x5C($sp)
/* 06B4 */ lw     $t8, 0x68($sp)
/* 06B8 */ add.s  $f8, $f18, $f16
/* 06BC */ addiu  $s0, $s0, 0x1
/* 06C0 */ lw     $gp, 0x30($sp)
/* 06C4 */ swc1   $f6, 0x60($sp)
/* 06C8 */ bne    $s0, $t8, .L62C
/* 06CC */ swc1   $f8, 0x64($sp)
/* 06D0 */ b      .L740
/* 06D4 */ nop
.L6D8:
/* 06D8 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 06DC */ addiu  $t0, $zero, -0x1
/* 06E0 */ sw     $t0, 0x10($sp)
/* 06E4 */ lw     $t1, 0x0($s1)
/* 06E8 */ sw     $zero, 0x14($sp)
/* 06EC */ or     $a0, $s2, $zero
/* 06F0 */ lw     $t2, 0x0($t1)
/* 06F4 */ addiu  $a1, $zero, 0x1BB
/* 06F8 */ or     $a2, $zero, $zero
/* 06FC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0700 */ addiu  $a3, $zero, 0x1
/* 0704 */ jalr   $t9
/* 0708 */ nop
/* 070C */ lw     $t4, 0x0($s1)
/* 0710 */ addiu  $t3, $zero, -0x1
/* 0714 */ sw     $t3, 0x10($sp)
/* 0718 */ sw     $zero, 0x14($sp)
/* 071C */ lw     $t5, 0x0($t4)
/* 0720 */ lw     $gp, 0x30($sp)
/* 0724 */ or     $a0, $s2, $zero
/* 0728 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 072C */ addiu  $a1, $zero, 0x1BD
/* 0730 */ or     $a2, $zero, $zero
/* 0734 */ jalr   $t9
/* 0738 */ addiu  $a3, $zero, 0x1
/* 073C */ lw     $gp, 0x30($sp)
.L740:
/* 0740 */ lw     $t7, GOT_D_8008C950($gp)
/* 0744 */ lw     $t6, 0x60($s3)
/* 0748 */ lbu    $t7, 0x0($t7)
/* 074C */ subu   $t8, $t6, $t7
/* 0750 */ bgez   $t8, .L780
/* 0754 */ sw     $t8, 0x60($s3)
/* 0758 */ lw     $t9, GOT_bitTableDecrement($gp)
/* 075C */ addiu  $a0, $zero, 0x698
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ lw     $gp, 0x30($sp)
/* 076C */ or     $a0, $s2, $zero
/* 0770 */ lw     $t9, GOT_objFreeObject($gp)
/* 0774 */ jalr   $t9
/* 0778 */ nop
/* 077C */ lw     $gp, 0x30($sp)
.L780:
/* 0780 */ lw     $t1, 0x88($sp)
/* 0784 */ lui    $at, 0x4208
/* 0788 */ mtc1   $at, $f10
/* 078C */ lwc1   $f4, 0x1C($t1)
/* 0790 */ lw     $t9, GOT_LanternFireFly_setCentre($gp)
/* 0794 */ or     $a0, $s2, $zero
/* 0798 */ add.s  $f6, $f4, $f10
/* 079C */ lw     $a1, 0x18($t1)
/* 07A0 */ lw     $a3, 0x20($t1)
/* 07A4 */ mfc1   $a2, $f6
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ lw     $v0, 0x0($s3)
/* 07B4 */ lw     $gp, 0x30($sp)
/* 07B8 */ beql   $v0, $zero, .L834
/* 07BC */ lw     $ra, 0x34($sp)
/* 07C0 */ lw     $v1, 0x60($s3)
/* 07C4 */ slti   $at, $v1, 0xB4
/* 07C8 */ beqz   $at, .L830
/* 07CC */ or     $a0, $v1, $zero
/* 07D0 */ lw     $t9, GOT_mathSinF($gp)
/* 07D4 */ sll    $t2, $a0, 27
/* 07D8 */ lw     $s0, 0xB8($v0)
/* 07DC */ jalr   $t9
/* 07E0 */ sra    $a0, $t2, 16
/* 07E4 */ lw     $t5, 0x60($s3)
/* 07E8 */ lw     $gp, 0x30($sp)
/* 07EC */ lw     $t4, 0x108($s0)
/* 07F0 */ mtc1   $t5, $f18
/* 07F4 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 07F8 */ or     $a1, $zero, $zero
/* 07FC */ cvt.s.w $f16, $f18
/* 0800 */ lw     $t8, 0x0($t8)
/* 0804 */ lhu    $a0, 0x10($t4)
/* 0808 */ lw     $t0, 0x0($t8)
/* 080C */ mul.s  $f8, $f0, $f16
/* 0810 */ lw     $t9, 0x1C($t0)  # gDLL_newlfx[6]
/* 0814 */ trunc.w.s $f4, $f8
/* 0818 */ mfc1   $a2, $f4
/* 081C */ nop
/* 0820 */ sll    $t6, $a2, 16
/* 0824 */ jalr   $t9
/* 0828 */ sra    $a2, $t6, 16
/* 082C */ lw     $gp, 0x30($sp)
.L830:
/* 0830 */ lw     $ra, 0x34($sp)
.L834:
/* 0834 */ lw     $s0, 0x20($sp)
/* 0838 */ lw     $s1, 0x24($sp)
/* 083C */ lw     $s2, 0x28($sp)
/* 0840 */ lw     $s3, 0x2C($sp)
/* 0844 */ jr     $ra
/* 0848 */ addiu  $sp, $sp, 0x90

# export 2
glabel LanternFireFly_update
/* 084C */ sw     $a0, 0x0($sp)
/* 0850 */ jr     $ra
/* 0854 */ nop

# export 3
glabel LanternFireFly_print
/* 0858 */ lui    $gp, 0x0
/* 085C */ ori    $gp, $gp, 0x0
/* 0860 */ nop
/* 0864 */ addiu  $sp, $sp, -0x28
/* 0868 */ sw     $ra, 0x24($sp)
/* 086C */ sw     $gp, 0x20($sp)
/* 0870 */ lb     $t6, 0x3F($sp)
/* 0874 */ lw     $t7, 0x38($sp)
/* 0878 */ lui    $at, 0x3F80
/* 087C */ beql   $t6, $zero, .L8A0
/* 0880 */ lw     $ra, 0x24($sp)
/* 0884 */ lw     $t9, GOT_objDrawModel($gp)
/* 0888 */ mtc1   $at, $f18
/* 088C */ sw     $t7, 0x10($sp)
/* 0890 */ jalr   $t9
/* 0894 */ swc1   $f18, 0x14($sp)
/* 0898 */ lw     $gp, 0x20($sp)
/* 089C */ lw     $ra, 0x24($sp)
.L8A0:
/* 08A0 */ addiu  $sp, $sp, 0x28
/* 08A4 */ jr     $ra
/* 08A8 */ nop

# export 4
glabel LanternFireFly_free
/* 08AC */ lui    $gp, 0x0
/* 08B0 */ ori    $gp, $gp, 0x0
/* 08B4 */ nop
/* 08B8 */ addiu  $sp, $sp, -0x28
/* 08BC */ sw     $ra, 0x1C($sp)
/* 08C0 */ sw     $gp, 0x18($sp)
/* 08C4 */ sw     $a0, 0x28($sp)
/* 08C8 */ lw     $t6, 0x28($sp)
/* 08CC */ bnez   $a1, .L918
/* 08D0 */ lw     $v0, 0xB8($t6)
/* 08D4 */ lw     $a0, 0x0($v0)
/* 08D8 */ beqz   $a0, .L918
/* 08DC */ nop
/* 08E0 */ lw     $t9, GOT_objFreeObject($gp)
/* 08E4 */ sw     $v0, 0x24($sp)
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ lw     $v0, 0x24($sp)
/* 08F4 */ lw     $gp, 0x18($sp)
/* 08F8 */ addiu  $at, $zero, 0x1
/* 08FC */ lw     $t7, 0x74($v0)
/* 0900 */ sw     $zero, 0x0($v0)
/* 0904 */ srl    $t8, $t7, 30
/* 0908 */ beq    $t8, $at, .L918
/* 090C */ nop
/* 0910 */ lw     $at, GOT_data($gp)
/* 0914 */ sb     $zero, %lo(data_4)($at)
.L918:
/* 0918 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 091C */ lw     $a0, 0x28($sp)
/* 0920 */ addiu  $a1, $zero, 0x32
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ lw     $gp, 0x18($sp)
/* 0930 */ lw     $a0, 0x28($sp)
/* 0934 */ lw     $t9, GOT_gDLL_expgfx($gp)
/* 0938 */ lw     $t9, 0x0($t9)
/* 093C */ lw     $t0, 0x0($t9)
/* 0940 */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ lw     $gp, 0x18($sp)
/* 0950 */ lw     $ra, 0x1C($sp)
/* 0954 */ addiu  $sp, $sp, 0x28
/* 0958 */ jr     $ra
/* 095C */ nop

# export 5
glabel LanternFireFly_getModelFlags
/* 0960 */ sw     $a0, 0x0($sp)
/* 0964 */ or     $v0, $zero, $zero
/* 0968 */ jr     $ra
/* 096C */ nop

# export 6
glabel LanternFireFly_getStateSize
/* 0970 */ sw     $a0, 0x0($sp)
/* 0974 */ sw     $a1, 0x4($sp)
/* 0978 */ addiu  $v0, $zero, 0x78
/* 097C */ jr     $ra
/* 0980 */ nop

# moves its spline points on by one, takes the new target and picks the speed
glabel LanternFireFly_shiftPath
/* 0984 */ lui    $gp, 0x0
/* 0988 */ ori    $gp, $gp, 0x0
/* 098C */ nop
/* 0990 */ addiu  $sp, $sp, -0x28
/* 0994 */ sw     $ra, 0x1C($sp)
/* 0998 */ sw     $gp, 0x18($sp)
/* 099C */ or     $a2, $a0, $zero
/* 09A0 */ lw     $v1, 0xB8($a2)
/* 09A4 */ addiu  $at, $zero, 0x1
/* 09A8 */ lwc1   $f4, 0x8($v1)
/* 09AC */ lwc1   $f6, 0x18($v1)
/* 09B0 */ lwc1   $f8, 0x28($v1)
/* 09B4 */ lw     $t6, 0x74($v1)
/* 09B8 */ swc1   $f4, 0x4($v1)
/* 09BC */ swc1   $f6, 0x14($v1)
/* 09C0 */ swc1   $f8, 0x24($v1)
/* 09C4 */ lwc1   $f10, 0xC($v1)
/* 09C8 */ lwc1   $f16, 0x1C($v1)
/* 09CC */ lwc1   $f18, 0x2C($v1)
/* 09D0 */ lwc1   $f4, 0x10($v1)
/* 09D4 */ lwc1   $f6, 0x20($v1)
/* 09D8 */ lwc1   $f8, 0x30($v1)
/* 09DC */ srl    $t7, $t6, 30
/* 09E0 */ swc1   $f10, 0x8($v1)
/* 09E4 */ swc1   $f16, 0x18($v1)
/* 09E8 */ swc1   $f18, 0x28($v1)
/* 09EC */ swc1   $f4, 0xC($v1)
/* 09F0 */ swc1   $f6, 0x1C($v1)
/* 09F4 */ bne    $t7, $at, .LA54
/* 09F8 */ swc1   $f8, 0x2C($v1)
/* 09FC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A00 */ sw     $v1, 0x24($sp)
/* 0A04 */ sw     $a2, 0x28($sp)
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $gp, 0x18($sp)
/* 0A14 */ lw     $a2, 0x28($sp)
/* 0A18 */ addiu  $a1, $v0, 0x18
/* 0A1C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0A20 */ addiu  $a0, $a2, 0x18
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ lw     $gp, 0x18($sp)
/* 0A30 */ lw     $v1, 0x24($sp)
/* 0A34 */ lw     $at, GOT_ro($gp)
/* 0A38 */ lwc1   $f10, %lo(ro_48)($at)
/* 0A3C */ lw     $at, GOT_ro($gp)
/* 0A40 */ mul.s  $f16, $f0, $f10
/* 0A44 */ lwc1   $f18, %lo(ro_4C)($at)
/* 0A48 */ add.s  $f4, $f16, $f18
/* 0A4C */ b      .LA88
/* 0A50 */ swc1   $f4, 0x44($v1)
.LA54:
/* 0A54 */ lw     $t9, GOT_mathRnd($gp)
/* 0A58 */ addiu  $a0, $zero, 0x3C
/* 0A5C */ addiu  $a1, $zero, 0x5A
/* 0A60 */ jalr   $t9
/* 0A64 */ sw     $v1, 0x24($sp)
/* 0A68 */ lw     $gp, 0x18($sp)
/* 0A6C */ mtc1   $v0, $f6
/* 0A70 */ lw     $v1, 0x24($sp)
/* 0A74 */ lw     $at, GOT_ro($gp)
/* 0A78 */ cvt.s.w $f8, $f6
/* 0A7C */ lwc1   $f10, %lo(ro_50)($at)
/* 0A80 */ mul.s  $f16, $f8, $f10
/* 0A84 */ swc1   $f16, 0x44($v1)
.LA88:
/* 0A88 */ lwc1   $f18, 0x34($v1)
/* 0A8C */ lwc1   $f4, 0x38($v1)
/* 0A90 */ lwc1   $f6, 0x3C($v1)
/* 0A94 */ swc1   $f18, 0x10($v1)
/* 0A98 */ swc1   $f4, 0x20($v1)
/* 0A9C */ swc1   $f6, 0x30($v1)
/* 0AA0 */ lw     $ra, 0x1C($sp)
/* 0AA4 */ addiu  $sp, $sp, 0x28
/* 0AA8 */ jr     $ra
/* 0AAC */ nop

# random next point around its centre
glabel LanternFireFly_pickTarget
/* 0AB0 */ lui    $gp, 0x0
/* 0AB4 */ ori    $gp, $gp, 0x0
/* 0AB8 */ nop
/* 0ABC */ addiu  $sp, $sp, -0x48
/* 0AC0 */ sw     $ra, 0x1C($sp)
/* 0AC4 */ sw     $gp, 0x18($sp)
/* 0AC8 */ or     $a2, $a0, $zero
/* 0ACC */ lw     $v1, 0xB8($a2)
/* 0AD0 */ mtc1   $zero, $f4
/* 0AD4 */ lh     $a1, 0x6C($v1)
/* 0AD8 */ swc1   $f4, 0x34($v1)
/* 0ADC */ lw     $t9, GOT_mathRnd($gp)
/* 0AE0 */ sw     $v1, 0x44($sp)
/* 0AE4 */ negu   $a0, $a1
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lw     $v1, 0x44($sp)
/* 0AF4 */ mtc1   $v0, $f6
/* 0AF8 */ lui    $at, 0x41A8
/* 0AFC */ mtc1   $at, $f10
/* 0B00 */ lwc1   $f0, 0x50($v1)
/* 0B04 */ cvt.s.w $f8, $f6
/* 0B08 */ lw     $gp, 0x18($sp)
/* 0B0C */ c.lt.s $f0, $f10
/* 0B10 */ swc1   $f8, 0x38($v1)
/* 0B14 */ bc1fl  .LB2C
/* 0B18 */ trunc.w.s $f18, $f0
/* 0B1C */ mtc1   $zero, $f16
/* 0B20 */ b      .LB68
/* 0B24 */ swc1   $f16, 0x3C($v1)
/* 0B28 */ trunc.w.s $f18, $f0
.LB2C:
/* 0B2C */ lw     $t9, GOT_mathRnd($gp)
/* 0B30 */ addiu  $a0, $zero, 0x14
/* 0B34 */ sw     $v1, 0x44($sp)
/* 0B38 */ mfc1   $a1, $f18
/* 0B3C */ nop
/* 0B40 */ sll    $t7, $a1, 16
/* 0B44 */ jalr   $t9
/* 0B48 */ sra    $a1, $t7, 16
/* 0B4C */ mtc1   $v0, $f6
/* 0B50 */ lw     $v1, 0x44($sp)
/* 0B54 */ lw     $gp, 0x18($sp)
/* 0B58 */ cvt.s.w $f8, $f6
/* 0B5C */ lwc1   $f4, 0x50($v1)
/* 0B60 */ sub.s  $f10, $f4, $f8
/* 0B64 */ swc1   $f10, 0x3C($v1)
.LB68:
/* 0B68 */ lw     $t9, GOT_mathRnd($gp)
/* 0B6C */ addiu  $a0, $zero, 0xBB8
/* 0B70 */ addiu  $a1, $zero, 0x1388
/* 0B74 */ jalr   $t9
/* 0B78 */ sw     $v1, 0x44($sp)
/* 0B7C */ lw     $v1, 0x44($sp)
/* 0B80 */ lw     $gp, 0x18($sp)
/* 0B84 */ mtc1   $zero, $f0
/* 0B88 */ lh     $t9, 0x68($v1)
/* 0B8C */ lui    $at, 0x3F80
/* 0B90 */ mtc1   $at, $f16
/* 0B94 */ addu   $t2, $t9, $v0
/* 0B98 */ sh     $t2, 0x68($v1)
/* 0B9C */ lw     $t9, GOT_vec3fRotate($gp)
/* 0BA0 */ sh     $zero, 0x30($sp)
/* 0BA4 */ sh     $zero, 0x2E($sp)
/* 0BA8 */ swc1   $f0, 0x38($sp)
/* 0BAC */ swc1   $f0, 0x3C($sp)
/* 0BB0 */ swc1   $f0, 0x40($sp)
/* 0BB4 */ swc1   $f16, 0x34($sp)
/* 0BB8 */ lh     $t3, 0x68($v1)
/* 0BBC */ addiu  $a0, $sp, 0x2C
/* 0BC0 */ addiu  $a1, $v1, 0x34
/* 0BC4 */ jalr   $t9
/* 0BC8 */ sh     $t3, 0x2C($sp)
/* 0BCC */ lw     $gp, 0x18($sp)
/* 0BD0 */ lw     $ra, 0x1C($sp)
/* 0BD4 */ addiu  $sp, $sp, 0x48
/* 0BD8 */ jr     $ra
/* 0BDC */ nop

# sets a given world point as next target
# export 7
glabel LanternFireFly_setTarget
/* 0BE0 */ lw     $v0, 0xB8($a0)
/* 0BE4 */ lwc1   $f4, 0x0($a1)
/* 0BE8 */ lwc1   $f10, 0x4($a1)
/* 0BEC */ lwc1   $f6, 0x54($v0)
/* 0BF0 */ addiu  $t6, $zero, 0x4
/* 0BF4 */ sub.s  $f8, $f4, $f6
/* 0BF8 */ lwc1   $f4, 0x8($a1)
/* 0BFC */ swc1   $f8, 0x0($a1)
/* 0C00 */ lwc1   $f16, 0x58($v0)
/* 0C04 */ sub.s  $f18, $f10, $f16
/* 0C08 */ lwc1   $f10, 0x0($a1)
/* 0C0C */ swc1   $f18, 0x4($a1)
/* 0C10 */ lwc1   $f6, 0x5C($v0)
/* 0C14 */ sub.s  $f8, $f4, $f6
/* 0C18 */ swc1   $f8, 0x8($a1)
/* 0C1C */ swc1   $f10, 0x34($v0)
/* 0C20 */ lwc1   $f16, 0x4($a1)
/* 0C24 */ swc1   $f16, 0x38($v0)
/* 0C28 */ lwc1   $f18, 0x8($a1)
/* 0C2C */ sb     $t6, 0x70($v0)
/* 0C30 */ swc1   $f18, 0x3C($v0)
/* 0C34 */ jr     $ra
/* 0C38 */ nop

# lets it fly around the player: sound, life time, counts bit 0x698 up
# export 8
glabel LanternFireFly_release
/* 0C3C */ lui    $gp, 0x0
/* 0C40 */ ori    $gp, $gp, 0x0
/* 0C44 */ nop
/* 0C48 */ addiu  $sp, $sp, -0x50
/* 0C4C */ sw     $s0, 0x24($sp)
/* 0C50 */ or     $s0, $a0, $zero
/* 0C54 */ sw     $ra, 0x34($sp)
/* 0C58 */ sw     $gp, 0x30($sp)
/* 0C5C */ sw     $s2, 0x2C($sp)
/* 0C60 */ sw     $s1, 0x28($sp)
/* 0C64 */ lw     $s2, 0x4C($s0)
/* 0C68 */ lw     $s1, 0xB8($s0)
/* 0C6C */ lui    $at, 0x3F80
/* 0C70 */ lb     $t6, 0x18($s2)
/* 0C74 */ mtc1   $at, $f4
/* 0C78 */ or     $a0, $s0, $zero
/* 0C7C */ sh     $t6, 0x6C($s1)
/* 0C80 */ lb     $t7, 0x19($s2)
/* 0C84 */ swc1   $f4, 0x4C($s1)
/* 0C88 */ or     $a1, $zero, $zero
/* 0C8C */ sb     $t7, 0x6E($s1)
/* 0C90 */ lh     $t8, 0x1C($s2)
/* 0C94 */ sb     $zero, 0x73($s1)
/* 0C98 */ addiu  $a2, $zero, 0x1
/* 0C9C */ mtc1   $t8, $f6
/* 0CA0 */ nop
/* 0CA4 */ cvt.s.w $f8, $f6
/* 0CA8 */ swc1   $f8, 0x50($s1)
/* 0CAC */ lw     $t9, GOT_objSetCarrier($gp)
/* 0CB0 */ jalr   $t9
/* 0CB4 */ nop
/* 0CB8 */ lw     $gp, 0x30($sp)
/* 0CBC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0CC0 */ jalr   $t9
/* 0CC4 */ nop
/* 0CC8 */ lwc1   $f10, 0x18($v0)
/* 0CCC */ lui    $at, 0x4220
/* 0CD0 */ mtc1   $at, $f6
/* 0CD4 */ swc1   $f10, 0x38($sp)
/* 0CD8 */ lwc1   $f16, 0x1C($v0)
/* 0CDC */ lui    $at, 0x4208
/* 0CE0 */ lw     $gp, 0x30($sp)
/* 0CE4 */ swc1   $f16, 0x3C($sp)
/* 0CE8 */ lwc1   $f4, 0x3C($sp)
/* 0CEC */ lwc1   $f18, 0x20($v0)
/* 0CF0 */ mtc1   $at, $f16
/* 0CF4 */ add.s  $f8, $f4, $f6
/* 0CF8 */ swc1   $f18, 0x40($sp)
/* 0CFC */ lw     $t9, GOT_LanternFireFly_setCentre($gp)
/* 0D00 */ or     $a0, $s0, $zero
/* 0D04 */ swc1   $f8, 0x3C($sp)
/* 0D08 */ lwc1   $f10, 0x1C($v0)
/* 0D0C */ lw     $a3, 0x20($v0)
/* 0D10 */ lw     $a1, 0x18($v0)
/* 0D14 */ add.s  $f18, $f10, $f16
/* 0D18 */ mfc1   $a2, $f18
/* 0D1C */ jalr   $t9
/* 0D20 */ nop
/* 0D24 */ lw     $gp, 0x30($sp)
/* 0D28 */ or     $a0, $s0, $zero
/* 0D2C */ addiu  $a1, $sp, 0x38
/* 0D30 */ lw     $t9, GOT_LanternFireFly_setTarget($gp)
/* 0D34 */ jalr   $t9
/* 0D38 */ nop
/* 0D3C */ lw     $gp, 0x30($sp)
/* 0D40 */ or     $a0, $s0, $zero
/* 0D44 */ lw     $t9, GOT_text($gp)
/* 0D48 */ addiu  $t9, $t9, %lo(LanternFireFly_shiftPath)
/* 0D4C */ jalr   $t9
/* 0D50 */ nop
/* 0D54 */ lw     $gp, 0x30($sp)
/* 0D58 */ or     $a0, $s0, $zero
/* 0D5C */ lw     $t9, GOT_text($gp)
/* 0D60 */ addiu  $t9, $t9, %lo(LanternFireFly_shiftPath)
/* 0D64 */ jalr   $t9
/* 0D68 */ nop
/* 0D6C */ lw     $gp, 0x30($sp)
/* 0D70 */ or     $a0, $s0, $zero
/* 0D74 */ lw     $t9, GOT_text($gp)
/* 0D78 */ addiu  $t9, $t9, %lo(LanternFireFly_shiftPath)
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ lw     $gp, 0x30($sp)
/* 0D88 */ or     $a0, $s0, $zero
/* 0D8C */ lw     $t9, GOT_text($gp)
/* 0D90 */ addiu  $t9, $t9, %lo(LanternFireFly_shiftPath)
/* 0D94 */ jalr   $t9
/* 0D98 */ nop
/* 0D9C */ lw     $gp, 0x30($sp)
/* 0DA0 */ or     $a0, $s0, $zero
/* 0DA4 */ lw     $t9, GOT_text($gp)
/* 0DA8 */ addiu  $t9, $t9, %lo(LanternFireFly_shiftPath)
/* 0DAC */ jalr   $t9
/* 0DB0 */ nop
/* 0DB4 */ lw     $gp, 0x30($sp)
/* 0DB8 */ or     $a0, $s0, $zero
/* 0DBC */ lw     $t9, GOT_text($gp)
/* 0DC0 */ addiu  $t9, $t9, %lo(LanternFireFly_shiftPath)
/* 0DC4 */ jalr   $t9
/* 0DC8 */ nop
/* 0DCC */ lbu    $t9, 0x74($s1)
/* 0DD0 */ lw     $t2, 0x64($s1)
/* 0DD4 */ lw     $gp, 0x30($sp)
/* 0DD8 */ andi   $t0, $t9, 0xFF3F
/* 0DDC */ ori    $t1, $t0, 0x40
/* 0DE0 */ bnez   $t2, .LE20
/* 0DE4 */ sb     $t1, 0x74($s1)
/* 0DE8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0DEC */ sw     $zero, 0x10($sp)
/* 0DF0 */ sw     $zero, 0x14($sp)
/* 0DF4 */ lw     $t3, 0x0($t3)
/* 0DF8 */ sw     $zero, 0x18($sp)
/* 0DFC */ or     $a0, $s0, $zero
/* 0E00 */ lw     $t4, 0x0($t3)
/* 0E04 */ addiu  $a1, $zero, 0x7F6
/* 0E08 */ addiu  $a2, $zero, 0x7F
/* 0E0C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0E10 */ addiu  $a3, $s1, 0x64
/* 0E14 */ jalr   $t9
/* 0E18 */ nop
/* 0E1C */ lw     $gp, 0x30($sp)
.LE20:
/* 0E20 */ lh     $t5, 0x1A($s2)
/* 0E24 */ addiu  $a0, $zero, 0x698
/* 0E28 */ sw     $t5, 0x60($s1)
/* 0E2C */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0E30 */ jalr   $t9
/* 0E34 */ nop
/* 0E38 */ lw     $gp, 0x30($sp)
/* 0E3C */ lw     $ra, 0x34($sp)
/* 0E40 */ lw     $s0, 0x24($sp)
/* 0E44 */ lw     $s1, 0x28($sp)
/* 0E48 */ lw     $s2, 0x2C($sp)
/* 0E4C */ jr     $ra
/* 0E50 */ addiu  $sp, $sp, 0x50

# point it flies around
# export 9
glabel LanternFireFly_setCentre
/* 0E54 */ mtc1   $a1, $f12
/* 0E58 */ mtc1   $a2, $f14
/* 0E5C */ sw     $a3, 0xC($sp)
/* 0E60 */ lw     $v0, 0xB8($a0)
/* 0E64 */ swc1   $f12, 0x54($v0)
/* 0E68 */ swc1   $f14, 0x58($v0)
/* 0E6C */ lwc1   $f4, 0xC($sp)
/* 0E70 */ swc1   $f4, 0x5C($v0)
/* 0E74 */ jr     $ra
/* 0E78 */ nop
/* 0E7C */ nop

dll_rodata
ro_0:
    .asciz " Creating Light "
    .balign 4
ro_14:
    .asciz " Num Part %i "
    .balign 4
    .asciz " Sending FireFly "
    .balign 4
ro_38:
    .word 0x3DA3D70A  # 0.08f
ro_3C:
    .word 0x3CE147AE  # 0.0275f
ro_40:
    .word 0x3AC49BA6  # 0.0015f
ro_44:
    .word 0x38D1B717  # 0.0001f
ro_48:
    .word 0x3AC49BA6  # 0.0015f
ro_4C:
    .word 0x38D1B717  # 0.0001f
ro_50:
    .word 0x3AC49BA6  # 0.0015f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
