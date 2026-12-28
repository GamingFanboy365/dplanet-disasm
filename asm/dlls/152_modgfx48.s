# DLL 152 (id 0x1030): modgfx48 (effect script for modgfx (DLL 14))
# text 0x370, rodata 0x10, data 0x200, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx48_ctor
dll_dtor   modgfx48_dtor
dll_export modgfx48_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx48_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx48_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx48_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# force field hit: blue bubble that swells and fades in 140 ticks, with sound
# export 0
glabel modgfx48_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lui    $at, 0x3F80
/* 0028 */ mtc1   $at, $f2
/* 002C */ lui    $at, 0x3FC0
/* 0030 */ mtc1   $at, $f12
/* 0034 */ lw     $at, GOT_ro($gp)
/* 0038 */ lw     $v0, GOT_data($gp)
/* 003C */ addiu  $sp, $sp, -0x3A8
/* 0040 */ lwc1   $f14, %lo(ro_0)($at)
/* 0044 */ lui    $at, 0x4000
/* 0048 */ mtc1   $at, $f16
/* 004C */ mtc1   $zero, $f0
/* 0050 */ sw     $ra, 0x2C($sp)
/* 0054 */ sw     $gp, 0x28($sp)
/* 0058 */ addiu  $t0, $sp, 0x48
/* 005C */ addiu  $v0, $v0, %lo(data_1BC)
/* 0060 */ addiu  $t7, $zero, 0x2
/* 0064 */ sw     $t7, 0x48($sp)
/* 0068 */ addiu  $t8, $zero, 0x19
/* 006C */ sh     $t8, 0x74($sp)
/* 0070 */ addiu  $t7, $zero, 0x4
/* 0074 */ sw     $t7, 0xA8($sp)
/* 0078 */ addiu  $t8, $zero, 0x1
/* 007C */ sb     $t8, 0xD6($sp)
/* 0080 */ addiu  $t7, $zero, 0x2
/* 0084 */ lui    $at, 0x437F
/* 0088 */ sw     $t7, 0xF0($sp)
/* 008C */ addiu  $t8, $zero, 0x3
/* 0090 */ mtc1   $at, $f4
/* 0094 */ sb     $t8, 0x11E($sp)
/* 0098 */ subu   $t7, $t0, $t0
/* 009C */ addiu  $t8, $t7, 0xD8
/* 00A0 */ addiu  $at, $zero, 0x18
/* 00A4 */ div    $zero, $t8, $at
/* 00A8 */ addiu  $t5, $zero, 0x1
/* 00AC */ addiu  $t1, $zero, 0x353
/* 00B0 */ lui    $t2, 0x1
/* 00B4 */ sb     $t5, 0xBE($sp)
/* 00B8 */ sh     $t1, 0x8C($sp)
/* 00BC */ sw     $t2, 0x78($sp)
/* 00C0 */ addiu  $t5, $zero, 0x3
/* 00C4 */ addiu  $t3, $zero, 0x19
/* 00C8 */ addiu  $t1, $zero, 0x2
/* 00CC */ addiu  $t2, $zero, 0x2
/* 00D0 */ sb     $t5, 0x106($sp)
/* 00D4 */ sw     $t1, 0xC0($sp)
/* 00D8 */ sb     $t2, 0xEE($sp)
/* 00DC */ addiu  $t5, $zero, 0xFF
/* 00E0 */ addiu  $t1, $zero, 0x4
/* 00E4 */ addiu  $t2, $zero, 0x1
/* 00E8 */ sb     $t5, 0x3A2($sp)
/* 00EC */ lw     $t5, GOT_data($gp)
/* 00F0 */ addiu  $t9, $zero, 0x80
/* 00F4 */ sh     $t3, 0xA4($sp)
/* 00F8 */ addiu  $t4, $zero, 0x4
/* 00FC */ sh     $t3, 0xEC($sp)
/* 0100 */ sw     $t1, 0x108($sp)
/* 0104 */ sw     $t2, 0x388($sp)
/* 0108 */ sw     $t3, 0x384($sp)
/* 010C */ lw     $t3, GOT_data($gp)
/* 0110 */ lw     $t2, GOT_data($gp)
/* 0114 */ lw     $t1, GOT_data($gp)
/* 0118 */ addiu  $t6, $zero, 0x19
/* 011C */ sw     $t9, 0x60($sp)
/* 0120 */ sw     $t4, 0x90($sp)
/* 0124 */ sh     $a1, 0x38C($sp)
/* 0128 */ lui    $v1, 0x400
/* 012C */ addiu  $t9, $zero, 0x19
/* 0130 */ addiu  $t4, $zero, 0x2
/* 0134 */ sw     $a0, 0x34C($sp)
/* 0138 */ ori    $v1, $v1, 0x480
/* 013C */ addiu  $a1, $zero, 0x3
/* 0140 */ sw     $t4, 0xD8($sp)
/* 0144 */ sll    $a0, $a1, 1
/* 0148 */ sw     $v1, 0x39C($sp)
/* 014C */ addiu  $t5, $t5, %lo(data_1F0)
/* 0150 */ lh     $t3, %lo(data_1F4)($t3)
/* 0154 */ lh     $t2, %lo(data_1F0+2)($t2)
/* 0158 */ lh     $t1, %lo(data_1F0)($t1)
/* 015C */ sh     $t6, 0x5C($sp)
/* 0160 */ sh     $t6, 0xBC($sp)
/* 0164 */ sh     $t9, 0xD4($sp)
/* 0168 */ sh     $t6, 0x104($sp)
/* 016C */ sh     $t9, 0x11C($sp)
/* 0170 */ addiu  $t4, $zero, 0x19
/* 0174 */ addu   $v1, $a0, $t5
/* 0178 */ sb     $t4, 0x3A1($sp)
/* 017C */ addiu  $t6, $zero, 0x10
/* 0180 */ mflo   $t9
/* 0184 */ sw     $v0, 0x58($sp)
/* 0188 */ sw     $v0, 0x70($sp)
/* 018C */ sw     $v0, 0xA0($sp)
/* 0190 */ sw     $v0, 0xB8($sp)
/* 0194 */ sw     $v0, 0xD0($sp)
/* 0198 */ sw     $v0, 0xE8($sp)
/* 019C */ sw     $v0, 0x100($sp)
/* 01A0 */ sw     $v0, 0x118($sp)
/* 01A4 */ sb     $t6, 0x3A3($sp)
/* 01A8 */ sb     $t9, 0x3A5($sp)
/* 01AC */ addiu  $t4, $sp, 0x348
/* 01B0 */ sb     $zero, 0x5E($sp)
/* 01B4 */ swc1   $f14, 0x4C($sp)
/* 01B8 */ swc1   $f14, 0x50($sp)
/* 01BC */ swc1   $f14, 0x54($sp)
/* 01C0 */ sb     $zero, 0x76($sp)
/* 01C4 */ swc1   $f0, 0x64($sp)
/* 01C8 */ swc1   $f0, 0x68($sp)
/* 01CC */ swc1   $f0, 0x6C($sp)
/* 01D0 */ sb     $zero, 0x8E($sp)
/* 01D4 */ sw     $zero, 0x88($sp)
/* 01D8 */ swc1   $f0, 0x7C($sp)
/* 01DC */ swc1   $f0, 0x80($sp)
/* 01E0 */ swc1   $f0, 0x84($sp)
/* 01E4 */ sb     $zero, 0xA6($sp)
/* 01E8 */ swc1   $f0, 0x94($sp)
/* 01EC */ swc1   $f0, 0x98($sp)
/* 01F0 */ swc1   $f0, 0x9C($sp)
/* 01F4 */ swc1   $f0, 0xB0($sp)
/* 01F8 */ swc1   $f0, 0xB4($sp)
/* 01FC */ swc1   $f16, 0xC4($sp)
/* 0200 */ swc1   $f16, 0xC8($sp)
/* 0204 */ swc1   $f2, 0xCC($sp)
/* 0208 */ swc1   $f12, 0xDC($sp)
/* 020C */ swc1   $f12, 0xE0($sp)
/* 0210 */ swc1   $f2, 0xE4($sp)
/* 0214 */ swc1   $f12, 0xF4($sp)
/* 0218 */ swc1   $f12, 0xF8($sp)
/* 021C */ swc1   $f2, 0xFC($sp)
/* 0220 */ swc1   $f0, 0x10C($sp)
/* 0224 */ swc1   $f0, 0x110($sp)
/* 0228 */ swc1   $f0, 0x114($sp)
/* 022C */ sb     $zero, 0x3A0($sp)
/* 0230 */ swc1   $f0, 0x374($sp)
/* 0234 */ swc1   $f0, 0x378($sp)
/* 0238 */ swc1   $f0, 0x37C($sp)
/* 023C */ swc1   $f0, 0x368($sp)
/* 0240 */ swc1   $f0, 0x36C($sp)
/* 0244 */ swc1   $f0, 0x370($sp)
/* 0248 */ swc1   $f2, 0x380($sp)
/* 024C */ addu   $v0, $a0, $t4
/* 0250 */ swc1   $f4, 0xAC($sp)
/* 0254 */ sh     $t3, 0x392($sp)
/* 0258 */ sh     $t2, 0x390($sp)
/* 025C */ sh     $t1, 0x38E($sp)
/* 0260 */ lh     $t9, 0x6($v1)
/* 0264 */ lh     $t6, 0x0($v1)
/* 0268 */ lh     $t7, 0x2($v1)
/* 026C */ lh     $t8, 0x4($v1)
/* 0270 */ sh     $t9, 0x4C($v0)
/* 0274 */ sh     $t6, 0x46($v0)
/* 0278 */ sh     $t7, 0x48($v0)
/* 027C */ sh     $t8, 0x4A($v0)
/* 0280 */ lw     $v1, 0x39C($sp)
/* 0284 */ sw     $t0, 0x348($sp)
/* 0288 */ addiu  $t3, $zero, 0x20
/* 028C */ or     $v1, $v1, $a3
/* 0290 */ andi   $t1, $v1, 0x1
/* 0294 */ beqz   $t1, .L30C
/* 0298 */ sw     $v1, 0x39C($sp)
/* 029C */ lw     $t2, 0x34C($sp)
/* 02A0 */ lwc1   $f6, 0x374($sp)
/* 02A4 */ lwc1   $f4, 0x374($sp)
/* 02A8 */ beql   $t2, $zero, .L2E4
/* 02AC */ lwc1   $f6, 0xC($a2)
/* 02B0 */ lwc1   $f8, 0x18($t2)
/* 02B4 */ lwc1   $f18, 0x378($sp)
/* 02B8 */ add.s  $f10, $f6, $f8
/* 02BC */ lwc1   $f8, 0x37C($sp)
/* 02C0 */ swc1   $f10, 0x374($sp)
/* 02C4 */ lwc1   $f4, 0x1C($t2)
/* 02C8 */ add.s  $f6, $f18, $f4
/* 02CC */ swc1   $f6, 0x378($sp)
/* 02D0 */ lwc1   $f10, 0x20($t2)
/* 02D4 */ add.s  $f18, $f8, $f10
/* 02D8 */ b      .L30C
/* 02DC */ swc1   $f18, 0x37C($sp)
/* 02E0 */ lwc1   $f6, 0xC($a2)
.L2E4:
/* 02E4 */ lwc1   $f10, 0x378($sp)
/* 02E8 */ add.s  $f8, $f4, $f6
/* 02EC */ lwc1   $f6, 0x37C($sp)
/* 02F0 */ swc1   $f8, 0x374($sp)
/* 02F4 */ lwc1   $f18, 0x10($a2)
/* 02F8 */ add.s  $f4, $f10, $f18
/* 02FC */ swc1   $f4, 0x378($sp)
/* 0300 */ lwc1   $f8, 0x14($a2)
/* 0304 */ add.s  $f10, $f6, $f8
/* 0308 */ swc1   $f10, 0x37C($sp)
.L30C:
/* 030C */ lw     $t6, GOT_gDLL_modgfx($gp)
/* 0310 */ lw     $t4, GOT_data($gp)
/* 0314 */ addiu  $t5, $zero, 0x205
/* 0318 */ lw     $t6, 0x0($t6)
/* 031C */ addiu  $t4, $t4, %lo(data_FC)
/* 0320 */ sw     $t4, 0x14($sp)
/* 0324 */ sw     $t5, 0x18($sp)
/* 0328 */ sw     $t3, 0x10($sp)
/* 032C */ sw     $zero, 0x1C($sp)
/* 0330 */ lw     $t7, 0x0($t6)
/* 0334 */ lw     $a3, GOT_data($gp)
/* 0338 */ addiu  $a0, $sp, 0x348
/* 033C */ lw     $t9, 0x8($t7)  # gDLL_modgfx[1]
/* 0340 */ or     $a1, $zero, $zero
/* 0344 */ addiu  $a2, $zero, 0x19
/* 0348 */ jalr   $t9
/* 034C */ addiu  $a3, $a3, %lo(data_0)
/* 0350 */ lw     $gp, 0x28($sp)
/* 0354 */ lw     $ra, 0x2C($sp)
/* 0358 */ addiu  $sp, $sp, 0x3A8
/* 035C */ jr     $ra
/* 0360 */ nop
/* 0364 */ nop
/* 0368 */ nop
/* 036C */ nop

dll_rodata
ro_0:
    .word 0x41A5999A  # 20.7f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFE0C01F4
    .word 0x00000000
    .word 0x001FFF06
    .word 0x01F4FFB0
    .word 0x0007001F
    .word 0x000001F4
    .word 0xFF880010
    .word 0x001F00FA
    .word 0x01F4FFB0
    .word 0x0018001F
    .word 0x01F401F4
    .word 0x0000001F
    .word 0x001FFE0C
    .word 0x00FAFFB0
    .word 0x00000018
    .word 0xFF0600FA
    .word 0xFF600007
    .word 0x00180000
    .word 0x00FAFF38
    .word 0x00100018
    .word 0x00FA00FA
    .word 0xFF600018
    .word 0x001801F4
    .word 0x00FAFFB0
    .word 0x001F0018
    .word 0xFE0C0000
    .word 0xFF880000
    .word 0x0010FF06
    .word 0x0000FF38
    .word 0x00070010
    .word 0x00000000
    .word 0xFF100010
    .word 0x001000FA
    .word 0x0000FF38
    .word 0x00180010
    .word 0x01F40000
    .word 0xFF88001F
    .word 0x0010FE0C
    .word 0xFF06FFB0
    .word 0x00000007
    .word 0xFF06FF06
    .word 0xFF600007
    .word 0x00070000
    .word 0xFF06FF38
    .word 0x00100007
    .word 0x00FAFF06
    .word 0xFF600018
    .word 0x000701F4
    .word 0xFF06FFB0
    .word 0x001F0007
    .word 0xFE0CFE0C
    .word 0x00000000
    .word 0x0000FF06
    .word 0xFE0CFFB0
    .word 0x00070000
    .word 0x0000FE0C
    .word 0xFF880010
    .word 0x000000FA
    .word 0xFE0CFFB0
    .word 0x00180000
    .word 0x01F4FE0C
    .word 0x0000001F
    .word 0x00000000
data_FC:
    .word 0x00050001
    .word 0x00000005
    .word 0x00060001
    .word 0x00060002
    .word 0x00010006
    .word 0x00070002
    .word 0x00070003
    .word 0x00020007
    .word 0x00080003
    .word 0x00080004
    .word 0x00030008
    .word 0x00090004
    .word 0x000A0006
    .word 0x0005000A
    .word 0x000B0006
    .word 0x000B0007
    .word 0x0006000B
    .word 0x000C0007
    .word 0x000C0008
    .word 0x0007000C
    .word 0x000D0008
    .word 0x000D0009
    .word 0x0008000D
    .word 0x000E0009
    .word 0x000F000B
    .word 0x000A000F
    .word 0x0010000B
    .word 0x0010000C
    .word 0x000B0010
    .word 0x0011000C
    .word 0x0011000D
    .word 0x000C0011
    .word 0x0012000D
    .word 0x0012000E
    .word 0x000D0012
    .word 0x0013000E
    .word 0x00140010
    .word 0x000F0014
    .word 0x00150010
    .word 0x00150011
    .word 0x00100015
    .word 0x00160011
    .word 0x00160012
    .word 0x00110016
    .word 0x00170012
    .word 0x00170013
    .word 0x00120017
    .word 0x00180013
data_1BC:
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
    .word 0x00140015
    .word 0x00160017
    .word 0x00180000
data_1F0:
    .word 0x0000001E
data_1F4:
    .word 0x001E0050
    .word 0x00000000
    .word 0x00000000
