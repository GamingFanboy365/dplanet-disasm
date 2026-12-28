# DLL 195 (id 0x2009): projgfx09 (effect script for projgfx (DLL 15))
# text 0x320, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx09_ctor
dll_dtor   projgfx09_dtor
dll_export projgfx09_createRisingSpiral  # 0
dll_header_end

dll_got
got_import gDLL_projgfx, 0x10
dll_gp_relocs
    .word projgfx09_createRisingSpiral
dll_data_relocs
dll_got_end

dll_text

glabel projgfx09_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx09_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon through 8 points on a spiral of radius 20 and height 80 around the object
# export 0
glabel projgfx09_createRisingSpiral
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x41A0
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0xBF80
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lui    $at, 0x4270
/* 0038 */ addiu  $sp, $sp, -0x1A8
/* 003C */ mtc1   $at, $f14
/* 0040 */ lui    $at, 0x3F80
/* 0044 */ sw     $s0, 0x14($sp)
/* 0048 */ mtc1   $at, $f16
/* 004C */ mtc1   $zero, $f0
/* 0050 */ or     $s0, $a0, $zero
/* 0054 */ sw     $ra, 0x1C($sp)
/* 0058 */ sw     $gp, 0x18($sp)
/* 005C */ sw     $a2, 0x1B0($sp)
/* 0060 */ lui    $at, 0x400
/* 0064 */ ori    $at, $at, 0x81
/* 0068 */ or     $t6, $a3, $at
/* 006C */ lui    $at, 0xC1A0
/* 0070 */ mtc1   $at, $f4
/* 0074 */ lui    $at, 0x4120
/* 0078 */ mtc1   $at, $f6
/* 007C */ lui    $at, 0xC1A0
/* 0080 */ mtc1   $at, $f8
/* 0084 */ lui    $at, 0x41F0
/* 0088 */ mtc1   $at, $f10
/* 008C */ lui    $at, 0x4220
/* 0090 */ mtc1   $at, $f18
/* 0094 */ lui    $at, 0xC1A0
/* 0098 */ swc1   $f4, 0xF8($sp)
/* 009C */ mtc1   $at, $f4
/* 00A0 */ lui    $at, 0x4248
/* 00A4 */ swc1   $f6, 0xD4($sp)
/* 00A8 */ mtc1   $at, $f6
/* 00AC */ lui    $at, 0xC1A0
/* 00B0 */ swc1   $f8, 0xB4($sp)
/* 00B4 */ mtc1   $at, $f8
/* 00B8 */ swc1   $f0, 0xC8($sp)
/* 00BC */ swc1   $f4, 0x108($sp)
/* 00C0 */ lwc1   $f4, 0xC8($sp)
/* 00C4 */ lui    $at, 0x42A0
/* 00C8 */ swc1   $f10, 0xDC($sp)
/* 00CC */ mtc1   $at, $f10
/* 00D0 */ lui    $at, 0xC1A0
/* 00D4 */ swc1   $f18, 0xE0($sp)
/* 00D8 */ swc1   $f6, 0xE4($sp)
/* 00DC */ sub.s  $f6, $f8, $f4
/* 00E0 */ mtc1   $at, $f18
/* 00E4 */ swc1   $f8, 0xC4($sp)
/* 00E8 */ lwc1   $f8, 0xC8($sp)
/* 00EC */ swc1   $f18, 0x118($sp)
/* 00F0 */ mul.s  $f18, $f6, $f12
/* 00F4 */ swc1   $f14, 0xEC($sp)
/* 00F8 */ lwc1   $f6, 0xEC($sp)
/* 00FC */ swc1   $f0, 0x114($sp)
/* 0100 */ swc1   $f10, 0xF0($sp)
/* 0104 */ sw     $t6, 0x6C($sp)
/* 0108 */ sw     $zero, 0x70($sp)
/* 010C */ add.s  $f4, $f18, $f8
/* 0110 */ swc1   $f0, 0xA8($sp)
/* 0114 */ swc1   $f0, 0xD0($sp)
/* 0118 */ sub.s  $f18, $f6, $f10
/* 011C */ lwc1   $f6, 0x114($sp)
/* 0120 */ swc1   $f4, 0xCC($sp)
/* 0124 */ swc1   $f2, 0xAC($sp)
/* 0128 */ mul.s  $f8, $f18, $f12
/* 012C */ lwc1   $f18, 0x118($sp)
/* 0130 */ swc1   $f0, 0xFC($sp)
/* 0134 */ swc1   $f0, 0xB0($sp)
/* 0138 */ swc1   $f2, 0xD8($sp)
/* 013C */ swc1   $f2, 0x100($sp)
/* 0140 */ swc1   $f0, 0x104($sp)
/* 0144 */ add.s  $f4, $f8, $f10
/* 0148 */ swc1   $f0, 0xB8($sp)
/* 014C */ swc1   $f2, 0xBC($sp)
/* 0150 */ sub.s  $f8, $f6, $f18
/* 0154 */ swc1   $f4, 0xF4($sp)
/* 0158 */ lwc1   $f4, 0x118($sp)
/* 015C */ swc1   $f0, 0x10C($sp)
/* 0160 */ mul.s  $f10, $f8, $f12
/* 0164 */ swc1   $f0, 0xC0($sp)
/* 0168 */ swc1   $f14, 0xE8($sp)
/* 016C */ swc1   $f2, 0x110($sp)
/* 0170 */ sb     $zero, 0x86($sp)
/* 0174 */ sw     $zero, 0x24($sp)
/* 0178 */ addiu  $t0, $zero, 0x1
/* 017C */ add.s  $f6, $f10, $f4
/* 0180 */ addiu  $t1, $zero, 0x28
/* 0184 */ addiu  $t2, $zero, -0x1
/* 0188 */ addiu  $t3, $zero, 0xA
/* 018C */ swc1   $f6, 0x11C($sp)
/* 0190 */ lwc1   $f18, 0x18($s0)
/* 0194 */ addiu  $t4, $sp, 0xA8
/* 0198 */ addiu  $t5, $zero, 0x3
/* 019C */ swc1   $f18, 0x34($sp)
/* 01A0 */ lwc1   $f8, 0x1C($s0)
/* 01A4 */ addiu  $t6, $zero, 0x2
/* 01A8 */ addiu  $at, $zero, 0x1
/* 01AC */ swc1   $f8, 0x38($sp)
/* 01B0 */ lwc1   $f10, 0x20($s0)
/* 01B4 */ swc1   $f16, 0x30($sp)
/* 01B8 */ swc1   $f10, 0x3C($sp)
/* 01BC */ lh     $t7, 0x4($s0)
/* 01C0 */ sh     $t7, 0x2C($sp)
/* 01C4 */ lh     $t8, 0x2($s0)
/* 01C8 */ sh     $t8, 0x2A($sp)
/* 01CC */ lh     $t9, 0x0($s0)
/* 01D0 */ swc1   $f0, 0x4C($sp)
/* 01D4 */ swc1   $f0, 0x48($sp)
/* 01D8 */ swc1   $f0, 0x44($sp)
/* 01DC */ swc1   $f16, 0x5C($sp)
/* 01E0 */ sb     $t0, 0x87($sp)
/* 01E4 */ sw     $t1, 0x68($sp)
/* 01E8 */ sb     $zero, 0x8B($sp)
/* 01EC */ sb     $t2, 0x8C($sp)
/* 01F0 */ sb     $zero, 0x8D($sp)
/* 01F4 */ sb     $t3, 0x8E($sp)
/* 01F8 */ sw     $t4, 0x40($sp)
/* 01FC */ sb     $t5, 0x8F($sp)
/* 0200 */ bnez   $a1, .L210
/* 0204 */ sh     $t9, 0x28($sp)
/* 0208 */ b      .L21C
/* 020C */ sb     $t6, 0x8A($sp)
.L210:
/* 0210 */ bne    $a1, $at, .L21C
/* 0214 */ addiu  $t7, $zero, 0x1
/* 0218 */ sb     $t7, 0x8A($sp)
.L21C:
/* 021C */ lw     $at, GOT_ro($gp)
/* 0220 */ addiu  $t8, $zero, 0x1
/* 0224 */ sw     $t8, 0x74($sp)
/* 0228 */ lwc1   $f4, %lo(ro_0)($at)
/* 022C */ addiu  $t9, $zero, 0x9B
/* 0230 */ addiu  $t0, $zero, 0x1E
/* 0234 */ addiu  $t1, $zero, 0xFF
/* 0238 */ addiu  $t2, $zero, 0xFF
/* 023C */ addiu  $t3, $zero, 0xFF
/* 0240 */ addiu  $t4, $zero, 0xFF
/* 0244 */ addiu  $t5, $zero, 0xFF
/* 0248 */ addiu  $t6, $zero, 0xFF
/* 024C */ addiu  $t7, $zero, 0xFF
/* 0250 */ addiu  $t8, $zero, 0xFF
/* 0254 */ sb     $t9, 0x88($sp)
/* 0258 */ sb     $t0, 0x89($sp)
/* 025C */ sh     $zero, 0x78($sp)
/* 0260 */ sh     $zero, 0x7A($sp)
/* 0264 */ sh     $zero, 0x7C($sp)
/* 0268 */ sb     $t1, 0x94($sp)
/* 026C */ sb     $t2, 0x95($sp)
/* 0270 */ sb     $t3, 0x96($sp)
/* 0274 */ sb     $t4, 0x97($sp)
/* 0278 */ sb     $t5, 0x98($sp)
/* 027C */ sb     $t6, 0x99($sp)
/* 0280 */ sb     $t7, 0x9A($sp)
/* 0284 */ sb     $t8, 0x9B($sp)
/* 0288 */ bnez   $a1, .L2A4
/* 028C */ swc1   $f4, 0x64($sp)
/* 0290 */ addiu  $t9, $zero, 0x6
/* 0294 */ addiu  $t0, $zero, -0x2
/* 0298 */ sh     $t9, 0x7E($sp)
/* 029C */ b      .L2BC
/* 02A0 */ sh     $t0, 0x80($sp)
.L2A4:
/* 02A4 */ addiu  $at, $zero, 0x1
/* 02A8 */ bne    $a1, $at, .L2BC
/* 02AC */ addiu  $t1, $zero, 0x2
/* 02B0 */ addiu  $t2, $zero, -0x2
/* 02B4 */ sh     $t1, 0x7E($sp)
/* 02B8 */ sh     $t2, 0x80($sp)
.L2BC:
/* 02BC */ lw     $t4, GOT_gDLL_projgfx($gp)
/* 02C0 */ addiu  $t3, $zero, 0x15C
/* 02C4 */ sb     $zero, 0x90($sp)
/* 02C8 */ lw     $t4, 0x0($t4)
/* 02CC */ sb     $zero, 0x91($sp)
/* 02D0 */ sb     $zero, 0x92($sp)
/* 02D4 */ sb     $zero, 0x93($sp)
/* 02D8 */ sh     $t3, 0x82($sp)
/* 02DC */ sh     $zero, 0x84($sp)
/* 02E0 */ lw     $t5, 0x0($t4)
/* 02E4 */ addiu  $a0, $sp, 0x24
/* 02E8 */ or     $a1, $s0, $zero
/* 02EC */ lw     $t9, 0x8($t5)  # gDLL_projgfx[1]
/* 02F0 */ or     $a2, $zero, $zero
/* 02F4 */ jalr   $t9
/* 02F8 */ nop
/* 02FC */ lw     $gp, 0x18($sp)
/* 0300 */ or     $v0, $zero, $zero
/* 0304 */ lw     $ra, 0x1C($sp)
/* 0308 */ lw     $s0, 0x14($sp)
/* 030C */ addiu  $sp, $sp, 0x1A8
/* 0310 */ jr     $ra
/* 0314 */ nop
/* 0318 */ nop
/* 031C */ nop

dll_rodata
ro_0:
    .word 0x3EB33333  # 0.35f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
