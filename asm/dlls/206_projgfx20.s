# DLL 206 (id 0x2014): projgfx20 (effect script for projgfx (DLL 15))
# text 0x2F0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx20_ctor
dll_dtor   projgfx20_dtor
dll_export projgfx20_createLongBeam  # 0
dll_header_end

dll_got
got_import gDLL_projgfx, 0x10
dll_gp_relocs
    .word projgfx20_createLongBeam
dll_data_relocs
dll_got_end

dll_text

glabel projgfx20_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx20_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# straight ribbon 530 units along x
# export 0
glabel projgfx20_createLongBeam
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
/* 0058 */ or     $t7, $a3, $at
/* 005C */ lw     $at, GOT_ro($gp)
/* 0060 */ swc1   $f0, 0xC4($sp)
/* 0064 */ lwc1   $f6, 0xC4($sp)
/* 0068 */ lwc1   $f10, %lo(ro_4)($at)
/* 006C */ swc1   $f0, 0xE8($sp)
/* 0070 */ swc1   $f0, 0xDC($sp)
/* 0074 */ sub.s  $f12, $f10, $f6
/* 0078 */ swc1   $f10, 0xD0($sp)
/* 007C */ swc1   $f10, 0x20($sp)
/* 0080 */ lwc1   $f10, 0xDC($sp)
/* 0084 */ mul.s  $f8, $f12, $f18
/* 0088 */ swc1   $f6, 0x24($sp)
/* 008C */ swc1   $f0, 0x100($sp)
/* 0090 */ swc1   $f0, 0xF4($sp)
/* 0094 */ swc1   $f10, 0x30($sp)
/* 0098 */ lw     $at, GOT_ro($gp)
/* 009C */ addiu  $t9, $zero, 0xC
/* 00A0 */ add.s  $f4, $f8, $f6
/* 00A4 */ lwc1   $f8, 0xE8($sp)
/* 00A8 */ sb     $t9, 0xA9($sp)
/* 00AC */ lw     $t9, GOT_gDLL_projgfx($gp)
/* 00B0 */ sub.s  $f14, $f8, $f10
/* 00B4 */ swc1   $f4, 0xC8($sp)
/* 00B8 */ swc1   $f4, 0x28($sp)
/* 00BC */ swc1   $f8, 0x2C($sp)
/* 00C0 */ mul.s  $f6, $f14, $f18
/* 00C4 */ lwc1   $f8, 0xF4($sp)
/* 00C8 */ lwc1   $f4, 0x100($sp)
/* 00CC */ addiu  $t8, $zero, 0x2
/* 00D0 */ addiu  $t0, $zero, 0x1
/* 00D4 */ sub.s  $f16, $f4, $f8
/* 00D8 */ addiu  $t1, $zero, -0x1
/* 00DC */ addiu  $t2, $zero, 0x6
/* 00E0 */ add.s  $f6, $f6, $f10
/* 00E4 */ mul.s  $f10, $f16, $f18
/* 00E8 */ addiu  $t3, $sp, 0xC0
/* 00EC */ addiu  $t4, $zero, 0x1
/* 00F0 */ swc1   $f6, 0xE0($sp)
/* 00F4 */ addiu  $t5, $zero, 0x1
/* 00F8 */ lw     $t9, 0x0($t9)
/* 00FC */ sw     $t7, 0x8C($sp)
/* 0100 */ add.s  $f10, $f10, $f8
/* 0104 */ sb     $t8, 0xAA($sp)
/* 0108 */ sb     $t0, 0xA7($sp)
/* 010C */ sb     $t1, 0xAC($sp)
/* 0110 */ swc1   $f10, 0xF8($sp)
/* 0114 */ lwc1   $f10, 0x28($sp)
/* 0118 */ swc1   $f6, 0x28($sp)
/* 011C */ lwc1   $f6, 0x24($sp)
/* 0120 */ sb     $t2, 0xAE($sp)
/* 0124 */ sw     $t3, 0x60($sp)
/* 0128 */ sub.s  $f10, $f10, $f6
/* 012C */ sb     $t4, 0xAF($sp)
/* 0130 */ sw     $t5, 0x94($sp)
/* 0134 */ addiu  $t6, $zero, 0xFF
/* 0138 */ mul.s  $f10, $f10, $f2
/* 013C */ addiu  $t7, $zero, 0x6
/* 0140 */ addiu  $t8, $zero, 0xD9
/* 0144 */ addiu  $t0, $zero, 0xFF
/* 0148 */ addiu  $t1, $zero, 0x69
/* 014C */ addiu  $t2, $zero, 0x37
/* 0150 */ addiu  $t3, $zero, 0xFF
/* 0154 */ add.s  $f10, $f10, $f6
/* 0158 */ addiu  $t4, $zero, 0xFF
/* 015C */ addiu  $t5, $zero, 0xE1
/* 0160 */ sw     $zero, 0x90($sp)
/* 0164 */ swc1   $f10, 0xC0($sp)
/* 0168 */ lwc1   $f10, 0x28($sp)
/* 016C */ swc1   $f4, 0x28($sp)
/* 0170 */ lwc1   $f4, 0x30($sp)
/* 0174 */ sw     $a1, 0x44($sp)
/* 0178 */ sb     $zero, 0xA6($sp)
/* 017C */ sub.s  $f10, $f10, $f4
/* 0180 */ swc1   $f0, 0x54($sp)
/* 0184 */ swc1   $f0, 0x58($sp)
/* 0188 */ swc1   $f0, 0x5C($sp)
/* 018C */ mul.s  $f10, $f10, $f2
/* 0190 */ sh     $zero, 0x4C($sp)
/* 0194 */ sh     $zero, 0x4A($sp)
/* 0198 */ sh     $zero, 0x48($sp)
/* 019C */ swc1   $f0, 0x64($sp)
/* 01A0 */ swc1   $f0, 0x68($sp)
/* 01A4 */ swc1   $f0, 0x6C($sp)
/* 01A8 */ add.s  $f10, $f10, $f4
/* 01AC */ sb     $zero, 0xAB($sp)
/* 01B0 */ sb     $zero, 0xAD($sp)
/* 01B4 */ sb     $t6, 0xA8($sp)
/* 01B8 */ swc1   $f10, 0xD8($sp)
/* 01BC */ lwc1   $f10, 0xF8($sp)
/* 01C0 */ sw     $t7, 0x88($sp)
/* 01C4 */ sh     $t8, 0xA2($sp)
/* 01C8 */ sub.s  $f10, $f10, $f8
/* 01CC */ sh     $zero, 0x98($sp)
/* 01D0 */ sh     $zero, 0x9A($sp)
/* 01D4 */ sh     $zero, 0x9C($sp)
/* 01D8 */ mul.s  $f10, $f10, $f2
/* 01DC */ sb     $t0, 0xB4($sp)
/* 01E0 */ sb     $t1, 0xB5($sp)
/* 01E4 */ sb     $t2, 0xB6($sp)
/* 01E8 */ sb     $t3, 0xB8($sp)
/* 01EC */ sb     $t4, 0xB9($sp)
/* 01F0 */ sb     $t5, 0xBA($sp)
/* 01F4 */ add.s  $f10, $f10, $f8
/* 01F8 */ sb     $t6, 0xBB($sp)
/* 01FC */ sb     $zero, 0xB0($sp)
/* 0200 */ sb     $zero, 0xB1($sp)
/* 0204 */ swc1   $f10, 0xF0($sp)
/* 0208 */ lwc1   $f10, %lo(ro_8)($at)
/* 020C */ lw     $at, GOT_ro($gp)
/* 0210 */ sb     $zero, 0xB2($sp)
/* 0214 */ mul.s  $f10, $f12, $f10
/* 0218 */ sb     $zero, 0xB3($sp)
/* 021C */ sh     $zero, 0xA4($sp)
/* 0220 */ addiu  $a0, $sp, 0x44
/* 0224 */ or     $a2, $zero, $zero
/* 0228 */ add.s  $f10, $f10, $f6
/* 022C */ lwc1   $f6, %lo(ro_C)($at)
/* 0230 */ lw     $at, GOT_ro($gp)
/* 0234 */ swc1   $f10, 0xCC($sp)
/* 0238 */ mul.s  $f10, $f14, $f6
/* 023C */ add.s  $f6, $f10, $f4
/* 0240 */ lwc1   $f10, %lo(ro_10)($at)
/* 0244 */ lui    $at, 0x3F80
/* 0248 */ mul.s  $f4, $f16, $f10
/* 024C */ swc1   $f6, 0xE4($sp)
/* 0250 */ lwc1   $f10, 0xCC($sp)
/* 0254 */ add.s  $f6, $f4, $f8
/* 0258 */ lwc1   $f4, 0x20($sp)
/* 025C */ sub.s  $f8, $f10, $f4
/* 0260 */ swc1   $f6, 0xFC($sp)
/* 0264 */ mul.s  $f6, $f8, $f2
/* 0268 */ lwc1   $f8, 0xE4($sp)
/* 026C */ add.s  $f10, $f6, $f4
/* 0270 */ lwc1   $f6, 0x2C($sp)
/* 0274 */ sub.s  $f4, $f8, $f6
/* 0278 */ swc1   $f10, 0xD4($sp)
/* 027C */ mul.s  $f10, $f4, $f2
/* 0280 */ lwc1   $f4, 0xFC($sp)
/* 0284 */ add.s  $f8, $f10, $f6
/* 0288 */ lwc1   $f10, 0x28($sp)
/* 028C */ sub.s  $f6, $f4, $f10
/* 0290 */ swc1   $f8, 0xEC($sp)
/* 0294 */ mul.s  $f8, $f6, $f2
/* 0298 */ mtc1   $at, $f6
/* 029C */ nop
/* 02A0 */ swc1   $f6, 0x50($sp)
/* 02A4 */ add.s  $f4, $f8, $f10
/* 02A8 */ mtc1   $at, $f8
/* 02AC */ mtc1   $at, $f10
/* 02B0 */ swc1   $f4, 0x104($sp)
/* 02B4 */ swc1   $f8, 0x7C($sp)
/* 02B8 */ swc1   $f10, 0x84($sp)
/* 02BC */ lw     $t7, 0x0($t9)
/* 02C0 */ lw     $t9, 0x8($t7)  # gDLL_projgfx[1]
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x18($sp)
/* 02D0 */ or     $v0, $zero, $zero
/* 02D4 */ lw     $ra, 0x1C($sp)
/* 02D8 */ addiu  $sp, $sp, 0x1C0
/* 02DC */ jr     $ra
/* 02E0 */ nop
/* 02E4 */ nop
/* 02E8 */ nop
/* 02EC */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x44048000  # 530f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .word 0x3F28F5C3  # 0.66f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
