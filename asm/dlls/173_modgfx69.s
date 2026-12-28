# DLL 173 (id 0x1045): modgfx69 (effect script for modgfx (DLL 14))
# text 0x410, rodata 0x0, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx69_ctor
dll_dtor   modgfx69_dtor
dll_export modgfx69_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx69_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx69_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx69_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# big tube (200 units) of lightning lines that moves up and down 1200 units, 750 ticks
# export 0
glabel modgfx69_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x41A0
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x4180
/* 0030 */ lw     $v0, GOT_data($gp)
/* 0034 */ lw     $t0, GOT_data($gp)
/* 0038 */ mtc1   $at, $f12
/* 003C */ addiu  $sp, $sp, -0x3A8
/* 0040 */ lui    $at, 0x4496
/* 0044 */ mtc1   $at, $f14
/* 0048 */ mtc1   $zero, $f0
/* 004C */ sw     $ra, 0x2C($sp)
/* 0050 */ sw     $gp, 0x28($sp)
/* 0054 */ addiu  $t1, $sp, 0x48
/* 0058 */ lui    $v1, 0x40
/* 005C */ addiu  $v0, $v0, %lo(data_1B0)
/* 0060 */ addiu  $t0, $t0, %lo(data_174)
/* 0064 */ addiu  $t6, $zero, 0x15
/* 0068 */ sh     $t6, 0x5C($sp)
/* 006C */ lw     $t6, GOT_data($gp)
/* 0070 */ lui    $at, 0xC416
/* 0074 */ mtc1   $at, $f4
/* 0078 */ addiu  $t7, $zero, 0x4
/* 007C */ addiu  $t6, $t6, %lo(data_184)
/* 0080 */ sw     $t7, 0x48($sp)
/* 0084 */ sw     $t6, 0xA0($sp)
/* 0088 */ lui    $at, 0x42D2
/* 008C */ mtc1   $at, $f6
/* 0090 */ addiu  $t7, $zero, 0x2
/* 0094 */ addiu  $t6, $zero, 0x1
/* 0098 */ sb     $t6, 0x106($sp)
/* 009C */ lui    $at, 0xC496
/* 00A0 */ mtc1   $at, $f8
/* 00A4 */ sw     $t7, 0x90($sp)
/* 00A8 */ sb     $t7, 0x11E($sp)
/* 00AC */ addiu  $t6, $zero, 0x3
/* 00B0 */ sb     $t6, 0x166($sp)
/* 00B4 */ addiu  $t7, $zero, 0x3
/* 00B8 */ lui    $at, 0x3F80
/* 00BC */ mtc1   $at, $f10
/* 00C0 */ sb     $t7, 0x17E($sp)
/* 00C4 */ subu   $t6, $t1, $t1
/* 00C8 */ addiu  $t7, $t6, 0x138
/* 00CC */ addiu  $at, $zero, 0x18
/* 00D0 */ div    $zero, $t7, $at
/* 00D4 */ lw     $t9, GOT_data($gp)
/* 00D8 */ addiu  $t3, $zero, 0x7
/* 00DC */ addiu  $t5, $zero, 0x7
/* 00E0 */ addiu  $t9, $t9, %lo(data_164)
/* 00E4 */ sw     $t9, 0x70($sp)
/* 00E8 */ addiu  $t2, $zero, 0x2
/* 00EC */ sh     $t3, 0x8C($sp)
/* 00F0 */ sh     $t5, 0xA4($sp)
/* 00F4 */ addiu  $t9, $zero, 0x7
/* 00F8 */ sw     $t2, 0x60($sp)
/* 00FC */ sh     $t9, 0xD4($sp)
/* 0100 */ addiu  $t3, $zero, 0x1
/* 0104 */ addiu  $t5, $zero, 0x4000
/* 0108 */ addiu  $t2, $zero, 0x4
/* 010C */ sb     $t3, 0xEE($sp)
/* 0110 */ addiu  $t9, $zero, 0x4000
/* 0114 */ addiu  $t8, $zero, 0x7
/* 0118 */ sw     $t2, 0xC0($sp)
/* 011C */ sw     $t5, 0xD8($sp)
/* 0120 */ sw     $t9, 0x108($sp)
/* 0124 */ addiu  $t3, $zero, 0x3
/* 0128 */ sw     $t5, 0x138($sp)
/* 012C */ sh     $t8, 0x74($sp)
/* 0130 */ addiu  $t2, $zero, 0x2
/* 0134 */ sb     $t3, 0x14E($sp)
/* 0138 */ addiu  $t9, $zero, 0x4
/* 013C */ addiu  $t5, $zero, 0x1E
/* 0140 */ addiu  $t4, $zero, 0x2
/* 0144 */ addiu  $t8, $zero, 0x1
/* 0148 */ sw     $t9, 0x168($sp)
/* 014C */ addiu  $t3, $zero, 0x7
/* 0150 */ sb     $t5, 0x3A3($sp)
/* 0154 */ lw     $t5, GOT_data($gp)
/* 0158 */ lw     $t9, GOT_data($gp)
/* 015C */ sw     $t4, 0x78($sp)
/* 0160 */ sb     $t8, 0xD6($sp)
/* 0164 */ sb     $t2, 0x136($sp)
/* 0168 */ sw     $t2, 0x388($sp)
/* 016C */ sw     $t3, 0x384($sp)
/* 0170 */ lw     $t3, GOT_data($gp)
/* 0174 */ lw     $t2, GOT_data($gp)
/* 0178 */ addiu  $t4, $zero, 0x15
/* 017C */ addiu  $t8, $zero, 0x15
/* 0180 */ sh     $a1, 0x38C($sp)
/* 0184 */ sh     $t8, 0x11C($sp)
/* 0188 */ sw     $a0, 0x34C($sp)
/* 018C */ addiu  $a1, $zero, 0x3
/* 0190 */ lh     $t9, %lo(data_1F8)($t9)
/* 0194 */ sw     $v1, 0xA8($sp)
/* 0198 */ sh     $t4, 0xEC($sp)
/* 019C */ sw     $v1, 0xF0($sp)
/* 01A0 */ sw     $v1, 0x120($sp)
/* 01A4 */ sh     $t4, 0x14C($sp)
/* 01A8 */ sw     $v1, 0x150($sp)
/* 01AC */ addiu  $t8, $zero, 0x7
/* 01B0 */ sll    $a0, $a1, 1
/* 01B4 */ addiu  $t5, $t5, %lo(data_1F8)
/* 01B8 */ lh     $t3, %lo(data_1FC)($t3)
/* 01BC */ lh     $t2, %lo(data_1F8+2)($t2)
/* 01C0 */ sh     $t8, 0x17C($sp)
/* 01C4 */ addiu  $t4, $zero, 0xE
/* 01C8 */ addu   $v1, $a0, $t5
/* 01CC */ sb     $t4, 0x3A1($sp)
/* 01D0 */ mflo   $t8
/* 01D4 */ sw     $v0, 0x58($sp)
/* 01D8 */ sw     $v0, 0xE8($sp)
/* 01DC */ sw     $v0, 0x118($sp)
/* 01E0 */ sw     $v0, 0x148($sp)
/* 01E4 */ sb     $t8, 0x3A5($sp)
/* 01E8 */ addiu  $t4, $sp, 0x348
/* 01EC */ sh     $t9, 0x38E($sp)
/* 01F0 */ sb     $zero, 0x5E($sp)
/* 01F4 */ swc1   $f0, 0x4C($sp)
/* 01F8 */ swc1   $f0, 0x50($sp)
/* 01FC */ swc1   $f0, 0x54($sp)
/* 0200 */ sb     $zero, 0x76($sp)
/* 0204 */ swc1   $f12, 0x64($sp)
/* 0208 */ swc1   $f2, 0x68($sp)
/* 020C */ swc1   $f12, 0x6C($sp)
/* 0210 */ sb     $zero, 0x8E($sp)
/* 0214 */ sw     $t0, 0x88($sp)
/* 0218 */ swc1   $f2, 0x7C($sp)
/* 021C */ swc1   $f2, 0x80($sp)
/* 0220 */ swc1   $f2, 0x84($sp)
/* 0224 */ sb     $zero, 0xA6($sp)
/* 0228 */ swc1   $f12, 0x94($sp)
/* 022C */ swc1   $f2, 0x98($sp)
/* 0230 */ swc1   $f12, 0x9C($sp)
/* 0234 */ sb     $zero, 0xBE($sp)
/* 0238 */ sh     $zero, 0xBC($sp)
/* 023C */ sw     $zero, 0xB8($sp)
/* 0240 */ swc1   $f0, 0xAC($sp)
/* 0244 */ swc1   $f0, 0xB4($sp)
/* 0248 */ sw     $t0, 0xD0($sp)
/* 024C */ swc1   $f0, 0xC8($sp)
/* 0250 */ swc1   $f0, 0xCC($sp)
/* 0254 */ swc1   $f0, 0xDC($sp)
/* 0258 */ swc1   $f0, 0xE0($sp)
/* 025C */ swc1   $f0, 0xE4($sp)
/* 0260 */ sh     $zero, 0x104($sp)
/* 0264 */ sw     $zero, 0x100($sp)
/* 0268 */ swc1   $f0, 0xF4($sp)
/* 026C */ swc1   $f14, 0xF8($sp)
/* 0270 */ swc1   $f0, 0xFC($sp)
/* 0274 */ swc1   $f0, 0x10C($sp)
/* 0278 */ swc1   $f0, 0x110($sp)
/* 027C */ swc1   $f0, 0x114($sp)
/* 0280 */ sh     $zero, 0x134($sp)
/* 0284 */ sw     $zero, 0x130($sp)
/* 0288 */ swc1   $f0, 0x124($sp)
/* 028C */ swc1   $f0, 0x12C($sp)
/* 0290 */ swc1   $f0, 0x13C($sp)
/* 0294 */ swc1   $f0, 0x140($sp)
/* 0298 */ swc1   $f0, 0x144($sp)
/* 029C */ sh     $zero, 0x164($sp)
/* 02A0 */ sw     $zero, 0x160($sp)
/* 02A4 */ swc1   $f0, 0x154($sp)
/* 02A8 */ swc1   $f14, 0x158($sp)
/* 02AC */ swc1   $f0, 0x15C($sp)
/* 02B0 */ sw     $t0, 0x178($sp)
/* 02B4 */ swc1   $f0, 0x16C($sp)
/* 02B8 */ swc1   $f0, 0x170($sp)
/* 02BC */ swc1   $f0, 0x174($sp)
/* 02C0 */ sb     $zero, 0x3A0($sp)
/* 02C4 */ swc1   $f0, 0x374($sp)
/* 02C8 */ swc1   $f0, 0x378($sp)
/* 02CC */ swc1   $f0, 0x37C($sp)
/* 02D0 */ swc1   $f0, 0x368($sp)
/* 02D4 */ swc1   $f0, 0x36C($sp)
/* 02D8 */ swc1   $f0, 0x370($sp)
/* 02DC */ sb     $zero, 0x3A2($sp)
/* 02E0 */ addu   $v0, $a0, $t4
/* 02E4 */ swc1   $f4, 0xB0($sp)
/* 02E8 */ swc1   $f6, 0xC4($sp)
/* 02EC */ swc1   $f8, 0x128($sp)
/* 02F0 */ swc1   $f10, 0x380($sp)
/* 02F4 */ sh     $t3, 0x392($sp)
/* 02F8 */ sh     $t2, 0x390($sp)
/* 02FC */ lh     $t9, 0x6($v1)
/* 0300 */ lh     $t8, 0x4($v1)
/* 0304 */ lh     $t6, 0x0($v1)
/* 0308 */ lh     $t7, 0x2($v1)
/* 030C */ lui    $at, 0xC01
/* 0310 */ ori    $at, $at, 0xC0
/* 0314 */ sh     $t9, 0x4C($v0)
/* 0318 */ sh     $t8, 0x4A($v0)
/* 031C */ sh     $t6, 0x46($v0)
/* 0320 */ sh     $t7, 0x48($v0)
/* 0324 */ or     $v0, $a3, $at
/* 0328 */ andi   $t2, $v0, 0x1
/* 032C */ sw     $t1, 0x348($sp)
/* 0330 */ beqz   $t2, .L3A8
/* 0334 */ sw     $v0, 0x39C($sp)
/* 0338 */ lw     $t3, 0x34C($sp)
/* 033C */ lwc1   $f16, 0x374($sp)
/* 0340 */ lwc1   $f6, 0x374($sp)
/* 0344 */ beql   $t3, $zero, .L380
/* 0348 */ lwc1   $f8, 0xC($a2)
/* 034C */ lwc1   $f18, 0x18($t3)
/* 0350 */ lwc1   $f6, 0x378($sp)
/* 0354 */ add.s  $f4, $f16, $f18
/* 0358 */ lwc1   $f16, 0x37C($sp)
/* 035C */ swc1   $f4, 0x374($sp)
/* 0360 */ lwc1   $f8, 0x1C($t3)
/* 0364 */ add.s  $f10, $f6, $f8
/* 0368 */ swc1   $f10, 0x378($sp)
/* 036C */ lwc1   $f18, 0x20($t3)
/* 0370 */ add.s  $f4, $f16, $f18
/* 0374 */ b      .L3A8
/* 0378 */ swc1   $f4, 0x37C($sp)
/* 037C */ lwc1   $f8, 0xC($a2)
.L380:
/* 0380 */ lwc1   $f16, 0x378($sp)
/* 0384 */ add.s  $f10, $f6, $f8
/* 0388 */ lwc1   $f6, 0x37C($sp)
/* 038C */ swc1   $f10, 0x374($sp)
/* 0390 */ lwc1   $f18, 0x10($a2)
/* 0394 */ add.s  $f4, $f16, $f18
/* 0398 */ swc1   $f4, 0x378($sp)
/* 039C */ lwc1   $f8, 0x14($a2)
/* 03A0 */ add.s  $f10, $f6, $f8
/* 03A4 */ swc1   $f10, 0x37C($sp)
.L3A8:
/* 03A8 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 03AC */ lw     $t5, GOT_data($gp)
/* 03B0 */ addiu  $t4, $zero, 0x18
/* 03B4 */ lw     $t7, 0x0($t7)
/* 03B8 */ addiu  $t6, $zero, 0x46C
/* 03BC */ addiu  $t5, $t5, %lo(data_D4)
/* 03C0 */ sw     $t5, 0x14($sp)
/* 03C4 */ sw     $t6, 0x18($sp)
/* 03C8 */ sw     $t4, 0x10($sp)
/* 03CC */ sw     $zero, 0x1C($sp)
/* 03D0 */ lw     $t8, 0x0($t7)
/* 03D4 */ lw     $a3, GOT_data($gp)
/* 03D8 */ addiu  $a0, $sp, 0x348
/* 03DC */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 03E0 */ or     $a1, $zero, $zero
/* 03E4 */ addiu  $a2, $zero, 0x15
/* 03E8 */ jalr   $t9
/* 03EC */ addiu  $a3, $a3, %lo(data_0)
/* 03F0 */ lw     $gp, 0x28($sp)
/* 03F4 */ lw     $ra, 0x2C($sp)
/* 03F8 */ addiu  $sp, $sp, 0x3A8
/* 03FC */ jr     $ra
/* 0400 */ nop
/* 0404 */ nop
/* 0408 */ nop
/* 040C */ nop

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
    .word 0x0000000F
    .word 0x03620BB8
    .word 0x01F40016
    .word 0x000F0362
    .word 0x0BB8FE0C
    .word 0x002C000F
    .word 0x00000BB8
    .word 0xFC18003F
    .word 0x000FFC9E
    .word 0x0BB8FE0C
    .word 0x002C000F
    .word 0xFC9E0BB8
    .word 0x01F40016
    .word 0x000F0000
    .word 0x0BB803E8
    .word 0x0000000F
    .word 0x00001770
    .word 0x03E80000
    .word 0x001F0362
    .word 0x177001F4
    .word 0x0016001F
    .word 0x03621770
    .word 0xFE0C002C
    .word 0x001F0000
    .word 0x1770FC18
    .word 0x003F001F
    .word 0xFC9E1770
    .word 0xFE0C002C
    .word 0x001FFC9E
    .word 0x177001F4
    .word 0x0016001F
    .word 0x00001770
    .word 0x03E80000
    .word 0x001F0000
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
data_184:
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
    .word 0x000000FA
data_1FC:
    .word 0x00FA00FA
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
