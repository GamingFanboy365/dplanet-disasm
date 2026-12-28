# DLL 665 (id 0x81C8): DBFireBall (objects: DBFireBall)
# text 0x1500, rodata 0x10, data 0xE0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DBFireBall_ctor
dll_dtor   DBFireBall_dtor
dll_export DBFireBall_setup  # 0
dll_export DBFireBall_control  # 1
dll_export DBFireBall_update  # 2
dll_export DBFireBall_print  # 3
dll_export DBFireBall_free  # 4
dll_export DBFireBall_getModelFlags  # 5
dll_export DBFireBall_getStateSize  # 6
dll_header_end

dll_got
got_import vec3fRotate, 0x10
got_import sqrtf, 0x14
got_import arctan2f, 0x18
got_import dllLoad, 0x1C
got_import gDLL_partfx, 0x20
got_import objMove, 0x24
got_import hitLinesMove, 0x28
got_import D_8008C950, 0x2C
got_import objFreeObject, 0x30
got_import objDrawModel, 0x34
got_import gDLL_modgfx, 0x38
got_import gDLL_expgfx, 0x3C
got_import dllFree, 0x40
got_import D_80092A70, 0x44
got_import D_80092A74, 0x48
got_import guMtxIdent, 0x4C
got_import dlSetPrimColour, 0x50
got_import texSetup, 0x54
got_import dlTriangles, 0x58
got_import lightSetPrimColour, 0x5C
dll_gp_relocs
    .word DBFireBall_setup
    .word DBFireBall_control
    .word DBFireBall_print
    .word DBFireBall_free
    .word DBFireBall_initTrail
    .word DBFireBall_updateTrail
    .word DBFireBall_drawTrail
    .word DBFireBall_addTrailPoint
    .word DBFireBall_blendTrail
    .word DBFireBall_setTrailPair
    .word DBFireBall_drawRibbon
    .word DBFireBall_setTrailColours
dll_data_relocs
dll_got_end

dll_text

glabel DBFireBall_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBFireBall_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBFireBall_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x50
/* 0028 */ sw     $s0, 0x24($sp)
/* 002C */ sw     $a2, 0x58($sp)
/* 0030 */ mtc1   $zero, $f0
/* 0034 */ or     $a2, $a1, $zero
/* 0038 */ or     $s0, $a0, $zero
/* 003C */ sw     $ra, 0x2C($sp)
/* 0040 */ sw     $gp, 0x28($sp)
/* 0044 */ sw     $a1, 0x54($sp)
/* 0048 */ addiu  $v1, $zero, 0x10
/* 004C */ lw     $t6, 0xB8($s0)
/* 0050 */ addiu  $t7, $zero, 0xA
/* 0054 */ addiu  $t9, $zero, 0x1
/* 0058 */ sw     $t6, 0x4C($sp)
/* 005C */ lw     $t8, 0x54($s0)
/* 0060 */ lui    $at, 0x4000
/* 0064 */ mtc1   $at, $f8
/* 0068 */ sb     $t7, 0x5F($t8)
/* 006C */ lw     $t0, 0x54($s0)
/* 0070 */ addiu  $a0, $sp, 0x40
/* 0074 */ addiu  $a1, $s0, 0x24
/* 0078 */ sb     $t9, 0x60($t0)
/* 007C */ lw     $t1, 0x54($s0)
/* 0080 */ sw     $v1, 0x44($t1)
/* 0084 */ lw     $t2, 0x54($s0)
/* 0088 */ sw     $v1, 0x40($t2)
/* 008C */ lw     $v0, 0x54($s0)
/* 0090 */ lh     $t3, 0x58($v0)
/* 0094 */ ori    $t4, $t3, 0x1
/* 0098 */ sh     $t4, 0x58($v0)
/* 009C */ lwc1   $f4, 0x8($a2)
/* 00A0 */ swc1   $f4, 0xC($s0)
/* 00A4 */ lwc1   $f6, 0xC($a2)
/* 00A8 */ add.s  $f10, $f6, $f8
/* 00AC */ swc1   $f10, 0x10($s0)
/* 00B0 */ lwc1   $f16, 0x10($a2)
/* 00B4 */ swc1   $f16, 0x14($s0)
/* 00B8 */ lbu    $t5, 0x18($a2)
/* 00BC */ sll    $t6, $t5, 8
/* 00C0 */ sh     $t6, 0x4($s0)
/* 00C4 */ lbu    $t7, 0x19($a2)
/* 00C8 */ lh     $t1, 0x4($s0)
/* 00CC */ sll    $t8, $t7, 8
/* 00D0 */ sh     $t8, 0x2($s0)
/* 00D4 */ lbu    $t9, 0x1A($a2)
/* 00D8 */ swc1   $f0, 0x24($s0)
/* 00DC */ swc1   $f0, 0x28($s0)
/* 00E0 */ sll    $t0, $t9, 8
/* 00E4 */ sh     $t0, 0x0($s0)
/* 00E8 */ lwc1   $f18, 0x1C($a2)
/* 00EC */ swc1   $f18, 0x2C($s0)
/* 00F0 */ sh     $t1, 0x40($sp)
/* 00F4 */ lh     $t2, 0x2($s0)
/* 00F8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 00FC */ negu   $t3, $t2
/* 0100 */ sh     $t3, 0x42($sp)
/* 0104 */ lh     $t4, 0x0($s0)
/* 0108 */ jalr   $t9
/* 010C */ sh     $t4, 0x44($sp)
/* 0110 */ lui    $at, 0x4000
/* 0114 */ mtc1   $at, $f6
/* 0118 */ lwc1   $f4, 0x10($s0)
/* 011C */ lw     $t5, 0x4C($sp)
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ sub.s  $f8, $f4, $f6
/* 0128 */ swc1   $f8, 0x1B0($t5)
/* 012C */ lwc1   $f0, 0x24($s0)
/* 0130 */ lwc1   $f2, 0x2C($s0)
/* 0134 */ lw     $t9, GOT_sqrtf($gp)
/* 0138 */ mul.s  $f10, $f0, $f0
/* 013C */ nop
/* 0140 */ mul.s  $f16, $f2, $f2
/* 0144 */ jalr   $t9
/* 0148 */ add.s  $f12, $f10, $f16
/* 014C */ lw     $gp, 0x28($sp)
/* 0150 */ swc1   $f0, 0x48($sp)
/* 0154 */ lwc1   $f14, 0x2C($s0)
/* 0158 */ lw     $t9, GOT_arctan2f($gp)
/* 015C */ lwc1   $f12, 0x24($s0)
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ sh     $v0, 0x0($s0)
/* 0170 */ lwc1   $f14, 0x48($sp)
/* 0174 */ lw     $t9, GOT_arctan2f($gp)
/* 0178 */ lwc1   $f12, 0x28($s0)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x28($sp)
/* 0188 */ negu   $t6, $v0
/* 018C */ sh     $t6, 0x2($s0)
/* 0190 */ lw     $t9, GOT_dllLoad($gp)
/* 0194 */ addiu  $a0, $zero, 0x1035
/* 0198 */ addiu  $a1, $zero, 0x1
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ lw     $gp, 0x28($sp)
/* 01A8 */ addiu  $t7, $zero, -0x1
/* 01AC */ lw     $a0, GOT_data($gp)
/* 01B0 */ addiu  $a0, $a0, %lo(data_4)
/* 01B4 */ beqz   $v0, .L1E8
/* 01B8 */ sw     $v0, 0x0($a0)
/* 01BC */ sw     $t7, 0x10($sp)
/* 01C0 */ sw     $zero, 0x14($sp)
/* 01C4 */ lw     $t8, 0x0($v0)
/* 01C8 */ lui    $a3, 0x1
/* 01CC */ ori    $a3, $a3, 0x404
/* 01D0 */ lw     $t9, 0x4($t8)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ addiu  $a1, $zero, 0x1
/* 01DC */ jalr   $t9
/* 01E0 */ or     $a2, $zero, $zero
/* 01E4 */ lw     $gp, 0x28($sp)
.L1E8:
/* 01E8 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 01EC */ addiu  $t0, $zero, -0x1
/* 01F0 */ sw     $t0, 0x10($sp)
/* 01F4 */ lw     $t1, 0x0($t1)
/* 01F8 */ sw     $zero, 0x14($sp)
/* 01FC */ or     $a0, $s0, $zero
/* 0200 */ lw     $t2, 0x0($t1)
/* 0204 */ addiu  $a1, $zero, 0xD5
/* 0208 */ or     $a2, $zero, $zero
/* 020C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0210 */ or     $a3, $zero, $zero
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $a1, 0x4C($sp)
/* 0220 */ lw     $gp, 0x28($sp)
/* 0224 */ addiu  $t3, $zero, 0x3C
/* 0228 */ sw     $t3, 0x1B4($a1)
/* 022C */ lw     $t9, GOT_text($gp)
/* 0230 */ lui    $at, 0x4188
/* 0234 */ mtc1   $at, $f18
/* 0238 */ addiu  $t4, $zero, 0xFF
/* 023C */ addiu  $t5, $zero, 0xFF
/* 0240 */ addiu  $t6, $zero, 0xFF
/* 0244 */ addiu  $t7, $zero, 0xFF
/* 0248 */ addiu  $t9, $t9, %lo(DBFireBall_initTrail)
/* 024C */ sb     $t4, 0x3C($sp)
/* 0250 */ sb     $zero, 0x3E($sp)
/* 0254 */ sb     $zero, 0x3D($sp)
/* 0258 */ sb     $t6, 0x39($sp)
/* 025C */ sb     $t5, 0x38($sp)
/* 0260 */ sb     $zero, 0x3A($sp)
/* 0264 */ sw     $t7, 0x10($sp)
/* 0268 */ sw     $zero, 0x18($sp)
/* 026C */ addiu  $a0, $s0, 0xC
/* 0270 */ addiu  $a2, $sp, 0x3C
/* 0274 */ addiu  $a3, $sp, 0x38
/* 0278 */ jalr   $t9
/* 027C */ swc1   $f18, 0x14($sp)
/* 0280 */ lw     $gp, 0x28($sp)
/* 0284 */ lw     $ra, 0x2C($sp)
/* 0288 */ lw     $s0, 0x24($sp)
/* 028C */ addiu  $sp, $sp, 0x50
/* 0290 */ jr     $ra
/* 0294 */ nop

# export 1
glabel DBFireBall_control
/* 0298 */ lui    $gp, 0x0
/* 029C */ ori    $gp, $gp, 0x0
/* 02A0 */ nop
/* 02A4 */ addiu  $sp, $sp, -0x70
/* 02A8 */ sw     $s0, 0x30($sp)
/* 02AC */ or     $s0, $a0, $zero
/* 02B0 */ sw     $ra, 0x3C($sp)
/* 02B4 */ sw     $gp, 0x38($sp)
/* 02B8 */ sw     $s1, 0x34($sp)
/* 02BC */ lw     $t7, GOT_data($gp)
/* 02C0 */ lw     $s1, 0xB8($s0)
/* 02C4 */ addiu  $t6, $sp, 0x5C
/* 02C8 */ addiu  $t7, $t7, %lo(data_C8)
/* 02CC */ lw     $at, 0x0($t7)
/* 02D0 */ lw     $t0, 0x4($t7)
/* 02D4 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 02D8 */ sw     $at, 0x0($t6)
/* 02DC */ sw     $t0, 0x4($t6)
/* 02E0 */ lw     $t0, 0xC($t7)
/* 02E4 */ lw     $at, 0x8($t7)
/* 02E8 */ addiu  $t1, $zero, -0x1
/* 02EC */ sw     $t0, 0xC($t6)
/* 02F0 */ sw     $at, 0x8($t6)
/* 02F4 */ lw     $t2, 0x0($t2)
/* 02F8 */ sw     $zero, 0x14($sp)
/* 02FC */ sw     $t1, 0x10($sp)
/* 0300 */ lw     $t3, 0x0($t2)
/* 0304 */ or     $a0, $s0, $zero
/* 0308 */ addiu  $a1, $zero, 0x3B9
/* 030C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0310 */ or     $a2, $zero, $zero
/* 0314 */ or     $a3, $zero, $zero
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lwc1   $f4, 0xC($s0)
/* 0324 */ lui    $at, 0x40A0
/* 0328 */ mtc1   $at, $f8
/* 032C */ swc1   $f4, 0x4C($sp)
/* 0330 */ lwc1   $f6, 0x10($s0)
/* 0334 */ addiu  $at, $zero, 0x3C
/* 0338 */ lw     $gp, 0x38($sp)
/* 033C */ sub.s  $f10, $f6, $f8
/* 0340 */ swc1   $f10, 0x50($sp)
/* 0344 */ lwc1   $f16, 0x14($s0)
/* 0348 */ swc1   $f16, 0x54($sp)
/* 034C */ lw     $v1, 0x1B4($s1)
/* 0350 */ bne    $v1, $at, .L514
/* 0354 */ nop
/* 0358 */ lw     $at, GOT_ro($gp)
/* 035C */ lwc1   $f18, 0x28($s0)
/* 0360 */ or     $a0, $s0, $zero
/* 0364 */ lwc1   $f4, %lo(ro_0)($at)
/* 0368 */ lw     $a1, 0x24($s0)
/* 036C */ lw     $a3, 0x2C($s0)
/* 0370 */ add.s  $f6, $f18, $f4
/* 0374 */ swc1   $f6, 0x28($s0)
/* 0378 */ lw     $t9, GOT_objMove($gp)
/* 037C */ lw     $a2, 0x28($s0)
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lwc1   $f0, 0x24($s0)
/* 038C */ lwc1   $f2, 0x2C($s0)
/* 0390 */ lw     $gp, 0x38($sp)
/* 0394 */ mul.s  $f8, $f0, $f0
/* 0398 */ lw     $t9, GOT_sqrtf($gp)
/* 039C */ mul.s  $f10, $f2, $f2
/* 03A0 */ jalr   $t9
/* 03A4 */ add.s  $f12, $f8, $f10
/* 03A8 */ lw     $gp, 0x38($sp)
/* 03AC */ swc1   $f0, 0x58($sp)
/* 03B0 */ lwc1   $f14, 0x2C($s0)
/* 03B4 */ lw     $t9, GOT_arctan2f($gp)
/* 03B8 */ lwc1   $f12, 0x24($s0)
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $gp, 0x38($sp)
/* 03C8 */ sh     $v0, 0x0($s0)
/* 03CC */ lwc1   $f14, 0x58($sp)
/* 03D0 */ lw     $t9, GOT_arctan2f($gp)
/* 03D4 */ lwc1   $f12, 0x28($s0)
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $gp, 0x38($sp)
/* 03E4 */ negu   $t4, $v0
/* 03E8 */ sh     $t4, 0x2($s0)
/* 03EC */ sh     $zero, 0x4($s0)
/* 03F0 */ lw     $t9, GOT_hitLinesMove($gp)
/* 03F4 */ addiu  $t5, $zero, 0x8
/* 03F8 */ addiu  $t8, $zero, -0x1
/* 03FC */ addiu  $t6, $zero, 0xFF
/* 0400 */ sw     $t6, 0x20($sp)
/* 0404 */ sw     $t8, 0x1C($sp)
/* 0408 */ sw     $t5, 0x18($sp)
/* 040C */ sw     $zero, 0x24($sp)
/* 0410 */ sw     $s0, 0x14($sp)
/* 0414 */ sw     $zero, 0x10($sp)
/* 0418 */ addiu  $a0, $s0, 0x80
/* 041C */ addiu  $a1, $s0, 0xC
/* 0420 */ lui    $a2, 0x40C0
/* 0424 */ jalr   $t9
/* 0428 */ addiu  $a3, $zero, 0x1
/* 042C */ bnez   $v0, .L464
/* 0430 */ lw     $gp, 0x38($sp)
/* 0434 */ lui    $at, 0xC4AF
/* 0438 */ mtc1   $at, $f16
/* 043C */ lwc1   $f0, 0x10($s0)
/* 0440 */ c.lt.s $f16, $f0
/* 0444 */ nop
/* 0448 */ bc1t   .L464
/* 044C */ nop
/* 0450 */ lwc1   $f18, 0x1B0($s1)
/* 0454 */ c.lt.s $f0, $f18
/* 0458 */ nop
/* 045C */ bc1f   .L53C
/* 0460 */ nop
.L464:
/* 0464 */ lw     $t9, GOT_dllLoad($gp)
/* 0468 */ addiu  $a0, $zero, 0x1002
/* 046C */ addiu  $a1, $zero, 0x1
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ lw     $gp, 0x38($sp)
/* 047C */ addiu  $t7, $zero, -0x1
/* 0480 */ sw     $t7, 0x10($sp)
/* 0484 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0488 */ lw     $at, GOT_data($gp)
/* 048C */ sw     $zero, 0x14($sp)
/* 0490 */ lw     $t0, 0x0($t0)
/* 0494 */ sw     $v0, %lo(data_0)($at)
/* 0498 */ or     $a0, $s0, $zero
/* 049C */ lw     $t1, 0x0($t0)
/* 04A0 */ addiu  $a1, $zero, 0xD1
/* 04A4 */ or     $a2, $zero, $zero
/* 04A8 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 04AC */ or     $a3, $zero, $zero
/* 04B0 */ jalr   $t9
/* 04B4 */ nop
/* 04B8 */ lw     $gp, 0x38($sp)
/* 04BC */ addiu  $t2, $zero, -0x1
/* 04C0 */ lw     $v1, GOT_data($gp)
/* 04C4 */ lw     $v1, %lo(data_0)($v1)
/* 04C8 */ beqz   $v1, .L4FC
/* 04CC */ nop
/* 04D0 */ sw     $t2, 0x10($sp)
/* 04D4 */ sw     $zero, 0x14($sp)
/* 04D8 */ lw     $t3, 0x0($v1)
/* 04DC */ lui    $a3, 0x20
/* 04E0 */ ori    $a3, $a3, 0x404
/* 04E4 */ lw     $t9, 0x4($t3)
/* 04E8 */ or     $a0, $s0, $zero
/* 04EC */ or     $a1, $zero, $zero
/* 04F0 */ jalr   $t9
/* 04F4 */ or     $a2, $zero, $zero
/* 04F8 */ lw     $gp, 0x38($sp)
.L4FC:
/* 04FC */ lw     $t5, GOT_D_8008C950($gp)
/* 0500 */ lw     $t4, 0x1B4($s1)
/* 0504 */ lbu    $t5, 0x0($t5)
/* 0508 */ subu   $t8, $t4, $t5
/* 050C */ b      .L53C
/* 0510 */ sw     $t8, 0x1B4($s1)
.L514:
/* 0514 */ lw     $t6, GOT_D_8008C950($gp)
/* 0518 */ lbu    $t6, 0x0($t6)
/* 051C */ subu   $t7, $v1, $t6
/* 0520 */ bgez   $t7, .L53C
/* 0524 */ sw     $t7, 0x1B4($s1)
/* 0528 */ lw     $t9, GOT_objFreeObject($gp)
/* 052C */ or     $a0, $s0, $zero
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lw     $gp, 0x38($sp)
.L53C:
/* 053C */ lw     $t9, GOT_text($gp)
/* 0540 */ or     $a0, $s1, $zero
/* 0544 */ addiu  $a1, $sp, 0x4C
/* 0548 */ addiu  $t9, $t9, %lo(DBFireBall_updateTrail)
/* 054C */ jalr   $t9
/* 0550 */ addiu  $a2, $zero, 0x14
/* 0554 */ lw     $gp, 0x38($sp)
/* 0558 */ lw     $ra, 0x3C($sp)
/* 055C */ lw     $s0, 0x30($sp)
/* 0560 */ lw     $s1, 0x34($sp)
/* 0564 */ jr     $ra
/* 0568 */ addiu  $sp, $sp, 0x70

# export 2
glabel DBFireBall_update
/* 056C */ sw     $a0, 0x0($sp)
/* 0570 */ jr     $ra
/* 0574 */ nop

# export 3
glabel DBFireBall_print
/* 0578 */ lui    $gp, 0x0
/* 057C */ ori    $gp, $gp, 0x0
/* 0580 */ nop
/* 0584 */ addiu  $sp, $sp, -0x30
/* 0588 */ sw     $ra, 0x24($sp)
/* 058C */ sw     $gp, 0x20($sp)
/* 0590 */ sw     $a1, 0x34($sp)
/* 0594 */ sw     $a2, 0x38($sp)
/* 0598 */ lb     $t7, 0x47($sp)
/* 059C */ lw     $t6, 0xB8($a0)
/* 05A0 */ lw     $a1, 0x34($sp)
/* 05A4 */ beqz   $t7, .L5D0
/* 05A8 */ sw     $t6, 0x2C($sp)
/* 05AC */ lw     $t9, GOT_objDrawModel($gp)
/* 05B0 */ lui    $at, 0x3F80
/* 05B4 */ mtc1   $at, $f4
/* 05B8 */ lw     $t8, 0x40($sp)
/* 05BC */ lw     $a2, 0x38($sp)
/* 05C0 */ swc1   $f4, 0x14($sp)
/* 05C4 */ jalr   $t9
/* 05C8 */ sw     $t8, 0x10($sp)
/* 05CC */ lw     $gp, 0x20($sp)
.L5D0:
/* 05D0 */ lw     $t9, GOT_text($gp)
/* 05D4 */ lw     $a0, 0x34($sp)
/* 05D8 */ lw     $a1, 0x38($sp)
/* 05DC */ addiu  $t9, $t9, %lo(DBFireBall_drawTrail)
/* 05E0 */ jalr   $t9
/* 05E4 */ lw     $a2, 0x2C($sp)
/* 05E8 */ lw     $gp, 0x20($sp)
/* 05EC */ lw     $ra, 0x24($sp)
/* 05F0 */ addiu  $sp, $sp, 0x30
/* 05F4 */ jr     $ra
/* 05F8 */ nop

# export 4
glabel DBFireBall_free
/* 05FC */ lui    $gp, 0x0
/* 0600 */ ori    $gp, $gp, 0x0
/* 0604 */ nop
/* 0608 */ addiu  $sp, $sp, -0x20
/* 060C */ sw     $ra, 0x1C($sp)
/* 0610 */ sw     $gp, 0x18($sp)
/* 0614 */ sw     $a0, 0x20($sp)
/* 0618 */ sw     $a1, 0x24($sp)
/* 061C */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0620 */ lw     $a0, 0x20($sp)
/* 0624 */ lw     $t6, 0x0($t6)
/* 0628 */ lw     $t7, 0x0($t6)
/* 062C */ lw     $t9, 0x18($t7)  # gDLL_modgfx[5]
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ lw     $gp, 0x18($sp)
/* 063C */ lw     $a0, 0x20($sp)
/* 0640 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 0644 */ lw     $t8, 0x0($t8)
/* 0648 */ lw     $t0, 0x0($t8)
/* 064C */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lw     $gp, 0x18($sp)
/* 065C */ lw     $t9, GOT_dllFree($gp)
/* 0660 */ lw     $a0, GOT_data($gp)
/* 0664 */ jalr   $t9
/* 0668 */ lw     $a0, %lo(data_0)($a0)
/* 066C */ lw     $gp, 0x18($sp)
/* 0670 */ lw     $ra, 0x1C($sp)
/* 0674 */ addiu  $sp, $sp, 0x20
/* 0678 */ jr     $ra
/* 067C */ nop

# export 5
glabel DBFireBall_getModelFlags
/* 0680 */ sw     $a0, 0x0($sp)
/* 0684 */ or     $v0, $zero, $zero
/* 0688 */ jr     $ra
/* 068C */ nop

# export 6
glabel DBFireBall_getStateSize
/* 0690 */ sw     $a0, 0x0($sp)
/* 0694 */ sw     $a1, 0x4($sp)
/* 0698 */ addiu  $v0, $zero, 0x1B8
/* 069C */ jr     $ra
/* 06A0 */ nop

# sets the colours and the first point of the trail
glabel DBFireBall_initTrail
/* 06A4 */ lui    $gp, 0x0
/* 06A8 */ ori    $gp, $gp, 0x0
/* 06AC */ nop
/* 06B0 */ addiu  $sp, $sp, -0x38
/* 06B4 */ sw     $s0, 0x24($sp)
/* 06B8 */ or     $s0, $a1, $zero
/* 06BC */ sw     $ra, 0x2C($sp)
/* 06C0 */ sw     $gp, 0x28($sp)
/* 06C4 */ sw     $a0, 0x38($sp)
/* 06C8 */ lw     $t9, GOT_text($gp)
/* 06CC */ lui    $at, 0x4188
/* 06D0 */ mtc1   $at, $f4
/* 06D4 */ addiu  $a1, $s0, 0x120
/* 06D8 */ addiu  $t6, $zero, 0xFF
/* 06DC */ addiu  $v0, $s0, 0x140
/* 06E0 */ addiu  $t9, $t9, %lo(DBFireBall_setTrailColours)
/* 06E4 */ sw     $v0, 0x18($sp)
/* 06E8 */ sw     $v0, 0x30($sp)
/* 06EC */ sw     $t6, 0x10($sp)
/* 06F0 */ sw     $a1, 0x34($sp)
/* 06F4 */ or     $a0, $s0, $zero
/* 06F8 */ jalr   $t9
/* 06FC */ swc1   $f4, 0x14($sp)
/* 0700 */ lw     $gp, 0x28($sp)
/* 0704 */ lw     $v0, 0x30($sp)
/* 0708 */ or     $a0, $zero, $zero
/* 070C */ lw     $t9, GOT_text($gp)
/* 0710 */ or     $a1, $s0, $zero
/* 0714 */ lw     $a2, 0x38($sp)
/* 0718 */ addiu  $t9, $t9, %lo(DBFireBall_addTrailPoint)
/* 071C */ lw     $a3, 0x34($sp)
/* 0720 */ jalr   $t9
/* 0724 */ sw     $v0, 0x10($sp)
/* 0728 */ lw     $gp, 0x28($sp)
/* 072C */ sw     $zero, 0x1A8($s0)
/* 0730 */ sw     $zero, 0x1A4($s0)
/* 0734 */ lw     $ra, 0x2C($sp)
/* 0738 */ lw     $s0, 0x24($sp)
/* 073C */ addiu  $sp, $sp, 0x38
/* 0740 */ jr     $ra
/* 0744 */ nop

# adds a point every n frames, up to seven, else blends between the points
glabel DBFireBall_updateTrail
/* 0748 */ lui    $gp, 0x0
/* 074C */ ori    $gp, $gp, 0x0
/* 0750 */ nop
/* 0754 */ addiu  $sp, $sp, -0x30
/* 0758 */ sw     $s2, 0x24($sp)
/* 075C */ sw     $s0, 0x1C($sp)
/* 0760 */ or     $s0, $a0, $zero
/* 0764 */ or     $s2, $a1, $zero
/* 0768 */ sw     $ra, 0x2C($sp)
/* 076C */ sw     $gp, 0x28($sp)
/* 0770 */ sw     $s1, 0x20($sp)
/* 0774 */ sw     $a2, 0x38($sp)
/* 0778 */ lw     $t6, 0x38($sp)
/* 077C */ lw     $v0, 0x1A8($s0)
/* 0780 */ lw     $t8, GOT_D_8008C950($gp)
/* 0784 */ or     $a1, $s0, $zero
/* 0788 */ div    $zero, $v0, $t6
/* 078C */ lbu    $t8, 0x0($t8)
/* 0790 */ mflo   $t7
/* 0794 */ or     $a2, $s2, $zero
/* 0798 */ addu   $t9, $v0, $t8
/* 079C */ div    $zero, $t9, $t6
/* 07A0 */ bnez   $t6, .L7AC
/* 07A4 */ nop
/* 07A8 */ break  7
.L7AC:
/* 07AC */ addiu  $at, $zero, -0x1
/* 07B0 */ bne    $t6, $at, .L7C4
/* 07B4 */ lui    $at, 0x8000
/* 07B8 */ bne    $v0, $at, .L7C4
/* 07BC */ nop
/* 07C0 */ break  6
.L7C4:
/* 07C4 */ mflo   $t0
/* 07C8 */ bnez   $t6, .L7D4
/* 07CC */ nop
/* 07D0 */ break  7
.L7D4:
/* 07D4 */ addiu  $at, $zero, -0x1
/* 07D8 */ bne    $t6, $at, .L7EC
/* 07DC */ lui    $at, 0x8000
/* 07E0 */ bne    $t9, $at, .L7EC
/* 07E4 */ nop
/* 07E8 */ break  6
.L7EC:
/* 07EC */ slt    $at, $t7, $t0
/* 07F0 */ beql   $at, $zero, .L83C
/* 07F4 */ lw     $s1, 0x1A4($s0)
/* 07F8 */ lw     $s1, 0x1A4($s0)
/* 07FC */ addiu  $a3, $s0, 0x120
/* 0800 */ slti   $at, $s1, 0x7
/* 0804 */ beqz   $at, .L814
/* 0808 */ addiu  $t1, $s1, 0x1
/* 080C */ sw     $t1, 0x1A4($s0)
/* 0810 */ or     $s1, $t1, $zero
.L814:
/* 0814 */ lw     $t9, GOT_text($gp)
/* 0818 */ addiu  $t2, $s0, 0x140
/* 081C */ sw     $t2, 0x10($sp)
/* 0820 */ addiu  $t9, $t9, %lo(DBFireBall_addTrailPoint)
/* 0824 */ jalr   $t9
/* 0828 */ or     $a0, $s1, $zero
/* 082C */ lw     $gp, 0x28($sp)
/* 0830 */ b      .L94C
/* 0834 */ lw     $v0, 0x1A8($s0)
/* 0838 */ lw     $s1, 0x1A4($s0)
.L83C:
/* 083C */ beql   $s1, $zero, .L8DC
/* 0840 */ slti   $at, $s1, 0x7
/* 0844 */ addiu  $v0, $zero, 0xC
/* 0848 */ multu  $s1, $v0
/* 084C */ lwc1   $f4, 0x0($s2)
/* 0850 */ lui    $at, 0x3F00
/* 0854 */ mtc1   $at, $f16
/* 0858 */ or     $a1, $s2, $zero
/* 085C */ mflo   $t3
/* 0860 */ addu   $t4, $s0, $t3
/* 0864 */ swc1   $f4, 0x140($t4)
/* 0868 */ lw     $t5, 0x1A4($s0)
/* 086C */ lwc1   $f6, 0x4($s2)
/* 0870 */ multu  $t5, $v0
/* 0874 */ mflo   $t8
/* 0878 */ addu   $t9, $s0, $t8
/* 087C */ swc1   $f6, 0x144($t9)
/* 0880 */ lw     $t6, 0x1A4($s0)
/* 0884 */ lwc1   $f8, 0x8($s2)
/* 0888 */ lw     $t9, GOT_text($gp)
/* 088C */ multu  $t6, $v0
/* 0890 */ addiu  $t9, $t9, %lo(DBFireBall_setTrailPair)
/* 0894 */ mflo   $t7
/* 0898 */ addu   $t0, $s0, $t7
/* 089C */ swc1   $f8, 0x148($t0)
/* 08A0 */ lw     $s1, 0x1A4($s0)
/* 08A4 */ sll    $t3, $s1, 2
/* 08A8 */ addu   $t4, $s0, $t3
/* 08AC */ lwc1   $f10, 0x120($t4)
/* 08B0 */ or     $t1, $s1, $zero
/* 08B4 */ sll    $t2, $t1, 5
/* 08B8 */ mul.s  $f18, $f10, $f16
/* 08BC */ addu   $a0, $s0, $t2
/* 08C0 */ mfc1   $a2, $f18
/* 08C4 */ jalr   $t9
/* 08C8 */ nop
/* 08CC */ lw     $gp, 0x28($sp)
/* 08D0 */ lw     $v0, 0x1A8($s0)
/* 08D4 */ lw     $s1, 0x1A4($s0)
/* 08D8 */ slti   $at, $s1, 0x7
.L8DC:
/* 08DC */ bnez   $at, .L94C
/* 08E0 */ or     $a0, $s0, $zero
/* 08E4 */ lw     $t5, 0x38($sp)
/* 08E8 */ lw     $t9, GOT_text($gp)
/* 08EC */ addiu  $a1, $s0, 0x120
/* 08F0 */ div    $zero, $v0, $t5
/* 08F4 */ mfhi   $t8
/* 08F8 */ mtc1   $t8, $f4
/* 08FC */ mtc1   $t5, $f8
/* 0900 */ addiu  $t9, $t9, %lo(DBFireBall_blendTrail)
/* 0904 */ cvt.s.w $f6, $f4
/* 0908 */ addiu  $a2, $s0, 0x140
/* 090C */ bnez   $t5, .L918
/* 0910 */ nop
/* 0914 */ break  7
.L918:
/* 0918 */ addiu  $at, $zero, -0x1
/* 091C */ bne    $t5, $at, .L930
/* 0920 */ lui    $at, 0x8000
/* 0924 */ bne    $v0, $at, .L930
/* 0928 */ nop
/* 092C */ break  6
.L930:
/* 0930 */ cvt.s.w $f10, $f8
/* 0934 */ div.s  $f16, $f6, $f10
/* 0938 */ mfc1   $a3, $f16
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ lw     $gp, 0x28($sp)
/* 0948 */ lw     $v0, 0x1A8($s0)
.L94C:
/* 094C */ lw     $t9, GOT_D_8008C950($gp)
/* 0950 */ lbu    $t9, 0x0($t9)
/* 0954 */ addu   $t6, $v0, $t9
/* 0958 */ sw     $t6, 0x1A8($s0)
/* 095C */ lw     $ra, 0x2C($sp)
/* 0960 */ lw     $s0, 0x1C($sp)
/* 0964 */ lw     $s1, 0x20($sp)
/* 0968 */ lw     $s2, 0x24($sp)
/* 096C */ jr     $ra
/* 0970 */ addiu  $sp, $sp, 0x30

# calls the drawing with the texture and the number of points
glabel DBFireBall_drawTrail
/* 0974 */ lui    $gp, 0x0
/* 0978 */ ori    $gp, $gp, 0x0
/* 097C */ nop
/* 0980 */ addiu  $sp, $sp, -0x28
/* 0984 */ sw     $ra, 0x24($sp)
/* 0988 */ sw     $gp, 0x20($sp)
/* 098C */ lw     $t9, GOT_text($gp)
/* 0990 */ lw     $a3, GOT_data($gp)
/* 0994 */ lw     $t6, 0x1A4($a2)
/* 0998 */ addiu  $t9, $t9, %lo(DBFireBall_drawRibbon)
/* 099C */ addiu  $a3, $a3, %lo(data_8)
/* 09A0 */ jalr   $t9
/* 09A4 */ sw     $t6, 0x10($sp)
/* 09A8 */ lw     $gp, 0x20($sp)
/* 09AC */ lw     $ra, 0x24($sp)
/* 09B0 */ addiu  $sp, $sp, 0x28
/* 09B4 */ jr     $ra
/* 09B8 */ nop

# adds a point; with seven the oldest is dropped; writes the vertices again
glabel DBFireBall_addTrailPoint
/* 09BC */ lui    $gp, 0x0
/* 09C0 */ ori    $gp, $gp, 0x0
/* 09C4 */ nop
/* 09C8 */ addiu  $sp, $sp, -0x40
/* 09CC */ sw     $s5, 0x34($sp)
/* 09D0 */ sw     $s4, 0x30($sp)
/* 09D4 */ or     $s4, $a0, $zero
/* 09D8 */ or     $s5, $a1, $zero
/* 09DC */ sw     $ra, 0x3C($sp)
/* 09E0 */ sw     $gp, 0x38($sp)
/* 09E4 */ sw     $s3, 0x2C($sp)
/* 09E8 */ sw     $s2, 0x28($sp)
/* 09EC */ sw     $s1, 0x24($sp)
/* 09F0 */ sw     $s0, 0x20($sp)
/* 09F4 */ sdc1   $f20, 0x18($sp)
/* 09F8 */ slti   $at, $s4, 0x7
/* 09FC */ bnez   $at, .LACC
/* 0A00 */ lw     $v1, 0x50($sp)
/* 0A04 */ lw     $v1, 0x50($sp)
/* 0A08 */ addiu  $s3, $zero, 0x2
/* 0A0C */ sll    $t6, $s3, 2
/* 0A10 */ lwc1   $f4, 0xC($v1)
/* 0A14 */ lwc1   $f6, 0x10($v1)
/* 0A18 */ lwc1   $f8, 0x14($v1)
/* 0A1C */ lwc1   $f10, 0x18($v1)
/* 0A20 */ lwc1   $f16, 0x1C($v1)
/* 0A24 */ lwc1   $f18, 0x20($v1)
/* 0A28 */ subu   $t6, $t6, $s3
/* 0A2C */ sll    $t6, $t6, 2
/* 0A30 */ addu   $s0, $v1, $t6
/* 0A34 */ swc1   $f4, 0x0($v1)
/* 0A38 */ swc1   $f6, 0x4($v1)
/* 0A3C */ swc1   $f8, 0x8($v1)
/* 0A40 */ swc1   $f10, 0xC($v1)
/* 0A44 */ swc1   $f16, 0x10($v1)
/* 0A48 */ swc1   $f18, 0x14($v1)
/* 0A4C */ lwc1   $f18, 0x20($s0)
/* 0A50 */ lwc1   $f16, 0x1C($s0)
/* 0A54 */ lwc1   $f10, 0x18($s0)
/* 0A58 */ lwc1   $f8, 0x14($s0)
/* 0A5C */ lwc1   $f6, 0x10($s0)
/* 0A60 */ lwc1   $f4, 0xC($s0)
/* 0A64 */ swc1   $f18, 0x14($s0)
/* 0A68 */ swc1   $f16, 0x10($s0)
/* 0A6C */ swc1   $f10, 0xC($s0)
/* 0A70 */ swc1   $f8, 0x8($s0)
/* 0A74 */ swc1   $f6, 0x4($s0)
/* 0A78 */ swc1   $f4, 0x0($s0)
/* 0A7C */ lwc1   $f4, 0x24($s0)
/* 0A80 */ lwc1   $f6, 0x28($s0)
/* 0A84 */ lwc1   $f8, 0x2C($s0)
/* 0A88 */ lwc1   $f10, 0x30($s0)
/* 0A8C */ lwc1   $f16, 0x34($s0)
/* 0A90 */ lwc1   $f18, 0x38($s0)
/* 0A94 */ swc1   $f4, 0x18($s0)
/* 0A98 */ swc1   $f6, 0x1C($s0)
/* 0A9C */ swc1   $f8, 0x20($s0)
/* 0AA0 */ swc1   $f10, 0x24($s0)
/* 0AA4 */ swc1   $f16, 0x28($s0)
/* 0AA8 */ swc1   $f18, 0x2C($s0)
/* 0AAC */ lwc1   $f4, 0x0($a2)
/* 0AB0 */ addiu  $s4, $zero, 0x6
/* 0AB4 */ swc1   $f4, 0x48($v1)
/* 0AB8 */ lwc1   $f6, 0x4($a2)
/* 0ABC */ swc1   $f6, 0x4C($v1)
/* 0AC0 */ lwc1   $f8, 0x8($a2)
/* 0AC4 */ b      .LAF4
/* 0AC8 */ swc1   $f8, 0x50($v1)
.LACC:
/* 0ACC */ sll    $t7, $s4, 2
/* 0AD0 */ lwc1   $f10, 0x0($a2)
/* 0AD4 */ subu   $t7, $t7, $s4
/* 0AD8 */ sll    $t7, $t7, 2
/* 0ADC */ addu   $v0, $v1, $t7
/* 0AE0 */ swc1   $f10, 0x0($v0)
/* 0AE4 */ lwc1   $f16, 0x4($a2)
/* 0AE8 */ swc1   $f16, 0x4($v0)
/* 0AEC */ lwc1   $f18, 0x8($a2)
/* 0AF0 */ swc1   $f18, 0x8($v0)
.LAF4:
/* 0AF4 */ addiu  $s4, $s4, 0x1
/* 0AF8 */ blez   $s4, .LB54
/* 0AFC */ or     $s3, $zero, $zero
/* 0B00 */ lui    $at, 0x3F00
/* 0B04 */ mtc1   $at, $f20
/* 0B08 */ or     $s0, $v1, $zero
/* 0B0C */ or     $s1, $zero, $zero
/* 0B10 */ or     $s2, $a3, $zero
.LB14:
/* 0B14 */ lwc1   $f4, 0x0($s2)
/* 0B18 */ lw     $t9, GOT_text($gp)
/* 0B1C */ sll    $t8, $s1, 4
/* 0B20 */ mul.s  $f6, $f4, $f20
/* 0B24 */ addiu  $t9, $t9, %lo(DBFireBall_setTrailPair)
/* 0B28 */ addu   $a0, $t8, $s5
/* 0B2C */ or     $a1, $s0, $zero
/* 0B30 */ mfc1   $a2, $f6
/* 0B34 */ jalr   $t9
/* 0B38 */ nop
/* 0B3C */ addiu  $s3, $s3, 0x1
/* 0B40 */ addiu  $s0, $s0, 0xC
/* 0B44 */ addiu  $s1, $s1, 0x2
/* 0B48 */ addiu  $s2, $s2, 0x4
/* 0B4C */ bne    $s3, $s4, .LB14
/* 0B50 */ lw     $gp, 0x38($sp)
.LB54:
/* 0B54 */ lw     $ra, 0x3C($sp)
/* 0B58 */ ldc1   $f20, 0x18($sp)
/* 0B5C */ lw     $s0, 0x20($sp)
/* 0B60 */ lw     $s1, 0x24($sp)
/* 0B64 */ lw     $s2, 0x28($sp)
/* 0B68 */ lw     $s3, 0x2C($sp)
/* 0B6C */ lw     $s4, 0x30($sp)
/* 0B70 */ lw     $s5, 0x34($sp)
/* 0B74 */ jr     $ra
/* 0B78 */ addiu  $sp, $sp, 0x40

# vertices between the points by a part of 0-1
glabel DBFireBall_blendTrail
/* 0B7C */ lui    $gp, 0x0
/* 0B80 */ ori    $gp, $gp, 0x0
/* 0B84 */ nop
/* 0B88 */ addiu  $sp, $sp, -0x8
/* 0B8C */ mtc1   $a3, $f12
/* 0B90 */ or     $a3, $a0, $zero
/* 0B94 */ sw     $s0, 0x4($sp)
/* 0B98 */ sw     $a0, 0x8($sp)
/* 0B9C */ lui    $at, 0x3F00
/* 0BA0 */ mtc1   $at, $f2
/* 0BA4 */ lui    $at, 0x3F80
/* 0BA8 */ mtc1   $at, $f4
/* 0BAC */ lwc1   $f6, 0x0($a2)
/* 0BB0 */ lwc1   $f10, 0xC($a2)
/* 0BB4 */ sub.s  $f0, $f4, $f12
/* 0BB8 */ lw     $t5, GOT_D_80092A70($gp)
/* 0BBC */ lw     $s0, GOT_D_80092A74($gp)
/* 0BC0 */ addiu  $v1, $a2, 0xC
/* 0BC4 */ mul.s  $f8, $f6, $f0
/* 0BC8 */ lwc1   $f4, 0x0($t5)
/* 0BCC */ addiu  $a0, $zero, 0x2
/* 0BD0 */ mul.s  $f16, $f10, $f12
/* 0BD4 */ addiu  $t0, $a1, 0x4
/* 0BD8 */ addiu  $t1, $zero, 0x4
/* 0BDC */ add.s  $f18, $f8, $f16
/* 0BE0 */ sub.s  $f6, $f18, $f4
/* 0BE4 */ trunc.w.s $f10, $f6
/* 0BE8 */ mfc1   $t7, $f10
/* 0BEC */ nop
/* 0BF0 */ sh     $t7, 0x0($a3)
/* 0BF4 */ lwc1   $f8, 0x10($a2)
/* 0BF8 */ lwc1   $f18, 0x4($a2)
/* 0BFC */ lwc1   $f10, 0x0($a1)
/* 0C00 */ mul.s  $f16, $f8, $f12
/* 0C04 */ lh     $t8, 0x0($a3)
/* 0C08 */ mul.s  $f4, $f18, $f0
/* 0C0C */ add.s  $f6, $f16, $f4
/* 0C10 */ mul.s  $f8, $f10, $f2
/* 0C14 */ sub.s  $f18, $f6, $f8
/* 0C18 */ trunc.w.s $f16, $f18
/* 0C1C */ mfc1   $t9, $f16
/* 0C20 */ nop
/* 0C24 */ sh     $t9, 0x2($a3)
/* 0C28 */ lwc1   $f4, 0x8($a2)
/* 0C2C */ lwc1   $f6, 0x14($a2)
/* 0C30 */ lwc1   $f16, 0x0($s0)
/* 0C34 */ mul.s  $f10, $f4, $f0
/* 0C38 */ lh     $t9, 0x2($a3)
/* 0C3C */ sh     $t8, 0x10($a3)
/* 0C40 */ mul.s  $f8, $f6, $f12
/* 0C44 */ addiu  $a2, $zero, 0xC
/* 0C48 */ add.s  $f18, $f10, $f8
/* 0C4C */ mtc1   $t9, $f8
/* 0C50 */ sub.s  $f4, $f18, $f16
/* 0C54 */ cvt.s.w $f18, $f8
/* 0C58 */ trunc.w.s $f6, $f4
/* 0C5C */ mfc1   $t7, $f6
/* 0C60 */ nop
/* 0C64 */ sh     $t7, 0x4($a3)
/* 0C68 */ lwc1   $f10, 0x0($a1)
/* 0C6C */ lh     $t8, 0x4($a3)
/* 0C70 */ add.s  $f16, $f10, $f18
/* 0C74 */ sh     $t8, 0x14($a3)
/* 0C78 */ trunc.w.s $f4, $f16
/* 0C7C */ mfc1   $t7, $f4
/* 0C80 */ nop
/* 0C84 */ sh     $t7, 0x12($a3)
/* 0C88 */ lwc1   $f8, 0x0($v1)
/* 0C8C */ lwc1   $f14, 0xC($v1)
/* 0C90 */ addiu  $a2, $a2, -0x4
/* 0C94 */ mul.s  $f18, $f8, $f0
/* 0C98 */ nop
/* 0C9C */ mul.s  $f16, $f14, $f12
/* 0CA0 */ beq    $t1, $a2, .LE50
/* 0CA4 */ nop
.LCA8:
/* 0CA8 */ add.s  $f14, $f18, $f16
/* 0CAC */ lwc1   $f10, 0x0($t5)
/* 0CB0 */ sll    $t9, $a0, 4
/* 0CB4 */ addu   $v0, $t9, $a3
/* 0CB8 */ sub.s  $f10, $f14, $f10
/* 0CBC */ addiu  $v1, $v1, 0x18
/* 0CC0 */ addiu  $a0, $a0, 0x4
/* 0CC4 */ addiu  $t0, $t0, 0x8
/* 0CC8 */ trunc.w.s $f10, $f10
/* 0CCC */ mfc1   $t7, $f10
/* 0CD0 */ nop
/* 0CD4 */ sh     $t7, 0x0($v0)
/* 0CD8 */ lwc1   $f10, -0x8($v1)
/* 0CDC */ lwc1   $f14, -0x14($v1)
/* 0CE0 */ lwc1   $f8, -0x8($t0)
/* 0CE4 */ mul.s  $f10, $f10, $f12
/* 0CE8 */ lh     $t8, 0x0($v0)
/* 0CEC */ mul.s  $f14, $f14, $f0
/* 0CF0 */ add.s  $f14, $f10, $f14
/* 0CF4 */ mul.s  $f8, $f8, $f2
/* 0CF8 */ sub.s  $f8, $f14, $f8
/* 0CFC */ trunc.w.s $f8, $f8
/* 0D00 */ mfc1   $t9, $f8
/* 0D04 */ nop
/* 0D08 */ sh     $t9, 0x2($v0)
/* 0D0C */ lwc1   $f8, -0x10($v1)
/* 0D10 */ lwc1   $f14, -0x4($v1)
/* 0D14 */ lwc1   $f10, 0x0($s0)
/* 0D18 */ mul.s  $f8, $f8, $f0
/* 0D1C */ lh     $t9, 0x2($v0)
/* 0D20 */ sh     $t8, 0x10($v0)
/* 0D24 */ mul.s  $f14, $f14, $f12
/* 0D28 */ mtc1   $t9, $f6
/* 0D2C */ sll    $t9, $t1, 4
/* 0D30 */ addu   $a1, $t9, $a3
/* 0D34 */ addiu  $t1, $t1, 0x4
/* 0D38 */ add.s  $f14, $f8, $f14
/* 0D3C */ cvt.s.w $f6, $f6
/* 0D40 */ sub.s  $f10, $f14, $f10
/* 0D44 */ trunc.w.s $f10, $f10
/* 0D48 */ mfc1   $t7, $f10
/* 0D4C */ nop
/* 0D50 */ sh     $t7, 0x4($v0)
/* 0D54 */ lwc1   $f10, -0x8($t0)
/* 0D58 */ lh     $t8, 0x4($v0)
/* 0D5C */ add.s  $f6, $f10, $f6
/* 0D60 */ sh     $t8, 0x14($v0)
/* 0D64 */ trunc.w.s $f6, $f6
/* 0D68 */ mfc1   $t7, $f6
/* 0D6C */ nop
/* 0D70 */ sh     $t7, 0x12($v0)
/* 0D74 */ lwc1   $f6, -0xC($v1)
/* 0D78 */ lwc1   $f10, 0x0($v1)
/* 0D7C */ lwc1   $f14, 0x0($t5)
/* 0D80 */ mul.s  $f6, $f6, $f0
/* 0D84 */ nop
/* 0D88 */ mul.s  $f10, $f10, $f12
/* 0D8C */ add.s  $f10, $f6, $f10
/* 0D90 */ sub.s  $f14, $f10, $f14
/* 0D94 */ trunc.w.s $f14, $f14
/* 0D98 */ mfc1   $t7, $f14
/* 0D9C */ nop
/* 0DA0 */ sh     $t7, 0x0($a1)
/* 0DA4 */ lwc1   $f14, 0x4($v1)
/* 0DA8 */ lwc1   $f10, -0x8($v1)
/* 0DAC */ lwc1   $f6, -0x4($t0)
/* 0DB0 */ mul.s  $f14, $f14, $f12
/* 0DB4 */ lh     $t8, 0x0($a1)
/* 0DB8 */ mul.s  $f10, $f10, $f0
/* 0DBC */ add.s  $f10, $f14, $f10
/* 0DC0 */ mul.s  $f6, $f6, $f2
/* 0DC4 */ sub.s  $f6, $f10, $f6
/* 0DC8 */ trunc.w.s $f6, $f6
/* 0DCC */ mfc1   $t9, $f6
/* 0DD0 */ nop
/* 0DD4 */ sh     $t9, 0x2($a1)
/* 0DD8 */ lwc1   $f6, -0x4($v1)
/* 0DDC */ lwc1   $f10, 0x8($v1)
/* 0DE0 */ lwc1   $f14, 0x0($s0)
/* 0DE4 */ mul.s  $f6, $f6, $f0
/* 0DE8 */ lh     $t9, 0x2($a1)
/* 0DEC */ sh     $t8, 0x10($a1)
/* 0DF0 */ mul.s  $f10, $f10, $f12
/* 0DF4 */ mtc1   $t9, $f8
/* 0DF8 */ add.s  $f10, $f6, $f10
/* 0DFC */ cvt.s.w $f8, $f8
/* 0E00 */ sub.s  $f14, $f10, $f14
/* 0E04 */ trunc.w.s $f14, $f14
/* 0E08 */ mfc1   $t7, $f14
/* 0E0C */ nop
/* 0E10 */ sh     $t7, 0x4($a1)
/* 0E14 */ lwc1   $f14, -0x4($t0)
/* 0E18 */ lh     $t8, 0x4($a1)
/* 0E1C */ add.s  $f8, $f14, $f8
/* 0E20 */ sh     $t8, 0x14($a1)
/* 0E24 */ trunc.w.s $f8, $f8
/* 0E28 */ mfc1   $t7, $f8
/* 0E2C */ nop
/* 0E30 */ sh     $t7, 0x12($a1)
/* 0E34 */ lwc1   $f8, 0x0($v1)
/* 0E38 */ lwc1   $f14, 0xC($v1)
/* 0E3C */ mul.s  $f18, $f8, $f0
/* 0E40 */ nop
/* 0E44 */ mul.s  $f16, $f14, $f12
/* 0E48 */ bne    $t1, $a2, .LCA8
/* 0E4C */ nop
.LE50:
/* 0E50 */ add.s  $f14, $f18, $f16
/* 0E54 */ lwc1   $f10, 0x0($t5)
/* 0E58 */ sll    $t9, $a0, 4
/* 0E5C */ addu   $v0, $t9, $a3
/* 0E60 */ sub.s  $f10, $f14, $f10
/* 0E64 */ addiu  $t0, $t0, 0x8
/* 0E68 */ addiu  $a2, $a2, 0x4
/* 0E6C */ addiu  $a0, $a0, 0x4
/* 0E70 */ trunc.w.s $f10, $f10
/* 0E74 */ addiu  $v1, $v1, 0x18
/* 0E78 */ mfc1   $t7, $f10
/* 0E7C */ nop
/* 0E80 */ sh     $t7, 0x0($v0)
/* 0E84 */ lwc1   $f10, -0x8($v1)
/* 0E88 */ lwc1   $f14, -0x14($v1)
/* 0E8C */ lwc1   $f8, -0x8($t0)
/* 0E90 */ mul.s  $f10, $f10, $f12
/* 0E94 */ lh     $t8, 0x0($v0)
/* 0E98 */ mul.s  $f14, $f14, $f0
/* 0E9C */ add.s  $f14, $f10, $f14
/* 0EA0 */ mul.s  $f8, $f8, $f2
/* 0EA4 */ sub.s  $f8, $f14, $f8
/* 0EA8 */ trunc.w.s $f8, $f8
/* 0EAC */ mfc1   $t9, $f8
/* 0EB0 */ nop
/* 0EB4 */ sh     $t9, 0x2($v0)
/* 0EB8 */ lwc1   $f8, -0x10($v1)
/* 0EBC */ lwc1   $f14, -0x4($v1)
/* 0EC0 */ lwc1   $f10, 0x0($s0)
/* 0EC4 */ mul.s  $f8, $f8, $f0
/* 0EC8 */ lh     $t9, 0x2($v0)
/* 0ECC */ sh     $t8, 0x10($v0)
/* 0ED0 */ mul.s  $f14, $f14, $f12
/* 0ED4 */ mtc1   $t9, $f6
/* 0ED8 */ sll    $t9, $t1, 4
/* 0EDC */ addu   $a1, $t9, $a3
/* 0EE0 */ addiu  $t1, $t1, 0x4
/* 0EE4 */ cvt.s.w $f6, $f6
/* 0EE8 */ add.s  $f14, $f8, $f14
/* 0EEC */ sub.s  $f10, $f14, $f10
/* 0EF0 */ trunc.w.s $f10, $f10
/* 0EF4 */ mfc1   $t7, $f10
/* 0EF8 */ nop
/* 0EFC */ sh     $t7, 0x4($v0)
/* 0F00 */ lwc1   $f10, -0x8($t0)
/* 0F04 */ lh     $t8, 0x4($v0)
/* 0F08 */ add.s  $f6, $f10, $f6
/* 0F0C */ sh     $t8, 0x14($v0)
/* 0F10 */ trunc.w.s $f6, $f6
/* 0F14 */ mfc1   $t7, $f6
/* 0F18 */ nop
/* 0F1C */ sh     $t7, 0x12($v0)
/* 0F20 */ lwc1   $f6, -0xC($v1)
/* 0F24 */ lwc1   $f10, 0x0($v1)
/* 0F28 */ lwc1   $f14, 0x0($t5)
/* 0F2C */ mul.s  $f6, $f6, $f0
/* 0F30 */ nop
/* 0F34 */ mul.s  $f10, $f10, $f12
/* 0F38 */ add.s  $f10, $f6, $f10
/* 0F3C */ sub.s  $f14, $f10, $f14
/* 0F40 */ trunc.w.s $f14, $f14
/* 0F44 */ mfc1   $t7, $f14
/* 0F48 */ nop
/* 0F4C */ sh     $t7, 0x0($a1)
/* 0F50 */ lwc1   $f14, 0x4($v1)
/* 0F54 */ lwc1   $f10, -0x8($v1)
/* 0F58 */ lwc1   $f6, -0x4($t0)
/* 0F5C */ mul.s  $f14, $f14, $f12
/* 0F60 */ lh     $t8, 0x0($a1)
/* 0F64 */ mul.s  $f10, $f10, $f0
/* 0F68 */ add.s  $f10, $f14, $f10
/* 0F6C */ mul.s  $f6, $f6, $f2
/* 0F70 */ sub.s  $f6, $f10, $f6
/* 0F74 */ trunc.w.s $f6, $f6
/* 0F78 */ mfc1   $t9, $f6
/* 0F7C */ nop
/* 0F80 */ sh     $t9, 0x2($a1)
/* 0F84 */ lwc1   $f6, -0x4($v1)
/* 0F88 */ lwc1   $f10, 0x8($v1)
/* 0F8C */ lwc1   $f14, 0x0($s0)
/* 0F90 */ mul.s  $f6, $f6, $f0
/* 0F94 */ lh     $t9, 0x2($a1)
/* 0F98 */ sh     $t8, 0x10($a1)
/* 0F9C */ mul.s  $f10, $f10, $f12
/* 0FA0 */ mtc1   $t9, $f8
/* 0FA4 */ nop
/* 0FA8 */ cvt.s.w $f8, $f8
/* 0FAC */ add.s  $f10, $f6, $f10
/* 0FB0 */ sub.s  $f14, $f10, $f14
/* 0FB4 */ trunc.w.s $f14, $f14
/* 0FB8 */ mfc1   $t7, $f14
/* 0FBC */ nop
/* 0FC0 */ sh     $t7, 0x4($a1)
/* 0FC4 */ lwc1   $f14, -0x4($t0)
/* 0FC8 */ lh     $t8, 0x4($a1)
/* 0FCC */ add.s  $f8, $f14, $f8
/* 0FD0 */ sh     $t8, 0x14($a1)
/* 0FD4 */ trunc.w.s $f8, $f8
/* 0FD8 */ mfc1   $t7, $f8
/* 0FDC */ nop
/* 0FE0 */ sh     $t7, 0x12($a1)
/* 0FE4 */ lw     $s0, 0x4($sp)
/* 0FE8 */ jr     $ra
/* 0FEC */ addiu  $sp, $sp, 0x8

# writes the upper and lower vertex of one point
glabel DBFireBall_setTrailPair
/* 0FF0 */ lui    $gp, 0x0
/* 0FF4 */ ori    $gp, $gp, 0x0
/* 0FF8 */ nop
/* 0FFC */ mtc1   $a2, $f12
/* 1000 */ lw     $v0, GOT_D_80092A70($gp)
/* 1004 */ lw     $v1, GOT_D_80092A74($gp)
/* 1008 */ lwc1   $f4, 0x0($a1)
/* 100C */ lwc1   $f6, 0x0($v0)
/* 1010 */ addiu  $a0, $a0, 0x10
/* 1014 */ sub.s  $f8, $f4, $f6
/* 1018 */ trunc.w.s $f10, $f8
/* 101C */ mfc1   $t7, $f10
/* 1020 */ nop
/* 1024 */ sh     $t7, -0x10($a0)
/* 1028 */ lwc1   $f16, 0x4($a1)
/* 102C */ sub.s  $f18, $f16, $f12
/* 1030 */ trunc.w.s $f4, $f18
/* 1034 */ mfc1   $t9, $f4
/* 1038 */ nop
/* 103C */ sh     $t9, -0xE($a0)
/* 1040 */ lwc1   $f8, 0x0($v1)
/* 1044 */ lwc1   $f6, 0x8($a1)
/* 1048 */ sub.s  $f10, $f6, $f8
/* 104C */ trunc.w.s $f16, $f10
/* 1050 */ mfc1   $t1, $f16
/* 1054 */ nop
/* 1058 */ sh     $t1, -0xC($a0)
/* 105C */ lwc1   $f4, 0x0($v0)
/* 1060 */ lwc1   $f18, 0x0($a1)
/* 1064 */ sub.s  $f6, $f18, $f4
/* 1068 */ trunc.w.s $f8, $f6
/* 106C */ mfc1   $t3, $f8
/* 1070 */ nop
/* 1074 */ sh     $t3, 0x0($a0)
/* 1078 */ lwc1   $f10, 0x4($a1)
/* 107C */ add.s  $f16, $f10, $f12
/* 1080 */ trunc.w.s $f18, $f16
/* 1084 */ mfc1   $t5, $f18
/* 1088 */ nop
/* 108C */ sh     $t5, 0x2($a0)
/* 1090 */ lwc1   $f6, 0x0($v1)
/* 1094 */ lwc1   $f4, 0x8($a1)
/* 1098 */ sub.s  $f8, $f4, $f6
/* 109C */ trunc.w.s $f10, $f8
/* 10A0 */ mfc1   $t7, $f10
/* 10A4 */ nop
/* 10A8 */ sh     $t7, 0x4($a0)
/* 10AC */ jr     $ra
/* 10B0 */ nop

# draws the vertex pairs as a textured ribbon
glabel DBFireBall_drawRibbon
/* 10B4 */ lui    $gp, 0x0
/* 10B8 */ ori    $gp, $gp, 0x0
/* 10BC */ nop
/* 10C0 */ addiu  $sp, $sp, -0x30
/* 10C4 */ sw     $s0, 0x24($sp)
/* 10C8 */ or     $s0, $a0, $zero
/* 10CC */ sw     $ra, 0x2C($sp)
/* 10D0 */ sw     $gp, 0x28($sp)
/* 10D4 */ sw     $a1, 0x34($sp)
/* 10D8 */ sw     $a2, 0x38($sp)
/* 10DC */ sw     $a3, 0x3C($sp)
/* 10E0 */ lw     $t6, 0x40($sp)
/* 10E4 */ slti   $at, $t6, 0x2
/* 10E8 */ bnez   $at, .L1218
/* 10EC */ slti   $at, $t6, 0x7
/* 10F0 */ bnez   $at, .L10FC
/* 10F4 */ addiu  $t8, $zero, 0x6
/* 10F8 */ sw     $t8, 0x40($sp)
.L10FC:
/* 10FC */ lw     $t9, 0x34($sp)
/* 1100 */ lw     $a0, 0x0($t9)
/* 1104 */ lw     $t9, GOT_guMtxIdent($gp)
/* 1108 */ jalr   $t9
/* 110C */ nop
/* 1110 */ lw     $gp, 0x28($sp)
/* 1114 */ lw     $t0, 0x34($sp)
/* 1118 */ lw     $v1, 0x0($s0)
/* 111C */ lui    $t2, 0xDA38
/* 1120 */ ori    $t2, $t2, 0x2
/* 1124 */ addiu  $t1, $v1, 0x8
/* 1128 */ sw     $t1, 0x0($s0)
/* 112C */ sw     $t2, 0x0($v1)
/* 1130 */ lw     $t3, 0x0($t0)
/* 1134 */ lui    $at, 0x8000
/* 1138 */ or     $a0, $s0, $zero
/* 113C */ addu   $t4, $t3, $at
/* 1140 */ sw     $t4, 0x4($v1)
/* 1144 */ lw     $t5, 0x0($t0)
/* 1148 */ addiu  $a1, $zero, 0xFF
/* 114C */ addiu  $a2, $zero, 0xFF
/* 1150 */ addiu  $t6, $t5, 0x40
/* 1154 */ sw     $t6, 0x0($t0)
/* 1158 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 115C */ addiu  $t7, $zero, 0xFF
/* 1160 */ sw     $t7, 0x10($sp)
/* 1164 */ jalr   $t9
/* 1168 */ addiu  $a3, $zero, 0xFF
/* 116C */ lw     $gp, 0x28($sp)
/* 1170 */ lui    $a3, 0x8000
/* 1174 */ addiu  $t8, $zero, 0x1
/* 1178 */ lw     $t9, GOT_texSetup($gp)
/* 117C */ sw     $t8, 0x18($sp)
/* 1180 */ ori    $a3, $a3, 0x12
/* 1184 */ or     $a0, $s0, $zero
/* 1188 */ or     $a1, $zero, $zero
/* 118C */ or     $a2, $zero, $zero
/* 1190 */ sw     $zero, 0x10($sp)
/* 1194 */ jalr   $t9
/* 1198 */ sw     $zero, 0x14($sp)
/* 119C */ lw     $gp, 0x28($sp)
/* 11A0 */ lw     $v1, 0x0($s0)
/* 11A4 */ lui    $at, 0x100
/* 11A8 */ addiu  $t9, $v1, 0x8
/* 11AC */ sw     $t9, 0x0($s0)
/* 11B0 */ lw     $a2, 0x40($sp)
/* 11B4 */ sll    $t1, $a2, 1
/* 11B8 */ addiu  $a3, $t1, 0x2
/* 11BC */ andi   $t2, $a3, 0xFF
/* 11C0 */ sll    $t3, $t2, 12
/* 11C4 */ andi   $t5, $a3, 0x7F
/* 11C8 */ sll    $t6, $t5, 1
/* 11CC */ or     $t4, $t3, $at
/* 11D0 */ or     $t7, $t4, $t6
/* 11D4 */ sw     $t7, 0x0($v1)
/* 11D8 */ lw     $t8, 0x38($sp)
/* 11DC */ lui    $at, 0x8000
/* 11E0 */ or     $a2, $t1, $zero
/* 11E4 */ addu   $t9, $t8, $at
/* 11E8 */ sw     $t9, 0x4($v1)
/* 11EC */ lw     $t9, GOT_dlTriangles($gp)
/* 11F0 */ or     $a0, $s0, $zero
/* 11F4 */ lw     $a1, 0x3C($sp)
/* 11F8 */ jalr   $t9
/* 11FC */ nop
/* 1200 */ lw     $gp, 0x28($sp)
/* 1204 */ or     $a0, $s0, $zero
/* 1208 */ lw     $t9, GOT_lightSetPrimColour($gp)
/* 120C */ jalr   $t9
/* 1210 */ nop
/* 1214 */ lw     $gp, 0x28($sp)
.L1218:
/* 1218 */ lw     $ra, 0x2C($sp)
/* 121C */ lw     $s0, 0x24($sp)
/* 1220 */ addiu  $sp, $sp, 0x30
/* 1224 */ jr     $ra
/* 1228 */ nop

# colours, alpha and width of the seven points from start and end values
glabel DBFireBall_setTrailColours
/* 122C */ lui    $gp, 0x0
/* 1230 */ ori    $gp, $gp, 0x0
/* 1234 */ nop
/* 1238 */ addiu  $sp, $sp, -0x28
/* 123C */ sw     $s1, 0xC($sp)
/* 1240 */ sw     $s0, 0x8($sp)
/* 1244 */ or     $s0, $a0, $zero
/* 1248 */ or     $s1, $a1, $zero
/* 124C */ lui    $at, 0x40C0
/* 1250 */ lbu    $t0, 0x3B($sp)
/* 1254 */ mtc1   $at, $f14
/* 1258 */ lui    $at, 0x3F80
/* 125C */ mtc1   $at, $f12
/* 1260 */ mtc1   $zero, $f16
/* 1264 */ or     $v0, $zero, $zero
/* 1268 */ lw     $t1, 0x40($sp)
/* 126C */ lwc1   $f2, 0x3C($sp)
/* 1270 */ addiu  $t2, $zero, 0x6
/* 1274 */ addiu  $t0, $t0, -0x28
.L1278:
/* 1278 */ multu  $t0, $v0
/* 127C */ lbu    $t8, 0x0($a3)
/* 1280 */ lbu    $t4, 0x0($a2)
/* 1284 */ subu   $a1, $t2, $v0
/* 1288 */ mtc1   $v0, $f4
/* 128C */ addiu  $t1, $t1, 0xC
/* 1290 */ addiu  $s0, $s0, 0x20
/* 1294 */ cvt.s.w $f6, $f4
/* 1298 */ addiu  $s1, $s1, 0x4
/* 129C */ mflo   $t6
/* 12A0 */ nop
/* 12A4 */ nop
/* 12A8 */ div    $zero, $t6, $t2
/* 12AC */ mflo   $a0
/* 12B0 */ addiu  $a0, $a0, 0x28
/* 12B4 */ sll    $v1, $a0, 16
/* 12B8 */ multu  $t8, $v0
/* 12BC */ sra    $t7, $v1, 16
/* 12C0 */ bnez   $t2, .L12CC
/* 12C4 */ nop
/* 12C8 */ break  7
.L12CC:
/* 12CC */ addiu  $at, $zero, -0x1
/* 12D0 */ bne    $t2, $at, .L12E4
/* 12D4 */ lui    $at, 0x8000
/* 12D8 */ bne    $t6, $at, .L12E4
/* 12DC */ nop
/* 12E0 */ break  6
.L12E4:
/* 12E4 */ mflo   $t9
/* 12E8 */ or     $v1, $t7, $zero
/* 12EC */ div.s  $f8, $f6, $f14
/* 12F0 */ div    $zero, $t9, $t2
/* 12F4 */ mflo   $t3
/* 12F8 */ sub.s  $f0, $f12, $f8
/* 12FC */ bnez   $t2, .L1308
/* 1300 */ nop
/* 1304 */ break  7
.L1308:
/* 1308 */ addiu  $at, $zero, -0x1
/* 130C */ bne    $t2, $at, .L1320
/* 1310 */ lui    $at, 0x8000
/* 1314 */ bne    $t9, $at, .L1320
/* 1318 */ nop
/* 131C */ break  6
.L1320:
/* 1320 */ multu  $t4, $a1
/* 1324 */ mul.s  $f10, $f0, $f0
/* 1328 */ nop
/* 132C */ mul.s  $f18, $f10, $f0
/* 1330 */ mflo   $t5
/* 1334 */ nop
/* 1338 */ nop
/* 133C */ div    $zero, $t5, $t2
/* 1340 */ mflo   $t6
/* 1344 */ addu   $t7, $t3, $t6
/* 1348 */ sh     $t7, 0x14($sp)
/* 134C */ lbu    $t8, 0x1($a3)
/* 1350 */ bnez   $t2, .L135C
/* 1354 */ nop
/* 1358 */ break  7
.L135C:
/* 135C */ addiu  $at, $zero, -0x1
/* 1360 */ bne    $t2, $at, .L1374
/* 1364 */ lui    $at, 0x8000
/* 1368 */ bne    $t5, $at, .L1374
/* 136C */ nop
/* 1370 */ break  6
.L1374:
/* 1374 */ multu  $t8, $v0
/* 1378 */ lbu    $t5, 0x1($a2)
/* 137C */ sub.s  $f4, $f12, $f18
/* 1380 */ mul.s  $f6, $f4, $f2
/* 1384 */ mflo   $t9
/* 1388 */ nop
/* 138C */ nop
/* 1390 */ div    $zero, $t9, $t2
/* 1394 */ mflo   $t4
/* 1398 */ bnez   $t2, .L13A4
/* 139C */ nop
/* 13A0 */ break  7
.L13A4:
/* 13A4 */ addiu  $at, $zero, -0x1
/* 13A8 */ bne    $t2, $at, .L13BC
/* 13AC */ lui    $at, 0x8000
/* 13B0 */ bne    $t9, $at, .L13BC
/* 13B4 */ nop
/* 13B8 */ break  6
.L13BC:
/* 13BC */ multu  $t5, $a1
/* 13C0 */ mflo   $t3
/* 13C4 */ nop
/* 13C8 */ nop
/* 13CC */ div    $zero, $t3, $t2
/* 13D0 */ mflo   $t6
/* 13D4 */ addu   $t8, $t4, $t6
/* 13D8 */ sh     $t8, 0x16($sp)
/* 13DC */ lbu    $t9, 0x2($a3)
/* 13E0 */ bnez   $t2, .L13EC
/* 13E4 */ nop
/* 13E8 */ break  7
.L13EC:
/* 13EC */ addiu  $at, $zero, -0x1
/* 13F0 */ bne    $t2, $at, .L1404
/* 13F4 */ lui    $at, 0x8000
/* 13F8 */ bne    $t3, $at, .L1404
/* 13FC */ nop
/* 1400 */ break  6
.L1404:
/* 1404 */ multu  $t9, $v0
/* 1408 */ lbu    $t4, 0x2($a2)
/* 140C */ addiu  $v0, $v0, 0x1
/* 1410 */ mflo   $t5
/* 1414 */ nop
/* 1418 */ nop
/* 141C */ div    $zero, $t5, $t2
/* 1420 */ mflo   $t3
/* 1424 */ bnez   $t2, .L1430
/* 1428 */ nop
/* 142C */ break  7
.L1430:
/* 1430 */ addiu  $at, $zero, -0x1
/* 1434 */ bne    $t2, $at, .L1448
/* 1438 */ lui    $at, 0x8000
/* 143C */ bne    $t5, $at, .L1448
/* 1440 */ nop
/* 1444 */ break  6
.L1448:
/* 1448 */ multu  $t4, $a1
/* 144C */ or     $t4, $t7, $zero
/* 1450 */ mflo   $t6
/* 1454 */ nop
/* 1458 */ nop
/* 145C */ div    $zero, $t6, $t2
/* 1460 */ mflo   $t8
/* 1464 */ addu   $t9, $t3, $t8
/* 1468 */ sh     $t9, 0x18($sp)
/* 146C */ bnez   $t2, .L1478
/* 1470 */ nop
/* 1474 */ break  7
.L1478:
/* 1478 */ addiu  $at, $zero, -0x1
/* 147C */ bne    $t2, $at, .L1490
/* 1480 */ lui    $at, 0x8000
/* 1484 */ bne    $t6, $at, .L1490
/* 1488 */ nop
/* 148C */ break  6
.L1490:
/* 1490 */ sb     $t4, -0x14($s0)
/* 1494 */ lh     $t6, 0x16($sp)
/* 1498 */ sll    $t8, $a0, 16
/* 149C */ sra    $t9, $t8, 16
/* 14A0 */ sb     $t6, -0x13($s0)
/* 14A4 */ lh     $t3, 0x18($sp)
/* 14A8 */ sb     $t9, -0x11($s0)
/* 14AC */ sb     $t3, -0x12($s0)
/* 14B0 */ lh     $t7, 0x14($sp)
/* 14B4 */ sb     $t7, -0x4($s0)
/* 14B8 */ lh     $t5, 0x16($sp)
/* 14BC */ sb     $t5, -0x3($s0)
/* 14C0 */ lh     $t4, 0x18($sp)
/* 14C4 */ sb     $v1, -0x1($s0)
/* 14C8 */ sb     $t4, -0x2($s0)
/* 14CC */ swc1   $f6, -0x4($s1)
/* 14D0 */ swc1   $f16, -0xC($t1)
/* 14D4 */ swc1   $f16, -0x8($t1)
/* 14D8 */ bne    $v0, $t2, .L1278
/* 14DC */ swc1   $f16, -0x4($t1)
/* 14E0 */ swc1   $f2, 0x0($s1)
/* 14E4 */ lw     $s0, 0x8($sp)
/* 14E8 */ lw     $s1, 0xC($sp)
/* 14EC */ jr     $ra
/* 14F0 */ addiu  $sp, $sp, 0x28
/* 14F4 */ nop
/* 14F8 */ nop
/* 14FC */ nop

dll_rodata
ro_0:
    .word 0xBECCCCCD  # -0.4f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x40000102  # 2.00006f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40010302  # 2.01581f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40020304  # 2.03143f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030504  # 2.04718f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040506  # 2.06281f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40050706  # 2.07855f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40060708  # 2.09418f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40070908  # 2.10993f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x4008090A  # 2.12555f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40090B0A  # 2.1413f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x400A0B0C  # 2.15692f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x400B0D0C  # 2.17267f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_C8:
    .word 0x00000010
    .word 0x000000CD
    .word 0x000000CD
    .word 0x000000FF
    .word 0x00000000
    .word 0x00000000
