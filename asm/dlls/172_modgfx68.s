# DLL 172 (id 0x1044): modgfx68 (effect script for modgfx (DLL 14))
# text 0x470, rodata 0x10, data 0x220, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx68_ctor
dll_dtor   modgfx68_dtor
dll_export modgfx68_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx68_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx68_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx68_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# tall tube of light-blue streaks, 580 high, for 1300 ticks; variant 1 collapses to the ground in 70
# export 0
glabel modgfx68_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ lw     $at, GOT_ro($gp)
/* 0028 */ addiu  $sp, $sp, -0x3B0
/* 002C */ lw     $v1, GOT_data($gp)
/* 0030 */ lwc1   $f2, %lo(ro_0)($at)
/* 0034 */ lui    $at, 0x4000
/* 0038 */ sw     $s1, 0x2C($sp)
/* 003C */ sw     $s0, 0x28($sp)
/* 0040 */ mtc1   $at, $f12
/* 0044 */ mtc1   $zero, $f0
/* 0048 */ or     $s0, $a1, $zero
/* 004C */ or     $s1, $a2, $zero
/* 0050 */ sw     $ra, 0x34($sp)
/* 0054 */ sw     $gp, 0x30($sp)
/* 0058 */ sw     $a0, 0x3B0($sp)
/* 005C */ sw     $a3, 0x3BC($sp)
/* 0060 */ addiu  $t0, $zero, 0x1
/* 0064 */ addiu  $v1, $v1, %lo(data_1B0)
/* 0068 */ addiu  $t6, $zero, 0x15
/* 006C */ addiu  $t7, $zero, 0x4
/* 0070 */ addiu  $t8, $zero, 0x15
/* 0074 */ addiu  $t9, $zero, 0x2
/* 0078 */ sb     $zero, 0x66($sp)
/* 007C */ sh     $t6, 0x64($sp)
/* 0080 */ sw     $v1, 0x60($sp)
/* 0084 */ sw     $t7, 0x50($sp)
/* 0088 */ swc1   $f0, 0x54($sp)
/* 008C */ swc1   $f0, 0x58($sp)
/* 0090 */ swc1   $f0, 0x5C($sp)
/* 0094 */ sb     $zero, 0x7E($sp)
/* 0098 */ sh     $t8, 0x7C($sp)
/* 009C */ sw     $v1, 0x78($sp)
/* 00A0 */ sw     $t9, 0x68($sp)
/* 00A4 */ swc1   $f2, 0x6C($sp)
/* 00A8 */ swc1   $f12, 0x70($sp)
/* 00AC */ swc1   $f2, 0x74($sp)
/* 00B0 */ beq    $s0, $t0, .LDC
/* 00B4 */ addiu  $v0, $sp, 0x80
/* 00B8 */ lui    $t4, 0x40
/* 00BC */ sb     $zero, 0x96($sp)
/* 00C0 */ sh     $zero, 0x94($sp)
/* 00C4 */ sw     $zero, 0x90($sp)
/* 00C8 */ sw     $t4, 0x80($sp)
/* 00CC */ swc1   $f0, 0x84($sp)
/* 00D0 */ swc1   $f0, 0x88($sp)
/* 00D4 */ swc1   $f0, 0x8C($sp)
/* 00D8 */ addiu  $v0, $sp, 0x98
.LDC:
/* 00DC */ bne    $s0, $t0, .L138
/* 00E0 */ addiu  $a2, $zero, 0x4000
/* 00E4 */ addiu  $t5, $zero, 0x80
/* 00E8 */ sb     $zero, 0x16($v0)
/* 00EC */ sh     $zero, 0x14($v0)
/* 00F0 */ sw     $zero, 0x10($v0)
/* 00F4 */ sw     $t5, 0x0($v0)
/* 00F8 */ lh     $t6, 0x4($s1)
/* 00FC */ addiu  $v0, $v0, 0x18
/* 0100 */ mtc1   $t6, $f4
/* 0104 */ nop
/* 0108 */ cvt.s.w $f6, $f4
/* 010C */ swc1   $f6, -0x14($v0)
/* 0110 */ lh     $t7, 0x2($s1)
/* 0114 */ mtc1   $t7, $f8
/* 0118 */ nop
/* 011C */ cvt.s.w $f10, $f8
/* 0120 */ swc1   $f10, -0x10($v0)
/* 0124 */ lh     $t8, 0x0($s1)
/* 0128 */ mtc1   $t8, $f16
/* 012C */ nop
/* 0130 */ cvt.s.w $f18, $f16
/* 0134 */ swc1   $f18, -0xC($v0)
.L138:
/* 0138 */ bne    $s0, $t0, .L17C
/* 013C */ addiu  $t1, $zero, 0xE
/* 0140 */ lui    $at, 0x41F0
/* 0144 */ mtc1   $at, $f2
/* 0148 */ addiu  $a0, $zero, 0x15
/* 014C */ addiu  $a1, $zero, 0x1
/* 0150 */ addiu  $t9, $zero, 0x2
/* 0154 */ sb     $a1, 0x16($v0)
/* 0158 */ sh     $a0, 0x14($v0)
/* 015C */ sw     $v1, 0x10($v0)
/* 0160 */ sw     $t9, 0x0($v0)
/* 0164 */ swc1   $f2, 0x4($v0)
/* 0168 */ lwc1   $f4, 0x10($s1)
/* 016C */ swc1   $f2, 0xC($v0)
/* 0170 */ div.s  $f6, $f4, $f2
/* 0174 */ b      .L1B4
/* 0178 */ swc1   $f6, 0x8($v0)
.L17C:
/* 017C */ lui    $at, 0x41F0
/* 0180 */ mtc1   $at, $f2
/* 0184 */ lw     $at, GOT_ro($gp)
/* 0188 */ addiu  $a0, $zero, 0x15
/* 018C */ addiu  $a1, $zero, 0x1
/* 0190 */ addiu  $t4, $zero, 0x2
/* 0194 */ sb     $a1, 0x16($v0)
/* 0198 */ sh     $a0, 0x14($v0)
/* 019C */ sw     $v1, 0x10($v0)
/* 01A0 */ sw     $t4, 0x0($v0)
/* 01A4 */ swc1   $f2, 0x4($v0)
/* 01A8 */ lwc1   $f8, %lo(ro_4)($at)
/* 01AC */ swc1   $f2, 0xC($v0)
/* 01B0 */ swc1   $f8, 0x8($v0)
.L1B4:
/* 01B4 */ lui    $at, 0xC080
/* 01B8 */ mtc1   $at, $f2
/* 01BC */ lw     $t2, GOT_data($gp)
/* 01C0 */ lui    $at, 0x431B
/* 01C4 */ mtc1   $at, $f10
/* 01C8 */ addiu  $t3, $zero, 0x4
/* 01CC */ addiu  $t2, $t2, %lo(data_1DC)
/* 01D0 */ sb     $a1, 0x2E($v0)
/* 01D4 */ sh     $t1, 0x2C($v0)
/* 01D8 */ sw     $t2, 0x28($v0)
/* 01DC */ sw     $t3, 0x18($v0)
/* 01E0 */ swc1   $f0, 0x20($v0)
/* 01E4 */ swc1   $f0, 0x24($v0)
/* 01E8 */ sb     $a1, 0x46($v0)
/* 01EC */ sh     $a0, 0x44($v0)
/* 01F0 */ sw     $v1, 0x40($v0)
/* 01F4 */ sw     $a2, 0x30($v0)
/* 01F8 */ swc1   $f12, 0x34($v0)
/* 01FC */ swc1   $f0, 0x3C($v0)
/* 0200 */ addiu  $v0, $v0, 0x48
/* 0204 */ swc1   $f2, -0x10($v0)
/* 0208 */ beq    $s0, $t0, .L23C
/* 020C */ swc1   $f10, -0x2C($v0)
/* 0210 */ lui    $at, 0xC316
/* 0214 */ mtc1   $at, $f16
/* 0218 */ addiu  $t5, $zero, 0x100
/* 021C */ sb     $a1, 0x16($v0)
/* 0220 */ sh     $zero, 0x14($v0)
/* 0224 */ sw     $zero, 0x10($v0)
/* 0228 */ sw     $t5, 0x0($v0)
/* 022C */ swc1   $f0, 0x4($v0)
/* 0230 */ swc1   $f0, 0x8($v0)
/* 0234 */ addiu  $v0, $v0, 0x18
/* 0238 */ swc1   $f16, -0xC($v0)
.L23C:
/* 023C */ addiu  $a3, $zero, 0x3
/* 0240 */ addiu  $t6, $zero, 0x2
/* 0244 */ sb     $a3, 0x2E($v0)
/* 0248 */ sb     $a3, 0x46($v0)
/* 024C */ sb     $t6, 0x16($v0)
/* 0250 */ addiu  $a3, $sp, 0x50
/* 0254 */ addiu  $v0, $v0, 0x48
/* 0258 */ lui    $at, 0x4080
/* 025C */ mtc1   $at, $f18
/* 0260 */ subu   $t6, $v0, $a3
/* 0264 */ addiu  $at, $zero, 0x18
/* 0268 */ div    $zero, $t6, $at
/* 026C */ sh     $a0, -0x34($v0)
/* 0270 */ sw     $v1, -0x38($v0)
/* 0274 */ sw     $a2, -0x48($v0)
/* 0278 */ sh     $a0, -0x1C($v0)
/* 027C */ sw     $v1, -0x20($v0)
/* 0280 */ sw     $a2, -0x30($v0)
/* 0284 */ sb     $a1, 0x16($v0)
/* 0288 */ swc1   $f12, -0x44($v0)
/* 028C */ swc1   $f2, -0x40($v0)
/* 0290 */ swc1   $f0, -0x3C($v0)
/* 0294 */ swc1   $f12, -0x2C($v0)
/* 0298 */ swc1   $f2, -0x28($v0)
/* 029C */ swc1   $f0, -0x24($v0)
/* 02A0 */ sh     $t1, -0x4($v0)
/* 02A4 */ sw     $t2, -0x8($v0)
/* 02A8 */ sw     $t3, -0x18($v0)
/* 02AC */ swc1   $f0, -0x14($v0)
/* 02B0 */ swc1   $f0, -0x10($v0)
/* 02B4 */ swc1   $f0, -0xC($v0)
/* 02B8 */ lw     $a2, GOT_data($gp)
/* 02BC */ lw     $t7, 0x3B0($sp)
/* 02C0 */ addiu  $t8, $zero, 0x2
/* 02C4 */ sll    $a1, $s0, 3
/* 02C8 */ sw     $t8, 0x390($sp)
/* 02CC */ subu   $a1, $a1, $s0
/* 02D0 */ sll    $t8, $a1, 1
/* 02D4 */ addiu  $a2, $a2, %lo(data_1F8)
/* 02D8 */ addu   $v0, $a2, $t8
/* 02DC */ sw     $t7, 0x354($sp)
/* 02E0 */ mflo   $t7
/* 02E4 */ addiu  $t9, $zero, 0x7
/* 02E8 */ addiu  $t4, $zero, 0xE
/* 02EC */ addiu  $t5, $zero, 0x1E
/* 02F0 */ sb     $t7, 0x3AD($sp)
/* 02F4 */ addiu  $a0, $zero, 0x3
/* 02F8 */ sw     $t9, 0x38C($sp)
/* 02FC */ sb     $t4, 0x3A9($sp)
/* 0300 */ sb     $t5, 0x3AB($sp)
/* 0304 */ sll    $t7, $a0, 1
/* 0308 */ or     $a1, $t8, $zero
/* 030C */ lh     $t5, 0x4($v0)
/* 0310 */ lh     $t4, 0x2($v0)
/* 0314 */ lh     $t9, 0x0($v0)
/* 0318 */ addu   $t8, $a2, $t7
/* 031C */ sh     $s0, 0x394($sp)
/* 0320 */ addu   $v1, $t8, $a1
/* 0324 */ addiu  $s0, $sp, 0x350
/* 0328 */ sll    $t6, $a0, 1
/* 032C */ addu   $v0, $s0, $t6
/* 0330 */ sh     $t5, 0x39A($sp)
/* 0334 */ sh     $t4, 0x398($sp)
/* 0338 */ sh     $t9, 0x396($sp)
/* 033C */ sb     $zero, 0x3A8($sp)
/* 0340 */ swc1   $f0, 0x37C($sp)
/* 0344 */ swc1   $f0, 0x380($sp)
/* 0348 */ swc1   $f0, 0x384($sp)
/* 034C */ swc1   $f0, 0x370($sp)
/* 0350 */ swc1   $f0, 0x374($sp)
/* 0354 */ swc1   $f0, 0x378($sp)
/* 0358 */ sb     $zero, 0x3AA($sp)
/* 035C */ swc1   $f18, 0x388($sp)
/* 0360 */ lh     $t9, 0x0($v1)
/* 0364 */ lh     $t4, 0x2($v1)
/* 0368 */ lh     $t5, 0x4($v1)
/* 036C */ lh     $t6, 0x6($v1)
/* 0370 */ sh     $t9, 0x46($v0)
/* 0374 */ sh     $t4, 0x48($v0)
/* 0378 */ sh     $t5, 0x4A($v0)
/* 037C */ sh     $t6, 0x4C($v0)
/* 0380 */ lw     $v0, 0x3BC($sp)
/* 0384 */ lui    $at, 0xC01
/* 0388 */ ori    $at, $at, 0x480
/* 038C */ or     $t7, $v0, $at
/* 0390 */ andi   $t8, $t7, 0x1
/* 0394 */ sw     $a3, 0x350($sp)
/* 0398 */ beqz   $t8, .L410
/* 039C */ sw     $t7, 0x3A4($sp)
/* 03A0 */ lw     $t9, 0x354($sp)
/* 03A4 */ lwc1   $f4, 0x37C($sp)
/* 03A8 */ lwc1   $f10, 0x37C($sp)
/* 03AC */ beql   $t9, $zero, .L3E8
/* 03B0 */ lwc1   $f16, 0xC($s1)
/* 03B4 */ lwc1   $f6, 0x18($t9)
/* 03B8 */ lwc1   $f10, 0x380($sp)
/* 03BC */ add.s  $f8, $f4, $f6
/* 03C0 */ lwc1   $f4, 0x384($sp)
/* 03C4 */ swc1   $f8, 0x37C($sp)
/* 03C8 */ lwc1   $f16, 0x1C($t9)
/* 03CC */ add.s  $f18, $f10, $f16
/* 03D0 */ swc1   $f18, 0x380($sp)
/* 03D4 */ lwc1   $f6, 0x20($t9)
/* 03D8 */ add.s  $f8, $f4, $f6
/* 03DC */ b      .L410
/* 03E0 */ swc1   $f8, 0x384($sp)
/* 03E4 */ lwc1   $f16, 0xC($s1)
.L3E8:
/* 03E8 */ lwc1   $f4, 0x380($sp)
/* 03EC */ add.s  $f18, $f10, $f16
/* 03F0 */ lwc1   $f10, 0x384($sp)
/* 03F4 */ swc1   $f18, 0x37C($sp)
/* 03F8 */ lwc1   $f6, 0x10($s1)
/* 03FC */ add.s  $f8, $f4, $f6
/* 0400 */ swc1   $f8, 0x380($sp)
/* 0404 */ lwc1   $f16, 0x14($s1)
/* 0408 */ add.s  $f18, $f10, $f16
/* 040C */ swc1   $f18, 0x384($sp)
.L410:
/* 0410 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0414 */ lw     $t5, GOT_data($gp)
/* 0418 */ addiu  $t4, $zero, 0x18
/* 041C */ lw     $t7, 0x0($t7)
/* 0420 */ addiu  $t6, $zero, 0x154
/* 0424 */ addiu  $t5, $t5, %lo(data_D4)
/* 0428 */ sw     $t5, 0x14($sp)
/* 042C */ sw     $t6, 0x18($sp)
/* 0430 */ sw     $t4, 0x10($sp)
/* 0434 */ sw     $zero, 0x1C($sp)
/* 0438 */ lw     $t8, 0x0($t7)
/* 043C */ lw     $a3, GOT_data($gp)
/* 0440 */ or     $a0, $s0, $zero
/* 0444 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 0448 */ or     $a1, $zero, $zero
/* 044C */ addiu  $a2, $zero, 0x15
/* 0450 */ jalr   $t9
/* 0454 */ addiu  $a3, $a3, %lo(data_0)
/* 0458 */ lw     $gp, 0x30($sp)
/* 045C */ lw     $ra, 0x34($sp)
/* 0460 */ lw     $s0, 0x28($sp)
/* 0464 */ lw     $s1, 0x2C($sp)
/* 0468 */ jr     $ra
/* 046C */ addiu  $sp, $sp, 0x3B0

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3F99999A  # 1.2f
    .word 0x00000000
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
    .word 0xFE0C0016
    .word 0x0000FC9E
    .word 0x000001F4
    .word 0x000B0000
    .word 0x00000000
    .word 0x03E80000
    .word 0x00000000
    .word 0x01F403E8
    .word 0x0000000F
    .word 0x036201F4
    .word 0x01F4000B
    .word 0x000F0362
    .word 0x01F4FE0C
    .word 0x0016000F
    .word 0x000001F4
    .word 0xFC180020
    .word 0x000FFC9E
    .word 0x01F4FE0C
    .word 0x0016000F
    .word 0xFC9E01F4
    .word 0x01F4000B
    .word 0x000F0000
    .word 0x01F403E8
    .word 0x0000000F
    .word 0x00001770
    .word 0x03E80000
    .word 0x007F0362
    .word 0x177001F4
    .word 0x000B007F
    .word 0x03621770
    .word 0xFE0C0016
    .word 0x007F0000
    .word 0x1770FC18
    .word 0x0020007F
    .word 0xFC9E1770
    .word 0xFE0C0016
    .word 0x007FFC9E
    .word 0x177001F4
    .word 0x000B007F
    .word 0x00001770
    .word 0x03E80000
    .word 0x007F0000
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
data_1DC:
    .word 0x00070008
    .word 0x0009000A
    .word 0x000B000C
    .word 0x000D000E
    .word 0x000F0010
    .word 0x00110012
    .word 0x00130014
data_1F8:
    .word 0x00000096
    .word 0x044C0032
    .word 0x00000000
    .word 0x00000000
    .word 0x0028000A
    .word 0x00140001
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
