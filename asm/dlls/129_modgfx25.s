# DLL 129 (id 0x1019): modgfx25 (effect script for modgfx (DLL 14))
# text 0x440, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx25_ctor
dll_dtor   modgfx25_dtor
dll_export modgfx25_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx25_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx25_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx25_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# transporter: tube of light-blue streaks, 156 high, opens over 150 ticks, stays 250, closes; sound
# export 0
glabel modgfx25_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x4000
/* 0028 */ mtc1   $at, $f2
/* 002C */ lw     $at, GOT_ro($gp)
/* 0030 */ lw     $v0, GOT_data($gp)
/* 0034 */ lw     $t1, GOT_data($gp)
/* 0038 */ lwc1   $f12, %lo(ro_0)($at)
/* 003C */ lui    $at, 0x42C8
/* 0040 */ mtc1   $at, $f14
/* 0044 */ lui    $at, 0x4348
/* 0048 */ mtc1   $at, $f16
/* 004C */ addiu  $sp, $sp, -0x3A8
/* 0050 */ lui    $at, 0x3F80
/* 0054 */ mtc1   $at, $f18
/* 0058 */ mtc1   $zero, $f0
/* 005C */ sw     $ra, 0x2C($sp)
/* 0060 */ sw     $gp, 0x28($sp)
/* 0064 */ addiu  $t2, $sp, 0x48
/* 0068 */ lui    $v1, 0x40
/* 006C */ lui    $t0, 0x2
/* 0070 */ addiu  $v0, $v0, %lo(data_1B0)
/* 0074 */ addiu  $t1, $t1, %lo(data_1DC)
/* 0078 */ addiu  $t6, $zero, 0x15
/* 007C */ sh     $t6, 0x5C($sp)
/* 0080 */ addiu  $t5, $zero, 0x15
/* 0084 */ sh     $t5, 0xBC($sp)
/* 0088 */ addiu  $t6, $zero, 0x2
/* 008C */ sw     $t6, 0xA8($sp)
/* 0090 */ addiu  $t5, $zero, 0x4000
/* 0094 */ sw     $t5, 0xD8($sp)
/* 0098 */ addiu  $t6, $zero, 0x1
/* 009C */ sb     $t6, 0x106($sp)
/* 00A0 */ addiu  $t5, $zero, 0x3
/* 00A4 */ sb     $t5, 0x14E($sp)
/* 00A8 */ addiu  $t6, $zero, 0xE
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ sh     $t6, 0x14C($sp)
/* 00B4 */ addiu  $t5, $zero, 0x15
/* 00B8 */ sh     $t5, 0x17C($sp)
/* 00BC */ addiu  $t6, $zero, 0x2
/* 00C0 */ sw     $t6, 0x168($sp)
/* 00C4 */ subu   $t5, $t2, $t2
/* 00C8 */ lwc1   $f4, %lo(ro_4)($at)
/* 00CC */ addiu  $t6, $t5, 0x150
/* 00D0 */ lui    $at, 0x437F
/* 00D4 */ mtc1   $at, $f6
/* 00D8 */ lui    $at, 0xC2C8
/* 00DC */ mtc1   $at, $f8
/* 00E0 */ addiu  $at, $zero, 0x18
/* 00E4 */ div    $zero, $t6, $at
/* 00E8 */ addiu  $t8, $zero, 0x15
/* 00EC */ addiu  $t9, $zero, 0x2
/* 00F0 */ sh     $t8, 0x74($sp)
/* 00F4 */ sw     $t9, 0x60($sp)
/* 00F8 */ addiu  $t3, $zero, 0x124
/* 00FC */ sh     $t3, 0xA4($sp)
/* 0100 */ addiu  $t8, $zero, 0xE
/* 0104 */ addiu  $t9, $zero, 0x4
/* 0108 */ sh     $t8, 0xD4($sp)
/* 010C */ sw     $t9, 0xC0($sp)
/* 0110 */ addiu  $t3, $zero, 0x1
/* 0114 */ sb     $t3, 0xEE($sp)
/* 0118 */ addiu  $t8, $zero, 0x15
/* 011C */ addiu  $t9, $zero, 0x4000
/* 0120 */ addiu  $t7, $zero, 0x4
/* 0124 */ sh     $t8, 0x11C($sp)
/* 0128 */ sw     $t9, 0x108($sp)
/* 012C */ addiu  $t3, $zero, 0x3
/* 0130 */ sw     $t7, 0x48($sp)
/* 0134 */ addiu  $t4, $zero, 0x1
/* 0138 */ sb     $t3, 0x136($sp)
/* 013C */ addiu  $t8, $zero, 0x3
/* 0140 */ addiu  $t9, $zero, 0x15
/* 0144 */ sb     $t4, 0xBE($sp)
/* 0148 */ addiu  $t7, $zero, 0x1
/* 014C */ sb     $t8, 0x166($sp)
/* 0150 */ sh     $t9, 0x164($sp)
/* 0154 */ addiu  $t3, $zero, 0x4000
/* 0158 */ sb     $t7, 0xD6($sp)
/* 015C */ addiu  $t4, $zero, 0x15
/* 0160 */ sw     $t3, 0x150($sp)
/* 0164 */ addiu  $t8, $zero, 0x2
/* 0168 */ addiu  $t9, $zero, 0x7
/* 016C */ sh     $t4, 0xEC($sp)
/* 0170 */ addiu  $t7, $zero, 0x2
/* 0174 */ sw     $t8, 0x388($sp)
/* 0178 */ sw     $t9, 0x384($sp)
/* 017C */ addiu  $t3, $zero, 0xE
/* 0180 */ lw     $t9, GOT_data($gp)
/* 0184 */ lw     $t8, GOT_data($gp)
/* 0188 */ lw     $t5, GOT_data($gp)
/* 018C */ sb     $t7, 0x11E($sp)
/* 0190 */ addiu  $t4, $zero, 0x124
/* 0194 */ sb     $t3, 0x3A1($sp)
/* 0198 */ lw     $t3, GOT_data($gp)
/* 019C */ sh     $t4, 0x134($sp)
/* 01A0 */ addiu  $t7, $zero, 0x4
/* 01A4 */ sh     $a1, 0x38C($sp)
/* 01A8 */ sw     $t7, 0x138($sp)
/* 01AC */ addiu  $t4, $zero, 0x3
/* 01B0 */ sw     $a0, 0x34C($sp)
/* 01B4 */ addiu  $a1, $zero, 0x3
/* 01B8 */ lh     $t9, %lo(data_1F8+2)($t9)
/* 01BC */ lh     $t8, %lo(data_1F8)($t8)
/* 01C0 */ sw     $v1, 0x78($sp)
/* 01C4 */ sw     $v1, 0xF0($sp)
/* 01C8 */ sb     $t4, 0x17E($sp)
/* 01CC */ addiu  $t7, $zero, 0x3
/* 01D0 */ sw     $v1, 0x180($sp)
/* 01D4 */ sll    $a0, $a1, 1
/* 01D8 */ addiu  $t5, $t5, %lo(data_1F8)
/* 01DC */ lh     $t3, %lo(data_1FC)($t3)
/* 01E0 */ sb     $t7, 0x196($sp)
/* 01E4 */ addiu  $t4, $zero, 0x1E
/* 01E8 */ addu   $v1, $a0, $t5
/* 01EC */ sb     $t4, 0x3A3($sp)
/* 01F0 */ mflo   $t7
/* 01F4 */ sw     $v0, 0x58($sp)
/* 01F8 */ sw     $v0, 0x70($sp)
/* 01FC */ sw     $v0, 0xB8($sp)
/* 0200 */ sw     $v0, 0xE8($sp)
/* 0204 */ sw     $v0, 0x118($sp)
/* 0208 */ sw     $v0, 0x160($sp)
/* 020C */ sw     $v0, 0x178($sp)
/* 0210 */ sb     $t7, 0x3A5($sp)
/* 0214 */ addiu  $t4, $sp, 0x348
/* 0218 */ sh     $t9, 0x390($sp)
/* 021C */ sh     $t8, 0x38E($sp)
/* 0220 */ sb     $zero, 0x5E($sp)
/* 0224 */ swc1   $f0, 0x4C($sp)
/* 0228 */ swc1   $f0, 0x50($sp)
/* 022C */ swc1   $f0, 0x54($sp)
/* 0230 */ sb     $zero, 0x76($sp)
/* 0234 */ swc1   $f12, 0x64($sp)
/* 0238 */ swc1   $f2, 0x68($sp)
/* 023C */ swc1   $f12, 0x6C($sp)
/* 0240 */ sb     $zero, 0x8E($sp)
/* 0244 */ sh     $zero, 0x8C($sp)
/* 0248 */ sw     $zero, 0x88($sp)
/* 024C */ swc1   $f0, 0x7C($sp)
/* 0250 */ swc1   $f14, 0x80($sp)
/* 0254 */ swc1   $f0, 0x84($sp)
/* 0258 */ sb     $zero, 0xA6($sp)
/* 025C */ sw     $zero, 0xA0($sp)
/* 0260 */ sw     $t0, 0x90($sp)
/* 0264 */ swc1   $f0, 0x94($sp)
/* 0268 */ swc1   $f0, 0x98($sp)
/* 026C */ swc1   $f0, 0x9C($sp)
/* 0270 */ swc1   $f16, 0xAC($sp)
/* 0274 */ swc1   $f16, 0xB4($sp)
/* 0278 */ sw     $t1, 0xD0($sp)
/* 027C */ swc1   $f0, 0xC8($sp)
/* 0280 */ swc1   $f0, 0xCC($sp)
/* 0284 */ swc1   $f2, 0xDC($sp)
/* 0288 */ swc1   $f2, 0xE0($sp)
/* 028C */ swc1   $f0, 0xE4($sp)
/* 0290 */ sh     $zero, 0x104($sp)
/* 0294 */ sw     $zero, 0x100($sp)
/* 0298 */ swc1   $f0, 0xF4($sp)
/* 029C */ swc1   $f0, 0xFC($sp)
/* 02A0 */ swc1   $f2, 0x10C($sp)
/* 02A4 */ swc1   $f2, 0x110($sp)
/* 02A8 */ swc1   $f0, 0x114($sp)
/* 02AC */ sw     $zero, 0x130($sp)
/* 02B0 */ sw     $t0, 0x120($sp)
/* 02B4 */ swc1   $f0, 0x124($sp)
/* 02B8 */ swc1   $f0, 0x128($sp)
/* 02BC */ swc1   $f0, 0x12C($sp)
/* 02C0 */ sw     $t1, 0x148($sp)
/* 02C4 */ swc1   $f0, 0x13C($sp)
/* 02C8 */ swc1   $f0, 0x140($sp)
/* 02CC */ swc1   $f0, 0x144($sp)
/* 02D0 */ swc1   $f2, 0x154($sp)
/* 02D4 */ swc1   $f2, 0x158($sp)
/* 02D8 */ swc1   $f0, 0x15C($sp)
/* 02DC */ swc1   $f12, 0x16C($sp)
/* 02E0 */ swc1   $f18, 0x170($sp)
/* 02E4 */ swc1   $f12, 0x174($sp)
/* 02E8 */ sh     $zero, 0x194($sp)
/* 02EC */ sw     $zero, 0x190($sp)
/* 02F0 */ swc1   $f0, 0x184($sp)
/* 02F4 */ swc1   $f14, 0x188($sp)
/* 02F8 */ swc1   $f0, 0x18C($sp)
/* 02FC */ sb     $zero, 0x3A0($sp)
/* 0300 */ swc1   $f0, 0x374($sp)
/* 0304 */ swc1   $f0, 0x378($sp)
/* 0308 */ swc1   $f0, 0x37C($sp)
/* 030C */ swc1   $f0, 0x368($sp)
/* 0310 */ swc1   $f0, 0x36C($sp)
/* 0314 */ swc1   $f0, 0x370($sp)
/* 0318 */ swc1   $f18, 0x380($sp)
/* 031C */ sb     $zero, 0x3A2($sp)
/* 0320 */ addu   $v0, $a0, $t4
/* 0324 */ swc1   $f4, 0xB0($sp)
/* 0328 */ swc1   $f6, 0xC4($sp)
/* 032C */ swc1   $f8, 0xF8($sp)
/* 0330 */ sh     $t3, 0x392($sp)
/* 0334 */ lh     $t8, 0x4($v1)
/* 0338 */ lh     $t9, 0x6($v1)
/* 033C */ lh     $t7, 0x2($v1)
/* 0340 */ lh     $t6, 0x0($v1)
/* 0344 */ lui    $at, 0xC01
/* 0348 */ ori    $at, $at, 0xC0
/* 034C */ sh     $t8, 0x4A($v0)
/* 0350 */ sh     $t9, 0x4C($v0)
/* 0354 */ sh     $t7, 0x48($v0)
/* 0358 */ sh     $t6, 0x46($v0)
/* 035C */ or     $v0, $a3, $at
/* 0360 */ andi   $t3, $v0, 0x1
/* 0364 */ sw     $t2, 0x348($sp)
/* 0368 */ beqz   $t3, .L3E0
/* 036C */ sw     $v0, 0x39C($sp)
/* 0370 */ lw     $t4, 0x34C($sp)
/* 0374 */ lwc1   $f10, 0x374($sp)
/* 0378 */ lwc1   $f4, 0x374($sp)
/* 037C */ beql   $t4, $zero, .L3B8
/* 0380 */ lwc1   $f6, 0xC($a2)
/* 0384 */ lwc1   $f4, 0x18($t4)
/* 0388 */ lwc1   $f8, 0x378($sp)
/* 038C */ add.s  $f6, $f10, $f4
/* 0390 */ swc1   $f6, 0x374($sp)
/* 0394 */ lwc1   $f10, 0x1C($t4)
/* 0398 */ lwc1   $f6, 0x37C($sp)
/* 039C */ add.s  $f4, $f8, $f10
/* 03A0 */ swc1   $f4, 0x378($sp)
/* 03A4 */ lwc1   $f8, 0x20($t4)
/* 03A8 */ add.s  $f10, $f6, $f8
/* 03AC */ b      .L3E0
/* 03B0 */ swc1   $f10, 0x37C($sp)
/* 03B4 */ lwc1   $f6, 0xC($a2)
.L3B8:
/* 03B8 */ lwc1   $f10, 0x378($sp)
/* 03BC */ add.s  $f8, $f4, $f6
/* 03C0 */ swc1   $f8, 0x374($sp)
/* 03C4 */ lwc1   $f4, 0x10($a2)
/* 03C8 */ lwc1   $f8, 0x37C($sp)
/* 03CC */ add.s  $f6, $f10, $f4
/* 03D0 */ swc1   $f6, 0x378($sp)
/* 03D4 */ lwc1   $f10, 0x14($a2)
/* 03D8 */ add.s  $f4, $f8, $f10
/* 03DC */ swc1   $f4, 0x37C($sp)
.L3E0:
/* 03E0 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 03E4 */ lw     $t6, GOT_data($gp)
/* 03E8 */ addiu  $t5, $zero, 0x18
/* 03EC */ lw     $t8, 0x0($t8)
/* 03F0 */ addiu  $t7, $zero, 0x154
/* 03F4 */ addiu  $t6, $t6, %lo(data_D4)
/* 03F8 */ sw     $t6, 0x14($sp)
/* 03FC */ sw     $t7, 0x18($sp)
/* 0400 */ sw     $t5, 0x10($sp)
/* 0404 */ sw     $zero, 0x1C($sp)
/* 0408 */ lw     $t9, 0x0($t8)
/* 040C */ lw     $a3, GOT_data($gp)
/* 0410 */ addiu  $a0, $sp, 0x348
/* 0414 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0418 */ or     $a1, $zero, $zero
/* 041C */ addiu  $a2, $zero, 0x15
/* 0420 */ jalr   $t9
/* 0424 */ addiu  $a3, $a3, %lo(data_0)
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ lw     $ra, 0x2C($sp)
/* 0430 */ addiu  $sp, $sp, 0x3A8
/* 0434 */ jr     $ra
/* 0438 */ nop
/* 043C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3FA66666  # 1.3f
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
    .word 0x00FA0032
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
