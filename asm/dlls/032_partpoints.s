# DLL 32 (id 0x20): partpoints (particle effects around enemies; also holds unused strings that would dump float arrays as C source)
# text 0x1E30, rodata 0x60, data 0x1870, bss 0x20
.include "dll.inc"

dll_header 6, 1, 1
dll_ctor   partpoints_ctor
dll_dtor   partpoints_dtor
dll_export partpointsEmptyExport0  # 0
dll_export partpointsEmptyExport1  # 1
dll_export partpointsPartfxAtJoints  # 2
dll_export partpointsPartfxAtHeight  # 3
dll_export partpointsDrawJointSheets  # 4
dll_export partpointsPartfxOnParts  # 5
dll_header_end

dll_got
got_import texLoad, 0x10
got_import mmAlloc, 0x14
got_import mmFree, 0x18
got_import texFreeTexture, 0x1C
got_import D_80092A70, 0x20
got_import mtxfTransformPoint, 0x24
got_import D_80092A74, 0x28
got_import gDLL_partfx, 0x2C
got_import mathRnd, 0x30
got_import bitTableGet, 0x34
got_import bitTableSet, 0x38
got_import D_8008C950, 0x3C
got_import D_8008C958, 0x40
got_import gDLL_amsfx, 0x44
got_import dlSetPrimColour, 0x48
got_import texSetup, 0x4C
got_import camPushTransform, 0x50
got_import dlSetGeometryMode, 0x54
got_import dlSetEnvColour, 0x58
got_import dlSetCombine, 0x5C
got_import dlSetOtherMode, 0x60
got_import dlTriangles, 0x64
got_import objGetPlayer, 0x68
got_import camGetView, 0x6C
got_import sqrtf, 0x70
got_import vec3fRotate, 0x74
dll_gp_relocs
    .word partpoints_ctor
    .word partpoints_dtor
    .word partpointsPartfxAtJoints
    .word partpointsPartfxAtHeight
    .word partpointsDrawJointSheets
    .word partpointsPartfxOnParts
    .word partpointsIsFacing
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

glabel partpoints_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x20
/* 0010 */ sw     $ra, 0x1C($sp)
/* 0014 */ sw     $gp, 0x18($sp)
/* 0018 */ sw     $s0, 0x14($sp)
/* 001C */ sw     $a0, 0x20($sp)
/* 0020 */ lw     $t9, GOT_texLoad($gp)
/* 0024 */ addiu  $a0, $zero, 0x16B
/* 0028 */ jalr   $t9
/* 002C */ nop
/* 0030 */ lw     $gp, 0x18($sp)
/* 0034 */ addiu  $a0, $zero, 0x201
/* 0038 */ lw     $t9, GOT_texLoad($gp)
/* 003C */ lw     $at, GOT_data($gp)
/* 0040 */ jalr   $t9
/* 0044 */ sw     $v0, %lo(data_1828)($at)
/* 0048 */ lw     $gp, 0x18($sp)
/* 004C */ addiu  $a0, $zero, 0x140
/* 0050 */ addiu  $a1, $zero, 0x15
/* 0054 */ lw     $t9, GOT_mmAlloc($gp)
/* 0058 */ lw     $at, GOT_data($gp)
/* 005C */ or     $a2, $zero, $zero
/* 0060 */ jalr   $t9
/* 0064 */ sw     $v0, %lo(data_182C)($at)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ addiu  $a0, $zero, 0x140
/* 0070 */ addiu  $a1, $zero, 0x15
/* 0074 */ lw     $s0, GOT_bss($gp)
/* 0078 */ or     $a2, $zero, $zero
/* 007C */ addiu  $s0, $s0, %lo(bss_0)
/* 0080 */ sw     $v0, 0x0($s0)
/* 0084 */ lw     $t9, GOT_mmAlloc($gp)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ sw     $v0, 0x4($s0)
/* 0098 */ addiu  $a0, $zero, 0x140
/* 009C */ lw     $t9, GOT_mmAlloc($gp)
/* 00A0 */ addiu  $a1, $zero, 0x15
/* 00A4 */ or     $a2, $zero, $zero
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x18($sp)
/* 00B4 */ sw     $v0, 0x8($s0)
/* 00B8 */ addiu  $a0, $zero, 0x140
/* 00BC */ lw     $t9, GOT_mmAlloc($gp)
/* 00C0 */ addiu  $a1, $zero, 0x15
/* 00C4 */ or     $a2, $zero, $zero
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ sw     $v0, 0xC($s0)
/* 00D8 */ addiu  $a0, $zero, 0x140
/* 00DC */ lw     $t9, GOT_mmAlloc($gp)
/* 00E0 */ addiu  $a1, $zero, 0x15
/* 00E4 */ or     $a2, $zero, $zero
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ sw     $v0, 0x10($s0)
/* 00F8 */ addiu  $a0, $zero, 0x140
/* 00FC */ lw     $t9, GOT_mmAlloc($gp)
/* 0100 */ addiu  $a1, $zero, 0x15
/* 0104 */ or     $a2, $zero, $zero
/* 0108 */ jalr   $t9
/* 010C */ nop
/* 0110 */ lw     $gp, 0x18($sp)
/* 0114 */ sw     $v0, 0x14($s0)
/* 0118 */ addiu  $a0, $zero, 0x140
/* 011C */ lw     $t9, GOT_mmAlloc($gp)
/* 0120 */ addiu  $a1, $zero, 0x15
/* 0124 */ or     $a2, $zero, $zero
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ sw     $v0, 0x18($s0)
/* 0138 */ addiu  $a1, $zero, 0xFF
/* 013C */ lw     $a0, GOT_bss($gp)
/* 0140 */ lw     $t0, GOT_bss($gp)
/* 0144 */ lw     $a2, GOT_data($gp)
/* 0148 */ addiu  $a0, $a0, %lo(bss_0)
/* 014C */ addiu  $t0, $t0, %lo(bss_1C)
/* 0150 */ addiu  $a2, $a2, %lo(data_1420)
.L154:
/* 0154 */ lw     $v1, GOT_data($gp)
/* 0158 */ or     $v0, $zero, $zero
/* 015C */ addiu  $v1, $v1, %lo(data_12E0)
.L160:
/* 0160 */ lw     $t7, 0x0($a0)
/* 0164 */ lh     $t6, 0x0($v1)
/* 0168 */ addiu  $v1, $v1, 0x10
/* 016C */ addu   $t8, $t7, $v0
/* 0170 */ sh     $t6, 0x0($t8)
/* 0174 */ lw     $t1, 0x0($a0)
/* 0178 */ lh     $t9, -0xE($v1)
/* 017C */ addu   $t2, $t1, $v0
/* 0180 */ sh     $t9, 0x2($t2)
/* 0184 */ lw     $t4, 0x0($a0)
/* 0188 */ lh     $t3, -0xC($v1)
/* 018C */ addu   $t5, $t4, $v0
/* 0190 */ sh     $t3, 0x4($t5)
/* 0194 */ lw     $t6, 0x0($a0)
/* 0198 */ lh     $t7, -0x8($v1)
/* 019C */ addu   $t8, $t6, $v0
/* 01A0 */ sh     $t7, 0x8($t8)
/* 01A4 */ lw     $t9, 0x0($a0)
/* 01A8 */ lh     $t1, -0x6($v1)
/* 01AC */ addu   $t2, $t9, $v0
/* 01B0 */ sh     $t1, 0xA($t2)
/* 01B4 */ lw     $t3, 0x0($a0)
/* 01B8 */ lbu    $t4, -0x4($v1)
/* 01BC */ addu   $t5, $t3, $v0
/* 01C0 */ sb     $t4, 0xC($t5)
/* 01C4 */ lw     $t7, 0x0($a0)
/* 01C8 */ lbu    $t6, -0x3($v1)
/* 01CC */ addu   $t8, $t7, $v0
/* 01D0 */ sb     $t6, 0xD($t8)
/* 01D4 */ lw     $t1, 0x0($a0)
/* 01D8 */ lbu    $t9, -0x2($v1)
/* 01DC */ addu   $t2, $t1, $v0
/* 01E0 */ sb     $t9, 0xE($t2)
/* 01E4 */ lw     $t3, 0x0($a0)
/* 01E8 */ addu   $t4, $t3, $v0
/* 01EC */ addiu  $v0, $v0, 0x10
/* 01F0 */ bne    $v1, $a2, .L160
/* 01F4 */ sb     $a1, 0xF($t4)
/* 01F8 */ addiu  $a0, $a0, 0x4
/* 01FC */ bne    $a0, $t0, .L154
/* 0200 */ nop
/* 0204 */ lw     $ra, 0x1C($sp)
/* 0208 */ lw     $s0, 0x14($sp)
/* 020C */ addiu  $sp, $sp, 0x20
/* 0210 */ jr     $ra
/* 0214 */ nop

glabel partpoints_dtor
/* 0218 */ lui    $gp, 0x0
/* 021C */ ori    $gp, $gp, 0x0
/* 0220 */ nop
/* 0224 */ addiu  $sp, $sp, -0x28
/* 0228 */ sw     $ra, 0x24($sp)
/* 022C */ sw     $gp, 0x20($sp)
/* 0230 */ sw     $s1, 0x1C($sp)
/* 0234 */ sw     $s0, 0x18($sp)
/* 0238 */ sw     $a0, 0x28($sp)
/* 023C */ lw     $s0, GOT_bss($gp)
/* 0240 */ lw     $s1, GOT_bss($gp)
/* 0244 */ addiu  $s0, $s0, %lo(bss_0)
/* 0248 */ addiu  $s1, $s1, %lo(bss_1C)
.L24C:
/* 024C */ lw     $a0, 0x0($s0)
/* 0250 */ beql   $a0, $zero, .L26C
/* 0254 */ addiu  $s0, $s0, 0x4
/* 0258 */ lw     $t9, GOT_mmFree($gp)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x20($sp)
/* 0268 */ addiu  $s0, $s0, 0x4
.L26C:
/* 026C */ bne    $s0, $s1, .L24C
/* 0270 */ sw     $zero, -0x4($s0)
/* 0274 */ lw     $a0, GOT_data($gp)
/* 0278 */ lw     $a0, %lo(data_1828)($a0)
/* 027C */ beqz   $a0, .L294
/* 0280 */ nop
/* 0284 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x20($sp)
.L294:
/* 0294 */ lw     $a0, GOT_data($gp)
/* 0298 */ lw     $a0, %lo(data_182C)($a0)
/* 029C */ beql   $a0, $zero, .L2B8
/* 02A0 */ lw     $ra, 0x24($sp)
/* 02A4 */ lw     $t9, GOT_texFreeTexture($gp)
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ lw     $gp, 0x20($sp)
/* 02B4 */ lw     $ra, 0x24($sp)
.L2B8:
/* 02B8 */ lw     $s0, 0x18($sp)
/* 02BC */ lw     $s1, 0x1C($sp)
/* 02C0 */ jr     $ra
/* 02C4 */ addiu  $sp, $sp, 0x28

# does nothing
# export 0
glabel partpointsEmptyExport0
/* 02C8 */ jr     $ra
/* 02CC */ nop

# does nothing
# export 1
glabel partpointsEmptyExport1
/* 02D0 */ sw     $a0, 0x0($sp)
/* 02D4 */ jr     $ra
/* 02D8 */ nop

# Starts a particle effect at each joint of an object.
# export 2
glabel partpointsPartfxAtJoints
/* 02DC */ lui    $gp, 0x0
/* 02E0 */ ori    $gp, $gp, 0x0
/* 02E4 */ nop
/* 02E8 */ addiu  $sp, $sp, -0x88
/* 02EC */ sdc1   $f22, 0x28($sp)
/* 02F0 */ lui    $at, 0x3F80
/* 02F4 */ sw     $s4, 0x44($sp)
/* 02F8 */ sw     $s3, 0x40($sp)
/* 02FC */ sw     $s0, 0x34($sp)
/* 0300 */ mtc1   $at, $f22
/* 0304 */ or     $s0, $a0, $zero
/* 0308 */ or     $s3, $a1, $zero
/* 030C */ or     $s4, $a2, $zero
/* 0310 */ sw     $ra, 0x5C($sp)
/* 0314 */ sw     $fp, 0x58($sp)
/* 0318 */ sw     $gp, 0x54($sp)
/* 031C */ sw     $s7, 0x50($sp)
/* 0320 */ sw     $s6, 0x4C($sp)
/* 0324 */ sw     $s5, 0x48($sp)
/* 0328 */ sw     $s2, 0x3C($sp)
/* 032C */ sw     $s1, 0x38($sp)
/* 0330 */ sdc1   $f20, 0x20($sp)
/* 0334 */ lb     $t7, 0xAD($s0)
/* 0338 */ lw     $t6, 0x7C($s0)
/* 033C */ or     $s1, $zero, $zero
/* 0340 */ sll    $t8, $t7, 2
/* 0344 */ addu   $t9, $t6, $t8
/* 0348 */ lw     $s2, 0x0($t9)
/* 034C */ swc1   $f22, 0x74($sp)
/* 0350 */ sh     $zero, 0x6C($sp)
/* 0354 */ sh     $zero, 0x70($sp)
/* 0358 */ sh     $zero, 0x6E($sp)
/* 035C */ lw     $t0, 0x0($s2)
/* 0360 */ addiu  $s7, $sp, 0x80
/* 0364 */ addiu  $s6, $sp, 0x7C
/* 0368 */ lbu    $t1, 0x6F($t0)
/* 036C */ addiu  $s5, $sp, 0x78
/* 0370 */ blezl  $t1, .L47C
/* 0374 */ lw     $ra, 0x5C($sp)
/* 0378 */ mtc1   $zero, $f20
/* 037C */ lw     $fp, GOT_D_80092A70($gp)
/* 0380 */ swc1   $f22, 0x78($sp)
.L384:
/* 0384 */ swc1   $f20, 0x7C($sp)
/* 0388 */ swc1   $f20, 0x80($sp)
/* 038C */ swc1   $f22, 0x74($sp)
/* 0390 */ sh     $zero, 0x70($sp)
/* 0394 */ sh     $zero, 0x6E($sp)
/* 0398 */ sh     $zero, 0x6C($sp)
/* 039C */ lhu    $t2, 0x34($s2)
/* 03A0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 03A4 */ sll    $t8, $s1, 6
/* 03A8 */ andi   $t3, $t2, 0x1
/* 03AC */ sll    $t4, $t3, 2
/* 03B0 */ addu   $t5, $s2, $t4
/* 03B4 */ lw     $t7, 0xC($t5)
/* 03B8 */ mfc1   $a1, $f22
/* 03BC */ mfc1   $a2, $f20
/* 03C0 */ mfc1   $a3, $f20
/* 03C4 */ sw     $s7, 0x18($sp)
/* 03C8 */ sw     $s6, 0x14($sp)
/* 03CC */ sw     $s5, 0x10($sp)
/* 03D0 */ jalr   $t9
/* 03D4 */ addu   $a0, $t7, $t8
/* 03D8 */ lwc1   $f4, 0x78($sp)
/* 03DC */ lwc1   $f6, 0xC($s0)
/* 03E0 */ lwc1   $f10, 0x7C($sp)
/* 03E4 */ lw     $gp, 0x54($sp)
/* 03E8 */ sub.s  $f8, $f4, $f6
/* 03EC */ lwc1   $f4, 0x80($sp)
/* 03F0 */ lw     $at, GOT_D_80092A74($gp)
/* 03F4 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 03F8 */ swc1   $f8, 0x78($sp)
/* 03FC */ lwc1   $f16, 0x10($s0)
/* 0400 */ lw     $t0, 0x0($t0)
/* 0404 */ addiu  $t9, $zero, -0x1
/* 0408 */ sub.s  $f18, $f10, $f16
/* 040C */ lwc1   $f16, 0x0($fp)
/* 0410 */ or     $a0, $s0, $zero
/* 0414 */ or     $a1, $s3, $zero
/* 0418 */ swc1   $f18, 0x7C($sp)
/* 041C */ lwc1   $f6, 0x14($s0)
/* 0420 */ add.s  $f18, $f8, $f16
/* 0424 */ sw     $s4, 0x14($sp)
/* 0428 */ sw     $t9, 0x10($sp)
/* 042C */ sub.s  $f10, $f4, $f6
/* 0430 */ lwc1   $f4, 0x0($at)
/* 0434 */ swc1   $f18, 0x78($sp)
/* 0438 */ addiu  $a2, $sp, 0x6C
/* 043C */ add.s  $f6, $f10, $f4
/* 0440 */ swc1   $f10, 0x80($sp)
/* 0444 */ or     $a3, $zero, $zero
/* 0448 */ swc1   $f6, 0x80($sp)
/* 044C */ lw     $t1, 0x0($t0)
/* 0450 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $t2, 0x0($s2)
/* 0460 */ addiu  $s1, $s1, 0x1
/* 0464 */ lw     $gp, 0x54($sp)
/* 0468 */ lbu    $t3, 0x6F($t2)
/* 046C */ slt    $at, $s1, $t3
/* 0470 */ bnel   $at, $zero, .L384
/* 0474 */ swc1   $f22, 0x78($sp)
/* 0478 */ lw     $ra, 0x5C($sp)
.L47C:
/* 047C */ ldc1   $f20, 0x20($sp)
/* 0480 */ ldc1   $f22, 0x28($sp)
/* 0484 */ lw     $s0, 0x34($sp)
/* 0488 */ lw     $s1, 0x38($sp)
/* 048C */ lw     $s2, 0x3C($sp)
/* 0490 */ lw     $s3, 0x40($sp)
/* 0494 */ lw     $s4, 0x44($sp)
/* 0498 */ lw     $s5, 0x48($sp)
/* 049C */ lw     $s6, 0x4C($sp)
/* 04A0 */ lw     $s7, 0x50($sp)
/* 04A4 */ lw     $fp, 0x58($sp)
/* 04A8 */ jr     $ra
/* 04AC */ addiu  $sp, $sp, 0x88

# Starts particles at points of a model above, below or near a height.
# export 3
glabel partpointsPartfxAtHeight
/* 04B0 */ lui    $gp, 0x0
/* 04B4 */ ori    $gp, $gp, 0x0
/* 04B8 */ nop
/* 04BC */ addiu  $sp, $sp, -0xC0
/* 04C0 */ sw     $s6, 0x5C($sp)
/* 04C4 */ sll    $s6, $a3, 16
/* 04C8 */ sdc1   $f20, 0x20($sp)
/* 04CC */ sra    $t6, $s6, 16
/* 04D0 */ sw     $s7, 0x60($sp)
/* 04D4 */ sw     $s3, 0x50($sp)
/* 04D8 */ mtc1   $a1, $f20
/* 04DC */ or     $s3, $a0, $zero
/* 04E0 */ or     $s7, $a2, $zero
/* 04E4 */ or     $s6, $t6, $zero
/* 04E8 */ sw     $ra, 0x6C($sp)
/* 04EC */ sw     $fp, 0x68($sp)
/* 04F0 */ sw     $gp, 0x64($sp)
/* 04F4 */ sw     $s5, 0x58($sp)
/* 04F8 */ sw     $s4, 0x54($sp)
/* 04FC */ sw     $s2, 0x4C($sp)
/* 0500 */ sw     $s1, 0x48($sp)
/* 0504 */ sw     $s0, 0x44($sp)
/* 0508 */ sdc1   $f26, 0x38($sp)
/* 050C */ sdc1   $f24, 0x30($sp)
/* 0510 */ sdc1   $f22, 0x28($sp)
/* 0514 */ sw     $a3, 0xCC($sp)
/* 0518 */ lb     $t8, 0xAD($s3)
/* 051C */ lw     $t7, 0x7C($s3)
/* 0520 */ lui    $at, 0x3F80
/* 0524 */ sll    $t9, $t8, 2
/* 0528 */ addu   $t0, $t7, $t9
/* 052C */ lw     $s1, 0x0($t0)
/* 0530 */ mtc1   $at, $f22
/* 0534 */ sh     $zero, 0xA0($sp)
/* 0538 */ sh     $zero, 0xA4($sp)
/* 053C */ sh     $zero, 0xA2($sp)
/* 0540 */ sh     $zero, 0x9E($sp)
/* 0544 */ swc1   $f22, 0xA8($sp)
/* 0548 */ lw     $a0, 0x0($s1)
/* 054C */ lui    $at, 0x4000
/* 0550 */ lw     $fp, 0xD0($sp)
/* 0554 */ lbu    $a1, 0x70($a0)
/* 0558 */ addiu  $s4, $sp, 0xA0
/* 055C */ blezl  $a1, .L8F0
/* 0560 */ lw     $ra, 0x6C($sp)
/* 0564 */ mtc1   $at, $f26
/* 0568 */ mtc1   $at, $f24
/* 056C */ lw     $s5, GOT_gDLL_partfx($gp)
.L570:
/* 0570 */ lh     $t1, 0x9E($sp)
/* 0574 */ lw     $v1, 0x8($a0)
/* 0578 */ lw     $t3, 0x4($s1)
/* 057C */ sll    $t2, $t1, 4
/* 0580 */ addu   $s2, $v1, $t2
/* 0584 */ lh     $v0, 0x6($s2)
/* 0588 */ sll    $t6, $t1, 4
/* 058C */ addu   $t8, $v1, $t6
/* 0590 */ sll    $t4, $v0, 4
/* 0594 */ addu   $t5, $t3, $t4
/* 0598 */ sw     $t5, 0xB8($sp)
/* 059C */ lh     $t7, 0x16($t8)
/* 05A0 */ or     $s0, $zero, $zero
/* 05A4 */ subu   $a2, $t7, $v0
/* 05A8 */ blez   $a2, .L8D0
/* 05AC */ sw     $a2, 0x94($sp)
/* 05B0 */ andi   $t9, $fp, 0x1
/* 05B4 */ sw     $t9, 0x7C($sp)
/* 05B8 */ lw     $t0, 0xB8($sp)
.L5BC:
/* 05BC */ sll    $t2, $s0, 4
/* 05C0 */ addu   $v0, $t0, $t2
/* 05C4 */ lh     $t3, 0x2($v0)
/* 05C8 */ mtc1   $t3, $f4
/* 05CC */ nop
/* 05D0 */ cvt.s.w $f6, $f4
/* 05D4 */ swc1   $f6, 0xB0($sp)
/* 05D8 */ lh     $t4, 0x0($v0)
/* 05DC */ lw     $a2, 0xB0($sp)
/* 05E0 */ mtc1   $t4, $f8
/* 05E4 */ nop
/* 05E8 */ cvt.s.w $f10, $f8
/* 05EC */ swc1   $f10, 0xAC($sp)
/* 05F0 */ lh     $t5, 0x4($v0)
/* 05F4 */ swc1   $f22, 0xA8($sp)
/* 05F8 */ lw     $a1, 0xAC($sp)
/* 05FC */ mtc1   $t5, $f16
/* 0600 */ nop
/* 0604 */ cvt.s.w $f18, $f16
/* 0608 */ swc1   $f18, 0xB4($sp)
/* 060C */ lbu    $t1, 0xC($v0)
/* 0610 */ lw     $a3, 0xB4($sp)
/* 0614 */ sh     $t1, 0xA4($sp)
/* 0618 */ lbu    $t6, 0xD($v0)
/* 061C */ sh     $t6, 0xA2($sp)
/* 0620 */ lbu    $t8, 0xE($v0)
/* 0624 */ sh     $t8, 0xA0($sp)
/* 0628 */ lb     $t7, 0x4($s2)
/* 062C */ bnel   $s0, $t7, .L65C
/* 0630 */ lb     $t8, 0x5($s2)
/* 0634 */ lhu    $t3, 0x34($s1)
/* 0638 */ lb     $t0, 0x2($s2)
/* 063C */ andi   $t4, $t3, 0x1
/* 0640 */ sll    $t5, $t4, 2
/* 0644 */ addu   $t1, $s1, $t5
/* 0648 */ lw     $t6, 0xC($t1)
/* 064C */ sll    $t2, $t0, 6
/* 0650 */ b      .L6A8
/* 0654 */ addu   $a0, $t2, $t6
/* 0658 */ lb     $t8, 0x5($s2)
.L65C:
/* 065C */ bnel   $s0, $t8, .L68C
/* 0660 */ lhu    $t9, 0x34($s1)
/* 0664 */ lhu    $t3, 0x34($s1)
/* 0668 */ lb     $t9, 0x3($s2)
/* 066C */ andi   $t4, $t3, 0x1
/* 0670 */ sll    $t5, $t4, 2
/* 0674 */ addu   $t1, $s1, $t5
/* 0678 */ lw     $t2, 0xC($t1)
/* 067C */ sll    $t0, $t9, 6
/* 0680 */ b      .L6A8
/* 0684 */ addu   $a0, $t0, $t2
/* 0688 */ lhu    $t9, 0x34($s1)
.L68C:
/* 068C */ lb     $t8, 0x1($s2)
/* 0690 */ andi   $t3, $t9, 0x1
/* 0694 */ sll    $t4, $t3, 2
/* 0698 */ addu   $t5, $s1, $t4
/* 069C */ lw     $t1, 0xC($t5)
/* 06A0 */ sll    $t7, $t8, 6
/* 06A4 */ addu   $a0, $t7, $t1
.L6A8:
/* 06A8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 06AC */ addiu  $t0, $sp, 0xAC
/* 06B0 */ addiu  $t2, $sp, 0xB0
/* 06B4 */ addiu  $t6, $sp, 0xB4
/* 06B8 */ sw     $t6, 0x18($sp)
/* 06BC */ sw     $t2, 0x14($sp)
/* 06C0 */ jalr   $t9
/* 06C4 */ sw     $t0, 0x10($sp)
/* 06C8 */ lw     $gp, 0x64($sp)
/* 06CC */ lwc1   $f4, 0xAC($sp)
/* 06D0 */ lwc1   $f10, 0xB4($sp)
/* 06D4 */ lw     $at, GOT_D_80092A70($gp)
/* 06D8 */ lw     $t8, 0x7C($sp)
/* 06DC */ andi   $t5, $fp, 0x4
/* 06E0 */ lwc1   $f6, 0x0($at)
/* 06E4 */ lw     $at, GOT_D_80092A74($gp)
/* 06E8 */ add.s  $f8, $f4, $f6
/* 06EC */ lwc1   $f16, 0x0($at)
/* 06F0 */ lwc1   $f4, 0xB0($sp)
/* 06F4 */ add.s  $f18, $f10, $f16
/* 06F8 */ swc1   $f8, 0xAC($sp)
/* 06FC */ beqz   $t8, .L784
/* 0700 */ swc1   $f18, 0xB4($sp)
/* 0704 */ lwc1   $f6, 0x10($s3)
/* 0708 */ sub.s  $f8, $f4, $f6
/* 070C */ c.lt.s $f20, $f8
/* 0710 */ nop
/* 0714 */ bc1fl  .L8B0
/* 0718 */ lw     $t7, 0x94($sp)
/* 071C */ lw     $t9, GOT_mathRnd($gp)
/* 0720 */ or     $a0, $zero, $zero
/* 0724 */ or     $a1, $s6, $zero
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ bnez   $v0, .L8AC
/* 0734 */ lw     $gp, 0x64($sp)
/* 0738 */ lw     $t9, GOT_mathRnd($gp)
/* 073C */ or     $a0, $zero, $zero
/* 0740 */ addiu  $a1, $zero, 0x2
/* 0744 */ jalr   $t9
/* 0748 */ nop
/* 074C */ lw     $t3, 0x0($s5)
/* 0750 */ addiu  $t9, $zero, -0x1
/* 0754 */ sw     $t9, 0x10($sp)
/* 0758 */ sw     $zero, 0x14($sp)
/* 075C */ lw     $t4, 0x0($t3)
/* 0760 */ lw     $gp, 0x64($sp)
/* 0764 */ or     $a0, $s3, $zero
/* 0768 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 076C */ addu   $a1, $v0, $s7
/* 0770 */ or     $a2, $s4, $zero
/* 0774 */ jalr   $t9
/* 0778 */ addiu  $a3, $zero, 0x1
/* 077C */ b      .L8AC
/* 0780 */ lw     $gp, 0x64($sp)
.L784:
/* 0784 */ beqz   $t5, .L810
/* 0788 */ andi   $t2, $fp, 0x2
/* 078C */ lwc1   $f10, 0xB0($sp)
/* 0790 */ lwc1   $f16, 0x10($s3)
/* 0794 */ sub.s  $f18, $f10, $f16
/* 0798 */ c.lt.s $f18, $f20
/* 079C */ nop
/* 07A0 */ bc1fl  .L8B0
/* 07A4 */ lw     $t7, 0x94($sp)
/* 07A8 */ lw     $t9, GOT_mathRnd($gp)
/* 07AC */ or     $a0, $zero, $zero
/* 07B0 */ or     $a1, $s6, $zero
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ bnez   $v0, .L8AC
/* 07C0 */ lw     $gp, 0x64($sp)
/* 07C4 */ lw     $t9, GOT_mathRnd($gp)
/* 07C8 */ or     $a0, $zero, $zero
/* 07CC */ addiu  $a1, $zero, 0x2
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lw     $t1, 0x0($s5)
/* 07DC */ addiu  $t7, $zero, -0x1
/* 07E0 */ sw     $t7, 0x10($sp)
/* 07E4 */ sw     $zero, 0x14($sp)
/* 07E8 */ lw     $t0, 0x0($t1)
/* 07EC */ lw     $gp, 0x64($sp)
/* 07F0 */ or     $a0, $s3, $zero
/* 07F4 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 07F8 */ addu   $a1, $v0, $s7
/* 07FC */ or     $a2, $s4, $zero
/* 0800 */ jalr   $t9
/* 0804 */ addiu  $a3, $zero, 0x1
/* 0808 */ b      .L8AC
/* 080C */ lw     $gp, 0x64($sp)
.L810:
/* 0810 */ beqz   $t2, .L8AC
/* 0814 */ lwc1   $f4, 0xB0($sp)
/* 0818 */ lwc1   $f6, 0x10($s3)
/* 081C */ add.s  $f8, $f20, $f24
/* 0820 */ sub.s  $f0, $f4, $f6
/* 0824 */ c.lt.s $f0, $f8
/* 0828 */ nop
/* 082C */ bc1fl  .L8B0
/* 0830 */ lw     $t7, 0x94($sp)
/* 0834 */ sub.s  $f10, $f20, $f26
/* 0838 */ c.lt.s $f10, $f0
/* 083C */ nop
/* 0840 */ bc1fl  .L8B0
/* 0844 */ lw     $t7, 0x94($sp)
/* 0848 */ lw     $t9, GOT_mathRnd($gp)
/* 084C */ or     $a0, $zero, $zero
/* 0850 */ or     $a1, $s6, $zero
/* 0854 */ jalr   $t9
/* 0858 */ nop
/* 085C */ bnez   $v0, .L8AC
/* 0860 */ lw     $gp, 0x64($sp)
/* 0864 */ lw     $t9, GOT_mathRnd($gp)
/* 0868 */ or     $a0, $zero, $zero
/* 086C */ addiu  $a1, $zero, 0x2
/* 0870 */ jalr   $t9
/* 0874 */ nop
/* 0878 */ lw     $t8, 0x0($s5)
/* 087C */ addiu  $t6, $zero, -0x1
/* 0880 */ sw     $t6, 0x10($sp)
/* 0884 */ sw     $zero, 0x14($sp)
/* 0888 */ lw     $t3, 0x0($t8)
/* 088C */ lw     $gp, 0x64($sp)
/* 0890 */ or     $a0, $s3, $zero
/* 0894 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0898 */ addu   $a1, $v0, $s7
/* 089C */ or     $a2, $s4, $zero
/* 08A0 */ jalr   $t9
/* 08A4 */ addiu  $a3, $zero, 0x1
/* 08A8 */ lw     $gp, 0x64($sp)
.L8AC:
/* 08AC */ lw     $t7, 0x94($sp)
.L8B0:
/* 08B0 */ addiu  $s0, $s0, 0x1
/* 08B4 */ sll    $t4, $s0, 16
/* 08B8 */ sra    $s0, $t4, 16
/* 08BC */ slt    $at, $s0, $t7
/* 08C0 */ bnel   $at, $zero, .L5BC
/* 08C4 */ lw     $t0, 0xB8($sp)
/* 08C8 */ lw     $a0, 0x0($s1)
/* 08CC */ lbu    $a1, 0x70($a0)
.L8D0:
/* 08D0 */ lh     $t1, 0x9E($sp)
/* 08D4 */ addiu  $t0, $t1, 0x1
/* 08D8 */ sll    $t2, $t0, 16
/* 08DC */ sra    $t6, $t2, 16
/* 08E0 */ slt    $at, $t6, $a1
/* 08E4 */ bnez   $at, .L570
/* 08E8 */ sh     $t0, 0x9E($sp)
/* 08EC */ lw     $ra, 0x6C($sp)
.L8F0:
/* 08F0 */ ldc1   $f20, 0x20($sp)
/* 08F4 */ ldc1   $f22, 0x28($sp)
/* 08F8 */ ldc1   $f24, 0x30($sp)
/* 08FC */ ldc1   $f26, 0x38($sp)
/* 0900 */ lw     $s0, 0x44($sp)
/* 0904 */ lw     $s1, 0x48($sp)
/* 0908 */ lw     $s2, 0x4C($sp)
/* 090C */ lw     $s3, 0x50($sp)
/* 0910 */ lw     $s4, 0x54($sp)
/* 0914 */ lw     $s5, 0x58($sp)
/* 0918 */ lw     $s6, 0x5C($sp)
/* 091C */ lw     $s7, 0x60($sp)
/* 0920 */ lw     $fp, 0x68($sp)
/* 0924 */ jr     $ra
/* 0928 */ addiu  $sp, $sp, 0xC0

# Draws scrolling textured squares around the joints of an object.
# export 4
glabel partpointsDrawJointSheets
/* 092C */ lui    $gp, 0x0
/* 0930 */ ori    $gp, $gp, 0x0
/* 0934 */ nop
/* 0938 */ addiu  $sp, $sp, -0xD0
/* 093C */ sw     $s6, 0x5C($sp)
/* 0940 */ or     $s6, $a2, $zero
/* 0944 */ sw     $ra, 0x6C($sp)
/* 0948 */ sw     $fp, 0x68($sp)
/* 094C */ sw     $gp, 0x64($sp)
/* 0950 */ sw     $s7, 0x60($sp)
/* 0954 */ sw     $s5, 0x58($sp)
/* 0958 */ sw     $s4, 0x54($sp)
/* 095C */ sw     $s3, 0x50($sp)
/* 0960 */ sw     $s2, 0x4C($sp)
/* 0964 */ sw     $s1, 0x48($sp)
/* 0968 */ sw     $s0, 0x44($sp)
/* 096C */ sdc1   $f26, 0x38($sp)
/* 0970 */ sdc1   $f24, 0x30($sp)
/* 0974 */ sdc1   $f22, 0x28($sp)
/* 0978 */ sdc1   $f20, 0x20($sp)
/* 097C */ sw     $a0, 0xD0($sp)
/* 0980 */ sw     $a1, 0xD4($sp)
/* 0984 */ lw     $t9, GOT_bitTableGet($gp)
/* 0988 */ addiu  $a0, $zero, 0x468
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ beqz   $v0, .L9C0
/* 0998 */ lw     $gp, 0x64($sp)
/* 099C */ lw     $t9, GOT_bitTableSet($gp)
/* 09A0 */ addiu  $a0, $zero, 0x468
/* 09A4 */ or     $a1, $zero, $zero
/* 09A8 */ jalr   $t9
/* 09AC */ nop
/* 09B0 */ lw     $gp, 0x64($sp)
/* 09B4 */ addiu  $v0, $zero, 0xF
/* 09B8 */ lw     $at, GOT_data($gp)
/* 09BC */ sh     $v0, %lo(data_1848)($at)
.L9C0:
/* 09C0 */ lb     $t7, 0xAD($s6)
/* 09C4 */ lw     $v1, GOT_data($gp)
/* 09C8 */ lw     $t6, 0x7C($s6)
/* 09CC */ sll    $t8, $t7, 2
/* 09D0 */ lh     $v1, %lo(data_1840)($v1)
/* 09D4 */ addu   $t9, $t6, $t8
/* 09D8 */ lw     $t1, 0x0($t9)
/* 09DC */ slti   $at, $v1, 0x7
/* 09E0 */ bnez   $at, .L9F0
/* 09E4 */ sw     $t1, 0xCC($sp)
/* 09E8 */ lw     $at, GOT_data($gp)
/* 09EC */ sh     $zero, %lo(data_1840)($at)
.L9F0:
/* 09F0 */ lw     $t3, 0xCC($sp)
/* 09F4 */ lw     $t2, GOT_data($gp)
/* 09F8 */ lw     $t4, 0x0($t3)
/* 09FC */ lw     $t2, %lo(data_183C)($t2)
/* 0A00 */ lbu    $t5, 0x6F($t4)
/* 0A04 */ addiu  $t7, $t5, -0x1
/* 0A08 */ slt    $at, $t7, $t2
/* 0A0C */ beqz   $at, .LA1C
/* 0A10 */ nop
/* 0A14 */ lw     $at, GOT_data($gp)
/* 0A18 */ sw     $zero, %lo(data_183C)($at)
.LA1C:
/* 0A1C */ lw     $v1, GOT_data($gp)
/* 0A20 */ lw     $t6, GOT_D_8008C950($gp)
/* 0A24 */ lw     $at, GOT_data($gp)
/* 0A28 */ lw     $v1, %lo(data_1844)($v1)
/* 0A2C */ lbu    $t6, 0x0($t6)
/* 0A30 */ addu   $v1, $v1, $t6
/* 0A34 */ sw     $v1, %lo(data_1844)($at)
/* 0A38 */ slti   $at, $v1, 0x20
/* 0A3C */ bnez   $at, .LA50
/* 0A40 */ nop
/* 0A44 */ lw     $at, GOT_data($gp)
/* 0A48 */ addiu  $v1, $v1, -0x1F
/* 0A4C */ sw     $v1, %lo(data_1844)($at)
.LA50:
/* 0A50 */ lw     $at, GOT_data($gp)
/* 0A54 */ lwc1   $f0, %lo(data_1834)($at)
/* 0A58 */ lw     $at, GOT_data($gp)
/* 0A5C */ lwc1   $f2, %lo(data_1838)($at)
/* 0A60 */ lui    $at, 0x43FA
/* 0A64 */ mtc1   $at, $f12
/* 0A68 */ lw     $at, GOT_D_8008C958($gp)
/* 0A6C */ lwc1   $f4, 0x0($at)
/* 0A70 */ lui    $at, 0xC3FA
/* 0A74 */ mul.s  $f6, $f2, $f4
/* 0A78 */ add.s  $f0, $f0, $f6
/* 0A7C */ c.lt.s $f12, $f0
/* 0A80 */ nop
/* 0A84 */ bc1fl  .LAE8
/* 0A88 */ mtc1   $at, $f12
/* 0A8C */ lui    $at, 0xBF80
/* 0A90 */ mtc1   $at, $f8
/* 0A94 */ lw     $at, GOT_data($gp)
/* 0A98 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0A9C */ mul.s  $f2, $f2, $f8
/* 0AA0 */ swc1   $f12, %lo(data_1834)($at)
/* 0AA4 */ lw     $at, GOT_data($gp)
/* 0AA8 */ lw     $t8, 0x0($t8)
/* 0AAC */ sw     $zero, 0x10($sp)
/* 0AB0 */ sw     $zero, 0x14($sp)
/* 0AB4 */ sw     $zero, 0x18($sp)
/* 0AB8 */ swc1   $f2, %lo(data_1838)($at)
/* 0ABC */ lw     $t9, 0x0($t8)
/* 0AC0 */ or     $a0, $s6, $zero
/* 0AC4 */ addiu  $a1, $zero, 0xAB3
/* 0AC8 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 0ACC */ addiu  $a2, $zero, 0x7F
/* 0AD0 */ or     $a3, $zero, $zero
/* 0AD4 */ jalr   $t9
/* 0AD8 */ nop
/* 0ADC */ b      .LB50
/* 0AE0 */ lw     $gp, 0x64($sp)
/* 0AE4 */ mtc1   $at, $f12
.LAE8:
/* 0AE8 */ lw     $at, GOT_data($gp)
/* 0AEC */ c.lt.s $f0, $f12
/* 0AF0 */ swc1   $f0, %lo(data_1834)($at)
/* 0AF4 */ lui    $at, 0xBF80
/* 0AF8 */ bc1fl  .LB54
/* 0AFC */ lui    $at, 0x3F80
/* 0B00 */ mtc1   $at, $f10
/* 0B04 */ lw     $at, GOT_data($gp)
/* 0B08 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0B0C */ mul.s  $f2, $f2, $f10
/* 0B10 */ swc1   $f12, %lo(data_1834)($at)
/* 0B14 */ lw     $at, GOT_data($gp)
/* 0B18 */ lw     $t1, 0x0($t1)
/* 0B1C */ sw     $zero, 0x10($sp)
/* 0B20 */ sw     $zero, 0x14($sp)
/* 0B24 */ sw     $zero, 0x18($sp)
/* 0B28 */ swc1   $f2, %lo(data_1838)($at)
/* 0B2C */ lw     $t3, 0x0($t1)
/* 0B30 */ or     $a0, $s6, $zero
/* 0B34 */ addiu  $a1, $zero, 0xAB3
/* 0B38 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0B3C */ addiu  $a2, $zero, 0x7F
/* 0B40 */ or     $a3, $zero, $zero
/* 0B44 */ jalr   $t9
/* 0B48 */ nop
/* 0B4C */ lw     $gp, 0x64($sp)
.LB50:
/* 0B50 */ lui    $at, 0x3F80
.LB54:
/* 0B54 */ mtc1   $at, $f26
/* 0B58 */ lui    $at, 0x4100
/* 0B5C */ mtc1   $at, $f24
/* 0B60 */ lw     $at, GOT_ro($gp)
/* 0B64 */ lw     $s4, GOT_data($gp)
/* 0B68 */ lw     $s2, GOT_data($gp)
/* 0B6C */ mtc1   $zero, $f20
/* 0B70 */ sw     $zero, 0xA8($sp)
/* 0B74 */ addiu  $s3, $zero, 0x3
/* 0B78 */ lwc1   $f22, %lo(ro_48)($at)
/* 0B7C */ addiu  $s4, $s4, %lo(data_1798)
/* 0B80 */ addiu  $s2, $s2, %lo(data_170C)
.LB84:
/* 0B84 */ lw     $t4, 0xA8($sp)
/* 0B88 */ addiu  $at, $zero, 0x5
/* 0B8C */ beql   $t4, $at, .LFA4
/* 0B90 */ lw     $t1, 0xA8($sp)
/* 0B94 */ lw     $t7, GOT_bss($gp)
/* 0B98 */ lh     $v1, 0xAA($sp)
/* 0B9C */ lw     $at, GOT_data($gp)
/* 0BA0 */ sll    $t2, $t4, 2
/* 0BA4 */ addiu  $t7, $t7, %lo(bss_0)
/* 0BA8 */ or     $fp, $zero, $zero
/* 0BAC */ addu   $s1, $t2, $t7
/* 0BB0 */ or     $s7, $zero, $zero
/* 0BB4 */ sh     $v1, %lo(data_1840)($at)
.LBB8:
/* 0BB8 */ lw     $v1, GOT_data($gp)
/* 0BBC */ lw     $a0, 0xCC($sp)
/* 0BC0 */ swc1   $f20, 0xC0($sp)
/* 0BC4 */ lh     $v1, %lo(data_1840)($v1)
/* 0BC8 */ swc1   $f20, 0xC4($sp)
/* 0BCC */ swc1   $f20, 0xC8($sp)
/* 0BD0 */ swc1   $f26, 0xBC($sp)
/* 0BD4 */ sh     $zero, 0xB8($sp)
/* 0BD8 */ sh     $zero, 0xB6($sp)
/* 0BDC */ sh     $zero, 0xB4($sp)
/* 0BE0 */ lw     $t1, GOT_data($gp)
/* 0BE4 */ lhu    $t5, 0x34($a0)
/* 0BE8 */ sll    $t6, $v1, 2
/* 0BEC */ addu   $t6, $t6, $v1
/* 0BF0 */ addu   $t8, $t6, $s7
/* 0BF4 */ addiu  $t1, $t1, %lo(data_16E8)
/* 0BF8 */ andi   $t2, $t5, 0x1
/* 0BFC */ sll    $t7, $t2, 2
/* 0C00 */ addu   $t3, $t8, $t1
/* 0C04 */ lbu    $v0, 0x0($t3)
/* 0C08 */ addu   $t6, $a0, $t7
/* 0C0C */ lw     $t8, 0xC($t6)
/* 0C10 */ lw     $at, GOT_D_80092A70($gp)
/* 0C14 */ sll    $t4, $v0, 6
/* 0C18 */ addu   $s5, $t4, $t8
/* 0C1C */ lwc1   $f16, 0x30($s5)
/* 0C20 */ lwc1   $f18, 0x0($at)
/* 0C24 */ lw     $at, GOT_D_80092A74($gp)
/* 0C28 */ addiu  $t0, $zero, 0x1D
/* 0C2C */ add.s  $f4, $f16, $f18
/* 0C30 */ lwc1   $f10, 0x0($at)
/* 0C34 */ mfc1   $a1, $f20
/* 0C38 */ mfc1   $a2, $f20
/* 0C3C */ swc1   $f4, 0x98($sp)
/* 0C40 */ lwc1   $f6, 0x34($s5)
/* 0C44 */ lwc1   $f18, 0x98($sp)
/* 0C48 */ mfc1   $a3, $f20
/* 0C4C */ swc1   $f6, 0x9C($sp)
/* 0C50 */ lwc1   $f8, 0x38($s5)
/* 0C54 */ or     $a0, $s5, $zero
/* 0C58 */ add.s  $f16, $f8, $f10
/* 0C5C */ lwc1   $f8, 0x9C($sp)
/* 0C60 */ swc1   $f16, 0xA0($sp)
/* 0C64 */ lwc1   $f4, 0xC($s6)
/* 0C68 */ sub.s  $f6, $f18, $f4
/* 0C6C */ lwc1   $f18, 0xA0($sp)
/* 0C70 */ swc1   $f6, 0x98($sp)
/* 0C74 */ lwc1   $f10, 0x10($s6)
/* 0C78 */ sub.s  $f16, $f8, $f10
/* 0C7C */ mul.s  $f10, $f6, $f22
/* 0C80 */ swc1   $f16, 0x9C($sp)
/* 0C84 */ lwc1   $f4, 0x14($s6)
/* 0C88 */ sub.s  $f8, $f18, $f4
/* 0C8C */ swc1   $f10, 0x98($sp)
/* 0C90 */ beq    $t0, $v0, .LCA0
/* 0C94 */ swc1   $f8, 0xA0($sp)
/* 0C98 */ bne    $t0, $v0, .LCB4
/* 0C9C */ lwc1   $f8, 0x9C($sp)
.LCA0:
/* 0CA0 */ lwc1   $f16, 0x9C($sp)
/* 0CA4 */ add.s  $f18, $f16, $f24
/* 0CA8 */ mul.s  $f4, $f18, $f22
/* 0CAC */ b      .LCBC
/* 0CB0 */ swc1   $f4, 0x9C($sp)
.LCB4:
/* 0CB4 */ mul.s  $f6, $f8, $f22
/* 0CB8 */ swc1   $f6, 0x9C($sp)
.LCBC:
/* 0CBC */ lwc1   $f10, 0xA0($sp)
/* 0CC0 */ addiu  $t9, $sp, 0xC8
/* 0CC4 */ sw     $t9, 0x18($sp)
/* 0CC8 */ mul.s  $f16, $f10, $f22
/* 0CCC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0CD0 */ addiu  $t1, $sp, 0xC0
/* 0CD4 */ addiu  $t3, $sp, 0xC4
/* 0CD8 */ sw     $t3, 0x14($sp)
/* 0CDC */ sw     $t1, 0x10($sp)
/* 0CE0 */ jalr   $t9
/* 0CE4 */ swc1   $f16, 0xA0($sp)
/* 0CE8 */ lw     $gp, 0x64($sp)
/* 0CEC */ or     $s0, $zero, $zero
.LCF0:
/* 0CF0 */ lw     $v1, GOT_data($gp)
/* 0CF4 */ lw     $t7, GOT_data($gp)
/* 0CF8 */ lw     $t4, GOT_data($gp)
/* 0CFC */ lh     $v1, %lo(data_1840)($v1)
/* 0D00 */ addiu  $t7, $t7, %lo(data_16E8)
/* 0D04 */ addiu  $t4, $t4, %lo(data_16C0)
/* 0D08 */ sll    $t5, $v1, 2
/* 0D0C */ addu   $t5, $t5, $v1
/* 0D10 */ addu   $t2, $t5, $s7
/* 0D14 */ addu   $t6, $t2, $t7
/* 0D18 */ lbu    $a0, 0x0($t6)
/* 0D1C */ lwc1   $f2, 0xC0($sp)
/* 0D20 */ lwc1   $f12, 0xC8($sp)
/* 0D24 */ addu   $t8, $a0, $t4
/* 0D28 */ lbu    $v0, 0x0($t8)
/* 0D2C */ bnel   $v0, $zero, .LD8C
/* 0D30 */ addiu  $at, $zero, 0x1
/* 0D34 */ multu  $s0, $s3
/* 0D38 */ lw     $t5, GOT_data($gp)
/* 0D3C */ sll    $v0, $a0, 2
/* 0D40 */ addu   $t1, $s2, $v0
/* 0D44 */ addiu  $t5, $t5, %lo(data_11C0)
/* 0D48 */ lwc1   $f0, 0x0($t1)
/* 0D4C */ addu   $t2, $s4, $v0
/* 0D50 */ lwc1   $f6, 0x0($t2)
/* 0D54 */ mflo   $t3
/* 0D58 */ sll    $t9, $t3, 2
/* 0D5C */ addu   $v1, $t9, $t5
/* 0D60 */ lwc1   $f18, 0x0($v1)
/* 0D64 */ lwc1   $f4, 0x4($v1)
/* 0D68 */ lwc1   $f10, 0x8($v1)
/* 0D6C */ mul.s  $f2, $f0, $f18
/* 0D70 */ nop
/* 0D74 */ mul.s  $f8, $f0, $f4
/* 0D78 */ swc1   $f8, 0xC4($sp)
/* 0D7C */ mul.s  $f12, $f6, $f10
/* 0D80 */ b      .LE44
/* 0D84 */ nop
/* 0D88 */ addiu  $at, $zero, 0x1
.LD8C:
/* 0D8C */ bnel   $v0, $at, .LDEC
/* 0D90 */ addiu  $at, $zero, 0x2
/* 0D94 */ multu  $s0, $s3
/* 0D98 */ lw     $t8, GOT_data($gp)
/* 0D9C */ sll    $v0, $a0, 2
/* 0DA0 */ addu   $t7, $s2, $v0
/* 0DA4 */ addiu  $t8, $t8, %lo(data_1130)
/* 0DA8 */ lwc1   $f0, 0x0($t7)
/* 0DAC */ addu   $t1, $s4, $v0
/* 0DB0 */ lwc1   $f8, 0x0($t1)
/* 0DB4 */ mflo   $t6
/* 0DB8 */ sll    $t4, $t6, 2
/* 0DBC */ addu   $v1, $t4, $t8
/* 0DC0 */ lwc1   $f16, 0x0($v1)
/* 0DC4 */ lwc1   $f18, 0x4($v1)
/* 0DC8 */ lwc1   $f6, 0x8($v1)
/* 0DCC */ mul.s  $f2, $f0, $f16
/* 0DD0 */ nop
/* 0DD4 */ mul.s  $f4, $f0, $f18
/* 0DD8 */ swc1   $f4, 0xC4($sp)
/* 0DDC */ mul.s  $f12, $f8, $f6
/* 0DE0 */ b      .LE44
/* 0DE4 */ nop
/* 0DE8 */ addiu  $at, $zero, 0x2
.LDEC:
/* 0DEC */ bne    $v0, $at, .LE44
/* 0DF0 */ nop
/* 0DF4 */ multu  $s0, $s3
/* 0DF8 */ lw     $t2, GOT_data($gp)
/* 0DFC */ sll    $v0, $a0, 2
/* 0E00 */ addu   $t3, $s2, $v0
/* 0E04 */ addiu  $t2, $t2, %lo(data_1250)
/* 0E08 */ lwc1   $f0, 0x0($t3)
/* 0E0C */ addu   $t7, $s4, $v0
/* 0E10 */ lwc1   $f4, 0x0($t7)
/* 0E14 */ mflo   $t9
/* 0E18 */ sll    $t5, $t9, 2
/* 0E1C */ addu   $v1, $t5, $t2
/* 0E20 */ lwc1   $f10, 0x0($v1)
/* 0E24 */ lwc1   $f16, 0x4($v1)
/* 0E28 */ lwc1   $f8, 0x8($v1)
/* 0E2C */ mul.s  $f2, $f0, $f10
/* 0E30 */ nop
/* 0E34 */ mul.s  $f18, $f0, $f16
/* 0E38 */ swc1   $f18, 0xC4($sp)
/* 0E3C */ mul.s  $f12, $f4, $f8
/* 0E40 */ nop
.LE44:
/* 0E44 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0E48 */ mfc1   $a1, $f2
/* 0E4C */ mfc1   $a3, $f12
/* 0E50 */ addiu  $t6, $sp, 0xC0
/* 0E54 */ addiu  $t4, $sp, 0xC4
/* 0E58 */ addiu  $t8, $sp, 0xC8
/* 0E5C */ sw     $t8, 0x18($sp)
/* 0E60 */ sw     $t4, 0x14($sp)
/* 0E64 */ sw     $t6, 0x10($sp)
/* 0E68 */ or     $a0, $s5, $zero
/* 0E6C */ lw     $a2, 0xC4($sp)
/* 0E70 */ swc1   $f2, 0xC0($sp)
/* 0E74 */ jalr   $t9
/* 0E78 */ swc1   $f12, 0xC8($sp)
/* 0E7C */ lw     $gp, 0x64($sp)
/* 0E80 */ lwc1   $f2, 0xC0($sp)
/* 0E84 */ lwc1   $f12, 0xC8($sp)
/* 0E88 */ lw     $at, GOT_D_80092A70($gp)
/* 0E8C */ lwc1   $f8, 0x98($sp)
/* 0E90 */ lw     $t5, 0x0($s1)
/* 0E94 */ lwc1   $f6, 0x0($at)
/* 0E98 */ lw     $at, GOT_D_80092A74($gp)
/* 0E9C */ addu   $v0, $s0, $fp
/* 0EA0 */ add.s  $f2, $f2, $f6
/* 0EA4 */ lwc1   $f10, 0x0($at)
/* 0EA8 */ sll    $t1, $v0, 4
/* 0EAC */ addu   $t2, $t5, $t1
/* 0EB0 */ add.s  $f12, $f12, $f10
/* 0EB4 */ swc1   $f2, 0xC0($sp)
/* 0EB8 */ lwc1   $f16, 0xC0($sp)
/* 0EBC */ lw     $v1, GOT_data($gp)
/* 0EC0 */ swc1   $f12, 0xC8($sp)
/* 0EC4 */ lwc1   $f18, 0xC($s6)
/* 0EC8 */ or     $v0, $t1, $zero
/* 0ECC */ addiu  $s0, $s0, 0x1
/* 0ED0 */ sub.s  $f4, $f16, $f18
/* 0ED4 */ add.s  $f6, $f8, $f4
/* 0ED8 */ trunc.w.s $f10, $f6
/* 0EDC */ mfc1   $t9, $f10
/* 0EE0 */ nop
/* 0EE4 */ sh     $t9, 0x0($t2)
/* 0EE8 */ lwc1   $f18, 0x10($s6)
/* 0EEC */ lwc1   $f16, 0xC4($sp)
/* 0EF0 */ lwc1   $f4, 0x9C($sp)
/* 0EF4 */ lw     $t4, 0x0($s1)
/* 0EF8 */ sub.s  $f8, $f16, $f18
/* 0EFC */ addiu  $t2, $zero, 0x9B
/* 0F00 */ addu   $t8, $t4, $t1
/* 0F04 */ add.s  $f6, $f4, $f8
/* 0F08 */ trunc.w.s $f10, $f6
/* 0F0C */ mfc1   $t6, $f10
/* 0F10 */ nop
/* 0F14 */ sh     $t6, 0x2($t8)
/* 0F18 */ lwc1   $f18, 0x14($s6)
/* 0F1C */ lwc1   $f16, 0xC8($sp)
/* 0F20 */ lwc1   $f8, 0xA0($sp)
/* 0F24 */ lw     $t5, 0x0($s1)
/* 0F28 */ sub.s  $f4, $f16, $f18
/* 0F2C */ lw     $t6, GOT_data($gp)
/* 0F30 */ addu   $t9, $t5, $t1
/* 0F34 */ add.s  $f6, $f8, $f4
/* 0F38 */ addiu  $t6, $t6, %lo(data_12E0)
/* 0F3C */ addu   $t8, $t1, $t6
/* 0F40 */ trunc.w.s $f10, $f6
/* 0F44 */ mfc1   $t3, $f10
/* 0F48 */ nop
/* 0F4C */ sh     $t3, 0x4($t9)
/* 0F50 */ lw     $t7, 0x0($s1)
/* 0F54 */ lw     $v1, %lo(data_1844)($v1)
/* 0F58 */ addu   $t4, $t7, $t1
/* 0F5C */ sb     $t2, 0xF($t4)
/* 0F60 */ lw     $t9, 0x0($s1)
/* 0F64 */ lh     $t1, 0xA($t8)
/* 0F68 */ sll    $t2, $s0, 16
/* 0F6C */ sra    $s0, $t2, 16
/* 0F70 */ sll    $t5, $v1, 5
/* 0F74 */ slti   $at, $s0, 0x4
/* 0F78 */ addu   $t7, $t9, $v0
/* 0F7C */ subu   $t3, $t1, $t5
/* 0F80 */ bnez   $at, .LCF0
/* 0F84 */ sh     $t3, 0xA($t7)
/* 0F88 */ addiu  $s7, $s7, 0x1
/* 0F8C */ sll    $t6, $s7, 16
/* 0F90 */ sra    $s7, $t6, 16
/* 0F94 */ slti   $at, $s7, 0x5
/* 0F98 */ bnez   $at, .LBB8
/* 0F9C */ addiu  $fp, $fp, 0x4
/* 0FA0 */ lw     $t1, 0xA8($sp)
.LFA4:
/* 0FA4 */ addiu  $a1, $zero, 0xFF
/* 0FA8 */ addiu  $a2, $zero, 0xFF
/* 0FAC */ addiu  $t5, $t1, 0x1
/* 0FB0 */ slti   $at, $t5, 0x7
/* 0FB4 */ bnez   $at, .LB84
/* 0FB8 */ sw     $t5, 0xA8($sp)
/* 0FBC */ lwc1   $f16, 0xC($s6)
/* 0FC0 */ lw     $at, GOT_ro($gp)
/* 0FC4 */ addiu  $t9, $zero, 0xFF
/* 0FC8 */ swc1   $f16, 0xC0($sp)
/* 0FCC */ lwc1   $f18, 0x10($s6)
/* 0FD0 */ lwc1   $f4, %lo(ro_4C)($at)
/* 0FD4 */ lw     $a0, 0xD0($sp)
/* 0FD8 */ swc1   $f18, 0xC4($sp)
/* 0FDC */ lwc1   $f8, 0x14($s6)
/* 0FE0 */ sw     $t9, 0x10($sp)
/* 0FE4 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0FE8 */ addiu  $a3, $zero, 0xFF
/* 0FEC */ swc1   $f4, 0xBC($sp)
/* 0FF0 */ jalr   $t9
/* 0FF4 */ swc1   $f8, 0xC8($sp)
/* 0FF8 */ lw     $gp, 0x64($sp)
/* 0FFC */ lw     $v0, GOT_data($gp)
/* 1000 */ lh     $v0, %lo(data_1848)($v0)
/* 1004 */ beqz   $v0, .L1150
/* 1008 */ nop
/* 100C */ lw     $s0, GOT_gDLL_partfx($gp)
/* 1010 */ addiu  $t3, $zero, -0x1
/* 1014 */ sw     $t3, 0x10($sp)
/* 1018 */ lw     $t7, 0x0($s0)
/* 101C */ sw     $zero, 0x14($sp)
/* 1020 */ or     $a0, $s6, $zero
/* 1024 */ lw     $t2, 0x0($t7)
/* 1028 */ addiu  $a1, $zero, 0x28C
/* 102C */ or     $a2, $zero, $zero
/* 1030 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1034 */ addiu  $a3, $zero, 0x1
/* 1038 */ jalr   $t9
/* 103C */ nop
/* 1040 */ lw     $t6, 0x0($s0)
/* 1044 */ addiu  $t4, $zero, -0x1
/* 1048 */ sw     $t4, 0x10($sp)
/* 104C */ sw     $zero, 0x14($sp)
/* 1050 */ lw     $t8, 0x0($t6)
/* 1054 */ lw     $gp, 0x64($sp)
/* 1058 */ or     $a0, $s6, $zero
/* 105C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 1060 */ addiu  $a1, $zero, 0x28C
/* 1064 */ or     $a2, $zero, $zero
/* 1068 */ jalr   $t9
/* 106C */ addiu  $a3, $zero, 0x1
/* 1070 */ lw     $t5, 0x0($s0)
/* 1074 */ addiu  $t1, $zero, -0x1
/* 1078 */ sw     $t1, 0x10($sp)
/* 107C */ sw     $zero, 0x14($sp)
/* 1080 */ lw     $t3, 0x0($t5)
/* 1084 */ lw     $gp, 0x64($sp)
/* 1088 */ or     $a0, $s6, $zero
/* 108C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1090 */ addiu  $a1, $zero, 0x28C
/* 1094 */ or     $a2, $zero, $zero
/* 1098 */ jalr   $t9
/* 109C */ addiu  $a3, $zero, 0x1
/* 10A0 */ lw     $gp, 0x64($sp)
/* 10A4 */ or     $a0, $zero, $zero
/* 10A8 */ addiu  $a1, $zero, 0x1
/* 10AC */ lw     $t9, GOT_mathRnd($gp)
/* 10B0 */ jalr   $t9
/* 10B4 */ nop
/* 10B8 */ beqz   $v0, .L10F0
/* 10BC */ lw     $gp, 0x64($sp)
/* 10C0 */ lw     $t9, GOT_texSetup($gp)
/* 10C4 */ lw     $a1, GOT_data($gp)
/* 10C8 */ lw     $a0, 0xD0($sp)
/* 10CC */ or     $a2, $zero, $zero
/* 10D0 */ or     $a3, $zero, $zero
/* 10D4 */ sw     $zero, 0x10($sp)
/* 10D8 */ sw     $zero, 0x14($sp)
/* 10DC */ sw     $zero, 0x18($sp)
/* 10E0 */ jalr   $t9
/* 10E4 */ lw     $a1, %lo(data_1828)($a1)
/* 10E8 */ b      .L111C
/* 10EC */ lw     $gp, 0x64($sp)
.L10F0:
/* 10F0 */ lw     $t9, GOT_texSetup($gp)
/* 10F4 */ lw     $a1, GOT_data($gp)
/* 10F8 */ lw     $a0, 0xD0($sp)
/* 10FC */ or     $a2, $zero, $zero
/* 1100 */ or     $a3, $zero, $zero
/* 1104 */ sw     $zero, 0x10($sp)
/* 1108 */ sw     $zero, 0x14($sp)
/* 110C */ sw     $zero, 0x18($sp)
/* 1110 */ jalr   $t9
/* 1114 */ lw     $a1, %lo(data_182C)($a1)
/* 1118 */ lw     $gp, 0x64($sp)
.L111C:
/* 111C */ lw     $v0, GOT_data($gp)
/* 1120 */ lw     $t7, GOT_D_8008C950($gp)
/* 1124 */ lw     $at, GOT_data($gp)
/* 1128 */ lh     $v0, %lo(data_1848)($v0)
/* 112C */ lbu    $t7, 0x0($t7)
/* 1130 */ subu   $v0, $v0, $t7
/* 1134 */ sll    $t2, $v0, 16
/* 1138 */ sra    $t4, $t2, 16
/* 113C */ bgez   $t4, .L117C
/* 1140 */ sh     $t4, %lo(data_1848)($at)
/* 1144 */ lw     $at, GOT_data($gp)
/* 1148 */ b      .L117C
/* 114C */ sh     $zero, %lo(data_1848)($at)
.L1150:
/* 1150 */ lw     $t9, GOT_texSetup($gp)
/* 1154 */ lw     $a1, GOT_data($gp)
/* 1158 */ lw     $a0, 0xD0($sp)
/* 115C */ or     $a2, $zero, $zero
/* 1160 */ or     $a3, $zero, $zero
/* 1164 */ sw     $zero, 0x10($sp)
/* 1168 */ sw     $zero, 0x14($sp)
/* 116C */ sw     $zero, 0x18($sp)
/* 1170 */ jalr   $t9
/* 1174 */ lw     $a1, %lo(data_1828)($a1)
/* 1178 */ lw     $gp, 0x64($sp)
.L117C:
/* 117C */ lw     $t9, GOT_camPushTransform($gp)
/* 1180 */ mtc1   $zero, $f6
/* 1184 */ mfc1   $a3, $f26
/* 1188 */ lw     $a0, 0xD0($sp)
/* 118C */ lw     $a1, 0xD4($sp)
/* 1190 */ addiu  $a2, $sp, 0xB4
/* 1194 */ sw     $zero, 0x14($sp)
/* 1198 */ jalr   $t9
/* 119C */ swc1   $f6, 0x10($sp)
/* 11A0 */ lw     $gp, 0x64($sp)
/* 11A4 */ lw     $a0, 0xD0($sp)
/* 11A8 */ lw     $v0, 0x0($a0)
/* 11AC */ lui    $t8, 0x20
/* 11B0 */ ori    $t8, $t8, 0x5
/* 11B4 */ lui    $t6, 0xD900
/* 11B8 */ sw     $t6, 0x0($v0)
/* 11BC */ sw     $t8, 0x4($v0)
/* 11C0 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 11C4 */ jalr   $t9
/* 11C8 */ nop
/* 11CC */ lw     $gp, 0x64($sp)
/* 11D0 */ addiu  $t1, $zero, 0xFF
/* 11D4 */ sw     $t1, 0x10($sp)
/* 11D8 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 11DC */ lw     $a0, 0xD0($sp)
/* 11E0 */ addiu  $a1, $zero, 0xFF
/* 11E4 */ addiu  $a2, $zero, 0xFF
/* 11E8 */ jalr   $t9
/* 11EC */ addiu  $a3, $zero, 0xFF
/* 11F0 */ lw     $gp, 0x64($sp)
/* 11F4 */ lw     $a0, 0xD0($sp)
/* 11F8 */ lw     $v0, 0x0($a0)
/* 11FC */ lui    $t5, 0xFC12
/* 1200 */ lui    $t3, 0xFF0F
/* 1204 */ ori    $t3, $t3, 0xFFFF
/* 1208 */ ori    $t5, $t5, 0x1803
/* 120C */ sw     $t5, 0x0($v0)
/* 1210 */ sw     $t3, 0x4($v0)
/* 1214 */ lw     $t9, GOT_dlSetCombine($gp)
/* 1218 */ jalr   $t9
/* 121C */ nop
/* 1220 */ lw     $gp, 0x64($sp)
/* 1224 */ lw     $a0, 0xD0($sp)
/* 1228 */ lw     $v0, 0x0($a0)
/* 122C */ lui    $t9, 0xEF18
/* 1230 */ lui    $t7, 0x10
/* 1234 */ ori    $t7, $t7, 0x4B50
/* 1238 */ ori    $t9, $t9, 0x2C80
/* 123C */ sw     $t9, 0x0($v0)
/* 1240 */ sw     $t7, 0x4($v0)
/* 1244 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 1248 */ jalr   $t9
/* 124C */ nop
/* 1250 */ lw     $gp, 0x64($sp)
/* 1254 */ lui    $s0, 0x101
/* 1258 */ ori    $s0, $s0, 0x4028
/* 125C */ lw     $s1, GOT_bss($gp)
/* 1260 */ lw     $s4, GOT_bss($gp)
/* 1264 */ lw     $s3, GOT_data($gp)
/* 1268 */ sw     $zero, 0xA8($sp)
/* 126C */ lui    $s2, 0x8000
/* 1270 */ addiu  $s1, $s1, %lo(bss_0)
/* 1274 */ addiu  $s4, $s4, %lo(bss_1C)
/* 1278 */ addiu  $s3, $s3, %lo(data_1420)
.L127C:
/* 127C */ lw     $a0, 0xD0($sp)
/* 1280 */ lw     $v0, 0x0($a0)
/* 1284 */ addiu  $t2, $v0, 0x8
/* 1288 */ sw     $t2, 0x0($a0)
/* 128C */ sw     $s0, 0x0($v0)
/* 1290 */ lw     $t4, 0x0($s1)
/* 1294 */ addu   $t6, $t4, $s2
/* 1298 */ sw     $t6, 0x4($v0)
/* 129C */ lw     $t9, GOT_dlTriangles($gp)
/* 12A0 */ or     $a1, $s3, $zero
/* 12A4 */ addiu  $a2, $zero, 0x20
/* 12A8 */ jalr   $t9
/* 12AC */ nop
/* 12B0 */ addiu  $s1, $s1, 0x4
/* 12B4 */ bne    $s1, $s4, .L127C
/* 12B8 */ lw     $gp, 0x64($sp)
/* 12BC */ lw     $v0, GOT_data($gp)
/* 12C0 */ addiu  $t1, $zero, 0x1
/* 12C4 */ addiu  $v0, $v0, %lo(data_1824)
/* 12C8 */ lw     $t8, 0x0($v0)
/* 12CC */ subu   $t5, $t1, $t8
/* 12D0 */ sw     $t5, 0x0($v0)
/* 12D4 */ lw     $ra, 0x6C($sp)
/* 12D8 */ ldc1   $f20, 0x20($sp)
/* 12DC */ ldc1   $f22, 0x28($sp)
/* 12E0 */ ldc1   $f24, 0x30($sp)
/* 12E4 */ ldc1   $f26, 0x38($sp)
/* 12E8 */ lw     $s0, 0x44($sp)
/* 12EC */ lw     $s1, 0x48($sp)
/* 12F0 */ lw     $s2, 0x4C($sp)
/* 12F4 */ lw     $s3, 0x50($sp)
/* 12F8 */ lw     $s4, 0x54($sp)
/* 12FC */ lw     $s5, 0x58($sp)
/* 1300 */ lw     $s6, 0x5C($sp)
/* 1304 */ lw     $s7, 0x60($sp)
/* 1308 */ lw     $fp, 0x68($sp)
/* 130C */ jr     $ra
/* 1310 */ addiu  $sp, $sp, 0xD0

# Starts particles on some parts of the model.
# export 5
glabel partpointsPartfxOnParts
/* 1314 */ lui    $gp, 0x0
/* 1318 */ ori    $gp, $gp, 0x0
/* 131C */ nop
/* 1320 */ addiu  $sp, $sp, -0xF8
/* 1324 */ sw     $s4, 0x4C($sp)
/* 1328 */ sw     $s1, 0x40($sp)
/* 132C */ sw     $s0, 0x3C($sp)
/* 1330 */ addiu  $s0, $sp, 0x9C
/* 1334 */ or     $s1, $a2, $zero
/* 1338 */ addiu  $s4, $sp, 0xA8
/* 133C */ sw     $ra, 0x64($sp)
/* 1340 */ sw     $fp, 0x60($sp)
/* 1344 */ sw     $gp, 0x5C($sp)
/* 1348 */ sw     $s7, 0x58($sp)
/* 134C */ sw     $s6, 0x54($sp)
/* 1350 */ sw     $s5, 0x50($sp)
/* 1354 */ sw     $s3, 0x48($sp)
/* 1358 */ sw     $s2, 0x44($sp)
/* 135C */ sdc1   $f24, 0x30($sp)
/* 1360 */ sdc1   $f22, 0x28($sp)
/* 1364 */ sdc1   $f20, 0x20($sp)
/* 1368 */ sw     $a0, 0xF8($sp)
/* 136C */ sw     $a1, 0xFC($sp)
/* 1370 */ lw     $t6, GOT_data($gp)
/* 1374 */ lw     $t1, GOT_data($gp)
/* 1378 */ addiu  $t5, $zero, 0x15
/* 137C */ addiu  $t6, $t6, %lo(data_184C)
/* 1380 */ lw     $at, 0x0($t6)
/* 1384 */ addiu  $t1, $t1, %lo(data_1858)
/* 1388 */ addiu  $t8, $zero, 0x8
/* 138C */ sw     $at, 0x0($s4)
/* 1390 */ lw     $t9, 0x4($t6)
/* 1394 */ sw     $t9, 0x4($s4)
/* 1398 */ lw     $at, 0x8($t6)
/* 139C */ lw     $t9, GOT_objGetPlayer($gp)
/* 13A0 */ sw     $at, 0x8($s4)
/* 13A4 */ lw     $at, 0x0($t1)
/* 13A8 */ sw     $at, 0x0($s0)
/* 13AC */ lw     $t4, 0x4($t1)
/* 13B0 */ sw     $t4, 0x4($s0)
/* 13B4 */ lw     $at, 0x8($t1)
/* 13B8 */ sw     $at, 0x8($s0)
/* 13BC */ sw     $t8, 0x8C($sp)
/* 13C0 */ jalr   $t9
/* 13C4 */ sw     $t5, 0x90($sp)
/* 13C8 */ or     $s2, $v0, $zero
/* 13CC */ lb     $v0, 0xAD($s1)
/* 13D0 */ lw     $gp, 0x5C($sp)
/* 13D4 */ lui    $at, 0x3F80
/* 13D8 */ bnel   $v0, $zero, .L1D04
/* 13DC */ lw     $ra, 0x64($sp)
/* 13E0 */ lw     $t7, 0x7C($s1)
/* 13E4 */ sll    $t6, $v0, 2
/* 13E8 */ mtc1   $at, $f24
/* 13EC */ addu   $t9, $t7, $t6
/* 13F0 */ lw     $s3, 0x0($t9)
/* 13F4 */ lw     $t9, GOT_camGetView($gp)
/* 13F8 */ sh     $zero, 0xD8($sp)
/* 13FC */ sh     $zero, 0xDC($sp)
/* 1400 */ sh     $zero, 0xDA($sp)
/* 1404 */ jalr   $t9
/* 1408 */ swc1   $f24, 0xE0($sp)
/* 140C */ beqz   $v0, .L14E8
/* 1410 */ lw     $gp, 0x5C($sp)
/* 1414 */ lwc1   $f4, 0xC($v0)
/* 1418 */ lwc1   $f6, 0xC($s1)
/* 141C */ sub.s  $f8, $f4, $f6
/* 1420 */ swc1   $f8, 0xA8($sp)
/* 1424 */ lwc1   $f16, 0x10($s1)
/* 1428 */ lwc1   $f10, 0x10($v0)
/* 142C */ sub.s  $f18, $f10, $f16
/* 1430 */ lwc1   $f10, 0xA8($sp)
/* 1434 */ swc1   $f18, 0xAC($sp)
/* 1438 */ lwc1   $f6, 0x14($s1)
/* 143C */ lwc1   $f4, 0x14($v0)
/* 1440 */ mul.s  $f16, $f10, $f10
/* 1444 */ lwc1   $f18, 0xAC($sp)
/* 1448 */ sub.s  $f8, $f4, $f6
/* 144C */ mul.s  $f4, $f18, $f18
/* 1450 */ mtc1   $zero, $f18
/* 1454 */ swc1   $f8, 0xB0($sp)
/* 1458 */ lwc1   $f8, 0xB0($sp)
/* 145C */ mul.s  $f10, $f8, $f8
/* 1460 */ add.s  $f6, $f16, $f4
/* 1464 */ add.s  $f20, $f10, $f6
/* 1468 */ c.eq.s $f20, $f18
/* 146C */ nop
/* 1470 */ bc1tl  .L1494
/* 1474 */ lwc1   $f16, 0xA8($sp)
/* 1478 */ lw     $t9, GOT_sqrtf($gp)
/* 147C */ mov.s  $f12, $f20
/* 1480 */ jalr   $t9
/* 1484 */ nop
/* 1488 */ lw     $gp, 0x5C($sp)
/* 148C */ mov.s  $f20, $f0
/* 1490 */ lwc1   $f16, 0xA8($sp)
.L1494:
/* 1494 */ lwc1   $f8, 0xAC($sp)
/* 1498 */ lwc1   $f6, 0xB0($sp)
/* 149C */ div.s  $f4, $f16, $f20
/* 14A0 */ mtc1   $zero, $f22
/* 14A4 */ sh     $zero, 0xD8($sp)
/* 14A8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 14AC */ addiu  $a0, $sp, 0xD8
/* 14B0 */ or     $a1, $s0, $zero
/* 14B4 */ div.s  $f10, $f8, $f20
/* 14B8 */ swc1   $f4, 0xA8($sp)
/* 14BC */ div.s  $f18, $f6, $f20
/* 14C0 */ swc1   $f10, 0xAC($sp)
/* 14C4 */ swc1   $f18, 0xB0($sp)
/* 14C8 */ lh     $t3, 0x0($s1)
/* 14CC */ swc1   $f22, 0xE4($sp)
/* 14D0 */ swc1   $f22, 0xE8($sp)
/* 14D4 */ swc1   $f22, 0xEC($sp)
/* 14D8 */ jalr   $t9
/* 14DC */ sh     $t3, 0xD8($sp)
/* 14E0 */ lw     $gp, 0x5C($sp)
/* 14E4 */ sh     $zero, 0xD8($sp)
.L14E8:
/* 14E8 */ lw     $t9, GOT_text($gp)
/* 14EC */ mtc1   $zero, $f22
/* 14F0 */ addiu  $s6, $sp, 0xD8
/* 14F4 */ addiu  $t9, $t9, %lo(partpointsIsFacing)
/* 14F8 */ or     $a0, $s4, $zero
/* 14FC */ or     $a1, $s0, $zero
/* 1500 */ jalr   $t9
/* 1504 */ addiu  $a2, $sp, 0xB4
/* 1508 */ addiu  $s4, $zero, -0x1
/* 150C */ lw     $gp, 0x5C($sp)
/* 1510 */ bne    $v0, $s4, .L1D00
/* 1514 */ or     $s0, $v0, $zero
/* 1518 */ lw     $t2, 0x68($s2)
/* 151C */ or     $a0, $s2, $zero
/* 1520 */ lw     $t1, 0x0($t2)
/* 1524 */ lw     $t9, 0xB4($t1)
/* 1528 */ jalr   $t9
/* 152C */ nop
/* 1530 */ bnez   $v0, .L1A7C
/* 1534 */ lw     $gp, 0x5C($sp)
/* 1538 */ bne    $s0, $s4, .L1A7C
/* 153C */ addiu  $s2, $zero, 0x13
/* 1540 */ lui    $at, 0xC1D0
/* 1544 */ mtc1   $at, $f20
/* 1548 */ addiu  $fp, $sp, 0xE8
/* 154C */ addiu  $s7, $sp, 0xE4
/* 1550 */ lw     $s5, GOT_gDLL_partfx($gp)
/* 1554 */ lui    $s4, 0x20
/* 1558 */ lh     $t4, 0x46($s1)
.L155C:
/* 155C */ addiu  $at, $zero, 0x2A
/* 1560 */ bnel   $t4, $zero, .L1574
/* 1564 */ lw     $t5, 0x0($s3)
/* 1568 */ beql   $s2, $at, .L1A70
/* 156C */ lw     $t1, 0x90($sp)
/* 1570 */ lw     $t5, 0x0($s3)
.L1574:
/* 1574 */ sll    $t8, $s2, 4
/* 1578 */ sll    $t3, $s2, 4
/* 157C */ lw     $v0, 0x8($t5)
/* 1580 */ lw     $t7, 0x4($s3)
/* 1584 */ or     $v1, $zero, $zero
/* 1588 */ addu   $s0, $v0, $t8
/* 158C */ lh     $a2, 0x6($s0)
/* 1590 */ addu   $t2, $v0, $t3
/* 1594 */ lh     $t1, 0x16($t2)
/* 1598 */ sll    $t6, $a2, 4
/* 159C */ swc1   $f22, 0xE4($sp)
/* 15A0 */ subu   $t0, $t1, $a2
/* 15A4 */ swc1   $f20, 0xE8($sp)
/* 15A8 */ swc1   $f22, 0xEC($sp)
/* 15AC */ blez   $t0, .L18F0
/* 15B0 */ addu   $a3, $t7, $t6
/* 15B4 */ andi   $a1, $t0, 0x3
/* 15B8 */ beqz   $a1, .L1684
/* 15BC */ or     $a0, $a1, $zero
/* 15C0 */ sll    $t9, $zero, 4
/* 15C4 */ addu   $v0, $a3, $t9
/* 15C8 */ addiu  $v1, $v1, 0x1
/* 15CC */ beq    $a0, $v1, .L1630
/* 15D0 */ lh     $t4, 0x0($v0)
.L15D4:
/* 15D4 */ mtc1   $t4, $f18
/* 15D8 */ lwc1   $f16, 0xE4($sp)
/* 15DC */ lwc1   $f14, 0xE8($sp)
/* 15E0 */ cvt.s.w $f18, $f18
/* 15E4 */ lwc1   $f12, 0xEC($sp)
/* 15E8 */ addiu  $v1, $v1, 0x1
/* 15EC */ addiu  $v0, $v0, 0x10
/* 15F0 */ add.s  $f18, $f16, $f18
/* 15F4 */ swc1   $f18, 0xE4($sp)
/* 15F8 */ lh     $t5, -0xE($v0)
/* 15FC */ mtc1   $t5, $f18
/* 1600 */ nop
/* 1604 */ cvt.s.w $f18, $f18
/* 1608 */ add.s  $f18, $f14, $f18
/* 160C */ swc1   $f18, 0xE8($sp)
/* 1610 */ lh     $t8, -0xC($v0)
/* 1614 */ mtc1   $t8, $f18
/* 1618 */ nop
/* 161C */ cvt.s.w $f18, $f18
/* 1620 */ add.s  $f18, $f12, $f18
/* 1624 */ swc1   $f18, 0xEC($sp)
/* 1628 */ bne    $a0, $v1, .L15D4
/* 162C */ lh     $t4, 0x0($v0)
.L1630:
/* 1630 */ mtc1   $t4, $f18
/* 1634 */ lwc1   $f16, 0xE4($sp)
/* 1638 */ lwc1   $f14, 0xE8($sp)
/* 163C */ cvt.s.w $f18, $f18
/* 1640 */ lwc1   $f12, 0xEC($sp)
/* 1644 */ addiu  $v0, $v0, 0x10
/* 1648 */ add.s  $f18, $f16, $f18
/* 164C */ swc1   $f18, 0xE4($sp)
/* 1650 */ lh     $t5, -0xE($v0)
/* 1654 */ mtc1   $t5, $f18
/* 1658 */ nop
/* 165C */ cvt.s.w $f18, $f18
/* 1660 */ add.s  $f18, $f14, $f18
/* 1664 */ swc1   $f18, 0xE8($sp)
/* 1668 */ lh     $t8, -0xC($v0)
/* 166C */ mtc1   $t8, $f18
/* 1670 */ nop
/* 1674 */ cvt.s.w $f18, $f18
/* 1678 */ add.s  $f18, $f12, $f18
/* 167C */ swc1   $f18, 0xEC($sp)
/* 1680 */ beq    $v1, $t0, .L18F0
.L1684:
/* 1684 */ sll    $t7, $v1, 4
/* 1688 */ addu   $v0, $a3, $t7
/* 168C */ lh     $t6, 0x0($v0)
/* 1690 */ lwc1   $f8, 0xE4($sp)
/* 1694 */ lwc1   $f6, 0xE8($sp)
/* 1698 */ mtc1   $t6, $f10
/* 169C */ lwc1   $f12, 0xEC($sp)
/* 16A0 */ addiu  $v1, $v1, 0x4
/* 16A4 */ cvt.s.w $f10, $f10
/* 16A8 */ add.s  $f16, $f8, $f10
/* 16AC */ swc1   $f16, 0xE4($sp)
/* 16B0 */ lh     $t3, 0x2($v0)
/* 16B4 */ mtc1   $t3, $f10
/* 16B8 */ nop
/* 16BC */ cvt.s.w $f10, $f10
/* 16C0 */ add.s  $f18, $f6, $f10
/* 16C4 */ swc1   $f18, 0xE8($sp)
/* 16C8 */ lh     $t2, 0x4($v0)
/* 16CC */ mtc1   $t2, $f10
/* 16D0 */ nop
/* 16D4 */ cvt.s.w $f10, $f10
/* 16D8 */ add.s  $f14, $f12, $f10
/* 16DC */ swc1   $f14, 0xEC($sp)
/* 16E0 */ beq    $v1, $t0, .L181C
/* 16E4 */ lh     $t1, 0x10($v0)
.L16E8:
/* 16E8 */ mtc1   $t1, $f12
/* 16EC */ addiu  $v1, $v1, 0x4
/* 16F0 */ addiu  $v0, $v0, 0x40
/* 16F4 */ cvt.s.w $f12, $f12
/* 16F8 */ add.s  $f12, $f16, $f12
/* 16FC */ swc1   $f12, 0xE4($sp)
/* 1700 */ lh     $t9, -0x2E($v0)
/* 1704 */ mtc1   $t9, $f10
/* 1708 */ nop
/* 170C */ cvt.s.w $f10, $f10
/* 1710 */ add.s  $f10, $f18, $f10
/* 1714 */ swc1   $f10, 0xE8($sp)
/* 1718 */ lh     $t4, -0x2C($v0)
/* 171C */ mtc1   $t4, $f8
/* 1720 */ nop
/* 1724 */ cvt.s.w $f8, $f8
/* 1728 */ add.s  $f8, $f14, $f8
/* 172C */ swc1   $f8, 0xEC($sp)
/* 1730 */ lh     $t5, -0x20($v0)
/* 1734 */ mtc1   $t5, $f6
/* 1738 */ nop
/* 173C */ cvt.s.w $f6, $f6
/* 1740 */ add.s  $f6, $f12, $f6
/* 1744 */ swc1   $f6, 0xE4($sp)
/* 1748 */ lh     $t8, -0x1E($v0)
/* 174C */ mtc1   $t8, $f12
/* 1750 */ nop
/* 1754 */ cvt.s.w $f12, $f12
/* 1758 */ add.s  $f12, $f10, $f12
/* 175C */ swc1   $f12, 0xE8($sp)
/* 1760 */ lh     $t7, -0x1C($v0)
/* 1764 */ mtc1   $t7, $f10
/* 1768 */ nop
/* 176C */ cvt.s.w $f10, $f10
/* 1770 */ add.s  $f10, $f8, $f10
/* 1774 */ swc1   $f10, 0xEC($sp)
/* 1778 */ lh     $t6, -0x10($v0)
/* 177C */ mtc1   $t6, $f8
/* 1780 */ nop
/* 1784 */ cvt.s.w $f8, $f8
/* 1788 */ add.s  $f8, $f6, $f8
/* 178C */ swc1   $f8, 0xE4($sp)
/* 1790 */ lh     $t3, -0xE($v0)
/* 1794 */ lwc1   $f8, 0xE4($sp)
/* 1798 */ mtc1   $t3, $f6
/* 179C */ nop
/* 17A0 */ cvt.s.w $f6, $f6
/* 17A4 */ add.s  $f6, $f12, $f6
/* 17A8 */ swc1   $f6, 0xE8($sp)
/* 17AC */ lh     $t2, -0xC($v0)
/* 17B0 */ lwc1   $f6, 0xE8($sp)
/* 17B4 */ mtc1   $t2, $f12
/* 17B8 */ nop
/* 17BC */ cvt.s.w $f12, $f12
/* 17C0 */ add.s  $f12, $f10, $f12
/* 17C4 */ swc1   $f12, 0xEC($sp)
/* 17C8 */ lh     $t6, 0x0($v0)
/* 17CC */ lwc1   $f12, 0xEC($sp)
/* 17D0 */ mtc1   $t6, $f10
/* 17D4 */ nop
/* 17D8 */ cvt.s.w $f10, $f10
/* 17DC */ add.s  $f16, $f8, $f10
/* 17E0 */ swc1   $f16, 0xE4($sp)
/* 17E4 */ lh     $t3, 0x2($v0)
/* 17E8 */ mtc1   $t3, $f10
/* 17EC */ nop
/* 17F0 */ cvt.s.w $f10, $f10
/* 17F4 */ add.s  $f18, $f6, $f10
/* 17F8 */ swc1   $f18, 0xE8($sp)
/* 17FC */ lh     $t2, 0x4($v0)
/* 1800 */ mtc1   $t2, $f10
/* 1804 */ nop
/* 1808 */ cvt.s.w $f10, $f10
/* 180C */ add.s  $f14, $f12, $f10
/* 1810 */ swc1   $f14, 0xEC($sp)
/* 1814 */ bne    $v1, $t0, .L16E8
/* 1818 */ lh     $t1, 0x10($v0)
.L181C:
/* 181C */ mtc1   $t1, $f12
/* 1820 */ addiu  $v0, $v0, 0x40
/* 1824 */ cvt.s.w $f12, $f12
/* 1828 */ add.s  $f12, $f16, $f12
/* 182C */ swc1   $f12, 0xE4($sp)
/* 1830 */ lh     $t9, -0x2E($v0)
/* 1834 */ mtc1   $t9, $f10
/* 1838 */ nop
/* 183C */ cvt.s.w $f10, $f10
/* 1840 */ add.s  $f10, $f18, $f10
/* 1844 */ swc1   $f10, 0xE8($sp)
/* 1848 */ lh     $t4, -0x2C($v0)
/* 184C */ mtc1   $t4, $f8
/* 1850 */ nop
/* 1854 */ cvt.s.w $f8, $f8
/* 1858 */ add.s  $f8, $f14, $f8
/* 185C */ swc1   $f8, 0xEC($sp)
/* 1860 */ lh     $t5, -0x20($v0)
/* 1864 */ mtc1   $t5, $f6
/* 1868 */ nop
/* 186C */ cvt.s.w $f6, $f6
/* 1870 */ add.s  $f6, $f12, $f6
/* 1874 */ swc1   $f6, 0xE4($sp)
/* 1878 */ lh     $t8, -0x1E($v0)
/* 187C */ mtc1   $t8, $f12
/* 1880 */ nop
/* 1884 */ cvt.s.w $f12, $f12
/* 1888 */ add.s  $f12, $f10, $f12
/* 188C */ swc1   $f12, 0xE8($sp)
/* 1890 */ lh     $t7, -0x1C($v0)
/* 1894 */ mtc1   $t7, $f10
/* 1898 */ nop
/* 189C */ cvt.s.w $f10, $f10
/* 18A0 */ add.s  $f10, $f8, $f10
/* 18A4 */ swc1   $f10, 0xEC($sp)
/* 18A8 */ lh     $t6, -0x10($v0)
/* 18AC */ mtc1   $t6, $f8
/* 18B0 */ nop
/* 18B4 */ cvt.s.w $f8, $f8
/* 18B8 */ add.s  $f8, $f6, $f8
/* 18BC */ swc1   $f8, 0xE4($sp)
/* 18C0 */ lh     $t3, -0xE($v0)
/* 18C4 */ mtc1   $t3, $f6
/* 18C8 */ nop
/* 18CC */ cvt.s.w $f6, $f6
/* 18D0 */ add.s  $f6, $f12, $f6
/* 18D4 */ swc1   $f6, 0xE8($sp)
/* 18D8 */ lh     $t2, -0xC($v0)
/* 18DC */ mtc1   $t2, $f12
/* 18E0 */ nop
/* 18E4 */ cvt.s.w $f12, $f12
/* 18E8 */ add.s  $f12, $f10, $f12
/* 18EC */ swc1   $f12, 0xEC($sp)
.L18F0:
/* 18F0 */ mtc1   $t0, $f4
/* 18F4 */ lwc1   $f8, 0xE4($sp)
/* 18F8 */ lwc1   $f18, 0xE8($sp)
/* 18FC */ cvt.s.w $f0, $f4
/* 1900 */ lwc1   $f16, 0xEC($sp)
/* 1904 */ swc1   $f24, 0xE0($sp)
/* 1908 */ addiu  $t2, $sp, 0xEC
/* 190C */ div.s  $f10, $f8, $f0
/* 1910 */ div.s  $f6, $f18, $f0
/* 1914 */ swc1   $f10, 0xE4($sp)
/* 1918 */ mfc1   $a1, $f10
/* 191C */ div.s  $f4, $f16, $f0
/* 1920 */ swc1   $f6, 0xE8($sp)
/* 1924 */ mfc1   $a2, $f6
/* 1928 */ swc1   $f4, 0xEC($sp)
/* 192C */ lhu    $t5, 0x34($s3)
/* 1930 */ lb     $t9, 0x1($s0)
/* 1934 */ mfc1   $a3, $f4
/* 1938 */ andi   $t8, $t5, 0x1
/* 193C */ sll    $t7, $t8, 2
/* 1940 */ addu   $t6, $s3, $t7
/* 1944 */ sll    $t4, $t9, 6
/* 1948 */ lw     $t3, 0xC($t6)
/* 194C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1950 */ sw     $t2, 0x18($sp)
/* 1954 */ sw     $fp, 0x14($sp)
/* 1958 */ sw     $s7, 0x10($sp)
/* 195C */ jalr   $t9
/* 1960 */ addu   $a0, $t4, $t3
/* 1964 */ lw     $gp, 0x5C($sp)
/* 1968 */ lwc1   $f8, 0xE4($sp)
/* 196C */ lwc1   $f10, 0xEC($sp)
/* 1970 */ lw     $at, GOT_D_80092A70($gp)
/* 1974 */ addiu  $t1, $zero, -0x1
/* 1978 */ addiu  $t8, $zero, -0x1
/* 197C */ lwc1   $f18, 0x0($at)
/* 1980 */ lw     $at, GOT_D_80092A74($gp)
/* 1984 */ add.s  $f16, $f8, $f18
/* 1988 */ lwc1   $f6, 0x0($at)
/* 198C */ lw     $at, GOT_ro($gp)
/* 1990 */ add.s  $f4, $f10, $f6
/* 1994 */ swc1   $f16, 0xE4($sp)
/* 1998 */ lwc1   $f6, %lo(ro_50)($at)
/* 199C */ swc1   $f4, 0xEC($sp)
/* 19A0 */ lwc1   $f0, 0x24($s1)
/* 19A4 */ lwc1   $f2, 0x28($s1)
/* 19A8 */ lwc1   $f12, 0x2C($s1)
/* 19AC */ mul.s  $f8, $f0, $f0
/* 19B0 */ nop
/* 19B4 */ mul.s  $f18, $f2, $f2
/* 19B8 */ add.s  $f16, $f8, $f18
/* 19BC */ mul.s  $f10, $f12, $f12
/* 19C0 */ add.s  $f14, $f16, $f10
/* 19C4 */ c.lt.s $f14, $f6
/* 19C8 */ nop
/* 19CC */ bc1f   .L1A08
/* 19D0 */ nop
/* 19D4 */ lw     $t9, 0x0($s5)
/* 19D8 */ sw     $t1, 0x10($sp)
/* 19DC */ sw     $zero, 0x14($sp)
/* 19E0 */ lw     $t5, 0x0($t9)
/* 19E4 */ or     $a0, $s1, $zero
/* 19E8 */ addiu  $a1, $zero, 0x19A
/* 19EC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 19F0 */ or     $a2, $s6, $zero
/* 19F4 */ or     $a3, $s4, $zero
/* 19F8 */ jalr   $t9
/* 19FC */ nop
/* 1A00 */ b      .L1A38
/* 1A04 */ lw     $gp, 0x5C($sp)
.L1A08:
/* 1A08 */ lw     $t7, 0x0($s5)
/* 1A0C */ sw     $t8, 0x10($sp)
/* 1A10 */ sw     $zero, 0x14($sp)
/* 1A14 */ lw     $t6, 0x0($t7)
/* 1A18 */ or     $a0, $s1, $zero
/* 1A1C */ addiu  $a1, $zero, 0x19B
/* 1A20 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 1A24 */ or     $a2, $s6, $zero
/* 1A28 */ or     $a3, $s4, $zero
/* 1A2C */ jalr   $t9
/* 1A30 */ nop
/* 1A34 */ lw     $gp, 0x5C($sp)
.L1A38:
/* 1A38 */ lw     $t3, 0x0($s5)
/* 1A3C */ addiu  $t4, $zero, -0x1
/* 1A40 */ sw     $t4, 0x10($sp)
/* 1A44 */ sw     $zero, 0x14($sp)
/* 1A48 */ lw     $t2, 0x0($t3)
/* 1A4C */ or     $a0, $s1, $zero
/* 1A50 */ addiu  $a1, $zero, 0x199
/* 1A54 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1A58 */ or     $a2, $s6, $zero
/* 1A5C */ or     $a3, $s4, $zero
/* 1A60 */ jalr   $t9
/* 1A64 */ nop
/* 1A68 */ lw     $gp, 0x5C($sp)
/* 1A6C */ lw     $t1, 0x90($sp)
.L1A70:
/* 1A70 */ addiu  $s2, $s2, 0x1
/* 1A74 */ bnel   $s2, $t1, .L155C
/* 1A78 */ lh     $t4, 0x46($s1)
.L1A7C:
/* 1A7C */ lw     $t5, 0x8C($sp)
/* 1A80 */ lui    $at, 0x4120
/* 1A84 */ mtc1   $at, $f20
/* 1A88 */ addiu  $t8, $t5, 0x1
/* 1A8C */ lui    $s4, 0x20
/* 1A90 */ lw     $s5, GOT_gDLL_partfx($gp)
/* 1A94 */ addiu  $s7, $sp, 0xE4
/* 1A98 */ addiu  $fp, $sp, 0xE8
/* 1A9C */ sw     $t8, 0x74($sp)
/* 1AA0 */ addiu  $s2, $zero, 0x8
/* 1AA4 */ lw     $t7, 0x0($s3)
.L1AA8:
/* 1AA8 */ lw     $at, GOT_data($gp)
/* 1AAC */ sll    $t4, $s2, 4
/* 1AB0 */ lw     $t6, 0x8($t7)
/* 1AB4 */ lw     $t3, 0x4($s3)
/* 1AB8 */ addiu  $t9, $zero, 0x4
/* 1ABC */ addu   $s0, $t6, $t4
/* 1AC0 */ lh     $a2, 0x6($s0)
/* 1AC4 */ sw     $t9, %lo(data_1864)($at)
/* 1AC8 */ lui    $at, 0xC220
/* 1ACC */ mtc1   $at, $f4
/* 1AD0 */ sll    $t2, $a2, 4
/* 1AD4 */ swc1   $f22, 0xE4($sp)
/* 1AD8 */ swc1   $f20, 0xE8($sp)
/* 1ADC */ addu   $a3, $t3, $t2
/* 1AE0 */ swc1   $f4, 0xEC($sp)
/* 1AE4 */ lh     $t1, 0x40($a3)
/* 1AE8 */ lui    $at, 0x4000
/* 1AEC */ mtc1   $at, $f6
/* 1AF0 */ mtc1   $t1, $f8
/* 1AF4 */ lw     $t9, GOT_mathRnd($gp)
/* 1AF8 */ addiu  $a0, $zero, -0x5
/* 1AFC */ cvt.s.w $f18, $f8
/* 1B00 */ addiu  $a1, $zero, 0x5
/* 1B04 */ swc1   $f18, 0xE4($sp)
/* 1B08 */ lh     $t5, 0x42($a3)
/* 1B0C */ mtc1   $t5, $f16
/* 1B10 */ nop
/* 1B14 */ cvt.s.w $f10, $f16
/* 1B18 */ add.s  $f4, $f10, $f6
/* 1B1C */ swc1   $f4, 0xE8($sp)
/* 1B20 */ lh     $t8, 0x44($a3)
/* 1B24 */ mtc1   $t8, $f8
/* 1B28 */ nop
/* 1B2C */ cvt.s.w $f18, $f8
/* 1B30 */ add.s  $f16, $f18, $f20
/* 1B34 */ jalr   $t9
/* 1B38 */ swc1   $f16, 0xEC($sp)
/* 1B3C */ mtc1   $v0, $f6
/* 1B40 */ lw     $gp, 0x5C($sp)
/* 1B44 */ lwc1   $f10, 0xE4($sp)
/* 1B48 */ cvt.s.w $f4, $f6
/* 1B4C */ lw     $t9, GOT_mathRnd($gp)
/* 1B50 */ addiu  $a0, $zero, -0x5
/* 1B54 */ addiu  $a1, $zero, 0x5
/* 1B58 */ add.s  $f8, $f10, $f4
/* 1B5C */ jalr   $t9
/* 1B60 */ swc1   $f8, 0xE4($sp)
/* 1B64 */ mtc1   $v0, $f16
/* 1B68 */ lw     $gp, 0x5C($sp)
/* 1B6C */ lwc1   $f18, 0xE8($sp)
/* 1B70 */ cvt.s.w $f6, $f16
/* 1B74 */ lw     $t9, GOT_mathRnd($gp)
/* 1B78 */ addiu  $a0, $zero, -0x5
/* 1B7C */ addiu  $a1, $zero, 0x5
/* 1B80 */ add.s  $f10, $f18, $f6
/* 1B84 */ jalr   $t9
/* 1B88 */ swc1   $f10, 0xE8($sp)
/* 1B8C */ mtc1   $v0, $f8
/* 1B90 */ lwc1   $f4, 0xEC($sp)
/* 1B94 */ swc1   $f24, 0xE0($sp)
/* 1B98 */ cvt.s.w $f16, $f8
/* 1B9C */ lw     $gp, 0x5C($sp)
/* 1BA0 */ addiu  $t8, $sp, 0xEC
/* 1BA4 */ lw     $a1, 0xE4($sp)
/* 1BA8 */ lw     $a2, 0xE8($sp)
/* 1BAC */ add.s  $f18, $f4, $f16
/* 1BB0 */ swc1   $f18, 0xEC($sp)
/* 1BB4 */ lhu    $t3, 0x34($s3)
/* 1BB8 */ lb     $t6, 0x1($s0)
/* 1BBC */ mfc1   $a3, $f18
/* 1BC0 */ andi   $t2, $t3, 0x1
/* 1BC4 */ sll    $t9, $t2, 2
/* 1BC8 */ addu   $t1, $s3, $t9
/* 1BCC */ lw     $t5, 0xC($t1)
/* 1BD0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1BD4 */ sll    $t4, $t6, 6
/* 1BD8 */ sw     $t8, 0x18($sp)
/* 1BDC */ sw     $fp, 0x14($sp)
/* 1BE0 */ sw     $s7, 0x10($sp)
/* 1BE4 */ jalr   $t9
/* 1BE8 */ addu   $a0, $t4, $t5
/* 1BEC */ lw     $gp, 0x5C($sp)
/* 1BF0 */ lwc1   $f6, 0xE4($sp)
/* 1BF4 */ lwc1   $f4, 0xEC($sp)
/* 1BF8 */ lw     $at, GOT_D_80092A70($gp)
/* 1BFC */ addiu  $t7, $zero, -0x1
/* 1C00 */ lwc1   $f10, 0x0($at)
/* 1C04 */ lw     $at, GOT_D_80092A74($gp)
/* 1C08 */ add.s  $f8, $f6, $f10
/* 1C0C */ lwc1   $f16, 0x0($at)
/* 1C10 */ lw     $at, GOT_ro($gp)
/* 1C14 */ add.s  $f18, $f4, $f16
/* 1C18 */ swc1   $f8, 0xE4($sp)
/* 1C1C */ lwc1   $f4, 0xE8($sp)
/* 1C20 */ swc1   $f18, 0xEC($sp)
/* 1C24 */ lwc1   $f0, 0x24($s1)
/* 1C28 */ add.s  $f6, $f0, $f0
/* 1C2C */ add.s  $f10, $f8, $f6
/* 1C30 */ swc1   $f10, 0xE4($sp)
/* 1C34 */ lwc1   $f2, 0x28($s1)
/* 1C38 */ add.s  $f16, $f2, $f2
/* 1C3C */ add.s  $f8, $f4, $f16
/* 1C40 */ swc1   $f8, 0xE8($sp)
/* 1C44 */ lwc1   $f12, 0x2C($s1)
/* 1C48 */ add.s  $f6, $f12, $f12
/* 1C4C */ add.s  $f10, $f18, $f6
/* 1C50 */ lwc1   $f6, %lo(ro_54)($at)
/* 1C54 */ swc1   $f10, 0xEC($sp)
/* 1C58 */ lwc1   $f0, 0x24($s1)
/* 1C5C */ lwc1   $f2, 0x28($s1)
/* 1C60 */ lwc1   $f12, 0x2C($s1)
/* 1C64 */ mul.s  $f4, $f0, $f0
/* 1C68 */ nop
/* 1C6C */ mul.s  $f16, $f2, $f2
/* 1C70 */ add.s  $f8, $f4, $f16
/* 1C74 */ mul.s  $f18, $f12, $f12
/* 1C78 */ add.s  $f14, $f8, $f18
/* 1C7C */ c.lt.s $f14, $f6
/* 1C80 */ nop
/* 1C84 */ bc1f   .L1CBC
/* 1C88 */ nop
/* 1C8C */ lw     $t6, 0x0($s5)
/* 1C90 */ sw     $t7, 0x10($sp)
/* 1C94 */ sw     $zero, 0x14($sp)
/* 1C98 */ lw     $t3, 0x0($t6)
/* 1C9C */ or     $a0, $s1, $zero
/* 1CA0 */ addiu  $a1, $zero, 0x19D
/* 1CA4 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1CA8 */ or     $a2, $s6, $zero
/* 1CAC */ or     $a3, $s4, $zero
/* 1CB0 */ jalr   $t9
/* 1CB4 */ nop
/* 1CB8 */ lw     $gp, 0x5C($sp)
.L1CBC:
/* 1CBC */ lw     $t1, 0x0($s5)
/* 1CC0 */ addiu  $t2, $zero, -0x1
/* 1CC4 */ sw     $t2, 0x10($sp)
/* 1CC8 */ sw     $zero, 0x14($sp)
/* 1CCC */ lw     $t4, 0x0($t1)
/* 1CD0 */ or     $a0, $s1, $zero
/* 1CD4 */ addiu  $a1, $zero, 0x19C
/* 1CD8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1CDC */ or     $a2, $s6, $zero
/* 1CE0 */ or     $a3, $s4, $zero
/* 1CE4 */ jalr   $t9
/* 1CE8 */ nop
/* 1CEC */ lw     $t5, 0x74($sp)
/* 1CF0 */ addiu  $s2, $s2, 0x1
/* 1CF4 */ lw     $gp, 0x5C($sp)
/* 1CF8 */ bnel   $s2, $t5, .L1AA8
/* 1CFC */ lw     $t7, 0x0($s3)
.L1D00:
/* 1D00 */ lw     $ra, 0x64($sp)
.L1D04:
/* 1D04 */ ldc1   $f20, 0x20($sp)
/* 1D08 */ ldc1   $f22, 0x28($sp)
/* 1D0C */ ldc1   $f24, 0x30($sp)
/* 1D10 */ lw     $s0, 0x3C($sp)
/* 1D14 */ lw     $s1, 0x40($sp)
/* 1D18 */ lw     $s2, 0x44($sp)
/* 1D1C */ lw     $s3, 0x48($sp)
/* 1D20 */ lw     $s4, 0x4C($sp)
/* 1D24 */ lw     $s5, 0x50($sp)
/* 1D28 */ lw     $s6, 0x54($sp)
/* 1D2C */ lw     $s7, 0x58($sp)
/* 1D30 */ lw     $fp, 0x60($sp)
/* 1D34 */ jr     $ra
/* 1D38 */ addiu  $sp, $sp, 0xF8

# Compares two directions against a limit angle.
glabel partpointsIsFacing
/* 1D3C */ lui    $gp, 0x0
/* 1D40 */ ori    $gp, $gp, 0x0
/* 1D44 */ nop
/* 1D48 */ addiu  $sp, $sp, -0x48
/* 1D4C */ sw     $ra, 0x1C($sp)
/* 1D50 */ sw     $gp, 0x18($sp)
/* 1D54 */ sw     $a2, 0x50($sp)
/* 1D58 */ lwc1   $f4, 0x4($a1)
/* 1D5C */ lwc1   $f14, 0x0($a0)
/* 1D60 */ lwc1   $f16, 0x0($a1)
/* 1D64 */ lwc1   $f0, 0x8($a1)
/* 1D68 */ lwc1   $f2, 0x8($a0)
/* 1D6C */ lwc1   $f18, 0x4($a0)
/* 1D70 */ swc1   $f4, 0x20($sp)
/* 1D74 */ mul.s  $f6, $f14, $f16
/* 1D78 */ lwc1   $f8, 0x20($sp)
/* 1D7C */ addiu  $v1, $zero, 0x1
/* 1D80 */ mul.s  $f10, $f18, $f8
/* 1D84 */ add.s  $f4, $f6, $f10
/* 1D88 */ mul.s  $f6, $f0, $f2
/* 1D8C */ add.s  $f10, $f6, $f4
/* 1D90 */ mtc1   $zero, $f6
/* 1D94 */ nop
/* 1D98 */ c.lt.s $f10, $f6
/* 1D9C */ swc1   $f10, 0x44($sp)
/* 1DA0 */ bc1fl  .L1E20
/* 1DA4 */ or     $v0, $v1, $zero
/* 1DA8 */ mul.s  $f4, $f14, $f14
/* 1DAC */ lw     $t9, GOT_sqrtf($gp)
/* 1DB0 */ sw     $v1, 0x38($sp)
/* 1DB4 */ mul.s  $f10, $f18, $f18
/* 1DB8 */ add.s  $f6, $f4, $f10
/* 1DBC */ mul.s  $f4, $f2, $f2
/* 1DC0 */ add.s  $f12, $f4, $f6
/* 1DC4 */ mul.s  $f10, $f8, $f8
/* 1DC8 */ nop
/* 1DCC */ mul.s  $f4, $f16, $f16
/* 1DD0 */ add.s  $f6, $f4, $f10
/* 1DD4 */ mul.s  $f8, $f0, $f0
/* 1DD8 */ add.s  $f4, $f8, $f6
/* 1DDC */ mul.s  $f12, $f12, $f4
/* 1DE0 */ jalr   $t9
/* 1DE4 */ swc1   $f4, 0x3C($sp)
/* 1DE8 */ lwc1   $f10, 0x44($sp)
/* 1DEC */ lw     $gp, 0x18($sp)
/* 1DF0 */ lw     $t6, 0x50($sp)
/* 1DF4 */ div.s  $f2, $f10, $f0
/* 1DF8 */ lw     $at, GOT_ro($gp)
/* 1DFC */ lw     $v1, 0x38($sp)
/* 1E00 */ swc1   $f2, 0x0($t6)
/* 1E04 */ lwc1   $f8, %lo(ro_58)($at)
/* 1E08 */ c.lt.s $f2, $f8
/* 1E0C */ nop
/* 1E10 */ bc1fl  .L1E20
/* 1E14 */ or     $v0, $v1, $zero
/* 1E18 */ addiu  $v1, $zero, -0x1
/* 1E1C */ or     $v0, $v1, $zero
.L1E20:
/* 1E20 */ lw     $ra, 0x1C($sp)
/* 1E24 */ addiu  $sp, $sp, 0x48
/* 1E28 */ jr     $ra
/* 1E2C */ nop

dll_rodata
ro_0:
    .asciz "static float scal[]={"
    .balign 4
    .asciz "%fF,\n"
    .balign 4
    .word 0x7D3B0000
    .asciz "static float zscal[]={"
    .balign 4
    .asciz "%fF,\n"
    .balign 4
    .word 0x7D3B0000
ro_48:
    .word 0x41A028F6  # 20.02f
ro_4C:
    .word 0x3D4AC083  # 0.0495f
ro_50:
    .word 0x3DCCCCCD  # 0.1f
ro_54:
    .word 0x3C23D70A  # 0.01f
ro_58:
    .word 0xBE4CCCCD  # -0.2f
    .word 0x00000000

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
data_1130:
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
data_11C0:
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0xC4BB8000  # -1500f
data_1250:
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0xC4BB8000  # -1500f
    .word 0x00000000
    .word 0x44BB8000  # 1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0xC4BB8000  # -1500f
    .word 0x44BB8000  # 1500f
    .word 0x00000000
data_12E0:
    .word 0xFE0CFC7C
    .word 0xFE0C0000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0xFE0C0000
    .word 0x01E00000
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0x01F40000
    .word 0x03E00000
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0x01F40000
    .word 0x05E00000
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0xFE0C0000
    .word 0x000003E0
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0xFE0C0000
    .word 0x01E003E0
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0x01F40000
    .word 0x03E003E0
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0x01F40000
    .word 0x05E003E0
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0xFE0C0000
    .word 0x000007E0
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0xFE0C0000
    .word 0x01E007E0
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0x01F40000
    .word 0x03E007E0
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0x01F40000
    .word 0x05E007E0
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0xFE0C0000
    .word 0x00000BE0
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0xFE0C0000
    .word 0x01E00BE0
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0x01F40000
    .word 0x03E00BE0
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0x01F40000
    .word 0x05E00BE0
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0xFE0C0000
    .word 0x00000FE0
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0xFE0C0000
    .word 0x01E00FE0
    .word 0xFFFFFFFF
    .word 0x01F4FC7C
    .word 0x01F40000
    .word 0x03E00FE0
    .word 0xFFFFFFFF
    .word 0xFE0CFC7C
    .word 0x01F40000
    .word 0x05E00FE0
    .word 0xFFFFFFFF
data_1420:
    .word 0x00000405
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000501
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00010506
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00010602
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00020607
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00020703
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00030704
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00030400
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00040809
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00040905
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0005090A
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00050A06
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00060A0B
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00060B07
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00070B08
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00070804
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00080C0D
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00080D09
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00090D0E
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00090E0A
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000A0E0F
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000A0F0B
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000B0F0C
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000B0C08
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000C1011
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000C110D
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000D1112
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000D120E
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000E1213
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000E130F
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000F1310
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000F100C
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000201
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000203
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00040605
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00040607
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00080A09
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00080A0B
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000C0E0D
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x000C0E0F
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00101211
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00101213
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_16C0:
    .word 0x01010101
    .word 0x01010101
    .word 0x01020202
    .word 0x02020101
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x01010101
    .word 0x01010000
    .word 0x06000000
data_16E8:
    .word 0x00010203
    .word 0x04000506
    .word 0x0708090A
    .word 0x0B0D0D10
    .word 0x11121314
    .word 0x16171819
    .word 0x1A0F1D20
    .word 0x0F0F1C1C
    .word 0x21000000
data_170C:
    .word 0x3F70A3D7  # 0.94f
    .word 0x3F28F5C3  # 0.66f
    .word 0x3EFC6A7F  # 0.493f
    .word 0x3F116873  # 0.568f
    .word 0x3F049BA6  # 0.518f
    .word 0x3F000000  # 0.5f
    .word 0x3EED0E56  # 0.463f
    .word 0x3F1E353F  # 0.618f
    .word 0x3F049BA6  # 0.518f
    .word 0x3EE66666  # 0.45f
    .word 0x3F2353F8  # 0.638f
    .word 0x3F578D50  # 0.842f
    .word 0x3F19999A  # 0.6f
    .word 0x3ED374BC  # 0.413f
    .word 0x3F666666  # 0.9f
    .word 0x3F5CAC08  # 0.862f
    .word 0x3F049BA6  # 0.518f
    .word 0x3F15C28F  # 0.585f
    .word 0x3E91EB85  # 0.285f
    .word 0x3EEE147B  # 0.465f
    .word 0x3EC00000  # 0.375f
    .word 0x3F400000  # 0.75f
    .word 0x3F0A3D71  # 0.54f
    .word 0x3F1D70A4  # 0.615f
    .word 0x3E19999A  # 0.15f
    .word 0x3EEA7EFA  # 0.458f
    .word 0x3ECB4396  # 0.397f
    .word 0x3F400000  # 0.75f
    .word 0x3F6FDF3B  # 0.937f
    .word 0x3F71EB85  # 0.945f
    .word 0x3F400000  # 0.75f
    .word 0x3F400000  # 0.75f
    .word 0x3F5CAC08  # 0.862f
    .word 0x3F726E98  # 0.947f
    .word 0x3F400000  # 0.75f
data_1798:
    .word 0x3F400000  # 0.75f
    .word 0x3F800000  # 1f
    .word 0x3F45A1CB  # 0.772f
    .word 0x3F778D50  # 0.967f
    .word 0x3F778D50  # 0.967f
    .word 0x3F90A3D7  # 1.13f
    .word 0x3F3645A2  # 0.712f
    .word 0x3F84BC6A  # 1.037f
    .word 0x3F41CAC1  # 0.757f
    .word 0x3EE66666  # 0.45f
    .word 0x3E3645A2  # 0.178f
    .word 0x3EED0E56  # 0.463f
    .word 0x3F19999A  # 0.6f
    .word 0x3ED374BC  # 0.413f
    .word 0x3F666666  # 0.9f
    .word 0x3F5CAC08  # 0.862f
    .word 0x3F049BA6  # 0.518f
    .word 0x3F15C28F  # 0.585f
    .word 0x3F0E147B  # 0.555f
    .word 0x3EEE147B  # 0.465f
    .word 0x3EC00000  # 0.375f
    .word 0x3F400000  # 0.75f
    .word 0x3F0A3D71  # 0.54f
    .word 0x3F1D70A4  # 0.615f
    .word 0x3F028F5C  # 0.51f
    .word 0x3EEA7EFA  # 0.458f
    .word 0x3ECB4396  # 0.397f
    .word 0x3F400000  # 0.75f
    .word 0x3EF9DB23  # 0.488f
    .word 0x3F71EB85  # 0.945f
    .word 0x3F400000  # 0.75f
    .word 0x3F400000  # 0.75f
    .word 0x3F5CAC08  # 0.862f
    .word 0x3F0ED917  # 0.558f
    .word 0x3F400000  # 0.75f
data_1824:
    .word 0x00000000
data_1828:
    .word 0x00000000
data_182C:
    .word 0x00000000
    .word 0x00000258
data_1834:
    .word 0x00000000  # 0f
data_1838:
    .word 0x41200000  # 10f
data_183C:
    .word 0x00000000
data_1840:
    .word 0x00000000
data_1844:
    .word 0x00000000
data_1848:
    .word 0x00000000
data_184C:
    .word 0xBF800000  # -1f
    .word 0x00000000
    .word 0x00000000
data_1858:
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
data_1864:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x1C
bss_1C: .space 0x4
