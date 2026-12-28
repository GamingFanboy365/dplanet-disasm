# DLL 190 (id 0x2004): projgfx04 (effect script for projgfx (DLL 15))
# text 0x4D0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx04_ctor
dll_dtor   projgfx04_dtor
dll_export projgfx04_createFallingBolt  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx04_createFallingBolt
dll_data_relocs
dll_got_end

dll_text

glabel projgfx04_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx04_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# random bent ribbon from 125 to 80 units above the object; loaded by CFLevelControl
# export 0
glabel projgfx04_createFallingBolt
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1A8
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a2, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x1A8($sp)
/* 003C */ addiu  $at, $zero, 0x2
/* 0040 */ beq    $a1, $at, .L60
/* 0044 */ lui    $at, 0x2008
/* 0048 */ ori    $at, $at, 0x41
/* 004C */ or     $t6, $a3, $at
/* 0050 */ addiu  $t7, $zero, 0x1
/* 0054 */ sw     $t6, 0x74($sp)
/* 0058 */ b      .L68
/* 005C */ sw     $t7, 0x78($sp)
.L60:
/* 0060 */ ori    $t8, $a3, 0x41
/* 0064 */ sw     $t8, 0x74($sp)
.L68:
/* 0068 */ lw     $t9, GOT_mathRnd($gp)
/* 006C */ addiu  $a0, $zero, -0x64
/* 0070 */ addiu  $a1, $zero, 0x64
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ mtc1   $v0, $f4
/* 0080 */ lui    $at, 0x42A0
/* 0084 */ mtc1   $at, $f8
/* 0088 */ cvt.s.w $f6, $f4
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ beqz   $s0, .LA0
/* 0094 */ swc1   $f6, 0xB8($sp)
/* 0098 */ b      .LA8
/* 009C */ lwc1   $f0, 0xC($s0)
.LA0:
/* 00A0 */ mtc1   $zero, $f0
/* 00A4 */ nop
.LA8:
/* 00A8 */ add.s  $f10, $f0, $f8
/* 00AC */ lw     $t9, GOT_mathRnd($gp)
/* 00B0 */ addiu  $a0, $zero, -0x64
/* 00B4 */ addiu  $a1, $zero, 0x64
/* 00B8 */ jalr   $t9
/* 00BC */ swc1   $f10, 0xD0($sp)
/* 00C0 */ mtc1   $v0, $f4
/* 00C4 */ lw     $gp, 0x18($sp)
/* 00C8 */ addiu  $a0, $zero, -0xA
/* 00CC */ cvt.s.w $f16, $f4
/* 00D0 */ lw     $t9, GOT_mathRnd($gp)
/* 00D4 */ addiu  $a1, $zero, 0xA
/* 00D8 */ jalr   $t9
/* 00DC */ swc1   $f16, 0xE8($sp)
/* 00E0 */ mtc1   $v0, $f6
/* 00E4 */ lwc1   $f10, 0xB8($sp)
/* 00E8 */ lui    $at, 0x42FA
/* 00EC */ cvt.s.w $f8, $f6
/* 00F0 */ mtc1   $at, $f4
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ add.s  $f12, $f8, $f10
/* 00FC */ beqz   $s0, .L10C
/* 0100 */ swc1   $f12, 0xAC($sp)
/* 0104 */ b      .L114
/* 0108 */ lwc1   $f0, 0x10($s0)
.L10C:
/* 010C */ mtc1   $zero, $f0
/* 0110 */ nop
.L114:
/* 0114 */ add.s  $f14, $f0, $f4
/* 0118 */ lw     $t9, GOT_mathRnd($gp)
/* 011C */ addiu  $a0, $zero, -0xA
/* 0120 */ addiu  $a1, $zero, 0xA
/* 0124 */ jalr   $t9
/* 0128 */ swc1   $f14, 0xC4($sp)
/* 012C */ mtc1   $v0, $f6
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ lwc1   $f16, 0xE8($sp)
/* 0138 */ cvt.s.w $f8, $f6
/* 013C */ lw     $t9, GOT_mathRnd($gp)
/* 0140 */ addiu  $a0, $zero, -0x28
/* 0144 */ addiu  $a1, $zero, 0x28
/* 0148 */ add.s  $f2, $f8, $f16
/* 014C */ jalr   $t9
/* 0150 */ swc1   $f2, 0xDC($sp)
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ lwc1   $f12, 0xAC($sp)
/* 015C */ lwc1   $f10, 0xB8($sp)
/* 0160 */ mtc1   $v0, $f8
/* 0164 */ lw     $at, GOT_ro($gp)
/* 0168 */ sub.s  $f4, $f10, $f12
/* 016C */ lwc1   $f14, 0xC4($sp)
/* 0170 */ lwc1   $f0, %lo(ro_0)($at)
/* 0174 */ cvt.s.w $f10, $f8
/* 0178 */ lui    $at, 0x41A0
/* 017C */ mul.s  $f6, $f4, $f0
/* 0180 */ lw     $t9, GOT_mathRnd($gp)
/* 0184 */ addiu  $a0, $zero, -0x28
/* 0188 */ addiu  $a1, $zero, 0x28
/* 018C */ add.s  $f4, $f10, $f12
/* 0190 */ lwc1   $f10, 0xD0($sp)
/* 0194 */ add.s  $f8, $f6, $f4
/* 0198 */ sub.s  $f6, $f10, $f14
/* 019C */ swc1   $f8, 0xB0($sp)
/* 01A0 */ mtc1   $at, $f8
/* 01A4 */ mul.s  $f4, $f6, $f0
/* 01A8 */ add.s  $f10, $f8, $f14
/* 01AC */ add.s  $f6, $f4, $f10
/* 01B0 */ jalr   $t9
/* 01B4 */ swc1   $f6, 0xC8($sp)
/* 01B8 */ lw     $gp, 0x18($sp)
/* 01BC */ lui    $at, 0xBF80
/* 01C0 */ mtc1   $at, $f0
/* 01C4 */ lwc1   $f2, 0xDC($sp)
/* 01C8 */ lwc1   $f16, 0xE8($sp)
/* 01CC */ lw     $at, GOT_ro($gp)
/* 01D0 */ mtc1   $v0, $f6
/* 01D4 */ sub.s  $f8, $f16, $f2
/* 01D8 */ lwc1   $f4, %lo(ro_4)($at)
/* 01DC */ lwc1   $f12, 0xAC($sp)
/* 01E0 */ lwc1   $f14, 0xC4($sp)
/* 01E4 */ mul.s  $f10, $f8, $f4
/* 01E8 */ lw     $t9, GOT_mathRnd($gp)
/* 01EC */ addiu  $a0, $zero, -0x28
/* 01F0 */ addiu  $a1, $zero, 0x28
/* 01F4 */ cvt.s.w $f8, $f6
/* 01F8 */ lwc1   $f6, 0xB0($sp)
/* 01FC */ add.s  $f4, $f8, $f2
/* 0200 */ sub.s  $f8, $f6, $f12
/* 0204 */ lwc1   $f6, 0xC8($sp)
/* 0208 */ add.s  $f18, $f10, $f4
/* 020C */ mul.s  $f10, $f8, $f0
/* 0210 */ sub.s  $f8, $f6, $f14
/* 0214 */ swc1   $f18, 0xE0($sp)
/* 0218 */ sub.s  $f6, $f18, $f2
/* 021C */ add.s  $f4, $f10, $f12
/* 0220 */ mul.s  $f10, $f8, $f0
/* 0224 */ nop
/* 0228 */ mul.s  $f8, $f6, $f0
/* 022C */ swc1   $f4, 0xA8($sp)
/* 0230 */ add.s  $f4, $f10, $f14
/* 0234 */ add.s  $f10, $f8, $f2
/* 0238 */ swc1   $f4, 0xC0($sp)
/* 023C */ jalr   $t9
/* 0240 */ swc1   $f10, 0xD8($sp)
/* 0244 */ lw     $gp, 0x18($sp)
/* 0248 */ lwc1   $f12, 0xAC($sp)
/* 024C */ lwc1   $f4, 0xB8($sp)
/* 0250 */ mtc1   $v0, $f10
/* 0254 */ lw     $at, GOT_ro($gp)
/* 0258 */ sub.s  $f6, $f4, $f12
/* 025C */ lwc1   $f14, 0xC4($sp)
/* 0260 */ lwc1   $f2, %lo(ro_8)($at)
/* 0264 */ cvt.s.w $f4, $f10
/* 0268 */ lui    $at, 0x41A0
/* 026C */ mul.s  $f8, $f6, $f2
/* 0270 */ lw     $t9, GOT_mathRnd($gp)
/* 0274 */ addiu  $a0, $zero, -0x28
/* 0278 */ addiu  $a1, $zero, 0x28
/* 027C */ add.s  $f6, $f4, $f12
/* 0280 */ lwc1   $f4, 0xD0($sp)
/* 0284 */ add.s  $f10, $f8, $f6
/* 0288 */ sub.s  $f8, $f4, $f14
/* 028C */ swc1   $f10, 0xB4($sp)
/* 0290 */ mtc1   $at, $f10
/* 0294 */ mul.s  $f6, $f8, $f2
/* 0298 */ add.s  $f4, $f10, $f14
/* 029C */ add.s  $f8, $f6, $f4
/* 02A0 */ jalr   $t9
/* 02A4 */ swc1   $f8, 0xCC($sp)
/* 02A8 */ lw     $gp, 0x18($sp)
/* 02AC */ lui    $at, 0xBF80
/* 02B0 */ mtc1   $at, $f0
/* 02B4 */ lwc1   $f2, 0xDC($sp)
/* 02B8 */ lwc1   $f16, 0xE8($sp)
/* 02BC */ lw     $at, GOT_ro($gp)
/* 02C0 */ mtc1   $v0, $f8
/* 02C4 */ sub.s  $f10, $f16, $f2
/* 02C8 */ lwc1   $f6, %lo(ro_C)($at)
/* 02CC */ lwc1   $f18, 0xB8($sp)
/* 02D0 */ lwc1   $f14, 0xD0($sp)
/* 02D4 */ mul.s  $f4, $f10, $f6
/* 02D8 */ lw     $v1, 0x1A8($sp)
/* 02DC */ lui    $at, 0x3F80
/* 02E0 */ sb     $zero, 0x8E($sp)
/* 02E4 */ sw     $zero, 0x2C($sp)
/* 02E8 */ addiu  $t9, $zero, 0x6
/* 02EC */ cvt.s.w $f10, $f8
/* 02F0 */ lwc1   $f8, 0xB4($sp)
/* 02F4 */ addiu  $t0, $zero, 0x1
/* 02F8 */ addiu  $t1, $zero, 0x2
/* 02FC */ addiu  $t2, $zero, -0x1
/* 0300 */ addiu  $t3, $zero, 0x6
/* 0304 */ add.s  $f6, $f10, $f2
/* 0308 */ mtc1   $zero, $f2
/* 030C */ addiu  $t4, $sp, 0xA8
/* 0310 */ sub.s  $f10, $f8, $f18
/* 0314 */ lwc1   $f8, 0xCC($sp)
/* 0318 */ addiu  $t5, $zero, 0x3
/* 031C */ add.s  $f12, $f4, $f6
/* 0320 */ mul.s  $f4, $f10, $f0
/* 0324 */ addiu  $t6, $zero, 0x1
/* 0328 */ sub.s  $f10, $f8, $f14
/* 032C */ swc1   $f12, 0xE4($sp)
/* 0330 */ addiu  $t7, $zero, 0xFF
/* 0334 */ sub.s  $f8, $f12, $f16
/* 0338 */ addiu  $t8, $zero, 0x4
/* 033C */ addiu  $a0, $zero, 0x2
/* 0340 */ add.s  $f6, $f4, $f18
/* 0344 */ mul.s  $f4, $f10, $f0
/* 0348 */ addiu  $a1, $zero, 0x4
/* 034C */ mul.s  $f10, $f8, $f0
/* 0350 */ swc1   $f6, 0xBC($sp)
/* 0354 */ mtc1   $at, $f0
/* 0358 */ lui    $at, 0x4000
/* 035C */ add.s  $f6, $f4, $f14
/* 0360 */ add.s  $f4, $f10, $f16
/* 0364 */ swc1   $f6, 0xD4($sp)
/* 0368 */ beqz   $v1, .L38C
/* 036C */ swc1   $f4, 0xEC($sp)
/* 0370 */ lwc1   $f6, 0x18($v1)
/* 0374 */ swc1   $f6, 0x3C($sp)
/* 0378 */ lwc1   $f8, 0x1C($v1)
/* 037C */ swc1   $f8, 0x40($sp)
/* 0380 */ lwc1   $f10, 0x20($v1)
/* 0384 */ b      .L3A4
/* 0388 */ swc1   $f10, 0x44($sp)
.L38C:
/* 038C */ lwc1   $f4, 0xC($s0)
/* 0390 */ swc1   $f4, 0x3C($sp)
/* 0394 */ lwc1   $f6, 0x10($s0)
/* 0398 */ swc1   $f6, 0x40($sp)
/* 039C */ lwc1   $f8, 0x14($s0)
/* 03A0 */ swc1   $f8, 0x44($sp)
.L3A4:
/* 03A4 */ sb     $t9, 0x92($sp)
/* 03A8 */ addiu  $t9, $zero, 0xFF
/* 03AC */ sb     $t9, 0x9C($sp)
/* 03B0 */ addiu  $t9, $zero, 0x5
/* 03B4 */ sb     $t9, 0x9A($sp)
/* 03B8 */ lw     $t9, GOT_mathRnd($gp)
/* 03BC */ mtc1   $at, $f10
/* 03C0 */ sb     $t0, 0x8F($sp)
/* 03C4 */ sw     $t1, 0x70($sp)
/* 03C8 */ sb     $t2, 0x94($sp)
/* 03CC */ sb     $t3, 0x96($sp)
/* 03D0 */ sw     $t4, 0x48($sp)
/* 03D4 */ sb     $t5, 0x97($sp)
/* 03D8 */ sw     $t6, 0x7C($sp)
/* 03DC */ sb     $t7, 0x90($sp)
/* 03E0 */ sb     $t8, 0x91($sp)
/* 03E4 */ addiu  $t0, $zero, 0xFF
/* 03E8 */ addiu  $t1, $zero, 0xFF
/* 03EC */ addiu  $t2, $zero, 0xFF
/* 03F0 */ addiu  $t3, $zero, 0xFF
/* 03F4 */ addiu  $t4, $zero, 0xFF
/* 03F8 */ addiu  $t5, $zero, 0xFF
/* 03FC */ addiu  $t6, $zero, 0xFF
/* 0400 */ addiu  $t7, $zero, 0x39
/* 0404 */ addiu  $t8, $zero, 0x1
/* 0408 */ swc1   $f0, 0x38($sp)
/* 040C */ sh     $zero, 0x34($sp)
/* 0410 */ sh     $zero, 0x32($sp)
/* 0414 */ sh     $zero, 0x30($sp)
/* 0418 */ swc1   $f2, 0x4C($sp)
/* 041C */ swc1   $f2, 0x50($sp)
/* 0420 */ swc1   $f2, 0x54($sp)
/* 0424 */ swc1   $f0, 0x64($sp)
/* 0428 */ sb     $zero, 0x93($sp)
/* 042C */ sb     $zero, 0x95($sp)
/* 0430 */ sh     $zero, 0x80($sp)
/* 0434 */ sh     $zero, 0x82($sp)
/* 0438 */ sh     $zero, 0x84($sp)
/* 043C */ sb     $t0, 0x9D($sp)
/* 0440 */ sb     $t1, 0x9E($sp)
/* 0444 */ sb     $t2, 0x9F($sp)
/* 0448 */ sb     $t3, 0xA0($sp)
/* 044C */ sb     $t4, 0xA1($sp)
/* 0450 */ sb     $t5, 0xA2($sp)
/* 0454 */ sb     $t6, 0xA3($sp)
/* 0458 */ sh     $zero, 0x86($sp)
/* 045C */ sh     $zero, 0x88($sp)
/* 0460 */ sb     $t7, 0x98($sp)
/* 0464 */ sb     $t8, 0x99($sp)
/* 0468 */ jalr   $t9
/* 046C */ swc1   $f10, 0x6C($sp)
/* 0470 */ lw     $gp, 0x18($sp)
/* 0474 */ addiu  $t0, $zero, 0x2E
/* 0478 */ addiu  $t1, $zero, 0x78
/* 047C */ lw     $t2, GOT_gDLL_projgfx($gp)
/* 0480 */ sb     $v0, 0x9B($sp)
/* 0484 */ sh     $t0, 0x8A($sp)
/* 0488 */ lw     $t2, 0x0($t2)
/* 048C */ sh     $t1, 0x8C($sp)
/* 0490 */ addiu  $a0, $sp, 0x2C
/* 0494 */ lw     $t3, 0x0($t2)
/* 0498 */ lw     $a1, 0x1A8($sp)
/* 049C */ or     $a2, $zero, $zero
/* 04A0 */ lw     $t9, 0x8($t3)  # gDLL_projgfx[1]
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ lw     $gp, 0x18($sp)
/* 04B0 */ or     $v0, $zero, $zero
/* 04B4 */ lw     $ra, 0x1C($sp)
/* 04B8 */ lw     $s0, 0x14($sp)
/* 04BC */ addiu  $sp, $sp, 0x1A8
/* 04C0 */ jr     $ra
/* 04C4 */ nop
/* 04C8 */ nop
/* 04CC */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f
