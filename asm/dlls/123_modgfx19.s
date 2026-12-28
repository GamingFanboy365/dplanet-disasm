# DLL 123 (id 0x1013): modgfx19 (effect script for modgfx (DLL 14))
# text 0x2E0, rodata 0x10, data 0x80, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx19_ctor
dll_dtor   modgfx19_dtor
dll_export modgfx19_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx19_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx19_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx19_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# grey ripple ring lying flat that spreads to 400 units and fades in 80 ticks, with a sound
# export 0
glabel modgfx19_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ lw     $v0, GOT_data($gp)
/* 002C */ addiu  $sp, $sp, -0x3A8
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x4348
/* 0038 */ mtc1   $at, $f12
/* 003C */ lui    $at, 0x457A
/* 0040 */ mtc1   $at, $f14
/* 0044 */ lui    $at, 0x3F80
/* 0048 */ mtc1   $at, $f16
/* 004C */ mtc1   $zero, $f0
/* 0050 */ sw     $ra, 0x2C($sp)
/* 0054 */ sw     $gp, 0x28($sp)
/* 0058 */ addiu  $v0, $v0, %lo(data_54)
/* 005C */ addiu  $t6, $zero, 0x5
/* 0060 */ addiu  $t8, $zero, 0x5
/* 0064 */ sh     $t6, 0x5C($sp)
/* 0068 */ sh     $t8, 0x74($sp)
/* 006C */ addiu  $t4, $zero, 0x1
/* 0070 */ addiu  $t5, $zero, 0x5
/* 0074 */ addiu  $t6, $zero, 0x4
/* 0078 */ sh     $t8, 0xD4($sp)
/* 007C */ lw     $t8, GOT_data($gp)
/* 0080 */ sb     $t4, 0xBE($sp)
/* 0084 */ sh     $t5, 0xBC($sp)
/* 0088 */ sw     $t6, 0xA8($sp)
/* 008C */ lw     $t6, GOT_data($gp)
/* 0090 */ lw     $t5, GOT_data($gp)
/* 0094 */ lw     $t4, GOT_data($gp)
/* 0098 */ lui    $at, 0x437F
/* 009C */ sh     $a1, 0x38C($sp)
/* 00A0 */ mtc1   $at, $f4
/* 00A4 */ addiu  $t7, $zero, 0x4
/* 00A8 */ sw     $a0, 0x34C($sp)
/* 00AC */ addiu  $a1, $zero, 0x3
/* 00B0 */ sw     $t7, 0x48($sp)
/* 00B4 */ addiu  $t0, $zero, 0x5
/* 00B8 */ addiu  $t1, $zero, 0x8
/* 00BC */ addiu  $t2, $zero, 0x93
/* 00C0 */ lui    $at, 0x4120
/* 00C4 */ sll    $a0, $a1, 1
/* 00C8 */ addiu  $t8, $t8, %lo(data_6C)
/* 00CC */ mtc1   $at, $f6
/* 00D0 */ lh     $t6, %lo(data_70)($t6)
/* 00D4 */ lh     $t5, %lo(data_6C+2)($t5)
/* 00D8 */ lh     $t4, %lo(data_6C)($t4)
/* 00DC */ addiu  $t9, $zero, 0x2
/* 00E0 */ sh     $t0, 0x8C($sp)
/* 00E4 */ sw     $t1, 0x78($sp)
/* 00E8 */ sh     $t2, 0xA4($sp)
/* 00EC */ lui    $t3, 0x1
/* 00F0 */ addiu  $t7, $zero, 0x1
/* 00F4 */ addu   $v1, $a0, $t8
/* 00F8 */ sw     $t3, 0x90($sp)
/* 00FC */ sb     $t7, 0xD6($sp)
/* 0100 */ addiu  $t0, $zero, 0x1
/* 0104 */ addiu  $t1, $zero, 0x5
/* 0108 */ addiu  $t2, $zero, 0x10
/* 010C */ sw     $v0, 0x58($sp)
/* 0110 */ sw     $v0, 0x70($sp)
/* 0114 */ sw     $t9, 0x60($sp)
/* 0118 */ sw     $v0, 0x88($sp)
/* 011C */ sw     $v0, 0xB8($sp)
/* 0120 */ sw     $v0, 0xD0($sp)
/* 0124 */ sw     $t9, 0xC0($sp)
/* 0128 */ sw     $t0, 0x388($sp)
/* 012C */ sb     $t1, 0x3A1($sp)
/* 0130 */ sb     $t2, 0x3A3($sp)
/* 0134 */ addiu  $t3, $zero, 0x6
/* 0138 */ addiu  $t7, $sp, 0x348
/* 013C */ sb     $zero, 0x5E($sp)
/* 0140 */ swc1   $f0, 0x50($sp)
/* 0144 */ swc1   $f0, 0x54($sp)
/* 0148 */ sb     $zero, 0x76($sp)
/* 014C */ swc1   $f2, 0x64($sp)
/* 0150 */ swc1   $f2, 0x68($sp)
/* 0154 */ swc1   $f2, 0x6C($sp)
/* 0158 */ sb     $zero, 0x8E($sp)
/* 015C */ swc1   $f12, 0x7C($sp)
/* 0160 */ swc1   $f12, 0x80($sp)
/* 0164 */ swc1   $f12, 0x84($sp)
/* 0168 */ sb     $zero, 0xA6($sp)
/* 016C */ sw     $zero, 0xA0($sp)
/* 0170 */ swc1   $f0, 0x94($sp)
/* 0174 */ swc1   $f0, 0x98($sp)
/* 0178 */ swc1   $f0, 0x9C($sp)
/* 017C */ swc1   $f0, 0xAC($sp)
/* 0180 */ swc1   $f0, 0xB0($sp)
/* 0184 */ swc1   $f0, 0xB4($sp)
/* 0188 */ swc1   $f14, 0xC4($sp)
/* 018C */ swc1   $f16, 0xC8($sp)
/* 0190 */ swc1   $f14, 0xCC($sp)
/* 0194 */ sb     $zero, 0x3A0($sp)
/* 0198 */ swc1   $f0, 0x374($sp)
/* 019C */ swc1   $f0, 0x37C($sp)
/* 01A0 */ swc1   $f0, 0x368($sp)
/* 01A4 */ swc1   $f0, 0x36C($sp)
/* 01A8 */ swc1   $f0, 0x370($sp)
/* 01AC */ swc1   $f16, 0x380($sp)
/* 01B0 */ sw     $zero, 0x384($sp)
/* 01B4 */ sb     $zero, 0x3A2($sp)
/* 01B8 */ sb     $t3, 0x3A5($sp)
/* 01BC */ addu   $v0, $a0, $t7
/* 01C0 */ swc1   $f4, 0x4C($sp)
/* 01C4 */ swc1   $f6, 0x378($sp)
/* 01C8 */ sh     $t6, 0x392($sp)
/* 01CC */ sh     $t5, 0x390($sp)
/* 01D0 */ sh     $t4, 0x38E($sp)
/* 01D4 */ lh     $t2, 0x6($v1)
/* 01D8 */ lh     $t1, 0x4($v1)
/* 01DC */ lh     $t0, 0x2($v1)
/* 01E0 */ lh     $t9, 0x0($v1)
/* 01E4 */ lui    $at, 0x400
/* 01E8 */ ori    $at, $at, 0x10
/* 01EC */ sh     $t2, 0x4C($v0)
/* 01F0 */ sh     $t1, 0x4A($v0)
/* 01F4 */ sh     $t0, 0x48($v0)
/* 01F8 */ sh     $t9, 0x46($v0)
/* 01FC */ or     $v0, $a3, $at
/* 0200 */ addiu  $t3, $sp, 0x48
/* 0204 */ andi   $t4, $v0, 0x1
/* 0208 */ sw     $t3, 0x348($sp)
/* 020C */ beqz   $t4, .L284
/* 0210 */ sw     $v0, 0x39C($sp)
/* 0214 */ lw     $t5, 0x34C($sp)
/* 0218 */ lwc1   $f8, 0x374($sp)
/* 021C */ lwc1   $f6, 0x374($sp)
/* 0220 */ beql   $t5, $zero, .L25C
/* 0224 */ lwc1   $f8, 0xC($a2)
/* 0228 */ lwc1   $f10, 0x18($t5)
/* 022C */ lwc1   $f4, 0x378($sp)
/* 0230 */ add.s  $f18, $f8, $f10
/* 0234 */ lwc1   $f10, 0x37C($sp)
/* 0238 */ swc1   $f18, 0x374($sp)
/* 023C */ lwc1   $f6, 0x1C($t5)
/* 0240 */ add.s  $f8, $f4, $f6
/* 0244 */ swc1   $f8, 0x378($sp)
/* 0248 */ lwc1   $f18, 0x20($t5)
/* 024C */ add.s  $f4, $f10, $f18
/* 0250 */ b      .L284
/* 0254 */ swc1   $f4, 0x37C($sp)
/* 0258 */ lwc1   $f8, 0xC($a2)
.L25C:
/* 025C */ lwc1   $f18, 0x378($sp)
/* 0260 */ add.s  $f10, $f6, $f8
/* 0264 */ lwc1   $f8, 0x37C($sp)
/* 0268 */ swc1   $f10, 0x374($sp)
/* 026C */ lwc1   $f4, 0x10($a2)
/* 0270 */ add.s  $f6, $f18, $f4
/* 0274 */ swc1   $f6, 0x378($sp)
/* 0278 */ lwc1   $f10, 0x14($a2)
/* 027C */ add.s  $f18, $f8, $f10
/* 0280 */ swc1   $f18, 0x37C($sp)
.L284:
/* 0284 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 0288 */ lw     $t7, GOT_data($gp)
/* 028C */ addiu  $t6, $zero, 0x4
/* 0290 */ lw     $t9, 0x0($t9)
/* 0294 */ addiu  $t8, $zero, 0x5E
/* 0298 */ addiu  $t7, $t7, %lo(data_34)
/* 029C */ sw     $t7, 0x14($sp)
/* 02A0 */ sw     $t8, 0x18($sp)
/* 02A4 */ sw     $t6, 0x10($sp)
/* 02A8 */ sw     $zero, 0x1C($sp)
/* 02AC */ lw     $t0, 0x0($t9)
/* 02B0 */ lw     $a3, GOT_data($gp)
/* 02B4 */ addiu  $a0, $sp, 0x348
/* 02B8 */ lw     $t9, 0x8($t0)  # gDLL_modgfx[1]
/* 02BC */ or     $a1, $zero, $zero
/* 02C0 */ addiu  $a2, $zero, 0x5
/* 02C4 */ jalr   $t9
/* 02C8 */ addiu  $a3, $a3, %lo(data_0)
/* 02CC */ lw     $gp, 0x28($sp)
/* 02D0 */ lw     $ra, 0x2C($sp)
/* 02D4 */ addiu  $sp, $sp, 0x3A8
/* 02D8 */ jr     $ra
/* 02DC */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFC180000
    .word 0xFC180000
    .word 0x000003E8
    .word 0x0000FC18
    .word 0x003F0000
    .word 0x03E80000
    .word 0x03E8003F
    .word 0x003FFC18
    .word 0x000003E8
    .word 0x0000003F
    .word 0x00000000
    .word 0x00000020
    .word 0x00200000
data_34:
    .word 0x00000001
    .word 0x00040001
    .word 0x00020004
    .word 0x00040002
    .word 0x00030000
    .word 0x00040003
    .word 0x00000000
    .word 0x00000000
data_54:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040000
    .word 0x00000001
    .word 0x00020003
    .word 0x00040000
data_6C:
    .word 0x00000050
data_70:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
