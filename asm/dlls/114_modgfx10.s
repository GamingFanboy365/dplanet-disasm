# DLL 114 (id 0x100A): modgfx10 (effect script for modgfx (DLL 14))
# text 0x4D0, rodata 0x10, data 0x1F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx10_ctor
dll_dtor   modgfx10_dtor
dll_export modgfx10_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx10_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx10_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx10_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# flame of a fire: turning tube of fire texture, 24 high, with sparks, until modgfxFinish; variants 1, 2
# export 0
glabel modgfx10_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a2, 0x3B8($sp)
/* 0034 */ sw     $a3, 0x3BC($sp)
/* 0038 */ lui    $at, 0x3F80
/* 003C */ lw     $v0, 0x4C($a0)
/* 0040 */ mtc1   $at, $f14
/* 0044 */ addiu  $at, $zero, 0x1
/* 0048 */ bne    $a1, $at, .L68
/* 004C */ lbu    $t0, 0x1A($v0)
/* 0050 */ lw     $a2, GOT_data($gp)
/* 0054 */ lui    $at, 0x4080
/* 0058 */ mtc1   $at, $f14
/* 005C */ addiu  $a2, $a2, %lo(data_1DC)
/* 0060 */ b      .L7C
/* 0064 */ sh     $zero, 0x2($a2)
.L68:
/* 0068 */ addiu  $at, $zero, 0x2
/* 006C */ bnel   $a1, $at, .L80
/* 0070 */ mtc1   $zero, $f0
/* 0074 */ mtc1   $zero, $f14
/* 0078 */ addiu  $t0, $zero, 0x6
.L7C:
/* 007C */ mtc1   $zero, $f0
.L80:
/* 0080 */ lw     $at, GOT_ro($gp)
/* 0084 */ lw     $t9, GOT_data($gp)
/* 0088 */ addiu  $t6, $zero, 0x15
/* 008C */ lwc1   $f2, %lo(ro_0)($at)
/* 0090 */ lui    $at, 0x4120
/* 0094 */ mtc1   $at, $f12
/* 0098 */ lw     $at, GOT_ro($gp)
/* 009C */ addiu  $t2, $zero, 0x2
/* 00A0 */ addiu  $t3, $zero, 0x7
/* 00A4 */ addiu  $t9, $t9, %lo(data_194)
/* 00A8 */ sh     $t6, 0x64($sp)
/* 00AC */ addiu  $t7, $zero, 0x4
/* 00B0 */ sw     $t9, 0x78($sp)
/* 00B4 */ sw     $t2, 0x68($sp)
/* 00B8 */ sh     $t3, 0x94($sp)
/* 00BC */ lw     $v0, GOT_data($gp)
/* 00C0 */ lwc1   $f16, %lo(ro_4)($at)
/* 00C4 */ addiu  $t8, $zero, 0xE
/* 00C8 */ addiu  $t4, $zero, 0x2
/* 00CC */ addiu  $t5, $zero, 0x1
/* 00D0 */ addiu  $t6, $zero, 0x7
/* 00D4 */ addiu  $t9, $zero, 0x7
/* 00D8 */ addiu  $t2, $zero, 0x4
/* 00DC */ addiu  $t3, $zero, 0x1
/* 00E0 */ lui    $at, 0x437F
/* 00E4 */ sw     $t7, 0x50($sp)
/* 00E8 */ sh     $t8, 0x7C($sp)
/* 00EC */ sw     $t4, 0x80($sp)
/* 00F0 */ sb     $t5, 0xAE($sp)
/* 00F4 */ sh     $t6, 0xAC($sp)
/* 00F8 */ sw     $t7, 0x98($sp)
/* 00FC */ sh     $t9, 0xC4($sp)
/* 0100 */ sw     $t2, 0xB0($sp)
/* 0104 */ sb     $t3, 0xDE($sp)
/* 0108 */ mtc1   $at, $f18
/* 010C */ lw     $v1, GOT_data($gp)
/* 0110 */ addiu  $t8, $zero, 0x1
/* 0114 */ addiu  $t4, $zero, 0x15
/* 0118 */ addiu  $t5, $zero, 0x100
/* 011C */ addiu  $t6, $zero, 0x2
/* 0120 */ addiu  $t7, $zero, 0x3A
/* 0124 */ addiu  $t9, $zero, 0x15
/* 0128 */ addiu  $t2, $zero, 0x100
/* 012C */ addiu  $t3, $zero, 0x3
/* 0130 */ lw     $a3, GOT_data($gp)
/* 0134 */ sb     $t8, 0xC6($sp)
/* 0138 */ sh     $t4, 0xDC($sp)
/* 013C */ sw     $t5, 0xC8($sp)
/* 0140 */ sb     $t6, 0xF6($sp)
/* 0144 */ sh     $t7, 0xF4($sp)
/* 0148 */ lui    $at, 0x40A0
/* 014C */ sh     $t9, 0x10C($sp)
/* 0150 */ sw     $t2, 0xF8($sp)
/* 0154 */ sb     $t3, 0x126($sp)
/* 0158 */ addiu  $v0, $v0, %lo(data_1B0)
/* 015C */ addiu  $t8, $zero, 0x2
/* 0160 */ addiu  $t4, $zero, 0x3A
/* 0164 */ addiu  $t5, $zero, 0x3
/* 0168 */ addiu  $t6, $zero, 0x15
/* 016C */ addiu  $t7, $zero, 0x100
/* 0170 */ addiu  $t9, $zero, 0x2
/* 0174 */ addiu  $t2, $zero, 0x2000
/* 0178 */ addiu  $t3, $zero, 0x5
/* 017C */ lw     $a2, GOT_data($gp)
/* 0180 */ mtc1   $at, $f4
/* 0184 */ mtc1   $at, $f6
/* 0188 */ sb     $t8, 0x10E($sp)
/* 018C */ sh     $t4, 0x124($sp)
/* 0190 */ sb     $t5, 0x13E($sp)
/* 0194 */ sh     $t6, 0x13C($sp)
/* 0198 */ sw     $t7, 0x128($sp)
/* 019C */ sh     $t9, 0x154($sp)
/* 01A0 */ sw     $t2, 0x140($sp)
/* 01A4 */ sb     $t3, 0x16E($sp)
/* 01A8 */ addiu  $v1, $v1, %lo(data_174)
/* 01AC */ lui    $t1, 0x180
/* 01B0 */ addiu  $t8, $zero, 0x4
/* 01B4 */ addiu  $t4, $zero, 0x7
/* 01B8 */ addiu  $t5, $zero, 0x4
/* 01BC */ addiu  $t6, $zero, 0x5
/* 01C0 */ addiu  $t7, $zero, 0x7
/* 01C4 */ addiu  $t9, $zero, 0x5
/* 01C8 */ addiu  $t2, $zero, 0x15
/* 01CC */ addiu  $t3, $zero, 0x100
/* 01D0 */ addiu  $a3, $a3, %lo(data_184)
/* 01D4 */ sb     $zero, 0x66($sp)
/* 01D8 */ sw     $v0, 0x60($sp)
/* 01DC */ sb     $zero, 0x7E($sp)
/* 01E0 */ sb     $zero, 0x96($sp)
/* 01E4 */ sw     $v1, 0x90($sp)
/* 01E8 */ sw     $v1, 0xA8($sp)
/* 01EC */ sw     $a3, 0xC0($sp)
/* 01F0 */ sw     $v0, 0xD8($sp)
/* 01F4 */ sw     $zero, 0xF0($sp)
/* 01F8 */ sw     $t1, 0xE0($sp)
/* 01FC */ swc1   $f14, 0xE4($sp)
/* 0200 */ sw     $v0, 0x108($sp)
/* 0204 */ sw     $zero, 0x120($sp)
/* 0208 */ sw     $t1, 0x110($sp)
/* 020C */ swc1   $f14, 0x114($sp)
/* 0210 */ sw     $v0, 0x138($sp)
/* 0214 */ sb     $t8, 0x156($sp)
/* 0218 */ sw     $zero, 0x150($sp)
/* 021C */ sh     $t4, 0x16C($sp)
/* 0220 */ sw     $v1, 0x168($sp)
/* 0224 */ sw     $t5, 0x158($sp)
/* 0228 */ sb     $t6, 0x186($sp)
/* 022C */ sh     $t7, 0x184($sp)
/* 0230 */ sw     $a3, 0x180($sp)
/* 0234 */ sw     $t8, 0x170($sp)
/* 0238 */ sb     $t9, 0x19E($sp)
/* 023C */ sh     $t2, 0x19C($sp)
/* 0240 */ sw     $v0, 0x198($sp)
/* 0244 */ sw     $t3, 0x188($sp)
/* 0248 */ sb     $zero, 0x3A8($sp)
/* 024C */ sw     $a0, 0x354($sp)
/* 0250 */ sh     $a1, 0x394($sp)
/* 0254 */ swc1   $f0, 0x54($sp)
/* 0258 */ swc1   $f0, 0x58($sp)
/* 025C */ swc1   $f0, 0x5C($sp)
/* 0260 */ swc1   $f0, 0xA0($sp)
/* 0264 */ swc1   $f0, 0xA4($sp)
/* 0268 */ swc1   $f0, 0xB8($sp)
/* 026C */ swc1   $f0, 0xBC($sp)
/* 0270 */ swc1   $f0, 0xCC($sp)
/* 0274 */ swc1   $f0, 0xD0($sp)
/* 0278 */ swc1   $f0, 0xE8($sp)
/* 027C */ swc1   $f0, 0xFC($sp)
/* 0280 */ swc1   $f0, 0x100($sp)
/* 0284 */ swc1   $f0, 0x118($sp)
/* 0288 */ swc1   $f0, 0x12C($sp)
/* 028C */ swc1   $f0, 0x130($sp)
/* 0290 */ swc1   $f0, 0x144($sp)
/* 0294 */ swc1   $f0, 0x148($sp)
/* 0298 */ swc1   $f0, 0x14C($sp)
/* 029C */ swc1   $f0, 0x15C($sp)
/* 02A0 */ swc1   $f0, 0x160($sp)
/* 02A4 */ swc1   $f0, 0x164($sp)
/* 02A8 */ swc1   $f0, 0x174($sp)
/* 02AC */ swc1   $f0, 0x178($sp)
/* 02B0 */ swc1   $f0, 0x17C($sp)
/* 02B4 */ swc1   $f0, 0x18C($sp)
/* 02B8 */ swc1   $f0, 0x190($sp)
/* 02BC */ swc1   $f0, 0x37C($sp)
/* 02C0 */ swc1   $f0, 0x380($sp)
/* 02C4 */ swc1   $f0, 0x384($sp)
/* 02C8 */ swc1   $f0, 0x370($sp)
/* 02CC */ swc1   $f0, 0x374($sp)
/* 02D0 */ swc1   $f0, 0x378($sp)
/* 02D4 */ swc1   $f2, 0x6C($sp)
/* 02D8 */ swc1   $f2, 0x74($sp)
/* 02DC */ swc1   $f2, 0x84($sp)
/* 02E0 */ swc1   $f2, 0x8C($sp)
/* 02E4 */ swc1   $f12, 0xD4($sp)
/* 02E8 */ swc1   $f12, 0x104($sp)
/* 02EC */ swc1   $f12, 0x134($sp)
/* 02F0 */ swc1   $f12, 0x194($sp)
/* 02F4 */ swc1   $f16, 0x70($sp)
/* 02F8 */ swc1   $f16, 0x88($sp)
/* 02FC */ swc1   $f18, 0x9C($sp)
/* 0300 */ swc1   $f18, 0xB4($sp)
/* 0304 */ addiu  $a2, $a2, %lo(data_1DC)
/* 0308 */ swc1   $f4, 0xEC($sp)
/* 030C */ beqz   $t0, .L344
/* 0310 */ swc1   $f6, 0x11C($sp)
/* 0314 */ mtc1   $t0, $f8
/* 0318 */ lui    $at, 0x4F80
/* 031C */ bgez   $t0, .L330
/* 0320 */ cvt.s.w $f10, $f8
/* 0324 */ mtc1   $at, $f4
/* 0328 */ nop
/* 032C */ add.s  $f10, $f10, $f4
.L330:
/* 0330 */ lw     $at, GOT_ro($gp)
/* 0334 */ lwc1   $f6, %lo(ro_8)($at)
/* 0338 */ mul.s  $f8, $f10, $f6
/* 033C */ b      .L354
/* 0340 */ swc1   $f8, 0x388($sp)
.L344:
/* 0344 */ lui    $at, 0x3F80
/* 0348 */ mtc1   $at, $f4
/* 034C */ nop
/* 0350 */ swc1   $f4, 0x388($sp)
.L354:
/* 0354 */ lw     $t9, GOT_data($gp)
/* 0358 */ lw     $t2, GOT_data($gp)
/* 035C */ lw     $t3, GOT_data($gp)
/* 0360 */ addiu  $a1, $zero, 0x3
/* 0364 */ sll    $a0, $a1, 1
/* 0368 */ lh     $t9, %lo(data_1DC)($t9)
/* 036C */ lh     $t2, %lo(data_1DC+2)($t2)
/* 0370 */ lh     $t3, %lo(data_1E0)($t3)
/* 0374 */ addiu  $t4, $zero, 0x2
/* 0378 */ addu   $v1, $a2, $a0
/* 037C */ sw     $t4, 0x390($sp)
/* 0380 */ addiu  $t5, $zero, 0x7
/* 0384 */ addiu  $t6, $zero, 0xE
/* 0388 */ addiu  $t7, $zero, 0x1E
/* 038C */ addiu  $t8, $zero, 0xE
/* 0390 */ sw     $t5, 0x38C($sp)
/* 0394 */ sb     $t6, 0x3A9($sp)
/* 0398 */ sb     $t7, 0x3AB($sp)
/* 039C */ sb     $t8, 0x3AD($sp)
/* 03A0 */ addiu  $t4, $sp, 0x350
/* 03A4 */ sb     $zero, 0x3AA($sp)
/* 03A8 */ addu   $v0, $a0, $t4
/* 03AC */ sh     $t9, 0x396($sp)
/* 03B0 */ sh     $t2, 0x398($sp)
/* 03B4 */ sh     $t3, 0x39A($sp)
/* 03B8 */ lh     $t8, 0x6($v1)
/* 03BC */ lh     $t7, 0x4($v1)
/* 03C0 */ lh     $t6, 0x2($v1)
/* 03C4 */ lh     $t5, 0x0($v1)
/* 03C8 */ sh     $t8, 0x4C($v0)
/* 03CC */ sh     $t7, 0x4A($v0)
/* 03D0 */ sh     $t6, 0x48($v0)
/* 03D4 */ sh     $t5, 0x46($v0)
/* 03D8 */ lw     $v0, 0x3BC($sp)
/* 03DC */ lui    $at, 0xC00
/* 03E0 */ ori    $at, $at, 0xC0
/* 03E4 */ or     $t2, $v0, $at
/* 03E8 */ addiu  $t9, $sp, 0x50
/* 03EC */ andi   $t3, $t2, 0x1
/* 03F0 */ sw     $t9, 0x350($sp)
/* 03F4 */ beqz   $t3, .L470
/* 03F8 */ sw     $t2, 0x3A4($sp)
/* 03FC */ lw     $t4, 0x354($sp)
/* 0400 */ lwc1   $f10, 0x37C($sp)
/* 0404 */ lw     $t5, 0x3B8($sp)
/* 0408 */ beql   $t4, $zero, .L444
/* 040C */ lwc1   $f6, 0x37C($sp)
/* 0410 */ lwc1   $f6, 0x18($t4)
/* 0414 */ lwc1   $f4, 0x380($sp)
/* 0418 */ add.s  $f8, $f10, $f6
/* 041C */ swc1   $f8, 0x37C($sp)
/* 0420 */ lwc1   $f10, 0x1C($t4)
/* 0424 */ lwc1   $f8, 0x384($sp)
/* 0428 */ add.s  $f6, $f4, $f10
/* 042C */ swc1   $f6, 0x380($sp)
/* 0430 */ lwc1   $f4, 0x20($t4)
/* 0434 */ add.s  $f10, $f8, $f4
/* 0438 */ b      .L470
/* 043C */ swc1   $f10, 0x384($sp)
/* 0440 */ lwc1   $f6, 0x37C($sp)
.L444:
/* 0444 */ lwc1   $f8, 0xC($t5)
/* 0448 */ lwc1   $f10, 0x380($sp)
/* 044C */ add.s  $f4, $f6, $f8
/* 0450 */ swc1   $f4, 0x37C($sp)
/* 0454 */ lwc1   $f6, 0x10($t5)
/* 0458 */ lwc1   $f4, 0x384($sp)
/* 045C */ add.s  $f8, $f10, $f6
/* 0460 */ swc1   $f8, 0x380($sp)
/* 0464 */ lwc1   $f10, 0x14($t5)
/* 0468 */ add.s  $f6, $f4, $f10
/* 046C */ swc1   $f6, 0x384($sp)
.L470:
/* 0470 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 0474 */ lw     $t7, GOT_data($gp)
/* 0478 */ addiu  $t6, $zero, 0x18
/* 047C */ lw     $t9, 0x0($t9)
/* 0480 */ addiu  $t8, $zero, 0x8E
/* 0484 */ addiu  $t7, $t7, %lo(data_D4)
/* 0488 */ sw     $t7, 0x14($sp)
/* 048C */ sw     $t8, 0x18($sp)
/* 0490 */ sw     $t6, 0x10($sp)
/* 0494 */ sw     $zero, 0x1C($sp)
/* 0498 */ lw     $t2, 0x0($t9)
/* 049C */ lw     $a3, GOT_data($gp)
/* 04A0 */ addiu  $a0, $sp, 0x350
/* 04A4 */ lw     $t9, 0x8($t2)  # gDLL_modgfx[1]
/* 04A8 */ or     $a1, $zero, $zero
/* 04AC */ addiu  $a2, $zero, 0x15
/* 04B0 */ jalr   $t9
/* 04B4 */ addiu  $a3, $a3, %lo(data_0)
/* 04B8 */ lw     $gp, 0x28($sp)
/* 04BC */ lw     $ra, 0x2C($sp)
/* 04C0 */ addiu  $sp, $sp, 0x3B0
/* 04C4 */ jr     $ra
/* 04C8 */ nop
/* 04CC */ nop

dll_rodata
ro_0:
    .word 0x3F733333  # 0.95f
ro_4:
    .word 0x3ECCCCCD  # 0.4f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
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
    .word 0x0000000F
    .word 0x03620640
    .word 0x01F4000B
    .word 0x000F0362
    .word 0x0640FE0C
    .word 0x0016000F
    .word 0x00000640
    .word 0xFC180020
    .word 0x000FFC9E
    .word 0x0640FE0C
    .word 0x002A000F
    .word 0xFC9E0640
    .word 0x01F40034
    .word 0x000F0000
    .word 0x064003E8
    .word 0x003F000F
    .word 0x00001770
    .word 0x03E80000
    .word 0x001F0362
    .word 0x177001F4
    .word 0x000B001F
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x001F0000
    .word 0x1770FC18
    .word 0x0020001F
    .word 0xFC9E1770
    .word 0xFE0C002A
    .word 0x001FFC9E
    .word 0x177001F4
    .word 0x0034001F
    .word 0x00001770
    .word 0x03E8003F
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
data_194:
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
    .word 0x00000104
data_1E0:
    .word 0x003C003C
    .word 0x00010104
    .word 0x00000000
    .word 0x00000000
