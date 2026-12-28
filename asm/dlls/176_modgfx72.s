# DLL 176 (id 0x1048): modgfx72 (effect script for modgfx (DLL 14))
# text 0x400, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx72_ctor
dll_dtor   modgfx72_dtor
dll_export modgfx72_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx72_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx72_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx72_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# spell burst: blue tube that widens to a cone and fades (76 ticks); variant 0 downward, others upward
# export 0
glabel modgfx72_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ lw     $v1, GOT_data($gp)
/* 002C */ mtc1   $zero, $f0
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3A8($sp)
/* 003C */ sw     $a1, 0x3AC($sp)
/* 0040 */ sw     $a2, 0x3B0($sp)
/* 0044 */ sw     $a3, 0x3B4($sp)
/* 0048 */ addiu  $v1, $v1, %lo(data_1B0)
/* 004C */ lw     $t8, 0x3AC($sp)
/* 0050 */ addiu  $t6, $zero, 0x15
/* 0054 */ addiu  $t7, $zero, 0x4
/* 0058 */ sb     $zero, 0x5E($sp)
/* 005C */ sh     $t6, 0x5C($sp)
/* 0060 */ sw     $v1, 0x58($sp)
/* 0064 */ sw     $t7, 0x48($sp)
/* 0068 */ swc1   $f0, 0x4C($sp)
/* 006C */ swc1   $f0, 0x50($sp)
/* 0070 */ bnez   $t8, .LB4
/* 0074 */ swc1   $f0, 0x54($sp)
/* 0078 */ lw     $at, GOT_ro($gp)
/* 007C */ addiu  $t9, $zero, 0x15
/* 0080 */ addiu  $t3, $zero, 0x2
/* 0084 */ lwc1   $f2, %lo(ro_0)($at)
/* 0088 */ lw     $at, GOT_ro($gp)
/* 008C */ sb     $zero, 0x76($sp)
/* 0090 */ sh     $t9, 0x74($sp)
/* 0094 */ lwc1   $f4, %lo(ro_4)($at)
/* 0098 */ sw     $v1, 0x70($sp)
/* 009C */ sw     $t3, 0x60($sp)
/* 00A0 */ addiu  $v0, $sp, 0x78
/* 00A4 */ swc1   $f2, 0x64($sp)
/* 00A8 */ swc1   $f2, 0x6C($sp)
/* 00AC */ b      .LEC
/* 00B0 */ swc1   $f4, 0x68($sp)
.LB4:
/* 00B4 */ lw     $at, GOT_ro($gp)
/* 00B8 */ addiu  $t4, $zero, 0x15
/* 00BC */ addiu  $t5, $zero, 0x2
/* 00C0 */ lwc1   $f2, %lo(ro_8)($at)
/* 00C4 */ lw     $at, GOT_ro($gp)
/* 00C8 */ sb     $zero, 0x76($sp)
/* 00CC */ sh     $t4, 0x74($sp)
/* 00D0 */ lwc1   $f6, %lo(ro_C)($at)
/* 00D4 */ sw     $v1, 0x70($sp)
/* 00D8 */ sw     $t5, 0x60($sp)
/* 00DC */ addiu  $v0, $sp, 0x78
/* 00E0 */ swc1   $f2, 0x64($sp)
/* 00E4 */ swc1   $f2, 0x6C($sp)
/* 00E8 */ swc1   $f6, 0x68($sp)
.LEC:
/* 00EC */ lui    $at, 0x4120
/* 00F0 */ mtc1   $at, $f2
/* 00F4 */ lui    $at, 0x437F
/* 00F8 */ mtc1   $at, $f8
/* 00FC */ lui    $at, 0x3F80
/* 0100 */ swc1   $f2, 0x4($v0)
/* 0104 */ swc1   $f2, 0x8($v0)
/* 0108 */ swc1   $f2, 0xC($v0)
/* 010C */ mtc1   $at, $f2
/* 0110 */ lui    $at, 0x4000
/* 0114 */ mtc1   $at, $f12
/* 0118 */ addiu  $a2, $zero, 0x7
/* 011C */ lui    $at, 0x4080
/* 0120 */ mtc1   $at, $f14
/* 0124 */ lw     $t6, GOT_data($gp)
/* 0128 */ lui    $at, 0xC0C0
/* 012C */ mtc1   $at, $f16
/* 0130 */ sh     $a2, 0x2C($v0)
/* 0134 */ sh     $a2, 0x5C($v0)
/* 0138 */ sh     $a2, 0x74($v0)
/* 013C */ sh     $a2, 0xA4($v0)
/* 0140 */ lui    $at, 0x40C0
/* 0144 */ addiu  $t6, $t6, %lo(data_184)
/* 0148 */ mtc1   $at, $f10
/* 014C */ sw     $t6, 0x70($v0)
/* 0150 */ addiu  $a2, $sp, 0x48
/* 0154 */ addiu  $v0, $v0, 0xC0
/* 0158 */ subu   $t6, $v0, $a2
/* 015C */ addiu  $at, $zero, 0x18
/* 0160 */ div    $zero, $t6, $at
/* 0164 */ addiu  $a0, $zero, 0x1
/* 0168 */ lw     $t0, GOT_data($gp)
/* 016C */ addiu  $a3, $zero, 0x2
/* 0170 */ addiu  $a1, $zero, 0x15
/* 0174 */ sb     $a0, -0xAA($v0)
/* 0178 */ sb     $a0, -0x92($v0)
/* 017C */ sb     $a0, -0x7A($v0)
/* 0180 */ addiu  $a0, $zero, 0x2
/* 0184 */ addiu  $t1, $zero, 0x4000
/* 0188 */ sw     $a3, -0xC0($v0)
/* 018C */ sw     $a3, -0x78($v0)
/* 0190 */ sw     $a3, -0x60($v0)
/* 0194 */ addiu  $t0, $t0, %lo(data_174)
/* 0198 */ addiu  $t2, $zero, 0x4
/* 019C */ addiu  $a3, $zero, 0x3
/* 01A0 */ sh     $a1, -0xAC($v0)
/* 01A4 */ sw     $v1, -0xB0($v0)
/* 01A8 */ sh     $a1, -0x7C($v0)
/* 01AC */ sw     $v1, -0x80($v0)
/* 01B0 */ sb     $a0, -0x62($v0)
/* 01B4 */ sb     $a0, -0x4A($v0)
/* 01B8 */ sb     $a0, -0x32($v0)
/* 01BC */ sh     $a1, -0x34($v0)
/* 01C0 */ sw     $v1, -0x38($v0)
/* 01C4 */ sh     $a1, -0x4($v0)
/* 01C8 */ sw     $v1, -0x8($v0)
/* 01CC */ sw     $t0, -0x98($v0)
/* 01D0 */ sw     $t2, -0xA8($v0)
/* 01D4 */ swc1   $f0, -0xA0($v0)
/* 01D8 */ swc1   $f0, -0x9C($v0)
/* 01DC */ sw     $t1, -0x90($v0)
/* 01E0 */ swc1   $f0, -0x84($v0)
/* 01E4 */ sw     $t0, -0x68($v0)
/* 01E8 */ sw     $t1, -0x48($v0)
/* 01EC */ swc1   $f0, -0x3C($v0)
/* 01F0 */ sb     $a3, -0x1A($v0)
/* 01F4 */ sw     $t0, -0x20($v0)
/* 01F8 */ sw     $t2, -0x30($v0)
/* 01FC */ swc1   $f0, -0x2C($v0)
/* 0200 */ swc1   $f0, -0x28($v0)
/* 0204 */ swc1   $f0, -0x24($v0)
/* 0208 */ sb     $a3, -0x2($v0)
/* 020C */ sw     $t1, -0x18($v0)
/* 0210 */ swc1   $f0, -0xC($v0)
/* 0214 */ swc1   $f8, -0xA4($v0)
/* 0218 */ swc1   $f2, -0x88($v0)
/* 021C */ swc1   $f2, -0x70($v0)
/* 0220 */ swc1   $f2, -0x58($v0)
/* 0224 */ swc1   $f2, -0x40($v0)
/* 0228 */ swc1   $f2, -0x10($v0)
/* 022C */ swc1   $f12, -0x74($v0)
/* 0230 */ swc1   $f12, -0x6C($v0)
/* 0234 */ swc1   $f14, -0x5C($v0)
/* 0238 */ swc1   $f14, -0x54($v0)
/* 023C */ swc1   $f16, -0x8C($v0)
/* 0240 */ swc1   $f16, -0x44($v0)
/* 0244 */ swc1   $f10, -0x14($v0)
/* 0248 */ lw     $t8, 0x3AC($sp)
/* 024C */ addiu  $t9, $zero, 0x2
/* 0250 */ addiu  $t5, $zero, 0x1E
/* 0254 */ sw     $t9, 0x388($sp)
/* 0258 */ addiu  $t3, $zero, 0x7
/* 025C */ sb     $t5, 0x3A3($sp)
/* 0260 */ sh     $t8, 0x38C($sp)
/* 0264 */ lw     $t8, GOT_data($gp)
/* 0268 */ lw     $t5, GOT_data($gp)
/* 026C */ lw     $t9, GOT_data($gp)
/* 0270 */ sw     $t3, 0x384($sp)
/* 0274 */ lw     $t7, 0x3A8($sp)
/* 0278 */ lw     $t3, GOT_data($gp)
/* 027C */ addiu  $a1, $zero, 0x3
/* 0280 */ lh     $t8, %lo(data_1F8)($t8)
/* 0284 */ lh     $t9, %lo(data_1F8+2)($t9)
/* 0288 */ sll    $a0, $a1, 1
/* 028C */ addiu  $t5, $t5, %lo(data_1F8)
/* 0290 */ lh     $t3, %lo(data_1FC)($t3)
/* 0294 */ addiu  $t4, $zero, 0xE
/* 0298 */ addu   $v1, $a0, $t5
/* 029C */ sw     $t7, 0x34C($sp)
/* 02A0 */ sb     $t4, 0x3A1($sp)
/* 02A4 */ mflo   $t7
/* 02A8 */ sb     $t7, 0x3A5($sp)
/* 02AC */ addiu  $t4, $sp, 0x348
/* 02B0 */ sh     $t8, 0x38E($sp)
/* 02B4 */ sh     $t9, 0x390($sp)
/* 02B8 */ sb     $zero, 0x3A0($sp)
/* 02BC */ swc1   $f0, 0x374($sp)
/* 02C0 */ swc1   $f0, 0x378($sp)
/* 02C4 */ swc1   $f0, 0x37C($sp)
/* 02C8 */ swc1   $f0, 0x368($sp)
/* 02CC */ swc1   $f0, 0x36C($sp)
/* 02D0 */ swc1   $f0, 0x370($sp)
/* 02D4 */ sb     $zero, 0x3A2($sp)
/* 02D8 */ addu   $v0, $a0, $t4
/* 02DC */ swc1   $f2, 0x380($sp)
/* 02E0 */ sh     $t3, 0x392($sp)
/* 02E4 */ lh     $t9, 0x6($v1)
/* 02E8 */ lh     $t8, 0x4($v1)
/* 02EC */ lh     $t7, 0x2($v1)
/* 02F0 */ lh     $t6, 0x0($v1)
/* 02F4 */ sh     $t9, 0x4C($v0)
/* 02F8 */ sh     $t8, 0x4A($v0)
/* 02FC */ sh     $t7, 0x48($v0)
/* 0300 */ sh     $t6, 0x46($v0)
/* 0304 */ lw     $v0, 0x3B4($sp)
/* 0308 */ lui    $at, 0xC01
/* 030C */ ori    $at, $at, 0x480
/* 0310 */ or     $t3, $v0, $at
/* 0314 */ andi   $t4, $t3, 0x1
/* 0318 */ sw     $a2, 0x348($sp)
/* 031C */ beqz   $t4, .L398
/* 0320 */ sw     $t3, 0x39C($sp)
/* 0324 */ lw     $t5, 0x34C($sp)
/* 0328 */ lwc1   $f18, 0x374($sp)
/* 032C */ lw     $t6, 0x3B0($sp)
/* 0330 */ beql   $t5, $zero, .L36C
/* 0334 */ lwc1   $f10, 0x374($sp)
/* 0338 */ lwc1   $f4, 0x18($t5)
/* 033C */ lwc1   $f8, 0x378($sp)
/* 0340 */ add.s  $f6, $f18, $f4
/* 0344 */ lwc1   $f4, 0x37C($sp)
/* 0348 */ swc1   $f6, 0x374($sp)
/* 034C */ lwc1   $f10, 0x1C($t5)
/* 0350 */ add.s  $f18, $f8, $f10
/* 0354 */ swc1   $f18, 0x378($sp)
/* 0358 */ lwc1   $f6, 0x20($t5)
/* 035C */ add.s  $f8, $f4, $f6
/* 0360 */ b      .L398
/* 0364 */ swc1   $f8, 0x37C($sp)
/* 0368 */ lwc1   $f10, 0x374($sp)
.L36C:
/* 036C */ lwc1   $f18, 0xC($t6)
/* 0370 */ lwc1   $f6, 0x378($sp)
/* 0374 */ add.s  $f4, $f10, $f18
/* 0378 */ lwc1   $f18, 0x37C($sp)
/* 037C */ swc1   $f4, 0x374($sp)
/* 0380 */ lwc1   $f8, 0x10($t6)
/* 0384 */ add.s  $f10, $f6, $f8
/* 0388 */ swc1   $f10, 0x378($sp)
/* 038C */ lwc1   $f4, 0x14($t6)
/* 0390 */ add.s  $f6, $f18, $f4
/* 0394 */ swc1   $f6, 0x37C($sp)
.L398:
/* 0398 */ lw     $t3, GOT_gDLL_modgfx($gp)
/* 039C */ lw     $t8, GOT_data($gp)
/* 03A0 */ addiu  $t7, $zero, 0x18
/* 03A4 */ lw     $t3, 0x0($t3)
/* 03A8 */ addiu  $t9, $zero, 0x1D9
/* 03AC */ addiu  $t8, $t8, %lo(data_D4)
/* 03B0 */ sw     $t8, 0x14($sp)
/* 03B4 */ sw     $t9, 0x18($sp)
/* 03B8 */ sw     $t7, 0x10($sp)
/* 03BC */ sw     $zero, 0x1C($sp)
/* 03C0 */ lw     $t4, 0x0($t3)
/* 03C4 */ lw     $a3, GOT_data($gp)
/* 03C8 */ addiu  $a0, $sp, 0x348
/* 03CC */ lw     $t9, 0x8($t4)  # gDLL_modgfx[1]
/* 03D0 */ or     $a1, $zero, $zero
/* 03D4 */ addiu  $a2, $zero, 0x15
/* 03D8 */ jalr   $t9
/* 03DC */ addiu  $a3, $a3, %lo(data_0)
/* 03E0 */ lw     $gp, 0x28($sp)
/* 03E4 */ lw     $ra, 0x2C($sp)
/* 03E8 */ addiu  $sp, $sp, 0x3A8
/* 03EC */ jr     $ra
/* 03F0 */ nop
/* 03F4 */ nop
/* 03F8 */ nop
/* 03FC */ nop

dll_rodata
ro_0:
    .word 0x3D0F5C29  # 0.035f
ro_4:
    .word 0xBEE66666  # -0.45f
ro_8:
    .word 0x3D0F5C29  # 0.035f
ro_C:
    .word 0x3EE66666  # 0.45f

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000362
    .word 0x000001F4
    .word 0x0000000B
    .word 0x03620000
    .word 0xFE0C0000
    .word 0x00160000
    .word 0x0000FC18
    .word 0x00000020
    .word 0xFC9E0000
    .word 0xFE0C0000
    .word 0x0016FC9E
    .word 0x000001F4
    .word 0x0000000B
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000000
    .word 0x01F403E8
    .word 0x000F0000
    .word 0x036201F4
    .word 0x01F4000F
    .word 0x000B0362
    .word 0x01F4FE0C
    .word 0x000F0016
    .word 0x000001F4
    .word 0xFC18000F
    .word 0x0020FC9E
    .word 0x01F4FE0C
    .word 0x000F0016
    .word 0xFC9E01F4
    .word 0x01F4000F
    .word 0x000B0000
    .word 0x01F403E8
    .word 0x000F0000
    .word 0x000003E8
    .word 0x03E8001F
    .word 0x00000362
    .word 0x03E801F4
    .word 0x001F000B
    .word 0x036203E8
    .word 0xFE0C001F
    .word 0x00160000
    .word 0x03E8FC18
    .word 0x001F0020
    .word 0xFC9E03E8
    .word 0xFE0C001F
    .word 0x0016FC9E
    .word 0x03E801F4
    .word 0x001F000B
    .word 0x000003E8
    .word 0x03E8001F
    .word 0x00000000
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
