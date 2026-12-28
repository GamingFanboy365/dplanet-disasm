# DLL 420 (id 0x80D3): DFropenode (objects: DFropenode)
# text 0x1FC0, rodata 0x140, data 0x10, bss 0x0
.include "dll.inc"

dll_header 17, 1, 1
dll_ctor   DFropenode_ctor
dll_dtor   DFropenode_dtor
dll_export DFropenode_setup  # 0
dll_export DFropenode_control  # 1
dll_export DFropenode_update  # 2
dll_export DFropenode_print  # 3
dll_export DFropenode_free  # 4
dll_export DFropenode_getModelFlags  # 5
dll_export DFropenode_getStateSize  # 6
dll_export DFropenode_getPlane  # 7
dll_export DFropenode_getPointAt  # 8
dll_export DFropenode_moveAlong  # 9
dll_export DFropenode_pullDown  # 10
dll_export DFropenode_findNearest  # 11
dll_export DFropenode_getAngle  # 12
dll_export DFropenode_setEnabled  # 13
dll_export DFropenode_isEnabled  # 14
dll_export DFropenode_setMinHeight  # 15
dll_export DFropenode_unlink  # 16
dll_header_end

dll_got
got_import texLoad, 0x10
got_import objAddObjectType, 0x14
got_import objGetList, 0x18
got_import sqrtf, 0x1C
got_import arctan2f, 0x20
got_import camPushTransform, 0x24
got_import texSetup, 0x28
got_import lightGetAmbient, 0x2C
got_import dlSetPrimColour, 0x30
got_import bcopy, 0x34
got_import mathCosF, 0x38
got_import mathSinF, 0x3C
got_import dlTriangles, 0x40
got_import lightSetPrimColour, 0x44
got_import texFreeTexture, 0x48
got_import objFreeObjectType, 0x4C
got_import objGetGroup, 0x50
got_import mmAlloc, 0x54
got_import mmFree, 0x58
dll_gp_relocs
    .word DFropenode_setup
    .word DFropenode_control
    .word DFropenode_print
    .word DFropenode_free
    .word DFropenode_seqCallback
    .word DFropenode_moveAlong
    .word DFropenode_pullDown
    .word DFropenode_findNearest
    .word DFropenode_nearestOnSegment
    .word DFropenode_createRope
    .word DFropenode_freeRope
    .word DFropenode_simulate
    .word DFropenode_calcSpringForces
    .word DFropenode_moveNodes
    .word DFropenode_updateSway
dll_data_relocs
dll_got_end

dll_text

glabel DFropenode_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFropenode_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFropenode_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $v1, GOT_data($gp)
/* 0040 */ lbu    $v1, %lo(data_4)($v1)
/* 0044 */ bnez   $v1, .L70
/* 0048 */ nop
/* 004C */ lw     $t9, GOT_texLoad($gp)
/* 0050 */ addiu  $a0, $zero, 0x3CA
/* 0054 */ jalr   $t9
/* 0058 */ nop
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lw     $at, GOT_data($gp)
/* 0064 */ lw     $v1, GOT_data($gp)
/* 0068 */ sw     $v0, %lo(data_0)($at)
/* 006C */ lbu    $v1, %lo(data_4)($v1)
.L70:
/* 0070 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0074 */ lw     $at, GOT_data($gp)
/* 0078 */ addiu  $t6, $v1, 0x1
/* 007C */ lw     $a0, 0x20($sp)
/* 0080 */ addiu  $a1, $zero, 0x19
/* 0084 */ jalr   $t9
/* 0088 */ sb     $t6, %lo(data_4)($at)
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ lw     $t8, 0x20($sp)
/* 0094 */ lw     $t7, GOT_text($gp)
/* 0098 */ addiu  $t7, $t7, %lo(DFropenode_seqCallback)
/* 009C */ sw     $t7, 0xBC($t8)
/* 00A0 */ lw     $ra, 0x1C($sp)
/* 00A4 */ jr     $ra
/* 00A8 */ addiu  $sp, $sp, 0x20

# export 1
glabel DFropenode_control
/* 00AC */ lui    $gp, 0x0
/* 00B0 */ ori    $gp, $gp, 0x0
/* 00B4 */ nop
/* 00B8 */ addiu  $sp, $sp, -0xC8
/* 00BC */ sw     $s0, 0x2C($sp)
/* 00C0 */ or     $s0, $a0, $zero
/* 00C4 */ sw     $ra, 0x34($sp)
/* 00C8 */ sw     $gp, 0x30($sp)
/* 00CC */ lw     $a3, 0x4C($s0)
/* 00D0 */ lw     $v1, 0xB8($s0)
/* 00D4 */ lbu    $t5, 0x18($a3)
/* 00D8 */ andi   $t6, $t5, 0x1
/* 00DC */ beql   $t6, $zero, .L568
/* 00E0 */ lw     $ra, 0x34($sp)
/* 00E4 */ lw     $t0, 0x0($v1)
/* 00E8 */ addiu  $a0, $sp, 0xAC
/* 00EC */ bnez   $t0, .L54C
/* 00F0 */ nop
/* 00F4 */ lw     $t9, GOT_objGetList($gp)
/* 00F8 */ addiu  $a1, $sp, 0xB0
/* 00FC */ sw     $a3, 0xC4($sp)
/* 0100 */ jalr   $t9
/* 0104 */ sw     $t0, 0xB4($sp)
/* 0108 */ lw     $t7, 0xB0($sp)
/* 010C */ lw     $gp, 0x30($sp)
/* 0110 */ lw     $a3, 0xC4($sp)
/* 0114 */ lw     $t0, 0xB4($sp)
/* 0118 */ blez   $t7, .L17C
/* 011C */ sw     $zero, 0xAC($sp)
/* 0120 */ bnez   $t0, .L17C
/* 0124 */ or     $a1, $v0, $zero
/* 0128 */ addiu  $a2, $zero, 0x38
/* 012C */ lw     $a0, 0x0($a1)
.L130:
/* 0130 */ lw     $t3, 0xAC($sp)
/* 0134 */ lh     $t8, 0x44($a0)
/* 0138 */ bnel   $a2, $t8, .L160
/* 013C */ lw     $t5, 0xB0($sp)
/* 0140 */ lw     $v1, 0x4C($a0)
/* 0144 */ lbu    $t2, 0x18($a3)
/* 0148 */ lbu    $t9, 0x18($v1)
/* 014C */ addiu  $t1, $t2, 0x1
/* 0150 */ bnel   $t9, $t1, .L160
/* 0154 */ lw     $t5, 0xB0($sp)
/* 0158 */ or     $t0, $a0, $zero
/* 015C */ lw     $t5, 0xB0($sp)
.L160:
/* 0160 */ addiu  $t4, $t3, 0x1
/* 0164 */ sw     $t4, 0xAC($sp)
/* 0168 */ slt    $at, $t4, $t5
/* 016C */ beqz   $at, .L17C
/* 0170 */ addiu  $a1, $a1, 0x4
/* 0174 */ beql   $t0, $zero, .L130
/* 0178 */ lw     $a0, 0x0($a1)
.L17C:
/* 017C */ beql   $t0, $zero, .L568
/* 0180 */ lw     $ra, 0x34($sp)
/* 0184 */ lw     $v1, 0xB8($t0)
/* 0188 */ sw     $s0, 0x0($v1)
/* 018C */ lw     $v1, 0xB8($s0)
/* 0190 */ sw     $t0, 0x0($v1)
/* 0194 */ lwc1   $f10, 0xC($s0)
/* 0198 */ lwc1   $f6, 0xC($t0)
/* 019C */ lwc1   $f4, 0x10($s0)
/* 01A0 */ lwc1   $f8, 0x10($t0)
/* 01A4 */ sub.s  $f0, $f6, $f10
/* 01A8 */ lwc1   $f10, 0x14($s0)
/* 01AC */ lwc1   $f6, 0x14($t0)
/* 01B0 */ sub.s  $f16, $f8, $f4
/* 01B4 */ mul.s  $f8, $f0, $f0
/* 01B8 */ lw     $t9, GOT_sqrtf($gp)
/* 01BC */ sub.s  $f2, $f6, $f10
/* 01C0 */ mul.s  $f4, $f16, $f16
/* 01C4 */ swc1   $f16, 0xA4($sp)
/* 01C8 */ swc1   $f0, 0xA8($sp)
/* 01CC */ mul.s  $f10, $f2, $f2
/* 01D0 */ swc1   $f2, 0xA0($sp)
/* 01D4 */ sw     $t0, 0xB4($sp)
/* 01D8 */ sw     $v1, 0xBC($sp)
/* 01DC */ add.s  $f6, $f8, $f4
/* 01E0 */ jalr   $t9
/* 01E4 */ add.s  $f12, $f6, $f10
/* 01E8 */ lw     $gp, 0x30($sp)
/* 01EC */ lwc1   $f12, 0xA8($sp)
/* 01F0 */ lwc1   $f14, 0xA0($sp)
/* 01F4 */ lw     $t9, GOT_arctan2f($gp)
/* 01F8 */ swc1   $f0, 0x9C($sp)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ sll    $a1, $v0, 16
/* 0208 */ sll    $a0, $v0, 16
/* 020C */ sra    $t7, $a1, 16
/* 0210 */ ori    $at, $zero, 0x8001
/* 0214 */ sra    $t6, $a0, 16
/* 0218 */ slt    $at, $t7, $at
/* 021C */ or     $a0, $t6, $zero
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ lw     $v1, 0xBC($sp)
/* 0228 */ lw     $t0, 0xB4($sp)
/* 022C */ lwc1   $f2, 0x9C($sp)
/* 0230 */ bnez   $at, .L24C
/* 0234 */ lwc1   $f16, 0xA4($sp)
/* 0238 */ lui    $at, 0xFFFF
/* 023C */ ori    $at, $at, 0x1
/* 0240 */ addu   $a0, $t7, $at
/* 0244 */ sll    $t8, $a0, 16
/* 0248 */ sra    $a0, $t8, 16
.L24C:
/* 024C */ slti   $at, $a0, -0x8000
/* 0250 */ beqz   $at, .L268
/* 0254 */ addiu  $t3, $zero, 0x8
/* 0258 */ ori    $at, $zero, 0xFFFF
/* 025C */ addu   $a0, $a0, $at
/* 0260 */ sll    $t9, $a0, 16
/* 0264 */ sra    $a0, $t9, 16
.L268:
/* 0268 */ sh     $a0, 0x18($v1)
/* 026C */ lw     $at, GOT_ro($gp)
/* 0270 */ mtc1   $zero, $f12
/* 0274 */ lw     $t9, GOT_text($gp)
/* 0278 */ lwc1   $f8, 0xA0($sp)
/* 027C */ lwc1   $f4, %lo(ro_118)($at)
/* 0280 */ addiu  $t9, $t9, %lo(DFropenode_createRope)
/* 0284 */ mfc1   $a2, $f12
/* 0288 */ sw     $t0, 0xB4($sp)
/* 028C */ sw     $v1, 0xBC($sp)
/* 0290 */ sw     $t3, 0x1C($sp)
/* 0294 */ swc1   $f2, 0x18($sp)
/* 0298 */ swc1   $f16, 0x10($sp)
/* 029C */ lw     $a3, 0xA8($sp)
/* 02A0 */ mov.s  $f14, $f12
/* 02A4 */ swc1   $f8, 0x14($sp)
/* 02A8 */ jalr   $t9
/* 02AC */ swc1   $f4, 0x20($sp)
/* 02B0 */ lw     $v1, 0xBC($sp)
/* 02B4 */ lw     $t0, 0xB4($sp)
/* 02B8 */ lw     $gp, 0x30($sp)
/* 02BC */ sw     $v0, 0x2C($v1)
/* 02C0 */ lwc1   $f6, 0xC($s0)
/* 02C4 */ lui    $at, 0x41C8
/* 02C8 */ swc1   $f6, 0x4($v1)
/* 02CC */ lwc1   $f10, 0x14($s0)
/* 02D0 */ lwc1   $f12, 0x4($v1)
/* 02D4 */ swc1   $f10, 0xC($v1)
/* 02D8 */ lwc1   $f8, 0xC($t0)
/* 02DC */ swc1   $f8, 0x8($v1)
/* 02E0 */ lwc1   $f0, 0x8($v1)
/* 02E4 */ lwc1   $f4, 0x14($t0)
/* 02E8 */ c.lt.s $f0, $f12
/* 02EC */ swc1   $f4, 0x10($v1)
/* 02F0 */ bc1fl  .L304
/* 02F4 */ lwc1   $f6, 0xC($v1)
/* 02F8 */ swc1   $f0, 0x4($v1)
/* 02FC */ swc1   $f12, 0x8($v1)
/* 0300 */ lwc1   $f6, 0xC($v1)
.L304:
/* 0304 */ lwc1   $f18, 0x10($v1)
/* 0308 */ mtc1   $at, $f0
/* 030C */ swc1   $f6, 0x58($sp)
/* 0310 */ lwc1   $f10, 0x58($sp)
/* 0314 */ c.lt.s $f18, $f10
/* 0318 */ nop
/* 031C */ bc1fl  .L33C
/* 0320 */ lwc1   $f4, 0x4($v1)
/* 0324 */ swc1   $f18, 0xC($v1)
/* 0328 */ lwc1   $f8, 0xC($v1)
/* 032C */ swc1   $f10, 0x10($v1)
/* 0330 */ lwc1   $f18, 0x10($v1)
/* 0334 */ swc1   $f8, 0x58($sp)
/* 0338 */ lwc1   $f4, 0x4($v1)
.L33C:
/* 033C */ lui    $at, 0x41A0
/* 0340 */ sub.s  $f6, $f4, $f0
/* 0344 */ lwc1   $f4, 0x8($v1)
/* 0348 */ swc1   $f6, 0x4($v1)
/* 034C */ lwc1   $f10, 0x58($sp)
/* 0350 */ add.s  $f6, $f4, $f0
/* 0354 */ sub.s  $f8, $f10, $f0
/* 0358 */ swc1   $f6, 0x8($v1)
/* 035C */ add.s  $f10, $f18, $f0
/* 0360 */ swc1   $f8, 0xC($v1)
/* 0364 */ swc1   $f10, 0x10($v1)
/* 0368 */ lwc1   $f8, 0xC($s0)
/* 036C */ lw     $t9, GOT_sqrtf($gp)
/* 0370 */ swc1   $f8, 0x8C($sp)
/* 0374 */ lwc1   $f4, 0x10($s0)
/* 0378 */ swc1   $f4, 0x80($sp)
/* 037C */ lwc1   $f6, 0x14($s0)
/* 0380 */ swc1   $f6, 0x74($sp)
/* 0384 */ lwc1   $f10, 0xC($t0)
/* 0388 */ swc1   $f10, 0x90($sp)
/* 038C */ lwc1   $f8, 0x10($t0)
/* 0390 */ swc1   $f8, 0x84($sp)
/* 0394 */ lwc1   $f4, 0x14($t0)
/* 0398 */ mtc1   $at, $f8
/* 039C */ swc1   $f4, 0x78($sp)
/* 03A0 */ lwc1   $f6, 0xC($s0)
/* 03A4 */ swc1   $f6, 0x94($sp)
/* 03A8 */ lwc1   $f10, 0x10($s0)
/* 03AC */ add.s  $f4, $f10, $f8
/* 03B0 */ lwc1   $f10, 0x78($sp)
/* 03B4 */ swc1   $f4, 0x88($sp)
/* 03B8 */ lwc1   $f6, 0x14($s0)
/* 03BC */ swc1   $f10, 0x38($sp)
/* 03C0 */ sw     $v1, 0xBC($sp)
/* 03C4 */ swc1   $f6, 0x7C($sp)
/* 03C8 */ lwc1   $f8, 0x7C($sp)
/* 03CC */ lwc1   $f6, 0x80($sp)
/* 03D0 */ sub.s  $f4, $f10, $f8
/* 03D4 */ lwc1   $f10, 0x74($sp)
/* 03D8 */ swc1   $f6, 0x3C($sp)
/* 03DC */ swc1   $f8, 0x44($sp)
/* 03E0 */ mul.s  $f4, $f6, $f4
/* 03E4 */ sub.s  $f6, $f8, $f10
/* 03E8 */ swc1   $f10, 0x48($sp)
/* 03EC */ swc1   $f4, 0x40($sp)
/* 03F0 */ lwc1   $f4, 0x84($sp)
/* 03F4 */ lwc1   $f8, 0x40($sp)
/* 03F8 */ mul.s  $f6, $f4, $f6
/* 03FC */ swc1   $f4, 0x40($sp)
/* 0400 */ add.s  $f8, $f8, $f6
/* 0404 */ lwc1   $f6, 0x38($sp)
/* 0408 */ sub.s  $f4, $f10, $f6
/* 040C */ swc1   $f8, 0x38($sp)
/* 0410 */ lwc1   $f8, 0x88($sp)
/* 0414 */ lwc1   $f10, 0x38($sp)
/* 0418 */ swc1   $f6, 0x38($sp)
/* 041C */ mul.s  $f4, $f4, $f8
/* 0420 */ swc1   $f8, 0x4C($sp)
/* 0424 */ lwc1   $f8, 0x48($sp)
/* 0428 */ add.s  $f2, $f4, $f10
/* 042C */ lwc1   $f10, 0x94($sp)
/* 0430 */ lwc1   $f4, 0x90($sp)
/* 0434 */ swc1   $f2, 0x70($sp)
/* 0438 */ sub.s  $f6, $f4, $f10
/* 043C */ swc1   $f4, 0x48($sp)
/* 0440 */ mul.s  $f8, $f8, $f6
/* 0444 */ lwc1   $f6, 0x8C($sp)
/* 0448 */ sub.s  $f4, $f10, $f6
/* 044C */ swc1   $f8, 0x50($sp)
/* 0450 */ lwc1   $f8, 0x38($sp)
/* 0454 */ mul.s  $f8, $f8, $f4
/* 0458 */ lwc1   $f4, 0x50($sp)
/* 045C */ swc1   $f10, 0x50($sp)
/* 0460 */ add.s  $f4, $f4, $f8
/* 0464 */ lwc1   $f8, 0x48($sp)
/* 0468 */ sub.s  $f10, $f6, $f8
/* 046C */ swc1   $f4, 0x48($sp)
/* 0470 */ lwc1   $f4, 0x44($sp)
/* 0474 */ mul.s  $f10, $f10, $f4
/* 0478 */ lwc1   $f4, 0x48($sp)
/* 047C */ swc1   $f8, 0x48($sp)
/* 0480 */ add.s  $f14, $f10, $f4
/* 0484 */ lwc1   $f4, 0x4C($sp)
/* 0488 */ lwc1   $f10, 0x40($sp)
/* 048C */ swc1   $f6, 0x4C($sp)
/* 0490 */ lwc1   $f8, 0x4C($sp)
/* 0494 */ sub.s  $f6, $f10, $f4
/* 0498 */ swc1   $f10, 0x4C($sp)
/* 049C */ lwc1   $f10, 0x48($sp)
/* 04A0 */ swc1   $f14, 0x6C($sp)
/* 04A4 */ mul.s  $f8, $f8, $f6
/* 04A8 */ lwc1   $f6, 0x3C($sp)
/* 04AC */ sub.s  $f4, $f4, $f6
/* 04B0 */ mul.s  $f10, $f10, $f4
/* 04B4 */ add.s  $f4, $f8, $f10
/* 04B8 */ lwc1   $f8, 0x4C($sp)
/* 04BC */ sub.s  $f10, $f6, $f8
/* 04C0 */ lwc1   $f6, 0x50($sp)
/* 04C4 */ mul.s  $f8, $f10, $f6
/* 04C8 */ add.s  $f16, $f8, $f4
/* 04CC */ mul.s  $f10, $f2, $f2
/* 04D0 */ nop
/* 04D4 */ mul.s  $f6, $f14, $f14
/* 04D8 */ swc1   $f16, 0x68($sp)
/* 04DC */ mul.s  $f4, $f16, $f16
/* 04E0 */ add.s  $f8, $f10, $f6
/* 04E4 */ jalr   $t9
/* 04E8 */ add.s  $f12, $f8, $f4
/* 04EC */ mtc1   $zero, $f10
/* 04F0 */ lw     $gp, 0x30($sp)
/* 04F4 */ lw     $v1, 0xBC($sp)
/* 04F8 */ c.lt.s $f10, $f0
/* 04FC */ lwc1   $f2, 0x70($sp)
/* 0500 */ lwc1   $f14, 0x6C($sp)
/* 0504 */ lwc1   $f16, 0x68($sp)
/* 0508 */ bc1f   .L51C
/* 050C */ lwc1   $f6, 0x8C($sp)
/* 0510 */ div.s  $f2, $f2, $f0
/* 0514 */ div.s  $f14, $f14, $f0
/* 0518 */ div.s  $f16, $f16, $f0
.L51C:
/* 051C */ mul.s  $f8, $f6, $f2
/* 0520 */ lwc1   $f4, 0x80($sp)
/* 0524 */ mul.s  $f10, $f4, $f14
/* 0528 */ lwc1   $f4, 0x74($sp)
/* 052C */ swc1   $f2, 0x1C($v1)
/* 0530 */ swc1   $f14, 0x20($v1)
/* 0534 */ swc1   $f16, 0x24($v1)
/* 0538 */ add.s  $f6, $f8, $f10
/* 053C */ mul.s  $f8, $f4, $f16
/* 0540 */ add.s  $f0, $f8, $f6
/* 0544 */ neg.s  $f0, $f0
/* 0548 */ swc1   $f0, 0x28($v1)
.L54C:
/* 054C */ lw     $t9, GOT_text($gp)
/* 0550 */ lw     $a0, 0x2C($v1)
/* 0554 */ addiu  $t9, $t9, %lo(DFropenode_simulate)
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lw     $gp, 0x30($sp)
/* 0564 */ lw     $ra, 0x34($sp)
.L568:
/* 0568 */ lw     $s0, 0x2C($sp)
/* 056C */ addiu  $sp, $sp, 0xC8
/* 0570 */ jr     $ra
/* 0574 */ nop

# export 2
glabel DFropenode_update
/* 0578 */ sw     $a0, 0x0($sp)
/* 057C */ jr     $ra
/* 0580 */ nop

# export 3
glabel DFropenode_print
/* 0584 */ lui    $gp, 0x0
/* 0588 */ ori    $gp, $gp, 0x0
/* 058C */ nop
/* 0590 */ addiu  $sp, $sp, -0x90
/* 0594 */ sw     $s1, 0x30($sp)
/* 0598 */ sw     $s0, 0x2C($sp)
/* 059C */ or     $s0, $a0, $zero
/* 05A0 */ or     $s1, $a2, $zero
/* 05A4 */ sw     $ra, 0x54($sp)
/* 05A8 */ sw     $fp, 0x50($sp)
/* 05AC */ sw     $gp, 0x4C($sp)
/* 05B0 */ sw     $s7, 0x48($sp)
/* 05B4 */ sw     $s6, 0x44($sp)
/* 05B8 */ sw     $s5, 0x40($sp)
/* 05BC */ sw     $s4, 0x3C($sp)
/* 05C0 */ sw     $s3, 0x38($sp)
/* 05C4 */ sw     $s2, 0x34($sp)
/* 05C8 */ sdc1   $f20, 0x20($sp)
/* 05CC */ sw     $a1, 0x94($sp)
/* 05D0 */ sw     $a3, 0x9C($sp)
/* 05D4 */ lw     $v0, 0x4C($s0)
/* 05D8 */ lw     $s3, 0xB8($s0)
/* 05DC */ lbu    $t6, 0x18($v0)
/* 05E0 */ andi   $t7, $t6, 0x1
/* 05E4 */ beql   $t7, $zero, .L954
/* 05E8 */ lw     $ra, 0x54($sp)
/* 05EC */ lw     $t8, 0x0($s3)
/* 05F0 */ lui    $at, 0x3F80
/* 05F4 */ addiu  $a0, $sp, 0x68
/* 05F8 */ beqz   $t8, .L950
/* 05FC */ or     $a1, $s1, $zero
/* 0600 */ lw     $t9, 0x94($sp)
/* 0604 */ lw     $t1, 0x9C($sp)
/* 0608 */ mtc1   $at, $f0
/* 060C */ lw     $t0, 0x0($t9)
/* 0610 */ mtc1   $zero, $f4
/* 0614 */ mfc1   $a3, $f0
/* 0618 */ sw     $t0, 0x68($sp)
/* 061C */ lwc1   $f20, 0x8($s0)
/* 0620 */ lw     $s2, 0x0($t1)
/* 0624 */ swc1   $f0, 0x8($s0)
/* 0628 */ lw     $t9, GOT_camPushTransform($gp)
/* 062C */ sw     $zero, 0x14($sp)
/* 0630 */ or     $a2, $s0, $zero
/* 0634 */ jalr   $t9
/* 0638 */ swc1   $f4, 0x10($sp)
/* 063C */ lw     $gp, 0x4C($sp)
/* 0640 */ swc1   $f20, 0x8($s0)
/* 0644 */ addiu  $t2, $zero, 0x3
/* 0648 */ lw     $t9, GOT_texSetup($gp)
/* 064C */ lw     $a1, GOT_data($gp)
/* 0650 */ sw     $t2, 0x18($sp)
/* 0654 */ sw     $zero, 0x14($sp)
/* 0658 */ sw     $zero, 0x10($sp)
/* 065C */ addiu  $a0, $sp, 0x68
/* 0660 */ or     $a2, $zero, $zero
/* 0664 */ addiu  $a3, $zero, 0xB
/* 0668 */ jalr   $t9
/* 066C */ lw     $a1, %lo(data_0)($a1)
/* 0670 */ lw     $gp, 0x4C($sp)
/* 0674 */ addiu  $a0, $sp, 0x73
/* 0678 */ addiu  $a1, $sp, 0x72
/* 067C */ lw     $t9, GOT_lightGetAmbient($gp)
/* 0680 */ addiu  $a2, $sp, 0x71
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ lbu    $a3, 0x71($sp)
/* 0690 */ lbu    $a2, 0x72($sp)
/* 0694 */ lw     $gp, 0x4C($sp)
/* 0698 */ sll    $t6, $a3, 2
/* 069C */ addu   $t6, $t6, $a3
/* 06A0 */ sll    $t6, $t6, 2
/* 06A4 */ sll    $t3, $a2, 2
/* 06A8 */ addu   $t6, $t6, $a3
/* 06AC */ subu   $t3, $t3, $a2
/* 06B0 */ sll    $t3, $t3, 3
/* 06B4 */ sll    $t6, $t6, 2
/* 06B8 */ addiu  $t9, $zero, 0xFF
/* 06BC */ sw     $t9, 0x10($sp)
/* 06C0 */ addu   $t6, $t6, $a3
/* 06C4 */ addu   $t3, $t3, $a2
/* 06C8 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 06CC */ sll    $t3, $t3, 3
/* 06D0 */ sll    $t6, $t6, 1
/* 06D4 */ sra    $t7, $t6, 8
/* 06D8 */ sra    $t4, $t3, 8
/* 06DC */ andi   $a2, $t4, 0xFF
/* 06E0 */ andi   $a3, $t7, 0xFF
/* 06E4 */ sb     $a3, 0x71($sp)
/* 06E8 */ sb     $a2, 0x72($sp)
/* 06EC */ addiu  $a0, $sp, 0x68
/* 06F0 */ jalr   $t9
/* 06F4 */ lbu    $a1, 0x73($sp)
/* 06F8 */ lw     $v1, 0x2C($s3)
/* 06FC */ lw     $gp, 0x4C($sp)
/* 0700 */ lw     $v0, 0x0($v1)
/* 0704 */ lwc1   $f18, 0x8($v0)
/* 0708 */ lwc1   $f6, 0x0($v0)
/* 070C */ lwc1   $f10, 0x4($v0)
/* 0710 */ trunc.w.s $f4, $f18
/* 0714 */ sh     $zero, 0x76($sp)
/* 0718 */ trunc.w.s $f8, $f6
/* 071C */ mfc1   $t7, $f4
/* 0720 */ trunc.w.s $f16, $f10
/* 0724 */ sh     $t7, 0x7E($sp)
/* 0728 */ mfc1   $s7, $f8
/* 072C */ lbu    $t8, 0x8($v1)
/* 0730 */ mfc1   $fp, $f16
/* 0734 */ sll    $t1, $s7, 16
/* 0738 */ addiu  $t9, $t8, -0x1
/* 073C */ sll    $t4, $fp, 16
/* 0740 */ sra    $s7, $t1, 16
/* 0744 */ blez   $t9, .L928
/* 0748 */ sra    $fp, $t4, 16
/* 074C */ sw     $v0, 0x84($sp)
.L750:
/* 0750 */ lw     $v0, 0x84($sp)
/* 0754 */ lw     $t9, GOT_bcopy($gp)
/* 0758 */ lw     $a0, GOT_ro($gp)
/* 075C */ lwc1   $f6, 0x34($v0)
/* 0760 */ lwc1   $f10, 0x38($v0)
/* 0764 */ lwc1   $f18, 0x3C($v0)
/* 0768 */ trunc.w.s $f8, $f6
/* 076C */ addiu  $v0, $v0, 0x34
/* 0770 */ sw     $v0, 0x84($sp)
/* 0774 */ trunc.w.s $f16, $f10
/* 0778 */ mfc1   $s4, $f8
/* 077C */ or     $a1, $s2, $zero
/* 0780 */ trunc.w.s $f4, $f18
/* 0784 */ mfc1   $s5, $f16
/* 0788 */ sll    $t1, $s4, 16
/* 078C */ sra    $s4, $t1, 16
/* 0790 */ mfc1   $s6, $f4
/* 0794 */ sll    $t4, $s5, 16
/* 0798 */ sra    $s5, $t4, 16
/* 079C */ sll    $t7, $s6, 16
/* 07A0 */ sra    $s6, $t7, 16
/* 07A4 */ addiu  $a2, $zero, 0x60
/* 07A8 */ jalr   $t9
/* 07AC */ addiu  $a0, $a0, %lo(ro_60)
/* 07B0 */ lw     $gp, 0x4C($sp)
/* 07B4 */ or     $s1, $zero, $zero
/* 07B8 */ sll    $t9, $s1, 4
.L7BC:
/* 07BC */ addu   $s0, $s2, $t9
/* 07C0 */ lh     $t0, 0x0($s0)
/* 07C4 */ lw     $t9, GOT_mathCosF($gp)
/* 07C8 */ lh     $a0, 0x18($s3)
/* 07CC */ mtc1   $t0, $f6
/* 07D0 */ jalr   $t9
/* 07D4 */ cvt.s.w $f20, $f6
/* 07D8 */ mul.s  $f8, $f0, $f20
/* 07DC */ lw     $gp, 0x4C($sp)
/* 07E0 */ trunc.w.s $f10, $f8
/* 07E4 */ mfc1   $t2, $f10
/* 07E8 */ nop
/* 07EC */ sh     $t2, 0x0($s0)
/* 07F0 */ lw     $t9, GOT_mathSinF($gp)
/* 07F4 */ lh     $a0, 0x18($s3)
/* 07F8 */ jalr   $t9
/* 07FC */ nop
/* 0800 */ neg.s  $f16, $f20
/* 0804 */ addiu  $s1, $s1, 0x1
/* 0808 */ mul.s  $f18, $f0, $f16
/* 080C */ sll    $t5, $s1, 16
/* 0810 */ sra    $s1, $t5, 16
/* 0814 */ lw     $gp, 0x4C($sp)
/* 0818 */ slti   $at, $s1, 0x6
/* 081C */ trunc.w.s $f4, $f18
/* 0820 */ mfc1   $t4, $f4
/* 0824 */ nop
/* 0828 */ sh     $t4, 0x4($s0)
/* 082C */ bnel   $at, $zero, .L7BC
/* 0830 */ sll    $t9, $s1, 4
/* 0834 */ or     $s1, $zero, $zero
/* 0838 */ lh     $v0, 0x7E($sp)
.L83C:
/* 083C */ sll    $t7, $s1, 4
/* 0840 */ addu   $s0, $s2, $t7
/* 0844 */ lh     $t8, 0x0($s0)
/* 0848 */ lh     $t0, 0x2($s0)
/* 084C */ lh     $t2, 0x4($s0)
/* 0850 */ addu   $t9, $t8, $s7
/* 0854 */ lh     $t8, 0x34($s0)
/* 0858 */ lh     $t4, 0x30($s0)
/* 085C */ lh     $t6, 0x32($s0)
/* 0860 */ addiu  $s1, $s1, 0x1
/* 0864 */ addu   $t1, $t0, $fp
/* 0868 */ sll    $t0, $s1, 16
/* 086C */ sra    $s1, $t0, 16
/* 0870 */ sh     $t9, 0x0($s0)
/* 0874 */ slti   $at, $s1, 0x3
/* 0878 */ addu   $t3, $t2, $v0
/* 087C */ addu   $t9, $t8, $s6
/* 0880 */ addu   $t5, $t4, $s4
/* 0884 */ addu   $t7, $t6, $s5
/* 0888 */ sh     $t3, 0x4($s0)
/* 088C */ sh     $t1, 0x2($s0)
/* 0890 */ sh     $t7, 0x32($s0)
/* 0894 */ sh     $t5, 0x30($s0)
/* 0898 */ bnez   $at, .L83C
/* 089C */ sh     $t9, 0x34($s0)
/* 08A0 */ lw     $t2, 0x68($sp)
/* 08A4 */ lui    $t4, 0x100
/* 08A8 */ lui    $at, 0x8000
/* 08AC */ addiu  $t3, $t2, 0x8
/* 08B0 */ sw     $t3, 0x68($sp)
/* 08B4 */ addu   $t5, $s2, $at
/* 08B8 */ ori    $t4, $t4, 0x600C
/* 08BC */ sw     $t4, 0x0($t2)
/* 08C0 */ sw     $t5, 0x4($t2)
/* 08C4 */ lw     $t9, GOT_dlTriangles($gp)
/* 08C8 */ lw     $a1, GOT_ro($gp)
/* 08CC */ addiu  $a0, $sp, 0x68
/* 08D0 */ addiu  $a2, $zero, 0x6
/* 08D4 */ jalr   $t9
/* 08D8 */ addiu  $a1, $a1, %lo(ro_0)
/* 08DC */ lh     $v0, 0x76($sp)
/* 08E0 */ sh     $s6, 0x7E($sp)
/* 08E4 */ sll    $s7, $s4, 16
/* 08E8 */ addiu  $v0, $v0, 0x1
/* 08EC */ sll    $t8, $v0, 16
/* 08F0 */ sra    $t9, $t8, 16
/* 08F4 */ sh     $t9, 0x76($sp)
/* 08F8 */ lw     $t0, 0x2C($s3)
/* 08FC */ sll    $fp, $s5, 16
/* 0900 */ sra    $t6, $s7, 16
/* 0904 */ lbu    $t1, 0x8($t0)
/* 0908 */ sra    $t7, $fp, 16
/* 090C */ lw     $gp, 0x4C($sp)
/* 0910 */ addiu  $t2, $t1, -0x1
/* 0914 */ slt    $at, $t9, $t2
/* 0918 */ addiu  $s2, $s2, 0x60
/* 091C */ or     $s7, $t6, $zero
/* 0920 */ bnez   $at, .L750
/* 0924 */ or     $fp, $t7, $zero
.L928:
/* 0928 */ lw     $t9, GOT_lightSetPrimColour($gp)
/* 092C */ addiu  $a0, $sp, 0x68
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ lw     $t3, 0x68($sp)
/* 093C */ lw     $t4, 0x94($sp)
/* 0940 */ lw     $gp, 0x4C($sp)
/* 0944 */ sw     $t3, 0x0($t4)
/* 0948 */ lw     $t5, 0x9C($sp)
/* 094C */ sw     $s2, 0x0($t5)
.L950:
/* 0950 */ lw     $ra, 0x54($sp)
.L954:
/* 0954 */ ldc1   $f20, 0x20($sp)
/* 0958 */ lw     $s0, 0x2C($sp)
/* 095C */ lw     $s1, 0x30($sp)
/* 0960 */ lw     $s2, 0x34($sp)
/* 0964 */ lw     $s3, 0x38($sp)
/* 0968 */ lw     $s4, 0x3C($sp)
/* 096C */ lw     $s5, 0x40($sp)
/* 0970 */ lw     $s6, 0x44($sp)
/* 0974 */ lw     $s7, 0x48($sp)
/* 0978 */ lw     $fp, 0x50($sp)
/* 097C */ jr     $ra
/* 0980 */ addiu  $sp, $sp, 0x90

# export 4
glabel DFropenode_free
/* 0984 */ lui    $gp, 0x0
/* 0988 */ ori    $gp, $gp, 0x0
/* 098C */ nop
/* 0990 */ addiu  $sp, $sp, -0x48
/* 0994 */ lw     $v0, GOT_data($gp)
/* 0998 */ sw     $s0, 0x14($sp)
/* 099C */ or     $s0, $a0, $zero
/* 09A0 */ sw     $ra, 0x24($sp)
/* 09A4 */ sw     $gp, 0x20($sp)
/* 09A8 */ sw     $s2, 0x1C($sp)
/* 09AC */ sw     $s1, 0x18($sp)
/* 09B0 */ sw     $a1, 0x4C($sp)
/* 09B4 */ addiu  $v0, $v0, %lo(data_4)
/* 09B8 */ lbu    $t6, 0x0($v0)
/* 09BC */ lw     $s1, 0x4C($s0)
/* 09C0 */ lw     $s2, 0xB8($s0)
/* 09C4 */ addiu  $t7, $t6, -0x1
/* 09C8 */ andi   $t8, $t7, 0xFF
/* 09CC */ bnez   $t8, .L9E8
/* 09D0 */ sb     $t7, 0x0($v0)
/* 09D4 */ lw     $t9, GOT_texFreeTexture($gp)
/* 09D8 */ lw     $a0, GOT_data($gp)
/* 09DC */ jalr   $t9
/* 09E0 */ lw     $a0, %lo(data_0)($a0)
/* 09E4 */ lw     $gp, 0x20($sp)
.L9E8:
/* 09E8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 09EC */ or     $a0, $s0, $zero
/* 09F0 */ addiu  $a1, $zero, 0x19
/* 09F4 */ jalr   $t9
/* 09F8 */ nop
/* 09FC */ lbu    $t9, 0x18($s1)
/* 0A00 */ lw     $gp, 0x20($sp)
/* 0A04 */ andi   $t0, $t9, 0x1
/* 0A08 */ beql   $t0, $zero, .LA2C
/* 0A0C */ lw     $s1, 0x0($s2)
/* 0A10 */ lw     $t9, GOT_text($gp)
/* 0A14 */ lw     $a0, 0x2C($s2)
/* 0A18 */ addiu  $t9, $t9, %lo(DFropenode_freeRope)
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lw     $gp, 0x20($sp)
/* 0A28 */ lw     $s1, 0x0($s2)
.LA2C:
/* 0A2C */ beql   $s1, $zero, .LAA0
/* 0A30 */ lw     $ra, 0x24($sp)
/* 0A34 */ lw     $t9, GOT_objGetGroup($gp)
/* 0A38 */ addiu  $a0, $zero, 0x19
/* 0A3C */ addiu  $a1, $sp, 0x38
/* 0A40 */ jalr   $t9
/* 0A44 */ nop
/* 0A48 */ lw     $t1, 0x38($sp)
/* 0A4C */ lw     $gp, 0x20($sp)
/* 0A50 */ or     $s2, $zero, $zero
/* 0A54 */ blez   $t1, .LA9C
/* 0A58 */ or     $s0, $v0, $zero
/* 0A5C */ lw     $t2, 0x0($s0)
.LA60:
/* 0A60 */ bnel   $s1, $t2, .LA88
/* 0A64 */ lw     $t5, 0x38($sp)
/* 0A68 */ lw     $t3, 0x68($s1)
/* 0A6C */ or     $a0, $s1, $zero
/* 0A70 */ lw     $t4, 0x0($t3)
/* 0A74 */ lw     $t9, 0x44($t4)
/* 0A78 */ jalr   $t9
/* 0A7C */ nop
/* 0A80 */ lw     $gp, 0x20($sp)
/* 0A84 */ lw     $t5, 0x38($sp)
.LA88:
/* 0A88 */ addiu  $s2, $s2, 0x1
/* 0A8C */ addiu  $s0, $s0, 0x4
/* 0A90 */ slt    $at, $s2, $t5
/* 0A94 */ bnel   $at, $zero, .LA60
/* 0A98 */ lw     $t2, 0x0($s0)
.LA9C:
/* 0A9C */ lw     $ra, 0x24($sp)
.LAA0:
/* 0AA0 */ lw     $s0, 0x14($sp)
/* 0AA4 */ lw     $s1, 0x18($sp)
/* 0AA8 */ lw     $s2, 0x1C($sp)
/* 0AAC */ jr     $ra
/* 0AB0 */ addiu  $sp, $sp, 0x48

# export 5
glabel DFropenode_getModelFlags
/* 0AB4 */ sw     $a0, 0x0($sp)
/* 0AB8 */ addiu  $v0, $zero, 0x1
/* 0ABC */ jr     $ra
/* 0AC0 */ nop

# export 6
glabel DFropenode_getStateSize
/* 0AC4 */ sw     $a0, 0x0($sp)
/* 0AC8 */ sw     $a1, 0x4($sp)
/* 0ACC */ addiu  $v0, $zero, 0x34
/* 0AD0 */ jr     $ra
/* 0AD4 */ nop

# Recalculates length, angle and bounding box of the rope while its ends are moved.
glabel DFropenode_seqCallback
/* 0AD8 */ lui    $gp, 0x0
/* 0ADC */ ori    $gp, $gp, 0x0
/* 0AE0 */ nop
/* 0AE4 */ addiu  $sp, $sp, -0x38
/* 0AE8 */ sw     $a2, 0x40($sp)
/* 0AEC */ or     $a2, $a0, $zero
/* 0AF0 */ sw     $ra, 0x1C($sp)
/* 0AF4 */ sw     $gp, 0x18($sp)
/* 0AF8 */ sw     $a0, 0x38($sp)
/* 0AFC */ sw     $a1, 0x3C($sp)
/* 0B00 */ sw     $a3, 0x44($sp)
/* 0B04 */ lw     $v0, 0x4C($a2)
/* 0B08 */ lbu    $t6, 0x18($v0)
/* 0B0C */ andi   $t7, $t6, 0x1
/* 0B10 */ beql   $t7, $zero, .LB28
/* 0B14 */ lw     $a3, 0xB8($a2)
/* 0B18 */ lw     $a3, 0xB8($a2)
/* 0B1C */ b      .LB44
/* 0B20 */ lw     $t0, 0x0($a3)
/* 0B24 */ lw     $a3, 0xB8($a2)
.LB28:
/* 0B28 */ or     $t0, $a2, $zero
/* 0B2C */ lw     $a2, 0x0($a3)
/* 0B30 */ bnel   $a2, $zero, .LB44
/* 0B34 */ lw     $a3, 0xB8($a2)
/* 0B38 */ b      .LDEC
/* 0B3C */ or     $v0, $zero, $zero
/* 0B40 */ lw     $a3, 0xB8($a2)
.LB44:
/* 0B44 */ lwc1   $f8, 0x10($t0)
/* 0B48 */ lwc1   $f10, 0x10($a2)
/* 0B4C */ lwc1   $f4, 0xC($t0)
/* 0B50 */ lwc1   $f6, 0xC($a2)
/* 0B54 */ sub.s  $f16, $f8, $f10
/* 0B58 */ lw     $t9, GOT_arctan2f($gp)
/* 0B5C */ sub.s  $f12, $f4, $f6
/* 0B60 */ swc1   $f16, 0x24($sp)
/* 0B64 */ lwc1   $f4, 0x14($a2)
/* 0B68 */ lwc1   $f18, 0x14($t0)
/* 0B6C */ swc1   $f12, 0x28($sp)
/* 0B70 */ sw     $t0, 0x2C($sp)
/* 0B74 */ sub.s  $f14, $f18, $f4
/* 0B78 */ sw     $a3, 0x30($sp)
/* 0B7C */ sw     $a2, 0x38($sp)
/* 0B80 */ jalr   $t9
/* 0B84 */ swc1   $f14, 0x20($sp)
/* 0B88 */ sll    $a0, $v0, 16
/* 0B8C */ sll    $v1, $v0, 16
/* 0B90 */ sra    $t9, $a0, 16
/* 0B94 */ ori    $at, $zero, 0x8001
/* 0B98 */ sra    $t8, $v1, 16
/* 0B9C */ slt    $at, $t9, $at
/* 0BA0 */ or     $v1, $t8, $zero
/* 0BA4 */ lw     $gp, 0x18($sp)
/* 0BA8 */ lw     $a2, 0x38($sp)
/* 0BAC */ lw     $a3, 0x30($sp)
/* 0BB0 */ lw     $t0, 0x2C($sp)
/* 0BB4 */ bnez   $at, .LBD0
/* 0BB8 */ lwc1   $f14, 0x20($sp)
/* 0BBC */ lui    $at, 0xFFFF
/* 0BC0 */ ori    $at, $at, 0x1
/* 0BC4 */ addu   $v1, $t9, $at
/* 0BC8 */ sll    $t1, $v1, 16
/* 0BCC */ sra    $v1, $t1, 16
.LBD0:
/* 0BD0 */ slti   $at, $v1, -0x8000
/* 0BD4 */ beqz   $at, .LBEC
/* 0BD8 */ lwc1   $f0, 0x28($sp)
/* 0BDC */ ori    $at, $zero, 0xFFFF
/* 0BE0 */ addu   $v1, $v1, $at
/* 0BE4 */ sll    $t3, $v1, 16
/* 0BE8 */ sra    $v1, $t3, 16
.LBEC:
/* 0BEC */ mul.s  $f6, $f0, $f0
/* 0BF0 */ lwc1   $f2, 0x24($sp)
/* 0BF4 */ sh     $v1, 0x18($a3)
/* 0BF8 */ lw     $t9, GOT_sqrtf($gp)
/* 0BFC */ mul.s  $f8, $f2, $f2
/* 0C00 */ swc1   $f14, 0x20($sp)
/* 0C04 */ sw     $t0, 0x2C($sp)
/* 0C08 */ mul.s  $f16, $f14, $f14
/* 0C0C */ sw     $a3, 0x30($sp)
/* 0C10 */ sw     $a2, 0x38($sp)
/* 0C14 */ add.s  $f10, $f6, $f8
/* 0C18 */ jalr   $t9
/* 0C1C */ add.s  $f12, $f10, $f16
/* 0C20 */ lw     $a3, 0x30($sp)
/* 0C24 */ lw     $gp, 0x18($sp)
/* 0C28 */ lw     $a2, 0x38($sp)
/* 0C2C */ lw     $v1, 0x2C($a3)
/* 0C30 */ lw     $at, GOT_ro($gp)
/* 0C34 */ lw     $t0, 0x2C($sp)
/* 0C38 */ lbu    $t5, 0x8($v1)
/* 0C3C */ lwc1   $f6, %lo(ro_11C)($at)
/* 0C40 */ lwc1   $f14, 0x20($sp)
/* 0C44 */ addiu  $t6, $t5, -0x1
/* 0C48 */ mtc1   $t6, $f18
/* 0C4C */ lw     $a0, 0x4($v1)
/* 0C50 */ swc1   $f6, 0x38($v1)
/* 0C54 */ lw     $v1, 0x2C($a3)
/* 0C58 */ cvt.s.w $f4, $f18
/* 0C5C */ or     $v0, $zero, $zero
/* 0C60 */ lbu    $a1, 0x8($v1)
/* 0C64 */ addiu  $a1, $a1, -0x1
/* 0C68 */ blez   $a1, .LC94
/* 0C6C */ div.s  $f2, $f0, $f4
/* 0C70 */ swc1   $f2, 0xC($a0)
.LC74:
/* 0C74 */ lw     $v1, 0x2C($a3)
/* 0C78 */ addiu  $v0, $v0, 0x1
/* 0C7C */ addiu  $a0, $a0, 0x24
/* 0C80 */ lbu    $a1, 0x8($v1)
/* 0C84 */ addiu  $a1, $a1, -0x1
/* 0C88 */ slt    $at, $v0, $a1
/* 0C8C */ bnel   $at, $zero, .LC74
/* 0C90 */ swc1   $f2, 0xC($a0)
.LC94:
/* 0C94 */ sll    $a0, $a1, 2
/* 0C98 */ subu   $a0, $a0, $a1
/* 0C9C */ lw     $t7, 0x0($v1)
/* 0CA0 */ sll    $a0, $a0, 2
/* 0CA4 */ lwc1   $f8, 0x28($sp)
/* 0CA8 */ addu   $a0, $a0, $a1
/* 0CAC */ sll    $a0, $a0, 2
/* 0CB0 */ addu   $t8, $t7, $a0
/* 0CB4 */ swc1   $f8, 0x0($t8)
/* 0CB8 */ lw     $t9, 0x2C($a3)
/* 0CBC */ lwc1   $f10, 0x24($sp)
/* 0CC0 */ mtc1   $zero, $f8
/* 0CC4 */ lw     $t1, 0x0($t9)
/* 0CC8 */ addu   $t2, $t1, $a0
/* 0CCC */ swc1   $f10, 0x4($t2)
/* 0CD0 */ lw     $t3, 0x2C($a3)
/* 0CD4 */ lw     $t4, 0x0($t3)
/* 0CD8 */ addu   $t5, $t4, $a0
/* 0CDC */ swc1   $f14, 0x8($t5)
/* 0CE0 */ lwc1   $f16, 0xC($a2)
/* 0CE4 */ swc1   $f16, 0x4($a3)
/* 0CE8 */ lwc1   $f18, 0x14($a2)
/* 0CEC */ lwc1   $f12, 0x4($a3)
/* 0CF0 */ swc1   $f18, 0xC($a3)
/* 0CF4 */ lwc1   $f4, 0xC($t0)
/* 0CF8 */ swc1   $f4, 0x8($a3)
/* 0CFC */ lwc1   $f0, 0x8($a3)
/* 0D00 */ lwc1   $f6, 0x14($t0)
/* 0D04 */ c.lt.s $f0, $f12
/* 0D08 */ swc1   $f6, 0x10($a3)
/* 0D0C */ bc1fl  .LD20
/* 0D10 */ lwc1   $f0, 0x10($a3)
/* 0D14 */ swc1   $f0, 0x4($a3)
/* 0D18 */ swc1   $f12, 0x8($a3)
/* 0D1C */ lwc1   $f0, 0x10($a3)
.LD20:
/* 0D20 */ lwc1   $f12, 0xC($a3)
/* 0D24 */ c.lt.s $f0, $f12
/* 0D28 */ nop
/* 0D2C */ bc1fl  .LD40
/* 0D30 */ lwc1   $f2, 0x14($a3)
/* 0D34 */ swc1   $f0, 0xC($a3)
/* 0D38 */ swc1   $f12, 0x10($a3)
/* 0D3C */ lwc1   $f2, 0x14($a3)
.LD40:
/* 0D40 */ c.eq.s $f8, $f2
/* 0D44 */ nop
/* 0D48 */ bc1tl  .LDB4
/* 0D4C */ lui    $at, 0x41C8
/* 0D50 */ lw     $v1, 0x2C($a3)
/* 0D54 */ lwc1   $f10, 0x10($a2)
/* 0D58 */ or     $v0, $zero, $zero
/* 0D5C */ lbu    $a1, 0x8($v1)
/* 0D60 */ or     $a0, $zero, $zero
/* 0D64 */ sub.s  $f0, $f2, $f10
/* 0D68 */ addiu  $a1, $a1, -0x1
/* 0D6C */ blezl  $a1, .LDB4
/* 0D70 */ lui    $at, 0x41C8
.LD74:
/* 0D74 */ lw     $t6, 0x0($v1)
/* 0D78 */ addiu  $v0, $v0, 0x1
/* 0D7C */ addu   $a2, $t6, $a0
/* 0D80 */ lwc1   $f16, 0x4($a2)
/* 0D84 */ c.lt.s $f16, $f0
/* 0D88 */ nop
/* 0D8C */ bc1fl  .LDA8
/* 0D90 */ slt    $at, $v0, $a1
/* 0D94 */ swc1   $f0, 0x4($a2)
/* 0D98 */ lw     $v1, 0x2C($a3)
/* 0D9C */ lbu    $a1, 0x8($v1)
/* 0DA0 */ addiu  $a1, $a1, -0x1
/* 0DA4 */ slt    $at, $v0, $a1
.LDA8:
/* 0DA8 */ bnez   $at, .LD74
/* 0DAC */ addiu  $a0, $a0, 0x34
/* 0DB0 */ lui    $at, 0x41C8
.LDB4:
/* 0DB4 */ mtc1   $at, $f0
/* 0DB8 */ lwc1   $f18, 0x4($a3)
/* 0DBC */ lwc1   $f6, 0xC($a3)
/* 0DC0 */ lwc1   $f10, 0x8($a3)
/* 0DC4 */ sub.s  $f4, $f18, $f0
/* 0DC8 */ lwc1   $f18, 0x10($a3)
/* 0DCC */ or     $v0, $zero, $zero
/* 0DD0 */ sub.s  $f8, $f6, $f0
/* 0DD4 */ swc1   $f4, 0x4($a3)
/* 0DD8 */ add.s  $f16, $f10, $f0
/* 0DDC */ swc1   $f8, 0xC($a3)
/* 0DE0 */ add.s  $f4, $f18, $f0
/* 0DE4 */ swc1   $f16, 0x8($a3)
/* 0DE8 */ swc1   $f4, 0x10($a3)
.LDEC:
/* 0DEC */ lw     $ra, 0x1C($sp)
/* 0DF0 */ addiu  $sp, $sp, 0x38
/* 0DF4 */ jr     $ra
/* 0DF8 */ nop

# Export: the vertical plane of the rope (0x1C to 0x28).
# export 7
glabel DFropenode_getPlane
/* 0DFC */ lw     $v0, 0xB8($a0)
/* 0E00 */ lwc1   $f4, 0x1C($v0)
/* 0E04 */ swc1   $f4, 0x0($a1)
/* 0E08 */ lwc1   $f6, 0x20($v0)
/* 0E0C */ swc1   $f6, 0x4($a1)
/* 0E10 */ lwc1   $f8, 0x24($v0)
/* 0E14 */ swc1   $f8, 0x8($a1)
/* 0E18 */ lwc1   $f10, 0x28($v0)
/* 0E1C */ swc1   $f10, 0xC($a1)
/* 0E20 */ jr     $ra
/* 0E24 */ nop

# Export: position on the rope at a value of node + fraction.
# export 8
glabel DFropenode_getPointAt
/* 0E28 */ mtc1   $a1, $f12
/* 0E2C */ nop
/* 0E30 */ trunc.w.s $f4, $f12
/* 0E34 */ mfc1   $a1, $f4
/* 0E38 */ lw     $v0, 0xB8($a0)
/* 0E3C */ sll    $v1, $a1, 24
/* 0E40 */ lw     $t2, 0x2C($v0)
/* 0E44 */ sra    $t7, $v1, 24
/* 0E48 */ sll    $t8, $a1, 24
/* 0E4C */ sra    $t9, $t8, 24
/* 0E50 */ sll    $t0, $t7, 2
/* 0E54 */ mtc1   $t9, $f6
/* 0E58 */ subu   $t0, $t0, $t7
/* 0E5C */ lw     $t3, 0x0($t2)
/* 0E60 */ sll    $t0, $t0, 2
/* 0E64 */ addu   $t0, $t0, $t7
/* 0E68 */ cvt.s.w $f8, $f6
/* 0E6C */ sll    $t0, $t0, 2
/* 0E70 */ addu   $t1, $t3, $t0
/* 0E74 */ lwc1   $f2, 0x0($t1)
/* 0E78 */ lwc1   $f10, 0x34($t1)
/* 0E7C */ lwc1   $f18, 0x38($t1)
/* 0E80 */ sub.s  $f12, $f12, $f8
/* 0E84 */ lwc1   $f4, 0x4($t1)
/* 0E88 */ lwc1   $f8, 0x8($t1)
/* 0E8C */ sub.s  $f0, $f10, $f2
/* 0E90 */ lwc1   $f10, 0xC($a0)
/* 0E94 */ lwc1   $f6, 0x3C($t1)
/* 0E98 */ sub.s  $f14, $f18, $f4
/* 0E9C */ mul.s  $f4, $f0, $f12
/* 0EA0 */ add.s  $f18, $f2, $f10
/* 0EA4 */ sub.s  $f16, $f6, $f8
/* 0EA8 */ add.s  $f6, $f18, $f4
/* 0EAC */ mul.s  $f4, $f14, $f12
/* 0EB0 */ swc1   $f6, 0x0($a2)
/* 0EB4 */ lw     $t4, 0x2C($v0)
/* 0EB8 */ lwc1   $f10, 0x10($a0)
/* 0EBC */ lw     $t5, 0x0($t4)
/* 0EC0 */ addu   $t6, $t5, $t0
/* 0EC4 */ lwc1   $f8, 0x4($t6)
/* 0EC8 */ add.s  $f18, $f8, $f10
/* 0ECC */ add.s  $f6, $f18, $f4
/* 0ED0 */ mul.s  $f4, $f16, $f12
/* 0ED4 */ swc1   $f6, 0x0($a3)
/* 0ED8 */ lw     $t7, 0x2C($v0)
/* 0EDC */ lwc1   $f10, 0x14($a0)
/* 0EE0 */ lw     $t2, 0x10($sp)
/* 0EE4 */ lw     $t8, 0x0($t7)
/* 0EE8 */ addu   $t9, $t8, $t0
/* 0EEC */ lwc1   $f8, 0x8($t9)
/* 0EF0 */ add.s  $f18, $f8, $f10
/* 0EF4 */ add.s  $f6, $f18, $f4
/* 0EF8 */ swc1   $f6, 0x0($t2)
/* 0EFC */ jr     $ra
/* 0F00 */ nop

# Export: advances such a value by a distance.
# export 9
glabel DFropenode_moveAlong
/* 0F04 */ lui    $gp, 0x0
/* 0F08 */ ori    $gp, $gp, 0x0
/* 0F0C */ nop
/* 0F10 */ addiu  $sp, $sp, -0x38
/* 0F14 */ sw     $ra, 0x1C($sp)
/* 0F18 */ sw     $gp, 0x18($sp)
/* 0F1C */ sw     $a2, 0x40($sp)
/* 0F20 */ lwc1   $f0, 0x0($a1)
/* 0F24 */ lw     $a2, 0xB8($a0)
/* 0F28 */ trunc.w.s $f4, $f0
/* 0F2C */ mfc1   $v1, $f4
/* 0F30 */ nop
/* 0F34 */ sll    $t7, $v1, 24
/* 0F38 */ sra    $v1, $t7, 24
/* 0F3C */ mtc1   $v1, $f6
/* 0F40 */ sll    $t1, $v1, 2
/* 0F44 */ subu   $t1, $t1, $v1
/* 0F48 */ cvt.s.w $f16, $f6
/* 0F4C */ sll    $t1, $t1, 2
/* 0F50 */ addu   $t1, $t1, $v1
/* 0F54 */ sll    $t1, $t1, 2
/* 0F58 */ sub.s  $f8, $f0, $f16
/* 0F5C */ swc1   $f8, 0x0($a1)
/* 0F60 */ lw     $t9, 0x2C($a2)
/* 0F64 */ lw     $t0, 0x0($t9)
/* 0F68 */ lw     $t9, GOT_sqrtf($gp)
/* 0F6C */ addu   $v0, $t0, $t1
/* 0F70 */ lwc1   $f10, 0x0($v0)
/* 0F74 */ lwc1   $f18, 0x34($v0)
/* 0F78 */ lwc1   $f4, 0x8($v0)
/* 0F7C */ lwc1   $f6, 0x3C($v0)
/* 0F80 */ sub.s  $f2, $f10, $f18
/* 0F84 */ swc1   $f16, 0x24($sp)
/* 0F88 */ sw     $a1, 0x3C($sp)
/* 0F8C */ sub.s  $f14, $f4, $f6
/* 0F90 */ mul.s  $f8, $f2, $f2
/* 0F94 */ nop
/* 0F98 */ mul.s  $f10, $f14, $f14
/* 0F9C */ jalr   $t9
/* 0FA0 */ add.s  $f12, $f8, $f10
/* 0FA4 */ lwc1   $f2, 0x40($sp)
/* 0FA8 */ lw     $a1, 0x3C($sp)
/* 0FAC */ lwc1   $f16, 0x24($sp)
/* 0FB0 */ div.s  $f2, $f2, $f0
/* 0FB4 */ lwc1   $f18, 0x0($a1)
/* 0FB8 */ lw     $gp, 0x18($sp)
/* 0FBC */ add.s  $f4, $f18, $f2
/* 0FC0 */ swc1   $f4, 0x0($a1)
/* 0FC4 */ lwc1   $f6, 0x0($a1)
/* 0FC8 */ add.s  $f8, $f6, $f16
/* 0FCC */ swc1   $f8, 0x0($a1)
/* 0FD0 */ lw     $ra, 0x1C($sp)
/* 0FD4 */ jr     $ra
/* 0FD8 */ addiu  $sp, $sp, 0x38

# Export: adds a load to the two nodes around a point (climber's weight).
# export 10
glabel DFropenode_pullDown
/* 0FDC */ lui    $gp, 0x0
/* 0FE0 */ ori    $gp, $gp, 0x0
/* 0FE4 */ nop
/* 0FE8 */ mtc1   $a1, $f12
/* 0FEC */ mtc1   $a2, $f14
/* 0FF0 */ trunc.w.s $f4, $f12
/* 0FF4 */ mfc1   $t7, $f4
/* 0FF8 */ lw     $v0, 0xB8($a0)
/* 0FFC */ lui    $at, 0x3F80
/* 1000 */ sll    $t8, $t7, 24
/* 1004 */ sra    $t9, $t8, 24
/* 1008 */ mtc1   $t9, $f6
/* 100C */ lw     $t4, 0x2C($v0)
/* 1010 */ cvt.s.w $f8, $f6
/* 1014 */ lw     $t5, 0x0($t4)
/* 1018 */ sub.s  $f12, $f12, $f8
/* 101C */ trunc.w.s $f10, $f12
/* 1020 */ mfc1   $v1, $f10
/* 1024 */ nop
/* 1028 */ sll    $t2, $v1, 24
/* 102C */ sra    $t3, $t2, 24
/* 1030 */ mtc1   $t3, $f16
/* 1034 */ sll    $a1, $v1, 24
/* 1038 */ sra    $t1, $a1, 24
/* 103C */ cvt.s.w $f18, $f16
/* 1040 */ sll    $a2, $t1, 2
/* 1044 */ subu   $a2, $a2, $t1
/* 1048 */ sll    $a2, $a2, 2
/* 104C */ addu   $a2, $a2, $t1
/* 1050 */ sll    $a2, $a2, 2
/* 1054 */ sub.s  $f12, $f12, $f18
/* 1058 */ addu   $a3, $t5, $a2
/* 105C */ lwc1   $f4, 0x1C($a3)
/* 1060 */ mtc1   $at, $f16
/* 1064 */ mul.s  $f6, $f14, $f12
/* 1068 */ sub.s  $f18, $f16, $f12
/* 106C */ add.s  $f8, $f4, $f6
/* 1070 */ mul.s  $f4, $f14, $f18
/* 1074 */ swc1   $f8, 0x1C($a3)
/* 1078 */ lw     $t6, 0x2C($v0)
/* 107C */ lw     $t7, 0x0($t6)
/* 1080 */ addu   $a3, $t7, $a2
/* 1084 */ lwc1   $f10, 0x1C($a3)
/* 1088 */ add.s  $f6, $f10, $f4
/* 108C */ swc1   $f6, 0x1C($a3)
/* 1090 */ jr     $ra
/* 1094 */ nop

# Export: distance and place of the nearest point of the rope, if inside its box.
# export 11
glabel DFropenode_findNearest
/* 1098 */ lui    $gp, 0x0
/* 109C */ ori    $gp, $gp, 0x0
/* 10A0 */ nop
/* 10A4 */ addiu  $sp, $sp, -0xC0
/* 10A8 */ sdc1   $f26, 0x40($sp)
/* 10AC */ sdc1   $f24, 0x38($sp)
/* 10B0 */ sdc1   $f22, 0x30($sp)
/* 10B4 */ mtc1   $a1, $f22
/* 10B8 */ mtc1   $a3, $f24
/* 10BC */ mtc1   $a2, $f26
/* 10C0 */ sw     $ra, 0x84($sp)
/* 10C4 */ sw     $fp, 0x80($sp)
/* 10C8 */ sw     $gp, 0x7C($sp)
/* 10CC */ sw     $s7, 0x78($sp)
/* 10D0 */ sw     $s6, 0x74($sp)
/* 10D4 */ sw     $s5, 0x70($sp)
/* 10D8 */ sw     $s4, 0x6C($sp)
/* 10DC */ sw     $s3, 0x68($sp)
/* 10E0 */ sw     $s2, 0x64($sp)
/* 10E4 */ sw     $s1, 0x60($sp)
/* 10E8 */ sw     $s0, 0x5C($sp)
/* 10EC */ sdc1   $f30, 0x50($sp)
/* 10F0 */ sdc1   $f28, 0x48($sp)
/* 10F4 */ sdc1   $f20, 0x28($sp)
/* 10F8 */ lw     $v0, 0x4C($a0)
/* 10FC */ lw     $s3, 0xB8($a0)
/* 1100 */ lbu    $t6, 0x18($v0)
/* 1104 */ andi   $t7, $t6, 0x1
/* 1108 */ bnel   $t7, $zero, .L111C
/* 110C */ lw     $t8, 0x0($s3)
/* 1110 */ b      .L1314
/* 1114 */ or     $v0, $zero, $zero
/* 1118 */ lw     $t8, 0x0($s3)
.L111C:
/* 111C */ bnel   $t8, $zero, .L1130
/* 1120 */ lwc1   $f4, 0x4($s3)
/* 1124 */ b      .L1314
/* 1128 */ or     $v0, $zero, $zero
/* 112C */ lwc1   $f4, 0x4($s3)
.L1130:
/* 1130 */ c.lt.s $f22, $f4
/* 1134 */ nop
/* 1138 */ bc1t   .L117C
/* 113C */ nop
/* 1140 */ lwc1   $f6, 0x8($s3)
/* 1144 */ c.lt.s $f6, $f22
/* 1148 */ nop
/* 114C */ bc1t   .L117C
/* 1150 */ nop
/* 1154 */ lwc1   $f8, 0xC($s3)
/* 1158 */ c.lt.s $f24, $f8
/* 115C */ nop
/* 1160 */ bc1t   .L117C
/* 1164 */ nop
/* 1168 */ lwc1   $f10, 0x10($s3)
/* 116C */ c.lt.s $f10, $f24
/* 1170 */ nop
/* 1174 */ bc1f   .L1184
/* 1178 */ nop
.L117C:
/* 117C */ b      .L1314
/* 1180 */ or     $v0, $zero, $zero
.L1184:
/* 1184 */ lw     $at, GOT_ro($gp)
/* 1188 */ lw     $s2, 0xD0($sp)
/* 118C */ or     $s0, $zero, $zero
/* 1190 */ lwc1   $f16, %lo(ro_120)($at)
/* 1194 */ or     $fp, $zero, $zero
/* 1198 */ or     $s1, $zero, $zero
/* 119C */ swc1   $f16, 0x0($s2)
/* 11A0 */ lw     $t9, 0x2C($s3)
/* 11A4 */ lwc1   $f18, 0xC($a0)
/* 11A8 */ lwc1   $f4, 0x10($a0)
/* 11AC */ lbu    $v0, 0x8($t9)
/* 11B0 */ lwc1   $f6, 0x14($a0)
/* 11B4 */ sub.s  $f22, $f22, $f18
/* 11B8 */ addiu  $t0, $v0, -0x1
/* 11BC */ sub.s  $f26, $f26, $f4
/* 11C0 */ blez   $t0, .L12E4
/* 11C4 */ sub.s  $f24, $f24, $f6
/* 11C8 */ lui    $at, 0x3F80
/* 11CC */ mtc1   $at, $f30
/* 11D0 */ mtc1   $zero, $f28
/* 11D4 */ addiu  $s7, $sp, 0xAC
/* 11D8 */ addiu  $s6, $sp, 0xB0
/* 11DC */ addiu  $s5, $sp, 0xB4
/* 11E0 */ lw     $s4, 0xD4($sp)
/* 11E4 */ swc1   $f22, 0xB4($sp)
.L11E8:
/* 11E8 */ swc1   $f26, 0xB0($sp)
/* 11EC */ swc1   $f24, 0xAC($sp)
/* 11F0 */ lw     $t1, 0x2C($s3)
/* 11F4 */ lw     $t9, GOT_text($gp)
/* 11F8 */ or     $a0, $s5, $zero
/* 11FC */ lw     $t2, 0x0($t1)
/* 1200 */ addiu  $t9, $t9, %lo(DFropenode_nearestOnSegment)
/* 1204 */ or     $a1, $s6, $zero
/* 1208 */ addu   $v0, $t2, $s1
/* 120C */ lwc1   $f8, 0x4($v0)
/* 1210 */ lw     $a3, 0x0($v0)
/* 1214 */ or     $a2, $s7, $zero
/* 1218 */ swc1   $f8, 0x10($sp)
/* 121C */ lwc1   $f10, 0x8($v0)
/* 1220 */ swc1   $f10, 0x14($sp)
/* 1224 */ lwc1   $f16, 0x34($v0)
/* 1228 */ swc1   $f16, 0x18($sp)
/* 122C */ lwc1   $f18, 0x38($v0)
/* 1230 */ swc1   $f18, 0x1C($sp)
/* 1234 */ lwc1   $f4, 0x3C($v0)
/* 1238 */ jalr   $t9
/* 123C */ swc1   $f4, 0x20($sp)
/* 1240 */ c.le.s $f28, $f0
/* 1244 */ lw     $gp, 0x7C($sp)
/* 1248 */ mov.s  $f20, $f0
/* 124C */ bc1fl  .L12C8
/* 1250 */ lw     $t3, 0x2C($s3)
/* 1254 */ c.lt.s $f0, $f30
/* 1258 */ lwc1   $f6, 0xB4($sp)
/* 125C */ lwc1   $f8, 0xB0($sp)
/* 1260 */ bc1fl  .L12C8
/* 1264 */ lw     $t3, 0x2C($s3)
/* 1268 */ sub.s  $f0, $f6, $f22
/* 126C */ lwc1   $f10, 0xAC($sp)
/* 1270 */ lw     $t9, GOT_sqrtf($gp)
/* 1274 */ sub.s  $f2, $f8, $f26
/* 1278 */ mul.s  $f16, $f0, $f0
/* 127C */ sub.s  $f14, $f10, $f24
/* 1280 */ mul.s  $f18, $f2, $f2
/* 1284 */ add.s  $f4, $f16, $f18
/* 1288 */ mul.s  $f6, $f14, $f14
/* 128C */ jalr   $t9
/* 1290 */ add.s  $f12, $f4, $f6
/* 1294 */ lwc1   $f8, 0x0($s2)
/* 1298 */ lw     $gp, 0x7C($sp)
/* 129C */ c.lt.s $f0, $f8
/* 12A0 */ nop
/* 12A4 */ bc1fl  .L12C8
/* 12A8 */ lw     $t3, 0x2C($s3)
/* 12AC */ mtc1   $s0, $f10
/* 12B0 */ swc1   $f0, 0x0($s2)
/* 12B4 */ addiu  $fp, $s0, 0x1
/* 12B8 */ cvt.s.w $f16, $f10
/* 12BC */ add.s  $f18, $f16, $f20
/* 12C0 */ swc1   $f18, 0x0($s4)
/* 12C4 */ lw     $t3, 0x2C($s3)
.L12C8:
/* 12C8 */ addiu  $s0, $s0, 0x1
/* 12CC */ addiu  $s1, $s1, 0x34
/* 12D0 */ lbu    $v0, 0x8($t3)
/* 12D4 */ addiu  $t4, $v0, -0x1
/* 12D8 */ slt    $at, $s0, $t4
/* 12DC */ bnel   $at, $zero, .L11E8
/* 12E0 */ swc1   $f22, 0xB4($sp)
.L12E4:
/* 12E4 */ beqz   $fp, .L1310
/* 12E8 */ sra    $t5, $v0, 1
/* 12EC */ addiu  $t6, $fp, -0x1
/* 12F0 */ slt    $at, $t5, $t6
/* 12F4 */ bnez   $at, .L1304
/* 12F8 */ lw     $t7, 0xD8($sp)
/* 12FC */ b      .L1310
/* 1300 */ sb     $zero, 0x0($t7)
.L1304:
/* 1304 */ lw     $t9, 0xD8($sp)
/* 1308 */ addiu  $t8, $zero, 0x1
/* 130C */ sb     $t8, 0x0($t9)
.L1310:
/* 1310 */ or     $v0, $fp, $zero
.L1314:
/* 1314 */ lw     $ra, 0x84($sp)
/* 1318 */ ldc1   $f20, 0x28($sp)
/* 131C */ ldc1   $f22, 0x30($sp)
/* 1320 */ ldc1   $f24, 0x38($sp)
/* 1324 */ ldc1   $f26, 0x40($sp)
/* 1328 */ ldc1   $f28, 0x48($sp)
/* 132C */ ldc1   $f30, 0x50($sp)
/* 1330 */ lw     $s0, 0x5C($sp)
/* 1334 */ lw     $s1, 0x60($sp)
/* 1338 */ lw     $s2, 0x64($sp)
/* 133C */ lw     $s3, 0x68($sp)
/* 1340 */ lw     $s4, 0x6C($sp)
/* 1344 */ lw     $s5, 0x70($sp)
/* 1348 */ lw     $s6, 0x74($sp)
/* 134C */ lw     $s7, 0x78($sp)
/* 1350 */ lw     $fp, 0x80($sp)
/* 1354 */ jr     $ra
/* 1358 */ addiu  $sp, $sp, 0xC0

# Nearest point on a line segment, returns the fraction.
glabel DFropenode_nearestOnSegment
/* 135C */ lui    $gp, 0x0
/* 1360 */ ori    $gp, $gp, 0x0
/* 1364 */ nop
/* 1368 */ mtc1   $a3, $f12
/* 136C */ lwc1   $f4, 0x18($sp)
/* 1370 */ lwc1   $f6, 0x20($sp)
/* 1374 */ lwc1   $f8, 0x14($sp)
/* 1378 */ c.eq.s $f4, $f12
/* 137C */ lui    $at, 0x3F80
/* 1380 */ sub.s  $f14, $f4, $f12
/* 1384 */ sub.s  $f0, $f6, $f8
/* 1388 */ mov.s  $f16, $f14
/* 138C */ lwc1   $f8, 0x14($sp)
/* 1390 */ bc1f   .L13BC
/* 1394 */ mov.s  $f18, $f0
/* 1398 */ mtc1   $zero, $f10
/* 139C */ nop
/* 13A0 */ c.eq.s $f0, $f10
/* 13A4 */ nop
/* 13A8 */ bc1fl  .L13C0
/* 13AC */ lwc1   $f6, 0x0($a2)
/* 13B0 */ mtc1   $zero, $f2
/* 13B4 */ b      .L13F4
/* 13B8 */ mtc1   $zero, $f8
.L13BC:
/* 13BC */ lwc1   $f6, 0x0($a2)
.L13C0:
/* 13C0 */ sub.s  $f4, $f6, $f8
/* 13C4 */ lwc1   $f6, 0x0($a0)
/* 13C8 */ sub.s  $f8, $f6, $f12
/* 13CC */ mul.s  $f10, $f4, $f18
/* 13D0 */ nop
/* 13D4 */ mul.s  $f4, $f8, $f16
/* 13D8 */ add.s  $f6, $f10, $f4
/* 13DC */ mul.s  $f8, $f16, $f16
/* 13E0 */ nop
/* 13E4 */ mul.s  $f10, $f18, $f18
/* 13E8 */ add.s  $f4, $f8, $f10
/* 13EC */ div.s  $f2, $f6, $f4
/* 13F0 */ mtc1   $zero, $f8
.L13F4:
/* 13F4 */ lwc1   $f16, 0x10($sp)
/* 13F8 */ c.lt.s $f2, $f8
/* 13FC */ nop
/* 1400 */ bc1fl  .L1420
/* 1404 */ mtc1   $at, $f6
/* 1408 */ swc1   $f12, 0x0($a0)
/* 140C */ swc1   $f16, 0x0($a1)
/* 1410 */ lwc1   $f10, 0x14($sp)
/* 1414 */ b      .L1480
/* 1418 */ swc1   $f10, 0x0($a2)
/* 141C */ mtc1   $at, $f6
.L1420:
/* 1420 */ lwc1   $f4, 0x18($sp)
/* 1424 */ c.le.s $f6, $f2
/* 1428 */ nop
/* 142C */ bc1f   .L144C
/* 1430 */ nop
/* 1434 */ swc1   $f4, 0x0($a0)
/* 1438 */ lwc1   $f8, 0x1C($sp)
/* 143C */ swc1   $f8, 0x0($a1)
/* 1440 */ lwc1   $f10, 0x20($sp)
/* 1444 */ b      .L1480
/* 1448 */ swc1   $f10, 0x0($a2)
.L144C:
/* 144C */ mul.s  $f6, $f2, $f14
/* 1450 */ lwc1   $f16, 0x10($sp)
/* 1454 */ add.s  $f4, $f6, $f12
/* 1458 */ swc1   $f4, 0x0($a0)
/* 145C */ lwc1   $f8, 0x1C($sp)
/* 1460 */ sub.s  $f10, $f8, $f16
/* 1464 */ mul.s  $f6, $f2, $f10
/* 1468 */ add.s  $f4, $f6, $f16
/* 146C */ mul.s  $f8, $f2, $f0
/* 1470 */ swc1   $f4, 0x0($a1)
/* 1474 */ lwc1   $f10, 0x14($sp)
/* 1478 */ add.s  $f6, $f8, $f10
/* 147C */ swc1   $f6, 0x0($a2)
.L1480:
/* 1480 */ mov.s  $f0, $f2
/* 1484 */ jr     $ra
/* 1488 */ nop

# Export: forgets the other end.
# export 16
glabel DFropenode_unlink
/* 148C */ lw     $v0, 0xB8($a0)
/* 1490 */ sw     $zero, 0x0($v0)
/* 1494 */ jr     $ra
/* 1498 */ nop

# Export: direction of the rope (0x18).
# export 12
glabel DFropenode_getAngle
/* 149C */ lw     $v1, 0xB8($a0)
/* 14A0 */ lh     $v0, 0x18($v1)
/* 14A4 */ jr     $ra
/* 14A8 */ nop

# Export: clears or sets flag 7 of 0x30 at both ends.
# export 13
glabel DFropenode_setEnabled
/* 14AC */ lw     $v0, 0xB8($a0)
/* 14B0 */ sltiu  $v1, $a1, 0x1
/* 14B4 */ sll    $t7, $v1, 7
/* 14B8 */ lbu    $t9, 0x30($v0)
/* 14BC */ lw     $a2, 0x0($v0)
/* 14C0 */ andi   $t8, $t7, 0x80
/* 14C4 */ andi   $t0, $t9, 0xFF7F
/* 14C8 */ or     $t1, $t8, $t0
/* 14CC */ beqz   $a2, .L14E8
/* 14D0 */ sb     $t1, 0x30($v0)
/* 14D4 */ lw     $v0, 0xB8($a2)
/* 14D8 */ lbu    $t2, 0x30($v0)
/* 14DC */ andi   $t3, $t2, 0xFF7F
/* 14E0 */ or     $t4, $t8, $t3
/* 14E4 */ sb     $t4, 0x30($v0)
.L14E8:
/* 14E8 */ jr     $ra
/* 14EC */ nop

# Export: true if flag 7 of 0x30 is not set.
# export 14
glabel DFropenode_isEnabled
/* 14F0 */ lw     $v1, 0xB8($a0)
/* 14F4 */ lw     $a1, 0x30($v1)
/* 14F8 */ srl    $t6, $a1, 31
/* 14FC */ sltiu  $t7, $t6, 0x1
/* 1500 */ sll    $v0, $t7, 16
/* 1504 */ sra    $t8, $v0, 16
/* 1508 */ or     $v0, $t8, $zero
/* 150C */ jr     $ra
/* 1510 */ nop

# Export: height that the rope nodes may not go below (0x14).
# export 15
glabel DFropenode_setMinHeight
/* 1514 */ mtc1   $a1, $f12
/* 1518 */ nop
/* 151C */ lw     $v0, 0xB8($a0)
/* 1520 */ swc1   $f12, 0x14($v0)
/* 1524 */ jr     $ra
/* 1528 */ nop

# Allocates the rope: nodes in a line, springs between them, gravity -9.81.
glabel DFropenode_createRope
/* 152C */ lui    $gp, 0x0
/* 1530 */ ori    $gp, $gp, 0x0
/* 1534 */ nop
/* 1538 */ addiu  $sp, $sp, -0x80
/* 153C */ sw     $ra, 0x54($sp)
/* 1540 */ sw     $gp, 0x50($sp)
/* 1544 */ sw     $s6, 0x4C($sp)
/* 1548 */ sw     $s5, 0x48($sp)
/* 154C */ sw     $s4, 0x44($sp)
/* 1550 */ sw     $s3, 0x40($sp)
/* 1554 */ sw     $s2, 0x3C($sp)
/* 1558 */ sw     $s1, 0x38($sp)
/* 155C */ sw     $s0, 0x34($sp)
/* 1560 */ sdc1   $f26, 0x28($sp)
/* 1564 */ sdc1   $f24, 0x20($sp)
/* 1568 */ sdc1   $f22, 0x18($sp)
/* 156C */ sdc1   $f20, 0x10($sp)
/* 1570 */ swc1   $f12, 0x80($sp)
/* 1574 */ swc1   $f14, 0x84($sp)
/* 1578 */ sw     $a2, 0x88($sp)
/* 157C */ sw     $a3, 0x8C($sp)
/* 1580 */ lwc1   $f4, 0x8C($sp)
/* 1584 */ lwc1   $f6, 0x80($sp)
/* 1588 */ lwc1   $f8, 0x90($sp)
/* 158C */ lwc1   $f10, 0x84($sp)
/* 1590 */ sub.s  $f20, $f4, $f6
/* 1594 */ lwc1   $f6, 0x88($sp)
/* 1598 */ lwc1   $f4, 0x94($sp)
/* 159C */ sub.s  $f22, $f8, $f10
/* 15A0 */ mul.s  $f8, $f20, $f20
/* 15A4 */ lw     $t9, GOT_sqrtf($gp)
/* 15A8 */ sub.s  $f24, $f4, $f6
/* 15AC */ mul.s  $f10, $f22, $f22
/* 15B0 */ add.s  $f4, $f8, $f10
/* 15B4 */ mul.s  $f6, $f24, $f24
/* 15B8 */ jalr   $t9
/* 15BC */ add.s  $f12, $f4, $f6
/* 15C0 */ lw     $s0, 0x9C($sp)
/* 15C4 */ lw     $gp, 0x50($sp)
/* 15C8 */ addiu  $a1, $zero, 0xFF
/* 15CC */ addiu  $s5, $s0, -0x1
/* 15D0 */ mtc1   $s5, $f8
/* 15D4 */ sll    $s2, $s0, 2
/* 15D8 */ subu   $s2, $s2, $s0
/* 15DC */ cvt.s.w $f26, $f8
/* 15E0 */ sll    $s2, $s2, 2
/* 15E4 */ sll    $t6, $s0, 3
/* 15E8 */ lw     $t9, GOT_mmAlloc($gp)
/* 15EC */ addu   $t6, $t6, $s0
/* 15F0 */ addu   $s2, $s2, $s0
/* 15F4 */ div.s  $f12, $f20, $f26
/* 15F8 */ sll    $s2, $s2, 2
/* 15FC */ sll    $t6, $t6, 2
/* 1600 */ addu   $a0, $s2, $t6
/* 1604 */ addiu  $a0, $a0, 0x20
/* 1608 */ or     $a2, $zero, $zero
/* 160C */ swc1   $f0, 0x58($sp)
/* 1610 */ div.s  $f14, $f22, $f26
/* 1614 */ swc1   $f12, 0x64($sp)
/* 1618 */ div.s  $f16, $f24, $f26
/* 161C */ swc1   $f14, 0x60($sp)
/* 1620 */ jalr   $t9
/* 1624 */ swc1   $f16, 0x5C($sp)
/* 1628 */ lw     $gp, 0x50($sp)
/* 162C */ lwc1   $f2, 0x58($sp)
/* 1630 */ lwc1   $f12, 0x64($sp)
/* 1634 */ lw     $at, GOT_ro($gp)
/* 1638 */ lwc1   $f14, 0x60($sp)
/* 163C */ lwc1   $f16, 0x5C($sp)
/* 1640 */ lwc1   $f0, %lo(ro_124)($at)
/* 1644 */ addu   $t8, $v0, $s2
/* 1648 */ addiu  $t7, $v0, 0x44
/* 164C */ addiu  $t9, $t8, 0x44
/* 1650 */ sw     $t7, 0x0($v0)
/* 1654 */ sw     $t9, 0x4($v0)
/* 1658 */ sb     $s0, 0x8($v0)
/* 165C */ swc1   $f2, 0x24($v0)
/* 1660 */ lwc1   $f10, 0x80($sp)
/* 1664 */ lui    $at, 0x40A0
/* 1668 */ mtc1   $at, $f18
/* 166C */ swc1   $f10, 0xC($v0)
/* 1670 */ lwc1   $f4, 0x84($sp)
/* 1674 */ lw     $at, GOT_ro($gp)
/* 1678 */ addiu  $t1, $zero, 0x1
/* 167C */ swc1   $f4, 0x10($v0)
/* 1680 */ lwc1   $f6, 0x88($sp)
/* 1684 */ addiu  $t3, $zero, 0x2
/* 1688 */ or     $s6, $v0, $zero
/* 168C */ swc1   $f6, 0x14($v0)
/* 1690 */ lwc1   $f8, 0x8C($sp)
/* 1694 */ addiu  $t7, $zero, 0x1
/* 1698 */ addiu  $t0, $zero, 0x1
/* 169C */ swc1   $f8, 0x18($v0)
/* 16A0 */ mul.s  $f8, $f0, $f2
/* 16A4 */ lwc1   $f10, 0x90($sp)
/* 16A8 */ addiu  $a3, $zero, 0x2
/* 16AC */ swc1   $f10, 0x1C($v0)
/* 16B0 */ lwc1   $f4, 0x94($sp)
/* 16B4 */ sb     $zero, 0x34($v0)
/* 16B8 */ c.lt.s $f18, $f8
/* 16BC */ sb     $t1, 0x35($v0)
/* 16C0 */ swc1   $f4, 0x20($v0)
/* 16C4 */ lwc1   $f6, %lo(ro_128)($at)
/* 16C8 */ sw     $t3, 0x28($v0)
/* 16CC */ swc1   $f0, 0x30($v0)
/* 16D0 */ bc1f   .L16E0
/* 16D4 */ swc1   $f6, 0x38($v0)
/* 16D8 */ div.s  $f10, $f18, $f2
/* 16DC */ swc1   $f10, 0x30($v0)
.L16E0:
/* 16E0 */ lwc1   $f0, 0xA0($sp)
/* 16E4 */ lwc1   $f6, 0x30($v0)
/* 16E8 */ lw     $at, GOT_ro($gp)
/* 16EC */ lw     $t2, 0x0($v0)
/* 16F0 */ div.s  $f8, $f6, $f0
/* 16F4 */ lwc1   $f4, %lo(ro_12C)($at)
/* 16F8 */ lw     $at, GOT_ro($gp)
/* 16FC */ or     $s1, $zero, $zero
/* 1700 */ swc1   $f4, 0x2C($v0)
/* 1704 */ addiu  $s4, $t2, 0x34
/* 1708 */ swc1   $f8, 0x40($v0)
/* 170C */ lwc1   $f10, %lo(ro_130)($at)
/* 1710 */ div.s  $f4, $f10, $f0
/* 1714 */ blez   $s0, .L17F0
/* 1718 */ swc1   $f4, 0x3C($v0)
/* 171C */ mtc1   $zero, $f20
/* 1720 */ or     $a1, $t2, $zero
.L1724:
/* 1724 */ mtc1   $s1, $f6
/* 1728 */ lwc1   $f8, 0xC($v0)
/* 172C */ or     $a0, $zero, $zero
/* 1730 */ cvt.s.w $f0, $f6
/* 1734 */ addiu  $a2, $s1, 0x1
/* 1738 */ or     $v1, $a1, $zero
/* 173C */ mul.s  $f10, $f0, $f12
/* 1740 */ add.s  $f4, $f8, $f10
/* 1744 */ mul.s  $f8, $f0, $f14
/* 1748 */ swc1   $f4, 0x0($a1)
/* 174C */ lwc1   $f6, 0x10($v0)
/* 1750 */ add.s  $f10, $f6, $f8
/* 1754 */ mul.s  $f6, $f0, $f16
/* 1758 */ swc1   $f10, 0x4($a1)
/* 175C */ lwc1   $f4, 0x14($v0)
/* 1760 */ swc1   $f20, 0xC($a1)
/* 1764 */ swc1   $f20, 0x10($a1)
/* 1768 */ add.s  $f8, $f4, $f6
/* 176C */ swc1   $f20, 0x14($a1)
/* 1770 */ swc1   $f20, 0x18($a1)
/* 1774 */ swc1   $f20, 0x1C($a1)
/* 1778 */ swc1   $f8, 0x8($a1)
/* 177C */ swc1   $f20, 0x20($a1)
/* 1780 */ beqz   $s1, .L1790
/* 1784 */ sb     $zero, 0x30($a1)
/* 1788 */ bne    $s0, $a2, .L179C
/* 178C */ nop
.L1790:
/* 1790 */ sb     $t0, 0x24($a1)
/* 1794 */ b      .L17B8
/* 1798 */ addiu  $a2, $s1, 0x1
.L179C:
/* 179C */ beq    $s1, $t1, .L17AC
/* 17A0 */ addiu  $t4, $s1, 0x2
/* 17A4 */ bnel   $s0, $t4, .L17B8
/* 17A8 */ sb     $a3, 0x24($a1)
.L17AC:
/* 17AC */ b      .L17B8
/* 17B0 */ sb     $a3, 0x24($a1)
/* 17B4 */ sb     $a3, 0x24($a1)
.L17B8:
/* 17B8 */ lbu    $t5, 0x24($a1)
/* 17BC */ or     $s1, $a2, $zero
/* 17C0 */ blez   $t5, .L17E4
/* 17C4 */ nop
/* 17C8 */ sw     $zero, 0x28($v1)
.L17CC:
/* 17CC */ lbu    $t6, 0x24($a1)
/* 17D0 */ addiu  $a0, $a0, 0x1
/* 17D4 */ addiu  $v1, $v1, 0x4
/* 17D8 */ slt    $at, $a0, $t6
/* 17DC */ bnel   $at, $zero, .L17CC
/* 17E0 */ sw     $zero, 0x28($v1)
.L17E4:
/* 17E4 */ bne    $a2, $s0, .L1724
/* 17E8 */ addiu  $a1, $a1, 0x34
/* 17EC */ or     $s1, $zero, $zero
.L17F0:
/* 17F0 */ addu   $v1, $t2, $s2
/* 17F4 */ sb     $t7, -0x4($v1)
/* 17F8 */ mtc1   $zero, $f20
/* 17FC */ sb     $t7, 0x30($t2)
/* 1800 */ blez   $s5, .L1880
/* 1804 */ lw     $a0, 0x4($v0)
/* 1808 */ lui    $at, 0x447A
/* 180C */ mtc1   $at, $f24
/* 1810 */ lui    $at, 0x4120
/* 1814 */ mtc1   $at, $f22
/* 1818 */ or     $s0, $a0, $zero
/* 181C */ or     $s3, $a0, $zero
/* 1820 */ or     $s2, $t2, $zero
.L1824:
/* 1824 */ lwc1   $f10, 0x24($s6)
/* 1828 */ lw     $t9, GOT_text($gp)
/* 182C */ swc1   $f22, 0x10($s0)
/* 1830 */ div.s  $f4, $f10, $f26
/* 1834 */ addiu  $t9, $t9, %lo(DFropenode_connectNodes)
/* 1838 */ swc1   $f20, 0x18($s0)
/* 183C */ swc1   $f20, 0x1C($s0)
/* 1840 */ swc1   $f20, 0x20($s0)
/* 1844 */ or     $a0, $s3, $zero
/* 1848 */ or     $a1, $s2, $zero
/* 184C */ or     $a2, $s4, $zero
/* 1850 */ swc1   $f4, 0xC($s0)
/* 1854 */ lwc1   $f6, 0xC($s0)
/* 1858 */ mul.s  $f8, $f6, $f24
/* 185C */ jalr   $t9
/* 1860 */ swc1   $f8, 0x14($s0)
/* 1864 */ addiu  $s1, $s1, 0x1
/* 1868 */ addiu  $s0, $s0, 0x24
/* 186C */ addiu  $s3, $s3, 0x24
/* 1870 */ addiu  $s2, $s2, 0x34
/* 1874 */ addiu  $s4, $s4, 0x34
/* 1878 */ bne    $s1, $s5, .L1824
/* 187C */ lw     $gp, 0x50($sp)
.L1880:
/* 1880 */ or     $v0, $s6, $zero
/* 1884 */ lw     $ra, 0x54($sp)
/* 1888 */ ldc1   $f20, 0x10($sp)
/* 188C */ ldc1   $f22, 0x18($sp)
/* 1890 */ ldc1   $f24, 0x20($sp)
/* 1894 */ ldc1   $f26, 0x28($sp)
/* 1898 */ lw     $s0, 0x34($sp)
/* 189C */ lw     $s1, 0x38($sp)
/* 18A0 */ lw     $s2, 0x3C($sp)
/* 18A4 */ lw     $s3, 0x40($sp)
/* 18A8 */ lw     $s4, 0x44($sp)
/* 18AC */ lw     $s5, 0x48($sp)
/* 18B0 */ lw     $s6, 0x4C($sp)
/* 18B4 */ jr     $ra
/* 18B8 */ addiu  $sp, $sp, 0x80

# mmFree if there is a rope.
glabel DFropenode_freeRope
/* 18BC */ lui    $gp, 0x0
/* 18C0 */ ori    $gp, $gp, 0x0
/* 18C4 */ nop
/* 18C8 */ addiu  $sp, $sp, -0x20
/* 18CC */ sw     $ra, 0x1C($sp)
/* 18D0 */ sw     $gp, 0x18($sp)
/* 18D4 */ beql   $a0, $zero, .L18F0
/* 18D8 */ lw     $ra, 0x1C($sp)
/* 18DC */ lw     $t9, GOT_mmFree($gp)
/* 18E0 */ jalr   $t9
/* 18E4 */ nop
/* 18E8 */ lw     $gp, 0x18($sp)
/* 18EC */ lw     $ra, 0x1C($sp)
.L18F0:
/* 18F0 */ addiu  $sp, $sp, 0x20
/* 18F4 */ jr     $ra
/* 18F8 */ nop

# Puts a spring between two nodes if both have a free slot.
glabel DFropenode_connectNodes
/* 18FC */ or     $a3, $a0, $zero
/* 1900 */ lw     $t6, 0x28($a1)
/* 1904 */ or     $v0, $zero, $zero
/* 1908 */ or     $v1, $zero, $zero
/* 190C */ beqz   $t6, .L1928
/* 1910 */ or     $a0, $a1, $zero
/* 1914 */ lw     $t7, 0x2C($a0)
.L1918:
/* 1918 */ addiu  $v0, $v0, 0x1
/* 191C */ addiu  $a0, $a0, 0x4
/* 1920 */ bnel   $t7, $zero, .L1918
/* 1924 */ lw     $t7, 0x2C($a0)
.L1928:
/* 1928 */ lw     $t8, 0x28($a2)
/* 192C */ beql   $t8, $zero, .L1954
/* 1930 */ lbu    $t1, 0x24($a1)
/* 1934 */ sll    $t9, $v1, 2
/* 1938 */ addu   $a0, $a2, $t9
/* 193C */ lw     $t0, 0x2C($a0)
.L1940:
/* 1940 */ addiu  $v1, $v1, 0x1
/* 1944 */ addiu  $a0, $a0, 0x4
/* 1948 */ bnel   $t0, $zero, .L1940
/* 194C */ lw     $t0, 0x2C($a0)
/* 1950 */ lbu    $t1, 0x24($a1)
.L1954:
/* 1954 */ slt    $at, $t1, $v0
/* 1958 */ bnez   $at, .L198C
/* 195C */ nop
/* 1960 */ lbu    $t2, 0x24($a2)
/* 1964 */ sll    $t3, $v0, 2
/* 1968 */ addu   $t4, $a1, $t3
/* 196C */ slt    $at, $t2, $v1
/* 1970 */ bnez   $at, .L198C
/* 1974 */ sll    $t5, $v1, 2
/* 1978 */ sw     $a3, 0x28($t4)
/* 197C */ addu   $t6, $a2, $t5
/* 1980 */ sw     $a3, 0x28($t6)
/* 1984 */ sw     $a1, 0x4($a3)
/* 1988 */ sw     $a2, 0x8($a3)
.L198C:
/* 198C */ jr     $ra
/* 1990 */ nop

# Wind, then the steps for spring forces and node movement; clears the loads at the end.
glabel DFropenode_simulate
/* 1994 */ lui    $gp, 0x0
/* 1998 */ ori    $gp, $gp, 0x0
/* 199C */ nop
/* 19A0 */ addiu  $sp, $sp, -0x28
/* 19A4 */ sw     $s1, 0x18($sp)
/* 19A8 */ or     $s1, $a0, $zero
/* 19AC */ sw     $ra, 0x24($sp)
/* 19B0 */ sw     $gp, 0x20($sp)
/* 19B4 */ sw     $s2, 0x1C($sp)
/* 19B8 */ sw     $s0, 0x14($sp)
/* 19BC */ lw     $t9, GOT_text($gp)
/* 19C0 */ lw     $s2, 0x0($s1)
/* 19C4 */ or     $a0, $s1, $zero
/* 19C8 */ addiu  $t9, $t9, %lo(DFropenode_updateSway)
/* 19CC */ jalr   $t9
/* 19D0 */ nop
/* 19D4 */ lw     $t6, 0x28($s1)
/* 19D8 */ lw     $gp, 0x20($sp)
/* 19DC */ or     $s0, $zero, $zero
/* 19E0 */ blezl  $t6, .L1A34
/* 19E4 */ lbu    $t8, 0x8($s1)
.L19E8:
/* 19E8 */ lw     $t9, GOT_text($gp)
/* 19EC */ or     $a0, $s1, $zero
/* 19F0 */ addiu  $t9, $t9, %lo(DFropenode_calcSpringForces)
/* 19F4 */ jalr   $t9
/* 19F8 */ nop
/* 19FC */ lw     $gp, 0x20($sp)
/* 1A00 */ or     $a0, $s1, $zero
/* 1A04 */ lw     $t9, GOT_text($gp)
/* 1A08 */ addiu  $t9, $t9, %lo(DFropenode_moveNodes)
/* 1A0C */ jalr   $t9
/* 1A10 */ nop
/* 1A14 */ lw     $t7, 0x28($s1)
/* 1A18 */ addiu  $s0, $s0, 0x1
/* 1A1C */ lw     $gp, 0x20($sp)
/* 1A20 */ slt    $at, $s0, $t7
/* 1A24 */ bnez   $at, .L19E8
/* 1A28 */ nop
/* 1A2C */ or     $s0, $zero, $zero
/* 1A30 */ lbu    $t8, 0x8($s1)
.L1A34:
/* 1A34 */ blezl  $t8, .L1A78
/* 1A38 */ lw     $ra, 0x24($sp)
/* 1A3C */ mtc1   $zero, $f0
/* 1A40 */ addiu  $a0, $zero, 0x3
/* 1A44 */ or     $v0, $zero, $zero
.L1A48:
/* 1A48 */ or     $v1, $s2, $zero
.L1A4C:
/* 1A4C */ addiu  $v0, $v0, 0x1
/* 1A50 */ swc1   $f0, 0x18($v1)
/* 1A54 */ bne    $v0, $a0, .L1A4C
/* 1A58 */ addiu  $v1, $v1, 0x4
/* 1A5C */ lbu    $t9, 0x8($s1)
/* 1A60 */ addiu  $s0, $s0, 0x1
/* 1A64 */ addiu  $s2, $s2, 0x34
/* 1A68 */ slt    $at, $s0, $t9
/* 1A6C */ bnel   $at, $zero, .L1A48
/* 1A70 */ or     $v0, $zero, $zero
/* 1A74 */ lw     $ra, 0x24($sp)
.L1A78:
/* 1A78 */ lw     $s0, 0x14($sp)
/* 1A7C */ lw     $s1, 0x18($sp)
/* 1A80 */ lw     $s2, 0x1C($sp)
/* 1A84 */ jr     $ra
/* 1A88 */ addiu  $sp, $sp, 0x28

# Force of each spring from its stretch; the rest length becomes 0 when overstretched.
glabel DFropenode_calcSpringForces
/* 1A8C */ lui    $gp, 0x0
/* 1A90 */ ori    $gp, $gp, 0x0
/* 1A94 */ nop
/* 1A98 */ addiu  $sp, $sp, -0x50
/* 1A9C */ sw     $s2, 0x24($sp)
/* 1AA0 */ or     $s2, $a0, $zero
/* 1AA4 */ sw     $ra, 0x2C($sp)
/* 1AA8 */ sw     $gp, 0x28($sp)
/* 1AAC */ sw     $s1, 0x20($sp)
/* 1AB0 */ sw     $s0, 0x1C($sp)
/* 1AB4 */ sdc1   $f20, 0x10($sp)
/* 1AB8 */ lbu    $t6, 0x8($s2)
/* 1ABC */ lw     $s0, 0x4($s2)
/* 1AC0 */ or     $s1, $zero, $zero
/* 1AC4 */ addiu  $t7, $t6, -0x1
/* 1AC8 */ blezl  $t7, .L1C30
/* 1ACC */ lw     $ra, 0x2C($sp)
/* 1AD0 */ mtc1   $zero, $f20
/* 1AD4 */ nop
/* 1AD8 */ lw     $t8, 0x4($s0)
.L1ADC:
/* 1ADC */ lw     $t9, 0x8($s0)
/* 1AE0 */ lwc1   $f4, 0x0($t8)
/* 1AE4 */ lwc1   $f6, 0x0($t9)
/* 1AE8 */ sub.s  $f8, $f4, $f6
/* 1AEC */ swc1   $f8, 0x40($sp)
/* 1AF0 */ lw     $t1, 0x8($s0)
/* 1AF4 */ lw     $t0, 0x4($s0)
/* 1AF8 */ lwc1   $f16, 0x4($t1)
/* 1AFC */ lwc1   $f10, 0x4($t0)
/* 1B00 */ sub.s  $f18, $f10, $f16
/* 1B04 */ swc1   $f18, 0x44($sp)
/* 1B08 */ lw     $t3, 0x8($s0)
/* 1B0C */ lw     $t2, 0x4($s0)
/* 1B10 */ lwc1   $f6, 0x8($t3)
/* 1B14 */ lwc1   $f4, 0x8($t2)
/* 1B18 */ sub.s  $f8, $f4, $f6
/* 1B1C */ swc1   $f8, 0x48($sp)
/* 1B20 */ lw     $t5, 0x8($s0)
/* 1B24 */ lw     $t4, 0x4($s0)
/* 1B28 */ lwc1   $f16, 0xC($t5)
/* 1B2C */ lwc1   $f10, 0xC($t4)
/* 1B30 */ sub.s  $f18, $f10, $f16
/* 1B34 */ swc1   $f18, 0x34($sp)
/* 1B38 */ lw     $t7, 0x8($s0)
/* 1B3C */ lw     $t6, 0x4($s0)
/* 1B40 */ lwc1   $f6, 0x10($t7)
/* 1B44 */ lwc1   $f4, 0x10($t6)
/* 1B48 */ sub.s  $f8, $f4, $f6
/* 1B4C */ lwc1   $f4, 0x40($sp)
/* 1B50 */ swc1   $f8, 0x38($sp)
/* 1B54 */ lw     $t9, 0x8($s0)
/* 1B58 */ lw     $t8, 0x4($s0)
/* 1B5C */ mul.s  $f6, $f4, $f4
/* 1B60 */ lwc1   $f16, 0x14($t9)
/* 1B64 */ lwc1   $f10, 0x14($t8)
/* 1B68 */ lwc1   $f8, 0x44($sp)
/* 1B6C */ lw     $t9, GOT_sqrtf($gp)
/* 1B70 */ sub.s  $f18, $f10, $f16
/* 1B74 */ mul.s  $f10, $f8, $f8
/* 1B78 */ swc1   $f18, 0x3C($sp)
/* 1B7C */ lwc1   $f18, 0x48($sp)
/* 1B80 */ mul.s  $f4, $f18, $f18
/* 1B84 */ add.s  $f16, $f6, $f10
/* 1B88 */ jalr   $t9
/* 1B8C */ add.s  $f12, $f4, $f16
/* 1B90 */ lwc1   $f8, 0x14($s0)
/* 1B94 */ lw     $gp, 0x28($sp)
/* 1B98 */ swc1   $f0, 0x0($s0)
/* 1B9C */ c.lt.s $f8, $f0
/* 1BA0 */ nop
/* 1BA4 */ bc1fl  .L1BB4
/* 1BA8 */ lwc1   $f2, 0xC($s0)
/* 1BAC */ swc1   $f20, 0xC($s0)
/* 1BB0 */ lwc1   $f2, 0xC($s0)
.L1BB4:
/* 1BB4 */ c.eq.s $f20, $f2
/* 1BB8 */ nop
/* 1BBC */ bc1fl  .L1BD8
/* 1BC0 */ lwc1   $f18, 0x0($s0)
/* 1BC4 */ swc1   $f20, 0x20($s0)
/* 1BC8 */ swc1   $f20, 0x1C($s0)
/* 1BCC */ b      .L1C10
/* 1BD0 */ swc1   $f20, 0x18($s0)
/* 1BD4 */ lwc1   $f18, 0x0($s0)
.L1BD8:
/* 1BD8 */ lwc1   $f6, 0x10($s0)
/* 1BDC */ lwc1   $f16, 0x40($sp)
/* 1BE0 */ sub.s  $f4, $f18, $f2
/* 1BE4 */ neg.s  $f10, $f6
/* 1BE8 */ mul.s  $f0, $f10, $f4
/* 1BEC */ nop
/* 1BF0 */ mul.s  $f8, $f16, $f0
/* 1BF4 */ swc1   $f8, 0x18($s0)
/* 1BF8 */ lwc1   $f6, 0x44($sp)
/* 1BFC */ mul.s  $f18, $f6, $f0
/* 1C00 */ swc1   $f18, 0x1C($s0)
/* 1C04 */ lwc1   $f10, 0x48($sp)
/* 1C08 */ mul.s  $f4, $f10, $f0
/* 1C0C */ swc1   $f4, 0x20($s0)
.L1C10:
/* 1C10 */ lbu    $t0, 0x8($s2)
/* 1C14 */ addiu  $s1, $s1, 0x1
/* 1C18 */ addiu  $s0, $s0, 0x24
/* 1C1C */ addiu  $t1, $t0, -0x1
/* 1C20 */ slt    $at, $s1, $t1
/* 1C24 */ bnel   $at, $zero, .L1ADC
/* 1C28 */ lw     $t8, 0x4($s0)
/* 1C2C */ lw     $ra, 0x2C($sp)
.L1C30:
/* 1C30 */ ldc1   $f20, 0x10($sp)
/* 1C34 */ lw     $s0, 0x1C($sp)
/* 1C38 */ lw     $s1, 0x20($sp)
/* 1C3C */ lw     $s2, 0x24($sp)
/* 1C40 */ jr     $ra
/* 1C44 */ addiu  $sp, $sp, 0x50

# Sums spring forces, load and gravity of each free node, limits them, damps and moves.
glabel DFropenode_moveNodes
/* 1C48 */ lui    $gp, 0x0
/* 1C4C */ ori    $gp, $gp, 0x0
/* 1C50 */ nop
/* 1C54 */ addiu  $sp, $sp, -0x78
/* 1C58 */ sw     $s2, 0x24($sp)
/* 1C5C */ or     $s2, $a0, $zero
/* 1C60 */ sw     $ra, 0x3C($sp)
/* 1C64 */ sw     $gp, 0x38($sp)
/* 1C68 */ sw     $s6, 0x34($sp)
/* 1C6C */ sw     $s5, 0x30($sp)
/* 1C70 */ sw     $s4, 0x2C($sp)
/* 1C74 */ sw     $s3, 0x28($sp)
/* 1C78 */ sw     $s1, 0x20($sp)
/* 1C7C */ sw     $s0, 0x1C($sp)
/* 1C80 */ sdc1   $f20, 0x10($sp)
/* 1C84 */ lbu    $t6, 0x8($s2)
/* 1C88 */ lw     $s0, 0x0($s2)
/* 1C8C */ or     $s6, $zero, $zero
/* 1C90 */ blez   $t6, .L1EC4
/* 1C94 */ addiu  $s5, $zero, 0x3
/* 1C98 */ addiu  $s1, $sp, 0x74
/* 1C9C */ mtc1   $zero, $f20
/* 1CA0 */ or     $s4, $s1, $zero
/* 1CA4 */ or     $s3, $s1, $zero
/* 1CA8 */ addiu  $v0, $sp, 0x68
.L1CAC:
/* 1CAC */ addiu  $v0, $v0, 0x4
/* 1CB0 */ bne    $v0, $s3, .L1CAC
/* 1CB4 */ swc1   $f20, -0x4($v0)
/* 1CB8 */ lbu    $t8, 0x30($s0)
/* 1CBC */ bnel   $t8, $zero, .L1EB0
/* 1CC0 */ lbu    $t4, 0x8($s2)
/* 1CC4 */ lbu    $t9, 0x24($s0)
/* 1CC8 */ or     $a2, $zero, $zero
/* 1CCC */ or     $a1, $s0, $zero
/* 1CD0 */ blez   $t9, .L1D3C
/* 1CD4 */ or     $v1, $zero, $zero
.L1CD8:
/* 1CD8 */ addiu  $v0, $sp, 0x68
.L1CDC:
/* 1CDC */ lw     $a0, 0x28($a1)
/* 1CE0 */ lw     $t0, 0x4($a0)
/* 1CE4 */ addu   $t1, $a0, $v1
/* 1CE8 */ addu   $t2, $a0, $v1
/* 1CEC */ bnel   $s0, $t0, .L1D0C
/* 1CF0 */ lwc1   $f10, 0x0($v0)
/* 1CF4 */ lwc1   $f4, 0x0($v0)
/* 1CF8 */ lwc1   $f6, 0x18($t1)
/* 1CFC */ add.s  $f8, $f4, $f6
/* 1D00 */ b      .L1D18
/* 1D04 */ swc1   $f8, 0x0($v0)
/* 1D08 */ lwc1   $f10, 0x0($v0)
.L1D0C:
/* 1D0C */ lwc1   $f16, 0x18($t2)
/* 1D10 */ sub.s  $f18, $f10, $f16
/* 1D14 */ swc1   $f18, 0x0($v0)
.L1D18:
/* 1D18 */ addiu  $v0, $v0, 0x4
/* 1D1C */ bne    $v0, $s1, .L1CDC
/* 1D20 */ addiu  $v1, $v1, 0x4
/* 1D24 */ lbu    $t3, 0x24($s0)
/* 1D28 */ addiu  $a2, $a2, 0x1
/* 1D2C */ addiu  $a1, $a1, 0x4
/* 1D30 */ slt    $at, $a2, $t3
/* 1D34 */ bnel   $at, $zero, .L1CD8
/* 1D38 */ or     $v1, $zero, $zero
.L1D3C:
/* 1D3C */ lwc1   $f2, 0x68($sp)
/* 1D40 */ lwc1   $f14, 0x6C($sp)
/* 1D44 */ lwc1   $f0, 0x70($sp)
/* 1D48 */ mul.s  $f4, $f2, $f2
/* 1D4C */ lw     $t9, GOT_sqrtf($gp)
/* 1D50 */ mul.s  $f6, $f14, $f14
/* 1D54 */ add.s  $f8, $f4, $f6
/* 1D58 */ mul.s  $f10, $f0, $f0
/* 1D5C */ jalr   $t9
/* 1D60 */ add.s  $f12, $f10, $f8
/* 1D64 */ lwc1   $f12, 0x2C($s2)
/* 1D68 */ lw     $gp, 0x38($sp)
/* 1D6C */ addiu  $v0, $sp, 0x68
/* 1D70 */ c.lt.s $f12, $f0
/* 1D74 */ or     $v1, $s0, $zero
/* 1D78 */ bc1f   .L1DB0
/* 1D7C */ nop
/* 1D80 */ div.s  $f2, $f12, $f0
/* 1D84 */ lwc1   $f16, 0x68($sp)
/* 1D88 */ lwc1   $f4, 0x6C($sp)
/* 1D8C */ lwc1   $f10, 0x70($sp)
/* 1D90 */ mul.s  $f18, $f16, $f2
/* 1D94 */ nop
/* 1D98 */ mul.s  $f6, $f4, $f2
/* 1D9C */ nop
/* 1DA0 */ mul.s  $f8, $f10, $f2
/* 1DA4 */ swc1   $f18, 0x68($sp)
/* 1DA8 */ swc1   $f6, 0x6C($sp)
/* 1DAC */ swc1   $f8, 0x70($sp)
.L1DB0:
/* 1DB0 */ lwc1   $f12, 0x0($v0)
/* 1DB4 */ lwc1   $f14, 0x40($s2)
/* 1DB8 */ addiu  $v0, $v0, 0x4
/* 1DBC */ sltu   $at, $v0, $s4
/* 1DC0 */ mul.s  $f18, $f12, $f14
/* 1DC4 */ beqz   $at, .L1E14
/* 1DC8 */ lwc1   $f16, 0x18($v1)
/* 1DCC */ add.s  $f14, $f18, $f16
.L1DD0:
/* 1DD0 */ lwc1   $f12, 0xC($v1)
/* 1DD4 */ lwc1   $f16, 0x1C($v1)
/* 1DD8 */ addiu  $v0, $v0, 0x4
/* 1DDC */ add.s  $f14, $f12, $f14
/* 1DE0 */ sltu   $at, $v0, $s4
/* 1DE4 */ addiu  $v1, $v1, 0x4
/* 1DE8 */ swc1   $f14, 0x8($v1)
/* 1DEC */ lwc1   $f14, 0x8($v1)
/* 1DF0 */ lwc1   $f12, 0x38($s2)
/* 1DF4 */ mul.s  $f12, $f14, $f12
/* 1DF8 */ sub.s  $f12, $f14, $f12
/* 1DFC */ swc1   $f12, 0x8($v1)
/* 1E00 */ lwc1   $f12, -0x4($v0)
/* 1E04 */ lwc1   $f14, 0x40($s2)
/* 1E08 */ mul.s  $f18, $f12, $f14
/* 1E0C */ bnel   $at, $zero, .L1DD0
/* 1E10 */ add.s  $f14, $f18, $f16
.L1E14:
/* 1E14 */ add.s  $f14, $f18, $f16
/* 1E18 */ lwc1   $f12, 0xC($v1)
/* 1E1C */ addiu  $v1, $v1, 0x4
/* 1E20 */ add.s  $f14, $f12, $f14
/* 1E24 */ swc1   $f14, 0x8($v1)
/* 1E28 */ lwc1   $f14, 0x8($v1)
/* 1E2C */ lwc1   $f12, 0x38($s2)
/* 1E30 */ mul.s  $f12, $f14, $f12
/* 1E34 */ sub.s  $f12, $f14, $f12
/* 1E38 */ swc1   $f12, 0x8($v1)
/* 1E3C */ lwc1   $f8, 0x30($s2)
/* 1E40 */ lwc1   $f10, 0x3C($s2)
/* 1E44 */ lwc1   $f18, 0x10($s0)
/* 1E48 */ or     $a0, $zero, $zero
/* 1E4C */ mul.s  $f16, $f8, $f10
/* 1E50 */ or     $v1, $s0, $zero
/* 1E54 */ add.s  $f4, $f18, $f16
/* 1E58 */ swc1   $f4, 0x10($s0)
/* 1E5C */ lwc1   $f12, 0xC($v1)
/* 1E60 */ lwc1   $f14, 0x30($s2)
/* 1E64 */ addiu  $a0, $a0, 0x1
/* 1E68 */ lwc1   $f16, 0x0($v1)
/* 1E6C */ mul.s  $f18, $f12, $f14
/* 1E70 */ beql   $a0, $s5, .L1EA4
/* 1E74 */ add.s  $f14, $f16, $f18
/* 1E78 */ add.s  $f14, $f16, $f18
.L1E7C:
/* 1E7C */ lwc1   $f12, 0x10($v1)
/* 1E80 */ lwc1   $f16, 0x4($v1)
/* 1E84 */ addiu  $a0, $a0, 0x1
/* 1E88 */ swc1   $f14, 0x0($v1)
/* 1E8C */ lwc1   $f14, 0x30($s2)
/* 1E90 */ addiu  $v1, $v1, 0x4
/* 1E94 */ mul.s  $f18, $f12, $f14
/* 1E98 */ bnel   $a0, $s5, .L1E7C
/* 1E9C */ add.s  $f14, $f16, $f18
/* 1EA0 */ add.s  $f14, $f16, $f18
.L1EA4:
/* 1EA4 */ addiu  $v1, $v1, 0x4
/* 1EA8 */ swc1   $f14, -0x4($v1)
/* 1EAC */ lbu    $t4, 0x8($s2)
.L1EB0:
/* 1EB0 */ addiu  $s6, $s6, 0x1
/* 1EB4 */ addiu  $s0, $s0, 0x34
/* 1EB8 */ slt    $at, $s6, $t4
/* 1EBC */ bnel   $at, $zero, .L1CAC
/* 1EC0 */ addiu  $v0, $sp, 0x68
.L1EC4:
/* 1EC4 */ lw     $ra, 0x3C($sp)
/* 1EC8 */ ldc1   $f20, 0x10($sp)
/* 1ECC */ lw     $s0, 0x1C($sp)
/* 1ED0 */ lw     $s1, 0x20($sp)
/* 1ED4 */ lw     $s2, 0x24($sp)
/* 1ED8 */ lw     $s3, 0x28($sp)
/* 1EDC */ lw     $s4, 0x2C($sp)
/* 1EE0 */ lw     $s5, 0x30($sp)
/* 1EE4 */ lw     $s6, 0x34($sp)
/* 1EE8 */ jr     $ra
/* 1EEC */ addiu  $sp, $sp, 0x78

# Counter between -50 and 50 as a sideways push on the inner nodes.
glabel DFropenode_updateSway
/* 1EF0 */ lui    $gp, 0x0
/* 1EF4 */ ori    $gp, $gp, 0x0
/* 1EF8 */ nop
/* 1EFC */ lb     $v1, 0x34($a0)
/* 1F00 */ lw     $v0, 0x0($a0)
/* 1F04 */ addiu  $t6, $zero, 0x1
/* 1F08 */ slti   $at, $v1, -0x32
/* 1F0C */ beqz   $at, .L1F1C
/* 1F10 */ addiu  $t7, $zero, 0x2
/* 1F14 */ sb     $t6, 0x35($a0)
/* 1F18 */ lb     $v1, 0x34($a0)
.L1F1C:
/* 1F1C */ slti   $at, $v1, 0x33
/* 1F20 */ bnel   $at, $zero, .L1F34
/* 1F24 */ lb     $t8, 0x35($a0)
/* 1F28 */ sb     $t7, 0x35($a0)
/* 1F2C */ lb     $v1, 0x34($a0)
/* 1F30 */ lb     $t8, 0x35($a0)
.L1F34:
/* 1F34 */ addiu  $at, $zero, 0x2
/* 1F38 */ addiu  $t0, $v1, 0x1
/* 1F3C */ bnel   $t8, $at, .L1F54
/* 1F40 */ sb     $t0, 0x34($a0)
/* 1F44 */ addiu  $t9, $v1, -0x1
/* 1F48 */ b      .L1F54
/* 1F4C */ sb     $t9, 0x34($a0)
/* 1F50 */ sb     $t0, 0x34($a0)
.L1F54:
/* 1F54 */ lbu    $t1, 0x8($a0)
/* 1F58 */ addiu  $v1, $zero, 0x1
/* 1F5C */ addiu  $t2, $t1, -0x1
/* 1F60 */ slti   $at, $t2, 0x2
/* 1F64 */ bnez   $at, .L1FB0
/* 1F68 */ nop
/* 1F6C */ lw     $at, GOT_ro($gp)
/* 1F70 */ addiu  $a1, $v0, 0x34
/* 1F74 */ lwc1   $f0, %lo(ro_134)($at)
/* 1F78 */ lb     $t3, 0x34($a0)
.L1F7C:
/* 1F7C */ lwc1   $f4, 0x18($a1)
/* 1F80 */ addiu  $v1, $v1, 0x1
/* 1F84 */ mtc1   $t3, $f6
/* 1F88 */ addiu  $a1, $a1, 0x34
/* 1F8C */ cvt.s.w $f8, $f6
/* 1F90 */ mul.s  $f10, $f0, $f8
/* 1F94 */ add.s  $f16, $f4, $f10
/* 1F98 */ swc1   $f16, -0x1C($a1)
/* 1F9C */ lbu    $t4, 0x8($a0)
/* 1FA0 */ addiu  $t5, $t4, -0x1
/* 1FA4 */ slt    $at, $v1, $t5
/* 1FA8 */ bnel   $at, $zero, .L1F7C
/* 1FAC */ lb     $t3, 0x34($a0)
.L1FB0:
/* 1FB0 */ jr     $ra
/* 1FB4 */ nop
/* 1FB8 */ nop
/* 1FBC */ nop

dll_rodata
ro_0:
    .word 0x00000103
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00010403
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000302
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00020305
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00010204
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00020504
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
ro_60:
    .word 0x00000001
    .word 0x00000000
    .word 0x01000000
    .word 0xFFFFFFFF
    .word 0xFFFEFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x0002FFFF
    .word 0x00000000
    .word 0x02000000
    .word 0xFFFFFFFF
    .word 0x00000001
    .word 0x00000000
    .word 0x01001FE0
    .word 0xFFFFFFFF
    .word 0xFFFEFFFF
    .word 0x00000000
    .word 0x00001FE0
    .word 0xFFFFFFFF
    .word 0x0002FFFF
    .word 0x00000000
    .word 0x02001FE0
    .word 0xFFFFFFFF
    .asciz " WARNING: Rope Could Not Find Partner"
    .balign 4
    .asciz "Error attaching too many springs to a vertex\n"
    .balign 4
ro_118:
    .word 0x3DCCCCCD  # 0.1f
ro_11C:
    .word 0x3DCCCCCD  # 0.1f
ro_120:
    .word 0x461C4000  # 10000f
ro_124:
    .word 0x3C23D70A  # 0.01f
ro_128:
    .word 0x3CCCCCCD  # 0.025f
ro_12C:
    .word 0x459C4000  # 5000f
ro_130:
    .word 0xC11CF5C3  # -9.81f
ro_134:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
