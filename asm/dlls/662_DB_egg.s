# DLL 662 (id 0x81C5): DB_egg (objects: DB_egg)
# text 0x1B50, rodata 0x110, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DB_egg_ctor
dll_dtor   DB_egg_dtor
dll_export DB_egg_setup  # 0
dll_export DB_egg_control  # 1
dll_export DB_egg_update  # 2
dll_export DB_egg_print  # 3
dll_export DB_egg_free  # 4
dll_export DB_egg_getModelFlags  # 5
dll_export DB_egg_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import objGetPlayer, 0x14
got_import trackFindBlock, 0x18
got_import objMove, 0x1C
got_import bitTableGet, 0x20
got_import D_8008C958, 0x24
got_import D_8008C960, 0x28
got_import mathRnd, 0x2C
got_import gDLL_waterfx, 0x30
got_import bitTableSet, 0x34
got_import vec3fDistanceXZ, 0x38
got_import joyGetPressed, 0x3C
got_import objSendMessage, 0x40
got_import func_80060B20, 0x44
got_import gDLL_partfx, 0x48
got_import gDLL_curves, 0x4C
got_import curveMoveAdvance, 0x50
got_import sqrtf, 0x54
got_import vec3fNormalise, 0x58
got_import objGetHit, 0x5C
got_import hitLinesMove, 0x60
got_import objDrawModel, 0x64
got_import objRemoveFromGroup, 0x68
got_import objGetGroup, 0x6C
got_import sinCosF_A, 0x70
got_import sinCosF_B, 0x74
got_import hitTrackGetHeights, 0x78
got_import objAddToGroup, 0x7C
got_import objPopMessage, 0x80
dll_gp_relocs
    .word DB_egg_setup
    .word DB_egg_control
    .word DB_egg_update
    .word DB_egg_print
    .word DB_egg_free
    .word DB_egg_addCurrents
    .word DB_egg_getHeightOffset
    .word DB_egg_collect
    .word DB_egg_reset
    .word DB_egg_handleMessages
dll_data_relocs
dll_got_end

dll_text

glabel DB_egg_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DB_egg_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DB_egg_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_text($gp)
/* 003C */ lw     $a1, 0xB8($a0)
/* 0040 */ sw     $a0, 0x20($sp)
/* 0044 */ addiu  $t9, $t9, %lo(DB_egg_reset)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $a0, 0x20($sp)
/* 0058 */ addiu  $a1, $zero, 0x4
/* 005C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $ra, 0x1C($sp)
/* 0070 */ addiu  $sp, $sp, 0x20
/* 0074 */ jr     $ra
/* 0078 */ nop

# export 1
glabel DB_egg_control
/* 007C */ lui    $gp, 0x0
/* 0080 */ ori    $gp, $gp, 0x0
/* 0084 */ nop
/* 0088 */ addiu  $sp, $sp, -0x70
/* 008C */ sw     $s0, 0x1C($sp)
/* 0090 */ or     $s0, $a0, $zero
/* 0094 */ sw     $ra, 0x24($sp)
/* 0098 */ sw     $gp, 0x20($sp)
/* 009C */ lw     $t9, GOT_objGetPlayer($gp)
/* 00A0 */ lw     $v1, 0x4C($s0)
/* 00A4 */ jalr   $t9
/* 00A8 */ sw     $v1, 0x6C($sp)
/* 00AC */ lw     $gp, 0x20($sp)
/* 00B0 */ sw     $v0, 0x68($sp)
/* 00B4 */ lw     $t6, 0xB8($s0)
/* 00B8 */ lw     $t8, GOT_data($gp)
/* 00BC */ addiu  $t7, $sp, 0x3C
/* 00C0 */ sw     $t6, 0x60($sp)
/* 00C4 */ addiu  $t8, $t8, %lo(data_0)
/* 00C8 */ lw     $at, 0x0($t8)
/* 00CC */ lw     $t3, 0x4($t8)
/* 00D0 */ sw     $at, 0x0($t7)
/* 00D4 */ sw     $t3, 0x4($t7)
/* 00D8 */ lw     $t9, GOT_trackFindBlock($gp)
/* 00DC */ lw     $a2, 0x14($s0)
/* 00E0 */ lwc1   $f14, 0x10($s0)
/* 00E4 */ jalr   $t9
/* 00E8 */ lwc1   $f12, 0xC($s0)
/* 00EC */ addiu  $at, $zero, -0x1
/* 00F0 */ lw     $gp, 0x20($sp)
/* 00F4 */ beq    $v0, $at, .LD14
/* 00F8 */ lw     $v1, 0x6C($sp)
/* 00FC */ lw     $t9, GOT_text($gp)
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ sw     $v1, 0x6C($sp)
/* 0108 */ addiu  $t9, $t9, %lo(DB_egg_handleMessages)
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $v0, 0x54($s0)
/* 0118 */ lw     $t0, 0x60($sp)
/* 011C */ lw     $gp, 0x20($sp)
/* 0120 */ lh     $t4, 0x58($v0)
/* 0124 */ lw     $v1, 0x6C($sp)
/* 0128 */ andi   $t5, $t4, 0xFBFF
/* 012C */ sh     $t5, 0x58($v0)
/* 0130 */ lbu    $t6, 0x10C($t0)
/* 0134 */ addiu  $t2, $t6, -0x1
/* 0138 */ sltiu  $at, $t2, 0xC
/* 013C */ beql   $at, $zero, .LC28
/* 0140 */ lbu    $t4, 0xAF($s0)
/* 0144 */ lw     $at, GOT_ro($gp)
/* 0148 */ sll    $t2, $t2, 2
/* 014C */ addu   $at, $at, $t2
/* 0150 */ lw     $t2, %lo(jtbl_98)($at)
/* 0154 */ addu   $t2, $t2, $gp
/* 0158 */ jr     $t2
/* 015C */ nop
.L160:
/* 0160 */ lw     $t9, 0xE0($s0)
/* 0164 */ mtc1   $zero, $f0
/* 0168 */ or     $a0, $s0, $zero
/* 016C */ bnez   $t9, .L184
/* 0170 */ addiu  $a1, $sp, 0x5C
/* 0174 */ lw     $v0, 0x54($s0)
/* 0178 */ lh     $t7, 0x58($v0)
/* 017C */ ori    $t8, $t7, 0x1
/* 0180 */ sh     $t8, 0x58($v0)
.L184:
/* 0184 */ lw     $t9, GOT_text($gp)
/* 0188 */ mfc1   $a2, $f0
/* 018C */ mfc1   $a3, $f0
/* 0190 */ addiu  $t3, $zero, 0x1
/* 0194 */ addiu  $t9, $t9, %lo(DB_egg_getHeightOffset)
/* 0198 */ jalr   $t9
/* 019C */ sw     $t3, 0x10($sp)
/* 01A0 */ bnez   $v0, .L1B8
/* 01A4 */ lw     $gp, 0x20($sp)
/* 01A8 */ lw     $t5, 0x60($sp)
/* 01AC */ addiu  $t4, $zero, 0x2
/* 01B0 */ b      .LC24
/* 01B4 */ sb     $t4, 0x10C($t5)
.L1B8:
/* 01B8 */ lwc1   $f2, 0x5C($sp)
/* 01BC */ mtc1   $zero, $f4
/* 01C0 */ lw     $t2, 0x60($sp)
/* 01C4 */ or     $a0, $s0, $zero
/* 01C8 */ c.le.s $f4, $f2
/* 01CC */ nop
/* 01D0 */ bc1fl  .L1E4
/* 01D4 */ neg.s  $f0, $f2
/* 01D8 */ b      .L1E4
/* 01DC */ mov.s  $f0, $f2
/* 01E0 */ neg.s  $f0, $f2
.L1E4:
/* 01E4 */ lw     $at, GOT_ro($gp)
/* 01E8 */ lwc1   $f6, %lo(ro_C8)($at)
/* 01EC */ lui    $at, 0xBF00
/* 01F0 */ c.lt.s $f0, $f6
/* 01F4 */ nop
/* 01F8 */ bc1fl  .L21C
/* 01FC */ lwc1   $f8, 0x28($s0)
/* 0200 */ mtc1   $zero, $f0
/* 0204 */ addiu  $t6, $zero, 0x1
/* 0208 */ sb     $t6, 0x10C($t2)
/* 020C */ swc1   $f0, 0x24($s0)
/* 0210 */ b      .LC24
/* 0214 */ swc1   $f0, 0x2C($s0)
/* 0218 */ lwc1   $f8, 0x28($s0)
.L21C:
/* 021C */ mtc1   $at, $f10
/* 0220 */ mtc1   $zero, $f18
/* 0224 */ add.s  $f16, $f8, $f10
/* 0228 */ swc1   $f16, 0x28($s0)
/* 022C */ lwc1   $f4, 0x5C($sp)
/* 0230 */ c.lt.s $f18, $f4
/* 0234 */ nop
/* 0238 */ bc1f   .L258
/* 023C */ nop
/* 0240 */ lw     $at, GOT_ro($gp)
/* 0244 */ lwc1   $f6, 0x28($s0)
/* 0248 */ lwc1   $f10, %lo(ro_CC)($at)
/* 024C */ neg.s  $f8, $f6
/* 0250 */ mul.s  $f16, $f8, $f10
/* 0254 */ swc1   $f16, 0x28($s0)
.L258:
/* 0258 */ lw     $t9, GOT_objMove($gp)
/* 025C */ lw     $a1, 0x24($s0)
/* 0260 */ lw     $a2, 0x28($s0)
/* 0264 */ jalr   $t9
/* 0268 */ lw     $a3, 0x2C($s0)
/* 026C */ b      .LC24
/* 0270 */ lw     $gp, 0x20($sp)
.L274:
/* 0274 */ lw     $t9, 0xE0($s0)
/* 0278 */ bnel   $t9, $zero, .LC28
/* 027C */ lbu    $t4, 0xAF($s0)
/* 0280 */ lw     $v0, 0x54($s0)
/* 0284 */ lh     $t7, 0x58($v0)
/* 0288 */ ori    $t8, $t7, 0x1
/* 028C */ b      .LC24
/* 0290 */ sh     $t8, 0x58($v0)
.L294:
/* 0294 */ lbu    $t3, 0x10D($t0)
/* 0298 */ andi   $t4, $t3, 0x4
/* 029C */ beql   $t4, $zero, .L334
/* 02A0 */ lw     $v0, 0x54($s0)
/* 02A4 */ lbu    $t5, 0xAF($s0)
/* 02A8 */ lwc1   $f4, 0xC($s0)
/* 02AC */ lui    $at, 0x447A
/* 02B0 */ ori    $t6, $t5, 0x8
/* 02B4 */ sb     $t6, 0xAF($s0)
/* 02B8 */ lwc1   $f18, 0x8($v1)
/* 02BC */ mtc1   $at, $f0
/* 02C0 */ lwc1   $f10, 0x24($s0)
/* 02C4 */ sub.s  $f6, $f18, $f4
/* 02C8 */ lwc1   $f4, 0x10($s0)
/* 02CC */ addiu  $a0, $zero, 0x44D
/* 02D0 */ div.s  $f8, $f6, $f0
/* 02D4 */ add.s  $f16, $f10, $f8
/* 02D8 */ lwc1   $f8, 0x28($s0)
/* 02DC */ swc1   $f16, 0x24($s0)
/* 02E0 */ lwc1   $f18, 0xC($v1)
/* 02E4 */ sub.s  $f6, $f18, $f4
/* 02E8 */ lwc1   $f4, 0x14($s0)
/* 02EC */ div.s  $f10, $f6, $f0
/* 02F0 */ add.s  $f16, $f8, $f10
/* 02F4 */ lwc1   $f10, 0x2C($s0)
/* 02F8 */ swc1   $f16, 0x28($s0)
/* 02FC */ lwc1   $f18, 0x10($v1)
/* 0300 */ sub.s  $f6, $f18, $f4
/* 0304 */ div.s  $f8, $f6, $f0
/* 0308 */ add.s  $f16, $f10, $f8
/* 030C */ swc1   $f16, 0x2C($s0)
/* 0310 */ lw     $t9, GOT_bitTableGet($gp)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ beqz   $v0, .L330
/* 0320 */ lw     $gp, 0x20($sp)
/* 0324 */ lw     $t9, 0x60($sp)
/* 0328 */ addiu  $t2, $zero, 0xA
/* 032C */ sb     $t2, 0x10C($t9)
.L330:
/* 0330 */ lw     $v0, 0x54($s0)
.L334:
/* 0334 */ mtc1   $zero, $f0
/* 0338 */ lw     $t9, GOT_text($gp)
/* 033C */ lh     $t7, 0x58($v0)
/* 0340 */ or     $a0, $s0, $zero
/* 0344 */ addiu  $t9, $t9, %lo(DB_egg_addCurrents)
/* 0348 */ ori    $t8, $t7, 0x400
/* 034C */ sh     $t8, 0x58($v0)
/* 0350 */ addiu  $a1, $sp, 0x50
/* 0354 */ swc1   $f0, 0x58($sp)
/* 0358 */ swc1   $f0, 0x54($sp)
/* 035C */ jalr   $t9
/* 0360 */ swc1   $f0, 0x50($sp)
/* 0364 */ lwc1   $f18, 0x24($s0)
/* 0368 */ lwc1   $f4, 0x50($sp)
/* 036C */ lw     $gp, 0x20($sp)
/* 0370 */ lwc1   $f10, 0x28($s0)
/* 0374 */ add.s  $f6, $f18, $f4
/* 0378 */ lwc1   $f18, 0x2C($s0)
/* 037C */ lw     $at, GOT_D_8008C958($gp)
/* 0380 */ lw     $t9, GOT_text($gp)
/* 0384 */ swc1   $f6, 0x24($s0)
/* 0388 */ lwc1   $f8, 0x54($sp)
/* 038C */ addiu  $t3, $zero, 0x1
/* 0390 */ addiu  $t9, $t9, %lo(DB_egg_getHeightOffset)
/* 0394 */ add.s  $f16, $f10, $f8
/* 0398 */ lwc1   $f10, 0x24($s0)
/* 039C */ or     $a0, $s0, $zero
/* 03A0 */ addiu  $a1, $sp, 0x5C
/* 03A4 */ swc1   $f16, 0x28($s0)
/* 03A8 */ lwc1   $f4, 0x58($sp)
/* 03AC */ add.s  $f6, $f18, $f4
/* 03B0 */ swc1   $f6, 0x2C($s0)
/* 03B4 */ lwc1   $f0, 0x0($at)
/* 03B8 */ lwc1   $f16, 0x2C($s0)
/* 03BC */ sw     $t3, 0x10($sp)
/* 03C0 */ mul.s  $f8, $f10, $f0
/* 03C4 */ nop
/* 03C8 */ mul.s  $f18, $f16, $f0
/* 03CC */ mfc1   $a2, $f8
/* 03D0 */ mfc1   $a3, $f18
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ beqz   $v0, .L44C
/* 03E0 */ lw     $gp, 0x20($sp)
/* 03E4 */ lw     $at, GOT_ro($gp)
/* 03E8 */ lwc1   $f4, 0x24($s0)
/* 03EC */ lwc1   $f10, 0x2C($s0)
/* 03F0 */ lwc1   $f2, %lo(ro_D0)($at)
/* 03F4 */ lw     $at, GOT_D_8008C958($gp)
/* 03F8 */ lw     $t9, GOT_text($gp)
/* 03FC */ mul.s  $f6, $f4, $f2
/* 0400 */ addiu  $t4, $zero, 0x1
/* 0404 */ addiu  $t9, $t9, %lo(DB_egg_getHeightOffset)
/* 0408 */ mul.s  $f8, $f10, $f2
/* 040C */ or     $a0, $s0, $zero
/* 0410 */ addiu  $a1, $sp, 0x5C
/* 0414 */ swc1   $f6, 0x24($s0)
/* 0418 */ lwc1   $f16, 0x24($s0)
/* 041C */ swc1   $f8, 0x2C($s0)
/* 0420 */ lwc1   $f0, 0x0($at)
/* 0424 */ lwc1   $f4, 0x2C($s0)
/* 0428 */ sw     $t4, 0x10($sp)
/* 042C */ mul.s  $f18, $f16, $f0
/* 0430 */ nop
/* 0434 */ mul.s  $f6, $f4, $f0
/* 0438 */ mfc1   $a2, $f18
/* 043C */ mfc1   $a3, $f6
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lw     $gp, 0x20($sp)
.L44C:
/* 044C */ lw     $at, GOT_D_8008C960($gp)
/* 0450 */ lw     $t5, 0x60($sp)
/* 0454 */ mtc1   $zero, $f18
/* 0458 */ lwc1   $f0, 0x0($at)
/* 045C */ lwc1   $f10, 0x5C($sp)
/* 0460 */ lwc1   $f8, 0x0($t5)
/* 0464 */ c.eq.s $f18, $f0
/* 0468 */ add.s  $f16, $f10, $f8
/* 046C */ bc1t   .L490
/* 0470 */ swc1   $f16, 0x5C($sp)
/* 0474 */ lw     $at, GOT_ro($gp)
/* 0478 */ lwc1   $f4, %lo(ro_D4)($at)
/* 047C */ mul.s  $f6, $f0, $f4
/* 0480 */ nop
/* 0484 */ mul.s  $f10, $f6, $f16
/* 0488 */ b      .L49C
/* 048C */ swc1   $f10, 0x28($s0)
.L490:
/* 0490 */ mtc1   $zero, $f8
/* 0494 */ nop
/* 0498 */ swc1   $f8, 0x28($s0)
.L49C:
/* 049C */ lw     $t9, GOT_mathRnd($gp)
/* 04A0 */ addiu  $a0, $zero, 0x64
/* 04A4 */ addiu  $a1, $zero, 0x1388
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ mtc1   $v0, $f18
/* 04B4 */ lwc1   $f2, 0x5C($sp)
/* 04B8 */ lw     $gp, 0x20($sp)
/* 04BC */ cvt.s.w $f4, $f18
/* 04C0 */ addiu  $a0, $zero, 0x64
/* 04C4 */ lw     $t9, GOT_mathRnd($gp)
/* 04C8 */ addiu  $a1, $zero, 0x1388
/* 04CC */ mul.s  $f6, $f4, $f2
/* 04D0 */ trunc.w.s $f16, $f6
/* 04D4 */ mfc1   $t2, $f16
/* 04D8 */ jalr   $t9
/* 04DC */ sh     $t2, 0x4A($sp)
/* 04E0 */ mtc1   $v0, $f10
/* 04E4 */ lwc1   $f18, 0x5C($sp)
/* 04E8 */ lh     $v1, 0x2($s0)
/* 04EC */ cvt.s.w $f8, $f10
/* 04F0 */ lh     $t3, 0x4A($sp)
/* 04F4 */ lh     $t0, 0x4($s0)
/* 04F8 */ lw     $gp, 0x20($sp)
/* 04FC */ subu   $t4, $t3, $v1
/* 0500 */ sra    $t5, $t4, 8
/* 0504 */ mul.s  $f4, $f8, $f18
/* 0508 */ addu   $t6, $v1, $t5
/* 050C */ sh     $t6, 0x2($s0)
/* 0510 */ or     $a0, $s0, $zero
/* 0514 */ lw     $a1, 0x24($s0)
/* 0518 */ lw     $a2, 0x28($s0)
/* 051C */ lw     $a3, 0x2C($s0)
/* 0520 */ trunc.w.s $f6, $f4
/* 0524 */ mfc1   $t1, $f6
/* 0528 */ nop
/* 052C */ sll    $t7, $t1, 16
/* 0530 */ sra    $t8, $t7, 16
/* 0534 */ subu   $t2, $t8, $t0
/* 0538 */ sra    $t9, $t2, 8
/* 053C */ addu   $t7, $t0, $t9
/* 0540 */ sh     $t7, 0x4($s0)
/* 0544 */ lw     $t9, GOT_objMove($gp)
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $gp, 0x20($sp)
/* 0554 */ or     $a0, $zero, $zero
/* 0558 */ addiu  $a1, $zero, 0xA
/* 055C */ lw     $t9, GOT_mathRnd($gp)
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ bnez   $v0, .L610
/* 056C */ lw     $gp, 0x20($sp)
/* 0570 */ lw     $at, GOT_ro($gp)
/* 0574 */ lwc1   $f2, 0x5C($sp)
/* 0578 */ or     $v0, $zero, $zero
/* 057C */ lwc1   $f16, %lo(ro_D8)($at)
/* 0580 */ c.lt.s $f2, $f16
/* 0584 */ nop
/* 0588 */ bc1f   .L594
/* 058C */ nop
/* 0590 */ addiu  $v0, $zero, 0x1
.L594:
/* 0594 */ bltz   $v0, .L5A4
/* 0598 */ negu   $v1, $v0
/* 059C */ b      .L5A4
/* 05A0 */ or     $v1, $v0, $zero
.L5A4:
/* 05A4 */ beqz   $v1, .L610
/* 05A8 */ nop
/* 05AC */ lw     $t9, GOT_mathRnd($gp)
/* 05B0 */ addiu  $a0, $zero, 0x1
/* 05B4 */ addiu  $a1, $zero, 0xA
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ mtc1   $v0, $f18
/* 05C4 */ lw     $gp, 0x20($sp)
/* 05C8 */ lw     $t8, 0x60($sp)
/* 05CC */ cvt.s.w $f4, $f18
/* 05D0 */ lw     $t4, GOT_gDLL_waterfx($gp)
/* 05D4 */ lwc1   $f10, 0x10($s0)
/* 05D8 */ lwc1   $f8, 0x0($t8)
/* 05DC */ lw     $t4, 0x0($t4)
/* 05E0 */ lwc1   $f12, 0xC($s0)
/* 05E4 */ lw     $a2, 0x14($s0)
/* 05E8 */ lh     $a3, 0x0($s0)
/* 05EC */ addiu  $t3, $zero, 0x1
/* 05F0 */ sw     $t3, 0x14($sp)
/* 05F4 */ swc1   $f4, 0x10($sp)
/* 05F8 */ lw     $t5, 0x0($t4)
/* 05FC */ sub.s  $f14, $f10, $f8
/* 0600 */ lw     $t9, 0x14($t5)  # gDLL_waterfx[4]
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ lw     $gp, 0x20($sp)
.L610:
/* 0610 */ lw     $t9, GOT_bitTableGet($gp)
/* 0614 */ addiu  $a0, $zero, 0x426
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ beqz   $v0, .L6C4
/* 0624 */ lw     $gp, 0x20($sp)
/* 0628 */ lbu    $t6, 0xAF($s0)
/* 062C */ lw     $at, GOT_ro($gp)
/* 0630 */ andi   $t2, $t6, 0xFFF7
/* 0634 */ sb     $t2, 0xAF($s0)
/* 0638 */ lwc1   $f6, %lo(ro_DC)($at)
/* 063C */ lw     $at, GOT_D_8008C958($gp)
/* 0640 */ lw     $t7, 0x60($sp)
/* 0644 */ lwc1   $f16, 0x0($at)
/* 0648 */ lwc1   $f8, 0x0($t7)
/* 064C */ lui    $at, 0xC0E0
/* 0650 */ mul.s  $f10, $f6, $f16
/* 0654 */ mtc1   $at, $f4
/* 0658 */ sub.s  $f18, $f8, $f10
/* 065C */ c.lt.s $f18, $f4
/* 0660 */ swc1   $f18, 0x0($t7)
/* 0664 */ bc1f   .L6E4
/* 0668 */ nop
/* 066C */ lw     $t9, GOT_bitTableGet($gp)
/* 0670 */ addiu  $a0, $zero, 0x428
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $gp, 0x20($sp)
/* 0680 */ addiu  $a0, $zero, 0x428
/* 0684 */ addiu  $a1, $v0, 0x1
/* 0688 */ lw     $t9, GOT_bitTableSet($gp)
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ lw     $t3, 0x60($sp)
/* 0698 */ mtc1   $zero, $f18
/* 069C */ lw     $gp, 0x20($sp)
/* 06A0 */ addiu  $t8, $zero, 0x7
/* 06A4 */ sb     $t8, 0x10C($t3)
/* 06A8 */ lbu    $t4, 0xAF($s0)
/* 06AC */ swc1   $f18, 0x28($s0)
/* 06B0 */ swc1   $f18, 0x24($s0)
/* 06B4 */ ori    $t5, $t4, 0x8
/* 06B8 */ swc1   $f18, 0x2C($s0)
/* 06BC */ b      .L6E4
/* 06C0 */ sb     $t5, 0xAF($s0)
.L6C4:
/* 06C4 */ lw     $t9, 0x60($sp)
/* 06C8 */ lbu    $t6, 0x10D($t9)
/* 06CC */ andi   $t2, $t6, 0x2
/* 06D0 */ beqz   $t2, .L6E4
/* 06D4 */ nop
/* 06D8 */ lbu    $t7, 0xAF($s0)
/* 06DC */ ori    $t8, $t7, 0x8
/* 06E0 */ sb     $t8, 0xAF($s0)
.L6E4:
/* 06E4 */ b      .LC28
/* 06E8 */ lbu    $t4, 0xAF($s0)
.L6EC:
/* 06EC */ lbu    $t3, 0xAF($s0)
/* 06F0 */ ori    $t4, $t3, 0x8
/* 06F4 */ sb     $t4, 0xAF($s0)
/* 06F8 */ lw     $a0, 0x68($sp)
/* 06FC */ lw     $t9, 0x68($a0)
/* 0700 */ lw     $t6, 0x0($t9)
/* 0704 */ lw     $t9, 0x13C($t6)
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lw     $t2, 0x68($v0)
/* 0714 */ lw     $gp, 0x20($sp)
/* 0718 */ or     $a0, $v0, $zero
/* 071C */ lw     $t7, 0x0($t2)
/* 0720 */ addiu  $a1, $zero, 0x10
/* 0724 */ or     $a2, $zero, $zero
/* 0728 */ lw     $t9, 0x2C($t7)
/* 072C */ jalr   $t9
/* 0730 */ nop
/* 0734 */ addiu  $at, $zero, 0x4
/* 0738 */ bne    $v0, $at, .L764
/* 073C */ lw     $gp, 0x20($sp)
/* 0740 */ lw     $t3, 0x60($sp)
/* 0744 */ addiu  $t8, $zero, 0x5
/* 0748 */ mtc1   $zero, $f0
/* 074C */ sb     $t8, 0x10C($t3)
/* 0750 */ lbu    $t4, 0xAF($s0)
/* 0754 */ swc1   $f0, 0x24($s0)
/* 0758 */ swc1   $f0, 0x2C($s0)
/* 075C */ andi   $t5, $t4, 0xFFF7
/* 0760 */ sb     $t5, 0xAF($s0)
.L764:
/* 0764 */ b      .LC28
/* 0768 */ lbu    $t4, 0xAF($s0)
.L76C:
/* 076C */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0770 */ addiu  $a0, $s0, 0x18
/* 0774 */ addiu  $a1, $v1, 0x8
/* 0778 */ jalr   $t9
/* 077C */ nop
/* 0780 */ lui    $at, 0x4316
/* 0784 */ mtc1   $at, $f6
/* 0788 */ lw     $gp, 0x20($sp)
/* 078C */ lw     $t6, 0x60($sp)
/* 0790 */ c.lt.s $f6, $f0
/* 0794 */ nop
/* 0798 */ bc1f   .L7D0
/* 079C */ nop
/* 07A0 */ lbu    $t2, 0x10D($t6)
/* 07A4 */ andi   $t7, $t2, 0x2
/* 07A8 */ bnez   $t7, .L7D0
/* 07AC */ nop
/* 07B0 */ lw     $t9, GOT_text($gp)
/* 07B4 */ or     $a0, $s0, $zero
/* 07B8 */ addiu  $t9, $t9, %lo(DB_egg_collect)
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x20($sp)
/* 07C8 */ b      .LC24
/* 07CC */ sw     $zero, 0xE0($s0)
.L7D0:
/* 07D0 */ lw     $t9, GOT_joyGetPressed($gp)
/* 07D4 */ or     $a0, $zero, $zero
/* 07D8 */ jalr   $t9
/* 07DC */ nop
/* 07E0 */ andi   $t9, $v0, 0x8000
/* 07E4 */ beqz   $t9, .L808
/* 07E8 */ lw     $gp, 0x20($sp)
/* 07EC */ lw     $t3, 0x60($sp)
/* 07F0 */ addiu  $t8, $zero, 0x5
/* 07F4 */ sb     $t8, 0x10C($t3)
/* 07F8 */ lbu    $t4, 0xAF($s0)
/* 07FC */ andi   $t5, $t4, 0xFFF7
/* 0800 */ b      .LC24
/* 0804 */ sb     $t5, 0xAF($s0)
.L808:
/* 0808 */ lw     $v0, 0x54($s0)
/* 080C */ lui    $a1, 0x10
/* 0810 */ lui    $a3, 0x3
/* 0814 */ lh     $t6, 0x58($v0)
/* 0818 */ ori    $a3, $a3, 0x8000
/* 081C */ ori    $a1, $a1, 0x8
/* 0820 */ andi   $t2, $t6, 0xFFFE
/* 0824 */ sh     $t2, 0x58($v0)
/* 0828 */ lw     $t9, GOT_objSendMessage($gp)
/* 082C */ lw     $a0, 0x68($sp)
/* 0830 */ or     $a2, $s0, $zero
/* 0834 */ jalr   $t9
/* 0838 */ nop
/* 083C */ lbu    $t7, 0xAF($s0)
/* 0840 */ lw     $gp, 0x20($sp)
/* 0844 */ ori    $t9, $t7, 0x8
/* 0848 */ b      .LC24
/* 084C */ sb     $t9, 0xAF($s0)
.L850:
/* 0850 */ lw     $t9, GOT_func_80060B20($gp)
/* 0854 */ lw     $a0, GOT_ro($gp)
/* 0858 */ jalr   $t9
/* 085C */ addiu  $a0, $a0, %lo(ro_0)
/* 0860 */ lbu    $t8, 0xAF($s0)
/* 0864 */ lw     $gp, 0x20($sp)
/* 0868 */ ori    $t3, $t8, 0x8
/* 086C */ b      .LC24
/* 0870 */ sb     $t3, 0xAF($s0)
.L874:
/* 0874 */ mtc1   $zero, $f0
/* 0878 */ lw     $t9, GOT_text($gp)
/* 087C */ or     $a0, $s0, $zero
/* 0880 */ mfc1   $a2, $f0
/* 0884 */ addiu  $t9, $t9, %lo(DB_egg_getHeightOffset)
/* 0888 */ mfc1   $a3, $f0
/* 088C */ addiu  $a1, $sp, 0x5C
/* 0890 */ jalr   $t9
/* 0894 */ sw     $zero, 0x10($sp)
/* 0898 */ lwc1   $f2, 0x5C($sp)
/* 089C */ mtc1   $zero, $f16
/* 08A0 */ lw     $gp, 0x20($sp)
/* 08A4 */ lw     $t5, 0x60($sp)
/* 08A8 */ c.le.s $f16, $f2
/* 08AC */ or     $a0, $s0, $zero
/* 08B0 */ bc1fl  .L8C4
/* 08B4 */ neg.s  $f0, $f2
/* 08B8 */ b      .L8C4
/* 08BC */ mov.s  $f0, $f2
/* 08C0 */ neg.s  $f0, $f2
.L8C4:
/* 08C4 */ lw     $at, GOT_ro($gp)
/* 08C8 */ lwc1   $f8, %lo(ro_E0)($at)
/* 08CC */ c.lt.s $f0, $f8
/* 08D0 */ nop
/* 08D4 */ bc1f   .L8F4
/* 08D8 */ nop
/* 08DC */ mtc1   $zero, $f0
/* 08E0 */ addiu  $t4, $zero, 0x8
/* 08E4 */ sb     $t4, 0x10C($t5)
/* 08E8 */ swc1   $f0, 0x24($s0)
/* 08EC */ b      .LC24
/* 08F0 */ swc1   $f0, 0x2C($s0)
.L8F4:
/* 08F4 */ lw     $at, GOT_ro($gp)
/* 08F8 */ lwc1   $f10, 0x28($s0)
/* 08FC */ mtc1   $zero, $f6
/* 0900 */ lwc1   $f18, %lo(ro_E4)($at)
/* 0904 */ add.s  $f4, $f10, $f18
/* 0908 */ swc1   $f4, 0x28($s0)
/* 090C */ lwc1   $f16, 0x5C($sp)
/* 0910 */ c.lt.s $f6, $f16
/* 0914 */ nop
/* 0918 */ bc1f   .L938
/* 091C */ nop
/* 0920 */ lw     $at, GOT_ro($gp)
/* 0924 */ lwc1   $f8, 0x28($s0)
/* 0928 */ lwc1   $f18, %lo(ro_E8)($at)
/* 092C */ neg.s  $f10, $f8
/* 0930 */ mul.s  $f4, $f10, $f18
/* 0934 */ swc1   $f4, 0x28($s0)
.L938:
/* 0938 */ lw     $t9, GOT_objMove($gp)
/* 093C */ lw     $a1, 0x24($s0)
/* 0940 */ lw     $a2, 0x28($s0)
/* 0944 */ jalr   $t9
/* 0948 */ lw     $a3, 0x2C($s0)
/* 094C */ b      .LC24
/* 0950 */ lw     $gp, 0x20($sp)
.L954:
/* 0954 */ lw     $t9, GOT_bitTableGet($gp)
/* 0958 */ addiu  $a0, $zero, 0x42A
/* 095C */ jalr   $t9
/* 0960 */ nop
/* 0964 */ beqz   $v0, .L98C
/* 0968 */ lw     $gp, 0x20($sp)
/* 096C */ lw     $t9, GOT_text($gp)
/* 0970 */ or     $a0, $s0, $zero
/* 0974 */ lw     $a1, 0x60($sp)
/* 0978 */ addiu  $t9, $t9, %lo(DB_egg_reset)
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ b      .LC24
/* 0988 */ lw     $gp, 0x20($sp)
.L98C:
/* 098C */ lw     $t9, GOT_mathRnd($gp)
/* 0990 */ or     $a0, $zero, $zero
/* 0994 */ addiu  $a1, $zero, 0xA
/* 0998 */ jalr   $t9
/* 099C */ nop
/* 09A0 */ bnez   $v0, .L9E0
/* 09A4 */ lw     $gp, 0x20($sp)
/* 09A8 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 09AC */ addiu  $t6, $zero, -0x1
/* 09B0 */ sw     $t6, 0x10($sp)
/* 09B4 */ lw     $t2, 0x0($t2)
/* 09B8 */ sw     $zero, 0x14($sp)
/* 09BC */ or     $a0, $s0, $zero
/* 09C0 */ lw     $t7, 0x0($t2)
/* 09C4 */ addiu  $a1, $zero, 0x3BE
/* 09C8 */ or     $a2, $zero, $zero
/* 09CC */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 09D0 */ or     $a3, $zero, $zero
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lw     $gp, 0x20($sp)
.L9E0:
/* 09E0 */ b      .LC28
/* 09E4 */ lbu    $t4, 0xAF($s0)
.L9E8:
/* 09E8 */ lw     $t3, GOT_gDLL_curves($gp)
/* 09EC */ addiu  $t8, $zero, 0x2
/* 09F0 */ sw     $t8, 0x10($sp)
/* 09F4 */ lw     $t3, 0x0($t3)
/* 09F8 */ addiu  $a0, $t0, 0x4
/* 09FC */ or     $a1, $s0, $zero
/* 0A00 */ lw     $t4, 0x0($t3)
/* 0A04 */ lui    $a2, 0x4396
/* 0A08 */ addiu  $a3, $sp, 0x3C
/* 0A0C */ lw     $t9, 0x8C($t4)  # gDLL_curves[34]
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ beqz   $v0, .LA30
/* 0A1C */ lw     $gp, 0x20($sp)
/* 0A20 */ lw     $t6, 0x60($sp)
/* 0A24 */ addiu  $t5, $zero, 0x5
/* 0A28 */ b      .LA5C
/* 0A2C */ sb     $t5, 0x10C($t6)
.LA30:
/* 0A30 */ lbu    $t2, 0xAF($s0)
/* 0A34 */ lw     $v1, 0x60($sp)
/* 0A38 */ addiu  $t8, $zero, 0x9
/* 0A3C */ andi   $t7, $t2, 0xFFF7
/* 0A40 */ sb     $t7, 0xAF($s0)
/* 0A44 */ lbu    $v0, 0x10D($v1)
/* 0A48 */ sb     $t8, 0x10C($v1)
/* 0A4C */ andi   $t3, $v0, 0x4
/* 0A50 */ beqz   $t3, .LA5C
/* 0A54 */ andi   $t4, $v0, 0xFFFB
/* 0A58 */ sb     $t4, 0x10D($v1)
.LA5C:
/* 0A5C */ b      .LC28
/* 0A60 */ lbu    $t4, 0xAF($s0)
.LA64:
/* 0A64 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0A68 */ addiu  $a0, $t0, 0x4
/* 0A6C */ lui    $a1, 0x3F19
/* 0A70 */ ori    $a1, $a1, 0x999A
/* 0A74 */ jalr   $t9
/* 0A78 */ sw     $a0, 0x30($sp)
/* 0A7C */ lw     $gp, 0x20($sp)
/* 0A80 */ bnez   $v0, .LA98
/* 0A84 */ lw     $a0, 0x30($sp)
/* 0A88 */ lw     $v0, 0x60($sp)
/* 0A8C */ lw     $t9, 0x14($v0)
/* 0A90 */ beql   $t9, $zero, .LAD0
/* 0A94 */ lwc1   $f6, 0x6C($v0)
.LA98:
/* 0A98 */ lw     $t5, GOT_gDLL_curves($gp)
/* 0A9C */ lw     $t5, 0x0($t5)
/* 0AA0 */ lw     $t6, 0x0($t5)
/* 0AA4 */ lw     $t9, 0x90($t6)  # gDLL_curves[35]
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ beqz   $v0, .LAC4
/* 0AB4 */ lw     $gp, 0x20($sp)
/* 0AB8 */ lw     $t7, 0x60($sp)
/* 0ABC */ addiu  $t2, $zero, 0x5
/* 0AC0 */ sb     $t2, 0x10C($t7)
.LAC4:
/* 0AC4 */ b      .LC28
/* 0AC8 */ lbu    $t4, 0xAF($s0)
/* 0ACC */ lwc1   $f6, 0x6C($v0)
.LAD0:
/* 0AD0 */ lwc1   $f16, 0xC($s0)
/* 0AD4 */ lwc1   $f18, 0x10($s0)
/* 0AD8 */ sub.s  $f8, $f6, $f16
/* 0ADC */ lwc1   $f16, 0x14($s0)
/* 0AE0 */ swc1   $f8, 0x24($s0)
/* 0AE4 */ lwc1   $f10, 0x70($v0)
/* 0AE8 */ lwc1   $f2, 0x24($s0)
/* 0AEC */ sub.s  $f4, $f10, $f18
/* 0AF0 */ mul.s  $f10, $f2, $f2
/* 0AF4 */ swc1   $f4, 0x28($s0)
/* 0AF8 */ lwc1   $f6, 0x74($v0)
/* 0AFC */ lwc1   $f0, 0x28($s0)
/* 0B00 */ sub.s  $f8, $f6, $f16
/* 0B04 */ mul.s  $f18, $f0, $f0
/* 0B08 */ swc1   $f8, 0x2C($s0)
/* 0B0C */ lwc1   $f14, 0x2C($s0)
/* 0B10 */ lw     $t9, GOT_sqrtf($gp)
/* 0B14 */ mul.s  $f6, $f14, $f14
/* 0B18 */ add.s  $f4, $f10, $f18
/* 0B1C */ jalr   $t9
/* 0B20 */ add.s  $f12, $f6, $f4
/* 0B24 */ lw     $gp, 0x20($sp)
/* 0B28 */ lw     $at, GOT_ro($gp)
/* 0B2C */ lwc1   $f2, %lo(ro_EC)($at)
/* 0B30 */ lw     $at, GOT_D_8008C958($gp)
/* 0B34 */ lwc1   $f16, 0x0($at)
/* 0B38 */ mul.s  $f8, $f2, $f16
/* 0B3C */ c.lt.s $f8, $f0
/* 0B40 */ nop
/* 0B44 */ bc1fl  .LBD0
/* 0B48 */ lwc1   $f18, 0x24($s0)
/* 0B4C */ lw     $t9, GOT_vec3fNormalise($gp)
/* 0B50 */ addiu  $a0, $s0, 0x24
/* 0B54 */ jalr   $t9
/* 0B58 */ nop
/* 0B5C */ lw     $gp, 0x20($sp)
/* 0B60 */ lwc1   $f10, 0x24($s0)
/* 0B64 */ lwc1   $f16, 0x28($s0)
/* 0B68 */ lw     $v0, GOT_D_8008C958($gp)
/* 0B6C */ lw     $at, GOT_ro($gp)
/* 0B70 */ lw     $a0, GOT_ro($gp)
/* 0B74 */ lwc1   $f18, 0x0($v0)
/* 0B78 */ lwc1   $f2, %lo(ro_F0)($at)
/* 0B7C */ addiu  $a0, $a0, %lo(ro_C)
/* 0B80 */ mul.s  $f6, $f2, $f18
/* 0B84 */ nop
/* 0B88 */ mul.s  $f4, $f10, $f6
/* 0B8C */ lwc1   $f6, 0x2C($s0)
/* 0B90 */ swc1   $f4, 0x24($s0)
/* 0B94 */ lwc1   $f8, 0x0($v0)
/* 0B98 */ mul.s  $f18, $f2, $f8
/* 0B9C */ nop
/* 0BA0 */ mul.s  $f10, $f16, $f18
/* 0BA4 */ swc1   $f10, 0x28($s0)
/* 0BA8 */ lwc1   $f4, 0x0($v0)
/* 0BAC */ mul.s  $f8, $f2, $f4
/* 0BB0 */ nop
/* 0BB4 */ mul.s  $f16, $f6, $f8
/* 0BB8 */ swc1   $f16, 0x2C($s0)
/* 0BBC */ lw     $t9, GOT_func_80060B20($gp)
/* 0BC0 */ jalr   $t9
/* 0BC4 */ nop
/* 0BC8 */ lw     $gp, 0x20($sp)
/* 0BCC */ lwc1   $f18, 0x24($s0)
.LBD0:
/* 0BD0 */ lwc1   $f10, 0xC($s0)
/* 0BD4 */ lwc1   $f6, 0x28($s0)
/* 0BD8 */ lwc1   $f8, 0x10($s0)
/* 0BDC */ add.s  $f4, $f18, $f10
/* 0BE0 */ lwc1   $f10, 0x14($s0)
/* 0BE4 */ lwc1   $f18, 0x2C($s0)
/* 0BE8 */ add.s  $f16, $f6, $f8
/* 0BEC */ swc1   $f4, 0xC($s0)
/* 0BF0 */ add.s  $f4, $f18, $f10
/* 0BF4 */ swc1   $f16, 0x10($s0)
/* 0BF8 */ b      .LC24
/* 0BFC */ swc1   $f4, 0x14($s0)
.LC00:
/* 0C00 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C04 */ lh     $a0, 0x24($v1)
/* 0C08 */ jalr   $t9
/* 0C0C */ nop
/* 0C10 */ beqz   $v0, .LC24
/* 0C14 */ lw     $gp, 0x20($sp)
/* 0C18 */ lw     $t3, 0x60($sp)
/* 0C1C */ addiu  $t8, $zero, 0x5
/* 0C20 */ sb     $t8, 0x10C($t3)
.LC24:
/* 0C24 */ lbu    $t4, 0xAF($s0)
.LC28:
/* 0C28 */ andi   $t5, $t4, 0x1
/* 0C2C */ beql   $t5, $zero, .LD18
/* 0C30 */ lw     $ra, 0x24($sp)
/* 0C34 */ lw     $t9, GOT_bitTableGet($gp)
/* 0C38 */ addiu  $a0, $zero, 0x3C4
/* 0C3C */ jalr   $t9
/* 0C40 */ nop
/* 0C44 */ bnez   $v0, .LD14
/* 0C48 */ lw     $gp, 0x20($sp)
/* 0C4C */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0C50 */ lw     $a1, 0x68($sp)
/* 0C54 */ addiu  $a0, $s0, 0x18
/* 0C58 */ jalr   $t9
/* 0C5C */ addiu  $a1, $a1, 0x18
/* 0C60 */ lui    $at, 0x41C8
/* 0C64 */ mtc1   $at, $f6
/* 0C68 */ lw     $gp, 0x20($sp)
/* 0C6C */ lw     $v1, 0x60($sp)
/* 0C70 */ c.lt.s $f0, $f6
/* 0C74 */ nop
/* 0C78 */ bc1fl  .LD18
/* 0C7C */ lw     $ra, 0x24($sp)
/* 0C80 */ lbu    $t6, 0x10D($v1)
/* 0C84 */ lw     $t2, 0x68($sp)
/* 0C88 */ lui    $at, 0x4140
/* 0C8C */ andi   $t9, $t6, 0x1
/* 0C90 */ bnel   $t9, $zero, .LCB8
/* 0C94 */ lwc1   $f2, 0x10($s0)
/* 0C98 */ lw     $t9, GOT_text($gp)
/* 0C9C */ or     $a0, $s0, $zero
/* 0CA0 */ addiu  $t9, $t9, %lo(DB_egg_collect)
/* 0CA4 */ jalr   $t9
/* 0CA8 */ nop
/* 0CAC */ b      .LD14
/* 0CB0 */ lw     $gp, 0x20($sp)
/* 0CB4 */ lwc1   $f2, 0x10($s0)
.LCB8:
/* 0CB8 */ lwc1   $f12, 0x10($t2)
/* 0CBC */ mtc1   $at, $f8
/* 0CC0 */ c.le.s $f12, $f2
/* 0CC4 */ nop
/* 0CC8 */ bc1fl  .LCDC
/* 0CCC */ sub.s  $f0, $f2, $f12
/* 0CD0 */ b      .LCE0
/* 0CD4 */ sub.s  $f0, $f2, $f12
/* 0CD8 */ sub.s  $f0, $f2, $f12
.LCDC:
/* 0CDC */ neg.s  $f0, $f0
.LCE0:
/* 0CE0 */ c.lt.s $f0, $f8
/* 0CE4 */ nop
/* 0CE8 */ bc1fl  .LD18
/* 0CEC */ lw     $ra, 0x24($sp)
/* 0CF0 */ lbu    $t7, 0xAF($s0)
/* 0CF4 */ addiu  $t3, $zero, 0x6
/* 0CF8 */ ori    $t8, $t7, 0x8
/* 0CFC */ sb     $t8, 0xAF($s0)
/* 0D00 */ sb     $t3, 0x10C($v1)
/* 0D04 */ lw     $v0, 0x54($s0)
/* 0D08 */ lh     $t4, 0x58($v0)
/* 0D0C */ andi   $t5, $t4, 0xFFFE
/* 0D10 */ sh     $t5, 0x58($v0)
.LD14:
/* 0D14 */ lw     $ra, 0x24($sp)
.LD18:
/* 0D18 */ lw     $s0, 0x1C($sp)
/* 0D1C */ addiu  $sp, $sp, 0x70
/* 0D20 */ jr     $ra
/* 0D24 */ nop

# export 2
glabel DB_egg_update
/* 0D28 */ lui    $gp, 0x0
/* 0D2C */ ori    $gp, $gp, 0x0
/* 0D30 */ nop
/* 0D34 */ addiu  $sp, $sp, -0x48
/* 0D38 */ sw     $s0, 0x2C($sp)
/* 0D3C */ or     $s0, $a0, $zero
/* 0D40 */ sw     $ra, 0x34($sp)
/* 0D44 */ sw     $gp, 0x30($sp)
/* 0D48 */ lw     $t9, GOT_objGetHit($gp)
/* 0D4C */ or     $a0, $s0, $zero
/* 0D50 */ or     $a1, $zero, $zero
/* 0D54 */ or     $a2, $zero, $zero
/* 0D58 */ jalr   $t9
/* 0D5C */ or     $a3, $zero, $zero
/* 0D60 */ lw     $t6, 0xB8($s0)
/* 0D64 */ addiu  $at, $zero, 0x11
/* 0D68 */ lw     $gp, 0x30($sp)
/* 0D6C */ bne    $v0, $at, .LE24
/* 0D70 */ sw     $t6, 0x40($sp)
/* 0D74 */ lbu    $t8, 0x10C($t6)
/* 0D78 */ addiu  $at, $zero, 0x4
/* 0D7C */ beql   $t8, $at, .LE28
/* 0D80 */ lw     $t0, 0x40($sp)
/* 0D84 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0D88 */ jalr   $t9
/* 0D8C */ nop
/* 0D90 */ lw     $t9, 0x68($v0)
/* 0D94 */ lw     $gp, 0x30($sp)
/* 0D98 */ or     $a0, $v0, $zero
/* 0D9C */ lw     $t0, 0x0($t9)
/* 0DA0 */ lw     $t9, 0x13C($t0)
/* 0DA4 */ jalr   $t9
/* 0DA8 */ nop
/* 0DAC */ sw     $v0, 0x38($sp)
/* 0DB0 */ lw     $t1, 0x68($v0)
/* 0DB4 */ lw     $gp, 0x30($sp)
/* 0DB8 */ or     $a0, $v0, $zero
/* 0DBC */ lw     $t2, 0x0($t1)
/* 0DC0 */ addiu  $a1, $zero, 0x10
/* 0DC4 */ or     $a2, $zero, $zero
/* 0DC8 */ lw     $t9, 0x2C($t2)
/* 0DCC */ jalr   $t9
/* 0DD0 */ nop
/* 0DD4 */ addiu  $at, $zero, 0x2
/* 0DD8 */ lw     $gp, 0x30($sp)
/* 0DDC */ beq    $v0, $at, .LE24
/* 0DE0 */ lw     $a3, 0x38($sp)
/* 0DE4 */ lw     $v0, 0x54($s0)
/* 0DE8 */ or     $a0, $a3, $zero
/* 0DEC */ addiu  $a1, $zero, 0x2
/* 0DF0 */ lh     $t3, 0x58($v0)
/* 0DF4 */ or     $a2, $s0, $zero
/* 0DF8 */ andi   $t4, $t3, 0xFFFE
/* 0DFC */ sh     $t4, 0x58($v0)
/* 0E00 */ lw     $t5, 0x68($a3)
/* 0E04 */ lw     $t6, 0x0($t5)
/* 0E08 */ lw     $t9, 0x2C($t6)
/* 0E0C */ jalr   $t9
/* 0E10 */ nop
/* 0E14 */ lw     $t8, 0x40($sp)
/* 0E18 */ lw     $gp, 0x30($sp)
/* 0E1C */ addiu  $t7, $zero, 0x4
/* 0E20 */ sb     $t7, 0x10C($t8)
.LE24:
/* 0E24 */ lw     $t0, 0x40($sp)
.LE28:
/* 0E28 */ addiu  $at, $zero, 0x9
/* 0E2C */ addiu  $a0, $s0, 0x80
/* 0E30 */ lbu    $t1, 0x10C($t0)
/* 0E34 */ addiu  $a1, $s0, 0xC
/* 0E38 */ lui    $a2, 0x4100
/* 0E3C */ beq    $t1, $at, .LEA4
/* 0E40 */ addiu  $a3, $zero, 0x1
/* 0E44 */ lw     $t9, GOT_hitLinesMove($gp)
/* 0E48 */ addiu  $t2, $zero, 0x8
/* 0E4C */ addiu  $t3, $zero, -0x1
/* 0E50 */ addiu  $t4, $zero, 0xFF
/* 0E54 */ sw     $t4, 0x20($sp)
/* 0E58 */ sw     $t3, 0x1C($sp)
/* 0E5C */ sw     $t2, 0x18($sp)
/* 0E60 */ sw     $zero, 0x10($sp)
/* 0E64 */ sw     $s0, 0x14($sp)
/* 0E68 */ jalr   $t9
/* 0E6C */ sw     $zero, 0x24($sp)
/* 0E70 */ beqz   $v0, .LEA4
/* 0E74 */ lw     $gp, 0x30($sp)
/* 0E78 */ lw     $at, GOT_ro($gp)
/* 0E7C */ lwc1   $f0, 0x24($s0)
/* 0E80 */ lwc1   $f2, 0x2C($s0)
/* 0E84 */ lwc1   $f12, %lo(ro_F4)($at)
/* 0E88 */ mul.s  $f4, $f12, $f0
/* 0E8C */ nop
/* 0E90 */ mul.s  $f8, $f12, $f2
/* 0E94 */ sub.s  $f6, $f0, $f4
/* 0E98 */ sub.s  $f10, $f2, $f8
/* 0E9C */ swc1   $f6, 0x24($s0)
/* 0EA0 */ swc1   $f10, 0x2C($s0)
.LEA4:
/* 0EA4 */ lwc1   $f16, 0xC($s0)
/* 0EA8 */ lwc1   $f18, 0x10($s0)
/* 0EAC */ lwc1   $f4, 0x14($s0)
/* 0EB0 */ swc1   $f16, 0x80($s0)
/* 0EB4 */ swc1   $f18, 0x84($s0)
/* 0EB8 */ swc1   $f4, 0x88($s0)
/* 0EBC */ lw     $ra, 0x34($sp)
/* 0EC0 */ lw     $s0, 0x2C($sp)
/* 0EC4 */ addiu  $sp, $sp, 0x48
/* 0EC8 */ jr     $ra
/* 0ECC */ nop

# export 3
glabel DB_egg_print
/* 0ED0 */ lui    $gp, 0x0
/* 0ED4 */ ori    $gp, $gp, 0x0
/* 0ED8 */ nop
/* 0EDC */ addiu  $sp, $sp, -0x28
/* 0EE0 */ sw     $ra, 0x24($sp)
/* 0EE4 */ sw     $gp, 0x20($sp)
/* 0EE8 */ lb     $t6, 0x3F($sp)
/* 0EEC */ lw     $v1, 0xB8($a0)
/* 0EF0 */ beql   $t6, $zero, .LF38
/* 0EF4 */ lw     $ra, 0x24($sp)
/* 0EF8 */ lbu    $v0, 0x10C($v1)
/* 0EFC */ addiu  $at, $zero, 0xC
/* 0F00 */ beq    $v0, $at, .LF34
/* 0F04 */ addiu  $at, $zero, 0x4
/* 0F08 */ beq    $v0, $at, .LF34
/* 0F0C */ addiu  $at, $zero, 0xB
/* 0F10 */ beq    $v0, $at, .LF34
/* 0F14 */ lw     $t7, 0x38($sp)
/* 0F18 */ lw     $t9, GOT_objDrawModel($gp)
/* 0F1C */ lui    $at, 0x3F80
/* 0F20 */ mtc1   $at, $f18
/* 0F24 */ sw     $t7, 0x10($sp)
/* 0F28 */ jalr   $t9
/* 0F2C */ swc1   $f18, 0x14($sp)
/* 0F30 */ lw     $gp, 0x20($sp)
.LF34:
/* 0F34 */ lw     $ra, 0x24($sp)
.LF38:
/* 0F38 */ addiu  $sp, $sp, 0x28
/* 0F3C */ jr     $ra
/* 0F40 */ nop

# export 4
glabel DB_egg_free
/* 0F44 */ lui    $gp, 0x0
/* 0F48 */ ori    $gp, $gp, 0x0
/* 0F4C */ nop
/* 0F50 */ addiu  $sp, $sp, -0x20
/* 0F54 */ sw     $ra, 0x1C($sp)
/* 0F58 */ sw     $gp, 0x18($sp)
/* 0F5C */ sw     $a1, 0x24($sp)
/* 0F60 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0F64 */ addiu  $a1, $zero, 0x26
/* 0F68 */ jalr   $t9
/* 0F6C */ nop
/* 0F70 */ lw     $gp, 0x18($sp)
/* 0F74 */ lw     $ra, 0x1C($sp)
/* 0F78 */ addiu  $sp, $sp, 0x20
/* 0F7C */ jr     $ra
/* 0F80 */ nop

# export 5
glabel DB_egg_getModelFlags
/* 0F84 */ sw     $a0, 0x0($sp)
/* 0F88 */ or     $v0, $zero, $zero
/* 0F8C */ jr     $ra
/* 0F90 */ nop

# export 6
glabel DB_egg_getStateSize
/* 0F94 */ sw     $a0, 0x0($sp)
/* 0F98 */ sw     $a1, 0x4($sp)
/* 0F9C */ addiu  $v0, $zero, 0x110
/* 0FA0 */ jr     $ra
/* 0FA4 */ nop

# adds the push of all objects of group 0x16 near the egg to its speed, limited to 1.85
glabel DB_egg_addCurrents
/* 0FA8 */ lui    $gp, 0x0
/* 0FAC */ ori    $gp, $gp, 0x0
/* 0FB0 */ nop
/* 0FB4 */ addiu  $sp, $sp, -0x98
/* 0FB8 */ sw     $s4, 0x54($sp)
/* 0FBC */ sw     $s3, 0x50($sp)
/* 0FC0 */ mtc1   $zero, $f0
/* 0FC4 */ or     $s3, $a0, $zero
/* 0FC8 */ or     $s4, $a1, $zero
/* 0FCC */ sw     $ra, 0x5C($sp)
/* 0FD0 */ sw     $gp, 0x58($sp)
/* 0FD4 */ sw     $s2, 0x4C($sp)
/* 0FD8 */ sw     $s1, 0x48($sp)
/* 0FDC */ sw     $s0, 0x44($sp)
/* 0FE0 */ sdc1   $f30, 0x38($sp)
/* 0FE4 */ sdc1   $f28, 0x30($sp)
/* 0FE8 */ sdc1   $f26, 0x28($sp)
/* 0FEC */ sdc1   $f24, 0x20($sp)
/* 0FF0 */ sdc1   $f22, 0x18($sp)
/* 0FF4 */ sdc1   $f20, 0x10($sp)
/* 0FF8 */ lw     $t9, GOT_objGetGroup($gp)
/* 0FFC */ mov.s  $f22, $f0
/* 1000 */ mov.s  $f24, $f0
/* 1004 */ addiu  $a0, $zero, 0x16
/* 1008 */ jalr   $t9
/* 100C */ addiu  $a1, $sp, 0x8C
/* 1010 */ lw     $t6, 0x8C($sp)
/* 1014 */ lw     $gp, 0x58($sp)
/* 1018 */ or     $s2, $zero, $zero
/* 101C */ blez   $t6, .L1148
/* 1020 */ lui    $at, 0x3FC0
/* 1024 */ mtc1   $at, $f30
/* 1028 */ lui    $at, 0xC0E0
/* 102C */ mtc1   $at, $f28
/* 1030 */ lui    $at, 0x40E0
/* 1034 */ mtc1   $at, $f26
/* 1038 */ or     $s1, $v0, $zero
/* 103C */ lw     $s0, 0x0($s1)
.L1040:
/* 1040 */ lwc1   $f6, 0x10($s3)
/* 1044 */ lwc1   $f4, 0x10($s0)
/* 1048 */ sub.s  $f0, $f4, $f6
/* 104C */ c.le.s $f0, $f26
/* 1050 */ nop
/* 1054 */ bc1fl  .L1134
/* 1058 */ lw     $t9, 0x8C($sp)
/* 105C */ c.le.s $f28, $f0
/* 1060 */ nop
/* 1064 */ bc1fl  .L1134
/* 1068 */ lw     $t9, 0x8C($sp)
/* 106C */ lwc1   $f8, 0xC($s0)
/* 1070 */ lwc1   $f10, 0xC($s3)
/* 1074 */ lwc1   $f4, 0x14($s0)
/* 1078 */ lwc1   $f6, 0x14($s3)
/* 107C */ sub.s  $f20, $f8, $f10
/* 1080 */ lw     $t9, GOT_sqrtf($gp)
/* 1084 */ sub.s  $f0, $f4, $f6
/* 1088 */ mul.s  $f8, $f20, $f20
/* 108C */ nop
/* 1090 */ mul.s  $f10, $f0, $f0
/* 1094 */ jalr   $t9
/* 1098 */ add.s  $f12, $f8, $f10
/* 109C */ lw     $t7, 0x4C($s0)
/* 10A0 */ lw     $gp, 0x58($sp)
/* 10A4 */ mov.s  $f20, $f0
/* 10A8 */ lbu    $t8, 0x19($t7)
/* 10AC */ lui    $at, 0x4F80
/* 10B0 */ mtc1   $t8, $f4
/* 10B4 */ bgez   $t8, .L10C8
/* 10B8 */ cvt.s.w $f6, $f4
/* 10BC */ mtc1   $at, $f8
/* 10C0 */ nop
/* 10C4 */ add.s  $f6, $f6, $f8
.L10C8:
/* 10C8 */ mul.s  $f2, $f6, $f30
/* 10CC */ c.lt.s $f0, $f2
/* 10D0 */ nop
/* 10D4 */ bc1fl  .L1134
/* 10D8 */ lw     $t9, 0x8C($sp)
/* 10DC */ sub.s  $f10, $f2, $f20
/* 10E0 */ lui    $at, 0x4120
/* 10E4 */ mtc1   $at, $f8
/* 10E8 */ lwc1   $f4, 0x8($s0)
/* 10EC */ div.s  $f20, $f10, $f2
/* 10F0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 10F4 */ lh     $a0, 0x0($s0)
/* 10F8 */ mul.s  $f6, $f4, $f8
/* 10FC */ nop
/* 1100 */ mul.s  $f20, $f20, $f6
/* 1104 */ jalr   $t9
/* 1108 */ nop
/* 110C */ mul.s  $f10, $f0, $f20
/* 1110 */ lw     $gp, 0x58($sp)
/* 1114 */ lh     $a0, 0x0($s0)
/* 1118 */ lw     $t9, GOT_sinCosF_B($gp)
/* 111C */ jalr   $t9
/* 1120 */ add.s  $f22, $f22, $f10
/* 1124 */ mul.s  $f4, $f0, $f20
/* 1128 */ lw     $gp, 0x58($sp)
/* 112C */ add.s  $f24, $f24, $f4
/* 1130 */ lw     $t9, 0x8C($sp)
.L1134:
/* 1134 */ addiu  $s2, $s2, 0x1
/* 1138 */ addiu  $s1, $s1, 0x4
/* 113C */ slt    $at, $s2, $t9
/* 1140 */ bnel   $at, $zero, .L1040
/* 1144 */ lw     $s0, 0x0($s1)
.L1148:
/* 1148 */ lw     $t0, 0x8C($sp)
/* 114C */ beql   $t0, $zero, .L120C
/* 1150 */ lw     $ra, 0x5C($sp)
/* 1154 */ mtc1   $t0, $f8
/* 1158 */ lw     $at, GOT_ro($gp)
/* 115C */ lwc1   $f6, 0x0($s4)
/* 1160 */ cvt.s.w $f0, $f8
/* 1164 */ lwc1   $f16, %lo(ro_F8)($at)
/* 1168 */ lw     $at, GOT_ro($gp)
/* 116C */ lwc1   $f8, 0x8($s4)
/* 1170 */ lwc1   $f18, %lo(ro_FC)($at)
/* 1174 */ div.s  $f22, $f22, $f0
/* 1178 */ div.s  $f24, $f24, $f0
/* 117C */ mul.s  $f10, $f22, $f16
/* 1180 */ sub.s  $f4, $f6, $f10
/* 1184 */ mul.s  $f6, $f24, $f16
/* 1188 */ swc1   $f4, 0x0($s4)
/* 118C */ lwc1   $f4, 0x0($s4)
/* 1190 */ sub.s  $f10, $f8, $f6
/* 1194 */ mul.s  $f8, $f4, $f18
/* 1198 */ swc1   $f10, 0x8($s4)
/* 119C */ lwc1   $f6, 0x8($s4)
/* 11A0 */ mul.s  $f10, $f6, $f18
/* 11A4 */ swc1   $f8, 0x0($s4)
/* 11A8 */ lwc1   $f2, 0x0($s4)
/* 11AC */ swc1   $f10, 0x8($s4)
/* 11B0 */ lwc1   $f14, 0x8($s4)
/* 11B4 */ lw     $t9, GOT_sqrtf($gp)
/* 11B8 */ mul.s  $f4, $f14, $f14
/* 11BC */ nop
/* 11C0 */ mul.s  $f8, $f2, $f2
/* 11C4 */ jalr   $t9
/* 11C8 */ add.s  $f12, $f4, $f8
/* 11CC */ lw     $gp, 0x58($sp)
/* 11D0 */ lw     $at, GOT_ro($gp)
/* 11D4 */ lwc1   $f12, %lo(ro_100)($at)
/* 11D8 */ c.lt.s $f12, $f0
/* 11DC */ nop
/* 11E0 */ bc1fl  .L120C
/* 11E4 */ lw     $ra, 0x5C($sp)
/* 11E8 */ div.s  $f2, $f12, $f0
/* 11EC */ lwc1   $f6, 0x0($s4)
/* 11F0 */ lwc1   $f4, 0x8($s4)
/* 11F4 */ mul.s  $f10, $f6, $f2
/* 11F8 */ nop
/* 11FC */ mul.s  $f8, $f4, $f2
/* 1200 */ swc1   $f10, 0x0($s4)
/* 1204 */ swc1   $f8, 0x8($s4)
/* 1208 */ lw     $ra, 0x5C($sp)
.L120C:
/* 120C */ ldc1   $f20, 0x10($sp)
/* 1210 */ ldc1   $f22, 0x18($sp)
/* 1214 */ ldc1   $f24, 0x20($sp)
/* 1218 */ ldc1   $f26, 0x28($sp)
/* 121C */ ldc1   $f28, 0x30($sp)
/* 1220 */ ldc1   $f30, 0x38($sp)
/* 1224 */ lw     $s0, 0x44($sp)
/* 1228 */ lw     $s1, 0x48($sp)
/* 122C */ lw     $s2, 0x4C($sp)
/* 1230 */ lw     $s3, 0x50($sp)
/* 1234 */ lw     $s4, 0x54($sp)
/* 1238 */ jr     $ra
/* 123C */ addiu  $sp, $sp, 0x98

# distance to the nearest surface at an offset, water (0xE) or ground preferred by a flag
glabel DB_egg_getHeightOffset
/* 1240 */ lui    $gp, 0x0
/* 1244 */ ori    $gp, $gp, 0x0
/* 1248 */ nop
/* 124C */ addiu  $sp, $sp, -0x78
/* 1250 */ mtc1   $a2, $f12
/* 1254 */ mtc1   $a3, $f14
/* 1258 */ sw     $ra, 0x3C($sp)
/* 125C */ sw     $gp, 0x38($sp)
/* 1260 */ sdc1   $f22, 0x30($sp)
/* 1264 */ sdc1   $f20, 0x28($sp)
/* 1268 */ sw     $a1, 0x7C($sp)
/* 126C */ mtc1   $zero, $f4
/* 1270 */ lw     $t6, 0x7C($sp)
/* 1274 */ addiu  $t7, $sp, 0x60
/* 1278 */ swc1   $f4, 0x0($t6)
/* 127C */ lwc1   $f10, 0x14($a0)
/* 1280 */ lwc1   $f6, 0xC($a0)
/* 1284 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 1288 */ add.s  $f4, $f10, $f14
/* 128C */ lw     $a2, 0x10($a0)
/* 1290 */ sw     $a0, 0x78($sp)
/* 1294 */ add.s  $f8, $f6, $f12
/* 1298 */ mfc1   $a3, $f4
/* 129C */ sw     $zero, 0x18($sp)
/* 12A0 */ sw     $zero, 0x14($sp)
/* 12A4 */ mfc1   $a1, $f8
/* 12A8 */ jalr   $t9
/* 12AC */ sw     $t7, 0x10($sp)
/* 12B0 */ lw     $gp, 0x38($sp)
/* 12B4 */ lw     $a1, 0x78($sp)
/* 12B8 */ lw     $t1, 0x7C($sp)
/* 12BC */ beqz   $v0, .L1658
/* 12C0 */ or     $t0, $v0, $zero
/* 12C4 */ lw     $at, GOT_ro($gp)
/* 12C8 */ or     $a0, $zero, $zero
/* 12CC */ andi   $v1, $v0, 0x1
/* 12D0 */ lwc1   $f20, %lo(ro_104)($at)
/* 12D4 */ lw     $t7, 0x88($sp)
/* 12D8 */ mov.s  $f16, $f20
/* 12DC */ blez   $v0, .L1560
/* 12E0 */ mov.s  $f18, $f20
/* 12E4 */ beqz   $v1, .L13C8
/* 12E8 */ lw     $t8, 0x60($sp)
/* 12EC */ lw     $v1, 0x0($t8)
/* 12F0 */ addiu  $a2, $zero, 0xE
/* 12F4 */ addiu  $a0, $zero, 0x1
/* 12F8 */ lb     $t9, 0x14($v1)
/* 12FC */ bnel   $a2, $t9, .L1368
/* 1300 */ lwc1   $f10, 0x0($v1)
/* 1304 */ lwc1   $f6, 0x0($v1)
/* 1308 */ lwc1   $f8, 0x10($a1)
/* 130C */ mtc1   $zero, $f14
/* 1310 */ sub.s  $f2, $f6, $f8
/* 1314 */ c.le.s $f14, $f2
/* 1318 */ nop
/* 131C */ bc1fl  .L1330
/* 1320 */ neg.s  $f12, $f2
/* 1324 */ b      .L1330
/* 1328 */ mov.s  $f12, $f2
/* 132C */ neg.s  $f12, $f2
.L1330:
/* 1330 */ c.le.s $f14, $f20
/* 1334 */ nop
/* 1338 */ bc1fl  .L134C
/* 133C */ neg.s  $f0, $f20
/* 1340 */ b      .L134C
/* 1344 */ mov.s  $f0, $f20
/* 1348 */ neg.s  $f0, $f20
.L134C:
/* 134C */ c.lt.s $f12, $f0
/* 1350 */ nop
/* 1354 */ bc1f   .L13C0
/* 1358 */ nop
/* 135C */ b      .L13C0
/* 1360 */ mov.s  $f18, $f2
/* 1364 */ lwc1   $f10, 0x0($v1)
.L1368:
/* 1368 */ lwc1   $f4, 0x10($a1)
/* 136C */ mtc1   $zero, $f14
/* 1370 */ sub.s  $f2, $f10, $f4
/* 1374 */ c.le.s $f14, $f2
/* 1378 */ nop
/* 137C */ bc1fl  .L1390
/* 1380 */ neg.s  $f12, $f2
/* 1384 */ b      .L1390
/* 1388 */ mov.s  $f12, $f2
/* 138C */ neg.s  $f12, $f2
.L1390:
/* 1390 */ c.le.s $f14, $f20
/* 1394 */ nop
/* 1398 */ bc1fl  .L13AC
/* 139C */ neg.s  $f0, $f20
/* 13A0 */ b      .L13AC
/* 13A4 */ mov.s  $f0, $f20
/* 13A8 */ neg.s  $f0, $f20
.L13AC:
/* 13AC */ c.lt.s $f12, $f0
/* 13B0 */ nop
/* 13B4 */ bc1f   .L13C0
/* 13B8 */ nop
/* 13BC */ mov.s  $f16, $f2
.L13C0:
/* 13C0 */ beql   $a0, $v0, .L1564
/* 13C4 */ mtc1   $zero, $f14
.L13C8:
/* 13C8 */ lw     $t2, 0x60($sp)
/* 13CC */ sll    $t3, $a0, 2
/* 13D0 */ sll    $t4, $t0, 2
/* 13D4 */ mtc1   $zero, $f14
/* 13D8 */ addiu  $a2, $zero, 0xE
/* 13DC */ lwc1   $f22, 0x10($a1)
/* 13E0 */ addu   $a3, $t4, $t2
/* 13E4 */ addu   $v1, $t2, $t3
/* 13E8 */ lw     $v0, 0x0($v1)
.L13EC:
/* 13EC */ lb     $t5, 0x14($v0)
/* 13F0 */ bnel   $a2, $t5, .L1454
/* 13F4 */ lwc1   $f8, 0x0($v0)
/* 13F8 */ lwc1   $f6, 0x0($v0)
/* 13FC */ sub.s  $f2, $f6, $f22
/* 1400 */ c.le.s $f14, $f2
/* 1404 */ nop
/* 1408 */ bc1fl  .L141C
/* 140C */ neg.s  $f12, $f2
/* 1410 */ b      .L141C
/* 1414 */ mov.s  $f12, $f2
/* 1418 */ neg.s  $f12, $f2
.L141C:
/* 141C */ c.le.s $f14, $f18
/* 1420 */ nop
/* 1424 */ bc1fl  .L1438
/* 1428 */ neg.s  $f0, $f18
/* 142C */ b      .L1438
/* 1430 */ mov.s  $f0, $f18
/* 1434 */ neg.s  $f0, $f18
.L1438:
/* 1438 */ c.lt.s $f12, $f0
/* 143C */ nop
/* 1440 */ bc1fl  .L14A8
/* 1444 */ lw     $v0, 0x4($v1)
/* 1448 */ b      .L14A4
/* 144C */ mov.s  $f18, $f2
/* 1450 */ lwc1   $f8, 0x0($v0)
.L1454:
/* 1454 */ sub.s  $f2, $f8, $f22
/* 1458 */ c.le.s $f14, $f2
/* 145C */ nop
/* 1460 */ bc1fl  .L1474
/* 1464 */ neg.s  $f12, $f2
/* 1468 */ b      .L1474
/* 146C */ mov.s  $f12, $f2
/* 1470 */ neg.s  $f12, $f2
.L1474:
/* 1474 */ c.le.s $f14, $f16
/* 1478 */ nop
/* 147C */ bc1fl  .L1490
/* 1480 */ neg.s  $f0, $f16
/* 1484 */ b      .L1490
/* 1488 */ mov.s  $f0, $f16
/* 148C */ neg.s  $f0, $f16
.L1490:
/* 1490 */ c.lt.s $f12, $f0
/* 1494 */ nop
/* 1498 */ bc1fl  .L14A8
/* 149C */ lw     $v0, 0x4($v1)
/* 14A0 */ mov.s  $f16, $f2
.L14A4:
/* 14A4 */ lw     $v0, 0x4($v1)
.L14A8:
/* 14A8 */ addiu  $v1, $v1, 0x8
/* 14AC */ lb     $t6, 0x14($v0)
/* 14B0 */ lwc1   $f10, 0x0($v0)
/* 14B4 */ bne    $a2, $t6, .L150C
/* 14B8 */ sub.s  $f2, $f10, $f22
/* 14BC */ c.le.s $f14, $f2
/* 14C0 */ nop
/* 14C4 */ bc1fl  .L14D8
/* 14C8 */ neg.s  $f12, $f2
/* 14CC */ b      .L14D8
/* 14D0 */ mov.s  $f12, $f2
/* 14D4 */ neg.s  $f12, $f2
.L14D8:
/* 14D8 */ c.le.s $f14, $f18
/* 14DC */ nop
/* 14E0 */ bc1fl  .L14F4
/* 14E4 */ neg.s  $f0, $f18
/* 14E8 */ b      .L14F4
/* 14EC */ mov.s  $f0, $f18
/* 14F0 */ neg.s  $f0, $f18
.L14F4:
/* 14F4 */ c.lt.s $f12, $f0
/* 14F8 */ nop
/* 14FC */ bc1f   .L1558
/* 1500 */ nop
/* 1504 */ b      .L1558
/* 1508 */ mov.s  $f18, $f2
.L150C:
/* 150C */ c.le.s $f14, $f2
/* 1510 */ nop
/* 1514 */ bc1fl  .L1528
/* 1518 */ neg.s  $f12, $f2
/* 151C */ b      .L1528
/* 1520 */ mov.s  $f12, $f2
/* 1524 */ neg.s  $f12, $f2
.L1528:
/* 1528 */ c.le.s $f14, $f16
/* 152C */ nop
/* 1530 */ bc1fl  .L1544
/* 1534 */ neg.s  $f0, $f16
/* 1538 */ b      .L1544
/* 153C */ mov.s  $f0, $f16
/* 1540 */ neg.s  $f0, $f16
.L1544:
/* 1544 */ c.lt.s $f12, $f0
/* 1548 */ nop
/* 154C */ bc1f   .L1558
/* 1550 */ nop
/* 1554 */ mov.s  $f16, $f2
.L1558:
/* 1558 */ bnel   $v1, $a3, .L13EC
/* 155C */ lw     $v0, 0x0($v1)
.L1560:
/* 1560 */ mtc1   $zero, $f14
.L1564:
/* 1564 */ bnel   $t7, $zero, .L15B0
/* 1568 */ c.eq.s $f18, $f20
/* 156C */ c.eq.s $f16, $f20
/* 1570 */ or     $v0, $zero, $zero
/* 1574 */ bc1tl  .L1588
/* 1578 */ c.eq.s $f18, $f20
/* 157C */ b      .L165C
/* 1580 */ swc1   $f16, 0x0($t1)
/* 1584 */ c.eq.s $f18, $f20
.L1588:
/* 1588 */ addiu  $v0, $zero, 0x1
/* 158C */ lui    $at, 0x447A
/* 1590 */ bc1tl  .L15A4
/* 1594 */ mtc1   $at, $f4
/* 1598 */ b      .L165C
/* 159C */ swc1   $f18, 0x0($t1)
/* 15A0 */ mtc1   $at, $f4
.L15A4:
/* 15A4 */ b      .L1658
/* 15A8 */ swc1   $f4, 0x0($t1)
/* 15AC */ c.eq.s $f18, $f20
.L15B0:
/* 15B0 */ nop
/* 15B4 */ bc1tl  .L1634
/* 15B8 */ c.eq.s $f16, $f20
/* 15BC */ c.le.s $f14, $f18
/* 15C0 */ or     $v0, $zero, $zero
/* 15C4 */ bc1fl  .L15D8
/* 15C8 */ neg.s  $f12, $f18
/* 15CC */ b      .L15D8
/* 15D0 */ mov.s  $f12, $f18
/* 15D4 */ neg.s  $f12, $f18
.L15D8:
/* 15D8 */ c.le.s $f14, $f16
/* 15DC */ nop
/* 15E0 */ bc1fl  .L15F4
/* 15E4 */ neg.s  $f0, $f16
/* 15E8 */ b      .L15F4
/* 15EC */ mov.s  $f0, $f16
/* 15F0 */ neg.s  $f0, $f16
.L15F4:
/* 15F4 */ c.le.s $f12, $f0
/* 15F8 */ nop
/* 15FC */ bc1t   .L161C
/* 1600 */ nop
/* 1604 */ mtc1   $zero, $f6
/* 1608 */ nop
/* 160C */ c.lt.s $f6, $f18
/* 1610 */ nop
/* 1614 */ bc1fl  .L1628
/* 1618 */ swc1   $f16, 0x0($t1)
.L161C:
/* 161C */ b      .L165C
/* 1620 */ swc1   $f18, 0x0($t1)
/* 1624 */ swc1   $f16, 0x0($t1)
.L1628:
/* 1628 */ b      .L165C
/* 162C */ addiu  $v0, $zero, 0x1
/* 1630 */ c.eq.s $f16, $f20
.L1634:
/* 1634 */ addiu  $v0, $zero, 0x1
/* 1638 */ lui    $at, 0x447A
/* 163C */ bc1tl  .L1650
/* 1640 */ mtc1   $at, $f8
/* 1644 */ b      .L165C
/* 1648 */ swc1   $f16, 0x0($t1)
/* 164C */ mtc1   $at, $f8
.L1650:
/* 1650 */ nop
/* 1654 */ swc1   $f8, 0x0($t1)
.L1658:
/* 1658 */ or     $v0, $zero, $zero
.L165C:
/* 165C */ lw     $ra, 0x3C($sp)
/* 1660 */ ldc1   $f20, 0x28($sp)
/* 1664 */ ldc1   $f22, 0x30($sp)
/* 1668 */ jr     $ra
/* 166C */ addiu  $sp, $sp, 0x78

# state 3: sets bit 0x3C4 and its own, sends message 0x7000A to the player
glabel DB_egg_collect
/* 1670 */ lui    $gp, 0x0
/* 1674 */ ori    $gp, $gp, 0x0
/* 1678 */ nop
/* 167C */ addiu  $sp, $sp, -0x30
/* 1680 */ sw     $s0, 0x14($sp)
/* 1684 */ or     $s0, $a0, $zero
/* 1688 */ sw     $ra, 0x1C($sp)
/* 168C */ sw     $gp, 0x18($sp)
/* 1690 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1694 */ jalr   $t9
/* 1698 */ nop
/* 169C */ sw     $v0, 0x2C($sp)
/* 16A0 */ lw     $gp, 0x18($sp)
/* 16A4 */ lw     $t6, 0xB8($s0)
/* 16A8 */ or     $a0, $s0, $zero
/* 16AC */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 16B0 */ sw     $t6, 0x28($sp)
/* 16B4 */ lw     $t7, 0x4C($s0)
/* 16B8 */ addiu  $a1, $zero, 0x26
/* 16BC */ jalr   $t9
/* 16C0 */ sw     $t7, 0x24($sp)
/* 16C4 */ lw     $t9, 0x28($sp)
/* 16C8 */ lw     $gp, 0x18($sp)
/* 16CC */ addiu  $t8, $zero, 0x3
/* 16D0 */ sb     $t8, 0x10C($t9)
/* 16D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 16D8 */ addiu  $a0, $zero, 0x3C4
/* 16DC */ addiu  $a1, $zero, 0x1
/* 16E0 */ jalr   $t9
/* 16E4 */ nop
/* 16E8 */ lbu    $t0, 0xAF($s0)
/* 16EC */ lw     $gp, 0x18($sp)
/* 16F0 */ addiu  $a1, $zero, 0x1
/* 16F4 */ ori    $t1, $t0, 0x8
/* 16F8 */ sb     $t1, 0xAF($s0)
/* 16FC */ lw     $t9, GOT_bitTableSet($gp)
/* 1700 */ lw     $t2, 0x24($sp)
/* 1704 */ jalr   $t9
/* 1708 */ lh     $a0, 0x1C($t2)
/* 170C */ lw     $gp, 0x18($sp)
/* 1710 */ lui    $a1, 0x7
/* 1714 */ ori    $a1, $a1, 0xA
/* 1718 */ lw     $t9, GOT_objSendMessage($gp)
/* 171C */ lw     $a0, 0x2C($sp)
/* 1720 */ or     $a2, $s0, $zero
/* 1724 */ jalr   $t9
/* 1728 */ lui    $a3, 0x1
/* 172C */ lw     $gp, 0x18($sp)
/* 1730 */ lw     $ra, 0x1C($sp)
/* 1734 */ lw     $s0, 0x14($sp)
/* 1738 */ addiu  $sp, $sp, 0x30
/* 173C */ jr     $ra
/* 1740 */ nop

# puts the egg back to its placement and picks the state from its bits
glabel DB_egg_reset
/* 1744 */ lui    $gp, 0x0
/* 1748 */ ori    $gp, $gp, 0x0
/* 174C */ nop
/* 1750 */ addiu  $sp, $sp, -0x40
/* 1754 */ sw     $s1, 0x24($sp)
/* 1758 */ sw     $s0, 0x20($sp)
/* 175C */ or     $s0, $a0, $zero
/* 1760 */ or     $s1, $a1, $zero
/* 1764 */ sw     $ra, 0x2C($sp)
/* 1768 */ sw     $gp, 0x28($sp)
/* 176C */ lw     $v1, 0x4C($s0)
/* 1770 */ lui    $at, 0x4F80
/* 1774 */ lwc1   $f4, 0x8($v1)
/* 1778 */ swc1   $f4, 0xC($s0)
/* 177C */ lwc1   $f6, 0xC($v1)
/* 1780 */ swc1   $f6, 0x10($s0)
/* 1784 */ lwc1   $f8, 0x10($v1)
/* 1788 */ swc1   $f8, 0x14($s0)
/* 178C */ sb     $zero, 0x10D($s1)
/* 1790 */ lbu    $t6, 0x1B($v1)
/* 1794 */ sll    $t7, $t6, 8
/* 1798 */ sh     $t7, 0x0($s0)
/* 179C */ lbu    $t8, 0x22($v1)
/* 17A0 */ sll    $t9, $t8, 8
/* 17A4 */ sh     $t9, 0x2($s0)
/* 17A8 */ lbu    $t0, 0x23($v1)
/* 17AC */ sll    $t1, $t0, 8
/* 17B0 */ sh     $t1, 0x4($s0)
/* 17B4 */ lbu    $t2, 0x1A($v1)
/* 17B8 */ mtc1   $t2, $f10
/* 17BC */ bgez   $t2, .L17D0
/* 17C0 */ cvt.s.w $f16, $f10
/* 17C4 */ mtc1   $at, $f18
/* 17C8 */ nop
/* 17CC */ add.s  $f16, $f16, $f18
.L17D0:
/* 17D0 */ lui    $at, 0x3C80
/* 17D4 */ mtc1   $at, $f4
/* 17D8 */ lw     $t3, 0x50($s0)
/* 17DC */ mul.s  $f6, $f16, $f4
/* 17E0 */ swc1   $f6, 0x8($s0)
/* 17E4 */ lwc1   $f8, 0x8($s0)
/* 17E8 */ lwc1   $f10, 0x4($t3)
/* 17EC */ mul.s  $f18, $f8, $f10
/* 17F0 */ swc1   $f18, 0x8($s0)
/* 17F4 */ lw     $t9, GOT_bitTableGet($gp)
/* 17F8 */ lh     $a0, 0x1C($v1)
/* 17FC */ sw     $v1, 0x38($sp)
/* 1800 */ jalr   $t9
/* 1804 */ nop
/* 1808 */ lw     $gp, 0x28($sp)
/* 180C */ beqz   $v0, .L1820
/* 1810 */ lw     $v1, 0x38($sp)
/* 1814 */ addiu  $t4, $zero, 0x3
/* 1818 */ b      .L1828
/* 181C */ sb     $t4, 0x10C($s1)
.L1820:
/* 1820 */ addiu  $t5, $zero, 0x1
/* 1824 */ sb     $t5, 0x10C($s1)
.L1828:
/* 1828 */ lbu    $t6, 0x10C($s1)
/* 182C */ addiu  $at, $zero, 0x1
/* 1830 */ or     $a0, $s0, $zero
/* 1834 */ bne    $t6, $at, .L1874
/* 1838 */ addiu  $a1, $sp, 0x3C
/* 183C */ mtc1   $zero, $f0
/* 1840 */ lw     $t9, GOT_text($gp)
/* 1844 */ addiu  $t7, $zero, 0x1
/* 1848 */ mfc1   $a2, $f0
/* 184C */ addiu  $t9, $t9, %lo(DB_egg_getHeightOffset)
/* 1850 */ mfc1   $a3, $f0
/* 1854 */ sw     $t7, 0x10($sp)
/* 1858 */ jalr   $t9
/* 185C */ sw     $v1, 0x38($sp)
/* 1860 */ lw     $gp, 0x28($sp)
/* 1864 */ bnez   $v0, .L1874
/* 1868 */ lw     $v1, 0x38($sp)
/* 186C */ addiu  $t8, $zero, 0x2
/* 1870 */ sb     $t8, 0x10C($s1)
.L1874:
/* 1874 */ lbu    $t9, 0x26($v1)
/* 1878 */ beqz   $t9, .L18E0
/* 187C */ nop
/* 1880 */ lbu    $t0, 0x10D($s1)
/* 1884 */ addiu  $at, $zero, 0x2
/* 1888 */ addiu  $t4, $zero, 0xA
/* 188C */ ori    $t1, $t0, 0x1
/* 1890 */ sb     $t1, 0x10D($s1)
/* 1894 */ lbu    $v0, 0x26($v1)
/* 1898 */ ori    $t3, $t1, 0x2
/* 189C */ bnel   $v0, $at, .L18B0
/* 18A0 */ addiu  $at, $zero, 0x3
/* 18A4 */ sb     $t3, 0x10D($s1)
/* 18A8 */ lbu    $v0, 0x26($v1)
/* 18AC */ addiu  $at, $zero, 0x3
.L18B0:
/* 18B0 */ bnel   $v0, $at, .L18C4
/* 18B4 */ addiu  $at, $zero, 0x4
/* 18B8 */ sb     $t4, 0x10C($s1)
/* 18BC */ lbu    $v0, 0x26($v1)
/* 18C0 */ addiu  $at, $zero, 0x4
.L18C4:
/* 18C4 */ bne    $v0, $at, .L18E0
/* 18C8 */ nop
/* 18CC */ lbu    $t5, 0x10D($s1)
/* 18D0 */ ori    $t7, $t5, 0x4
/* 18D4 */ sb     $t7, 0x10D($s1)
/* 18D8 */ andi   $t8, $t7, 0xFFFE
/* 18DC */ sb     $t8, 0x10D($s1)
.L18E0:
/* 18E0 */ lw     $t9, GOT_objAddToGroup($gp)
/* 18E4 */ or     $a0, $s0, $zero
/* 18E8 */ addiu  $a1, $zero, 0x26
/* 18EC */ jalr   $t9
/* 18F0 */ sw     $v1, 0x38($sp)
/* 18F4 */ lw     $gp, 0x28($sp)
/* 18F8 */ lw     $v1, 0x38($sp)
/* 18FC */ lw     $t9, GOT_bitTableGet($gp)
/* 1900 */ lh     $a0, 0x24($v1)
/* 1904 */ jalr   $t9
/* 1908 */ nop
/* 190C */ beqz   $v0, .L1920
/* 1910 */ lw     $gp, 0x28($sp)
/* 1914 */ addiu  $t9, $zero, 0x5
/* 1918 */ b      .L1928
/* 191C */ sb     $t9, 0x10C($s1)
.L1920:
/* 1920 */ addiu  $t0, $zero, 0xC
/* 1924 */ sb     $t0, 0x10C($s1)
.L1928:
/* 1928 */ mtc1   $zero, $f0
/* 192C */ sw     $zero, 0xE0($s0)
/* 1930 */ swc1   $f0, 0x24($s0)
/* 1934 */ swc1   $f0, 0x28($s0)
/* 1938 */ swc1   $f0, 0x2C($s0)
/* 193C */ swc1   $f0, 0x0($s1)
/* 1940 */ lw     $ra, 0x2C($sp)
/* 1944 */ lw     $s0, 0x20($sp)
/* 1948 */ lw     $s1, 0x24($sp)
/* 194C */ jr     $ra
/* 1950 */ addiu  $sp, $sp, 0x40

# message 0x11: thrown (0x11), dropped (0x10) or state 0xB (0x12)
glabel DB_egg_handleMessages
/* 1954 */ lui    $gp, 0x0
/* 1958 */ ori    $gp, $gp, 0x0
/* 195C */ nop
/* 1960 */ addiu  $sp, $sp, -0x68
/* 1964 */ sw     $fp, 0x48($sp)
/* 1968 */ sw     $s0, 0x24($sp)
/* 196C */ or     $s0, $a0, $zero
/* 1970 */ addiu  $fp, $sp, 0x64
/* 1974 */ sw     $ra, 0x4C($sp)
/* 1978 */ sw     $gp, 0x44($sp)
/* 197C */ sw     $s7, 0x40($sp)
/* 1980 */ sw     $s6, 0x3C($sp)
/* 1984 */ sw     $s5, 0x38($sp)
/* 1988 */ sw     $s4, 0x34($sp)
/* 198C */ sw     $s3, 0x30($sp)
/* 1990 */ sw     $s2, 0x2C($sp)
/* 1994 */ sw     $s1, 0x28($sp)
/* 1998 */ sdc1   $f22, 0x18($sp)
/* 199C */ sdc1   $f20, 0x10($sp)
/* 19A0 */ lw     $t9, GOT_objPopMessage($gp)
/* 19A4 */ sw     $zero, 0x64($sp)
/* 19A8 */ sw     $zero, 0x60($sp)
/* 19AC */ lw     $s2, 0xB8($s0)
/* 19B0 */ or     $a0, $s0, $zero
/* 19B4 */ or     $a1, $fp, $zero
/* 19B8 */ addiu  $a2, $sp, 0x58
/* 19BC */ jalr   $t9
/* 19C0 */ addiu  $a3, $sp, 0x60
/* 19C4 */ beqz   $v0, .L1B0C
/* 19C8 */ lw     $gp, 0x44($sp)
/* 19CC */ lw     $at, GOT_ro($gp)
/* 19D0 */ addiu  $s7, $zero, -0x9
/* 19D4 */ addiu  $s6, $zero, 0x5
/* 19D8 */ addiu  $s5, $zero, 0xB
/* 19DC */ addiu  $s4, $zero, 0x12
/* 19E0 */ addiu  $s3, $zero, 0x10
/* 19E4 */ addiu  $s1, $zero, 0x11
/* 19E8 */ lwc1   $f22, %lo(ro_108)($at)
.L19EC:
/* 19EC */ lw     $t6, 0x64($sp)
/* 19F0 */ lw     $v0, 0x60($sp)
/* 19F4 */ bne    $t6, $s1, .L1AEC
/* 19F8 */ nop
/* 19FC */ beql   $v0, $s3, .L1AE0
/* 1A00 */ sb     $s6, 0x10C($s2)
/* 1A04 */ beq    $v0, $s1, .L1A1C
/* 1A08 */ nop
/* 1A0C */ bne    $v0, $s4, .L1AEC
/* 1A10 */ nop
/* 1A14 */ b      .L1AEC
/* 1A18 */ sb     $s5, 0x10C($s2)
.L1A1C:
/* 1A1C */ lw     $t9, GOT_sinCosF_A($gp)
/* 1A20 */ lw     $t7, 0x58($sp)
/* 1A24 */ jalr   $t9
/* 1A28 */ lh     $a0, 0x0($t7)
/* 1A2C */ lw     $gp, 0x44($sp)
/* 1A30 */ mov.s  $f20, $f0
/* 1A34 */ addiu  $a0, $zero, 0x11
/* 1A38 */ lw     $t9, GOT_mathRnd($gp)
/* 1A3C */ addiu  $a1, $zero, 0x1B
/* 1A40 */ jalr   $t9
/* 1A44 */ nop
/* 1A48 */ mtc1   $v0, $f4
/* 1A4C */ neg.s  $f8, $f20
/* 1A50 */ lw     $gp, 0x44($sp)
/* 1A54 */ cvt.s.w $f6, $f4
/* 1A58 */ mul.s  $f10, $f6, $f8
/* 1A5C */ nop
/* 1A60 */ mul.s  $f16, $f10, $f22
/* 1A64 */ swc1   $f16, 0x24($s0)
/* 1A68 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1A6C */ lw     $t8, 0x58($sp)
/* 1A70 */ jalr   $t9
/* 1A74 */ lh     $a0, 0x0($t8)
/* 1A78 */ lw     $gp, 0x44($sp)
/* 1A7C */ mov.s  $f20, $f0
/* 1A80 */ addiu  $a0, $zero, 0x11
/* 1A84 */ lw     $t9, GOT_mathRnd($gp)
/* 1A88 */ addiu  $a1, $zero, 0x1B
/* 1A8C */ jalr   $t9
/* 1A90 */ nop
/* 1A94 */ mtc1   $v0, $f18
/* 1A98 */ neg.s  $f6, $f20
/* 1A9C */ lw     $gp, 0x44($sp)
/* 1AA0 */ cvt.s.w $f4, $f18
/* 1AA4 */ addiu  $a0, $zero, 0x11
/* 1AA8 */ addiu  $a1, $zero, 0x1B
/* 1AAC */ mul.s  $f8, $f4, $f6
/* 1AB0 */ nop
/* 1AB4 */ mul.s  $f10, $f8, $f22
/* 1AB8 */ swc1   $f10, 0x2C($s0)
/* 1ABC */ lw     $t9, GOT_mathRnd($gp)
/* 1AC0 */ jalr   $t9
/* 1AC4 */ nop
/* 1AC8 */ mtc1   $v0, $f16
/* 1ACC */ lw     $gp, 0x44($sp)
/* 1AD0 */ cvt.s.w $f18, $f16
/* 1AD4 */ mul.s  $f4, $f18, $f22
/* 1AD8 */ swc1   $f4, 0x28($s0)
/* 1ADC */ sb     $s6, 0x10C($s2)
.L1AE0:
/* 1AE0 */ lbu    $t9, 0xAF($s0)
/* 1AE4 */ and    $t0, $t9, $s7
/* 1AE8 */ sb     $t0, 0xAF($s0)
.L1AEC:
/* 1AEC */ lw     $t9, GOT_objPopMessage($gp)
/* 1AF0 */ or     $a0, $s0, $zero
/* 1AF4 */ or     $a1, $fp, $zero
/* 1AF8 */ addiu  $a2, $sp, 0x58
/* 1AFC */ jalr   $t9
/* 1B00 */ addiu  $a3, $sp, 0x60
/* 1B04 */ bnez   $v0, .L19EC
/* 1B08 */ lw     $gp, 0x44($sp)
.L1B0C:
/* 1B0C */ lw     $ra, 0x4C($sp)
/* 1B10 */ ldc1   $f20, 0x10($sp)
/* 1B14 */ ldc1   $f22, 0x18($sp)
/* 1B18 */ lw     $s0, 0x24($sp)
/* 1B1C */ lw     $s1, 0x28($sp)
/* 1B20 */ lw     $s2, 0x2C($sp)
/* 1B24 */ lw     $s3, 0x30($sp)
/* 1B28 */ lw     $s4, 0x34($sp)
/* 1B2C */ lw     $s5, 0x38($sp)
/* 1B30 */ lw     $s6, 0x3C($sp)
/* 1B34 */ lw     $s7, 0x40($sp)
/* 1B38 */ lw     $fp, 0x48($sp)
/* 1B3C */ jr     $ra
/* 1B40 */ addiu  $sp, $sp, 0x68
/* 1B44 */ nop
/* 1B48 */ nop
/* 1B4C */ nop

dll_rodata
ro_0:
    .asciz " Stolen "
    .balign 4
ro_C:
    .asciz " GREATER \n"
    .balign 4
    .asciz "Caught"
    .balign 4
    .asciz " Hit Line "
    .balign 4
    .asciz " Curve Egg"
    .balign 4
    .asciz " CARRY ONLY EGG"
    .balign 4
    .asciz " Message Op State %i %i \n"
    .balign 4
    .asciz " Op State %i \n"
    .balign 4
    .asciz " Egg Stolen \n"
    .balign 4
    .asciz " Egg Trown Away \n"
    .balign 4
jtbl_98:
    .gpword .L274
    .gpword .L294
    .gpword .LC24
    .gpword .L6EC
    .gpword .L160
    .gpword .L76C
    .gpword .L874
    .gpword .L954
    .gpword .LA64
    .gpword .L9E8
    .gpword .L850
    .gpword .LC00
ro_C8:
    .word 0x3D4CCCCD  # 0.05f
ro_CC:
    .word 0x3EB33333  # 0.35f
ro_D0:
    .word 0xBF733333  # -0.95f
ro_D4:
    .word 0x3E99999A  # 0.3f
ro_D8:
    .word 0x3D4CCCCD  # 0.05f
ro_DC:
    .word 0x3DCCCCCD  # 0.1f
ro_E0:
    .word 0x3D4CCCCD  # 0.05f
ro_E4:
    .word 0xBC23D70A  # -0.01f
ro_E8:
    .word 0x3ECCCCCD  # 0.4f
ro_EC:
    .word 0x40933333  # 4.6f
ro_F0:
    .word 0x40933333  # 4.6f
ro_F4:
    .word 0x3F733333  # 0.95f
ro_F8:
    .word 0x3D4CCCCD  # 0.05f
ro_FC:
    .word 0x3F7D70A4  # 0.99f
ro_100:
    .word 0x3FECCCCD  # 1.85f
ro_104:
    .word 0x461C4000  # 10000f
ro_108:
    .word 0x3E99999A  # 0.3f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000001
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
