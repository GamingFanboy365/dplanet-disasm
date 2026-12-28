# DLL 205 (id 0x2013): projgfx19 (effect script for projgfx (DLL 15))
# text 0x910, rodata 0x40, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx19_ctor
dll_dtor   projgfx19_dtor
dll_export projgfx19_func_18  # 0
dll_header_end

dll_got
got_import func_800155C4, 0x10
got_import D_8008C9BC, 0x14
dll_gp_relocs
    .word projgfx19_func_18
dll_data_relocs
dll_got_end

dll_text

glabel projgfx19_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx19_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel projgfx19_func_18
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1A8
/* 0028 */ sw     $a3, 0x1B4($sp)
/* 002C */ or     $a3, $a1, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x1A8($sp)
/* 003C */ sw     $a1, 0x1AC($sp)
/* 0040 */ sw     $a2, 0x1B0($sp)
/* 0044 */ addiu  $t6, $zero, 0x1
/* 0048 */ sw     $t6, 0x74($sp)
/* 004C */ bnez   $a3, .L31C
/* 0050 */ sw     $zero, 0x78($sp)
/* 0054 */ lw     $v0, 0x1C0($sp)
/* 0058 */ lui    $at, 0x420C
/* 005C */ bnel   $v0, $zero, .L70
/* 0060 */ mtc1   $zero, $f0
/* 0064 */ b      .L8FC
/* 0068 */ addiu  $v0, $zero, -0x1
/* 006C */ mtc1   $zero, $f0
.L70:
/* 0070 */ mtc1   $at, $f4
/* 0074 */ lw     $t7, 0x1A8($sp)
/* 0078 */ swc1   $f0, 0xAC($sp)
/* 007C */ swc1   $f0, 0xDC($sp)
/* 0080 */ swc1   $f4, 0xC4($sp)
/* 0084 */ lwc1   $f6, 0xC($v0)
/* 0088 */ lwc1   $f8, 0xC($t7)
/* 008C */ lui    $at, 0x4170
/* 0090 */ lw     $t9, GOT_func_800155C4($gp)
/* 0094 */ sub.s  $f10, $f6, $f8
/* 0098 */ addiu  $a0, $zero, -0x1E
/* 009C */ addiu  $a1, $zero, 0x1E
/* 00A0 */ swc1   $f10, 0xB8($sp)
/* 00A4 */ lwc1   $f4, 0x10($v0)
/* 00A8 */ lwc1   $f6, 0x10($t7)
/* 00AC */ mtc1   $at, $f10
/* 00B0 */ sub.s  $f8, $f4, $f6
/* 00B4 */ add.s  $f4, $f8, $f10
/* 00B8 */ swc1   $f4, 0xD0($sp)
/* 00BC */ lwc1   $f6, 0x14($v0)
/* 00C0 */ lwc1   $f8, 0x14($t7)
/* 00C4 */ sw     $a3, 0x1AC($sp)
/* 00C8 */ sub.s  $f10, $f6, $f8
/* 00CC */ jalr   $t9
/* 00D0 */ swc1   $f10, 0xE8($sp)
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ lwc1   $f0, 0xAC($sp)
/* 00DC */ lwc1   $f2, 0xB8($sp)
/* 00E0 */ lw     $at, GOT_ro($gp)
/* 00E4 */ mtc1   $v0, $f10
/* 00E8 */ sub.s  $f4, $f2, $f0
/* 00EC */ lwc1   $f6, %lo(ro_0)($at)
/* 00F0 */ lw     $t9, GOT_func_800155C4($gp)
/* 00F4 */ addiu  $a0, $zero, -0x1E
/* 00F8 */ mul.s  $f8, $f4, $f6
/* 00FC */ addiu  $a1, $zero, 0x1E
/* 0100 */ cvt.s.w $f4, $f10
/* 0104 */ add.s  $f6, $f4, $f0
/* 0108 */ add.s  $f10, $f8, $f6
/* 010C */ jalr   $t9
/* 0110 */ swc1   $f10, 0xB0($sp)
/* 0114 */ lw     $gp, 0x18($sp)
/* 0118 */ lwc1   $f2, 0xC4($sp)
/* 011C */ lwc1   $f4, 0xD0($sp)
/* 0120 */ lw     $at, GOT_ro($gp)
/* 0124 */ lw     $t9, GOT_func_800155C4($gp)
/* 0128 */ sub.s  $f8, $f4, $f2
/* 012C */ lwc1   $f6, %lo(ro_4)($at)
/* 0130 */ mtc1   $v0, $f4
/* 0134 */ addiu  $a0, $zero, -0x1E
/* 0138 */ mul.s  $f10, $f8, $f6
/* 013C */ addiu  $a1, $zero, 0x1E
/* 0140 */ cvt.s.w $f8, $f4
/* 0144 */ add.s  $f6, $f8, $f2
/* 0148 */ add.s  $f4, $f10, $f6
/* 014C */ jalr   $t9
/* 0150 */ swc1   $f4, 0xC8($sp)
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ lwc1   $f0, 0xE8($sp)
/* 015C */ lwc1   $f12, 0xDC($sp)
/* 0160 */ lw     $at, GOT_ro($gp)
/* 0164 */ mtc1   $v0, $f4
/* 0168 */ sub.s  $f8, $f0, $f12
/* 016C */ lwc1   $f10, %lo(ro_8)($at)
/* 0170 */ lw     $t9, GOT_func_800155C4($gp)
/* 0174 */ addiu  $a0, $zero, -0x1E
/* 0178 */ mul.s  $f6, $f8, $f10
/* 017C */ addiu  $a1, $zero, 0x1E
/* 0180 */ cvt.s.w $f8, $f4
/* 0184 */ add.s  $f10, $f8, $f12
/* 0188 */ add.s  $f4, $f6, $f10
/* 018C */ jalr   $t9
/* 0190 */ swc1   $f4, 0xE0($sp)
/* 0194 */ lwc1   $f0, 0xAC($sp)
/* 0198 */ lwc1   $f8, 0xB0($sp)
/* 019C */ lui    $at, 0xBF80
/* 01A0 */ mtc1   $at, $f10
/* 01A4 */ sub.s  $f6, $f8, $f0
/* 01A8 */ mtc1   $v0, $f8
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ addiu  $a0, $zero, -0x1E
/* 01B4 */ mul.s  $f4, $f6, $f10
/* 01B8 */ lw     $t9, GOT_func_800155C4($gp)
/* 01BC */ addiu  $a1, $zero, 0x1E
/* 01C0 */ cvt.s.w $f6, $f8
/* 01C4 */ add.s  $f10, $f6, $f0
/* 01C8 */ add.s  $f8, $f4, $f10
/* 01CC */ jalr   $t9
/* 01D0 */ swc1   $f8, 0xA8($sp)
/* 01D4 */ lwc1   $f2, 0xC4($sp)
/* 01D8 */ lwc1   $f6, 0xC8($sp)
/* 01DC */ lui    $at, 0xBF80
/* 01E0 */ mtc1   $at, $f10
/* 01E4 */ sub.s  $f4, $f6, $f2
/* 01E8 */ mtc1   $v0, $f6
/* 01EC */ lw     $gp, 0x18($sp)
/* 01F0 */ addiu  $a0, $zero, -0x1E
/* 01F4 */ mul.s  $f8, $f4, $f10
/* 01F8 */ lw     $t9, GOT_func_800155C4($gp)
/* 01FC */ addiu  $a1, $zero, 0x1E
/* 0200 */ cvt.s.w $f4, $f6
/* 0204 */ add.s  $f10, $f4, $f2
/* 0208 */ add.s  $f6, $f8, $f10
/* 020C */ jalr   $t9
/* 0210 */ swc1   $f6, 0xC0($sp)
/* 0214 */ lwc1   $f12, 0xDC($sp)
/* 0218 */ lwc1   $f4, 0xE0($sp)
/* 021C */ lui    $at, 0xBF80
/* 0220 */ mtc1   $at, $f10
/* 0224 */ sub.s  $f8, $f4, $f12
/* 0228 */ mtc1   $v0, $f4
/* 022C */ lw     $gp, 0x18($sp)
/* 0230 */ addiu  $a0, $zero, -0xA
/* 0234 */ mul.s  $f6, $f8, $f10
/* 0238 */ lw     $t9, GOT_func_800155C4($gp)
/* 023C */ addiu  $a1, $zero, 0xA
/* 0240 */ cvt.s.w $f8, $f4
/* 0244 */ add.s  $f10, $f8, $f12
/* 0248 */ add.s  $f4, $f6, $f10
/* 024C */ jalr   $t9
/* 0250 */ swc1   $f4, 0xD8($sp)
/* 0254 */ lw     $gp, 0x18($sp)
/* 0258 */ lwc1   $f0, 0xAC($sp)
/* 025C */ lwc1   $f2, 0xB8($sp)
/* 0260 */ lw     $at, GOT_ro($gp)
/* 0264 */ mtc1   $v0, $f4
/* 0268 */ sub.s  $f8, $f2, $f0
/* 026C */ lwc1   $f6, %lo(ro_C)($at)
/* 0270 */ lw     $t9, GOT_func_800155C4($gp)
/* 0274 */ addiu  $a0, $zero, -0xA
/* 0278 */ mul.s  $f10, $f8, $f6
/* 027C */ addiu  $a1, $zero, 0xA
/* 0280 */ cvt.s.w $f8, $f4
/* 0284 */ add.s  $f6, $f8, $f0
/* 0288 */ add.s  $f4, $f10, $f6
/* 028C */ jalr   $t9
/* 0290 */ swc1   $f4, 0xB4($sp)
/* 0294 */ lw     $gp, 0x18($sp)
/* 0298 */ lwc1   $f2, 0xC4($sp)
/* 029C */ lwc1   $f8, 0xD0($sp)
/* 02A0 */ lw     $at, GOT_ro($gp)
/* 02A4 */ lw     $t9, GOT_func_800155C4($gp)
/* 02A8 */ sub.s  $f10, $f8, $f2
/* 02AC */ lwc1   $f6, %lo(ro_10)($at)
/* 02B0 */ mtc1   $v0, $f8
/* 02B4 */ addiu  $a0, $zero, -0xA
/* 02B8 */ mul.s  $f4, $f10, $f6
/* 02BC */ addiu  $a1, $zero, 0xA
/* 02C0 */ cvt.s.w $f10, $f8
/* 02C4 */ add.s  $f6, $f10, $f2
/* 02C8 */ add.s  $f8, $f4, $f6
/* 02CC */ jalr   $t9
/* 02D0 */ swc1   $f8, 0xCC($sp)
/* 02D4 */ lw     $gp, 0x18($sp)
/* 02D8 */ lwc1   $f0, 0xE8($sp)
/* 02DC */ lwc1   $f12, 0xDC($sp)
/* 02E0 */ lw     $at, GOT_ro($gp)
/* 02E4 */ mtc1   $v0, $f8
/* 02E8 */ sub.s  $f10, $f0, $f12
/* 02EC */ lwc1   $f4, %lo(ro_14)($at)
/* 02F0 */ lwc1   $f2, 0xB8($sp)
/* 02F4 */ lwc1   $f14, 0xD0($sp)
/* 02F8 */ mul.s  $f6, $f10, $f4
/* 02FC */ swc1   $f0, 0xEC($sp)
/* 0300 */ swc1   $f2, 0xBC($sp)
/* 0304 */ swc1   $f14, 0xD4($sp)
/* 0308 */ cvt.s.w $f10, $f8
/* 030C */ add.s  $f4, $f10, $f12
/* 0310 */ add.s  $f8, $f6, $f4
/* 0314 */ b      .L6DC
/* 0318 */ swc1   $f8, 0xE4($sp)
.L31C:
/* 031C */ mtc1   $zero, $f2
/* 0320 */ addiu  $at, $zero, 0x1
/* 0324 */ swc1   $f2, 0xD0($sp)
/* 0328 */ swc1   $f2, 0xE8($sp)
/* 032C */ bne    $a3, $at, .L354
/* 0330 */ swc1   $f2, 0xB8($sp)
/* 0334 */ lui    $at, 0x432A
/* 0338 */ mtc1   $at, $f0
/* 033C */ lui    $at, 0x41A0
/* 0340 */ mtc1   $at, $f2
/* 0344 */ swc1   $f0, 0xAC($sp)
/* 0348 */ swc1   $f0, 0xDC($sp)
/* 034C */ b      .L3D8
/* 0350 */ swc1   $f2, 0xC4($sp)
.L354:
/* 0354 */ addiu  $at, $zero, 0x2
/* 0358 */ bne    $a3, $at, .L384
/* 035C */ lui    $at, 0x432A
/* 0360 */ mtc1   $at, $f0
/* 0364 */ lui    $at, 0xC32A
/* 0368 */ mtc1   $at, $f12
/* 036C */ lui    $at, 0x41A0
/* 0370 */ mtc1   $at, $f2
/* 0374 */ swc1   $f0, 0xAC($sp)
/* 0378 */ swc1   $f12, 0xDC($sp)
/* 037C */ b      .L3D8
/* 0380 */ swc1   $f2, 0xC4($sp)
.L384:
/* 0384 */ addiu  $at, $zero, 0x3
/* 0388 */ bne    $a3, $at, .L3B4
/* 038C */ lui    $at, 0x432A
/* 0390 */ mtc1   $at, $f12
/* 0394 */ lui    $at, 0xC32A
/* 0398 */ mtc1   $at, $f0
/* 039C */ lui    $at, 0x41A0
/* 03A0 */ mtc1   $at, $f2
/* 03A4 */ swc1   $f12, 0xDC($sp)
/* 03A8 */ swc1   $f0, 0xAC($sp)
/* 03AC */ b      .L3D8
/* 03B0 */ swc1   $f2, 0xC4($sp)
.L3B4:
/* 03B4 */ addiu  $at, $zero, 0x4
/* 03B8 */ bne    $a3, $at, .L3D8
/* 03BC */ lui    $at, 0xC32A
/* 03C0 */ mtc1   $at, $f0
/* 03C4 */ lui    $at, 0x41A0
/* 03C8 */ mtc1   $at, $f2
/* 03CC */ swc1   $f0, 0xAC($sp)
/* 03D0 */ swc1   $f0, 0xDC($sp)
/* 03D4 */ swc1   $f2, 0xC4($sp)
.L3D8:
/* 03D8 */ lw     $t9, GOT_func_800155C4($gp)
/* 03DC */ addiu  $a0, $zero, -0x12
/* 03E0 */ addiu  $a1, $zero, 0x12
/* 03E4 */ jalr   $t9
/* 03E8 */ sw     $a3, 0x1AC($sp)
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ lwc1   $f0, 0xAC($sp)
/* 03F4 */ lwc1   $f2, 0xB8($sp)
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ mtc1   $v0, $f8
/* 0400 */ sub.s  $f10, $f2, $f0
/* 0404 */ lwc1   $f6, %lo(ro_18)($at)
/* 0408 */ lw     $t9, GOT_func_800155C4($gp)
/* 040C */ addiu  $a0, $zero, -0x12
/* 0410 */ mul.s  $f4, $f10, $f6
/* 0414 */ addiu  $a1, $zero, 0x12
/* 0418 */ cvt.s.w $f10, $f8
/* 041C */ add.s  $f6, $f10, $f0
/* 0420 */ add.s  $f8, $f4, $f6
/* 0424 */ jalr   $t9
/* 0428 */ swc1   $f8, 0xB0($sp)
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lwc1   $f2, 0xC4($sp)
/* 0434 */ lwc1   $f14, 0xD0($sp)
/* 0438 */ lw     $at, GOT_ro($gp)
/* 043C */ mtc1   $v0, $f8
/* 0440 */ sub.s  $f10, $f14, $f2
/* 0444 */ lwc1   $f4, %lo(ro_1C)($at)
/* 0448 */ lw     $t9, GOT_func_800155C4($gp)
/* 044C */ addiu  $a0, $zero, -0x12
/* 0450 */ mul.s  $f6, $f10, $f4
/* 0454 */ addiu  $a1, $zero, 0x12
/* 0458 */ cvt.s.w $f10, $f8
/* 045C */ add.s  $f4, $f10, $f2
/* 0460 */ add.s  $f8, $f6, $f4
/* 0464 */ jalr   $t9
/* 0468 */ swc1   $f8, 0xC8($sp)
/* 046C */ lw     $gp, 0x18($sp)
/* 0470 */ lwc1   $f0, 0xE8($sp)
/* 0474 */ lwc1   $f12, 0xDC($sp)
/* 0478 */ lw     $at, GOT_ro($gp)
/* 047C */ mtc1   $v0, $f8
/* 0480 */ sub.s  $f10, $f0, $f12
/* 0484 */ lwc1   $f6, %lo(ro_20)($at)
/* 0488 */ lw     $t9, GOT_func_800155C4($gp)
/* 048C */ addiu  $a0, $zero, -0x12
/* 0490 */ mul.s  $f4, $f10, $f6
/* 0494 */ addiu  $a1, $zero, 0x12
/* 0498 */ cvt.s.w $f10, $f8
/* 049C */ add.s  $f6, $f10, $f12
/* 04A0 */ add.s  $f8, $f4, $f6
/* 04A4 */ jalr   $t9
/* 04A8 */ swc1   $f8, 0xE0($sp)
/* 04AC */ lwc1   $f0, 0xAC($sp)
/* 04B0 */ lwc1   $f10, 0xB0($sp)
/* 04B4 */ lui    $at, 0xBF80
/* 04B8 */ mtc1   $at, $f6
/* 04BC */ sub.s  $f4, $f10, $f0
/* 04C0 */ mtc1   $v0, $f10
/* 04C4 */ lw     $gp, 0x18($sp)
/* 04C8 */ addiu  $a0, $zero, -0x12
/* 04CC */ mul.s  $f8, $f4, $f6
/* 04D0 */ lw     $t9, GOT_func_800155C4($gp)
/* 04D4 */ addiu  $a1, $zero, 0x12
/* 04D8 */ cvt.s.w $f4, $f10
/* 04DC */ add.s  $f6, $f4, $f0
/* 04E0 */ add.s  $f10, $f8, $f6
/* 04E4 */ jalr   $t9
/* 04E8 */ swc1   $f10, 0xA8($sp)
/* 04EC */ lwc1   $f2, 0xC4($sp)
/* 04F0 */ lwc1   $f4, 0xC8($sp)
/* 04F4 */ lui    $at, 0xBF80
/* 04F8 */ mtc1   $at, $f6
/* 04FC */ sub.s  $f8, $f4, $f2
/* 0500 */ mtc1   $v0, $f4
/* 0504 */ lw     $gp, 0x18($sp)
/* 0508 */ addiu  $a0, $zero, -0x12
/* 050C */ mul.s  $f10, $f8, $f6
/* 0510 */ lw     $t9, GOT_func_800155C4($gp)
/* 0514 */ addiu  $a1, $zero, 0x12
/* 0518 */ cvt.s.w $f8, $f4
/* 051C */ add.s  $f6, $f8, $f2
/* 0520 */ add.s  $f4, $f10, $f6
/* 0524 */ jalr   $t9
/* 0528 */ swc1   $f4, 0xC0($sp)
/* 052C */ lwc1   $f12, 0xDC($sp)
/* 0530 */ lwc1   $f8, 0xE0($sp)
/* 0534 */ lui    $at, 0xBF80
/* 0538 */ mtc1   $at, $f6
/* 053C */ sub.s  $f10, $f8, $f12
/* 0540 */ mtc1   $v0, $f8
/* 0544 */ lw     $gp, 0x18($sp)
/* 0548 */ addiu  $a0, $zero, -0x12
/* 054C */ mul.s  $f4, $f10, $f6
/* 0550 */ lw     $t9, GOT_func_800155C4($gp)
/* 0554 */ addiu  $a1, $zero, 0x12
/* 0558 */ cvt.s.w $f10, $f8
/* 055C */ add.s  $f6, $f10, $f12
/* 0560 */ add.s  $f8, $f4, $f6
/* 0564 */ jalr   $t9
/* 0568 */ swc1   $f8, 0xD8($sp)
/* 056C */ lw     $gp, 0x18($sp)
/* 0570 */ lwc1   $f0, 0xAC($sp)
/* 0574 */ lwc1   $f2, 0xB8($sp)
/* 0578 */ lw     $at, GOT_ro($gp)
/* 057C */ mtc1   $v0, $f8
/* 0580 */ sub.s  $f10, $f2, $f0
/* 0584 */ lwc1   $f4, %lo(ro_24)($at)
/* 0588 */ lw     $t9, GOT_func_800155C4($gp)
/* 058C */ addiu  $a0, $zero, -0x12
/* 0590 */ mul.s  $f6, $f10, $f4
/* 0594 */ addiu  $a1, $zero, 0x12
/* 0598 */ cvt.s.w $f10, $f8
/* 059C */ add.s  $f4, $f10, $f0
/* 05A0 */ add.s  $f8, $f6, $f4
/* 05A4 */ jalr   $t9
/* 05A8 */ swc1   $f8, 0xB4($sp)
/* 05AC */ lw     $gp, 0x18($sp)
/* 05B0 */ lwc1   $f2, 0xC4($sp)
/* 05B4 */ lwc1   $f14, 0xD0($sp)
/* 05B8 */ lw     $at, GOT_ro($gp)
/* 05BC */ mtc1   $v0, $f8
/* 05C0 */ sub.s  $f10, $f14, $f2
/* 05C4 */ lwc1   $f6, %lo(ro_28)($at)
/* 05C8 */ lw     $t9, GOT_func_800155C4($gp)
/* 05CC */ addiu  $a0, $zero, -0x12
/* 05D0 */ mul.s  $f4, $f10, $f6
/* 05D4 */ addiu  $a1, $zero, 0x12
/* 05D8 */ cvt.s.w $f10, $f8
/* 05DC */ add.s  $f6, $f10, $f2
/* 05E0 */ add.s  $f8, $f4, $f6
/* 05E4 */ jalr   $t9
/* 05E8 */ swc1   $f8, 0xCC($sp)
/* 05EC */ lw     $gp, 0x18($sp)
/* 05F0 */ lwc1   $f0, 0xE8($sp)
/* 05F4 */ lwc1   $f12, 0xDC($sp)
/* 05F8 */ lw     $at, GOT_ro($gp)
/* 05FC */ mtc1   $v0, $f8
/* 0600 */ sub.s  $f10, $f0, $f12
/* 0604 */ lwc1   $f4, %lo(ro_2C)($at)
/* 0608 */ lw     $t9, GOT_func_800155C4($gp)
/* 060C */ addiu  $a0, $zero, -0x12
/* 0610 */ mul.s  $f6, $f10, $f4
/* 0614 */ addiu  $a1, $zero, 0x12
/* 0618 */ cvt.s.w $f10, $f8
/* 061C */ add.s  $f4, $f10, $f12
/* 0620 */ add.s  $f8, $f6, $f4
/* 0624 */ jalr   $t9
/* 0628 */ swc1   $f8, 0xE4($sp)
/* 062C */ lwc1   $f2, 0xB8($sp)
/* 0630 */ lwc1   $f10, 0xB4($sp)
/* 0634 */ lui    $at, 0xBF80
/* 0638 */ mtc1   $at, $f4
/* 063C */ sub.s  $f6, $f10, $f2
/* 0640 */ mtc1   $v0, $f10
/* 0644 */ lw     $gp, 0x18($sp)
/* 0648 */ addiu  $a0, $zero, -0x12
/* 064C */ mul.s  $f8, $f6, $f4
/* 0650 */ lw     $t9, GOT_func_800155C4($gp)
/* 0654 */ addiu  $a1, $zero, 0x12
/* 0658 */ cvt.s.w $f6, $f10
/* 065C */ add.s  $f4, $f6, $f2
/* 0660 */ add.s  $f10, $f8, $f4
/* 0664 */ jalr   $t9
/* 0668 */ swc1   $f10, 0xBC($sp)
/* 066C */ lwc1   $f14, 0xD0($sp)
/* 0670 */ lwc1   $f6, 0xCC($sp)
/* 0674 */ lui    $at, 0xBF80
/* 0678 */ mtc1   $at, $f4
/* 067C */ sub.s  $f8, $f6, $f14
/* 0680 */ mtc1   $v0, $f6
/* 0684 */ lw     $gp, 0x18($sp)
/* 0688 */ addiu  $a0, $zero, -0x12
/* 068C */ mul.s  $f10, $f8, $f4
/* 0690 */ lw     $t9, GOT_func_800155C4($gp)
/* 0694 */ addiu  $a1, $zero, 0x12
/* 0698 */ cvt.s.w $f8, $f6
/* 069C */ add.s  $f4, $f8, $f14
/* 06A0 */ add.s  $f6, $f10, $f4
/* 06A4 */ jalr   $t9
/* 06A8 */ swc1   $f6, 0xD4($sp)
/* 06AC */ lwc1   $f0, 0xE8($sp)
/* 06B0 */ lwc1   $f8, 0xE4($sp)
/* 06B4 */ lui    $at, 0xBF80
/* 06B8 */ mtc1   $at, $f4
/* 06BC */ sub.s  $f10, $f8, $f0
/* 06C0 */ mtc1   $v0, $f8
/* 06C4 */ lw     $gp, 0x18($sp)
/* 06C8 */ mul.s  $f6, $f10, $f4
/* 06CC */ cvt.s.w $f10, $f8
/* 06D0 */ add.s  $f4, $f10, $f0
/* 06D4 */ add.s  $f8, $f6, $f4
/* 06D8 */ swc1   $f8, 0xEC($sp)
.L6DC:
/* 06DC */ lw     $v0, 0x1A8($sp)
/* 06E0 */ sb     $zero, 0x8E($sp)
/* 06E4 */ sw     $zero, 0x2C($sp)
/* 06E8 */ beqz   $v0, .L70C
/* 06EC */ lui    $at, 0x3F80
/* 06F0 */ lwc1   $f10, 0x18($v0)
/* 06F4 */ swc1   $f10, 0x3C($sp)
/* 06F8 */ lwc1   $f6, 0x1C($v0)
/* 06FC */ swc1   $f6, 0x40($sp)
/* 0700 */ lwc1   $f4, 0x20($v0)
/* 0704 */ b      .L728
/* 0708 */ swc1   $f4, 0x44($sp)
.L70C:
/* 070C */ lw     $v1, 0x1B0($sp)
/* 0710 */ lwc1   $f8, 0xC($v1)
/* 0714 */ swc1   $f8, 0x3C($sp)
/* 0718 */ lwc1   $f10, 0x10($v1)
/* 071C */ swc1   $f10, 0x40($sp)
/* 0720 */ lwc1   $f6, 0x14($v1)
/* 0724 */ swc1   $f6, 0x44($sp)
.L728:
/* 0728 */ lw     $t9, GOT_func_800155C4($gp)
/* 072C */ mtc1   $at, $f4
/* 0730 */ mtc1   $zero, $f8
/* 0734 */ addiu  $t8, $zero, 0x2
/* 0738 */ sh     $zero, 0x34($sp)
/* 073C */ sh     $zero, 0x32($sp)
/* 0740 */ sh     $zero, 0x30($sp)
/* 0744 */ sb     $t8, 0x92($sp)
/* 0748 */ addiu  $a0, $zero, -0x2
/* 074C */ addiu  $a1, $zero, 0x2
/* 0750 */ swc1   $f4, 0x38($sp)
/* 0754 */ jalr   $t9
/* 0758 */ swc1   $f8, 0x4C($sp)
/* 075C */ lw     $gp, 0x18($sp)
/* 0760 */ mtc1   $v0, $f10
/* 0764 */ lw     $t0, 0x1AC($sp)
/* 0768 */ lw     $at, GOT_ro($gp)
/* 076C */ cvt.s.w $f6, $f10
/* 0770 */ mtc1   $zero, $f10
/* 0774 */ lwc1   $f4, %lo(ro_30)($at)
/* 0778 */ lui    $at, 0x3F80
/* 077C */ addiu  $t9, $zero, 0x1
/* 0780 */ sb     $t9, 0x8F($sp)
/* 0784 */ mul.s  $f8, $f6, $f4
/* 0788 */ mtc1   $at, $f6
/* 078C */ addiu  $t2, $zero, 0x14
/* 0790 */ swc1   $f10, 0x54($sp)
/* 0794 */ swc1   $f6, 0x64($sp)
/* 0798 */ bnez   $t0, .L7C4
/* 079C */ swc1   $f8, 0x50($sp)
/* 07A0 */ lw     $t9, GOT_func_800155C4($gp)
/* 07A4 */ or     $a0, $zero, $zero
/* 07A8 */ addiu  $a1, $zero, 0xC
/* 07AC */ jalr   $t9
/* 07B0 */ nop
/* 07B4 */ addiu  $t1, $v0, 0x2
/* 07B8 */ sw     $t1, 0x70($sp)
/* 07BC */ b      .L7C8
/* 07C0 */ lw     $gp, 0x18($sp)
.L7C4:
/* 07C4 */ sw     $t2, 0x70($sp)
.L7C8:
/* 07C8 */ lw     $t0, 0x1AC($sp)
/* 07CC */ addiu  $t3, $zero, 0x10
/* 07D0 */ addiu  $t4, $zero, -0x1
/* 07D4 */ addiu  $t5, $zero, 0x6
/* 07D8 */ addiu  $t6, $sp, 0xA8
/* 07DC */ addiu  $t7, $zero, 0x3
/* 07E0 */ addiu  $t8, $zero, 0x1
/* 07E4 */ addiu  $t9, $zero, 0xC
/* 07E8 */ sb     $t3, 0x93($sp)
/* 07EC */ sb     $t4, 0x94($sp)
/* 07F0 */ sb     $zero, 0x95($sp)
/* 07F4 */ sb     $t5, 0x96($sp)
/* 07F8 */ sw     $t6, 0x48($sp)
/* 07FC */ sb     $t7, 0x97($sp)
/* 0800 */ sw     $t8, 0x7C($sp)
/* 0804 */ sb     $zero, 0x90($sp)
/* 0808 */ bnez   $t0, .L850
/* 080C */ sb     $t9, 0x91($sp)
/* 0810 */ lw     $t9, GOT_func_800155C4($gp)
/* 0814 */ or     $a0, $zero, $zero
/* 0818 */ addiu  $a1, $zero, 0xC8
/* 081C */ jalr   $t9
/* 0820 */ nop
/* 0824 */ lw     $gp, 0x18($sp)
/* 0828 */ mtc1   $v0, $f4
/* 082C */ lw     $at, GOT_ro($gp)
/* 0830 */ cvt.s.w $f8, $f4
/* 0834 */ lwc1   $f10, %lo(ro_34)($at)
/* 0838 */ lui    $at, 0x4080
/* 083C */ mtc1   $at, $f4
/* 0840 */ mul.s  $f6, $f8, $f10
/* 0844 */ add.s  $f8, $f6, $f4
/* 0848 */ b      .L85C
/* 084C */ swc1   $f8, 0x6C($sp)
.L850:
/* 0850 */ lw     $at, GOT_ro($gp)
/* 0854 */ lwc1   $f10, %lo(ro_38)($at)
/* 0858 */ swc1   $f10, 0x6C($sp)
.L85C:
/* 085C */ addiu  $t1, $zero, 0xFF
/* 0860 */ sb     $t1, 0x9C($sp)
/* 0864 */ lw     $t1, GOT_D_8008C9BC($gp)
/* 0868 */ addiu  $t2, $zero, 0xFF
/* 086C */ addiu  $t3, $zero, 0xFF
/* 0870 */ lw     $t1, 0x0($t1)
/* 0874 */ addiu  $t4, $zero, 0xFF
/* 0878 */ addiu  $t5, $zero, 0xFF
/* 087C */ addiu  $t6, $zero, 0xFF
/* 0880 */ addiu  $t7, $zero, 0xFF
/* 0884 */ addiu  $t8, $zero, 0xFF
/* 0888 */ addiu  $t9, $zero, -0x10
/* 088C */ addiu  $t0, $zero, 0x2E
/* 0890 */ sh     $zero, 0x80($sp)
/* 0894 */ sh     $zero, 0x82($sp)
/* 0898 */ sh     $zero, 0x84($sp)
/* 089C */ sb     $t2, 0x9D($sp)
/* 08A0 */ sb     $t3, 0x9E($sp)
/* 08A4 */ sb     $t4, 0x9F($sp)
/* 08A8 */ sb     $t5, 0xA0($sp)
/* 08AC */ sb     $t6, 0xA1($sp)
/* 08B0 */ sb     $t7, 0xA2($sp)
/* 08B4 */ sb     $t8, 0xA3($sp)
/* 08B8 */ sh     $zero, 0x86($sp)
/* 08BC */ sh     $t9, 0x88($sp)
/* 08C0 */ sb     $zero, 0x98($sp)
/* 08C4 */ sb     $zero, 0x99($sp)
/* 08C8 */ sb     $zero, 0x9A($sp)
/* 08CC */ sb     $zero, 0x9B($sp)
/* 08D0 */ sh     $t0, 0x8A($sp)
/* 08D4 */ sh     $zero, 0x8C($sp)
/* 08D8 */ lw     $t2, 0x0($t1)
/* 08DC */ addiu  $a0, $sp, 0x2C
/* 08E0 */ lw     $a1, 0x1A8($sp)
/* 08E4 */ lw     $t9, 0x8($t2)  # D_8008C9BC[1]
/* 08E8 */ or     $a2, $zero, $zero
/* 08EC */ jalr   $t9
/* 08F0 */ nop
/* 08F4 */ lw     $gp, 0x18($sp)
/* 08F8 */ or     $v0, $zero, $zero
.L8FC:
/* 08FC */ lw     $ra, 0x1C($sp)
/* 0900 */ addiu  $sp, $sp, 0x1A8
/* 0904 */ jr     $ra
/* 0908 */ nop
/* 090C */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3EA8F5C3  # 0.33f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .word 0x3F28F5C3  # 0.66f
ro_14:
    .word 0x3F28F5C3  # 0.66f
ro_18:
    .word 0x3EA8F5C3  # 0.33f
ro_1C:
    .word 0x3EA8F5C3  # 0.33f
ro_20:
    .word 0x3EA8F5C3  # 0.33f
ro_24:
    .word 0x3F28F5C3  # 0.66f
ro_28:
    .word 0x3F28F5C3  # 0.66f
ro_2C:
    .word 0x3F28F5C3  # 0.66f
ro_30:
    .word 0x3DCCCCCD  # 0.1f
ro_34:
    .word 0x3C23D70A  # 0.01f
ro_38:
    .word 0x4039999A  # 2.9f
    .word 0x00000000
