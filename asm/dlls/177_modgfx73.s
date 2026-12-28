# DLL 177 (id 0x1049): modgfx73 (effect script for modgfx (DLL 14))
# text 0x440, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx73_ctor
dll_dtor   modgfx73_dtor
dll_export modgfx73_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx73_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx73_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx73_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# long purple beam that pulses until modgfxFinish, with particles 1757 and 1758 (boss Drakor)
# export 0
glabel modgfx73_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0xC0C0
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lui    $at, 0x40A0
/* 0038 */ mtc1   $at, $f14
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ lw     $v0, GOT_data($gp)
/* 0044 */ addiu  $sp, $sp, -0x3A8
/* 0048 */ lwc1   $f16, %lo(ro_0)($at)
/* 004C */ lui    $at, 0x4060
/* 0050 */ mtc1   $at, $f18
/* 0054 */ mtc1   $zero, $f0
/* 0058 */ sw     $ra, 0x2C($sp)
/* 005C */ sw     $gp, 0x28($sp)
/* 0060 */ addiu  $t0, $sp, 0x48
/* 0064 */ lui    $v1, 0x80
/* 0068 */ addiu  $v0, $v0, %lo(data_1B0)
/* 006C */ lw     $at, GOT_ro($gp)
/* 0070 */ addiu  $t2, $zero, 0x15
/* 0074 */ addiu  $t3, $zero, 0x4
/* 0078 */ lwc1   $f4, %lo(ro_4)($at)
/* 007C */ sw     $t3, 0x78($sp)
/* 0080 */ lui    $at, 0x437F
/* 0084 */ mtc1   $at, $f6
/* 0088 */ addiu  $t3, $zero, 0x4000
/* 008C */ sh     $t2, 0x8C($sp)
/* 0090 */ lui    $at, 0x43FA
/* 0094 */ sh     $t2, 0xD4($sp)
/* 0098 */ sh     $t2, 0x11C($sp)
/* 009C */ mtc1   $at, $f8
/* 00A0 */ sw     $t3, 0xC0($sp)
/* 00A4 */ sw     $t3, 0x108($sp)
/* 00A8 */ addiu  $t2, $zero, 0x5
/* 00AC */ sb     $t2, 0x17E($sp)
/* 00B0 */ addiu  $t3, $zero, 0x6DD
/* 00B4 */ lui    $at, 0x4000
/* 00B8 */ mtc1   $at, $f10
/* 00BC */ sh     $t3, 0x17C($sp)
/* 00C0 */ subu   $t2, $t0, $t0
/* 00C4 */ addiu  $t3, $t2, 0x150
/* 00C8 */ addiu  $at, $zero, 0x18
/* 00CC */ div    $zero, $t3, $at
/* 00D0 */ addiu  $t6, $zero, 0x15
/* 00D4 */ addiu  $t7, $zero, 0x4
/* 00D8 */ sh     $t6, 0x5C($sp)
/* 00DC */ sw     $t7, 0x48($sp)
/* 00E0 */ addiu  $t9, $zero, 0x2
/* 00E4 */ addiu  $t5, $zero, 0x15
/* 00E8 */ addiu  $t6, $zero, 0x4000
/* 00EC */ addiu  $t7, $zero, 0x1
/* 00F0 */ sh     $t5, 0xA4($sp)
/* 00F4 */ sw     $t6, 0x90($sp)
/* 00F8 */ sb     $t7, 0xBE($sp)
/* 00FC */ sw     $t9, 0x60($sp)
/* 0100 */ sw     $t9, 0xA8($sp)
/* 0104 */ addiu  $t5, $zero, 0x1
/* 0108 */ addiu  $t6, $zero, 0x2000
/* 010C */ addiu  $t7, $zero, 0x4
/* 0110 */ sw     $t9, 0xF0($sp)
/* 0114 */ sh     $t5, 0xEC($sp)
/* 0118 */ sw     $t6, 0xD8($sp)
/* 011C */ sb     $t7, 0x106($sp)
/* 0120 */ addiu  $t9, $zero, 0x5
/* 0124 */ addiu  $t1, $zero, 0x1
/* 0128 */ addiu  $t4, $zero, 0x1
/* 012C */ addiu  $t5, $zero, 0x6DD
/* 0130 */ addiu  $t6, $zero, 0x5
/* 0134 */ addiu  $t7, $zero, 0x15
/* 0138 */ sb     $t9, 0x166($sp)
/* 013C */ addiu  $t8, $zero, 0x15
/* 0140 */ sb     $t1, 0x8E($sp)
/* 0144 */ sb     $t4, 0xA6($sp)
/* 0148 */ sh     $t5, 0x134($sp)
/* 014C */ sb     $t6, 0x14E($sp)
/* 0150 */ sh     $t7, 0x14C($sp)
/* 0154 */ addiu  $t9, $zero, 0xE
/* 0158 */ addiu  $t1, $zero, 0x2
/* 015C */ addiu  $t4, $zero, 0x3
/* 0160 */ addiu  $t5, $zero, 0x4
/* 0164 */ addiu  $t6, $zero, 0x2000
/* 0168 */ addiu  $t7, $zero, 0x2
/* 016C */ sb     $t9, 0x3A1($sp)
/* 0170 */ lw     $t9, GOT_data($gp)
/* 0174 */ sb     $t1, 0xD6($sp)
/* 0178 */ sb     $t4, 0xEE($sp)
/* 017C */ sh     $t5, 0x194($sp)
/* 0180 */ sw     $t6, 0x180($sp)
/* 0184 */ sw     $t7, 0x388($sp)
/* 0188 */ lw     $t7, GOT_data($gp)
/* 018C */ lw     $t6, GOT_data($gp)
/* 0190 */ lw     $t5, GOT_data($gp)
/* 0194 */ sh     $t8, 0x74($sp)
/* 0198 */ sh     $t8, 0xBC($sp)
/* 019C */ sh     $t8, 0x104($sp)
/* 01A0 */ addiu  $t1, $zero, 0x4
/* 01A4 */ addiu  $t4, $zero, 0x4
/* 01A8 */ sh     $a1, 0x38C($sp)
/* 01AC */ sb     $t1, 0x11E($sp)
/* 01B0 */ sb     $t4, 0x136($sp)
/* 01B4 */ addiu  $t8, $zero, 0x4000
/* 01B8 */ sw     $a0, 0x34C($sp)
/* 01BC */ addiu  $a1, $zero, 0x3
/* 01C0 */ sw     $v1, 0x120($sp)
/* 01C4 */ sw     $t8, 0x138($sp)
/* 01C8 */ addiu  $t1, $zero, 0x6DE
/* 01CC */ sw     $v1, 0x150($sp)
/* 01D0 */ sw     $v1, 0x168($sp)
/* 01D4 */ addiu  $t4, $zero, 0x6
/* 01D8 */ sll    $a0, $a1, 1
/* 01DC */ addiu  $t9, $t9, %lo(data_1F8)
/* 01E0 */ lh     $t7, %lo(data_1FC)($t7)
/* 01E4 */ lh     $t6, %lo(data_1F8+2)($t6)
/* 01E8 */ lh     $t5, %lo(data_1F8)($t5)
/* 01EC */ sh     $t1, 0x164($sp)
/* 01F0 */ sb     $t4, 0x196($sp)
/* 01F4 */ addiu  $t8, $zero, 0x7
/* 01F8 */ addu   $v1, $a0, $t9
/* 01FC */ sw     $t8, 0x384($sp)
/* 0200 */ addiu  $t1, $zero, 0x1E
/* 0204 */ mflo   $t4
/* 0208 */ sw     $v0, 0x58($sp)
/* 020C */ sw     $v0, 0x70($sp)
/* 0210 */ sw     $v0, 0x88($sp)
/* 0214 */ sw     $v0, 0xA0($sp)
/* 0218 */ sw     $v0, 0xB8($sp)
/* 021C */ sw     $v0, 0xD0($sp)
/* 0220 */ sw     $v0, 0x100($sp)
/* 0224 */ sw     $v0, 0x118($sp)
/* 0228 */ sw     $v0, 0x148($sp)
/* 022C */ sb     $t1, 0x3A3($sp)
/* 0230 */ sb     $t4, 0x3A5($sp)
/* 0234 */ addiu  $t8, $sp, 0x348
/* 0238 */ sb     $zero, 0x5E($sp)
/* 023C */ swc1   $f0, 0x4C($sp)
/* 0240 */ swc1   $f0, 0x50($sp)
/* 0244 */ swc1   $f0, 0x54($sp)
/* 0248 */ sb     $zero, 0x76($sp)
/* 024C */ swc1   $f16, 0x64($sp)
/* 0250 */ swc1   $f16, 0x68($sp)
/* 0254 */ swc1   $f0, 0x80($sp)
/* 0258 */ swc1   $f0, 0x84($sp)
/* 025C */ swc1   $f2, 0x94($sp)
/* 0260 */ swc1   $f12, 0x98($sp)
/* 0264 */ swc1   $f0, 0x9C($sp)
/* 0268 */ swc1   $f14, 0xAC($sp)
/* 026C */ swc1   $f14, 0xB0($sp)
/* 0270 */ swc1   $f2, 0xC4($sp)
/* 0274 */ swc1   $f12, 0xC8($sp)
/* 0278 */ swc1   $f0, 0xCC($sp)
/* 027C */ sw     $zero, 0xE8($sp)
/* 0280 */ swc1   $f0, 0xDC($sp)
/* 0284 */ swc1   $f0, 0xE0($sp)
/* 0288 */ swc1   $f0, 0xE4($sp)
/* 028C */ swc1   $f18, 0xF4($sp)
/* 0290 */ swc1   $f18, 0xF8($sp)
/* 0294 */ swc1   $f2, 0xFC($sp)
/* 0298 */ swc1   $f2, 0x10C($sp)
/* 029C */ swc1   $f12, 0x110($sp)
/* 02A0 */ swc1   $f0, 0x114($sp)
/* 02A4 */ sw     $zero, 0x130($sp)
/* 02A8 */ swc1   $f2, 0x124($sp)
/* 02AC */ swc1   $f0, 0x128($sp)
/* 02B0 */ swc1   $f0, 0x12C($sp)
/* 02B4 */ swc1   $f2, 0x13C($sp)
/* 02B8 */ swc1   $f12, 0x140($sp)
/* 02BC */ swc1   $f0, 0x144($sp)
/* 02C0 */ sw     $zero, 0x160($sp)
/* 02C4 */ swc1   $f14, 0x154($sp)
/* 02C8 */ swc1   $f0, 0x158($sp)
/* 02CC */ swc1   $f0, 0x15C($sp)
/* 02D0 */ sw     $zero, 0x178($sp)
/* 02D4 */ swc1   $f2, 0x16C($sp)
/* 02D8 */ swc1   $f0, 0x170($sp)
/* 02DC */ swc1   $f0, 0x174($sp)
/* 02E0 */ sw     $zero, 0x190($sp)
/* 02E4 */ swc1   $f0, 0x184($sp)
/* 02E8 */ swc1   $f0, 0x188($sp)
/* 02EC */ swc1   $f0, 0x18C($sp)
/* 02F0 */ sb     $zero, 0x3A0($sp)
/* 02F4 */ swc1   $f0, 0x374($sp)
/* 02F8 */ swc1   $f0, 0x378($sp)
/* 02FC */ swc1   $f0, 0x37C($sp)
/* 0300 */ swc1   $f0, 0x368($sp)
/* 0304 */ swc1   $f0, 0x36C($sp)
/* 0308 */ swc1   $f0, 0x370($sp)
/* 030C */ sb     $zero, 0x3A2($sp)
/* 0310 */ addu   $v0, $a0, $t8
/* 0314 */ swc1   $f4, 0x6C($sp)
/* 0318 */ swc1   $f6, 0x7C($sp)
/* 031C */ swc1   $f8, 0xB4($sp)
/* 0320 */ swc1   $f10, 0x380($sp)
/* 0324 */ sh     $t7, 0x392($sp)
/* 0328 */ sh     $t6, 0x390($sp)
/* 032C */ sh     $t5, 0x38E($sp)
/* 0330 */ lh     $t4, 0x6($v1)
/* 0334 */ lh     $t1, 0x0($v1)
/* 0338 */ lh     $t2, 0x2($v1)
/* 033C */ lh     $t3, 0x4($v1)
/* 0340 */ lui    $at, 0xC01
/* 0344 */ ori    $at, $at, 0x4C0
/* 0348 */ sh     $t4, 0x4C($v0)
/* 034C */ sh     $t1, 0x46($v0)
/* 0350 */ sh     $t2, 0x48($v0)
/* 0354 */ sh     $t3, 0x4A($v0)
/* 0358 */ or     $v0, $a3, $at
/* 035C */ andi   $t5, $v0, 0x1
/* 0360 */ sw     $t0, 0x348($sp)
/* 0364 */ beqz   $t5, .L3DC
/* 0368 */ sw     $v0, 0x39C($sp)
/* 036C */ lw     $t6, 0x34C($sp)
/* 0370 */ lwc1   $f4, 0x374($sp)
/* 0374 */ lwc1   $f6, 0x374($sp)
/* 0378 */ beql   $t6, $zero, .L3B4
/* 037C */ lwc1   $f8, 0xC($a2)
/* 0380 */ lwc1   $f6, 0x18($t6)
/* 0384 */ lwc1   $f10, 0x378($sp)
/* 0388 */ add.s  $f8, $f4, $f6
/* 038C */ swc1   $f8, 0x374($sp)
/* 0390 */ lwc1   $f4, 0x1C($t6)
/* 0394 */ lwc1   $f8, 0x37C($sp)
/* 0398 */ add.s  $f6, $f10, $f4
/* 039C */ swc1   $f6, 0x378($sp)
/* 03A0 */ lwc1   $f10, 0x20($t6)
/* 03A4 */ add.s  $f4, $f8, $f10
/* 03A8 */ b      .L3DC
/* 03AC */ swc1   $f4, 0x37C($sp)
/* 03B0 */ lwc1   $f8, 0xC($a2)
.L3B4:
/* 03B4 */ lwc1   $f4, 0x378($sp)
/* 03B8 */ add.s  $f10, $f6, $f8
/* 03BC */ swc1   $f10, 0x374($sp)
/* 03C0 */ lwc1   $f6, 0x10($a2)
/* 03C4 */ lwc1   $f10, 0x37C($sp)
/* 03C8 */ add.s  $f8, $f4, $f6
/* 03CC */ swc1   $f8, 0x378($sp)
/* 03D0 */ lwc1   $f4, 0x14($a2)
/* 03D4 */ add.s  $f6, $f10, $f4
/* 03D8 */ swc1   $f6, 0x37C($sp)
.L3DC:
/* 03DC */ lw     $t1, GOT_gDLL_modgfx($gp)
/* 03E0 */ lw     $t8, GOT_data($gp)
/* 03E4 */ addiu  $t7, $zero, 0x18
/* 03E8 */ lw     $t1, 0x0($t1)
/* 03EC */ addiu  $t9, $zero, 0x203
/* 03F0 */ addiu  $t8, $t8, %lo(data_D4)
/* 03F4 */ sw     $t8, 0x14($sp)
/* 03F8 */ sw     $t9, 0x18($sp)
/* 03FC */ sw     $t7, 0x10($sp)
/* 0400 */ sw     $zero, 0x1C($sp)
/* 0404 */ lw     $t2, 0x0($t1)
/* 0408 */ lw     $a3, GOT_data($gp)
/* 040C */ addiu  $a0, $sp, 0x348
/* 0410 */ lw     $t9, 0x8($t2)  # gDLL_modgfx[1]
/* 0414 */ or     $a1, $zero, $zero
/* 0418 */ addiu  $a2, $zero, 0x15
/* 041C */ jalr   $t9
/* 0420 */ addiu  $a3, $a3, %lo(data_0)
/* 0424 */ lw     $gp, 0x28($sp)
/* 0428 */ lw     $ra, 0x2C($sp)
/* 042C */ addiu  $sp, $sp, 0x3A8
/* 0430 */ jr     $ra
/* 0434 */ nop
/* 0438 */ nop
/* 043C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000362
    .word 0x01F40000
    .word 0x000B0000
    .word 0x0362FE0C
    .word 0x00000016
    .word 0x00000000
    .word 0xFC180000
    .word 0x00200000
    .word 0xFC9EFE0C
    .word 0x00000016
    .word 0x0000FC9E
    .word 0x01F40000
    .word 0x000B0000
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000000
    .word 0x03E801F4
    .word 0x00000078
    .word 0x036201F4
    .word 0x01F4000B
    .word 0x00780362
    .word 0xFE0C01F4
    .word 0x00160078
    .word 0x0000FC18
    .word 0x01F40020
    .word 0x0078FC9E
    .word 0xFE0C01F4
    .word 0x00160078
    .word 0xFC9E01F4
    .word 0x01F4000B
    .word 0x00780000
    .word 0x03E801F4
    .word 0x00000078
    .word 0x000003E8
    .word 0x03E80000
    .word 0x00F80362
    .word 0x01F403E8
    .word 0x000B00F8
    .word 0x0362FE0C
    .word 0x03E80016
    .word 0x00F80000
    .word 0xFC1803E8
    .word 0x002000F8
    .word 0xFC9EFE0C
    .word 0x03E80016
    .word 0x00F8FC9E
    .word 0x01F403E8
    .word 0x000B00F8
    .word 0x000003E8
    .word 0x03E80000
    .word 0x00F80000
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
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1F8:
    .word 0x0000003C
data_1FC:
    .word 0x000A0001
    .word 0x003C000A
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
