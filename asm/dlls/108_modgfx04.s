# DLL 108 (id 0x1004): modgfx04 (effect script for modgfx (DLL 14))
# text 0x3F0, rodata 0x10, data 0x1F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx04_ctor
dll_dtor   modgfx04_dtor
dll_export modgfx04_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx04_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx04_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx04_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# tube of blue lightning texture, 78 high, widens from 0.7 to 8 units and fades (140 ticks)
# export 0
glabel modgfx04_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0xC000
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x4000
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ lw     $v0, GOT_data($gp)
/* 003C */ lw     $t0, GOT_data($gp)
/* 0040 */ lwc1   $f14, %lo(ro_0)($at)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ addiu  $sp, $sp, -0x3A8
/* 004C */ mtc1   $zero, $f0
/* 0050 */ lwc1   $f16, %lo(ro_4)($at)
/* 0054 */ lui    $at, 0x4140
/* 0058 */ mtc1   $at, $f18
/* 005C */ sw     $ra, 0x2C($sp)
/* 0060 */ sw     $gp, 0x28($sp)
/* 0064 */ addiu  $t1, $sp, 0x48
/* 0068 */ lui    $v1, 0x40
/* 006C */ addiu  $v0, $v0, %lo(data_1B0)
/* 0070 */ addiu  $t0, $t0, %lo(data_174)
/* 0074 */ lui    $at, 0x42C8
/* 0078 */ mtc1   $at, $f4
/* 007C */ lui    $at, 0x431B
/* 0080 */ mtc1   $at, $f6
/* 0084 */ addiu  $t6, $zero, 0x15
/* 0088 */ lui    $at, 0xC2C8
/* 008C */ mtc1   $at, $f8
/* 0090 */ sh     $t6, 0x5C($sp)
/* 0094 */ addiu  $t5, $zero, 0x4
/* 0098 */ sw     $t5, 0x90($sp)
/* 009C */ addiu  $t6, $zero, 0x1
/* 00A0 */ lui    $at, 0x4120
/* 00A4 */ mtc1   $at, $f10
/* 00A8 */ sb     $t6, 0xBE($sp)
/* 00AC */ addiu  $t5, $zero, 0x4000
/* 00B0 */ sw     $t5, 0xD8($sp)
/* 00B4 */ addiu  $t6, $zero, 0x2
/* 00B8 */ lui    $at, 0xC120
/* 00BC */ swc1   $f4, 0x80($sp)
/* 00C0 */ mtc1   $at, $f4
/* 00C4 */ sb     $t6, 0x106($sp)
/* 00C8 */ addiu  $t5, $zero, 0x4
/* 00CC */ sw     $t5, 0x120($sp)
/* 00D0 */ addiu  $t6, $zero, 0x3
/* 00D4 */ lui    $at, 0x3F80
/* 00D8 */ swc1   $f6, 0x94($sp)
/* 00DC */ mtc1   $at, $f6
/* 00E0 */ sb     $t6, 0x14E($sp)
/* 00E4 */ subu   $t5, $t1, $t1
/* 00E8 */ addiu  $t6, $t5, 0x108
/* 00EC */ addiu  $at, $zero, 0x18
/* 00F0 */ div    $zero, $t6, $at
/* 00F4 */ addiu  $t8, $zero, 0x15
/* 00F8 */ addiu  $t4, $zero, 0x7
/* 00FC */ sh     $t8, 0x74($sp)
/* 0100 */ addiu  $t9, $zero, 0x2
/* 0104 */ sh     $t4, 0xA4($sp)
/* 0108 */ sw     $t9, 0x60($sp)
/* 010C */ addiu  $t2, $zero, 0x15
/* 0110 */ addiu  $t8, $zero, 0x4000
/* 0114 */ addiu  $t4, $zero, 0x15
/* 0118 */ sw     $t8, 0xA8($sp)
/* 011C */ addiu  $t9, $zero, 0x1
/* 0120 */ sh     $t4, 0xEC($sp)
/* 0124 */ sh     $t2, 0x8C($sp)
/* 0128 */ sb     $t9, 0xD6($sp)
/* 012C */ sh     $t2, 0xD4($sp)
/* 0130 */ addiu  $t8, $zero, 0x2
/* 0134 */ addiu  $t4, $zero, 0x7
/* 0138 */ sb     $t8, 0x11E($sp)
/* 013C */ addiu  $t9, $zero, 0x15
/* 0140 */ addiu  $t2, $zero, 0x2
/* 0144 */ sh     $t4, 0x134($sp)
/* 0148 */ addiu  $t3, $zero, 0x1
/* 014C */ sh     $t9, 0x11C($sp)
/* 0150 */ sw     $t2, 0x108($sp)
/* 0154 */ addiu  $t8, $zero, 0x4000
/* 0158 */ addiu  $t4, $zero, 0x1E
/* 015C */ addiu  $t7, $zero, 0x4
/* 0160 */ sb     $t3, 0xA6($sp)
/* 0164 */ sw     $t8, 0x138($sp)
/* 0168 */ addiu  $t9, $zero, 0x2
/* 016C */ addiu  $t2, $zero, 0x7
/* 0170 */ sb     $t4, 0x3A3($sp)
/* 0174 */ lw     $t4, GOT_data($gp)
/* 0178 */ lw     $t8, GOT_data($gp)
/* 017C */ sw     $t7, 0x48($sp)
/* 0180 */ addiu  $t3, $zero, 0x2
/* 0184 */ sw     $t9, 0x388($sp)
/* 0188 */ sw     $t2, 0x384($sp)
/* 018C */ lw     $t2, GOT_data($gp)
/* 0190 */ lw     $t9, GOT_data($gp)
/* 0194 */ addiu  $t7, $zero, 0x15
/* 0198 */ sb     $t3, 0xEE($sp)
/* 019C */ sh     $a1, 0x38C($sp)
/* 01A0 */ addiu  $t3, $zero, 0x3
/* 01A4 */ sw     $a0, 0x34C($sp)
/* 01A8 */ addiu  $a1, $zero, 0x3
/* 01AC */ lh     $t8, %lo(data_1DC)($t8)
/* 01B0 */ sw     $v1, 0x78($sp)
/* 01B4 */ sw     $v1, 0xC0($sp)
/* 01B8 */ sw     $v1, 0xF0($sp)
/* 01BC */ sb     $t3, 0x136($sp)
/* 01C0 */ sll    $a0, $a1, 1
/* 01C4 */ addiu  $t4, $t4, %lo(data_1DC)
/* 01C8 */ lh     $t2, %lo(data_1E0)($t2)
/* 01CC */ lh     $t9, %lo(data_1DC+2)($t9)
/* 01D0 */ sh     $t7, 0xBC($sp)
/* 01D4 */ sh     $t7, 0x104($sp)
/* 01D8 */ sh     $t7, 0x14C($sp)
/* 01DC */ addiu  $t3, $zero, 0xE
/* 01E0 */ addu   $v1, $a0, $t4
/* 01E4 */ sb     $t3, 0x3A1($sp)
/* 01E8 */ mflo   $t7
/* 01EC */ sw     $v0, 0x58($sp)
/* 01F0 */ sw     $v0, 0x70($sp)
/* 01F4 */ sw     $v0, 0x88($sp)
/* 01F8 */ sw     $v0, 0xB8($sp)
/* 01FC */ sw     $v0, 0xD0($sp)
/* 0200 */ sw     $v0, 0xE8($sp)
/* 0204 */ sw     $v0, 0x100($sp)
/* 0208 */ sw     $v0, 0x118($sp)
/* 020C */ sw     $v0, 0x148($sp)
/* 0210 */ sb     $t7, 0x3A5($sp)
/* 0214 */ addiu  $t3, $sp, 0x348
/* 0218 */ sh     $t8, 0x38E($sp)
/* 021C */ sb     $zero, 0x5E($sp)
/* 0220 */ swc1   $f0, 0x4C($sp)
/* 0224 */ swc1   $f0, 0x50($sp)
/* 0228 */ swc1   $f0, 0x54($sp)
/* 022C */ sb     $zero, 0x76($sp)
/* 0230 */ swc1   $f14, 0x64($sp)
/* 0234 */ swc1   $f16, 0x68($sp)
/* 0238 */ swc1   $f14, 0x6C($sp)
/* 023C */ sb     $zero, 0x8E($sp)
/* 0240 */ swc1   $f0, 0x7C($sp)
/* 0244 */ swc1   $f0, 0x84($sp)
/* 0248 */ sw     $t0, 0xA0($sp)
/* 024C */ swc1   $f0, 0x98($sp)
/* 0250 */ swc1   $f0, 0x9C($sp)
/* 0254 */ swc1   $f2, 0xAC($sp)
/* 0258 */ swc1   $f12, 0xB0($sp)
/* 025C */ swc1   $f0, 0xB4($sp)
/* 0260 */ swc1   $f0, 0xC4($sp)
/* 0264 */ swc1   $f0, 0xCC($sp)
/* 0268 */ swc1   $f12, 0xDC($sp)
/* 026C */ swc1   $f2, 0xE0($sp)
/* 0270 */ swc1   $f0, 0xE4($sp)
/* 0274 */ swc1   $f0, 0xF4($sp)
/* 0278 */ swc1   $f0, 0xFC($sp)
/* 027C */ swc1   $f18, 0x10C($sp)
/* 0280 */ swc1   $f16, 0x110($sp)
/* 0284 */ swc1   $f18, 0x114($sp)
/* 0288 */ sw     $t0, 0x130($sp)
/* 028C */ swc1   $f0, 0x124($sp)
/* 0290 */ swc1   $f0, 0x128($sp)
/* 0294 */ swc1   $f0, 0x12C($sp)
/* 0298 */ swc1   $f12, 0x13C($sp)
/* 029C */ swc1   $f2, 0x140($sp)
/* 02A0 */ swc1   $f0, 0x144($sp)
/* 02A4 */ sb     $zero, 0x3A0($sp)
/* 02A8 */ swc1   $f0, 0x374($sp)
/* 02AC */ swc1   $f0, 0x37C($sp)
/* 02B0 */ swc1   $f0, 0x368($sp)
/* 02B4 */ swc1   $f0, 0x36C($sp)
/* 02B8 */ swc1   $f0, 0x370($sp)
/* 02BC */ sb     $zero, 0x3A2($sp)
/* 02C0 */ addu   $v0, $a0, $t3
/* 02C4 */ swc1   $f8, 0xC8($sp)
/* 02C8 */ swc1   $f10, 0xF8($sp)
/* 02CC */ swc1   $f4, 0x378($sp)
/* 02D0 */ swc1   $f6, 0x380($sp)
/* 02D4 */ sh     $t2, 0x392($sp)
/* 02D8 */ sh     $t9, 0x390($sp)
/* 02DC */ lh     $t8, 0x6($v1)
/* 02E0 */ lh     $t7, 0x4($v1)
/* 02E4 */ lh     $t5, 0x0($v1)
/* 02E8 */ lh     $t6, 0x2($v1)
/* 02EC */ lui    $at, 0xC00
/* 02F0 */ ori    $at, $at, 0x40
/* 02F4 */ sh     $t8, 0x4C($v0)
/* 02F8 */ sh     $t7, 0x4A($v0)
/* 02FC */ sh     $t5, 0x46($v0)
/* 0300 */ sh     $t6, 0x48($v0)
/* 0304 */ or     $v0, $a3, $at
/* 0308 */ andi   $t9, $v0, 0x1
/* 030C */ sw     $t1, 0x348($sp)
/* 0310 */ beqz   $t9, .L388
/* 0314 */ sw     $v0, 0x39C($sp)
/* 0318 */ lw     $t2, 0x34C($sp)
/* 031C */ lwc1   $f8, 0x374($sp)
/* 0320 */ lwc1   $f10, 0x374($sp)
/* 0324 */ beql   $t2, $zero, .L360
/* 0328 */ lwc1   $f4, 0xC($a2)
/* 032C */ lwc1   $f10, 0x18($t2)
/* 0330 */ lwc1   $f6, 0x378($sp)
/* 0334 */ add.s  $f4, $f8, $f10
/* 0338 */ swc1   $f4, 0x374($sp)
/* 033C */ lwc1   $f8, 0x1C($t2)
/* 0340 */ lwc1   $f4, 0x37C($sp)
/* 0344 */ add.s  $f10, $f6, $f8
/* 0348 */ swc1   $f10, 0x378($sp)
/* 034C */ lwc1   $f6, 0x20($t2)
/* 0350 */ add.s  $f8, $f4, $f6
/* 0354 */ b      .L388
/* 0358 */ swc1   $f8, 0x37C($sp)
/* 035C */ lwc1   $f4, 0xC($a2)
.L360:
/* 0360 */ lwc1   $f8, 0x378($sp)
/* 0364 */ add.s  $f6, $f10, $f4
/* 0368 */ swc1   $f6, 0x374($sp)
/* 036C */ lwc1   $f10, 0x10($a2)
/* 0370 */ lwc1   $f6, 0x37C($sp)
/* 0374 */ add.s  $f4, $f8, $f10
/* 0378 */ swc1   $f4, 0x378($sp)
/* 037C */ lwc1   $f8, 0x14($a2)
/* 0380 */ add.s  $f10, $f6, $f8
/* 0384 */ swc1   $f10, 0x37C($sp)
.L388:
/* 0388 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 038C */ lw     $t4, GOT_data($gp)
/* 0390 */ addiu  $t3, $zero, 0x18
/* 0394 */ lw     $t6, 0x0($t6)
/* 0398 */ addiu  $t5, $zero, 0x20B
/* 039C */ addiu  $t4, $t4, %lo(data_D4)
/* 03A0 */ sw     $t4, 0x14($sp)
/* 03A4 */ sw     $t5, 0x18($sp)
/* 03A8 */ sw     $t3, 0x10($sp)
/* 03AC */ sw     $zero, 0x1C($sp)
/* 03B0 */ lw     $t7, 0x0($t6)
/* 03B4 */ lw     $a3, GOT_data($gp)
/* 03B8 */ addiu  $a0, $sp, 0x348
/* 03BC */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 03C0 */ or     $a1, $zero, $zero
/* 03C4 */ addiu  $a2, $zero, 0x15
/* 03C8 */ jalr   $t9
/* 03CC */ addiu  $a3, $a3, %lo(data_0)
/* 03D0 */ lw     $gp, 0x28($sp)
/* 03D4 */ lw     $ra, 0x2C($sp)
/* 03D8 */ addiu  $sp, $sp, 0x3A8
/* 03DC */ jr     $ra
/* 03E0 */ nop
/* 03E4 */ nop
/* 03E8 */ nop
/* 03EC */ nop

dll_rodata
ro_0:
    .word 0x3D851EB8  # 0.065f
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
    .word 0xFE0C002A
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x00340000
    .word 0x00000000
    .word 0x03E8003F
    .word 0x00000000
    .word 0x0BB803E8
    .word 0x0000001F
    .word 0x03620BB8
    .word 0x01F4000B
    .word 0x001F0362
    .word 0x0BB8FE0C
    .word 0x0016001F
    .word 0x00000BB8
    .word 0xFC180020
    .word 0x001FFC9E
    .word 0x0BB8FE0C
    .word 0x002A001F
    .word 0xFC9E0BB8
    .word 0x01F40034
    .word 0x001F0000
    .word 0x0BB803E8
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
    .word 0x0000001E
data_1E0:
    .word 0x0050001E
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
