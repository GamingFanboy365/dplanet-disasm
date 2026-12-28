# DLL 15 (id 0xF): projgfx (projected effects, driven by DLLs 186-208: "projgfx dll")
# text 0x3E90, rodata 0xF0, data 0x1350, bss 0x80
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   projgfx_ctor
dll_dtor   projgfx_dtor
dll_export projgfxReset  # 0
dll_export projgfxCreate  # 1
dll_export projgfxUpdate  # 2
dll_export projgfxEmptyExport3  # 3
dll_export projgfxFreeObject  # 4
dll_export projgfxDraw  # 5
dll_export projgfxSetValue118  # 6
dll_export projgfxCopyPoint  # 7
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import texLoad, 0x14
got_import curveCoefCatmullRom, 0x18
got_import curveCoefBSpline, 0x1C
got_import curveSample3Accel, 0x20
got_import arctan2f, 0x24
got_import vec3fRotate, 0x28
got_import gDLL_partfx, 0x2C
got_import gDLL_amsfx, 0x30
got_import dllLoad, 0x34
got_import dllFree, 0x38
got_import objNewPlacement, 0x3C
got_import objSetupObject, 0x40
got_import objFreeObject, 0x44
got_import dlSetGeometryMode, 0x48
got_import dlSetEnvColour, 0x4C
got_import dlSetPrimColour, 0x50
got_import dlSetOtherMode, 0x54
got_import dlSetCombine, 0x58
got_import texAnimate, 0x5C
got_import texSetup, 0x60
got_import camPushTransform, 0x64
got_import dlTriangles, 0x68
got_import gDLL_newlfx, 0x6C
got_import mmFree, 0x70
got_import texFreeTexture, 0x74
dll_gp_relocs
    .word projgfx_ctor
    .word projgfx_dtor
    .word projgfxReset
    .word projgfxCreate
    .word projgfxUpdate
    .word projgfxFreeObject
    .word projgfxDraw
    .word projgfxFree
    .word projgfxSetValue118
    .word projgfxUpdateLight
    .word projgfxFindFree
    .word projgfxStraightLine
dll_data_relocs
    .word data_C30
    .word data_C34
    .word data_C40
    .word data_C44
    .word data_C50
    .word data_C54
    .word data_C60
    .word data_C64
    .word data_C70
    .word data_C74
    .word data_C80
    .word data_C84
    .word data_C90
    .word data_C94
    .word data_CA0
    .word data_CA4
    .word data_CB0
    .word data_CB4
    .word data_CC0
    .word data_CC4
    .word data_CD0
    .word data_CD4
    .word data_CE0
    .word data_CE4
    .word data_CF0
    .word data_CF4
    .word data_D00
    .word data_D04
    .word data_D10
    .word data_D14
    .word data_D20
    .word data_D24
    .word data_D30
    .word data_D34
    .word data_D40
    .word data_D44
    .word data_D50
    .word data_D54
    .word data_D60
    .word data_D64
    .word data_D70
    .word data_D74
    .word data_D80
    .word data_D84
    .word data_D90
    .word data_D94
    .word data_DA0
    .word data_DA4
    .word data_DB0
    .word data_DB4
    .word data_DC0
    .word data_DC4
    .word data_DD0
    .word data_DD4
    .word data_DE0
    .word data_DE4
    .word data_DF0
    .word data_DF4
    .word data_E00
    .word data_E04
    .word data_E10
    .word data_E14
    .word data_E20
    .word data_E24
    .word data_E30
    .word data_E34
    .word data_E40
    .word data_E44
    .word data_E50
    .word data_E54
    .word data_E60
    .word data_E64
    .word data_E70
    .word data_E74
    .word data_E80
    .word data_E84
    .word data_E90
    .word data_E94
    .word data_EA0
    .word data_EA4
    .word data_EB0
    .word data_EB4
    .word data_EC0
    .word data_EC4
    .word data_ED0
    .word data_ED4
    .word data_EE0
    .word data_EE4
    .word data_EF0
    .word data_EF4
    .word data_F00
    .word data_F04
    .word data_F10
    .word data_F14
    .word data_F20
    .word data_F24
    .word data_F30
    .word data_F34
    .word data_F40
    .word data_F44
    .word data_F50
    .word data_F54
    .word data_F60
    .word data_F64
dll_got_end

dll_text

glabel projgfx_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_bss($gp)
/* 0014 */ lw     $v1, GOT_bss($gp)
/* 0018 */ lw     $v0, GOT_bss($gp)
/* 001C */ sw     $zero, %lo(bss_0)($at)
/* 0020 */ lw     $at, GOT_bss($gp)
/* 0024 */ addiu  $v1, $v1, %lo(bss_8)
/* 0028 */ addiu  $v0, $v0, %lo(bss_78)
/* 002C */ sw     $zero, %lo(bss_4)($at)
.L30:
/* 0030 */ addiu  $v1, $v1, 0x10
/* 0034 */ sw     $zero, -0xC($v1)
/* 0038 */ sw     $zero, -0x8($v1)
/* 003C */ sw     $zero, -0x4($v1)
/* 0040 */ bne    $v1, $v0, .L30
/* 0044 */ sw     $zero, -0x10($v1)
/* 0048 */ jr     $ra
/* 004C */ nop

glabel projgfx_dtor
/* 0050 */ lui    $gp, 0x0
/* 0054 */ ori    $gp, $gp, 0x0
/* 0058 */ nop
/* 005C */ addiu  $sp, $sp, -0x20
/* 0060 */ sw     $ra, 0x1C($sp)
/* 0064 */ sw     $gp, 0x18($sp)
/* 0068 */ sw     $a0, 0x20($sp)
/* 006C */ lw     $t9, GOT_text($gp)
/* 0070 */ or     $a0, $zero, $zero
/* 0074 */ addiu  $a1, $zero, 0x1
/* 0078 */ addiu  $t9, $t9, %lo(projgfxFree)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ lw     $gp, 0x18($sp)
/* 0088 */ lw     $ra, 0x1C($sp)
/* 008C */ addiu  $sp, $sp, 0x20
/* 0090 */ jr     $ra
/* 0094 */ nop

# Clears the list of 30 effects.
# export 0
glabel projgfxReset
/* 0098 */ lui    $gp, 0x0
/* 009C */ ori    $gp, $gp, 0x0
/* 00A0 */ nop
/* 00A4 */ addiu  $sp, $sp, -0x20
/* 00A8 */ sw     $ra, 0x1C($sp)
/* 00AC */ sw     $gp, 0x18($sp)
/* 00B0 */ lw     $t9, GOT_text($gp)
/* 00B4 */ or     $a0, $zero, $zero
/* 00B8 */ addiu  $a1, $zero, 0x1
/* 00BC */ addiu  $t9, $t9, %lo(projgfxFree)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ lw     $at, GOT_bss($gp)
/* 00D0 */ lw     $v0, GOT_bss($gp)
/* 00D4 */ lw     $v1, GOT_bss($gp)
/* 00D8 */ sw     $zero, %lo(bss_0)($at)
/* 00DC */ lw     $at, GOT_bss($gp)
/* 00E0 */ addiu  $v0, $v0, %lo(bss_8)
/* 00E4 */ addiu  $v1, $v1, %lo(bss_78)
/* 00E8 */ sw     $zero, %lo(bss_4)($at)
.LEC:
/* 00EC */ addiu  $v0, $v0, 0x10
/* 00F0 */ sw     $zero, -0xC($v0)
/* 00F4 */ sw     $zero, -0x8($v0)
/* 00F8 */ sw     $zero, -0x4($v0)
/* 00FC */ bne    $v0, $v1, .LEC
/* 0100 */ sw     $zero, -0x10($v0)
/* 0104 */ lw     $ra, 0x1C($sp)
/* 0108 */ addiu  $sp, $sp, 0x20
/* 010C */ jr     $ra
/* 0110 */ nop

# Allocates an effect and works out its curve through the given points.
# export 1
glabel projgfxCreate
/* 0114 */ lui    $gp, 0x0
/* 0118 */ ori    $gp, $gp, 0x0
/* 011C */ nop
/* 0120 */ addiu  $sp, $sp, -0x128
/* 0124 */ sw     $s5, 0x60($sp)
/* 0128 */ sw     $s0, 0x4C($sp)
/* 012C */ or     $s0, $a1, $zero
/* 0130 */ or     $s5, $a0, $zero
/* 0134 */ sw     $ra, 0x74($sp)
/* 0138 */ sw     $fp, 0x70($sp)
/* 013C */ sw     $gp, 0x6C($sp)
/* 0140 */ sw     $s7, 0x68($sp)
/* 0144 */ sw     $s6, 0x64($sp)
/* 0148 */ sw     $s4, 0x5C($sp)
/* 014C */ sw     $s3, 0x58($sp)
/* 0150 */ sw     $s2, 0x54($sp)
/* 0154 */ sw     $s1, 0x50($sp)
/* 0158 */ sdc1   $f24, 0x40($sp)
/* 015C */ sdc1   $f22, 0x38($sp)
/* 0160 */ sdc1   $f20, 0x30($sp)
/* 0164 */ sw     $a2, 0x130($sp)
/* 0168 */ lw     $t7, GOT_data($gp)
/* 016C */ addiu  $t6, $sp, 0xA0
/* 0170 */ lw     $t9, GOT_text($gp)
/* 0174 */ addiu  $t7, $t7, %lo(data_1330)
/* 0178 */ lw     $at, 0x0($t7)
/* 017C */ lw     $t3, 0x4($t7)
/* 0180 */ addiu  $t9, $t9, %lo(projgfxFindFree)
/* 0184 */ sw     $at, 0x0($t6)
/* 0188 */ sw     $t3, 0x4($t6)
/* 018C */ lw     $t3, 0xC($t7)
/* 0190 */ lw     $at, 0x8($t7)
/* 0194 */ sw     $t3, 0xC($t6)
/* 0198 */ sw     $at, 0x8($t6)
/* 019C */ lw     $at, 0x10($t7)
/* 01A0 */ lw     $t3, 0x14($t7)
/* 01A4 */ sw     $at, 0x10($t6)
/* 01A8 */ jalr   $t9
/* 01AC */ sw     $t3, 0x14($t6)
/* 01B0 */ addiu  $at, $zero, -0x1
/* 01B4 */ lw     $gp, 0x6C($sp)
/* 01B8 */ bne    $v0, $at, .L1C8
/* 01BC */ or     $v1, $v0, $zero
/* 01C0 */ b      .L1428
/* 01C4 */ addiu  $v0, $zero, -0x1
.L1C8:
/* 01C8 */ lw     $v0, GOT_data($gp)
/* 01CC */ lw     $t8, GOT_bss($gp)
/* 01D0 */ sll    $t9, $v1, 2
/* 01D4 */ addiu  $v0, $v0, %lo(data_132C)
/* 01D8 */ lw     $t4, 0x0($v0)
/* 01DC */ addiu  $t8, $t8, %lo(bss_0)
/* 01E0 */ addu   $t0, $t9, $t8
/* 01E4 */ addiu  $t5, $t4, 0x1
/* 01E8 */ sw     $t5, 0x0($v0)
/* 01EC */ sw     $zero, 0x0($t0)
/* 01F0 */ lw     $t9, GOT_mmAlloc($gp)
/* 01F4 */ sw     $t0, 0x90($sp)
/* 01F8 */ addiu  $a0, $zero, 0x160
/* 01FC */ addiu  $a1, $zero, 0x16
/* 0200 */ jalr   $t9
/* 0204 */ or     $a2, $zero, $zero
/* 0208 */ lw     $t0, 0x90($sp)
/* 020C */ lw     $gp, 0x6C($sp)
/* 0210 */ bnez   $v0, .L220
/* 0214 */ sw     $v0, 0x0($t0)
/* 0218 */ b      .L1428
/* 021C */ addiu  $v0, $zero, -0x1
.L220:
/* 0220 */ lw     $v1, GOT_data($gp)
/* 0224 */ addiu  $v1, $v1, %lo(data_131C)
/* 0228 */ lbu    $t6, 0x0($v1)
/* 022C */ addiu  $t7, $t6, 0x1
/* 0230 */ andi   $v0, $t7, 0xFF
/* 0234 */ slti   $at, $v0, 0x4E21
/* 0238 */ bnez   $at, .L248
/* 023C */ sb     $t7, 0x0($v1)
/* 0240 */ sb     $zero, 0x0($v1)
/* 0244 */ andi   $v0, $zero, 0xFF
.L248:
/* 0248 */ lw     $t3, 0x0($t0)
/* 024C */ sh     $v0, 0x148($t3)
/* 0250 */ lw     $t5, 0x0($t0)
/* 0254 */ lw     $t4, 0x0($s5)
/* 0258 */ sw     $t4, 0xB0($t5)
/* 025C */ lw     $t9, 0x0($t0)
/* 0260 */ sw     $s0, 0xB4($t9)
/* 0264 */ lw     $t6, 0x0($t0)
/* 0268 */ lbu    $t8, 0x78($s5)
/* 026C */ sb     $t8, 0x15C($t6)
/* 0270 */ lw     $t3, 0x0($t0)
/* 0274 */ lw     $t7, 0x48($s5)
/* 0278 */ sw     $t7, 0x124($t3)
/* 027C */ lw     $t5, 0x0($t0)
/* 0280 */ lw     $t4, 0x4C($s5)
/* 0284 */ sw     $t4, 0x128($t5)
/* 0288 */ lw     $t9, 0x0($t0)
/* 028C */ lwc1   $f4, 0x10($s5)
/* 0290 */ swc1   $f4, 0xF8($t9)
/* 0294 */ lw     $t8, 0x0($t0)
/* 0298 */ lwc1   $f6, 0x14($s5)
/* 029C */ swc1   $f6, 0xFC($t8)
/* 02A0 */ lw     $t6, 0x0($t0)
/* 02A4 */ lwc1   $f8, 0x18($s5)
/* 02A8 */ mtc1   $zero, $f6
/* 02AC */ swc1   $f8, 0x100($t6)
/* 02B0 */ lw     $t7, 0x0($t0)
/* 02B4 */ lwc1   $f10, 0xC($s5)
/* 02B8 */ swc1   $f10, 0xF4($t7)
/* 02BC */ lw     $t4, 0x0($t0)
/* 02C0 */ lh     $t3, 0x8($s5)
/* 02C4 */ sh     $t3, 0xF0($t4)
/* 02C8 */ lw     $t9, 0x0($t0)
/* 02CC */ lh     $t5, 0x6($s5)
/* 02D0 */ sh     $t5, 0xEE($t9)
/* 02D4 */ lw     $t6, 0x0($t0)
/* 02D8 */ lh     $t8, 0x4($s5)
/* 02DC */ sh     $t8, 0xEC($t6)
/* 02E0 */ lw     $t7, 0x0($t0)
/* 02E4 */ lwc1   $f16, 0x20($s5)
/* 02E8 */ swc1   $f16, 0x10C($t7)
/* 02EC */ lw     $t3, 0x0($t0)
/* 02F0 */ lwc1   $f18, 0x24($s5)
/* 02F4 */ swc1   $f18, 0x110($t3)
/* 02F8 */ lw     $t4, 0x0($t0)
/* 02FC */ lwc1   $f4, 0x28($s5)
/* 0300 */ swc1   $f4, 0x114($t4)
/* 0304 */ lw     $t9, 0x0($t0)
/* 0308 */ lh     $t5, 0x54($s5)
/* 030C */ sh     $t5, 0x134($t9)
/* 0310 */ lw     $t6, 0x0($t0)
/* 0314 */ lh     $t8, 0x56($s5)
/* 0318 */ sh     $t8, 0x136($t6)
/* 031C */ lw     $t3, 0x0($t0)
/* 0320 */ lh     $t7, 0x58($s5)
/* 0324 */ sh     $t7, 0x138($t3)
/* 0328 */ lw     $t5, 0x0($t0)
/* 032C */ lbu    $t4, 0x66($s5)
/* 0330 */ sb     $t4, 0x15B($t5)
/* 0334 */ lw     $t9, 0x0($t0)
/* 0338 */ addiu  $t5, $zero, 0x3
/* 033C */ swc1   $f6, 0xE4($t9)
/* 0340 */ lbu    $v0, 0x67($s5)
/* 0344 */ beql   $v0, $zero, .L384
/* 0348 */ mtc1   $zero, $f6
/* 034C */ mtc1   $v0, $f8
/* 0350 */ lui    $at, 0x4F80
/* 0354 */ bgez   $v0, .L368
/* 0358 */ cvt.s.w $f10, $f8
/* 035C */ mtc1   $at, $f16
/* 0360 */ nop
/* 0364 */ add.s  $f10, $f10, $f16
.L368:
/* 0368 */ lui    $at, 0x4270
/* 036C */ mtc1   $at, $f18
/* 0370 */ lw     $t8, 0x0($t0)
/* 0374 */ div.s  $f4, $f10, $f18
/* 0378 */ b      .L38C
/* 037C */ swc1   $f4, 0xE8($t8)
/* 0380 */ mtc1   $zero, $f6
.L384:
/* 0384 */ lw     $t6, 0x0($t0)
/* 0388 */ swc1   $f6, 0xE8($t6)
.L38C:
/* 038C */ lwc1   $f8, 0x3C($s5)
/* 0390 */ lw     $t7, 0x0($t0)
/* 0394 */ swc1   $f8, 0x118($t7)
/* 0398 */ lw     $t4, 0x0($t0)
/* 039C */ lbu    $t3, 0x6B($s5)
/* 03A0 */ sb     $t3, 0x154($t4)
/* 03A4 */ lw     $s7, 0x0($t0)
/* 03A8 */ addiu  $t4, $zero, 0x1
/* 03AC */ lbu    $v0, 0x154($s7)
/* 03B0 */ slti   $at, $v0, 0x3
/* 03B4 */ beql   $at, $zero, .L3CC
/* 03B8 */ sw     $v0, 0xF8($sp)
/* 03BC */ sb     $t5, 0x154($s7)
/* 03C0 */ lw     $s7, 0x0($t0)
/* 03C4 */ lbu    $v0, 0x154($s7)
/* 03C8 */ sw     $v0, 0xF8($sp)
.L3CC:
/* 03CC */ lbu    $t9, 0x6A($s5)
/* 03D0 */ addiu  $t8, $t9, -0x3
/* 03D4 */ sb     $t8, 0x153($s7)
/* 03D8 */ lw     $t7, 0x0($t0)
/* 03DC */ lw     $t6, 0x50($s5)
/* 03E0 */ sh     $t6, 0x13E($t7)
/* 03E4 */ lw     $s7, 0x0($t0)
/* 03E8 */ lh     $t3, 0x13E($s7)
/* 03EC */ bnez   $t3, .L3F8
/* 03F0 */ nop
/* 03F4 */ sh     $t4, 0x13E($s7)
.L3F8:
/* 03F8 */ lw     $t9, GOT_texLoad($gp)
/* 03FC */ lh     $a0, 0x5E($s5)
/* 0400 */ sw     $t0, 0x90($sp)
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $t0, 0x90($sp)
/* 0410 */ lw     $gp, 0x6C($sp)
/* 0414 */ lw     $a3, 0xF8($sp)
/* 0418 */ lw     $t5, 0x0($t0)
/* 041C */ lw     $s1, GOT_data($gp)
/* 0420 */ mtc1   $zero, $f0
/* 0424 */ sw     $v0, 0xB8($t5)
/* 0428 */ lw     $t8, 0x0($t0)
/* 042C */ lbu    $t9, 0x67($s5)
/* 0430 */ addiu  $s1, $s1, %lo(data_11CC)
/* 0434 */ lw     $t6, 0xB8($t8)
/* 0438 */ sh     $t9, 0xE($t6)
/* 043C */ lw     $s7, 0x0($t0)
/* 0440 */ lbu    $t7, 0x15B($s7)
/* 0444 */ lbu    $t8, 0x153($s7)
/* 0448 */ addu   $t3, $s1, $t7
/* 044C */ lbu    $t4, 0x0($t3)
/* 0450 */ lw     $t7, GOT_data($gp)
/* 0454 */ multu  $t4, $a3
/* 0458 */ addiu  $t7, $t7, %lo(data_1308)
/* 045C */ mflo   $t5
/* 0460 */ nop
/* 0464 */ nop
/* 0468 */ multu  $t5, $t8
/* 046C */ mflo   $t9
/* 0470 */ sh     $t9, 0x13A($s7)
/* 0474 */ lw     $s7, 0x0($t0)
/* 0478 */ lbu    $t6, 0x15B($s7)
/* 047C */ lbu    $t8, 0x153($s7)
/* 0480 */ addu   $t3, $t6, $t7
/* 0484 */ lbu    $t4, 0x0($t3)
/* 0488 */ addiu  $t9, $t8, 0x1
/* 048C */ multu  $t4, $a3
/* 0490 */ mflo   $t5
/* 0494 */ nop
/* 0498 */ nop
/* 049C */ multu  $t5, $t9
/* 04A0 */ mflo   $t6
/* 04A4 */ sh     $t6, 0x13C($s7)
/* 04A8 */ lbu    $t7, 0x65($s5)
/* 04AC */ lw     $t3, 0x0($t0)
/* 04B0 */ sb     $t7, 0x155($t3)
/* 04B4 */ lwc1   $f16, 0x40($s5)
/* 04B8 */ lw     $t4, 0x0($t0)
/* 04BC */ swc1   $f16, 0xE0($t4)
/* 04C0 */ lbu    $t8, 0x6C($s5)
/* 04C4 */ lw     $t5, 0x0($t0)
/* 04C8 */ sb     $t8, 0x156($t5)
/* 04CC */ lbu    $t9, 0x6D($s5)
/* 04D0 */ lw     $t6, 0x0($t0)
/* 04D4 */ sb     $t9, 0x157($t6)
/* 04D8 */ lw     $t7, 0x0($t0)
/* 04DC */ swc1   $f0, 0x104($t7)
/* 04E0 */ lw     $t3, 0x0($t0)
/* 04E4 */ swc1   $f0, 0x108($t3)
/* 04E8 */ lw     $t4, 0x0($t0)
/* 04EC */ sb     $zero, 0x152($t4)
/* 04F0 */ lw     $t8, 0x0($t0)
/* 04F4 */ sw     $zero, 0x120($t8)
/* 04F8 */ lw     $t5, 0x0($t0)
/* 04FC */ sh     $zero, 0x12C($t5)
/* 0500 */ lw     $t9, 0x0($t0)
/* 0504 */ sw     $zero, 0x11C($t9)
/* 0508 */ lw     $t6, 0x0($t0)
/* 050C */ swc1   $f0, 0xD8($t6)
/* 0510 */ lw     $t7, 0x0($t0)
/* 0514 */ swc1   $f0, 0xDC($t7)
/* 0518 */ lw     $t3, 0x0($t0)
/* 051C */ sw     $zero, 0xAC($t3)
/* 0520 */ lw     $t4, 0x0($t0)
/* 0524 */ sh     $zero, 0x140($t4)
/* 0528 */ lw     $s7, 0x0($t0)
/* 052C */ lw     $t8, 0xB8($s7)
/* 0530 */ lbu    $t5, 0x0($t8)
/* 0534 */ addiu  $t9, $t5, -0x1
/* 0538 */ sh     $t9, 0x142($s7)
/* 053C */ lw     $t6, 0x0($t0)
/* 0540 */ sh     $zero, 0x144($t6)
/* 0544 */ lw     $s7, 0x0($t0)
/* 0548 */ lw     $t7, 0xB8($s7)
/* 054C */ lbu    $t3, 0x1($t7)
/* 0550 */ addiu  $t4, $t3, -0x1
/* 0554 */ sh     $t4, 0x146($s7)
/* 0558 */ lh     $t8, 0x5A($s5)
/* 055C */ lw     $t5, 0x0($t0)
/* 0560 */ sb     $t8, 0x150($t5)
/* 0564 */ lh     $t9, 0x5C($s5)
/* 0568 */ lw     $t6, 0x0($t0)
/* 056C */ sb     $t9, 0x151($t6)
/* 0570 */ lw     $s7, 0x0($t0)
/* 0574 */ lw     $t7, 0x124($s7)
/* 0578 */ andi   $t3, $t7, 0x1000
/* 057C */ beql   $t3, $zero, .L5C4
/* 0580 */ sw     $zero, 0xC0($s7)
/* 0584 */ lh     $t4, 0xF0($s7)
/* 0588 */ sh     $t4, 0x12E($s7)
/* 058C */ lw     $s7, 0x0($t0)
/* 0590 */ lh     $t8, 0xEE($s7)
/* 0594 */ sh     $t8, 0x130($s7)
/* 0598 */ lw     $s7, 0x0($t0)
/* 059C */ lh     $t5, 0xEC($s7)
/* 05A0 */ sh     $t5, 0x132($s7)
/* 05A4 */ lw     $t9, 0x0($t0)
/* 05A8 */ sh     $zero, 0xF0($t9)
/* 05AC */ lw     $t6, 0x0($t0)
/* 05B0 */ sh     $zero, 0xEE($t6)
/* 05B4 */ lw     $t7, 0x0($t0)
/* 05B8 */ sh     $zero, 0xEC($t7)
/* 05BC */ lw     $s7, 0x0($t0)
/* 05C0 */ sw     $zero, 0xC0($s7)
.L5C4:
/* 05C4 */ lw     $t3, 0x0($t0)
/* 05C8 */ addiu  $a1, $zero, 0x16
/* 05CC */ or     $a2, $zero, $zero
/* 05D0 */ sw     $zero, 0xC4($t3)
/* 05D4 */ lw     $t4, 0x0($t0)
/* 05D8 */ sw     $zero, 0xC8($t4)
/* 05DC */ lw     $t8, 0x0($t0)
/* 05E0 */ sw     $zero, 0xCC($t8)
/* 05E4 */ lw     $t5, 0x0($t0)
/* 05E8 */ sw     $zero, 0xD0($t5)
/* 05EC */ lw     $t9, 0x0($t0)
/* 05F0 */ sw     $zero, 0xD4($t9)
/* 05F4 */ lw     $t6, 0x0($t0)
/* 05F8 */ sw     $zero, 0xA8($t6)
/* 05FC */ lw     $t7, 0x0($t0)
/* 0600 */ sw     $zero, 0x0($t7)
/* 0604 */ lw     $t3, 0x0($t0)
/* 0608 */ sw     $zero, 0x4($t3)
/* 060C */ lw     $t4, 0x0($t0)
/* 0610 */ sw     $zero, 0x14C($t4)
/* 0614 */ lw     $s7, 0x0($t0)
/* 0618 */ lbu    $t7, 0x153($s7)
/* 061C */ lh     $t8, 0x13A($s7)
/* 0620 */ lh     $t9, 0x13C($s7)
/* 0624 */ multu  $a3, $t7
/* 0628 */ sll    $t5, $t8, 5
/* 062C */ sll    $t6, $t9, 4
/* 0630 */ addu   $v0, $t5, $t6
/* 0634 */ lw     $t9, GOT_mmAlloc($gp)
/* 0638 */ sw     $t0, 0x90($sp)
/* 063C */ mflo   $v1
/* 0640 */ sll    $t3, $v1, 2
/* 0644 */ addiu  $v1, $t3, 0x4
/* 0648 */ addu   $v0, $v0, $v1
/* 064C */ addu   $v0, $v0, $v1
/* 0650 */ addu   $v0, $v0, $v1
/* 0654 */ addu   $v0, $v0, $v1
/* 0658 */ addu   $v0, $v0, $v1
/* 065C */ addu   $v0, $v0, $v1
/* 0660 */ jalr   $t9
/* 0664 */ addiu  $a0, $v0, 0x28
/* 0668 */ lw     $gp, 0x6C($sp)
/* 066C */ bnez   $v0, .L67C
/* 0670 */ lw     $t0, 0x90($sp)
/* 0674 */ b      .L1428
/* 0678 */ addiu  $v0, $zero, -0x1
.L67C:
/* 067C */ lw     $t4, 0x0($t0)
/* 0680 */ lw     $a1, 0xF8($sp)
/* 0684 */ or     $t2, $zero, $zero
/* 0688 */ sw     $v0, 0x14C($t4)
/* 068C */ lw     $t8, 0x0($t0)
/* 0690 */ or     $s0, $zero, $zero
/* 0694 */ lui    $s4, 0x800
/* 0698 */ sw     $v0, 0x0($t8)
/* 069C */ lw     $s7, 0x0($t0)
/* 06A0 */ lui    $s2, 0x400
/* 06A4 */ lh     $t5, 0x13A($s7)
/* 06A8 */ sll    $t9, $t5, 4
/* 06AC */ addu   $v1, $v0, $t9
/* 06B0 */ sw     $v1, 0x4($s7)
/* 06B4 */ lw     $s7, 0x0($t0)
/* 06B8 */ lh     $t6, 0x13A($s7)
/* 06BC */ sll    $t7, $t6, 4
/* 06C0 */ addu   $v1, $v1, $t7
/* 06C4 */ sw     $v1, 0xA8($s7)
/* 06C8 */ lw     $s7, 0x0($t0)
/* 06CC */ lh     $t3, 0x13C($s7)
/* 06D0 */ sll    $t4, $t3, 4
/* 06D4 */ addu   $v1, $v1, $t4
/* 06D8 */ sw     $v1, 0xC0($s7)
/* 06DC */ lw     $s7, 0x0($t0)
/* 06E0 */ lbu    $t8, 0x153($s7)
/* 06E4 */ multu  $a1, $t8
/* 06E8 */ mflo   $t5
/* 06EC */ sll    $t9, $t5, 2
/* 06F0 */ addu   $v1, $v1, $t9
/* 06F4 */ addiu  $v1, $v1, 0x4
/* 06F8 */ sw     $v1, 0xC4($s7)
/* 06FC */ lw     $s7, 0x0($t0)
/* 0700 */ lbu    $t6, 0x153($s7)
/* 0704 */ multu  $a1, $t6
/* 0708 */ mflo   $t7
/* 070C */ sll    $t3, $t7, 2
/* 0710 */ addu   $v1, $v1, $t3
/* 0714 */ addiu  $v1, $v1, 0x4
/* 0718 */ sw     $v1, 0xC8($s7)
/* 071C */ lw     $s7, 0x0($t0)
/* 0720 */ lbu    $t4, 0x153($s7)
/* 0724 */ multu  $a1, $t4
/* 0728 */ mflo   $t8
/* 072C */ sll    $t5, $t8, 2
/* 0730 */ addu   $v1, $v1, $t5
/* 0734 */ addiu  $v1, $v1, 0x4
/* 0738 */ sw     $v1, 0xCC($s7)
/* 073C */ lw     $s7, 0x0($t0)
/* 0740 */ lbu    $t9, 0x153($s7)
/* 0744 */ multu  $a1, $t9
/* 0748 */ mflo   $t6
/* 074C */ sll    $t7, $t6, 2
/* 0750 */ addu   $v1, $v1, $t7
/* 0754 */ addiu  $v1, $v1, 0x4
/* 0758 */ sw     $v1, 0xD0($s7)
/* 075C */ lw     $s7, 0x0($t0)
/* 0760 */ lbu    $t3, 0x153($s7)
/* 0764 */ multu  $a1, $t3
/* 0768 */ mflo   $t4
/* 076C */ sll    $t8, $t4, 2
/* 0770 */ addu   $v1, $v1, $t8
/* 0774 */ addiu  $v1, $v1, 0x4
/* 0778 */ sw     $v1, 0xD4($s7)
/* 077C */ lw     $s7, 0x0($t0)
/* 0780 */ lbu    $v0, 0x153($s7)
/* 0784 */ blez   $v0, .L9B8
/* 0788 */ nop
/* 078C */ sw     $zero, 0x120($sp)
/* 0790 */ lw     $s6, GOT_curveCoefCatmullRom($gp)
/* 0794 */ lw     $s3, GOT_curveCoefBSpline($gp)
/* 0798 */ lw     $v0, 0x124($s7)
.L79C:
/* 079C */ lw     $t2, 0x120($sp)
/* 07A0 */ lw     $t5, 0xF8($sp)
/* 07A4 */ and    $t9, $v0, $s2
/* 07A8 */ beqz   $t9, .L844
/* 07AC */ sll    $t6, $t2, 2
/* 07B0 */ lbu    $t1, 0x6A($s5)
/* 07B4 */ lw     $v1, 0x1C($s5)
/* 07B8 */ sll    $v0, $s0, 2
/* 07BC */ addu   $t7, $t1, $t2
/* 07C0 */ sll    $t3, $t7, 2
/* 07C4 */ lw     $t7, 0xC4($s7)
/* 07C8 */ addu   $a1, $v1, $t3
/* 07CC */ addu   $a0, $v1, $t6
/* 07D0 */ lw     $t6, 0xC0($s7)
/* 07D4 */ sll    $t4, $t1, 1
/* 07D8 */ addu   $t3, $t7, $v0
/* 07DC */ sw     $t3, 0x10($sp)
/* 07E0 */ addu   $t8, $t4, $t2
/* 07E4 */ lw     $t4, 0xC8($s7)
/* 07E8 */ sll    $t9, $t8, 2
/* 07EC */ addu   $a2, $v1, $t9
/* 07F0 */ addu   $t8, $t4, $v0
/* 07F4 */ sw     $t8, 0x14($sp)
/* 07F8 */ lw     $t9, 0xCC($s7)
/* 07FC */ addu   $a3, $t6, $v0
/* 0800 */ addu   $t6, $t9, $v0
/* 0804 */ sw     $t6, 0x18($sp)
/* 0808 */ lw     $t7, 0xD0($s7)
/* 080C */ lw     $t9, GOT_curveSample3Accel($gp)
/* 0810 */ addu   $t3, $t7, $v0
/* 0814 */ sw     $t3, 0x1C($sp)
/* 0818 */ lw     $t4, 0xD4($s7)
/* 081C */ sw     $t2, 0x120($sp)
/* 0820 */ sw     $t0, 0x90($sp)
/* 0824 */ addu   $t8, $t4, $v0
/* 0828 */ sw     $t8, 0x20($sp)
/* 082C */ sw     $s3, 0x28($sp)
/* 0830 */ jalr   $t9
/* 0834 */ sw     $t5, 0x24($sp)
/* 0838 */ lw     $gp, 0x6C($sp)
/* 083C */ b      .L984
/* 0840 */ lw     $t0, 0x90($sp)
.L844:
/* 0844 */ and    $t9, $v0, $s4
/* 0848 */ beqz   $t9, .L8EC
/* 084C */ sll    $t8, $t2, 2
/* 0850 */ lw     $v1, 0x1C($s5)
/* 0854 */ lbu    $t1, 0x6A($s5)
/* 0858 */ sll    $t6, $t2, 2
/* 085C */ addu   $a0, $v1, $t6
/* 0860 */ lw     $t6, 0xC4($s7)
/* 0864 */ addu   $t7, $t1, $t2
/* 0868 */ sll    $t3, $t7, 2
/* 086C */ sll    $v0, $s0, 2
/* 0870 */ lw     $t9, 0xC0($s7)
/* 0874 */ addu   $t7, $t6, $v0
/* 0878 */ sw     $t7, 0x10($sp)
/* 087C */ addu   $a1, $v1, $t3
/* 0880 */ lw     $t3, 0xC8($s7)
/* 0884 */ sll    $t4, $t1, 1
/* 0888 */ addu   $t8, $t4, $t2
/* 088C */ addu   $t4, $t3, $v0
/* 0890 */ sw     $t4, 0x14($sp)
/* 0894 */ sll    $t5, $t8, 2
/* 0898 */ lw     $t8, 0xCC($s7)
/* 089C */ addu   $a2, $v1, $t5
/* 08A0 */ addu   $a3, $t9, $v0
/* 08A4 */ addu   $t5, $t8, $v0
/* 08A8 */ sw     $t5, 0x18($sp)
/* 08AC */ lw     $t9, 0xD0($s7)
/* 08B0 */ lw     $t4, 0xF8($sp)
/* 08B4 */ addu   $t6, $t9, $v0
/* 08B8 */ sw     $t6, 0x1C($sp)
/* 08BC */ lw     $t7, 0xD4($s7)
/* 08C0 */ lw     $t9, GOT_text($gp)
/* 08C4 */ sw     $t2, 0x120($sp)
/* 08C8 */ addu   $t3, $t7, $v0
/* 08CC */ addiu  $t9, $t9, %lo(projgfxStraightLine)
/* 08D0 */ sw     $t3, 0x20($sp)
/* 08D4 */ sw     $t0, 0x90($sp)
/* 08D8 */ jalr   $t9
/* 08DC */ sw     $t4, 0x24($sp)
/* 08E0 */ lw     $gp, 0x6C($sp)
/* 08E4 */ b      .L984
/* 08E8 */ lw     $t0, 0x90($sp)
.L8EC:
/* 08EC */ lw     $v1, 0x1C($s5)
/* 08F0 */ lbu    $t1, 0x6A($s5)
/* 08F4 */ sll    $v0, $s0, 2
/* 08F8 */ addu   $a0, $v1, $t8
/* 08FC */ lw     $t8, 0xC4($s7)
/* 0900 */ addu   $t5, $t1, $t2
/* 0904 */ sll    $t9, $t5, 2
/* 0908 */ lw     $t4, 0xC0($s7)
/* 090C */ addu   $t5, $t8, $v0
/* 0910 */ sw     $t5, 0x10($sp)
/* 0914 */ addu   $a1, $v1, $t9
/* 0918 */ lw     $t9, 0xC8($s7)
/* 091C */ sll    $t6, $t1, 1
/* 0920 */ addu   $t7, $t6, $t2
/* 0924 */ addu   $t6, $t9, $v0
/* 0928 */ sw     $t6, 0x14($sp)
/* 092C */ sll    $t3, $t7, 2
/* 0930 */ lw     $t7, 0xCC($s7)
/* 0934 */ addu   $a2, $v1, $t3
/* 0938 */ addu   $a3, $t4, $v0
/* 093C */ addu   $t3, $t7, $v0
/* 0940 */ sw     $t3, 0x18($sp)
/* 0944 */ lw     $t4, 0xD0($s7)
/* 0948 */ lw     $t6, 0xF8($sp)
/* 094C */ addu   $t8, $t4, $v0
/* 0950 */ sw     $t8, 0x1C($sp)
/* 0954 */ lw     $t5, 0xD4($s7)
/* 0958 */ sw     $t2, 0x120($sp)
/* 095C */ sw     $t0, 0x90($sp)
/* 0960 */ addu   $t9, $t5, $v0
/* 0964 */ sw     $t9, 0x20($sp)
/* 0968 */ lw     $t9, GOT_curveSample3Accel($gp)
/* 096C */ sw     $s6, 0x28($sp)
/* 0970 */ sw     $t6, 0x24($sp)
/* 0974 */ jalr   $t9
/* 0978 */ nop
/* 097C */ lw     $gp, 0x6C($sp)
/* 0980 */ lw     $t0, 0x90($sp)
.L984:
/* 0984 */ lw     $t7, 0x120($sp)
/* 0988 */ lw     $s7, 0x0($t0)
/* 098C */ lw     $t4, 0xF8($sp)
/* 0990 */ addiu  $t3, $t7, 0x1
/* 0994 */ sw     $t3, 0x120($sp)
/* 0998 */ lbu    $v0, 0x153($s7)
/* 099C */ addu   $s0, $s0, $t4
/* 09A0 */ slt    $at, $t3, $v0
/* 09A4 */ bnel   $at, $zero, .L79C
/* 09A8 */ lw     $v0, 0x124($s7)
/* 09AC */ sw     $zero, 0x120($sp)
/* 09B0 */ or     $t2, $zero, $zero
/* 09B4 */ or     $a1, $t4, $zero
.L9B8:
/* 09B8 */ multu  $v0, $a1
/* 09BC */ lw     $t8, 0xC0($s7)
/* 09C0 */ mtc1   $zero, $f0
/* 09C4 */ lui    $at, 0x3F80
/* 09C8 */ mflo   $s2
/* 09CC */ sll    $v1, $s2, 2
/* 09D0 */ addu   $a0, $t8, $v1
/* 09D4 */ lwc1   $f10, 0x0($a0)
/* 09D8 */ c.eq.s $f0, $f10
/* 09DC */ nop
/* 09E0 */ bc1fl  .L9FC
/* 09E4 */ lw     $t5, 0xC4($s7)
/* 09E8 */ mtc1   $at, $f24
/* 09EC */ nop
/* 09F0 */ swc1   $f24, 0x0($a0)
/* 09F4 */ lw     $s7, 0x0($t0)
/* 09F8 */ lw     $t5, 0xC4($s7)
.L9FC:
/* 09FC */ lui    $at, 0x3F80
/* 0A00 */ mtc1   $at, $f24
/* 0A04 */ addu   $v0, $t5, $v1
/* 0A08 */ lwc1   $f18, 0x0($v0)
/* 0A0C */ or     $a0, $zero, $zero
/* 0A10 */ c.eq.s $f0, $f18
/* 0A14 */ nop
/* 0A18 */ bc1fl  .LA2C
/* 0A1C */ lw     $t9, 0xC8($s7)
/* 0A20 */ swc1   $f24, 0x0($v0)
/* 0A24 */ lw     $s7, 0x0($t0)
/* 0A28 */ lw     $t9, 0xC8($s7)
.LA2C:
/* 0A2C */ addu   $v0, $t9, $v1
/* 0A30 */ lwc1   $f4, 0x0($v0)
/* 0A34 */ c.eq.s $f0, $f4
/* 0A38 */ nop
/* 0A3C */ bc1fl  .LA50
/* 0A40 */ lw     $v1, 0x0($s7)
/* 0A44 */ swc1   $f24, 0x0($v0)
/* 0A48 */ lw     $s7, 0x0($t0)
/* 0A4C */ lw     $v1, 0x0($s7)
.LA50:
/* 0A50 */ blez   $a1, .LB64
/* 0A54 */ sw     $t2, 0x120($sp)
/* 0A58 */ lbu    $s3, 0x15B($s7)
/* 0A5C */ lw     $t1, GOT_data($gp)
/* 0A60 */ lw     $t2, 0xF8($sp)
/* 0A64 */ addu   $t6, $s1, $s3
/* 0A68 */ lbu    $a1, 0x0($t6)
/* 0A6C */ addiu  $a2, $zero, 0x3
/* 0A70 */ addiu  $t1, $t1, %lo(data_11D4)
/* 0A74 */ bgez   $a1, .LA84
/* 0A78 */ sra    $t7, $a1, 1
/* 0A7C */ addiu  $at, $a1, 0x1
/* 0A80 */ sra    $t7, $at, 1
.LA84:
/* 0A84 */ or     $a1, $t7, $zero
.LA88:
/* 0A88 */ addu   $t3, $t1, $s3
/* 0A8C */ lbu    $t4, 0x0($t3)
/* 0A90 */ or     $s2, $zero, $zero
/* 0A94 */ multu  $t4, $a2
/* 0A98 */ mflo   $a3
/* 0A9C */ blez   $a1, .LB38
/* 0AA0 */ nop
/* 0AA4 */ lw     $t8, GOT_data($gp)
/* 0AA8 */ addiu  $t8, $t8, %lo(data_1158)
/* 0AAC */ addu   $v0, $a3, $t8
.LAB0:
/* 0AB0 */ lbu    $t5, 0x0($v0)
/* 0AB4 */ addiu  $s2, $s2, 0x1
/* 0AB8 */ addiu  $v1, $v1, 0x20
/* 0ABC */ addu   $t9, $t5, $a0
/* 0AC0 */ sb     $t9, -0x1F($v1)
/* 0AC4 */ lbu    $t6, 0x1($v0)
/* 0AC8 */ addiu  $v0, $v0, 0x6
/* 0ACC */ addu   $t7, $t6, $a0
/* 0AD0 */ sb     $t7, -0x1E($v1)
/* 0AD4 */ lbu    $t3, -0x4($v0)
/* 0AD8 */ sb     $zero, -0x20($v1)
/* 0ADC */ addu   $t4, $t3, $a0
/* 0AE0 */ sb     $t4, -0x1D($v1)
/* 0AE4 */ lbu    $t8, -0x3($v0)
/* 0AE8 */ addu   $t5, $t8, $a0
/* 0AEC */ sb     $t5, -0xF($v1)
/* 0AF0 */ lbu    $t9, -0x2($v0)
/* 0AF4 */ addu   $t6, $t9, $a0
/* 0AF8 */ sb     $t6, -0xE($v1)
/* 0AFC */ lbu    $t7, -0x1($v0)
/* 0B00 */ sb     $zero, -0x10($v1)
/* 0B04 */ addu   $t3, $t7, $a0
/* 0B08 */ sb     $t3, -0xD($v1)
/* 0B0C */ lw     $s7, 0x0($t0)
/* 0B10 */ lbu    $s3, 0x15B($s7)
/* 0B14 */ addu   $t4, $s1, $s3
/* 0B18 */ lbu    $a1, 0x0($t4)
/* 0B1C */ bgez   $a1, .LB2C
/* 0B20 */ sra    $t8, $a1, 1
/* 0B24 */ addiu  $at, $a1, 0x1
/* 0B28 */ sra    $t8, $at, 1
.LB2C:
/* 0B2C */ slt    $at, $s2, $t8
/* 0B30 */ bnez   $at, .LAB0
/* 0B34 */ or     $a1, $t8, $zero
.LB38:
/* 0B38 */ lw     $t5, GOT_data($gp)
/* 0B3C */ lw     $t7, 0x120($sp)
/* 0B40 */ addiu  $t5, $t5, %lo(data_1308)
/* 0B44 */ addu   $t9, $s3, $t5
/* 0B48 */ lbu    $t6, 0x0($t9)
/* 0B4C */ addiu  $t3, $t7, 0x1
/* 0B50 */ sw     $t3, 0x120($sp)
/* 0B54 */ bne    $t3, $t2, .LA88
/* 0B58 */ addu   $a0, $a0, $t6
/* 0B5C */ sw     $zero, 0x120($sp)
/* 0B60 */ lw     $a1, 0xF8($sp)
.LB64:
/* 0B64 */ lh     $t4, 0x140($s7)
/* 0B68 */ lwc1   $f6, 0xA0($sp)
/* 0B6C */ lwc1   $f18, 0xA4($sp)
/* 0B70 */ sh     $t4, 0x106($sp)
/* 0B74 */ lh     $t8, 0x142($s7)
/* 0B78 */ sh     $t8, 0x104($sp)
/* 0B7C */ lh     $t5, 0x144($s7)
/* 0B80 */ sh     $t5, 0x102($sp)
/* 0B84 */ lh     $t9, 0x146($s7)
/* 0B88 */ sh     $t9, 0x100($sp)
/* 0B8C */ lw     $t6, 0x44($s5)
/* 0B90 */ mtc1   $t6, $f8
/* 0B94 */ nop
/* 0B98 */ cvt.s.w $f16, $f8
/* 0B9C */ mul.s  $f10, $f6, $f16
/* 0BA0 */ lwc1   $f16, 0xA8($sp)
/* 0BA4 */ swc1   $f10, 0xA0($sp)
/* 0BA8 */ lw     $t7, 0x44($s5)
/* 0BAC */ mtc1   $t7, $f4
/* 0BB0 */ nop
/* 0BB4 */ cvt.s.w $f8, $f4
/* 0BB8 */ mul.s  $f6, $f18, $f8
/* 0BBC */ swc1   $f6, 0xA4($sp)
/* 0BC0 */ lw     $t3, 0x44($s5)
/* 0BC4 */ mtc1   $t3, $f10
/* 0BC8 */ nop
/* 0BCC */ cvt.s.w $f4, $f10
/* 0BD0 */ mul.s  $f18, $f16, $f4
/* 0BD4 */ swc1   $f18, 0xA8($sp)
/* 0BD8 */ lbu    $t4, 0x153($s7)
/* 0BDC */ multu  $a1, $t4
/* 0BE0 */ mflo   $v0
/* 0BE4 */ addiu  $v0, $v0, 0x1
/* 0BE8 */ nop
.LBEC:
/* 0BEC */ mtc1   $v0, $f8
/* 0BF0 */ lw     $s0, 0xA8($s7)
/* 0BF4 */ mov.s  $f20, $f0
/* 0BF8 */ cvt.s.w $f6, $f8
/* 0BFC */ sw     $zero, 0x11C($sp)
/* 0C00 */ or     $s4, $zero, $zero
/* 0C04 */ blez   $v0, .L10A0
/* 0C08 */ div.s  $f22, $f24, $f6
/* 0C0C */ lbu    $s3, 0x15B($s7)
.LC10:
/* 0C10 */ lw     $t8, GOT_data($gp)
/* 0C14 */ addiu  $a2, $zero, 0x3
/* 0C18 */ or     $s2, $zero, $zero
/* 0C1C */ addiu  $t8, $t8, %lo(data_1310)
/* 0C20 */ addu   $t5, $s3, $t8
/* 0C24 */ lbu    $t9, 0x0($t5)
/* 0C28 */ multu  $t9, $a2
/* 0C2C */ lw     $t9, GOT_arctan2f($gp)
/* 0C30 */ mflo   $t6
/* 0C34 */ sw     $t6, 0xF0($sp)
/* 0C38 */ lw     $t4, 0xD4($s7)
/* 0C3C */ lw     $t7, 0xCC($s7)
/* 0C40 */ addu   $t8, $t4, $s4
/* 0C44 */ addu   $t3, $t7, $s4
/* 0C48 */ lwc1   $f12, 0x0($t3)
/* 0C4C */ lwc1   $f14, 0x0($t8)
/* 0C50 */ jalr   $t9
/* 0C54 */ sw     $t0, 0x90($sp)
/* 0C58 */ lw     $t0, 0x90($sp)
/* 0C5C */ lw     $gp, 0x6C($sp)
/* 0C60 */ or     $fp, $v0, $zero
/* 0C64 */ lw     $s7, 0x0($t0)
/* 0C68 */ lw     $t5, GOT_data($gp)
/* 0C6C */ lw     $t7, 0xF0($sp)
/* 0C70 */ lbu    $s3, 0x15B($s7)
/* 0C74 */ addiu  $t5, $t5, %lo(data_1308)
/* 0C78 */ lw     $s6, 0x11C($sp)
/* 0C7C */ addu   $t9, $s3, $t5
/* 0C80 */ lbu    $t6, 0x0($t9)
/* 0C84 */ blezl  $t6, .L1068
/* 0C88 */ lw     $t5, 0x11C($sp)
/* 0C8C */ lw     $t4, GOT_data($gp)
/* 0C90 */ sll    $t3, $t7, 2
/* 0C94 */ addiu  $t4, $t4, %lo(data_11DC)
/* 0C98 */ addu   $s1, $t3, $t4
/* 0C9C */ bgez   $s6, .LCB0
/* 0CA0 */ andi   $t8, $s6, 0x1
/* 0CA4 */ beqz   $t8, .LCB0
/* 0CA8 */ nop
/* 0CAC */ addiu  $t8, $t8, -0x2
.LCB0:
/* 0CB0 */ or     $s6, $t8, $zero
/* 0CB4 */ lw     $t5, 0x44($s5)
.LCB8:
/* 0CB8 */ lwc1   $f10, 0x0($s1)
/* 0CBC */ lwc1   $f8, 0x4($s1)
/* 0CC0 */ mtc1   $t5, $f16
/* 0CC4 */ addiu  $a0, $sp, 0xCC
/* 0CC8 */ addiu  $a1, $sp, 0x94
/* 0CCC */ cvt.s.w $f4, $f16
/* 0CD0 */ mul.s  $f18, $f10, $f4
/* 0CD4 */ lwc1   $f4, 0x8($s1)
/* 0CD8 */ swc1   $f18, 0x94($sp)
/* 0CDC */ lw     $t9, 0x44($s5)
/* 0CE0 */ mtc1   $t9, $f6
/* 0CE4 */ nop
/* 0CE8 */ cvt.s.w $f16, $f6
/* 0CEC */ mul.s  $f10, $f8, $f16
/* 0CF0 */ swc1   $f10, 0x98($sp)
/* 0CF4 */ lw     $t6, 0x44($s5)
/* 0CF8 */ mtc1   $t6, $f18
/* 0CFC */ nop
/* 0D00 */ cvt.s.w $f6, $f18
/* 0D04 */ mul.s  $f8, $f4, $f6
/* 0D08 */ swc1   $f8, 0x9C($sp)
/* 0D0C */ lbu    $t7, 0x15B($s7)
/* 0D10 */ slti   $at, $t7, 0x4
/* 0D14 */ beql   $at, $zero, .LD28
/* 0D18 */ sh     $zero, 0xCC($sp)
/* 0D1C */ b      .LD28
/* 0D20 */ sh     $fp, 0xCC($sp)
/* 0D24 */ sh     $zero, 0xCC($sp)
.LD28:
/* 0D28 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0D2C */ sh     $zero, 0xCE($sp)
/* 0D30 */ sh     $zero, 0xD0($sp)
/* 0D34 */ jalr   $t9
/* 0D38 */ sw     $t0, 0x90($sp)
/* 0D3C */ lw     $gp, 0x6C($sp)
/* 0D40 */ beqz   $s6, .LD58
/* 0D44 */ lw     $t0, 0x90($sp)
/* 0D48 */ lh     $t3, 0x104($sp)
/* 0D4C */ sll    $t4, $t3, 5
/* 0D50 */ b      .LD64
/* 0D54 */ sh     $t4, 0x8($s0)
.LD58:
/* 0D58 */ lh     $t8, 0x106($sp)
/* 0D5C */ sll    $t5, $t8, 5
/* 0D60 */ sh     $t5, 0x8($s0)
.LD64:
/* 0D64 */ bgez   $s2, .LD78
/* 0D68 */ andi   $t9, $s2, 0x1
/* 0D6C */ beqz   $t9, .LD78
/* 0D70 */ nop
/* 0D74 */ addiu  $t9, $t9, -0x2
.LD78:
/* 0D78 */ beqz   $t9, .LD90
/* 0D7C */ lh     $t3, 0x102($sp)
/* 0D80 */ lh     $t6, 0x100($sp)
/* 0D84 */ sll    $t7, $t6, 5
/* 0D88 */ b      .LD98
/* 0D8C */ sh     $t7, 0xA($s0)
.LD90:
/* 0D90 */ sll    $t4, $t3, 5
/* 0D94 */ sh     $t4, 0xA($s0)
.LD98:
/* 0D98 */ lw     $t8, 0x0($t0)
/* 0D9C */ lwc1   $f16, 0x94($sp)
/* 0DA0 */ lui    $at, 0x4F00
/* 0DA4 */ lw     $t5, 0xC0($t8)
/* 0DA8 */ addu   $t9, $t5, $s4
/* 0DAC */ lwc1   $f10, 0x0($t9)
/* 0DB0 */ add.s  $f18, $f16, $f10
/* 0DB4 */ trunc.w.s $f4, $f18
/* 0DB8 */ mfc1   $t7, $f4
/* 0DBC */ nop
/* 0DC0 */ sh     $t7, 0x0($s0)
/* 0DC4 */ lw     $t3, 0x0($t0)
/* 0DC8 */ lwc1   $f6, 0x98($sp)
/* 0DCC */ lw     $t4, 0xC4($t3)
/* 0DD0 */ addu   $t8, $t4, $s4
/* 0DD4 */ lwc1   $f8, 0x0($t8)
/* 0DD8 */ addiu  $t4, $zero, 0x1
/* 0DDC */ add.s  $f16, $f6, $f8
/* 0DE0 */ trunc.w.s $f10, $f16
/* 0DE4 */ mfc1   $t9, $f10
/* 0DE8 */ nop
/* 0DEC */ sh     $t9, 0x2($s0)
/* 0DF0 */ lw     $t6, 0x0($t0)
/* 0DF4 */ lwc1   $f18, 0x9C($sp)
/* 0DF8 */ lw     $t7, 0xC8($t6)
/* 0DFC */ addu   $t3, $t7, $s4
/* 0E00 */ lwc1   $f4, 0x0($t3)
/* 0E04 */ add.s  $f6, $f18, $f4
/* 0E08 */ trunc.w.s $f8, $f6
/* 0E0C */ mfc1   $t8, $f8
/* 0E10 */ nop
/* 0E14 */ sh     $t8, 0x4($s0)
/* 0E18 */ lbu    $t6, 0x74($s5)
/* 0E1C */ lbu    $v0, 0x70($s5)
/* 0E20 */ subu   $t7, $t6, $v0
/* 0E24 */ mtc1   $t7, $f18
/* 0E28 */ sll    $t5, $v0, 16
/* 0E2C */ sra    $t9, $t5, 16
/* 0E30 */ cvt.s.w $f4, $f18
/* 0E34 */ mtc1   $t9, $f16
/* 0E38 */ nop
/* 0E3C */ cvt.s.w $f10, $f16
/* 0E40 */ mul.s  $f6, $f20, $f4
/* 0E44 */ add.s  $f8, $f10, $f6
/* 0E48 */ cfc1   $t3, $31
/* 0E4C */ ctc1   $t4, $31
/* 0E50 */ nop
/* 0E54 */ cvt.w.s $f16, $f8
/* 0E58 */ cfc1   $t4, $31
/* 0E5C */ nop
/* 0E60 */ andi   $t4, $t4, 0x78
/* 0E64 */ beql   $t4, $zero, .LEB4
/* 0E68 */ mfc1   $t4, $f16
/* 0E6C */ mtc1   $at, $f16
/* 0E70 */ addiu  $t4, $zero, 0x1
/* 0E74 */ sub.s  $f16, $f8, $f16
/* 0E78 */ ctc1   $t4, $31
/* 0E7C */ nop
/* 0E80 */ cvt.w.s $f16, $f16
/* 0E84 */ cfc1   $t4, $31
/* 0E88 */ nop
/* 0E8C */ andi   $t4, $t4, 0x78
/* 0E90 */ bnez   $t4, .LEA8
/* 0E94 */ nop
/* 0E98 */ mfc1   $t4, $f16
/* 0E9C */ lui    $at, 0x8000
/* 0EA0 */ b      .LEC0
/* 0EA4 */ or     $t4, $t4, $at
.LEA8:
/* 0EA8 */ b      .LEC0
/* 0EAC */ addiu  $t4, $zero, -0x1
/* 0EB0 */ mfc1   $t4, $f16
.LEB4:
/* 0EB4 */ nop
/* 0EB8 */ bltz   $t4, .LEA8
/* 0EBC */ nop
.LEC0:
/* 0EC0 */ sb     $t4, 0xC($s0)
/* 0EC4 */ lbu    $t9, 0x75($s5)
/* 0EC8 */ lbu    $v1, 0x71($s5)
/* 0ECC */ ctc1   $t3, $31
/* 0ED0 */ addiu  $t3, $zero, 0x1
/* 0ED4 */ subu   $t6, $t9, $v1
/* 0ED8 */ mtc1   $t6, $f10
/* 0EDC */ sll    $t8, $v1, 16
/* 0EE0 */ sra    $t5, $t8, 16
/* 0EE4 */ cvt.s.w $f6, $f10
/* 0EE8 */ mtc1   $t5, $f18
/* 0EEC */ lui    $at, 0x4F00
/* 0EF0 */ cvt.s.w $f4, $f18
/* 0EF4 */ mul.s  $f8, $f20, $f6
/* 0EF8 */ add.s  $f16, $f4, $f8
/* 0EFC */ cfc1   $t7, $31
/* 0F00 */ ctc1   $t3, $31
/* 0F04 */ nop
/* 0F08 */ cvt.w.s $f18, $f16
/* 0F0C */ cfc1   $t3, $31
/* 0F10 */ nop
/* 0F14 */ andi   $t3, $t3, 0x78
/* 0F18 */ beql   $t3, $zero, .LF68
/* 0F1C */ mfc1   $t3, $f18
/* 0F20 */ mtc1   $at, $f18
/* 0F24 */ addiu  $t3, $zero, 0x1
/* 0F28 */ sub.s  $f18, $f16, $f18
/* 0F2C */ ctc1   $t3, $31
/* 0F30 */ nop
/* 0F34 */ cvt.w.s $f18, $f18
/* 0F38 */ cfc1   $t3, $31
/* 0F3C */ nop
/* 0F40 */ andi   $t3, $t3, 0x78
/* 0F44 */ bnez   $t3, .LF5C
/* 0F48 */ nop
/* 0F4C */ mfc1   $t3, $f18
/* 0F50 */ lui    $at, 0x8000
/* 0F54 */ b      .LF74
/* 0F58 */ or     $t3, $t3, $at
.LF5C:
/* 0F5C */ b      .LF74
/* 0F60 */ addiu  $t3, $zero, -0x1
/* 0F64 */ mfc1   $t3, $f18
.LF68:
/* 0F68 */ nop
/* 0F6C */ bltz   $t3, .LF5C
/* 0F70 */ nop
.LF74:
/* 0F74 */ sb     $t3, 0xD($s0)
/* 0F78 */ lbu    $t5, 0x76($s5)
/* 0F7C */ lbu    $a0, 0x72($s5)
/* 0F80 */ ctc1   $t7, $31
/* 0F84 */ addiu  $t7, $zero, 0x1
/* 0F88 */ subu   $t9, $t5, $a0
/* 0F8C */ mtc1   $t9, $f4
/* 0F90 */ sll    $t4, $a0, 16
/* 0F94 */ sra    $t8, $t4, 16
/* 0F98 */ cvt.s.w $f8, $f4
/* 0F9C */ mtc1   $t8, $f10
/* 0FA0 */ lui    $at, 0x4F00
/* 0FA4 */ cvt.s.w $f6, $f10
/* 0FA8 */ mul.s  $f16, $f20, $f8
/* 0FAC */ add.s  $f18, $f6, $f16
/* 0FB0 */ cfc1   $t6, $31
/* 0FB4 */ ctc1   $t7, $31
/* 0FB8 */ nop
/* 0FBC */ cvt.w.s $f10, $f18
/* 0FC0 */ cfc1   $t7, $31
/* 0FC4 */ nop
/* 0FC8 */ andi   $t7, $t7, 0x78
/* 0FCC */ beql   $t7, $zero, .L101C
/* 0FD0 */ mfc1   $t7, $f10
/* 0FD4 */ mtc1   $at, $f10
/* 0FD8 */ addiu  $t7, $zero, 0x1
/* 0FDC */ sub.s  $f10, $f18, $f10
/* 0FE0 */ ctc1   $t7, $31
/* 0FE4 */ nop
/* 0FE8 */ cvt.w.s $f10, $f10
/* 0FEC */ cfc1   $t7, $31
/* 0FF0 */ nop
/* 0FF4 */ andi   $t7, $t7, 0x78
/* 0FF8 */ bnez   $t7, .L1010
/* 0FFC */ nop
/* 1000 */ mfc1   $t7, $f10
/* 1004 */ lui    $at, 0x8000
/* 1008 */ b      .L1028
/* 100C */ or     $t7, $t7, $at
.L1010:
/* 1010 */ b      .L1028
/* 1014 */ addiu  $t7, $zero, -0x1
/* 1018 */ mfc1   $t7, $f10
.L101C:
/* 101C */ nop
/* 1020 */ bltz   $t7, .L1010
/* 1024 */ nop
.L1028:
/* 1028 */ sb     $t7, 0xE($s0)
/* 102C */ sb     $zero, 0xF($s0)
/* 1030 */ lw     $s7, 0x0($t0)
/* 1034 */ lw     $t3, GOT_data($gp)
/* 1038 */ addiu  $s2, $s2, 0x1
/* 103C */ lbu    $s3, 0x15B($s7)
/* 1040 */ addiu  $t3, $t3, %lo(data_1308)
/* 1044 */ ctc1   $t6, $31
/* 1048 */ addu   $t4, $s3, $t3
/* 104C */ lbu    $t8, 0x0($t4)
/* 1050 */ addiu  $s0, $s0, 0x10
/* 1054 */ addiu  $s1, $s1, 0xC
/* 1058 */ slt    $at, $s2, $t8
/* 105C */ bnel   $at, $zero, .LCB8
/* 1060 */ lw     $t5, 0x44($s5)
/* 1064 */ lw     $t5, 0x11C($sp)
.L1068:
/* 1068 */ lw     $t7, 0xF8($sp)
/* 106C */ addiu  $s4, $s4, 0x4
/* 1070 */ addiu  $t9, $t5, 0x1
/* 1074 */ sw     $t9, 0x11C($sp)
/* 1078 */ lbu    $t6, 0x153($s7)
/* 107C */ add.s  $f20, $f20, $f22
/* 1080 */ multu  $t6, $t7
/* 1084 */ mflo   $v0
/* 1088 */ addiu  $v0, $v0, 0x1
/* 108C */ slt    $at, $t9, $v0
/* 1090 */ bnez   $at, .LC10
/* 1094 */ nop
/* 1098 */ mtc1   $zero, $f0
/* 109C */ nop
.L10A0:
/* 10A0 */ lw     $t3, 0x120($sp)
/* 10A4 */ addiu  $t4, $t3, 0x1
/* 10A8 */ blez   $t4, .LBEC
/* 10AC */ sw     $t4, 0x120($sp)
/* 10B0 */ lw     $v0, 0x124($s7)
/* 10B4 */ andi   $t8, $v0, 0x8000
/* 10B8 */ beqz   $t8, .L123C
/* 10BC */ sll    $t9, $v0, 14
/* 10C0 */ lw     $t5, GOT_data($gp)
/* 10C4 */ lbu    $t5, %lo(data_1324)($t5)
/* 10C8 */ bnez   $t5, .L123C
/* 10CC */ nop
/* 10D0 */ swc1   $f24, 0xD4($sp)
/* 10D4 */ sh     $zero, 0xD0($sp)
/* 10D8 */ sh     $zero, 0xCE($sp)
/* 10DC */ sh     $zero, 0xCC($sp)
/* 10E0 */ sw     $zero, 0x11C($sp)
/* 10E4 */ lw     $t6, 0x124($s7)
/* 10E8 */ lw     $t3, 0xF8($sp)
/* 10EC */ or     $s4, $zero, $zero
/* 10F0 */ andi   $t7, $t6, 0x1
/* 10F4 */ beqz   $t7, .L1128
/* 10F8 */ lui    $s0, 0x20
/* 10FC */ lw     $a0, 0xB0($s7)
/* 1100 */ lwc1   $f4, 0xF8($s7)
/* 1104 */ lwc1   $f6, 0xFC($s7)
/* 1108 */ lwc1   $f18, 0x100($s7)
/* 110C */ lwc1   $f8, 0x18($a0)
/* 1110 */ lwc1   $f16, 0x1C($a0)
/* 1114 */ lwc1   $f10, 0x20($a0)
/* 1118 */ add.s  $f20, $f4, $f8
/* 111C */ add.s  $f22, $f6, $f16
/* 1120 */ b      .L1134
/* 1124 */ add.s  $f24, $f18, $f10
.L1128:
/* 1128 */ lwc1   $f20, 0xF8($s7)
/* 112C */ lwc1   $f22, 0xFC($s7)
/* 1130 */ lwc1   $f24, 0x100($s7)
.L1134:
/* 1134 */ lbu    $t9, 0x153($s7)
/* 1138 */ ori    $s0, $s0, 0x1
/* 113C */ multu  $t9, $t3
/* 1140 */ mflo   $t4
/* 1144 */ addiu  $t8, $t4, -0x2
/* 1148 */ blezl  $t8, .L1368
/* 114C */ sw     $zero, 0xBC($s7)
/* 1150 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 1154 */ lw     $t5, 0xC0($s7)
.L1158:
/* 1158 */ or     $v0, $zero, $zero
/* 115C */ addu   $t6, $t5, $s4
/* 1160 */ lwc1   $f4, 0x0($t6)
/* 1164 */ add.s  $f8, $f4, $f20
/* 1168 */ swc1   $f8, 0xD8($sp)
/* 116C */ lw     $t7, 0xC4($s7)
/* 1170 */ addu   $t9, $t7, $s4
/* 1174 */ lwc1   $f6, 0x0($t9)
/* 1178 */ add.s  $f16, $f6, $f22
/* 117C */ swc1   $f16, 0xDC($sp)
/* 1180 */ lw     $t3, 0xC8($s7)
/* 1184 */ addu   $t4, $t3, $s4
/* 1188 */ lwc1   $f18, 0x0($t4)
/* 118C */ add.s  $f10, $f18, $f24
/* 1190 */ swc1   $f10, 0xE0($sp)
/* 1194 */ lbu    $v1, 0x157($s7)
/* 1198 */ blezl  $v1, .L1208
/* 119C */ lw     $t7, 0x11C($sp)
/* 11A0 */ lw     $a0, 0xB0($s7)
.L11A4:
/* 11A4 */ addiu  $t8, $zero, -0x1
/* 11A8 */ beql   $a0, $zero, .L11F8
/* 11AC */ addiu  $v0, $v0, 0x1
/* 11B0 */ lbu    $a1, 0x156($s7)
/* 11B4 */ lw     $t5, 0x0($s1)
/* 11B8 */ sw     $t0, 0x90($sp)
/* 11BC */ sw     $v0, 0x120($sp)
/* 11C0 */ sw     $zero, 0x14($sp)
/* 11C4 */ sw     $t8, 0x10($sp)
/* 11C8 */ lw     $t6, 0x0($t5)
/* 11CC */ addiu  $a2, $sp, 0xCC
/* 11D0 */ or     $a3, $s0, $zero
/* 11D4 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 11D8 */ jalr   $t9
/* 11DC */ nop
/* 11E0 */ lw     $t0, 0x90($sp)
/* 11E4 */ lw     $gp, 0x6C($sp)
/* 11E8 */ lw     $v0, 0x120($sp)
/* 11EC */ lw     $s7, 0x0($t0)
/* 11F0 */ lbu    $v1, 0x157($s7)
/* 11F4 */ addiu  $v0, $v0, 0x1
.L11F8:
/* 11F8 */ slt    $at, $v0, $v1
/* 11FC */ bnel   $at, $zero, .L11A4
/* 1200 */ lw     $a0, 0xB0($s7)
/* 1204 */ lw     $t7, 0x11C($sp)
.L1208:
/* 1208 */ lw     $t8, 0xF8($sp)
/* 120C */ addiu  $s4, $s4, 0xC
/* 1210 */ addiu  $t3, $t7, 0x3
/* 1214 */ sw     $t3, 0x11C($sp)
/* 1218 */ lbu    $t4, 0x153($s7)
/* 121C */ multu  $t4, $t8
/* 1220 */ mflo   $t5
/* 1224 */ addiu  $t6, $t5, -0x2
/* 1228 */ slt    $at, $t3, $t6
/* 122C */ bnel   $at, $zero, .L1158
/* 1230 */ lw     $t5, 0xC0($s7)
/* 1234 */ b      .L1368
/* 1238 */ sw     $zero, 0xBC($s7)
.L123C:
/* 123C */ bgezl  $t9, .L1368
/* 1240 */ sw     $zero, 0xBC($s7)
/* 1244 */ lw     $t7, GOT_data($gp)
/* 1248 */ lbu    $t7, %lo(data_1324)($t7)
/* 124C */ bnel   $t7, $zero, .L1368
/* 1250 */ sw     $zero, 0xBC($s7)
/* 1254 */ swc1   $f24, 0xD4($sp)
/* 1258 */ sh     $zero, 0xD0($sp)
/* 125C */ sh     $zero, 0xCE($sp)
/* 1260 */ sh     $zero, 0xCC($sp)
/* 1264 */ lw     $t4, 0x124($s7)
/* 1268 */ lui    $s0, 0x20
/* 126C */ ori    $s0, $s0, 0x1
/* 1270 */ andi   $t8, $t4, 0x1
/* 1274 */ beql   $t8, $zero, .L12B4
/* 1278 */ lwc1   $f20, 0xF8($s7)
/* 127C */ lw     $a0, 0xB0($s7)
/* 1280 */ beql   $a0, $zero, .L12B4
/* 1284 */ lwc1   $f20, 0xF8($s7)
/* 1288 */ lwc1   $f4, 0xF8($s7)
/* 128C */ lwc1   $f8, 0x18($a0)
/* 1290 */ lwc1   $f6, 0xFC($s7)
/* 1294 */ lwc1   $f16, 0x1C($a0)
/* 1298 */ lwc1   $f18, 0x100($s7)
/* 129C */ lwc1   $f10, 0x20($a0)
/* 12A0 */ add.s  $f20, $f4, $f8
/* 12A4 */ add.s  $f22, $f6, $f16
/* 12A8 */ b      .L12BC
/* 12AC */ add.s  $f24, $f18, $f10
/* 12B0 */ lwc1   $f20, 0xF8($s7)
.L12B4:
/* 12B4 */ lwc1   $f22, 0xFC($s7)
/* 12B8 */ lwc1   $f24, 0x100($s7)
.L12BC:
/* 12BC */ lw     $t5, 0xC0($s7)
/* 12C0 */ or     $v0, $zero, $zero
/* 12C4 */ lwc1   $f4, 0x0($t5)
/* 12C8 */ add.s  $f8, $f4, $f20
/* 12CC */ swc1   $f8, 0xD8($sp)
/* 12D0 */ lw     $t3, 0xC4($s7)
/* 12D4 */ lwc1   $f6, 0x0($t3)
/* 12D8 */ add.s  $f16, $f6, $f22
/* 12DC */ swc1   $f16, 0xDC($sp)
/* 12E0 */ lw     $t6, 0xC8($s7)
/* 12E4 */ lwc1   $f18, 0x0($t6)
/* 12E8 */ add.s  $f10, $f18, $f24
/* 12EC */ swc1   $f10, 0xE0($sp)
/* 12F0 */ lbu    $v1, 0x157($s7)
/* 12F4 */ blezl  $v1, .L1368
/* 12F8 */ sw     $zero, 0xBC($s7)
/* 12FC */ lw     $s1, GOT_gDLL_partfx($gp)
/* 1300 */ lw     $a0, 0xB0($s7)
.L1304:
/* 1304 */ addiu  $t9, $zero, -0x1
/* 1308 */ beql   $a0, $zero, .L1358
/* 130C */ addiu  $v0, $v0, 0x1
/* 1310 */ lbu    $a1, 0x156($s7)
/* 1314 */ lw     $t7, 0x0($s1)
/* 1318 */ sw     $t0, 0x90($sp)
/* 131C */ sw     $v0, 0x120($sp)
/* 1320 */ sw     $zero, 0x14($sp)
/* 1324 */ sw     $t9, 0x10($sp)
/* 1328 */ lw     $t4, 0x0($t7)
/* 132C */ addiu  $a2, $sp, 0xCC
/* 1330 */ or     $a3, $s0, $zero
/* 1334 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1338 */ jalr   $t9
/* 133C */ nop
/* 1340 */ lw     $t0, 0x90($sp)
/* 1344 */ lw     $gp, 0x6C($sp)
/* 1348 */ lw     $v0, 0x120($sp)
/* 134C */ lw     $s7, 0x0($t0)
/* 1350 */ lbu    $v1, 0x157($s7)
/* 1354 */ addiu  $v0, $v0, 0x1
.L1358:
/* 1358 */ slt    $at, $v0, $v1
/* 135C */ bnel   $at, $zero, .L1304
/* 1360 */ lw     $a0, 0xB0($s7)
/* 1364 */ sw     $zero, 0xBC($s7)
.L1368:
/* 1368 */ lw     $s7, 0x0($t0)
/* 136C */ lw     $t8, 0x124($s7)
/* 1370 */ or     $a0, $s7, $zero
/* 1374 */ sll    $t5, $t8, 13
/* 1378 */ bgezl  $t5, .L13A8
/* 137C */ lhu    $t3, 0x60($s5)
/* 1380 */ lw     $t9, GOT_text($gp)
/* 1384 */ or     $a1, $zero, $zero
/* 1388 */ addiu  $a2, $s7, 0xEC
/* 138C */ addiu  $t9, $t9, %lo(projgfxUpdateLight)
/* 1390 */ jalr   $t9
/* 1394 */ sw     $t0, 0x90($sp)
/* 1398 */ lw     $t0, 0x90($sp)
/* 139C */ lw     $gp, 0x6C($sp)
/* 13A0 */ lw     $s7, 0x0($t0)
/* 13A4 */ lhu    $t3, 0x60($s5)
.L13A8:
/* 13A8 */ sh     $t3, 0x14A($s7)
/* 13AC */ lw     $t7, 0x0($t0)
/* 13B0 */ lbu    $t6, 0x6E($s5)
/* 13B4 */ sb     $t6, 0x158($t7)
/* 13B8 */ lw     $t9, 0x0($t0)
/* 13BC */ lbu    $t4, 0x6F($s5)
/* 13C0 */ sb     $t4, 0x159($t9)
/* 13C4 */ lw     $t8, 0x0($t0)
/* 13C8 */ sb     $zero, 0x15A($t8)
/* 13CC */ lw     $s7, 0x0($t0)
/* 13D0 */ lw     $t5, 0x124($s7)
/* 13D4 */ sll    $t3, $t5, 12
/* 13D8 */ bgezl  $t3, .L1428
/* 13DC */ lh     $v0, 0x148($s7)
/* 13E0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 13E4 */ lhu    $a1, 0x14A($s7)
/* 13E8 */ sw     $t0, 0x90($sp)
/* 13EC */ lw     $t6, 0x0($t6)
/* 13F0 */ sw     $zero, 0x18($sp)
/* 13F4 */ sw     $zero, 0x14($sp)
/* 13F8 */ sw     $zero, 0x10($sp)
/* 13FC */ lw     $t7, 0x0($t6)
/* 1400 */ or     $a0, $zero, $zero
/* 1404 */ addiu  $a2, $zero, 0x7F
/* 1408 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 140C */ or     $a3, $zero, $zero
/* 1410 */ jalr   $t9
/* 1414 */ nop
/* 1418 */ lw     $t0, 0x90($sp)
/* 141C */ lw     $gp, 0x6C($sp)
/* 1420 */ lw     $s7, 0x0($t0)
/* 1424 */ lh     $v0, 0x148($s7)
.L1428:
/* 1428 */ lw     $ra, 0x74($sp)
/* 142C */ ldc1   $f20, 0x30($sp)
/* 1430 */ ldc1   $f22, 0x38($sp)
/* 1434 */ ldc1   $f24, 0x40($sp)
/* 1438 */ lw     $s0, 0x4C($sp)
/* 143C */ lw     $s1, 0x50($sp)
/* 1440 */ lw     $s2, 0x54($sp)
/* 1444 */ lw     $s3, 0x58($sp)
/* 1448 */ lw     $s4, 0x5C($sp)
/* 144C */ lw     $s5, 0x60($sp)
/* 1450 */ lw     $s6, 0x64($sp)
/* 1454 */ lw     $s7, 0x68($sp)
/* 1458 */ lw     $fp, 0x70($sp)
/* 145C */ jr     $ra
/* 1460 */ addiu  $sp, $sp, 0x128

# Per frame: runs along the curve, scrolls, moves and ends the effects.
# export 2
glabel projgfxUpdate
/* 1464 */ lui    $gp, 0x0
/* 1468 */ ori    $gp, $gp, 0x0
/* 146C */ nop
/* 1470 */ addiu  $sp, $sp, -0xC8
/* 1474 */ sw     $ra, 0x54($sp)
/* 1478 */ sw     $fp, 0x50($sp)
/* 147C */ sw     $gp, 0x4C($sp)
/* 1480 */ sw     $s7, 0x48($sp)
/* 1484 */ sw     $s6, 0x44($sp)
/* 1488 */ sw     $s5, 0x40($sp)
/* 148C */ sw     $s4, 0x3C($sp)
/* 1490 */ sw     $s3, 0x38($sp)
/* 1494 */ sw     $s2, 0x34($sp)
/* 1498 */ sw     $s1, 0x30($sp)
/* 149C */ sw     $s0, 0x2C($sp)
/* 14A0 */ sdc1   $f20, 0x20($sp)
/* 14A4 */ sw     $a0, 0xC8($sp)
/* 14A8 */ sw     $a1, 0xCC($sp)
/* 14AC */ lw     $s4, GOT_bss($gp)
/* 14B0 */ lw     $s5, GOT_data($gp)
/* 14B4 */ lui    $at, 0x3F80
/* 14B8 */ mtc1   $at, $f20
/* 14BC */ or     $s3, $zero, $zero
/* 14C0 */ addiu  $fp, $sp, 0x88
/* 14C4 */ addiu  $s7, $zero, 0x1
/* 14C8 */ addiu  $s6, $zero, 0xFF
/* 14CC */ addiu  $s4, $s4, %lo(bss_0)
/* 14D0 */ addiu  $s5, $s5, %lo(data_1308)
.L14D4:
/* 14D4 */ lw     $s1, 0x0($s4)
/* 14D8 */ sw     $s3, 0xBC($sp)
/* 14DC */ beql   $s1, $zero, .L2BA4
/* 14E0 */ addiu  $s3, $s3, 0x1
/* 14E4 */ lh     $t6, 0x148($s1)
/* 14E8 */ lw     $t7, 0xCC($sp)
/* 14EC */ bltzl  $t6, .L2BA4
/* 14F0 */ addiu  $s3, $s3, 0x1
/* 14F4 */ beql   $t7, $zero, .L150C
/* 14F8 */ lh     $t9, 0x142($s1)
/* 14FC */ lw     $t8, 0xB4($s1)
/* 1500 */ bnel   $t7, $t8, .L2BA4
/* 1504 */ addiu  $s3, $s3, 0x1
/* 1508 */ lh     $t9, 0x142($s1)
.L150C:
/* 150C */ lb     $t4, 0x150($s1)
/* 1510 */ addiu  $t1, $zero, 0x1
/* 1514 */ or     $t2, $zero, $zero
/* 1518 */ addu   $t5, $t9, $t4
/* 151C */ sh     $t5, 0x142($s1)
/* 1520 */ lw     $s1, 0x0($s4)
/* 1524 */ or     $t0, $zero, $zero
/* 1528 */ or     $v1, $zero, $zero
/* 152C */ lw     $t6, 0xB8($s1)
/* 1530 */ lh     $a0, 0x142($s1)
/* 1534 */ lbu    $v0, 0x0($t6)
/* 1538 */ sll    $t7, $v0, 1
/* 153C */ addiu  $t8, $t7, -0x1
/* 1540 */ slt    $at, $a0, $t8
/* 1544 */ bnez   $at, .L1564
/* 1548 */ addiu  $t9, $v0, -0x1
/* 154C */ sh     $t9, 0x142($s1)
/* 1550 */ lw     $s1, 0x0($s4)
/* 1554 */ lw     $t4, 0xB8($s1)
/* 1558 */ lh     $a0, 0x142($s1)
/* 155C */ b      .L1584
/* 1560 */ lbu    $v0, 0x0($t4)
.L1564:
/* 1564 */ slti   $at, $a0, 0x2
/* 1568 */ beqz   $at, .L1584
/* 156C */ addiu  $t5, $v0, -0x1
/* 1570 */ sh     $t5, 0x142($s1)
/* 1574 */ lw     $s1, 0x0($s4)
/* 1578 */ lw     $t6, 0xB8($s1)
/* 157C */ lh     $a0, 0x142($s1)
/* 1580 */ lbu    $v0, 0x0($t6)
.L1584:
/* 1584 */ subu   $t7, $a0, $v0
/* 1588 */ addiu  $t8, $t7, 0x1
/* 158C */ sh     $t8, 0x140($s1)
/* 1590 */ lw     $s1, 0x0($s4)
/* 1594 */ lh     $t9, 0x146($s1)
/* 1598 */ lb     $t4, 0x151($s1)
/* 159C */ addu   $t5, $t9, $t4
/* 15A0 */ sh     $t5, 0x146($s1)
/* 15A4 */ lw     $s1, 0x0($s4)
/* 15A8 */ lw     $t6, 0xB8($s1)
/* 15AC */ lh     $t3, 0x146($s1)
/* 15B0 */ lbu    $a1, 0x1($t6)
/* 15B4 */ sll    $t7, $a1, 1
/* 15B8 */ addiu  $t8, $t7, -0x1
/* 15BC */ slt    $at, $t3, $t8
/* 15C0 */ bnez   $at, .L15E0
/* 15C4 */ addiu  $t9, $a1, -0x1
/* 15C8 */ sh     $t9, 0x146($s1)
/* 15CC */ lw     $s1, 0x0($s4)
/* 15D0 */ lw     $t4, 0xB8($s1)
/* 15D4 */ lh     $t3, 0x146($s1)
/* 15D8 */ b      .L15FC
/* 15DC */ lbu    $a1, 0x1($t4)
.L15E0:
/* 15E0 */ bgtz   $t3, .L15FC
/* 15E4 */ addiu  $t5, $a1, -0x1
/* 15E8 */ sh     $t5, 0x146($s1)
/* 15EC */ lw     $s1, 0x0($s4)
/* 15F0 */ lw     $t6, 0xB8($s1)
/* 15F4 */ lh     $t3, 0x146($s1)
/* 15F8 */ lbu    $a1, 0x1($t6)
.L15FC:
/* 15FC */ subu   $t7, $t3, $a1
/* 1600 */ addiu  $t8, $t7, 0x1
/* 1604 */ sh     $t8, 0x144($s1)
/* 1608 */ lw     $s1, 0x0($s4)
/* 160C */ lw     $t8, 0xBC($sp)
/* 1610 */ lbu    $t9, 0x15B($s1)
/* 1614 */ lbu    $t6, 0x153($s1)
/* 1618 */ lh     $a2, 0x140($s1)
/* 161C */ addu   $t4, $s5, $t9
/* 1620 */ lbu    $t5, 0x0($t4)
/* 1624 */ lh     $a3, 0x142($s1)
/* 1628 */ lh     $a0, 0x144($s1)
/* 162C */ multu  $t5, $t6
/* 1630 */ lw     $v0, 0xA8($s1)
/* 1634 */ mflo   $t7
/* 1638 */ blezl  $t7, .L1750
/* 163C */ lw     $t8, 0x124($s1)
/* 1640 */ lw     $t4, GOT_bss($gp)
/* 1644 */ sll    $t9, $t8, 2
/* 1648 */ addiu  $t4, $t4, %lo(bss_0)
/* 164C */ addu   $s0, $t9, $t4
/* 1650 */ lbu    $t5, 0x15B($s1)
.L1654:
/* 1654 */ addu   $t6, $s5, $t5
/* 1658 */ lbu    $t7, 0x0($t6)
/* 165C */ blezl  $t7, .L1720
/* 1660 */ lw     $a1, 0x0($s0)
/* 1664 */ bgez   $t0, .L1678
/* 1668 */ andi   $a1, $t0, 0x1
/* 166C */ beqz   $a1, .L1678
/* 1670 */ nop
/* 1674 */ addiu  $a1, $a1, -0x2
.L1678:
/* 1678 */ bgez   $v1, .L168C
/* 167C */ andi   $t8, $v1, 0x1
/* 1680 */ beqz   $t8, .L168C
/* 1684 */ nop
/* 1688 */ addiu  $t8, $t8, -0x2
.L168C:
/* 168C */ beqz   $t8, .L16A0
/* 1690 */ sll    $t4, $a3, 5
/* 1694 */ sll    $t9, $a2, 5
/* 1698 */ b      .L16A4
/* 169C */ sh     $t9, 0xA($v0)
.L16A0:
/* 16A0 */ sh     $t4, 0xA($v0)
.L16A4:
/* 16A4 */ beql   $a1, $zero, .L16D4
/* 16A8 */ lw     $t5, 0x0($s4)
/* 16AC */ lw     $t5, 0x0($s4)
/* 16B0 */ lw     $t6, 0xB8($t5)
/* 16B4 */ lbu    $t7, 0x0($t6)
/* 16B8 */ multu  $t7, $t0
/* 16BC */ mflo   $t8
/* 16C0 */ addu   $t9, $t8, $a0
/* 16C4 */ sll    $t4, $t9, 5
/* 16C8 */ b      .L16F0
/* 16CC */ sh     $t4, 0x8($v0)
/* 16D0 */ lw     $t5, 0x0($s4)
.L16D4:
/* 16D4 */ lw     $t6, 0xB8($t5)
/* 16D8 */ lbu    $t7, 0x0($t6)
/* 16DC */ multu  $t7, $t0
/* 16E0 */ mflo   $t8
/* 16E4 */ addu   $t9, $t8, $a0
/* 16E8 */ sll    $t4, $t9, 5
/* 16EC */ sh     $t4, 0x8($v0)
.L16F0:
/* 16F0 */ lw     $t5, 0x0($s0)
/* 16F4 */ addiu  $v1, $v1, 0x1
/* 16F8 */ addiu  $v0, $v0, 0x10
/* 16FC */ lbu    $t6, 0x15B($t5)
/* 1700 */ addu   $t7, $s5, $t6
/* 1704 */ lbu    $t8, 0x0($t7)
/* 1708 */ slt    $at, $v1, $t8
/* 170C */ bnez   $at, .L1678
/* 1710 */ nop
/* 1714 */ lw     $s1, 0x0($s4)
/* 1718 */ or     $v1, $zero, $zero
/* 171C */ lw     $a1, 0x0($s0)
.L1720:
/* 1720 */ addiu  $t0, $t0, 0x1
/* 1724 */ lbu    $t9, 0x15B($a1)
/* 1728 */ lbu    $t6, 0x153($a1)
/* 172C */ addu   $t4, $s5, $t9
/* 1730 */ lbu    $t5, 0x0($t4)
/* 1734 */ multu  $t5, $t6
/* 1738 */ mflo   $t7
/* 173C */ slt    $at, $t0, $t7
/* 1740 */ bnel   $at, $zero, .L1654
/* 1744 */ lbu    $t5, 0x15B($s1)
/* 1748 */ or     $t0, $zero, $zero
/* 174C */ lw     $t8, 0x124($s1)
.L1750:
/* 1750 */ andi   $t9, $t8, 0x1000
/* 1754 */ beql   $t9, $zero, .L179C
/* 1758 */ lwc1   $f0, 0xDC($s1)
/* 175C */ lh     $t4, 0xF0($s1)
/* 1760 */ lh     $t5, 0x12E($s1)
/* 1764 */ addu   $t6, $t4, $t5
/* 1768 */ sh     $t6, 0xF0($s1)
/* 176C */ lw     $s1, 0x0($s4)
/* 1770 */ lh     $t7, 0xEE($s1)
/* 1774 */ lh     $t8, 0x130($s1)
/* 1778 */ addu   $t9, $t7, $t8
/* 177C */ sh     $t9, 0xEE($s1)
/* 1780 */ lw     $s1, 0x0($s4)
/* 1784 */ lh     $t4, 0xEC($s1)
/* 1788 */ lh     $t5, 0x132($s1)
/* 178C */ addu   $t6, $t4, $t5
/* 1790 */ sh     $t6, 0xEC($s1)
/* 1794 */ lw     $s1, 0x0($s4)
/* 1798 */ lwc1   $f0, 0xDC($s1)
.L179C:
/* 179C */ lbu    $t7, 0x15B($s1)
/* 17A0 */ lw     $a0, 0xA8($s1)
/* 17A4 */ trunc.w.s $f4, $f0
/* 17A8 */ addu   $t8, $s5, $t7
/* 17AC */ lbu    $a3, 0x0($t8)
/* 17B0 */ lw     $t7, 0xBC($sp)
/* 17B4 */ mfc1   $t4, $f4
/* 17B8 */ or     $v0, $a0, $zero
/* 17BC */ or     $a1, $a3, $zero
/* 17C0 */ sll    $t5, $t4, 16
/* 17C4 */ sra    $t6, $t5, 16
/* 17C8 */ blezl  $t6, .L1878
/* 17CC */ mtc1   $a3, $f10
/* 17D0 */ lw     $t9, GOT_bss($gp)
/* 17D4 */ sll    $t8, $t7, 2
/* 17D8 */ addiu  $t9, $t9, %lo(bss_0)
/* 17DC */ addu   $s0, $t8, $t9
.L17E0:
/* 17E0 */ lw     $t4, GOT_data($gp)
/* 17E4 */ lbu    $t4, %lo(data_1320)($t4)
/* 17E8 */ bnel   $t4, $zero, .L1840
/* 17EC */ lw     $t5, 0x0($s0)
/* 17F0 */ blezl  $a1, .L1840
/* 17F4 */ lw     $t5, 0x0($s0)
/* 17F8 */ sb     $zero, 0xF($v0)
.L17FC:
/* 17FC */ lw     $t5, 0x0($s0)
/* 1800 */ lw     $s1, 0x0($s4)
/* 1804 */ addiu  $v1, $v1, 0x1
/* 1808 */ lbu    $t6, 0x15B($t5)
/* 180C */ addiu  $v0, $v0, 0x10
/* 1810 */ lw     $a0, 0xA8($s1)
/* 1814 */ addu   $t7, $s5, $t6
/* 1818 */ lbu    $t8, 0x0($t7)
/* 181C */ slt    $at, $v1, $t8
/* 1820 */ bnel   $at, $zero, .L17FC
/* 1824 */ sb     $zero, 0xF($v0)
/* 1828 */ lbu    $t9, 0x15B($s1)
/* 182C */ or     $v1, $zero, $zero
/* 1830 */ addu   $t4, $s5, $t9
/* 1834 */ lbu    $a3, 0x0($t4)
/* 1838 */ or     $a1, $a3, $zero
/* 183C */ lw     $t5, 0x0($s0)
.L1840:
/* 1840 */ addiu  $t0, $t0, 0x1
/* 1844 */ lwc1   $f6, 0xDC($t5)
/* 1848 */ trunc.w.s $f8, $f6
/* 184C */ mfc1   $t7, $f8
/* 1850 */ nop
/* 1854 */ sll    $t8, $t7, 16
/* 1858 */ sra    $t9, $t8, 16
/* 185C */ slt    $at, $t0, $t9
/* 1860 */ bnez   $at, .L17E0
/* 1864 */ nop
/* 1868 */ or     $t0, $zero, $zero
/* 186C */ lwc1   $f0, 0xDC($s1)
/* 1870 */ or     $v0, $a0, $zero
/* 1874 */ mtc1   $a3, $f10
.L1878:
/* 1878 */ bgez   $a3, .L1890
/* 187C */ cvt.s.w $f16, $f10
/* 1880 */ lui    $at, 0x4F80
/* 1884 */ mtc1   $at, $f18
/* 1888 */ nop
/* 188C */ add.s  $f16, $f16, $f18
.L1890:
/* 1890 */ mul.s  $f4, $f0, $f16
/* 1894 */ lwc1   $f2, 0xD8($s1)
/* 1898 */ sub.s  $f8, $f2, $f0
/* 189C */ trunc.w.s $f6, $f4
/* 18A0 */ trunc.w.s $f10, $f8
/* 18A4 */ mfc1   $t5, $f6
/* 18A8 */ mfc1   $t4, $f10
/* 18AC */ sll    $t6, $t5, 16
/* 18B0 */ sra    $t7, $t6, 16
/* 18B4 */ sll    $t5, $t4, 16
/* 18B8 */ sra    $t6, $t5, 16
/* 18BC */ multu  $a1, $t6
/* 18C0 */ sll    $t8, $t7, 4
/* 18C4 */ addu   $v0, $v0, $t8
/* 18C8 */ mflo   $a2
/* 18CC */ blezl  $a2, .L1A24
/* 18D0 */ trunc.w.s $f8, $f2
/* 18D4 */ lw     $t7, 0x124($s1)
.L18D8:
/* 18D8 */ andi   $t8, $t7, 0x80
/* 18DC */ beqz   $t8, .L197C
/* 18E0 */ nop
/* 18E4 */ blez   $a1, .L1A0C
/* 18E8 */ lw     $t9, 0xBC($sp)
/* 18EC */ lw     $t5, GOT_bss($gp)
/* 18F0 */ sll    $t4, $t9, 2
/* 18F4 */ addiu  $t5, $t5, %lo(bss_0)
/* 18F8 */ addu   $s0, $t4, $t5
.L18FC:
/* 18FC */ beql   $t1, $zero, .L1910
/* 1900 */ lw     $t8, 0x0($s0)
/* 1904 */ sb     $s6, 0xF($v0)
/* 1908 */ lw     $s1, 0x0($s4)
/* 190C */ lw     $t8, 0x0($s0)
.L1910:
/* 1910 */ addiu  $v1, $v1, 0x1
/* 1914 */ subu   $t1, $s7, $t1
/* 1918 */ lbu    $t9, 0x15B($t8)
/* 191C */ sll    $t6, $t1, 16
/* 1920 */ addiu  $v0, $v0, 0x10
/* 1924 */ addu   $t4, $s5, $t9
/* 1928 */ lbu    $t5, 0x0($t4)
/* 192C */ sra    $t1, $t6, 16
/* 1930 */ slt    $at, $v1, $t5
/* 1934 */ bnez   $at, .L18FC
/* 1938 */ nop
/* 193C */ lwc1   $f2, 0xD8($s1)
/* 1940 */ lwc1   $f0, 0xDC($s1)
/* 1944 */ lbu    $t6, 0x15B($s1)
/* 1948 */ or     $v1, $zero, $zero
/* 194C */ sub.s  $f18, $f2, $f0
/* 1950 */ addu   $t7, $s5, $t6
/* 1954 */ lbu    $a1, 0x0($t7)
/* 1958 */ trunc.w.s $f16, $f18
/* 195C */ mfc1   $t9, $f16
/* 1960 */ nop
/* 1964 */ sll    $t4, $t9, 16
/* 1968 */ sra    $t5, $t4, 16
/* 196C */ multu  $a1, $t5
/* 1970 */ mflo   $a2
/* 1974 */ b      .L1A10
/* 1978 */ addu   $t0, $t0, $a1
.L197C:
/* 197C */ blez   $a1, .L1A0C
/* 1980 */ lw     $t6, 0xBC($sp)
/* 1984 */ lw     $t8, GOT_bss($gp)
/* 1988 */ sll    $t7, $t6, 2
/* 198C */ addiu  $t8, $t8, %lo(bss_0)
/* 1990 */ addu   $s0, $t7, $t8
/* 1994 */ sb     $s6, 0xF($v0)
.L1998:
/* 1998 */ lw     $t5, 0x0($s0)
/* 199C */ addiu  $v1, $v1, 0x1
/* 19A0 */ addiu  $t2, $t2, 0x1
/* 19A4 */ lbu    $t6, 0x15B($t5)
/* 19A8 */ sll    $t9, $t2, 16
/* 19AC */ sra    $t2, $t9, 16
/* 19B0 */ addu   $t7, $s5, $t6
/* 19B4 */ lbu    $t8, 0x0($t7)
/* 19B8 */ addiu  $v0, $v0, 0x10
/* 19BC */ slt    $at, $v1, $t8
/* 19C0 */ bnel   $at, $zero, .L1998
/* 19C4 */ sb     $s6, 0xF($v0)
/* 19C8 */ lw     $s1, 0x0($s4)
/* 19CC */ or     $v1, $zero, $zero
/* 19D0 */ lwc1   $f2, 0xD8($s1)
/* 19D4 */ lwc1   $f0, 0xDC($s1)
/* 19D8 */ lbu    $t9, 0x15B($s1)
/* 19DC */ sub.s  $f4, $f2, $f0
/* 19E0 */ addu   $t4, $s5, $t9
/* 19E4 */ lbu    $a1, 0x0($t4)
/* 19E8 */ trunc.w.s $f6, $f4
/* 19EC */ mfc1   $t6, $f6
/* 19F0 */ nop
/* 19F4 */ sll    $t7, $t6, 16
/* 19F8 */ sra    $t8, $t7, 16
/* 19FC */ multu  $a1, $t8
/* 1A00 */ mflo   $a2
/* 1A04 */ nop
/* 1A08 */ nop
.L1A0C:
/* 1A0C */ addu   $t0, $t0, $a1
.L1A10:
/* 1A10 */ slt    $at, $t0, $a2
/* 1A14 */ bnel   $at, $zero, .L18D8
/* 1A18 */ lw     $t7, 0x124($s1)
/* 1A1C */ lw     $a0, 0xA8($s1)
/* 1A20 */ trunc.w.s $f8, $f2
.L1A24:
/* 1A24 */ mfc1   $a2, $f8
/* 1A28 */ nop
/* 1A2C */ sll    $t4, $a2, 16
/* 1A30 */ sra    $a2, $t4, 16
/* 1A34 */ multu  $a2, $a1
/* 1A38 */ mtc1   $a2, $f10
/* 1A3C */ nop
/* 1A40 */ cvt.s.w $f18, $f10
/* 1A44 */ mflo   $t6
/* 1A48 */ sll    $t7, $t6, 4
/* 1A4C */ addu   $v0, $a0, $t7
/* 1A50 */ blez   $a1, .L1AD0
/* 1A54 */ sub.s  $f12, $f2, $f18
/* 1A58 */ lui    $at, 0x437F
/* 1A5C */ mtc1   $at, $f16
/* 1A60 */ lw     $t8, 0xBC($sp)
/* 1A64 */ lw     $t4, GOT_bss($gp)
/* 1A68 */ mul.s  $f4, $f16, $f12
/* 1A6C */ sll    $t9, $t8, 2
/* 1A70 */ addiu  $t4, $t4, %lo(bss_0)
/* 1A74 */ addu   $s0, $t9, $t4
/* 1A78 */ trunc.w.s $f6, $f4
/* 1A7C */ mfc1   $a0, $f6
/* 1A80 */ nop
/* 1A84 */ sll    $t6, $a0, 16
/* 1A88 */ sra    $a0, $t6, 16
/* 1A8C */ sb     $a0, 0xF($v0)
.L1A90:
/* 1A90 */ lw     $t8, 0x0($s0)
/* 1A94 */ addiu  $v1, $v1, 0x1
/* 1A98 */ addiu  $v0, $v0, 0x10
/* 1A9C */ lbu    $t9, 0x15B($t8)
/* 1AA0 */ addu   $t4, $s5, $t9
/* 1AA4 */ lbu    $t5, 0x0($t4)
/* 1AA8 */ slt    $at, $v1, $t5
/* 1AAC */ bnel   $at, $zero, .L1A90
/* 1AB0 */ sb     $a0, 0xF($v0)
/* 1AB4 */ lw     $s1, 0x0($s4)
/* 1AB8 */ or     $v1, $zero, $zero
/* 1ABC */ lbu    $t6, 0x15B($s1)
/* 1AC0 */ lw     $a0, 0xA8($s1)
/* 1AC4 */ lwc1   $f0, 0xDC($s1)
/* 1AC8 */ addu   $t7, $s5, $t6
/* 1ACC */ lbu    $a1, 0x0($t7)
.L1AD0:
/* 1AD0 */ trunc.w.s $f8, $f0
/* 1AD4 */ mfc1   $a2, $f8
/* 1AD8 */ nop
/* 1ADC */ sll    $t9, $a2, 16
/* 1AE0 */ sra    $a2, $t9, 16
/* 1AE4 */ multu  $a2, $a1
/* 1AE8 */ mtc1   $a2, $f10
/* 1AEC */ nop
/* 1AF0 */ cvt.s.w $f18, $f10
/* 1AF4 */ mflo   $t5
/* 1AF8 */ sll    $t6, $t5, 4
/* 1AFC */ addu   $v0, $a0, $t6
/* 1B00 */ blez   $a1, .L1B84
/* 1B04 */ sub.s  $f12, $f0, $f18
/* 1B08 */ lui    $at, 0x437F
/* 1B0C */ mtc1   $at, $f16
/* 1B10 */ lw     $t7, 0xBC($sp)
/* 1B14 */ lw     $t9, GOT_bss($gp)
/* 1B18 */ mul.s  $f4, $f16, $f12
/* 1B1C */ sll    $t8, $t7, 2
/* 1B20 */ addiu  $t9, $t9, %lo(bss_0)
/* 1B24 */ addu   $s0, $t8, $t9
/* 1B28 */ addiu  $t8, $zero, 0xFF
/* 1B2C */ trunc.w.s $f6, $f4
/* 1B30 */ mfc1   $t5, $f6
/* 1B34 */ nop
/* 1B38 */ sll    $t6, $t5, 16
/* 1B3C */ sra    $t7, $t6, 16
/* 1B40 */ subu   $a0, $t8, $t7
/* 1B44 */ sb     $a0, 0xF($v0)
.L1B48:
/* 1B48 */ lw     $t9, 0x0($s0)
/* 1B4C */ addiu  $v1, $v1, 0x1
/* 1B50 */ addiu  $v0, $v0, 0x10
/* 1B54 */ lbu    $t4, 0x15B($t9)
/* 1B58 */ addu   $t5, $s5, $t4
/* 1B5C */ lbu    $t6, 0x0($t5)
/* 1B60 */ slt    $at, $v1, $t6
/* 1B64 */ bnel   $at, $zero, .L1B48
/* 1B68 */ sb     $a0, 0xF($v0)
/* 1B6C */ lw     $s1, 0x0($s4)
/* 1B70 */ or     $v1, $zero, $zero
/* 1B74 */ lbu    $t8, 0x15B($s1)
/* 1B78 */ lw     $a0, 0xA8($s1)
/* 1B7C */ addu   $t7, $s5, $t8
/* 1B80 */ lbu    $a1, 0x0($t7)
.L1B84:
/* 1B84 */ blez   $a1, .L1BE0
/* 1B88 */ or     $v0, $a0, $zero
/* 1B8C */ lw     $t9, 0xBC($sp)
/* 1B90 */ lw     $t5, GOT_bss($gp)
/* 1B94 */ sll    $t4, $t9, 2
/* 1B98 */ addiu  $t5, $t5, %lo(bss_0)
/* 1B9C */ addu   $s0, $t4, $t5
/* 1BA0 */ sb     $zero, 0xF($v0)
.L1BA4:
/* 1BA4 */ lw     $t6, 0x0($s0)
/* 1BA8 */ addiu  $v1, $v1, 0x1
/* 1BAC */ addiu  $v0, $v0, 0x10
/* 1BB0 */ lbu    $t8, 0x15B($t6)
/* 1BB4 */ addu   $t7, $s5, $t8
/* 1BB8 */ lbu    $t9, 0x0($t7)
/* 1BBC */ slt    $at, $v1, $t9
/* 1BC0 */ bnel   $at, $zero, .L1BA4
/* 1BC4 */ sb     $zero, 0xF($v0)
/* 1BC8 */ lw     $s1, 0x0($s4)
/* 1BCC */ or     $v1, $zero, $zero
/* 1BD0 */ lbu    $t4, 0x15B($s1)
/* 1BD4 */ lw     $v0, 0xA8($s1)
/* 1BD8 */ addu   $t5, $s5, $t4
/* 1BDC */ lbu    $a1, 0x0($t5)
.L1BE0:
/* 1BE0 */ sll    $t6, $a1, 3
/* 1BE4 */ addu   $t6, $t6, $a1
/* 1BE8 */ sll    $t8, $t6, 4
/* 1BEC */ blez   $a1, .L1C34
/* 1BF0 */ addu   $v0, $v0, $t8
/* 1BF4 */ lw     $t7, 0xBC($sp)
/* 1BF8 */ lw     $t4, GOT_bss($gp)
/* 1BFC */ sll    $t9, $t7, 2
/* 1C00 */ addiu  $t4, $t4, %lo(bss_0)
/* 1C04 */ addu   $s0, $t9, $t4
/* 1C08 */ sb     $zero, 0xF($v0)
.L1C0C:
/* 1C0C */ lw     $t5, 0x0($s0)
/* 1C10 */ addiu  $v1, $v1, 0x1
/* 1C14 */ addiu  $v0, $v0, 0x10
/* 1C18 */ lbu    $t6, 0x15B($t5)
/* 1C1C */ addu   $t8, $s5, $t6
/* 1C20 */ lbu    $t7, 0x0($t8)
/* 1C24 */ slt    $at, $v1, $t7
/* 1C28 */ bnel   $at, $zero, .L1C0C
/* 1C2C */ sb     $zero, 0xF($v0)
/* 1C30 */ lw     $s1, 0x0($s4)
.L1C34:
/* 1C34 */ swc1   $f20, 0x90($sp)
/* 1C38 */ sh     $zero, 0x8C($sp)
/* 1C3C */ sh     $zero, 0x88($sp)
/* 1C40 */ sh     $zero, 0x8A($sp)
/* 1C44 */ lbu    $t9, 0x155($s1)
/* 1C48 */ lwc1   $f2, 0xD8($s1)
/* 1C4C */ mtc1   $t9, $f8
/* 1C50 */ bgez   $t9, .L1C68
/* 1C54 */ cvt.s.w $f10, $f8
/* 1C58 */ lui    $at, 0x4F80
/* 1C5C */ mtc1   $at, $f18
/* 1C60 */ nop
/* 1C64 */ add.s  $f10, $f10, $f18
.L1C68:
/* 1C68 */ c.le.s $f10, $f2
/* 1C6C */ nop
/* 1C70 */ bc1fl  .L23F4
/* 1C74 */ lwc1   $f10, 0xE0($s1)
/* 1C78 */ lbu    $t5, 0x15B($s1)
/* 1C7C */ lh     $t4, 0x13C($s1)
/* 1C80 */ addu   $t6, $s5, $t5
/* 1C84 */ lbu    $t8, 0x0($t6)
/* 1C88 */ addiu  $t5, $zero, 0x1
/* 1C8C */ div    $zero, $t4, $t8
/* 1C90 */ mflo   $v0
/* 1C94 */ sltu   $t7, $zero, $v0
/* 1C98 */ bnez   $t8, .L1CA4
/* 1C9C */ nop
/* 1CA0 */ break  7
.L1CA4:
/* 1CA4 */ addiu  $at, $zero, -0x1
/* 1CA8 */ bne    $t8, $at, .L1CBC
/* 1CAC */ lui    $at, 0x8000
/* 1CB0 */ bne    $t4, $at, .L1CBC
/* 1CB4 */ nop
/* 1CB8 */ break  6
.L1CBC:
/* 1CBC */ or     $v0, $t7, $zero
/* 1CC0 */ beql   $t7, $zero, .L1CD8
/* 1CC4 */ mtc1   $v0, $f16
/* 1CC8 */ lbu    $v0, 0x15A($s1)
/* 1CCC */ sltiu  $t9, $v0, 0x1
/* 1CD0 */ or     $v0, $t9, $zero
/* 1CD4 */ mtc1   $v0, $f16
.L1CD8:
/* 1CD8 */ nop
/* 1CDC */ cvt.s.w $f4, $f16
/* 1CE0 */ c.le.s $f4, $f2
/* 1CE4 */ nop
/* 1CE8 */ bc1fl  .L2200
/* 1CEC */ lbu    $t4, 0x15B($s1)
/* 1CF0 */ sb     $t5, 0x15A($s1)
/* 1CF4 */ lw     $s1, 0x0($s4)
/* 1CF8 */ lw     $t6, 0x124($s1)
/* 1CFC */ andi   $t4, $t6, 0x1
/* 1D00 */ beql   $t4, $zero, .L1D94
/* 1D04 */ lbu    $t8, 0x153($s1)
/* 1D08 */ lbu    $t8, 0x153($s1)
/* 1D0C */ lbu    $t7, 0x154($s1)
/* 1D10 */ lw     $t6, 0xC0($s1)
/* 1D14 */ lwc1   $f8, 0xF8($s1)
/* 1D18 */ multu  $t8, $t7
/* 1D1C */ mflo   $t9
/* 1D20 */ sll    $t5, $t9, 2
/* 1D24 */ addu   $t4, $t6, $t5
/* 1D28 */ lwc1   $f6, 0x0($t4)
/* 1D2C */ add.s  $f18, $f6, $f8
/* 1D30 */ swc1   $f18, 0x94($sp)
/* 1D34 */ lbu    $t7, 0x154($s1)
/* 1D38 */ lbu    $t8, 0x153($s1)
/* 1D3C */ lw     $t5, 0xC4($s1)
/* 1D40 */ lwc1   $f16, 0xFC($s1)
/* 1D44 */ multu  $t8, $t7
/* 1D48 */ mflo   $t9
/* 1D4C */ sll    $t6, $t9, 2
/* 1D50 */ addu   $t4, $t5, $t6
/* 1D54 */ lwc1   $f10, 0x0($t4)
/* 1D58 */ add.s  $f4, $f10, $f16
/* 1D5C */ swc1   $f4, 0x98($sp)
/* 1D60 */ lbu    $t7, 0x154($s1)
/* 1D64 */ lbu    $t8, 0x153($s1)
/* 1D68 */ lw     $t6, 0xC8($s1)
/* 1D6C */ lwc1   $f8, 0x100($s1)
/* 1D70 */ multu  $t8, $t7
/* 1D74 */ mflo   $t9
/* 1D78 */ sll    $t5, $t9, 2
/* 1D7C */ addu   $t4, $t6, $t5
/* 1D80 */ lwc1   $f6, 0x0($t4)
/* 1D84 */ add.s  $f18, $f6, $f8
/* 1D88 */ b      .L1E38
/* 1D8C */ swc1   $f18, 0x9C($sp)
/* 1D90 */ lbu    $t8, 0x153($s1)
.L1D94:
/* 1D94 */ lbu    $t7, 0x154($s1)
/* 1D98 */ lw     $t5, 0xC0($s1)
/* 1D9C */ lwc1   $f16, 0xF8($s1)
/* 1DA0 */ multu  $t8, $t7
/* 1DA4 */ lw     $t8, 0xB0($s1)
/* 1DA8 */ lwc1   $f4, 0x18($t8)
/* 1DAC */ add.s  $f6, $f16, $f4
/* 1DB0 */ mflo   $t9
/* 1DB4 */ sll    $t6, $t9, 2
/* 1DB8 */ addu   $t4, $t5, $t6
/* 1DBC */ lwc1   $f10, -0x4($t4)
/* 1DC0 */ add.s  $f8, $f10, $f6
/* 1DC4 */ swc1   $f8, 0x94($sp)
/* 1DC8 */ lbu    $t9, 0x154($s1)
/* 1DCC */ lbu    $t7, 0x153($s1)
/* 1DD0 */ lwc1   $f16, 0xFC($s1)
/* 1DD4 */ lw     $t4, 0xC4($s1)
/* 1DD8 */ multu  $t7, $t9
/* 1DDC */ lw     $t7, 0xB0($s1)
/* 1DE0 */ lwc1   $f4, 0x1C($t7)
/* 1DE4 */ add.s  $f10, $f16, $f4
/* 1DE8 */ mflo   $t5
/* 1DEC */ sll    $t6, $t5, 2
/* 1DF0 */ addu   $t8, $t4, $t6
/* 1DF4 */ lwc1   $f18, -0x4($t8)
/* 1DF8 */ add.s  $f6, $f18, $f10
/* 1DFC */ swc1   $f6, 0x98($sp)
/* 1E00 */ lbu    $t5, 0x154($s1)
/* 1E04 */ lbu    $t9, 0x153($s1)
/* 1E08 */ lwc1   $f16, 0x100($s1)
/* 1E0C */ lw     $t8, 0xC8($s1)
/* 1E10 */ multu  $t9, $t5
/* 1E14 */ lw     $t9, 0xB0($s1)
/* 1E18 */ lwc1   $f4, 0x20($t9)
/* 1E1C */ add.s  $f18, $f16, $f4
/* 1E20 */ mflo   $t4
/* 1E24 */ sll    $t6, $t4, 2
/* 1E28 */ addu   $t7, $t8, $t6
/* 1E2C */ lwc1   $f8, -0x4($t7)
/* 1E30 */ add.s  $f10, $f8, $f18
/* 1E34 */ swc1   $f10, 0x9C($sp)
.L1E38:
/* 1E38 */ lw     $a0, 0xB0($s1)
/* 1E3C */ beql   $a0, $zero, .L1E6C
/* 1E40 */ lh     $t9, 0xEC($s1)
/* 1E44 */ lh     $t5, 0x0($a0)
/* 1E48 */ sh     $t5, 0x88($sp)
/* 1E4C */ lw     $t4, 0xB0($s1)
/* 1E50 */ lh     $t8, 0x2($t4)
/* 1E54 */ sh     $t8, 0x8A($sp)
/* 1E58 */ lw     $t6, 0xB0($s1)
/* 1E5C */ lh     $t7, 0x4($t6)
/* 1E60 */ b      .L1E80
/* 1E64 */ sh     $t7, 0x8C($sp)
/* 1E68 */ lh     $t9, 0xEC($s1)
.L1E6C:
/* 1E6C */ sh     $t9, 0x88($sp)
/* 1E70 */ lh     $t5, 0xEE($s1)
/* 1E74 */ sh     $t5, 0x8A($sp)
/* 1E78 */ lh     $t4, 0xF0($s1)
/* 1E7C */ sh     $t4, 0x8C($sp)
.L1E80:
/* 1E80 */ lw     $v1, 0x124($s1)
/* 1E84 */ andi   $t8, $v1, 0x4000
/* 1E88 */ beql   $t8, $zero, .L1F2C
/* 1E8C */ sll    $t8, $v1, 10
/* 1E90 */ lw     $t6, GOT_data($gp)
/* 1E94 */ lbu    $t6, %lo(data_1324)($t6)
/* 1E98 */ bnel   $t6, $zero, .L1F2C
/* 1E9C */ sll    $t8, $v1, 10
/* 1EA0 */ lbu    $t7, 0x157($s1)
/* 1EA4 */ or     $s2, $zero, $zero
/* 1EA8 */ lw     $t9, 0xBC($sp)
/* 1EAC */ blezl  $t7, .L1F2C
/* 1EB0 */ sll    $t8, $v1, 10
/* 1EB4 */ lw     $t4, GOT_bss($gp)
/* 1EB8 */ sll    $t5, $t9, 2
/* 1EBC */ addiu  $t4, $t4, %lo(bss_0)
/* 1EC0 */ addu   $s0, $t5, $t4
/* 1EC4 */ lw     $a0, 0xB0($s1)
.L1EC8:
/* 1EC8 */ beql   $a0, $zero, .L1F10
/* 1ECC */ lw     $t5, 0x0($s0)
/* 1ED0 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 1ED4 */ lbu    $a1, 0x156($s1)
/* 1ED8 */ addiu  $t8, $zero, -0x1
/* 1EDC */ lw     $t6, 0x0($t6)
/* 1EE0 */ sw     $t8, 0x10($sp)
/* 1EE4 */ sw     $zero, 0x14($sp)
/* 1EE8 */ lw     $t7, 0x0($t6)
/* 1EEC */ lui    $a3, 0x20
/* 1EF0 */ ori    $a3, $a3, 0x1
/* 1EF4 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1EF8 */ or     $a2, $fp, $zero
/* 1EFC */ jalr   $t9
/* 1F00 */ nop
/* 1F04 */ lw     $gp, 0x4C($sp)
/* 1F08 */ lw     $s1, 0x0($s4)
/* 1F0C */ lw     $t5, 0x0($s0)
.L1F10:
/* 1F10 */ addiu  $s2, $s2, 0x1
/* 1F14 */ lbu    $t4, 0x157($t5)
/* 1F18 */ slt    $at, $s2, $t4
/* 1F1C */ bnel   $at, $zero, .L1EC8
/* 1F20 */ lw     $a0, 0xB0($s1)
/* 1F24 */ lw     $v1, 0x124($s1)
/* 1F28 */ sll    $t8, $v1, 10
.L1F2C:
/* 1F2C */ bgez   $t8, .L1FFC
/* 1F30 */ lui    $at, 0x2000
/* 1F34 */ lw     $t6, GOT_data($gp)
/* 1F38 */ lbu    $t6, %lo(data_1328)($t6)
/* 1F3C */ bnel   $t6, $zero, .L2000
/* 1F40 */ and    $t6, $v1, $at
/* 1F44 */ lbu    $a0, 0x158($s1)
/* 1F48 */ lw     $t9, GOT_dllLoad($gp)
/* 1F4C */ addiu  $a1, $zero, 0x1
/* 1F50 */ addiu  $a0, $a0, 0x1000
/* 1F54 */ andi   $t7, $a0, 0xFFFF
/* 1F58 */ or     $a0, $t7, $zero
/* 1F5C */ jalr   $t9
/* 1F60 */ or     $s2, $zero, $zero
/* 1F64 */ lw     $t9, 0x0($s4)
/* 1F68 */ lw     $gp, 0x4C($sp)
/* 1F6C */ or     $s1, $v0, $zero
/* 1F70 */ lbu    $t5, 0x159($t9)
/* 1F74 */ lw     $t4, 0xBC($sp)
/* 1F78 */ blez   $t5, .L1FDC
/* 1F7C */ nop
/* 1F80 */ lw     $t6, GOT_bss($gp)
/* 1F84 */ sll    $t8, $t4, 2
/* 1F88 */ addiu  $t6, $t6, %lo(bss_0)
/* 1F8C */ addu   $s0, $t8, $t6
/* 1F90 */ lw     $t7, 0x0($s4)
.L1F94:
/* 1F94 */ addiu  $t9, $zero, -0x1
/* 1F98 */ or     $a0, $zero, $zero
/* 1F9C */ lbu    $a1, 0x158($t7)
/* 1FA0 */ sw     $zero, 0x14($sp)
/* 1FA4 */ sw     $t9, 0x10($sp)
/* 1FA8 */ lw     $t5, 0x0($s1)
/* 1FAC */ or     $a2, $fp, $zero
/* 1FB0 */ addiu  $a3, $zero, 0x1
/* 1FB4 */ lw     $t9, 0x4($t5)
/* 1FB8 */ jalr   $t9
/* 1FBC */ nop
/* 1FC0 */ lw     $t4, 0x0($s0)
/* 1FC4 */ addiu  $s2, $s2, 0x1
/* 1FC8 */ lw     $gp, 0x4C($sp)
/* 1FCC */ lbu    $t8, 0x159($t4)
/* 1FD0 */ slt    $at, $s2, $t8
/* 1FD4 */ bnel   $at, $zero, .L1F94
/* 1FD8 */ lw     $t7, 0x0($s4)
.L1FDC:
/* 1FDC */ lw     $t9, GOT_dllFree($gp)
/* 1FE0 */ or     $a0, $s1, $zero
/* 1FE4 */ jalr   $t9
/* 1FE8 */ nop
/* 1FEC */ lw     $s1, 0x0($s4)
/* 1FF0 */ lw     $gp, 0x4C($sp)
/* 1FF4 */ b      .L20D4
/* 1FF8 */ lw     $v1, 0x124($s1)
.L1FFC:
/* 1FFC */ and    $t6, $v1, $at
.L2000:
/* 2000 */ beql   $t6, $zero, .L20D8
/* 2004 */ sll    $t5, $v1, 9
/* 2008 */ lw     $t7, GOT_data($gp)
/* 200C */ lbu    $t7, %lo(data_1328)($t7)
/* 2010 */ bnel   $t7, $zero, .L20D8
/* 2014 */ sll    $t5, $v1, 9
/* 2018 */ lbu    $a0, 0x158($s1)
/* 201C */ lw     $t9, GOT_dllLoad($gp)
/* 2020 */ addiu  $a1, $zero, 0x1
/* 2024 */ addiu  $a0, $a0, 0x2000
/* 2028 */ andi   $t5, $a0, 0xFFFF
/* 202C */ or     $a0, $t5, $zero
/* 2030 */ jalr   $t9
/* 2034 */ or     $s2, $zero, $zero
/* 2038 */ lw     $t9, 0x0($s4)
/* 203C */ lw     $gp, 0x4C($sp)
/* 2040 */ or     $s1, $v0, $zero
/* 2044 */ lbu    $t4, 0x159($t9)
/* 2048 */ lw     $t8, 0xBC($sp)
/* 204C */ blez   $t4, .L20B8
/* 2050 */ nop
/* 2054 */ lw     $t7, GOT_bss($gp)
/* 2058 */ sll    $t6, $t8, 2
/* 205C */ addiu  $t7, $t7, %lo(bss_0)
/* 2060 */ addu   $s0, $t6, $t7
/* 2064 */ lw     $t9, 0x0($s4)
.L2068:
/* 2068 */ addiu  $t5, $zero, -0x1
/* 206C */ sw     $t5, 0x10($sp)
/* 2070 */ lbu    $t4, 0x158($t9)
/* 2074 */ sw     $zero, 0x18($sp)
/* 2078 */ or     $a0, $zero, $zero
/* 207C */ sw     $t4, 0x14($sp)
/* 2080 */ lw     $t8, 0x0($s1)
/* 2084 */ or     $a1, $zero, $zero
/* 2088 */ or     $a2, $fp, $zero
/* 208C */ lw     $t9, 0x4($t8)
/* 2090 */ addiu  $a3, $zero, 0x1
/* 2094 */ jalr   $t9
/* 2098 */ nop
/* 209C */ lw     $t6, 0x0($s0)
/* 20A0 */ addiu  $s2, $s2, 0x1
/* 20A4 */ lw     $gp, 0x4C($sp)
/* 20A8 */ lbu    $t7, 0x159($t6)
/* 20AC */ slt    $at, $s2, $t7
/* 20B0 */ bnel   $at, $zero, .L2068
/* 20B4 */ lw     $t9, 0x0($s4)
.L20B8:
/* 20B8 */ lw     $t9, GOT_dllFree($gp)
/* 20BC */ or     $a0, $s1, $zero
/* 20C0 */ jalr   $t9
/* 20C4 */ nop
/* 20C8 */ lw     $s1, 0x0($s4)
/* 20CC */ lw     $gp, 0x4C($sp)
/* 20D0 */ lw     $v1, 0x124($s1)
.L20D4:
/* 20D4 */ sll    $t5, $v1, 9
.L20D8:
/* 20D8 */ bgezl  $t5, .L2164
/* 20DC */ sh     $zero, 0x88($sp)
/* 20E0 */ lw     $t4, GOT_data($gp)
/* 20E4 */ lbu    $t4, %lo(data_1328)($t4)
/* 20E8 */ bnel   $t4, $zero, .L2164
/* 20EC */ sh     $zero, 0x88($sp)
/* 20F0 */ lw     $a0, 0xAC($s1)
/* 20F4 */ beql   $a0, $zero, .L2164
/* 20F8 */ sh     $zero, 0x88($sp)
/* 20FC */ beql   $a0, $zero, .L2164
/* 2100 */ sh     $zero, 0x88($sp)
/* 2104 */ lwc1   $f6, 0x94($sp)
/* 2108 */ swc1   $f6, 0x18($a0)
/* 210C */ lw     $t8, 0x0($s4)
/* 2110 */ lwc1   $f16, 0x98($sp)
/* 2114 */ lw     $t9, 0xAC($t8)
/* 2118 */ swc1   $f16, 0x1C($t9)
/* 211C */ lw     $t6, 0x0($s4)
/* 2120 */ lwc1   $f4, 0x9C($sp)
/* 2124 */ lw     $t7, 0xAC($t6)
/* 2128 */ swc1   $f4, 0x20($t7)
/* 212C */ lw     $t5, 0x0($s4)
/* 2130 */ lwc1   $f8, 0x94($sp)
/* 2134 */ lw     $t4, 0xAC($t5)
/* 2138 */ swc1   $f8, 0xC($t4)
/* 213C */ lw     $t8, 0x0($s4)
/* 2140 */ lwc1   $f18, 0x98($sp)
/* 2144 */ lw     $t9, 0xAC($t8)
/* 2148 */ swc1   $f18, 0x10($t9)
/* 214C */ lw     $t6, 0x0($s4)
/* 2150 */ lwc1   $f10, 0x9C($sp)
/* 2154 */ lw     $t7, 0xAC($t6)
/* 2158 */ swc1   $f10, 0x14($t7)
/* 215C */ lw     $s1, 0x0($s4)
/* 2160 */ sh     $zero, 0x88($sp)
.L2164:
/* 2164 */ sh     $zero, 0x8A($sp)
/* 2168 */ sh     $zero, 0x8C($sp)
/* 216C */ lw     $t5, 0x124($s1)
/* 2170 */ lui    $at, 0x80
/* 2174 */ sll    $t4, $t5, 8
/* 2178 */ bgezl  $t4, .L2200
/* 217C */ lbu    $t4, 0x15B($s1)
/* 2180 */ lw     $t8, GOT_data($gp)
/* 2184 */ lbu    $t8, %lo(data_1320)($t8)
/* 2188 */ bnel   $t8, $zero, .L2200
/* 218C */ lbu    $t4, 0x15B($s1)
/* 2190 */ lw     $t9, GOT_objNewPlacement($gp)
/* 2194 */ addiu  $a0, $zero, 0x20
/* 2198 */ addiu  $a1, $zero, 0x66
/* 219C */ jalr   $t9
/* 21A0 */ nop
/* 21A4 */ lwc1   $f6, 0x94($sp)
/* 21A8 */ lw     $gp, 0x4C($sp)
/* 21AC */ addiu  $t9, $zero, 0x23
/* 21B0 */ swc1   $f6, 0x8($v0)
/* 21B4 */ lwc1   $f16, 0x98($sp)
/* 21B8 */ or     $a0, $v0, $zero
/* 21BC */ addiu  $a1, $zero, 0x5
/* 21C0 */ swc1   $f16, 0xC($v0)
/* 21C4 */ lwc1   $f4, 0x9C($sp)
/* 21C8 */ sb     $t9, 0x18($v0)
/* 21CC */ addiu  $a2, $zero, -0x1
/* 21D0 */ swc1   $f4, 0x10($v0)
/* 21D4 */ lw     $t6, 0x0($s4)
/* 21D8 */ addiu  $a3, $zero, -0x1
/* 21DC */ lbu    $t7, 0x15C($t6)
/* 21E0 */ sb     $t7, 0x19($v0)
/* 21E4 */ lw     $t9, GOT_objSetupObject($gp)
/* 21E8 */ sw     $zero, 0x10($sp)
/* 21EC */ jalr   $t9
/* 21F0 */ nop
/* 21F4 */ lw     $gp, 0x4C($sp)
/* 21F8 */ lw     $s1, 0x0($s4)
/* 21FC */ lbu    $t4, 0x15B($s1)
.L2200:
/* 2200 */ lh     $t5, 0x13C($s1)
/* 2204 */ lwc1   $f8, 0xDC($s1)
/* 2208 */ addu   $t8, $s5, $t4
/* 220C */ lbu    $t9, 0x0($t8)
/* 2210 */ div    $zero, $t5, $t9
/* 2214 */ mflo   $t6
/* 2218 */ mtc1   $t6, $f18
/* 221C */ bnez   $t9, .L2228
/* 2220 */ nop
/* 2224 */ break  7
.L2228:
/* 2228 */ addiu  $at, $zero, -0x1
/* 222C */ bne    $t9, $at, .L2240
/* 2230 */ lui    $at, 0x8000
/* 2234 */ bne    $t5, $at, .L2240
/* 2238 */ nop
/* 223C */ break  6
.L2240:
/* 2240 */ cvt.s.w $f10, $f18
/* 2244 */ c.le.s $f10, $f8
/* 2248 */ nop
/* 224C */ bc1fl  .L22B4
/* 2250 */ lwc1   $f4, 0xDC($s1)
/* 2254 */ mtc1   $zero, $f6
/* 2258 */ mtc1   $zero, $f16
/* 225C */ swc1   $f6, 0xDC($s1)
/* 2260 */ lw     $t7, 0x0($s4)
/* 2264 */ swc1   $f16, 0xD8($t7)
/* 2268 */ lw     $t4, 0x0($s4)
/* 226C */ sb     $zero, 0x15A($t4)
/* 2270 */ lw     $s1, 0x0($s4)
/* 2274 */ lh     $t8, 0x13E($s1)
/* 2278 */ addiu  $t5, $t8, -0x1
/* 227C */ sh     $t5, 0x13E($s1)
/* 2280 */ lw     $s1, 0x0($s4)
/* 2284 */ lh     $t9, 0x13E($s1)
/* 2288 */ bgtzl  $t9, .L22B4
/* 228C */ lwc1   $f4, 0xDC($s1)
/* 2290 */ lw     $t9, GOT_text($gp)
/* 2294 */ lbu    $a0, 0x149($s1)
/* 2298 */ or     $a1, $zero, $zero
/* 229C */ addiu  $t9, $t9, %lo(projgfxFree)
/* 22A0 */ jalr   $t9
/* 22A4 */ nop
/* 22A8 */ b      .L2BA0
/* 22AC */ lw     $gp, 0x4C($sp)
/* 22B0 */ lwc1   $f4, 0xDC($s1)
.L22B4:
/* 22B4 */ lwc1   $f18, 0xE0($s1)
/* 22B8 */ add.s  $f8, $f4, $f18
/* 22BC */ swc1   $f8, 0xDC($s1)
/* 22C0 */ lw     $s1, 0x0($s4)
/* 22C4 */ lbu    $t7, 0x15B($s1)
/* 22C8 */ lh     $t6, 0x13C($s1)
/* 22CC */ lwc1   $f6, 0xDC($s1)
/* 22D0 */ addu   $t4, $s5, $t7
/* 22D4 */ lbu    $t8, 0x0($t4)
/* 22D8 */ div    $zero, $t6, $t8
/* 22DC */ mflo   $t5
/* 22E0 */ mtc1   $t5, $f10
/* 22E4 */ bnez   $t8, .L22F0
/* 22E8 */ nop
/* 22EC */ break  7
.L22F0:
/* 22F0 */ addiu  $at, $zero, -0x1
/* 22F4 */ bne    $t8, $at, .L2308
/* 22F8 */ lui    $at, 0x8000
/* 22FC */ bne    $t6, $at, .L2308
/* 2300 */ nop
/* 2304 */ break  6
.L2308:
/* 2308 */ cvt.s.w $f0, $f10
/* 230C */ c.lt.s $f0, $f6
/* 2310 */ nop
/* 2314 */ bc1fl  .L236C
/* 2318 */ lwc1   $f2, 0xD8($s1)
/* 231C */ swc1   $f0, 0xDC($s1)
/* 2320 */ lw     $s1, 0x0($s4)
/* 2324 */ lbu    $t7, 0x15B($s1)
/* 2328 */ lh     $t9, 0x13C($s1)
/* 232C */ addu   $t4, $s5, $t7
/* 2330 */ lbu    $t6, 0x0($t4)
/* 2334 */ div    $zero, $t9, $t6
/* 2338 */ mflo   $t8
/* 233C */ mtc1   $t8, $f16
/* 2340 */ bnez   $t6, .L234C
/* 2344 */ nop
/* 2348 */ break  7
.L234C:
/* 234C */ addiu  $at, $zero, -0x1
/* 2350 */ bne    $t6, $at, .L2364
/* 2354 */ lui    $at, 0x8000
/* 2358 */ bne    $t9, $at, .L2364
/* 235C */ nop
/* 2360 */ break  6
.L2364:
/* 2364 */ cvt.s.w $f0, $f16
/* 2368 */ lwc1   $f2, 0xD8($s1)
.L236C:
/* 236C */ c.lt.s $f2, $f0
/* 2370 */ nop
/* 2374 */ bc1fl  .L23D8
/* 2378 */ c.lt.s $f0, $f2
/* 237C */ lwc1   $f4, 0xE0($s1)
/* 2380 */ add.s  $f18, $f2, $f4
/* 2384 */ swc1   $f18, 0xD8($s1)
/* 2388 */ lw     $s1, 0x0($s4)
/* 238C */ lbu    $t7, 0x15B($s1)
/* 2390 */ lh     $t5, 0x13C($s1)
/* 2394 */ lwc1   $f2, 0xD8($s1)
/* 2398 */ addu   $t4, $s5, $t7
/* 239C */ lbu    $t9, 0x0($t4)
/* 23A0 */ div    $zero, $t5, $t9
/* 23A4 */ mflo   $t6
/* 23A8 */ mtc1   $t6, $f8
/* 23AC */ bnez   $t9, .L23B8
/* 23B0 */ nop
/* 23B4 */ break  7
.L23B8:
/* 23B8 */ addiu  $at, $zero, -0x1
/* 23BC */ bne    $t9, $at, .L23D0
/* 23C0 */ lui    $at, 0x8000
/* 23C4 */ bne    $t5, $at, .L23D0
/* 23C8 */ nop
/* 23CC */ break  6
.L23D0:
/* 23D0 */ cvt.s.w $f0, $f8
/* 23D4 */ c.lt.s $f0, $f2
.L23D8:
/* 23D8 */ nop
/* 23DC */ bc1f   .L2460
/* 23E0 */ nop
/* 23E4 */ swc1   $f0, 0xD8($s1)
/* 23E8 */ b      .L2460
/* 23EC */ lw     $s1, 0x0($s4)
/* 23F0 */ lwc1   $f10, 0xE0($s1)
.L23F4:
/* 23F4 */ add.s  $f6, $f2, $f10
/* 23F8 */ swc1   $f6, 0xD8($s1)
/* 23FC */ lw     $s1, 0x0($s4)
/* 2400 */ lbu    $t7, 0x15B($s1)
/* 2404 */ lh     $t8, 0x13C($s1)
/* 2408 */ lwc1   $f4, 0xD8($s1)
/* 240C */ addu   $t4, $s5, $t7
/* 2410 */ lbu    $t5, 0x0($t4)
/* 2414 */ div    $zero, $t8, $t5
/* 2418 */ mflo   $t9
/* 241C */ mtc1   $t9, $f16
/* 2420 */ bnez   $t5, .L242C
/* 2424 */ nop
/* 2428 */ break  7
.L242C:
/* 242C */ addiu  $at, $zero, -0x1
/* 2430 */ bne    $t5, $at, .L2444
/* 2434 */ lui    $at, 0x8000
/* 2438 */ bne    $t8, $at, .L2444
/* 243C */ nop
/* 2440 */ break  6
.L2444:
/* 2444 */ cvt.s.w $f0, $f16
/* 2448 */ c.lt.s $f0, $f4
/* 244C */ nop
/* 2450 */ bc1f   .L2460
/* 2454 */ nop
/* 2458 */ swc1   $f0, 0xD8($s1)
/* 245C */ lw     $s1, 0x0($s4)
.L2460:
/* 2460 */ lw     $t6, GOT_data($gp)
/* 2464 */ lbu    $t6, %lo(data_1324)($t6)
/* 2468 */ bnel   $t6, $zero, .L2A80
/* 246C */ lw     $t5, 0x124($s1)
/* 2470 */ lw     $v1, 0x124($s1)
/* 2474 */ lui    $at, 0x1
/* 2478 */ sll    $t7, $v1, 15
/* 247C */ bltzl  $t7, .L24A8
/* 2480 */ lwc1   $f2, 0xD8($s1)
/* 2484 */ lui    $at, 0x40
/* 2488 */ and    $t4, $v1, $at
/* 248C */ bnel   $t4, $zero, .L24A8
/* 2490 */ lwc1   $f2, 0xD8($s1)
/* 2494 */ lui    $at, 0x1000
/* 2498 */ and    $t8, $v1, $at
/* 249C */ beql   $t8, $zero, .L2A80
/* 24A0 */ lw     $t5, 0x124($s1)
/* 24A4 */ lwc1   $f2, 0xD8($s1)
.L24A8:
/* 24A8 */ c.le.s $f20, $f2
/* 24AC */ nop
/* 24B0 */ bc1fl  .L2A80
/* 24B4 */ lw     $t5, 0x124($s1)
/* 24B8 */ lbu    $t9, 0x15B($s1)
/* 24BC */ lh     $t5, 0x13C($s1)
/* 24C0 */ lwc1   $f18, 0xE0($s1)
/* 24C4 */ addu   $t6, $s5, $t9
/* 24C8 */ lbu    $t7, 0x0($t6)
/* 24CC */ sub.s  $f0, $f2, $f18
/* 24D0 */ andi   $t8, $v1, 0x1
/* 24D4 */ div    $zero, $t5, $t7
/* 24D8 */ mflo   $t4
/* 24DC */ mtc1   $t4, $f8
/* 24E0 */ bnez   $t7, .L24EC
/* 24E4 */ nop
/* 24E8 */ break  7
.L24EC:
/* 24EC */ addiu  $at, $zero, -0x1
/* 24F0 */ bne    $t7, $at, .L2504
/* 24F4 */ lui    $at, 0x8000
/* 24F8 */ bne    $t5, $at, .L2504
/* 24FC */ nop
/* 2500 */ break  6
.L2504:
/* 2504 */ cvt.s.w $f10, $f8
/* 2508 */ c.le.s $f0, $f10
/* 250C */ nop
/* 2510 */ bc1fl  .L2A80
/* 2514 */ lw     $t5, 0x124($s1)
/* 2518 */ beql   $t8, $zero, .L25D0
/* 251C */ trunc.w.s $f6, $f2
/* 2520 */ trunc.w.s $f6, $f0
/* 2524 */ lw     $t9, 0xC0($s1)
/* 2528 */ lwc1   $f4, 0xF8($s1)
/* 252C */ mfc1   $t5, $f6
/* 2530 */ nop
/* 2534 */ sll    $t7, $t5, 16
/* 2538 */ sra    $t4, $t7, 16
/* 253C */ sll    $t8, $t4, 2
/* 2540 */ addu   $t6, $t9, $t8
/* 2544 */ lwc1   $f16, 0x0($t6)
/* 2548 */ add.s  $f18, $f16, $f4
/* 254C */ swc1   $f18, 0x94($sp)
/* 2550 */ lwc1   $f10, 0xE0($s1)
/* 2554 */ lwc1   $f8, 0xD8($s1)
/* 2558 */ lw     $t6, 0xC4($s1)
/* 255C */ lwc1   $f18, 0xFC($s1)
/* 2560 */ sub.s  $f6, $f8, $f10
/* 2564 */ trunc.w.s $f16, $f6
/* 2568 */ mfc1   $t7, $f16
/* 256C */ nop
/* 2570 */ sll    $t4, $t7, 16
/* 2574 */ sra    $t9, $t4, 16
/* 2578 */ sll    $t8, $t9, 2
/* 257C */ addu   $t5, $t6, $t8
/* 2580 */ lwc1   $f4, 0x0($t5)
/* 2584 */ add.s  $f8, $f4, $f18
/* 2588 */ swc1   $f8, 0x98($sp)
/* 258C */ lwc1   $f6, 0xE0($s1)
/* 2590 */ lwc1   $f10, 0xD8($s1)
/* 2594 */ lw     $t5, 0xC8($s1)
/* 2598 */ lwc1   $f8, 0x100($s1)
/* 259C */ sub.s  $f16, $f10, $f6
/* 25A0 */ trunc.w.s $f4, $f16
/* 25A4 */ mfc1   $t4, $f4
/* 25A8 */ nop
/* 25AC */ sll    $t9, $t4, 16
/* 25B0 */ sra    $t6, $t9, 16
/* 25B4 */ sll    $t8, $t6, 2
/* 25B8 */ addu   $t7, $t5, $t8
/* 25BC */ lwc1   $f18, 0x0($t7)
/* 25C0 */ add.s  $f10, $f18, $f8
/* 25C4 */ b      .L2688
/* 25C8 */ swc1   $f10, 0x9C($sp)
/* 25CC */ trunc.w.s $f6, $f2
.L25D0:
/* 25D0 */ lw     $t4, 0xC0($s1)
/* 25D4 */ lwc1   $f4, 0xF8($s1)
/* 25D8 */ mfc1   $t6, $f6
/* 25DC */ nop
/* 25E0 */ sll    $t5, $t6, 16
/* 25E4 */ lw     $t6, 0xB0($s1)
/* 25E8 */ sra    $t8, $t5, 16
/* 25EC */ sll    $t7, $t8, 2
/* 25F0 */ lwc1   $f18, 0x18($t6)
/* 25F4 */ addu   $t9, $t4, $t7
/* 25F8 */ lwc1   $f16, 0x0($t9)
/* 25FC */ add.s  $f8, $f4, $f18
/* 2600 */ add.s  $f10, $f16, $f8
/* 2604 */ swc1   $f10, 0x94($sp)
/* 2608 */ lwc1   $f6, 0xD8($s1)
/* 260C */ lwc1   $f16, 0xFC($s1)
/* 2610 */ lw     $t5, 0xC4($s1)
/* 2614 */ trunc.w.s $f4, $f6
/* 2618 */ mfc1   $t4, $f4
/* 261C */ nop
/* 2620 */ sll    $t7, $t4, 16
/* 2624 */ lw     $t4, 0xB0($s1)
/* 2628 */ sra    $t9, $t7, 16
/* 262C */ sll    $t6, $t9, 2
/* 2630 */ lwc1   $f8, 0x1C($t4)
/* 2634 */ addu   $t8, $t5, $t6
/* 2638 */ lwc1   $f18, 0x0($t8)
/* 263C */ add.s  $f10, $f16, $f8
/* 2640 */ add.s  $f6, $f18, $f10
/* 2644 */ swc1   $f6, 0x98($sp)
/* 2648 */ lwc1   $f4, 0xD8($s1)
/* 264C */ lwc1   $f18, 0x100($s1)
/* 2650 */ lw     $t7, 0xC8($s1)
/* 2654 */ trunc.w.s $f16, $f4
/* 2658 */ mfc1   $t5, $f16
/* 265C */ nop
/* 2660 */ sll    $t6, $t5, 16
/* 2664 */ lw     $t5, 0xB0($s1)
/* 2668 */ sra    $t8, $t6, 16
/* 266C */ sll    $t4, $t8, 2
/* 2670 */ lwc1   $f10, 0x20($t5)
/* 2674 */ addu   $t9, $t7, $t4
/* 2678 */ lwc1   $f8, 0x0($t9)
/* 267C */ add.s  $f6, $f18, $f10
/* 2680 */ add.s  $f4, $f8, $f6
/* 2684 */ swc1   $f4, 0x9C($sp)
.L2688:
/* 2688 */ lw     $v1, 0x124($s1)
/* 268C */ sll    $t6, $v1, 9
/* 2690 */ bltz   $t6, .L26A0
/* 2694 */ sll    $t8, $v1, 3
/* 2698 */ bgezl  $t8, .L2878
/* 269C */ andi   $t6, $v1, 0x1
.L26A0:
/* 26A0 */ lwc1   $f16, 0xD8($s1)
/* 26A4 */ lwc1   $f18, 0xE0($s1)
/* 26A8 */ sub.s  $f10, $f16, $f18
/* 26AC */ c.lt.s $f10, $f20
/* 26B0 */ nop
/* 26B4 */ bc1fl  .L2764
/* 26B8 */ lw     $a0, 0xAC($s1)
/* 26BC */ lw     $t9, GOT_objNewPlacement($gp)
/* 26C0 */ addiu  $a0, $zero, 0x20
/* 26C4 */ addiu  $a1, $zero, 0x66
/* 26C8 */ jalr   $t9
/* 26CC */ nop
/* 26D0 */ lw     $gp, 0x4C($sp)
/* 26D4 */ addiu  $t7, $zero, 0x10
/* 26D8 */ addiu  $t4, $zero, 0x1E
/* 26DC */ sb     $t7, 0x19($v0)
/* 26E0 */ sb     $t4, 0x18($v0)
/* 26E4 */ lwc1   $f8, 0x94($sp)
/* 26E8 */ or     $a0, $v0, $zero
/* 26EC */ addiu  $t6, $zero, 0x6
/* 26F0 */ swc1   $f8, 0x8($v0)
/* 26F4 */ lwc1   $f6, 0x98($sp)
/* 26F8 */ addiu  $a1, $zero, 0x5
/* 26FC */ swc1   $f6, 0xC($v0)
/* 2700 */ lwc1   $f4, 0x9C($sp)
/* 2704 */ swc1   $f4, 0x10($v0)
/* 2708 */ lw     $t9, 0x0($s4)
/* 270C */ lw     $v1, 0x124($t9)
/* 2710 */ sll    $t5, $v1, 9
/* 2714 */ bgez   $t5, .L2724
/* 2718 */ sll    $t8, $v1, 3
/* 271C */ b      .L2730
/* 2720 */ sb     $t6, 0x1A($v0)
.L2724:
/* 2724 */ bgez   $t8, .L2730
/* 2728 */ addiu  $t7, $zero, 0x5
/* 272C */ sb     $t7, 0x1A($v0)
.L2730:
/* 2730 */ lw     $t9, GOT_objSetupObject($gp)
/* 2734 */ addiu  $a2, $zero, -0x1
/* 2738 */ addiu  $a3, $zero, -0x1
/* 273C */ jalr   $t9
/* 2740 */ sw     $zero, 0x10($sp)
/* 2744 */ lw     $t4, 0x0($s4)
/* 2748 */ lw     $gp, 0x4C($sp)
/* 274C */ sw     $v0, 0xAC($t4)
/* 2750 */ lw     $s1, 0x0($s4)
/* 2754 */ lw     $v1, 0x124($s1)
/* 2758 */ b      .L27D0
/* 275C */ lw     $a0, 0xAC($s1)
/* 2760 */ lw     $a0, 0xAC($s1)
.L2764:
/* 2764 */ lwc1   $f16, 0x94($sp)
/* 2768 */ beqz   $a0, .L27D0
/* 276C */ nop
/* 2770 */ swc1   $f16, 0x18($a0)
/* 2774 */ lw     $t9, 0x0($s4)
/* 2778 */ lwc1   $f18, 0x98($sp)
/* 277C */ lw     $t5, 0xAC($t9)
/* 2780 */ swc1   $f18, 0x1C($t5)
/* 2784 */ lw     $t6, 0x0($s4)
/* 2788 */ lwc1   $f10, 0x9C($sp)
/* 278C */ lw     $t8, 0xAC($t6)
/* 2790 */ swc1   $f10, 0x20($t8)
/* 2794 */ lw     $t7, 0x0($s4)
/* 2798 */ lwc1   $f8, 0x94($sp)
/* 279C */ lw     $t4, 0xAC($t7)
/* 27A0 */ swc1   $f8, 0xC($t4)
/* 27A4 */ lw     $t9, 0x0($s4)
/* 27A8 */ lwc1   $f6, 0x98($sp)
/* 27AC */ lw     $t5, 0xAC($t9)
/* 27B0 */ swc1   $f6, 0x10($t5)
/* 27B4 */ lw     $t6, 0x0($s4)
/* 27B8 */ lwc1   $f4, 0x9C($sp)
/* 27BC */ lw     $t8, 0xAC($t6)
/* 27C0 */ swc1   $f4, 0x14($t8)
/* 27C4 */ lw     $s1, 0x0($s4)
/* 27C8 */ lw     $v1, 0x124($s1)
/* 27CC */ lw     $a0, 0xAC($s1)
.L27D0:
/* 27D0 */ beqz   $a0, .L2874
/* 27D4 */ sll    $t7, $v1, 9
/* 27D8 */ bgez   $t7, .L2828
/* 27DC */ sll    $t8, $v1, 3
/* 27E0 */ lw     $t4, 0xDC($a0)
/* 27E4 */ addiu  $at, $zero, 0xFF
/* 27E8 */ bnel   $t4, $at, .L2878
/* 27EC */ andi   $t6, $v1, 0x1
/* 27F0 */ lw     $t9, GOT_objFreeObject($gp)
/* 27F4 */ jalr   $t9
/* 27F8 */ nop
/* 27FC */ lw     $t9, 0x0($s4)
/* 2800 */ lw     $gp, 0x4C($sp)
/* 2804 */ lui    $at, 0x40
/* 2808 */ sw     $zero, 0xAC($t9)
/* 280C */ lw     $s1, 0x0($s4)
/* 2810 */ lw     $t5, 0x124($s1)
/* 2814 */ xor    $t6, $t5, $at
/* 2818 */ sw     $t6, 0x124($s1)
/* 281C */ lw     $s1, 0x0($s4)
/* 2820 */ b      .L2874
/* 2824 */ lw     $v1, 0x124($s1)
.L2828:
/* 2828 */ bgezl  $t8, .L2878
/* 282C */ andi   $t6, $v1, 0x1
/* 2830 */ lw     $t7, 0xDC($a0)
/* 2834 */ addiu  $at, $zero, 0xFF
/* 2838 */ bnel   $t7, $at, .L2878
/* 283C */ andi   $t6, $v1, 0x1
/* 2840 */ lw     $t9, GOT_objFreeObject($gp)
/* 2844 */ jalr   $t9
/* 2848 */ nop
/* 284C */ lw     $t4, 0x0($s4)
/* 2850 */ lw     $gp, 0x4C($sp)
/* 2854 */ lui    $at, 0x1000
/* 2858 */ sw     $zero, 0xAC($t4)
/* 285C */ lw     $s1, 0x0($s4)
/* 2860 */ lw     $t9, 0x124($s1)
/* 2864 */ xor    $t5, $t9, $at
/* 2868 */ sw     $t5, 0x124($s1)
/* 286C */ lw     $s1, 0x0($s4)
/* 2870 */ lw     $v1, 0x124($s1)
.L2874:
/* 2874 */ andi   $t6, $v1, 0x1
.L2878:
/* 2878 */ beqz   $t6, .L291C
/* 287C */ lwc1   $f2, 0xD8($s1)
/* 2880 */ trunc.w.s $f16, $f2
/* 2884 */ lw     $t8, 0xC0($s1)
/* 2888 */ lwc1   $f10, 0xF8($s1)
/* 288C */ mfc1   $t4, $f16
/* 2890 */ nop
/* 2894 */ sll    $t9, $t4, 16
/* 2898 */ sra    $t5, $t9, 16
/* 289C */ sll    $t6, $t5, 2
/* 28A0 */ addu   $t7, $t8, $t6
/* 28A4 */ lwc1   $f18, -0x4($t7)
/* 28A8 */ add.s  $f8, $f18, $f10
/* 28AC */ swc1   $f8, 0x94($sp)
/* 28B0 */ lwc1   $f6, 0xD8($s1)
/* 28B4 */ lw     $t4, 0xC4($s1)
/* 28B8 */ lwc1   $f18, 0xFC($s1)
/* 28BC */ trunc.w.s $f4, $f6
/* 28C0 */ mfc1   $t5, $f4
/* 28C4 */ nop
/* 28C8 */ sll    $t8, $t5, 16
/* 28CC */ sra    $t6, $t8, 16
/* 28D0 */ sll    $t7, $t6, 2
/* 28D4 */ addu   $t9, $t4, $t7
/* 28D8 */ lwc1   $f16, -0x4($t9)
/* 28DC */ add.s  $f10, $f16, $f18
/* 28E0 */ swc1   $f10, 0x98($sp)
/* 28E4 */ lwc1   $f8, 0xD8($s1)
/* 28E8 */ lw     $t5, 0xC8($s1)
/* 28EC */ lwc1   $f16, 0x100($s1)
/* 28F0 */ trunc.w.s $f6, $f8
/* 28F4 */ mfc1   $t6, $f6
/* 28F8 */ nop
/* 28FC */ sll    $t4, $t6, 16
/* 2900 */ sra    $t7, $t4, 16
/* 2904 */ sll    $t9, $t7, 2
/* 2908 */ addu   $t8, $t5, $t9
/* 290C */ lwc1   $f4, -0x4($t8)
/* 2910 */ add.s  $f18, $f4, $f16
/* 2914 */ b      .L29D8
/* 2918 */ swc1   $f18, 0x9C($sp)
.L291C:
/* 291C */ trunc.w.s $f10, $f2
/* 2920 */ lw     $t6, 0xC0($s1)
/* 2924 */ lwc1   $f6, 0xF8($s1)
/* 2928 */ mfc1   $t7, $f10
/* 292C */ nop
/* 2930 */ sll    $t5, $t7, 16
/* 2934 */ lw     $t7, 0xB0($s1)
/* 2938 */ sra    $t9, $t5, 16
/* 293C */ sll    $t8, $t9, 2
/* 2940 */ lwc1   $f4, 0x18($t7)
/* 2944 */ addu   $t4, $t6, $t8
/* 2948 */ lwc1   $f8, -0x4($t4)
/* 294C */ add.s  $f16, $f6, $f4
/* 2950 */ add.s  $f18, $f8, $f16
/* 2954 */ swc1   $f18, 0x94($sp)
/* 2958 */ lwc1   $f10, 0xD8($s1)
/* 295C */ lwc1   $f8, 0xFC($s1)
/* 2960 */ lw     $t5, 0xC4($s1)
/* 2964 */ trunc.w.s $f6, $f10
/* 2968 */ mfc1   $t6, $f6
/* 296C */ nop
/* 2970 */ sll    $t8, $t6, 16
/* 2974 */ lw     $t6, 0xB0($s1)
/* 2978 */ sra    $t4, $t8, 16
/* 297C */ sll    $t7, $t4, 2
/* 2980 */ lwc1   $f16, 0x1C($t6)
/* 2984 */ addu   $t9, $t5, $t7
/* 2988 */ lwc1   $f4, -0x4($t9)
/* 298C */ add.s  $f18, $f8, $f16
/* 2990 */ add.s  $f10, $f4, $f18
/* 2994 */ swc1   $f10, 0x98($sp)
/* 2998 */ lwc1   $f6, 0xD8($s1)
/* 299C */ lwc1   $f4, 0x100($s1)
/* 29A0 */ lw     $t8, 0xC8($s1)
/* 29A4 */ trunc.w.s $f8, $f6
/* 29A8 */ mfc1   $t5, $f8
/* 29AC */ nop
/* 29B0 */ sll    $t7, $t5, 16
/* 29B4 */ lw     $t5, 0xB0($s1)
/* 29B8 */ sra    $t9, $t7, 16
/* 29BC */ sll    $t6, $t9, 2
/* 29C0 */ lwc1   $f18, 0x20($t5)
/* 29C4 */ addu   $t4, $t8, $t6
/* 29C8 */ lwc1   $f16, -0x4($t4)
/* 29CC */ add.s  $f10, $f4, $f18
/* 29D0 */ add.s  $f6, $f16, $f10
/* 29D4 */ swc1   $f6, 0x9C($sp)
.L29D8:
/* 29D8 */ lw     $t7, 0x124($s1)
/* 29DC */ lui    $at, 0x1
/* 29E0 */ and    $t9, $t7, $at
/* 29E4 */ beql   $t9, $zero, .L2A80
/* 29E8 */ lw     $t5, 0x124($s1)
/* 29EC */ swc1   $f20, 0x90($sp)
/* 29F0 */ sh     $zero, 0x8C($sp)
/* 29F4 */ sh     $zero, 0x8A($sp)
/* 29F8 */ sh     $zero, 0x88($sp)
/* 29FC */ lbu    $t8, 0x157($s1)
/* 2A00 */ or     $s2, $zero, $zero
/* 2A04 */ lw     $t6, 0xBC($sp)
/* 2A08 */ blezl  $t8, .L2A80
/* 2A0C */ lw     $t5, 0x124($s1)
/* 2A10 */ lw     $t5, GOT_bss($gp)
/* 2A14 */ sll    $t4, $t6, 2
/* 2A18 */ addiu  $t5, $t5, %lo(bss_0)
/* 2A1C */ addu   $s0, $t4, $t5
/* 2A20 */ lw     $s1, 0x0($s4)
.L2A24:
/* 2A24 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 2A28 */ addiu  $t7, $zero, -0x1
/* 2A2C */ lw     $a0, 0xB0($s1)
/* 2A30 */ lw     $t9, 0x0($t9)
/* 2A34 */ lbu    $a1, 0x156($s1)
/* 2A38 */ sw     $zero, 0x14($sp)
/* 2A3C */ sw     $t7, 0x10($sp)
/* 2A40 */ lw     $t8, 0x0($t9)
/* 2A44 */ lui    $a3, 0x20
/* 2A48 */ ori    $a3, $a3, 0x1
/* 2A4C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 2A50 */ or     $a2, $fp, $zero
/* 2A54 */ jalr   $t9
/* 2A58 */ nop
/* 2A5C */ lw     $t6, 0x0($s0)
/* 2A60 */ addiu  $s2, $s2, 0x1
/* 2A64 */ lw     $gp, 0x4C($sp)
/* 2A68 */ lbu    $t4, 0x157($t6)
/* 2A6C */ slt    $at, $s2, $t4
/* 2A70 */ bnel   $at, $zero, .L2A24
/* 2A74 */ lw     $s1, 0x0($s4)
/* 2A78 */ lw     $s1, 0x0($s4)
/* 2A7C */ lw     $t5, 0x124($s1)
.L2A80:
/* 2A80 */ lui    $at, 0x4
/* 2A84 */ and    $t7, $t5, $at
/* 2A88 */ beql   $t7, $zero, .L2BA4
/* 2A8C */ addiu  $s3, $s3, 0x1
/* 2A90 */ lwc1   $f2, 0xD8($s1)
/* 2A94 */ c.le.s $f20, $f2
/* 2A98 */ nop
/* 2A9C */ bc1fl  .L2BA4
/* 2AA0 */ addiu  $s3, $s3, 0x1
/* 2AA4 */ lbu    $t9, 0x15B($s1)
/* 2AA8 */ lh     $t8, 0x13C($s1)
/* 2AAC */ addu   $t6, $s5, $t9
/* 2AB0 */ lbu    $t4, 0x0($t6)
/* 2AB4 */ div    $zero, $t8, $t4
/* 2AB8 */ mflo   $t5
/* 2ABC */ mtc1   $t5, $f8
/* 2AC0 */ bnez   $t4, .L2ACC
/* 2AC4 */ nop
/* 2AC8 */ break  7
.L2ACC:
/* 2ACC */ addiu  $at, $zero, -0x1
/* 2AD0 */ bne    $t4, $at, .L2AE4
/* 2AD4 */ lui    $at, 0x8000
/* 2AD8 */ bne    $t8, $at, .L2AE4
/* 2ADC */ nop
/* 2AE0 */ break  6
.L2AE4:
/* 2AE4 */ cvt.s.w $f4, $f8
/* 2AE8 */ c.lt.s $f2, $f4
/* 2AEC */ nop
/* 2AF0 */ bc1fl  .L2BA4
/* 2AF4 */ addiu  $s3, $s3, 0x1
/* 2AF8 */ trunc.w.s $f18, $f2
/* 2AFC */ lw     $t7, 0xC0($s1)
/* 2B00 */ or     $a0, $s1, $zero
/* 2B04 */ or     $a1, $s7, $zero
/* 2B08 */ mfc1   $t6, $f18
/* 2B0C */ or     $a2, $fp, $zero
/* 2B10 */ sll    $t8, $t6, 16
/* 2B14 */ sra    $t4, $t8, 16
/* 2B18 */ sll    $t5, $t4, 2
/* 2B1C */ addu   $t9, $t7, $t5
/* 2B20 */ lwc1   $f16, -0x4($t9)
/* 2B24 */ swc1   $f16, 0x94($sp)
/* 2B28 */ lwc1   $f10, 0xD8($s1)
/* 2B2C */ lw     $t6, 0xC4($s1)
/* 2B30 */ trunc.w.s $f6, $f10
/* 2B34 */ mfc1   $t4, $f6
/* 2B38 */ nop
/* 2B3C */ sll    $t7, $t4, 16
/* 2B40 */ sra    $t5, $t7, 16
/* 2B44 */ sll    $t9, $t5, 2
/* 2B48 */ addu   $t8, $t6, $t9
/* 2B4C */ lwc1   $f8, -0x4($t8)
/* 2B50 */ swc1   $f8, 0x98($sp)
/* 2B54 */ lwc1   $f4, 0xD8($s1)
/* 2B58 */ lw     $t4, 0xC8($s1)
/* 2B5C */ trunc.w.s $f18, $f4
/* 2B60 */ mfc1   $t5, $f18
/* 2B64 */ nop
/* 2B68 */ sll    $t6, $t5, 16
/* 2B6C */ sra    $t9, $t6, 16
/* 2B70 */ sll    $t8, $t9, 2
/* 2B74 */ addu   $t7, $t4, $t8
/* 2B78 */ lwc1   $f16, -0x4($t7)
/* 2B7C */ lw     $t9, GOT_text($gp)
/* 2B80 */ swc1   $f20, 0x90($sp)
/* 2B84 */ sh     $zero, 0x8C($sp)
/* 2B88 */ addiu  $t9, $t9, %lo(projgfxUpdateLight)
/* 2B8C */ sh     $zero, 0x8A($sp)
/* 2B90 */ sh     $zero, 0x88($sp)
/* 2B94 */ jalr   $t9
/* 2B98 */ swc1   $f16, 0x9C($sp)
/* 2B9C */ lw     $gp, 0x4C($sp)
.L2BA0:
/* 2BA0 */ addiu  $s3, $s3, 0x1
.L2BA4:
/* 2BA4 */ addiu  $at, $zero, 0x1E
/* 2BA8 */ bne    $s3, $at, .L14D4
/* 2BAC */ addiu  $s4, $s4, 0x4
/* 2BB0 */ lw     $ra, 0x54($sp)
/* 2BB4 */ ldc1   $f20, 0x20($sp)
/* 2BB8 */ lw     $s0, 0x2C($sp)
/* 2BBC */ lw     $s1, 0x30($sp)
/* 2BC0 */ lw     $s2, 0x34($sp)
/* 2BC4 */ lw     $s3, 0x38($sp)
/* 2BC8 */ lw     $s4, 0x3C($sp)
/* 2BCC */ lw     $s5, 0x40($sp)
/* 2BD0 */ lw     $s6, 0x44($sp)
/* 2BD4 */ lw     $s7, 0x48($sp)
/* 2BD8 */ lw     $fp, 0x50($sp)
/* 2BDC */ jr     $ra
/* 2BE0 */ addiu  $sp, $sp, 0xC8

# does nothing
# export 3
glabel projgfxEmptyExport3
/* 2BE4 */ jr     $ra
/* 2BE8 */ nop

# Ends the effects of an object.
# export 4
glabel projgfxFreeObject
/* 2BEC */ lui    $gp, 0x0
/* 2BF0 */ ori    $gp, $gp, 0x0
/* 2BF4 */ nop
/* 2BF8 */ addiu  $sp, $sp, -0x28
/* 2BFC */ sw     $s2, 0x1C($sp)
/* 2C00 */ or     $s2, $a0, $zero
/* 2C04 */ sw     $ra, 0x24($sp)
/* 2C08 */ sw     $gp, 0x20($sp)
/* 2C0C */ sw     $s1, 0x18($sp)
/* 2C10 */ sw     $s0, 0x14($sp)
/* 2C14 */ lw     $s0, GOT_bss($gp)
/* 2C18 */ lw     $s1, GOT_bss($gp)
/* 2C1C */ addiu  $s0, $s0, %lo(bss_0)
/* 2C20 */ addiu  $s1, $s1, %lo(bss_78)
/* 2C24 */ lw     $v0, 0x0($s0)
.L2C28:
/* 2C28 */ beql   $v0, $zero, .L2C5C
/* 2C2C */ addiu  $s0, $s0, 0x4
/* 2C30 */ lw     $t6, 0xB0($v0)
/* 2C34 */ bnel   $s2, $t6, .L2C5C
/* 2C38 */ addiu  $s0, $s0, 0x4
/* 2C3C */ lw     $t9, GOT_text($gp)
/* 2C40 */ lbu    $a0, 0x149($v0)
/* 2C44 */ or     $a1, $zero, $zero
/* 2C48 */ addiu  $t9, $t9, %lo(projgfxFree)
/* 2C4C */ jalr   $t9
/* 2C50 */ nop
/* 2C54 */ lw     $gp, 0x20($sp)
/* 2C58 */ addiu  $s0, $s0, 0x4
.L2C5C:
/* 2C5C */ bnel   $s0, $s1, .L2C28
/* 2C60 */ lw     $v0, 0x0($s0)
/* 2C64 */ lw     $ra, 0x24($sp)
/* 2C68 */ lw     $s0, 0x14($sp)
/* 2C6C */ lw     $s1, 0x18($sp)
/* 2C70 */ lw     $s2, 0x1C($sp)
/* 2C74 */ jr     $ra
/* 2C78 */ addiu  $sp, $sp, 0x28

# Draws the effects of one of four layers.
# export 5
glabel projgfxDraw
/* 2C7C */ lui    $gp, 0x0
/* 2C80 */ ori    $gp, $gp, 0x0
/* 2C84 */ nop
/* 2C88 */ addiu  $sp, $sp, -0x108
/* 2C8C */ sw     $s3, 0x48($sp)
/* 2C90 */ or     $s3, $a0, $zero
/* 2C94 */ sw     $ra, 0x64($sp)
/* 2C98 */ sw     $fp, 0x60($sp)
/* 2C9C */ sw     $gp, 0x5C($sp)
/* 2CA0 */ sw     $s7, 0x58($sp)
/* 2CA4 */ sw     $s6, 0x54($sp)
/* 2CA8 */ sw     $s5, 0x50($sp)
/* 2CAC */ sw     $s4, 0x4C($sp)
/* 2CB0 */ sw     $s2, 0x44($sp)
/* 2CB4 */ sw     $s1, 0x40($sp)
/* 2CB8 */ sw     $s0, 0x3C($sp)
/* 2CBC */ sdc1   $f24, 0x30($sp)
/* 2CC0 */ sdc1   $f22, 0x28($sp)
/* 2CC4 */ sdc1   $f20, 0x20($sp)
/* 2CC8 */ sw     $a1, 0x10C($sp)
/* 2CCC */ sw     $a2, 0x110($sp)
/* 2CD0 */ sw     $a3, 0x114($sp)
/* 2CD4 */ lw     $t6, GOT_bss($gp)
/* 2CD8 */ lui    $at, 0x3F80
/* 2CDC */ mtc1   $at, $f20
/* 2CE0 */ addiu  $t6, $t6, %lo(bss_0)
/* 2CE4 */ mtc1   $zero, $f24
/* 2CE8 */ mtc1   $zero, $f22
/* 2CEC */ sw     $zero, 0xA4($sp)
/* 2CF0 */ sw     $zero, 0xA0($sp)
/* 2CF4 */ sw     $t6, 0x74($sp)
.L2CF8:
/* 2CF8 */ lw     $t7, 0x74($sp)
/* 2CFC */ lw     $s2, 0x0($t7)
/* 2D00 */ beql   $s2, $zero, .L33F8
/* 2D04 */ lw     $t9, 0x74($sp)
/* 2D08 */ lh     $t8, 0x148($s2)
/* 2D0C */ lw     $t9, 0xA4($sp)
/* 2D10 */ bltzl  $t8, .L33F8
/* 2D14 */ lw     $t9, 0x74($sp)
/* 2D18 */ bnez   $t9, .L2D9C
/* 2D1C */ lui    $t0, 0xD900
/* 2D20 */ lw     $v0, 0x0($s3)
/* 2D24 */ lui    $t1, 0x20
/* 2D28 */ ori    $t1, $t1, 0x5
/* 2D2C */ sw     $t1, 0x4($v0)
/* 2D30 */ sw     $t0, 0x0($v0)
/* 2D34 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 2D38 */ addiu  $t2, $zero, 0x1
/* 2D3C */ sw     $t2, 0xA4($sp)
/* 2D40 */ jalr   $t9
/* 2D44 */ or     $a0, $s3, $zero
/* 2D48 */ lw     $gp, 0x5C($sp)
/* 2D4C */ addiu  $t3, $zero, 0xFF
/* 2D50 */ sw     $t3, 0x10($sp)
/* 2D54 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 2D58 */ or     $a0, $s3, $zero
/* 2D5C */ addiu  $a1, $zero, 0xFF
/* 2D60 */ addiu  $a2, $zero, 0xFF
/* 2D64 */ jalr   $t9
/* 2D68 */ addiu  $a3, $zero, 0xFF
/* 2D6C */ lw     $gp, 0x5C($sp)
/* 2D70 */ addiu  $t4, $zero, 0xFF
/* 2D74 */ sw     $t4, 0x10($sp)
/* 2D78 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 2D7C */ or     $a0, $s3, $zero
/* 2D80 */ addiu  $a1, $zero, 0xFF
/* 2D84 */ addiu  $a2, $zero, 0xFF
/* 2D88 */ jalr   $t9
/* 2D8C */ addiu  $a3, $zero, 0xFF
/* 2D90 */ lw     $t5, 0x74($sp)
/* 2D94 */ lw     $gp, 0x5C($sp)
/* 2D98 */ lw     $s2, 0x0($t5)
.L2D9C:
/* 2D9C */ lw     $t6, 0x114($sp)
/* 2DA0 */ addiu  $at, $zero, 0x3
/* 2DA4 */ lw     $t9, 0x114($sp)
/* 2DA8 */ bnel   $t6, $at, .L2DC0
/* 2DAC */ addiu  $at, $zero, 0x2
/* 2DB0 */ lw     $t7, 0x128($s2)
/* 2DB4 */ andi   $t8, $t7, 0x1
/* 2DB8 */ beqz   $t8, .L33F4
/* 2DBC */ addiu  $at, $zero, 0x2
.L2DC0:
/* 2DC0 */ bne    $t9, $at, .L2DD4
/* 2DC4 */ lw     $t2, 0x114($sp)
/* 2DC8 */ lw     $t0, 0x128($s2)
/* 2DCC */ andi   $t1, $t0, 0x2
/* 2DD0 */ beqz   $t1, .L33F4
.L2DD4:
/* 2DD4 */ addiu  $at, $zero, 0x1
/* 2DD8 */ bne    $t2, $at, .L2DF0
/* 2DDC */ lw     $t5, 0x114($sp)
/* 2DE0 */ lw     $t3, 0x128($s2)
/* 2DE4 */ andi   $t4, $t3, 0x4
/* 2DE8 */ beql   $t4, $zero, .L33F8
/* 2DEC */ lw     $t9, 0x74($sp)
.L2DF0:
/* 2DF0 */ bnel   $t5, $zero, .L2E1C
/* 2DF4 */ swc1   $f22, 0xA8($sp)
/* 2DF8 */ lw     $v0, 0x128($s2)
/* 2DFC */ andi   $t6, $v0, 0x1
/* 2E00 */ bnez   $t6, .L33F4
/* 2E04 */ andi   $t7, $v0, 0x2
/* 2E08 */ bnez   $t7, .L33F4
/* 2E0C */ andi   $t8, $v0, 0x4
/* 2E10 */ bnel   $t8, $zero, .L33F8
/* 2E14 */ lw     $t9, 0x74($sp)
/* 2E18 */ swc1   $f22, 0xA8($sp)
.L2E1C:
/* 2E1C */ swc1   $f22, 0xAC($sp)
/* 2E20 */ swc1   $f22, 0xB0($sp)
/* 2E24 */ lbu    $t9, 0x154($s2)
/* 2E28 */ or     $s7, $zero, $zero
/* 2E2C */ or     $fp, $zero, $zero
/* 2E30 */ sw     $t9, 0xB4($sp)
/* 2E34 */ lw     $t0, 0x124($s2)
/* 2E38 */ andi   $t1, $t0, 0x40
/* 2E3C */ beql   $t1, $zero, .L2F1C
/* 2E40 */ lw     $t2, 0x128($s2)
/* 2E44 */ lw     $t2, 0x128($s2)
/* 2E48 */ lui    $t8, 0xEF18
/* 2E4C */ lui    $t4, 0xEF18
/* 2E50 */ andi   $t3, $t2, 0x8
/* 2E54 */ beqz   $t3, .L2EBC
/* 2E58 */ ori    $t8, $t8, 0x2C80
/* 2E5C */ lw     $v0, 0x0($s3)
/* 2E60 */ lui    $t5, 0xC810
/* 2E64 */ ori    $t5, $t5, 0x4340
/* 2E68 */ ori    $t4, $t4, 0x2C80
/* 2E6C */ sw     $t4, 0x0($v0)
/* 2E70 */ sw     $t5, 0x4($v0)
/* 2E74 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 2E78 */ or     $a0, $s3, $zero
/* 2E7C */ jalr   $t9
/* 2E80 */ nop
/* 2E84 */ lw     $gp, 0x5C($sp)
/* 2E88 */ lw     $v0, 0x0($s3)
/* 2E8C */ lui    $t6, 0xFC12
/* 2E90 */ lui    $t7, 0xFF0F
/* 2E94 */ ori    $t7, $t7, 0xFFFF
/* 2E98 */ ori    $t6, $t6, 0x1803
/* 2E9C */ sw     $t6, 0x0($v0)
/* 2EA0 */ sw     $t7, 0x4($v0)
/* 2EA4 */ lw     $t9, GOT_dlSetCombine($gp)
/* 2EA8 */ or     $a0, $s3, $zero
/* 2EAC */ jalr   $t9
/* 2EB0 */ nop
/* 2EB4 */ b      .L2FE8
/* 2EB8 */ lw     $gp, 0x5C($sp)
.L2EBC:
/* 2EBC */ lw     $v0, 0x0($s3)
/* 2EC0 */ lui    $t9, 0x10
/* 2EC4 */ ori    $t9, $t9, 0x4340
/* 2EC8 */ sw     $t9, 0x4($v0)
/* 2ECC */ sw     $t8, 0x0($v0)
/* 2ED0 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 2ED4 */ or     $a0, $s3, $zero
/* 2ED8 */ jalr   $t9
/* 2EDC */ nop
/* 2EE0 */ lw     $gp, 0x5C($sp)
/* 2EE4 */ lw     $v0, 0x0($s3)
/* 2EE8 */ lui    $t0, 0xFC12
/* 2EEC */ lui    $t1, 0xFF0F
/* 2EF0 */ ori    $t1, $t1, 0xFFFF
/* 2EF4 */ ori    $t0, $t0, 0x1803
/* 2EF8 */ sw     $t0, 0x0($v0)
/* 2EFC */ sw     $t1, 0x4($v0)
/* 2F00 */ lw     $t9, GOT_dlSetCombine($gp)
/* 2F04 */ or     $a0, $s3, $zero
/* 2F08 */ jalr   $t9
/* 2F0C */ nop
/* 2F10 */ b      .L2FE8
/* 2F14 */ lw     $gp, 0x5C($sp)
/* 2F18 */ lw     $t2, 0x128($s2)
.L2F1C:
/* 2F1C */ lui    $t8, 0xEF18
/* 2F20 */ lui    $t4, 0xEF18
/* 2F24 */ andi   $t3, $t2, 0x8
/* 2F28 */ beqz   $t3, .L2F90
/* 2F2C */ ori    $t8, $t8, 0x2C80
/* 2F30 */ lw     $v0, 0x0($s3)
/* 2F34 */ lui    $t5, 0xC810
/* 2F38 */ ori    $t5, $t5, 0x4B50
/* 2F3C */ ori    $t4, $t4, 0x2C80
/* 2F40 */ sw     $t4, 0x0($v0)
/* 2F44 */ sw     $t5, 0x4($v0)
/* 2F48 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 2F4C */ or     $a0, $s3, $zero
/* 2F50 */ jalr   $t9
/* 2F54 */ nop
/* 2F58 */ lw     $gp, 0x5C($sp)
/* 2F5C */ lw     $v0, 0x0($s3)
/* 2F60 */ lui    $t6, 0xFC12
/* 2F64 */ lui    $t7, 0xFF0F
/* 2F68 */ ori    $t7, $t7, 0xFFFF
/* 2F6C */ ori    $t6, $t6, 0x1803
/* 2F70 */ sw     $t6, 0x0($v0)
/* 2F74 */ sw     $t7, 0x4($v0)
/* 2F78 */ lw     $t9, GOT_dlSetCombine($gp)
/* 2F7C */ or     $a0, $s3, $zero
/* 2F80 */ jalr   $t9
/* 2F84 */ nop
/* 2F88 */ b      .L2FE8
/* 2F8C */ lw     $gp, 0x5C($sp)
.L2F90:
/* 2F90 */ lw     $v0, 0x0($s3)
/* 2F94 */ lui    $t9, 0x10
/* 2F98 */ ori    $t9, $t9, 0x4B50
/* 2F9C */ sw     $t9, 0x4($v0)
/* 2FA0 */ sw     $t8, 0x0($v0)
/* 2FA4 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 2FA8 */ or     $a0, $s3, $zero
/* 2FAC */ jalr   $t9
/* 2FB0 */ nop
/* 2FB4 */ lw     $gp, 0x5C($sp)
/* 2FB8 */ lw     $v0, 0x0($s3)
/* 2FBC */ lui    $t0, 0xFC12
/* 2FC0 */ lui    $t1, 0xFF0F
/* 2FC4 */ ori    $t1, $t1, 0xFFFF
/* 2FC8 */ ori    $t0, $t0, 0x1803
/* 2FCC */ sw     $t0, 0x0($v0)
/* 2FD0 */ sw     $t1, 0x4($v0)
/* 2FD4 */ lw     $t9, GOT_dlSetCombine($gp)
/* 2FD8 */ or     $a0, $s3, $zero
/* 2FDC */ jalr   $t9
/* 2FE0 */ nop
/* 2FE4 */ lw     $gp, 0x5C($sp)
.L2FE8:
/* 2FE8 */ lw     $t2, 0x74($sp)
/* 2FEC */ lw     $t9, GOT_texAnimate($gp)
/* 2FF0 */ addiu  $a1, $sp, 0xA0
/* 2FF4 */ lw     $s2, 0x0($t2)
/* 2FF8 */ lw     $a0, 0xB8($s2)
/* 2FFC */ jalr   $t9
/* 3000 */ addiu  $a2, $s2, 0x11C
/* 3004 */ lw     $t3, 0x74($sp)
/* 3008 */ lw     $gp, 0x5C($sp)
/* 300C */ or     $a0, $s3, $zero
/* 3010 */ lw     $s2, 0x0($t3)
/* 3014 */ lw     $t9, GOT_texSetup($gp)
/* 3018 */ or     $a2, $zero, $zero
/* 301C */ lw     $t4, 0x11C($s2)
/* 3020 */ lw     $a1, 0xB8($s2)
/* 3024 */ sw     $zero, 0x18($sp)
/* 3028 */ sll    $t5, $t4, 8
/* 302C */ sw     $t5, 0x10($sp)
/* 3030 */ sw     $zero, 0x14($sp)
/* 3034 */ jalr   $t9
/* 3038 */ or     $a3, $zero, $zero
/* 303C */ lw     $t6, 0x74($sp)
/* 3040 */ lw     $gp, 0x5C($sp)
/* 3044 */ or     $a0, $s3, $zero
/* 3048 */ lw     $s2, 0x0($t6)
/* 304C */ lw     $v0, 0x124($s2)
/* 3050 */ andi   $v1, $v0, 0x1
/* 3054 */ bnez   $v1, .L30AC
/* 3058 */ andi   $t7, $v0, 0x100
/* 305C */ beqz   $t7, .L30AC
/* 3060 */ nop
/* 3064 */ lwc1   $f4, 0xF8($s2)
/* 3068 */ swc1   $f4, 0xA8($sp)
/* 306C */ lwc1   $f6, 0xFC($s2)
/* 3070 */ swc1   $f6, 0xAC($sp)
/* 3074 */ lwc1   $f8, 0x100($s2)
/* 3078 */ swc1   $f22, 0xDC($sp)
/* 307C */ swc1   $f22, 0xE0($sp)
/* 3080 */ swc1   $f22, 0xE4($sp)
/* 3084 */ swc1   $f20, 0xD8($sp)
/* 3088 */ swc1   $f8, 0xB0($sp)
/* 308C */ lh     $t8, 0xF0($s2)
/* 3090 */ sh     $t8, 0xD4($sp)
/* 3094 */ lh     $t9, 0xEE($s2)
/* 3098 */ sh     $t9, 0xD2($sp)
/* 309C */ lh     $t0, 0xEC($s2)
/* 30A0 */ sh     $t0, 0xD0($sp)
/* 30A4 */ lw     $v0, 0x124($s2)
/* 30A8 */ andi   $v1, $v0, 0x1
.L30AC:
/* 30AC */ beqz   $v1, .L3108
/* 30B0 */ andi   $t2, $v0, 0x2
/* 30B4 */ lwc1   $f10, 0xF8($s2)
/* 30B8 */ lw     $t9, GOT_camPushTransform($gp)
/* 30BC */ mfc1   $a3, $f20
/* 30C0 */ swc1   $f10, 0xC4($sp)
/* 30C4 */ lwc1   $f16, 0xFC($s2)
/* 30C8 */ lw     $a1, 0x10C($sp)
/* 30CC */ addiu  $a2, $sp, 0xB8
/* 30D0 */ swc1   $f16, 0xC8($sp)
/* 30D4 */ lwc1   $f18, 0x100($s2)
/* 30D8 */ swc1   $f20, 0xC0($sp)
/* 30DC */ sh     $zero, 0xBC($sp)
/* 30E0 */ sh     $zero, 0xBA($sp)
/* 30E4 */ sh     $zero, 0xB8($sp)
/* 30E8 */ sw     $zero, 0x14($sp)
/* 30EC */ swc1   $f24, 0x10($sp)
/* 30F0 */ jalr   $t9
/* 30F4 */ swc1   $f18, 0xCC($sp)
/* 30F8 */ lw     $t1, 0x74($sp)
/* 30FC */ lw     $gp, 0x5C($sp)
/* 3100 */ b      .L32C8
/* 3104 */ lw     $s2, 0x0($t1)
.L3108:
/* 3108 */ beqz   $t2, .L3228
/* 310C */ andi   $t0, $v0, 0x4
/* 3110 */ lw     $v1, 0xB0($s2)
/* 3114 */ lwc1   $f4, 0xA8($sp)
/* 3118 */ or     $a0, $s3, $zero
/* 311C */ beqz   $v1, .L3228
/* 3120 */ addiu  $a2, $sp, 0xD0
/* 3124 */ lwc1   $f6, 0x18($v1)
/* 3128 */ lwc1   $f10, 0xAC($sp)
/* 312C */ mfc1   $a3, $f20
/* 3130 */ add.s  $f8, $f4, $f6
/* 3134 */ lwc1   $f4, 0xB0($sp)
/* 3138 */ swc1   $f8, 0xDC($sp)
/* 313C */ lw     $t3, 0xB0($s2)
/* 3140 */ lwc1   $f16, 0x1C($t3)
/* 3144 */ add.s  $f18, $f10, $f16
/* 3148 */ swc1   $f18, 0xE0($sp)
/* 314C */ lw     $t4, 0xB0($s2)
/* 3150 */ lwc1   $f6, 0x20($t4)
/* 3154 */ swc1   $f20, 0xD8($sp)
/* 3158 */ add.s  $f8, $f4, $f6
/* 315C */ swc1   $f8, 0xE4($sp)
/* 3160 */ lw     $v0, 0x124($s2)
/* 3164 */ andi   $t5, $v0, 0x100
/* 3168 */ beqz   $t5, .L318C
/* 316C */ andi   $t9, $v0, 0x2000
/* 3170 */ lh     $t6, 0xF0($s2)
/* 3174 */ sh     $t6, 0xD4($sp)
/* 3178 */ lh     $t7, 0xEE($s2)
/* 317C */ sh     $t7, 0xD2($sp)
/* 3180 */ lh     $t8, 0xEC($s2)
/* 3184 */ b      .L3204
/* 3188 */ sh     $t8, 0xD0($sp)
.L318C:
/* 318C */ beql   $t9, $zero, .L31FC
/* 3190 */ sh     $zero, 0xD4($sp)
/* 3194 */ lh     $t0, 0xF0($s2)
/* 3198 */ lh     $t1, 0x134($s2)
/* 319C */ lwc1   $f10, 0xDC($sp)
/* 31A0 */ lwc1   $f4, 0xE0($sp)
/* 31A4 */ addu   $t2, $t0, $t1
/* 31A8 */ sh     $t2, 0xD4($sp)
/* 31AC */ lh     $t4, 0x136($s2)
/* 31B0 */ lh     $t3, 0xEE($s2)
/* 31B4 */ addu   $t5, $t3, $t4
/* 31B8 */ sh     $t5, 0xD2($sp)
/* 31BC */ lh     $t7, 0x138($s2)
/* 31C0 */ lh     $t6, 0xEC($s2)
/* 31C4 */ addu   $t8, $t6, $t7
/* 31C8 */ sh     $t8, 0xD0($sp)
/* 31CC */ lwc1   $f16, 0xF8($s2)
/* 31D0 */ add.s  $f18, $f10, $f16
/* 31D4 */ lwc1   $f10, 0xE4($sp)
/* 31D8 */ swc1   $f18, 0xDC($sp)
/* 31DC */ lwc1   $f6, 0xFC($s2)
/* 31E0 */ add.s  $f8, $f4, $f6
/* 31E4 */ swc1   $f8, 0xE0($sp)
/* 31E8 */ lwc1   $f16, 0x100($s2)
/* 31EC */ add.s  $f18, $f10, $f16
/* 31F0 */ b      .L3204
/* 31F4 */ swc1   $f18, 0xE4($sp)
/* 31F8 */ sh     $zero, 0xD4($sp)
.L31FC:
/* 31FC */ sh     $zero, 0xD2($sp)
/* 3200 */ sh     $zero, 0xD0($sp)
.L3204:
/* 3204 */ lw     $t9, GOT_camPushTransform($gp)
/* 3208 */ lw     $a1, 0x10C($sp)
/* 320C */ swc1   $f24, 0x10($sp)
/* 3210 */ jalr   $t9
/* 3214 */ sw     $zero, 0x14($sp)
/* 3218 */ lw     $t9, 0x74($sp)
/* 321C */ lw     $gp, 0x5C($sp)
/* 3220 */ b      .L32C8
/* 3224 */ lw     $s2, 0x0($t9)
.L3228:
/* 3228 */ beql   $t0, $zero, .L32CC
/* 322C */ lbu    $t0, 0x153($s2)
/* 3230 */ lw     $v1, 0xB0($s2)
/* 3234 */ lwc1   $f4, 0xA8($sp)
/* 3238 */ beql   $v1, $zero, .L32CC
/* 323C */ lbu    $t0, 0x153($s2)
/* 3240 */ lwc1   $f6, 0x18($v1)
/* 3244 */ lwc1   $f10, 0xAC($sp)
/* 3248 */ lw     $t9, GOT_camPushTransform($gp)
/* 324C */ add.s  $f8, $f4, $f6
/* 3250 */ lwc1   $f4, 0xB0($sp)
/* 3254 */ mfc1   $a3, $f20
/* 3258 */ or     $a0, $s3, $zero
/* 325C */ swc1   $f8, 0xDC($sp)
/* 3260 */ lw     $t1, 0xB0($s2)
/* 3264 */ lw     $a1, 0x10C($sp)
/* 3268 */ addiu  $a2, $sp, 0xD0
/* 326C */ lwc1   $f16, 0x1C($t1)
/* 3270 */ add.s  $f18, $f10, $f16
/* 3274 */ swc1   $f18, 0xE0($sp)
/* 3278 */ lw     $t2, 0xB0($s2)
/* 327C */ lwc1   $f6, 0x20($t2)
/* 3280 */ swc1   $f20, 0xD8($sp)
/* 3284 */ add.s  $f8, $f4, $f6
/* 3288 */ swc1   $f8, 0xE4($sp)
/* 328C */ lw     $t3, 0xB0($s2)
/* 3290 */ lh     $t4, 0x4($t3)
/* 3294 */ sh     $t4, 0xD4($sp)
/* 3298 */ lw     $t5, 0xB0($s2)
/* 329C */ lh     $t6, 0x2($t5)
/* 32A0 */ sh     $t6, 0xD2($sp)
/* 32A4 */ lw     $t7, 0xB0($s2)
/* 32A8 */ lh     $t8, 0x0($t7)
/* 32AC */ sw     $zero, 0x14($sp)
/* 32B0 */ swc1   $f24, 0x10($sp)
/* 32B4 */ jalr   $t9
/* 32B8 */ sh     $t8, 0xD0($sp)
/* 32BC */ lw     $t9, 0x74($sp)
/* 32C0 */ lw     $gp, 0x5C($sp)
/* 32C4 */ lw     $s2, 0x0($t9)
.L32C8:
/* 32C8 */ lbu    $t0, 0x153($s2)
.L32CC:
/* 32CC */ lw     $s5, 0xB4($sp)
/* 32D0 */ lw     $s4, 0xA8($s2)
/* 32D4 */ blez   $t0, .L33F4
/* 32D8 */ addiu  $s5, $s5, 0x1
/* 32DC */ lw     $a1, 0x74($sp)
.L32E0:
/* 32E0 */ lw     $s1, 0x0($s2)
/* 32E4 */ lw     $v0, 0x0($s3)
/* 32E8 */ lw     $t4, GOT_data($gp)
/* 32EC */ lui    $at, 0x100
/* 32F0 */ addiu  $t1, $v0, 0x8
/* 32F4 */ sw     $t1, 0x0($s3)
/* 32F8 */ lw     $t2, 0x0($a1)
/* 32FC */ addiu  $t4, $t4, %lo(data_1308)
/* 3300 */ lbu    $t3, 0x15B($t2)
/* 3304 */ addu   $t5, $t3, $t4
/* 3308 */ lbu    $t6, 0x0($t5)
/* 330C */ sll    $t3, $s7, 4
/* 3310 */ addu   $t4, $t3, $s4
/* 3314 */ multu  $t6, $s5
/* 3318 */ mflo   $a0
/* 331C */ andi   $t7, $a0, 0x7F
/* 3320 */ sll    $t8, $t7, 1
/* 3324 */ or     $t9, $t8, $at
/* 3328 */ andi   $t0, $a0, 0xFF
/* 332C */ sll    $t1, $t0, 12
/* 3330 */ lui    $at, 0x8000
/* 3334 */ addu   $t5, $t4, $at
/* 3338 */ or     $t2, $t9, $t1
/* 333C */ sw     $t2, 0x0($v0)
/* 3340 */ sw     $t5, 0x4($v0)
/* 3344 */ lw     $t6, 0x0($a1)
/* 3348 */ lw     $t8, GOT_data($gp)
/* 334C */ lw     $t1, 0xB4($sp)
/* 3350 */ lbu    $t7, 0x15B($t6)
/* 3354 */ addiu  $t8, $t8, %lo(data_11CC)
/* 3358 */ addu   $t0, $t7, $t8
/* 335C */ lbu    $t9, 0x0($t0)
/* 3360 */ multu  $t9, $t1
/* 3364 */ mflo   $s0
/* 3368 */ slti   $at, $s0, 0x11
/* 336C */ bnez   $at, .L339C
/* 3370 */ nop
.L3374:
/* 3374 */ lw     $t9, GOT_dlTriangles($gp)
/* 3378 */ or     $a0, $s3, $zero
/* 337C */ or     $a1, $s1, $zero
/* 3380 */ jalr   $t9
/* 3384 */ addiu  $a2, $zero, 0x10
/* 3388 */ addiu  $s0, $s0, -0x10
/* 338C */ slti   $at, $s0, 0x11
/* 3390 */ lw     $gp, 0x5C($sp)
/* 3394 */ beqz   $at, .L3374
/* 3398 */ addiu  $s1, $s1, 0x100
.L339C:
/* 339C */ lw     $t9, GOT_dlTriangles($gp)
/* 33A0 */ or     $a0, $s3, $zero
/* 33A4 */ or     $a1, $s1, $zero
/* 33A8 */ jalr   $t9
/* 33AC */ or     $a2, $s0, $zero
/* 33B0 */ lw     $t2, 0x74($sp)
/* 33B4 */ lw     $gp, 0x5C($sp)
/* 33B8 */ lw     $t3, 0xB4($sp)
/* 33BC */ lw     $s2, 0x0($t2)
/* 33C0 */ lw     $t5, GOT_data($gp)
/* 33C4 */ addiu  $fp, $fp, 0x1
/* 33C8 */ lbu    $t4, 0x15B($s2)
/* 33CC */ addiu  $t5, $t5, %lo(data_1308)
/* 33D0 */ lbu    $t0, 0x153($s2)
/* 33D4 */ addu   $t6, $t4, $t5
/* 33D8 */ lbu    $t7, 0x0($t6)
/* 33DC */ slt    $at, $fp, $t0
/* 33E0 */ multu  $t3, $t7
/* 33E4 */ mflo   $t8
/* 33E8 */ addu   $s7, $s7, $t8
/* 33EC */ bnel   $at, $zero, .L32E0
/* 33F0 */ lw     $a1, 0x74($sp)
.L33F4:
/* 33F4 */ lw     $t9, 0x74($sp)
.L33F8:
/* 33F8 */ lw     $t2, GOT_bss($gp)
/* 33FC */ addiu  $t1, $t9, 0x4
/* 3400 */ addiu  $t2, $t2, %lo(bss_78)
/* 3404 */ bne    $t1, $t2, .L2CF8
/* 3408 */ sw     $t1, 0x74($sp)
/* 340C */ or     $v0, $zero, $zero
/* 3410 */ lw     $ra, 0x64($sp)
/* 3414 */ ldc1   $f20, 0x20($sp)
/* 3418 */ ldc1   $f22, 0x28($sp)
/* 341C */ ldc1   $f24, 0x30($sp)
/* 3420 */ lw     $s0, 0x3C($sp)
/* 3424 */ lw     $s1, 0x40($sp)
/* 3428 */ lw     $s2, 0x44($sp)
/* 342C */ lw     $s3, 0x48($sp)
/* 3430 */ lw     $s4, 0x4C($sp)
/* 3434 */ lw     $s5, 0x50($sp)
/* 3438 */ lw     $s6, 0x54($sp)
/* 343C */ lw     $s7, 0x58($sp)
/* 3440 */ lw     $fp, 0x60($sp)
/* 3444 */ jr     $ra
/* 3448 */ addiu  $sp, $sp, 0x108

# Ends an effect by its number, or all.
glabel projgfxFree
/* 344C */ lui    $gp, 0x0
/* 3450 */ ori    $gp, $gp, 0x0
/* 3454 */ nop
/* 3458 */ addiu  $sp, $sp, -0x70
/* 345C */ sw     $s6, 0x34($sp)
/* 3460 */ sw     $s5, 0x30($sp)
/* 3464 */ andi   $s5, $a0, 0xFF
/* 3468 */ or     $s6, $a1, $zero
/* 346C */ sw     $ra, 0x44($sp)
/* 3470 */ sw     $fp, 0x40($sp)
/* 3474 */ sw     $gp, 0x3C($sp)
/* 3478 */ sw     $s7, 0x38($sp)
/* 347C */ sw     $s4, 0x2C($sp)
/* 3480 */ sw     $s3, 0x28($sp)
/* 3484 */ sw     $s2, 0x24($sp)
/* 3488 */ sw     $s1, 0x20($sp)
/* 348C */ sw     $s0, 0x1C($sp)
/* 3490 */ sw     $a0, 0x70($sp)
/* 3494 */ lw     $s1, GOT_bss($gp)
/* 3498 */ lw     $fp, GOT_bss($gp)
/* 349C */ lw     $s4, GOT_data($gp)
/* 34A0 */ addiu  $s7, $zero, 0x42
/* 34A4 */ lw     $s3, GOT_gDLL_newlfx($gp)
/* 34A8 */ addiu  $s2, $sp, 0x54
/* 34AC */ addiu  $s1, $s1, %lo(bss_0)
/* 34B0 */ addiu  $fp, $fp, %lo(bss_78)
/* 34B4 */ addiu  $s4, $s4, %lo(data_132C)
/* 34B8 */ lw     $s0, 0x0($s1)
.L34BC:
/* 34BC */ beql   $s0, $zero, .L361C
/* 34C0 */ addiu  $s1, $s1, 0x4
/* 34C4 */ lh     $t6, 0x148($s0)
/* 34C8 */ beql   $s5, $t6, .L34DC
/* 34CC */ lw     $v0, 0xBC($s0)
/* 34D0 */ beql   $s6, $zero, .L361C
/* 34D4 */ addiu  $s1, $s1, 0x4
/* 34D8 */ lw     $v0, 0xBC($s0)
.L34DC:
/* 34DC */ beql   $v0, $zero, .L3594
/* 34E0 */ lw     $a0, 0xAC($s0)
/* 34E4 */ sb     $s7, 0x12($v0)
/* 34E8 */ lw     $t7, 0x0($s1)
/* 34EC */ lw     $t8, 0xBC($t7)
/* 34F0 */ sh     $zero, 0xE($t8)
/* 34F4 */ lw     $t9, 0x0($s1)
/* 34F8 */ lw     $t0, 0xBC($t9)
/* 34FC */ sb     $zero, 0x1B($t0)
/* 3500 */ lw     $s0, 0x0($s1)
/* 3504 */ lw     $t1, 0x124($s0)
/* 3508 */ andi   $t2, $t1, 0x1
/* 350C */ beql   $t2, $zero, .L354C
/* 3510 */ lw     $t5, 0x0($s3)
/* 3514 */ lw     $a0, 0xB0($s0)
/* 3518 */ lw     $t3, 0x0($s3)
/* 351C */ lw     $a2, 0xBC($s0)
/* 3520 */ sw     $s2, 0x14($sp)
/* 3524 */ sw     $zero, 0x10($sp)
/* 3528 */ lw     $t4, 0x0($t3)
/* 352C */ or     $a3, $zero, $zero
/* 3530 */ or     $a1, $a0, $zero
/* 3534 */ lw     $t9, 0x4($t4)  # gDLL_newlfx[0]
/* 3538 */ jalr   $t9
/* 353C */ nop
/* 3540 */ b      .L3578
/* 3544 */ lw     $gp, 0x3C($sp)
/* 3548 */ lw     $t5, 0x0($s3)
.L354C:
/* 354C */ lw     $a2, 0xBC($s0)
/* 3550 */ sw     $s2, 0x14($sp)
/* 3554 */ sw     $zero, 0x10($sp)
/* 3558 */ lw     $t6, 0x0($t5)
/* 355C */ or     $a0, $zero, $zero
/* 3560 */ or     $a1, $zero, $zero
/* 3564 */ lw     $t9, 0x4($t6)  # gDLL_newlfx[0]
/* 3568 */ or     $a3, $zero, $zero
/* 356C */ jalr   $t9
/* 3570 */ nop
/* 3574 */ lw     $gp, 0x3C($sp)
.L3578:
/* 3578 */ lw     $t9, GOT_mmFree($gp)
/* 357C */ lw     $t7, 0x0($s1)
/* 3580 */ jalr   $t9
/* 3584 */ lw     $a0, 0xBC($t7)
/* 3588 */ lw     $gp, 0x3C($sp)
/* 358C */ lw     $s0, 0x0($s1)
/* 3590 */ lw     $a0, 0xAC($s0)
.L3594:
/* 3594 */ beqz   $a0, .L35B0
/* 3598 */ nop
/* 359C */ lw     $t9, GOT_objFreeObject($gp)
/* 35A0 */ jalr   $t9
/* 35A4 */ nop
/* 35A8 */ lw     $gp, 0x3C($sp)
/* 35AC */ lw     $s0, 0x0($s1)
.L35B0:
/* 35B0 */ lw     $t9, GOT_mmFree($gp)
/* 35B4 */ lw     $a0, 0x14C($s0)
/* 35B8 */ jalr   $t9
/* 35BC */ nop
/* 35C0 */ lw     $t8, 0x0($s1)
/* 35C4 */ lw     $gp, 0x3C($sp)
/* 35C8 */ sw     $zero, 0x14C($t8)
/* 35CC */ lw     $s0, 0x0($s1)
/* 35D0 */ lw     $a0, 0xB8($s0)
/* 35D4 */ beql   $a0, $zero, .L35F4
/* 35D8 */ sw     $zero, 0xB8($s0)
/* 35DC */ lw     $t9, GOT_texFreeTexture($gp)
/* 35E0 */ jalr   $t9
/* 35E4 */ nop
/* 35E8 */ lw     $gp, 0x3C($sp)
/* 35EC */ lw     $s0, 0x0($s1)
/* 35F0 */ sw     $zero, 0xB8($s0)
.L35F4:
/* 35F4 */ lw     $t9, GOT_mmFree($gp)
/* 35F8 */ lw     $a0, 0x0($s1)
/* 35FC */ jalr   $t9
/* 3600 */ nop
/* 3604 */ lw     $t0, 0x0($s4)
/* 3608 */ lw     $gp, 0x3C($sp)
/* 360C */ sw     $zero, 0x0($s1)
/* 3610 */ addiu  $t1, $t0, -0x1
/* 3614 */ sw     $t1, 0x0($s4)
/* 3618 */ addiu  $s1, $s1, 0x4
.L361C:
/* 361C */ bnel   $s1, $fp, .L34BC
/* 3620 */ lw     $s0, 0x0($s1)
/* 3624 */ lw     $ra, 0x44($sp)
/* 3628 */ lw     $s0, 0x1C($sp)
/* 362C */ lw     $s1, 0x20($sp)
/* 3630 */ lw     $s2, 0x24($sp)
/* 3634 */ lw     $s3, 0x28($sp)
/* 3638 */ lw     $s4, 0x2C($sp)
/* 363C */ lw     $s5, 0x30($sp)
/* 3640 */ lw     $s6, 0x34($sp)
/* 3644 */ lw     $s7, 0x38($sp)
/* 3648 */ lw     $fp, 0x40($sp)
/* 364C */ jr     $ra
/* 3650 */ addiu  $sp, $sp, 0x70

# sets value 0x118 of all effects with an id; returns the id or -1; no other code reads the value
# export 6
glabel projgfxSetValue118
/* 3654 */ lui    $gp, 0x0
/* 3658 */ ori    $gp, $gp, 0x0
/* 365C */ nop
/* 3660 */ sw     $a0, 0x0($sp)
/* 3664 */ mtc1   $a1, $f12
/* 3668 */ lh     $a1, 0x2($sp)
/* 366C */ lw     $t6, GOT_bss($gp)
/* 3670 */ or     $v1, $zero, $zero
/* 3674 */ lw     $t6, %lo(bss_0)($t6)
/* 3678 */ beqz   $t6, .L3694
/* 367C */ nop
/* 3680 */ lh     $t7, 0x148($t6)
/* 3684 */ bne    $a1, $t7, .L3694
/* 3688 */ nop
/* 368C */ swc1   $f12, 0x118($t6)
/* 3690 */ addiu  $v1, $zero, 0x1
.L3694:
/* 3694 */ lw     $a0, GOT_bss($gp)
/* 3698 */ lw     $a2, GOT_bss($gp)
/* 369C */ addiu  $a0, $a0, %lo(bss_4)
/* 36A0 */ addiu  $a2, $a2, %lo(bss_74)
/* 36A4 */ lw     $v0, 0x0($a0)
.L36A8:
/* 36A8 */ beql   $v0, $zero, .L36C8
/* 36AC */ lw     $v0, 0x4($a0)
/* 36B0 */ lh     $t8, 0x148($v0)
/* 36B4 */ bnel   $a1, $t8, .L36C8
/* 36B8 */ lw     $v0, 0x4($a0)
/* 36BC */ swc1   $f12, 0x118($v0)
/* 36C0 */ addiu  $v1, $zero, 0x1
/* 36C4 */ lw     $v0, 0x4($a0)
.L36C8:
/* 36C8 */ beql   $v0, $zero, .L36E8
/* 36CC */ lw     $v0, 0x8($a0)
/* 36D0 */ lh     $t9, 0x148($v0)
/* 36D4 */ bnel   $a1, $t9, .L36E8
/* 36D8 */ lw     $v0, 0x8($a0)
/* 36DC */ swc1   $f12, 0x118($v0)
/* 36E0 */ addiu  $v1, $zero, 0x1
/* 36E4 */ lw     $v0, 0x8($a0)
.L36E8:
/* 36E8 */ beql   $v0, $zero, .L3708
/* 36EC */ lw     $v0, 0xC($a0)
/* 36F0 */ lh     $t0, 0x148($v0)
/* 36F4 */ bnel   $a1, $t0, .L3708
/* 36F8 */ lw     $v0, 0xC($a0)
/* 36FC */ swc1   $f12, 0x118($v0)
/* 3700 */ addiu  $v1, $zero, 0x1
/* 3704 */ lw     $v0, 0xC($a0)
.L3708:
/* 3708 */ addiu  $a0, $a0, 0x10
/* 370C */ beqz   $v0, .L3728
/* 3710 */ nop
/* 3714 */ lh     $t1, 0x148($v0)
/* 3718 */ bne    $a1, $t1, .L3728
/* 371C */ nop
/* 3720 */ swc1   $f12, 0x118($v0)
/* 3724 */ addiu  $v1, $zero, 0x1
.L3728:
/* 3728 */ bnel   $a0, $a2, .L36A8
/* 372C */ lw     $v0, 0x0($a0)
/* 3730 */ beqz   $v1, .L3740
/* 3734 */ addiu  $v0, $zero, -0x1
/* 3738 */ jr     $ra
/* 373C */ or     $v0, $a1, $zero
.L3740:
/* 3740 */ jr     $ra
/* 3744 */ nop

# copies a position and returns 0; projgfx01 takes its end point through it
# export 7
glabel projgfxCopyPoint
/* 3748 */ sw     $a0, 0x0($sp)
/* 374C */ sw     $a3, 0xC($sp)
/* 3750 */ lwc1   $f4, 0x0($a1)
/* 3754 */ or     $v0, $zero, $zero
/* 3758 */ swc1   $f4, 0x0($a2)
/* 375C */ lwc1   $f6, 0x4($a1)
/* 3760 */ swc1   $f6, 0x4($a2)
/* 3764 */ lwc1   $f8, 0x8($a1)
/* 3768 */ swc1   $f8, 0x8($a2)
/* 376C */ jr     $ra
/* 3770 */ nop

# Starts, moves or ends the light of an effect.
glabel projgfxUpdateLight
/* 3774 */ lui    $gp, 0x0
/* 3778 */ ori    $gp, $gp, 0x0
/* 377C */ nop
/* 3780 */ addiu  $sp, $sp, -0x30
/* 3784 */ sw     $s0, 0x20($sp)
/* 3788 */ or     $s0, $a0, $zero
/* 378C */ sw     $ra, 0x2C($sp)
/* 3790 */ sw     $gp, 0x28($sp)
/* 3794 */ sw     $s1, 0x24($sp)
/* 3798 */ sw     $a2, 0x38($sp)
/* 379C */ lw     $v0, 0xB0($s0)
/* 37A0 */ or     $s1, $zero, $zero
/* 37A4 */ addiu  $at, $zero, 0x1
/* 37A8 */ beqz   $v0, .L37B8
/* 37AC */ nop
/* 37B0 */ b      .L37B8
/* 37B4 */ or     $s1, $v0, $zero
.L37B8:
/* 37B8 */ bnez   $a1, .L3968
/* 37BC */ nop
/* 37C0 */ sw     $zero, 0xBC($s0)
/* 37C4 */ lw     $t9, GOT_mmAlloc($gp)
/* 37C8 */ addiu  $a0, $zero, 0x28
/* 37CC */ addiu  $a1, $zero, 0x12
/* 37D0 */ jalr   $t9
/* 37D4 */ or     $a2, $zero, $zero
/* 37D8 */ lw     $gp, 0x28($sp)
/* 37DC */ beqz   $v0, .L3B4C
/* 37E0 */ sw     $v0, 0xBC($s0)
/* 37E4 */ addiu  $t6, $zero, 0x11
/* 37E8 */ sb     $t6, 0x12($v0)
/* 37EC */ lw     $t8, 0x124($s0)
/* 37F0 */ andi   $t9, $t8, 0x1
/* 37F4 */ beql   $t9, $zero, .L380C
/* 37F8 */ lw     $t2, 0xBC($s0)
/* 37FC */ lw     $t1, 0xBC($s0)
/* 3800 */ addiu  $t0, $zero, 0x41
/* 3804 */ sb     $t0, 0x12($t1)
/* 3808 */ lw     $t2, 0xBC($s0)
.L380C:
/* 380C */ addiu  $t7, $zero, 0x9B
/* 3810 */ addiu  $t9, $zero, 0x7D
/* 3814 */ sb     $zero, 0x13($t2)
/* 3818 */ lw     $t3, 0xBC($s0)
/* 381C */ addiu  $v0, $zero, 0xFF
/* 3820 */ ori    $t2, $zero, 0xFFFE
/* 3824 */ sh     $zero, 0xE($t3)
/* 3828 */ lw     $t4, 0xBC($s0)
/* 382C */ sb     $zero, 0x15($t4)
/* 3830 */ lw     $t5, 0xBC($s0)
/* 3834 */ sb     $zero, 0x16($t5)
/* 3838 */ lw     $t6, 0xBC($s0)
/* 383C */ addiu  $t5, $zero, 0x1
/* 3840 */ sb     $zero, 0x17($t6)
/* 3844 */ lw     $t8, 0xBC($s0)
/* 3848 */ sb     $t7, 0x18($t8)
/* 384C */ lw     $t0, 0xBC($s0)
/* 3850 */ sb     $t9, 0x19($t0)
/* 3854 */ lw     $t1, 0xBC($s0)
/* 3858 */ sb     $v0, 0x1A($t1)
/* 385C */ lw     $t3, 0xBC($s0)
/* 3860 */ sh     $t2, 0x10($t3)
/* 3864 */ lw     $t4, 0xBC($s0)
/* 3868 */ addiu  $t2, $zero, 0x15
/* 386C */ sb     $zero, 0x1B($t4)
/* 3870 */ lw     $t6, 0xBC($s0)
/* 3874 */ addiu  $t4, $zero, -0x3D
/* 3878 */ sb     $t5, 0x1C($t6)
/* 387C */ lw     $t7, 0xBC($s0)
/* 3880 */ sh     $zero, 0x0($t7)
/* 3884 */ lw     $t8, 0xBC($s0)
/* 3888 */ sh     $zero, 0x2($t8)
/* 388C */ lw     $t9, 0xBC($s0)
/* 3890 */ addiu  $t8, $zero, 0xC8
/* 3894 */ sh     $zero, 0x4($t9)
/* 3898 */ lw     $t0, 0xBC($s0)
/* 389C */ sh     $zero, 0x6($t0)
/* 38A0 */ lw     $t1, 0xBC($s0)
/* 38A4 */ addiu  $t0, $zero, 0x8C
/* 38A8 */ sh     $zero, 0x8($t1)
/* 38AC */ lw     $t3, 0xBC($s0)
/* 38B0 */ sh     $t2, 0xA($t3)
/* 38B4 */ lw     $t5, 0xBC($s0)
/* 38B8 */ sh     $t4, 0xC($t5)
/* 38BC */ lw     $t6, 0xBC($s0)
/* 38C0 */ sb     $v0, 0x1D($t6)
/* 38C4 */ lw     $t7, 0xBC($s0)
/* 38C8 */ sb     $zero, 0x1E($t7)
/* 38CC */ lw     $t9, 0xBC($s0)
/* 38D0 */ sb     $t8, 0x1F($t9)
/* 38D4 */ lw     $t1, 0xBC($s0)
/* 38D8 */ sb     $t0, 0x20($t1)
/* 38DC */ lw     $t2, 0xBC($s0)
/* 38E0 */ sb     $zero, 0x21($t2)
/* 38E4 */ lw     $t3, 0x124($s0)
/* 38E8 */ andi   $t4, $t3, 0x1
/* 38EC */ beqz   $t4, .L3930
/* 38F0 */ nop
/* 38F4 */ lw     $t6, GOT_gDLL_newlfx($gp)
/* 38F8 */ lw     $t5, 0x38($sp)
/* 38FC */ lw     $a2, 0xBC($s0)
/* 3900 */ lw     $t6, 0x0($t6)
/* 3904 */ sw     $zero, 0x10($sp)
/* 3908 */ sw     $t5, 0x14($sp)
/* 390C */ lw     $t7, 0x0($t6)
/* 3910 */ or     $a0, $zero, $zero
/* 3914 */ or     $a1, $zero, $zero
/* 3918 */ lw     $t9, 0x4($t7)  # gDLL_newlfx[0]
/* 391C */ or     $a3, $zero, $zero
/* 3920 */ jalr   $t9
/* 3924 */ nop
/* 3928 */ b      .L3B4C
/* 392C */ lw     $gp, 0x28($sp)
.L3930:
/* 3930 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 3934 */ lw     $a2, 0xBC($s0)
/* 3938 */ sw     $zero, 0x14($sp)
/* 393C */ lw     $t8, 0x0($t8)
/* 3940 */ sw     $zero, 0x10($sp)
/* 3944 */ or     $a0, $s1, $zero
/* 3948 */ lw     $t0, 0x0($t8)
/* 394C */ or     $a1, $s1, $zero
/* 3950 */ or     $a3, $zero, $zero
/* 3954 */ lw     $t9, 0x4($t0)  # gDLL_newlfx[0]
/* 3958 */ jalr   $t9
/* 395C */ nop
/* 3960 */ b      .L3B4C
/* 3964 */ lw     $gp, 0x28($sp)
.L3968:
/* 3968 */ bne    $a1, $at, .L3A80
/* 396C */ lw     $t1, 0x38($sp)
/* 3970 */ lwc1   $f4, 0xC($t1)
/* 3974 */ lw     $t4, 0xBC($s0)
/* 3978 */ trunc.w.s $f6, $f4
/* 397C */ mfc1   $t3, $f6
/* 3980 */ nop
/* 3984 */ sh     $t3, 0x4($t4)
/* 3988 */ lw     $t5, 0x38($sp)
/* 398C */ lw     $t8, 0xBC($s0)
/* 3990 */ addiu  $t4, $zero, 0x8
/* 3994 */ lwc1   $f8, 0x10($t5)
/* 3998 */ trunc.w.s $f10, $f8
/* 399C */ mfc1   $t7, $f10
/* 39A0 */ nop
/* 39A4 */ sh     $t7, 0x6($t8)
/* 39A8 */ lw     $t0, 0x38($sp)
/* 39AC */ lw     $t2, 0xBC($s0)
/* 39B0 */ lwc1   $f16, 0x14($t0)
/* 39B4 */ trunc.w.s $f18, $f16
/* 39B8 */ mfc1   $t1, $f18
/* 39BC */ nop
/* 39C0 */ sh     $t1, 0x8($t2)
/* 39C4 */ lw     $t3, 0xBC($s0)
/* 39C8 */ sb     $zero, 0x1B($t3)
/* 39CC */ lw     $t5, 0xBC($s0)
/* 39D0 */ sb     $t4, 0x13($t5)
/* 39D4 */ lw     $t6, 0x124($s0)
/* 39D8 */ andi   $t7, $t6, 0x1
/* 39DC */ beql   $t7, $zero, .L3A30
/* 39E0 */ lw     $t4, 0xBC($s0)
/* 39E4 */ lw     $t0, 0xBC($s0)
/* 39E8 */ addiu  $t8, $zero, 0x41
/* 39EC */ lw     $t1, GOT_gDLL_newlfx($gp)
/* 39F0 */ sb     $t8, 0x12($t0)
/* 39F4 */ lw     $t9, 0x38($sp)
/* 39F8 */ lw     $t1, 0x0($t1)
/* 39FC */ lw     $a2, 0xBC($s0)
/* 3A00 */ sw     $zero, 0x10($sp)
/* 3A04 */ sw     $t9, 0x14($sp)
/* 3A08 */ lw     $t2, 0x0($t1)
/* 3A0C */ or     $a0, $zero, $zero
/* 3A10 */ or     $a1, $zero, $zero
/* 3A14 */ lw     $t9, 0x4($t2)  # gDLL_newlfx[0]
/* 3A18 */ or     $a3, $zero, $zero
/* 3A1C */ jalr   $t9
/* 3A20 */ nop
/* 3A24 */ b      .L3A6C
/* 3A28 */ lw     $gp, 0x28($sp)
/* 3A2C */ lw     $t4, 0xBC($s0)
.L3A30:
/* 3A30 */ lw     $t5, GOT_gDLL_newlfx($gp)
/* 3A34 */ addiu  $t3, $zero, 0x1
/* 3A38 */ sb     $t3, 0x12($t4)
/* 3A3C */ lw     $t5, 0x0($t5)
/* 3A40 */ lw     $a2, 0xBC($s0)
/* 3A44 */ sw     $zero, 0x14($sp)
/* 3A48 */ sw     $zero, 0x10($sp)
/* 3A4C */ lw     $t6, 0x0($t5)
/* 3A50 */ or     $a0, $s1, $zero
/* 3A54 */ or     $a1, $s1, $zero
/* 3A58 */ lw     $t9, 0x4($t6)  # gDLL_newlfx[0]
/* 3A5C */ or     $a3, $zero, $zero
/* 3A60 */ jalr   $t9
/* 3A64 */ nop
/* 3A68 */ lw     $gp, 0x28($sp)
.L3A6C:
/* 3A6C */ lw     $v0, 0xBC($s0)
/* 3A70 */ lbu    $t7, 0x13($v0)
/* 3A74 */ xori   $t8, $t7, 0x8
/* 3A78 */ b      .L3B4C
/* 3A7C */ sb     $t8, 0x13($v0)
.L3A80:
/* 3A80 */ addiu  $at, $zero, 0x2
/* 3A84 */ bnel   $a1, $at, .L3B50
/* 3A88 */ lw     $ra, 0x2C($sp)
/* 3A8C */ lw     $t1, 0xBC($s0)
/* 3A90 */ addiu  $t0, $zero, 0x2
/* 3A94 */ sb     $t0, 0x12($t1)
/* 3A98 */ lw     $t2, 0xBC($s0)
/* 3A9C */ sh     $zero, 0xE($t2)
/* 3AA0 */ lw     $t3, 0xBC($s0)
/* 3AA4 */ sb     $zero, 0x1B($t3)
/* 3AA8 */ lw     $t5, 0xBC($s0)
/* 3AAC */ lbu    $t4, 0xD6($s1)
/* 3AB0 */ sh     $t4, 0x10($t5)
/* 3AB4 */ lw     $t6, 0x124($s0)
/* 3AB8 */ andi   $t9, $t6, 0x1
/* 3ABC */ beqz   $t9, .L3B00
/* 3AC0 */ nop
/* 3AC4 */ lw     $t8, GOT_gDLL_newlfx($gp)
/* 3AC8 */ lw     $t7, 0x38($sp)
/* 3ACC */ lw     $a2, 0xBC($s0)
/* 3AD0 */ lw     $t8, 0x0($t8)
/* 3AD4 */ sw     $zero, 0x10($sp)
/* 3AD8 */ sw     $t7, 0x14($sp)
/* 3ADC */ lw     $t0, 0x0($t8)
/* 3AE0 */ or     $a0, $zero, $zero
/* 3AE4 */ or     $a1, $zero, $zero
/* 3AE8 */ lw     $t9, 0x4($t0)  # gDLL_newlfx[0]
/* 3AEC */ or     $a3, $zero, $zero
/* 3AF0 */ jalr   $t9
/* 3AF4 */ nop
/* 3AF8 */ b      .L3B34
/* 3AFC */ lw     $gp, 0x28($sp)
.L3B00:
/* 3B00 */ lw     $t1, GOT_gDLL_newlfx($gp)
/* 3B04 */ lw     $a2, 0xBC($s0)
/* 3B08 */ sw     $zero, 0x14($sp)
/* 3B0C */ lw     $t1, 0x0($t1)
/* 3B10 */ sw     $zero, 0x10($sp)
/* 3B14 */ or     $a0, $s1, $zero
/* 3B18 */ lw     $t2, 0x0($t1)
/* 3B1C */ or     $a1, $s1, $zero
/* 3B20 */ or     $a3, $zero, $zero
/* 3B24 */ lw     $t9, 0x4($t2)  # gDLL_newlfx[0]
/* 3B28 */ jalr   $t9
/* 3B2C */ nop
/* 3B30 */ lw     $gp, 0x28($sp)
.L3B34:
/* 3B34 */ lw     $t9, GOT_mmFree($gp)
/* 3B38 */ lw     $a0, 0xBC($s0)
/* 3B3C */ jalr   $t9
/* 3B40 */ nop
/* 3B44 */ lw     $gp, 0x28($sp)
/* 3B48 */ sw     $zero, 0xBC($s0)
.L3B4C:
/* 3B4C */ lw     $ra, 0x2C($sp)
.L3B50:
/* 3B50 */ lw     $s0, 0x20($sp)
/* 3B54 */ lw     $s1, 0x24($sp)
/* 3B58 */ jr     $ra
/* 3B5C */ addiu  $sp, $sp, 0x30

# First free place in the list, or -1.
glabel projgfxFindFree
/* 3B60 */ lui    $gp, 0x0
/* 3B64 */ ori    $gp, $gp, 0x0
/* 3B68 */ nop
/* 3B6C */ lw     $t7, GOT_bss($gp)
/* 3B70 */ sll    $t6, $zero, 2
/* 3B74 */ or     $v1, $zero, $zero
/* 3B78 */ addiu  $t7, $t7, %lo(bss_0)
/* 3B7C */ or     $v0, $zero, $zero
/* 3B80 */ addu   $a0, $t6, $t7
/* 3B84 */ lw     $t8, 0x0($a0)
.L3B88:
/* 3B88 */ addiu  $v1, $v1, 0x1
/* 3B8C */ slti   $at, $v1, 0x1E
/* 3B90 */ bnez   $t8, .L3B9C
/* 3B94 */ nop
/* 3B98 */ addiu  $v0, $zero, 0x1
.L3B9C:
/* 3B9C */ beqz   $at, .L3BAC
/* 3BA0 */ addiu  $a0, $a0, 0x4
/* 3BA4 */ beql   $v0, $zero, .L3B88
/* 3BA8 */ lw     $t8, 0x0($a0)
.L3BAC:
/* 3BAC */ bnez   $v0, .L3BBC
/* 3BB0 */ addiu  $v1, $v1, -0x1
/* 3BB4 */ jr     $ra
/* 3BB8 */ addiu  $v0, $zero, -0x1
.L3BBC:
/* 3BBC */ or     $v0, $v1, $zero
/* 3BC0 */ jr     $ra
/* 3BC4 */ nop

# Points on a straight line, with speeds of 0.
glabel projgfxStraightLine
/* 3BC8 */ lui    $gp, 0x0
/* 3BCC */ ori    $gp, $gp, 0x0
/* 3BD0 */ nop
/* 3BD4 */ addiu  $sp, $sp, -0x18
/* 3BD8 */ sw     $s3, 0x14($sp)
/* 3BDC */ sw     $s2, 0x10($sp)
/* 3BE0 */ sw     $s1, 0xC($sp)
/* 3BE4 */ sw     $s0, 0x8($sp)
/* 3BE8 */ mtc1   $zero, $f18
/* 3BEC */ lw     $s0, 0x3C($sp)
/* 3BF0 */ or     $s1, $a0, $zero
/* 3BF4 */ or     $s2, $a1, $zero
/* 3BF8 */ or     $s3, $a2, $zero
/* 3BFC */ mov.s  $f2, $f18
/* 3C00 */ blez   $s0, .L3E6C
/* 3C04 */ or     $v0, $zero, $zero
/* 3C08 */ andi   $v1, $s0, 0x1
/* 3C0C */ beql   $v1, $zero, .L3C80
/* 3C10 */ addiu  $t6, $s0, -0x1
/* 3C14 */ lwc1   $f4, 0x4($s1)
/* 3C18 */ lw     $t2, 0x38($sp)
/* 3C1C */ addiu  $t5, $s0, -0x1
/* 3C20 */ add.s  $f6, $f18, $f4
/* 3C24 */ lui    $at, 0x3F80
/* 3C28 */ addiu  $v0, $zero, 0x1
/* 3C2C */ swc1   $f6, 0x0($a3)
/* 3C30 */ lwc1   $f8, 0x4($s2)
/* 3C34 */ lw     $t6, 0x28($sp)
/* 3C38 */ add.s  $f10, $f18, $f8
/* 3C3C */ mtc1   $at, $f8
/* 3C40 */ swc1   $f10, 0x0($t6)
/* 3C44 */ lwc1   $f4, 0x4($s3)
/* 3C48 */ mtc1   $t5, $f10
/* 3C4C */ lw     $t7, 0x2C($sp)
/* 3C50 */ add.s  $f6, $f18, $f4
/* 3C54 */ cvt.s.w $f4, $f10
/* 3C58 */ swc1   $f6, 0x0($t7)
/* 3C5C */ lw     $t8, 0x30($sp)
/* 3C60 */ swc1   $f18, 0x0($t8)
/* 3C64 */ div.s  $f6, $f8, $f4
/* 3C68 */ lw     $t9, 0x34($sp)
/* 3C6C */ swc1   $f18, 0x0($t9)
/* 3C70 */ swc1   $f18, 0x0($t2)
/* 3C74 */ beq    $v0, $s0, .L3E6C
/* 3C78 */ add.s  $f2, $f18, $f6
/* 3C7C */ addiu  $t6, $s0, -0x1
.L3C80:
/* 3C80 */ mtc1   $t6, $f8
/* 3C84 */ sll    $v1, $v0, 2
/* 3C88 */ lw     $t2, 0x38($sp)
/* 3C8C */ cvt.s.w $f4, $f8
/* 3C90 */ lui    $at, 0x3F80
/* 3C94 */ mtc1   $at, $f10
/* 3C98 */ lw     $t7, 0x28($sp)
/* 3C9C */ lw     $t8, 0x2C($sp)
/* 3CA0 */ lw     $t9, 0x30($sp)
/* 3CA4 */ lw     $t5, 0x34($sp)
/* 3CA8 */ sll    $t6, $s0, 2
/* 3CAC */ addu   $a0, $a3, $v1
/* 3CB0 */ addu   $t4, $t6, $t2
/* 3CB4 */ addu   $t3, $t2, $v1
/* 3CB8 */ addu   $a1, $t7, $v1
/* 3CBC */ div.s  $f0, $f10, $f4
/* 3CC0 */ addu   $a2, $t8, $v1
/* 3CC4 */ addu   $t0, $t9, $v1
/* 3CC8 */ addu   $t1, $t5, $v1
/* 3CCC */ lwc1   $f14, 0x4($s1)
/* 3CD0 */ lwc1   $f12, 0x8($s1)
/* 3CD4 */ addiu  $t3, $t3, 0x8
/* 3CD8 */ sub.s  $f12, $f12, $f14
/* 3CDC */ mul.s  $f16, $f12, $f2
/* 3CE0 */ beql   $t3, $t4, .L3DBC
/* 3CE4 */ add.s  $f12, $f16, $f14
/* 3CE8 */ add.s  $f12, $f16, $f14
.L3CEC:
/* 3CEC */ addiu  $t3, $t3, 0x8
/* 3CF0 */ addiu  $a0, $a0, 0x8
/* 3CF4 */ addiu  $a1, $a1, 0x8
/* 3CF8 */ swc1   $f12, -0x8($a0)
/* 3CFC */ lwc1   $f12, 0x4($s2)
/* 3D00 */ lwc1   $f10, 0x8($s2)
/* 3D04 */ addiu  $a2, $a2, 0x8
/* 3D08 */ addiu  $t0, $t0, 0x8
/* 3D0C */ sub.s  $f10, $f10, $f12
/* 3D10 */ addiu  $t1, $t1, 0x8
/* 3D14 */ mul.s  $f10, $f10, $f2
/* 3D18 */ add.s  $f12, $f10, $f12
/* 3D1C */ swc1   $f12, -0x8($a1)
/* 3D20 */ lwc1   $f12, 0x4($s3)
/* 3D24 */ lwc1   $f10, 0x8($s3)
/* 3D28 */ sub.s  $f10, $f10, $f12
/* 3D2C */ mul.s  $f10, $f10, $f2
/* 3D30 */ add.s  $f2, $f2, $f0
/* 3D34 */ add.s  $f12, $f10, $f12
/* 3D38 */ swc1   $f12, -0x8($a2)
/* 3D3C */ swc1   $f18, -0x8($t0)
/* 3D40 */ swc1   $f18, -0x8($t1)
/* 3D44 */ swc1   $f18, -0x10($t3)
/* 3D48 */ lwc1   $f12, 0x4($s1)
/* 3D4C */ lwc1   $f10, 0x8($s1)
/* 3D50 */ sub.s  $f10, $f10, $f12
/* 3D54 */ mul.s  $f10, $f10, $f2
/* 3D58 */ add.s  $f12, $f10, $f12
/* 3D5C */ swc1   $f12, -0x4($a0)
/* 3D60 */ lwc1   $f12, 0x4($s2)
/* 3D64 */ lwc1   $f10, 0x8($s2)
/* 3D68 */ sub.s  $f10, $f10, $f12
/* 3D6C */ mul.s  $f10, $f10, $f2
/* 3D70 */ add.s  $f12, $f10, $f12
/* 3D74 */ swc1   $f12, -0x4($a1)
/* 3D78 */ lwc1   $f12, 0x4($s3)
/* 3D7C */ lwc1   $f10, 0x8($s3)
/* 3D80 */ sub.s  $f10, $f10, $f12
/* 3D84 */ mul.s  $f10, $f10, $f2
/* 3D88 */ add.s  $f2, $f2, $f0
/* 3D8C */ add.s  $f12, $f10, $f12
/* 3D90 */ swc1   $f12, -0x4($a2)
/* 3D94 */ swc1   $f18, -0x4($t0)
/* 3D98 */ swc1   $f18, -0x4($t1)
/* 3D9C */ swc1   $f18, -0xC($t3)
/* 3DA0 */ lwc1   $f14, 0x4($s1)
/* 3DA4 */ lwc1   $f12, 0x8($s1)
/* 3DA8 */ sub.s  $f12, $f12, $f14
/* 3DAC */ mul.s  $f16, $f12, $f2
/* 3DB0 */ bnel   $t3, $t4, .L3CEC
/* 3DB4 */ add.s  $f12, $f16, $f14
/* 3DB8 */ add.s  $f12, $f16, $f14
.L3DBC:
/* 3DBC */ addiu  $a0, $a0, 0x8
/* 3DC0 */ addiu  $a1, $a1, 0x8
/* 3DC4 */ addiu  $a2, $a2, 0x8
/* 3DC8 */ swc1   $f12, -0x8($a0)
/* 3DCC */ lwc1   $f10, 0x8($s2)
/* 3DD0 */ lwc1   $f12, 0x4($s2)
/* 3DD4 */ addiu  $t0, $t0, 0x8
/* 3DD8 */ addiu  $t1, $t1, 0x8
/* 3DDC */ sub.s  $f10, $f10, $f12
/* 3DE0 */ mul.s  $f10, $f10, $f2
/* 3DE4 */ add.s  $f12, $f10, $f12
/* 3DE8 */ swc1   $f12, -0x8($a1)
/* 3DEC */ lwc1   $f10, 0x8($s3)
/* 3DF0 */ lwc1   $f12, 0x4($s3)
/* 3DF4 */ sub.s  $f10, $f10, $f12
/* 3DF8 */ mul.s  $f10, $f10, $f2
/* 3DFC */ add.s  $f2, $f2, $f0
/* 3E00 */ add.s  $f12, $f10, $f12
/* 3E04 */ swc1   $f12, -0x8($a2)
/* 3E08 */ swc1   $f18, -0x8($t0)
/* 3E0C */ swc1   $f18, -0x8($t1)
/* 3E10 */ swc1   $f18, -0x8($t3)
/* 3E14 */ lwc1   $f10, 0x8($s1)
/* 3E18 */ lwc1   $f12, 0x4($s1)
/* 3E1C */ sub.s  $f10, $f10, $f12
/* 3E20 */ mul.s  $f10, $f10, $f2
/* 3E24 */ add.s  $f12, $f10, $f12
/* 3E28 */ swc1   $f12, -0x4($a0)
/* 3E2C */ lwc1   $f10, 0x8($s2)
/* 3E30 */ lwc1   $f12, 0x4($s2)
/* 3E34 */ sub.s  $f10, $f10, $f12
/* 3E38 */ mul.s  $f10, $f10, $f2
/* 3E3C */ add.s  $f12, $f10, $f12
/* 3E40 */ swc1   $f12, -0x4($a1)
/* 3E44 */ lwc1   $f10, 0x8($s3)
/* 3E48 */ lwc1   $f12, 0x4($s3)
/* 3E4C */ sub.s  $f10, $f10, $f12
/* 3E50 */ mul.s  $f10, $f10, $f2
/* 3E54 */ add.s  $f2, $f2, $f0
/* 3E58 */ add.s  $f12, $f10, $f12
/* 3E5C */ swc1   $f12, -0x4($a2)
/* 3E60 */ swc1   $f18, -0x4($t0)
/* 3E64 */ swc1   $f18, -0x4($t1)
/* 3E68 */ swc1   $f18, -0x4($t3)
.L3E6C:
/* 3E6C */ lw     $s0, 0x8($sp)
/* 3E70 */ lw     $s1, 0xC($sp)
/* 3E74 */ lw     $s2, 0x10($sp)
/* 3E78 */ lw     $s3, 0x14($sp)
/* 3E7C */ jr     $ra
/* 3E80 */ addiu  $sp, $sp, 0x18
/* 3E84 */ nop
/* 3E88 */ nop
/* 3E8C */ nop

dll_rodata
ro_0:
    .asciz "no free magic effects\n"
    .balign 4
    .asciz "warning in projgfx dll no spare memory available\n"
    .balign 4
    .asciz "warning in projgfx dll no spare memory available\n"
    .balign 4
    .asciz "ERRROR 3 %d \n"
    .balign 4
    .asciz "ERRROR 1 %d\n"
    .balign 4
    .asciz "ERRROR 2 %d  a1 %f a2 %f\n"
    .balign 4
    .asciz "warning in projgfx dll no spare memory available\n"
    .balign 4

dll_data
data_0:
    .word 0xFC121603
    .word 0xFFFFFFF8
    .word 0xFC121603
    .word 0xFFFFFFF8
data_10:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0xCB024000
    .word 0xEF182C00
    .word 0xC8112008
    .word 0xEF182C00
    .word 0xC8112230
    .word 0xEF182C00
    .word 0xC8112038
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8104A50
    .word 0xEF182C00
    .word 0xC81049D8
data_90:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104340
    .word 0xEF182C00
    .word 0x00104340
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0xCB024000
    .word 0xEF182C00
    .word 0xC8112008
    .word 0xEF182C00
    .word 0xC8112230
    .word 0xEF182C00
    .word 0xC8112038
    .word 0xEF182C00
    .word 0xC8104340
    .word 0xEF182C00
    .word 0xC8104340
    .word 0xEF182C00
    .word 0xC8104B50
    .word 0xEF182C00
    .word 0xC8104B50
data_110:
    .word 0xFC41FFFF
    .word 0xFFFFF638
    .word 0xFC41FFFF
    .word 0xFFFFF638
data_120:
    .word 0xEF180C00
    .word 0x03024000
    .word 0xEF180C00
    .word 0x00112008
    .word 0xEF180C00
    .word 0x00112230
    .word 0xEF180C00
    .word 0x00112038
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x00104A50
    .word 0xEF180C00
    .word 0x001049D8
    .word 0xEF180C00
    .word 0xCB024000
    .word 0xEF180C00
    .word 0xC8112008
    .word 0xEF180C00
    .word 0xC8112230
    .word 0xEF180C00
    .word 0xC8112038
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC8104A50
    .word 0xEF180C00
    .word 0xC81049D8
data_1A0:
    .word 0xFC121803
    .word 0xFF0FFFFF
    .word 0xFC121803
    .word 0xFF0FFFFF
data_1B0:
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
data_230:
    .word 0xFC41C683
    .word 0xFF8FFFFF
    .word 0xFC41C683
    .word 0xFF8FFFFF
data_240:
    .word 0xEF080C00
    .word 0x0C184240
    .word 0xEF080C00
    .word 0x005461C8
    .word 0xEF080C00
    .word 0x00546A70
    .word 0xEF080C00
    .word 0x005469F8
    .word 0xEF080C00
    .word 0x00504240
    .word 0xEF080C00
    .word 0x005041C8
    .word 0xEF080C00
    .word 0x00504A50
    .word 0xEF080C00
    .word 0x005049D8
    .word 0xEF080C00
    .word 0x0C184240
    .word 0xEF080C00
    .word 0x005461C8
    .word 0xEF080C00
    .word 0x00546A70
    .word 0xEF080C00
    .word 0x005469F8
    .word 0xEF080C00
    .word 0x00504240
    .word 0xEF080C00
    .word 0x005041C8
    .word 0xEF080C00
    .word 0x00504A50
    .word 0xEF080C00
    .word 0x005049D8
data_2C0:
    .word 0xFC12160B
    .word 0xFFFFFFF8
    .word 0xFC12160B
    .word 0xFFFFFFF8
data_2D0:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
data_310:
    .word 0xFC45FFFF
    .word 0xFFFFF638
    .word 0xFC45FFFF
    .word 0xFFFFF638
data_320:
    .word 0xEF180C00
    .word 0x03024000
    .word 0xEF180C00
    .word 0x00112008
    .word 0xEF180C00
    .word 0x00112230
    .word 0xEF180C00
    .word 0x00112038
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x00104A50
    .word 0xEF180C00
    .word 0x001049D8
data_360:
    .word 0xFC12166B
    .word 0xF0FFFE38
    .word 0xFC12166B
    .word 0xF0FFFE38
data_370:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
data_3B0:
    .word 0xFC35FFFF
    .word 0x4FFC7638
    .word 0xFC35FFFF
    .word 0x4FFC7638
data_3C0:
    .word 0xEF180C00
    .word 0x03024000
    .word 0xEF180C00
    .word 0x00112008
    .word 0xEF180C00
    .word 0x00112230
    .word 0xEF180C00
    .word 0x00112038
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x00104A50
    .word 0xEF180C00
    .word 0x001049D8
data_400:
    .word 0xFC26A04D
    .word 0x11409249
    .word 0xFC26A004
    .word 0x1F0C93FF
data_410:
    .word 0xEF192C00
    .word 0x03024000
    .word 0xEF192C00
    .word 0x00112008
    .word 0xEF192C00
    .word 0x00112230
    .word 0xEF192C00
    .word 0x00112038
    .word 0xEF192C00
    .word 0x00104240
    .word 0xEF192C00
    .word 0x001041C8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0xCB024000
    .word 0xEF192C00
    .word 0xC8112008
    .word 0xEF192C00
    .word 0xC8112230
    .word 0xEF192C00
    .word 0xC8112038
    .word 0xEF192C00
    .word 0xC8104240
    .word 0xEF192C00
    .word 0xC81041C8
    .word 0xEF192C00
    .word 0xC8104A50
    .word 0xEF192C00
    .word 0xC81049D8
data_490:
    .word 0xFC22AA04
    .word 0x1F0C93FF
    .word 0xFC22AA04
    .word 0x1F0C93FF
data_4A0:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0xCB024000
    .word 0xEF182C00
    .word 0xC8112008
    .word 0xEF182C00
    .word 0xC8112230
    .word 0xEF182C00
    .word 0xC8112038
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8104A50
    .word 0xEF182C00
    .word 0xC81049D8
data_520:
    .word 0xFC22AA04
    .word 0x1F1093FF
    .word 0xFC22AA04
    .word 0x1F1093FF
data_530:
    .word 0xFC25A804
    .word 0x1F0C93FF
    .word 0xFC25A804
    .word 0x1F0C93FF
data_540:
    .word 0xFC25A803
    .word 0x1F0C93FF
    .word 0xFC25A803
    .word 0x1F0C93FF
data_550:
    .word 0xFC119623
    .word 0xFF2FFFFF
    .word 0xFC1196AC
    .word 0xF0FFFE38
data_560:
    .word 0xFC367EA0
    .word 0x5F0EF3FF
    .word 0xFC367EA0
    .word 0x5F0EF3FF
data_570:
    .word 0xEF082C00
    .word 0x00504240
    .word 0xEF082C00
    .word 0x005041C8
    .word 0xEF082C00
    .word 0x00553078
    .word 0xEF082C00
    .word 0x005045D8
    .word 0xEF082C00
    .word 0x00504240
    .word 0xEF082C00
    .word 0x005041C8
    .word 0xEF082C00
    .word 0x00553078
    .word 0xEF082C00
    .word 0x005045D8
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8113078
    .word 0xEF182C00
    .word 0xC81045D8
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC81045F8
    .word 0xEF182C00
    .word 0xC81045D8
data_5F0:
    .word 0xEF080C00
    .word 0x00504240
    .word 0xEF080C00
    .word 0x005041C8
    .word 0xEF080C00
    .word 0x00553078
    .word 0xEF080C00
    .word 0x005045D8
    .word 0xEF080C00
    .word 0x00504240
    .word 0xEF080C00
    .word 0x005041C8
    .word 0xEF080C00
    .word 0x00553078
    .word 0xEF080C00
    .word 0x005045D8
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC8113078
    .word 0xEF180C00
    .word 0xC81045D8
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC81045F8
    .word 0xEF180C00
    .word 0xC81045D8
data_670:
    .word 0xEF082C80
    .word 0x00504240
    .word 0xEF082C80
    .word 0x005041C8
    .word 0xEF082C80
    .word 0x00553078
    .word 0xEF082C80
    .word 0x00504B50
    .word 0xEF082C80
    .word 0x00504240
    .word 0xEF082C80
    .word 0x005041C8
    .word 0xEF082C80
    .word 0x00553078
    .word 0xEF082C80
    .word 0x00504B50
    .word 0xEF182C80
    .word 0xC8104240
    .word 0xEF182C80
    .word 0xC81041C8
    .word 0xEF182C80
    .word 0xC8113078
    .word 0xEF182C80
    .word 0xC8104B50
    .word 0xEF182C80
    .word 0xC8104240
    .word 0xEF182C80
    .word 0xC81041C8
    .word 0xEF182C80
    .word 0xC81045F8
    .word 0xEF182C80
    .word 0xC8104B50
data_6F0:
    .word 0xFC22AA04
    .word 0x1F0C93FF
    .word 0xFC22AA04
    .word 0x1F0C93FF
data_700:
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00113078
    .word 0xEF182C00
    .word 0x001045D8
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x001045F8
    .word 0xEF182C00
    .word 0x001045D8
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8113078
    .word 0xEF182C00
    .word 0xC81045D8
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC81045F8
    .word 0xEF182C00
    .word 0xC81045D8
data_780:
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x00113078
    .word 0xEF180C00
    .word 0x001045D8
    .word 0xEF180C00
    .word 0x00104240
    .word 0xEF180C00
    .word 0x001041C8
    .word 0xEF180C00
    .word 0x001045F8
    .word 0xEF180C00
    .word 0x001045D8
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC8113078
    .word 0xEF180C00
    .word 0xC81045D8
    .word 0xEF180C00
    .word 0xC8104240
    .word 0xEF180C00
    .word 0xC81041C8
    .word 0xEF180C00
    .word 0xC81045F8
    .word 0xEF180C00
    .word 0xC81045D8
data_800:
    .word 0xFC121603
    .word 0xFFFFFFF8
    .word 0xFC121603
    .word 0xFFFFFFF8
data_810:
    .word 0xEF182C00
    .word 0x00112E10
    .word 0xEF182C00
    .word 0x00112D18
    .word 0xEF182C00
    .word 0x00112E10
    .word 0xEF182C00
    .word 0x00112D18
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0xC8112E10
    .word 0xEF182C00
    .word 0xC8112D18
    .word 0xEF182C00
    .word 0xC8112E10
    .word 0xEF182C00
    .word 0xC8112D18
    .word 0xEF182C00
    .word 0xC8104E50
    .word 0xEF182C00
    .word 0xC8104DD8
    .word 0xEF182C00
    .word 0xC8104E50
    .word 0xEF182C00
    .word 0xC8104DD8
data_890:
    .word 0xFC121603
    .word 0xFFFFFFF8
    .word 0xFC121603
    .word 0xFFFFFFF8
data_8A0:
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00111338
    .word 0xEF182C00
    .word 0x00111038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00111338
    .word 0xEF182C00
    .word 0x00111038
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8111338
    .word 0xEF182C00
    .word 0xC8111038
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8111338
    .word 0xEF182C00
    .word 0xC8111038
data_920:
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8113078
    .word 0xEF182C00
    .word 0xC8105858
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8113078
    .word 0xEF182C00
    .word 0xC8105858
data_960:
    .word 0xFC121803
    .word 0xFF0FFFFF
    .word 0xFC121803
    .word 0xFF0FFFFF
data_970:
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104E50
    .word 0xEF182C00
    .word 0x00104DD8
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
    .word 0xEF182C00
    .word 0x00104B50
data_9F0:
    .word 0xFC26A004
    .word 0x1F1093FF
    .word 0xFC26A004
    .word 0x1F1093FF
data_A00:
    .word 0xEF192C00
    .word 0x00104E50
    .word 0xEF192C00
    .word 0x00104DD8
    .word 0xEF192C00
    .word 0x00104E50
    .word 0xEF192C00
    .word 0x00104DD8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0x00104E50
    .word 0xEF192C00
    .word 0x00104DD8
    .word 0xEF192C00
    .word 0x00104E50
    .word 0xEF192C00
    .word 0x00104DD8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
data_A80:
    .word 0xFC121603
    .word 0xFF0FFFFF
    .word 0xFC121603
    .word 0xFF0FFFFF
data_A90:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112248
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112278
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0xCB024000
    .word 0xEF182C00
    .word 0xC8112248
    .word 0xEF182C00
    .word 0xC8112230
    .word 0xEF182C00
    .word 0xC8112278
    .word 0xEF182C00
    .word 0xC8104240
    .word 0xEF182C00
    .word 0xC81041C8
    .word 0xEF182C00
    .word 0xC8104A50
    .word 0xEF182C00
    .word 0xC81049D8
data_B10:
    .word 0xFC26A004
    .word 0x1F0C93FF
    .word 0xFC26A004
    .word 0x1F0C93FF
data_B20:
    .word 0xEF192C00
    .word 0x03024000
    .word 0xEF192C00
    .word 0x00112248
    .word 0xEF192C00
    .word 0x00112230
    .word 0xEF192C00
    .word 0x00112278
    .word 0xEF192C00
    .word 0x00104240
    .word 0xEF192C00
    .word 0x001041C8
    .word 0xEF192C00
    .word 0x00104A50
    .word 0xEF192C00
    .word 0x001049D8
    .word 0xEF192C00
    .word 0xCB024000
    .word 0xEF192C00
    .word 0xC8112248
    .word 0xEF192C00
    .word 0xC8112230
    .word 0xEF192C00
    .word 0xC8112278
    .word 0xEF192C00
    .word 0xC8104240
    .word 0xEF192C00
    .word 0xC81041C8
    .word 0xEF192C00
    .word 0xC8104A50
    .word 0xEF192C00
    .word 0xC81049D8
data_BA0:
    .word 0xFC55FE04
    .word 0x1FFCFDFE
    .word 0xFC55FE04
    .word 0x1FFCFDFE
data_BB0:
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
    .word 0xEF182C00
    .word 0x03024000
    .word 0xEF182C00
    .word 0x00112008
    .word 0xEF182C00
    .word 0x00112230
    .word 0xEF182C00
    .word 0x00112038
    .word 0xEF182C00
    .word 0x00104240
    .word 0xEF182C00
    .word 0x001041C8
    .word 0xEF182C00
    .word 0x00104A50
    .word 0xEF182C00
    .word 0x001049D8
data_C30:
    .word data_0
data_C34:
    .word data_10
    .word 0x0000000F
    .word 0x00000000
data_C40:
    .word data_1A0
data_C44:
    .word data_1B0
    .word 0x00000007
    .word 0x00000004
data_C50:
    .word data_2C0
data_C54:
    .word data_2D0
    .word 0x00000007
    .word 0x00000000
data_C60:
    .word data_360
data_C64:
    .word data_370
    .word 0x00000007
    .word 0x00000000
data_C70:
    .word data_490
data_C74:
    .word data_4A0
    .word 0x0000000F
    .word 0x00000000
data_C80:
    .word data_520
data_C84:
    .word data_4A0
    .word 0x00000007
    .word 0x00000004
data_C90:
    .word data_530
data_C94:
    .word data_4A0
    .word 0x00000007
    .word 0x00000000
data_CA0:
    .word data_540
data_CA4:
    .word data_4A0
    .word 0x00000007
    .word 0x00000000
data_CB0:
    .word data_800
data_CB4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_CC0:
    .word data_800
data_CC4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_CD0:
    .word data_800
data_CD4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_CE0:
    .word data_800
data_CE4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_CF0:
    .word data_490
data_CF4:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_D00:
    .word data_520
data_D04:
    .word data_810
    .word 0x0000000F
    .word 0x00000006
data_D10:
    .word data_530
data_D14:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_D20:
    .word data_540
data_D24:
    .word data_810
    .word 0x0000000F
    .word 0x00000002
data_D30:
    .word data_890
data_D34:
    .word data_8A0
    .word 0x0000000F
    .word 0x00000000
data_D40:
    .word data_890
data_D44:
    .word data_8A0
    .word 0x0000000F
    .word 0x00000000
data_D50:
    .word data_890
data_D54:
    .word data_8A0
    .word 0x0000000F
    .word 0x00000000
data_D60:
    .word data_890
data_D64:
    .word data_8A0
    .word 0x0000000F
    .word 0x00000000
data_D70:
    .word data_490
data_D74:
    .word data_920
    .word 0x00000007
    .word 0x00000000
data_D80:
    .word data_520
data_D84:
    .word data_920
    .word 0x00000007
    .word 0x00000004
data_D90:
    .word data_530
data_D94:
    .word data_920
    .word 0x00000007
    .word 0x00000000
data_DA0:
    .word data_540
data_DA4:
    .word data_920
    .word 0x00000007
    .word 0x00000000
data_DB0:
    .word data_A80
data_DB4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_DC0:
    .word data_1A0
data_DC4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000004
data_DD0:
    .word data_2C0
data_DD4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_DE0:
    .word data_360
data_DE4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_DF0:
    .word data_490
data_DF4:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_E00:
    .word data_520
data_E04:
    .word data_A90
    .word 0x0000000F
    .word 0x00000004
data_E10:
    .word data_530
data_E14:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_E20:
    .word data_540
data_E24:
    .word data_A90
    .word 0x0000000F
    .word 0x00000000
data_E30:
    .word data_400
data_E34:
    .word data_410
    .word 0x0000000F
    .word 0x00000000
data_E40:
    .word data_B10
data_E44:
    .word data_B20
    .word 0x00000007
    .word 0x00000000
data_E50:
    .word data_960
data_E54:
    .word data_970
    .word 0x00000007
    .word 0x00000002
data_E60:
    .word data_9F0
data_E64:
    .word data_A00
    .word 0x00000007
    .word 0x00000002
data_E70:
    .word data_BA0
data_E74:
    .word data_BB0
    .word 0x0000000B
    .word 0x00000000
data_E80:
    .word data_0
data_E84:
    .word data_90
    .word 0x0000000F
    .word 0x00000000
data_E90:
    .word data_110
data_E94:
    .word data_120
    .word 0x0000000F
    .word 0x00000000
data_EA0:
    .word data_230
data_EA4:
    .word data_240
    .word 0x00000007
    .word 0x00000004
data_EB0:
    .word data_310
data_EB4:
    .word data_320
    .word 0x00000007
    .word 0x00000000
data_EC0:
    .word data_3B0
data_EC4:
    .word data_3C0
    .word 0x00000007
    .word 0x00000000
data_ED0:
    .word data_110
data_ED4:
    .word data_120
    .word 0x0000000F
    .word 0x00000000
data_EE0:
    .word data_230
data_EE4:
    .word data_240
    .word 0x00000007
    .word 0x00000004
data_EF0:
    .word data_310
data_EF4:
    .word data_320
    .word 0x00000007
    .word 0x00000000
data_F00:
    .word data_3B0
data_F04:
    .word data_3C0
    .word 0x00000007
    .word 0x00000000
data_F10:
    .word data_550
data_F14:
    .word data_570
    .word 0x0000000F
    .word 0x00000000
data_F20:
    .word data_6F0
data_F24:
    .word data_700
    .word 0x0000000F
    .word 0x00000000
data_F30:
    .word data_550
data_F34:
    .word data_5F0
    .word 0x0000000F
    .word 0x00000000
data_F40:
    .word data_6F0
data_F44:
    .word data_780
    .word 0x0000000F
    .word 0x00000000
data_F50:
    .word data_560
data_F54:
    .word data_570
    .word 0x0000000F
    .word 0x00000000
data_F60:
    .word data_560
data_F64:
    .word data_670
    .word 0x0000000F
    .word 0x00000000
    .word 0xF5101000
    .word 0x00014050
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100900
    .word 0x01010441
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF5100540
    .word 0x0200C832
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF5100350
    .word 0x03008C23
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5101000
    .word 0x00080050
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100900
    .word 0x01080441
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF5100540
    .word 0x02080832
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF5100350
    .word 0x03080C23
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5101000
    .word 0x00014200
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100900
    .word 0x01010601
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF5100540
    .word 0x0200CA02
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF5100350
    .word 0x03008E03
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5100400
    .word 0x00018050
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100280
    .word 0x01414441
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF51002A0
    .word 0x02810832
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF51002A8
    .word 0x03C0CC23
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5100400
    .word 0x00080050
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100280
    .word 0x01480441
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF51002A0
    .word 0x02880832
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF51002A8
    .word 0x03C80C23
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5100400
    .word 0x00018200
    .word 0xF2000000
    .word 0x0007C07C
    .word 0xF5100280
    .word 0x01414601
    .word 0xF2000000
    .word 0x0103C03C
    .word 0xF51002A0
    .word 0x02810A02
    .word 0xF2000000
    .word 0x0201C01C
    .word 0xF51002A8
    .word 0x03C0CE03
    .word 0xF2000000
    .word 0x0300C00C
    .word 0xF5180800
    .word 0x00010040
    .word 0xF5180440
    .word 0x0100C431
    .word 0xF5180250
    .word 0x02008822
    .word 0xF5180254
    .word 0x03008822
    .word 0xF2000000
    .word 0x0003C03C
    .word 0xF2000000
    .word 0x0001C01C
    .word 0xF2000000
    .word 0x0000C00C
    .word 0xF2000000
    .word 0x0000C00C
    .word 0x00040500
    .word 0x05010105
    .word 0x06010602
    .word 0x02060702
    .word 0x07030307
    .word 0x04030400
    .word 0x9696FFC8
    .word 0x96FF96FF
    .word 0x96FFFF96
    .word 0xFF969600
data_1158:
    .word 0x00010300
    .word 0x03020001
    .word 0x03000302
    .word 0x00010500
    .word 0x05040203
    .word 0x07020706
    .word 0x00030400
    .word 0x04010104
    .word 0x05010502
    .word 0x02050302
    .word 0x03000004
    .word 0x03000301
    .word 0x01030601
    .word 0x06020206
    .word 0x07020703
    .word 0x03070403
    .word 0x04000006
    .word 0x07000701
    .word 0x01070801
    .word 0x08020208
    .word 0x09020903
    .word 0x03090A03
    .word 0x0A04040A
    .word 0x0B040B05
    .word 0x050B0605
    .word 0x06000001
    .word 0x05000504
    .word 0x02030702
    .word 0x07060000
data_11CC:
    .word 0x02020406
    .word 0x080C0400
data_11D4:
    .word 0x00020408
    .word 0x0E160400
data_11DC:
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0xBEDDB22D  # -0.433f
    .word 0xBE800000  # -0.25f
    .word 0x00000000
    .word 0x3EDDB22D  # 0.433f
    .word 0xBE800000  # -0.25f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0xBF34FDF4  # -0.707f
    .word 0xBF34FDF4  # -0.707f
    .word 0x00000000
    .word 0x3F34FDF4  # 0.707f
    .word 0xBF34FDF4  # -0.707f
    .word 0x00000000
    .word 0x3F34FDF4  # 0.707f
    .word 0x3F34FDF4  # 0.707f
    .word 0x00000000
    .word 0xBF34FDF4  # -0.707f
    .word 0x3F34FDF4  # 0.707f
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x3F5DB22D  # 0.866f
    .word 0xBF000000  # -0.5f
    .word 0x00000000
    .word 0x3F5DB22D  # 0.866f
    .word 0x3F000000  # 0.5f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0xBF5DB22D  # -0.866f
    .word 0x3F000000  # 0.5f
    .word 0x00000000
    .word 0xBF5DB22D  # -0.866f
    .word 0xBF000000  # -0.5f
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
data_1308:
    .word 0x02020403
    .word 0x04060400
data_1310:
    .word 0x00020408
    .word 0x0B0F1500
    .word 0x00000000
data_131C:
    .word 0x00000000
data_1320:
    .word 0x00000000
data_1324:
    .word 0x00000000
data_1328:
    .word 0x00000000
data_132C:
    .word 0x00000000
data_1330:
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x4
bss_4: .space 0x4
bss_8: .space 0x6C
bss_74: .space 0x4
bss_78: .space 0x8
