# DLL 142 (id 0x1026): modgfx38 (effect script for modgfx (DLL 14))
# text 0x3B0, rodata 0x0, data 0xE0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx38_ctor
dll_dtor   modgfx38_dtor
dll_export modgfx38_start  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx38_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx38_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx38_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# bow wave: fan of white streaks on one side of the object (50 ticks); variant 1 on the other side
# export 0
glabel modgfx38_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3B0
/* 0028 */ lui    $at, 0x3F80
/* 002C */ mtc1   $at, $f12
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $a0, 0x3B0($sp)
/* 003C */ sw     $a1, 0x3B4($sp)
/* 0040 */ sw     $a3, 0x3BC($sp)
/* 0044 */ lw     $t6, 0x3C4($sp)
/* 0048 */ mtc1   $zero, $f0
/* 004C */ mov.s  $f2, $f12
/* 0050 */ beqz   $t6, .L5C
/* 0054 */ lui    $at, 0xBF80
/* 0058 */ lwc1   $f2, 0x0($t6)
.L5C:
/* 005C */ beqz   $a2, .L68
/* 0060 */ addiu  $t7, $zero, 0x5
/* 0064 */ lwc1   $f2, 0x8($a2)
.L68:
/* 0068 */ lw     $v1, GOT_data($gp)
/* 006C */ lw     $a0, GOT_data($gp)
/* 0070 */ mtc1   $at, $f14
/* 0074 */ lw     $t5, 0x3B4($sp)
/* 0078 */ addiu  $t8, $zero, 0x4000
/* 007C */ addiu  $t9, $zero, 0x9
/* 0080 */ addiu  $t4, $zero, 0x4
/* 0084 */ addiu  $at, $zero, 0x1
/* 0088 */ addiu  $v1, $v1, %lo(data_AC)
/* 008C */ addiu  $a0, $a0, %lo(data_98)
/* 0090 */ sb     $zero, 0x66($sp)
/* 0094 */ sh     $t7, 0x64($sp)
/* 0098 */ sw     $v1, 0x60($sp)
/* 009C */ sw     $t8, 0x50($sp)
/* 00A0 */ swc1   $f0, 0x54($sp)
/* 00A4 */ swc1   $f0, 0x5C($sp)
/* 00A8 */ sb     $zero, 0x7E($sp)
/* 00AC */ sh     $t9, 0x7C($sp)
/* 00B0 */ sw     $a0, 0x78($sp)
/* 00B4 */ sw     $t4, 0x68($sp)
/* 00B8 */ swc1   $f0, 0x6C($sp)
/* 00BC */ swc1   $f0, 0x70($sp)
/* 00C0 */ swc1   $f0, 0x74($sp)
/* 00C4 */ bne    $t5, $at, .L10C
/* 00C8 */ swc1   $f14, 0x58($sp)
/* 00CC */ lui    $at, 0xC0C0
/* 00D0 */ mtc1   $at, $f4
/* 00D4 */ lui    $at, 0x4080
/* 00D8 */ mtc1   $at, $f8
/* 00DC */ mul.s  $f6, $f4, $f2
/* 00E0 */ addiu  $t6, $zero, 0x9
/* 00E4 */ addiu  $t7, $zero, 0x2
/* 00E8 */ sb     $zero, 0x96($sp)
/* 00EC */ sh     $t6, 0x94($sp)
/* 00F0 */ sw     $a0, 0x90($sp)
/* 00F4 */ sw     $t7, 0x80($sp)
/* 00F8 */ swc1   $f6, 0x84($sp)
/* 00FC */ swc1   $f12, 0x88($sp)
/* 0100 */ addiu  $v0, $sp, 0x98
/* 0104 */ b      .L148
/* 0108 */ swc1   $f8, 0x8C($sp)
.L10C:
/* 010C */ lui    $at, 0x40C0
/* 0110 */ mtc1   $at, $f10
/* 0114 */ lui    $at, 0x4080
/* 0118 */ mtc1   $at, $f18
/* 011C */ mul.s  $f16, $f10, $f2
/* 0120 */ addiu  $t8, $zero, 0x9
/* 0124 */ addiu  $t9, $zero, 0x2
/* 0128 */ sb     $zero, 0x96($sp)
/* 012C */ sh     $t8, 0x94($sp)
/* 0130 */ sw     $a0, 0x90($sp)
/* 0134 */ sw     $t9, 0x80($sp)
/* 0138 */ swc1   $f16, 0x84($sp)
/* 013C */ swc1   $f12, 0x88($sp)
/* 0140 */ addiu  $v0, $sp, 0x98
/* 0144 */ swc1   $f18, 0x8C($sp)
.L148:
/* 0148 */ lui    $at, 0xC020
/* 014C */ mtc1   $at, $f2
/* 0150 */ lw     $t1, GOT_data($gp)
/* 0154 */ lui    $at, 0x437F
/* 0158 */ mtc1   $at, $f4
/* 015C */ addiu  $a0, $zero, 0x1
/* 0160 */ addiu  $a1, $zero, 0x5
/* 0164 */ addiu  $a3, $zero, 0x4000
/* 0168 */ addiu  $t0, $zero, 0x3
/* 016C */ addiu  $t2, $zero, 0x4
/* 0170 */ addiu  $t3, $zero, 0x2
/* 0174 */ addiu  $t1, $t1, %lo(data_80)
/* 0178 */ sb     $a0, 0x16($v0)
/* 017C */ sh     $t0, 0x14($v0)
/* 0180 */ sw     $t1, 0x10($v0)
/* 0184 */ sw     $t2, 0x0($v0)
/* 0188 */ swc1   $f0, 0x8($v0)
/* 018C */ swc1   $f0, 0xC($v0)
/* 0190 */ sb     $a0, 0x2E($v0)
/* 0194 */ sh     $a1, 0x2C($v0)
/* 0198 */ sw     $v1, 0x28($v0)
/* 019C */ sw     $a3, 0x18($v0)
/* 01A0 */ swc1   $f14, 0x20($v0)
/* 01A4 */ swc1   $f0, 0x24($v0)
/* 01A8 */ sb     $t3, 0x46($v0)
/* 01AC */ sh     $a1, 0x44($v0)
/* 01B0 */ sw     $v1, 0x40($v0)
/* 01B4 */ sw     $a3, 0x30($v0)
/* 01B8 */ swc1   $f14, 0x38($v0)
/* 01BC */ swc1   $f0, 0x3C($v0)
/* 01C0 */ sb     $t3, 0x5E($v0)
/* 01C4 */ sh     $t0, 0x5C($v0)
/* 01C8 */ sw     $t1, 0x58($v0)
/* 01CC */ sw     $t2, 0x48($v0)
/* 01D0 */ swc1   $f0, 0x4C($v0)
/* 01D4 */ swc1   $f0, 0x50($v0)
/* 01D8 */ swc1   $f0, 0x54($v0)
/* 01DC */ swc1   $f2, 0x1C($v0)
/* 01E0 */ swc1   $f2, 0x34($v0)
/* 01E4 */ swc1   $f4, 0x4($v0)
/* 01E8 */ lw     $t4, 0x3B0($sp)
/* 01EC */ addiu  $a3, $sp, 0x50
/* 01F0 */ addiu  $v0, $v0, 0x60
/* 01F4 */ sw     $t4, 0x354($sp)
/* 01F8 */ subu   $t4, $v0, $a3
/* 01FC */ addiu  $at, $zero, 0x18
/* 0200 */ div    $zero, $t4, $at
/* 0204 */ addiu  $t6, $zero, 0x1
/* 0208 */ addiu  $t7, $zero, 0x9
/* 020C */ addiu  $t8, $zero, 0x9
/* 0210 */ sw     $t6, 0x390($sp)
/* 0214 */ sw     $t7, 0x38C($sp)
/* 0218 */ sb     $t8, 0x3A9($sp)
/* 021C */ lw     $t8, GOT_data($gp)
/* 0220 */ lw     $t7, GOT_data($gp)
/* 0224 */ lw     $t6, GOT_data($gp)
/* 0228 */ lw     $t4, GOT_data($gp)
/* 022C */ lw     $t5, 0x3B4($sp)
/* 0230 */ addiu  $a1, $zero, 0x3
/* 0234 */ lh     $t8, %lo(data_C8)($t8)
/* 0238 */ lh     $t7, %lo(data_C4+2)($t7)
/* 023C */ lh     $t6, %lo(data_C4)($t6)
/* 0240 */ sll    $a0, $a1, 1
/* 0244 */ addiu  $t4, $t4, %lo(data_C4)
/* 0248 */ addiu  $t9, $zero, 0xA
/* 024C */ addu   $v1, $a0, $t4
/* 0250 */ sh     $t5, 0x394($sp)
/* 0254 */ sb     $t9, 0x3AB($sp)
/* 0258 */ mflo   $t5
/* 025C */ sb     $t5, 0x3AD($sp)
/* 0260 */ addiu  $t9, $sp, 0x350
/* 0264 */ sh     $t8, 0x39A($sp)
/* 0268 */ sh     $t7, 0x398($sp)
/* 026C */ sh     $t6, 0x396($sp)
/* 0270 */ sb     $zero, 0x3A8($sp)
/* 0274 */ swc1   $f0, 0x37C($sp)
/* 0278 */ swc1   $f0, 0x380($sp)
/* 027C */ swc1   $f0, 0x384($sp)
/* 0280 */ swc1   $f0, 0x370($sp)
/* 0284 */ swc1   $f0, 0x374($sp)
/* 0288 */ swc1   $f0, 0x378($sp)
/* 028C */ swc1   $f12, 0x388($sp)
/* 0290 */ sb     $zero, 0x3AA($sp)
/* 0294 */ addu   $v0, $a0, $t9
/* 0298 */ lh     $t6, 0x2($v1)
/* 029C */ lh     $t7, 0x4($v1)
/* 02A0 */ lh     $t8, 0x6($v1)
/* 02A4 */ lh     $t5, 0x0($v1)
/* 02A8 */ sh     $t6, 0x48($v0)
/* 02AC */ sh     $t7, 0x4A($v0)
/* 02B0 */ sh     $t8, 0x4C($v0)
/* 02B4 */ sh     $t5, 0x46($v0)
/* 02B8 */ lw     $v0, 0x3BC($sp)
/* 02BC */ lui    $at, 0x401
/* 02C0 */ ori    $at, $at, 0x80
/* 02C4 */ or     $t9, $v0, $at
/* 02C8 */ andi   $t4, $t9, 0x1
/* 02CC */ sw     $a3, 0x350($sp)
/* 02D0 */ beqz   $t4, .L348
/* 02D4 */ sw     $t9, 0x3A4($sp)
/* 02D8 */ lw     $t5, 0x354($sp)
/* 02DC */ lwc1   $f6, 0x37C($sp)
/* 02E0 */ lwc1   $f16, 0x37C($sp)
/* 02E4 */ beql   $t5, $zero, .L320
/* 02E8 */ lwc1   $f18, 0xC($a2)
/* 02EC */ lwc1   $f8, 0x18($t5)
/* 02F0 */ lwc1   $f16, 0x380($sp)
/* 02F4 */ add.s  $f10, $f6, $f8
/* 02F8 */ lwc1   $f6, 0x384($sp)
/* 02FC */ swc1   $f10, 0x37C($sp)
/* 0300 */ lwc1   $f18, 0x1C($t5)
/* 0304 */ add.s  $f4, $f16, $f18
/* 0308 */ swc1   $f4, 0x380($sp)
/* 030C */ lwc1   $f8, 0x20($t5)
/* 0310 */ add.s  $f10, $f6, $f8
/* 0314 */ b      .L348
/* 0318 */ swc1   $f10, 0x384($sp)
/* 031C */ lwc1   $f18, 0xC($a2)
.L320:
/* 0320 */ lwc1   $f6, 0x380($sp)
/* 0324 */ add.s  $f4, $f16, $f18
/* 0328 */ lwc1   $f16, 0x384($sp)
/* 032C */ swc1   $f4, 0x37C($sp)
/* 0330 */ lwc1   $f8, 0x10($a2)
/* 0334 */ add.s  $f10, $f6, $f8
/* 0338 */ swc1   $f10, 0x380($sp)
/* 033C */ lwc1   $f18, 0x14($a2)
/* 0340 */ add.s  $f4, $f16, $f18
/* 0344 */ swc1   $f4, 0x384($sp)
.L348:
/* 0348 */ lw     $t9, GOT_gDLL_modgfx($gp)
/* 034C */ lw     $t7, GOT_data($gp)
/* 0350 */ addiu  $t6, $zero, 0x5
/* 0354 */ lw     $t9, 0x0($t9)
/* 0358 */ addiu  $t8, $zero, 0x3C
/* 035C */ addiu  $t7, $t7, %lo(data_5C)
/* 0360 */ sw     $t7, 0x14($sp)
/* 0364 */ sw     $t8, 0x18($sp)
/* 0368 */ sw     $t6, 0x10($sp)
/* 036C */ sw     $zero, 0x1C($sp)
/* 0370 */ lw     $t4, 0x0($t9)
/* 0374 */ lw     $a3, GOT_data($gp)
/* 0378 */ addiu  $a0, $sp, 0x350
/* 037C */ lw     $t9, 0x8($t4)  # gDLL_modgfx[1]
/* 0380 */ or     $a1, $zero, $zero
/* 0384 */ addiu  $a2, $zero, 0x9
/* 0388 */ jalr   $t9
/* 038C */ addiu  $a3, $a3, %lo(data_0)
/* 0390 */ lw     $gp, 0x28($sp)
/* 0394 */ lw     $ra, 0x2C($sp)
/* 0398 */ addiu  $sp, $sp, 0x3B0
/* 039C */ jr     $ra
/* 03A0 */ nop
/* 03A4 */ nop
/* 03A8 */ nop
/* 03AC */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0xFE0C001F
    .word 0x00000000
    .word 0x0000FE0C
    .word 0x001F0000
    .word 0x00000000
    .word 0xFE0C001F
    .word 0x0000006B
    .word 0x00640197
    .word 0x004E0008
    .word 0x02C30064
    .word 0x02C3003F
    .word 0x001F02E2
    .word 0x0064017F
    .word 0x002E001F
    .word 0x02A80064
    .word 0x0000001F
    .word 0x001F0177
    .word 0x0064FE82
    .word 0x000F001F
    .word 0x008D0064
    .word 0xFE690000
    .word 0x001F0000
data_5C:
    .word 0x00000004
    .word 0x00030001
    .word 0x00050004
    .word 0x00010006
    .word 0x00050001
    .word 0x00070006
    .word 0x00020008
    .word 0x00070000
    .word 0x00000000
data_80:
    .word 0x00000001
    .word 0x00020000
    .word 0x00000002
    .word 0x00030000
    .word 0x00040005
    .word 0x00060000
data_98:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00080000
data_AC:
    .word 0x00030004
    .word 0x00050006
    .word 0x00070008
    .word 0x00010004
    .word 0x00050006
    .word 0x00000002
data_C4:
    .word 0x0000000A
data_C8:
    .word 0x00280000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
