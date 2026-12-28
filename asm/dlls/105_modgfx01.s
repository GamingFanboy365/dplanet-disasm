# DLL 105 (id 0x1001): modgfx01 (effect script for modgfx (DLL 14))
# text 0x380, rodata 0x10, data 0x140, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx01_ctor
dll_dtor   modgfx01_dtor
dll_export modgfx01_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx01_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx01_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx01_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# star of 8 flame spikes that grows and spins for 90 ticks, then fades; throws off shards (modgfx02)
# export 0
glabel modgfx01_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x420C
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x3F80
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lui    $at, 0x4000
/* 0038 */ lw     $v0, GOT_data($gp)
/* 003C */ lw     $v1, GOT_data($gp)
/* 0040 */ mtc1   $at, $f14
/* 0044 */ addiu  $sp, $sp, -0x3A8
/* 0048 */ lui    $at, 0xC040
/* 004C */ mtc1   $at, $f16
/* 0050 */ mtc1   $zero, $f0
/* 0054 */ sw     $ra, 0x2C($sp)
/* 0058 */ sw     $gp, 0x28($sp)
/* 005C */ addiu  $t1, $sp, 0x48
/* 0060 */ lui    $t0, 0x400
/* 0064 */ addiu  $v0, $v0, %lo(data_DC)
/* 0068 */ addiu  $v1, $v1, %lo(data_100)
/* 006C */ lw     $at, GOT_ro($gp)
/* 0070 */ addiu  $t2, $zero, 0x10
/* 0074 */ sh     $t2, 0x74($sp)
/* 0078 */ lwc1   $f4, %lo(ro_0)($at)
/* 007C */ addiu  $t3, $zero, 0x2
/* 0080 */ addiu  $t2, $zero, 0x2
/* 0084 */ sh     $t2, 0xBC($sp)
/* 0088 */ lui    $at, 0xC47A
/* 008C */ mtc1   $at, $f6
/* 0090 */ sw     $t3, 0x60($sp)
/* 0094 */ sb     $t3, 0xD6($sp)
/* 0098 */ addiu  $t2, $zero, 0x11
/* 009C */ sh     $t2, 0x104($sp)
/* 00A0 */ addiu  $t3, $zero, 0x100
/* 00A4 */ lui    $at, 0x4307
/* 00A8 */ mtc1   $at, $f8
/* 00AC */ sw     $t3, 0xF0($sp)
/* 00B0 */ subu   $t2, $t1, $t1
/* 00B4 */ addiu  $t3, $t2, 0xD8
/* 00B8 */ addiu  $at, $zero, 0x18
/* 00BC */ div    $zero, $t3, $at
/* 00C0 */ addiu  $t7, $zero, 0x11
/* 00C4 */ addiu  $t9, $zero, 0x1
/* 00C8 */ addiu  $t6, $zero, 0x1
/* 00CC */ sh     $t7, 0x5C($sp)
/* 00D0 */ sb     $t9, 0x76($sp)
/* 00D4 */ addiu  $t5, $zero, 0x11
/* 00D8 */ sb     $t6, 0x5E($sp)
/* 00DC */ sh     $t5, 0x8C($sp)
/* 00E0 */ addiu  $t7, $zero, 0x1
/* 00E4 */ addiu  $t9, $zero, 0x2
/* 00E8 */ addiu  $t6, $zero, 0x100
/* 00EC */ sb     $t7, 0xA6($sp)
/* 00F0 */ addiu  $t5, $zero, 0x4000
/* 00F4 */ sw     $t6, 0x78($sp)
/* 00F8 */ sb     $t9, 0xBE($sp)
/* 00FC */ sw     $t5, 0xC0($sp)
/* 0100 */ addiu  $t7, $zero, 0x11
/* 0104 */ sb     $t9, 0x106($sp)
/* 0108 */ addiu  $t8, $zero, 0x4000
/* 010C */ addiu  $t6, $zero, 0x2
/* 0110 */ sh     $t7, 0xEC($sp)
/* 0114 */ addiu  $t5, $zero, 0x10
/* 0118 */ addiu  $t9, $zero, 0x10
/* 011C */ sw     $t8, 0x48($sp)
/* 0120 */ addiu  $t4, $zero, 0x1
/* 0124 */ sh     $t5, 0x11C($sp)
/* 0128 */ addiu  $t7, $zero, 0x1
/* 012C */ sb     $t9, 0x3A3($sp)
/* 0130 */ lw     $t9, GOT_data($gp)
/* 0134 */ lw     $t5, GOT_data($gp)
/* 0138 */ sb     $t4, 0x8E($sp)
/* 013C */ addiu  $t8, $zero, 0x2
/* 0140 */ sb     $t6, 0xEE($sp)
/* 0144 */ sw     $t6, 0x108($sp)
/* 0148 */ sw     $t7, 0x388($sp)
/* 014C */ lw     $t7, GOT_data($gp)
/* 0150 */ lw     $t6, GOT_data($gp)
/* 0154 */ sh     $t8, 0xA4($sp)
/* 0158 */ addiu  $t4, $zero, 0x11
/* 015C */ sh     $a1, 0x38C($sp)
/* 0160 */ sh     $t4, 0xD4($sp)
/* 0164 */ addiu  $t8, $zero, 0x4
/* 0168 */ sw     $a0, 0x34C($sp)
/* 016C */ addiu  $a1, $zero, 0x3
/* 0170 */ lh     $t5, %lo(data_124)($t5)
/* 0174 */ sw     $v1, 0x70($sp)
/* 0178 */ sw     $t8, 0xD8($sp)
/* 017C */ addiu  $t4, $zero, 0x2
/* 0180 */ sw     $v1, 0x118($sp)
/* 0184 */ sll    $a0, $a1, 1
/* 0188 */ addiu  $t9, $t9, %lo(data_124)
/* 018C */ lh     $t7, %lo(data_128)($t7)
/* 0190 */ lh     $t6, %lo(data_124+2)($t6)
/* 0194 */ sb     $t4, 0x11E($sp)
/* 0198 */ addiu  $t8, $zero, 0x11
/* 019C */ addu   $v1, $a0, $t9
/* 01A0 */ sb     $t8, 0x3A1($sp)
/* 01A4 */ mflo   $t4
/* 01A8 */ sw     $v0, 0x58($sp)
/* 01AC */ sw     $v0, 0x88($sp)
/* 01B0 */ sw     $v0, 0xD0($sp)
/* 01B4 */ sw     $v0, 0xE8($sp)
/* 01B8 */ sw     $v0, 0x100($sp)
/* 01BC */ sb     $t4, 0x3A5($sp)
/* 01C0 */ addiu  $t8, $sp, 0x348
/* 01C4 */ sh     $t5, 0x38E($sp)
/* 01C8 */ swc1   $f0, 0x4C($sp)
/* 01CC */ swc1   $f16, 0x50($sp)
/* 01D0 */ swc1   $f0, 0x54($sp)
/* 01D4 */ swc1   $f2, 0x64($sp)
/* 01D8 */ swc1   $f2, 0x68($sp)
/* 01DC */ swc1   $f2, 0x6C($sp)
/* 01E0 */ swc1   $f0, 0x7C($sp)
/* 01E4 */ swc1   $f0, 0x80($sp)
/* 01E8 */ sw     $zero, 0xA0($sp)
/* 01EC */ sw     $t0, 0x90($sp)
/* 01F0 */ swc1   $f12, 0x94($sp)
/* 01F4 */ swc1   $f0, 0x98($sp)
/* 01F8 */ swc1   $f0, 0x9C($sp)
/* 01FC */ sw     $zero, 0xB8($sp)
/* 0200 */ sw     $t0, 0xA8($sp)
/* 0204 */ swc1   $f12, 0xAC($sp)
/* 0208 */ swc1   $f0, 0xB0($sp)
/* 020C */ swc1   $f0, 0xB4($sp)
/* 0210 */ swc1   $f0, 0xC4($sp)
/* 0214 */ swc1   $f16, 0xC8($sp)
/* 0218 */ swc1   $f0, 0xCC($sp)
/* 021C */ swc1   $f0, 0xDC($sp)
/* 0220 */ swc1   $f0, 0xE0($sp)
/* 0224 */ swc1   $f0, 0xE4($sp)
/* 0228 */ swc1   $f0, 0xF4($sp)
/* 022C */ swc1   $f0, 0xF8($sp)
/* 0230 */ swc1   $f14, 0x10C($sp)
/* 0234 */ swc1   $f14, 0x110($sp)
/* 0238 */ swc1   $f14, 0x114($sp)
/* 023C */ sb     $zero, 0x3A0($sp)
/* 0240 */ swc1   $f0, 0x374($sp)
/* 0244 */ swc1   $f0, 0x37C($sp)
/* 0248 */ swc1   $f0, 0x368($sp)
/* 024C */ swc1   $f0, 0x36C($sp)
/* 0250 */ swc1   $f0, 0x370($sp)
/* 0254 */ swc1   $f12, 0x380($sp)
/* 0258 */ sw     $zero, 0x384($sp)
/* 025C */ sb     $zero, 0x3A2($sp)
/* 0260 */ addu   $v0, $a0, $t8
/* 0264 */ swc1   $f4, 0x84($sp)
/* 0268 */ swc1   $f6, 0xFC($sp)
/* 026C */ swc1   $f8, 0x378($sp)
/* 0270 */ sh     $t7, 0x392($sp)
/* 0274 */ sh     $t6, 0x390($sp)
/* 0278 */ lh     $t5, 0x6($v1)
/* 027C */ lh     $t4, 0x4($v1)
/* 0280 */ lh     $t2, 0x0($v1)
/* 0284 */ lh     $t3, 0x2($v1)
/* 0288 */ lui    $at, 0x400
/* 028C */ sh     $t5, 0x4C($v0)
/* 0290 */ sh     $t4, 0x4A($v0)
/* 0294 */ sh     $t2, 0x46($v0)
/* 0298 */ sh     $t3, 0x48($v0)
/* 029C */ or     $v0, $a3, $at
/* 02A0 */ andi   $t6, $v0, 0x1
/* 02A4 */ sw     $t1, 0x348($sp)
/* 02A8 */ beqz   $t6, .L320
/* 02AC */ sw     $v0, 0x39C($sp)
/* 02B0 */ lw     $t7, 0x34C($sp)
/* 02B4 */ lwc1   $f10, 0x374($sp)
/* 02B8 */ lwc1   $f8, 0x374($sp)
/* 02BC */ beql   $t7, $zero, .L2F8
/* 02C0 */ lwc1   $f10, 0xC($a2)
/* 02C4 */ lwc1   $f18, 0x18($t7)
/* 02C8 */ lwc1   $f6, 0x378($sp)
/* 02CC */ add.s  $f4, $f10, $f18
/* 02D0 */ lwc1   $f18, 0x37C($sp)
/* 02D4 */ swc1   $f4, 0x374($sp)
/* 02D8 */ lwc1   $f8, 0x1C($t7)
/* 02DC */ add.s  $f10, $f6, $f8
/* 02E0 */ swc1   $f10, 0x378($sp)
/* 02E4 */ lwc1   $f4, 0x20($t7)
/* 02E8 */ add.s  $f6, $f18, $f4
/* 02EC */ b      .L320
/* 02F0 */ swc1   $f6, 0x37C($sp)
/* 02F4 */ lwc1   $f10, 0xC($a2)
.L2F8:
/* 02F8 */ lwc1   $f4, 0x378($sp)
/* 02FC */ add.s  $f18, $f8, $f10
/* 0300 */ lwc1   $f10, 0x37C($sp)
/* 0304 */ swc1   $f18, 0x374($sp)
/* 0308 */ lwc1   $f6, 0x10($a2)
/* 030C */ add.s  $f8, $f4, $f6
/* 0310 */ swc1   $f8, 0x378($sp)
/* 0314 */ lwc1   $f18, 0x14($a2)
/* 0318 */ add.s  $f4, $f10, $f18
/* 031C */ swc1   $f4, 0x37C($sp)
.L320:
/* 0320 */ lw     $t3, GOT_gDLL_modgfx($gp)
/* 0324 */ lw     $t9, GOT_data($gp)
/* 0328 */ addiu  $t8, $zero, 0x8
/* 032C */ lw     $t3, 0x0($t3)
/* 0330 */ addiu  $t2, $zero, 0x47
/* 0334 */ addiu  $t9, $t9, %lo(data_AC)
/* 0338 */ sw     $t9, 0x14($sp)
/* 033C */ sw     $t2, 0x18($sp)
/* 0340 */ sw     $t8, 0x10($sp)
/* 0344 */ sw     $zero, 0x1C($sp)
/* 0348 */ lw     $t4, 0x0($t3)
/* 034C */ lw     $a3, GOT_data($gp)
/* 0350 */ addiu  $a0, $sp, 0x348
/* 0354 */ lw     $t9, 0x8($t4)  # gDLL_modgfx[1]
/* 0358 */ or     $a1, $zero, $zero
/* 035C */ addiu  $a2, $zero, 0x11
/* 0360 */ jalr   $t9
/* 0364 */ addiu  $a3, $a3, %lo(data_0)
/* 0368 */ lw     $gp, 0x28($sp)
/* 036C */ lw     $ra, 0x2C($sp)
/* 0370 */ addiu  $sp, $sp, 0x3A8
/* 0374 */ jr     $ra
/* 0378 */ nop
/* 037C */ nop

dll_rodata
ro_0:
    .word 0x44BB8000  # 1500f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x0000000F
    .word 0x00000096
    .word 0x01900384
    .word 0x0000007F
    .word 0xFFCE0190
    .word 0x03E8001F
    .word 0x007F0032
    .word 0x0212FC18
    .word 0x0000007F
    .word 0xFF6A0212
    .word 0xFCAE001F
    .word 0x007F03E8
    .word 0x00640096
    .word 0x0000007F
    .word 0x04B00064
    .word 0xFFCE001F
    .word 0x007FFC18
    .word 0x010E0032
    .word 0x0000007F
    .word 0xFC18010E
    .word 0xFFCE001F
    .word 0x007F026C
    .word 0x0226030C
    .word 0x0000007F
    .word 0x030C0226
    .word 0x0398001F
    .word 0x007FFCCC
    .word 0x00D2030C
    .word 0x0000007F
    .word 0xFDBC00D2
    .word 0x0334001F
    .word 0x007F0334
    .word 0x0064FCF4
    .word 0x0000007F
    .word 0x030C0064
    .word 0xFD94001F
    .word 0x007FFC68
    .word 0x01D6FCF4
    .word 0x0000007F
    .word 0xFCF401D6
    .word 0xFCCC001F
    .word 0x007F0000
data_AC:
    .word 0x00000001
    .word 0x00020000
    .word 0x00030004
    .word 0x00000005
    .word 0x00060000
    .word 0x00070008
    .word 0x00000009
    .word 0x000A0000
    .word 0x000B000C
    .word 0x0000000D
    .word 0x000E0000
    .word 0x000F0010
data_DC:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080009
    .word 0x000A000B
    .word 0x000C000D
    .word 0x000E000F
    .word 0x00100000
data_100:
    .word 0x00010002
    .word 0x00030004
    .word 0x00050006
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00000000
data_124:
    .word 0x0000005A
data_128:
    .word 0x00320000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
