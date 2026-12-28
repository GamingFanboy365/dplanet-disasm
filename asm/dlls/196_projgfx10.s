# DLL 196 (id 0x200A): projgfx10 (effect script for projgfx (DLL 15))
# text 0x3B0, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx10_ctor
dll_dtor   projgfx10_dtor
dll_export projgfx10_createBeamToPlayer  # 0
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx10_createBeamToPlayer
dll_data_relocs
dll_got_end

dll_text

glabel projgfx10_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx10_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon that arches from the object to the player
# export 0
glabel projgfx10_createBeamToPlayer
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1C8
/* 0028 */ sw     $a1, 0x1CC($sp)
/* 002C */ or     $a1, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x1C8($sp)
/* 003C */ sw     $a3, 0x1D4($sp)
/* 0040 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0044 */ sw     $a1, 0x1C8($sp)
/* 0048 */ sw     $a2, 0x1D0($sp)
/* 004C */ jalr   $t9
/* 0050 */ nop
/* 0054 */ lw     $gp, 0x18($sp)
/* 0058 */ lw     $a1, 0x1C8($sp)
/* 005C */ bnez   $v0, .L6C
/* 0060 */ lw     $a2, 0x1D0($sp)
/* 0064 */ b      .L394
/* 0068 */ or     $v0, $zero, $zero
.L6C:
/* 006C */ lw     $t0, 0x1D4($sp)
/* 0070 */ sw     $zero, 0x98($sp)
/* 0074 */ lui    $at, 0xBF80
/* 0078 */ ori    $t1, $t0, 0x1
/* 007C */ sw     $t1, 0x94($sp)
/* 0080 */ lwc1   $f4, 0x18($a1)
/* 0084 */ lwc1   $f6, 0x18($v0)
/* 0088 */ mtc1   $at, $f0
/* 008C */ lui    $at, 0x40A0
/* 0090 */ sub.s  $f8, $f6, $f4
/* 0094 */ mtc1   $at, $f6
/* 0098 */ mtc1   $zero, $f18
/* 009C */ addiu  $t2, $zero, 0x2
/* 00A0 */ swc1   $f8, 0xD8($sp)
/* 00A4 */ lwc1   $f10, 0x1C($v0)
/* 00A8 */ lwc1   $f8, 0x1C($a1)
/* 00AC */ addiu  $t3, $zero, 0x1
/* 00B0 */ add.s  $f4, $f10, $f6
/* 00B4 */ addiu  $t4, $zero, 0xC
/* 00B8 */ addiu  $t5, $zero, -0x1
/* 00BC */ addiu  $t6, $zero, 0x6
/* 00C0 */ sub.s  $f10, $f4, $f8
/* 00C4 */ addiu  $t7, $sp, 0xC8
/* 00C8 */ addiu  $t8, $zero, 0x3
/* 00CC */ addiu  $t9, $zero, 0x1
/* 00D0 */ swc1   $f10, 0xF0($sp)
/* 00D4 */ lwc1   $f4, 0x20($a1)
/* 00D8 */ lwc1   $f6, 0x20($v0)
/* 00DC */ swc1   $f18, 0xCC($sp)
/* 00E0 */ swc1   $f10, 0x20($sp)
/* 00E4 */ sub.s  $f8, $f6, $f4
/* 00E8 */ mtc1   $at, $f6
/* 00EC */ lwc1   $f4, 0xD8($sp)
/* 00F0 */ lw     $at, GOT_ro($gp)
/* 00F4 */ swc1   $f8, 0x108($sp)
/* 00F8 */ lwc1   $f8, 0xCC($sp)
/* 00FC */ lwc1   $f10, %lo(ro_0)($at)
/* 0100 */ swc1   $f6, 0xE4($sp)
/* 0104 */ sub.s  $f2, $f4, $f8
/* 0108 */ swc1   $f6, 0x24($sp)
/* 010C */ lwc1   $f6, 0x20($sp)
/* 0110 */ swc1   $f4, 0x20($sp)
/* 0114 */ mul.s  $f10, $f2, $f10
/* 0118 */ lwc1   $f4, 0x24($sp)
/* 011C */ lui    $at, 0x41A0
/* 0120 */ swc1   $f8, 0x24($sp)
/* 0124 */ swc1   $f18, 0xFC($sp)
/* 0128 */ sub.s  $f12, $f6, $f4
/* 012C */ swc1   $f6, 0x2C($sp)
/* 0130 */ lwc1   $f6, 0xFC($sp)
/* 0134 */ add.s  $f10, $f10, $f8
/* 0138 */ mtc1   $at, $f8
/* 013C */ lw     $at, GOT_ro($gp)
/* 0140 */ swc1   $f4, 0x30($sp)
/* 0144 */ swc1   $f10, 0xD0($sp)
/* 0148 */ swc1   $f10, 0x28($sp)
/* 014C */ add.s  $f14, $f8, $f4
/* 0150 */ lwc1   $f10, 0x108($sp)
/* 0154 */ lwc1   $f8, %lo(ro_4)($at)
/* 0158 */ lw     $at, GOT_ro($gp)
/* 015C */ sub.s  $f16, $f10, $f6
/* 0160 */ mul.s  $f8, $f12, $f8
/* 0164 */ lwc1   $f6, %lo(ro_8)($at)
/* 0168 */ lwc1   $f4, 0xFC($sp)
/* 016C */ lw     $at, GOT_ro($gp)
/* 0170 */ mul.s  $f6, $f16, $f6
/* 0174 */ sb     $zero, 0xAE($sp)
/* 0178 */ sw     $zero, 0x4C($sp)
/* 017C */ addiu  $t0, $zero, 0x37
/* 0180 */ addiu  $t1, $zero, 0xC
/* 0184 */ add.s  $f8, $f8, $f14
/* 0188 */ add.s  $f6, $f6, $f4
/* 018C */ lwc1   $f4, 0x28($sp)
/* 0190 */ swc1   $f8, 0xE8($sp)
/* 0194 */ swc1   $f6, 0x100($sp)
/* 0198 */ lwc1   $f6, 0x24($sp)
/* 019C */ sub.s  $f4, $f4, $f6
/* 01A0 */ mul.s  $f4, $f4, $f0
/* 01A4 */ add.s  $f4, $f4, $f6
/* 01A8 */ swc1   $f4, 0xC8($sp)
/* 01AC */ lwc1   $f4, 0x30($sp)
/* 01B0 */ sub.s  $f8, $f8, $f4
/* 01B4 */ mul.s  $f8, $f8, $f0
/* 01B8 */ add.s  $f8, $f8, $f4
/* 01BC */ lwc1   $f4, 0x100($sp)
/* 01C0 */ swc1   $f8, 0xE0($sp)
/* 01C4 */ lwc1   $f8, 0xFC($sp)
/* 01C8 */ sub.s  $f4, $f4, $f8
/* 01CC */ mul.s  $f8, $f4, $f0
/* 01D0 */ lwc1   $f4, 0xFC($sp)
/* 01D4 */ add.s  $f8, $f8, $f4
/* 01D8 */ lwc1   $f4, %lo(ro_C)($at)
/* 01DC */ lw     $at, GOT_ro($gp)
/* 01E0 */ swc1   $f8, 0xF8($sp)
/* 01E4 */ mul.s  $f8, $f2, $f4
/* 01E8 */ add.s  $f4, $f8, $f6
/* 01EC */ lwc1   $f8, %lo(ro_10)($at)
/* 01F0 */ lw     $at, GOT_ro($gp)
/* 01F4 */ mul.s  $f6, $f12, $f8
/* 01F8 */ lwc1   $f8, %lo(ro_14)($at)
/* 01FC */ swc1   $f4, 0xD4($sp)
/* 0200 */ lui    $at, 0x3F80
/* 0204 */ add.s  $f4, $f6, $f14
/* 0208 */ mul.s  $f6, $f16, $f8
/* 020C */ swc1   $f4, 0xEC($sp)
/* 0210 */ lwc1   $f4, 0xFC($sp)
/* 0214 */ add.s  $f8, $f6, $f4
/* 0218 */ lwc1   $f4, 0x20($sp)
/* 021C */ lwc1   $f6, 0xD4($sp)
/* 0220 */ swc1   $f8, 0x104($sp)
/* 0224 */ sub.s  $f8, $f6, $f4
/* 0228 */ mul.s  $f6, $f8, $f0
/* 022C */ add.s  $f8, $f6, $f4
/* 0230 */ lwc1   $f4, 0xEC($sp)
/* 0234 */ lwc1   $f6, 0x2C($sp)
/* 0238 */ swc1   $f8, 0xDC($sp)
/* 023C */ sub.s  $f8, $f4, $f6
/* 0240 */ mul.s  $f4, $f8, $f0
/* 0244 */ add.s  $f8, $f4, $f6
/* 0248 */ lwc1   $f4, 0x104($sp)
/* 024C */ sub.s  $f6, $f4, $f10
/* 0250 */ swc1   $f8, 0xF4($sp)
/* 0254 */ mul.s  $f8, $f6, $f0
/* 0258 */ mtc1   $at, $f0
/* 025C */ add.s  $f4, $f8, $f10
/* 0260 */ beqz   $a1, .L284
/* 0264 */ swc1   $f4, 0x10C($sp)
/* 0268 */ lwc1   $f6, 0x18($a1)
/* 026C */ swc1   $f6, 0x5C($sp)
/* 0270 */ lwc1   $f8, 0x1C($a1)
/* 0274 */ swc1   $f8, 0x60($sp)
/* 0278 */ lwc1   $f10, 0x20($a1)
/* 027C */ b      .L29C
/* 0280 */ swc1   $f10, 0x64($sp)
.L284:
/* 0284 */ lwc1   $f4, 0xC($a2)
/* 0288 */ swc1   $f4, 0x5C($sp)
/* 028C */ lwc1   $f6, 0x10($a2)
/* 0290 */ swc1   $f6, 0x60($sp)
/* 0294 */ lwc1   $f8, 0x14($a2)
/* 0298 */ swc1   $f8, 0x64($sp)
.L29C:
/* 029C */ sb     $t2, 0xB2($sp)
/* 02A0 */ addiu  $t2, $zero, 0xFF
/* 02A4 */ lw     $at, GOT_ro($gp)
/* 02A8 */ sb     $t2, 0xBC($sp)
/* 02AC */ lw     $t2, GOT_gDLL_projgfx($gp)
/* 02B0 */ lwc1   $f10, %lo(ro_18)($at)
/* 02B4 */ sb     $t3, 0xAF($sp)
/* 02B8 */ lw     $t2, 0x0($t2)
/* 02BC */ sw     $t4, 0x90($sp)
/* 02C0 */ sb     $t5, 0xB4($sp)
/* 02C4 */ sb     $t6, 0xB6($sp)
/* 02C8 */ sw     $t7, 0x68($sp)
/* 02CC */ sb     $t8, 0xB7($sp)
/* 02D0 */ sw     $t9, 0x9C($sp)
/* 02D4 */ sb     $t0, 0xB0($sp)
/* 02D8 */ sb     $t1, 0xB1($sp)
/* 02DC */ addiu  $t3, $zero, 0xFF
/* 02E0 */ addiu  $t4, $zero, 0xFF
/* 02E4 */ addiu  $t5, $zero, 0xFF
/* 02E8 */ addiu  $t6, $zero, 0xFF
/* 02EC */ addiu  $t7, $zero, 0xFF
/* 02F0 */ addiu  $t8, $zero, 0xFF
/* 02F4 */ addiu  $t9, $zero, 0xFF
/* 02F8 */ addiu  $t0, $zero, -0xC
/* 02FC */ addiu  $t1, $zero, 0x15C
/* 0300 */ swc1   $f0, 0x58($sp)
/* 0304 */ sh     $zero, 0x54($sp)
/* 0308 */ sh     $zero, 0x52($sp)
/* 030C */ sh     $zero, 0x50($sp)
/* 0310 */ swc1   $f18, 0x6C($sp)
/* 0314 */ swc1   $f18, 0x70($sp)
/* 0318 */ swc1   $f18, 0x74($sp)
/* 031C */ swc1   $f0, 0x84($sp)
/* 0320 */ sb     $zero, 0xB3($sp)
/* 0324 */ sb     $zero, 0xB5($sp)
/* 0328 */ sh     $zero, 0xA0($sp)
/* 032C */ sh     $zero, 0xA2($sp)
/* 0330 */ sh     $zero, 0xA4($sp)
/* 0334 */ sb     $t3, 0xBD($sp)
/* 0338 */ sb     $t4, 0xBE($sp)
/* 033C */ sb     $t5, 0xBF($sp)
/* 0340 */ sb     $t6, 0xC0($sp)
/* 0344 */ sb     $t7, 0xC1($sp)
/* 0348 */ sb     $t8, 0xC2($sp)
/* 034C */ sb     $t9, 0xC3($sp)
/* 0350 */ sh     $t0, 0xA6($sp)
/* 0354 */ sh     $zero, 0xA8($sp)
/* 0358 */ sb     $zero, 0xB8($sp)
/* 035C */ sb     $zero, 0xB9($sp)
/* 0360 */ sb     $zero, 0xBA($sp)
/* 0364 */ sb     $zero, 0xBB($sp)
/* 0368 */ sh     $t1, 0xAA($sp)
/* 036C */ sh     $zero, 0xAC($sp)
/* 0370 */ swc1   $f10, 0x8C($sp)
/* 0374 */ lw     $t3, 0x0($t2)
/* 0378 */ addiu  $a0, $sp, 0x4C
/* 037C */ or     $a2, $zero, $zero
/* 0380 */ lw     $t9, 0x8($t3)  # gDLL_projgfx[1]
/* 0384 */ jalr   $t9
/* 0388 */ nop
/* 038C */ lw     $gp, 0x18($sp)
/* 0390 */ or     $v0, $zero, $zero
.L394:
/* 0394 */ lw     $ra, 0x1C($sp)
/* 0398 */ addiu  $sp, $sp, 0x1C8
/* 039C */ jr     $ra
/* 03A0 */ nop
/* 03A4 */ nop
/* 03A8 */ nop
/* 03AC */ nop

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
ro_18:
    .word 0x3F4CCCCD  # 0.8f
    .word 0x00000000
