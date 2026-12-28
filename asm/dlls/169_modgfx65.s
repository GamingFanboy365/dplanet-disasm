# DLL 169 (id 0x1041): modgfx65 (effect script for modgfx (DLL 14))
# text 0x400, rodata 0x10, data 0x90, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx65_ctor
dll_dtor   modgfx65_dtor
dll_export modgfx65_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx65_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx65_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx65_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# same code as modgfx60_start: as modgfx58 (fan of white streaks), but drawn without depth test (flag 0x10)
# export 0
glabel modgfx65_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3A8
/* 0028 */ lui    $at, 0x3F80
/* 002C */ sw     $s0, 0x24($sp)
/* 0030 */ mtc1   $at, $f14
/* 0034 */ or     $s0, $a1, $zero
/* 0038 */ sw     $ra, 0x2C($sp)
/* 003C */ sw     $gp, 0x28($sp)
/* 0040 */ sw     $a0, 0x3A8($sp)
/* 0044 */ sw     $a3, 0x3B4($sp)
/* 0048 */ lw     $t6, 0x3BC($sp)
/* 004C */ mtc1   $zero, $f0
/* 0050 */ mov.s  $f12, $f14
/* 0054 */ beqz   $t6, .L60
/* 0058 */ addiu  $t1, $zero, 0x1
/* 005C */ lwc1   $f12, 0x0($t6)
.L60:
/* 0060 */ lw     $t3, GOT_data($gp)
/* 0064 */ lw     $t8, GOT_data($gp)
/* 0068 */ addiu  $t7, $zero, 0x5
/* 006C */ addiu  $t9, $zero, 0x4
/* 0070 */ addiu  $t4, $zero, 0x4
/* 0074 */ addiu  $t3, $t3, %lo(data_54)
/* 0078 */ addiu  $t8, $t8, %lo(data_70)
/* 007C */ sb     $zero, 0x5E($sp)
/* 0080 */ sh     $t7, 0x5C($sp)
/* 0084 */ sw     $t8, 0x58($sp)
/* 0088 */ sw     $t9, 0x48($sp)
/* 008C */ swc1   $f0, 0x4C($sp)
/* 0090 */ swc1   $f0, 0x50($sp)
/* 0094 */ swc1   $f0, 0x54($sp)
/* 0098 */ sb     $zero, 0x76($sp)
/* 009C */ sh     $t1, 0x74($sp)
/* 00A0 */ sw     $t3, 0x70($sp)
/* 00A4 */ bne    $s0, $t1, .LBC
/* 00A8 */ sw     $t4, 0x60($sp)
/* 00AC */ lui    $at, 0x431B
/* 00B0 */ mtc1   $at, $f4
/* 00B4 */ b      .LCC
/* 00B8 */ swc1   $f4, 0x64($sp)
.LBC:
/* 00BC */ lui    $at, 0x425C
/* 00C0 */ mtc1   $at, $f6
/* 00C4 */ nop
/* 00C8 */ swc1   $f6, 0x64($sp)
.LCC:
/* 00CC */ lw     $a0, GOT_data($gp)
/* 00D0 */ swc1   $f0, 0x68($sp)
/* 00D4 */ swc1   $f0, 0x6C($sp)
/* 00D8 */ addiu  $v0, $sp, 0x78
/* 00DC */ addiu  $v1, $zero, 0x6
/* 00E0 */ addiu  $a1, $zero, 0x2
/* 00E4 */ addiu  $a0, $a0, %lo(data_64)
/* 00E8 */ sb     $zero, 0x16($v0)
/* 00EC */ sh     $v1, 0x14($v0)
/* 00F0 */ sw     $a0, 0x10($v0)
/* 00F4 */ bne    $s0, $t1, .L118
/* 00F8 */ sw     $a1, 0x0($v0)
/* 00FC */ lw     $at, GOT_ro($gp)
/* 0100 */ lwc1   $f8, %lo(ro_0)($at)
/* 0104 */ mul.s  $f2, $f8, $f12
/* 0108 */ swc1   $f2, 0x4($v0)
/* 010C */ swc1   $f2, 0x8($v0)
/* 0110 */ b      .L130
/* 0114 */ swc1   $f2, 0xC($v0)
.L118:
/* 0118 */ lw     $at, GOT_ro($gp)
/* 011C */ lwc1   $f10, %lo(ro_4)($at)
/* 0120 */ mul.s  $f2, $f10, $f12
/* 0124 */ swc1   $f2, 0x4($v0)
/* 0128 */ swc1   $f2, 0x8($v0)
/* 012C */ swc1   $f2, 0xC($v0)
.L130:
/* 0130 */ lui    $at, 0xBF00
/* 0134 */ mtc1   $at, $f2
/* 0138 */ lui    $at, 0x4080
/* 013C */ mtc1   $at, $f12
/* 0140 */ lui    $at, 0x41C8
/* 0144 */ mtc1   $at, $f16
/* 0148 */ lui    $at, 0x4100
/* 014C */ swc1   $f12, 0x34($v0)
/* 0150 */ swc1   $f12, 0x38($v0)
/* 0154 */ mtc1   $at, $f12
/* 0158 */ sw     $a1, 0x30($v0)
/* 015C */ sw     $a1, 0x60($v0)
/* 0160 */ lui    $at, 0x4000
/* 0164 */ mtc1   $at, $f18
/* 0168 */ addiu  $a1, $sp, 0x48
/* 016C */ addiu  $v0, $v0, 0xA8
/* 0170 */ subu   $t8, $v0, $a1
/* 0174 */ addiu  $at, $zero, 0x18
/* 0178 */ div    $zero, $t8, $at
/* 017C */ addiu  $a3, $zero, 0x1
/* 0180 */ addiu  $t0, $zero, 0x4000
/* 0184 */ sb     $a3, -0x7A($v0)
/* 0188 */ sb     $a3, -0x62($v0)
/* 018C */ addiu  $t2, $zero, 0x2
/* 0190 */ addiu  $a3, $zero, 0x3
/* 0194 */ sh     $v1, -0x7C($v0)
/* 0198 */ sw     $a0, -0x80($v0)
/* 019C */ sh     $v1, -0x64($v0)
/* 01A0 */ sw     $a0, -0x68($v0)
/* 01A4 */ sh     $v1, -0x4C($v0)
/* 01A8 */ sw     $a0, -0x50($v0)
/* 01AC */ sh     $v1, -0x34($v0)
/* 01B0 */ sw     $a0, -0x38($v0)
/* 01B4 */ sh     $v1, -0x1C($v0)
/* 01B8 */ sw     $a0, -0x20($v0)
/* 01BC */ addiu  $t5, $zero, 0x4
/* 01C0 */ sw     $t0, -0x90($v0)
/* 01C4 */ swc1   $f14, -0x88($v0)
/* 01C8 */ swc1   $f0, -0x84($v0)
/* 01CC */ sb     $t2, -0x4A($v0)
/* 01D0 */ sw     $t0, -0x60($v0)
/* 01D4 */ swc1   $f14, -0x58($v0)
/* 01D8 */ swc1   $f0, -0x54($v0)
/* 01DC */ sb     $t2, -0x32($v0)
/* 01E0 */ swc1   $f14, -0x3C($v0)
/* 01E4 */ sb     $a3, -0x1A($v0)
/* 01E8 */ sw     $t0, -0x30($v0)
/* 01EC */ swc1   $f14, -0x28($v0)
/* 01F0 */ swc1   $f0, -0x24($v0)
/* 01F4 */ sb     $a3, -0x2($v0)
/* 01F8 */ sh     $t1, -0x4($v0)
/* 01FC */ sw     $t3, -0x8($v0)
/* 0200 */ sw     $t5, -0x18($v0)
/* 0204 */ swc1   $f0, -0x14($v0)
/* 0208 */ swc1   $f0, -0x10($v0)
/* 020C */ swc1   $f0, -0xC($v0)
/* 0210 */ swc1   $f2, -0x8C($v0)
/* 0214 */ swc1   $f2, -0x5C($v0)
/* 0218 */ swc1   $f2, -0x2C($v0)
/* 021C */ swc1   $f16, -0x6C($v0)
/* 0220 */ swc1   $f12, -0x44($v0)
/* 0224 */ swc1   $f12, -0x40($v0)
/* 0228 */ lw     $t6, 0x3A8($sp)
/* 022C */ lw     $a0, GOT_data($gp)
/* 0230 */ mflo   $t9
/* 0234 */ sh     $s0, 0x38C($sp)
/* 0238 */ addiu  $t7, $zero, 0x6
/* 023C */ sb     $zero, 0x3A0($sp)
/* 0240 */ swc1   $f0, 0x374($sp)
/* 0244 */ swc1   $f0, 0x378($sp)
/* 0248 */ swc1   $f0, 0x37C($sp)
/* 024C */ swc1   $f0, 0x368($sp)
/* 0250 */ swc1   $f0, 0x36C($sp)
/* 0254 */ swc1   $f0, 0x370($sp)
/* 0258 */ sw     $t1, 0x388($sp)
/* 025C */ sw     $zero, 0x384($sp)
/* 0260 */ sb     $t7, 0x3A1($sp)
/* 0264 */ sb     $zero, 0x3A2($sp)
/* 0268 */ sb     $zero, 0x3A3($sp)
/* 026C */ sb     $t9, 0x3A5($sp)
/* 0270 */ addiu  $s0, $sp, 0x348
/* 0274 */ or     $v1, $zero, $zero
/* 0278 */ swc1   $f18, 0x380($sp)
/* 027C */ sw     $t6, 0x34C($sp)
/* 0280 */ addiu  $a0, $a0, %lo(data_7C)
.L284:
/* 0284 */ sll    $v0, $v1, 1
/* 0288 */ addiu  $v1, $v1, 0x1
/* 028C */ sll    $t7, $v1, 16
/* 0290 */ addu   $t4, $a0, $v0
/* 0294 */ lh     $t5, 0x0($t4)
/* 0298 */ sra    $v1, $t7, 16
/* 029C */ slti   $at, $v1, 0x7
/* 02A0 */ addu   $t6, $s0, $v0
/* 02A4 */ bnez   $at, .L284
/* 02A8 */ sh     $t5, 0x46($t6)
/* 02AC */ lw     $v0, 0x3B4($sp)
/* 02B0 */ lui    $at, 0x400
/* 02B4 */ ori    $at, $at, 0x410
/* 02B8 */ or     $t9, $v0, $at
/* 02BC */ andi   $t4, $t9, 0x1
/* 02C0 */ sw     $a1, 0x348($sp)
/* 02C4 */ beqz   $t4, .L39C
/* 02C8 */ sw     $t9, 0x39C($sp)
/* 02CC */ lw     $t5, 0x34C($sp)
/* 02D0 */ beqz   $t5, .L32C
/* 02D4 */ or     $v0, $t5, $zero
/* 02D8 */ beqz   $a2, .L32C
/* 02DC */ nop
/* 02E0 */ lwc1   $f4, 0x18($t5)
/* 02E4 */ lwc1   $f6, 0xC($a2)
/* 02E8 */ lwc1   $f10, 0x374($sp)
/* 02EC */ add.s  $f8, $f4, $f6
/* 02F0 */ add.s  $f16, $f10, $f8
/* 02F4 */ lwc1   $f10, 0x378($sp)
/* 02F8 */ swc1   $f16, 0x374($sp)
/* 02FC */ lwc1   $f4, 0x10($a2)
/* 0300 */ lwc1   $f18, 0x1C($t5)
/* 0304 */ add.s  $f6, $f18, $f4
/* 0308 */ add.s  $f8, $f10, $f6
/* 030C */ lwc1   $f10, 0x37C($sp)
/* 0310 */ swc1   $f8, 0x378($sp)
/* 0314 */ lwc1   $f18, 0x14($a2)
/* 0318 */ lwc1   $f16, 0x20($t5)
/* 031C */ add.s  $f4, $f16, $f18
/* 0320 */ add.s  $f6, $f10, $f4
/* 0324 */ b      .L39C
/* 0328 */ swc1   $f6, 0x37C($sp)
.L32C:
/* 032C */ beqz   $v0, .L368
/* 0330 */ lw     $t6, 0x34C($sp)
/* 0334 */ lwc1   $f8, 0x374($sp)
/* 0338 */ lwc1   $f16, 0x18($t6)
/* 033C */ lwc1   $f10, 0x378($sp)
/* 0340 */ add.s  $f18, $f8, $f16
/* 0344 */ lwc1   $f8, 0x37C($sp)
/* 0348 */ swc1   $f18, 0x374($sp)
/* 034C */ lwc1   $f4, 0x1C($t6)
/* 0350 */ add.s  $f6, $f10, $f4
/* 0354 */ swc1   $f6, 0x378($sp)
/* 0358 */ lwc1   $f16, 0x20($t6)
/* 035C */ add.s  $f18, $f8, $f16
/* 0360 */ b      .L39C
/* 0364 */ swc1   $f18, 0x37C($sp)
.L368:
/* 0368 */ beqz   $a2, .L39C
/* 036C */ lwc1   $f10, 0x374($sp)
/* 0370 */ lwc1   $f4, 0xC($a2)
/* 0374 */ lwc1   $f8, 0x378($sp)
/* 0378 */ add.s  $f6, $f10, $f4
/* 037C */ lwc1   $f10, 0x37C($sp)
/* 0380 */ swc1   $f6, 0x374($sp)
/* 0384 */ lwc1   $f16, 0x10($a2)
/* 0388 */ add.s  $f18, $f8, $f16
/* 038C */ swc1   $f18, 0x378($sp)
/* 0390 */ lwc1   $f4, 0x14($a2)
/* 0394 */ add.s  $f6, $f10, $f4
/* 0398 */ swc1   $f6, 0x37C($sp)
.L39C:
/* 039C */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 03A0 */ lw     $t8, GOT_data($gp)
/* 03A4 */ addiu  $t7, $zero, 0x4
/* 03A8 */ lw     $t4, 0x0($t4)
/* 03AC */ addiu  $t9, $zero, 0x3C
/* 03B0 */ addiu  $t8, $t8, %lo(data_3C)
/* 03B4 */ sw     $t8, 0x14($sp)
/* 03B8 */ sw     $t9, 0x18($sp)
/* 03BC */ sw     $t7, 0x10($sp)
/* 03C0 */ sw     $zero, 0x1C($sp)
/* 03C4 */ lw     $t5, 0x0($t4)
/* 03C8 */ lw     $a3, GOT_data($gp)
/* 03CC */ or     $a0, $s0, $zero
/* 03D0 */ lw     $t9, 0x8($t5)  # gDLL_modgfx[1]
/* 03D4 */ or     $a1, $zero, $zero
/* 03D8 */ addiu  $a2, $zero, 0x6
/* 03DC */ jalr   $t9
/* 03E0 */ addiu  $a3, $a3, %lo(data_0)
/* 03E4 */ lw     $gp, 0x28($sp)
/* 03E8 */ lw     $ra, 0x2C($sp)
/* 03EC */ lw     $s0, 0x24($sp)
/* 03F0 */ addiu  $sp, $sp, 0x3A8
/* 03F4 */ jr     $ra
/* 03F8 */ nop
/* 03FC */ nop

dll_rodata
ro_0:
    .word 0x3E19999A  # 0.15f
ro_4:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFF1A0000
    .word 0x00000000
    .word 0x000F0000
    .word 0x00000000
    .word 0x007F000F
    .word 0x00E60000
    .word 0x000000FF
    .word 0x000FFF1A
    .word 0x000003E8
    .word 0x00000000
    .word 0x00000000
    .word 0x03E8007F
    .word 0x000000E6
    .word 0x000003E8
    .word 0x00FF0000
data_3C:
    .word 0x00000004
    .word 0x00030000
    .word 0x00010004
    .word 0x00010002
    .word 0x00040002
    .word 0x00050004
data_54:
    .word 0x00010000
    .word 0x00040000
    .word 0x00000002
    .word 0x00030005
data_64:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
data_70:
    .word 0x00000002
    .word 0x00030004
    .word 0x00050000
data_7C:
    .word 0x00000006
    .word 0x0014001A
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
