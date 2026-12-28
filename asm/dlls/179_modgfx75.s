# DLL 179 (id 0x104B): modgfx75 (effect script for modgfx (DLL 14))
# text 0x480, rodata 0x10, data 0x1F0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx75_ctor
dll_dtor   modgfx75_dtor
dll_export modgfx75_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx75_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx75_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx75_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# copy of modgfx10 (camp fire flame), but the count of its sparks is 0
# export 0
glabel modgfx75_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ lw     $v0, GOT_data($gp)
/* 002C */ lw     $v1, GOT_data($gp)
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x4120
/* 0038 */ mtc1   $at, $f12
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ lw     $t1, GOT_data($gp)
/* 0044 */ addiu  $sp, $sp, -0x3B0
/* 0048 */ lwc1   $f14, %lo(ro_4)($at)
/* 004C */ lui    $at, 0x437F
/* 0050 */ mtc1   $at, $f16
/* 0054 */ lui    $at, 0x40A0
/* 0058 */ mtc1   $at, $f18
/* 005C */ mtc1   $zero, $f0
/* 0060 */ sw     $ra, 0x2C($sp)
/* 0064 */ sw     $gp, 0x28($sp)
/* 0068 */ lui    $t2, 0x180
/* 006C */ addiu  $v0, $v0, %lo(data_1B0)
/* 0070 */ addiu  $v1, $v1, %lo(data_174)
/* 0074 */ addiu  $t1, $t1, %lo(data_184)
/* 0078 */ lw     $t9, GOT_data($gp)
/* 007C */ addiu  $t6, $zero, 0x15
/* 0080 */ addiu  $t7, $zero, 0x4
/* 0084 */ addiu  $t8, $zero, 0xE
/* 0088 */ sh     $t6, 0x64($sp)
/* 008C */ sw     $t7, 0x50($sp)
/* 0090 */ sh     $t8, 0x7C($sp)
/* 0094 */ addiu  $t3, $zero, 0x2
/* 0098 */ addiu  $t4, $zero, 0x7
/* 009C */ addiu  $t5, $zero, 0x2
/* 00A0 */ addiu  $t6, $zero, 0x1
/* 00A4 */ addiu  $t7, $zero, 0x7
/* 00A8 */ addiu  $t8, $zero, 0x4
/* 00AC */ addiu  $t9, $t9, %lo(data_194)
/* 00B0 */ sw     $t9, 0x78($sp)
/* 00B4 */ sw     $t3, 0x68($sp)
/* 00B8 */ sh     $t4, 0x94($sp)
/* 00BC */ sw     $t5, 0x80($sp)
/* 00C0 */ sb     $t6, 0xAE($sp)
/* 00C4 */ sh     $t7, 0xAC($sp)
/* 00C8 */ sw     $t8, 0x98($sp)
/* 00CC */ addiu  $t9, $zero, 0x1
/* 00D0 */ addiu  $t3, $zero, 0x7
/* 00D4 */ addiu  $t4, $zero, 0x4
/* 00D8 */ addiu  $t5, $zero, 0x1
/* 00DC */ addiu  $t6, $zero, 0x15
/* 00E0 */ addiu  $t7, $zero, 0x100
/* 00E4 */ addiu  $t8, $zero, 0x2
/* 00E8 */ sb     $t9, 0xC6($sp)
/* 00EC */ sh     $t3, 0xC4($sp)
/* 00F0 */ sw     $t4, 0xB0($sp)
/* 00F4 */ sb     $t5, 0xDE($sp)
/* 00F8 */ sh     $t6, 0xDC($sp)
/* 00FC */ sw     $t7, 0xC8($sp)
/* 0100 */ sb     $t8, 0xF6($sp)
/* 0104 */ addiu  $t9, $zero, 0x3A
/* 0108 */ addiu  $t3, $zero, 0x2
/* 010C */ addiu  $t4, $zero, 0x15
/* 0110 */ addiu  $t5, $zero, 0x100
/* 0114 */ addiu  $t6, $zero, 0x3
/* 0118 */ addiu  $t7, $zero, 0x3A
/* 011C */ addiu  $t8, $zero, 0x3
/* 0120 */ sh     $t9, 0xF4($sp)
/* 0124 */ sb     $t3, 0x10E($sp)
/* 0128 */ sh     $t4, 0x10C($sp)
/* 012C */ sw     $t5, 0xF8($sp)
/* 0130 */ sb     $t6, 0x126($sp)
/* 0134 */ sh     $t7, 0x124($sp)
/* 0138 */ sb     $t8, 0x13E($sp)
/* 013C */ addiu  $t9, $zero, 0x15
/* 0140 */ addiu  $t3, $zero, 0x100
/* 0144 */ addiu  $t4, $zero, 0x4
/* 0148 */ addiu  $t5, $zero, 0x2
/* 014C */ addiu  $t6, $zero, 0x2000
/* 0150 */ addiu  $t7, $zero, 0x5
/* 0154 */ addiu  $t8, $zero, 0x7
/* 0158 */ sh     $t9, 0x13C($sp)
/* 015C */ sw     $t3, 0x128($sp)
/* 0160 */ sb     $t4, 0x156($sp)
/* 0164 */ sh     $t5, 0x154($sp)
/* 0168 */ sw     $t6, 0x140($sp)
/* 016C */ sb     $t7, 0x16E($sp)
/* 0170 */ sh     $t8, 0x16C($sp)
/* 0174 */ addiu  $t9, $zero, 0x4
/* 0178 */ addiu  $t3, $zero, 0x5
/* 017C */ addiu  $t4, $zero, 0x7
/* 0180 */ addiu  $t5, $zero, 0x4
/* 0184 */ addiu  $t6, $zero, 0x5
/* 0188 */ addiu  $t7, $zero, 0x15
/* 018C */ addiu  $t8, $zero, 0x100
/* 0190 */ andi   $t0, $a1, 0xFF
/* 0194 */ sb     $zero, 0x66($sp)
/* 0198 */ sw     $v0, 0x60($sp)
/* 019C */ swc1   $f0, 0x54($sp)
/* 01A0 */ swc1   $f0, 0x58($sp)
/* 01A4 */ swc1   $f0, 0x5C($sp)
/* 01A8 */ sb     $zero, 0x7E($sp)
/* 01AC */ swc1   $f2, 0x6C($sp)
/* 01B0 */ swc1   $f14, 0x70($sp)
/* 01B4 */ swc1   $f2, 0x74($sp)
/* 01B8 */ sb     $zero, 0x96($sp)
/* 01BC */ sw     $v1, 0x90($sp)
/* 01C0 */ swc1   $f2, 0x84($sp)
/* 01C4 */ swc1   $f14, 0x88($sp)
/* 01C8 */ swc1   $f2, 0x8C($sp)
/* 01CC */ sw     $v1, 0xA8($sp)
/* 01D0 */ swc1   $f16, 0x9C($sp)
/* 01D4 */ swc1   $f0, 0xA0($sp)
/* 01D8 */ swc1   $f0, 0xA4($sp)
/* 01DC */ sw     $t1, 0xC0($sp)
/* 01E0 */ swc1   $f16, 0xB4($sp)
/* 01E4 */ swc1   $f0, 0xB8($sp)
/* 01E8 */ swc1   $f0, 0xBC($sp)
/* 01EC */ sw     $v0, 0xD8($sp)
/* 01F0 */ swc1   $f0, 0xCC($sp)
/* 01F4 */ swc1   $f0, 0xD0($sp)
/* 01F8 */ swc1   $f12, 0xD4($sp)
/* 01FC */ sw     $zero, 0xF0($sp)
/* 0200 */ sw     $t2, 0xE0($sp)
/* 0204 */ swc1   $f0, 0xE4($sp)
/* 0208 */ swc1   $f0, 0xE8($sp)
/* 020C */ swc1   $f18, 0xEC($sp)
/* 0210 */ sw     $v0, 0x108($sp)
/* 0214 */ swc1   $f0, 0xFC($sp)
/* 0218 */ swc1   $f0, 0x100($sp)
/* 021C */ swc1   $f12, 0x104($sp)
/* 0220 */ sw     $zero, 0x120($sp)
/* 0224 */ sw     $t2, 0x110($sp)
/* 0228 */ swc1   $f0, 0x114($sp)
/* 022C */ swc1   $f0, 0x118($sp)
/* 0230 */ swc1   $f18, 0x11C($sp)
/* 0234 */ sw     $v0, 0x138($sp)
/* 0238 */ swc1   $f0, 0x12C($sp)
/* 023C */ swc1   $f0, 0x130($sp)
/* 0240 */ swc1   $f12, 0x134($sp)
/* 0244 */ sw     $zero, 0x150($sp)
/* 0248 */ swc1   $f0, 0x144($sp)
/* 024C */ swc1   $f0, 0x148($sp)
/* 0250 */ swc1   $f0, 0x14C($sp)
/* 0254 */ sw     $v1, 0x168($sp)
/* 0258 */ sw     $t9, 0x158($sp)
/* 025C */ swc1   $f0, 0x15C($sp)
/* 0260 */ swc1   $f0, 0x160($sp)
/* 0264 */ swc1   $f0, 0x164($sp)
/* 0268 */ sb     $t3, 0x186($sp)
/* 026C */ sh     $t4, 0x184($sp)
/* 0270 */ sw     $t1, 0x180($sp)
/* 0274 */ sw     $t5, 0x170($sp)
/* 0278 */ swc1   $f0, 0x174($sp)
/* 027C */ swc1   $f0, 0x178($sp)
/* 0280 */ swc1   $f0, 0x17C($sp)
/* 0284 */ sb     $t6, 0x19E($sp)
/* 0288 */ sh     $t7, 0x19C($sp)
/* 028C */ sw     $v0, 0x198($sp)
/* 0290 */ sw     $t8, 0x188($sp)
/* 0294 */ swc1   $f0, 0x18C($sp)
/* 0298 */ swc1   $f0, 0x190($sp)
/* 029C */ swc1   $f12, 0x194($sp)
/* 02A0 */ sb     $zero, 0x3A8($sp)
/* 02A4 */ sw     $a0, 0x354($sp)
/* 02A8 */ sh     $a1, 0x394($sp)
/* 02AC */ swc1   $f0, 0x37C($sp)
/* 02B0 */ swc1   $f0, 0x380($sp)
/* 02B4 */ swc1   $f0, 0x384($sp)
/* 02B8 */ swc1   $f0, 0x370($sp)
/* 02BC */ swc1   $f0, 0x374($sp)
/* 02C0 */ beqz   $t0, .L2F8
/* 02C4 */ swc1   $f0, 0x378($sp)
/* 02C8 */ mtc1   $t0, $f4
/* 02CC */ lui    $at, 0x4F80
/* 02D0 */ bgez   $t0, .L2E4
/* 02D4 */ cvt.s.w $f6, $f4
/* 02D8 */ mtc1   $at, $f8
/* 02DC */ nop
/* 02E0 */ add.s  $f6, $f6, $f8
.L2E4:
/* 02E4 */ lw     $at, GOT_ro($gp)
/* 02E8 */ lwc1   $f10, %lo(ro_8)($at)
/* 02EC */ mul.s  $f4, $f6, $f10
/* 02F0 */ b      .L308
/* 02F4 */ swc1   $f4, 0x388($sp)
.L2F8:
/* 02F8 */ lui    $at, 0x3F80
/* 02FC */ mtc1   $at, $f8
/* 0300 */ nop
/* 0304 */ swc1   $f8, 0x388($sp)
.L308:
/* 0308 */ addiu  $t4, $zero, 0xE
/* 030C */ addiu  $t9, $zero, 0x2
/* 0310 */ sb     $t4, 0x3A9($sp)
/* 0314 */ lw     $t4, GOT_data($gp)
/* 0318 */ lw     $t7, GOT_data($gp)
/* 031C */ lw     $t8, GOT_data($gp)
/* 0320 */ sw     $t9, 0x390($sp)
/* 0324 */ lw     $t9, GOT_data($gp)
/* 0328 */ addiu  $a1, $zero, 0x3
/* 032C */ lh     $t7, %lo(data_1DC)($t7)
/* 0330 */ lh     $t8, %lo(data_1DC+2)($t8)
/* 0334 */ sll    $a0, $a1, 1
/* 0338 */ addiu  $t4, $t4, %lo(data_1DC)
/* 033C */ lh     $t9, %lo(data_1E0)($t9)
/* 0340 */ addiu  $t3, $zero, 0x7
/* 0344 */ addu   $v1, $a0, $t4
/* 0348 */ sw     $t3, 0x38C($sp)
/* 034C */ addiu  $t5, $zero, 0x1E
/* 0350 */ addiu  $t6, $zero, 0xE
/* 0354 */ sb     $t5, 0x3AB($sp)
/* 0358 */ sb     $t6, 0x3AD($sp)
/* 035C */ addiu  $t3, $sp, 0x350
/* 0360 */ sh     $t7, 0x396($sp)
/* 0364 */ sh     $t8, 0x398($sp)
/* 0368 */ sb     $zero, 0x3AA($sp)
/* 036C */ addu   $v0, $a0, $t3
/* 0370 */ sh     $t9, 0x39A($sp)
/* 0374 */ lh     $t8, 0x6($v1)
/* 0378 */ lh     $t7, 0x4($v1)
/* 037C */ lh     $t6, 0x2($v1)
/* 0380 */ lh     $t5, 0x0($v1)
/* 0384 */ lui    $at, 0xC00
/* 0388 */ ori    $at, $at, 0xC0
/* 038C */ sh     $t8, 0x4C($v0)
/* 0390 */ sh     $t7, 0x4A($v0)
/* 0394 */ sh     $t6, 0x48($v0)
/* 0398 */ sh     $t5, 0x46($v0)
/* 039C */ or     $v0, $a3, $at
/* 03A0 */ addiu  $t9, $sp, 0x50
/* 03A4 */ andi   $t3, $v0, 0x1
/* 03A8 */ sw     $t9, 0x350($sp)
/* 03AC */ beqz   $t3, .L424
/* 03B0 */ sw     $v0, 0x3A4($sp)
/* 03B4 */ lw     $t4, 0x354($sp)
/* 03B8 */ lwc1   $f6, 0x37C($sp)
/* 03BC */ lwc1   $f10, 0x37C($sp)
/* 03C0 */ beql   $t4, $zero, .L3FC
/* 03C4 */ lwc1   $f4, 0xC($a2)
/* 03C8 */ lwc1   $f10, 0x18($t4)
/* 03CC */ lwc1   $f8, 0x380($sp)
/* 03D0 */ add.s  $f4, $f6, $f10
/* 03D4 */ swc1   $f4, 0x37C($sp)
/* 03D8 */ lwc1   $f6, 0x1C($t4)
/* 03DC */ lwc1   $f4, 0x384($sp)
/* 03E0 */ add.s  $f10, $f8, $f6
/* 03E4 */ swc1   $f10, 0x380($sp)
/* 03E8 */ lwc1   $f8, 0x20($t4)
/* 03EC */ add.s  $f6, $f4, $f8
/* 03F0 */ b      .L424
/* 03F4 */ swc1   $f6, 0x384($sp)
/* 03F8 */ lwc1   $f4, 0xC($a2)
.L3FC:
/* 03FC */ lwc1   $f6, 0x380($sp)
/* 0400 */ add.s  $f8, $f10, $f4
/* 0404 */ swc1   $f8, 0x37C($sp)
/* 0408 */ lwc1   $f10, 0x10($a2)
/* 040C */ lwc1   $f8, 0x384($sp)
/* 0410 */ add.s  $f4, $f6, $f10
/* 0414 */ swc1   $f4, 0x380($sp)
/* 0418 */ lwc1   $f6, 0x14($a2)
/* 041C */ add.s  $f10, $f8, $f6
/* 0420 */ swc1   $f10, 0x384($sp)
.L424:
/* 0424 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0428 */ lw     $t6, GOT_data($gp)
/* 042C */ addiu  $t5, $zero, 0x18
/* 0430 */ lw     $t8, 0x0($t8)
/* 0434 */ addiu  $t7, $zero, 0x8E
/* 0438 */ addiu  $t6, $t6, %lo(data_D4)
/* 043C */ sw     $t6, 0x14($sp)
/* 0440 */ sw     $t7, 0x18($sp)
/* 0444 */ sw     $t5, 0x10($sp)
/* 0448 */ sw     $zero, 0x1C($sp)
/* 044C */ lw     $t9, 0x0($t8)
/* 0450 */ lw     $a3, GOT_data($gp)
/* 0454 */ addiu  $a0, $sp, 0x350
/* 0458 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 045C */ or     $a1, $zero, $zero
/* 0460 */ addiu  $a2, $zero, 0x15
/* 0464 */ jalr   $t9
/* 0468 */ addiu  $a3, $a3, %lo(data_0)
/* 046C */ lw     $gp, 0x28($sp)
/* 0470 */ lw     $ra, 0x2C($sp)
/* 0474 */ addiu  $sp, $sp, 0x3B0
/* 0478 */ jr     $ra
/* 047C */ nop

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
