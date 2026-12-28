# DLL 529 (id 0x8140): DIMLavaBall (objects: DIMLavaBall, DIMLavaDebris)
# text 0xB00, rodata 0x20, data 0x10, bss 0x0
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   DIMLavaBall_ctor
dll_dtor   DIMLavaBall_dtor
dll_export DIMLavaBall_setup  # 0
dll_export DIMLavaBall_control  # 1
dll_export DIMLavaBall_update  # 2
dll_export DIMLavaBall_print  # 3
dll_export DIMLavaBall_free  # 4
dll_export DIMLavaBall_getModelFlags  # 5
dll_export DIMLavaBall_getStateSize  # 6
dll_export DIMLavaBall_launch  # 7
dll_export DIMLavaBall_isAtRest  # 8
dll_header_end

dll_got
got_import mathSinF, 0x10
got_import mathCosF, 0x14
got_import objFindByPlacementId, 0x18
got_import objHitsOff, 0x1C
got_import D_8008C958, 0x20
got_import D_8008C950, 0x24
got_import objMove, 0x28
got_import gDLL_partfx, 0x2C
got_import gDLL_amsfx, 0x30
got_import objDrawModel, 0x34
got_import gDLL_expgfx, 0x38
got_import objHitsOn, 0x3C
got_import objNewPlacement, 0x40
got_import objSetupObject, 0x44
got_import mathRnd, 0x48
got_import vec3fRotate, 0x4C
got_import objFreeObject, 0x50
dll_gp_relocs
    .word DIMLavaBall_setup
    .word DIMLavaBall_control
    .word DIMLavaBall_print
    .word DIMLavaBall_free
    .word DIMLavaBall_launch
    .word DIMLavaBall_spawnDebris
    .word DIMLavaBall_initDebris
    .word DIMLavaBall_updateDebris
dll_data_relocs
dll_got_end

dll_text

glabel DIMLavaBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMLavaBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMLavaBall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s0, 0x18($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s1, 0x1C($sp)
/* 003C */ sw     $a2, 0x40($sp)
/* 0040 */ lh     $t6, 0x46($s0)
/* 0044 */ addiu  $at, $zero, 0x1FA
/* 0048 */ bne    $t6, $at, .L6C
/* 004C */ nop
/* 0050 */ lw     $t9, GOT_text($gp)
/* 0054 */ or     $a0, $s0, $zero
/* 0058 */ addiu  $t9, $t9, %lo(DIMLavaBall_initDebris)
/* 005C */ jalr   $t9
/* 0060 */ nop
/* 0064 */ b      .L184
/* 0068 */ lw     $gp, 0x20($sp)
.L6C:
/* 006C */ lw     $at, GOT_ro($gp)
/* 0070 */ lb     $t7, 0x18($a1)
/* 0074 */ lw     $s1, 0xB8($s0)
/* 0078 */ lwc1   $f0, %lo(ro_0)($at)
/* 007C */ sll    $t8, $t7, 8
/* 0080 */ sh     $t8, 0x0($s0)
/* 0084 */ lh     $t9, 0x1A($a1)
/* 0088 */ addiu  $t2, $zero, -0x1
/* 008C */ mtc1   $t9, $f4
/* 0090 */ nop
/* 0094 */ cvt.s.w $f6, $f4
/* 0098 */ mul.s  $f8, $f6, $f0
/* 009C */ swc1   $f8, 0x2C($sp)
/* 00A0 */ lh     $t0, 0x1C($a1)
/* 00A4 */ mtc1   $t0, $f10
/* 00A8 */ nop
/* 00AC */ cvt.s.w $f16, $f10
/* 00B0 */ mul.s  $f18, $f16, $f0
/* 00B4 */ swc1   $f18, 0x28($sp)
/* 00B8 */ lwc1   $f4, 0x10($s0)
/* 00BC */ swc1   $f4, 0x4($s1)
/* 00C0 */ lw     $t1, 0x14($a1)
/* 00C4 */ sw     $t1, 0x8($s1)
/* 00C8 */ sw     $t2, 0x14($a1)
/* 00CC */ lw     $t9, GOT_mathSinF($gp)
/* 00D0 */ lh     $a0, 0x0($s0)
/* 00D4 */ jalr   $t9
/* 00D8 */ nop
/* 00DC */ lwc1   $f8, 0x28($sp)
/* 00E0 */ neg.s  $f6, $f0
/* 00E4 */ lw     $gp, 0x20($sp)
/* 00E8 */ mul.s  $f10, $f6, $f8
/* 00EC */ lh     $a0, 0x0($s0)
/* 00F0 */ swc1   $f10, 0x24($s0)
/* 00F4 */ lwc1   $f16, 0x2C($sp)
/* 00F8 */ swc1   $f16, 0x28($s0)
/* 00FC */ lw     $t9, GOT_mathCosF($gp)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lwc1   $f4, 0x28($sp)
/* 010C */ neg.s  $f18, $f0
/* 0110 */ lw     $v0, 0x54($s0)
/* 0114 */ mul.s  $f6, $f18, $f4
/* 0118 */ lw     $gp, 0x20($sp)
/* 011C */ beqz   $v0, .L128
/* 0120 */ swc1   $f6, 0x2C($s0)
/* 0124 */ sb     $zero, 0x5B($v0)
.L128:
/* 0128 */ lw     $v0, 0x64($s0)
/* 012C */ beqz   $v0, .L140
/* 0130 */ nop
/* 0134 */ lw     $t3, 0x30($v0)
/* 0138 */ ori    $t4, $t3, 0x810
/* 013C */ sw     $t4, 0x30($v0)
.L140:
/* 0140 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 0144 */ lw     $a0, 0x8($s1)
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lbu    $t5, 0xC($s1)
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ sw     $v0, 0x0($s1)
/* 015C */ ori    $t6, $t5, 0x10
/* 0160 */ sb     $t6, 0xC($s1)
/* 0164 */ lw     $t9, GOT_objHitsOff($gp)
/* 0168 */ or     $a0, $s0, $zero
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lhu    $t7, 0xB0($s0)
/* 0178 */ lw     $gp, 0x20($sp)
/* 017C */ ori    $t8, $t7, 0x2000
/* 0180 */ sh     $t8, 0xB0($s0)
.L184:
/* 0184 */ lw     $ra, 0x24($sp)
/* 0188 */ lw     $s0, 0x18($sp)
/* 018C */ lw     $s1, 0x1C($sp)
/* 0190 */ jr     $ra
/* 0194 */ addiu  $sp, $sp, 0x38

# export 1
glabel DIMLavaBall_control
/* 0198 */ lui    $gp, 0x0
/* 019C */ ori    $gp, $gp, 0x0
/* 01A0 */ nop
/* 01A4 */ addiu  $sp, $sp, -0x38
/* 01A8 */ sw     $s0, 0x24($sp)
/* 01AC */ or     $s0, $a0, $zero
/* 01B0 */ sw     $ra, 0x2C($sp)
/* 01B4 */ sw     $gp, 0x28($sp)
/* 01B8 */ lh     $t6, 0x46($s0)
/* 01BC */ addiu  $at, $zero, 0x1FA
/* 01C0 */ bnel   $t6, $at, .L1E8
/* 01C4 */ lw     $t0, 0xB8($s0)
/* 01C8 */ lw     $t9, GOT_text($gp)
/* 01CC */ or     $a0, $s0, $zero
/* 01D0 */ addiu  $t9, $t9, %lo(DIMLavaBall_updateDebris)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ b      .L4A8
/* 01E0 */ lw     $gp, 0x28($sp)
/* 01E4 */ lw     $t0, 0xB8($s0)
.L1E8:
/* 01E8 */ or     $a0, $s0, $zero
/* 01EC */ lbu    $t7, 0xC($t0)
/* 01F0 */ andi   $t8, $t7, 0x10
/* 01F4 */ beqz   $t8, .L214
/* 01F8 */ nop
/* 01FC */ lw     $t9, GOT_objHitsOff($gp)
/* 0200 */ or     $a0, $s0, $zero
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ b      .L4A8
/* 0210 */ lw     $gp, 0x28($sp)
.L214:
/* 0214 */ lw     $v0, GOT_D_8008C950($gp)
/* 0218 */ lw     $at, GOT_D_8008C958($gp)
/* 021C */ lh     $t9, 0x0($s0)
/* 0220 */ lbu    $v0, 0x0($v0)
/* 0224 */ lh     $t3, 0x2($s0)
/* 0228 */ lwc1   $f0, 0x0($at)
/* 022C */ lw     $at, GOT_ro($gp)
/* 0230 */ sll    $t1, $v0, 6
/* 0234 */ sll    $t4, $v0, 9
/* 0238 */ addu   $t2, $t9, $t1
/* 023C */ subu   $t5, $t3, $t4
/* 0240 */ sh     $t2, 0x0($s0)
/* 0244 */ sh     $t5, 0x2($s0)
/* 0248 */ lwc1   $f6, %lo(ro_4)($at)
/* 024C */ lwc1   $f4, 0x28($s0)
/* 0250 */ lwc1   $f16, 0x24($s0)
/* 0254 */ mul.s  $f8, $f6, $f0
/* 0258 */ add.s  $f10, $f4, $f8
/* 025C */ mul.s  $f18, $f16, $f0
/* 0260 */ lwc1   $f8, 0x2C($s0)
/* 0264 */ swc1   $f10, 0x28($s0)
/* 0268 */ lwc1   $f6, 0x28($s0)
/* 026C */ lw     $t9, GOT_objMove($gp)
/* 0270 */ sw     $t0, 0x30($sp)
/* 0274 */ mul.s  $f4, $f6, $f0
/* 0278 */ mfc1   $a1, $f18
/* 027C */ mul.s  $f10, $f8, $f0
/* 0280 */ mfc1   $a2, $f4
/* 0284 */ mfc1   $a3, $f10
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $v1, 0x54($s0)
/* 0294 */ lw     $gp, 0x28($sp)
/* 0298 */ lw     $t0, 0x30($sp)
/* 029C */ beqz   $v1, .L300
/* 02A0 */ addiu  $a0, $zero, 0x10
/* 02A4 */ lw     $v0, 0x48($v1)
/* 02A8 */ addiu  $t6, $zero, 0xB
/* 02AC */ addiu  $t7, $zero, 0x1
/* 02B0 */ sb     $t6, 0x5F($v1)
/* 02B4 */ sb     $t7, 0x60($v1)
/* 02B8 */ sw     $a0, 0x40($v1)
/* 02BC */ beqz   $v0, .L300
/* 02C0 */ sw     $a0, 0x44($v1)
/* 02C4 */ lh     $t8, 0x46($v0)
/* 02C8 */ addiu  $at, $zero, 0x1EE
/* 02CC */ bnel   $t8, $at, .L304
/* 02D0 */ lbu    $v1, 0xC($t0)
/* 02D4 */ lbu    $t9, 0xC($t0)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ ori    $t1, $t9, 0x4
/* 02E0 */ lw     $t9, GOT_text($gp)
/* 02E4 */ sb     $t1, 0xC($t0)
/* 02E8 */ sw     $t0, 0x30($sp)
/* 02EC */ addiu  $t9, $t9, %lo(DIMLavaBall_spawnDebris)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ lw     $t0, 0x30($sp)
.L300:
/* 0300 */ lbu    $v1, 0xC($t0)
.L304:
/* 0304 */ andi   $t2, $v1, 0x1
/* 0308 */ beql   $t2, $zero, .L358
/* 030C */ lwc1   $f16, 0x10($s0)
/* 0310 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0314 */ addiu  $t3, $zero, -0x1
/* 0318 */ sw     $t3, 0x10($sp)
/* 031C */ lw     $t4, 0x0($t4)
/* 0320 */ sw     $zero, 0x14($sp)
/* 0324 */ sw     $t0, 0x30($sp)
/* 0328 */ lw     $t5, 0x0($t4)
/* 032C */ or     $a0, $s0, $zero
/* 0330 */ addiu  $a1, $zero, 0x1F4
/* 0334 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0338 */ or     $a2, $zero, $zero
/* 033C */ addiu  $a3, $zero, 0x1
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $t0, 0x30($sp)
/* 034C */ lw     $gp, 0x28($sp)
/* 0350 */ lbu    $v1, 0xC($t0)
/* 0354 */ lwc1   $f16, 0x10($s0)
.L358:
/* 0358 */ lwc1   $f18, 0x4($t0)
/* 035C */ ori    $t6, $v1, 0x10
/* 0360 */ c.lt.s $f16, $f18
/* 0364 */ nop
/* 0368 */ bc1fl  .L37C
/* 036C */ andi   $t7, $v1, 0x8
/* 0370 */ sb     $t6, 0xC($t0)
/* 0374 */ andi   $v1, $t6, 0xFF
/* 0378 */ andi   $t7, $v1, 0x8
.L37C:
/* 037C */ bnel   $t7, $zero, .L3D8
/* 0380 */ andi   $t4, $v1, 0x2
/* 0384 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0388 */ sw     $zero, 0x10($sp)
/* 038C */ sw     $zero, 0x14($sp)
/* 0390 */ lw     $t8, 0x0($t8)
/* 0394 */ sw     $zero, 0x18($sp)
/* 0398 */ sw     $t0, 0x30($sp)
/* 039C */ lw     $t1, 0x0($t8)
/* 03A0 */ or     $a0, $s0, $zero
/* 03A4 */ addiu  $a1, $zero, 0x2EC
/* 03A8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 03AC */ addiu  $a2, $zero, 0x7F
/* 03B0 */ or     $a3, $zero, $zero
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ lw     $t0, 0x30($sp)
/* 03C0 */ lw     $gp, 0x28($sp)
/* 03C4 */ lbu    $t2, 0xC($t0)
/* 03C8 */ ori    $t3, $t2, 0x8
/* 03CC */ andi   $v1, $t3, 0xFF
/* 03D0 */ sb     $t3, 0xC($t0)
/* 03D4 */ andi   $t4, $v1, 0x2
.L3D8:
/* 03D8 */ bnel   $t4, $zero, .L44C
/* 03DC */ lw     $a0, 0x0($t0)
/* 03E0 */ lw     $a0, 0x0($t0)
/* 03E4 */ lui    $at, 0x42D2
/* 03E8 */ beql   $a0, $zero, .L4AC
/* 03EC */ lw     $ra, 0x2C($sp)
/* 03F0 */ lwc1   $f6, 0x10($a0)
/* 03F4 */ mtc1   $at, $f4
/* 03F8 */ lwc1   $f10, 0x10($s0)
/* 03FC */ add.s  $f8, $f6, $f4
/* 0400 */ c.lt.s $f8, $f10
/* 0404 */ nop
/* 0408 */ bc1fl  .L4AC
/* 040C */ lw     $ra, 0x2C($sp)
/* 0410 */ sw     $t0, 0x30($sp)
/* 0414 */ lw     $t5, 0x68($a0)
/* 0418 */ or     $a1, $s0, $zero
/* 041C */ lw     $t6, 0x0($t5)
/* 0420 */ lw     $t9, 0x20($t6)
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ beqz   $v0, .L4A8
/* 0434 */ lw     $t0, 0x30($sp)
/* 0438 */ lbu    $t7, 0xC($t0)
/* 043C */ ori    $t8, $t7, 0x2
/* 0440 */ b      .L4A8
/* 0444 */ sb     $t8, 0xC($t0)
/* 0448 */ lw     $a0, 0x0($t0)
.L44C:
/* 044C */ lui    $at, 0x42C8
/* 0450 */ beql   $a0, $zero, .L4AC
/* 0454 */ lw     $ra, 0x2C($sp)
/* 0458 */ lwc1   $f18, 0x10($a0)
/* 045C */ mtc1   $at, $f6
/* 0460 */ lwc1   $f16, 0x10($s0)
/* 0464 */ add.s  $f4, $f18, $f6
/* 0468 */ c.lt.s $f16, $f4
/* 046C */ nop
/* 0470 */ bc1fl  .L4AC
/* 0474 */ lw     $ra, 0x2C($sp)
/* 0478 */ sw     $t0, 0x30($sp)
/* 047C */ lw     $t1, 0x68($a0)
/* 0480 */ or     $a1, $s0, $zero
/* 0484 */ lw     $t2, 0x0($t1)
/* 0488 */ lw     $t9, 0x24($t2)
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $t0, 0x30($sp)
/* 0498 */ lw     $gp, 0x28($sp)
/* 049C */ lbu    $t3, 0xC($t0)
/* 04A0 */ andi   $t4, $t3, 0xFFFD
/* 04A4 */ sb     $t4, 0xC($t0)
.L4A8:
/* 04A8 */ lw     $ra, 0x2C($sp)
.L4AC:
/* 04AC */ lw     $s0, 0x24($sp)
/* 04B0 */ addiu  $sp, $sp, 0x38
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 2
glabel DIMLavaBall_update
/* 04BC */ sw     $a0, 0x0($sp)
/* 04C0 */ jr     $ra
/* 04C4 */ nop

# export 3
glabel DIMLavaBall_print
/* 04C8 */ lui    $gp, 0x0
/* 04CC */ ori    $gp, $gp, 0x0
/* 04D0 */ nop
/* 04D4 */ addiu  $sp, $sp, -0x28
/* 04D8 */ sw     $ra, 0x24($sp)
/* 04DC */ sw     $gp, 0x20($sp)
/* 04E0 */ lh     $t6, 0x46($a0)
/* 04E4 */ addiu  $at, $zero, 0x1FA
/* 04E8 */ lb     $t0, 0x3F($sp)
/* 04EC */ bnel   $t6, $at, .L520
/* 04F0 */ lw     $v0, 0xB8($a0)
/* 04F4 */ beqz   $t0, .L580
/* 04F8 */ lw     $t7, 0x38($sp)
/* 04FC */ lw     $t9, GOT_objDrawModel($gp)
/* 0500 */ lui    $at, 0x3F80
/* 0504 */ mtc1   $at, $f18
/* 0508 */ sw     $t7, 0x10($sp)
/* 050C */ jalr   $t9
/* 0510 */ swc1   $f18, 0x14($sp)
/* 0514 */ b      .L580
/* 0518 */ lw     $gp, 0x20($sp)
/* 051C */ lw     $v0, 0xB8($a0)
.L520:
/* 0520 */ addiu  $at, $zero, -0x5
/* 0524 */ lb     $t0, 0x3F($sp)
/* 0528 */ lbu    $v1, 0xC($v0)
/* 052C */ andi   $t8, $v1, 0x4
/* 0530 */ beqz   $t8, .L544
/* 0534 */ nop
/* 0538 */ and    $t9, $v1, $at
/* 053C */ b      .L580
/* 0540 */ sb     $t9, 0xC($v0)
.L544:
/* 0544 */ beqz   $t0, .L558
/* 0548 */ andi   $t2, $v1, 0xFFFE
/* 054C */ ori    $t1, $v1, 0x1
/* 0550 */ b      .L55C
/* 0554 */ sb     $t1, 0xC($v0)
.L558:
/* 0558 */ sb     $t2, 0xC($v0)
.L55C:
/* 055C */ beqz   $t0, .L580
/* 0560 */ lw     $t3, 0x38($sp)
/* 0564 */ lw     $t9, GOT_objDrawModel($gp)
/* 0568 */ lui    $at, 0x3F80
/* 056C */ mtc1   $at, $f18
/* 0570 */ sw     $t3, 0x10($sp)
/* 0574 */ jalr   $t9
/* 0578 */ swc1   $f18, 0x14($sp)
/* 057C */ lw     $gp, 0x20($sp)
.L580:
/* 0580 */ lw     $ra, 0x24($sp)
/* 0584 */ addiu  $sp, $sp, 0x28
/* 0588 */ jr     $ra
/* 058C */ nop

# export 4
glabel DIMLavaBall_free
/* 0590 */ lui    $gp, 0x0
/* 0594 */ ori    $gp, $gp, 0x0
/* 0598 */ nop
/* 059C */ addiu  $sp, $sp, -0x28
/* 05A0 */ sw     $a1, 0x2C($sp)
/* 05A4 */ or     $a1, $a0, $zero
/* 05A8 */ sw     $ra, 0x1C($sp)
/* 05AC */ sw     $gp, 0x18($sp)
/* 05B0 */ sw     $a0, 0x28($sp)
/* 05B4 */ lh     $t6, 0x46($a1)
/* 05B8 */ addiu  $at, $zero, 0x1FA
/* 05BC */ beql   $t6, $at, .L648
/* 05C0 */ lw     $ra, 0x1C($sp)
/* 05C4 */ lw     $t7, GOT_gDLL_expgfx($gp)
/* 05C8 */ lw     $v0, 0xB8($a1)
/* 05CC */ sw     $a1, 0x28($sp)
/* 05D0 */ lw     $t7, 0x0($t7)
/* 05D4 */ sw     $v0, 0x24($sp)
/* 05D8 */ or     $a0, $a1, $zero
/* 05DC */ lw     $t8, 0x0($t7)
/* 05E0 */ lw     $t9, 0x18($t8)  # gDLL_expgfx[5]
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $v0, 0x24($sp)
/* 05F0 */ lw     $gp, 0x18($sp)
/* 05F4 */ lw     $a1, 0x28($sp)
/* 05F8 */ lbu    $t0, 0xC($v0)
/* 05FC */ andi   $t1, $t0, 0x2
/* 0600 */ beql   $t1, $zero, .L648
/* 0604 */ lw     $ra, 0x1C($sp)
/* 0608 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 060C */ lw     $a0, 0x8($v0)
/* 0610 */ sw     $a1, 0x28($sp)
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x18($sp)
/* 0620 */ lw     $a1, 0x28($sp)
/* 0624 */ beqz   $v0, .L644
/* 0628 */ or     $a0, $v0, $zero
/* 062C */ lw     $t2, 0x68($v0)
/* 0630 */ lw     $t3, 0x0($t2)
/* 0634 */ lw     $t9, 0x24($t3)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x18($sp)
.L644:
/* 0644 */ lw     $ra, 0x1C($sp)
.L648:
/* 0648 */ addiu  $sp, $sp, 0x28
/* 064C */ jr     $ra
/* 0650 */ nop

# export 5
glabel DIMLavaBall_getModelFlags
/* 0654 */ lh     $t6, 0x46($a0)
/* 0658 */ addiu  $at, $zero, 0x1FA
/* 065C */ addiu  $v0, $zero, 0x2
/* 0660 */ bne    $t6, $at, .L670
/* 0664 */ nop
/* 0668 */ jr     $ra
/* 066C */ or     $v0, $zero, $zero
.L670:
/* 0670 */ jr     $ra
/* 0674 */ nop

# export 6
glabel DIMLavaBall_getStateSize
/* 0678 */ sw     $a1, 0x4($sp)
/* 067C */ lh     $t6, 0x46($a0)
/* 0680 */ addiu  $at, $zero, 0x1FA
/* 0684 */ addiu  $v0, $zero, 0x10
/* 0688 */ bne    $t6, $at, .L698
/* 068C */ nop
/* 0690 */ jr     $ra
/* 0694 */ or     $v0, $zero, $zero
.L698:
/* 0698 */ jr     $ra
/* 069C */ nop

# Flag 0x10: down in the lava and free to be launched again.
# export 8
glabel DIMLavaBall_isAtRest
/* 06A0 */ lw     $v1, 0xB8($a0)
/* 06A4 */ lbu    $v0, 0xC($v1)
/* 06A8 */ andi   $t6, $v0, 0x10
/* 06AC */ or     $v0, $t6, $zero
/* 06B0 */ jr     $ra
/* 06B4 */ nop

# Back to the generator; new speeds up and forward from the arguments.
# export 7
glabel DIMLavaBall_launch
/* 06B8 */ lui    $gp, 0x0
/* 06BC */ ori    $gp, $gp, 0x0
/* 06C0 */ nop
/* 06C4 */ addiu  $sp, $sp, -0x30
/* 06C8 */ sw     $ra, 0x1C($sp)
/* 06CC */ sw     $gp, 0x18($sp)
/* 06D0 */ sw     $a1, 0x34($sp)
/* 06D4 */ or     $a3, $a0, $zero
/* 06D8 */ mtc1   $a2, $f4
/* 06DC */ lw     $at, GOT_ro($gp)
/* 06E0 */ lw     $v0, 0xB8($a3)
/* 06E4 */ cvt.s.w $f6, $f4
/* 06E8 */ lwc1   $f8, %lo(ro_8)($at)
/* 06EC */ lw     $v1, 0x4C($a3)
/* 06F0 */ mul.s  $f10, $f6, $f8
/* 06F4 */ swc1   $f10, 0x28($sp)
/* 06F8 */ lw     $t6, 0x0($v0)
/* 06FC */ lwc1   $f0, 0xC($t6)
/* 0700 */ swc1   $f0, 0x18($a3)
/* 0704 */ swc1   $f0, 0xC($a3)
/* 0708 */ lw     $t7, 0x0($v0)
/* 070C */ lwc1   $f0, 0x10($t7)
/* 0710 */ swc1   $f0, 0x1C($a3)
/* 0714 */ swc1   $f0, 0x10($a3)
/* 0718 */ lw     $t8, 0x0($v0)
/* 071C */ lwc1   $f0, 0x14($t8)
/* 0720 */ swc1   $f0, 0x20($a3)
/* 0724 */ swc1   $f0, 0x14($a3)
/* 0728 */ lwc1   $f0, 0xC($a3)
/* 072C */ swc1   $f0, 0x8C($a3)
/* 0730 */ swc1   $f0, 0x80($a3)
/* 0734 */ lwc1   $f0, 0x10($a3)
/* 0738 */ swc1   $f0, 0x90($a3)
/* 073C */ swc1   $f0, 0x84($a3)
/* 0740 */ lwc1   $f0, 0x14($a3)
/* 0744 */ swc1   $f0, 0x94($a3)
/* 0748 */ swc1   $f0, 0x88($a3)
/* 074C */ lb     $t9, 0x18($v1)
/* 0750 */ sll    $t0, $t9, 8
/* 0754 */ sh     $t0, 0x0($a3)
/* 0758 */ lw     $t9, GOT_mathSinF($gp)
/* 075C */ lh     $a0, 0x0($a3)
/* 0760 */ sw     $a3, 0x30($sp)
/* 0764 */ jalr   $t9
/* 0768 */ sw     $v0, 0x24($sp)
/* 076C */ lwc1   $f18, 0x28($sp)
/* 0770 */ neg.s  $f16, $f0
/* 0774 */ lw     $a3, 0x30($sp)
/* 0778 */ mul.s  $f4, $f16, $f18
/* 077C */ lw     $gp, 0x18($sp)
/* 0780 */ lh     $a0, 0x0($a3)
/* 0784 */ lw     $at, GOT_ro($gp)
/* 0788 */ swc1   $f4, 0x24($a3)
/* 078C */ lw     $t1, 0x34($sp)
/* 0790 */ lwc1   $f10, %lo(ro_C)($at)
/* 0794 */ mtc1   $t1, $f6
/* 0798 */ nop
/* 079C */ cvt.s.w $f8, $f6
/* 07A0 */ mul.s  $f16, $f8, $f10
/* 07A4 */ swc1   $f16, 0x28($a3)
/* 07A8 */ lw     $t9, GOT_mathCosF($gp)
/* 07AC */ jalr   $t9
/* 07B0 */ nop
/* 07B4 */ lwc1   $f4, 0x28($sp)
/* 07B8 */ neg.s  $f18, $f0
/* 07BC */ lw     $a0, 0x30($sp)
/* 07C0 */ mul.s  $f6, $f18, $f4
/* 07C4 */ lw     $gp, 0x18($sp)
/* 07C8 */ swc1   $f6, 0x2C($a0)
/* 07CC */ lw     $t9, GOT_objHitsOn($gp)
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $v0, 0x24($sp)
/* 07DC */ lw     $gp, 0x18($sp)
/* 07E0 */ lbu    $t2, 0xC($v0)
/* 07E4 */ andi   $t3, $t2, 0xFFEF
/* 07E8 */ sb     $t3, 0xC($v0)
/* 07EC */ lw     $ra, 0x1C($sp)
/* 07F0 */ jr     $ra
/* 07F4 */ addiu  $sp, $sp, 0x30

# Creates six DIMLavaDebris objects.
glabel DIMLavaBall_spawnDebris
/* 07F8 */ lui    $gp, 0x0
/* 07FC */ ori    $gp, $gp, 0x0
/* 0800 */ nop
/* 0804 */ addiu  $sp, $sp, -0x40
/* 0808 */ sw     $s0, 0x20($sp)
/* 080C */ or     $s0, $a0, $zero
/* 0810 */ sw     $ra, 0x3C($sp)
/* 0814 */ sw     $gp, 0x38($sp)
/* 0818 */ sw     $s5, 0x34($sp)
/* 081C */ sw     $s4, 0x30($sp)
/* 0820 */ sw     $s3, 0x2C($sp)
/* 0824 */ sw     $s2, 0x28($sp)
/* 0828 */ sw     $s1, 0x24($sp)
/* 082C */ or     $s1, $zero, $zero
/* 0830 */ addiu  $s5, $zero, 0x6
/* 0834 */ addiu  $s4, $zero, 0x1
/* 0838 */ addiu  $s3, $zero, 0x2
/* 083C */ addiu  $s2, $zero, 0xFF
.L840:
/* 0840 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0844 */ addiu  $a0, $zero, 0x24
/* 0848 */ addiu  $a1, $zero, 0x1FA
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lwc1   $f4, 0xC($s0)
/* 0858 */ lw     $gp, 0x38($sp)
/* 085C */ or     $a0, $v0, $zero
/* 0860 */ swc1   $f4, 0x8($v0)
/* 0864 */ lwc1   $f6, 0x10($s0)
/* 0868 */ addiu  $a1, $zero, 0x5
/* 086C */ addiu  $a3, $zero, -0x1
/* 0870 */ swc1   $f6, 0xC($v0)
/* 0874 */ lwc1   $f8, 0x14($s0)
/* 0878 */ sb     $s3, 0x4($v0)
/* 087C */ sb     $s4, 0x5($v0)
/* 0880 */ sb     $s2, 0x6($v0)
/* 0884 */ sb     $s2, 0x7($v0)
/* 0888 */ swc1   $f8, 0x10($v0)
/* 088C */ lw     $t9, GOT_objSetupObject($gp)
/* 0890 */ lb     $a2, 0xAC($s0)
/* 0894 */ sw     $zero, 0x10($sp)
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ addiu  $s1, $s1, 0x1
/* 08A4 */ bne    $s1, $s5, .L840
/* 08A8 */ lw     $gp, 0x38($sp)
/* 08AC */ lw     $ra, 0x3C($sp)
/* 08B0 */ lw     $s0, 0x20($sp)
/* 08B4 */ lw     $s1, 0x24($sp)
/* 08B8 */ lw     $s2, 0x28($sp)
/* 08BC */ lw     $s3, 0x2C($sp)
/* 08C0 */ lw     $s4, 0x30($sp)
/* 08C4 */ lw     $s5, 0x34($sp)
/* 08C8 */ jr     $ra
/* 08CC */ addiu  $sp, $sp, 0x40

# DIMLavaDebris: random direction, smaller size, 75 ticks of life.
glabel DIMLavaBall_initDebris
/* 08D0 */ lui    $gp, 0x0
/* 08D4 */ ori    $gp, $gp, 0x0
/* 08D8 */ nop
/* 08DC */ addiu  $sp, $sp, -0x48
/* 08E0 */ sw     $ra, 0x1C($sp)
/* 08E4 */ sw     $gp, 0x18($sp)
/* 08E8 */ or     $a2, $a0, $zero
/* 08EC */ lw     $t7, GOT_data($gp)
/* 08F0 */ addiu  $t6, $sp, 0x24
/* 08F4 */ addiu  $a0, $zero, -0x2EE0
/* 08F8 */ addiu  $t7, $t7, %lo(data_0)
/* 08FC */ lw     $at, 0x0($t7)
/* 0900 */ lw     $t0, 0x4($t7)
/* 0904 */ addiu  $a1, $zero, 0x2EE0
/* 0908 */ sw     $at, 0x0($t6)
/* 090C */ lw     $at, 0x8($t7)
/* 0910 */ sw     $t0, 0x4($t6)
/* 0914 */ sw     $at, 0x8($t6)
/* 0918 */ lw     $t9, GOT_mathRnd($gp)
/* 091C */ sh     $zero, 0x34($sp)
/* 0920 */ sw     $a2, 0x48($sp)
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ lw     $gp, 0x18($sp)
/* 0930 */ sh     $v0, 0x32($sp)
/* 0934 */ or     $a0, $zero, $zero
/* 0938 */ lw     $t9, GOT_mathRnd($gp)
/* 093C */ ori    $a1, $zero, 0xFFFE
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ lw     $gp, 0x18($sp)
/* 094C */ sh     $v0, 0x30($sp)
/* 0950 */ addiu  $a0, $sp, 0x30
/* 0954 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0958 */ addiu  $a1, $sp, 0x24
/* 095C */ jalr   $t9
/* 0960 */ nop
/* 0964 */ lw     $a2, 0x48($sp)
/* 0968 */ lw     $gp, 0x18($sp)
/* 096C */ addiu  $t1, $zero, 0x4B
/* 0970 */ sw     $t1, 0xDC($a2)
/* 0974 */ lwc1   $f4, 0x24($sp)
/* 0978 */ lui    $at, 0x3E80
/* 097C */ mtc1   $at, $f16
/* 0980 */ lwc1   $f10, 0x8($a2)
/* 0984 */ swc1   $f4, 0x24($a2)
/* 0988 */ lwc1   $f6, 0x28($sp)
/* 098C */ mul.s  $f18, $f10, $f16
/* 0990 */ swc1   $f6, 0x28($a2)
/* 0994 */ lwc1   $f8, 0x2C($sp)
/* 0998 */ swc1   $f8, 0x2C($a2)
/* 099C */ swc1   $f18, 0x8($a2)
/* 09A0 */ lw     $ra, 0x1C($sp)
/* 09A4 */ jr     $ra
/* 09A8 */ addiu  $sp, $sp, 0x48

# DIMLavaDebris: flies, spins and falls with particles until its time is up.
glabel DIMLavaBall_updateDebris
/* 09AC */ lui    $gp, 0x0
/* 09B0 */ ori    $gp, $gp, 0x0
/* 09B4 */ nop
/* 09B8 */ addiu  $sp, $sp, -0x28
/* 09BC */ sw     $ra, 0x24($sp)
/* 09C0 */ sw     $gp, 0x20($sp)
/* 09C4 */ lw     $v1, GOT_D_8008C958($gp)
/* 09C8 */ lwc1   $f4, 0x24($a0)
/* 09CC */ lwc1   $f6, 0x0($v1)
/* 09D0 */ lwc1   $f10, 0xC($a0)
/* 09D4 */ lwc1   $f18, 0x28($a0)
/* 09D8 */ mul.s  $f8, $f4, $f6
/* 09DC */ lw     $t7, GOT_gDLL_partfx($gp)
/* 09E0 */ addiu  $t6, $zero, -0x1
/* 09E4 */ addiu  $a1, $zero, 0x1F5
/* 09E8 */ or     $a2, $zero, $zero
/* 09EC */ addiu  $a3, $zero, 0x1
/* 09F0 */ add.s  $f16, $f10, $f8
/* 09F4 */ lwc1   $f10, 0x10($a0)
/* 09F8 */ swc1   $f16, 0xC($a0)
/* 09FC */ lwc1   $f4, 0x0($v1)
/* 0A00 */ lwc1   $f16, 0x2C($a0)
/* 0A04 */ mul.s  $f6, $f18, $f4
/* 0A08 */ add.s  $f8, $f10, $f6
/* 0A0C */ lwc1   $f10, 0x14($a0)
/* 0A10 */ swc1   $f8, 0x10($a0)
/* 0A14 */ lwc1   $f18, 0x0($v1)
/* 0A18 */ mul.s  $f4, $f16, $f18
/* 0A1C */ add.s  $f6, $f10, $f4
/* 0A20 */ swc1   $f6, 0x14($a0)
/* 0A24 */ lw     $t7, 0x0($t7)
/* 0A28 */ sw     $a0, 0x28($sp)
/* 0A2C */ sw     $zero, 0x14($sp)
/* 0A30 */ sw     $t6, 0x10($sp)
/* 0A34 */ lw     $t8, 0x0($t7)
/* 0A38 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $gp, 0x20($sp)
/* 0A48 */ lw     $a0, 0x28($sp)
/* 0A4C */ lw     $v0, GOT_D_8008C950($gp)
/* 0A50 */ lh     $t0, 0x0($a0)
/* 0A54 */ lh     $t4, 0x2($a0)
/* 0A58 */ lbu    $t1, 0x0($v0)
/* 0A5C */ lw     $v1, GOT_D_8008C958($gp)
/* 0A60 */ lw     $at, GOT_ro($gp)
/* 0A64 */ sll    $t2, $t1, 3
/* 0A68 */ subu   $t2, $t2, $t1
/* 0A6C */ sll    $t2, $t2, 3
/* 0A70 */ subu   $t2, $t2, $t1
/* 0A74 */ sll    $t2, $t2, 2
/* 0A78 */ addu   $t2, $t2, $t1
/* 0A7C */ sll    $t2, $t2, 2
/* 0A80 */ addu   $t3, $t0, $t2
/* 0A84 */ sh     $t3, 0x0($a0)
/* 0A88 */ lbu    $t5, 0x0($v0)
/* 0A8C */ lwc1   $f10, 0x28($a0)
/* 0A90 */ lw     $t8, 0xDC($a0)
/* 0A94 */ sll    $t6, $t5, 2
/* 0A98 */ addu   $t6, $t6, $t5
/* 0A9C */ sll    $t6, $t6, 2
/* 0AA0 */ subu   $t6, $t6, $t5
/* 0AA4 */ sll    $t6, $t6, 2
/* 0AA8 */ subu   $t6, $t6, $t5
/* 0AAC */ sll    $t6, $t6, 2
/* 0AB0 */ addu   $t7, $t4, $t6
/* 0AB4 */ sh     $t7, 0x2($a0)
/* 0AB8 */ lwc1   $f16, 0x0($v1)
/* 0ABC */ lwc1   $f8, %lo(ro_10)($at)
/* 0AC0 */ mul.s  $f18, $f8, $f16
/* 0AC4 */ sub.s  $f4, $f10, $f18
/* 0AC8 */ swc1   $f4, 0x28($a0)
/* 0ACC */ lbu    $t9, 0x0($v0)
/* 0AD0 */ subu   $t1, $t8, $t9
/* 0AD4 */ bgez   $t1, .LAEC
/* 0AD8 */ sw     $t1, 0xDC($a0)
/* 0ADC */ lw     $t9, GOT_objFreeObject($gp)
/* 0AE0 */ jalr   $t9
/* 0AE4 */ nop
/* 0AE8 */ lw     $gp, 0x20($sp)
.LAEC:
/* 0AEC */ lw     $ra, 0x24($sp)
/* 0AF0 */ addiu  $sp, $sp, 0x28
/* 0AF4 */ jr     $ra
/* 0AF8 */ nop
/* 0AFC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
ro_4:
    .word 0xBDB851EC  # -0.09f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0x3DCCCCCD  # 0.1f
ro_10:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x3F99999A  # 1.2f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
