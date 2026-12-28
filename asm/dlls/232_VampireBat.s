# DLL 232 (id 0x8017): VampireBat (objects: VampireBat)
# text 0x10C0, rodata 0x30, data 0xA0, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   VampireBat_ctor
dll_dtor   VampireBat_dtor
dll_export VampireBat_setup  # 0
dll_export VampireBat_control  # 1
dll_export VampireBat_update  # 2
dll_export VampireBat_print  # 3
dll_export VampireBat_free  # 4
dll_export VampireBat_getModelFlags  # 5
dll_export VampireBat_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import objHitsOff, 0x1C
got_import objGetPlayer, 0x20
got_import gDLL_animseq, 0x24
got_import D_8008C958, 0x28
got_import objAdvanceAnim, 0x2C
got_import sqrtf, 0x30
got_import hitTrackHeightBelow, 0x34
got_import gDLL_partfx, 0x38
got_import gDLL_objfsa, 0x3C
got_import objDrawModel, 0x40
got_import objFreeObjectType, 0x44
got_import objFreeObject, 0x48
got_import mathRnd, 0x4C
got_import arctan2Table, 0x50
got_import objMove, 0x54
got_import sinTable, 0x58
got_import cosTable, 0x5C
got_import objSendMessageToAll, 0x60
dll_gp_relocs
    .word VampireBat_initStates
    .word VampireBat_ctor
    .word VampireBat_setup
    .word VampireBat_control
    .word VampireBat_print
    .word VampireBat_free
    .word VampireBat_moveStateHurt
    .word VampireBat_stateStart
    .word VampireBat_flyToPoint
    .word VampireBat_stateCircle
    .word VampireBat_stateChase
    .word VampireBat_stateFall
    .word VampireBat_stateDead
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 2 move states and 5 logic states
glabel VampireBat_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_8)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ lw     $t0, GOT_text($gp)
/* 0030 */ lw     $t1, GOT_text($gp)
/* 0034 */ lw     $t2, GOT_text($gp)
/* 0038 */ addiu  $t6, $t6, %lo(VampireBat_moveStateFly)
/* 003C */ addiu  $t7, $t7, %lo(VampireBat_moveStateHurt)
/* 0040 */ addiu  $t8, $t8, %lo(VampireBat_stateStart)
/* 0044 */ addiu  $t9, $t9, %lo(VampireBat_stateCircle)
/* 0048 */ addiu  $t0, $t0, %lo(VampireBat_stateChase)
/* 004C */ addiu  $t1, $t1, %lo(VampireBat_stateFall)
/* 0050 */ addiu  $t2, $t2, %lo(VampireBat_stateDead)
/* 0054 */ sw     $t6, 0x0($v0)
/* 0058 */ sw     $t7, 0x4($v0)
/* 005C */ sw     $t8, 0x0($v1)
/* 0060 */ sw     $t9, 0x4($v1)
/* 0064 */ sw     $t0, 0x8($v1)
/* 0068 */ sw     $t1, 0xC($v1)
/* 006C */ sw     $t2, 0x10($v1)
/* 0070 */ jr     $ra
/* 0074 */ nop

glabel VampireBat_ctor
/* 0078 */ lui    $gp, 0x0
/* 007C */ ori    $gp, $gp, 0x0
/* 0080 */ nop
/* 0084 */ addiu  $sp, $sp, -0x20
/* 0088 */ sw     $ra, 0x1C($sp)
/* 008C */ sw     $gp, 0x18($sp)
/* 0090 */ sw     $a0, 0x20($sp)
/* 0094 */ lw     $t9, GOT_text($gp)
/* 0098 */ addiu  $t9, $t9, %lo(VampireBat_initStates)
/* 009C */ jalr   $t9
/* 00A0 */ nop
/* 00A4 */ lw     $gp, 0x18($sp)
/* 00A8 */ lw     $ra, 0x1C($sp)
/* 00AC */ addiu  $sp, $sp, 0x20
/* 00B0 */ jr     $ra
/* 00B4 */ nop

glabel VampireBat_dtor
/* 00B8 */ sw     $a0, 0x0($sp)
/* 00BC */ jr     $ra
/* 00C0 */ nop

# export 0
glabel VampireBat_setup
/* 00C4 */ lui    $gp, 0x0
/* 00C8 */ ori    $gp, $gp, 0x0
/* 00CC */ nop
/* 00D0 */ addiu  $sp, $sp, -0x40
/* 00D4 */ sw     $s3, 0x34($sp)
/* 00D8 */ sw     $s2, 0x30($sp)
/* 00DC */ or     $s2, $a1, $zero
/* 00E0 */ or     $s3, $a0, $zero
/* 00E4 */ sw     $ra, 0x3C($sp)
/* 00E8 */ sw     $gp, 0x38($sp)
/* 00EC */ sw     $s1, 0x2C($sp)
/* 00F0 */ sw     $s0, 0x28($sp)
/* 00F4 */ lw     $s1, 0xB8($s3)
/* 00F8 */ beqz   $a2, .L104
/* 00FC */ addiu  $v0, $zero, 0x6
/* 0100 */ addiu  $v0, $zero, 0x7
.L104:
/* 0104 */ lbu    $t6, 0x2B($s2)
/* 0108 */ addiu  $t0, $zero, 0x5
/* 010C */ addiu  $t1, $zero, 0x108
/* 0110 */ andi   $t7, $t6, 0x20
/* 0114 */ bnez   $t7, .L124
/* 0118 */ lui    $at, 0x41A0
/* 011C */ ori    $t8, $v0, 0x8
/* 0120 */ andi   $v0, $t8, 0xFF
.L124:
/* 0124 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0128 */ mtc1   $at, $f4
/* 012C */ sw     $t0, 0x10($sp)
/* 0130 */ lw     $t2, 0x0($t2)
/* 0134 */ sw     $t1, 0x14($sp)
/* 0138 */ sw     $v0, 0x18($sp)
/* 013C */ swc1   $f4, 0x1C($sp)
/* 0140 */ lw     $t3, 0x0($t2)
/* 0144 */ or     $a0, $s3, $zero
/* 0148 */ or     $a1, $s2, $zero
/* 014C */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 0150 */ or     $a2, $s1, $zero
/* 0154 */ addiu  $a3, $zero, 0x2
/* 0158 */ jalr   $t9
/* 015C */ nop
/* 0160 */ lw     $gp, 0x38($sp)
/* 0164 */ sw     $zero, 0xBC($s3)
/* 0168 */ lw     $s0, 0x3F4($s1)
/* 016C */ lw     $t9, GOT_bzero($gp)
/* 0170 */ addiu  $a1, $zero, 0x2C
/* 0174 */ or     $a0, $s0, $zero
/* 0178 */ jalr   $t9
/* 017C */ nop
/* 0180 */ lwc1   $f6, 0x8($s2)
/* 0184 */ lw     $gp, 0x38($sp)
/* 0188 */ mtc1   $zero, $f0
/* 018C */ swc1   $f6, 0x0($s0)
/* 0190 */ lwc1   $f8, 0xC($s2)
/* 0194 */ mfc1   $a2, $f0
/* 0198 */ or     $a0, $s3, $zero
/* 019C */ swc1   $f8, 0x4($s0)
/* 01A0 */ lwc1   $f10, 0x10($s2)
/* 01A4 */ swc1   $f0, 0x18($s0)
/* 01A8 */ swc1   $f0, 0x1C($s0)
/* 01AC */ swc1   $f10, 0x8($s0)
/* 01B0 */ lw     $t9, GOT_objSetAnim($gp)
/* 01B4 */ or     $a1, $zero, $zero
/* 01B8 */ or     $a3, $zero, $zero
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x38($sp)
/* 01C8 */ lw     $t4, 0x0($s1)
/* 01CC */ lui    $at, 0x100
/* 01D0 */ addiu  $t6, $zero, 0x1
/* 01D4 */ or     $t5, $t4, $at
/* 01D8 */ sh     $zero, 0x26C($s1)
/* 01DC */ sh     $zero, 0x268($s1)
/* 01E0 */ sw     $t5, 0x0($s1)
/* 01E4 */ sb     $t6, 0x348($s1)
/* 01E8 */ sh     $zero, 0x3B6($s1)
/* 01EC */ sb     $zero, 0x3B4($s1)
/* 01F0 */ lw     $v0, 0x64($s3)
/* 01F4 */ beql   $v0, $zero, .L20C
/* 01F8 */ sb     $zero, 0x25B($s1)
/* 01FC */ lw     $t7, 0x30($v0)
/* 0200 */ ori    $t8, $t7, 0x8A30
/* 0204 */ sw     $t8, 0x30($v0)
/* 0208 */ sb     $zero, 0x25B($s1)
.L20C:
/* 020C */ lw     $t9, GOT_objHitsOff($gp)
/* 0210 */ or     $a0, $s3, $zero
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $gp, 0x38($sp)
/* 0220 */ lw     $ra, 0x3C($sp)
/* 0224 */ lw     $s0, 0x28($sp)
/* 0228 */ lw     $s1, 0x2C($sp)
/* 022C */ lw     $s2, 0x30($sp)
/* 0230 */ lw     $s3, 0x34($sp)
/* 0234 */ jr     $ra
/* 0238 */ addiu  $sp, $sp, 0x40

# export 1
glabel VampireBat_control
/* 023C */ lui    $gp, 0x0
/* 0240 */ ori    $gp, $gp, 0x0
/* 0244 */ nop
/* 0248 */ addiu  $sp, $sp, -0x98
/* 024C */ sw     $s0, 0x30($sp)
/* 0250 */ or     $s0, $a0, $zero
/* 0254 */ sw     $ra, 0x3C($sp)
/* 0258 */ sw     $gp, 0x38($sp)
/* 025C */ sw     $s1, 0x34($sp)
/* 0260 */ lw     $t7, GOT_data($gp)
/* 0264 */ addiu  $t6, $sp, 0x90
/* 0268 */ addiu  $t7, $t7, %lo(data_8C)
/* 026C */ lw     $at, 0x0($t7)
/* 0270 */ lw     $t2, 0x4($t7)
/* 0274 */ sw     $at, 0x0($t6)
/* 0278 */ sw     $t2, 0x4($t6)
/* 027C */ lw     $t3, 0x64($s0)
/* 0280 */ lw     $s1, 0xB8($s0)
/* 0284 */ lw     $v1, 0x4C($s0)
/* 0288 */ lw     $t9, GOT_objGetPlayer($gp)
/* 028C */ sw     $t3, 0x84($sp)
/* 0290 */ lw     $t0, 0x3F4($s1)
/* 0294 */ sw     $v1, 0x8C($sp)
/* 0298 */ jalr   $t9
/* 029C */ sw     $t0, 0x7C($sp)
/* 02A0 */ sw     $v0, 0x78($sp)
/* 02A4 */ lw     $t4, 0xDC($s0)
/* 02A8 */ lw     $gp, 0x38($sp)
/* 02AC */ lw     $v1, 0x8C($sp)
/* 02B0 */ bnez   $t4, .L814
/* 02B4 */ lw     $t0, 0x7C($sp)
/* 02B8 */ lw     $t5, 0xE0($s0)
/* 02BC */ bnel   $t5, $zero, .L314
/* 02C0 */ lh     $t7, 0x268($s1)
/* 02C4 */ lwc1   $f4, 0x8($v1)
/* 02C8 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 02CC */ or     $a1, $s0, $zero
/* 02D0 */ swc1   $f4, 0xC($s0)
/* 02D4 */ lwc1   $f6, 0xC($v1)
/* 02D8 */ addiu  $a2, $zero, -0x1
/* 02DC */ swc1   $f6, 0x10($s0)
/* 02E0 */ lwc1   $f8, 0x10($v1)
/* 02E4 */ swc1   $f8, 0x14($s0)
/* 02E8 */ lw     $t9, 0x0($t9)
/* 02EC */ lb     $a0, 0x2E($v1)
/* 02F0 */ lw     $t8, 0x0($t9)
/* 02F4 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x38($sp)
/* 0304 */ addiu  $t6, $zero, 0x1
/* 0308 */ b      .L814
/* 030C */ sw     $t6, 0xE0($s0)
/* 0310 */ lh     $t7, 0x268($s1)
.L314:
/* 0314 */ addiu  $at, $zero, 0x4
/* 0318 */ or     $a0, $s0, $zero
/* 031C */ beq    $t7, $at, .L814
/* 0320 */ or     $a3, $zero, $zero
/* 0324 */ lwc1   $f2, 0x28($s0)
/* 0328 */ lwc1   $f10, 0x18($t0)
/* 032C */ mtc1   $zero, $f16
/* 0330 */ swc1   $f2, 0x18($t0)
/* 0334 */ sub.s  $f0, $f2, $f10
/* 0338 */ c.lt.s $f0, $f16
/* 033C */ nop
/* 0340 */ bc1f   .L35C
/* 0344 */ nop
/* 0348 */ lw     $at, GOT_ro($gp)
/* 034C */ lwc1   $f18, %lo(ro_0)($at)
/* 0350 */ mul.s  $f0, $f0, $f18
/* 0354 */ b      .L36C
/* 0358 */ nop
.L35C:
/* 035C */ lw     $at, GOT_ro($gp)
/* 0360 */ lwc1   $f4, %lo(ro_4)($at)
/* 0364 */ mul.s  $f0, $f0, $f4
/* 0368 */ nop
.L36C:
/* 036C */ lw     $at, GOT_ro($gp)
/* 0370 */ lwc1   $f2, %lo(ro_8)($at)
/* 0374 */ c.lt.s $f2, $f0
/* 0378 */ nop
/* 037C */ bc1f   .L388
/* 0380 */ nop
/* 0384 */ mov.s  $f0, $f2
.L388:
/* 0388 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 038C */ lw     $a2, GOT_D_8008C958($gp)
/* 0390 */ mfc1   $a1, $f0
/* 0394 */ sw     $t0, 0x7C($sp)
/* 0398 */ jalr   $t9
/* 039C */ lw     $a2, 0x0($a2)
/* 03A0 */ lw     $v1, 0x78($sp)
/* 03A4 */ lw     $t0, 0x7C($sp)
/* 03A8 */ lw     $gp, 0x38($sp)
/* 03AC */ lwc1   $f8, 0xC($v1)
/* 03B0 */ lwc1   $f6, 0x0($t0)
/* 03B4 */ lw     $t9, GOT_sqrtf($gp)
/* 03B8 */ sub.s  $f10, $f6, $f8
/* 03BC */ swc1   $f10, 0x6C($sp)
/* 03C0 */ lwc1   $f18, 0x10($v1)
/* 03C4 */ lwc1   $f16, 0x4($t0)
/* 03C8 */ sub.s  $f4, $f16, $f18
/* 03CC */ lwc1   $f16, 0x6C($sp)
/* 03D0 */ swc1   $f4, 0x70($sp)
/* 03D4 */ lwc1   $f8, 0x14($v1)
/* 03D8 */ lwc1   $f6, 0x8($t0)
/* 03DC */ mul.s  $f18, $f16, $f16
/* 03E0 */ lwc1   $f4, 0x70($sp)
/* 03E4 */ sub.s  $f10, $f6, $f8
/* 03E8 */ mul.s  $f6, $f4, $f4
/* 03EC */ swc1   $f10, 0x74($sp)
/* 03F0 */ lwc1   $f10, 0x74($sp)
/* 03F4 */ mul.s  $f16, $f10, $f10
/* 03F8 */ add.s  $f8, $f18, $f6
/* 03FC */ jalr   $t9
/* 0400 */ add.s  $f12, $f16, $f8
/* 0404 */ lh     $t2, 0x3B6($s1)
/* 0408 */ lw     $gp, 0x38($sp)
/* 040C */ lw     $t0, 0x7C($sp)
/* 0410 */ bnel   $t2, $zero, .L460
/* 0414 */ lhu    $t8, 0x3E2($s1)
/* 0418 */ lhu    $t3, 0x3E2($s1)
/* 041C */ lui    $at, 0x4F80
/* 0420 */ lw     $t4, 0x78($sp)
/* 0424 */ mtc1   $t3, $f4
/* 0428 */ addiu  $t5, $zero, 0x1
/* 042C */ bgez   $t3, .L440
/* 0430 */ cvt.s.w $f18, $f4
/* 0434 */ mtc1   $at, $f6
/* 0438 */ nop
/* 043C */ add.s  $f18, $f18, $f6
.L440:
/* 0440 */ c.lt.s $f0, $f18
/* 0444 */ nop
/* 0448 */ bc1fl  .L498
/* 044C */ lw     $v0, 0x84($sp)
/* 0450 */ sw     $t4, 0x2C8($s1)
/* 0454 */ b      .L494
/* 0458 */ sh     $t5, 0x3B6($s1)
/* 045C */ lhu    $t8, 0x3E2($s1)
.L460:
/* 0460 */ lui    $at, 0x4F80
/* 0464 */ mtc1   $t8, $f10
/* 0468 */ bgez   $t8, .L47C
/* 046C */ cvt.s.w $f16, $f10
/* 0470 */ mtc1   $at, $f8
/* 0474 */ nop
/* 0478 */ add.s  $f16, $f16, $f8
.L47C:
/* 047C */ c.lt.s $f16, $f0
/* 0480 */ nop
/* 0484 */ bc1fl  .L498
/* 0488 */ lw     $v0, 0x84($sp)
/* 048C */ sw     $zero, 0x2C8($s1)
/* 0490 */ sh     $zero, 0x3B6($s1)
.L494:
/* 0494 */ lw     $v0, 0x84($sp)
.L498:
/* 0498 */ lwc1   $f4, 0xC($s0)
/* 049C */ addiu  $t9, $t0, 0x1C
/* 04A0 */ or     $a0, $s0, $zero
/* 04A4 */ swc1   $f4, 0x20($v0)
/* 04A8 */ lwc1   $f6, 0x14($s0)
/* 04AC */ swc1   $f6, 0x28($v0)
/* 04B0 */ lw     $a3, 0x14($s0)
/* 04B4 */ lw     $a2, 0x10($s0)
/* 04B8 */ lw     $a1, 0xC($s0)
/* 04BC */ sw     $t9, 0x10($sp)
/* 04C0 */ lw     $t9, GOT_hitTrackHeightBelow($gp)
/* 04C4 */ sw     $t0, 0x7C($sp)
/* 04C8 */ sw     $zero, 0x14($sp)
/* 04CC */ jalr   $t9
/* 04D0 */ nop
/* 04D4 */ lw     $gp, 0x38($sp)
/* 04D8 */ beqz   $v0, .L4F4
/* 04DC */ lw     $t0, 0x7C($sp)
/* 04E0 */ lwc1   $f18, 0x10($s0)
/* 04E4 */ lwc1   $f10, 0x1C($t0)
/* 04E8 */ lw     $t6, 0x84($sp)
/* 04EC */ sub.s  $f8, $f18, $f10
/* 04F0 */ swc1   $f8, 0x24($t6)
.L4F4:
/* 04F4 */ lw     $v0, 0x2C8($s1)
/* 04F8 */ beql   $v0, $zero, .L56C
/* 04FC */ lbu    $t3, 0x3B0($s1)
/* 0500 */ lwc1   $f16, 0x18($v0)
/* 0504 */ lwc1   $f4, 0x18($s0)
/* 0508 */ lw     $t9, GOT_sqrtf($gp)
/* 050C */ sub.s  $f6, $f16, $f4
/* 0510 */ swc1   $f6, 0x6C($sp)
/* 0514 */ lw     $t7, 0x2C8($s1)
/* 0518 */ lwc1   $f10, 0x1C($s0)
/* 051C */ lwc1   $f18, 0x1C($t7)
/* 0520 */ sub.s  $f8, $f18, $f10
/* 0524 */ lwc1   $f18, 0x6C($sp)
/* 0528 */ swc1   $f8, 0x70($sp)
/* 052C */ lw     $t2, 0x2C8($s1)
/* 0530 */ lwc1   $f4, 0x20($s0)
/* 0534 */ mul.s  $f10, $f18, $f18
/* 0538 */ lwc1   $f16, 0x20($t2)
/* 053C */ lwc1   $f8, 0x70($sp)
/* 0540 */ sub.s  $f6, $f16, $f4
/* 0544 */ mul.s  $f16, $f8, $f8
/* 0548 */ swc1   $f6, 0x74($sp)
/* 054C */ lwc1   $f6, 0x74($sp)
/* 0550 */ mul.s  $f18, $f6, $f6
/* 0554 */ add.s  $f4, $f10, $f16
/* 0558 */ jalr   $t9
/* 055C */ add.s  $f12, $f18, $f4
/* 0560 */ lw     $gp, 0x38($sp)
/* 0564 */ swc1   $f0, 0x2B8($s1)
/* 0568 */ lbu    $t3, 0x3B0($s1)
.L56C:
/* 056C */ addiu  $t5, $zero, -0x1
/* 0570 */ andi   $t4, $t3, 0x20
/* 0574 */ bnez   $t4, .L5BC
/* 0578 */ nop
/* 057C */ sw     $t5, 0x10($sp)
/* 0580 */ lh     $t8, 0x3A6($s1)
/* 0584 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 0588 */ or     $a0, $s0, $zero
/* 058C */ sw     $t8, 0x14($sp)
/* 0590 */ lh     $t9, 0x3A4($s1)
/* 0594 */ lw     $t6, 0x0($t6)
/* 0598 */ or     $a1, $s1, $zero
/* 059C */ sw     $t9, 0x18($sp)
/* 05A0 */ lw     $t7, 0x0($t6)
/* 05A4 */ addiu  $a2, $s1, 0x3B2
/* 05A8 */ addiu  $a3, $zero, -0x1
/* 05AC */ lw     $t9, 0x3C($t7)  # gDLL_baddiecontrol[14]
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ lw     $gp, 0x38($sp)
.L5BC:
/* 05BC */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 05C0 */ lh     $a3, 0x39E($s1)
/* 05C4 */ addiu  $a2, $s1, 0x34C
/* 05C8 */ lw     $t2, 0x0($t2)
/* 05CC */ sw     $a2, 0x40($sp)
/* 05D0 */ sw     $zero, 0x1C($sp)
/* 05D4 */ sw     $zero, 0x18($sp)
/* 05D8 */ sw     $zero, 0x14($sp)
/* 05DC */ sw     $zero, 0x10($sp)
/* 05E0 */ lw     $t3, 0x0($t2)
/* 05E4 */ or     $a0, $s0, $zero
/* 05E8 */ or     $a1, $s1, $zero
/* 05EC */ lw     $t9, 0x54($t3)  # gDLL_baddiecontrol[20]
/* 05F0 */ jalr   $t9
/* 05F4 */ nop
/* 05F8 */ lb     $t4, 0x348($s1)
/* 05FC */ lw     $gp, 0x38($sp)
/* 0600 */ lw     $a2, 0x40($sp)
/* 0604 */ blez   $t4, .L788
/* 0608 */ addiu  $t6, $zero, 0x1
/* 060C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0610 */ lh     $a3, 0x39E($s1)
/* 0614 */ lw     $t5, GOT_data($gp)
/* 0618 */ lw     $t8, GOT_data($gp)
/* 061C */ lw     $t3, 0x0($t3)
/* 0620 */ addiu  $t7, $s1, 0x3A8
/* 0624 */ addiu  $t2, $sp, 0x54
/* 0628 */ addiu  $t5, $t5, %lo(data_0)
/* 062C */ addiu  $t8, $t8, %lo(data_70)
/* 0630 */ sw     $t8, 0x14($sp)
/* 0634 */ sw     $t5, 0x10($sp)
/* 0638 */ sw     $t2, 0x20($sp)
/* 063C */ sw     $t7, 0x1C($sp)
/* 0640 */ sw     $t6, 0x18($sp)
/* 0644 */ lw     $t9, 0x0($t3)
/* 0648 */ or     $a0, $s0, $zero
/* 064C */ or     $a1, $s1, $zero
/* 0650 */ lw     $t9, 0x50($t9)  # gDLL_baddiecontrol[19]
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ beqz   $v0, .L788
/* 0660 */ lw     $gp, 0x38($sp)
/* 0664 */ lw     $t4, 0x78($sp)
/* 0668 */ lw     $a0, 0xC8($t4)
/* 066C */ lw     $t5, 0x68($a0)
/* 0670 */ lw     $t8, 0x0($t5)
/* 0674 */ lw     $t9, 0x50($t8)
/* 0678 */ jalr   $t9
/* 067C */ nop
/* 0680 */ slti   $at, $v0, 0x4
/* 0684 */ lw     $gp, 0x38($sp)
/* 0688 */ bnez   $at, .L694
/* 068C */ or     $v1, $v0, $zero
/* 0690 */ addiu  $v1, $zero, 0x3
.L694:
/* 0694 */ sll    $t6, $v1, 1
/* 0698 */ addiu  $t7, $sp, 0x90
/* 069C */ addu   $t1, $t6, $t7
/* 06A0 */ lh     $t2, 0x0($t1)
/* 06A4 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 06A8 */ addiu  $t3, $zero, -0x1
/* 06AC */ mtc1   $t2, $f8
/* 06B0 */ lw     $t4, 0x0($t4)
/* 06B4 */ sw     $t3, 0x10($sp)
/* 06B8 */ cvt.s.w $f10, $f8
/* 06BC */ sw     $t1, 0x40($sp)
/* 06C0 */ sw     $zero, 0x14($sp)
/* 06C4 */ lui    $a3, 0x20
/* 06C8 */ ori    $a3, $a3, 0x1
/* 06CC */ or     $a0, $s0, $zero
/* 06D0 */ swc1   $f10, 0x5C($sp)
/* 06D4 */ lw     $t5, 0x0($t4)
/* 06D8 */ addiu  $a1, $zero, 0x323
/* 06DC */ addiu  $a2, $sp, 0x54
/* 06E0 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lwc1   $f16, 0x60($sp)
/* 06F0 */ lwc1   $f6, 0xC($s0)
/* 06F4 */ lwc1   $f4, 0x64($sp)
/* 06F8 */ lw     $t1, 0x40($sp)
/* 06FC */ sub.s  $f18, $f16, $f6
/* 0700 */ lwc1   $f16, 0x68($sp)
/* 0704 */ lw     $gp, 0x38($sp)
/* 0708 */ addiu  $t0, $zero, 0x3
/* 070C */ swc1   $f18, 0x60($sp)
/* 0710 */ lwc1   $f8, 0x10($s0)
/* 0714 */ sub.s  $f10, $f4, $f8
/* 0718 */ swc1   $f10, 0x64($sp)
/* 071C */ lwc1   $f6, 0x14($s0)
/* 0720 */ sub.s  $f18, $f16, $f6
/* 0724 */ swc1   $f18, 0x68($sp)
/* 0728 */ lh     $t8, 0x0($t1)
/* 072C */ mtc1   $t8, $f4
/* 0730 */ nop
/* 0734 */ cvt.s.w $f8, $f4
/* 0738 */ swc1   $f8, 0x5C($sp)
.L73C:
/* 073C */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0740 */ addiu  $t6, $zero, -0x1
/* 0744 */ sw     $t6, 0x10($sp)
/* 0748 */ lw     $t7, 0x0($t7)
/* 074C */ sw     $zero, 0x14($sp)
/* 0750 */ sw     $t0, 0x50($sp)
/* 0754 */ lw     $t2, 0x0($t7)
/* 0758 */ or     $a0, $s0, $zero
/* 075C */ addiu  $a1, $zero, 0x324
/* 0760 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0764 */ addiu  $a2, $sp, 0x54
/* 0768 */ addiu  $a3, $zero, 0x2
/* 076C */ jalr   $t9
/* 0770 */ nop
/* 0774 */ lw     $t0, 0x50($sp)
/* 0778 */ lw     $gp, 0x38($sp)
/* 077C */ or     $v1, $t0, $zero
/* 0780 */ bnez   $t0, .L73C
/* 0784 */ addiu  $t0, $t0, -0x1
.L788:
/* 0788 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 078C */ or     $a0, $s0, $zero
/* 0790 */ or     $a1, $s1, $zero
/* 0794 */ lw     $t3, 0x0($t3)
/* 0798 */ addiu  $a2, $zero, 0x0
/* 079C */ addiu  $a3, $zero, -0x1
/* 07A0 */ lw     $t4, 0x0($t3)
/* 07A4 */ lw     $t9, 0x2C($t4)  # gDLL_baddiecontrol[10]
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ lw     $gp, 0x38($sp)
/* 07B4 */ lw     $t5, 0xC0($s0)
/* 07B8 */ or     $a0, $s0, $zero
/* 07BC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 07C0 */ lw     $t8, GOT_bss($gp)
/* 07C4 */ lw     $t6, GOT_bss($gp)
/* 07C8 */ sw     $t5, 0x3AC($s1)
/* 07CC */ sw     $zero, 0xC0($s0)
/* 07D0 */ lw     $t7, 0x0($t7)
/* 07D4 */ lw     $at, GOT_D_8008C958($gp)
/* 07D8 */ addiu  $t8, $t8, %lo(bss_0)
/* 07DC */ addiu  $t6, $t6, %lo(bss_8)
/* 07E0 */ sw     $t6, 0x14($sp)
/* 07E4 */ sw     $t8, 0x10($sp)
/* 07E8 */ lw     $t2, 0x0($t7)
/* 07EC */ lwc1   $f0, 0x0($at)
/* 07F0 */ or     $a1, $s1, $zero
/* 07F4 */ lw     $t9, 0x8($t2)  # gDLL_objfsa[1]
/* 07F8 */ mfc1   $a2, $f0
/* 07FC */ mfc1   $a3, $f0
/* 0800 */ jalr   $t9
/* 0804 */ nop
/* 0808 */ lw     $t3, 0x3AC($s1)
/* 080C */ lw     $gp, 0x38($sp)
/* 0810 */ sw     $t3, 0xC0($s0)
.L814:
/* 0814 */ lw     $ra, 0x3C($sp)
/* 0818 */ lw     $s0, 0x30($sp)
/* 081C */ lw     $s1, 0x34($sp)
/* 0820 */ jr     $ra
/* 0824 */ addiu  $sp, $sp, 0x98

# export 2
glabel VampireBat_update
/* 0828 */ sw     $a0, 0x0($sp)
/* 082C */ jr     $ra
/* 0830 */ nop

# export 3
glabel VampireBat_print
/* 0834 */ lui    $gp, 0x0
/* 0838 */ ori    $gp, $gp, 0x0
/* 083C */ nop
/* 0840 */ addiu  $sp, $sp, -0x28
/* 0844 */ sw     $ra, 0x24($sp)
/* 0848 */ sw     $gp, 0x20($sp)
/* 084C */ lb     $t6, 0x3F($sp)
/* 0850 */ beql   $t6, $zero, .L888
/* 0854 */ lw     $ra, 0x24($sp)
/* 0858 */ lw     $t7, 0xDC($a0)
/* 085C */ lw     $t8, 0x38($sp)
/* 0860 */ lui    $at, 0x3F80
/* 0864 */ bnel   $t7, $zero, .L888
/* 0868 */ lw     $ra, 0x24($sp)
/* 086C */ lw     $t9, GOT_objDrawModel($gp)
/* 0870 */ mtc1   $at, $f18
/* 0874 */ sw     $t8, 0x10($sp)
/* 0878 */ jalr   $t9
/* 087C */ swc1   $f18, 0x14($sp)
/* 0880 */ lw     $gp, 0x20($sp)
/* 0884 */ lw     $ra, 0x24($sp)
.L888:
/* 0888 */ addiu  $sp, $sp, 0x28
/* 088C */ jr     $ra
/* 0890 */ nop

# export 4
glabel VampireBat_free
/* 0894 */ lui    $gp, 0x0
/* 0898 */ ori    $gp, $gp, 0x0
/* 089C */ nop
/* 08A0 */ addiu  $sp, $sp, -0x28
/* 08A4 */ sw     $ra, 0x1C($sp)
/* 08A8 */ sw     $gp, 0x18($sp)
/* 08AC */ sw     $a1, 0x2C($sp)
/* 08B0 */ or     $a3, $a0, $zero
/* 08B4 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 08B8 */ lw     $t6, 0xB8($a3)
/* 08BC */ sw     $a3, 0x28($sp)
/* 08C0 */ or     $a0, $a3, $zero
/* 08C4 */ addiu  $a1, $zero, 0x4
/* 08C8 */ jalr   $t9
/* 08CC */ sw     $t6, 0x24($sp)
/* 08D0 */ lw     $a3, 0x28($sp)
/* 08D4 */ lw     $gp, 0x18($sp)
/* 08D8 */ lw     $a0, 0xC8($a3)
/* 08DC */ beqz   $a0, .L900
/* 08E0 */ nop
/* 08E4 */ lw     $t9, GOT_objFreeObject($gp)
/* 08E8 */ sw     $a3, 0x28($sp)
/* 08EC */ jalr   $t9
/* 08F0 */ nop
/* 08F4 */ lw     $a3, 0x28($sp)
/* 08F8 */ lw     $gp, 0x18($sp)
/* 08FC */ sw     $zero, 0xC8($a3)
.L900:
/* 0900 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0904 */ or     $a0, $a3, $zero
/* 0908 */ lw     $a1, 0x24($sp)
/* 090C */ lw     $t7, 0x0($t7)
/* 0910 */ addiu  $a2, $zero, 0x20
/* 0914 */ lw     $t8, 0x0($t7)
/* 0918 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ lw     $gp, 0x18($sp)
/* 0928 */ lw     $ra, 0x1C($sp)
/* 092C */ addiu  $sp, $sp, 0x28
/* 0930 */ jr     $ra
/* 0934 */ nop

# export 5
glabel VampireBat_getModelFlags
/* 0938 */ sw     $a0, 0x0($sp)
/* 093C */ addiu  $v0, $zero, 0x9
/* 0940 */ jr     $ra
/* 0944 */ nop

# export 6
glabel VampireBat_getStateSize
/* 0948 */ sw     $a0, 0x0($sp)
/* 094C */ sw     $a1, 0x4($sp)
/* 0950 */ addiu  $v0, $zero, 0x428
/* 0954 */ jr     $ra
/* 0958 */ nop

# move state 0: only sets action kind 1; the logic states do the flying
glabel VampireBat_moveStateFly
/* 095C */ sw     $a0, 0x0($sp)
/* 0960 */ sw     $a2, 0x8($sp)
/* 0964 */ addiu  $t6, $zero, 0x1
/* 0968 */ sb     $t6, 0x341($a1)
/* 096C */ or     $v0, $zero, $zero
/* 0970 */ jr     $ra
/* 0974 */ nop

# move state 1: hits off, bounces back, random tumbling, logic state 3
glabel VampireBat_moveStateHurt
/* 0978 */ lui    $gp, 0x0
/* 097C */ ori    $gp, $gp, 0x0
/* 0980 */ nop
/* 0984 */ addiu  $sp, $sp, -0x28
/* 0988 */ sw     $s0, 0x14($sp)
/* 098C */ or     $s0, $a0, $zero
/* 0990 */ sw     $ra, 0x1C($sp)
/* 0994 */ sw     $gp, 0x18($sp)
/* 0998 */ sw     $a2, 0x30($sp)
/* 099C */ lw     $v0, 0xB8($s0)
/* 09A0 */ addiu  $t7, $zero, 0x3
/* 09A4 */ lw     $t6, 0x3F4($v0)
/* 09A8 */ sw     $t6, 0x20($sp)
/* 09AC */ lb     $t8, 0x272($a1)
/* 09B0 */ sb     $t7, 0x341($a1)
/* 09B4 */ beql   $t8, $zero, .LA70
/* 09B8 */ lw     $t4, 0x54($s0)
/* 09BC */ lw     $t9, GOT_objHitsOff($gp)
/* 09C0 */ or     $a0, $s0, $zero
/* 09C4 */ sw     $a1, 0x2C($sp)
/* 09C8 */ jalr   $t9
/* 09CC */ nop
/* 09D0 */ lui    $at, 0x40A0
/* 09D4 */ mtc1   $at, $f10
/* 09D8 */ lwc1   $f8, 0x28($s0)
/* 09DC */ lwc1   $f4, 0x24($s0)
/* 09E0 */ lwc1   $f18, 0x2C($s0)
/* 09E4 */ add.s  $f16, $f8, $f10
/* 09E8 */ lw     $gp, 0x18($sp)
/* 09EC */ addiu  $a0, $zero, -0xFA0
/* 09F0 */ neg.s  $f6, $f4
/* 09F4 */ neg.s  $f4, $f18
/* 09F8 */ swc1   $f6, 0x24($s0)
/* 09FC */ swc1   $f16, 0x28($s0)
/* 0A00 */ swc1   $f4, 0x2C($s0)
/* 0A04 */ lw     $t9, GOT_mathRnd($gp)
/* 0A08 */ addiu  $a1, $zero, 0xFA0
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $t9, 0x20($sp)
/* 0A18 */ lw     $gp, 0x18($sp)
/* 0A1C */ addiu  $a0, $zero, -0xFA0
/* 0A20 */ sh     $v0, 0x24($t9)
/* 0A24 */ lw     $t9, GOT_mathRnd($gp)
/* 0A28 */ addiu  $a1, $zero, 0xFA0
/* 0A2C */ jalr   $t9
/* 0A30 */ nop
/* 0A34 */ lw     $t0, 0x20($sp)
/* 0A38 */ lw     $gp, 0x18($sp)
/* 0A3C */ addiu  $a0, $zero, -0xFA0
/* 0A40 */ sh     $v0, 0x22($t0)
/* 0A44 */ lw     $t9, GOT_mathRnd($gp)
/* 0A48 */ addiu  $a1, $zero, 0xFA0
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $t1, 0x20($sp)
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ addiu  $t2, $zero, 0x3
/* 0A60 */ sh     $v0, 0x26($t1)
/* 0A64 */ lw     $t3, 0x2C($sp)
/* 0A68 */ sh     $t2, 0x268($t3)
/* 0A6C */ lw     $t4, 0x54($s0)
.LA70:
/* 0A70 */ or     $v0, $zero, $zero
/* 0A74 */ sb     $zero, 0x5E($t4)
/* 0A78 */ lw     $ra, 0x1C($sp)
/* 0A7C */ lw     $s0, 0x14($sp)
/* 0A80 */ jr     $ra
/* 0A84 */ addiu  $sp, $sp, 0x28

# same code as BassaltWeavel_stateStart
glabel VampireBat_stateStart
/* 0A88 */ lui    $gp, 0x0
/* 0A8C */ ori    $gp, $gp, 0x0
/* 0A90 */ nop
/* 0A94 */ mtc1   $zero, $f0
/* 0A98 */ sw     $a0, 0x0($sp)
/* 0A9C */ sw     $a2, 0x8($sp)
/* 0AA0 */ swc1   $f0, 0x27C($a1)
/* 0AA4 */ swc1   $f0, 0x278($a1)
/* 0AA8 */ sh     $zero, 0x26C($a1)
/* 0AAC */ addiu  $v0, $zero, 0x2
/* 0AB0 */ jr     $ra
/* 0AB4 */ nop

# speeds up towards the point in its record, brakes, max speed 6, turns to the flight direction
glabel VampireBat_flyToPoint
/* 0AB8 */ lui    $gp, 0x0
/* 0ABC */ ori    $gp, $gp, 0x0
/* 0AC0 */ nop
/* 0AC4 */ addiu  $sp, $sp, -0x28
/* 0AC8 */ sw     $ra, 0x1C($sp)
/* 0ACC */ sw     $gp, 0x18($sp)
/* 0AD0 */ lwc1   $f4, 0xC($a0)
/* 0AD4 */ lwc1   $f6, 0xC($a1)
/* 0AD8 */ c.lt.s $f4, $f6
/* 0ADC */ nop
/* 0AE0 */ bc1f   .LB00
/* 0AE4 */ nop
/* 0AE8 */ lw     $at, GOT_ro($gp)
/* 0AEC */ lwc1   $f8, 0x24($a0)
/* 0AF0 */ lwc1   $f0, %lo(ro_C)($at)
/* 0AF4 */ add.s  $f10, $f8, $f0
/* 0AF8 */ b      .LB14
/* 0AFC */ swc1   $f10, 0x24($a0)
.LB00:
/* 0B00 */ lw     $at, GOT_ro($gp)
/* 0B04 */ lwc1   $f16, 0x24($a0)
/* 0B08 */ lwc1   $f0, %lo(ro_10)($at)
/* 0B0C */ sub.s  $f18, $f16, $f0
/* 0B10 */ swc1   $f18, 0x24($a0)
.LB14:
/* 0B14 */ lwc1   $f4, 0x10($a0)
/* 0B18 */ lwc1   $f6, 0x10($a1)
/* 0B1C */ lui    $at, 0x3F40
/* 0B20 */ c.lt.s $f4, $f6
/* 0B24 */ nop
/* 0B28 */ bc1fl  .LB4C
/* 0B2C */ lwc1   $f18, 0x28($a0)
/* 0B30 */ lui    $at, 0x3F80
/* 0B34 */ mtc1   $at, $f10
/* 0B38 */ lwc1   $f8, 0x28($a0)
/* 0B3C */ add.s  $f16, $f8, $f10
/* 0B40 */ b      .LB5C
/* 0B44 */ swc1   $f16, 0x28($a0)
/* 0B48 */ lwc1   $f18, 0x28($a0)
.LB4C:
/* 0B4C */ mtc1   $at, $f4
/* 0B50 */ nop
/* 0B54 */ sub.s  $f6, $f18, $f4
/* 0B58 */ swc1   $f6, 0x28($a0)
.LB5C:
/* 0B5C */ lwc1   $f8, 0x14($a0)
/* 0B60 */ lwc1   $f10, 0x14($a1)
/* 0B64 */ lui    $at, 0x41C8
/* 0B68 */ c.lt.s $f8, $f10
/* 0B6C */ mtc1   $at, $f10
/* 0B70 */ bc1fl  .LB8C
/* 0B74 */ lwc1   $f4, 0x2C($a0)
/* 0B78 */ lwc1   $f16, 0x2C($a0)
/* 0B7C */ add.s  $f18, $f16, $f0
/* 0B80 */ b      .LB94
/* 0B84 */ swc1   $f18, 0x2C($a0)
/* 0B88 */ lwc1   $f4, 0x2C($a0)
.LB8C:
/* 0B8C */ sub.s  $f6, $f4, $f0
/* 0B90 */ swc1   $f6, 0x2C($a0)
.LB94:
/* 0B94 */ lwc1   $f8, 0x1C($a1)
/* 0B98 */ c.lt.s $f8, $f10
/* 0B9C */ nop
/* 0BA0 */ bc1f   .LBC8
/* 0BA4 */ nop
/* 0BA8 */ lw     $at, GOT_ro($gp)
/* 0BAC */ lwc1   $f16, 0x28($a0)
/* 0BB0 */ lwc1   $f18, %lo(ro_14)($at)
/* 0BB4 */ lw     $at, GOT_ro($gp)
/* 0BB8 */ mul.s  $f4, $f16, $f18
/* 0BBC */ lwc1   $f6, %lo(ro_18)($at)
/* 0BC0 */ add.s  $f8, $f4, $f6
/* 0BC4 */ swc1   $f8, 0x28($a0)
.LBC8:
/* 0BC8 */ lw     $at, GOT_ro($gp)
/* 0BCC */ lwc1   $f10, 0x24($a0)
/* 0BD0 */ lwc1   $f18, 0x28($a0)
/* 0BD4 */ lwc1   $f2, %lo(ro_1C)($at)
/* 0BD8 */ lui    $at, 0x40C0
/* 0BDC */ mtc1   $at, $f12
/* 0BE0 */ mul.s  $f16, $f10, $f2
/* 0BE4 */ lw     $at, GOT_ro($gp)
/* 0BE8 */ lwc1   $f8, 0x2C($a0)
/* 0BEC */ swc1   $f16, 0x24($a0)
/* 0BF0 */ lwc1   $f4, %lo(ro_20)($at)
/* 0BF4 */ lwc1   $f0, 0x24($a0)
/* 0BF8 */ lui    $at, 0xC0C0
/* 0BFC */ mul.s  $f6, $f18, $f4
/* 0C00 */ c.lt.s $f12, $f0
/* 0C04 */ mul.s  $f10, $f8, $f2
/* 0C08 */ swc1   $f6, 0x28($a0)
/* 0C0C */ bc1f   .LC24
/* 0C10 */ swc1   $f10, 0x2C($a0)
/* 0C14 */ lui    $at, 0xC0C0
/* 0C18 */ mtc1   $at, $f2
/* 0C1C */ b      .LC40
/* 0C20 */ swc1   $f12, 0x24($a0)
.LC24:
/* 0C24 */ mtc1   $at, $f2
/* 0C28 */ nop
/* 0C2C */ c.lt.s $f0, $f2
/* 0C30 */ nop
/* 0C34 */ bc1fl  .LC44
/* 0C38 */ lwc1   $f14, 0x2C($a0)
/* 0C3C */ swc1   $f2, 0x24($a0)
.LC40:
/* 0C40 */ lwc1   $f14, 0x2C($a0)
.LC44:
/* 0C44 */ c.lt.s $f12, $f14
/* 0C48 */ nop
/* 0C4C */ bc1fl  .LC64
/* 0C50 */ c.lt.s $f14, $f2
/* 0C54 */ swc1   $f12, 0x2C($a0)
/* 0C58 */ b      .LC78
/* 0C5C */ lwc1   $f14, 0x2C($a0)
/* 0C60 */ c.lt.s $f14, $f2
.LC64:
/* 0C64 */ nop
/* 0C68 */ bc1f   .LC78
/* 0C6C */ nop
/* 0C70 */ swc1   $f2, 0x2C($a0)
/* 0C74 */ lwc1   $f14, 0x2C($a0)
.LC78:
/* 0C78 */ lw     $t9, GOT_arctan2Table($gp)
/* 0C7C */ lh     $t0, 0x0($a0)
/* 0C80 */ lwc1   $f12, 0x24($a0)
/* 0C84 */ sw     $a0, 0x28($sp)
/* 0C88 */ jalr   $t9
/* 0C8C */ sh     $t0, 0x26($sp)
/* 0C90 */ lw     $a0, 0x28($sp)
/* 0C94 */ lw     $gp, 0x18($sp)
/* 0C98 */ lh     $t0, 0x26($sp)
/* 0C9C */ sh     $v0, 0x0($a0)
/* 0CA0 */ lh     $t6, 0x0($a0)
/* 0CA4 */ lh     $v1, 0x4($a0)
/* 0CA8 */ lw     $a1, 0x24($a0)
/* 0CAC */ subu   $t0, $t6, $t0
/* 0CB0 */ sll    $t7, $t0, 16
/* 0CB4 */ sra    $t8, $t7, 16
/* 0CB8 */ subu   $t9, $v1, $t8
/* 0CBC */ sra    $t1, $t9, 2
/* 0CC0 */ addu   $t2, $v1, $t1
/* 0CC4 */ sh     $t2, 0x4($a0)
/* 0CC8 */ lw     $t9, GOT_objMove($gp)
/* 0CCC */ lw     $a2, 0x28($a0)
/* 0CD0 */ lw     $a3, 0x2C($a0)
/* 0CD4 */ jalr   $t9
/* 0CD8 */ nop
/* 0CDC */ lw     $gp, 0x18($sp)
/* 0CE0 */ lw     $ra, 0x1C($sp)
/* 0CE4 */ addiu  $sp, $sp, 0x28
/* 0CE8 */ jr     $ra
/* 0CEC */ nop

# state 1: flies to random points on a circle round its place; player in range: state 2
glabel VampireBat_stateCircle
/* 0CF0 */ lui    $gp, 0x0
/* 0CF4 */ ori    $gp, $gp, 0x0
/* 0CF8 */ nop
/* 0CFC */ addiu  $sp, $sp, -0x30
/* 0D00 */ sw     $ra, 0x1C($sp)
/* 0D04 */ sw     $gp, 0x18($sp)
/* 0D08 */ sw     $s0, 0x14($sp)
/* 0D0C */ sw     $a0, 0x30($sp)
/* 0D10 */ sw     $a1, 0x34($sp)
/* 0D14 */ sw     $a2, 0x38($sp)
/* 0D18 */ lw     $t6, 0x30($sp)
/* 0D1C */ lw     $t9, GOT_mathRnd($gp)
/* 0D20 */ addiu  $a0, $zero, -0x8000
/* 0D24 */ lw     $v0, 0xB8($t6)
/* 0D28 */ addiu  $a1, $zero, 0x7FFF
/* 0D2C */ lw     $s0, 0x3F4($v0)
/* 0D30 */ jalr   $t9
/* 0D34 */ sw     $v0, 0x2C($sp)
/* 0D38 */ lw     $t7, 0x2C($sp)
/* 0D3C */ sh     $v0, 0x26($sp)
/* 0D40 */ lw     $gp, 0x18($sp)
/* 0D44 */ lhu    $t8, 0x3E2($t7)
/* 0D48 */ lui    $at, 0x4F80
/* 0D4C */ mtc1   $t8, $f4
/* 0D50 */ bgez   $t8, .LD64
/* 0D54 */ cvt.s.w $f6, $f4
/* 0D58 */ mtc1   $at, $f8
/* 0D5C */ nop
/* 0D60 */ add.s  $f6, $f6, $f8
.LD64:
/* 0D64 */ lui    $at, 0x3F40
/* 0D68 */ mtc1   $at, $f10
/* 0D6C */ sll    $a0, $v0, 16
/* 0D70 */ sra    $t9, $a0, 16
/* 0D74 */ mul.s  $f16, $f6, $f10
/* 0D78 */ or     $a0, $t9, $zero
/* 0D7C */ lw     $t9, GOT_sinTable($gp)
/* 0D80 */ jalr   $t9
/* 0D84 */ swc1   $f16, 0x20($sp)
/* 0D88 */ lwc1   $f18, 0x20($sp)
/* 0D8C */ lwc1   $f8, 0x0($s0)
/* 0D90 */ lw     $gp, 0x18($sp)
/* 0D94 */ mul.s  $f4, $f0, $f18
/* 0D98 */ addiu  $a0, $zero, 0x1E
/* 0D9C */ addiu  $a1, $zero, 0x64
/* 0DA0 */ add.s  $f6, $f4, $f8
/* 0DA4 */ swc1   $f6, 0xC($s0)
/* 0DA8 */ lw     $t9, GOT_mathRnd($gp)
/* 0DAC */ jalr   $t9
/* 0DB0 */ nop
/* 0DB4 */ mtc1   $v0, $f10
/* 0DB8 */ lwc1   $f18, 0x4($s0)
/* 0DBC */ lw     $gp, 0x18($sp)
/* 0DC0 */ cvt.s.w $f16, $f10
/* 0DC4 */ add.s  $f4, $f16, $f18
/* 0DC8 */ swc1   $f4, 0x10($s0)
/* 0DCC */ lw     $t9, GOT_cosTable($gp)
/* 0DD0 */ lh     $a0, 0x26($sp)
/* 0DD4 */ jalr   $t9
/* 0DD8 */ nop
/* 0DDC */ lwc1   $f8, 0x20($sp)
/* 0DE0 */ lwc1   $f10, 0x8($s0)
/* 0DE4 */ lw     $gp, 0x18($sp)
/* 0DE8 */ mul.s  $f6, $f0, $f8
/* 0DEC */ or     $a1, $s0, $zero
/* 0DF0 */ lw     $t9, GOT_text($gp)
/* 0DF4 */ addiu  $t9, $t9, %lo(VampireBat_flyToPoint)
/* 0DF8 */ add.s  $f16, $f6, $f10
/* 0DFC */ swc1   $f16, 0x14($s0)
/* 0E00 */ jalr   $t9
/* 0E04 */ lw     $a0, 0x30($sp)
/* 0E08 */ lw     $t0, 0x2C($sp)
/* 0E0C */ addiu  $at, $zero, 0x1
/* 0E10 */ lw     $gp, 0x18($sp)
/* 0E14 */ lh     $t1, 0x3B6($t0)
/* 0E18 */ lw     $ra, 0x1C($sp)
/* 0E1C */ or     $v0, $zero, $zero
/* 0E20 */ bne    $t1, $at, .LE30
/* 0E24 */ nop
/* 0E28 */ b      .LE30
/* 0E2C */ addiu  $v0, $zero, 0x3
.LE30:
/* 0E30 */ lw     $s0, 0x14($sp)
/* 0E34 */ jr     $ra
/* 0E38 */ addiu  $sp, $sp, 0x30

# state 2: flies to a point 30 above its target; no target: state 1
glabel VampireBat_stateChase
/* 0E3C */ lui    $gp, 0x0
/* 0E40 */ ori    $gp, $gp, 0x0
/* 0E44 */ nop
/* 0E48 */ addiu  $sp, $sp, -0x20
/* 0E4C */ sw     $ra, 0x1C($sp)
/* 0E50 */ sw     $gp, 0x18($sp)
/* 0E54 */ sw     $a2, 0x28($sp)
/* 0E58 */ or     $a3, $a1, $zero
/* 0E5C */ lw     $v1, 0x2C8($a3)
/* 0E60 */ lw     $v0, 0xB8($a0)
/* 0E64 */ bnez   $v1, .LE74
/* 0E68 */ lw     $a2, 0x3F4($v0)
/* 0E6C */ b      .LEB8
/* 0E70 */ addiu  $v0, $zero, 0x2
.LE74:
/* 0E74 */ lwc1   $f4, 0xC($v1)
/* 0E78 */ lui    $at, 0x41F0
/* 0E7C */ mtc1   $at, $f8
/* 0E80 */ swc1   $f4, 0xC($a2)
/* 0E84 */ lw     $t6, 0x2C8($a3)
/* 0E88 */ lw     $t9, GOT_text($gp)
/* 0E8C */ or     $a1, $a2, $zero
/* 0E90 */ lwc1   $f6, 0x10($t6)
/* 0E94 */ addiu  $t9, $t9, %lo(VampireBat_flyToPoint)
/* 0E98 */ add.s  $f10, $f6, $f8
/* 0E9C */ swc1   $f10, 0x10($a2)
/* 0EA0 */ lw     $t7, 0x2C8($a3)
/* 0EA4 */ lwc1   $f16, 0x14($t7)
/* 0EA8 */ jalr   $t9
/* 0EAC */ swc1   $f16, 0x14($a2)
/* 0EB0 */ lw     $gp, 0x18($sp)
/* 0EB4 */ or     $v0, $zero, $zero
.LEB8:
/* 0EB8 */ lw     $ra, 0x1C($sp)
/* 0EBC */ addiu  $sp, $sp, 0x20
/* 0EC0 */ jr     $ra
/* 0EC4 */ nop

# state 3: falls tumbling; on the ground it tells all others and is deleted
glabel VampireBat_stateFall
/* 0EC8 */ lui    $gp, 0x0
/* 0ECC */ ori    $gp, $gp, 0x0
/* 0ED0 */ nop
/* 0ED4 */ addiu  $sp, $sp, -0x30
/* 0ED8 */ lw     $at, GOT_ro($gp)
/* 0EDC */ sw     $s0, 0x1C($sp)
/* 0EE0 */ or     $s0, $a0, $zero
/* 0EE4 */ sw     $ra, 0x24($sp)
/* 0EE8 */ sw     $gp, 0x20($sp)
/* 0EEC */ sw     $a1, 0x34($sp)
/* 0EF0 */ sw     $a2, 0x38($sp)
/* 0EF4 */ lwc1   $f0, %lo(ro_24)($at)
/* 0EF8 */ lwc1   $f4, 0x24($s0)
/* 0EFC */ lw     $v1, 0xB8($s0)
/* 0F00 */ lw     $at, GOT_ro($gp)
/* 0F04 */ mul.s  $f6, $f4, $f0
/* 0F08 */ lw     $v0, 0x3F4($v1)
/* 0F0C */ lwc1   $f8, 0x28($s0)
/* 0F10 */ or     $a0, $s0, $zero
/* 0F14 */ swc1   $f6, 0x24($s0)
/* 0F18 */ lwc1   $f10, %lo(ro_28)($at)
/* 0F1C */ lw     $at, GOT_ro($gp)
/* 0F20 */ lwc1   $f6, 0x2C($s0)
/* 0F24 */ sub.s  $f16, $f8, $f10
/* 0F28 */ lwc1   $f18, %lo(ro_2C)($at)
/* 0F2C */ mul.s  $f4, $f16, $f18
/* 0F30 */ nop
/* 0F34 */ mul.s  $f8, $f6, $f0
/* 0F38 */ swc1   $f4, 0x28($s0)
/* 0F3C */ swc1   $f8, 0x2C($s0)
/* 0F40 */ lw     $t6, 0x34($sp)
/* 0F44 */ lw     $t7, 0x0($t6)
/* 0F48 */ ori    $t8, $t7, 0x4000
/* 0F4C */ sw     $t8, 0x0($t6)
/* 0F50 */ lh     $t9, 0x0($s0)
/* 0F54 */ lh     $t0, 0x24($v0)
/* 0F58 */ lh     $t2, 0x2($s0)
/* 0F5C */ lh     $t5, 0x4($s0)
/* 0F60 */ addu   $t1, $t9, $t0
/* 0F64 */ sh     $t1, 0x0($s0)
/* 0F68 */ lh     $t3, 0x22($v0)
/* 0F6C */ lw     $a3, 0x2C($s0)
/* 0F70 */ lw     $a2, 0x28($s0)
/* 0F74 */ addu   $t4, $t2, $t3
/* 0F78 */ sh     $t4, 0x2($s0)
/* 0F7C */ lh     $t7, 0x26($v0)
/* 0F80 */ lw     $a1, 0x24($s0)
/* 0F84 */ addu   $t8, $t5, $t7
/* 0F88 */ sh     $t8, 0x4($s0)
/* 0F8C */ lw     $t9, GOT_objMove($gp)
/* 0F90 */ sw     $v0, 0x28($sp)
/* 0F94 */ jalr   $t9
/* 0F98 */ nop
/* 0F9C */ lw     $v0, 0x28($sp)
/* 0FA0 */ mtc1   $zero, $f10
/* 0FA4 */ lw     $gp, 0x20($sp)
/* 0FA8 */ lwc1   $f16, 0x1C($v0)
/* 0FAC */ or     $a0, $zero, $zero
/* 0FB0 */ addiu  $a1, $zero, 0x3
/* 0FB4 */ c.le.s $f16, $f10
/* 0FB8 */ or     $v0, $zero, $zero
/* 0FBC */ bc1f   .LFF8
/* 0FC0 */ nop
/* 0FC4 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0FC8 */ or     $a2, $s0, $zero
/* 0FCC */ lui    $a3, 0xE
/* 0FD0 */ jalr   $t9
/* 0FD4 */ sw     $s0, 0x10($sp)
/* 0FD8 */ lw     $gp, 0x20($sp)
/* 0FDC */ or     $a0, $s0, $zero
/* 0FE0 */ lw     $t9, GOT_objFreeObject($gp)
/* 0FE4 */ jalr   $t9
/* 0FE8 */ nop
/* 0FEC */ lw     $gp, 0x20($sp)
/* 0FF0 */ b      .LFF8
/* 0FF4 */ addiu  $v0, $zero, 0x5
.LFF8:
/* 0FF8 */ lw     $ra, 0x24($sp)
/* 0FFC */ lw     $s0, 0x1C($sp)
/* 1000 */ addiu  $sp, $sp, 0x30
/* 1004 */ jr     $ra
/* 1008 */ nop

# state 4: drops the item and particles, mode 0
glabel VampireBat_stateDead
/* 100C */ lui    $gp, 0x0
/* 1010 */ ori    $gp, $gp, 0x0
/* 1014 */ nop
/* 1018 */ addiu  $sp, $sp, -0x30
/* 101C */ sw     $ra, 0x24($sp)
/* 1020 */ sw     $gp, 0x20($sp)
/* 1024 */ sw     $a1, 0x34($sp)
/* 1028 */ sw     $a2, 0x38($sp)
/* 102C */ lw     $t6, 0x34($sp)
/* 1030 */ lw     $v0, 0xB8($a0)
/* 1034 */ lb     $t7, 0x273($t6)
/* 1038 */ beql   $t7, $zero, .L10AC
/* 103C */ or     $v0, $zero, $zero
/* 1040 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 1044 */ lh     $a1, 0x3E0($v0)
/* 1048 */ sw     $a0, 0x30($sp)
/* 104C */ lw     $t8, 0x0($t8)
/* 1050 */ sw     $v0, 0x2C($sp)
/* 1054 */ addiu  $a2, $zero, -0x1
/* 1058 */ lw     $t9, 0x0($t8)
/* 105C */ or     $a3, $zero, $zero
/* 1060 */ lw     $t9, 0x4C($t9)  # gDLL_baddiecontrol[18]
/* 1064 */ jalr   $t9
/* 1068 */ nop
/* 106C */ lw     $gp, 0x20($sp)
/* 1070 */ sw     $zero, 0x10($sp)
/* 1074 */ lw     $a0, 0x30($sp)
/* 1078 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 107C */ lw     $a1, 0x34($sp)
/* 1080 */ addiu  $a2, $zero, 0x3C
/* 1084 */ lw     $t0, 0x0($t0)
/* 1088 */ addiu  $a3, $zero, 0xA
/* 108C */ lw     $t1, 0x0($t0)
/* 1090 */ lw     $t9, 0x58($t1)  # gDLL_objfsa[21]
/* 1094 */ jalr   $t9
/* 1098 */ nop
/* 109C */ lw     $t2, 0x2C($sp)
/* 10A0 */ lw     $gp, 0x20($sp)
/* 10A4 */ sb     $zero, 0x3B4($t2)
/* 10A8 */ or     $v0, $zero, $zero
.L10AC:
/* 10AC */ lw     $ra, 0x24($sp)
/* 10B0 */ addiu  $sp, $sp, 0x30
/* 10B4 */ jr     $ra
/* 10B8 */ nop
/* 10BC */ nop

dll_rodata
ro_0:
    .word 0xBD23D70A  # -0.04f
ro_4:
    .word 0x3DA3D70A  # 0.08f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0x3F99999A  # 1.2f
ro_10:
    .word 0x3F99999A  # 1.2f
ro_14:
    .word 0x3F666666  # 0.9f
ro_18:
    .word 0x3DCCCCCD  # 0.1f
ro_1C:
    .word 0x3F7C28F6  # 0.985f
ro_20:
    .word 0x3F71EB85  # 0.945f
ro_24:
    .word 0x3F7C28F6  # 0.985f
ro_28:
    .word 0x3ECCCCCD  # 0.4f
ro_2C:
    .word 0x3F71EB85  # 0.945f

dll_data
data_0:
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
    .word 0x00000001
data_70:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
data_8C:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x18
