# DLL 666 (id 0x81C9): DBmap (objects: DBmap)
# text 0x1130, rodata 0x70, data 0x180, bss 0x10
.include "dll.inc"

dll_header 11, 1, 1
dll_ctor   DBmap_ctor
dll_dtor   DBmap_dtor
dll_export DBmap_setup  # 0
dll_export DBmap_control  # 1
dll_export DBmap_update  # 2
dll_export DBmap_print  # 3
dll_export DBmap_free  # 4
dll_export DBmap_getModelFlags  # 5
dll_export DBmap_getStateSize  # 6
dll_export DBmap_isFlag8Set  # 7
dll_export DBmap_getCameraValues  # 8
dll_export DBmap_setDrawPosition  # 9
dll_export DBmap_drawMap  # 10
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bcopy, 0x14
got_import texLoad, 0x18
got_import objGetPlayer, 0x1C
got_import joyGetButtons, 0x20
got_import D_80092A70, 0x24
got_import D_80092A74, 0x28
got_import gDLL_camcontrol, 0x2C
got_import objFreeObject, 0x30
got_import objDrawModel, 0x34
got_import texFreeTexture, 0x38
got_import mmFree, 0x3C
got_import mathSinF, 0x40
got_import mathCosF, 0x44
got_import sqrtf, 0x48
got_import mtxfFromTransform, 0x4C
got_import objGetGroup, 0x50
got_import mtxfTransformPoint, 0x54
got_import lightSetPrimColour, 0x58
got_import camPushTransform, 0x5C
got_import dlSetPrimColour, 0x60
got_import texSetup, 0x64
got_import dlTriangles, 0x68
dll_gp_relocs
    .word DBmap_setup
    .word DBmap_control
    .word DBmap_print
    .word DBmap_free
    .word DBmap_getCameraValues
    .word DBmap_setDrawPosition
    .word DBmap_drawMap
    .word DBmap_seqCallback
    .word DBmap_seqEndCamera
    .word DBmap_drawIcon
dll_data_relocs
    .word data_FC
    .word data_104
    .word data_120
    .word data_128
    .word data_144
    .word data_14C
dll_got_end

dll_text

glabel DBmap_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DBmap_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DBmap_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sw     $s2, 0x1C($sp)
/* 0034 */ sw     $s1, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t6, GOT_text($gp)
/* 0044 */ lw     $v0, 0xB8($a0)
/* 0048 */ lui    $at, 0x4F80
/* 004C */ addiu  $t6, $t6, %lo(DBmap_seqCallback)
/* 0050 */ sw     $t6, 0xBC($a0)
/* 0054 */ lbu    $t7, 0x1B($a1)
/* 0058 */ sll    $t8, $t7, 8
/* 005C */ sh     $t8, 0x0($a0)
/* 0060 */ lbu    $t9, 0x22($a1)
/* 0064 */ addiu  $t8, $zero, 0x10
/* 0068 */ sll    $t0, $t9, 8
/* 006C */ sh     $t0, 0x2($a0)
/* 0070 */ lbu    $t1, 0x23($a1)
/* 0074 */ sll    $t2, $t1, 8
/* 0078 */ sh     $t2, 0x4($a0)
/* 007C */ lbu    $t3, 0x1A($a1)
/* 0080 */ mtc1   $t3, $f4
/* 0084 */ bgez   $t3, .L98
/* 0088 */ cvt.s.w $f6, $f4
/* 008C */ mtc1   $at, $f8
/* 0090 */ nop
/* 0094 */ add.s  $f6, $f6, $f8
.L98:
/* 0098 */ lui    $at, 0x3C80
/* 009C */ mtc1   $at, $f10
/* 00A0 */ lw     $t4, 0x50($a0)
/* 00A4 */ addiu  $t5, $zero, 0x4
/* 00A8 */ mul.s  $f16, $f6, $f10
/* 00AC */ addiu  $at, $zero, 0x1
/* 00B0 */ addiu  $t7, $zero, 0x2
/* 00B4 */ swc1   $f16, 0x8($a0)
/* 00B8 */ lwc1   $f18, 0x8($a0)
/* 00BC */ lwc1   $f4, 0x4($t4)
/* 00C0 */ mul.s  $f8, $f18, $f4
/* 00C4 */ swc1   $f8, 0x8($a0)
/* 00C8 */ sb     $t5, 0x2B($v0)
/* 00CC */ lbu    $t6, 0x18($a1)
/* 00D0 */ bnel   $t6, $at, .LE4
/* 00D4 */ sb     $t8, 0x2A($v0)
/* 00D8 */ b      .LE4
/* 00DC */ sb     $t7, 0x2A($v0)
/* 00E0 */ sb     $t8, 0x2A($v0)
.LE4:
/* 00E4 */ lw     $t9, GOT_text($gp)
/* 00E8 */ sh     $zero, 0x2C($v0)
/* 00EC */ addiu  $a1, $v0, 0x4
/* 00F0 */ addiu  $t9, $t9, %lo(DBmap_getModelBounds)
/* 00F4 */ jalr   $t9
/* 00F8 */ addiu  $a2, $v0, 0x10
/* 00FC */ lw     $gp, 0x20($sp)
/* 0100 */ addiu  $a0, $zero, 0x50
/* 0104 */ addiu  $a1, $zero, 0x1A
/* 0108 */ lw     $t9, GOT_mmAlloc($gp)
/* 010C */ or     $a2, $zero, $zero
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x20($sp)
/* 011C */ or     $a1, $v0, $zero
/* 0120 */ addiu  $a2, $zero, 0x50
/* 0124 */ lw     $s1, GOT_bss($gp)
/* 0128 */ lw     $a0, GOT_data($gp)
/* 012C */ addiu  $s1, $s1, %lo(bss_0)
/* 0130 */ sw     $v0, 0x0($s1)
/* 0134 */ lw     $t9, GOT_bcopy($gp)
/* 0138 */ addiu  $a0, $a0, %lo(data_98)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x20($sp)
/* 0148 */ addiu  $a0, $zero, 0x40
/* 014C */ addiu  $a1, $zero, 0x1A
/* 0150 */ lw     $t9, GOT_mmAlloc($gp)
/* 0154 */ or     $a2, $zero, $zero
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x20($sp)
/* 0164 */ or     $a1, $v0, $zero
/* 0168 */ addiu  $a2, $zero, 0x40
/* 016C */ lw     $s2, GOT_bss($gp)
/* 0170 */ lw     $a0, GOT_data($gp)
/* 0174 */ addiu  $s2, $s2, %lo(bss_4)
/* 0178 */ sw     $v0, 0x0($s2)
/* 017C */ lw     $t9, GOT_bcopy($gp)
/* 0180 */ addiu  $a0, $a0, %lo(data_58)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x20($sp)
/* 0190 */ lw     $v0, 0x0($s2)
/* 0194 */ lw     $t9, 0x0($s1)
/* 0198 */ lw     $v1, GOT_data($gp)
/* 019C */ lw     $s2, GOT_data($gp)
/* 01A0 */ lw     $s0, GOT_data($gp)
/* 01A4 */ addiu  $v1, $v1, %lo(data_E8)
/* 01A8 */ addiu  $s1, $zero, -0x1
/* 01AC */ sw     $v0, 0x40($v1)
/* 01B0 */ sw     $v0, 0x64($v1)
/* 01B4 */ sw     $t9, 0x1C($v1)
/* 01B8 */ addiu  $s2, $s2, %lo(data_154)
/* 01BC */ addiu  $s0, $s0, %lo(data_E8)
/* 01C0 */ lw     $a0, 0x0($s0)
.L1C4:
/* 01C4 */ beql   $s1, $a0, .L1E4
/* 01C8 */ lw     $a0, 0x4($s0)
/* 01CC */ lw     $t9, GOT_texLoad($gp)
/* 01D0 */ jalr   $t9
/* 01D4 */ nop
/* 01D8 */ lw     $gp, 0x20($sp)
/* 01DC */ sw     $v0, 0xC($s0)
/* 01E0 */ lw     $a0, 0x4($s0)
.L1E4:
/* 01E4 */ beql   $s1, $a0, .L204
/* 01E8 */ addiu  $s0, $s0, 0x24
/* 01EC */ lw     $t9, GOT_texLoad($gp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x20($sp)
/* 01FC */ sw     $v0, 0x10($s0)
/* 0200 */ addiu  $s0, $s0, 0x24
.L204:
/* 0204 */ bnel   $s0, $s2, .L1C4
/* 0208 */ lw     $a0, 0x0($s0)
/* 020C */ lw     $ra, 0x24($sp)
/* 0210 */ lw     $s0, 0x14($sp)
/* 0214 */ lw     $s1, 0x18($sp)
/* 0218 */ lw     $s2, 0x1C($sp)
/* 021C */ jr     $ra
/* 0220 */ addiu  $sp, $sp, 0x28

# export 1
glabel DBmap_control
/* 0224 */ lui    $gp, 0x0
/* 0228 */ ori    $gp, $gp, 0x0
/* 022C */ nop
/* 0230 */ addiu  $sp, $sp, -0x40
/* 0234 */ sw     $s0, 0x24($sp)
/* 0238 */ or     $s0, $a0, $zero
/* 023C */ sw     $ra, 0x2C($sp)
/* 0240 */ sw     $gp, 0x28($sp)
/* 0244 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ sw     $v0, 0x3C($sp)
/* 0258 */ lw     $v1, 0xB8($s0)
/* 025C */ lw     $t9, GOT_joyGetButtons($gp)
/* 0260 */ addiu  $a0, $zero, 0x2
/* 0264 */ sw     $v1, 0x38($sp)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $v1, 0x38($sp)
/* 0274 */ sw     $v0, 0x30($sp)
/* 0278 */ addiu  $at, $zero, 0x1
/* 027C */ lbu    $a0, 0x2A($v1)
/* 0280 */ lw     $gp, 0x28($sp)
/* 0284 */ beq    $a0, $at, .L49C
/* 0288 */ addiu  $at, $zero, 0x2
/* 028C */ beq    $a0, $at, .L2B0
/* 0290 */ addiu  $t6, $zero, 0x8
/* 0294 */ addiu  $at, $zero, 0x8
/* 0298 */ beq    $a0, $at, .L36C
/* 029C */ addiu  $at, $zero, 0x10
/* 02A0 */ beql   $a0, $at, .L4B4
/* 02A4 */ lw     $ra, 0x2C($sp)
/* 02A8 */ b      .L4B4
/* 02AC */ lw     $ra, 0x2C($sp)
.L2B0:
/* 02B0 */ lw     $at, GOT_D_80092A70($gp)
/* 02B4 */ sb     $t6, 0x2A($v1)
/* 02B8 */ mtc1   $zero, $f6
/* 02BC */ lwc1   $f4, 0x0($at)
/* 02C0 */ lw     $at, GOT_D_80092A74($gp)
/* 02C4 */ swc1   $f6, 0x20($v1)
/* 02C8 */ swc1   $f4, 0x1C($v1)
/* 02CC */ lwc1   $f8, 0x0($at)
/* 02D0 */ lw     $t7, GOT_gDLL_camcontrol($gp)
/* 02D4 */ swc1   $f8, 0x24($v1)
/* 02D8 */ lw     $t7, 0x0($t7)
/* 02DC */ lw     $t8, 0x0($t7)
/* 02E0 */ lw     $t9, 0x10($t8)  # gDLL_camcontrol[3]
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ addiu  $at, $zero, 0x60
/* 02F0 */ beq    $v0, $at, .L338
/* 02F4 */ lw     $gp, 0x28($sp)
/* 02F8 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 02FC */ addiu  $t0, $zero, 0x64
/* 0300 */ addiu  $t1, $zero, 0xFF
/* 0304 */ lw     $t2, 0x0($t2)
/* 0308 */ sw     $t1, 0x18($sp)
/* 030C */ sw     $t0, 0x14($sp)
/* 0310 */ sw     $zero, 0x10($sp)
/* 0314 */ lw     $t3, 0x0($t2)
/* 0318 */ addiu  $a0, $zero, 0x60
/* 031C */ addiu  $a1, $zero, 0x1
/* 0320 */ lw     $t9, 0x1C($t3)  # gDLL_camcontrol[6]
/* 0324 */ or     $a2, $zero, $zero
/* 0328 */ or     $a3, $zero, $zero
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x28($sp)
.L338:
/* 0338 */ addiu  $t4, $zero, 0x2000
/* 033C */ sh     $t4, 0x2($s0)
/* 0340 */ sh     $zero, 0x4($s0)
/* 0344 */ lw     $t5, 0x3C($sp)
/* 0348 */ lw     $at, GOT_ro($gp)
/* 034C */ addiu  $t7, $zero, 0xFF
/* 0350 */ lh     $t6, 0x0($t5)
/* 0354 */ sh     $t6, 0x0($s0)
/* 0358 */ lwc1   $f10, %lo(ro_4C)($at)
/* 035C */ lw     $at, GOT_bss($gp)
/* 0360 */ swc1   $f10, %lo(bss_8)($at)
/* 0364 */ b      .L4B0
/* 0368 */ sb     $t7, 0x36($s0)
.L36C:
/* 036C */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 0370 */ sw     $v1, 0x38($sp)
/* 0374 */ lw     $t8, 0x0($t8)
/* 0378 */ lw     $t0, 0x0($t8)
/* 037C */ lw     $t9, 0x10($t0)  # gDLL_camcontrol[3]
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ addiu  $at, $zero, 0x60
/* 038C */ lw     $gp, 0x28($sp)
/* 0390 */ bne    $v0, $at, .L468
/* 0394 */ lw     $v1, 0x38($sp)
/* 0398 */ lw     $t9, GOT_objGetPlayer($gp)
/* 039C */ sw     $v1, 0x38($sp)
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lh     $t1, 0x0($v0)
/* 03AC */ lh     $t3, 0x4($s0)
/* 03B0 */ lw     $v1, 0x38($sp)
/* 03B4 */ negu   $t2, $t1
/* 03B8 */ ori    $a1, $zero, 0x8000
/* 03BC */ subu   $t4, $t2, $t3
/* 03C0 */ lw     $gp, 0x28($sp)
/* 03C4 */ addu   $t5, $t4, $a1
/* 03C8 */ sh     $t5, 0x28($v1)
/* 03CC */ lwc1   $f16, 0xC($v0)
/* 03D0 */ addiu  $t1, $zero, 0xC8
/* 03D4 */ addiu  $t2, $zero, 0xFF
/* 03D8 */ swc1   $f16, 0xC($s0)
/* 03DC */ lwc1   $f18, 0x10($v0)
/* 03E0 */ swc1   $f18, 0x10($s0)
/* 03E4 */ lwc1   $f4, 0x14($v0)
/* 03E8 */ swc1   $f4, 0x14($s0)
/* 03EC */ lh     $t6, 0x0($v0)
/* 03F0 */ sh     $t6, 0x0($s0)
/* 03F4 */ lbu    $a0, 0x2B($v1)
/* 03F8 */ andi   $t7, $a0, 0x2
/* 03FC */ beql   $t7, $zero, .L42C
/* 0400 */ andi   $t9, $a0, 0x1
/* 0404 */ lh     $t8, 0x2($s0)
/* 0408 */ lw     $at, GOT_bss($gp)
/* 040C */ lwc1   $f6, 0x10($s0)
/* 0410 */ addiu  $t0, $t8, -0x2800
/* 0414 */ sh     $t0, 0x2($s0)
/* 0418 */ lwc1   $f8, %lo(bss_8)($at)
/* 041C */ sub.s  $f10, $f6, $f8
/* 0420 */ swc1   $f10, 0x10($s0)
/* 0424 */ lbu    $a0, 0x2B($v1)
/* 0428 */ andi   $t9, $a0, 0x1
.L42C:
/* 042C */ beql   $t9, $zero, .L440
/* 0430 */ sb     $t2, 0x36($s0)
/* 0434 */ b      .L440
/* 0438 */ sb     $t1, 0x36($s0)
/* 043C */ sb     $t2, 0x36($s0)
.L440:
/* 0440 */ lbu    $t3, 0x2B($v1)
/* 0444 */ andi   $t4, $t3, 0x4
/* 0448 */ beqz   $t4, .L460
/* 044C */ nop
/* 0450 */ lh     $t5, 0x0($s0)
/* 0454 */ subu   $t6, $a1, $t5
/* 0458 */ b      .L470
/* 045C */ sh     $t6, 0x4($s0)
.L460:
/* 0460 */ b      .L470
/* 0464 */ sh     $zero, 0x4($s0)
.L468:
/* 0468 */ addiu  $t7, $zero, 0x1
/* 046C */ sb     $t7, 0x2A($v1)
.L470:
/* 0470 */ lh     $t8, 0x2C($v1)
/* 0474 */ addiu  $t0, $t8, 0x500
/* 0478 */ sh     $t0, 0x2C($v1)
/* 047C */ lw     $t9, 0x30($sp)
/* 0480 */ andi   $t1, $t9, 0x400
/* 0484 */ beql   $t1, $zero, .L4B4
/* 0488 */ lw     $ra, 0x2C($sp)
/* 048C */ lbu    $t2, 0x2B($v1)
/* 0490 */ xori   $t3, $t2, 0x4
/* 0494 */ b      .L4B0
/* 0498 */ sb     $t3, 0x2B($v1)
.L49C:
/* 049C */ lw     $t9, GOT_objFreeObject($gp)
/* 04A0 */ or     $a0, $s0, $zero
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $gp, 0x28($sp)
.L4B0:
/* 04B0 */ lw     $ra, 0x2C($sp)
.L4B4:
/* 04B4 */ lw     $s0, 0x24($sp)
/* 04B8 */ addiu  $sp, $sp, 0x40
/* 04BC */ jr     $ra
/* 04C0 */ nop

# export 2
glabel DBmap_update
/* 04C4 */ sw     $a0, 0x0($sp)
/* 04C8 */ jr     $ra
/* 04CC */ nop

# export 3
glabel DBmap_print
/* 04D0 */ lui    $gp, 0x0
/* 04D4 */ ori    $gp, $gp, 0x0
/* 04D8 */ nop
/* 04DC */ addiu  $sp, $sp, -0x28
/* 04E0 */ sw     $ra, 0x24($sp)
/* 04E4 */ sw     $gp, 0x20($sp)
/* 04E8 */ lw     $v0, 0xB8($a0)
/* 04EC */ lb     $t8, 0x3F($sp)
/* 04F0 */ lbu    $t6, 0x2A($v0)
/* 04F4 */ andi   $t7, $t6, 0x8
/* 04F8 */ bnel   $t7, $zero, .L530
/* 04FC */ lw     $ra, 0x24($sp)
/* 0500 */ beql   $t8, $zero, .L530
/* 0504 */ lw     $ra, 0x24($sp)
/* 0508 */ lw     $t9, 0x38($sp)
/* 050C */ lui    $at, 0x3F80
/* 0510 */ mtc1   $at, $f4
/* 0514 */ sw     $t9, 0x10($sp)
/* 0518 */ lw     $t9, GOT_objDrawModel($gp)
/* 051C */ swc1   $f4, 0x14($sp)
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lw     $gp, 0x20($sp)
/* 052C */ lw     $ra, 0x24($sp)
.L530:
/* 0530 */ addiu  $sp, $sp, 0x28
/* 0534 */ jr     $ra
/* 0538 */ nop

# export 4
glabel DBmap_free
/* 053C */ lui    $gp, 0x0
/* 0540 */ ori    $gp, $gp, 0x0
/* 0544 */ nop
/* 0548 */ addiu  $sp, $sp, -0x28
/* 054C */ sw     $ra, 0x24($sp)
/* 0550 */ sw     $gp, 0x20($sp)
/* 0554 */ sw     $s1, 0x1C($sp)
/* 0558 */ sw     $s0, 0x18($sp)
/* 055C */ sw     $a0, 0x28($sp)
/* 0560 */ sw     $a1, 0x2C($sp)
/* 0564 */ lw     $s0, GOT_data($gp)
/* 0568 */ lw     $s1, GOT_data($gp)
/* 056C */ addiu  $s0, $s0, %lo(data_E8)
/* 0570 */ addiu  $s1, $s1, %lo(data_154)
/* 0574 */ lw     $a0, 0xC($s0)
.L578:
/* 0578 */ beql   $a0, $zero, .L594
/* 057C */ lw     $a0, 0x10($s0)
/* 0580 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lw     $gp, 0x20($sp)
/* 0590 */ lw     $a0, 0x10($s0)
.L594:
/* 0594 */ beql   $a0, $zero, .L5B0
/* 0598 */ addiu  $s0, $s0, 0x24
/* 059C */ lw     $t9, GOT_texFreeTexture($gp)
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $gp, 0x20($sp)
/* 05AC */ addiu  $s0, $s0, 0x24
.L5B0:
/* 05B0 */ bnel   $s0, $s1, .L578
/* 05B4 */ lw     $a0, 0xC($s0)
/* 05B8 */ lw     $t9, GOT_mmFree($gp)
/* 05BC */ lw     $a0, GOT_bss($gp)
/* 05C0 */ jalr   $t9
/* 05C4 */ lw     $a0, %lo(bss_0)($a0)
/* 05C8 */ lw     $gp, 0x20($sp)
/* 05CC */ lw     $t9, GOT_mmFree($gp)
/* 05D0 */ lw     $a0, GOT_bss($gp)
/* 05D4 */ jalr   $t9
/* 05D8 */ lw     $a0, %lo(bss_4)($a0)
/* 05DC */ lw     $gp, 0x20($sp)
/* 05E0 */ lw     $ra, 0x24($sp)
/* 05E4 */ lw     $s0, 0x18($sp)
/* 05E8 */ lw     $s1, 0x1C($sp)
/* 05EC */ jr     $ra
/* 05F0 */ addiu  $sp, $sp, 0x28

# export 5
glabel DBmap_getModelFlags
/* 05F4 */ sw     $a0, 0x0($sp)
/* 05F8 */ addiu  $v0, $zero, 0x48
/* 05FC */ jr     $ra
/* 0600 */ nop

# export 6
glabel DBmap_getStateSize
/* 0604 */ sw     $a0, 0x0($sp)
/* 0608 */ sw     $a1, 0x4($sp)
/* 060C */ addiu  $v0, $zero, 0x30
/* 0610 */ jr     $ra
/* 0614 */ nop

# export 7; returns bit 8 of the flags at 0x2A
# export 7
glabel DBmap_isFlag8Set
/* 0618 */ lw     $v1, 0xB8($a0)
/* 061C */ lbu    $v0, 0x2A($v1)
/* 0620 */ andi   $t6, $v0, 0x8
/* 0624 */ or     $v0, $t6, $zero
/* 0628 */ jr     $ra
/* 062C */ nop

# export 8; gives two parts of 0-1, from the map's turn and from its timer (/600)
# export 8
glabel DBmap_getCameraValues
/* 0630 */ lui    $gp, 0x0
/* 0634 */ ori    $gp, $gp, 0x0
/* 0638 */ nop
/* 063C */ addiu  $sp, $sp, -0x30
/* 0640 */ sw     $ra, 0x1C($sp)
/* 0644 */ sw     $gp, 0x18($sp)
/* 0648 */ sw     $s0, 0x14($sp)
/* 064C */ sw     $a1, 0x34($sp)
/* 0650 */ sw     $a2, 0x38($sp)
/* 0654 */ or     $a3, $a0, $zero
/* 0658 */ lw     $t9, GOT_mathSinF($gp)
/* 065C */ lw     $s0, 0xB8($a3)
/* 0660 */ lh     $a0, 0x4($a3)
/* 0664 */ jalr   $t9
/* 0668 */ sw     $a3, 0x30($sp)
/* 066C */ lwc1   $f4, 0x8($s0)
/* 0670 */ lw     $gp, 0x18($sp)
/* 0674 */ lw     $a3, 0x30($sp)
/* 0678 */ mul.s  $f14, $f0, $f4
/* 067C */ lw     $t9, GOT_mathCosF($gp)
/* 0680 */ lh     $a0, 0x4($a3)
/* 0684 */ jalr   $t9
/* 0688 */ swc1   $f14, 0x28($sp)
/* 068C */ lwc1   $f2, 0x4($s0)
/* 0690 */ lwc1   $f12, 0x8($s0)
/* 0694 */ lwc1   $f14, 0x28($sp)
/* 0698 */ mul.s  $f16, $f0, $f2
/* 069C */ c.lt.s $f2, $f12
/* 06A0 */ lw     $gp, 0x18($sp)
/* 06A4 */ mul.s  $f8, $f14, $f14
/* 06A8 */ bc1fl  .L6BC
/* 06AC */ mov.s  $f18, $f2
/* 06B0 */ b      .L6BC
/* 06B4 */ mov.s  $f18, $f12
/* 06B8 */ mov.s  $f18, $f2
.L6BC:
/* 06BC */ mul.s  $f6, $f16, $f16
/* 06C0 */ lw     $t9, GOT_sqrtf($gp)
/* 06C4 */ swc1   $f18, 0x24($sp)
/* 06C8 */ jalr   $t9
/* 06CC */ add.s  $f12, $f6, $f8
/* 06D0 */ lwc1   $f18, 0x24($sp)
/* 06D4 */ lui    $at, 0x3F80
/* 06D8 */ mtc1   $at, $f10
/* 06DC */ div.s  $f4, $f0, $f18
/* 06E0 */ lw     $t6, 0x34($sp)
/* 06E4 */ lw     $gp, 0x18($sp)
/* 06E8 */ lui    $at, 0x4416
/* 06EC */ sub.s  $f6, $f10, $f4
/* 06F0 */ mtc1   $at, $f4
/* 06F4 */ swc1   $f6, 0x0($t6)
/* 06F8 */ lh     $t7, 0x28($s0)
/* 06FC */ lw     $t8, 0x38($sp)
/* 0700 */ mtc1   $t7, $f8
/* 0704 */ nop
/* 0708 */ cvt.s.w $f10, $f8
/* 070C */ div.s  $f6, $f10, $f4
/* 0710 */ swc1   $f6, 0x0($t8)
/* 0714 */ lw     $ra, 0x1C($sp)
/* 0718 */ lw     $s0, 0x14($sp)
/* 071C */ jr     $ra
/* 0720 */ addiu  $sp, $sp, 0x30

# export 9; sets the place for drawing so that a map of its size fits a given width
# export 9
glabel DBmap_setDrawPosition
/* 0724 */ lui    $gp, 0x0
/* 0728 */ ori    $gp, $gp, 0x0
/* 072C */ nop
/* 0730 */ addiu  $sp, $sp, -0x30
/* 0734 */ mtc1   $a2, $f12
/* 0738 */ sw     $ra, 0x1C($sp)
/* 073C */ sw     $gp, 0x18($sp)
/* 0740 */ lw     $v0, 0xB8($a0)
/* 0744 */ lwc1   $f6, 0x8($a0)
/* 0748 */ lw     $at, GOT_ro($gp)
/* 074C */ lwc1   $f4, 0x8($v0)
/* 0750 */ lwc1   $f10, %lo(ro_50)($at)
/* 0754 */ mul.s  $f8, $f4, $f6
/* 0758 */ lui    $at, 0x3F00
/* 075C */ mtc1   $at, $f16
/* 0760 */ mul.s  $f2, $f8, $f10
/* 0764 */ nop
/* 0768 */ mul.s  $f0, $f12, $f16
/* 076C */ c.le.s $f2, $f0
/* 0770 */ nop
/* 0774 */ bc1f   .L788
/* 0778 */ nop
/* 077C */ mtc1   $zero, $f12
/* 0780 */ b      .L7CC
/* 0784 */ lwc1   $f10, 0x0($a1)
.L788:
/* 0788 */ mul.s  $f18, $f0, $f0
/* 078C */ lw     $t9, GOT_sqrtf($gp)
/* 0790 */ lui    $at, 0x3F80
/* 0794 */ mul.s  $f4, $f2, $f2
/* 0798 */ mtc1   $at, $f8
/* 079C */ sw     $v0, 0x2C($sp)
/* 07A0 */ sw     $a1, 0x34($sp)
/* 07A4 */ swc1   $f2, 0x20($sp)
/* 07A8 */ div.s  $f6, $f18, $f4
/* 07AC */ jalr   $t9
/* 07B0 */ sub.s  $f12, $f8, $f6
/* 07B4 */ lwc1   $f2, 0x20($sp)
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ lw     $v0, 0x2C($sp)
/* 07C0 */ mul.s  $f12, $f0, $f2
/* 07C4 */ lw     $a1, 0x34($sp)
/* 07C8 */ lwc1   $f10, 0x0($a1)
.L7CC:
/* 07CC */ swc1   $f10, 0x1C($v0)
/* 07D0 */ lwc1   $f16, 0x4($a1)
/* 07D4 */ sub.s  $f18, $f16, $f12
/* 07D8 */ swc1   $f18, 0x20($v0)
/* 07DC */ lwc1   $f4, 0x8($a1)
/* 07E0 */ swc1   $f4, 0x24($v0)
/* 07E4 */ lw     $ra, 0x1C($sp)
/* 07E8 */ jr     $ra
/* 07EC */ addiu  $sp, $sp, 0x30

# export 10; draws the map with icons for the objects of group 0x27; C buttons of pad 3 change its size
# export 10
glabel DBmap_drawMap
/* 07F0 */ lui    $gp, 0x0
/* 07F4 */ ori    $gp, $gp, 0x0
/* 07F8 */ nop
/* 07FC */ addiu  $sp, $sp, -0x100
/* 0800 */ sw     $s5, 0x58($sp)
/* 0804 */ sw     $s0, 0x44($sp)
/* 0808 */ or     $s0, $a3, $zero
/* 080C */ or     $s5, $a0, $zero
/* 0810 */ sw     $ra, 0x6C($sp)
/* 0814 */ sw     $fp, 0x68($sp)
/* 0818 */ sw     $gp, 0x64($sp)
/* 081C */ sw     $s7, 0x60($sp)
/* 0820 */ sw     $s6, 0x5C($sp)
/* 0824 */ sw     $s4, 0x54($sp)
/* 0828 */ sw     $s3, 0x50($sp)
/* 082C */ sw     $s2, 0x4C($sp)
/* 0830 */ sw     $s1, 0x48($sp)
/* 0834 */ sdc1   $f24, 0x38($sp)
/* 0838 */ sdc1   $f22, 0x30($sp)
/* 083C */ sdc1   $f20, 0x28($sp)
/* 0840 */ sw     $a1, 0x104($sp)
/* 0844 */ sw     $a2, 0x108($sp)
/* 0848 */ lw     $t9, GOT_joyGetButtons($gp)
/* 084C */ addiu  $a0, $zero, 0x2
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ andi   $t6, $v0, 0x2
/* 085C */ lw     $gp, 0x64($sp)
/* 0860 */ lw     $s6, 0xB8($s5)
/* 0864 */ beqz   $t6, .L888
/* 0868 */ or     $v1, $v0, $zero
/* 086C */ lw     $at, GOT_data($gp)
/* 0870 */ lwc1   $f4, %lo(data_16C)($at)
/* 0874 */ lw     $at, GOT_ro($gp)
/* 0878 */ lwc1   $f6, %lo(ro_54)($at)
/* 087C */ lw     $at, GOT_data($gp)
/* 0880 */ add.s  $f8, $f4, $f6
/* 0884 */ swc1   $f8, %lo(data_16C)($at)
.L888:
/* 0888 */ andi   $t7, $v1, 0x1
/* 088C */ beqz   $t7, .L8B0
/* 0890 */ andi   $t8, $v1, 0x8
/* 0894 */ lw     $at, GOT_data($gp)
/* 0898 */ lwc1   $f10, %lo(data_170)($at)
/* 089C */ lui    $at, 0x42C8
/* 08A0 */ mtc1   $at, $f16
/* 08A4 */ lw     $at, GOT_data($gp)
/* 08A8 */ add.s  $f18, $f10, $f16
/* 08AC */ swc1   $f18, %lo(data_170)($at)
.L8B0:
/* 08B0 */ beql   $t8, $zero, .L8D8
/* 08B4 */ lui    $at, 0x3F00
/* 08B8 */ lw     $at, GOT_data($gp)
/* 08BC */ lwc1   $f4, %lo(data_174)($at)
/* 08C0 */ lw     $at, GOT_ro($gp)
/* 08C4 */ lwc1   $f6, %lo(ro_58)($at)
/* 08C8 */ lw     $at, GOT_data($gp)
/* 08CC */ add.s  $f8, $f4, $f6
/* 08D0 */ swc1   $f8, %lo(data_174)($at)
/* 08D4 */ lui    $at, 0x3F00
.L8D8:
/* 08D8 */ mtc1   $at, $f0
/* 08DC */ lw     $at, GOT_data($gp)
/* 08E0 */ lw     $t9, 0x50($s5)
/* 08E4 */ addiu  $t1, $zero, -0x8000
/* 08E8 */ lwc1   $f16, %lo(data_16C)($at)
/* 08EC */ lwc1   $f10, 0x4($t9)
/* 08F0 */ addiu  $t2, $zero, -0x150
/* 08F4 */ sh     $t1, 0x0($s5)
/* 08F8 */ mul.s  $f18, $f10, $f16
/* 08FC */ sh     $t2, 0x2($s5)
/* 0900 */ lui    $at, 0x3F80
/* 0904 */ or     $a0, $s5, $zero
/* 0908 */ or     $a3, $s0, $zero
/* 090C */ swc1   $f18, 0x8($s5)
/* 0910 */ lwc1   $f4, 0x1C($s6)
/* 0914 */ swc1   $f4, 0xC($s5)
/* 0918 */ lwc1   $f6, 0x20($s6)
/* 091C */ swc1   $f6, 0x10($s5)
/* 0920 */ lwc1   $f8, 0x24($s6)
/* 0924 */ add.s  $f10, $f8, $f0
/* 0928 */ mtc1   $at, $f8
/* 092C */ swc1   $f10, 0x14($s5)
/* 0930 */ lwc1   $f16, 0x1C($s6)
/* 0934 */ swc1   $f16, 0x18($s5)
/* 0938 */ lwc1   $f18, 0x20($s6)
/* 093C */ swc1   $f18, 0x1C($s5)
/* 0940 */ lwc1   $f4, 0x24($s6)
/* 0944 */ add.s  $f6, $f4, $f0
/* 0948 */ swc1   $f6, 0x20($s5)
/* 094C */ lw     $t9, GOT_objDrawModel($gp)
/* 0950 */ lw     $t3, 0x110($sp)
/* 0954 */ lw     $a2, 0x108($sp)
/* 0958 */ lw     $a1, 0x104($sp)
/* 095C */ swc1   $f8, 0x14($sp)
/* 0960 */ jalr   $t9
/* 0964 */ sw     $t3, 0x10($sp)
/* 0968 */ lw     $gp, 0x64($sp)
/* 096C */ addiu  $a0, $sp, 0xB8
/* 0970 */ or     $a1, $s5, $zero
/* 0974 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0978 */ jalr   $t9
/* 097C */ nop
/* 0980 */ lw     $gp, 0x64($sp)
/* 0984 */ lwc1   $f10, 0x4($s6)
/* 0988 */ lwc1   $f18, 0x8($s6)
/* 098C */ lw     $v0, GOT_data($gp)
/* 0990 */ lw     $t9, GOT_objGetGroup($gp)
/* 0994 */ addiu  $a0, $zero, 0x27
/* 0998 */ addiu  $v0, $v0, %lo(data_C)
/* 099C */ lwc1   $f16, 0x0($v0)
/* 09A0 */ lwc1   $f4, 0x4($v0)
/* 09A4 */ addiu  $a1, $sp, 0x84
/* 09A8 */ div.s  $f22, $f10, $f16
/* 09AC */ jalr   $t9
/* 09B0 */ div.s  $f24, $f18, $f4
/* 09B4 */ lw     $t4, 0x84($sp)
/* 09B8 */ lw     $gp, 0x64($sp)
/* 09BC */ or     $s3, $v0, $zero
/* 09C0 */ sw     $v0, 0xB0($sp)
/* 09C4 */ beqz   $t4, .LB54
/* 09C8 */ addiu  $s2, $t4, -0x1
/* 09CC */ lw     $fp, GOT_data($gp)
/* 09D0 */ lw     $s4, GOT_data($gp)
/* 09D4 */ lw     $s1, GOT_data($gp)
/* 09D8 */ mtc1   $zero, $f20
/* 09DC */ addiu  $s7, $zero, 0x3
/* 09E0 */ addiu  $fp, $fp, %lo(data_E8)
/* 09E4 */ addiu  $s4, $s4, %lo(data_0)
/* 09E8 */ addiu  $s1, $s1, %lo(data_154)
.L9EC:
/* 09EC */ lw     $t0, 0x0($s3)
/* 09F0 */ lw     $t5, GOT_data($gp)
/* 09F4 */ addiu  $s3, $s3, 0x4
/* 09F8 */ lh     $v1, 0x46($t0)
/* 09FC */ lw     $t5, %lo(data_154)($t5)
/* 0A00 */ or     $v0, $zero, $zero
/* 0A04 */ addiu  $a0, $sp, 0xB8
/* 0A08 */ beq    $v1, $t5, .LA30
/* 0A0C */ addiu  $t4, $sp, 0x98
/* 0A10 */ addiu  $v0, $v0, 0x1
.LA14:
/* 0A14 */ slti   $at, $v0, 0x3
/* 0A18 */ beqz   $at, .LA30
/* 0A1C */ sll    $t6, $v0, 3
/* 0A20 */ addu   $t7, $s1, $t6
/* 0A24 */ lw     $t8, 0x0($t7)
/* 0A28 */ bnel   $v1, $t8, .LA14
/* 0A2C */ addiu  $v0, $v0, 0x1
.LA30:
/* 0A30 */ beq    $v0, $s7, .LB40
/* 0A34 */ sll    $t9, $v0, 3
/* 0A38 */ lwc1   $f6, 0xC($t0)
/* 0A3C */ lwc1   $f8, 0x0($s4)
/* 0A40 */ lwc1   $f18, 0x14($t0)
/* 0A44 */ lwc1   $f4, 0x8($s4)
/* 0A48 */ sub.s  $f10, $f6, $f8
/* 0A4C */ addu   $t1, $s1, $t9
/* 0A50 */ lw     $t2, 0x4($t1)
/* 0A54 */ sub.s  $f6, $f18, $f4
/* 0A58 */ mul.s  $f16, $f10, $f22
/* 0A5C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0A60 */ sll    $t3, $t2, 3
/* 0A64 */ mul.s  $f8, $f6, $f24
/* 0A68 */ addu   $t3, $t3, $t2
/* 0A6C */ sll    $t3, $t3, 2
/* 0A70 */ mfc1   $a3, $f20
/* 0A74 */ mfc1   $a1, $f16
/* 0A78 */ addiu  $t5, $sp, 0x9C
/* 0A7C */ addiu  $t6, $sp, 0xA0
/* 0A80 */ mfc1   $a2, $f8
/* 0A84 */ addu   $s0, $fp, $t3
/* 0A88 */ sw     $t6, 0x18($sp)
/* 0A8C */ sw     $t5, 0x14($sp)
/* 0A90 */ jalr   $t9
/* 0A94 */ sw     $t4, 0x10($sp)
/* 0A98 */ lw     $gp, 0x64($sp)
/* 0A9C */ lh     $a0, 0x2C($s6)
/* 0AA0 */ lw     $t9, GOT_mathSinF($gp)
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $gp, 0x64($sp)
/* 0AB0 */ addiu  $t1, $zero, -0x1000
/* 0AB4 */ addiu  $t2, $zero, 0x1
/* 0AB8 */ lw     $at, GOT_ro($gp)
/* 0ABC */ lwc1   $f10, %lo(ro_5C)($at)
/* 0AC0 */ lw     $at, GOT_ro($gp)
/* 0AC4 */ mul.s  $f16, $f0, $f10
/* 0AC8 */ lwc1   $f18, %lo(ro_60)($at)
/* 0ACC */ add.s  $f4, $f16, $f18
/* 0AD0 */ swc1   $f4, 0x94($sp)
/* 0AD4 */ lbu    $t7, 0x8($s0)
/* 0AD8 */ andi   $t8, $t7, 0x1
/* 0ADC */ beql   $t8, $zero, .LAF0
/* 0AE0 */ lh     $t9, 0x4($s5)
/* 0AE4 */ b      .LAF4
/* 0AE8 */ sh     $zero, 0x90($sp)
/* 0AEC */ lh     $t9, 0x4($s5)
.LAF0:
/* 0AF0 */ sh     $t9, 0x90($sp)
.LAF4:
/* 0AF4 */ sh     $t1, 0x8E($sp)
/* 0AF8 */ sh     $zero, 0x8C($sp)
/* 0AFC */ lw     $a3, 0xC($s0)
/* 0B00 */ sw     $t2, 0x10($sp)
/* 0B04 */ lw     $t3, 0x1C($s0)
/* 0B08 */ lw     $t9, GOT_text($gp)
/* 0B0C */ lw     $a0, 0x104($sp)
/* 0B10 */ sw     $t3, 0x14($sp)
/* 0B14 */ lw     $t4, 0x20($s0)
/* 0B18 */ addiu  $t9, $t9, %lo(DBmap_drawIcon)
/* 0B1C */ lw     $a1, 0x108($sp)
/* 0B20 */ sw     $t4, 0x18($sp)
/* 0B24 */ lw     $t5, 0x14($s0)
/* 0B28 */ addiu  $a2, $sp, 0x8C
/* 0B2C */ sw     $t5, 0x1C($sp)
/* 0B30 */ lw     $t6, 0x18($s0)
/* 0B34 */ jalr   $t9
/* 0B38 */ sw     $t6, 0x20($sp)
/* 0B3C */ lw     $gp, 0x64($sp)
.LB40:
/* 0B40 */ or     $v0, $s2, $zero
/* 0B44 */ bnez   $s2, .L9EC
/* 0B48 */ addiu  $s2, $s2, -0x1
/* 0B4C */ lw     $s2, 0x84($sp)
/* 0B50 */ addiu  $s2, $s2, -0x1
.LB54:
/* 0B54 */ lw     $t7, 0x84($sp)
/* 0B58 */ lw     $s1, GOT_data($gp)
/* 0B5C */ lw     $s4, GOT_data($gp)
/* 0B60 */ lw     $fp, GOT_data($gp)
/* 0B64 */ mtc1   $zero, $f20
/* 0B68 */ addiu  $s7, $zero, 0x3
/* 0B6C */ lw     $s3, 0xB0($sp)
/* 0B70 */ addiu  $s1, $s1, %lo(data_154)
/* 0B74 */ addiu  $s4, $s4, %lo(data_0)
/* 0B78 */ beqz   $t7, .LCC4
/* 0B7C */ addiu  $fp, $fp, %lo(data_E8)
/* 0B80 */ addiu  $s5, $zero, -0x1
.LB84:
/* 0B84 */ lw     $t0, 0x0($s3)
/* 0B88 */ lw     $t8, GOT_data($gp)
/* 0B8C */ addiu  $s3, $s3, 0x4
/* 0B90 */ lh     $v1, 0x46($t0)
/* 0B94 */ lw     $t8, %lo(data_154)($t8)
/* 0B98 */ or     $v0, $zero, $zero
/* 0B9C */ beq    $v1, $t8, .LBC4
/* 0BA0 */ nop
/* 0BA4 */ addiu  $v0, $v0, 0x1
.LBA8:
/* 0BA8 */ slti   $at, $v0, 0x3
/* 0BAC */ beqz   $at, .LBC4
/* 0BB0 */ sll    $t9, $v0, 3
/* 0BB4 */ addu   $t1, $s1, $t9
/* 0BB8 */ lw     $t2, 0x0($t1)
/* 0BBC */ bnel   $v1, $t2, .LBA8
/* 0BC0 */ addiu  $v0, $v0, 0x1
.LBC4:
/* 0BC4 */ beq    $v0, $s7, .LCB8
/* 0BC8 */ sll    $t3, $v0, 3
/* 0BCC */ addu   $t4, $s1, $t3
/* 0BD0 */ lw     $t5, 0x4($t4)
/* 0BD4 */ sll    $t6, $t5, 3
/* 0BD8 */ addu   $t6, $t6, $t5
/* 0BDC */ sll    $t6, $t6, 2
/* 0BE0 */ addu   $s0, $fp, $t6
/* 0BE4 */ lw     $t7, 0x4($s0)
/* 0BE8 */ beql   $s5, $t7, .LCBC
/* 0BEC */ or     $v0, $s2, $zero
/* 0BF0 */ lwc1   $f6, 0xC($t0)
/* 0BF4 */ lwc1   $f8, 0x0($s4)
/* 0BF8 */ lwc1   $f18, 0x14($t0)
/* 0BFC */ lwc1   $f4, 0x8($s4)
/* 0C00 */ sub.s  $f10, $f6, $f8
/* 0C04 */ addiu  $t9, $sp, 0x9C
/* 0C08 */ sw     $t9, 0x14($sp)
/* 0C0C */ sub.s  $f6, $f18, $f4
/* 0C10 */ mul.s  $f16, $f10, $f22
/* 0C14 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0C18 */ mfc1   $a3, $f20
/* 0C1C */ mul.s  $f8, $f6, $f24
/* 0C20 */ addiu  $t8, $sp, 0x98
/* 0C24 */ addiu  $t1, $sp, 0xA0
/* 0C28 */ sw     $t1, 0x18($sp)
/* 0C2C */ mfc1   $a1, $f16
/* 0C30 */ sw     $t8, 0x10($sp)
/* 0C34 */ addiu  $a0, $sp, 0xB8
/* 0C38 */ mfc1   $a2, $f8
/* 0C3C */ jalr   $t9
/* 0C40 */ nop
/* 0C44 */ lw     $gp, 0x64($sp)
/* 0C48 */ lwc1   $f10, 0x9C($sp)
/* 0C4C */ sh     $zero, 0x90($sp)
/* 0C50 */ lw     $at, GOT_ro($gp)
/* 0C54 */ sh     $zero, 0x8E($sp)
/* 0C58 */ sh     $zero, 0x8C($sp)
/* 0C5C */ lwc1   $f16, %lo(ro_64)($at)
/* 0C60 */ lw     $at, GOT_ro($gp)
/* 0C64 */ lw     $t9, GOT_text($gp)
/* 0C68 */ add.s  $f18, $f10, $f16
/* 0C6C */ lwc1   $f4, %lo(ro_68)($at)
/* 0C70 */ addiu  $t9, $t9, %lo(DBmap_drawIcon)
/* 0C74 */ lw     $a0, 0x104($sp)
/* 0C78 */ swc1   $f18, 0x9C($sp)
/* 0C7C */ swc1   $f4, 0x94($sp)
/* 0C80 */ lw     $a3, 0x10($s0)
/* 0C84 */ sw     $zero, 0x10($sp)
/* 0C88 */ lw     $t2, 0x1C($s0)
/* 0C8C */ lw     $a1, 0x108($sp)
/* 0C90 */ addiu  $a2, $sp, 0x8C
/* 0C94 */ sw     $t2, 0x14($sp)
/* 0C98 */ lw     $t3, 0x20($s0)
/* 0C9C */ sw     $t3, 0x18($sp)
/* 0CA0 */ lw     $t4, 0x14($s0)
/* 0CA4 */ sw     $t4, 0x1C($sp)
/* 0CA8 */ lw     $t5, 0x18($s0)
/* 0CAC */ jalr   $t9
/* 0CB0 */ sw     $t5, 0x20($sp)
/* 0CB4 */ lw     $gp, 0x64($sp)
.LCB8:
/* 0CB8 */ or     $v0, $s2, $zero
.LCBC:
/* 0CBC */ bnez   $s2, .LB84
/* 0CC0 */ addiu  $s2, $s2, -0x1
.LCC4:
/* 0CC4 */ lw     $t9, GOT_lightSetPrimColour($gp)
/* 0CC8 */ lw     $a0, 0x104($sp)
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x64($sp)
/* 0CD8 */ lw     $ra, 0x6C($sp)
/* 0CDC */ ldc1   $f20, 0x28($sp)
/* 0CE0 */ ldc1   $f22, 0x30($sp)
/* 0CE4 */ ldc1   $f24, 0x38($sp)
/* 0CE8 */ lw     $s0, 0x44($sp)
/* 0CEC */ lw     $s1, 0x48($sp)
/* 0CF0 */ lw     $s2, 0x4C($sp)
/* 0CF4 */ lw     $s3, 0x50($sp)
/* 0CF8 */ lw     $s4, 0x54($sp)
/* 0CFC */ lw     $s5, 0x58($sp)
/* 0D00 */ lw     $s6, 0x5C($sp)
/* 0D04 */ lw     $s7, 0x60($sp)
/* 0D08 */ lw     $fp, 0x68($sp)
/* 0D0C */ jr     $ra
/* 0D10 */ addiu  $sp, $sp, 0x100

# sequence callback; in mode 4 starts camera 0x5F on the map
glabel DBmap_seqCallback
/* 0D14 */ lui    $gp, 0x0
/* 0D18 */ ori    $gp, $gp, 0x0
/* 0D1C */ nop
/* 0D20 */ addiu  $sp, $sp, -0x30
/* 0D24 */ sw     $ra, 0x2C($sp)
/* 0D28 */ sw     $gp, 0x28($sp)
/* 0D2C */ sw     $a0, 0x30($sp)
/* 0D30 */ sw     $a1, 0x34($sp)
/* 0D34 */ sw     $a2, 0x38($sp)
/* 0D38 */ sw     $a3, 0x3C($sp)
/* 0D3C */ lw     $t6, 0x38($sp)
/* 0D40 */ addiu  $at, $zero, 0x4
/* 0D44 */ addiu  $t1, $zero, 0x64
/* 0D48 */ lb     $t7, 0x62($t6)
/* 0D4C */ or     $v0, $zero, $zero
/* 0D50 */ bne    $t7, $at, .LDB8
/* 0D54 */ nop
/* 0D58 */ lw     $t8, GOT_text($gp)
/* 0D5C */ lw     $t3, GOT_gDLL_camcontrol($gp)
/* 0D60 */ addiu  $t2, $zero, 0xFF
/* 0D64 */ addiu  $t8, $t8, %lo(DBmap_seqEndCamera)
/* 0D68 */ sw     $t8, 0xF4($t6)
/* 0D6C */ lw     $t9, 0x30($sp)
/* 0D70 */ lw     $t3, 0x0($t3)
/* 0D74 */ sw     $t2, 0x18($sp)
/* 0D78 */ addiu  $t0, $t9, 0xC
/* 0D7C */ sw     $t0, 0x10($sp)
/* 0D80 */ sw     $t1, 0x14($sp)
/* 0D84 */ lw     $t4, 0x0($t3)
/* 0D88 */ addiu  $a0, $zero, 0x5F
/* 0D8C */ addiu  $a1, $zero, 0x1
/* 0D90 */ lw     $t9, 0x1C($t4)  # gDLL_camcontrol[6]
/* 0D94 */ or     $a2, $zero, $zero
/* 0D98 */ addiu  $a3, $zero, 0xC
/* 0D9C */ jalr   $t9
/* 0DA0 */ nop
/* 0DA4 */ lw     $t5, 0x38($sp)
/* 0DA8 */ lw     $gp, 0x28($sp)
/* 0DAC */ addiu  $v0, $zero, 0x1
/* 0DB0 */ b      .LDB8
/* 0DB4 */ sb     $zero, 0x62($t5)
.LDB8:
/* 0DB8 */ lw     $ra, 0x2C($sp)
/* 0DBC */ addiu  $sp, $sp, 0x30
/* 0DC0 */ jr     $ra
/* 0DC4 */ nop

# set as 0xF4 of the sequence; leaves camera 0x5F
glabel DBmap_seqEndCamera
/* 0DC8 */ lui    $gp, 0x0
/* 0DCC */ ori    $gp, $gp, 0x0
/* 0DD0 */ nop
/* 0DD4 */ addiu  $sp, $sp, -0x20
/* 0DD8 */ sw     $ra, 0x1C($sp)
/* 0DDC */ sw     $gp, 0x18($sp)
/* 0DE0 */ sw     $a0, 0x20($sp)
/* 0DE4 */ sw     $a1, 0x24($sp)
/* 0DE8 */ sw     $a2, 0x28($sp)
/* 0DEC */ lw     $t6, GOT_gDLL_camcontrol($gp)
/* 0DF0 */ lw     $t6, 0x0($t6)
/* 0DF4 */ lw     $t7, 0x0($t6)
/* 0DF8 */ lw     $t9, 0x10($t7)  # gDLL_camcontrol[3]
/* 0DFC */ jalr   $t9
/* 0E00 */ nop
/* 0E04 */ addiu  $at, $zero, 0x5F
/* 0E08 */ bne    $v0, $at, .LE34
/* 0E0C */ lw     $gp, 0x18($sp)
/* 0E10 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 0E14 */ addiu  $a0, $zero, 0x3
/* 0E18 */ or     $a1, $zero, $zero
/* 0E1C */ lw     $t8, 0x0($t8)
/* 0E20 */ lw     $t0, 0x0($t8)
/* 0E24 */ lw     $t9, 0x24($t0)  # gDLL_camcontrol[8]
/* 0E28 */ jalr   $t9
/* 0E2C */ nop
/* 0E30 */ lw     $gp, 0x18($sp)
.LE34:
/* 0E34 */ lw     $ra, 0x1C($sp)
/* 0E38 */ addiu  $sp, $sp, 0x20
/* 0E3C */ jr     $ra
/* 0E40 */ nop

# largest and smallest x, y, z of the model's vertices
glabel DBmap_getModelBounds
/* 0E44 */ lw     $t6, 0x7C($a0)
/* 0E48 */ addiu  $t0, $zero, 0x1
/* 0E4C */ lw     $v0, 0x0($t6)
/* 0E50 */ lw     $v1, 0x0($v0)
/* 0E54 */ or     $v0, $zero, $zero
/* 0E58 */ lw     $a3, 0x4($v1)
/* 0E5C */ lh     $t7, 0x0($a3)
/* 0E60 */ mtc1   $t7, $f4
/* 0E64 */ nop
/* 0E68 */ cvt.s.w $f6, $f4
/* 0E6C */ swc1   $f6, 0x0($a1)
/* 0E70 */ lh     $t8, 0x0($a3)
/* 0E74 */ mtc1   $t8, $f8
/* 0E78 */ nop
/* 0E7C */ cvt.s.w $f10, $f8
/* 0E80 */ swc1   $f10, 0x0($a2)
/* 0E84 */ lh     $t9, 0x2($a3)
/* 0E88 */ mtc1   $t9, $f16
/* 0E8C */ nop
/* 0E90 */ cvt.s.w $f18, $f16
/* 0E94 */ swc1   $f18, 0x4($a1)
/* 0E98 */ lh     $t1, 0x2($a3)
/* 0E9C */ mtc1   $t1, $f4
/* 0EA0 */ nop
/* 0EA4 */ cvt.s.w $f6, $f4
/* 0EA8 */ swc1   $f6, 0x4($a2)
/* 0EAC */ lh     $t2, 0x4($a3)
/* 0EB0 */ mtc1   $t2, $f8
/* 0EB4 */ nop
/* 0EB8 */ cvt.s.w $f10, $f8
/* 0EBC */ swc1   $f10, 0x8($a1)
/* 0EC0 */ lh     $t3, 0x4($a3)
/* 0EC4 */ mtc1   $t3, $f16
/* 0EC8 */ nop
/* 0ECC */ cvt.s.w $f18, $f16
/* 0ED0 */ swc1   $f18, 0x8($a2)
/* 0ED4 */ lh     $t4, 0x62($v1)
/* 0ED8 */ slti   $at, $t4, 0x2
/* 0EDC */ bnez   $at, .LFF4
/* 0EE0 */ nop
/* 0EE4 */ lw     $t5, 0x4($v1)
.LEE8:
/* 0EE8 */ sll    $t6, $t0, 4
/* 0EEC */ lwc1   $f6, 0x0($a1)
/* 0EF0 */ addu   $a3, $t5, $t6
/* 0EF4 */ lh     $t7, 0x0($a3)
/* 0EF8 */ mtc1   $t7, $f4
/* 0EFC */ nop
/* 0F00 */ cvt.s.w $f0, $f4
/* 0F04 */ c.lt.s $f6, $f0
/* 0F08 */ nop
/* 0F0C */ bc1fl  .LF2C
/* 0F10 */ lwc1   $f10, 0x0($a2)
/* 0F14 */ swc1   $f0, 0x0($a1)
/* 0F18 */ lh     $t8, 0x0($a3)
/* 0F1C */ mtc1   $t8, $f8
/* 0F20 */ nop
/* 0F24 */ cvt.s.w $f0, $f8
/* 0F28 */ lwc1   $f10, 0x0($a2)
.LF2C:
/* 0F2C */ c.lt.s $f0, $f10
/* 0F30 */ nop
/* 0F34 */ bc1fl  .LF44
/* 0F38 */ lh     $t9, 0x2($a3)
/* 0F3C */ swc1   $f0, 0x0($a2)
/* 0F40 */ lh     $t9, 0x2($a3)
.LF44:
/* 0F44 */ lwc1   $f18, 0x4($a1)
/* 0F48 */ mtc1   $t9, $f16
/* 0F4C */ nop
/* 0F50 */ cvt.s.w $f0, $f16
/* 0F54 */ c.lt.s $f18, $f0
/* 0F58 */ nop
/* 0F5C */ bc1fl  .LF7C
/* 0F60 */ lwc1   $f6, 0x4($a2)
/* 0F64 */ swc1   $f0, 0x4($a1)
/* 0F68 */ lh     $t1, 0x2($a3)
/* 0F6C */ mtc1   $t1, $f4
/* 0F70 */ nop
/* 0F74 */ cvt.s.w $f0, $f4
/* 0F78 */ lwc1   $f6, 0x4($a2)
.LF7C:
/* 0F7C */ c.lt.s $f0, $f6
/* 0F80 */ nop
/* 0F84 */ bc1fl  .LF94
/* 0F88 */ lh     $t2, 0x4($a3)
/* 0F8C */ swc1   $f0, 0x4($a2)
/* 0F90 */ lh     $t2, 0x4($a3)
.LF94:
/* 0F94 */ lwc1   $f10, 0x8($a1)
/* 0F98 */ mtc1   $t2, $f8
/* 0F9C */ nop
/* 0FA0 */ cvt.s.w $f0, $f8
/* 0FA4 */ c.lt.s $f10, $f0
/* 0FA8 */ nop
/* 0FAC */ bc1fl  .LFCC
/* 0FB0 */ lwc1   $f18, 0x8($a2)
/* 0FB4 */ swc1   $f0, 0x8($a1)
/* 0FB8 */ lh     $t3, 0x4($a3)
/* 0FBC */ mtc1   $t3, $f16
/* 0FC0 */ nop
/* 0FC4 */ cvt.s.w $f0, $f16
/* 0FC8 */ lwc1   $f18, 0x8($a2)
.LFCC:
/* 0FCC */ c.lt.s $f0, $f18
/* 0FD0 */ nop
/* 0FD4 */ bc1fl  .LFE4
/* 0FD8 */ lh     $t4, 0x62($v1)
/* 0FDC */ swc1   $f0, 0x8($a2)
/* 0FE0 */ lh     $t4, 0x62($v1)
.LFE4:
/* 0FE4 */ addiu  $t0, $t0, 0x1
/* 0FE8 */ slt    $at, $t0, $t4
/* 0FEC */ bnel   $at, $zero, .LEE8
/* 0FF0 */ lw     $t5, 0x4($v1)
.LFF4:
/* 0FF4 */ jr     $ra
/* 0FF8 */ nop

# draws one icon, dark and half transparent as a shadow or opaque
glabel DBmap_drawIcon
/* 0FFC */ lui    $gp, 0x0
/* 1000 */ ori    $gp, $gp, 0x0
/* 1004 */ nop
/* 1008 */ addiu  $sp, $sp, -0x30
/* 100C */ sw     $s0, 0x24($sp)
/* 1010 */ or     $s0, $a0, $zero
/* 1014 */ sw     $ra, 0x2C($sp)
/* 1018 */ sw     $gp, 0x28($sp)
/* 101C */ sw     $a3, 0x3C($sp)
/* 1020 */ lw     $t9, GOT_camPushTransform($gp)
/* 1024 */ mtc1   $zero, $f4
/* 1028 */ or     $a0, $s0, $zero
/* 102C */ lui    $a3, 0x3F80
/* 1030 */ sw     $zero, 0x14($sp)
/* 1034 */ jalr   $t9
/* 1038 */ swc1   $f4, 0x10($sp)
/* 103C */ lw     $t6, 0x40($sp)
/* 1040 */ lw     $gp, 0x28($sp)
/* 1044 */ or     $a0, $s0, $zero
/* 1048 */ beqz   $t6, .L1078
/* 104C */ or     $a1, $zero, $zero
/* 1050 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1054 */ addiu  $t7, $zero, 0x80
/* 1058 */ sw     $t7, 0x10($sp)
/* 105C */ or     $a0, $s0, $zero
/* 1060 */ or     $a1, $zero, $zero
/* 1064 */ or     $a2, $zero, $zero
/* 1068 */ jalr   $t9
/* 106C */ or     $a3, $zero, $zero
/* 1070 */ b      .L1094
/* 1074 */ lw     $gp, 0x28($sp)
.L1078:
/* 1078 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 107C */ addiu  $t8, $zero, 0xFF
/* 1080 */ sw     $t8, 0x10($sp)
/* 1084 */ or     $a2, $zero, $zero
/* 1088 */ jalr   $t9
/* 108C */ or     $a3, $zero, $zero
/* 1090 */ lw     $gp, 0x28($sp)
.L1094:
/* 1094 */ addiu  $t9, $zero, 0x1
/* 1098 */ sw     $t9, 0x18($sp)
/* 109C */ lw     $t9, GOT_texSetup($gp)
/* 10A0 */ lui    $a3, 0x8000
/* 10A4 */ ori    $a3, $a3, 0x4
/* 10A8 */ or     $a0, $s0, $zero
/* 10AC */ lw     $a1, 0x3C($sp)
/* 10B0 */ or     $a2, $zero, $zero
/* 10B4 */ sw     $zero, 0x10($sp)
/* 10B8 */ jalr   $t9
/* 10BC */ sw     $zero, 0x14($sp)
/* 10C0 */ lw     $gp, 0x28($sp)
/* 10C4 */ lw     $a3, 0x48($sp)
/* 10C8 */ lw     $v1, 0x0($s0)
/* 10CC */ andi   $t1, $a3, 0xFF
/* 10D0 */ sll    $t2, $t1, 12
/* 10D4 */ lui    $at, 0x100
/* 10D8 */ andi   $t4, $a3, 0x7F
/* 10DC */ sll    $t5, $t4, 1
/* 10E0 */ or     $t3, $t2, $at
/* 10E4 */ addiu  $t0, $v1, 0x8
/* 10E8 */ sw     $t0, 0x0($s0)
/* 10EC */ or     $t6, $t3, $t5
/* 10F0 */ sw     $t6, 0x0($v1)
/* 10F4 */ lw     $t7, 0x44($sp)
/* 10F8 */ lui    $at, 0x8000
/* 10FC */ addu   $t8, $t7, $at
/* 1100 */ sw     $t8, 0x4($v1)
/* 1104 */ lw     $t9, GOT_dlTriangles($gp)
/* 1108 */ or     $a0, $s0, $zero
/* 110C */ lw     $a1, 0x4C($sp)
/* 1110 */ jalr   $t9
/* 1114 */ lw     $a2, 0x50($sp)
/* 1118 */ lw     $gp, 0x28($sp)
/* 111C */ lw     $ra, 0x2C($sp)
/* 1120 */ lw     $s0, 0x24($sp)
/* 1124 */ addiu  $sp, $sp, 0x30
/* 1128 */ jr     $ra
/* 112C */ nop

dll_rodata
ro_0:
    .asciz " dx %f dy %f \n"
    .balign 4
    .asciz " y %f \n"
    .balign 4
    .asciz " dx %f dy %f \n"
    .balign 4
    .asciz " Amount %i "
    .balign 4
    .asciz "r %i "
    .balign 4
    .asciz "->i %i "
    .balign 4
    .word 0x6E660000
    .word 0x64000000
ro_4C:
    .word 0x3E4CCCCD  # 0.2f
ro_50:
    .word 0x3F99999A  # 1.2f
ro_54:
    .word 0x3DCCCCCD  # 0.1f
ro_58:
    .word 0x3E4CCCCD  # 0.2f
ro_5C:
    .word 0x399D4952  # 0.0003f
ro_60:
    .word 0x3A83126F  # 0.001f
ro_64:
    .word 0x3E83126E  # 0.256f
ro_68:
    .word 0x3A6BEDFA  # 0.0009f
    .word 0x00000000

dll_data
data_0:
    .word 0x4604D533
    .word 0xC4A6C000  # -1334f
    .word 0x467E6D33
data_C:
    .word 0x45700000  # 3840f
    .word 0x45700000  # 3840f
    .word 0x00000000
data_18:
    .word 0x40000102  # 2.00006f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40020300  # 2.03143f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_38:
    .word 0x40000102  # 2.00006f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40020304  # 2.03143f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_58:
    .word 0xFEC0FEC0
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0xFEC00140
    .word 0x00000000
    .word 0x00000400
    .word 0xFFFFFFFF
    .word 0x01400140
    .word 0x00000000
    .word 0x04000400
    .word 0xFFFFFFFF
    .word 0x0140FEC0
    .word 0x00000000
    .word 0x04000000
    .word 0xFFFFFFFF
data_98:
    .word 0xFFE0FFE0
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0xFC4003C0
    .word 0x00000000
    .word 0x00000420
    .word 0xFFFFFFFF
    .word 0x002003C0
    .word 0x00000000
    .word 0x02000420
    .word 0xFFFFFFFF
    .word 0x03C003C0
    .word 0x00000000
    .word 0x04200420
    .word 0xFFFFFFFF
    .word 0xFFE0FFE0
    .word 0x00000000
    .word 0x04200000
    .word 0xFFFFFFFF
data_E8:
    .word 0x00000169
    .word 0xFFFFFFFF
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
data_FC:
    .word data_38
    .word 0x00000002
data_104:
    .word data_98
    .word 0x00000005
    .word 0x00000087
    .word 0x00000180
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_120:
    .word data_18
    .word 0x00000002
data_128:
    .word data_58
    .word 0x00000004
    .word 0x00000074
    .word 0x00000080
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_144:
    .word data_18
    .word 0x00000002
data_14C:
    .word data_58
    .word 0x00000004
data_154:
    .word 0x00000000
    .word 0x00000000
    .word 0x0000030D
    .word 0x00000001
    .word 0x000002FD
    .word 0x00000002
data_16C:
    .word 0x3F333333  # 0.7f
data_170:
    .word 0x00000000  # 0f
data_174:
    .word 0x41500000  # 13f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x8
