# DLL 189 (id 0x2003): projgfx03 (effect script for projgfx (DLL 15))
# text 0x8E0, rodata 0x60, data 0x0, bss 0x0
.include "dll.inc"

dll_header 1, 1, 0
dll_ctor   projgfx03_ctor
dll_dtor   projgfx03_dtor
dll_export projgfx03_createColouredBeam  # 0
dll_header_end

dll_got
got_import vec3fRotate, 0x10
got_import mathRnd, 0x14
got_import gDLL_projgfx, 0x18
dll_gp_relocs
    .word projgfx03_createColouredBeam
dll_data_relocs
dll_got_end

dll_text

glabel projgfx03_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projgfx03_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# ribbon between the object and a turned offset; colour by type 0-5 and 10; used by CFMainCrystal
# export 0
glabel projgfx03_createColouredBeam
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x1E8
/* 0028 */ sw     $ra, 0x24($sp)
/* 002C */ sw     $gp, 0x20($sp)
/* 0030 */ sdc1   $f20, 0x18($sp)
/* 0034 */ sw     $a0, 0x1E8($sp)
/* 0038 */ sw     $a1, 0x1EC($sp)
/* 003C */ addiu  $v0, $zero, 0xA
/* 0040 */ lw     $t4, 0x1EC($sp)
/* 0044 */ mtc1   $zero, $f20
/* 0048 */ lui    $at, 0x400
/* 004C */ bne    $t4, $v0, .L60
/* 0050 */ ori    $at, $at, 0x101
/* 0054 */ ori    $t5, $a3, 0x101
/* 0058 */ b      .L68
/* 005C */ sw     $t5, 0xA8($sp)
.L60:
/* 0060 */ or     $t6, $a3, $at
/* 0064 */ sw     $t6, 0xA8($sp)
.L68:
/* 0068 */ lw     $t7, 0x1EC($sp)
/* 006C */ lui    $at, 0x3F80
/* 0070 */ mtc1   $at, $f4
/* 0074 */ slti   $at, $t7, 0x3
/* 0078 */ sw     $zero, 0xAC($sp)
/* 007C */ swc1   $f20, 0x54($sp)
/* 0080 */ swc1   $f20, 0x58($sp)
/* 0084 */ swc1   $f20, 0x5C($sp)
/* 0088 */ sh     $zero, 0x4C($sp)
/* 008C */ sh     $zero, 0x4A($sp)
/* 0090 */ sh     $zero, 0x48($sp)
/* 0094 */ beqz   $at, .L128
/* 0098 */ swc1   $f4, 0x50($sp)
/* 009C */ lwc1   $f6, 0xC($a2)
/* 00A0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 00A4 */ addiu  $a0, $sp, 0x48
/* 00A8 */ swc1   $f6, 0xDC($sp)
/* 00AC */ lwc1   $f10, 0x10($a2)
/* 00B0 */ addiu  $a1, $sp, 0xDC
/* 00B4 */ swc1   $f10, 0xE0($sp)
/* 00B8 */ lwc1   $f8, 0x14($a2)
/* 00BC */ jalr   $t9
/* 00C0 */ swc1   $f8, 0xE4($sp)
/* 00C4 */ lw     $gp, 0x20($sp)
/* 00C8 */ lui    $at, 0x4170
/* 00CC */ lwc1   $f16, 0xDC($sp)
/* 00D0 */ lw     $t9, GOT_vec3fRotate($gp)
/* 00D4 */ lwc1   $f18, 0xE0($sp)
/* 00D8 */ lwc1   $f4, 0xE4($sp)
/* 00DC */ mtc1   $at, $f6
/* 00E0 */ swc1   $f20, 0xDC($sp)
/* 00E4 */ swc1   $f20, 0xE4($sp)
/* 00E8 */ addiu  $a0, $sp, 0x48
/* 00EC */ addiu  $a1, $sp, 0xDC
/* 00F0 */ swc1   $f16, 0xEC($sp)
/* 00F4 */ swc1   $f18, 0x104($sp)
/* 00F8 */ swc1   $f4, 0x11C($sp)
/* 00FC */ jalr   $t9
/* 0100 */ swc1   $f6, 0xE0($sp)
/* 0104 */ lwc1   $f10, 0xDC($sp)
/* 0108 */ lwc1   $f8, 0xE0($sp)
/* 010C */ lwc1   $f4, 0xE4($sp)
/* 0110 */ lw     $gp, 0x20($sp)
/* 0114 */ lwc1   $f16, 0xEC($sp)
/* 0118 */ swc1   $f10, 0xF8($sp)
/* 011C */ swc1   $f8, 0x110($sp)
/* 0120 */ b      .L228
/* 0124 */ swc1   $f4, 0x128($sp)
.L128:
/* 0128 */ lw     $t8, 0x1EC($sp)
/* 012C */ bnel   $t8, $v0, .L1AC
/* 0130 */ lwc1   $f8, 0xC($a2)
/* 0134 */ lwc1   $f6, 0xC($a2)
/* 0138 */ lw     $t9, GOT_vec3fRotate($gp)
/* 013C */ addiu  $a0, $sp, 0x48
/* 0140 */ swc1   $f6, 0xDC($sp)
/* 0144 */ lwc1   $f10, 0x10($a2)
/* 0148 */ addiu  $a1, $sp, 0xDC
/* 014C */ swc1   $f10, 0xE0($sp)
/* 0150 */ lwc1   $f8, 0x14($a2)
/* 0154 */ jalr   $t9
/* 0158 */ swc1   $f8, 0xE4($sp)
/* 015C */ lw     $gp, 0x20($sp)
/* 0160 */ lwc1   $f4, 0xDC($sp)
/* 0164 */ lwc1   $f6, 0xE0($sp)
/* 0168 */ lw     $t9, GOT_vec3fRotate($gp)
/* 016C */ lwc1   $f10, 0xE4($sp)
/* 0170 */ swc1   $f20, 0xDC($sp)
/* 0174 */ swc1   $f20, 0xE0($sp)
/* 0178 */ swc1   $f20, 0xE4($sp)
/* 017C */ addiu  $a0, $sp, 0x48
/* 0180 */ addiu  $a1, $sp, 0xDC
/* 0184 */ swc1   $f4, 0xF8($sp)
/* 0188 */ swc1   $f6, 0x110($sp)
/* 018C */ jalr   $t9
/* 0190 */ swc1   $f10, 0x128($sp)
/* 0194 */ lw     $gp, 0x20($sp)
/* 0198 */ mov.s  $f16, $f20
/* 019C */ swc1   $f20, 0x11C($sp)
/* 01A0 */ b      .L228
/* 01A4 */ swc1   $f20, 0x104($sp)
/* 01A8 */ lwc1   $f8, 0xC($a2)
.L1AC:
/* 01AC */ lw     $t9, GOT_vec3fRotate($gp)
/* 01B0 */ addiu  $a0, $sp, 0x48
/* 01B4 */ swc1   $f8, 0xDC($sp)
/* 01B8 */ lwc1   $f4, 0x10($a2)
/* 01BC */ addiu  $a1, $sp, 0xDC
/* 01C0 */ swc1   $f4, 0xE0($sp)
/* 01C4 */ lwc1   $f6, 0x14($a2)
/* 01C8 */ jalr   $t9
/* 01CC */ swc1   $f6, 0xE4($sp)
/* 01D0 */ lw     $gp, 0x20($sp)
/* 01D4 */ lui    $at, 0x4170
/* 01D8 */ lwc1   $f10, 0xDC($sp)
/* 01DC */ lw     $t9, GOT_vec3fRotate($gp)
/* 01E0 */ lwc1   $f8, 0xE0($sp)
/* 01E4 */ lwc1   $f4, 0xE4($sp)
/* 01E8 */ mtc1   $at, $f6
/* 01EC */ swc1   $f20, 0xDC($sp)
/* 01F0 */ swc1   $f20, 0xE4($sp)
/* 01F4 */ addiu  $a0, $sp, 0x48
/* 01F8 */ addiu  $a1, $sp, 0xDC
/* 01FC */ swc1   $f10, 0xF8($sp)
/* 0200 */ swc1   $f8, 0x110($sp)
/* 0204 */ swc1   $f4, 0x128($sp)
/* 0208 */ jalr   $t9
/* 020C */ swc1   $f6, 0xE0($sp)
/* 0210 */ lwc1   $f18, 0xE0($sp)
/* 0214 */ lwc1   $f10, 0xE4($sp)
/* 0218 */ lw     $gp, 0x20($sp)
/* 021C */ lwc1   $f16, 0xDC($sp)
/* 0220 */ swc1   $f18, 0x104($sp)
/* 0224 */ swc1   $f10, 0x11C($sp)
.L228:
/* 0228 */ lw     $v0, 0x1EC($sp)
/* 022C */ addiu  $at, $zero, 0xA
/* 0230 */ lwc1   $f18, 0x104($sp)
/* 0234 */ bne    $v0, $at, .L3F4
/* 0238 */ lwc1   $f8, 0xF8($sp)
/* 023C */ lwc1   $f8, 0xF8($sp)
/* 0240 */ lw     $at, GOT_ro($gp)
/* 0244 */ lw     $t9, GOT_mathRnd($gp)
/* 0248 */ sub.s  $f4, $f8, $f16
/* 024C */ lwc1   $f6, %lo(ro_0)($at)
/* 0250 */ or     $a0, $zero, $zero
/* 0254 */ addiu  $a1, $zero, 0xA
/* 0258 */ mul.s  $f10, $f4, $f6
/* 025C */ swc1   $f16, 0xEC($sp)
/* 0260 */ add.s  $f8, $f10, $f16
/* 0264 */ jalr   $t9
/* 0268 */ swc1   $f8, 0xF0($sp)
/* 026C */ lw     $gp, 0x20($sp)
/* 0270 */ lwc1   $f18, 0x104($sp)
/* 0274 */ lwc1   $f4, 0x110($sp)
/* 0278 */ lui    $at, 0xBF80
/* 027C */ mtc1   $at, $f0
/* 0280 */ mtc1   $v0, $f8
/* 0284 */ lw     $at, GOT_ro($gp)
/* 0288 */ sub.s  $f6, $f4, $f18
/* 028C */ lwc1   $f12, 0x11C($sp)
/* 0290 */ lwc1   $f2, %lo(ro_4)($at)
/* 0294 */ cvt.s.w $f4, $f8
/* 0298 */ lwc1   $f16, 0xEC($sp)
/* 029C */ mul.s  $f10, $f6, $f2
/* 02A0 */ lw     $t9, GOT_mathRnd($gp)
/* 02A4 */ or     $a0, $zero, $zero
/* 02A8 */ addiu  $a1, $zero, 0xA
/* 02AC */ add.s  $f6, $f4, $f18
/* 02B0 */ lwc1   $f4, 0x128($sp)
/* 02B4 */ add.s  $f8, $f10, $f6
/* 02B8 */ sub.s  $f10, $f4, $f12
/* 02BC */ lwc1   $f4, 0xF0($sp)
/* 02C0 */ swc1   $f8, 0x108($sp)
/* 02C4 */ mul.s  $f6, $f10, $f2
/* 02C8 */ sub.s  $f10, $f4, $f16
/* 02CC */ add.s  $f8, $f6, $f12
/* 02D0 */ mul.s  $f6, $f10, $f0
/* 02D4 */ swc1   $f8, 0x120($sp)
/* 02D8 */ add.s  $f8, $f6, $f16
/* 02DC */ jalr   $t9
/* 02E0 */ swc1   $f8, 0xE8($sp)
/* 02E4 */ lwc1   $f18, 0x104($sp)
/* 02E8 */ lwc1   $f4, 0x108($sp)
/* 02EC */ mtc1   $v0, $f8
/* 02F0 */ lui    $at, 0xBF80
/* 02F4 */ sub.s  $f10, $f4, $f18
/* 02F8 */ mtc1   $at, $f0
/* 02FC */ lwc1   $f2, 0x11C($sp)
/* 0300 */ cvt.s.w $f4, $f8
/* 0304 */ mul.s  $f6, $f10, $f0
/* 0308 */ lw     $gp, 0x20($sp)
/* 030C */ lwc1   $f16, 0xEC($sp)
/* 0310 */ or     $a0, $zero, $zero
/* 0314 */ lw     $at, GOT_ro($gp)
/* 0318 */ add.s  $f10, $f4, $f18
/* 031C */ lwc1   $f4, 0x120($sp)
/* 0320 */ lw     $t9, GOT_mathRnd($gp)
/* 0324 */ addiu  $a1, $zero, 0xA
/* 0328 */ add.s  $f8, $f6, $f10
/* 032C */ sub.s  $f6, $f4, $f2
/* 0330 */ lwc1   $f4, 0xF8($sp)
/* 0334 */ swc1   $f8, 0x100($sp)
/* 0338 */ mul.s  $f10, $f6, $f0
/* 033C */ sub.s  $f6, $f4, $f16
/* 0340 */ add.s  $f8, $f10, $f2
/* 0344 */ lwc1   $f10, %lo(ro_8)($at)
/* 0348 */ swc1   $f8, 0x118($sp)
/* 034C */ mul.s  $f8, $f6, $f10
/* 0350 */ add.s  $f4, $f8, $f16
/* 0354 */ jalr   $t9
/* 0358 */ swc1   $f4, 0xF4($sp)
/* 035C */ lw     $gp, 0x20($sp)
/* 0360 */ lui    $at, 0xBF80
/* 0364 */ mtc1   $at, $f0
/* 0368 */ lwc1   $f2, 0x110($sp)
/* 036C */ lwc1   $f18, 0x104($sp)
/* 0370 */ lw     $at, GOT_ro($gp)
/* 0374 */ mtc1   $v0, $f4
/* 0378 */ sub.s  $f6, $f2, $f18
/* 037C */ lwc1   $f10, %lo(ro_C)($at)
/* 0380 */ lwc1   $f12, 0x128($sp)
/* 0384 */ lw     $at, GOT_ro($gp)
/* 0388 */ mul.s  $f8, $f6, $f10
/* 038C */ lw     $v0, 0x1EC($sp)
/* 0390 */ cvt.s.w $f6, $f4
/* 0394 */ lwc1   $f4, 0x11C($sp)
/* 0398 */ add.s  $f10, $f6, $f18
/* 039C */ sub.s  $f6, $f12, $f4
/* 03A0 */ add.s  $f14, $f8, $f10
/* 03A4 */ lwc1   $f8, %lo(ro_10)($at)
/* 03A8 */ mul.s  $f10, $f6, $f8
/* 03AC */ lwc1   $f8, 0xF8($sp)
/* 03B0 */ lwc1   $f6, 0xF4($sp)
/* 03B4 */ swc1   $f14, 0x10C($sp)
/* 03B8 */ add.s  $f16, $f10, $f4
/* 03BC */ sub.s  $f10, $f6, $f8
/* 03C0 */ swc1   $f16, 0x124($sp)
/* 03C4 */ mul.s  $f4, $f10, $f0
/* 03C8 */ sub.s  $f10, $f14, $f2
/* 03CC */ add.s  $f6, $f4, $f8
/* 03D0 */ mul.s  $f4, $f10, $f0
/* 03D4 */ swc1   $f6, 0xFC($sp)
/* 03D8 */ sub.s  $f6, $f16, $f12
/* 03DC */ add.s  $f8, $f4, $f2
/* 03E0 */ mul.s  $f10, $f6, $f0
/* 03E4 */ swc1   $f8, 0x114($sp)
/* 03E8 */ add.s  $f4, $f10, $f12
/* 03EC */ b      .L520
/* 03F0 */ swc1   $f4, 0x12C($sp)
.L3F4:
/* 03F4 */ lui    $at, 0xBF80
/* 03F8 */ mtc1   $at, $f0
/* 03FC */ lw     $at, GOT_ro($gp)
/* 0400 */ sub.s  $f2, $f8, $f16
/* 0404 */ swc1   $f8, 0x28($sp)
/* 0408 */ lwc1   $f6, %lo(ro_14)($at)
/* 040C */ lw     $at, GOT_ro($gp)
/* 0410 */ lwc1   $f8, 0x128($sp)
/* 0414 */ mul.s  $f10, $f2, $f6
/* 0418 */ lwc1   $f6, 0x110($sp)
/* 041C */ swc1   $f16, 0xEC($sp)
/* 0420 */ swc1   $f18, 0x104($sp)
/* 0424 */ swc1   $f6, 0x30($sp)
/* 0428 */ sub.s  $f12, $f6, $f18
/* 042C */ add.s  $f4, $f10, $f16
/* 0430 */ lwc1   $f10, %lo(ro_18)($at)
/* 0434 */ lw     $at, GOT_ro($gp)
/* 0438 */ mul.s  $f10, $f12, $f10
/* 043C */ swc1   $f4, 0xF0($sp)
/* 0440 */ swc1   $f4, 0x2C($sp)
/* 0444 */ lwc1   $f4, 0x11C($sp)
/* 0448 */ lwc1   $f6, %lo(ro_1C)($at)
/* 044C */ lw     $at, GOT_ro($gp)
/* 0450 */ sub.s  $f14, $f8, $f4
/* 0454 */ add.s  $f10, $f10, $f18
/* 0458 */ mul.s  $f6, $f14, $f6
/* 045C */ swc1   $f10, 0x108($sp)
/* 0460 */ swc1   $f10, 0x34($sp)
/* 0464 */ lwc1   $f10, 0x2C($sp)
/* 0468 */ add.s  $f6, $f6, $f4
/* 046C */ sub.s  $f10, $f10, $f16
/* 0470 */ swc1   $f6, 0x120($sp)
/* 0474 */ mul.s  $f10, $f10, $f0
/* 0478 */ add.s  $f10, $f10, $f16
/* 047C */ swc1   $f10, 0xE8($sp)
/* 0480 */ lwc1   $f10, 0x34($sp)
/* 0484 */ sub.s  $f10, $f10, $f18
/* 0488 */ mul.s  $f10, $f10, $f0
/* 048C */ add.s  $f10, $f10, $f18
/* 0490 */ swc1   $f10, 0x100($sp)
/* 0494 */ sub.s  $f10, $f6, $f4
/* 0498 */ mul.s  $f6, $f10, $f0
/* 049C */ add.s  $f10, $f6, $f4
/* 04A0 */ lwc1   $f6, %lo(ro_20)($at)
/* 04A4 */ lw     $at, GOT_ro($gp)
/* 04A8 */ swc1   $f10, 0x118($sp)
/* 04AC */ mul.s  $f10, $f2, $f6
/* 04B0 */ add.s  $f6, $f10, $f16
/* 04B4 */ lwc1   $f10, %lo(ro_24)($at)
/* 04B8 */ lw     $at, GOT_ro($gp)
/* 04BC */ swc1   $f6, 0xF4($sp)
/* 04C0 */ mul.s  $f6, $f12, $f10
/* 04C4 */ add.s  $f10, $f6, $f18
/* 04C8 */ lwc1   $f6, %lo(ro_28)($at)
/* 04CC */ swc1   $f10, 0x10C($sp)
/* 04D0 */ mul.s  $f10, $f14, $f6
/* 04D4 */ add.s  $f6, $f10, $f4
/* 04D8 */ lwc1   $f4, 0x28($sp)
/* 04DC */ lwc1   $f10, 0xF4($sp)
/* 04E0 */ swc1   $f6, 0x124($sp)
/* 04E4 */ sub.s  $f6, $f10, $f4
/* 04E8 */ mul.s  $f10, $f6, $f0
/* 04EC */ add.s  $f6, $f10, $f4
/* 04F0 */ lwc1   $f4, 0x30($sp)
/* 04F4 */ lwc1   $f10, 0x10C($sp)
/* 04F8 */ swc1   $f6, 0xFC($sp)
/* 04FC */ sub.s  $f6, $f10, $f4
/* 0500 */ mul.s  $f10, $f6, $f0
/* 0504 */ add.s  $f6, $f10, $f4
/* 0508 */ lwc1   $f10, 0x124($sp)
/* 050C */ sub.s  $f4, $f10, $f8
/* 0510 */ swc1   $f6, 0x114($sp)
/* 0514 */ mul.s  $f6, $f4, $f0
/* 0518 */ add.s  $f10, $f6, $f8
/* 051C */ swc1   $f10, 0x12C($sp)
.L520:
/* 0520 */ lw     $a1, 0x1E8($sp)
/* 0524 */ sb     $zero, 0xC2($sp)
/* 0528 */ sw     $zero, 0x60($sp)
/* 052C */ lwc1   $f4, 0xC($a1)
/* 0530 */ lui    $at, 0x3F80
/* 0534 */ mtc1   $at, $f0
/* 0538 */ swc1   $f4, 0x70($sp)
/* 053C */ lwc1   $f6, 0x10($a1)
/* 0540 */ addiu  $at, $zero, 0xA
/* 0544 */ addiu  $t2, $zero, 0x1
/* 0548 */ swc1   $f6, 0x74($sp)
/* 054C */ lwc1   $f8, 0x14($a1)
/* 0550 */ sh     $zero, 0x68($sp)
/* 0554 */ sh     $zero, 0x66($sp)
/* 0558 */ sh     $zero, 0x64($sp)
/* 055C */ swc1   $f0, 0x6C($sp)
/* 0560 */ bne    $v0, $at, .L574
/* 0564 */ swc1   $f8, 0x78($sp)
/* 0568 */ addiu  $t0, $zero, 0x1
/* 056C */ b      .L57C
/* 0570 */ sb     $t0, 0xC6($sp)
.L574:
/* 0574 */ addiu  $t1, $zero, 0x2
/* 0578 */ sb     $t1, 0xC6($sp)
.L57C:
/* 057C */ addiu  $t3, $zero, -0x1
/* 0580 */ addiu  $t9, $zero, 0x6
/* 0584 */ addiu  $t4, $sp, 0xE8
/* 0588 */ addiu  $t5, $zero, 0x1
/* 058C */ addiu  $t6, $zero, 0x1
/* 0590 */ addiu  $t7, $zero, 0xFF
/* 0594 */ addiu  $t8, $zero, 0xC
/* 0598 */ slti   $at, $v0, 0x3
/* 059C */ swc1   $f20, 0x80($sp)
/* 05A0 */ swc1   $f20, 0x84($sp)
/* 05A4 */ swc1   $f20, 0x88($sp)
/* 05A8 */ swc1   $f0, 0x98($sp)
/* 05AC */ sb     $t2, 0xC3($sp)
/* 05B0 */ sb     $zero, 0xC7($sp)
/* 05B4 */ sb     $t3, 0xC8($sp)
/* 05B8 */ sb     $zero, 0xC9($sp)
/* 05BC */ sb     $t9, 0xCA($sp)
/* 05C0 */ sw     $t4, 0x7C($sp)
/* 05C4 */ sb     $t5, 0xCB($sp)
/* 05C8 */ sw     $t6, 0xB0($sp)
/* 05CC */ sb     $t7, 0xC4($sp)
/* 05D0 */ beqz   $at, .L5F0
/* 05D4 */ sb     $t8, 0xC5($sp)
/* 05D8 */ addiu  $t0, $zero, 0x8
/* 05DC */ addiu  $t1, $zero, 0x168
/* 05E0 */ swc1   $f0, 0xA0($sp)
/* 05E4 */ sw     $t0, 0xA4($sp)
/* 05E8 */ b      .L62C
/* 05EC */ sh     $t1, 0xBE($sp)
.L5F0:
/* 05F0 */ addiu  $at, $zero, 0xA
/* 05F4 */ bne    $v0, $at, .L61C
/* 05F8 */ addiu  $t9, $zero, 0x6
/* 05FC */ lui    $at, 0x3F00
/* 0600 */ mtc1   $at, $f10
/* 0604 */ addiu  $t2, $zero, 0xC
/* 0608 */ addiu  $t3, $zero, 0xD9
/* 060C */ sw     $t2, 0xA4($sp)
/* 0610 */ sh     $t3, 0xBE($sp)
/* 0614 */ b      .L62C
/* 0618 */ swc1   $f10, 0xA0($sp)
.L61C:
/* 061C */ addiu  $t4, $zero, 0xD9
/* 0620 */ swc1   $f0, 0xA0($sp)
/* 0624 */ sw     $t9, 0xA4($sp)
/* 0628 */ sh     $t4, 0xBE($sp)
.L62C:
/* 062C */ sltiu  $at, $v0, 0xB
/* 0630 */ sh     $zero, 0xB4($sp)
/* 0634 */ sh     $zero, 0xB6($sp)
/* 0638 */ beqz   $at, .L84C
/* 063C */ sh     $zero, 0xB8($sp)
/* 0640 */ lw     $at, GOT_ro($gp)
/* 0644 */ sll    $t5, $v0, 2
/* 0648 */ addu   $at, $at, $t5
/* 064C */ lw     $t5, %lo(jtbl_2C)($at)
/* 0650 */ addu   $t5, $t5, $gp
/* 0654 */ jr     $t5
/* 0658 */ nop
.L65C:
/* 065C */ addiu  $t6, $zero, 0xFF
/* 0660 */ addiu  $t7, $zero, 0x32
/* 0664 */ addiu  $t8, $zero, 0x32
/* 0668 */ addiu  $t0, $zero, 0xFF
/* 066C */ addiu  $t1, $zero, 0xFF
/* 0670 */ addiu  $t2, $zero, 0xFF
/* 0674 */ addiu  $t3, $zero, 0xFF
/* 0678 */ addiu  $t9, $zero, 0x4
/* 067C */ sb     $t6, 0xD0($sp)
/* 0680 */ sb     $t7, 0xD1($sp)
/* 0684 */ sb     $t8, 0xD2($sp)
/* 0688 */ sb     $t0, 0xD4($sp)
/* 068C */ sb     $t1, 0xD5($sp)
/* 0690 */ sb     $t2, 0xD6($sp)
/* 0694 */ sb     $t3, 0xD7($sp)
/* 0698 */ sh     $t9, 0xBA($sp)
/* 069C */ b      .L884
/* 06A0 */ sh     $zero, 0xBC($sp)
.L6A4:
/* 06A4 */ addiu  $t4, $zero, 0x32
/* 06A8 */ addiu  $t5, $zero, 0xFF
/* 06AC */ addiu  $t6, $zero, 0x32
/* 06B0 */ addiu  $t7, $zero, 0xFF
/* 06B4 */ addiu  $t8, $zero, 0xFF
/* 06B8 */ addiu  $t0, $zero, 0xFF
/* 06BC */ addiu  $t1, $zero, 0xFF
/* 06C0 */ addiu  $t2, $zero, 0x4
/* 06C4 */ sb     $t4, 0xD0($sp)
/* 06C8 */ sb     $t5, 0xD1($sp)
/* 06CC */ sb     $t6, 0xD2($sp)
/* 06D0 */ sb     $t7, 0xD4($sp)
/* 06D4 */ sb     $t8, 0xD5($sp)
/* 06D8 */ sb     $t0, 0xD6($sp)
/* 06DC */ sb     $t1, 0xD7($sp)
/* 06E0 */ sh     $t2, 0xBA($sp)
/* 06E4 */ b      .L884
/* 06E8 */ sh     $zero, 0xBC($sp)
.L6EC:
/* 06EC */ addiu  $t3, $zero, 0x32
/* 06F0 */ addiu  $t9, $zero, 0x32
/* 06F4 */ addiu  $t4, $zero, 0xFF
/* 06F8 */ addiu  $t5, $zero, 0xFF
/* 06FC */ addiu  $t6, $zero, 0xFF
/* 0700 */ addiu  $t7, $zero, 0xFF
/* 0704 */ addiu  $t8, $zero, 0xFF
/* 0708 */ addiu  $t0, $zero, 0x4
/* 070C */ sb     $t3, 0xD0($sp)
/* 0710 */ sb     $t9, 0xD1($sp)
/* 0714 */ sb     $t4, 0xD2($sp)
/* 0718 */ sb     $t5, 0xD4($sp)
/* 071C */ sb     $t6, 0xD5($sp)
/* 0720 */ sb     $t7, 0xD6($sp)
/* 0724 */ sb     $t8, 0xD7($sp)
/* 0728 */ sh     $t0, 0xBA($sp)
/* 072C */ b      .L884
/* 0730 */ sh     $zero, 0xBC($sp)
.L734:
/* 0734 */ addiu  $t1, $zero, 0xFF
/* 0738 */ addiu  $t2, $zero, 0xFF
/* 073C */ addiu  $t3, $zero, 0xFF
/* 0740 */ addiu  $t9, $zero, 0xFF
/* 0744 */ addiu  $t4, $zero, 0x37
/* 0748 */ addiu  $t5, $zero, 0x37
/* 074C */ addiu  $t6, $zero, 0xFF
/* 0750 */ addiu  $t7, $zero, 0x4
/* 0754 */ addiu  $t8, $zero, 0x2
/* 0758 */ sb     $t1, 0xD0($sp)
/* 075C */ sb     $t2, 0xD1($sp)
/* 0760 */ sb     $t3, 0xD2($sp)
/* 0764 */ sb     $t9, 0xD4($sp)
/* 0768 */ sb     $t4, 0xD5($sp)
/* 076C */ sb     $t5, 0xD6($sp)
/* 0770 */ sb     $t6, 0xD7($sp)
/* 0774 */ sh     $t7, 0xBA($sp)
/* 0778 */ b      .L884
/* 077C */ sh     $t8, 0xBC($sp)
.L780:
/* 0780 */ addiu  $t0, $zero, 0xFF
/* 0784 */ addiu  $t1, $zero, 0xFF
/* 0788 */ addiu  $t2, $zero, 0xFF
/* 078C */ addiu  $t3, $zero, 0x37
/* 0790 */ addiu  $t9, $zero, 0xFF
/* 0794 */ addiu  $t4, $zero, 0x37
/* 0798 */ addiu  $t5, $zero, 0xFF
/* 079C */ addiu  $t6, $zero, 0x4
/* 07A0 */ addiu  $t7, $zero, 0x2
/* 07A4 */ sb     $t0, 0xD0($sp)
/* 07A8 */ sb     $t1, 0xD1($sp)
/* 07AC */ sb     $t2, 0xD2($sp)
/* 07B0 */ sb     $t3, 0xD4($sp)
/* 07B4 */ sb     $t9, 0xD5($sp)
/* 07B8 */ sb     $t4, 0xD6($sp)
/* 07BC */ sb     $t5, 0xD7($sp)
/* 07C0 */ sh     $t6, 0xBA($sp)
/* 07C4 */ b      .L884
/* 07C8 */ sh     $t7, 0xBC($sp)
.L7CC:
/* 07CC */ addiu  $t8, $zero, 0xFF
/* 07D0 */ addiu  $t0, $zero, 0xFF
/* 07D4 */ addiu  $t1, $zero, 0xFF
/* 07D8 */ addiu  $t2, $zero, 0x37
/* 07DC */ addiu  $t3, $zero, 0x37
/* 07E0 */ addiu  $t9, $zero, 0xFF
/* 07E4 */ addiu  $t4, $zero, 0xFF
/* 07E8 */ addiu  $t5, $zero, 0x4
/* 07EC */ addiu  $t6, $zero, 0x2
/* 07F0 */ sb     $t8, 0xD0($sp)
/* 07F4 */ sb     $t0, 0xD1($sp)
/* 07F8 */ sb     $t1, 0xD2($sp)
/* 07FC */ sb     $t2, 0xD4($sp)
/* 0800 */ sb     $t3, 0xD5($sp)
/* 0804 */ sb     $t9, 0xD6($sp)
/* 0808 */ sb     $t4, 0xD7($sp)
/* 080C */ sh     $t5, 0xBA($sp)
/* 0810 */ b      .L884
/* 0814 */ sh     $t6, 0xBC($sp)
.L818:
/* 0818 */ addiu  $t7, $zero, 0xFF
/* 081C */ addiu  $t8, $zero, 0xFF
/* 0820 */ addiu  $t0, $zero, 0xFF
/* 0824 */ addiu  $t1, $zero, 0xFF
/* 0828 */ addiu  $t2, $zero, 0xFF
/* 082C */ addiu  $t3, $zero, 0xFF
/* 0830 */ sb     $t7, 0xD0($sp)
/* 0834 */ sb     $t8, 0xD1($sp)
/* 0838 */ sb     $t0, 0xD2($sp)
/* 083C */ sb     $t1, 0xD4($sp)
/* 0840 */ sb     $t2, 0xD5($sp)
/* 0844 */ b      .L884
/* 0848 */ sb     $t3, 0xD6($sp)
.L84C:
/* 084C */ addiu  $t9, $zero, 0xFF
/* 0850 */ addiu  $t4, $zero, 0xFF
/* 0854 */ addiu  $t5, $zero, 0xFF
/* 0858 */ addiu  $t6, $zero, 0xFF
/* 085C */ addiu  $t7, $zero, 0xFF
/* 0860 */ addiu  $t8, $zero, 0xFF
/* 0864 */ addiu  $t0, $zero, 0xFF
/* 0868 */ sb     $t9, 0xD0($sp)
/* 086C */ sb     $t4, 0xD1($sp)
/* 0870 */ sb     $t5, 0xD2($sp)
/* 0874 */ sb     $t6, 0xD4($sp)
/* 0878 */ sb     $t7, 0xD5($sp)
/* 087C */ sb     $t8, 0xD6($sp)
/* 0880 */ sb     $t0, 0xD7($sp)
.L884:
/* 0884 */ lw     $t1, GOT_gDLL_projgfx($gp)
/* 0888 */ sb     $zero, 0xCC($sp)
/* 088C */ sb     $zero, 0xCD($sp)
/* 0890 */ lw     $t1, 0x0($t1)
/* 0894 */ sb     $zero, 0xCE($sp)
/* 0898 */ sb     $zero, 0xCF($sp)
/* 089C */ sh     $zero, 0xC0($sp)
/* 08A0 */ lw     $t2, 0x0($t1)
/* 08A4 */ addiu  $a0, $sp, 0x60
/* 08A8 */ or     $a2, $zero, $zero
/* 08AC */ lw     $t9, 0x8($t2)  # gDLL_projgfx[1]
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x20($sp)
/* 08BC */ or     $v0, $zero, $zero
/* 08C0 */ lw     $ra, 0x24($sp)
/* 08C4 */ ldc1   $f20, 0x18($sp)
/* 08C8 */ addiu  $sp, $sp, 0x1E8
/* 08CC */ jr     $ra
/* 08D0 */ nop
/* 08D4 */ nop
/* 08D8 */ nop
/* 08DC */ nop

dll_rodata
ro_0:
    .word 0x3EA8F5C3  # 0.33f
ro_4:
    .word 0x3EA8F5C3  # 0.33f
ro_8:
    .word 0x3F28F5C3  # 0.66f
ro_C:
    .word 0x3F28F5C3  # 0.66f
ro_10:
    .word 0x3F28F5C3  # 0.66f
ro_14:
    .word 0x3EA8F5C3  # 0.33f
ro_18:
    .word 0x3EA8F5C3  # 0.33f
ro_1C:
    .word 0x3EA8F5C3  # 0.33f
ro_20:
    .word 0x3F28F5C3  # 0.66f
ro_24:
    .word 0x3F28F5C3  # 0.66f
ro_28:
    .word 0x3F28F5C3  # 0.66f
jtbl_2C:
    .gpword .L65C
    .gpword .L6A4
    .gpword .L6EC
    .gpword .L734
    .gpword .L780
    .gpword .L7CC
    .gpword .L84C
    .gpword .L84C
    .gpword .L84C
    .gpword .L84C
    .gpword .L818
    .word 0x00000000
    .word 0x00000000
