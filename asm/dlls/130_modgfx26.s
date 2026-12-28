# DLL 130 (id 0x101A): modgfx26 (effect script for modgfx (DLL 14))
# text 0x3A0, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx26_ctor
dll_dtor   modgfx26_dtor
dll_export modgfx26_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx26_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx26_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx26_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# transporter: wider tube (26 units) of light-blue streaks, opens over 150 ticks, stays 300, fades
# export 0
glabel modgfx26_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x4000
/* 0028 */ mtc1   $at, $f2
/* 002C */ lw     $at, GOT_ro($gp)
/* 0030 */ lw     $v0, GOT_data($gp)
/* 0034 */ lw     $v1, GOT_data($gp)
/* 0038 */ addiu  $sp, $sp, -0x3A8
/* 003C */ lwc1   $f12, %lo(ro_0)($at)
/* 0040 */ lui    $at, 0x4396
/* 0044 */ mtc1   $at, $f14
/* 0048 */ mtc1   $zero, $f0
/* 004C */ sw     $ra, 0x2C($sp)
/* 0050 */ sw     $gp, 0x28($sp)
/* 0054 */ addiu  $t0, $sp, 0x48
/* 0058 */ addiu  $v0, $v0, %lo(data_1B0)
/* 005C */ addiu  $v1, $v1, %lo(data_1DC)
/* 0060 */ lw     $at, GOT_ro($gp)
/* 0064 */ addiu  $t8, $zero, 0x15
/* 0068 */ sh     $t8, 0x74($sp)
/* 006C */ lwc1   $f4, %lo(ro_4)($at)
/* 0070 */ addiu  $t9, $zero, 0x2
/* 0074 */ lui    $at, 0x437F
/* 0078 */ mtc1   $at, $f6
/* 007C */ sw     $t9, 0x60($sp)
/* 0080 */ addiu  $t8, $zero, 0x1
/* 0084 */ sb     $t8, 0xD6($sp)
/* 0088 */ addiu  $t9, $zero, 0x15
/* 008C */ lui    $at, 0xC316
/* 0090 */ mtc1   $at, $f8
/* 0094 */ sh     $t9, 0xD4($sp)
/* 0098 */ addiu  $t8, $zero, 0x15
/* 009C */ sh     $t8, 0x11C($sp)
/* 00A0 */ addiu  $t9, $zero, 0x4000
/* 00A4 */ lui    $at, 0x3F80
/* 00A8 */ mtc1   $at, $f10
/* 00AC */ sw     $t9, 0x108($sp)
/* 00B0 */ subu   $t8, $t0, $t0
/* 00B4 */ addiu  $t9, $t8, 0xF0
/* 00B8 */ addiu  $at, $zero, 0x18
/* 00BC */ div    $zero, $t9, $at
/* 00C0 */ addiu  $t6, $zero, 0x15
/* 00C4 */ sh     $t6, 0x5C($sp)
/* 00C8 */ addiu  $t6, $zero, 0xE
/* 00CC */ addiu  $t3, $zero, 0x15
/* 00D0 */ sh     $t6, 0xBC($sp)
/* 00D4 */ addiu  $t2, $zero, 0x1
/* 00D8 */ sh     $t3, 0xA4($sp)
/* 00DC */ addiu  $t6, $zero, 0x4000
/* 00E0 */ addiu  $t4, $zero, 0x2
/* 00E4 */ addiu  $t3, $zero, 0x100
/* 00E8 */ sw     $t6, 0xF0($sp)
/* 00EC */ sb     $t2, 0xA6($sp)
/* 00F0 */ sb     $t2, 0xEE($sp)
/* 00F4 */ sw     $t3, 0xD8($sp)
/* 00F8 */ addiu  $t6, $zero, 0xE
/* 00FC */ lui    $t1, 0x40
/* 0100 */ addiu  $t2, $zero, 0xE
/* 0104 */ addiu  $t3, $zero, 0x4
/* 0108 */ sb     $t6, 0x3A1($sp)
/* 010C */ lw     $t6, GOT_data($gp)
/* 0110 */ addiu  $t7, $zero, 0x4
/* 0114 */ sw     $t1, 0x78($sp)
/* 0118 */ sw     $t4, 0x90($sp)
/* 011C */ addiu  $t5, $zero, 0x1
/* 0120 */ sb     $t4, 0x106($sp)
/* 0124 */ sh     $t2, 0x134($sp)
/* 0128 */ sw     $t3, 0x120($sp)
/* 012C */ sw     $t4, 0x388($sp)
/* 0130 */ lw     $t4, GOT_data($gp)
/* 0134 */ lw     $t3, GOT_data($gp)
/* 0138 */ lw     $t2, GOT_data($gp)
/* 013C */ sb     $t5, 0xBE($sp)
/* 0140 */ addiu  $t1, $zero, 0x4000
/* 0144 */ sh     $a1, 0x38C($sp)
/* 0148 */ sw     $t7, 0x48($sp)
/* 014C */ sw     $t7, 0xA8($sp)
/* 0150 */ sw     $t1, 0xC0($sp)
/* 0154 */ addiu  $t5, $zero, 0x15
/* 0158 */ sw     $a0, 0x34C($sp)
/* 015C */ addiu  $a1, $zero, 0x3
/* 0160 */ sw     $v1, 0xB8($sp)
/* 0164 */ sh     $t5, 0x104($sp)
/* 0168 */ addiu  $t7, $zero, 0x3
/* 016C */ addiu  $t1, $zero, 0x3
/* 0170 */ sw     $v1, 0x130($sp)
/* 0174 */ sll    $a0, $a1, 1
/* 0178 */ addiu  $t6, $t6, %lo(data_1F8)
/* 017C */ lh     $t4, %lo(data_1FC)($t4)
/* 0180 */ lh     $t3, %lo(data_1F8+2)($t3)
/* 0184 */ lh     $t2, %lo(data_1F8)($t2)
/* 0188 */ sb     $t7, 0x11E($sp)
/* 018C */ sb     $t1, 0x136($sp)
/* 0190 */ addiu  $t5, $zero, 0x7
/* 0194 */ addu   $v1, $a0, $t6
/* 0198 */ sw     $t5, 0x384($sp)
/* 019C */ addiu  $t7, $zero, 0x1E
/* 01A0 */ mflo   $t1
/* 01A4 */ sw     $v0, 0x58($sp)
/* 01A8 */ sw     $v0, 0x70($sp)
/* 01AC */ sw     $v0, 0xA0($sp)
/* 01B0 */ sw     $v0, 0xD0($sp)
/* 01B4 */ sw     $v0, 0x100($sp)
/* 01B8 */ sw     $v0, 0x118($sp)
/* 01BC */ sb     $t7, 0x3A3($sp)
/* 01C0 */ sb     $t1, 0x3A5($sp)
/* 01C4 */ addiu  $t5, $sp, 0x348
/* 01C8 */ sb     $zero, 0x5E($sp)
/* 01CC */ swc1   $f0, 0x4C($sp)
/* 01D0 */ swc1   $f0, 0x50($sp)
/* 01D4 */ swc1   $f0, 0x54($sp)
/* 01D8 */ sb     $zero, 0x76($sp)
/* 01DC */ swc1   $f12, 0x64($sp)
/* 01E0 */ swc1   $f2, 0x68($sp)
/* 01E4 */ swc1   $f12, 0x6C($sp)
/* 01E8 */ sb     $zero, 0x8E($sp)
/* 01EC */ sh     $zero, 0x8C($sp)
/* 01F0 */ sw     $zero, 0x88($sp)
/* 01F4 */ swc1   $f0, 0x7C($sp)
/* 01F8 */ swc1   $f0, 0x80($sp)
/* 01FC */ swc1   $f0, 0x84($sp)
/* 0200 */ swc1   $f14, 0x94($sp)
/* 0204 */ swc1   $f14, 0x9C($sp)
/* 0208 */ swc1   $f0, 0xB0($sp)
/* 020C */ swc1   $f0, 0xB4($sp)
/* 0210 */ swc1   $f2, 0xC4($sp)
/* 0214 */ swc1   $f2, 0xC8($sp)
/* 0218 */ swc1   $f0, 0xCC($sp)
/* 021C */ sh     $zero, 0xEC($sp)
/* 0220 */ sw     $zero, 0xE8($sp)
/* 0224 */ swc1   $f0, 0xDC($sp)
/* 0228 */ swc1   $f0, 0xE0($sp)
/* 022C */ swc1   $f2, 0xF4($sp)
/* 0230 */ swc1   $f2, 0xF8($sp)
/* 0234 */ swc1   $f0, 0xFC($sp)
/* 0238 */ swc1   $f2, 0x10C($sp)
/* 023C */ swc1   $f2, 0x110($sp)
/* 0240 */ swc1   $f0, 0x114($sp)
/* 0244 */ swc1   $f0, 0x124($sp)
/* 0248 */ swc1   $f0, 0x128($sp)
/* 024C */ swc1   $f0, 0x12C($sp)
/* 0250 */ sb     $zero, 0x3A0($sp)
/* 0254 */ swc1   $f0, 0x374($sp)
/* 0258 */ swc1   $f0, 0x378($sp)
/* 025C */ swc1   $f0, 0x37C($sp)
/* 0260 */ swc1   $f0, 0x368($sp)
/* 0264 */ swc1   $f0, 0x36C($sp)
/* 0268 */ swc1   $f0, 0x370($sp)
/* 026C */ sb     $zero, 0x3A2($sp)
/* 0270 */ addu   $v0, $a0, $t5
/* 0274 */ swc1   $f4, 0x98($sp)
/* 0278 */ swc1   $f6, 0xAC($sp)
/* 027C */ swc1   $f8, 0xE4($sp)
/* 0280 */ swc1   $f10, 0x380($sp)
/* 0284 */ sh     $t4, 0x392($sp)
/* 0288 */ sh     $t3, 0x390($sp)
/* 028C */ sh     $t2, 0x38E($sp)
/* 0290 */ lh     $t1, 0x6($v1)
/* 0294 */ lh     $t7, 0x0($v1)
/* 0298 */ lh     $t8, 0x2($v1)
/* 029C */ lh     $t9, 0x4($v1)
/* 02A0 */ lui    $at, 0xC01
/* 02A4 */ ori    $at, $at, 0xC0
/* 02A8 */ sh     $t1, 0x4C($v0)
/* 02AC */ sh     $t7, 0x46($v0)
/* 02B0 */ sh     $t8, 0x48($v0)
/* 02B4 */ sh     $t9, 0x4A($v0)
/* 02B8 */ or     $v0, $a3, $at
/* 02BC */ andi   $t2, $v0, 0x1
/* 02C0 */ sw     $t0, 0x348($sp)
/* 02C4 */ beqz   $t2, .L33C
/* 02C8 */ sw     $v0, 0x39C($sp)
/* 02CC */ lw     $t3, 0x34C($sp)
/* 02D0 */ lwc1   $f16, 0x374($sp)
/* 02D4 */ lwc1   $f6, 0x374($sp)
/* 02D8 */ beql   $t3, $zero, .L314
/* 02DC */ lwc1   $f8, 0xC($a2)
/* 02E0 */ lwc1   $f18, 0x18($t3)
/* 02E4 */ lwc1   $f6, 0x378($sp)
/* 02E8 */ add.s  $f4, $f16, $f18
/* 02EC */ lwc1   $f16, 0x37C($sp)
/* 02F0 */ swc1   $f4, 0x374($sp)
/* 02F4 */ lwc1   $f8, 0x1C($t3)
/* 02F8 */ add.s  $f10, $f6, $f8
/* 02FC */ swc1   $f10, 0x378($sp)
/* 0300 */ lwc1   $f18, 0x20($t3)
/* 0304 */ add.s  $f4, $f16, $f18
/* 0308 */ b      .L33C
/* 030C */ swc1   $f4, 0x37C($sp)
/* 0310 */ lwc1   $f8, 0xC($a2)
.L314:
/* 0314 */ lwc1   $f16, 0x378($sp)
/* 0318 */ add.s  $f10, $f6, $f8
/* 031C */ lwc1   $f6, 0x37C($sp)
/* 0320 */ swc1   $f10, 0x374($sp)
/* 0324 */ lwc1   $f18, 0x10($a2)
/* 0328 */ add.s  $f4, $f16, $f18
/* 032C */ swc1   $f4, 0x378($sp)
/* 0330 */ lwc1   $f8, 0x14($a2)
/* 0334 */ add.s  $f10, $f6, $f8
/* 0338 */ swc1   $f10, 0x37C($sp)
.L33C:
/* 033C */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0340 */ lw     $t5, GOT_data($gp)
/* 0344 */ addiu  $t4, $zero, 0x18
/* 0348 */ lw     $t7, 0x0($t7)
/* 034C */ addiu  $t6, $zero, 0x154
/* 0350 */ addiu  $t5, $t5, %lo(data_D4)
/* 0354 */ sw     $t5, 0x14($sp)
/* 0358 */ sw     $t6, 0x18($sp)
/* 035C */ sw     $t4, 0x10($sp)
/* 0360 */ sw     $zero, 0x1C($sp)
/* 0364 */ lw     $t8, 0x0($t7)
/* 0368 */ lw     $a3, GOT_data($gp)
/* 036C */ addiu  $a0, $sp, 0x348
/* 0370 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 0374 */ or     $a1, $zero, $zero
/* 0378 */ addiu  $a2, $zero, 0x15
/* 037C */ jalr   $t9
/* 0380 */ addiu  $a3, $a3, %lo(data_0)
/* 0384 */ lw     $gp, 0x28($sp)
/* 0388 */ lw     $ra, 0x2C($sp)
/* 038C */ addiu  $sp, $sp, 0x3A8
/* 0390 */ jr     $ra
/* 0394 */ nop
/* 0398 */ nop
/* 039C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3F99999A  # 1.2f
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
    .word 0xFE0C0016
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x000B0000
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000000
    .word 0x01F403E8
    .word 0x0000000F
    .word 0x036201F4
    .word 0x01F4000B
    .word 0x000F0362
    .word 0x01F4FE0C
    .word 0x0016000F
    .word 0x000001F4
    .word 0xFC180020
    .word 0x000FFC9E
    .word 0x01F4FE0C
    .word 0x0016000F
    .word 0xFC9E01F4
    .word 0x01F4000B
    .word 0x000F0000
    .word 0x01F403E8
    .word 0x0000000F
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
    .word 0xFE0C0016
    .word 0x007FFC9E
    .word 0x177001F4
    .word 0x000B007F
    .word 0x00001770
    .word 0x03E80000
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
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1F8:
    .word 0x00000096
data_1FC:
    .word 0x012C0032
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
