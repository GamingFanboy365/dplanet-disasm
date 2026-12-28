# DLL 200 (id 0x200E): projgfx14 (effect script for projgfx (DLL 15))
# text 0x4B0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx14_ctor
dll_dtor   projgfx14_dtor
dll_export projgfx14_createArcBetween  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx14_createArcBetween
dll_data_relocs
dll_got_end

dll_text

glabel projgfx14_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx14_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon between the two points in arg6 with 2 units of random bend
# export 0
glabel projgfx14_createArcBetween
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1B0
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ sw     $a1, 0x1B4($sp)
/* 0030 */ lw     $a1, 0x1C8($sp)
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x24($sp)
/* 003C */ sw     $gp, 0x20($sp)
/* 0040 */ sdc1   $f20, 0x10($sp)
/* 0044 */ sw     $a2, 0x1B8($sp)
/* 0048 */ beqz   $a1, .L54
/* 004C */ or     $v0, $zero, $zero
/* 0050 */ or     $v0, $a1, $zero
.L54:
/* 0054 */ bnez   $v0, .L64
/* 0058 */ ori    $t6, $a3, 0x42
/* 005C */ b      .L49C
/* 0060 */ addiu  $v0, $zero, -0x1
.L64:
/* 0064 */ sw     $t6, 0x78($sp)
/* 0068 */ sw     $zero, 0x7C($sp)
/* 006C */ lwc1   $f4, 0x0($v0)
/* 0070 */ lw     $t9, GOT_mathRnd($gp)
/* 0074 */ addiu  $a0, $zero, -0x2
/* 0078 */ swc1   $f4, 0xC0($sp)
/* 007C */ lwc1   $f6, 0x4($v0)
/* 0080 */ addiu  $a1, $zero, 0x2
/* 0084 */ swc1   $f6, 0xD8($sp)
/* 0088 */ lwc1   $f8, 0x8($v0)
/* 008C */ swc1   $f8, 0xF0($sp)
/* 0090 */ lwc1   $f10, 0xC($v0)
/* 0094 */ swc1   $f10, 0xB4($sp)
/* 0098 */ lwc1   $f16, 0x10($v0)
/* 009C */ swc1   $f16, 0xCC($sp)
/* 00A0 */ lwc1   $f18, 0x14($v0)
/* 00A4 */ jalr   $t9
/* 00A8 */ swc1   $f18, 0xE4($sp)
/* 00AC */ lw     $gp, 0x20($sp)
/* 00B0 */ lwc1   $f0, 0xB4($sp)
/* 00B4 */ lwc1   $f2, 0xC0($sp)
/* 00B8 */ mtc1   $v0, $f8
/* 00BC */ lw     $at, GOT_ro($gp)
/* 00C0 */ sub.s  $f4, $f2, $f0
/* 00C4 */ lw     $t9, GOT_mathRnd($gp)
/* 00C8 */ lwc1   $f20, %lo(ro_0)($at)
/* 00CC */ cvt.s.w $f10, $f8
/* 00D0 */ addiu  $a0, $zero, -0x2
/* 00D4 */ mul.s  $f6, $f4, $f20
/* 00D8 */ addiu  $a1, $zero, 0x2
/* 00DC */ add.s  $f16, $f10, $f0
/* 00E0 */ add.s  $f18, $f6, $f16
/* 00E4 */ jalr   $t9
/* 00E8 */ swc1   $f18, 0xB8($sp)
/* 00EC */ lwc1   $f0, 0xD8($sp)
/* 00F0 */ lwc1   $f2, 0xCC($sp)
/* 00F4 */ mtc1   $v0, $f10
/* 00F8 */ lw     $gp, 0x20($sp)
/* 00FC */ sub.s  $f4, $f0, $f2
/* 0100 */ addiu  $a0, $zero, -0x2
/* 0104 */ lw     $t9, GOT_mathRnd($gp)
/* 0108 */ cvt.s.w $f6, $f10
/* 010C */ mul.s  $f8, $f4, $f20
/* 0110 */ addiu  $a1, $zero, 0x2
/* 0114 */ add.s  $f16, $f6, $f2
/* 0118 */ add.s  $f18, $f8, $f16
/* 011C */ jalr   $t9
/* 0120 */ swc1   $f18, 0xD0($sp)
/* 0124 */ lwc1   $f0, 0xE4($sp)
/* 0128 */ lwc1   $f2, 0xF0($sp)
/* 012C */ mtc1   $v0, $f6
/* 0130 */ lw     $gp, 0x20($sp)
/* 0134 */ sub.s  $f4, $f2, $f0
/* 0138 */ addiu  $a0, $zero, -0x2
/* 013C */ lw     $t9, GOT_mathRnd($gp)
/* 0140 */ cvt.s.w $f8, $f6
/* 0144 */ mul.s  $f10, $f4, $f20
/* 0148 */ addiu  $a1, $zero, 0x2
/* 014C */ add.s  $f16, $f8, $f0
/* 0150 */ add.s  $f18, $f10, $f16
/* 0154 */ jalr   $t9
/* 0158 */ swc1   $f18, 0xE8($sp)
/* 015C */ lwc1   $f0, 0xB4($sp)
/* 0160 */ lwc1   $f4, 0xB8($sp)
/* 0164 */ lui    $at, 0xBF80
/* 0168 */ mtc1   $at, $f20
/* 016C */ sub.s  $f6, $f4, $f0
/* 0170 */ mtc1   $v0, $f10
/* 0174 */ lwc1   $f2, 0xCC($sp)
/* 0178 */ lw     $gp, 0x20($sp)
/* 017C */ mul.s  $f8, $f6, $f20
/* 0180 */ lwc1   $f6, 0xD0($sp)
/* 0184 */ lw     $t9, GOT_mathRnd($gp)
/* 0188 */ addiu  $a0, $zero, -0x2
/* 018C */ addiu  $a1, $zero, 0x2
/* 0190 */ cvt.s.w $f16, $f10
/* 0194 */ sub.s  $f10, $f6, $f2
/* 0198 */ add.s  $f18, $f16, $f0
/* 019C */ mul.s  $f16, $f10, $f20
/* 01A0 */ add.s  $f4, $f8, $f18
/* 01A4 */ add.s  $f8, $f16, $f2
/* 01A8 */ swc1   $f4, 0xB0($sp)
/* 01AC */ jalr   $t9
/* 01B0 */ swc1   $f8, 0xC8($sp)
/* 01B4 */ lwc1   $f0, 0xE4($sp)
/* 01B8 */ lwc1   $f18, 0xE8($sp)
/* 01BC */ mtc1   $v0, $f10
/* 01C0 */ lw     $gp, 0x20($sp)
/* 01C4 */ sub.s  $f4, $f18, $f0
/* 01C8 */ addiu  $a0, $zero, -0x2
/* 01CC */ lw     $t9, GOT_mathRnd($gp)
/* 01D0 */ cvt.s.w $f16, $f10
/* 01D4 */ mul.s  $f6, $f4, $f20
/* 01D8 */ addiu  $a1, $zero, 0x2
/* 01DC */ add.s  $f8, $f16, $f0
/* 01E0 */ add.s  $f18, $f6, $f8
/* 01E4 */ jalr   $t9
/* 01E8 */ swc1   $f18, 0xE0($sp)
/* 01EC */ lw     $gp, 0x20($sp)
/* 01F0 */ lwc1   $f0, 0xB4($sp)
/* 01F4 */ lwc1   $f2, 0xC0($sp)
/* 01F8 */ mtc1   $v0, $f6
/* 01FC */ lw     $at, GOT_ro($gp)
/* 0200 */ sub.s  $f4, $f2, $f0
/* 0204 */ lw     $t9, GOT_mathRnd($gp)
/* 0208 */ lwc1   $f10, %lo(ro_4)($at)
/* 020C */ cvt.s.w $f8, $f6
/* 0210 */ addiu  $a0, $zero, -0x2
/* 0214 */ mul.s  $f16, $f4, $f10
/* 0218 */ addiu  $a1, $zero, 0x2
/* 021C */ add.s  $f18, $f8, $f0
/* 0220 */ add.s  $f4, $f16, $f18
/* 0224 */ jalr   $t9
/* 0228 */ swc1   $f4, 0xBC($sp)
/* 022C */ lw     $gp, 0x20($sp)
/* 0230 */ lwc1   $f0, 0xD8($sp)
/* 0234 */ lwc1   $f2, 0xCC($sp)
/* 0238 */ mtc1   $v0, $f16
/* 023C */ lw     $at, GOT_ro($gp)
/* 0240 */ sub.s  $f10, $f0, $f2
/* 0244 */ lw     $t9, GOT_mathRnd($gp)
/* 0248 */ lwc1   $f6, %lo(ro_8)($at)
/* 024C */ cvt.s.w $f18, $f16
/* 0250 */ addiu  $a0, $zero, -0x2
/* 0254 */ mul.s  $f8, $f10, $f6
/* 0258 */ addiu  $a1, $zero, 0x2
/* 025C */ add.s  $f4, $f18, $f2
/* 0260 */ add.s  $f10, $f8, $f4
/* 0264 */ jalr   $t9
/* 0268 */ swc1   $f10, 0xD4($sp)
/* 026C */ lw     $gp, 0x20($sp)
/* 0270 */ lwc1   $f0, 0xE4($sp)
/* 0274 */ lwc1   $f2, 0xF0($sp)
/* 0278 */ mtc1   $v0, $f8
/* 027C */ lw     $at, GOT_ro($gp)
/* 0280 */ sub.s  $f6, $f2, $f0
/* 0284 */ lw     $t9, GOT_mathRnd($gp)
/* 0288 */ lwc1   $f16, %lo(ro_C)($at)
/* 028C */ cvt.s.w $f4, $f8
/* 0290 */ addiu  $a0, $zero, -0x2
/* 0294 */ mul.s  $f18, $f6, $f16
/* 0298 */ addiu  $a1, $zero, 0x2
/* 029C */ add.s  $f10, $f4, $f0
/* 02A0 */ add.s  $f6, $f18, $f10
/* 02A4 */ jalr   $t9
/* 02A8 */ swc1   $f6, 0xEC($sp)
/* 02AC */ lwc1   $f2, 0xC0($sp)
/* 02B0 */ lwc1   $f16, 0xBC($sp)
/* 02B4 */ mtc1   $v0, $f18
/* 02B8 */ lwc1   $f0, 0xD8($sp)
/* 02BC */ sub.s  $f8, $f16, $f2
/* 02C0 */ lw     $gp, 0x20($sp)
/* 02C4 */ addiu  $a0, $zero, -0x2
/* 02C8 */ cvt.s.w $f10, $f18
/* 02CC */ mul.s  $f4, $f8, $f20
/* 02D0 */ lwc1   $f8, 0xD4($sp)
/* 02D4 */ lw     $t9, GOT_mathRnd($gp)
/* 02D8 */ addiu  $a1, $zero, 0x2
/* 02DC */ sub.s  $f18, $f8, $f0
/* 02E0 */ add.s  $f6, $f10, $f2
/* 02E4 */ mul.s  $f10, $f18, $f20
/* 02E8 */ add.s  $f16, $f4, $f6
/* 02EC */ add.s  $f4, $f10, $f0
/* 02F0 */ swc1   $f16, 0xC4($sp)
/* 02F4 */ jalr   $t9
/* 02F8 */ swc1   $f4, 0xDC($sp)
/* 02FC */ lwc1   $f2, 0xF0($sp)
/* 0300 */ lwc1   $f6, 0xEC($sp)
/* 0304 */ mtc1   $v0, $f18
/* 0308 */ lui    $at, 0x3F80
/* 030C */ sub.s  $f16, $f6, $f2
/* 0310 */ mtc1   $zero, $f0
/* 0314 */ lw     $gp, 0x20($sp)
/* 0318 */ cvt.s.w $f10, $f18
/* 031C */ mul.s  $f8, $f16, $f20
/* 0320 */ sb     $zero, 0x92($sp)
/* 0324 */ sw     $zero, 0x30($sp)
/* 0328 */ addiu  $t7, $zero, 0x6
/* 032C */ addiu  $t8, $zero, 0x1
/* 0330 */ add.s  $f4, $f10, $f2
/* 0334 */ mtc1   $at, $f2
/* 0338 */ addiu  $t9, $zero, 0x2
/* 033C */ addiu  $t0, $zero, 0x10
/* 0340 */ add.s  $f6, $f8, $f4
/* 0344 */ addiu  $t1, $zero, -0x1
/* 0348 */ addiu  $t2, $zero, 0x6
/* 034C */ beqz   $s0, .L370
/* 0350 */ swc1   $f6, 0xF4($sp)
/* 0354 */ lwc1   $f16, 0x18($s0)
/* 0358 */ swc1   $f16, 0x40($sp)
/* 035C */ lwc1   $f18, 0x1C($s0)
/* 0360 */ swc1   $f18, 0x44($sp)
/* 0364 */ lwc1   $f10, 0x20($s0)
/* 0368 */ b      .L38C
/* 036C */ swc1   $f10, 0x48($sp)
.L370:
/* 0370 */ lw     $v0, 0x1B8($sp)
/* 0374 */ lwc1   $f8, 0xC($v0)
/* 0378 */ swc1   $f8, 0x40($sp)
/* 037C */ lwc1   $f4, 0x10($v0)
/* 0380 */ swc1   $f4, 0x44($sp)
/* 0384 */ lwc1   $f6, 0x14($v0)
/* 0388 */ swc1   $f6, 0x48($sp)
.L38C:
/* 038C */ sb     $t8, 0x93($sp)
/* 0390 */ addiu  $t8, $zero, 0xFF
/* 0394 */ lw     $at, GOT_ro($gp)
/* 0398 */ sb     $t8, 0xA0($sp)
/* 039C */ lw     $t8, GOT_gDLL_projgfx($gp)
/* 03A0 */ sb     $t7, 0x96($sp)
/* 03A4 */ lwc1   $f16, %lo(ro_10)($at)
/* 03A8 */ addiu  $t3, $sp, 0xB0
/* 03AC */ addiu  $t4, $zero, 0x1
/* 03B0 */ addiu  $t5, $zero, 0x1
/* 03B4 */ addiu  $t6, $zero, 0xFF
/* 03B8 */ addiu  $t7, $zero, 0x8
/* 03BC */ lw     $t8, 0x0($t8)
/* 03C0 */ sw     $t9, 0x74($sp)
/* 03C4 */ sb     $t0, 0x97($sp)
/* 03C8 */ sb     $t1, 0x98($sp)
/* 03CC */ sb     $t2, 0x9A($sp)
/* 03D0 */ sw     $t3, 0x4C($sp)
/* 03D4 */ sb     $t4, 0x9B($sp)
/* 03D8 */ sw     $t5, 0x80($sp)
/* 03DC */ sb     $t6, 0x94($sp)
/* 03E0 */ sb     $t7, 0x95($sp)
/* 03E4 */ addiu  $t9, $zero, 0xFF
/* 03E8 */ addiu  $t0, $zero, 0xFF
/* 03EC */ addiu  $t1, $zero, 0xFF
/* 03F0 */ addiu  $t2, $zero, 0xFF
/* 03F4 */ addiu  $t3, $zero, 0xFF
/* 03F8 */ addiu  $t4, $zero, 0xFF
/* 03FC */ addiu  $t5, $zero, 0xFF
/* 0400 */ addiu  $t6, $zero, -0x1
/* 0404 */ addiu  $t7, $zero, 0x2E
/* 0408 */ swc1   $f2, 0x3C($sp)
/* 040C */ sh     $zero, 0x38($sp)
/* 0410 */ sh     $zero, 0x36($sp)
/* 0414 */ sh     $zero, 0x34($sp)
/* 0418 */ swc1   $f0, 0x50($sp)
/* 041C */ swc1   $f0, 0x54($sp)
/* 0420 */ swc1   $f0, 0x58($sp)
/* 0424 */ swc1   $f2, 0x68($sp)
/* 0428 */ sb     $zero, 0x99($sp)
/* 042C */ sh     $zero, 0x84($sp)
/* 0430 */ sh     $zero, 0x86($sp)
/* 0434 */ sh     $zero, 0x88($sp)
/* 0438 */ sb     $t9, 0xA1($sp)
/* 043C */ sb     $t0, 0xA2($sp)
/* 0440 */ sb     $t1, 0xA3($sp)
/* 0444 */ sb     $t2, 0xA4($sp)
/* 0448 */ sb     $t3, 0xA5($sp)
/* 044C */ sb     $t4, 0xA6($sp)
/* 0450 */ sb     $t5, 0xA7($sp)
/* 0454 */ sh     $t6, 0x8A($sp)
/* 0458 */ sh     $zero, 0x8C($sp)
/* 045C */ sb     $zero, 0x9C($sp)
/* 0460 */ sb     $zero, 0x9D($sp)
/* 0464 */ sb     $zero, 0x9E($sp)
/* 0468 */ sb     $zero, 0x9F($sp)
/* 046C */ sh     $t7, 0x8E($sp)
/* 0470 */ sh     $zero, 0x90($sp)
/* 0474 */ swc1   $f16, 0x70($sp)
/* 0478 */ lw     $t9, 0x0($t8)
/* 047C */ addiu  $a0, $sp, 0x30
/* 0480 */ or     $a1, $s0, $zero
/* 0484 */ lw     $t9, 0x8($t9)  # gDLL_projgfx[1]
/* 0488 */ or     $a2, $zero, $zero
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $gp, 0x20($sp)
/* 0498 */ or     $v0, $zero, $zero
.L49C:
/* 049C */ lw     $ra, 0x24($sp)
/* 04A0 */ ldc1   $f20, 0x10($sp)
/* 04A4 */ lw     $s0, 0x1C($sp)
/* 04A8 */ jr     $ra
/* 04AC */ addiu  $sp, $sp, 0x1B0

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3F28F5C3  # 0.66f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .word 0x4039999A  # 2.9f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
