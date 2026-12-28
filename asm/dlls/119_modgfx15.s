# DLL 119 (id 0x100F): modgfx15 (effect script for modgfx (DLL 14))
# text 0x320, rodata 0x10, data 0x1F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx15_ctor
dll_dtor   modgfx15_dtor
dll_export modgfx15_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx15_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx15_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx15_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# tube of purple streaks, 120 high, fades in and out in 200 ticks
# export 0
glabel modgfx15_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0xC100
/* 0028 */ mtc1   $at, $f2
/* 002C */ lw     $at, GOT_ro($gp)
/* 0030 */ lw     $v0, GOT_data($gp)
/* 0034 */ lw     $v1, GOT_data($gp)
/* 0038 */ addiu  $sp, $sp, -0x3A8
/* 003C */ mtc1   $zero, $f0
/* 0040 */ sw     $ra, 0x2C($sp)
/* 0044 */ sw     $gp, 0x28($sp)
/* 0048 */ lwc1   $f12, %lo(ro_0)($at)
/* 004C */ addiu  $v0, $v0, %lo(data_1B0)
/* 0050 */ addiu  $v1, $v1, %lo(data_174)
/* 0054 */ addiu  $t4, $zero, 0x15
/* 0058 */ addiu  $t0, $zero, 0x1
/* 005C */ addiu  $t1, $zero, 0x7
/* 0060 */ addiu  $t2, $zero, 0x4
/* 0064 */ sh     $t4, 0xA4($sp)
/* 0068 */ sb     $t0, 0x8E($sp)
/* 006C */ sh     $t1, 0x8C($sp)
/* 0070 */ sw     $t2, 0x78($sp)
/* 0074 */ addiu  $t4, $zero, 0x4000
/* 0078 */ lui    $at, 0x4000
/* 007C */ addiu  $t0, $zero, 0x7
/* 0080 */ addiu  $t1, $zero, 0x4
/* 0084 */ addiu  $t2, $zero, 0x3
/* 0088 */ sw     $t4, 0xD8($sp)
/* 008C */ mtc1   $at, $f4
/* 0090 */ lw     $t4, GOT_data($gp)
/* 0094 */ sh     $t0, 0xD4($sp)
/* 0098 */ sw     $t1, 0xC0($sp)
/* 009C */ sb     $t2, 0xEE($sp)
/* 00A0 */ lw     $t2, GOT_data($gp)
/* 00A4 */ lw     $t1, GOT_data($gp)
/* 00A8 */ lw     $t0, GOT_data($gp)
/* 00AC */ addiu  $t6, $zero, 0x15
/* 00B0 */ addiu  $t7, $zero, 0x4
/* 00B4 */ addiu  $t8, $zero, 0x15
/* 00B8 */ lui    $at, 0x437F
/* 00BC */ sh     $a1, 0x38C($sp)
/* 00C0 */ mtc1   $at, $f6
/* 00C4 */ sh     $t6, 0x5C($sp)
/* 00C8 */ sw     $t7, 0x48($sp)
/* 00CC */ sh     $t8, 0x74($sp)
/* 00D0 */ addiu  $t9, $zero, 0x2
/* 00D4 */ addiu  $t3, $zero, 0x1
/* 00D8 */ sw     $a0, 0x34C($sp)
/* 00DC */ addiu  $a1, $zero, 0x3
/* 00E0 */ sw     $t9, 0x60($sp)
/* 00E4 */ sw     $v1, 0x88($sp)
/* 00E8 */ sb     $t3, 0xA6($sp)
/* 00EC */ addiu  $t5, $zero, 0x4000
/* 00F0 */ addiu  $t6, $zero, 0x2
/* 00F4 */ addiu  $t7, $zero, 0x15
/* 00F8 */ addiu  $t8, $zero, 0x4000
/* 00FC */ sw     $v1, 0xD0($sp)
/* 0100 */ lui    $at, 0x3F80
/* 0104 */ sll    $a0, $a1, 1
/* 0108 */ addiu  $t4, $t4, %lo(data_1DC)
/* 010C */ mtc1   $at, $f8
/* 0110 */ lh     $t2, %lo(data_1E0)($t2)
/* 0114 */ lh     $t1, %lo(data_1DC+2)($t1)
/* 0118 */ lh     $t0, %lo(data_1DC)($t0)
/* 011C */ sw     $t5, 0x90($sp)
/* 0120 */ sb     $t6, 0xBE($sp)
/* 0124 */ sh     $t7, 0xBC($sp)
/* 0128 */ sw     $t8, 0xA8($sp)
/* 012C */ addiu  $t9, $zero, 0x3
/* 0130 */ addiu  $t3, $zero, 0x15
/* 0134 */ addu   $v1, $a0, $t4
/* 0138 */ sb     $t9, 0xD6($sp)
/* 013C */ sh     $t3, 0xEC($sp)
/* 0140 */ addiu  $t5, $zero, 0x2
/* 0144 */ addiu  $t6, $zero, 0x7
/* 0148 */ addiu  $t7, $zero, 0xE
/* 014C */ addiu  $t8, $zero, 0x1E
/* 0150 */ sw     $v0, 0x58($sp)
/* 0154 */ sw     $v0, 0x70($sp)
/* 0158 */ sw     $v0, 0xA0($sp)
/* 015C */ sw     $v0, 0xB8($sp)
/* 0160 */ sw     $v0, 0xE8($sp)
/* 0164 */ sw     $t5, 0x388($sp)
/* 0168 */ sw     $t6, 0x384($sp)
/* 016C */ sb     $t7, 0x3A1($sp)
/* 0170 */ sb     $t8, 0x3A3($sp)
/* 0174 */ addiu  $t9, $zero, 0x7
/* 0178 */ addiu  $t3, $sp, 0x348
/* 017C */ sb     $zero, 0x5E($sp)
/* 0180 */ swc1   $f0, 0x4C($sp)
/* 0184 */ swc1   $f0, 0x50($sp)
/* 0188 */ swc1   $f0, 0x54($sp)
/* 018C */ sb     $zero, 0x76($sp)
/* 0190 */ swc1   $f12, 0x64($sp)
/* 0194 */ swc1   $f12, 0x6C($sp)
/* 0198 */ swc1   $f0, 0x80($sp)
/* 019C */ swc1   $f0, 0x84($sp)
/* 01A0 */ swc1   $f0, 0x94($sp)
/* 01A4 */ swc1   $f2, 0x98($sp)
/* 01A8 */ swc1   $f0, 0x9C($sp)
/* 01AC */ swc1   $f0, 0xAC($sp)
/* 01B0 */ swc1   $f2, 0xB0($sp)
/* 01B4 */ swc1   $f0, 0xB4($sp)
/* 01B8 */ swc1   $f0, 0xC4($sp)
/* 01BC */ swc1   $f0, 0xC8($sp)
/* 01C0 */ swc1   $f0, 0xCC($sp)
/* 01C4 */ swc1   $f0, 0xDC($sp)
/* 01C8 */ swc1   $f2, 0xE0($sp)
/* 01CC */ swc1   $f0, 0xE4($sp)
/* 01D0 */ sb     $zero, 0x3A0($sp)
/* 01D4 */ swc1   $f0, 0x374($sp)
/* 01D8 */ swc1   $f0, 0x378($sp)
/* 01DC */ swc1   $f0, 0x37C($sp)
/* 01E0 */ swc1   $f0, 0x368($sp)
/* 01E4 */ swc1   $f0, 0x36C($sp)
/* 01E8 */ swc1   $f0, 0x370($sp)
/* 01EC */ sb     $zero, 0x3A2($sp)
/* 01F0 */ sb     $t9, 0x3A5($sp)
/* 01F4 */ addu   $v0, $a0, $t3
/* 01F8 */ swc1   $f4, 0x68($sp)
/* 01FC */ swc1   $f6, 0x7C($sp)
/* 0200 */ swc1   $f8, 0x380($sp)
/* 0204 */ sh     $t2, 0x392($sp)
/* 0208 */ sh     $t1, 0x390($sp)
/* 020C */ sh     $t0, 0x38E($sp)
/* 0210 */ lh     $t8, 0x6($v1)
/* 0214 */ lh     $t7, 0x4($v1)
/* 0218 */ lh     $t6, 0x2($v1)
/* 021C */ lh     $t5, 0x0($v1)
/* 0220 */ lui    $at, 0xC01
/* 0224 */ ori    $at, $at, 0x40
/* 0228 */ sh     $t8, 0x4C($v0)
/* 022C */ sh     $t7, 0x4A($v0)
/* 0230 */ sh     $t6, 0x48($v0)
/* 0234 */ sh     $t5, 0x46($v0)
/* 0238 */ or     $v0, $a3, $at
/* 023C */ addiu  $t9, $sp, 0x48
/* 0240 */ andi   $t0, $v0, 0x1
/* 0244 */ sw     $t9, 0x348($sp)
/* 0248 */ beqz   $t0, .L2C0
/* 024C */ sw     $v0, 0x39C($sp)
/* 0250 */ lw     $t1, 0x34C($sp)
/* 0254 */ lwc1   $f10, 0x374($sp)
/* 0258 */ lwc1   $f4, 0x374($sp)
/* 025C */ beql   $t1, $zero, .L298
/* 0260 */ lwc1   $f6, 0xC($a2)
/* 0264 */ lwc1   $f16, 0x18($t1)
/* 0268 */ lwc1   $f4, 0x378($sp)
/* 026C */ add.s  $f18, $f10, $f16
/* 0270 */ lwc1   $f10, 0x37C($sp)
/* 0274 */ swc1   $f18, 0x374($sp)
/* 0278 */ lwc1   $f6, 0x1C($t1)
/* 027C */ add.s  $f8, $f4, $f6
/* 0280 */ swc1   $f8, 0x378($sp)
/* 0284 */ lwc1   $f16, 0x20($t1)
/* 0288 */ add.s  $f18, $f10, $f16
/* 028C */ b      .L2C0
/* 0290 */ swc1   $f18, 0x37C($sp)
/* 0294 */ lwc1   $f6, 0xC($a2)
.L298:
/* 0298 */ lwc1   $f10, 0x378($sp)
/* 029C */ add.s  $f8, $f4, $f6
/* 02A0 */ lwc1   $f4, 0x37C($sp)
/* 02A4 */ swc1   $f8, 0x374($sp)
/* 02A8 */ lwc1   $f16, 0x10($a2)
/* 02AC */ add.s  $f18, $f10, $f16
/* 02B0 */ swc1   $f18, 0x378($sp)
/* 02B4 */ lwc1   $f6, 0x14($a2)
/* 02B8 */ add.s  $f8, $f4, $f6
/* 02BC */ swc1   $f8, 0x37C($sp)
.L2C0:
/* 02C0 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 02C4 */ lw     $t3, GOT_data($gp)
/* 02C8 */ addiu  $t2, $zero, 0x18
/* 02CC */ lw     $t5, 0x0($t5)
/* 02D0 */ addiu  $t4, $zero, 0xE3
/* 02D4 */ addiu  $t3, $t3, %lo(data_D4)
/* 02D8 */ sw     $t3, 0x14($sp)
/* 02DC */ sw     $t4, 0x18($sp)
/* 02E0 */ sw     $t2, 0x10($sp)
/* 02E4 */ sw     $zero, 0x1C($sp)
/* 02E8 */ lw     $t6, 0x0($t5)
/* 02EC */ lw     $a3, GOT_data($gp)
/* 02F0 */ addiu  $a0, $sp, 0x348
/* 02F4 */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 02F8 */ or     $a1, $zero, $zero
/* 02FC */ addiu  $a2, $zero, 0x15
/* 0300 */ jalr   $t9
/* 0304 */ addiu  $a3, $a3, %lo(data_0)
/* 0308 */ lw     $gp, 0x28($sp)
/* 030C */ lw     $ra, 0x2C($sp)
/* 0310 */ addiu  $sp, $sp, 0x3A8
/* 0314 */ jr     $ra
/* 0318 */ nop
/* 031C */ nop

dll_rodata
ro_0:
    .word 0x3FE66666  # 1.8f
    .word 0x00000000
    .word 0x00000000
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
    .word 0x00340000
    .word 0x00000000
    .word 0x03E8003F
    .word 0x00000000
    .word 0x0BB803E8
    .word 0x0000003F
    .word 0x03620BB8
    .word 0x01F4000B
    .word 0x003F0362
    .word 0x0BB8FE0C
    .word 0x0016003F
    .word 0x00000BB8
    .word 0xFC180020
    .word 0x003FFC9E
    .word 0x0BB8FE0C
    .word 0x002A003F
    .word 0xFC9E0BB8
    .word 0x01F40034
    .word 0x003F0000
    .word 0x0BB803E8
    .word 0x003F003F
    .word 0x00001770
    .word 0x03E80000
    .word 0x007F0362
    .word 0x177001F4
    .word 0x000B007F
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x007F0000
    .word 0x1770FC18
    .word 0x0020007F
    .word 0xFC9E1770
    .word 0xFE0C002A
    .word 0x007FFC9E
    .word 0x177001F4
    .word 0x0034007F
    .word 0x00001770
    .word 0x03E8003F
    .word 0x007F0000
data_D4:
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
    .word 0x00070008
    .word 0x000F0007
    .word 0x000F000E
    .word 0x00080009
    .word 0x00100008
    .word 0x0010000F
    .word 0x0009000A
    .word 0x00110009
    .word 0x00110010
    .word 0x000A000B
    .word 0x0012000A
    .word 0x00120011
    .word 0x000B000C
    .word 0x0013000B
    .word 0x00130012
    .word 0x000C000D
    .word 0x0014000C
    .word 0x00140013
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
data_174:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D0000
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x0006000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1B0:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100011
    .word 0x00120013
    .word 0x00140000
data_1DC:
    .word 0x00000032
data_1E0:
    .word 0x00640032
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
