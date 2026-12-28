# DLL 193 (id 0x2007): projgfx07 (effect script for projgfx (DLL 15))
# text 0x3D0, rodata 0x10, data 0x20, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   projgfx07_ctor
dll_dtor   projgfx07_dtor
dll_export projgfx07_createLaserShot  # 0
dll_header_end

dll_got
got_import gDLL_projgfx, 0x10
dll_gp_relocs
    .word projgfx07_createLaserShot
dll_data_relocs
dll_got_end

dll_text

glabel projgfx07_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx07_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# straight ribbon from point arg2 to point arg6 with particles; fired by the robots
# export 0
glabel projgfx07_createLaserShot
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x208
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ lw     $t6, GOT_data($gp)
/* 003C */ addiu  $t8, $sp, 0x70
/* 0040 */ addiu  $t6, $t6, %lo(data_0)
/* 0044 */ lw     $at, 0x0($t6)
/* 0048 */ lw     $t1, 0x4($t6)
/* 004C */ sw     $at, 0x0($t8)
/* 0050 */ lw     $at, 0x8($t6)
/* 0054 */ sw     $t1, 0x4($t8)
/* 0058 */ lw     $t1, 0xC($t6)
/* 005C */ sw     $at, 0x8($t8)
/* 0060 */ lw     $at, 0x10($t6)
/* 0064 */ sw     $t1, 0xC($t8)
/* 0068 */ lw     $t1, 0x14($t6)
/* 006C */ sw     $at, 0x10($t8)
/* 0070 */ lui    $at, 0x440
/* 0074 */ ori    $at, $at, 0x4001
/* 0078 */ or     $t2, $a3, $at
/* 007C */ sw     $t1, 0x14($t8)
/* 0080 */ sw     $t2, 0xD4($sp)
/* 0084 */ bnez   $s0, .L94
/* 0088 */ sw     $zero, 0xD8($sp)
/* 008C */ b      .L3B0
/* 0090 */ or     $v0, $zero, $zero
.L94:
/* 0094 */ lwc1   $f8, 0xC($a2)
/* 0098 */ lwc1   $f6, 0x18($s0)
/* 009C */ lw     $v0, 0x220($sp)
/* 00A0 */ lui    $at, 0xBF80
/* 00A4 */ sub.s  $f4, $f8, $f6
/* 00A8 */ mtc1   $at, $f0
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ addiu  $t3, $zero, 0x2
/* 00B4 */ swc1   $f4, 0x10C($sp)
/* 00B8 */ lwc1   $f8, 0x1C($s0)
/* 00BC */ lwc1   $f10, 0x10($a2)
/* 00C0 */ lwc1   $f16, %lo(ro_0)($at)
/* 00C4 */ lw     $at, GOT_ro($gp)
/* 00C8 */ sub.s  $f6, $f10, $f8
/* 00CC */ addiu  $t4, $zero, 0x1
/* 00D0 */ lwc1   $f18, %lo(ro_4)($at)
/* 00D4 */ lui    $at, 0x3F80
/* 00D8 */ swc1   $f6, 0x124($sp)
/* 00DC */ lwc1   $f10, 0x20($s0)
/* 00E0 */ lwc1   $f4, 0x14($a2)
/* 00E4 */ addiu  $t5, $zero, 0xA
/* 00E8 */ addiu  $t9, $zero, -0x1
/* 00EC */ sub.s  $f8, $f4, $f10
/* 00F0 */ addiu  $t0, $zero, 0x6
/* 00F4 */ addiu  $t7, $sp, 0x108
/* 00F8 */ addiu  $t8, $zero, 0x3
/* 00FC */ swc1   $f8, 0x13C($sp)
/* 0100 */ lwc1   $f4, 0x18($s0)
/* 0104 */ lwc1   $f6, 0xC($v0)
/* 0108 */ addiu  $t6, $zero, 0x4
/* 010C */ addiu  $t1, $zero, 0x7D
/* 0110 */ sub.s  $f10, $f6, $f4
/* 0114 */ addiu  $t2, $zero, 0x4
/* 0118 */ swc1   $f10, 0x118($sp)
/* 011C */ lwc1   $f6, 0x1C($s0)
/* 0120 */ lwc1   $f8, 0x10($v0)
/* 0124 */ sub.s  $f4, $f8, $f6
/* 0128 */ swc1   $f4, 0x130($sp)
/* 012C */ lwc1   $f8, 0x20($s0)
/* 0130 */ lwc1   $f10, 0x14($v0)
/* 0134 */ lwc1   $f4, 0x118($sp)
/* 0138 */ sb     $zero, 0xEE($sp)
/* 013C */ sub.s  $f6, $f10, $f8
/* 0140 */ lwc1   $f10, 0x10C($sp)
/* 0144 */ swc1   $f4, 0x20($sp)
/* 0148 */ sw     $zero, 0x8C($sp)
/* 014C */ sub.s  $f2, $f4, $f10
/* 0150 */ swc1   $f6, 0x148($sp)
/* 0154 */ lwc1   $f4, 0x124($sp)
/* 0158 */ swc1   $f10, 0x24($sp)
/* 015C */ mul.s  $f8, $f2, $f16
/* 0160 */ swc1   $f4, 0x30($sp)
/* 0164 */ add.s  $f6, $f8, $f10
/* 0168 */ lwc1   $f8, 0x130($sp)
/* 016C */ sub.s  $f12, $f8, $f4
/* 0170 */ swc1   $f6, 0x110($sp)
/* 0174 */ swc1   $f6, 0x28($sp)
/* 0178 */ lwc1   $f6, 0x148($sp)
/* 017C */ mul.s  $f10, $f12, $f16
/* 0180 */ swc1   $f8, 0x2C($sp)
/* 0184 */ lwc1   $f8, 0x13C($sp)
/* 0188 */ sub.s  $f14, $f6, $f8
/* 018C */ add.s  $f10, $f10, $f4
/* 0190 */ mul.s  $f4, $f14, $f16
/* 0194 */ swc1   $f10, 0x128($sp)
/* 0198 */ swc1   $f10, 0x34($sp)
/* 019C */ lwc1   $f10, 0x28($sp)
/* 01A0 */ swc1   $f6, 0x28($sp)
/* 01A4 */ lwc1   $f6, 0x24($sp)
/* 01A8 */ add.s  $f4, $f4, $f8
/* 01AC */ sub.s  $f10, $f10, $f6
/* 01B0 */ swc1   $f4, 0x140($sp)
/* 01B4 */ mul.s  $f10, $f10, $f0
/* 01B8 */ add.s  $f10, $f10, $f6
/* 01BC */ swc1   $f10, 0x108($sp)
/* 01C0 */ lwc1   $f10, 0x34($sp)
/* 01C4 */ swc1   $f8, 0x34($sp)
/* 01C8 */ lwc1   $f8, 0x30($sp)
/* 01CC */ sub.s  $f10, $f10, $f8
/* 01D0 */ mul.s  $f10, $f10, $f0
/* 01D4 */ add.s  $f10, $f10, $f8
/* 01D8 */ swc1   $f10, 0x120($sp)
/* 01DC */ lwc1   $f10, 0x34($sp)
/* 01E0 */ sub.s  $f4, $f4, $f10
/* 01E4 */ mul.s  $f4, $f4, $f0
/* 01E8 */ add.s  $f4, $f4, $f10
/* 01EC */ swc1   $f4, 0x138($sp)
/* 01F0 */ mul.s  $f4, $f2, $f18
/* 01F4 */ add.s  $f4, $f4, $f6
/* 01F8 */ mul.s  $f6, $f12, $f18
/* 01FC */ swc1   $f4, 0x114($sp)
/* 0200 */ add.s  $f4, $f6, $f8
/* 0204 */ mul.s  $f6, $f14, $f18
/* 0208 */ swc1   $f4, 0x12C($sp)
/* 020C */ lwc1   $f4, 0x114($sp)
/* 0210 */ add.s  $f8, $f6, $f10
/* 0214 */ lwc1   $f6, 0x20($sp)
/* 0218 */ sub.s  $f10, $f4, $f6
/* 021C */ swc1   $f8, 0x144($sp)
/* 0220 */ mul.s  $f8, $f10, $f0
/* 0224 */ lwc1   $f10, 0x12C($sp)
/* 0228 */ add.s  $f4, $f8, $f6
/* 022C */ lwc1   $f8, 0x2C($sp)
/* 0230 */ sub.s  $f6, $f10, $f8
/* 0234 */ swc1   $f4, 0x11C($sp)
/* 0238 */ mul.s  $f4, $f6, $f0
/* 023C */ lwc1   $f6, 0x144($sp)
/* 0240 */ add.s  $f10, $f4, $f8
/* 0244 */ lwc1   $f4, 0x28($sp)
/* 0248 */ sub.s  $f8, $f6, $f4
/* 024C */ swc1   $f10, 0x134($sp)
/* 0250 */ mul.s  $f10, $f8, $f0
/* 0254 */ add.s  $f6, $f10, $f4
/* 0258 */ swc1   $f6, 0x14C($sp)
/* 025C */ lwc1   $f8, 0x18($s0)
/* 0260 */ mtc1   $at, $f6
/* 0264 */ swc1   $f8, 0x9C($sp)
/* 0268 */ lwc1   $f10, 0x1C($s0)
/* 026C */ mtc1   $zero, $f8
/* 0270 */ swc1   $f10, 0xA0($sp)
/* 0274 */ lwc1   $f4, 0x20($s0)
/* 0278 */ swc1   $f6, 0x98($sp)
/* 027C */ mtc1   $at, $f6
/* 0280 */ swc1   $f4, 0xA4($sp)
/* 0284 */ mtc1   $zero, $f4
/* 0288 */ mtc1   $zero, $f10
/* 028C */ addiu  $at, $zero, 0x1
/* 0290 */ sh     $zero, 0x94($sp)
/* 0294 */ sh     $zero, 0x92($sp)
/* 0298 */ sh     $zero, 0x90($sp)
/* 029C */ sb     $t3, 0xF2($sp)
/* 02A0 */ sb     $t4, 0xEF($sp)
/* 02A4 */ sw     $t5, 0xD0($sp)
/* 02A8 */ sb     $zero, 0xF3($sp)
/* 02AC */ sb     $t9, 0xF4($sp)
/* 02B0 */ sb     $zero, 0xF5($sp)
/* 02B4 */ sb     $t0, 0xF6($sp)
/* 02B8 */ sw     $t7, 0xA8($sp)
/* 02BC */ sb     $t8, 0xF7($sp)
/* 02C0 */ swc1   $f8, 0xAC($sp)
/* 02C4 */ swc1   $f6, 0xC4($sp)
/* 02C8 */ swc1   $f4, 0xB4($sp)
/* 02CC */ bne    $a1, $at, .L2F0
/* 02D0 */ swc1   $f10, 0xB0($sp)
/* 02D4 */ lui    $at, 0x4080
/* 02D8 */ mtc1   $at, $f8
/* 02DC */ sw     $t6, 0xDC($sp)
/* 02E0 */ sb     $t1, 0xF0($sp)
/* 02E4 */ sb     $t2, 0xF1($sp)
/* 02E8 */ b      .L314
/* 02EC */ swc1   $f8, 0xCC($sp)
.L2F0:
/* 02F0 */ lui    $at, 0x4080
/* 02F4 */ mtc1   $at, $f10
/* 02F8 */ addiu  $t3, $zero, 0x1
/* 02FC */ addiu  $t4, $zero, 0x7D
/* 0300 */ addiu  $t5, $zero, 0x4
/* 0304 */ sw     $t3, 0xDC($sp)
/* 0308 */ sb     $t4, 0xF0($sp)
/* 030C */ sb     $t5, 0xF1($sp)
/* 0310 */ swc1   $f10, 0xCC($sp)
.L314:
/* 0314 */ addiu  $t9, $zero, 0xFF
/* 0318 */ sb     $t9, 0xFC($sp)
/* 031C */ lw     $t9, GOT_gDLL_projgfx($gp)
/* 0320 */ addiu  $t0, $zero, 0xFF
/* 0324 */ addiu  $t7, $zero, 0xFF
/* 0328 */ lw     $t9, 0x0($t9)
/* 032C */ addiu  $t8, $zero, 0xFF
/* 0330 */ addiu  $t6, $zero, 0xFF
/* 0334 */ addiu  $t1, $zero, 0xFF
/* 0338 */ addiu  $t2, $zero, 0xFF
/* 033C */ addiu  $t3, $zero, 0x87
/* 0340 */ addiu  $t4, $zero, 0x4
/* 0344 */ addiu  $t5, $zero, 0x16B
/* 0348 */ sh     $zero, 0xE0($sp)
/* 034C */ sh     $zero, 0xE2($sp)
/* 0350 */ sh     $zero, 0xE4($sp)
/* 0354 */ sh     $zero, 0xE6($sp)
/* 0358 */ sh     $zero, 0xE8($sp)
/* 035C */ sb     $t0, 0xFD($sp)
/* 0360 */ sb     $t7, 0xFE($sp)
/* 0364 */ sb     $t8, 0x100($sp)
/* 0368 */ sb     $t6, 0x101($sp)
/* 036C */ sb     $t1, 0x102($sp)
/* 0370 */ sb     $t2, 0x103($sp)
/* 0374 */ sb     $t3, 0xF8($sp)
/* 0378 */ sb     $t4, 0xF9($sp)
/* 037C */ sb     $zero, 0xFA($sp)
/* 0380 */ sb     $zero, 0xFB($sp)
/* 0384 */ sh     $t5, 0xEA($sp)
/* 0388 */ sh     $zero, 0xEC($sp)
/* 038C */ lw     $t0, 0x0($t9)
/* 0390 */ addiu  $a0, $sp, 0x8C
/* 0394 */ or     $a1, $s0, $zero
/* 0398 */ lw     $t9, 0x8($t0)  # gDLL_projgfx[1]
/* 039C */ or     $a2, $zero, $zero
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ lw     $gp, 0x18($sp)
/* 03AC */ or     $v0, $zero, $zero
.L3B0:
/* 03B0 */ lw     $ra, 0x1C($sp)
/* 03B4 */ lw     $s0, 0x14($sp)
/* 03B8 */ addiu  $sp, $sp, 0x208
/* 03BC */ jr     $ra
/* 03C0 */ nop
/* 03C4 */ nop
/* 03C8 */ nop
/* 03CC */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3F28F5C3  # 0.66f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
