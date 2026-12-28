# DLL 125 (id 0x1015): modgfx21 (effect script for modgfx (DLL 14))
# text 0x300, rodata 0x10, data 0x120, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx21_ctor
dll_dtor   modgfx21_dtor
dll_export modgfx21_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx21_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx21_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx21_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# smoke cone pointing forward from the object, its texture streams off, fades in 40 ticks
# export 0
glabel modgfx21_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ lw     $v0, GOT_data($gp)
/* 002C */ lw     $v1, GOT_data($gp)
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ lw     $t0, GOT_data($gp)
/* 003C */ addiu  $sp, $sp, -0x3A8
/* 0040 */ lwc1   $f12, %lo(ro_4)($at)
/* 0044 */ lui    $at, 0x40D0
/* 0048 */ mtc1   $at, $f14
/* 004C */ mtc1   $zero, $f0
/* 0050 */ sw     $ra, 0x2C($sp)
/* 0054 */ sw     $gp, 0x28($sp)
/* 0058 */ addiu  $v0, $v0, %lo(data_D4)
/* 005C */ addiu  $v1, $v1, %lo(data_100)
/* 0060 */ addiu  $t0, $t0, %lo(data_F0)
/* 0064 */ addiu  $t1, $zero, 0x7
/* 0068 */ addiu  $t7, $zero, 0x80
/* 006C */ addiu  $t8, $zero, 0x7
/* 0070 */ sh     $t1, 0x8C($sp)
/* 0074 */ addiu  $t6, $zero, 0xE
/* 0078 */ sw     $t7, 0x48($sp)
/* 007C */ sh     $t8, 0x74($sp)
/* 0080 */ addiu  $t1, $zero, 0x4
/* 0084 */ lui    $at, 0xC67A
/* 0088 */ addiu  $t7, $zero, 0x4000
/* 008C */ addiu  $t8, $zero, 0x1
/* 0090 */ sw     $t1, 0xC0($sp)
/* 0094 */ mtc1   $at, $f4
/* 0098 */ lw     $t1, GOT_data($gp)
/* 009C */ sh     $t6, 0x5C($sp)
/* 00A0 */ sh     $t6, 0xBC($sp)
/* 00A4 */ sw     $t7, 0xA8($sp)
/* 00A8 */ sb     $t8, 0xD6($sp)
/* 00AC */ lw     $t8, GOT_data($gp)
/* 00B0 */ lw     $t7, GOT_data($gp)
/* 00B4 */ lw     $t6, GOT_data($gp)
/* 00B8 */ lui    $at, 0xC040
/* 00BC */ sh     $a1, 0x38C($sp)
/* 00C0 */ mtc1   $at, $f6
/* 00C4 */ addiu  $t9, $zero, 0x4
/* 00C8 */ sw     $a0, 0x34C($sp)
/* 00CC */ addiu  $a1, $zero, 0x3
/* 00D0 */ sw     $v1, 0x70($sp)
/* 00D4 */ sw     $t9, 0x60($sp)
/* 00D8 */ addiu  $t2, $zero, 0x2
/* 00DC */ addiu  $t3, $zero, 0x7
/* 00E0 */ sw     $v1, 0xA0($sp)
/* 00E4 */ addiu  $t4, $zero, 0x2
/* 00E8 */ addiu  $t5, $zero, 0x1
/* 00EC */ lui    $at, 0x3F80
/* 00F0 */ sll    $a0, $a1, 1
/* 00F4 */ addiu  $t1, $t1, %lo(data_110)
/* 00F8 */ mtc1   $at, $f8
/* 00FC */ lh     $t8, %lo(data_114)($t8)
/* 0100 */ lh     $t7, %lo(data_110+2)($t7)
/* 0104 */ lh     $t6, %lo(data_110)($t6)
/* 0108 */ sw     $t2, 0x78($sp)
/* 010C */ sh     $t3, 0xA4($sp)
/* 0110 */ sw     $t4, 0x90($sp)
/* 0114 */ sb     $t5, 0xBE($sp)
/* 0118 */ addiu  $t9, $zero, 0x7
/* 011C */ addu   $v1, $a0, $t1
/* 0120 */ sh     $t9, 0xD4($sp)
/* 0124 */ addiu  $t2, $zero, 0x1
/* 0128 */ addiu  $t3, $zero, 0xE
/* 012C */ addiu  $t4, $zero, 0x10
/* 0130 */ addiu  $t5, $zero, 0x6
/* 0134 */ sw     $v0, 0x58($sp)
/* 0138 */ sw     $v0, 0xB8($sp)
/* 013C */ sw     $t2, 0x388($sp)
/* 0140 */ sb     $t3, 0x3A1($sp)
/* 0144 */ sb     $t4, 0x3A3($sp)
/* 0148 */ sb     $t5, 0x3A5($sp)
/* 014C */ addiu  $t9, $sp, 0x348
/* 0150 */ sb     $zero, 0x5E($sp)
/* 0154 */ swc1   $f0, 0x4C($sp)
/* 0158 */ swc1   $f0, 0x54($sp)
/* 015C */ sb     $zero, 0x76($sp)
/* 0160 */ swc1   $f0, 0x64($sp)
/* 0164 */ swc1   $f0, 0x68($sp)
/* 0168 */ swc1   $f0, 0x6C($sp)
/* 016C */ sb     $zero, 0x8E($sp)
/* 0170 */ sw     $t0, 0x88($sp)
/* 0174 */ swc1   $f2, 0x7C($sp)
/* 0178 */ swc1   $f12, 0x80($sp)
/* 017C */ swc1   $f2, 0x84($sp)
/* 0180 */ sb     $zero, 0xA6($sp)
/* 0184 */ swc1   $f14, 0x94($sp)
/* 0188 */ swc1   $f12, 0x98($sp)
/* 018C */ swc1   $f14, 0x9C($sp)
/* 0190 */ swc1   $f0, 0xAC($sp)
/* 0194 */ swc1   $f0, 0xB4($sp)
/* 0198 */ sw     $t0, 0xD0($sp)
/* 019C */ swc1   $f0, 0xC4($sp)
/* 01A0 */ swc1   $f0, 0xC8($sp)
/* 01A4 */ swc1   $f0, 0xCC($sp)
/* 01A8 */ sb     $zero, 0x3A0($sp)
/* 01AC */ swc1   $f0, 0x374($sp)
/* 01B0 */ swc1   $f0, 0x378($sp)
/* 01B4 */ swc1   $f0, 0x37C($sp)
/* 01B8 */ swc1   $f0, 0x368($sp)
/* 01BC */ swc1   $f0, 0x36C($sp)
/* 01C0 */ swc1   $f0, 0x370($sp)
/* 01C4 */ sw     $zero, 0x384($sp)
/* 01C8 */ sb     $zero, 0x3A2($sp)
/* 01CC */ addu   $v0, $a0, $t9
/* 01D0 */ swc1   $f4, 0x50($sp)
/* 01D4 */ swc1   $f6, 0xB0($sp)
/* 01D8 */ swc1   $f8, 0x380($sp)
/* 01DC */ sh     $t8, 0x392($sp)
/* 01E0 */ sh     $t7, 0x390($sp)
/* 01E4 */ sh     $t6, 0x38E($sp)
/* 01E8 */ lh     $t5, 0x6($v1)
/* 01EC */ lh     $t4, 0x4($v1)
/* 01F0 */ lh     $t3, 0x2($v1)
/* 01F4 */ lh     $t2, 0x0($v1)
/* 01F8 */ lui    $at, 0x400
/* 01FC */ ori    $at, $at, 0x4
/* 0200 */ sh     $t5, 0x4C($v0)
/* 0204 */ sh     $t4, 0x4A($v0)
/* 0208 */ sh     $t3, 0x48($v0)
/* 020C */ sh     $t2, 0x46($v0)
/* 0210 */ or     $v0, $a3, $at
/* 0214 */ addiu  $t6, $sp, 0x48
/* 0218 */ andi   $t7, $v0, 0x1
/* 021C */ sw     $t6, 0x348($sp)
/* 0220 */ beqz   $t7, .L298
/* 0224 */ sw     $v0, 0x39C($sp)
/* 0228 */ lw     $t8, 0x34C($sp)
/* 022C */ lwc1   $f10, 0x374($sp)
/* 0230 */ lwc1   $f4, 0x374($sp)
/* 0234 */ beql   $t8, $zero, .L270
/* 0238 */ lwc1   $f6, 0xC($a2)
/* 023C */ lwc1   $f16, 0x18($t8)
/* 0240 */ lwc1   $f4, 0x378($sp)
/* 0244 */ add.s  $f18, $f10, $f16
/* 0248 */ lwc1   $f10, 0x37C($sp)
/* 024C */ swc1   $f18, 0x374($sp)
/* 0250 */ lwc1   $f6, 0x1C($t8)
/* 0254 */ add.s  $f8, $f4, $f6
/* 0258 */ swc1   $f8, 0x378($sp)
/* 025C */ lwc1   $f16, 0x20($t8)
/* 0260 */ add.s  $f18, $f10, $f16
/* 0264 */ b      .L298
/* 0268 */ swc1   $f18, 0x37C($sp)
/* 026C */ lwc1   $f6, 0xC($a2)
.L270:
/* 0270 */ lwc1   $f10, 0x378($sp)
/* 0274 */ add.s  $f8, $f4, $f6
/* 0278 */ lwc1   $f4, 0x37C($sp)
/* 027C */ swc1   $f8, 0x374($sp)
/* 0280 */ lwc1   $f16, 0x10($a2)
/* 0284 */ add.s  $f18, $f10, $f16
/* 0288 */ swc1   $f18, 0x378($sp)
/* 028C */ lwc1   $f6, 0x14($a2)
/* 0290 */ add.s  $f8, $f4, $f6
/* 0294 */ swc1   $f8, 0x37C($sp)
.L298:
/* 0298 */ lw     $t3, GOT_gDLL_modgfx($gp)
/* 029C */ lw     $t1, GOT_data($gp)
/* 02A0 */ addiu  $t9, $zero, 0xC
/* 02A4 */ lw     $t3, 0x0($t3)
/* 02A8 */ addiu  $t2, $zero, 0x34
/* 02AC */ addiu  $t1, $t1, %lo(data_8C)
/* 02B0 */ sw     $t1, 0x14($sp)
/* 02B4 */ sw     $t2, 0x18($sp)
/* 02B8 */ sw     $t9, 0x10($sp)
/* 02BC */ sw     $zero, 0x1C($sp)
/* 02C0 */ lw     $t4, 0x0($t3)
/* 02C4 */ lw     $a3, GOT_data($gp)
/* 02C8 */ addiu  $a0, $sp, 0x348
/* 02CC */ lw     $t9, 0x8($t4)  # gDLL_modgfx[1]
/* 02D0 */ or     $a1, $zero, $zero
/* 02D4 */ addiu  $a2, $zero, 0xE
/* 02D8 */ jalr   $t9
/* 02DC */ addiu  $a3, $a3, %lo(data_0)
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ lw     $ra, 0x2C($sp)
/* 02E8 */ addiu  $sp, $sp, 0x3A8
/* 02EC */ jr     $ra
/* 02F0 */ nop
/* 02F4 */ nop
/* 02F8 */ nop
/* 02FC */ nop

dll_rodata
ro_0:
    .word 0x3E99999A  # 0.3f
ro_4:
    .asciz "?333"
    .balign 4
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x000001F4
    .word 0x000B0000
    .word 0x03620000
    .word 0xFE0C0016
    .word 0x00000000
    .word 0x0000FC18
    .word 0x00200000
    .word 0xFC9E0000
    .word 0xFE0C002A
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x00350000
    .word 0x00000000
    .word 0x03E80040
    .word 0x00000000
    .word 0x177003E8
    .word 0x0000001F
    .word 0x03621770
    .word 0x01F4000B
    .word 0x001F0362
    .word 0x1770FE0C
    .word 0x0016001F
    .word 0x00001770
    .word 0xFC180020
    .word 0x001FFC9E
    .word 0x1770FE0C
    .word 0x002A001F
    .word 0xFC9E1770
    .word 0x01F40035
    .word 0x001F0000
    .word 0x177003E8
    .word 0x0040001F
data_8C:
    .word 0x00000001
    .word 0x00080000
    .word 0x00080007
    .word 0x00010002
    .word 0x00090001
    .word 0x00090008
    .word 0x00020003
    .word 0x000A0002
    .word 0x000A0009
    .word 0x00030004
    .word 0x000B0003
    .word 0x000B000A
    .word 0x00040005
    .word 0x000C0004
    .word 0x000C000B
    .word 0x00050006
    .word 0x000D0005
    .word 0x000D000C
data_D4:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
data_F0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_100:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
data_110:
    .word 0x00000028
data_114:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
