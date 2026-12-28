# DLL 201 (id 0x200F): projgfx15 (effect script for projgfx (DLL 15))
# text 0x4A0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx15_ctor
dll_dtor   projgfx15_dtor
dll_export projgfx15_createCageSpark  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx15_createCageSpark
dll_data_relocs
dll_got_end

dll_text

glabel projgfx15_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx15_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# short fixed arc with random bends at the object; SB_KyteCage plays it after the bolt
# export 0
glabel projgfx15_createCageSpark
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1B0
/* 0028 */ sdc1   $f22, 0x18($sp)
/* 002C */ sw     $s0, 0x24($sp)
/* 0030 */ mtc1   $zero, $f22
/* 0034 */ or     $s0, $a0, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sdc1   $f20, 0x10($sp)
/* 0044 */ sw     $a1, 0x1B4($sp)
/* 0048 */ sw     $a2, 0x1B8($sp)
/* 004C */ lui    $at, 0xC1A0
/* 0050 */ mtc1   $at, $f16
/* 0054 */ lui    $at, 0x41F0
/* 0058 */ mtc1   $at, $f18
/* 005C */ lw     $t9, GOT_mathRnd($gp)
/* 0060 */ lui    $at, 0x4120
/* 0064 */ mtc1   $at, $f2
/* 0068 */ ori    $t6, $a3, 0x41
/* 006C */ sw     $t6, 0x7C($sp)
/* 0070 */ sw     $zero, 0x80($sp)
/* 0074 */ addiu  $a0, $zero, -0x14
/* 0078 */ addiu  $a1, $zero, 0x14
/* 007C */ swc1   $f22, 0xB4($sp)
/* 0080 */ swc1   $f22, 0xE4($sp)
/* 0084 */ swc1   $f22, 0xC0($sp)
/* 0088 */ swc1   $f16, 0xD8($sp)
/* 008C */ swc1   $f18, 0xF0($sp)
/* 0090 */ jalr   $t9
/* 0094 */ swc1   $f2, 0xCC($sp)
/* 0098 */ lw     $gp, 0x28($sp)
/* 009C */ lwc1   $f0, 0xB4($sp)
/* 00A0 */ lwc1   $f14, 0xC0($sp)
/* 00A4 */ mtc1   $v0, $f8
/* 00A8 */ lw     $at, GOT_ro($gp)
/* 00AC */ sub.s  $f4, $f14, $f0
/* 00B0 */ lw     $t9, GOT_mathRnd($gp)
/* 00B4 */ lwc1   $f20, %lo(ro_0)($at)
/* 00B8 */ cvt.s.w $f10, $f8
/* 00BC */ addiu  $a0, $zero, -0x2
/* 00C0 */ mul.s  $f6, $f4, $f20
/* 00C4 */ addiu  $a1, $zero, 0x2
/* 00C8 */ add.s  $f4, $f10, $f0
/* 00CC */ add.s  $f8, $f6, $f4
/* 00D0 */ jalr   $t9
/* 00D4 */ swc1   $f8, 0xB8($sp)
/* 00D8 */ lwc1   $f2, 0xCC($sp)
/* 00DC */ lwc1   $f16, 0xD8($sp)
/* 00E0 */ mtc1   $v0, $f4
/* 00E4 */ lw     $gp, 0x28($sp)
/* 00E8 */ sub.s  $f10, $f16, $f2
/* 00EC */ addiu  $a0, $zero, -0x14
/* 00F0 */ lw     $t9, GOT_mathRnd($gp)
/* 00F4 */ cvt.s.w $f8, $f4
/* 00F8 */ mul.s  $f6, $f10, $f20
/* 00FC */ addiu  $a1, $zero, 0x14
/* 0100 */ add.s  $f10, $f8, $f2
/* 0104 */ add.s  $f4, $f6, $f10
/* 0108 */ jalr   $t9
/* 010C */ swc1   $f4, 0xD0($sp)
/* 0110 */ lwc1   $f12, 0xE4($sp)
/* 0114 */ lwc1   $f18, 0xF0($sp)
/* 0118 */ mtc1   $v0, $f10
/* 011C */ lw     $gp, 0x28($sp)
/* 0120 */ sub.s  $f8, $f18, $f12
/* 0124 */ addiu  $a0, $zero, -0x14
/* 0128 */ lw     $t9, GOT_mathRnd($gp)
/* 012C */ cvt.s.w $f4, $f10
/* 0130 */ mul.s  $f6, $f8, $f20
/* 0134 */ addiu  $a1, $zero, 0x14
/* 0138 */ add.s  $f8, $f4, $f12
/* 013C */ add.s  $f10, $f6, $f8
/* 0140 */ jalr   $t9
/* 0144 */ swc1   $f10, 0xE8($sp)
/* 0148 */ lwc1   $f0, 0xB4($sp)
/* 014C */ lwc1   $f4, 0xB8($sp)
/* 0150 */ mtc1   $v0, $f10
/* 0154 */ lui    $at, 0xBF80
/* 0158 */ sub.s  $f6, $f4, $f0
/* 015C */ mtc1   $at, $f20
/* 0160 */ lwc1   $f2, 0xCC($sp)
/* 0164 */ cvt.s.w $f4, $f10
/* 0168 */ mul.s  $f8, $f6, $f20
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ addiu  $a0, $zero, -0x14
/* 0174 */ addiu  $a1, $zero, 0x14
/* 0178 */ lw     $t9, GOT_mathRnd($gp)
/* 017C */ add.s  $f6, $f4, $f0
/* 0180 */ lwc1   $f4, 0xD0($sp)
/* 0184 */ add.s  $f10, $f8, $f6
/* 0188 */ sub.s  $f8, $f4, $f2
/* 018C */ swc1   $f10, 0xB0($sp)
/* 0190 */ mul.s  $f6, $f8, $f20
/* 0194 */ add.s  $f10, $f6, $f2
/* 0198 */ jalr   $t9
/* 019C */ swc1   $f10, 0xC8($sp)
/* 01A0 */ lwc1   $f12, 0xE4($sp)
/* 01A4 */ lwc1   $f4, 0xE8($sp)
/* 01A8 */ mtc1   $v0, $f10
/* 01AC */ lw     $gp, 0x28($sp)
/* 01B0 */ sub.s  $f8, $f4, $f12
/* 01B4 */ addiu  $a0, $zero, -0x14
/* 01B8 */ lw     $t9, GOT_mathRnd($gp)
/* 01BC */ cvt.s.w $f4, $f10
/* 01C0 */ mul.s  $f6, $f8, $f20
/* 01C4 */ addiu  $a1, $zero, 0x14
/* 01C8 */ add.s  $f8, $f4, $f12
/* 01CC */ add.s  $f10, $f6, $f8
/* 01D0 */ jalr   $t9
/* 01D4 */ swc1   $f10, 0xE0($sp)
/* 01D8 */ lw     $gp, 0x28($sp)
/* 01DC */ lwc1   $f0, 0xB4($sp)
/* 01E0 */ lwc1   $f14, 0xC0($sp)
/* 01E4 */ lw     $at, GOT_ro($gp)
/* 01E8 */ mtc1   $v0, $f10
/* 01EC */ sub.s  $f4, $f14, $f0
/* 01F0 */ lwc1   $f6, %lo(ro_4)($at)
/* 01F4 */ lw     $t9, GOT_mathRnd($gp)
/* 01F8 */ addiu  $a0, $zero, -0x2
/* 01FC */ mul.s  $f8, $f4, $f6
/* 0200 */ addiu  $a1, $zero, 0x2
/* 0204 */ cvt.s.w $f4, $f10
/* 0208 */ add.s  $f6, $f4, $f0
/* 020C */ add.s  $f10, $f8, $f6
/* 0210 */ jalr   $t9
/* 0214 */ swc1   $f10, 0xBC($sp)
/* 0218 */ lw     $gp, 0x28($sp)
/* 021C */ lwc1   $f2, 0xCC($sp)
/* 0220 */ lwc1   $f16, 0xD8($sp)
/* 0224 */ lw     $at, GOT_ro($gp)
/* 0228 */ mtc1   $v0, $f10
/* 022C */ sub.s  $f4, $f16, $f2
/* 0230 */ lwc1   $f8, %lo(ro_8)($at)
/* 0234 */ lw     $t9, GOT_mathRnd($gp)
/* 0238 */ addiu  $a0, $zero, -0x14
/* 023C */ mul.s  $f6, $f4, $f8
/* 0240 */ addiu  $a1, $zero, 0x14
/* 0244 */ cvt.s.w $f4, $f10
/* 0248 */ add.s  $f8, $f4, $f2
/* 024C */ add.s  $f10, $f6, $f8
/* 0250 */ jalr   $t9
/* 0254 */ swc1   $f10, 0xD4($sp)
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ lwc1   $f12, 0xE4($sp)
/* 0260 */ lwc1   $f18, 0xF0($sp)
/* 0264 */ lw     $at, GOT_ro($gp)
/* 0268 */ mtc1   $v0, $f10
/* 026C */ sub.s  $f4, $f18, $f12
/* 0270 */ lwc1   $f6, %lo(ro_C)($at)
/* 0274 */ lw     $t9, GOT_mathRnd($gp)
/* 0278 */ addiu  $a0, $zero, -0x14
/* 027C */ mul.s  $f8, $f4, $f6
/* 0280 */ addiu  $a1, $zero, 0x14
/* 0284 */ cvt.s.w $f4, $f10
/* 0288 */ add.s  $f6, $f4, $f12
/* 028C */ add.s  $f10, $f8, $f6
/* 0290 */ jalr   $t9
/* 0294 */ swc1   $f10, 0xEC($sp)
/* 0298 */ lwc1   $f14, 0xC0($sp)
/* 029C */ lwc1   $f4, 0xBC($sp)
/* 02A0 */ mtc1   $v0, $f10
/* 02A4 */ lwc1   $f16, 0xD8($sp)
/* 02A8 */ sub.s  $f8, $f4, $f14
/* 02AC */ lw     $gp, 0x28($sp)
/* 02B0 */ addiu  $a0, $zero, -0x14
/* 02B4 */ cvt.s.w $f4, $f10
/* 02B8 */ mul.s  $f6, $f8, $f20
/* 02BC */ lw     $t9, GOT_mathRnd($gp)
/* 02C0 */ addiu  $a1, $zero, 0x14
/* 02C4 */ add.s  $f8, $f4, $f14
/* 02C8 */ lwc1   $f4, 0xD4($sp)
/* 02CC */ add.s  $f10, $f6, $f8
/* 02D0 */ sub.s  $f6, $f4, $f16
/* 02D4 */ swc1   $f10, 0xC4($sp)
/* 02D8 */ mul.s  $f8, $f6, $f20
/* 02DC */ add.s  $f10, $f8, $f16
/* 02E0 */ jalr   $t9
/* 02E4 */ swc1   $f10, 0xDC($sp)
/* 02E8 */ lwc1   $f18, 0xF0($sp)
/* 02EC */ lwc1   $f4, 0xEC($sp)
/* 02F0 */ mtc1   $v0, $f10
/* 02F4 */ lui    $at, 0x3F80
/* 02F8 */ sub.s  $f6, $f4, $f18
/* 02FC */ mtc1   $at, $f0
/* 0300 */ lw     $gp, 0x28($sp)
/* 0304 */ cvt.s.w $f4, $f10
/* 0308 */ mul.s  $f8, $f6, $f20
/* 030C */ sb     $zero, 0x96($sp)
/* 0310 */ sw     $zero, 0x34($sp)
/* 0314 */ addiu  $t7, $zero, 0x6
/* 0318 */ addiu  $t8, $zero, 0x1
/* 031C */ add.s  $f6, $f4, $f18
/* 0320 */ addiu  $t9, $zero, 0xD
/* 0324 */ addiu  $t0, $zero, 0x10
/* 0328 */ addiu  $t1, $zero, -0x1
/* 032C */ add.s  $f10, $f8, $f6
/* 0330 */ addiu  $t2, $zero, 0x6
/* 0334 */ addiu  $t3, $sp, 0xB0
/* 0338 */ beqz   $s0, .L35C
/* 033C */ swc1   $f10, 0xF4($sp)
/* 0340 */ lwc1   $f4, 0x18($s0)
/* 0344 */ swc1   $f4, 0x44($sp)
/* 0348 */ lwc1   $f8, 0x1C($s0)
/* 034C */ swc1   $f8, 0x48($sp)
/* 0350 */ lwc1   $f6, 0x20($s0)
/* 0354 */ b      .L378
/* 0358 */ swc1   $f6, 0x4C($sp)
.L35C:
/* 035C */ lw     $v0, 0x1B8($sp)
/* 0360 */ lwc1   $f10, 0xC($v0)
/* 0364 */ swc1   $f10, 0x44($sp)
/* 0368 */ lwc1   $f4, 0x10($v0)
/* 036C */ swc1   $f4, 0x48($sp)
/* 0370 */ lwc1   $f8, 0x14($v0)
/* 0374 */ swc1   $f8, 0x4C($sp)
.L378:
/* 0378 */ sb     $t8, 0x97($sp)
/* 037C */ addiu  $t8, $zero, 0xFF
/* 0380 */ lw     $at, GOT_ro($gp)
/* 0384 */ sb     $t8, 0xA4($sp)
/* 0388 */ lw     $t8, GOT_gDLL_projgfx($gp)
/* 038C */ sb     $t7, 0x9A($sp)
/* 0390 */ lwc1   $f6, %lo(ro_10)($at)
/* 0394 */ addiu  $t4, $zero, 0x1
/* 0398 */ addiu  $t5, $zero, 0x1
/* 039C */ addiu  $t6, $zero, 0xFF
/* 03A0 */ addiu  $t7, $zero, 0x8
/* 03A4 */ lw     $t8, 0x0($t8)
/* 03A8 */ sw     $t9, 0x78($sp)
/* 03AC */ sb     $t0, 0x9B($sp)
/* 03B0 */ sb     $t1, 0x9C($sp)
/* 03B4 */ sb     $t2, 0x9E($sp)
/* 03B8 */ sw     $t3, 0x50($sp)
/* 03BC */ sb     $t4, 0x9F($sp)
/* 03C0 */ sw     $t5, 0x84($sp)
/* 03C4 */ sb     $t6, 0x98($sp)
/* 03C8 */ sb     $t7, 0x99($sp)
/* 03CC */ addiu  $t9, $zero, 0xFF
/* 03D0 */ addiu  $t0, $zero, 0xFF
/* 03D4 */ addiu  $t1, $zero, 0xFF
/* 03D8 */ addiu  $t2, $zero, 0xFF
/* 03DC */ addiu  $t3, $zero, 0xFF
/* 03E0 */ addiu  $t4, $zero, 0xFF
/* 03E4 */ addiu  $t5, $zero, 0xFF
/* 03E8 */ addiu  $t6, $zero, -0x1
/* 03EC */ addiu  $t7, $zero, 0x2E
/* 03F0 */ swc1   $f0, 0x40($sp)
/* 03F4 */ sh     $zero, 0x3C($sp)
/* 03F8 */ sh     $zero, 0x3A($sp)
/* 03FC */ sh     $zero, 0x38($sp)
/* 0400 */ swc1   $f22, 0x54($sp)
/* 0404 */ swc1   $f22, 0x58($sp)
/* 0408 */ swc1   $f22, 0x5C($sp)
/* 040C */ swc1   $f0, 0x6C($sp)
/* 0410 */ sb     $zero, 0x9D($sp)
/* 0414 */ sh     $zero, 0x88($sp)
/* 0418 */ sh     $zero, 0x8A($sp)
/* 041C */ sh     $zero, 0x8C($sp)
/* 0420 */ sb     $t9, 0xA5($sp)
/* 0424 */ sb     $t0, 0xA6($sp)
/* 0428 */ sb     $t1, 0xA7($sp)
/* 042C */ sb     $t2, 0xA8($sp)
/* 0430 */ sb     $t3, 0xA9($sp)
/* 0434 */ sb     $t4, 0xAA($sp)
/* 0438 */ sb     $t5, 0xAB($sp)
/* 043C */ sh     $t6, 0x8E($sp)
/* 0440 */ sh     $zero, 0x90($sp)
/* 0444 */ sb     $zero, 0xA0($sp)
/* 0448 */ sb     $zero, 0xA1($sp)
/* 044C */ sb     $zero, 0xA2($sp)
/* 0450 */ sb     $zero, 0xA3($sp)
/* 0454 */ sh     $t7, 0x92($sp)
/* 0458 */ sh     $zero, 0x94($sp)
/* 045C */ swc1   $f6, 0x74($sp)
/* 0460 */ lw     $t9, 0x0($t8)
/* 0464 */ addiu  $a0, $sp, 0x34
/* 0468 */ or     $a1, $s0, $zero
/* 046C */ lw     $t9, 0x8($t9)  # gDLL_projgfx[1]
/* 0470 */ or     $a2, $zero, $zero
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x28($sp)
/* 0480 */ or     $v0, $zero, $zero
/* 0484 */ lw     $ra, 0x2C($sp)
/* 0488 */ ldc1   $f20, 0x10($sp)
/* 048C */ ldc1   $f22, 0x18($sp)
/* 0490 */ lw     $s0, 0x24($sp)
/* 0494 */ jr     $ra
/* 0498 */ addiu  $sp, $sp, 0x1B0
/* 049C */ nop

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
    .word 0x3FF33333  # 1.9f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
