# DLL 401 (id 0x80C0): CFRemovalSharpy (objects: CFRemovalSharpy)
# text 0x1670, rodata 0xE0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFRemovalSharpy_ctor
dll_dtor   CFRemovalSharpy_dtor
dll_export CFRemovalSharpy_setup  # 0
dll_export CFRemovalSharpy_control  # 1
dll_export CFRemovalSharpy_update  # 2
dll_export CFRemovalSharpy_print  # 3
dll_export CFRemovalSharpy_free  # 4
dll_export CFRemovalSharpy_getModelFlags  # 5
dll_export CFRemovalSharpy_getStateSize  # 6
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import bitTableGet, 0x14
got_import objGetPlayer, 0x18
got_import gDLL_animseq, 0x1C
got_import vec3fDistance, 0x20
got_import bitTableSet, 0x24
got_import objHitsOff, 0x28
got_import D_8008C958, 0x2C
got_import objListRemove, 0x30
got_import D_8008C950, 0x34
got_import objAdvanceAnim, 0x38
got_import objGetHit, 0x3C
got_import gDLL_amsfx, 0x40
got_import objSetAnim, 0x44
got_import objSendMessage, 0x48
got_import objDrawModel, 0x4C
got_import D_80092A74, 0x50
got_import D_80092A70, 0x54
got_import gDLL_partpoints, 0x58
got_import objFindNearestInGroup, 0x5C
got_import objCalcAnimSpeed, 0x60
got_import arctan2f, 0x64
got_import vec3fDistanceXZ, 0x68
got_import sinCosF_A, 0x6C
got_import sinCosF_B, 0x70
got_import sqrtf, 0x74
got_import gDLL_curves, 0x78
got_import curveMoveAdvance, 0x7C
got_import guNormalize, 0x80
dll_gp_relocs
    .word CFRemovalSharpy_setup
    .word CFRemovalSharpy_control
    .word CFRemovalSharpy_update
    .word CFRemovalSharpy_print
    .word CFRemovalSharpy_checkPlayerNear
    .word CFRemovalSharpy_walkToBarrel
    .word CFRemovalSharpy_throwBarrel
    .word CFRemovalSharpy_startCurve
    .word CFRemovalSharpy_advanceCurve
    .word CFRemovalSharpy_walkToObject
    .word CFRemovalSharpy_walkToPoint
    .word CFRemovalSharpy_findCurvePoint
    .word CFRemovalSharpy_patrol
dll_data_relocs
dll_got_end

dll_text

glabel CFRemovalSharpy_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFRemovalSharpy_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFRemovalSharpy_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0044 */ lw     $v1, 0xB8($a2)
/* 0048 */ sw     $a3, 0x2C($sp)
/* 004C */ sw     $a2, 0x28($sp)
/* 0050 */ or     $a0, $a2, $zero
/* 0054 */ addiu  $a1, $zero, 0x4
/* 0058 */ jalr   $t9
/* 005C */ sw     $v1, 0x24($sp)
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $a2, 0x28($sp)
/* 0068 */ lw     $a3, 0x2C($sp)
/* 006C */ lw     $t6, GOT_text($gp)
/* 0070 */ lw     $v1, 0x24($sp)
/* 0074 */ addiu  $at, $zero, -0x1
/* 0078 */ addiu  $t6, $t6, %lo(CFRemovalSharpy_checkPlayerNear)
/* 007C */ sw     $t6, 0xBC($a2)
/* 0080 */ lh     $a0, 0x1E($a3)
/* 0084 */ beql   $a0, $at, .LC4
/* 0088 */ sb     $zero, 0x13A($v1)
/* 008C */ lw     $t9, GOT_bitTableGet($gp)
/* 0090 */ sw     $v1, 0x24($sp)
/* 0094 */ sw     $a2, 0x28($sp)
/* 0098 */ jalr   $t9
/* 009C */ sw     $a3, 0x2C($sp)
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ lw     $v1, 0x24($sp)
/* 00A8 */ lw     $a2, 0x28($sp)
/* 00AC */ beqz   $v0, .LC0
/* 00B0 */ lw     $a3, 0x2C($sp)
/* 00B4 */ addiu  $t7, $zero, 0x4
/* 00B8 */ b      .LC4
/* 00BC */ sb     $t7, 0x13A($v1)
.LC0:
/* 00C0 */ sb     $zero, 0x13A($v1)
.LC4:
/* 00C4 */ lb     $t8, 0x18($a3)
/* 00C8 */ lui    $at, 0x4248
/* 00CC */ sll    $t9, $t8, 8
/* 00D0 */ sh     $t9, 0x0($a2)
/* 00D4 */ lb     $t0, 0x19($a3)
/* 00D8 */ sb     $zero, 0x13B($v1)
/* 00DC */ sb     $t0, 0x13C($v1)
/* 00E0 */ lh     $v0, 0x1C($a3)
/* 00E4 */ beql   $v0, $zero, .L104
/* 00E8 */ mtc1   $at, $f8
/* 00EC */ mtc1   $v0, $f4
/* 00F0 */ nop
/* 00F4 */ cvt.s.w $f6, $f4
/* 00F8 */ b      .L10C
/* 00FC */ swc1   $f6, 0x8($v1)
/* 0100 */ mtc1   $at, $f8
.L104:
/* 0104 */ nop
/* 0108 */ swc1   $f8, 0x8($v1)
.L10C:
/* 010C */ lw     $at, GOT_ro($gp)
/* 0110 */ lwc1   $f10, 0x8($v1)
/* 0114 */ lwc1   $f16, %lo(ro_90)($at)
/* 0118 */ mul.s  $f18, $f10, $f16
/* 011C */ swc1   $f18, 0x2C($v1)
/* 0120 */ lw     $ra, 0x1C($sp)
/* 0124 */ jr     $ra
/* 0128 */ addiu  $sp, $sp, 0x28

# export 1
glabel CFRemovalSharpy_control
/* 012C */ lui    $gp, 0x0
/* 0130 */ ori    $gp, $gp, 0x0
/* 0134 */ nop
/* 0138 */ addiu  $sp, $sp, -0x48
/* 013C */ sw     $s1, 0x24($sp)
/* 0140 */ or     $s1, $a0, $zero
/* 0144 */ sw     $ra, 0x2C($sp)
/* 0148 */ sw     $gp, 0x28($sp)
/* 014C */ sw     $s0, 0x20($sp)
/* 0150 */ lw     $t6, 0x4C($s1)
/* 0154 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0158 */ sw     $t6, 0x44($sp)
/* 015C */ jalr   $t9
/* 0160 */ lw     $s0, 0xB8($s1)
/* 0164 */ lbu    $t7, 0x13A($s0)
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ or     $v1, $v0, $zero
/* 0170 */ sltiu  $at, $t7, 0x6
/* 0174 */ beqz   $at, .L450
/* 0178 */ nop
/* 017C */ lw     $at, GOT_ro($gp)
/* 0180 */ sll    $t7, $t7, 2
/* 0184 */ addu   $at, $at, $t7
/* 0188 */ lw     $t7, %lo(jtbl_94)($at)
/* 018C */ addu   $t7, $t7, $gp
/* 0190 */ jr     $t7
/* 0194 */ nop
.L198:
/* 0198 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 019C */ or     $a0, $zero, $zero
/* 01A0 */ or     $a1, $s1, $zero
/* 01A4 */ lw     $t8, 0x0($t8)
/* 01A8 */ addiu  $a2, $zero, -0x1
/* 01AC */ lw     $t9, 0x0($t8)
/* 01B0 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ addiu  $t0, $zero, 0x1
/* 01C4 */ b      .L450
/* 01C8 */ sb     $t0, 0x13A($s0)
.L1CC:
/* 01CC */ lw     $t9, GOT_vec3fDistance($gp)
/* 01D0 */ addiu  $a0, $s1, 0x18
/* 01D4 */ addiu  $a1, $v1, 0x18
/* 01D8 */ sw     $a1, 0x30($sp)
/* 01DC */ jalr   $t9
/* 01E0 */ sw     $a0, 0x34($sp)
/* 01E4 */ lw     $t1, 0x44($sp)
/* 01E8 */ lui    $at, 0x4348
/* 01EC */ mtc1   $at, $f8
/* 01F0 */ lh     $t2, 0x1A($t1)
/* 01F4 */ lw     $gp, 0x28($sp)
/* 01F8 */ mtc1   $t2, $f4
/* 01FC */ nop
/* 0200 */ cvt.s.w $f6, $f4
/* 0204 */ add.s  $f10, $f6, $f8
/* 0208 */ c.lt.s $f10, $f0
/* 020C */ nop
/* 0210 */ bc1t   .L230
/* 0214 */ nop
/* 0218 */ lw     $t9, GOT_bitTableGet($gp)
/* 021C */ lh     $a0, 0x20($t1)
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ beqz   $v0, .L238
/* 022C */ lw     $gp, 0x28($sp)
.L230:
/* 0230 */ b      .L450
/* 0234 */ sb     $zero, 0x13A($s0)
.L238:
/* 0238 */ lw     $t9, GOT_vec3fDistance($gp)
/* 023C */ lw     $a0, 0x34($sp)
/* 0240 */ lw     $a1, 0x30($sp)
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lui    $at, 0x41F0
/* 0250 */ mtc1   $at, $f16
/* 0254 */ lw     $gp, 0x28($sp)
/* 0258 */ addiu  $t3, $zero, 0x3
/* 025C */ c.lt.s $f0, $f16
/* 0260 */ nop
/* 0264 */ bc1f   .L274
/* 0268 */ nop
/* 026C */ b      .L450
/* 0270 */ sb     $t3, 0x13A($s0)
.L274:
/* 0274 */ lw     $at, GOT_ro($gp)
/* 0278 */ lwc1   $f18, 0x8($s0)
/* 027C */ lw     $t9, GOT_text($gp)
/* 0280 */ lwc1   $f4, %lo(ro_AC)($at)
/* 0284 */ or     $a0, $s1, $zero
/* 0288 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_walkToBarrel)
/* 028C */ mul.s  $f6, $f18, $f4
/* 0290 */ lui    $a1, 0x43C8
/* 0294 */ mfc1   $a2, $f6
/* 0298 */ jalr   $t9
/* 029C */ nop
/* 02A0 */ beqz   $v0, .L450
/* 02A4 */ lw     $gp, 0x28($sp)
/* 02A8 */ addiu  $t4, $zero, 0x2
/* 02AC */ sb     $t4, 0x13A($s0)
/* 02B0 */ lh     $t5, 0x0($s1)
/* 02B4 */ b      .L450
/* 02B8 */ sh     $t5, 0x138($s0)
.L2BC:
/* 02BC */ lw     $t9, GOT_text($gp)
/* 02C0 */ or     $a0, $s1, $zero
/* 02C4 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_throwBarrel)
/* 02C8 */ jalr   $t9
/* 02CC */ nop
/* 02D0 */ beqz   $v0, .L450
/* 02D4 */ lw     $gp, 0x28($sp)
/* 02D8 */ addiu  $t6, $zero, 0x1
/* 02DC */ b      .L450
/* 02E0 */ sb     $t6, 0x13A($s0)
.L2E4:
/* 02E4 */ lw     $at, GOT_ro($gp)
/* 02E8 */ lwc1   $f8, 0x8($s0)
/* 02EC */ lw     $t9, GOT_text($gp)
/* 02F0 */ lwc1   $f10, %lo(ro_B0)($at)
/* 02F4 */ lbu    $a3, 0x13C($s0)
/* 02F8 */ addiu  $t7, $s0, 0x18
/* 02FC */ mul.s  $f16, $f8, $f10
/* 0300 */ addiu  $t8, $s0, 0x2C
/* 0304 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_patrol)
/* 0308 */ sw     $t8, 0x14($sp)
/* 030C */ sw     $t7, 0x10($sp)
/* 0310 */ or     $a0, $s1, $zero
/* 0314 */ addiu  $a1, $s0, 0x30
/* 0318 */ mfc1   $a2, $f16
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ beqz   $v0, .L35C
/* 0328 */ lw     $gp, 0x28($sp)
/* 032C */ addiu  $t9, $zero, 0x4
/* 0330 */ sb     $t9, 0x13A($s0)
/* 0334 */ lw     $t0, 0x44($sp)
/* 0338 */ addiu  $at, $zero, -0x1
/* 033C */ lh     $a0, 0x1E($t0)
/* 0340 */ beql   $a0, $at, .L360
/* 0344 */ lw     $v0, 0xCC($s0)
/* 0348 */ lw     $t9, GOT_bitTableSet($gp)
/* 034C */ addiu  $a1, $zero, 0x1
/* 0350 */ jalr   $t9
/* 0354 */ nop
/* 0358 */ lw     $gp, 0x28($sp)
.L35C:
/* 035C */ lw     $v0, 0xCC($s0)
.L360:
/* 0360 */ beqz   $v0, .L450
/* 0364 */ nop
/* 0368 */ lbu    $t2, 0x31($v0)
/* 036C */ beqz   $t2, .L450
/* 0370 */ nop
/* 0374 */ lw     $t9, GOT_bitTableSet($gp)
/* 0378 */ lw     $t1, 0x44($sp)
/* 037C */ addiu  $a1, $zero, 0x1
/* 0380 */ jalr   $t9
/* 0384 */ lh     $a0, 0x1E($t1)
/* 0388 */ b      .L450
/* 038C */ lw     $gp, 0x28($sp)
.L390:
/* 0390 */ lw     $t9, GOT_objHitsOff($gp)
/* 0394 */ or     $a0, $s1, $zero
/* 0398 */ jalr   $t9
/* 039C */ nop
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ lwc1   $f8, 0x4($s0)
/* 03A8 */ lbu    $t3, 0x13B($s0)
/* 03AC */ lw     $at, GOT_D_8008C958($gp)
/* 03B0 */ addiu  $t4, $zero, 0x4
/* 03B4 */ lwc1   $f18, 0x0($at)
/* 03B8 */ lw     $at, GOT_ro($gp)
/* 03BC */ lwc1   $f4, %lo(ro_B4)($at)
/* 03C0 */ lw     $at, GOT_ro($gp)
/* 03C4 */ mul.s  $f6, $f18, $f4
/* 03C8 */ add.s  $f10, $f8, $f6
/* 03CC */ swc1   $f10, 0x4($s0)
/* 03D0 */ lwc1   $f16, %lo(ro_B8)($at)
/* 03D4 */ beqz   $t3, .L450
/* 03D8 */ swc1   $f16, 0x2C($s0)
/* 03DC */ sb     $t4, 0x13A($s0)
/* 03E0 */ lw     $t5, 0x44($sp)
/* 03E4 */ addiu  $at, $zero, -0x1
/* 03E8 */ lh     $a0, 0x1E($t5)
/* 03EC */ beq    $a0, $at, .L450
/* 03F0 */ nop
/* 03F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 03F8 */ addiu  $a1, $zero, 0x1
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ b      .L450
/* 0408 */ lw     $gp, 0x28($sp)
.L40C:
/* 040C */ mtc1   $zero, $f18
/* 0410 */ or     $a0, $s1, $zero
/* 0414 */ swc1   $f18, 0x4($s0)
/* 0418 */ lw     $t9, GOT_objListRemove($gp)
/* 041C */ jalr   $t9
/* 0420 */ nop
/* 0424 */ lw     $v0, 0x54($s1)
/* 0428 */ lw     $gp, 0x28($sp)
/* 042C */ lh     $t6, 0x58($v0)
/* 0430 */ andi   $t7, $t6, 0xFFFE
/* 0434 */ sh     $t7, 0x58($v0)
/* 0438 */ lbu    $t8, 0xAF($s1)
/* 043C */ lh     $t0, 0x6($s1)
/* 0440 */ ori    $t9, $t8, 0x8
/* 0444 */ ori    $t2, $t0, 0x4000
/* 0448 */ sb     $t9, 0xAF($s1)
/* 044C */ sh     $t2, 0x6($s1)
.L450:
/* 0450 */ lw     $t1, GOT_D_8008C950($gp)
/* 0454 */ or     $a0, $s1, $zero
/* 0458 */ lw     $a1, 0x2C($s0)
/* 045C */ lbu    $t1, 0x0($t1)
/* 0460 */ lui    $at, 0x4F80
/* 0464 */ mtc1   $t1, $f4
/* 0468 */ bgez   $t1, .L47C
/* 046C */ cvt.s.w $f4, $f4
/* 0470 */ mtc1   $at, $f8
/* 0474 */ nop
/* 0478 */ add.s  $f4, $f4, $f8
.L47C:
/* 047C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0480 */ mfc1   $a2, $f4
/* 0484 */ or     $a3, $zero, $zero
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $gp, 0x28($sp)
/* 0494 */ sb     $v0, 0x13B($s0)
/* 0498 */ lw     $ra, 0x2C($sp)
/* 049C */ lw     $s0, 0x20($sp)
/* 04A0 */ lw     $s1, 0x24($sp)
/* 04A4 */ jr     $ra
/* 04A8 */ addiu  $sp, $sp, 0x48

# export 2
glabel CFRemovalSharpy_update
/* 04AC */ lui    $gp, 0x0
/* 04B0 */ ori    $gp, $gp, 0x0
/* 04B4 */ nop
/* 04B8 */ addiu  $sp, $sp, -0x48
/* 04BC */ sw     $ra, 0x2C($sp)
/* 04C0 */ sw     $gp, 0x28($sp)
/* 04C4 */ sw     $s0, 0x24($sp)
/* 04C8 */ lw     $t9, GOT_objGetHit($gp)
/* 04CC */ lw     $s0, 0xB8($a0)
/* 04D0 */ sw     $a0, 0x48($sp)
/* 04D4 */ addiu  $a1, $sp, 0x40
/* 04D8 */ or     $a2, $zero, $zero
/* 04DC */ jalr   $t9
/* 04E0 */ or     $a3, $zero, $zero
/* 04E4 */ lw     $gp, 0x28($sp)
/* 04E8 */ beqz   $v0, .L4FC
/* 04EC */ lw     $a0, 0x48($sp)
/* 04F0 */ lbu    $t6, 0x13D($s0)
/* 04F4 */ andi   $t7, $t6, 0xFF7F
/* 04F8 */ sb     $t7, 0x13D($s0)
.L4FC:
/* 04FC */ beqz   $v0, .L5A8
/* 0500 */ addiu  $at, $zero, 0x12
/* 0504 */ beql   $v0, $at, .L5AC
/* 0508 */ lw     $ra, 0x2C($sp)
/* 050C */ lbu    $t8, 0xAF($a0)
/* 0510 */ addiu  $t0, $zero, 0x5
/* 0514 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0518 */ andi   $t9, $t8, 0x8
/* 051C */ sb     $t9, 0xAF($a0)
/* 0520 */ sb     $t0, 0x13A($s0)
/* 0524 */ lw     $t1, 0x0($t1)
/* 0528 */ sw     $a0, 0x48($sp)
/* 052C */ sw     $zero, 0x18($sp)
/* 0530 */ sw     $zero, 0x14($sp)
/* 0534 */ sw     $zero, 0x10($sp)
/* 0538 */ lw     $t2, 0x0($t1)
/* 053C */ addiu  $a1, $zero, 0x23A
/* 0540 */ addiu  $a2, $zero, 0x7F
/* 0544 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0548 */ or     $a3, $zero, $zero
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x28($sp)
/* 0558 */ lw     $a0, 0x48($sp)
/* 055C */ addiu  $a1, $zero, 0x101
/* 0560 */ lw     $t9, GOT_objSetAnim($gp)
/* 0564 */ addiu  $a2, $zero, 0x0
/* 0568 */ or     $a3, $zero, $zero
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $a0, 0x0($s0)
/* 0578 */ lw     $gp, 0x28($sp)
/* 057C */ beql   $a0, $zero, .L5AC
/* 0580 */ lw     $ra, 0x2C($sp)
/* 0584 */ lwc1   $f4, 0x8($s0)
/* 0588 */ lw     $t9, GOT_objSendMessage($gp)
/* 058C */ addiu  $a1, $zero, 0x11
/* 0590 */ trunc.w.s $f6, $f4
/* 0594 */ or     $a2, $a0, $zero
/* 0598 */ mfc1   $a3, $f6
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $gp, 0x28($sp)
.L5A8:
/* 05A8 */ lw     $ra, 0x2C($sp)
.L5AC:
/* 05AC */ lw     $s0, 0x24($sp)
/* 05B0 */ addiu  $sp, $sp, 0x48
/* 05B4 */ jr     $ra
/* 05B8 */ nop

# export 3
glabel CFRemovalSharpy_print
/* 05BC */ lui    $gp, 0x0
/* 05C0 */ ori    $gp, $gp, 0x0
/* 05C4 */ nop
/* 05C8 */ addiu  $sp, $sp, -0x48
/* 05CC */ sw     $s0, 0x1C($sp)
/* 05D0 */ or     $s0, $a0, $zero
/* 05D4 */ sw     $ra, 0x24($sp)
/* 05D8 */ sw     $gp, 0x20($sp)
/* 05DC */ lb     $t6, 0x5F($sp)
/* 05E0 */ lw     $t0, 0xB8($s0)
/* 05E4 */ beql   $t6, $zero, .L7D8
/* 05E8 */ lw     $ra, 0x24($sp)
/* 05EC */ lbu    $t7, 0x13A($t0)
/* 05F0 */ addiu  $at, $zero, 0x4
/* 05F4 */ or     $a0, $s0, $zero
/* 05F8 */ beq    $t7, $at, .L7D4
/* 05FC */ lw     $t8, 0x58($sp)
/* 0600 */ lw     $t9, GOT_objDrawModel($gp)
/* 0604 */ lui    $at, 0x3F80
/* 0608 */ mtc1   $at, $f4
/* 060C */ sw     $t8, 0x10($sp)
/* 0610 */ sw     $t0, 0x44($sp)
/* 0614 */ jalr   $t9
/* 0618 */ swc1   $f4, 0x14($sp)
/* 061C */ lw     $t1, 0x50($s0)
/* 0620 */ lw     $gp, 0x20($sp)
/* 0624 */ lw     $t0, 0x44($sp)
/* 0628 */ lbu    $t9, 0x70($t1)
/* 062C */ beql   $t9, $zero, .L704
/* 0630 */ lwc1   $f0, 0x4($t0)
/* 0634 */ lb     $a1, 0xAD($s0)
/* 0638 */ lw     $t3, 0x7C($s0)
/* 063C */ lw     $t6, 0x2C($t1)
/* 0640 */ sll    $t4, $a1, 2
/* 0644 */ addu   $t5, $t3, $t4
/* 0648 */ lw     $a0, 0x0($t5)
/* 064C */ addu   $a2, $t6, $a1
/* 0650 */ lb     $t4, 0x12($a2)
/* 0654 */ lhu    $t7, 0x34($a0)
/* 0658 */ lb     $t6, 0x2A($a2)
/* 065C */ sll    $t5, $t4, 6
/* 0660 */ andi   $t8, $t7, 0x1
/* 0664 */ sll    $t9, $t8, 2
/* 0668 */ addu   $t3, $a0, $t9
/* 066C */ lw     $a3, 0xC($t3)
/* 0670 */ lw     $at, GOT_D_80092A70($gp)
/* 0674 */ sll    $t7, $t6, 6
/* 0678 */ addu   $v0, $a3, $t5
/* 067C */ lwc1   $f6, 0x30($v0)
/* 0680 */ lwc1   $f12, 0x34($v0)
/* 0684 */ lwc1   $f8, 0x38($v0)
/* 0688 */ addu   $v0, $a3, $t7
/* 068C */ lwc1   $f16, 0x30($v0)
/* 0690 */ lwc1   $f0, 0x0($at)
/* 0694 */ lw     $t2, GOT_D_80092A74($gp)
/* 0698 */ lui    $at, 0x3F00
/* 069C */ add.s  $f18, $f16, $f0
/* 06A0 */ lwc1   $f10, 0x0($t2)
/* 06A4 */ add.s  $f2, $f6, $f0
/* 06A8 */ swc1   $f18, 0xC($t0)
/* 06AC */ lwc1   $f4, 0x34($v0)
/* 06B0 */ add.s  $f14, $f8, $f10
/* 06B4 */ lwc1   $f16, 0xC($t0)
/* 06B8 */ swc1   $f4, 0x10($t0)
/* 06BC */ lwc1   $f6, 0x38($v0)
/* 06C0 */ lwc1   $f8, 0x0($t2)
/* 06C4 */ add.s  $f18, $f16, $f2
/* 06C8 */ mtc1   $at, $f0
/* 06CC */ add.s  $f10, $f6, $f8
/* 06D0 */ lwc1   $f6, 0x10($t0)
/* 06D4 */ mul.s  $f4, $f18, $f0
/* 06D8 */ swc1   $f10, 0x14($t0)
/* 06DC */ lwc1   $f16, 0x14($t0)
/* 06E0 */ add.s  $f8, $f6, $f12
/* 06E4 */ swc1   $f4, 0xC($t0)
/* 06E8 */ add.s  $f18, $f16, $f14
/* 06EC */ mul.s  $f10, $f8, $f0
/* 06F0 */ nop
/* 06F4 */ mul.s  $f4, $f18, $f0
/* 06F8 */ swc1   $f10, 0x10($t0)
/* 06FC */ swc1   $f4, 0x14($t0)
/* 0700 */ lwc1   $f0, 0x4($t0)
.L704:
/* 0704 */ mtc1   $zero, $f6
/* 0708 */ nop
/* 070C */ c.lt.s $f6, $f0
/* 0710 */ nop
/* 0714 */ bc1fl  .L7D8
/* 0718 */ lw     $ra, 0x24($sp)
/* 071C */ lw     $at, GOT_ro($gp)
/* 0720 */ lwc1   $f8, %lo(ro_BC)($at)
/* 0724 */ c.lt.s $f0, $f8
/* 0728 */ nop
/* 072C */ bc1f   .L768
/* 0730 */ nop
/* 0734 */ lw     $t8, GOT_gDLL_partpoints($gp)
/* 0738 */ sw     $t0, 0x44($sp)
/* 073C */ or     $a0, $s0, $zero
/* 0740 */ lw     $t8, 0x0($t8)
/* 0744 */ addiu  $a1, $zero, 0x32F
/* 0748 */ addiu  $a2, $t0, 0x4
/* 074C */ lw     $t9, 0x0($t8)
/* 0750 */ lw     $t9, 0xC($t9)  # gDLL_partpoints[2]
/* 0754 */ jalr   $t9
/* 0758 */ nop
/* 075C */ lw     $t0, 0x44($sp)
/* 0760 */ lw     $gp, 0x20($sp)
/* 0764 */ lwc1   $f0, 0x4($t0)
.L768:
/* 0768 */ lw     $at, GOT_ro($gp)
/* 076C */ lwc1   $f10, %lo(ro_C0)($at)
/* 0770 */ c.lt.s $f10, $f0
/* 0774 */ nop
/* 0778 */ bc1fl  .L7D8
/* 077C */ lw     $ra, 0x24($sp)
/* 0780 */ lw     $t3, GOT_gDLL_partpoints($gp)
/* 0784 */ addiu  $a2, $t0, 0x4
/* 0788 */ sw     $a2, 0x28($sp)
/* 078C */ lw     $t3, 0x0($t3)
/* 0790 */ or     $a0, $s0, $zero
/* 0794 */ addiu  $a1, $zero, 0x330
/* 0798 */ lw     $t4, 0x0($t3)
/* 079C */ lw     $t9, 0xC($t4)  # gDLL_partpoints[2]
/* 07A0 */ jalr   $t9
/* 07A4 */ nop
/* 07A8 */ lw     $gp, 0x20($sp)
/* 07AC */ lw     $a2, 0x28($sp)
/* 07B0 */ or     $a0, $s0, $zero
/* 07B4 */ lw     $t5, GOT_gDLL_partpoints($gp)
/* 07B8 */ addiu  $a1, $zero, 0x330
/* 07BC */ lw     $t5, 0x0($t5)
/* 07C0 */ lw     $t6, 0x0($t5)
/* 07C4 */ lw     $t9, 0xC($t6)  # gDLL_partpoints[2]
/* 07C8 */ jalr   $t9
/* 07CC */ nop
/* 07D0 */ lw     $gp, 0x20($sp)
.L7D4:
/* 07D4 */ lw     $ra, 0x24($sp)
.L7D8:
/* 07D8 */ lw     $s0, 0x1C($sp)
/* 07DC */ addiu  $sp, $sp, 0x48
/* 07E0 */ jr     $ra
/* 07E4 */ nop

# export 4
glabel CFRemovalSharpy_free
/* 07E8 */ sw     $a0, 0x0($sp)
/* 07EC */ sw     $a1, 0x4($sp)
/* 07F0 */ jr     $ra
/* 07F4 */ nop

# export 5
glabel CFRemovalSharpy_getModelFlags
/* 07F8 */ sw     $a0, 0x0($sp)
/* 07FC */ or     $v0, $zero, $zero
/* 0800 */ jr     $ra
/* 0804 */ nop

# export 6
glabel CFRemovalSharpy_getStateSize
/* 0808 */ sw     $a0, 0x0($sp)
/* 080C */ sw     $a1, 0x4($sp)
/* 0810 */ addiu  $v0, $zero, 0x140
/* 0814 */ jr     $ra
/* 0818 */ nop

# Returns 4 if the player is within range and the done bit is not set, else flag 7 of 0x13D.
glabel CFRemovalSharpy_checkPlayerNear
/* 081C */ lui    $gp, 0x0
/* 0820 */ ori    $gp, $gp, 0x0
/* 0824 */ nop
/* 0828 */ addiu  $sp, $sp, -0x30
/* 082C */ sw     $a2, 0x38($sp)
/* 0830 */ or     $a2, $a0, $zero
/* 0834 */ sw     $ra, 0x1C($sp)
/* 0838 */ sw     $gp, 0x18($sp)
/* 083C */ sw     $a0, 0x30($sp)
/* 0840 */ sw     $a1, 0x34($sp)
/* 0844 */ sw     $a3, 0x3C($sp)
/* 0848 */ lw     $t9, GOT_objGetPlayer($gp)
/* 084C */ lw     $t6, 0x4C($a2)
/* 0850 */ sw     $a2, 0x30($sp)
/* 0854 */ jalr   $t9
/* 0858 */ sw     $t6, 0x2C($sp)
/* 085C */ lw     $gp, 0x18($sp)
/* 0860 */ lw     $a2, 0x30($sp)
/* 0864 */ addiu  $a1, $v0, 0x18
/* 0868 */ lw     $t9, GOT_vec3fDistance($gp)
/* 086C */ lw     $t7, 0xB8($a2)
/* 0870 */ addiu  $a0, $a2, 0x18
/* 0874 */ jalr   $t9
/* 0878 */ sw     $t7, 0x24($sp)
/* 087C */ lw     $v0, 0x2C($sp)
/* 0880 */ lw     $gp, 0x18($sp)
/* 0884 */ lh     $t8, 0x1A($v0)
/* 0888 */ mtc1   $t8, $f4
/* 088C */ nop
/* 0890 */ cvt.s.w $f6, $f4
/* 0894 */ c.lt.s $f0, $f6
/* 0898 */ nop
/* 089C */ bc1fl  .L8C8
/* 08A0 */ lw     $t9, 0x24($sp)
/* 08A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 08A8 */ lh     $a0, 0x20($v0)
/* 08AC */ jalr   $t9
/* 08B0 */ nop
/* 08B4 */ bnez   $v0, .L8C4
/* 08B8 */ lw     $gp, 0x18($sp)
/* 08BC */ b      .L8D4
/* 08C0 */ addiu  $v0, $zero, 0x4
.L8C4:
/* 08C4 */ lw     $t9, 0x24($sp)
.L8C8:
/* 08C8 */ lbu    $v0, 0x13D($t9)
/* 08CC */ srl    $t0, $v0, 7
/* 08D0 */ or     $v0, $t0, $zero
.L8D4:
/* 08D4 */ lw     $ra, 0x1C($sp)
/* 08D8 */ addiu  $sp, $sp, 0x30
/* 08DC */ jr     $ra
/* 08E0 */ nop

# Walks to the nearest object of group 0x24, or gives up and goes for the curve.
glabel CFRemovalSharpy_walkToBarrel
/* 08E4 */ lui    $gp, 0x0
/* 08E8 */ ori    $gp, $gp, 0x0
/* 08EC */ nop
/* 08F0 */ addiu  $sp, $sp, -0x30
/* 08F4 */ sw     $s0, 0x14($sp)
/* 08F8 */ or     $s0, $a0, $zero
/* 08FC */ sw     $ra, 0x1C($sp)
/* 0900 */ sw     $gp, 0x18($sp)
/* 0904 */ sw     $a1, 0x34($sp)
/* 0908 */ sw     $a2, 0x38($sp)
/* 090C */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0910 */ lw     $v1, 0xB8($s0)
/* 0914 */ sw     $zero, 0x24($sp)
/* 0918 */ addiu  $a0, $zero, 0x24
/* 091C */ or     $a1, $s0, $zero
/* 0920 */ addiu  $a2, $sp, 0x34
/* 0924 */ jalr   $t9
/* 0928 */ sw     $v1, 0x28($sp)
/* 092C */ lw     $gp, 0x18($sp)
/* 0930 */ lw     $v1, 0x28($sp)
/* 0934 */ beqz   $v0, .L9A8
/* 0938 */ or     $a1, $v0, $zero
/* 093C */ lw     $t9, GOT_text($gp)
/* 0940 */ or     $a0, $s0, $zero
/* 0944 */ lw     $a2, 0x38($sp)
/* 0948 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_walkToObject)
/* 094C */ jalr   $t9
/* 0950 */ sw     $v1, 0x28($sp)
/* 0954 */ sw     $v0, 0x24($sp)
/* 0958 */ lh     $t6, 0xA0($s0)
/* 095C */ addiu  $at, $zero, 0x1
/* 0960 */ lw     $gp, 0x18($sp)
/* 0964 */ beq    $t6, $at, .L98C
/* 0968 */ lw     $v1, 0x28($sp)
/* 096C */ lw     $t9, GOT_objSetAnim($gp)
/* 0970 */ or     $a0, $s0, $zero
/* 0974 */ addiu  $a1, $zero, 0x1
/* 0978 */ addiu  $a2, $zero, 0x0
/* 097C */ jalr   $t9
/* 0980 */ or     $a3, $zero, $zero
/* 0984 */ b      .L9D0
/* 0988 */ lw     $gp, 0x18($sp)
.L98C:
/* 098C */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0990 */ or     $a0, $s0, $zero
/* 0994 */ lw     $a1, 0x38($sp)
/* 0998 */ jalr   $t9
/* 099C */ addiu  $a2, $v1, 0x2C
/* 09A0 */ b      .L9D0
/* 09A4 */ lw     $gp, 0x18($sp)
.L9A8:
/* 09A8 */ lw     $t9, GOT_text($gp)
/* 09AC */ addiu  $t7, $zero, 0x3
/* 09B0 */ sb     $t7, 0x13A($v1)
/* 09B4 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_findCurvePoint)
/* 09B8 */ or     $a0, $s0, $zero
/* 09BC */ lbu    $a1, 0x13C($v1)
/* 09C0 */ addiu  $a2, $v1, 0x18
/* 09C4 */ jalr   $t9
/* 09C8 */ addiu  $a3, $zero, 0x2
/* 09CC */ lw     $gp, 0x18($sp)
.L9D0:
/* 09D0 */ lw     $v0, 0x24($sp)
/* 09D4 */ lw     $ra, 0x1C($sp)
/* 09D8 */ lw     $s0, 0x14($sp)
/* 09DC */ addiu  $sp, $sp, 0x30
/* 09E0 */ jr     $ra
/* 09E4 */ nop

# Circles the object until the player is behind it, picks it up and throws it with message 0x11.
glabel CFRemovalSharpy_throwBarrel
/* 09E8 */ lui    $gp, 0x0
/* 09EC */ ori    $gp, $gp, 0x0
/* 09F0 */ nop
/* 09F4 */ addiu  $sp, $sp, -0x60
/* 09F8 */ sw     $s1, 0x1C($sp)
/* 09FC */ or     $s1, $a0, $zero
/* 0A00 */ sw     $ra, 0x24($sp)
/* 0A04 */ sw     $gp, 0x20($sp)
/* 0A08 */ sw     $s0, 0x18($sp)
/* 0A0C */ lui    $at, 0x4248
/* 0A10 */ mtc1   $at, $f4
/* 0A14 */ lw     $s0, 0xB8($s1)
/* 0A18 */ lw     $at, GOT_ro($gp)
/* 0A1C */ swc1   $f4, 0x48($sp)
/* 0A20 */ lwc1   $f6, 0x8($s0)
/* 0A24 */ lwc1   $f8, %lo(ro_C4)($at)
/* 0A28 */ lw     $t6, 0x0($s0)
/* 0A2C */ mul.s  $f10, $f6, $f8
/* 0A30 */ bnez   $t6, .LA98
/* 0A34 */ swc1   $f10, 0x2C($s0)
/* 0A38 */ lh     $t7, 0xA0($s1)
/* 0A3C */ addiu  $at, $zero, 0x302
/* 0A40 */ beql   $t7, $at, .LA9C
/* 0A44 */ lh     $v0, 0xA0($s1)
/* 0A48 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0A4C */ addiu  $a0, $zero, 0x24
/* 0A50 */ or     $a1, $s1, $zero
/* 0A54 */ jalr   $t9
/* 0A58 */ addiu  $a2, $sp, 0x48
/* 0A5C */ lw     $gp, 0x20($sp)
/* 0A60 */ bnez   $v0, .LA98
/* 0A64 */ sw     $v0, 0x0($s0)
/* 0A68 */ lw     $t9, GOT_text($gp)
/* 0A6C */ addiu  $t8, $zero, 0x3
/* 0A70 */ sb     $t8, 0x13A($s0)
/* 0A74 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_findCurvePoint)
/* 0A78 */ or     $a0, $s1, $zero
/* 0A7C */ lbu    $a1, 0x13C($s0)
/* 0A80 */ addiu  $a2, $s0, 0x18
/* 0A84 */ jalr   $t9
/* 0A88 */ addiu  $a3, $zero, 0x2
/* 0A8C */ lw     $gp, 0x20($sp)
/* 0A90 */ b      .L102C
/* 0A94 */ addiu  $v0, $zero, 0x1
.LA98:
/* 0A98 */ lh     $v0, 0xA0($s1)
.LA9C:
/* 0A9C */ addiu  $at, $zero, 0x1
/* 0AA0 */ beq    $v0, $at, .LAC0
/* 0AA4 */ addiu  $at, $zero, 0x2B
/* 0AA8 */ beq    $v0, $at, .LE64
/* 0AAC */ addiu  $at, $zero, 0x302
/* 0AB0 */ beql   $v0, $at, .LF68
/* 0AB4 */ lui    $at, 0x3F00
/* 0AB8 */ b      .L102C
/* 0ABC */ or     $v0, $zero, $zero
.LAC0:
/* 0AC0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ lwc1   $f0, 0xC($v0)
/* 0AD0 */ lwc1   $f16, 0xC($s1)
/* 0AD4 */ lwc1   $f2, 0x14($v0)
/* 0AD8 */ lwc1   $f18, 0x14($s1)
/* 0ADC */ sub.s  $f12, $f16, $f0
/* 0AE0 */ lw     $gp, 0x20($sp)
/* 0AE4 */ sub.s  $f14, $f18, $f2
/* 0AE8 */ mul.s  $f4, $f12, $f12
/* 0AEC */ lw     $t9, GOT_arctan2f($gp)
/* 0AF0 */ mul.s  $f6, $f14, $f14
/* 0AF4 */ add.s  $f8, $f4, $f6
/* 0AF8 */ swc1   $f8, 0x4C($sp)
/* 0AFC */ lw     $v1, 0x0($s0)
/* 0B00 */ lwc1   $f10, 0xC($v1)
/* 0B04 */ lwc1   $f16, 0x14($v1)
/* 0B08 */ sub.s  $f12, $f10, $f0
/* 0B0C */ sub.s  $f14, $f16, $f2
/* 0B10 */ swc1   $f12, 0x58($sp)
/* 0B14 */ jalr   $t9
/* 0B18 */ swc1   $f14, 0x54($sp)
/* 0B1C */ sh     $v0, 0x44($sp)
/* 0B20 */ lh     $t0, 0x138($s0)
/* 0B24 */ sll    $a0, $v0, 16
/* 0B28 */ sra    $t9, $a0, 16
/* 0B2C */ subu   $v1, $t0, $t9
/* 0B30 */ lw     $gp, 0x20($sp)
/* 0B34 */ lwc1   $f14, 0x54($sp)
/* 0B38 */ bltz   $v1, .LB48
/* 0B3C */ or     $a0, $t9, $zero
/* 0B40 */ b      .LB4C
/* 0B44 */ or     $v0, $v1, $zero
.LB48:
/* 0B48 */ negu   $v0, $v1
.LB4C:
/* 0B4C */ slti   $at, $v0, 0x400
/* 0B50 */ beqz   $at, .LBA4
/* 0B54 */ lwc1   $f0, 0x58($sp)
/* 0B58 */ mul.s  $f18, $f0, $f0
/* 0B5C */ lwc1   $f8, 0x4C($sp)
/* 0B60 */ mul.s  $f4, $f14, $f14
/* 0B64 */ add.s  $f6, $f18, $f4
/* 0B68 */ c.lt.s $f6, $f8
/* 0B6C */ nop
/* 0B70 */ bc1fl  .LBA8
/* 0B74 */ subu   $v1, $t0, $a0
/* 0B78 */ lw     $t1, 0x0($s0)
/* 0B7C */ or     $a0, $s1, $zero
/* 0B80 */ addiu  $a1, $zero, 0x2B
/* 0B84 */ sh     $t0, 0x0($t1)
/* 0B88 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B8C */ addiu  $a2, $zero, 0x0
/* 0B90 */ or     $a3, $zero, $zero
/* 0B94 */ jalr   $t9
/* 0B98 */ nop
/* 0B9C */ b      .L1028
/* 0BA0 */ lw     $gp, 0x20($sp)
.LBA4:
/* 0BA4 */ subu   $v1, $t0, $a0
.LBA8:
/* 0BA8 */ sll    $t3, $v1, 16
/* 0BAC */ sra    $t4, $t3, 16
/* 0BB0 */ ori    $at, $zero, 0x8001
/* 0BB4 */ slt    $at, $t4, $at
/* 0BB8 */ bnez   $at, .LBD4
/* 0BBC */ or     $v1, $t4, $zero
/* 0BC0 */ lui    $at, 0xFFFF
/* 0BC4 */ ori    $at, $at, 0x1
/* 0BC8 */ addu   $v1, $t4, $at
/* 0BCC */ sll    $t5, $v1, 16
/* 0BD0 */ sra    $v1, $t5, 16
.LBD4:
/* 0BD4 */ slti   $at, $v1, -0x8000
/* 0BD8 */ beqz   $at, .LBEC
/* 0BDC */ ori    $at, $zero, 0xFFFF
/* 0BE0 */ addu   $v1, $v1, $at
/* 0BE4 */ sll    $t7, $v1, 16
/* 0BE8 */ sra    $v1, $t7, 16
.LBEC:
/* 0BEC */ bgezl  $v1, .LC4C
/* 0BF0 */ lh     $t7, 0xA0($s1)
/* 0BF4 */ lwc1   $f10, 0x8($s0)
/* 0BF8 */ addiu  $at, $zero, 0x1
/* 0BFC */ or     $a0, $s1, $zero
/* 0C00 */ trunc.w.s $f16, $f10
/* 0C04 */ addiu  $a1, $zero, 0x1
/* 0C08 */ mfc1   $t3, $f16
/* 0C0C */ nop
/* 0C10 */ sll    $t4, $t3, 3
/* 0C14 */ addu   $t5, $t0, $t4
/* 0C18 */ sh     $t5, 0x138($s0)
/* 0C1C */ lh     $t6, 0xA0($s1)
/* 0C20 */ beq    $t6, $at, .LC98
/* 0C24 */ nop
/* 0C28 */ lw     $t9, GOT_objSetAnim($gp)
/* 0C2C */ lw     $a2, 0x98($s1)
/* 0C30 */ sh     $v1, 0x46($sp)
/* 0C34 */ jalr   $t9
/* 0C38 */ or     $a3, $zero, $zero
/* 0C3C */ lw     $gp, 0x20($sp)
/* 0C40 */ b      .LC98
/* 0C44 */ lh     $v1, 0x46($sp)
/* 0C48 */ lh     $t7, 0xA0($s1)
.LC4C:
/* 0C4C */ addiu  $at, $zero, 0x1
/* 0C50 */ or     $a0, $s1, $zero
/* 0C54 */ beq    $t7, $at, .LC7C
/* 0C58 */ addiu  $a1, $zero, 0x1
/* 0C5C */ lw     $t9, GOT_objSetAnim($gp)
/* 0C60 */ lw     $a2, 0x98($s1)
/* 0C64 */ sh     $v1, 0x46($sp)
/* 0C68 */ jalr   $t9
/* 0C6C */ or     $a3, $zero, $zero
/* 0C70 */ lw     $gp, 0x20($sp)
/* 0C74 */ lh     $v1, 0x46($sp)
/* 0C78 */ lh     $t0, 0x138($s0)
.LC7C:
/* 0C7C */ lwc1   $f18, 0x8($s0)
/* 0C80 */ trunc.w.s $f4, $f18
/* 0C84 */ mfc1   $t2, $f4
/* 0C88 */ nop
/* 0C8C */ sll    $t3, $t2, 3
/* 0C90 */ subu   $t4, $t0, $t3
/* 0C94 */ sh     $t4, 0x138($s0)
.LC98:
/* 0C98 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0C9C */ lw     $a1, 0x0($s0)
/* 0CA0 */ sh     $v1, 0x46($sp)
/* 0CA4 */ addiu  $a0, $s1, 0x18
/* 0CA8 */ jalr   $t9
/* 0CAC */ addiu  $a1, $a1, 0x18
/* 0CB0 */ swc1   $f0, 0x50($sp)
/* 0CB4 */ lw     $gp, 0x20($sp)
/* 0CB8 */ lwc1   $f6, 0xC($s1)
/* 0CBC */ lw     $t9, GOT_sinCosF_A($gp)
/* 0CC0 */ swc1   $f6, 0x58($sp)
/* 0CC4 */ lwc1   $f14, 0x14($s1)
/* 0CC8 */ lh     $a0, 0x138($s0)
/* 0CCC */ jalr   $t9
/* 0CD0 */ swc1   $f14, 0x54($sp)
/* 0CD4 */ lwc1   $f8, 0x50($sp)
/* 0CD8 */ lw     $t5, 0x0($s0)
/* 0CDC */ lw     $gp, 0x20($sp)
/* 0CE0 */ mul.s  $f10, $f0, $f8
/* 0CE4 */ lwc1   $f16, 0xC($t5)
/* 0CE8 */ add.s  $f18, $f10, $f16
/* 0CEC */ swc1   $f18, 0xC($s1)
/* 0CF0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0CF4 */ lh     $a0, 0x138($s0)
/* 0CF8 */ jalr   $t9
/* 0CFC */ nop
/* 0D00 */ lwc1   $f4, 0x50($sp)
/* 0D04 */ lw     $t6, 0x0($s0)
/* 0D08 */ lwc1   $f2, 0x58($sp)
/* 0D0C */ mul.s  $f6, $f0, $f4
/* 0D10 */ lwc1   $f8, 0x14($t6)
/* 0D14 */ lwc1   $f16, 0xC($s1)
/* 0D18 */ lw     $gp, 0x20($sp)
/* 0D1C */ lwc1   $f14, 0x54($sp)
/* 0D20 */ sub.s  $f2, $f16, $f2
/* 0D24 */ add.s  $f10, $f6, $f8
/* 0D28 */ mul.s  $f4, $f2, $f2
/* 0D2C */ swc1   $f10, 0x14($s1)
/* 0D30 */ lwc1   $f18, 0x14($s1)
/* 0D34 */ lw     $t9, GOT_sqrtf($gp)
/* 0D38 */ swc1   $f2, 0x58($sp)
/* 0D3C */ sub.s  $f14, $f18, $f14
/* 0D40 */ mul.s  $f6, $f14, $f14
/* 0D44 */ swc1   $f14, 0x54($sp)
/* 0D48 */ jalr   $t9
/* 0D4C */ add.s  $f12, $f4, $f6
/* 0D50 */ lui    $at, 0x4040
/* 0D54 */ mtc1   $at, $f8
/* 0D58 */ lw     $gp, 0x20($sp)
/* 0D5C */ or     $a0, $s1, $zero
/* 0D60 */ div.s  $f10, $f0, $f8
/* 0D64 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0D68 */ addiu  $a2, $s0, 0x2C
/* 0D6C */ mfc1   $a1, $f10
/* 0D70 */ jalr   $t9
/* 0D74 */ nop
/* 0D78 */ lw     $gp, 0x20($sp)
/* 0D7C */ lwc1   $f14, 0x54($sp)
/* 0D80 */ lwc1   $f12, 0x58($sp)
/* 0D84 */ lw     $t9, GOT_arctan2f($gp)
/* 0D88 */ jalr   $t9
/* 0D8C */ nop
/* 0D90 */ lh     $v1, 0x46($sp)
/* 0D94 */ lw     $gp, 0x20($sp)
/* 0D98 */ ori    $a1, $zero, 0x8000
/* 0D9C */ blez   $v1, .LDFC
/* 0DA0 */ ori    $at, $zero, 0xFFFF
/* 0DA4 */ lh     $t7, 0x44($sp)
/* 0DA8 */ ori    $a1, $zero, 0x8000
/* 0DAC */ subu   $t8, $a1, $v1
/* 0DB0 */ multu  $t7, $t8
/* 0DB4 */ addu   $t2, $v0, $a1
/* 0DB8 */ sll    $t3, $t2, 16
/* 0DBC */ sra    $t4, $t3, 16
/* 0DC0 */ mflo   $t9
/* 0DC4 */ bgez   $t9, .LDD4
/* 0DC8 */ sra    $t1, $t9, 15
/* 0DCC */ addiu  $at, $t9, 0x7FFF
/* 0DD0 */ sra    $t1, $at, 15
.LDD4:
/* 0DD4 */ multu  $t4, $v1
/* 0DD8 */ mflo   $t5
/* 0DDC */ bgez   $t5, .LDEC
/* 0DE0 */ sra    $t6, $t5, 15
/* 0DE4 */ addiu  $at, $t5, 0x7FFF
/* 0DE8 */ sra    $t6, $at, 15
.LDEC:
/* 0DEC */ addu   $a0, $t6, $t1
/* 0DF0 */ sll    $t7, $a0, 16
/* 0DF4 */ b      .LE5C
/* 0DF8 */ sra    $a0, $t7, 16
.LDFC:
/* 0DFC */ addu   $v1, $v1, $at
/* 0E00 */ lh     $t3, 0x44($sp)
/* 0E04 */ sll    $t9, $v1, 16
/* 0E08 */ sra    $t2, $t9, 16
/* 0E0C */ subu   $t4, $a1, $t2
/* 0E10 */ multu  $t3, $t4
/* 0E14 */ addu   $t1, $v0, $a1
/* 0E18 */ sll    $t7, $t1, 16
/* 0E1C */ or     $v1, $t2, $zero
/* 0E20 */ sra    $t8, $t7, 16
/* 0E24 */ mflo   $t5
/* 0E28 */ bgez   $t5, .LE38
/* 0E2C */ sra    $t6, $t5, 15
/* 0E30 */ addiu  $at, $t5, 0x7FFF
/* 0E34 */ sra    $t6, $at, 15
.LE38:
/* 0E38 */ multu  $t8, $v1
/* 0E3C */ mflo   $t9
/* 0E40 */ bgez   $t9, .LE50
/* 0E44 */ sra    $t2, $t9, 15
/* 0E48 */ addiu  $at, $t9, 0x7FFF
/* 0E4C */ sra    $t2, $at, 15
.LE50:
/* 0E50 */ addu   $a0, $t2, $t6
/* 0E54 */ sll    $t3, $a0, 16
/* 0E58 */ sra    $a0, $t3, 16
.LE5C:
/* 0E5C */ b      .L1028
/* 0E60 */ sh     $a0, 0x0($s1)
.LE64:
/* 0E64 */ lw     $at, GOT_ro($gp)
/* 0E68 */ lwc1   $f0, 0x98($s1)
/* 0E6C */ or     $a0, $s1, $zero
/* 0E70 */ lwc1   $f16, %lo(ro_C8)($at)
/* 0E74 */ c.lt.s $f16, $f0
/* 0E78 */ nop
/* 0E7C */ bc1f   .LEE0
/* 0E80 */ nop
/* 0E84 */ lw     $at, GOT_ro($gp)
/* 0E88 */ lwc1   $f4, 0x24($s0)
/* 0E8C */ lw     $v1, 0x0($s0)
/* 0E90 */ lwc1   $f18, %lo(ro_CC)($at)
/* 0E94 */ c.eq.s $f18, $f4
/* 0E98 */ nop
/* 0E9C */ bc1fl  .LEB8
/* 0EA0 */ lwc1   $f16, 0xC($s0)
/* 0EA4 */ lwc1   $f6, 0x10($s0)
/* 0EA8 */ lwc1   $f8, 0x10($v1)
/* 0EAC */ sub.s  $f10, $f6, $f8
/* 0EB0 */ swc1   $f10, 0x24($s0)
/* 0EB4 */ lwc1   $f16, 0xC($s0)
.LEB8:
/* 0EB8 */ swc1   $f16, 0xC($v1)
/* 0EBC */ lwc1   $f4, 0x24($s0)
/* 0EC0 */ lwc1   $f18, 0x10($s0)
/* 0EC4 */ lw     $t5, 0x0($s0)
/* 0EC8 */ sub.s  $f6, $f18, $f4
/* 0ECC */ swc1   $f6, 0x10($t5)
/* 0ED0 */ lw     $t1, 0x0($s0)
/* 0ED4 */ lwc1   $f8, 0x14($s0)
/* 0ED8 */ b      .LF3C
/* 0EDC */ swc1   $f8, 0x14($t1)
.LEE0:
/* 0EE0 */ lw     $at, GOT_ro($gp)
/* 0EE4 */ lwc1   $f10, %lo(ro_D0)($at)
/* 0EE8 */ lui    $at, 0x3F00
/* 0EEC */ c.lt.s $f10, $f0
/* 0EF0 */ nop
/* 0EF4 */ bc1fl  .LF40
/* 0EF8 */ lbu    $t7, 0x13B($s0)
/* 0EFC */ mtc1   $at, $f0
/* 0F00 */ lw     $at, GOT_ro($gp)
/* 0F04 */ lw     $v1, 0x0($s0)
/* 0F08 */ lwc1   $f18, 0xC($s0)
/* 0F0C */ lwc1   $f16, %lo(ro_D4)($at)
/* 0F10 */ swc1   $f16, 0x24($s0)
/* 0F14 */ lwc1   $f4, 0xC($v1)
/* 0F18 */ add.s  $f6, $f18, $f4
/* 0F1C */ mul.s  $f8, $f6, $f0
/* 0F20 */ swc1   $f8, 0xC($v1)
/* 0F24 */ lw     $v1, 0x0($s0)
/* 0F28 */ lwc1   $f10, 0x14($s0)
/* 0F2C */ lwc1   $f16, 0x14($v1)
/* 0F30 */ add.s  $f18, $f10, $f16
/* 0F34 */ mul.s  $f4, $f18, $f0
/* 0F38 */ swc1   $f4, 0x14($v1)
.LF3C:
/* 0F3C */ lbu    $t7, 0x13B($s0)
.LF40:
/* 0F40 */ beql   $t7, $zero, .L102C
/* 0F44 */ or     $v0, $zero, $zero
/* 0F48 */ lw     $t9, GOT_objSetAnim($gp)
/* 0F4C */ addiu  $a1, $zero, 0x302
/* 0F50 */ addiu  $a2, $zero, 0x0
/* 0F54 */ jalr   $t9
/* 0F58 */ or     $a3, $zero, $zero
/* 0F5C */ b      .L1028
/* 0F60 */ lw     $gp, 0x20($sp)
/* 0F64 */ lui    $at, 0x3F00
.LF68:
/* 0F68 */ mtc1   $at, $f8
/* 0F6C */ lwc1   $f6, 0x98($s1)
/* 0F70 */ lw     $v1, 0x0($s0)
/* 0F74 */ c.lt.s $f6, $f8
/* 0F78 */ nop
/* 0F7C */ bc1f   .LFB0
/* 0F80 */ nop
/* 0F84 */ lwc1   $f10, 0xC($s0)
/* 0F88 */ swc1   $f10, 0xC($v1)
/* 0F8C */ lwc1   $f18, 0x24($s0)
/* 0F90 */ lwc1   $f16, 0x10($s0)
/* 0F94 */ lw     $t8, 0x0($s0)
/* 0F98 */ sub.s  $f4, $f16, $f18
/* 0F9C */ swc1   $f4, 0x10($t8)
/* 0FA0 */ lw     $t9, 0x0($s0)
/* 0FA4 */ lwc1   $f6, 0x14($s0)
/* 0FA8 */ b      .LFF8
/* 0FAC */ swc1   $f6, 0x14($t9)
.LFB0:
/* 0FB0 */ beql   $v1, $zero, .LFFC
/* 0FB4 */ lbu    $t3, 0x13B($s0)
/* 0FB8 */ lwc1   $f8, 0x8($s0)
/* 0FBC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0FC0 */ trunc.w.s $f10, $f8
/* 0FC4 */ mfc1   $t6, $f10
/* 0FC8 */ jalr   $t9
/* 0FCC */ sw     $t6, 0x38($sp)
/* 0FD0 */ lw     $gp, 0x20($sp)
/* 0FD4 */ lw     $a0, 0x0($s0)
/* 0FD8 */ addiu  $a1, $zero, 0x11
/* 0FDC */ lw     $t9, GOT_objSendMessage($gp)
/* 0FE0 */ or     $a2, $v0, $zero
/* 0FE4 */ lw     $a3, 0x38($sp)
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ lw     $gp, 0x20($sp)
/* 0FF4 */ sw     $zero, 0x0($s0)
.LFF8:
/* 0FF8 */ lbu    $t3, 0x13B($s0)
.LFFC:
/* 0FFC */ addiu  $t4, $zero, 0x1
/* 1000 */ or     $a0, $s1, $zero
/* 1004 */ beql   $t3, $zero, .L102C
/* 1008 */ or     $v0, $zero, $zero
/* 100C */ sb     $t4, 0x13A($s0)
/* 1010 */ lw     $t9, GOT_objSetAnim($gp)
/* 1014 */ addiu  $a1, $zero, 0x1
/* 1018 */ addiu  $a2, $zero, 0x0
/* 101C */ jalr   $t9
/* 1020 */ or     $a3, $zero, $zero
/* 1024 */ lw     $gp, 0x20($sp)
.L1028:
/* 1028 */ or     $v0, $zero, $zero
.L102C:
/* 102C */ lw     $ra, 0x24($sp)
/* 1030 */ lw     $s0, 0x18($sp)
/* 1034 */ lw     $s1, 0x1C($sp)
/* 1038 */ jr     $ra
/* 103C */ addiu  $sp, $sp, 0x60

# curvesMoveStart for its kind of curve point.
glabel CFRemovalSharpy_startCurve
/* 1040 */ lui    $gp, 0x0
/* 1044 */ ori    $gp, $gp, 0x0
/* 1048 */ nop
/* 104C */ addiu  $sp, $sp, -0x30
/* 1050 */ sw     $ra, 0x24($sp)
/* 1054 */ sw     $gp, 0x20($sp)
/* 1058 */ sw     $a0, 0x30($sp)
/* 105C */ sw     $a1, 0x34($sp)
/* 1060 */ sw     $a3, 0x3C($sp)
/* 1064 */ addiu  $at, $zero, 0x2
/* 1068 */ bne    $a2, $at, .L1084
/* 106C */ addiu  $t8, $zero, 0x2
/* 1070 */ addiu  $t6, $zero, 0x2
/* 1074 */ addiu  $t7, $zero, 0x15
/* 1078 */ sw     $t6, 0x28($sp)
/* 107C */ b      .L1090
/* 1080 */ sw     $t7, 0x2C($sp)
.L1084:
/* 1084 */ addiu  $t9, $zero, 0x15
/* 1088 */ sw     $t8, 0x28($sp)
/* 108C */ sw     $t9, 0x2C($sp)
.L1090:
/* 1090 */ lw     $t1, GOT_gDLL_curves($gp)
/* 1094 */ lw     $t0, 0x3C($sp)
/* 1098 */ lw     $a0, 0x34($sp)
/* 109C */ lw     $t1, 0x0($t1)
/* 10A0 */ sw     $t0, 0x10($sp)
/* 10A4 */ lw     $a1, 0x30($sp)
/* 10A8 */ lw     $t2, 0x0($t1)
/* 10AC */ lw     $a2, 0x40($sp)
/* 10B0 */ addiu  $a3, $sp, 0x28
/* 10B4 */ lw     $t9, 0x8C($t2)  # gDLL_curves[34]
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lw     $gp, 0x20($sp)
/* 10C4 */ lw     $ra, 0x24($sp)
/* 10C8 */ addiu  $sp, $sp, 0x30
/* 10CC */ jr     $ra
/* 10D0 */ nop

# same code as movelibAdvanceCurve
glabel CFRemovalSharpy_advanceCurve
/* 10D4 */ lui    $gp, 0x0
/* 10D8 */ ori    $gp, $gp, 0x0
/* 10DC */ nop
/* 10E0 */ addiu  $sp, $sp, -0x28
/* 10E4 */ mtc1   $a2, $f12
/* 10E8 */ or     $a2, $a1, $zero
/* 10EC */ sw     $ra, 0x1C($sp)
/* 10F0 */ sw     $gp, 0x18($sp)
/* 10F4 */ sw     $a0, 0x28($sp)
/* 10F8 */ sw     $a1, 0x2C($sp)
/* 10FC */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1100 */ mfc1   $a1, $f12
/* 1104 */ or     $a0, $a2, $zero
/* 1108 */ sw     $zero, 0x24($sp)
/* 110C */ jalr   $t9
/* 1110 */ sw     $a2, 0x2C($sp)
/* 1114 */ lw     $gp, 0x18($sp)
/* 1118 */ lw     $v1, 0x24($sp)
/* 111C */ lw     $a1, 0x28($sp)
/* 1120 */ bnez   $v0, .L1134
/* 1124 */ lw     $a2, 0x2C($sp)
/* 1128 */ lw     $t6, 0x10($a2)
/* 112C */ beql   $t6, $zero, .L1168
/* 1130 */ lwc1   $f4, 0x68($a2)
.L1134:
/* 1134 */ lw     $t7, GOT_gDLL_curves($gp)
/* 1138 */ sw     $a2, 0x2C($sp)
/* 113C */ or     $a0, $a2, $zero
/* 1140 */ lw     $t7, 0x0($t7)
/* 1144 */ lw     $t8, 0x0($t7)
/* 1148 */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 114C */ jalr   $t9
/* 1150 */ nop
/* 1154 */ lw     $gp, 0x18($sp)
/* 1158 */ lw     $a1, 0x28($sp)
/* 115C */ lw     $a2, 0x2C($sp)
/* 1160 */ or     $v1, $v0, $zero
/* 1164 */ lwc1   $f4, 0x68($a2)
.L1168:
/* 1168 */ or     $v0, $v1, $zero
/* 116C */ swc1   $f4, 0xC($a1)
/* 1170 */ lwc1   $f6, 0x6C($a2)
/* 1174 */ swc1   $f6, 0x10($a1)
/* 1178 */ lwc1   $f8, 0x70($a2)
/* 117C */ swc1   $f8, 0x14($a1)
/* 1180 */ lw     $ra, 0x1C($sp)
/* 1184 */ jr     $ra
/* 1188 */ addiu  $sp, $sp, 0x28

# Moves and turns towards an object, true when they touch.
glabel CFRemovalSharpy_walkToObject
/* 118C */ lui    $gp, 0x0
/* 1190 */ ori    $gp, $gp, 0x0
/* 1194 */ nop
/* 1198 */ addiu  $sp, $sp, -0x48
/* 119C */ sw     $ra, 0x1C($sp)
/* 11A0 */ sw     $gp, 0x18($sp)
/* 11A4 */ sw     $a2, 0x50($sp)
/* 11A8 */ or     $a3, $a0, $zero
/* 11AC */ lwc1   $f4, 0xC($a1)
/* 11B0 */ lwc1   $f6, 0xC($a3)
/* 11B4 */ lui    $at, 0x40A0
/* 11B8 */ sub.s  $f8, $f4, $f6
/* 11BC */ swc1   $f8, 0x44($sp)
/* 11C0 */ lwc1   $f16, 0x10($a3)
/* 11C4 */ lwc1   $f10, 0x10($a1)
/* 11C8 */ sub.s  $f18, $f10, $f16
/* 11CC */ lwc1   $f10, 0x44($sp)
/* 11D0 */ swc1   $f18, 0x40($sp)
/* 11D4 */ lwc1   $f6, 0x14($a3)
/* 11D8 */ lwc1   $f4, 0x14($a1)
/* 11DC */ mul.s  $f16, $f10, $f10
/* 11E0 */ lwc1   $f18, 0x40($sp)
/* 11E4 */ sub.s  $f8, $f4, $f6
/* 11E8 */ mul.s  $f4, $f18, $f18
/* 11EC */ swc1   $f8, 0x3C($sp)
/* 11F0 */ lwc1   $f8, 0x3C($sp)
/* 11F4 */ lw     $t6, 0x50($a3)
/* 11F8 */ mul.s  $f10, $f8, $f8
/* 11FC */ add.s  $f6, $f16, $f4
/* 1200 */ lw     $t7, 0x44($t6)
/* 1204 */ mtc1   $at, $f4
/* 1208 */ andi   $t8, $t7, 0x1
/* 120C */ add.s  $f2, $f6, $f10
/* 1210 */ bnez   $t8, .L1264
/* 1214 */ mov.s  $f0, $f2
/* 1218 */ lw     $a0, 0x54($a3)
/* 121C */ beql   $a0, $zero, .L1268
/* 1220 */ c.lt.s $f0, $f4
/* 1224 */ lw     $a2, 0x54($a1)
/* 1228 */ beql   $a2, $zero, .L1268
/* 122C */ c.lt.s $f0, $f4
/* 1230 */ lh     $v0, 0x52($a0)
/* 1234 */ lh     $v1, 0x52($a2)
/* 1238 */ multu  $v0, $v0
/* 123C */ mflo   $t9
/* 1240 */ nop
/* 1244 */ nop
/* 1248 */ multu  $v1, $v1
/* 124C */ mflo   $t0
/* 1250 */ addu   $t1, $t9, $t0
/* 1254 */ mtc1   $t1, $f18
/* 1258 */ nop
/* 125C */ cvt.s.w $f16, $f18
/* 1260 */ sub.s  $f0, $f2, $f16
.L1264:
/* 1264 */ c.lt.s $f0, $f4
.L1268:
/* 1268 */ addiu  $a0, $sp, 0x44
/* 126C */ bc1f   .L127C
/* 1270 */ nop
/* 1274 */ b      .L1328
/* 1278 */ addiu  $v0, $zero, 0x1
.L127C:
/* 127C */ lw     $t9, GOT_guNormalize($gp)
/* 1280 */ addiu  $a1, $sp, 0x40
/* 1284 */ addiu  $a2, $sp, 0x3C
/* 1288 */ jalr   $t9
/* 128C */ sw     $a3, 0x48($sp)
/* 1290 */ lwc1   $f0, 0x50($sp)
/* 1294 */ lwc1   $f8, 0x44($sp)
/* 1298 */ lw     $gp, 0x18($sp)
/* 129C */ lw     $a3, 0x48($sp)
/* 12A0 */ mul.s  $f6, $f8, $f0
/* 12A4 */ lw     $v0, GOT_D_8008C958($gp)
/* 12A8 */ lwc1   $f16, 0xC($a3)
/* 12AC */ lwc1   $f10, 0x0($v0)
/* 12B0 */ mul.s  $f18, $f6, $f10
/* 12B4 */ add.s  $f4, $f16, $f18
/* 12B8 */ lwc1   $f18, 0x10($a3)
/* 12BC */ swc1   $f4, 0xC($a3)
/* 12C0 */ lwc1   $f8, 0x40($sp)
/* 12C4 */ lwc1   $f10, 0x0($v0)
/* 12C8 */ mul.s  $f6, $f8, $f0
/* 12CC */ nop
/* 12D0 */ mul.s  $f16, $f6, $f10
/* 12D4 */ add.s  $f4, $f18, $f16
/* 12D8 */ lwc1   $f16, 0x14($a3)
/* 12DC */ swc1   $f4, 0x10($a3)
/* 12E0 */ lwc1   $f8, 0x3C($sp)
/* 12E4 */ lwc1   $f10, 0x0($v0)
/* 12E8 */ mul.s  $f6, $f8, $f0
/* 12EC */ nop
/* 12F0 */ mul.s  $f18, $f6, $f10
/* 12F4 */ add.s  $f4, $f16, $f18
/* 12F8 */ swc1   $f4, 0x14($a3)
/* 12FC */ lw     $t9, GOT_arctan2f($gp)
/* 1300 */ lwc1   $f14, 0x3C($sp)
/* 1304 */ lwc1   $f12, 0x44($sp)
/* 1308 */ jalr   $t9
/* 130C */ nop
/* 1310 */ lw     $a3, 0x48($sp)
/* 1314 */ ori    $at, $zero, 0x8000
/* 1318 */ addu   $t2, $v0, $at
/* 131C */ lw     $gp, 0x18($sp)
/* 1320 */ or     $v0, $zero, $zero
/* 1324 */ sh     $t2, 0x0($a3)
.L1328:
/* 1328 */ lw     $ra, 0x1C($sp)
/* 132C */ addiu  $sp, $sp, 0x48
/* 1330 */ jr     $ra
/* 1334 */ nop

# Moves towards a point, true when closer than 5 units squared.
glabel CFRemovalSharpy_walkToPoint
/* 1338 */ lui    $gp, 0x0
/* 133C */ ori    $gp, $gp, 0x0
/* 1340 */ nop
/* 1344 */ addiu  $sp, $sp, -0x30
/* 1348 */ sw     $a3, 0x3C($sp)
/* 134C */ mtc1   $a1, $f12
/* 1350 */ mtc1   $a2, $f14
/* 1354 */ or     $a3, $a0, $zero
/* 1358 */ sw     $ra, 0x1C($sp)
/* 135C */ sw     $gp, 0x18($sp)
/* 1360 */ sw     $a0, 0x30($sp)
/* 1364 */ lwc1   $f4, 0xC($a3)
/* 1368 */ lwc1   $f16, 0x3C($sp)
/* 136C */ lui    $at, 0x40A0
/* 1370 */ sub.s  $f6, $f12, $f4
/* 1374 */ addiu  $a0, $sp, 0x2C
/* 1378 */ swc1   $f6, 0x2C($sp)
/* 137C */ lwc1   $f8, 0x10($a3)
/* 1380 */ lwc1   $f6, 0x2C($sp)
/* 1384 */ sub.s  $f10, $f14, $f8
/* 1388 */ mul.s  $f8, $f6, $f6
/* 138C */ swc1   $f10, 0x28($sp)
/* 1390 */ lwc1   $f18, 0x14($a3)
/* 1394 */ lwc1   $f10, 0x28($sp)
/* 1398 */ sub.s  $f4, $f16, $f18
/* 139C */ mul.s  $f16, $f10, $f10
/* 13A0 */ swc1   $f4, 0x24($sp)
/* 13A4 */ mul.s  $f6, $f4, $f4
/* 13A8 */ add.s  $f18, $f8, $f16
/* 13AC */ mtc1   $at, $f8
/* 13B0 */ add.s  $f10, $f18, $f6
/* 13B4 */ c.lt.s $f10, $f8
/* 13B8 */ nop
/* 13BC */ bc1f   .L13CC
/* 13C0 */ nop
/* 13C4 */ b      .L1450
/* 13C8 */ addiu  $v0, $zero, 0x1
.L13CC:
/* 13CC */ lw     $t9, GOT_guNormalize($gp)
/* 13D0 */ addiu  $a1, $sp, 0x28
/* 13D4 */ addiu  $a2, $sp, 0x24
/* 13D8 */ jalr   $t9
/* 13DC */ sw     $a3, 0x30($sp)
/* 13E0 */ lwc1   $f0, 0x40($sp)
/* 13E4 */ lwc1   $f16, 0x2C($sp)
/* 13E8 */ lw     $gp, 0x18($sp)
/* 13EC */ lw     $a3, 0x30($sp)
/* 13F0 */ mul.s  $f4, $f16, $f0
/* 13F4 */ lw     $v1, GOT_D_8008C958($gp)
/* 13F8 */ lwc1   $f10, 0xC($a3)
/* 13FC */ or     $v0, $zero, $zero
/* 1400 */ lwc1   $f18, 0x0($v1)
/* 1404 */ mul.s  $f6, $f4, $f18
/* 1408 */ add.s  $f8, $f10, $f6
/* 140C */ lwc1   $f6, 0x10($a3)
/* 1410 */ swc1   $f8, 0xC($a3)
/* 1414 */ lwc1   $f16, 0x28($sp)
/* 1418 */ lwc1   $f18, 0x0($v1)
/* 141C */ mul.s  $f4, $f16, $f0
/* 1420 */ nop
/* 1424 */ mul.s  $f10, $f4, $f18
/* 1428 */ add.s  $f8, $f6, $f10
/* 142C */ lwc1   $f10, 0x14($a3)
/* 1430 */ swc1   $f8, 0x10($a3)
/* 1434 */ lwc1   $f16, 0x24($sp)
/* 1438 */ lwc1   $f18, 0x0($v1)
/* 143C */ mul.s  $f4, $f16, $f0
/* 1440 */ nop
/* 1444 */ mul.s  $f6, $f4, $f18
/* 1448 */ add.s  $f8, $f10, $f6
/* 144C */ swc1   $f8, 0x14($a3)
.L1450:
/* 1450 */ lw     $ra, 0x1C($sp)
/* 1454 */ addiu  $sp, $sp, 0x30
/* 1458 */ jr     $ra
/* 145C */ nop

# Position of the nearest curve point of its path.
glabel CFRemovalSharpy_findCurvePoint
/* 1460 */ lui    $gp, 0x0
/* 1464 */ ori    $gp, $gp, 0x0
/* 1468 */ nop
/* 146C */ addiu  $sp, $sp, -0x38
/* 1470 */ sw     $ra, 0x24($sp)
/* 1474 */ sw     $gp, 0x20($sp)
/* 1478 */ sw     $a2, 0x40($sp)
/* 147C */ addiu  $at, $zero, 0x2
/* 1480 */ bne    $a3, $at, .L149C
/* 1484 */ addiu  $t0, $zero, 0x2
/* 1488 */ addiu  $t6, $zero, 0x2
/* 148C */ addiu  $t7, $zero, 0x15
/* 1490 */ sw     $t6, 0x2C($sp)
/* 1494 */ b      .L14AC
/* 1498 */ sw     $t7, 0x30($sp)
.L149C:
/* 149C */ addiu  $t8, $zero, 0x19
/* 14A0 */ addiu  $t9, $zero, 0x15
/* 14A4 */ sw     $t8, 0x2C($sp)
/* 14A8 */ sw     $t9, 0x30($sp)
.L14AC:
/* 14AC */ lw     $t1, GOT_gDLL_curves($gp)
/* 14B0 */ lwc1   $f12, 0xC($a0)
/* 14B4 */ lwc1   $f14, 0x10($a0)
/* 14B8 */ lw     $t1, 0x0($t1)
/* 14BC */ lw     $a2, 0x14($a0)
/* 14C0 */ sw     $a1, 0x14($sp)
/* 14C4 */ sw     $t0, 0x10($sp)
/* 14C8 */ lw     $t2, 0x0($t1)
/* 14CC */ addiu  $a3, $sp, 0x2C
/* 14D0 */ lw     $t9, 0x14($t2)  # gDLL_curves[4]
/* 14D4 */ jalr   $t9
/* 14D8 */ nop
/* 14DC */ lw     $gp, 0x20($sp)
/* 14E0 */ bltz   $v0, .L1520
/* 14E4 */ or     $a0, $v0, $zero
/* 14E8 */ lw     $t3, GOT_gDLL_curves($gp)
/* 14EC */ lw     $t3, 0x0($t3)
/* 14F0 */ lw     $t4, 0x0($t3)
/* 14F4 */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 14F8 */ jalr   $t9
/* 14FC */ nop
/* 1500 */ lw     $v1, 0x40($sp)
/* 1504 */ lwc1   $f4, 0x8($v0)
/* 1508 */ lw     $gp, 0x20($sp)
/* 150C */ swc1   $f4, 0x0($v1)
/* 1510 */ lwc1   $f6, 0xC($v0)
/* 1514 */ swc1   $f6, 0x4($v1)
/* 1518 */ lwc1   $f8, 0x10($v0)
/* 151C */ swc1   $f8, 0x8($v1)
.L1520:
/* 1520 */ lw     $ra, 0x24($sp)
/* 1524 */ addiu  $sp, $sp, 0x38
/* 1528 */ jr     $ra
/* 152C */ nop

# Goes to the first point, then follows the curve; turns and animates by the movement.
glabel CFRemovalSharpy_patrol
/* 1530 */ lui    $gp, 0x0
/* 1534 */ ori    $gp, $gp, 0x0
/* 1538 */ nop
/* 153C */ addiu  $sp, $sp, -0x30
/* 1540 */ sw     $s0, 0x1C($sp)
/* 1544 */ or     $s0, $a0, $zero
/* 1548 */ sw     $ra, 0x24($sp)
/* 154C */ sw     $gp, 0x20($sp)
/* 1550 */ sw     $a1, 0x34($sp)
/* 1554 */ sw     $a2, 0x38($sp)
/* 1558 */ sw     $a3, 0x3C($sp)
/* 155C */ sw     $zero, 0x2C($sp)
/* 1560 */ lw     $v0, 0xDC($s0)
/* 1564 */ addiu  $at, $zero, -0x1
/* 1568 */ bne    $v0, $at, .L1578
/* 156C */ nop
/* 1570 */ b      .L165C
/* 1574 */ addiu  $v0, $zero, 0x1
.L1578:
/* 1578 */ bnez   $v0, .L15E4
/* 157C */ or     $a0, $s0, $zero
/* 1580 */ lw     $v0, 0x40($sp)
/* 1584 */ lw     $t9, GOT_text($gp)
/* 1588 */ lwc1   $f4, 0x38($sp)
/* 158C */ lw     $a1, 0x0($v0)
/* 1590 */ lw     $a2, 0x4($v0)
/* 1594 */ lw     $a3, 0x8($v0)
/* 1598 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_walkToPoint)
/* 159C */ jalr   $t9
/* 15A0 */ swc1   $f4, 0x10($sp)
/* 15A4 */ beqz   $v0, .L1610
/* 15A8 */ lw     $gp, 0x20($sp)
/* 15AC */ lw     $t9, GOT_text($gp)
/* 15B0 */ lui    $at, 0x43C8
/* 15B4 */ mtc1   $at, $f6
/* 15B8 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_startCurve)
/* 15BC */ or     $a0, $s0, $zero
/* 15C0 */ lw     $a1, 0x34($sp)
/* 15C4 */ addiu  $a2, $zero, 0x2
/* 15C8 */ lbu    $a3, 0x3F($sp)
/* 15CC */ jalr   $t9
/* 15D0 */ swc1   $f6, 0x10($sp)
/* 15D4 */ lw     $gp, 0x20($sp)
/* 15D8 */ addiu  $t6, $zero, 0x1
/* 15DC */ b      .L1610
/* 15E0 */ sw     $t6, 0xDC($s0)
.L15E4:
/* 15E4 */ lw     $t9, GOT_text($gp)
/* 15E8 */ or     $a0, $s0, $zero
/* 15EC */ lw     $a1, 0x34($sp)
/* 15F0 */ addiu  $t9, $t9, %lo(CFRemovalSharpy_advanceCurve)
/* 15F4 */ jalr   $t9
/* 15F8 */ lw     $a2, 0x38($sp)
/* 15FC */ lw     $gp, 0x20($sp)
/* 1600 */ beqz   $v0, .L1610
/* 1604 */ sw     $v0, 0x2C($sp)
/* 1608 */ addiu  $t7, $zero, -0x1
/* 160C */ sw     $t7, 0xDC($s0)
.L1610:
/* 1610 */ lw     $t9, GOT_arctan2f($gp)
/* 1614 */ lwc1   $f8, 0xC($s0)
/* 1618 */ lwc1   $f10, 0x80($s0)
/* 161C */ lwc1   $f16, 0x14($s0)
/* 1620 */ lwc1   $f18, 0x88($s0)
/* 1624 */ sub.s  $f12, $f8, $f10
/* 1628 */ jalr   $t9
/* 162C */ sub.s  $f14, $f16, $f18
/* 1630 */ lw     $gp, 0x20($sp)
/* 1634 */ ori    $at, $zero, 0x8000
/* 1638 */ addu   $t8, $v0, $at
/* 163C */ sh     $t8, 0x0($s0)
/* 1640 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 1644 */ lw     $a2, 0x44($sp)
/* 1648 */ lw     $a1, 0x38($sp)
/* 164C */ jalr   $t9
/* 1650 */ or     $a0, $s0, $zero
/* 1654 */ lw     $gp, 0x20($sp)
/* 1658 */ lw     $v0, 0x2C($sp)
.L165C:
/* 165C */ lw     $ra, 0x24($sp)
/* 1660 */ lw     $s0, 0x1C($sp)
/* 1664 */ addiu  $sp, $sp, 0x30
/* 1668 */ jr     $ra
/* 166C */ nop

dll_rodata
ro_0:
    .asciz " HELLO "
    .balign 4
    .asciz " GOODBYE "
    .balign 4
    .asciz "Near "
    .balign 4
    .asciz " nx %f ny %f hz %f\n"
    .balign 4
    .asciz " nx %f ny %f hz %f\n"
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
    .asciz " Error Could not find node "
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
ro_90:
    .word 0x38D1B717  # 0.0001f
jtbl_94:
    .gpword .L198
    .gpword .L1CC
    .gpword .L2BC
    .gpword .L2E4
    .gpword .L40C
    .gpword .L390
ro_AC:
    .word 0x3C23D70A  # 0.01f
ro_B0:
    .word 0x3C23D70A  # 0.01f
ro_B4:
    .word 0x3CA3D70A  # 0.02f
ro_B8:
    .word 0x3C03126F  # 0.008f
ro_BC:
    .word 0x40133333  # 2.3f
ro_C0:
    .word 0x3F99999A  # 1.2f
ro_C4:
    .word 0x3951B717  # 0.0002f
ro_C8:
    .word 0x3ECCCCCD  # 0.4f
ro_CC:
    .word 0xC92000A0  # -655370f
ro_D0:
    .word 0x3E4CCCCD  # 0.2f
ro_D4:
    .word 0xC92000A0  # -655370f
    .word 0x00000000
    .word 0x00000000
