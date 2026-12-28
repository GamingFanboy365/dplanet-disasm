# DLL 209 (id 0x8000): projgfxbeam (effect script like projgfx00-22: ribbon to the player, bit 0x1D9; no object definition uses this DLL)
# text 0x470, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfxbeam_ctor
dll_dtor   projgfxbeam_dtor
dll_export projgfxbeam_createBeamToPlayer  # 0
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import bitTableGet, 0x14
got_import mathRnd, 0x18
got_import vec3fRotate, 0x1C
got_import gDLL_projgfx, 0x20
dll_gp_relocs
    .word projgfxbeam_createBeamToPlayer
dll_data_relocs
dll_got_end

dll_text

glabel projgfxbeam_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfxbeam_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon from a random point 80 units around the object to the player; a projgfx script at the end of the list
# export 0
glabel projgfxbeam_createBeamToPlayer
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1D8
/* 0028 */ sw     $s0, 0x24($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sdc1   $f22, 0x18($sp)
/* 003C */ sdc1   $f20, 0x10($sp)
/* 0040 */ sw     $a1, 0x1DC($sp)
/* 0044 */ sw     $a2, 0x1E0($sp)
/* 0048 */ sw     $a3, 0x1E4($sp)
/* 004C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x28($sp)
/* 005C */ sw     $v0, 0x34($sp)
/* 0060 */ addiu  $a0, $zero, 0x1D9
/* 0064 */ lw     $t9, GOT_bitTableGet($gp)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ beqz   $v0, .L84
/* 0074 */ lw     $gp, 0x28($sp)
/* 0078 */ lw     $t6, 0x1E4($sp)
/* 007C */ b      .L94
/* 0080 */ sw     $t6, 0x98($sp)
.L84:
/* 0084 */ lw     $t7, 0x1E4($sp)
/* 0088 */ lui    $at, 0x40
/* 008C */ or     $t8, $t7, $at
/* 0090 */ sw     $t8, 0x98($sp)
.L94:
/* 0094 */ lw     $t9, GOT_mathRnd($gp)
/* 0098 */ sw     $zero, 0x9C($sp)
/* 009C */ addiu  $a0, $zero, -0x7FFF
/* 00A0 */ jalr   $t9
/* 00A4 */ addiu  $a1, $zero, 0x7FFF
/* 00A8 */ lw     $gp, 0x28($sp)
/* 00AC */ lui    $at, 0x42A0
/* 00B0 */ mtc1   $at, $f4
/* 00B4 */ lw     $t9, GOT_mathRnd($gp)
/* 00B8 */ addiu  $a0, $zero, -0x19
/* 00BC */ addiu  $a1, $zero, 0x19
/* 00C0 */ jalr   $t9
/* 00C4 */ swc1   $f4, 0xCC($sp)
/* 00C8 */ mtc1   $v0, $f6
/* 00CC */ lw     $gp, 0x28($sp)
/* 00D0 */ mtc1   $zero, $f22
/* 00D4 */ cvt.s.w $f8, $f6
/* 00D8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 00DC */ addiu  $a0, $sp, 0x1E0
/* 00E0 */ addiu  $a1, $sp, 0xCC
/* 00E4 */ swc1   $f22, 0xD4($sp)
/* 00E8 */ jalr   $t9
/* 00EC */ swc1   $f8, 0xD0($sp)
/* 00F0 */ lwc1   $f10, 0xCC($sp)
/* 00F4 */ lwc1   $f16, 0xD0($sp)
/* 00F8 */ lwc1   $f18, 0xD4($sp)
/* 00FC */ lw     $v0, 0x34($sp)
/* 0100 */ swc1   $f10, 0xDC($sp)
/* 0104 */ swc1   $f16, 0xF4($sp)
/* 0108 */ swc1   $f18, 0x10C($sp)
/* 010C */ lwc1   $f6, 0xC($s0)
/* 0110 */ lwc1   $f4, 0xC($v0)
/* 0114 */ lui    $at, 0x41A0
/* 0118 */ mtc1   $at, $f18
/* 011C */ sub.s  $f8, $f4, $f6
/* 0120 */ lw     $gp, 0x28($sp)
/* 0124 */ addiu  $a0, $zero, -0x4
/* 0128 */ addiu  $a1, $zero, 0x4
/* 012C */ swc1   $f8, 0xE8($sp)
/* 0130 */ lwc1   $f16, 0x10($v0)
/* 0134 */ lwc1   $f6, 0x10($s0)
/* 0138 */ lw     $at, GOT_ro($gp)
/* 013C */ add.s  $f4, $f16, $f18
/* 0140 */ lw     $t9, GOT_mathRnd($gp)
/* 0144 */ sub.s  $f8, $f4, $f6
/* 0148 */ lwc1   $f6, 0xE8($sp)
/* 014C */ swc1   $f8, 0x100($sp)
/* 0150 */ lwc1   $f18, 0x14($s0)
/* 0154 */ lwc1   $f16, 0x14($v0)
/* 0158 */ sub.s  $f8, $f6, $f10
/* 015C */ sub.s  $f4, $f16, $f18
/* 0160 */ lwc1   $f16, %lo(ro_0)($at)
/* 0164 */ mul.s  $f18, $f8, $f16
/* 0168 */ swc1   $f4, 0x118($sp)
/* 016C */ add.s  $f4, $f18, $f10
/* 0170 */ jalr   $t9
/* 0174 */ swc1   $f4, 0xE0($sp)
/* 0178 */ lw     $gp, 0x28($sp)
/* 017C */ lwc1   $f0, 0xF4($sp)
/* 0180 */ lwc1   $f6, 0x100($sp)
/* 0184 */ mtc1   $v0, $f18
/* 0188 */ lw     $at, GOT_ro($gp)
/* 018C */ sub.s  $f8, $f6, $f0
/* 0190 */ lwc1   $f2, 0x10C($sp)
/* 0194 */ lwc1   $f14, %lo(ro_4)($at)
/* 0198 */ cvt.s.w $f10, $f18
/* 019C */ lwc1   $f12, 0xDC($sp)
/* 01A0 */ mul.s  $f16, $f8, $f14
/* 01A4 */ lwc1   $f8, 0x118($sp)
/* 01A8 */ lui    $at, 0xBF80
/* 01AC */ mtc1   $at, $f20
/* 01B0 */ lw     $t9, GOT_mathRnd($gp)
/* 01B4 */ add.s  $f4, $f10, $f0
/* 01B8 */ addiu  $a0, $zero, -0x4
/* 01BC */ addiu  $a1, $zero, 0x4
/* 01C0 */ sub.s  $f18, $f8, $f2
/* 01C4 */ add.s  $f6, $f16, $f4
/* 01C8 */ lwc1   $f4, 0xE0($sp)
/* 01CC */ mul.s  $f10, $f18, $f14
/* 01D0 */ swc1   $f6, 0xF8($sp)
/* 01D4 */ sub.s  $f6, $f4, $f12
/* 01D8 */ add.s  $f16, $f10, $f2
/* 01DC */ mul.s  $f8, $f6, $f20
/* 01E0 */ swc1   $f16, 0x110($sp)
/* 01E4 */ add.s  $f18, $f8, $f12
/* 01E8 */ jalr   $t9
/* 01EC */ swc1   $f18, 0xD8($sp)
/* 01F0 */ lwc1   $f0, 0xF4($sp)
/* 01F4 */ lwc1   $f10, 0xF8($sp)
/* 01F8 */ mtc1   $v0, $f6
/* 01FC */ lwc1   $f2, 0x10C($sp)
/* 0200 */ sub.s  $f16, $f10, $f0
/* 0204 */ lw     $gp, 0x28($sp)
/* 0208 */ lwc1   $f12, 0xDC($sp)
/* 020C */ cvt.s.w $f8, $f6
/* 0210 */ mul.s  $f4, $f16, $f20
/* 0214 */ lwc1   $f16, 0x110($sp)
/* 0218 */ lw     $at, GOT_ro($gp)
/* 021C */ lw     $t9, GOT_mathRnd($gp)
/* 0220 */ addiu  $a0, $zero, -0x4
/* 0224 */ add.s  $f18, $f8, $f0
/* 0228 */ addiu  $a1, $zero, 0x4
/* 022C */ sub.s  $f6, $f16, $f2
/* 0230 */ lwc1   $f16, %lo(ro_8)($at)
/* 0234 */ add.s  $f10, $f4, $f18
/* 0238 */ lwc1   $f18, 0xE8($sp)
/* 023C */ mul.s  $f8, $f6, $f20
/* 0240 */ swc1   $f10, 0xF0($sp)
/* 0244 */ sub.s  $f10, $f18, $f12
/* 0248 */ add.s  $f4, $f8, $f2
/* 024C */ mul.s  $f6, $f10, $f16
/* 0250 */ swc1   $f4, 0x108($sp)
/* 0254 */ add.s  $f8, $f6, $f12
/* 0258 */ jalr   $t9
/* 025C */ swc1   $f8, 0xE4($sp)
/* 0260 */ lw     $gp, 0x28($sp)
/* 0264 */ lwc1   $f0, 0xF4($sp)
/* 0268 */ lwc1   $f4, 0x100($sp)
/* 026C */ mtc1   $v0, $f16
/* 0270 */ lw     $at, GOT_ro($gp)
/* 0274 */ sub.s  $f18, $f4, $f0
/* 0278 */ lwc1   $f2, 0x10C($sp)
/* 027C */ lwc1   $f12, %lo(ro_C)($at)
/* 0280 */ cvt.s.w $f6, $f16
/* 0284 */ lwc1   $f14, 0xE8($sp)
/* 0288 */ mul.s  $f10, $f18, $f12
/* 028C */ lwc1   $f18, 0x118($sp)
/* 0290 */ lw     $t9, GOT_mathRnd($gp)
/* 0294 */ addiu  $a0, $zero, -0x4
/* 0298 */ addiu  $a1, $zero, 0x4
/* 029C */ add.s  $f8, $f6, $f0
/* 02A0 */ sub.s  $f16, $f18, $f2
/* 02A4 */ add.s  $f4, $f10, $f8
/* 02A8 */ lwc1   $f8, 0xE4($sp)
/* 02AC */ mul.s  $f6, $f16, $f12
/* 02B0 */ swc1   $f4, 0xFC($sp)
/* 02B4 */ sub.s  $f4, $f8, $f14
/* 02B8 */ add.s  $f10, $f6, $f2
/* 02BC */ mul.s  $f18, $f4, $f20
/* 02C0 */ swc1   $f10, 0x114($sp)
/* 02C4 */ add.s  $f16, $f18, $f14
/* 02C8 */ jalr   $t9
/* 02CC */ swc1   $f16, 0xEC($sp)
/* 02D0 */ mtc1   $v0, $f18
/* 02D4 */ lwc1   $f6, 0xFC($sp)
/* 02D8 */ lwc1   $f10, 0x100($sp)
/* 02DC */ cvt.s.w $f16, $f18
/* 02E0 */ lwc1   $f18, 0x114($sp)
/* 02E4 */ lw     $gp, 0x28($sp)
/* 02E8 */ addiu  $t1, $zero, -0x1
/* 02EC */ lui    $at, 0x3F80
/* 02F0 */ sub.s  $f8, $f6, $f10
/* 02F4 */ sb     $t1, 0xB8($sp)
/* 02F8 */ mtc1   $at, $f0
/* 02FC */ add.s  $f6, $f16, $f10
/* 0300 */ mul.s  $f4, $f8, $f20
/* 0304 */ lwc1   $f16, 0x118($sp)
/* 0308 */ addiu  $t1, $zero, 0xFF
/* 030C */ lw     $at, GOT_ro($gp)
/* 0310 */ sb     $t1, 0xC0($sp)
/* 0314 */ sub.s  $f10, $f18, $f16
/* 0318 */ lw     $t1, GOT_gDLL_projgfx($gp)
/* 031C */ addiu  $t9, $zero, 0x2
/* 0320 */ add.s  $f8, $f4, $f6
/* 0324 */ mul.s  $f4, $f10, $f20
/* 0328 */ addiu  $t0, $zero, 0x1
/* 032C */ sb     $t9, 0xB6($sp)
/* 0330 */ swc1   $f8, 0x104($sp)
/* 0334 */ sb     $t0, 0xB3($sp)
/* 0338 */ lwc1   $f8, %lo(ro_10)($at)
/* 033C */ addiu  $t2, $zero, 0x6
/* 0340 */ add.s  $f6, $f4, $f16
/* 0344 */ addiu  $t3, $sp, 0xD8
/* 0348 */ addiu  $t4, $zero, 0x1
/* 034C */ addiu  $t5, $zero, 0x1
/* 0350 */ addiu  $t6, $zero, 0xFF
/* 0354 */ addiu  $t7, $zero, 0xC
/* 0358 */ addiu  $t8, $zero, 0x3
/* 035C */ addiu  $t9, $zero, 0x46C
/* 0360 */ addiu  $t0, $zero, -0x3
/* 0364 */ lw     $t1, 0x0($t1)
/* 0368 */ sb     $t2, 0xBA($sp)
/* 036C */ sw     $t3, 0x6C($sp)
/* 0370 */ sb     $t4, 0xBB($sp)
/* 0374 */ sw     $t5, 0xA0($sp)
/* 0378 */ sb     $t6, 0xB4($sp)
/* 037C */ sb     $t7, 0xB5($sp)
/* 0380 */ sw     $t8, 0x94($sp)
/* 0384 */ sh     $t9, 0xAE($sp)
/* 0388 */ sh     $t0, 0xAC($sp)
/* 038C */ addiu  $t2, $zero, 0xFF
/* 0390 */ addiu  $t3, $zero, 0xFF
/* 0394 */ addiu  $t4, $zero, 0xFF
/* 0398 */ addiu  $t5, $zero, 0xFF
/* 039C */ addiu  $t6, $zero, 0xE1
/* 03A0 */ addiu  $t7, $zero, 0xFF
/* 03A4 */ addiu  $t8, $zero, 0x2C
/* 03A8 */ addiu  $t9, $zero, 0x1
/* 03AC */ addiu  $t0, $zero, 0x356
/* 03B0 */ swc1   $f6, 0x11C($sp)
/* 03B4 */ sw     $s0, 0x50($sp)
/* 03B8 */ sb     $zero, 0xB2($sp)
/* 03BC */ swc1   $f22, 0x60($sp)
/* 03C0 */ swc1   $f22, 0x64($sp)
/* 03C4 */ swc1   $f22, 0x68($sp)
/* 03C8 */ sh     $zero, 0x58($sp)
/* 03CC */ sh     $zero, 0x56($sp)
/* 03D0 */ sh     $zero, 0x54($sp)
/* 03D4 */ swc1   $f22, 0x70($sp)
/* 03D8 */ swc1   $f22, 0x74($sp)
/* 03DC */ swc1   $f22, 0x78($sp)
/* 03E0 */ sb     $zero, 0xB7($sp)
/* 03E4 */ sb     $zero, 0xB9($sp)
/* 03E8 */ sh     $zero, 0xA4($sp)
/* 03EC */ sh     $zero, 0xA6($sp)
/* 03F0 */ sh     $zero, 0xA8($sp)
/* 03F4 */ sh     $zero, 0xAA($sp)
/* 03F8 */ sb     $t2, 0xC1($sp)
/* 03FC */ sb     $t3, 0xC2($sp)
/* 0400 */ sb     $t4, 0xC4($sp)
/* 0404 */ sb     $t5, 0xC5($sp)
/* 0408 */ sb     $t6, 0xC6($sp)
/* 040C */ sb     $t7, 0xC7($sp)
/* 0410 */ sb     $t8, 0xBC($sp)
/* 0414 */ sb     $t9, 0xBD($sp)
/* 0418 */ sb     $zero, 0xBE($sp)
/* 041C */ sb     $zero, 0xBF($sp)
/* 0420 */ sh     $t0, 0xB0($sp)
/* 0424 */ swc1   $f0, 0x5C($sp)
/* 0428 */ swc1   $f0, 0x88($sp)
/* 042C */ swc1   $f8, 0x90($sp)
/* 0430 */ lw     $t2, 0x0($t1)
/* 0434 */ addiu  $a0, $sp, 0x50
/* 0438 */ or     $a1, $s0, $zero
/* 043C */ lw     $t9, 0x8($t2)  # gDLL_projgfx[1]
/* 0440 */ or     $a2, $zero, $zero
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ or     $v0, $zero, $zero
/* 0454 */ lw     $ra, 0x2C($sp)
/* 0458 */ ldc1   $f20, 0x10($sp)
/* 045C */ ldc1   $f22, 0x18($sp)
/* 0460 */ lw     $s0, 0x24($sp)
/* 0464 */ jr     $ra
/* 0468 */ addiu  $sp, $sp, 0x1D8
/* 046C */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .word 0x402CCCCD  # 2.7f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
