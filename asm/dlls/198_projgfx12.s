# DLL 198 (id 0x200C): projgfx12 (effect script for projgfx (DLL 15))
# text 0x2D0, rodata 0x0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx12_ctor
dll_dtor   projgfx12_dtor
dll_export projgfx12_createRisingSpiral  # 0
dll_header_end

dll_got
got_import gDLL_projgfx, 0x10
dll_gp_relocs
    .word projgfx12_createRisingSpiral
dll_data_relocs
dll_got_end

dll_text

glabel projgfx12_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx12_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# as projgfx09, but tied to the object and with texture 0x89
# export 0
glabel projgfx12_createRisingSpiral
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1A8
/* 0028 */ lui    $at, 0x41A0
/* 002C */ mtc1   $at, $f2
/* 0030 */ lui    $at, 0xBF80
/* 0034 */ mtc1   $at, $f18
/* 0038 */ mtc1   $zero, $f0
/* 003C */ sw     $ra, 0x1C($sp)
/* 0040 */ sw     $gp, 0x18($sp)
/* 0044 */ sw     $a0, 0x1A8($sp)
/* 0048 */ sw     $a2, 0x1B0($sp)
/* 004C */ lui    $at, 0x400
/* 0050 */ ori    $at, $at, 0x80
/* 0054 */ or     $t6, $a3, $at
/* 0058 */ lui    $at, 0x4120
/* 005C */ mtc1   $at, $f4
/* 0060 */ lui    $at, 0x42A0
/* 0064 */ mtc1   $at, $f14
/* 0068 */ lui    $at, 0xC1A0
/* 006C */ mtc1   $at, $f16
/* 0070 */ mtc1   $at, $f6
/* 0074 */ mtc1   $at, $f8
/* 0078 */ lui    $at, 0x41F0
/* 007C */ mtc1   $at, $f10
/* 0080 */ lui    $at, 0x4220
/* 0084 */ swc1   $f4, 0xD4($sp)
/* 0088 */ mtc1   $at, $f4
/* 008C */ lui    $at, 0x4248
/* 0090 */ swc1   $f6, 0xF8($sp)
/* 0094 */ mtc1   $at, $f6
/* 0098 */ lui    $at, 0x4270
/* 009C */ swc1   $f8, 0xB4($sp)
/* 00A0 */ mtc1   $at, $f8
/* 00A4 */ lui    $at, 0xC1A0
/* 00A8 */ swc1   $f4, 0xE0($sp)
/* 00AC */ mtc1   $at, $f4
/* 00B0 */ swc1   $f10, 0xDC($sp)
/* 00B4 */ mtc1   $at, $f10
/* 00B8 */ swc1   $f8, 0xE8($sp)
/* 00BC */ sub.s  $f8, $f4, $f0
/* 00C0 */ lui    $at, 0x4270
/* 00C4 */ swc1   $f6, 0xE4($sp)
/* 00C8 */ mtc1   $at, $f6
/* 00CC */ swc1   $f10, 0x108($sp)
/* 00D0 */ mul.s  $f10, $f8, $f18
/* 00D4 */ swc1   $f4, 0xC4($sp)
/* 00D8 */ swc1   $f6, 0xEC($sp)
/* 00DC */ lwc1   $f4, 0xEC($sp)
/* 00E0 */ swc1   $f0, 0x114($sp)
/* 00E4 */ lui    $at, 0x3F80
/* 00E8 */ sub.s  $f8, $f4, $f14
/* 00EC */ lwc1   $f4, 0x114($sp)
/* 00F0 */ lw     $t7, 0x1A8($sp)
/* 00F4 */ add.s  $f6, $f10, $f0
/* 00F8 */ mul.s  $f10, $f8, $f18
/* 00FC */ addiu  $t8, $zero, 0x1
/* 0100 */ sub.s  $f8, $f4, $f16
/* 0104 */ swc1   $f6, 0xCC($sp)
/* 0108 */ mtc1   $at, $f4
/* 010C */ addiu  $t9, $zero, 0x28
/* 0110 */ addiu  $t0, $zero, -0x1
/* 0114 */ add.s  $f6, $f10, $f14
/* 0118 */ mul.s  $f10, $f8, $f18
/* 011C */ addiu  $t1, $zero, 0xA
/* 0120 */ addiu  $t2, $sp, 0xA8
/* 0124 */ swc1   $f6, 0xF4($sp)
/* 0128 */ addiu  $t3, $zero, 0x3
/* 012C */ sw     $t6, 0x6C($sp)
/* 0130 */ sw     $zero, 0x70($sp)
/* 0134 */ add.s  $f6, $f10, $f16
/* 0138 */ swc1   $f2, 0xAC($sp)
/* 013C */ swc1   $f0, 0xFC($sp)
/* 0140 */ swc1   $f0, 0xB0($sp)
/* 0144 */ swc1   $f2, 0xD8($sp)
/* 0148 */ swc1   $f2, 0x100($sp)
/* 014C */ swc1   $f0, 0xA8($sp)
/* 0150 */ swc1   $f0, 0xD0($sp)
/* 0154 */ swc1   $f0, 0xB8($sp)
/* 0158 */ swc1   $f2, 0xBC($sp)
/* 015C */ swc1   $f0, 0xC0($sp)
/* 0160 */ swc1   $f0, 0x104($sp)
/* 0164 */ swc1   $f0, 0x10C($sp)
/* 0168 */ swc1   $f2, 0x110($sp)
/* 016C */ swc1   $f6, 0x11C($sp)
/* 0170 */ sb     $zero, 0x86($sp)
/* 0174 */ swc1   $f0, 0x44($sp)
/* 0178 */ swc1   $f0, 0x48($sp)
/* 017C */ swc1   $f0, 0x4C($sp)
/* 0180 */ sb     $t8, 0x87($sp)
/* 0184 */ sw     $t9, 0x68($sp)
/* 0188 */ sb     $zero, 0x8B($sp)
/* 018C */ sb     $t0, 0x8C($sp)
/* 0190 */ sb     $zero, 0x8D($sp)
/* 0194 */ sb     $t1, 0x8E($sp)
/* 0198 */ sw     $t2, 0x40($sp)
/* 019C */ sb     $t3, 0x8F($sp)
/* 01A0 */ swc1   $f0, 0xC8($sp)
/* 01A4 */ swc1   $f14, 0xF0($sp)
/* 01A8 */ swc1   $f16, 0x118($sp)
/* 01AC */ sw     $t7, 0x24($sp)
/* 01B0 */ bnez   $a1, .L1C4
/* 01B4 */ swc1   $f4, 0x5C($sp)
/* 01B8 */ addiu  $t4, $zero, 0x2
/* 01BC */ b      .L1D4
/* 01C0 */ sb     $t4, 0x8A($sp)
.L1C4:
/* 01C4 */ addiu  $at, $zero, 0x1
/* 01C8 */ bne    $a1, $at, .L1D4
/* 01CC */ addiu  $t5, $zero, 0x1
/* 01D0 */ sb     $t5, 0x8A($sp)
.L1D4:
/* 01D4 */ addiu  $t6, $zero, 0x1
/* 01D8 */ lui    $at, 0x3F80
/* 01DC */ mtc1   $at, $f8
/* 01E0 */ sw     $t6, 0x74($sp)
/* 01E4 */ addiu  $t7, $zero, 0x9B
/* 01E8 */ addiu  $t8, $zero, 0x1E
/* 01EC */ addiu  $t9, $zero, 0xFF
/* 01F0 */ addiu  $t0, $zero, 0xFF
/* 01F4 */ addiu  $t1, $zero, 0xFF
/* 01F8 */ addiu  $t2, $zero, 0xFF
/* 01FC */ addiu  $t3, $zero, 0xFF
/* 0200 */ addiu  $t4, $zero, 0xFF
/* 0204 */ addiu  $t5, $zero, 0xFF
/* 0208 */ addiu  $t6, $zero, 0xFF
/* 020C */ sb     $t7, 0x88($sp)
/* 0210 */ sb     $t8, 0x89($sp)
/* 0214 */ sh     $zero, 0x78($sp)
/* 0218 */ sh     $zero, 0x7A($sp)
/* 021C */ sh     $zero, 0x7C($sp)
/* 0220 */ sb     $t9, 0x94($sp)
/* 0224 */ sb     $t0, 0x95($sp)
/* 0228 */ sb     $t1, 0x96($sp)
/* 022C */ sb     $t2, 0x97($sp)
/* 0230 */ sb     $t3, 0x98($sp)
/* 0234 */ sb     $t4, 0x99($sp)
/* 0238 */ sb     $t5, 0x9A($sp)
/* 023C */ sb     $t6, 0x9B($sp)
/* 0240 */ bnez   $a1, .L25C
/* 0244 */ swc1   $f8, 0x64($sp)
/* 0248 */ addiu  $t7, $zero, 0x6
/* 024C */ addiu  $t8, $zero, -0x2
/* 0250 */ sh     $t7, 0x7E($sp)
/* 0254 */ b      .L274
/* 0258 */ sh     $t8, 0x80($sp)
.L25C:
/* 025C */ addiu  $at, $zero, 0x1
/* 0260 */ bne    $a1, $at, .L274
/* 0264 */ addiu  $t9, $zero, 0x2
/* 0268 */ addiu  $t0, $zero, -0x2
/* 026C */ sh     $t9, 0x7E($sp)
/* 0270 */ sh     $t0, 0x80($sp)
.L274:
/* 0274 */ lw     $t2, GOT_gDLL_projgfx($gp)
/* 0278 */ addiu  $t1, $zero, 0x89
/* 027C */ sb     $zero, 0x90($sp)
/* 0280 */ lw     $t2, 0x0($t2)
/* 0284 */ sb     $zero, 0x91($sp)
/* 0288 */ sb     $zero, 0x92($sp)
/* 028C */ sb     $zero, 0x93($sp)
/* 0290 */ sh     $t1, 0x82($sp)
/* 0294 */ sh     $zero, 0x84($sp)
/* 0298 */ lw     $t3, 0x0($t2)
/* 029C */ addiu  $a0, $sp, 0x24
/* 02A0 */ lw     $a1, 0x1A8($sp)
/* 02A4 */ lw     $t9, 0x8($t3)  # gDLL_projgfx[1]
/* 02A8 */ or     $a2, $zero, $zero
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ lw     $gp, 0x18($sp)
/* 02B8 */ or     $v0, $zero, $zero
/* 02BC */ lw     $ra, 0x1C($sp)
/* 02C0 */ addiu  $sp, $sp, 0x1A8
/* 02C4 */ jr     $ra
/* 02C8 */ nop
/* 02CC */ nop
