# DLL 178 (id 0x104A): modgfx74 (effect script for modgfx (DLL 14))
# text 0x420, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx74_ctor
dll_dtor   modgfx74_dtor
dll_export modgfx74_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx74_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx74_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx74_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# short breath of flame streaks pointing forward, 76 ticks (Tricky, Kyte)
# export 0
glabel modgfx74_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x4100
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lui    $at, 0xC080
/* 0038 */ mtc1   $at, $f14
/* 003C */ lw     $at, GOT_ro($gp)
/* 0040 */ lw     $v0, GOT_data($gp)
/* 0044 */ lw     $v1, GOT_data($gp)
/* 0048 */ lw     $t0, GOT_data($gp)
/* 004C */ addiu  $sp, $sp, -0x3A8
/* 0050 */ lwc1   $f16, %lo(ro_0)($at)
/* 0054 */ lui    $at, 0x437F
/* 0058 */ mtc1   $at, $f18
/* 005C */ mtc1   $zero, $f0
/* 0060 */ sw     $ra, 0x2C($sp)
/* 0064 */ sw     $gp, 0x28($sp)
/* 0068 */ addiu  $t1, $sp, 0x48
/* 006C */ addiu  $v0, $v0, %lo(data_1B0)
/* 0070 */ addiu  $v1, $v1, %lo(data_174)
/* 0074 */ addiu  $t0, $t0, %lo(data_184)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ addiu  $t4, $zero, 0x8
/* 0080 */ sw     $t4, 0x78($sp)
/* 0084 */ addiu  $t5, $zero, 0x1
/* 0088 */ sb     $t5, 0xA6($sp)
/* 008C */ addiu  $t4, $zero, 0x7
/* 0090 */ lwc1   $f4, %lo(ro_4)($at)
/* 0094 */ sh     $t4, 0xD4($sp)
/* 0098 */ addiu  $t5, $zero, 0x4
/* 009C */ lui    $at, 0x4080
/* 00A0 */ sw     $t5, 0xC0($sp)
/* 00A4 */ addiu  $t4, $zero, 0x2
/* 00A8 */ sb     $t4, 0x11E($sp)
/* 00AC */ addiu  $t5, $zero, 0x7
/* 00B0 */ mtc1   $at, $f6
/* 00B4 */ mtc1   $at, $f8
/* 00B8 */ sh     $t5, 0x11C($sp)
/* 00BC */ addiu  $t4, $zero, 0x4
/* 00C0 */ lui    $at, 0x4120
/* 00C4 */ sw     $t4, 0x138($sp)
/* 00C8 */ addiu  $t5, $zero, 0x3
/* 00CC */ mtc1   $at, $f10
/* 00D0 */ sb     $t5, 0x166($sp)
/* 00D4 */ subu   $t4, $t1, $t1
/* 00D8 */ addiu  $t5, $t4, 0x120
/* 00DC */ addiu  $at, $zero, 0x18
/* 00E0 */ div    $zero, $t5, $at
/* 00E4 */ lw     $t3, GOT_data($gp)
/* 00E8 */ addiu  $t7, $zero, 0x4
/* 00EC */ sw     $t7, 0x48($sp)
/* 00F0 */ addiu  $t3, $t3, %lo(data_164)
/* 00F4 */ addiu  $t8, $zero, 0x15
/* 00F8 */ addiu  $t9, $zero, 0x2
/* 00FC */ sw     $t3, 0x88($sp)
/* 0100 */ sh     $t8, 0x74($sp)
/* 0104 */ sw     $t9, 0x60($sp)
/* 0108 */ addiu  $t7, $zero, 0x2
/* 010C */ addiu  $t3, $zero, 0x1
/* 0110 */ sw     $t7, 0x90($sp)
/* 0114 */ addiu  $t8, $zero, 0x1
/* 0118 */ addiu  $t9, $zero, 0x7
/* 011C */ sb     $t3, 0xD6($sp)
/* 0120 */ sb     $t8, 0xBE($sp)
/* 0124 */ sh     $t9, 0xBC($sp)
/* 0128 */ addiu  $t7, $zero, 0x15
/* 012C */ addiu  $t3, $zero, 0x2
/* 0130 */ addiu  $t6, $zero, 0x15
/* 0134 */ sh     $t7, 0xEC($sp)
/* 0138 */ addiu  $t8, $zero, 0x4000
/* 013C */ addiu  $t9, $zero, 0x2
/* 0140 */ sw     $t3, 0xF0($sp)
/* 0144 */ sh     $t6, 0x5C($sp)
/* 0148 */ addiu  $t2, $zero, 0x7
/* 014C */ sw     $t8, 0xD8($sp)
/* 0150 */ sb     $t9, 0x106($sp)
/* 0154 */ addiu  $t7, $zero, 0x2
/* 0158 */ addiu  $t3, $zero, 0x7
/* 015C */ sh     $t2, 0x8C($sp)
/* 0160 */ addiu  $t6, $zero, 0x7
/* 0164 */ sb     $t7, 0x136($sp)
/* 0168 */ addiu  $t8, $zero, 0x15
/* 016C */ addiu  $t9, $zero, 0x4000
/* 0170 */ sh     $t3, 0x14C($sp)
/* 0174 */ sh     $t6, 0xA4($sp)
/* 0178 */ addiu  $t2, $zero, 0x2
/* 017C */ sh     $t8, 0x134($sp)
/* 0180 */ sw     $t9, 0x120($sp)
/* 0184 */ addiu  $t7, $zero, 0x4000
/* 0188 */ addiu  $t3, $zero, 0x1E
/* 018C */ sw     $t2, 0xA8($sp)
/* 0190 */ addiu  $t6, $zero, 0x1
/* 0194 */ sw     $t7, 0x150($sp)
/* 0198 */ addiu  $t8, $zero, 0x2
/* 019C */ addiu  $t9, $zero, 0x7
/* 01A0 */ sb     $t3, 0x3A3($sp)
/* 01A4 */ lw     $t3, GOT_data($gp)
/* 01A8 */ lw     $t7, GOT_data($gp)
/* 01AC */ sb     $t6, 0xEE($sp)
/* 01B0 */ addiu  $t2, $zero, 0x7
/* 01B4 */ sw     $t8, 0x388($sp)
/* 01B8 */ sw     $t9, 0x384($sp)
/* 01BC */ lw     $t9, GOT_data($gp)
/* 01C0 */ lw     $t8, GOT_data($gp)
/* 01C4 */ sh     $t2, 0x104($sp)
/* 01C8 */ addiu  $t6, $zero, 0x2
/* 01CC */ sh     $a1, 0x38C($sp)
/* 01D0 */ sw     $t6, 0x108($sp)
/* 01D4 */ addiu  $t2, $zero, 0x3
/* 01D8 */ sw     $a0, 0x34C($sp)
/* 01DC */ addiu  $a1, $zero, 0x3
/* 01E0 */ lh     $t7, %lo(data_1F8)($t7)
/* 01E4 */ sw     $v1, 0xA0($sp)
/* 01E8 */ sw     $v1, 0xD0($sp)
/* 01EC */ sw     $v1, 0x100($sp)
/* 01F0 */ sb     $t2, 0x14E($sp)
/* 01F4 */ sw     $v1, 0x148($sp)
/* 01F8 */ addiu  $t6, $zero, 0x15
/* 01FC */ sll    $a0, $a1, 1
/* 0200 */ addiu  $t3, $t3, %lo(data_1F8)
/* 0204 */ lh     $t9, %lo(data_1FC)($t9)
/* 0208 */ lh     $t8, %lo(data_1F8+2)($t8)
/* 020C */ sh     $t6, 0x164($sp)
/* 0210 */ addiu  $t2, $zero, 0xE
/* 0214 */ addu   $v1, $a0, $t3
/* 0218 */ sb     $t2, 0x3A1($sp)
/* 021C */ mflo   $t6
/* 0220 */ sw     $v0, 0x58($sp)
/* 0224 */ sw     $v0, 0x70($sp)
/* 0228 */ sw     $v0, 0xE8($sp)
/* 022C */ sw     $v0, 0x130($sp)
/* 0230 */ sw     $v0, 0x160($sp)
/* 0234 */ sb     $t6, 0x3A5($sp)
/* 0238 */ addiu  $t2, $sp, 0x348
/* 023C */ sh     $t7, 0x38E($sp)
/* 0240 */ sb     $zero, 0x5E($sp)
/* 0244 */ swc1   $f0, 0x4C($sp)
/* 0248 */ swc1   $f0, 0x50($sp)
/* 024C */ swc1   $f0, 0x54($sp)
/* 0250 */ sb     $zero, 0x76($sp)
/* 0254 */ swc1   $f16, 0x64($sp)
/* 0258 */ swc1   $f16, 0x68($sp)
/* 025C */ sb     $zero, 0x8E($sp)
/* 0260 */ swc1   $f18, 0x7C($sp)
/* 0264 */ swc1   $f0, 0x80($sp)
/* 0268 */ swc1   $f0, 0x84($sp)
/* 026C */ swc1   $f12, 0x9C($sp)
/* 0270 */ sw     $t0, 0xB8($sp)
/* 0274 */ swc1   $f12, 0xAC($sp)
/* 0278 */ swc1   $f12, 0xB0($sp)
/* 027C */ swc1   $f18, 0xC4($sp)
/* 0280 */ swc1   $f0, 0xC8($sp)
/* 0284 */ swc1   $f0, 0xCC($sp)
/* 0288 */ swc1   $f2, 0xDC($sp)
/* 028C */ swc1   $f14, 0xE0($sp)
/* 0290 */ swc1   $f0, 0xE4($sp)
/* 0294 */ swc1   $f2, 0xF4($sp)
/* 0298 */ swc1   $f2, 0xF8($sp)
/* 029C */ swc1   $f2, 0xFC($sp)
/* 02A0 */ sw     $t0, 0x118($sp)
/* 02A4 */ swc1   $f2, 0x10C($sp)
/* 02A8 */ swc1   $f2, 0x110($sp)
/* 02AC */ swc1   $f2, 0x114($sp)
/* 02B0 */ swc1   $f2, 0x124($sp)
/* 02B4 */ swc1   $f14, 0x128($sp)
/* 02B8 */ swc1   $f0, 0x12C($sp)
/* 02BC */ swc1   $f0, 0x13C($sp)
/* 02C0 */ swc1   $f0, 0x140($sp)
/* 02C4 */ swc1   $f0, 0x144($sp)
/* 02C8 */ swc1   $f2, 0x154($sp)
/* 02CC */ swc1   $f14, 0x158($sp)
/* 02D0 */ swc1   $f0, 0x15C($sp)
/* 02D4 */ sb     $zero, 0x3A0($sp)
/* 02D8 */ swc1   $f0, 0x374($sp)
/* 02DC */ swc1   $f0, 0x378($sp)
/* 02E0 */ swc1   $f0, 0x37C($sp)
/* 02E4 */ swc1   $f0, 0x368($sp)
/* 02E8 */ swc1   $f0, 0x36C($sp)
/* 02EC */ swc1   $f0, 0x370($sp)
/* 02F0 */ swc1   $f2, 0x380($sp)
/* 02F4 */ sb     $zero, 0x3A2($sp)
/* 02F8 */ addu   $v0, $a0, $t2
/* 02FC */ swc1   $f4, 0x6C($sp)
/* 0300 */ swc1   $f6, 0x94($sp)
/* 0304 */ swc1   $f8, 0x98($sp)
/* 0308 */ swc1   $f10, 0xB4($sp)
/* 030C */ sh     $t9, 0x392($sp)
/* 0310 */ sh     $t8, 0x390($sp)
/* 0314 */ lh     $t7, 0x6($v1)
/* 0318 */ lh     $t6, 0x4($v1)
/* 031C */ lh     $t4, 0x0($v1)
/* 0320 */ lh     $t5, 0x2($v1)
/* 0324 */ lui    $at, 0xC01
/* 0328 */ ori    $at, $at, 0x480
/* 032C */ sh     $t7, 0x4C($v0)
/* 0330 */ sh     $t6, 0x4A($v0)
/* 0334 */ sh     $t4, 0x46($v0)
/* 0338 */ sh     $t5, 0x48($v0)
/* 033C */ or     $v0, $a3, $at
/* 0340 */ andi   $t8, $v0, 0x1
/* 0344 */ sw     $t1, 0x348($sp)
/* 0348 */ beqz   $t8, .L3C0
/* 034C */ sw     $v0, 0x39C($sp)
/* 0350 */ lw     $t9, 0x34C($sp)
/* 0354 */ lwc1   $f4, 0x374($sp)
/* 0358 */ lwc1   $f6, 0x374($sp)
/* 035C */ beql   $t9, $zero, .L398
/* 0360 */ lwc1   $f8, 0xC($a2)
/* 0364 */ lwc1   $f6, 0x18($t9)
/* 0368 */ lwc1   $f10, 0x378($sp)
/* 036C */ add.s  $f8, $f4, $f6
/* 0370 */ swc1   $f8, 0x374($sp)
/* 0374 */ lwc1   $f4, 0x1C($t9)
/* 0378 */ lwc1   $f8, 0x37C($sp)
/* 037C */ add.s  $f6, $f10, $f4
/* 0380 */ swc1   $f6, 0x378($sp)
/* 0384 */ lwc1   $f10, 0x20($t9)
/* 0388 */ add.s  $f4, $f8, $f10
/* 038C */ b      .L3C0
/* 0390 */ swc1   $f4, 0x37C($sp)
/* 0394 */ lwc1   $f8, 0xC($a2)
.L398:
/* 0398 */ lwc1   $f4, 0x378($sp)
/* 039C */ add.s  $f10, $f6, $f8
/* 03A0 */ swc1   $f10, 0x374($sp)
/* 03A4 */ lwc1   $f6, 0x10($a2)
/* 03A8 */ lwc1   $f10, 0x37C($sp)
/* 03AC */ add.s  $f8, $f4, $f6
/* 03B0 */ swc1   $f8, 0x378($sp)
/* 03B4 */ lwc1   $f4, 0x14($a2)
/* 03B8 */ add.s  $f6, $f10, $f4
/* 03BC */ swc1   $f6, 0x37C($sp)
.L3C0:
/* 03C0 */ lw     $t5, GOT_gDLL_modgfx($gp)
/* 03C4 */ lw     $t3, GOT_data($gp)
/* 03C8 */ addiu  $t2, $zero, 0x18
/* 03CC */ lw     $t5, 0x0($t5)
/* 03D0 */ addiu  $t4, $zero, 0x24
/* 03D4 */ addiu  $t3, $t3, %lo(data_D4)
/* 03D8 */ sw     $t3, 0x14($sp)
/* 03DC */ sw     $t4, 0x18($sp)
/* 03E0 */ sw     $t2, 0x10($sp)
/* 03E4 */ sw     $zero, 0x1C($sp)
/* 03E8 */ lw     $t6, 0x0($t5)
/* 03EC */ lw     $a3, GOT_data($gp)
/* 03F0 */ addiu  $a0, $sp, 0x348
/* 03F4 */ lw     $t9, 0x8($t6)  # gDLL_modgfx[1]
/* 03F8 */ or     $a1, $zero, $zero
/* 03FC */ addiu  $a2, $zero, 0x15
/* 0400 */ jalr   $t9
/* 0404 */ addiu  $a3, $a3, %lo(data_0)
/* 0408 */ lw     $gp, 0x28($sp)
/* 040C */ lw     $ra, 0x2C($sp)
/* 0410 */ addiu  $sp, $sp, 0x3A8
/* 0414 */ jr     $ra
/* 0418 */ nop
/* 041C */ nop

dll_rodata
ro_0:
    .word 0x3D4CCCCD  # 0.05f
ro_4:
    .word 0xBEB33333  # -0.35f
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
    .word 0x001F0000
    .word 0xFC9EFE0C
    .word 0x00000016
    .word 0x0000FC9E
    .word 0x01F40000
    .word 0x000B0000
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000000
    .word 0x03E801F4
    .word 0x0000000F
    .word 0x036201F4
    .word 0x012C000B
    .word 0x000F0362
    .word 0xFE0C01F4
    .word 0x0016000F
    .word 0x0000FC18
    .word 0x012C001F
    .word 0x000FFC9E
    .word 0xFE0C01F4
    .word 0x0016000F
    .word 0xFC9E01F4
    .word 0x012C000B
    .word 0x000F0000
    .word 0x03E801F4
    .word 0x0000000F
    .word 0x000003E8
    .word 0x03200000
    .word 0x001F0362
    .word 0x01F403E8
    .word 0x000B001F
    .word 0x0362FE0C
    .word 0x03200016
    .word 0x001F0000
    .word 0xFC1803E8
    .word 0x001F001F
    .word 0xFC9EFE0C
    .word 0x03200016
    .word 0x001FFC9E
    .word 0x01F403E8
    .word 0x000B001F
    .word 0x000003E8
    .word 0x03200000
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
    .word 0x00000023
data_1FC:
    .word 0x00060023
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
