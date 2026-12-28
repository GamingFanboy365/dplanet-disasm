# DLL 161 (id 0x1039): modgfx57 (effect script for modgfx (DLL 14))
# text 0x550, rodata 0x10, data 0x1B0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx57_ctor
dll_dtor   modgfx57_dtor
dll_export modgfx57_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx57_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx57_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx57_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# flower-shaped ring of flames, blue to pink, that opens, flickers and spreads (about 150 ticks)
# export 0
glabel modgfx57_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x437F
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ lw     $v0, GOT_data($gp)
/* 003C */ lw     $v1, GOT_data($gp)
/* 0040 */ lwc1   $f14, %lo(ro_0)($at)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ lw     $t0, GOT_data($gp)
/* 004C */ lw     $t1, GOT_data($gp)
/* 0050 */ lw     $t2, GOT_data($gp)
/* 0054 */ addiu  $sp, $sp, -0x3A8
/* 0058 */ lwc1   $f16, %lo(ro_4)($at)
/* 005C */ lui    $at, 0x4040
/* 0060 */ mtc1   $at, $f18
/* 0064 */ mtc1   $zero, $f0
/* 0068 */ sw     $ra, 0x2C($sp)
/* 006C */ sw     $gp, 0x28($sp)
/* 0070 */ addiu  $t3, $sp, 0x48
/* 0074 */ addiu  $v0, $v0, %lo(data_150)
/* 0078 */ addiu  $v1, $v1, %lo(data_114)
/* 007C */ addiu  $t0, $t0, %lo(data_128)
/* 0080 */ addiu  $t1, $t1, %lo(data_188)
/* 0084 */ addiu  $t2, $t2, %lo(data_194)
/* 0088 */ addiu  $t6, $zero, 0x12
/* 008C */ sh     $t6, 0x5C($sp)
/* 0090 */ lw     $at, GOT_ro($gp)
/* 0094 */ addiu  $t5, $zero, 0x9
/* 0098 */ addiu  $t6, $zero, 0x2
/* 009C */ sh     $t5, 0x8C($sp)
/* 00A0 */ sw     $t6, 0x78($sp)
/* 00A4 */ addiu  $t5, $zero, 0x8
/* 00A8 */ addiu  $t6, $zero, 0x1
/* 00AC */ lwc1   $f4, %lo(ro_8)($at)
/* 00B0 */ sw     $t5, 0xA8($sp)
/* 00B4 */ sb     $t6, 0xD6($sp)
/* 00B8 */ lui    $at, 0x3FE0
/* 00BC */ addiu  $t5, $zero, 0x9
/* 00C0 */ addiu  $t6, $zero, 0x2
/* 00C4 */ mtc1   $at, $f6
/* 00C8 */ sw     $t6, 0xD8($sp)
/* 00CC */ lui    $at, 0x3F00
/* 00D0 */ sh     $t5, 0xEC($sp)
/* 00D4 */ sh     $t5, 0x11C($sp)
/* 00D8 */ addiu  $t6, $zero, 0x8
/* 00DC */ mtc1   $at, $f8
/* 00E0 */ sw     $t6, 0x108($sp)
/* 00E4 */ addiu  $t5, $zero, 0x3
/* 00E8 */ lui    $at, 0x3FE0
/* 00EC */ sb     $t5, 0x14E($sp)
/* 00F0 */ addiu  $t6, $zero, 0x5
/* 00F4 */ mtc1   $at, $f10
/* 00F8 */ sh     $t6, 0x14C($sp)
/* 00FC */ addiu  $t5, $zero, 0x2
/* 0100 */ lui    $at, 0x4316
/* 0104 */ sw     $t5, 0x150($sp)
/* 0108 */ addiu  $t6, $zero, 0x4
/* 010C */ swc1   $f4, 0x80($sp)
/* 0110 */ mtc1   $at, $f4
/* 0114 */ sb     $t6, 0x17E($sp)
/* 0118 */ addiu  $t5, $zero, 0x12
/* 011C */ lui    $at, 0x431B
/* 0120 */ sh     $t5, 0x194($sp)
/* 0124 */ addiu  $t6, $zero, 0x100
/* 0128 */ swc1   $f6, 0x94($sp)
/* 012C */ mtc1   $at, $f6
/* 0130 */ sw     $t6, 0x180($sp)
/* 0134 */ addiu  $t5, $zero, 0x4
/* 0138 */ lui    $at, 0xC120
/* 013C */ sb     $t5, 0x1C6($sp)
/* 0140 */ addiu  $t6, $zero, 0x4
/* 0144 */ sh     $t6, 0x1C4($sp)
/* 0148 */ addiu  $t5, $zero, 0x1000
/* 014C */ swc1   $f8, 0x98($sp)
/* 0150 */ swc1   $f10, 0x9C($sp)
/* 0154 */ mtc1   $at, $f8
/* 0158 */ mtc1   $at, $f10
/* 015C */ sw     $t5, 0x1C8($sp)
/* 0160 */ addiu  $t6, $zero, 0x6
/* 0164 */ sb     $t6, 0x1F6($sp)
/* 0168 */ addiu  $t5, $zero, 0x12
/* 016C */ lui    $at, 0x4000
/* 0170 */ sh     $t5, 0x20C($sp)
/* 0174 */ addiu  $t6, $zero, 0x2
/* 0178 */ swc1   $f4, 0xE0($sp)
/* 017C */ swc1   $f6, 0x110($sp)
/* 0180 */ mtc1   $at, $f4
/* 0184 */ mtc1   $at, $f6
/* 0188 */ sw     $t6, 0x1F8($sp)
/* 018C */ subu   $t5, $t3, $t3
/* 0190 */ addiu  $t6, $t5, 0x1C8
/* 0194 */ addiu  $at, $zero, 0x18
/* 0198 */ div    $zero, $t6, $at
/* 019C */ addiu  $t7, $zero, 0x4
/* 01A0 */ sw     $t7, 0x48($sp)
/* 01A4 */ addiu  $t8, $zero, 0x9
/* 01A8 */ addiu  $t7, $zero, 0x12
/* 01AC */ sh     $t8, 0x74($sp)
/* 01B0 */ addiu  $t9, $zero, 0x8
/* 01B4 */ sw     $t9, 0x60($sp)
/* 01B8 */ sh     $t7, 0xA4($sp)
/* 01BC */ addiu  $t8, $zero, 0x2
/* 01C0 */ sh     $t7, 0xD4($sp)
/* 01C4 */ sw     $t8, 0x90($sp)
/* 01C8 */ addiu  $t9, $zero, 0x9
/* 01CC */ addiu  $t7, $zero, 0x2
/* 01D0 */ sh     $t9, 0xBC($sp)
/* 01D4 */ addiu  $t8, $zero, 0x4
/* 01D8 */ sb     $t7, 0x106($sp)
/* 01DC */ sw     $t8, 0xC0($sp)
/* 01E0 */ addiu  $t9, $zero, 0x1
/* 01E4 */ addiu  $t7, $zero, 0x3
/* 01E8 */ sb     $t9, 0xEE($sp)
/* 01EC */ addiu  $t8, $zero, 0x20
/* 01F0 */ sb     $t7, 0x136($sp)
/* 01F4 */ sw     $t8, 0xF0($sp)
/* 01F8 */ addiu  $t9, $zero, 0x3
/* 01FC */ addiu  $t7, $zero, 0x2
/* 0200 */ sb     $t9, 0x11E($sp)
/* 0204 */ addiu  $t8, $zero, 0x12
/* 0208 */ sw     $t7, 0x138($sp)
/* 020C */ sh     $t8, 0x134($sp)
/* 0210 */ addiu  $t9, $zero, 0x100
/* 0214 */ addiu  $t7, $zero, 0x9
/* 0218 */ sw     $t9, 0x120($sp)
/* 021C */ addiu  $t8, $zero, 0x3
/* 0220 */ sh     $t7, 0x17C($sp)
/* 0224 */ sb     $t8, 0x166($sp)
/* 0228 */ addiu  $t9, $zero, 0x4
/* 022C */ addiu  $t7, $zero, 0x4
/* 0230 */ addiu  $t8, $zero, 0x8
/* 0234 */ sb     $t7, 0x1AE($sp)
/* 0238 */ sh     $t9, 0x164($sp)
/* 023C */ sw     $t8, 0x168($sp)
/* 0240 */ sb     $t9, 0x196($sp)
/* 0244 */ addiu  $t7, $zero, 0x2
/* 0248 */ addiu  $t8, $zero, 0x5
/* 024C */ addiu  $t9, $zero, 0x2
/* 0250 */ sw     $t7, 0x1B0($sp)
/* 0254 */ addiu  $t7, $zero, 0x12
/* 0258 */ sh     $t8, 0x1AC($sp)
/* 025C */ sw     $t9, 0x198($sp)
/* 0260 */ sb     $t8, 0x1DE($sp)
/* 0264 */ sh     $t9, 0x1DC($sp)
/* 0268 */ sh     $t7, 0x1F4($sp)
/* 026C */ addiu  $t8, $zero, 0x4
/* 0270 */ addiu  $t9, $zero, 0x6
/* 0274 */ addiu  $t7, $zero, 0x1
/* 0278 */ sw     $t8, 0x1E0($sp)
/* 027C */ sb     $t9, 0x20E($sp)
/* 0280 */ sw     $t7, 0x388($sp)
/* 0284 */ addiu  $t8, $zero, 0x12
/* 0288 */ addiu  $t9, $zero, 0xC
/* 028C */ mflo   $t7
/* 0290 */ sb     $t8, 0x3A1($sp)
/* 0294 */ sb     $t9, 0x3A3($sp)
/* 0298 */ sb     $t7, 0x3A5($sp)
/* 029C */ lw     $t7, GOT_data($gp)
/* 02A0 */ lw     $t9, GOT_data($gp)
/* 02A4 */ lw     $t8, GOT_data($gp)
/* 02A8 */ lw     $t5, GOT_data($gp)
/* 02AC */ sh     $a1, 0x38C($sp)
/* 02B0 */ sw     $a0, 0x34C($sp)
/* 02B4 */ addiu  $a1, $zero, 0x3
/* 02B8 */ lh     $t9, %lo(data_19C+2)($t9)
/* 02BC */ lh     $t8, %lo(data_19C)($t8)
/* 02C0 */ lh     $t5, %lo(data_1A0)($t5)
/* 02C4 */ sw     $v1, 0x70($sp)
/* 02C8 */ sw     $v1, 0x118($sp)
/* 02CC */ sw     $v1, 0x178($sp)
/* 02D0 */ sll    $a0, $a1, 1
/* 02D4 */ addiu  $t7, $t7, %lo(data_19C)
/* 02D8 */ addu   $v1, $a0, $t7
/* 02DC */ sw     $v0, 0x58($sp)
/* 02E0 */ sw     $v0, 0xA0($sp)
/* 02E4 */ sw     $v0, 0xD0($sp)
/* 02E8 */ sw     $v0, 0x130($sp)
/* 02EC */ sw     $v0, 0x190($sp)
/* 02F0 */ sw     $v0, 0x1F0($sp)
/* 02F4 */ sw     $v0, 0x208($sp)
/* 02F8 */ lui    $t4, 0x100
/* 02FC */ addiu  $t6, $sp, 0x348
/* 0300 */ ori    $t4, $t4, 0x82
/* 0304 */ addu   $v0, $a0, $t6
/* 0308 */ sh     $t9, 0x390($sp)
/* 030C */ sh     $t8, 0x38E($sp)
/* 0310 */ sh     $t5, 0x392($sp)
/* 0314 */ sb     $zero, 0x5E($sp)
/* 0318 */ swc1   $f0, 0x4C($sp)
/* 031C */ swc1   $f0, 0x50($sp)
/* 0320 */ swc1   $f0, 0x54($sp)
/* 0324 */ sb     $zero, 0x76($sp)
/* 0328 */ swc1   $f0, 0x64($sp)
/* 032C */ swc1   $f0, 0x68($sp)
/* 0330 */ swc1   $f12, 0x6C($sp)
/* 0334 */ sb     $zero, 0x8E($sp)
/* 0338 */ sw     $t0, 0x88($sp)
/* 033C */ swc1   $f18, 0x7C($sp)
/* 0340 */ swc1   $f18, 0x84($sp)
/* 0344 */ sb     $zero, 0xA6($sp)
/* 0348 */ sb     $zero, 0xBE($sp)
/* 034C */ sw     $t0, 0xB8($sp)
/* 0350 */ swc1   $f12, 0xAC($sp)
/* 0354 */ swc1   $f0, 0xB0($sp)
/* 0358 */ swc1   $f12, 0xB4($sp)
/* 035C */ swc1   $f12, 0xC4($sp)
/* 0360 */ swc1   $f0, 0xC8($sp)
/* 0364 */ swc1   $f0, 0xCC($sp)
/* 0368 */ sw     $t0, 0xE8($sp)
/* 036C */ swc1   $f2, 0xDC($sp)
/* 0370 */ swc1   $f2, 0xE4($sp)
/* 0374 */ sh     $zero, 0x104($sp)
/* 0378 */ sw     $zero, 0x100($sp)
/* 037C */ swc1   $f0, 0xF4($sp)
/* 0380 */ swc1   $f0, 0xF8($sp)
/* 0384 */ swc1   $f0, 0xFC($sp)
/* 0388 */ swc1   $f12, 0x10C($sp)
/* 038C */ swc1   $f0, 0x114($sp)
/* 0390 */ swc1   $f0, 0x124($sp)
/* 0394 */ swc1   $f0, 0x128($sp)
/* 0398 */ sw     $t1, 0x148($sp)
/* 039C */ swc1   $f14, 0x13C($sp)
/* 03A0 */ swc1   $f2, 0x140($sp)
/* 03A4 */ swc1   $f14, 0x144($sp)
/* 03A8 */ sw     $t2, 0x160($sp)
/* 03AC */ swc1   $f16, 0x154($sp)
/* 03B0 */ swc1   $f2, 0x158($sp)
/* 03B4 */ swc1   $f16, 0x15C($sp)
/* 03B8 */ swc1   $f12, 0x16C($sp)
/* 03BC */ swc1   $f0, 0x170($sp)
/* 03C0 */ swc1   $f12, 0x174($sp)
/* 03C4 */ swc1   $f0, 0x184($sp)
/* 03C8 */ swc1   $f0, 0x188($sp)
/* 03CC */ sw     $t1, 0x1A8($sp)
/* 03D0 */ swc1   $f16, 0x19C($sp)
/* 03D4 */ swc1   $f2, 0x1A0($sp)
/* 03D8 */ swc1   $f16, 0x1A4($sp)
/* 03DC */ sw     $t2, 0x1C0($sp)
/* 03E0 */ swc1   $f14, 0x1B4($sp)
/* 03E4 */ swc1   $f2, 0x1B8($sp)
/* 03E8 */ swc1   $f14, 0x1BC($sp)
/* 03EC */ sw     $zero, 0x1D8($sp)
/* 03F0 */ swc1   $f2, 0x1CC($sp)
/* 03F4 */ swc1   $f0, 0x1D0($sp)
/* 03F8 */ swc1   $f0, 0x1D4($sp)
/* 03FC */ swc1   $f0, 0x1E4($sp)
/* 0400 */ swc1   $f0, 0x1E8($sp)
/* 0404 */ swc1   $f0, 0x1EC($sp)
/* 0408 */ swc1   $f2, 0x200($sp)
/* 040C */ sb     $zero, 0x3A0($sp)
/* 0410 */ swc1   $f0, 0x374($sp)
/* 0414 */ swc1   $f0, 0x378($sp)
/* 0418 */ swc1   $f0, 0x37C($sp)
/* 041C */ swc1   $f0, 0x368($sp)
/* 0420 */ swc1   $f0, 0x36C($sp)
/* 0424 */ swc1   $f0, 0x370($sp)
/* 0428 */ swc1   $f2, 0x380($sp)
/* 042C */ sw     $zero, 0x384($sp)
/* 0430 */ sb     $zero, 0x3A2($sp)
/* 0434 */ sw     $t4, 0x39C($sp)
/* 0438 */ swc1   $f8, 0x12C($sp)
/* 043C */ swc1   $f10, 0x18C($sp)
/* 0440 */ swc1   $f4, 0x1FC($sp)
/* 0444 */ swc1   $f6, 0x204($sp)
/* 0448 */ lh     $t5, 0x4($v1)
/* 044C */ lh     $t8, 0x0($v1)
/* 0450 */ lh     $t9, 0x2($v1)
/* 0454 */ lh     $t6, 0x6($v1)
/* 0458 */ sh     $t5, 0x4A($v0)
/* 045C */ sh     $t8, 0x46($v0)
/* 0460 */ sh     $t9, 0x48($v0)
/* 0464 */ sh     $t6, 0x4C($v0)
/* 0468 */ lw     $t4, 0x39C($sp)
/* 046C */ sw     $t3, 0x348($sp)
/* 0470 */ addiu  $t9, $zero, 0x10
/* 0474 */ or     $t4, $t4, $a3
/* 0478 */ andi   $t7, $t4, 0x1
/* 047C */ beqz   $t7, .L4F4
/* 0480 */ sw     $t4, 0x39C($sp)
/* 0484 */ lw     $t8, 0x34C($sp)
/* 0488 */ lwc1   $f8, 0x374($sp)
/* 048C */ lwc1   $f10, 0x374($sp)
/* 0490 */ beql   $t8, $zero, .L4CC
/* 0494 */ lwc1   $f4, 0xC($a2)
/* 0498 */ lwc1   $f10, 0x18($t8)
/* 049C */ lwc1   $f6, 0x378($sp)
/* 04A0 */ add.s  $f4, $f8, $f10
/* 04A4 */ swc1   $f4, 0x374($sp)
/* 04A8 */ lwc1   $f8, 0x1C($t8)
/* 04AC */ lwc1   $f4, 0x37C($sp)
/* 04B0 */ add.s  $f10, $f6, $f8
/* 04B4 */ swc1   $f10, 0x378($sp)
/* 04B8 */ lwc1   $f6, 0x20($t8)
/* 04BC */ add.s  $f8, $f4, $f6
/* 04C0 */ b      .L4F4
/* 04C4 */ swc1   $f8, 0x37C($sp)
/* 04C8 */ lwc1   $f4, 0xC($a2)
.L4CC:
/* 04CC */ lwc1   $f8, 0x378($sp)
/* 04D0 */ add.s  $f6, $f10, $f4
/* 04D4 */ swc1   $f6, 0x374($sp)
/* 04D8 */ lwc1   $f10, 0x10($a2)
/* 04DC */ lwc1   $f6, 0x37C($sp)
/* 04E0 */ add.s  $f4, $f8, $f10
/* 04E4 */ swc1   $f4, 0x378($sp)
/* 04E8 */ lwc1   $f8, 0x14($a2)
/* 04EC */ add.s  $f10, $f6, $f8
/* 04F0 */ swc1   $f10, 0x37C($sp)
.L4F4:
/* 04F4 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 04F8 */ lw     $t5, GOT_data($gp)
/* 04FC */ addiu  $t6, $zero, 0x45
/* 0500 */ lw     $t7, 0x0($t7)
/* 0504 */ addiu  $t5, $t5, %lo(data_B4)
/* 0508 */ sw     $t5, 0x14($sp)
/* 050C */ sw     $t6, 0x18($sp)
/* 0510 */ sw     $t9, 0x10($sp)
/* 0514 */ sw     $zero, 0x1C($sp)
/* 0518 */ lw     $t8, 0x0($t7)
/* 051C */ lw     $a3, GOT_data($gp)
/* 0520 */ addiu  $a0, $sp, 0x348
/* 0524 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 0528 */ or     $a1, $zero, $zero
/* 052C */ addiu  $a2, $zero, 0x12
/* 0530 */ jalr   $t9
/* 0534 */ addiu  $a3, $a3, %lo(data_0)
/* 0538 */ lw     $gp, 0x28($sp)
/* 053C */ lw     $ra, 0x2C($sp)
/* 0540 */ addiu  $sp, $sp, 0x3A8
/* 0544 */ jr     $ra
/* 0548 */ nop
/* 054C */ nop

dll_rodata
ro_0:
    .word 0x3F7AE148  # 0.98f
ro_4:
    .word 0x3F828F5C  # 1.02f
ro_8:
    .word 0x3CF5C28F  # 0.03f
    .word 0x00000000

dll_data
data_0:
    .word 0x03E80000
    .word 0x00000000
    .word 0x000002C3
    .word 0x0000FD3D
    .word 0x000F0000
    .word 0x00000000
    .word 0xFC18001F
    .word 0x0000FD3D
    .word 0x0000FD3D
    .word 0x002F0000
    .word 0xFC180000
    .word 0x0000003F
    .word 0x0000FD3D
    .word 0x000002C3
    .word 0x004F0000
    .word 0x00000000
    .word 0x03E8005F
    .word 0x000002C3
    .word 0x000002C3
    .word 0x006F0000
    .word 0x03E80000
    .word 0x0000007F
    .word 0x000003E8
    .word 0x07D00000
    .word 0x0000001F
    .word 0x02C307D0
    .word 0xFD3D000F
    .word 0x001F0000
    .word 0x07D0FC18
    .word 0x001F001F
    .word 0xFD3D07D0
    .word 0xFD3D002F
    .word 0x001FFC18
    .word 0x07D00000
    .word 0x003F001F
    .word 0xFD3D07D0
    .word 0x02C3004F
    .word 0x001F0000
    .word 0x07D003E8
    .word 0x005F001F
    .word 0x02C307D0
    .word 0x02C3006F
    .word 0x001F03E8
    .word 0x07D00000
    .word 0x007F001F
data_B4:
    .word 0x00000001
    .word 0x000A0000
    .word 0x000A0009
    .word 0x00010002
    .word 0x000B0001
    .word 0x000B000A
    .word 0x00020003
    .word 0x000C0002
    .word 0x000C000B
    .word 0x00030004
    .word 0x000D0003
    .word 0x000D000C
    .word 0x00040005
    .word 0x000E0004
    .word 0x000E000D
    .word 0x00050006
    .word 0x000F0005
    .word 0x000F000E
    .word 0x00060007
    .word 0x00100006
    .word 0x0010000F
    .word 0x00070008
    .word 0x00110007
    .word 0x00110010
data_114:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
data_128:
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110000
    .word 0x00120013
    .word 0x00140015
    .word 0x00160017
    .word 0x00180019
    .word 0x001A0000
data_150:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100011
    .word 0x00000002
    .word 0x00040006
    .word 0x0008000A
    .word 0x000C000E
    .word 0x00100000
data_188:
    .word 0x0009000B
    .word 0x000D000F
    .word 0x00110000
data_194:
    .word 0x000A000C
    .word 0x000E0010
data_19C:
    .word 0x0000002D
data_1A0:
    .word 0x00000012
    .word 0x00120000
    .word 0x001E0000
    .word 0x00000000
