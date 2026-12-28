# DLL 13 (id 0xD): expgfx (particles: "expgfx.c")
# text 0x5400, rodata 0x1A0, data 0xF0, bss 0x3F0
.include "dll.inc"

dll_header 11, 1, 1
dll_ctor   expgfx_ctor
dll_dtor   expgfx_dtor
dll_export expgfxReset  # 0
dll_export expgfxAdd  # 1
dll_export expgfxUpdateAll  # 2
dll_export expgfxClear  # 3
dll_export expgfxFreeObject  # 4
dll_export expgfxFreeObjectExport5  # 5
dll_export expgfxDraw  # 6
dll_export expgfxEmptyExport7  # 7
dll_export expgfxEmptyExport8  # 8
dll_export expgfxFreeObjectExport9  # 9
dll_export expgfxObjectOrder  # 10
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import mmFree, 0x18
got_import texFreeTexture, 0x1C
got_import osGetCount, 0x20
got_import objGetPlayer, 0x24
got_import envFxOffFlag, 0x28
got_import D_8008C504, 0x2C
got_import gDLL_partfx, 0x30
got_func   expgfxFreeObject, 0x34
got_import lightGetAmbient, 0x38
got_import camGetView, 0x3C
got_import dlClearGeometryFlags, 0x40
got_import dlSetEnvColour, 0x44
got_import D_8008C958, 0x48
got_import vec3fRotate, 0x4C
got_import carrierSlotToWorld, 0x50
got_import mathRnd, 0x54
got_import D_80092A70, 0x58
got_import D_80092A74, 0x5C
got_import camPushTransform, 0x60
got_import dlSetPrimColour, 0x64
got_import dlSetGeometryMode, 0x68
got_import texSetup, 0x6C
got_import dlSetCombine, 0x70
got_import dlSetOtherMode, 0x74
got_import dlTriangles, 0x78
got_import lightSetPrimColour, 0x7C
got_import objGetSidekick, 0x80
got_import sqrtf, 0x84
got_import D_8008C950, 0x88
got_import texLoad, 0x8C
dll_gp_relocs
    .word expgfx_ctor
    .word expgfx_dtor
    .word expgfxReset
    .word expgfxAdd
    .word expgfxUpdateAll
    .word expgfxClear
    .word expgfxFreeObject
    .word expgfxFreeObjectExport5
    .word expgfxDraw
    .word expgfxFreeObjectExport9
    .word expgfxObjectOrder
    .word expgfxFindSource
    .word expgfxFreeSource
    .word expgfxUpdate
    .word expgfxMoveFirst
    .word expgfxAllocSlot
    .word expgfxFreeAll
    .word expgfxFree
    .word expgfxFindTexture
    .word expgfxAgeTextures
dll_data_relocs
dll_got_end

dll_text

glabel expgfx_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x28
/* 0010 */ sw     $ra, 0x24($sp)
/* 0014 */ sw     $gp, 0x20($sp)
/* 0018 */ sw     $s1, 0x1C($sp)
/* 001C */ sw     $s0, 0x18($sp)
/* 0020 */ sw     $a0, 0x28($sp)
/* 0024 */ lw     $v1, GOT_bss($gp)
/* 0028 */ lw     $a0, GOT_bss($gp)
/* 002C */ lw     $v0, GOT_data($gp)
/* 0030 */ lw     $a2, GOT_data($gp)
/* 0034 */ addiu  $a1, $zero, -0x1
/* 0038 */ addiu  $v1, $v1, %lo(bss_78)
/* 003C */ addiu  $a0, $a0, %lo(bss_F0)
/* 0040 */ addiu  $v0, $v0, %lo(data_0)
/* 0044 */ addiu  $a2, $a2, %lo(data_3C)
.L48:
/* 0048 */ addiu  $v0, $v0, 0x2
/* 004C */ sltu   $at, $v0, $a2
/* 0050 */ addiu  $v1, $v1, 0x4
/* 0054 */ addiu  $a0, $a0, 0x1
/* 0058 */ sw     $zero, -0x4($v1)
/* 005C */ sb     $zero, -0x1($a0)
/* 0060 */ bnez   $at, .L48
/* 0064 */ sh     $a1, -0x2($v0)
/* 0068 */ lw     $s0, GOT_bss($gp)
/* 006C */ lw     $s1, GOT_bss($gp)
/* 0070 */ addiu  $s0, $s0, %lo(bss_0)
/* 0074 */ addiu  $s1, $s1, %lo(bss_78)
.L78:
/* 0078 */ lw     $t9, GOT_mmAlloc($gp)
/* 007C */ addiu  $a0, $zero, 0x10E0
/* 0080 */ addiu  $a1, $zero, 0x14
/* 0084 */ jalr   $t9
/* 0088 */ or     $a2, $zero, $zero
/* 008C */ lw     $gp, 0x20($sp)
/* 0090 */ sw     $v0, 0x0($s0)
/* 0094 */ or     $a0, $v0, $zero
/* 0098 */ lw     $t9, GOT_bzero($gp)
/* 009C */ addiu  $a1, $zero, 0x10E0
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ addiu  $s0, $s0, 0x4
/* 00AC */ bne    $s0, $s1, .L78
/* 00B0 */ lw     $gp, 0x20($sp)
/* 00B4 */ lw     $t9, GOT_bzero($gp)
/* 00B8 */ lw     $a0, GOT_bss($gp)
/* 00BC */ addiu  $a1, $zero, 0x1E0
/* 00C0 */ jalr   $t9
/* 00C4 */ addiu  $a0, $a0, %lo(bss_190)
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ lw     $ra, 0x24($sp)
/* 00D0 */ lw     $s0, 0x18($sp)
/* 00D4 */ lw     $s1, 0x1C($sp)
/* 00D8 */ jr     $ra
/* 00DC */ addiu  $sp, $sp, 0x28

glabel expgfx_dtor
/* 00E0 */ lui    $gp, 0x0
/* 00E4 */ ori    $gp, $gp, 0x0
/* 00E8 */ nop
/* 00EC */ addiu  $sp, $sp, -0x28
/* 00F0 */ sw     $ra, 0x24($sp)
/* 00F4 */ sw     $gp, 0x20($sp)
/* 00F8 */ sw     $s1, 0x1C($sp)
/* 00FC */ sw     $s0, 0x18($sp)
/* 0100 */ sw     $a0, 0x28($sp)
/* 0104 */ lw     $t9, GOT_text($gp)
/* 0108 */ addiu  $t9, $t9, %lo(expgfxFreeAll)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ lw     $s0, GOT_bss($gp)
/* 011C */ lw     $s1, GOT_bss($gp)
/* 0120 */ addiu  $s0, $s0, %lo(bss_0)
/* 0124 */ addiu  $s1, $s1, %lo(bss_78)
.L128:
/* 0128 */ lw     $t9, GOT_mmFree($gp)
/* 012C */ lw     $a0, 0x0($s0)
/* 0130 */ jalr   $t9
/* 0134 */ nop
/* 0138 */ addiu  $s0, $s0, 0x4
/* 013C */ bne    $s0, $s1, .L128
/* 0140 */ lw     $gp, 0x20($sp)
/* 0144 */ lw     $ra, 0x24($sp)
/* 0148 */ lw     $s0, 0x18($sp)
/* 014C */ lw     $s1, 0x1C($sp)
/* 0150 */ jr     $ra
/* 0154 */ addiu  $sp, $sp, 0x28

# Clears the 30 particle groups and the texture list.
# export 0
glabel expgfxReset
/* 0158 */ lui    $gp, 0x0
/* 015C */ ori    $gp, $gp, 0x0
/* 0160 */ nop
/* 0164 */ addiu  $sp, $sp, -0x28
/* 0168 */ sw     $ra, 0x24($sp)
/* 016C */ sw     $gp, 0x20($sp)
/* 0170 */ sw     $s1, 0x1C($sp)
/* 0174 */ sw     $s0, 0x18($sp)
/* 0178 */ lw     $t9, GOT_text($gp)
/* 017C */ addiu  $t9, $t9, %lo(expgfxFreeAll)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x20($sp)
/* 018C */ addiu  $a1, $zero, -0x1
/* 0190 */ lw     $v1, GOT_bss($gp)
/* 0194 */ lw     $a0, GOT_bss($gp)
/* 0198 */ lw     $v0, GOT_data($gp)
/* 019C */ lw     $a2, GOT_data($gp)
/* 01A0 */ addiu  $v1, $v1, %lo(bss_78)
/* 01A4 */ addiu  $a0, $a0, %lo(bss_F0)
/* 01A8 */ addiu  $v0, $v0, %lo(data_0)
/* 01AC */ addiu  $a2, $a2, %lo(data_3C)
.L1B0:
/* 01B0 */ addiu  $v0, $v0, 0x2
/* 01B4 */ sltu   $at, $v0, $a2
/* 01B8 */ addiu  $v1, $v1, 0x4
/* 01BC */ addiu  $a0, $a0, 0x1
/* 01C0 */ sw     $zero, -0x4($v1)
/* 01C4 */ sb     $zero, -0x1($a0)
/* 01C8 */ bnez   $at, .L1B0
/* 01CC */ sh     $a1, -0x2($v0)
/* 01D0 */ lw     $s0, GOT_bss($gp)
/* 01D4 */ lw     $s1, GOT_bss($gp)
/* 01D8 */ addiu  $s0, $s0, %lo(bss_370)
/* 01DC */ addiu  $s1, $s1, 0x3F0
.L1E0:
/* 01E0 */ lw     $a0, 0x0($s0)
/* 01E4 */ beql   $a0, $zero, .L200
/* 01E8 */ addiu  $s0, $s0, 0x10
/* 01EC */ lw     $t9, GOT_texFreeTexture($gp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x20($sp)
/* 01FC */ addiu  $s0, $s0, 0x10
.L200:
/* 0200 */ sw     $zero, -0x10($s0)
/* 0204 */ sw     $zero, -0x8($s0)
/* 0208 */ sw     $zero, -0xC($s0)
/* 020C */ bne    $s0, $s1, .L1E0
/* 0210 */ sw     $zero, -0x4($s0)
/* 0214 */ lw     $ra, 0x24($sp)
/* 0218 */ lw     $s0, 0x18($sp)
/* 021C */ lw     $s1, 0x1C($sp)
/* 0220 */ jr     $ra
/* 0224 */ addiu  $sp, $sp, 0x28

# Adds one particle from a settings record.
# export 1
glabel expgfxAdd
/* 0228 */ lui    $gp, 0x0
/* 022C */ ori    $gp, $gp, 0x0
/* 0230 */ nop
/* 0234 */ addiu  $sp, $sp, -0x80
/* 0238 */ sw     $s0, 0x1C($sp)
/* 023C */ or     $s0, $a0, $zero
/* 0240 */ sw     $ra, 0x24($sp)
/* 0244 */ sw     $gp, 0x20($sp)
/* 0248 */ sw     $a1, 0x84($sp)
/* 024C */ lw     $t9, GOT_osGetCount($gp)
/* 0250 */ sh     $zero, 0x74($sp)
/* 0254 */ sh     $zero, 0x5E($sp)
/* 0258 */ sh     $zero, 0x5A($sp)
/* 025C */ jalr   $t9
/* 0260 */ sh     $zero, 0x76($sp)
/* 0264 */ lw     $gp, 0x20($sp)
/* 0268 */ sw     $v0, 0x54($sp)
/* 026C */ lw     $t6, 0x0($s0)
/* 0270 */ lw     $t9, GOT_text($gp)
/* 0274 */ lbu    $a2, 0x5E($s0)
/* 0278 */ addiu  $a0, $sp, 0x76
/* 027C */ addiu  $t9, $t9, %lo(expgfxAllocSlot)
/* 0280 */ addiu  $a1, $sp, 0x74
/* 0284 */ lw     $a3, 0x84($sp)
/* 0288 */ jalr   $t9
/* 028C */ sw     $t6, 0x10($sp)
/* 0290 */ addiu  $at, $zero, -0x1
/* 0294 */ bne    $v0, $at, .L2A4
/* 0298 */ lw     $gp, 0x20($sp)
/* 029C */ b      .LC04
/* 02A0 */ addiu  $v0, $zero, -0x1
.L2A4:
/* 02A4 */ lh     $t7, 0x76($sp)
/* 02A8 */ slti   $at, $t7, 0x1E
/* 02AC */ beql   $at, $zero, .L2D0
/* 02B0 */ lh     $t2, 0x76($sp)
/* 02B4 */ lw     $t0, GOT_bss($gp)
/* 02B8 */ lw     $t8, 0x0($s0)
/* 02BC */ sll    $t9, $t7, 2
/* 02C0 */ addiu  $t0, $t0, %lo(bss_118)
/* 02C4 */ addu   $t1, $t9, $t0
/* 02C8 */ sw     $t8, 0x0($t1)
/* 02CC */ lh     $t2, 0x76($sp)
.L2D0:
/* 02D0 */ slti   $at, $t2, 0x1E
/* 02D4 */ beqz   $at, .L30C
/* 02D8 */ sll    $a0, $t2, 2
/* 02DC */ lw     $t3, 0x44($s0)
/* 02E0 */ sll    $t4, $t3, 13
/* 02E4 */ bgez   $t4, .L30C
/* 02E8 */ nop
/* 02EC */ lw     $v0, GOT_bss($gp)
/* 02F0 */ addiu  $t6, $zero, 0x1
/* 02F4 */ sllv   $t7, $t6, $t2
/* 02F8 */ addiu  $v0, $v0, %lo(bss_110)
/* 02FC */ lw     $t5, 0x0($v0)
/* 0300 */ or     $t9, $t5, $t7
/* 0304 */ b      .L330
/* 0308 */ sw     $t9, 0x0($v0)
.L30C:
/* 030C */ lw     $v0, GOT_bss($gp)
/* 0310 */ lh     $a3, 0x76($sp)
/* 0314 */ addiu  $t8, $zero, 0x1
/* 0318 */ addiu  $v0, $v0, %lo(bss_110)
/* 031C */ lw     $t0, 0x0($v0)
/* 0320 */ sllv   $t1, $t8, $a3
/* 0324 */ not    $t3, $t1
/* 0328 */ and    $t4, $t0, $t3
/* 032C */ sw     $t4, 0x0($v0)
.L330:
/* 0330 */ lw     $v1, GOT_data($gp)
/* 0334 */ lw     $t2, GOT_bss($gp)
/* 0338 */ lh     $t5, 0x74($sp)
/* 033C */ addiu  $v1, $v1, %lo(data_5C)
/* 0340 */ lh     $t9, 0x0($v1)
/* 0344 */ addiu  $t2, $t2, %lo(bss_0)
/* 0348 */ addu   $t6, $a0, $t2
/* 034C */ lw     $a3, 0x0($t6)
/* 0350 */ addiu  $t8, $t9, 0x1
/* 0354 */ sh     $t8, 0x0($v1)
/* 0358 */ lh     $v0, 0x0($v1)
/* 035C */ sll    $t7, $t5, 3
/* 0360 */ addu   $t7, $t7, $t5
/* 0364 */ sll    $t7, $t7, 4
/* 0368 */ slti   $at, $v0, 0x7531
/* 036C */ bnez   $at, .L37C
/* 0370 */ addu   $a3, $a3, $t7
/* 0374 */ sh     $zero, 0x0($v1)
/* 0378 */ lh     $v0, 0x0($v1)
.L37C:
/* 037C */ sh     $v0, 0x26($a3)
/* 0380 */ lw     $t1, 0x44($s0)
/* 0384 */ lbu    $t3, 0x8B($a3)
/* 0388 */ lw     $t9, GOT_text($gp)
/* 038C */ sw     $t1, 0x7C($a3)
/* 0390 */ lw     $t0, 0x48($s0)
/* 0394 */ andi   $t4, $t3, 0xFFF3
/* 0398 */ sb     $t4, 0x8B($a3)
/* 039C */ sw     $t0, 0x80($a3)
/* 03A0 */ lh     $a0, 0x42($s0)
/* 03A4 */ addiu  $t9, $t9, %lo(expgfxFindTexture)
/* 03A8 */ jalr   $t9
/* 03AC */ sw     $a3, 0x7C($sp)
/* 03B0 */ lw     $gp, 0x20($sp)
/* 03B4 */ lw     $a3, 0x7C($sp)
/* 03B8 */ bgez   $v0, .L3E4
/* 03BC */ sw     $v0, 0x50($sp)
/* 03C0 */ lw     $t9, GOT_text($gp)
/* 03C4 */ lh     $a0, 0x76($sp)
/* 03C8 */ lh     $a1, 0x74($sp)
/* 03CC */ addiu  $t9, $t9, %lo(expgfxFree)
/* 03D0 */ jalr   $t9
/* 03D4 */ addiu  $a2, $zero, 0x1
/* 03D8 */ lw     $gp, 0x20($sp)
/* 03DC */ b      .LC04
/* 03E0 */ addiu  $v0, $zero, -0x1
.L3E4:
/* 03E4 */ lw     $t6, GOT_bss($gp)
/* 03E8 */ sll    $t2, $v0, 4
/* 03EC */ addiu  $t6, $t6, %lo(bss_370)
/* 03F0 */ addu   $t5, $t2, $t6
/* 03F4 */ lw     $a0, 0x0($t5)
/* 03F8 */ beql   $a0, $zero, .L418
/* 03FC */ lw     $a1, 0x0($s0)
/* 0400 */ lbu    $t7, 0x5($a0)
/* 0404 */ addiu  $t9, $t7, 0x1
/* 0408 */ sb     $t9, 0x5($a0)
/* 040C */ lbu    $t8, 0x61($s0)
/* 0410 */ sh     $t8, 0xE($a0)
/* 0414 */ lw     $a1, 0x0($s0)
.L418:
/* 0418 */ lw     $v0, 0x7C($a3)
/* 041C */ or     $a2, $zero, $zero
/* 0420 */ bnez   $a1, .L464
/* 0424 */ sll    $t4, $v0, 10
/* 0428 */ lwc1   $f4, 0x18($s0)
/* 042C */ swc1   $f4, 0x4C($a3)
/* 0430 */ lwc1   $f6, 0x1C($s0)
/* 0434 */ swc1   $f6, 0x50($a3)
/* 0438 */ lwc1   $f8, 0x20($s0)
/* 043C */ swc1   $f8, 0x54($a3)
/* 0440 */ lwc1   $f10, 0x14($s0)
/* 0444 */ swc1   $f10, 0x48($a3)
/* 0448 */ lh     $t1, 0x10($s0)
/* 044C */ sh     $t1, 0x44($a3)
/* 0450 */ lh     $t0, 0xE($s0)
/* 0454 */ sh     $t0, 0x42($a3)
/* 0458 */ lh     $t3, 0xC($s0)
/* 045C */ b      .L4F8
/* 0460 */ sh     $t3, 0x40($a3)
.L464:
/* 0464 */ bgez   $t4, .L4F8
/* 0468 */ nop
/* 046C */ lwc1   $f18, 0x18($a1)
/* 0470 */ andi   $t7, $v0, 0x2
/* 0474 */ andi   $t9, $v0, 0x4
/* 0478 */ swc1   $f18, 0x4C($a3)
/* 047C */ lwc1   $f4, 0x1C($a1)
/* 0480 */ swc1   $f4, 0x50($a3)
/* 0484 */ lwc1   $f6, 0x20($a1)
/* 0488 */ swc1   $f6, 0x54($a3)
/* 048C */ lwc1   $f8, 0x8($a1)
/* 0490 */ swc1   $f8, 0x48($a3)
/* 0494 */ lh     $t2, 0x4($a1)
/* 0498 */ sh     $t2, 0x44($a3)
/* 049C */ lh     $t6, 0x2($a1)
/* 04A0 */ sh     $t6, 0x42($a3)
/* 04A4 */ lh     $t5, 0x0($a1)
/* 04A8 */ bnez   $t7, .L4B8
/* 04AC */ sh     $t5, 0x40($a3)
/* 04B0 */ beqz   $t9, .L4E8
/* 04B4 */ nop
.L4B8:
/* 04B8 */ lwc1   $f10, 0x24($s0)
/* 04BC */ lwc1   $f18, 0x24($a1)
/* 04C0 */ lwc1   $f6, 0x28($s0)
/* 04C4 */ add.s  $f4, $f10, $f18
/* 04C8 */ lwc1   $f18, 0x2C($s0)
/* 04CC */ swc1   $f4, 0x24($s0)
/* 04D0 */ lwc1   $f8, 0x28($a1)
/* 04D4 */ add.s  $f10, $f6, $f8
/* 04D8 */ swc1   $f10, 0x28($s0)
/* 04DC */ lwc1   $f4, 0x2C($a1)
/* 04E0 */ add.s  $f6, $f18, $f4
/* 04E4 */ swc1   $f6, 0x2C($s0)
.L4E8:
/* 04E8 */ beql   $a1, $zero, .L4F8
/* 04EC */ or     $a1, $zero, $zero
/* 04F0 */ lw     $a2, 0x30($a1)
/* 04F4 */ or     $a1, $zero, $zero
.L4F8:
/* 04F8 */ lw     $t9, GOT_text($gp)
/* 04FC */ sw     $a1, 0x60($sp)
/* 0500 */ sw     $a3, 0x7C($sp)
/* 0504 */ addiu  $t9, $t9, %lo(expgfxFindSource)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ addiu  $at, $zero, -0x1
/* 0514 */ lw     $gp, 0x20($sp)
/* 0518 */ lw     $a1, 0x60($sp)
/* 051C */ bne    $v0, $at, .L52C
/* 0520 */ lw     $a3, 0x7C($sp)
/* 0524 */ b      .LC04
/* 0528 */ addiu  $v0, $zero, -0x1
.L52C:
/* 052C */ lbu    $t2, 0x8A($a3)
/* 0530 */ sll    $t4, $v0, 1
/* 0534 */ lw     $at, GOT_ro($gp)
/* 0538 */ andi   $t6, $t2, 0xFF01
/* 053C */ or     $t5, $t4, $t6
/* 0540 */ sb     $t5, 0x8A($a3)
/* 0544 */ lwc1   $f0, 0x30($s0)
/* 0548 */ lw     $t0, 0x7C($a3)
/* 054C */ swc1   $f0, 0x64($a3)
/* 0550 */ swc1   $f0, 0x58($a3)
/* 0554 */ lwc1   $f0, 0x34($s0)
/* 0558 */ sll    $t3, $t0, 11
/* 055C */ swc1   $f0, 0x68($a3)
/* 0560 */ swc1   $f0, 0x5C($a3)
/* 0564 */ lwc1   $f0, 0x38($s0)
/* 0568 */ swc1   $f0, 0x6C($a3)
/* 056C */ swc1   $f0, 0x60($a3)
/* 0570 */ lwc1   $f8, 0x24($s0)
/* 0574 */ swc1   $f8, 0x70($a3)
/* 0578 */ lwc1   $f10, 0x28($s0)
/* 057C */ swc1   $f10, 0x74($a3)
/* 0580 */ lwc1   $f18, 0x2C($s0)
/* 0584 */ swc1   $f18, 0x78($a3)
/* 0588 */ lbu    $t7, 0x60($s0)
/* 058C */ sb     $t7, 0xF($a3)
/* 0590 */ lw     $t9, 0x4($s0)
/* 0594 */ sh     $t9, 0x36($a3)
/* 0598 */ lw     $t8, 0x8($s0)
/* 059C */ sh     $t8, 0x6($a3)
/* 05A0 */ lw     $t1, 0x8($s0)
/* 05A4 */ addiu  $t8, $zero, 0x1
/* 05A8 */ sh     $t1, 0x16($a3)
/* 05AC */ lwc1   $f2, 0x3C($s0)
/* 05B0 */ lwc1   $f4, %lo(ro_124)($at)
/* 05B4 */ mul.s  $f0, $f2, $f4
/* 05B8 */ bgezl  $t3, .L6EC
/* 05BC */ cfc1   $t9, $31
/* 05C0 */ lh     $t2, 0x16($a3)
/* 05C4 */ addiu  $t6, $zero, 0x1
/* 05C8 */ sh     $zero, 0x84($a3)
/* 05CC */ mtc1   $t2, $f6
/* 05D0 */ lui    $at, 0x4F00
/* 05D4 */ cvt.s.w $f8, $f6
/* 05D8 */ div.s  $f10, $f0, $f8
/* 05DC */ cfc1   $t4, $31
/* 05E0 */ ctc1   $t6, $31
/* 05E4 */ nop
/* 05E8 */ cvt.w.s $f18, $f10
/* 05EC */ cfc1   $t6, $31
/* 05F0 */ nop
/* 05F4 */ andi   $t6, $t6, 0x78
/* 05F8 */ beql   $t6, $zero, .L648
/* 05FC */ mfc1   $t6, $f18
/* 0600 */ mtc1   $at, $f18
/* 0604 */ addiu  $t6, $zero, 0x1
/* 0608 */ sub.s  $f18, $f10, $f18
/* 060C */ ctc1   $t6, $31
/* 0610 */ nop
/* 0614 */ cvt.w.s $f18, $f18
/* 0618 */ cfc1   $t6, $31
/* 061C */ nop
/* 0620 */ andi   $t6, $t6, 0x78
/* 0624 */ bnez   $t6, .L63C
/* 0628 */ nop
/* 062C */ mfc1   $t6, $f18
/* 0630 */ lui    $at, 0x8000
/* 0634 */ b      .L654
/* 0638 */ or     $t6, $t6, $at
.L63C:
/* 063C */ b      .L654
/* 0640 */ addiu  $t6, $zero, -0x1
/* 0644 */ mfc1   $t6, $f18
.L648:
/* 0648 */ nop
/* 064C */ bltz   $t6, .L63C
/* 0650 */ nop
.L654:
/* 0654 */ ctc1   $t4, $31
/* 0658 */ addiu  $t7, $zero, 0x1
/* 065C */ sh     $t6, 0x88($a3)
/* 0660 */ lui    $at, 0x4F00
/* 0664 */ cfc1   $t5, $31
/* 0668 */ ctc1   $t7, $31
/* 066C */ nop
/* 0670 */ cvt.w.s $f4, $f0
/* 0674 */ cfc1   $t7, $31
/* 0678 */ nop
/* 067C */ andi   $t7, $t7, 0x78
/* 0680 */ beql   $t7, $zero, .L6D0
/* 0684 */ mfc1   $t7, $f4
/* 0688 */ mtc1   $at, $f4
/* 068C */ addiu  $t7, $zero, 0x1
/* 0690 */ sub.s  $f4, $f0, $f4
/* 0694 */ ctc1   $t7, $31
/* 0698 */ nop
/* 069C */ cvt.w.s $f4, $f4
/* 06A0 */ cfc1   $t7, $31
/* 06A4 */ nop
/* 06A8 */ andi   $t7, $t7, 0x78
/* 06AC */ bnez   $t7, .L6C4
/* 06B0 */ nop
/* 06B4 */ mfc1   $t7, $f4
/* 06B8 */ lui    $at, 0x8000
/* 06BC */ b      .L6DC
/* 06C0 */ or     $t7, $t7, $at
.L6C4:
/* 06C4 */ b      .L6DC
/* 06C8 */ addiu  $t7, $zero, -0x1
/* 06CC */ mfc1   $t7, $f4
.L6D0:
/* 06D0 */ nop
/* 06D4 */ bltz   $t7, .L6C4
/* 06D8 */ nop
.L6DC:
/* 06DC */ ctc1   $t5, $31
/* 06E0 */ b      .L770
/* 06E4 */ sh     $t7, 0x86($a3)
/* 06E8 */ cfc1   $t9, $31
.L6EC:
/* 06EC */ ctc1   $t8, $31
/* 06F0 */ lui    $at, 0x4F00
/* 06F4 */ cvt.w.s $f6, $f0
/* 06F8 */ cfc1   $t8, $31
/* 06FC */ nop
/* 0700 */ andi   $t8, $t8, 0x78
/* 0704 */ beql   $t8, $zero, .L754
/* 0708 */ mfc1   $t8, $f6
/* 070C */ mtc1   $at, $f6
/* 0710 */ addiu  $t8, $zero, 0x1
/* 0714 */ sub.s  $f6, $f0, $f6
/* 0718 */ ctc1   $t8, $31
/* 071C */ nop
/* 0720 */ cvt.w.s $f6, $f6
/* 0724 */ cfc1   $t8, $31
/* 0728 */ nop
/* 072C */ andi   $t8, $t8, 0x78
/* 0730 */ bnez   $t8, .L748
/* 0734 */ nop
/* 0738 */ mfc1   $t8, $f6
/* 073C */ lui    $at, 0x8000
/* 0740 */ b      .L760
/* 0744 */ or     $t8, $t8, $at
.L748:
/* 0748 */ b      .L760
/* 074C */ addiu  $t8, $zero, -0x1
/* 0750 */ mfc1   $t8, $f6
.L754:
/* 0754 */ nop
/* 0758 */ bltz   $t8, .L748
/* 075C */ nop
.L760:
/* 0760 */ ctc1   $t9, $31
/* 0764 */ sh     $t8, 0x84($a3)
/* 0768 */ sh     $t8, 0x86($a3)
/* 076C */ sh     $zero, 0x88($a3)
.L770:
/* 0770 */ lw     $v0, 0x7C($a3)
/* 0774 */ sll    $t0, $v0, 14
/* 0778 */ bltz   $t0, .L788
/* 077C */ sll    $t3, $v0, 5
/* 0780 */ bgez   $t3, .L7C0
/* 0784 */ nop
.L788:
/* 0788 */ lwc1   $f8, 0x18($s0)
/* 078C */ swc1   $f8, 0x4C($a3)
/* 0790 */ lwc1   $f10, 0x1C($s0)
/* 0794 */ swc1   $f10, 0x50($a3)
/* 0798 */ lwc1   $f18, 0x20($s0)
/* 079C */ swc1   $f18, 0x54($a3)
/* 07A0 */ lwc1   $f4, 0x14($s0)
/* 07A4 */ swc1   $f4, 0x48($a3)
/* 07A8 */ lh     $t2, 0x10($s0)
/* 07AC */ sh     $t2, 0x44($a3)
/* 07B0 */ lh     $t4, 0xE($s0)
/* 07B4 */ sh     $t4, 0x42($a3)
/* 07B8 */ lh     $t6, 0xC($s0)
/* 07BC */ sh     $t6, 0x40($a3)
.L7C0:
/* 07C0 */ lw     $t5, GOT_data($gp)
/* 07C4 */ lbu    $t8, 0x8B($a3)
/* 07C8 */ lw     $v0, 0x80($a3)
/* 07CC */ lbu    $t7, %lo(data_60)($t5)
/* 07D0 */ andi   $t1, $t8, 0xFFFE
/* 07D4 */ andi   $t3, $v0, 0x8
/* 07D8 */ andi   $t9, $t7, 0x1
/* 07DC */ or     $t0, $t9, $t1
/* 07E0 */ beqz   $t3, .L868
/* 07E4 */ sb     $t0, 0x8B($a3)
/* 07E8 */ lh     $t4, 0x6($a3)
/* 07EC */ lui    $at, 0xBF80
/* 07F0 */ mtc1   $at, $f16
/* 07F4 */ mtc1   $t4, $f6
/* 07F8 */ lui    $at, 0x3FC0
/* 07FC */ mtc1   $at, $f10
/* 0800 */ cvt.s.w $f8, $f6
/* 0804 */ lwc1   $f2, 0x70($a3)
/* 0808 */ lwc1   $f12, 0x74($a3)
/* 080C */ lwc1   $f18, 0x58($a3)
/* 0810 */ lwc1   $f14, 0x78($a3)
/* 0814 */ xori   $t2, $v0, 0x8
/* 0818 */ mul.s  $f0, $f8, $f10
/* 081C */ lwc1   $f8, 0x5C($a3)
/* 0820 */ sw     $t2, 0x80($a3)
/* 0824 */ or     $v0, $t2, $zero
/* 0828 */ mul.s  $f4, $f2, $f0
/* 082C */ add.s  $f6, $f18, $f4
/* 0830 */ mul.s  $f10, $f12, $f0
/* 0834 */ lwc1   $f4, 0x60($a3)
/* 0838 */ swc1   $f6, 0x58($a3)
/* 083C */ mul.s  $f6, $f14, $f0
/* 0840 */ add.s  $f18, $f8, $f10
/* 0844 */ mul.s  $f10, $f2, $f16
/* 0848 */ add.s  $f8, $f4, $f6
/* 084C */ swc1   $f18, 0x5C($a3)
/* 0850 */ mul.s  $f18, $f12, $f16
/* 0854 */ swc1   $f8, 0x60($a3)
/* 0858 */ mul.s  $f4, $f14, $f16
/* 085C */ swc1   $f10, 0x70($a3)
/* 0860 */ swc1   $f18, 0x74($a3)
/* 0864 */ swc1   $f4, 0x78($a3)
.L868:
/* 0868 */ andi   $t6, $v0, 0x10
/* 086C */ beql   $t6, $zero, .LAB4
/* 0870 */ lw     $t4, 0x50($sp)
/* 0874 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0878 */ sw     $a1, 0x60($sp)
/* 087C */ sw     $a3, 0x7C($sp)
/* 0880 */ jalr   $t9
/* 0884 */ nop
/* 0888 */ lw     $a3, 0x7C($sp)
/* 088C */ lw     $gp, 0x20($sp)
/* 0890 */ lw     $a1, 0x60($sp)
/* 0894 */ lw     $t5, 0x80($a3)
/* 0898 */ lw     $t8, 0x7C($a3)
/* 089C */ xori   $t7, $t5, 0x10
/* 08A0 */ andi   $t9, $t8, 0x1
/* 08A4 */ beqz   $t9, .L99C
/* 08A8 */ sw     $t7, 0x80($a3)
/* 08AC */ lwc1   $f6, 0x18($v0)
/* 08B0 */ lwc1   $f8, 0x64($a3)
/* 08B4 */ lui    $at, 0x4561
/* 08B8 */ sub.s  $f10, $f6, $f8
/* 08BC */ swc1   $f10, 0x44($sp)
/* 08C0 */ lwc1   $f4, 0x6C($a3)
/* 08C4 */ lwc1   $f18, 0x20($v0)
/* 08C8 */ sub.s  $f6, $f18, $f4
/* 08CC */ lwc1   $f18, 0x44($sp)
/* 08D0 */ swc1   $f6, 0x4C($sp)
/* 08D4 */ lwc1   $f8, 0x4C($sp)
/* 08D8 */ mtc1   $at, $f6
/* 08DC */ mul.s  $f10, $f8, $f8
/* 08E0 */ nop
/* 08E4 */ mul.s  $f4, $f18, $f18
/* 08E8 */ add.s  $f0, $f10, $f4
/* 08EC */ c.lt.s $f0, $f6
/* 08F0 */ nop
/* 08F4 */ bc1f   .LAB0
/* 08F8 */ nop
/* 08FC */ mtc1   $zero, $f0
/* 0900 */ lwc1   $f8, 0x24($v0)
/* 0904 */ c.eq.s $f0, $f8
/* 0908 */ nop
/* 090C */ bc1tl  .LAB4
/* 0910 */ lw     $t4, 0x50($sp)
/* 0914 */ lwc1   $f18, 0x2C($v0)
/* 0918 */ c.eq.s $f0, $f18
/* 091C */ nop
/* 0920 */ bc1tl  .LAB4
/* 0924 */ lw     $t4, 0x50($sp)
/* 0928 */ lh     $t1, 0x6($a3)
/* 092C */ lwc1   $f4, 0x18($v0)
/* 0930 */ lwc1   $f6, 0x64($a3)
/* 0934 */ sll    $t0, $t1, 1
/* 0938 */ mtc1   $t0, $f10
/* 093C */ sub.s  $f8, $f4, $f6
/* 0940 */ lui    $at, 0x41F0
/* 0944 */ cvt.s.w $f0, $f10
/* 0948 */ lwc1   $f10, 0x70($a3)
/* 094C */ div.s  $f18, $f8, $f0
/* 0950 */ mtc1   $at, $f8
/* 0954 */ add.s  $f4, $f10, $f18
/* 0958 */ lwc1   $f18, 0x68($a3)
/* 095C */ swc1   $f4, 0x70($a3)
/* 0960 */ lwc1   $f6, 0x1C($v0)
/* 0964 */ add.s  $f10, $f6, $f8
/* 0968 */ lwc1   $f8, 0x74($a3)
/* 096C */ sub.s  $f4, $f10, $f18
/* 0970 */ div.s  $f6, $f4, $f0
/* 0974 */ lwc1   $f4, 0x6C($a3)
/* 0978 */ add.s  $f10, $f8, $f6
/* 097C */ swc1   $f10, 0x74($a3)
/* 0980 */ lwc1   $f18, 0x20($v0)
/* 0984 */ lwc1   $f10, 0x78($a3)
/* 0988 */ sub.s  $f8, $f18, $f4
/* 098C */ div.s  $f6, $f8, $f0
/* 0990 */ add.s  $f18, $f10, $f6
/* 0994 */ b      .LAB0
/* 0998 */ swc1   $f18, 0x78($a3)
.L99C:
/* 099C */ lwc1   $f4, 0x64($a3)
/* 09A0 */ lwc1   $f8, 0xC($a1)
/* 09A4 */ lwc1   $f6, 0x18($v0)
/* 09A8 */ lui    $at, 0x4561
/* 09AC */ add.s  $f10, $f4, $f8
/* 09B0 */ sub.s  $f18, $f6, $f10
/* 09B4 */ swc1   $f18, 0x44($sp)
/* 09B8 */ lwc1   $f8, 0x14($a1)
/* 09BC */ lwc1   $f4, 0x6C($a3)
/* 09C0 */ lwc1   $f10, 0x20($v0)
/* 09C4 */ add.s  $f6, $f4, $f8
/* 09C8 */ sub.s  $f18, $f10, $f6
/* 09CC */ lwc1   $f10, 0x44($sp)
/* 09D0 */ swc1   $f18, 0x4C($sp)
/* 09D4 */ lwc1   $f4, 0x4C($sp)
/* 09D8 */ mtc1   $at, $f18
/* 09DC */ mul.s  $f8, $f4, $f4
/* 09E0 */ nop
/* 09E4 */ mul.s  $f6, $f10, $f10
/* 09E8 */ add.s  $f0, $f8, $f6
/* 09EC */ c.lt.s $f0, $f18
/* 09F0 */ nop
/* 09F4 */ bc1f   .LAB0
/* 09F8 */ nop
/* 09FC */ mtc1   $zero, $f0
/* 0A00 */ lwc1   $f4, 0x24($v0)
/* 0A04 */ c.eq.s $f0, $f4
/* 0A08 */ nop
/* 0A0C */ bc1tl  .LAB4
/* 0A10 */ lw     $t4, 0x50($sp)
/* 0A14 */ lwc1   $f10, 0x2C($v0)
/* 0A18 */ c.eq.s $f0, $f10
/* 0A1C */ nop
/* 0A20 */ bc1tl  .LAB4
/* 0A24 */ lw     $t4, 0x50($sp)
/* 0A28 */ lh     $t3, 0x6($a3)
/* 0A2C */ lwc1   $f6, 0x64($a3)
/* 0A30 */ lwc1   $f18, 0xC($a1)
/* 0A34 */ sll    $t2, $t3, 1
/* 0A38 */ mtc1   $t2, $f8
/* 0A3C */ add.s  $f4, $f6, $f18
/* 0A40 */ lwc1   $f10, 0x18($v0)
/* 0A44 */ lwc1   $f18, 0x70($a3)
/* 0A48 */ cvt.s.w $f0, $f8
/* 0A4C */ lui    $at, 0x41F0
/* 0A50 */ sub.s  $f8, $f10, $f4
/* 0A54 */ div.s  $f6, $f8, $f0
/* 0A58 */ mtc1   $at, $f8
/* 0A5C */ sub.s  $f10, $f18, $f6
/* 0A60 */ lwc1   $f6, 0x68($a3)
/* 0A64 */ swc1   $f10, 0x70($a3)
/* 0A68 */ lwc1   $f4, 0x1C($v0)
/* 0A6C */ lwc1   $f10, 0x10($a1)
/* 0A70 */ add.s  $f18, $f4, $f8
/* 0A74 */ add.s  $f4, $f6, $f10
/* 0A78 */ lwc1   $f10, 0x74($a3)
/* 0A7C */ sub.s  $f8, $f18, $f4
/* 0A80 */ lwc1   $f4, 0x6C($a3)
/* 0A84 */ div.s  $f6, $f8, $f0
/* 0A88 */ sub.s  $f18, $f10, $f6
/* 0A8C */ swc1   $f18, 0x74($a3)
/* 0A90 */ lwc1   $f8, 0x14($a1)
/* 0A94 */ lwc1   $f6, 0x20($v0)
/* 0A98 */ add.s  $f10, $f4, $f8
/* 0A9C */ lwc1   $f8, 0x78($a3)
/* 0AA0 */ sub.s  $f18, $f6, $f10
/* 0AA4 */ div.s  $f4, $f18, $f0
/* 0AA8 */ sub.s  $f6, $f8, $f4
/* 0AAC */ swc1   $f6, 0x78($a3)
.LAB0:
/* 0AB0 */ lw     $t4, 0x50($sp)
.LAB4:
/* 0AB4 */ addiu  $at, $zero, 0x1
/* 0AB8 */ bnel   $t4, $at, .LB50
/* 0ABC */ lw     $t4, 0x48($s0)
/* 0AC0 */ lw     $v0, GOT_data($gp)
/* 0AC4 */ sw     $a3, 0x7C($sp)
/* 0AC8 */ addiu  $v0, $v0, %lo(data_90)
/* 0ACC */ lw     $t6, 0x0($v0)
/* 0AD0 */ addiu  $t5, $t6, 0x1
/* 0AD4 */ sw     $t5, 0x0($v0)
/* 0AD8 */ lw     $t9, GOT_osGetCount($gp)
/* 0ADC */ jalr   $t9
/* 0AE0 */ nop
/* 0AE4 */ lw     $gp, 0x20($sp)
/* 0AE8 */ lw     $t9, 0x54($sp)
/* 0AEC */ lw     $a3, 0x7C($sp)
/* 0AF0 */ lw     $v1, GOT_data($gp)
/* 0AF4 */ lw     $t3, GOT_data($gp)
/* 0AF8 */ addiu  $v1, $v1, %lo(data_94)
/* 0AFC */ lw     $t7, 0x0($v1)
/* 0B00 */ addu   $t8, $t7, $v0
/* 0B04 */ subu   $t1, $t8, $t9
/* 0B08 */ sw     $t1, 0x0($v1)
/* 0B0C */ lw     $t3, %lo(data_90)($t3)
/* 0B10 */ or     $t0, $t1, $zero
/* 0B14 */ div    $zero, $t1, $t3
/* 0B18 */ bnez   $t3, .LB24
/* 0B1C */ nop
/* 0B20 */ break  7
.LB24:
/* 0B24 */ addiu  $at, $zero, -0x1
/* 0B28 */ bne    $t3, $at, .LB3C
/* 0B2C */ lui    $at, 0x8000
/* 0B30 */ bne    $t0, $at, .LB3C
/* 0B34 */ nop
/* 0B38 */ break  6
.LB3C:
/* 0B3C */ lw     $at, GOT_data($gp)
/* 0B40 */ mflo   $t2
/* 0B44 */ sw     $t2, %lo(data_98)($at)
/* 0B48 */ nop
/* 0B4C */ lw     $t4, 0x48($s0)
.LB50:
/* 0B50 */ andi   $t6, $t4, 0x20
/* 0B54 */ beql   $t6, $zero, .LBA8
/* 0B58 */ lh     $v0, 0x5A($sp)
/* 0B5C */ lhu    $t5, 0x58($s0)
/* 0B60 */ sra    $t7, $t5, 8
/* 0B64 */ sb     $t7, 0x8C($a3)
/* 0B68 */ lhu    $t8, 0x5A($s0)
/* 0B6C */ sra    $t9, $t8, 8
/* 0B70 */ sb     $t9, 0x8D($a3)
/* 0B74 */ lhu    $t1, 0x5C($s0)
/* 0B78 */ sra    $t0, $t1, 8
/* 0B7C */ sb     $t0, 0x8E($a3)
/* 0B80 */ lw     $t3, 0x4C($s0)
/* 0B84 */ sra    $t2, $t3, 8
/* 0B88 */ sb     $t2, 0x1F($a3)
/* 0B8C */ lw     $t4, 0x50($s0)
/* 0B90 */ sra    $t6, $t4, 8
/* 0B94 */ sb     $t6, 0x2F($a3)
/* 0B98 */ lw     $t5, 0x54($s0)
/* 0B9C */ sra    $t7, $t5, 8
/* 0BA0 */ sb     $t7, 0x3F($a3)
/* 0BA4 */ lh     $v0, 0x5A($sp)
.LBA8:
/* 0BA8 */ lw     $t1, 0x80($a3)
/* 0BAC */ sll    $t8, $v0, 5
/* 0BB0 */ sh     $t8, 0x8($a3)
/* 0BB4 */ lh     $v1, 0x5E($sp)
/* 0BB8 */ andi   $t0, $t1, 0x2
/* 0BBC */ sh     $zero, 0x18($a3)
/* 0BC0 */ sll    $t9, $v1, 5
/* 0BC4 */ sh     $t9, 0xA($a3)
/* 0BC8 */ sh     $t9, 0x1A($a3)
/* 0BCC */ sh     $zero, 0x28($a3)
/* 0BD0 */ sh     $zero, 0x2A($a3)
/* 0BD4 */ sh     $t8, 0x38($a3)
/* 0BD8 */ beqz   $t0, .LC00
/* 0BDC */ sh     $zero, 0x3A($a3)
/* 0BE0 */ lw     $t9, GOT_text($gp)
/* 0BE4 */ or     $a0, $a3, $zero
/* 0BE8 */ sw     $a3, 0x7C($sp)
/* 0BEC */ addiu  $t9, $t9, %lo(expgfxMoveFirst)
/* 0BF0 */ jalr   $t9
/* 0BF4 */ nop
/* 0BF8 */ lw     $gp, 0x20($sp)
/* 0BFC */ lw     $a3, 0x7C($sp)
.LC00:
/* 0C00 */ lh     $v0, 0x26($a3)
.LC04:
/* 0C04 */ lw     $ra, 0x24($sp)
/* 0C08 */ lw     $s0, 0x1C($sp)
/* 0C0C */ addiu  $sp, $sp, 0x80
/* 0C10 */ jr     $ra
/* 0C14 */ nop

# Moves all particles, unless the game is paused.
# export 2
glabel expgfxUpdateAll
/* 0C18 */ lui    $gp, 0x0
/* 0C1C */ ori    $gp, $gp, 0x0
/* 0C20 */ nop
/* 0C24 */ addiu  $sp, $sp, -0x20
/* 0C28 */ sw     $ra, 0x1C($sp)
/* 0C2C */ sw     $gp, 0x18($sp)
/* 0C30 */ sw     $a0, 0x20($sp)
/* 0C34 */ sw     $a1, 0x24($sp)
/* 0C38 */ sw     $a2, 0x28($sp)
/* 0C3C */ sw     $a3, 0x2C($sp)
/* 0C40 */ lw     $t9, GOT_envFxOffFlag($gp)
/* 0C44 */ addiu  $a0, $zero, -0x1
/* 0C48 */ jalr   $t9
/* 0C4C */ nop
/* 0C50 */ addiu  $at, $zero, 0x1
/* 0C54 */ beq    $v0, $at, .LCDC
/* 0C58 */ lw     $gp, 0x18($sp)
/* 0C5C */ lw     $t9, GOT_text($gp)
/* 0C60 */ lw     $at, GOT_D_8008C504($gp)
/* 0C64 */ addiu  $t6, $zero, 0x1
/* 0C68 */ addiu  $t9, $t9, %lo(expgfxUpdate)
/* 0C6C */ lbu    $a0, 0x23($sp)
/* 0C70 */ lw     $a1, 0x24($sp)
/* 0C74 */ or     $a2, $zero, $zero
/* 0C78 */ jalr   $t9
/* 0C7C */ sb     $t6, 0x0($at)
/* 0C80 */ lw     $gp, 0x18($sp)
/* 0C84 */ addiu  $v0, $zero, 0x1E
/* 0C88 */ lw     $at, GOT_D_8008C504($gp)
/* 0C8C */ lw     $v1, GOT_data($gp)
/* 0C90 */ sb     $zero, 0x0($at)
/* 0C94 */ addiu  $v1, $v1, %lo(data_3C)
.LC98:
/* 0C98 */ addiu  $v0, $v0, -0x1
/* 0C9C */ andi   $t7, $v0, 0xFF
/* 0CA0 */ addu   $t8, $v1, $t7
/* 0CA4 */ or     $v0, $t7, $zero
/* 0CA8 */ bnez   $t7, .LC98
/* 0CAC */ sb     $zero, 0x0($t8)
/* 0CB0 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 0CB4 */ or     $a0, $zero, $zero
/* 0CB8 */ lw     $t9, 0x0($t9)
/* 0CBC */ lw     $t0, 0x0($t9)
/* 0CC0 */ lw     $t9, 0xC($t0)  # gDLL_partfx[2]
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ lw     $gp, 0x18($sp)
/* 0CD0 */ addiu  $t1, $zero, 0x1
/* 0CD4 */ lw     $at, GOT_data($gp)
/* 0CD8 */ sb     $t1, %lo(data_68)($at)
.LCDC:
/* 0CDC */ lw     $ra, 0x1C($sp)
/* 0CE0 */ addiu  $sp, $sp, 0x20
/* 0CE4 */ jr     $ra
/* 0CE8 */ nop

# Removes all particles.
# export 3
glabel expgfxClear
/* 0CEC */ lui    $gp, 0x0
/* 0CF0 */ ori    $gp, $gp, 0x0
/* 0CF4 */ nop
/* 0CF8 */ addiu  $sp, $sp, -0x70
/* 0CFC */ sw     $ra, 0x3C($sp)
/* 0D00 */ sw     $fp, 0x38($sp)
/* 0D04 */ sw     $gp, 0x34($sp)
/* 0D08 */ sw     $s7, 0x30($sp)
/* 0D0C */ sw     $s6, 0x2C($sp)
/* 0D10 */ sw     $s5, 0x28($sp)
/* 0D14 */ sw     $s4, 0x24($sp)
/* 0D18 */ sw     $s3, 0x20($sp)
/* 0D1C */ sw     $s2, 0x1C($sp)
/* 0D20 */ sw     $s1, 0x18($sp)
/* 0D24 */ sw     $s0, 0x14($sp)
/* 0D28 */ lw     $t6, GOT_bss($gp)
/* 0D2C */ lw     $t7, GOT_data($gp)
/* 0D30 */ lw     $t8, GOT_bss($gp)
/* 0D34 */ lw     $fp, GOT_bss($gp)
/* 0D38 */ lw     $s3, GOT_bss($gp)
/* 0D3C */ lw     $s7, GOT_data($gp)
/* 0D40 */ lw     $s5, GOT_bss($gp)
/* 0D44 */ addiu  $t6, $t6, %lo(bss_F0)
/* 0D48 */ addiu  $t7, $t7, %lo(data_0)
/* 0D4C */ addiu  $t8, $t8, %lo(bss_118)
/* 0D50 */ sw     $t8, 0x44($sp)
/* 0D54 */ sw     $t7, 0x48($sp)
/* 0D58 */ sw     $t6, 0x4C($sp)
/* 0D5C */ addiu  $s6, $zero, 0x1E
/* 0D60 */ addiu  $s4, $zero, -0x1
/* 0D64 */ addiu  $fp, $fp, %lo(bss_0)
/* 0D68 */ addiu  $s3, $s3, %lo(bss_78)
/* 0D6C */ addiu  $s7, $s7, %lo(data_3C)
/* 0D70 */ addiu  $s5, $s5, %lo(bss_190)
.LD74:
/* 0D74 */ lw     $s0, 0x0($fp)
/* 0D78 */ or     $s2, $zero, $zero
.LD7C:
/* 0D7C */ lw     $t0, 0x0($s3)
/* 0D80 */ addiu  $t9, $zero, 0x1
/* 0D84 */ sllv   $s1, $t9, $s2
/* 0D88 */ and    $t1, $t0, $s1
/* 0D8C */ beql   $t1, $zero, .LDFC
/* 0D90 */ addiu  $s2, $s2, 0x1
/* 0D94 */ lhu    $v0, 0x8A($s0)
/* 0D98 */ srl    $t2, $v0, 9
/* 0D9C */ sll    $t3, $t2, 4
/* 0DA0 */ addu   $t4, $s5, $t3
/* 0DA4 */ lw     $v1, 0x8($t4)
/* 0DA8 */ or     $v0, $t2, $zero
/* 0DAC */ beqz   $v1, .LDCC
/* 0DB0 */ nop
/* 0DB4 */ lbu    $t5, 0x5($v1)
/* 0DB8 */ addiu  $t6, $t5, -0x1
/* 0DBC */ sb     $t6, 0x5($v1)
/* 0DC0 */ lhu    $v0, 0x8A($s0)
/* 0DC4 */ srl    $t7, $v0, 9
/* 0DC8 */ or     $v0, $t7, $zero
.LDCC:
/* 0DCC */ lw     $t9, GOT_text($gp)
/* 0DD0 */ andi   $a0, $v0, 0xFF
/* 0DD4 */ addiu  $t9, $t9, %lo(expgfxFreeSource)
/* 0DD8 */ jalr   $t9
/* 0DDC */ nop
/* 0DE0 */ lw     $gp, 0x34($sp)
/* 0DE4 */ sh     $s4, 0x26($s0)
/* 0DE8 */ lw     $t8, 0x0($s3)
/* 0DEC */ not    $t9, $s1
/* 0DF0 */ and    $t0, $t8, $t9
/* 0DF4 */ sw     $t0, 0x0($s3)
/* 0DF8 */ addiu  $s2, $s2, 0x1
.LDFC:
/* 0DFC */ bne    $s2, $s6, .LD7C
/* 0E00 */ addiu  $s0, $s0, 0x90
/* 0E04 */ lw     $t1, 0x4C($sp)
/* 0E08 */ lw     $t0, GOT_data($gp)
/* 0E0C */ addiu  $s7, $s7, 0x1
/* 0E10 */ sb     $zero, 0x0($t1)
/* 0E14 */ lw     $t2, 0x48($sp)
/* 0E18 */ addiu  $t0, $t0, %lo(data_58+2)
/* 0E1C */ sltu   $at, $s7, $t0
/* 0E20 */ sh     $s4, 0x0($t2)
/* 0E24 */ lw     $t3, 0x44($sp)
/* 0E28 */ addiu  $fp, $fp, 0x4
/* 0E2C */ addiu  $s3, $s3, 0x4
/* 0E30 */ sw     $zero, 0x0($t3)
/* 0E34 */ lw     $t8, 0x44($sp)
/* 0E38 */ lw     $t6, 0x48($sp)
/* 0E3C */ lw     $t4, 0x4C($sp)
/* 0E40 */ addiu  $t9, $t8, 0x4
/* 0E44 */ addiu  $t7, $t6, 0x2
/* 0E48 */ addiu  $t5, $t4, 0x1
/* 0E4C */ sw     $t5, 0x4C($sp)
/* 0E50 */ sw     $t7, 0x48($sp)
/* 0E54 */ sw     $t9, 0x44($sp)
/* 0E58 */ bnez   $at, .LD74
/* 0E5C */ sb     $zero, -0x1($s7)
/* 0E60 */ lw     $s0, GOT_bss($gp)
/* 0E64 */ lw     $s1, GOT_bss($gp)
/* 0E68 */ addiu  $s0, $s0, %lo(bss_370)
/* 0E6C */ addiu  $s1, $s1, 0x3F0
.LE70:
/* 0E70 */ lw     $a0, 0x0($s0)
/* 0E74 */ beql   $a0, $zero, .LE90
/* 0E78 */ addiu  $s0, $s0, 0x10
/* 0E7C */ lw     $t9, GOT_texFreeTexture($gp)
/* 0E80 */ jalr   $t9
/* 0E84 */ nop
/* 0E88 */ lw     $gp, 0x34($sp)
/* 0E8C */ addiu  $s0, $s0, 0x10
.LE90:
/* 0E90 */ sw     $zero, -0x10($s0)
/* 0E94 */ sw     $zero, -0x8($s0)
/* 0E98 */ sw     $zero, -0xC($s0)
/* 0E9C */ bne    $s0, $s1, .LE70
/* 0EA0 */ sw     $zero, -0x4($s0)
/* 0EA4 */ lw     $ra, 0x3C($sp)
/* 0EA8 */ lw     $s0, 0x14($sp)
/* 0EAC */ lw     $s1, 0x18($sp)
/* 0EB0 */ lw     $s2, 0x1C($sp)
/* 0EB4 */ lw     $s3, 0x20($sp)
/* 0EB8 */ lw     $s4, 0x24($sp)
/* 0EBC */ lw     $s5, 0x28($sp)
/* 0EC0 */ lw     $s6, 0x2C($sp)
/* 0EC4 */ lw     $s7, 0x30($sp)
/* 0EC8 */ lw     $fp, 0x38($sp)
/* 0ECC */ jr     $ra
/* 0ED0 */ addiu  $sp, $sp, 0x70

# Removes the particles of an object.
# export 4
glabel expgfxFreeObject
/* 0ED4 */ lui    $gp, 0x0
/* 0ED8 */ ori    $gp, $gp, 0x0
/* 0EDC */ nop
/* 0EE0 */ addiu  $sp, $sp, -0x60
/* 0EE4 */ sw     $fp, 0x38($sp)
/* 0EE8 */ or     $fp, $a0, $zero
/* 0EEC */ sw     $ra, 0x3C($sp)
/* 0EF0 */ sw     $gp, 0x34($sp)
/* 0EF4 */ sw     $s7, 0x30($sp)
/* 0EF8 */ sw     $s6, 0x2C($sp)
/* 0EFC */ sw     $s5, 0x28($sp)
/* 0F00 */ sw     $s4, 0x24($sp)
/* 0F04 */ sw     $s3, 0x20($sp)
/* 0F08 */ sw     $s2, 0x1C($sp)
/* 0F0C */ sw     $s1, 0x18($sp)
/* 0F10 */ sw     $s0, 0x14($sp)
/* 0F14 */ beqz   $fp, .L1018
/* 0F18 */ or     $s2, $zero, $zero
/* 0F1C */ lw     $t6, GOT_bss($gp)
/* 0F20 */ lw     $t7, GOT_bss($gp)
/* 0F24 */ lw     $s6, GOT_data($gp)
/* 0F28 */ lw     $s5, GOT_bss($gp)
/* 0F2C */ addiu  $t6, $t6, %lo(bss_0)
/* 0F30 */ addiu  $t7, $t7, %lo(bss_118)
/* 0F34 */ sw     $t7, 0x4C($sp)
/* 0F38 */ sw     $t6, 0x50($sp)
/* 0F3C */ addiu  $s7, $zero, -0x1
/* 0F40 */ addiu  $s4, $zero, 0x1E
/* 0F44 */ addiu  $s6, $s6, %lo(data_0)
/* 0F48 */ addiu  $s5, $s5, %lo(bss_190)
.LF4C:
/* 0F4C */ lw     $t9, 0x4C($sp)
/* 0F50 */ lw     $t8, 0x50($sp)
/* 0F54 */ lw     $t0, 0x0($t9)
/* 0F58 */ lw     $s1, 0x0($t8)
/* 0F5C */ bnel   $fp, $t0, .LFFC
/* 0F60 */ lw     $t4, 0x50($sp)
/* 0F64 */ lw     $t2, GOT_data($gp)
/* 0F68 */ lw     $t1, GOT_bss($gp)
/* 0F6C */ or     $s0, $zero, $zero
/* 0F70 */ addiu  $t2, $t2, %lo(data_3C)
/* 0F74 */ addu   $t3, $s2, $t2
/* 0F78 */ addiu  $t1, $t1, %lo(bss_F0)
/* 0F7C */ addu   $s3, $s2, $t1
/* 0F80 */ sw     $t3, 0x44($sp)
.LF84:
/* 0F84 */ beql   $s1, $zero, .LFC8
/* 0F88 */ lb     $t9, 0x0($s3)
/* 0F8C */ lhu    $t4, 0x8A($s1)
/* 0F90 */ srl    $t5, $t4, 9
/* 0F94 */ sll    $t6, $t5, 4
/* 0F98 */ addu   $t7, $s5, $t6
/* 0F9C */ lw     $t8, 0x0($t7)
/* 0FA0 */ bnel   $fp, $t8, .LFC8
/* 0FA4 */ lb     $t9, 0x0($s3)
/* 0FA8 */ lw     $t9, GOT_text($gp)
/* 0FAC */ or     $a0, $s2, $zero
/* 0FB0 */ or     $a1, $s0, $zero
/* 0FB4 */ addiu  $t9, $t9, %lo(expgfxFree)
/* 0FB8 */ jalr   $t9
/* 0FBC */ or     $a2, $zero, $zero
/* 0FC0 */ lw     $gp, 0x34($sp)
/* 0FC4 */ lb     $t9, 0x0($s3)
.LFC8:
/* 0FC8 */ addiu  $s0, $s0, 0x1
/* 0FCC */ addiu  $s1, $s1, 0x90
/* 0FD0 */ bnez   $t9, .LFE0
/* 0FD4 */ sll    $t0, $s2, 1
/* 0FD8 */ addu   $t1, $s6, $t0
/* 0FDC */ sh     $s7, 0x0($t1)
.LFE0:
/* 0FE0 */ bne    $s0, $s4, .LF84
/* 0FE4 */ nop
/* 0FE8 */ lw     $t2, 0x4C($sp)
/* 0FEC */ sw     $zero, 0x0($t2)
/* 0FF0 */ lw     $t3, 0x44($sp)
/* 0FF4 */ sb     $zero, 0x0($t3)
/* 0FF8 */ lw     $t4, 0x50($sp)
.LFFC:
/* 0FFC */ lw     $t6, 0x4C($sp)
/* 1000 */ addiu  $s2, $s2, 0x1
/* 1004 */ addiu  $t5, $t4, 0x4
/* 1008 */ addiu  $t7, $t6, 0x4
/* 100C */ sw     $t7, 0x4C($sp)
/* 1010 */ bne    $s2, $s4, .LF4C
/* 1014 */ sw     $t5, 0x50($sp)
.L1018:
/* 1018 */ lw     $ra, 0x3C($sp)
/* 101C */ lw     $s0, 0x14($sp)
/* 1020 */ lw     $s1, 0x18($sp)
/* 1024 */ lw     $s2, 0x1C($sp)
/* 1028 */ lw     $s3, 0x20($sp)
/* 102C */ lw     $s4, 0x24($sp)
/* 1030 */ lw     $s5, 0x28($sp)
/* 1034 */ lw     $s6, 0x2C($sp)
/* 1038 */ lw     $s7, 0x30($sp)
/* 103C */ lw     $fp, 0x38($sp)
/* 1040 */ jr     $ra
/* 1044 */ addiu  $sp, $sp, 0x60

# only calls expgfxFreeObject; the one that about 100 objects use when they are freed
# export 5
glabel expgfxFreeObjectExport5
/* 1048 */ lui    $gp, 0x0
/* 104C */ ori    $gp, $gp, 0x0
/* 1050 */ nop
/* 1054 */ addiu  $sp, $sp, -0x20
/* 1058 */ sw     $ra, 0x1C($sp)
/* 105C */ sw     $gp, 0x18($sp)
/* 1060 */ lw     $t9, GOT_expgfxFreeObject($gp)
/* 1064 */ jalr   $t9
/* 1068 */ nop
/* 106C */ lw     $gp, 0x18($sp)
/* 1070 */ lw     $ra, 0x1C($sp)
/* 1074 */ addiu  $sp, $sp, 0x20
/* 1078 */ jr     $ra
/* 107C */ nop

# Draws the particle groups of an object, or all.
# export 6
glabel expgfxDraw
/* 1080 */ lui    $gp, 0x0
/* 1084 */ ori    $gp, $gp, 0x0
/* 1088 */ nop
/* 108C */ addiu  $sp, $sp, -0x138
/* 1090 */ sw     $s1, 0x58($sp)
/* 1094 */ or     $s1, $a1, $zero
/* 1098 */ sw     $ra, 0x7C($sp)
/* 109C */ sw     $fp, 0x78($sp)
/* 10A0 */ sw     $gp, 0x74($sp)
/* 10A4 */ sw     $s7, 0x70($sp)
/* 10A8 */ sw     $s6, 0x6C($sp)
/* 10AC */ sw     $s5, 0x68($sp)
/* 10B0 */ sw     $s4, 0x64($sp)
/* 10B4 */ sw     $s3, 0x60($sp)
/* 10B8 */ sw     $s2, 0x5C($sp)
/* 10BC */ sw     $s0, 0x54($sp)
/* 10C0 */ sdc1   $f30, 0x48($sp)
/* 10C4 */ sdc1   $f28, 0x40($sp)
/* 10C8 */ sdc1   $f26, 0x38($sp)
/* 10CC */ sdc1   $f24, 0x30($sp)
/* 10D0 */ sdc1   $f22, 0x28($sp)
/* 10D4 */ sdc1   $f20, 0x20($sp)
/* 10D8 */ sw     $a0, 0x138($sp)
/* 10DC */ sw     $a2, 0x140($sp)
/* 10E0 */ sw     $a3, 0x144($sp)
/* 10E4 */ lw     $t9, GOT_lightGetAmbient($gp)
/* 10E8 */ addiu  $a0, $sp, 0xCF
/* 10EC */ addiu  $a1, $sp, 0xCE
/* 10F0 */ jalr   $t9
/* 10F4 */ addiu  $a2, $sp, 0xCD
/* 10F8 */ addiu  $a3, $zero, 0x3
/* 10FC */ lbu    $v0, 0xCF($sp)
/* 1100 */ addiu  $a2, $zero, 0xFF
/* 1104 */ lbu    $v1, 0xCE($sp)
/* 1108 */ subu   $t6, $a2, $v0
/* 110C */ div    $zero, $t6, $a3
/* 1110 */ mflo   $t7
/* 1114 */ subu   $t1, $a2, $v1
/* 1118 */ lbu    $a1, 0xCD($sp)
/* 111C */ div    $zero, $t1, $a3
/* 1120 */ mflo   $t2
/* 1124 */ sll    $t8, $t7, 16
/* 1128 */ sra    $t9, $t8, 16
/* 112C */ addu   $t0, $t9, $v0
/* 1130 */ lw     $gp, 0x74($sp)
/* 1134 */ bnez   $a3, .L1140
/* 1138 */ nop
/* 113C */ break  7
.L1140:
/* 1140 */ addiu  $at, $zero, -0x1
/* 1144 */ bne    $a3, $at, .L1158
/* 1148 */ lui    $at, 0x8000
/* 114C */ bne    $t6, $at, .L1158
/* 1150 */ nop
/* 1154 */ break  6
.L1158:
/* 1158 */ subu   $t6, $a2, $a1
/* 115C */ div    $zero, $t6, $a3
/* 1160 */ sh     $t0, 0xCA($sp)
/* 1164 */ bnez   $a3, .L1170
/* 1168 */ nop
/* 116C */ break  7
.L1170:
/* 1170 */ addiu  $at, $zero, -0x1
/* 1174 */ bne    $a3, $at, .L1188
/* 1178 */ lui    $at, 0x8000
/* 117C */ bne    $t1, $at, .L1188
/* 1180 */ nop
/* 1184 */ break  6
.L1188:
/* 1188 */ mflo   $t9
/* 118C */ addu   $t0, $t9, $a1
/* 1190 */ lw     $t9, GOT_envFxOffFlag($gp)
/* 1194 */ sll    $t3, $t2, 16
/* 1198 */ sra    $t4, $t3, 16
/* 119C */ addu   $t5, $t4, $v1
/* 11A0 */ sh     $t5, 0xC8($sp)
/* 11A4 */ bnez   $a3, .L11B0
/* 11A8 */ nop
/* 11AC */ break  7
.L11B0:
/* 11B0 */ addiu  $at, $zero, -0x1
/* 11B4 */ bne    $a3, $at, .L11C8
/* 11B8 */ lui    $at, 0x8000
/* 11BC */ bne    $t6, $at, .L11C8
/* 11C0 */ nop
/* 11C4 */ break  6
.L11C8:
/* 11C8 */ sh     $t0, 0xC6($sp)
/* 11CC */ jalr   $t9
/* 11D0 */ addiu  $a0, $zero, -0x1
/* 11D4 */ addiu  $at, $zero, 0x1
/* 11D8 */ bne    $v0, $at, .L11E8
/* 11DC */ lw     $gp, 0x74($sp)
/* 11E0 */ b      .L1EA4
/* 11E4 */ or     $v0, $zero, $zero
.L11E8:
/* 11E8 */ lw     $at, GOT_ro($gp)
/* 11EC */ mtc1   $zero, $f22
/* 11F0 */ sw     $zero, 0x12C($sp)
/* 11F4 */ lwc1   $f30, %lo(ro_128)($at)
/* 11F8 */ lw     $at, GOT_ro($gp)
/* 11FC */ addiu  $fp, $sp, 0x110
/* 1200 */ lui    $s7, 0x80
/* 1204 */ lwc1   $f28, %lo(ro_12C)($at)
/* 1208 */ lw     $at, GOT_ro($gp)
/* 120C */ lwc1   $f26, %lo(ro_130)($at)
/* 1210 */ lui    $at, 0x3F80
/* 1214 */ mtc1   $at, $f24
/* 1218 */ nop
.L121C:
/* 121C */ lw     $t9, GOT_camGetView($gp)
/* 1220 */ jalr   $t9
/* 1224 */ nop
/* 1228 */ lw     $gp, 0x74($sp)
/* 122C */ or     $s6, $v0, $zero
/* 1230 */ or     $a0, $s1, $zero
/* 1234 */ lw     $t9, GOT_dlClearGeometryFlags($gp)
/* 1238 */ addiu  $a1, $zero, 0x400
/* 123C */ jalr   $t9
/* 1240 */ nop
/* 1244 */ lw     $gp, 0x74($sp)
/* 1248 */ addiu  $at, $zero, 0x1
/* 124C */ lw     $t2, 0x12C($sp)
/* 1250 */ lw     $t1, GOT_data($gp)
/* 1254 */ lbu    $t1, %lo(data_64)($t1)
/* 1258 */ bne    $t1, $at, .L1268
/* 125C */ addiu  $at, $zero, 0x1D
/* 1260 */ beql   $t2, $at, .L12A0
/* 1264 */ lw     $v0, 0x12C($sp)
.L1268:
/* 1268 */ lw     $t4, GOT_bss($gp)
/* 126C */ lw     $t3, 0x12C($sp)
/* 1270 */ addiu  $t4, $t4, %lo(bss_F0)
/* 1274 */ addu   $t5, $t3, $t4
/* 1278 */ lb     $t6, 0x0($t5)
/* 127C */ beql   $t6, $zero, .L1E4C
/* 1280 */ lw     $v0, 0x12C($sp)
/* 1284 */ lw     $t7, GOT_data($gp)
/* 1288 */ addiu  $t7, $t7, %lo(data_3C)
/* 128C */ addu   $t8, $t3, $t7
/* 1290 */ lbu    $t9, 0x0($t8)
/* 1294 */ beql   $t9, $zero, .L1E4C
/* 1298 */ lw     $v0, 0x12C($sp)
/* 129C */ lw     $v0, 0x12C($sp)
.L12A0:
/* 12A0 */ lw     $t2, GOT_bss($gp)
/* 12A4 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 12A8 */ sll    $t1, $v0, 2
/* 12AC */ addiu  $t0, $zero, 0xFF
/* 12B0 */ addiu  $t2, $t2, %lo(bss_0)
/* 12B4 */ addu   $s2, $t1, $t2
/* 12B8 */ sw     $t0, 0x10($sp)
/* 12BC */ or     $v0, $t1, $zero
/* 12C0 */ sw     $t1, 0x90($sp)
/* 12C4 */ or     $a0, $s1, $zero
/* 12C8 */ addiu  $a1, $zero, 0xFF
/* 12CC */ addiu  $a2, $zero, 0xFF
/* 12D0 */ jalr   $t9
/* 12D4 */ addiu  $a3, $zero, 0xFF
/* 12D8 */ lw     $s0, 0x0($s2)
/* 12DC */ lw     $gp, 0x74($sp)
/* 12E0 */ or     $s5, $zero, $zero
/* 12E4 */ addiu  $s0, $s0, -0x90
/* 12E8 */ lhu    $t4, 0x11A($s0)
.L12EC:
/* 12EC */ lw     $t3, GOT_bss($gp)
/* 12F0 */ lw     $t8, GOT_data($gp)
/* 12F4 */ srl    $t5, $t4, 9
/* 12F8 */ sll    $t6, $t5, 4
/* 12FC */ addiu  $t3, $t3, %lo(bss_190)
/* 1300 */ lbu    $t8, %lo(data_64)($t8)
/* 1304 */ addu   $v0, $t6, $t3
/* 1308 */ lw     $t7, 0x8($v0)
/* 130C */ addiu  $at, $zero, 0x1
/* 1310 */ addiu  $s0, $s0, 0x90
/* 1314 */ lw     $s3, 0x0($v0)
/* 1318 */ lw     $s4, 0x4($v0)
/* 131C */ bne    $t8, $at, .L1340
/* 1320 */ sw     $t7, 0xD4($sp)
/* 1324 */ lw     $t9, 0x12C($sp)
/* 1328 */ addiu  $at, $zero, 0x1D
/* 132C */ lw     $t0, 0x138($sp)
/* 1330 */ bne    $t9, $at, .L1340
/* 1334 */ nop
/* 1338 */ bnel   $t0, $s3, .L1E3C
/* 133C */ addiu  $s5, $s5, 0x1
.L1340:
/* 1340 */ lw     $t2, GOT_bss($gp)
/* 1344 */ lw     $t1, 0x90($sp)
/* 1348 */ addiu  $t6, $zero, 0x1
/* 134C */ addiu  $t2, $t2, %lo(bss_78)
/* 1350 */ addu   $t4, $t1, $t2
/* 1354 */ lw     $t5, 0x0($t4)
/* 1358 */ sllv   $t3, $t6, $s5
/* 135C */ and    $t7, $t5, $t3
/* 1360 */ beql   $t7, $zero, .L1E3C
/* 1364 */ addiu  $s5, $s5, 0x1
/* 1368 */ lw     $v0, 0x88($s0)
/* 136C */ sll    $t8, $v0, 28
/* 1370 */ srl    $t9, $t8, 30
/* 1374 */ bnez   $t9, .L1E38
/* 1378 */ sll    $t1, $v0, 30
/* 137C */ bgezl  $t1, .L1E3C
/* 1380 */ addiu  $s5, $s5, 0x1
/* 1384 */ lh     $t2, 0x26($s0)
/* 1388 */ addiu  $at, $zero, -0x1
/* 138C */ andi   $t4, $v0, 0x1
/* 1390 */ beql   $t2, $at, .L1E3C
/* 1394 */ addiu  $s5, $s5, 0x1
/* 1398 */ bnez   $t4, .L1E38
/* 139C */ lbu    $v1, 0x14B($sp)
/* 13A0 */ bnez   $v1, .L13B8
/* 13A4 */ addiu  $at, $zero, 0x1
/* 13A8 */ lw     $t6, 0x7C($s0)
/* 13AC */ sll    $t5, $t6, 13
/* 13B0 */ bltzl  $t5, .L1E3C
/* 13B4 */ addiu  $s5, $s5, 0x1
.L13B8:
/* 13B8 */ bne    $v1, $at, .L13CC
/* 13BC */ lw     $v0, 0x7C($s0)
/* 13C0 */ sll    $t3, $v0, 13
/* 13C4 */ bgezl  $t3, .L1E3C
/* 13C8 */ addiu  $s5, $s5, 0x1
.L13CC:
/* 13CC */ lbu    $t7, 0x8B($s0)
/* 13D0 */ lh     $v1, 0x16($s0)
/* 13D4 */ and    $t9, $v0, $s7
/* 13D8 */ andi   $t8, $t7, 0xFFFD
/* 13DC */ sb     $t8, 0x8B($s0)
/* 13E0 */ bgez   $v1, .L13F0
/* 13E4 */ sra    $a0, $v1, 1
/* 13E8 */ addiu  $at, $v1, 0x1
/* 13EC */ sra    $a0, $at, 1
.L13F0:
/* 13F0 */ beqz   $t9, .L1484
/* 13F4 */ andi   $t4, $v0, 0x200
/* 13F8 */ lh     $t0, 0x6($s0)
/* 13FC */ mtc1   $v1, $f8
/* 1400 */ lui    $at, 0x4F80
/* 1404 */ mtc1   $t0, $f4
/* 1408 */ cvt.s.w $f10, $f8
/* 140C */ cvt.s.w $f6, $f4
/* 1410 */ div.s  $f0, $f6, $f10
/* 1414 */ c.lt.s $f0, $f22
/* 1418 */ nop
/* 141C */ bc1fl  .L1430
/* 1420 */ c.lt.s $f24, $f0
/* 1424 */ b      .L1440
/* 1428 */ mov.s  $f0, $f22
/* 142C */ c.lt.s $f24, $f0
.L1430:
/* 1430 */ nop
/* 1434 */ bc1fl  .L1444
/* 1438 */ lbu    $v0, 0xF($s0)
/* 143C */ mov.s  $f0, $f24
.L1440:
/* 1440 */ lbu    $v0, 0xF($s0)
.L1444:
/* 1444 */ addiu  $t1, $v0, -0xFF
/* 1448 */ mtc1   $t1, $f16
/* 144C */ mtc1   $v0, $f8
/* 1450 */ cvt.s.w $f18, $f16
/* 1454 */ cvt.s.w $f6, $f8
/* 1458 */ mul.s  $f4, $f18, $f0
/* 145C */ bgezl  $v0, .L1474
/* 1460 */ add.s  $f16, $f4, $f6
/* 1464 */ mtc1   $at, $f10
/* 1468 */ nop
/* 146C */ add.s  $f6, $f6, $f10
/* 1470 */ add.s  $f16, $f4, $f6
.L1474:
/* 1474 */ trunc.w.s $f18, $f16
/* 1478 */ mfc1   $s2, $f18
/* 147C */ b      .L16B8
/* 1480 */ swc1   $f22, 0x11C($sp)
.L1484:
/* 1484 */ beql   $t4, $zero, .L1508
/* 1488 */ lw     $t7, 0x80($s0)
/* 148C */ lh     $t6, 0x6($s0)
/* 1490 */ mtc1   $v1, $f4
/* 1494 */ lui    $at, 0x4F80
/* 1498 */ mtc1   $t6, $f8
/* 149C */ cvt.s.w $f6, $f4
/* 14A0 */ cvt.s.w $f10, $f8
/* 14A4 */ div.s  $f0, $f10, $f6
/* 14A8 */ c.lt.s $f0, $f22
/* 14AC */ nop
/* 14B0 */ bc1fl  .L14C4
/* 14B4 */ c.lt.s $f24, $f0
/* 14B8 */ b      .L14D4
/* 14BC */ mov.s  $f0, $f22
/* 14C0 */ c.lt.s $f24, $f0
.L14C4:
/* 14C4 */ nop
/* 14C8 */ bc1fl  .L14D8
/* 14CC */ lbu    $t5, 0xF($s0)
/* 14D0 */ mov.s  $f0, $f24
.L14D4:
/* 14D4 */ lbu    $t5, 0xF($s0)
.L14D8:
/* 14D8 */ mtc1   $t5, $f16
/* 14DC */ bgez   $t5, .L14F0
/* 14E0 */ cvt.s.w $f18, $f16
/* 14E4 */ mtc1   $at, $f8
/* 14E8 */ nop
/* 14EC */ add.s  $f18, $f18, $f8
.L14F0:
/* 14F0 */ mul.s  $f4, $f18, $f0
/* 14F4 */ trunc.w.s $f10, $f4
/* 14F8 */ mfc1   $s2, $f10
/* 14FC */ b      .L16B8
/* 1500 */ swc1   $f22, 0x11C($sp)
/* 1504 */ lw     $t7, 0x80($s0)
.L1508:
/* 1508 */ andi   $a1, $v0, 0x100
/* 150C */ sll    $t8, $t7, 9
/* 1510 */ bgez   $t8, .L159C
/* 1514 */ nop
/* 1518 */ lh     $v1, 0x6($s0)
/* 151C */ slt    $at, $a0, $v1
/* 1520 */ bnez   $at, .L159C
/* 1524 */ nop
/* 1528 */ mtc1   $v1, $f6
/* 152C */ mtc1   $a0, $f8
/* 1530 */ lui    $at, 0x4F80
/* 1534 */ cvt.s.w $f16, $f6
/* 1538 */ cvt.s.w $f18, $f8
/* 153C */ div.s  $f0, $f16, $f18
/* 1540 */ c.lt.s $f0, $f22
/* 1544 */ nop
/* 1548 */ bc1fl  .L155C
/* 154C */ c.lt.s $f24, $f0
/* 1550 */ b      .L156C
/* 1554 */ mov.s  $f0, $f22
/* 1558 */ c.lt.s $f24, $f0
.L155C:
/* 155C */ nop
/* 1560 */ bc1fl  .L1570
/* 1564 */ lbu    $t9, 0xF($s0)
/* 1568 */ mov.s  $f0, $f24
.L156C:
/* 156C */ lbu    $t9, 0xF($s0)
.L1570:
/* 1570 */ mtc1   $t9, $f4
/* 1574 */ bgez   $t9, .L1588
/* 1578 */ cvt.s.w $f10, $f4
/* 157C */ mtc1   $at, $f6
/* 1580 */ nop
/* 1584 */ add.s  $f10, $f10, $f6
.L1588:
/* 1588 */ mul.s  $f8, $f10, $f0
/* 158C */ trunc.w.s $f16, $f8
/* 1590 */ mfc1   $s2, $f16
/* 1594 */ b      .L16B8
/* 1598 */ swc1   $f22, 0x11C($sp)
.L159C:
/* 159C */ beqz   $a1, .L1628
/* 15A0 */ nop
/* 15A4 */ lh     $v1, 0x6($s0)
/* 15A8 */ slt    $at, $a0, $v1
/* 15AC */ bnez   $at, .L1628
/* 15B0 */ nop
/* 15B4 */ mtc1   $v1, $f18
/* 15B8 */ mtc1   $a0, $f6
/* 15BC */ lui    $at, 0x4F80
/* 15C0 */ cvt.s.w $f4, $f18
/* 15C4 */ cvt.s.w $f10, $f6
/* 15C8 */ div.s  $f0, $f4, $f10
/* 15CC */ c.lt.s $f0, $f22
/* 15D0 */ nop
/* 15D4 */ bc1fl  .L15E8
/* 15D8 */ c.lt.s $f24, $f0
/* 15DC */ b      .L15F8
/* 15E0 */ mov.s  $f0, $f22
/* 15E4 */ c.lt.s $f24, $f0
.L15E8:
/* 15E8 */ nop
/* 15EC */ bc1fl  .L15FC
/* 15F0 */ lbu    $t1, 0xF($s0)
/* 15F4 */ mov.s  $f0, $f24
.L15F8:
/* 15F8 */ lbu    $t1, 0xF($s0)
.L15FC:
/* 15FC */ mtc1   $t1, $f8
/* 1600 */ bgez   $t1, .L1614
/* 1604 */ cvt.s.w $f16, $f8
/* 1608 */ mtc1   $at, $f18
/* 160C */ nop
/* 1610 */ add.s  $f16, $f16, $f18
.L1614:
/* 1614 */ mul.s  $f6, $f16, $f0
/* 1618 */ trunc.w.s $f4, $f6
/* 161C */ mfc1   $s2, $f4
/* 1620 */ b      .L16B8
/* 1624 */ swc1   $f22, 0x11C($sp)
.L1628:
/* 1628 */ beql   $a1, $zero, .L16B4
/* 162C */ lbu    $s2, 0xF($s0)
/* 1630 */ lh     $t4, 0x6($s0)
/* 1634 */ mtc1   $a0, $f18
/* 1638 */ lui    $at, 0x4F80
/* 163C */ subu   $t6, $a0, $t4
/* 1640 */ addu   $t5, $t6, $a0
/* 1644 */ mtc1   $t5, $f10
/* 1648 */ cvt.s.w $f16, $f18
/* 164C */ cvt.s.w $f8, $f10
/* 1650 */ div.s  $f0, $f8, $f16
/* 1654 */ c.lt.s $f0, $f22
/* 1658 */ nop
/* 165C */ bc1fl  .L1670
/* 1660 */ c.lt.s $f24, $f0
/* 1664 */ b      .L1680
/* 1668 */ mov.s  $f0, $f22
/* 166C */ c.lt.s $f24, $f0
.L1670:
/* 1670 */ nop
/* 1674 */ bc1fl  .L1684
/* 1678 */ lbu    $t3, 0xF($s0)
/* 167C */ mov.s  $f0, $f24
.L1680:
/* 1680 */ lbu    $t3, 0xF($s0)
.L1684:
/* 1684 */ mtc1   $t3, $f6
/* 1688 */ bgez   $t3, .L169C
/* 168C */ cvt.s.w $f4, $f6
/* 1690 */ mtc1   $at, $f10
/* 1694 */ nop
/* 1698 */ add.s  $f4, $f4, $f10
.L169C:
/* 169C */ mul.s  $f18, $f4, $f0
/* 16A0 */ trunc.w.s $f8, $f18
/* 16A4 */ mfc1   $s2, $f8
/* 16A8 */ b      .L16B8
/* 16AC */ swc1   $f22, 0x11C($sp)
/* 16B0 */ lbu    $s2, 0xF($s0)
.L16B4:
/* 16B4 */ swc1   $f22, 0x11C($sp)
.L16B8:
/* 16B8 */ swc1   $f22, 0x120($sp)
/* 16BC */ swc1   $f22, 0x124($sp)
/* 16C0 */ swc1   $f24, 0x118($sp)
/* 16C4 */ lw     $t8, 0x7C($s0)
/* 16C8 */ sll    $t9, $t8, 14
/* 16CC */ bgezl  $t9, .L176C
/* 16D0 */ sh     $zero, 0x114($sp)
/* 16D4 */ lw     $t0, 0x80($s0)
/* 16D8 */ lui    $at, 0x3000
/* 16DC */ and    $t1, $t0, $at
/* 16E0 */ bnel   $t1, $zero, .L176C
/* 16E4 */ sh     $zero, 0x114($sp)
/* 16E8 */ lh     $t2, 0x44($s0)
/* 16EC */ lw     $at, GOT_D_8008C958($gp)
/* 16F0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 16F4 */ mtc1   $t2, $f16
/* 16F8 */ lwc1   $f0, 0x0($at)
/* 16FC */ or     $a0, $fp, $zero
/* 1700 */ cvt.s.w $f6, $f16
/* 1704 */ addiu  $a1, $s0, 0x58
/* 1708 */ mul.s  $f10, $f6, $f0
/* 170C */ trunc.w.s $f4, $f10
/* 1710 */ mfc1   $t6, $f4
/* 1714 */ nop
/* 1718 */ sh     $t6, 0x114($sp)
/* 171C */ lh     $t5, 0x42($s0)
/* 1720 */ mtc1   $t5, $f18
/* 1724 */ nop
/* 1728 */ cvt.s.w $f8, $f18
/* 172C */ mul.s  $f16, $f8, $f0
/* 1730 */ trunc.w.s $f6, $f16
/* 1734 */ mfc1   $t7, $f6
/* 1738 */ nop
/* 173C */ sh     $t7, 0x112($sp)
/* 1740 */ lh     $t8, 0x40($s0)
/* 1744 */ mtc1   $t8, $f10
/* 1748 */ nop
/* 174C */ cvt.s.w $f4, $f10
/* 1750 */ mul.s  $f18, $f4, $f0
/* 1754 */ trunc.w.s $f8, $f18
/* 1758 */ mfc1   $t0, $f8
/* 175C */ jalr   $t9
/* 1760 */ sh     $t0, 0x110($sp)
/* 1764 */ lw     $gp, 0x74($sp)
/* 1768 */ sh     $zero, 0x114($sp)
.L176C:
/* 176C */ sh     $zero, 0x112($sp)
/* 1770 */ sh     $zero, 0x110($sp)
/* 1774 */ lw     $v0, 0x7C($s0)
/* 1778 */ sll    $t1, $v0, 5
/* 177C */ bltz   $t1, .L17EC
/* 1780 */ andi   $t2, $v0, 0x4
/* 1784 */ beqz   $t2, .L17C8
/* 1788 */ nop
/* 178C */ beql   $s3, $zero, .L17B4
/* 1790 */ lh     $t3, 0x40($s0)
/* 1794 */ lh     $t4, 0x0($s3)
/* 1798 */ sh     $t4, 0x110($sp)
/* 179C */ lh     $t6, 0x2($s3)
/* 17A0 */ sh     $t6, 0x112($sp)
/* 17A4 */ lh     $t5, 0x4($s3)
/* 17A8 */ b      .L17C8
/* 17AC */ sh     $t5, 0x114($sp)
/* 17B0 */ lh     $t3, 0x40($s0)
.L17B4:
/* 17B4 */ sh     $t3, 0x110($sp)
/* 17B8 */ lh     $t7, 0x42($s0)
/* 17BC */ sh     $t7, 0x112($sp)
/* 17C0 */ lh     $t8, 0x44($s0)
/* 17C4 */ sh     $t8, 0x114($sp)
.L17C8:
/* 17C8 */ beql   $s3, $zero, .L17F0
/* 17CC */ lwc1   $f16, 0x58($s0)
/* 17D0 */ lw     $v0, 0x30($s3)
/* 17D4 */ lh     $t9, 0x110($sp)
/* 17D8 */ beql   $v0, $zero, .L17F0
/* 17DC */ lwc1   $f16, 0x58($s0)
/* 17E0 */ lh     $t0, 0x0($v0)
/* 17E4 */ addu   $t1, $t9, $t0
/* 17E8 */ sh     $t1, 0x110($sp)
.L17EC:
/* 17EC */ lwc1   $f16, 0x58($s0)
.L17F0:
/* 17F0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 17F4 */ or     $a0, $fp, $zero
/* 17F8 */ swc1   $f16, 0xFC($sp)
/* 17FC */ lwc1   $f6, 0x5C($s0)
/* 1800 */ addiu  $a1, $sp, 0xFC
/* 1804 */ swc1   $f6, 0x100($sp)
/* 1808 */ lwc1   $f10, 0x60($s0)
/* 180C */ jalr   $t9
/* 1810 */ swc1   $f10, 0x104($sp)
/* 1814 */ swc1   $f22, 0xEC($sp)
/* 1818 */ swc1   $f22, 0xF0($sp)
/* 181C */ swc1   $f22, 0xF4($sp)
/* 1820 */ lw     $t2, 0x7C($s0)
/* 1824 */ lw     $gp, 0x74($sp)
/* 1828 */ andi   $t4, $t2, 0x1
/* 182C */ bnel   $t4, $zero, .L1890
/* 1830 */ lwc1   $f4, 0xFC($sp)
/* 1834 */ beql   $s3, $zero, .L185C
/* 1838 */ lwc1   $f16, 0x4C($s0)
/* 183C */ lwc1   $f4, 0x18($s3)
/* 1840 */ swc1   $f4, 0xEC($sp)
/* 1844 */ lwc1   $f18, 0x1C($s3)
/* 1848 */ swc1   $f18, 0xF0($sp)
/* 184C */ lwc1   $f8, 0x20($s3)
/* 1850 */ b      .L188C
/* 1854 */ swc1   $f8, 0xF4($sp)
/* 1858 */ lwc1   $f16, 0x4C($s0)
.L185C:
/* 185C */ swc1   $f16, 0xEC($sp)
/* 1860 */ lwc1   $f6, 0x50($s0)
/* 1864 */ swc1   $f6, 0xF0($sp)
/* 1868 */ lwc1   $f10, 0x54($s0)
/* 186C */ beqz   $s4, .L188C
/* 1870 */ swc1   $f10, 0xF4($sp)
/* 1874 */ lw     $t9, GOT_carrierSlotToWorld($gp)
/* 1878 */ addiu  $a0, $s0, 0x4C
/* 187C */ addiu  $a1, $sp, 0xEC
/* 1880 */ jalr   $t9
/* 1884 */ lb     $a2, 0x35($s4)
/* 1888 */ lw     $gp, 0x74($sp)
.L188C:
/* 188C */ lwc1   $f4, 0xFC($sp)
.L1890:
/* 1890 */ lwc1   $f18, 0xEC($sp)
/* 1894 */ lwc1   $f16, 0x100($sp)
/* 1898 */ lwc1   $f6, 0xF0($sp)
/* 189C */ add.s  $f8, $f4, $f18
/* 18A0 */ lwc1   $f18, 0xF4($sp)
/* 18A4 */ lwc1   $f4, 0x104($sp)
/* 18A8 */ add.s  $f10, $f16, $f6
/* 18AC */ swc1   $f24, 0x118($sp)
/* 18B0 */ sh     $zero, 0x114($sp)
/* 18B4 */ add.s  $f16, $f4, $f18
/* 18B8 */ sh     $zero, 0x112($sp)
/* 18BC */ sh     $zero, 0x110($sp)
/* 18C0 */ swc1   $f8, 0x11C($sp)
/* 18C4 */ swc1   $f10, 0x120($sp)
/* 18C8 */ swc1   $f16, 0x124($sp)
/* 18CC */ lw     $v0, 0x7C($s0)
/* 18D0 */ sll    $t6, $v0, 14
/* 18D4 */ bgez   $t6, .L1924
/* 18D8 */ sll    $t5, $v0, 5
/* 18DC */ bltzl  $t5, .L1928
/* 18E0 */ lhu    $t8, 0x84($s0)
/* 18E4 */ lw     $t3, 0x80($s0)
/* 18E8 */ lui    $at, 0x3000
/* 18EC */ and    $t7, $t3, $at
/* 18F0 */ bnel   $t7, $zero, .L1928
/* 18F4 */ lhu    $t8, 0x84($s0)
/* 18F8 */ lwc1   $f6, 0x4C($s0)
/* 18FC */ add.s  $f4, $f8, $f6
/* 1900 */ lwc1   $f8, 0x124($sp)
/* 1904 */ swc1   $f4, 0x11C($sp)
/* 1908 */ lwc1   $f18, 0x50($s0)
/* 190C */ add.s  $f16, $f10, $f18
/* 1910 */ swc1   $f16, 0x120($sp)
/* 1914 */ lwc1   $f6, 0x54($s0)
/* 1918 */ add.s  $f4, $f8, $f6
/* 191C */ swc1   $f4, 0x124($sp)
/* 1920 */ lw     $v0, 0x7C($s0)
.L1924:
/* 1924 */ lhu    $t8, 0x84($s0)
.L1928:
/* 1928 */ lui    $at, 0x4F80
/* 192C */ sll    $t9, $v0, 9
/* 1930 */ mtc1   $t8, $f10
/* 1934 */ bgez   $t8, .L1948
/* 1938 */ cvt.s.w $f18, $f10
/* 193C */ mtc1   $at, $f16
/* 1940 */ nop
/* 1944 */ add.s  $f18, $f18, $f16
.L1948:
/* 1948 */ mul.s  $f20, $f18, $f30
/* 194C */ bgezl  $t9, .L1994
/* 1950 */ swc1   $f20, 0x118($sp)
/* 1954 */ lw     $t9, GOT_mathRnd($gp)
/* 1958 */ addiu  $a0, $zero, 0x1
/* 195C */ addiu  $a1, $zero, 0xA
/* 1960 */ jalr   $t9
/* 1964 */ nop
/* 1968 */ lui    $at, 0x3F00
/* 196C */ mtc1   $at, $f8
/* 1970 */ mtc1   $v0, $f6
/* 1974 */ lw     $gp, 0x74($sp)
/* 1978 */ mul.s  $f0, $f20, $f8
/* 197C */ cvt.s.w $f4, $f6
/* 1980 */ div.s  $f10, $f0, $f4
/* 1984 */ add.s  $f16, $f10, $f0
/* 1988 */ b      .L1994
/* 198C */ swc1   $f16, 0x118($sp)
/* 1990 */ swc1   $f20, 0x118($sp)
.L1994:
/* 1994 */ lw     $t0, 0x7C($s0)
/* 1998 */ mfc1   $a3, $f24
/* 199C */ or     $a0, $s1, $zero
/* 19A0 */ sll    $t1, $t0, 5
/* 19A4 */ bltz   $t1, .L1A00
/* 19A8 */ or     $a2, $fp, $zero
/* 19AC */ sh     $zero, 0x114($sp)
/* 19B0 */ sh     $zero, 0x112($sp)
/* 19B4 */ lw     $v0, 0x7C($s0)
/* 19B8 */ sll    $t2, $v0, 6
/* 19BC */ bgez   $t2, .L19CC
/* 19C0 */ sll    $t4, $v0, 12
/* 19C4 */ b      .L1A00
/* 19C8 */ sh     $zero, 0x110($sp)
.L19CC:
/* 19CC */ bgezl  $t4, .L19F4
/* 19D0 */ lh     $t8, 0x0($s6)
/* 19D4 */ lh     $t6, 0x0($s6)
/* 19D8 */ lui    $t5, 0x1
/* 19DC */ subu   $t3, $t5, $t6
/* 19E0 */ sh     $t3, 0x110($sp)
/* 19E4 */ lh     $t7, 0x2($s6)
/* 19E8 */ b      .L1A00
/* 19EC */ sh     $t7, 0x112($sp)
/* 19F0 */ lh     $t8, 0x0($s6)
.L19F4:
/* 19F4 */ lui    $t9, 0x1
/* 19F8 */ subu   $t0, $t9, $t8
/* 19FC */ sh     $t0, 0x110($sp)
.L1A00:
/* 1A00 */ lwc1   $f18, 0xEC($sp)
/* 1A04 */ c.lt.s $f26, $f18
/* 1A08 */ nop
/* 1A0C */ bc1t   .L1A24
/* 1A10 */ nop
/* 1A14 */ c.lt.s $f18, $f28
/* 1A18 */ nop
/* 1A1C */ bc1fl  .L1A38
/* 1A20 */ lwc1   $f4, 0xF0($sp)
.L1A24:
/* 1A24 */ lw     $at, GOT_D_80092A70($gp)
/* 1A28 */ lwc1   $f8, 0x0($at)
/* 1A2C */ neg.s  $f6, $f8
/* 1A30 */ swc1   $f6, 0xEC($sp)
/* 1A34 */ lwc1   $f4, 0xF0($sp)
.L1A38:
/* 1A38 */ mtc1   $zero, $f8
/* 1A3C */ c.lt.s $f26, $f4
/* 1A40 */ nop
/* 1A44 */ bc1tl  .L1A60
/* 1A48 */ swc1   $f22, 0xF0($sp)
/* 1A4C */ c.lt.s $f4, $f28
/* 1A50 */ nop
/* 1A54 */ bc1fl  .L1A64
/* 1A58 */ lwc1   $f10, 0xF4($sp)
/* 1A5C */ swc1   $f22, 0xF0($sp)
.L1A60:
/* 1A60 */ lwc1   $f10, 0xF4($sp)
.L1A64:
/* 1A64 */ c.lt.s $f26, $f10
/* 1A68 */ nop
/* 1A6C */ bc1t   .L1A84
/* 1A70 */ nop
/* 1A74 */ c.lt.s $f10, $f28
/* 1A78 */ nop
/* 1A7C */ bc1f   .L1A94
/* 1A80 */ nop
.L1A84:
/* 1A84 */ lw     $at, GOT_D_80092A74($gp)
/* 1A88 */ lwc1   $f16, 0x0($at)
/* 1A8C */ neg.s  $f18, $f16
/* 1A90 */ swc1   $f18, 0xF4($sp)
.L1A94:
/* 1A94 */ lw     $t9, GOT_camPushTransform($gp)
/* 1A98 */ lw     $a1, 0x140($sp)
/* 1A9C */ swc1   $f8, 0x10($sp)
/* 1AA0 */ jalr   $t9
/* 1AA4 */ sw     $zero, 0x14($sp)
/* 1AA8 */ beqz   $s3, .L1AD4
/* 1AAC */ lw     $gp, 0x74($sp)
/* 1AB0 */ lw     $t1, 0x80($s0)
/* 1AB4 */ andi   $t2, $t1, 0x80
/* 1AB8 */ beql   $t2, $zero, .L1AD8
/* 1ABC */ lw     $v0, 0x80($s0)
/* 1AC0 */ lbu    $t4, 0x36($s3)
/* 1AC4 */ multu  $t4, $s2
/* 1AC8 */ mflo   $s2
/* 1ACC */ sra    $t5, $s2, 8
/* 1AD0 */ or     $s2, $t5, $zero
.L1AD4:
/* 1AD4 */ lw     $v0, 0x80($s0)
.L1AD8:
/* 1AD8 */ lui    $at, 0x100
/* 1ADC */ or     $a0, $s1, $zero
/* 1AE0 */ and    $t6, $v0, $at
/* 1AE4 */ beqz   $t6, .L1B0C
/* 1AE8 */ or     $v0, $t6, $zero
/* 1AEC */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1AF0 */ lbu    $a1, 0xCF($sp)
/* 1AF4 */ lbu    $a2, 0xCE($sp)
/* 1AF8 */ lbu    $a3, 0xCD($sp)
/* 1AFC */ jalr   $t9
/* 1B00 */ sw     $s2, 0x10($sp)
/* 1B04 */ b      .L1B54
/* 1B08 */ lw     $gp, 0x74($sp)
.L1B0C:
/* 1B0C */ beqz   $v0, .L1B38
/* 1B10 */ or     $a0, $s1, $zero
/* 1B14 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1B18 */ or     $a0, $s1, $zero
/* 1B1C */ lbu    $a1, 0xCB($sp)
/* 1B20 */ lbu    $a2, 0xC9($sp)
/* 1B24 */ lbu    $a3, 0xC7($sp)
/* 1B28 */ jalr   $t9
/* 1B2C */ sw     $s2, 0x10($sp)
/* 1B30 */ b      .L1B54
/* 1B34 */ lw     $gp, 0x74($sp)
.L1B38:
/* 1B38 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 1B3C */ addiu  $a1, $zero, 0xFF
/* 1B40 */ addiu  $a2, $zero, 0xFF
/* 1B44 */ addiu  $a3, $zero, 0xFF
/* 1B48 */ jalr   $t9
/* 1B4C */ sw     $s2, 0x10($sp)
/* 1B50 */ lw     $gp, 0x74($sp)
.L1B54:
/* 1B54 */ lw     $v0, 0x0($s1)
/* 1B58 */ lui    $t7, 0x20
/* 1B5C */ ori    $t7, $t7, 0x5
/* 1B60 */ lui    $t3, 0xD900
/* 1B64 */ sw     $t3, 0x0($v0)
/* 1B68 */ sw     $t7, 0x4($v0)
/* 1B6C */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 1B70 */ or     $a0, $s1, $zero
/* 1B74 */ jalr   $t9
/* 1B78 */ nop
/* 1B7C */ lw     $gp, 0x74($sp)
/* 1B80 */ or     $a0, $s1, $zero
/* 1B84 */ lw     $a1, 0xD4($sp)
/* 1B88 */ lw     $t9, GOT_texSetup($gp)
/* 1B8C */ or     $a2, $zero, $zero
/* 1B90 */ or     $a3, $zero, $zero
/* 1B94 */ sw     $zero, 0x10($sp)
/* 1B98 */ sw     $zero, 0x14($sp)
/* 1B9C */ jalr   $t9
/* 1BA0 */ sw     $zero, 0x18($sp)
/* 1BA4 */ lw     $v0, 0x80($s0)
/* 1BA8 */ lw     $gp, 0x74($sp)
/* 1BAC */ andi   $t9, $v0, 0x40
/* 1BB0 */ beqz   $t9, .L1CDC
/* 1BB4 */ andi   $t5, $v0, 0x20
/* 1BB8 */ andi   $t8, $v0, 0x20
/* 1BBC */ beqz   $t8, .L1BF8
/* 1BC0 */ lui    $t2, 0xFC62
/* 1BC4 */ lw     $v0, 0x0($s1)
/* 1BC8 */ lui    $t0, 0xFC62
/* 1BCC */ lui    $t1, 0xFF0F
/* 1BD0 */ ori    $t1, $t1, 0xFDFF
/* 1BD4 */ ori    $t0, $t0, 0x7E03
/* 1BD8 */ sw     $t0, 0x0($v0)
/* 1BDC */ sw     $t1, 0x4($v0)
/* 1BE0 */ lw     $t9, GOT_dlSetCombine($gp)
/* 1BE4 */ or     $a0, $s1, $zero
/* 1BE8 */ jalr   $t9
/* 1BEC */ nop
/* 1BF0 */ b      .L1C24
/* 1BF4 */ lw     $gp, 0x74($sp)
.L1BF8:
/* 1BF8 */ lw     $v0, 0x0($s1)
/* 1BFC */ lui    $t4, 0xFF0F
/* 1C00 */ ori    $t4, $t4, 0xFFFF
/* 1C04 */ ori    $t2, $t2, 0xEA03
/* 1C08 */ sw     $t2, 0x0($v0)
/* 1C0C */ sw     $t4, 0x4($v0)
/* 1C10 */ lw     $t9, GOT_dlSetCombine($gp)
/* 1C14 */ or     $a0, $s1, $zero
/* 1C18 */ jalr   $t9
/* 1C1C */ nop
/* 1C20 */ lw     $gp, 0x74($sp)
.L1C24:
/* 1C24 */ lw     $t5, 0x7C($s0)
/* 1C28 */ lui    $t3, 0xEF10
/* 1C2C */ ori    $t3, $t3, 0xC80
/* 1C30 */ andi   $t6, $t5, 0x10
/* 1C34 */ beql   $t6, $zero, .L1C6C
/* 1C38 */ lw     $t9, 0x80($s0)
/* 1C3C */ lw     $v0, 0x0($s1)
/* 1C40 */ lui    $t7, 0x10
/* 1C44 */ ori    $t7, $t7, 0x4340
/* 1C48 */ sw     $t7, 0x4($v0)
/* 1C4C */ sw     $t3, 0x0($v0)
/* 1C50 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 1C54 */ or     $a0, $s1, $zero
/* 1C58 */ jalr   $t9
/* 1C5C */ nop
/* 1C60 */ b      .L1DF8
/* 1C64 */ lw     $gp, 0x74($sp)
/* 1C68 */ lw     $t9, 0x80($s0)
.L1C6C:
/* 1C6C */ lui    $t2, 0xEF10
/* 1C70 */ lui    $t0, 0xEF10
/* 1C74 */ and    $t8, $t9, $s7
/* 1C78 */ beqz   $t8, .L1CB0
/* 1C7C */ ori    $t2, $t2, 0xC80
/* 1C80 */ lw     $v0, 0x0($s1)
/* 1C84 */ lui    $t1, 0x10
/* 1C88 */ ori    $t1, $t1, 0x4B54
/* 1C8C */ ori    $t0, $t0, 0xC80
/* 1C90 */ sw     $t0, 0x0($v0)
/* 1C94 */ sw     $t1, 0x4($v0)
/* 1C98 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 1C9C */ or     $a0, $s1, $zero
/* 1CA0 */ jalr   $t9
/* 1CA4 */ nop
/* 1CA8 */ b      .L1DF8
/* 1CAC */ lw     $gp, 0x74($sp)
.L1CB0:
/* 1CB0 */ lw     $v0, 0x0($s1)
/* 1CB4 */ lui    $t4, 0x10
/* 1CB8 */ ori    $t4, $t4, 0x4B50
/* 1CBC */ sw     $t4, 0x4($v0)
/* 1CC0 */ sw     $t2, 0x0($v0)
/* 1CC4 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 1CC8 */ or     $a0, $s1, $zero
/* 1CCC */ jalr   $t9
/* 1CD0 */ nop
/* 1CD4 */ b      .L1DF8
/* 1CD8 */ lw     $gp, 0x74($sp)
.L1CDC:
/* 1CDC */ beqz   $t5, .L1D18
/* 1CE0 */ lui    $t7, 0xFC12
/* 1CE4 */ lw     $v0, 0x0($s1)
/* 1CE8 */ lui    $t6, 0xFC12
/* 1CEC */ lui    $t3, 0xFF0F
/* 1CF0 */ ori    $t3, $t3, 0xF3FF
/* 1CF4 */ ori    $t6, $t6, 0x7E03
/* 1CF8 */ sw     $t6, 0x0($v0)
/* 1CFC */ sw     $t3, 0x4($v0)
/* 1D00 */ lw     $t9, GOT_dlSetCombine($gp)
/* 1D04 */ or     $a0, $s1, $zero
/* 1D08 */ jalr   $t9
/* 1D0C */ nop
/* 1D10 */ b      .L1D44
/* 1D14 */ lw     $gp, 0x74($sp)
.L1D18:
/* 1D18 */ lw     $v0, 0x0($s1)
/* 1D1C */ lui    $t9, 0xFF0F
/* 1D20 */ ori    $t9, $t9, 0xF3FF
/* 1D24 */ ori    $t7, $t7, 0xFE03
/* 1D28 */ sw     $t7, 0x0($v0)
/* 1D2C */ sw     $t9, 0x4($v0)
/* 1D30 */ lw     $t9, GOT_dlSetCombine($gp)
/* 1D34 */ or     $a0, $s1, $zero
/* 1D38 */ jalr   $t9
/* 1D3C */ nop
/* 1D40 */ lw     $gp, 0x74($sp)
.L1D44:
/* 1D44 */ lw     $t8, 0x7C($s0)
/* 1D48 */ lui    $t1, 0xEF18
/* 1D4C */ ori    $t1, $t1, 0x2C80
/* 1D50 */ andi   $t0, $t8, 0x10
/* 1D54 */ beql   $t0, $zero, .L1D8C
/* 1D58 */ lw     $t4, 0x80($s0)
/* 1D5C */ lw     $v0, 0x0($s1)
/* 1D60 */ lui    $t2, 0x10
/* 1D64 */ ori    $t2, $t2, 0x4340
/* 1D68 */ sw     $t2, 0x4($v0)
/* 1D6C */ sw     $t1, 0x0($v0)
/* 1D70 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 1D74 */ or     $a0, $s1, $zero
/* 1D78 */ jalr   $t9
/* 1D7C */ nop
/* 1D80 */ b      .L1DF8
/* 1D84 */ lw     $gp, 0x74($sp)
/* 1D88 */ lw     $t4, 0x80($s0)
.L1D8C:
/* 1D8C */ lui    $t7, 0xEF18
/* 1D90 */ lui    $t6, 0xEF18
/* 1D94 */ and    $t5, $t4, $s7
/* 1D98 */ beqz   $t5, .L1DD0
/* 1D9C */ ori    $t7, $t7, 0x2C80
/* 1DA0 */ lw     $v0, 0x0($s1)
/* 1DA4 */ lui    $t3, 0x10
/* 1DA8 */ ori    $t3, $t3, 0x4B54
/* 1DAC */ ori    $t6, $t6, 0x2C80
/* 1DB0 */ sw     $t6, 0x0($v0)
/* 1DB4 */ sw     $t3, 0x4($v0)
/* 1DB8 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 1DBC */ or     $a0, $s1, $zero
/* 1DC0 */ jalr   $t9
/* 1DC4 */ nop
/* 1DC8 */ b      .L1DF8
/* 1DCC */ lw     $gp, 0x74($sp)
.L1DD0:
/* 1DD0 */ lw     $v0, 0x0($s1)
/* 1DD4 */ lui    $t9, 0x10
/* 1DD8 */ ori    $t9, $t9, 0x4B50
/* 1DDC */ sw     $t9, 0x4($v0)
/* 1DE0 */ sw     $t7, 0x0($v0)
/* 1DE4 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 1DE8 */ or     $a0, $s1, $zero
/* 1DEC */ jalr   $t9
/* 1DF0 */ nop
/* 1DF4 */ lw     $gp, 0x74($sp)
.L1DF8:
/* 1DF8 */ lw     $v0, 0x0($s1)
/* 1DFC */ lui    $t0, 0x100
/* 1E00 */ lui    $at, 0x8000
/* 1E04 */ addiu  $t8, $v0, 0x8
/* 1E08 */ sw     $t8, 0x0($s1)
/* 1E0C */ addu   $t1, $s0, $at
/* 1E10 */ ori    $t0, $t0, 0x4008
/* 1E14 */ sw     $t0, 0x0($v0)
/* 1E18 */ sw     $t1, 0x4($v0)
/* 1E1C */ lw     $t9, GOT_dlTriangles($gp)
/* 1E20 */ lw     $a1, GOT_data($gp)
/* 1E24 */ or     $a0, $s1, $zero
/* 1E28 */ addiu  $a2, $zero, 0x2
/* 1E2C */ jalr   $t9
/* 1E30 */ addiu  $a1, $a1, %lo(data_70)
/* 1E34 */ lw     $gp, 0x74($sp)
.L1E38:
/* 1E38 */ addiu  $s5, $s5, 0x1
.L1E3C:
/* 1E3C */ addiu  $at, $zero, 0x1E
/* 1E40 */ bnel   $s5, $at, .L12EC
/* 1E44 */ lhu    $t4, 0x11A($s0)
/* 1E48 */ lw     $v0, 0x12C($sp)
.L1E4C:
/* 1E4C */ addiu  $at, $zero, 0x1E
/* 1E50 */ addiu  $v0, $v0, 0x1
/* 1E54 */ bne    $v0, $at, .L121C
/* 1E58 */ sw     $v0, 0x12C($sp)
/* 1E5C */ lw     $t9, GOT_lightSetPrimColour($gp)
/* 1E60 */ or     $a0, $s1, $zero
/* 1E64 */ jalr   $t9
/* 1E68 */ nop
/* 1E6C */ lw     $gp, 0x74($sp)
/* 1E70 */ lw     $s0, GOT_data($gp)
/* 1E74 */ addiu  $s0, $s0, %lo(data_68)
/* 1E78 */ lbu    $t2, 0x0($s0)
/* 1E7C */ beql   $t2, $zero, .L1EA4
/* 1E80 */ or     $v0, $zero, $zero
/* 1E84 */ lw     $t9, GOT_text($gp)
/* 1E88 */ or     $a0, $s1, $zero
/* 1E8C */ addiu  $t9, $t9, %lo(expgfxAgeTextures)
/* 1E90 */ jalr   $t9
/* 1E94 */ nop
/* 1E98 */ lw     $gp, 0x74($sp)
/* 1E9C */ sb     $zero, 0x0($s0)
/* 1EA0 */ or     $v0, $zero, $zero
.L1EA4:
/* 1EA4 */ lw     $ra, 0x7C($sp)
/* 1EA8 */ ldc1   $f20, 0x20($sp)
/* 1EAC */ ldc1   $f22, 0x28($sp)
/* 1EB0 */ ldc1   $f24, 0x30($sp)
/* 1EB4 */ ldc1   $f26, 0x38($sp)
/* 1EB8 */ ldc1   $f28, 0x40($sp)
/* 1EBC */ ldc1   $f30, 0x48($sp)
/* 1EC0 */ lw     $s0, 0x54($sp)
/* 1EC4 */ lw     $s1, 0x58($sp)
/* 1EC8 */ lw     $s2, 0x5C($sp)
/* 1ECC */ lw     $s3, 0x60($sp)
/* 1ED0 */ lw     $s4, 0x64($sp)
/* 1ED4 */ lw     $s5, 0x68($sp)
/* 1ED8 */ lw     $s6, 0x6C($sp)
/* 1EDC */ lw     $s7, 0x70($sp)
/* 1EE0 */ lw     $fp, 0x78($sp)
/* 1EE4 */ jr     $ra
/* 1EE8 */ addiu  $sp, $sp, 0x138

# does nothing
# export 7
glabel expgfxEmptyExport7
/* 1EEC */ jr     $ra
/* 1EF0 */ nop

# does nothing, four arguments
# export 8
glabel expgfxEmptyExport8
/* 1EF4 */ sw     $a0, 0x0($sp)
/* 1EF8 */ sw     $a1, 0x4($sp)
/* 1EFC */ sw     $a2, 0x8($sp)
/* 1F00 */ sw     $a3, 0xC($sp)
/* 1F04 */ jr     $ra
/* 1F08 */ nop

# only calls expgfxFreeObject, the same as export 5
# export 9
glabel expgfxFreeObjectExport9
/* 1F0C */ lui    $gp, 0x0
/* 1F10 */ ori    $gp, $gp, 0x0
/* 1F14 */ nop
/* 1F18 */ addiu  $sp, $sp, -0x20
/* 1F1C */ sw     $ra, 0x1C($sp)
/* 1F20 */ sw     $gp, 0x18($sp)
/* 1F24 */ lw     $t9, GOT_expgfxFreeObject($gp)
/* 1F28 */ jalr   $t9
/* 1F2C */ nop
/* 1F30 */ lw     $gp, 0x18($sp)
/* 1F34 */ lw     $ra, 0x1C($sp)
/* 1F38 */ addiu  $sp, $sp, 0x20
/* 1F3C */ jr     $ra
/* 1F40 */ nop

# Does an object have particles that are drawn before (1), after (2) or both (3)?
# export 10
glabel expgfxObjectOrder
/* 1F44 */ lui    $gp, 0x0
/* 1F48 */ ori    $gp, $gp, 0x0
/* 1F4C */ nop
/* 1F50 */ lw     $a1, GOT_data($gp)
/* 1F54 */ or     $v1, $zero, $zero
/* 1F58 */ or     $v0, $zero, $zero
/* 1F5C */ addiu  $a1, $a1, %lo(data_64)
/* 1F60 */ lw     $t1, GOT_data($gp)
/* 1F64 */ lw     $t0, GOT_bss($gp)
/* 1F68 */ lw     $a3, GOT_bss($gp)
/* 1F6C */ sb     $zero, 0x0($a1)
/* 1F70 */ addiu  $t5, $zero, 0x2
/* 1F74 */ addiu  $t4, $zero, 0x1
/* 1F78 */ addiu  $t3, $zero, 0x1
/* 1F7C */ addiu  $t2, $zero, 0x2
/* 1F80 */ addiu  $a2, $zero, 0xD4
/* 1F84 */ addiu  $t1, $t1, %lo(data_3C)
/* 1F88 */ addiu  $t0, $t0, %lo(bss_110)
/* 1F8C */ addiu  $a3, $a3, %lo(bss_118)
/* 1F90 */ lh     $t6, 0x46($a0)
.L1F94:
/* 1F94 */ sll    $t7, $v0, 2
/* 1F98 */ addu   $t8, $a3, $t7
/* 1F9C */ beql   $a2, $t6, .L1FB8
/* 1FA0 */ lw     $t8, 0x0($t0)
/* 1FA4 */ lw     $t9, 0x0($t8)
/* 1FA8 */ addu   $t6, $t1, $v0
/* 1FAC */ bnel   $a0, $t9, .L2014
/* 1FB0 */ sb     $zero, 0x0($t6)
/* 1FB4 */ lw     $t8, 0x0($t0)
.L1FB8:
/* 1FB8 */ addiu  $t6, $zero, 0x1
/* 1FBC */ sllv   $t7, $t6, $v0
/* 1FC0 */ and    $t9, $t7, $t8
/* 1FC4 */ beqz   $t9, .L1FF0
/* 1FC8 */ addu   $t8, $t1, $v0
/* 1FCC */ addu   $t6, $t1, $v0
/* 1FD0 */ bne    $v1, $t3, .L1FE0
/* 1FD4 */ sb     $t2, 0x0($t6)
/* 1FD8 */ b      .L2014
/* 1FDC */ addiu  $v1, $zero, 0x3
.L1FE0:
/* 1FE0 */ sll    $v1, $t5, 24
/* 1FE4 */ sra    $t7, $v1, 24
/* 1FE8 */ b      .L2014
/* 1FEC */ or     $v1, $t7, $zero
.L1FF0:
/* 1FF0 */ bne    $v1, $t5, .L2000
/* 1FF4 */ sb     $t4, 0x0($t8)
/* 1FF8 */ b      .L2014
/* 1FFC */ addiu  $v1, $zero, 0x3
.L2000:
/* 2000 */ sll    $v1, $t3, 24
/* 2004 */ sra    $t9, $v1, 24
/* 2008 */ b      .L2014
/* 200C */ or     $v1, $t9, $zero
/* 2010 */ sb     $zero, 0x0($t6)
.L2014:
/* 2014 */ addiu  $v0, $v0, 0x1
/* 2018 */ sll    $t7, $v0, 16
/* 201C */ sra    $v0, $t7, 16
/* 2020 */ slti   $at, $v0, 0x1E
/* 2024 */ bnel   $at, $zero, .L1F94
/* 2028 */ lh     $t6, 0x46($a0)
/* 202C */ lh     $t9, 0x46($a0)
/* 2030 */ addiu  $at, $zero, 0x178
/* 2034 */ or     $v0, $v1, $zero
/* 2038 */ bne    $t9, $at, .L2058
/* 203C */ nop
/* 2040 */ lw     $t6, GOT_data($gp)
/* 2044 */ addiu  $at, $zero, -0x1
/* 2048 */ lh     $t6, %lo(data_38+2)($t6)
/* 204C */ beq    $t6, $at, .L2058
/* 2050 */ nop
/* 2054 */ sb     $t4, 0x0($a1)
.L2058:
/* 2058 */ jr     $ra
/* 205C */ nop

# Finds or adds the entry for texture and object that several particles share.
glabel expgfxFindSource
/* 2060 */ lui    $gp, 0x0
/* 2064 */ ori    $gp, $gp, 0x0
/* 2068 */ nop
/* 206C */ addiu  $sp, $sp, -0x8
/* 2070 */ sw     $s0, 0x4($sp)
/* 2074 */ or     $s0, $a0, $zero
/* 2078 */ lw     $a3, GOT_bss($gp)
/* 207C */ or     $v1, $zero, $zero
/* 2080 */ addiu  $a3, $a3, %lo(bss_190)
.L2084:
/* 2084 */ lhu    $a0, 0xC($a3)
/* 2088 */ beql   $a0, $zero, .L20E0
/* 208C */ addiu  $v1, $v1, 0x1
/* 2090 */ lw     $t6, 0x8($a3)
/* 2094 */ bnel   $s0, $t6, .L20E0
/* 2098 */ addiu  $v1, $v1, 0x1
/* 209C */ lw     $t7, 0x0($a3)
/* 20A0 */ bnel   $a1, $t7, .L20E0
/* 20A4 */ addiu  $v1, $v1, 0x1
/* 20A8 */ lw     $t8, 0x4($a3)
/* 20AC */ bne    $a2, $t8, .L20DC
/* 20B0 */ ori    $at, $zero, 0xFFFF
/* 20B4 */ slt    $at, $a0, $at
/* 20B8 */ bnez   $at, .L20C8
/* 20BC */ sll    $v0, $v1, 16
/* 20C0 */ b      .L2248
/* 20C4 */ addiu  $v0, $zero, -0x1
.L20C8:
/* 20C8 */ addiu  $t9, $a0, 0x1
/* 20CC */ sra    $t0, $v0, 16
/* 20D0 */ sh     $t9, 0xC($a3)
/* 20D4 */ b      .L2248
/* 20D8 */ or     $v0, $t0, $zero
.L20DC:
/* 20DC */ addiu  $v1, $v1, 0x1
.L20E0:
/* 20E0 */ slti   $at, $v1, 0x1E
/* 20E4 */ bnez   $at, .L2084
/* 20E8 */ addiu  $a3, $a3, 0x10
/* 20EC */ lw     $t1, GOT_bss($gp)
/* 20F0 */ lhu    $t1, %lo(bss_19C)($t1)
/* 20F4 */ bnez   $t1, .L2128
/* 20F8 */ nop
/* 20FC */ lw     $at, GOT_bss($gp)
/* 2100 */ addiu  $t2, $zero, 0x1
/* 2104 */ or     $v0, $zero, $zero
/* 2108 */ sh     $t2, %lo(bss_19C)($at)
/* 210C */ lw     $at, GOT_bss($gp)
/* 2110 */ sw     $s0, %lo(bss_198)($at)
/* 2114 */ lw     $at, GOT_bss($gp)
/* 2118 */ sw     $a1, %lo(bss_190)($at)
/* 211C */ lw     $at, GOT_bss($gp)
/* 2120 */ b      .L2248
/* 2124 */ sw     $a2, %lo(bss_194)($at)
.L2128:
/* 2128 */ lw     $t3, GOT_bss($gp)
/* 212C */ lhu    $t3, %lo(bss_1AC)($t3)
/* 2130 */ bnez   $t3, .L2164
/* 2134 */ nop
/* 2138 */ lw     $at, GOT_bss($gp)
/* 213C */ addiu  $t4, $zero, 0x1
/* 2140 */ addiu  $v0, $zero, 0x1
/* 2144 */ sh     $t4, %lo(bss_1AC)($at)
/* 2148 */ lw     $at, GOT_bss($gp)
/* 214C */ sw     $s0, %lo(bss_1A8)($at)
/* 2150 */ lw     $at, GOT_bss($gp)
/* 2154 */ sw     $a1, %lo(bss_1A0)($at)
/* 2158 */ lw     $at, GOT_bss($gp)
/* 215C */ b      .L2248
/* 2160 */ sw     $a2, %lo(bss_1A4)($at)
.L2164:
/* 2164 */ lw     $a3, GOT_bss($gp)
/* 2168 */ addiu  $v1, $zero, 0x2
/* 216C */ addiu  $v0, $zero, 0x1E
/* 2170 */ addiu  $a3, $a3, %lo(bss_1B0)
.L2174:
/* 2174 */ lhu    $t5, 0xC($a3)
/* 2178 */ bnel   $t5, $zero, .L21A8
/* 217C */ lhu    $t8, 0x1C($a3)
/* 2180 */ sll    $v0, $v1, 16
/* 2184 */ addiu  $t6, $zero, 0x1
/* 2188 */ sra    $t7, $v0, 16
/* 218C */ sh     $t6, 0xC($a3)
/* 2190 */ sw     $s0, 0x8($a3)
/* 2194 */ sw     $a1, 0x0($a3)
/* 2198 */ sw     $a2, 0x4($a3)
/* 219C */ b      .L2248
/* 21A0 */ or     $v0, $t7, $zero
/* 21A4 */ lhu    $t8, 0x1C($a3)
.L21A8:
/* 21A8 */ bnel   $t8, $zero, .L21D8
/* 21AC */ lhu    $t2, 0x2C($a3)
/* 21B0 */ addiu  $v0, $v1, 0x1
/* 21B4 */ sll    $t0, $v0, 16
/* 21B8 */ addiu  $t9, $zero, 0x1
/* 21BC */ sh     $t9, 0x1C($a3)
/* 21C0 */ sra    $v0, $t0, 16
/* 21C4 */ sw     $s0, 0x18($a3)
/* 21C8 */ sw     $a1, 0x10($a3)
/* 21CC */ b      .L2248
/* 21D0 */ sw     $a2, 0x14($a3)
/* 21D4 */ lhu    $t2, 0x2C($a3)
.L21D8:
/* 21D8 */ bnel   $t2, $zero, .L2208
/* 21DC */ lhu    $t6, 0x3C($a3)
/* 21E0 */ addiu  $v0, $v1, 0x2
/* 21E4 */ sll    $t4, $v0, 16
/* 21E8 */ addiu  $t3, $zero, 0x1
/* 21EC */ sh     $t3, 0x2C($a3)
/* 21F0 */ sra    $v0, $t4, 16
/* 21F4 */ sw     $s0, 0x28($a3)
/* 21F8 */ sw     $a1, 0x20($a3)
/* 21FC */ b      .L2248
/* 2200 */ sw     $a2, 0x24($a3)
/* 2204 */ lhu    $t6, 0x3C($a3)
.L2208:
/* 2208 */ bnel   $t6, $zero, .L223C
/* 220C */ addiu  $v1, $v1, 0x4
/* 2210 */ addiu  $v0, $v1, 0x3
/* 2214 */ sll    $t8, $v0, 16
/* 2218 */ sra    $t9, $t8, 16
/* 221C */ addiu  $t7, $zero, 0x1
/* 2220 */ sh     $t7, 0x3C($a3)
/* 2224 */ or     $v0, $t9, $zero
/* 2228 */ sw     $s0, 0x38($a3)
/* 222C */ sw     $a1, 0x30($a3)
/* 2230 */ b      .L2248
/* 2234 */ sw     $a2, 0x34($a3)
/* 2238 */ addiu  $v1, $v1, 0x4
.L223C:
/* 223C */ bne    $v1, $v0, .L2174
/* 2240 */ addiu  $a3, $a3, 0x40
/* 2244 */ addiu  $v0, $zero, -0x1
.L2248:
/* 2248 */ lw     $s0, 0x4($sp)
/* 224C */ jr     $ra
/* 2250 */ addiu  $sp, $sp, 0x8

# Takes one user off such an entry.
glabel expgfxFreeSource
/* 2254 */ lui    $gp, 0x0
/* 2258 */ ori    $gp, $gp, 0x0
/* 225C */ nop
/* 2260 */ sw     $a0, 0x0($sp)
/* 2264 */ andi   $t6, $a0, 0xFF
/* 2268 */ or     $a0, $t6, $zero
/* 226C */ lw     $t8, GOT_bss($gp)
/* 2270 */ sll    $t7, $a0, 4
/* 2274 */ addiu  $t8, $t8, %lo(bss_190)
/* 2278 */ addu   $v0, $t7, $t8
/* 227C */ lhu    $v1, 0xC($v0)
/* 2280 */ beqz   $v1, .L2290
/* 2284 */ nop
/* 2288 */ addiu  $t9, $v1, -0x1
/* 228C */ sh     $t9, 0xC($v0)
.L2290:
/* 2290 */ jr     $ra
/* 2294 */ nop

# Moves all particles: speed, pull, bounce, following, life time and end effects.
glabel expgfxUpdate
/* 2298 */ lui    $gp, 0x0
/* 229C */ ori    $gp, $gp, 0x0
/* 22A0 */ nop
/* 22A4 */ addiu  $sp, $sp, -0x150
/* 22A8 */ sdc1   $f28, 0x38($sp)
/* 22AC */ sdc1   $f22, 0x20($sp)
/* 22B0 */ lui    $at, 0x3F80
/* 22B4 */ mtc1   $at, $f28
/* 22B8 */ mtc1   $zero, $f22
/* 22BC */ sw     $ra, 0x74($sp)
/* 22C0 */ sw     $fp, 0x70($sp)
/* 22C4 */ sw     $gp, 0x6C($sp)
/* 22C8 */ sw     $s7, 0x68($sp)
/* 22CC */ sw     $s6, 0x64($sp)
/* 22D0 */ sw     $s5, 0x60($sp)
/* 22D4 */ sw     $s4, 0x5C($sp)
/* 22D8 */ sw     $s3, 0x58($sp)
/* 22DC */ sw     $s2, 0x54($sp)
/* 22E0 */ sw     $s1, 0x50($sp)
/* 22E4 */ sw     $s0, 0x4C($sp)
/* 22E8 */ sdc1   $f30, 0x40($sp)
/* 22EC */ sdc1   $f26, 0x30($sp)
/* 22F0 */ sdc1   $f24, 0x28($sp)
/* 22F4 */ sdc1   $f20, 0x18($sp)
/* 22F8 */ sw     $a0, 0x150($sp)
/* 22FC */ sw     $a1, 0x154($sp)
/* 2300 */ sw     $a2, 0x158($sp)
/* 2304 */ lw     $t6, 0x154($sp)
/* 2308 */ lw     $t9, GOT_objGetPlayer($gp)
/* 230C */ mov.s  $f20, $f28
/* 2310 */ mtc1   $t6, $f4
/* 2314 */ swc1   $f22, 0xF8($sp)
/* 2318 */ swc1   $f22, 0xF4($sp)
/* 231C */ cvt.s.w $f6, $f4
/* 2320 */ jalr   $t9
/* 2324 */ swc1   $f6, 0x11C($sp)
/* 2328 */ lw     $gp, 0x6C($sp)
/* 232C */ sw     $v0, 0xAC($sp)
/* 2330 */ lw     $t9, GOT_objGetSidekick($gp)
/* 2334 */ jalr   $t9
/* 2338 */ nop
/* 233C */ lw     $gp, 0x6C($sp)
/* 2340 */ sw     $v0, 0xA8($sp)
/* 2344 */ lw     $t9, GOT_camGetView($gp)
/* 2348 */ jalr   $t9
/* 234C */ nop
/* 2350 */ beqz   $v0, .L2370
/* 2354 */ lw     $gp, 0x6C($sp)
/* 2358 */ lwc1   $f8, 0x44($v0)
/* 235C */ swc1   $f8, 0xCC($sp)
/* 2360 */ lwc1   $f10, 0x48($v0)
/* 2364 */ swc1   $f10, 0xD0($sp)
/* 2368 */ lwc1   $f16, 0x4C($v0)
/* 236C */ swc1   $f16, 0xD4($sp)
.L2370:
/* 2370 */ lw     $t7, 0xA8($sp)
/* 2374 */ beql   $t7, $zero, .L23A0
/* 2378 */ lw     $a0, 0xAC($sp)
/* 237C */ lw     $t8, 0x68($t7)
/* 2380 */ or     $a0, $t7, $zero
/* 2384 */ lw     $t9, 0x0($t8)
/* 2388 */ lw     $t9, 0x30($t9)
/* 238C */ jalr   $t9
/* 2390 */ nop
/* 2394 */ lw     $gp, 0x6C($sp)
/* 2398 */ swc1   $f0, 0xF8($sp)
/* 239C */ lw     $a0, 0xAC($sp)
.L23A0:
/* 23A0 */ beqz   $a0, .L23C4
/* 23A4 */ nop
/* 23A8 */ lw     $t0, 0x68($a0)
/* 23AC */ lw     $t1, 0x0($t0)
/* 23B0 */ lw     $t9, 0xE4($t1)
/* 23B4 */ jalr   $t9
/* 23B8 */ nop
/* 23BC */ lw     $gp, 0x6C($sp)
/* 23C0 */ swc1   $f0, 0xF4($sp)
.L23C4:
/* 23C4 */ lw     $at, GOT_ro($gp)
/* 23C8 */ sh     $zero, 0x14E($sp)
/* 23CC */ lwc1   $f30, %lo(ro_134)($at)
/* 23D0 */ lui    $at, 0x3F00
/* 23D4 */ mtc1   $at, $f26
/* 23D8 */ lw     $at, GOT_ro($gp)
/* 23DC */ lwc1   $f24, %lo(ro_138)($at)
.L23E0:
/* 23E0 */ lw     $t3, GOT_bss($gp)
/* 23E4 */ lh     $t2, 0x14E($sp)
/* 23E8 */ lh     $v0, 0x14E($sp)
/* 23EC */ addiu  $t3, $t3, %lo(bss_F0)
/* 23F0 */ addu   $t4, $t2, $t3
/* 23F4 */ lb     $t5, 0x0($t4)
/* 23F8 */ beql   $t5, $zero, .L4624
/* 23FC */ lh     $t8, 0x14E($sp)
/* 2400 */ lw     $t7, GOT_bss($gp)
/* 2404 */ lw     $t0, GOT_bss($gp)
/* 2408 */ sll    $t6, $v0, 2
/* 240C */ addiu  $t7, $t7, %lo(bss_0)
/* 2410 */ addu   $t8, $t6, $t7
/* 2414 */ lw     $s1, 0x0($t8)
/* 2418 */ addiu  $t0, $t0, %lo(bss_78)
/* 241C */ addu   $t1, $t6, $t0
/* 2420 */ sw     $t1, 0x94($sp)
/* 2424 */ sh     $zero, 0x14C($sp)
/* 2428 */ addiu  $s1, $s1, -0x90
.L242C:
/* 242C */ lw     $t9, 0x94($sp)
/* 2430 */ lh     $t3, 0x14C($sp)
/* 2434 */ addiu  $t4, $zero, 0x1
/* 2438 */ lw     $t2, 0x0($t9)
/* 243C */ sllv   $t5, $t4, $t3
/* 2440 */ addiu  $s1, $s1, 0x90
/* 2444 */ and    $t6, $t2, $t5
/* 2448 */ beql   $t6, $zero, .L4608
/* 244C */ lh     $t6, 0x14C($sp)
/* 2450 */ lh     $t7, 0x26($s1)
/* 2454 */ addiu  $at, $zero, -0x1
/* 2458 */ beql   $t7, $at, .L4608
/* 245C */ lh     $t6, 0x14C($sp)
/* 2460 */ lhu    $t8, 0x8A($s1)
/* 2464 */ lw     $t9, GOT_bss($gp)
/* 2468 */ lbu    $t4, 0x8B($s1)
/* 246C */ srl    $t0, $t8, 9
/* 2470 */ sll    $t1, $t0, 4
/* 2474 */ addiu  $t9, $t9, %lo(bss_190)
/* 2478 */ addu   $v0, $t1, $t9
/* 247C */ andi   $t2, $t4, 0xFFFE
/* 2480 */ lw     $s4, 0x0($v0)
/* 2484 */ lw     $s0, 0x8($v0)
/* 2488 */ andi   $t5, $t2, 0xFD
/* 248C */ sb     $t2, 0x8B($s1)
/* 2490 */ ori    $t6, $t5, 0x2
/* 2494 */ sb     $t6, 0x8B($s1)
/* 2498 */ lw     $v1, 0x88($s1)
/* 249C */ addiu  $at, $zero, 0x2
/* 24A0 */ andi   $t1, $t6, 0xF3
/* 24A4 */ sll    $t7, $v1, 28
/* 24A8 */ srl    $v1, $t7, 30
/* 24AC */ bne    $v1, $at, .L24BC
/* 24B0 */ ori    $t9, $t1, 0x4
/* 24B4 */ b      .L4604
/* 24B8 */ sb     $t9, 0x8B($s1)
.L24BC:
/* 24BC */ addiu  $at, $zero, 0x1
/* 24C0 */ bnel   $v1, $at, .L24EC
/* 24C4 */ lh     $v0, 0x6($s1)
/* 24C8 */ lw     $t9, GOT_text($gp)
/* 24CC */ lh     $a0, 0x14E($sp)
/* 24D0 */ lh     $a1, 0x14C($sp)
/* 24D4 */ addiu  $t9, $t9, %lo(expgfxFree)
/* 24D8 */ jalr   $t9
/* 24DC */ or     $a2, $zero, $zero
/* 24E0 */ b      .L4604
/* 24E4 */ lw     $gp, 0x6C($sp)
/* 24E8 */ lh     $v0, 0x6($s1)
.L24EC:
/* 24EC */ blezl  $v0, .L2508
/* 24F0 */ lbu    $t3, 0x8B($s1)
/* 24F4 */ lh     $t4, 0x16($s1)
/* 24F8 */ slt    $at, $t4, $v0
/* 24FC */ beql   $at, $zero, .L251C
/* 2500 */ lw     $v1, 0x7C($s1)
/* 2504 */ lbu    $t3, 0x8B($s1)
.L2508:
/* 2508 */ andi   $t2, $t3, 0xFFF3
/* 250C */ ori    $t5, $t2, 0x8
/* 2510 */ b      .L4604
/* 2514 */ sb     $t5, 0x8B($s1)
/* 2518 */ lw     $v1, 0x7C($s1)
.L251C:
/* 251C */ lw     $t7, 0x154($sp)
/* 2520 */ andi   $t6, $v1, 0x800
/* 2524 */ bnez   $t6, .L2534
/* 2528 */ subu   $t8, $v0, $t7
/* 252C */ sh     $t8, 0x6($s1)
/* 2530 */ lw     $v1, 0x7C($s1)
.L2534:
/* 2534 */ sll    $t0, $v1, 4
/* 2538 */ bgez   $t0, .L254C
/* 253C */ nop
/* 2540 */ lw     $s2, GOT_data($gp)
/* 2544 */ b      .L2554
/* 2548 */ addiu  $s2, $s2, %lo(data_9C)
.L254C:
/* 254C */ lw     $s2, GOT_data($gp)
/* 2550 */ addiu  $s2, $s2, %lo(data_B4)
.L2554:
/* 2554 */ lw     $v0, 0x80($s1)
/* 2558 */ lui    $at, 0x3000
/* 255C */ and    $t1, $v0, $at
/* 2560 */ beqz   $t1, .L2768
/* 2564 */ sll    $t8, $v0, 15
/* 2568 */ lw     $at, GOT_ro($gp)
/* 256C */ sll    $t9, $v0, 3
/* 2570 */ lw     $t4, 0xAC($sp)
/* 2574 */ lwc1   $f2, %lo(ro_13C)($at)
/* 2578 */ bgez   $t9, .L25E4
/* 257C */ mov.s  $f0, $f2
/* 2580 */ beql   $t4, $zero, .L25E8
/* 2584 */ lui    $at, 0x4396
/* 2588 */ lw     $at, GOT_ro($gp)
/* 258C */ lwc1   $f4, 0xF4($sp)
/* 2590 */ lwc1   $f18, %lo(ro_140)($at)
/* 2594 */ c.lt.s $f18, $f4
/* 2598 */ nop
/* 259C */ bc1fl  .L25E8
/* 25A0 */ lui    $at, 0x4396
/* 25A4 */ lwc1   $f6, 0x64($s1)
/* 25A8 */ lwc1   $f8, 0xC($s4)
/* 25AC */ lwc1   $f16, 0x18($t4)
/* 25B0 */ add.s  $f10, $f6, $f8
/* 25B4 */ sub.s  $f18, $f16, $f10
/* 25B8 */ swc1   $f18, 0x10C($sp)
/* 25BC */ lwc1   $f8, 0x14($s4)
/* 25C0 */ lwc1   $f6, 0x6C($s1)
/* 25C4 */ lwc1   $f10, 0x20($t4)
/* 25C8 */ add.s  $f16, $f6, $f8
/* 25CC */ sub.s  $f6, $f10, $f16
/* 25D0 */ mul.s  $f8, $f6, $f6
/* 25D4 */ swc1   $f6, 0x114($sp)
/* 25D8 */ mul.s  $f10, $f18, $f18
/* 25DC */ add.s  $f0, $f8, $f10
/* 25E0 */ div.s  $f20, $f4, $f0
.L25E4:
/* 25E4 */ lui    $at, 0x4396
.L25E8:
/* 25E8 */ mtc1   $at, $f16
/* 25EC */ nop
/* 25F0 */ c.lt.s $f16, $f0
/* 25F4 */ nop
/* 25F8 */ bc1fl  .L267C
/* 25FC */ c.lt.s $f2, $f0
/* 2600 */ lw     $t3, 0x80($s1)
/* 2604 */ lw     $t5, 0xA8($sp)
/* 2608 */ sll    $t2, $t3, 2
/* 260C */ bgezl  $t2, .L267C
/* 2610 */ c.lt.s $f2, $f0
/* 2614 */ beql   $t5, $zero, .L267C
/* 2618 */ c.lt.s $f2, $f0
/* 261C */ lw     $at, GOT_ro($gp)
/* 2620 */ lwc1   $f18, 0xF8($sp)
/* 2624 */ lwc1   $f6, %lo(ro_144)($at)
/* 2628 */ c.lt.s $f6, $f18
/* 262C */ nop
/* 2630 */ bc1fl  .L267C
/* 2634 */ c.lt.s $f2, $f0
/* 2638 */ lwc1   $f8, 0x64($s1)
/* 263C */ lwc1   $f10, 0xC($s4)
/* 2640 */ lwc1   $f16, 0x18($t5)
/* 2644 */ div.s  $f20, $f18, $f0
/* 2648 */ add.s  $f4, $f8, $f10
/* 264C */ sub.s  $f6, $f16, $f4
/* 2650 */ swc1   $f6, 0x10C($sp)
/* 2654 */ lwc1   $f10, 0x14($s4)
/* 2658 */ lwc1   $f8, 0x6C($s1)
/* 265C */ lwc1   $f4, 0x20($t5)
/* 2660 */ add.s  $f16, $f8, $f10
/* 2664 */ sub.s  $f8, $f4, $f16
/* 2668 */ mul.s  $f10, $f8, $f8
/* 266C */ swc1   $f8, 0x114($sp)
/* 2670 */ mul.s  $f4, $f6, $f6
/* 2674 */ add.s  $f2, $f10, $f4
/* 2678 */ c.lt.s $f2, $f0
.L267C:
/* 267C */ lui    $at, 0x4396
/* 2680 */ mtc1   $at, $f16
/* 2684 */ bc1fl  .L2694
/* 2688 */ c.lt.s $f0, $f16
/* 268C */ mov.s  $f0, $f2
/* 2690 */ c.lt.s $f0, $f16
.L2694:
/* 2694 */ nop
/* 2698 */ bc1f   .L3604
/* 269C */ nop
/* 26A0 */ lw     $v0, 0x80($s1)
/* 26A4 */ lui    $a2, 0x1000
/* 26A8 */ lui    $at, 0x2000
/* 26AC */ sll    $t6, $v0, 3
/* 26B0 */ bgez   $t6, .L26C0
/* 26B4 */ xor    $t7, $v0, $a2
/* 26B8 */ sw     $t7, 0x80($s1)
/* 26BC */ or     $v0, $t7, $zero
.L26C0:
/* 26C0 */ sll    $t8, $v0, 2
/* 26C4 */ bgez   $t8, .L26D0
/* 26C8 */ xor    $t0, $v0, $at
/* 26CC */ sw     $t0, 0x80($s1)
.L26D0:
/* 26D0 */ lw     $v1, 0x7C($s1)
/* 26D4 */ lui    $at, 0x800
/* 26D8 */ sll    $t1, $v1, 4
/* 26DC */ bgez   $t1, .L26E8
/* 26E0 */ xor    $t9, $v1, $at
/* 26E4 */ sw     $t9, 0x7C($s1)
.L26E8:
/* 26E8 */ lw     $t9, GOT_mathRnd($gp)
/* 26EC */ or     $a0, $zero, $zero
/* 26F0 */ addiu  $a1, $zero, 0x28
/* 26F4 */ jalr   $t9
/* 26F8 */ nop
/* 26FC */ lw     $gp, 0x6C($sp)
/* 2700 */ addiu  $t4, $v0, 0xDC
/* 2704 */ sh     $t4, 0x6($s1)
/* 2708 */ lw     $t9, GOT_mathRnd($gp)
/* 270C */ or     $a0, $zero, $zero
/* 2710 */ addiu  $a1, $zero, 0x28
/* 2714 */ jalr   $t9
/* 2718 */ nop
/* 271C */ lw     $t2, 0x7C($s1)
/* 2720 */ lw     $t6, 0x80($s1)
/* 2724 */ lw     $gp, 0x6C($sp)
/* 2728 */ lui    $at, 0x4000
/* 272C */ addiu  $t3, $v0, 0xDC
/* 2730 */ ori    $t5, $t2, 0x1000
/* 2734 */ or     $t7, $t6, $at
/* 2738 */ sh     $t3, 0x16($s1)
/* 273C */ sw     $t5, 0x7C($s1)
/* 2740 */ sw     $t7, 0x80($s1)
/* 2744 */ lwc1   $f8, 0x10C($sp)
/* 2748 */ neg.s  $f6, $f8
/* 274C */ mul.s  $f10, $f6, $f20
/* 2750 */ swc1   $f10, 0x70($s1)
/* 2754 */ lwc1   $f4, 0x114($sp)
/* 2758 */ neg.s  $f18, $f4
/* 275C */ mul.s  $f16, $f18, $f20
/* 2760 */ b      .L3604
/* 2764 */ swc1   $f16, 0x78($s1)
.L2768:
/* 2768 */ bgez   $t8, .L27AC
/* 276C */ sll    $t0, $v0, 14
/* 2770 */ lwc1   $f0, 0x70($s1)
/* 2774 */ lwc1   $f12, 0x74($s1)
/* 2778 */ lwc1   $f2, 0x78($s1)
/* 277C */ mul.s  $f8, $f0, $f30
/* 2780 */ lw     $v1, 0x7C($s1)
/* 2784 */ mul.s  $f10, $f12, $f30
/* 2788 */ nop
/* 278C */ mul.s  $f18, $f2, $f30
/* 2790 */ add.s  $f6, $f0, $f8
/* 2794 */ add.s  $f4, $f12, $f10
/* 2798 */ swc1   $f6, 0x70($s1)
/* 279C */ add.s  $f16, $f2, $f18
/* 27A0 */ swc1   $f4, 0x74($s1)
/* 27A4 */ b      .L288C
/* 27A8 */ swc1   $f16, 0x78($s1)
.L27AC:
/* 27AC */ bgez   $t0, .L27F0
/* 27B0 */ sll    $t1, $v0, 13
/* 27B4 */ lwc1   $f0, 0x70($s1)
/* 27B8 */ lwc1   $f12, 0x74($s1)
/* 27BC */ lwc1   $f2, 0x78($s1)
/* 27C0 */ mul.s  $f8, $f0, $f24
/* 27C4 */ lw     $v1, 0x7C($s1)
/* 27C8 */ mul.s  $f10, $f12, $f24
/* 27CC */ nop
/* 27D0 */ mul.s  $f18, $f2, $f24
/* 27D4 */ add.s  $f6, $f0, $f8
/* 27D8 */ add.s  $f4, $f12, $f10
/* 27DC */ swc1   $f6, 0x70($s1)
/* 27E0 */ add.s  $f16, $f2, $f18
/* 27E4 */ swc1   $f4, 0x74($s1)
/* 27E8 */ b      .L288C
/* 27EC */ swc1   $f16, 0x78($s1)
.L27F0:
/* 27F0 */ bgez   $t1, .L2840
/* 27F4 */ sll    $t9, $v0, 12
/* 27F8 */ lw     $at, GOT_ro($gp)
/* 27FC */ lwc1   $f0, 0x70($s1)
/* 2800 */ lwc1   $f12, 0x74($s1)
/* 2804 */ lwc1   $f14, %lo(ro_148)($at)
/* 2808 */ lwc1   $f2, 0x78($s1)
/* 280C */ lw     $v1, 0x7C($s1)
/* 2810 */ mul.s  $f8, $f0, $f14
/* 2814 */ nop
/* 2818 */ mul.s  $f10, $f12, $f14
/* 281C */ nop
/* 2820 */ mul.s  $f18, $f2, $f14
/* 2824 */ add.s  $f6, $f0, $f8
/* 2828 */ add.s  $f4, $f12, $f10
/* 282C */ swc1   $f6, 0x70($s1)
/* 2830 */ add.s  $f16, $f2, $f18
/* 2834 */ swc1   $f4, 0x74($s1)
/* 2838 */ b      .L288C
/* 283C */ swc1   $f16, 0x78($s1)
.L2840:
/* 2840 */ bgezl  $t9, .L2890
/* 2844 */ sll    $t4, $v1, 7
/* 2848 */ lw     $at, GOT_ro($gp)
/* 284C */ lwc1   $f0, 0x70($s1)
/* 2850 */ lwc1   $f12, 0x74($s1)
/* 2854 */ lwc1   $f14, %lo(ro_14C)($at)
/* 2858 */ lwc1   $f2, 0x78($s1)
/* 285C */ lw     $v1, 0x7C($s1)
/* 2860 */ mul.s  $f8, $f0, $f14
/* 2864 */ nop
/* 2868 */ mul.s  $f10, $f12, $f14
/* 286C */ nop
/* 2870 */ mul.s  $f18, $f2, $f14
/* 2874 */ add.s  $f6, $f0, $f8
/* 2878 */ add.s  $f4, $f12, $f10
/* 287C */ swc1   $f6, 0x70($s1)
/* 2880 */ add.s  $f16, $f2, $f18
/* 2884 */ swc1   $f4, 0x74($s1)
/* 2888 */ swc1   $f16, 0x78($s1)
.L288C:
/* 288C */ sll    $t4, $v1, 7
.L2890:
/* 2890 */ bgez   $t4, .L28D8
/* 2894 */ lui    $at, 0xC170
/* 2898 */ lwc1   $f12, 0x74($s1)
/* 289C */ mtc1   $at, $f8
/* 28A0 */ nop
/* 28A4 */ c.lt.s $f8, $f12
/* 28A8 */ nop
/* 28AC */ bc1fl  .L28DC
/* 28B0 */ andi   $t3, $v1, 0x8
/* 28B4 */ lw     $at, GOT_ro($gp)
/* 28B8 */ lw     $v1, 0x7C($s1)
/* 28BC */ lwc1   $f6, %lo(ro_150)($at)
/* 28C0 */ lw     $at, GOT_D_8008C958($gp)
/* 28C4 */ lwc1   $f10, 0x0($at)
/* 28C8 */ mul.s  $f4, $f6, $f10
/* 28CC */ add.s  $f18, $f12, $f4
/* 28D0 */ b      .L296C
/* 28D4 */ swc1   $f18, 0x74($s1)
.L28D8:
/* 28D8 */ andi   $t3, $v1, 0x8
.L28DC:
/* 28DC */ beqz   $t3, .L2924
/* 28E0 */ lui    $at, 0xC170
/* 28E4 */ lwc1   $f12, 0x74($s1)
/* 28E8 */ mtc1   $at, $f16
/* 28EC */ nop
/* 28F0 */ c.lt.s $f16, $f12
/* 28F4 */ nop
/* 28F8 */ bc1fl  .L2928
/* 28FC */ sll    $t2, $v1, 1
/* 2900 */ lw     $at, GOT_ro($gp)
/* 2904 */ lw     $v1, 0x7C($s1)
/* 2908 */ lwc1   $f8, %lo(ro_154)($at)
/* 290C */ lw     $at, GOT_D_8008C958($gp)
/* 2910 */ lwc1   $f6, 0x0($at)
/* 2914 */ mul.s  $f10, $f8, $f6
/* 2918 */ add.s  $f4, $f12, $f10
/* 291C */ b      .L296C
/* 2920 */ swc1   $f4, 0x74($s1)
.L2924:
/* 2924 */ sll    $t2, $v1, 1
.L2928:
/* 2928 */ bgez   $t2, .L296C
/* 292C */ lui    $at, 0x4170
/* 2930 */ lwc1   $f12, 0x74($s1)
/* 2934 */ mtc1   $at, $f18
/* 2938 */ nop
/* 293C */ c.lt.s $f12, $f18
/* 2940 */ nop
/* 2944 */ bc1fl  .L2970
/* 2948 */ lw     $t5, 0x80($s1)
/* 294C */ lw     $at, GOT_ro($gp)
/* 2950 */ lw     $v1, 0x7C($s1)
/* 2954 */ lwc1   $f16, %lo(ro_158)($at)
/* 2958 */ lw     $at, GOT_D_8008C958($gp)
/* 295C */ lwc1   $f8, 0x0($at)
/* 2960 */ mul.s  $f6, $f16, $f8
/* 2964 */ sub.s  $f10, $f12, $f6
/* 2968 */ swc1   $f10, 0x74($s1)
.L296C:
/* 296C */ lw     $t5, 0x80($s1)
.L2970:
/* 2970 */ sll    $t6, $t5, 1
/* 2974 */ bgezl  $t6, .L2A50
/* 2978 */ andi   $v0, $v1, 0xF020
/* 297C */ lw     $at, GOT_D_8008C958($gp)
/* 2980 */ lwc1   $f4, 0x74($s1)
/* 2984 */ lwc1   $f8, 0x5C($s1)
/* 2988 */ lwc1   $f18, 0x0($at)
/* 298C */ sll    $t7, $v1, 5
/* 2990 */ mul.s  $f16, $f4, $f18
/* 2994 */ add.s  $f6, $f8, $f16
/* 2998 */ c.lt.s $f6, $f22
/* 299C */ nop
/* 29A0 */ bc1fl  .L2A50
/* 29A4 */ andi   $v0, $v1, 0xF020
/* 29A8 */ swc1   $f22, 0x70($s1)
/* 29AC */ swc1   $f22, 0x74($s1)
/* 29B0 */ swc1   $f22, 0x78($s1)
/* 29B4 */ sh     $zero, 0x40($s1)
/* 29B8 */ sh     $zero, 0x42($s1)
/* 29BC */ bgez   $t7, .L29D4
/* 29C0 */ sh     $zero, 0x44($s1)
/* 29C4 */ lui    $at, 0x400
/* 29C8 */ xor    $t8, $v1, $at
/* 29CC */ sw     $t8, 0x7C($s1)
/* 29D0 */ or     $v1, $t8, $zero
.L29D4:
/* 29D4 */ sll    $t0, $v1, 14
/* 29D8 */ bgez   $t0, .L29EC
/* 29DC */ lui    $at, 0x2
/* 29E0 */ xor    $t1, $v1, $at
/* 29E4 */ sw     $t1, 0x7C($s1)
/* 29E8 */ or     $v1, $t1, $zero
.L29EC:
/* 29EC */ lui    $at, 0x800
/* 29F0 */ or     $t9, $v1, $at
/* 29F4 */ sll    $t4, $t9, 7
/* 29F8 */ sw     $t9, 0x7C($s1)
/* 29FC */ bgez   $t4, .L2A10
/* 2A00 */ or     $v1, $t9, $zero
/* 2A04 */ lui    $at, 0x100
/* 2A08 */ xor    $v1, $t9, $at
/* 2A0C */ sw     $v1, 0x7C($s1)
.L2A10:
/* 2A10 */ andi   $t2, $v1, 0x8
/* 2A14 */ beqz   $t2, .L2A24
/* 2A18 */ xori   $t5, $v1, 0x8
/* 2A1C */ sw     $t5, 0x7C($s1)
/* 2A20 */ or     $v1, $t5, $zero
.L2A24:
/* 2A24 */ sll    $t6, $v1, 0
/* 2A28 */ bgez   $t6, .L2A38
/* 2A2C */ lui    $at, 0x8000
/* 2A30 */ xor    $t7, $v1, $at
/* 2A34 */ sw     $t7, 0x7C($s1)
.L2A38:
/* 2A38 */ lw     $t8, 0x80($s1)
/* 2A3C */ lui    $at, 0x4000
/* 2A40 */ lw     $v1, 0x7C($s1)
/* 2A44 */ xor    $t0, $t8, $at
/* 2A48 */ sw     $t0, 0x80($s1)
/* 2A4C */ andi   $v0, $v1, 0xF020
.L2A50:
/* 2A50 */ beql   $v0, $zero, .L304C
/* 2A54 */ lui    $at, 0x1000
/* 2A58 */ lw     $at, GOT_D_8008C958($gp)
/* 2A5C */ lwc1   $f10, 0x74($s1)
/* 2A60 */ lwc1   $f8, 0x5C($s1)
/* 2A64 */ lwc1   $f4, 0x0($at)
/* 2A68 */ mul.s  $f18, $f10, $f4
/* 2A6C */ add.s  $f16, $f8, $f18
/* 2A70 */ c.lt.s $f16, $f22
/* 2A74 */ nop
/* 2A78 */ bc1fl  .L304C
/* 2A7C */ lui    $at, 0x1000
/* 2A80 */ lw     $t9, GOT_mathRnd($gp)
/* 2A84 */ or     $a0, $zero, $zero
/* 2A88 */ addiu  $a1, $zero, 0x5
/* 2A8C */ jalr   $t9
/* 2A90 */ nop
/* 2A94 */ mtc1   $v0, $f10
/* 2A98 */ lui    $at, 0x3E80
/* 2A9C */ mtc1   $at, $f6
/* 2AA0 */ cvt.s.w $f4, $f10
/* 2AA4 */ lwc1   $f10, 0x74($s1)
/* 2AA8 */ lw     $gp, 0x6C($sp)
/* 2AAC */ lw     $at, GOT_ro($gp)
/* 2AB0 */ mul.s  $f8, $f30, $f4
/* 2AB4 */ add.s  $f18, $f6, $f8
/* 2AB8 */ neg.s  $f16, $f18
/* 2ABC */ mul.s  $f4, $f10, $f16
/* 2AC0 */ swc1   $f4, 0x74($s1)
/* 2AC4 */ lwc1   $f8, 0x74($s1)
/* 2AC8 */ lwc1   $f6, %lo(ro_15C)($at)
/* 2ACC */ c.lt.s $f6, $f8
/* 2AD0 */ nop
/* 2AD4 */ bc1fl  .L2AEC
/* 2AD8 */ swc1   $f28, 0x128($sp)
/* 2ADC */ lw     $at, GOT_ro($gp)
/* 2AE0 */ lwc1   $f18, %lo(ro_160)($at)
/* 2AE4 */ swc1   $f18, 0x74($s1)
/* 2AE8 */ swc1   $f28, 0x128($sp)
.L2AEC:
/* 2AEC */ sh     $zero, 0x124($sp)
/* 2AF0 */ sh     $zero, 0x122($sp)
/* 2AF4 */ beqz   $s4, .L2B30
/* 2AF8 */ sh     $zero, 0x120($sp)
/* 2AFC */ lwc1   $f10, 0x58($s1)
/* 2B00 */ lwc1   $f16, 0xC($s4)
/* 2B04 */ add.s  $f4, $f10, $f16
/* 2B08 */ swc1   $f4, 0x12C($sp)
/* 2B0C */ lwc1   $f8, 0x10($s4)
/* 2B10 */ lwc1   $f6, 0x5C($s1)
/* 2B14 */ add.s  $f18, $f6, $f8
/* 2B18 */ swc1   $f18, 0x130($sp)
/* 2B1C */ lwc1   $f16, 0x14($s4)
/* 2B20 */ lwc1   $f10, 0x60($s1)
/* 2B24 */ add.s  $f4, $f10, $f16
/* 2B28 */ b      .L2B60
/* 2B2C */ swc1   $f4, 0x134($sp)
.L2B30:
/* 2B30 */ lwc1   $f6, 0x58($s1)
/* 2B34 */ lwc1   $f8, 0x4C($s1)
/* 2B38 */ add.s  $f18, $f6, $f8
/* 2B3C */ swc1   $f18, 0x12C($sp)
/* 2B40 */ lwc1   $f16, 0x50($s1)
/* 2B44 */ lwc1   $f10, 0x5C($s1)
/* 2B48 */ add.s  $f4, $f10, $f16
/* 2B4C */ swc1   $f4, 0x130($sp)
/* 2B50 */ lwc1   $f8, 0x54($s1)
/* 2B54 */ lwc1   $f6, 0x60($s1)
/* 2B58 */ add.s  $f18, $f6, $f8
/* 2B5C */ swc1   $f18, 0x134($sp)
.L2B60:
/* 2B60 */ lw     $at, GOT_data($gp)
/* 2B64 */ addiu  $t1, $zero, 0x1
/* 2B68 */ sb     $t1, %lo(data_60)($at)
/* 2B6C */ lw     $v1, 0x7C($s1)
/* 2B70 */ andi   $t9, $v1, 0x20
/* 2B74 */ beqz   $t9, .L2C04
/* 2B78 */ andi   $t0, $v1, 0x1000
/* 2B7C */ lw     $t4, 0x80($s1)
/* 2B80 */ lui    $at, 0x4040
/* 2B84 */ sll    $t3, $t4, 1
/* 2B88 */ bltz   $t3, .L2C04
/* 2B8C */ nop
/* 2B90 */ mtc1   $at, $f0
/* 2B94 */ lwc1   $f10, 0x70($s1)
/* 2B98 */ lwc1   $f4, 0x78($s1)
/* 2B9C */ lh     $a1, 0x36($s1)
/* 2BA0 */ mul.s  $f16, $f10, $f0
/* 2BA4 */ xori   $t2, $v1, 0x20
/* 2BA8 */ addiu  $at, $zero, -0x1
/* 2BAC */ mul.s  $f6, $f4, $f0
/* 2BB0 */ sw     $t2, 0x7C($s1)
/* 2BB4 */ swc1   $f16, 0x70($s1)
/* 2BB8 */ beq    $a1, $at, .L3038
/* 2BBC */ swc1   $f6, 0x78($s1)
/* 2BC0 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 2BC4 */ addiu  $t5, $zero, -0x1
/* 2BC8 */ sw     $t5, 0x10($sp)
/* 2BCC */ lw     $t6, 0x0($t6)
/* 2BD0 */ sw     $zero, 0x14($sp)
/* 2BD4 */ lui    $a3, 0x20
/* 2BD8 */ lw     $t7, 0x0($t6)
/* 2BDC */ ori    $a3, $a3, 0x1
/* 2BE0 */ or     $a0, $s4, $zero
/* 2BE4 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 2BE8 */ addiu  $a2, $sp, 0x120
/* 2BEC */ jalr   $t9
/* 2BF0 */ nop
/* 2BF4 */ lw     $gp, 0x6C($sp)
/* 2BF8 */ addiu  $t8, $zero, -0x1
/* 2BFC */ b      .L3038
/* 2C00 */ sh     $t8, 0x36($s1)
.L2C04:
/* 2C04 */ beqz   $t0, .L2CE4
/* 2C08 */ andi   $t5, $v1, 0x2000
/* 2C0C */ lwc1   $f8, 0x70($s1)
/* 2C10 */ lwc1   $f10, 0x78($s1)
/* 2C14 */ lhu    $t1, 0x84($s1)
/* 2C18 */ mul.s  $f18, $f8, $f26
/* 2C1C */ lui    $at, 0x4F80
/* 2C20 */ mtc1   $t1, $f4
/* 2C24 */ mul.s  $f16, $f10, $f26
/* 2C28 */ xori   $t2, $v1, 0x1000
/* 2C2C */ swc1   $f18, 0x70($s1)
/* 2C30 */ cvt.s.w $f6, $f4
/* 2C34 */ bgez   $t1, .L2C48
/* 2C38 */ swc1   $f16, 0x78($s1)
/* 2C3C */ mtc1   $at, $f8
/* 2C40 */ nop
/* 2C44 */ add.s  $f6, $f6, $f8
.L2C48:
/* 2C48 */ lw     $at, GOT_ro($gp)
/* 2C4C */ addiu  $t3, $zero, 0x1
/* 2C50 */ lwc1   $f18, %lo(ro_164)($at)
/* 2C54 */ lui    $at, 0x4F00
/* 2C58 */ mul.s  $f10, $f6, $f18
/* 2C5C */ cfc1   $t4, $31
/* 2C60 */ ctc1   $t3, $31
/* 2C64 */ nop
/* 2C68 */ cvt.w.s $f16, $f10
/* 2C6C */ cfc1   $t3, $31
/* 2C70 */ nop
/* 2C74 */ andi   $t3, $t3, 0x78
/* 2C78 */ beql   $t3, $zero, .L2CC8
/* 2C7C */ mfc1   $t3, $f16
/* 2C80 */ mtc1   $at, $f16
/* 2C84 */ addiu  $t3, $zero, 0x1
/* 2C88 */ sub.s  $f16, $f10, $f16
/* 2C8C */ ctc1   $t3, $31
/* 2C90 */ nop
/* 2C94 */ cvt.w.s $f16, $f16
/* 2C98 */ cfc1   $t3, $31
/* 2C9C */ nop
/* 2CA0 */ andi   $t3, $t3, 0x78
/* 2CA4 */ bnez   $t3, .L2CBC
/* 2CA8 */ nop
/* 2CAC */ mfc1   $t3, $f16
/* 2CB0 */ lui    $at, 0x8000
/* 2CB4 */ b      .L2CD4
/* 2CB8 */ or     $t3, $t3, $at
.L2CBC:
/* 2CBC */ b      .L2CD4
/* 2CC0 */ addiu  $t3, $zero, -0x1
/* 2CC4 */ mfc1   $t3, $f16
.L2CC8:
/* 2CC8 */ nop
/* 2CCC */ bltz   $t3, .L2CBC
/* 2CD0 */ nop
.L2CD4:
/* 2CD4 */ ctc1   $t4, $31
/* 2CD8 */ sh     $t3, 0x84($s1)
/* 2CDC */ b      .L3038
/* 2CE0 */ sw     $t2, 0x7C($s1)
.L2CE4:
/* 2CE4 */ beqz   $t5, .L2DCC
/* 2CE8 */ andi   $t4, $v1, 0x4000
/* 2CEC */ lwc1   $f4, 0x70($s1)
/* 2CF0 */ lwc1   $f6, 0x78($s1)
/* 2CF4 */ lhu    $t6, 0x84($s1)
/* 2CF8 */ mul.s  $f8, $f4, $f26
/* 2CFC */ xori   $t8, $v1, 0x2000
/* 2D00 */ mtc1   $t6, $f10
/* 2D04 */ mul.s  $f18, $f6, $f26
/* 2D08 */ lui    $at, 0x4F80
/* 2D0C */ ori    $t1, $t8, 0x1000
/* 2D10 */ swc1   $f8, 0x70($s1)
/* 2D14 */ cvt.s.w $f16, $f10
/* 2D18 */ bgez   $t6, .L2D2C
/* 2D1C */ swc1   $f18, 0x78($s1)
/* 2D20 */ mtc1   $at, $f4
/* 2D24 */ nop
/* 2D28 */ add.s  $f16, $f16, $f4
.L2D2C:
/* 2D2C */ lw     $at, GOT_ro($gp)
/* 2D30 */ addiu  $t9, $zero, 0x1
/* 2D34 */ lwc1   $f8, %lo(ro_168)($at)
/* 2D38 */ lui    $at, 0x4F00
/* 2D3C */ mul.s  $f6, $f16, $f8
/* 2D40 */ cfc1   $t7, $31
/* 2D44 */ ctc1   $t9, $31
/* 2D48 */ nop
/* 2D4C */ cvt.w.s $f18, $f6
/* 2D50 */ cfc1   $t9, $31
/* 2D54 */ nop
/* 2D58 */ andi   $t9, $t9, 0x78
/* 2D5C */ beql   $t9, $zero, .L2DAC
/* 2D60 */ mfc1   $t9, $f18
/* 2D64 */ mtc1   $at, $f18
/* 2D68 */ addiu  $t9, $zero, 0x1
/* 2D6C */ sub.s  $f18, $f6, $f18
/* 2D70 */ ctc1   $t9, $31
/* 2D74 */ nop
/* 2D78 */ cvt.w.s $f18, $f18
/* 2D7C */ cfc1   $t9, $31
/* 2D80 */ nop
/* 2D84 */ andi   $t9, $t9, 0x78
/* 2D88 */ bnez   $t9, .L2DA0
/* 2D8C */ nop
/* 2D90 */ mfc1   $t9, $f18
/* 2D94 */ lui    $at, 0x8000
/* 2D98 */ b      .L2DB8
/* 2D9C */ or     $t9, $t9, $at
.L2DA0:
/* 2DA0 */ b      .L2DB8
/* 2DA4 */ addiu  $t9, $zero, -0x1
/* 2DA8 */ mfc1   $t9, $f18
.L2DAC:
/* 2DAC */ nop
/* 2DB0 */ bltz   $t9, .L2DA0
/* 2DB4 */ nop
.L2DB8:
/* 2DB8 */ ctc1   $t7, $31
/* 2DBC */ sw     $t8, 0x7C($s1)
/* 2DC0 */ sh     $t9, 0x84($s1)
/* 2DC4 */ b      .L3038
/* 2DC8 */ sw     $t1, 0x7C($s1)
.L2DCC:
/* 2DCC */ beqz   $t4, .L2F00
/* 2DD0 */ andi   $t3, $v1, 0x8000
/* 2DD4 */ lwc1   $f10, 0x70($s1)
/* 2DD8 */ lwc1   $f16, 0x78($s1)
/* 2DDC */ lhu    $t3, 0x84($s1)
/* 2DE0 */ mul.s  $f4, $f10, $f26
/* 2DE4 */ xori   $t6, $v1, 0x4000
/* 2DE8 */ mtc1   $t3, $f6
/* 2DEC */ mul.s  $f8, $f16, $f26
/* 2DF0 */ lui    $at, 0x4F80
/* 2DF4 */ ori    $t9, $t6, 0x2000
/* 2DF8 */ swc1   $f4, 0x70($s1)
/* 2DFC */ cvt.s.w $f18, $f6
/* 2E00 */ bgez   $t3, .L2E14
/* 2E04 */ swc1   $f8, 0x78($s1)
/* 2E08 */ mtc1   $at, $f10
/* 2E0C */ nop
/* 2E10 */ add.s  $f18, $f18, $f10
.L2E14:
/* 2E14 */ lw     $at, GOT_ro($gp)
/* 2E18 */ addiu  $t5, $zero, 0x1
/* 2E1C */ lwc1   $f4, %lo(ro_16C)($at)
/* 2E20 */ lui    $at, 0x4F00
/* 2E24 */ mul.s  $f16, $f18, $f4
/* 2E28 */ cfc1   $t2, $31
/* 2E2C */ ctc1   $t5, $31
/* 2E30 */ nop
/* 2E34 */ cvt.w.s $f8, $f16
/* 2E38 */ cfc1   $t5, $31
/* 2E3C */ nop
/* 2E40 */ andi   $t5, $t5, 0x78
/* 2E44 */ beql   $t5, $zero, .L2E94
/* 2E48 */ mfc1   $t5, $f8
/* 2E4C */ mtc1   $at, $f8
/* 2E50 */ addiu  $t5, $zero, 0x1
/* 2E54 */ sub.s  $f8, $f16, $f8
/* 2E58 */ ctc1   $t5, $31
/* 2E5C */ nop
/* 2E60 */ cvt.w.s $f8, $f8
/* 2E64 */ cfc1   $t5, $31
/* 2E68 */ nop
/* 2E6C */ andi   $t5, $t5, 0x78
/* 2E70 */ bnez   $t5, .L2E88
/* 2E74 */ nop
/* 2E78 */ mfc1   $t5, $f8
/* 2E7C */ lui    $at, 0x8000
/* 2E80 */ b      .L2EA0
/* 2E84 */ or     $t5, $t5, $at
.L2E88:
/* 2E88 */ b      .L2EA0
/* 2E8C */ addiu  $t5, $zero, -0x1
/* 2E90 */ mfc1   $t5, $f8
.L2E94:
/* 2E94 */ nop
/* 2E98 */ bltz   $t5, .L2E88
/* 2E9C */ nop
.L2EA0:
/* 2EA0 */ lh     $a1, 0x36($s1)
/* 2EA4 */ ctc1   $t2, $31
/* 2EA8 */ sw     $t6, 0x7C($s1)
/* 2EAC */ addiu  $at, $zero, -0x1
/* 2EB0 */ sh     $t5, 0x84($s1)
/* 2EB4 */ beq    $a1, $at, .L2EF4
/* 2EB8 */ sw     $t9, 0x7C($s1)
/* 2EBC */ lw     $t0, GOT_gDLL_partfx($gp)
/* 2EC0 */ addiu  $t8, $zero, -0x1
/* 2EC4 */ sw     $t8, 0x10($sp)
/* 2EC8 */ lw     $t0, 0x0($t0)
/* 2ECC */ sw     $zero, 0x14($sp)
/* 2ED0 */ lui    $a3, 0x20
/* 2ED4 */ lw     $t1, 0x0($t0)
/* 2ED8 */ ori    $a3, $a3, 0x1
/* 2EDC */ or     $a0, $s4, $zero
/* 2EE0 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 2EE4 */ addiu  $a2, $sp, 0x120
/* 2EE8 */ jalr   $t9
/* 2EEC */ nop
/* 2EF0 */ lw     $gp, 0x6C($sp)
.L2EF4:
/* 2EF4 */ addiu  $t4, $zero, -0x1
/* 2EF8 */ b      .L3038
/* 2EFC */ sh     $t4, 0x36($s1)
.L2F00:
/* 2F00 */ beqz   $t3, .L3038
/* 2F04 */ lui    $at, 0x4040
/* 2F08 */ lwc1   $f0, 0x70($s1)
/* 2F0C */ mtc1   $at, $f6
/* 2F10 */ lwc1   $f2, 0x78($s1)
/* 2F14 */ mtc1   $at, $f4
/* 2F18 */ sub.s  $f10, $f6, $f0
/* 2F1C */ lhu    $t2, 0x84($s1)
/* 2F20 */ xori   $t7, $v1, 0x8000
/* 2F24 */ sub.s  $f16, $f4, $f2
/* 2F28 */ mul.s  $f18, $f0, $f10
/* 2F2C */ mtc1   $t2, $f6
/* 2F30 */ lui    $at, 0x4F80
/* 2F34 */ mul.s  $f8, $f2, $f16
/* 2F38 */ ori    $t0, $t7, 0x4000
/* 2F3C */ swc1   $f18, 0x70($s1)
/* 2F40 */ cvt.s.w $f10, $f6
/* 2F44 */ bgez   $t2, .L2F58
/* 2F48 */ swc1   $f8, 0x78($s1)
/* 2F4C */ mtc1   $at, $f18
/* 2F50 */ nop
/* 2F54 */ add.s  $f10, $f10, $f18
.L2F58:
/* 2F58 */ lw     $at, GOT_ro($gp)
/* 2F5C */ addiu  $t6, $zero, 0x1
/* 2F60 */ lwc1   $f4, %lo(ro_170)($at)
/* 2F64 */ lui    $at, 0x4F00
/* 2F68 */ mul.s  $f16, $f10, $f4
/* 2F6C */ cfc1   $t5, $31
/* 2F70 */ ctc1   $t6, $31
/* 2F74 */ nop
/* 2F78 */ cvt.w.s $f8, $f16
/* 2F7C */ cfc1   $t6, $31
/* 2F80 */ nop
/* 2F84 */ andi   $t6, $t6, 0x78
/* 2F88 */ beql   $t6, $zero, .L2FD8
/* 2F8C */ mfc1   $t6, $f8
/* 2F90 */ mtc1   $at, $f8
/* 2F94 */ addiu  $t6, $zero, 0x1
/* 2F98 */ sub.s  $f8, $f16, $f8
/* 2F9C */ ctc1   $t6, $31
/* 2FA0 */ nop
/* 2FA4 */ cvt.w.s $f8, $f8
/* 2FA8 */ cfc1   $t6, $31
/* 2FAC */ nop
/* 2FB0 */ andi   $t6, $t6, 0x78
/* 2FB4 */ bnez   $t6, .L2FCC
/* 2FB8 */ nop
/* 2FBC */ mfc1   $t6, $f8
/* 2FC0 */ lui    $at, 0x8000
/* 2FC4 */ b      .L2FE4
/* 2FC8 */ or     $t6, $t6, $at
.L2FCC:
/* 2FCC */ b      .L2FE4
/* 2FD0 */ addiu  $t6, $zero, -0x1
/* 2FD4 */ mfc1   $t6, $f8
.L2FD8:
/* 2FD8 */ nop
/* 2FDC */ bltz   $t6, .L2FCC
/* 2FE0 */ nop
.L2FE4:
/* 2FE4 */ lh     $a1, 0x36($s1)
/* 2FE8 */ ctc1   $t5, $31
/* 2FEC */ sw     $t7, 0x7C($s1)
/* 2FF0 */ addiu  $at, $zero, -0x1
/* 2FF4 */ sh     $t6, 0x84($s1)
/* 2FF8 */ beq    $a1, $at, .L3038
/* 2FFC */ sw     $t0, 0x7C($s1)
/* 3000 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 3004 */ addiu  $t1, $zero, -0x1
/* 3008 */ sw     $t1, 0x10($sp)
/* 300C */ lw     $t9, 0x0($t9)
/* 3010 */ sw     $zero, 0x14($sp)
/* 3014 */ lui    $a3, 0x20
/* 3018 */ lw     $t4, 0x0($t9)
/* 301C */ ori    $a3, $a3, 0x1
/* 3020 */ or     $a0, $s4, $zero
/* 3024 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 3028 */ addiu  $a2, $sp, 0x120
/* 302C */ jalr   $t9
/* 3030 */ nop
/* 3034 */ lw     $gp, 0x6C($sp)
.L3038:
/* 3038 */ lw     $at, GOT_data($gp)
/* 303C */ sb     $zero, %lo(data_60)($at)
/* 3040 */ b      .L32A4
/* 3044 */ lw     $v1, 0x7C($s1)
/* 3048 */ lui    $at, 0x1000
.L304C:
/* 304C */ and    $a0, $v1, $at
/* 3050 */ beqz   $a0, .L3184
/* 3054 */ nop
/* 3058 */ lw     $at, GOT_D_8008C958($gp)
/* 305C */ lwc1   $f6, 0x74($s1)
/* 3060 */ lwc1   $f4, 0x5C($s1)
/* 3064 */ lwc1   $f18, 0x0($at)
/* 3068 */ mul.s  $f10, $f6, $f18
/* 306C */ add.s  $f16, $f4, $f10
/* 3070 */ c.lt.s $f16, $f22
/* 3074 */ nop
/* 3078 */ bc1f   .L3184
/* 307C */ nop
/* 3080 */ lh     $t3, 0x36($s1)
/* 3084 */ addiu  $at, $zero, -0x1
/* 3088 */ addiu  $t6, $zero, 0x1
/* 308C */ beql   $t3, $at, .L32A8
/* 3090 */ sll    $t7, $v1, 0
/* 3094 */ swc1   $f28, 0x128($sp)
/* 3098 */ sh     $zero, 0x124($sp)
/* 309C */ sh     $zero, 0x122($sp)
/* 30A0 */ sh     $zero, 0x120($sp)
/* 30A4 */ lw     $t2, 0x7C($s1)
/* 30A8 */ andi   $t5, $t2, 0x1
/* 30AC */ beqz   $t5, .L30CC
/* 30B0 */ nop
/* 30B4 */ lwc1   $f8, 0x58($s1)
/* 30B8 */ swc1   $f22, 0x130($sp)
/* 30BC */ swc1   $f8, 0x12C($sp)
/* 30C0 */ lwc1   $f6, 0x60($s1)
/* 30C4 */ b      .L3114
/* 30C8 */ swc1   $f6, 0x134($sp)
.L30CC:
/* 30CC */ beql   $s4, $zero, .L3104
/* 30D0 */ lwc1   $f4, 0x58($s1)
/* 30D4 */ lwc1   $f18, 0x58($s1)
/* 30D8 */ lwc1   $f4, 0x18($s4)
/* 30DC */ add.s  $f10, $f18, $f4
/* 30E0 */ swc1   $f10, 0x12C($sp)
/* 30E4 */ lwc1   $f16, 0x1C($s4)
/* 30E8 */ swc1   $f16, 0x130($sp)
/* 30EC */ lwc1   $f6, 0x20($s4)
/* 30F0 */ lwc1   $f8, 0x60($s1)
/* 30F4 */ add.s  $f18, $f8, $f6
/* 30F8 */ b      .L3114
/* 30FC */ swc1   $f18, 0x134($sp)
/* 3100 */ lwc1   $f4, 0x58($s1)
.L3104:
/* 3104 */ swc1   $f22, 0x130($sp)
/* 3108 */ swc1   $f4, 0x12C($sp)
/* 310C */ lwc1   $f10, 0x60($s1)
/* 3110 */ swc1   $f10, 0x134($sp)
.L3114:
/* 3114 */ lw     $at, GOT_data($gp)
/* 3118 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 311C */ addiu  $t7, $zero, -0x1
/* 3120 */ sb     $t6, %lo(data_60)($at)
/* 3124 */ lw     $t8, 0x0($t8)
/* 3128 */ lh     $a1, 0x36($s1)
/* 312C */ sw     $zero, 0x14($sp)
/* 3130 */ sw     $t7, 0x10($sp)
/* 3134 */ lw     $t0, 0x0($t8)
/* 3138 */ lui    $a3, 0x20
/* 313C */ ori    $a3, $a3, 0x1
/* 3140 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 3144 */ or     $a0, $s4, $zero
/* 3148 */ addiu  $a2, $sp, 0x120
/* 314C */ jalr   $t9
/* 3150 */ nop
/* 3154 */ lw     $t4, 0x7C($s1)
/* 3158 */ lw     $gp, 0x6C($sp)
/* 315C */ lui    $at, 0x1000
/* 3160 */ or     $t3, $t4, $at
/* 3164 */ lw     $at, GOT_data($gp)
/* 3168 */ addiu  $t1, $zero, -0x1
/* 316C */ sh     $t1, 0x36($s1)
/* 3170 */ sw     $t3, 0x7C($s1)
/* 3174 */ sh     $zero, 0x6($s1)
/* 3178 */ sb     $zero, %lo(data_60)($at)
/* 317C */ b      .L32A4
/* 3180 */ lw     $v1, 0x7C($s1)
.L3184:
/* 3184 */ bnel   $v0, $zero, .L32A8
/* 3188 */ sll    $t7, $v1, 0
/* 318C */ bnel   $a0, $zero, .L32A8
/* 3190 */ sll    $t7, $v1, 0
/* 3194 */ lh     $t2, 0x36($s1)
/* 3198 */ addiu  $at, $zero, -0x1
/* 319C */ addiu  $t7, $zero, 0x1
/* 31A0 */ beql   $t2, $at, .L32A8
/* 31A4 */ sll    $t7, $v1, 0
/* 31A8 */ swc1   $f28, 0x128($sp)
/* 31AC */ sh     $zero, 0x124($sp)
/* 31B0 */ sh     $zero, 0x122($sp)
/* 31B4 */ sh     $zero, 0x120($sp)
/* 31B8 */ lw     $t5, 0x7C($s1)
/* 31BC */ addiu  $t2, $zero, -0x1
/* 31C0 */ andi   $t6, $t5, 0x1
/* 31C4 */ beqz   $t6, .L31E8
/* 31C8 */ nop
/* 31CC */ lwc1   $f16, 0x58($s1)
/* 31D0 */ swc1   $f16, 0x12C($sp)
/* 31D4 */ lwc1   $f8, 0x5C($s1)
/* 31D8 */ swc1   $f8, 0x130($sp)
/* 31DC */ lwc1   $f6, 0x60($s1)
/* 31E0 */ b      .L323C
/* 31E4 */ swc1   $f6, 0x134($sp)
.L31E8:
/* 31E8 */ beql   $s4, $zero, .L3228
/* 31EC */ lwc1   $f16, 0x58($s1)
/* 31F0 */ lwc1   $f18, 0x58($s1)
/* 31F4 */ lwc1   $f4, 0x18($s4)
/* 31F8 */ add.s  $f10, $f18, $f4
/* 31FC */ swc1   $f10, 0x12C($sp)
/* 3200 */ lwc1   $f8, 0x1C($s4)
/* 3204 */ lwc1   $f16, 0x5C($s1)
/* 3208 */ add.s  $f6, $f16, $f8
/* 320C */ swc1   $f6, 0x130($sp)
/* 3210 */ lwc1   $f4, 0x20($s4)
/* 3214 */ lwc1   $f18, 0x60($s1)
/* 3218 */ add.s  $f10, $f18, $f4
/* 321C */ b      .L323C
/* 3220 */ swc1   $f10, 0x134($sp)
/* 3224 */ lwc1   $f16, 0x58($s1)
.L3228:
/* 3228 */ swc1   $f16, 0x12C($sp)
/* 322C */ lwc1   $f8, 0x5C($s1)
/* 3230 */ swc1   $f8, 0x130($sp)
/* 3234 */ lwc1   $f6, 0x60($s1)
/* 3238 */ swc1   $f6, 0x134($sp)
.L323C:
/* 323C */ lw     $at, GOT_data($gp)
/* 3240 */ lw     $t4, GOT_bss($gp)
/* 3244 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 3248 */ sb     $t7, %lo(data_60)($at)
/* 324C */ lw     $t8, 0x88($s1)
/* 3250 */ addiu  $t4, $t4, %lo(bss_118)
/* 3254 */ lw     $t5, 0x0($t5)
/* 3258 */ sll    $t0, $t8, 23
/* 325C */ srl    $t9, $t0, 27
/* 3260 */ sll    $t1, $t9, 2
/* 3264 */ addu   $t3, $t1, $t4
/* 3268 */ lw     $a0, 0x0($t3)
/* 326C */ lh     $a1, 0x36($s1)
/* 3270 */ sw     $zero, 0x14($sp)
/* 3274 */ sw     $t2, 0x10($sp)
/* 3278 */ lw     $t6, 0x0($t5)
/* 327C */ lui    $a3, 0x20
/* 3280 */ ori    $a3, $a3, 0x1
/* 3284 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 3288 */ addiu  $a2, $sp, 0x120
/* 328C */ jalr   $t9
/* 3290 */ nop
/* 3294 */ lw     $gp, 0x6C($sp)
/* 3298 */ lw     $at, GOT_data($gp)
/* 329C */ sb     $zero, %lo(data_60)($at)
/* 32A0 */ lw     $v1, 0x7C($s1)
.L32A4:
/* 32A4 */ sll    $t7, $v1, 0
.L32A8:
/* 32A8 */ bgezl  $t7, .L335C
/* 32AC */ lw     $t8, 0x80($s1)
/* 32B0 */ lw     $t9, GOT_mathRnd($gp)
/* 32B4 */ or     $a0, $zero, $zero
/* 32B8 */ addiu  $a1, $zero, 0x4
/* 32BC */ jalr   $t9
/* 32C0 */ nop
/* 32C4 */ addiu  $at, $zero, 0x1
/* 32C8 */ bne    $v0, $at, .L3358
/* 32CC */ lw     $gp, 0x6C($sp)
/* 32D0 */ lw     $t9, GOT_mathRnd($gp)
/* 32D4 */ or     $a0, $zero, $zero
/* 32D8 */ addiu  $a1, $zero, 0x9
/* 32DC */ jalr   $t9
/* 32E0 */ nop
/* 32E4 */ mtc1   $v0, $f18
/* 32E8 */ lui    $at, 0x42C8
/* 32EC */ mtc1   $at, $f10
/* 32F0 */ cvt.s.w $f4, $f18
/* 32F4 */ lw     $gp, 0x6C($sp)
/* 32F8 */ lwc1   $f18, 0x70($s1)
/* 32FC */ or     $a0, $zero, $zero
/* 3300 */ lw     $at, GOT_ro($gp)
/* 3304 */ addiu  $a1, $zero, 0x9
/* 3308 */ div.s  $f16, $f4, $f10
/* 330C */ lwc1   $f8, %lo(ro_174)($at)
/* 3310 */ sub.s  $f6, $f8, $f16
/* 3314 */ add.s  $f4, $f18, $f6
/* 3318 */ swc1   $f4, 0x70($s1)
/* 331C */ lw     $t9, GOT_mathRnd($gp)
/* 3320 */ jalr   $t9
/* 3324 */ nop
/* 3328 */ mtc1   $v0, $f10
/* 332C */ lui    $at, 0x42C8
/* 3330 */ mtc1   $at, $f16
/* 3334 */ cvt.s.w $f8, $f10
/* 3338 */ lw     $gp, 0x6C($sp)
/* 333C */ lwc1   $f10, 0x78($s1)
/* 3340 */ lw     $at, GOT_ro($gp)
/* 3344 */ div.s  $f18, $f8, $f16
/* 3348 */ lwc1   $f6, %lo(ro_178)($at)
/* 334C */ sub.s  $f4, $f6, $f18
/* 3350 */ add.s  $f8, $f10, $f4
/* 3354 */ swc1   $f8, 0x78($s1)
.L3358:
/* 3358 */ lw     $t8, 0x80($s1)
.L335C:
/* 335C */ sll    $t0, $t8, 11
/* 3360 */ bgezl  $t0, .L3454
/* 3364 */ lw     $v1, 0x7C($s1)
/* 3368 */ lw     $t9, GOT_mathRnd($gp)
/* 336C */ or     $a0, $zero, $zero
/* 3370 */ addiu  $a1, $zero, 0xA
/* 3374 */ jalr   $t9
/* 3378 */ nop
/* 337C */ addiu  $at, $zero, 0x1
/* 3380 */ bne    $v0, $at, .L3450
/* 3384 */ lw     $gp, 0x6C($sp)
/* 3388 */ lh     $v0, 0x16($s1)
/* 338C */ lh     $t1, 0x6($s1)
/* 3390 */ slt    $at, $t1, $v0
/* 3394 */ beql   $at, $zero, .L3454
/* 3398 */ lw     $v1, 0x7C($s1)
/* 339C */ lw     $t9, GOT_mathRnd($gp)
/* 33A0 */ addiu  $a0, $zero, -0x320
/* 33A4 */ addiu  $a1, $zero, 0x320
/* 33A8 */ jalr   $t9
/* 33AC */ nop
/* 33B0 */ lw     $gp, 0x6C($sp)
/* 33B4 */ mtc1   $v0, $f6
/* 33B8 */ lwc1   $f8, 0x70($s1)
/* 33BC */ lw     $at, GOT_ro($gp)
/* 33C0 */ cvt.s.w $f18, $f6
/* 33C4 */ addiu  $a0, $zero, -0x320
/* 33C8 */ lwc1   $f16, %lo(ro_17C)($at)
/* 33CC */ addiu  $a1, $zero, 0x320
/* 33D0 */ mul.s  $f10, $f16, $f18
/* 33D4 */ add.s  $f4, $f24, $f10
/* 33D8 */ add.s  $f6, $f8, $f4
/* 33DC */ swc1   $f6, 0x70($s1)
/* 33E0 */ lw     $t9, GOT_mathRnd($gp)
/* 33E4 */ jalr   $t9
/* 33E8 */ nop
/* 33EC */ lw     $gp, 0x6C($sp)
/* 33F0 */ mtc1   $v0, $f18
/* 33F4 */ lwc1   $f6, 0x74($s1)
/* 33F8 */ lw     $at, GOT_ro($gp)
/* 33FC */ cvt.s.w $f10, $f18
/* 3400 */ addiu  $a0, $zero, -0x320
/* 3404 */ lwc1   $f16, %lo(ro_180)($at)
/* 3408 */ addiu  $a1, $zero, 0x320
/* 340C */ mul.s  $f8, $f16, $f10
/* 3410 */ add.s  $f4, $f24, $f8
/* 3414 */ add.s  $f18, $f6, $f4
/* 3418 */ swc1   $f18, 0x74($s1)
/* 341C */ lw     $t9, GOT_mathRnd($gp)
/* 3420 */ jalr   $t9
/* 3424 */ nop
/* 3428 */ lw     $gp, 0x6C($sp)
/* 342C */ mtc1   $v0, $f10
/* 3430 */ lwc1   $f18, 0x78($s1)
/* 3434 */ lw     $at, GOT_ro($gp)
/* 3438 */ cvt.s.w $f8, $f10
/* 343C */ lwc1   $f16, %lo(ro_184)($at)
/* 3440 */ mul.s  $f6, $f16, $f8
/* 3444 */ add.s  $f4, $f24, $f6
/* 3448 */ add.s  $f10, $f18, $f4
/* 344C */ swc1   $f10, 0x78($s1)
.L3450:
/* 3450 */ lw     $v1, 0x7C($s1)
.L3454:
/* 3454 */ andi   $t4, $v1, 0x400
/* 3458 */ beql   $t4, $zero, .L34BC
/* 345C */ lw     $t6, 0x80($s1)
/* 3460 */ lh     $v0, 0x16($s1)
/* 3464 */ lh     $t2, 0x6($s1)
/* 3468 */ bgez   $v0, .L3478
/* 346C */ sra    $t3, $v0, 2
/* 3470 */ addiu  $at, $v0, 0x3
/* 3474 */ sra    $t3, $at, 2
.L3478:
/* 3478 */ slt    $at, $t2, $t3
/* 347C */ beqz   $at, .L34B8
/* 3480 */ lui    $at, 0xC040
/* 3484 */ mtc1   $at, $f0
/* 3488 */ lwc1   $f16, 0x70($s1)
/* 348C */ lwc1   $f6, 0x74($s1)
/* 3490 */ lwc1   $f4, 0x78($s1)
/* 3494 */ mul.s  $f8, $f16, $f0
/* 3498 */ xori   $t5, $v1, 0x400
/* 349C */ sw     $t5, 0x7C($s1)
/* 34A0 */ mul.s  $f18, $f6, $f0
/* 34A4 */ nop
/* 34A8 */ mul.s  $f10, $f4, $f0
/* 34AC */ swc1   $f8, 0x70($s1)
/* 34B0 */ swc1   $f18, 0x74($s1)
/* 34B4 */ swc1   $f10, 0x78($s1)
.L34B8:
/* 34B8 */ lw     $t6, 0x80($s1)
.L34BC:
/* 34BC */ sll    $t9, $t6, 10
/* 34C0 */ bgezl  $t9, .L34E4
/* 34C4 */ lwc1   $f0, 0x11C($sp)
/* 34C8 */ lwc1   $f16, 0x58($s1)
/* 34CC */ swc1   $f16, 0xD8($sp)
/* 34D0 */ lwc1   $f8, 0x5C($s1)
/* 34D4 */ swc1   $f8, 0xDC($sp)
/* 34D8 */ lwc1   $f6, 0x60($s1)
/* 34DC */ swc1   $f6, 0xE0($sp)
/* 34E0 */ lwc1   $f0, 0x11C($sp)
.L34E4:
/* 34E4 */ lwc1   $f4, 0x70($s1)
/* 34E8 */ lwc1   $f18, 0x58($s1)
/* 34EC */ lwc1   $f6, 0x74($s1)
/* 34F0 */ mul.s  $f10, $f4, $f0
/* 34F4 */ lwc1   $f8, 0x5C($s1)
/* 34F8 */ lw     $t7, 0x7C($s1)
/* 34FC */ mul.s  $f4, $f6, $f0
/* 3500 */ sll    $t8, $t7, 11
/* 3504 */ add.s  $f16, $f18, $f10
/* 3508 */ lwc1   $f10, 0x60($s1)
/* 350C */ add.s  $f18, $f8, $f4
/* 3510 */ swc1   $f16, 0x58($s1)
/* 3514 */ lwc1   $f16, 0x78($s1)
/* 3518 */ swc1   $f18, 0x5C($s1)
/* 351C */ mul.s  $f6, $f16, $f0
/* 3520 */ add.s  $f8, $f10, $f6
/* 3524 */ bgez   $t8, .L3604
/* 3528 */ swc1   $f8, 0x60($s1)
/* 352C */ lhu    $t0, 0x88($s1)
/* 3530 */ lwc1   $f10, 0x11C($sp)
/* 3534 */ lui    $at, 0x4F80
/* 3538 */ mtc1   $t0, $f4
/* 353C */ bgez   $t0, .L3550
/* 3540 */ cvt.s.w $f18, $f4
/* 3544 */ mtc1   $at, $f16
/* 3548 */ nop
/* 354C */ add.s  $f18, $f18, $f16
.L3550:
/* 3550 */ lhu    $t1, 0x84($s1)
/* 3554 */ mul.s  $f6, $f18, $f10
/* 3558 */ lui    $at, 0x4F80
/* 355C */ mtc1   $t1, $f8
/* 3560 */ bgez   $t1, .L3574
/* 3564 */ cvt.s.w $f4, $f8
/* 3568 */ mtc1   $at, $f16
/* 356C */ nop
/* 3570 */ add.s  $f4, $f4, $f16
.L3574:
/* 3574 */ add.s  $f18, $f4, $f6
/* 3578 */ addiu  $t3, $zero, 0x1
/* 357C */ lui    $at, 0x4F00
/* 3580 */ cfc1   $t4, $31
/* 3584 */ ctc1   $t3, $31
/* 3588 */ nop
/* 358C */ cvt.w.s $f10, $f18
/* 3590 */ cfc1   $t3, $31
/* 3594 */ nop
/* 3598 */ andi   $t3, $t3, 0x78
/* 359C */ beql   $t3, $zero, .L35EC
/* 35A0 */ mfc1   $t3, $f10
/* 35A4 */ mtc1   $at, $f10
/* 35A8 */ addiu  $t3, $zero, 0x1
/* 35AC */ sub.s  $f10, $f18, $f10
/* 35B0 */ ctc1   $t3, $31
/* 35B4 */ nop
/* 35B8 */ cvt.w.s $f10, $f10
/* 35BC */ cfc1   $t3, $31
/* 35C0 */ nop
/* 35C4 */ andi   $t3, $t3, 0x78
/* 35C8 */ bnez   $t3, .L35E0
/* 35CC */ nop
/* 35D0 */ mfc1   $t3, $f10
/* 35D4 */ lui    $at, 0x8000
/* 35D8 */ b      .L35F8
/* 35DC */ or     $t3, $t3, $at
.L35E0:
/* 35E0 */ b      .L35F8
/* 35E4 */ addiu  $t3, $zero, -0x1
/* 35E8 */ mfc1   $t3, $f10
.L35EC:
/* 35EC */ nop
/* 35F0 */ bltz   $t3, .L35E0
/* 35F4 */ nop
.L35F8:
/* 35F8 */ ctc1   $t4, $31
/* 35FC */ sh     $t3, 0x84($s1)
/* 3600 */ nop
.L3604:
/* 3604 */ beqz   $s0, .L4604
/* 3608 */ or     $s3, $zero, $zero
/* 360C */ or     $fp, $zero, $zero
/* 3610 */ or     $s7, $zero, $zero
/* 3614 */ or     $s5, $zero, $zero
/* 3618 */ lw     $v1, 0x7C($s1)
/* 361C */ beqz   $s0, .L367C
/* 3620 */ lw     $v0, 0x80($s1)
/* 3624 */ lbu    $s7, 0x0($s0)
/* 3628 */ lbu    $fp, 0x1($s0)
/* 362C */ andi   $t7, $v1, 0x80
/* 3630 */ addiu  $s7, $s7, -0x1
/* 3634 */ sll    $t2, $s7, 16
/* 3638 */ addiu  $fp, $fp, -0x1
/* 363C */ sra    $t5, $t2, 16
/* 3640 */ sll    $t6, $fp, 16
/* 3644 */ or     $s7, $t5, $zero
/* 3648 */ beqz   $t7, .L3660
/* 364C */ sra    $fp, $t6, 16
/* 3650 */ sll    $s5, $t5, 16
/* 3654 */ sra    $t8, $s5, 16
/* 3658 */ or     $s5, $t8, $zero
/* 365C */ or     $s7, $zero, $zero
.L3660:
/* 3660 */ andi   $t0, $v1, 0x40
/* 3664 */ beql   $t0, $zero, .L3680
/* 3668 */ sll    $t4, $v0, 10
/* 366C */ sll    $s3, $fp, 16
/* 3670 */ sra    $t1, $s3, 16
/* 3674 */ or     $s3, $t1, $zero
/* 3678 */ or     $fp, $zero, $zero
.L367C:
/* 367C */ sll    $t4, $v0, 10
.L3680:
/* 3680 */ bgez   $t4, .L3B04
/* 3684 */ sll    $t2, $v1, 5
/* 3688 */ andi   $t3, $v1, 0x1
/* 368C */ mov.s  $f0, $f22
/* 3690 */ mov.s  $f2, $f22
/* 3694 */ bnez   $t3, .L36C0
/* 3698 */ mov.s  $f12, $f22
/* 369C */ beql   $s4, $zero, .L36B8
/* 36A0 */ lwc1   $f0, 0x4C($s1)
/* 36A4 */ lwc1   $f0, 0x18($s4)
/* 36A8 */ lwc1   $f2, 0x1C($s4)
/* 36AC */ b      .L36C0
/* 36B0 */ lwc1   $f12, 0x20($s4)
/* 36B4 */ lwc1   $f0, 0x4C($s1)
.L36B8:
/* 36B8 */ lwc1   $f2, 0x50($s1)
/* 36BC */ lwc1   $f12, 0x54($s1)
.L36C0:
/* 36C0 */ lw     $t9, GOT_text($gp)
/* 36C4 */ swc1   $f0, 0xCC($sp)
/* 36C8 */ swc1   $f2, 0xD0($sp)
/* 36CC */ addiu  $t9, $t9, %lo(expgfxNormal)
/* 36D0 */ swc1   $f12, 0xD4($sp)
/* 36D4 */ addiu  $a0, $s1, 0x58
/* 36D8 */ addiu  $a1, $sp, 0xD8
/* 36DC */ addiu  $a2, $sp, 0xCC
/* 36E0 */ jalr   $t9
/* 36E4 */ addiu  $a3, $sp, 0xC0
/* 36E8 */ lwc1   $f2, 0xC0($sp)
/* 36EC */ lwc1   $f12, 0xC4($sp)
/* 36F0 */ lwc1   $f14, 0xC8($sp)
/* 36F4 */ mul.s  $f8, $f2, $f2
/* 36F8 */ lw     $gp, 0x6C($sp)
/* 36FC */ mul.s  $f16, $f12, $f12
/* 3700 */ add.s  $f4, $f8, $f16
/* 3704 */ mul.s  $f6, $f14, $f14
/* 3708 */ add.s  $f0, $f4, $f6
/* 370C */ c.eq.s $f22, $f0
/* 3710 */ nop
/* 3714 */ bc1tl  .L373C
/* 3718 */ mov.s  $f20, $f28
/* 371C */ lw     $t9, GOT_sqrtf($gp)
/* 3720 */ mov.s  $f12, $f0
/* 3724 */ jalr   $t9
/* 3728 */ nop
/* 372C */ lw     $gp, 0x6C($sp)
/* 3730 */ b      .L373C
/* 3734 */ mov.s  $f20, $f0
/* 3738 */ mov.s  $f20, $f28
.L373C:
/* 373C */ lwc1   $f18, 0xC0($sp)
/* 3740 */ lwc1   $f16, 0xC4($sp)
/* 3744 */ lui    $at, 0x437A
/* 3748 */ div.s  $f10, $f18, $f20
/* 374C */ mtc1   $at, $f0
/* 3750 */ lwc1   $f18, 0xC8($sp)
/* 3754 */ sll    $s6, $s5, 5
/* 3758 */ sll    $s4, $s3, 5
/* 375C */ sll    $s5, $s7, 5
/* 3760 */ sll    $s3, $fp, 5
/* 3764 */ div.s  $f4, $f16, $f20
/* 3768 */ mul.s  $f8, $f10, $f0
/* 376C */ swc1   $f8, 0xC0($sp)
/* 3770 */ div.s  $f10, $f18, $f20
/* 3774 */ mul.s  $f6, $f4, $f0
/* 3778 */ swc1   $f6, 0xC4($sp)
/* 377C */ mul.s  $f8, $f10, $f0
/* 3780 */ swc1   $f8, 0xC8($sp)
/* 3784 */ lw     $t2, 0x80($s1)
/* 3788 */ andi   $t5, $t2, 0x20
/* 378C */ beql   $t5, $zero, .L3898
/* 3790 */ lhu    $t0, 0x86($s1)
/* 3794 */ lh     $t6, 0x6($s1)
/* 3798 */ lh     $t9, 0x16($s1)
/* 379C */ lbu    $v0, 0x8C($s1)
/* 37A0 */ mtc1   $t6, $f16
/* 37A4 */ mtc1   $t9, $f6
/* 37A8 */ lbu    $t7, 0x1F($s1)
/* 37AC */ cvt.s.w $f4, $f16
/* 37B0 */ lui    $at, 0x4F80
/* 37B4 */ subu   $t8, $t7, $v0
/* 37B8 */ mtc1   $t8, $f10
/* 37BC */ cvt.s.w $f18, $f6
/* 37C0 */ mtc1   $v0, $f6
/* 37C4 */ cvt.s.w $f8, $f10
/* 37C8 */ div.s  $f0, $f4, $f18
/* 37CC */ cvt.s.w $f4, $f6
/* 37D0 */ mul.s  $f16, $f8, $f0
/* 37D4 */ bgezl  $v0, .L37EC
/* 37D8 */ add.s  $f10, $f16, $f4
/* 37DC */ mtc1   $at, $f18
/* 37E0 */ nop
/* 37E4 */ add.s  $f4, $f4, $f18
/* 37E8 */ add.s  $f10, $f16, $f4
.L37EC:
/* 37EC */ lui    $at, 0x4F80
/* 37F0 */ trunc.w.s $f8, $f10
/* 37F4 */ mfc1   $t1, $f8
/* 37F8 */ nop
/* 37FC */ sh     $t1, 0xEA($sp)
/* 3800 */ lbu    $t4, 0x2F($s1)
/* 3804 */ lbu    $v1, 0x8D($s1)
/* 3808 */ subu   $t3, $t4, $v1
/* 380C */ mtc1   $t3, $f6
/* 3810 */ mtc1   $v1, $f4
/* 3814 */ cvt.s.w $f18, $f6
/* 3818 */ cvt.s.w $f10, $f4
/* 381C */ mul.s  $f16, $f18, $f0
/* 3820 */ bgezl  $v1, .L3838
/* 3824 */ add.s  $f6, $f16, $f10
/* 3828 */ mtc1   $at, $f8
/* 382C */ nop
/* 3830 */ add.s  $f10, $f10, $f8
/* 3834 */ add.s  $f6, $f16, $f10
.L3838:
/* 3838 */ lui    $at, 0x4F80
/* 383C */ trunc.w.s $f18, $f6
/* 3840 */ mfc1   $t5, $f18
/* 3844 */ nop
/* 3848 */ sh     $t5, 0xE8($sp)
/* 384C */ lbu    $t6, 0x3F($s1)
/* 3850 */ lbu    $a0, 0x8E($s1)
/* 3854 */ subu   $t9, $t6, $a0
/* 3858 */ mtc1   $t9, $f4
/* 385C */ mtc1   $a0, $f10
/* 3860 */ cvt.s.w $f8, $f4
/* 3864 */ cvt.s.w $f6, $f10
/* 3868 */ mul.s  $f16, $f8, $f0
/* 386C */ bgezl  $a0, .L3884
/* 3870 */ add.s  $f4, $f16, $f6
/* 3874 */ mtc1   $at, $f18
/* 3878 */ nop
/* 387C */ add.s  $f6, $f6, $f18
/* 3880 */ add.s  $f4, $f16, $f6
.L3884:
/* 3884 */ trunc.w.s $f8, $f4
/* 3888 */ mfc1   $t8, $f8
/* 388C */ nop
/* 3890 */ sh     $t8, 0xE6($sp)
/* 3894 */ lhu    $t0, 0x86($s1)
.L3898:
/* 3898 */ lui    $at, 0x4F80
/* 389C */ mtc1   $t0, $f10
/* 38A0 */ bgez   $t0, .L38B4
/* 38A4 */ cvt.s.w $f18, $f10
/* 38A8 */ mtc1   $at, $f16
/* 38AC */ nop
/* 38B0 */ add.s  $f18, $f18, $f16
.L38B4:
/* 38B4 */ lwc1   $f10, 0xC0($sp)
/* 38B8 */ lw     $at, GOT_ro($gp)
/* 38BC */ lw     $t9, 0x80($s1)
/* 38C0 */ trunc.w.s $f16, $f10
/* 38C4 */ lwc1   $f6, %lo(ro_188)($at)
/* 38C8 */ lui    $at, 0x4000
/* 38CC */ mtc1   $at, $f8
/* 38D0 */ mfc1   $t4, $f16
/* 38D4 */ mul.s  $f4, $f18, $f6
/* 38D8 */ andi   $t7, $t9, 0x20
/* 38DC */ sh     $t4, 0x0($s1)
/* 38E0 */ lwc1   $f18, 0xC4($sp)
/* 38E4 */ trunc.w.s $f6, $f18
/* 38E8 */ div.s  $f20, $f8, $f4
/* 38EC */ mfc1   $t2, $f6
/* 38F0 */ nop
/* 38F4 */ sh     $t2, 0x2($s1)
/* 38F8 */ lwc1   $f8, 0xC8($sp)
/* 38FC */ trunc.w.s $f4, $f8
/* 3900 */ mfc1   $t6, $f4
/* 3904 */ beqz   $t7, .L3924
/* 3908 */ sh     $t6, 0x4($s1)
/* 390C */ lh     $t8, 0xEA($sp)
/* 3910 */ sb     $t8, 0xC($s1)
/* 3914 */ lh     $t0, 0xE8($sp)
/* 3918 */ sb     $t0, 0xD($s1)
/* 391C */ lh     $t1, 0xE6($sp)
/* 3920 */ sb     $t1, 0xE($s1)
.L3924:
/* 3924 */ sh     $s6, 0x8($s1)
/* 3928 */ sh     $s4, 0xA($s1)
/* 392C */ lwc1   $f16, 0xD8($sp)
/* 3930 */ lwc1   $f10, 0x58($s1)
/* 3934 */ lwc1   $f8, 0xC0($sp)
/* 3938 */ addiu  $s0, $s1, 0x10
/* 393C */ sub.s  $f18, $f10, $f16
/* 3940 */ mul.s  $f6, $f18, $f20
/* 3944 */ add.s  $f4, $f6, $f8
/* 3948 */ trunc.w.s $f10, $f4
/* 394C */ mfc1   $t3, $f10
/* 3950 */ nop
/* 3954 */ sh     $t3, 0x0($s0)
/* 3958 */ lwc1   $f18, 0xDC($sp)
/* 395C */ lwc1   $f16, 0x5C($s1)
/* 3960 */ lwc1   $f4, 0xC4($sp)
/* 3964 */ sub.s  $f6, $f16, $f18
/* 3968 */ mul.s  $f8, $f6, $f20
/* 396C */ add.s  $f10, $f8, $f4
/* 3970 */ trunc.w.s $f16, $f10
/* 3974 */ mfc1   $t5, $f16
/* 3978 */ nop
/* 397C */ sh     $t5, 0x2($s0)
/* 3980 */ lwc1   $f6, 0xE0($sp)
/* 3984 */ lwc1   $f18, 0x60($s1)
/* 3988 */ lwc1   $f10, 0xC8($sp)
/* 398C */ sub.s  $f8, $f18, $f6
/* 3990 */ mul.s  $f4, $f8, $f20
/* 3994 */ add.s  $f16, $f4, $f10
/* 3998 */ trunc.w.s $f18, $f16
/* 399C */ mfc1   $t9, $f18
/* 39A0 */ nop
/* 39A4 */ sh     $t9, 0x4($s0)
/* 39A8 */ lw     $t7, 0x80($s1)
/* 39AC */ lh     $t0, 0xEA($sp)
/* 39B0 */ andi   $t8, $t7, 0x20
/* 39B4 */ beql   $t8, $zero, .L39D4
/* 39B8 */ sh     $s5, 0x8($s0)
/* 39BC */ sb     $t0, 0xC($s0)
/* 39C0 */ lh     $t1, 0xE8($sp)
/* 39C4 */ sb     $t1, 0xD($s0)
/* 39C8 */ lh     $t4, 0xE6($sp)
/* 39CC */ sb     $t4, 0xE($s0)
/* 39D0 */ sh     $s5, 0x8($s0)
.L39D4:
/* 39D4 */ sh     $s4, 0xA($s0)
/* 39D8 */ lwc1   $f8, 0xD8($sp)
/* 39DC */ lwc1   $f6, 0x58($s1)
/* 39E0 */ lwc1   $f16, 0xC0($sp)
/* 39E4 */ addiu  $s0, $s0, 0x10
/* 39E8 */ sub.s  $f4, $f6, $f8
/* 39EC */ mul.s  $f10, $f4, $f20
/* 39F0 */ sub.s  $f18, $f10, $f16
/* 39F4 */ trunc.w.s $f6, $f18
/* 39F8 */ mfc1   $t2, $f6
/* 39FC */ nop
/* 3A00 */ sh     $t2, 0x0($s0)
/* 3A04 */ lwc1   $f4, 0xDC($sp)
/* 3A08 */ lwc1   $f8, 0x5C($s1)
/* 3A0C */ lwc1   $f18, 0xC4($sp)
/* 3A10 */ sub.s  $f10, $f8, $f4
/* 3A14 */ mul.s  $f16, $f10, $f20
/* 3A18 */ sub.s  $f6, $f16, $f18
/* 3A1C */ trunc.w.s $f8, $f6
/* 3A20 */ mfc1   $t6, $f8
/* 3A24 */ nop
/* 3A28 */ sh     $t6, 0x2($s0)
/* 3A2C */ lwc1   $f10, 0xE0($sp)
/* 3A30 */ lwc1   $f4, 0x60($s1)
/* 3A34 */ lwc1   $f6, 0xC8($sp)
/* 3A38 */ sub.s  $f16, $f4, $f10
/* 3A3C */ mul.s  $f18, $f16, $f20
/* 3A40 */ sub.s  $f8, $f18, $f6
/* 3A44 */ trunc.w.s $f4, $f8
/* 3A48 */ mfc1   $t7, $f4
/* 3A4C */ nop
/* 3A50 */ sh     $t7, 0x4($s0)
/* 3A54 */ lw     $t8, 0x80($s1)
/* 3A58 */ lh     $t1, 0xEA($sp)
/* 3A5C */ andi   $t0, $t8, 0x20
/* 3A60 */ beql   $t0, $zero, .L3A80
/* 3A64 */ sh     $s5, 0x8($s0)
/* 3A68 */ sb     $t1, 0xC($s0)
/* 3A6C */ lh     $t4, 0xE8($sp)
/* 3A70 */ sb     $t4, 0xD($s0)
/* 3A74 */ lh     $t3, 0xE6($sp)
/* 3A78 */ sb     $t3, 0xE($s0)
/* 3A7C */ sh     $s5, 0x8($s0)
.L3A80:
/* 3A80 */ sh     $s3, 0xA($s0)
/* 3A84 */ lwc1   $f10, 0xC0($sp)
/* 3A88 */ addiu  $s0, $s0, 0x10
/* 3A8C */ trunc.w.s $f16, $f10
/* 3A90 */ mfc1   $t9, $f16
/* 3A94 */ nop
/* 3A98 */ negu   $t7, $t9
/* 3A9C */ sh     $t7, 0x0($s0)
/* 3AA0 */ lwc1   $f18, 0xC4($sp)
/* 3AA4 */ trunc.w.s $f6, $f18
/* 3AA8 */ mfc1   $t4, $f6
/* 3AAC */ nop
/* 3AB0 */ negu   $t3, $t4
/* 3AB4 */ sh     $t3, 0x2($s0)
/* 3AB8 */ lwc1   $f8, 0xC8($sp)
/* 3ABC */ trunc.w.s $f4, $f8
/* 3AC0 */ mfc1   $t9, $f4
/* 3AC4 */ nop
/* 3AC8 */ negu   $t7, $t9
/* 3ACC */ sh     $t7, 0x4($s0)
/* 3AD0 */ lw     $t8, 0x80($s1)
/* 3AD4 */ lh     $t1, 0xEA($sp)
/* 3AD8 */ andi   $t0, $t8, 0x20
/* 3ADC */ beql   $t0, $zero, .L3AFC
/* 3AE0 */ sh     $s6, 0x8($s0)
/* 3AE4 */ sb     $t1, 0xC($s0)
/* 3AE8 */ lh     $t4, 0xE8($sp)
/* 3AEC */ sb     $t4, 0xD($s0)
/* 3AF0 */ lh     $t3, 0xE6($sp)
/* 3AF4 */ sb     $t3, 0xE($s0)
/* 3AF8 */ sh     $s6, 0x8($s0)
.L3AFC:
/* 3AFC */ b      .L4604
/* 3B00 */ sh     $s3, 0xA($s0)
.L3B04:
/* 3B04 */ bgez   $t2, .L40BC
/* 3B08 */ lui    $at, 0x3000
/* 3B0C */ and    $t5, $v0, $at
/* 3B10 */ bnez   $t5, .L40BC
/* 3B14 */ addiu  $a1, $sp, 0x10C
/* 3B18 */ swc1   $f22, 0x12C($sp)
/* 3B1C */ swc1   $f22, 0x130($sp)
/* 3B20 */ swc1   $f22, 0x134($sp)
/* 3B24 */ lwc1   $f10, 0x4C($s1)
/* 3B28 */ lw     $v0, GOT_D_8008C950($gp)
/* 3B2C */ lwc1   $f18, 0x50($s1)
/* 3B30 */ trunc.w.s $f16, $f10
/* 3B34 */ lbu    $t0, 0x0($v0)
/* 3B38 */ lh     $t4, 0x40($s1)
/* 3B3C */ trunc.w.s $f6, $f18
/* 3B40 */ mfc1   $t9, $f16
/* 3B44 */ lwc1   $f8, 0x54($s1)
/* 3B48 */ addiu  $s2, $s2, 0x6
/* 3B4C */ sll    $t7, $t9, 16
/* 3B50 */ sra    $t8, $t7, 16
/* 3B54 */ multu  $t8, $t0
/* 3B58 */ mfc1   $t5, $f6
/* 3B5C */ trunc.w.s $f4, $f8
/* 3B60 */ lh     $t0, 0x42($s1)
/* 3B64 */ sll    $t6, $t5, 16
/* 3B68 */ sra    $t9, $t6, 16
/* 3B6C */ mflo   $t1
/* 3B70 */ addu   $t3, $t4, $t1
/* 3B74 */ sh     $t3, 0x40($s1)
/* 3B78 */ lbu    $t7, 0x0($v0)
/* 3B7C */ mfc1   $t3, $f4
/* 3B80 */ multu  $t9, $t7
/* 3B84 */ sll    $t2, $t3, 16
/* 3B88 */ sra    $t5, $t2, 16
/* 3B8C */ lh     $t7, 0x44($s1)
/* 3B90 */ mflo   $t8
/* 3B94 */ addu   $t4, $t0, $t8
/* 3B98 */ sh     $t4, 0x42($s1)
/* 3B9C */ lbu    $t6, 0x0($v0)
/* 3BA0 */ multu  $t5, $t6
/* 3BA4 */ mflo   $t9
/* 3BA8 */ addu   $t0, $t7, $t9
/* 3BAC */ sh     $t0, 0x44($s1)
/* 3BB0 */ swc1   $f28, 0x128($sp)
/* 3BB4 */ lh     $t8, -0x6($s2)
/* 3BB8 */ mtc1   $t8, $f10
/* 3BBC */ nop
/* 3BC0 */ cvt.s.w $f16, $f10
/* 3BC4 */ swc1   $f16, 0x10C($sp)
/* 3BC8 */ lh     $t4, -0x4($s2)
/* 3BCC */ mtc1   $t4, $f18
/* 3BD0 */ nop
/* 3BD4 */ cvt.s.w $f6, $f18
/* 3BD8 */ swc1   $f6, 0x110($sp)
/* 3BDC */ lh     $t1, -0x2($s2)
/* 3BE0 */ mtc1   $t1, $f8
/* 3BE4 */ nop
/* 3BE8 */ cvt.s.w $f4, $f8
/* 3BEC */ swc1   $f4, 0x114($sp)
/* 3BF0 */ lw     $t3, 0x80($s1)
/* 3BF4 */ andi   $t2, $t3, 0x20
/* 3BF8 */ beqz   $t2, .L3D00
/* 3BFC */ nop
/* 3C00 */ lh     $t5, 0x6($s1)
/* 3C04 */ lh     $t6, 0x16($s1)
/* 3C08 */ lbu    $v0, 0x8C($s1)
/* 3C0C */ mtc1   $t5, $f10
/* 3C10 */ mtc1   $t6, $f18
/* 3C14 */ lbu    $t7, 0x1F($s1)
/* 3C18 */ cvt.s.w $f16, $f10
/* 3C1C */ lui    $at, 0x4F80
/* 3C20 */ subu   $t9, $t7, $v0
/* 3C24 */ mtc1   $t9, $f8
/* 3C28 */ cvt.s.w $f6, $f18
/* 3C2C */ mtc1   $v0, $f18
/* 3C30 */ cvt.s.w $f4, $f8
/* 3C34 */ div.s  $f0, $f16, $f6
/* 3C38 */ cvt.s.w $f16, $f18
/* 3C3C */ mul.s  $f10, $f4, $f0
/* 3C40 */ bgezl  $v0, .L3C58
/* 3C44 */ add.s  $f8, $f10, $f16
/* 3C48 */ mtc1   $at, $f6
/* 3C4C */ nop
/* 3C50 */ add.s  $f16, $f16, $f6
/* 3C54 */ add.s  $f8, $f10, $f16
.L3C58:
/* 3C58 */ lui    $at, 0x4F80
/* 3C5C */ trunc.w.s $f4, $f8
/* 3C60 */ mfc1   $t8, $f4
/* 3C64 */ nop
/* 3C68 */ sh     $t8, 0xEA($sp)
/* 3C6C */ lbu    $t4, 0x2F($s1)
/* 3C70 */ lbu    $v1, 0x8D($s1)
/* 3C74 */ subu   $t1, $t4, $v1
/* 3C78 */ mtc1   $t1, $f18
/* 3C7C */ mtc1   $v1, $f16
/* 3C80 */ cvt.s.w $f6, $f18
/* 3C84 */ cvt.s.w $f8, $f16
/* 3C88 */ mul.s  $f10, $f6, $f0
/* 3C8C */ bgezl  $v1, .L3CA4
/* 3C90 */ add.s  $f18, $f10, $f8
/* 3C94 */ mtc1   $at, $f4
/* 3C98 */ nop
/* 3C9C */ add.s  $f8, $f8, $f4
/* 3CA0 */ add.s  $f18, $f10, $f8
.L3CA4:
/* 3CA4 */ lui    $at, 0x4F80
/* 3CA8 */ trunc.w.s $f6, $f18
/* 3CAC */ mfc1   $t2, $f6
/* 3CB0 */ nop
/* 3CB4 */ sh     $t2, 0xE8($sp)
/* 3CB8 */ lbu    $t5, 0x3F($s1)
/* 3CBC */ lbu    $a0, 0x8E($s1)
/* 3CC0 */ subu   $t6, $t5, $a0
/* 3CC4 */ mtc1   $t6, $f16
/* 3CC8 */ mtc1   $a0, $f8
/* 3CCC */ cvt.s.w $f4, $f16
/* 3CD0 */ cvt.s.w $f18, $f8
/* 3CD4 */ mul.s  $f10, $f4, $f0
/* 3CD8 */ bgezl  $a0, .L3CF0
/* 3CDC */ add.s  $f16, $f10, $f18
/* 3CE0 */ mtc1   $at, $f6
/* 3CE4 */ nop
/* 3CE8 */ add.s  $f18, $f18, $f6
/* 3CEC */ add.s  $f16, $f10, $f18
.L3CF0:
/* 3CF0 */ trunc.w.s $f4, $f16
/* 3CF4 */ mfc1   $t9, $f4
/* 3CF8 */ nop
/* 3CFC */ sh     $t9, 0xE6($sp)
.L3D00:
/* 3D00 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3D04 */ sh     $zero, 0x124($sp)
/* 3D08 */ sh     $zero, 0x122($sp)
/* 3D0C */ lh     $t0, 0x40($s1)
/* 3D10 */ addiu  $a0, $sp, 0x120
/* 3D14 */ jalr   $t9
/* 3D18 */ sh     $t0, 0x120($sp)
/* 3D1C */ lw     $gp, 0x6C($sp)
/* 3D20 */ lh     $t8, 0x42($s1)
/* 3D24 */ addiu  $a0, $sp, 0x120
/* 3D28 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3D2C */ sh     $t8, 0x124($sp)
/* 3D30 */ lh     $t4, 0x44($s1)
/* 3D34 */ sh     $zero, 0x120($sp)
/* 3D38 */ addiu  $a1, $sp, 0x10C
/* 3D3C */ jalr   $t9
/* 3D40 */ sh     $t4, 0x122($sp)
/* 3D44 */ lwc1   $f8, 0x10C($sp)
/* 3D48 */ lw     $gp, 0x6C($sp)
/* 3D4C */ lw     $t9, 0x80($s1)
/* 3D50 */ trunc.w.s $f6, $f8
/* 3D54 */ sll    $s6, $s5, 5
/* 3D58 */ andi   $t0, $t9, 0x20
/* 3D5C */ sll    $s4, $s3, 5
/* 3D60 */ mfc1   $t3, $f6
/* 3D64 */ nop
/* 3D68 */ sh     $t3, 0x0($s1)
/* 3D6C */ lwc1   $f10, 0x110($sp)
/* 3D70 */ trunc.w.s $f18, $f10
/* 3D74 */ mfc1   $t5, $f18
/* 3D78 */ nop
/* 3D7C */ sh     $t5, 0x2($s1)
/* 3D80 */ lwc1   $f16, 0x114($sp)
/* 3D84 */ trunc.w.s $f4, $f16
/* 3D88 */ mfc1   $t7, $f4
/* 3D8C */ beqz   $t0, .L3DAC
/* 3D90 */ sh     $t7, 0x4($s1)
/* 3D94 */ lh     $t8, 0xEA($sp)
/* 3D98 */ sb     $t8, 0xC($s1)
/* 3D9C */ lh     $t4, 0xE8($sp)
/* 3DA0 */ sb     $t4, 0xD($s1)
/* 3DA4 */ lh     $t1, 0xE6($sp)
/* 3DA8 */ sb     $t1, 0xE($s1)
.L3DAC:
/* 3DAC */ sh     $s6, 0x8($s1)
/* 3DB0 */ sh     $s4, 0xA($s1)
/* 3DB4 */ lh     $t3, 0x0($s2)
/* 3DB8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3DBC */ addiu  $s0, $s1, 0x10
/* 3DC0 */ mtc1   $t3, $f8
/* 3DC4 */ addiu  $s2, $s2, 0x6
/* 3DC8 */ addiu  $a0, $sp, 0x120
/* 3DCC */ cvt.s.w $f6, $f8
/* 3DD0 */ addiu  $a1, $sp, 0x10C
/* 3DD4 */ swc1   $f6, 0x10C($sp)
/* 3DD8 */ lh     $t2, -0x4($s2)
/* 3DDC */ mtc1   $t2, $f10
/* 3DE0 */ nop
/* 3DE4 */ cvt.s.w $f18, $f10
/* 3DE8 */ swc1   $f18, 0x110($sp)
/* 3DEC */ lh     $t5, -0x2($s2)
/* 3DF0 */ sh     $zero, 0x124($sp)
/* 3DF4 */ sh     $zero, 0x122($sp)
/* 3DF8 */ mtc1   $t5, $f16
/* 3DFC */ nop
/* 3E00 */ cvt.s.w $f4, $f16
/* 3E04 */ swc1   $f4, 0x114($sp)
/* 3E08 */ lh     $t6, 0x40($s1)
/* 3E0C */ jalr   $t9
/* 3E10 */ sh     $t6, 0x120($sp)
/* 3E14 */ lh     $t7, 0x42($s1)
/* 3E18 */ lw     $gp, 0x6C($sp)
/* 3E1C */ addiu  $a0, $sp, 0x120
/* 3E20 */ sh     $t7, 0x124($sp)
/* 3E24 */ lh     $t9, 0x44($s1)
/* 3E28 */ sh     $zero, 0x120($sp)
/* 3E2C */ addiu  $a1, $sp, 0x10C
/* 3E30 */ sh     $t9, 0x122($sp)
/* 3E34 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3E38 */ jalr   $t9
/* 3E3C */ nop
/* 3E40 */ lwc1   $f8, 0x10C($sp)
/* 3E44 */ lw     $gp, 0x6C($sp)
/* 3E48 */ sll    $s5, $s7, 5
/* 3E4C */ trunc.w.s $f6, $f8
/* 3E50 */ mfc1   $t8, $f6
/* 3E54 */ nop
/* 3E58 */ sh     $t8, 0x0($s0)
/* 3E5C */ lwc1   $f10, 0x110($sp)
/* 3E60 */ trunc.w.s $f18, $f10
/* 3E64 */ mfc1   $t1, $f18
/* 3E68 */ nop
/* 3E6C */ sh     $t1, 0x2($s0)
/* 3E70 */ lwc1   $f16, 0x114($sp)
/* 3E74 */ trunc.w.s $f4, $f16
/* 3E78 */ mfc1   $t2, $f4
/* 3E7C */ nop
/* 3E80 */ sh     $t2, 0x4($s0)
/* 3E84 */ lw     $t5, 0x80($s1)
/* 3E88 */ lh     $t7, 0xEA($sp)
/* 3E8C */ andi   $t6, $t5, 0x20
/* 3E90 */ beql   $t6, $zero, .L3EB0
/* 3E94 */ sh     $s5, 0x8($s0)
/* 3E98 */ sb     $t7, 0xC($s0)
/* 3E9C */ lh     $t9, 0xE8($sp)
/* 3EA0 */ sb     $t9, 0xD($s0)
/* 3EA4 */ lh     $t0, 0xE6($sp)
/* 3EA8 */ sb     $t0, 0xE($s0)
/* 3EAC */ sh     $s5, 0x8($s0)
.L3EB0:
/* 3EB0 */ sh     $s4, 0xA($s0)
/* 3EB4 */ lh     $t8, 0x0($s2)
/* 3EB8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3EBC */ addiu  $s0, $s0, 0x10
/* 3EC0 */ mtc1   $t8, $f8
/* 3EC4 */ addiu  $s2, $s2, 0x6
/* 3EC8 */ addiu  $a0, $sp, 0x120
/* 3ECC */ cvt.s.w $f6, $f8
/* 3ED0 */ addiu  $a1, $sp, 0x10C
/* 3ED4 */ swc1   $f6, 0x10C($sp)
/* 3ED8 */ lh     $t4, -0x4($s2)
/* 3EDC */ mtc1   $t4, $f10
/* 3EE0 */ nop
/* 3EE4 */ cvt.s.w $f18, $f10
/* 3EE8 */ swc1   $f18, 0x110($sp)
/* 3EEC */ lh     $t1, -0x2($s2)
/* 3EF0 */ sh     $zero, 0x124($sp)
/* 3EF4 */ sh     $zero, 0x122($sp)
/* 3EF8 */ mtc1   $t1, $f16
/* 3EFC */ nop
/* 3F00 */ cvt.s.w $f4, $f16
/* 3F04 */ swc1   $f4, 0x114($sp)
/* 3F08 */ lh     $t3, 0x40($s1)
/* 3F0C */ jalr   $t9
/* 3F10 */ sh     $t3, 0x120($sp)
/* 3F14 */ lw     $gp, 0x6C($sp)
/* 3F18 */ lh     $t2, 0x42($s1)
/* 3F1C */ addiu  $a0, $sp, 0x120
/* 3F20 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3F24 */ sh     $t2, 0x124($sp)
/* 3F28 */ lh     $t5, 0x44($s1)
/* 3F2C */ sh     $zero, 0x120($sp)
/* 3F30 */ addiu  $a1, $sp, 0x10C
/* 3F34 */ jalr   $t9
/* 3F38 */ sh     $t5, 0x122($sp)
/* 3F3C */ lwc1   $f8, 0x10C($sp)
/* 3F40 */ lw     $gp, 0x6C($sp)
/* 3F44 */ sll    $s3, $fp, 5
/* 3F48 */ trunc.w.s $f6, $f8
/* 3F4C */ mfc1   $t7, $f6
/* 3F50 */ nop
/* 3F54 */ sh     $t7, 0x0($s0)
/* 3F58 */ lwc1   $f10, 0x110($sp)
/* 3F5C */ trunc.w.s $f18, $f10
/* 3F60 */ mfc1   $t0, $f18
/* 3F64 */ nop
/* 3F68 */ sh     $t0, 0x2($s0)
/* 3F6C */ lwc1   $f16, 0x114($sp)
/* 3F70 */ trunc.w.s $f4, $f16
/* 3F74 */ mfc1   $t4, $f4
/* 3F78 */ nop
/* 3F7C */ sh     $t4, 0x4($s0)
/* 3F80 */ lw     $t1, 0x80($s1)
/* 3F84 */ lh     $t2, 0xEA($sp)
/* 3F88 */ andi   $t3, $t1, 0x20
/* 3F8C */ beql   $t3, $zero, .L3FAC
/* 3F90 */ sh     $s5, 0x8($s0)
/* 3F94 */ sb     $t2, 0xC($s0)
/* 3F98 */ lh     $t5, 0xE8($sp)
/* 3F9C */ sb     $t5, 0xD($s0)
/* 3FA0 */ lh     $t6, 0xE6($sp)
/* 3FA4 */ sb     $t6, 0xE($s0)
/* 3FA8 */ sh     $s5, 0x8($s0)
.L3FAC:
/* 3FAC */ sh     $s3, 0xA($s0)
/* 3FB0 */ lh     $t7, 0x0($s2)
/* 3FB4 */ addiu  $s0, $s0, 0x10
/* 3FB8 */ addiu  $s2, $s2, 0x4
/* 3FBC */ mtc1   $t7, $f8
/* 3FC0 */ addiu  $a0, $sp, 0x120
/* 3FC4 */ addiu  $a1, $sp, 0x10C
/* 3FC8 */ cvt.s.w $f6, $f8
/* 3FCC */ swc1   $f6, 0x10C($sp)
/* 3FD0 */ lh     $t9, -0x2($s2)
/* 3FD4 */ mtc1   $t9, $f10
/* 3FD8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 3FDC */ cvt.s.w $f18, $f10
/* 3FE0 */ swc1   $f18, 0x110($sp)
/* 3FE4 */ lh     $t0, 0x0($s2)
/* 3FE8 */ sh     $zero, 0x124($sp)
/* 3FEC */ sh     $zero, 0x122($sp)
/* 3FF0 */ mtc1   $t0, $f16
/* 3FF4 */ nop
/* 3FF8 */ cvt.s.w $f4, $f16
/* 3FFC */ swc1   $f4, 0x114($sp)
/* 4000 */ lh     $t8, 0x40($s1)
/* 4004 */ jalr   $t9
/* 4008 */ sh     $t8, 0x120($sp)
/* 400C */ lw     $gp, 0x6C($sp)
/* 4010 */ lh     $t4, 0x42($s1)
/* 4014 */ addiu  $a0, $sp, 0x120
/* 4018 */ lw     $t9, GOT_vec3fRotate($gp)
/* 401C */ sh     $t4, 0x124($sp)
/* 4020 */ lh     $t1, 0x44($s1)
/* 4024 */ sh     $zero, 0x120($sp)
/* 4028 */ addiu  $a1, $sp, 0x10C
/* 402C */ jalr   $t9
/* 4030 */ sh     $t1, 0x122($sp)
/* 4034 */ lwc1   $f8, 0x10C($sp)
/* 4038 */ lw     $gp, 0x6C($sp)
/* 403C */ trunc.w.s $f6, $f8
/* 4040 */ mfc1   $t2, $f6
/* 4044 */ nop
/* 4048 */ sh     $t2, 0x0($s0)
/* 404C */ lwc1   $f10, 0x110($sp)
/* 4050 */ trunc.w.s $f18, $f10
/* 4054 */ mfc1   $t6, $f18
/* 4058 */ nop
/* 405C */ sh     $t6, 0x2($s0)
/* 4060 */ lwc1   $f16, 0x114($sp)
/* 4064 */ trunc.w.s $f4, $f16
/* 4068 */ mfc1   $t9, $f4
/* 406C */ nop
/* 4070 */ sh     $t9, 0x4($s0)
/* 4074 */ lw     $t0, 0x80($s1)
/* 4078 */ lh     $t4, 0xEA($sp)
/* 407C */ andi   $t8, $t0, 0x20
/* 4080 */ beql   $t8, $zero, .L40A0
/* 4084 */ sh     $s6, 0x8($s0)
/* 4088 */ sb     $t4, 0xC($s0)
/* 408C */ lh     $t1, 0xE8($sp)
/* 4090 */ sb     $t1, 0xD($s0)
/* 4094 */ lh     $t3, 0xE6($sp)
/* 4098 */ sb     $t3, 0xE($s0)
/* 409C */ sh     $s6, 0x8($s0)
.L40A0:
/* 40A0 */ sh     $s3, 0xA($s0)
/* 40A4 */ lw     $t2, 0x7C($s1)
/* 40A8 */ sll    $t5, $t2, 4
/* 40AC */ bgezl  $t5, .L4608
/* 40B0 */ lh     $t6, 0x14C($sp)
/* 40B4 */ b      .L4608
/* 40B8 */ lh     $t6, 0x14C($sp)
.L40BC:
/* 40BC */ andi   $t6, $v0, 0x20
/* 40C0 */ beqz   $t6, .L42B4
/* 40C4 */ andi   $t5, $v0, 0x100
/* 40C8 */ lh     $t7, 0x6($s1)
/* 40CC */ lh     $t9, 0x16($s1)
/* 40D0 */ lbu    $v0, 0x8C($s1)
/* 40D4 */ mtc1   $t7, $f8
/* 40D8 */ mtc1   $t9, $f10
/* 40DC */ lbu    $t0, 0x1F($s1)
/* 40E0 */ cvt.s.w $f6, $f8
/* 40E4 */ lui    $at, 0x4F80
/* 40E8 */ subu   $t8, $t0, $v0
/* 40EC */ mtc1   $t8, $f16
/* 40F0 */ cvt.s.w $f18, $f10
/* 40F4 */ mtc1   $v0, $f10
/* 40F8 */ cvt.s.w $f4, $f16
/* 40FC */ div.s  $f0, $f6, $f18
/* 4100 */ cvt.s.w $f6, $f10
/* 4104 */ mul.s  $f8, $f4, $f0
/* 4108 */ bgezl  $v0, .L4120
/* 410C */ add.s  $f16, $f8, $f6
/* 4110 */ mtc1   $at, $f18
/* 4114 */ nop
/* 4118 */ add.s  $f6, $f6, $f18
/* 411C */ add.s  $f16, $f8, $f6
.L4120:
/* 4120 */ lui    $at, 0x4F80
/* 4124 */ trunc.w.s $f4, $f16
/* 4128 */ mfc1   $t1, $f4
/* 412C */ nop
/* 4130 */ sh     $t1, 0xEA($sp)
/* 4134 */ lbu    $t3, 0x2F($s1)
/* 4138 */ lbu    $v1, 0x8D($s1)
/* 413C */ subu   $t2, $t3, $v1
/* 4140 */ mtc1   $t2, $f10
/* 4144 */ mtc1   $v1, $f6
/* 4148 */ cvt.s.w $f18, $f10
/* 414C */ cvt.s.w $f16, $f6
/* 4150 */ mul.s  $f8, $f18, $f0
/* 4154 */ bgezl  $v1, .L416C
/* 4158 */ add.s  $f10, $f8, $f16
/* 415C */ mtc1   $at, $f4
/* 4160 */ nop
/* 4164 */ add.s  $f16, $f16, $f4
/* 4168 */ add.s  $f10, $f8, $f16
.L416C:
/* 416C */ lui    $at, 0x4F80
/* 4170 */ trunc.w.s $f18, $f10
/* 4174 */ mfc1   $t6, $f18
/* 4178 */ nop
/* 417C */ sh     $t6, 0xE8($sp)
/* 4180 */ lbu    $t7, 0x3F($s1)
/* 4184 */ lbu    $a0, 0x8E($s1)
/* 4188 */ subu   $t9, $t7, $a0
/* 418C */ mtc1   $t9, $f6
/* 4190 */ mtc1   $a0, $f16
/* 4194 */ cvt.s.w $f4, $f6
/* 4198 */ cvt.s.w $f10, $f16
/* 419C */ mul.s  $f8, $f4, $f0
/* 41A0 */ bgezl  $a0, .L41B8
/* 41A4 */ add.s  $f6, $f8, $f10
/* 41A8 */ mtc1   $at, $f18
/* 41AC */ nop
/* 41B0 */ add.s  $f10, $f10, $f18
/* 41B4 */ add.s  $f6, $f8, $f10
.L41B8:
/* 41B8 */ sll    $s6, $s5, 5
/* 41BC */ sll    $s4, $s3, 5
/* 41C0 */ sll    $s5, $s7, 5
/* 41C4 */ trunc.w.s $f4, $f6
/* 41C8 */ sll    $s3, $fp, 5
/* 41CC */ addiu  $s0, $s1, 0x30
/* 41D0 */ addiu  $s2, $s2, 0x16
/* 41D4 */ mfc1   $t8, $f4
/* 41D8 */ nop
/* 41DC */ sh     $t8, 0xE6($sp)
/* 41E0 */ lh     $t4, -0x16($s2)
/* 41E4 */ sh     $t4, 0x0($s1)
/* 41E8 */ lh     $t1, -0x14($s2)
/* 41EC */ sh     $t1, 0x2($s1)
/* 41F0 */ lh     $t3, -0x12($s2)
/* 41F4 */ sh     $t3, 0x4($s1)
/* 41F8 */ lh     $v0, 0xEA($sp)
/* 41FC */ sb     $v0, 0xC($s1)
/* 4200 */ lh     $v1, 0xE8($sp)
/* 4204 */ sb     $v1, 0xD($s1)
/* 4208 */ lh     $a0, 0xE6($sp)
/* 420C */ sh     $s6, 0x8($s1)
/* 4210 */ sh     $s4, 0xA($s1)
/* 4214 */ sb     $a0, 0xE($s1)
/* 4218 */ lh     $t2, -0x10($s2)
/* 421C */ sh     $t2, 0x10($s1)
/* 4220 */ lh     $t5, -0xE($s2)
/* 4224 */ sh     $t5, 0x12($s1)
/* 4228 */ lh     $t6, -0xC($s2)
/* 422C */ sh     $s5, 0x18($s1)
/* 4230 */ sh     $s4, 0x1A($s1)
/* 4234 */ sb     $v0, 0x1C($s1)
/* 4238 */ sb     $v1, 0x1D($s1)
/* 423C */ sb     $a0, 0x1E($s1)
/* 4240 */ sh     $t6, 0x14($s1)
/* 4244 */ lh     $t7, -0xA($s2)
/* 4248 */ sh     $t7, 0x20($s1)
/* 424C */ lh     $t9, -0x8($s2)
/* 4250 */ sh     $t9, 0x22($s1)
/* 4254 */ lh     $t0, -0x6($s2)
/* 4258 */ sh     $s5, 0x28($s1)
/* 425C */ sh     $s3, 0x2A($s1)
/* 4260 */ sb     $v0, 0x2C($s1)
/* 4264 */ sb     $v1, 0x2D($s1)
/* 4268 */ sb     $a0, 0x2E($s1)
/* 426C */ sh     $t0, 0x24($s1)
/* 4270 */ lh     $t8, -0x4($s2)
/* 4274 */ sh     $t8, 0x0($s0)
/* 4278 */ lh     $t4, -0x2($s2)
/* 427C */ sh     $t4, 0x2($s0)
/* 4280 */ lh     $t1, 0x0($s2)
/* 4284 */ sh     $s6, 0x8($s0)
/* 4288 */ sh     $s3, 0xA($s0)
/* 428C */ sb     $v0, 0xC($s0)
/* 4290 */ sb     $v1, 0xD($s0)
/* 4294 */ sb     $a0, 0xE($s0)
/* 4298 */ sh     $t1, 0x4($s0)
/* 429C */ lw     $t3, 0x7C($s1)
/* 42A0 */ sll    $t2, $t3, 4
/* 42A4 */ bgezl  $t2, .L4608
/* 42A8 */ lh     $t6, 0x14C($sp)
/* 42AC */ b      .L4608
/* 42B0 */ lh     $t6, 0x14C($sp)
.L42B4:
/* 42B4 */ beqz   $t5, .L439C
/* 42B8 */ andi   $t9, $v0, 0x400
/* 42BC */ lh     $t6, 0x0($s2)
/* 42C0 */ sll    $s6, $s5, 5
/* 42C4 */ sll    $s4, $s3, 5
/* 42C8 */ sh     $t6, 0x0($s1)
/* 42CC */ lh     $t7, 0x2($s2)
/* 42D0 */ sll    $s5, $s7, 5
/* 42D4 */ sll    $s3, $fp, 5
/* 42D8 */ sh     $t7, 0x2($s1)
/* 42DC */ lh     $t9, 0x2($s1)
/* 42E0 */ addiu  $s0, $s1, 0x30
/* 42E4 */ addiu  $s2, $s2, 0x16
/* 42E8 */ sll    $t0, $t9, 3
/* 42EC */ sh     $t0, 0x2($s1)
/* 42F0 */ lh     $t8, -0x12($s2)
/* 42F4 */ sh     $s6, 0x8($s1)
/* 42F8 */ sh     $s4, 0xA($s1)
/* 42FC */ sh     $t8, 0x4($s1)
/* 4300 */ lh     $t4, -0x10($s2)
/* 4304 */ sh     $t4, 0x10($s1)
/* 4308 */ lh     $t1, -0xE($s2)
/* 430C */ sh     $t1, 0x12($s1)
/* 4310 */ lh     $t3, 0x12($s1)
/* 4314 */ sll    $t2, $t3, 3
/* 4318 */ sh     $t2, 0x12($s1)
/* 431C */ lh     $t5, -0xC($s2)
/* 4320 */ sh     $s5, 0x18($s1)
/* 4324 */ sh     $s4, 0x1A($s1)
/* 4328 */ sh     $t5, 0x14($s1)
/* 432C */ lh     $t6, -0xA($s2)
/* 4330 */ sh     $t6, 0x20($s1)
/* 4334 */ lh     $t7, -0x8($s2)
/* 4338 */ sh     $t7, 0x22($s1)
/* 433C */ lh     $t9, 0x22($s1)
/* 4340 */ sll    $t0, $t9, 3
/* 4344 */ sh     $t0, 0x22($s1)
/* 4348 */ lh     $t8, -0x6($s2)
/* 434C */ sh     $s5, 0x28($s1)
/* 4350 */ sh     $s3, 0x2A($s1)
/* 4354 */ sh     $t8, 0x24($s1)
/* 4358 */ lh     $t4, -0x4($s2)
/* 435C */ sh     $t4, 0x0($s0)
/* 4360 */ lh     $t1, -0x2($s2)
/* 4364 */ sh     $t1, 0x2($s0)
/* 4368 */ lh     $t3, 0x2($s0)
/* 436C */ sll    $t2, $t3, 3
/* 4370 */ sh     $t2, 0x2($s0)
/* 4374 */ lh     $t5, 0x0($s2)
/* 4378 */ sh     $s6, 0x8($s0)
/* 437C */ sh     $s3, 0xA($s0)
/* 4380 */ sh     $t5, 0x4($s0)
/* 4384 */ lw     $t6, 0x7C($s1)
/* 4388 */ sll    $t7, $t6, 4
/* 438C */ bgezl  $t7, .L4608
/* 4390 */ lh     $t6, 0x14C($sp)
/* 4394 */ b      .L4608
/* 4398 */ lh     $t6, 0x14C($sp)
.L439C:
/* 439C */ beqz   $t9, .L4484
/* 43A0 */ andi   $t4, $v0, 0x200
/* 43A4 */ lh     $t0, 0x0($s2)
/* 43A8 */ sll    $s6, $s5, 5
/* 43AC */ sll    $s4, $s3, 5
/* 43B0 */ sh     $t0, 0x4($s1)
/* 43B4 */ lh     $t8, 0x4($s1)
/* 43B8 */ sll    $s5, $s7, 5
/* 43BC */ sll    $s3, $fp, 5
/* 43C0 */ sll    $t4, $t8, 5
/* 43C4 */ sh     $t4, 0x4($s1)
/* 43C8 */ lh     $t1, 0x2($s2)
/* 43CC */ addiu  $s0, $s1, 0x30
/* 43D0 */ addiu  $s2, $s2, 0x16
/* 43D4 */ sh     $t1, 0x2($s1)
/* 43D8 */ lh     $t3, -0x12($s2)
/* 43DC */ sh     $s6, 0x8($s1)
/* 43E0 */ sh     $s4, 0xA($s1)
/* 43E4 */ sh     $t3, 0x0($s1)
/* 43E8 */ lh     $t2, -0x10($s2)
/* 43EC */ sh     $t2, 0x14($s1)
/* 43F0 */ lh     $t5, 0x14($s1)
/* 43F4 */ sll    $t6, $t5, 5
/* 43F8 */ sh     $t6, 0x14($s1)
/* 43FC */ lh     $t7, -0xE($s2)
/* 4400 */ sh     $t7, 0x12($s1)
/* 4404 */ lh     $t9, -0xC($s2)
/* 4408 */ sh     $s5, 0x18($s1)
/* 440C */ sh     $s4, 0x1A($s1)
/* 4410 */ sh     $t9, 0x10($s1)
/* 4414 */ lh     $t0, -0xA($s2)
/* 4418 */ sh     $t0, 0x24($s1)
/* 441C */ lh     $t8, 0x24($s1)
/* 4420 */ sll    $t4, $t8, 5
/* 4424 */ sh     $t4, 0x24($s1)
/* 4428 */ lh     $t1, -0x8($s2)
/* 442C */ sh     $t1, 0x22($s1)
/* 4430 */ lh     $t3, -0x6($s2)
/* 4434 */ sh     $s5, 0x28($s1)
/* 4438 */ sh     $s3, 0x2A($s1)
/* 443C */ sh     $t3, 0x20($s1)
/* 4440 */ lh     $t2, -0x4($s2)
/* 4444 */ sh     $t2, 0x4($s0)
/* 4448 */ lh     $t5, 0x4($s0)
/* 444C */ sll    $t6, $t5, 5
/* 4450 */ sh     $t6, 0x4($s0)
/* 4454 */ lh     $t7, -0x2($s2)
/* 4458 */ sh     $t7, 0x2($s0)
/* 445C */ lh     $t9, 0x0($s2)
/* 4460 */ sh     $s6, 0x8($s0)
/* 4464 */ sh     $s3, 0xA($s0)
/* 4468 */ sh     $t9, 0x0($s0)
/* 446C */ lw     $t0, 0x7C($s1)
/* 4470 */ sll    $t8, $t0, 4
/* 4474 */ bgezl  $t8, .L4608
/* 4478 */ lh     $t6, 0x14C($sp)
/* 447C */ b      .L4608
/* 4480 */ lh     $t6, 0x14C($sp)
.L4484:
/* 4484 */ beql   $t4, $zero, .L4570
/* 4488 */ lh     $t2, 0x0($s2)
/* 448C */ lh     $t1, 0x0($s2)
/* 4490 */ sll    $s6, $s5, 5
/* 4494 */ sll    $s4, $s3, 5
/* 4498 */ sh     $t1, 0x0($s1)
/* 449C */ lh     $t3, 0x0($s1)
/* 44A0 */ sll    $s5, $s7, 5
/* 44A4 */ sll    $s3, $fp, 5
/* 44A8 */ sll    $t2, $t3, 5
/* 44AC */ sh     $t2, 0x0($s1)
/* 44B0 */ lh     $t5, 0x2($s2)
/* 44B4 */ addiu  $s0, $s1, 0x30
/* 44B8 */ addiu  $s2, $s2, 0x16
/* 44BC */ sh     $t5, 0x2($s1)
/* 44C0 */ lh     $t6, -0x12($s2)
/* 44C4 */ sh     $s6, 0x8($s1)
/* 44C8 */ sh     $s4, 0xA($s1)
/* 44CC */ sh     $t6, 0x4($s1)
/* 44D0 */ lh     $t7, -0x10($s2)
/* 44D4 */ sh     $t7, 0x10($s1)
/* 44D8 */ lh     $t9, 0x10($s1)
/* 44DC */ sll    $t0, $t9, 5
/* 44E0 */ sh     $t0, 0x10($s1)
/* 44E4 */ lh     $t8, -0xE($s2)
/* 44E8 */ sh     $t8, 0x12($s1)
/* 44EC */ lh     $t4, -0xC($s2)
/* 44F0 */ sh     $s5, 0x18($s1)
/* 44F4 */ sh     $s4, 0x1A($s1)
/* 44F8 */ sh     $t4, 0x14($s1)
/* 44FC */ lh     $t1, -0xA($s2)
/* 4500 */ sh     $t1, 0x20($s1)
/* 4504 */ lh     $t3, 0x20($s1)
/* 4508 */ sll    $t2, $t3, 5
/* 450C */ sh     $t2, 0x20($s1)
/* 4510 */ lh     $t5, -0x8($s2)
/* 4514 */ sh     $t5, 0x22($s1)
/* 4518 */ lh     $t6, -0x6($s2)
/* 451C */ sh     $s5, 0x28($s1)
/* 4520 */ sh     $s3, 0x2A($s1)
/* 4524 */ sh     $t6, 0x24($s1)
/* 4528 */ lh     $t7, -0x4($s2)
/* 452C */ sh     $t7, 0x0($s0)
/* 4530 */ lh     $t9, 0x0($s0)
/* 4534 */ sll    $t0, $t9, 5
/* 4538 */ sh     $t0, 0x0($s0)
/* 453C */ lh     $t8, -0x2($s2)
/* 4540 */ sh     $t8, 0x2($s0)
/* 4544 */ lh     $t4, 0x0($s2)
/* 4548 */ sh     $s6, 0x8($s0)
/* 454C */ sh     $s3, 0xA($s0)
/* 4550 */ sh     $t4, 0x4($s0)
/* 4554 */ lw     $t1, 0x7C($s1)
/* 4558 */ sll    $t3, $t1, 4
/* 455C */ bgezl  $t3, .L4608
/* 4560 */ lh     $t6, 0x14C($sp)
/* 4564 */ b      .L4608
/* 4568 */ lh     $t6, 0x14C($sp)
/* 456C */ lh     $t2, 0x0($s2)
.L4570:
/* 4570 */ sll    $s6, $s5, 5
/* 4574 */ sll    $s4, $s3, 5
/* 4578 */ sh     $t2, 0x0($s1)
/* 457C */ lh     $t5, 0x2($s2)
/* 4580 */ sll    $s5, $s7, 5
/* 4584 */ sll    $s3, $fp, 5
/* 4588 */ sh     $t5, 0x2($s1)
/* 458C */ lh     $t6, 0x4($s2)
/* 4590 */ sh     $s6, 0x8($s1)
/* 4594 */ sh     $s4, 0xA($s1)
/* 4598 */ sh     $t6, 0x4($s1)
/* 459C */ lh     $t7, 0x6($s2)
/* 45A0 */ addiu  $s0, $s1, 0x30
/* 45A4 */ addiu  $s2, $s2, 0x16
/* 45A8 */ sh     $t7, 0x10($s1)
/* 45AC */ lh     $t9, -0xE($s2)
/* 45B0 */ sh     $t9, 0x12($s1)
/* 45B4 */ lh     $t0, -0xC($s2)
/* 45B8 */ sh     $s5, 0x18($s1)
/* 45BC */ sh     $s4, 0x1A($s1)
/* 45C0 */ sh     $t0, 0x14($s1)
/* 45C4 */ lh     $t8, -0xA($s2)
/* 45C8 */ sh     $t8, 0x20($s1)
/* 45CC */ lh     $t4, -0x8($s2)
/* 45D0 */ sh     $t4, 0x22($s1)
/* 45D4 */ lh     $t1, -0x6($s2)
/* 45D8 */ sh     $s5, 0x28($s1)
/* 45DC */ sh     $s3, 0x2A($s1)
/* 45E0 */ sh     $t1, 0x24($s1)
/* 45E4 */ lh     $t3, -0x4($s2)
/* 45E8 */ sh     $t3, 0x0($s0)
/* 45EC */ lh     $t2, -0x2($s2)
/* 45F0 */ sh     $t2, 0x2($s0)
/* 45F4 */ lh     $t5, 0x0($s2)
/* 45F8 */ sh     $s6, 0x8($s0)
/* 45FC */ sh     $s3, 0xA($s0)
/* 4600 */ sh     $t5, 0x4($s0)
.L4604:
/* 4604 */ lh     $t6, 0x14C($sp)
.L4608:
/* 4608 */ addiu  $t7, $t6, 0x1
/* 460C */ sll    $t9, $t7, 16
/* 4610 */ sra    $t0, $t9, 16
/* 4614 */ slti   $at, $t0, 0x1E
/* 4618 */ bnez   $at, .L242C
/* 461C */ sh     $t7, 0x14C($sp)
/* 4620 */ lh     $t8, 0x14E($sp)
.L4624:
/* 4624 */ addiu  $t4, $t8, 0x1
/* 4628 */ sll    $t1, $t4, 16
/* 462C */ sra    $t3, $t1, 16
/* 4630 */ slti   $at, $t3, 0x1E
/* 4634 */ bnez   $at, .L23E0
/* 4638 */ sh     $t4, 0x14E($sp)
/* 463C */ lw     $ra, 0x74($sp)
/* 4640 */ ldc1   $f20, 0x18($sp)
/* 4644 */ ldc1   $f22, 0x20($sp)
/* 4648 */ ldc1   $f24, 0x28($sp)
/* 464C */ ldc1   $f26, 0x30($sp)
/* 4650 */ ldc1   $f28, 0x38($sp)
/* 4654 */ ldc1   $f30, 0x40($sp)
/* 4658 */ lw     $s0, 0x4C($sp)
/* 465C */ lw     $s1, 0x50($sp)
/* 4660 */ lw     $s2, 0x54($sp)
/* 4664 */ lw     $s3, 0x58($sp)
/* 4668 */ lw     $s4, 0x5C($sp)
/* 466C */ lw     $s5, 0x60($sp)
/* 4670 */ lw     $s6, 0x64($sp)
/* 4674 */ lw     $s7, 0x68($sp)
/* 4678 */ lw     $fp, 0x70($sp)
/* 467C */ jr     $ra
/* 4680 */ addiu  $sp, $sp, 0x150

# First step of a new particle: pull and speed limits.
glabel expgfxMoveFirst
/* 4684 */ lui    $gp, 0x0
/* 4688 */ ori    $gp, $gp, 0x0
/* 468C */ nop
/* 4690 */ addiu  $sp, $sp, -0x8
/* 4694 */ sw     $s0, 0x4($sp)
/* 4698 */ or     $s0, $a0, $zero
/* 469C */ lui    $t4, 0x800
/* 46A0 */ lhu    $t6, 0x8A($s0)
/* 46A4 */ lw     $t9, GOT_bss($gp)
/* 46A8 */ lw     $t0, 0x7C($s0)
/* 46AC */ srl    $t7, $t6, 9
/* 46B0 */ lbu    $t6, 0x8B($s0)
/* 46B4 */ sll    $t8, $t7, 4
/* 46B8 */ addiu  $t9, $t9, %lo(bss_190)
/* 46BC */ addu   $t5, $t8, $t9
/* 46C0 */ andi   $t8, $t6, 0xFFFE
/* 46C4 */ lw     $v0, 0x8($t5)
/* 46C8 */ andi   $t9, $t8, 0xFD
/* 46CC */ sb     $t8, 0x8B($s0)
/* 46D0 */ ori    $t5, $t9, 0x2
/* 46D4 */ and    $t6, $t0, $t4
/* 46D8 */ beqz   $t6, .L46EC
/* 46DC */ sb     $t5, 0x8B($s0)
/* 46E0 */ lw     $v1, GOT_data($gp)
/* 46E4 */ b      .L46F4
/* 46E8 */ addiu  $v1, $v1, %lo(data_9C)
.L46EC:
/* 46EC */ lw     $v1, GOT_data($gp)
/* 46F0 */ addiu  $v1, $v1, %lo(data_B4)
.L46F4:
/* 46F4 */ sll    $t7, $t0, 7
/* 46F8 */ bgez   $t7, .L4744
/* 46FC */ lui    $at, 0xC170
/* 4700 */ lwc1   $f0, 0x74($s0)
/* 4704 */ mtc1   $at, $f4
/* 4708 */ nop
/* 470C */ c.lt.s $f4, $f0
/* 4710 */ nop
/* 4714 */ bc1fl  .L4748
/* 4718 */ andi   $t8, $t0, 0x8
/* 471C */ lw     $at, GOT_ro($gp)
/* 4720 */ lw     $t0, 0x7C($s0)
/* 4724 */ lwc1   $f6, %lo(ro_18C)($at)
/* 4728 */ lw     $at, GOT_D_8008C958($gp)
/* 472C */ lwc1   $f8, 0x0($at)
/* 4730 */ mul.s  $f10, $f6, $f8
/* 4734 */ add.s  $f16, $f0, $f10
/* 4738 */ swc1   $f16, 0x74($s0)
/* 473C */ b      .L47E0
/* 4740 */ lwc1   $f0, 0x74($s0)
.L4744:
/* 4744 */ andi   $t8, $t0, 0x8
.L4748:
/* 4748 */ beqz   $t8, .L4794
/* 474C */ lwc1   $f0, 0x74($s0)
/* 4750 */ lui    $at, 0xC170
/* 4754 */ mtc1   $at, $f18
/* 4758 */ nop
/* 475C */ c.lt.s $f18, $f0
/* 4760 */ nop
/* 4764 */ bc1fl  .L4798
/* 4768 */ lui    $at, 0x4000
/* 476C */ lw     $at, GOT_ro($gp)
/* 4770 */ lw     $t0, 0x7C($s0)
/* 4774 */ lwc1   $f4, %lo(ro_190)($at)
/* 4778 */ lw     $at, GOT_D_8008C958($gp)
/* 477C */ lwc1   $f6, 0x0($at)
/* 4780 */ mul.s  $f8, $f4, $f6
/* 4784 */ add.s  $f10, $f0, $f8
/* 4788 */ swc1   $f10, 0x74($s0)
/* 478C */ b      .L47E0
/* 4790 */ lwc1   $f0, 0x74($s0)
.L4794:
/* 4794 */ lui    $at, 0x4000
.L4798:
/* 4798 */ and    $t9, $t0, $at
/* 479C */ beqz   $t9, .L47E0
/* 47A0 */ lui    $at, 0x4170
/* 47A4 */ mtc1   $at, $f16
/* 47A8 */ nop
/* 47AC */ c.lt.s $f0, $f16
/* 47B0 */ nop
/* 47B4 */ bc1fl  .L47E4
/* 47B8 */ lui    $at, 0x4040
/* 47BC */ lw     $at, GOT_ro($gp)
/* 47C0 */ lw     $t0, 0x7C($s0)
/* 47C4 */ lwc1   $f18, %lo(ro_194)($at)
/* 47C8 */ lw     $at, GOT_D_8008C958($gp)
/* 47CC */ lwc1   $f4, 0x0($at)
/* 47D0 */ mul.s  $f6, $f18, $f4
/* 47D4 */ sub.s  $f8, $f0, $f6
/* 47D8 */ swc1   $f8, 0x74($s0)
/* 47DC */ lwc1   $f0, 0x74($s0)
.L47E0:
/* 47E0 */ lui    $at, 0x4040
.L47E4:
/* 47E4 */ mtc1   $at, $f2
/* 47E8 */ lwc1   $f16, 0x70($s0)
/* 47EC */ lwc1   $f10, 0x58($s0)
/* 47F0 */ lwc1   $f6, 0x5C($s0)
/* 47F4 */ mul.s  $f18, $f16, $f2
/* 47F8 */ sll    $t5, $t0, 11
/* 47FC */ or     $a1, $zero, $zero
/* 4800 */ mul.s  $f8, $f0, $f2
/* 4804 */ or     $a0, $zero, $zero
/* 4808 */ or     $a3, $zero, $zero
/* 480C */ add.s  $f4, $f10, $f18
/* 4810 */ lwc1   $f18, 0x78($s0)
/* 4814 */ lwc1   $f10, 0x60($s0)
/* 4818 */ add.s  $f16, $f6, $f8
/* 481C */ swc1   $f4, 0x58($s0)
/* 4820 */ mul.s  $f4, $f18, $f2
/* 4824 */ swc1   $f16, 0x5C($s0)
/* 4828 */ add.s  $f6, $f10, $f4
/* 482C */ bgez   $t5, .L4908
/* 4830 */ swc1   $f6, 0x60($s0)
/* 4834 */ lhu    $t6, 0x84($s0)
/* 4838 */ lui    $at, 0x4F80
/* 483C */ mtc1   $t6, $f8
/* 4840 */ bgez   $t6, .L4854
/* 4844 */ cvt.s.w $f16, $f8
/* 4848 */ mtc1   $at, $f18
/* 484C */ nop
/* 4850 */ add.s  $f16, $f16, $f18
.L4854:
/* 4854 */ lhu    $t7, 0x88($s0)
/* 4858 */ lui    $at, 0x4F80
/* 485C */ mtc1   $t7, $f10
/* 4860 */ bgez   $t7, .L4874
/* 4864 */ cvt.s.w $f4, $f10
/* 4868 */ mtc1   $at, $f6
/* 486C */ nop
/* 4870 */ add.s  $f4, $f4, $f6
.L4874:
/* 4874 */ mul.s  $f8, $f4, $f2
/* 4878 */ addiu  $t9, $zero, 0x1
/* 487C */ lui    $at, 0x4F00
/* 4880 */ add.s  $f18, $f16, $f8
/* 4884 */ cfc1   $t8, $31
/* 4888 */ ctc1   $t9, $31
/* 488C */ nop
/* 4890 */ cvt.w.s $f10, $f18
/* 4894 */ cfc1   $t9, $31
/* 4898 */ nop
/* 489C */ andi   $t9, $t9, 0x78
/* 48A0 */ beql   $t9, $zero, .L48F0
/* 48A4 */ mfc1   $t9, $f10
/* 48A8 */ mtc1   $at, $f10
/* 48AC */ addiu  $t9, $zero, 0x1
/* 48B0 */ sub.s  $f10, $f18, $f10
/* 48B4 */ ctc1   $t9, $31
/* 48B8 */ nop
/* 48BC */ cvt.w.s $f10, $f10
/* 48C0 */ cfc1   $t9, $31
/* 48C4 */ nop
/* 48C8 */ andi   $t9, $t9, 0x78
/* 48CC */ bnez   $t9, .L48E4
/* 48D0 */ nop
/* 48D4 */ mfc1   $t9, $f10
/* 48D8 */ lui    $at, 0x8000
/* 48DC */ b      .L48FC
/* 48E0 */ or     $t9, $t9, $at
.L48E4:
/* 48E4 */ b      .L48FC
/* 48E8 */ addiu  $t9, $zero, -0x1
/* 48EC */ mfc1   $t9, $f10
.L48F0:
/* 48F0 */ nop
/* 48F4 */ bltz   $t9, .L48E4
/* 48F8 */ nop
.L48FC:
/* 48FC */ ctc1   $t8, $31
/* 4900 */ sh     $t9, 0x84($s0)
/* 4904 */ nop
.L4908:
/* 4908 */ beql   $v0, $zero, .L4A10
/* 490C */ lw     $s0, 0x4($sp)
/* 4910 */ beqz   $v0, .L4974
/* 4914 */ or     $a2, $zero, $zero
/* 4918 */ lbu    $a3, 0x0($v0)
/* 491C */ lbu    $a1, 0x1($v0)
/* 4920 */ lw     $t0, 0x7C($s0)
/* 4924 */ addiu  $a3, $a3, -0x1
/* 4928 */ sll    $t5, $a3, 16
/* 492C */ addiu  $a1, $a1, -0x1
/* 4930 */ sra    $t6, $t5, 16
/* 4934 */ sll    $t7, $a1, 16
/* 4938 */ andi   $t9, $t0, 0x80
/* 493C */ or     $a3, $t6, $zero
/* 4940 */ beqz   $t9, .L4958
/* 4944 */ sra    $a1, $t7, 16
/* 4948 */ sll    $a2, $t6, 16
/* 494C */ sra    $t5, $a2, 16
/* 4950 */ or     $a2, $t5, $zero
/* 4954 */ or     $a3, $zero, $zero
.L4958:
/* 4958 */ andi   $t6, $t0, 0x40
/* 495C */ beql   $t6, $zero, .L4978
/* 4960 */ lh     $t8, 0x0($v1)
/* 4964 */ sll    $a0, $a1, 16
/* 4968 */ sra    $t7, $a0, 16
/* 496C */ or     $a0, $t7, $zero
/* 4970 */ or     $a1, $zero, $zero
.L4974:
/* 4974 */ lh     $t8, 0x0($v1)
.L4978:
/* 4978 */ sll    $t0, $a2, 5
/* 497C */ sll    $t1, $a0, 5
/* 4980 */ sh     $t8, 0x0($s0)
/* 4984 */ lh     $t9, 0x2($v1)
/* 4988 */ sll    $t2, $a3, 5
/* 498C */ sll    $a0, $a1, 5
/* 4990 */ sh     $t9, 0x2($s0)
/* 4994 */ lh     $t5, 0x4($v1)
/* 4998 */ sh     $t0, 0x8($s0)
/* 499C */ sh     $t1, 0xA($s0)
/* 49A0 */ sh     $t5, 0x4($s0)
/* 49A4 */ lh     $t6, 0x6($v1)
/* 49A8 */ addiu  $v0, $s0, 0x30
/* 49AC */ addiu  $v1, $v1, 0x16
/* 49B0 */ sh     $t6, 0x10($s0)
/* 49B4 */ lh     $t7, -0xE($v1)
/* 49B8 */ sh     $t7, 0x12($s0)
/* 49BC */ lh     $t8, -0xC($v1)
/* 49C0 */ sh     $t2, 0x18($s0)
/* 49C4 */ sh     $t1, 0x1A($s0)
/* 49C8 */ sh     $t8, 0x14($s0)
/* 49CC */ lh     $t9, -0xA($v1)
/* 49D0 */ sh     $t9, 0x20($s0)
/* 49D4 */ lh     $t5, -0x8($v1)
/* 49D8 */ sh     $t5, 0x22($s0)
/* 49DC */ lh     $t6, -0x6($v1)
/* 49E0 */ sh     $t2, 0x28($s0)
/* 49E4 */ sh     $a0, 0x2A($s0)
/* 49E8 */ sh     $t6, 0x24($s0)
/* 49EC */ lh     $t7, -0x4($v1)
/* 49F0 */ sh     $t7, 0x0($v0)
/* 49F4 */ lh     $t8, -0x2($v1)
/* 49F8 */ sh     $t8, 0x2($v0)
/* 49FC */ lh     $t9, 0x0($v1)
/* 4A00 */ sh     $t0, 0x8($v0)
/* 4A04 */ sh     $a0, 0xA($v0)
/* 4A08 */ sh     $t9, 0x4($v0)
/* 4A0C */ lw     $s0, 0x4($sp)
.L4A10:
/* 4A10 */ jr     $ra
/* 4A14 */ addiu  $sp, $sp, 0x8

# Finds a group for the object and a free place among its 30.
glabel expgfxAllocSlot
/* 4A18 */ lui    $gp, 0x0
/* 4A1C */ ori    $gp, $gp, 0x0
/* 4A20 */ nop
/* 4A24 */ addiu  $sp, $sp, -0x8
/* 4A28 */ sw     $s0, 0x4($sp)
/* 4A2C */ sw     $a2, 0x10($sp)
/* 4A30 */ sll    $t6, $a2, 16
/* 4A34 */ sra    $a2, $t6, 16
/* 4A38 */ or     $s0, $a0, $zero
/* 4A3C */ sw     $a3, 0x14($sp)
/* 4A40 */ lw     $t3, GOT_bss($gp)
/* 4A44 */ lw     $a3, GOT_data($gp)
/* 4A48 */ lw     $a0, GOT_bss($gp)
/* 4A4C */ addiu  $v1, $zero, -0x1
/* 4A50 */ or     $t1, $zero, $zero
/* 4A54 */ or     $t0, $zero, $zero
/* 4A58 */ lw     $t2, 0x18($sp)
/* 4A5C */ addiu  $v0, $zero, 0x1E
/* 4A60 */ addiu  $t3, $t3, %lo(bss_118)
/* 4A64 */ addiu  $a3, $a3, %lo(data_0)
/* 4A68 */ addiu  $a0, $a0, %lo(bss_F0)
.L4A6C:
/* 4A6C */ lw     $t8, 0x0($t3)
/* 4A70 */ bnel   $t2, $t8, .L4AB8
/* 4A74 */ addiu  $t0, $t0, 0x1
/* 4A78 */ sll    $t9, $t0, 1
/* 4A7C */ addu   $t6, $a3, $t9
/* 4A80 */ lh     $t7, 0x0($t6)
/* 4A84 */ addu   $t8, $a0, $t0
/* 4A88 */ bnel   $a2, $t7, .L4AB8
/* 4A8C */ addiu  $t0, $t0, 0x1
/* 4A90 */ lb     $t9, 0x0($t8)
/* 4A94 */ slti   $at, $t9, 0x1E
/* 4A98 */ beql   $at, $zero, .L4AB8
/* 4A9C */ addiu  $t0, $t0, 0x1
/* 4AA0 */ sll    $v1, $t0, 16
/* 4AA4 */ sra    $t6, $v1, 16
/* 4AA8 */ or     $v1, $t6, $zero
/* 4AAC */ b      .L4AC0
/* 4AB0 */ addiu  $t1, $zero, 0x1
/* 4AB4 */ addiu  $t0, $t0, 0x1
.L4AB8:
/* 4AB8 */ bne    $t0, $v0, .L4A6C
/* 4ABC */ addiu  $t3, $t3, 0x4
.L4AC0:
/* 4AC0 */ beql   $t1, $zero, .L4C6C
/* 4AC4 */ lw     $t8, 0x14($sp)
/* 4AC8 */ lw     $t8, GOT_bss($gp)
/* 4ACC */ sll    $t7, $v1, 2
/* 4AD0 */ addiu  $t8, $t8, %lo(bss_78)
/* 4AD4 */ addu   $t2, $t7, $t8
/* 4AD8 */ lw     $t3, 0x0($t2)
/* 4ADC */ andi   $t9, $t3, 0x1
/* 4AE0 */ bnel   $t9, $zero, .L4B18
/* 4AE4 */ andi   $t6, $t3, 0x2
/* 4AE8 */ sh     $zero, 0x0($a1)
/* 4AEC */ sh     $v1, 0x0($s0)
/* 4AF0 */ addu   $t3, $a0, $v1
/* 4AF4 */ lb     $t8, 0x0($t3)
/* 4AF8 */ lw     $t6, 0x0($t2)
/* 4AFC */ addiu  $v0, $zero, 0x1
/* 4B00 */ addiu  $t9, $t8, 0x1
/* 4B04 */ ori    $t7, $t6, 0x1
/* 4B08 */ sw     $t7, 0x0($t2)
/* 4B0C */ b      .L4DC0
/* 4B10 */ sb     $t9, 0x0($t3)
/* 4B14 */ andi   $t6, $t3, 0x2
.L4B18:
/* 4B18 */ bnez   $t6, .L4B4C
/* 4B1C */ addiu  $t7, $zero, 0x1
/* 4B20 */ sh     $t7, 0x0($a1)
/* 4B24 */ sh     $v1, 0x0($s0)
/* 4B28 */ addu   $t3, $a0, $v1
/* 4B2C */ lb     $t6, 0x0($t3)
/* 4B30 */ lw     $t8, 0x0($t2)
/* 4B34 */ addiu  $v0, $zero, 0x1
/* 4B38 */ addiu  $t7, $t6, 0x1
/* 4B3C */ ori    $t9, $t8, 0x2
/* 4B40 */ sw     $t9, 0x0($t2)
/* 4B44 */ b      .L4DC0
/* 4B48 */ sb     $t7, 0x0($t3)
.L4B4C:
/* 4B4C */ addiu  $t1, $zero, 0x2
/* 4B50 */ addiu  $t8, $zero, 0x1
.L4B54:
/* 4B54 */ sllv   $t4, $t8, $t1
/* 4B58 */ and    $t9, $t3, $t4
/* 4B5C */ bnel   $t9, $zero, .L4B94
/* 4B60 */ addiu  $t4, $t1, 0x1
/* 4B64 */ sh     $t1, 0x0($a1)
/* 4B68 */ sh     $v1, 0x0($s0)
/* 4B6C */ addu   $t3, $a0, $v1
/* 4B70 */ lw     $t6, 0x0($t2)
/* 4B74 */ lb     $t8, 0x0($t3)
/* 4B78 */ addiu  $v0, $zero, 0x1
/* 4B7C */ or     $t7, $t6, $t4
/* 4B80 */ addiu  $t9, $t8, 0x1
/* 4B84 */ sw     $t7, 0x0($t2)
/* 4B88 */ b      .L4DC0
/* 4B8C */ sb     $t9, 0x0($t3)
/* 4B90 */ addiu  $t4, $t1, 0x1
.L4B94:
/* 4B94 */ addiu  $t6, $zero, 0x1
/* 4B98 */ sllv   $t5, $t6, $t4
/* 4B9C */ and    $t7, $t3, $t5
/* 4BA0 */ bnel   $t7, $zero, .L4BD8
/* 4BA4 */ addiu  $t4, $t1, 0x2
/* 4BA8 */ sh     $t4, 0x0($a1)
/* 4BAC */ sh     $v1, 0x0($s0)
/* 4BB0 */ addu   $t3, $a0, $v1
/* 4BB4 */ lb     $t6, 0x0($t3)
/* 4BB8 */ lw     $t8, 0x0($t2)
/* 4BBC */ addiu  $v0, $zero, 0x1
/* 4BC0 */ addiu  $t7, $t6, 0x1
/* 4BC4 */ or     $t9, $t8, $t5
/* 4BC8 */ sw     $t9, 0x0($t2)
/* 4BCC */ b      .L4DC0
/* 4BD0 */ sb     $t7, 0x0($t3)
/* 4BD4 */ addiu  $t4, $t1, 0x2
.L4BD8:
/* 4BD8 */ addiu  $t8, $zero, 0x1
/* 4BDC */ sllv   $t5, $t8, $t4
/* 4BE0 */ and    $t9, $t3, $t5
/* 4BE4 */ bnel   $t9, $zero, .L4C1C
/* 4BE8 */ addiu  $t4, $t1, 0x3
/* 4BEC */ sh     $t4, 0x0($a1)
/* 4BF0 */ sh     $v1, 0x0($s0)
/* 4BF4 */ addu   $t3, $a0, $v1
/* 4BF8 */ lb     $t8, 0x0($t3)
/* 4BFC */ lw     $t6, 0x0($t2)
/* 4C00 */ addiu  $v0, $zero, 0x1
/* 4C04 */ addiu  $t9, $t8, 0x1
/* 4C08 */ or     $t7, $t6, $t5
/* 4C0C */ sw     $t7, 0x0($t2)
/* 4C10 */ b      .L4DC0
/* 4C14 */ sb     $t9, 0x0($t3)
/* 4C18 */ addiu  $t4, $t1, 0x3
.L4C1C:
/* 4C1C */ addiu  $t6, $zero, 0x1
/* 4C20 */ sllv   $t5, $t6, $t4
/* 4C24 */ and    $t7, $t3, $t5
/* 4C28 */ bnel   $t7, $zero, .L4C60
/* 4C2C */ addiu  $t1, $t1, 0x4
/* 4C30 */ sh     $t4, 0x0($a1)
/* 4C34 */ sh     $v1, 0x0($s0)
/* 4C38 */ addu   $t3, $a0, $v1
/* 4C3C */ lb     $t6, 0x0($t3)
/* 4C40 */ lw     $t8, 0x0($t2)
/* 4C44 */ addiu  $v0, $zero, 0x1
/* 4C48 */ addiu  $t7, $t6, 0x1
/* 4C4C */ or     $t9, $t8, $t5
/* 4C50 */ sw     $t9, 0x0($t2)
/* 4C54 */ b      .L4DC0
/* 4C58 */ sb     $t7, 0x0($t3)
/* 4C5C */ addiu  $t1, $t1, 0x4
.L4C60:
/* 4C60 */ bnel   $t1, $v0, .L4B54
/* 4C64 */ addiu  $t8, $zero, 0x1
/* 4C68 */ lw     $t8, 0x14($sp)
.L4C6C:
/* 4C6C */ addiu  $t2, $zero, -0x1
/* 4C70 */ or     $t1, $zero, $zero
/* 4C74 */ bnel   $t8, $t2, .L4CC8
/* 4C78 */ lw     $t7, 0x14($sp)
/* 4C7C */ lw     $t2, GOT_bss($gp)
/* 4C80 */ or     $t0, $zero, $zero
/* 4C84 */ addiu  $t3, $zero, 0x1D
/* 4C88 */ addiu  $t2, $t2, %lo(bss_F0)
.L4C8C:
/* 4C8C */ lb     $t9, 0x0($t2)
/* 4C90 */ bgtzl  $t9, .L4CB4
/* 4C94 */ addiu  $t0, $t0, 0x1
/* 4C98 */ sll    $v1, $t0, 16
/* 4C9C */ sra    $t6, $v1, 16
/* 4CA0 */ or     $v1, $t6, $zero
/* 4CA4 */ addiu  $t1, $zero, 0x1
/* 4CA8 */ b      .L4CEC
/* 4CAC */ sb     $zero, 0x0($t2)
/* 4CB0 */ addiu  $t0, $t0, 0x1
.L4CB4:
/* 4CB4 */ bne    $t0, $t3, .L4C8C
/* 4CB8 */ addiu  $t2, $t2, 0x1
/* 4CBC */ b      .L4CEC
/* 4CC0 */ nop
/* 4CC4 */ lw     $t7, 0x14($sp)
.L4CC8:
/* 4CC8 */ beq    $t7, $t2, .L4CEC
/* 4CCC */ addu   $t8, $a0, $t7
/* 4CD0 */ lb     $t9, 0x0($t8)
/* 4CD4 */ or     $t0, $t7, $zero
/* 4CD8 */ slti   $at, $t9, 0x1E
/* 4CDC */ beqz   $at, .L4CEC
/* 4CE0 */ nop
/* 4CE4 */ lh     $v1, 0x16($sp)
/* 4CE8 */ addiu  $t1, $zero, 0x1
.L4CEC:
/* 4CEC */ beql   $t1, $zero, .L4DC0
/* 4CF0 */ addiu  $v0, $zero, -0x1
/* 4CF4 */ lw     $t7, GOT_bss($gp)
/* 4CF8 */ sll    $t6, $v1, 2
/* 4CFC */ or     $t1, $zero, $zero
/* 4D00 */ addiu  $t7, $t7, %lo(bss_78)
/* 4D04 */ addu   $t2, $t6, $t7
/* 4D08 */ lw     $t3, 0x0($t2)
/* 4D0C */ addiu  $t8, $zero, 0x1
.L4D10:
/* 4D10 */ sllv   $t4, $t8, $t1
/* 4D14 */ and    $t9, $t3, $t4
/* 4D18 */ bnel   $t9, $zero, .L4D5C
/* 4D1C */ addiu  $t4, $t1, 0x1
/* 4D20 */ sh     $t1, 0x0($a1)
/* 4D24 */ sh     $v1, 0x0($s0)
/* 4D28 */ lw     $t6, 0x0($t2)
/* 4D2C */ sll    $t8, $t0, 1
/* 4D30 */ addu   $t9, $a3, $t8
/* 4D34 */ sh     $a2, 0x0($t9)
/* 4D38 */ addu   $t3, $a0, $v1
/* 4D3C */ or     $t7, $t6, $t4
/* 4D40 */ lb     $t6, 0x0($t3)
/* 4D44 */ sw     $t7, 0x0($t2)
/* 4D48 */ addiu  $v0, $zero, 0x1
/* 4D4C */ addiu  $t7, $t6, 0x1
/* 4D50 */ b      .L4DC0
/* 4D54 */ sb     $t7, 0x0($t3)
/* 4D58 */ addiu  $t4, $t1, 0x1
.L4D5C:
/* 4D5C */ addiu  $t8, $zero, 0x1
/* 4D60 */ sllv   $t5, $t8, $t4
/* 4D64 */ and    $t9, $t3, $t5
/* 4D68 */ bnel   $t9, $zero, .L4DAC
/* 4D6C */ addiu  $t1, $t1, 0x2
/* 4D70 */ sh     $t4, 0x0($a1)
/* 4D74 */ sh     $v1, 0x0($s0)
/* 4D78 */ lw     $t6, 0x0($t2)
/* 4D7C */ sll    $t8, $t0, 1
/* 4D80 */ addu   $t9, $a3, $t8
/* 4D84 */ sh     $a2, 0x0($t9)
/* 4D88 */ addu   $t3, $a0, $v1
/* 4D8C */ or     $t7, $t6, $t5
/* 4D90 */ lb     $t6, 0x0($t3)
/* 4D94 */ sw     $t7, 0x0($t2)
/* 4D98 */ addiu  $v0, $zero, 0x1
/* 4D9C */ addiu  $t7, $t6, 0x1
/* 4DA0 */ b      .L4DC0
/* 4DA4 */ sb     $t7, 0x0($t3)
/* 4DA8 */ addiu  $t1, $t1, 0x2
.L4DAC:
/* 4DAC */ bnel   $t1, $v0, .L4D10
/* 4DB0 */ addiu  $t8, $zero, 0x1
/* 4DB4 */ b      .L4DC0
/* 4DB8 */ addiu  $v0, $zero, -0x1
/* 4DBC */ addiu  $v0, $zero, -0x1
.L4DC0:
/* 4DC0 */ lw     $s0, 0x4($sp)
/* 4DC4 */ jr     $ra
/* 4DC8 */ addiu  $sp, $sp, 0x8

# Frees every particle without its end effect.
glabel expgfxFreeAll
/* 4DCC */ lui    $gp, 0x0
/* 4DD0 */ ori    $gp, $gp, 0x0
/* 4DD4 */ nop
/* 4DD8 */ addiu  $sp, $sp, -0x68
/* 4DDC */ sw     $ra, 0x3C($sp)
/* 4DE0 */ sw     $fp, 0x38($sp)
/* 4DE4 */ sw     $gp, 0x34($sp)
/* 4DE8 */ sw     $s7, 0x30($sp)
/* 4DEC */ sw     $s6, 0x2C($sp)
/* 4DF0 */ sw     $s5, 0x28($sp)
/* 4DF4 */ sw     $s4, 0x24($sp)
/* 4DF8 */ sw     $s3, 0x20($sp)
/* 4DFC */ sw     $s2, 0x1C($sp)
/* 4E00 */ sw     $s1, 0x18($sp)
/* 4E04 */ sw     $s0, 0x14($sp)
/* 4E08 */ lw     $t6, GOT_bss($gp)
/* 4E0C */ lw     $fp, GOT_bss($gp)
/* 4E10 */ lw     $s3, GOT_bss($gp)
/* 4E14 */ lw     $s7, GOT_data($gp)
/* 4E18 */ lw     $s5, GOT_bss($gp)
/* 4E1C */ addiu  $t6, $t6, %lo(bss_F0)
/* 4E20 */ sw     $t6, 0x44($sp)
/* 4E24 */ addiu  $s6, $zero, 0x1E
/* 4E28 */ addiu  $s4, $zero, -0x1
/* 4E2C */ addiu  $fp, $fp, %lo(bss_0)
/* 4E30 */ addiu  $s3, $s3, %lo(bss_78)
/* 4E34 */ addiu  $s7, $s7, %lo(data_0)
/* 4E38 */ addiu  $s5, $s5, %lo(bss_190)
.L4E3C:
/* 4E3C */ lw     $s0, 0x0($fp)
/* 4E40 */ or     $s2, $zero, $zero
.L4E44:
/* 4E44 */ lw     $t8, 0x0($s3)
/* 4E48 */ addiu  $t7, $zero, 0x1
/* 4E4C */ sllv   $s1, $t7, $s2
/* 4E50 */ and    $t9, $t8, $s1
/* 4E54 */ beql   $t9, $zero, .L4EC4
/* 4E58 */ addiu  $s2, $s2, 0x1
/* 4E5C */ lhu    $v0, 0x8A($s0)
/* 4E60 */ srl    $t0, $v0, 9
/* 4E64 */ sll    $t1, $t0, 4
/* 4E68 */ addu   $t2, $s5, $t1
/* 4E6C */ lw     $v1, 0x8($t2)
/* 4E70 */ or     $v0, $t0, $zero
/* 4E74 */ beqz   $v1, .L4E94
/* 4E78 */ nop
/* 4E7C */ lbu    $t3, 0x5($v1)
/* 4E80 */ addiu  $t4, $t3, -0x1
/* 4E84 */ sb     $t4, 0x5($v1)
/* 4E88 */ lhu    $v0, 0x8A($s0)
/* 4E8C */ srl    $t5, $v0, 9
/* 4E90 */ or     $v0, $t5, $zero
.L4E94:
/* 4E94 */ lw     $t9, GOT_text($gp)
/* 4E98 */ andi   $a0, $v0, 0xFF
/* 4E9C */ addiu  $t9, $t9, %lo(expgfxFreeSource)
/* 4EA0 */ jalr   $t9
/* 4EA4 */ nop
/* 4EA8 */ lw     $gp, 0x34($sp)
/* 4EAC */ sh     $s4, 0x26($s0)
/* 4EB0 */ lw     $t6, 0x0($s3)
/* 4EB4 */ not    $t7, $s1
/* 4EB8 */ and    $t8, $t6, $t7
/* 4EBC */ sw     $t8, 0x0($s3)
/* 4EC0 */ addiu  $s2, $s2, 0x1
.L4EC4:
/* 4EC4 */ bne    $s2, $s6, .L4E44
/* 4EC8 */ addiu  $s0, $s0, 0x90
/* 4ECC */ lw     $t9, 0x44($sp)
/* 4ED0 */ lw     $t2, GOT_data($gp)
/* 4ED4 */ addiu  $s7, $s7, 0x2
/* 4ED8 */ sb     $zero, 0x0($t9)
/* 4EDC */ lw     $t0, 0x44($sp)
/* 4EE0 */ addiu  $t2, $t2, %lo(data_3C)
/* 4EE4 */ addiu  $fp, $fp, 0x4
/* 4EE8 */ addiu  $t1, $t0, 0x1
/* 4EEC */ sw     $t1, 0x44($sp)
/* 4EF0 */ addiu  $s3, $s3, 0x4
/* 4EF4 */ bne    $s7, $t2, .L4E3C
/* 4EF8 */ sh     $s4, -0x2($s7)
/* 4EFC */ lw     $ra, 0x3C($sp)
/* 4F00 */ lw     $s0, 0x14($sp)
/* 4F04 */ lw     $s1, 0x18($sp)
/* 4F08 */ lw     $s2, 0x1C($sp)
/* 4F0C */ lw     $s3, 0x20($sp)
/* 4F10 */ lw     $s4, 0x24($sp)
/* 4F14 */ lw     $s5, 0x28($sp)
/* 4F18 */ lw     $s6, 0x2C($sp)
/* 4F1C */ lw     $s7, 0x30($sp)
/* 4F20 */ lw     $fp, 0x38($sp)
/* 4F24 */ jr     $ra
/* 4F28 */ addiu  $sp, $sp, 0x68

# Frees one particle.
glabel expgfxFree
/* 4F2C */ lui    $gp, 0x0
/* 4F30 */ ori    $gp, $gp, 0x0
/* 4F34 */ nop
/* 4F38 */ addiu  $sp, $sp, -0x30
/* 4F3C */ sw     $ra, 0x1C($sp)
/* 4F40 */ sw     $gp, 0x18($sp)
/* 4F44 */ sw     $a0, 0x30($sp)
/* 4F48 */ lw     $v0, 0x30($sp)
/* 4F4C */ lw     $t7, GOT_bss($gp)
/* 4F50 */ addiu  $t8, $zero, 0x1
/* 4F54 */ sll    $t6, $v0, 2
/* 4F58 */ addiu  $t7, $t7, %lo(bss_78)
/* 4F5C */ addu   $a3, $t6, $t7
/* 4F60 */ lw     $t9, 0x0($a3)
/* 4F64 */ sllv   $t0, $t8, $a1
/* 4F68 */ and    $t1, $t9, $t0
/* 4F6C */ beql   $t1, $zero, .L505C
/* 4F70 */ lw     $ra, 0x1C($sp)
/* 4F74 */ lw     $t2, GOT_bss($gp)
/* 4F78 */ sll    $t4, $a1, 3
/* 4F7C */ addu   $t4, $t4, $a1
/* 4F80 */ addiu  $t2, $t2, %lo(bss_0)
/* 4F84 */ addu   $t3, $t6, $t2
/* 4F88 */ lw     $v1, 0x0($t3)
/* 4F8C */ sll    $t4, $t4, 4
/* 4F90 */ addu   $v1, $v1, $t4
/* 4F94 */ bnez   $a2, .L5000
/* 4F98 */ sw     $zero, 0x7C($v1)
/* 4F9C */ lhu    $t5, 0x8A($v1)
/* 4FA0 */ lw     $t8, GOT_bss($gp)
/* 4FA4 */ srl    $t6, $t5, 9
/* 4FA8 */ sll    $t7, $t6, 4
/* 4FAC */ addiu  $t8, $t8, %lo(bss_190)
/* 4FB0 */ addu   $t9, $t7, $t8
/* 4FB4 */ lw     $v0, 0x8($t9)
/* 4FB8 */ beql   $v0, $zero, .L5004
/* 4FBC */ addiu  $a0, $zero, -0x1
/* 4FC0 */ lbu    $t1, 0x5($v0)
/* 4FC4 */ lw     $t9, GOT_text($gp)
/* 4FC8 */ addiu  $t2, $t1, -0x1
/* 4FCC */ sb     $t2, 0x5($v0)
/* 4FD0 */ lhu    $a0, 0x8A($v1)
/* 4FD4 */ addiu  $t9, $t9, %lo(expgfxFreeSource)
/* 4FD8 */ sw     $t0, 0x20($sp)
/* 4FDC */ srl    $t3, $a0, 9
/* 4FE0 */ andi   $a0, $t3, 0xFF
/* 4FE4 */ sw     $a3, 0x24($sp)
/* 4FE8 */ jalr   $t9
/* 4FEC */ sw     $v1, 0x2C($sp)
/* 4FF0 */ lw     $gp, 0x18($sp)
/* 4FF4 */ lw     $v1, 0x2C($sp)
/* 4FF8 */ lw     $a3, 0x24($sp)
/* 4FFC */ lw     $t0, 0x20($sp)
.L5000:
/* 5000 */ addiu  $a0, $zero, -0x1
.L5004:
/* 5004 */ lw     $t9, GOT_bss($gp)
/* 5008 */ sh     $a0, 0x26($v1)
/* 500C */ lw     $t8, 0x30($sp)
/* 5010 */ addiu  $t9, $t9, %lo(bss_F0)
/* 5014 */ lw     $t5, 0x0($a3)
/* 5018 */ addu   $v0, $t8, $t9
/* 501C */ lb     $t1, 0x0($v0)
/* 5020 */ not    $t6, $t0
/* 5024 */ and    $t7, $t5, $t6
/* 5028 */ addiu  $t2, $t1, -0x1
/* 502C */ sb     $t2, 0x0($v0)
/* 5030 */ lb     $t3, 0x0($v0)
/* 5034 */ sw     $t7, 0x0($a3)
/* 5038 */ lw     $t4, 0x30($sp)
/* 503C */ bnel   $t3, $zero, .L505C
/* 5040 */ lw     $ra, 0x1C($sp)
/* 5044 */ lw     $t6, GOT_data($gp)
/* 5048 */ sll    $t5, $t4, 1
/* 504C */ addiu  $t6, $t6, %lo(data_0)
/* 5050 */ addu   $t7, $t5, $t6
/* 5054 */ sh     $a0, 0x0($t7)
/* 5058 */ lw     $ra, 0x1C($sp)
.L505C:
/* 505C */ addiu  $sp, $sp, 0x30
/* 5060 */ jr     $ra
/* 5064 */ nop

# Finds or loads a particle texture in a list of 8.
glabel expgfxFindTexture
/* 5068 */ lui    $gp, 0x0
/* 506C */ ori    $gp, $gp, 0x0
/* 5070 */ nop
/* 5074 */ addiu  $sp, $sp, -0x30
/* 5078 */ sw     $s0, 0x14($sp)
/* 507C */ or     $s0, $a0, $zero
/* 5080 */ sw     $ra, 0x1C($sp)
/* 5084 */ sw     $gp, 0x18($sp)
/* 5088 */ lw     $a1, GOT_bss($gp)
/* 508C */ or     $v1, $zero, $zero
/* 5090 */ ori    $a0, $zero, 0xFA00
/* 5094 */ addiu  $a1, $a1, %lo(bss_370)
.L5098:
/* 5098 */ lw     $t6, 0x8($a1)
/* 509C */ bnel   $s0, $t6, .L50E4
/* 50A0 */ addiu  $v1, $v1, 0x1
/* 50A4 */ lw     $a0, 0x0($a1)
/* 50A8 */ addiu  $t8, $zero, 0x3E8
/* 50AC */ sll    $v0, $v1, 16
/* 50B0 */ beql   $a0, $zero, .L50D4
/* 50B4 */ sra    $t9, $v0, 16
/* 50B8 */ lbu    $t7, 0x5($a0)
/* 50BC */ slti   $at, $t7, 0xFE
/* 50C0 */ bnel   $at, $zero, .L50D4
/* 50C4 */ sra    $t9, $v0, 16
/* 50C8 */ b      .L52A0
/* 50CC */ addiu  $v0, $zero, -0x1
/* 50D0 */ sra    $t9, $v0, 16
.L50D4:
/* 50D4 */ sw     $t8, 0x4($a1)
/* 50D8 */ b      .L52A0
/* 50DC */ or     $v0, $t9, $zero
/* 50E0 */ addiu  $v1, $v1, 0x1
.L50E4:
/* 50E4 */ slti   $at, $v1, 0x8
/* 50E8 */ bnez   $at, .L5098
/* 50EC */ addiu  $a1, $a1, 0x10
/* 50F0 */ lw     $a1, GOT_bss($gp)
/* 50F4 */ or     $v1, $zero, $zero
/* 50F8 */ or     $a3, $zero, $zero
/* 50FC */ addiu  $a1, $a1, %lo(bss_370)
.L5100:
/* 5100 */ lw     $t0, 0x0($a1)
/* 5104 */ bnel   $t0, $zero, .L51C0
/* 5108 */ addiu  $v1, $v1, 0x1
/* 510C */ lw     $t9, GOT_texLoad($gp)
/* 5110 */ or     $a0, $s0, $zero
/* 5114 */ sw     $v1, 0x2C($sp)
/* 5118 */ jalr   $t9
/* 511C */ sw     $a1, 0x20($sp)
/* 5120 */ lw     $a1, 0x20($sp)
/* 5124 */ lw     $gp, 0x18($sp)
/* 5128 */ lw     $v1, 0x2C($sp)
/* 512C */ beqz   $v0, .L5174
/* 5130 */ sw     $v0, 0x0($a1)
/* 5134 */ lbu    $t1, 0x5($v0)
/* 5138 */ or     $a0, $v0, $zero
/* 513C */ slti   $at, $t1, 0xFE
/* 5140 */ bnel   $at, $zero, .L5178
/* 5144 */ lw     $a0, 0x0($a1)
/* 5148 */ beql   $v0, $zero, .L516C
/* 514C */ sw     $zero, 0x0($a1)
/* 5150 */ lw     $t9, GOT_texFreeTexture($gp)
/* 5154 */ sw     $a1, 0x20($sp)
/* 5158 */ jalr   $t9
/* 515C */ nop
/* 5160 */ lw     $gp, 0x18($sp)
/* 5164 */ lw     $a1, 0x20($sp)
/* 5168 */ sw     $zero, 0x0($a1)
.L516C:
/* 516C */ b      .L52A0
/* 5170 */ addiu  $v0, $zero, -0x1
.L5174:
/* 5174 */ lw     $a0, 0x0($a1)
.L5178:
/* 5178 */ addiu  $t2, $zero, 0x3E8
/* 517C */ beqz   $a0, .L51B4
/* 5180 */ nop
/* 5184 */ sw     $t2, 0x4($a1)
/* 5188 */ sw     $s0, 0x8($a1)
/* 518C */ lhu    $t4, 0xC($a0)
/* 5190 */ lh     $t3, 0x18($a0)
/* 5194 */ sll    $v0, $v1, 16
/* 5198 */ sra    $t7, $v0, 16
/* 519C */ multu  $t3, $t4
/* 51A0 */ or     $v0, $t7, $zero
/* 51A4 */ mflo   $t5
/* 51A8 */ sra    $t6, $t5, 3
/* 51AC */ b      .L52A0
/* 51B0 */ sw     $t6, 0xC($a1)
.L51B4:
/* 51B4 */ b      .L52A0
/* 51B8 */ addiu  $v0, $zero, -0x2
/* 51BC */ addiu  $v1, $v1, 0x1
.L51C0:
/* 51C0 */ slti   $at, $v1, 0x8
/* 51C4 */ bnez   $at, .L5100
/* 51C8 */ addiu  $a1, $a1, 0x10
/* 51CC */ lw     $a1, GOT_bss($gp)
/* 51D0 */ or     $v1, $zero, $zero
/* 51D4 */ addiu  $a2, $zero, 0x8
/* 51D8 */ addiu  $a1, $a1, %lo(bss_370)
.L51DC:
/* 51DC */ lw     $v0, 0x4($a1)
/* 51E0 */ slt    $at, $v0, $a0
/* 51E4 */ beql   $at, $zero, .L51F8
/* 51E8 */ addiu  $v1, $v1, 0x1
/* 51EC */ or     $a0, $v0, $zero
/* 51F0 */ or     $a3, $v1, $zero
/* 51F4 */ addiu  $v1, $v1, 0x1
.L51F8:
/* 51F8 */ bne    $v1, $a2, .L51DC
/* 51FC */ addiu  $a1, $a1, 0x10
/* 5200 */ lw     $t9, GOT_bss($gp)
/* 5204 */ sll    $t8, $a3, 4
/* 5208 */ addiu  $t9, $t9, %lo(bss_370)
/* 520C */ addu   $v1, $t8, $t9
/* 5210 */ lw     $a0, 0x0($v1)
/* 5214 */ beql   $a0, $zero, .L5240
/* 5218 */ sw     $zero, 0x0($v1)
/* 521C */ lw     $t9, GOT_texFreeTexture($gp)
/* 5220 */ sw     $v1, 0x20($sp)
/* 5224 */ sw     $a3, 0x28($sp)
/* 5228 */ jalr   $t9
/* 522C */ nop
/* 5230 */ lw     $gp, 0x18($sp)
/* 5234 */ lw     $v1, 0x20($sp)
/* 5238 */ lw     $a3, 0x28($sp)
/* 523C */ sw     $zero, 0x0($v1)
.L5240:
/* 5240 */ lw     $t9, GOT_texLoad($gp)
/* 5244 */ or     $a0, $s0, $zero
/* 5248 */ sw     $v1, 0x20($sp)
/* 524C */ jalr   $t9
/* 5250 */ sw     $a3, 0x28($sp)
/* 5254 */ lw     $v1, 0x20($sp)
/* 5258 */ lw     $gp, 0x18($sp)
/* 525C */ lw     $a3, 0x28($sp)
/* 5260 */ beqz   $v0, .L529C
/* 5264 */ sw     $v0, 0x0($v1)
/* 5268 */ addiu  $t0, $zero, 0x3E8
/* 526C */ sw     $t0, 0x4($v1)
/* 5270 */ sw     $s0, 0x8($v1)
/* 5274 */ lhu    $t2, 0xC($v0)
/* 5278 */ lh     $t1, 0x18($v0)
/* 527C */ sll    $v0, $a3, 16
/* 5280 */ sra    $t5, $v0, 16
/* 5284 */ multu  $t1, $t2
/* 5288 */ or     $v0, $t5, $zero
/* 528C */ mflo   $t3
/* 5290 */ sra    $t4, $t3, 3
/* 5294 */ b      .L52A0
/* 5298 */ sw     $t4, 0xC($v1)
.L529C:
/* 529C */ addiu  $v0, $zero, -0x3
.L52A0:
/* 52A0 */ lw     $ra, 0x1C($sp)
/* 52A4 */ lw     $s0, 0x14($sp)
/* 52A8 */ addiu  $sp, $sp, 0x30
/* 52AC */ jr     $ra
/* 52B0 */ nop

# Frees textures that were not used for 1000 frames.
glabel expgfxAgeTextures
/* 52B4 */ lui    $gp, 0x0
/* 52B8 */ ori    $gp, $gp, 0x0
/* 52BC */ nop
/* 52C0 */ addiu  $sp, $sp, -0x28
/* 52C4 */ sw     $ra, 0x24($sp)
/* 52C8 */ sw     $gp, 0x20($sp)
/* 52CC */ sw     $s2, 0x1C($sp)
/* 52D0 */ sw     $s1, 0x18($sp)
/* 52D4 */ sw     $s0, 0x14($sp)
/* 52D8 */ sw     $a0, 0x28($sp)
/* 52DC */ lw     $s0, GOT_bss($gp)
/* 52E0 */ lw     $s2, GOT_bss($gp)
/* 52E4 */ lw     $s1, GOT_D_8008C950($gp)
/* 52E8 */ addiu  $s0, $s0, %lo(bss_370)
/* 52EC */ addiu  $s2, $s2, 0x3F0
/* 52F0 */ lw     $t6, 0x8($s0)
.L52F4:
/* 52F4 */ beql   $t6, $zero, .L5338
/* 52F8 */ addiu  $s0, $s0, 0x10
/* 52FC */ lw     $t7, 0x4($s0)
/* 5300 */ lbu    $t8, 0x0($s1)
/* 5304 */ subu   $t9, $t7, $t8
/* 5308 */ bgtz   $t9, .L5334
/* 530C */ sw     $t9, 0x4($s0)
/* 5310 */ sw     $zero, 0x8($s0)
/* 5314 */ sw     $zero, 0x4($s0)
/* 5318 */ sw     $zero, 0xC($s0)
/* 531C */ lw     $t9, GOT_texFreeTexture($gp)
/* 5320 */ lw     $a0, 0x0($s0)
/* 5324 */ jalr   $t9
/* 5328 */ nop
/* 532C */ lw     $gp, 0x20($sp)
/* 5330 */ sw     $zero, 0x0($s0)
.L5334:
/* 5334 */ addiu  $s0, $s0, 0x10
.L5338:
/* 5338 */ bnel   $s0, $s2, .L52F4
/* 533C */ lw     $t6, 0x8($s0)
/* 5340 */ lw     $ra, 0x24($sp)
/* 5344 */ lw     $s0, 0x14($sp)
/* 5348 */ lw     $s1, 0x18($sp)
/* 534C */ lw     $s2, 0x1C($sp)
/* 5350 */ jr     $ra
/* 5354 */ addiu  $sp, $sp, 0x28

# Normal of a triangle.
glabel expgfxNormal
/* 5358 */ addiu  $sp, $sp, -0x18
/* 535C */ lwc1   $f2, 0x0($a0)
/* 5360 */ lwc1   $f4, 0x0($a2)
/* 5364 */ lwc1   $f10, 0x0($a1)
/* 5368 */ lwc1   $f14, 0x4($a0)
/* 536C */ sub.s  $f0, $f4, $f2
/* 5370 */ lwc1   $f6, 0x4($a2)
/* 5374 */ lwc1   $f18, 0x8($a0)
/* 5378 */ sub.s  $f4, $f10, $f2
/* 537C */ lwc1   $f8, 0x8($a2)
/* 5380 */ sub.s  $f12, $f6, $f14
/* 5384 */ swc1   $f4, 0x0($sp)
/* 5388 */ lwc1   $f6, 0x4($a1)
/* 538C */ sub.s  $f16, $f8, $f18
/* 5390 */ sub.s  $f8, $f6, $f14
/* 5394 */ swc1   $f8, 0x4($sp)
/* 5398 */ lwc1   $f10, 0x8($a1)
/* 539C */ lwc1   $f6, 0x4($sp)
/* 53A0 */ sub.s  $f4, $f10, $f18
/* 53A4 */ mul.s  $f8, $f6, $f16
/* 53A8 */ swc1   $f4, 0x8($sp)
/* 53AC */ lwc1   $f10, 0x8($sp)
/* 53B0 */ mul.s  $f4, $f10, $f12
/* 53B4 */ sub.s  $f6, $f8, $f4
/* 53B8 */ swc1   $f6, 0x0($a3)
/* 53BC */ lwc1   $f10, 0x0($sp)
/* 53C0 */ lwc1   $f4, 0x8($sp)
/* 53C4 */ mul.s  $f8, $f10, $f16
/* 53C8 */ nop
/* 53CC */ mul.s  $f6, $f4, $f0
/* 53D0 */ sub.s  $f10, $f8, $f6
/* 53D4 */ neg.s  $f4, $f10
/* 53D8 */ swc1   $f4, 0x4($a3)
/* 53DC */ lwc1   $f8, 0x0($sp)
/* 53E0 */ lwc1   $f10, 0x4($sp)
/* 53E4 */ mul.s  $f6, $f8, $f12
/* 53E8 */ nop
/* 53EC */ mul.s  $f4, $f10, $f0
/* 53F0 */ sub.s  $f8, $f6, $f4
/* 53F4 */ swc1   $f8, 0x8($a3)
/* 53F8 */ jr     $ra
/* 53FC */ addiu  $sp, $sp, 0x18

dll_rodata
ro_0:
    .asciz "WARN no free particle\n"
    .balign 4
    .asciz "error no texture\n"
    .balign 4
    .asciz "expgfx.c: invalid tabindex\n"
    .balign 4
    .asciz "expgfx.c: scale overflow\n"
    .balign 4
    .asciz "expgfx.c: Error on owner free\n"
    .balign 4
    .asciz "\t exp x %f\n"
    .balign 4
    .asciz "\t exp z %f\n"
    .balign 4
    .asciz "expgfx.c: addToTable usage overflow\n"
    .balign 4
    .asciz "expgfx.c: exptab is FULL\n"
    .balign 4
    .asciz "expgfx.c: mismatch in add/remove in exptab\n"
    .balign 4
    .asciz "notexture \n"
    .balign 4
    .asciz "notexture \n"
    .balign 4
ro_124:
    .word 0x477FFF00  # 65535f
ro_128:
    .word 0x37800080  # 1.5259e-05f
ro_12C:
    .word 0xC77FFE00  # -65534f
ro_130:
    .word 0x477FFE00  # 65534f
ro_134:
    .word 0x3C23D70A  # 0.01f
ro_138:
    .word 0x3CA3D70A  # 0.02f
ro_13C:
    .word 0x49742400  # 1e+06f
ro_140:
    .word 0x3E4CCCCD  # 0.2f
ro_144:
    .word 0x3E4CCCCD  # 0.2f
ro_148:
    .word 0x3D23D70A  # 0.04f
ro_14C:
    .word 0x3DA3D70A  # 0.08f
ro_150:
    .word 0xBCF5C28F  # -0.03f
ro_154:
    .word 0xBB449BA6  # -0.003f
ro_158:
    .word 0xBB449BA6  # -0.003f
ro_15C:
    .word 0x3E99999A  # 0.3f
ro_160:
    .word 0x3E99999A  # 0.3f
ro_164:
    .word 0x3F266666  # 0.65f
ro_168:
    .word 0x3F266666  # 0.65f
ro_16C:
    .word 0x3F266666  # 0.65f
ro_170:
    .word 0x3F266666  # 0.65f
ro_174:
    .word 0x3D3851EC  # 0.045f
ro_178:
    .word 0x3D3851EC  # 0.045f
ro_17C:
    .word 0x39D1B717  # 0.0004f
ro_180:
    .word 0x39D1B717  # 0.0004f
ro_184:
    .word 0x39D1B717  # 0.0004f
ro_188:
    .word 0x37800080  # 1.5259e-05f
ro_18C:
    .word 0xBCF5C28F  # -0.03f
ro_190:
    .word 0xBB449BA6  # -0.003f
ro_194:
    .word 0xBB449BA6  # -0.003f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_38:
    .word 0x00000000
data_3C:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_58:
    .word 0x00000000
data_5C:
    .word 0x00000000
data_60:
    .word 0x00000000
data_64:
    .word 0x00000000
data_68:
    .word 0x00000000
    .word 0x00000000
data_70:
    .word 0x40000102  # 2.00006f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40000203  # 2.00012f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_90:
    .word 0x00000000
data_94:
    .word 0x00000000
data_98:
    .word 0x00000000
data_9C:
    .word 0xFC180000
    .word 0x03E803E8
    .word 0x000003E8
    .word 0x03E80000
    .word 0xFC18FC18
    .word 0x0000FC18
data_B4:
    .word 0xFC18FC18
    .word 0x000003E8
    .word 0xFC180000
    .word 0x03E803E8
    .word 0x0000FC18
    .word 0x03E80000
    .word 0xFC18FC18
    .word 0x000003E8
    .word 0xFC180000
    .word 0x03E803E8
    .word 0x0000FC18
    .word 0x03E80000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x78
bss_78: .space 0x78
bss_F0: .space 0x20
bss_110: .space 0x8
bss_118: .space 0x78
bss_190: .space 0x4
bss_194: .space 0x4
bss_198: .space 0x4
bss_19C: .space 0x4
bss_1A0: .space 0x4
bss_1A4: .space 0x4
bss_1A8: .space 0x4
bss_1AC: .space 0x4
bss_1B0: .space 0x1C0
bss_370: .space 0x80
