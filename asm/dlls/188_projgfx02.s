# DLL 188 (id 0x2002): projgfx02 (effect script for projgfx (DLL 15))
# text 0x450, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx02_ctor
dll_dtor   projgfx02_dtor
dll_export projgfx02_createOutwardArc  # 0
dll_header_end

dll_got
got_import gDLL_projgfx, 0x10
got_import mathRnd, 0x14
got_import vec3fRotate, 0x18
dll_gp_relocs
    .word projgfx02_createOutwardArc
dll_data_relocs
dll_got_end

dll_text

glabel projgfx02_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx02_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon from 30 to 110 units around the object in a random direction
# export 0
glabel projgfx02_createOutwardArc
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x228
/* 0028 */ sw     $s0, 0x44($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x6C($sp)
/* 0034 */ sw     $fp, 0x68($sp)
/* 0038 */ sw     $gp, 0x64($sp)
/* 003C */ sw     $s7, 0x60($sp)
/* 0040 */ sw     $s6, 0x5C($sp)
/* 0044 */ sw     $s5, 0x58($sp)
/* 0048 */ sw     $s4, 0x54($sp)
/* 004C */ sw     $s3, 0x50($sp)
/* 0050 */ sw     $s2, 0x4C($sp)
/* 0054 */ sw     $s1, 0x48($sp)
/* 0058 */ sdc1   $f30, 0x38($sp)
/* 005C */ sdc1   $f28, 0x30($sp)
/* 0060 */ sdc1   $f26, 0x28($sp)
/* 0064 */ sdc1   $f24, 0x20($sp)
/* 0068 */ sdc1   $f22, 0x18($sp)
/* 006C */ sdc1   $f20, 0x10($sp)
/* 0070 */ sw     $a1, 0x22C($sp)
/* 0074 */ sw     $a2, 0x230($sp)
/* 0078 */ lui    $at, 0x400
/* 007C */ ori    $at, $at, 0x101
/* 0080 */ or     $s4, $a3, $at
/* 0084 */ lw     $at, GOT_ro($gp)
/* 0088 */ mtc1   $zero, $f20
/* 008C */ or     $s1, $zero, $zero
/* 0090 */ lwc1   $f30, %lo(ro_0)($at)
/* 0094 */ lw     $at, GOT_ro($gp)
/* 0098 */ addiu  $fp, $zero, 0x1
/* 009C */ lw     $s7, GOT_gDLL_projgfx($gp)
/* 00A0 */ lwc1   $f28, %lo(ro_4)($at)
/* 00A4 */ lui    $at, 0x3F80
/* 00A8 */ mtc1   $at, $f26
/* 00AC */ lui    $at, 0xBF80
/* 00B0 */ mtc1   $at, $f24
/* 00B4 */ addiu  $s6, $sp, 0xA0
/* 00B8 */ addiu  $s5, $sp, 0x128
/* 00BC */ addiu  $s3, $sp, 0x11C
/* 00C0 */ addiu  $s2, $sp, 0x88
.LC4:
/* 00C4 */ lw     $t9, GOT_mathRnd($gp)
/* 00C8 */ lui    $at, 0x41F0
/* 00CC */ mtc1   $at, $f8
/* 00D0 */ sw     $s4, 0xE8($sp)
/* 00D4 */ sw     $zero, 0xEC($sp)
/* 00D8 */ swc1   $f20, 0x120($sp)
/* 00DC */ swc1   $f20, 0x124($sp)
/* 00E0 */ swc1   $f20, 0x94($sp)
/* 00E4 */ swc1   $f20, 0x98($sp)
/* 00E8 */ swc1   $f20, 0x9C($sp)
/* 00EC */ swc1   $f26, 0x90($sp)
/* 00F0 */ sh     $zero, 0x8C($sp)
/* 00F4 */ sh     $zero, 0x8A($sp)
/* 00F8 */ or     $a0, $zero, $zero
/* 00FC */ ori    $a1, $zero, 0xFFFE
/* 0100 */ jalr   $t9
/* 0104 */ swc1   $f8, 0x11C($sp)
/* 0108 */ lw     $gp, 0x64($sp)
/* 010C */ sh     $v0, 0x88($sp)
/* 0110 */ or     $a0, $s2, $zero
/* 0114 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0118 */ or     $a1, $s3, $zero
/* 011C */ jalr   $t9
/* 0120 */ nop
/* 0124 */ lw     $gp, 0x64($sp)
/* 0128 */ lui    $at, 0x42DC
/* 012C */ lwc1   $f22, 0x11C($sp)
/* 0130 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0134 */ lwc1   $f0, 0x120($sp)
/* 0138 */ lwc1   $f2, 0x124($sp)
/* 013C */ mtc1   $at, $f10
/* 0140 */ swc1   $f20, 0x120($sp)
/* 0144 */ swc1   $f20, 0x124($sp)
/* 0148 */ or     $a0, $s2, $zero
/* 014C */ or     $a1, $s3, $zero
/* 0150 */ swc1   $f22, 0x12C($sp)
/* 0154 */ swc1   $f0, 0x144($sp)
/* 0158 */ swc1   $f2, 0x15C($sp)
/* 015C */ jalr   $t9
/* 0160 */ swc1   $f10, 0x11C($sp)
/* 0164 */ lwc1   $f22, 0x12C($sp)
/* 0168 */ lwc1   $f16, 0x11C($sp)
/* 016C */ lw     $gp, 0x64($sp)
/* 0170 */ lwc1   $f18, 0x120($sp)
/* 0174 */ sub.s  $f6, $f16, $f22
/* 0178 */ lw     $t9, GOT_mathRnd($gp)
/* 017C */ lwc1   $f4, 0x124($sp)
/* 0180 */ or     $a0, $zero, $zero
/* 0184 */ mul.s  $f8, $f6, $f28
/* 0188 */ addiu  $a1, $zero, 0x50
/* 018C */ swc1   $f16, 0x138($sp)
/* 0190 */ swc1   $f18, 0x150($sp)
/* 0194 */ swc1   $f4, 0x168($sp)
/* 0198 */ add.s  $f10, $f8, $f22
/* 019C */ jalr   $t9
/* 01A0 */ swc1   $f10, 0x130($sp)
/* 01A4 */ lwc1   $f0, 0x144($sp)
/* 01A8 */ lwc1   $f18, 0x150($sp)
/* 01AC */ mtc1   $v0, $f8
/* 01B0 */ lwc1   $f2, 0x15C($sp)
/* 01B4 */ sub.s  $f4, $f18, $f0
/* 01B8 */ lwc1   $f22, 0x12C($sp)
/* 01BC */ lwc1   $f16, 0x138($sp)
/* 01C0 */ cvt.s.w $f10, $f8
/* 01C4 */ mul.s  $f6, $f4, $f28
/* 01C8 */ lwc1   $f4, 0x168($sp)
/* 01CC */ lw     $gp, 0x64($sp)
/* 01D0 */ or     $a0, $zero, $zero
/* 01D4 */ addiu  $a1, $zero, 0x50
/* 01D8 */ add.s  $f18, $f10, $f0
/* 01DC */ lw     $t9, GOT_mathRnd($gp)
/* 01E0 */ sub.s  $f8, $f4, $f2
/* 01E4 */ add.s  $f12, $f6, $f18
/* 01E8 */ mul.s  $f10, $f8, $f28
/* 01EC */ lwc1   $f6, 0x130($sp)
/* 01F0 */ swc1   $f12, 0x148($sp)
/* 01F4 */ sub.s  $f18, $f6, $f22
/* 01F8 */ add.s  $f14, $f10, $f2
/* 01FC */ mul.s  $f4, $f18, $f24
/* 0200 */ sub.s  $f10, $f12, $f0
/* 0204 */ swc1   $f14, 0x160($sp)
/* 0208 */ mul.s  $f6, $f10, $f24
/* 020C */ add.s  $f8, $f4, $f22
/* 0210 */ sub.s  $f4, $f14, $f2
/* 0214 */ swc1   $f8, 0x128($sp)
/* 0218 */ add.s  $f18, $f6, $f0
/* 021C */ mul.s  $f8, $f4, $f24
/* 0220 */ sub.s  $f6, $f16, $f22
/* 0224 */ swc1   $f18, 0x140($sp)
/* 0228 */ mul.s  $f18, $f6, $f30
/* 022C */ add.s  $f10, $f8, $f2
/* 0230 */ swc1   $f10, 0x158($sp)
/* 0234 */ add.s  $f4, $f18, $f22
/* 0238 */ jalr   $t9
/* 023C */ swc1   $f4, 0x134($sp)
/* 0240 */ lwc1   $f8, 0x150($sp)
/* 0244 */ lwc1   $f10, 0x144($sp)
/* 0248 */ mtc1   $v0, $f4
/* 024C */ swc1   $f8, 0x70($sp)
/* 0250 */ sub.s  $f6, $f8, $f10
/* 0254 */ lwc1   $f8, 0x138($sp)
/* 0258 */ sb     $zero, 0x102($sp)
/* 025C */ sw     $zero, 0xA0($sp)
/* 0260 */ mul.s  $f18, $f6, $f30
/* 0264 */ lw     $gp, 0x64($sp)
/* 0268 */ addiu  $t5, $zero, 0x2
/* 026C */ addiu  $t6, $zero, 0x2
/* 0270 */ lw     $at, GOT_ro($gp)
/* 0274 */ addiu  $t7, $zero, 0x1
/* 0278 */ cvt.s.w $f6, $f4
/* 027C */ addiu  $t8, $zero, 0x4
/* 0280 */ addiu  $t0, $zero, -0x1
/* 0284 */ addiu  $t1, $zero, 0x6
/* 0288 */ addiu  $t2, $zero, 0x5
/* 028C */ addiu  $t3, $zero, 0xFF
/* 0290 */ add.s  $f4, $f6, $f10
/* 0294 */ lwc1   $f10, 0x168($sp)
/* 0298 */ addiu  $t4, $zero, 0x10
/* 029C */ addiu  $t9, $zero, 0xFF
/* 02A0 */ add.s  $f6, $f18, $f4
/* 02A4 */ lwc1   $f18, 0x15C($sp)
/* 02A8 */ or     $a0, $s6, $zero
/* 02AC */ or     $a1, $s0, $zero
/* 02B0 */ sub.s  $f4, $f10, $f18
/* 02B4 */ swc1   $f6, 0x14C($sp)
/* 02B8 */ or     $a2, $zero, $zero
/* 02BC */ mul.s  $f4, $f4, $f30
/* 02C0 */ add.s  $f4, $f4, $f18
/* 02C4 */ lwc1   $f18, 0x134($sp)
/* 02C8 */ sub.s  $f18, $f18, $f8
/* 02CC */ swc1   $f4, 0x164($sp)
/* 02D0 */ mul.s  $f18, $f18, $f24
/* 02D4 */ add.s  $f18, $f18, $f8
/* 02D8 */ lwc1   $f8, 0x70($sp)
/* 02DC */ swc1   $f18, 0x13C($sp)
/* 02E0 */ sub.s  $f18, $f6, $f8
/* 02E4 */ mul.s  $f6, $f18, $f24
/* 02E8 */ add.s  $f18, $f6, $f8
/* 02EC */ sub.s  $f6, $f4, $f10
/* 02F0 */ swc1   $f18, 0x154($sp)
/* 02F4 */ mul.s  $f8, $f6, $f24
/* 02F8 */ add.s  $f18, $f8, $f10
/* 02FC */ lwc1   $f10, %lo(ro_8)($at)
/* 0300 */ swc1   $f18, 0x16C($sp)
/* 0304 */ lwc1   $f4, 0x18($s0)
/* 0308 */ swc1   $f4, 0xB0($sp)
/* 030C */ lwc1   $f6, 0x1C($s0)
/* 0310 */ swc1   $f6, 0xB4($sp)
/* 0314 */ lwc1   $f8, 0x20($s0)
/* 0318 */ sh     $t5, 0xFC($sp)
/* 031C */ lw     $t5, 0x0($s7)
/* 0320 */ sb     $t6, 0x106($sp)
/* 0324 */ sb     $t7, 0x103($sp)
/* 0328 */ sw     $t8, 0xE4($sp)
/* 032C */ sb     $t0, 0x108($sp)
/* 0330 */ sb     $t1, 0x10A($sp)
/* 0334 */ sb     $t2, 0x10B($sp)
/* 0338 */ sb     $t3, 0x104($sp)
/* 033C */ sb     $t4, 0x105($sp)
/* 0340 */ addiu  $t6, $zero, 0xFF
/* 0344 */ addiu  $t7, $zero, 0xFF
/* 0348 */ addiu  $t8, $zero, 0xFF
/* 034C */ addiu  $t0, $zero, 0xFF
/* 0350 */ addiu  $t1, $zero, 0xFF
/* 0354 */ addiu  $t2, $zero, 0xFF
/* 0358 */ addiu  $t3, $zero, 0x1D9
/* 035C */ addiu  $t4, $zero, 0x9E
/* 0360 */ swc1   $f26, 0xAC($sp)
/* 0364 */ sh     $zero, 0xA8($sp)
/* 0368 */ sh     $zero, 0xA6($sp)
/* 036C */ sh     $zero, 0xA4($sp)
/* 0370 */ swc1   $f20, 0xC8($sp)
/* 0374 */ swc1   $f20, 0xC4($sp)
/* 0378 */ swc1   $f20, 0xC0($sp)
/* 037C */ swc1   $f26, 0xD8($sp)
/* 0380 */ sb     $zero, 0x107($sp)
/* 0384 */ sb     $zero, 0x109($sp)
/* 0388 */ sw     $s5, 0xBC($sp)
/* 038C */ sw     $fp, 0xF0($sp)
/* 0390 */ sh     $zero, 0xF4($sp)
/* 0394 */ sh     $zero, 0xF6($sp)
/* 0398 */ sh     $zero, 0xF8($sp)
/* 039C */ sh     $zero, 0xFA($sp)
/* 03A0 */ sb     $t9, 0x110($sp)
/* 03A4 */ sb     $t6, 0x111($sp)
/* 03A8 */ sb     $t7, 0x112($sp)
/* 03AC */ sb     $t8, 0x114($sp)
/* 03B0 */ sb     $t0, 0x115($sp)
/* 03B4 */ sb     $t1, 0x116($sp)
/* 03B8 */ sb     $t2, 0x117($sp)
/* 03BC */ sb     $zero, 0x10C($sp)
/* 03C0 */ sb     $zero, 0x10D($sp)
/* 03C4 */ sb     $zero, 0x10E($sp)
/* 03C8 */ sb     $zero, 0x10F($sp)
/* 03CC */ sh     $t3, 0xFE($sp)
/* 03D0 */ sh     $t4, 0x100($sp)
/* 03D4 */ swc1   $f10, 0xE0($sp)
/* 03D8 */ swc1   $f8, 0xB8($sp)
/* 03DC */ lw     $t9, 0x0($t5)
/* 03E0 */ lw     $t9, 0x8($t9)  # gDLL_projgfx[1]
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ addiu  $s1, $s1, 0x1
/* 03F0 */ bne    $s1, $fp, .LC4
/* 03F4 */ lw     $gp, 0x64($sp)
/* 03F8 */ or     $v0, $zero, $zero
/* 03FC */ lw     $ra, 0x6C($sp)
/* 0400 */ ldc1   $f20, 0x10($sp)
/* 0404 */ ldc1   $f22, 0x18($sp)
/* 0408 */ ldc1   $f24, 0x20($sp)
/* 040C */ ldc1   $f26, 0x28($sp)
/* 0410 */ ldc1   $f28, 0x30($sp)
/* 0414 */ ldc1   $f30, 0x38($sp)
/* 0418 */ lw     $s0, 0x44($sp)
/* 041C */ lw     $s1, 0x48($sp)
/* 0420 */ lw     $s2, 0x4C($sp)
/* 0424 */ lw     $s3, 0x50($sp)
/* 0428 */ lw     $s4, 0x54($sp)
/* 042C */ lw     $s5, 0x58($sp)
/* 0430 */ lw     $s6, 0x5C($sp)
/* 0434 */ lw     $s7, 0x60($sp)
/* 0438 */ lw     $fp, 0x68($sp)
/* 043C */ jr     $ra
/* 0440 */ addiu  $sp, $sp, 0x228
/* 0444 */ nop
/* 0448 */ nop
/* 044C */ nop

dll_rodata
ro_0:
    .word 0x3F28F5C3  # 0.66f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
