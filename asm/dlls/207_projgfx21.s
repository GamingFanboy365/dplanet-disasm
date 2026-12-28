# DLL 207 (id 0x2015): projgfx21 (effect script for projgfx (DLL 15))
# text 0x300, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx21_ctor
dll_dtor   projgfx21_dtor
dll_export projgfx21_createShortBeam  # 0
dll_header_end

dll_got
got_import gDLL_projgfx, 0x10
dll_gp_relocs
    .word projgfx21_createShortBeam
dll_data_relocs
dll_got_end

dll_text

glabel projgfx21_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx21_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# straight ribbon from 130 units on x back to the object
# export 0
glabel projgfx21_createShortBeam
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1C0
/* 0028 */ lui    $at, 0xBF80
/* 002C */ mtc1   $at, $f2
/* 0030 */ lw     $at, GOT_ro($gp)
/* 0034 */ sw     $a1, 0x1C4($sp)
/* 0038 */ mtc1   $zero, $f0
/* 003C */ or     $a1, $a0, $zero
/* 0040 */ sw     $ra, 0x1C($sp)
/* 0044 */ sw     $gp, 0x18($sp)
/* 0048 */ sw     $a0, 0x1C0($sp)
/* 004C */ sw     $a2, 0x1C8($sp)
/* 0050 */ lwc1   $f18, %lo(ro_0)($at)
/* 0054 */ lui    $at, 0x400
/* 0058 */ or     $t8, $a3, $at
/* 005C */ swc1   $f0, 0xD0($sp)
/* 0060 */ lui    $at, 0x4302
/* 0064 */ mtc1   $at, $f10
/* 0068 */ lwc1   $f4, 0xD0($sp)
/* 006C */ swc1   $f0, 0xE8($sp)
/* 0070 */ swc1   $f0, 0xDC($sp)
/* 0074 */ sub.s  $f12, $f4, $f10
/* 0078 */ swc1   $f4, 0x20($sp)
/* 007C */ lwc1   $f4, 0xDC($sp)
/* 0080 */ swc1   $f10, 0xC4($sp)
/* 0084 */ mul.s  $f8, $f12, $f18
/* 0088 */ swc1   $f10, 0x24($sp)
/* 008C */ swc1   $f0, 0x100($sp)
/* 0090 */ swc1   $f0, 0xF4($sp)
/* 0094 */ swc1   $f4, 0x30($sp)
/* 0098 */ lw     $at, GOT_ro($gp)
/* 009C */ sw     $t8, 0x8C($sp)
/* 00A0 */ add.s  $f6, $f8, $f10
/* 00A4 */ lwc1   $f8, 0xE8($sp)
/* 00A8 */ addiu  $t8, $zero, 0x2
/* 00AC */ sw     $t8, 0x88($sp)
/* 00B0 */ sub.s  $f14, $f8, $f4
/* 00B4 */ swc1   $f6, 0xC8($sp)
/* 00B8 */ swc1   $f6, 0x28($sp)
/* 00BC */ swc1   $f8, 0x2C($sp)
/* 00C0 */ mul.s  $f10, $f14, $f18
/* 00C4 */ lwc1   $f8, 0xF4($sp)
/* 00C8 */ lwc1   $f6, 0x100($sp)
/* 00CC */ lw     $t8, GOT_gDLL_projgfx($gp)
/* 00D0 */ addiu  $t0, $zero, 0x2
/* 00D4 */ sub.s  $f16, $f6, $f8
/* 00D8 */ addiu  $t1, $zero, 0x1
/* 00DC */ addiu  $t2, $zero, -0x1
/* 00E0 */ add.s  $f10, $f10, $f4
/* 00E4 */ mul.s  $f4, $f16, $f18
/* 00E8 */ addiu  $t3, $zero, 0x6
/* 00EC */ addiu  $t4, $sp, 0xC0
/* 00F0 */ swc1   $f10, 0xE0($sp)
/* 00F4 */ addiu  $t5, $zero, 0x1
/* 00F8 */ addiu  $t6, $zero, 0x1
/* 00FC */ addiu  $t7, $zero, 0xFF
/* 0100 */ add.s  $f4, $f4, $f8
/* 0104 */ addiu  $t9, $zero, 0xC
/* 0108 */ lw     $t8, 0x0($t8)
/* 010C */ sb     $t0, 0xAA($sp)
/* 0110 */ swc1   $f4, 0xF8($sp)
/* 0114 */ lwc1   $f4, 0x28($sp)
/* 0118 */ swc1   $f10, 0x28($sp)
/* 011C */ lwc1   $f10, 0x24($sp)
/* 0120 */ sb     $t1, 0xA7($sp)
/* 0124 */ sb     $t2, 0xAC($sp)
/* 0128 */ sub.s  $f4, $f4, $f10
/* 012C */ sb     $t3, 0xAE($sp)
/* 0130 */ sw     $t4, 0x60($sp)
/* 0134 */ sb     $t5, 0xAF($sp)
/* 0138 */ mul.s  $f4, $f4, $f2
/* 013C */ sw     $t6, 0x94($sp)
/* 0140 */ sb     $t7, 0xA8($sp)
/* 0144 */ sb     $t9, 0xA9($sp)
/* 0148 */ addiu  $t0, $zero, 0x89
/* 014C */ addiu  $t1, $zero, -0x3
/* 0150 */ addiu  $t2, $zero, 0xFF
/* 0154 */ add.s  $f4, $f4, $f10
/* 0158 */ addiu  $t3, $zero, 0x69
/* 015C */ addiu  $t4, $zero, 0x37
/* 0160 */ addiu  $t5, $zero, 0xFF
/* 0164 */ swc1   $f4, 0xC0($sp)
/* 0168 */ lwc1   $f4, 0x28($sp)
/* 016C */ swc1   $f6, 0x28($sp)
/* 0170 */ lwc1   $f6, 0x30($sp)
/* 0174 */ addiu  $t6, $zero, 0xFF
/* 0178 */ addiu  $t7, $zero, 0xE1
/* 017C */ sub.s  $f4, $f4, $f6
/* 0180 */ addiu  $t9, $zero, 0xFF
/* 0184 */ sw     $zero, 0x90($sp)
/* 0188 */ sw     $a1, 0x44($sp)
/* 018C */ mul.s  $f4, $f4, $f2
/* 0190 */ sb     $zero, 0xA6($sp)
/* 0194 */ swc1   $f0, 0x54($sp)
/* 0198 */ swc1   $f0, 0x58($sp)
/* 019C */ swc1   $f0, 0x5C($sp)
/* 01A0 */ sh     $zero, 0x4C($sp)
/* 01A4 */ sh     $zero, 0x4A($sp)
/* 01A8 */ add.s  $f4, $f4, $f6
/* 01AC */ sh     $zero, 0x48($sp)
/* 01B0 */ swc1   $f0, 0x64($sp)
/* 01B4 */ swc1   $f0, 0x68($sp)
/* 01B8 */ swc1   $f4, 0xD8($sp)
/* 01BC */ lwc1   $f4, 0xF8($sp)
/* 01C0 */ swc1   $f0, 0x6C($sp)
/* 01C4 */ sb     $zero, 0xAB($sp)
/* 01C8 */ sub.s  $f4, $f4, $f8
/* 01CC */ sb     $zero, 0xAD($sp)
/* 01D0 */ sh     $t0, 0xA2($sp)
/* 01D4 */ sh     $zero, 0x98($sp)
/* 01D8 */ mul.s  $f4, $f4, $f2
/* 01DC */ sh     $zero, 0x9A($sp)
/* 01E0 */ sh     $zero, 0x9C($sp)
/* 01E4 */ sh     $zero, 0x9E($sp)
/* 01E8 */ sh     $t1, 0xA0($sp)
/* 01EC */ sb     $t2, 0xB4($sp)
/* 01F0 */ sb     $t3, 0xB5($sp)
/* 01F4 */ add.s  $f4, $f4, $f8
/* 01F8 */ sb     $t4, 0xB6($sp)
/* 01FC */ sb     $t5, 0xB8($sp)
/* 0200 */ sb     $t6, 0xB9($sp)
/* 0204 */ swc1   $f4, 0xF0($sp)
/* 0208 */ lwc1   $f4, %lo(ro_4)($at)
/* 020C */ lw     $at, GOT_ro($gp)
/* 0210 */ sb     $t7, 0xBA($sp)
/* 0214 */ mul.s  $f4, $f12, $f4
/* 0218 */ sb     $t9, 0xBB($sp)
/* 021C */ sb     $zero, 0xB0($sp)
/* 0220 */ sb     $zero, 0xB1($sp)
/* 0224 */ sb     $zero, 0xB2($sp)
/* 0228 */ sb     $zero, 0xB3($sp)
/* 022C */ sh     $zero, 0xA4($sp)
/* 0230 */ add.s  $f4, $f4, $f10
/* 0234 */ lwc1   $f10, %lo(ro_8)($at)
/* 0238 */ lw     $at, GOT_ro($gp)
/* 023C */ addiu  $a0, $sp, 0x44
/* 0240 */ swc1   $f4, 0xCC($sp)
/* 0244 */ mul.s  $f4, $f14, $f10
/* 0248 */ or     $a2, $zero, $zero
/* 024C */ add.s  $f10, $f4, $f6
/* 0250 */ lwc1   $f4, %lo(ro_C)($at)
/* 0254 */ lui    $at, 0x3F80
/* 0258 */ mul.s  $f6, $f16, $f4
/* 025C */ swc1   $f10, 0xE4($sp)
/* 0260 */ lwc1   $f4, 0xCC($sp)
/* 0264 */ add.s  $f10, $f6, $f8
/* 0268 */ lwc1   $f6, 0x20($sp)
/* 026C */ sub.s  $f8, $f4, $f6
/* 0270 */ swc1   $f10, 0xFC($sp)
/* 0274 */ mul.s  $f10, $f8, $f2
/* 0278 */ lwc1   $f8, 0xE4($sp)
/* 027C */ add.s  $f4, $f10, $f6
/* 0280 */ lwc1   $f10, 0x2C($sp)
/* 0284 */ sub.s  $f6, $f8, $f10
/* 0288 */ swc1   $f4, 0xD4($sp)
/* 028C */ mul.s  $f4, $f6, $f2
/* 0290 */ lwc1   $f6, 0xFC($sp)
/* 0294 */ add.s  $f8, $f4, $f10
/* 0298 */ lwc1   $f4, 0x28($sp)
/* 029C */ sub.s  $f10, $f6, $f4
/* 02A0 */ swc1   $f8, 0xEC($sp)
/* 02A4 */ mul.s  $f8, $f10, $f2
/* 02A8 */ mtc1   $at, $f10
/* 02AC */ nop
/* 02B0 */ swc1   $f10, 0x50($sp)
/* 02B4 */ add.s  $f6, $f8, $f4
/* 02B8 */ mtc1   $at, $f8
/* 02BC */ mtc1   $at, $f4
/* 02C0 */ swc1   $f6, 0x104($sp)
/* 02C4 */ swc1   $f8, 0x7C($sp)
/* 02C8 */ swc1   $f4, 0x84($sp)
/* 02CC */ lw     $t0, 0x0($t8)
/* 02D0 */ lw     $t9, 0x8($t0)  # gDLL_projgfx[1]
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ lw     $gp, 0x18($sp)
/* 02E0 */ or     $v0, $zero, $zero
/* 02E4 */ lw     $ra, 0x1C($sp)
/* 02E8 */ addiu  $sp, $sp, 0x1C0
/* 02EC */ jr     $ra
/* 02F0 */ nop
/* 02F4 */ nop
/* 02F8 */ nop
/* 02FC */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3F28F5C3  # 0.66f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f
