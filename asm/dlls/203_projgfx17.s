# DLL 203 (id 0x2011): projgfx17 (effect script for projgfx (DLL 15))
# text 0x4B0, rodata 0x10, data 0x20, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   projgfx17_ctor
dll_dtor   projgfx17_dtor
dll_export projgfx17_createShakyBeam  # 0
dll_header_end

dll_got
got_import vec3fRotate, 0x10
got_import mathRnd, 0x14
got_import gDLL_projgfx, 0x18
dll_gp_relocs
    .word projgfx17_createShakyBeam
dll_data_relocs
dll_got_end

dll_text

glabel projgfx17_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx17_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon from the object to the point arg2 with 10 units of random bend
# export 0
glabel projgfx17_createShakyBeam
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1E8
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sdc1   $f20, 0x10($sp)
/* 003C */ sw     $a1, 0x1EC($sp)
/* 0040 */ lw     $t7, GOT_data($gp)
/* 0044 */ addiu  $t6, $sp, 0x48
/* 0048 */ ori    $t1, $a3, 0x1
/* 004C */ addiu  $t7, $t7, %lo(data_0)
/* 0050 */ lw     $at, 0x0($t7)
/* 0054 */ lw     $t0, 0x4($t7)
/* 0058 */ sll    $t2, $a3, 7
/* 005C */ sw     $at, 0x0($t6)
/* 0060 */ lw     $at, 0x8($t7)
/* 0064 */ sw     $t0, 0x4($t6)
/* 0068 */ lw     $t0, 0xC($t7)
/* 006C */ sw     $at, 0x8($t6)
/* 0070 */ lw     $at, 0x10($t7)
/* 0074 */ sw     $t0, 0xC($t6)
/* 0078 */ lw     $t0, 0x14($t7)
/* 007C */ sw     $at, 0x10($t6)
/* 0080 */ lui    $at, 0x4120
/* 0084 */ bnez   $a2, .L94
/* 0088 */ sw     $t0, 0x14($t6)
/* 008C */ b      .L494
/* 0090 */ or     $v0, $zero, $zero
.L94:
/* 0094 */ mtc1   $zero, $f20
/* 0098 */ mtc1   $at, $f0
/* 009C */ sw     $t1, 0xA8($sp)
/* 00A0 */ swc1   $f20, 0xEC($sp)
/* 00A4 */ swc1   $f20, 0x11C($sp)
/* 00A8 */ bgez   $t2, .L118
/* 00AC */ swc1   $f0, 0x104($sp)
/* 00B0 */ lui    $at, 0x3F80
/* 00B4 */ mtc1   $at, $f4
/* 00B8 */ lw     $t9, GOT_vec3fRotate($gp)
/* 00BC */ swc1   $f20, 0xDC($sp)
/* 00C0 */ swc1   $f0, 0xE0($sp)
/* 00C4 */ swc1   $f20, 0xE4($sp)
/* 00C8 */ swc1   $f20, 0x3C($sp)
/* 00CC */ swc1   $f20, 0x40($sp)
/* 00D0 */ swc1   $f20, 0x44($sp)
/* 00D4 */ sh     $zero, 0x34($sp)
/* 00D8 */ sh     $zero, 0x32($sp)
/* 00DC */ swc1   $f4, 0x38($sp)
/* 00E0 */ lh     $t3, 0x0($s0)
/* 00E4 */ sw     $a2, 0x1F0($sp)
/* 00E8 */ addiu  $a0, $sp, 0x30
/* 00EC */ addiu  $a1, $sp, 0xDC
/* 00F0 */ jalr   $t9
/* 00F4 */ sh     $t3, 0x30($sp)
/* 00F8 */ lwc1   $f2, 0xDC($sp)
/* 00FC */ lwc1   $f12, 0xE0($sp)
/* 0100 */ lwc1   $f14, 0xE4($sp)
/* 0104 */ lw     $gp, 0x20($sp)
/* 0108 */ lw     $a2, 0x1F0($sp)
/* 010C */ swc1   $f2, 0xEC($sp)
/* 0110 */ swc1   $f12, 0x104($sp)
/* 0114 */ swc1   $f14, 0x11C($sp)
.L118:
/* 0118 */ lwc1   $f6, 0xC($a2)
/* 011C */ lwc1   $f8, 0xC($s0)
/* 0120 */ lw     $t9, GOT_mathRnd($gp)
/* 0124 */ or     $a0, $zero, $zero
/* 0128 */ sub.s  $f10, $f6, $f8
/* 012C */ addiu  $a1, $zero, 0x14
/* 0130 */ swc1   $f10, 0xF8($sp)
/* 0134 */ lwc1   $f4, 0x10($s0)
/* 0138 */ lwc1   $f18, 0x10($a2)
/* 013C */ sub.s  $f6, $f18, $f4
/* 0140 */ swc1   $f6, 0x110($sp)
/* 0144 */ lwc1   $f10, 0x14($s0)
/* 0148 */ lwc1   $f8, 0x14($a2)
/* 014C */ sub.s  $f18, $f8, $f10
/* 0150 */ jalr   $t9
/* 0154 */ swc1   $f18, 0x128($sp)
/* 0158 */ lw     $gp, 0x20($sp)
/* 015C */ addiu  $t4, $zero, 0xA
/* 0160 */ lwc1   $f2, 0xEC($sp)
/* 0164 */ lwc1   $f4, 0xF8($sp)
/* 0168 */ subu   $t5, $t4, $v0
/* 016C */ mtc1   $t5, $f10
/* 0170 */ lw     $at, GOT_ro($gp)
/* 0174 */ sub.s  $f6, $f4, $f2
/* 0178 */ lwc1   $f12, 0x104($sp)
/* 017C */ lwc1   $f0, %lo(ro_0)($at)
/* 0180 */ cvt.s.w $f18, $f10
/* 0184 */ lwc1   $f10, 0x110($sp)
/* 0188 */ mul.s  $f8, $f6, $f0
/* 018C */ lui    $at, 0x4100
/* 0190 */ lw     $t9, GOT_mathRnd($gp)
/* 0194 */ or     $a0, $zero, $zero
/* 0198 */ addiu  $a1, $zero, 0x14
/* 019C */ add.s  $f4, $f18, $f2
/* 01A0 */ sub.s  $f18, $f10, $f12
/* 01A4 */ add.s  $f6, $f8, $f4
/* 01A8 */ mul.s  $f8, $f18, $f0
/* 01AC */ mtc1   $at, $f4
/* 01B0 */ swc1   $f6, 0xF0($sp)
/* 01B4 */ add.s  $f6, $f4, $f12
/* 01B8 */ add.s  $f10, $f8, $f6
/* 01BC */ jalr   $t9
/* 01C0 */ swc1   $f10, 0x108($sp)
/* 01C4 */ lw     $gp, 0x20($sp)
/* 01C8 */ lui    $at, 0xBF80
/* 01CC */ mtc1   $at, $f0
/* 01D0 */ lwc1   $f14, 0x11C($sp)
/* 01D4 */ lwc1   $f18, 0x128($sp)
/* 01D8 */ lw     $at, GOT_ro($gp)
/* 01DC */ addiu  $t9, $zero, 0xA
/* 01E0 */ sub.s  $f4, $f18, $f14
/* 01E4 */ lwc1   $f8, %lo(ro_4)($at)
/* 01E8 */ subu   $t8, $t9, $v0
/* 01EC */ mtc1   $t8, $f10
/* 01F0 */ mul.s  $f6, $f4, $f8
/* 01F4 */ lwc1   $f2, 0xEC($sp)
/* 01F8 */ lwc1   $f8, 0xF0($sp)
/* 01FC */ lwc1   $f12, 0x104($sp)
/* 0200 */ lw     $t9, GOT_mathRnd($gp)
/* 0204 */ or     $a0, $zero, $zero
/* 0208 */ cvt.s.w $f18, $f10
/* 020C */ addiu  $a1, $zero, 0x14
/* 0210 */ sub.s  $f10, $f8, $f2
/* 0214 */ add.s  $f4, $f18, $f14
/* 0218 */ mul.s  $f18, $f10, $f0
/* 021C */ add.s  $f16, $f6, $f4
/* 0220 */ lwc1   $f4, 0x108($sp)
/* 0224 */ add.s  $f6, $f18, $f2
/* 0228 */ swc1   $f16, 0x120($sp)
/* 022C */ sub.s  $f8, $f4, $f12
/* 0230 */ swc1   $f6, 0xE8($sp)
/* 0234 */ sub.s  $f6, $f16, $f14
/* 0238 */ mul.s  $f10, $f8, $f0
/* 023C */ nop
/* 0240 */ mul.s  $f4, $f6, $f0
/* 0244 */ add.s  $f18, $f10, $f12
/* 0248 */ add.s  $f8, $f4, $f14
/* 024C */ swc1   $f18, 0x100($sp)
/* 0250 */ jalr   $t9
/* 0254 */ swc1   $f8, 0x118($sp)
/* 0258 */ lw     $gp, 0x20($sp)
/* 025C */ addiu  $t6, $zero, 0xA
/* 0260 */ lwc1   $f2, 0xEC($sp)
/* 0264 */ lwc1   $f10, 0xF8($sp)
/* 0268 */ subu   $t7, $t6, $v0
/* 026C */ mtc1   $t7, $f4
/* 0270 */ lw     $at, GOT_ro($gp)
/* 0274 */ sub.s  $f18, $f10, $f2
/* 0278 */ lwc1   $f12, 0x104($sp)
/* 027C */ lwc1   $f14, %lo(ro_8)($at)
/* 0280 */ cvt.s.w $f8, $f4
/* 0284 */ lwc1   $f4, 0x110($sp)
/* 0288 */ mul.s  $f6, $f18, $f14
/* 028C */ lui    $at, 0x4100
/* 0290 */ lw     $t9, GOT_mathRnd($gp)
/* 0294 */ or     $a0, $zero, $zero
/* 0298 */ addiu  $a1, $zero, 0x14
/* 029C */ add.s  $f10, $f8, $f2
/* 02A0 */ sub.s  $f8, $f4, $f12
/* 02A4 */ add.s  $f18, $f6, $f10
/* 02A8 */ mul.s  $f6, $f8, $f14
/* 02AC */ mtc1   $at, $f10
/* 02B0 */ swc1   $f18, 0xF4($sp)
/* 02B4 */ add.s  $f18, $f10, $f12
/* 02B8 */ add.s  $f4, $f6, $f18
/* 02BC */ jalr   $t9
/* 02C0 */ swc1   $f4, 0x10C($sp)
/* 02C4 */ lw     $gp, 0x20($sp)
/* 02C8 */ lui    $at, 0xBF80
/* 02CC */ mtc1   $at, $f0
/* 02D0 */ lwc1   $f8, 0x128($sp)
/* 02D4 */ lwc1   $f10, 0x11C($sp)
/* 02D8 */ lw     $at, GOT_ro($gp)
/* 02DC */ addiu  $t0, $zero, 0xA
/* 02E0 */ sub.s  $f6, $f8, $f10
/* 02E4 */ lwc1   $f18, %lo(ro_C)($at)
/* 02E8 */ subu   $t1, $t0, $v0
/* 02EC */ sb     $zero, 0xC2($sp)
/* 02F0 */ mul.s  $f4, $f6, $f18
/* 02F4 */ mtc1   $t1, $f6
/* 02F8 */ sw     $zero, 0x60($sp)
/* 02FC */ addiu  $t3, $zero, 0x1
/* 0300 */ lui    $at, 0x3F80
/* 0304 */ addiu  $t2, $zero, 0x2
/* 0308 */ cvt.s.w $f18, $f6
/* 030C */ addiu  $t4, $zero, 0x3
/* 0310 */ addiu  $t5, $zero, 0x10
/* 0314 */ addiu  $t9, $zero, -0x1
/* 0318 */ addiu  $t8, $zero, 0x6
/* 031C */ addiu  $t6, $sp, 0xE8
/* 0320 */ add.s  $f6, $f18, $f10
/* 0324 */ lwc1   $f10, 0xF4($sp)
/* 0328 */ addiu  $t7, $zero, 0x3
/* 032C */ addiu  $t0, $zero, 0x1
/* 0330 */ add.s  $f18, $f4, $f6
/* 0334 */ lwc1   $f4, 0xF8($sp)
/* 0338 */ addiu  $t1, $zero, 0xFF
/* 033C */ addiu  $a0, $sp, 0x60
/* 0340 */ sub.s  $f6, $f10, $f4
/* 0344 */ swc1   $f18, 0x124($sp)
/* 0348 */ or     $a1, $s0, $zero
/* 034C */ addiu  $a2, $zero, 0x1FE
/* 0350 */ mul.s  $f10, $f6, $f0
/* 0354 */ add.s  $f6, $f10, $f4
/* 0358 */ lwc1   $f4, 0x110($sp)
/* 035C */ lwc1   $f10, 0x10C($sp)
/* 0360 */ swc1   $f6, 0xFC($sp)
/* 0364 */ sub.s  $f6, $f10, $f4
/* 0368 */ mul.s  $f10, $f6, $f0
/* 036C */ add.s  $f6, $f10, $f4
/* 0370 */ sub.s  $f10, $f18, $f8
/* 0374 */ swc1   $f6, 0x114($sp)
/* 0378 */ mul.s  $f4, $f10, $f0
/* 037C */ add.s  $f6, $f4, $f8
/* 0380 */ mtc1   $at, $f8
/* 0384 */ swc1   $f6, 0x12C($sp)
/* 0388 */ lwc1   $f18, 0x18($s0)
/* 038C */ mtc1   $at, $f6
/* 0390 */ lui    $at, 0x4180
/* 0394 */ swc1   $f18, 0x70($sp)
/* 0398 */ lwc1   $f10, 0x1C($s0)
/* 039C */ mtc1   $at, $f18
/* 03A0 */ swc1   $f10, 0x74($sp)
/* 03A4 */ lwc1   $f4, 0x20($s0)
/* 03A8 */ sb     $t3, 0xC3($sp)
/* 03AC */ addiu  $t3, $zero, -0x4
/* 03B0 */ sh     $t3, 0xBA($sp)
/* 03B4 */ lw     $t3, GOT_gDLL_projgfx($gp)
/* 03B8 */ sb     $t2, 0xC6($sp)
/* 03BC */ addiu  $t2, $zero, 0x8
/* 03C0 */ lw     $t3, 0x0($t3)
/* 03C4 */ sw     $t4, 0xA4($sp)
/* 03C8 */ sb     $t5, 0xC7($sp)
/* 03CC */ sb     $t9, 0xC8($sp)
/* 03D0 */ sb     $t8, 0xCA($sp)
/* 03D4 */ sw     $t6, 0x7C($sp)
/* 03D8 */ sb     $t7, 0xCB($sp)
/* 03DC */ sw     $t0, 0xB0($sp)
/* 03E0 */ sb     $t1, 0xC4($sp)
/* 03E4 */ sb     $t2, 0xC5($sp)
/* 03E8 */ addiu  $t4, $zero, 0xFF
/* 03EC */ addiu  $t5, $zero, 0xFF
/* 03F0 */ addiu  $t9, $zero, 0xFF
/* 03F4 */ addiu  $t8, $zero, 0xA5
/* 03F8 */ addiu  $t6, $zero, 0xA5
/* 03FC */ addiu  $t7, $zero, 0xFF
/* 0400 */ addiu  $t0, $zero, 0xFF
/* 0404 */ addiu  $t1, $zero, 0x2E
/* 0408 */ addiu  $t2, $zero, 0xA5
/* 040C */ sh     $zero, 0x68($sp)
/* 0410 */ sh     $zero, 0x66($sp)
/* 0414 */ sh     $zero, 0x64($sp)
/* 0418 */ swc1   $f20, 0x88($sp)
/* 041C */ swc1   $f20, 0x84($sp)
/* 0420 */ swc1   $f20, 0x80($sp)
/* 0424 */ sb     $zero, 0xC9($sp)
/* 0428 */ sh     $zero, 0xB4($sp)
/* 042C */ sh     $zero, 0xB6($sp)
/* 0430 */ sh     $zero, 0xB8($sp)
/* 0434 */ sh     $zero, 0xBC($sp)
/* 0438 */ sb     $t4, 0xD0($sp)
/* 043C */ sb     $t5, 0xD1($sp)
/* 0440 */ sb     $t9, 0xD2($sp)
/* 0444 */ sb     $t8, 0xD4($sp)
/* 0448 */ sb     $t6, 0xD5($sp)
/* 044C */ sb     $t7, 0xD6($sp)
/* 0450 */ sb     $t0, 0xD7($sp)
/* 0454 */ sb     $zero, 0xCC($sp)
/* 0458 */ sb     $zero, 0xCD($sp)
/* 045C */ sb     $zero, 0xCE($sp)
/* 0460 */ sb     $zero, 0xCF($sp)
/* 0464 */ sh     $t1, 0xBE($sp)
/* 0468 */ sh     $t2, 0xC0($sp)
/* 046C */ swc1   $f8, 0x6C($sp)
/* 0470 */ swc1   $f6, 0x98($sp)
/* 0474 */ swc1   $f18, 0xA0($sp)
/* 0478 */ swc1   $f4, 0x78($sp)
/* 047C */ lw     $t4, 0x0($t3)
/* 0480 */ lw     $t9, 0x8($t4)  # gDLL_projgfx[1]
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ lw     $gp, 0x20($sp)
/* 0490 */ or     $v0, $zero, $zero
.L494:
/* 0494 */ lw     $ra, 0x24($sp)
/* 0498 */ ldc1   $f20, 0x10($sp)
/* 049C */ lw     $s0, 0x1C($sp)
/* 04A0 */ jr     $ra
/* 04A4 */ addiu  $sp, $sp, 0x1E8
/* 04A8 */ nop
/* 04AC */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
