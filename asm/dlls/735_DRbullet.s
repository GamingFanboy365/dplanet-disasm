# DLL 735 (id 0x820E): DRbullet (objects: DRbullet)
# text 0xAD0, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 11, 1, 1
dll_ctor   DRbullet_ctor
dll_dtor   DRbullet_dtor
dll_export DRbullet_setup  # 0
dll_export DRbullet_control  # 1
dll_export DRbullet_update  # 2
dll_export DRbullet_print  # 3
dll_export DRbullet_free  # 4
dll_export DRbullet_getModelFlags  # 5
dll_export DRbullet_getStateSize  # 6
dll_export DRbullet_isFree  # 7
dll_export DRbullet_fire  # 8
dll_export DRbullet_release  # 9
dll_export DRbullet_startExplosion  # 10
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import objMove, 0x14
got_import D_8008C950, 0x18
got_import gDLL_amsfx, 0x1C
got_import objHitsOff, 0x20
got_import objGetPlayer, 0x24
got_import objDrawModel, 0x28
got_import objFreeObject, 0x2C
got_import sqrtf, 0x30
got_import arctan2f, 0x34
got_import objHitsOn, 0x38
got_import voxWorldToCell, 0x3C
got_import voxLineOfSight, 0x40
got_import voxCellToWorld, 0x44
got_import gDLL_partfx, 0x48
got_import objNewPlacement, 0x4C
got_import objSetupObject, 0x50
dll_gp_relocs
    .word DRbullet_setup
    .word DRbullet_control
    .word DRbullet_print
    .word DRbullet_free
    .word DRbullet_fire
    .word DRbullet_release
    .word DRbullet_explode
    .word DRbullet_createGlow
dll_data_relocs
dll_got_end

dll_text

glabel DRbullet_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DRbullet_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DRbullet_setup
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
/* 00DC */ beql   $a2, $zero, .LF4
/* 00E0 */ sb     $zero, 0x8($v0)
/* 00E4 */ lw     $t5, 0x30($a2)
/* 00E8 */ ori    $t6, $t5, 0xA10
/* 00EC */ sw     $t6, 0x30($a2)
/* 00F0 */ sb     $zero, 0x8($v0)
.LF4:
/* 00F4 */ sb     $zero, 0x9($v0)
/* 00F8 */ sw     $zero, 0xC($v0)
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 1
glabel DRbullet_control
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x38
/* 0114 */ sw     $s0, 0x24($sp)
/* 0118 */ or     $s0, $a0, $zero
/* 011C */ sw     $ra, 0x2C($sp)
/* 0120 */ sw     $gp, 0x28($sp)
/* 0124 */ lw     $t0, 0xB8($s0)
/* 0128 */ addiu  $at, $zero, 0x1
/* 012C */ lbu    $v0, 0x8($t0)
/* 0130 */ beql   $v0, $zero, .L280
/* 0134 */ lw     $t1, 0x4($t0)
/* 0138 */ beq    $v0, $at, .L238
/* 013C */ addiu  $at, $zero, 0x2
/* 0140 */ bnel   $v0, $at, .L280
/* 0144 */ lw     $t1, 0x4($t0)
/* 0148 */ lw     $at, GOT_D_8008C958($gp)
/* 014C */ lwc1   $f4, 0x24($s0)
/* 0150 */ lwc1   $f8, 0x28($s0)
/* 0154 */ lwc1   $f0, 0x0($at)
/* 0158 */ lwc1   $f16, 0x2C($s0)
/* 015C */ lw     $t9, GOT_objMove($gp)
/* 0160 */ mul.s  $f6, $f4, $f0
/* 0164 */ sw     $t0, 0x34($sp)
/* 0168 */ or     $a0, $s0, $zero
/* 016C */ mul.s  $f10, $f8, $f0
/* 0170 */ nop
/* 0174 */ mul.s  $f18, $f16, $f0
/* 0178 */ mfc1   $a1, $f6
/* 017C */ mfc1   $a2, $f10
/* 0180 */ mfc1   $a3, $f18
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x28($sp)
/* 0190 */ lw     $t0, 0x34($sp)
/* 0194 */ addiu  $t3, $zero, 0x1
/* 0198 */ lw     $t7, GOT_D_8008C950($gp)
/* 019C */ lw     $t6, 0xC($t0)
/* 01A0 */ lbu    $t7, 0x0($t7)
/* 01A4 */ subu   $t9, $t6, $t7
/* 01A8 */ bltz   $t9, .L1C4
/* 01AC */ sw     $t9, 0xC($t0)
/* 01B0 */ lw     $v1, 0x54($s0)
/* 01B4 */ lh     $t1, 0x58($v1)
/* 01B8 */ andi   $t2, $t1, 0x8
/* 01BC */ beql   $t2, $zero, .L228
/* 01C0 */ addiu  $v0, $zero, 0x10
.L1C4:
/* 01C4 */ sb     $t3, 0x8($t0)
/* 01C8 */ sw     $zero, 0xC($t0)
/* 01CC */ lw     $v1, 0x54($s0)
/* 01D0 */ lh     $t4, 0x58($v1)
/* 01D4 */ andi   $t5, $t4, 0x8
/* 01D8 */ beql   $t5, $zero, .L228
/* 01DC */ addiu  $v0, $zero, 0x10
/* 01E0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 01E4 */ sw     $zero, 0x10($sp)
/* 01E8 */ sw     $zero, 0x14($sp)
/* 01EC */ lw     $t6, 0x0($t6)
/* 01F0 */ sw     $zero, 0x18($sp)
/* 01F4 */ sw     $t0, 0x34($sp)
/* 01F8 */ lw     $t7, 0x0($t6)
/* 01FC */ or     $a0, $s0, $zero
/* 0200 */ addiu  $a1, $zero, 0x851
/* 0204 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0208 */ addiu  $a2, $zero, 0x7F
/* 020C */ or     $a3, $zero, $zero
/* 0210 */ jalr   $t9
/* 0214 */ nop
/* 0218 */ lw     $gp, 0x28($sp)
/* 021C */ lw     $t0, 0x34($sp)
/* 0220 */ lw     $v1, 0x54($s0)
/* 0224 */ addiu  $v0, $zero, 0x10
.L228:
/* 0228 */ sw     $v0, 0x44($v1)
/* 022C */ lw     $t8, 0x54($s0)
/* 0230 */ b      .L27C
/* 0234 */ sw     $v0, 0x40($t8)
.L238:
/* 0238 */ lw     $t9, GOT_text($gp)
/* 023C */ or     $a0, $s0, $zero
/* 0240 */ sw     $t0, 0x34($sp)
/* 0244 */ addiu  $t9, $t9, %lo(DRbullet_explode)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ beqz   $v0, .L27C
/* 0258 */ lw     $t0, 0x34($sp)
/* 025C */ lw     $t9, GOT_objHitsOff($gp)
/* 0260 */ or     $a0, $s0, $zero
/* 0264 */ sw     $t0, 0x34($sp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $t0, 0x34($sp)
/* 0274 */ lw     $gp, 0x28($sp)
/* 0278 */ sb     $zero, 0x8($t0)
.L27C:
/* 027C */ lw     $t1, 0x4($t0)
.L280:
/* 0280 */ beql   $t1, $zero, .L2D0
/* 0284 */ lw     $ra, 0x2C($sp)
/* 0288 */ lw     $t9, GOT_objGetPlayer($gp)
/* 028C */ sw     $t0, 0x34($sp)
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x28($sp)
/* 029C */ lw     $t0, 0x34($sp)
/* 02A0 */ or     $a1, $s0, $zero
/* 02A4 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 02A8 */ or     $a2, $v0, $zero
/* 02AC */ lui    $a3, 0x4316
/* 02B0 */ lw     $t2, 0x0($t2)
/* 02B4 */ lw     $a0, 0x4($t0)
/* 02B8 */ lw     $t3, 0x0($t2)
/* 02BC */ lw     $t9, 0x48($t3)  # gDLL_amsfx[17]
/* 02C0 */ jalr   $t9
/* 02C4 */ nop
/* 02C8 */ lw     $gp, 0x28($sp)
/* 02CC */ lw     $ra, 0x2C($sp)
.L2D0:
/* 02D0 */ lw     $s0, 0x24($sp)
/* 02D4 */ addiu  $sp, $sp, 0x38
/* 02D8 */ jr     $ra
/* 02DC */ nop

# export 2
glabel DRbullet_update
/* 02E0 */ sw     $a0, 0x0($sp)
/* 02E4 */ jr     $ra
/* 02E8 */ nop

# export 3
glabel DRbullet_print
/* 02EC */ lui    $gp, 0x0
/* 02F0 */ ori    $gp, $gp, 0x0
/* 02F4 */ nop
/* 02F8 */ addiu  $sp, $sp, -0x28
/* 02FC */ sw     $ra, 0x24($sp)
/* 0300 */ sw     $gp, 0x20($sp)
/* 0304 */ lb     $t6, 0x3F($sp)
/* 0308 */ lw     $v0, 0xB8($a0)
/* 030C */ beql   $t6, $zero, .L344
/* 0310 */ lw     $ra, 0x24($sp)
/* 0314 */ lbu    $t7, 0x8($v0)
/* 0318 */ lw     $t8, 0x38($sp)
/* 031C */ lui    $at, 0x3F80
/* 0320 */ beql   $t7, $zero, .L344
/* 0324 */ lw     $ra, 0x24($sp)
/* 0328 */ lw     $t9, GOT_objDrawModel($gp)
/* 032C */ mtc1   $at, $f18
/* 0330 */ sw     $t8, 0x10($sp)
/* 0334 */ jalr   $t9
/* 0338 */ swc1   $f18, 0x14($sp)
/* 033C */ lw     $gp, 0x20($sp)
/* 0340 */ lw     $ra, 0x24($sp)
.L344:
/* 0344 */ addiu  $sp, $sp, 0x28
/* 0348 */ jr     $ra
/* 034C */ nop

# export 4
glabel DRbullet_free
/* 0350 */ lui    $gp, 0x0
/* 0354 */ ori    $gp, $gp, 0x0
/* 0358 */ nop
/* 035C */ addiu  $sp, $sp, -0x20
/* 0360 */ sw     $ra, 0x1C($sp)
/* 0364 */ sw     $gp, 0x18($sp)
/* 0368 */ sw     $a1, 0x24($sp)
/* 036C */ lw     $v0, 0xB8($a0)
/* 0370 */ lw     $a1, 0x0($v0)
/* 0374 */ beql   $a1, $zero, .L394
/* 0378 */ lw     $ra, 0x1C($sp)
/* 037C */ lw     $t9, GOT_objFreeObject($gp)
/* 0380 */ or     $a0, $a1, $zero
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ lw     $ra, 0x1C($sp)
.L394:
/* 0394 */ addiu  $sp, $sp, 0x20
/* 0398 */ jr     $ra
/* 039C */ nop

# export 5
glabel DRbullet_getModelFlags
/* 03A0 */ sw     $a0, 0x0($sp)
/* 03A4 */ addiu  $v0, $zero, 0x2
/* 03A8 */ jr     $ra
/* 03AC */ nop

# export 6
glabel DRbullet_getStateSize
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ sw     $a1, 0x4($sp)
/* 03B8 */ addiu  $v0, $zero, 0x10
/* 03BC */ jr     $ra
/* 03C0 */ nop

# true when its state is 0 (not flying)
# export 7
glabel DRbullet_isFree
/* 03C4 */ lw     $v1, 0xB8($a0)
/* 03C8 */ lbu    $v0, 0x8($v1)
/* 03CC */ sltiu  $t6, $v0, 0x1
/* 03D0 */ or     $v0, $t6, $zero
/* 03D4 */ jr     $ra
/* 03D8 */ nop

# speed from one point to another, sound, range by line of sight, creates its glow
# export 8
glabel DRbullet_fire
/* 03DC */ lui    $gp, 0x0
/* 03E0 */ ori    $gp, $gp, 0x0
/* 03E4 */ nop
/* 03E8 */ addiu  $sp, $sp, -0x90
/* 03EC */ sw     $s0, 0x28($sp)
/* 03F0 */ or     $s0, $a0, $zero
/* 03F4 */ sw     $ra, 0x34($sp)
/* 03F8 */ sw     $gp, 0x30($sp)
/* 03FC */ sw     $s1, 0x2C($sp)
/* 0400 */ sw     $a3, 0x9C($sp)
/* 0404 */ lwc1   $f4, 0xC($a2)
/* 0408 */ lwc1   $f6, 0xC($a1)
/* 040C */ lw     $s1, 0xB8($s0)
/* 0410 */ lw     $t9, GOT_sqrtf($gp)
/* 0414 */ sub.s  $f8, $f4, $f6
/* 0418 */ swc1   $f8, 0x74($sp)
/* 041C */ lwc1   $f16, 0x10($a1)
/* 0420 */ lwc1   $f10, 0x10($a2)
/* 0424 */ sub.s  $f18, $f10, $f16
/* 0428 */ lwc1   $f10, 0x74($sp)
/* 042C */ swc1   $f18, 0x78($sp)
/* 0430 */ lwc1   $f6, 0x14($a1)
/* 0434 */ lwc1   $f4, 0x14($a2)
/* 0438 */ mul.s  $f16, $f10, $f10
/* 043C */ lwc1   $f18, 0x78($sp)
/* 0440 */ sub.s  $f8, $f4, $f6
/* 0444 */ sw     $a1, 0x94($sp)
/* 0448 */ mul.s  $f4, $f18, $f18
/* 044C */ swc1   $f8, 0x7C($sp)
/* 0450 */ lwc1   $f8, 0x7C($sp)
/* 0454 */ mul.s  $f10, $f8, $f8
/* 0458 */ add.s  $f6, $f16, $f4
/* 045C */ jalr   $t9
/* 0460 */ add.s  $f12, $f10, $f6
/* 0464 */ lwc1   $f18, 0x9C($sp)
/* 0468 */ mtc1   $zero, $f16
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ div.s  $f2, $f0, $f18
/* 0474 */ lw     $a1, 0x94($sp)
/* 0478 */ c.eq.s $f16, $f2
/* 047C */ nop
/* 0480 */ bc1tl  .L4B0
/* 0484 */ lwc1   $f4, 0xC($a1)
/* 0488 */ lwc1   $f4, 0x74($sp)
/* 048C */ lwc1   $f10, 0x78($sp)
/* 0490 */ lwc1   $f18, 0x7C($sp)
/* 0494 */ div.s  $f8, $f4, $f2
/* 0498 */ div.s  $f6, $f10, $f2
/* 049C */ swc1   $f8, 0x74($sp)
/* 04A0 */ div.s  $f16, $f18, $f2
/* 04A4 */ swc1   $f6, 0x78($sp)
/* 04A8 */ swc1   $f16, 0x7C($sp)
/* 04AC */ lwc1   $f4, 0xC($a1)
.L4B0:
/* 04B0 */ swc1   $f4, 0xC($s0)
/* 04B4 */ lwc1   $f8, 0x10($a1)
/* 04B8 */ swc1   $f8, 0x10($s0)
/* 04BC */ lwc1   $f10, 0x14($a1)
/* 04C0 */ swc1   $f10, 0x14($s0)
/* 04C4 */ lwc1   $f6, 0x74($sp)
/* 04C8 */ swc1   $f6, 0x24($s0)
/* 04CC */ lwc1   $f18, 0x78($sp)
/* 04D0 */ lwc1   $f0, 0x24($s0)
/* 04D4 */ swc1   $f18, 0x28($s0)
/* 04D8 */ lwc1   $f16, 0x7C($sp)
/* 04DC */ mul.s  $f4, $f0, $f0
/* 04E0 */ swc1   $f16, 0x2C($s0)
/* 04E4 */ lwc1   $f2, 0x2C($s0)
/* 04E8 */ lw     $t9, GOT_sqrtf($gp)
/* 04EC */ mul.s  $f8, $f2, $f2
/* 04F0 */ jalr   $t9
/* 04F4 */ add.s  $f12, $f4, $f8
/* 04F8 */ lw     $gp, 0x30($sp)
/* 04FC */ swc1   $f0, 0x84($sp)
/* 0500 */ lwc1   $f14, 0x2C($s0)
/* 0504 */ lw     $t9, GOT_arctan2f($gp)
/* 0508 */ lwc1   $f12, 0x24($s0)
/* 050C */ jalr   $t9
/* 0510 */ nop
/* 0514 */ lw     $gp, 0x30($sp)
/* 0518 */ sh     $v0, 0x0($s0)
/* 051C */ lwc1   $f14, 0x84($sp)
/* 0520 */ lw     $t9, GOT_arctan2f($gp)
/* 0524 */ lwc1   $f12, 0x28($s0)
/* 0528 */ jalr   $t9
/* 052C */ nop
/* 0530 */ lw     $gp, 0x30($sp)
/* 0534 */ negu   $t6, $v0
/* 0538 */ sh     $t6, 0x2($s0)
/* 053C */ sh     $zero, 0x4($s0)
/* 0540 */ lw     $t9, GOT_objHitsOn($gp)
/* 0544 */ or     $a0, $s0, $zero
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x30($sp)
/* 0554 */ addiu  $t7, $zero, 0x2
/* 0558 */ sb     $t7, 0x8($s1)
/* 055C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0560 */ sw     $zero, 0x18($sp)
/* 0564 */ sw     $zero, 0x14($sp)
/* 0568 */ lw     $t8, 0x0($t8)
/* 056C */ sw     $zero, 0x10($sp)
/* 0570 */ or     $a0, $s0, $zero
/* 0574 */ lw     $t9, 0x0($t8)
/* 0578 */ addiu  $a1, $zero, 0x927
/* 057C */ addiu  $a2, $zero, 0x7F
/* 0580 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0584 */ addiu  $a3, $s1, 0x4
/* 0588 */ jalr   $t9
/* 058C */ nop
/* 0590 */ lui    $at, 0x4416
/* 0594 */ mtc1   $at, $f0
/* 0598 */ lwc1   $f10, 0x24($s0)
/* 059C */ lw     $gp, 0x30($sp)
/* 05A0 */ addiu  $a0, $s0, 0xC
/* 05A4 */ mul.s  $f6, $f10, $f0
/* 05A8 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 05AC */ addiu  $a1, $sp, 0x54
/* 05B0 */ swc1   $f6, 0x5C($sp)
/* 05B4 */ lwc1   $f18, 0x28($s0)
/* 05B8 */ lwc1   $f10, 0x5C($sp)
/* 05BC */ mul.s  $f16, $f18, $f0
/* 05C0 */ swc1   $f16, 0x60($sp)
/* 05C4 */ lwc1   $f4, 0x2C($s0)
/* 05C8 */ lwc1   $f16, 0x60($sp)
/* 05CC */ mul.s  $f8, $f4, $f0
/* 05D0 */ swc1   $f8, 0x64($sp)
/* 05D4 */ lwc1   $f6, 0xC($s0)
/* 05D8 */ add.s  $f18, $f10, $f6
/* 05DC */ lwc1   $f10, 0x64($sp)
/* 05E0 */ swc1   $f18, 0x5C($sp)
/* 05E4 */ lwc1   $f4, 0x10($s0)
/* 05E8 */ add.s  $f8, $f16, $f4
/* 05EC */ swc1   $f8, 0x60($sp)
/* 05F0 */ lwc1   $f6, 0x14($s0)
/* 05F4 */ add.s  $f18, $f10, $f6
/* 05F8 */ jalr   $t9
/* 05FC */ swc1   $f18, 0x64($sp)
/* 0600 */ lw     $gp, 0x30($sp)
/* 0604 */ addiu  $a0, $sp, 0x5C
/* 0608 */ addiu  $a1, $sp, 0x4C
/* 060C */ lw     $t9, GOT_voxWorldToCell($gp)
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $gp, 0x30($sp)
/* 061C */ addiu  $a0, $sp, 0x54
/* 0620 */ addiu  $a1, $sp, 0x4C
/* 0624 */ lw     $t9, GOT_voxLineOfSight($gp)
/* 0628 */ addiu  $a2, $sp, 0x44
/* 062C */ or     $a3, $zero, $zero
/* 0630 */ jalr   $t9
/* 0634 */ sw     $zero, 0x10($sp)
/* 0638 */ bnez   $v0, .L6C0
/* 063C */ lw     $gp, 0x30($sp)
/* 0640 */ lw     $t9, GOT_voxCellToWorld($gp)
/* 0644 */ addiu  $a0, $sp, 0x5C
/* 0648 */ addiu  $a1, $sp, 0x44
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lwc1   $f16, 0x5C($sp)
/* 0658 */ lwc1   $f4, 0xC($s0)
/* 065C */ lwc1   $f10, 0x60($sp)
/* 0660 */ lw     $gp, 0x30($sp)
/* 0664 */ sub.s  $f8, $f16, $f4
/* 0668 */ lwc1   $f16, 0x64($sp)
/* 066C */ lw     $t9, GOT_sqrtf($gp)
/* 0670 */ swc1   $f8, 0x68($sp)
/* 0674 */ lwc1   $f6, 0x10($s0)
/* 0678 */ sub.s  $f18, $f10, $f6
/* 067C */ mul.s  $f6, $f8, $f8
/* 0680 */ swc1   $f18, 0x6C($sp)
/* 0684 */ lwc1   $f4, 0x14($s0)
/* 0688 */ sub.s  $f10, $f16, $f4
/* 068C */ mul.s  $f16, $f18, $f18
/* 0690 */ swc1   $f10, 0x70($sp)
/* 0694 */ mul.s  $f8, $f10, $f10
/* 0698 */ add.s  $f4, $f6, $f16
/* 069C */ jalr   $t9
/* 06A0 */ add.s  $f12, $f8, $f4
/* 06A4 */ lwc1   $f18, 0x9C($sp)
/* 06A8 */ lw     $gp, 0x30($sp)
/* 06AC */ div.s  $f6, $f0, $f18
/* 06B0 */ trunc.w.s $f16, $f6
/* 06B4 */ mfc1   $t1, $f16
/* 06B8 */ b      .L6C8
/* 06BC */ sw     $t1, 0xC($s1)
.L6C0:
/* 06C0 */ addiu  $t2, $zero, 0x258
/* 06C4 */ sw     $t2, 0xC($s1)
.L6C8:
/* 06C8 */ lw     $a0, 0x0($s1)
/* 06CC */ beqz   $a0, .L6E4
/* 06D0 */ nop
/* 06D4 */ lw     $t9, GOT_objFreeObject($gp)
/* 06D8 */ jalr   $t9
/* 06DC */ nop
/* 06E0 */ lw     $gp, 0x30($sp)
.L6E4:
/* 06E4 */ lw     $t9, GOT_text($gp)
/* 06E8 */ or     $a0, $s0, $zero
/* 06EC */ addiu  $a1, $zero, 0x24B
/* 06F0 */ addiu  $t9, $t9, %lo(DRbullet_createGlow)
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ lw     $gp, 0x30($sp)
/* 0700 */ beqz   $v0, .L728
/* 0704 */ sw     $v0, 0x0($s1)
/* 0708 */ lwc1   $f10, 0x24($s0)
/* 070C */ swc1   $f10, 0x24($v0)
/* 0710 */ lw     $t4, 0x0($s1)
/* 0714 */ lwc1   $f8, 0x28($s0)
/* 0718 */ swc1   $f8, 0x28($t4)
/* 071C */ lw     $t5, 0x0($s1)
/* 0720 */ lwc1   $f4, 0x2C($s0)
/* 0724 */ swc1   $f4, 0x2C($t5)
.L728:
/* 0728 */ lw     $t7, 0x50($s0)
/* 072C */ addiu  $t6, $zero, 0xFF
/* 0730 */ sb     $t6, 0x36($s0)
/* 0734 */ lwc1   $f18, 0x4($t7)
/* 0738 */ swc1   $f18, 0x8($s0)
/* 073C */ lw     $ra, 0x34($sp)
/* 0740 */ lw     $s0, 0x28($sp)
/* 0744 */ lw     $s1, 0x2C($sp)
/* 0748 */ jr     $ra
/* 074C */ addiu  $sp, $sp, 0x90

# same code as DBbullet_release
# export 9
glabel DRbullet_release
/* 0750 */ lui    $gp, 0x0
/* 0754 */ ori    $gp, $gp, 0x0
/* 0758 */ nop
/* 075C */ addiu  $sp, $sp, -0x20
/* 0760 */ sw     $ra, 0x1C($sp)
/* 0764 */ sw     $gp, 0x18($sp)
/* 0768 */ lw     $v0, 0xB8($a0)
/* 076C */ lbu    $t6, 0x9($v0)
/* 0770 */ lbu    $t8, 0x8($v0)
/* 0774 */ ori    $t7, $t6, 0x1
/* 0778 */ bnez   $t8, .L790
/* 077C */ sb     $t7, 0x9($v0)
/* 0780 */ lw     $t9, GOT_objFreeObject($gp)
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ lw     $gp, 0x18($sp)
.L790:
/* 0790 */ lw     $ra, 0x1C($sp)
/* 0794 */ addiu  $sp, $sp, 0x20
/* 0798 */ jr     $ra
/* 079C */ nop

# same code as DBbullet_startExplosion
# export 10
glabel DRbullet_startExplosion
/* 07A0 */ lw     $v0, 0xB8($a0)
/* 07A4 */ addiu  $at, $zero, 0x2
/* 07A8 */ addiu  $t7, $zero, 0x1
/* 07AC */ lbu    $t6, 0x8($v0)
/* 07B0 */ bne    $t6, $at, .L7BC
/* 07B4 */ nop
/* 07B8 */ sb     $t7, 0x8($v0)
.L7BC:
/* 07BC */ jr     $ra
/* 07C0 */ nop

# particles and sounds, then fades out within 128 ticks
glabel DRbullet_explode
/* 07C4 */ lui    $gp, 0x0
/* 07C8 */ ori    $gp, $gp, 0x0
/* 07CC */ nop
/* 07D0 */ addiu  $sp, $sp, -0x40
/* 07D4 */ sw     $s3, 0x30($sp)
/* 07D8 */ or     $s3, $a0, $zero
/* 07DC */ sw     $ra, 0x3C($sp)
/* 07E0 */ sw     $gp, 0x38($sp)
/* 07E4 */ sw     $s4, 0x34($sp)
/* 07E8 */ sw     $s2, 0x2C($sp)
/* 07EC */ sw     $s1, 0x28($sp)
/* 07F0 */ sw     $s0, 0x24($sp)
/* 07F4 */ lw     $at, GOT_ro($gp)
/* 07F8 */ lwc1   $f4, 0x8($s3)
/* 07FC */ lw     $s4, 0xB8($s3)
/* 0800 */ lwc1   $f6, %lo(ro_28)($at)
/* 0804 */ or     $s0, $zero, $zero
/* 0808 */ addiu  $s2, $zero, 0x12
/* 080C */ add.s  $f8, $f4, $f6
/* 0810 */ swc1   $f8, 0x8($s3)
/* 0814 */ lw     $v0, 0xC($s4)
/* 0818 */ bnez   $v0, .L93C
/* 081C */ nop
/* 0820 */ lw     $s1, GOT_gDLL_partfx($gp)
.L824:
/* 0824 */ lw     $t7, 0x0($s1)
/* 0828 */ addiu  $t6, $zero, -0x1
/* 082C */ sw     $t6, 0x10($sp)
/* 0830 */ sw     $zero, 0x14($sp)
/* 0834 */ lw     $t8, 0x0($t7)
/* 0838 */ or     $a0, $s3, $zero
/* 083C */ addiu  $a1, $zero, 0x340
/* 0840 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0844 */ or     $a2, $zero, $zero
/* 0848 */ addiu  $a3, $zero, 0x1
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ addiu  $s0, $s0, 0x1
/* 0858 */ bne    $s0, $s2, .L824
/* 085C */ lw     $gp, 0x38($sp)
/* 0860 */ lw     $t1, 0x0($s1)
/* 0864 */ addiu  $t0, $zero, -0x1
/* 0868 */ sw     $t0, 0x10($sp)
/* 086C */ sw     $zero, 0x14($sp)
/* 0870 */ lw     $t2, 0x0($t1)
/* 0874 */ or     $a0, $s3, $zero
/* 0878 */ addiu  $a1, $zero, 0x685
/* 087C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0880 */ or     $a2, $zero, $zero
/* 0884 */ addiu  $a3, $zero, 0x1
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $a0, 0x4($s4)
/* 0894 */ lw     $gp, 0x38($sp)
/* 0898 */ beqz   $a0, .L8C0
/* 089C */ nop
/* 08A0 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 08A4 */ lw     $t3, 0x0($s0)
/* 08A8 */ lw     $t4, 0x0($t3)
/* 08AC */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x38($sp)
/* 08BC */ sw     $zero, 0x4($s4)
.L8C0:
/* 08C0 */ lw     $t9, GOT_objHitsOff($gp)
/* 08C4 */ lw     $s0, GOT_gDLL_amsfx($gp)
/* 08C8 */ or     $a0, $s3, $zero
/* 08CC */ jalr   $t9
/* 08D0 */ nop
/* 08D4 */ lw     $t5, 0x0($s0)
/* 08D8 */ sw     $zero, 0x10($sp)
/* 08DC */ sw     $zero, 0x14($sp)
/* 08E0 */ sw     $zero, 0x18($sp)
/* 08E4 */ lw     $t6, 0x0($t5)
/* 08E8 */ lw     $gp, 0x38($sp)
/* 08EC */ or     $a0, $s3, $zero
/* 08F0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 08F4 */ addiu  $a1, $zero, 0x380
/* 08F8 */ addiu  $a2, $zero, 0x7F
/* 08FC */ jalr   $t9
/* 0900 */ or     $a3, $zero, $zero
/* 0904 */ lw     $t7, 0x0($s0)
/* 0908 */ sw     $zero, 0x10($sp)
/* 090C */ sw     $zero, 0x14($sp)
/* 0910 */ sw     $zero, 0x18($sp)
/* 0914 */ lw     $t8, 0x0($t7)
/* 0918 */ lw     $gp, 0x38($sp)
/* 091C */ or     $a0, $s3, $zero
/* 0920 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0924 */ addiu  $a1, $zero, 0x386
/* 0928 */ addiu  $a2, $zero, 0x7F
/* 092C */ jalr   $t9
/* 0930 */ or     $a3, $zero, $zero
/* 0934 */ lw     $gp, 0x38($sp)
/* 0938 */ lw     $v0, 0xC($s4)
.L93C:
/* 093C */ lw     $t0, GOT_D_8008C950($gp)
/* 0940 */ lbu    $t0, 0x0($t0)
/* 0944 */ addu   $t1, $v0, $t0
/* 0948 */ slti   $at, $t1, 0x81
/* 094C */ sw     $t1, 0xC($s4)
/* 0950 */ bnez   $at, .L960
/* 0954 */ or     $v0, $t1, $zero
/* 0958 */ b      .L9FC
/* 095C */ addiu  $v0, $zero, 0x1
.L960:
/* 0960 */ mtc1   $v0, $f10
/* 0964 */ lui    $at, 0x4280
/* 0968 */ mtc1   $at, $f18
/* 096C */ cvt.s.w $f16, $f10
/* 0970 */ lui    $at, 0x437F
/* 0974 */ mtc1   $at, $f6
/* 0978 */ addiu  $t4, $zero, 0xFF
/* 097C */ div.s  $f4, $f16, $f18
/* 0980 */ mul.s  $f8, $f4, $f6
/* 0984 */ trunc.w.s $f10, $f8
/* 0988 */ mfc1   $t3, $f10
/* 098C */ nop
/* 0990 */ subu   $v1, $t4, $t3
/* 0994 */ bltzl  $v1, .L9D8
/* 0998 */ lw     $a0, 0x0($s4)
/* 099C */ sb     $v1, 0x36($s3)
/* 09A0 */ lw     $a0, 0x0($s4)
/* 09A4 */ beql   $a0, $zero, .L9FC
/* 09A8 */ or     $v0, $zero, $zero
/* 09AC */ mtc1   $v1, $f16
/* 09B0 */ lw     $t5, 0x68($a0)
/* 09B4 */ cvt.s.w $f16, $f16
/* 09B8 */ lw     $t6, 0x0($t5)
/* 09BC */ lw     $t9, 0x24($t6)
/* 09C0 */ mfc1   $a1, $f16
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ b      .L9F8
/* 09D0 */ lw     $gp, 0x38($sp)
/* 09D4 */ lw     $a0, 0x0($s4)
.L9D8:
/* 09D8 */ beql   $a0, $zero, .L9F8
/* 09DC */ sb     $zero, 0x36($s3)
/* 09E0 */ lw     $t9, GOT_objFreeObject($gp)
/* 09E4 */ jalr   $t9
/* 09E8 */ nop
/* 09EC */ lw     $gp, 0x38($sp)
/* 09F0 */ sw     $zero, 0x0($s4)
/* 09F4 */ sb     $zero, 0x36($s3)
.L9F8:
/* 09F8 */ or     $v0, $zero, $zero
.L9FC:
/* 09FC */ lw     $ra, 0x3C($sp)
/* 0A00 */ lw     $s0, 0x24($sp)
/* 0A04 */ lw     $s1, 0x28($sp)
/* 0A08 */ lw     $s2, 0x2C($sp)
/* 0A0C */ lw     $s3, 0x30($sp)
/* 0A10 */ lw     $s4, 0x34($sp)
/* 0A14 */ jr     $ra
/* 0A18 */ addiu  $sp, $sp, 0x40

# creates effect object 0x263 with the given number
glabel DRbullet_createGlow
/* 0A1C */ lui    $gp, 0x0
/* 0A20 */ ori    $gp, $gp, 0x0
/* 0A24 */ nop
/* 0A28 */ addiu  $sp, $sp, -0x28
/* 0A2C */ sw     $s0, 0x1C($sp)
/* 0A30 */ or     $s0, $a0, $zero
/* 0A34 */ sw     $ra, 0x24($sp)
/* 0A38 */ sw     $gp, 0x20($sp)
/* 0A3C */ sw     $a1, 0x2C($sp)
/* 0A40 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0A44 */ addiu  $a0, $zero, 0x28
/* 0A48 */ addiu  $a1, $zero, 0x263
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $gp, 0x20($sp)
/* 0A58 */ addiu  $t6, $zero, 0x2
/* 0A5C */ sb     $t6, 0x4($v0)
/* 0A60 */ lwc1   $f4, 0xC($s0)
/* 0A64 */ addiu  $t8, $zero, -0x1
/* 0A68 */ or     $a0, $v0, $zero
/* 0A6C */ swc1   $f4, 0x8($v0)
/* 0A70 */ lwc1   $f6, 0x10($s0)
/* 0A74 */ addiu  $a1, $zero, 0x5
/* 0A78 */ addiu  $a3, $zero, -0x1
/* 0A7C */ swc1   $f6, 0xC($v0)
/* 0A80 */ lwc1   $f8, 0x14($s0)
/* 0A84 */ swc1   $f8, 0x10($v0)
/* 0A88 */ lw     $t7, 0x2C($sp)
/* 0A8C */ sh     $t8, 0x22($v0)
/* 0A90 */ sh     $t7, 0x1E($v0)
/* 0A94 */ lw     $t9, 0x30($s0)
/* 0A98 */ lb     $a2, 0xAC($s0)
/* 0A9C */ sw     $t9, 0x10($sp)
/* 0AA0 */ lw     $t9, GOT_objSetupObject($gp)
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $gp, 0x20($sp)
/* 0AB0 */ lw     $ra, 0x24($sp)
/* 0AB4 */ lw     $s0, 0x1C($sp)
/* 0AB8 */ addiu  $sp, $sp, 0x28
/* 0ABC */ jr     $ra
/* 0AC0 */ nop
/* 0AC4 */ nop
/* 0AC8 */ nop
/* 0ACC */ nop

dll_rodata
ro_0:
    .asciz " hit sometime "
    .balign 4
    .asciz " long time "
    .balign 4
    .asciz " Kill Me "
    .balign 4
ro_28:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
