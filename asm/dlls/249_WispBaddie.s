# DLL 249 (id 0x8028): WispBaddie (objects: WispBaddie)
# text 0xC20, rodata 0x30, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WispBaddie_ctor
dll_dtor   WispBaddie_dtor
dll_export WispBaddie_setup  # 0
dll_export WispBaddie_control  # 1
dll_export WispBaddie_update  # 2
dll_export WispBaddie_print  # 3
dll_export WispBaddie_free  # 4
dll_export WispBaddie_getModelFlags  # 5
dll_export WispBaddie_getStateSize  # 6
dll_header_end

dll_got
got_import mmAlloc, 0x10
got_import bzero, 0x14
got_import gDLL_curves, 0x18
got_import gDLL_amsfx, 0x1C
got_import objGetHitAt, 0x20
got_import gDLL_partfx, 0x24
got_import func_800267A4, 0x28
got_import objSetAttack, 0x2C
got_import objHitsOn, 0x30
got_import objGetPlayer, 0x34
got_import sqrtf, 0x38
got_import D_8008C958, 0x3C
got_import mathRnd, 0x40
got_import objRemoveFromGroup, 0x44
got_import mmFree, 0x48
got_import sinCosF_A, 0x4C
got_import curveMoveAdvance, 0x50
got_import objMove, 0x54
dll_gp_relocs
    .word WispBaddie_setup
    .word WispBaddie_control
    .word WispBaddie_free
    .word WispBaddie_move
dll_data_relocs
dll_got_end

dll_text

glabel WispBaddie_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WispBaddie_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WispBaddie_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s1, 0x2C($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x34($sp)
/* 0034 */ sw     $gp, 0x30($sp)
/* 0038 */ sw     $s0, 0x28($sp)
/* 003C */ lh     $t6, 0x1A($a1)
/* 0040 */ lui    $at, 0x41C8
/* 0044 */ mtc1   $at, $f8
/* 0048 */ mtc1   $t6, $f4
/* 004C */ lw     $s0, 0xB8($s1)
/* 0050 */ lui    $at, 0x4080
/* 0054 */ cvt.s.w $f6, $f4
/* 0058 */ mtc1   $at, $f18
/* 005C */ addiu  $t8, $zero, 0x337
/* 0060 */ div.s  $f0, $f6, $f8
/* 0064 */ swc1   $f0, 0xC($s0)
/* 0068 */ swc1   $f0, 0x8($s0)
/* 006C */ lb     $t7, 0x19($a1)
/* 0070 */ sw     $t8, 0x2C($s0)
/* 0074 */ mtc1   $t7, $f10
/* 0078 */ nop
/* 007C */ cvt.s.w $f16, $f10
/* 0080 */ mul.s  $f4, $f16, $f18
/* 0084 */ bnez   $a2, .L1AC
/* 0088 */ swc1   $f4, 0x18($s0)
/* 008C */ lw     $t9, GOT_mmAlloc($gp)
/* 0090 */ addiu  $a0, $zero, 0x108
/* 0094 */ addiu  $a1, $zero, 0x1A
/* 0098 */ jalr   $t9
/* 009C */ or     $a2, $zero, $zero
/* 00A0 */ lw     $gp, 0x30($sp)
/* 00A4 */ beqz   $v0, .LC4
/* 00A8 */ sw     $v0, 0x0($s0)
/* 00AC */ lw     $t9, GOT_bzero($gp)
/* 00B0 */ or     $a0, $v0, $zero
/* 00B4 */ addiu  $a1, $zero, 0x108
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $gp, 0x30($sp)
.LC4:
/* 00C4 */ lw     $t0, GOT_gDLL_curves($gp)
/* 00C8 */ lw     $a0, 0x0($s0)
/* 00CC */ lw     $a2, 0x18($s0)
/* 00D0 */ lw     $t0, 0x0($t0)
/* 00D4 */ addiu  $t9, $zero, -0x1
/* 00D8 */ sw     $t9, 0x10($sp)
/* 00DC */ lw     $t1, 0x0($t0)
/* 00E0 */ lw     $a3, GOT_data($gp)
/* 00E4 */ or     $a1, $s1, $zero
/* 00E8 */ lw     $t9, 0x8C($t1)  # gDLL_curves[34]
/* 00EC */ addiu  $a3, $a3, %lo(data_0)
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ bnez   $v0, .L10C
/* 00FC */ lw     $gp, 0x30($sp)
/* 0100 */ lbu    $t2, 0x30($s0)
/* 0104 */ ori    $t3, $t2, 0x1
/* 0108 */ sb     $t3, 0x30($s0)
.L10C:
/* 010C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0110 */ sw     $zero, 0x10($sp)
/* 0114 */ sw     $zero, 0x14($sp)
/* 0118 */ lw     $t4, 0x0($t4)
/* 011C */ sw     $zero, 0x18($sp)
/* 0120 */ or     $a0, $s1, $zero
/* 0124 */ lw     $t5, 0x0($t4)
/* 0128 */ addiu  $a1, $zero, 0xB91
/* 012C */ addiu  $a2, $zero, 0x7F
/* 0130 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0134 */ or     $a3, $zero, $zero
/* 0138 */ jalr   $t9
/* 013C */ nop
/* 0140 */ lw     $gp, 0x30($sp)
/* 0144 */ sw     $v0, 0x20($s0)
/* 0148 */ sw     $zero, 0x18($sp)
/* 014C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0150 */ sw     $zero, 0x14($sp)
/* 0154 */ sw     $zero, 0x10($sp)
/* 0158 */ lw     $t6, 0x0($t6)
/* 015C */ or     $a0, $s1, $zero
/* 0160 */ addiu  $a1, $zero, 0xB91
/* 0164 */ lw     $t7, 0x0($t6)
/* 0168 */ addiu  $a2, $zero, 0x64
/* 016C */ or     $a3, $zero, $zero
/* 0170 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x30($sp)
/* 0180 */ sw     $v0, 0x24($s0)
/* 0184 */ lui    $a1, 0x3F8C
/* 0188 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 018C */ ori    $a1, $a1, 0xCCCD
/* 0190 */ or     $a0, $v0, $zero
/* 0194 */ lw     $t8, 0x0($t8)
/* 0198 */ lw     $t0, 0x0($t8)
/* 019C */ lw     $t9, 0x18($t0)  # gDLL_amsfx[5]
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x30($sp)
.L1AC:
/* 01AC */ lhu    $t1, 0xB0($s1)
/* 01B0 */ ori    $t2, $t1, 0x2000
/* 01B4 */ sh     $t2, 0xB0($s1)
/* 01B8 */ lw     $ra, 0x34($sp)
/* 01BC */ lw     $s0, 0x28($sp)
/* 01C0 */ lw     $s1, 0x2C($sp)
/* 01C4 */ jr     $ra
/* 01C8 */ addiu  $sp, $sp, 0x38

# export 1
glabel WispBaddie_control
/* 01CC */ lui    $gp, 0x0
/* 01D0 */ ori    $gp, $gp, 0x0
/* 01D4 */ nop
/* 01D8 */ addiu  $sp, $sp, -0x78
/* 01DC */ sw     $s1, 0x2C($sp)
/* 01E0 */ or     $s1, $a0, $zero
/* 01E4 */ sw     $ra, 0x34($sp)
/* 01E8 */ sw     $gp, 0x30($sp)
/* 01EC */ sw     $s0, 0x28($sp)
/* 01F0 */ lw     $s0, 0xB8($s1)
/* 01F4 */ addiu  $t9, $sp, 0x54
/* 01F8 */ addiu  $t7, $sp, 0x5C
/* 01FC */ lw     $t6, 0x0($s0)
/* 0200 */ sw     $t9, 0x18($sp)
/* 0204 */ lw     $t9, GOT_objGetHitAt($gp)
/* 0208 */ addiu  $t8, $sp, 0x58
/* 020C */ sw     $t8, 0x14($sp)
/* 0210 */ sw     $t7, 0x10($sp)
/* 0214 */ or     $a0, $s1, $zero
/* 0218 */ addiu  $a1, $sp, 0x6C
/* 021C */ addiu  $a2, $sp, 0x4C
/* 0220 */ addiu  $a3, $sp, 0x48
/* 0224 */ jalr   $t9
/* 0228 */ sw     $t6, 0x70($sp)
/* 022C */ beqz   $v0, .L294
/* 0230 */ lw     $gp, 0x30($sp)
/* 0234 */ lw     $at, GOT_ro($gp)
/* 0238 */ lbu    $v0, 0x30($s0)
/* 023C */ lwc1   $f4, %lo(ro_0)($at)
/* 0240 */ andi   $t0, $v0, 0x2
/* 0244 */ beqz   $t0, .L25C
/* 0248 */ swc1   $f4, 0x8($s0)
/* 024C */ andi   $t2, $v0, 0xFFFD
/* 0250 */ sb     $t2, 0x30($s0)
/* 0254 */ ori    $t3, $t2, 0x4
/* 0258 */ sb     $t3, 0x30($s0)
.L25C:
/* 025C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0260 */ sw     $zero, 0x10($sp)
/* 0264 */ sw     $zero, 0x14($sp)
/* 0268 */ lw     $t4, 0x0($t4)
/* 026C */ sw     $zero, 0x18($sp)
/* 0270 */ or     $a0, $s1, $zero
/* 0274 */ lw     $t5, 0x0($t4)
/* 0278 */ addiu  $a1, $zero, 0xB92
/* 027C */ addiu  $a2, $zero, 0x7F
/* 0280 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0284 */ or     $a3, $zero, $zero
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x30($sp)
.L294:
/* 0294 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0298 */ addiu  $t6, $zero, 0x4
/* 029C */ sw     $t6, 0x44($sp)
/* 02A0 */ lw     $t0, 0x0($t0)
/* 02A4 */ lw     $a1, 0x2C($s0)
/* 02A8 */ addiu  $t7, $zero, -0x1
/* 02AC */ addiu  $t8, $sp, 0x44
/* 02B0 */ sw     $t8, 0x14($sp)
/* 02B4 */ sw     $t7, 0x10($sp)
/* 02B8 */ lw     $t1, 0x0($t0)
/* 02BC */ or     $a0, $s1, $zero
/* 02C0 */ or     $a2, $zero, $zero
/* 02C4 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 02C8 */ addiu  $a3, $zero, 0x1
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x30($sp)
/* 02D8 */ addiu  $t2, $zero, 0x3
/* 02DC */ sw     $t2, 0x44($sp)
/* 02E0 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 02E4 */ lw     $a1, 0x2C($s0)
/* 02E8 */ addiu  $t3, $zero, -0x1
/* 02EC */ lw     $t5, 0x0($t5)
/* 02F0 */ addiu  $t4, $sp, 0x44
/* 02F4 */ sw     $t4, 0x14($sp)
/* 02F8 */ sw     $t3, 0x10($sp)
/* 02FC */ lw     $t6, 0x0($t5)
/* 0300 */ or     $a0, $s1, $zero
/* 0304 */ or     $a2, $zero, $zero
/* 0308 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 030C */ addiu  $a3, $zero, 0x2
/* 0310 */ jalr   $t9
/* 0314 */ nop
/* 0318 */ lwc1   $f0, 0x8($s0)
/* 031C */ lwc1   $f2, 0xC($s0)
/* 0320 */ lw     $gp, 0x30($sp)
/* 0324 */ addiu  $t7, $zero, 0x2
/* 0328 */ c.lt.s $f0, $f2
/* 032C */ addiu  $t8, $zero, -0x1
/* 0330 */ addiu  $t0, $sp, 0x44
/* 0334 */ bc1f   .L364
/* 0338 */ nop
/* 033C */ lw     $at, GOT_ro($gp)
/* 0340 */ or     $a0, $s1, $zero
/* 0344 */ lwc1   $f6, %lo(ro_4)($at)
/* 0348 */ add.s  $f8, $f0, $f6
/* 034C */ swc1   $f8, 0x8($s0)
/* 0350 */ lw     $t9, GOT_func_800267A4($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ b      .L414
/* 0360 */ lw     $gp, 0x30($sp)
.L364:
/* 0364 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0368 */ swc1   $f2, 0x8($s0)
/* 036C */ sw     $t7, 0x44($sp)
/* 0370 */ lw     $t1, 0x0($t1)
/* 0374 */ lw     $a1, 0x2C($s0)
/* 0378 */ sw     $t0, 0x14($sp)
/* 037C */ sw     $t8, 0x10($sp)
/* 0380 */ lw     $t2, 0x0($t1)
/* 0384 */ or     $a0, $s1, $zero
/* 0388 */ or     $a2, $zero, $zero
/* 038C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0390 */ addiu  $a3, $zero, 0x2
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lw     $gp, 0x30($sp)
/* 03A0 */ sw     $zero, 0x44($sp)
/* 03A4 */ lw     $a1, 0x2C($s0)
/* 03A8 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 03AC */ addiu  $t3, $zero, -0x1
/* 03B0 */ addiu  $t4, $sp, 0x44
/* 03B4 */ lw     $t5, 0x0($t5)
/* 03B8 */ sw     $t4, 0x14($sp)
/* 03BC */ sw     $t3, 0x10($sp)
/* 03C0 */ lw     $t6, 0x0($t5)
/* 03C4 */ or     $a0, $s1, $zero
/* 03C8 */ or     $a2, $zero, $zero
/* 03CC */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 03D0 */ addiu  $a3, $zero, 0x2
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x30($sp)
/* 03E0 */ or     $a0, $s1, $zero
/* 03E4 */ addiu  $a1, $zero, 0xA
/* 03E8 */ lw     $t9, GOT_objSetAttack($gp)
/* 03EC */ addiu  $a2, $zero, 0x1
/* 03F0 */ or     $a3, $zero, $zero
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x30($sp)
/* 0400 */ or     $a0, $s1, $zero
/* 0404 */ lw     $t9, GOT_objHitsOn($gp)
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ lw     $gp, 0x30($sp)
.L414:
/* 0414 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0418 */ addiu  $t7, $zero, 0x1
/* 041C */ sw     $t7, 0x44($sp)
/* 0420 */ lw     $t1, 0x0($t1)
/* 0424 */ lw     $a1, 0x2C($s0)
/* 0428 */ addiu  $t8, $zero, -0x1
/* 042C */ addiu  $t0, $sp, 0x44
/* 0430 */ sw     $t0, 0x14($sp)
/* 0434 */ sw     $t8, 0x10($sp)
/* 0438 */ lw     $t2, 0x0($t1)
/* 043C */ or     $a0, $s1, $zero
/* 0440 */ or     $a2, $zero, $zero
/* 0444 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0448 */ addiu  $a3, $zero, 0x2
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x30($sp)
/* 0458 */ lw     $t9, GOT_objGetPlayer($gp)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x30($sp)
/* 0468 */ beqz   $v0, .L4D8
/* 046C */ sw     $v0, 0x4($s0)
/* 0470 */ lwc1   $f10, 0x18($v0)
/* 0474 */ lwc1   $f16, 0x18($s1)
/* 0478 */ lw     $t9, GOT_sqrtf($gp)
/* 047C */ sub.s  $f18, $f10, $f16
/* 0480 */ swc1   $f18, 0x60($sp)
/* 0484 */ lw     $t4, 0x4($s0)
/* 0488 */ lwc1   $f6, 0x1C($s1)
/* 048C */ lwc1   $f4, 0x1C($t4)
/* 0490 */ sub.s  $f8, $f4, $f6
/* 0494 */ lwc1   $f4, 0x60($sp)
/* 0498 */ swc1   $f8, 0x64($sp)
/* 049C */ lw     $t5, 0x4($s0)
/* 04A0 */ lwc1   $f16, 0x20($s1)
/* 04A4 */ mul.s  $f6, $f4, $f4
/* 04A8 */ lwc1   $f10, 0x20($t5)
/* 04AC */ lwc1   $f8, 0x64($sp)
/* 04B0 */ sub.s  $f18, $f10, $f16
/* 04B4 */ mul.s  $f10, $f8, $f8
/* 04B8 */ swc1   $f18, 0x68($sp)
/* 04BC */ lwc1   $f18, 0x68($sp)
/* 04C0 */ mul.s  $f4, $f18, $f18
/* 04C4 */ add.s  $f16, $f6, $f10
/* 04C8 */ jalr   $t9
/* 04CC */ add.s  $f12, $f4, $f16
/* 04D0 */ lw     $gp, 0x30($sp)
/* 04D4 */ swc1   $f0, 0x10($s0)
.L4D8:
/* 04D8 */ lw     $v0, 0x70($sp)
/* 04DC */ beql   $v0, $zero, .L548
/* 04E0 */ lbu    $v0, 0x30($s0)
/* 04E4 */ lwc1   $f8, 0x68($v0)
/* 04E8 */ lwc1   $f6, 0x18($s1)
/* 04EC */ lw     $t9, GOT_sqrtf($gp)
/* 04F0 */ sub.s  $f10, $f8, $f6
/* 04F4 */ swc1   $f10, 0x60($sp)
/* 04F8 */ lwc1   $f4, 0x1C($s1)
/* 04FC */ lwc1   $f18, 0x6C($v0)
/* 0500 */ sub.s  $f16, $f18, $f4
/* 0504 */ lwc1   $f18, 0x60($sp)
/* 0508 */ swc1   $f16, 0x64($sp)
/* 050C */ lwc1   $f6, 0x20($s1)
/* 0510 */ lwc1   $f8, 0x70($v0)
/* 0514 */ mul.s  $f4, $f18, $f18
/* 0518 */ lwc1   $f16, 0x64($sp)
/* 051C */ sub.s  $f10, $f8, $f6
/* 0520 */ mul.s  $f8, $f16, $f16
/* 0524 */ swc1   $f10, 0x68($sp)
/* 0528 */ lwc1   $f10, 0x68($sp)
/* 052C */ mul.s  $f18, $f10, $f10
/* 0530 */ add.s  $f6, $f4, $f8
/* 0534 */ jalr   $t9
/* 0538 */ add.s  $f12, $f18, $f6
/* 053C */ lw     $gp, 0x30($sp)
/* 0540 */ swc1   $f0, 0x14($s0)
/* 0544 */ lbu    $v0, 0x30($s0)
.L548:
/* 0548 */ lui    $at, 0x437A
/* 054C */ andi   $t6, $v0, 0x2
/* 0550 */ beql   $t6, $zero, .L684
/* 0554 */ andi   $t6, $v0, 0x4
/* 0558 */ mtc1   $at, $f16
/* 055C */ lwc1   $f4, 0x14($s0)
/* 0560 */ andi   $t8, $v0, 0xFFFD
/* 0564 */ ori    $t0, $t8, 0x4
/* 0568 */ c.lt.s $f16, $f4
/* 056C */ nop
/* 0570 */ bc1f   .L580
/* 0574 */ nop
/* 0578 */ sb     $t8, 0x30($s0)
/* 057C */ sb     $t0, 0x30($s0)
.L580:
/* 0580 */ lw     $at, GOT_D_8008C958($gp)
/* 0584 */ lwc1   $f8, 0x1C($s0)
/* 0588 */ mtc1   $zero, $f16
/* 058C */ lwc1   $f10, 0x0($at)
/* 0590 */ sub.s  $f18, $f8, $f10
/* 0594 */ swc1   $f18, 0x1C($s0)
/* 0598 */ lwc1   $f6, 0x1C($s0)
/* 059C */ c.lt.s $f6, $f16
/* 05A0 */ nop
/* 05A4 */ bc1fl  .L678
/* 05A8 */ addiu  $t5, $zero, 0x338
/* 05AC */ lw     $t9, GOT_mathRnd($gp)
/* 05B0 */ addiu  $a0, $zero, 0xB93
/* 05B4 */ addiu  $a1, $zero, 0xB94
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lw     $gp, 0x30($sp)
/* 05C4 */ sw     $zero, 0x10($sp)
/* 05C8 */ sw     $zero, 0x14($sp)
/* 05CC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 05D0 */ sw     $zero, 0x18($sp)
/* 05D4 */ or     $a0, $s1, $zero
/* 05D8 */ lw     $t1, 0x0($t1)
/* 05DC */ andi   $a1, $v0, 0xFFFF
/* 05E0 */ addiu  $a2, $zero, 0x7F
/* 05E4 */ lw     $t2, 0x0($t1)
/* 05E8 */ or     $a3, $zero, $zero
/* 05EC */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lw     $gp, 0x30($sp)
/* 05FC */ sw     $v0, 0x28($s0)
/* 0600 */ addiu  $a0, $zero, 0x50
/* 0604 */ lw     $t9, GOT_mathRnd($gp)
/* 0608 */ addiu  $a1, $zero, 0x78
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ mtc1   $v0, $f4
/* 0618 */ lui    $at, 0x42C8
/* 061C */ mtc1   $at, $f10
/* 0620 */ cvt.s.w $f8, $f4
/* 0624 */ lw     $gp, 0x30($sp)
/* 0628 */ lw     $a0, 0x28($s0)
/* 062C */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0630 */ div.s  $f18, $f8, $f10
/* 0634 */ lw     $t3, 0x0($t3)
/* 0638 */ lw     $t4, 0x0($t3)
/* 063C */ lw     $t9, 0x18($t4)  # gDLL_amsfx[5]
/* 0640 */ mfc1   $a1, $f18
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $gp, 0x30($sp)
/* 0650 */ addiu  $a0, $zero, 0x3C
/* 0654 */ addiu  $a1, $zero, 0x78
/* 0658 */ lw     $t9, GOT_mathRnd($gp)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ mtc1   $v0, $f6
/* 0668 */ lw     $gp, 0x30($sp)
/* 066C */ cvt.s.w $f16, $f6
/* 0670 */ swc1   $f16, 0x1C($s0)
/* 0674 */ addiu  $t5, $zero, 0x338
.L678:
/* 0678 */ sw     $t5, 0x2C($s0)
/* 067C */ lbu    $v0, 0x30($s0)
/* 0680 */ andi   $t6, $v0, 0x4
.L684:
/* 0684 */ beqz   $t6, .L6B8
/* 0688 */ lui    $at, 0x4270
/* 068C */ lwc1   $f4, 0x14($s0)
/* 0690 */ mtc1   $at, $f8
/* 0694 */ andi   $t7, $v0, 0xFFFB
/* 0698 */ addiu  $t8, $zero, 0x337
/* 069C */ c.lt.s $f4, $f8
/* 06A0 */ nop
/* 06A4 */ bc1fl  .L6B4
/* 06A8 */ sw     $t8, 0x2C($s0)
/* 06AC */ sb     $t7, 0x30($s0)
/* 06B0 */ sw     $t8, 0x2C($s0)
.L6B4:
/* 06B4 */ lbu    $v0, 0x30($s0)
.L6B8:
/* 06B8 */ andi   $t0, $v0, 0x6
/* 06BC */ bnez   $t0, .L70C
/* 06C0 */ addiu  $t3, $zero, 0x337
/* 06C4 */ lwc1   $f10, 0x8($s0)
/* 06C8 */ lwc1   $f18, 0xC($s0)
/* 06CC */ c.le.s $f18, $f10
/* 06D0 */ nop
/* 06D4 */ bc1fl  .L70C
/* 06D8 */ sw     $t3, 0x2C($s0)
/* 06DC */ lw     $t1, 0x4($s0)
/* 06E0 */ beql   $t1, $zero, .L70C
/* 06E4 */ sw     $t3, 0x2C($s0)
/* 06E8 */ lwc1   $f6, 0x10($s0)
/* 06EC */ lwc1   $f16, 0x18($s0)
/* 06F0 */ ori    $t2, $v0, 0x2
/* 06F4 */ c.lt.s $f6, $f16
/* 06F8 */ nop
/* 06FC */ bc1fl  .L70C
/* 0700 */ sw     $t3, 0x2C($s0)
/* 0704 */ sb     $t2, 0x30($s0)
/* 0708 */ sw     $t3, 0x2C($s0)
.L70C:
/* 070C */ lw     $t9, GOT_text($gp)
/* 0710 */ or     $a0, $s1, $zero
/* 0714 */ or     $a1, $s0, $zero
/* 0718 */ addiu  $t9, $t9, %lo(WispBaddie_move)
/* 071C */ jalr   $t9
/* 0720 */ nop
/* 0724 */ lw     $gp, 0x30($sp)
/* 0728 */ lw     $ra, 0x34($sp)
/* 072C */ lw     $s0, 0x28($sp)
/* 0730 */ lw     $s1, 0x2C($sp)
/* 0734 */ jr     $ra
/* 0738 */ addiu  $sp, $sp, 0x78

# export 2
glabel WispBaddie_update
/* 073C */ sw     $a0, 0x0($sp)
/* 0740 */ jr     $ra
/* 0744 */ nop

# export 3
glabel WispBaddie_print
/* 0748 */ sw     $a0, 0x0($sp)
/* 074C */ sw     $a1, 0x4($sp)
/* 0750 */ sw     $a2, 0x8($sp)
/* 0754 */ sw     $a3, 0xC($sp)
/* 0758 */ jr     $ra
/* 075C */ nop

# export 4
glabel WispBaddie_free
/* 0760 */ lui    $gp, 0x0
/* 0764 */ ori    $gp, $gp, 0x0
/* 0768 */ nop
/* 076C */ addiu  $sp, $sp, -0x28
/* 0770 */ sw     $ra, 0x1C($sp)
/* 0774 */ sw     $gp, 0x18($sp)
/* 0778 */ sw     $a1, 0x2C($sp)
/* 077C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0780 */ lw     $v0, 0xB8($a0)
/* 0784 */ addiu  $a1, $zero, 0x4
/* 0788 */ jalr   $t9
/* 078C */ sw     $v0, 0x24($sp)
/* 0790 */ lw     $v0, 0x24($sp)
/* 0794 */ lw     $gp, 0x18($sp)
/* 0798 */ lw     $a0, 0x0($v0)
/* 079C */ beql   $a0, $zero, .L7C4
/* 07A0 */ lw     $v1, 0x20($v0)
/* 07A4 */ lw     $t9, GOT_mmFree($gp)
/* 07A8 */ sw     $v0, 0x24($sp)
/* 07AC */ jalr   $t9
/* 07B0 */ nop
/* 07B4 */ lw     $v0, 0x24($sp)
/* 07B8 */ lw     $gp, 0x18($sp)
/* 07BC */ sw     $zero, 0x0($v0)
/* 07C0 */ lw     $v1, 0x20($v0)
.L7C4:
/* 07C4 */ beql   $v1, $zero, .L7F8
/* 07C8 */ lw     $v1, 0x24($v0)
/* 07CC */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 07D0 */ sw     $v0, 0x24($sp)
/* 07D4 */ or     $a0, $v1, $zero
/* 07D8 */ lw     $t6, 0x0($t6)
/* 07DC */ lw     $t7, 0x0($t6)
/* 07E0 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ lw     $gp, 0x18($sp)
/* 07F0 */ lw     $v0, 0x24($sp)
/* 07F4 */ lw     $v1, 0x24($v0)
.L7F8:
/* 07F8 */ beql   $v1, $zero, .L824
/* 07FC */ lw     $ra, 0x1C($sp)
/* 0800 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0804 */ or     $a0, $v1, $zero
/* 0808 */ lw     $t8, 0x0($t8)
/* 080C */ lw     $t0, 0x0($t8)
/* 0810 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0814 */ jalr   $t9
/* 0818 */ nop
/* 081C */ lw     $gp, 0x18($sp)
/* 0820 */ lw     $ra, 0x1C($sp)
.L824:
/* 0824 */ addiu  $sp, $sp, 0x28
/* 0828 */ jr     $ra
/* 082C */ nop

# export 5
glabel WispBaddie_getModelFlags
/* 0830 */ sw     $a0, 0x0($sp)
/* 0834 */ addiu  $v0, $zero, 0x9
/* 0838 */ jr     $ra
/* 083C */ nop

# export 6
glabel WispBaddie_getStateSize
/* 0840 */ sw     $a0, 0x0($sp)
/* 0844 */ sw     $a1, 0x4($sp)
/* 0848 */ addiu  $v0, $zero, 0x38
/* 084C */ jr     $ra
/* 0850 */ nop

# follows its curve at a pulsing speed or flies to the player, up and down by 40; speed limit 2.1
glabel WispBaddie_move
/* 0854 */ lui    $gp, 0x0
/* 0858 */ ori    $gp, $gp, 0x0
/* 085C */ nop
/* 0860 */ addiu  $sp, $sp, -0x30
/* 0864 */ sw     $s1, 0x20($sp)
/* 0868 */ sw     $s0, 0x1C($sp)
/* 086C */ or     $s0, $a0, $zero
/* 0870 */ or     $s1, $a1, $zero
/* 0874 */ sw     $ra, 0x2C($sp)
/* 0878 */ sw     $gp, 0x28($sp)
/* 087C */ sw     $s2, 0x24($sp)
/* 0880 */ lw     $v0, GOT_D_8008C958($gp)
/* 0884 */ lui    $at, 0x4400
/* 0888 */ mtc1   $at, $f4
/* 088C */ lwc1   $f6, 0x0($v0)
/* 0890 */ lh     $t0, 0x32($s1)
/* 0894 */ lui    $at, 0x4500
/* 0898 */ mul.s  $f8, $f4, $f6
/* 089C */ mtc1   $at, $f16
/* 08A0 */ lh     $t6, 0x34($s1)
/* 08A4 */ lw     $s2, 0x0($s1)
/* 08A8 */ trunc.w.s $f10, $f8
/* 08AC */ mfc1   $t9, $f10
/* 08B0 */ nop
/* 08B4 */ addu   $t1, $t0, $t9
/* 08B8 */ sh     $t1, 0x32($s1)
/* 08BC */ lwc1   $f18, 0x0($v0)
/* 08C0 */ lh     $a0, 0x32($s1)
/* 08C4 */ mul.s  $f4, $f16, $f18
/* 08C8 */ trunc.w.s $f6, $f4
/* 08CC */ mfc1   $t5, $f6
/* 08D0 */ nop
/* 08D4 */ addu   $t7, $t6, $t5
/* 08D8 */ sh     $t7, 0x34($s1)
/* 08DC */ lw     $t9, GOT_sinCosF_A($gp)
/* 08E0 */ jalr   $t9
/* 08E4 */ nop
/* 08E8 */ lui    $at, 0x3F80
/* 08EC */ mtc1   $at, $f10
/* 08F0 */ lwc1   $f8, 0x8($s1)
/* 08F4 */ lw     $gp, 0x28($sp)
/* 08F8 */ add.s  $f16, $f0, $f10
/* 08FC */ or     $a0, $s2, $zero
/* 0900 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0904 */ mul.s  $f18, $f8, $f16
/* 0908 */ mfc1   $a1, $f18
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ bnez   $v0, .L930
/* 0918 */ lw     $gp, 0x28($sp)
/* 091C */ lw     $t8, GOT_bss($gp)
/* 0920 */ lw     $t0, 0x10($s2)
/* 0924 */ lw     $t8, %lo(bss_0)($t8)
/* 0928 */ beql   $t8, $t0, .L9A0
/* 092C */ lw     $t7, 0x10($s2)
.L930:
/* 0930 */ lw     $t9, GOT_gDLL_curves($gp)
/* 0934 */ or     $a0, $s2, $zero
/* 0938 */ lw     $t9, 0x0($t9)
/* 093C */ lw     $t1, 0x0($t9)
/* 0940 */ lw     $t9, 0x90($t1)  # gDLL_curves[35]
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ beqz   $v0, .L99C
/* 0950 */ lw     $gp, 0x28($sp)
/* 0954 */ lw     $t3, GOT_gDLL_curves($gp)
/* 0958 */ lw     $a0, 0x0($s1)
/* 095C */ addiu  $t2, $zero, -0x1
/* 0960 */ lw     $t3, 0x0($t3)
/* 0964 */ sw     $t2, 0x10($sp)
/* 0968 */ lw     $a3, GOT_data($gp)
/* 096C */ lw     $t4, 0x0($t3)
/* 0970 */ or     $a1, $s0, $zero
/* 0974 */ lui    $a2, 0x43C8
/* 0978 */ lw     $t9, 0x8C($t4)  # gDLL_curves[34]
/* 097C */ addiu  $a3, $a3, %lo(data_0)
/* 0980 */ jalr   $t9
/* 0984 */ nop
/* 0988 */ beqz   $v0, .L99C
/* 098C */ lw     $gp, 0x28($sp)
/* 0990 */ lbu    $t6, 0x30($s1)
/* 0994 */ andi   $t5, $t6, 0xFFFE
/* 0998 */ sb     $t5, 0x30($s1)
.L99C:
/* 099C */ lw     $t7, 0x10($s2)
.L9A0:
/* 09A0 */ lw     $at, GOT_bss($gp)
/* 09A4 */ sw     $t7, %lo(bss_0)($at)
/* 09A8 */ lbu    $t8, 0x30($s1)
/* 09AC */ andi   $t0, $t8, 0x2
/* 09B0 */ beql   $t0, $zero, .LA60
/* 09B4 */ lwc1   $f4, 0x68($s2)
/* 09B8 */ lw     $t1, 0x4($s1)
/* 09BC */ lwc1   $f6, 0xC($s0)
/* 09C0 */ lw     $at, GOT_ro($gp)
/* 09C4 */ lwc1   $f4, 0xC($t1)
/* 09C8 */ lwc1   $f18, 0x24($s0)
/* 09CC */ lwc1   $f8, %lo(ro_8)($at)
/* 09D0 */ sub.s  $f10, $f4, $f6
/* 09D4 */ mul.s  $f16, $f10, $f8
/* 09D8 */ add.s  $f4, $f18, $f16
/* 09DC */ swc1   $f4, 0x24($s0)
/* 09E0 */ lw     $t9, GOT_sinCosF_A($gp)
/* 09E4 */ lh     $a0, 0x34($s1)
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x28($sp)
/* 09F4 */ lw     $t2, 0x4($s1)
/* 09F8 */ lw     $at, GOT_ro($gp)
/* 09FC */ lwc1   $f6, 0x10($t2)
/* 0A00 */ lwc1   $f2, %lo(ro_C)($at)
/* 0A04 */ lui    $at, 0x41F0
/* 0A08 */ mtc1   $at, $f10
/* 0A0C */ lui    $at, 0x4220
/* 0A10 */ mtc1   $at, $f18
/* 0A14 */ add.s  $f8, $f6, $f10
/* 0A18 */ lwc1   $f6, 0x10($s0)
/* 0A1C */ mul.s  $f16, $f0, $f18
/* 0A20 */ add.s  $f4, $f8, $f16
/* 0A24 */ lwc1   $f8, 0x28($s0)
/* 0A28 */ sub.s  $f10, $f4, $f6
/* 0A2C */ lwc1   $f6, 0x14($s0)
/* 0A30 */ mul.s  $f18, $f10, $f2
/* 0A34 */ add.s  $f16, $f8, $f18
/* 0A38 */ lwc1   $f18, 0x2C($s0)
/* 0A3C */ swc1   $f16, 0x28($s0)
/* 0A40 */ lw     $t3, 0x4($s1)
/* 0A44 */ lwc1   $f4, 0x14($t3)
/* 0A48 */ sub.s  $f10, $f4, $f6
/* 0A4C */ mul.s  $f8, $f10, $f2
/* 0A50 */ add.s  $f16, $f18, $f8
/* 0A54 */ b      .LAE8
/* 0A58 */ swc1   $f16, 0x2C($s0)
/* 0A5C */ lwc1   $f4, 0x68($s2)
.LA60:
/* 0A60 */ lwc1   $f6, 0xC($s0)
/* 0A64 */ lw     $at, GOT_ro($gp)
/* 0A68 */ lwc1   $f8, 0x24($s0)
/* 0A6C */ sub.s  $f10, $f4, $f6
/* 0A70 */ lwc1   $f2, %lo(ro_10)($at)
/* 0A74 */ mul.s  $f18, $f10, $f2
/* 0A78 */ add.s  $f16, $f8, $f18
/* 0A7C */ swc1   $f16, 0x24($s0)
/* 0A80 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0A84 */ lh     $a0, 0x34($s1)
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lw     $gp, 0x28($sp)
/* 0A94 */ lwc1   $f4, 0x6C($s2)
/* 0A98 */ lwc1   $f18, 0x10($s0)
/* 0A9C */ lw     $at, GOT_ro($gp)
/* 0AA0 */ lwc1   $f2, %lo(ro_14)($at)
/* 0AA4 */ lui    $at, 0x4220
/* 0AA8 */ mtc1   $at, $f6
/* 0AAC */ nop
/* 0AB0 */ mul.s  $f10, $f0, $f6
/* 0AB4 */ add.s  $f8, $f4, $f10
/* 0AB8 */ lwc1   $f4, 0x28($s0)
/* 0ABC */ sub.s  $f16, $f8, $f18
/* 0AC0 */ lwc1   $f18, 0x14($s0)
/* 0AC4 */ mul.s  $f6, $f16, $f2
/* 0AC8 */ add.s  $f10, $f4, $f6
/* 0ACC */ lwc1   $f6, 0x2C($s0)
/* 0AD0 */ swc1   $f10, 0x28($s0)
/* 0AD4 */ lwc1   $f8, 0x70($s2)
/* 0AD8 */ sub.s  $f16, $f8, $f18
/* 0ADC */ mul.s  $f4, $f16, $f2
/* 0AE0 */ add.s  $f10, $f6, $f4
/* 0AE4 */ swc1   $f10, 0x2C($s0)
.LAE8:
/* 0AE8 */ lw     $at, GOT_ro($gp)
/* 0AEC */ lwc1   $f8, 0x24($s0)
/* 0AF0 */ lwc1   $f16, 0x28($s0)
/* 0AF4 */ lwc1   $f0, %lo(ro_18)($at)
/* 0AF8 */ lw     $at, GOT_ro($gp)
/* 0AFC */ lwc1   $f4, 0x2C($s0)
/* 0B00 */ mul.s  $f18, $f8, $f0
/* 0B04 */ lwc1   $f2, %lo(ro_1C)($at)
/* 0B08 */ mul.s  $f6, $f16, $f0
/* 0B0C */ nop
/* 0B10 */ mul.s  $f10, $f4, $f0
/* 0B14 */ swc1   $f18, 0x24($s0)
/* 0B18 */ lwc1   $f8, 0x24($s0)
/* 0B1C */ swc1   $f6, 0x28($s0)
/* 0B20 */ c.lt.s $f2, $f8
/* 0B24 */ swc1   $f10, 0x2C($s0)
/* 0B28 */ bc1f   .LB34
/* 0B2C */ nop
/* 0B30 */ swc1   $f2, 0x24($s0)
.LB34:
/* 0B34 */ lwc1   $f18, 0x28($s0)
/* 0B38 */ c.lt.s $f2, $f18
/* 0B3C */ nop
/* 0B40 */ bc1fl  .LB50
/* 0B44 */ lwc1   $f16, 0x2C($s0)
/* 0B48 */ swc1   $f2, 0x28($s0)
/* 0B4C */ lwc1   $f16, 0x2C($s0)
.LB50:
/* 0B50 */ c.lt.s $f2, $f16
/* 0B54 */ nop
/* 0B58 */ bc1f   .LB64
/* 0B5C */ nop
/* 0B60 */ swc1   $f2, 0x2C($s0)
.LB64:
/* 0B64 */ lw     $at, GOT_ro($gp)
/* 0B68 */ lwc1   $f6, 0x24($s0)
/* 0B6C */ lwc1   $f0, %lo(ro_20)($at)
/* 0B70 */ c.lt.s $f6, $f0
/* 0B74 */ nop
/* 0B78 */ bc1fl  .LB88
/* 0B7C */ lwc1   $f4, 0x28($s0)
/* 0B80 */ swc1   $f0, 0x24($s0)
/* 0B84 */ lwc1   $f4, 0x28($s0)
.LB88:
/* 0B88 */ c.lt.s $f4, $f0
/* 0B8C */ nop
/* 0B90 */ bc1fl  .LBA0
/* 0B94 */ lwc1   $f2, 0x2C($s0)
/* 0B98 */ swc1   $f0, 0x28($s0)
/* 0B9C */ lwc1   $f2, 0x2C($s0)
.LBA0:
/* 0BA0 */ c.lt.s $f2, $f0
/* 0BA4 */ nop
/* 0BA8 */ bc1f   .LBB8
/* 0BAC */ nop
/* 0BB0 */ swc1   $f0, 0x2C($s0)
/* 0BB4 */ lwc1   $f2, 0x2C($s0)
.LBB8:
/* 0BB8 */ lw     $at, GOT_D_8008C958($gp)
/* 0BBC */ lwc1   $f10, 0x24($s0)
/* 0BC0 */ lwc1   $f18, 0x28($s0)
/* 0BC4 */ lwc1   $f0, 0x0($at)
/* 0BC8 */ lw     $t9, GOT_objMove($gp)
/* 0BCC */ or     $a0, $s0, $zero
/* 0BD0 */ mul.s  $f8, $f10, $f0
/* 0BD4 */ nop
/* 0BD8 */ mul.s  $f16, $f18, $f0
/* 0BDC */ nop
/* 0BE0 */ mul.s  $f6, $f2, $f0
/* 0BE4 */ mfc1   $a1, $f8
/* 0BE8 */ mfc1   $a2, $f16
/* 0BEC */ mfc1   $a3, $f6
/* 0BF0 */ jalr   $t9
/* 0BF4 */ nop
/* 0BF8 */ lw     $gp, 0x28($sp)
/* 0BFC */ lw     $ra, 0x2C($sp)
/* 0C00 */ lw     $s0, 0x1C($sp)
/* 0C04 */ lw     $s1, 0x20($sp)
/* 0C08 */ lw     $s2, 0x24($sp)
/* 0C0C */ jr     $ra
/* 0C10 */ addiu  $sp, $sp, 0x30
/* 0C14 */ nop
/* 0C18 */ nop
/* 0C1C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3BA3D70A  # 0.005f
ro_8:
    .word 0x3BC49BA6  # 0.006f
ro_C:
    .word 0x3BC49BA6  # 0.006f
ro_10:
    .word 0x3BC49BA6  # 0.006f
ro_14:
    .word 0x3BC49BA6  # 0.006f
ro_18:
    .word 0x3F666666  # 0.9f
ro_1C:
    .word 0x40066666  # 2.1f
ro_20:
    .word 0xC0066666  # -2.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000002
    .word 0x00000003
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
