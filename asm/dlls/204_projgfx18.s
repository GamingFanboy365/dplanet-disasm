# DLL 204 (id 0x2012): projgfx18 (effect script for projgfx (DLL 15))
# text 0x970, rodata 0x50, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx18_ctor
dll_dtor   projgfx18_dtor
dll_export projgfx18_func_18  # 0
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C9BC, 0x14
dll_gp_relocs
    .word projgfx18_func_18
dll_data_relocs
dll_got_end

dll_text

glabel projgfx18_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx18_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel projgfx18_func_18
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1A0
/* 0028 */ sw     $a3, 0x1AC($sp)
/* 002C */ or     $a3, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x1A0($sp)
/* 003C */ sw     $a1, 0x1A4($sp)
/* 0040 */ sw     $a2, 0x1A8($sp)
/* 0044 */ addiu  $t6, $zero, 0x1
/* 0048 */ sw     $t6, 0x6C($sp)
/* 004C */ bnez   $a3, .L3AC
/* 0050 */ sw     $zero, 0x70($sp)
/* 0054 */ mtc1   $zero, $f0
/* 0058 */ lw     $at, GOT_ro($gp)
/* 005C */ lw     $t7, 0x1A0($sp)
/* 0060 */ swc1   $f0, 0xB0($sp)
/* 0064 */ swc1   $f0, 0xC8($sp)
/* 0068 */ swc1   $f0, 0xE0($sp)
/* 006C */ lwc1   $f4, %lo(ro_0)($at)
/* 0070 */ lwc1   $f6, 0xC($t7)
/* 0074 */ lw     $at, GOT_ro($gp)
/* 0078 */ lw     $t9, GOT_func_800155C4($gp)
/* 007C */ sub.s  $f8, $f4, $f6
/* 0080 */ lwc1   $f10, %lo(ro_4)($at)
/* 0084 */ lw     $at, GOT_ro($gp)
/* 0088 */ addiu  $a0, $zero, -0x28
/* 008C */ swc1   $f8, 0xA4($sp)
/* 0090 */ lwc1   $f4, 0x10($t7)
/* 0094 */ lwc1   $f8, %lo(ro_8)($at)
/* 0098 */ addiu  $a1, $zero, 0x28
/* 009C */ sub.s  $f6, $f10, $f4
/* 00A0 */ swc1   $f6, 0xBC($sp)
/* 00A4 */ lwc1   $f10, 0x14($t7)
/* 00A8 */ sw     $a3, 0x1A4($sp)
/* 00AC */ sub.s  $f4, $f8, $f10
/* 00B0 */ jalr   $t9
/* 00B4 */ swc1   $f4, 0xD4($sp)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lwc1   $f0, 0xA4($sp)
/* 00C0 */ lwc1   $f2, 0xB0($sp)
/* 00C4 */ lw     $at, GOT_ro($gp)
/* 00C8 */ mtc1   $v0, $f4
/* 00CC */ sub.s  $f6, $f2, $f0
/* 00D0 */ lwc1   $f8, %lo(ro_C)($at)
/* 00D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 00D8 */ addiu  $a0, $zero, -0x28
/* 00DC */ mul.s  $f10, $f6, $f8
/* 00E0 */ addiu  $a1, $zero, 0x28
/* 00E4 */ cvt.s.w $f6, $f4
/* 00E8 */ add.s  $f8, $f6, $f0
/* 00EC */ add.s  $f4, $f10, $f8
/* 00F0 */ jalr   $t9
/* 00F4 */ swc1   $f4, 0xA8($sp)
/* 00F8 */ lw     $gp, 0x18($sp)
/* 00FC */ lwc1   $f0, 0xC8($sp)
/* 0100 */ lwc1   $f2, 0xBC($sp)
/* 0104 */ lw     $at, GOT_ro($gp)
/* 0108 */ mtc1   $v0, $f4
/* 010C */ sub.s  $f6, $f0, $f2
/* 0110 */ lwc1   $f10, %lo(ro_10)($at)
/* 0114 */ lw     $t9, GOT_func_800155C4($gp)
/* 0118 */ addiu  $a0, $zero, -0x28
/* 011C */ mul.s  $f8, $f6, $f10
/* 0120 */ addiu  $a1, $zero, 0x28
/* 0124 */ cvt.s.w $f6, $f4
/* 0128 */ add.s  $f10, $f6, $f2
/* 012C */ add.s  $f4, $f8, $f10
/* 0130 */ jalr   $t9
/* 0134 */ swc1   $f4, 0xC0($sp)
/* 0138 */ lw     $gp, 0x18($sp)
/* 013C */ lwc1   $f12, 0xD4($sp)
/* 0140 */ lwc1   $f14, 0xE0($sp)
/* 0144 */ lw     $at, GOT_ro($gp)
/* 0148 */ mtc1   $v0, $f4
/* 014C */ sub.s  $f6, $f14, $f12
/* 0150 */ lwc1   $f8, %lo(ro_14)($at)
/* 0154 */ lw     $t9, GOT_func_800155C4($gp)
/* 0158 */ addiu  $a0, $zero, -0x28
/* 015C */ mul.s  $f10, $f6, $f8
/* 0160 */ addiu  $a1, $zero, 0x28
/* 0164 */ cvt.s.w $f6, $f4
/* 0168 */ add.s  $f8, $f6, $f12
/* 016C */ add.s  $f4, $f10, $f8
/* 0170 */ jalr   $t9
/* 0174 */ swc1   $f4, 0xD8($sp)
/* 0178 */ lwc1   $f0, 0xA4($sp)
/* 017C */ lwc1   $f6, 0xA8($sp)
/* 0180 */ lui    $at, 0xBF80
/* 0184 */ mtc1   $at, $f8
/* 0188 */ sub.s  $f10, $f6, $f0
/* 018C */ mtc1   $v0, $f6
/* 0190 */ lw     $gp, 0x18($sp)
/* 0194 */ addiu  $a0, $zero, -0x28
/* 0198 */ mul.s  $f4, $f10, $f8
/* 019C */ lw     $t9, GOT_func_800155C4($gp)
/* 01A0 */ addiu  $a1, $zero, 0x28
/* 01A4 */ cvt.s.w $f10, $f6
/* 01A8 */ add.s  $f8, $f10, $f0
/* 01AC */ add.s  $f6, $f4, $f8
/* 01B0 */ jalr   $t9
/* 01B4 */ swc1   $f6, 0xA0($sp)
/* 01B8 */ lwc1   $f2, 0xBC($sp)
/* 01BC */ lwc1   $f10, 0xC0($sp)
/* 01C0 */ lui    $at, 0xBF80
/* 01C4 */ mtc1   $at, $f8
/* 01C8 */ sub.s  $f4, $f10, $f2
/* 01CC */ mtc1   $v0, $f10
/* 01D0 */ lw     $gp, 0x18($sp)
/* 01D4 */ addiu  $a0, $zero, -0x28
/* 01D8 */ mul.s  $f6, $f4, $f8
/* 01DC */ lw     $t9, GOT_func_800155C4($gp)
/* 01E0 */ addiu  $a1, $zero, 0x28
/* 01E4 */ cvt.s.w $f4, $f10
/* 01E8 */ add.s  $f8, $f4, $f2
/* 01EC */ add.s  $f10, $f6, $f8
/* 01F0 */ jalr   $t9
/* 01F4 */ swc1   $f10, 0xB8($sp)
/* 01F8 */ lwc1   $f12, 0xD4($sp)
/* 01FC */ lwc1   $f4, 0xD8($sp)
/* 0200 */ lui    $at, 0xBF80
/* 0204 */ mtc1   $at, $f8
/* 0208 */ sub.s  $f6, $f4, $f12
/* 020C */ mtc1   $v0, $f4
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ addiu  $a0, $zero, -0x28
/* 0218 */ mul.s  $f10, $f6, $f8
/* 021C */ lw     $t9, GOT_func_800155C4($gp)
/* 0220 */ addiu  $a1, $zero, 0x28
/* 0224 */ cvt.s.w $f6, $f4
/* 0228 */ add.s  $f8, $f6, $f12
/* 022C */ add.s  $f4, $f10, $f8
/* 0230 */ jalr   $t9
/* 0234 */ swc1   $f4, 0xD0($sp)
/* 0238 */ lw     $gp, 0x18($sp)
/* 023C */ lwc1   $f0, 0xA4($sp)
/* 0240 */ lwc1   $f2, 0xB0($sp)
/* 0244 */ lw     $at, GOT_ro($gp)
/* 0248 */ mtc1   $v0, $f4
/* 024C */ sub.s  $f6, $f2, $f0
/* 0250 */ lwc1   $f10, %lo(ro_18)($at)
/* 0254 */ lw     $t9, GOT_func_800155C4($gp)
/* 0258 */ addiu  $a0, $zero, -0x28
/* 025C */ mul.s  $f8, $f6, $f10
/* 0260 */ addiu  $a1, $zero, 0x28
/* 0264 */ cvt.s.w $f6, $f4
/* 0268 */ add.s  $f10, $f6, $f0
/* 026C */ add.s  $f4, $f8, $f10
/* 0270 */ jalr   $t9
/* 0274 */ swc1   $f4, 0xAC($sp)
/* 0278 */ lw     $gp, 0x18($sp)
/* 027C */ lwc1   $f0, 0xC8($sp)
/* 0280 */ lwc1   $f2, 0xBC($sp)
/* 0284 */ lw     $at, GOT_ro($gp)
/* 0288 */ mtc1   $v0, $f4
/* 028C */ sub.s  $f6, $f0, $f2
/* 0290 */ lwc1   $f8, %lo(ro_1C)($at)
/* 0294 */ lw     $t9, GOT_func_800155C4($gp)
/* 0298 */ addiu  $a0, $zero, -0x28
/* 029C */ mul.s  $f10, $f6, $f8
/* 02A0 */ addiu  $a1, $zero, 0x28
/* 02A4 */ cvt.s.w $f6, $f4
/* 02A8 */ add.s  $f8, $f6, $f2
/* 02AC */ add.s  $f4, $f10, $f8
/* 02B0 */ jalr   $t9
/* 02B4 */ swc1   $f4, 0xC4($sp)
/* 02B8 */ lw     $gp, 0x18($sp)
/* 02BC */ lwc1   $f12, 0xD4($sp)
/* 02C0 */ lwc1   $f14, 0xE0($sp)
/* 02C4 */ lw     $at, GOT_ro($gp)
/* 02C8 */ mtc1   $v0, $f4
/* 02CC */ sub.s  $f6, $f14, $f12
/* 02D0 */ lwc1   $f10, %lo(ro_20)($at)
/* 02D4 */ lw     $t9, GOT_func_800155C4($gp)
/* 02D8 */ addiu  $a0, $zero, -0x28
/* 02DC */ mul.s  $f8, $f6, $f10
/* 02E0 */ addiu  $a1, $zero, 0x28
/* 02E4 */ cvt.s.w $f6, $f4
/* 02E8 */ add.s  $f10, $f6, $f12
/* 02EC */ add.s  $f4, $f8, $f10
/* 02F0 */ jalr   $t9
/* 02F4 */ swc1   $f4, 0xDC($sp)
/* 02F8 */ lwc1   $f2, 0xB0($sp)
/* 02FC */ lwc1   $f6, 0xAC($sp)
/* 0300 */ lui    $at, 0xBF80
/* 0304 */ mtc1   $at, $f10
/* 0308 */ sub.s  $f8, $f6, $f2
/* 030C */ mtc1   $v0, $f6
/* 0310 */ lw     $gp, 0x18($sp)
/* 0314 */ addiu  $a0, $zero, -0x28
/* 0318 */ mul.s  $f4, $f8, $f10
/* 031C */ lw     $t9, GOT_func_800155C4($gp)
/* 0320 */ addiu  $a1, $zero, 0x28
/* 0324 */ cvt.s.w $f8, $f6
/* 0328 */ add.s  $f10, $f8, $f2
/* 032C */ add.s  $f6, $f4, $f10
/* 0330 */ jalr   $t9
/* 0334 */ swc1   $f6, 0xB4($sp)
/* 0338 */ lwc1   $f0, 0xC8($sp)
/* 033C */ lwc1   $f8, 0xC4($sp)
/* 0340 */ lui    $at, 0xBF80
/* 0344 */ mtc1   $at, $f10
/* 0348 */ sub.s  $f4, $f8, $f0
/* 034C */ mtc1   $v0, $f8
/* 0350 */ lw     $gp, 0x18($sp)
/* 0354 */ addiu  $a0, $zero, -0x28
/* 0358 */ mul.s  $f6, $f4, $f10
/* 035C */ lw     $t9, GOT_func_800155C4($gp)
/* 0360 */ addiu  $a1, $zero, 0x28
/* 0364 */ cvt.s.w $f4, $f8
/* 0368 */ add.s  $f10, $f4, $f0
/* 036C */ add.s  $f8, $f6, $f10
/* 0370 */ jalr   $t9
/* 0374 */ swc1   $f8, 0xCC($sp)
/* 0378 */ lwc1   $f14, 0xE0($sp)
/* 037C */ lwc1   $f4, 0xDC($sp)
/* 0380 */ lui    $at, 0xBF80
/* 0384 */ mtc1   $at, $f10
/* 0388 */ sub.s  $f6, $f4, $f14
/* 038C */ mtc1   $v0, $f4
/* 0390 */ lw     $gp, 0x18($sp)
/* 0394 */ mul.s  $f8, $f6, $f10
/* 0398 */ cvt.s.w $f6, $f4
/* 039C */ add.s  $f10, $f6, $f14
/* 03A0 */ add.s  $f4, $f8, $f10
/* 03A4 */ b      .L76C
/* 03A8 */ swc1   $f4, 0xE4($sp)
.L3AC:
/* 03AC */ mtc1   $zero, $f2
/* 03B0 */ addiu  $at, $zero, 0x1
/* 03B4 */ swc1   $f2, 0xC8($sp)
/* 03B8 */ swc1   $f2, 0xB0($sp)
/* 03BC */ bne    $a3, $at, .L3E4
/* 03C0 */ swc1   $f2, 0xE0($sp)
/* 03C4 */ lui    $at, 0x432A
/* 03C8 */ mtc1   $at, $f0
/* 03CC */ lui    $at, 0x41A0
/* 03D0 */ mtc1   $at, $f2
/* 03D4 */ swc1   $f0, 0xA4($sp)
/* 03D8 */ swc1   $f0, 0xD4($sp)
/* 03DC */ b      .L468
/* 03E0 */ swc1   $f2, 0xBC($sp)
.L3E4:
/* 03E4 */ addiu  $at, $zero, 0x2
/* 03E8 */ bne    $a3, $at, .L414
/* 03EC */ lui    $at, 0x432A
/* 03F0 */ mtc1   $at, $f0
/* 03F4 */ lui    $at, 0xC32A
/* 03F8 */ mtc1   $at, $f12
/* 03FC */ lui    $at, 0x41A0
/* 0400 */ mtc1   $at, $f2
/* 0404 */ swc1   $f0, 0xA4($sp)
/* 0408 */ swc1   $f12, 0xD4($sp)
/* 040C */ b      .L468
/* 0410 */ swc1   $f2, 0xBC($sp)
.L414:
/* 0414 */ addiu  $at, $zero, 0x3
/* 0418 */ bne    $a3, $at, .L444
/* 041C */ lui    $at, 0x432A
/* 0420 */ mtc1   $at, $f12
/* 0424 */ lui    $at, 0xC32A
/* 0428 */ mtc1   $at, $f0
/* 042C */ lui    $at, 0x41A0
/* 0430 */ mtc1   $at, $f2
/* 0434 */ swc1   $f12, 0xD4($sp)
/* 0438 */ swc1   $f0, 0xA4($sp)
/* 043C */ b      .L468
/* 0440 */ swc1   $f2, 0xBC($sp)
.L444:
/* 0444 */ addiu  $at, $zero, 0x4
/* 0448 */ bne    $a3, $at, .L468
/* 044C */ lui    $at, 0xC32A
/* 0450 */ mtc1   $at, $f0
/* 0454 */ lui    $at, 0x41A0
/* 0458 */ mtc1   $at, $f2
/* 045C */ swc1   $f0, 0xA4($sp)
/* 0460 */ swc1   $f0, 0xD4($sp)
/* 0464 */ swc1   $f2, 0xBC($sp)
.L468:
/* 0468 */ lw     $t9, GOT_func_800155C4($gp)
/* 046C */ addiu  $a0, $zero, -0x12
/* 0470 */ addiu  $a1, $zero, 0x12
/* 0474 */ jalr   $t9
/* 0478 */ sw     $a3, 0x1A4($sp)
/* 047C */ lw     $gp, 0x18($sp)
/* 0480 */ lwc1   $f0, 0xA4($sp)
/* 0484 */ lwc1   $f2, 0xB0($sp)
/* 0488 */ lw     $at, GOT_ro($gp)
/* 048C */ mtc1   $v0, $f4
/* 0490 */ sub.s  $f6, $f2, $f0
/* 0494 */ lwc1   $f8, %lo(ro_24)($at)
/* 0498 */ lw     $t9, GOT_func_800155C4($gp)
/* 049C */ addiu  $a0, $zero, -0x12
/* 04A0 */ mul.s  $f10, $f6, $f8
/* 04A4 */ addiu  $a1, $zero, 0x12
/* 04A8 */ cvt.s.w $f6, $f4
/* 04AC */ add.s  $f8, $f6, $f0
/* 04B0 */ add.s  $f4, $f10, $f8
/* 04B4 */ jalr   $t9
/* 04B8 */ swc1   $f4, 0xA8($sp)
/* 04BC */ lw     $gp, 0x18($sp)
/* 04C0 */ lwc1   $f0, 0xC8($sp)
/* 04C4 */ lwc1   $f2, 0xBC($sp)
/* 04C8 */ lw     $at, GOT_ro($gp)
/* 04CC */ mtc1   $v0, $f4
/* 04D0 */ sub.s  $f6, $f0, $f2
/* 04D4 */ lwc1   $f10, %lo(ro_28)($at)
/* 04D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 04DC */ addiu  $a0, $zero, -0x12
/* 04E0 */ mul.s  $f8, $f6, $f10
/* 04E4 */ addiu  $a1, $zero, 0x12
/* 04E8 */ cvt.s.w $f6, $f4
/* 04EC */ add.s  $f10, $f6, $f2
/* 04F0 */ add.s  $f4, $f8, $f10
/* 04F4 */ jalr   $t9
/* 04F8 */ swc1   $f4, 0xC0($sp)
/* 04FC */ lw     $gp, 0x18($sp)
/* 0500 */ lwc1   $f12, 0xD4($sp)
/* 0504 */ lwc1   $f14, 0xE0($sp)
/* 0508 */ lw     $at, GOT_ro($gp)
/* 050C */ mtc1   $v0, $f4
/* 0510 */ sub.s  $f6, $f14, $f12
/* 0514 */ lwc1   $f8, %lo(ro_2C)($at)
/* 0518 */ lw     $t9, GOT_func_800155C4($gp)
/* 051C */ addiu  $a0, $zero, -0x12
/* 0520 */ mul.s  $f10, $f6, $f8
/* 0524 */ addiu  $a1, $zero, 0x12
/* 0528 */ cvt.s.w $f6, $f4
/* 052C */ add.s  $f8, $f6, $f12
/* 0530 */ add.s  $f4, $f10, $f8
/* 0534 */ jalr   $t9
/* 0538 */ swc1   $f4, 0xD8($sp)
/* 053C */ lwc1   $f0, 0xA4($sp)
/* 0540 */ lwc1   $f6, 0xA8($sp)
/* 0544 */ lui    $at, 0xBF80
/* 0548 */ mtc1   $at, $f8
/* 054C */ sub.s  $f10, $f6, $f0
/* 0550 */ mtc1   $v0, $f6
/* 0554 */ lw     $gp, 0x18($sp)
/* 0558 */ addiu  $a0, $zero, -0x12
/* 055C */ mul.s  $f4, $f10, $f8
/* 0560 */ lw     $t9, GOT_func_800155C4($gp)
/* 0564 */ addiu  $a1, $zero, 0x12
/* 0568 */ cvt.s.w $f10, $f6
/* 056C */ add.s  $f8, $f10, $f0
/* 0570 */ add.s  $f6, $f4, $f8
/* 0574 */ jalr   $t9
/* 0578 */ swc1   $f6, 0xA0($sp)
/* 057C */ lwc1   $f2, 0xBC($sp)
/* 0580 */ lwc1   $f10, 0xC0($sp)
/* 0584 */ lui    $at, 0xBF80
/* 0588 */ mtc1   $at, $f8
/* 058C */ sub.s  $f4, $f10, $f2
/* 0590 */ mtc1   $v0, $f10
/* 0594 */ lw     $gp, 0x18($sp)
/* 0598 */ addiu  $a0, $zero, -0x12
/* 059C */ mul.s  $f6, $f4, $f8
/* 05A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05A4 */ addiu  $a1, $zero, 0x12
/* 05A8 */ cvt.s.w $f4, $f10
/* 05AC */ add.s  $f8, $f4, $f2
/* 05B0 */ add.s  $f10, $f6, $f8
/* 05B4 */ jalr   $t9
/* 05B8 */ swc1   $f10, 0xB8($sp)
/* 05BC */ lwc1   $f12, 0xD4($sp)
/* 05C0 */ lwc1   $f4, 0xD8($sp)
/* 05C4 */ lui    $at, 0xBF80
/* 05C8 */ mtc1   $at, $f8
/* 05CC */ sub.s  $f6, $f4, $f12
/* 05D0 */ mtc1   $v0, $f4
/* 05D4 */ lw     $gp, 0x18($sp)
/* 05D8 */ addiu  $a0, $zero, -0x12
/* 05DC */ mul.s  $f10, $f6, $f8
/* 05E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 05E4 */ addiu  $a1, $zero, 0x12
/* 05E8 */ cvt.s.w $f6, $f4
/* 05EC */ add.s  $f8, $f6, $f12
/* 05F0 */ add.s  $f4, $f10, $f8
/* 05F4 */ jalr   $t9
/* 05F8 */ swc1   $f4, 0xD0($sp)
/* 05FC */ lw     $gp, 0x18($sp)
/* 0600 */ lwc1   $f0, 0xA4($sp)
/* 0604 */ lwc1   $f2, 0xB0($sp)
/* 0608 */ lw     $at, GOT_ro($gp)
/* 060C */ mtc1   $v0, $f4
/* 0610 */ sub.s  $f6, $f2, $f0
/* 0614 */ lwc1   $f10, %lo(ro_30)($at)
/* 0618 */ lw     $t9, GOT_func_800155C4($gp)
/* 061C */ addiu  $a0, $zero, -0x12
/* 0620 */ mul.s  $f8, $f6, $f10
/* 0624 */ addiu  $a1, $zero, 0x12
/* 0628 */ cvt.s.w $f6, $f4
/* 062C */ add.s  $f10, $f6, $f0
/* 0630 */ add.s  $f4, $f8, $f10
/* 0634 */ jalr   $t9
/* 0638 */ swc1   $f4, 0xAC($sp)
/* 063C */ lw     $gp, 0x18($sp)
/* 0640 */ lwc1   $f0, 0xC8($sp)
/* 0644 */ lwc1   $f2, 0xBC($sp)
/* 0648 */ lw     $at, GOT_ro($gp)
/* 064C */ mtc1   $v0, $f4
/* 0650 */ sub.s  $f6, $f0, $f2
/* 0654 */ lwc1   $f8, %lo(ro_34)($at)
/* 0658 */ lw     $t9, GOT_func_800155C4($gp)
/* 065C */ addiu  $a0, $zero, -0x12
/* 0660 */ mul.s  $f10, $f6, $f8
/* 0664 */ addiu  $a1, $zero, 0x12
/* 0668 */ cvt.s.w $f6, $f4
/* 066C */ add.s  $f8, $f6, $f2
/* 0670 */ add.s  $f4, $f10, $f8
/* 0674 */ jalr   $t9
/* 0678 */ swc1   $f4, 0xC4($sp)
/* 067C */ lw     $gp, 0x18($sp)
/* 0680 */ lwc1   $f12, 0xD4($sp)
/* 0684 */ lwc1   $f14, 0xE0($sp)
/* 0688 */ lw     $at, GOT_ro($gp)
/* 068C */ mtc1   $v0, $f4
/* 0690 */ sub.s  $f6, $f14, $f12
/* 0694 */ lwc1   $f10, %lo(ro_38)($at)
/* 0698 */ lw     $t9, GOT_func_800155C4($gp)
/* 069C */ addiu  $a0, $zero, -0x12
/* 06A0 */ mul.s  $f8, $f6, $f10
/* 06A4 */ addiu  $a1, $zero, 0x12
/* 06A8 */ cvt.s.w $f6, $f4
/* 06AC */ add.s  $f10, $f6, $f12
/* 06B0 */ add.s  $f4, $f8, $f10
/* 06B4 */ jalr   $t9
/* 06B8 */ swc1   $f4, 0xDC($sp)
/* 06BC */ lwc1   $f2, 0xB0($sp)
/* 06C0 */ lwc1   $f6, 0xAC($sp)
/* 06C4 */ lui    $at, 0xBF80
/* 06C8 */ mtc1   $at, $f10
/* 06CC */ sub.s  $f8, $f6, $f2
/* 06D0 */ mtc1   $v0, $f6
/* 06D4 */ lw     $gp, 0x18($sp)
/* 06D8 */ addiu  $a0, $zero, -0x12
/* 06DC */ mul.s  $f4, $f8, $f10
/* 06E0 */ lw     $t9, GOT_func_800155C4($gp)
/* 06E4 */ addiu  $a1, $zero, 0x12
/* 06E8 */ cvt.s.w $f8, $f6
/* 06EC */ add.s  $f10, $f8, $f2
/* 06F0 */ add.s  $f6, $f4, $f10
/* 06F4 */ jalr   $t9
/* 06F8 */ swc1   $f6, 0xB4($sp)
/* 06FC */ lwc1   $f0, 0xC8($sp)
/* 0700 */ lwc1   $f8, 0xC4($sp)
/* 0704 */ lui    $at, 0xBF80
/* 0708 */ mtc1   $at, $f10
/* 070C */ sub.s  $f4, $f8, $f0
/* 0710 */ mtc1   $v0, $f8
/* 0714 */ lw     $gp, 0x18($sp)
/* 0718 */ addiu  $a0, $zero, -0x12
/* 071C */ mul.s  $f6, $f4, $f10
/* 0720 */ lw     $t9, GOT_func_800155C4($gp)
/* 0724 */ addiu  $a1, $zero, 0x12
/* 0728 */ cvt.s.w $f4, $f8
/* 072C */ add.s  $f10, $f4, $f0
/* 0730 */ add.s  $f8, $f6, $f10
/* 0734 */ jalr   $t9
/* 0738 */ swc1   $f8, 0xCC($sp)
/* 073C */ lwc1   $f14, 0xE0($sp)
/* 0740 */ lwc1   $f4, 0xDC($sp)
/* 0744 */ lui    $at, 0xBF80
/* 0748 */ mtc1   $at, $f10
/* 074C */ sub.s  $f6, $f4, $f14
/* 0750 */ mtc1   $v0, $f4
/* 0754 */ lw     $gp, 0x18($sp)
/* 0758 */ mul.s  $f8, $f6, $f10
/* 075C */ cvt.s.w $f6, $f4
/* 0760 */ add.s  $f10, $f6, $f14
/* 0764 */ add.s  $f4, $f8, $f10
/* 0768 */ swc1   $f4, 0xE4($sp)
.L76C:
/* 076C */ lw     $v0, 0x1A0($sp)
/* 0770 */ sb     $zero, 0x86($sp)
/* 0774 */ sw     $zero, 0x24($sp)
/* 0778 */ beqz   $v0, .L79C
/* 077C */ lui    $at, 0x3F80
/* 0780 */ lwc1   $f6, 0x18($v0)
/* 0784 */ swc1   $f6, 0x34($sp)
/* 0788 */ lwc1   $f8, 0x1C($v0)
/* 078C */ swc1   $f8, 0x38($sp)
/* 0790 */ lwc1   $f10, 0x20($v0)
/* 0794 */ b      .L7B8
/* 0798 */ swc1   $f10, 0x3C($sp)
.L79C:
/* 079C */ lw     $v1, 0x1A8($sp)
/* 07A0 */ lwc1   $f4, 0xC($v1)
/* 07A4 */ swc1   $f4, 0x34($sp)
/* 07A8 */ lwc1   $f6, 0x10($v1)
/* 07AC */ swc1   $f6, 0x38($sp)
/* 07B0 */ lwc1   $f8, 0x14($v1)
/* 07B4 */ swc1   $f8, 0x3C($sp)
.L7B8:
/* 07B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 07BC */ mtc1   $at, $f10
/* 07C0 */ mtc1   $zero, $f4
/* 07C4 */ addiu  $t8, $zero, 0x2
/* 07C8 */ sh     $zero, 0x2C($sp)
/* 07CC */ sh     $zero, 0x2A($sp)
/* 07D0 */ sh     $zero, 0x28($sp)
/* 07D4 */ sb     $t8, 0x8A($sp)
/* 07D8 */ addiu  $a0, $zero, -0x2
/* 07DC */ addiu  $a1, $zero, 0x2
/* 07E0 */ swc1   $f10, 0x30($sp)
/* 07E4 */ jalr   $t9
/* 07E8 */ swc1   $f4, 0x44($sp)
/* 07EC */ lw     $gp, 0x18($sp)
/* 07F0 */ mtc1   $v0, $f6
/* 07F4 */ lw     $t0, 0x1A4($sp)
/* 07F8 */ lw     $at, GOT_ro($gp)
/* 07FC */ cvt.s.w $f8, $f6
/* 0800 */ mtc1   $zero, $f6
/* 0804 */ lwc1   $f10, %lo(ro_3C)($at)
/* 0808 */ lui    $at, 0x3F80
/* 080C */ addiu  $t9, $zero, 0x1
/* 0810 */ sb     $t9, 0x87($sp)
/* 0814 */ mul.s  $f4, $f8, $f10
/* 0818 */ mtc1   $at, $f8
/* 081C */ addiu  $t2, $zero, 0x14
/* 0820 */ swc1   $f6, 0x4C($sp)
/* 0824 */ swc1   $f8, 0x5C($sp)
/* 0828 */ bnez   $t0, .L854
/* 082C */ swc1   $f4, 0x48($sp)
/* 0830 */ lw     $t9, GOT_func_800155C4($gp)
/* 0834 */ or     $a0, $zero, $zero
/* 0838 */ addiu  $a1, $zero, 0x1
/* 083C */ jalr   $t9
/* 0840 */ nop
/* 0844 */ addiu  $t1, $v0, 0x8
/* 0848 */ sw     $t1, 0x68($sp)
/* 084C */ b      .L858
/* 0850 */ lw     $gp, 0x18($sp)
.L854:
/* 0854 */ sw     $t2, 0x68($sp)
.L858:
/* 0858 */ lw     $t0, 0x1A4($sp)
/* 085C */ addiu  $t3, $zero, 0x10
/* 0860 */ addiu  $t4, $zero, -0x1
/* 0864 */ addiu  $t5, $zero, 0x6
/* 0868 */ addiu  $t6, $sp, 0xA0
/* 086C */ addiu  $t7, $zero, 0x3
/* 0870 */ addiu  $t8, $zero, 0x1
/* 0874 */ addiu  $t9, $zero, 0xC
/* 0878 */ sb     $t3, 0x8B($sp)
/* 087C */ sb     $t4, 0x8C($sp)
/* 0880 */ sb     $zero, 0x8D($sp)
/* 0884 */ sb     $t5, 0x8E($sp)
/* 0888 */ sw     $t6, 0x40($sp)
/* 088C */ sb     $t7, 0x8F($sp)
/* 0890 */ sw     $t8, 0x74($sp)
/* 0894 */ sb     $zero, 0x88($sp)
/* 0898 */ bnez   $t0, .L8B0
/* 089C */ sb     $t9, 0x89($sp)
/* 08A0 */ lw     $at, GOT_ro($gp)
/* 08A4 */ lwc1   $f10, %lo(ro_40)($at)
/* 08A8 */ b      .L8BC
/* 08AC */ swc1   $f10, 0x64($sp)
.L8B0:
/* 08B0 */ lw     $at, GOT_ro($gp)
/* 08B4 */ lwc1   $f4, %lo(ro_44)($at)
/* 08B8 */ swc1   $f4, 0x64($sp)
.L8BC:
/* 08BC */ addiu  $t1, $zero, 0xFF
/* 08C0 */ sb     $t1, 0x94($sp)
/* 08C4 */ lw     $t1, GOT_D_8008C9BC($gp)
/* 08C8 */ addiu  $t2, $zero, 0xFF
/* 08CC */ addiu  $t3, $zero, 0xFF
/* 08D0 */ lw     $t1, 0x0($t1)
/* 08D4 */ addiu  $t4, $zero, 0xFF
/* 08D8 */ addiu  $t5, $zero, 0xFF
/* 08DC */ addiu  $t6, $zero, 0xFF
/* 08E0 */ addiu  $t7, $zero, 0xFF
/* 08E4 */ addiu  $t8, $zero, 0xFF
/* 08E8 */ addiu  $t9, $zero, -0x10
/* 08EC */ addiu  $t0, $zero, 0x2E
/* 08F0 */ sh     $zero, 0x78($sp)
/* 08F4 */ sh     $zero, 0x7A($sp)
/* 08F8 */ sh     $zero, 0x7C($sp)
/* 08FC */ sb     $t2, 0x95($sp)
/* 0900 */ sb     $t3, 0x96($sp)
/* 0904 */ sb     $t4, 0x97($sp)
/* 0908 */ sb     $t5, 0x98($sp)
/* 090C */ sb     $t6, 0x99($sp)
/* 0910 */ sb     $t7, 0x9A($sp)
/* 0914 */ sb     $t8, 0x9B($sp)
/* 0918 */ sh     $zero, 0x7E($sp)
/* 091C */ sh     $t9, 0x80($sp)
/* 0920 */ sb     $zero, 0x90($sp)
/* 0924 */ sb     $zero, 0x91($sp)
/* 0928 */ sb     $zero, 0x92($sp)
/* 092C */ sb     $zero, 0x93($sp)
/* 0930 */ sh     $t0, 0x82($sp)
/* 0934 */ sh     $zero, 0x84($sp)
/* 0938 */ lw     $t2, 0x0($t1)
/* 093C */ addiu  $a0, $sp, 0x24
/* 0940 */ lw     $a1, 0x1A0($sp)
/* 0944 */ lw     $t9, 0x8($t2)  # D_8008C9BC[1]
/* 0948 */ or     $a2, $zero, $zero
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $gp, 0x18($sp)
/* 0958 */ or     $v0, $zero, $zero
/* 095C */ lw     $ra, 0x1C($sp)
/* 0960 */ addiu  $sp, $sp, 0x1A0
/* 0964 */ jr     $ra
/* 0968 */ nop
/* 096C */ nop

dll_rodata
ro_0:
    .word 0x46661800  # 14726f
ro_4:
    .word 0x44014000  # 517f
ro_8:
    .word 0x45349000  # 2889f
ro_C:
    .word 0x3EA8F5C3  # 0.33f
ro_10:
    .word 0x3EA8F5C3  # 0.33f
ro_14:
    .word 0x3EA8F5C3  # 0.33f
ro_18:
    .word 0x3F28F5C3  # 0.66f
ro_1C:
    .word 0x3F28F5C3  # 0.66f
ro_20:
    .word 0x3F28F5C3  # 0.66f
ro_24:
    .word 0x3EA8F5C3  # 0.33f
ro_28:
    .word 0x3EA8F5C3  # 0.33f
ro_2C:
    .word 0x3EA8F5C3  # 0.33f
ro_30:
    .word 0x3F28F5C3  # 0.66f
ro_34:
    .word 0x3F28F5C3  # 0.66f
ro_38:
    .word 0x3F28F5C3  # 0.66f
ro_3C:
    .word 0x3DCCCCCD  # 0.1f
ro_40:
    .word 0x410CCCCD  # 8.8f
ro_44:
    .word 0x4039999A  # 2.9f
    .word 0x00000000
    .word 0x00000000
