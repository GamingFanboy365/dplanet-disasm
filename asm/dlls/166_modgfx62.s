# DLL 166 (id 0x103E): modgfx62 (effect script for modgfx (DLL 14))
# text 0x3B0, rodata 0x10, data 0x210, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx62_ctor
dll_dtor   modgfx62_dtor
dll_export modgfx62_start  # 0
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import mathRnd, 0x14
got_import gDLL_modgfx, 0x18
dll_gp_relocs
    .word modgfx62_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx62_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx62_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ember column 2520 high of random width; not started once game bit 0x63C is set
# export 0
glabel modgfx62_start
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
/* 0040 */ lw     $t9, GOT_bitTableGet($gp)
/* 0044 */ addiu  $a0, $zero, 0x63C
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ beqz   $v0, .L60
/* 0054 */ lw     $gp, 0x28($sp)
/* 0058 */ b      .L398
/* 005C */ addiu  $v0, $zero, -0x1
.L60:
/* 0060 */ addiu  $t9, $zero, 0x2
/* 0064 */ lw     $v1, GOT_data($gp)
/* 0068 */ mtc1   $zero, $f0
/* 006C */ sw     $t9, 0x60($sp)
/* 0070 */ lw     $t9, GOT_bitTableGet($gp)
/* 0074 */ addiu  $t6, $zero, 0x15
/* 0078 */ addiu  $t7, $zero, 0x4
/* 007C */ addiu  $t8, $zero, 0x15
/* 0080 */ addiu  $v1, $v1, %lo(data_1B0)
/* 0084 */ sb     $zero, 0x5E($sp)
/* 0088 */ sh     $t6, 0x5C($sp)
/* 008C */ sw     $v1, 0x58($sp)
/* 0090 */ sw     $t7, 0x48($sp)
/* 0094 */ sb     $zero, 0x76($sp)
/* 0098 */ sh     $t8, 0x74($sp)
/* 009C */ sw     $v1, 0x70($sp)
/* 00A0 */ addiu  $a0, $zero, 0x4E9
/* 00A4 */ swc1   $f0, 0x4C($sp)
/* 00A8 */ swc1   $f0, 0x50($sp)
/* 00AC */ jalr   $t9
/* 00B0 */ swc1   $f0, 0x54($sp)
/* 00B4 */ lw     $gp, 0x28($sp)
/* 00B8 */ mtc1   $zero, $f0
/* 00BC */ lw     $v1, GOT_data($gp)
/* 00C0 */ beqz   $v0, .LD8
/* 00C4 */ addiu  $v1, $v1, %lo(data_1B0)
/* 00C8 */ lw     $at, GOT_ro($gp)
/* 00CC */ lwc1   $f4, %lo(ro_0)($at)
/* 00D0 */ b      .L114
/* 00D4 */ swc1   $f4, 0x64($sp)
.LD8:
/* 00D8 */ lw     $t9, GOT_mathRnd($gp)
/* 00DC */ addiu  $a0, $zero, 0x5
/* 00E0 */ addiu  $a1, $zero, 0xA
/* 00E4 */ jalr   $t9
/* 00E8 */ nop
/* 00EC */ lw     $gp, 0x28($sp)
/* 00F0 */ mtc1   $v0, $f6
/* 00F4 */ mtc1   $zero, $f0
/* 00F8 */ lw     $at, GOT_ro($gp)
/* 00FC */ cvt.s.w $f8, $f6
/* 0100 */ lw     $v1, GOT_data($gp)
/* 0104 */ lwc1   $f10, %lo(ro_4)($at)
/* 0108 */ addiu  $v1, $v1, %lo(data_1B0)
/* 010C */ mul.s  $f16, $f8, $f10
/* 0110 */ swc1   $f16, 0x64($sp)
.L114:
/* 0114 */ lui    $at, 0x4080
/* 0118 */ mtc1   $at, $f2
/* 011C */ lui    $at, 0x4128
/* 0120 */ mtc1   $at, $f18
/* 0124 */ lui    $at, 0x3F80
/* 0128 */ addiu  $a2, $zero, 0x4000
/* 012C */ mtc1   $at, $f6
/* 0130 */ lui    $at, 0x437F
/* 0134 */ sw     $a2, 0xA8($sp)
/* 0138 */ sw     $a2, 0xD8($sp)
/* 013C */ mtc1   $at, $f8
/* 0140 */ addiu  $a2, $sp, 0x48
/* 0144 */ addiu  $v0, $sp, 0xF0
/* 0148 */ subu   $t9, $v0, $a2
/* 014C */ addiu  $at, $zero, 0x18
/* 0150 */ div    $zero, $t9, $at
/* 0154 */ lw     $t2, GOT_data($gp)
/* 0158 */ lw     $t4, 0x3A8($sp)
/* 015C */ addiu  $a0, $zero, 0x15
/* 0160 */ addiu  $a1, $zero, 0x1
/* 0164 */ addiu  $t6, $zero, 0x2
/* 0168 */ addiu  $t3, $zero, 0x2
/* 016C */ sw     $t6, 0x388($sp)
/* 0170 */ addiu  $t2, $t2, %lo(data_164)
/* 0174 */ lw     $t6, GOT_data($gp)
/* 0178 */ sw     $t2, 0x88($sp)
/* 017C */ sw     $t3, 0x78($sp)
/* 0180 */ sw     $t4, 0x34C($sp)
/* 0184 */ lw     $t4, GOT_data($gp)
/* 0188 */ lw     $t3, GOT_data($gp)
/* 018C */ lw     $t2, GOT_data($gp)
/* 0190 */ sb     $a1, 0x8E($sp)
/* 0194 */ sb     $a1, 0xA6($sp)
/* 0198 */ sb     $a1, 0xBE($sp)
/* 019C */ lw     $t5, 0x3AC($sp)
/* 01A0 */ sh     $a0, 0xA4($sp)
/* 01A4 */ sh     $a0, 0xBC($sp)
/* 01A8 */ sh     $a0, 0xD4($sp)
/* 01AC */ sh     $a0, 0xEC($sp)
/* 01B0 */ addiu  $a1, $zero, 0x3
/* 01B4 */ addiu  $t1, $zero, 0x7
/* 01B8 */ sw     $v1, 0xA0($sp)
/* 01BC */ sw     $v1, 0xB8($sp)
/* 01C0 */ sw     $v1, 0xD0($sp)
/* 01C4 */ sw     $v1, 0xE8($sp)
/* 01C8 */ sll    $a0, $a1, 1
/* 01CC */ addiu  $t6, $t6, %lo(data_1F8)
/* 01D0 */ lwc1   $f4, 0x64($sp)
/* 01D4 */ lh     $t4, %lo(data_1FC)($t4)
/* 01D8 */ lh     $t3, %lo(data_1F8+2)($t3)
/* 01DC */ lh     $t2, %lo(data_1F8)($t2)
/* 01E0 */ sh     $t1, 0x8C($sp)
/* 01E4 */ addu   $v1, $a0, $t6
/* 01E8 */ addiu  $t0, $zero, 0x4
/* 01EC */ addiu  $a3, $zero, 0x2
/* 01F0 */ addiu  $t7, $zero, 0x7
/* 01F4 */ addiu  $t8, $zero, 0xE
/* 01F8 */ mflo   $t1
/* 01FC */ sh     $t5, 0x38C($sp)
/* 0200 */ sw     $t7, 0x384($sp)
/* 0204 */ sb     $t8, 0x3A1($sp)
/* 0208 */ sb     $t1, 0x3A5($sp)
/* 020C */ addiu  $t5, $sp, 0x348
/* 0210 */ sw     $t0, 0x90($sp)
/* 0214 */ swc1   $f0, 0x98($sp)
/* 0218 */ swc1   $f0, 0x9C($sp)
/* 021C */ swc1   $f0, 0xAC($sp)
/* 0220 */ swc1   $f0, 0xB4($sp)
/* 0224 */ sb     $a3, 0xD6($sp)
/* 0228 */ sw     $t0, 0xC0($sp)
/* 022C */ swc1   $f0, 0xC4($sp)
/* 0230 */ swc1   $f0, 0xC8($sp)
/* 0234 */ swc1   $f0, 0xCC($sp)
/* 0238 */ sb     $a3, 0xEE($sp)
/* 023C */ swc1   $f0, 0xDC($sp)
/* 0240 */ swc1   $f0, 0xE4($sp)
/* 0244 */ sb     $zero, 0x3A0($sp)
/* 0248 */ swc1   $f0, 0x374($sp)
/* 024C */ swc1   $f0, 0x378($sp)
/* 0250 */ swc1   $f0, 0x37C($sp)
/* 0254 */ swc1   $f0, 0x368($sp)
/* 0258 */ swc1   $f0, 0x36C($sp)
/* 025C */ swc1   $f0, 0x370($sp)
/* 0260 */ sb     $zero, 0x3A2($sp)
/* 0264 */ sb     $zero, 0x3A3($sp)
/* 0268 */ addu   $v0, $a0, $t5
/* 026C */ swc1   $f2, 0x7C($sp)
/* 0270 */ swc1   $f2, 0x84($sp)
/* 0274 */ swc1   $f2, 0xB0($sp)
/* 0278 */ swc1   $f2, 0xE0($sp)
/* 027C */ swc1   $f2, 0x380($sp)
/* 0280 */ swc1   $f18, 0x68($sp)
/* 0284 */ swc1   $f6, 0x80($sp)
/* 0288 */ swc1   $f8, 0x94($sp)
/* 028C */ swc1   $f4, 0x6C($sp)
/* 0290 */ sh     $t4, 0x392($sp)
/* 0294 */ sh     $t3, 0x390($sp)
/* 0298 */ sh     $t2, 0x38E($sp)
/* 029C */ lh     $t1, 0x6($v1)
/* 02A0 */ lh     $t8, 0x2($v1)
/* 02A4 */ lh     $t7, 0x0($v1)
/* 02A8 */ lh     $t9, 0x4($v1)
/* 02AC */ sh     $t1, 0x4C($v0)
/* 02B0 */ sh     $t8, 0x48($v0)
/* 02B4 */ sh     $t7, 0x46($v0)
/* 02B8 */ sh     $t9, 0x4A($v0)
/* 02BC */ lw     $v0, 0x3B4($sp)
/* 02C0 */ lui    $at, 0xC01
/* 02C4 */ ori    $at, $at, 0x4C0
/* 02C8 */ or     $t2, $v0, $at
/* 02CC */ andi   $t3, $t2, 0x1
/* 02D0 */ sw     $a2, 0x348($sp)
/* 02D4 */ beqz   $t3, .L34C
/* 02D8 */ sw     $t2, 0x39C($sp)
/* 02DC */ lw     $t4, 0x34C($sp)
/* 02E0 */ lwc1   $f10, 0x374($sp)
/* 02E4 */ lw     $v0, 0x3B0($sp)
/* 02E8 */ beqz   $t4, .L320
/* 02EC */ lwc1   $f4, 0x374($sp)
/* 02F0 */ lwc1   $f16, 0xC($t4)
/* 02F4 */ lwc1   $f4, 0x378($sp)
/* 02F8 */ add.s  $f18, $f10, $f16
/* 02FC */ lwc1   $f10, 0x37C($sp)
/* 0300 */ swc1   $f18, 0x374($sp)
/* 0304 */ lwc1   $f6, 0x10($t4)
/* 0308 */ add.s  $f8, $f4, $f6
/* 030C */ swc1   $f8, 0x378($sp)
/* 0310 */ lwc1   $f16, 0x14($t4)
/* 0314 */ add.s  $f18, $f10, $f16
/* 0318 */ b      .L34C
/* 031C */ swc1   $f18, 0x37C($sp)
.L320:
/* 0320 */ lwc1   $f6, 0xC($v0)
/* 0324 */ lwc1   $f10, 0x378($sp)
/* 0328 */ add.s  $f8, $f4, $f6
/* 032C */ lwc1   $f4, 0x37C($sp)
/* 0330 */ swc1   $f8, 0x374($sp)
/* 0334 */ lwc1   $f16, 0x10($v0)
/* 0338 */ add.s  $f18, $f10, $f16
/* 033C */ swc1   $f18, 0x378($sp)
/* 0340 */ lwc1   $f6, 0x14($v0)
/* 0344 */ add.s  $f8, $f4, $f6
/* 0348 */ swc1   $f8, 0x37C($sp)
.L34C:
/* 034C */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0350 */ lw     $t6, GOT_data($gp)
/* 0354 */ addiu  $t5, $zero, 0x18
/* 0358 */ lw     $t8, 0x0($t8)
/* 035C */ addiu  $t7, $zero, 0x89
/* 0360 */ addiu  $t6, $t6, %lo(data_D4)
/* 0364 */ sw     $t6, 0x14($sp)
/* 0368 */ sw     $t7, 0x18($sp)
/* 036C */ sw     $t5, 0x10($sp)
/* 0370 */ sw     $zero, 0x1C($sp)
/* 0374 */ lw     $t9, 0x0($t8)
/* 0378 */ lw     $a3, GOT_data($gp)
/* 037C */ addiu  $a0, $sp, 0x348
/* 0380 */ lw     $t9, 0x8($t9)  # gDLL_modgfx[1]
/* 0384 */ or     $a1, $zero, $zero
/* 0388 */ addiu  $a2, $zero, 0x15
/* 038C */ jalr   $t9
/* 0390 */ addiu  $a3, $a3, %lo(data_0)
/* 0394 */ lw     $gp, 0x28($sp)
.L398:
/* 0398 */ lw     $ra, 0x2C($sp)
/* 039C */ addiu  $sp, $sp, 0x3A8
/* 03A0 */ jr     $ra
/* 03A4 */ nop
/* 03A8 */ nop
/* 03AC */ nop

dll_rodata
ro_0:
    .word 0x3E19999A  # 0.15f
ro_4:
    .word 0x3CF5C28F  # 0.03f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x03E80000
    .word 0x00FF0362
    .word 0x000001F4
    .word 0x000B00FF
    .word 0x03620000
    .word 0xFE0C0016
    .word 0x00FF0000
    .word 0x0000FC18
    .word 0x002000FF
    .word 0xFC9E0000
    .word 0xFE0C0016
    .word 0x00FFFC9E
    .word 0x000001F4
    .word 0x000B00FF
    .word 0x00000000
    .word 0x03E80000
    .word 0x00FF0000
    .word 0x0BB803E8
    .word 0x0000007F
    .word 0x03620BB8
    .word 0x01F4000B
    .word 0x007F0362
    .word 0x0BB8FE0C
    .word 0x0016007F
    .word 0x00000BB8
    .word 0xFC180020
    .word 0x007FFC9E
    .word 0x0BB8FE0C
    .word 0x0016007F
    .word 0xFC9E0BB8
    .word 0x01F4000B
    .word 0x007F0000
    .word 0x0BB803E8
    .word 0x0000007F
    .word 0x00001770
    .word 0x03E80000
    .word 0x00000362
    .word 0x177001F4
    .word 0x000B0000
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x00000000
    .word 0x1770FC18
    .word 0x00200000
    .word 0xFC9E1770
    .word 0xFE0C0016
    .word 0x0000FC9E
    .word 0x177001F4
    .word 0x000B0000
    .word 0x00001770
    .word 0x03E80000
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
data_164:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060000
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
    .word 0x00320000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
