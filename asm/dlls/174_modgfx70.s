# DLL 174 (id 0x1046): modgfx70 (effect script for modgfx (DLL 14))
# text 0x440, rodata 0x0, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx70_ctor
dll_dtor   modgfx70_dtor
dll_export modgfx70_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx70_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx70_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx70_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# lightning tube 7200 high that rises, turns orange with sound 0x794 and fades (450 ticks)
# export 0
glabel modgfx70_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3FC0
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x4000
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lui    $at, 0x3F80
/* 0038 */ lw     $v0, GOT_data($gp)
/* 003C */ lw     $t0, GOT_data($gp)
/* 0040 */ mtc1   $at, $f14
/* 0044 */ addiu  $sp, $sp, -0x3A8
/* 0048 */ lui    $at, 0x4416
/* 004C */ mtc1   $at, $f16
/* 0050 */ mtc1   $zero, $f0
/* 0054 */ sw     $ra, 0x2C($sp)
/* 0058 */ sw     $gp, 0x28($sp)
/* 005C */ addiu  $t1, $sp, 0x48
/* 0060 */ lui    $v1, 0x40
/* 0064 */ addiu  $v0, $v0, %lo(data_1B0)
/* 0068 */ addiu  $t0, $t0, %lo(data_174)
/* 006C */ lui    $at, 0x41A0
/* 0070 */ mtc1   $at, $f4
/* 0074 */ lui    $at, 0xC396
/* 0078 */ mtc1   $at, $f6
/* 007C */ addiu  $t9, $zero, 0x2
/* 0080 */ sw     $t9, 0x60($sp)
/* 0084 */ addiu  $t2, $zero, 0x1
/* 0088 */ lui    $at, 0x431B
/* 008C */ mtc1   $at, $f8
/* 0090 */ sb     $t2, 0xA6($sp)
/* 0094 */ addiu  $t9, $zero, 0x15
/* 0098 */ sh     $t9, 0xD4($sp)
/* 009C */ addiu  $t2, $zero, 0x4000
/* 00A0 */ lui    $at, 0x437F
/* 00A4 */ mtc1   $at, $f10
/* 00A8 */ sw     $t2, 0xC0($sp)
/* 00AC */ addiu  $t9, $zero, 0x8
/* 00B0 */ sw     $t9, 0x108($sp)
/* 00B4 */ lui    $at, 0x42FA
/* 00B8 */ addiu  $t2, $zero, 0x2
/* 00BC */ mtc1   $at, $f18
/* 00C0 */ sb     $t2, 0x136($sp)
/* 00C4 */ addiu  $t9, $zero, 0x3
/* 00C8 */ sb     $t9, 0x17E($sp)
/* 00CC */ addiu  $t2, $zero, 0x3
/* 00D0 */ lui    $at, 0x4080
/* 00D4 */ swc1   $f4, 0x68($sp)
/* 00D8 */ mtc1   $at, $f4
/* 00DC */ sb     $t2, 0x196($sp)
/* 00E0 */ subu   $t9, $t1, $t1
/* 00E4 */ addiu  $t2, $t9, 0x150
/* 00E8 */ addiu  $at, $zero, 0x18
/* 00EC */ div    $zero, $t2, $at
/* 00F0 */ addiu  $t8, $zero, 0x15
/* 00F4 */ addiu  $t6, $zero, 0x15
/* 00F8 */ sh     $t8, 0x74($sp)
/* 00FC */ sh     $t6, 0x5C($sp)
/* 0100 */ addiu  $t8, $zero, 0x1
/* 0104 */ addiu  $t4, $zero, 0x2
/* 0108 */ addiu  $t6, $zero, 0x7
/* 010C */ sb     $t8, 0xD6($sp)
/* 0110 */ addiu  $t5, $zero, 0x1
/* 0114 */ sh     $t6, 0xBC($sp)
/* 0118 */ addiu  $t8, $zero, 0x15
/* 011C */ sw     $t4, 0x90($sp)
/* 0120 */ sb     $t5, 0xBE($sp)
/* 0124 */ sb     $t4, 0x106($sp)
/* 0128 */ lui    $t6, 0x1
/* 012C */ sh     $t8, 0x11C($sp)
/* 0130 */ addiu  $t5, $zero, 0x794
/* 0134 */ sw     $t6, 0xF0($sp)
/* 0138 */ addiu  $t4, $zero, 0x4000
/* 013C */ addiu  $t8, $zero, 0x4000
/* 0140 */ addiu  $t7, $zero, 0x4
/* 0144 */ addiu  $t3, $zero, 0x15
/* 0148 */ sh     $t5, 0x104($sp)
/* 014C */ sw     $t4, 0x120($sp)
/* 0150 */ addiu  $t6, $zero, 0x3
/* 0154 */ sw     $t8, 0x150($sp)
/* 0158 */ sh     $t3, 0xA4($sp)
/* 015C */ addiu  $t5, $zero, 0x2
/* 0160 */ sb     $t6, 0x166($sp)
/* 0164 */ addiu  $t4, $zero, 0x4
/* 0168 */ addiu  $t8, $zero, 0x1E
/* 016C */ sw     $t7, 0x48($sp)
/* 0170 */ sw     $t7, 0xA8($sp)
/* 0174 */ addiu  $t3, $zero, 0x1
/* 0178 */ sw     $t4, 0x180($sp)
/* 017C */ addiu  $t6, $zero, 0x7
/* 0180 */ sb     $t8, 0x3A3($sp)
/* 0184 */ lw     $t8, GOT_data($gp)
/* 0188 */ lw     $t4, GOT_data($gp)
/* 018C */ sb     $t3, 0xEE($sp)
/* 0190 */ addiu  $t7, $zero, 0x2
/* 0194 */ sb     $t5, 0x14E($sp)
/* 0198 */ sw     $t5, 0x388($sp)
/* 019C */ sw     $t6, 0x384($sp)
/* 01A0 */ lw     $t6, GOT_data($gp)
/* 01A4 */ lw     $t5, GOT_data($gp)
/* 01A8 */ sb     $t7, 0x11E($sp)
/* 01AC */ addiu  $t3, $zero, 0x15
/* 01B0 */ sh     $a1, 0x38C($sp)
/* 01B4 */ sh     $t3, 0x134($sp)
/* 01B8 */ addiu  $t7, $zero, 0x15
/* 01BC */ sw     $a0, 0x34C($sp)
/* 01C0 */ addiu  $a1, $zero, 0x3
/* 01C4 */ lh     $t4, %lo(data_1F8)($t4)
/* 01C8 */ sw     $v1, 0x78($sp)
/* 01CC */ sw     $v1, 0xD8($sp)
/* 01D0 */ sw     $v1, 0x138($sp)
/* 01D4 */ sh     $t7, 0x164($sp)
/* 01D8 */ sw     $v1, 0x168($sp)
/* 01DC */ addiu  $t3, $zero, 0x7
/* 01E0 */ sll    $a0, $a1, 1
/* 01E4 */ addiu  $t8, $t8, %lo(data_1F8)
/* 01E8 */ lh     $t6, %lo(data_1FC)($t6)
/* 01EC */ lh     $t5, %lo(data_1F8+2)($t5)
/* 01F0 */ sh     $t3, 0x194($sp)
/* 01F4 */ addiu  $t7, $zero, 0xE
/* 01F8 */ addu   $v1, $a0, $t8
/* 01FC */ sb     $t7, 0x3A1($sp)
/* 0200 */ mflo   $t3
/* 0204 */ sw     $v0, 0x58($sp)
/* 0208 */ sw     $v0, 0x70($sp)
/* 020C */ sw     $v0, 0xA0($sp)
/* 0210 */ sw     $v0, 0xD0($sp)
/* 0214 */ sw     $v0, 0x118($sp)
/* 0218 */ sw     $v0, 0x130($sp)
/* 021C */ sw     $v0, 0x160($sp)
/* 0220 */ sb     $t3, 0x3A5($sp)
/* 0224 */ addiu  $t7, $sp, 0x348
/* 0228 */ sh     $t4, 0x38E($sp)
/* 022C */ sb     $zero, 0x5E($sp)
/* 0230 */ swc1   $f0, 0x4C($sp)
/* 0234 */ swc1   $f0, 0x50($sp)
/* 0238 */ swc1   $f0, 0x54($sp)
/* 023C */ sb     $zero, 0x76($sp)
/* 0240 */ swc1   $f14, 0x64($sp)
/* 0244 */ swc1   $f14, 0x6C($sp)
/* 0248 */ sb     $zero, 0x8E($sp)
/* 024C */ sh     $zero, 0x8C($sp)
/* 0250 */ sw     $zero, 0x88($sp)
/* 0254 */ swc1   $f0, 0x7C($sp)
/* 0258 */ swc1   $f0, 0x84($sp)
/* 025C */ swc1   $f2, 0x94($sp)
/* 0260 */ swc1   $f2, 0x98($sp)
/* 0264 */ swc1   $f2, 0x9C($sp)
/* 0268 */ sw     $t0, 0xB8($sp)
/* 026C */ swc1   $f0, 0xB0($sp)
/* 0270 */ swc1   $f0, 0xB4($sp)
/* 0274 */ swc1   $f12, 0xC4($sp)
/* 0278 */ swc1   $f0, 0xC8($sp)
/* 027C */ swc1   $f0, 0xCC($sp)
/* 0280 */ sh     $zero, 0xEC($sp)
/* 0284 */ sw     $zero, 0xE8($sp)
/* 0288 */ swc1   $f0, 0xDC($sp)
/* 028C */ swc1   $f0, 0xE0($sp)
/* 0290 */ swc1   $f0, 0xE4($sp)
/* 0294 */ sw     $zero, 0x100($sp)
/* 0298 */ swc1   $f0, 0xF4($sp)
/* 029C */ swc1   $f0, 0xF8($sp)
/* 02A0 */ swc1   $f0, 0xFC($sp)
/* 02A4 */ swc1   $f0, 0x114($sp)
/* 02A8 */ swc1   $f12, 0x124($sp)
/* 02AC */ swc1   $f0, 0x128($sp)
/* 02B0 */ swc1   $f0, 0x12C($sp)
/* 02B4 */ sh     $zero, 0x14C($sp)
/* 02B8 */ sw     $zero, 0x148($sp)
/* 02BC */ swc1   $f0, 0x13C($sp)
/* 02C0 */ swc1   $f16, 0x140($sp)
/* 02C4 */ swc1   $f0, 0x144($sp)
/* 02C8 */ swc1   $f12, 0x154($sp)
/* 02CC */ swc1   $f0, 0x158($sp)
/* 02D0 */ swc1   $f0, 0x15C($sp)
/* 02D4 */ sh     $zero, 0x17C($sp)
/* 02D8 */ sw     $zero, 0x178($sp)
/* 02DC */ swc1   $f0, 0x16C($sp)
/* 02E0 */ swc1   $f16, 0x170($sp)
/* 02E4 */ swc1   $f0, 0x174($sp)
/* 02E8 */ sw     $t0, 0x190($sp)
/* 02EC */ swc1   $f0, 0x184($sp)
/* 02F0 */ swc1   $f0, 0x188($sp)
/* 02F4 */ swc1   $f0, 0x18C($sp)
/* 02F8 */ sb     $zero, 0x3A0($sp)
/* 02FC */ swc1   $f0, 0x374($sp)
/* 0300 */ swc1   $f0, 0x378($sp)
/* 0304 */ swc1   $f0, 0x37C($sp)
/* 0308 */ swc1   $f0, 0x368($sp)
/* 030C */ swc1   $f0, 0x36C($sp)
/* 0310 */ swc1   $f0, 0x370($sp)
/* 0314 */ sb     $zero, 0x3A2($sp)
/* 0318 */ addu   $v0, $a0, $t7
/* 031C */ swc1   $f6, 0x80($sp)
/* 0320 */ swc1   $f8, 0xAC($sp)
/* 0324 */ swc1   $f10, 0x10C($sp)
/* 0328 */ swc1   $f18, 0x110($sp)
/* 032C */ swc1   $f4, 0x380($sp)
/* 0330 */ sh     $t6, 0x392($sp)
/* 0334 */ sh     $t5, 0x390($sp)
/* 0338 */ lh     $t4, 0x6($v1)
/* 033C */ lh     $t3, 0x4($v1)
/* 0340 */ lh     $t9, 0x0($v1)
/* 0344 */ lh     $t2, 0x2($v1)
/* 0348 */ lui    $at, 0xC01
/* 034C */ ori    $at, $at, 0xC0
/* 0350 */ sh     $t4, 0x4C($v0)
/* 0354 */ sh     $t3, 0x4A($v0)
/* 0358 */ sh     $t9, 0x46($v0)
/* 035C */ sh     $t2, 0x48($v0)
/* 0360 */ or     $v0, $a3, $at
/* 0364 */ andi   $t5, $v0, 0x1
/* 0368 */ sw     $t1, 0x348($sp)
/* 036C */ beqz   $t5, .L3E4
/* 0370 */ sw     $v0, 0x39C($sp)
/* 0374 */ lw     $t6, 0x34C($sp)
/* 0378 */ lwc1   $f6, 0x374($sp)
/* 037C */ lwc1   $f4, 0x374($sp)
/* 0380 */ beql   $t6, $zero, .L3BC
/* 0384 */ lwc1   $f6, 0xC($a2)
/* 0388 */ lwc1   $f8, 0x18($t6)
/* 038C */ lwc1   $f18, 0x378($sp)
/* 0390 */ add.s  $f10, $f6, $f8
/* 0394 */ lwc1   $f8, 0x37C($sp)
/* 0398 */ swc1   $f10, 0x374($sp)
/* 039C */ lwc1   $f4, 0x1C($t6)
/* 03A0 */ add.s  $f6, $f18, $f4
/* 03A4 */ swc1   $f6, 0x378($sp)
/* 03A8 */ lwc1   $f10, 0x20($t6)
/* 03AC */ add.s  $f18, $f8, $f10
/* 03B0 */ b      .L3E4
/* 03B4 */ swc1   $f18, 0x37C($sp)
/* 03B8 */ lwc1   $f6, 0xC($a2)
.L3BC:
/* 03BC */ lwc1   $f10, 0x378($sp)
/* 03C0 */ add.s  $f8, $f4, $f6
/* 03C4 */ lwc1   $f6, 0x37C($sp)
/* 03C8 */ swc1   $f8, 0x374($sp)
/* 03CC */ lwc1   $f18, 0x10($a2)
/* 03D0 */ add.s  $f4, $f10, $f18
/* 03D4 */ swc1   $f4, 0x378($sp)
/* 03D8 */ lwc1   $f8, 0x14($a2)
/* 03DC */ add.s  $f10, $f6, $f8
/* 03E0 */ swc1   $f10, 0x37C($sp)
.L3E4:
/* 03E4 */ lw     $t2, GOT_gDLL_modgfx($gp)
/* 03E8 */ lw     $t8, GOT_data($gp)
/* 03EC */ addiu  $t7, $zero, 0x18
/* 03F0 */ lw     $t2, 0x0($t2)
/* 03F4 */ addiu  $t9, $zero, 0x46C
/* 03F8 */ addiu  $t8, $t8, %lo(data_D4)
/* 03FC */ sw     $t8, 0x14($sp)
/* 0400 */ sw     $t9, 0x18($sp)
/* 0404 */ sw     $t7, 0x10($sp)
/* 0408 */ sw     $zero, 0x1C($sp)
/* 040C */ lw     $t3, 0x0($t2)
/* 0410 */ lw     $a3, GOT_data($gp)
/* 0414 */ addiu  $a0, $sp, 0x348
/* 0418 */ lw     $t9, 0x8($t3)  # gDLL_modgfx[1]
/* 041C */ or     $a1, $zero, $zero
/* 0420 */ addiu  $a2, $zero, 0x15
/* 0424 */ jalr   $t9
/* 0428 */ addiu  $a3, $a3, %lo(data_0)
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ lw     $ra, 0x2C($sp)
/* 0434 */ addiu  $sp, $sp, 0x3A8
/* 0438 */ jr     $ra
/* 043C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x000001F4
    .word 0x00160000
    .word 0x03620000
    .word 0xFE0C002C
    .word 0x00000000
    .word 0x0000FC18
    .word 0x003F0000
    .word 0xFC9E0000
    .word 0xFE0C002C
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x00160000
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000000
    .word 0x0BB803E8
    .word 0x0000003F
    .word 0x03620BB8
    .word 0x01F40016
    .word 0x003F0362
    .word 0x0BB8FE0C
    .word 0x002C003F
    .word 0x00000BB8
    .word 0xFC18003F
    .word 0x003FFC9E
    .word 0x0BB8FE0C
    .word 0x002C003F
    .word 0xFC9E0BB8
    .word 0x01F40016
    .word 0x003F0000
    .word 0x0BB803E8
    .word 0x0000003F
    .word 0x00001770
    .word 0x03E80000
    .word 0x00000362
    .word 0x177001F4
    .word 0x00160000
    .word 0x03621770
    .word 0xFE0C002C
    .word 0x00000000
    .word 0x1770FC18
    .word 0x003F0000
    .word 0xFC9E1770
    .word 0xFE0C002C
    .word 0x0000FC9E
    .word 0x177001F4
    .word 0x00160000
    .word 0x00001770
    .word 0x03E80000
    .word 0x00000000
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
    .word 0x00960096
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
