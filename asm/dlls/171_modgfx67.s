# DLL 171 (id 0x1043): modgfx67 (effect script for modgfx (DLL 14))
# text 0x450, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx67_ctor
dll_dtor   modgfx67_dtor
dll_export modgfx67_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx67_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx67_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx67_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# very thin beam of blue lightning, 156 high, that stays 1100 ticks, with looped sound
# export 0
glabel modgfx67_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ lw     $v0, GOT_data($gp)
/* 002C */ lw     $t1, GOT_data($gp)
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x4000
/* 0038 */ mtc1   $at, $f12
/* 003C */ lui    $at, 0x40C0
/* 0040 */ mtc1   $at, $f14
/* 0044 */ lui    $at, 0x42C8
/* 0048 */ mtc1   $at, $f16
/* 004C */ addiu  $sp, $sp, -0x3A8
/* 0050 */ lui    $at, 0x4120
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
/* 0094 */ lw     $at, GOT_ro($gp)
/* 0098 */ sw     $t5, 0xD8($sp)
/* 009C */ addiu  $t6, $zero, 0x1
/* 00A0 */ sb     $t6, 0x106($sp)
/* 00A4 */ addiu  $t5, $zero, 0x3
/* 00A8 */ sb     $t5, 0x14E($sp)
/* 00AC */ addiu  $t6, $zero, 0xE
/* 00B0 */ lwc1   $f4, %lo(ro_4)($at)
/* 00B4 */ sh     $t6, 0x14C($sp)
/* 00B8 */ addiu  $t5, $zero, 0x15
/* 00BC */ lui    $at, 0x437F
/* 00C0 */ sh     $t5, 0x17C($sp)
/* 00C4 */ addiu  $t6, $zero, 0x2
/* 00C8 */ mtc1   $at, $f6
/* 00CC */ sw     $t6, 0x168($sp)
/* 00D0 */ subu   $t5, $t2, $t2
/* 00D4 */ lui    $at, 0xC2C8
/* 00D8 */ addiu  $t6, $t5, 0x150
/* 00DC */ mtc1   $at, $f8
/* 00E0 */ lui    $at, 0x3F80
/* 00E4 */ swc1   $f4, 0xB0($sp)
/* 00E8 */ mtc1   $at, $f10
/* 00EC */ mtc1   $at, $f4
/* 00F0 */ addiu  $at, $zero, 0x18
/* 00F4 */ div    $zero, $t6, $at
/* 00F8 */ addiu  $t8, $zero, 0x15
/* 00FC */ addiu  $t9, $zero, 0x2
/* 0100 */ sh     $t8, 0x74($sp)
/* 0104 */ sw     $t9, 0x60($sp)
/* 0108 */ addiu  $t3, $zero, 0x124
/* 010C */ sh     $t3, 0xA4($sp)
/* 0110 */ addiu  $t8, $zero, 0xE
/* 0114 */ addiu  $t9, $zero, 0x4
/* 0118 */ sh     $t8, 0xD4($sp)
/* 011C */ sw     $t9, 0xC0($sp)
/* 0120 */ addiu  $t3, $zero, 0x1
/* 0124 */ sb     $t3, 0xEE($sp)
/* 0128 */ addiu  $t8, $zero, 0x15
/* 012C */ addiu  $t9, $zero, 0x4000
/* 0130 */ addiu  $t7, $zero, 0x4
/* 0134 */ sh     $t8, 0x11C($sp)
/* 0138 */ sw     $t9, 0x108($sp)
/* 013C */ addiu  $t3, $zero, 0x3
/* 0140 */ sw     $t7, 0x48($sp)
/* 0144 */ addiu  $t4, $zero, 0x1
/* 0148 */ sb     $t3, 0x136($sp)
/* 014C */ addiu  $t8, $zero, 0x3
/* 0150 */ addiu  $t9, $zero, 0x15
/* 0154 */ sb     $t4, 0xBE($sp)
/* 0158 */ addiu  $t7, $zero, 0x1
/* 015C */ sb     $t8, 0x166($sp)
/* 0160 */ sh     $t9, 0x164($sp)
/* 0164 */ addiu  $t3, $zero, 0x4000
/* 0168 */ sb     $t7, 0xD6($sp)
/* 016C */ addiu  $t4, $zero, 0x15
/* 0170 */ sw     $t3, 0x150($sp)
/* 0174 */ addiu  $t8, $zero, 0x2
/* 0178 */ addiu  $t9, $zero, 0x7
/* 017C */ sh     $t4, 0xEC($sp)
/* 0180 */ addiu  $t7, $zero, 0x2
/* 0184 */ sw     $t8, 0x388($sp)
/* 0188 */ sw     $t9, 0x384($sp)
/* 018C */ addiu  $t3, $zero, 0xE
/* 0190 */ lw     $t9, GOT_data($gp)
/* 0194 */ lw     $t8, GOT_data($gp)
/* 0198 */ lw     $t5, GOT_data($gp)
/* 019C */ sb     $t7, 0x11E($sp)
/* 01A0 */ addiu  $t4, $zero, 0x124
/* 01A4 */ sb     $t3, 0x3A1($sp)
/* 01A8 */ lw     $t3, GOT_data($gp)
/* 01AC */ sh     $t4, 0x134($sp)
/* 01B0 */ addiu  $t7, $zero, 0x4
/* 01B4 */ sh     $a1, 0x38C($sp)
/* 01B8 */ sw     $t7, 0x138($sp)
/* 01BC */ addiu  $t4, $zero, 0x3
/* 01C0 */ sw     $a0, 0x34C($sp)
/* 01C4 */ addiu  $a1, $zero, 0x3
/* 01C8 */ lh     $t9, %lo(data_1F8+2)($t9)
/* 01CC */ lh     $t8, %lo(data_1F8)($t8)
/* 01D0 */ sw     $v1, 0x78($sp)
/* 01D4 */ sw     $v1, 0xF0($sp)
/* 01D8 */ sb     $t4, 0x17E($sp)
/* 01DC */ addiu  $t7, $zero, 0x3
/* 01E0 */ sw     $v1, 0x180($sp)
/* 01E4 */ sll    $a0, $a1, 1
/* 01E8 */ addiu  $t5, $t5, %lo(data_1F8)
/* 01EC */ lh     $t3, %lo(data_1FC)($t3)
/* 01F0 */ sb     $t7, 0x196($sp)
/* 01F4 */ addiu  $t4, $zero, 0x1E
/* 01F8 */ addu   $v1, $a0, $t5
/* 01FC */ sb     $t4, 0x3A3($sp)
/* 0200 */ mflo   $t7
/* 0204 */ sw     $v0, 0x58($sp)
/* 0208 */ sw     $v0, 0x70($sp)
/* 020C */ sw     $v0, 0xB8($sp)
/* 0210 */ sw     $v0, 0xE8($sp)
/* 0214 */ sw     $v0, 0x118($sp)
/* 0218 */ sw     $v0, 0x160($sp)
/* 021C */ sw     $v0, 0x178($sp)
/* 0220 */ sb     $t7, 0x3A5($sp)
/* 0224 */ addiu  $t4, $sp, 0x348
/* 0228 */ sh     $t9, 0x390($sp)
/* 022C */ sh     $t8, 0x38E($sp)
/* 0230 */ sb     $zero, 0x5E($sp)
/* 0234 */ swc1   $f0, 0x4C($sp)
/* 0238 */ swc1   $f0, 0x50($sp)
/* 023C */ swc1   $f0, 0x54($sp)
/* 0240 */ sb     $zero, 0x76($sp)
/* 0244 */ swc1   $f2, 0x64($sp)
/* 0248 */ swc1   $f12, 0x68($sp)
/* 024C */ swc1   $f2, 0x6C($sp)
/* 0250 */ sb     $zero, 0x8E($sp)
/* 0254 */ sh     $zero, 0x8C($sp)
/* 0258 */ sw     $zero, 0x88($sp)
/* 025C */ swc1   $f0, 0x7C($sp)
/* 0260 */ swc1   $f16, 0x80($sp)
/* 0264 */ swc1   $f0, 0x84($sp)
/* 0268 */ sb     $zero, 0xA6($sp)
/* 026C */ sw     $zero, 0xA0($sp)
/* 0270 */ sw     $t0, 0x90($sp)
/* 0274 */ swc1   $f0, 0x94($sp)
/* 0278 */ swc1   $f0, 0x98($sp)
/* 027C */ swc1   $f0, 0x9C($sp)
/* 0280 */ swc1   $f18, 0xAC($sp)
/* 0284 */ swc1   $f18, 0xB4($sp)
/* 0288 */ sw     $t1, 0xD0($sp)
/* 028C */ swc1   $f0, 0xC8($sp)
/* 0290 */ swc1   $f0, 0xCC($sp)
/* 0294 */ swc1   $f12, 0xDC($sp)
/* 0298 */ swc1   $f14, 0xE0($sp)
/* 029C */ swc1   $f0, 0xE4($sp)
/* 02A0 */ sh     $zero, 0x104($sp)
/* 02A4 */ sw     $zero, 0x100($sp)
/* 02A8 */ swc1   $f0, 0xF4($sp)
/* 02AC */ swc1   $f0, 0xFC($sp)
/* 02B0 */ swc1   $f12, 0x10C($sp)
/* 02B4 */ swc1   $f14, 0x110($sp)
/* 02B8 */ swc1   $f0, 0x114($sp)
/* 02BC */ sw     $zero, 0x130($sp)
/* 02C0 */ sw     $t0, 0x120($sp)
/* 02C4 */ swc1   $f0, 0x124($sp)
/* 02C8 */ swc1   $f0, 0x128($sp)
/* 02CC */ swc1   $f0, 0x12C($sp)
/* 02D0 */ sw     $t1, 0x148($sp)
/* 02D4 */ swc1   $f0, 0x13C($sp)
/* 02D8 */ swc1   $f0, 0x140($sp)
/* 02DC */ swc1   $f0, 0x144($sp)
/* 02E0 */ swc1   $f12, 0x154($sp)
/* 02E4 */ swc1   $f14, 0x158($sp)
/* 02E8 */ swc1   $f0, 0x15C($sp)
/* 02EC */ swc1   $f2, 0x16C($sp)
/* 02F0 */ swc1   $f2, 0x174($sp)
/* 02F4 */ sh     $zero, 0x194($sp)
/* 02F8 */ sw     $zero, 0x190($sp)
/* 02FC */ swc1   $f0, 0x184($sp)
/* 0300 */ swc1   $f16, 0x188($sp)
/* 0304 */ swc1   $f0, 0x18C($sp)
/* 0308 */ sb     $zero, 0x3A0($sp)
/* 030C */ swc1   $f0, 0x374($sp)
/* 0310 */ swc1   $f0, 0x378($sp)
/* 0314 */ swc1   $f0, 0x37C($sp)
/* 0318 */ swc1   $f0, 0x368($sp)
/* 031C */ swc1   $f0, 0x36C($sp)
/* 0320 */ swc1   $f0, 0x370($sp)
/* 0324 */ sb     $zero, 0x3A2($sp)
/* 0328 */ addu   $v0, $a0, $t4
/* 032C */ swc1   $f6, 0xC4($sp)
/* 0330 */ swc1   $f8, 0xF8($sp)
/* 0334 */ swc1   $f10, 0x170($sp)
/* 0338 */ swc1   $f4, 0x380($sp)
/* 033C */ sh     $t3, 0x392($sp)
/* 0340 */ lh     $t8, 0x4($v1)
/* 0344 */ lh     $t9, 0x6($v1)
/* 0348 */ lh     $t7, 0x2($v1)
/* 034C */ lh     $t6, 0x0($v1)
/* 0350 */ lui    $at, 0xC01
/* 0354 */ ori    $at, $at, 0x480
/* 0358 */ sh     $t8, 0x4A($v0)
/* 035C */ sh     $t9, 0x4C($v0)
/* 0360 */ sh     $t7, 0x48($v0)
/* 0364 */ sh     $t6, 0x46($v0)
/* 0368 */ or     $v0, $a3, $at
/* 036C */ andi   $t3, $v0, 0x1
/* 0370 */ sw     $t2, 0x348($sp)
/* 0374 */ beqz   $t3, .L3EC
/* 0378 */ sw     $v0, 0x39C($sp)
/* 037C */ lw     $t4, 0x34C($sp)
/* 0380 */ lwc1   $f6, 0x374($sp)
/* 0384 */ lwc1   $f8, 0x374($sp)
/* 0388 */ beql   $t4, $zero, .L3C4
/* 038C */ lwc1   $f10, 0xC($a2)
/* 0390 */ lwc1   $f8, 0x18($t4)
/* 0394 */ lwc1   $f4, 0x378($sp)
/* 0398 */ add.s  $f10, $f6, $f8
/* 039C */ swc1   $f10, 0x374($sp)
/* 03A0 */ lwc1   $f6, 0x1C($t4)
/* 03A4 */ lwc1   $f10, 0x37C($sp)
/* 03A8 */ add.s  $f8, $f4, $f6
/* 03AC */ swc1   $f8, 0x378($sp)
/* 03B0 */ lwc1   $f4, 0x20($t4)
/* 03B4 */ add.s  $f6, $f10, $f4
/* 03B8 */ b      .L3EC
/* 03BC */ swc1   $f6, 0x37C($sp)
/* 03C0 */ lwc1   $f10, 0xC($a2)
.L3C4:
/* 03C4 */ lwc1   $f6, 0x378($sp)
/* 03C8 */ add.s  $f4, $f8, $f10
/* 03CC */ swc1   $f4, 0x374($sp)
/* 03D0 */ lwc1   $f8, 0x10($a2)
/* 03D4 */ lwc1   $f4, 0x37C($sp)
/* 03D8 */ add.s  $f10, $f6, $f8
/* 03DC */ swc1   $f10, 0x378($sp)
/* 03E0 */ lwc1   $f6, 0x14($a2)
/* 03E4 */ add.s  $f8, $f4, $f6
/* 03E8 */ swc1   $f8, 0x37C($sp)
.L3EC:
/* 03EC */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 03F0 */ lw     $t6, GOT_data($gp)
/* 03F4 */ addiu  $t5, $zero, 0x18
/* 03F8 */ lw     $t8, 0x0($t8)
/* 03FC */ addiu  $t7, $zero, 0x156
/* 0400 */ addiu  $t6, $t6, %lo(data_D4)
/* 0404 */ sw     $t6, 0x14($sp)
/* 0408 */ sw     $t7, 0x18($sp)
/* 040C */ sw     $t5, 0x10($sp)
/* 0410 */ sw     $zero, 0x1C($sp)
/* 0414 */ lw     $t9, 0x0($t8)
/* 0418 */ lw     $a3, GOT_data($gp)
/* 041C */ addiu  $a0, $sp, 0x348
/* 0420 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0424 */ or     $a1, $zero, $zero
/* 0428 */ addiu  $a2, $zero, 0x15
/* 042C */ jalr   $t9
/* 0430 */ addiu  $a3, $a3, %lo(data_0)
/* 0434 */ lw     $gp, 0x28($sp)
/* 0438 */ lw     $ra, 0x2C($sp)
/* 043C */ addiu  $sp, $sp, 0x3A8
/* 0440 */ jr     $ra
/* 0444 */ nop
/* 0448 */ nop
/* 044C */ nop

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
    .word 0x00420000
    .word 0x03620000
    .word 0xFE0C0084
    .word 0x00000000
    .word 0x0000FC18
    .word 0x00C00000
    .word 0xFC9E0000
    .word 0xFE0C0084
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x00420000
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000000
    .word 0x01F403E8
    .word 0x0000005A
    .word 0x036201F4
    .word 0x01F40042
    .word 0x005A0362
    .word 0x01F4FE0C
    .word 0x0084005A
    .word 0x000001F4
    .word 0xFC1800C0
    .word 0x005AFC9E
    .word 0x01F4FE0C
    .word 0x0084005A
    .word 0xFC9E01F4
    .word 0x01F40042
    .word 0x005A0000
    .word 0x01F403E8
    .word 0x0000005A
    .word 0x00001770
    .word 0x03E80000
    .word 0x02FA0362
    .word 0x177001F4
    .word 0x004202FA
    .word 0x03621770
    .word 0xFE0C0084
    .word 0x02FA0000
    .word 0x1770FC18
    .word 0x00C002FA
    .word 0xFC9E1770
    .word 0xFE0C0084
    .word 0x02FAFC9E
    .word 0x177001F4
    .word 0x004202FA
    .word 0x00001770
    .word 0x03E80000
    .word 0x02FA0000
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
    .word 0x044C0032
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
