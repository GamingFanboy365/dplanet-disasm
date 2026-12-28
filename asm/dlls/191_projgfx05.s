# DLL 191 (id 0x2005): projgfx05 (effect script for projgfx (DLL 15))
# text 0x450, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx05_ctor
dll_dtor   projgfx05_dtor
dll_export projgfx05_createSmallArc  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx05_createSmallArc
dll_data_relocs
dll_got_end

dll_text

glabel projgfx05_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx05_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon 10 units high with random bends at the point arg2
# export 0
glabel projgfx05_createSmallArc
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1A8
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sdc1   $f20, 0x18($sp)
/* 0034 */ sw     $a0, 0x1A8($sp)
/* 0038 */ sw     $a1, 0x1AC($sp)
/* 003C */ sw     $a2, 0x1B0($sp)
/* 0040 */ lw     $t6, 0x1B0($sp)
/* 0044 */ lui    $at, 0x2
/* 0048 */ ori    $at, $at, 0x1
/* 004C */ bnez   $t6, .L5C
/* 0050 */ or     $t7, $a3, $at
/* 0054 */ b      .L434
/* 0058 */ or     $v0, $zero, $zero
.L5C:
/* 005C */ mtc1   $zero, $f20
/* 0060 */ lw     $t9, GOT_mathRnd($gp)
/* 0064 */ addiu  $t8, $zero, 0x1
/* 0068 */ sw     $t7, 0x74($sp)
/* 006C */ sw     $t8, 0x78($sp)
/* 0070 */ addiu  $a0, $zero, -0x14
/* 0074 */ addiu  $a1, $zero, 0x14
/* 0078 */ swc1   $f20, 0xAC($sp)
/* 007C */ swc1   $f20, 0xC4($sp)
/* 0080 */ jalr   $t9
/* 0084 */ swc1   $f20, 0xDC($sp)
/* 0088 */ mtc1   $v0, $f4
/* 008C */ lw     $gp, 0x20($sp)
/* 0090 */ lwc1   $f2, 0xAC($sp)
/* 0094 */ cvt.s.w $f6, $f4
/* 0098 */ lw     $t9, GOT_mathRnd($gp)
/* 009C */ lui    $at, 0x4120
/* 00A0 */ mtc1   $at, $f10
/* 00A4 */ addiu  $a0, $zero, -0x14
/* 00A8 */ addiu  $a1, $zero, 0x14
/* 00AC */ add.s  $f8, $f6, $f2
/* 00B0 */ swc1   $f10, 0xD0($sp)
/* 00B4 */ jalr   $t9
/* 00B8 */ swc1   $f8, 0xB8($sp)
/* 00BC */ mtc1   $v0, $f18
/* 00C0 */ lw     $gp, 0x20($sp)
/* 00C4 */ lwc1   $f14, 0xDC($sp)
/* 00C8 */ cvt.s.w $f4, $f18
/* 00CC */ lw     $t9, GOT_mathRnd($gp)
/* 00D0 */ addiu  $a0, $zero, -0xA
/* 00D4 */ addiu  $a1, $zero, 0xA
/* 00D8 */ add.s  $f6, $f4, $f14
/* 00DC */ jalr   $t9
/* 00E0 */ swc1   $f6, 0xE8($sp)
/* 00E4 */ lw     $gp, 0x20($sp)
/* 00E8 */ lwc1   $f2, 0xAC($sp)
/* 00EC */ lwc1   $f8, 0xB8($sp)
/* 00F0 */ mtc1   $v0, $f6
/* 00F4 */ lw     $at, GOT_ro($gp)
/* 00F8 */ sub.s  $f10, $f8, $f2
/* 00FC */ lw     $t9, GOT_mathRnd($gp)
/* 0100 */ lwc1   $f18, %lo(ro_0)($at)
/* 0104 */ cvt.s.w $f8, $f6
/* 0108 */ or     $a0, $zero, $zero
/* 010C */ mul.s  $f4, $f10, $f18
/* 0110 */ addiu  $a1, $zero, 0xF
/* 0114 */ add.s  $f10, $f8, $f2
/* 0118 */ add.s  $f18, $f4, $f10
/* 011C */ jalr   $t9
/* 0120 */ swc1   $f18, 0xB0($sp)
/* 0124 */ lw     $gp, 0x20($sp)
/* 0128 */ lwc1   $f12, 0xC4($sp)
/* 012C */ lwc1   $f6, 0xD0($sp)
/* 0130 */ mtc1   $v0, $f18
/* 0134 */ lw     $at, GOT_ro($gp)
/* 0138 */ sub.s  $f8, $f6, $f12
/* 013C */ lw     $t9, GOT_mathRnd($gp)
/* 0140 */ lwc1   $f4, %lo(ro_4)($at)
/* 0144 */ cvt.s.w $f6, $f18
/* 0148 */ addiu  $a0, $zero, -0xA
/* 014C */ mul.s  $f10, $f8, $f4
/* 0150 */ addiu  $a1, $zero, 0xA
/* 0154 */ add.s  $f8, $f6, $f12
/* 0158 */ add.s  $f4, $f10, $f8
/* 015C */ jalr   $t9
/* 0160 */ swc1   $f4, 0xC8($sp)
/* 0164 */ lw     $gp, 0x20($sp)
/* 0168 */ lui    $at, 0xBF80
/* 016C */ mtc1   $at, $f0
/* 0170 */ lwc1   $f14, 0xDC($sp)
/* 0174 */ lwc1   $f18, 0xE8($sp)
/* 0178 */ lw     $at, GOT_ro($gp)
/* 017C */ mtc1   $v0, $f4
/* 0180 */ sub.s  $f6, $f18, $f14
/* 0184 */ lwc1   $f10, %lo(ro_8)($at)
/* 0188 */ lwc1   $f2, 0xAC($sp)
/* 018C */ cvt.s.w $f18, $f4
/* 0190 */ mul.s  $f8, $f6, $f10
/* 0194 */ lwc1   $f10, 0xB0($sp)
/* 0198 */ lwc1   $f12, 0xC4($sp)
/* 019C */ lw     $t9, GOT_mathRnd($gp)
/* 01A0 */ addiu  $a0, $zero, -0xA
/* 01A4 */ sub.s  $f4, $f10, $f2
/* 01A8 */ addiu  $a1, $zero, 0xA
/* 01AC */ add.s  $f6, $f18, $f14
/* 01B0 */ mul.s  $f18, $f4, $f0
/* 01B4 */ add.s  $f16, $f8, $f6
/* 01B8 */ lwc1   $f6, 0xC8($sp)
/* 01BC */ add.s  $f8, $f18, $f2
/* 01C0 */ swc1   $f16, 0xE0($sp)
/* 01C4 */ sub.s  $f10, $f6, $f12
/* 01C8 */ swc1   $f8, 0xA8($sp)
/* 01CC */ sub.s  $f8, $f16, $f14
/* 01D0 */ mul.s  $f4, $f10, $f0
/* 01D4 */ nop
/* 01D8 */ mul.s  $f6, $f8, $f0
/* 01DC */ add.s  $f18, $f4, $f12
/* 01E0 */ add.s  $f10, $f6, $f14
/* 01E4 */ swc1   $f18, 0xC0($sp)
/* 01E8 */ jalr   $t9
/* 01EC */ swc1   $f10, 0xD8($sp)
/* 01F0 */ lw     $gp, 0x20($sp)
/* 01F4 */ lwc1   $f2, 0xAC($sp)
/* 01F8 */ lwc1   $f4, 0xB8($sp)
/* 01FC */ mtc1   $v0, $f10
/* 0200 */ lw     $at, GOT_ro($gp)
/* 0204 */ sub.s  $f18, $f4, $f2
/* 0208 */ lw     $t9, GOT_mathRnd($gp)
/* 020C */ lwc1   $f8, %lo(ro_C)($at)
/* 0210 */ cvt.s.w $f4, $f10
/* 0214 */ or     $a0, $zero, $zero
/* 0218 */ mul.s  $f6, $f18, $f8
/* 021C */ addiu  $a1, $zero, 0xA
/* 0220 */ add.s  $f18, $f4, $f2
/* 0224 */ add.s  $f8, $f6, $f18
/* 0228 */ jalr   $t9
/* 022C */ swc1   $f8, 0xB4($sp)
/* 0230 */ lw     $gp, 0x20($sp)
/* 0234 */ lwc1   $f12, 0xC4($sp)
/* 0238 */ lwc1   $f10, 0xD0($sp)
/* 023C */ mtc1   $v0, $f8
/* 0240 */ lw     $at, GOT_ro($gp)
/* 0244 */ sub.s  $f4, $f10, $f12
/* 0248 */ lw     $t9, GOT_mathRnd($gp)
/* 024C */ lwc1   $f6, %lo(ro_10)($at)
/* 0250 */ cvt.s.w $f10, $f8
/* 0254 */ addiu  $a0, $zero, -0xA
/* 0258 */ mul.s  $f18, $f4, $f6
/* 025C */ addiu  $a1, $zero, 0xA
/* 0260 */ add.s  $f4, $f10, $f12
/* 0264 */ add.s  $f6, $f18, $f4
/* 0268 */ jalr   $t9
/* 026C */ swc1   $f6, 0xCC($sp)
/* 0270 */ lui    $at, 0xBF80
/* 0274 */ mtc1   $at, $f0
/* 0278 */ lw     $gp, 0x20($sp)
/* 027C */ lui    $at, 0x3F80
/* 0280 */ mtc1   $at, $f2
/* 0284 */ lwc1   $f8, 0xE8($sp)
/* 0288 */ lwc1   $f10, 0xDC($sp)
/* 028C */ lw     $at, GOT_ro($gp)
/* 0290 */ lw     $v1, 0x1B0($sp)
/* 0294 */ sub.s  $f18, $f8, $f10
/* 0298 */ lwc1   $f4, %lo(ro_14)($at)
/* 029C */ sb     $zero, 0x8E($sp)
/* 02A0 */ sw     $zero, 0x2C($sp)
/* 02A4 */ mul.s  $f6, $f18, $f4
/* 02A8 */ mtc1   $v0, $f18
/* 02AC */ addiu  $t8, $zero, 0x8
/* 02B0 */ lui    $at, 0x4000
/* 02B4 */ addiu  $t9, $zero, 0x6
/* 02B8 */ addiu  $t0, $zero, 0x1
/* 02BC */ cvt.s.w $f4, $f18
/* 02C0 */ addiu  $t1, $zero, 0x1
/* 02C4 */ addiu  $t2, $zero, -0x1
/* 02C8 */ addiu  $t3, $zero, 0x6
/* 02CC */ addiu  $t4, $sp, 0xA8
/* 02D0 */ addiu  $t5, $zero, 0x1
/* 02D4 */ add.s  $f18, $f4, $f10
/* 02D8 */ lwc1   $f10, 0xB4($sp)
/* 02DC */ addiu  $t6, $zero, 0x1
/* 02E0 */ addiu  $t7, $zero, 0xFF
/* 02E4 */ add.s  $f4, $f6, $f18
/* 02E8 */ lwc1   $f6, 0xB8($sp)
/* 02EC */ addiu  $a0, $sp, 0x2C
/* 02F0 */ lw     $a1, 0x1A8($sp)
/* 02F4 */ sub.s  $f18, $f10, $f6
/* 02F8 */ swc1   $f4, 0xE4($sp)
/* 02FC */ or     $a2, $zero, $zero
/* 0300 */ mul.s  $f10, $f18, $f0
/* 0304 */ add.s  $f18, $f10, $f6
/* 0308 */ lwc1   $f6, 0xD0($sp)
/* 030C */ lwc1   $f10, 0xCC($sp)
/* 0310 */ swc1   $f18, 0xBC($sp)
/* 0314 */ sub.s  $f18, $f10, $f6
/* 0318 */ mul.s  $f10, $f18, $f0
/* 031C */ add.s  $f18, $f10, $f6
/* 0320 */ sub.s  $f10, $f4, $f8
/* 0324 */ swc1   $f18, 0xD4($sp)
/* 0328 */ mul.s  $f6, $f10, $f0
/* 032C */ add.s  $f18, $f6, $f8
/* 0330 */ mtc1   $at, $f8
/* 0334 */ swc1   $f18, 0xEC($sp)
/* 0338 */ lwc1   $f4, 0xC($v1)
/* 033C */ swc1   $f4, 0x3C($sp)
/* 0340 */ lwc1   $f10, 0x10($v1)
/* 0344 */ swc1   $f10, 0x40($sp)
/* 0348 */ lwc1   $f6, 0x14($v1)
/* 034C */ sb     $t8, 0x91($sp)
/* 0350 */ lw     $t8, GOT_gDLL_projgfx($gp)
/* 0354 */ sb     $t9, 0x92($sp)
/* 0358 */ sb     $t0, 0x8F($sp)
/* 035C */ lw     $t8, 0x0($t8)
/* 0360 */ sw     $t1, 0x70($sp)
/* 0364 */ sb     $t2, 0x94($sp)
/* 0368 */ sb     $t3, 0x96($sp)
/* 036C */ sw     $t4, 0x48($sp)
/* 0370 */ sb     $t5, 0x97($sp)
/* 0374 */ sw     $t6, 0x7C($sp)
/* 0378 */ sb     $t7, 0x90($sp)
/* 037C */ addiu  $t9, $zero, 0xFF
/* 0380 */ addiu  $t0, $zero, 0xFF
/* 0384 */ addiu  $t1, $zero, 0xFF
/* 0388 */ addiu  $t2, $zero, 0xFF
/* 038C */ addiu  $t3, $zero, 0xFF
/* 0390 */ addiu  $t4, $zero, 0xFF
/* 0394 */ addiu  $t5, $zero, 0xFF
/* 0398 */ addiu  $t6, $zero, 0x2E
/* 039C */ addiu  $t7, $zero, 0x78
/* 03A0 */ sh     $zero, 0x34($sp)
/* 03A4 */ sh     $zero, 0x32($sp)
/* 03A8 */ sh     $zero, 0x30($sp)
/* 03AC */ swc1   $f20, 0x54($sp)
/* 03B0 */ swc1   $f20, 0x50($sp)
/* 03B4 */ swc1   $f20, 0x4C($sp)
/* 03B8 */ sb     $zero, 0x93($sp)
/* 03BC */ sb     $zero, 0x95($sp)
/* 03C0 */ sh     $zero, 0x80($sp)
/* 03C4 */ sh     $zero, 0x82($sp)
/* 03C8 */ sh     $zero, 0x84($sp)
/* 03CC */ sb     $t9, 0x9C($sp)
/* 03D0 */ sb     $t0, 0x9D($sp)
/* 03D4 */ sb     $t1, 0x9E($sp)
/* 03D8 */ sb     $t2, 0x9F($sp)
/* 03DC */ sb     $t3, 0xA0($sp)
/* 03E0 */ sb     $t4, 0xA1($sp)
/* 03E4 */ sb     $t5, 0xA2($sp)
/* 03E8 */ sb     $zero, 0xA3($sp)
/* 03EC */ sh     $zero, 0x86($sp)
/* 03F0 */ sh     $zero, 0x88($sp)
/* 03F4 */ sb     $zero, 0x98($sp)
/* 03F8 */ sb     $zero, 0x99($sp)
/* 03FC */ sb     $zero, 0x9A($sp)
/* 0400 */ sb     $zero, 0x9B($sp)
/* 0404 */ sh     $t6, 0x8A($sp)
/* 0408 */ sh     $t7, 0x8C($sp)
/* 040C */ swc1   $f2, 0x38($sp)
/* 0410 */ swc1   $f2, 0x64($sp)
/* 0414 */ swc1   $f8, 0x6C($sp)
/* 0418 */ swc1   $f6, 0x44($sp)
/* 041C */ lw     $t9, 0x0($t8)
/* 0420 */ lw     $t9, 0x8($t9)  # gDLL_projgfx[1]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x20($sp)
/* 0430 */ or     $v0, $zero, $zero
.L434:
/* 0434 */ lw     $ra, 0x24($sp)
/* 0438 */ ldc1   $f20, 0x18($sp)
/* 043C */ addiu  $sp, $sp, 0x1A8
/* 0440 */ jr     $ra
/* 0444 */ nop
/* 0448 */ nop
/* 044C */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3EA8F5C3  # 0.33f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .word 0x3F28F5C3  # 0.66f
ro_14:
    .word 0x3F28F5C3  # 0.66f
    .word 0x00000000
    .word 0x00000000
