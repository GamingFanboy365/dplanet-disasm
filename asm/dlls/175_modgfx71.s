# DLL 175 (id 0x1047): modgfx71 (effect script for modgfx (DLL 14))
# text 0x4D0, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx71_ctor
dll_dtor   modgfx71_dtor
dll_export modgfx71_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx71_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx71_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx71_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# upright ring of lightning lines that slides 900 units forward and back (600 ticks)
# export 0
glabel modgfx71_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a0, 0x3A8($sp)
/* 0034 */ sw     $a1, 0x3AC($sp)
/* 0038 */ sw     $a2, 0x3B0($sp)
/* 003C */ sw     $a3, 0x3B4($sp)
/* 0040 */ addiu  $t4, $sp, 0x48
/* 0044 */ lw     $t6, 0x3A8($sp)
/* 0048 */ or     $v0, $t4, $zero
/* 004C */ addiu  $a0, $zero, 0x15
/* 0050 */ lh     $t7, 0x0($t6)
/* 0054 */ addiu  $a1, $zero, 0x2
/* 0058 */ addiu  $t0, $zero, 0x7
/* 005C */ beqz   $t7, .LA8
/* 0060 */ addiu  $t2, $zero, 0x4
/* 0064 */ lw     $v1, GOT_data($gp)
/* 0068 */ mtc1   $zero, $f0
/* 006C */ addiu  $t8, $zero, 0x15
/* 0070 */ addiu  $t9, $zero, 0x80
/* 0074 */ addiu  $v1, $v1, %lo(data_1B0)
/* 0078 */ sb     $zero, 0x5E($sp)
/* 007C */ sh     $t8, 0x5C($sp)
/* 0080 */ sw     $v1, 0x58($sp)
/* 0084 */ sw     $t9, 0x48($sp)
/* 0088 */ swc1   $f0, 0x4C($sp)
/* 008C */ swc1   $f0, 0x50($sp)
/* 0090 */ lh     $t5, 0x0($t6)
/* 0094 */ addiu  $v0, $sp, 0x60
/* 0098 */ mtc1   $t5, $f4
/* 009C */ nop
/* 00A0 */ cvt.s.w $f6, $f4
/* 00A4 */ swc1   $f6, 0x54($sp)
.LA8:
/* 00A8 */ lw     $at, GOT_ro($gp)
/* 00AC */ mtc1   $zero, $f0
/* 00B0 */ lw     $v1, GOT_data($gp)
/* 00B4 */ lwc1   $f2, %lo(ro_0)($at)
/* 00B8 */ lui    $at, 0x3F00
/* 00BC */ mtc1   $at, $f12
/* 00C0 */ lw     $t3, GOT_data($gp)
/* 00C4 */ lw     $t7, GOT_data($gp)
/* 00C8 */ lw     $at, GOT_ro($gp)
/* 00CC */ addiu  $v1, $v1, %lo(data_1B0)
/* 00D0 */ addiu  $t3, $t3, %lo(data_174)
/* 00D4 */ addiu  $t7, $t7, %lo(data_164)
/* 00D8 */ sb     $zero, 0x16($v0)
/* 00DC */ sh     $a0, 0x14($v0)
/* 00E0 */ sw     $v1, 0x10($v0)
/* 00E4 */ sw     $t2, 0x0($v0)
/* 00E8 */ sb     $zero, 0x2E($v0)
/* 00EC */ sh     $t0, 0x2C($v0)
/* 00F0 */ sw     $t7, 0x28($v0)
/* 00F4 */ sw     $a1, 0x18($v0)
/* 00F8 */ sb     $zero, 0x46($v0)
/* 00FC */ sh     $t0, 0x44($v0)
/* 0100 */ sw     $t3, 0x40($v0)
/* 0104 */ sw     $a1, 0x30($v0)
/* 0108 */ swc1   $f0, 0x4($v0)
/* 010C */ swc1   $f0, 0x8($v0)
/* 0110 */ swc1   $f0, 0xC($v0)
/* 0114 */ swc1   $f2, 0x1C($v0)
/* 0118 */ swc1   $f2, 0x20($v0)
/* 011C */ swc1   $f12, 0x24($v0)
/* 0120 */ lwc1   $f14, %lo(ro_4)($at)
/* 0124 */ lui    $at, 0x4343
/* 0128 */ mtc1   $at, $f8
/* 012C */ lui    $at, 0x4000
/* 0130 */ swc1   $f2, 0x4C($v0)
/* 0134 */ swc1   $f2, 0x50($v0)
/* 0138 */ mtc1   $at, $f2
/* 013C */ lui    $at, 0xC000
/* 0140 */ swc1   $f14, 0x34($v0)
/* 0144 */ swc1   $f14, 0x38($v0)
/* 0148 */ mtc1   $at, $f14
/* 014C */ lui    $at, 0x4320
/* 0150 */ mtc1   $at, $f10
/* 0154 */ lui    $at, 0x437F
/* 0158 */ swc1   $f12, 0x3C($v0)
/* 015C */ swc1   $f12, 0x54($v0)
/* 0160 */ mtc1   $at, $f12
/* 0164 */ lui    $at, 0x4439
/* 0168 */ mtc1   $at, $f16
/* 016C */ sw     $a1, 0x48($v0)
/* 0170 */ sb     $a1, 0xBE($v0)
/* 0174 */ sb     $a1, 0xD6($v0)
/* 0178 */ sb     $a1, 0xEE($v0)
/* 017C */ lui    $at, 0x42AA
/* 0180 */ mtc1   $at, $f18
/* 0184 */ addiu  $a1, $zero, 0x3
/* 0188 */ addiu  $t1, $zero, 0x1
/* 018C */ lui    $at, 0xC439
/* 0190 */ mtc1   $at, $f4
/* 0194 */ lw     $t8, GOT_data($gp)
/* 0198 */ addiu  $a2, $zero, 0x4000
/* 019C */ lui    $a3, 0x40
/* 01A0 */ sb     $a1, 0x106($v0)
/* 01A4 */ sb     $a1, 0x11E($v0)
/* 01A8 */ sb     $a1, 0x136($v0)
/* 01AC */ lui    $at, 0xC320
/* 01B0 */ mtc1   $at, $f6
/* 01B4 */ sb     $t1, 0x76($v0)
/* 01B8 */ sb     $t1, 0x8E($v0)
/* 01BC */ sb     $t1, 0xA6($v0)
/* 01C0 */ addiu  $a1, $zero, 0x4
/* 01C4 */ addiu  $t1, $zero, 0x8
/* 01C8 */ addiu  $t8, $t8, %lo(data_184)
/* 01CC */ sb     $zero, 0x5E($v0)
/* 01D0 */ sh     $t0, 0x5C($v0)
/* 01D4 */ sw     $t8, 0x58($v0)
/* 01D8 */ sh     $t0, 0x74($v0)
/* 01DC */ sw     $t3, 0x70($v0)
/* 01E0 */ sw     $t2, 0x60($v0)
/* 01E4 */ sh     $a0, 0x8C($v0)
/* 01E8 */ sw     $v1, 0x88($v0)
/* 01EC */ sw     $a2, 0x78($v0)
/* 01F0 */ sh     $zero, 0xA4($v0)
/* 01F4 */ sw     $zero, 0xA0($v0)
/* 01F8 */ sw     $a3, 0x90($v0)
/* 01FC */ sh     $a0, 0xBC($v0)
/* 0200 */ sw     $v1, 0xB8($v0)
/* 0204 */ sw     $a2, 0xA8($v0)
/* 0208 */ sh     $zero, 0xD4($v0)
/* 020C */ sw     $zero, 0xD0($v0)
/* 0210 */ sw     $a3, 0xC0($v0)
/* 0214 */ sh     $a0, 0xEC($v0)
/* 0218 */ sw     $v1, 0xE8($v0)
/* 021C */ sw     $t1, 0xD8($v0)
/* 0220 */ sh     $a0, 0x104($v0)
/* 0224 */ sw     $v1, 0x100($v0)
/* 0228 */ sw     $a2, 0xF0($v0)
/* 022C */ sh     $zero, 0x11C($v0)
/* 0230 */ sw     $zero, 0x118($v0)
/* 0234 */ sw     $a3, 0x108($v0)
/* 0238 */ sh     $a0, 0x134($v0)
/* 023C */ sw     $v1, 0x130($v0)
/* 0240 */ sw     $t1, 0x120($v0)
/* 0244 */ sb     $a1, 0x14E($v0)
/* 0248 */ sh     $a0, 0x14C($v0)
/* 024C */ sw     $v1, 0x148($v0)
/* 0250 */ sw     $a2, 0x138($v0)
/* 0254 */ sb     $a1, 0x166($v0)
/* 0258 */ sh     $t0, 0x164($v0)
/* 025C */ sw     $t3, 0x160($v0)
/* 0260 */ sw     $t2, 0x150($v0)
/* 0264 */ sb     $a1, 0x17E($v0)
/* 0268 */ sh     $zero, 0x17C($v0)
/* 026C */ sw     $zero, 0x178($v0)
/* 0270 */ sw     $a3, 0x168($v0)
/* 0274 */ swc1   $f0, 0x68($v0)
/* 0278 */ swc1   $f0, 0x6C($v0)
/* 027C */ swc1   $f0, 0x84($v0)
/* 0280 */ swc1   $f0, 0x94($v0)
/* 0284 */ swc1   $f0, 0x98($v0)
/* 0288 */ swc1   $f0, 0xB4($v0)
/* 028C */ swc1   $f0, 0xC4($v0)
/* 0290 */ swc1   $f0, 0xC8($v0)
/* 0294 */ swc1   $f0, 0xFC($v0)
/* 0298 */ swc1   $f0, 0x10C($v0)
/* 029C */ swc1   $f0, 0x110($v0)
/* 02A0 */ swc1   $f0, 0x144($v0)
/* 02A4 */ swc1   $f0, 0x154($v0)
/* 02A8 */ swc1   $f0, 0x158($v0)
/* 02AC */ swc1   $f0, 0x15C($v0)
/* 02B0 */ swc1   $f0, 0x16C($v0)
/* 02B4 */ swc1   $f0, 0x170($v0)
/* 02B8 */ swc1   $f8, 0x64($v0)
/* 02BC */ swc1   $f2, 0x7C($v0)
/* 02C0 */ swc1   $f2, 0xAC($v0)
/* 02C4 */ swc1   $f2, 0xF4($v0)
/* 02C8 */ swc1   $f2, 0xF8($v0)
/* 02CC */ swc1   $f2, 0x13C($v0)
/* 02D0 */ swc1   $f2, 0x140($v0)
/* 02D4 */ swc1   $f14, 0x80($v0)
/* 02D8 */ swc1   $f14, 0xB0($v0)
/* 02DC */ swc1   $f10, 0x9C($v0)
/* 02E0 */ swc1   $f12, 0xDC($v0)
/* 02E4 */ swc1   $f12, 0xE0($v0)
/* 02E8 */ swc1   $f12, 0x124($v0)
/* 02EC */ swc1   $f12, 0x128($v0)
/* 02F0 */ swc1   $f12, 0x12C($v0)
/* 02F4 */ swc1   $f16, 0xCC($v0)
/* 02F8 */ swc1   $f18, 0xE4($v0)
/* 02FC */ swc1   $f4, 0x114($v0)
/* 0300 */ swc1   $f6, 0x174($v0)
/* 0304 */ lw     $t6, 0x3AC($sp)
/* 0308 */ lw     $at, GOT_ro($gp)
/* 030C */ addiu  $v0, $v0, 0x180
/* 0310 */ sh     $t6, 0x38C($sp)
/* 0314 */ lwc1   $f8, %lo(ro_8)($at)
/* 0318 */ addiu  $at, $zero, 0x18
/* 031C */ subu   $t6, $v0, $t4
/* 0320 */ div    $zero, $t6, $at
/* 0324 */ lw     $t9, 0x3A8($sp)
/* 0328 */ addiu  $t5, $zero, 0x2
/* 032C */ sw     $t5, 0x388($sp)
/* 0330 */ sw     $t9, 0x34C($sp)
/* 0334 */ addiu  $t7, $zero, 0x7
/* 0338 */ addiu  $t8, $zero, 0xE
/* 033C */ addiu  $t9, $zero, 0x1E
/* 0340 */ mflo   $t5
/* 0344 */ sw     $t7, 0x384($sp)
/* 0348 */ sb     $t8, 0x3A1($sp)
/* 034C */ sb     $t9, 0x3A3($sp)
/* 0350 */ sb     $t5, 0x3A5($sp)
/* 0354 */ lw     $t5, GOT_data($gp)
/* 0358 */ lw     $t9, GOT_data($gp)
/* 035C */ lw     $t8, GOT_data($gp)
/* 0360 */ lw     $t7, GOT_data($gp)
/* 0364 */ addiu  $a1, $zero, 0x3
/* 0368 */ lh     $t9, %lo(data_1FC)($t9)
/* 036C */ lh     $t8, %lo(data_1F8+2)($t8)
/* 0370 */ lh     $t7, %lo(data_1F8)($t7)
/* 0374 */ sll    $a0, $a1, 1
/* 0378 */ addiu  $t5, $t5, %lo(data_1F8)
/* 037C */ addu   $v1, $a0, $t5
/* 0380 */ addiu  $t6, $sp, 0x348
/* 0384 */ addu   $v0, $a0, $t6
/* 0388 */ sh     $t9, 0x392($sp)
/* 038C */ sh     $t8, 0x390($sp)
/* 0390 */ sh     $t7, 0x38E($sp)
/* 0394 */ sb     $zero, 0x3A0($sp)
/* 0398 */ sb     $zero, 0x3A2($sp)
/* 039C */ swc1   $f0, 0x374($sp)
/* 03A0 */ swc1   $f0, 0x378($sp)
/* 03A4 */ swc1   $f0, 0x37C($sp)
/* 03A8 */ swc1   $f0, 0x368($sp)
/* 03AC */ swc1   $f0, 0x36C($sp)
/* 03B0 */ swc1   $f0, 0x370($sp)
/* 03B4 */ swc1   $f8, 0x380($sp)
/* 03B8 */ lh     $t7, 0x0($v1)
/* 03BC */ lh     $t8, 0x2($v1)
/* 03C0 */ lh     $t9, 0x4($v1)
/* 03C4 */ lh     $t6, 0x6($v1)
/* 03C8 */ sh     $t7, 0x46($v0)
/* 03CC */ sh     $t8, 0x48($v0)
/* 03D0 */ sh     $t9, 0x4A($v0)
/* 03D4 */ sh     $t6, 0x4C($v0)
/* 03D8 */ lw     $v0, 0x3B4($sp)
/* 03DC */ lui    $at, 0xC01
/* 03E0 */ ori    $at, $at, 0x4C0
/* 03E4 */ or     $t5, $v0, $at
/* 03E8 */ andi   $t7, $t5, 0x1
/* 03EC */ sw     $t4, 0x348($sp)
/* 03F0 */ beqz   $t7, .L46C
/* 03F4 */ sw     $t5, 0x39C($sp)
/* 03F8 */ lw     $t8, 0x34C($sp)
/* 03FC */ lwc1   $f10, 0x374($sp)
/* 0400 */ lw     $t9, 0x3B0($sp)
/* 0404 */ beql   $t8, $zero, .L440
/* 0408 */ lwc1   $f4, 0x374($sp)
/* 040C */ lwc1   $f16, 0x18($t8)
/* 0410 */ lwc1   $f4, 0x378($sp)
/* 0414 */ add.s  $f18, $f10, $f16
/* 0418 */ lwc1   $f10, 0x37C($sp)
/* 041C */ swc1   $f18, 0x374($sp)
/* 0420 */ lwc1   $f6, 0x1C($t8)
/* 0424 */ add.s  $f8, $f4, $f6
/* 0428 */ swc1   $f8, 0x378($sp)
/* 042C */ lwc1   $f16, 0x20($t8)
/* 0430 */ add.s  $f18, $f10, $f16
/* 0434 */ b      .L46C
/* 0438 */ swc1   $f18, 0x37C($sp)
/* 043C */ lwc1   $f4, 0x374($sp)
.L440:
/* 0440 */ lwc1   $f6, 0xC($t9)
/* 0444 */ lwc1   $f10, 0x378($sp)
/* 0448 */ add.s  $f8, $f4, $f6
/* 044C */ lwc1   $f4, 0x37C($sp)
/* 0450 */ swc1   $f8, 0x374($sp)
/* 0454 */ lwc1   $f16, 0x10($t9)
/* 0458 */ add.s  $f18, $f10, $f16
/* 045C */ swc1   $f18, 0x378($sp)
/* 0460 */ lwc1   $f6, 0x14($t9)
/* 0464 */ add.s  $f8, $f4, $f6
/* 0468 */ swc1   $f8, 0x37C($sp)
.L46C:
/* 046C */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0470 */ lw     $t5, GOT_data($gp)
/* 0474 */ addiu  $t6, $zero, 0x18
/* 0478 */ lw     $t8, 0x0($t8)
/* 047C */ addiu  $t7, $zero, 0x46C
/* 0480 */ addiu  $t5, $t5, %lo(data_D4)
/* 0484 */ sw     $t5, 0x14($sp)
/* 0488 */ sw     $t7, 0x18($sp)
/* 048C */ sw     $t6, 0x10($sp)
/* 0490 */ sw     $zero, 0x1C($sp)
/* 0494 */ lw     $t9, 0x0($t8)
/* 0498 */ lw     $a3, GOT_data($gp)
/* 049C */ addiu  $a0, $sp, 0x348
/* 04A0 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 04A4 */ or     $a1, $zero, $zero
/* 04A8 */ addiu  $a2, $zero, 0x15
/* 04AC */ jalr   $t9
/* 04B0 */ addiu  $a3, $a3, %lo(data_0)
/* 04B4 */ lw     $gp, 0x28($sp)
/* 04B8 */ lw     $ra, 0x2C($sp)
/* 04BC */ addiu  $sp, $sp, 0x3A8
/* 04C0 */ jr     $ra
/* 04C4 */ nop
/* 04C8 */ nop
/* 04CC */ nop

dll_rodata
ro_0:
    .word 0x3F4CCCCD  # 0.8f
ro_4:
    .word 0x3F99999A  # 1.2f
ro_8:
    .word 0x400CCCCD  # 2.2f
    .word 0x00000000

dll_data
data_0:
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000362
    .word 0x01F40000
    .word 0x00160000
    .word 0x0362FE0C
    .word 0x0000002C
    .word 0x00000000
    .word 0xFC180000
    .word 0x003F0000
    .word 0xFC9EFE0C
    .word 0x0000002C
    .word 0x0000FC9E
    .word 0x01F40000
    .word 0x00160000
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000000
    .word 0x03E80BB8
    .word 0x0000000F
    .word 0x036201F4
    .word 0x0BB80016
    .word 0x000F0362
    .word 0xFE0C0BB8
    .word 0x002C000F
    .word 0x0000FC18
    .word 0x0BB8003F
    .word 0x000FFC9E
    .word 0xFE0C0BB8
    .word 0x002C000F
    .word 0xFC9E01F4
    .word 0x0BB80016
    .word 0x000F0000
    .word 0x03E80BB8
    .word 0x0000000F
    .word 0x000003E8
    .word 0x17700000
    .word 0x001F0362
    .word 0x01F41770
    .word 0x0016001F
    .word 0x0362FE0C
    .word 0x1770002C
    .word 0x001F0000
    .word 0xFC181770
    .word 0x003F001F
    .word 0xFC9EFE0C
    .word 0x1770002C
    .word 0x001FFC9E
    .word 0x01F41770
    .word 0x0016001F
    .word 0x000003E8
    .word 0x17700000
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
    .word 0x00000032
data_1FC:
    .word 0x00FA00FA
    .word 0x00320000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
