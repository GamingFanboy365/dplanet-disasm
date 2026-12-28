# DLL 120 (id 0x1010): modgfx16 (effect script for modgfx (DLL 14))
# text 0x3C0, rodata 0x10, data 0x1F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx16_ctor
dll_dtor   modgfx16_dtor
dll_export modgfx16_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx16_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx16_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx16_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# turning pale energy column, 120 high, with a spreading foot (200 ticks)
# export 0
glabel modgfx16_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x4000
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0xC000
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lui    $at, 0x4316
/* 0038 */ mtc1   $at, $f14
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ lw     $v0, GOT_data($gp)
/* 0044 */ lw     $v1, GOT_data($gp)
/* 0048 */ lwc1   $f16, %lo(ro_0)($at)
/* 004C */ lui    $at, 0x3F80
/* 0050 */ addiu  $sp, $sp, -0x3A8
/* 0054 */ mtc1   $at, $f18
/* 0058 */ mtc1   $zero, $f0
/* 005C */ sw     $ra, 0x2C($sp)
/* 0060 */ sw     $gp, 0x28($sp)
/* 0064 */ addiu  $v0, $v0, %lo(data_1B0)
/* 0068 */ addiu  $v1, $v1, %lo(data_174)
/* 006C */ lw     $t2, GOT_data($gp)
/* 0070 */ addiu  $t4, $zero, 0x1
/* 0074 */ addiu  $t1, $zero, 0x7
/* 0078 */ sb     $t4, 0xA6($sp)
/* 007C */ addiu  $t2, $t2, %lo(data_164)
/* 0080 */ addiu  $t0, $zero, 0x1
/* 0084 */ sh     $t1, 0x8C($sp)
/* 0088 */ sw     $t2, 0x88($sp)
/* 008C */ addiu  $t4, $zero, 0x4000
/* 0090 */ addiu  $t1, $zero, 0x100
/* 0094 */ addiu  $t2, $zero, 0x2
/* 0098 */ sw     $t4, 0xD8($sp)
/* 009C */ sb     $t0, 0x8E($sp)
/* 00A0 */ sb     $t0, 0xD6($sp)
/* 00A4 */ sw     $t1, 0xC0($sp)
/* 00A8 */ sb     $t2, 0xEE($sp)
/* 00AC */ addiu  $t4, $zero, 0x100
/* 00B0 */ addiu  $t6, $zero, 0x15
/* 00B4 */ addiu  $t7, $zero, 0x4
/* 00B8 */ addiu  $t0, $zero, 0x3
/* 00BC */ addiu  $t1, $zero, 0x15
/* 00C0 */ addiu  $t2, $zero, 0x4000
/* 00C4 */ sw     $t4, 0x138($sp)
/* 00C8 */ lw     $t4, GOT_data($gp)
/* 00CC */ sh     $t6, 0x5C($sp)
/* 00D0 */ sw     $t7, 0x48($sp)
/* 00D4 */ addiu  $t8, $zero, 0x15
/* 00D8 */ addiu  $t9, $zero, 0x2
/* 00DC */ addiu  $t3, $zero, 0x2
/* 00E0 */ sb     $t0, 0x136($sp)
/* 00E4 */ sh     $t1, 0x134($sp)
/* 00E8 */ sw     $t2, 0x120($sp)
/* 00EC */ lw     $t2, GOT_data($gp)
/* 00F0 */ lw     $t1, GOT_data($gp)
/* 00F4 */ lw     $t0, GOT_data($gp)
/* 00F8 */ sw     $t9, 0x60($sp)
/* 00FC */ sw     $t3, 0x78($sp)
/* 0100 */ addiu  $t6, $zero, 0x4
/* 0104 */ addiu  $t7, $zero, 0x1
/* 0108 */ sh     $a1, 0x38C($sp)
/* 010C */ sh     $t8, 0x74($sp)
/* 0110 */ addiu  $t5, $zero, 0x7
/* 0114 */ sw     $t6, 0x90($sp)
/* 0118 */ sb     $t7, 0xBE($sp)
/* 011C */ sh     $t8, 0xBC($sp)
/* 0120 */ addiu  $t9, $zero, 0x4000
/* 0124 */ addiu  $t3, $zero, 0x15
/* 0128 */ sw     $a0, 0x34C($sp)
/* 012C */ addiu  $a1, $zero, 0x3
/* 0130 */ sh     $t5, 0xA4($sp)
/* 0134 */ sw     $v1, 0xA0($sp)
/* 0138 */ lui    $at, 0x437F
/* 013C */ sw     $t9, 0xA8($sp)
/* 0140 */ sh     $t3, 0xEC($sp)
/* 0144 */ addiu  $t6, $zero, 0x100
/* 0148 */ addiu  $t7, $zero, 0x3
/* 014C */ addiu  $t8, $zero, 0x7
/* 0150 */ sw     $v1, 0x118($sp)
/* 0154 */ sll    $a0, $a1, 1
/* 0158 */ addiu  $t4, $t4, %lo(data_1DC)
/* 015C */ mtc1   $at, $f4
/* 0160 */ lh     $t2, %lo(data_1E0)($t2)
/* 0164 */ lh     $t1, %lo(data_1DC+2)($t1)
/* 0168 */ lh     $t0, %lo(data_1DC)($t0)
/* 016C */ addiu  $t5, $zero, 0x2
/* 0170 */ sw     $t6, 0xF0($sp)
/* 0174 */ sb     $t7, 0x11E($sp)
/* 0178 */ sh     $t8, 0x11C($sp)
/* 017C */ addiu  $t9, $zero, 0x4
/* 0180 */ addiu  $t3, $zero, 0x3
/* 0184 */ addu   $v1, $a0, $t4
/* 0188 */ sw     $t9, 0x108($sp)
/* 018C */ sb     $t3, 0x14E($sp)
/* 0190 */ addiu  $t6, $zero, 0x7
/* 0194 */ addiu  $t7, $zero, 0xE
/* 0198 */ addiu  $t8, $zero, 0x1E
/* 019C */ sw     $v0, 0x58($sp)
/* 01A0 */ sw     $v0, 0x70($sp)
/* 01A4 */ sw     $v0, 0xB8($sp)
/* 01A8 */ sw     $v0, 0xE8($sp)
/* 01AC */ sb     $t5, 0x106($sp)
/* 01B0 */ sw     $v0, 0x130($sp)
/* 01B4 */ sw     $t5, 0x388($sp)
/* 01B8 */ sw     $t6, 0x384($sp)
/* 01BC */ sb     $t7, 0x3A1($sp)
/* 01C0 */ sb     $t8, 0x3A3($sp)
/* 01C4 */ addiu  $t9, $zero, 0xB
/* 01C8 */ addiu  $t3, $sp, 0x348
/* 01CC */ sb     $zero, 0x5E($sp)
/* 01D0 */ swc1   $f0, 0x4C($sp)
/* 01D4 */ swc1   $f0, 0x50($sp)
/* 01D8 */ swc1   $f0, 0x54($sp)
/* 01DC */ sb     $zero, 0x76($sp)
/* 01E0 */ swc1   $f16, 0x64($sp)
/* 01E4 */ swc1   $f2, 0x68($sp)
/* 01E8 */ swc1   $f16, 0x6C($sp)
/* 01EC */ swc1   $f2, 0x7C($sp)
/* 01F0 */ swc1   $f18, 0x80($sp)
/* 01F4 */ swc1   $f2, 0x84($sp)
/* 01F8 */ swc1   $f0, 0x98($sp)
/* 01FC */ swc1   $f0, 0x9C($sp)
/* 0200 */ swc1   $f0, 0xAC($sp)
/* 0204 */ swc1   $f12, 0xB0($sp)
/* 0208 */ swc1   $f0, 0xB4($sp)
/* 020C */ sh     $zero, 0xD4($sp)
/* 0210 */ sw     $zero, 0xD0($sp)
/* 0214 */ swc1   $f0, 0xC4($sp)
/* 0218 */ swc1   $f0, 0xC8($sp)
/* 021C */ swc1   $f14, 0xCC($sp)
/* 0220 */ swc1   $f0, 0xDC($sp)
/* 0224 */ swc1   $f12, 0xE0($sp)
/* 0228 */ swc1   $f0, 0xE4($sp)
/* 022C */ sh     $zero, 0x104($sp)
/* 0230 */ sw     $zero, 0x100($sp)
/* 0234 */ swc1   $f0, 0xF4($sp)
/* 0238 */ swc1   $f0, 0xF8($sp)
/* 023C */ swc1   $f14, 0xFC($sp)
/* 0240 */ swc1   $f0, 0x10C($sp)
/* 0244 */ swc1   $f0, 0x110($sp)
/* 0248 */ swc1   $f0, 0x114($sp)
/* 024C */ swc1   $f0, 0x124($sp)
/* 0250 */ swc1   $f12, 0x128($sp)
/* 0254 */ swc1   $f0, 0x12C($sp)
/* 0258 */ sh     $zero, 0x14C($sp)
/* 025C */ sw     $zero, 0x148($sp)
/* 0260 */ swc1   $f0, 0x13C($sp)
/* 0264 */ swc1   $f0, 0x140($sp)
/* 0268 */ swc1   $f14, 0x144($sp)
/* 026C */ sb     $zero, 0x3A0($sp)
/* 0270 */ swc1   $f0, 0x374($sp)
/* 0274 */ swc1   $f0, 0x378($sp)
/* 0278 */ swc1   $f0, 0x37C($sp)
/* 027C */ swc1   $f0, 0x368($sp)
/* 0280 */ swc1   $f0, 0x36C($sp)
/* 0284 */ swc1   $f0, 0x370($sp)
/* 0288 */ swc1   $f18, 0x380($sp)
/* 028C */ sb     $zero, 0x3A2($sp)
/* 0290 */ sb     $t9, 0x3A5($sp)
/* 0294 */ addu   $v0, $a0, $t3
/* 0298 */ swc1   $f4, 0x94($sp)
/* 029C */ sh     $t2, 0x392($sp)
/* 02A0 */ sh     $t1, 0x390($sp)
/* 02A4 */ sh     $t0, 0x38E($sp)
/* 02A8 */ lh     $t8, 0x6($v1)
/* 02AC */ lh     $t7, 0x4($v1)
/* 02B0 */ lh     $t6, 0x2($v1)
/* 02B4 */ lh     $t5, 0x0($v1)
/* 02B8 */ lui    $at, 0xC01
/* 02BC */ ori    $at, $at, 0xC0
/* 02C0 */ sh     $t8, 0x4C($v0)
/* 02C4 */ sh     $t7, 0x4A($v0)
/* 02C8 */ sh     $t6, 0x48($v0)
/* 02CC */ sh     $t5, 0x46($v0)
/* 02D0 */ or     $v0, $a3, $at
/* 02D4 */ addiu  $t9, $sp, 0x48
/* 02D8 */ andi   $t0, $v0, 0x1
/* 02DC */ sw     $t9, 0x348($sp)
/* 02E0 */ beqz   $t0, .L358
/* 02E4 */ sw     $v0, 0x39C($sp)
/* 02E8 */ lw     $t1, 0x34C($sp)
/* 02EC */ lwc1   $f6, 0x374($sp)
/* 02F0 */ lwc1   $f8, 0x374($sp)
/* 02F4 */ beql   $t1, $zero, .L330
/* 02F8 */ lwc1   $f10, 0xC($a2)
/* 02FC */ lwc1   $f8, 0x18($t1)
/* 0300 */ lwc1   $f4, 0x378($sp)
/* 0304 */ add.s  $f10, $f6, $f8
/* 0308 */ swc1   $f10, 0x374($sp)
/* 030C */ lwc1   $f6, 0x1C($t1)
/* 0310 */ lwc1   $f10, 0x37C($sp)
/* 0314 */ add.s  $f8, $f4, $f6
/* 0318 */ swc1   $f8, 0x378($sp)
/* 031C */ lwc1   $f4, 0x20($t1)
/* 0320 */ add.s  $f6, $f10, $f4
/* 0324 */ b      .L358
/* 0328 */ swc1   $f6, 0x37C($sp)
/* 032C */ lwc1   $f10, 0xC($a2)
.L330:
/* 0330 */ lwc1   $f6, 0x378($sp)
/* 0334 */ add.s  $f4, $f8, $f10
/* 0338 */ swc1   $f4, 0x374($sp)
/* 033C */ lwc1   $f8, 0x10($a2)
/* 0340 */ lwc1   $f4, 0x37C($sp)
/* 0344 */ add.s  $f10, $f6, $f8
/* 0348 */ swc1   $f10, 0x378($sp)
/* 034C */ lwc1   $f6, 0x14($a2)
/* 0350 */ add.s  $f8, $f4, $f6
/* 0354 */ swc1   $f8, 0x37C($sp)
.L358:
/* 0358 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 035C */ lw     $t3, GOT_data($gp)
/* 0360 */ addiu  $t2, $zero, 0x18
/* 0364 */ lw     $t5, 0x0($t5)
/* 0368 */ addiu  $t4, $zero, 0x41
/* 036C */ addiu  $t3, $t3, %lo(data_D4)
/* 0370 */ sw     $t3, 0x14($sp)
/* 0374 */ sw     $t4, 0x18($sp)
/* 0378 */ sw     $t2, 0x10($sp)
/* 037C */ sw     $zero, 0x1C($sp)
/* 0380 */ lw     $t6, 0x0($t5)
/* 0384 */ lw     $a3, GOT_data($gp)
/* 0388 */ addiu  $a0, $sp, 0x348
/* 038C */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 0390 */ or     $a1, $zero, $zero
/* 0394 */ addiu  $a2, $zero, 0x15
/* 0398 */ jalr   $t9
/* 039C */ addiu  $a3, $a3, %lo(data_0)
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ lw     $ra, 0x2C($sp)
/* 03A8 */ addiu  $sp, $sp, 0x3A8
/* 03AC */ jr     $ra
/* 03B0 */ nop
/* 03B4 */ nop
/* 03B8 */ nop
/* 03BC */ nop

dll_rodata
ro_0:
    .word 0x40066666  # 2.1f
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
    .word 0x064003E8
    .word 0x0000001F
    .word 0x03620640
    .word 0x01F4000B
    .word 0x001F0362
    .word 0x0640FE0C
    .word 0x0016001F
    .word 0x00000640
    .word 0xFC180020
    .word 0x001FFC9E
    .word 0x0640FE0C
    .word 0x002A001F
    .word 0xFC9E0640
    .word 0x01F40034
    .word 0x001F0000
    .word 0x064003E8
    .word 0x003F001F
    .word 0x00001770
    .word 0x03E80000
    .word 0x003F0362
    .word 0x177001F4
    .word 0x000B003F
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x003F0000
    .word 0x1770FC18
    .word 0x0020003F
    .word 0xFC9E1770
    .word 0xFE0C002A
    .word 0x003FFC9E
    .word 0x177001F4
    .word 0x0034003F
    .word 0x00001770
    .word 0x03E8003F
    .word 0x003F0000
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
data_164:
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
