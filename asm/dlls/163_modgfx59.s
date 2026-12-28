# DLL 163 (id 0x103B): modgfx59 (effect script for modgfx (DLL 14))
# text 0x340, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx59_ctor
dll_dtor   modgfx59_dtor
dll_export modgfx59_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx59_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx59_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx59_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# column of glowing embers, 750 high, fades in and out in 100 ticks
# export 0
glabel modgfx59_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ lw     $t0, GOT_data($gp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3A8($sp)
/* 003C */ sw     $a1, 0x3AC($sp)
/* 0040 */ sw     $a3, 0x3B4($sp)
/* 0044 */ addiu  $t0, $t0, %lo(data_1B4)
/* 0048 */ addiu  $t9, $zero, 0x2
/* 004C */ sw     $t9, 0x60($sp)
/* 0050 */ lw     $t9, GOT_mathRnd($gp)
/* 0054 */ addiu  $t6, $zero, 0x15
/* 0058 */ addiu  $t7, $zero, 0x4
/* 005C */ addiu  $t8, $zero, 0x15
/* 0060 */ sb     $zero, 0x5E($sp)
/* 0064 */ sh     $t6, 0x5C($sp)
/* 0068 */ sw     $t0, 0x58($sp)
/* 006C */ sw     $t7, 0x48($sp)
/* 0070 */ swc1   $f0, 0x4C($sp)
/* 0074 */ swc1   $f0, 0x50($sp)
/* 0078 */ swc1   $f0, 0x54($sp)
/* 007C */ sb     $zero, 0x76($sp)
/* 0080 */ sh     $t8, 0x74($sp)
/* 0084 */ sw     $t0, 0x70($sp)
/* 0088 */ or     $a0, $zero, $zero
/* 008C */ addiu  $a1, $zero, 0xA
/* 0090 */ jalr   $t9
/* 0094 */ sw     $a2, 0x3B0($sp)
/* 0098 */ lw     $gp, 0x28($sp)
/* 009C */ mtc1   $v0, $f4
/* 00A0 */ addiu  $a3, $zero, 0x4
/* 00A4 */ lw     $at, GOT_ro($gp)
/* 00A8 */ cvt.s.w $f6, $f4
/* 00AC */ sw     $a3, 0x78($sp)
/* 00B0 */ lwc1   $f12, %lo(ro_0)($at)
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ sw     $a3, 0xA8($sp)
/* 00BC */ addiu  $v1, $sp, 0xD8
/* 00C0 */ lwc1   $f8, %lo(ro_4)($at)
/* 00C4 */ lui    $at, 0x3F80
/* 00C8 */ mtc1   $at, $f16
/* 00CC */ lui    $at, 0x4128
/* 00D0 */ mtc1   $at, $f18
/* 00D4 */ lui    $at, 0x437F
/* 00D8 */ mtc1   $at, $f4
/* 00DC */ lw     $at, GOT_ro($gp)
/* 00E0 */ mul.s  $f10, $f6, $f8
/* 00E4 */ addiu  $a3, $sp, 0x48
/* 00E8 */ lwc1   $f6, %lo(ro_8)($at)
/* 00EC */ subu   $t8, $v1, $a3
/* 00F0 */ addiu  $at, $zero, 0x18
/* 00F4 */ div    $zero, $t8, $at
/* 00F8 */ mtc1   $zero, $f0
/* 00FC */ lw     $t2, 0x3A8($sp)
/* 0100 */ lw     $t3, 0x3AC($sp)
/* 0104 */ addiu  $a0, $zero, 0x15
/* 0108 */ addiu  $t6, $zero, 0xE
/* 010C */ addiu  $a1, $zero, 0x1
/* 0110 */ addiu  $t4, $zero, 0x2
/* 0114 */ sb     $t6, 0x3A1($sp)
/* 0118 */ sw     $t2, 0x34C($sp)
/* 011C */ lw     $t0, GOT_data($gp)
/* 0120 */ lw     $t2, GOT_data($gp)
/* 0124 */ lw     $t6, GOT_data($gp)
/* 0128 */ sw     $t4, 0x388($sp)
/* 012C */ sh     $t3, 0x38C($sp)
/* 0130 */ lw     $t3, GOT_data($gp)
/* 0134 */ lw     $t4, GOT_data($gp)
/* 0138 */ sb     $a1, 0x8E($sp)
/* 013C */ sb     $a1, 0xA6($sp)
/* 0140 */ add.s  $f2, $f10, $f16
/* 0144 */ sh     $a0, 0x8C($sp)
/* 0148 */ sh     $a0, 0xA4($sp)
/* 014C */ sh     $a0, 0xBC($sp)
/* 0150 */ sh     $a0, 0xD4($sp)
/* 0154 */ addiu  $a1, $zero, 0x3
/* 0158 */ lh     $t2, %lo(data_1FC)($t2)
/* 015C */ sll    $a0, $a1, 1
/* 0160 */ addiu  $t0, $t0, %lo(data_1B4)
/* 0164 */ addiu  $t6, $t6, %lo(data_1FC)
/* 0168 */ lh     $t3, %lo(data_1FC+2)($t3)
/* 016C */ lh     $t4, %lo(data_200)($t4)
/* 0170 */ addiu  $v0, $zero, 0x2
/* 0174 */ addiu  $t5, $zero, 0x7
/* 0178 */ addu   $v1, $a0, $t6
/* 017C */ addiu  $t1, $zero, 0x4000
/* 0180 */ sw     $t5, 0x384($sp)
/* 0184 */ addiu  $t7, $zero, 0x1E
/* 0188 */ mflo   $t9
/* 018C */ sb     $v0, 0xBE($sp)
/* 0190 */ sb     $v0, 0xD6($sp)
/* 0194 */ sb     $t7, 0x3A3($sp)
/* 0198 */ sb     $t9, 0x3A5($sp)
/* 019C */ addiu  $t5, $sp, 0x348
/* 01A0 */ sh     $t2, 0x38E($sp)
/* 01A4 */ swc1   $f2, 0x64($sp)
/* 01A8 */ lw     $a2, 0x3B0($sp)
/* 01AC */ swc1   $f2, 0x6C($sp)
/* 01B0 */ sw     $t0, 0x88($sp)
/* 01B4 */ sw     $t0, 0xA0($sp)
/* 01B8 */ sw     $t1, 0x90($sp)
/* 01BC */ sw     $t0, 0xB8($sp)
/* 01C0 */ sw     $t0, 0xD0($sp)
/* 01C4 */ sw     $t1, 0xC0($sp)
/* 01C8 */ sb     $zero, 0x3A0($sp)
/* 01CC */ sb     $zero, 0x3A2($sp)
/* 01D0 */ addu   $v0, $a0, $t5
/* 01D4 */ swc1   $f12, 0x94($sp)
/* 01D8 */ swc1   $f12, 0xC4($sp)
/* 01DC */ swc1   $f18, 0x68($sp)
/* 01E0 */ swc1   $f4, 0x7C($sp)
/* 01E4 */ swc1   $f6, 0x380($sp)
/* 01E8 */ swc1   $f0, 0x80($sp)
/* 01EC */ swc1   $f0, 0x84($sp)
/* 01F0 */ swc1   $f0, 0x98($sp)
/* 01F4 */ swc1   $f0, 0x9C($sp)
/* 01F8 */ swc1   $f0, 0xAC($sp)
/* 01FC */ swc1   $f0, 0xB0($sp)
/* 0200 */ swc1   $f0, 0xB4($sp)
/* 0204 */ swc1   $f0, 0xC8($sp)
/* 0208 */ swc1   $f0, 0xCC($sp)
/* 020C */ swc1   $f0, 0x374($sp)
/* 0210 */ swc1   $f0, 0x378($sp)
/* 0214 */ swc1   $f0, 0x37C($sp)
/* 0218 */ swc1   $f0, 0x368($sp)
/* 021C */ swc1   $f0, 0x36C($sp)
/* 0220 */ swc1   $f0, 0x370($sp)
/* 0224 */ sh     $t3, 0x390($sp)
/* 0228 */ sh     $t4, 0x392($sp)
/* 022C */ lh     $t2, 0x6($v1)
/* 0230 */ lh     $t9, 0x4($v1)
/* 0234 */ lh     $t7, 0x0($v1)
/* 0238 */ lh     $t8, 0x2($v1)
/* 023C */ sh     $t2, 0x4C($v0)
/* 0240 */ sh     $t9, 0x4A($v0)
/* 0244 */ sh     $t7, 0x46($v0)
/* 0248 */ sh     $t8, 0x48($v0)
/* 024C */ lw     $v0, 0x3B4($sp)
/* 0250 */ lui    $at, 0xC01
/* 0254 */ ori    $at, $at, 0x4C0
/* 0258 */ or     $t3, $v0, $at
/* 025C */ andi   $t4, $t3, 0x1
/* 0260 */ sw     $a3, 0x348($sp)
/* 0264 */ beqz   $t4, .L2DC
/* 0268 */ sw     $t3, 0x39C($sp)
/* 026C */ lw     $t5, 0x34C($sp)
/* 0270 */ lwc1   $f8, 0x374($sp)
/* 0274 */ lwc1   $f18, 0x374($sp)
/* 0278 */ beql   $t5, $zero, .L2B4
/* 027C */ lwc1   $f4, 0xC($a2)
/* 0280 */ lwc1   $f10, 0xC($t5)
/* 0284 */ lwc1   $f18, 0x378($sp)
/* 0288 */ add.s  $f16, $f8, $f10
/* 028C */ lwc1   $f8, 0x37C($sp)
/* 0290 */ swc1   $f16, 0x374($sp)
/* 0294 */ lwc1   $f4, 0x10($t5)
/* 0298 */ add.s  $f6, $f18, $f4
/* 029C */ swc1   $f6, 0x378($sp)
/* 02A0 */ lwc1   $f10, 0x14($t5)
/* 02A4 */ add.s  $f16, $f8, $f10
/* 02A8 */ b      .L2DC
/* 02AC */ swc1   $f16, 0x37C($sp)
/* 02B0 */ lwc1   $f4, 0xC($a2)
.L2B4:
/* 02B4 */ lwc1   $f8, 0x378($sp)
/* 02B8 */ add.s  $f6, $f18, $f4
/* 02BC */ lwc1   $f18, 0x37C($sp)
/* 02C0 */ swc1   $f6, 0x374($sp)
/* 02C4 */ lwc1   $f10, 0x10($a2)
/* 02C8 */ add.s  $f16, $f8, $f10
/* 02CC */ swc1   $f16, 0x378($sp)
/* 02D0 */ lwc1   $f4, 0x14($a2)
/* 02D4 */ add.s  $f6, $f18, $f4
/* 02D8 */ swc1   $f6, 0x37C($sp)
.L2DC:
/* 02DC */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 02E0 */ lw     $t7, GOT_data($gp)
/* 02E4 */ addiu  $t6, $zero, 0x18
/* 02E8 */ lw     $t9, 0x0($t9)
/* 02EC */ addiu  $t8, $zero, 0x89
/* 02F0 */ addiu  $t7, $t7, %lo(data_D8)
/* 02F4 */ sw     $t7, 0x14($sp)
/* 02F8 */ sw     $t8, 0x18($sp)
/* 02FC */ sw     $t6, 0x10($sp)
/* 0300 */ sw     $zero, 0x1C($sp)
/* 0304 */ lw     $t2, 0x0($t9)
/* 0308 */ lw     $a3, GOT_data($gp)
/* 030C */ addiu  $a0, $sp, 0x348
/* 0310 */ lw     $t9, 0x8($t2)  # gDLL_modgfx[1]
/* 0314 */ or     $a1, $zero, $zero
/* 0318 */ addiu  $a2, $zero, 0x15
/* 031C */ jalr   $t9
/* 0320 */ addiu  $a3, $a3, %lo(data_4)
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ lw     $ra, 0x2C($sp)
/* 032C */ addiu  $sp, $sp, 0x3A8
/* 0330 */ jr     $ra
/* 0334 */ nop
/* 0338 */ nop
/* 033C */ nop

dll_rodata
ro_0:
    .word 0x3F8CCCCD  # 1.1f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
ro_8:
    .word 0x3F99999A  # 1.2f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00FF0362
    .word 0x000001F4
    .word 0x000B00FF
    .word 0x03620000
    .word 0xFE0C0016
    .word 0x00FF0000
    .word 0x0000FC18
    .word 0x002000FF
    .word 0xFC9E0000
    .word 0xFE0C0016
    .word 0x00FFFC9E
    .word 0x000001F4
    .word 0x000B00FF
    .word 0x00000000
    .word 0x03E80000
    .word 0x00FF0000
    .word 0x0BB803E8
    .word 0x0000007F
    .word 0x03620BB8
    .word 0x01F4000B
    .word 0x007F0362
    .word 0x0BB8FE0C
    .word 0x0016007F
    .word 0x00000BB8
    .word 0xFC180020
    .word 0x007FFC9E
    .word 0x0BB8FE0C
    .word 0x0016007F
    .word 0xFC9E0BB8
    .word 0x01F4000B
    .word 0x007F0000
    .word 0x0BB803E8
    .word 0x0000007F
    .word 0x00001770
    .word 0x03E80000
    .word 0x00000362
    .word 0x177001F4
    .word 0x000B0000
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x00000000
    .word 0x1770FC18
    .word 0x00200000
    .word 0xFC9E1770
    .word 0xFE0C0016
    .word 0x0000FC9E
    .word 0x177001F4
    .word 0x000B0000
    .word 0x00001770
    .word 0x03E80000
    .word 0x00000000
data_D8:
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
data_1B4:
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
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1FC:
    .word 0x00000032
data_200:
    .word 0x00320000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
