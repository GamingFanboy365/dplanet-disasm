# DLL 86 (id 0x56): camlook (camera mode: look around through the eyes of the player)
# text 0x15D0, rodata 0x50, data 0x0, bss 0x10
.include "dll.inc"

dll_header 4, 1, 0
dll_ctor   camlook_ctor
dll_dtor   camlook_dtor
dll_export camLookStart  # 0
dll_export camLookUpdate  # 1
dll_export camLookEnd  # 2
dll_export camLookEmptySetValues  # 3
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import curveEvalHermite, 0x14
got_import curveCoefHermite, 0x18
got_import sqrtf, 0x1C
got_import sinCosF_A, 0x20
got_import sinCosF_B, 0x24
got_import curveMoveInit, 0x28
got_import arctan2f, 0x2C
got_import gDLL_amsfx, 0x30
got_import joyGetPressed, 0x34
got_import curveMoveAdvance, 0x38
got_import gDLL_camcontrol, 0x3C
got_import objGetHit, 0x40
got_import mmFree, 0x44
got_import joyClampStickX, 0x48
got_import joyClampStickY, 0x4C
got_import D_8008C958, 0x50
got_import D_8008C950, 0x54
got_import geomBoxOfSpheres, 0x58
got_import hitTrackCollect, 0x5C
got_import hitTrackMoveSpheres, 0x60
dll_gp_relocs
    .word camLookStart
    .word camLookUpdate
    .word camLookEnd
    .word camLookFlyIn
    .word camLookTurn
    .word camLookStartReturn
    .word camLookStartFlyBack
dll_data_relocs
dll_got_end

dll_text

glabel camlook_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel camlook_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Works out a flight to the eyes of the player.
# export 0
glabel camLookStart
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x58
/* 0028 */ sw     $s1, 0x28($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x34($sp)
/* 0034 */ sw     $gp, 0x30($sp)
/* 0038 */ sw     $s2, 0x2C($sp)
/* 003C */ sw     $s0, 0x24($sp)
/* 0040 */ sw     $a1, 0x5C($sp)
/* 0044 */ or     $a3, $a2, $zero
/* 0048 */ lw     $t9, GOT_mmAlloc($gp)
/* 004C */ lw     $s2, 0xA0($s1)
/* 0050 */ sw     $a3, 0x60($sp)
/* 0054 */ addiu  $a0, $zero, 0x124
/* 0058 */ addiu  $a1, $zero, 0xF
/* 005C */ jalr   $t9
/* 0060 */ or     $a2, $zero, $zero
/* 0064 */ lw     $gp, 0x30($sp)
/* 0068 */ lw     $a3, 0x60($sp)
/* 006C */ lw     $s0, GOT_bss($gp)
/* 0070 */ addiu  $s0, $s0, %lo(bss_0)
/* 0074 */ sw     $v0, 0x0($s0)
/* 0078 */ lwc1   $f4, 0x0($a3)
/* 007C */ swc1   $f4, 0x0($v0)
/* 0080 */ lhu    $t7, 0x8($a3)
/* 0084 */ mtc1   $t7, $f6
/* 0088 */ bgez   $t7, .LA0
/* 008C */ cvt.s.w $f8, $f6
/* 0090 */ lui    $at, 0x4F80
/* 0094 */ mtc1   $at, $f10
/* 0098 */ nop
/* 009C */ add.s  $f8, $f8, $f10
.LA0:
/* 00A0 */ lw     $t8, 0x0($s0)
/* 00A4 */ mtc1   $zero, $f6
/* 00A8 */ ori    $at, $zero, 0x8000
/* 00AC */ swc1   $f8, 0x114($t8)
/* 00B0 */ lw     $t9, 0x0($s0)
/* 00B4 */ lwc1   $f4, 0x4($a3)
/* 00B8 */ swc1   $f4, 0x4($t9)
/* 00BC */ lw     $t0, 0x0($s0)
/* 00C0 */ swc1   $f6, 0x11C($t0)
/* 00C4 */ lh     $t1, 0x0($s1)
/* 00C8 */ lh     $t3, 0x0($s2)
/* 00CC */ negu   $t2, $t1
/* 00D0 */ subu   $v1, $t2, $t3
/* 00D4 */ addu   $v1, $v1, $at
/* 00D8 */ sll    $t4, $v1, 16
/* 00DC */ sra    $t5, $t4, 16
/* 00E0 */ or     $v1, $t5, $zero
/* 00E4 */ mtc1   $v1, $f10
/* 00E8 */ lui    $at, 0x4248
/* 00EC */ mtc1   $at, $f4
/* 00F0 */ cvt.s.w $f8, $f10
/* 00F4 */ bgez   $t5, .L108
/* 00F8 */ div.s  $f6, $f8, $f4
/* 00FC */ negu   $t6, $t5
/* 0100 */ b      .L10C
/* 0104 */ sh     $t6, 0x38($sp)
.L108:
/* 0108 */ sh     $v1, 0x38($sp)
.L10C:
/* 010C */ lw     $v0, 0x0($s0)
/* 0110 */ swc1   $f6, 0x40($sp)
/* 0114 */ addiu  $t0, $zero, 0x4
/* 0118 */ addiu  $t7, $v0, 0x10
/* 011C */ sw     $t7, 0xFC($v0)
/* 0120 */ lw     $v0, 0x0($s0)
/* 0124 */ lw     $t3, GOT_curveEvalHermite($gp)
/* 0128 */ lw     $t5, GOT_curveCoefHermite($gp)
/* 012C */ addiu  $t8, $v0, 0x20
/* 0130 */ sw     $t8, 0x100($v0)
/* 0134 */ lw     $v0, 0x0($s0)
/* 0138 */ addiu  $t9, $v0, 0x30
/* 013C */ sw     $t9, 0x104($v0)
/* 0140 */ lw     $t1, 0x0($s0)
/* 0144 */ sw     $t0, 0x108($t1)
/* 0148 */ lw     $t2, 0x0($s0)
/* 014C */ sw     $zero, 0xF8($t2)
/* 0150 */ lw     $t4, 0x0($s0)
/* 0154 */ sw     $t3, 0x10C($t4)
/* 0158 */ lw     $t6, 0x0($s0)
/* 015C */ sw     $t5, 0x110($t6)
/* 0160 */ lwc1   $f8, 0xC($s2)
/* 0164 */ lwc1   $f10, 0xC($s1)
/* 0168 */ lwc1   $f6, 0x14($s2)
/* 016C */ lwc1   $f4, 0x14($s1)
/* 0170 */ sub.s  $f14, $f10, $f8
/* 0174 */ lw     $t9, GOT_sqrtf($gp)
/* 0178 */ sub.s  $f18, $f4, $f6
/* 017C */ mul.s  $f10, $f14, $f14
/* 0180 */ swc1   $f14, 0x54($sp)
/* 0184 */ mul.s  $f8, $f18, $f18
/* 0188 */ swc1   $f18, 0x50($sp)
/* 018C */ jalr   $t9
/* 0190 */ add.s  $f12, $f10, $f8
/* 0194 */ mtc1   $zero, $f16
/* 0198 */ lw     $gp, 0x30($sp)
/* 019C */ lwc1   $f14, 0x54($sp)
/* 01A0 */ c.eq.s $f0, $f16
/* 01A4 */ lwc1   $f18, 0x50($sp)
/* 01A8 */ bc1t   .L1B8
/* 01AC */ nop
/* 01B0 */ div.s  $f14, $f14, $f0
/* 01B4 */ div.s  $f18, $f18, $f0
.L1B8:
/* 01B8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 01BC */ lh     $a0, 0x0($s2)
/* 01C0 */ swc1   $f18, 0x50($sp)
/* 01C4 */ jalr   $t9
/* 01C8 */ swc1   $f14, 0x54($sp)
/* 01CC */ lw     $gp, 0x30($sp)
/* 01D0 */ neg.s  $f4, $f0
/* 01D4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 01D8 */ swc1   $f4, 0x48($sp)
/* 01DC */ lh     $a0, 0x0($s2)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lwc1   $f18, 0x50($sp)
/* 01EC */ lwc1   $f6, 0xC($s1)
/* 01F0 */ lw     $t7, 0x0($s0)
/* 01F4 */ lwc1   $f12, 0x40($sp)
/* 01F8 */ lw     $gp, 0x30($sp)
/* 01FC */ lwc1   $f14, 0x54($sp)
/* 0200 */ neg.s  $f8, $f18
/* 0204 */ swc1   $f6, 0x10($t7)
/* 0208 */ mul.s  $f4, $f8, $f12
/* 020C */ lw     $t8, 0x0($s0)
/* 0210 */ lwc1   $f10, 0xC($s2)
/* 0214 */ lui    $at, 0x42B4
/* 0218 */ mtc1   $at, $f8
/* 021C */ swc1   $f10, 0x14($t8)
/* 0220 */ lw     $t9, 0x0($s0)
/* 0224 */ lui    $at, 0x41D8
/* 0228 */ mtc1   $zero, $f16
/* 022C */ swc1   $f4, 0x18($t9)
/* 0230 */ lh     $t0, 0x38($sp)
/* 0234 */ lwc1   $f4, 0x48($sp)
/* 0238 */ lw     $t1, 0x0($s0)
/* 023C */ mtc1   $t0, $f6
/* 0240 */ nop
/* 0244 */ cvt.s.w $f10, $f6
/* 0248 */ div.s  $f2, $f10, $f8
/* 024C */ mul.s  $f6, $f4, $f2
/* 0250 */ mtc1   $at, $f4
/* 0254 */ swc1   $f6, 0x1C($t1)
/* 0258 */ lw     $t2, 0x0($s0)
/* 025C */ lwc1   $f10, 0x10($s1)
/* 0260 */ swc1   $f10, 0x20($t2)
/* 0264 */ lwc1   $f8, 0x10($s2)
/* 0268 */ lw     $t3, 0x0($s0)
/* 026C */ add.s  $f6, $f8, $f4
/* 0270 */ mul.s  $f4, $f14, $f12
/* 0274 */ swc1   $f6, 0x24($t3)
/* 0278 */ lw     $t4, 0x0($s0)
/* 027C */ neg.s  $f6, $f0
/* 0280 */ swc1   $f16, 0x28($t4)
/* 0284 */ lw     $t5, 0x0($s0)
/* 0288 */ swc1   $f16, 0x2C($t5)
/* 028C */ lw     $t6, 0x0($s0)
/* 0290 */ lwc1   $f10, 0x14($s1)
/* 0294 */ swc1   $f10, 0x30($t6)
/* 0298 */ lw     $t7, 0x0($s0)
/* 029C */ lwc1   $f8, 0x14($s2)
/* 02A0 */ mul.s  $f10, $f6, $f2
/* 02A4 */ swc1   $f8, 0x34($t7)
/* 02A8 */ lw     $t8, 0x0($s0)
/* 02AC */ swc1   $f4, 0x38($t8)
/* 02B0 */ lw     $t9, 0x0($s0)
/* 02B4 */ swc1   $f10, 0x3C($t9)
/* 02B8 */ lw     $t0, 0x0($s0)
/* 02BC */ swc1   $f16, 0x18($t0)
/* 02C0 */ lw     $t1, 0x0($s0)
/* 02C4 */ swc1   $f16, 0x1C($t1)
/* 02C8 */ lw     $t2, 0x0($s0)
/* 02CC */ swc1   $f16, 0x28($t2)
/* 02D0 */ lw     $t3, 0x0($s0)
/* 02D4 */ swc1   $f16, 0x2C($t3)
/* 02D8 */ lw     $t4, 0x0($s0)
/* 02DC */ swc1   $f16, 0x38($t4)
/* 02E0 */ lw     $t5, 0x0($s0)
/* 02E4 */ swc1   $f16, 0x3C($t5)
/* 02E8 */ lw     $v0, 0x0($s0)
/* 02EC */ lwc1   $f8, 0x14($v0)
/* 02F0 */ swc1   $f8, 0x14($v0)
/* 02F4 */ lw     $v0, 0x0($s0)
/* 02F8 */ lwc1   $f4, 0x34($v0)
/* 02FC */ swc1   $f4, 0x34($v0)
/* 0300 */ lw     $t9, GOT_curveMoveInit($gp)
/* 0304 */ lw     $a0, 0x0($s0)
/* 0308 */ jalr   $t9
/* 030C */ addiu  $a0, $a0, 0x78
/* 0310 */ lw     $gp, 0x30($sp)
/* 0314 */ lw     $v0, 0x0($s0)
/* 0318 */ lwc1   $f6, 0xC($s1)
/* 031C */ lw     $t9, GOT_arctan2f($gp)
/* 0320 */ lwc1   $f8, 0x14($s1)
/* 0324 */ lwc1   $f10, 0x14($v0)
/* 0328 */ lwc1   $f4, 0x34($v0)
/* 032C */ sub.s  $f12, $f6, $f10
/* 0330 */ jalr   $t9
/* 0334 */ sub.s  $f14, $f8, $f4
/* 0338 */ lh     $t6, 0x0($s1)
/* 033C */ ori    $t7, $zero, 0x8000
/* 0340 */ subu   $t9, $t7, $v0
/* 0344 */ subu   $v1, $t6, $t9
/* 0348 */ sll    $t0, $v1, 16
/* 034C */ sra    $t1, $t0, 16
/* 0350 */ ori    $at, $zero, 0x8001
/* 0354 */ slt    $at, $t1, $at
/* 0358 */ mtc1   $zero, $f16
/* 035C */ or     $v1, $t1, $zero
/* 0360 */ bnez   $at, .L37C
/* 0364 */ lw     $gp, 0x30($sp)
/* 0368 */ lui    $at, 0xFFFF
/* 036C */ ori    $at, $at, 0x1
/* 0370 */ addu   $v1, $t1, $at
/* 0374 */ sll    $t2, $v1, 16
/* 0378 */ sra    $v1, $t2, 16
.L37C:
/* 037C */ slti   $at, $v1, -0x8000
/* 0380 */ beqz   $at, .L394
/* 0384 */ ori    $at, $zero, 0xFFFF
/* 0388 */ addu   $v1, $v1, $at
/* 038C */ sll    $t4, $v1, 16
/* 0390 */ sra    $v1, $t4, 16
.L394:
/* 0394 */ mtc1   $v1, $f6
/* 0398 */ lw     $t7, 0x0($s0)
/* 039C */ lui    $at, 0x4700
/* 03A0 */ cvt.s.w $f10, $f6
/* 03A4 */ mtc1   $at, $f8
/* 03A8 */ lui    $at, 0xC700
/* 03AC */ swc1   $f10, 0x40($t7)
/* 03B0 */ lw     $t8, 0x0($s0)
/* 03B4 */ swc1   $f16, 0x44($t8)
/* 03B8 */ lw     $t6, 0x0($s0)
/* 03BC */ swc1   $f16, 0x48($t6)
/* 03C0 */ lw     $t9, 0x0($s0)
/* 03C4 */ swc1   $f16, 0x4C($t9)
/* 03C8 */ lw     $v0, 0x0($s0)
/* 03CC */ lwc1   $f0, 0x40($v0)
/* 03D0 */ lwc1   $f12, 0x44($v0)
/* 03D4 */ sub.s  $f2, $f0, $f12
/* 03D8 */ c.lt.s $f8, $f2
/* 03DC */ nop
/* 03E0 */ bc1tl  .L404
/* 03E4 */ c.lt.s $f0, $f16
/* 03E8 */ mtc1   $at, $f4
/* 03EC */ nop
/* 03F0 */ c.lt.s $f2, $f4
/* 03F4 */ nop
/* 03F8 */ bc1fl  .L450
/* 03FC */ lh     $t0, 0x2($s1)
/* 0400 */ c.lt.s $f0, $f16
.L404:
/* 0404 */ nop
/* 0408 */ bc1fl  .L42C
/* 040C */ c.lt.s $f12, $f16
/* 0410 */ lw     $at, GOT_ro($gp)
/* 0414 */ lwc1   $f6, %lo(ro_0)($at)
/* 0418 */ add.s  $f10, $f0, $f6
/* 041C */ swc1   $f10, 0x40($v0)
/* 0420 */ b      .L44C
/* 0424 */ lw     $v0, 0x0($s0)
/* 0428 */ c.lt.s $f12, $f16
.L42C:
/* 042C */ nop
/* 0430 */ bc1fl  .L450
/* 0434 */ lh     $t0, 0x2($s1)
/* 0438 */ lw     $at, GOT_ro($gp)
/* 043C */ lwc1   $f8, %lo(ro_4)($at)
/* 0440 */ add.s  $f4, $f12, $f8
/* 0444 */ swc1   $f4, 0x44($v0)
/* 0448 */ lw     $v0, 0x0($s0)
.L44C:
/* 044C */ lh     $t0, 0x2($s1)
.L450:
/* 0450 */ addiu  $at, $zero, 0x1
/* 0454 */ mtc1   $t0, $f6
/* 0458 */ nop
/* 045C */ cvt.s.w $f10, $f6
/* 0460 */ swc1   $f10, 0x50($v0)
/* 0464 */ lw     $t1, 0x0($s0)
/* 0468 */ swc1   $f16, 0x54($t1)
/* 046C */ lw     $t2, 0x0($s0)
/* 0470 */ swc1   $f16, 0x58($t2)
/* 0474 */ lw     $t3, 0x0($s0)
/* 0478 */ swc1   $f16, 0x5C($t3)
/* 047C */ lw     $t4, 0x5C($sp)
/* 0480 */ bnel   $t4, $at, .L49C
/* 0484 */ lw     $t8, 0x0($s0)
/* 0488 */ lw     $t7, 0x0($s0)
/* 048C */ addiu  $t5, $zero, 0x5
/* 0490 */ b      .L4D8
/* 0494 */ sb     $t5, 0x120($t7)
/* 0498 */ lw     $t8, 0x0($s0)
.L49C:
/* 049C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 04A0 */ or     $a0, $s2, $zero
/* 04A4 */ sb     $zero, 0x120($t8)
/* 04A8 */ lw     $t6, 0x0($t6)
/* 04AC */ sw     $zero, 0x18($sp)
/* 04B0 */ sw     $zero, 0x14($sp)
/* 04B4 */ sw     $zero, 0x10($sp)
/* 04B8 */ lw     $t9, 0x0($t6)
/* 04BC */ addiu  $a1, $zero, 0x1F
/* 04C0 */ addiu  $a2, $zero, 0x7F
/* 04C4 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 04C8 */ or     $a3, $zero, $zero
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x30($sp)
.L4D8:
/* 04D8 */ addiu  $t0, $zero, 0x1
/* 04DC */ sb     $t0, 0x118($s1)
/* 04E0 */ lw     $ra, 0x34($sp)
/* 04E4 */ lw     $s0, 0x24($sp)
/* 04E8 */ lw     $s1, 0x28($sp)
/* 04EC */ lw     $s2, 0x2C($sp)
/* 04F0 */ jr     $ra
/* 04F4 */ addiu  $sp, $sp, 0x58

# Per frame: fly in, look around with the stick, fly back.
# export 1
glabel camLookUpdate
/* 04F8 */ lui    $gp, 0x0
/* 04FC */ ori    $gp, $gp, 0x0
/* 0500 */ nop
/* 0504 */ addiu  $sp, $sp, -0x58
/* 0508 */ sw     $s0, 0x28($sp)
/* 050C */ or     $s0, $a0, $zero
/* 0510 */ sw     $ra, 0x34($sp)
/* 0514 */ sw     $gp, 0x30($sp)
/* 0518 */ sw     $s1, 0x2C($sp)
/* 051C */ lbu    $t6, 0x11A($s0)
/* 0520 */ lw     $a1, 0xA0($s0)
/* 0524 */ or     $a0, $zero, $zero
/* 0528 */ ori    $t7, $t6, 0x2
/* 052C */ sb     $t7, 0x11A($s0)
/* 0530 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0534 */ sw     $a1, 0x38($sp)
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lw     $gp, 0x30($sp)
/* 0544 */ lw     $a1, 0x38($sp)
/* 0548 */ andi   $a2, $v0, 0xFFFF
/* 054C */ lw     $s1, GOT_bss($gp)
/* 0550 */ addiu  $s1, $s1, %lo(bss_0)
/* 0554 */ lw     $v1, 0x0($s1)
/* 0558 */ lbu    $t8, 0x120($v1)
/* 055C */ sltiu  $at, $t8, 0x6
/* 0560 */ beqz   $at, .L95C
/* 0564 */ nop
/* 0568 */ lw     $at, GOT_ro($gp)
/* 056C */ sll    $t8, $t8, 2
/* 0570 */ addu   $at, $at, $t8
/* 0574 */ lw     $t8, %lo(jtbl_8)($at)
/* 0578 */ addu   $t8, $t8, $gp
/* 057C */ jr     $t8
/* 0580 */ nop
.L584:
/* 0584 */ lw     $t9, GOT_text($gp)
/* 0588 */ or     $a0, $s0, $zero
/* 058C */ lw     $a1, 0xA0($s0)
/* 0590 */ addiu  $t9, $t9, %lo(camLookFlyIn)
/* 0594 */ jalr   $t9
/* 0598 */ nop
/* 059C */ lw     $t9, 0x0($s1)
/* 05A0 */ lw     $gp, 0x30($sp)
/* 05A4 */ addiu  $t0, $zero, 0x1
/* 05A8 */ sb     $v0, 0x120($t9)
/* 05AC */ b      .L95C
/* 05B0 */ sb     $t0, 0x118($s0)
.L5B4:
/* 05B4 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 05B8 */ addiu  $a0, $v1, 0x78
/* 05BC */ lui    $a1, 0x447A
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ beqz   $v0, .L60C
/* 05CC */ lw     $gp, 0x30($sp)
/* 05D0 */ lw     $t1, 0xA0($s0)
/* 05D4 */ lwc1   $f4, 0xC($s0)
/* 05D8 */ lw     $t2, 0x0($s1)
/* 05DC */ lwc1   $f6, 0xC($t1)
/* 05E0 */ addiu  $t5, $zero, 0x2
/* 05E4 */ sub.s  $f8, $f4, $f6
/* 05E8 */ swc1   $f8, 0x8($t2)
/* 05EC */ lw     $t3, 0xA0($s0)
/* 05F0 */ lwc1   $f10, 0x14($s0)
/* 05F4 */ lw     $t4, 0x0($s1)
/* 05F8 */ lwc1   $f16, 0x14($t3)
/* 05FC */ sub.s  $f18, $f10, $f16
/* 0600 */ swc1   $f18, 0xC($t4)
/* 0604 */ lw     $t6, 0x0($s1)
/* 0608 */ sb     $t5, 0x120($t6)
.L60C:
/* 060C */ lw     $t7, 0x0($s1)
/* 0610 */ addiu  $t0, $zero, 0x1
/* 0614 */ lwc1   $f4, 0xE0($t7)
/* 0618 */ sb     $t0, 0x118($s0)
/* 061C */ trunc.w.s $f6, $f4
/* 0620 */ mfc1   $t9, $f6
/* 0624 */ b      .L95C
/* 0628 */ sh     $t9, 0x0($s0)
.L62C:
/* 062C */ lw     $t9, GOT_text($gp)
/* 0630 */ or     $a0, $s0, $zero
/* 0634 */ sh     $a2, 0x56($sp)
/* 0638 */ addiu  $t9, $t9, %lo(camLookTurn)
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ lhu    $a2, 0x56($sp)
/* 0648 */ lw     $gp, 0x30($sp)
/* 064C */ beqz   $a2, .L678
/* 0650 */ nop
/* 0654 */ lw     $t9, GOT_text($gp)
/* 0658 */ or     $a0, $s0, $zero
/* 065C */ addiu  $t9, $t9, %lo(camLookStartReturn)
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $t2, 0x0($s1)
/* 066C */ lw     $gp, 0x30($sp)
/* 0670 */ addiu  $t1, $zero, 0x3
/* 0674 */ sb     $t1, 0x120($t2)
.L678:
/* 0678 */ b      .L95C
/* 067C */ sb     $zero, 0x118($s0)
.L680:
/* 0680 */ lh     $t3, 0x0($a1)
/* 0684 */ ori    $t4, $zero, 0x8000
/* 0688 */ lui    $at, 0x4336
/* 068C */ subu   $t5, $t4, $t3
/* 0690 */ sh     $t5, 0x0($s0)
/* 0694 */ lw     $t6, 0x0($s1)
/* 0698 */ lh     $t7, 0x2($a1)
/* 069C */ mtc1   $at, $f10
/* 06A0 */ lwc1   $f8, 0x114($t6)
/* 06A4 */ mtc1   $t7, $f18
/* 06A8 */ lui    $at, 0x42A0
/* 06AC */ mul.s  $f16, $f8, $f10
/* 06B0 */ cvt.s.w $f4, $f18
/* 06B4 */ add.s  $f6, $f4, $f16
/* 06B8 */ trunc.w.s $f8, $f6
/* 06BC */ mfc1   $t9, $f8
/* 06C0 */ mtc1   $at, $f8
/* 06C4 */ sh     $t9, 0x2($s0)
/* 06C8 */ lh     $t0, 0x4($a1)
/* 06CC */ sh     $t0, 0x4($s0)
/* 06D0 */ lwc1   $f10, 0x18($a1)
/* 06D4 */ swc1   $f10, 0xC($s0)
/* 06D8 */ lw     $t1, 0x0($s1)
/* 06DC */ lwc1   $f18, 0x1C($a1)
/* 06E0 */ lwc1   $f4, 0x4($t1)
/* 06E4 */ add.s  $f16, $f18, $f4
/* 06E8 */ swc1   $f16, 0x10($s0)
/* 06EC */ lwc1   $f6, 0x20($a1)
/* 06F0 */ swc1   $f8, 0xB0($s0)
/* 06F4 */ b      .L95C
/* 06F8 */ swc1   $f6, 0x14($s0)
.L6FC:
/* 06FC */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0700 */ addiu  $a0, $v1, 0x78
/* 0704 */ lui    $a1, 0x447A
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $t2, 0x0($s1)
/* 0714 */ lw     $gp, 0x30($sp)
/* 0718 */ lwc1   $f10, 0xE0($t2)
/* 071C */ trunc.w.s $f18, $f10
/* 0720 */ mfc1   $t3, $f18
/* 0724 */ nop
/* 0728 */ sh     $t3, 0x0($s0)
/* 072C */ lw     $t5, 0x0($s1)
/* 0730 */ lwc1   $f4, 0xE4($t5)
/* 0734 */ trunc.w.s $f16, $f4
/* 0738 */ mfc1   $t7, $f16
/* 073C */ beqz   $v0, .L76C
/* 0740 */ sh     $t7, 0x2($s0)
/* 0744 */ lw     $t9, GOT_text($gp)
/* 0748 */ or     $a0, $s0, $zero
/* 074C */ lw     $a1, 0xA0($s0)
/* 0750 */ addiu  $t9, $t9, %lo(camLookStartFlyBack)
/* 0754 */ jalr   $t9
/* 0758 */ nop
/* 075C */ lw     $t9, 0x0($s1)
/* 0760 */ lw     $gp, 0x30($sp)
/* 0764 */ addiu  $t8, $zero, 0x4
/* 0768 */ sb     $t8, 0x120($t9)
.L76C:
/* 076C */ addiu  $t0, $zero, 0x1
/* 0770 */ b      .L95C
/* 0774 */ sb     $t0, 0x118($s0)
.L778:
/* 0778 */ lw     $at, GOT_ro($gp)
/* 077C */ lwc1   $f6, 0x78($v1)
/* 0780 */ mtc1   $zero, $f2
/* 0784 */ lwc1   $f8, %lo(ro_20)($at)
/* 0788 */ lui    $at, 0x3FA0
/* 078C */ mtc1   $at, $f10
/* 0790 */ sub.s  $f0, $f6, $f8
/* 0794 */ c.lt.s $f0, $f2
/* 0798 */ nop
/* 079C */ bc1f   .L7A8
/* 07A0 */ nop
/* 07A4 */ mov.s  $f0, $f2
.L7A8:
/* 07A8 */ mul.s  $f0, $f0, $f10
/* 07AC */ lui    $at, 0x437F
/* 07B0 */ mtc1   $at, $f18
/* 07B4 */ lw     $t4, 0xA0($s0)
/* 07B8 */ lui    $a1, 0x40A0
/* 07BC */ mul.s  $f4, $f0, $f18
/* 07C0 */ trunc.w.s $f16, $f4
/* 07C4 */ mfc1   $t2, $f16
/* 07C8 */ nop
/* 07CC */ sb     $t2, 0x36($t4)
/* 07D0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 07D4 */ lw     $a0, 0x0($s1)
/* 07D8 */ jalr   $t9
/* 07DC */ addiu  $a0, $a0, 0x78
/* 07E0 */ beqz   $v0, .L830
/* 07E4 */ lw     $gp, 0x30($sp)
/* 07E8 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 07EC */ addiu  $t3, $zero, 0xFF
/* 07F0 */ sw     $t3, 0x18($sp)
/* 07F4 */ lw     $t5, 0x0($t5)
/* 07F8 */ sw     $zero, 0x10($sp)
/* 07FC */ sw     $zero, 0x14($sp)
/* 0800 */ lw     $t6, 0x0($t5)
/* 0804 */ addiu  $a0, $zero, 0x54
/* 0808 */ or     $a1, $zero, $zero
/* 080C */ lw     $t9, 0x1C($t6)  # gDLL_camcontrol[6]
/* 0810 */ addiu  $a2, $zero, 0x1
/* 0814 */ or     $a3, $zero, $zero
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $t8, 0xA0($s0)
/* 0824 */ lw     $gp, 0x30($sp)
/* 0828 */ addiu  $t7, $zero, 0xFF
/* 082C */ sb     $t7, 0x36($t8)
.L830:
/* 0830 */ lw     $t0, 0x0($s1)
/* 0834 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 0838 */ lwc1   $f6, 0xE0($t0)
/* 083C */ swc1   $f6, 0xC($s0)
/* 0840 */ lw     $t1, 0x0($s1)
/* 0844 */ lwc1   $f8, 0xE8($t1)
/* 0848 */ swc1   $f8, 0x14($s0)
/* 084C */ lw     $t2, 0x0($t2)
/* 0850 */ lw     $t4, 0x0($t2)
/* 0854 */ lw     $t9, 0x18($t4)  # gDLL_camcontrol[5]
/* 0858 */ jalr   $t9
/* 085C */ nop
/* 0860 */ lw     $v1, 0x0($s1)
/* 0864 */ sw     $v0, 0x3C($sp)
/* 0868 */ lw     $gp, 0x30($sp)
/* 086C */ addiu  $t3, $v1, 0x74
/* 0870 */ sw     $t3, 0x10($sp)
/* 0874 */ lw     $t5, 0x4($v0)
/* 0878 */ or     $a0, $s0, $zero
/* 087C */ addiu  $a1, $zero, 0x2
/* 0880 */ lw     $t6, 0x0($t5)
/* 0884 */ addiu  $a2, $zero, 0x3
/* 0888 */ addiu  $a3, $v1, 0x70
/* 088C */ lw     $t9, 0x24($t6)
/* 0890 */ jalr   $t9
/* 0894 */ nop
/* 0898 */ lw     $t7, 0x3C($sp)
/* 089C */ lw     $v1, 0x0($s1)
/* 08A0 */ lw     $gp, 0x30($sp)
/* 08A4 */ lw     $t8, 0x4($t7)
/* 08A8 */ or     $a0, $s0, $zero
/* 08AC */ lw     $a1, 0xA0($s0)
/* 08B0 */ lw     $t0, 0x0($t8)
/* 08B4 */ lw     $a2, 0x70($v1)
/* 08B8 */ lw     $a3, 0x74($v1)
/* 08BC */ lw     $t9, 0x1C($t0)
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $v0, 0xA0($s0)
/* 08CC */ lwc1   $f10, 0xC($s0)
/* 08D0 */ lwc1   $f4, 0x14($s0)
/* 08D4 */ lwc1   $f18, 0xC($v0)
/* 08D8 */ lwc1   $f16, 0x14($v0)
/* 08DC */ lui    $at, 0x42C8
/* 08E0 */ sub.s  $f0, $f10, $f18
/* 08E4 */ mtc1   $at, $f10
/* 08E8 */ lw     $gp, 0x30($sp)
/* 08EC */ sub.s  $f2, $f4, $f16
/* 08F0 */ mul.s  $f6, $f0, $f0
/* 08F4 */ nop
/* 08F8 */ mul.s  $f8, $f2, $f2
/* 08FC */ add.s  $f12, $f6, $f8
/* 0900 */ c.lt.s $f12, $f10
/* 0904 */ nop
/* 0908 */ bc1f   .L918
/* 090C */ nop
/* 0910 */ b      .L954
/* 0914 */ sh     $zero, 0x2($s0)
.L918:
/* 0918 */ lw     $t9, GOT_sqrtf($gp)
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $t2, 0x3C($sp)
/* 0928 */ lw     $t1, 0xA0($s0)
/* 092C */ mfc1   $a2, $f0
/* 0930 */ lw     $t4, 0x4($t2)
/* 0934 */ lw     $gp, 0x30($sp)
/* 0938 */ or     $a0, $s0, $zero
/* 093C */ lw     $t3, 0x0($t4)
/* 0940 */ lw     $a1, 0x10($t1)
/* 0944 */ lw     $t9, 0x18($t3)
/* 0948 */ jalr   $t9
/* 094C */ nop
/* 0950 */ lw     $gp, 0x30($sp)
.L954:
/* 0954 */ addiu  $t5, $zero, 0x1
/* 0958 */ sb     $t5, 0x118($s0)
.L95C:
/* 095C */ lw     $t9, GOT_objGetHit($gp)
/* 0960 */ lw     $a0, 0xA0($s0)
/* 0964 */ or     $a1, $zero, $zero
/* 0968 */ or     $a2, $zero, $zero
/* 096C */ jalr   $t9
/* 0970 */ or     $a3, $zero, $zero
/* 0974 */ beqz   $v0, .L9F0
/* 0978 */ lw     $gp, 0x30($sp)
/* 097C */ lw     $t9, GOT_text($gp)
/* 0980 */ or     $a0, $s0, $zero
/* 0984 */ addiu  $t9, $t9, %lo(camLookStartReturn)
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ lw     $t6, 0x0($s1)
/* 0994 */ lw     $gp, 0x30($sp)
/* 0998 */ addiu  $a0, $zero, 0x54
/* 099C */ lwc1   $f18, 0x14($t6)
/* 09A0 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 09A4 */ or     $a1, $zero, $zero
/* 09A8 */ swc1   $f18, 0xC($s0)
/* 09AC */ lw     $t7, 0x0($s1)
/* 09B0 */ addiu  $a2, $zero, 0x1
/* 09B4 */ or     $a3, $zero, $zero
/* 09B8 */ lwc1   $f4, 0x24($t7)
/* 09BC */ swc1   $f4, 0x10($s0)
/* 09C0 */ lw     $t8, 0x0($s1)
/* 09C4 */ lwc1   $f16, 0x34($t8)
/* 09C8 */ swc1   $f16, 0x14($s0)
/* 09CC */ lw     $t0, 0x0($t0)
/* 09D0 */ sw     $zero, 0x18($sp)
/* 09D4 */ sw     $zero, 0x14($sp)
/* 09D8 */ sw     $zero, 0x10($sp)
/* 09DC */ lw     $t1, 0x0($t0)
/* 09E0 */ lw     $t9, 0x1C($t1)  # gDLL_camcontrol[6]
/* 09E4 */ jalr   $t9
/* 09E8 */ nop
/* 09EC */ lw     $gp, 0x30($sp)
.L9F0:
/* 09F0 */ lw     $ra, 0x34($sp)
/* 09F4 */ lw     $s0, 0x28($sp)
/* 09F8 */ lw     $s1, 0x2C($sp)
/* 09FC */ jr     $ra
/* 0A00 */ addiu  $sp, $sp, 0x58

# Makes the player visible and frees the record.
# export 2
glabel camLookEnd
/* 0A04 */ lui    $gp, 0x0
/* 0A08 */ ori    $gp, $gp, 0x0
/* 0A0C */ nop
/* 0A10 */ addiu  $sp, $sp, -0x20
/* 0A14 */ sw     $ra, 0x1C($sp)
/* 0A18 */ sw     $gp, 0x18($sp)
/* 0A1C */ or     $a1, $a0, $zero
/* 0A20 */ lw     $v0, 0xA0($a1)
/* 0A24 */ addiu  $t8, $zero, 0xFF
/* 0A28 */ lw     $a0, GOT_bss($gp)
/* 0A2C */ lh     $t6, 0x6($v0)
/* 0A30 */ andi   $t7, $t6, 0xFDFF
/* 0A34 */ sh     $t7, 0x6($v0)
/* 0A38 */ lw     $t9, 0xA0($a1)
/* 0A3C */ sb     $t8, 0x36($t9)
/* 0A40 */ lw     $t9, GOT_mmFree($gp)
/* 0A44 */ lw     $a0, %lo(bss_0)($a0)
/* 0A48 */ jalr   $t9
/* 0A4C */ nop
/* 0A50 */ lw     $gp, 0x18($sp)
/* 0A54 */ lw     $ra, 0x1C($sp)
/* 0A58 */ addiu  $sp, $sp, 0x20
/* 0A5C */ jr     $ra
/* 0A60 */ nop

# export 3 (values from camcontrolCallExport3): does nothing
# export 3
glabel camLookEmptySetValues
/* 0A64 */ sw     $a0, 0x0($sp)
/* 0A68 */ sw     $a1, 0x4($sp)
/* 0A6C */ jr     $ra
/* 0A70 */ nop

# Flight to the eyes; the player fades out.
glabel camLookFlyIn
/* 0A74 */ lui    $gp, 0x0
/* 0A78 */ ori    $gp, $gp, 0x0
/* 0A7C */ nop
/* 0A80 */ addiu  $sp, $sp, -0x30
/* 0A84 */ sw     $s0, 0x18($sp)
/* 0A88 */ lw     $s0, GOT_bss($gp)
/* 0A8C */ sw     $s1, 0x1C($sp)
/* 0A90 */ or     $s1, $a0, $zero
/* 0A94 */ sw     $ra, 0x24($sp)
/* 0A98 */ sw     $gp, 0x20($sp)
/* 0A9C */ sw     $a1, 0x34($sp)
/* 0AA0 */ addiu  $s0, $s0, %lo(bss_0)
/* 0AA4 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0AA8 */ lw     $a0, 0x0($s0)
/* 0AAC */ lui    $a1, 0x40A0
/* 0AB0 */ jalr   $t9
/* 0AB4 */ addiu  $a0, $a0, 0x78
/* 0AB8 */ lw     $t6, 0x0($s0)
/* 0ABC */ sw     $v0, 0x2C($sp)
/* 0AC0 */ lw     $gp, 0x20($sp)
/* 0AC4 */ lwc1   $f4, 0xE0($t6)
/* 0AC8 */ or     $a2, $zero, $zero
/* 0ACC */ swc1   $f4, 0xC($s1)
/* 0AD0 */ lw     $t7, 0x0($s0)
/* 0AD4 */ lwc1   $f6, 0xE4($t7)
/* 0AD8 */ swc1   $f6, 0x10($s1)
/* 0ADC */ lw     $t8, 0x0($s0)
/* 0AE0 */ lwc1   $f8, 0xE8($t8)
/* 0AE4 */ swc1   $f8, 0x14($s1)
/* 0AE8 */ lw     $v1, 0x0($s0)
/* 0AEC */ lw     $t9, GOT_curveEvalHermite($gp)
/* 0AF0 */ addiu  $a0, $v1, 0x50
/* 0AF4 */ jalr   $t9
/* 0AF8 */ lw     $a1, 0x78($v1)
/* 0AFC */ trunc.w.s $f10, $f0
/* 0B00 */ lw     $gp, 0x20($sp)
/* 0B04 */ or     $a2, $zero, $zero
/* 0B08 */ mfc1   $t0, $f10
/* 0B0C */ nop
/* 0B10 */ sh     $t0, 0x2($s1)
/* 0B14 */ lw     $v1, 0x0($s0)
/* 0B18 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 0B1C */ addiu  $a0, $v1, 0x40
/* 0B20 */ jalr   $t9
/* 0B24 */ lw     $a1, 0x78($v1)
/* 0B28 */ lw     $gp, 0x20($sp)
/* 0B2C */ lw     $t4, 0x0($s0)
/* 0B30 */ trunc.w.s $f18, $f0
/* 0B34 */ lw     $at, GOT_ro($gp)
/* 0B38 */ lwc1   $f4, 0x78($t4)
/* 0B3C */ mtc1   $zero, $f16
/* 0B40 */ lwc1   $f6, %lo(ro_24)($at)
/* 0B44 */ mfc1   $a0, $f18
/* 0B48 */ lui    $at, 0x3FA0
/* 0B4C */ sub.s  $f2, $f4, $f6
/* 0B50 */ mtc1   $at, $f8
/* 0B54 */ sll    $t2, $a0, 16
/* 0B58 */ sra    $a0, $t2, 16
/* 0B5C */ c.lt.s $f2, $f16
/* 0B60 */ nop
/* 0B64 */ bc1f   .LB70
/* 0B68 */ nop
/* 0B6C */ mov.s  $f2, $f16
.LB70:
/* 0B70 */ mul.s  $f2, $f2, $f8
/* 0B74 */ lui    $at, 0x437F
/* 0B78 */ mtc1   $at, $f10
/* 0B7C */ lw     $t9, 0xA0($s1)
/* 0B80 */ addiu  $t7, $zero, 0xFF
/* 0B84 */ mul.s  $f18, $f2, $f10
/* 0B88 */ trunc.w.s $f4, $f18
/* 0B8C */ mfc1   $t6, $f4
/* 0B90 */ nop
/* 0B94 */ subu   $t8, $t7, $t6
/* 0B98 */ sb     $t8, 0x36($t9)
/* 0B9C */ lw     $t0, 0x2C($sp)
/* 0BA0 */ beql   $t0, $zero, .LD3C
/* 0BA4 */ lw     $v1, 0x0($s0)
/* 0BA8 */ lw     $v1, 0x0($s0)
/* 0BAC */ addiu  $t4, $zero, 0x4
/* 0BB0 */ lw     $t7, GOT_curveEvalHermite($gp)
/* 0BB4 */ addiu  $t1, $v1, 0x40
/* 0BB8 */ sw     $t1, 0xFC($v1)
/* 0BBC */ lw     $t2, 0x0($s0)
/* 0BC0 */ lw     $t8, GOT_curveCoefHermite($gp)
/* 0BC4 */ lw     $at, GOT_ro($gp)
/* 0BC8 */ sw     $zero, 0x100($t2)
/* 0BCC */ lw     $t3, 0x0($s0)
/* 0BD0 */ sw     $zero, 0x104($t3)
/* 0BD4 */ lw     $t5, 0x0($s0)
/* 0BD8 */ sw     $t4, 0x108($t5)
/* 0BDC */ lw     $t6, 0x0($s0)
/* 0BE0 */ ori    $t5, $zero, 0x8000
/* 0BE4 */ sw     $t7, 0x10C($t6)
/* 0BE8 */ lw     $t9, 0x0($s0)
/* 0BEC */ sw     $t8, 0x110($t9)
/* 0BF0 */ lw     $t0, 0x0($s0)
/* 0BF4 */ sw     $zero, 0xF8($t0)
/* 0BF8 */ lh     $t1, 0x0($s1)
/* 0BFC */ lw     $t2, 0x0($s0)
/* 0C00 */ mtc1   $t1, $f6
/* 0C04 */ nop
/* 0C08 */ cvt.s.w $f8, $f6
/* 0C0C */ swc1   $f8, 0x40($t2)
/* 0C10 */ lw     $t3, 0x34($sp)
/* 0C14 */ lw     $t9, 0x0($s0)
/* 0C18 */ lh     $t4, 0x0($t3)
/* 0C1C */ subu   $t7, $t5, $t4
/* 0C20 */ sll    $t6, $t7, 16
/* 0C24 */ sra    $t8, $t6, 16
/* 0C28 */ mtc1   $t8, $f10
/* 0C2C */ nop
/* 0C30 */ cvt.s.w $f18, $f10
/* 0C34 */ swc1   $f18, 0x44($t9)
/* 0C38 */ lw     $v1, 0x0($s0)
/* 0C3C */ lwc1   $f4, %lo(ro_28)($at)
/* 0C40 */ lwc1   $f2, 0x40($v1)
/* 0C44 */ lwc1   $f14, 0x44($v1)
/* 0C48 */ sub.s  $f0, $f2, $f14
/* 0C4C */ c.lt.s $f0, $f4
/* 0C50 */ mov.s  $f12, $f0
/* 0C54 */ bc1fl  .LC84
/* 0C58 */ lui    $at, 0x4700
/* 0C5C */ lw     $at, GOT_ro($gp)
/* 0C60 */ lwc1   $f6, %lo(ro_2C)($at)
/* 0C64 */ c.lt.s $f6, $f12
/* 0C68 */ nop
/* 0C6C */ bc1fl  .LC84
/* 0C70 */ lui    $at, 0x4700
/* 0C74 */ swc1   $f2, 0x44($v1)
/* 0C78 */ b      .LD00
/* 0C7C */ lw     $v1, 0x0($s0)
/* 0C80 */ lui    $at, 0x4700
.LC84:
/* 0C84 */ mtc1   $at, $f8
/* 0C88 */ lui    $at, 0xC700
/* 0C8C */ c.lt.s $f8, $f0
/* 0C90 */ nop
/* 0C94 */ bc1tl  .LCB8
/* 0C98 */ c.lt.s $f2, $f16
/* 0C9C */ mtc1   $at, $f10
/* 0CA0 */ nop
/* 0CA4 */ c.lt.s $f0, $f10
/* 0CA8 */ nop
/* 0CAC */ bc1fl  .LD04
/* 0CB0 */ swc1   $f16, 0x48($v1)
/* 0CB4 */ c.lt.s $f2, $f16
.LCB8:
/* 0CB8 */ nop
/* 0CBC */ bc1fl  .LCE0
/* 0CC0 */ c.lt.s $f14, $f16
/* 0CC4 */ lw     $at, GOT_ro($gp)
/* 0CC8 */ lwc1   $f18, %lo(ro_30)($at)
/* 0CCC */ add.s  $f4, $f2, $f18
/* 0CD0 */ swc1   $f4, 0x40($v1)
/* 0CD4 */ b      .LD00
/* 0CD8 */ lw     $v1, 0x0($s0)
/* 0CDC */ c.lt.s $f14, $f16
.LCE0:
/* 0CE0 */ nop
/* 0CE4 */ bc1fl  .LD04
/* 0CE8 */ swc1   $f16, 0x48($v1)
/* 0CEC */ lw     $at, GOT_ro($gp)
/* 0CF0 */ lwc1   $f6, %lo(ro_34)($at)
/* 0CF4 */ add.s  $f8, $f14, $f6
/* 0CF8 */ swc1   $f8, 0x44($v1)
/* 0CFC */ lw     $v1, 0x0($s0)
.LD00:
/* 0D00 */ swc1   $f16, 0x48($v1)
.LD04:
/* 0D04 */ lw     $t0, 0x0($s0)
/* 0D08 */ swc1   $f16, 0x4C($t0)
/* 0D0C */ lw     $t9, GOT_curveMoveInit($gp)
/* 0D10 */ lw     $a0, 0x0($s0)
/* 0D14 */ jalr   $t9
/* 0D18 */ addiu  $a0, $a0, 0x78
/* 0D1C */ lw     $v1, 0xA0($s1)
/* 0D20 */ lw     $gp, 0x20($sp)
/* 0D24 */ addiu  $v0, $zero, 0x1
/* 0D28 */ lh     $t1, 0x6($v1)
/* 0D2C */ ori    $t2, $t1, 0x200
/* 0D30 */ b      .LD7C
/* 0D34 */ sh     $t2, 0x6($v1)
/* 0D38 */ lw     $v1, 0x0($s0)
.LD3C:
/* 0D3C */ lwc1   $f18, 0xC($s1)
/* 0D40 */ lw     $t9, GOT_arctan2f($gp)
/* 0D44 */ lwc1   $f16, 0x14($v1)
/* 0D48 */ lwc1   $f10, 0x14($s1)
/* 0D4C */ lwc1   $f8, 0x34($v1)
/* 0D50 */ sub.s  $f12, $f18, $f16
/* 0D54 */ sh     $a0, 0x2A($sp)
/* 0D58 */ jalr   $t9
/* 0D5C */ sub.s  $f14, $f10, $f8
/* 0D60 */ lh     $a0, 0x2A($sp)
/* 0D64 */ ori    $at, $zero, 0x8000
/* 0D68 */ lw     $gp, 0x20($sp)
/* 0D6C */ subu   $t3, $a0, $v0
/* 0D70 */ addu   $t5, $t3, $at
/* 0D74 */ sh     $t5, 0x0($s1)
/* 0D78 */ or     $v0, $zero, $zero
.LD7C:
/* 0D7C */ lw     $ra, 0x24($sp)
/* 0D80 */ lw     $s0, 0x18($sp)
/* 0D84 */ lw     $s1, 0x1C($sp)
/* 0D88 */ jr     $ra
/* 0D8C */ addiu  $sp, $sp, 0x30

# Turns camera and player with the stick.
glabel camLookTurn
/* 0D90 */ lui    $gp, 0x0
/* 0D94 */ ori    $gp, $gp, 0x0
/* 0D98 */ nop
/* 0D9C */ addiu  $sp, $sp, -0x28
/* 0DA0 */ sw     $ra, 0x1C($sp)
/* 0DA4 */ sw     $gp, 0x18($sp)
/* 0DA8 */ or     $a1, $a0, $zero
/* 0DAC */ lw     $t9, GOT_joyClampStickX($gp)
/* 0DB0 */ lw     $a2, 0xA0($a1)
/* 0DB4 */ sw     $a1, 0x28($sp)
/* 0DB8 */ or     $a0, $zero, $zero
/* 0DBC */ jalr   $t9
/* 0DC0 */ sw     $a2, 0x20($sp)
/* 0DC4 */ lw     $gp, 0x18($sp)
/* 0DC8 */ or     $a0, $zero, $zero
/* 0DCC */ sb     $v0, 0x27($sp)
/* 0DD0 */ lw     $t9, GOT_joyClampStickY($gp)
/* 0DD4 */ jalr   $t9
/* 0DD8 */ nop
/* 0DDC */ lb     $v1, 0x27($sp)
/* 0DE0 */ sll    $a0, $v0, 24
/* 0DE4 */ sra    $t7, $a0, 24
/* 0DE8 */ slti   $at, $v1, 0x8
/* 0DEC */ or     $a0, $t7, $zero
/* 0DF0 */ lw     $gp, 0x18($sp)
/* 0DF4 */ lw     $a1, 0x28($sp)
/* 0DF8 */ beqz   $at, .LE10
/* 0DFC */ lw     $a2, 0x20($sp)
/* 0E00 */ slti   $at, $v1, -0x7
/* 0E04 */ bnel   $at, $zero, .LE14
/* 0E08 */ slti   $at, $v0, 0x8
/* 0E0C */ or     $v1, $zero, $zero
.LE10:
/* 0E10 */ slti   $at, $v0, 0x8
.LE14:
/* 0E14 */ beqz   $at, .LE2C
/* 0E18 */ sll    $t8, $v1, 2
/* 0E1C */ slti   $at, $v0, -0x7
/* 0E20 */ bnel   $at, $zero, .LE30
/* 0E24 */ subu   $t8, $t8, $v1
/* 0E28 */ or     $a0, $zero, $zero
.LE2C:
/* 0E2C */ subu   $t8, $t8, $v1
.LE30:
/* 0E30 */ lw     $a3, GOT_bss($gp)
/* 0E34 */ sll    $t8, $t8, 1
/* 0E38 */ mtc1   $t8, $f4
/* 0E3C */ addiu  $a3, $a3, %lo(bss_0)
/* 0E40 */ lw     $v0, 0x0($a3)
/* 0E44 */ cvt.s.w $f6, $f4
/* 0E48 */ lw     $at, GOT_ro($gp)
/* 0E4C */ lwc1   $f0, 0x11C($v0)
/* 0E50 */ lw     $t0, GOT_D_8008C958($gp)
/* 0E54 */ lwc1   $f10, %lo(ro_38)($at)
/* 0E58 */ lui    $at, 0xC0A0
/* 0E5C */ sub.s  $f8, $f6, $f0
/* 0E60 */ lwc1   $f18, 0x0($t0)
/* 0E64 */ mul.s  $f16, $f8, $f10
/* 0E68 */ mtc1   $at, $f8
/* 0E6C */ lui    $at, 0x40A0
/* 0E70 */ mul.s  $f4, $f16, $f18
/* 0E74 */ add.s  $f6, $f0, $f4
/* 0E78 */ swc1   $f6, 0x11C($v0)
/* 0E7C */ lw     $v0, 0x0($a3)
/* 0E80 */ lwc1   $f0, 0x11C($v0)
/* 0E84 */ c.lt.s $f8, $f0
/* 0E88 */ nop
/* 0E8C */ bc1fl  .LEC4
/* 0E90 */ lh     $t1, 0x0($a1)
/* 0E94 */ mtc1   $at, $f10
/* 0E98 */ nop
/* 0E9C */ c.lt.s $f0, $f10
/* 0EA0 */ nop
/* 0EA4 */ bc1fl  .LEC4
/* 0EA8 */ lh     $t1, 0x0($a1)
/* 0EAC */ mtc1   $zero, $f16
/* 0EB0 */ nop
/* 0EB4 */ swc1   $f16, 0x11C($v0)
/* 0EB8 */ lw     $t9, 0x0($a3)
/* 0EBC */ lwc1   $f0, 0x11C($t9)
/* 0EC0 */ lh     $t1, 0x0($a1)
.LEC4:
/* 0EC4 */ lwc1   $f6, 0x0($t0)
/* 0EC8 */ lui    $at, 0x42F0
/* 0ECC */ mtc1   $t1, $f18
/* 0ED0 */ mul.s  $f8, $f0, $f6
/* 0ED4 */ lh     $v1, 0x2($a1)
/* 0ED8 */ cvt.s.w $f4, $f18
/* 0EDC */ mtc1   $a0, $f18
/* 0EE0 */ nop
/* 0EE4 */ cvt.s.w $f6, $f18
/* 0EE8 */ add.s  $f10, $f4, $f8
/* 0EEC */ mtc1   $at, $f4
/* 0EF0 */ lui    $at, 0x4670
/* 0EF4 */ div.s  $f8, $f6, $f4
/* 0EF8 */ trunc.w.s $f16, $f10
/* 0EFC */ mtc1   $at, $f10
/* 0F00 */ ori    $at, $zero, 0x8001
/* 0F04 */ mfc1   $t3, $f16
/* 0F08 */ nop
/* 0F0C */ sh     $t3, 0x0($a1)
/* 0F10 */ mul.s  $f16, $f8, $f10
/* 0F14 */ trunc.w.s $f18, $f16
/* 0F18 */ mfc1   $t7, $f18
/* 0F1C */ nop
/* 0F20 */ subu   $v0, $t7, $v1
/* 0F24 */ sll    $t9, $v0, 16
/* 0F28 */ sra    $t1, $t9, 16
/* 0F2C */ slt    $at, $t1, $at
/* 0F30 */ bnez   $at, .LF4C
/* 0F34 */ or     $v0, $t1, $zero
/* 0F38 */ lui    $at, 0xFFFF
/* 0F3C */ ori    $at, $at, 0x1
/* 0F40 */ addu   $v0, $t1, $at
/* 0F44 */ sll    $t2, $v0, 16
/* 0F48 */ sra    $v0, $t2, 16
.LF4C:
/* 0F4C */ slti   $at, $v0, -0x8000
/* 0F50 */ beqz   $at, .LF68
/* 0F54 */ addiu  $t1, $zero, 0x3C00
/* 0F58 */ ori    $at, $zero, 0xFFFF
/* 0F5C */ addu   $v0, $v0, $at
/* 0F60 */ sll    $t4, $v0, 16
/* 0F64 */ sra    $v0, $t4, 16
.LF68:
/* 0F68 */ lw     $t6, GOT_D_8008C950($gp)
/* 0F6C */ addiu  $t2, $zero, -0x3C00
/* 0F70 */ lbu    $t6, 0x0($t6)
/* 0F74 */ multu  $v0, $t6
/* 0F78 */ mflo   $t7
/* 0F7C */ sra    $t8, $t7, 4
/* 0F80 */ addu   $t9, $v1, $t8
/* 0F84 */ sh     $t9, 0x2($a1)
/* 0F88 */ lh     $v1, 0x2($a1)
/* 0F8C */ slti   $at, $v1, 0x3C01
/* 0F90 */ bnel   $at, $zero, .LFA4
/* 0F94 */ slti   $at, $v1, -0x3C00
/* 0F98 */ sh     $t1, 0x2($a1)
/* 0F9C */ lh     $v1, 0x2($a1)
/* 0FA0 */ slti   $at, $v1, -0x3C00
.LFA4:
/* 0FA4 */ beql   $at, $zero, .LFB4
/* 0FA8 */ lh     $t3, 0x0($a1)
/* 0FAC */ sh     $t2, 0x2($a1)
/* 0FB0 */ lh     $t3, 0x0($a1)
.LFB4:
/* 0FB4 */ ori    $t4, $zero, 0x8000
/* 0FB8 */ lwc1   $f6, 0xC($a2)
/* 0FBC */ subu   $t5, $t4, $t3
/* 0FC0 */ sh     $t5, 0x0($a2)
/* 0FC4 */ lw     $t6, 0x0($a3)
/* 0FC8 */ lui    $at, 0x41D8
/* 0FCC */ mtc1   $at, $f16
/* 0FD0 */ lwc1   $f4, 0x8($t6)
/* 0FD4 */ add.s  $f8, $f6, $f4
/* 0FD8 */ swc1   $f8, 0xC($a1)
/* 0FDC */ lwc1   $f10, 0x10($a2)
/* 0FE0 */ add.s  $f18, $f10, $f16
/* 0FE4 */ swc1   $f18, 0x10($a1)
/* 0FE8 */ lw     $t7, 0x0($a3)
/* 0FEC */ lwc1   $f6, 0x14($a2)
/* 0FF0 */ lwc1   $f4, 0xC($t7)
/* 0FF4 */ add.s  $f8, $f6, $f4
/* 0FF8 */ swc1   $f8, 0x14($a1)
/* 0FFC */ lw     $ra, 0x1C($sp)
/* 1000 */ jr     $ra
/* 1004 */ addiu  $sp, $sp, 0x28

# Works out the turn and the flight back.
glabel camLookStartReturn
/* 1008 */ lui    $gp, 0x0
/* 100C */ ori    $gp, $gp, 0x0
/* 1010 */ nop
/* 1014 */ addiu  $sp, $sp, -0x100
/* 1018 */ sw     $s0, 0x28($sp)
/* 101C */ lw     $s0, GOT_bss($gp)
/* 1020 */ sdc1   $f20, 0x20($sp)
/* 1024 */ mtc1   $zero, $f20
/* 1028 */ sw     $ra, 0x34($sp)
/* 102C */ sw     $gp, 0x30($sp)
/* 1030 */ sw     $s1, 0x2C($sp)
/* 1034 */ or     $a1, $a0, $zero
/* 1038 */ addiu  $s0, $s0, %lo(bss_0)
/* 103C */ lwc1   $f4, 0xC($a1)
/* 1040 */ lw     $t6, 0x0($s0)
/* 1044 */ lw     $s1, 0xA0($a1)
/* 1048 */ swc1   $f4, 0x10($t6)
/* 104C */ lw     $t7, 0x0($s0)
/* 1050 */ swc1   $f20, 0x18($t7)
/* 1054 */ lw     $t8, 0x0($s0)
/* 1058 */ swc1   $f20, 0x1C($t8)
/* 105C */ lw     $t9, 0x0($s0)
/* 1060 */ lwc1   $f6, 0x10($a1)
/* 1064 */ swc1   $f6, 0x20($t9)
/* 1068 */ lw     $t0, 0x0($s0)
/* 106C */ swc1   $f20, 0x28($t0)
/* 1070 */ lw     $t1, 0x0($s0)
/* 1074 */ swc1   $f20, 0x2C($t1)
/* 1078 */ lw     $t2, 0x0($s0)
/* 107C */ lwc1   $f8, 0x14($a1)
/* 1080 */ swc1   $f8, 0x30($t2)
/* 1084 */ lw     $t3, 0x0($s0)
/* 1088 */ swc1   $f20, 0x38($t3)
/* 108C */ lw     $t4, 0x0($s0)
/* 1090 */ swc1   $f20, 0x3C($t4)
/* 1094 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1098 */ lh     $a0, 0x0($s1)
/* 109C */ sw     $a1, 0x100($sp)
/* 10A0 */ jalr   $t9
/* 10A4 */ nop
/* 10A8 */ lw     $gp, 0x30($sp)
/* 10AC */ swc1   $f0, 0xEC($sp)
/* 10B0 */ lh     $a0, 0x0($s1)
/* 10B4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lw     $v1, 0x0($s0)
/* 10C4 */ swc1   $f0, 0xE8($sp)
/* 10C8 */ lw     $gp, 0x30($sp)
/* 10CC */ lwc1   $f2, 0x0($v1)
/* 10D0 */ lwc1   $f14, 0x4($v1)
/* 10D4 */ lw     $t9, GOT_sqrtf($gp)
/* 10D8 */ mul.s  $f10, $f2, $f2
/* 10DC */ nop
/* 10E0 */ mul.s  $f18, $f14, $f14
/* 10E4 */ jalr   $t9
/* 10E8 */ sub.s  $f12, $f10, $f18
/* 10EC */ lwc1   $f6, 0xEC($sp)
/* 10F0 */ lwc1   $f4, 0x18($s1)
/* 10F4 */ lw     $t5, 0x0($s0)
/* 10F8 */ mul.s  $f8, $f6, $f0
/* 10FC */ lw     $gp, 0x30($sp)
/* 1100 */ add.s  $f10, $f4, $f8
/* 1104 */ swc1   $f10, 0x14($t5)
/* 1108 */ lw     $v1, 0x0($s0)
/* 110C */ lwc1   $f18, 0x1C($s1)
/* 1110 */ lwc1   $f6, 0x114($v1)
/* 1114 */ lwc1   $f8, 0x4($v1)
/* 1118 */ add.s  $f4, $f18, $f6
/* 111C */ add.s  $f10, $f4, $f8
/* 1120 */ swc1   $f10, 0x24($v1)
/* 1124 */ lwc1   $f6, 0xE8($sp)
/* 1128 */ lwc1   $f18, 0x20($s1)
/* 112C */ lw     $t6, 0x0($s0)
/* 1130 */ mul.s  $f4, $f6, $f0
/* 1134 */ add.s  $f8, $f18, $f4
/* 1138 */ swc1   $f8, 0x34($t6)
/* 113C */ lw     $v1, 0x0($s0)
/* 1140 */ lw     $t9, GOT_sqrtf($gp)
/* 1144 */ lwc1   $f10, 0x14($v1)
/* 1148 */ lwc1   $f6, 0x10($v1)
/* 114C */ lwc1   $f18, 0x24($v1)
/* 1150 */ lwc1   $f4, 0x20($v1)
/* 1154 */ sub.s  $f2, $f10, $f6
/* 1158 */ lwc1   $f10, 0x30($v1)
/* 115C */ lwc1   $f8, 0x34($v1)
/* 1160 */ sub.s  $f16, $f18, $f4
/* 1164 */ mul.s  $f6, $f2, $f2
/* 1168 */ swc1   $f2, 0xF8($sp)
/* 116C */ sub.s  $f14, $f8, $f10
/* 1170 */ mul.s  $f18, $f16, $f16
/* 1174 */ swc1   $f14, 0xF0($sp)
/* 1178 */ mul.s  $f8, $f14, $f14
/* 117C */ add.s  $f4, $f6, $f18
/* 1180 */ jalr   $t9
/* 1184 */ add.s  $f12, $f4, $f8
/* 1188 */ c.eq.s $f0, $f20
/* 118C */ lw     $gp, 0x30($sp)
/* 1190 */ lwc1   $f2, 0xF8($sp)
/* 1194 */ lwc1   $f14, 0xF0($sp)
/* 1198 */ bc1t   .L11BC
/* 119C */ lui    $at, 0x3F80
/* 11A0 */ mtc1   $at, $f10
/* 11A4 */ nop
/* 11A8 */ div.s  $f12, $f10, $f0
/* 11AC */ mul.s  $f2, $f2, $f12
/* 11B0 */ nop
/* 11B4 */ mul.s  $f14, $f14, $f12
/* 11B8 */ nop
.L11BC:
/* 11BC */ lw     $v1, 0x0($s0)
/* 11C0 */ lui    $at, 0x41A0
/* 11C4 */ mtc1   $at, $f0
/* 11C8 */ lwc1   $f6, 0x14($v1)
/* 11CC */ addiu  $t9, $zero, 0x1
/* 11D0 */ mul.s  $f10, $f2, $f0
/* 11D4 */ swc1   $f6, 0xCC($sp)
/* 11D8 */ lwc1   $f18, 0x24($v1)
/* 11DC */ lui    $at, 0x4090
/* 11E0 */ addiu  $t7, $zero, -0x1
/* 11E4 */ swc1   $f18, 0xD0($sp)
/* 11E8 */ lwc1   $f4, 0x34($v1)
/* 11EC */ addiu  $t8, $zero, 0x4
/* 11F0 */ addiu  $a0, $sp, 0xB4
/* 11F4 */ swc1   $f4, 0xD4($sp)
/* 11F8 */ lwc1   $f8, 0x10($v1)
/* 11FC */ addiu  $a1, $sp, 0xD8
/* 1200 */ addiu  $a2, $sp, 0xCC
/* 1204 */ sub.s  $f6, $f8, $f10
/* 1208 */ mul.s  $f8, $f14, $f0
/* 120C */ addiu  $a3, $sp, 0x88
/* 1210 */ swc1   $f6, 0xD8($sp)
/* 1214 */ lwc1   $f18, 0x24($v1)
/* 1218 */ mtc1   $at, $f6
/* 121C */ swc1   $f18, 0xDC($sp)
/* 1220 */ lwc1   $f4, 0x30($v1)
/* 1224 */ sw     $t9, 0x10($sp)
/* 1228 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 122C */ sub.s  $f10, $f4, $f8
/* 1230 */ sb     $t7, 0x98($sp)
/* 1234 */ sb     $t8, 0x9C($sp)
/* 1238 */ swc1   $f6, 0x88($sp)
/* 123C */ jalr   $t9
/* 1240 */ swc1   $f10, 0xE0($sp)
/* 1244 */ lw     $gp, 0x30($sp)
/* 1248 */ or     $a0, $s1, $zero
/* 124C */ addiu  $a1, $sp, 0xB4
/* 1250 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 1254 */ addiu  $a2, $zero, 0x1
/* 1258 */ jalr   $t9
/* 125C */ nop
/* 1260 */ lw     $gp, 0x30($sp)
/* 1264 */ addiu  $t0, $sp, 0x48
/* 1268 */ sw     $t0, 0x10($sp)
/* 126C */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 1270 */ or     $a0, $s1, $zero
/* 1274 */ addiu  $a1, $sp, 0xD8
/* 1278 */ addiu  $a2, $sp, 0xCC
/* 127C */ addiu  $a3, $zero, 0x1
/* 1280 */ jalr   $t9
/* 1284 */ sw     $zero, 0x14($sp)
/* 1288 */ lwc1   $f18, 0xCC($sp)
/* 128C */ lw     $t1, 0x0($s0)
/* 1290 */ lw     $gp, 0x30($sp)
/* 1294 */ swc1   $f18, 0x14($t1)
/* 1298 */ lw     $t2, 0x0($s0)
/* 129C */ lwc1   $f4, 0xD0($sp)
/* 12A0 */ swc1   $f4, 0x24($t2)
/* 12A4 */ lw     $t3, 0x0($s0)
/* 12A8 */ lwc1   $f8, 0xD4($sp)
/* 12AC */ swc1   $f8, 0x34($t3)
/* 12B0 */ lw     $v1, 0x0($s0)
/* 12B4 */ lw     $t9, GOT_sqrtf($gp)
/* 12B8 */ lwc1   $f10, 0x14($v1)
/* 12BC */ lwc1   $f6, 0x10($v1)
/* 12C0 */ lwc1   $f18, 0x34($v1)
/* 12C4 */ lwc1   $f4, 0x30($v1)
/* 12C8 */ sub.s  $f2, $f10, $f6
/* 12CC */ sub.s  $f14, $f18, $f4
/* 12D0 */ mul.s  $f8, $f2, $f2
/* 12D4 */ nop
/* 12D8 */ mul.s  $f10, $f14, $f14
/* 12DC */ jalr   $t9
/* 12E0 */ add.s  $f12, $f8, $f10
/* 12E4 */ lw     $t4, 0x0($s0)
/* 12E8 */ lw     $gp, 0x30($sp)
/* 12EC */ addiu  $t8, $zero, 0x4
/* 12F0 */ swc1   $f0, 0x118($t4)
/* 12F4 */ lw     $v1, 0x0($s0)
/* 12F8 */ lw     $t1, GOT_curveEvalHermite($gp)
/* 12FC */ lw     $t3, GOT_curveCoefHermite($gp)
/* 1300 */ addiu  $t5, $v1, 0x40
/* 1304 */ sw     $t5, 0xFC($v1)
/* 1308 */ lw     $v1, 0x0($s0)
/* 130C */ addiu  $t6, $v1, 0x50
/* 1310 */ sw     $t6, 0x100($v1)
/* 1314 */ lw     $t7, 0x0($s0)
/* 1318 */ sw     $zero, 0x104($t7)
/* 131C */ lw     $t9, 0x0($s0)
/* 1320 */ sw     $t8, 0x108($t9)
/* 1324 */ lw     $t0, 0x0($s0)
/* 1328 */ sw     $zero, 0xF8($t0)
/* 132C */ lw     $t2, 0x0($s0)
/* 1330 */ sw     $t1, 0x10C($t2)
/* 1334 */ lw     $t4, 0x0($s0)
/* 1338 */ sw     $t3, 0x110($t4)
/* 133C */ lw     $t5, 0x100($sp)
/* 1340 */ lw     $t7, 0x0($s0)
/* 1344 */ lh     $t6, 0x0($t5)
/* 1348 */ mtc1   $t6, $f6
/* 134C */ nop
/* 1350 */ cvt.s.w $f18, $f6
/* 1354 */ swc1   $f18, 0x40($t7)
/* 1358 */ lw     $v1, 0x0($s0)
/* 135C */ lw     $t9, GOT_arctan2f($gp)
/* 1360 */ lwc1   $f6, 0x20($s1)
/* 1364 */ lwc1   $f8, 0x18($s1)
/* 1368 */ lwc1   $f4, 0x14($v1)
/* 136C */ lwc1   $f10, 0x34($v1)
/* 1370 */ sub.s  $f12, $f4, $f8
/* 1374 */ jalr   $t9
/* 1378 */ sub.s  $f14, $f10, $f6
/* 137C */ ori    $t8, $zero, 0x8000
/* 1380 */ subu   $t9, $t8, $v0
/* 1384 */ sll    $t0, $t9, 16
/* 1388 */ sra    $t1, $t0, 16
/* 138C */ mtc1   $t1, $f18
/* 1390 */ lw     $t2, 0x0($s0)
/* 1394 */ lw     $gp, 0x30($sp)
/* 1398 */ cvt.s.w $f4, $f18
/* 139C */ lui    $at, 0x4700
/* 13A0 */ mtc1   $at, $f14
/* 13A4 */ lui    $at, 0xC700
/* 13A8 */ swc1   $f4, 0x44($t2)
/* 13AC */ lw     $t3, 0x0($s0)
/* 13B0 */ swc1   $f20, 0x48($t3)
/* 13B4 */ lw     $t4, 0x0($s0)
/* 13B8 */ swc1   $f20, 0x4C($t4)
/* 13BC */ lw     $v1, 0x0($s0)
/* 13C0 */ lwc1   $f0, 0x40($v1)
/* 13C4 */ lwc1   $f12, 0x44($v1)
/* 13C8 */ sub.s  $f2, $f0, $f12
/* 13CC */ c.lt.s $f14, $f2
/* 13D0 */ nop
/* 13D4 */ bc1tl  .L13F8
/* 13D8 */ c.lt.s $f0, $f20
/* 13DC */ mtc1   $at, $f8
/* 13E0 */ nop
/* 13E4 */ c.lt.s $f2, $f8
/* 13E8 */ nop
/* 13EC */ bc1fl  .L1444
/* 13F0 */ lw     $t5, 0x100($sp)
/* 13F4 */ c.lt.s $f0, $f20
.L13F8:
/* 13F8 */ nop
/* 13FC */ bc1fl  .L1420
/* 1400 */ c.lt.s $f12, $f20
/* 1404 */ lw     $at, GOT_ro($gp)
/* 1408 */ lwc1   $f16, %lo(ro_3C)($at)
/* 140C */ add.s  $f10, $f0, $f16
/* 1410 */ swc1   $f10, 0x40($v1)
/* 1414 */ b      .L1440
/* 1418 */ lw     $v1, 0x0($s0)
/* 141C */ c.lt.s $f12, $f20
.L1420:
/* 1420 */ nop
/* 1424 */ bc1fl  .L1444
/* 1428 */ lw     $t5, 0x100($sp)
/* 142C */ lw     $at, GOT_ro($gp)
/* 1430 */ lwc1   $f16, %lo(ro_40)($at)
/* 1434 */ add.s  $f6, $f12, $f16
/* 1438 */ swc1   $f6, 0x44($v1)
/* 143C */ lw     $v1, 0x0($s0)
.L1440:
/* 1440 */ lw     $t5, 0x100($sp)
.L1444:
/* 1444 */ lw     $at, GOT_ro($gp)
/* 1448 */ lh     $t6, 0x2($t5)
/* 144C */ lwc1   $f16, %lo(ro_44)($at)
/* 1450 */ lui    $at, 0xC700
/* 1454 */ mtc1   $t6, $f18
/* 1458 */ nop
/* 145C */ cvt.s.w $f4, $f18
/* 1460 */ swc1   $f4, 0x50($v1)
/* 1464 */ lw     $t7, 0x0($s0)
/* 1468 */ swc1   $f20, 0x54($t7)
/* 146C */ lw     $t8, 0x0($s0)
/* 1470 */ swc1   $f20, 0x58($t8)
/* 1474 */ lw     $t9, 0x0($s0)
/* 1478 */ swc1   $f20, 0x5C($t9)
/* 147C */ lw     $v1, 0x0($s0)
/* 1480 */ lwc1   $f0, 0x50($v1)
/* 1484 */ lwc1   $f12, 0x54($v1)
/* 1488 */ sub.s  $f2, $f0, $f12
/* 148C */ c.lt.s $f14, $f2
/* 1490 */ nop
/* 1494 */ bc1tl  .L14B8
/* 1498 */ c.lt.s $f0, $f20
/* 149C */ mtc1   $at, $f8
/* 14A0 */ nop
/* 14A4 */ c.lt.s $f2, $f8
/* 14A8 */ nop
/* 14AC */ bc1f   .L14F8
/* 14B0 */ nop
/* 14B4 */ c.lt.s $f0, $f20
.L14B8:
/* 14B8 */ nop
/* 14BC */ bc1fl  .L14DC
/* 14C0 */ c.lt.s $f12, $f20
/* 14C4 */ add.s  $f10, $f0, $f16
/* 14C8 */ swc1   $f10, 0x50($v1)
/* 14CC */ lw     $v1, GOT_bss($gp)
/* 14D0 */ b      .L14F8
/* 14D4 */ lw     $v1, %lo(bss_0)($v1)
/* 14D8 */ c.lt.s $f12, $f20
.L14DC:
/* 14DC */ nop
/* 14E0 */ bc1f   .L14F8
/* 14E4 */ nop
/* 14E8 */ add.s  $f6, $f12, $f16
/* 14EC */ swc1   $f6, 0x54($v1)
/* 14F0 */ lw     $v1, GOT_bss($gp)
/* 14F4 */ lw     $v1, %lo(bss_0)($v1)
.L14F8:
/* 14F8 */ lw     $t9, GOT_curveMoveInit($gp)
/* 14FC */ addiu  $a0, $v1, 0x78
/* 1500 */ jalr   $t9
/* 1504 */ nop
/* 1508 */ lw     $gp, 0x30($sp)
/* 150C */ lw     $ra, 0x34($sp)
/* 1510 */ ldc1   $f20, 0x20($sp)
/* 1514 */ lw     $s0, 0x28($sp)
/* 1518 */ lw     $s1, 0x2C($sp)
/* 151C */ jr     $ra
/* 1520 */ addiu  $sp, $sp, 0x100

# Starts the flight back; the player fades in.
glabel camLookStartFlyBack
/* 1524 */ lui    $gp, 0x0
/* 1528 */ ori    $gp, $gp, 0x0
/* 152C */ nop
/* 1530 */ addiu  $sp, $sp, -0x20
/* 1534 */ lw     $v1, GOT_bss($gp)
/* 1538 */ sw     $ra, 0x1C($sp)
/* 153C */ sw     $gp, 0x18($sp)
/* 1540 */ sw     $a0, 0x20($sp)
/* 1544 */ sw     $a1, 0x24($sp)
/* 1548 */ addiu  $v1, $v1, %lo(bss_0)
/* 154C */ lw     $v0, 0x0($v1)
/* 1550 */ addiu  $t9, $zero, 0x4
/* 1554 */ lw     $t2, GOT_curveEvalHermite($gp)
/* 1558 */ addiu  $t6, $v0, 0x10
/* 155C */ sw     $t6, 0xFC($v0)
/* 1560 */ lw     $v0, 0x0($v1)
/* 1564 */ lw     $t4, GOT_curveCoefHermite($gp)
/* 1568 */ addiu  $t7, $v0, 0x20
/* 156C */ sw     $t7, 0x100($v0)
/* 1570 */ lw     $v0, 0x0($v1)
/* 1574 */ addiu  $t8, $v0, 0x30
/* 1578 */ sw     $t8, 0x104($v0)
/* 157C */ lw     $t0, 0x0($v1)
/* 1580 */ sw     $t9, 0x108($t0)
/* 1584 */ lw     $t1, 0x0($v1)
/* 1588 */ sw     $zero, 0xF8($t1)
/* 158C */ lw     $t3, 0x0($v1)
/* 1590 */ sw     $t2, 0x10C($t3)
/* 1594 */ lw     $t5, 0x0($v1)
/* 1598 */ sw     $t4, 0x110($t5)
/* 159C */ lw     $t9, GOT_curveMoveInit($gp)
/* 15A0 */ lw     $a0, 0x0($v1)
/* 15A4 */ jalr   $t9
/* 15A8 */ addiu  $a0, $a0, 0x78
/* 15AC */ lw     $t6, 0x20($sp)
/* 15B0 */ lw     $gp, 0x18($sp)
/* 15B4 */ lw     $v0, 0xA0($t6)
/* 15B8 */ lh     $t7, 0x6($v0)
/* 15BC */ andi   $t8, $t7, 0xFDFF
/* 15C0 */ sh     $t8, 0x6($v0)
/* 15C4 */ lw     $ra, 0x1C($sp)
/* 15C8 */ jr     $ra
/* 15CC */ addiu  $sp, $sp, 0x20

dll_rodata
ro_0:
    .word 0x477FFF00  # 65535f
ro_4:
    .word 0x477FFF00  # 65535f
jtbl_8:
    .gpword .L584
    .gpword .L5B4
    .gpword .L62C
    .gpword .L6FC
    .gpword .L778
    .gpword .L680
ro_20:
    .word 0x3E4CCCCD  # 0.2f
ro_24:
    .word 0x3E4CCCCD  # 0.2f
ro_28:
    .word 0x44E38000  # 1820f
ro_2C:
    .word 0xC4E38000  # -1820f
ro_30:
    .word 0x477FFF00  # 65535f
ro_34:
    .word 0x477FFF00  # 65535f
ro_38:
    .word 0x3DF5C28F  # 0.12f
ro_3C:
    .word 0x477FFF00  # 65535f
ro_40:
    .word 0x477FFF00  # 65535f
ro_44:
    .word 0x477FFF00  # 65535f
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
