# DLL 609 (id 0x8190): WLFireFly (objects: WLFireFly)
# text 0xB10, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   WLFireFly_ctor
dll_dtor   WLFireFly_dtor
dll_export WLFireFly_setup  # 0
dll_export WLFireFly_control  # 1
dll_export WLFireFly_update  # 2
dll_export WLFireFly_print  # 3
dll_export WLFireFly_free  # 4
dll_export WLFireFly_getModelFlags  # 5
dll_export WLFireFly_getStateSize  # 6
dll_export WLFireFly_setTarget  # 7
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import mathRnd, 0x14
got_import objGetPlayer, 0x18
got_import objGetSidekick, 0x1C
got_import curveEvalBSpline, 0x20
got_import D_8008C958, 0x24
got_import arctan2f, 0x28
got_import vec3fDistanceXZ, 0x2C
got_import objNewPlacement, 0x30
got_import objSetupObject, 0x34
got_import objFreeObject, 0x38
got_import gDLL_partfx, 0x3C
got_import objDrawModel, 0x40
got_import objFreeObjectType, 0x44
got_import gDLL_expgfx, 0x48
got_import vec3fRotate, 0x4C
dll_gp_relocs
    .word WLFireFly_setup
    .word WLFireFly_control
    .word WLFireFly_print
    .word WLFireFly_free
    .word WLFireFly_shiftCurve
    .word WLFireFly_pickPoint
dll_data_relocs
dll_got_end

dll_text

glabel WLFireFly_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WLFireFly_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WLFireFly_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $a2, 0x38($sp)
/* 002C */ or     $a2, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a1, 0x34($sp)
/* 0040 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0044 */ lw     $s0, 0xB8($a0)
/* 0048 */ sw     $a2, 0x34($sp)
/* 004C */ sw     $a0, 0x30($sp)
/* 0050 */ jalr   $t9
/* 0054 */ addiu  $a1, $zero, 0x32
/* 0058 */ lw     $a0, 0x30($sp)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lw     $a2, 0x34($sp)
/* 0064 */ lwc1   $f4, 0xC($a0)
/* 0068 */ lw     $at, GOT_ro($gp)
/* 006C */ addiu  $a1, $zero, 0x5DC
/* 0070 */ swc1   $f4, 0x20($sp)
/* 0074 */ lwc1   $f6, 0x10($a0)
/* 0078 */ lwc1   $f10, 0x20($sp)
/* 007C */ swc1   $f6, 0x24($sp)
/* 0080 */ lwc1   $f8, 0x14($a0)
/* 0084 */ addiu  $a0, $zero, 0x1F4
/* 0088 */ swc1   $f8, 0x28($sp)
/* 008C */ swc1   $f10, 0x4($s0)
/* 0090 */ lwc1   $f16, 0x24($sp)
/* 0094 */ swc1   $f16, 0x14($s0)
/* 0098 */ lwc1   $f18, 0x28($sp)
/* 009C */ swc1   $f18, 0x24($s0)
/* 00A0 */ lwc1   $f4, 0x20($sp)
/* 00A4 */ swc1   $f4, 0x8($s0)
/* 00A8 */ lwc1   $f6, 0x24($sp)
/* 00AC */ swc1   $f6, 0x18($s0)
/* 00B0 */ lwc1   $f8, 0x28($sp)
/* 00B4 */ swc1   $f8, 0x28($s0)
/* 00B8 */ lwc1   $f10, 0x20($sp)
/* 00BC */ swc1   $f10, 0xC($s0)
/* 00C0 */ lwc1   $f16, 0x24($sp)
/* 00C4 */ swc1   $f16, 0x1C($s0)
/* 00C8 */ lwc1   $f18, 0x28($sp)
/* 00CC */ swc1   $f18, 0x2C($s0)
/* 00D0 */ lwc1   $f4, 0x20($sp)
/* 00D4 */ swc1   $f4, 0x10($s0)
/* 00D8 */ lwc1   $f6, 0x24($sp)
/* 00DC */ swc1   $f6, 0x20($s0)
/* 00E0 */ lwc1   $f8, 0x28($sp)
/* 00E4 */ sw     $zero, 0x0($s0)
/* 00E8 */ sb     $zero, 0x6A($s0)
/* 00EC */ swc1   $f8, 0x30($s0)
/* 00F0 */ lwc1   $f10, %lo(ro_14)($at)
/* 00F4 */ lw     $at, GOT_ro($gp)
/* 00F8 */ swc1   $f10, 0x44($s0)
/* 00FC */ lwc1   $f16, %lo(ro_18)($at)
/* 0100 */ lui    $at, 0x3F80
/* 0104 */ mtc1   $at, $f18
/* 0108 */ sb     $zero, 0x68($s0)
/* 010C */ sb     $zero, 0x67($s0)
/* 0110 */ swc1   $f16, 0x48($s0)
/* 0114 */ swc1   $f18, 0x40($s0)
/* 0118 */ lw     $t9, GOT_mathRnd($gp)
/* 011C */ sw     $a2, 0x34($sp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ sh     $v0, 0x62($s0)
/* 0130 */ or     $a0, $zero, $zero
/* 0134 */ lw     $t9, GOT_mathRnd($gp)
/* 0138 */ ori    $a1, $zero, 0xFDE8
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $a2, 0x34($sp)
/* 0148 */ lw     $gp, 0x18($sp)
/* 014C */ sh     $v0, 0x60($s0)
/* 0150 */ lb     $t6, 0x18($a2)
/* 0154 */ sh     $t6, 0x64($s0)
/* 0158 */ lb     $t7, 0x19($a2)
/* 015C */ sb     $t7, 0x66($s0)
/* 0160 */ lh     $t8, 0x1A($a2)
/* 0164 */ mtc1   $t8, $f4
/* 0168 */ nop
/* 016C */ cvt.s.w $f6, $f4
/* 0170 */ swc1   $f6, 0x4C($s0)
/* 0174 */ lh     $t9, 0x1C($a2)
/* 0178 */ mtc1   $t9, $f8
/* 017C */ nop
/* 0180 */ cvt.s.w $f10, $f8
/* 0184 */ swc1   $f10, 0x50($s0)
/* 0188 */ lwc1   $f16, 0x8($a2)
/* 018C */ swc1   $f16, 0x54($s0)
/* 0190 */ lwc1   $f18, 0xC($a2)
/* 0194 */ swc1   $f18, 0x58($s0)
/* 0198 */ lwc1   $f4, 0x10($a2)
/* 019C */ sb     $zero, 0x6B($s0)
/* 01A0 */ swc1   $f4, 0x5C($s0)
/* 01A4 */ lw     $ra, 0x1C($sp)
/* 01A8 */ lw     $s0, 0x14($sp)
/* 01AC */ jr     $ra
/* 01B0 */ addiu  $sp, $sp, 0x30

# export 1
glabel WLFireFly_control
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x48
/* 01C4 */ sw     $s1, 0x24($sp)
/* 01C8 */ or     $s1, $a0, $zero
/* 01CC */ sw     $ra, 0x2C($sp)
/* 01D0 */ sw     $gp, 0x28($sp)
/* 01D4 */ sw     $s0, 0x20($sp)
/* 01D8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01DC */ lw     $s0, 0xB8($s1)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lw     $gp, 0x28($sp)
/* 01EC */ sw     $v0, 0x40($sp)
/* 01F0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ lui    $at, 0x3F80
/* 0200 */ sw     $v0, 0x3C($sp)
/* 0204 */ mtc1   $at, $f2
/* 0208 */ lwc1   $f0, 0x40($s0)
/* 020C */ lw     $gp, 0x28($sp)
/* 0210 */ c.lt.s $f2, $f0
/* 0214 */ nop
/* 0218 */ bc1f   .L274
/* 021C */ nop
/* 0220 */ lbu    $v0, 0x68($s0)
/* 0224 */ sub.s  $f4, $f0, $f2
/* 0228 */ slti   $at, $v0, 0x4
/* 022C */ bnez   $at, .L240
/* 0230 */ swc1   $f4, 0x40($s0)
/* 0234 */ addiu  $t6, $v0, 0x1
/* 0238 */ b      .L258
/* 023C */ sb     $t6, 0x68($s0)
.L240:
/* 0240 */ lw     $t9, GOT_text($gp)
/* 0244 */ or     $a0, $s1, $zero
/* 0248 */ addiu  $t9, $t9, %lo(WLFireFly_pickPoint)
/* 024C */ jalr   $t9
/* 0250 */ nop
/* 0254 */ lw     $gp, 0x28($sp)
.L258:
/* 0258 */ lw     $t9, GOT_text($gp)
/* 025C */ or     $a0, $s1, $zero
/* 0260 */ addiu  $t9, $t9, %lo(WLFireFly_shiftCurve)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x28($sp)
/* 0270 */ lwc1   $f0, 0x40($s0)
.L274:
/* 0274 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0278 */ mfc1   $a1, $f0
/* 027C */ addiu  $a0, $s0, 0x4
/* 0280 */ jalr   $t9
/* 0284 */ or     $a2, $zero, $zero
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ swc1   $f0, 0xC($s1)
/* 0290 */ lw     $a1, 0x40($s0)
/* 0294 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0298 */ addiu  $a0, $s0, 0x14
/* 029C */ or     $a2, $zero, $zero
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x28($sp)
/* 02AC */ swc1   $f0, 0x10($s1)
/* 02B0 */ lw     $a1, 0x40($s0)
/* 02B4 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 02B8 */ addiu  $a0, $s0, 0x24
/* 02BC */ or     $a2, $zero, $zero
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x28($sp)
/* 02CC */ swc1   $f0, 0x14($s1)
/* 02D0 */ lwc1   $f6, 0x44($s0)
/* 02D4 */ lw     $at, GOT_D_8008C958($gp)
/* 02D8 */ lwc1   $f16, 0x40($s0)
/* 02DC */ lwc1   $f8, 0x0($at)
/* 02E0 */ mul.s  $f10, $f6, $f8
/* 02E4 */ add.s  $f18, $f16, $f10
/* 02E8 */ swc1   $f18, 0x40($s0)
/* 02EC */ lw     $t9, GOT_arctan2f($gp)
/* 02F0 */ lwc1   $f16, 0x88($s1)
/* 02F4 */ lwc1   $f8, 0x14($s1)
/* 02F8 */ lwc1   $f6, 0x80($s1)
/* 02FC */ lwc1   $f4, 0xC($s1)
/* 0300 */ sub.s  $f14, $f8, $f16
/* 0304 */ jalr   $t9
/* 0308 */ sub.s  $f12, $f4, $f6
/* 030C */ lw     $gp, 0x28($sp)
/* 0310 */ sh     $v0, 0x0($s1)
/* 0314 */ lw     $a0, 0x0($s0)
/* 0318 */ beql   $a0, $zero, .L33C
/* 031C */ lbu    $v0, 0x66($s0)
/* 0320 */ lhu    $t7, 0xB0($a0)
/* 0324 */ andi   $t8, $t7, 0x40
/* 0328 */ beql   $t8, $zero, .L33C
/* 032C */ lbu    $v0, 0x66($s0)
/* 0330 */ sb     $zero, 0x6A($s0)
/* 0334 */ sw     $zero, 0x0($s0)
/* 0338 */ lbu    $v0, 0x66($s0)
.L33C:
/* 033C */ addiu  $at, $zero, 0x1
/* 0340 */ lw     $a0, 0x40($sp)
/* 0344 */ beq    $v0, $at, .L354
/* 0348 */ addiu  $at, $zero, 0x4
/* 034C */ bnel   $v0, $at, .L4DC
/* 0350 */ lw     $t0, 0x40($sp)
.L354:
/* 0354 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0358 */ lw     $a1, 0x4C($s1)
/* 035C */ addiu  $a0, $a0, 0x18
/* 0360 */ jalr   $t9
/* 0364 */ addiu  $a1, $a1, 0x8
/* 0368 */ lui    $at, 0x433E
/* 036C */ mtc1   $at, $f10
/* 0370 */ lw     $gp, 0x28($sp)
/* 0374 */ lw     $t9, 0x3C($sp)
/* 0378 */ c.lt.s $f0, $f10
/* 037C */ nop
/* 0380 */ bc1tl  .L3C0
/* 0384 */ lbu    $t0, 0x6A($s0)
/* 0388 */ beqz   $t9, .L488
/* 038C */ addiu  $a0, $t9, 0x18
/* 0390 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0394 */ lw     $a1, 0x4C($s1)
/* 0398 */ jalr   $t9
/* 039C */ addiu  $a1, $a1, 0x8
/* 03A0 */ lui    $at, 0x433E
/* 03A4 */ mtc1   $at, $f18
/* 03A8 */ lw     $gp, 0x28($sp)
/* 03AC */ c.lt.s $f0, $f18
/* 03B0 */ nop
/* 03B4 */ bc1fl  .L48C
/* 03B8 */ lbu    $v0, 0x66($s0)
/* 03BC */ lbu    $t0, 0x6A($s0)
.L3C0:
/* 03C0 */ addiu  $t1, $zero, 0x1
/* 03C4 */ bnel   $t0, $zero, .L460
/* 03C8 */ lwc1   $f16, 0xC($s1)
/* 03CC */ sb     $t1, 0x6A($s0)
/* 03D0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 03D4 */ addiu  $a0, $zero, 0x28
/* 03D8 */ addiu  $a1, $zero, 0x263
/* 03DC */ jalr   $t9
/* 03E0 */ nop
/* 03E4 */ lw     $gp, 0x28($sp)
/* 03E8 */ sw     $v0, 0x38($sp)
/* 03EC */ addiu  $t2, $zero, 0x2
/* 03F0 */ sb     $t2, 0x4($v0)
/* 03F4 */ lwc1   $f4, 0xC($s1)
/* 03F8 */ or     $a0, $zero, $zero
/* 03FC */ addiu  $a1, $zero, 0x1
/* 0400 */ swc1   $f4, 0x8($v0)
/* 0404 */ lwc1   $f6, 0x10($s1)
/* 0408 */ swc1   $f6, 0xC($v0)
/* 040C */ lwc1   $f8, 0x14($s1)
/* 0410 */ swc1   $f8, 0x10($v0)
/* 0414 */ lw     $t9, GOT_mathRnd($gp)
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lw     $a0, 0x38($sp)
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ addiu  $t3, $v0, 0x1AA
/* 042C */ addiu  $t4, $zero, -0x1
/* 0430 */ sh     $t3, 0x1E($a0)
/* 0434 */ sh     $t4, 0x22($a0)
/* 0438 */ lw     $t9, GOT_objSetupObject($gp)
/* 043C */ lw     $t5, 0x30($s1)
/* 0440 */ lb     $a2, 0xAC($s1)
/* 0444 */ addiu  $a1, $zero, 0x5
/* 0448 */ addiu  $a3, $zero, -0x1
/* 044C */ jalr   $t9
/* 0450 */ sw     $t5, 0x10($sp)
/* 0454 */ lw     $gp, 0x28($sp)
/* 0458 */ sw     $v0, 0x0($s0)
/* 045C */ lwc1   $f16, 0xC($s1)
.L460:
/* 0460 */ lw     $t6, 0x0($s0)
/* 0464 */ swc1   $f16, 0xC($t6)
/* 0468 */ lw     $t7, 0x0($s0)
/* 046C */ lwc1   $f10, 0x10($s1)
/* 0470 */ swc1   $f10, 0x10($t7)
/* 0474 */ lw     $t8, 0x0($s0)
/* 0478 */ lwc1   $f18, 0x14($s1)
/* 047C */ swc1   $f18, 0x14($t8)
/* 0480 */ b      .L4D8
/* 0484 */ lbu    $v0, 0x66($s0)
.L488:
/* 0488 */ lbu    $v0, 0x66($s0)
.L48C:
/* 048C */ addiu  $v1, $zero, 0x1
/* 0490 */ addiu  $at, $zero, 0x4
/* 0494 */ beql   $v1, $v0, .L4A8
/* 0498 */ lbu    $t9, 0x6A($s0)
/* 049C */ bnel   $v0, $at, .L4DC
/* 04A0 */ lw     $t0, 0x40($sp)
/* 04A4 */ lbu    $t9, 0x6A($s0)
.L4A8:
/* 04A8 */ bnel   $v1, $t9, .L4DC
/* 04AC */ lw     $t0, 0x40($sp)
/* 04B0 */ lw     $a0, 0x0($s0)
/* 04B4 */ beql   $a0, $zero, .L4DC
/* 04B8 */ lw     $t0, 0x40($sp)
/* 04BC */ lw     $t9, GOT_objFreeObject($gp)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lw     $gp, 0x28($sp)
/* 04CC */ sb     $zero, 0x6A($s0)
/* 04D0 */ sw     $zero, 0x0($s0)
/* 04D4 */ lbu    $v0, 0x66($s0)
.L4D8:
/* 04D8 */ lw     $t0, 0x40($sp)
.L4DC:
/* 04DC */ addiu  $at, $zero, 0x1
/* 04E0 */ addiu  $t1, $t0, 0x18
/* 04E4 */ beq    $v0, $at, .L4F8
/* 04E8 */ sw     $t1, 0x34($sp)
/* 04EC */ addiu  $at, $zero, 0x4
/* 04F0 */ bne    $v0, $at, .L56C
/* 04F4 */ nop
.L4F8:
/* 04F8 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 04FC */ addiu  $t2, $zero, -0x1
/* 0500 */ sw     $t2, 0x10($sp)
/* 0504 */ lw     $t3, 0x0($t3)
/* 0508 */ sw     $zero, 0x14($sp)
/* 050C */ or     $a0, $s1, $zero
/* 0510 */ lw     $t4, 0x0($t3)
/* 0514 */ addiu  $a1, $zero, 0x19E
/* 0518 */ or     $a2, $zero, $zero
/* 051C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0520 */ addiu  $a3, $zero, 0x1
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lw     $gp, 0x28($sp)
/* 0530 */ addiu  $t5, $zero, -0x1
/* 0534 */ sw     $t5, 0x10($sp)
/* 0538 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 053C */ sw     $zero, 0x14($sp)
/* 0540 */ or     $a0, $s1, $zero
/* 0544 */ lw     $t6, 0x0($t6)
/* 0548 */ addiu  $a1, $zero, 0x1A0
/* 054C */ or     $a2, $zero, $zero
/* 0550 */ lw     $t7, 0x0($t6)
/* 0554 */ addiu  $a3, $zero, 0x1
/* 0558 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 055C */ jalr   $t9
/* 0560 */ nop
/* 0564 */ b      .L5DC
/* 0568 */ lw     $gp, 0x28($sp)
.L56C:
/* 056C */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0570 */ addiu  $t8, $zero, -0x1
/* 0574 */ sw     $t8, 0x10($sp)
/* 0578 */ lw     $t0, 0x0($t0)
/* 057C */ sw     $zero, 0x14($sp)
/* 0580 */ or     $a0, $s1, $zero
/* 0584 */ lw     $t1, 0x0($t0)
/* 0588 */ addiu  $a1, $zero, 0x1BB
/* 058C */ or     $a2, $zero, $zero
/* 0590 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0594 */ addiu  $a3, $zero, 0x1
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $gp, 0x28($sp)
/* 05A4 */ addiu  $t2, $zero, -0x1
/* 05A8 */ sw     $t2, 0x10($sp)
/* 05AC */ lw     $t3, GOT_gDLL_partfx($gp)
/* 05B0 */ sw     $zero, 0x14($sp)
/* 05B4 */ or     $a0, $s1, $zero
/* 05B8 */ lw     $t3, 0x0($t3)
/* 05BC */ addiu  $a1, $zero, 0x1BD
/* 05C0 */ or     $a2, $zero, $zero
/* 05C4 */ lw     $t4, 0x0($t3)
/* 05C8 */ addiu  $a3, $zero, 0x1
/* 05CC */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x28($sp)
.L5DC:
/* 05DC */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 05E0 */ lw     $a1, 0x4C($s1)
/* 05E4 */ lw     $a0, 0x34($sp)
/* 05E8 */ jalr   $t9
/* 05EC */ addiu  $a1, $a1, 0x8
/* 05F0 */ lwc1   $f4, 0x4C($s0)
/* 05F4 */ lw     $gp, 0x28($sp)
/* 05F8 */ lw     $t5, 0x3C($sp)
/* 05FC */ c.lt.s $f0, $f4
/* 0600 */ nop
/* 0604 */ bc1tl  .L644
/* 0608 */ lbu    $v0, 0x66($s0)
/* 060C */ beqz   $t5, .L760
/* 0610 */ nop
/* 0614 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0618 */ lw     $a1, 0x4C($s1)
/* 061C */ addiu  $a0, $t5, 0x18
/* 0620 */ jalr   $t9
/* 0624 */ addiu  $a1, $a1, 0x8
/* 0628 */ lwc1   $f6, 0x4C($s0)
/* 062C */ lw     $gp, 0x28($sp)
/* 0630 */ c.lt.s $f0, $f6
/* 0634 */ nop
/* 0638 */ bc1f   .L760
/* 063C */ nop
/* 0640 */ lbu    $v0, 0x66($s0)
.L644:
/* 0644 */ addiu  $at, $zero, 0x4
/* 0648 */ bnel   $v0, $at, .L690
/* 064C */ addiu  $at, $zero, 0x3
/* 0650 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0654 */ addiu  $t6, $zero, -0x1
/* 0658 */ sw     $t6, 0x10($sp)
/* 065C */ lw     $t7, 0x0($t7)
/* 0660 */ sw     $zero, 0x14($sp)
/* 0664 */ or     $a0, $s1, $zero
/* 0668 */ lw     $t8, 0x0($t7)
/* 066C */ addiu  $a1, $zero, 0x19F
/* 0670 */ or     $a2, $zero, $zero
/* 0674 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0678 */ addiu  $a3, $zero, 0x1
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ b      .L718
/* 0688 */ lw     $gp, 0x28($sp)
/* 068C */ addiu  $at, $zero, 0x3
.L690:
/* 0690 */ bnel   $v0, $at, .L6D8
/* 0694 */ addiu  $at, $zero, 0x5
/* 0698 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 069C */ addiu  $t0, $zero, -0x1
/* 06A0 */ sw     $t0, 0x10($sp)
/* 06A4 */ lw     $t1, 0x0($t1)
/* 06A8 */ sw     $zero, 0x14($sp)
/* 06AC */ or     $a0, $s1, $zero
/* 06B0 */ lw     $t2, 0x0($t1)
/* 06B4 */ addiu  $a1, $zero, 0x1BC
/* 06B8 */ or     $a2, $zero, $zero
/* 06BC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 06C0 */ addiu  $a3, $zero, 0x1
/* 06C4 */ jalr   $t9
/* 06C8 */ nop
/* 06CC */ b      .L718
/* 06D0 */ lw     $gp, 0x28($sp)
/* 06D4 */ addiu  $at, $zero, 0x5
.L6D8:
/* 06D8 */ bne    $v0, $at, .L718
/* 06DC */ nop
/* 06E0 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 06E4 */ addiu  $t3, $zero, -0x1
/* 06E8 */ sw     $t3, 0x10($sp)
/* 06EC */ lw     $t4, 0x0($t4)
/* 06F0 */ sw     $zero, 0x14($sp)
/* 06F4 */ or     $a0, $s1, $zero
/* 06F8 */ lw     $t5, 0x0($t4)
/* 06FC */ addiu  $a1, $zero, 0x1BC
/* 0700 */ or     $a2, $zero, $zero
/* 0704 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0708 */ addiu  $a3, $zero, 0x1
/* 070C */ jalr   $t9
/* 0710 */ nop
/* 0714 */ lw     $gp, 0x28($sp)
.L718:
/* 0718 */ lw     $at, GOT_ro($gp)
/* 071C */ lwc1   $f0, 0x48($s0)
/* 0720 */ lwc1   $f2, %lo(ro_1C)($at)
/* 0724 */ c.lt.s $f0, $f2
/* 0728 */ nop
/* 072C */ bc1fl  .L7A8
/* 0730 */ lw     $ra, 0x2C($sp)
/* 0734 */ lw     $at, GOT_ro($gp)
/* 0738 */ lwc1   $f8, %lo(ro_20)($at)
/* 073C */ add.s  $f16, $f0, $f8
/* 0740 */ swc1   $f16, 0x48($s0)
/* 0744 */ lwc1   $f10, 0x48($s0)
/* 0748 */ c.lt.s $f2, $f10
/* 074C */ nop
/* 0750 */ bc1fl  .L7A8
/* 0754 */ lw     $ra, 0x2C($sp)
/* 0758 */ b      .L7A4
/* 075C */ swc1   $f2, 0x48($s0)
.L760:
/* 0760 */ lw     $at, GOT_ro($gp)
/* 0764 */ lwc1   $f0, 0x48($s0)
/* 0768 */ lwc1   $f2, %lo(ro_24)($at)
/* 076C */ c.lt.s $f2, $f0
/* 0770 */ nop
/* 0774 */ bc1fl  .L7A8
/* 0778 */ lw     $ra, 0x2C($sp)
/* 077C */ lw     $at, GOT_ro($gp)
/* 0780 */ lwc1   $f18, %lo(ro_28)($at)
/* 0784 */ sub.s  $f4, $f0, $f18
/* 0788 */ swc1   $f4, 0x48($s0)
/* 078C */ lwc1   $f6, 0x48($s0)
/* 0790 */ c.lt.s $f6, $f2
/* 0794 */ nop
/* 0798 */ bc1fl  .L7A8
/* 079C */ lw     $ra, 0x2C($sp)
/* 07A0 */ swc1   $f2, 0x48($s0)
.L7A4:
/* 07A4 */ lw     $ra, 0x2C($sp)
.L7A8:
/* 07A8 */ lw     $s0, 0x20($sp)
/* 07AC */ lw     $s1, 0x24($sp)
/* 07B0 */ jr     $ra
/* 07B4 */ addiu  $sp, $sp, 0x48

# export 2
glabel WLFireFly_update
/* 07B8 */ sw     $a0, 0x0($sp)
/* 07BC */ jr     $ra
/* 07C0 */ nop

# export 3
glabel WLFireFly_print
/* 07C4 */ lui    $gp, 0x0
/* 07C8 */ ori    $gp, $gp, 0x0
/* 07CC */ nop
/* 07D0 */ addiu  $sp, $sp, -0x28
/* 07D4 */ sw     $ra, 0x24($sp)
/* 07D8 */ sw     $gp, 0x20($sp)
/* 07DC */ lb     $t6, 0x3F($sp)
/* 07E0 */ lw     $t7, 0x38($sp)
/* 07E4 */ lui    $at, 0x3F80
/* 07E8 */ beql   $t6, $zero, .L80C
/* 07EC */ lw     $ra, 0x24($sp)
/* 07F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 07F4 */ mtc1   $at, $f18
/* 07F8 */ sw     $t7, 0x10($sp)
/* 07FC */ jalr   $t9
/* 0800 */ swc1   $f18, 0x14($sp)
/* 0804 */ lw     $gp, 0x20($sp)
/* 0808 */ lw     $ra, 0x24($sp)
.L80C:
/* 080C */ addiu  $sp, $sp, 0x28
/* 0810 */ jr     $ra
/* 0814 */ nop

# export 4
glabel WLFireFly_free
/* 0818 */ lui    $gp, 0x0
/* 081C */ ori    $gp, $gp, 0x0
/* 0820 */ nop
/* 0824 */ addiu  $sp, $sp, -0x20
/* 0828 */ sw     $ra, 0x1C($sp)
/* 082C */ sw     $gp, 0x18($sp)
/* 0830 */ sw     $a0, 0x20($sp)
/* 0834 */ lw     $t6, 0x20($sp)
/* 0838 */ bnez   $a1, .L85C
/* 083C */ lw     $v0, 0xB8($t6)
/* 0840 */ lw     $a0, 0x0($v0)
/* 0844 */ beqz   $a0, .L85C
/* 0848 */ nop
/* 084C */ lw     $t9, GOT_objFreeObject($gp)
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ lw     $gp, 0x18($sp)
.L85C:
/* 085C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0860 */ lw     $a0, 0x20($sp)
/* 0864 */ addiu  $a1, $zero, 0x32
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $gp, 0x18($sp)
/* 0874 */ lw     $a0, 0x20($sp)
/* 0878 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 087C */ lw     $t7, 0x0($t7)
/* 0880 */ lw     $t8, 0x0($t7)
/* 0884 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $gp, 0x18($sp)
/* 0894 */ lw     $ra, 0x1C($sp)
/* 0898 */ addiu  $sp, $sp, 0x20
/* 089C */ jr     $ra
/* 08A0 */ nop

# export 5
glabel WLFireFly_getModelFlags
/* 08A4 */ sw     $a0, 0x0($sp)
/* 08A8 */ or     $v0, $zero, $zero
/* 08AC */ jr     $ra
/* 08B0 */ nop

# export 6
glabel WLFireFly_getStateSize
/* 08B4 */ sw     $a0, 0x0($sp)
/* 08B8 */ sw     $a1, 0x4($sp)
/* 08BC */ addiu  $v0, $zero, 0x6C
/* 08C0 */ jr     $ra
/* 08C4 */ nop

# moves the four curve points on by one, adds the new point and picks a random time for the piece
glabel WLFireFly_shiftCurve
/* 08C8 */ lui    $gp, 0x0
/* 08CC */ ori    $gp, $gp, 0x0
/* 08D0 */ nop
/* 08D4 */ addiu  $sp, $sp, -0x28
/* 08D8 */ sw     $ra, 0x1C($sp)
/* 08DC */ sw     $gp, 0x18($sp)
/* 08E0 */ or     $a2, $a0, $zero
/* 08E4 */ lw     $v1, 0xB8($a2)
/* 08E8 */ addiu  $a0, $zero, 0x3C
/* 08EC */ addiu  $a1, $zero, 0x5A
/* 08F0 */ lwc1   $f4, 0x8($v1)
/* 08F4 */ lwc1   $f6, 0x18($v1)
/* 08F8 */ lwc1   $f8, 0x28($v1)
/* 08FC */ swc1   $f4, 0x4($v1)
/* 0900 */ swc1   $f6, 0x14($v1)
/* 0904 */ swc1   $f8, 0x24($v1)
/* 0908 */ lwc1   $f10, 0xC($v1)
/* 090C */ lwc1   $f16, 0x1C($v1)
/* 0910 */ lwc1   $f18, 0x2C($v1)
/* 0914 */ lwc1   $f4, 0x10($v1)
/* 0918 */ lwc1   $f6, 0x20($v1)
/* 091C */ lwc1   $f8, 0x30($v1)
/* 0920 */ swc1   $f10, 0x8($v1)
/* 0924 */ swc1   $f16, 0x18($v1)
/* 0928 */ swc1   $f18, 0x28($v1)
/* 092C */ swc1   $f4, 0xC($v1)
/* 0930 */ swc1   $f6, 0x1C($v1)
/* 0934 */ swc1   $f8, 0x2C($v1)
/* 0938 */ lw     $t9, GOT_mathRnd($gp)
/* 093C */ sw     $v1, 0x24($sp)
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x18($sp)
/* 094C */ mtc1   $v0, $f10
/* 0950 */ lw     $v1, 0x24($sp)
/* 0954 */ lw     $at, GOT_ro($gp)
/* 0958 */ cvt.s.w $f16, $f10
/* 095C */ lwc1   $f6, 0x34($v1)
/* 0960 */ lwc1   $f18, %lo(ro_2C)($at)
/* 0964 */ lwc1   $f8, 0x38($v1)
/* 0968 */ lwc1   $f10, 0x3C($v1)
/* 096C */ swc1   $f6, 0x10($v1)
/* 0970 */ mul.s  $f4, $f16, $f18
/* 0974 */ swc1   $f8, 0x20($v1)
/* 0978 */ swc1   $f10, 0x30($v1)
/* 097C */ swc1   $f4, 0x44($v1)
/* 0980 */ lw     $ra, 0x1C($sp)
/* 0984 */ jr     $ra
/* 0988 */ addiu  $sp, $sp, 0x28

# random next point around its home at 0x54-0x5C
glabel WLFireFly_pickPoint
/* 098C */ lui    $gp, 0x0
/* 0990 */ ori    $gp, $gp, 0x0
/* 0994 */ nop
/* 0998 */ addiu  $sp, $sp, -0x48
/* 099C */ sw     $ra, 0x1C($sp)
/* 09A0 */ sw     $gp, 0x18($sp)
/* 09A4 */ sw     $s0, 0x14($sp)
/* 09A8 */ or     $a2, $a0, $zero
/* 09AC */ lw     $s0, 0xB8($a2)
/* 09B0 */ mtc1   $zero, $f4
/* 09B4 */ lh     $a1, 0x64($s0)
/* 09B8 */ swc1   $f4, 0x34($s0)
/* 09BC */ lw     $t9, GOT_mathRnd($gp)
/* 09C0 */ negu   $a0, $a1
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ mtc1   $v0, $f6
/* 09D0 */ lui    $at, 0x41A8
/* 09D4 */ mtc1   $at, $f10
/* 09D8 */ lwc1   $f0, 0x50($s0)
/* 09DC */ cvt.s.w $f8, $f6
/* 09E0 */ lw     $gp, 0x18($sp)
/* 09E4 */ c.lt.s $f0, $f10
/* 09E8 */ swc1   $f8, 0x38($s0)
/* 09EC */ bc1fl  .LA04
/* 09F0 */ trunc.w.s $f18, $f0
/* 09F4 */ mtc1   $zero, $f16
/* 09F8 */ b      .LA38
/* 09FC */ swc1   $f16, 0x3C($s0)
/* 0A00 */ trunc.w.s $f18, $f0
.LA04:
/* 0A04 */ lw     $t9, GOT_mathRnd($gp)
/* 0A08 */ addiu  $a0, $zero, 0x14
/* 0A0C */ mfc1   $a1, $f18
/* 0A10 */ nop
/* 0A14 */ sll    $t7, $a1, 16
/* 0A18 */ jalr   $t9
/* 0A1C */ sra    $a1, $t7, 16
/* 0A20 */ mtc1   $v0, $f6
/* 0A24 */ lwc1   $f4, 0x50($s0)
/* 0A28 */ lw     $gp, 0x18($sp)
/* 0A2C */ cvt.s.w $f8, $f6
/* 0A30 */ sub.s  $f10, $f4, $f8
/* 0A34 */ swc1   $f10, 0x3C($s0)
.LA38:
/* 0A38 */ lw     $t9, GOT_mathRnd($gp)
/* 0A3C */ addiu  $a0, $zero, 0xBB8
/* 0A40 */ addiu  $a1, $zero, 0x1388
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ lh     $t9, 0x60($s0)
/* 0A50 */ lw     $gp, 0x18($sp)
/* 0A54 */ mtc1   $zero, $f0
/* 0A58 */ addu   $t2, $t9, $v0
/* 0A5C */ sh     $t2, 0x60($s0)
/* 0A60 */ lui    $at, 0x3F80
/* 0A64 */ mtc1   $at, $f16
/* 0A68 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0A6C */ sh     $zero, 0x30($sp)
/* 0A70 */ sh     $zero, 0x2E($sp)
/* 0A74 */ swc1   $f0, 0x38($sp)
/* 0A78 */ swc1   $f0, 0x3C($sp)
/* 0A7C */ swc1   $f0, 0x40($sp)
/* 0A80 */ swc1   $f16, 0x34($sp)
/* 0A84 */ lh     $t3, 0x60($s0)
/* 0A88 */ addiu  $a0, $sp, 0x2C
/* 0A8C */ addiu  $a1, $s0, 0x34
/* 0A90 */ jalr   $t9
/* 0A94 */ sh     $t3, 0x2C($sp)
/* 0A98 */ lwc1   $f18, 0x54($s0)
/* 0A9C */ lwc1   $f6, 0x34($s0)
/* 0AA0 */ lwc1   $f8, 0x58($s0)
/* 0AA4 */ lwc1   $f10, 0x38($s0)
/* 0AA8 */ add.s  $f4, $f18, $f6
/* 0AAC */ lwc1   $f6, 0x3C($s0)
/* 0AB0 */ lwc1   $f18, 0x5C($s0)
/* 0AB4 */ lw     $gp, 0x18($sp)
/* 0AB8 */ swc1   $f4, 0x34($s0)
/* 0ABC */ add.s  $f16, $f8, $f10
/* 0AC0 */ add.s  $f4, $f18, $f6
/* 0AC4 */ swc1   $f16, 0x38($s0)
/* 0AC8 */ swc1   $f4, 0x3C($s0)
/* 0ACC */ lw     $ra, 0x1C($sp)
/* 0AD0 */ lw     $s0, 0x14($sp)
/* 0AD4 */ jr     $ra
/* 0AD8 */ addiu  $sp, $sp, 0x48

# export 7; takes a given point as the next curve point instead of a random one
# export 7
glabel WLFireFly_setTarget
/* 0ADC */ lw     $v0, 0xB8($a0)
/* 0AE0 */ lwc1   $f4, 0x0($a1)
/* 0AE4 */ addiu  $t6, $zero, 0x4
/* 0AE8 */ swc1   $f4, 0x34($v0)
/* 0AEC */ lwc1   $f6, 0x4($a1)
/* 0AF0 */ swc1   $f6, 0x38($v0)
/* 0AF4 */ lwc1   $f8, 0x8($a1)
/* 0AF8 */ sb     $t6, 0x68($v0)
/* 0AFC */ swc1   $f8, 0x3C($v0)
/* 0B00 */ jr     $ra
/* 0B04 */ nop
/* 0B08 */ nop
/* 0B0C */ nop

dll_rodata
ro_0:
    .asciz " Sending FireFly "
    .balign 4
ro_14:
    .word 0x3C23D70A  # 0.01f
ro_18:
    .word 0x3CE147AE  # 0.0275f
ro_1C:
    .word 0x3B449BA6  # 0.003f
ro_20:
    .word 0x3727C5AC  # 1e-05f
ro_24:
    .word 0x3A83126F  # 0.001f
ro_28:
    .word 0x3727C5AC  # 1e-05f
ro_2C:
    .word 0x391D4952  # 0.00015f

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
