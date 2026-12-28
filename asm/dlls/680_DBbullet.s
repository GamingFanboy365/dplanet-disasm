# DLL 680 (id 0x81D7): DBbullet (objects: DBbullet)
# text 0xA80, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 11, 1, 1
dll_ctor   DBbullet_ctor
dll_dtor   DBbullet_dtor
dll_export DBbullet_setup  # 0
dll_export DBbullet_control  # 1
dll_export DBbullet_update  # 2
dll_export DBbullet_print  # 3
dll_export DBbullet_free  # 4
dll_export DBbullet_getModelFlags  # 5
dll_export DBbullet_getStateSize  # 6
dll_export DBbullet_isFree  # 7
dll_export DBbullet_fire  # 8
dll_export DBbullet_release  # 9
dll_export DBbullet_startExplosion  # 10
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import objMove, 0x14
got_import D_8008C950, 0x18
got_import gDLL_amsfx, 0x1C
got_import objHitsOff, 0x20
got_import objDrawModel, 0x24
got_import objFreeObject, 0x28
got_import sqrtf, 0x2C
got_import arctan2f, 0x30
got_import objHitsOn, 0x34
got_import voxWorldToCell, 0x38
got_import voxLineOfSight, 0x3C
got_import voxCellToWorld, 0x40
got_import gDLL_partfx, 0x44
got_import objNewPlacement, 0x48
got_import objSetupObject, 0x4C
got_import objFindTexture, 0x50
dll_gp_relocs
    .word DBbullet_setup
    .word DBbullet_control
    .word DBbullet_print
    .word DBbullet_free
    .word DBbullet_fire
    .word DBbullet_release
    .word DBbullet_explode
    .word DBbullet_createLight
    .word DBbullet_playFrames
dll_data_relocs
dll_got_end

dll_text

glabel DBbullet_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBbullet_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBbullet_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a2, 0x8($sp)
/* 0028 */ lw     $t7, 0x54($a0)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ addiu  $t6, $zero, 0x12
/* 0034 */ sb     $t6, 0x5F($t7)
/* 0038 */ lw     $t9, 0x54($a0)
/* 003C */ addiu  $t8, $zero, 0x1
/* 0040 */ lui    $at, 0x4F80
/* 0044 */ sb     $t8, 0x60($t9)
/* 0048 */ lw     $v1, 0x54($a0)
/* 004C */ lh     $t0, 0x58($v1)
/* 0050 */ andi   $t1, $t0, 0xFFFE
/* 0054 */ sh     $t1, 0x58($v1)
/* 0058 */ lwc1   $f4, 0x8($a1)
/* 005C */ swc1   $f4, 0xC($a0)
/* 0060 */ lwc1   $f6, 0xC($a1)
/* 0064 */ swc1   $f6, 0x10($a0)
/* 0068 */ lwc1   $f8, 0x10($a1)
/* 006C */ swc1   $f8, 0x14($a0)
/* 0070 */ lbu    $t2, 0x18($a1)
/* 0074 */ mtc1   $t2, $f10
/* 0078 */ bgez   $t2, .L8C
/* 007C */ cvt.s.w $f16, $f10
/* 0080 */ mtc1   $at, $f18
/* 0084 */ nop
/* 0088 */ add.s  $f16, $f16, $f18
.L8C:
/* 008C */ swc1   $f16, 0x24($a0)
/* 0090 */ lbu    $t3, 0x19($a1)
/* 0094 */ lui    $at, 0x4F80
/* 0098 */ mtc1   $t3, $f4
/* 009C */ bgez   $t3, .LB0
/* 00A0 */ cvt.s.w $f6, $f4
/* 00A4 */ mtc1   $at, $f8
/* 00A8 */ nop
/* 00AC */ add.s  $f6, $f6, $f8
.LB0:
/* 00B0 */ swc1   $f6, 0x28($a0)
/* 00B4 */ lbu    $t4, 0x1A($a1)
/* 00B8 */ lui    $at, 0x4F80
/* 00BC */ mtc1   $t4, $f10
/* 00C0 */ bgez   $t4, .LD4
/* 00C4 */ cvt.s.w $f18, $f10
/* 00C8 */ mtc1   $at, $f16
/* 00CC */ nop
/* 00D0 */ add.s  $f18, $f18, $f16
.LD4:
/* 00D4 */ lw     $a2, 0x64($a0)
/* 00D8 */ swc1   $f18, 0x2C($a0)
/* 00DC */ beql   $a2, $zero, .L120
/* 00E0 */ sb     $zero, 0x8($v0)
/* 00E4 */ lw     $t5, 0x30($a2)
/* 00E8 */ addiu  $t7, $zero, 0xC0
/* 00EC */ addiu  $v1, $zero, 0xFF
/* 00F0 */ ori    $t6, $t5, 0xA50
/* 00F4 */ sw     $t6, 0x30($a2)
/* 00F8 */ lw     $t8, 0x64($a0)
/* 00FC */ addiu  $t1, $zero, 0x1E
/* 0100 */ sb     $t7, 0x3C($t8)
/* 0104 */ lw     $t9, 0x64($a0)
/* 0108 */ sb     $v1, 0x3D($t9)
/* 010C */ lw     $t0, 0x64($a0)
/* 0110 */ sb     $v1, 0x3E($t0)
/* 0114 */ lw     $t2, 0x64($a0)
/* 0118 */ sb     $t1, 0x3F($t2)
/* 011C */ sb     $zero, 0x8($v0)
.L120:
/* 0120 */ sb     $zero, 0x9($v0)
/* 0124 */ sw     $zero, 0xC($v0)
/* 0128 */ jr     $ra
/* 012C */ nop

# export 1
glabel DBbullet_control
/* 0130 */ lui    $gp, 0x0
/* 0134 */ ori    $gp, $gp, 0x0
/* 0138 */ nop
/* 013C */ addiu  $sp, $sp, -0x38
/* 0140 */ sw     $s0, 0x24($sp)
/* 0144 */ or     $s0, $a0, $zero
/* 0148 */ sw     $ra, 0x2C($sp)
/* 014C */ sw     $gp, 0x28($sp)
/* 0150 */ lw     $t0, 0xB8($s0)
/* 0154 */ addiu  $at, $zero, 0x1
/* 0158 */ lbu    $v0, 0x8($t0)
/* 015C */ beqz   $v0, .L2B4
/* 0160 */ nop
/* 0164 */ beq    $v0, $at, .L25C
/* 0168 */ addiu  $at, $zero, 0x2
/* 016C */ bne    $v0, $at, .L2B4
/* 0170 */ nop
/* 0174 */ lw     $at, GOT_D_8008C958($gp)
/* 0178 */ lwc1   $f4, 0x24($s0)
/* 017C */ lwc1   $f8, 0x28($s0)
/* 0180 */ lwc1   $f0, 0x0($at)
/* 0184 */ lwc1   $f16, 0x2C($s0)
/* 0188 */ lw     $t9, GOT_objMove($gp)
/* 018C */ mul.s  $f6, $f4, $f0
/* 0190 */ sw     $t0, 0x34($sp)
/* 0194 */ or     $a0, $s0, $zero
/* 0198 */ mul.s  $f10, $f8, $f0
/* 019C */ nop
/* 01A0 */ mul.s  $f18, $f16, $f0
/* 01A4 */ mfc1   $a1, $f6
/* 01A8 */ mfc1   $a2, $f10
/* 01AC */ mfc1   $a3, $f18
/* 01B0 */ jalr   $t9
/* 01B4 */ nop
/* 01B8 */ lw     $gp, 0x28($sp)
/* 01BC */ lw     $t0, 0x34($sp)
/* 01C0 */ addiu  $t3, $zero, 0x1
/* 01C4 */ lw     $t7, GOT_D_8008C950($gp)
/* 01C8 */ lw     $t6, 0xC($t0)
/* 01CC */ lbu    $t7, 0x0($t7)
/* 01D0 */ subu   $t8, $t6, $t7
/* 01D4 */ bltz   $t8, .L1F0
/* 01D8 */ sw     $t8, 0xC($t0)
/* 01DC */ lw     $v1, 0x54($s0)
/* 01E0 */ lh     $t1, 0x58($v1)
/* 01E4 */ andi   $t2, $t1, 0x8
/* 01E8 */ beql   $t2, $zero, .L24C
/* 01EC */ addiu  $v0, $zero, 0x10
.L1F0:
/* 01F0 */ sb     $t3, 0x8($t0)
/* 01F4 */ sw     $zero, 0xC($t0)
/* 01F8 */ lw     $v1, 0x54($s0)
/* 01FC */ lh     $t4, 0x58($v1)
/* 0200 */ andi   $t5, $t4, 0x8
/* 0204 */ beql   $t5, $zero, .L24C
/* 0208 */ addiu  $v0, $zero, 0x10
/* 020C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0210 */ sw     $zero, 0x10($sp)
/* 0214 */ sw     $zero, 0x14($sp)
/* 0218 */ lw     $t6, 0x0($t6)
/* 021C */ sw     $zero, 0x18($sp)
/* 0220 */ or     $a0, $s0, $zero
/* 0224 */ lw     $t7, 0x0($t6)
/* 0228 */ addiu  $a1, $zero, 0x851
/* 022C */ addiu  $a2, $zero, 0x7F
/* 0230 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0234 */ or     $a3, $zero, $zero
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ lw     $v1, 0x54($s0)
/* 0248 */ addiu  $v0, $zero, 0x10
.L24C:
/* 024C */ sw     $v0, 0x44($v1)
/* 0250 */ lw     $t8, 0x54($s0)
/* 0254 */ b      .L2B4
/* 0258 */ sw     $v0, 0x40($t8)
.L25C:
/* 025C */ lw     $t9, GOT_objHitsOff($gp)
/* 0260 */ or     $a0, $s0, $zero
/* 0264 */ sw     $t0, 0x34($sp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x28($sp)
/* 0274 */ or     $a0, $s0, $zero
/* 0278 */ lw     $t9, GOT_text($gp)
/* 027C */ addiu  $t9, $t9, %lo(DBbullet_explode)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x28($sp)
/* 028C */ beqz   $v0, .L2B4
/* 0290 */ lw     $t0, 0x34($sp)
/* 0294 */ lw     $t9, GOT_objHitsOff($gp)
/* 0298 */ or     $a0, $s0, $zero
/* 029C */ sw     $t0, 0x34($sp)
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $t0, 0x34($sp)
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ sb     $zero, 0x8($t0)
.L2B4:
/* 02B4 */ lw     $t9, GOT_text($gp)
/* 02B8 */ or     $a0, $s0, $zero
/* 02BC */ or     $a1, $zero, $zero
/* 02C0 */ addiu  $t9, $t9, %lo(DBbullet_playFrames)
/* 02C4 */ addiu  $a2, $zero, 0x3
/* 02C8 */ jalr   $t9
/* 02CC */ or     $a3, $zero, $zero
/* 02D0 */ lw     $gp, 0x28($sp)
/* 02D4 */ lw     $ra, 0x2C($sp)
/* 02D8 */ lw     $s0, 0x24($sp)
/* 02DC */ addiu  $sp, $sp, 0x38
/* 02E0 */ jr     $ra
/* 02E4 */ nop

# export 2
glabel DBbullet_update
/* 02E8 */ sw     $a0, 0x0($sp)
/* 02EC */ jr     $ra
/* 02F0 */ nop

# export 3
glabel DBbullet_print
/* 02F4 */ lui    $gp, 0x0
/* 02F8 */ ori    $gp, $gp, 0x0
/* 02FC */ nop
/* 0300 */ addiu  $sp, $sp, -0x28
/* 0304 */ sw     $ra, 0x24($sp)
/* 0308 */ sw     $gp, 0x20($sp)
/* 030C */ lb     $t6, 0x3F($sp)
/* 0310 */ lw     $v0, 0xB8($a0)
/* 0314 */ beql   $t6, $zero, .L34C
/* 0318 */ lw     $ra, 0x24($sp)
/* 031C */ lbu    $t7, 0x8($v0)
/* 0320 */ lw     $t8, 0x38($sp)
/* 0324 */ lui    $at, 0x3F80
/* 0328 */ beql   $t7, $zero, .L34C
/* 032C */ lw     $ra, 0x24($sp)
/* 0330 */ lw     $t9, GOT_objDrawModel($gp)
/* 0334 */ mtc1   $at, $f18
/* 0338 */ sw     $t8, 0x10($sp)
/* 033C */ jalr   $t9
/* 0340 */ swc1   $f18, 0x14($sp)
/* 0344 */ lw     $gp, 0x20($sp)
/* 0348 */ lw     $ra, 0x24($sp)
.L34C:
/* 034C */ addiu  $sp, $sp, 0x28
/* 0350 */ jr     $ra
/* 0354 */ nop

# export 4
glabel DBbullet_free
/* 0358 */ lui    $gp, 0x0
/* 035C */ ori    $gp, $gp, 0x0
/* 0360 */ nop
/* 0364 */ addiu  $sp, $sp, -0x20
/* 0368 */ sw     $ra, 0x1C($sp)
/* 036C */ sw     $gp, 0x18($sp)
/* 0370 */ bnez   $a1, .L394
/* 0374 */ lw     $v0, 0xB8($a0)
/* 0378 */ lw     $a0, 0x0($v0)
/* 037C */ beql   $a0, $zero, .L398
/* 0380 */ lw     $ra, 0x1C($sp)
/* 0384 */ lw     $t9, GOT_objFreeObject($gp)
/* 0388 */ jalr   $t9
/* 038C */ nop
/* 0390 */ lw     $gp, 0x18($sp)
.L394:
/* 0394 */ lw     $ra, 0x1C($sp)
.L398:
/* 0398 */ addiu  $sp, $sp, 0x20
/* 039C */ jr     $ra
/* 03A0 */ nop

# export 5
glabel DBbullet_getModelFlags
/* 03A4 */ sw     $a0, 0x0($sp)
/* 03A8 */ addiu  $v0, $zero, 0x2
/* 03AC */ jr     $ra
/* 03B0 */ nop

# export 6
glabel DBbullet_getStateSize
/* 03B4 */ sw     $a0, 0x0($sp)
/* 03B8 */ sw     $a1, 0x4($sp)
/* 03BC */ addiu  $v0, $zero, 0x10
/* 03C0 */ jr     $ra
/* 03C4 */ nop

# export 7; true in state 0, the shooter ball then uses this bullet
# export 7
glabel DBbullet_isFree
/* 03C8 */ lw     $v1, 0xB8($a0)
/* 03CC */ lbu    $v0, 0x8($v1)
/* 03D0 */ sltiu  $t6, $v0, 0x1
/* 03D4 */ or     $v0, $t6, $zero
/* 03D8 */ jr     $ra
/* 03DC */ nop

# export 8; sets position, speed to the target and life time, creates the light, state 2
# export 8
glabel DBbullet_fire
/* 03E0 */ lui    $gp, 0x0
/* 03E4 */ ori    $gp, $gp, 0x0
/* 03E8 */ nop
/* 03EC */ addiu  $sp, $sp, -0x88
/* 03F0 */ sw     $s0, 0x20($sp)
/* 03F4 */ or     $s0, $a0, $zero
/* 03F8 */ sw     $ra, 0x2C($sp)
/* 03FC */ sw     $gp, 0x28($sp)
/* 0400 */ sw     $s1, 0x24($sp)
/* 0404 */ sw     $a3, 0x94($sp)
/* 0408 */ lwc1   $f4, 0xC($a2)
/* 040C */ lwc1   $f6, 0xC($a1)
/* 0410 */ lw     $s1, 0xB8($s0)
/* 0414 */ lw     $t9, GOT_sqrtf($gp)
/* 0418 */ sub.s  $f8, $f4, $f6
/* 041C */ swc1   $f8, 0x6C($sp)
/* 0420 */ lwc1   $f16, 0x10($a1)
/* 0424 */ lwc1   $f10, 0x10($a2)
/* 0428 */ sub.s  $f18, $f10, $f16
/* 042C */ lwc1   $f10, 0x6C($sp)
/* 0430 */ swc1   $f18, 0x70($sp)
/* 0434 */ lwc1   $f6, 0x14($a1)
/* 0438 */ lwc1   $f4, 0x14($a2)
/* 043C */ mul.s  $f16, $f10, $f10
/* 0440 */ lwc1   $f18, 0x70($sp)
/* 0444 */ sub.s  $f8, $f4, $f6
/* 0448 */ sw     $a1, 0x8C($sp)
/* 044C */ mul.s  $f4, $f18, $f18
/* 0450 */ swc1   $f8, 0x74($sp)
/* 0454 */ lwc1   $f8, 0x74($sp)
/* 0458 */ mul.s  $f10, $f8, $f8
/* 045C */ add.s  $f6, $f16, $f4
/* 0460 */ jalr   $t9
/* 0464 */ add.s  $f12, $f10, $f6
/* 0468 */ lwc1   $f18, 0x94($sp)
/* 046C */ mtc1   $zero, $f16
/* 0470 */ lw     $gp, 0x28($sp)
/* 0474 */ div.s  $f2, $f0, $f18
/* 0478 */ lw     $a1, 0x8C($sp)
/* 047C */ c.eq.s $f16, $f2
/* 0480 */ nop
/* 0484 */ bc1tl  .L4B4
/* 0488 */ lwc1   $f4, 0xC($a1)
/* 048C */ lwc1   $f4, 0x6C($sp)
/* 0490 */ lwc1   $f10, 0x70($sp)
/* 0494 */ lwc1   $f18, 0x74($sp)
/* 0498 */ div.s  $f8, $f4, $f2
/* 049C */ div.s  $f6, $f10, $f2
/* 04A0 */ swc1   $f8, 0x6C($sp)
/* 04A4 */ div.s  $f16, $f18, $f2
/* 04A8 */ swc1   $f6, 0x70($sp)
/* 04AC */ swc1   $f16, 0x74($sp)
/* 04B0 */ lwc1   $f4, 0xC($a1)
.L4B4:
/* 04B4 */ swc1   $f4, 0xC($s0)
/* 04B8 */ lwc1   $f8, 0x10($a1)
/* 04BC */ swc1   $f8, 0x10($s0)
/* 04C0 */ lwc1   $f10, 0x14($a1)
/* 04C4 */ swc1   $f10, 0x14($s0)
/* 04C8 */ lwc1   $f6, 0x6C($sp)
/* 04CC */ swc1   $f6, 0x24($s0)
/* 04D0 */ lwc1   $f18, 0x70($sp)
/* 04D4 */ lwc1   $f0, 0x24($s0)
/* 04D8 */ swc1   $f18, 0x28($s0)
/* 04DC */ lwc1   $f16, 0x74($sp)
/* 04E0 */ mul.s  $f4, $f0, $f0
/* 04E4 */ swc1   $f16, 0x2C($s0)
/* 04E8 */ lwc1   $f2, 0x2C($s0)
/* 04EC */ lw     $t9, GOT_sqrtf($gp)
/* 04F0 */ mul.s  $f8, $f2, $f2
/* 04F4 */ jalr   $t9
/* 04F8 */ add.s  $f12, $f4, $f8
/* 04FC */ lw     $gp, 0x28($sp)
/* 0500 */ swc1   $f0, 0x7C($sp)
/* 0504 */ lwc1   $f14, 0x2C($s0)
/* 0508 */ lw     $t9, GOT_arctan2f($gp)
/* 050C */ lwc1   $f12, 0x24($s0)
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lw     $gp, 0x28($sp)
/* 051C */ sh     $v0, 0x0($s0)
/* 0520 */ lwc1   $f14, 0x7C($sp)
/* 0524 */ lw     $t9, GOT_arctan2f($gp)
/* 0528 */ lwc1   $f12, 0x28($s0)
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lw     $gp, 0x28($sp)
/* 0538 */ negu   $t6, $v0
/* 053C */ sh     $t6, 0x2($s0)
/* 0540 */ sh     $zero, 0x4($s0)
/* 0544 */ lw     $t9, GOT_objHitsOn($gp)
/* 0548 */ or     $a0, $s0, $zero
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x28($sp)
/* 0558 */ addiu  $t7, $zero, 0x2
/* 055C */ lui    $at, 0x4416
/* 0560 */ sb     $t7, 0x8($s1)
/* 0564 */ mtc1   $at, $f0
/* 0568 */ lwc1   $f10, 0x24($s0)
/* 056C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 0570 */ addiu  $a0, $s0, 0xC
/* 0574 */ mul.s  $f6, $f10, $f0
/* 0578 */ addiu  $a1, $sp, 0x4C
/* 057C */ swc1   $f6, 0x54($sp)
/* 0580 */ lwc1   $f18, 0x28($s0)
/* 0584 */ lwc1   $f10, 0x54($sp)
/* 0588 */ mul.s  $f16, $f18, $f0
/* 058C */ swc1   $f16, 0x58($sp)
/* 0590 */ lwc1   $f4, 0x2C($s0)
/* 0594 */ lwc1   $f16, 0x58($sp)
/* 0598 */ mul.s  $f8, $f4, $f0
/* 059C */ swc1   $f8, 0x5C($sp)
/* 05A0 */ lwc1   $f6, 0xC($s0)
/* 05A4 */ add.s  $f18, $f10, $f6
/* 05A8 */ lwc1   $f10, 0x5C($sp)
/* 05AC */ swc1   $f18, 0x54($sp)
/* 05B0 */ lwc1   $f4, 0x10($s0)
/* 05B4 */ add.s  $f8, $f16, $f4
/* 05B8 */ swc1   $f8, 0x58($sp)
/* 05BC */ lwc1   $f6, 0x14($s0)
/* 05C0 */ add.s  $f18, $f10, $f6
/* 05C4 */ jalr   $t9
/* 05C8 */ swc1   $f18, 0x5C($sp)
/* 05CC */ lw     $gp, 0x28($sp)
/* 05D0 */ addiu  $a0, $sp, 0x54
/* 05D4 */ addiu  $a1, $sp, 0x44
/* 05D8 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 05DC */ jalr   $t9
/* 05E0 */ nop
/* 05E4 */ lw     $gp, 0x28($sp)
/* 05E8 */ addiu  $a0, $sp, 0x4C
/* 05EC */ addiu  $a1, $sp, 0x44
/* 05F0 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 05F4 */ addiu  $a2, $sp, 0x3C
/* 05F8 */ or     $a3, $zero, $zero
/* 05FC */ jalr   $t9
/* 0600 */ sw     $zero, 0x10($sp)
/* 0604 */ bnez   $v0, .L68C
/* 0608 */ lw     $gp, 0x28($sp)
/* 060C */ lw     $t9, GOT_voxCellToWorld($gp)
/* 0610 */ addiu  $a0, $sp, 0x54
/* 0614 */ addiu  $a1, $sp, 0x3C
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lwc1   $f16, 0x54($sp)
/* 0624 */ lwc1   $f4, 0xC($s0)
/* 0628 */ lwc1   $f10, 0x58($sp)
/* 062C */ lw     $gp, 0x28($sp)
/* 0630 */ sub.s  $f8, $f16, $f4
/* 0634 */ lwc1   $f16, 0x5C($sp)
/* 0638 */ lw     $t9, GOT_sqrtf($gp)
/* 063C */ swc1   $f8, 0x60($sp)
/* 0640 */ lwc1   $f6, 0x10($s0)
/* 0644 */ sub.s  $f18, $f10, $f6
/* 0648 */ mul.s  $f6, $f8, $f8
/* 064C */ swc1   $f18, 0x64($sp)
/* 0650 */ lwc1   $f4, 0x14($s0)
/* 0654 */ sub.s  $f10, $f16, $f4
/* 0658 */ mul.s  $f16, $f18, $f18
/* 065C */ swc1   $f10, 0x68($sp)
/* 0660 */ mul.s  $f8, $f10, $f10
/* 0664 */ add.s  $f4, $f6, $f16
/* 0668 */ jalr   $t9
/* 066C */ add.s  $f12, $f8, $f4
/* 0670 */ lwc1   $f18, 0x94($sp)
/* 0674 */ lw     $gp, 0x28($sp)
/* 0678 */ div.s  $f6, $f0, $f18
/* 067C */ trunc.w.s $f16, $f6
/* 0680 */ mfc1   $t9, $f16
/* 0684 */ b      .L694
/* 0688 */ sw     $t9, 0xC($s1)
.L68C:
/* 068C */ addiu  $t0, $zero, 0x258
/* 0690 */ sw     $t0, 0xC($s1)
.L694:
/* 0694 */ lw     $a0, 0x0($s1)
/* 0698 */ beqz   $a0, .L6B4
/* 069C */ nop
/* 06A0 */ lw     $t9, GOT_objFreeObject($gp)
/* 06A4 */ jalr   $t9
/* 06A8 */ nop
/* 06AC */ lw     $gp, 0x28($sp)
/* 06B0 */ sw     $zero, 0x0($s1)
.L6B4:
/* 06B4 */ lw     $t9, GOT_text($gp)
/* 06B8 */ or     $a0, $s0, $zero
/* 06BC */ addiu  $a1, $zero, 0x267
/* 06C0 */ addiu  $t9, $t9, %lo(DBbullet_createLight)
/* 06C4 */ jalr   $t9
/* 06C8 */ nop
/* 06CC */ lw     $gp, 0x28($sp)
/* 06D0 */ beqz   $v0, .L6F8
/* 06D4 */ sw     $v0, 0x0($s1)
/* 06D8 */ lwc1   $f10, 0x24($s0)
/* 06DC */ swc1   $f10, 0x24($v0)
/* 06E0 */ lw     $t2, 0x0($s1)
/* 06E4 */ lwc1   $f8, 0x28($s0)
/* 06E8 */ swc1   $f8, 0x28($t2)
/* 06EC */ lw     $t3, 0x0($s1)
/* 06F0 */ lwc1   $f4, 0x2C($s0)
/* 06F4 */ swc1   $f4, 0x2C($t3)
.L6F8:
/* 06F8 */ lw     $t5, 0x50($s0)
/* 06FC */ addiu  $t4, $zero, 0xFF
/* 0700 */ sb     $t4, 0x36($s0)
/* 0704 */ lwc1   $f18, 0x4($t5)
/* 0708 */ swc1   $f18, 0x8($s0)
/* 070C */ lw     $ra, 0x2C($sp)
/* 0710 */ lw     $s0, 0x20($sp)
/* 0714 */ lw     $s1, 0x24($sp)
/* 0718 */ jr     $ra
/* 071C */ addiu  $sp, $sp, 0x88

# export 9; sets flag 1 and deletes the bullet at once if it is free
# export 9
glabel DBbullet_release
/* 0720 */ lui    $gp, 0x0
/* 0724 */ ori    $gp, $gp, 0x0
/* 0728 */ nop
/* 072C */ addiu  $sp, $sp, -0x20
/* 0730 */ sw     $ra, 0x1C($sp)
/* 0734 */ sw     $gp, 0x18($sp)
/* 0738 */ lw     $v0, 0xB8($a0)
/* 073C */ lbu    $t6, 0x9($v0)
/* 0740 */ lbu    $t8, 0x8($v0)
/* 0744 */ ori    $t7, $t6, 0x1
/* 0748 */ bnez   $t8, .L760
/* 074C */ sb     $t7, 0x9($v0)
/* 0750 */ lw     $t9, GOT_objFreeObject($gp)
/* 0754 */ jalr   $t9
/* 0758 */ nop
/* 075C */ lw     $gp, 0x18($sp)
.L760:
/* 0760 */ lw     $ra, 0x1C($sp)
/* 0764 */ addiu  $sp, $sp, 0x20
/* 0768 */ jr     $ra
/* 076C */ nop

# export 10; state 2 (flying) to 1 (exploding)
# export 10
glabel DBbullet_startExplosion
/* 0770 */ lw     $v0, 0xB8($a0)
/* 0774 */ addiu  $at, $zero, 0x2
/* 0778 */ addiu  $t7, $zero, 0x1
/* 077C */ lbu    $t6, 0x8($v0)
/* 0780 */ bne    $t6, $at, .L78C
/* 0784 */ nop
/* 0788 */ sb     $t7, 0x8($v0)
.L78C:
/* 078C */ jr     $ra
/* 0790 */ nop

# state 1: grows, burst particles, fades the light; 1 when over after 128 frames
glabel DBbullet_explode
/* 0794 */ lui    $gp, 0x0
/* 0798 */ ori    $gp, $gp, 0x0
/* 079C */ nop
/* 07A0 */ addiu  $sp, $sp, -0x38
/* 07A4 */ sw     $s3, 0x28($sp)
/* 07A8 */ or     $s3, $a0, $zero
/* 07AC */ sw     $ra, 0x34($sp)
/* 07B0 */ sw     $gp, 0x30($sp)
/* 07B4 */ sw     $s4, 0x2C($sp)
/* 07B8 */ sw     $s2, 0x24($sp)
/* 07BC */ sw     $s1, 0x20($sp)
/* 07C0 */ sw     $s0, 0x1C($sp)
/* 07C4 */ lw     $at, GOT_ro($gp)
/* 07C8 */ lwc1   $f4, 0x8($s3)
/* 07CC */ lw     $s4, 0xB8($s3)
/* 07D0 */ lwc1   $f6, %lo(ro_0)($at)
/* 07D4 */ or     $s0, $zero, $zero
/* 07D8 */ addiu  $s2, $zero, 0x7
/* 07DC */ add.s  $f8, $f4, $f6
/* 07E0 */ swc1   $f8, 0x8($s3)
/* 07E4 */ lw     $v0, 0xC($s4)
/* 07E8 */ bnez   $v0, .L874
/* 07EC */ nop
/* 07F0 */ lw     $s1, GOT_gDLL_partfx($gp)
.L7F4:
/* 07F4 */ lw     $t7, 0x0($s1)
/* 07F8 */ addiu  $t6, $zero, -0x1
/* 07FC */ sw     $t6, 0x10($sp)
/* 0800 */ sw     $zero, 0x14($sp)
/* 0804 */ lw     $t8, 0x0($t7)
/* 0808 */ or     $a0, $s3, $zero
/* 080C */ addiu  $a1, $zero, 0x340
/* 0810 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0814 */ or     $a2, $zero, $zero
/* 0818 */ addiu  $a3, $zero, 0x1
/* 081C */ jalr   $t9
/* 0820 */ nop
/* 0824 */ addiu  $s0, $s0, 0x1
/* 0828 */ bne    $s0, $s2, .L7F4
/* 082C */ lw     $gp, 0x30($sp)
/* 0830 */ lw     $a0, 0x4($s4)
/* 0834 */ beqz   $a0, .L85C
/* 0838 */ nop
/* 083C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0840 */ lw     $t0, 0x0($t0)
/* 0844 */ lw     $t1, 0x0($t0)
/* 0848 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x30($sp)
/* 0858 */ sw     $zero, 0x4($s4)
.L85C:
/* 085C */ lw     $t9, GOT_objHitsOff($gp)
/* 0860 */ or     $a0, $s3, $zero
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ lw     $gp, 0x30($sp)
/* 0870 */ lw     $v0, 0xC($s4)
.L874:
/* 0874 */ lw     $t2, GOT_D_8008C950($gp)
/* 0878 */ lbu    $t2, 0x0($t2)
/* 087C */ addu   $t3, $v0, $t2
/* 0880 */ slti   $at, $t3, 0x81
/* 0884 */ sw     $t3, 0xC($s4)
/* 0888 */ bnez   $at, .L898
/* 088C */ or     $v0, $t3, $zero
/* 0890 */ b      .L934
/* 0894 */ addiu  $v0, $zero, 0x1
.L898:
/* 0898 */ mtc1   $v0, $f10
/* 089C */ lui    $at, 0x4280
/* 08A0 */ mtc1   $at, $f18
/* 08A4 */ cvt.s.w $f16, $f10
/* 08A8 */ lui    $at, 0x437F
/* 08AC */ mtc1   $at, $f6
/* 08B0 */ addiu  $t6, $zero, 0xFF
/* 08B4 */ div.s  $f4, $f16, $f18
/* 08B8 */ mul.s  $f8, $f4, $f6
/* 08BC */ trunc.w.s $f10, $f8
/* 08C0 */ mfc1   $t5, $f10
/* 08C4 */ nop
/* 08C8 */ subu   $v1, $t6, $t5
/* 08CC */ bltzl  $v1, .L910
/* 08D0 */ lw     $a0, 0x0($s4)
/* 08D4 */ sb     $v1, 0x36($s3)
/* 08D8 */ lw     $a0, 0x0($s4)
/* 08DC */ beql   $a0, $zero, .L934
/* 08E0 */ or     $v0, $zero, $zero
/* 08E4 */ mtc1   $v1, $f16
/* 08E8 */ lw     $t7, 0x68($a0)
/* 08EC */ cvt.s.w $f16, $f16
/* 08F0 */ lw     $t8, 0x0($t7)
/* 08F4 */ lw     $t9, 0x24($t8)
/* 08F8 */ mfc1   $a1, $f16
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ b      .L930
/* 0908 */ lw     $gp, 0x30($sp)
/* 090C */ lw     $a0, 0x0($s4)
.L910:
/* 0910 */ beql   $a0, $zero, .L930
/* 0914 */ sb     $zero, 0x36($s3)
/* 0918 */ lw     $t9, GOT_objFreeObject($gp)
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $gp, 0x30($sp)
/* 0928 */ sw     $zero, 0x0($s4)
/* 092C */ sb     $zero, 0x36($s3)
.L930:
/* 0930 */ or     $v0, $zero, $zero
.L934:
/* 0934 */ lw     $ra, 0x34($sp)
/* 0938 */ lw     $s0, 0x1C($sp)
/* 093C */ lw     $s1, 0x20($sp)
/* 0940 */ lw     $s2, 0x24($sp)
/* 0944 */ lw     $s3, 0x28($sp)
/* 0948 */ lw     $s4, 0x2C($sp)
/* 094C */ jr     $ra
/* 0950 */ addiu  $sp, $sp, 0x38

# creates an LFXEmitter (0x263)
glabel DBbullet_createLight
/* 0954 */ lui    $gp, 0x0
/* 0958 */ ori    $gp, $gp, 0x0
/* 095C */ nop
/* 0960 */ addiu  $sp, $sp, -0x28
/* 0964 */ sw     $s0, 0x1C($sp)
/* 0968 */ or     $s0, $a0, $zero
/* 096C */ sw     $ra, 0x24($sp)
/* 0970 */ sw     $gp, 0x20($sp)
/* 0974 */ sw     $a1, 0x2C($sp)
/* 0978 */ lw     $t9, GOT_objNewPlacement($gp)
/* 097C */ addiu  $a0, $zero, 0x28
/* 0980 */ addiu  $a1, $zero, 0x263
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ lw     $gp, 0x20($sp)
/* 0990 */ addiu  $t6, $zero, 0x2
/* 0994 */ sb     $t6, 0x4($v0)
/* 0998 */ lwc1   $f4, 0xC($s0)
/* 099C */ addiu  $t8, $zero, -0x1
/* 09A0 */ or     $a0, $v0, $zero
/* 09A4 */ swc1   $f4, 0x8($v0)
/* 09A8 */ lwc1   $f6, 0x10($s0)
/* 09AC */ addiu  $a1, $zero, 0x5
/* 09B0 */ addiu  $a3, $zero, -0x1
/* 09B4 */ swc1   $f6, 0xC($v0)
/* 09B8 */ lwc1   $f8, 0x14($s0)
/* 09BC */ swc1   $f8, 0x10($v0)
/* 09C0 */ lw     $t7, 0x2C($sp)
/* 09C4 */ sh     $t8, 0x22($v0)
/* 09C8 */ sh     $t7, 0x1E($v0)
/* 09CC */ lw     $t9, 0x30($s0)
/* 09D0 */ lb     $a2, 0xAC($s0)
/* 09D4 */ sw     $t9, 0x10($sp)
/* 09D8 */ lw     $t9, GOT_objSetupObject($gp)
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ lw     $gp, 0x20($sp)
/* 09E8 */ lw     $ra, 0x24($sp)
/* 09EC */ lw     $s0, 0x1C($sp)
/* 09F0 */ addiu  $sp, $sp, 0x28
/* 09F4 */ jr     $ra
/* 09F8 */ nop

# steps through the texture frames between two numbers
glabel DBbullet_playFrames
/* 09FC */ lui    $gp, 0x0
/* 0A00 */ ori    $gp, $gp, 0x0
/* 0A04 */ nop
/* 0A08 */ addiu  $sp, $sp, -0x20
/* 0A0C */ sw     $ra, 0x1C($sp)
/* 0A10 */ sw     $gp, 0x18($sp)
/* 0A14 */ sw     $a2, 0x28($sp)
/* 0A18 */ sw     $a3, 0x2C($sp)
/* 0A1C */ lw     $t9, GOT_objFindTexture($gp)
/* 0A20 */ or     $a2, $zero, $zero
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ beqz   $v0, .LA6C
/* 0A30 */ lw     $gp, 0x18($sp)
/* 0A34 */ lw     $t7, GOT_D_8008C950($gp)
/* 0A38 */ lw     $t6, 0x0($v0)
/* 0A3C */ lw     $t9, 0x28($sp)
/* 0A40 */ lbu    $t7, 0x0($t7)
/* 0A44 */ sll    $t0, $t9, 8
/* 0A48 */ sll    $t8, $t7, 4
/* 0A4C */ addu   $v1, $t6, $t8
/* 0A50 */ slt    $at, $t0, $v1
/* 0A54 */ beql   $at, $zero, .LA6C
/* 0A58 */ sw     $v1, 0x0($v0)
/* 0A5C */ lw     $v1, 0x2C($sp)
/* 0A60 */ sll    $t1, $v1, 8
/* 0A64 */ or     $v1, $t1, $zero
/* 0A68 */ sw     $v1, 0x0($v0)
.LA6C:
/* 0A6C */ lw     $ra, 0x1C($sp)
/* 0A70 */ addiu  $sp, $sp, 0x20
/* 0A74 */ jr     $ra
/* 0A78 */ nop
/* 0A7C */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
