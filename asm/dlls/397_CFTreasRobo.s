# DLL 397 (id 0x80BC): CFTreasRobo (objects: CFTreasRobo)
# text 0x1CE0, rodata 0x1A0, data 0x20, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFTreasRobo_ctor
dll_dtor   CFTreasRobo_dtor
dll_export CFTreasRobo_setup  # 0
dll_export CFTreasRobo_control  # 1
dll_export CFTreasRobo_update  # 2
dll_export CFTreasRobo_print  # 3
dll_export CFTreasRobo_free  # 4
dll_export CFTreasRobo_getModelFlags  # 5
dll_export CFTreasRobo_getStateSize  # 6
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import gDLL_hud, 0x14
got_import objNewPlacement, 0x18
got_import objSetupObject, 0x1C
got_import bitTableGet, 0x20
got_import bitTableSet, 0x24
got_import objGetNearestType, 0x28
got_import gDLL_gameplay, 0x2C
got_import trackGetLayer, 0x30
got_import trackLayerUp, 0x34
got_import mathSinF, 0x38
got_import sqrtf, 0x3C
got_import atan2s, 0x40
got_import objFindJoint, 0x44
got_import gDLL_amsfx, 0x48
got_import objGetHit, 0x4C
got_import objDrawModel, 0x50
got_import objGetAttachPoint, 0x54
got_import gDLL_partfx, 0x58
got_import objFindTexture, 0x5C
got_import objFreeObject, 0x60
got_import objFreeObjectType, 0x64
got_import gDLL_expgfx, 0x68
got_import guNormalize, 0x6C
got_import D_8008C958, 0x70
got_import gDLL_curves, 0x74
got_import curveMoveAdvance, 0x78
got_import mathRnd, 0x7C
got_import D_8008C950, 0x80
got_import mathCosF, 0x84
got_import arctan2f, 0x88
dll_gp_relocs
    .word CFTreasRobo_setup
    .word CFTreasRobo_control
    .word CFTreasRobo_update
    .word CFTreasRobo_print
    .word CFTreasRobo_vectorToAngles
    .word CFTreasRobo_free
    .word CFTreasRobo_grabTreasure
    .word CFTreasRobo_flyTo
    .word CFTreasRobo_findCurvePoint
    .word CFTreasRobo_getCurvePointAction
    .word CFTreasRobo_startCurve
    .word CFTreasRobo_followCurve
    .word CFTreasRobo_startSparks
    .word CFTreasRobo_updateSparks
    .word CFTreasRobo_anglesFromVector
    .word CFTreasRobo_anglesToVector
dll_data_relocs
dll_got_end

dll_text

glabel CFTreasRobo_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFTreasRobo_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFTreasRobo_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $a1, 0x34($sp)
/* 003C */ sw     $a2, 0x38($sp)
/* 0040 */ lw     $v0, 0xB8($s0)
/* 0044 */ addiu  $t6, $zero, 0x4
/* 0048 */ or     $a0, $s0, $zero
/* 004C */ sb     $zero, 0x1A0($v0)
/* 0050 */ sw     $zero, 0x150($v0)
/* 0054 */ sh     $zero, 0x19E($v0)
/* 0058 */ sb     $zero, 0x1A2($v0)
/* 005C */ sb     $zero, 0x1A4($v0)
/* 0060 */ sb     $t6, 0x1A6($v0)
/* 0064 */ sb     $zero, 0x1A7($v0)
/* 0068 */ lw     $t9, GOT_objAddObjectType($gp)
/* 006C */ addiu  $a1, $zero, 0x35
/* 0070 */ sw     $v0, 0x2C($sp)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $v1, 0x34($sp)
/* 0080 */ lw     $gp, 0x20($sp)
/* 0084 */ lw     $v0, 0x2C($sp)
/* 0088 */ lbu    $t7, 0x18($v1)
/* 008C */ addiu  $a0, $zero, 0x2
/* 0090 */ addiu  $t8, $zero, 0xE
/* 0094 */ beqz   $t7, .LA8
/* 0098 */ nop
/* 009C */ sb     $t8, 0x1A0($v0)
/* 00A0 */ sb     $a0, 0x1A2($v0)
/* 00A4 */ sb     $a0, 0x1A4($v0)
.LA8:
/* 00A8 */ lw     $t9, GOT_text($gp)
/* 00AC */ addiu  $a0, $v0, 0x15C
/* 00B0 */ sw     $v0, 0x2C($sp)
/* 00B4 */ addiu  $t9, $t9, %lo(CFTreasRobo_resetBolt)
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $v0, 0x2C($sp)
/* 00C4 */ lw     $v1, 0x34($sp)
/* 00C8 */ lw     $gp, 0x20($sp)
/* 00CC */ sw     $zero, 0x158($v0)
/* 00D0 */ lwc1   $f4, 0x8($v1)
/* 00D4 */ lw     $t9, GOT_gDLL_hud($gp)
/* 00D8 */ or     $a0, $zero, $zero
/* 00DC */ swc1   $f4, 0xC($s0)
/* 00E0 */ lwc1   $f6, 0xC($v1)
/* 00E4 */ addiu  $a2, $zero, 0x56D
/* 00E8 */ addiu  $a3, $zero, 0x570
/* 00EC */ swc1   $f6, 0x10($s0)
/* 00F0 */ lwc1   $f8, 0x10($v1)
/* 00F4 */ swc1   $f8, 0x14($s0)
/* 00F8 */ lbu    $a1, 0x1A6($v0)
/* 00FC */ lw     $t9, 0x0($t9)
/* 0100 */ sw     $a1, 0x10($sp)
/* 0104 */ lw     $t0, 0x0($t9)
/* 0108 */ lw     $t9, 0x54($t0)  # gDLL_hud[20]
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ lw     $gp, 0x20($sp)
/* 0118 */ lw     $ra, 0x24($sp)
/* 011C */ lw     $s0, 0x1C($sp)
/* 0120 */ addiu  $sp, $sp, 0x30
/* 0124 */ jr     $ra
/* 0128 */ nop

# export 1
glabel CFTreasRobo_control
/* 012C */ lui    $gp, 0x0
/* 0130 */ ori    $gp, $gp, 0x0
/* 0134 */ nop
/* 0138 */ addiu  $sp, $sp, -0x80
/* 013C */ sw     $s1, 0x24($sp)
/* 0140 */ or     $s1, $a0, $zero
/* 0144 */ sw     $ra, 0x2C($sp)
/* 0148 */ sw     $gp, 0x28($sp)
/* 014C */ sw     $s0, 0x20($sp)
/* 0150 */ lw     $t7, GOT_data($gp)
/* 0154 */ lw     $s0, 0xB8($s1)
/* 0158 */ addiu  $t6, $sp, 0x68
/* 015C */ addiu  $t7, $t7, %lo(data_0)
/* 0160 */ lw     $at, 0x0($t7)
/* 0164 */ lw     $t0, 0x4($t7)
/* 0168 */ lw     $t2, GOT_data($gp)
/* 016C */ sw     $at, 0x0($t6)
/* 0170 */ sw     $t0, 0x4($t6)
/* 0174 */ lw     $t0, 0xC($t7)
/* 0178 */ lw     $at, 0x8($t7)
/* 017C */ addiu  $t2, $t2, %lo(data_10)
/* 0180 */ sw     $t0, 0xC($t6)
/* 0184 */ sw     $at, 0x8($t6)
/* 0188 */ lw     $at, 0x0($t2)
/* 018C */ addiu  $t1, $sp, 0x60
/* 0190 */ lw     $t5, 0x4($t2)
/* 0194 */ sw     $at, 0x0($t1)
/* 0198 */ lui    $at, 0x4348
/* 019C */ mtc1   $at, $f4
/* 01A0 */ sw     $t5, 0x4($t1)
/* 01A4 */ swc1   $f4, 0x4C($sp)
/* 01A8 */ lw     $t9, 0x154($s0)
/* 01AC */ bnel   $t9, $zero, .L1D8
/* 01B0 */ lw     $t8, 0x158($s0)
/* 01B4 */ lw     $t9, GOT_text($gp)
/* 01B8 */ or     $a0, $s1, $zero
/* 01BC */ addiu  $a1, $zero, 0x147
/* 01C0 */ addiu  $t9, $t9, %lo(CFTreasRobo_returnNoAttachment)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x28($sp)
/* 01D0 */ sw     $v0, 0x154($s0)
/* 01D4 */ lw     $t8, 0x158($s0)
.L1D8:
/* 01D8 */ bnel   $t8, $zero, .L24C
/* 01DC */ lw     $v0, 0x154($s0)
/* 01E0 */ lw     $t9, GOT_objNewPlacement($gp)
/* 01E4 */ addiu  $a0, $zero, 0x18
/* 01E8 */ addiu  $a1, $zero, 0x3C9
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lwc1   $f6, 0xC($s1)
/* 01F8 */ lw     $gp, 0x28($sp)
/* 01FC */ addiu  $t6, $zero, 0x2
/* 0200 */ swc1   $f6, 0x8($v0)
/* 0204 */ lwc1   $f8, 0x10($s1)
/* 0208 */ addiu  $t7, $zero, 0x1
/* 020C */ or     $a0, $v0, $zero
/* 0210 */ swc1   $f8, 0xC($v0)
/* 0214 */ lwc1   $f10, 0x14($s1)
/* 0218 */ sb     $t6, 0x4($v0)
/* 021C */ sb     $t7, 0x5($v0)
/* 0220 */ swc1   $f10, 0x10($v0)
/* 0224 */ lw     $t9, GOT_objSetupObject($gp)
/* 0228 */ lw     $t0, 0x30($s1)
/* 022C */ addiu  $a1, $zero, 0x5
/* 0230 */ addiu  $a2, $zero, -0x1
/* 0234 */ addiu  $a3, $zero, -0x1
/* 0238 */ jalr   $t9
/* 023C */ sw     $t0, 0x10($sp)
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ sw     $v0, 0x158($s0)
/* 0248 */ lw     $v0, 0x154($s0)
.L24C:
/* 024C */ beql   $v0, $zero, .L278
/* 0250 */ lbu    $t1, 0x1A0($s0)
/* 0254 */ lwc1   $f16, 0xC($s1)
/* 0258 */ swc1   $f16, 0xC($v0)
/* 025C */ lw     $t4, 0x154($s0)
/* 0260 */ lwc1   $f18, 0x10($s1)
/* 0264 */ swc1   $f18, 0x10($t4)
/* 0268 */ lw     $t3, 0x154($s0)
/* 026C */ lwc1   $f4, 0x14($s1)
/* 0270 */ swc1   $f4, 0x14($t3)
/* 0274 */ lbu    $t1, 0x1A0($s0)
.L278:
/* 0278 */ addiu  $at, $zero, 0xE
/* 027C */ bne    $t1, $at, .L2A4
/* 0280 */ nop
/* 0284 */ lw     $t9, GOT_bitTableGet($gp)
/* 0288 */ addiu  $a0, $zero, 0x334
/* 028C */ jalr   $t9
/* 0290 */ nop
/* 0294 */ beqz   $v0, .LBC0
/* 0298 */ lw     $gp, 0x28($sp)
/* 029C */ b      .LBC0
/* 02A0 */ sb     $zero, 0x1A0($s0)
.L2A4:
/* 02A4 */ lw     $t9, GOT_text($gp)
/* 02A8 */ or     $a0, $s1, $zero
/* 02AC */ addiu  $t9, $t9, %lo(CFTreasRobo_getCurvePointAction)
/* 02B0 */ jalr   $t9
/* 02B4 */ nop
/* 02B8 */ addiu  $at, $zero, 0x3
/* 02BC */ bne    $v0, $at, .L2DC
/* 02C0 */ lw     $gp, 0x28($sp)
/* 02C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 02C8 */ addiu  $a0, $zero, 0x8C9
/* 02CC */ addiu  $a1, $zero, 0x1
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x28($sp)
.L2DC:
/* 02DC */ lw     $t9, GOT_text($gp)
/* 02E0 */ or     $a0, $s1, $zero
/* 02E4 */ addiu  $t9, $t9, %lo(CFTreasRobo_getCurvePointAction)
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ addiu  $at, $zero, 0x2
/* 02F4 */ bne    $v0, $at, .L314
/* 02F8 */ lw     $gp, 0x28($sp)
/* 02FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0300 */ addiu  $a0, $zero, 0x8CA
/* 0304 */ addiu  $a1, $zero, 0x1
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ lw     $gp, 0x28($sp)
.L314:
/* 0314 */ lw     $t2, 0x150($s0)
/* 0318 */ beql   $t2, $zero, .L38C
/* 031C */ lbu    $t6, 0x1A3($s0)
/* 0320 */ lw     $t9, GOT_objGetNearestType($gp)
/* 0324 */ addiu  $a0, $zero, 0x4
/* 0328 */ or     $a1, $s1, $zero
/* 032C */ jalr   $t9
/* 0330 */ addiu  $a2, $sp, 0x4C
/* 0334 */ lw     $gp, 0x28($sp)
/* 0338 */ beqz   $v0, .L388
/* 033C */ or     $a0, $v0, $zero
/* 0340 */ lh     $t5, 0x46($v0)
/* 0344 */ addiu  $at, $zero, 0xD8
/* 0348 */ lwc1   $f6, 0x4C($sp)
/* 034C */ bne    $t5, $at, .L388
/* 0350 */ lui    $at, 0x4316
/* 0354 */ mtc1   $at, $f8
/* 0358 */ or     $a1, $zero, $zero
/* 035C */ c.lt.s $f6, $f8
/* 0360 */ nop
/* 0364 */ bc1fl  .L374
/* 0368 */ lw     $t9, 0x68($a0)
/* 036C */ addiu  $a1, $zero, 0x1
/* 0370 */ lw     $t9, 0x68($a0)
.L374:
/* 0374 */ lw     $t8, 0x0($t9)
/* 0378 */ lw     $t9, 0x2C($t8)
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lw     $gp, 0x28($sp)
.L388:
/* 0388 */ lbu    $t6, 0x1A3($s0)
.L38C:
/* 038C */ beql   $t6, $zero, .L3EC
/* 0390 */ lbu    $t0, 0x1A0($s0)
/* 0394 */ lh     $t7, 0x160($s0)
/* 0398 */ slti   $at, $t7, 0x28
/* 039C */ beqz   $at, .L3E0
/* 03A0 */ nop
/* 03A4 */ lw     $t9, GOT_text($gp)
/* 03A8 */ or     $a0, $s1, $zero
/* 03AC */ or     $a1, $s0, $zero
/* 03B0 */ addiu  $t9, $t9, %lo(CFTreasRobo_followCurve)
/* 03B4 */ jalr   $t9
/* 03B8 */ nop
/* 03BC */ beqz   $v0, .L3E0
/* 03C0 */ lw     $gp, 0x28($sp)
/* 03C4 */ lwc1   $f10, 0x68($s0)
/* 03C8 */ lwc1   $f16, 0x6C($s0)
/* 03CC */ lwc1   $f18, 0x70($s0)
/* 03D0 */ sb     $zero, 0x1A3($s0)
/* 03D4 */ swc1   $f10, 0x140($s0)
/* 03D8 */ swc1   $f16, 0x14C($s0)
/* 03DC */ swc1   $f18, 0x148($s0)
.L3E0:
/* 03E0 */ b      .L934
/* 03E4 */ lw     $a0, 0x150($s0)
/* 03E8 */ lbu    $t0, 0x1A0($s0)
.L3EC:
/* 03EC */ sltiu  $at, $t0, 0x10
/* 03F0 */ beql   $at, $zero, .L934
/* 03F4 */ lw     $a0, 0x150($s0)
/* 03F8 */ lw     $at, GOT_ro($gp)
/* 03FC */ sll    $t0, $t0, 2
/* 0400 */ addu   $at, $at, $t0
/* 0404 */ lw     $t0, %lo(jtbl_140)($at)
/* 0408 */ addu   $t0, $t0, $gp
/* 040C */ jr     $t0
/* 0410 */ nop
.L414:
/* 0414 */ lbu    $t4, 0x1A4($s0)
/* 0418 */ lw     $t9, GOT_text($gp)
/* 041C */ addiu  $t1, $sp, 0x68
/* 0420 */ lui    $at, 0x44FA
/* 0424 */ sll    $t3, $t4, 2
/* 0428 */ mtc1   $at, $f4
/* 042C */ addu   $t2, $t3, $t1
/* 0430 */ lw     $a3, 0x0($t2)
/* 0434 */ addiu  $t9, $t9, %lo(CFTreasRobo_startCurve)
/* 0438 */ or     $a0, $s1, $zero
/* 043C */ or     $a1, $s0, $zero
/* 0440 */ or     $a2, $zero, $zero
/* 0444 */ jalr   $t9
/* 0448 */ swc1   $f4, 0x10($sp)
/* 044C */ lw     $gp, 0x28($sp)
/* 0450 */ addiu  $v0, $zero, 0x1
/* 0454 */ sb     $v0, 0x1A3($s0)
/* 0458 */ sb     $v0, 0x1A0($s0)
/* 045C */ b      .L934
/* 0460 */ lw     $a0, 0x150($s0)
.L464:
/* 0464 */ lw     $t9, GOT_text($gp)
/* 0468 */ or     $a0, $s1, $zero
/* 046C */ addiu  $t9, $t9, %lo(CFTreasRobo_grabTreasure)
/* 0470 */ jalr   $t9
/* 0474 */ nop
/* 0478 */ beqz   $v0, .L4D0
/* 047C */ lw     $gp, 0x28($sp)
/* 0480 */ lbu    $t5, 0x1A4($s0)
/* 0484 */ addiu  $t9, $sp, 0x68
/* 0488 */ or     $a0, $s1, $zero
/* 048C */ sll    $t8, $t5, 2
/* 0490 */ addu   $t6, $t8, $t9
/* 0494 */ lw     $t9, GOT_text($gp)
/* 0498 */ lw     $a1, 0x4($t6)
/* 049C */ addiu  $a2, $s0, 0x140
/* 04A0 */ addiu  $t9, $t9, %lo(CFTreasRobo_findCurvePoint)
/* 04A4 */ jalr   $t9
/* 04A8 */ or     $a3, $zero, $zero
/* 04AC */ lbu    $t0, 0x1A4($s0)
/* 04B0 */ lw     $gp, 0x28($sp)
/* 04B4 */ addiu  $t7, $zero, 0x2
/* 04B8 */ addiu  $t3, $sp, 0x68
/* 04BC */ sll    $t4, $t0, 2
/* 04C0 */ sb     $t7, 0x1A0($s0)
/* 04C4 */ addu   $t1, $t4, $t3
/* 04C8 */ lw     $t2, 0x4($t1)
/* 04CC */ sb     $t2, 0x1A5($s0)
.L4D0:
/* 04D0 */ b      .L934
/* 04D4 */ lw     $a0, 0x150($s0)
.L4D8:
/* 04D8 */ lui    $at, 0x428C
/* 04DC */ mtc1   $at, $f8
/* 04E0 */ lwc1   $f6, 0x144($s0)
/* 04E4 */ lw     $t9, GOT_text($gp)
/* 04E8 */ or     $a0, $s1, $zero
/* 04EC */ add.s  $f10, $f6, $f8
/* 04F0 */ addiu  $t9, $t9, %lo(CFTreasRobo_flyTo)
/* 04F4 */ lw     $a1, 0x140($s0)
/* 04F8 */ lw     $a3, 0x148($s0)
/* 04FC */ mfc1   $a2, $f10
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ beqz   $v0, .L518
/* 050C */ lw     $gp, 0x28($sp)
/* 0510 */ addiu  $t5, $zero, 0x3
/* 0514 */ sb     $t5, 0x1A0($s0)
.L518:
/* 0518 */ b      .L934
/* 051C */ lw     $a0, 0x150($s0)
.L520:
/* 0520 */ lw     $t9, GOT_text($gp)
/* 0524 */ lui    $at, 0x44FA
/* 0528 */ mtc1   $at, $f16
/* 052C */ lbu    $a2, 0x1A7($s0)
/* 0530 */ lbu    $a3, 0x1A5($s0)
/* 0534 */ addiu  $t9, $t9, %lo(CFTreasRobo_startCurve)
/* 0538 */ or     $a0, $s1, $zero
/* 053C */ or     $a1, $s0, $zero
/* 0540 */ jalr   $t9
/* 0544 */ swc1   $f16, 0x10($sp)
/* 0548 */ lw     $gp, 0x28($sp)
/* 054C */ addiu  $t8, $zero, 0x1
/* 0550 */ addiu  $t9, $zero, 0x8
/* 0554 */ sb     $t8, 0x1A3($s0)
/* 0558 */ sb     $t9, 0x1A0($s0)
/* 055C */ b      .L934
/* 0560 */ lw     $a0, 0x150($s0)
.L564:
/* 0564 */ lw     $t6, 0x150($s0)
/* 0568 */ addiu  $t7, $zero, 0x9
/* 056C */ beql   $t6, $zero, .L5D8
/* 0570 */ lbu    $v0, 0x1A2($s0)
/* 0574 */ lbu    $t0, 0x1A2($s0)
/* 0578 */ lw     $t2, GOT_gDLL_hud($gp)
/* 057C */ sb     $t7, 0x1A0($s0)
/* 0580 */ addiu  $t4, $t0, 0x1
/* 0584 */ sb     $t4, 0x1A2($s0)
/* 0588 */ lw     $t2, 0x0($t2)
/* 058C */ lbu    $t3, 0x1A6($s0)
/* 0590 */ andi   $t1, $t4, 0xFF
/* 0594 */ lw     $t5, 0x0($t2)
/* 0598 */ subu   $a0, $t3, $t1
/* 059C */ lw     $t9, 0x58($t5)  # gDLL_hud[21]
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ lw     $a0, 0x150($s0)
/* 05AC */ lw     $gp, 0x28($sp)
/* 05B0 */ or     $a1, $s1, $zero
/* 05B4 */ lw     $t8, 0x68($a0)
/* 05B8 */ lw     $a2, 0x14C($s0)
/* 05BC */ lw     $t6, 0x0($t8)
/* 05C0 */ lw     $t9, 0x28($t6)
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ lw     $gp, 0x28($sp)
/* 05D0 */ sw     $zero, 0x150($s0)
/* 05D4 */ lbu    $v0, 0x1A2($s0)
.L5D8:
/* 05D8 */ addiu  $at, $zero, 0x2
/* 05DC */ addiu  $t7, $zero, 0x2
/* 05E0 */ bnel   $v0, $at, .L5F4
/* 05E4 */ lbu    $t0, 0x1A6($s0)
/* 05E8 */ sb     $t7, 0x1A4($s0)
/* 05EC */ lbu    $v0, 0x1A2($s0)
/* 05F0 */ lbu    $t0, 0x1A6($s0)
.L5F4:
/* 05F4 */ slt    $at, $v0, $t0
/* 05F8 */ bnel   $at, $zero, .L628
/* 05FC */ lbu    $t2, 0x1A4($s0)
/* 0600 */ lw     $t4, GOT_gDLL_hud($gp)
/* 0604 */ lw     $t4, 0x0($t4)
/* 0608 */ lw     $t3, 0x0($t4)
/* 060C */ lw     $t9, 0x5C($t3)  # gDLL_hud[22]
/* 0610 */ jalr   $t9
/* 0614 */ nop
/* 0618 */ lw     $gp, 0x28($sp)
/* 061C */ addiu  $t1, $zero, 0xA
/* 0620 */ sb     $t1, 0x1A0($s0)
/* 0624 */ lbu    $t2, 0x1A4($s0)
.L628:
/* 0628 */ lw     $t9, GOT_text($gp)
/* 062C */ addiu  $t8, $sp, 0x68
/* 0630 */ sll    $t5, $t2, 2
/* 0634 */ addu   $t6, $t5, $t8
/* 0638 */ addiu  $t9, $t9, %lo(CFTreasRobo_findCurvePoint)
/* 063C */ lw     $a1, 0x0($t6)
/* 0640 */ or     $a0, $s1, $zero
/* 0644 */ addiu  $a2, $s0, 0x140
/* 0648 */ jalr   $t9
/* 064C */ or     $a3, $zero, $zero
/* 0650 */ lw     $v0, 0x9C($s0)
/* 0654 */ lui    $at, 0x4220
/* 0658 */ mtc1   $at, $f4
/* 065C */ lwc1   $f18, 0x10($v0)
/* 0660 */ lw     $gp, 0x28($sp)
/* 0664 */ sub.s  $f6, $f18, $f4
/* 0668 */ swc1   $f6, 0x10($v0)
/* 066C */ b      .L934
/* 0670 */ lw     $a0, 0x150($s0)
.L674:
/* 0674 */ lui    $at, 0x428C
/* 0678 */ mtc1   $at, $f10
/* 067C */ lwc1   $f8, 0x144($s0)
/* 0680 */ lw     $t9, GOT_text($gp)
/* 0684 */ or     $a0, $s1, $zero
/* 0688 */ add.s  $f16, $f8, $f10
/* 068C */ addiu  $t9, $t9, %lo(CFTreasRobo_flyTo)
/* 0690 */ lw     $a1, 0x140($s0)
/* 0694 */ lw     $a3, 0x148($s0)
/* 0698 */ mfc1   $a2, $f16
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ beqz   $v0, .L6F8
/* 06A8 */ lw     $gp, 0x28($sp)
/* 06AC */ lw     $t9, GOT_text($gp)
/* 06B0 */ lui    $at, 0x44FA
/* 06B4 */ mtc1   $at, $f18
/* 06B8 */ lbu    $a3, 0x1A5($s0)
/* 06BC */ addiu  $t9, $t9, %lo(CFTreasRobo_startCurve)
/* 06C0 */ or     $a0, $s1, $zero
/* 06C4 */ or     $a1, $s0, $zero
/* 06C8 */ addiu  $a2, $zero, 0x1
/* 06CC */ jalr   $t9
/* 06D0 */ swc1   $f18, 0x10($sp)
/* 06D4 */ lw     $gp, 0x28($sp)
/* 06D8 */ addiu  $v0, $zero, 0x2
/* 06DC */ addiu  $v1, $zero, 0x1
/* 06E0 */ addiu  $t7, $zero, 0xF
/* 06E4 */ sb     $v1, 0x1A3($s0)
/* 06E8 */ sb     $v1, 0x1A0($s0)
/* 06EC */ sb     $v0, 0x1A4($s0)
/* 06F0 */ sb     $t7, 0x1A5($s0)
/* 06F4 */ sb     $v0, 0x1A2($s0)
.L6F8:
/* 06F8 */ b      .L934
/* 06FC */ lw     $a0, 0x150($s0)
.L700:
/* 0700 */ lui    $at, 0x428C
/* 0704 */ mtc1   $at, $f6
/* 0708 */ lwc1   $f4, 0x144($s0)
/* 070C */ lw     $t9, GOT_text($gp)
/* 0710 */ or     $a0, $s1, $zero
/* 0714 */ add.s  $f8, $f4, $f6
/* 0718 */ addiu  $t9, $t9, %lo(CFTreasRobo_flyTo)
/* 071C */ lw     $a1, 0x140($s0)
/* 0720 */ lw     $a3, 0x148($s0)
/* 0724 */ mfc1   $a2, $f8
/* 0728 */ jalr   $t9
/* 072C */ nop
/* 0730 */ beqz   $v0, .L73C
/* 0734 */ lw     $gp, 0x28($sp)
/* 0738 */ sb     $zero, 0x1A0($s0)
.L73C:
/* 073C */ b      .L934
/* 0740 */ lw     $a0, 0x150($s0)
.L744:
/* 0744 */ lw     $t9, GOT_bitTableSet($gp)
/* 0748 */ addiu  $a0, $zero, 0x8F7
/* 074C */ or     $a1, $zero, $zero
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $gp, 0x28($sp)
/* 075C */ addiu  $a0, $zero, 0x529
/* 0760 */ addiu  $a1, $zero, 0x1
/* 0764 */ lw     $t9, GOT_bitTableSet($gp)
/* 0768 */ jalr   $t9
/* 076C */ nop
/* 0770 */ lw     $gp, 0x28($sp)
/* 0774 */ addiu  $a0, $zero, 0x590
/* 0778 */ addiu  $a1, $zero, 0x1
/* 077C */ lw     $t9, GOT_bitTableSet($gp)
/* 0780 */ jalr   $t9
/* 0784 */ nop
/* 0788 */ lw     $gp, 0x28($sp)
/* 078C */ addiu  $a0, $zero, 0x591
/* 0790 */ or     $a1, $zero, $zero
/* 0794 */ lw     $t9, GOT_bitTableSet($gp)
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lw     $gp, 0x28($sp)
/* 07A4 */ addiu  $a0, $zero, 0xC
/* 07A8 */ addiu  $a1, $zero, 0x1E
/* 07AC */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 07B0 */ addiu  $a2, $zero, 0x1
/* 07B4 */ lw     $t0, 0x0($t0)
/* 07B8 */ lw     $t4, 0x0($t0)
/* 07BC */ lw     $t9, 0x50($t4)  # gDLL_gameplay[19]
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ lw     $gp, 0x28($sp)
/* 07CC */ addiu  $a0, $zero, 0xC
/* 07D0 */ addiu  $a1, $zero, 0x9
/* 07D4 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 07D8 */ addiu  $a2, $zero, 0x1
/* 07DC */ lw     $t3, 0x0($t3)
/* 07E0 */ lw     $t1, 0x0($t3)
/* 07E4 */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x28($sp)
/* 07F4 */ lw     $t9, GOT_trackGetLayer($gp)
/* 07F8 */ jalr   $t9
/* 07FC */ nop
/* 0800 */ beqz   $v0, .L818
/* 0804 */ lw     $gp, 0x28($sp)
/* 0808 */ lw     $t9, GOT_trackLayerUp($gp)
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lw     $gp, 0x28($sp)
.L818:
/* 0818 */ addiu  $t2, $zero, 0xF
/* 081C */ sb     $t2, 0x1A0($s0)
/* 0820 */ b      .L934
/* 0824 */ lw     $a0, 0x150($s0)
.L828:
/* 0828 */ lw     $t9, GOT_bitTableSet($gp)
/* 082C */ addiu  $a0, $zero, 0x334
/* 0830 */ addiu  $a1, $zero, 0x1
/* 0834 */ jalr   $t9
/* 0838 */ nop
/* 083C */ lwc1   $f2, 0x14C($s0)
/* 0840 */ lwc1   $f0, 0x10($s1)
/* 0844 */ lw     $gp, 0x28($sp)
/* 0848 */ c.lt.s $f2, $f0
/* 084C */ nop
/* 0850 */ bc1fl  .L880
/* 0854 */ swc1   $f2, 0x10($s1)
/* 0858 */ lw     $at, GOT_ro($gp)
/* 085C */ lwc1   $f10, 0x28($s1)
/* 0860 */ lwc1   $f16, %lo(ro_180)($at)
/* 0864 */ sub.s  $f18, $f10, $f16
/* 0868 */ swc1   $f18, 0x28($s1)
/* 086C */ lwc1   $f4, 0x28($s1)
/* 0870 */ add.s  $f6, $f0, $f4
/* 0874 */ b      .L880
/* 0878 */ swc1   $f6, 0x10($s1)
/* 087C */ swc1   $f2, 0x10($s1)
.L880:
/* 0880 */ lw     $t9, GOT_mathSinF($gp)
/* 0884 */ lh     $a0, 0x19E($s0)
/* 0888 */ jalr   $t9
/* 088C */ nop
/* 0890 */ lw     $gp, 0x28($sp)
/* 0894 */ lwc1   $f8, 0x10($s1)
/* 0898 */ lw     $at, GOT_ro($gp)
/* 089C */ lwc1   $f10, %lo(ro_184)($at)
/* 08A0 */ mul.s  $f16, $f10, $f0
/* 08A4 */ add.s  $f18, $f8, $f16
/* 08A8 */ swc1   $f18, 0x10($s1)
/* 08AC */ b      .L934
/* 08B0 */ lw     $a0, 0x150($s0)
.L8B4:
/* 08B4 */ lwc1   $f2, 0x14C($s0)
/* 08B8 */ lwc1   $f0, 0x10($s1)
/* 08BC */ c.lt.s $f2, $f0
/* 08C0 */ nop
/* 08C4 */ bc1fl  .L8F4
/* 08C8 */ swc1   $f2, 0x10($s1)
/* 08CC */ lw     $at, GOT_ro($gp)
/* 08D0 */ lwc1   $f4, 0x28($s1)
/* 08D4 */ lwc1   $f6, %lo(ro_188)($at)
/* 08D8 */ sub.s  $f10, $f4, $f6
/* 08DC */ swc1   $f10, 0x28($s1)
/* 08E0 */ lwc1   $f8, 0x28($s1)
/* 08E4 */ add.s  $f16, $f0, $f8
/* 08E8 */ b      .L8F4
/* 08EC */ swc1   $f16, 0x10($s1)
/* 08F0 */ swc1   $f2, 0x10($s1)
.L8F4:
/* 08F4 */ lw     $t9, GOT_mathSinF($gp)
/* 08F8 */ lh     $a0, 0x19E($s0)
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $gp, 0x28($sp)
/* 0908 */ lwc1   $f18, 0x10($s1)
/* 090C */ lw     $at, GOT_ro($gp)
/* 0910 */ lwc1   $f4, %lo(ro_18C)($at)
/* 0914 */ mul.s  $f6, $f4, $f0
/* 0918 */ add.s  $f10, $f18, $f6
/* 091C */ swc1   $f10, 0x10($s1)
/* 0920 */ b      .L934
/* 0924 */ lw     $a0, 0x150($s0)
.L928:
/* 0928 */ b      .L934
/* 092C */ lw     $a0, 0x150($s0)
.L930:
/* 0930 */ lw     $a0, 0x150($s0)
.L934:
/* 0934 */ beql   $a0, $zero, .L95C
/* 0938 */ lwc1   $f8, 0x14($s1)
/* 093C */ lw     $t5, 0x68($a0)
/* 0940 */ or     $a1, $s1, $zero
/* 0944 */ lw     $t8, 0x0($t5)
/* 0948 */ lw     $t9, 0x24($t8)
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ lw     $gp, 0x28($sp)
/* 0958 */ lwc1   $f8, 0x14($s1)
.L95C:
/* 095C */ lwc1   $f16, 0x88($s1)
/* 0960 */ lwc1   $f4, 0xC($s1)
/* 0964 */ lwc1   $f18, 0x80($s1)
/* 0968 */ sub.s  $f0, $f8, $f16
/* 096C */ lw     $t9, GOT_sqrtf($gp)
/* 0970 */ sub.s  $f2, $f4, $f18
/* 0974 */ mul.s  $f6, $f0, $f0
/* 0978 */ nop
/* 097C */ mul.s  $f10, $f2, $f2
/* 0980 */ jalr   $t9
/* 0984 */ add.s  $f12, $f6, $f10
/* 0988 */ lui    $at, 0xBF80
/* 098C */ mtc1   $at, $f12
/* 0990 */ lui    $at, 0x4170
/* 0994 */ mtc1   $at, $f8
/* 0998 */ lw     $gp, 0x28($sp)
/* 099C */ lui    $at, 0x3F80
/* 09A0 */ div.s  $f2, $f0, $f8
/* 09A4 */ c.lt.s $f2, $f12
/* 09A8 */ nop
/* 09AC */ bc1fl  .L9C0
/* 09B0 */ mtc1   $at, $f12
/* 09B4 */ b      .L9E4
/* 09B8 */ mov.s  $f2, $f12
/* 09BC */ mtc1   $at, $f12
.L9C0:
/* 09C0 */ nop
/* 09C4 */ c.lt.s $f12, $f2
/* 09C8 */ nop
/* 09CC */ bc1fl  .L9E0
/* 09D0 */ mov.s  $f0, $f2
/* 09D4 */ b      .L9E0
/* 09D8 */ mov.s  $f0, $f12
/* 09DC */ mov.s  $f0, $f2
.L9E0:
/* 09E0 */ mov.s  $f2, $f0
.L9E4:
/* 09E4 */ lw     $at, GOT_ro($gp)
/* 09E8 */ lh     $v0, 0x2($s1)
/* 09EC */ lwc1   $f6, 0xC($s1)
/* 09F0 */ lwc1   $f16, %lo(ro_190)($at)
/* 09F4 */ lwc1   $f10, 0x80($s1)
/* 09F8 */ mtc1   $zero, $f0
/* 09FC */ mul.s  $f4, $f2, $f16
/* 0A00 */ sub.s  $f8, $f6, $f10
/* 0A04 */ trunc.w.s $f18, $f4
/* 0A08 */ mfc1   $a2, $f18
/* 0A0C */ nop
/* 0A10 */ sll    $t7, $a2, 16
/* 0A14 */ sra    $a2, $t7, 16
/* 0A18 */ subu   $t4, $a2, $v0
/* 0A1C */ sra    $t3, $t4, 3
/* 0A20 */ addu   $t1, $v0, $t3
/* 0A24 */ sh     $t1, 0x2($s1)
/* 0A28 */ swc1   $f8, 0x50($sp)
/* 0A2C */ lwc1   $f4, 0x84($s1)
/* 0A30 */ lwc1   $f16, 0x10($s1)
/* 0A34 */ sub.s  $f18, $f16, $f4
/* 0A38 */ lwc1   $f16, 0x50($sp)
/* 0A3C */ swc1   $f18, 0x54($sp)
/* 0A40 */ lwc1   $f10, 0x88($s1)
/* 0A44 */ lwc1   $f6, 0x14($s1)
/* 0A48 */ c.eq.s $f0, $f16
/* 0A4C */ lwc1   $f4, 0x54($sp)
/* 0A50 */ sub.s  $f8, $f6, $f10
/* 0A54 */ lwc1   $f18, 0x50($sp)
/* 0A58 */ bc1f   .LA70
/* 0A5C */ swc1   $f8, 0x58($sp)
/* 0A60 */ c.eq.s $f0, $f4
/* 0A64 */ nop
/* 0A68 */ bc1t   .LAF4
/* 0A6C */ nop
.LA70:
/* 0A70 */ lwc1   $f10, 0x58($sp)
/* 0A74 */ trunc.w.s $f6, $f18
/* 0A78 */ lw     $t9, GOT_atan2s($gp)
/* 0A7C */ sw     $a2, 0x38($sp)
/* 0A80 */ trunc.w.s $f8, $f10
/* 0A84 */ mfc1   $a0, $f6
/* 0A88 */ mfc1   $a1, $f8
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lh     $a0, 0x0($s1)
/* 0A98 */ ori    $at, $zero, 0x8001
/* 0A9C */ lw     $gp, 0x28($sp)
/* 0AA0 */ subu   $v1, $v0, $a0
/* 0AA4 */ sll    $t7, $v1, 16
/* 0AA8 */ sra    $t0, $t7, 16
/* 0AAC */ slt    $at, $t0, $at
/* 0AB0 */ lw     $a2, 0x38($sp)
/* 0AB4 */ bnez   $at, .LAD0
/* 0AB8 */ or     $v1, $t0, $zero
/* 0ABC */ lui    $at, 0xFFFF
/* 0AC0 */ ori    $at, $at, 0x1
/* 0AC4 */ addu   $v1, $t0, $at
/* 0AC8 */ sll    $t4, $v1, 16
/* 0ACC */ sra    $v1, $t4, 16
.LAD0:
/* 0AD0 */ slti   $at, $v1, -0x8000
/* 0AD4 */ beqz   $at, .LAE8
/* 0AD8 */ ori    $at, $zero, 0xFFFF
/* 0ADC */ addu   $v1, $v1, $at
/* 0AE0 */ sll    $t1, $v1, 16
/* 0AE4 */ sra    $v1, $t1, 16
.LAE8:
/* 0AE8 */ sra    $t5, $v1, 2
/* 0AEC */ addu   $t8, $a0, $t5
/* 0AF0 */ sh     $t8, 0x0($s1)
.LAF4:
/* 0AF4 */ lw     $t9, GOT_objFindJoint($gp)
/* 0AF8 */ or     $a0, $s1, $zero
/* 0AFC */ or     $a1, $zero, $zero
/* 0B00 */ jalr   $t9
/* 0B04 */ sw     $a2, 0x38($sp)
/* 0B08 */ lw     $gp, 0x28($sp)
/* 0B0C */ beqz   $v0, .LB74
/* 0B10 */ lw     $a2, 0x38($sp)
/* 0B14 */ lw     $t9, GOT_mathSinF($gp)
/* 0B18 */ lh     $a0, 0x19E($s0)
/* 0B1C */ sw     $a2, 0x38($sp)
/* 0B20 */ jalr   $t9
/* 0B24 */ sw     $v0, 0x44($sp)
/* 0B28 */ lw     $a2, 0x38($sp)
/* 0B2C */ lui    $at, 0x3D80
/* 0B30 */ mtc1   $at, $f18
/* 0B34 */ mtc1   $a2, $f16
/* 0B38 */ sll    $t9, $a2, 1
/* 0B3C */ negu   $t6, $t9
/* 0B40 */ cvt.s.w $f4, $f16
/* 0B44 */ mtc1   $t6, $f8
/* 0B48 */ lw     $v1, 0x44($sp)
/* 0B4C */ lw     $gp, 0x28($sp)
/* 0B50 */ cvt.s.w $f16, $f8
/* 0B54 */ mul.s  $f6, $f4, $f18
/* 0B58 */ nop
/* 0B5C */ mul.s  $f10, $f0, $f6
/* 0B60 */ add.s  $f4, $f10, $f16
/* 0B64 */ trunc.w.s $f18, $f4
/* 0B68 */ mfc1   $t0, $f18
/* 0B6C */ nop
/* 0B70 */ sh     $t0, 0x0($v1)
.LB74:
/* 0B74 */ lw     $t9, GOT_text($gp)
/* 0B78 */ or     $a0, $s1, $zero
/* 0B7C */ addiu  $a1, $s0, 0x15C
/* 0B80 */ addiu  $t9, $t9, %lo(CFTreasRobo_updateSparks)
/* 0B84 */ jalr   $t9
/* 0B88 */ nop
/* 0B8C */ beqz   $v0, .LBC0
/* 0B90 */ lw     $gp, 0x28($sp)
/* 0B94 */ lw     $a0, 0x13C($s0)
/* 0B98 */ beql   $a0, $zero, .LBC4
/* 0B9C */ lw     $ra, 0x2C($sp)
/* 0BA0 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0BA4 */ lw     $t4, 0x0($t4)
/* 0BA8 */ lw     $t3, 0x0($t4)
/* 0BAC */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0BB0 */ jalr   $t9
/* 0BB4 */ nop
/* 0BB8 */ lw     $gp, 0x28($sp)
/* 0BBC */ sw     $zero, 0x13C($s0)
.LBC0:
/* 0BC0 */ lw     $ra, 0x2C($sp)
.LBC4:
/* 0BC4 */ lw     $s0, 0x20($sp)
/* 0BC8 */ lw     $s1, 0x24($sp)
/* 0BCC */ jr     $ra
/* 0BD0 */ addiu  $sp, $sp, 0x80

# export 2
glabel CFTreasRobo_update
/* 0BD4 */ lui    $gp, 0x0
/* 0BD8 */ ori    $gp, $gp, 0x0
/* 0BDC */ nop
/* 0BE0 */ addiu  $sp, $sp, -0x40
/* 0BE4 */ sw     $s0, 0x24($sp)
/* 0BE8 */ or     $s0, $a0, $zero
/* 0BEC */ sw     $ra, 0x2C($sp)
/* 0BF0 */ sw     $gp, 0x28($sp)
/* 0BF4 */ lw     $t9, GOT_objGetHit($gp)
/* 0BF8 */ lw     $t6, 0xB8($s0)
/* 0BFC */ or     $a0, $s0, $zero
/* 0C00 */ addiu  $a1, $sp, 0x38
/* 0C04 */ or     $a2, $zero, $zero
/* 0C08 */ or     $a3, $zero, $zero
/* 0C0C */ jalr   $t9
/* 0C10 */ sw     $t6, 0x3C($sp)
/* 0C14 */ addiu  $at, $zero, 0xF
/* 0C18 */ beq    $v0, $at, .LC2C
/* 0C1C */ lw     $gp, 0x28($sp)
/* 0C20 */ addiu  $at, $zero, 0x5
/* 0C24 */ bnel   $v0, $at, .LCF4
/* 0C28 */ lw     $ra, 0x2C($sp)
.LC2C:
/* 0C2C */ lw     $t7, 0x38($sp)
/* 0C30 */ lwc1   $f6, 0xC($s0)
/* 0C34 */ lwc1   $f16, 0x10($s0)
/* 0C38 */ lwc1   $f4, 0xC($t7)
/* 0C3C */ lwc1   $f10, 0x10($t7)
/* 0C40 */ lw     $t9, GOT_text($gp)
/* 0C44 */ sub.s  $f8, $f4, $f6
/* 0C48 */ lwc1   $f6, 0x14($s0)
/* 0C4C */ lwc1   $f4, 0x14($t7)
/* 0C50 */ sub.s  $f18, $f10, $f16
/* 0C54 */ mfc1   $a2, $f8
/* 0C58 */ lui    $at, 0x4170
/* 0C5C */ sub.s  $f8, $f4, $f6
/* 0C60 */ mtc1   $at, $f10
/* 0C64 */ lw     $a1, 0x3C($sp)
/* 0C68 */ mfc1   $a3, $f18
/* 0C6C */ addiu  $t9, $t9, %lo(CFTreasRobo_startSparks)
/* 0C70 */ swc1   $f8, 0x10($sp)
/* 0C74 */ or     $a0, $s0, $zero
/* 0C78 */ addiu  $a1, $a1, 0x15C
/* 0C7C */ jalr   $t9
/* 0C80 */ swc1   $f10, 0x14($sp)
/* 0C84 */ lw     $t8, 0x3C($sp)
/* 0C88 */ lw     $gp, 0x28($sp)
/* 0C8C */ lw     $a0, 0x13C($t8)
/* 0C90 */ beqz   $a0, .LCB4
/* 0C94 */ nop
/* 0C98 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0C9C */ lw     $t9, 0x0($t9)
/* 0CA0 */ lw     $t0, 0x0($t9)
/* 0CA4 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0CA8 */ jalr   $t9
/* 0CAC */ nop
/* 0CB0 */ lw     $gp, 0x28($sp)
.LCB4:
/* 0CB4 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0CB8 */ sw     $zero, 0x10($sp)
/* 0CBC */ sw     $zero, 0x14($sp)
/* 0CC0 */ lw     $t1, 0x0($t1)
/* 0CC4 */ sw     $zero, 0x18($sp)
/* 0CC8 */ lw     $a3, 0x3C($sp)
/* 0CCC */ lw     $t2, 0x0($t1)
/* 0CD0 */ or     $a0, $s0, $zero
/* 0CD4 */ addiu  $a1, $zero, 0xB16
/* 0CD8 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0CDC */ addiu  $a2, $zero, 0x7F
/* 0CE0 */ addiu  $a3, $a3, 0x13C
/* 0CE4 */ jalr   $t9
/* 0CE8 */ nop
/* 0CEC */ lw     $gp, 0x28($sp)
/* 0CF0 */ lw     $ra, 0x2C($sp)
.LCF4:
/* 0CF4 */ lw     $s0, 0x24($sp)
/* 0CF8 */ addiu  $sp, $sp, 0x40
/* 0CFC */ jr     $ra
/* 0D00 */ nop

# export 3
glabel CFTreasRobo_print
/* 0D04 */ lui    $gp, 0x0
/* 0D08 */ ori    $gp, $gp, 0x0
/* 0D0C */ nop
/* 0D10 */ addiu  $sp, $sp, -0x68
/* 0D14 */ sw     $s0, 0x1C($sp)
/* 0D18 */ or     $s0, $a0, $zero
/* 0D1C */ sw     $ra, 0x2C($sp)
/* 0D20 */ sw     $gp, 0x28($sp)
/* 0D24 */ sw     $s2, 0x24($sp)
/* 0D28 */ sw     $s1, 0x20($sp)
/* 0D2C */ sw     $a1, 0x6C($sp)
/* 0D30 */ sw     $a2, 0x70($sp)
/* 0D34 */ sw     $a3, 0x74($sp)
/* 0D38 */ lw     $s1, 0xB8($s0)
/* 0D3C */ or     $a0, $s0, $zero
/* 0D40 */ lh     $t6, 0x19E($s1)
/* 0D44 */ lw     $s2, 0x158($s1)
/* 0D48 */ addiu  $t7, $t6, 0x800
/* 0D4C */ sh     $t7, 0x19E($s1)
/* 0D50 */ lb     $t8, 0x7F($sp)
/* 0D54 */ lw     $a1, 0x6C($sp)
/* 0D58 */ beql   $t8, $zero, .LF98
/* 0D5C */ lw     $ra, 0x2C($sp)
/* 0D60 */ lw     $t9, 0x78($sp)
/* 0D64 */ lui    $at, 0x3F80
/* 0D68 */ mtc1   $at, $f4
/* 0D6C */ sw     $t9, 0x10($sp)
/* 0D70 */ lw     $t9, GOT_objDrawModel($gp)
/* 0D74 */ lw     $a2, 0x70($sp)
/* 0D78 */ lw     $a3, 0x74($sp)
/* 0D7C */ jalr   $t9
/* 0D80 */ swc1   $f4, 0x14($sp)
/* 0D84 */ lbu    $v0, 0x1A0($s1)
/* 0D88 */ addiu  $at, $zero, 0xC
/* 0D8C */ lw     $gp, 0x28($sp)
/* 0D90 */ beq    $v0, $at, .LE4C
/* 0D94 */ addiu  $at, $zero, 0xD
/* 0D98 */ beq    $v0, $at, .LE4C
/* 0D9C */ nop
/* 0DA0 */ lh     $t0, 0x19E($s1)
/* 0DA4 */ addiu  $at, $zero, 0x1600
/* 0DA8 */ addiu  $t2, $zero, 0xFF
/* 0DAC */ div    $zero, $t0, $at
/* 0DB0 */ mfhi   $t1
/* 0DB4 */ or     $a0, $s0, $zero
/* 0DB8 */ bnez   $t1, .LE4C
/* 0DBC */ or     $a1, $zero, $zero
/* 0DC0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0DC4 */ addiu  $t3, $sp, 0x4C
/* 0DC8 */ sh     $t2, 0x3C($sp)
/* 0DCC */ sw     $t3, 0x10($sp)
/* 0DD0 */ addiu  $a2, $sp, 0x44
/* 0DD4 */ addiu  $a3, $sp, 0x48
/* 0DD8 */ jalr   $t9
/* 0DDC */ sw     $zero, 0x14($sp)
/* 0DE0 */ lwc1   $f6, 0x44($sp)
/* 0DE4 */ lwc1   $f8, 0xC($s0)
/* 0DE8 */ lwc1   $f16, 0x48($sp)
/* 0DEC */ lw     $gp, 0x28($sp)
/* 0DF0 */ sub.s  $f10, $f6, $f8
/* 0DF4 */ lwc1   $f6, 0x4C($sp)
/* 0DF8 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0DFC */ addiu  $t4, $zero, -0x1
/* 0E00 */ swc1   $f10, 0x44($sp)
/* 0E04 */ lwc1   $f18, 0x10($s0)
/* 0E08 */ lw     $t5, 0x0($t5)
/* 0E0C */ or     $a0, $s0, $zero
/* 0E10 */ sub.s  $f4, $f16, $f18
/* 0E14 */ addiu  $a1, $zero, 0x35E
/* 0E18 */ addiu  $a2, $sp, 0x38
/* 0E1C */ or     $a3, $zero, $zero
/* 0E20 */ swc1   $f4, 0x48($sp)
/* 0E24 */ lwc1   $f8, 0x14($s0)
/* 0E28 */ sw     $zero, 0x14($sp)
/* 0E2C */ sw     $t4, 0x10($sp)
/* 0E30 */ sub.s  $f10, $f6, $f8
/* 0E34 */ swc1   $f10, 0x4C($sp)
/* 0E38 */ lw     $t6, 0x0($t5)
/* 0E3C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0E40 */ jalr   $t9
/* 0E44 */ nop
/* 0E48 */ lw     $gp, 0x28($sp)
.LE4C:
/* 0E4C */ beql   $s2, $zero, .LF98
/* 0E50 */ lw     $ra, 0x2C($sp)
/* 0E54 */ lw     $v0, 0x150($s1)
/* 0E58 */ beql   $v0, $zero, .LF98
/* 0E5C */ lw     $ra, 0x2C($sp)
/* 0E60 */ beqz   $v0, .LEBC
/* 0E64 */ nop
/* 0E68 */ lwc1   $f16, 0xC($s0)
/* 0E6C */ lwc1   $f18, 0xC($v0)
/* 0E70 */ lw     $t9, GOT_text($gp)
/* 0E74 */ addiu  $a0, $sp, 0x54
/* 0E78 */ sub.s  $f4, $f16, $f18
/* 0E7C */ addiu  $t9, $t9, %lo(CFTreasRobo_vectorToAngles)
/* 0E80 */ or     $a1, $s2, $zero
/* 0E84 */ addiu  $a2, $s2, 0x2
/* 0E88 */ swc1   $f4, 0x54($sp)
/* 0E8C */ lw     $t7, 0x150($s1)
/* 0E90 */ lwc1   $f6, 0x10($s0)
/* 0E94 */ lwc1   $f8, 0x10($t7)
/* 0E98 */ sub.s  $f10, $f6, $f8
/* 0E9C */ swc1   $f10, 0x58($sp)
/* 0EA0 */ lw     $t8, 0x150($s1)
/* 0EA4 */ lwc1   $f16, 0x14($s0)
/* 0EA8 */ lwc1   $f18, 0x14($t8)
/* 0EAC */ sub.s  $f4, $f16, $f18
/* 0EB0 */ jalr   $t9
/* 0EB4 */ swc1   $f4, 0x5C($sp)
/* 0EB8 */ lw     $gp, 0x28($sp)
.LEBC:
/* 0EBC */ lw     $t9, GOT_objFindTexture($gp)
/* 0EC0 */ or     $a0, $s2, $zero
/* 0EC4 */ or     $a1, $zero, $zero
/* 0EC8 */ jalr   $t9
/* 0ECC */ or     $a2, $zero, $zero
/* 0ED0 */ beqz   $v0, .LF18
/* 0ED4 */ lw     $gp, 0x28($sp)
/* 0ED8 */ lh     $t0, 0xA($v0)
/* 0EDC */ lh     $t3, 0x8($v0)
/* 0EE0 */ addiu  $t1, $t0, 0x40
/* 0EE4 */ addiu  $t4, $t3, 0x8
/* 0EE8 */ bgez   $t1, .LEFC
/* 0EEC */ andi   $t2, $t1, 0x7FF
/* 0EF0 */ beqz   $t2, .LEFC
/* 0EF4 */ nop
/* 0EF8 */ addiu  $t2, $t2, -0x800
.LEFC:
/* 0EFC */ sh     $t2, 0xA($v0)
/* 0F00 */ bgez   $t4, .LF14
/* 0F04 */ andi   $t5, $t4, 0x7FF
/* 0F08 */ beqz   $t5, .LF14
/* 0F0C */ nop
/* 0F10 */ addiu  $t5, $t5, -0x800
.LF14:
/* 0F14 */ sh     $t5, 0x8($v0)
.LF18:
/* 0F18 */ lw     $t9, GOT_mathSinF($gp)
/* 0F1C */ lh     $a0, 0x19E($s1)
/* 0F20 */ jalr   $t9
/* 0F24 */ nop
/* 0F28 */ lui    $at, 0x4280
/* 0F2C */ mtc1   $at, $f6
/* 0F30 */ lw     $gp, 0x28($sp)
/* 0F34 */ lui    $at, 0x3F80
/* 0F38 */ mul.s  $f8, $f0, $f6
/* 0F3C */ mtc1   $at, $f6
/* 0F40 */ or     $a0, $s2, $zero
/* 0F44 */ trunc.w.s $f10, $f8
/* 0F48 */ mfc1   $t9, $f10
/* 0F4C */ nop
/* 0F50 */ addiu  $t7, $t9, 0xBF
/* 0F54 */ sb     $t7, 0x36($s2)
/* 0F58 */ lwc1   $f16, 0xC($s0)
/* 0F5C */ swc1   $f16, 0xC($s2)
/* 0F60 */ lwc1   $f18, 0x10($s0)
/* 0F64 */ swc1   $f18, 0x10($s2)
/* 0F68 */ lwc1   $f4, 0x14($s0)
/* 0F6C */ swc1   $f4, 0x14($s2)
/* 0F70 */ lw     $t9, GOT_objDrawModel($gp)
/* 0F74 */ lw     $t8, 0x78($sp)
/* 0F78 */ lw     $a3, 0x74($sp)
/* 0F7C */ lw     $a2, 0x70($sp)
/* 0F80 */ lw     $a1, 0x6C($sp)
/* 0F84 */ swc1   $f6, 0x14($sp)
/* 0F88 */ jalr   $t9
/* 0F8C */ sw     $t8, 0x10($sp)
/* 0F90 */ lw     $gp, 0x28($sp)
/* 0F94 */ lw     $ra, 0x2C($sp)
.LF98:
/* 0F98 */ lw     $s0, 0x1C($sp)
/* 0F9C */ lw     $s1, 0x20($sp)
/* 0FA0 */ lw     $s2, 0x24($sp)
/* 0FA4 */ jr     $ra
/* 0FA8 */ addiu  $sp, $sp, 0x68

# Vector to yaw and pitch; aims the beam from robot to treasure.
glabel CFTreasRobo_vectorToAngles
/* 0FAC */ lui    $gp, 0x0
/* 0FB0 */ ori    $gp, $gp, 0x0
/* 0FB4 */ nop
/* 0FB8 */ addiu  $sp, $sp, -0x20
/* 0FBC */ sw     $ra, 0x1C($sp)
/* 0FC0 */ sw     $gp, 0x18($sp)
/* 0FC4 */ sw     $a1, 0x24($sp)
/* 0FC8 */ sw     $a2, 0x28($sp)
/* 0FCC */ or     $a3, $a0, $zero
/* 0FD0 */ lwc1   $f4, 0x0($a3)
/* 0FD4 */ lwc1   $f8, 0x8($a3)
/* 0FD8 */ lw     $t9, GOT_atan2s($gp)
/* 0FDC */ trunc.w.s $f6, $f4
/* 0FE0 */ sw     $a3, 0x20($sp)
/* 0FE4 */ trunc.w.s $f10, $f8
/* 0FE8 */ mfc1   $a0, $f6
/* 0FEC */ mfc1   $a1, $f10
/* 0FF0 */ jalr   $t9
/* 0FF4 */ nop
/* 0FF8 */ lw     $t8, 0x24($sp)
/* 0FFC */ lw     $a3, 0x20($sp)
/* 1000 */ lw     $gp, 0x18($sp)
/* 1004 */ sh     $v0, 0x0($t8)
/* 1008 */ lwc1   $f2, 0x8($a3)
/* 100C */ lwc1   $f0, 0x0($a3)
/* 1010 */ lw     $t9, GOT_sqrtf($gp)
/* 1014 */ mul.s  $f16, $f2, $f2
/* 1018 */ nop
/* 101C */ mul.s  $f18, $f0, $f0
/* 1020 */ jalr   $t9
/* 1024 */ add.s  $f12, $f16, $f18
/* 1028 */ lw     $a3, 0x20($sp)
/* 102C */ lw     $gp, 0x18($sp)
/* 1030 */ trunc.w.s $f4, $f0
/* 1034 */ lwc1   $f6, 0x4($a3)
/* 1038 */ lw     $t9, GOT_atan2s($gp)
/* 103C */ trunc.w.s $f8, $f6
/* 1040 */ mfc1   $a0, $f4
/* 1044 */ mfc1   $a1, $f8
/* 1048 */ jalr   $t9
/* 104C */ nop
/* 1050 */ lw     $t1, 0x28($sp)
/* 1054 */ lw     $gp, 0x18($sp)
/* 1058 */ sh     $v0, 0x0($t1)
/* 105C */ lw     $ra, 0x1C($sp)
/* 1060 */ jr     $ra
/* 1064 */ addiu  $sp, $sp, 0x20

# export 4
glabel CFTreasRobo_free
/* 1068 */ lui    $gp, 0x0
/* 106C */ ori    $gp, $gp, 0x0
/* 1070 */ nop
/* 1074 */ addiu  $sp, $sp, -0x28
/* 1078 */ sw     $ra, 0x1C($sp)
/* 107C */ sw     $gp, 0x18($sp)
/* 1080 */ sw     $a0, 0x28($sp)
/* 1084 */ lw     $t6, 0x28($sp)
/* 1088 */ bnez   $a1, .L10BC
/* 108C */ lw     $v0, 0xB8($t6)
/* 1090 */ lw     $a0, 0x158($v0)
/* 1094 */ beql   $a0, $zero, .L10C0
/* 1098 */ lw     $a0, 0x154($v0)
/* 109C */ lw     $t9, GOT_objFreeObject($gp)
/* 10A0 */ sw     $v0, 0x24($sp)
/* 10A4 */ sw     $a1, 0x2C($sp)
/* 10A8 */ jalr   $t9
/* 10AC */ nop
/* 10B0 */ lw     $gp, 0x18($sp)
/* 10B4 */ lw     $v0, 0x24($sp)
/* 10B8 */ lw     $a1, 0x2C($sp)
.L10BC:
/* 10BC */ lw     $a0, 0x154($v0)
.L10C0:
/* 10C0 */ beqz   $a0, .L10E0
/* 10C4 */ nop
/* 10C8 */ bnez   $a1, .L10E0
/* 10CC */ nop
/* 10D0 */ lw     $t9, GOT_objFreeObject($gp)
/* 10D4 */ jalr   $t9
/* 10D8 */ nop
/* 10DC */ lw     $gp, 0x18($sp)
.L10E0:
/* 10E0 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 10E4 */ lw     $a0, 0x28($sp)
/* 10E8 */ addiu  $a1, $zero, 0x35
/* 10EC */ jalr   $t9
/* 10F0 */ nop
/* 10F4 */ lw     $gp, 0x18($sp)
/* 10F8 */ lw     $t7, GOT_gDLL_hud($gp)
/* 10FC */ lw     $t7, 0x0($t7)
/* 1100 */ lw     $t8, 0x0($t7)
/* 1104 */ lw     $t9, 0x5C($t8)  # gDLL_hud[22]
/* 1108 */ jalr   $t9
/* 110C */ nop
/* 1110 */ lw     $gp, 0x18($sp)
/* 1114 */ lw     $a0, 0x28($sp)
/* 1118 */ lw     $t0, GOT_gDLL_expgfx($gp)
/* 111C */ lw     $t0, 0x0($t0)
/* 1120 */ lw     $t1, 0x0($t0)
/* 1124 */ lw     $t9, 0x18($t1)  # gDLL_expgfx[5]
/* 1128 */ jalr   $t9
/* 112C */ nop
/* 1130 */ lw     $gp, 0x18($sp)
/* 1134 */ lw     $ra, 0x1C($sp)
/* 1138 */ addiu  $sp, $sp, 0x28
/* 113C */ jr     $ra
/* 1140 */ nop

# export 5
glabel CFTreasRobo_getModelFlags
/* 1144 */ sw     $a0, 0x0($sp)
/* 1148 */ or     $v0, $zero, $zero
/* 114C */ jr     $ra
/* 1150 */ nop

# export 6
glabel CFTreasRobo_getStateSize
/* 1154 */ sw     $a0, 0x0($sp)
/* 1158 */ sw     $a1, 0x4($sp)
/* 115C */ addiu  $v0, $zero, 0x1AC
/* 1160 */ jr     $ra
/* 1164 */ nop

# Flies to 70 above the nearest object of group 0x21 and takes it as cargo on arrival.
glabel CFTreasRobo_grabTreasure
/* 1168 */ lui    $gp, 0x0
/* 116C */ ori    $gp, $gp, 0x0
/* 1170 */ nop
/* 1174 */ addiu  $sp, $sp, -0x30
/* 1178 */ sw     $ra, 0x1C($sp)
/* 117C */ sw     $gp, 0x18($sp)
/* 1180 */ or     $a1, $a0, $zero
/* 1184 */ lui    $at, 0x43C8
/* 1188 */ mtc1   $at, $f4
/* 118C */ lw     $t9, GOT_objGetNearestType($gp)
/* 1190 */ addiu  $a0, $zero, 0x21
/* 1194 */ swc1   $f4, 0x2C($sp)
/* 1198 */ lw     $t6, 0xB8($a1)
/* 119C */ sw     $a1, 0x30($sp)
/* 11A0 */ addiu  $a2, $sp, 0x2C
/* 11A4 */ jalr   $t9
/* 11A8 */ sw     $t6, 0x24($sp)
/* 11AC */ beqz   $v0, .L1200
/* 11B0 */ lw     $gp, 0x18($sp)
/* 11B4 */ lui    $at, 0x428C
/* 11B8 */ mtc1   $at, $f8
/* 11BC */ lwc1   $f6, 0x10($v0)
/* 11C0 */ lw     $t9, GOT_text($gp)
/* 11C4 */ lw     $a1, 0xC($v0)
/* 11C8 */ add.s  $f10, $f6, $f8
/* 11CC */ lw     $a3, 0x14($v0)
/* 11D0 */ addiu  $t9, $t9, %lo(CFTreasRobo_flyTo)
/* 11D4 */ sw     $v0, 0x28($sp)
/* 11D8 */ mfc1   $a2, $f10
/* 11DC */ jalr   $t9
/* 11E0 */ lw     $a0, 0x30($sp)
/* 11E4 */ lw     $gp, 0x18($sp)
/* 11E8 */ beqz   $v0, .L1200
/* 11EC */ lw     $v1, 0x28($sp)
/* 11F0 */ lw     $t7, 0x24($sp)
/* 11F4 */ addiu  $v0, $zero, 0x1
/* 11F8 */ b      .L1204
/* 11FC */ sw     $v1, 0x150($t7)
.L1200:
/* 1200 */ or     $v0, $zero, $zero
.L1204:
/* 1204 */ lw     $ra, 0x1C($sp)
/* 1208 */ addiu  $sp, $sp, 0x30
/* 120C */ jr     $ra
/* 1210 */ nop

# Moves 2 units a tick towards a point, true when closer than 5.
glabel CFTreasRobo_flyTo
/* 1214 */ lui    $gp, 0x0
/* 1218 */ ori    $gp, $gp, 0x0
/* 121C */ nop
/* 1220 */ addiu  $sp, $sp, -0x38
/* 1224 */ sw     $a3, 0x44($sp)
/* 1228 */ or     $a3, $a0, $zero
/* 122C */ sw     $ra, 0x1C($sp)
/* 1230 */ sw     $gp, 0x18($sp)
/* 1234 */ sw     $a0, 0x38($sp)
/* 1238 */ sw     $a1, 0x3C($sp)
/* 123C */ sw     $a2, 0x40($sp)
/* 1240 */ lwc1   $f4, 0x3C($sp)
/* 1244 */ lwc1   $f6, 0xC($a3)
/* 1248 */ lwc1   $f10, 0x40($sp)
/* 124C */ lw     $t9, GOT_sqrtf($gp)
/* 1250 */ sub.s  $f8, $f4, $f6
/* 1254 */ lwc1   $f4, 0x44($sp)
/* 1258 */ lui    $at, 0x4000
/* 125C */ mtc1   $at, $f2
/* 1260 */ swc1   $f8, 0x34($sp)
/* 1264 */ lwc1   $f16, 0x10($a3)
/* 1268 */ sub.s  $f18, $f10, $f16
/* 126C */ mul.s  $f16, $f8, $f8
/* 1270 */ swc1   $f18, 0x30($sp)
/* 1274 */ lwc1   $f6, 0x14($a3)
/* 1278 */ sw     $a3, 0x38($sp)
/* 127C */ swc1   $f2, 0x24($sp)
/* 1280 */ sub.s  $f10, $f4, $f6
/* 1284 */ mul.s  $f4, $f18, $f18
/* 1288 */ swc1   $f10, 0x2C($sp)
/* 128C */ mul.s  $f8, $f10, $f10
/* 1290 */ add.s  $f6, $f16, $f4
/* 1294 */ jalr   $t9
/* 1298 */ add.s  $f12, $f6, $f8
/* 129C */ lui    $at, 0x40A0
/* 12A0 */ mtc1   $at, $f18
/* 12A4 */ lw     $gp, 0x18($sp)
/* 12A8 */ lw     $a3, 0x38($sp)
/* 12AC */ c.lt.s $f0, $f18
/* 12B0 */ lwc1   $f2, 0x24($sp)
/* 12B4 */ lwc1   $f16, 0x3C($sp)
/* 12B8 */ lui    $at, 0x4080
/* 12BC */ bc1f   .L12E0
/* 12C0 */ lwc1   $f18, 0x34($sp)
/* 12C4 */ swc1   $f16, 0xC($a3)
/* 12C8 */ lwc1   $f4, 0x40($sp)
/* 12CC */ addiu  $v0, $zero, 0x1
/* 12D0 */ swc1   $f4, 0x10($a3)
/* 12D4 */ lwc1   $f10, 0x44($sp)
/* 12D8 */ b      .L13CC
/* 12DC */ swc1   $f10, 0x14($a3)
.L12E0:
/* 12E0 */ mtc1   $at, $f6
/* 12E4 */ lui    $at, 0x3E00
/* 12E8 */ lwc1   $f16, 0x30($sp)
/* 12EC */ c.lt.s $f0, $f6
/* 12F0 */ addiu  $a0, $sp, 0x34
/* 12F4 */ addiu  $a1, $sp, 0x30
/* 12F8 */ bc1fl  .L1314
/* 12FC */ mtc1   $zero, $f0
/* 1300 */ mtc1   $at, $f8
/* 1304 */ nop
/* 1308 */ mul.s  $f2, $f0, $f8
/* 130C */ nop
/* 1310 */ mtc1   $zero, $f0
.L1314:
/* 1314 */ nop
/* 1318 */ c.eq.s $f18, $f0
/* 131C */ nop
/* 1320 */ bc1f   .L1348
/* 1324 */ nop
/* 1328 */ c.eq.s $f16, $f0
/* 132C */ lwc1   $f4, 0x2C($sp)
/* 1330 */ bc1f   .L1348
/* 1334 */ nop
/* 1338 */ c.eq.s $f4, $f0
/* 133C */ nop
/* 1340 */ bc1tl  .L136C
/* 1344 */ lwc1   $f10, 0x34($sp)
.L1348:
/* 1348 */ lw     $t9, GOT_guNormalize($gp)
/* 134C */ addiu  $a2, $sp, 0x2C
/* 1350 */ sw     $a3, 0x38($sp)
/* 1354 */ jalr   $t9
/* 1358 */ swc1   $f2, 0x24($sp)
/* 135C */ lw     $gp, 0x18($sp)
/* 1360 */ lw     $a3, 0x38($sp)
/* 1364 */ lwc1   $f2, 0x24($sp)
/* 1368 */ lwc1   $f10, 0x34($sp)
.L136C:
/* 136C */ lw     $v1, GOT_D_8008C958($gp)
/* 1370 */ lwc1   $f16, 0xC($a3)
/* 1374 */ mul.s  $f6, $f10, $f2
/* 1378 */ lwc1   $f8, 0x0($v1)
/* 137C */ or     $v0, $zero, $zero
/* 1380 */ mul.s  $f18, $f6, $f8
/* 1384 */ add.s  $f4, $f16, $f18
/* 1388 */ lwc1   $f18, 0x10($a3)
/* 138C */ swc1   $f4, 0xC($a3)
/* 1390 */ lwc1   $f10, 0x30($sp)
/* 1394 */ lwc1   $f8, 0x0($v1)
/* 1398 */ mul.s  $f6, $f10, $f2
/* 139C */ nop
/* 13A0 */ mul.s  $f16, $f6, $f8
/* 13A4 */ add.s  $f4, $f18, $f16
/* 13A8 */ lwc1   $f16, 0x14($a3)
/* 13AC */ swc1   $f4, 0x10($a3)
/* 13B0 */ lwc1   $f10, 0x2C($sp)
/* 13B4 */ lwc1   $f8, 0x0($v1)
/* 13B8 */ mul.s  $f6, $f10, $f2
/* 13BC */ nop
/* 13C0 */ mul.s  $f18, $f6, $f8
/* 13C4 */ add.s  $f4, $f16, $f18
/* 13C8 */ swc1   $f4, 0x14($a3)
.L13CC:
/* 13CC */ lw     $ra, 0x1C($sp)
/* 13D0 */ addiu  $sp, $sp, 0x38
/* 13D4 */ jr     $ra
/* 13D8 */ nop

# Position of the nearest curve point of a kind.
glabel CFTreasRobo_findCurvePoint
/* 13DC */ lui    $gp, 0x0
/* 13E0 */ ori    $gp, $gp, 0x0
/* 13E4 */ nop
/* 13E8 */ addiu  $sp, $sp, -0x38
/* 13EC */ sw     $ra, 0x24($sp)
/* 13F0 */ sw     $gp, 0x20($sp)
/* 13F4 */ sw     $a2, 0x40($sp)
/* 13F8 */ addiu  $at, $zero, 0x1
/* 13FC */ bne    $a3, $at, .L1410
/* 1400 */ addiu  $t8, $zero, 0x2
/* 1404 */ sw     $zero, 0x2C($sp)
/* 1408 */ b      .L1420
/* 140C */ sw     $zero, 0x30($sp)
.L1410:
/* 1410 */ addiu  $t6, $zero, 0x19
/* 1414 */ addiu  $t7, $zero, 0x15
/* 1418 */ sw     $t6, 0x2C($sp)
/* 141C */ sw     $t7, 0x30($sp)
.L1420:
/* 1420 */ lw     $t9, GOT_gDLL_curves($gp)
/* 1424 */ lwc1   $f12, 0xC($a0)
/* 1428 */ lwc1   $f14, 0x10($a0)
/* 142C */ lw     $t9, 0x0($t9)
/* 1430 */ lw     $a2, 0x14($a0)
/* 1434 */ sw     $a1, 0x14($sp)
/* 1438 */ sw     $t8, 0x10($sp)
/* 143C */ lw     $t0, 0x0($t9)
/* 1440 */ addiu  $a3, $sp, 0x2C
/* 1444 */ lw     $t9, 0x14($t0)  # gDLL_curves[4]
/* 1448 */ jalr   $t9
/* 144C */ nop
/* 1450 */ lw     $gp, 0x20($sp)
/* 1454 */ bltz   $v0, .L1494
/* 1458 */ or     $a0, $v0, $zero
/* 145C */ lw     $t1, GOT_gDLL_curves($gp)
/* 1460 */ lw     $t1, 0x0($t1)
/* 1464 */ lw     $t2, 0x0($t1)
/* 1468 */ lw     $t9, 0x1C($t2)  # gDLL_curves[6]
/* 146C */ jalr   $t9
/* 1470 */ nop
/* 1474 */ lw     $v1, 0x40($sp)
/* 1478 */ lwc1   $f4, 0x8($v0)
/* 147C */ lw     $gp, 0x20($sp)
/* 1480 */ swc1   $f4, 0x0($v1)
/* 1484 */ lwc1   $f6, 0xC($v0)
/* 1488 */ swc1   $f6, 0x4($v1)
/* 148C */ lwc1   $f8, 0x10($v0)
/* 1490 */ swc1   $f8, 0x8($v1)
.L1494:
/* 1494 */ lw     $ra, 0x24($sp)
/* 1498 */ addiu  $sp, $sp, 0x38
/* 149C */ jr     $ra
/* 14A0 */ nop

# Does nothing and has no caller.
glabel CFTreasRobo_emptyUnused
/* 14A4 */ jr     $ra
/* 14A8 */ nop

# Byte 0x31 of the nearest curve point of kind 0; 2 and 3 set bits 0x8CA and 0x8C9.
glabel CFTreasRobo_getCurvePointAction
/* 14AC */ lui    $gp, 0x0
/* 14B0 */ ori    $gp, $gp, 0x0
/* 14B4 */ nop
/* 14B8 */ addiu  $sp, $sp, -0x38
/* 14BC */ sw     $ra, 0x24($sp)
/* 14C0 */ sw     $gp, 0x20($sp)
/* 14C4 */ lw     $t8, GOT_gDLL_curves($gp)
/* 14C8 */ sw     $zero, 0x30($sp)
/* 14CC */ lw     $a2, 0x14($a0)
/* 14D0 */ lw     $t8, 0x0($t8)
/* 14D4 */ lwc1   $f14, 0x10($a0)
/* 14D8 */ lwc1   $f12, 0xC($a0)
/* 14DC */ addiu  $t6, $zero, 0x1
/* 14E0 */ addiu  $t7, $zero, -0x1
/* 14E4 */ sw     $t7, 0x14($sp)
/* 14E8 */ sw     $t6, 0x10($sp)
/* 14EC */ lw     $t9, 0x0($t8)
/* 14F0 */ addiu  $a3, $sp, 0x30
/* 14F4 */ lw     $t9, 0x14($t9)  # gDLL_curves[4]
/* 14F8 */ jalr   $t9
/* 14FC */ nop
/* 1500 */ lw     $gp, 0x20($sp)
/* 1504 */ bltz   $v0, .L1530
/* 1508 */ or     $a0, $v0, $zero
/* 150C */ lw     $t0, GOT_gDLL_curves($gp)
/* 1510 */ lw     $t0, 0x0($t0)
/* 1514 */ lw     $t1, 0x0($t0)
/* 1518 */ lw     $t9, 0x1C($t1)  # gDLL_curves[6]
/* 151C */ jalr   $t9
/* 1520 */ nop
/* 1524 */ lw     $gp, 0x20($sp)
/* 1528 */ b      .L1534
/* 152C */ lbu    $v0, 0x31($v0)
.L1530:
/* 1530 */ or     $v0, $zero, $zero
.L1534:
/* 1534 */ lw     $ra, 0x24($sp)
/* 1538 */ addiu  $sp, $sp, 0x38
/* 153C */ jr     $ra
/* 1540 */ nop

# same code as movelibStartCurve
glabel CFTreasRobo_startCurve
/* 1544 */ lui    $gp, 0x0
/* 1548 */ ori    $gp, $gp, 0x0
/* 154C */ nop
/* 1550 */ addiu  $sp, $sp, -0x30
/* 1554 */ sw     $ra, 0x24($sp)
/* 1558 */ sw     $gp, 0x20($sp)
/* 155C */ sw     $a0, 0x30($sp)
/* 1560 */ sw     $a1, 0x34($sp)
/* 1564 */ sw     $a3, 0x3C($sp)
/* 1568 */ addiu  $at, $zero, 0x1
/* 156C */ bne    $a2, $at, .L1580
/* 1570 */ addiu  $t6, $zero, 0x19
/* 1574 */ sw     $zero, 0x28($sp)
/* 1578 */ b      .L158C
/* 157C */ sw     $zero, 0x2C($sp)
.L1580:
/* 1580 */ addiu  $t7, $zero, 0x15
/* 1584 */ sw     $t6, 0x28($sp)
/* 1588 */ sw     $t7, 0x2C($sp)
.L158C:
/* 158C */ lw     $t9, GOT_gDLL_curves($gp)
/* 1590 */ lw     $t8, 0x3C($sp)
/* 1594 */ lw     $a0, 0x34($sp)
/* 1598 */ lw     $t9, 0x0($t9)
/* 159C */ sw     $t8, 0x10($sp)
/* 15A0 */ lw     $a1, 0x30($sp)
/* 15A4 */ lw     $t0, 0x0($t9)
/* 15A8 */ lw     $a2, 0x40($sp)
/* 15AC */ addiu  $a3, $sp, 0x28
/* 15B0 */ lw     $t9, 0x8C($t0)  # gDLL_curves[34]
/* 15B4 */ jalr   $t9
/* 15B8 */ nop
/* 15BC */ lw     $gp, 0x20($sp)
/* 15C0 */ lw     $ra, 0x24($sp)
/* 15C4 */ addiu  $sp, $sp, 0x30
/* 15C8 */ jr     $ra
/* 15CC */ nop

# Advances on the curve, flies 70 above it, true at the end.
glabel CFTreasRobo_followCurve
/* 15D0 */ lui    $gp, 0x0
/* 15D4 */ ori    $gp, $gp, 0x0
/* 15D8 */ nop
/* 15DC */ addiu  $sp, $sp, -0x28
/* 15E0 */ sw     $ra, 0x1C($sp)
/* 15E4 */ sw     $gp, 0x18($sp)
/* 15E8 */ sw     $a0, 0x28($sp)
/* 15EC */ or     $a2, $a1, $zero
/* 15F0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 15F4 */ or     $a0, $a2, $zero
/* 15F8 */ lui    $a1, 0x3F80
/* 15FC */ sw     $zero, 0x24($sp)
/* 1600 */ jalr   $t9
/* 1604 */ sw     $a2, 0x2C($sp)
/* 1608 */ lw     $gp, 0x18($sp)
/* 160C */ lw     $v1, 0x24($sp)
/* 1610 */ lw     $a1, 0x28($sp)
/* 1614 */ bnez   $v0, .L1628
/* 1618 */ lw     $a2, 0x2C($sp)
/* 161C */ lw     $t6, 0x10($a2)
/* 1620 */ beql   $t6, $zero, .L165C
/* 1624 */ lwc1   $f4, 0x68($a2)
.L1628:
/* 1628 */ lw     $t7, GOT_gDLL_curves($gp)
/* 162C */ sw     $a2, 0x2C($sp)
/* 1630 */ or     $a0, $a2, $zero
/* 1634 */ lw     $t7, 0x0($t7)
/* 1638 */ lw     $t8, 0x0($t7)
/* 163C */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 1640 */ jalr   $t9
/* 1644 */ nop
/* 1648 */ lw     $gp, 0x18($sp)
/* 164C */ lw     $a1, 0x28($sp)
/* 1650 */ lw     $a2, 0x2C($sp)
/* 1654 */ or     $v1, $v0, $zero
/* 1658 */ lwc1   $f4, 0x68($a2)
.L165C:
/* 165C */ lui    $at, 0x428C
/* 1660 */ mtc1   $at, $f8
/* 1664 */ swc1   $f4, 0xC($a1)
/* 1668 */ lwc1   $f6, 0x6C($a2)
/* 166C */ or     $v0, $v1, $zero
/* 1670 */ add.s  $f10, $f6, $f8
/* 1674 */ swc1   $f10, 0x10($a1)
/* 1678 */ lwc1   $f16, 0x70($a2)
/* 167C */ swc1   $f16, 0x14($a1)
/* 1680 */ lw     $ra, 0x1C($sp)
/* 1684 */ jr     $ra
/* 1688 */ addiu  $sp, $sp, 0x28

# Returns 0 where control wants the object 0x147 it would carry along; so there never is one.
glabel CFTreasRobo_returnNoAttachment
/* 168C */ sw     $a0, 0x0($sp)
/* 1690 */ sw     $a1, 0x4($sp)
/* 1694 */ or     $v0, $zero, $zero
/* 1698 */ jr     $ra
/* 169C */ nop

# Clears the bolt timer (0x04) and the counter 0x38.
glabel CFTreasRobo_resetBolt
/* 16A0 */ sh     $zero, 0x4($a0)
/* 16A4 */ sh     $zero, 0x38($a0)
/* 16A8 */ jr     $ra
/* 16AC */ nop

# same code as RobotAnimPatrol_startSparks: hit: 8 to 12 trails of sparks from the point of the hit for 400 ticks
glabel CFTreasRobo_startSparks
/* 16B0 */ lui    $gp, 0x0
/* 16B4 */ ori    $gp, $gp, 0x0
/* 16B8 */ nop
/* 16BC */ addiu  $sp, $sp, -0x48
/* 16C0 */ sw     $s0, 0x1C($sp)
/* 16C4 */ mtc1   $zero, $f0
/* 16C8 */ or     $s0, $a1, $zero
/* 16CC */ sw     $ra, 0x24($sp)
/* 16D0 */ sw     $gp, 0x20($sp)
/* 16D4 */ sw     $a0, 0x48($sp)
/* 16D8 */ sw     $a2, 0x50($sp)
/* 16DC */ sw     $a3, 0x54($sp)
/* 16E0 */ lwc1   $f4, 0x50($sp)
/* 16E4 */ lwc1   $f6, 0x54($sp)
/* 16E8 */ c.eq.s $f4, $f0
/* 16EC */ nop
/* 16F0 */ bc1f   .L1718
/* 16F4 */ nop
/* 16F8 */ c.eq.s $f6, $f0
/* 16FC */ lwc1   $f8, 0x58($sp)
/* 1700 */ bc1f   .L1718
/* 1704 */ nop
/* 1708 */ c.eq.s $f8, $f0
/* 170C */ nop
/* 1710 */ bc1t   .L1730
/* 1714 */ nop
.L1718:
/* 1718 */ lw     $t9, GOT_guNormalize($gp)
/* 171C */ addiu  $a0, $sp, 0x50
/* 1720 */ addiu  $a1, $sp, 0x54
/* 1724 */ jalr   $t9
/* 1728 */ addiu  $a2, $sp, 0x58
/* 172C */ lw     $gp, 0x20($sp)
.L1730:
/* 1730 */ lw     $t9, GOT_mathRnd($gp)
/* 1734 */ addiu  $a0, $zero, 0x8
/* 1738 */ addiu  $a1, $zero, 0xC
/* 173C */ jalr   $t9
/* 1740 */ nop
/* 1744 */ lw     $gp, 0x20($sp)
/* 1748 */ sh     $v0, 0x36($s0)
/* 174C */ addiu  $t6, $s0, 0x1E
/* 1750 */ lw     $t9, GOT_text($gp)
/* 1754 */ sw     $t6, 0x10($sp)
/* 1758 */ lw     $a2, 0x58($sp)
/* 175C */ addiu  $t9, $t9, %lo(CFTreasRobo_anglesFromVector)
/* 1760 */ lwc1   $f14, 0x54($sp)
/* 1764 */ lwc1   $f12, 0x50($sp)
/* 1768 */ jalr   $t9
/* 176C */ addiu  $a3, $s0, 0x6
/* 1770 */ lh     $t7, 0x36($s0)
/* 1774 */ lw     $gp, 0x20($sp)
/* 1778 */ addiu  $v1, $zero, 0x1
/* 177C */ slti   $at, $t7, 0x2
/* 1780 */ bnez   $at, .L17B4
/* 1784 */ addiu  $t1, $zero, 0x190
/* 1788 */ addiu  $v0, $s0, 0x2
/* 178C */ lh     $t8, 0x6($s0)
.L1790:
/* 1790 */ addiu  $v1, $v1, 0x1
/* 1794 */ addiu  $v0, $v0, 0x2
/* 1798 */ sh     $t8, 0x4($v0)
/* 179C */ lh     $t9, 0x1E($s0)
/* 17A0 */ sh     $t9, 0x1C($v0)
/* 17A4 */ lh     $t0, 0x36($s0)
/* 17A8 */ slt    $at, $v1, $t0
/* 17AC */ bnel   $at, $zero, .L1790
/* 17B0 */ lh     $t8, 0x6($s0)
.L17B4:
/* 17B4 */ lwc1   $f0, 0x5C($sp)
/* 17B8 */ lh     $t2, 0x38($s0)
/* 17BC */ addiu  $t4, $zero, 0xFF
/* 17C0 */ sh     $t1, 0x4($s0)
/* 17C4 */ addiu  $t3, $t2, 0x500
/* 17C8 */ sh     $t3, 0x38($s0)
/* 17CC */ sh     $t4, 0x3A($s0)
/* 17D0 */ swc1   $f0, 0x0($s0)
/* 17D4 */ lwc1   $f10, 0x50($sp)
/* 17D8 */ lwc1   $f18, 0x54($sp)
/* 17DC */ lwc1   $f6, 0x58($sp)
/* 17E0 */ mul.s  $f16, $f10, $f0
/* 17E4 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 17E8 */ addiu  $t5, $zero, -0x1
/* 17EC */ mul.s  $f4, $f18, $f0
/* 17F0 */ lw     $t6, 0x0($t6)
/* 17F4 */ sw     $t5, 0x10($sp)
/* 17F8 */ mul.s  $f8, $f6, $f0
/* 17FC */ swc1   $f16, 0x38($sp)
/* 1800 */ sw     $zero, 0x14($sp)
/* 1804 */ lw     $a0, 0x48($sp)
/* 1808 */ swc1   $f4, 0x3C($sp)
/* 180C */ addiu  $a1, $zero, 0x35B
/* 1810 */ addiu  $a2, $sp, 0x2C
/* 1814 */ swc1   $f8, 0x40($sp)
/* 1818 */ lw     $t7, 0x0($t6)
/* 181C */ or     $a3, $zero, $zero
/* 1820 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1824 */ jalr   $t9
/* 1828 */ nop
/* 182C */ lw     $gp, 0x20($sp)
/* 1830 */ lw     $ra, 0x24($sp)
/* 1834 */ lw     $s0, 0x1C($sp)
/* 1838 */ addiu  $sp, $sp, 0x48
/* 183C */ jr     $ra
/* 1840 */ nop

# same code as RobotAnimPatrol_updateSparks: trails wander around the body; true when over
glabel CFTreasRobo_updateSparks
/* 1844 */ lui    $gp, 0x0
/* 1848 */ ori    $gp, $gp, 0x0
/* 184C */ nop
/* 1850 */ addiu  $sp, $sp, -0x98
/* 1854 */ sw     $s4, 0x44($sp)
/* 1858 */ or     $s4, $a1, $zero
/* 185C */ sw     $ra, 0x5C($sp)
/* 1860 */ sw     $fp, 0x58($sp)
/* 1864 */ sw     $gp, 0x54($sp)
/* 1868 */ sw     $s7, 0x50($sp)
/* 186C */ sw     $s6, 0x4C($sp)
/* 1870 */ sw     $s5, 0x48($sp)
/* 1874 */ sw     $s3, 0x40($sp)
/* 1878 */ sw     $s2, 0x3C($sp)
/* 187C */ sw     $s1, 0x38($sp)
/* 1880 */ sw     $s0, 0x34($sp)
/* 1884 */ sdc1   $f24, 0x28($sp)
/* 1888 */ sdc1   $f22, 0x20($sp)
/* 188C */ sdc1   $f20, 0x18($sp)
/* 1890 */ sw     $a0, 0x98($sp)
/* 1894 */ lh     $v0, 0x4($s4)
/* 1898 */ bnez   $v0, .L18A8
/* 189C */ slti   $at, $v0, 0x100
/* 18A0 */ b      .L1B14
/* 18A4 */ addiu  $v0, $zero, 0x1
.L18A8:
/* 18A8 */ bnez   $at, .L18B8
/* 18AC */ addiu  $t6, $zero, 0xFF
/* 18B0 */ b      .L18BC
/* 18B4 */ sh     $t6, 0x84($sp)
.L18B8:
/* 18B8 */ sh     $v0, 0x84($sp)
.L18BC:
/* 18BC */ lh     $v0, 0x3A($s4)
/* 18C0 */ ori    $fp, $zero, 0xFFFF
/* 18C4 */ addiu  $s6, $sp, 0x80
/* 18C8 */ blez   $v0, .L18D8
/* 18CC */ addiu  $s5, $sp, 0x8C
/* 18D0 */ b      .L18DC
/* 18D4 */ sh     $v0, 0x80($sp)
.L18D8:
/* 18D8 */ sh     $zero, 0x80($sp)
.L18DC:
/* 18DC */ lw     $v1, GOT_D_8008C950($gp)
/* 18E0 */ lh     $t7, 0x3A($s4)
/* 18E4 */ or     $t0, $zero, $zero
/* 18E8 */ lbu    $t8, 0x0($v1)
/* 18EC */ subu   $t9, $t7, $t8
/* 18F0 */ sh     $t9, 0x3A($s4)
/* 18F4 */ lbu    $a0, 0x0($v1)
/* 18F8 */ bgez   $a0, .L1908
/* 18FC */ sra    $v0, $a0, 1
/* 1900 */ addiu  $at, $a0, 0x1
/* 1904 */ sra    $v0, $at, 1
.L1908:
/* 1908 */ blez   $v0, .L1AF4
/* 190C */ lui    $at, 0x4440
/* 1910 */ mtc1   $at, $f24
/* 1914 */ lui    $at, 0x44E0
/* 1918 */ mtc1   $at, $f22
/* 191C */ lh     $v1, 0x36($s4)
/* 1920 */ lw     $s7, GOT_gDLL_partfx($gp)
.L1924:
/* 1924 */ blez   $v1, .L1AE4
/* 1928 */ or     $s1, $zero, $zero
/* 192C */ or     $s0, $s4, $zero
/* 1930 */ sw     $t0, 0x70($sp)
.L1934:
/* 1934 */ lw     $t9, GOT_text($gp)
/* 1938 */ lh     $a0, 0x6($s0)
/* 193C */ lh     $a1, 0x1E($s0)
/* 1940 */ addiu  $t9, $t9, %lo(CFTreasRobo_anglesToVector)
/* 1944 */ or     $a2, $s5, $zero
/* 1948 */ jalr   $t9
/* 194C */ lw     $a3, 0x0($s4)
/* 1950 */ lw     $t2, 0x0($s7)
/* 1954 */ addiu  $t1, $zero, -0x1
/* 1958 */ sw     $t1, 0x10($sp)
/* 195C */ sw     $zero, 0x14($sp)
/* 1960 */ lw     $t3, 0x0($t2)
/* 1964 */ lw     $gp, 0x54($sp)
/* 1968 */ lw     $a0, 0x98($sp)
/* 196C */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1970 */ bgez   $s1, .L1984
/* 1974 */ andi   $a1, $s1, 0x1
/* 1978 */ beqz   $a1, .L1984
/* 197C */ nop
/* 1980 */ addiu  $a1, $a1, -0x2
.L1984:
/* 1984 */ addiu  $a1, $a1, 0x35C
/* 1988 */ or     $a2, $s6, $zero
/* 198C */ jalr   $t9
/* 1990 */ or     $a3, $zero, $zero
/* 1994 */ lh     $t4, 0x36($s4)
/* 1998 */ lh     $t7, 0x38($s4)
/* 199C */ lw     $gp, 0x54($sp)
/* 19A0 */ div    $zero, $fp, $t4
/* 19A4 */ mflo   $t5
/* 19A8 */ lw     $t9, GOT_mathSinF($gp)
/* 19AC */ bnez   $t4, .L19B8
/* 19B0 */ nop
/* 19B4 */ break  7
.L19B8:
/* 19B8 */ addiu  $at, $zero, -0x1
/* 19BC */ bne    $t4, $at, .L19D0
/* 19C0 */ lui    $at, 0x8000
/* 19C4 */ bne    $fp, $at, .L19D0
/* 19C8 */ nop
/* 19CC */ break  6
.L19D0:
/* 19D0 */ multu  $t5, $s1
/* 19D4 */ mflo   $t6
/* 19D8 */ addu   $s2, $t6, $t7
/* 19DC */ sll    $t8, $s2, 16
/* 19E0 */ sra    $t1, $t8, 16
/* 19E4 */ sll    $a0, $t1, 16
/* 19E8 */ sra    $t2, $a0, 16
/* 19EC */ or     $s2, $t1, $zero
/* 19F0 */ jalr   $t9
/* 19F4 */ or     $a0, $t2, $zero
/* 19F8 */ lw     $gp, 0x54($sp)
/* 19FC */ mov.s  $f20, $f0
/* 1A00 */ or     $a0, $zero, $zero
/* 1A04 */ lw     $t9, GOT_mathRnd($gp)
/* 1A08 */ addiu  $a1, $zero, 0x600
/* 1A0C */ jalr   $t9
/* 1A10 */ nop
/* 1A14 */ mtc1   $v0, $f4
/* 1A18 */ mul.s  $f8, $f20, $f22
/* 1A1C */ lw     $gp, 0x54($sp)
/* 1A20 */ sll    $a0, $s2, 16
/* 1A24 */ sra    $t5, $a0, 16
/* 1A28 */ or     $a0, $t5, $zero
/* 1A2C */ cvt.s.w $f6, $f4
/* 1A30 */ add.s  $f10, $f6, $f8
/* 1A34 */ sub.s  $f16, $f10, $f24
/* 1A38 */ trunc.w.s $f18, $f16
/* 1A3C */ mfc1   $s3, $f18
/* 1A40 */ nop
/* 1A44 */ sll    $t9, $s3, 16
/* 1A48 */ sra    $s3, $t9, 16
/* 1A4C */ lw     $t9, GOT_mathCosF($gp)
/* 1A50 */ jalr   $t9
/* 1A54 */ nop
/* 1A58 */ lw     $gp, 0x54($sp)
/* 1A5C */ mov.s  $f20, $f0
/* 1A60 */ or     $a0, $zero, $zero
/* 1A64 */ lw     $t9, GOT_mathRnd($gp)
/* 1A68 */ addiu  $a1, $zero, 0x600
/* 1A6C */ jalr   $t9
/* 1A70 */ nop
/* 1A74 */ mtc1   $v0, $f4
/* 1A78 */ mul.s  $f8, $f20, $f22
/* 1A7C */ lh     $t6, 0x6($s0)
/* 1A80 */ lh     $t9, 0x1E($s0)
/* 1A84 */ lw     $gp, 0x54($sp)
/* 1A88 */ addu   $t7, $t6, $s3
/* 1A8C */ sh     $t7, 0x6($s0)
/* 1A90 */ cvt.s.w $f6, $f4
/* 1A94 */ addiu  $s1, $s1, 0x1
/* 1A98 */ addiu  $s0, $s0, 0x2
/* 1A9C */ add.s  $f10, $f6, $f8
/* 1AA0 */ sub.s  $f16, $f10, $f24
/* 1AA4 */ trunc.w.s $f18, $f16
/* 1AA8 */ mfc1   $t3, $f18
/* 1AAC */ nop
/* 1AB0 */ addu   $t4, $t9, $t3
/* 1AB4 */ sh     $t4, 0x1C($s0)
/* 1AB8 */ lh     $v1, 0x36($s4)
/* 1ABC */ slt    $at, $s1, $v1
/* 1AC0 */ bnez   $at, .L1934
/* 1AC4 */ nop
/* 1AC8 */ lw     $a0, GOT_D_8008C950($gp)
/* 1ACC */ lw     $t0, 0x70($sp)
/* 1AD0 */ lbu    $a0, 0x0($a0)
/* 1AD4 */ bgez   $a0, .L1AE4
/* 1AD8 */ sra    $v0, $a0, 1
/* 1ADC */ addiu  $at, $a0, 0x1
/* 1AE0 */ sra    $v0, $at, 1
.L1AE4:
/* 1AE4 */ addiu  $t0, $t0, 0x1
/* 1AE8 */ slt    $at, $t0, $v0
/* 1AEC */ bnez   $at, .L1924
/* 1AF0 */ nop
.L1AF4:
/* 1AF4 */ lh     $t5, 0x4($s4)
/* 1AF8 */ or     $v0, $zero, $zero
/* 1AFC */ subu   $t6, $t5, $a0
/* 1B00 */ sh     $t6, 0x4($s4)
/* 1B04 */ lh     $t7, 0x4($s4)
/* 1B08 */ bgez   $t7, .L1B14
/* 1B0C */ nop
/* 1B10 */ sh     $zero, 0x4($s4)
.L1B14:
/* 1B14 */ lw     $ra, 0x5C($sp)
/* 1B18 */ ldc1   $f20, 0x18($sp)
/* 1B1C */ ldc1   $f22, 0x20($sp)
/* 1B20 */ ldc1   $f24, 0x28($sp)
/* 1B24 */ lw     $s0, 0x34($sp)
/* 1B28 */ lw     $s1, 0x38($sp)
/* 1B2C */ lw     $s2, 0x3C($sp)
/* 1B30 */ lw     $s3, 0x40($sp)
/* 1B34 */ lw     $s4, 0x44($sp)
/* 1B38 */ lw     $s5, 0x48($sp)
/* 1B3C */ lw     $s6, 0x4C($sp)
/* 1B40 */ lw     $s7, 0x50($sp)
/* 1B44 */ lw     $fp, 0x58($sp)
/* 1B48 */ jr     $ra
/* 1B4C */ addiu  $sp, $sp, 0x98

# same code as RobotAnimPatrol_anglesFromVector: direction as two angles
glabel CFTreasRobo_anglesFromVector
/* 1B50 */ lui    $gp, 0x0
/* 1B54 */ ori    $gp, $gp, 0x0
/* 1B58 */ nop
/* 1B5C */ addiu  $sp, $sp, -0x28
/* 1B60 */ sw     $ra, 0x1C($sp)
/* 1B64 */ sw     $gp, 0x18($sp)
/* 1B68 */ swc1   $f12, 0x28($sp)
/* 1B6C */ swc1   $f14, 0x2C($sp)
/* 1B70 */ sw     $a2, 0x30($sp)
/* 1B74 */ sw     $a3, 0x34($sp)
/* 1B78 */ lwc1   $f4, 0x28($sp)
/* 1B7C */ lwc1   $f8, 0x30($sp)
/* 1B80 */ lw     $t9, GOT_sqrtf($gp)
/* 1B84 */ mul.s  $f6, $f4, $f4
/* 1B88 */ nop
/* 1B8C */ mul.s  $f10, $f8, $f8
/* 1B90 */ jalr   $t9
/* 1B94 */ add.s  $f12, $f6, $f10
/* 1B98 */ lw     $gp, 0x18($sp)
/* 1B9C */ swc1   $f0, 0x24($sp)
/* 1BA0 */ lwc1   $f12, 0x30($sp)
/* 1BA4 */ lw     $t9, GOT_arctan2f($gp)
/* 1BA8 */ lwc1   $f14, 0x28($sp)
/* 1BAC */ jalr   $t9
/* 1BB0 */ nop
/* 1BB4 */ lw     $t6, 0x34($sp)
/* 1BB8 */ lw     $gp, 0x18($sp)
/* 1BBC */ sh     $v0, 0x0($t6)
/* 1BC0 */ lw     $t9, GOT_arctan2f($gp)
/* 1BC4 */ lwc1   $f14, 0x2C($sp)
/* 1BC8 */ lwc1   $f12, 0x24($sp)
/* 1BCC */ jalr   $t9
/* 1BD0 */ nop
/* 1BD4 */ lw     $t7, 0x38($sp)
/* 1BD8 */ lw     $gp, 0x18($sp)
/* 1BDC */ sh     $v0, 0x0($t7)
/* 1BE0 */ lw     $ra, 0x1C($sp)
/* 1BE4 */ jr     $ra
/* 1BE8 */ addiu  $sp, $sp, 0x28

# Yaw, pitch and length to a vector, 3 units higher.
glabel CFTreasRobo_anglesToVector
/* 1BEC */ lui    $gp, 0x0
/* 1BF0 */ ori    $gp, $gp, 0x0
/* 1BF4 */ nop
/* 1BF8 */ addiu  $sp, $sp, -0x28
/* 1BFC */ sw     $ra, 0x1C($sp)
/* 1C00 */ sw     $gp, 0x18($sp)
/* 1C04 */ sw     $a0, 0x28($sp)
/* 1C08 */ sw     $a1, 0x2C($sp)
/* 1C0C */ sw     $a2, 0x30($sp)
/* 1C10 */ sw     $a3, 0x34($sp)
/* 1C14 */ lw     $t9, GOT_mathSinF($gp)
/* 1C18 */ lh     $a0, 0x2E($sp)
/* 1C1C */ jalr   $t9
/* 1C20 */ nop
/* 1C24 */ lw     $gp, 0x18($sp)
/* 1C28 */ swc1   $f0, 0x24($sp)
/* 1C2C */ lh     $a0, 0x2A($sp)
/* 1C30 */ lw     $t9, GOT_mathCosF($gp)
/* 1C34 */ jalr   $t9
/* 1C38 */ nop
/* 1C3C */ lwc1   $f4, 0x24($sp)
/* 1C40 */ lwc1   $f8, 0x34($sp)
/* 1C44 */ lw     $t6, 0x30($sp)
/* 1C48 */ mul.s  $f6, $f0, $f4
/* 1C4C */ lw     $gp, 0x18($sp)
/* 1C50 */ mul.s  $f10, $f6, $f8
/* 1C54 */ swc1   $f10, 0x0($t6)
/* 1C58 */ lw     $t9, GOT_mathCosF($gp)
/* 1C5C */ lh     $a0, 0x2E($sp)
/* 1C60 */ jalr   $t9
/* 1C64 */ nop
/* 1C68 */ lwc1   $f16, 0x34($sp)
/* 1C6C */ lui    $at, 0x4040
/* 1C70 */ mtc1   $at, $f4
/* 1C74 */ mul.s  $f18, $f0, $f16
/* 1C78 */ lw     $t7, 0x30($sp)
/* 1C7C */ lw     $gp, 0x18($sp)
/* 1C80 */ add.s  $f6, $f18, $f4
/* 1C84 */ swc1   $f6, 0x4($t7)
/* 1C88 */ lw     $t9, GOT_mathSinF($gp)
/* 1C8C */ lh     $a0, 0x2E($sp)
/* 1C90 */ jalr   $t9
/* 1C94 */ nop
/* 1C98 */ lw     $gp, 0x18($sp)
/* 1C9C */ swc1   $f0, 0x24($sp)
/* 1CA0 */ lh     $a0, 0x2A($sp)
/* 1CA4 */ lw     $t9, GOT_mathSinF($gp)
/* 1CA8 */ jalr   $t9
/* 1CAC */ nop
/* 1CB0 */ lwc1   $f8, 0x24($sp)
/* 1CB4 */ lwc1   $f16, 0x34($sp)
/* 1CB8 */ lw     $t8, 0x30($sp)
/* 1CBC */ mul.s  $f10, $f0, $f8
/* 1CC0 */ lw     $gp, 0x18($sp)
/* 1CC4 */ mul.s  $f18, $f10, $f16
/* 1CC8 */ swc1   $f18, 0x8($t8)
/* 1CCC */ lw     $ra, 0x1C($sp)
/* 1CD0 */ jr     $ra
/* 1CD4 */ addiu  $sp, $sp, 0x28
/* 1CD8 */ nop
/* 1CDC */ nop

dll_rodata
ro_0:
    .asciz " ROBOT  ROBOT  CREATED \n\n\n"
    .balign 4
    .asciz " First Robot Activated "
    .balign 4
    .asciz " Asking to Stand Aside %i "
    .balign 4
    .asciz " Get Treasure"
    .balign 4
    .asciz " Hello "
    .balign 4
    .asciz " On next Nodes "
    .balign 4
    .asciz " Tunnel is collapsing "
    .balign 4
    .asciz " Picked Up Treasure "
    .balign 4
    .asciz " Sorry You Have Failed "
    .balign 4
    .word 0x20545000
    .asciz "ROBOT KILLED "
    .balign 4
    .word 0x20475400
    .asciz " Error Could not find node "
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
    .asciz " Error Could not find node "
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
jtbl_140:
    .gpword .L414
    .gpword .L464
    .gpword .L4D8
    .gpword .L520
    .gpword .L930
    .gpword .L930
    .gpword .L930
    .gpword .L930
    .gpword .L564
    .gpword .L700
    .gpword .L744
    .gpword .L674
    .gpword .L828
    .gpword .L8B4
    .gpword .L930
    .gpword .L928
ro_180:
    .word 0x3D4CCCCD  # 0.05f
ro_184:
    .word 0x3E4CCCCD  # 0.2f
ro_188:
    .word 0x3D4CCCCD  # 0.05f
ro_18C:
    .word 0x3E4CCCCD  # 0.2f
ro_190:
    .word 0x45AAA800  # 5461f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000001
    .word 0x00000003
    .word 0x00000007
    .word 0x0000000F
data_10:
    .word 0x00000020
    .word 0x00000007
    .word 0x00000000
    .word 0x00000000
