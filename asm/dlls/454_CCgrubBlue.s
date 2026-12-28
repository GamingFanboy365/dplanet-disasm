# DLL 454 (id 0x80F5): CCgrubBlue (objects: CCgrubBlue, CCgrubRed)
# text 0x11A0, rodata 0xD0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCgrubBlue_ctor
dll_dtor   CCgrubBlue_dtor
dll_export CCgrubBlue_setup  # 0
dll_export CCgrubBlue_control  # 1
dll_export CCgrubBlue_update  # 2
dll_export CCgrubBlue_print  # 3
dll_export CCgrubBlue_free  # 4
dll_export CCgrubBlue_getModelFlags  # 5
dll_export CCgrubBlue_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_curves, 0x10
got_import gDLL_walkgroups, 0x14
got_import curveMoveAdvance, 0x18
got_import objAllocMessages, 0x1C
got_import objPopMessage, 0x20
got_import objGetPlayer, 0x24
got_import bitTableIncrement, 0x28
got_import gDLL_hud, 0x2C
got_import objGetHit, 0x30
got_import objSetAnim, 0x34
got_import mathRnd, 0x38
got_import arctan2f, 0x3C
got_import D_8008C958, 0x40
got_import objAdvanceAnim, 0x44
got_import objSendMessage, 0x48
got_import objDrawModel, 0x4C
got_import sqrtf, 0x50
got_import objCalcAnimSpeed, 0x54
got_import vec3fDistanceSquaredXZ, 0x58
dll_gp_relocs
    .word CCgrubBlue_setup
    .word CCgrubBlue_control
    .word CCgrubBlue_startCrawl
    .word CCgrubBlue_print
    .word CCgrubBlue_keepCurveAhead
    .word CCgrubBlue_moveTowards
    .word CCgrubBlue_stateCrawl
    .word CCgrubBlue_crawlTimed
dll_data_relocs
dll_got_end

dll_text

glabel CCgrubBlue_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCgrubBlue_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCgrubBlue_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s2, 0x24($sp)
/* 003C */ sw     $s1, 0x20($sp)
/* 0040 */ sw     $a2, 0x48($sp)
/* 0044 */ lw     $t6, 0x14($a1)
/* 0048 */ addiu  $t0, $zero, -0x1
/* 004C */ beql   $t6, $zero, .L200
/* 0050 */ lw     $ra, 0x2C($sp)
/* 0054 */ lbu    $v0, 0x18($a1)
/* 0058 */ lbu    $t7, 0x19($a1)
/* 005C */ slt    $at, $t7, $v0
/* 0060 */ beql   $at, $zero, .L70
/* 0064 */ lw     $t8, 0xB8($s0)
/* 0068 */ sb     $v0, 0x19($a1)
/* 006C */ lw     $t8, 0xB8($s0)
.L70:
/* 0070 */ lw     $s2, GOT_gDLL_curves($gp)
/* 0074 */ addiu  $t9, $zero, -0x1
/* 0078 */ sw     $t8, 0x3C($sp)
/* 007C */ lw     $t1, 0x0($s2)
/* 0080 */ lw     $a2, 0x14($s0)
/* 0084 */ lwc1   $f14, 0x10($s0)
/* 0088 */ lwc1   $f12, 0xC($s0)
/* 008C */ sw     $t0, 0x14($sp)
/* 0090 */ sw     $t9, 0x10($sp)
/* 0094 */ lw     $t2, 0x0($t1)
/* 0098 */ or     $a3, $zero, $zero
/* 009C */ lw     $t9, 0x14($t2)  # gDLL_curves[4]
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $t3, 0x0($s2)
/* 00AC */ lw     $gp, 0x28($sp)
/* 00B0 */ or     $a0, $v0, $zero
/* 00B4 */ lw     $t4, 0x0($t3)
/* 00B8 */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 00BC */ jalr   $t9
/* 00C0 */ nop
/* 00C4 */ lw     $t5, 0x0($s2)
/* 00C8 */ lw     $gp, 0x28($sp)
/* 00CC */ or     $s1, $v0, $zero
/* 00D0 */ lw     $t6, 0x0($t5)
/* 00D4 */ or     $a0, $v0, $zero
/* 00D8 */ addiu  $a1, $zero, -0x1
/* 00DC */ lw     $t9, 0x54($t6)  # gDLL_curves[20]
/* 00E0 */ jalr   $t9
/* 00E4 */ nop
/* 00E8 */ lw     $t7, 0x0($s2)
/* 00EC */ lw     $gp, 0x28($sp)
/* 00F0 */ or     $a0, $v0, $zero
/* 00F4 */ lw     $t8, 0x0($t7)
/* 00F8 */ lw     $t9, 0x1C($t8)  # gDLL_curves[6]
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $t0, 0x0($s2)
/* 0108 */ sw     $v0, 0x34($sp)
/* 010C */ lw     $gp, 0x28($sp)
/* 0110 */ lw     $t1, 0x0($t0)
/* 0114 */ or     $a0, $v0, $zero
/* 0118 */ addiu  $a1, $zero, -0x1
/* 011C */ lw     $t9, 0x54($t1)  # gDLL_curves[20]
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $t2, 0x0($s2)
/* 012C */ lw     $gp, 0x28($sp)
/* 0130 */ or     $a0, $v0, $zero
/* 0134 */ lw     $t3, 0x0($t2)
/* 0138 */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x28($sp)
/* 0148 */ lw     $a0, 0x3C($sp)
/* 014C */ or     $a1, $s1, $zero
/* 0150 */ lw     $t4, GOT_gDLL_walkgroups($gp)
/* 0154 */ lw     $a2, 0x34($sp)
/* 0158 */ or     $a3, $v0, $zero
/* 015C */ lw     $t4, 0x0($t4)
/* 0160 */ lw     $t5, 0x0($t4)
/* 0164 */ lw     $t9, 0x24($t5)  # gDLL_walkgroups[8]
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x28($sp)
/* 0174 */ lui    $a2, 0x3E4C
/* 0178 */ ori    $a2, $a2, 0xCCCD
/* 017C */ lw     $t9, GOT_text($gp)
/* 0180 */ or     $a0, $s0, $zero
/* 0184 */ lw     $a1, 0x3C($sp)
/* 0188 */ addiu  $t9, $t9, %lo(CCgrubBlue_startCrawl)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ lui    $a1, 0x3DCC
/* 019C */ ori    $a1, $a1, 0xCCCD
/* 01A0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 01A4 */ lw     $a0, 0x3C($sp)
/* 01A8 */ jalr   $t9
/* 01AC */ nop
/* 01B0 */ lwc1   $f4, 0x8($s1)
/* 01B4 */ lw     $gp, 0x28($sp)
/* 01B8 */ lw     $v1, 0x64($s0)
/* 01BC */ swc1   $f4, 0xC($s0)
/* 01C0 */ lwc1   $f6, 0xC($s1)
/* 01C4 */ lui    $at, 0x2
/* 01C8 */ ori    $at, $at, 0x200
/* 01CC */ swc1   $f6, 0x10($s0)
/* 01D0 */ lwc1   $f8, 0x10($s1)
/* 01D4 */ or     $a0, $s0, $zero
/* 01D8 */ addiu  $a1, $zero, 0x1
/* 01DC */ swc1   $f8, 0x14($s0)
/* 01E0 */ lw     $t6, 0x30($v1)
/* 01E4 */ or     $t7, $t6, $at
/* 01E8 */ sw     $t7, 0x30($v1)
/* 01EC */ lw     $t9, GOT_objAllocMessages($gp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x28($sp)
/* 01FC */ lw     $ra, 0x2C($sp)
.L200:
/* 0200 */ lw     $s0, 0x1C($sp)
/* 0204 */ lw     $s1, 0x20($sp)
/* 0208 */ lw     $s2, 0x24($sp)
/* 020C */ jr     $ra
/* 0210 */ addiu  $sp, $sp, 0x40

# export 1
glabel CCgrubBlue_control
/* 0214 */ lui    $gp, 0x0
/* 0218 */ ori    $gp, $gp, 0x0
/* 021C */ nop
/* 0220 */ addiu  $sp, $sp, -0x70
/* 0224 */ sw     $s1, 0x1C($sp)
/* 0228 */ or     $s1, $a0, $zero
/* 022C */ sw     $ra, 0x24($sp)
/* 0230 */ sw     $gp, 0x20($sp)
/* 0234 */ sw     $s0, 0x18($sp)
/* 0238 */ addiu  $t6, $zero, -0x1
/* 023C */ lw     $t9, GOT_objPopMessage($gp)
/* 0240 */ sw     $t6, 0x60($sp)
/* 0244 */ lw     $t7, 0x4C($s1)
/* 0248 */ lw     $s0, 0xB8($s1)
/* 024C */ or     $a0, $s1, $zero
/* 0250 */ addiu  $a1, $sp, 0x5C
/* 0254 */ or     $a2, $zero, $zero
/* 0258 */ or     $a3, $zero, $zero
/* 025C */ jalr   $t9
/* 0260 */ sw     $t7, 0x68($sp)
/* 0264 */ beqz   $v0, .L360
/* 0268 */ lw     $gp, 0x20($sp)
.L26C:
/* 026C */ lw     $t8, 0x5C($sp)
/* 0270 */ lui    $at, 0x7
/* 0274 */ ori    $at, $at, 0xB
/* 0278 */ bne    $t8, $at, .L340
/* 027C */ nop
/* 0280 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0284 */ jalr   $t9
/* 0288 */ nop
/* 028C */ lw     $t9, 0x68($v0)
/* 0290 */ lw     $gp, 0x20($sp)
/* 0294 */ or     $a0, $v0, $zero
/* 0298 */ lw     $t0, 0x0($t9)
/* 029C */ addiu  $a1, $zero, 0x10
/* 02A0 */ lw     $t9, 0x10C($t0)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ sw     $v0, 0x54($sp)
/* 02B0 */ lw     $t1, 0x68($v0)
/* 02B4 */ lw     $gp, 0x20($sp)
/* 02B8 */ or     $a0, $v0, $zero
/* 02BC */ lw     $t2, 0x0($t1)
/* 02C0 */ lw     $t9, 0x20($t2)
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ lw     $gp, 0x20($sp)
/* 02D0 */ beqz   $v0, .L2FC
/* 02D4 */ lw     $a2, 0x54($sp)
/* 02D8 */ lw     $t3, 0x68($a2)
/* 02DC */ or     $a0, $a2, $zero
/* 02E0 */ addiu  $a1, $zero, 0x8
/* 02E4 */ lw     $t4, 0x0($t3)
/* 02E8 */ lw     $t9, 0x30($t4)
/* 02EC */ jalr   $t9
/* 02F0 */ nop
/* 02F4 */ b      .L338
/* 02F8 */ lw     $gp, 0x20($sp)
.L2FC:
/* 02FC */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0300 */ addiu  $a0, $zero, 0x23
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x20($sp)
/* 0310 */ addiu  $a0, $zero, 0x23
/* 0314 */ addiu  $a1, $zero, 0x12C
/* 0318 */ lw     $t5, GOT_gDLL_hud($gp)
/* 031C */ or     $a2, $v0, $zero
/* 0320 */ lw     $t5, 0x0($t5)
/* 0324 */ lw     $t6, 0x0($t5)
/* 0328 */ lw     $t9, 0x48($t6)  # gDLL_hud[17]
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ lw     $gp, 0x20($sp)
.L338:
/* 0338 */ addiu  $t7, $zero, 0xA
/* 033C */ sb     $t7, 0x109($s0)
.L340:
/* 0340 */ lw     $t9, GOT_objPopMessage($gp)
/* 0344 */ or     $a0, $s1, $zero
/* 0348 */ addiu  $a1, $sp, 0x5C
/* 034C */ or     $a2, $zero, $zero
/* 0350 */ jalr   $t9
/* 0354 */ or     $a3, $zero, $zero
/* 0358 */ bnez   $v0, .L26C
/* 035C */ lw     $gp, 0x20($sp)
.L360:
/* 0360 */ lw     $t9, GOT_objGetHit($gp)
/* 0364 */ or     $a0, $s1, $zero
/* 0368 */ or     $a1, $zero, $zero
/* 036C */ or     $a2, $zero, $zero
/* 0370 */ jalr   $t9
/* 0374 */ or     $a3, $zero, $zero
/* 0378 */ beqz   $v0, .L3B8
/* 037C */ lw     $gp, 0x20($sp)
/* 0380 */ lbu    $t8, 0x109($s0)
/* 0384 */ or     $a0, $s1, $zero
/* 0388 */ beql   $t8, $zero, .L3BC
/* 038C */ lw     $v0, 0x80($s0)
/* 0390 */ lw     $t9, GOT_objSetAnim($gp)
/* 0394 */ or     $a1, $zero, $zero
/* 0398 */ addiu  $a2, $zero, 0x0
/* 039C */ jalr   $t9
/* 03A0 */ or     $a3, $zero, $zero
/* 03A4 */ lw     $gp, 0x20($sp)
/* 03A8 */ lw     $at, GOT_ro($gp)
/* 03AC */ lwc1   $f4, %lo(ro_54)($at)
/* 03B0 */ sb     $zero, 0x109($s0)
/* 03B4 */ swc1   $f4, 0x110($s0)
.L3B8:
/* 03B8 */ lw     $v0, 0x80($s0)
.L3BC:
/* 03BC */ bnez   $v0, .L3FC
/* 03C0 */ nop
/* 03C4 */ lw     $t0, 0x10($s0)
/* 03C8 */ beqz   $t0, .L3FC
/* 03CC */ nop
/* 03D0 */ lw     $t1, GOT_gDLL_curves($gp)
/* 03D4 */ lw     $a0, 0xA4($s0)
/* 03D8 */ addiu  $a1, $zero, -0x1
/* 03DC */ lw     $t1, 0x0($t1)
/* 03E0 */ lw     $t2, 0x0($t1)
/* 03E4 */ lw     $t9, 0x54($t2)  # gDLL_curves[20]
/* 03E8 */ jalr   $t9
/* 03EC */ nop
/* 03F0 */ lw     $gp, 0x20($sp)
/* 03F4 */ b      .L438
/* 03F8 */ sw     $v0, 0x60($sp)
.L3FC:
/* 03FC */ beql   $v0, $zero, .L43C
/* 0400 */ lw     $a0, 0x60($sp)
/* 0404 */ lw     $t3, 0x10($s0)
/* 0408 */ bnel   $t3, $zero, .L43C
/* 040C */ lw     $a0, 0x60($sp)
/* 0410 */ lw     $t4, GOT_gDLL_curves($gp)
/* 0414 */ lw     $a0, 0xA4($s0)
/* 0418 */ addiu  $a1, $zero, -0x1
/* 041C */ lw     $t4, 0x0($t4)
/* 0420 */ lw     $t5, 0x0($t4)
/* 0424 */ lw     $t9, 0x60($t5)  # gDLL_curves[23]
/* 0428 */ jalr   $t9
/* 042C */ nop
/* 0430 */ lw     $gp, 0x20($sp)
/* 0434 */ sw     $v0, 0x60($sp)
.L438:
/* 0438 */ lw     $a0, 0x60($sp)
.L43C:
/* 043C */ bltzl  $a0, .L488
/* 0440 */ lbu    $t1, 0x109($s0)
/* 0444 */ lw     $t6, GOT_gDLL_curves($gp)
/* 0448 */ lw     $t6, 0x0($t6)
/* 044C */ lw     $t7, 0x0($t6)
/* 0450 */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x20($sp)
/* 0460 */ or     $a0, $s0, $zero
/* 0464 */ or     $a1, $v0, $zero
/* 0468 */ lw     $t8, GOT_gDLL_walkgroups($gp)
/* 046C */ lw     $t8, 0x0($t8)
/* 0470 */ lw     $t0, 0x0($t8)
/* 0474 */ lw     $t9, 0x28($t0)  # gDLL_walkgroups[9]
/* 0478 */ jalr   $t9
/* 047C */ nop
/* 0480 */ lw     $gp, 0x20($sp)
/* 0484 */ lbu    $t1, 0x109($s0)
.L488:
/* 0488 */ sltiu  $at, $t1, 0xB
/* 048C */ beqz   $at, .L998
/* 0490 */ nop
/* 0494 */ lw     $at, GOT_ro($gp)
/* 0498 */ sll    $t1, $t1, 2
/* 049C */ addu   $at, $at, $t1
/* 04A0 */ lw     $t1, %lo(jtbl_58)($at)
/* 04A4 */ addu   $t1, $t1, $gp
/* 04A8 */ jr     $t1
/* 04AC */ nop
.L4B0:
/* 04B0 */ lw     $t9, GOT_text($gp)
/* 04B4 */ or     $a0, $s1, $zero
/* 04B8 */ or     $a1, $s0, $zero
/* 04BC */ addiu  $t9, $t9, %lo(CCgrubBlue_stateCrawl)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ b      .L998
/* 04CC */ lw     $gp, 0x20($sp)
.L4D0:
/* 04D0 */ lw     $at, GOT_ro($gp)
/* 04D4 */ lwc1   $f6, 0x98($s1)
/* 04D8 */ lw     $v0, 0x68($sp)
/* 04DC */ lwc1   $f8, %lo(ro_84)($at)
/* 04E0 */ c.le.s $f8, $f6
/* 04E4 */ nop
/* 04E8 */ bc1f   .L998
/* 04EC */ nop
/* 04F0 */ lw     $t9, GOT_mathRnd($gp)
/* 04F4 */ lbu    $a0, 0x18($v0)
/* 04F8 */ lbu    $a1, 0x19($v0)
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ mtc1   $v0, $f10
/* 0508 */ lui    $at, 0x42C8
/* 050C */ mtc1   $at, $f18
/* 0510 */ cvt.s.w $f16, $f10
/* 0514 */ lw     $gp, 0x20($sp)
/* 0518 */ or     $a0, $s1, $zero
/* 051C */ addiu  $a1, $zero, 0x5
/* 0520 */ lw     $at, GOT_ro($gp)
/* 0524 */ addiu  $a2, $zero, 0x0
/* 0528 */ div.s  $f4, $f16, $f18
/* 052C */ or     $a3, $zero, $zero
/* 0530 */ swc1   $f4, 0x10C($s0)
/* 0534 */ lwc1   $f6, %lo(ro_88)($at)
/* 0538 */ swc1   $f6, 0x110($s0)
/* 053C */ lw     $t9, GOT_objSetAnim($gp)
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $gp, 0x20($sp)
/* 054C */ addiu  $t2, $zero, 0x4
/* 0550 */ b      .L998
/* 0554 */ sb     $t2, 0x109($s0)
.L558:
/* 0558 */ lw     $at, GOT_ro($gp)
/* 055C */ lwc1   $f2, 0x98($s1)
/* 0560 */ lwc1   $f8, %lo(ro_8C)($at)
/* 0564 */ c.lt.s $f8, $f2
/* 0568 */ nop
/* 056C */ bc1f   .L998
/* 0570 */ nop
/* 0574 */ lw     $at, GOT_ro($gp)
/* 0578 */ lw     $t3, 0x68($sp)
/* 057C */ lwc1   $f10, %lo(ro_90)($at)
/* 0580 */ c.le.s $f10, $f2
/* 0584 */ nop
/* 0588 */ bc1f   .L5FC
/* 058C */ nop
/* 0590 */ lbu    $t4, 0x19($t3)
/* 0594 */ or     $a0, $s1, $zero
/* 0598 */ or     $a1, $s0, $zero
/* 059C */ mtc1   $t4, $f16
/* 05A0 */ lui    $at, 0x4F80
/* 05A4 */ bgez   $t4, .L5B8
/* 05A8 */ cvt.s.w $f18, $f16
/* 05AC */ mtc1   $at, $f4
/* 05B0 */ nop
/* 05B4 */ add.s  $f18, $f18, $f4
.L5B8:
/* 05B8 */ lui    $at, 0x4248
/* 05BC */ mtc1   $at, $f6
/* 05C0 */ lw     $t9, GOT_text($gp)
/* 05C4 */ div.s  $f8, $f18, $f6
/* 05C8 */ addiu  $t9, $t9, %lo(CCgrubBlue_startCrawl)
/* 05CC */ mfc1   $a2, $f8
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ lw     $gp, 0x20($sp)
/* 05DC */ or     $a0, $s1, $zero
/* 05E0 */ or     $a1, $s0, $zero
/* 05E4 */ lw     $t9, GOT_text($gp)
/* 05E8 */ addiu  $t9, $t9, %lo(CCgrubBlue_stateCrawl)
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ b      .L998
/* 05F8 */ lw     $gp, 0x20($sp)
.L5FC:
/* 05FC */ lw     $at, GOT_ro($gp)
/* 0600 */ lwc1   $f10, %lo(ro_94)($at)
/* 0604 */ lui    $at, 0x3F00
/* 0608 */ c.lt.s $f10, $f2
/* 060C */ nop
/* 0610 */ bc1fl  .L628
/* 0614 */ mtc1   $at, $f16
/* 0618 */ lh     $t5, 0x13C($s0)
/* 061C */ b      .L998
/* 0620 */ sh     $t5, 0x0($s1)
/* 0624 */ mtc1   $at, $f16
.L628:
/* 0628 */ nop
/* 062C */ c.lt.s $f16, $f2
/* 0630 */ nop
/* 0634 */ bc1f   .L784
/* 0638 */ nop
/* 063C */ lh     $a1, 0x13C($s0)
/* 0640 */ lh     $a0, 0x13E($s0)
/* 0644 */ ori    $at, $zero, 0x8001
/* 0648 */ subu   $v1, $a1, $a0
/* 064C */ sll    $t7, $v1, 16
/* 0650 */ sra    $t8, $t7, 16
/* 0654 */ slt    $at, $t8, $at
/* 0658 */ bnez   $at, .L674
/* 065C */ or     $v1, $t8, $zero
/* 0660 */ lui    $at, 0xFFFF
/* 0664 */ ori    $at, $at, 0x1
/* 0668 */ addu   $v1, $t8, $at
/* 066C */ sll    $t0, $v1, 16
/* 0670 */ sra    $v1, $t0, 16
.L674:
/* 0674 */ slti   $at, $v1, -0x8000
/* 0678 */ beqz   $at, .L68C
/* 067C */ ori    $at, $zero, 0xFFFF
/* 0680 */ addu   $v1, $v1, $at
/* 0684 */ sll    $t1, $v1, 16
/* 0688 */ sra    $v1, $t1, 16
.L68C:
/* 068C */ bltz   $v1, .L69C
/* 0690 */ negu   $v0, $v1
/* 0694 */ b      .L69C
/* 0698 */ or     $v0, $v1, $zero
.L69C:
/* 069C */ slti   $at, $v0, 0x4000
/* 06A0 */ beql   $at, $zero, .L748
/* 06A4 */ lui    $at, 0x3F00
/* 06A8 */ lw     $t4, 0x80($s0)
/* 06AC */ ori    $at, $zero, 0x8000
/* 06B0 */ addu   $t3, $a1, $at
/* 06B4 */ beqz   $t4, .L6CC
/* 06B8 */ sh     $t3, 0x13C($s0)
/* 06BC */ lui    $at, 0x4120
/* 06C0 */ mtc1   $at, $f0
/* 06C4 */ b      .L6D8
/* 06C8 */ nop
.L6CC:
/* 06CC */ lui    $at, 0xC120
/* 06D0 */ mtc1   $at, $f0
/* 06D4 */ nop
.L6D8:
/* 06D8 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 06DC */ mfc1   $a1, $f0
/* 06E0 */ or     $a0, $s0, $zero
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lh     $a0, 0x13E($s0)
/* 06F0 */ lh     $t5, 0x13C($s0)
/* 06F4 */ ori    $at, $zero, 0x8001
/* 06F8 */ lw     $gp, 0x20($sp)
/* 06FC */ subu   $v1, $t5, $a0
/* 0700 */ sll    $t7, $v1, 16
/* 0704 */ sra    $t8, $t7, 16
/* 0708 */ slt    $at, $t8, $at
/* 070C */ bnez   $at, .L728
/* 0710 */ or     $v1, $t8, $zero
/* 0714 */ lui    $at, 0xFFFF
/* 0718 */ ori    $at, $at, 0x1
/* 071C */ addu   $v1, $t8, $at
/* 0720 */ sll    $t0, $v1, 16
/* 0724 */ sra    $v1, $t0, 16
.L728:
/* 0728 */ slti   $at, $v1, -0x8000
/* 072C */ beqz   $at, .L740
/* 0730 */ ori    $at, $zero, 0xFFFF
/* 0734 */ addu   $v1, $v1, $at
/* 0738 */ sll    $t1, $v1, 16
/* 073C */ sra    $v1, $t1, 16
.L740:
/* 0740 */ lwc1   $f2, 0x98($s1)
/* 0744 */ lui    $at, 0x3F00
.L748:
/* 0748 */ mtc1   $at, $f4
/* 074C */ lw     $at, GOT_ro($gp)
/* 0750 */ mtc1   $v1, $f16
/* 0754 */ sub.s  $f18, $f2, $f4
/* 0758 */ lwc1   $f6, %lo(ro_98)($at)
/* 075C */ mtc1   $a0, $f8
/* 0760 */ cvt.s.w $f4, $f16
/* 0764 */ div.s  $f0, $f18, $f6
/* 0768 */ cvt.s.w $f10, $f8
/* 076C */ mul.s  $f18, $f0, $f4
/* 0770 */ add.s  $f6, $f10, $f18
/* 0774 */ trunc.w.s $f8, $f6
/* 0778 */ mfc1   $t4, $f8
/* 077C */ b      .L998
/* 0780 */ sh     $t4, 0x0($s1)
.L784:
/* 0784 */ lw     $at, GOT_ro($gp)
/* 0788 */ lwc1   $f16, %lo(ro_9C)($at)
/* 078C */ c.lt.s $f16, $f2
/* 0790 */ nop
/* 0794 */ bc1fl  .L7C0
/* 0798 */ lh     $a1, 0x13C($s0)
/* 079C */ lh     $t5, 0x13E($s0)
/* 07A0 */ addiu  $t7, $zero, 0x1
/* 07A4 */ sh     $t5, 0x0($s1)
/* 07A8 */ lbu    $t6, 0x10A($s0)
/* 07AC */ bnez   $t6, .L998
/* 07B0 */ nop
/* 07B4 */ b      .L998
/* 07B8 */ sb     $t7, 0x10A($s0)
/* 07BC */ lh     $a1, 0x13C($s0)
.L7C0:
/* 07C0 */ lh     $a0, 0x13E($s0)
/* 07C4 */ bnel   $a1, $a0, .L82C
/* 07C8 */ subu   $v1, $a1, $a0
/* 07CC */ lw     $t9, GOT_objGetPlayer($gp)
/* 07D0 */ jalr   $t9
/* 07D4 */ nop
/* 07D8 */ lwc1   $f4, 0xC($v0)
/* 07DC */ lwc1   $f10, 0xC($s1)
/* 07E0 */ lw     $gp, 0x20($sp)
/* 07E4 */ sub.s  $f18, $f4, $f10
/* 07E8 */ lw     $t9, GOT_arctan2f($gp)
/* 07EC */ swc1   $f18, 0x40($sp)
/* 07F0 */ lwc1   $f8, 0x14($s1)
/* 07F4 */ lwc1   $f6, 0x14($v0)
/* 07F8 */ lwc1   $f12, 0x40($sp)
/* 07FC */ sub.s  $f16, $f6, $f8
/* 0800 */ neg.s  $f12, $f12
/* 0804 */ swc1   $f16, 0x44($sp)
/* 0808 */ lwc1   $f14, 0x44($sp)
/* 080C */ jalr   $t9
/* 0810 */ neg.s  $f14, $f14
/* 0814 */ lw     $gp, 0x20($sp)
/* 0818 */ sh     $v0, 0x13E($s0)
/* 081C */ lh     $a0, 0x13E($s0)
/* 0820 */ lwc1   $f2, 0x98($s1)
/* 0824 */ lh     $a1, 0x13C($s0)
/* 0828 */ subu   $v1, $a1, $a0
.L82C:
/* 082C */ sll    $t0, $v1, 16
/* 0830 */ sra    $t9, $t0, 16
/* 0834 */ ori    $at, $zero, 0x8001
/* 0838 */ slt    $at, $t9, $at
/* 083C */ bnez   $at, .L858
/* 0840 */ or     $v1, $t9, $zero
/* 0844 */ lui    $at, 0xFFFF
/* 0848 */ ori    $at, $at, 0x1
/* 084C */ addu   $v1, $t9, $at
/* 0850 */ sll    $t1, $v1, 16
/* 0854 */ sra    $v1, $t1, 16
.L858:
/* 0858 */ mtc1   $a1, $f6
/* 085C */ slti   $at, $v1, -0x8000
/* 0860 */ beqz   $at, .L878
/* 0864 */ cvt.s.w $f8, $f6
/* 0868 */ ori    $at, $zero, 0xFFFF
/* 086C */ addu   $v1, $v1, $at
/* 0870 */ sll    $t3, $v1, 16
/* 0874 */ sra    $v1, $t3, 16
.L878:
/* 0878 */ lw     $at, GOT_ro($gp)
/* 087C */ mtc1   $v1, $f16
/* 0880 */ lwc1   $f4, %lo(ro_A0)($at)
/* 0884 */ lw     $at, GOT_ro($gp)
/* 0888 */ sub.s  $f10, $f2, $f4
/* 088C */ lwc1   $f18, %lo(ro_A4)($at)
/* 0890 */ cvt.s.w $f4, $f16
/* 0894 */ div.s  $f0, $f10, $f18
/* 0898 */ mul.s  $f10, $f0, $f4
/* 089C */ sub.s  $f18, $f8, $f10
/* 08A0 */ trunc.w.s $f6, $f18
/* 08A4 */ mfc1   $t6, $f6
/* 08A8 */ b      .L998
/* 08AC */ sh     $t6, 0x0($s1)
.L8B0:
/* 08B0 */ lw     $at, GOT_ro($gp)
/* 08B4 */ lwc1   $f4, 0x98($s1)
/* 08B8 */ lwc1   $f16, %lo(ro_A8)($at)
/* 08BC */ c.lt.s $f16, $f4
/* 08C0 */ nop
/* 08C4 */ bc1f   .L998
/* 08C8 */ nop
/* 08CC */ lw     $t9, GOT_text($gp)
/* 08D0 */ or     $a0, $s1, $zero
/* 08D4 */ or     $a1, $s0, $zero
/* 08D8 */ addiu  $t9, $t9, %lo(CCgrubBlue_startCrawl)
/* 08DC */ jalr   $t9
/* 08E0 */ lw     $a2, 0x10C($s0)
/* 08E4 */ lw     $gp, 0x20($sp)
/* 08E8 */ or     $a0, $s1, $zero
/* 08EC */ or     $a1, $s0, $zero
/* 08F0 */ lw     $t9, GOT_text($gp)
/* 08F4 */ addiu  $t9, $t9, %lo(CCgrubBlue_stateCrawl)
/* 08F8 */ jalr   $t9
/* 08FC */ nop
/* 0900 */ b      .L998
/* 0904 */ lw     $gp, 0x20($sp)
.L908:
/* 0908 */ lw     $at, GOT_ro($gp)
/* 090C */ lwc1   $f10, 0x98($s1)
/* 0910 */ lwc1   $f8, %lo(ro_AC)($at)
/* 0914 */ c.lt.s $f8, $f10
/* 0918 */ nop
/* 091C */ bc1f   .L998
/* 0920 */ nop
/* 0924 */ b      .L998
/* 0928 */ nop
.L92C:
/* 092C */ lw     $at, GOT_ro($gp)
/* 0930 */ lwc1   $f6, 0x98($s1)
/* 0934 */ addiu  $t7, $zero, 0x7
/* 0938 */ lwc1   $f18, %lo(ro_B0)($at)
/* 093C */ lui    $at, 0x3F00
/* 0940 */ or     $a0, $s1, $zero
/* 0944 */ c.lt.s $f18, $f6
/* 0948 */ or     $a1, $s0, $zero
/* 094C */ bc1f   .L998
/* 0950 */ nop
/* 0954 */ lw     $t9, GOT_text($gp)
/* 0958 */ mtc1   $at, $f16
/* 095C */ mtc1   $zero, $f4
/* 0960 */ addiu  $t9, $t9, %lo(CCgrubBlue_crawlTimed)
/* 0964 */ sb     $t7, 0x109($s0)
/* 0968 */ swc1   $f16, 0x10C($s0)
/* 096C */ jalr   $t9
/* 0970 */ swc1   $f4, 0x11C($s0)
/* 0974 */ b      .L998
/* 0978 */ lw     $gp, 0x20($sp)
.L97C:
/* 097C */ lw     $t9, GOT_text($gp)
/* 0980 */ or     $a0, $s1, $zero
/* 0984 */ or     $a1, $s0, $zero
/* 0988 */ addiu  $t9, $t9, %lo(CCgrubBlue_crawlTimed)
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $gp, 0x20($sp)
.L998:
/* 0998 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 099C */ lw     $a2, GOT_D_8008C958($gp)
/* 09A0 */ or     $a0, $s1, $zero
/* 09A4 */ lw     $a1, 0x110($s0)
/* 09A8 */ addiu  $a3, $s0, 0x120
/* 09AC */ jalr   $t9
/* 09B0 */ lw     $a2, 0x0($a2)
/* 09B4 */ lw     $gp, 0x20($sp)
/* 09B8 */ lwc1   $f8, 0x128($s0)
/* 09BC */ lbu    $t8, 0x109($s0)
/* 09C0 */ lw     $at, GOT_D_8008C958($gp)
/* 09C4 */ or     $a0, $s1, $zero
/* 09C8 */ lwc1   $f10, 0x0($at)
/* 09CC */ addiu  $at, $zero, 0x6
/* 09D0 */ div.s  $f18, $f8, $f10
/* 09D4 */ neg.s  $f6, $f18
/* 09D8 */ beq    $t8, $at, .LA20
/* 09DC */ swc1   $f6, 0x128($s0)
/* 09E0 */ lw     $t9, GOT_text($gp)
/* 09E4 */ or     $a1, $s0, $zero
/* 09E8 */ lw     $a2, 0x10C($s0)
/* 09EC */ addiu  $t9, $t9, %lo(CCgrubBlue_keepCurveAhead)
/* 09F0 */ jalr   $t9
/* 09F4 */ lui    $a3, 0x3F80
/* 09F8 */ lw     $gp, 0x20($sp)
/* 09FC */ or     $a0, $s1, $zero
/* 0A00 */ addiu  $a1, $s0, 0x68
/* 0A04 */ lw     $t9, GOT_text($gp)
/* 0A08 */ lw     $a2, 0x128($s0)
/* 0A0C */ addiu  $a3, $s0, 0x114
/* 0A10 */ addiu  $t9, $t9, %lo(CCgrubBlue_moveTowards)
/* 0A14 */ jalr   $t9
/* 0A18 */ nop
/* 0A1C */ lw     $gp, 0x20($sp)
.LA20:
/* 0A20 */ lbu    $t0, 0xAF($s1)
/* 0A24 */ andi   $t9, $t0, 0x1
/* 0A28 */ beql   $t9, $zero, .LAA0
/* 0A2C */ lw     $ra, 0x24($sp)
/* 0A30 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ lw     $gp, 0x20($sp)
/* 0A40 */ lui    $a1, 0x7
/* 0A44 */ ori    $a1, $a1, 0xA
/* 0A48 */ lw     $t9, GOT_objSendMessage($gp)
/* 0A4C */ or     $a0, $v0, $zero
/* 0A50 */ or     $a2, $s1, $zero
/* 0A54 */ jalr   $t9
/* 0A58 */ addiu  $a3, $zero, 0x5
/* 0A5C */ lh     $t1, 0xA0($s1)
/* 0A60 */ lw     $gp, 0x20($sp)
/* 0A64 */ or     $a0, $s1, $zero
/* 0A68 */ beql   $t1, $zero, .LA98
/* 0A6C */ addiu  $t2, $zero, 0x9
/* 0A70 */ lw     $t9, GOT_objSetAnim($gp)
/* 0A74 */ or     $a1, $zero, $zero
/* 0A78 */ addiu  $a2, $zero, 0x0
/* 0A7C */ jalr   $t9
/* 0A80 */ or     $a3, $zero, $zero
/* 0A84 */ lw     $gp, 0x20($sp)
/* 0A88 */ lw     $at, GOT_ro($gp)
/* 0A8C */ lwc1   $f16, %lo(ro_B4)($at)
/* 0A90 */ swc1   $f16, 0x110($s0)
/* 0A94 */ addiu  $t2, $zero, 0x9
.LA98:
/* 0A98 */ sb     $t2, 0x109($s0)
/* 0A9C */ lw     $ra, 0x24($sp)
.LAA0:
/* 0AA0 */ lw     $s0, 0x18($sp)
/* 0AA4 */ lw     $s1, 0x1C($sp)
/* 0AA8 */ jr     $ra
/* 0AAC */ addiu  $sp, $sp, 0x70

# Animation 1 or 2 by speed, state 1.
glabel CCgrubBlue_startCrawl
/* 0AB0 */ lui    $gp, 0x0
/* 0AB4 */ ori    $gp, $gp, 0x0
/* 0AB8 */ nop
/* 0ABC */ addiu  $sp, $sp, -0x20
/* 0AC0 */ sw     $ra, 0x1C($sp)
/* 0AC4 */ sw     $gp, 0x18($sp)
/* 0AC8 */ sw     $a1, 0x24($sp)
/* 0ACC */ sw     $a2, 0x28($sp)
/* 0AD0 */ lui    $at, 0x3F80
/* 0AD4 */ mtc1   $at, $f6
/* 0AD8 */ lwc1   $f4, 0x28($sp)
/* 0ADC */ c.lt.s $f4, $f6
/* 0AE0 */ nop
/* 0AE4 */ bc1f   .LB0C
/* 0AE8 */ nop
/* 0AEC */ lw     $t9, GOT_objSetAnim($gp)
/* 0AF0 */ addiu  $a1, $zero, 0x1
/* 0AF4 */ addiu  $a2, $zero, 0x0
/* 0AF8 */ jalr   $t9
/* 0AFC */ or     $a3, $zero, $zero
/* 0B00 */ lw     $gp, 0x18($sp)
/* 0B04 */ b      .LB28
/* 0B08 */ lw     $v0, 0x24($sp)
.LB0C:
/* 0B0C */ lw     $t9, GOT_objSetAnim($gp)
/* 0B10 */ addiu  $a1, $zero, 0x2
/* 0B14 */ addiu  $a2, $zero, 0x0
/* 0B18 */ jalr   $t9
/* 0B1C */ or     $a3, $zero, $zero
/* 0B20 */ lw     $gp, 0x18($sp)
/* 0B24 */ lw     $v0, 0x24($sp)
.LB28:
/* 0B28 */ addiu  $t6, $zero, 0x1
/* 0B2C */ mtc1   $zero, $f0
/* 0B30 */ sb     $t6, 0x109($v0)
/* 0B34 */ lwc1   $f8, 0x28($sp)
/* 0B38 */ swc1   $f0, 0x11C($v0)
/* 0B3C */ swc1   $f0, 0x140($v0)
/* 0B40 */ swc1   $f8, 0x10C($v0)
/* 0B44 */ lw     $ra, 0x1C($sp)
/* 0B48 */ addiu  $sp, $sp, 0x20
/* 0B4C */ jr     $ra
/* 0B50 */ nop

# export 2
glabel CCgrubBlue_update
/* 0B54 */ sw     $a0, 0x0($sp)
/* 0B58 */ jr     $ra
/* 0B5C */ nop

# export 3
glabel CCgrubBlue_print
/* 0B60 */ lui    $gp, 0x0
/* 0B64 */ ori    $gp, $gp, 0x0
/* 0B68 */ nop
/* 0B6C */ addiu  $sp, $sp, -0x28
/* 0B70 */ sw     $ra, 0x24($sp)
/* 0B74 */ sw     $gp, 0x20($sp)
/* 0B78 */ lb     $t6, 0x3F($sp)
/* 0B7C */ lw     $t7, 0x38($sp)
/* 0B80 */ lui    $at, 0x3F80
/* 0B84 */ beql   $t6, $zero, .LBA8
/* 0B88 */ lw     $ra, 0x24($sp)
/* 0B8C */ lw     $t9, GOT_objDrawModel($gp)
/* 0B90 */ mtc1   $at, $f18
/* 0B94 */ sw     $t7, 0x10($sp)
/* 0B98 */ jalr   $t9
/* 0B9C */ swc1   $f18, 0x14($sp)
/* 0BA0 */ lw     $gp, 0x20($sp)
/* 0BA4 */ lw     $ra, 0x24($sp)
.LBA8:
/* 0BA8 */ addiu  $sp, $sp, 0x28
/* 0BAC */ jr     $ra
/* 0BB0 */ nop

# export 4
glabel CCgrubBlue_free
/* 0BB4 */ sw     $a0, 0x0($sp)
/* 0BB8 */ sw     $a1, 0x4($sp)
/* 0BBC */ jr     $ra
/* 0BC0 */ nop

# export 5
glabel CCgrubBlue_getModelFlags
/* 0BC4 */ sw     $a0, 0x0($sp)
/* 0BC8 */ or     $v0, $zero, $zero
/* 0BCC */ jr     $ra
/* 0BD0 */ nop

# export 6
glabel CCgrubBlue_getStateSize
/* 0BD4 */ sw     $a0, 0x0($sp)
/* 0BD8 */ sw     $a1, 0x4($sp)
/* 0BDC */ addiu  $v0, $zero, 0x144
/* 0BE0 */ jr     $ra
/* 0BE4 */ nop

# Advances the curve point up to five times while the grub is close to it.
glabel CCgrubBlue_keepCurveAhead
/* 0BE8 */ lui    $gp, 0x0
/* 0BEC */ ori    $gp, $gp, 0x0
/* 0BF0 */ nop
/* 0BF4 */ addiu  $sp, $sp, -0x40
/* 0BF8 */ sw     $s2, 0x30($sp)
/* 0BFC */ sw     $s1, 0x2C($sp)
/* 0C00 */ mtc1   $a2, $f14
/* 0C04 */ or     $s1, $a1, $zero
/* 0C08 */ or     $s2, $a0, $zero
/* 0C0C */ sw     $ra, 0x3C($sp)
/* 0C10 */ sw     $gp, 0x38($sp)
/* 0C14 */ sw     $s3, 0x34($sp)
/* 0C18 */ sw     $s0, 0x28($sp)
/* 0C1C */ sdc1   $f22, 0x20($sp)
/* 0C20 */ sdc1   $f20, 0x18($sp)
/* 0C24 */ sw     $a3, 0x4C($sp)
/* 0C28 */ lw     $at, GOT_D_8008C958($gp)
/* 0C2C */ lw     $t6, 0x80($s1)
/* 0C30 */ lwc1   $f6, 0x68($s1)
/* 0C34 */ lwc1   $f4, 0x0($at)
/* 0C38 */ lwc1   $f8, 0xC($s2)
/* 0C3C */ lwc1   $f10, 0x70($s1)
/* 0C40 */ mul.s  $f12, $f14, $f4
/* 0C44 */ lwc1   $f16, 0x14($s2)
/* 0C48 */ lwc1   $f20, 0x4C($sp)
/* 0C4C */ or     $s0, $zero, $zero
/* 0C50 */ addiu  $s3, $zero, 0x5
/* 0C54 */ sub.s  $f0, $f6, $f8
/* 0C58 */ mul.s  $f22, $f12, $f12
/* 0C5C */ beqz   $t6, .LC70
/* 0C60 */ sub.s  $f2, $f10, $f16
/* 0C64 */ lwc1   $f20, 0x4C($sp)
/* 0C68 */ b      .LC70
/* 0C6C */ neg.s  $f20, $f20
.LC70:
/* 0C70 */ mul.s  $f18, $f0, $f0
/* 0C74 */ nop
/* 0C78 */ mul.s  $f4, $f2, $f2
/* 0C7C */ add.s  $f6, $f18, $f4
/* 0C80 */ c.lt.s $f22, $f6
/* 0C84 */ nop
/* 0C88 */ bc1t   .LCC8
/* 0C8C */ nop
/* 0C90 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 0C94 */ mfc1   $a1, $f20
/* 0C98 */ or     $a0, $s1, $zero
/* 0C9C */ jalr   $t9
/* 0CA0 */ nop
/* 0CA4 */ lwc1   $f8, 0x68($s1)
/* 0CA8 */ lwc1   $f10, 0xC($s2)
/* 0CAC */ lwc1   $f16, 0x70($s1)
/* 0CB0 */ lwc1   $f18, 0x14($s2)
/* 0CB4 */ addiu  $s0, $s0, 0x1
/* 0CB8 */ lw     $gp, 0x38($sp)
/* 0CBC */ sub.s  $f0, $f8, $f10
/* 0CC0 */ bne    $s0, $s3, .LC70
/* 0CC4 */ sub.s  $f2, $f16, $f18
.LCC8:
/* 0CC8 */ lw     $ra, 0x3C($sp)
/* 0CCC */ ldc1   $f20, 0x18($sp)
/* 0CD0 */ ldc1   $f22, 0x20($sp)
/* 0CD4 */ lw     $s0, 0x28($sp)
/* 0CD8 */ lw     $s1, 0x2C($sp)
/* 0CDC */ lw     $s2, 0x30($sp)
/* 0CE0 */ lw     $s3, 0x34($sp)
/* 0CE4 */ jr     $ra
/* 0CE8 */ addiu  $sp, $sp, 0x40

# Moves a step towards a point, returns the direction.
glabel CCgrubBlue_moveTowards
/* 0CEC */ lui    $gp, 0x0
/* 0CF0 */ ori    $gp, $gp, 0x0
/* 0CF4 */ nop
/* 0CF8 */ addiu  $sp, $sp, -0x28
/* 0CFC */ sw     $ra, 0x1C($sp)
/* 0D00 */ sw     $gp, 0x18($sp)
/* 0D04 */ sw     $a2, 0x30($sp)
/* 0D08 */ lwc1   $f4, 0x0($a1)
/* 0D0C */ lwc1   $f6, 0xC($a0)
/* 0D10 */ lwc1   $f8, 0x8($a1)
/* 0D14 */ lwc1   $f10, 0x14($a0)
/* 0D18 */ sub.s  $f14, $f4, $f6
/* 0D1C */ lw     $t9, GOT_sqrtf($gp)
/* 0D20 */ sw     $a3, 0x34($sp)
/* 0D24 */ sub.s  $f16, $f8, $f10
/* 0D28 */ mul.s  $f18, $f14, $f14
/* 0D2C */ swc1   $f14, 0x24($sp)
/* 0D30 */ sw     $a0, 0x28($sp)
/* 0D34 */ mul.s  $f4, $f16, $f16
/* 0D38 */ swc1   $f16, 0x20($sp)
/* 0D3C */ jalr   $t9
/* 0D40 */ add.s  $f12, $f18, $f4
/* 0D44 */ mtc1   $zero, $f6
/* 0D48 */ lw     $gp, 0x18($sp)
/* 0D4C */ lw     $a0, 0x28($sp)
/* 0D50 */ c.eq.s $f0, $f6
/* 0D54 */ lw     $a3, 0x34($sp)
/* 0D58 */ lwc1   $f12, 0x30($sp)
/* 0D5C */ lwc1   $f14, 0x24($sp)
/* 0D60 */ bc1t   .LDB4
/* 0D64 */ lwc1   $f16, 0x20($sp)
/* 0D68 */ div.s  $f2, $f14, $f0
/* 0D6C */ lw     $v0, GOT_D_8008C958($gp)
/* 0D70 */ div.s  $f8, $f16, $f0
/* 0D74 */ swc1   $f2, 0x0($a3)
/* 0D78 */ mul.s  $f10, $f2, $f12
/* 0D7C */ swc1   $f8, 0x4($a3)
/* 0D80 */ lwc1   $f18, 0x0($v0)
/* 0D84 */ lwc1   $f6, 0xC($a0)
/* 0D88 */ mul.s  $f4, $f10, $f18
/* 0D8C */ add.s  $f8, $f6, $f4
/* 0D90 */ swc1   $f8, 0xC($a0)
/* 0D94 */ lwc1   $f10, 0x4($a3)
/* 0D98 */ lwc1   $f6, 0x0($v0)
/* 0D9C */ lwc1   $f8, 0x14($a0)
/* 0DA0 */ mul.s  $f18, $f10, $f12
/* 0DA4 */ nop
/* 0DA8 */ mul.s  $f4, $f18, $f6
/* 0DAC */ add.s  $f10, $f8, $f4
/* 0DB0 */ swc1   $f10, 0x14($a0)
.LDB4:
/* 0DB4 */ lw     $ra, 0x1C($sp)
/* 0DB8 */ addiu  $sp, $sp, 0x28
/* 0DBC */ jr     $ra
/* 0DC0 */ nop

# State 1: crawls; after 300 ticks looks around or hides, by the distance of the player.
glabel CCgrubBlue_stateCrawl
/* 0DC4 */ lui    $gp, 0x0
/* 0DC8 */ ori    $gp, $gp, 0x0
/* 0DCC */ nop
/* 0DD0 */ addiu  $sp, $sp, -0x30
/* 0DD4 */ lui    $at, 0x4120
/* 0DD8 */ sw     $s1, 0x1C($sp)
/* 0DDC */ sw     $s0, 0x18($sp)
/* 0DE0 */ mtc1   $at, $f12
/* 0DE4 */ or     $s0, $a1, $zero
/* 0DE8 */ or     $s1, $a0, $zero
/* 0DEC */ sw     $ra, 0x24($sp)
/* 0DF0 */ sw     $gp, 0x20($sp)
/* 0DF4 */ lw     $t6, 0x4C($s1)
/* 0DF8 */ lw     $at, GOT_D_8008C958($gp)
/* 0DFC */ sw     $t6, 0x2C($sp)
/* 0E00 */ lwc1   $f0, 0x10C($s0)
/* 0E04 */ lwc1   $f6, 0x0($at)
/* 0E08 */ lwc1   $f4, 0x140($s0)
/* 0E0C */ mul.s  $f8, $f0, $f6
/* 0E10 */ add.s  $f10, $f4, $f8
/* 0E14 */ swc1   $f10, 0x140($s0)
/* 0E18 */ lwc1   $f2, 0x140($s0)
/* 0E1C */ c.lt.s $f12, $f2
/* 0E20 */ nop
/* 0E24 */ bc1f   .LE38
/* 0E28 */ nop
/* 0E2C */ sub.s  $f16, $f2, $f12
/* 0E30 */ lwc1   $f0, 0x10C($s0)
/* 0E34 */ swc1   $f16, 0x140($s0)
.LE38:
/* 0E38 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0E3C */ mfc1   $a1, $f0
/* 0E40 */ or     $a0, $s1, $zero
/* 0E44 */ jalr   $t9
/* 0E48 */ addiu  $a2, $s0, 0x110
/* 0E4C */ lwc1   $f18, 0x6C($s0)
/* 0E50 */ lw     $gp, 0x20($sp)
/* 0E54 */ swc1   $f18, 0x10($s1)
/* 0E58 */ lw     $t9, GOT_arctan2f($gp)
/* 0E5C */ lwc1   $f14, 0x118($s0)
/* 0E60 */ lwc1   $f12, 0x114($s0)
/* 0E64 */ neg.s  $f14, $f14
/* 0E68 */ jalr   $t9
/* 0E6C */ neg.s  $f12, $f12
/* 0E70 */ lw     $gp, 0x20($sp)
/* 0E74 */ sh     $v0, 0x0($s1)
/* 0E78 */ lwc1   $f6, 0x11C($s0)
/* 0E7C */ lw     $at, GOT_D_8008C958($gp)
/* 0E80 */ lwc1   $f4, 0x0($at)
/* 0E84 */ lui    $at, 0x4396
/* 0E88 */ mtc1   $at, $f16
/* 0E8C */ add.s  $f8, $f6, $f4
/* 0E90 */ swc1   $f8, 0x11C($s0)
/* 0E94 */ lwc1   $f10, 0x11C($s0)
/* 0E98 */ c.le.s $f16, $f10
/* 0E9C */ nop
/* 0EA0 */ bc1fl  .L103C
/* 0EA4 */ lw     $ra, 0x24($sp)
/* 0EA8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0EAC */ jalr   $t9
/* 0EB0 */ nop
/* 0EB4 */ lw     $gp, 0x20($sp)
/* 0EB8 */ addiu  $a0, $s1, 0x18
/* 0EBC */ addiu  $a1, $v0, 0x18
/* 0EC0 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0EC4 */ jalr   $t9
/* 0EC8 */ nop
/* 0ECC */ lw     $v1, 0x2C($sp)
/* 0ED0 */ lw     $gp, 0x20($sp)
/* 0ED4 */ lbu    $v0, 0x1B($v1)
/* 0ED8 */ multu  $v0, $v0
/* 0EDC */ mflo   $t7
/* 0EE0 */ mtc1   $t7, $f18
/* 0EE4 */ nop
/* 0EE8 */ cvt.s.w $f6, $f18
/* 0EEC */ c.le.s $f6, $f0
/* 0EF0 */ nop
/* 0EF4 */ bc1fl  .LFFC
/* 0EF8 */ lbu    $t5, 0xAF($s1)
/* 0EFC */ lbu    $v0, 0x1A($v1)
/* 0F00 */ or     $a0, $s1, $zero
/* 0F04 */ multu  $v0, $v0
/* 0F08 */ mflo   $t8
/* 0F0C */ mtc1   $t8, $f4
/* 0F10 */ nop
/* 0F14 */ cvt.s.w $f8, $f4
/* 0F18 */ c.le.s $f8, $f0
/* 0F1C */ nop
/* 0F20 */ bc1fl  .LF5C
/* 0F24 */ lh     $t0, 0x0($s1)
/* 0F28 */ lw     $t9, GOT_objSetAnim($gp)
/* 0F2C */ addiu  $a1, $zero, 0x3
/* 0F30 */ addiu  $a2, $zero, 0x0
/* 0F34 */ jalr   $t9
/* 0F38 */ or     $a3, $zero, $zero
/* 0F3C */ lw     $gp, 0x20($sp)
/* 0F40 */ addiu  $t9, $zero, 0x2
/* 0F44 */ lw     $at, GOT_ro($gp)
/* 0F48 */ lwc1   $f10, %lo(ro_B8)($at)
/* 0F4C */ sb     $t9, 0x109($s0)
/* 0F50 */ b      .L1038
/* 0F54 */ swc1   $f10, 0x110($s0)
/* 0F58 */ lh     $t0, 0x0($s1)
.LF5C:
/* 0F5C */ or     $a0, $s1, $zero
/* 0F60 */ addiu  $a1, $zero, 0x6
/* 0F64 */ sh     $t0, 0x13C($s0)
/* 0F68 */ lh     $t1, 0x0($s1)
/* 0F6C */ addiu  $a2, $zero, 0x0
/* 0F70 */ or     $a3, $zero, $zero
/* 0F74 */ sh     $t1, 0x13E($s0)
/* 0F78 */ lw     $t9, GOT_objSetAnim($gp)
/* 0F7C */ jalr   $t9
/* 0F80 */ nop
/* 0F84 */ lw     $t2, 0x2C($sp)
/* 0F88 */ lw     $gp, 0x20($sp)
/* 0F8C */ lui    $at, 0x4F80
/* 0F90 */ lbu    $t3, 0x19($t2)
/* 0F94 */ addiu  $t4, $zero, 0x3
/* 0F98 */ mtc1   $t3, $f16
/* 0F9C */ bgez   $t3, .LFB0
/* 0FA0 */ cvt.s.w $f18, $f16
/* 0FA4 */ mtc1   $at, $f6
/* 0FA8 */ nop
/* 0FAC */ add.s  $f18, $f18, $f6
.LFB0:
/* 0FB0 */ lui    $at, 0x4248
/* 0FB4 */ mtc1   $at, $f4
/* 0FB8 */ lwc1   $f10, 0x10C($s0)
/* 0FBC */ div.s  $f8, $f18, $f4
/* 0FC0 */ c.eq.s $f8, $f10
/* 0FC4 */ nop
/* 0FC8 */ bc1f   .LFE0
/* 0FCC */ nop
/* 0FD0 */ lw     $at, GOT_ro($gp)
/* 0FD4 */ lwc1   $f16, %lo(ro_BC)($at)
/* 0FD8 */ b      .LFEC
/* 0FDC */ swc1   $f16, 0x110($s0)
.LFE0:
/* 0FE0 */ lw     $at, GOT_ro($gp)
/* 0FE4 */ lwc1   $f6, %lo(ro_C0)($at)
/* 0FE8 */ swc1   $f6, 0x110($s0)
.LFEC:
/* 0FEC */ sb     $t4, 0x109($s0)
/* 0FF0 */ b      .L1038
/* 0FF4 */ sb     $zero, 0x10A($s0)
/* 0FF8 */ lbu    $t5, 0xAF($s1)
.LFFC:
/* 0FFC */ or     $a0, $s1, $zero
/* 1000 */ addiu  $a1, $zero, 0x4
/* 1004 */ ori    $t6, $t5, 0x8
/* 1008 */ sb     $t6, 0xAF($s1)
/* 100C */ lw     $t9, GOT_objSetAnim($gp)
/* 1010 */ addiu  $a2, $zero, 0x0
/* 1014 */ or     $a3, $zero, $zero
/* 1018 */ jalr   $t9
/* 101C */ nop
/* 1020 */ lw     $gp, 0x20($sp)
/* 1024 */ addiu  $t7, $zero, 0x6
/* 1028 */ lw     $at, GOT_ro($gp)
/* 102C */ lwc1   $f18, %lo(ro_C4)($at)
/* 1030 */ sb     $t7, 0x109($s0)
/* 1034 */ swc1   $f18, 0x110($s0)
.L1038:
/* 1038 */ lw     $ra, 0x24($sp)
.L103C:
/* 103C */ lw     $s0, 0x18($sp)
/* 1040 */ lw     $s1, 0x1C($sp)
/* 1044 */ jr     $ra
/* 1048 */ addiu  $sp, $sp, 0x30

# Crawls along the curve for 300 ticks, then starts a new crawl at random speed.
glabel CCgrubBlue_crawlTimed
/* 104C */ lui    $gp, 0x0
/* 1050 */ ori    $gp, $gp, 0x0
/* 1054 */ nop
/* 1058 */ addiu  $sp, $sp, -0x28
/* 105C */ sw     $s1, 0x1C($sp)
/* 1060 */ sw     $s0, 0x18($sp)
/* 1064 */ or     $s0, $a1, $zero
/* 1068 */ or     $s1, $a0, $zero
/* 106C */ sw     $ra, 0x24($sp)
/* 1070 */ sw     $gp, 0x20($sp)
/* 1074 */ lw     $at, GOT_D_8008C958($gp)
/* 1078 */ lwc1   $f4, 0x11C($s0)
/* 107C */ lw     $v0, 0x4C($s1)
/* 1080 */ lwc1   $f6, 0x0($at)
/* 1084 */ lui    $at, 0x4396
/* 1088 */ mtc1   $at, $f16
/* 108C */ add.s  $f8, $f4, $f6
/* 1090 */ or     $a0, $s1, $zero
/* 1094 */ swc1   $f8, 0x11C($s0)
/* 1098 */ lwc1   $f10, 0x11C($s0)
/* 109C */ c.le.s $f16, $f10
/* 10A0 */ nop
/* 10A4 */ bc1f   .L1124
/* 10A8 */ nop
/* 10AC */ lbu    $t6, 0xAF($s1)
/* 10B0 */ andi   $t7, $t6, 0xFFF7
/* 10B4 */ sb     $t7, 0xAF($s1)
/* 10B8 */ lw     $t9, GOT_mathRnd($gp)
/* 10BC */ lbu    $a1, 0x19($v0)
/* 10C0 */ lbu    $a0, 0x18($v0)
/* 10C4 */ jalr   $t9
/* 10C8 */ nop
/* 10CC */ mtc1   $v0, $f18
/* 10D0 */ lui    $at, 0x42C8
/* 10D4 */ mtc1   $at, $f6
/* 10D8 */ cvt.s.w $f4, $f18
/* 10DC */ lw     $gp, 0x20($sp)
/* 10E0 */ or     $a0, $s1, $zero
/* 10E4 */ or     $a1, $s0, $zero
/* 10E8 */ lw     $t9, GOT_text($gp)
/* 10EC */ div.s  $f8, $f4, $f6
/* 10F0 */ addiu  $t9, $t9, %lo(CCgrubBlue_startCrawl)
/* 10F4 */ mfc1   $a2, $f8
/* 10F8 */ jalr   $t9
/* 10FC */ nop
/* 1100 */ lw     $gp, 0x20($sp)
/* 1104 */ or     $a0, $s1, $zero
/* 1108 */ or     $a1, $s0, $zero
/* 110C */ lw     $t9, GOT_text($gp)
/* 1110 */ addiu  $t9, $t9, %lo(CCgrubBlue_stateCrawl)
/* 1114 */ jalr   $t9
/* 1118 */ nop
/* 111C */ b      .L118C
/* 1120 */ lw     $gp, 0x20($sp)
.L1124:
/* 1124 */ lw     $t9, GOT_text($gp)
/* 1128 */ or     $a1, $s0, $zero
/* 112C */ lw     $a2, 0x10C($s0)
/* 1130 */ addiu  $t9, $t9, %lo(CCgrubBlue_keepCurveAhead)
/* 1134 */ jalr   $t9
/* 1138 */ lui    $a3, 0x3F80
/* 113C */ lw     $gp, 0x20($sp)
/* 1140 */ or     $a0, $s1, $zero
/* 1144 */ addiu  $a1, $s0, 0x68
/* 1148 */ lw     $t9, GOT_text($gp)
/* 114C */ lw     $a2, 0x10C($s0)
/* 1150 */ addiu  $a3, $s0, 0x114
/* 1154 */ addiu  $t9, $t9, %lo(CCgrubBlue_moveTowards)
/* 1158 */ jalr   $t9
/* 115C */ nop
/* 1160 */ lwc1   $f10, 0x6C($s0)
/* 1164 */ lw     $gp, 0x20($sp)
/* 1168 */ swc1   $f10, 0x10($s1)
/* 116C */ lw     $t9, GOT_arctan2f($gp)
/* 1170 */ lwc1   $f14, 0x118($s0)
/* 1174 */ lwc1   $f12, 0x114($s0)
/* 1178 */ neg.s  $f14, $f14
/* 117C */ jalr   $t9
/* 1180 */ neg.s  $f12, $f12
/* 1184 */ lw     $gp, 0x20($sp)
/* 1188 */ sh     $v0, 0x0($s1)
.L118C:
/* 118C */ lw     $ra, 0x24($sp)
/* 1190 */ lw     $s0, 0x18($sp)
/* 1194 */ lw     $s1, 0x1C($sp)
/* 1198 */ jr     $ra
/* 119C */ addiu  $sp, $sp, 0x28

dll_rodata
ro_0:
    .asciz "msg %d\n"
    .balign 4
    .asciz "grub has been collected\n"
    .balign 4
    .asciz "adding grub to foodbag\n"
    .balign 4
    .asciz "increasing grub bit\n"
    .balign 4
ro_54:
    .word 0x3BA3D70A  # 0.005f
jtbl_58:
    .gpword .L998
    .gpword .L4B0
    .gpword .L4D0
    .gpword .L558
    .gpword .L8B0
    .gpword .L908
    .gpword .L92C
    .gpword .L97C
    .gpword .L998
    .gpword .L998
    .gpword .L998
ro_84:
    .word 0x3F666666  # 0.9f
ro_88:
    .word 0x3CA3D70A  # 0.02f
ro_8C:
    .word 0x3D4CCCCD  # 0.05f
ro_90:
    .word 0x3F733333  # 0.95f
ro_94:
    .word 0x3F4CCCCD  # 0.8f
ro_98:
    .word 0x3E99999A  # 0.3f
ro_9C:
    .word 0x3EB33333  # 0.35f
ro_A0:
    .word 0x3D4CCCCD  # 0.05f
ro_A4:
    .word 0x3E99999A  # 0.3f
ro_A8:
    .word 0x3F666666  # 0.9f
ro_AC:
    .word 0x3F4CCCCD  # 0.8f
ro_B0:
    .word 0x3F733333  # 0.95f
ro_B4:
    .word 0x3BA3D70A  # 0.005f
ro_B8:
    .word 0x3C23D70A  # 0.01f
ro_BC:
    .word 0x3C75C28F  # 0.015f
ro_C0:
    .word 0x3C23D70A  # 0.01f
ro_C4:
    .word 0x3CA3D70A  # 0.02f
    .word 0x00000000
    .word 0x00000000
