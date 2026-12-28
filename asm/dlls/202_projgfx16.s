# DLL 202 (id 0x2010): projgfx16 (effect script for projgfx (DLL 15))
# text 0x4C0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx16_ctor
dll_dtor   projgfx16_dtor
dll_export projgfx16_createWallCurrent  # 0
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import gDLL_projgfx, 0x14
dll_gp_relocs
    .word projgfx16_createWallCurrent
dll_data_relocs
dll_got_end

dll_text

glabel projgfx16_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx16_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon from 60 units left to right with random heights; used by WL_Wallpower
# export 0
glabel projgfx16_createWallCurrent
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1A8
/* 0028 */ sdc1   $f20, 0x18($sp)
/* 002C */ mtc1   $zero, $f20
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a0, 0x1A8($sp)
/* 003C */ sw     $a1, 0x1AC($sp)
/* 0040 */ sw     $a2, 0x1B0($sp)
/* 0044 */ lui    $at, 0x8
/* 0048 */ ori    $at, $at, 0x84
/* 004C */ or     $t6, $a3, $at
/* 0050 */ lw     $t9, GOT_mathRnd($gp)
/* 0054 */ lui    $at, 0xC270
/* 0058 */ mtc1   $at, $f4
/* 005C */ addiu  $t7, $zero, 0x8
/* 0060 */ sw     $t6, 0x74($sp)
/* 0064 */ sw     $t7, 0x78($sp)
/* 0068 */ swc1   $f20, 0xD0($sp)
/* 006C */ swc1   $f20, 0xF8($sp)
/* 0070 */ or     $a0, $zero, $zero
/* 0074 */ addiu  $a1, $zero, 0xA
/* 0078 */ jalr   $t9
/* 007C */ swc1   $f4, 0xA8($sp)
/* 0080 */ mtc1   $v0, $f6
/* 0084 */ lui    $at, 0xC234
/* 0088 */ mtc1   $at, $f10
/* 008C */ cvt.s.w $f8, $f6
/* 0090 */ lw     $gp, 0x20($sp)
/* 0094 */ or     $a0, $zero, $zero
/* 0098 */ addiu  $a1, $zero, 0x14
/* 009C */ lw     $t9, GOT_mathRnd($gp)
/* 00A0 */ add.s  $f16, $f8, $f10
/* 00A4 */ jalr   $t9
/* 00A8 */ swc1   $f16, 0xAC($sp)
/* 00AC */ mtc1   $v0, $f18
/* 00B0 */ lw     $gp, 0x20($sp)
/* 00B4 */ swc1   $f20, 0xFC($sp)
/* 00B8 */ cvt.s.w $f4, $f18
/* 00BC */ lw     $t9, GOT_mathRnd($gp)
/* 00C0 */ or     $a0, $zero, $zero
/* 00C4 */ addiu  $a1, $zero, 0xA
/* 00C8 */ jalr   $t9
/* 00CC */ swc1   $f4, 0xD4($sp)
/* 00D0 */ mtc1   $v0, $f6
/* 00D4 */ lui    $at, 0xC1F0
/* 00D8 */ mtc1   $at, $f10
/* 00DC */ cvt.s.w $f8, $f6
/* 00E0 */ lw     $gp, 0x20($sp)
/* 00E4 */ or     $a0, $zero, $zero
/* 00E8 */ addiu  $a1, $zero, 0x14
/* 00EC */ lw     $t9, GOT_mathRnd($gp)
/* 00F0 */ add.s  $f16, $f8, $f10
/* 00F4 */ jalr   $t9
/* 00F8 */ swc1   $f16, 0xB0($sp)
/* 00FC */ mtc1   $v0, $f18
/* 0100 */ lw     $gp, 0x20($sp)
/* 0104 */ swc1   $f20, 0x100($sp)
/* 0108 */ cvt.s.w $f4, $f18
/* 010C */ lw     $t9, GOT_mathRnd($gp)
/* 0110 */ or     $a0, $zero, $zero
/* 0114 */ addiu  $a1, $zero, 0xA
/* 0118 */ jalr   $t9
/* 011C */ swc1   $f4, 0xD8($sp)
/* 0120 */ mtc1   $v0, $f6
/* 0124 */ lui    $at, 0xC170
/* 0128 */ mtc1   $at, $f10
/* 012C */ cvt.s.w $f8, $f6
/* 0130 */ lw     $gp, 0x20($sp)
/* 0134 */ or     $a0, $zero, $zero
/* 0138 */ addiu  $a1, $zero, 0x14
/* 013C */ lw     $t9, GOT_mathRnd($gp)
/* 0140 */ add.s  $f16, $f8, $f10
/* 0144 */ jalr   $t9
/* 0148 */ swc1   $f16, 0xB4($sp)
/* 014C */ mtc1   $v0, $f18
/* 0150 */ lw     $gp, 0x20($sp)
/* 0154 */ swc1   $f20, 0x104($sp)
/* 0158 */ cvt.s.w $f4, $f18
/* 015C */ lw     $t9, GOT_mathRnd($gp)
/* 0160 */ or     $a0, $zero, $zero
/* 0164 */ addiu  $a1, $zero, 0xA
/* 0168 */ jalr   $t9
/* 016C */ swc1   $f4, 0xDC($sp)
/* 0170 */ mtc1   $v0, $f6
/* 0174 */ lw     $gp, 0x20($sp)
/* 0178 */ or     $a0, $zero, $zero
/* 017C */ cvt.s.w $f8, $f6
/* 0180 */ lw     $t9, GOT_mathRnd($gp)
/* 0184 */ addiu  $a1, $zero, 0x14
/* 0188 */ jalr   $t9
/* 018C */ swc1   $f8, 0xB8($sp)
/* 0190 */ mtc1   $v0, $f10
/* 0194 */ lw     $gp, 0x20($sp)
/* 0198 */ swc1   $f20, 0x108($sp)
/* 019C */ cvt.s.w $f16, $f10
/* 01A0 */ lw     $t9, GOT_mathRnd($gp)
/* 01A4 */ or     $a0, $zero, $zero
/* 01A8 */ addiu  $a1, $zero, 0xA
/* 01AC */ jalr   $t9
/* 01B0 */ swc1   $f16, 0xE0($sp)
/* 01B4 */ mtc1   $v0, $f18
/* 01B8 */ lui    $at, 0x4170
/* 01BC */ mtc1   $at, $f6
/* 01C0 */ cvt.s.w $f4, $f18
/* 01C4 */ lw     $gp, 0x20($sp)
/* 01C8 */ or     $a0, $zero, $zero
/* 01CC */ addiu  $a1, $zero, 0x14
/* 01D0 */ lw     $t9, GOT_mathRnd($gp)
/* 01D4 */ add.s  $f8, $f4, $f6
/* 01D8 */ jalr   $t9
/* 01DC */ swc1   $f8, 0xBC($sp)
/* 01E0 */ mtc1   $v0, $f10
/* 01E4 */ lw     $gp, 0x20($sp)
/* 01E8 */ swc1   $f20, 0x10C($sp)
/* 01EC */ cvt.s.w $f16, $f10
/* 01F0 */ lw     $t9, GOT_mathRnd($gp)
/* 01F4 */ or     $a0, $zero, $zero
/* 01F8 */ addiu  $a1, $zero, 0xA
/* 01FC */ jalr   $t9
/* 0200 */ swc1   $f16, 0xE4($sp)
/* 0204 */ mtc1   $v0, $f18
/* 0208 */ lui    $at, 0x41F0
/* 020C */ mtc1   $at, $f6
/* 0210 */ cvt.s.w $f4, $f18
/* 0214 */ lw     $gp, 0x20($sp)
/* 0218 */ or     $a0, $zero, $zero
/* 021C */ addiu  $a1, $zero, 0x14
/* 0220 */ lw     $t9, GOT_mathRnd($gp)
/* 0224 */ add.s  $f8, $f4, $f6
/* 0228 */ jalr   $t9
/* 022C */ swc1   $f8, 0xC0($sp)
/* 0230 */ mtc1   $v0, $f10
/* 0234 */ lw     $gp, 0x20($sp)
/* 0238 */ swc1   $f20, 0x110($sp)
/* 023C */ cvt.s.w $f16, $f10
/* 0240 */ lw     $t9, GOT_mathRnd($gp)
/* 0244 */ or     $a0, $zero, $zero
/* 0248 */ addiu  $a1, $zero, 0xA
/* 024C */ jalr   $t9
/* 0250 */ swc1   $f16, 0xE8($sp)
/* 0254 */ mtc1   $v0, $f18
/* 0258 */ lui    $at, 0x4234
/* 025C */ mtc1   $at, $f6
/* 0260 */ cvt.s.w $f4, $f18
/* 0264 */ lw     $gp, 0x20($sp)
/* 0268 */ or     $a0, $zero, $zero
/* 026C */ addiu  $a1, $zero, 0x14
/* 0270 */ lw     $t9, GOT_mathRnd($gp)
/* 0274 */ add.s  $f8, $f4, $f6
/* 0278 */ jalr   $t9
/* 027C */ swc1   $f8, 0xC4($sp)
/* 0280 */ mtc1   $v0, $f10
/* 0284 */ lw     $gp, 0x20($sp)
/* 0288 */ swc1   $f20, 0x114($sp)
/* 028C */ cvt.s.w $f16, $f10
/* 0290 */ lw     $t9, GOT_mathRnd($gp)
/* 0294 */ or     $a0, $zero, $zero
/* 0298 */ addiu  $a1, $zero, 0xA
/* 029C */ jalr   $t9
/* 02A0 */ swc1   $f16, 0xEC($sp)
/* 02A4 */ mtc1   $v0, $f18
/* 02A8 */ lui    $at, 0x4270
/* 02AC */ mtc1   $at, $f6
/* 02B0 */ cvt.s.w $f4, $f18
/* 02B4 */ lw     $gp, 0x20($sp)
/* 02B8 */ or     $a0, $zero, $zero
/* 02BC */ addiu  $a1, $zero, 0x14
/* 02C0 */ lw     $t9, GOT_mathRnd($gp)
/* 02C4 */ add.s  $f8, $f4, $f6
/* 02C8 */ jalr   $t9
/* 02CC */ swc1   $f8, 0xC8($sp)
/* 02D0 */ mtc1   $v0, $f18
/* 02D4 */ lw     $a1, 0x1A8($sp)
/* 02D8 */ lwc1   $f16, 0xC4($sp)
/* 02DC */ cvt.s.w $f18, $f18
/* 02E0 */ lwc1   $f14, 0xC8($sp)
/* 02E4 */ lwc1   $f12, 0xEC($sp)
/* 02E8 */ lwc1   $f10, 0x114($sp)
/* 02EC */ lw     $gp, 0x20($sp)
/* 02F0 */ sub.s  $f16, $f16, $f14
/* 02F4 */ swc1   $f18, 0xF0($sp)
/* 02F8 */ lwc1   $f18, 0xF0($sp)
/* 02FC */ lui    $at, 0xBF80
/* 0300 */ mtc1   $at, $f8
/* 0304 */ sub.s  $f12, $f12, $f18
/* 0308 */ lw     $v1, 0x1AC($sp)
/* 030C */ mul.s  $f16, $f16, $f8
/* 0310 */ swc1   $f20, 0x118($sp)
/* 0314 */ lwc1   $f6, 0x118($sp)
/* 0318 */ mul.s  $f12, $f12, $f8
/* 031C */ sb     $zero, 0x8E($sp)
/* 0320 */ sub.s  $f10, $f10, $f6
/* 0324 */ sw     $a1, 0x2C($sp)
/* 0328 */ lui    $at, 0x3F80
/* 032C */ add.s  $f14, $f16, $f14
/* 0330 */ mul.s  $f8, $f10, $f8
/* 0334 */ mtc1   $at, $f10
/* 0338 */ add.s  $f18, $f12, $f18
/* 033C */ swc1   $f14, 0xCC($sp)
/* 0340 */ lw     $at, GOT_ro($gp)
/* 0344 */ addiu  $t8, $zero, 0x3FFF
/* 0348 */ swc1   $f18, 0xF4($sp)
/* 034C */ add.s  $f6, $f8, $f6
/* 0350 */ lwc1   $f8, %lo(ro_0)($at)
/* 0354 */ addiu  $t9, $zero, 0x1
/* 0358 */ addiu  $t0, $zero, 0x1E
/* 035C */ swc1   $f6, 0x11C($sp)
/* 0360 */ lwc1   $f6, 0x18($a1)
/* 0364 */ addiu  $t1, $zero, -0x1
/* 0368 */ addiu  $t2, $zero, 0xA
/* 036C */ swc1   $f6, 0x3C($sp)
/* 0370 */ lwc1   $f6, 0x1C($a1)
/* 0374 */ addiu  $t3, $sp, 0xA8
/* 0378 */ addiu  $t4, $zero, 0x3
/* 037C */ swc1   $f6, 0x40($sp)
/* 0380 */ lwc1   $f6, 0x20($a1)
/* 0384 */ sh     $t8, 0x32($sp)
/* 0388 */ sb     $t9, 0x8F($sp)
/* 038C */ sw     $t0, 0x70($sp)
/* 0390 */ sb     $t1, 0x94($sp)
/* 0394 */ addiu  $t5, $zero, 0x1
/* 0398 */ sb     $t2, 0x96($sp)
/* 039C */ sw     $t3, 0x48($sp)
/* 03A0 */ sb     $t4, 0x97($sp)
/* 03A4 */ sw     $t5, 0x7C($sp)
/* 03A8 */ addiu  $t6, $zero, 0xFF
/* 03AC */ addiu  $t7, $zero, 0x12
/* 03B0 */ addiu  $t8, $zero, 0xFF
/* 03B4 */ addiu  $t9, $zero, 0xFF
/* 03B8 */ addiu  $t0, $zero, 0xFF
/* 03BC */ addiu  $t1, $zero, 0xFF
/* 03C0 */ addiu  $t2, $zero, 0xFF
/* 03C4 */ addiu  $t3, $zero, 0xFF
/* 03C8 */ addiu  $t4, $zero, 0xFF
/* 03CC */ addiu  $t5, $zero, 0xFF
/* 03D0 */ swc1   $f6, 0x44($sp)
/* 03D4 */ swc1   $f10, 0x38($sp)
/* 03D8 */ sh     $zero, 0x34($sp)
/* 03DC */ sh     $zero, 0x30($sp)
/* 03E0 */ swc1   $f20, 0x4C($sp)
/* 03E4 */ swc1   $f10, 0x64($sp)
/* 03E8 */ swc1   $f20, 0x50($sp)
/* 03EC */ swc1   $f20, 0x54($sp)
/* 03F0 */ sb     $zero, 0x93($sp)
/* 03F4 */ sb     $zero, 0x95($sp)
/* 03F8 */ sb     $zero, 0x92($sp)
/* 03FC */ sb     $t6, 0x90($sp)
/* 0400 */ sb     $t7, 0x91($sp)
/* 0404 */ swc1   $f8, 0x6C($sp)
/* 0408 */ sh     $zero, 0x80($sp)
/* 040C */ sh     $zero, 0x82($sp)
/* 0410 */ sh     $zero, 0x84($sp)
/* 0414 */ sb     $t8, 0x9C($sp)
/* 0418 */ sb     $t9, 0x9D($sp)
/* 041C */ sb     $t0, 0x9E($sp)
/* 0420 */ sb     $t1, 0x9F($sp)
/* 0424 */ sb     $t2, 0xA0($sp)
/* 0428 */ sb     $t3, 0xA1($sp)
/* 042C */ sb     $t4, 0xA2($sp)
/* 0430 */ bnez   $v1, .L448
/* 0434 */ sb     $t5, 0xA3($sp)
/* 0438 */ addiu  $t6, $zero, 0x1
/* 043C */ sh     $t6, 0x86($sp)
/* 0440 */ b      .L460
/* 0444 */ sh     $zero, 0x88($sp)
.L448:
/* 0448 */ addiu  $at, $zero, 0x1
/* 044C */ bne    $v1, $at, .L460
/* 0450 */ addiu  $t7, $zero, -0x2
/* 0454 */ addiu  $t8, $zero, 0x2
/* 0458 */ sh     $t7, 0x86($sp)
/* 045C */ sh     $t8, 0x88($sp)
.L460:
/* 0460 */ lw     $t1, GOT_gDLL_projgfx($gp)
/* 0464 */ addiu  $t9, $zero, 0x15C
/* 0468 */ addiu  $t0, $zero, 0x105
/* 046C */ lw     $t1, 0x0($t1)
/* 0470 */ sb     $zero, 0x98($sp)
/* 0474 */ sb     $zero, 0x99($sp)
/* 0478 */ sb     $zero, 0x9A($sp)
/* 047C */ sb     $zero, 0x9B($sp)
/* 0480 */ sh     $t9, 0x8A($sp)
/* 0484 */ sh     $t0, 0x8C($sp)
/* 0488 */ lw     $t2, 0x0($t1)
/* 048C */ addiu  $a0, $sp, 0x2C
/* 0490 */ or     $a2, $zero, $zero
/* 0494 */ lw     $t9, 0x8($t2)  # gDLL_projgfx[1]
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ lw     $gp, 0x20($sp)
/* 04A4 */ or     $v0, $zero, $zero
/* 04A8 */ lw     $ra, 0x24($sp)
/* 04AC */ ldc1   $f20, 0x18($sp)
/* 04B0 */ addiu  $sp, $sp, 0x1A8
/* 04B4 */ jr     $ra
/* 04B8 */ nop
/* 04BC */ nop

dll_rodata
ro_0:
    .asciz "?333"
    .balign 4
    .word 0x00000000
    .word 0x00000000
