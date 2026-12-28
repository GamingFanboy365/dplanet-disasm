# DLL 707 (id 0x81F2): KamerianBoss (objects: KamerianBoss)
# text 0x2100, rodata 0xC0, data 0x20, bss 0x500
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   KamerianBoss_ctor
dll_dtor   KamerianBoss_dtor
dll_export KamerianBoss_setup  # 0
dll_export KamerianBoss_control  # 1
dll_export KamerianBoss_update  # 2
dll_export KamerianBoss_print  # 3
dll_export KamerianBoss_free  # 4
dll_export KamerianBoss_getModelFlags  # 5
dll_export KamerianBoss_getStateSize  # 6
dll_header_end

dll_got
got_import objNewPlacement, 0x10
got_import objSetupObject, 0x14
got_import cosTable, 0x18
got_import sinTable, 0x1C
got_import objSetAnim, 0x20
got_import bzero, 0x24
got_import objHitsOn, 0x28
got_import texLoad, 0x2C
got_import sqrtf, 0x30
got_import arctan2f, 0x34
got_import playerTrailGet, 0x38
got_import arctan2Table, 0x3C
got_import D_8008C950, 0x40
got_import mathRnd, 0x44
got_import objFindTexture, 0x48
got_import objGetPlayer, 0x4C
got_import objFreeObject, 0x50
got_import D_8008C958, 0x54
got_import objAdvanceAnim, 0x58
got_import objFindJoint, 0x5C
got_import gDLL_amsfx, 0x60
got_import objSetHitModelNo, 0x64
got_import menuSet, 0x68
got_import D_8008CA24, 0x6C
got_import objDrawModel, 0x70
got_import texDrawRectsScaled, 0x74
got_import objGetAttachPoint, 0x78
got_import objFreeObjectType, 0x7C
dll_gp_relocs
    .word KamerianBoss_enableHitSphere
    .word KamerianBoss_disableHitSphere
    .word KamerianBoss_createEmitter
    .word KamerianBoss_shoot
    .word KamerianBoss_setup
    .word KamerianBoss_calcLaunchAngle
    .word KamerianBoss_attackFlame
    .word KamerianBoss_attackAcid
    .word KamerianBoss_updateTextures
    .word KamerianBoss_moveEmitter
    .word KamerianBoss_control
    .word KamerianBoss_print
    .word KamerianBoss_free
dll_data_relocs
dll_got_end

dll_text

glabel KamerianBoss_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel KamerianBoss_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# sets the size of hit sphere 0-2 in the model (0x18, 0x18, 0x2C) at the end of an opening animation
glabel KamerianBoss_enableHitSphere
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x8
/* 0028 */ beqz   $a0, .L48
/* 002C */ addiu  $at, $zero, 0x1
/* 0030 */ beq    $a0, $at, .L48
/* 0034 */ addiu  $at, $zero, 0x2
/* 0038 */ beq    $a0, $at, .L54
/* 003C */ addiu  $t7, $zero, 0x2C
/* 0040 */ b      .L58
/* 0044 */ nop
.L48:
/* 0048 */ addiu  $t6, $zero, 0x18
/* 004C */ b      .L58
/* 0050 */ sw     $t6, 0x4($sp)
.L54:
/* 0054 */ sw     $t7, 0x4($sp)
.L58:
/* 0058 */ lw     $t9, GOT_data($gp)
/* 005C */ sll    $t1, $a0, 3
/* 0060 */ lw     $t8, 0x4($sp)
/* 0064 */ lw     $t9, %lo(data_8)($t9)
/* 0068 */ subu   $t1, $t1, $a0
/* 006C */ sll    $t1, $t1, 1
/* 0070 */ lw     $t0, 0x28($t9)
/* 0074 */ addu   $t2, $t0, $t1
/* 0078 */ sh     $t8, 0x2($t2)
/* 007C */ jr     $ra
/* 0080 */ addiu  $sp, $sp, 0x8

# sets the size of hit sphere n in the model to 0
glabel KamerianBoss_disableHitSphere
/* 0084 */ lui    $gp, 0x0
/* 0088 */ ori    $gp, $gp, 0x0
/* 008C */ nop
/* 0090 */ lw     $t6, GOT_data($gp)
/* 0094 */ sll    $t8, $a0, 3
/* 0098 */ subu   $t8, $t8, $a0
/* 009C */ lw     $t6, %lo(data_8)($t6)
/* 00A0 */ sll    $t8, $t8, 1
/* 00A4 */ lw     $t7, 0x28($t6)
/* 00A8 */ addu   $t9, $t7, $t8
/* 00AC */ sh     $zero, 0x2($t9)
/* 00B0 */ jr     $ra
/* 00B4 */ nop

# creates an FXEmit (0xD4) for the given particle number
glabel KamerianBoss_createEmitter
/* 00B8 */ lui    $gp, 0x0
/* 00BC */ ori    $gp, $gp, 0x0
/* 00C0 */ nop
/* 00C4 */ addiu  $sp, $sp, -0x28
/* 00C8 */ sw     $ra, 0x24($sp)
/* 00CC */ sw     $gp, 0x20($sp)
/* 00D0 */ sw     $a0, 0x28($sp)
/* 00D4 */ sw     $a1, 0x2C($sp)
/* 00D8 */ sw     $a2, 0x30($sp)
/* 00DC */ sw     $a3, 0x34($sp)
/* 00E0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 00E4 */ addiu  $a0, $zero, 0x2C
/* 00E8 */ addiu  $a1, $zero, 0xD4
/* 00EC */ jalr   $t9
/* 00F0 */ nop
/* 00F4 */ lw     $gp, 0x20($sp)
/* 00F8 */ addiu  $v1, $zero, 0xFF
/* 00FC */ addiu  $t0, $zero, 0x1
/* 0100 */ addiu  $t6, $zero, 0x2
/* 0104 */ sb     $v1, 0x6($v0)
/* 0108 */ sb     $v1, 0x7($v0)
/* 010C */ sb     $t6, 0x4($v0)
/* 0110 */ sb     $t0, 0x5($v0)
/* 0114 */ lwc1   $f4, 0x2C($sp)
/* 0118 */ addiu  $a3, $zero, -0x1
/* 011C */ addiu  $t8, $zero, 0x1
/* 0120 */ swc1   $f4, 0x8($v0)
/* 0124 */ lwc1   $f6, 0x30($sp)
/* 0128 */ or     $a2, $a3, $zero
/* 012C */ or     $a0, $v0, $zero
/* 0130 */ swc1   $f6, 0xC($v0)
/* 0134 */ lwc1   $f8, 0x34($sp)
/* 0138 */ sh     $a3, 0x1E($v0)
/* 013C */ sh     $a3, 0x20($v0)
/* 0140 */ sb     $zero, 0x24($v0)
/* 0144 */ sb     $t0, 0x28($v0)
/* 0148 */ sb     $zero, 0x23($v0)
/* 014C */ sb     $zero, 0x22($v0)
/* 0150 */ sb     $zero, 0x25($v0)
/* 0154 */ sb     $zero, 0x26($v0)
/* 0158 */ sb     $zero, 0x27($v0)
/* 015C */ sb     $zero, 0x18($v0)
/* 0160 */ sb     $zero, 0x19($v0)
/* 0164 */ swc1   $f8, 0x10($v0)
/* 0168 */ lw     $t7, 0x38($sp)
/* 016C */ sh     $t8, 0x1C($v0)
/* 0170 */ sb     $zero, 0x29($v0)
/* 0174 */ sh     $t7, 0x1A($v0)
/* 0178 */ lw     $t9, GOT_objSetupObject($gp)
/* 017C */ sw     $zero, 0x10($sp)
/* 0180 */ addiu  $a1, $zero, 0x5
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ beqz   $v0, .L1A0
/* 0194 */ or     $v1, $v0, $zero
/* 0198 */ lw     $t9, 0x28($sp)
/* 019C */ sw     $t9, 0xC4($v0)
.L1A0:
/* 01A0 */ or     $v0, $v1, $zero
/* 01A4 */ lw     $ra, 0x24($sp)
/* 01A8 */ addiu  $sp, $sp, 0x28
/* 01AC */ jr     $ra
/* 01B0 */ nop

# creates a projectile with direction, pitch and speed
glabel KamerianBoss_shoot
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x38
/* 01C4 */ sw     $ra, 0x24($sp)
/* 01C8 */ sw     $gp, 0x20($sp)
/* 01CC */ sw     $s0, 0x1C($sp)
/* 01D0 */ sw     $a0, 0x38($sp)
/* 01D4 */ sw     $a1, 0x3C($sp)
/* 01D8 */ sw     $a2, 0x40($sp)
/* 01DC */ sw     $a3, 0x44($sp)
/* 01E0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 01E4 */ addiu  $a0, $zero, 0x24
/* 01E8 */ lw     $a1, 0x54($sp)
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lwc1   $f4, 0x3C($sp)
/* 01F8 */ lw     $gp, 0x20($sp)
/* 01FC */ addiu  $v1, $zero, 0x1
/* 0200 */ swc1   $f4, 0x8($v0)
/* 0204 */ lwc1   $f6, 0x40($sp)
/* 0208 */ addiu  $t0, $zero, 0xFF
/* 020C */ or     $a0, $v0, $zero
/* 0210 */ swc1   $f6, 0xC($v0)
/* 0214 */ lwc1   $f8, 0x44($sp)
/* 0218 */ sb     $v1, 0x4($v0)
/* 021C */ sb     $v1, 0x5($v0)
/* 0220 */ sb     $t0, 0x6($v0)
/* 0224 */ sb     $t0, 0x7($v0)
/* 0228 */ swc1   $f8, 0x10($v0)
/* 022C */ lw     $t9, GOT_objSetupObject($gp)
/* 0230 */ sw     $zero, 0x10($sp)
/* 0234 */ addiu  $a1, $zero, 0x5
/* 0238 */ addiu  $a2, $zero, -0x1
/* 023C */ jalr   $t9
/* 0240 */ addiu  $a3, $zero, -0x1
/* 0244 */ lw     $gp, 0x20($sp)
/* 0248 */ beqz   $v0, .L30C
/* 024C */ or     $s0, $v0, $zero
/* 0250 */ lh     $a0, 0x4E($sp)
/* 0254 */ sh     $a0, 0x2($v0)
/* 0258 */ lh     $t6, 0x4A($sp)
/* 025C */ sh     $t6, 0x0($v0)
/* 0260 */ lw     $t9, GOT_cosTable($gp)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ lw     $gp, 0x20($sp)
/* 0270 */ swc1   $f0, 0x2C($sp)
/* 0274 */ lh     $a0, 0x4A($sp)
/* 0278 */ lw     $t9, GOT_sinTable($gp)
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lwc1   $f10, 0x2C($sp)
/* 0288 */ lwc1   $f18, 0x50($sp)
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ mul.s  $f16, $f0, $f10
/* 0294 */ nop
/* 0298 */ mul.s  $f4, $f16, $f18
/* 029C */ swc1   $f4, 0x24($s0)
/* 02A0 */ lw     $t9, GOT_sinTable($gp)
/* 02A4 */ lh     $a0, 0x4E($sp)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lwc1   $f6, 0x50($sp)
/* 02B4 */ lw     $gp, 0x20($sp)
/* 02B8 */ mul.s  $f8, $f0, $f6
/* 02BC */ swc1   $f8, 0x28($s0)
/* 02C0 */ lw     $t9, GOT_cosTable($gp)
/* 02C4 */ lh     $a0, 0x4E($sp)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ lw     $gp, 0x20($sp)
/* 02D4 */ swc1   $f0, 0x2C($sp)
/* 02D8 */ lh     $a0, 0x4A($sp)
/* 02DC */ lw     $t9, GOT_cosTable($gp)
/* 02E0 */ jalr   $t9
/* 02E4 */ nop
/* 02E8 */ lwc1   $f10, 0x2C($sp)
/* 02EC */ lwc1   $f18, 0x50($sp)
/* 02F0 */ lw     $gp, 0x20($sp)
/* 02F4 */ mul.s  $f16, $f0, $f10
/* 02F8 */ nop
/* 02FC */ mul.s  $f4, $f16, $f18
/* 0300 */ swc1   $f4, 0x2C($s0)
/* 0304 */ lw     $t7, 0x38($sp)
/* 0308 */ sw     $t7, 0xC4($s0)
.L30C:
/* 030C */ lw     $ra, 0x24($sp)
/* 0310 */ lw     $s0, 0x1C($sp)
/* 0314 */ addiu  $sp, $sp, 0x38
/* 0318 */ jr     $ra
/* 031C */ nop

# export 0
glabel KamerianBoss_setup
/* 0320 */ lui    $gp, 0x0
/* 0324 */ ori    $gp, $gp, 0x0
/* 0328 */ nop
/* 032C */ addiu  $sp, $sp, -0x50
/* 0330 */ sdc1   $f20, 0x20($sp)
/* 0334 */ sw     $s4, 0x40($sp)
/* 0338 */ sw     $s0, 0x30($sp)
/* 033C */ mtc1   $zero, $f20
/* 0340 */ or     $s0, $a1, $zero
/* 0344 */ or     $s4, $a0, $zero
/* 0348 */ sw     $ra, 0x4C($sp)
/* 034C */ sw     $gp, 0x48($sp)
/* 0350 */ sw     $s5, 0x44($sp)
/* 0354 */ sw     $s3, 0x3C($sp)
/* 0358 */ sw     $s2, 0x38($sp)
/* 035C */ sw     $s1, 0x34($sp)
/* 0360 */ sdc1   $f22, 0x28($sp)
/* 0364 */ sw     $a2, 0x58($sp)
/* 0368 */ sw     $zero, 0xBC($s4)
/* 036C */ lb     $t6, 0x2A($s0)
/* 0370 */ mfc1   $a2, $f20
/* 0374 */ lw     $s5, 0xB8($s4)
/* 0378 */ sll    $t7, $t6, 8
/* 037C */ sh     $t7, 0x0($s4)
/* 0380 */ lw     $t9, GOT_objSetAnim($gp)
/* 0384 */ or     $a0, $s4, $zero
/* 0388 */ addiu  $a1, $zero, 0x2
/* 038C */ jalr   $t9
/* 0390 */ or     $a3, $zero, $zero
/* 0394 */ lw     $gp, 0x48($sp)
/* 0398 */ or     $a0, $s5, $zero
/* 039C */ addiu  $a1, $zero, 0x100
/* 03A0 */ lw     $t9, GOT_bzero($gp)
/* 03A4 */ jalr   $t9
/* 03A8 */ nop
/* 03AC */ lw     $v0, 0x0($s5)
/* 03B0 */ lw     $gp, 0x48($sp)
/* 03B4 */ swc1   $f20, 0x28($s5)
/* 03B8 */ srl    $t8, $v0, 9
/* 03BC */ xori   $t9, $t8, 0xA
/* 03C0 */ sll    $t0, $t9, 24
/* 03C4 */ srl    $t1, $t0, 15
/* 03C8 */ xor    $t2, $t1, $v0
/* 03CC */ sw     $t2, 0x0($s5)
/* 03D0 */ lw     $t9, GOT_objHitsOn($gp)
/* 03D4 */ or     $a0, $s4, $zero
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $t3, 0x7C($s4)
/* 03E4 */ lw     $gp, 0x48($sp)
/* 03E8 */ addiu  $a0, $zero, 0x2
/* 03EC */ lw     $t4, 0x0($t3)
/* 03F0 */ lw     $at, GOT_data($gp)
/* 03F4 */ lw     $t9, GOT_text($gp)
/* 03F8 */ lw     $t5, 0x0($t4)
/* 03FC */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 0400 */ sw     $t5, %lo(data_8)($at)
/* 0404 */ lw     $at, GOT_bss($gp)
/* 0408 */ jalr   $t9
/* 040C */ sw     $zero, %lo(bss_38)($at)
/* 0410 */ lw     $gp, 0x48($sp)
/* 0414 */ or     $a0, $zero, $zero
/* 0418 */ lw     $t9, GOT_text($gp)
/* 041C */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x48($sp)
/* 042C */ addiu  $a0, $zero, 0x1
/* 0430 */ lw     $t9, GOT_text($gp)
/* 0434 */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lw     $gp, 0x48($sp)
/* 0444 */ lw     $s1, GOT_data($gp)
/* 0448 */ lw     $s2, GOT_bss($gp)
/* 044C */ lw     $s0, GOT_bss($gp)
/* 0450 */ lw     $s3, GOT_bss($gp)
/* 0454 */ addiu  $s1, $s1, %lo(data_C)
/* 0458 */ addiu  $s2, $s2, %lo(bss_0)
/* 045C */ addiu  $s0, $s0, %lo(bss_8)
/* 0460 */ addiu  $s3, $s3, %lo(bss_38)
.L464:
/* 0464 */ lw     $t9, GOT_texLoad($gp)
/* 0468 */ lh     $a0, 0x0($s1)
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ addiu  $s0, $s0, 0x18
/* 0478 */ sltu   $at, $s0, $s3
/* 047C */ addiu  $s1, $s1, 0x2
/* 0480 */ addiu  $s2, $s2, 0x4
/* 0484 */ lw     $gp, 0x48($sp)
/* 0488 */ sw     $v0, -0x4($s2)
/* 048C */ sw     $v0, -0x18($s0)
/* 0490 */ sw     $zero, -0x14($s0)
/* 0494 */ sh     $zero, -0x10($s0)
/* 0498 */ sh     $zero, -0xE($s0)
/* 049C */ bnez   $at, .L464
/* 04A0 */ sw     $zero, -0xC($s0)
/* 04A4 */ lui    $at, 0x4311
/* 04A8 */ mtc1   $at, $f22
/* 04AC */ lui    $at, 0x432F
/* 04B0 */ mtc1   $at, $f20
/* 04B4 */ addiu  $s3, $zero, 0x1
/* 04B8 */ addiu  $s1, $s5, 0x4
.L4BC:
/* 04BC */ beqz   $s3, .L4CC
/* 04C0 */ addiu  $s0, $zero, -0xA3
/* 04C4 */ b      .L4CC
/* 04C8 */ addiu  $s0, $zero, 0xA3
.L4CC:
/* 04CC */ mtc1   $s0, $f4
/* 04D0 */ lwc1   $f8, 0x18($s4)
/* 04D4 */ lwc1   $f16, 0x1C($s4)
/* 04D8 */ cvt.s.w $f6, $f4
/* 04DC */ lwc1   $f4, 0x20($s4)
/* 04E0 */ lw     $t9, GOT_text($gp)
/* 04E4 */ addiu  $t6, $zero, 0x691
/* 04E8 */ sw     $t6, 0x10($sp)
/* 04EC */ add.s  $f18, $f16, $f20
/* 04F0 */ addiu  $t9, $t9, %lo(KamerianBoss_createEmitter)
/* 04F4 */ or     $a0, $s4, $zero
/* 04F8 */ add.s  $f10, $f6, $f8
/* 04FC */ mfc1   $a2, $f18
/* 0500 */ add.s  $f6, $f4, $f22
/* 0504 */ mfc1   $a1, $f10
/* 0508 */ mfc1   $a3, $f6
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ or     $s0, $s3, $zero
/* 0518 */ lw     $gp, 0x48($sp)
/* 051C */ sw     $v0, 0x8($s1)
/* 0520 */ addiu  $s1, $s1, -0x4
/* 0524 */ bnez   $s3, .L4BC
/* 0528 */ addiu  $s3, $s3, -0x1
/* 052C */ lw     $ra, 0x4C($sp)
/* 0530 */ ldc1   $f20, 0x20($sp)
/* 0534 */ ldc1   $f22, 0x28($sp)
/* 0538 */ lw     $s0, 0x30($sp)
/* 053C */ lw     $s1, 0x34($sp)
/* 0540 */ lw     $s2, 0x38($sp)
/* 0544 */ lw     $s3, 0x3C($sp)
/* 0548 */ lw     $s4, 0x40($sp)
/* 054C */ lw     $s5, 0x44($sp)
/* 0550 */ jr     $ra
/* 0554 */ addiu  $sp, $sp, 0x50

# same code as Caictua_calcLaunchAngle: angle for a throw to a point from distance, height, speed and gravity; lower or higher solution
glabel KamerianBoss_calcLaunchAngle
/* 0558 */ lui    $gp, 0x0
/* 055C */ ori    $gp, $gp, 0x0
/* 0560 */ nop
/* 0564 */ addiu  $sp, $sp, -0xA8
/* 0568 */ sdc1   $f24, 0x20($sp)
/* 056C */ sdc1   $f22, 0x18($sp)
/* 0570 */ sdc1   $f26, 0x28($sp)
/* 0574 */ sdc1   $f20, 0x10($sp)
/* 0578 */ mtc1   $a3, $f22
/* 057C */ mtc1   $a2, $f24
/* 0580 */ mov.s  $f20, $f12
/* 0584 */ mov.s  $f26, $f14
/* 0588 */ sw     $ra, 0x54($sp)
/* 058C */ sw     $gp, 0x50($sp)
/* 0590 */ sw     $s2, 0x4C($sp)
/* 0594 */ sw     $s1, 0x48($sp)
/* 0598 */ sw     $s0, 0x44($sp)
/* 059C */ sdc1   $f30, 0x38($sp)
/* 05A0 */ sdc1   $f28, 0x30($sp)
/* 05A4 */ sub.s  $f0, $f20, $f22
/* 05A8 */ lwc1   $f4, 0xBC($sp)
/* 05AC */ lw     $t9, GOT_sqrtf($gp)
/* 05B0 */ or     $s2, $zero, $zero
/* 05B4 */ sub.s  $f2, $f24, $f4
/* 05B8 */ mul.s  $f6, $f0, $f0
/* 05BC */ nop
/* 05C0 */ mul.s  $f8, $f2, $f2
/* 05C4 */ jalr   $t9
/* 05C8 */ add.s  $f12, $f6, $f8
/* 05CC */ lwc1   $f10, 0xB8($sp)
/* 05D0 */ lwc1   $f14, 0xC4($sp)
/* 05D4 */ lwc1   $f16, 0xC0($sp)
/* 05D8 */ sub.s  $f30, $f10, $f26
/* 05DC */ lw     $gp, 0x50($sp)
/* 05E0 */ mov.s  $f24, $f0
/* 05E4 */ mul.s  $f4, $f30, $f14
/* 05E8 */ nop
/* 05EC */ mul.s  $f6, $f16, $f16
/* 05F0 */ add.s  $f18, $f4, $f6
/* 05F4 */ mul.s  $f2, $f18, $f18
/* 05F8 */ nop
/* 05FC */ mul.s  $f20, $f30, $f30
/* 0600 */ nop
/* 0604 */ mul.s  $f8, $f14, $f14
/* 0608 */ nop
/* 060C */ mul.s  $f10, $f0, $f0
/* 0610 */ add.s  $f4, $f10, $f20
/* 0614 */ mul.s  $f12, $f8, $f4
/* 0618 */ c.le.s $f12, $f2
/* 061C */ sub.s  $f22, $f2, $f12
/* 0620 */ bc1f   .L708
/* 0624 */ nop
/* 0628 */ lw     $t9, GOT_sqrtf($gp)
/* 062C */ mov.s  $f12, $f22
/* 0630 */ swc1   $f18, 0x6C($sp)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ addiu  $v1, $zero, 0x2
/* 0640 */ lw     $gp, 0x50($sp)
/* 0644 */ mov.s  $f26, $f0
/* 0648 */ beqz   $v1, .L708
/* 064C */ addiu  $s1, $zero, 0x1
/* 0650 */ mul.s  $f6, $f24, $f24
/* 0654 */ lui    $at, 0x3F80
/* 0658 */ mtc1   $at, $f8
/* 065C */ mtc1   $zero, $f28
/* 0660 */ div.s  $f10, $f20, $f6
/* 0664 */ add.s  $f0, $f10, $f8
/* 0668 */ add.s  $f4, $f0, $f0
/* 066C */ swc1   $f4, 0x5C($sp)
.L670:
/* 0670 */ beqz   $s1, .L680
/* 0674 */ lwc1   $f6, 0x6C($sp)
/* 0678 */ b      .L684
/* 067C */ mov.s  $f0, $f26
.L680:
/* 0680 */ neg.s  $f0, $f26
.L684:
/* 0684 */ add.s  $f10, $f0, $f6
/* 0688 */ lwc1   $f8, 0x5C($sp)
/* 068C */ sll    $t6, $s2, 1
/* 0690 */ div.s  $f12, $f10, $f8
/* 0694 */ c.le.s $f28, $f12
/* 0698 */ nop
/* 069C */ bc1fl  .L700
/* 06A0 */ or     $v1, $s1, $zero
/* 06A4 */ div.s  $f22, $f30, $f24
/* 06A8 */ lwc1   $f18, 0xC4($sp)
/* 06AC */ lw     $t9, GOT_sqrtf($gp)
/* 06B0 */ addiu  $t7, $sp, 0x7C
/* 06B4 */ mul.s  $f20, $f18, $f24
/* 06B8 */ jalr   $t9
/* 06BC */ addu   $s0, $t6, $t7
/* 06C0 */ c.lt.s $f24, $f28
/* 06C4 */ lw     $gp, 0x50($sp)
/* 06C8 */ mov.s  $f14, $f0
/* 06CC */ bc1fl  .L6DC
/* 06D0 */ add.s  $f10, $f14, $f14
/* 06D4 */ neg.s  $f14, $f0
/* 06D8 */ add.s  $f10, $f14, $f14
.L6DC:
/* 06DC */ mul.s  $f6, $f22, $f14
/* 06E0 */ lw     $t9, GOT_arctan2f($gp)
/* 06E4 */ div.s  $f8, $f20, $f10
/* 06E8 */ jalr   $t9
/* 06EC */ sub.s  $f12, $f6, $f8
/* 06F0 */ lw     $gp, 0x50($sp)
/* 06F4 */ sh     $v0, 0x0($s0)
/* 06F8 */ addiu  $s2, $s2, 0x1
/* 06FC */ or     $v1, $s1, $zero
.L700:
/* 0700 */ bnez   $s1, .L670
/* 0704 */ addiu  $s1, $s1, -0x1
.L708:
/* 0708 */ addiu  $at, $zero, 0x1
/* 070C */ beq    $s2, $at, .L78C
/* 0710 */ ldc1   $f20, 0x10($sp)
/* 0714 */ addiu  $at, $zero, 0x2
/* 0718 */ bne    $s2, $at, .L794
/* 071C */ addiu  $v0, $zero, 0x2000
/* 0720 */ lh     $v0, 0x7E($sp)
/* 0724 */ lh     $a0, 0x7C($sp)
/* 0728 */ lw     $t8, 0xC8($sp)
/* 072C */ lw     $t0, 0xC8($sp)
/* 0730 */ slt    $at, $a0, $v0
/* 0734 */ beqz   $at, .L764
/* 0738 */ nop
/* 073C */ beqz   $t8, .L754
/* 0740 */ or     $v1, $a0, $zero
/* 0744 */ sll    $v0, $v0, 16
/* 0748 */ sra    $t9, $v0, 16
/* 074C */ b      .L794
/* 0750 */ or     $v0, $t9, $zero
.L754:
/* 0754 */ sll    $v0, $v1, 16
/* 0758 */ sra    $t9, $v0, 16
/* 075C */ b      .L794
/* 0760 */ or     $v0, $t9, $zero
.L764:
/* 0764 */ beqz   $t0, .L77C
/* 0768 */ or     $v1, $v0, $zero
/* 076C */ sll    $v0, $a0, 16
/* 0770 */ sra    $t1, $v0, 16
/* 0774 */ b      .L794
/* 0778 */ or     $v0, $t1, $zero
.L77C:
/* 077C */ sll    $v0, $v1, 16
/* 0780 */ sra    $t1, $v0, 16
/* 0784 */ b      .L794
/* 0788 */ or     $v0, $t1, $zero
.L78C:
/* 078C */ b      .L794
/* 0790 */ lh     $v0, 0x7C($sp)
.L794:
/* 0794 */ lw     $ra, 0x54($sp)
/* 0798 */ ldc1   $f22, 0x18($sp)
/* 079C */ ldc1   $f24, 0x20($sp)
/* 07A0 */ ldc1   $f26, 0x28($sp)
/* 07A4 */ ldc1   $f28, 0x30($sp)
/* 07A8 */ ldc1   $f30, 0x38($sp)
/* 07AC */ lw     $s0, 0x44($sp)
/* 07B0 */ lw     $s1, 0x48($sp)
/* 07B4 */ lw     $s2, 0x4C($sp)
/* 07B8 */ jr     $ra
/* 07BC */ addiu  $sp, $sp, 0xA8

# animation 9 every 270-372 ticks, shoots KamerianFlame (0x4E3) at the player's path
glabel KamerianBoss_attackFlame
/* 07C0 */ lui    $gp, 0x0
/* 07C4 */ ori    $gp, $gp, 0x0
/* 07C8 */ nop
/* 07CC */ addiu  $sp, $sp, -0x60
/* 07D0 */ sw     $s0, 0x2C($sp)
/* 07D4 */ or     $s0, $a1, $zero
/* 07D8 */ sw     $ra, 0x34($sp)
/* 07DC */ sw     $gp, 0x30($sp)
/* 07E0 */ sw     $a0, 0x60($sp)
/* 07E4 */ lwc1   $f4, 0xF0($s0)
/* 07E8 */ lui    $at, 0x41A0
/* 07EC */ mtc1   $at, $f18
/* 07F0 */ swc1   $f4, 0x5C($sp)
/* 07F4 */ lwc1   $f6, 0xF4($s0)
/* 07F8 */ lui    $at, 0x3F00
/* 07FC */ addiu  $a1, $sp, 0x50
/* 0800 */ swc1   $f6, 0x58($sp)
/* 0804 */ lwc1   $f8, 0xF8($s0)
/* 0808 */ swc1   $f8, 0x54($sp)
/* 080C */ lwc1   $f16, 0xFC($s0)
/* 0810 */ lw     $t6, 0x4($s0)
/* 0814 */ sub.s  $f4, $f16, $f18
/* 0818 */ lwc1   $f10, 0x10($t6)
/* 081C */ c.lt.s $f10, $f4
/* 0820 */ nop
/* 0824 */ bc1tl  .L9FC
/* 0828 */ lw     $ra, 0x34($sp)
/* 082C */ lw     $t9, GOT_playerTrailGet($gp)
/* 0830 */ mtc1   $at, $f12
/* 0834 */ addiu  $a2, $sp, 0x4C
/* 0838 */ jalr   $t9
/* 083C */ addiu  $a3, $sp, 0x48
/* 0840 */ lui    $at, 0x41A0
/* 0844 */ mtc1   $at, $f8
/* 0848 */ lwc1   $f6, 0x4C($sp)
/* 084C */ lw     $gp, 0x30($sp)
/* 0850 */ lwc1   $f18, 0x50($sp)
/* 0854 */ add.s  $f16, $f6, $f8
/* 0858 */ lw     $t9, GOT_arctan2Table($gp)
/* 085C */ lwc1   $f6, 0x54($sp)
/* 0860 */ lwc1   $f10, 0x5C($sp)
/* 0864 */ lwc1   $f4, 0x48($sp)
/* 0868 */ swc1   $f16, 0x4C($sp)
/* 086C */ sub.s  $f12, $f18, $f10
/* 0870 */ jalr   $t9
/* 0874 */ sub.s  $f14, $f4, $f6
/* 0878 */ lw     $gp, 0x30($sp)
/* 087C */ lwc1   $f8, 0x4C($sp)
/* 0880 */ lwc1   $f16, 0x48($sp)
/* 0884 */ lw     $at, GOT_ro($gp)
/* 0888 */ lw     $t9, GOT_text($gp)
/* 088C */ sh     $v0, 0x42($sp)
/* 0890 */ lwc1   $f18, %lo(ro_28)($at)
/* 0894 */ lw     $at, GOT_ro($gp)
/* 0898 */ addiu  $t9, $t9, %lo(KamerianBoss_calcLaunchAngle)
/* 089C */ lwc1   $f12, 0x5C($sp)
/* 08A0 */ lwc1   $f10, %lo(ro_2C)($at)
/* 08A4 */ lwc1   $f14, 0x58($sp)
/* 08A8 */ lw     $a2, 0x54($sp)
/* 08AC */ lw     $a3, 0x50($sp)
/* 08B0 */ sw     $zero, 0x20($sp)
/* 08B4 */ swc1   $f8, 0x10($sp)
/* 08B8 */ swc1   $f16, 0x14($sp)
/* 08BC */ swc1   $f18, 0x18($sp)
/* 08C0 */ jalr   $t9
/* 08C4 */ swc1   $f10, 0x1C($sp)
/* 08C8 */ lw     $t8, 0x60($sp)
/* 08CC */ sll    $v1, $v0, 16
/* 08D0 */ addiu  $at, $zero, 0x9
/* 08D4 */ lh     $t9, 0xA0($t8)
/* 08D8 */ sra    $t7, $v1, 16
/* 08DC */ lw     $gp, 0x30($sp)
/* 08E0 */ bne    $t9, $at, .L95C
/* 08E4 */ nop
/* 08E8 */ lw     $at, GOT_ro($gp)
/* 08EC */ lwc1   $f4, 0x98($t8)
/* 08F0 */ lwc1   $f6, %lo(ro_30)($at)
/* 08F4 */ c.le.s $f6, $f4
/* 08F8 */ nop
/* 08FC */ bc1f   .L95C
/* 0900 */ nop
/* 0904 */ lw     $t0, 0x0($s0)
/* 0908 */ or     $a0, $t8, $zero
/* 090C */ lw     $a1, 0x5C($sp)
/* 0910 */ sll    $t2, $t0, 14
/* 0914 */ bltz   $t2, .L95C
/* 0918 */ lw     $a2, 0x58($sp)
/* 091C */ lw     $at, GOT_ro($gp)
/* 0920 */ lw     $t9, GOT_text($gp)
/* 0924 */ lh     $t3, 0x42($sp)
/* 0928 */ lwc1   $f8, %lo(ro_34)($at)
/* 092C */ addiu  $t4, $zero, 0x4E3
/* 0930 */ addiu  $t9, $t9, %lo(KamerianBoss_shoot)
/* 0934 */ sw     $t4, 0x1C($sp)
/* 0938 */ lw     $a3, 0x54($sp)
/* 093C */ sw     $t7, 0x14($sp)
/* 0940 */ sw     $t3, 0x10($sp)
/* 0944 */ jalr   $t9
/* 0948 */ swc1   $f8, 0x18($sp)
/* 094C */ lbu    $t6, 0x1($s0)
/* 0950 */ lw     $gp, 0x30($sp)
/* 0954 */ ori    $t7, $t6, 0x2
/* 0958 */ sb     $t7, 0x1($s0)
.L95C:
/* 095C */ lw     $v1, GOT_D_8008C950($gp)
/* 0960 */ lhu    $v0, 0x34($s0)
/* 0964 */ lbu    $v1, 0x0($v1)
/* 0968 */ slt    $at, $v0, $v1
/* 096C */ bnez   $at, .L97C
/* 0970 */ subu   $t9, $v0, $v1
/* 0974 */ b      .L9F8
/* 0978 */ sh     $t9, 0x34($s0)
.L97C:
/* 097C */ lw     $t9, GOT_mathRnd($gp)
/* 0980 */ addiu  $a0, $zero, 0x10E
/* 0984 */ addiu  $a1, $zero, 0x174
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ lw     $gp, 0x30($sp)
/* 0994 */ sh     $v0, 0x34($s0)
/* 0998 */ lw     $t0, 0x60($sp)
/* 099C */ addiu  $at, $zero, 0x9
/* 09A0 */ lw     $a0, 0x60($sp)
/* 09A4 */ lh     $t1, 0xA0($t0)
/* 09A8 */ bne    $t1, $at, .L9C8
/* 09AC */ nop
/* 09B0 */ mtc1   $zero, $f16
/* 09B4 */ lwc1   $f18, 0x28($s0)
/* 09B8 */ c.eq.s $f16, $f18
/* 09BC */ nop
/* 09C0 */ bc1fl  .L9FC
/* 09C4 */ lw     $ra, 0x34($sp)
.L9C8:
/* 09C8 */ lw     $t9, GOT_objSetAnim($gp)
/* 09CC */ addiu  $a1, $zero, 0x9
/* 09D0 */ addiu  $a2, $zero, 0x0
/* 09D4 */ jalr   $t9
/* 09D8 */ or     $a3, $zero, $zero
/* 09DC */ lw     $gp, 0x30($sp)
/* 09E0 */ lbu    $t2, 0x1($s0)
/* 09E4 */ lw     $at, GOT_ro($gp)
/* 09E8 */ andi   $t8, $t2, 0xFFFD
/* 09EC */ lwc1   $f10, %lo(ro_38)($at)
/* 09F0 */ sb     $t8, 0x1($s0)
/* 09F4 */ swc1   $f10, 0x28($s0)
.L9F8:
/* 09F8 */ lw     $ra, 0x34($sp)
.L9FC:
/* 09FC */ lw     $s0, 0x2C($sp)
/* 0A00 */ addiu  $sp, $sp, 0x60
/* 0A04 */ jr     $ra
/* 0A08 */ nop

# side 0 or 1 shoots KamerianAcid (0x4DF) every 90-270 ticks, beside it if the player is > 500 away
glabel KamerianBoss_attackAcid
/* 0A0C */ lui    $gp, 0x0
/* 0A10 */ ori    $gp, $gp, 0x0
/* 0A14 */ nop
/* 0A18 */ addiu  $sp, $sp, -0x88
/* 0A1C */ sw     $ra, 0x34($sp)
/* 0A20 */ sw     $gp, 0x30($sp)
/* 0A24 */ sw     $a0, 0x88($sp)
/* 0A28 */ lw     $t6, 0x4($a1)
/* 0A2C */ addiu  $v0, $zero, -0xA3
/* 0A30 */ beqz   $a2, .LA40
/* 0A34 */ sw     $t6, 0x84($sp)
/* 0A38 */ b      .LA40
/* 0A3C */ addiu  $v0, $zero, 0xA3
.LA40:
/* 0A40 */ mtc1   $v0, $f4
/* 0A44 */ lw     $t7, 0x88($sp)
/* 0A48 */ lui    $at, 0x4311
/* 0A4C */ cvt.s.w $f6, $f4
/* 0A50 */ lwc1   $f0, 0x18($t7)
/* 0A54 */ mtc1   $at, $f16
/* 0A58 */ addiu  $v0, $zero, -0xA3
/* 0A5C */ addiu  $a1, $zero, 0x10E
/* 0A60 */ add.s  $f8, $f6, $f0
/* 0A64 */ swc1   $f8, 0x80($sp)
/* 0A68 */ lwc1   $f10, 0x20($t7)
/* 0A6C */ add.s  $f2, $f10, $f16
/* 0A70 */ beqz   $a2, .LA80
/* 0A74 */ swc1   $f2, 0x7C($sp)
/* 0A78 */ b      .LA80
/* 0A7C */ addiu  $v0, $zero, 0xA3
.LA80:
/* 0A80 */ mtc1   $v0, $f18
/* 0A84 */ lw     $t8, 0x88($sp)
/* 0A88 */ lui    $at, 0x432F
/* 0A8C */ cvt.s.w $f4, $f18
/* 0A90 */ mtc1   $at, $f10
/* 0A94 */ lw     $a0, GOT_D_8008C950($gp)
/* 0A98 */ lbu    $a0, 0x0($a0)
/* 0A9C */ add.s  $f6, $f4, $f0
/* 0AA0 */ swc1   $f6, 0x78($sp)
/* 0AA4 */ lwc1   $f8, 0x1C($t8)
/* 0AA8 */ swc1   $f2, 0x70($sp)
/* 0AAC */ add.s  $f16, $f8, $f10
/* 0AB0 */ swc1   $f16, 0x74($sp)
/* 0AB4 */ lhu    $v1, 0x0($a3)
/* 0AB8 */ slt    $at, $v1, $a0
/* 0ABC */ bnez   $at, .LACC
/* 0AC0 */ subu   $t9, $v1, $a0
/* 0AC4 */ b      .LCAC
/* 0AC8 */ sh     $t9, 0x0($a3)
.LACC:
/* 0ACC */ lw     $t9, GOT_mathRnd($gp)
/* 0AD0 */ addiu  $a0, $zero, 0x5A
/* 0AD4 */ sw     $a2, 0x90($sp)
/* 0AD8 */ jalr   $t9
/* 0ADC */ sw     $a3, 0x94($sp)
/* 0AE0 */ lw     $a3, 0x94($sp)
/* 0AE4 */ lw     $gp, 0x30($sp)
/* 0AE8 */ lw     $a2, 0x90($sp)
/* 0AEC */ sh     $v0, 0x0($a3)
/* 0AF0 */ lw     $v0, 0x84($sp)
/* 0AF4 */ lwc1   $f4, 0x80($sp)
/* 0AF8 */ lwc1   $f8, 0x7C($sp)
/* 0AFC */ lwc1   $f18, 0x18($v0)
/* 0B00 */ lwc1   $f6, 0x20($v0)
/* 0B04 */ lw     $t9, GOT_sqrtf($gp)
/* 0B08 */ sub.s  $f0, $f18, $f4
/* 0B0C */ sw     $a2, 0x90($sp)
/* 0B10 */ sub.s  $f2, $f6, $f8
/* 0B14 */ mul.s  $f10, $f0, $f0
/* 0B18 */ nop
/* 0B1C */ mul.s  $f16, $f2, $f2
/* 0B20 */ jalr   $t9
/* 0B24 */ add.s  $f12, $f10, $f16
/* 0B28 */ lui    $at, 0x43FA
/* 0B2C */ mtc1   $at, $f18
/* 0B30 */ lw     $gp, 0x30($sp)
/* 0B34 */ lw     $a2, 0x90($sp)
/* 0B38 */ c.lt.s $f0, $f18
/* 0B3C */ addiu  $a1, $sp, 0x6C
/* 0B40 */ addiu  $a3, $sp, 0x64
/* 0B44 */ bc1f   .LB7C
/* 0B48 */ nop
/* 0B4C */ lw     $t9, GOT_playerTrailGet($gp)
/* 0B50 */ lw     $at, GOT_ro($gp)
/* 0B54 */ addiu  $a2, $sp, 0x68
/* 0B58 */ jalr   $t9
/* 0B5C */ lwc1   $f12, %lo(ro_3C)($at)
/* 0B60 */ lui    $at, 0x41A0
/* 0B64 */ mtc1   $at, $f6
/* 0B68 */ lwc1   $f4, 0x68($sp)
/* 0B6C */ lw     $gp, 0x30($sp)
/* 0B70 */ add.s  $f8, $f4, $f6
/* 0B74 */ b      .LBF4
/* 0B78 */ swc1   $f8, 0x68($sp)
.LB7C:
/* 0B7C */ beqz   $a2, .LB90
/* 0B80 */ addiu  $t1, $zero, -0x2710
/* 0B84 */ addiu  $t0, $zero, 0x2710
/* 0B88 */ b      .LB94
/* 0B8C */ sh     $t0, 0x52($sp)
.LB90:
/* 0B90 */ sh     $t1, 0x52($sp)
.LB94:
/* 0B94 */ lw     $t9, GOT_sinTable($gp)
/* 0B98 */ lh     $a0, 0x52($sp)
/* 0B9C */ jalr   $t9
/* 0BA0 */ nop
/* 0BA4 */ lui    $at, 0x43C8
/* 0BA8 */ mtc1   $at, $f10
/* 0BAC */ lwc1   $f18, 0x80($sp)
/* 0BB0 */ lw     $gp, 0x30($sp)
/* 0BB4 */ mul.s  $f16, $f0, $f10
/* 0BB8 */ lw     $t2, 0x84($sp)
/* 0BBC */ lw     $t9, GOT_cosTable($gp)
/* 0BC0 */ lh     $a0, 0x52($sp)
/* 0BC4 */ add.s  $f4, $f16, $f18
/* 0BC8 */ swc1   $f4, 0x6C($sp)
/* 0BCC */ lwc1   $f6, 0x1C($t2)
/* 0BD0 */ jalr   $t9
/* 0BD4 */ swc1   $f6, 0x68($sp)
/* 0BD8 */ lui    $at, 0x43C8
/* 0BDC */ mtc1   $at, $f8
/* 0BE0 */ lwc1   $f16, 0x7C($sp)
/* 0BE4 */ lw     $gp, 0x30($sp)
/* 0BE8 */ mul.s  $f10, $f0, $f8
/* 0BEC */ add.s  $f18, $f10, $f16
/* 0BF0 */ swc1   $f18, 0x64($sp)
.LBF4:
/* 0BF4 */ lw     $t9, GOT_arctan2Table($gp)
/* 0BF8 */ lwc1   $f4, 0x6C($sp)
/* 0BFC */ lwc1   $f6, 0x78($sp)
/* 0C00 */ lwc1   $f8, 0x64($sp)
/* 0C04 */ lwc1   $f10, 0x70($sp)
/* 0C08 */ sub.s  $f12, $f4, $f6
/* 0C0C */ jalr   $t9
/* 0C10 */ sub.s  $f14, $f8, $f10
/* 0C14 */ lw     $gp, 0x30($sp)
/* 0C18 */ lui    $at, 0x4108
/* 0C1C */ mtc1   $at, $f4
/* 0C20 */ lw     $at, GOT_ro($gp)
/* 0C24 */ lw     $t9, GOT_text($gp)
/* 0C28 */ lwc1   $f16, 0x68($sp)
/* 0C2C */ lwc1   $f18, 0x64($sp)
/* 0C30 */ lwc1   $f6, %lo(ro_40)($at)
/* 0C34 */ addiu  $t3, $zero, 0x1
/* 0C38 */ addiu  $t9, $t9, %lo(KamerianBoss_calcLaunchAngle)
/* 0C3C */ sh     $v0, 0x52($sp)
/* 0C40 */ sw     $t3, 0x20($sp)
/* 0C44 */ lwc1   $f12, 0x78($sp)
/* 0C48 */ lwc1   $f14, 0x74($sp)
/* 0C4C */ lw     $a2, 0x70($sp)
/* 0C50 */ lw     $a3, 0x6C($sp)
/* 0C54 */ swc1   $f4, 0x18($sp)
/* 0C58 */ swc1   $f16, 0x10($sp)
/* 0C5C */ swc1   $f18, 0x14($sp)
/* 0C60 */ jalr   $t9
/* 0C64 */ swc1   $f6, 0x1C($sp)
/* 0C68 */ lw     $gp, 0x30($sp)
/* 0C6C */ lui    $at, 0x4108
/* 0C70 */ mtc1   $at, $f8
/* 0C74 */ lw     $t9, GOT_text($gp)
/* 0C78 */ lh     $t4, 0x52($sp)
/* 0C7C */ addiu  $t5, $zero, 0x4DF
/* 0C80 */ addiu  $t9, $t9, %lo(KamerianBoss_shoot)
/* 0C84 */ sw     $t5, 0x1C($sp)
/* 0C88 */ lw     $a0, 0x88($sp)
/* 0C8C */ lw     $a1, 0x78($sp)
/* 0C90 */ lw     $a2, 0x74($sp)
/* 0C94 */ lw     $a3, 0x70($sp)
/* 0C98 */ sw     $v0, 0x14($sp)
/* 0C9C */ swc1   $f8, 0x18($sp)
/* 0CA0 */ jalr   $t9
/* 0CA4 */ sw     $t4, 0x10($sp)
/* 0CA8 */ lw     $gp, 0x30($sp)
.LCAC:
/* 0CAC */ lw     $ra, 0x34($sp)
/* 0CB0 */ addiu  $sp, $sp, 0x88
/* 0CB4 */ jr     $ra
/* 0CB8 */ nop

# five texture layers of each side light up and fade after that side is destroyed
glabel KamerianBoss_updateTextures
/* 0CBC */ lui    $gp, 0x0
/* 0CC0 */ ori    $gp, $gp, 0x0
/* 0CC4 */ nop
/* 0CC8 */ addiu  $sp, $sp, -0x50
/* 0CCC */ sw     $s2, 0x38($sp)
/* 0CD0 */ or     $s2, $a0, $zero
/* 0CD4 */ sw     $ra, 0x4C($sp)
/* 0CD8 */ sw     $gp, 0x48($sp)
/* 0CDC */ sw     $s5, 0x44($sp)
/* 0CE0 */ sw     $s4, 0x40($sp)
/* 0CE4 */ sw     $s3, 0x3C($sp)
/* 0CE8 */ sw     $s1, 0x34($sp)
/* 0CEC */ sw     $s0, 0x30($sp)
/* 0CF0 */ sdc1   $f24, 0x28($sp)
/* 0CF4 */ sdc1   $f22, 0x20($sp)
/* 0CF8 */ sdc1   $f20, 0x18($sp)
/* 0CFC */ sw     $a1, 0x54($sp)
/* 0D00 */ lui    $at, 0xC000
/* 0D04 */ mtc1   $at, $f24
/* 0D08 */ lw     $at, GOT_ro($gp)
/* 0D0C */ mtc1   $zero, $f22
/* 0D10 */ lw     $s1, 0xB8($s2)
/* 0D14 */ or     $s0, $zero, $zero
/* 0D18 */ addiu  $s5, $zero, 0x5
/* 0D1C */ addiu  $s4, $zero, 0x32
/* 0D20 */ addiu  $s3, $zero, 0xFF
/* 0D24 */ lwc1   $f20, %lo(ro_44)($at)
.LD28:
/* 0D28 */ lw     $t9, GOT_objFindTexture($gp)
/* 0D2C */ or     $a0, $s2, $zero
/* 0D30 */ addiu  $a1, $s0, 0x5
/* 0D34 */ jalr   $t9
/* 0D38 */ or     $a2, $zero, $zero
/* 0D3C */ beqz   $v0, .LDC0
/* 0D40 */ lw     $gp, 0x48($sp)
/* 0D44 */ lhu    $a0, 0x36($s1)
/* 0D48 */ lui    $at, 0x4F80
/* 0D4C */ mtc1   $a0, $f4
/* 0D50 */ bgez   $a0, .LD64
/* 0D54 */ cvt.s.w $f6, $f4
/* 0D58 */ mtc1   $at, $f8
/* 0D5C */ nop
/* 0D60 */ add.s  $f6, $f6, $f8
.LD64:
/* 0D64 */ sub.s  $f0, $f20, $f6
/* 0D68 */ c.lt.s $f0, $f22
/* 0D6C */ nop
/* 0D70 */ bc1f   .LD94
/* 0D74 */ nop
/* 0D78 */ mul.s  $f10, $f0, $f24
/* 0D7C */ trunc.w.s $f16, $f10
/* 0D80 */ mfc1   $t7, $f16
/* 0D84 */ nop
/* 0D88 */ subu   $t8, $s3, $t7
/* 0D8C */ b      .LDC0
/* 0D90 */ sw     $t8, 0x0($v0)
.LD94:
/* 0D94 */ multu  $s0, $s4
/* 0D98 */ mflo   $t9
/* 0D9C */ subu   $v1, $a0, $t9
/* 0DA0 */ bgez   $v1, .LDB0
/* 0DA4 */ slti   $at, $v1, 0x100
/* 0DA8 */ b      .LDBC
/* 0DAC */ or     $v1, $zero, $zero
.LDB0:
/* 0DB0 */ bnel   $at, $zero, .LDC0
/* 0DB4 */ sw     $v1, 0x0($v0)
/* 0DB8 */ or     $v1, $s3, $zero
.LDBC:
/* 0DBC */ sw     $v1, 0x0($v0)
.LDC0:
/* 0DC0 */ lw     $t9, GOT_objFindTexture($gp)
/* 0DC4 */ or     $a0, $s2, $zero
/* 0DC8 */ or     $a1, $s0, $zero
/* 0DCC */ jalr   $t9
/* 0DD0 */ or     $a2, $zero, $zero
/* 0DD4 */ beqz   $v0, .LE58
/* 0DD8 */ lw     $gp, 0x48($sp)
/* 0DDC */ lhu    $a0, 0x38($s1)
/* 0DE0 */ lui    $at, 0x4F80
/* 0DE4 */ mtc1   $a0, $f18
/* 0DE8 */ bgez   $a0, .LDFC
/* 0DEC */ cvt.s.w $f4, $f18
/* 0DF0 */ mtc1   $at, $f8
/* 0DF4 */ nop
/* 0DF8 */ add.s  $f4, $f4, $f8
.LDFC:
/* 0DFC */ sub.s  $f0, $f20, $f4
/* 0E00 */ c.lt.s $f0, $f22
/* 0E04 */ nop
/* 0E08 */ bc1f   .LE2C
/* 0E0C */ nop
/* 0E10 */ mul.s  $f6, $f0, $f24
/* 0E14 */ trunc.w.s $f10, $f6
/* 0E18 */ mfc1   $t1, $f10
/* 0E1C */ nop
/* 0E20 */ subu   $t2, $s3, $t1
/* 0E24 */ b      .LE58
/* 0E28 */ sw     $t2, 0x0($v0)
.LE2C:
/* 0E2C */ multu  $s0, $s4
/* 0E30 */ mflo   $t3
/* 0E34 */ subu   $v1, $a0, $t3
/* 0E38 */ bgez   $v1, .LE48
/* 0E3C */ slti   $at, $v1, 0x100
/* 0E40 */ b      .LE54
/* 0E44 */ or     $v1, $zero, $zero
.LE48:
/* 0E48 */ bnel   $at, $zero, .LE58
/* 0E4C */ sw     $v1, 0x0($v0)
/* 0E50 */ or     $v1, $s3, $zero
.LE54:
/* 0E54 */ sw     $v1, 0x0($v0)
.LE58:
/* 0E58 */ addiu  $s0, $s0, 0x1
/* 0E5C */ bne    $s0, $s5, .LD28
/* 0E60 */ nop
/* 0E64 */ lw     $ra, 0x4C($sp)
/* 0E68 */ ldc1   $f20, 0x18($sp)
/* 0E6C */ ldc1   $f22, 0x20($sp)
/* 0E70 */ ldc1   $f24, 0x28($sp)
/* 0E74 */ lw     $s0, 0x30($sp)
/* 0E78 */ lw     $s1, 0x34($sp)
/* 0E7C */ lw     $s2, 0x38($sp)
/* 0E80 */ lw     $s3, 0x3C($sp)
/* 0E84 */ lw     $s4, 0x40($sp)
/* 0E88 */ lw     $s5, 0x44($sp)
/* 0E8C */ jr     $ra
/* 0E90 */ addiu  $sp, $sp, 0x50

# puts a death effect emitter on a random point between two neighbouring joints
glabel KamerianBoss_moveEmitter
/* 0E94 */ lui    $gp, 0x0
/* 0E98 */ ori    $gp, $gp, 0x0
/* 0E9C */ nop
/* 0EA0 */ addiu  $sp, $sp, -0x50
/* 0EA4 */ sw     $ra, 0x1C($sp)
/* 0EA8 */ sw     $gp, 0x18($sp)
/* 0EAC */ lw     $a3, 0xB8($a0)
/* 0EB0 */ sll    $t6, $a1, 2
/* 0EB4 */ andi   $t8, $a1, 0x1
/* 0EB8 */ addu   $t7, $a3, $t6
/* 0EBC */ beqz   $t8, .LECC
/* 0EC0 */ lw     $t0, 0x10($t7)
/* 0EC4 */ b      .LED0
/* 0EC8 */ or     $a2, $zero, $zero
.LECC:
/* 0ECC */ addiu  $a2, $zero, 0x6
.LED0:
/* 0ED0 */ lw     $t9, GOT_mathRnd($gp)
/* 0ED4 */ or     $a0, $zero, $zero
/* 0ED8 */ addiu  $a1, $zero, 0x4
/* 0EDC */ sw     $a2, 0x20($sp)
/* 0EE0 */ sw     $a3, 0x4C($sp)
/* 0EE4 */ jalr   $t9
/* 0EE8 */ sw     $t0, 0x48($sp)
/* 0EEC */ lw     $a2, 0x20($sp)
/* 0EF0 */ lw     $gp, 0x18($sp)
/* 0EF4 */ or     $a0, $zero, $zero
/* 0EF8 */ addu   $v1, $v0, $a2
/* 0EFC */ addiu  $t9, $v1, 0x1
/* 0F00 */ sw     $t9, 0x40($sp)
/* 0F04 */ lw     $t9, GOT_mathRnd($gp)
/* 0F08 */ sw     $v1, 0x44($sp)
/* 0F0C */ addiu  $a1, $zero, 0x3E8
/* 0F10 */ jalr   $t9
/* 0F14 */ nop
/* 0F18 */ lw     $t1, 0x44($sp)
/* 0F1C */ addiu  $a1, $zero, 0xC
/* 0F20 */ lw     $gp, 0x18($sp)
/* 0F24 */ multu  $t1, $a1
/* 0F28 */ mtc1   $v0, $f4
/* 0F2C */ lw     $t3, 0x40($sp)
/* 0F30 */ lw     $at, GOT_ro($gp)
/* 0F34 */ cvt.s.w $f6, $f4
/* 0F38 */ lw     $a3, 0x4C($sp)
/* 0F3C */ lwc1   $f8, %lo(ro_48)($at)
/* 0F40 */ lw     $t0, 0x48($sp)
/* 0F44 */ mflo   $t2
/* 0F48 */ mul.s  $f0, $f6, $f8
/* 0F4C */ addu   $v1, $a3, $t2
/* 0F50 */ multu  $t3, $a1
/* 0F54 */ swc1   $f0, 0x3C($sp)
/* 0F58 */ lwc1   $f2, 0x48($v1)
/* 0F5C */ lwc1   $f12, 0x4C($v1)
/* 0F60 */ lwc1   $f18, 0x50($v1)
/* 0F64 */ mflo   $t4
/* 0F68 */ addu   $a0, $a3, $t4
/* 0F6C */ lwc1   $f14, 0x48($a0)
/* 0F70 */ lwc1   $f10, 0x50($a0)
/* 0F74 */ lwc1   $f16, 0x4C($a0)
/* 0F78 */ sub.s  $f4, $f14, $f2
/* 0F7C */ swc1   $f10, 0x24($sp)
/* 0F80 */ sub.s  $f10, $f16, $f12
/* 0F84 */ mul.s  $f6, $f4, $f0
/* 0F88 */ nop
/* 0F8C */ mul.s  $f4, $f10, $f0
/* 0F90 */ add.s  $f8, $f6, $f2
/* 0F94 */ add.s  $f6, $f4, $f12
/* 0F98 */ swc1   $f8, 0xC($t0)
/* 0F9C */ swc1   $f6, 0x10($t0)
/* 0FA0 */ lwc1   $f8, 0x24($sp)
/* 0FA4 */ lwc1   $f4, 0x3C($sp)
/* 0FA8 */ sub.s  $f10, $f8, $f18
/* 0FAC */ mul.s  $f6, $f10, $f4
/* 0FB0 */ add.s  $f8, $f6, $f18
/* 0FB4 */ swc1   $f8, 0x14($t0)
/* 0FB8 */ lw     $ra, 0x1C($sp)
/* 0FBC */ jr     $ra
/* 0FC0 */ addiu  $sp, $sp, 0x50

# export 1
glabel KamerianBoss_control
/* 0FC4 */ lui    $gp, 0x0
/* 0FC8 */ ori    $gp, $gp, 0x0
/* 0FCC */ nop
/* 0FD0 */ addiu  $sp, $sp, -0xB8
/* 0FD4 */ sw     $s2, 0x50($sp)
/* 0FD8 */ or     $s2, $a0, $zero
/* 0FDC */ sw     $ra, 0x6C($sp)
/* 0FE0 */ sw     $gp, 0x68($sp)
/* 0FE4 */ sw     $s7, 0x64($sp)
/* 0FE8 */ sw     $s6, 0x60($sp)
/* 0FEC */ sw     $s5, 0x5C($sp)
/* 0FF0 */ sw     $s4, 0x58($sp)
/* 0FF4 */ sw     $s3, 0x54($sp)
/* 0FF8 */ sw     $s1, 0x4C($sp)
/* 0FFC */ sw     $s0, 0x48($sp)
/* 1000 */ sdc1   $f26, 0x40($sp)
/* 1004 */ sdc1   $f24, 0x38($sp)
/* 1008 */ sdc1   $f22, 0x30($sp)
/* 100C */ sdc1   $f20, 0x28($sp)
/* 1010 */ lw     $s4, 0xB8($s2)
/* 1014 */ lw     $a2, 0x4($s4)
/* 1018 */ bnez   $a2, .L1040
/* 101C */ nop
/* 1020 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1024 */ jalr   $t9
/* 1028 */ nop
/* 102C */ lw     $gp, 0x68($sp)
/* 1030 */ sw     $v0, 0x4($s4)
/* 1034 */ lwc1   $f4, 0x10($v0)
/* 1038 */ or     $a2, $v0, $zero
/* 103C */ swc1   $f4, 0xFC($s4)
.L1040:
/* 1040 */ beql   $a2, $zero, .L1DDC
/* 1044 */ lw     $ra, 0x6C($sp)
/* 1048 */ lw     $t6, 0x68($a2)
/* 104C */ or     $a0, $a2, $zero
/* 1050 */ addiu  $a1, $zero, 0xA
/* 1054 */ lw     $t7, 0x0($t6)
/* 1058 */ lw     $t9, 0x3C($t7)
/* 105C */ jalr   $t9
/* 1060 */ nop
/* 1064 */ lhu    $a0, 0x36($s4)
/* 1068 */ lw     $gp, 0x68($sp)
/* 106C */ beql   $a0, $zero, .L115C
/* 1070 */ lhu    $a0, 0x38($s4)
/* 1074 */ lw     $v1, GOT_D_8008C950($gp)
/* 1078 */ or     $s3, $zero, $zero
/* 107C */ or     $s0, $s4, $zero
/* 1080 */ lbu    $v1, 0x0($v1)
/* 1084 */ addiu  $s7, $zero, 0x6
/* 1088 */ slt    $at, $v1, $a0
/* 108C */ beqz   $at, .L1130
/* 1090 */ subu   $t8, $a0, $v1
/* 1094 */ lui    $at, 0x42F0
/* 1098 */ mtc1   $at, $f20
/* 109C */ mtc1   $zero, $f26
/* 10A0 */ sh     $t8, 0x36($s4)
/* 10A4 */ or     $s3, $zero, $zero
/* 10A8 */ addiu  $s7, $zero, 0x6
/* 10AC */ lhu    $t0, 0x36($s4)
.L10B0:
/* 10B0 */ sll    $t1, $s3, 2
/* 10B4 */ lui    $at, 0x4F80
/* 10B8 */ mtc1   $t0, $f6
/* 10BC */ addu   $s0, $s4, $t1
/* 10C0 */ bgez   $t0, .L10D4
/* 10C4 */ cvt.s.w $f8, $f6
/* 10C8 */ mtc1   $at, $f10
/* 10CC */ nop
/* 10D0 */ add.s  $f8, $f8, $f10
.L10D4:
/* 10D4 */ c.lt.s $f20, $f8
/* 10D8 */ nop
/* 10DC */ bc1fl  .L1108
/* 10E0 */ lw     $t2, 0x10($s0)
/* 10E4 */ lw     $t9, GOT_text($gp)
/* 10E8 */ or     $a0, $s2, $zero
/* 10EC */ or     $a1, $s3, $zero
/* 10F0 */ addiu  $t9, $t9, %lo(KamerianBoss_moveEmitter)
/* 10F4 */ jalr   $t9
/* 10F8 */ nop
/* 10FC */ b      .L111C
/* 1100 */ lw     $gp, 0x68($sp)
/* 1104 */ lw     $t2, 0x10($s0)
.L1108:
/* 1108 */ swc1   $f26, 0xC($t2)
/* 110C */ lw     $t3, 0x10($s0)
/* 1110 */ swc1   $f26, 0x10($t3)
/* 1114 */ lw     $t4, 0x10($s0)
/* 1118 */ swc1   $f26, 0x14($t4)
.L111C:
/* 111C */ addiu  $s3, $s3, 0x2
/* 1120 */ bnel   $s3, $s7, .L10B0
/* 1124 */ lhu    $t0, 0x36($s4)
/* 1128 */ b      .L115C
/* 112C */ lhu    $a0, 0x38($s4)
.L1130:
/* 1130 */ sh     $zero, 0x36($s4)
.L1134:
/* 1134 */ lw     $t9, GOT_objFreeObject($gp)
/* 1138 */ lw     $a0, 0x10($s0)
/* 113C */ jalr   $t9
/* 1140 */ nop
/* 1144 */ addiu  $s3, $s3, 0x2
/* 1148 */ lw     $gp, 0x68($sp)
/* 114C */ addiu  $s0, $s0, 0x8
/* 1150 */ bne    $s3, $s7, .L1134
/* 1154 */ sw     $zero, 0x8($s0)
/* 1158 */ lhu    $a0, 0x38($s4)
.L115C:
/* 115C */ lui    $at, 0x42F0
/* 1160 */ mtc1   $at, $f20
/* 1164 */ mtc1   $zero, $f26
/* 1168 */ beqz   $a0, .L1248
/* 116C */ addiu  $s7, $zero, 0x6
/* 1170 */ lw     $v1, GOT_D_8008C950($gp)
/* 1174 */ addiu  $s3, $zero, 0x1
/* 1178 */ addiu  $s0, $s4, 0x4
/* 117C */ lbu    $v1, 0x0($v1)
/* 1180 */ addiu  $s5, $zero, 0x7
/* 1184 */ slt    $at, $v1, $a0
/* 1188 */ beqz   $at, .L1220
/* 118C */ subu   $t5, $a0, $v1
/* 1190 */ sh     $t5, 0x38($s4)
/* 1194 */ addiu  $s3, $zero, 0x1
/* 1198 */ addiu  $s5, $zero, 0x7
/* 119C */ lhu    $t6, 0x38($s4)
.L11A0:
/* 11A0 */ sll    $t7, $s3, 2
/* 11A4 */ lui    $at, 0x4F80
/* 11A8 */ mtc1   $t6, $f16
/* 11AC */ addu   $s0, $s4, $t7
/* 11B0 */ bgez   $t6, .L11C4
/* 11B4 */ cvt.s.w $f18, $f16
/* 11B8 */ mtc1   $at, $f4
/* 11BC */ nop
/* 11C0 */ add.s  $f18, $f18, $f4
.L11C4:
/* 11C4 */ c.lt.s $f20, $f18
/* 11C8 */ nop
/* 11CC */ bc1fl  .L11F8
/* 11D0 */ lw     $t9, 0x10($s0)
/* 11D4 */ lw     $t9, GOT_text($gp)
/* 11D8 */ or     $a0, $s2, $zero
/* 11DC */ or     $a1, $s3, $zero
/* 11E0 */ addiu  $t9, $t9, %lo(KamerianBoss_moveEmitter)
/* 11E4 */ jalr   $t9
/* 11E8 */ nop
/* 11EC */ b      .L120C
/* 11F0 */ lw     $gp, 0x68($sp)
/* 11F4 */ lw     $t9, 0x10($s0)
.L11F8:
/* 11F8 */ swc1   $f26, 0xC($t9)
/* 11FC */ lw     $t8, 0x10($s0)
/* 1200 */ swc1   $f26, 0x10($t8)
/* 1204 */ lw     $t0, 0x10($s0)
/* 1208 */ swc1   $f26, 0x14($t0)
.L120C:
/* 120C */ addiu  $s3, $s3, 0x2
/* 1210 */ bnel   $s3, $s5, .L11A0
/* 1214 */ lhu    $t6, 0x38($s4)
/* 1218 */ b      .L1248
/* 121C */ nop
.L1220:
/* 1220 */ sh     $zero, 0x38($s4)
.L1224:
/* 1224 */ lw     $t9, GOT_objFreeObject($gp)
/* 1228 */ lw     $a0, 0x10($s0)
/* 122C */ jalr   $t9
/* 1230 */ nop
/* 1234 */ addiu  $s3, $s3, 0x2
/* 1238 */ lw     $gp, 0x68($sp)
/* 123C */ addiu  $s0, $s0, 0x8
/* 1240 */ bne    $s3, $s5, .L1224
/* 1244 */ sw     $zero, 0x8($s0)
.L1248:
/* 1248 */ lw     $t9, GOT_text($gp)
/* 124C */ lw     $a1, GOT_D_8008C950($gp)
/* 1250 */ addiu  $s5, $zero, 0x7
/* 1254 */ addiu  $t9, $t9, %lo(KamerianBoss_updateTextures)
/* 1258 */ or     $a0, $s2, $zero
/* 125C */ jalr   $t9
/* 1260 */ lbu    $a1, 0x0($a1)
/* 1264 */ lw     $gp, 0x68($sp)
/* 1268 */ or     $a0, $s2, $zero
/* 126C */ lw     $a1, 0x28($s4)
/* 1270 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1274 */ lw     $a2, GOT_D_8008C958($gp)
/* 1278 */ or     $a3, $zero, $zero
/* 127C */ jalr   $t9
/* 1280 */ lw     $a2, 0x0($a2)
/* 1284 */ lbu    $t4, 0x1($s4)
/* 1288 */ lh     $v1, 0x2C($s4)
/* 128C */ sll    $t3, $v0, 7
/* 1290 */ andi   $t5, $t4, 0xFF7F
/* 1294 */ or     $t6, $t3, $t5
/* 1298 */ lw     $gp, 0x68($sp)
/* 129C */ beqz   $v1, .L12F4
/* 12A0 */ sb     $t6, 0x1($s4)
/* 12A4 */ slti   $at, $v1, 0x3A98
/* 12A8 */ beqz   $at, .L12D4
/* 12AC */ nop
/* 12B0 */ lw     $t7, GOT_D_8008C950($gp)
/* 12B4 */ lbu    $t7, 0x0($t7)
/* 12B8 */ sll    $t9, $t7, 2
/* 12BC */ subu   $t9, $t9, $t7
/* 12C0 */ sll    $t9, $t9, 3
/* 12C4 */ addu   $t9, $t9, $t7
/* 12C8 */ sll    $t9, $t9, 1
/* 12CC */ addu   $t8, $v1, $t9
/* 12D0 */ sh     $t8, 0x2C($s4)
.L12D4:
/* 12D4 */ lw     $t9, GOT_objFindJoint($gp)
/* 12D8 */ or     $a0, $s2, $zero
/* 12DC */ addiu  $a1, $zero, 0x4
/* 12E0 */ jalr   $t9
/* 12E4 */ nop
/* 12E8 */ lh     $t0, 0x2C($s4)
/* 12EC */ lw     $gp, 0x68($sp)
/* 12F0 */ sh     $t0, 0xE($v0)
.L12F4:
/* 12F4 */ lh     $v0, 0x2E($s4)
/* 12F8 */ beqz   $v0, .L134C
/* 12FC */ slti   $at, $v0, 0x3A98
/* 1300 */ beqz   $at, .L132C
/* 1304 */ nop
/* 1308 */ lw     $t1, GOT_D_8008C950($gp)
/* 130C */ lbu    $t1, 0x0($t1)
/* 1310 */ sll    $t2, $t1, 2
/* 1314 */ subu   $t2, $t2, $t1
/* 1318 */ sll    $t2, $t2, 3
/* 131C */ addu   $t2, $t2, $t1
/* 1320 */ sll    $t2, $t2, 1
/* 1324 */ addu   $t4, $v0, $t2
/* 1328 */ sh     $t4, 0x2E($s4)
.L132C:
/* 132C */ lw     $t9, GOT_objFindJoint($gp)
/* 1330 */ or     $a0, $s2, $zero
/* 1334 */ addiu  $a1, $zero, 0x3
/* 1338 */ jalr   $t9
/* 133C */ nop
/* 1340 */ lh     $t3, 0x2E($s4)
/* 1344 */ lw     $gp, 0x68($sp)
/* 1348 */ sh     $t3, 0xE($v0)
.L134C:
/* 134C */ lw     $v0, 0x0($s4)
/* 1350 */ or     $v1, $zero, $zero
/* 1354 */ sll    $a0, $v0, 9
/* 1358 */ srl    $t5, $a0, 31
/* 135C */ beqz   $t5, .L1368
/* 1360 */ or     $a0, $t5, $zero
/* 1364 */ addiu  $v1, $zero, 0x1
.L1368:
/* 1368 */ sll    $a1, $v0, 10
/* 136C */ srl    $t6, $a1, 31
/* 1370 */ beqz   $t6, .L1378
/* 1374 */ or     $a1, $t6, $zero
.L1378:
/* 1378 */ sll    $v1, $v0, 13
/* 137C */ lbu    $v0, 0x1($s4)
/* 1380 */ srl    $t9, $v1, 31
/* 1384 */ or     $v1, $t9, $zero
/* 1388 */ srl    $t8, $v0, 7
/* 138C */ beqz   $t8, .L1574
/* 1390 */ nop
/* 1394 */ lwc1   $f6, 0x28($s4)
/* 1398 */ c.eq.s $f26, $f6
/* 139C */ nop
/* 13A0 */ bc1t   .L1574
/* 13A4 */ nop
/* 13A8 */ lhu    $t0, 0xA0($s2)
/* 13AC */ sltiu  $at, $t0, 0x9
/* 13B0 */ beql   $at, $zero, .L1550
/* 13B4 */ lw     $a0, 0x0($s4)
/* 13B8 */ lw     $at, GOT_ro($gp)
/* 13BC */ sll    $t0, $t0, 2
/* 13C0 */ addu   $at, $at, $t0
/* 13C4 */ lw     $t0, %lo(jtbl_4C)($at)
/* 13C8 */ addu   $t0, $t0, $gp
/* 13CC */ jr     $t0
/* 13D0 */ nop
.L13D4:
/* 13D4 */ lw     $t9, GOT_text($gp)
/* 13D8 */ or     $a0, $zero, $zero
/* 13DC */ addiu  $t9, $t9, %lo(KamerianBoss_enableHitSphere)
/* 13E0 */ jalr   $t9
/* 13E4 */ nop
/* 13E8 */ b      .L154C
/* 13EC */ lw     $gp, 0x68($sp)
.L13F0:
/* 13F0 */ lw     $t9, GOT_text($gp)
/* 13F4 */ addiu  $a0, $zero, 0x1
/* 13F8 */ addiu  $t9, $t9, %lo(KamerianBoss_enableHitSphere)
/* 13FC */ jalr   $t9
/* 1400 */ nop
/* 1404 */ b      .L154C
/* 1408 */ lw     $gp, 0x68($sp)
.L140C:
/* 140C */ lw     $s6, GOT_gDLL_amsfx($gp)
/* 1410 */ ori    $t2, $v0, 0x40
/* 1414 */ sb     $t2, 0x1($s4)
/* 1418 */ lw     $t4, 0x0($s6)
/* 141C */ sw     $zero, 0x18($sp)
/* 1420 */ sw     $zero, 0x14($sp)
/* 1424 */ sw     $zero, 0x10($sp)
/* 1428 */ lw     $t3, 0x0($t4)
/* 142C */ or     $a0, $s2, $zero
/* 1430 */ addiu  $a1, $zero, 0x9AE
/* 1434 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 1438 */ addiu  $a2, $zero, 0x7F
/* 143C */ or     $a3, $zero, $zero
/* 1440 */ jalr   $t9
/* 1444 */ nop
/* 1448 */ lw     $a0, 0x3C($s4)
/* 144C */ lw     $gp, 0x68($sp)
/* 1450 */ beql   $a0, $zero, .L1550
/* 1454 */ lw     $a0, 0x0($s4)
/* 1458 */ lw     $t5, 0x0($s6)
/* 145C */ lw     $t6, 0x0($t5)
/* 1460 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 1464 */ jalr   $t9
/* 1468 */ nop
/* 146C */ lw     $gp, 0x68($sp)
/* 1470 */ b      .L154C
/* 1474 */ sw     $zero, 0x3C($s4)
.L1478:
/* 1478 */ lw     $s6, GOT_gDLL_amsfx($gp)
/* 147C */ ori    $t8, $v0, 0x20
/* 1480 */ sb     $t8, 0x1($s4)
/* 1484 */ lw     $t0, 0x0($s6)
/* 1488 */ sw     $zero, 0x18($sp)
/* 148C */ sw     $zero, 0x14($sp)
/* 1490 */ sw     $zero, 0x10($sp)
/* 1494 */ lw     $t1, 0x0($t0)
/* 1498 */ or     $a0, $s2, $zero
/* 149C */ addiu  $a1, $zero, 0x9AE
/* 14A0 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 14A4 */ addiu  $a2, $zero, 0x7F
/* 14A8 */ or     $a3, $zero, $zero
/* 14AC */ jalr   $t9
/* 14B0 */ nop
/* 14B4 */ lw     $a0, 0x40($s4)
/* 14B8 */ lw     $gp, 0x68($sp)
/* 14BC */ beql   $a0, $zero, .L1550
/* 14C0 */ lw     $a0, 0x0($s4)
/* 14C4 */ lw     $t2, 0x0($s6)
/* 14C8 */ lw     $t4, 0x0($t2)
/* 14CC */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 14D0 */ jalr   $t9
/* 14D4 */ nop
/* 14D8 */ lw     $gp, 0x68($sp)
/* 14DC */ b      .L154C
/* 14E0 */ sw     $zero, 0x40($s4)
.L14E4:
/* 14E4 */ lw     $s6, GOT_gDLL_amsfx($gp)
/* 14E8 */ ori    $t5, $v0, 0x4
/* 14EC */ sb     $t5, 0x1($s4)
/* 14F0 */ lw     $t6, 0x0($s6)
/* 14F4 */ sw     $zero, 0x18($sp)
/* 14F8 */ sw     $zero, 0x14($sp)
/* 14FC */ sw     $zero, 0x10($sp)
/* 1500 */ lw     $t7, 0x0($t6)
/* 1504 */ or     $a0, $s2, $zero
/* 1508 */ addiu  $a1, $zero, 0x9AE
/* 150C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 1510 */ addiu  $a2, $zero, 0x7F
/* 1514 */ or     $a3, $zero, $zero
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ lw     $a0, 0x44($s4)
/* 1524 */ lw     $gp, 0x68($sp)
/* 1528 */ beql   $a0, $zero, .L1550
/* 152C */ lw     $a0, 0x0($s4)
/* 1530 */ lw     $t8, 0x0($s6)
/* 1534 */ lw     $t0, 0x0($t8)
/* 1538 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 153C */ jalr   $t9
/* 1540 */ nop
/* 1544 */ lw     $gp, 0x68($sp)
/* 1548 */ sw     $zero, 0x44($s4)
.L154C:
/* 154C */ lw     $a0, 0x0($s4)
.L1550:
/* 1550 */ lw     $a1, 0x0($s4)
/* 1554 */ lw     $v1, 0x0($s4)
/* 1558 */ sll    $t1, $a0, 9
/* 155C */ sll    $t4, $a1, 10
/* 1560 */ sll    $t5, $v1, 13
/* 1564 */ srl    $v1, $t5, 31
/* 1568 */ srl    $a1, $t4, 31
/* 156C */ srl    $a0, $t1, 31
/* 1570 */ swc1   $f26, 0x28($s4)
.L1574:
/* 1574 */ lw     $s6, GOT_gDLL_amsfx($gp)
/* 1578 */ beqz   $a0, .L1584
/* 157C */ or     $s0, $zero, $zero
/* 1580 */ addiu  $s0, $zero, 0x1
.L1584:
/* 1584 */ beqz   $a1, .L1594
/* 1588 */ addiu  $at, $zero, 0x3
/* 158C */ ori    $t7, $s0, 0x2
/* 1590 */ or     $s0, $t7, $zero
.L1594:
/* 1594 */ beqz   $v1, .L15A0
/* 1598 */ ori    $t8, $s0, 0x4
/* 159C */ or     $s0, $t8, $zero
.L15A0:
/* 15A0 */ bne    $s0, $at, .L1624
/* 15A4 */ nop
/* 15A8 */ lh     $t0, 0xA0($s2)
/* 15AC */ or     $a0, $s2, $zero
/* 15B0 */ slti   $at, $t0, 0x8
/* 15B4 */ beqz   $at, .L1624
/* 15B8 */ nop
/* 15BC */ lw     $t9, GOT_objSetAnim($gp)
/* 15C0 */ mfc1   $a2, $f26
/* 15C4 */ addiu  $a1, $zero, 0x8
/* 15C8 */ jalr   $t9
/* 15CC */ or     $a3, $zero, $zero
/* 15D0 */ lw     $gp, 0x68($sp)
/* 15D4 */ or     $a0, $s2, $zero
/* 15D8 */ addiu  $a1, $zero, 0x9AD
/* 15DC */ lw     $at, GOT_ro($gp)
/* 15E0 */ lw     $t9, GOT_D_8008C950($gp)
/* 15E4 */ addiu  $a2, $zero, 0x7F
/* 15E8 */ lwc1   $f10, %lo(ro_70)($at)
/* 15EC */ lw     $at, GOT_bss($gp)
/* 15F0 */ addiu  $a3, $s4, 0x44
/* 15F4 */ swc1   $f10, 0x28($s4)
/* 15F8 */ lbu    $t9, 0x0($t9)
/* 15FC */ sw     $zero, 0x18($sp)
/* 1600 */ sw     $zero, 0x14($sp)
/* 1604 */ sw     $t9, %lo(bss_38)($at)
/* 1608 */ lw     $t1, 0x0($s6)
/* 160C */ sw     $zero, 0x10($sp)
/* 1610 */ lw     $t2, 0x0($t1)
/* 1614 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1618 */ jalr   $t9
/* 161C */ nop
/* 1620 */ lw     $gp, 0x68($sp)
.L1624:
/* 1624 */ lw     $t4, GOT_data($gp)
/* 1628 */ lw     $t9, GOT_objSetHitModelNo($gp)
/* 162C */ or     $a0, $s2, $zero
/* 1630 */ addiu  $t4, $t4, %lo(data_0)
/* 1634 */ addu   $t3, $s0, $t4
/* 1638 */ lbu    $a2, 0x0($t3)
/* 163C */ jalr   $t9
/* 1640 */ lw     $a1, 0x54($s2)
/* 1644 */ lw     $t5, 0x54($s2)
/* 1648 */ lw     $gp, 0x68($sp)
/* 164C */ lui    $at, 0x4311
/* 1650 */ lb     $s3, 0x62($t5)
/* 1654 */ or     $a1, $s3, $zero
/* 1658 */ beqz   $s3, .L1BC4
/* 165C */ addiu  $s3, $s3, -0x1
/* 1660 */ mtc1   $at, $f24
/* 1664 */ lui    $at, 0x432F
/* 1668 */ mtc1   $at, $f22
/* 166C */ lui    $at, 0x4323
/* 1670 */ mtc1   $at, $f20
/* 1674 */ nop
.L1678:
/* 1678 */ lwc1   $f8, 0x28($s4)
/* 167C */ lw     $t6, 0x54($s2)
/* 1680 */ c.eq.s $f26, $f8
/* 1684 */ addu   $v0, $t6, $s3
/* 1688 */ lb     $a0, 0x63($v0)
/* 168C */ lb     $v1, 0x66($v0)
/* 1690 */ bc1f   .L1BB8
/* 1694 */ sltiu  $at, $a0, 0xF
/* 1698 */ beql   $at, $zero, .L1B94
/* 169C */ lw     $v0, 0x0($s4)
/* 16A0 */ lw     $at, GOT_ro($gp)
/* 16A4 */ sll    $t7, $a0, 2
/* 16A8 */ addu   $at, $at, $t7
/* 16AC */ lw     $t7, %lo(jtbl_74)($at)
/* 16B0 */ addu   $t7, $t7, $gp
/* 16B4 */ jr     $t7
/* 16B8 */ nop
.L16BC:
/* 16BC */ lhu    $v0, 0x36($s4)
/* 16C0 */ addiu  $t8, $zero, 0x258
/* 16C4 */ or     $s0, $zero, $zero
/* 16C8 */ bnez   $v0, .L1764
/* 16CC */ addiu  $at, $zero, 0xF
/* 16D0 */ sh     $t8, 0x36($s4)
/* 16D4 */ or     $s1, $s4, $zero
.L16D8:
/* 16D8 */ lwc1   $f16, 0x18($s2)
/* 16DC */ lwc1   $f18, 0x1C($s2)
/* 16E0 */ lwc1   $f10, 0x20($s2)
/* 16E4 */ sub.s  $f4, $f16, $f20
/* 16E8 */ lw     $t9, GOT_text($gp)
/* 16EC */ addiu  $t0, $zero, 0x693
/* 16F0 */ add.s  $f6, $f18, $f22
/* 16F4 */ mfc1   $a1, $f4
/* 16F8 */ addiu  $t9, $t9, %lo(KamerianBoss_createEmitter)
/* 16FC */ add.s  $f8, $f10, $f24
/* 1700 */ mfc1   $a2, $f6
/* 1704 */ sw     $t0, 0x10($sp)
/* 1708 */ or     $a0, $s2, $zero
/* 170C */ mfc1   $a3, $f8
/* 1710 */ jalr   $t9
/* 1714 */ nop
/* 1718 */ addiu  $s0, $s0, 0x2
/* 171C */ lw     $gp, 0x68($sp)
/* 1720 */ addiu  $s1, $s1, 0x8
/* 1724 */ bne    $s0, $s7, .L16D8
/* 1728 */ sw     $v0, 0x8($s1)
/* 172C */ lw     $t1, 0x0($s6)
/* 1730 */ sw     $zero, 0x10($sp)
/* 1734 */ sw     $zero, 0x14($sp)
/* 1738 */ sw     $zero, 0x18($sp)
/* 173C */ lw     $t2, 0x0($t1)
/* 1740 */ or     $a0, $s2, $zero
/* 1744 */ addiu  $a1, $zero, 0x9AA
/* 1748 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 174C */ addiu  $a2, $zero, 0x7F
/* 1750 */ or     $a3, $zero, $zero
/* 1754 */ jalr   $t9
/* 1758 */ nop
/* 175C */ b      .L1BB8
/* 1760 */ lw     $gp, 0x68($sp)
.L1764:
/* 1764 */ bne    $v1, $at, .L1BB8
/* 1768 */ slti   $at, $v0, 0x33
/* 176C */ bnel   $at, $zero, .L1BBC
/* 1770 */ or     $a1, $s3, $zero
/* 1774 */ lw     $t9, GOT_text($gp)
/* 1778 */ addiu  $a0, $zero, 0xD
/* 177C */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 1780 */ jalr   $t9
/* 1784 */ nop
/* 1788 */ lw     $gp, 0x68($sp)
/* 178C */ addiu  $a0, $zero, 0xE
/* 1790 */ lw     $t9, GOT_text($gp)
/* 1794 */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 1798 */ jalr   $t9
/* 179C */ nop
/* 17A0 */ lw     $t4, 0x0($s4)
/* 17A4 */ lw     $gp, 0x68($sp)
/* 17A8 */ addiu  $a1, $zero, 0x2
/* 17AC */ sll    $t5, $t4, 10
/* 17B0 */ bgez   $t5, .L17C0
/* 17B4 */ nop
/* 17B8 */ b      .L17C0
/* 17BC */ addiu  $a1, $zero, 0x3
.L17C0:
/* 17C0 */ lw     $t9, GOT_objSetAnim($gp)
/* 17C4 */ mfc1   $a2, $f26
/* 17C8 */ or     $a0, $s2, $zero
/* 17CC */ jalr   $t9
/* 17D0 */ or     $a3, $zero, $zero
/* 17D4 */ lw     $gp, 0x68($sp)
/* 17D8 */ lbu    $t8, 0x1($s4)
/* 17DC */ addiu  $t6, $zero, 0x1
/* 17E0 */ lw     $at, GOT_ro($gp)
/* 17E4 */ ori    $t0, $t8, 0x10
/* 17E8 */ lw     $a0, 0x8($s4)
/* 17EC */ lwc1   $f16, %lo(ro_B0)($at)
/* 17F0 */ sh     $t6, 0x2C($s4)
/* 17F4 */ sb     $t0, 0x1($s4)
/* 17F8 */ swc1   $f16, 0x28($s4)
/* 17FC */ lw     $t9, GOT_objFreeObject($gp)
/* 1800 */ jalr   $t9
/* 1804 */ nop
/* 1808 */ lw     $t1, 0x0($s6)
/* 180C */ sw     $zero, 0x10($sp)
/* 1810 */ sw     $zero, 0x14($sp)
/* 1814 */ sw     $zero, 0x18($sp)
/* 1818 */ lw     $t2, 0x0($t1)
/* 181C */ lw     $gp, 0x68($sp)
/* 1820 */ or     $a0, $s2, $zero
/* 1824 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1828 */ addiu  $a1, $zero, 0x9AB
/* 182C */ addiu  $a2, $zero, 0x7F
/* 1830 */ jalr   $t9
/* 1834 */ or     $a3, $zero, $zero
/* 1838 */ b      .L1BB8
/* 183C */ lw     $gp, 0x68($sp)
.L1840:
/* 1840 */ lhu    $v0, 0x38($s4)
/* 1844 */ addiu  $t4, $zero, 0x258
/* 1848 */ addiu  $s0, $zero, 0x1
/* 184C */ bnez   $v0, .L18E8
/* 1850 */ addiu  $at, $zero, 0xF
/* 1854 */ sh     $t4, 0x38($s4)
/* 1858 */ addiu  $s1, $s4, 0x4
.L185C:
/* 185C */ lwc1   $f4, 0x18($s2)
/* 1860 */ lwc1   $f6, 0x1C($s2)
/* 1864 */ lwc1   $f8, 0x20($s2)
/* 1868 */ add.s  $f18, $f4, $f20
/* 186C */ lw     $t9, GOT_text($gp)
/* 1870 */ addiu  $t3, $zero, 0x693
/* 1874 */ add.s  $f10, $f6, $f22
/* 1878 */ mfc1   $a1, $f18
/* 187C */ addiu  $t9, $t9, %lo(KamerianBoss_createEmitter)
/* 1880 */ add.s  $f16, $f8, $f24
/* 1884 */ mfc1   $a2, $f10
/* 1888 */ sw     $t3, 0x10($sp)
/* 188C */ or     $a0, $s2, $zero
/* 1890 */ mfc1   $a3, $f16
/* 1894 */ jalr   $t9
/* 1898 */ nop
/* 189C */ addiu  $s0, $s0, 0x2
/* 18A0 */ lw     $gp, 0x68($sp)
/* 18A4 */ addiu  $s1, $s1, 0x8
/* 18A8 */ bne    $s0, $s5, .L185C
/* 18AC */ sw     $v0, 0x8($s1)
/* 18B0 */ lw     $t5, 0x0($s6)
/* 18B4 */ sw     $zero, 0x10($sp)
/* 18B8 */ sw     $zero, 0x14($sp)
/* 18BC */ sw     $zero, 0x18($sp)
/* 18C0 */ lw     $t6, 0x0($t5)
/* 18C4 */ or     $a0, $s2, $zero
/* 18C8 */ addiu  $a1, $zero, 0x9AA
/* 18CC */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 18D0 */ addiu  $a2, $zero, 0x7F
/* 18D4 */ or     $a3, $zero, $zero
/* 18D8 */ jalr   $t9
/* 18DC */ nop
/* 18E0 */ b      .L1BB8
/* 18E4 */ lw     $gp, 0x68($sp)
.L18E8:
/* 18E8 */ bne    $v1, $at, .L1BB8
/* 18EC */ slti   $at, $v0, 0x33
/* 18F0 */ bnel   $at, $zero, .L1BBC
/* 18F4 */ or     $a1, $s3, $zero
/* 18F8 */ lw     $t9, GOT_text($gp)
/* 18FC */ addiu  $a0, $zero, 0x8
/* 1900 */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 1904 */ jalr   $t9
/* 1908 */ nop
/* 190C */ lw     $gp, 0x68($sp)
/* 1910 */ addiu  $a0, $zero, 0x9
/* 1914 */ lw     $t9, GOT_text($gp)
/* 1918 */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 191C */ jalr   $t9
/* 1920 */ nop
/* 1924 */ lw     $t7, 0x0($s4)
/* 1928 */ lw     $gp, 0x68($sp)
/* 192C */ or     $a1, $zero, $zero
/* 1930 */ sll    $t0, $t7, 9
/* 1934 */ bgez   $t0, .L1944
/* 1938 */ nop
/* 193C */ b      .L1944
/* 1940 */ addiu  $a1, $zero, 0x1
.L1944:
/* 1944 */ lw     $t9, GOT_objSetAnim($gp)
/* 1948 */ mfc1   $a2, $f26
/* 194C */ or     $a0, $s2, $zero
/* 1950 */ jalr   $t9
/* 1954 */ or     $a3, $zero, $zero
/* 1958 */ lw     $gp, 0x68($sp)
/* 195C */ lbu    $t4, 0x1($s4)
/* 1960 */ addiu  $t1, $zero, 0x1
/* 1964 */ lw     $at, GOT_ro($gp)
/* 1968 */ ori    $t3, $t4, 0x8
/* 196C */ lw     $a0, 0xC($s4)
/* 1970 */ lwc1   $f4, %lo(ro_B4)($at)
/* 1974 */ sh     $t1, 0x2E($s4)
/* 1978 */ sb     $t3, 0x1($s4)
/* 197C */ swc1   $f4, 0x28($s4)
/* 1980 */ lw     $t9, GOT_objFreeObject($gp)
/* 1984 */ jalr   $t9
/* 1988 */ nop
/* 198C */ lw     $t5, 0x0($s6)
/* 1990 */ sw     $zero, 0x10($sp)
/* 1994 */ sw     $zero, 0x14($sp)
/* 1998 */ sw     $zero, 0x18($sp)
/* 199C */ lw     $t6, 0x0($t5)
/* 19A0 */ lw     $gp, 0x68($sp)
/* 19A4 */ or     $a0, $s2, $zero
/* 19A8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 19AC */ addiu  $a1, $zero, 0x9AB
/* 19B0 */ addiu  $a2, $zero, 0x7F
/* 19B4 */ jalr   $t9
/* 19B8 */ or     $a3, $zero, $zero
/* 19BC */ b      .L1BB8
/* 19C0 */ lw     $gp, 0x68($sp)
.L19C4:
/* 19C4 */ addiu  $at, $zero, 0xF
/* 19C8 */ bnel   $v1, $at, .L1BBC
/* 19CC */ or     $a1, $s3, $zero
/* 19D0 */ lw     $v0, 0x0($s4)
/* 19D4 */ sll    $t8, $v0, 12
/* 19D8 */ bgez   $t8, .L1BB8
/* 19DC */ sll    $t1, $v0, 11
/* 19E0 */ bgezl  $t1, .L1BBC
/* 19E4 */ or     $a1, $s3, $zero
/* 19E8 */ lw     $t9, GOT_text($gp)
/* 19EC */ or     $a0, $zero, $zero
/* 19F0 */ addiu  $s0, $s4, 0x3C
/* 19F4 */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 19F8 */ jalr   $t9
/* 19FC */ nop
/* 1A00 */ lw     $t2, 0x0($s4)
/* 1A04 */ lw     $gp, 0x68($sp)
/* 1A08 */ or     $a1, $s7, $zero
/* 1A0C */ sll    $t3, $t2, 10
/* 1A10 */ bgez   $t3, .L1A20
/* 1A14 */ nop
/* 1A18 */ b      .L1A20
/* 1A1C */ or     $a1, $s5, $zero
.L1A20:
/* 1A20 */ lw     $t9, GOT_objSetAnim($gp)
/* 1A24 */ mfc1   $a2, $f26
/* 1A28 */ or     $a0, $s2, $zero
/* 1A2C */ jalr   $t9
/* 1A30 */ or     $a3, $zero, $zero
/* 1A34 */ lw     $gp, 0x68($sp)
/* 1A38 */ or     $a0, $s2, $zero
/* 1A3C */ addiu  $a1, $zero, 0x9AC
/* 1A40 */ lw     $at, GOT_ro($gp)
/* 1A44 */ addiu  $a2, $zero, 0x7F
/* 1A48 */ or     $a3, $zero, $zero
/* 1A4C */ lwc1   $f18, %lo(ro_B8)($at)
/* 1A50 */ swc1   $f18, 0x28($s4)
/* 1A54 */ lw     $t5, 0x0($s6)
/* 1A58 */ sw     $zero, 0x18($sp)
/* 1A5C */ sw     $zero, 0x14($sp)
/* 1A60 */ sw     $zero, 0x10($sp)
/* 1A64 */ lw     $t6, 0x0($t5)
/* 1A68 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1A6C */ jalr   $t9
/* 1A70 */ nop
/* 1A74 */ lw     $t7, 0x0($s6)
/* 1A78 */ sw     $zero, 0x10($sp)
/* 1A7C */ sw     $zero, 0x14($sp)
/* 1A80 */ sw     $zero, 0x18($sp)
/* 1A84 */ lw     $t8, 0x0($t7)
/* 1A88 */ lw     $gp, 0x68($sp)
/* 1A8C */ or     $a0, $s2, $zero
/* 1A90 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1A94 */ addiu  $a1, $zero, 0x9AD
/* 1A98 */ addiu  $a2, $zero, 0x7F
/* 1A9C */ jalr   $t9
/* 1AA0 */ or     $a3, $s0, $zero
/* 1AA4 */ b      .L1BB8
/* 1AA8 */ lw     $gp, 0x68($sp)
.L1AAC:
/* 1AAC */ addiu  $at, $zero, 0xF
/* 1AB0 */ bnel   $v1, $at, .L1B94
/* 1AB4 */ lw     $v0, 0x0($s4)
/* 1AB8 */ lw     $v0, 0x0($s4)
/* 1ABC */ sll    $t1, $v0, 12
/* 1AC0 */ bgez   $t1, .L1B90
/* 1AC4 */ sll    $t4, $v0, 11
/* 1AC8 */ bgezl  $t4, .L1B94
/* 1ACC */ lw     $v0, 0x0($s4)
/* 1AD0 */ lw     $t9, GOT_text($gp)
/* 1AD4 */ addiu  $a0, $zero, 0x1
/* 1AD8 */ addiu  $s0, $s4, 0x40
/* 1ADC */ addiu  $t9, $t9, %lo(KamerianBoss_disableHitSphere)
/* 1AE0 */ jalr   $t9
/* 1AE4 */ nop
/* 1AE8 */ lw     $t3, 0x0($s4)
/* 1AEC */ lw     $gp, 0x68($sp)
/* 1AF0 */ addiu  $a1, $zero, 0x4
/* 1AF4 */ sll    $t6, $t3, 9
/* 1AF8 */ bgez   $t6, .L1B08
/* 1AFC */ nop
/* 1B00 */ b      .L1B08
/* 1B04 */ addiu  $a1, $zero, 0x5
.L1B08:
/* 1B08 */ lw     $t9, GOT_objSetAnim($gp)
/* 1B0C */ mfc1   $a2, $f26
/* 1B10 */ or     $a0, $s2, $zero
/* 1B14 */ jalr   $t9
/* 1B18 */ or     $a3, $zero, $zero
/* 1B1C */ lw     $gp, 0x68($sp)
/* 1B20 */ or     $a0, $s2, $zero
/* 1B24 */ addiu  $a1, $zero, 0x9AC
/* 1B28 */ lw     $at, GOT_ro($gp)
/* 1B2C */ addiu  $a2, $zero, 0x7F
/* 1B30 */ or     $a3, $zero, $zero
/* 1B34 */ lwc1   $f6, %lo(ro_BC)($at)
/* 1B38 */ swc1   $f6, 0x28($s4)
/* 1B3C */ lw     $t7, 0x0($s6)
/* 1B40 */ sw     $zero, 0x18($sp)
/* 1B44 */ sw     $zero, 0x14($sp)
/* 1B48 */ sw     $zero, 0x10($sp)
/* 1B4C */ lw     $t8, 0x0($t7)
/* 1B50 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1B54 */ jalr   $t9
/* 1B58 */ nop
/* 1B5C */ lw     $t0, 0x0($s6)
/* 1B60 */ sw     $zero, 0x10($sp)
/* 1B64 */ sw     $zero, 0x14($sp)
/* 1B68 */ sw     $zero, 0x18($sp)
/* 1B6C */ lw     $t1, 0x0($t0)
/* 1B70 */ lw     $gp, 0x68($sp)
/* 1B74 */ or     $a0, $s2, $zero
/* 1B78 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 1B7C */ addiu  $a1, $zero, 0x9AD
/* 1B80 */ addiu  $a2, $zero, 0x7F
/* 1B84 */ jalr   $t9
/* 1B88 */ or     $a3, $s0, $zero
/* 1B8C */ lw     $gp, 0x68($sp)
.L1B90:
/* 1B90 */ lw     $v0, 0x0($s4)
.L1B94:
/* 1B94 */ sll    $t2, $v0, 15
/* 1B98 */ srl    $t4, $t2, 24
/* 1B9C */ addiu  $t3, $t4, -0x1
/* 1BA0 */ srl    $t5, $v0, 9
/* 1BA4 */ xor    $t6, $t3, $t5
/* 1BA8 */ sll    $t7, $t6, 24
/* 1BAC */ srl    $t8, $t7, 15
/* 1BB0 */ xor    $t0, $t8, $v0
/* 1BB4 */ sw     $t0, 0x0($s4)
.L1BB8:
/* 1BB8 */ or     $a1, $s3, $zero
.L1BBC:
/* 1BBC */ bnez   $s3, .L1678
/* 1BC0 */ addiu  $s3, $s3, -0x1
.L1BC4:
/* 1BC4 */ lw     $v0, 0x0($s4)
/* 1BC8 */ sll    $t1, $v0, 13
/* 1BCC */ srl    $t9, $t1, 31
/* 1BD0 */ beql   $t9, $zero, .L1BFC
/* 1BD4 */ sll    $t4, $v0, 11
/* 1BD8 */ lw     $t9, GOT_text($gp)
/* 1BDC */ or     $a0, $s2, $zero
/* 1BE0 */ or     $a1, $s4, $zero
/* 1BE4 */ addiu  $t9, $t9, %lo(KamerianBoss_attackFlame)
/* 1BE8 */ jalr   $t9
/* 1BEC */ nop
/* 1BF0 */ lw     $gp, 0x68($sp)
/* 1BF4 */ lw     $v0, 0x0($s4)
/* 1BF8 */ sll    $t4, $v0, 11
.L1BFC:
/* 1BFC */ bgez   $t4, .L1C2C
/* 1C00 */ sll    $t5, $v0, 9
/* 1C04 */ bltz   $t5, .L1C2C
/* 1C08 */ or     $a0, $s2, $zero
/* 1C0C */ lw     $t9, GOT_text($gp)
/* 1C10 */ or     $a1, $s4, $zero
/* 1C14 */ or     $a2, $zero, $zero
/* 1C18 */ addiu  $t9, $t9, %lo(KamerianBoss_attackAcid)
/* 1C1C */ jalr   $t9
/* 1C20 */ addiu  $a3, $s4, 0x30
/* 1C24 */ lw     $gp, 0x68($sp)
/* 1C28 */ lw     $v0, 0x0($s4)
.L1C2C:
/* 1C2C */ sll    $t7, $v0, 12
/* 1C30 */ bgez   $t7, .L1C5C
/* 1C34 */ sll    $t0, $v0, 10
/* 1C38 */ bltz   $t0, .L1C5C
/* 1C3C */ or     $a0, $s2, $zero
/* 1C40 */ lw     $t9, GOT_text($gp)
/* 1C44 */ or     $a1, $s4, $zero
/* 1C48 */ addiu  $a2, $zero, 0x1
/* 1C4C */ addiu  $t9, $t9, %lo(KamerianBoss_attackAcid)
/* 1C50 */ jalr   $t9
/* 1C54 */ addiu  $a3, $s4, 0x32
/* 1C58 */ lw     $gp, 0x68($sp)
.L1C5C:
/* 1C5C */ lw     $v1, GOT_bss($gp)
/* 1C60 */ addiu  $v1, $v1, %lo(bss_38)
/* 1C64 */ lw     $v0, 0x0($v1)
/* 1C68 */ beqz   $v0, .L1C98
/* 1C6C */ slti   $at, $v0, 0xFF
/* 1C70 */ beql   $at, $zero, .L1C9C
/* 1C74 */ lw     $t3, 0x0($s4)
/* 1C78 */ lw     $t1, GOT_D_8008C950($gp)
/* 1C7C */ addiu  $t4, $zero, 0xFF
/* 1C80 */ lbu    $t1, 0x0($t1)
/* 1C84 */ addu   $t9, $v0, $t1
/* 1C88 */ slti   $at, $t9, 0x100
/* 1C8C */ bnez   $at, .L1C98
/* 1C90 */ sw     $t9, 0x0($v1)
/* 1C94 */ sw     $t4, 0x0($v1)
.L1C98:
/* 1C98 */ lw     $t3, 0x0($s4)
.L1C9C:
/* 1C9C */ sll    $t6, $t3, 13
/* 1CA0 */ bgezl  $t6, .L1DDC
/* 1CA4 */ lw     $ra, 0x6C($sp)
/* 1CA8 */ lw     $a2, 0x4($s4)
/* 1CAC */ beql   $a2, $zero, .L1DDC
/* 1CB0 */ lw     $ra, 0x6C($sp)
/* 1CB4 */ lbu    $t7, 0x2($s4)
/* 1CB8 */ addiu  $s1, $sp, 0x84
/* 1CBC */ andi   $t8, $t7, 0x1
/* 1CC0 */ bnez   $t8, .L1D8C
/* 1CC4 */ nop
/* 1CC8 */ lw     $t1, GOT_data($gp)
/* 1CCC */ addiu  $t0, $sp, 0x8C
/* 1CD0 */ lw     $t4, GOT_data($gp)
/* 1CD4 */ addiu  $t1, $t1, %lo(data_10)
/* 1CD8 */ lw     $at, 0x0($t1)
/* 1CDC */ addiu  $t4, $t4, %lo(data_18)
/* 1CE0 */ addiu  $a0, $zero, 0x35
/* 1CE4 */ sw     $at, 0x0($t0)
/* 1CE8 */ lhu    $at, 0x4($t1)
/* 1CEC */ sh     $at, 0x4($t0)
/* 1CF0 */ lw     $at, 0x0($t4)
/* 1CF4 */ lw     $t9, GOT_menuSet($gp)
/* 1CF8 */ sw     $at, 0x0($s1)
/* 1CFC */ lhu    $at, 0x4($t4)
/* 1D00 */ jalr   $t9
/* 1D04 */ sh     $at, 0x4($s1)
/* 1D08 */ lw     $gp, 0x68($sp)
/* 1D0C */ addiu  $t6, $zero, 0x3
/* 1D10 */ sw     $t6, 0x10($sp)
/* 1D14 */ lw     $s3, GOT_D_8008CA24($gp)
/* 1D18 */ lw     $s0, GOT_bss($gp)
/* 1D1C */ or     $a0, $s2, $zero
/* 1D20 */ lw     $t7, 0x4($s3)
/* 1D24 */ addiu  $s0, $s0, %lo(bss_40)
/* 1D28 */ or     $a1, $s0, $zero
/* 1D2C */ lw     $t8, 0x0($t7)
/* 1D30 */ addiu  $a2, $zero, -0x4650
/* 1D34 */ addiu  $a3, $zero, 0x2648
/* 1D38 */ lw     $t9, 0xC($t8)
/* 1D3C */ jalr   $t9
/* 1D40 */ nop
/* 1D44 */ lw     $t0, 0x4($s3)
/* 1D48 */ lw     $gp, 0x68($sp)
/* 1D4C */ or     $a0, $s0, $zero
/* 1D50 */ lw     $t1, 0x0($t0)
/* 1D54 */ or     $a1, $s1, $zero
/* 1D58 */ or     $a2, $s1, $zero
/* 1D5C */ lw     $t9, 0x1C($t1)
/* 1D60 */ addiu  $a3, $zero, 0x3
/* 1D64 */ jalr   $t9
/* 1D68 */ nop
/* 1D6C */ lbu    $t2, 0x4A9($s0)
/* 1D70 */ lw     $gp, 0x68($sp)
/* 1D74 */ ori    $t3, $t2, 0x8
/* 1D78 */ sb     $t3, 0x4A9($s0)
/* 1D7C */ lbu    $t5, 0x2($s4)
/* 1D80 */ ori    $t6, $t5, 0x1
/* 1D84 */ sb     $t6, 0x2($s4)
/* 1D88 */ lw     $a2, 0x4($s4)
.L1D8C:
/* 1D8C */ lw     $s3, GOT_D_8008CA24($gp)
/* 1D90 */ lw     $s0, GOT_bss($gp)
/* 1D94 */ or     $a1, $a2, $zero
/* 1D98 */ lw     $t7, 0x4($s3)
/* 1D9C */ addiu  $s0, $s0, %lo(bss_40)
/* 1DA0 */ or     $a0, $s0, $zero
/* 1DA4 */ lw     $t8, 0x0($t7)
/* 1DA8 */ lw     $t9, 0x8($t8)
/* 1DAC */ jalr   $t9
/* 1DB0 */ nop
/* 1DB4 */ lw     $t0, 0x4($s3)
/* 1DB8 */ lw     $gp, 0x68($sp)
/* 1DBC */ or     $a0, $s2, $zero
/* 1DC0 */ lw     $t1, 0x0($t0)
/* 1DC4 */ or     $a1, $s0, $zero
/* 1DC8 */ lw     $t9, 0x4($t1)
/* 1DCC */ jalr   $t9
/* 1DD0 */ nop
/* 1DD4 */ lw     $gp, 0x68($sp)
/* 1DD8 */ lw     $ra, 0x6C($sp)
.L1DDC:
/* 1DDC */ ldc1   $f20, 0x28($sp)
/* 1DE0 */ ldc1   $f22, 0x30($sp)
/* 1DE4 */ ldc1   $f24, 0x38($sp)
/* 1DE8 */ ldc1   $f26, 0x40($sp)
/* 1DEC */ lw     $s0, 0x48($sp)
/* 1DF0 */ lw     $s1, 0x4C($sp)
/* 1DF4 */ lw     $s2, 0x50($sp)
/* 1DF8 */ lw     $s3, 0x54($sp)
/* 1DFC */ lw     $s4, 0x58($sp)
/* 1E00 */ lw     $s5, 0x5C($sp)
/* 1E04 */ lw     $s6, 0x60($sp)
/* 1E08 */ lw     $s7, 0x64($sp)
/* 1E0C */ jr     $ra
/* 1E10 */ addiu  $sp, $sp, 0xB8

# export 2
glabel KamerianBoss_update
/* 1E14 */ sw     $a0, 0x0($sp)
/* 1E18 */ jr     $ra
/* 1E1C */ nop

# export 3
glabel KamerianBoss_print
/* 1E20 */ lui    $gp, 0x0
/* 1E24 */ ori    $gp, $gp, 0x0
/* 1E28 */ nop
/* 1E2C */ addiu  $sp, $sp, -0x58
/* 1E30 */ sw     $s4, 0x44($sp)
/* 1E34 */ sw     $s1, 0x38($sp)
/* 1E38 */ or     $s1, $a1, $zero
/* 1E3C */ or     $s4, $a0, $zero
/* 1E40 */ sw     $ra, 0x4C($sp)
/* 1E44 */ sw     $gp, 0x48($sp)
/* 1E48 */ sw     $s3, 0x40($sp)
/* 1E4C */ sw     $s2, 0x3C($sp)
/* 1E50 */ sw     $s0, 0x34($sp)
/* 1E54 */ lw     $v0, 0xB8($s4)
/* 1E58 */ addiu  $at, $zero, 0xA
/* 1E5C */ lb     $t0, 0x6F($sp)
/* 1E60 */ lw     $s0, 0x0($v0)
/* 1E64 */ sll    $t6, $s0, 15
/* 1E68 */ srl    $t7, $t6, 24
/* 1E6C */ divu   $zero, $t7, $at
/* 1E70 */ mflo   $t8
/* 1E74 */ sll    $t9, $t8, 5
/* 1E78 */ beqz   $t0, .L2048
/* 1E7C */ or     $s0, $t9, $zero
/* 1E80 */ lw     $t1, 0xDC($s4)
/* 1E84 */ or     $a0, $s4, $zero
/* 1E88 */ or     $a1, $s1, $zero
/* 1E8C */ bnez   $t1, .L2048
/* 1E90 */ lw     $t2, 0x68($sp)
/* 1E94 */ lw     $t9, GOT_objDrawModel($gp)
/* 1E98 */ lui    $at, 0x3F80
/* 1E9C */ mtc1   $at, $f4
/* 1EA0 */ sw     $t2, 0x10($sp)
/* 1EA4 */ sw     $v0, 0x54($sp)
/* 1EA8 */ jalr   $t9
/* 1EAC */ swc1   $f4, 0x14($sp)
/* 1EB0 */ lw     $gp, 0x48($sp)
/* 1EB4 */ or     $a0, $s1, $zero
/* 1EB8 */ lui    $a2, 0x42C0
/* 1EBC */ lw     $s2, GOT_bss($gp)
/* 1EC0 */ lui    $a3, 0x41C0
/* 1EC4 */ lui    $at, 0x4120
/* 1EC8 */ addiu  $s2, $s2, %lo(bss_38)
/* 1ECC */ lw     $v0, 0x0($s2)
/* 1ED0 */ addiu  $t4, $zero, 0x4002
/* 1ED4 */ beqz   $v0, .L1FB4
/* 1ED8 */ addiu  $t3, $v0, -0x100
/* 1EDC */ mtc1   $s0, $f6
/* 1EE0 */ mtc1   $at, $f10
/* 1EE4 */ lui    $at, 0x4080
/* 1EE8 */ cvt.s.w $f8, $f6
/* 1EEC */ mtc1   $at, $f16
/* 1EF0 */ lw     $t9, GOT_texDrawRectsScaled($gp)
/* 1EF4 */ lui    $at, 0x3F80
/* 1EF8 */ mtc1   $at, $f18
/* 1EFC */ lw     $a1, GOT_bss($gp)
/* 1F00 */ swc1   $f8, 0x10($sp)
/* 1F04 */ sw     $zero, 0x18($sp)
/* 1F08 */ sw     $zero, 0x1C($sp)
/* 1F0C */ sw     $t3, 0x28($sp)
/* 1F10 */ sw     $t4, 0x2C($sp)
/* 1F14 */ swc1   $f10, 0x14($sp)
/* 1F18 */ swc1   $f16, 0x20($sp)
/* 1F1C */ addiu  $a1, $a1, %lo(bss_8)
/* 1F20 */ jalr   $t9
/* 1F24 */ swc1   $f18, 0x24($sp)
/* 1F28 */ sll    $t5, $s0, 2
/* 1F2C */ addiu  $t6, $t5, 0x60
/* 1F30 */ mtc1   $t6, $f4
/* 1F34 */ addiu  $t7, $zero, 0x20
/* 1F38 */ subu   $t8, $t7, $s0
/* 1F3C */ mtc1   $t8, $f6
/* 1F40 */ cvt.s.w $f4, $f4
/* 1F44 */ lui    $at, 0x4120
/* 1F48 */ lw     $gp, 0x48($sp)
/* 1F4C */ mtc1   $at, $f10
/* 1F50 */ lui    $at, 0x4080
/* 1F54 */ cvt.s.w $f8, $f6
/* 1F58 */ sll    $t9, $s0, 5
/* 1F5C */ mtc1   $at, $f16
/* 1F60 */ lw     $t0, 0x0($s2)
/* 1F64 */ sw     $t9, 0x18($sp)
/* 1F68 */ lw     $t9, GOT_texDrawRectsScaled($gp)
/* 1F6C */ lui    $at, 0x3F80
/* 1F70 */ mtc1   $at, $f18
/* 1F74 */ lw     $a1, GOT_bss($gp)
/* 1F78 */ mfc1   $a2, $f4
/* 1F7C */ addiu  $t2, $zero, 0x4002
/* 1F80 */ addiu  $t1, $t0, -0x100
/* 1F84 */ sw     $t1, 0x28($sp)
/* 1F88 */ sw     $t2, 0x2C($sp)
/* 1F8C */ swc1   $f8, 0x10($sp)
/* 1F90 */ or     $a0, $s1, $zero
/* 1F94 */ lui    $a3, 0x41C0
/* 1F98 */ sw     $zero, 0x1C($sp)
/* 1F9C */ swc1   $f10, 0x14($sp)
/* 1FA0 */ swc1   $f16, 0x20($sp)
/* 1FA4 */ addiu  $a1, $a1, %lo(bss_20)
/* 1FA8 */ jalr   $t9
/* 1FAC */ swc1   $f18, 0x24($sp)
/* 1FB0 */ lw     $gp, 0x48($sp)
.L1FB4:
/* 1FB4 */ lw     $v0, 0x54($sp)
/* 1FB8 */ addiu  $s0, $zero, 0xE
/* 1FBC */ addiu  $v0, $v0, 0xA8
/* 1FC0 */ addiu  $s1, $v0, 0x48
/* 1FC4 */ addiu  $s2, $v0, 0x4C
/* 1FC8 */ addiu  $s3, $v0, 0x50
.L1FCC:
/* 1FCC */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 1FD0 */ or     $a0, $s4, $zero
/* 1FD4 */ or     $a1, $s0, $zero
/* 1FD8 */ or     $a2, $s1, $zero
/* 1FDC */ or     $a3, $s2, $zero
/* 1FE0 */ sw     $s3, 0x10($sp)
/* 1FE4 */ jalr   $t9
/* 1FE8 */ sw     $zero, 0x14($sp)
/* 1FEC */ or     $v0, $s0, $zero
/* 1FF0 */ lw     $gp, 0x48($sp)
/* 1FF4 */ addiu  $s1, $s1, -0xC
/* 1FF8 */ addiu  $s2, $s2, -0xC
/* 1FFC */ addiu  $s3, $s3, -0xC
/* 2000 */ bnez   $s0, .L1FCC
/* 2004 */ addiu  $s0, $s0, -0x1
/* 2008 */ lw     $t3, 0x54($sp)
/* 200C */ lbu    $t4, 0x2($t3)
/* 2010 */ andi   $t5, $t4, 0x1
/* 2014 */ beql   $t5, $zero, .L204C
/* 2018 */ lw     $ra, 0x4C($sp)
/* 201C */ lw     $t6, GOT_D_8008CA24($gp)
/* 2020 */ lw     $a1, GOT_bss($gp)
/* 2024 */ or     $a0, $s4, $zero
/* 2028 */ lw     $t6, 0x4($t6)
/* 202C */ addiu  $a2, $zero, 0x2
/* 2030 */ addiu  $a1, $a1, %lo(bss_40)
/* 2034 */ lw     $t7, 0x0($t6)
/* 2038 */ lw     $t9, 0x10($t7)
/* 203C */ jalr   $t9
/* 2040 */ nop
/* 2044 */ lw     $gp, 0x48($sp)
.L2048:
/* 2048 */ lw     $ra, 0x4C($sp)
.L204C:
/* 204C */ lw     $s0, 0x34($sp)
/* 2050 */ lw     $s1, 0x38($sp)
/* 2054 */ lw     $s2, 0x3C($sp)
/* 2058 */ lw     $s3, 0x40($sp)
/* 205C */ lw     $s4, 0x44($sp)
/* 2060 */ jr     $ra
/* 2064 */ addiu  $sp, $sp, 0x58

# export 4
glabel KamerianBoss_free
/* 2068 */ lui    $gp, 0x0
/* 206C */ ori    $gp, $gp, 0x0
/* 2070 */ nop
/* 2074 */ addiu  $sp, $sp, -0x20
/* 2078 */ sw     $ra, 0x1C($sp)
/* 207C */ sw     $gp, 0x18($sp)
/* 2080 */ sw     $a0, 0x20($sp)
/* 2084 */ sw     $a1, 0x24($sp)
/* 2088 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 208C */ lw     $a0, 0x20($sp)
/* 2090 */ addiu  $a1, $zero, 0x4
/* 2094 */ jalr   $t9
/* 2098 */ nop
/* 209C */ lw     $t6, 0x20($sp)
/* 20A0 */ lw     $gp, 0x18($sp)
/* 20A4 */ lw     $a0, 0xC8($t6)
/* 20A8 */ beql   $a0, $zero, .L20CC
/* 20AC */ lw     $ra, 0x1C($sp)
/* 20B0 */ lw     $t9, GOT_objFreeObject($gp)
/* 20B4 */ jalr   $t9
/* 20B8 */ nop
/* 20BC */ lw     $t7, 0x20($sp)
/* 20C0 */ lw     $gp, 0x18($sp)
/* 20C4 */ sw     $zero, 0xC8($t7)
/* 20C8 */ lw     $ra, 0x1C($sp)
.L20CC:
/* 20CC */ addiu  $sp, $sp, 0x20
/* 20D0 */ jr     $ra
/* 20D4 */ nop

# export 5
glabel KamerianBoss_getModelFlags
/* 20D8 */ sw     $a0, 0x0($sp)
/* 20DC */ addiu  $v0, $zero, 0x9
/* 20E0 */ jr     $ra
/* 20E4 */ nop

# export 6
glabel KamerianBoss_getStateSize
/* 20E8 */ sw     $a0, 0x0($sp)
/* 20EC */ sw     $a1, 0x4($sp)
/* 20F0 */ addiu  $v0, $zero, 0x100
/* 20F4 */ jr     $ra
/* 20F8 */ nop
/* 20FC */ nop

dll_rodata
ro_0:
    .asciz "health:%d\n"
    .balign 4
    .asciz "initialising neck stuff\n"
    .balign 4
ro_28:
    .word 0x40F9999A  # 7.8f
ro_2C:
    .word 0xBD3C6A7F  # -0.046f
ro_30:
    .word 0x3E3851EC  # 0.18f
ro_34:
    .word 0x40F9999A  # 7.8f
ro_38:
    .word 0x3C1EECC0  # 0.0097f
ro_3C:
    .word 0x3F99999A  # 1.2f
ro_40:
    .word 0xBE6147AE  # -0.22f
ro_44:
    .word 0x440E8000  # 570f
ro_48:
    .word 0x3A83126F  # 0.001f
jtbl_4C:
    .gpword .L13F0
    .gpword .L13F0
    .gpword .L13D4
    .gpword .L13D4
    .gpword .L1478
    .gpword .L1478
    .gpword .L140C
    .gpword .L140C
    .gpword .L14E4
ro_70:
    .word 0x3C23D70A  # 0.01f
jtbl_74:
    .gpword .L19C4
    .gpword .L1AAC
    .gpword .L1B90
    .gpword .L1B90
    .gpword .L1B90
    .gpword .L1B90
    .gpword .L1B90
    .gpword .L1B90
    .gpword .L1840
    .gpword .L1840
    .gpword .L1B90
    .gpword .L1B90
    .gpword .L1B90
    .gpword .L16BC
    .gpword .L16BC
ro_B0:
    .word 0x3BA3D70A  # 0.005f
ro_B4:
    .word 0x3BA3D70A  # 0.005f
ro_B8:
    .word 0x3BA3D70A  # 0.005f
ro_BC:
    .word 0x3BA3D70A  # 0.005f

dll_data
data_0:
    .word 0x00000100
    .word 0x02000304
data_8:
    .word 0x00000000
data_C:
    .word 0x042D0422
data_10:
    .word 0x00020000
    .word 0x00000000
data_18:
    .word 0x00180014
    .word 0x00080000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x18
bss_20: .space 0x18
bss_38: .space 0x8
bss_40: .space 0x4C0
