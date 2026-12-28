# DLL 118 (id 0x100E): modgfx14 (effect script for modgfx (DLL 14))
# text 0x500, rodata 0x10, data 0x1F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx14_ctor
dll_dtor   modgfx14_dtor
dll_export modgfx14_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx14_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx14_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx14_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# plain light-blue beam, 120 high, that opens, turns and closes (300 ticks); lights nearby objects
# export 0
glabel modgfx14_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ lw     $v0, GOT_data($gp)
/* 002C */ lw     $t2, GOT_data($gp)
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x4000
/* 0038 */ mtc1   $at, $f12
/* 003C */ lui    $at, 0x3F80
/* 0040 */ mtc1   $at, $f14
/* 0044 */ lui    $at, 0xC316
/* 0048 */ mtc1   $at, $f16
/* 004C */ lw     $at, GOT_ro($gp)
/* 0050 */ addiu  $sp, $sp, -0x3A8
/* 0054 */ mtc1   $zero, $f0
/* 0058 */ sw     $ra, 0x2C($sp)
/* 005C */ sw     $gp, 0x28($sp)
/* 0060 */ lui    $v1, 0x8
/* 0064 */ lui    $t0, 0x2000
/* 0068 */ lui    $t1, 0x40
/* 006C */ addiu  $v0, $v0, %lo(data_1B0)
/* 0070 */ addiu  $t2, $t2, %lo(data_174)
/* 0074 */ lwc1   $f18, %lo(ro_4)($at)
/* 0078 */ lui    $at, 0x4190
/* 007C */ mtc1   $at, $f4
/* 0080 */ lui    $at, 0x4198
/* 0084 */ mtc1   $at, $f6
/* 0088 */ addiu  $t6, $zero, 0x15
/* 008C */ addiu  $t9, $zero, 0x2
/* 0090 */ lui    $at, 0x43E1
/* 0094 */ mtc1   $at, $f8
/* 0098 */ sh     $t6, 0x5C($sp)
/* 009C */ sw     $t9, 0x60($sp)
/* 00A0 */ addiu  $t7, $zero, 0x4
/* 00A4 */ lui    $at, 0x42C8
/* 00A8 */ addiu  $t6, $zero, 0x2
/* 00AC */ addiu  $t9, $zero, 0x4
/* 00B0 */ mtc1   $at, $f10
/* 00B4 */ sw     $t7, 0x48($sp)
/* 00B8 */ addiu  $t5, $zero, 0x15
/* 00BC */ sw     $t6, 0xC0($sp)
/* 00C0 */ sw     $t9, 0xD8($sp)
/* 00C4 */ sh     $t5, 0xD4($sp)
/* 00C8 */ lui    $at, 0x4348
/* 00CC */ addiu  $t7, $zero, 0x1
/* 00D0 */ addiu  $t6, $zero, 0x1
/* 00D4 */ addiu  $t9, $zero, 0x1
/* 00D8 */ sb     $t7, 0xEE($sp)
/* 00DC */ addiu  $t5, $zero, 0x4000
/* 00E0 */ sb     $t6, 0x11E($sp)
/* 00E4 */ sb     $t9, 0x14E($sp)
/* 00E8 */ swc1   $f4, 0x80($sp)
/* 00EC */ swc1   $f6, 0x84($sp)
/* 00F0 */ mtc1   $at, $f4
/* 00F4 */ mtc1   $at, $f6
/* 00F8 */ addiu  $t7, $zero, 0x100
/* 00FC */ addiu  $t6, $zero, 0x2
/* 0100 */ addiu  $t9, $zero, 0x3
/* 0104 */ addiu  $t8, $zero, 0x15
/* 0108 */ addiu  $t3, $zero, 0x50
/* 010C */ lui    $at, 0x437F
/* 0110 */ sw     $t5, 0xF0($sp)
/* 0114 */ sw     $t5, 0x150($sp)
/* 0118 */ sb     $t6, 0x17E($sp)
/* 011C */ sb     $t9, 0x1AE($sp)
/* 0120 */ swc1   $f8, 0x98($sp)
/* 0124 */ mtc1   $at, $f8
/* 0128 */ sh     $t8, 0x74($sp)
/* 012C */ sh     $t3, 0x8C($sp)
/* 0130 */ addiu  $t4, $zero, 0x1
/* 0134 */ sw     $t7, 0x108($sp)
/* 0138 */ sw     $t7, 0x168($sp)
/* 013C */ addiu  $t5, $zero, 0x3
/* 0140 */ addiu  $t6, $zero, 0x15
/* 0144 */ addiu  $t9, $zero, 0x100
/* 0148 */ sb     $t4, 0xD6($sp)
/* 014C */ addiu  $t8, $zero, 0x7
/* 0150 */ addiu  $t3, $zero, 0x1
/* 0154 */ lui    $at, 0x42C8
/* 0158 */ sb     $t5, 0x1C6($sp)
/* 015C */ sh     $t6, 0x1C4($sp)
/* 0160 */ addiu  $t7, $zero, 0x4000
/* 0164 */ sw     $t9, 0x1C8($sp)
/* 0168 */ swc1   $f10, 0xB0($sp)
/* 016C */ mtc1   $at, $f10
/* 0170 */ sh     $t8, 0xEC($sp)
/* 0174 */ sb     $t3, 0x106($sp)
/* 0178 */ addiu  $t4, $zero, 0x15
/* 017C */ sw     $t7, 0x1B0($sp)
/* 0180 */ addiu  $t5, $zero, 0x2
/* 0184 */ addiu  $t6, $zero, 0x4
/* 0188 */ addiu  $t9, $zero, 0xE
/* 018C */ addiu  $t8, $zero, 0x1
/* 0190 */ addiu  $t3, $zero, 0x2
/* 0194 */ lui    $at, 0xC3E1
/* 0198 */ sw     $t5, 0x1E0($sp)
/* 019C */ sb     $t6, 0x20E($sp)
/* 01A0 */ addiu  $t7, $zero, 0x2
/* 01A4 */ sb     $t9, 0x3A1($sp)
/* 01A8 */ swc1   $f4, 0xC4($sp)
/* 01AC */ mtc1   $at, $f4
/* 01B0 */ lw     $t9, GOT_data($gp)
/* 01B4 */ lw     $t6, GOT_data($gp)
/* 01B8 */ lw     $t5, GOT_data($gp)
/* 01BC */ sh     $t4, 0x104($sp)
/* 01C0 */ sb     $t8, 0x136($sp)
/* 01C4 */ sb     $t3, 0x166($sp)
/* 01C8 */ sh     $t4, 0x164($sp)
/* 01CC */ sw     $t7, 0x388($sp)
/* 01D0 */ lw     $t7, GOT_data($gp)
/* 01D4 */ addiu  $t8, $zero, 0x3
/* 01D8 */ addiu  $t3, $zero, 0x7
/* 01DC */ addiu  $t4, $zero, 0x4
/* 01E0 */ lui    $at, 0x4190
/* 01E4 */ sh     $a1, 0x38C($sp)
/* 01E8 */ swc1   $f6, 0xCC($sp)
/* 01EC */ mtc1   $at, $f6
/* 01F0 */ sh     $t3, 0x1AC($sp)
/* 01F4 */ sw     $t4, 0x198($sp)
/* 01F8 */ sw     $a0, 0x34C($sp)
/* 01FC */ addiu  $a1, $zero, 0x3
/* 0200 */ lh     $t6, %lo(data_1DC+2)($t6)
/* 0204 */ lh     $t5, %lo(data_1DC)($t5)
/* 0208 */ sw     $v1, 0x90($sp)
/* 020C */ sw     $v1, 0x120($sp)
/* 0210 */ sb     $t8, 0x196($sp)
/* 0214 */ sw     $v1, 0x180($sp)
/* 0218 */ sb     $t8, 0x1DE($sp)
/* 021C */ addiu  $t3, $zero, 0x3
/* 0220 */ addiu  $t4, $zero, 0x15
/* 0224 */ lui    $at, 0x4198
/* 0228 */ sll    $a0, $a1, 1
/* 022C */ swc1   $f8, 0xDC($sp)
/* 0230 */ addiu  $t9, $t9, %lo(data_1DC)
/* 0234 */ mtc1   $at, $f8
/* 0238 */ lh     $t7, %lo(data_1E0)($t7)
/* 023C */ sb     $t3, 0x1F6($sp)
/* 0240 */ sh     $t4, 0x1F4($sp)
/* 0244 */ addiu  $t8, $zero, 0x7
/* 0248 */ addu   $v1, $a0, $t9
/* 024C */ sw     $t8, 0x384($sp)
/* 0250 */ addiu  $t3, $zero, 0x1E
/* 0254 */ addiu  $t4, $zero, 0x14
/* 0258 */ sw     $v0, 0x58($sp)
/* 025C */ sw     $v0, 0x70($sp)
/* 0260 */ sw     $v0, 0xD0($sp)
/* 0264 */ sw     $v0, 0x100($sp)
/* 0268 */ sw     $v0, 0x160($sp)
/* 026C */ sw     $v0, 0x1C0($sp)
/* 0270 */ sw     $v0, 0x1F0($sp)
/* 0274 */ sb     $t3, 0x3A3($sp)
/* 0278 */ sb     $t4, 0x3A5($sp)
/* 027C */ addiu  $t8, $sp, 0x348
/* 0280 */ sh     $t6, 0x390($sp)
/* 0284 */ sh     $t5, 0x38E($sp)
/* 0288 */ sb     $zero, 0x5E($sp)
/* 028C */ swc1   $f0, 0x4C($sp)
/* 0290 */ swc1   $f0, 0x50($sp)
/* 0294 */ swc1   $f0, 0x54($sp)
/* 0298 */ sb     $zero, 0x76($sp)
/* 029C */ swc1   $f2, 0x64($sp)
/* 02A0 */ swc1   $f12, 0x68($sp)
/* 02A4 */ swc1   $f2, 0x6C($sp)
/* 02A8 */ sb     $zero, 0x8E($sp)
/* 02AC */ sw     $zero, 0x88($sp)
/* 02B0 */ sw     $t0, 0x78($sp)
/* 02B4 */ swc1   $f18, 0x7C($sp)
/* 02B8 */ sb     $zero, 0xA6($sp)
/* 02BC */ sh     $zero, 0xA4($sp)
/* 02C0 */ sw     $zero, 0xA0($sp)
/* 02C4 */ swc1   $f0, 0x94($sp)
/* 02C8 */ swc1   $f0, 0x9C($sp)
/* 02CC */ sb     $zero, 0xBE($sp)
/* 02D0 */ sh     $zero, 0xBC($sp)
/* 02D4 */ sw     $zero, 0xB8($sp)
/* 02D8 */ sw     $t1, 0xA8($sp)
/* 02DC */ swc1   $f0, 0xAC($sp)
/* 02E0 */ swc1   $f0, 0xB4($sp)
/* 02E4 */ swc1   $f14, 0xC8($sp)
/* 02E8 */ sw     $t2, 0xE8($sp)
/* 02EC */ swc1   $f0, 0xE0($sp)
/* 02F0 */ swc1   $f0, 0xE4($sp)
/* 02F4 */ swc1   $f0, 0xF4($sp)
/* 02F8 */ swc1   $f12, 0xF8($sp)
/* 02FC */ swc1   $f0, 0xFC($sp)
/* 0300 */ sh     $zero, 0x11C($sp)
/* 0304 */ sw     $zero, 0x118($sp)
/* 0308 */ swc1   $f0, 0x10C($sp)
/* 030C */ swc1   $f0, 0x110($sp)
/* 0310 */ swc1   $f16, 0x114($sp)
/* 0314 */ sh     $zero, 0x134($sp)
/* 0318 */ sw     $zero, 0x130($sp)
/* 031C */ swc1   $f0, 0x124($sp)
/* 0320 */ swc1   $f0, 0x12C($sp)
/* 0324 */ sh     $zero, 0x14C($sp)
/* 0328 */ sw     $zero, 0x148($sp)
/* 032C */ sw     $t1, 0x138($sp)
/* 0330 */ swc1   $f0, 0x13C($sp)
/* 0334 */ swc1   $f0, 0x140($sp)
/* 0338 */ swc1   $f0, 0x144($sp)
/* 033C */ swc1   $f0, 0x154($sp)
/* 0340 */ swc1   $f12, 0x158($sp)
/* 0344 */ swc1   $f0, 0x15C($sp)
/* 0348 */ sh     $zero, 0x17C($sp)
/* 034C */ sw     $zero, 0x178($sp)
/* 0350 */ swc1   $f0, 0x16C($sp)
/* 0354 */ swc1   $f0, 0x170($sp)
/* 0358 */ swc1   $f16, 0x174($sp)
/* 035C */ sh     $zero, 0x194($sp)
/* 0360 */ sw     $zero, 0x190($sp)
/* 0364 */ swc1   $f0, 0x184($sp)
/* 0368 */ swc1   $f0, 0x18C($sp)
/* 036C */ sw     $t2, 0x1A8($sp)
/* 0370 */ swc1   $f0, 0x19C($sp)
/* 0374 */ swc1   $f0, 0x1A0($sp)
/* 0378 */ swc1   $f0, 0x1A4($sp)
/* 037C */ swc1   $f0, 0x1B4($sp)
/* 0380 */ swc1   $f12, 0x1B8($sp)
/* 0384 */ swc1   $f0, 0x1BC($sp)
/* 0388 */ sh     $zero, 0x1DC($sp)
/* 038C */ sw     $zero, 0x1D8($sp)
/* 0390 */ swc1   $f0, 0x1CC($sp)
/* 0394 */ swc1   $f0, 0x1D0($sp)
/* 0398 */ swc1   $f16, 0x1D4($sp)
/* 039C */ swc1   $f2, 0x1E4($sp)
/* 03A0 */ swc1   $f14, 0x1E8($sp)
/* 03A4 */ swc1   $f2, 0x1EC($sp)
/* 03A8 */ sh     $zero, 0x20C($sp)
/* 03AC */ sw     $zero, 0x208($sp)
/* 03B0 */ sw     $t0, 0x1F8($sp)
/* 03B4 */ swc1   $f18, 0x1FC($sp)
/* 03B8 */ sb     $zero, 0x3A0($sp)
/* 03BC */ swc1   $f0, 0x374($sp)
/* 03C0 */ swc1   $f0, 0x378($sp)
/* 03C4 */ swc1   $f0, 0x37C($sp)
/* 03C8 */ swc1   $f0, 0x368($sp)
/* 03CC */ swc1   $f0, 0x36C($sp)
/* 03D0 */ swc1   $f0, 0x370($sp)
/* 03D4 */ swc1   $f14, 0x380($sp)
/* 03D8 */ sb     $zero, 0x3A2($sp)
/* 03DC */ addu   $v0, $a0, $t8
/* 03E0 */ swc1   $f10, 0x128($sp)
/* 03E4 */ swc1   $f4, 0x188($sp)
/* 03E8 */ swc1   $f6, 0x200($sp)
/* 03EC */ swc1   $f8, 0x204($sp)
/* 03F0 */ sh     $t7, 0x392($sp)
/* 03F4 */ lh     $t5, 0x4($v1)
/* 03F8 */ lh     $t6, 0x6($v1)
/* 03FC */ lh     $t4, 0x2($v1)
/* 0400 */ lh     $t3, 0x0($v1)
/* 0404 */ lui    $at, 0xC01
/* 0408 */ ori    $at, $at, 0x80
/* 040C */ sh     $t5, 0x4A($v0)
/* 0410 */ sh     $t6, 0x4C($v0)
/* 0414 */ sh     $t4, 0x48($v0)
/* 0418 */ sh     $t3, 0x46($v0)
/* 041C */ or     $v0, $a3, $at
/* 0420 */ addiu  $t7, $sp, 0x48
/* 0424 */ andi   $t8, $v0, 0x1
/* 0428 */ sw     $t7, 0x348($sp)
/* 042C */ beqz   $t8, .L4A4
/* 0430 */ sw     $v0, 0x39C($sp)
/* 0434 */ lw     $t9, 0x34C($sp)
/* 0438 */ lwc1   $f10, 0x374($sp)
/* 043C */ lwc1   $f4, 0x374($sp)
/* 0440 */ beql   $t9, $zero, .L47C
/* 0444 */ lwc1   $f6, 0xC($a2)
/* 0448 */ lwc1   $f4, 0x18($t9)
/* 044C */ lwc1   $f8, 0x378($sp)
/* 0450 */ add.s  $f6, $f10, $f4
/* 0454 */ swc1   $f6, 0x374($sp)
/* 0458 */ lwc1   $f10, 0x1C($t9)
/* 045C */ lwc1   $f6, 0x37C($sp)
/* 0460 */ add.s  $f4, $f8, $f10
/* 0464 */ swc1   $f4, 0x378($sp)
/* 0468 */ lwc1   $f8, 0x20($t9)
/* 046C */ add.s  $f10, $f6, $f8
/* 0470 */ b      .L4A4
/* 0474 */ swc1   $f10, 0x37C($sp)
/* 0478 */ lwc1   $f6, 0xC($a2)
.L47C:
/* 047C */ lwc1   $f10, 0x378($sp)
/* 0480 */ add.s  $f8, $f4, $f6
/* 0484 */ swc1   $f8, 0x374($sp)
/* 0488 */ lwc1   $f4, 0x10($a2)
/* 048C */ lwc1   $f8, 0x37C($sp)
/* 0490 */ add.s  $f6, $f10, $f4
/* 0494 */ swc1   $f6, 0x378($sp)
/* 0498 */ lwc1   $f10, 0x14($a2)
/* 049C */ add.s  $f4, $f8, $f10
/* 04A0 */ swc1   $f4, 0x37C($sp)
.L4A4:
/* 04A4 */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 04A8 */ lw     $t4, GOT_data($gp)
/* 04AC */ addiu  $t3, $zero, 0x18
/* 04B0 */ lw     $t6, 0x0($t6)
/* 04B4 */ addiu  $t5, $zero, 0x155
/* 04B8 */ addiu  $t4, $t4, %lo(data_D4)
/* 04BC */ sw     $t4, 0x14($sp)
/* 04C0 */ sw     $t5, 0x18($sp)
/* 04C4 */ sw     $t3, 0x10($sp)
/* 04C8 */ sw     $zero, 0x1C($sp)
/* 04CC */ lw     $t7, 0x0($t6)
/* 04D0 */ lw     $a3, GOT_data($gp)
/* 04D4 */ addiu  $a0, $sp, 0x348
/* 04D8 */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 04DC */ or     $a1, $zero, $zero
/* 04E0 */ addiu  $a2, $zero, 0x15
/* 04E4 */ jalr   $t9
/* 04E8 */ addiu  $a3, $a3, %lo(data_0)
/* 04EC */ lw     $gp, 0x28($sp)
/* 04F0 */ lw     $ra, 0x2C($sp)
/* 04F4 */ addiu  $sp, $sp, 0x3A8
/* 04F8 */ jr     $ra
/* 04FC */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x4479C000  # 999f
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
    .word 0x0016003F
    .word 0xFC9E0BB8
    .word 0x01F4000B
    .word 0x003F0000
    .word 0x0BB803E8
    .word 0x0000003F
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
    .word 0x00C80032
    .word 0x00010000
    .word 0x00000000
    .word 0x00000000
