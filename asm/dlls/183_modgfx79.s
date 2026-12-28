# DLL 183 (id 0x104F): modgfx79 (effect script for modgfx (DLL 14))
# text 0x460, rodata 0x0, data 0xB0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx79_ctor
dll_dtor   modgfx79_dtor
dll_export modgfx79_createLightFlash  # 0
dll_header_end

dll_got
got_import gDLL_modgfx, 0x10
dll_gp_relocs
    .word modgfx79_createLightFlash
dll_data_relocs
dll_got_end

dll_text

glabel modgfx79_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx79_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# 8-point shape scaled with the object, switches an environment light by object number on and off, loops till ended
# export 0
glabel modgfx79_createLightFlash
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3C0
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a1, 0x3C4($sp)
/* 0034 */ sw     $a2, 0x3C8($sp)
/* 0038 */ sw     $a3, 0x3CC($sp)
/* 003C */ addiu  $t5, $sp, 0x60
/* 0040 */ lw     $t6, 0x3D4($sp)
/* 0044 */ addiu  $v1, $zero, 0x30
/* 0048 */ addiu  $t0, $zero, 0x31
/* 004C */ addiu  $t1, $zero, 0x1
/* 0050 */ beqz   $t6, .L68
/* 0054 */ addiu  $t2, $zero, 0x50
/* 0058 */ lw     $t1, 0x0($t6)
/* 005C */ lw     $v1, 0x4($t6)
/* 0060 */ lw     $t0, 0x8($t6)
/* 0064 */ lw     $t2, 0xC($t6)
.L68:
/* 0068 */ mtc1   $zero, $f0
/* 006C */ lw     $a2, GOT_data($gp)
/* 0070 */ addiu  $a3, $zero, 0x8
/* 0074 */ addiu  $t7, $zero, 0x4
/* 0078 */ addiu  $a2, $a2, %lo(data_78)
/* 007C */ sb     $zero, 0x76($sp)
/* 0080 */ sh     $a3, 0x74($sp)
/* 0084 */ sw     $a2, 0x70($sp)
/* 0088 */ sw     $t7, 0x60($sp)
/* 008C */ addiu  $v0, $sp, 0x78
/* 0090 */ swc1   $f0, 0x64($sp)
/* 0094 */ swc1   $f0, 0x68($sp)
/* 0098 */ swc1   $f0, 0x6C($sp)
/* 009C */ addiu  $t8, $zero, 0x2
/* 00A0 */ sb     $zero, 0x16($v0)
/* 00A4 */ sh     $a3, 0x14($v0)
/* 00A8 */ sw     $a2, 0x10($v0)
/* 00AC */ beqz   $a0, .LEC
/* 00B0 */ sw     $t8, 0x0($v0)
/* 00B4 */ lui    $at, 0x40E0
/* 00B8 */ mtc1   $at, $f2
/* 00BC */ lwc1   $f4, 0x8($a0)
/* 00C0 */ lui    $at, 0x40C0
/* 00C4 */ mtc1   $at, $f10
/* 00C8 */ mul.s  $f6, $f4, $f2
/* 00CC */ swc1   $f6, 0x4($v0)
/* 00D0 */ lwc1   $f8, 0x8($a0)
/* 00D4 */ mul.s  $f16, $f8, $f10
/* 00D8 */ swc1   $f16, 0x8($v0)
/* 00DC */ lwc1   $f18, 0x8($a0)
/* 00E0 */ mul.s  $f4, $f18, $f2
/* 00E4 */ b      .L108
/* 00E8 */ swc1   $f4, 0xC($v0)
.LEC:
/* 00EC */ lui    $at, 0x40E0
/* 00F0 */ mtc1   $at, $f2
/* 00F4 */ lui    $at, 0x40C0
/* 00F8 */ mtc1   $at, $f6
/* 00FC */ swc1   $f2, 0x4($v0)
/* 0100 */ swc1   $f2, 0xC($v0)
/* 0104 */ swc1   $f6, 0x8($v0)
.L108:
/* 0108 */ addiu  $t9, $zero, 0x80
/* 010C */ addiu  $v0, $v0, 0x18
/* 0110 */ sb     $zero, 0x16($v0)
/* 0114 */ sh     $zero, 0x14($v0)
/* 0118 */ sw     $zero, 0x10($v0)
/* 011C */ sw     $t9, 0x0($v0)
/* 0120 */ swc1   $f0, 0x4($v0)
/* 0124 */ beqz   $a0, .L144
/* 0128 */ swc1   $f0, 0x8($v0)
/* 012C */ lh     $t6, 0x0($a0)
/* 0130 */ mtc1   $t6, $f8
/* 0134 */ nop
/* 0138 */ cvt.s.w $f10, $f8
/* 013C */ b      .L150
/* 0140 */ swc1   $f10, 0xC($v0)
.L144:
/* 0144 */ mtc1   $zero, $f16
/* 0148 */ nop
/* 014C */ swc1   $f16, 0xC($v0)
.L150:
/* 0150 */ mtc1   $t1, $f4
/* 0154 */ mtc1   $v1, $f6
/* 0158 */ mtc1   $t0, $f8
/* 015C */ cvt.s.w $f2, $f4
/* 0160 */ lui    $at, 0x437F
/* 0164 */ mtc1   $at, $f18
/* 0168 */ addiu  $a1, $zero, 0x1
/* 016C */ addiu  $t3, $zero, 0x4
/* 0170 */ cvt.s.w $f12, $f6
/* 0174 */ lui    $t4, 0x2000
/* 0178 */ sb     $a1, 0x2E($v0)
/* 017C */ sh     $a3, 0x2C($v0)
/* 0180 */ sw     $a2, 0x28($v0)
/* 0184 */ cvt.s.w $f14, $f8
/* 0188 */ sw     $t3, 0x18($v0)
/* 018C */ swc1   $f0, 0x20($v0)
/* 0190 */ swc1   $f0, 0x24($v0)
/* 0194 */ sb     $a1, 0x46($v0)
/* 0198 */ sh     $t2, 0x44($v0)
/* 019C */ sw     $zero, 0x40($v0)
/* 01A0 */ sw     $t4, 0x30($v0)
/* 01A4 */ swc1   $f2, 0x34($v0)
/* 01A8 */ swc1   $f12, 0x38($v0)
/* 01AC */ swc1   $f14, 0x3C($v0)
/* 01B0 */ swc1   $f18, 0x1C($v0)
/* 01B4 */ lw     $t7, 0x3C4($sp)
/* 01B8 */ addiu  $v1, $zero, 0x1
/* 01BC */ addiu  $v0, $v0, 0x48
/* 01C0 */ beq    $t7, $v1, .L204
/* 01C4 */ addiu  $a1, $zero, 0x4
/* 01C8 */ lui    $at, 0x3F80
/* 01CC */ mtc1   $at, $f10
/* 01D0 */ lui    $at, 0x4120
/* 01D4 */ mtc1   $at, $f16
/* 01D8 */ addiu  $t8, $zero, 0x2
/* 01DC */ addiu  $t9, $zero, 0x3B
/* 01E0 */ lui    $t6, 0x180
/* 01E4 */ sb     $t8, 0x16($v0)
/* 01E8 */ sh     $t9, 0x14($v0)
/* 01EC */ sw     $zero, 0x10($v0)
/* 01F0 */ sw     $t6, 0x0($v0)
/* 01F4 */ swc1   $f0, 0x8($v0)
/* 01F8 */ addiu  $v0, $v0, 0x18
/* 01FC */ swc1   $f10, -0x14($v0)
/* 0200 */ swc1   $f16, -0xC($v0)
.L204:
/* 0204 */ lui    $at, 0x4248
/* 0208 */ mtc1   $at, $f18
/* 020C */ addiu  $t7, $zero, 0x2
/* 0210 */ addiu  $t8, $zero, 0x100
/* 0214 */ addiu  $t9, $zero, 0x3
/* 0218 */ addiu  $t6, $zero, 0x2000
/* 021C */ sb     $t7, 0x16($v0)
/* 0220 */ sh     $zero, 0x14($v0)
/* 0224 */ sw     $zero, 0x10($v0)
/* 0228 */ sw     $t8, 0x0($v0)
/* 022C */ swc1   $f0, 0x4($v0)
/* 0230 */ swc1   $f0, 0x8($v0)
/* 0234 */ sb     $t9, 0x2E($v0)
/* 0238 */ sh     $v1, 0x2C($v0)
/* 023C */ sw     $zero, 0x28($v0)
/* 0240 */ sw     $t6, 0x18($v0)
/* 0244 */ swc1   $f0, 0x1C($v0)
/* 0248 */ swc1   $f0, 0x20($v0)
/* 024C */ swc1   $f0, 0x24($v0)
/* 0250 */ sb     $a1, 0x46($v0)
/* 0254 */ sh     $a3, 0x44($v0)
/* 0258 */ sw     $a2, 0x40($v0)
/* 025C */ sw     $t3, 0x30($v0)
/* 0260 */ swc1   $f0, 0x34($v0)
/* 0264 */ swc1   $f0, 0x38($v0)
/* 0268 */ swc1   $f0, 0x3C($v0)
/* 026C */ sb     $a1, 0x5E($v0)
/* 0270 */ sh     $zero, 0x5C($v0)
/* 0274 */ sw     $zero, 0x58($v0)
/* 0278 */ sw     $t4, 0x48($v0)
/* 027C */ swc1   $f2, 0x4C($v0)
/* 0280 */ swc1   $f12, 0x50($v0)
/* 0284 */ swc1   $f14, 0x54($v0)
/* 0288 */ swc1   $f18, 0xC($v0)
/* 028C */ lw     $t7, 0x3C4($sp)
/* 0290 */ lw     $t8, 0x3C8($sp)
/* 0294 */ addiu  $v0, $v0, 0x60
/* 0298 */ sw     $a0, 0x364($sp)
/* 029C */ swc1   $f0, 0x38C($sp)
/* 02A0 */ sb     $t7, 0x3B8($sp)
/* 02A4 */ beqz   $t8, .L2B8
/* 02A8 */ sh     $t7, 0x3A4($sp)
/* 02AC */ lwc1   $f4, 0x10($t8)
/* 02B0 */ b      .L2BC
/* 02B4 */ swc1   $f4, 0x390($sp)
.L2B8:
/* 02B8 */ swc1   $f0, 0x390($sp)
.L2BC:
/* 02BC */ subu   $t8, $v0, $t5
/* 02C0 */ lui    $at, 0x3F80
/* 02C4 */ mtc1   $at, $f6
/* 02C8 */ addiu  $at, $zero, 0x18
/* 02CC */ div    $zero, $t8, $at
/* 02D0 */ addiu  $t6, $zero, 0x8
/* 02D4 */ sb     $t6, 0x3B9($sp)
/* 02D8 */ lw     $t6, GOT_data($gp)
/* 02DC */ addiu  $t7, $zero, 0x1E
/* 02E0 */ sb     $t7, 0x3BB($sp)
/* 02E4 */ lh     $t6, %lo(data_98)($t6)
/* 02E8 */ lw     $t7, GOT_data($gp)
/* 02EC */ lw     $t8, GOT_data($gp)
/* 02F0 */ sh     $t6, 0x3A6($sp)
/* 02F4 */ lw     $t6, GOT_data($gp)
/* 02F8 */ addiu  $t9, $zero, 0x1
/* 02FC */ sw     $t9, 0x3A0($sp)
/* 0300 */ addiu  $a1, $zero, 0x3
/* 0304 */ lh     $t7, %lo(data_98+2)($t7)
/* 0308 */ lh     $t8, %lo(data_9C)($t8)
/* 030C */ mflo   $t9
/* 0310 */ sll    $a0, $a1, 1
/* 0314 */ addiu  $t6, $t6, %lo(data_98)
/* 0318 */ sb     $t9, 0x3BD($sp)
/* 031C */ addu   $v1, $a0, $t6
/* 0320 */ addiu  $t9, $sp, 0x360
/* 0324 */ addu   $v0, $a0, $t9
/* 0328 */ sh     $t7, 0x3A8($sp)
/* 032C */ sh     $t8, 0x3AA($sp)
/* 0330 */ swc1   $f0, 0x394($sp)
/* 0334 */ swc1   $f0, 0x380($sp)
/* 0338 */ swc1   $f0, 0x384($sp)
/* 033C */ swc1   $f0, 0x388($sp)
/* 0340 */ sw     $zero, 0x39C($sp)
/* 0344 */ sb     $zero, 0x3BA($sp)
/* 0348 */ swc1   $f6, 0x398($sp)
/* 034C */ lh     $t8, 0x2($v1)
/* 0350 */ lh     $t9, 0x4($v1)
/* 0354 */ lh     $t6, 0x6($v1)
/* 0358 */ lh     $t7, 0x0($v1)
/* 035C */ sh     $t8, 0x48($v0)
/* 0360 */ sh     $t9, 0x4A($v0)
/* 0364 */ sh     $t6, 0x4C($v0)
/* 0368 */ sh     $t7, 0x46($v0)
/* 036C */ lw     $v0, 0x3CC($sp)
/* 0370 */ lui    $at, 0x400
/* 0374 */ sw     $t5, 0x360($sp)
/* 0378 */ or     $t7, $v0, $at
/* 037C */ ori    $t8, $t7, 0x80
/* 0380 */ andi   $t9, $t8, 0x1
/* 0384 */ beqz   $t9, .L400
/* 0388 */ sw     $t8, 0x3B4($sp)
/* 038C */ lw     $t6, 0x364($sp)
/* 0390 */ lwc1   $f8, 0x38C($sp)
/* 0394 */ lw     $t7, 0x3C8($sp)
/* 0398 */ beql   $t6, $zero, .L3D4
/* 039C */ lwc1   $f18, 0x38C($sp)
/* 03A0 */ lwc1   $f10, 0x18($t6)
/* 03A4 */ lwc1   $f18, 0x390($sp)
/* 03A8 */ add.s  $f16, $f8, $f10
/* 03AC */ lwc1   $f8, 0x394($sp)
/* 03B0 */ swc1   $f16, 0x38C($sp)
/* 03B4 */ lwc1   $f4, 0x1C($t6)
/* 03B8 */ add.s  $f6, $f18, $f4
/* 03BC */ swc1   $f6, 0x390($sp)
/* 03C0 */ lwc1   $f10, 0x20($t6)
/* 03C4 */ add.s  $f16, $f8, $f10
/* 03C8 */ b      .L400
/* 03CC */ swc1   $f16, 0x394($sp)
/* 03D0 */ lwc1   $f18, 0x38C($sp)
.L3D4:
/* 03D4 */ lwc1   $f4, 0xC($t7)
/* 03D8 */ lwc1   $f8, 0x390($sp)
/* 03DC */ add.s  $f6, $f18, $f4
/* 03E0 */ lwc1   $f18, 0x394($sp)
/* 03E4 */ swc1   $f6, 0x38C($sp)
/* 03E8 */ lwc1   $f10, 0x10($t7)
/* 03EC */ add.s  $f16, $f8, $f10
/* 03F0 */ swc1   $f16, 0x390($sp)
/* 03F4 */ lwc1   $f4, 0x14($t7)
/* 03F8 */ add.s  $f6, $f18, $f4
/* 03FC */ swc1   $f6, 0x394($sp)
.L400:
/* 0400 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 0404 */ lw     $t9, GOT_data($gp)
/* 0408 */ addiu  $t8, $zero, 0x4
/* 040C */ lw     $t7, 0x0($t7)
/* 0410 */ addiu  $t6, $zero, 0x8E
/* 0414 */ addiu  $t9, $t9, %lo(data_50)
/* 0418 */ sw     $t9, 0x14($sp)
/* 041C */ sw     $t6, 0x18($sp)
/* 0420 */ sw     $t8, 0x10($sp)
/* 0424 */ sw     $zero, 0x1C($sp)
/* 0428 */ lw     $t8, 0x0($t7)
/* 042C */ lw     $a3, GOT_data($gp)
/* 0430 */ addiu  $a0, $sp, 0x360
/* 0434 */ lw     $t9, 0x8($t8)  # gDLL_modgfx[1]
/* 0438 */ or     $a1, $zero, $zero
/* 043C */ addiu  $a2, $zero, 0x8
/* 0440 */ jalr   $t9
/* 0444 */ addiu  $a3, $a3, %lo(data_0)
/* 0448 */ lw     $gp, 0x28($sp)
/* 044C */ lw     $ra, 0x2C($sp)
/* 0450 */ addiu  $sp, $sp, 0x3C0
/* 0454 */ jr     $ra
/* 0458 */ nop
/* 045C */ nop

dll_data
data_0:
    .word 0xFC180000
    .word 0x00000000
    .word 0x00000000
    .word 0x0000FC18
    .word 0x00000000
    .word 0x03E80000
    .word 0x0000000F
    .word 0x00000000
    .word 0x000003E8
    .word 0x000F0000
    .word 0xFC180FA0
    .word 0x00000000
    .word 0x001F0000
    .word 0x0FA0FC18
    .word 0x0000001F
    .word 0x03E80FA0
    .word 0x0000000F
    .word 0x001F0000
    .word 0x0FA003E8
    .word 0x000F001F
data_50:
    .word 0x00000002
    .word 0x00060000
    .word 0x00060004
    .word 0x00010003
    .word 0x00070001
    .word 0x00070005
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
data_78:
    .word 0x00000001
    .word 0x00020003
    .word 0x00040005
    .word 0x00060007
    .word 0x00000002
    .word 0x00040006
    .word 0x00010003
    .word 0x00050007
data_98:
    .word 0x00000104
data_9C:
    .word 0x001E0001
    .word 0x01040000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
