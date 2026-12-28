# DLL 187 (id 0x2001): projgfx01 (effect script for projgfx (DLL 15))
# text 0x500, rodata 0x50, data 0x20, bss 0x0
.include "dll.inc"

dll_header 1, 1, 1
dll_ctor   projgfx01_ctor
dll_dtor   projgfx01_dtor
dll_export projgfx01_createThreeBolts  # 0
dll_header_end

dll_got
got_import gDLL_projgfx, 0x10
got_import mathRnd, 0x14
dll_gp_relocs
    .word projgfx01_createThreeBolts
dll_data_relocs
dll_got_end

dll_text

glabel projgfx01_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx01_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# three ribbons with random bends from the trail point of arg6 to the point arg2
# export 0
glabel projgfx01_createThreeBolts
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x218
/* 0028 */ sw     $s2, 0x4C($sp)
/* 002C */ sw     $s1, 0x48($sp)
/* 0030 */ sw     $s0, 0x44($sp)
/* 0034 */ sw     $a1, 0x21C($sp)
/* 0038 */ lw     $a1, 0x230($sp)
/* 003C */ or     $s0, $a0, $zero
/* 0040 */ or     $s1, $a3, $zero
/* 0044 */ or     $s2, $a2, $zero
/* 0048 */ sw     $ra, 0x5C($sp)
/* 004C */ sw     $gp, 0x58($sp)
/* 0050 */ sw     $s4, 0x54($sp)
/* 0054 */ sw     $s3, 0x50($sp)
/* 0058 */ sdc1   $f30, 0x38($sp)
/* 005C */ sdc1   $f28, 0x30($sp)
/* 0060 */ sdc1   $f26, 0x28($sp)
/* 0064 */ sdc1   $f24, 0x20($sp)
/* 0068 */ sdc1   $f22, 0x18($sp)
/* 006C */ sdc1   $f20, 0x10($sp)
/* 0070 */ lw     $t7, GOT_data($gp)
/* 0074 */ addiu  $t6, $sp, 0x80
/* 0078 */ addiu  $t7, $t7, %lo(data_0)
/* 007C */ lw     $at, 0x0($t7)
/* 0080 */ lw     $t0, 0x4($t7)
/* 0084 */ sw     $at, 0x0($t6)
/* 0088 */ sw     $t0, 0x4($t6)
/* 008C */ lw     $t0, 0xC($t7)
/* 0090 */ lw     $at, 0x8($t7)
/* 0094 */ sw     $t0, 0xC($t6)
/* 0098 */ sw     $at, 0x8($t6)
/* 009C */ lw     $at, 0x10($t7)
/* 00A0 */ lw     $t0, 0x14($t7)
/* 00A4 */ sw     $at, 0x10($t6)
/* 00A8 */ beqz   $a1, .LC0
/* 00AC */ sw     $t0, 0x14($t6)
/* 00B0 */ beqz   $s2, .LC0
/* 00B4 */ nop
/* 00B8 */ bnez   $s0, .LC8
/* 00BC */ lui    $at, 0x40C
.LC0:
/* 00C0 */ b      .L4C8
/* 00C4 */ or     $v0, $zero, $zero
.LC8:
/* 00C8 */ lw     $s4, GOT_gDLL_projgfx($gp)
/* 00CC */ ori    $at, $at, 0x1
/* 00D0 */ or     $t1, $s1, $at
/* 00D4 */ lw     $t2, 0x0($s4)
/* 00D8 */ sw     $t1, 0xE4($sp)
/* 00DC */ sw     $zero, 0xE8($sp)
/* 00E0 */ lw     $t3, 0x0($t2)
/* 00E4 */ or     $a0, $s2, $zero
/* 00E8 */ addiu  $a2, $sp, 0x68
/* 00EC */ lw     $t9, 0x20($t3)  # gDLL_projgfx[7]
/* 00F0 */ or     $a3, $zero, $zero
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ lwc1   $f4, 0x0($s2)
/* 0100 */ lwc1   $f6, 0x18($s0)
/* 0104 */ lw     $gp, 0x58($sp)
/* 0108 */ mtc1   $zero, $f30
/* 010C */ sub.s  $f8, $f4, $f6
/* 0110 */ lw     $at, GOT_ro($gp)
/* 0114 */ or     $s1, $zero, $zero
/* 0118 */ addiu  $s3, $sp, 0x9C
/* 011C */ swc1   $f8, 0x128($sp)
/* 0120 */ lwc1   $f16, 0x1C($s0)
/* 0124 */ lwc1   $f10, 0x4($s2)
/* 0128 */ lwc1   $f28, %lo(ro_40)($at)
/* 012C */ lw     $at, GOT_ro($gp)
/* 0130 */ sub.s  $f18, $f10, $f16
/* 0134 */ lwc1   $f10, 0x68($sp)
/* 0138 */ lwc1   $f26, %lo(ro_44)($at)
/* 013C */ lui    $at, 0xBF80
/* 0140 */ swc1   $f18, 0x140($sp)
/* 0144 */ lwc1   $f6, 0x20($s0)
/* 0148 */ lwc1   $f4, 0x8($s2)
/* 014C */ mtc1   $at, $f20
/* 0150 */ addiu  $s2, $sp, 0x118
/* 0154 */ sub.s  $f8, $f4, $f6
/* 0158 */ lwc1   $f4, 0x6C($sp)
/* 015C */ swc1   $f8, 0x158($sp)
/* 0160 */ lwc1   $f16, 0x18($s0)
/* 0164 */ sub.s  $f18, $f10, $f16
/* 0168 */ lwc1   $f10, 0x70($sp)
/* 016C */ swc1   $f18, 0x11C($sp)
/* 0170 */ lwc1   $f6, 0x1C($s0)
/* 0174 */ sub.s  $f8, $f4, $f6
/* 0178 */ swc1   $f8, 0x134($sp)
/* 017C */ lwc1   $f16, 0x20($s0)
/* 0180 */ sub.s  $f18, $f10, $f16
/* 0184 */ swc1   $f18, 0x14C($sp)
.L188:
/* 0188 */ lw     $t9, GOT_mathRnd($gp)
/* 018C */ addiu  $a0, $zero, -0x78
/* 0190 */ addiu  $a1, $zero, 0x78
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lwc1   $f22, 0x11C($sp)
/* 01A0 */ lwc1   $f4, 0x128($sp)
/* 01A4 */ mtc1   $v0, $f10
/* 01A8 */ lw     $gp, 0x58($sp)
/* 01AC */ sub.s  $f6, $f4, $f22
/* 01B0 */ or     $a0, $zero, $zero
/* 01B4 */ lw     $t9, GOT_mathRnd($gp)
/* 01B8 */ cvt.s.w $f16, $f10
/* 01BC */ mul.s  $f8, $f6, $f26
/* 01C0 */ addiu  $a1, $zero, 0x78
/* 01C4 */ add.s  $f18, $f16, $f22
/* 01C8 */ add.s  $f4, $f8, $f18
/* 01CC */ jalr   $t9
/* 01D0 */ swc1   $f4, 0x120($sp)
/* 01D4 */ lwc1   $f24, 0x134($sp)
/* 01D8 */ lwc1   $f6, 0x140($sp)
/* 01DC */ mtc1   $v0, $f8
/* 01E0 */ lw     $gp, 0x58($sp)
/* 01E4 */ sub.s  $f10, $f6, $f24
/* 01E8 */ addiu  $a0, $zero, -0x78
/* 01EC */ lw     $t9, GOT_mathRnd($gp)
/* 01F0 */ cvt.s.w $f18, $f8
/* 01F4 */ mul.s  $f16, $f10, $f26
/* 01F8 */ addiu  $a1, $zero, 0x78
/* 01FC */ add.s  $f4, $f18, $f24
/* 0200 */ add.s  $f6, $f16, $f4
/* 0204 */ jalr   $t9
/* 0208 */ swc1   $f6, 0x138($sp)
/* 020C */ lwc1   $f0, 0x14C($sp)
/* 0210 */ lwc1   $f10, 0x158($sp)
/* 0214 */ mtc1   $v0, $f16
/* 0218 */ lwc1   $f22, 0x11C($sp)
/* 021C */ sub.s  $f8, $f10, $f0
/* 0220 */ lwc1   $f10, 0x120($sp)
/* 0224 */ lwc1   $f24, 0x134($sp)
/* 0228 */ cvt.s.w $f4, $f16
/* 022C */ mul.s  $f18, $f8, $f26
/* 0230 */ lw     $gp, 0x58($sp)
/* 0234 */ addiu  $a0, $zero, -0x78
/* 0238 */ addiu  $a1, $zero, 0x78
/* 023C */ lw     $t9, GOT_mathRnd($gp)
/* 0240 */ sub.s  $f8, $f10, $f22
/* 0244 */ add.s  $f6, $f4, $f0
/* 0248 */ mul.s  $f16, $f8, $f20
/* 024C */ add.s  $f2, $f18, $f6
/* 0250 */ lwc1   $f18, 0x138($sp)
/* 0254 */ add.s  $f4, $f16, $f22
/* 0258 */ swc1   $f2, 0x150($sp)
/* 025C */ sub.s  $f6, $f18, $f24
/* 0260 */ swc1   $f4, 0x118($sp)
/* 0264 */ sub.s  $f16, $f2, $f0
/* 0268 */ mul.s  $f10, $f6, $f20
/* 026C */ nop
/* 0270 */ mul.s  $f4, $f16, $f20
/* 0274 */ add.s  $f8, $f10, $f24
/* 0278 */ add.s  $f18, $f4, $f0
/* 027C */ swc1   $f8, 0x130($sp)
/* 0280 */ jalr   $t9
/* 0284 */ swc1   $f18, 0x148($sp)
/* 0288 */ lwc1   $f22, 0x11C($sp)
/* 028C */ lwc1   $f6, 0x128($sp)
/* 0290 */ mtc1   $v0, $f16
/* 0294 */ lw     $gp, 0x58($sp)
/* 0298 */ sub.s  $f10, $f6, $f22
/* 029C */ or     $a0, $zero, $zero
/* 02A0 */ lw     $t9, GOT_mathRnd($gp)
/* 02A4 */ cvt.s.w $f4, $f16
/* 02A8 */ mul.s  $f8, $f10, $f28
/* 02AC */ addiu  $a1, $zero, 0x78
/* 02B0 */ add.s  $f18, $f4, $f22
/* 02B4 */ add.s  $f6, $f8, $f18
/* 02B8 */ jalr   $t9
/* 02BC */ swc1   $f6, 0x124($sp)
/* 02C0 */ lwc1   $f24, 0x134($sp)
/* 02C4 */ lwc1   $f10, 0x140($sp)
/* 02C8 */ mtc1   $v0, $f8
/* 02CC */ lw     $gp, 0x58($sp)
/* 02D0 */ sub.s  $f16, $f10, $f24
/* 02D4 */ addiu  $a0, $zero, -0x78
/* 02D8 */ lw     $t9, GOT_mathRnd($gp)
/* 02DC */ cvt.s.w $f18, $f8
/* 02E0 */ mul.s  $f4, $f16, $f28
/* 02E4 */ addiu  $a1, $zero, 0x78
/* 02E8 */ add.s  $f6, $f18, $f24
/* 02EC */ add.s  $f10, $f4, $f6
/* 02F0 */ jalr   $t9
/* 02F4 */ swc1   $f10, 0x13C($sp)
/* 02F8 */ lwc1   $f16, 0x158($sp)
/* 02FC */ lwc1   $f8, 0x14C($sp)
/* 0300 */ mtc1   $v0, $f6
/* 0304 */ sb     $zero, 0xFE($sp)
/* 0308 */ sub.s  $f18, $f16, $f8
/* 030C */ sw     $zero, 0x9C($sp)
/* 0310 */ lui    $at, 0x3F80
/* 0314 */ cvt.s.w $f10, $f6
/* 0318 */ mul.s  $f4, $f18, $f28
/* 031C */ addiu  $t7, $zero, 0x6
/* 0320 */ mtc1   $at, $f0
/* 0324 */ addiu  $t4, $zero, 0x2
/* 0328 */ addiu  $t5, $zero, 0x1
/* 032C */ add.s  $f18, $f10, $f8
/* 0330 */ lwc1   $f8, 0x128($sp)
/* 0334 */ lwc1   $f10, 0x124($sp)
/* 0338 */ addiu  $t8, $zero, 0x6
/* 033C */ add.s  $f6, $f4, $f18
/* 0340 */ addiu  $t6, $zero, -0x1
/* 0344 */ lui    $at, 0x3F40
/* 0348 */ sub.s  $f4, $f10, $f8
/* 034C */ swc1   $f6, 0x154($sp)
/* 0350 */ addiu  $t0, $zero, 0x5
/* 0354 */ addiu  $t1, $zero, 0x1
/* 0358 */ mul.s  $f18, $f4, $f20
/* 035C */ lwc1   $f4, 0x13C($sp)
/* 0360 */ addiu  $t3, $zero, 0x4
/* 0364 */ addiu  $t9, $zero, -0x8
/* 0368 */ addiu  $t2, $zero, 0xFF
/* 036C */ lw     $gp, 0x58($sp)
/* 0370 */ or     $a0, $s3, $zero
/* 0374 */ add.s  $f10, $f18, $f8
/* 0378 */ lwc1   $f18, 0x140($sp)
/* 037C */ or     $a1, $s0, $zero
/* 0380 */ or     $a2, $zero, $zero
/* 0384 */ sub.s  $f8, $f4, $f18
/* 0388 */ swc1   $f10, 0x12C($sp)
/* 038C */ mul.s  $f10, $f8, $f20
/* 0390 */ sub.s  $f8, $f6, $f16
/* 0394 */ add.s  $f4, $f10, $f18
/* 0398 */ mul.s  $f10, $f8, $f20
/* 039C */ swc1   $f4, 0x144($sp)
/* 03A0 */ add.s  $f18, $f10, $f16
/* 03A4 */ mtc1   $at, $f10
/* 03A8 */ swc1   $f18, 0x15C($sp)
/* 03AC */ lwc1   $f4, 0x18($s0)
/* 03B0 */ swc1   $f4, 0xAC($sp)
/* 03B4 */ lwc1   $f6, 0x1C($s0)
/* 03B8 */ swc1   $f6, 0xB0($sp)
/* 03BC */ lwc1   $f8, 0x20($s0)
/* 03C0 */ sb     $t7, 0x106($sp)
/* 03C4 */ sb     $t4, 0x102($sp)
/* 03C8 */ sb     $t5, 0xFF($sp)
/* 03CC */ sw     $t8, 0xE0($sp)
/* 03D0 */ sb     $t6, 0x104($sp)
/* 03D4 */ addiu  $t7, $zero, 0xFF
/* 03D8 */ addiu  $t4, $zero, 0xFF
/* 03DC */ addiu  $t5, $zero, 0xFF
/* 03E0 */ addiu  $t8, $zero, 0xFF
/* 03E4 */ addiu  $t6, $zero, 0xFF
/* 03E8 */ sb     $t7, 0x111($sp)
/* 03EC */ lw     $t7, 0x0($s4)
/* 03F0 */ sb     $t0, 0x107($sp)
/* 03F4 */ sw     $t1, 0xEC($sp)
/* 03F8 */ sb     $t3, 0x101($sp)
/* 03FC */ sh     $t9, 0xF6($sp)
/* 0400 */ sb     $t4, 0x10C($sp)
/* 0404 */ sb     $t5, 0x10D($sp)
/* 0408 */ sb     $t8, 0x10E($sp)
/* 040C */ sb     $t6, 0x110($sp)
/* 0410 */ addiu  $t0, $zero, 0xFF
/* 0414 */ addiu  $t1, $zero, 0xFF
/* 0418 */ addiu  $t3, $zero, 0x19
/* 041C */ addiu  $t9, $zero, 0x1
/* 0420 */ addiu  $t4, $zero, 0xB
/* 0424 */ addiu  $t5, $zero, 0x1
/* 0428 */ addiu  $t8, $zero, 0x2E
/* 042C */ addiu  $t6, $zero, 0x9E
/* 0430 */ sh     $zero, 0xA4($sp)
/* 0434 */ sh     $zero, 0xA2($sp)
/* 0438 */ sh     $zero, 0xA0($sp)
/* 043C */ swc1   $f30, 0xC4($sp)
/* 0440 */ swc1   $f30, 0xC0($sp)
/* 0444 */ swc1   $f30, 0xBC($sp)
/* 0448 */ sb     $zero, 0x103($sp)
/* 044C */ sb     $zero, 0x105($sp)
/* 0450 */ sw     $s2, 0xB8($sp)
/* 0454 */ sb     $t2, 0x100($sp)
/* 0458 */ sh     $zero, 0xF0($sp)
/* 045C */ sh     $zero, 0xF2($sp)
/* 0460 */ sh     $zero, 0xF4($sp)
/* 0464 */ sh     $zero, 0xF8($sp)
/* 0468 */ sb     $t0, 0x112($sp)
/* 046C */ sb     $t1, 0x10F($sp)
/* 0470 */ sb     $t2, 0x113($sp)
/* 0474 */ sb     $t3, 0x108($sp)
/* 0478 */ sb     $t9, 0x109($sp)
/* 047C */ sb     $t4, 0x10A($sp)
/* 0480 */ sb     $t5, 0x10B($sp)
/* 0484 */ sh     $t8, 0xFA($sp)
/* 0488 */ sh     $t6, 0xFC($sp)
/* 048C */ swc1   $f0, 0xA8($sp)
/* 0490 */ swc1   $f0, 0xD4($sp)
/* 0494 */ swc1   $f10, 0xDC($sp)
/* 0498 */ swc1   $f8, 0xB4($sp)
/* 049C */ lw     $t0, 0x0($t7)
/* 04A0 */ lw     $t9, 0x8($t0)  # gDLL_projgfx[1]
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ addiu  $s1, $s1, 0x1
/* 04B0 */ andi   $t1, $s1, 0xFF
/* 04B4 */ slti   $at, $t1, 0x3
/* 04B8 */ or     $s1, $t1, $zero
/* 04BC */ bnez   $at, .L188
/* 04C0 */ lw     $gp, 0x58($sp)
/* 04C4 */ or     $v0, $zero, $zero
.L4C8:
/* 04C8 */ lw     $ra, 0x5C($sp)
/* 04CC */ ldc1   $f20, 0x10($sp)
/* 04D0 */ ldc1   $f22, 0x18($sp)
/* 04D4 */ ldc1   $f24, 0x20($sp)
/* 04D8 */ ldc1   $f26, 0x28($sp)
/* 04DC */ ldc1   $f28, 0x30($sp)
/* 04E0 */ ldc1   $f30, 0x38($sp)
/* 04E4 */ lw     $s0, 0x44($sp)
/* 04E8 */ lw     $s1, 0x48($sp)
/* 04EC */ lw     $s2, 0x4C($sp)
/* 04F0 */ lw     $s3, 0x50($sp)
/* 04F4 */ lw     $s4, 0x54($sp)
/* 04F8 */ jr     $ra
/* 04FC */ addiu  $sp, $sp, 0x218

dll_rodata
ro_0:
    .asciz "was from %f %f %f to %f %f %f\n"
    .balign 4
    .asciz "now from %f %f %f to %f %f %f\n"
    .balign 4
ro_40:
    .word 0x3F28F5C3  # 0.66f
ro_44:
    .word 0x3EA8F5C3  # 0.33f
    .word 0x00000000
    .word 0x00000000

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
