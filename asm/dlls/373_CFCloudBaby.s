# DLL 373 (id 0x80A4): CFCloudBaby (objects: CFCloudBaby)
# text 0x2150, rodata 0x1A0, data 0x30, bss 0x0
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   CFCloudBaby_ctor
dll_dtor   CFCloudBaby_dtor
dll_export CFCloudBaby_setup  # 0
dll_export CFCloudBaby_control  # 1
dll_export CFCloudBaby_update  # 2
dll_export CFCloudBaby_print  # 3
dll_export CFCloudBaby_free  # 4
dll_export CFCloudBaby_getModelFlags  # 5
dll_export CFCloudBaby_getStateSize  # 6
dll_export CFCloudBaby_isNotFlying  # 7
dll_export CFCloudBaby_release  # 8
dll_header_end

dll_got
got_import objHitsOn, 0x10
got_import objAllocMessages, 0x14
got_import objAddObjectType, 0x18
got_import bitTableGet, 0x1C
got_import objHitsOff, 0x20
got_import objListRemove, 0x24
got_import objFreeObjectType, 0x28
got_import objGetPlayer, 0x2C
got_import objGetSidekick, 0x30
got_import D_8008C950, 0x34
got_import bitTableSet, 0x38
got_import gDLL_hud, 0x3C
got_import diPrintf, 0x40
got_import vec3fDistance, 0x44
got_import gDLL_animseq, 0x48
got_import D_8008C958, 0x4C
got_import objAdvanceAnim, 0x50
got_import mathRnd, 0x54
got_import objSetAnim, 0x58
got_import gDLL_amsfx, 0x5C
got_import objSetAttack, 0x60
got_import objClearAttack, 0x64
got_import bitTableIncrement, 0x68
got_import joyMaskButtons, 0x6C
got_import objCalcAnimSpeed, 0x70
got_import objGetAngleTo, 0x74
got_import sqrtf, 0x78
got_import objStartDefaultJawSound, 0x7C
got_import objUpdateJawSound, 0x80
got_import objDrawModel, 0x84
got_import objFreeObject, 0x88
got_import objTurnHeadTo3d, 0x8C
got_import objTurnHeadTo, 0x90
got_import gDLL_curves, 0x94
got_import curveMoveAdvance, 0x98
got_import guNormalize, 0x9C
got_import arctan2f, 0xA0
got_import vec3fRotateYpr, 0xA4
got_import curveEvalHermite, 0xA8
got_import bcopy, 0xAC
dll_gp_relocs
    .word CFCloudBaby_setup
    .word CFCloudBaby_control
    .word CFCloudBaby_print
    .word CFCloudBaby_free
    .word CFCloudBaby_seqCallback
    .word CFCloudBaby_turnTo
    .word CFCloudBaby_startRoute
    .word CFCloudBaby_advanceRoute
    .word CFCloudBaby_moveTo
    .word CFCloudBaby_findRoutePoint
    .word CFCloudBaby_flyRoute
    .word CFCloudBaby_flyCurve
    .word CFCloudBaby_measureCurve
    .word CFCloudBaby_startFlight
    .word CFCloudBaby_checkSidekick
dll_data_relocs
dll_got_end

dll_text

glabel CFCloudBaby_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFCloudBaby_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFCloudBaby_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x14($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a1, 0x2C($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $t9, GOT_objHitsOn($gp)
/* 0044 */ or     $a0, $s0, $zero
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ or     $a0, $s0, $zero
/* 0058 */ addiu  $a1, $zero, 0x4
/* 005C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0060 */ jalr   $t9
/* 0064 */ nop
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ or     $a0, $s0, $zero
/* 0070 */ addiu  $a1, $zero, 0x22
/* 0074 */ lw     $t6, GOT_text($gp)
/* 0078 */ addiu  $t6, $t6, %lo(CFCloudBaby_seqCallback)
/* 007C */ sw     $t6, 0xBC($s0)
/* 0080 */ lw     $t7, 0x2C($sp)
/* 0084 */ lbu    $t8, 0x1D($t7)
/* 0088 */ sll    $t9, $t8, 8
/* 008C */ sh     $t9, 0x0($s0)
/* 0090 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ or     $a0, $s0, $zero
/* 00A4 */ addiu  $a1, $zero, 0x4
/* 00A8 */ lw     $t9, GOT_objAddObjectType($gp)
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ lw     $v1, 0xB8($s0)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ sw     $zero, 0x98($v1)
/* 00C0 */ sw     $zero, 0x9C($v1)
/* 00C4 */ sw     $zero, 0xA0($v1)
/* 00C8 */ sw     $zero, 0xA4($v1)
/* 00CC */ sw     $zero, 0xA8($v1)
/* 00D0 */ lw     $t0, 0x2C($sp)
/* 00D4 */ lbu    $t1, 0x1C($t0)
/* 00D8 */ sw     $zero, 0xB4($v1)
/* 00DC */ sw     $zero, 0x0($v1)
/* 00E0 */ sw     $zero, 0xFC($v1)
/* 00E4 */ sw     $t1, 0xAC($v1)
/* 00E8 */ lh     $t2, 0x0($s0)
/* 00EC */ sb     $zero, 0x214($v1)
/* 00F0 */ sh     $t2, 0xB8($v1)
/* 00F4 */ lw     $t3, 0x2C($sp)
/* 00F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 00FC */ lh     $a0, 0x22($t3)
/* 0100 */ jalr   $t9
/* 0104 */ sw     $v1, 0x24($sp)
/* 0108 */ lw     $gp, 0x18($sp)
/* 010C */ beqz   $v0, .L18C
/* 0110 */ lw     $v1, 0x24($sp)
/* 0114 */ lw     $t9, GOT_objHitsOff($gp)
/* 0118 */ or     $a0, $s0, $zero
/* 011C */ sw     $v1, 0x24($sp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lh     $t4, 0x6($s0)
/* 012C */ lw     $v1, 0x24($sp)
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ ori    $t5, $t4, 0x4000
/* 0138 */ sh     $t5, 0x6($s0)
/* 013C */ lbu    $t6, 0x214($v1)
/* 0140 */ or     $a0, $s0, $zero
/* 0144 */ andi   $t7, $t6, 0xFFFE
/* 0148 */ sb     $t7, 0x214($v1)
/* 014C */ lw     $t9, GOT_objListRemove($gp)
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x18($sp)
/* 015C */ or     $a0, $s0, $zero
/* 0160 */ addiu  $a1, $zero, 0x22
/* 0164 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0168 */ jalr   $t9
/* 016C */ nop
/* 0170 */ lw     $gp, 0x18($sp)
/* 0174 */ or     $a0, $s0, $zero
/* 0178 */ addiu  $a1, $zero, 0x4
/* 017C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x18($sp)
.L18C:
/* 018C */ lw     $ra, 0x1C($sp)
/* 0190 */ lw     $s0, 0x14($sp)
/* 0194 */ addiu  $sp, $sp, 0x28
/* 0198 */ jr     $ra
/* 019C */ nop

# export 1
glabel CFCloudBaby_control
/* 01A0 */ lui    $gp, 0x0
/* 01A4 */ ori    $gp, $gp, 0x0
/* 01A8 */ nop
/* 01AC */ addiu  $sp, $sp, -0x68
/* 01B0 */ sw     $s1, 0x2C($sp)
/* 01B4 */ or     $s1, $a0, $zero
/* 01B8 */ sw     $ra, 0x34($sp)
/* 01BC */ sw     $gp, 0x30($sp)
/* 01C0 */ sw     $s0, 0x28($sp)
/* 01C4 */ lw     $t6, 0x4C($s1)
/* 01C8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01CC */ sw     $t6, 0x60($sp)
/* 01D0 */ jalr   $t9
/* 01D4 */ lw     $s0, 0xB8($s1)
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ sw     $v0, 0x5C($sp)
/* 01E0 */ lw     $t9, GOT_objGetSidekick($gp)
/* 01E4 */ jalr   $t9
/* 01E8 */ nop
/* 01EC */ sw     $v0, 0x58($sp)
/* 01F0 */ lw     $a1, 0x0($s0)
/* 01F4 */ lw     $gp, 0x30($sp)
/* 01F8 */ beql   $a1, $zero, .L3A0
/* 01FC */ lw     $t3, 0xAC($s0)
/* 0200 */ lbu    $t7, 0x214($s0)
/* 0204 */ addiu  $at, $zero, 0x1E0
/* 0208 */ ori    $t8, $t7, 0x1
/* 020C */ bne    $a1, $at, .L234
/* 0210 */ sb     $t8, 0x214($s0)
/* 0214 */ lw     $t9, GOT_text($gp)
/* 0218 */ or     $a0, $s1, $zero
/* 021C */ lui    $a1, 0x4040
/* 0220 */ addiu  $t9, $t9, %lo(CFCloudBaby_startFlight)
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x30($sp)
/* 0230 */ lw     $a1, 0x0($s0)
.L234:
/* 0234 */ blez   $a1, .L250
/* 0238 */ sw     $zero, 0xAC($s0)
/* 023C */ lw     $t9, GOT_D_8008C950($gp)
/* 0240 */ lbu    $t9, 0x0($t9)
/* 0244 */ subu   $t0, $a1, $t9
/* 0248 */ sw     $t0, 0x0($s0)
/* 024C */ or     $a1, $t0, $zero
.L250:
/* 0250 */ bgtz   $a1, .L34C
/* 0254 */ nop
/* 0258 */ lw     $t9, GOT_bitTableGet($gp)
/* 025C */ addiu  $a0, $zero, 0x50B
/* 0260 */ jalr   $t9
/* 0264 */ nop
/* 0268 */ bnez   $v0, .L33C
/* 026C */ lw     $gp, 0x30($sp)
/* 0270 */ lw     $t1, 0x5C($sp)
/* 0274 */ lw     $t4, 0x60($sp)
/* 0278 */ lhu    $t2, 0xB0($t1)
/* 027C */ andi   $t3, $t2, 0x1000
/* 0280 */ bnel   $t3, $zero, .L340
/* 0284 */ lh     $t1, 0x6($s1)
/* 0288 */ lh     $a0, 0x22($t4)
/* 028C */ addiu  $at, $zero, -0x1
/* 0290 */ beql   $a0, $at, .L2B0
/* 0294 */ sw     $zero, 0x0($s0)
/* 0298 */ lw     $t9, GOT_bitTableSet($gp)
/* 029C */ addiu  $a1, $zero, 0x1
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x30($sp)
/* 02AC */ sw     $zero, 0x0($s0)
.L2B0:
/* 02B0 */ lw     $t9, GOT_objHitsOff($gp)
/* 02B4 */ or     $a0, $s1, $zero
/* 02B8 */ jalr   $t9
/* 02BC */ nop
/* 02C0 */ lh     $t5, 0x6($s1)
/* 02C4 */ lw     $gp, 0x30($sp)
/* 02C8 */ or     $a0, $s1, $zero
/* 02CC */ ori    $t6, $t5, 0x4000
/* 02D0 */ sh     $t6, 0x6($s1)
/* 02D4 */ lbu    $t7, 0x214($s0)
/* 02D8 */ andi   $t8, $t7, 0xFFFE
/* 02DC */ sb     $t8, 0x214($s0)
/* 02E0 */ lw     $t9, GOT_objListRemove($gp)
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $gp, 0x30($sp)
/* 02F0 */ or     $a0, $s1, $zero
/* 02F4 */ addiu  $a1, $zero, 0x22
/* 02F8 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 02FC */ jalr   $t9
/* 0300 */ nop
/* 0304 */ lw     $gp, 0x30($sp)
/* 0308 */ or     $a0, $s1, $zero
/* 030C */ addiu  $a1, $zero, 0x4
/* 0310 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $gp, 0x30($sp)
/* 0320 */ lw     $t9, GOT_gDLL_hud($gp)
/* 0324 */ lw     $t9, 0x0($t9)
/* 0328 */ lw     $t0, 0x0($t9)
/* 032C */ lw     $t9, 0x60($t0)  # gDLL_hud[23]
/* 0330 */ jalr   $t9
/* 0334 */ nop
/* 0338 */ lw     $gp, 0x30($sp)
.L33C:
/* 033C */ lh     $t1, 0x6($s1)
.L340:
/* 0340 */ ori    $t2, $t1, 0x4000
/* 0344 */ b      .LDA4
/* 0348 */ sh     $t2, 0x6($s1)
.L34C:
/* 034C */ lw     $t9, GOT_diPrintf($gp)
/* 0350 */ lw     $a0, GOT_ro($gp)
/* 0354 */ jalr   $t9
/* 0358 */ addiu  $a0, $a0, %lo(ro_30)
/* 035C */ lw     $gp, 0x30($sp)
/* 0360 */ lwc1   $f4, 0x8C($s0)
/* 0364 */ lw     $a3, 0x84($s0)
/* 0368 */ lw     $t9, GOT_text($gp)
/* 036C */ swc1   $f4, 0x10($sp)
/* 0370 */ lwc1   $f6, 0x88($s0)
/* 0374 */ addiu  $t9, $t9, %lo(CFCloudBaby_flyRoute)
/* 0378 */ or     $a0, $s1, $zero
/* 037C */ addiu  $a1, $s0, 0x10C
/* 0380 */ lui    $a2, 0x4040
/* 0384 */ jalr   $t9
/* 0388 */ swc1   $f6, 0x14($sp)
/* 038C */ beqz   $v0, .LDA4
/* 0390 */ lw     $gp, 0x30($sp)
/* 0394 */ b      .LDA4
/* 0398 */ sb     $zero, 0x36($s1)
/* 039C */ lw     $t3, 0xAC($s0)
.L3A0:
/* 03A0 */ addiu  $at, $zero, 0x6
/* 03A4 */ beql   $t3, $at, .LDA8
/* 03A8 */ lw     $ra, 0x34($sp)
/* 03AC */ lbu    $t4, 0xAF($s1)
/* 03B0 */ ori    $t5, $t4, 0x8
/* 03B4 */ sb     $t5, 0xAF($s1)
/* 03B8 */ lw     $t6, 0x9C($s0)
/* 03BC */ bnel   $t6, $zero, .L400
/* 03C0 */ lw     $a1, 0x5C($sp)
/* 03C4 */ lw     $t7, 0x98($s0)
/* 03C8 */ beql   $t7, $zero, .L400
/* 03CC */ lw     $a1, 0x5C($sp)
/* 03D0 */ lw     $t9, GOT_bitTableGet($gp)
/* 03D4 */ lw     $t8, 0x60($sp)
/* 03D8 */ jalr   $t9
/* 03DC */ lh     $a0, 0x1E($t8)
/* 03E0 */ beqz   $v0, .L3FC
/* 03E4 */ lw     $gp, 0x30($sp)
/* 03E8 */ addiu  $t0, $zero, 0x1
/* 03EC */ sw     $t0, 0x9C($s0)
/* 03F0 */ lw     $t9, 0x60($sp)
/* 03F4 */ lbu    $t1, 0x20($t9)
/* 03F8 */ sw     $t1, 0xAC($s0)
.L3FC:
/* 03FC */ lw     $a1, 0x5C($sp)
.L400:
/* 0400 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0404 */ addiu  $a0, $s1, 0x18
/* 0408 */ addiu  $a1, $a1, 0x18
/* 040C */ sw     $a1, 0x38($sp)
/* 0410 */ jalr   $t9
/* 0414 */ sw     $a0, 0x3C($sp)
/* 0418 */ lw     $t2, 0x60($sp)
/* 041C */ lw     $gp, 0x30($sp)
/* 0420 */ or     $v1, $zero, $zero
/* 0424 */ lh     $t3, 0x18($t2)
/* 0428 */ mtc1   $t3, $f8
/* 042C */ nop
/* 0430 */ cvt.s.w $f10, $f8
/* 0434 */ c.lt.s $f0, $f10
/* 0438 */ nop
/* 043C */ bc1f   .L448
/* 0440 */ nop
/* 0444 */ addiu  $v1, $zero, 0x1
.L448:
/* 0448 */ bnel   $v1, $zero, .L474
/* 044C */ lw     $t4, 0xAC($s0)
/* 0450 */ lw     $v0, 0xAC($s0)
/* 0454 */ addiu  $at, $zero, 0x4
/* 0458 */ beq    $v0, $at, .L470
/* 045C */ addiu  $at, $zero, 0x5
/* 0460 */ beql   $v0, $at, .L474
/* 0464 */ lw     $t4, 0xAC($s0)
/* 0468 */ bnez   $v0, .LA14
/* 046C */ slti   $at, $v0, 0x8
.L470:
/* 0470 */ lw     $t4, 0xAC($s0)
.L474:
/* 0474 */ sltiu  $at, $t4, 0xD
/* 0478 */ beqz   $at, .L9F4
/* 047C */ nop
/* 0480 */ lw     $at, GOT_ro($gp)
/* 0484 */ sll    $t4, $t4, 2
/* 0488 */ addu   $at, $at, $t4
/* 048C */ lw     $t4, %lo(jtbl_124)($at)
/* 0490 */ addu   $t4, $t4, $gp
/* 0494 */ jr     $t4
/* 0498 */ nop
.L49C:
/* 049C */ sw     $zero, 0x98($s0)
.L4A0:
/* 04A0 */ beqz   $v1, .L4D4
/* 04A4 */ nop
/* 04A8 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 04AC */ lw     $a0, 0xAC($s0)
/* 04B0 */ or     $a1, $s1, $zero
/* 04B4 */ lw     $t5, 0x0($t5)
/* 04B8 */ addiu  $a2, $zero, -0x1
/* 04BC */ addiu  $a0, $a0, 0x1
/* 04C0 */ lw     $t6, 0x0($t5)
/* 04C4 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 04C8 */ jalr   $t9
/* 04CC */ nop
/* 04D0 */ lw     $gp, 0x30($sp)
.L4D4:
/* 04D4 */ lw     $t9, GOT_text($gp)
/* 04D8 */ or     $a0, $s1, $zero
/* 04DC */ or     $a1, $s0, $zero
/* 04E0 */ addiu  $t9, $t9, %lo(CFCloudBaby_checkSidekick)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x30($sp)
/* 04F0 */ addiu  $t7, $zero, 0x1
/* 04F4 */ b      .LD30
/* 04F8 */ sw     $t7, 0x98($s0)
.L4FC:
/* 04FC */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0500 */ addiu  $a0, $zero, 0x1
/* 0504 */ or     $a1, $s1, $zero
/* 0508 */ lw     $t8, 0x0($t8)
/* 050C */ addiu  $a2, $zero, -0x1
/* 0510 */ lw     $t0, 0x0($t8)
/* 0514 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0518 */ jalr   $t9
/* 051C */ nop
/* 0520 */ lw     $gp, 0x30($sp)
/* 0524 */ addiu  $a0, $zero, 0x8
/* 0528 */ b      .LD30
/* 052C */ sw     $a0, 0xAC($s0)
.L530:
/* 0530 */ lw     $t1, 0xA4($s0)
/* 0534 */ lui    $a1, 0x3BD1
/* 0538 */ ori    $a1, $a1, 0xB717
/* 053C */ beqz   $t1, .L56C
/* 0540 */ or     $a0, $s1, $zero
/* 0544 */ sw     $zero, 0xA8($s0)
/* 0548 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 054C */ lw     $a2, GOT_D_8008C958($gp)
/* 0550 */ or     $a3, $zero, $zero
/* 0554 */ jalr   $t9
/* 0558 */ lw     $a2, 0x0($a2)
/* 055C */ lw     $gp, 0x30($sp)
/* 0560 */ sltiu  $t2, $v0, 0x1
/* 0564 */ b      .L648
/* 0568 */ sw     $t2, 0xA4($s0)
.L56C:
/* 056C */ lw     $t9, GOT_mathRnd($gp)
/* 0570 */ or     $a0, $zero, $zero
/* 0574 */ addiu  $a1, $zero, 0xA
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ addiu  $at, $zero, 0x1
/* 0584 */ bne    $v0, $at, .L62C
/* 0588 */ lw     $gp, 0x30($sp)
/* 058C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0590 */ lw     $a0, 0x3C($sp)
/* 0594 */ lw     $a1, 0x38($sp)
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ lw     $t3, 0x60($sp)
/* 05A4 */ lw     $gp, 0x30($sp)
/* 05A8 */ or     $a0, $s1, $zero
/* 05AC */ lh     $t4, 0x1A($t3)
/* 05B0 */ mtc1   $t4, $f16
/* 05B4 */ nop
/* 05B8 */ cvt.s.w $f18, $f16
/* 05BC */ c.lt.s $f0, $f18
/* 05C0 */ nop
/* 05C4 */ bc1f   .L62C
/* 05C8 */ nop
/* 05CC */ mtc1   $zero, $f14
/* 05D0 */ lw     $t9, GOT_objSetAnim($gp)
/* 05D4 */ addiu  $a1, $zero, 0x12
/* 05D8 */ mfc1   $a2, $f14
/* 05DC */ jalr   $t9
/* 05E0 */ or     $a3, $zero, $zero
/* 05E4 */ lw     $gp, 0x30($sp)
/* 05E8 */ sw     $zero, 0x10($sp)
/* 05EC */ sw     $zero, 0x14($sp)
/* 05F0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 05F4 */ sw     $zero, 0x18($sp)
/* 05F8 */ or     $a0, $s1, $zero
/* 05FC */ lw     $t5, 0x0($t5)
/* 0600 */ addiu  $a1, $zero, 0x8B
/* 0604 */ addiu  $a2, $zero, 0x7E
/* 0608 */ lw     $t6, 0x0($t5)
/* 060C */ or     $a3, $zero, $zero
/* 0610 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0614 */ jalr   $t9
/* 0618 */ nop
/* 061C */ lw     $gp, 0x30($sp)
/* 0620 */ addiu  $t7, $zero, 0x1
/* 0624 */ b      .L648
/* 0628 */ sw     $t7, 0xA4($s0)
.L62C:
/* 062C */ lw     $t9, GOT_text($gp)
/* 0630 */ or     $a0, $s1, $zero
/* 0634 */ lw     $a1, 0x5C($sp)
/* 0638 */ addiu  $t9, $t9, %lo(CFCloudBaby_turnTo)
/* 063C */ jalr   $t9
/* 0640 */ or     $a2, $s0, $zero
/* 0644 */ lw     $gp, 0x30($sp)
.L648:
/* 0648 */ lw     $t8, 0xA4($s0)
/* 064C */ lui    $at, 0x3F00
/* 0650 */ beqz   $t8, .L690
/* 0654 */ nop
/* 0658 */ mtc1   $at, $f4
/* 065C */ lwc1   $f6, 0x98($s1)
/* 0660 */ or     $a0, $s1, $zero
/* 0664 */ c.lt.s $f4, $f6
/* 0668 */ nop
/* 066C */ bc1f   .L690
/* 0670 */ nop
/* 0674 */ lw     $t9, GOT_objSetAttack($gp)
/* 0678 */ addiu  $a1, $zero, 0x9
/* 067C */ addiu  $a2, $zero, 0x1
/* 0680 */ jalr   $t9
/* 0684 */ or     $a3, $zero, $zero
/* 0688 */ b      .L6A4
/* 068C */ lw     $gp, 0x30($sp)
.L690:
/* 0690 */ lw     $t9, GOT_objClearAttack($gp)
/* 0694 */ or     $a0, $s1, $zero
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x30($sp)
.L6A4:
/* 06A4 */ lw     $t9, GOT_text($gp)
/* 06A8 */ or     $a0, $s1, $zero
/* 06AC */ or     $a1, $s0, $zero
/* 06B0 */ addiu  $t9, $t9, %lo(CFCloudBaby_checkSidekick)
/* 06B4 */ jalr   $t9
/* 06B8 */ nop
/* 06BC */ b      .LD30
/* 06C0 */ lw     $gp, 0x30($sp)
.L6C4:
/* 06C4 */ lw     $t1, GOT_gDLL_hud($gp)
/* 06C8 */ addiu  $t0, $zero, 0x5
/* 06CC */ sw     $t0, 0x10($sp)
/* 06D0 */ lw     $t1, 0x0($t1)
/* 06D4 */ or     $a0, $zero, $zero
/* 06D8 */ addiu  $a1, $zero, 0x5
/* 06DC */ lw     $t2, 0x0($t1)
/* 06E0 */ addiu  $a2, $zero, 0x571
/* 06E4 */ addiu  $a3, $zero, 0x572
/* 06E8 */ lw     $t9, 0x54($t2)  # gDLL_hud[20]
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ lw     $gp, 0x30($sp)
/* 06F8 */ addiu  $a0, $zero, 0x901
/* 06FC */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $gp, 0x30($sp)
/* 070C */ addiu  $a0, $zero, 0x901
/* 0710 */ lw     $t9, GOT_bitTableGet($gp)
/* 0714 */ jalr   $t9
/* 0718 */ nop
/* 071C */ lw     $gp, 0x30($sp)
/* 0720 */ addiu  $t3, $zero, 0x5
/* 0724 */ subu   $a0, $t3, $v0
/* 0728 */ lw     $t4, GOT_gDLL_hud($gp)
/* 072C */ lw     $t4, 0x0($t4)
/* 0730 */ lw     $t5, 0x0($t4)
/* 0734 */ lw     $t9, 0x58($t5)  # gDLL_hud[21]
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $gp, 0x30($sp)
/* 0744 */ lh     $t6, 0xB8($s0)
/* 0748 */ addiu  $a0, $zero, 0x4
/* 074C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0750 */ sh     $t6, 0x0($s1)
/* 0754 */ or     $a1, $s1, $zero
/* 0758 */ lw     $t7, 0x0($t7)
/* 075C */ addiu  $a2, $zero, -0x1
/* 0760 */ lw     $t8, 0x0($t7)
/* 0764 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ lw     $gp, 0x30($sp)
/* 0774 */ addiu  $t0, $zero, 0x1
/* 0778 */ sw     $t0, 0x0($s0)
/* 077C */ lw     $t9, GOT_bitTableSet($gp)
/* 0780 */ lw     $t1, 0x60($sp)
/* 0784 */ addiu  $a1, $zero, 0x1
/* 0788 */ jalr   $t9
/* 078C */ lh     $a0, 0x1E($t1)
/* 0790 */ lw     $gp, 0x30($sp)
/* 0794 */ b      .LD30
/* 0798 */ sw     $zero, 0xDC($s1)
.L79C:
/* 079C */ lw     $t9, GOT_objClearAttack($gp)
/* 07A0 */ or     $a0, $s1, $zero
/* 07A4 */ jalr   $t9
/* 07A8 */ nop
/* 07AC */ lbu    $t2, 0xAF($s1)
/* 07B0 */ lw     $gp, 0x30($sp)
/* 07B4 */ andi   $t3, $t2, 0xFFF7
/* 07B8 */ sb     $t3, 0xAF($s1)
/* 07BC */ lw     $t9, GOT_vec3fDistance($gp)
/* 07C0 */ lw     $a1, 0x38($sp)
/* 07C4 */ lw     $a0, 0x3C($sp)
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ lw     $t4, 0x60($sp)
/* 07D4 */ lw     $gp, 0x30($sp)
/* 07D8 */ lh     $t5, 0x1A($t4)
/* 07DC */ mtc1   $t5, $f8
/* 07E0 */ nop
/* 07E4 */ cvt.s.w $f10, $f8
/* 07E8 */ c.lt.s $f0, $f10
/* 07EC */ nop
/* 07F0 */ bc1fl  .L904
/* 07F4 */ lw     $t1, 0xB4($s0)
/* 07F8 */ lbu    $t6, 0xAF($s1)
/* 07FC */ andi   $t7, $t6, 0x1
/* 0800 */ beql   $t7, $zero, .L904
/* 0804 */ lw     $t1, 0xB4($s0)
/* 0808 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 080C */ or     $a0, $zero, $zero
/* 0810 */ ori    $a1, $zero, 0x8000
/* 0814 */ jalr   $t9
/* 0818 */ nop
/* 081C */ lw     $gp, 0x30($sp)
/* 0820 */ lh     $t8, 0xB8($s0)
/* 0824 */ addiu  $a0, $zero, 0x4
/* 0828 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 082C */ sh     $t8, 0x0($s1)
/* 0830 */ or     $a1, $s1, $zero
/* 0834 */ lw     $t9, 0x0($t9)
/* 0838 */ addiu  $a2, $zero, -0x1
/* 083C */ lw     $t0, 0x0($t9)
/* 0840 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ lw     $gp, 0x30($sp)
/* 0850 */ addiu  $t1, $zero, 0x1
/* 0854 */ sw     $t1, 0x0($s0)
/* 0858 */ lw     $t3, GOT_gDLL_hud($gp)
/* 085C */ addiu  $t2, $zero, 0x5
/* 0860 */ sw     $t2, 0x10($sp)
/* 0864 */ lw     $t3, 0x0($t3)
/* 0868 */ or     $a0, $zero, $zero
/* 086C */ addiu  $a1, $zero, 0x5
/* 0870 */ lw     $t4, 0x0($t3)
/* 0874 */ addiu  $a2, $zero, 0x571
/* 0878 */ addiu  $a3, $zero, 0x572
/* 087C */ lw     $t9, 0x54($t4)  # gDLL_hud[20]
/* 0880 */ jalr   $t9
/* 0884 */ nop
/* 0888 */ lw     $gp, 0x30($sp)
/* 088C */ addiu  $a0, $zero, 0x901
/* 0890 */ lw     $t9, GOT_bitTableIncrement($gp)
/* 0894 */ jalr   $t9
/* 0898 */ nop
/* 089C */ lw     $gp, 0x30($sp)
/* 08A0 */ addiu  $a0, $zero, 0x901
/* 08A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ lw     $gp, 0x30($sp)
/* 08B4 */ addiu  $t5, $zero, 0x5
/* 08B8 */ subu   $a0, $t5, $v0
/* 08BC */ lw     $t6, GOT_gDLL_hud($gp)
/* 08C0 */ lw     $t6, 0x0($t6)
/* 08C4 */ lw     $t7, 0x0($t6)
/* 08C8 */ lw     $t9, 0x58($t7)  # gDLL_hud[21]
/* 08CC */ jalr   $t9
/* 08D0 */ nop
/* 08D4 */ lw     $gp, 0x30($sp)
/* 08D8 */ addiu  $t8, $zero, 0xC
/* 08DC */ sw     $t8, 0xAC($s0)
/* 08E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 08E4 */ lw     $t0, 0x60($sp)
/* 08E8 */ addiu  $a1, $zero, 0x1
/* 08EC */ jalr   $t9
/* 08F0 */ lh     $a0, 0x1E($t0)
/* 08F4 */ lw     $gp, 0x30($sp)
/* 08F8 */ b      .LD30
/* 08FC */ sw     $zero, 0xDC($s1)
/* 0900 */ lw     $t1, 0xB4($s0)
.L904:
/* 0904 */ lw     $a0, 0x58($sp)
/* 0908 */ beqz   $t1, .L9F4
/* 090C */ nop
/* 0910 */ lw     $t2, 0x68($a0)
/* 0914 */ lw     $t3, 0x0($t2)
/* 0918 */ lw     $t9, 0x64($t3)
/* 091C */ jalr   $t9
/* 0920 */ nop
/* 0924 */ bnez   $v0, .L9C8
/* 0928 */ lw     $gp, 0x30($sp)
/* 092C */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0930 */ or     $a0, $s1, $zero
/* 0934 */ lui    $a1, 0x3F00
/* 0938 */ jalr   $t9
/* 093C */ addiu  $a2, $s0, 0x90
/* 0940 */ lw     $gp, 0x30($sp)
/* 0944 */ lui    $at, 0x3F00
/* 0948 */ mtc1   $at, $f16
/* 094C */ lw     $t9, GOT_text($gp)
/* 0950 */ lw     $a1, 0x100($s0)
/* 0954 */ lw     $a2, 0x104($s0)
/* 0958 */ lw     $a3, 0x108($s0)
/* 095C */ addiu  $t9, $t9, %lo(CFCloudBaby_moveTo)
/* 0960 */ or     $a0, $s1, $zero
/* 0964 */ jalr   $t9
/* 0968 */ swc1   $f16, 0x10($sp)
/* 096C */ beqz   $v0, .L980
/* 0970 */ lw     $gp, 0x30($sp)
/* 0974 */ lbu    $t4, 0xB0($s0)
/* 0978 */ sw     $zero, 0xB4($s0)
/* 097C */ sw     $t4, 0xAC($s0)
.L980:
/* 0980 */ lw     $t5, GOT_D_8008C950($gp)
/* 0984 */ or     $a0, $s1, $zero
/* 0988 */ lw     $a1, 0x90($s0)
/* 098C */ lbu    $t5, 0x0($t5)
/* 0990 */ lui    $at, 0x4F80
/* 0994 */ mtc1   $t5, $f18
/* 0998 */ bgez   $t5, .L9AC
/* 099C */ cvt.s.w $f18, $f18
/* 09A0 */ mtc1   $at, $f4
/* 09A4 */ nop
/* 09A8 */ add.s  $f18, $f18, $f4
.L9AC:
/* 09AC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 09B0 */ mfc1   $a2, $f18
/* 09B4 */ or     $a3, $zero, $zero
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ b      .LD30
/* 09C4 */ lw     $gp, 0x30($sp)
.L9C8:
/* 09C8 */ lbu    $t6, 0xAF($s1)
/* 09CC */ lw     $t9, GOT_text($gp)
/* 09D0 */ or     $a0, $s1, $zero
/* 09D4 */ andi   $t7, $t6, 0xFFF7
/* 09D8 */ sb     $t7, 0xAF($s1)
/* 09DC */ addiu  $t9, $t9, %lo(CFCloudBaby_turnTo)
/* 09E0 */ lw     $a1, 0x58($sp)
/* 09E4 */ jalr   $t9
/* 09E8 */ or     $a2, $s0, $zero
/* 09EC */ b      .LD30
/* 09F0 */ lw     $gp, 0x30($sp)
.L9F4:
/* 09F4 */ lw     $t9, GOT_text($gp)
/* 09F8 */ or     $a0, $s1, $zero
/* 09FC */ lw     $a1, 0x5C($sp)
/* 0A00 */ addiu  $t9, $t9, %lo(CFCloudBaby_turnTo)
/* 0A04 */ jalr   $t9
/* 0A08 */ or     $a2, $s0, $zero
/* 0A0C */ b      .LD30
/* 0A10 */ lw     $gp, 0x30($sp)
.LA14:
/* 0A14 */ bnez   $at, .LD08
/* 0A18 */ addiu  $a0, $zero, 0x8
/* 0A1C */ beq    $v0, $a0, .LA40
/* 0A20 */ addiu  $at, $zero, 0x9
/* 0A24 */ beq    $v0, $at, .LC04
/* 0A28 */ addiu  $at, $zero, 0xA
/* 0A2C */ beq    $v0, $at, .LCBC
/* 0A30 */ addiu  $at, $zero, 0xB
/* 0A34 */ bne    $v0, $at, .LCE8
/* 0A38 */ nop
/* 0A3C */ sw     $a0, 0xAC($s0)
.LA40:
/* 0A40 */ lw     $a0, 0x5C($sp)
/* 0A44 */ addiu  $a1, $zero, 0xF
/* 0A48 */ lw     $t8, 0x68($a0)
/* 0A4C */ lw     $t0, 0x0($t8)
/* 0A50 */ lw     $t9, 0x10C($t0)
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ lw     $gp, 0x30($sp)
/* 0A60 */ beqz   $v0, .LA8C
/* 0A64 */ or     $a0, $v0, $zero
/* 0A68 */ lw     $t1, 0x68($v0)
/* 0A6C */ or     $a1, $s1, $zero
/* 0A70 */ addiu  $a2, $zero, 0x700
/* 0A74 */ lw     $t2, 0x0($t1)
/* 0A78 */ lw     $t9, 0x24($t2)
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ lw     $gp, 0x30($sp)
/* 0A88 */ sw     $v0, 0x54($sp)
.LA8C:
/* 0A8C */ lw     $t3, 0x54($sp)
/* 0A90 */ beqz   $t3, .LD30
/* 0A94 */ nop
/* 0A98 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0A9C */ lw     $a0, 0x3C($sp)
/* 0AA0 */ addiu  $a1, $t3, 0x18
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $t4, 0x60($sp)
/* 0AB0 */ lw     $gp, 0x30($sp)
/* 0AB4 */ addiu  $t6, $zero, 0x9
/* 0AB8 */ lh     $t5, 0x18($t4)
/* 0ABC */ mtc1   $t5, $f6
/* 0AC0 */ nop
/* 0AC4 */ cvt.s.w $f8, $f6
/* 0AC8 */ c.lt.s $f0, $f8
/* 0ACC */ nop
/* 0AD0 */ bc1f   .LD30
/* 0AD4 */ nop
/* 0AD8 */ sw     $t6, 0xAC($s0)
/* 0ADC */ lw     $t9, GOT_objGetAngleTo($gp)
/* 0AE0 */ lw     $a1, 0x54($sp)
/* 0AE4 */ or     $a0, $s1, $zero
/* 0AE8 */ jalr   $t9
/* 0AEC */ or     $a2, $zero, $zero
/* 0AF0 */ lh     $t7, 0x0($s1)
/* 0AF4 */ lw     $v1, 0x54($sp)
/* 0AF8 */ lw     $gp, 0x30($sp)
/* 0AFC */ addu   $t8, $v0, $t7
/* 0B00 */ sh     $t8, 0xB8($s0)
/* 0B04 */ lwc1   $f16, 0xC($s1)
/* 0B08 */ lwc1   $f10, 0xC($v1)
/* 0B0C */ mtc1   $zero, $f14
/* 0B10 */ sub.s  $f18, $f10, $f16
/* 0B14 */ swc1   $f18, 0x84($s0)
/* 0B18 */ lwc1   $f2, 0x84($s0)
/* 0B1C */ lwc1   $f6, 0x14($s1)
/* 0B20 */ lwc1   $f4, 0x14($v1)
/* 0B24 */ c.eq.s $f14, $f2
/* 0B28 */ sub.s  $f8, $f4, $f6
/* 0B2C */ bc1f   .LB48
/* 0B30 */ swc1   $f8, 0x88($s0)
/* 0B34 */ lwc1   $f10, 0x88($s0)
/* 0B38 */ c.eq.s $f14, $f10
/* 0B3C */ nop
/* 0B40 */ bc1tl  .LDA8
/* 0B44 */ lw     $ra, 0x34($sp)
.LB48:
/* 0B48 */ mul.s  $f16, $f2, $f2
/* 0B4C */ lwc1   $f0, 0x88($s0)
/* 0B50 */ lw     $t9, GOT_sqrtf($gp)
/* 0B54 */ mul.s  $f18, $f0, $f0
/* 0B58 */ jalr   $t9
/* 0B5C */ add.s  $f12, $f16, $f18
/* 0B60 */ lui    $at, 0x3F00
/* 0B64 */ mtc1   $at, $f12
/* 0B68 */ lui    $at, 0x4190
/* 0B6C */ mtc1   $at, $f6
/* 0B70 */ div.s  $f4, $f0, $f12
/* 0B74 */ lwc1   $f16, 0x84($s0)
/* 0B78 */ lw     $gp, 0x30($sp)
/* 0B7C */ mtc1   $zero, $f14
/* 0B80 */ or     $a0, $s1, $zero
/* 0B84 */ addiu  $a1, $zero, 0x9
/* 0B88 */ mfc1   $a2, $f14
/* 0B8C */ or     $a3, $zero, $zero
/* 0B90 */ div.s  $f2, $f12, $f0
/* 0B94 */ sub.s  $f8, $f4, $f6
/* 0B98 */ lwc1   $f4, 0x88($s0)
/* 0B9C */ trunc.w.s $f10, $f8
/* 0BA0 */ mfc1   $t1, $f10
/* 0BA4 */ nop
/* 0BA8 */ sh     $t1, 0xBA($s0)
/* 0BAC */ mul.s  $f18, $f16, $f2
/* 0BB0 */ nop
/* 0BB4 */ mul.s  $f6, $f4, $f2
/* 0BB8 */ swc1   $f18, 0x84($s0)
/* 0BBC */ swc1   $f6, 0x88($s0)
/* 0BC0 */ lw     $t9, GOT_objSetAnim($gp)
/* 0BC4 */ jalr   $t9
/* 0BC8 */ nop
/* 0BCC */ lw     $gp, 0x30($sp)
/* 0BD0 */ or     $a0, $s1, $zero
/* 0BD4 */ lui    $a1, 0x3F00
/* 0BD8 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0BDC */ addiu  $a2, $s0, 0x90
/* 0BE0 */ jalr   $t9
/* 0BE4 */ nop
/* 0BE8 */ lw     $t2, 0x54($sp)
/* 0BEC */ lw     $gp, 0x30($sp)
/* 0BF0 */ sw     $t2, 0xFC($s0)
/* 0BF4 */ lw     $t9, 0x54($sp)
/* 0BF8 */ lwc1   $f8, 0x8($t9)
/* 0BFC */ b      .LD30
/* 0C00 */ swc1   $f8, 0x94($s0)
.LC04:
/* 0C04 */ lh     $t3, 0xBA($s0)
/* 0C08 */ addiu  $t6, $zero, 0xA
/* 0C0C */ addiu  $t4, $t3, -0x1
/* 0C10 */ sh     $t4, 0xBA($s0)
/* 0C14 */ lh     $t5, 0xBA($s0)
/* 0C18 */ bgezl  $t5, .LC34
/* 0C1C */ lh     $v0, 0x0($s1)
/* 0C20 */ lh     $t7, 0xB8($s0)
/* 0C24 */ sw     $t6, 0xAC($s0)
/* 0C28 */ b      .LC74
/* 0C2C */ sh     $t7, 0x0($s1)
/* 0C30 */ lh     $v0, 0x0($s1)
.LC34:
/* 0C34 */ lh     $t8, 0xB8($s0)
/* 0C38 */ lwc1   $f10, 0xC($s1)
/* 0C3C */ lwc1   $f4, 0x14($s1)
/* 0C40 */ subu   $t0, $t8, $v0
/* 0C44 */ bgez   $t0, .LC54
/* 0C48 */ sra    $t1, $t0, 3
/* 0C4C */ addiu  $at, $t0, 0x7
/* 0C50 */ sra    $t1, $at, 3
.LC54:
/* 0C54 */ addu   $t2, $v0, $t1
/* 0C58 */ sh     $t2, 0x0($s1)
/* 0C5C */ lwc1   $f16, 0x84($s0)
/* 0C60 */ add.s  $f18, $f10, $f16
/* 0C64 */ swc1   $f18, 0xC($s1)
/* 0C68 */ lwc1   $f6, 0x88($s0)
/* 0C6C */ add.s  $f8, $f4, $f6
/* 0C70 */ swc1   $f8, 0x14($s1)
.LC74:
/* 0C74 */ lw     $t9, GOT_D_8008C950($gp)
/* 0C78 */ or     $a0, $s1, $zero
/* 0C7C */ lw     $a1, 0x90($s0)
/* 0C80 */ lbu    $t9, 0x0($t9)
/* 0C84 */ lui    $at, 0x4F80
/* 0C88 */ mtc1   $t9, $f10
/* 0C8C */ bgez   $t9, .LCA0
/* 0C90 */ cvt.s.w $f10, $f10
/* 0C94 */ mtc1   $at, $f16
/* 0C98 */ nop
/* 0C9C */ add.s  $f10, $f10, $f16
.LCA0:
/* 0CA0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0CA4 */ mfc1   $a2, $f10
/* 0CA8 */ or     $a3, $zero, $zero
/* 0CAC */ jalr   $t9
/* 0CB0 */ nop
/* 0CB4 */ b      .LD30
/* 0CB8 */ lw     $gp, 0x30($sp)
.LCBC:
/* 0CBC */ lw     $t3, GOT_gDLL_animseq($gp)
/* 0CC0 */ addiu  $a0, $zero, 0x3
/* 0CC4 */ or     $a1, $s1, $zero
/* 0CC8 */ lw     $t3, 0x0($t3)
/* 0CCC */ addiu  $a2, $zero, -0x1
/* 0CD0 */ lw     $t4, 0x0($t3)
/* 0CD4 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ b      .LD30
/* 0CE4 */ lw     $gp, 0x30($sp)
.LCE8:
/* 0CE8 */ lw     $t9, GOT_text($gp)
/* 0CEC */ or     $a0, $s1, $zero
/* 0CF0 */ lw     $a1, 0x5C($sp)
/* 0CF4 */ addiu  $t9, $t9, %lo(CFCloudBaby_turnTo)
/* 0CF8 */ jalr   $t9
/* 0CFC */ or     $a2, $s0, $zero
/* 0D00 */ b      .LD30
/* 0D04 */ lw     $gp, 0x30($sp)
.LD08:
/* 0D08 */ lw     $t5, 0x98($s0)
/* 0D0C */ beqz   $t5, .LD30
/* 0D10 */ nop
/* 0D14 */ lw     $t9, GOT_text($gp)
/* 0D18 */ or     $a0, $s1, $zero
/* 0D1C */ lw     $a1, 0x5C($sp)
/* 0D20 */ addiu  $t9, $t9, %lo(CFCloudBaby_turnTo)
/* 0D24 */ jalr   $t9
/* 0D28 */ or     $a2, $s0, $zero
/* 0D2C */ lw     $gp, 0x30($sp)
.LD30:
/* 0D30 */ lw     $t9, GOT_mathRnd($gp)
/* 0D34 */ or     $a0, $zero, $zero
/* 0D38 */ addiu  $a1, $zero, 0x1E
/* 0D3C */ jalr   $t9
/* 0D40 */ nop
/* 0D44 */ bnez   $v0, .LD8C
/* 0D48 */ lw     $gp, 0x30($sp)
/* 0D4C */ lw     $t9, GOT_mathRnd($gp)
/* 0D50 */ or     $a0, $zero, $zero
/* 0D54 */ addiu  $a1, $zero, 0x3
/* 0D58 */ jalr   $t9
/* 0D5C */ nop
/* 0D60 */ lw     $gp, 0x30($sp)
/* 0D64 */ sll    $t6, $v0, 1
/* 0D68 */ or     $a0, $s1, $zero
/* 0D6C */ lw     $t7, GOT_data($gp)
/* 0D70 */ lw     $t9, GOT_objStartDefaultJawSound($gp)
/* 0D74 */ addiu  $a1, $s0, 0x60
/* 0D78 */ addiu  $t7, $t7, %lo(data_0)
/* 0D7C */ addu   $t8, $t6, $t7
/* 0D80 */ jalr   $t9
/* 0D84 */ lh     $a2, 0x0($t8)
/* 0D88 */ lw     $gp, 0x30($sp)
.LD8C:
/* 0D8C */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 0D90 */ or     $a0, $s1, $zero
/* 0D94 */ addiu  $a1, $s0, 0x60
/* 0D98 */ jalr   $t9
/* 0D9C */ nop
/* 0DA0 */ lw     $gp, 0x30($sp)
.LDA4:
/* 0DA4 */ lw     $ra, 0x34($sp)
.LDA8:
/* 0DA8 */ lw     $s0, 0x28($sp)
/* 0DAC */ lw     $s1, 0x2C($sp)
/* 0DB0 */ jr     $ra
/* 0DB4 */ addiu  $sp, $sp, 0x68

# export 2
glabel CFCloudBaby_update
/* 0DB8 */ sw     $a0, 0x0($sp)
/* 0DBC */ jr     $ra
/* 0DC0 */ nop

# export 3
glabel CFCloudBaby_print
/* 0DC4 */ lui    $gp, 0x0
/* 0DC8 */ ori    $gp, $gp, 0x0
/* 0DCC */ nop
/* 0DD0 */ addiu  $sp, $sp, -0x28
/* 0DD4 */ sw     $ra, 0x24($sp)
/* 0DD8 */ sw     $gp, 0x20($sp)
/* 0DDC */ lb     $t6, 0x3F($sp)
/* 0DE0 */ lw     $t7, 0x38($sp)
/* 0DE4 */ lui    $at, 0x3F80
/* 0DE8 */ beql   $t6, $zero, .LE0C
/* 0DEC */ lw     $ra, 0x24($sp)
/* 0DF0 */ lw     $t9, GOT_objDrawModel($gp)
/* 0DF4 */ mtc1   $at, $f18
/* 0DF8 */ sw     $t7, 0x10($sp)
/* 0DFC */ jalr   $t9
/* 0E00 */ swc1   $f18, 0x14($sp)
/* 0E04 */ lw     $gp, 0x20($sp)
/* 0E08 */ lw     $ra, 0x24($sp)
.LE0C:
/* 0E0C */ addiu  $sp, $sp, 0x28
/* 0E10 */ jr     $ra
/* 0E14 */ nop

# export 4
glabel CFCloudBaby_free
/* 0E18 */ lui    $gp, 0x0
/* 0E1C */ ori    $gp, $gp, 0x0
/* 0E20 */ nop
/* 0E24 */ addiu  $sp, $sp, -0x20
/* 0E28 */ sw     $ra, 0x1C($sp)
/* 0E2C */ sw     $gp, 0x18($sp)
/* 0E30 */ sw     $a0, 0x20($sp)
/* 0E34 */ sw     $a1, 0x24($sp)
/* 0E38 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0E3C */ lw     $a0, 0x20($sp)
/* 0E40 */ addiu  $a1, $zero, 0x22
/* 0E44 */ jalr   $t9
/* 0E48 */ nop
/* 0E4C */ lw     $gp, 0x18($sp)
/* 0E50 */ lw     $a0, 0x20($sp)
/* 0E54 */ addiu  $a1, $zero, 0x4
/* 0E58 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0E5C */ jalr   $t9
/* 0E60 */ nop
/* 0E64 */ lw     $gp, 0x18($sp)
/* 0E68 */ lw     $ra, 0x1C($sp)
/* 0E6C */ addiu  $sp, $sp, 0x20
/* 0E70 */ jr     $ra
/* 0E74 */ nop

# export 5
glabel CFCloudBaby_getModelFlags
/* 0E78 */ sw     $a0, 0x0($sp)
/* 0E7C */ or     $v0, $zero, $zero
/* 0E80 */ jr     $ra
/* 0E84 */ nop

# export 6
glabel CFCloudBaby_getStateSize
/* 0E88 */ sw     $a0, 0x0($sp)
/* 0E8C */ sw     $a1, 0x4($sp)
/* 0E90 */ addiu  $v0, $zero, 0x218
/* 0E94 */ jr     $ra
/* 0E98 */ nop

# looks at the player or sidekick, eats the food, sends back state 4 when used with A
glabel CFCloudBaby_seqCallback
/* 0E9C */ lui    $gp, 0x0
/* 0EA0 */ ori    $gp, $gp, 0x0
/* 0EA4 */ nop
/* 0EA8 */ addiu  $sp, $sp, -0x50
/* 0EAC */ sw     $s1, 0x2C($sp)
/* 0EB0 */ or     $s1, $a0, $zero
/* 0EB4 */ sw     $ra, 0x34($sp)
/* 0EB8 */ sw     $gp, 0x30($sp)
/* 0EBC */ sw     $s0, 0x28($sp)
/* 0EC0 */ sw     $a1, 0x54($sp)
/* 0EC4 */ sw     $a2, 0x58($sp)
/* 0EC8 */ sw     $a3, 0x5C($sp)
/* 0ECC */ lw     $t6, 0x4C($s1)
/* 0ED0 */ addiu  $at, $zero, 0x4
/* 0ED4 */ lw     $t8, 0x58($sp)
/* 0ED8 */ sw     $t6, 0x3C($sp)
/* 0EDC */ lh     $t7, 0xB4($s1)
/* 0EE0 */ lw     $s0, 0xB8($s1)
/* 0EE4 */ bnel   $t7, $at, .LEF8
/* 0EE8 */ sb     $zero, 0x62($t8)
/* 0EEC */ b      .L1290
/* 0EF0 */ or     $v0, $zero, $zero
/* 0EF4 */ sb     $zero, 0x62($t8)
.LEF8:
/* 0EF8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0EFC */ jalr   $t9
/* 0F00 */ nop
/* 0F04 */ lw     $t9, 0x3C($sp)
/* 0F08 */ sw     $v0, 0x4C($sp)
/* 0F0C */ lwc1   $f4, 0xC($v0)
/* 0F10 */ lh     $v1, 0x18($t9)
/* 0F14 */ lwc1   $f6, 0x8($t9)
/* 0F18 */ lwc1   $f8, 0x14($v0)
/* 0F1C */ multu  $v1, $v1
/* 0F20 */ sub.s  $f0, $f4, $f6
/* 0F24 */ lwc1   $f10, 0x10($t9)
/* 0F28 */ lw     $gp, 0x30($sp)
/* 0F2C */ lw     $t0, 0x58($sp)
/* 0F30 */ sub.s  $f2, $f8, $f10
/* 0F34 */ mul.s  $f16, $f0, $f0
/* 0F38 */ addiu  $t2, $zero, 0x1
/* 0F3C */ mul.s  $f18, $f2, $f2
/* 0F40 */ mflo   $t1
/* 0F44 */ mtc1   $t1, $f6
/* 0F48 */ nop
/* 0F4C */ cvt.s.w $f8, $f6
/* 0F50 */ add.s  $f4, $f16, $f18
/* 0F54 */ c.lt.s $f4, $f8
/* 0F58 */ nop
/* 0F5C */ bc1fl  .LF70
/* 0F60 */ sb     $zero, 0x3B($sp)
/* 0F64 */ b      .LF70
/* 0F68 */ sb     $t2, 0x3B($sp)
/* 0F6C */ sb     $zero, 0x3B($sp)
.LF70:
/* 0F70 */ lb     $t3, 0x3B($sp)
/* 0F74 */ beql   $t3, $zero, .LFE0
/* 0F78 */ lw     $t6, 0xAC($s0)
/* 0F7C */ lw     $t9, GOT_mathRnd($gp)
/* 0F80 */ or     $a0, $zero, $zero
/* 0F84 */ addiu  $a1, $zero, 0xA
/* 0F88 */ jalr   $t9
/* 0F8C */ nop
/* 0F90 */ addiu  $at, $zero, 0x1
/* 0F94 */ lw     $gp, 0x30($sp)
/* 0F98 */ bne    $v0, $at, .LFDC
/* 0F9C */ lw     $t0, 0x58($sp)
/* 0FA0 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0FA4 */ sw     $zero, 0x10($sp)
/* 0FA8 */ sw     $zero, 0x14($sp)
/* 0FAC */ lw     $t4, 0x0($t4)
/* 0FB0 */ sw     $zero, 0x18($sp)
/* 0FB4 */ or     $a0, $s1, $zero
/* 0FB8 */ lw     $t5, 0x0($t4)
/* 0FBC */ addiu  $a1, $zero, 0x8C
/* 0FC0 */ addiu  $a2, $zero, 0x7E
/* 0FC4 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0FC8 */ or     $a3, $zero, $zero
/* 0FCC */ jalr   $t9
/* 0FD0 */ nop
/* 0FD4 */ lw     $gp, 0x30($sp)
/* 0FD8 */ lw     $t0, 0x58($sp)
.LFDC:
/* 0FDC */ lw     $t6, 0xAC($s0)
.LFE0:
/* 0FE0 */ sltiu  $at, $t6, 0xC
/* 0FE4 */ beql   $at, $zero, .L1290
/* 0FE8 */ or     $v0, $zero, $zero
/* 0FEC */ lw     $at, GOT_ro($gp)
/* 0FF0 */ sll    $t6, $t6, 2
/* 0FF4 */ addu   $at, $at, $t6
/* 0FF8 */ lw     $t6, %lo(jtbl_158)($at)
/* 0FFC */ addu   $t6, $t6, $gp
/* 1000 */ jr     $t6
/* 1004 */ nop
.L1008:
/* 1008 */ lbu    $t7, 0x8D($t0)
/* 100C */ addiu  $at, $zero, 0x1
/* 1010 */ bnel   $t7, $at, .L1080
/* 1014 */ lw     $v0, 0xFC($s0)
/* 1018 */ lw     $t8, 0xFC($s0)
/* 101C */ lw     $a0, 0x4C($sp)
/* 1020 */ beql   $t8, $zero, .L1080
/* 1024 */ lw     $v0, 0xFC($s0)
/* 1028 */ lw     $t2, 0x68($a0)
/* 102C */ addiu  $a1, $zero, 0xF
/* 1030 */ lw     $t3, 0x0($t2)
/* 1034 */ lw     $t9, 0x10C($t3)
/* 1038 */ jalr   $t9
/* 103C */ nop
/* 1040 */ lw     $t4, 0x68($v0)
/* 1044 */ lw     $gp, 0x30($sp)
/* 1048 */ or     $a0, $v0, $zero
/* 104C */ lw     $t5, 0x0($t4)
/* 1050 */ lw     $a1, 0xFC($s0)
/* 1054 */ lw     $t9, 0x28($t5)
/* 1058 */ jalr   $t9
/* 105C */ nop
/* 1060 */ lw     $gp, 0x30($sp)
/* 1064 */ lw     $a0, 0xFC($s0)
/* 1068 */ lw     $t9, GOT_objFreeObject($gp)
/* 106C */ jalr   $t9
/* 1070 */ nop
/* 1074 */ lw     $gp, 0x30($sp)
/* 1078 */ sw     $zero, 0xFC($s0)
/* 107C */ lw     $v0, 0xFC($s0)
.L1080:
/* 1080 */ addiu  $t6, $zero, 0xB
/* 1084 */ beql   $v0, $zero, .L10AC
/* 1088 */ sw     $t6, 0xAC($s0)
/* 108C */ lw     $at, GOT_ro($gp)
/* 1090 */ lwc1   $f10, 0x94($s0)
/* 1094 */ lwc1   $f16, %lo(ro_188)($at)
/* 1098 */ mul.s  $f18, $f10, $f16
/* 109C */ swc1   $f18, 0x94($s0)
/* 10A0 */ lwc1   $f6, 0x94($s0)
/* 10A4 */ swc1   $f6, 0x8($v0)
/* 10A8 */ sw     $t6, 0xAC($s0)
.L10AC:
/* 10AC */ lw     $t9, GOT_vec3fDistance($gp)
/* 10B0 */ lw     $a1, 0x4C($sp)
/* 10B4 */ addiu  $a0, $s1, 0x18
/* 10B8 */ jalr   $t9
/* 10BC */ addiu  $a1, $a1, 0x18
/* 10C0 */ lw     $t7, 0x3C($sp)
/* 10C4 */ lw     $gp, 0x30($sp)
/* 10C8 */ lh     $t8, 0x1A($t7)
/* 10CC */ mtc1   $t8, $f4
/* 10D0 */ nop
/* 10D4 */ cvt.s.w $f8, $f4
/* 10D8 */ c.lt.s $f0, $f8
/* 10DC */ nop
/* 10E0 */ bc1fl  .L1290
/* 10E4 */ or     $v0, $zero, $zero
/* 10E8 */ lbu    $t1, 0xAF($s1)
/* 10EC */ andi   $t2, $t1, 0x1
/* 10F0 */ beql   $t2, $zero, .L1290
/* 10F4 */ or     $v0, $zero, $zero
/* 10F8 */ lw     $t3, 0xFC($s0)
/* 10FC */ lw     $a0, 0x4C($sp)
/* 1100 */ beql   $t3, $zero, .L1160
/* 1104 */ addiu  $t8, $zero, 0x7
/* 1108 */ lw     $t5, 0x68($a0)
/* 110C */ addiu  $a1, $zero, 0xF
/* 1110 */ lw     $t9, 0x0($t5)
/* 1114 */ lw     $t9, 0x10C($t9)
/* 1118 */ jalr   $t9
/* 111C */ nop
/* 1120 */ lw     $t6, 0x68($v0)
/* 1124 */ lw     $gp, 0x30($sp)
/* 1128 */ or     $a0, $v0, $zero
/* 112C */ lw     $t7, 0x0($t6)
/* 1130 */ lw     $a1, 0xFC($s0)
/* 1134 */ lw     $t9, 0x28($t7)
/* 1138 */ jalr   $t9
/* 113C */ nop
/* 1140 */ lw     $gp, 0x30($sp)
/* 1144 */ lw     $a0, 0xFC($s0)
/* 1148 */ lw     $t9, GOT_objFreeObject($gp)
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ lw     $gp, 0x30($sp)
/* 1158 */ sw     $zero, 0xFC($s0)
/* 115C */ addiu  $t8, $zero, 0x7
.L1160:
/* 1160 */ sw     $t8, 0xAC($s0)
/* 1164 */ b      .L1290
/* 1168 */ addiu  $v0, $zero, 0x4
.L116C:
/* 116C */ lh     $t1, 0x7A($t0)
/* 1170 */ or     $a0, $s1, $zero
/* 1174 */ or     $a2, $zero, $zero
/* 1178 */ andi   $t2, $t1, 0xFFFD
/* 117C */ sh     $t2, 0x7A($t0)
/* 1180 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 1184 */ lw     $a1, 0x4C($sp)
/* 1188 */ jalr   $t9
/* 118C */ nop
/* 1190 */ lw     $gp, 0x30($sp)
/* 1194 */ sh     $v0, 0x38($sp)
/* 1198 */ or     $a0, $s1, $zero
/* 119C */ lw     $t9, GOT_objTurnHeadTo3d($gp)
/* 11A0 */ lw     $a1, 0x4C($sp)
/* 11A4 */ addiu  $a2, $s0, 0x3C
/* 11A8 */ jalr   $t9
/* 11AC */ addiu  $a3, $zero, 0x28
/* 11B0 */ lh     $t4, 0x38($sp)
/* 11B4 */ lh     $t3, 0x0($s1)
/* 11B8 */ lw     $gp, 0x30($sp)
/* 11BC */ lw     $t0, 0x58($sp)
/* 11C0 */ bgez   $t4, .L11D0
/* 11C4 */ sra    $t5, $t4, 3
/* 11C8 */ addiu  $at, $t4, 0x7
/* 11CC */ sra    $t5, $at, 3
.L11D0:
/* 11D0 */ addu   $t6, $t3, $t5
/* 11D4 */ sh     $t6, 0x0($s1)
/* 11D8 */ lb     $t7, 0x3B($sp)
/* 11DC */ addiu  $t1, $zero, 0x8
/* 11E0 */ beqz   $t7, .L11F8
/* 11E4 */ nop
/* 11E8 */ lbu    $t9, 0x9D($t0)
/* 11EC */ ori    $t8, $t9, 0x4
/* 11F0 */ b      .L128C
/* 11F4 */ sb     $t8, 0x9D($t0)
.L11F8:
/* 11F8 */ b      .L128C
/* 11FC */ sb     $t1, 0x9D($t0)
.L1200:
/* 1200 */ lh     $t2, 0x7A($t0)
/* 1204 */ andi   $t4, $t2, 0xFFFD
/* 1208 */ sh     $t4, 0x7A($t0)
/* 120C */ lw     $t9, GOT_objGetSidekick($gp)
/* 1210 */ jalr   $t9
/* 1214 */ nop
/* 1218 */ lw     $gp, 0x30($sp)
/* 121C */ or     $a0, $s1, $zero
/* 1220 */ or     $a1, $v0, $zero
/* 1224 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 1228 */ or     $a2, $zero, $zero
/* 122C */ jalr   $t9
/* 1230 */ nop
/* 1234 */ lw     $gp, 0x30($sp)
/* 1238 */ sh     $v0, 0x38($sp)
/* 123C */ lw     $t9, GOT_objGetSidekick($gp)
/* 1240 */ jalr   $t9
/* 1244 */ nop
/* 1248 */ lw     $gp, 0x30($sp)
/* 124C */ or     $a0, $s1, $zero
/* 1250 */ or     $a1, $v0, $zero
/* 1254 */ lw     $t9, GOT_objTurnHeadTo3d($gp)
/* 1258 */ addiu  $a2, $s0, 0x3C
/* 125C */ addiu  $a3, $zero, 0x28
/* 1260 */ jalr   $t9
/* 1264 */ nop
/* 1268 */ lh     $t5, 0x38($sp)
/* 126C */ lh     $t3, 0x0($s1)
/* 1270 */ lw     $gp, 0x30($sp)
/* 1274 */ bgez   $t5, .L1284
/* 1278 */ sra    $t6, $t5, 3
/* 127C */ addiu  $at, $t5, 0x7
/* 1280 */ sra    $t6, $at, 3
.L1284:
/* 1284 */ addu   $t7, $t3, $t6
/* 1288 */ sh     $t7, 0x0($s1)
.L128C:
/* 128C */ or     $v0, $zero, $zero
.L1290:
/* 1290 */ lw     $ra, 0x34($sp)
/* 1294 */ lw     $s0, 0x28($sp)
/* 1298 */ lw     $s1, 0x2C($sp)
/* 129C */ jr     $ra
/* 12A0 */ addiu  $sp, $sp, 0x50

# is it not on its way out yet?
# export 7
glabel CFCloudBaby_isNotFlying
/* 12A4 */ lw     $v1, 0xB8($a0)
/* 12A8 */ lbu    $v0, 0x214($v1)
/* 12AC */ andi   $t6, $v0, 0x1
/* 12B0 */ sltiu  $v0, $t6, 0x1
/* 12B4 */ jr     $ra
/* 12B8 */ nop

# sends it off if it is in state 6
# export 8
glabel CFCloudBaby_release
/* 12BC */ lw     $v1, 0xB8($a0)
/* 12C0 */ addiu  $at, $zero, 0x6
/* 12C4 */ addiu  $t7, $zero, 0x1
/* 12C8 */ lw     $t6, 0xAC($v1)
/* 12CC */ or     $v0, $zero, $zero
/* 12D0 */ bne    $t6, $at, .L12E4
/* 12D4 */ nop
/* 12D8 */ sw     $t7, 0x0($v1)
/* 12DC */ jr     $ra
/* 12E0 */ addiu  $v0, $zero, 0x1
.L12E4:
/* 12E4 */ jr     $ra
/* 12E8 */ nop

# turns to an object with head and body and the turning animation
glabel CFCloudBaby_turnTo
/* 12EC */ lui    $gp, 0x0
/* 12F0 */ ori    $gp, $gp, 0x0
/* 12F4 */ nop
/* 12F8 */ addiu  $sp, $sp, -0x50
/* 12FC */ sw     $ra, 0x1C($sp)
/* 1300 */ sw     $gp, 0x18($sp)
/* 1304 */ sw     $a1, 0x54($sp)
/* 1308 */ sw     $a2, 0x58($sp)
/* 130C */ lw     $t9, GOT_objTurnHeadTo($gp)
/* 1310 */ lw     $a1, 0x54($sp)
/* 1314 */ addiu  $a2, $sp, 0x28
/* 1318 */ addiu  $a3, $zero, 0x5A
/* 131C */ jalr   $t9
/* 1320 */ sw     $a0, 0x50($sp)
/* 1324 */ lw     $gp, 0x18($sp)
/* 1328 */ lw     $a0, 0x50($sp)
/* 132C */ lw     $a1, 0x54($sp)
/* 1330 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 1334 */ or     $a2, $zero, $zero
/* 1338 */ jalr   $t9
/* 133C */ nop
/* 1340 */ lw     $a0, 0x50($sp)
/* 1344 */ sra    $v1, $v0, 3
/* 1348 */ sll    $t6, $v1, 16
/* 134C */ lh     $t8, 0x0($a0)
/* 1350 */ sra    $t7, $t6, 16
/* 1354 */ lw     $gp, 0x18($sp)
/* 1358 */ lw     $t0, 0x58($sp)
/* 135C */ slti   $at, $t7, -0xC7
/* 1360 */ addu   $t9, $t8, $t7
/* 1364 */ or     $v1, $t7, $zero
/* 1368 */ bnez   $at, .L13CC
/* 136C */ sh     $t9, 0x0($a0)
/* 1370 */ slti   $at, $t7, 0xC8
/* 1374 */ beql   $at, $zero, .L13D0
/* 1378 */ lw     $t2, 0xA8($t0)
/* 137C */ lw     $t1, 0xA8($t0)
/* 1380 */ lui    $a1, 0x3BD1
/* 1384 */ ori    $a1, $a1, 0xB717
/* 1388 */ beqz   $t1, .L13B0
/* 138C */ nop
/* 1390 */ sw     $zero, 0xA8($t0)
/* 1394 */ lw     $t9, GOT_objSetAnim($gp)
/* 1398 */ or     $a1, $zero, $zero
/* 139C */ addiu  $a2, $zero, 0x0
/* 13A0 */ jalr   $t9
/* 13A4 */ or     $a3, $zero, $zero
/* 13A8 */ b      .L1454
/* 13AC */ lw     $gp, 0x18($sp)
.L13B0:
/* 13B0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 13B4 */ lw     $a2, GOT_D_8008C958($gp)
/* 13B8 */ or     $a3, $zero, $zero
/* 13BC */ jalr   $t9
/* 13C0 */ lw     $a2, 0x0($a2)
/* 13C4 */ b      .L1454
/* 13C8 */ lw     $gp, 0x18($sp)
.L13CC:
/* 13CC */ lw     $t2, 0xA8($t0)
.L13D0:
/* 13D0 */ addiu  $t3, $zero, 0x1
/* 13D4 */ bnez   $t2, .L13FC
/* 13D8 */ nop
/* 13DC */ sw     $t3, 0xA8($t0)
/* 13E0 */ lw     $t9, GOT_objSetAnim($gp)
/* 13E4 */ addiu  $a1, $zero, 0x9
/* 13E8 */ addiu  $a2, $zero, 0x0
/* 13EC */ jalr   $t9
/* 13F0 */ or     $a3, $zero, $zero
/* 13F4 */ b      .L1454
/* 13F8 */ lw     $gp, 0x18($sp)
.L13FC:
/* 13FC */ blez   $v1, .L1414
/* 1400 */ negu   $v0, $v1
/* 1404 */ sra    $v0, $v1, 2
/* 1408 */ sll    $t4, $v0, 16
/* 140C */ b      .L1420
/* 1410 */ sra    $v0, $t4, 16
.L1414:
/* 1414 */ sra    $t6, $v0, 2
/* 1418 */ sll    $t7, $t6, 16
/* 141C */ sra    $v0, $t7, 16
.L1420:
/* 1420 */ mtc1   $v0, $f4
/* 1424 */ lw     $at, GOT_ro($gp)
/* 1428 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 142C */ cvt.s.w $f6, $f4
/* 1430 */ lwc1   $f8, %lo(ro_18C)($at)
/* 1434 */ lw     $a2, GOT_D_8008C958($gp)
/* 1438 */ or     $a3, $zero, $zero
/* 143C */ lw     $a2, 0x0($a2)
/* 1440 */ div.s  $f10, $f6, $f8
/* 1444 */ mfc1   $a1, $f10
/* 1448 */ jalr   $t9
/* 144C */ nop
/* 1450 */ lw     $gp, 0x18($sp)
.L1454:
/* 1454 */ lw     $ra, 0x1C($sp)
/* 1458 */ addiu  $sp, $sp, 0x50
/* 145C */ jr     $ra
/* 1460 */ nop

# starts moving along a route
glabel CFCloudBaby_startRoute
/* 1464 */ lui    $gp, 0x0
/* 1468 */ ori    $gp, $gp, 0x0
/* 146C */ nop
/* 1470 */ addiu  $sp, $sp, -0x30
/* 1474 */ sw     $ra, 0x24($sp)
/* 1478 */ sw     $gp, 0x20($sp)
/* 147C */ sw     $a0, 0x30($sp)
/* 1480 */ sw     $a1, 0x34($sp)
/* 1484 */ sw     $a3, 0x3C($sp)
/* 1488 */ addiu  $at, $zero, 0x1
/* 148C */ bne    $a2, $at, .L14A0
/* 1490 */ addiu  $t6, $zero, 0x19
/* 1494 */ sw     $zero, 0x28($sp)
/* 1498 */ b      .L14AC
/* 149C */ sw     $zero, 0x2C($sp)
.L14A0:
/* 14A0 */ addiu  $t7, $zero, 0x15
/* 14A4 */ sw     $t6, 0x28($sp)
/* 14A8 */ sw     $t7, 0x2C($sp)
.L14AC:
/* 14AC */ lw     $t9, GOT_gDLL_curves($gp)
/* 14B0 */ lw     $t8, 0x3C($sp)
/* 14B4 */ lw     $a0, 0x34($sp)
/* 14B8 */ lw     $t9, 0x0($t9)
/* 14BC */ sw     $t8, 0x10($sp)
/* 14C0 */ lw     $a1, 0x30($sp)
/* 14C4 */ lw     $t0, 0x0($t9)
/* 14C8 */ lw     $a2, 0x40($sp)
/* 14CC */ addiu  $a3, $sp, 0x28
/* 14D0 */ lw     $t9, 0x8C($t0)  # gDLL_curves[34]
/* 14D4 */ jalr   $t9
/* 14D8 */ nop
/* 14DC */ lw     $gp, 0x20($sp)
/* 14E0 */ lw     $ra, 0x24($sp)
/* 14E4 */ addiu  $sp, $sp, 0x30
/* 14E8 */ jr     $ra
/* 14EC */ nop

# one step along the route; true at the end
glabel CFCloudBaby_advanceRoute
/* 14F0 */ lui    $gp, 0x0
/* 14F4 */ ori    $gp, $gp, 0x0
/* 14F8 */ nop
/* 14FC */ addiu  $sp, $sp, -0x28
/* 1500 */ mtc1   $a2, $f12
/* 1504 */ or     $a2, $a1, $zero
/* 1508 */ sw     $ra, 0x1C($sp)
/* 150C */ sw     $gp, 0x18($sp)
/* 1510 */ sw     $a0, 0x28($sp)
/* 1514 */ sw     $a1, 0x2C($sp)
/* 1518 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 151C */ mfc1   $a1, $f12
/* 1520 */ or     $a0, $a2, $zero
/* 1524 */ sw     $zero, 0x24($sp)
/* 1528 */ jalr   $t9
/* 152C */ sw     $a2, 0x2C($sp)
/* 1530 */ lw     $gp, 0x18($sp)
/* 1534 */ lw     $v1, 0x24($sp)
/* 1538 */ lw     $a1, 0x28($sp)
/* 153C */ bnez   $v0, .L1550
/* 1540 */ lw     $a2, 0x2C($sp)
/* 1544 */ lw     $t6, 0x10($a2)
/* 1548 */ beql   $t6, $zero, .L1584
/* 154C */ lwc1   $f4, 0x68($a2)
.L1550:
/* 1550 */ lw     $t7, GOT_gDLL_curves($gp)
/* 1554 */ sw     $a2, 0x2C($sp)
/* 1558 */ or     $a0, $a2, $zero
/* 155C */ lw     $t7, 0x0($t7)
/* 1560 */ lw     $t8, 0x0($t7)
/* 1564 */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 1568 */ jalr   $t9
/* 156C */ nop
/* 1570 */ lw     $gp, 0x18($sp)
/* 1574 */ lw     $a1, 0x28($sp)
/* 1578 */ lw     $a2, 0x2C($sp)
/* 157C */ or     $v1, $v0, $zero
/* 1580 */ lwc1   $f4, 0x68($a2)
.L1584:
/* 1584 */ or     $v0, $v1, $zero
/* 1588 */ swc1   $f4, 0xC($a1)
/* 158C */ lwc1   $f6, 0x6C($a2)
/* 1590 */ swc1   $f6, 0x10($a1)
/* 1594 */ lwc1   $f8, 0x70($a2)
/* 1598 */ swc1   $f8, 0x14($a1)
/* 159C */ lw     $ra, 0x1C($sp)
/* 15A0 */ jr     $ra
/* 15A4 */ addiu  $sp, $sp, 0x28

# moves straight to a point; true when there
glabel CFCloudBaby_moveTo
/* 15A8 */ lui    $gp, 0x0
/* 15AC */ ori    $gp, $gp, 0x0
/* 15B0 */ nop
/* 15B4 */ addiu  $sp, $sp, -0x38
/* 15B8 */ sw     $s0, 0x14($sp)
/* 15BC */ mtc1   $a1, $f12
/* 15C0 */ mtc1   $a2, $f14
/* 15C4 */ or     $s0, $a0, $zero
/* 15C8 */ sw     $ra, 0x1C($sp)
/* 15CC */ sw     $gp, 0x18($sp)
/* 15D0 */ sw     $a3, 0x44($sp)
/* 15D4 */ lwc1   $f4, 0xC($s0)
/* 15D8 */ lwc1   $f16, 0x44($sp)
/* 15DC */ lui    $at, 0x4170
/* 15E0 */ sub.s  $f6, $f12, $f4
/* 15E4 */ swc1   $f6, 0x34($sp)
/* 15E8 */ lwc1   $f8, 0x10($s0)
/* 15EC */ lwc1   $f6, 0x34($sp)
/* 15F0 */ sub.s  $f10, $f14, $f8
/* 15F4 */ mul.s  $f8, $f6, $f6
/* 15F8 */ swc1   $f10, 0x30($sp)
/* 15FC */ lwc1   $f18, 0x14($s0)
/* 1600 */ lwc1   $f10, 0x30($sp)
/* 1604 */ sub.s  $f4, $f16, $f18
/* 1608 */ mul.s  $f16, $f10, $f10
/* 160C */ mtc1   $at, $f10
/* 1610 */ lui    $at, 0x41A0
/* 1614 */ mul.s  $f6, $f4, $f4
/* 1618 */ swc1   $f4, 0x2C($sp)
/* 161C */ add.s  $f18, $f8, $f16
/* 1620 */ add.s  $f0, $f18, $f6
/* 1624 */ c.lt.s $f0, $f10
/* 1628 */ nop
/* 162C */ bc1fl  .L1650
/* 1630 */ mtc1   $at, $f16
/* 1634 */ swc1   $f12, 0xC($s0)
/* 1638 */ swc1   $f14, 0x10($s0)
/* 163C */ lwc1   $f8, 0x44($sp)
/* 1640 */ addiu  $v0, $zero, 0x1
/* 1644 */ b      .L171C
/* 1648 */ swc1   $f8, 0x14($s0)
/* 164C */ mtc1   $at, $f16
.L1650:
/* 1650 */ lui    $at, 0x3C80
/* 1654 */ c.lt.s $f0, $f16
/* 1658 */ nop
/* 165C */ bc1f   .L1674
/* 1660 */ nop
/* 1664 */ mtc1   $at, $f4
/* 1668 */ nop
/* 166C */ mul.s  $f18, $f0, $f4
/* 1670 */ swc1   $f18, 0x48($sp)
.L1674:
/* 1674 */ lw     $t9, GOT_guNormalize($gp)
/* 1678 */ addiu  $a0, $sp, 0x34
/* 167C */ addiu  $a1, $sp, 0x30
/* 1680 */ jalr   $t9
/* 1684 */ addiu  $a2, $sp, 0x2C
/* 1688 */ lwc1   $f0, 0x48($sp)
/* 168C */ lwc1   $f6, 0x34($sp)
/* 1690 */ lw     $gp, 0x18($sp)
/* 1694 */ lwc1   $f4, 0xC($s0)
/* 1698 */ mul.s  $f10, $f6, $f0
/* 169C */ lw     $v0, GOT_D_8008C958($gp)
/* 16A0 */ lh     $t6, 0xA0($s0)
/* 16A4 */ addiu  $at, $zero, 0x9
/* 16A8 */ lwc1   $f8, 0x0($v0)
/* 16AC */ or     $a0, $s0, $zero
/* 16B0 */ mul.s  $f16, $f10, $f8
/* 16B4 */ add.s  $f18, $f4, $f16
/* 16B8 */ lwc1   $f16, 0x10($s0)
/* 16BC */ swc1   $f18, 0xC($s0)
/* 16C0 */ lwc1   $f6, 0x30($sp)
/* 16C4 */ lwc1   $f8, 0x0($v0)
/* 16C8 */ mul.s  $f10, $f6, $f0
/* 16CC */ nop
/* 16D0 */ mul.s  $f4, $f10, $f8
/* 16D4 */ add.s  $f18, $f16, $f4
/* 16D8 */ lwc1   $f4, 0x14($s0)
/* 16DC */ swc1   $f18, 0x10($s0)
/* 16E0 */ lwc1   $f6, 0x2C($sp)
/* 16E4 */ lwc1   $f8, 0x0($v0)
/* 16E8 */ mul.s  $f10, $f6, $f0
/* 16EC */ nop
/* 16F0 */ mul.s  $f16, $f10, $f8
/* 16F4 */ add.s  $f18, $f4, $f16
/* 16F8 */ beq    $t6, $at, .L1718
/* 16FC */ swc1   $f18, 0x14($s0)
/* 1700 */ lw     $t9, GOT_objSetAnim($gp)
/* 1704 */ addiu  $a1, $zero, 0x9
/* 1708 */ addiu  $a2, $zero, 0x0
/* 170C */ jalr   $t9
/* 1710 */ or     $a3, $zero, $zero
/* 1714 */ lw     $gp, 0x18($sp)
.L1718:
/* 1718 */ or     $v0, $zero, $zero
.L171C:
/* 171C */ lw     $ra, 0x1C($sp)
/* 1720 */ lw     $s0, 0x14($sp)
/* 1724 */ addiu  $sp, $sp, 0x38
/* 1728 */ jr     $ra
/* 172C */ nop

# nearest route point of a kind and way
glabel CFCloudBaby_findRoutePoint
/* 1730 */ lui    $gp, 0x0
/* 1734 */ ori    $gp, $gp, 0x0
/* 1738 */ nop
/* 173C */ addiu  $sp, $sp, -0x38
/* 1740 */ sw     $ra, 0x24($sp)
/* 1744 */ sw     $gp, 0x20($sp)
/* 1748 */ sw     $a2, 0x40($sp)
/* 174C */ addiu  $at, $zero, 0x1
/* 1750 */ bne    $a3, $at, .L1764
/* 1754 */ or     $v1, $zero, $zero
/* 1758 */ sw     $zero, 0x2C($sp)
/* 175C */ b      .L1774
/* 1760 */ sw     $zero, 0x30($sp)
.L1764:
/* 1764 */ addiu  $t6, $zero, 0x19
/* 1768 */ addiu  $t7, $zero, 0x15
/* 176C */ sw     $t6, 0x2C($sp)
/* 1770 */ sw     $t7, 0x30($sp)
.L1774:
/* 1774 */ lw     $t9, GOT_gDLL_curves($gp)
/* 1778 */ lwc1   $f12, 0xC($a0)
/* 177C */ lwc1   $f14, 0x10($a0)
/* 1780 */ lw     $a2, 0x14($a0)
/* 1784 */ lw     $t9, 0x0($t9)
/* 1788 */ addiu  $t8, $zero, 0x2
/* 178C */ sw     $t8, 0x10($sp)
/* 1790 */ sw     $v1, 0x28($sp)
/* 1794 */ sw     $a1, 0x14($sp)
/* 1798 */ lw     $t0, 0x0($t9)
/* 179C */ addiu  $a3, $sp, 0x2C
/* 17A0 */ lw     $t9, 0x14($t0)  # gDLL_curves[4]
/* 17A4 */ jalr   $t9
/* 17A8 */ nop
/* 17AC */ lw     $gp, 0x20($sp)
/* 17B0 */ lw     $v1, 0x28($sp)
/* 17B4 */ bltz   $v0, .L17F8
/* 17B8 */ or     $a0, $v0, $zero
/* 17BC */ lw     $t1, GOT_gDLL_curves($gp)
/* 17C0 */ lw     $t1, 0x0($t1)
/* 17C4 */ lw     $t2, 0x0($t1)
/* 17C8 */ lw     $t9, 0x1C($t2)  # gDLL_curves[6]
/* 17CC */ jalr   $t9
/* 17D0 */ nop
/* 17D4 */ lw     $a1, 0x40($sp)
/* 17D8 */ lwc1   $f4, 0x8($v0)
/* 17DC */ lw     $gp, 0x20($sp)
/* 17E0 */ or     $v1, $v0, $zero
/* 17E4 */ swc1   $f4, 0x0($a1)
/* 17E8 */ lwc1   $f6, 0xC($v0)
/* 17EC */ swc1   $f6, 0x4($a1)
/* 17F0 */ lwc1   $f8, 0x10($v0)
/* 17F4 */ swc1   $f8, 0x8($a1)
.L17F8:
/* 17F8 */ or     $v0, $v1, $zero
/* 17FC */ lw     $ra, 0x24($sp)
/* 1800 */ addiu  $sp, $sp, 0x38
/* 1804 */ jr     $ra
/* 1808 */ nop

# flies to the start of the route and along it, leans into turns; true at the end
glabel CFCloudBaby_flyRoute
/* 180C */ lui    $gp, 0x0
/* 1810 */ ori    $gp, $gp, 0x0
/* 1814 */ nop
/* 1818 */ addiu  $sp, $sp, -0x48
/* 181C */ sw     $s0, 0x1C($sp)
/* 1820 */ mtc1   $a2, $f12
/* 1824 */ or     $s0, $a0, $zero
/* 1828 */ sw     $ra, 0x24($sp)
/* 182C */ sw     $gp, 0x20($sp)
/* 1830 */ sw     $a1, 0x4C($sp)
/* 1834 */ sw     $a3, 0x54($sp)
/* 1838 */ sw     $zero, 0x40($sp)
/* 183C */ lw     $v1, 0xDC($s0)
/* 1840 */ addiu  $at, $zero, -0x1
/* 1844 */ lw     $v0, 0xB8($s0)
/* 1848 */ bnel   $v1, $at, .L185C
/* 184C */ lh     $t6, 0x0($s0)
/* 1850 */ b      .L1B74
/* 1854 */ addiu  $v0, $zero, 0x1
/* 1858 */ lh     $t6, 0x0($s0)
.L185C:
/* 185C */ sh     $t6, 0x46($sp)
/* 1860 */ lwc1   $f4, 0x10($s0)
/* 1864 */ swc1   $f4, 0x34($sp)
/* 1868 */ lwc1   $f6, 0xC($s0)
/* 186C */ swc1   $f6, 0x3C($sp)
/* 1870 */ bnez   $v1, .L18E8
/* 1874 */ lwc1   $f14, 0x14($s0)
/* 1878 */ lw     $t9, GOT_text($gp)
/* 187C */ or     $a0, $s0, $zero
/* 1880 */ or     $a1, $zero, $zero
/* 1884 */ addiu  $t9, $t9, %lo(CFCloudBaby_flyCurve)
/* 1888 */ addiu  $a2, $v0, 0x4
/* 188C */ addiu  $a3, $v0, 0x34
/* 1890 */ swc1   $f12, 0x10($sp)
/* 1894 */ jalr   $t9
/* 1898 */ swc1   $f14, 0x38($sp)
/* 189C */ lw     $gp, 0x20($sp)
/* 18A0 */ beqz   $v0, .L1910
/* 18A4 */ lwc1   $f14, 0x38($sp)
/* 18A8 */ lw     $t9, GOT_text($gp)
/* 18AC */ lui    $at, 0x4348
/* 18B0 */ mtc1   $at, $f8
/* 18B4 */ addiu  $t9, $t9, %lo(CFCloudBaby_startRoute)
/* 18B8 */ or     $a0, $s0, $zero
/* 18BC */ lw     $a1, 0x4C($sp)
/* 18C0 */ or     $a2, $zero, $zero
/* 18C4 */ or     $a3, $zero, $zero
/* 18C8 */ swc1   $f14, 0x38($sp)
/* 18CC */ jalr   $t9
/* 18D0 */ swc1   $f8, 0x10($sp)
/* 18D4 */ lw     $gp, 0x20($sp)
/* 18D8 */ lwc1   $f14, 0x38($sp)
/* 18DC */ addiu  $t7, $zero, 0x1
/* 18E0 */ b      .L1910
/* 18E4 */ sw     $t7, 0xDC($s0)
.L18E8:
/* 18E8 */ lw     $t9, GOT_text($gp)
/* 18EC */ mfc1   $a2, $f12
/* 18F0 */ or     $a0, $s0, $zero
/* 18F4 */ addiu  $t9, $t9, %lo(CFCloudBaby_advanceRoute)
/* 18F8 */ lw     $a1, 0x4C($sp)
/* 18FC */ jalr   $t9
/* 1900 */ swc1   $f14, 0x38($sp)
/* 1904 */ lw     $gp, 0x20($sp)
/* 1908 */ lwc1   $f14, 0x38($sp)
/* 190C */ sw     $v0, 0x40($sp)
.L1910:
/* 1910 */ lwc1   $f0, 0x3C($sp)
/* 1914 */ lwc1   $f10, 0xC($s0)
/* 1918 */ lwc1   $f16, 0x14($s0)
/* 191C */ lwc1   $f18, 0x10($s0)
/* 1920 */ sub.s  $f0, $f10, $f0
/* 1924 */ lwc1   $f4, 0x34($sp)
/* 1928 */ lw     $t9, GOT_sqrtf($gp)
/* 192C */ sub.s  $f14, $f16, $f14
/* 1930 */ mul.s  $f8, $f0, $f0
/* 1934 */ swc1   $f0, 0x3C($sp)
/* 1938 */ sub.s  $f6, $f18, $f4
/* 193C */ mul.s  $f10, $f14, $f14
/* 1940 */ swc1   $f14, 0x38($sp)
/* 1944 */ swc1   $f6, 0x34($sp)
/* 1948 */ jalr   $t9
/* 194C */ add.s  $f12, $f8, $f10
/* 1950 */ lw     $gp, 0x20($sp)
/* 1954 */ lwc1   $f14, 0x38($sp)
/* 1958 */ swc1   $f0, 0x2C($sp)
/* 195C */ lw     $t9, GOT_arctan2f($gp)
/* 1960 */ lwc1   $f12, 0x3C($sp)
/* 1964 */ jalr   $t9
/* 1968 */ nop
/* 196C */ lw     $gp, 0x20($sp)
/* 1970 */ ori    $at, $zero, 0x8000
/* 1974 */ addu   $t8, $v0, $at
/* 1978 */ sh     $t8, 0x0($s0)
/* 197C */ lw     $t9, GOT_arctan2f($gp)
/* 1980 */ lwc1   $f14, 0x2C($sp)
/* 1984 */ lwc1   $f12, 0x34($sp)
/* 1988 */ jalr   $t9
/* 198C */ nop
/* 1990 */ lw     $gp, 0x20($sp)
/* 1994 */ sh     $v0, 0x2($s0)
/* 1998 */ lh     $t0, 0x46($sp)
/* 199C */ lh     $t9, 0x0($s0)
/* 19A0 */ lh     $t3, 0x4($s0)
/* 19A4 */ subu   $t1, $t9, $t0
/* 19A8 */ sll    $t2, $t1, 4
/* 19AC */ addu   $t4, $t3, $t2
/* 19B0 */ bgez   $t4, .L19C0
/* 19B4 */ sra    $t5, $t4, 1
/* 19B8 */ addiu  $at, $t4, 0x1
/* 19BC */ sra    $t5, $at, 1
.L19C0:
/* 19C0 */ sh     $t5, 0x4($s0)
/* 19C4 */ lh     $v1, 0x4($s0)
/* 19C8 */ slti   $at, $v1, 0x2001
/* 19CC */ bnez   $at, .L19DC
/* 19D0 */ addiu  $t6, $zero, 0x3000
/* 19D4 */ sh     $t6, 0x4($s0)
/* 19D8 */ lh     $v1, 0x4($s0)
.L19DC:
/* 19DC */ slti   $at, $v1, -0x2000
/* 19E0 */ beqz   $at, .L19EC
/* 19E4 */ addiu  $t7, $zero, -0x3000
/* 19E8 */ sh     $t7, 0x4($s0)
.L19EC:
/* 19EC */ lw     $t8, 0x40($sp)
/* 19F0 */ addiu  $t9, $zero, -0x1
/* 19F4 */ beql   $t8, $zero, .L1A04
/* 19F8 */ lh     $v1, 0xA0($s0)
/* 19FC */ sw     $t9, 0xDC($s0)
/* 1A00 */ lh     $v1, 0xA0($s0)
.L1A04:
/* 1A04 */ addiu  $at, $zero, 0x5
/* 1A08 */ beq    $v1, $at, .L1A34
/* 1A0C */ addiu  $at, $zero, 0xD
/* 1A10 */ beq    $v1, $at, .L1A34
/* 1A14 */ or     $a0, $s0, $zero
/* 1A18 */ lw     $t9, GOT_objSetAnim($gp)
/* 1A1C */ addiu  $a1, $zero, 0xD
/* 1A20 */ lw     $a2, 0x98($s0)
/* 1A24 */ jalr   $t9
/* 1A28 */ or     $a3, $zero, $zero
/* 1A2C */ lw     $gp, 0x20($sp)
/* 1A30 */ lh     $v1, 0xA0($s0)
.L1A34:
/* 1A34 */ addiu  $at, $zero, 0x5
/* 1A38 */ bnel   $v1, $at, .L1A80
/* 1A3C */ addiu  $at, $zero, 0xD
/* 1A40 */ lw     $at, GOT_ro($gp)
/* 1A44 */ lwc1   $f18, 0x34($sp)
/* 1A48 */ or     $a0, $s0, $zero
/* 1A4C */ lwc1   $f16, %lo(ro_190)($at)
/* 1A50 */ c.lt.s $f16, $f18
/* 1A54 */ nop
/* 1A58 */ bc1fl  .L1A80
/* 1A5C */ addiu  $at, $zero, 0xD
/* 1A60 */ lw     $t9, GOT_objSetAnim($gp)
/* 1A64 */ addiu  $a1, $zero, 0xD
/* 1A68 */ lw     $a2, 0x98($s0)
/* 1A6C */ jalr   $t9
/* 1A70 */ or     $a3, $zero, $zero
/* 1A74 */ lw     $gp, 0x20($sp)
/* 1A78 */ lh     $v1, 0xA0($s0)
/* 1A7C */ addiu  $at, $zero, 0xD
.L1A80:
/* 1A80 */ bne    $v1, $at, .L1ABC
/* 1A84 */ lwc1   $f4, 0x34($sp)
/* 1A88 */ mtc1   $zero, $f6
/* 1A8C */ or     $a0, $s0, $zero
/* 1A90 */ c.lt.s $f4, $f6
/* 1A94 */ nop
/* 1A98 */ bc1f   .L1ABC
/* 1A9C */ nop
/* 1AA0 */ lw     $t9, GOT_objSetAnim($gp)
/* 1AA4 */ addiu  $a1, $zero, 0x5
/* 1AA8 */ lw     $a2, 0x98($s0)
/* 1AAC */ jalr   $t9
/* 1AB0 */ or     $a3, $zero, $zero
/* 1AB4 */ lw     $gp, 0x20($sp)
/* 1AB8 */ lh     $v1, 0xA0($s0)
.L1ABC:
/* 1ABC */ lw     $at, GOT_ro($gp)
/* 1AC0 */ lwc1   $f8, 0x34($sp)
/* 1AC4 */ mtc1   $zero, $f4
/* 1AC8 */ lwc1   $f10, %lo(ro_194)($at)
/* 1ACC */ lw     $at, GOT_ro($gp)
/* 1AD0 */ mul.s  $f16, $f8, $f10
/* 1AD4 */ lwc1   $f18, %lo(ro_198)($at)
/* 1AD8 */ addiu  $at, $zero, 0xD
/* 1ADC */ add.s  $f2, $f16, $f18
/* 1AE0 */ bne    $v1, $at, .L1AFC
/* 1AE4 */ mov.s  $f0, $f2
/* 1AE8 */ lui    $at, 0x3F00
/* 1AEC */ mtc1   $at, $f12
/* 1AF0 */ nop
/* 1AF4 */ mul.s  $f0, $f2, $f12
/* 1AF8 */ nop
.L1AFC:
/* 1AFC */ c.lt.s $f0, $f4
/* 1B00 */ lui    $at, 0x3F00
/* 1B04 */ mtc1   $at, $f12
/* 1B08 */ lui    $at, 0x4F80
/* 1B0C */ bc1fl  .L1B20
/* 1B10 */ c.lt.s $f12, $f0
/* 1B14 */ mtc1   $zero, $f0
/* 1B18 */ nop
/* 1B1C */ c.lt.s $f12, $f0
.L1B20:
/* 1B20 */ nop
/* 1B24 */ bc1f   .L1B30
/* 1B28 */ nop
/* 1B2C */ mov.s  $f0, $f12
.L1B30:
/* 1B30 */ lw     $t0, GOT_D_8008C950($gp)
/* 1B34 */ mfc1   $a1, $f0
/* 1B38 */ or     $a0, $s0, $zero
/* 1B3C */ lbu    $t0, 0x0($t0)
/* 1B40 */ mtc1   $t0, $f6
/* 1B44 */ bgez   $t0, .L1B58
/* 1B48 */ cvt.s.w $f6, $f6
/* 1B4C */ mtc1   $at, $f8
/* 1B50 */ nop
/* 1B54 */ add.s  $f6, $f6, $f8
.L1B58:
/* 1B58 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1B5C */ mfc1   $a2, $f6
/* 1B60 */ or     $a3, $zero, $zero
/* 1B64 */ jalr   $t9
/* 1B68 */ nop
/* 1B6C */ lw     $gp, 0x20($sp)
/* 1B70 */ lw     $v0, 0x40($sp)
.L1B74:
/* 1B74 */ lw     $ra, 0x24($sp)
/* 1B78 */ lw     $s0, 0x1C($sp)
/* 1B7C */ addiu  $sp, $sp, 0x48
/* 1B80 */ jr     $ra
/* 1B84 */ nop

# starts or follows a curve from its place to a route point; true at the end
glabel CFCloudBaby_flyCurve
/* 1B88 */ lui    $gp, 0x0
/* 1B8C */ ori    $gp, $gp, 0x0
/* 1B90 */ nop
/* 1B94 */ addiu  $sp, $sp, -0x58
/* 1B98 */ sw     $s1, 0x24($sp)
/* 1B9C */ sw     $s0, 0x20($sp)
/* 1BA0 */ or     $s0, $a2, $zero
/* 1BA4 */ or     $s1, $a3, $zero
/* 1BA8 */ sw     $ra, 0x2C($sp)
/* 1BAC */ sw     $gp, 0x28($sp)
/* 1BB0 */ sw     $a0, 0x58($sp)
/* 1BB4 */ sw     $a1, 0x5C($sp)
/* 1BB8 */ lw     $t6, 0x5C($sp)
/* 1BBC */ sw     $zero, 0x3C($sp)
/* 1BC0 */ beqz   $t6, .L1C70
/* 1BC4 */ nop
/* 1BC8 */ mtc1   $zero, $f0
/* 1BCC */ lui    $at, 0xC348
/* 1BD0 */ mtc1   $at, $f2
/* 1BD4 */ swc1   $f0, 0x1C($s0)
/* 1BD8 */ swc1   $f0, 0x20($s0)
/* 1BDC */ swc1   $f0, 0x28($s0)
/* 1BE0 */ swc1   $f0, 0x2C($s0)
/* 1BE4 */ swc1   $f2, 0x18($s0)
/* 1BE8 */ swc1   $f2, 0x24($s0)
/* 1BEC */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 1BF0 */ addiu  $a1, $s0, 0x18
/* 1BF4 */ sw     $a1, 0x38($sp)
/* 1BF8 */ jalr   $t9
/* 1BFC */ lw     $a0, 0x58($sp)
/* 1C00 */ lw     $v0, 0x5C($sp)
/* 1C04 */ sh     $zero, 0x44($sp)
/* 1C08 */ lw     $gp, 0x28($sp)
/* 1C0C */ lb     $t7, 0x2D($v0)
/* 1C10 */ addiu  $a3, $s0, 0x24
/* 1C14 */ lw     $t9, GOT_vec3fRotateYpr($gp)
/* 1C18 */ sh     $t7, 0x42($sp)
/* 1C1C */ lb     $t8, 0x2C($v0)
/* 1C20 */ sw     $a3, 0x34($sp)
/* 1C24 */ or     $a1, $a3, $zero
/* 1C28 */ addiu  $a0, $sp, 0x40
/* 1C2C */ jalr   $t9
/* 1C30 */ sh     $t8, 0x40($sp)
/* 1C34 */ mtc1   $zero, $f0
/* 1C38 */ lw     $gp, 0x28($sp)
/* 1C3C */ lw     $a3, 0x34($sp)
/* 1C40 */ addiu  $t9, $zero, 0xA
/* 1C44 */ swc1   $f0, 0x0($s1)
/* 1C48 */ sw     $t9, 0x10($sp)
/* 1C4C */ lw     $t9, GOT_text($gp)
/* 1C50 */ lw     $a1, 0x38($sp)
/* 1C54 */ or     $a0, $s0, $zero
/* 1C58 */ addiu  $t9, $t9, %lo(CFCloudBaby_measureCurve)
/* 1C5C */ jalr   $t9
/* 1C60 */ addiu  $a2, $s0, 0xC
/* 1C64 */ lw     $gp, 0x28($sp)
/* 1C68 */ b      .L1CD8
/* 1C6C */ swc1   $f0, 0x34($s0)
.L1C70:
/* 1C70 */ lw     $t0, GOT_D_8008C950($gp)
/* 1C74 */ lui    $at, 0x3F80
/* 1C78 */ mtc1   $at, $f0
/* 1C7C */ lbu    $t0, 0x0($t0)
/* 1C80 */ lui    $at, 0x4F80
/* 1C84 */ lwc1   $f4, 0x68($sp)
/* 1C88 */ mtc1   $t0, $f6
/* 1C8C */ addiu  $t1, $zero, 0x1
/* 1C90 */ bgez   $t0, .L1CA4
/* 1C94 */ cvt.s.w $f8, $f6
/* 1C98 */ mtc1   $at, $f10
/* 1C9C */ nop
/* 1CA0 */ add.s  $f8, $f8, $f10
.L1CA4:
/* 1CA4 */ mul.s  $f16, $f4, $f8
/* 1CA8 */ lwc1   $f18, 0x34($s0)
/* 1CAC */ lwc1   $f10, 0x0($s1)
/* 1CB0 */ div.s  $f6, $f16, $f18
/* 1CB4 */ add.s  $f4, $f10, $f6
/* 1CB8 */ swc1   $f4, 0x0($s1)
/* 1CBC */ lwc1   $f8, 0x0($s1)
/* 1CC0 */ c.le.s $f0, $f8
/* 1CC4 */ nop
/* 1CC8 */ bc1fl  .L1CDC
/* 1CCC */ lwc1   $f16, 0x0($s0)
/* 1CD0 */ sw     $t1, 0x3C($sp)
/* 1CD4 */ swc1   $f0, 0x0($s1)
.L1CD8:
/* 1CD8 */ lwc1   $f16, 0x0($s0)
.L1CDC:
/* 1CDC */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1CE0 */ addiu  $a0, $sp, 0x48
/* 1CE4 */ swc1   $f16, 0x48($sp)
/* 1CE8 */ lwc1   $f18, 0xC($s0)
/* 1CEC */ or     $a2, $zero, $zero
/* 1CF0 */ swc1   $f18, 0x4C($sp)
/* 1CF4 */ lwc1   $f10, 0x18($s0)
/* 1CF8 */ swc1   $f10, 0x50($sp)
/* 1CFC */ lwc1   $f6, 0x24($s0)
/* 1D00 */ swc1   $f6, 0x54($sp)
/* 1D04 */ jalr   $t9
/* 1D08 */ lw     $a1, 0x0($s1)
/* 1D0C */ lw     $t2, 0x58($sp)
/* 1D10 */ lw     $gp, 0x28($sp)
/* 1D14 */ addiu  $a0, $sp, 0x48
/* 1D18 */ swc1   $f0, 0xC($t2)
/* 1D1C */ lwc1   $f4, 0x4($s0)
/* 1D20 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1D24 */ or     $a2, $zero, $zero
/* 1D28 */ swc1   $f4, 0x48($sp)
/* 1D2C */ lwc1   $f8, 0x10($s0)
/* 1D30 */ swc1   $f8, 0x4C($sp)
/* 1D34 */ lwc1   $f16, 0x1C($s0)
/* 1D38 */ swc1   $f16, 0x50($sp)
/* 1D3C */ lwc1   $f18, 0x28($s0)
/* 1D40 */ swc1   $f18, 0x54($sp)
/* 1D44 */ jalr   $t9
/* 1D48 */ lw     $a1, 0x0($s1)
/* 1D4C */ lw     $t3, 0x58($sp)
/* 1D50 */ lw     $gp, 0x28($sp)
/* 1D54 */ addiu  $a0, $sp, 0x48
/* 1D58 */ swc1   $f0, 0x10($t3)
/* 1D5C */ lwc1   $f10, 0x8($s0)
/* 1D60 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1D64 */ or     $a2, $zero, $zero
/* 1D68 */ swc1   $f10, 0x48($sp)
/* 1D6C */ lwc1   $f6, 0x14($s0)
/* 1D70 */ swc1   $f6, 0x4C($sp)
/* 1D74 */ lwc1   $f4, 0x20($s0)
/* 1D78 */ swc1   $f4, 0x50($sp)
/* 1D7C */ lwc1   $f8, 0x2C($s0)
/* 1D80 */ swc1   $f8, 0x54($sp)
/* 1D84 */ jalr   $t9
/* 1D88 */ lw     $a1, 0x0($s1)
/* 1D8C */ lw     $t4, 0x58($sp)
/* 1D90 */ lw     $gp, 0x28($sp)
/* 1D94 */ swc1   $f0, 0x14($t4)
/* 1D98 */ lw     $v0, 0x3C($sp)
/* 1D9C */ lw     $ra, 0x2C($sp)
/* 1DA0 */ lw     $s0, 0x20($sp)
/* 1DA4 */ lw     $s1, 0x24($sp)
/* 1DA8 */ jr     $ra
/* 1DAC */ addiu  $sp, $sp, 0x58

# length of the curve by adding up short pieces
glabel CFCloudBaby_measureCurve
/* 1DB0 */ lui    $gp, 0x0
/* 1DB4 */ ori    $gp, $gp, 0x0
/* 1DB8 */ nop
/* 1DBC */ addiu  $sp, $sp, -0xB8
/* 1DC0 */ sw     $s5, 0x58($sp)
/* 1DC4 */ sw     $s4, 0x54($sp)
/* 1DC8 */ sw     $s3, 0x50($sp)
/* 1DCC */ sw     $s2, 0x4C($sp)
/* 1DD0 */ sw     $s0, 0x44($sp)
/* 1DD4 */ lw     $s0, 0xC8($sp)
/* 1DD8 */ or     $s2, $a0, $zero
/* 1DDC */ or     $s3, $a2, $zero
/* 1DE0 */ or     $s4, $a1, $zero
/* 1DE4 */ or     $s5, $a3, $zero
/* 1DE8 */ sw     $ra, 0x64($sp)
/* 1DEC */ sw     $gp, 0x60($sp)
/* 1DF0 */ sw     $s6, 0x5C($sp)
/* 1DF4 */ sw     $s1, 0x48($sp)
/* 1DF8 */ sdc1   $f30, 0x38($sp)
/* 1DFC */ sdc1   $f28, 0x30($sp)
/* 1E00 */ sdc1   $f26, 0x28($sp)
/* 1E04 */ sdc1   $f24, 0x20($sp)
/* 1E08 */ sdc1   $f22, 0x18($sp)
/* 1E0C */ sdc1   $f20, 0x10($sp)
/* 1E10 */ lwc1   $f4, 0x8($s2)
/* 1E14 */ addiu  $s6, $s0, 0x1
/* 1E18 */ lwc1   $f24, 0x0($s2)
/* 1E1C */ lwc1   $f2, 0x4($s2)
/* 1E20 */ mtc1   $zero, $f30
/* 1E24 */ slti   $at, $s6, 0x2
/* 1E28 */ addiu  $s1, $zero, 0x1
/* 1E2C */ bnez   $at, .L1F5C
/* 1E30 */ swc1   $f4, 0xA0($sp)
/* 1E34 */ mtc1   $s0, $f6
/* 1E38 */ addiu  $s0, $sp, 0x7C
/* 1E3C */ cvt.s.w $f0, $f6
/* 1E40 */ swc1   $f0, 0x6C($sp)
.L1E44:
/* 1E44 */ mtc1   $s1, $f4
/* 1E48 */ lwc1   $f0, 0x6C($sp)
/* 1E4C */ lwc1   $f8, 0x0($s2)
/* 1E50 */ cvt.s.w $f6, $f4
/* 1E54 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1E58 */ swc1   $f8, 0x7C($sp)
/* 1E5C */ lwc1   $f10, 0x0($s3)
/* 1E60 */ or     $a0, $s0, $zero
/* 1E64 */ or     $a2, $zero, $zero
/* 1E68 */ div.s  $f20, $f6, $f0
/* 1E6C */ swc1   $f10, 0x80($sp)
/* 1E70 */ lwc1   $f16, 0x0($s4)
/* 1E74 */ swc1   $f16, 0x84($sp)
/* 1E78 */ lwc1   $f18, 0x0($s5)
/* 1E7C */ swc1   $f2, 0xA4($sp)
/* 1E80 */ swc1   $f18, 0x88($sp)
/* 1E84 */ mfc1   $a1, $f20
/* 1E88 */ jalr   $t9
/* 1E8C */ nop
/* 1E90 */ lwc1   $f8, 0x4($s2)
/* 1E94 */ lw     $gp, 0x60($sp)
/* 1E98 */ mfc1   $a1, $f20
/* 1E9C */ swc1   $f8, 0x7C($sp)
/* 1EA0 */ lwc1   $f10, 0x4($s3)
/* 1EA4 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1EA8 */ mov.s  $f26, $f0
/* 1EAC */ swc1   $f10, 0x80($sp)
/* 1EB0 */ lwc1   $f16, 0x4($s4)
/* 1EB4 */ sub.s  $f22, $f0, $f24
/* 1EB8 */ or     $a0, $s0, $zero
/* 1EBC */ swc1   $f16, 0x84($sp)
/* 1EC0 */ lwc1   $f18, 0x4($s5)
/* 1EC4 */ or     $a2, $zero, $zero
/* 1EC8 */ jalr   $t9
/* 1ECC */ swc1   $f18, 0x88($sp)
/* 1ED0 */ lwc1   $f4, 0x8($s2)
/* 1ED4 */ lw     $gp, 0x60($sp)
/* 1ED8 */ lwc1   $f2, 0xA4($sp)
/* 1EDC */ swc1   $f4, 0x7C($sp)
/* 1EE0 */ lwc1   $f6, 0x8($s3)
/* 1EE4 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1EE8 */ mfc1   $a1, $f20
/* 1EEC */ swc1   $f6, 0x80($sp)
/* 1EF0 */ lwc1   $f8, 0x8($s4)
/* 1EF4 */ mov.s  $f28, $f0
/* 1EF8 */ or     $a0, $s0, $zero
/* 1EFC */ swc1   $f8, 0x84($sp)
/* 1F00 */ lwc1   $f10, 0x8($s5)
/* 1F04 */ or     $a2, $zero, $zero
/* 1F08 */ sub.s  $f24, $f0, $f2
/* 1F0C */ jalr   $t9
/* 1F10 */ swc1   $f10, 0x88($sp)
/* 1F14 */ mul.s  $f18, $f22, $f22
/* 1F18 */ lwc1   $f16, 0xA0($sp)
/* 1F1C */ lw     $gp, 0x60($sp)
/* 1F20 */ mul.s  $f4, $f24, $f24
/* 1F24 */ mov.s  $f20, $f0
/* 1F28 */ sub.s  $f2, $f0, $f16
/* 1F2C */ lw     $t9, GOT_sqrtf($gp)
/* 1F30 */ mul.s  $f8, $f2, $f2
/* 1F34 */ add.s  $f6, $f18, $f4
/* 1F38 */ jalr   $t9
/* 1F3C */ add.s  $f12, $f6, $f8
/* 1F40 */ addiu  $s1, $s1, 0x1
/* 1F44 */ lw     $gp, 0x60($sp)
/* 1F48 */ add.s  $f30, $f30, $f0
/* 1F4C */ mov.s  $f24, $f26
/* 1F50 */ mov.s  $f2, $f28
/* 1F54 */ bne    $s1, $s6, .L1E44
/* 1F58 */ swc1   $f20, 0xA0($sp)
.L1F5C:
/* 1F5C */ mov.s  $f0, $f30
/* 1F60 */ lw     $ra, 0x64($sp)
/* 1F64 */ ldc1   $f20, 0x10($sp)
/* 1F68 */ ldc1   $f22, 0x18($sp)
/* 1F6C */ ldc1   $f24, 0x20($sp)
/* 1F70 */ ldc1   $f26, 0x28($sp)
/* 1F74 */ ldc1   $f28, 0x30($sp)
/* 1F78 */ ldc1   $f30, 0x38($sp)
/* 1F7C */ lw     $s0, 0x44($sp)
/* 1F80 */ lw     $s1, 0x48($sp)
/* 1F84 */ lw     $s2, 0x4C($sp)
/* 1F88 */ lw     $s3, 0x50($sp)
/* 1F8C */ lw     $s4, 0x54($sp)
/* 1F90 */ lw     $s5, 0x58($sp)
/* 1F94 */ lw     $s6, 0x5C($sp)
/* 1F98 */ jr     $ra
/* 1F9C */ addiu  $sp, $sp, 0xB8

# sets up the curve to the nearest route point
glabel CFCloudBaby_startFlight
/* 1FA0 */ lui    $gp, 0x0
/* 1FA4 */ ori    $gp, $gp, 0x0
/* 1FA8 */ nop
/* 1FAC */ addiu  $sp, $sp, -0x38
/* 1FB0 */ sw     $s0, 0x1C($sp)
/* 1FB4 */ or     $s0, $a0, $zero
/* 1FB8 */ sw     $ra, 0x24($sp)
/* 1FBC */ sw     $gp, 0x20($sp)
/* 1FC0 */ sw     $a1, 0x3C($sp)
/* 1FC4 */ lw     $v0, 0xB8($s0)
/* 1FC8 */ lw     $t9, GOT_bcopy($gp)
/* 1FCC */ addiu  $a0, $s0, 0xC
/* 1FD0 */ addiu  $a1, $v0, 0x4
/* 1FD4 */ sw     $a1, 0x2C($sp)
/* 1FD8 */ addiu  $a2, $zero, 0xC
/* 1FDC */ jalr   $t9
/* 1FE0 */ sw     $v0, 0x34($sp)
/* 1FE4 */ lw     $gp, 0x20($sp)
/* 1FE8 */ sw     $zero, 0xDC($s0)
/* 1FEC */ lw     $a2, 0x34($sp)
/* 1FF0 */ lw     $t9, GOT_text($gp)
/* 1FF4 */ or     $a0, $s0, $zero
/* 1FF8 */ or     $a1, $zero, $zero
/* 1FFC */ addiu  $t9, $t9, %lo(CFCloudBaby_findRoutePoint)
/* 2000 */ or     $a3, $zero, $zero
/* 2004 */ jalr   $t9
/* 2008 */ addiu  $a2, $a2, 0x10
/* 200C */ lw     $gp, 0x20($sp)
/* 2010 */ lw     $a3, 0x34($sp)
/* 2014 */ lwc1   $f4, 0x3C($sp)
/* 2018 */ lw     $t9, GOT_text($gp)
/* 201C */ or     $a0, $s0, $zero
/* 2020 */ or     $a1, $v0, $zero
/* 2024 */ addiu  $t9, $t9, %lo(CFCloudBaby_flyCurve)
/* 2028 */ lw     $a2, 0x2C($sp)
/* 202C */ addiu  $a3, $a3, 0x34
/* 2030 */ jalr   $t9
/* 2034 */ swc1   $f4, 0x10($sp)
/* 2038 */ lw     $gp, 0x20($sp)
/* 203C */ lw     $ra, 0x24($sp)
/* 2040 */ lw     $s0, 0x1C($sp)
/* 2044 */ addiu  $sp, $sp, 0x38
/* 2048 */ jr     $ra
/* 204C */ nop

# sidekick is busy (its export 24): remembers the state and goes to state 5
glabel CFCloudBaby_checkSidekick
/* 2050 */ lui    $gp, 0x0
/* 2054 */ ori    $gp, $gp, 0x0
/* 2058 */ nop
/* 205C */ addiu  $sp, $sp, -0x20
/* 2060 */ sw     $ra, 0x1C($sp)
/* 2064 */ sw     $gp, 0x18($sp)
/* 2068 */ or     $a3, $a0, $zero
/* 206C */ lw     $t9, GOT_objGetSidekick($gp)
/* 2070 */ sw     $a1, 0x24($sp)
/* 2074 */ sw     $a3, 0x20($sp)
/* 2078 */ jalr   $t9
/* 207C */ nop
/* 2080 */ lw     $gp, 0x18($sp)
/* 2084 */ lw     $a1, 0x24($sp)
/* 2088 */ lw     $a3, 0x20($sp)
/* 208C */ beqz   $v0, .L2134
/* 2090 */ or     $a0, $v0, $zero
/* 2094 */ sw     $a1, 0x24($sp)
/* 2098 */ sw     $a3, 0x20($sp)
/* 209C */ lw     $t6, 0x68($v0)
/* 20A0 */ lw     $t7, 0x0($t6)
/* 20A4 */ lw     $t9, 0x64($t7)
/* 20A8 */ jalr   $t9
/* 20AC */ nop
/* 20B0 */ lw     $gp, 0x18($sp)
/* 20B4 */ lw     $a1, 0x24($sp)
/* 20B8 */ beqz   $v0, .L2134
/* 20BC */ lw     $a3, 0x20($sp)
/* 20C0 */ lwc1   $f4, 0xC($a3)
/* 20C4 */ lw     $t8, 0xAC($a1)
/* 20C8 */ addiu  $t0, $zero, 0x5
/* 20CC */ swc1   $f4, 0x100($a1)
/* 20D0 */ lwc1   $f6, 0x10($a3)
/* 20D4 */ addiu  $t1, $zero, 0x1
/* 20D8 */ addiu  $t2, $zero, -0x3300
/* 20DC */ swc1   $f6, 0x104($a1)
/* 20E0 */ lwc1   $f8, 0x14($a3)
/* 20E4 */ sw     $t0, 0xAC($a1)
/* 20E8 */ sw     $t1, 0xB4($a1)
/* 20EC */ sb     $t8, 0xB0($a1)
/* 20F0 */ swc1   $f8, 0x108($a1)
/* 20F4 */ sh     $t2, 0x0($a3)
/* 20F8 */ lw     $t3, 0x98($a1)
/* 20FC */ beqz   $t3, .L212C
/* 2100 */ nop
/* 2104 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 2108 */ addiu  $a0, $zero, 0x5
/* 210C */ or     $a1, $a3, $zero
/* 2110 */ lw     $t4, 0x0($t4)
/* 2114 */ addiu  $a2, $zero, -0x1
/* 2118 */ lw     $t5, 0x0($t4)
/* 211C */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 2120 */ jalr   $t9
/* 2124 */ nop
/* 2128 */ lw     $gp, 0x18($sp)
.L212C:
/* 212C */ b      .L2138
/* 2130 */ addiu  $v0, $zero, 0x1
.L2134:
/* 2134 */ or     $v0, $zero, $zero
.L2138:
/* 2138 */ lw     $ra, 0x1C($sp)
/* 213C */ addiu  $sp, $sp, 0x20
/* 2140 */ jr     $ra
/* 2144 */ nop
/* 2148 */ nop
/* 214C */ nop

dll_rodata
ro_0:
    .asciz " Goung to nearest cuve "
    .balign 4
    .asciz " The Birdy End is Nigh "
    .balign 4
ro_30:
    .asciz "Bird Timer %i "
    .balign 4
    .asciz " Distracted "
    .balign 4
    .asciz "about to do dist check on %d\n"
    .balign 4
    .asciz " of "
    .balign 4
    .asciz " FLYING AWAY"
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
    .asciz " Error Could not find node "
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
    .asciz " Tangent 1 %f %f %f \n"
    .balign 4
    .asciz " Tangent 2 %f %f %f \n"
    .balign 4
    .asciz "t value %f "
    .balign 4
    .asciz " Linking Object "
    .balign 4
jtbl_124:
    .gpword .L49C
    .gpword .L4A0
    .gpword .L4FC
    .gpword .L6A4
    .gpword .L530
    .gpword .L79C
    .gpword .L9F4
    .gpword .L6C4
    .gpword .L4FC
    .gpword .L4FC
    .gpword .L4FC
    .gpword .L4FC
    .gpword .L9F4
jtbl_158:
    .gpword .L116C
    .gpword .L128C
    .gpword .L128C
    .gpword .L128C
    .gpword .L128C
    .gpword .L1200
    .gpword .L128C
    .gpword .L128C
    .gpword .L116C
    .gpword .L128C
    .gpword .L1008
    .gpword .L1008
ro_188:
    .word 0x3F7EB852  # 0.995f
ro_18C:
    .word 0x461C4000  # 10000f
ro_190:
    .word 0x3C23D70A  # 0.01f
ro_194:
    .word 0x3C23D70A  # 0.01f
ro_198:
    .word 0x3D8F5C29  # 0.07f
    .word 0x00000000

dll_data
data_0:
    .word 0x00BA00BB
    .word 0x00BC00BD
    .word 0x00000005
    .word 0x00000007
    .word 0x00000000
    .word 0x0000003C
    .word 0x0000003C
    .word 0x00000078
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
