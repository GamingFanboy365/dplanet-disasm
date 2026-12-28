# DLL 221 (id 0x800C): IceBall (objects: IceBall, IceBallSmall, ChukaChuck)
# text 0x820, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   IceBall_ctor
dll_dtor   IceBall_dtor
dll_export IceBall_setup  # 0
dll_export IceBall_control  # 1
dll_export IceBall_update  # 2
dll_export IceBall_print  # 3
dll_export IceBall_free  # 4
dll_export IceBall_getModelFlags  # 5
dll_export IceBall_getStateSize  # 6
dll_header_end

dll_got
got_import objHitsOff, 0x10
got_import D_8008C958, 0x14
got_import objFreeObject, 0x18
got_import objMove, 0x1C
got_import objSetAttack, 0x20
got_import objSetHitRadius, 0x24
got_import objHitsOn, 0x28
got_import objGetPlayer, 0x2C
got_import objGetSidekick, 0x30
got_import objDrawModel, 0x34
got_import camDisableShakeOffset, 0x38
got_import camEnableShakeOffset, 0x3C
got_import camSetShake, 0x40
got_import gDLL_amsfx, 0x44
got_import gDLL_partfx, 0x48
got_import objGetList, 0x4C
dll_gp_relocs
    .word IceBall_setup
    .word IceBall_control
    .word IceBall_print
    .word IceBall_free
    .word IceBall_hitTarget
    .word IceBall_hitGround
    .word IceBall_objectExists
dll_data_relocs
dll_got_end

dll_text

glabel IceBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel IceBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel IceBall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ addiu  $t6, $zero, 0xB4
/* 003C */ sw     $t6, 0xDC($a0)
/* 0040 */ lw     $t9, GOT_objHitsOff($gp)
/* 0044 */ sw     $a0, 0x20($sp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $a0, 0x20($sp)
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ addiu  $t7, $zero, 0xFF
/* 005C */ lw     $v0, 0x64($a0)
/* 0060 */ sb     $t7, 0x36($a0)
/* 0064 */ beql   $v0, $zero, .L94
/* 0068 */ lw     $ra, 0x1C($sp)
/* 006C */ lw     $t8, 0x30($v0)
/* 0070 */ lui    $at, 0x4020
/* 0074 */ mtc1   $at, $f6
/* 0078 */ ori    $t9, $t8, 0x810
/* 007C */ sw     $t9, 0x30($v0)
/* 0080 */ lw     $v0, 0x64($a0)
/* 0084 */ lwc1   $f4, 0x0($v0)
/* 0088 */ mul.s  $f8, $f4, $f6
/* 008C */ swc1   $f8, 0x2C($v0)
/* 0090 */ lw     $ra, 0x1C($sp)
.L94:
/* 0094 */ addiu  $sp, $sp, 0x20
/* 0098 */ jr     $ra
/* 009C */ nop

# export 1
glabel IceBall_control
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x20
/* 00B0 */ sw     $s0, 0x14($sp)
/* 00B4 */ or     $s0, $a0, $zero
/* 00B8 */ sw     $ra, 0x1C($sp)
/* 00BC */ sw     $gp, 0x18($sp)
/* 00C0 */ lw     $v0, GOT_D_8008C958($gp)
/* 00C4 */ lw     $t6, 0xDC($s0)
/* 00C8 */ lwc1   $f8, 0x0($v0)
/* 00CC */ mtc1   $t6, $f4
/* 00D0 */ nop
/* 00D4 */ cvt.s.w $f6, $f4
/* 00D8 */ sub.s  $f10, $f6, $f8
/* 00DC */ trunc.w.s $f16, $f10
/* 00E0 */ mfc1   $t9, $f16
/* 00E4 */ nop
/* 00E8 */ bgez   $t9, .L108
/* 00EC */ sw     $t9, 0xDC($s0)
/* 00F0 */ lw     $t9, GOT_objFreeObject($gp)
/* 00F4 */ or     $a0, $s0, $zero
/* 00F8 */ jalr   $t9
/* 00FC */ nop
/* 0100 */ b      .L2C0
/* 0104 */ lw     $gp, 0x18($sp)
.L108:
/* 0108 */ lbu    $t0, 0x36($s0)
/* 010C */ beql   $t0, $zero, .L2C4
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ lw     $at, GOT_ro($gp)
/* 0118 */ lwc1   $f4, 0x0($v0)
/* 011C */ lwc1   $f8, 0x28($s0)
/* 0120 */ lwc1   $f18, %lo(ro_0)($at)
/* 0124 */ lw     $at, GOT_ro($gp)
/* 0128 */ lh     $t1, 0x0($s0)
/* 012C */ mul.s  $f6, $f18, $f4
/* 0130 */ lh     $t3, 0x4($s0)
/* 0134 */ lh     $t5, 0x2($s0)
/* 0138 */ addiu  $t2, $t1, 0x38E
/* 013C */ addiu  $t4, $t3, 0x38E
/* 0140 */ addiu  $t6, $t5, 0x38E
/* 0144 */ or     $a0, $s0, $zero
/* 0148 */ sub.s  $f10, $f8, $f6
/* 014C */ lwc1   $f8, 0x24($s0)
/* 0150 */ swc1   $f10, 0x28($s0)
/* 0154 */ lwc1   $f16, 0x28($s0)
/* 0158 */ lwc1   $f18, %lo(ro_4)($at)
/* 015C */ sh     $t2, 0x0($s0)
/* 0160 */ sh     $t4, 0x4($s0)
/* 0164 */ mul.s  $f4, $f16, $f18
/* 0168 */ sh     $t6, 0x2($s0)
/* 016C */ lwc1   $f18, 0x2C($s0)
/* 0170 */ swc1   $f4, 0x28($s0)
/* 0174 */ lwc1   $f0, 0x0($v0)
/* 0178 */ lwc1   $f10, 0x28($s0)
/* 017C */ lw     $t9, GOT_objMove($gp)
/* 0180 */ mul.s  $f6, $f8, $f0
/* 0184 */ nop
/* 0188 */ mul.s  $f16, $f10, $f0
/* 018C */ nop
/* 0190 */ mul.s  $f4, $f18, $f0
/* 0194 */ mfc1   $a1, $f6
/* 0198 */ mfc1   $a2, $f16
/* 019C */ mfc1   $a3, $f4
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x18($sp)
/* 01AC */ or     $a0, $s0, $zero
/* 01B0 */ addiu  $a1, $zero, 0xA
/* 01B4 */ lw     $t9, GOT_objSetAttack($gp)
/* 01B8 */ addiu  $a2, $zero, 0x1
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x18($sp)
/* 01CC */ or     $a0, $s0, $zero
/* 01D0 */ addiu  $a1, $zero, 0x5
/* 01D4 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ or     $a0, $s0, $zero
/* 01E8 */ lw     $t9, GOT_objHitsOn($gp)
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $v1, 0x54($s0)
/* 01F8 */ lw     $gp, 0x18($sp)
/* 01FC */ lw     $t7, 0x48($v1)
/* 0200 */ beql   $t7, $zero, .L284
/* 0204 */ lb     $t4, 0x9D($v1)
/* 0208 */ lw     $t9, GOT_objGetPlayer($gp)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $t8, 0x54($s0)
/* 0218 */ lw     $gp, 0x18($sp)
/* 021C */ lw     $t9, 0x48($t8)
/* 0220 */ beq    $v0, $t9, .L248
/* 0224 */ nop
/* 0228 */ lw     $t9, GOT_objGetSidekick($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $v1, 0x54($s0)
/* 0238 */ lw     $gp, 0x18($sp)
/* 023C */ lw     $t0, 0x48($v1)
/* 0240 */ bnel   $v0, $t0, .L284
/* 0244 */ lb     $t4, 0x9D($v1)
.L248:
/* 0248 */ lw     $t9, GOT_text($gp)
/* 024C */ or     $a0, $s0, $zero
/* 0250 */ addiu  $t9, $t9, %lo(IceBall_hitTarget)
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ lw     $v1, 0x54($s0)
/* 0260 */ lw     $gp, 0x18($sp)
/* 0264 */ addiu  $t1, $zero, 0x78
/* 0268 */ sb     $zero, 0x36($s0)
/* 026C */ sw     $t1, 0xDC($s0)
/* 0270 */ lh     $t2, 0x58($v1)
/* 0274 */ andi   $t3, $t2, 0xFFFE
/* 0278 */ b      .L2C0
/* 027C */ sh     $t3, 0x58($v1)
/* 0280 */ lb     $t4, 0x9D($v1)
.L284:
/* 0284 */ beql   $t4, $zero, .L2C4
/* 0288 */ lw     $ra, 0x1C($sp)
/* 028C */ lw     $t9, GOT_text($gp)
/* 0290 */ or     $a0, $s0, $zero
/* 0294 */ addiu  $t9, $t9, %lo(IceBall_hitGround)
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ lw     $v1, 0x54($s0)
/* 02A4 */ lw     $gp, 0x18($sp)
/* 02A8 */ addiu  $t5, $zero, 0x78
/* 02AC */ sb     $zero, 0x36($s0)
/* 02B0 */ sw     $t5, 0xDC($s0)
/* 02B4 */ lh     $t6, 0x58($v1)
/* 02B8 */ andi   $t7, $t6, 0xFFFE
/* 02BC */ sh     $t7, 0x58($v1)
.L2C0:
/* 02C0 */ lw     $ra, 0x1C($sp)
.L2C4:
/* 02C4 */ lw     $s0, 0x14($sp)
/* 02C8 */ addiu  $sp, $sp, 0x20
/* 02CC */ jr     $ra
/* 02D0 */ nop

# export 2
glabel IceBall_update
/* 02D4 */ sw     $a0, 0x0($sp)
/* 02D8 */ jr     $ra
/* 02DC */ nop

# export 3
glabel IceBall_print
/* 02E0 */ lui    $gp, 0x0
/* 02E4 */ ori    $gp, $gp, 0x0
/* 02E8 */ nop
/* 02EC */ addiu  $sp, $sp, -0x28
/* 02F0 */ sw     $ra, 0x24($sp)
/* 02F4 */ sw     $gp, 0x20($sp)
/* 02F8 */ lb     $t6, 0x3F($sp)
/* 02FC */ lw     $t7, 0x38($sp)
/* 0300 */ lui    $at, 0x3F80
/* 0304 */ beql   $t6, $zero, .L328
/* 0308 */ lw     $ra, 0x24($sp)
/* 030C */ lw     $t9, GOT_objDrawModel($gp)
/* 0310 */ mtc1   $at, $f18
/* 0314 */ sw     $t7, 0x10($sp)
/* 0318 */ jalr   $t9
/* 031C */ swc1   $f18, 0x14($sp)
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ lw     $ra, 0x24($sp)
.L328:
/* 0328 */ addiu  $sp, $sp, 0x28
/* 032C */ jr     $ra
/* 0330 */ nop

# export 4
glabel IceBall_free
/* 0334 */ lui    $gp, 0x0
/* 0338 */ ori    $gp, $gp, 0x0
/* 033C */ nop
/* 0340 */ addiu  $sp, $sp, -0x20
/* 0344 */ sw     $ra, 0x1C($sp)
/* 0348 */ sw     $gp, 0x18($sp)
/* 034C */ sw     $a0, 0x20($sp)
/* 0350 */ sw     $a1, 0x24($sp)
/* 0354 */ lw     $t9, GOT_camDisableShakeOffset($gp)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x18($sp)
/* 0364 */ lw     $ra, 0x1C($sp)
/* 0368 */ addiu  $sp, $sp, 0x20
/* 036C */ jr     $ra
/* 0370 */ nop

# export 5
glabel IceBall_getModelFlags
/* 0374 */ sw     $a0, 0x0($sp)
/* 0378 */ or     $v0, $zero, $zero
/* 037C */ jr     $ra
/* 0380 */ nop

# export 6
glabel IceBall_getStateSize
/* 0384 */ sw     $a0, 0x0($sp)
/* 0388 */ sw     $a1, 0x4($sp)
/* 038C */ addiu  $v0, $zero, 0x2
/* 0390 */ jr     $ra
/* 0394 */ nop

# hit the player or helper: shake, sound, splinters, order 0x80 to its owner if he still exists
glabel IceBall_hitTarget
/* 0398 */ lui    $gp, 0x0
/* 039C */ ori    $gp, $gp, 0x0
/* 03A0 */ nop
/* 03A4 */ addiu  $sp, $sp, -0x40
/* 03A8 */ sw     $s3, 0x34($sp)
/* 03AC */ or     $s3, $a0, $zero
/* 03B0 */ sw     $ra, 0x3C($sp)
/* 03B4 */ sw     $gp, 0x38($sp)
/* 03B8 */ sw     $s2, 0x30($sp)
/* 03BC */ sw     $s1, 0x2C($sp)
/* 03C0 */ sw     $s0, 0x28($sp)
/* 03C4 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $gp, 0x38($sp)
/* 03D4 */ lui    $at, 0x3F80
/* 03D8 */ mtc1   $at, $f12
/* 03DC */ lw     $t9, GOT_camSetShake($gp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x38($sp)
/* 03EC */ sw     $zero, 0x10($sp)
/* 03F0 */ sw     $zero, 0x14($sp)
/* 03F4 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 03F8 */ sw     $zero, 0x18($sp)
/* 03FC */ or     $a0, $s3, $zero
/* 0400 */ lw     $t6, 0x0($t6)
/* 0404 */ addiu  $a1, $zero, 0x4B1
/* 0408 */ addiu  $a2, $zero, 0x7F
/* 040C */ lw     $t7, 0x0($t6)
/* 0410 */ or     $a3, $zero, $zero
/* 0414 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0418 */ jalr   $t9
/* 041C */ nop
/* 0420 */ lh     $v1, 0x46($s3)
/* 0424 */ addiu  $at, $zero, 0x2CB
/* 0428 */ lw     $gp, 0x38($sp)
/* 042C */ bnel   $v1, $at, .L4CC
/* 0430 */ addiu  $at, $zero, 0x64
/* 0434 */ lw     $a0, 0xC4($s3)
/* 0438 */ beql   $a0, $zero, .L47C
/* 043C */ or     $s0, $zero, $zero
/* 0440 */ lw     $t9, GOT_text($gp)
/* 0444 */ addiu  $t9, $t9, %lo(IceBall_objectExists)
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ beqz   $v0, .L478
/* 0454 */ lw     $gp, 0x38($sp)
/* 0458 */ lw     $a0, 0xC4($s3)
/* 045C */ addiu  $a1, $zero, 0x80
/* 0460 */ lw     $t8, 0x68($a0)
/* 0464 */ lw     $t0, 0x0($t8)
/* 0468 */ lw     $t9, 0x20($t0)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x38($sp)
.L478:
/* 0478 */ or     $s0, $zero, $zero
.L47C:
/* 047C */ addiu  $s2, $zero, 0x19
/* 0480 */ lw     $s1, GOT_gDLL_partfx($gp)
.L484:
/* 0484 */ lw     $t2, 0x0($s1)
/* 0488 */ addiu  $t1, $zero, -0x1
/* 048C */ sw     $t1, 0x10($sp)
/* 0490 */ sw     $zero, 0x14($sp)
/* 0494 */ lw     $t3, 0x0($t2)
/* 0498 */ or     $a0, $s3, $zero
/* 049C */ addiu  $a1, $zero, 0x340
/* 04A0 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 04A4 */ or     $a2, $zero, $zero
/* 04A8 */ addiu  $a3, $zero, 0x1
/* 04AC */ jalr   $t9
/* 04B0 */ nop
/* 04B4 */ addiu  $s0, $s0, 0x1
/* 04B8 */ bne    $s0, $s2, .L484
/* 04BC */ lw     $gp, 0x38($sp)
/* 04C0 */ b      .L608
/* 04C4 */ lw     $ra, 0x3C($sp)
/* 04C8 */ addiu  $at, $zero, 0x64
.L4CC:
/* 04CC */ bnel   $v1, $at, .L56C
/* 04D0 */ addiu  $at, $zero, 0x30A
/* 04D4 */ lw     $a0, 0xC4($s3)
/* 04D8 */ beql   $a0, $zero, .L51C
/* 04DC */ or     $s0, $zero, $zero
/* 04E0 */ lw     $t9, GOT_text($gp)
/* 04E4 */ addiu  $t9, $t9, %lo(IceBall_objectExists)
/* 04E8 */ jalr   $t9
/* 04EC */ nop
/* 04F0 */ beqz   $v0, .L518
/* 04F4 */ lw     $gp, 0x38($sp)
/* 04F8 */ lw     $a0, 0xC4($s3)
/* 04FC */ addiu  $a1, $zero, 0x80
/* 0500 */ lw     $t4, 0x68($a0)
/* 0504 */ lw     $t5, 0x0($t4)
/* 0508 */ lw     $t9, 0x24($t5)
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x38($sp)
.L518:
/* 0518 */ or     $s0, $zero, $zero
.L51C:
/* 051C */ addiu  $s2, $zero, 0x19
/* 0520 */ lw     $s1, GOT_gDLL_partfx($gp)
.L524:
/* 0524 */ lw     $t7, 0x0($s1)
/* 0528 */ addiu  $t6, $zero, -0x1
/* 052C */ sw     $t6, 0x10($sp)
/* 0530 */ sw     $zero, 0x14($sp)
/* 0534 */ lw     $t8, 0x0($t7)
/* 0538 */ or     $a0, $s3, $zero
/* 053C */ addiu  $a1, $zero, 0x343
/* 0540 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0544 */ or     $a2, $zero, $zero
/* 0548 */ addiu  $a3, $zero, 0x1
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ addiu  $s0, $s0, 0x1
/* 0558 */ bne    $s0, $s2, .L524
/* 055C */ lw     $gp, 0x38($sp)
/* 0560 */ b      .L608
/* 0564 */ lw     $ra, 0x3C($sp)
/* 0568 */ addiu  $at, $zero, 0x30A
.L56C:
/* 056C */ bnel   $v1, $at, .L608
/* 0570 */ lw     $ra, 0x3C($sp)
/* 0574 */ lw     $a0, 0xC4($s3)
/* 0578 */ beql   $a0, $zero, .L5C0
/* 057C */ or     $s0, $zero, $zero
/* 0580 */ lw     $t9, GOT_text($gp)
/* 0584 */ addiu  $t9, $t9, %lo(IceBall_objectExists)
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ beqz   $v0, .L5BC
/* 0594 */ lw     $gp, 0x38($sp)
/* 0598 */ lw     $a0, 0xC4($s3)
/* 059C */ addiu  $a1, $zero, 0x80
/* 05A0 */ or     $a2, $zero, $zero
/* 05A4 */ lw     $t0, 0x68($a0)
/* 05A8 */ lw     $t1, 0x0($t0)
/* 05AC */ lw     $t9, 0x24($t1)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x38($sp)
.L5BC:
/* 05BC */ or     $s0, $zero, $zero
.L5C0:
/* 05C0 */ addiu  $s2, $zero, 0x19
/* 05C4 */ lw     $s1, GOT_gDLL_partfx($gp)
.L5C8:
/* 05C8 */ lw     $t3, 0x0($s1)
/* 05CC */ addiu  $t2, $zero, -0x1
/* 05D0 */ sw     $t2, 0x10($sp)
/* 05D4 */ sw     $zero, 0x14($sp)
/* 05D8 */ lw     $t4, 0x0($t3)
/* 05DC */ or     $a0, $s3, $zero
/* 05E0 */ addiu  $a1, $zero, 0x343
/* 05E4 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 05E8 */ or     $a2, $zero, $zero
/* 05EC */ addiu  $a3, $zero, 0x1
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ addiu  $s0, $s0, 0x1
/* 05FC */ bne    $s0, $s2, .L5C8
/* 0600 */ lw     $gp, 0x38($sp)
/* 0604 */ lw     $ra, 0x3C($sp)
.L608:
/* 0608 */ lw     $s0, 0x28($sp)
/* 060C */ lw     $s1, 0x2C($sp)
/* 0610 */ lw     $s2, 0x30($sp)
/* 0614 */ lw     $s3, 0x34($sp)
/* 0618 */ jr     $ra
/* 061C */ addiu  $sp, $sp, 0x40

# hit the scenery: splinters, sound, shake
glabel IceBall_hitGround
/* 0620 */ lui    $gp, 0x0
/* 0624 */ ori    $gp, $gp, 0x0
/* 0628 */ nop
/* 062C */ addiu  $sp, $sp, -0x40
/* 0630 */ sw     $s3, 0x34($sp)
/* 0634 */ or     $s3, $a0, $zero
/* 0638 */ sw     $ra, 0x3C($sp)
/* 063C */ sw     $gp, 0x38($sp)
/* 0640 */ sw     $s2, 0x30($sp)
/* 0644 */ sw     $s1, 0x2C($sp)
/* 0648 */ sw     $s0, 0x28($sp)
/* 064C */ lh     $v0, 0x46($s3)
/* 0650 */ addiu  $at, $zero, 0x2CB
/* 0654 */ or     $s0, $zero, $zero
/* 0658 */ bne    $v0, $at, .L6A8
/* 065C */ addiu  $s2, $zero, 0x19
/* 0660 */ lw     $s1, GOT_gDLL_partfx($gp)
.L664:
/* 0664 */ lw     $t7, 0x0($s1)
/* 0668 */ addiu  $t6, $zero, -0x1
/* 066C */ sw     $t6, 0x10($sp)
/* 0670 */ sw     $zero, 0x14($sp)
/* 0674 */ lw     $t8, 0x0($t7)
/* 0678 */ or     $a0, $s3, $zero
/* 067C */ addiu  $a1, $zero, 0x342
/* 0680 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0684 */ or     $a2, $zero, $zero
/* 0688 */ addiu  $a3, $zero, 0x1
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ addiu  $s0, $s0, 0x1
/* 0698 */ bne    $s0, $s2, .L664
/* 069C */ lw     $gp, 0x38($sp)
/* 06A0 */ b      .L700
/* 06A4 */ nop
.L6A8:
/* 06A8 */ addiu  $at, $zero, 0x64
/* 06AC */ beq    $v0, $at, .L6BC
/* 06B0 */ or     $s0, $zero, $zero
/* 06B4 */ addiu  $at, $zero, 0x30A
/* 06B8 */ bne    $v0, $at, .L700
.L6BC:
/* 06BC */ addiu  $s2, $zero, 0x19
/* 06C0 */ lw     $s1, GOT_gDLL_partfx($gp)
.L6C4:
/* 06C4 */ lw     $t1, 0x0($s1)
/* 06C8 */ addiu  $t0, $zero, -0x1
/* 06CC */ sw     $t0, 0x10($sp)
/* 06D0 */ sw     $zero, 0x14($sp)
/* 06D4 */ lw     $t2, 0x0($t1)
/* 06D8 */ or     $a0, $s3, $zero
/* 06DC */ addiu  $a1, $zero, 0x344
/* 06E0 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 06E4 */ or     $a2, $zero, $zero
/* 06E8 */ addiu  $a3, $zero, 0x1
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ addiu  $s0, $s0, 0x1
/* 06F8 */ bne    $s0, $s2, .L6C4
/* 06FC */ lw     $gp, 0x38($sp)
.L700:
/* 0700 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0704 */ sw     $zero, 0x10($sp)
/* 0708 */ sw     $zero, 0x14($sp)
/* 070C */ lw     $t3, 0x0($t3)
/* 0710 */ sw     $zero, 0x18($sp)
/* 0714 */ or     $a0, $s3, $zero
/* 0718 */ lw     $t4, 0x0($t3)
/* 071C */ addiu  $a1, $zero, 0x4B1
/* 0720 */ addiu  $a2, $zero, 0x40
/* 0724 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0728 */ or     $a3, $zero, $zero
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ lw     $gp, 0x38($sp)
/* 0738 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ lw     $gp, 0x38($sp)
/* 0748 */ lui    $at, 0x3F80
/* 074C */ mtc1   $at, $f12
/* 0750 */ lw     $t9, GOT_camSetShake($gp)
/* 0754 */ jalr   $t9
/* 0758 */ nop
/* 075C */ lw     $gp, 0x38($sp)
/* 0760 */ lw     $ra, 0x3C($sp)
/* 0764 */ lw     $s0, 0x28($sp)
/* 0768 */ lw     $s1, 0x2C($sp)
/* 076C */ lw     $s2, 0x30($sp)
/* 0770 */ lw     $s3, 0x34($sp)
/* 0774 */ jr     $ra
/* 0778 */ addiu  $sp, $sp, 0x40

# looks an object pointer up in the object list
glabel IceBall_objectExists
/* 077C */ lui    $gp, 0x0
/* 0780 */ ori    $gp, $gp, 0x0
/* 0784 */ nop
/* 0788 */ addiu  $sp, $sp, -0x38
/* 078C */ sw     $ra, 0x1C($sp)
/* 0790 */ sw     $gp, 0x18($sp)
/* 0794 */ or     $a2, $a0, $zero
/* 0798 */ lw     $t9, GOT_objGetList($gp)
/* 079C */ addiu  $a0, $sp, 0x34
/* 07A0 */ addiu  $a1, $sp, 0x30
/* 07A4 */ jalr   $t9
/* 07A8 */ sw     $a2, 0x38($sp)
/* 07AC */ lw     $v1, 0x34($sp)
/* 07B0 */ lw     $t6, 0x30($sp)
/* 07B4 */ lw     $gp, 0x18($sp)
/* 07B8 */ lw     $a2, 0x38($sp)
/* 07BC */ slt    $at, $v1, $t6
/* 07C0 */ beqz   $at, .L800
/* 07C4 */ sll    $t7, $v1, 2
/* 07C8 */ addu   $a0, $v0, $t7
/* 07CC */ lw     $t9, 0x34($sp)
.L7D0:
/* 07D0 */ lw     $t8, 0x0($a0)
/* 07D4 */ addiu  $a0, $a0, 0x4
/* 07D8 */ addiu  $t0, $t9, 0x1
/* 07DC */ bne    $a2, $t8, .L7EC
/* 07E0 */ sw     $t0, 0x34($sp)
/* 07E4 */ b      .L804
/* 07E8 */ addiu  $v0, $zero, 0x1
.L7EC:
/* 07EC */ lw     $v1, 0x34($sp)
/* 07F0 */ lw     $t1, 0x30($sp)
/* 07F4 */ slt    $at, $v1, $t1
/* 07F8 */ bnel   $at, $zero, .L7D0
/* 07FC */ lw     $t9, 0x34($sp)
.L800:
/* 0800 */ or     $v0, $zero, $zero
.L804:
/* 0804 */ lw     $ra, 0x1C($sp)
/* 0808 */ addiu  $sp, $sp, 0x38
/* 080C */ jr     $ra
/* 0810 */ nop
/* 0814 */ nop
/* 0818 */ nop
/* 081C */ nop

dll_rodata
ro_0:
    .word 0x3D8F5C29  # 0.07f
ro_4:
    .word 0x3F7851EC  # 0.97f
    .word 0x00000000
    .word 0x00000000
