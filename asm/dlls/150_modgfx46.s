# DLL 150 (id 0x102E): modgfx46 (effect script for modgfx (DLL 14))
# text 0x3E0, rodata 0x10, data 0x20, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   modgfx46_ctor
dll_dtor   modgfx46_dtor
dll_export modgfx46_start  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_modgfx, 0x14
dll_gp_relocs
    .word modgfx46_start
dll_data_relocs
dll_got_end

dll_text

glabel modgfx46_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel modgfx46_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# no mesh: a light with particles 101 crossing 800-1200 units past the object; 4 colours
# export 0
glabel modgfx46_start
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x3C0
/* 0028 */ sw     $ra, 0x2C($sp)
/* 002C */ sw     $gp, 0x28($sp)
/* 0030 */ sw     $a0, 0x3C0($sp)
/* 0034 */ sw     $a1, 0x3C4($sp)
/* 0038 */ sw     $a2, 0x3C8($sp)
/* 003C */ sw     $a3, 0x3CC($sp)
/* 0040 */ lui    $at, 0x42A2
/* 0044 */ lw     $t6, 0x3C4($sp)
/* 0048 */ mtc1   $at, $f2
/* 004C */ lui    $at, 0x42A4
/* 0050 */ mtc1   $at, $f12
/* 0054 */ bnez   $t6, .L74
/* 0058 */ addiu  $v0, $zero, 0x64
/* 005C */ lui    $at, 0x4190
/* 0060 */ mtc1   $at, $f2
/* 0064 */ lui    $at, 0x4100
/* 0068 */ mtc1   $at, $f12
/* 006C */ b      .LDC
/* 0070 */ addiu  $v0, $zero, 0x410
.L74:
/* 0074 */ lw     $t7, 0x3C4($sp)
/* 0078 */ addiu  $at, $zero, 0x1
/* 007C */ lw     $t8, 0x3C4($sp)
/* 0080 */ bne    $t7, $at, .L9C
/* 0084 */ lui    $at, 0x4198
/* 0088 */ mtc1   $at, $f2
/* 008C */ lui    $at, 0x4110
/* 0090 */ mtc1   $at, $f12
/* 0094 */ b      .LDC
/* 0098 */ addiu  $v0, $zero, 0x410
.L9C:
/* 009C */ addiu  $at, $zero, 0x2
/* 00A0 */ bne    $t8, $at, .LC0
/* 00A4 */ lw     $t9, 0x3C4($sp)
/* 00A8 */ lui    $at, 0x41A0
/* 00AC */ mtc1   $at, $f2
/* 00B0 */ lui    $at, 0x4170
/* 00B4 */ mtc1   $at, $f12
/* 00B8 */ b      .LDC
/* 00BC */ addiu  $v0, $zero, 0x410
.LC0:
/* 00C0 */ addiu  $at, $zero, 0x3
/* 00C4 */ bne    $t9, $at, .LDC
/* 00C8 */ lui    $at, 0x41A0
/* 00CC */ mtc1   $at, $f2
/* 00D0 */ lui    $at, 0x4170
/* 00D4 */ mtc1   $at, $f12
/* 00D8 */ addiu  $v0, $zero, 0x410
.LDC:
/* 00DC */ lw     $at, GOT_ro($gp)
/* 00E0 */ lw     $t9, GOT_mathRnd($gp)
/* 00E4 */ lui    $t0, 0x2000
/* 00E8 */ lwc1   $f4, %lo(ro_0)($at)
/* 00EC */ addiu  $t1, $zero, 0x1
/* 00F0 */ lui    $t2, 0x40
/* 00F4 */ sb     $zero, 0x76($sp)
/* 00F8 */ sh     $v0, 0x74($sp)
/* 00FC */ sw     $zero, 0x70($sp)
/* 0100 */ sw     $t0, 0x60($sp)
/* 0104 */ swc1   $f2, 0x68($sp)
/* 0108 */ swc1   $f12, 0x6C($sp)
/* 010C */ sb     $t1, 0x8E($sp)
/* 0110 */ sh     $zero, 0x8C($sp)
/* 0114 */ sw     $zero, 0x88($sp)
/* 0118 */ sw     $t2, 0x78($sp)
/* 011C */ addiu  $a0, $zero, -0x64
/* 0120 */ addiu  $a1, $zero, 0x64
/* 0124 */ swc1   $f2, 0x44($sp)
/* 0128 */ swc1   $f12, 0x40($sp)
/* 012C */ jalr   $t9
/* 0130 */ swc1   $f4, 0x64($sp)
/* 0134 */ mtc1   $v0, $f6
/* 0138 */ lw     $gp, 0x28($sp)
/* 013C */ mtc1   $zero, $f0
/* 0140 */ cvt.s.w $f8, $f6
/* 0144 */ lw     $t9, GOT_mathRnd($gp)
/* 0148 */ addiu  $a0, $zero, -0x4B0
/* 014C */ addiu  $a1, $zero, -0x320
/* 0150 */ swc1   $f0, 0x80($sp)
/* 0154 */ jalr   $t9
/* 0158 */ swc1   $f8, 0x7C($sp)
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ mtc1   $v0, $f10
/* 0164 */ lw     $t9, 0x3C4($sp)
/* 0168 */ lui    $at, 0x3F80
/* 016C */ mtc1   $at, $f14
/* 0170 */ lwc1   $f18, 0x7C($sp)
/* 0174 */ lwc1   $f4, 0x80($sp)
/* 0178 */ cvt.s.w $f16, $f10
/* 017C */ lw     $at, GOT_ro($gp)
/* 0180 */ sh     $t9, 0x3A4($sp)
/* 0184 */ mtc1   $zero, $f0
/* 0188 */ lw     $t9, GOT_mathRnd($gp)
/* 018C */ addiu  $a0, $zero, 0x1
/* 0190 */ swc1   $f18, 0x48($sp)
/* 0194 */ swc1   $f4, 0x4C($sp)
/* 0198 */ lwc1   $f2, 0x44($sp)
/* 019C */ lwc1   $f12, 0x40($sp)
/* 01A0 */ lwc1   $f6, 0x48($sp)
/* 01A4 */ lwc1   $f8, 0x4C($sp)
/* 01A8 */ lw     $t8, 0x3C0($sp)
/* 01AC */ lwc1   $f10, %lo(ro_4)($at)
/* 01B0 */ sb     $a0, 0xA6($sp)
/* 01B4 */ lui    $t3, 0x4000
/* 01B8 */ sb     $a0, 0xBE($sp)
/* 01BC */ addiu  $t4, $zero, 0x65
/* 01C0 */ lui    $t5, 0x80
/* 01C4 */ addiu  $t6, $zero, 0x2
/* 01C8 */ lui    $t7, 0x2000
/* 01CC */ addiu  $v1, $sp, 0xD8
/* 01D0 */ swc1   $f16, 0x84($sp)
/* 01D4 */ sh     $zero, 0xA4($sp)
/* 01D8 */ sw     $zero, 0xA0($sp)
/* 01DC */ sw     $t3, 0x90($sp)
/* 01E0 */ sh     $t4, 0xBC($sp)
/* 01E4 */ sw     $zero, 0xB8($sp)
/* 01E8 */ sw     $t5, 0xA8($sp)
/* 01EC */ sb     $t6, 0xD6($sp)
/* 01F0 */ sh     $zero, 0xD4($sp)
/* 01F4 */ sw     $zero, 0xD0($sp)
/* 01F8 */ sw     $t7, 0xC0($sp)
/* 01FC */ sb     $zero, 0x3B8($sp)
/* 0200 */ sw     $v1, 0x5C($sp)
/* 0204 */ addiu  $a0, $zero, -0x64
/* 0208 */ addiu  $a1, $zero, 0x64
/* 020C */ swc1   $f14, 0xAC($sp)
/* 0210 */ swc1   $f14, 0xB0($sp)
/* 0214 */ swc1   $f0, 0x98($sp)
/* 0218 */ swc1   $f0, 0xB4($sp)
/* 021C */ swc1   $f2, 0xC8($sp)
/* 0220 */ swc1   $f12, 0xCC($sp)
/* 0224 */ swc1   $f6, 0x94($sp)
/* 0228 */ swc1   $f8, 0x9C($sp)
/* 022C */ sw     $t8, 0x364($sp)
/* 0230 */ jalr   $t9
/* 0234 */ swc1   $f10, 0xC4($sp)
/* 0238 */ lw     $v1, 0x5C($sp)
/* 023C */ addiu  $a2, $sp, 0x60
/* 0240 */ lui    $at, 0x3F80
/* 0244 */ subu   $t0, $v1, $a2
/* 0248 */ mtc1   $at, $f14
/* 024C */ addiu  $at, $zero, 0x18
/* 0250 */ div    $zero, $t0, $at
/* 0254 */ lw     $gp, 0x28($sp)
/* 0258 */ mtc1   $v0, $f16
/* 025C */ mtc1   $zero, $f0
/* 0260 */ lw     $t6, GOT_data($gp)
/* 0264 */ cvt.s.w $f18, $f16
/* 0268 */ lw     $t2, GOT_data($gp)
/* 026C */ lw     $t3, GOT_data($gp)
/* 0270 */ lw     $t4, GOT_data($gp)
/* 0274 */ addiu  $a1, $zero, 0x3
/* 0278 */ sll    $a0, $a1, 1
/* 027C */ addiu  $t6, $t6, %lo(data_4)
/* 0280 */ lh     $t2, %lo(data_4)($t2)
/* 0284 */ lh     $t3, %lo(data_4+2)($t3)
/* 0288 */ lh     $t4, %lo(data_8)($t4)
/* 028C */ addu   $v1, $a0, $t6
/* 0290 */ mflo   $t1
/* 0294 */ addiu  $t5, $sp, 0x360
/* 0298 */ swc1   $f18, 0x38C($sp)
/* 029C */ sw     $zero, 0x3A0($sp)
/* 02A0 */ sw     $zero, 0x39C($sp)
/* 02A4 */ sb     $zero, 0x3B9($sp)
/* 02A8 */ sb     $zero, 0x3BA($sp)
/* 02AC */ sb     $zero, 0x3BB($sp)
/* 02B0 */ sb     $t1, 0x3BD($sp)
/* 02B4 */ addu   $v0, $a0, $t5
/* 02B8 */ swc1   $f14, 0x398($sp)
/* 02BC */ swc1   $f0, 0x390($sp)
/* 02C0 */ swc1   $f0, 0x394($sp)
/* 02C4 */ swc1   $f0, 0x380($sp)
/* 02C8 */ swc1   $f0, 0x384($sp)
/* 02CC */ swc1   $f0, 0x388($sp)
/* 02D0 */ sh     $t2, 0x3A6($sp)
/* 02D4 */ sh     $t3, 0x3A8($sp)
/* 02D8 */ sh     $t4, 0x3AA($sp)
/* 02DC */ lh     $t7, 0x0($v1)
/* 02E0 */ lh     $t8, 0x2($v1)
/* 02E4 */ lh     $t9, 0x4($v1)
/* 02E8 */ lh     $t0, 0x6($v1)
/* 02EC */ sh     $t7, 0x46($v0)
/* 02F0 */ sh     $t8, 0x48($v0)
/* 02F4 */ sh     $t9, 0x4A($v0)
/* 02F8 */ sh     $t0, 0x4C($v0)
/* 02FC */ lw     $v0, 0x3CC($sp)
/* 0300 */ lui    $at, 0x1
/* 0304 */ ori    $at, $at, 0x400
/* 0308 */ or     $t1, $v0, $at
/* 030C */ andi   $t2, $t1, 0x1
/* 0310 */ sw     $a2, 0x360($sp)
/* 0314 */ beqz   $t2, .L38C
/* 0318 */ sw     $t1, 0x3B4($sp)
/* 031C */ lw     $t3, 0x364($sp)
/* 0320 */ lwc1   $f4, 0x38C($sp)
/* 0324 */ lw     $v0, 0x3C8($sp)
/* 0328 */ beqz   $t3, .L360
/* 032C */ lwc1   $f10, 0x38C($sp)
/* 0330 */ lwc1   $f6, 0x18($t3)
/* 0334 */ lwc1   $f10, 0x390($sp)
/* 0338 */ add.s  $f8, $f4, $f6
/* 033C */ lwc1   $f4, 0x394($sp)
/* 0340 */ swc1   $f8, 0x38C($sp)
/* 0344 */ lwc1   $f16, 0x1C($t3)
/* 0348 */ add.s  $f18, $f10, $f16
/* 034C */ swc1   $f18, 0x390($sp)
/* 0350 */ lwc1   $f6, 0x20($t3)
/* 0354 */ add.s  $f8, $f4, $f6
/* 0358 */ b      .L38C
/* 035C */ swc1   $f8, 0x394($sp)
.L360:
/* 0360 */ lwc1   $f16, 0xC($v0)
/* 0364 */ lwc1   $f4, 0x390($sp)
/* 0368 */ add.s  $f18, $f10, $f16
/* 036C */ lwc1   $f10, 0x394($sp)
/* 0370 */ swc1   $f18, 0x38C($sp)
/* 0374 */ lwc1   $f6, 0x10($v0)
/* 0378 */ add.s  $f8, $f4, $f6
/* 037C */ swc1   $f8, 0x390($sp)
/* 0380 */ lwc1   $f16, 0x14($v0)
/* 0384 */ add.s  $f18, $f10, $f16
/* 0388 */ swc1   $f18, 0x394($sp)
.L38C:
/* 038C */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 0390 */ sw     $zero, 0x10($sp)
/* 0394 */ sw     $zero, 0x14($sp)
/* 0398 */ lw     $t4, 0x0($t4)
/* 039C */ sw     $zero, 0x18($sp)
/* 03A0 */ sw     $zero, 0x1C($sp)
/* 03A4 */ lw     $t5, 0x0($t4)
/* 03A8 */ addiu  $a0, $sp, 0x360
/* 03AC */ or     $a1, $zero, $zero
/* 03B0 */ lw     $t9, 0x8($t5)  # gDLL_modgfx[1]
/* 03B4 */ or     $a2, $zero, $zero
/* 03B8 */ or     $a3, $zero, $zero
/* 03BC */ jalr   $t9
/* 03C0 */ nop
/* 03C4 */ lw     $gp, 0x28($sp)
/* 03C8 */ lw     $ra, 0x2C($sp)
/* 03CC */ addiu  $sp, $sp, 0x3C0
/* 03D0 */ jr     $ra
/* 03D4 */ nop
/* 03D8 */ nop
/* 03DC */ nop

dll_rodata
ro_0:
    .word 0x4479C000  # 999f
ro_4:
    .word 0x4479C000  # 999f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x000000FF
data_8:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
