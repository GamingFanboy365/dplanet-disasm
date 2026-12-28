# DLL 559 (id 0x815E): DIM2PuzzleRock (objects: DIM2PuzzleRock)
# text 0x630, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   DIM2PuzzleRock_ctor
dll_dtor   DIM2PuzzleRock_dtor
dll_export DIM2PuzzleRock_setup  # 0
dll_export DIM2PuzzleRock_control  # 1
dll_export DIM2PuzzleRock_update  # 2
dll_export DIM2PuzzleRock_print  # 3
dll_export DIM2PuzzleRock_free  # 4
dll_export DIM2PuzzleRock_getModelFlags  # 5
dll_export DIM2PuzzleRock_getStateSize  # 6
dll_header_end

dll_got
got_import D_8008C958, 0x10
got_import func_800239C0, 0x14
got_import func_80059C40, 0x18
got_import sqrtf, 0x1C
got_import func_80057F1C, 0x20
got_import func_80026184, 0x24
got_import func_8004B984, 0x28
got_import func_80025F40, 0x2C
got_import func_80023914, 0x30
got_import func_8001621C, 0x34
got_import D_8008C9A4, 0x38
got_import func_800155C4, 0x3C
got_import func_80035000, 0x40
dll_gp_relocs
    .word DIM2PuzzleRock_setup
    .word DIM2PuzzleRock_control
    .word DIM2PuzzleRock_update
    .word DIM2PuzzleRock_print
dll_data_relocs
dll_got_end

dll_text

glabel DIM2PuzzleRock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIM2PuzzleRock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIM2PuzzleRock_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lw     $v0, 0xB8($a0)
/* 0030 */ lwc1   $f4, 0x10($a0)
/* 0034 */ lui    $at, 0x3F80
/* 0038 */ mtc1   $at, $f8
/* 003C */ swc1   $f4, 0x0($v0)
/* 0040 */ lwc1   $f6, 0x10($a0)
/* 0044 */ add.s  $f10, $f6, $f8
/* 0048 */ swc1   $f10, 0x10($a0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel DIM2PuzzleRock_control
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0xC8
/* 0064 */ sw     $s0, 0x2C($sp)
/* 0068 */ or     $s0, $a0, $zero
/* 006C */ sw     $ra, 0x34($sp)
/* 0070 */ sw     $gp, 0x30($sp)
/* 0074 */ lw     $v0, 0xB8($s0)
/* 0078 */ lbu    $t6, 0x4($v0)
/* 007C */ beqz   $t6, .LAC
/* 0080 */ nop
/* 0084 */ lw     $at, GOT_ro($gp)
/* 0088 */ lwc1   $f4, 0x24($s0)
/* 008C */ lwc1   $f8, 0x2C($s0)
/* 0090 */ lwc1   $f0, %lo(ro_0)($at)
/* 0094 */ mul.s  $f6, $f4, $f0
/* 0098 */ nop
/* 009C */ mul.s  $f10, $f8, $f0
/* 00A0 */ swc1   $f6, 0x24($s0)
/* 00A4 */ b      .LD0
/* 00A8 */ swc1   $f10, 0x2C($s0)
.LAC:
/* 00AC */ lw     $at, GOT_ro($gp)
/* 00B0 */ lwc1   $f16, 0x24($s0)
/* 00B4 */ lwc1   $f4, 0x2C($s0)
/* 00B8 */ lwc1   $f0, %lo(ro_4)($at)
/* 00BC */ mul.s  $f18, $f16, $f0
/* 00C0 */ nop
/* 00C4 */ mul.s  $f6, $f4, $f0
/* 00C8 */ swc1   $f18, 0x24($s0)
/* 00CC */ swc1   $f6, 0x2C($s0)
.LD0:
/* 00D0 */ lw     $at, GOT_ro($gp)
/* 00D4 */ lwc1   $f2, 0x24($s0)
/* 00D8 */ lwc1   $f12, %lo(ro_8)($at)
/* 00DC */ c.lt.s $f2, $f12
/* 00E0 */ nop
/* 00E4 */ bc1f   .L13C
/* 00E8 */ nop
/* 00EC */ lw     $at, GOT_ro($gp)
/* 00F0 */ lwc1   $f14, %lo(ro_C)($at)
/* 00F4 */ c.lt.s $f14, $f2
/* 00F8 */ nop
/* 00FC */ bc1f   .L13C
/* 0100 */ nop
/* 0104 */ lwc1   $f0, 0x2C($s0)
/* 0108 */ c.lt.s $f0, $f12
/* 010C */ nop
/* 0110 */ bc1f   .L13C
/* 0114 */ nop
/* 0118 */ c.lt.s $f14, $f0
/* 011C */ nop
/* 0120 */ bc1f   .L13C
/* 0124 */ nop
/* 0128 */ mtc1   $zero, $f12
/* 012C */ nop
/* 0130 */ swc1   $f12, 0x24($s0)
/* 0134 */ lwc1   $f2, 0x24($s0)
/* 0138 */ swc1   $f12, 0x2C($s0)
.L13C:
/* 013C */ lw     $at, GOT_D_8008C958($gp)
/* 0140 */ lwc1   $f10, 0x2C($s0)
/* 0144 */ mtc1   $zero, $f12
/* 0148 */ lwc1   $f0, 0x0($at)
/* 014C */ lw     $t9, GOT_func_800239C0($gp)
/* 0150 */ mfc1   $a2, $f12
/* 0154 */ mul.s  $f8, $f2, $f0
/* 0158 */ sw     $v0, 0xB8($sp)
/* 015C */ or     $a0, $s0, $zero
/* 0160 */ mul.s  $f16, $f10, $f0
/* 0164 */ mfc1   $a1, $f8
/* 0168 */ mfc1   $a3, $f16
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x30($sp)
/* 0178 */ addiu  $t9, $zero, -0x1
/* 017C */ sw     $t9, 0x1C($sp)
/* 0180 */ lw     $t9, GOT_func_80059C40($gp)
/* 0184 */ addiu  $t7, $sp, 0x4C
/* 0188 */ addiu  $t8, $zero, 0x8
/* 018C */ addiu  $t0, $zero, 0xFF
/* 0190 */ sw     $t0, 0x20($sp)
/* 0194 */ sw     $t8, 0x18($sp)
/* 0198 */ sw     $t7, 0x10($sp)
/* 019C */ addiu  $a0, $s0, 0x80
/* 01A0 */ addiu  $a1, $s0, 0xC
/* 01A4 */ lui    $a2, 0x40D0
/* 01A8 */ addiu  $a3, $zero, 0x1
/* 01AC */ sw     $s0, 0x14($sp)
/* 01B0 */ jalr   $t9
/* 01B4 */ sw     $zero, 0x24($sp)
/* 01B8 */ beqz   $v0, .L320
/* 01BC */ lw     $gp, 0x30($sp)
/* 01C0 */ lwc1   $f18, 0x24($s0)
/* 01C4 */ lw     $t9, GOT_sqrtf($gp)
/* 01C8 */ neg.s  $f4, $f18
/* 01CC */ swc1   $f4, 0xA0($sp)
/* 01D0 */ lwc1   $f6, 0x28($s0)
/* 01D4 */ lwc1   $f18, 0xA0($sp)
/* 01D8 */ neg.s  $f8, $f6
/* 01DC */ mul.s  $f4, $f18, $f18
/* 01E0 */ swc1   $f8, 0xA4($sp)
/* 01E4 */ lwc1   $f10, 0x2C($s0)
/* 01E8 */ lwc1   $f6, 0xA4($sp)
/* 01EC */ neg.s  $f16, $f10
/* 01F0 */ mul.s  $f8, $f6, $f6
/* 01F4 */ swc1   $f16, 0xA8($sp)
/* 01F8 */ lwc1   $f16, 0xA8($sp)
/* 01FC */ mul.s  $f18, $f16, $f16
/* 0200 */ add.s  $f10, $f4, $f8
/* 0204 */ jalr   $t9
/* 0208 */ add.s  $f12, $f18, $f10
/* 020C */ mtc1   $zero, $f6
/* 0210 */ lw     $gp, 0x30($sp)
/* 0214 */ lui    $at, 0x3F80
/* 0218 */ c.eq.s $f0, $f6
/* 021C */ nop
/* 0220 */ bc1tl  .L260
/* 0224 */ lwc1   $f8, 0xA0($sp)
/* 0228 */ mtc1   $at, $f4
/* 022C */ lwc1   $f8, 0xA0($sp)
/* 0230 */ lwc1   $f18, 0xA4($sp)
/* 0234 */ div.s  $f2, $f4, $f0
/* 0238 */ lwc1   $f6, 0xA8($sp)
/* 023C */ mul.s  $f16, $f8, $f2
/* 0240 */ nop
/* 0244 */ mul.s  $f10, $f18, $f2
/* 0248 */ nop
/* 024C */ mul.s  $f4, $f6, $f2
/* 0250 */ swc1   $f16, 0xA0($sp)
/* 0254 */ swc1   $f10, 0xA4($sp)
/* 0258 */ swc1   $f4, 0xA8($sp)
/* 025C */ lwc1   $f8, 0xA0($sp)
.L260:
/* 0260 */ lwc1   $f16, 0x68($sp)
/* 0264 */ lwc1   $f10, 0xA4($sp)
/* 0268 */ lwc1   $f6, 0x6C($sp)
/* 026C */ mul.s  $f18, $f8, $f16
/* 0270 */ lw     $at, GOT_ro($gp)
/* 0274 */ mul.s  $f4, $f10, $f6
/* 0278 */ lwc1   $f6, 0xA8($sp)
/* 027C */ lwc1   $f10, 0x70($sp)
/* 0280 */ add.s  $f8, $f18, $f4
/* 0284 */ mul.s  $f18, $f10, $f6
/* 0288 */ add.s  $f12, $f18, $f8
/* 028C */ add.s  $f2, $f12, $f12
/* 0290 */ mul.s  $f4, $f16, $f2
/* 0294 */ swc1   $f4, 0x24($s0)
/* 0298 */ lwc1   $f10, 0x6C($sp)
/* 029C */ lwc1   $f16, 0x24($s0)
/* 02A0 */ mul.s  $f6, $f10, $f2
/* 02A4 */ swc1   $f6, 0x28($s0)
/* 02A8 */ lwc1   $f18, 0x70($sp)
/* 02AC */ lwc1   $f6, 0x28($s0)
/* 02B0 */ mul.s  $f8, $f18, $f2
/* 02B4 */ swc1   $f8, 0x2C($s0)
/* 02B8 */ lwc1   $f4, 0xA0($sp)
/* 02BC */ sub.s  $f10, $f16, $f4
/* 02C0 */ lwc1   $f16, 0x2C($s0)
/* 02C4 */ swc1   $f10, 0x24($s0)
/* 02C8 */ lwc1   $f18, 0xA4($sp)
/* 02CC */ sub.s  $f8, $f6, $f18
/* 02D0 */ lwc1   $f18, 0x24($s0)
/* 02D4 */ swc1   $f8, 0x28($s0)
/* 02D8 */ lwc1   $f4, 0xA8($sp)
/* 02DC */ sub.s  $f10, $f16, $f4
/* 02E0 */ lwc1   $f16, 0x28($s0)
/* 02E4 */ swc1   $f10, 0x2C($s0)
/* 02E8 */ lwc1   $f6, %lo(ro_10)($at)
/* 02EC */ lui    $at, 0x3F00
/* 02F0 */ mtc1   $at, $f4
/* 02F4 */ mul.s  $f14, $f0, $f6
/* 02F8 */ nop
/* 02FC */ mul.s  $f8, $f18, $f14
/* 0300 */ lwc1   $f18, 0x2C($s0)
/* 0304 */ mul.s  $f10, $f0, $f4
/* 0308 */ swc1   $f8, 0x24($s0)
/* 030C */ mul.s  $f6, $f16, $f10
/* 0310 */ nop
/* 0314 */ mul.s  $f8, $f18, $f14
/* 0318 */ swc1   $f6, 0x28($s0)
/* 031C */ swc1   $f8, 0x2C($s0)
.L320:
/* 0320 */ lw     $at, GOT_ro($gp)
/* 0324 */ lwc1   $f6, 0x10($s0)
/* 0328 */ lw     $a1, 0xC($s0)
/* 032C */ lwc1   $f4, %lo(ro_14)($at)
/* 0330 */ lw     $at, GOT_D_8008C958($gp)
/* 0334 */ lw     $a3, 0x14($s0)
/* 0338 */ addiu  $t1, $sp, 0xAC
/* 033C */ lwc1   $f16, 0x0($at)
/* 0340 */ addiu  $t2, $zero, 0x11
/* 0344 */ or     $a0, $s0, $zero
/* 0348 */ mul.s  $f10, $f4, $f16
/* 034C */ sub.s  $f18, $f6, $f10
/* 0350 */ swc1   $f18, 0x10($s0)
/* 0354 */ lw     $t9, GOT_func_80057F1C($gp)
/* 0358 */ lw     $a2, 0x10($s0)
/* 035C */ sw     $t2, 0x18($sp)
/* 0360 */ sw     $zero, 0x14($sp)
/* 0364 */ jalr   $t9
/* 0368 */ sw     $t1, 0x10($sp)
/* 036C */ lw     $t3, 0xB8($sp)
/* 0370 */ lw     $gp, 0x30($sp)
/* 0374 */ or     $a0, $v0, $zero
/* 0378 */ or     $v1, $zero, $zero
/* 037C */ blez   $v0, .L3FC
/* 0380 */ sb     $zero, 0x4($t3)
/* 0384 */ lui    $at, 0x40A0
/* 0388 */ mtc1   $at, $f12
/* 038C */ lwc1   $f2, 0x10($s0)
/* 0390 */ or     $a2, $zero, $zero
/* 0394 */ lw     $v0, 0xAC($sp)
.L398:
/* 0398 */ lw     $t4, 0x0($v0)
/* 039C */ addiu  $v1, $v1, 0x1
/* 03A0 */ slt    $at, $v1, $a0
/* 03A4 */ lwc1   $f0, 0x0($t4)
/* 03A8 */ addiu  $v0, $v0, 0x4
/* 03AC */ add.s  $f8, $f0, $f12
/* 03B0 */ c.lt.s $f2, $f8
/* 03B4 */ nop
/* 03B8 */ bc1f   .L3F4
/* 03BC */ nop
/* 03C0 */ swc1   $f0, 0x10($s0)
/* 03C4 */ lw     $t5, 0xAC($sp)
/* 03C8 */ lw     $t9, GOT_func_80026184($gp)
/* 03CC */ or     $a1, $s0, $zero
/* 03D0 */ addu   $t6, $t5, $a2
/* 03D4 */ lw     $t7, 0x0($t6)
/* 03D8 */ jalr   $t9
/* 03DC */ lw     $a0, 0x10($t7)
/* 03E0 */ lw     $t9, 0xB8($sp)
/* 03E4 */ lw     $gp, 0x30($sp)
/* 03E8 */ addiu  $t8, $zero, 0x1
/* 03EC */ b      .L3FC
/* 03F0 */ sb     $t8, 0x4($t9)
.L3F4:
/* 03F4 */ bnez   $at, .L398
/* 03F8 */ addiu  $a2, $a2, 0x4
.L3FC:
/* 03FC */ lw     $t0, 0xB8($sp)
/* 0400 */ lwc1   $f2, 0x10($s0)
/* 0404 */ lwc1   $f0, 0x0($t0)
/* 0408 */ c.lt.s $f2, $f0
/* 040C */ nop
/* 0410 */ bc1f   .L420
/* 0414 */ nop
/* 0418 */ swc1   $f0, 0x10($s0)
/* 041C */ lwc1   $f2, 0x10($s0)
.L420:
/* 0420 */ lw     $t9, GOT_func_8004B984($gp)
/* 0424 */ lwc1   $f4, 0x14($s0)
/* 0428 */ lw     $a0, 0x4C($s0)
/* 042C */ lb     $a1, 0xAC($s0)
/* 0430 */ lw     $a2, 0xC($s0)
/* 0434 */ mfc1   $a3, $f2
/* 0438 */ jalr   $t9
/* 043C */ swc1   $f4, 0x10($sp)
/* 0440 */ lw     $gp, 0x30($sp)
/* 0444 */ lw     $ra, 0x34($sp)
/* 0448 */ lw     $s0, 0x2C($sp)
/* 044C */ addiu  $sp, $sp, 0xC8
/* 0450 */ jr     $ra
/* 0454 */ nop

# export 2
glabel DIM2PuzzleRock_update
/* 0458 */ lui    $gp, 0x0
/* 045C */ ori    $gp, $gp, 0x0
/* 0460 */ nop
/* 0464 */ addiu  $sp, $sp, -0x48
/* 0468 */ sw     $s0, 0x24($sp)
/* 046C */ or     $s0, $a0, $zero
/* 0470 */ sw     $ra, 0x2C($sp)
/* 0474 */ sw     $gp, 0x28($sp)
/* 0478 */ lw     $t9, GOT_func_80025F40($gp)
/* 047C */ or     $a0, $s0, $zero
/* 0480 */ addiu  $a1, $sp, 0x40
/* 0484 */ or     $a2, $zero, $zero
/* 0488 */ jalr   $t9
/* 048C */ or     $a3, $zero, $zero
/* 0490 */ addiu  $at, $zero, 0xF
/* 0494 */ bne    $v0, $at, .L588
/* 0498 */ lw     $gp, 0x28($sp)
/* 049C */ lw     $t9, GOT_func_80023914($gp)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x28($sp)
/* 04AC */ addiu  $a0, $s0, 0x18
/* 04B0 */ addiu  $a1, $v0, 0x18
/* 04B4 */ lw     $t9, GOT_func_8001621C($gp)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $t6, 0x40($sp)
/* 04C4 */ lui    $at, 0x3F00
/* 04C8 */ mtc1   $at, $f0
/* 04CC */ lwc1   $f4, 0x24($t6)
/* 04D0 */ lw     $gp, 0x28($sp)
/* 04D4 */ or     $a0, $s0, $zero
/* 04D8 */ mul.s  $f6, $f4, $f0
/* 04DC */ lw     $t8, GOT_D_8008C9A4($gp)
/* 04E0 */ addiu  $a1, $zero, 0x43F
/* 04E4 */ addiu  $a2, $zero, 0x7F
/* 04E8 */ or     $a3, $zero, $zero
/* 04EC */ swc1   $f6, 0x24($s0)
/* 04F0 */ lw     $t7, 0x40($sp)
/* 04F4 */ lwc1   $f8, 0x2C($t7)
/* 04F8 */ mul.s  $f10, $f8, $f0
/* 04FC */ swc1   $f10, 0x2C($s0)
/* 0500 */ lw     $t8, 0x0($t8)
/* 0504 */ sw     $zero, 0x18($sp)
/* 0508 */ sw     $zero, 0x14($sp)
/* 050C */ sw     $zero, 0x10($sp)
/* 0510 */ lw     $t9, 0x0($t8)
/* 0514 */ lw     $t9, 0xC($t9)  # D_8008C9A4[2]
/* 0518 */ jalr   $t9
/* 051C */ nop
/* 0520 */ lw     $gp, 0x28($sp)
/* 0524 */ beqz   $v0, .L588
/* 0528 */ or     $s0, $v0, $zero
/* 052C */ lw     $t9, GOT_func_800155C4($gp)
/* 0530 */ addiu  $a0, $zero, -0x32
/* 0534 */ addiu  $a1, $zero, 0x32
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ mtc1   $v0, $f16
/* 0544 */ lui    $at, 0x44FA
/* 0548 */ mtc1   $at, $f4
/* 054C */ cvt.s.w $f18, $f16
/* 0550 */ lw     $gp, 0x28($sp)
/* 0554 */ lui    $at, 0x3F80
/* 0558 */ mtc1   $at, $f8
/* 055C */ lw     $t0, GOT_D_8008C9A4($gp)
/* 0560 */ or     $a0, $s0, $zero
/* 0564 */ div.s  $f6, $f18, $f4
/* 0568 */ lw     $t0, 0x0($t0)
/* 056C */ lw     $t1, 0x0($t0)
/* 0570 */ lw     $t9, 0x18($t1)  # D_8008C9A4[5]
/* 0574 */ add.s  $f10, $f6, $f8
/* 0578 */ mfc1   $a1, $f10
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x28($sp)
.L588:
/* 0588 */ lw     $ra, 0x2C($sp)
/* 058C */ lw     $s0, 0x24($sp)
/* 0590 */ addiu  $sp, $sp, 0x48
/* 0594 */ jr     $ra
/* 0598 */ nop

# export 3
glabel DIM2PuzzleRock_print
/* 059C */ lui    $gp, 0x0
/* 05A0 */ ori    $gp, $gp, 0x0
/* 05A4 */ nop
/* 05A8 */ addiu  $sp, $sp, -0x28
/* 05AC */ sw     $ra, 0x24($sp)
/* 05B0 */ sw     $gp, 0x20($sp)
/* 05B4 */ lb     $t6, 0x3F($sp)
/* 05B8 */ lw     $t7, 0x38($sp)
/* 05BC */ lui    $at, 0x3F80
/* 05C0 */ beql   $t6, $zero, .L5E4
/* 05C4 */ lw     $ra, 0x24($sp)
/* 05C8 */ lw     $t9, GOT_func_80035000($gp)
/* 05CC */ mtc1   $at, $f18
/* 05D0 */ sw     $t7, 0x10($sp)
/* 05D4 */ jalr   $t9
/* 05D8 */ swc1   $f18, 0x14($sp)
/* 05DC */ lw     $gp, 0x20($sp)
/* 05E0 */ lw     $ra, 0x24($sp)
.L5E4:
/* 05E4 */ addiu  $sp, $sp, 0x28
/* 05E8 */ jr     $ra
/* 05EC */ nop

# export 4
glabel DIM2PuzzleRock_free
/* 05F0 */ sw     $a0, 0x0($sp)
/* 05F4 */ sw     $a1, 0x4($sp)
/* 05F8 */ jr     $ra
/* 05FC */ nop

# export 5
glabel DIM2PuzzleRock_getModelFlags
/* 0600 */ sw     $a0, 0x0($sp)
/* 0604 */ or     $v0, $zero, $zero
/* 0608 */ jr     $ra
/* 060C */ nop

# export 6
glabel DIM2PuzzleRock_getStateSize
/* 0610 */ sw     $a0, 0x0($sp)
/* 0614 */ sw     $a1, 0x4($sp)
/* 0618 */ addiu  $v0, $zero, 0x8
/* 061C */ jr     $ra
/* 0620 */ nop
/* 0624 */ nop
/* 0628 */ nop
/* 062C */ nop

dll_rodata
ro_0:
    .word 0x3F59999A  # 0.85f
ro_4:
    .word 0x3F666666  # 0.9f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0xBDCCCCCD  # -0.1f
ro_10:
    .word 0x3F4CCCCD  # 0.8f
ro_14:
    .word 0x3E4CCCCD  # 0.2f
    .word 0x00000000
    .word 0x00000000
