# DLL 199 (id 0x200D): projgfx13 (effect script for projgfx (DLL 15))
# text 0x540, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx13_ctor
dll_dtor   projgfx13_dtor
dll_export projgfx13_createCageLightning  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
got_import gDLL_newclouds, 0x18
dll_gp_relocs
    .word projgfx13_createCageLightning
dll_data_relocs
dll_got_end

dll_text

glabel projgfx13_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx13_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# bolt from 325 units above to the object, random start, flash of the sky; used by SB_KyteCage
# export 0
glabel projgfx13_createCageLightning
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1A0
/* 0028 */ mtc1   $zero, $f0
/* 002C */ sw     $ra, 0x1C($sp)
/* 0030 */ sw     $gp, 0x18($sp)
/* 0034 */ sw     $a0, 0x1A0($sp)
/* 0038 */ sw     $a1, 0x1A4($sp)
/* 003C */ sw     $a2, 0x1A8($sp)
/* 0040 */ lw     $t9, GOT_mathRnd($gp)
/* 0044 */ lui    $at, 0x8
/* 0048 */ ori    $at, $at, 0x1041
/* 004C */ or     $t6, $a3, $at
/* 0050 */ sw     $t6, 0x6C($sp)
/* 0054 */ sw     $zero, 0x70($sp)
/* 0058 */ addiu  $a0, $zero, -0x104
/* 005C */ addiu  $a1, $zero, 0x104
/* 0060 */ swc1   $f0, 0xB0($sp)
/* 0064 */ swc1   $f0, 0xC8($sp)
/* 0068 */ jalr   $t9
/* 006C */ swc1   $f0, 0xE0($sp)
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ mtc1   $v0, $f4
/* 0078 */ addiu  $a0, $zero, -0x104
/* 007C */ lw     $at, GOT_ro($gp)
/* 0080 */ cvt.s.w $f0, $f4
/* 0084 */ lw     $t9, GOT_mathRnd($gp)
/* 0088 */ lwc1   $f2, %lo(ro_0)($at)
/* 008C */ addiu  $a1, $zero, 0x104
/* 0090 */ swc1   $f2, 0xBC($sp)
/* 0094 */ jalr   $t9
/* 0098 */ swc1   $f0, 0xA4($sp)
/* 009C */ mtc1   $v0, $f6
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ addiu  $a0, $zero, -0x3C
/* 00A8 */ cvt.s.w $f0, $f6
/* 00AC */ lw     $t9, GOT_mathRnd($gp)
/* 00B0 */ addiu  $a1, $zero, 0x3C
/* 00B4 */ jalr   $t9
/* 00B8 */ swc1   $f0, 0xD4($sp)
/* 00BC */ lw     $gp, 0x18($sp)
/* 00C0 */ lwc1   $f0, 0xA4($sp)
/* 00C4 */ lwc1   $f2, 0xB0($sp)
/* 00C8 */ mtc1   $v0, $f18
/* 00CC */ lw     $at, GOT_ro($gp)
/* 00D0 */ sub.s  $f8, $f2, $f0
/* 00D4 */ lw     $t9, GOT_mathRnd($gp)
/* 00D8 */ lwc1   $f10, %lo(ro_4)($at)
/* 00DC */ cvt.s.w $f4, $f18
/* 00E0 */ addiu  $a0, $zero, -0x14
/* 00E4 */ mul.s  $f16, $f8, $f10
/* 00E8 */ addiu  $a1, $zero, 0x14
/* 00EC */ add.s  $f6, $f4, $f0
/* 00F0 */ add.s  $f8, $f16, $f6
/* 00F4 */ jalr   $t9
/* 00F8 */ swc1   $f8, 0xA8($sp)
/* 00FC */ lw     $gp, 0x18($sp)
/* 0100 */ lwc1   $f2, 0xBC($sp)
/* 0104 */ lwc1   $f12, 0xC8($sp)
/* 0108 */ mtc1   $v0, $f16
/* 010C */ lw     $at, GOT_ro($gp)
/* 0110 */ sub.s  $f10, $f12, $f2
/* 0114 */ lw     $t9, GOT_mathRnd($gp)
/* 0118 */ lwc1   $f18, %lo(ro_8)($at)
/* 011C */ cvt.s.w $f6, $f16
/* 0120 */ addiu  $a0, $zero, -0x3C
/* 0124 */ mul.s  $f4, $f10, $f18
/* 0128 */ addiu  $a1, $zero, 0x3C
/* 012C */ add.s  $f8, $f6, $f2
/* 0130 */ add.s  $f10, $f4, $f8
/* 0134 */ jalr   $t9
/* 0138 */ swc1   $f10, 0xC0($sp)
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ lwc1   $f0, 0xD4($sp)
/* 0144 */ lwc1   $f14, 0xE0($sp)
/* 0148 */ mtc1   $v0, $f4
/* 014C */ lw     $at, GOT_ro($gp)
/* 0150 */ sub.s  $f18, $f14, $f0
/* 0154 */ lw     $t9, GOT_mathRnd($gp)
/* 0158 */ lwc1   $f16, %lo(ro_C)($at)
/* 015C */ cvt.s.w $f8, $f4
/* 0160 */ addiu  $a0, $zero, -0x3C
/* 0164 */ mul.s  $f6, $f18, $f16
/* 0168 */ addiu  $a1, $zero, 0x3C
/* 016C */ add.s  $f10, $f8, $f0
/* 0170 */ add.s  $f18, $f6, $f10
/* 0174 */ jalr   $t9
/* 0178 */ swc1   $f18, 0xD8($sp)
/* 017C */ lwc1   $f0, 0xA4($sp)
/* 0180 */ lwc1   $f16, 0xA8($sp)
/* 0184 */ lui    $at, 0xBF80
/* 0188 */ mtc1   $at, $f12
/* 018C */ sub.s  $f4, $f16, $f0
/* 0190 */ mtc1   $v0, $f6
/* 0194 */ lwc1   $f2, 0xBC($sp)
/* 0198 */ lw     $gp, 0x18($sp)
/* 019C */ mul.s  $f8, $f4, $f12
/* 01A0 */ lwc1   $f4, 0xC0($sp)
/* 01A4 */ lw     $t9, GOT_mathRnd($gp)
/* 01A8 */ addiu  $a0, $zero, -0x3C
/* 01AC */ addiu  $a1, $zero, 0x3C
/* 01B0 */ cvt.s.w $f10, $f6
/* 01B4 */ sub.s  $f6, $f4, $f2
/* 01B8 */ add.s  $f18, $f10, $f0
/* 01BC */ mul.s  $f10, $f6, $f12
/* 01C0 */ add.s  $f16, $f8, $f18
/* 01C4 */ add.s  $f8, $f10, $f2
/* 01C8 */ swc1   $f16, 0xA0($sp)
/* 01CC */ jalr   $t9
/* 01D0 */ swc1   $f8, 0xB8($sp)
/* 01D4 */ lwc1   $f0, 0xD4($sp)
/* 01D8 */ lwc1   $f18, 0xD8($sp)
/* 01DC */ mtc1   $v0, $f10
/* 01E0 */ lui    $at, 0xBF80
/* 01E4 */ sub.s  $f16, $f18, $f0
/* 01E8 */ mtc1   $at, $f4
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ cvt.s.w $f8, $f10
/* 01F4 */ mul.s  $f6, $f16, $f4
/* 01F8 */ lw     $t9, GOT_mathRnd($gp)
/* 01FC */ addiu  $a0, $zero, -0x3C
/* 0200 */ addiu  $a1, $zero, 0x3C
/* 0204 */ add.s  $f18, $f8, $f0
/* 0208 */ add.s  $f16, $f6, $f18
/* 020C */ jalr   $t9
/* 0210 */ swc1   $f16, 0xD0($sp)
/* 0214 */ lw     $gp, 0x18($sp)
/* 0218 */ lwc1   $f0, 0xA4($sp)
/* 021C */ lwc1   $f2, 0xB0($sp)
/* 0220 */ mtc1   $v0, $f6
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ sub.s  $f4, $f2, $f0
/* 022C */ lw     $t9, GOT_mathRnd($gp)
/* 0230 */ lwc1   $f10, %lo(ro_10)($at)
/* 0234 */ cvt.s.w $f18, $f6
/* 0238 */ addiu  $a0, $zero, -0x14
/* 023C */ mul.s  $f8, $f4, $f10
/* 0240 */ addiu  $a1, $zero, 0x14
/* 0244 */ add.s  $f16, $f18, $f0
/* 0248 */ add.s  $f4, $f8, $f16
/* 024C */ jalr   $t9
/* 0250 */ swc1   $f4, 0xAC($sp)
/* 0254 */ lw     $gp, 0x18($sp)
/* 0258 */ lwc1   $f2, 0xBC($sp)
/* 025C */ lwc1   $f12, 0xC8($sp)
/* 0260 */ mtc1   $v0, $f8
/* 0264 */ lw     $at, GOT_ro($gp)
/* 0268 */ sub.s  $f10, $f12, $f2
/* 026C */ lw     $t9, GOT_mathRnd($gp)
/* 0270 */ lwc1   $f6, %lo(ro_14)($at)
/* 0274 */ cvt.s.w $f16, $f8
/* 0278 */ addiu  $a0, $zero, -0x3C
/* 027C */ mul.s  $f18, $f10, $f6
/* 0280 */ addiu  $a1, $zero, 0x3C
/* 0284 */ add.s  $f4, $f16, $f2
/* 0288 */ add.s  $f10, $f18, $f4
/* 028C */ jalr   $t9
/* 0290 */ swc1   $f10, 0xC4($sp)
/* 0294 */ lw     $gp, 0x18($sp)
/* 0298 */ lwc1   $f0, 0xD4($sp)
/* 029C */ lwc1   $f14, 0xE0($sp)
/* 02A0 */ mtc1   $v0, $f18
/* 02A4 */ lw     $at, GOT_ro($gp)
/* 02A8 */ sub.s  $f6, $f14, $f0
/* 02AC */ lw     $t9, GOT_mathRnd($gp)
/* 02B0 */ lwc1   $f8, %lo(ro_18)($at)
/* 02B4 */ cvt.s.w $f4, $f18
/* 02B8 */ addiu  $a0, $zero, -0x3C
/* 02BC */ mul.s  $f16, $f6, $f8
/* 02C0 */ addiu  $a1, $zero, 0x3C
/* 02C4 */ add.s  $f10, $f4, $f0
/* 02C8 */ add.s  $f6, $f16, $f10
/* 02CC */ jalr   $t9
/* 02D0 */ swc1   $f6, 0xDC($sp)
/* 02D4 */ lwc1   $f2, 0xB0($sp)
/* 02D8 */ lwc1   $f8, 0xAC($sp)
/* 02DC */ lui    $at, 0xBF80
/* 02E0 */ mtc1   $at, $f0
/* 02E4 */ sub.s  $f18, $f8, $f2
/* 02E8 */ mtc1   $v0, $f16
/* 02EC */ lwc1   $f12, 0xC8($sp)
/* 02F0 */ lw     $gp, 0x18($sp)
/* 02F4 */ mul.s  $f4, $f18, $f0
/* 02F8 */ lwc1   $f18, 0xC4($sp)
/* 02FC */ lw     $t9, GOT_mathRnd($gp)
/* 0300 */ addiu  $a0, $zero, -0x3C
/* 0304 */ addiu  $a1, $zero, 0x3C
/* 0308 */ cvt.s.w $f10, $f16
/* 030C */ sub.s  $f16, $f18, $f12
/* 0310 */ add.s  $f6, $f10, $f2
/* 0314 */ mul.s  $f10, $f16, $f0
/* 0318 */ add.s  $f8, $f4, $f6
/* 031C */ add.s  $f4, $f10, $f12
/* 0320 */ swc1   $f8, 0xB4($sp)
/* 0324 */ jalr   $t9
/* 0328 */ swc1   $f4, 0xCC($sp)
/* 032C */ lwc1   $f14, 0xE0($sp)
/* 0330 */ lwc1   $f6, 0xDC($sp)
/* 0334 */ mtc1   $v0, $f10
/* 0338 */ lui    $at, 0xBF80
/* 033C */ sub.s  $f8, $f6, $f14
/* 0340 */ mtc1   $at, $f18
/* 0344 */ lw     $v1, 0x1A0($sp)
/* 0348 */ cvt.s.w $f4, $f10
/* 034C */ mul.s  $f16, $f8, $f18
/* 0350 */ lw     $gp, 0x18($sp)
/* 0354 */ sb     $zero, 0x86($sp)
/* 0358 */ sw     $zero, 0x24($sp)
/* 035C */ lw     $v0, 0x1A8($sp)
/* 0360 */ add.s  $f6, $f4, $f14
/* 0364 */ lui    $at, 0x3F80
/* 0368 */ addiu  $a0, $zero, 0x7D0
/* 036C */ add.s  $f8, $f16, $f6
/* 0370 */ beqz   $v1, .L394
/* 0374 */ swc1   $f8, 0xE4($sp)
/* 0378 */ lwc1   $f18, 0x18($v1)
/* 037C */ swc1   $f18, 0x34($sp)
/* 0380 */ lwc1   $f10, 0x1C($v1)
/* 0384 */ swc1   $f10, 0x38($sp)
/* 0388 */ lwc1   $f4, 0x20($v1)
/* 038C */ b      .L3AC
/* 0390 */ swc1   $f4, 0x3C($sp)
.L394:
/* 0394 */ lwc1   $f16, 0xC($v0)
/* 0398 */ swc1   $f16, 0x34($sp)
/* 039C */ lwc1   $f6, 0x10($v0)
/* 03A0 */ swc1   $f6, 0x38($sp)
/* 03A4 */ lwc1   $f8, 0x14($v0)
/* 03A8 */ swc1   $f8, 0x3C($sp)
.L3AC:
/* 03AC */ lw     $t9, GOT_mathRnd($gp)
/* 03B0 */ mtc1   $at, $f18
/* 03B4 */ addiu  $a1, $zero, 0x2710
/* 03B8 */ jalr   $t9
/* 03BC */ swc1   $f18, 0x30($sp)
/* 03C0 */ lw     $gp, 0x18($sp)
/* 03C4 */ sh     $v0, 0x2C($sp)
/* 03C8 */ sh     $zero, 0x2A($sp)
/* 03CC */ lw     $t9, GOT_mathRnd($gp)
/* 03D0 */ addiu  $a0, $zero, 0x7D0
/* 03D4 */ addiu  $a1, $zero, 0x2710
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ addiu  $t8, $zero, 0x1
/* 03E4 */ lw     $gp, 0x18($sp)
/* 03E8 */ sb     $t8, 0x87($sp)
/* 03EC */ addiu  $t8, $zero, 0xFF
/* 03F0 */ sb     $t8, 0x94($sp)
/* 03F4 */ mtc1   $zero, $f2
/* 03F8 */ lw     $t8, GOT_gDLL_projgfx($gp)
/* 03FC */ lui    $at, 0x3F80
/* 0400 */ addiu  $t7, $zero, 0x6
/* 0404 */ mtc1   $at, $f0
/* 0408 */ sb     $t7, 0x8A($sp)
/* 040C */ addiu  $t9, $zero, 0x10
/* 0410 */ addiu  $t0, $zero, 0x20
/* 0414 */ addiu  $t1, $zero, -0x1
/* 0418 */ addiu  $t2, $zero, 0x6
/* 041C */ addiu  $t3, $sp, 0xA0
/* 0420 */ addiu  $t4, $zero, 0x1
/* 0424 */ addiu  $t5, $zero, 0x1
/* 0428 */ addiu  $t6, $zero, 0xFF
/* 042C */ addiu  $t7, $zero, 0x4
/* 0430 */ lw     $t8, 0x0($t8)
/* 0434 */ sw     $t9, 0x68($sp)
/* 0438 */ sb     $t0, 0x8B($sp)
/* 043C */ sb     $t1, 0x8C($sp)
/* 0440 */ sb     $t2, 0x8E($sp)
/* 0444 */ sw     $t3, 0x40($sp)
/* 0448 */ sb     $t4, 0x8F($sp)
/* 044C */ sw     $t5, 0x74($sp)
/* 0450 */ sb     $t6, 0x88($sp)
/* 0454 */ sb     $t7, 0x89($sp)
/* 0458 */ addiu  $t9, $zero, 0xFF
/* 045C */ addiu  $t0, $zero, 0xFF
/* 0460 */ addiu  $t1, $zero, 0xFF
/* 0464 */ addiu  $t2, $zero, 0xFF
/* 0468 */ addiu  $t3, $zero, 0xFF
/* 046C */ addiu  $t4, $zero, 0xFF
/* 0470 */ addiu  $t5, $zero, 0xFF
/* 0474 */ addiu  $t6, $zero, -0x4
/* 0478 */ addiu  $t7, $zero, 0x2E
/* 047C */ sh     $v0, 0x28($sp)
/* 0480 */ sb     $zero, 0x8D($sp)
/* 0484 */ sh     $zero, 0x78($sp)
/* 0488 */ sh     $zero, 0x7A($sp)
/* 048C */ sh     $zero, 0x7C($sp)
/* 0490 */ sb     $t9, 0x95($sp)
/* 0494 */ sb     $t0, 0x96($sp)
/* 0498 */ sb     $t1, 0x97($sp)
/* 049C */ sb     $t2, 0x98($sp)
/* 04A0 */ sb     $t3, 0x99($sp)
/* 04A4 */ sb     $t4, 0x9A($sp)
/* 04A8 */ sb     $t5, 0x9B($sp)
/* 04AC */ sh     $zero, 0x7E($sp)
/* 04B0 */ sh     $t6, 0x80($sp)
/* 04B4 */ sb     $zero, 0x90($sp)
/* 04B8 */ sb     $zero, 0x91($sp)
/* 04BC */ sb     $zero, 0x92($sp)
/* 04C0 */ sb     $zero, 0x93($sp)
/* 04C4 */ sh     $t7, 0x82($sp)
/* 04C8 */ sh     $zero, 0x84($sp)
/* 04CC */ swc1   $f2, 0x44($sp)
/* 04D0 */ swc1   $f2, 0x48($sp)
/* 04D4 */ swc1   $f2, 0x4C($sp)
/* 04D8 */ swc1   $f0, 0x5C($sp)
/* 04DC */ swc1   $f0, 0x64($sp)
/* 04E0 */ lw     $t9, 0x0($t8)
/* 04E4 */ addiu  $a0, $sp, 0x24
/* 04E8 */ lw     $a1, 0x1A0($sp)
/* 04EC */ lw     $t9, 0x8($t9)  # gDLL_projgfx[1]
/* 04F0 */ or     $a2, $zero, $zero
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ lw     $gp, 0x18($sp)
/* 0500 */ or     $a0, $zero, $zero
/* 0504 */ or     $a1, $zero, $zero
/* 0508 */ lw     $t0, GOT_gDLL_newclouds($gp)
/* 050C */ addiu  $a2, $zero, 0x1
/* 0510 */ lw     $t0, 0x0($t0)
/* 0514 */ lw     $t1, 0x0($t0)
/* 0518 */ lw     $t9, 0x1C($t1)  # gDLL_newclouds[6]
/* 051C */ jalr   $t9
/* 0520 */ nop
/* 0524 */ lw     $gp, 0x18($sp)
/* 0528 */ or     $v0, $zero, $zero
/* 052C */ lw     $ra, 0x1C($sp)
/* 0530 */ addiu  $sp, $sp, 0x1A0
/* 0534 */ jr     $ra
/* 0538 */ nop
/* 053C */ nop

dll_rodata
ro_0:
    .word 0x43A28000  # 325f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3EA8F5C3  # 0.33f
ro_C:
    .word 0x3EA8F5C3  # 0.33f
ro_10:
    .word 0x3F28F5C3  # 0.66f
ro_14:
    .word 0x3F28F5C3  # 0.66f
ro_18:
    .word 0x3F28F5C3  # 0.66f
    .word 0x00000000
