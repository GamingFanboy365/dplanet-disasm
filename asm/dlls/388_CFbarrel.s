# DLL 388 (id 0x80B3): CFbarrel (objects: CFbarrel)
# text 0x1A30, rodata 0x110, data 0x20, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   CFbarrel_ctor
dll_dtor   CFbarrel_dtor
dll_export CFbarrel_setup  # 0
dll_export CFbarrel_control  # 1
dll_export CFbarrel_update  # 2
dll_export CFbarrel_print  # 3
dll_export CFbarrel_free  # 4
dll_export CFbarrel_getModelFlags  # 5
dll_export CFbarrel_getStateSize  # 6
dll_export CFbarrel_addVelocity  # 7
dll_header_end

dll_got
got_import gDLL_carryable, 0x10
got_import objAddToGroup, 0x14
got_import objAllocMessages, 0x18
got_import objHitsOn, 0x1C
got_import menuSet, 0x20
got_import D_8008C950, 0x24
got_import trackFindBlock, 0x28
got_import objSetHitCylinder, 0x2C
got_import gDLL_partfx, 0x30
got_import D_8008CA24, 0x34
got_import mathRnd, 0x38
got_import bzero, 0x3C
got_import mapSaveObjectPosition, 0x40
got_import func_80026160, 0x44
got_import objListRemove, 0x48
got_import func_800267A4, 0x4C
got_import objSetCarrier, 0x50
got_import func_80060B20, 0x54
got_import D_8008C958, 0x58
got_import hitLinesMove, 0x5C
got_import objDrawModel, 0x60
got_import objRemoveFromGroup, 0x64
got_import gDLL_expgfx, 0x68
got_import func_80014A80, 0x6C
got_import objMove, 0x70
got_import sinCosF_A, 0x74
got_import sinCosF_B, 0x78
got_import hitTrackGetHeights, 0x7C
got_import objGetHit, 0x80
got_import gDLL_amsfx, 0x84
got_import objNewPlacement, 0x88
got_import objCreate, 0x8C
got_import objGetPlayer, 0x90
got_import objFindNearestInGroup, 0x94
got_import objPopMessage, 0x98
dll_gp_relocs
    .word CFbarrel_setup
    .word CFbarrel_control
    .word CFbarrel_update
    .word CFbarrel_print
    .word CFbarrel_free
    .word CFbarrel_updateFall
    .word CFbarrel_checkHits
    .word CFbarrel_steerToAttractor
    .word CFbarrel_handleMessages
    .word CFbarrel_setHeld
dll_data_relocs
dll_got_end

dll_text

glabel CFbarrel_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFbarrel_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFbarrel_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s1, 0x1C($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s0, 0x18($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ lw     $a1, 0xB8($s1)
/* 0048 */ lw     $t8, GOT_gDLL_carryable($gp)
/* 004C */ or     $a0, $s1, $zero
/* 0050 */ lbu    $t6, 0x7($a1)
/* 0054 */ addiu  $a2, $zero, 0x5A
/* 0058 */ or     $s0, $a1, $zero
/* 005C */ ori    $t7, $t6, 0x2
/* 0060 */ sb     $t7, 0x7($a1)
/* 0064 */ lw     $t8, 0x0($t8)
/* 0068 */ lw     $t9, 0x0($t8)
/* 006C */ lw     $t9, 0x4($t9)  # gDLL_carryable[0]
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $gp, 0x20($sp)
/* 007C */ or     $a0, $s1, $zero
/* 0080 */ addiu  $a1, $zero, 0x1B
/* 0084 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x20($sp)
/* 0094 */ or     $a0, $s1, $zero
/* 0098 */ addiu  $a1, $zero, 0x18
/* 009C */ lw     $t9, GOT_objAddToGroup($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lw     $gp, 0x20($sp)
/* 00AC */ or     $a0, $s1, $zero
/* 00B0 */ addiu  $a1, $zero, 0x4
/* 00B4 */ lw     $t9, GOT_objAllocMessages($gp)
/* 00B8 */ jalr   $t9
/* 00BC */ nop
/* 00C0 */ lw     $v0, 0x2C($sp)
/* 00C4 */ lw     $gp, 0x20($sp)
/* 00C8 */ mtc1   $zero, $f4
/* 00CC */ lb     $t0, 0x18($v0)
/* 00D0 */ sw     $zero, 0xE0($s1)
/* 00D4 */ sll    $t1, $t0, 8
/* 00D8 */ sh     $t1, 0x0($s1)
/* 00DC */ sh     $zero, 0x38($s0)
/* 00E0 */ lh     $t2, 0x38($s0)
/* 00E4 */ sb     $zero, 0x11($s0)
/* 00E8 */ sh     $zero, 0x30($s0)
/* 00EC */ sb     $zero, 0x12($s0)
/* 00F0 */ sb     $zero, 0x13($s0)
/* 00F4 */ sb     $zero, 0x32($s0)
/* 00F8 */ sw     $zero, 0x34($s0)
/* 00FC */ sb     $zero, 0x3D($s0)
/* 0100 */ swc1   $f4, 0x28($s0)
/* 0104 */ sh     $t2, 0x3A($s0)
/* 0108 */ lb     $t3, 0x19($v0)
/* 010C */ blezl  $t3, .L128
/* 0110 */ lbu    $t7, 0x3C($s0)
/* 0114 */ lbu    $t4, 0x3C($s0)
/* 0118 */ andi   $t5, $t4, 0xFF7F
/* 011C */ b      .L130
/* 0120 */ sb     $t5, 0x3C($s0)
/* 0124 */ lbu    $t7, 0x3C($s0)
.L128:
/* 0128 */ ori    $t8, $t7, 0x80
/* 012C */ sb     $t8, 0x3C($s0)
.L130:
/* 0130 */ lw     $v0, 0x54($s1)
/* 0134 */ or     $a0, $s1, $zero
/* 0138 */ lh     $t9, 0x58($v0)
/* 013C */ sh     $t9, 0x58($v0)
/* 0140 */ lw     $t9, GOT_objHitsOn($gp)
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $t0, 0x54($s1)
/* 0150 */ lw     $gp, 0x20($sp)
/* 0154 */ addiu  $a0, $zero, 0x35
/* 0158 */ lh     $t1, 0x52($t0)
/* 015C */ mtc1   $t1, $f6
/* 0160 */ nop
/* 0164 */ cvt.s.w $f8, $f6
/* 0168 */ swc1   $f8, 0x24($s0)
/* 016C */ lw     $t9, GOT_menuSet($gp)
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lw     $gp, 0x20($sp)
/* 017C */ lw     $ra, 0x24($sp)
/* 0180 */ lw     $s0, 0x18($sp)
/* 0184 */ lw     $s1, 0x1C($sp)
/* 0188 */ jr     $ra
/* 018C */ addiu  $sp, $sp, 0x28

# export 1
glabel CFbarrel_control
/* 0190 */ lui    $gp, 0x0
/* 0194 */ ori    $gp, $gp, 0x0
/* 0198 */ nop
/* 019C */ addiu  $sp, $sp, -0x30
/* 01A0 */ sw     $s0, 0x20($sp)
/* 01A4 */ or     $s0, $a0, $zero
/* 01A8 */ sw     $ra, 0x2C($sp)
/* 01AC */ sw     $gp, 0x28($sp)
/* 01B0 */ sw     $s1, 0x24($sp)
/* 01B4 */ lw     $s1, 0xB8($s0)
/* 01B8 */ lw     $v0, 0x14($s1)
/* 01BC */ beql   $v0, $zero, .L1F8
/* 01C0 */ lw     $v0, 0x30($s0)
/* 01C4 */ lw     $t6, GOT_D_8008C950($gp)
/* 01C8 */ lbu    $t6, 0x0($t6)
/* 01CC */ subu   $t7, $v0, $t6
/* 01D0 */ bgez   $t7, .L6A4
/* 01D4 */ sw     $t7, 0x14($s1)
/* 01D8 */ lbu    $t9, 0x3D($s1)
/* 01DC */ sw     $zero, 0x14($s1)
/* 01E0 */ sb     $zero, 0x13($s1)
/* 01E4 */ ori    $t0, $t9, 0x1
/* 01E8 */ sb     $zero, 0x12($s1)
/* 01EC */ b      .L6A4
/* 01F0 */ sb     $t0, 0x3D($s1)
/* 01F4 */ lw     $v0, 0x30($s0)
.L1F8:
/* 01F8 */ beql   $v0, $zero, .L224
/* 01FC */ lbu    $t4, 0xAF($s0)
/* 0200 */ lh     $t1, 0x46($v0)
/* 0204 */ addiu  $at, $zero, 0x418
/* 0208 */ bnel   $t1, $at, .L224
/* 020C */ lbu    $t4, 0xAF($s0)
/* 0210 */ lbu    $t2, 0xAF($s0)
/* 0214 */ ori    $t3, $t2, 0x8
/* 0218 */ b      .L22C
/* 021C */ sb     $t3, 0xAF($s0)
/* 0220 */ lbu    $t4, 0xAF($s0)
.L224:
/* 0224 */ andi   $t5, $t4, 0xFFF7
/* 0228 */ sb     $t5, 0xAF($s0)
.L22C:
/* 022C */ lw     $t9, GOT_trackFindBlock($gp)
/* 0230 */ lwc1   $f12, 0x18($s0)
/* 0234 */ lwc1   $f14, 0x1C($s0)
/* 0238 */ jalr   $t9
/* 023C */ lw     $a2, 0x20($s0)
/* 0240 */ addiu  $at, $zero, -0x1
/* 0244 */ beq    $v0, $at, .L6A4
/* 0248 */ lw     $gp, 0x28($sp)
/* 024C */ lbu    $v0, 0x13($s1)
/* 0250 */ beqz   $v0, .L52C
/* 0254 */ nop
/* 0258 */ lw     $t6, GOT_D_8008C950($gp)
/* 025C */ lui    $at, 0x3F00
/* 0260 */ mtc1   $at, $f2
/* 0264 */ lbu    $t6, 0x0($t6)
/* 0268 */ lui    $at, 0x4F80
/* 026C */ lwc1   $f4, 0x2C($s1)
/* 0270 */ addu   $t7, $v0, $t6
/* 0274 */ andi   $t8, $t7, 0xFF
/* 0278 */ mtc1   $t8, $f6
/* 027C */ sb     $t7, 0x13($s1)
/* 0280 */ bgez   $t8, .L294
/* 0284 */ cvt.s.w $f8, $f6
/* 0288 */ mtc1   $at, $f10
/* 028C */ nop
/* 0290 */ add.s  $f8, $f8, $f10
.L294:
/* 0294 */ mul.s  $f16, $f4, $f8
/* 0298 */ lui    $at, 0x3F80
/* 029C */ mtc1   $at, $f18
/* 02A0 */ or     $a0, $s0, $zero
/* 02A4 */ add.s  $f0, $f16, $f18
/* 02A8 */ neg.s  $f10, $f0
/* 02AC */ trunc.w.s $f6, $f0
/* 02B0 */ mul.s  $f4, $f10, $f2
/* 02B4 */ swc1   $f0, 0x24($s1)
/* 02B8 */ lw     $t9, GOT_objSetHitCylinder($gp)
/* 02BC */ mul.s  $f16, $f0, $f2
/* 02C0 */ mfc1   $a1, $f6
/* 02C4 */ nop
/* 02C8 */ sll    $t0, $a1, 16
/* 02CC */ sra    $a1, $t0, 16
/* 02D0 */ trunc.w.s $f8, $f4
/* 02D4 */ trunc.w.s $f18, $f16
/* 02D8 */ mfc1   $a2, $f8
/* 02DC */ mfc1   $a3, $f18
/* 02E0 */ sll    $t3, $a2, 16
/* 02E4 */ sra    $a2, $t3, 16
/* 02E8 */ sll    $t6, $a3, 16
/* 02EC */ jalr   $t9
/* 02F0 */ sra    $a3, $t6, 16
/* 02F4 */ lw     $gp, 0x28($sp)
/* 02F8 */ addiu  $t8, $zero, -0x1
/* 02FC */ sw     $t8, 0x10($sp)
/* 0300 */ lw     $t9, GOT_gDLL_partfx($gp)
/* 0304 */ sw     $zero, 0x14($sp)
/* 0308 */ or     $a0, $s0, $zero
/* 030C */ lw     $t9, 0x0($t9)
/* 0310 */ addiu  $a1, $zero, 0x353
/* 0314 */ or     $a2, $zero, $zero
/* 0318 */ lw     $t0, 0x0($t9)
/* 031C */ or     $a3, $zero, $zero
/* 0320 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x28($sp)
/* 0330 */ addiu  $t1, $zero, -0x1
/* 0334 */ sw     $t1, 0x10($sp)
/* 0338 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 033C */ sw     $zero, 0x14($sp)
/* 0340 */ or     $a0, $s0, $zero
/* 0344 */ lw     $t2, 0x0($t2)
/* 0348 */ addiu  $a1, $zero, 0x353
/* 034C */ or     $a2, $zero, $zero
/* 0350 */ lw     $t3, 0x0($t2)
/* 0354 */ or     $a3, $zero, $zero
/* 0358 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x28($sp)
/* 0368 */ addiu  $t4, $zero, -0x1
/* 036C */ sw     $t4, 0x10($sp)
/* 0370 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0374 */ sw     $zero, 0x14($sp)
/* 0378 */ or     $a0, $s0, $zero
/* 037C */ lw     $t5, 0x0($t5)
/* 0380 */ addiu  $a1, $zero, 0x353
/* 0384 */ or     $a2, $zero, $zero
/* 0388 */ lw     $t6, 0x0($t5)
/* 038C */ or     $a3, $zero, $zero
/* 0390 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lbu    $t7, 0x13($s1)
/* 03A0 */ lw     $gp, 0x28($sp)
/* 03A4 */ slti   $at, $t7, 0x15
/* 03A8 */ bnel   $at, $zero, .L6A8
/* 03AC */ lw     $ra, 0x2C($sp)
/* 03B0 */ lbu    $t8, 0x3E($s1)
/* 03B4 */ lw     $t1, GOT_D_8008CA24($gp)
/* 03B8 */ addiu  $a0, $zero, 0x1A
/* 03BC */ andi   $t0, $t8, 0xFF7F
/* 03C0 */ sb     $t0, 0x3E($s1)
/* 03C4 */ lw     $t1, 0x4($t1)
/* 03C8 */ or     $a1, $s0, $zero
/* 03CC */ lw     $t2, 0x0($t1)
/* 03D0 */ lw     $t9, 0x20($t2)
/* 03D4 */ jalr   $t9
/* 03D8 */ nop
/* 03DC */ lw     $gp, 0x28($sp)
/* 03E0 */ addiu  $a0, $zero, -0x1E
/* 03E4 */ addiu  $a1, $zero, 0x1E
/* 03E8 */ lw     $t9, GOT_mathRnd($gp)
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ lw     $gp, 0x28($sp)
/* 03F8 */ mtc1   $v0, $f6
/* 03FC */ lwc1   $f16, 0xC($s0)
/* 0400 */ lw     $at, GOT_ro($gp)
/* 0404 */ cvt.s.w $f10, $f6
/* 0408 */ addiu  $a0, $zero, -0x1E
/* 040C */ lwc1   $f4, %lo(ro_E8)($at)
/* 0410 */ addiu  $a1, $zero, 0x1E
/* 0414 */ mul.s  $f8, $f10, $f4
/* 0418 */ add.s  $f18, $f16, $f8
/* 041C */ swc1   $f18, 0xC($s0)
/* 0420 */ lw     $t9, GOT_mathRnd($gp)
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x28($sp)
/* 0430 */ mtc1   $v0, $f6
/* 0434 */ lwc1   $f8, 0x14($s0)
/* 0438 */ lw     $at, GOT_ro($gp)
/* 043C */ cvt.s.w $f10, $f6
/* 0440 */ addiu  $a0, $s1, 0x18
/* 0444 */ lwc1   $f4, %lo(ro_EC)($at)
/* 0448 */ addiu  $a1, $zero, 0xC
/* 044C */ mul.s  $f16, $f10, $f4
/* 0450 */ add.s  $f18, $f8, $f16
/* 0454 */ swc1   $f18, 0x14($s0)
/* 0458 */ lw     $t9, GOT_bzero($gp)
/* 045C */ jalr   $t9
/* 0460 */ nop
/* 0464 */ lw     $gp, 0x28($sp)
/* 0468 */ addiu  $a0, $s0, 0x24
/* 046C */ addiu  $a1, $zero, 0xC
/* 0470 */ lw     $t9, GOT_bzero($gp)
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $t3, 0x3C($s1)
/* 0480 */ lw     $gp, 0x28($sp)
/* 0484 */ srl    $t4, $t3, 31
/* 0488 */ beqz   $t4, .L4F4
/* 048C */ nop
/* 0490 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0494 */ lwc1   $f6, 0x14($s0)
/* 0498 */ lw     $a0, 0x4C($s0)
/* 049C */ lb     $a1, 0xAC($s0)
/* 04A0 */ lw     $a2, 0xC($s0)
/* 04A4 */ lw     $a3, 0x10($s0)
/* 04A8 */ jalr   $t9
/* 04AC */ swc1   $f6, 0x10($sp)
/* 04B0 */ lw     $gp, 0x28($sp)
/* 04B4 */ addiu  $t5, $zero, 0x258
/* 04B8 */ sw     $t5, 0x14($s1)
/* 04BC */ lw     $t9, GOT_func_80026160($gp)
/* 04C0 */ or     $a0, $s0, $zero
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $gp, 0x28($sp)
/* 04D0 */ or     $a0, $s0, $zero
/* 04D4 */ addiu  $a1, $zero, 0x8
/* 04D8 */ lw     $t9, GOT_objSetHitCylinder($gp)
/* 04DC */ addiu  $a2, $zero, -0x2
/* 04E0 */ addiu  $a3, $zero, 0x19
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ b      .L6A4
/* 04F0 */ lw     $gp, 0x28($sp)
.L4F4:
/* 04F4 */ lw     $t9, GOT_objListRemove($gp)
/* 04F8 */ or     $a0, $s0, $zero
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lw     $gp, 0x28($sp)
/* 0508 */ or     $a0, $s0, $zero
/* 050C */ lw     $t9, GOT_func_800267A4($gp)
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ lh     $t6, 0x6($s0)
/* 051C */ lw     $gp, 0x28($sp)
/* 0520 */ ori    $t7, $t6, 0x4000
/* 0524 */ b      .L6A4
/* 0528 */ sh     $t7, 0x6($s0)
.L52C:
/* 052C */ lw     $t8, GOT_gDLL_carryable($gp)
/* 0530 */ or     $a0, $s0, $zero
/* 0534 */ or     $a1, $s1, $zero
/* 0538 */ lw     $t8, 0x0($t8)
/* 053C */ lw     $t0, 0x0($t8)
/* 0540 */ lw     $t9, 0x8($t0)  # gDLL_carryable[1]
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ bnez   $v0, .L5D4
/* 0550 */ lw     $gp, 0x28($sp)
/* 0554 */ lbu    $t1, 0x11($s1)
/* 0558 */ beql   $t1, $zero, .L57C
/* 055C */ sb     $zero, 0x11($s1)
/* 0560 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0564 */ or     $a0, $s0, $zero
/* 0568 */ addiu  $a1, $zero, 0x18
/* 056C */ jalr   $t9
/* 0570 */ nop
/* 0574 */ lw     $gp, 0x28($sp)
/* 0578 */ sb     $zero, 0x11($s1)
.L57C:
/* 057C */ lw     $t9, GOT_objHitsOn($gp)
/* 0580 */ or     $a0, $s0, $zero
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lbu    $t2, 0x3D($s1)
/* 0590 */ lw     $gp, 0x28($sp)
/* 0594 */ andi   $t3, $t2, 0x1
/* 0598 */ beqz   $t3, .L5B8
/* 059C */ nop
/* 05A0 */ lw     $t9, GOT_text($gp)
/* 05A4 */ or     $a0, $s0, $zero
/* 05A8 */ addiu  $t9, $t9, %lo(CFbarrel_updateFall)
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $gp, 0x28($sp)
.L5B8:
/* 05B8 */ lw     $t9, GOT_text($gp)
/* 05BC */ or     $a0, $s0, $zero
/* 05C0 */ addiu  $t9, $t9, %lo(CFbarrel_checkHits)
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ b      .L5F4
/* 05D0 */ lw     $gp, 0x28($sp)
.L5D4:
/* 05D4 */ lbu    $t4, 0x3D($s1)
/* 05D8 */ lbu    $t8, 0x3E($s1)
/* 05DC */ addiu  $t6, $zero, 0x1
/* 05E0 */ ori    $t5, $t4, 0x1
/* 05E4 */ ori    $t0, $t8, 0x40
/* 05E8 */ sb     $t5, 0x3D($s1)
/* 05EC */ sb     $t6, 0x11($s1)
/* 05F0 */ sb     $t0, 0x3E($s1)
.L5F4:
/* 05F4 */ lw     $t9, GOT_text($gp)
/* 05F8 */ or     $a0, $s0, $zero
/* 05FC */ addiu  $t9, $t9, %lo(CFbarrel_handleMessages)
/* 0600 */ jalr   $t9
/* 0604 */ nop
/* 0608 */ lhu    $t9, 0x3E($s1)
/* 060C */ lw     $gp, 0x28($sp)
/* 0610 */ srl    $t1, $t9, 15
/* 0614 */ beql   $t1, $zero, .L674
/* 0618 */ lw     $t1, 0x3C($s1)
/* 061C */ lbu    $t2, 0xAF($s0)
/* 0620 */ ori    $t3, $t2, 0x8
/* 0624 */ sb     $t3, 0xAF($s0)
/* 0628 */ lw     $t4, 0x3C($s1)
/* 062C */ sll    $t6, $t4, 17
/* 0630 */ bgezl  $t6, .L674
/* 0634 */ lw     $t1, 0x3C($s1)
/* 0638 */ lh     $t8, 0x3E($s1)
/* 063C */ bgezl  $t8, .L674
/* 0640 */ lw     $t1, 0x3C($s1)
/* 0644 */ lwc1   $f10, 0x24($s0)
/* 0648 */ lbu    $t0, 0x3E($s1)
/* 064C */ mtc1   $zero, $f16
/* 0650 */ swc1   $f10, 0x18($s1)
/* 0654 */ lwc1   $f4, 0x28($s0)
/* 0658 */ andi   $t9, $t0, 0xFFBF
/* 065C */ swc1   $f4, 0x1C($s1)
/* 0660 */ lwc1   $f8, 0x2C($s0)
/* 0664 */ sb     $t9, 0x3E($s1)
/* 0668 */ swc1   $f16, 0x1C($s1)
/* 066C */ swc1   $f8, 0x20($s1)
/* 0670 */ lw     $t1, 0x3C($s1)
.L674:
/* 0674 */ srl    $t2, $t1, 31
/* 0678 */ beql   $t2, $zero, .L6A8
/* 067C */ lw     $ra, 0x2C($sp)
/* 0680 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0684 */ lwc1   $f18, 0x14($s0)
/* 0688 */ lw     $a0, 0x4C($s0)
/* 068C */ lb     $a1, 0xAC($s0)
/* 0690 */ lw     $a2, 0xC($s0)
/* 0694 */ lw     $a3, 0x10($s0)
/* 0698 */ jalr   $t9
/* 069C */ swc1   $f18, 0x10($sp)
/* 06A0 */ lw     $gp, 0x28($sp)
.L6A4:
/* 06A4 */ lw     $ra, 0x2C($sp)
.L6A8:
/* 06A8 */ lw     $s0, 0x20($sp)
/* 06AC */ lw     $s1, 0x24($sp)
/* 06B0 */ jr     $ra
/* 06B4 */ addiu  $sp, $sp, 0x30

# export 2
glabel CFbarrel_update
/* 06B8 */ lui    $gp, 0x0
/* 06BC */ ori    $gp, $gp, 0x0
/* 06C0 */ nop
/* 06C4 */ addiu  $sp, $sp, -0xA0
/* 06C8 */ sw     $s0, 0x2C($sp)
/* 06CC */ or     $s0, $a0, $zero
/* 06D0 */ sw     $ra, 0x34($sp)
/* 06D4 */ sw     $gp, 0x30($sp)
/* 06D8 */ lw     $v1, 0xB8($s0)
/* 06DC */ lbu    $t6, 0x13($v1)
/* 06E0 */ bnel   $t6, $zero, .L91C
/* 06E4 */ lw     $ra, 0x34($sp)
/* 06E8 */ lw     $t7, 0x14($v1)
/* 06EC */ bnel   $t7, $zero, .L91C
/* 06F0 */ lw     $ra, 0x34($sp)
/* 06F4 */ lw     $a1, 0xC($v1)
/* 06F8 */ beql   $a1, $zero, .L724
/* 06FC */ lhu    $t8, 0x3E($v1)
/* 0700 */ lw     $t9, GOT_objSetCarrier($gp)
/* 0704 */ or     $a0, $s0, $zero
/* 0708 */ addiu  $a2, $zero, 0x1
/* 070C */ jalr   $t9
/* 0710 */ sw     $v1, 0x9C($sp)
/* 0714 */ lw     $v1, 0x9C($sp)
/* 0718 */ lw     $gp, 0x30($sp)
/* 071C */ sw     $zero, 0xC($v1)
/* 0720 */ lhu    $t8, 0x3E($v1)
.L724:
/* 0724 */ srl    $t9, $t8, 15
/* 0728 */ beql   $t9, $zero, .L830
/* 072C */ lbu    $t2, 0x11($v1)
/* 0730 */ lw     $t9, GOT_func_80060B20($gp)
/* 0734 */ lw     $a0, GOT_ro($gp)
/* 0738 */ sw     $v1, 0x9C($sp)
/* 073C */ jalr   $t9
/* 0740 */ addiu  $a0, $a0, %lo(ro_28)
/* 0744 */ lwc1   $f4, 0xC($s0)
/* 0748 */ lwc1   $f6, 0x80($s0)
/* 074C */ lui    $at, 0x3F00
/* 0750 */ mtc1   $at, $f12
/* 0754 */ sub.s  $f8, $f4, $f6
/* 0758 */ lw     $gp, 0x30($sp)
/* 075C */ lui    $at, 0x3F80
/* 0760 */ lw     $v1, 0x9C($sp)
/* 0764 */ swc1   $f8, 0x90($sp)
/* 0768 */ lwc1   $f16, 0x84($s0)
/* 076C */ lwc1   $f10, 0x10($s0)
/* 0770 */ mtc1   $zero, $f2
/* 0774 */ sub.s  $f18, $f10, $f16
/* 0778 */ mtc1   $at, $f10
/* 077C */ lw     $at, GOT_D_8008C958($gp)
/* 0780 */ swc1   $f18, 0x94($sp)
/* 0784 */ lwc1   $f16, 0x0($at)
/* 0788 */ lwc1   $f6, 0x88($s0)
/* 078C */ lwc1   $f4, 0x14($s0)
/* 0790 */ div.s  $f18, $f10, $f16
/* 0794 */ lw     $at, GOT_ro($gp)
/* 0798 */ lwc1   $f10, 0x94($sp)
/* 079C */ sub.s  $f8, $f4, $f6
/* 07A0 */ lwc1   $f4, %lo(ro_F0)($at)
/* 07A4 */ lwc1   $f6, 0x90($sp)
/* 07A8 */ swc1   $f8, 0x98($sp)
/* 07AC */ mul.s  $f0, $f4, $f18
/* 07B0 */ lwc1   $f4, 0x98($sp)
/* 07B4 */ mul.s  $f8, $f6, $f0
/* 07B8 */ nop
/* 07BC */ mul.s  $f16, $f10, $f0
/* 07C0 */ nop
/* 07C4 */ mul.s  $f18, $f4, $f0
/* 07C8 */ swc1   $f8, 0x90($sp)
/* 07CC */ swc1   $f16, 0x94($sp)
/* 07D0 */ swc1   $f18, 0x98($sp)
/* 07D4 */ lwc1   $f6, 0x18($v1)
/* 07D8 */ lwc1   $f16, 0x1C($v1)
/* 07DC */ add.s  $f10, $f6, $f8
/* 07E0 */ lwc1   $f6, 0x20($v1)
/* 07E4 */ swc1   $f10, 0x18($v1)
/* 07E8 */ lwc1   $f4, 0x94($sp)
/* 07EC */ add.s  $f18, $f16, $f4
/* 07F0 */ swc1   $f18, 0x1C($v1)
/* 07F4 */ lwc1   $f8, 0x98($sp)
/* 07F8 */ add.s  $f10, $f6, $f8
/* 07FC */ swc1   $f10, 0x20($v1)
/* 0800 */ swc1   $f2, 0x94($sp)
/* 0804 */ lwc1   $f16, 0x18($v1)
/* 0808 */ lwc1   $f18, 0x20($v1)
/* 080C */ lbu    $t0, 0x3D($v1)
/* 0810 */ mul.s  $f4, $f16, $f12
/* 0814 */ swc1   $f2, 0x1C($v1)
/* 0818 */ ori    $t1, $t0, 0x1
/* 081C */ mul.s  $f6, $f18, $f12
/* 0820 */ sb     $t1, 0x3D($v1)
/* 0824 */ swc1   $f4, 0x18($v1)
/* 0828 */ swc1   $f6, 0x20($v1)
/* 082C */ lbu    $t2, 0x11($v1)
.L830:
/* 0830 */ addiu  $a0, $s0, 0x80
/* 0834 */ addiu  $a1, $s0, 0xC
/* 0838 */ bnez   $t2, .L900
/* 083C */ lui    $a2, 0x4080
/* 0840 */ lw     $t9, GOT_hitLinesMove($gp)
/* 0844 */ addiu  $t3, $sp, 0x3C
/* 0848 */ addiu  $t4, $zero, 0x8
/* 084C */ addiu  $t5, $zero, -0x1
/* 0850 */ addiu  $t6, $zero, 0xFF
/* 0854 */ sw     $t6, 0x20($sp)
/* 0858 */ sw     $t5, 0x1C($sp)
/* 085C */ sw     $t4, 0x18($sp)
/* 0860 */ sw     $t3, 0x10($sp)
/* 0864 */ addiu  $a3, $zero, 0x1
/* 0868 */ sw     $s0, 0x14($sp)
/* 086C */ sw     $zero, 0x24($sp)
/* 0870 */ jalr   $t9
/* 0874 */ sw     $v1, 0x9C($sp)
/* 0878 */ lw     $gp, 0x30($sp)
/* 087C */ beqz   $v0, .L900
/* 0880 */ lw     $v1, 0x9C($sp)
/* 0884 */ lh     $t8, 0x3E($v1)
/* 0888 */ bgez   $t8, .L8C0
/* 088C */ nop
/* 0890 */ lb     $t9, 0x8D($sp)
/* 0894 */ addiu  $at, $zero, 0x3
/* 0898 */ bne    $t9, $at, .L8C0
/* 089C */ nop
/* 08A0 */ lw     $t9, GOT_text($gp)
/* 08A4 */ or     $a0, $s0, $zero
/* 08A8 */ or     $a1, $zero, $zero
/* 08AC */ addiu  $t9, $t9, %lo(CFbarrel_setHeld)
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ b      .L900
/* 08BC */ lw     $gp, 0x30($sp)
.L8C0:
/* 08C0 */ lw     $at, GOT_ro($gp)
/* 08C4 */ lwc1   $f8, 0x24($s0)
/* 08C8 */ lwc1   $f16, 0x2C($s0)
/* 08CC */ lwc1   $f0, %lo(ro_F4)($at)
/* 08D0 */ mul.s  $f10, $f8, $f0
/* 08D4 */ nop
/* 08D8 */ mul.s  $f4, $f16, $f0
/* 08DC */ swc1   $f10, 0x24($s0)
/* 08E0 */ swc1   $f4, 0x2C($s0)
/* 08E4 */ lwc1   $f18, 0x18($v1)
/* 08E8 */ lwc1   $f8, 0x20($v1)
/* 08EC */ mul.s  $f6, $f18, $f0
/* 08F0 */ nop
/* 08F4 */ mul.s  $f10, $f8, $f0
/* 08F8 */ swc1   $f6, 0x18($v1)
/* 08FC */ swc1   $f10, 0x20($v1)
.L900:
/* 0900 */ lwc1   $f16, 0xC($s0)
/* 0904 */ lwc1   $f4, 0x10($s0)
/* 0908 */ lwc1   $f18, 0x14($s0)
/* 090C */ swc1   $f16, 0x80($s0)
/* 0910 */ swc1   $f4, 0x84($s0)
/* 0914 */ swc1   $f18, 0x88($s0)
/* 0918 */ lw     $ra, 0x34($sp)
.L91C:
/* 091C */ lw     $s0, 0x2C($sp)
/* 0920 */ addiu  $sp, $sp, 0xA0
/* 0924 */ jr     $ra
/* 0928 */ nop

# export 3
glabel CFbarrel_print
/* 092C */ lui    $gp, 0x0
/* 0930 */ ori    $gp, $gp, 0x0
/* 0934 */ nop
/* 0938 */ addiu  $sp, $sp, -0x28
/* 093C */ sw     $ra, 0x24($sp)
/* 0940 */ sw     $gp, 0x20($sp)
/* 0944 */ sw     $a1, 0x2C($sp)
/* 0948 */ sw     $a2, 0x30($sp)
/* 094C */ sw     $a3, 0x34($sp)
/* 0950 */ lw     $v0, 0xB8($a0)
/* 0954 */ lbu    $t6, 0x13($v0)
/* 0958 */ bnel   $t6, $zero, .L9D0
/* 095C */ lw     $ra, 0x24($sp)
/* 0960 */ lbu    $t7, 0x11($v0)
/* 0964 */ beqz   $t7, .L974
/* 0968 */ nop
/* 096C */ sh     $zero, 0x4($a0)
/* 0970 */ sh     $zero, 0x2($a0)
.L974:
/* 0974 */ lw     $t8, GOT_gDLL_carryable($gp)
/* 0978 */ sw     $a0, 0x28($sp)
/* 097C */ lb     $a1, 0x3F($sp)
/* 0980 */ lw     $t8, 0x0($t8)
/* 0984 */ lw     $t9, 0x0($t8)
/* 0988 */ lw     $t9, 0xC($t9)  # gDLL_carryable[2]
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $gp, 0x20($sp)
/* 0998 */ beqz   $v0, .L9CC
/* 099C */ lw     $a0, 0x28($sp)
/* 09A0 */ lw     $t9, GOT_objDrawModel($gp)
/* 09A4 */ lui    $at, 0x3F80
/* 09A8 */ mtc1   $at, $f4
/* 09AC */ lw     $t0, 0x38($sp)
/* 09B0 */ lw     $a1, 0x2C($sp)
/* 09B4 */ lw     $a2, 0x30($sp)
/* 09B8 */ lw     $a3, 0x34($sp)
/* 09BC */ sw     $t0, 0x10($sp)
/* 09C0 */ jalr   $t9
/* 09C4 */ swc1   $f4, 0x14($sp)
/* 09C8 */ lw     $gp, 0x20($sp)
.L9CC:
/* 09CC */ lw     $ra, 0x24($sp)
.L9D0:
/* 09D0 */ addiu  $sp, $sp, 0x28
/* 09D4 */ jr     $ra
/* 09D8 */ nop

# export 4
glabel CFbarrel_free
/* 09DC */ lui    $gp, 0x0
/* 09E0 */ ori    $gp, $gp, 0x0
/* 09E4 */ nop
/* 09E8 */ addiu  $sp, $sp, -0x28
/* 09EC */ sw     $s0, 0x14($sp)
/* 09F0 */ or     $s0, $a0, $zero
/* 09F4 */ sw     $ra, 0x1C($sp)
/* 09F8 */ sw     $gp, 0x18($sp)
/* 09FC */ sw     $a1, 0x2C($sp)
/* 0A00 */ lw     $t7, GOT_gDLL_carryable($gp)
/* 0A04 */ lw     $t6, 0xB8($s0)
/* 0A08 */ or     $a0, $s0, $zero
/* 0A0C */ lw     $t7, 0x0($t7)
/* 0A10 */ sw     $t6, 0x24($sp)
/* 0A14 */ lw     $t8, 0x0($t7)
/* 0A18 */ lw     $t9, 0x10($t8)  # gDLL_carryable[3]
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lw     $gp, 0x18($sp)
/* 0A28 */ or     $a0, $s0, $zero
/* 0A2C */ addiu  $a1, $zero, 0x1B
/* 0A30 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ lw     $gp, 0x18($sp)
/* 0A40 */ or     $a0, $s0, $zero
/* 0A44 */ addiu  $a1, $zero, 0x18
/* 0A48 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $t0, 0x24($sp)
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ lbu    $t1, 0x13($t0)
/* 0A60 */ beqz   $t1, .LA88
/* 0A64 */ nop
/* 0A68 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0A6C */ or     $a0, $s0, $zero
/* 0A70 */ lw     $t2, 0x0($t2)
/* 0A74 */ lw     $t3, 0x0($t2)
/* 0A78 */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ lw     $gp, 0x18($sp)
.LA88:
/* 0A88 */ lw     $t9, GOT_func_80014A80($gp)
/* 0A8C */ addiu  $a0, $zero, 0x35
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ lw     $gp, 0x18($sp)
/* 0A9C */ lw     $ra, 0x1C($sp)
/* 0AA0 */ lw     $s0, 0x14($sp)
/* 0AA4 */ addiu  $sp, $sp, 0x28
/* 0AA8 */ jr     $ra
/* 0AAC */ nop

# export 5
glabel CFbarrel_getModelFlags
/* 0AB0 */ sw     $a0, 0x0($sp)
/* 0AB4 */ or     $v0, $zero, $zero
/* 0AB8 */ jr     $ra
/* 0ABC */ nop

# export 6
glabel CFbarrel_getStateSize
/* 0AC0 */ sw     $a0, 0x0($sp)
/* 0AC4 */ sw     $a1, 0x4($sp)
/* 0AC8 */ addiu  $v0, $zero, 0x40
/* 0ACC */ jr     $ra
/* 0AD0 */ nop

# Four height probes around the barrel; gravity while in the air, stops and snaps to the floor on contact.
glabel CFbarrel_updateFall
/* 0AD4 */ lui    $gp, 0x0
/* 0AD8 */ ori    $gp, $gp, 0x0
/* 0ADC */ nop
/* 0AE0 */ addiu  $sp, $sp, -0xF0
/* 0AE4 */ sw     $s1, 0x54($sp)
/* 0AE8 */ or     $s1, $a0, $zero
/* 0AEC */ sw     $ra, 0x6C($sp)
/* 0AF0 */ sw     $gp, 0x68($sp)
/* 0AF4 */ sw     $s5, 0x64($sp)
/* 0AF8 */ sw     $s4, 0x60($sp)
/* 0AFC */ sw     $s3, 0x5C($sp)
/* 0B00 */ sw     $s2, 0x58($sp)
/* 0B04 */ sw     $s0, 0x50($sp)
/* 0B08 */ sdc1   $f28, 0x48($sp)
/* 0B0C */ sdc1   $f26, 0x40($sp)
/* 0B10 */ sdc1   $f24, 0x38($sp)
/* 0B14 */ sdc1   $f22, 0x30($sp)
/* 0B18 */ sdc1   $f20, 0x28($sp)
/* 0B1C */ lw     $t7, GOT_data($gp)
/* 0B20 */ lw     $s5, 0xB8($s1)
/* 0B24 */ addiu  $t6, $sp, 0x98
/* 0B28 */ addiu  $t7, $t7, %lo(data_4)
/* 0B2C */ lw     $at, 0x0($t7)
/* 0B30 */ lw     $t0, 0x4($t7)
/* 0B34 */ lw     $t2, GOT_data($gp)
/* 0B38 */ sw     $at, 0x0($t6)
/* 0B3C */ sw     $t0, 0x4($t6)
/* 0B40 */ lw     $t0, 0xC($t7)
/* 0B44 */ lw     $at, 0x8($t7)
/* 0B48 */ addiu  $t2, $t2, %lo(data_14)
/* 0B4C */ sw     $t0, 0xC($t6)
/* 0B50 */ sw     $at, 0x8($t6)
/* 0B54 */ lw     $at, 0x0($t2)
/* 0B58 */ lw     $t5, 0x4($t2)
/* 0B5C */ addiu  $t1, $sp, 0x90
/* 0B60 */ sw     $at, 0x0($t1)
/* 0B64 */ lw     $at, GOT_ro($gp)
/* 0B68 */ sw     $t5, 0x4($t1)
/* 0B6C */ sh     $zero, 0x0($s1)
/* 0B70 */ lwc1   $f0, 0x1C($s5)
/* 0B74 */ lwc1   $f4, %lo(ro_F8)($at)
/* 0B78 */ or     $s2, $zero, $zero
/* 0B7C */ or     $s4, $zero, $zero
/* 0B80 */ c.lt.s $f4, $f0
/* 0B84 */ lui    $at, 0x4120
/* 0B88 */ or     $s3, $zero, $zero
/* 0B8C */ bc1fl  .LC2C
/* 0B90 */ mtc1   $zero, $f22
/* 0B94 */ lw     $at, GOT_ro($gp)
/* 0B98 */ lw     $v0, GOT_D_8008C958($gp)
/* 0B9C */ lwc1   $f10, 0x18($s5)
/* 0BA0 */ lwc1   $f6, %lo(ro_FC)($at)
/* 0BA4 */ or     $a0, $s1, $zero
/* 0BA8 */ sub.s  $f8, $f0, $f6
/* 0BAC */ swc1   $f8, 0x1C($s5)
/* 0BB0 */ lwc1   $f16, 0x0($v0)
/* 0BB4 */ mul.s  $f18, $f10, $f16
/* 0BB8 */ swc1   $f18, 0x24($s1)
/* 0BBC */ lwc1   $f4, 0x1C($s5)
/* 0BC0 */ lwc1   $f6, 0x0($v0)
/* 0BC4 */ lw     $a1, 0x24($s1)
/* 0BC8 */ mul.s  $f8, $f4, $f6
/* 0BCC */ swc1   $f8, 0x28($s1)
/* 0BD0 */ lwc1   $f10, 0x20($s5)
/* 0BD4 */ lwc1   $f16, 0x0($v0)
/* 0BD8 */ lw     $a2, 0x28($s1)
/* 0BDC */ mul.s  $f18, $f10, $f16
/* 0BE0 */ swc1   $f18, 0x2C($s1)
/* 0BE4 */ lw     $t9, GOT_objMove($gp)
/* 0BE8 */ lw     $a3, 0x2C($s1)
/* 0BEC */ jalr   $t9
/* 0BF0 */ nop
/* 0BF4 */ lh     $t9, 0x4($s1)
/* 0BF8 */ lui    $at, 0x43FA
/* 0BFC */ mtc1   $at, $f6
/* 0C00 */ lwc1   $f4, 0x1C($s5)
/* 0C04 */ mtc1   $t9, $f10
/* 0C08 */ lw     $gp, 0x68($sp)
/* 0C0C */ mul.s  $f8, $f4, $f6
/* 0C10 */ cvt.s.w $f16, $f10
/* 0C14 */ add.s  $f18, $f16, $f8
/* 0C18 */ trunc.w.s $f4, $f18
/* 0C1C */ mfc1   $t6, $f4
/* 0C20 */ b      .L11DC
/* 0C24 */ sh     $t6, 0x4($s1)
/* 0C28 */ mtc1   $zero, $f22
.LC2C:
/* 0C2C */ mtc1   $at, $f28
/* 0C30 */ lui    $at, 0xC1A0
/* 0C34 */ mtc1   $at, $f26
/* 0C38 */ mtc1   $zero, $f24
/* 0C3C */ lw     $s0, 0xC8($sp)
/* 0C40 */ swc1   $f22, 0xAC($sp)
.LC44:
/* 0C44 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0C48 */ sll    $a0, $s2, 16
/* 0C4C */ sra    $t7, $a0, 16
/* 0C50 */ jalr   $t9
/* 0C54 */ or     $a0, $t7, $zero
/* 0C58 */ lw     $gp, 0x68($sp)
/* 0C5C */ mov.s  $f20, $f0
/* 0C60 */ lh     $a0, 0x4($s1)
/* 0C64 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0C68 */ jalr   $t9
/* 0C6C */ nop
/* 0C70 */ mul.s  $f6, $f28, $f20
/* 0C74 */ lw     $gp, 0x68($sp)
/* 0C78 */ sll    $a0, $s2, 16
/* 0C7C */ sra    $t0, $a0, 16
/* 0C80 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0C84 */ or     $a0, $t0, $zero
/* 0C88 */ mul.s  $f10, $f0, $f6
/* 0C8C */ jalr   $t9
/* 0C90 */ swc1   $f10, 0xB8($sp)
/* 0C94 */ lw     $gp, 0x68($sp)
/* 0C98 */ mov.s  $f20, $f0
/* 0C9C */ lh     $a0, 0x2($s1)
/* 0CA0 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0CA4 */ jalr   $t9
/* 0CA8 */ nop
/* 0CAC */ mul.s  $f16, $f28, $f20
/* 0CB0 */ lw     $gp, 0x68($sp)
/* 0CB4 */ sll    $a0, $s2, 16
/* 0CB8 */ sra    $t4, $a0, 16
/* 0CBC */ lw     $t9, GOT_sinCosF_A($gp)
/* 0CC0 */ or     $a0, $t4, $zero
/* 0CC4 */ mul.s  $f8, $f0, $f16
/* 0CC8 */ jalr   $t9
/* 0CCC */ swc1   $f8, 0xB0($sp)
/* 0CD0 */ lw     $gp, 0x68($sp)
/* 0CD4 */ swc1   $f0, 0x80($sp)
/* 0CD8 */ lh     $a0, 0x4($s1)
/* 0CDC */ lw     $t9, GOT_sinCosF_A($gp)
/* 0CE0 */ jalr   $t9
/* 0CE4 */ nop
/* 0CE8 */ lw     $gp, 0x68($sp)
/* 0CEC */ swc1   $f0, 0x84($sp)
/* 0CF0 */ lh     $a0, 0x2($s1)
/* 0CF4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0CF8 */ jalr   $t9
/* 0CFC */ nop
/* 0D00 */ lw     $gp, 0x68($sp)
/* 0D04 */ sll    $a0, $s2, 16
/* 0D08 */ sra    $t3, $a0, 16
/* 0D0C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0D10 */ or     $a0, $t3, $zero
/* 0D14 */ mov.s  $f20, $f0
/* 0D18 */ jalr   $t9
/* 0D1C */ nop
/* 0D20 */ mul.s  $f18, $f28, $f20
/* 0D24 */ lwc1   $f16, 0x84($sp)
/* 0D28 */ lwc1   $f14, 0xC($s1)
/* 0D2C */ lwc1   $f12, 0xB8($sp)
/* 0D30 */ mul.s  $f16, $f28, $f16
/* 0D34 */ lwc1   $f10, 0x80($sp)
/* 0D38 */ add.s  $f12, $f14, $f12
/* 0D3C */ mul.s  $f18, $f0, $f18
/* 0D40 */ lw     $gp, 0x68($sp)
/* 0D44 */ lwc1   $f14, 0x10($s1)
/* 0D48 */ lwc1   $f8, 0x14($s1)
/* 0D4C */ mul.s  $f10, $f16, $f10
/* 0D50 */ lwc1   $f16, 0xB0($sp)
/* 0D54 */ mfc1   $a1, $f12
/* 0D58 */ addiu  $s2, $s2, 0x3FD2
/* 0D5C */ addiu  $t9, $zero, 0x1
/* 0D60 */ add.s  $f16, $f8, $f16
/* 0D64 */ sll    $t1, $s2, 16
/* 0D68 */ sw     $t9, 0x18($sp)
/* 0D6C */ add.s  $f10, $f18, $f10
/* 0D70 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0D74 */ mfc1   $a3, $f16
/* 0D78 */ addiu  $t5, $sp, 0xA8
/* 0D7C */ add.s  $f10, $f14, $f10
/* 0D80 */ sra    $s2, $t1, 16
/* 0D84 */ or     $a0, $s1, $zero
/* 0D88 */ sw     $t5, 0x10($sp)
/* 0D8C */ mfc1   $a2, $f10
/* 0D90 */ jalr   $t9
/* 0D94 */ sw     $zero, 0x14($sp)
/* 0D98 */ lw     $gp, 0x68($sp)
/* 0D9C */ beqz   $v0, .L1084
/* 0DA0 */ or     $a3, $v0, $zero
/* 0DA4 */ lw     $at, GOT_ro($gp)
/* 0DA8 */ or     $v1, $zero, $zero
/* 0DAC */ blez   $v0, .L1030
/* 0DB0 */ lwc1   $f12, %lo(ro_100)($at)
/* 0DB4 */ andi   $a2, $v0, 0x3
/* 0DB8 */ beqz   $a2, .LE54
/* 0DBC */ or     $a1, $a2, $zero
/* 0DC0 */ lw     $t8, 0xA8($sp)
/* 0DC4 */ sll    $t6, $zero, 2
/* 0DC8 */ lwc1   $f14, 0x10($s1)
/* 0DCC */ addu   $a0, $t8, $t6
.LDD0:
/* 0DD0 */ lw     $t7, 0x0($a0)
/* 0DD4 */ lwc1   $f16, 0x0($t7)
/* 0DD8 */ sub.s  $f2, $f14, $f16
/* 0DDC */ c.lt.s $f22, $f2
/* 0DE0 */ nop
/* 0DE4 */ bc1fl  .LE1C
/* 0DE8 */ c.le.s $f2, $f22
/* 0DEC */ c.le.s $f24, $f12
/* 0DF0 */ nop
/* 0DF4 */ bc1fl  .LE08
/* 0DF8 */ neg.s  $f20, $f12
/* 0DFC */ b      .LE08
/* 0E00 */ mov.s  $f20, $f12
/* 0E04 */ neg.s  $f20, $f12
.LE08:
/* 0E08 */ c.lt.s $f2, $f20
/* 0E0C */ nop
/* 0E10 */ bc1tl  .LE3C
/* 0E14 */ mov.s  $f12, $f2
/* 0E18 */ c.le.s $f2, $f22
.LE1C:
/* 0E1C */ nop
/* 0E20 */ bc1fl  .LE44
/* 0E24 */ addiu  $v1, $v1, 0x1
/* 0E28 */ c.lt.s $f26, $f2
/* 0E2C */ nop
/* 0E30 */ bc1fl  .LE44
/* 0E34 */ addiu  $v1, $v1, 0x1
/* 0E38 */ mov.s  $f12, $f2
.LE3C:
/* 0E3C */ or     $s0, $v1, $zero
/* 0E40 */ addiu  $v1, $v1, 0x1
.LE44:
/* 0E44 */ bne    $a1, $v1, .LDD0
/* 0E48 */ addiu  $a0, $a0, 0x4
/* 0E4C */ beql   $v1, $v0, .L1034
/* 0E50 */ c.le.s $f12, $f22
.LE54:
/* 0E54 */ lw     $t0, 0xA8($sp)
/* 0E58 */ sll    $t4, $v1, 2
/* 0E5C */ lwc1   $f14, 0x10($s1)
/* 0E60 */ addu   $a0, $t0, $t4
.LE64:
/* 0E64 */ lw     $t3, 0x0($a0)
/* 0E68 */ lwc1   $f10, 0x0($t3)
/* 0E6C */ sub.s  $f2, $f14, $f10
/* 0E70 */ c.lt.s $f22, $f2
/* 0E74 */ nop
/* 0E78 */ bc1fl  .LEB0
/* 0E7C */ c.le.s $f2, $f22
/* 0E80 */ c.le.s $f24, $f12
/* 0E84 */ nop
/* 0E88 */ bc1fl  .LE9C
/* 0E8C */ neg.s  $f20, $f12
/* 0E90 */ b      .LE9C
/* 0E94 */ mov.s  $f20, $f12
/* 0E98 */ neg.s  $f20, $f12
.LE9C:
/* 0E9C */ c.lt.s $f2, $f20
/* 0EA0 */ nop
/* 0EA4 */ bc1tl  .LED0
/* 0EA8 */ mov.s  $f12, $f2
/* 0EAC */ c.le.s $f2, $f22
.LEB0:
/* 0EB0 */ nop
/* 0EB4 */ bc1fl  .LED8
/* 0EB8 */ lw     $t1, 0x4($a0)
/* 0EBC */ c.lt.s $f26, $f2
/* 0EC0 */ nop
/* 0EC4 */ bc1fl  .LED8
/* 0EC8 */ lw     $t1, 0x4($a0)
/* 0ECC */ mov.s  $f12, $f2
.LED0:
/* 0ED0 */ or     $s0, $v1, $zero
/* 0ED4 */ lw     $t1, 0x4($a0)
.LED8:
/* 0ED8 */ lwc1   $f8, 0x0($t1)
/* 0EDC */ sub.s  $f0, $f14, $f8
/* 0EE0 */ c.lt.s $f22, $f0
/* 0EE4 */ nop
/* 0EE8 */ bc1fl  .LF20
/* 0EEC */ c.le.s $f0, $f22
/* 0EF0 */ c.le.s $f24, $f12
/* 0EF4 */ nop
/* 0EF8 */ bc1fl  .LF0C
/* 0EFC */ neg.s  $f20, $f12
/* 0F00 */ b      .LF0C
/* 0F04 */ mov.s  $f20, $f12
/* 0F08 */ neg.s  $f20, $f12
.LF0C:
/* 0F0C */ c.lt.s $f0, $f20
/* 0F10 */ nop
/* 0F14 */ bc1tl  .LF40
/* 0F18 */ mov.s  $f12, $f0
/* 0F1C */ c.le.s $f0, $f22
.LF20:
/* 0F20 */ nop
/* 0F24 */ bc1fl  .LF48
/* 0F28 */ lw     $t2, 0x8($a0)
/* 0F2C */ c.lt.s $f26, $f0
/* 0F30 */ nop
/* 0F34 */ bc1fl  .LF48
/* 0F38 */ lw     $t2, 0x8($a0)
/* 0F3C */ mov.s  $f12, $f0
.LF40:
/* 0F40 */ addiu  $s0, $v1, 0x1
/* 0F44 */ lw     $t2, 0x8($a0)
.LF48:
/* 0F48 */ lwc1   $f4, 0x0($t2)
/* 0F4C */ sub.s  $f0, $f14, $f4
/* 0F50 */ c.lt.s $f22, $f0
/* 0F54 */ nop
/* 0F58 */ bc1fl  .LF90
/* 0F5C */ c.le.s $f0, $f22
/* 0F60 */ c.le.s $f24, $f12
/* 0F64 */ nop
/* 0F68 */ bc1fl  .LF7C
/* 0F6C */ neg.s  $f20, $f12
/* 0F70 */ b      .LF7C
/* 0F74 */ mov.s  $f20, $f12
/* 0F78 */ neg.s  $f20, $f12
.LF7C:
/* 0F7C */ c.lt.s $f0, $f20
/* 0F80 */ nop
/* 0F84 */ bc1tl  .LFB0
/* 0F88 */ mov.s  $f12, $f0
/* 0F8C */ c.le.s $f0, $f22
.LF90:
/* 0F90 */ nop
/* 0F94 */ bc1fl  .LFB8
/* 0F98 */ lw     $t5, 0xC($a0)
/* 0F9C */ c.lt.s $f26, $f0
/* 0FA0 */ nop
/* 0FA4 */ bc1fl  .LFB8
/* 0FA8 */ lw     $t5, 0xC($a0)
/* 0FAC */ mov.s  $f12, $f0
.LFB0:
/* 0FB0 */ addiu  $s0, $v1, 0x2
/* 0FB4 */ lw     $t5, 0xC($a0)
.LFB8:
/* 0FB8 */ lwc1   $f6, 0x0($t5)
/* 0FBC */ sub.s  $f0, $f14, $f6
/* 0FC0 */ c.lt.s $f22, $f0
/* 0FC4 */ nop
/* 0FC8 */ bc1fl  .L1000
/* 0FCC */ c.le.s $f0, $f22
/* 0FD0 */ c.le.s $f24, $f12
/* 0FD4 */ nop
/* 0FD8 */ bc1fl  .LFEC
/* 0FDC */ neg.s  $f20, $f12
/* 0FE0 */ b      .LFEC
/* 0FE4 */ mov.s  $f20, $f12
/* 0FE8 */ neg.s  $f20, $f12
.LFEC:
/* 0FEC */ c.lt.s $f0, $f20
/* 0FF0 */ nop
/* 0FF4 */ bc1tl  .L1020
/* 0FF8 */ mov.s  $f12, $f0
/* 0FFC */ c.le.s $f0, $f22
.L1000:
/* 1000 */ nop
/* 1004 */ bc1fl  .L1028
/* 1008 */ addiu  $v1, $v1, 0x4
/* 100C */ c.lt.s $f26, $f0
/* 1010 */ nop
/* 1014 */ bc1fl  .L1028
/* 1018 */ addiu  $v1, $v1, 0x4
/* 101C */ mov.s  $f12, $f0
.L1020:
/* 1020 */ addiu  $s0, $v1, 0x3
/* 1024 */ addiu  $v1, $v1, 0x4
.L1028:
/* 1028 */ bne    $v1, $a3, .LE64
/* 102C */ addiu  $a0, $a0, 0x10
.L1030:
/* 1030 */ c.le.s $f12, $f22
.L1034:
/* 1034 */ lwc1   $f18, 0xAC($sp)
/* 1038 */ bc1fl  .L1088
/* 103C */ addiu  $s3, $s3, 0x1
/* 1040 */ c.lt.s $f12, $f18
/* 1044 */ sll    $t9, $s4, 2
/* 1048 */ addiu  $t8, $sp, 0xCC
/* 104C */ addu   $v0, $t9, $t8
/* 1050 */ bc1f   .L105C
/* 1054 */ addiu  $s4, $s4, 0x1
/* 1058 */ swc1   $f12, 0xAC($sp)
.L105C:
/* 105C */ c.lt.s $f22, $f12
/* 1060 */ sll    $t6, $s3, 1
/* 1064 */ addiu  $t7, $sp, 0x90
/* 1068 */ swc1   $f22, 0x1C($s5)
/* 106C */ bc1f   .L107C
/* 1070 */ addu   $t0, $t6, $t7
/* 1074 */ b      .L1084
/* 1078 */ sw     $s3, 0x0($v0)
.L107C:
/* 107C */ lh     $t4, 0x0($t0)
/* 1080 */ sw     $t4, 0x0($v0)
.L1084:
/* 1084 */ addiu  $s3, $s3, 0x1
.L1088:
/* 1088 */ addiu  $at, $zero, 0x4
/* 108C */ bne    $s3, $at, .LC44
/* 1090 */ nop
/* 1094 */ beqz   $s4, .L10A4
/* 1098 */ lwc1   $f16, 0xAC($sp)
/* 109C */ neg.s  $f10, $f16
/* 10A0 */ swc1   $f10, 0x28($s1)
.L10A4:
/* 10A4 */ bnez   $s4, .L112C
/* 10A8 */ nop
/* 10AC */ lw     $at, GOT_ro($gp)
/* 10B0 */ lwc1   $f8, 0x1C($s5)
/* 10B4 */ lw     $v0, GOT_D_8008C958($gp)
/* 10B8 */ lwc1   $f4, %lo(ro_104)($at)
/* 10BC */ lw     $at, GOT_ro($gp)
/* 10C0 */ sub.s  $f6, $f8, $f4
/* 10C4 */ swc1   $f6, 0x1C($s5)
/* 10C8 */ lwc1   $f18, 0x1C($s5)
/* 10CC */ lwc1   $f16, 0x0($v0)
/* 10D0 */ mul.s  $f10, $f18, $f16
/* 10D4 */ swc1   $f10, 0x28($s1)
/* 10D8 */ lwc1   $f8, 0x18($s5)
/* 10DC */ lwc1   $f4, 0x0($v0)
/* 10E0 */ mul.s  $f6, $f8, $f4
/* 10E4 */ swc1   $f6, 0x24($s1)
/* 10E8 */ lwc1   $f18, 0x20($s5)
/* 10EC */ lwc1   $f16, 0x0($v0)
/* 10F0 */ mul.s  $f10, $f18, $f16
/* 10F4 */ swc1   $f10, 0x2C($s1)
/* 10F8 */ lwc1   $f8, 0x1C($s5)
/* 10FC */ lwc1   $f4, %lo(ro_108)($at)
/* 1100 */ c.lt.s $f8, $f4
/* 1104 */ nop
/* 1108 */ bc1f   .L112C
/* 110C */ nop
/* 1110 */ lw     $t9, GOT_text($gp)
/* 1114 */ or     $a0, $s1, $zero
/* 1118 */ lh     $a1, 0x38($s5)
/* 111C */ addiu  $t9, $t9, %lo(CFbarrel_steerToAttractor)
/* 1120 */ jalr   $t9
/* 1124 */ lh     $a2, 0x3A($s5)
/* 1128 */ lw     $gp, 0x68($sp)
.L112C:
/* 112C */ blez   $s4, .L1190
/* 1130 */ addiu  $at, $zero, 0x4
/* 1134 */ lbu    $t3, 0x3D($s5)
/* 1138 */ sll    $t5, $s0, 2
/* 113C */ andi   $t1, $t3, 0xFFFE
/* 1140 */ sb     $t1, 0x3D($s5)
/* 1144 */ lw     $t2, 0xA8($sp)
/* 1148 */ addu   $t9, $t2, $t5
/* 114C */ lw     $t8, 0x0($t9)
/* 1150 */ lw     $v0, 0x10($t8)
/* 1154 */ beql   $v0, $zero, .L1180
/* 1158 */ swc1   $f22, 0x18($s5)
/* 115C */ lw     $t6, 0x50($v0)
/* 1160 */ lw     $v1, 0x44($t6)
/* 1164 */ andi   $t7, $v1, 0x40
/* 1168 */ beqz   $t7, .L117C
/* 116C */ andi   $t0, $v1, 0x8000
/* 1170 */ bnel   $t0, $zero, .L1180
/* 1174 */ swc1   $f22, 0x18($s5)
/* 1178 */ sw     $v0, 0xC($s5)
.L117C:
/* 117C */ swc1   $f22, 0x18($s5)
.L1180:
/* 1180 */ swc1   $f22, 0x1C($s5)
/* 1184 */ swc1   $f22, 0x20($s5)
/* 1188 */ sh     $zero, 0x4($s1)
/* 118C */ sh     $zero, 0x2($s1)
.L1190:
/* 1190 */ lh     $t3, 0x3E($s5)
/* 1194 */ bgez   $t3, .L11C0
/* 1198 */ nop
/* 119C */ bne    $s4, $at, .L11C0
/* 11A0 */ nop
/* 11A4 */ lw     $t9, GOT_text($gp)
/* 11A8 */ or     $a0, $s1, $zero
/* 11AC */ or     $a1, $zero, $zero
/* 11B0 */ addiu  $t9, $t9, %lo(CFbarrel_setHeld)
/* 11B4 */ jalr   $t9
/* 11B8 */ nop
/* 11BC */ lw     $gp, 0x68($sp)
.L11C0:
/* 11C0 */ lw     $t9, GOT_objMove($gp)
/* 11C4 */ or     $a0, $s1, $zero
/* 11C8 */ lw     $a1, 0x24($s1)
/* 11CC */ lw     $a2, 0x28($s1)
/* 11D0 */ jalr   $t9
/* 11D4 */ lw     $a3, 0x2C($s1)
/* 11D8 */ lw     $gp, 0x68($sp)
.L11DC:
/* 11DC */ lw     $ra, 0x6C($sp)
/* 11E0 */ ldc1   $f20, 0x28($sp)
/* 11E4 */ ldc1   $f22, 0x30($sp)
/* 11E8 */ ldc1   $f24, 0x38($sp)
/* 11EC */ ldc1   $f26, 0x40($sp)
/* 11F0 */ ldc1   $f28, 0x48($sp)
/* 11F4 */ lw     $s0, 0x50($sp)
/* 11F8 */ lw     $s1, 0x54($sp)
/* 11FC */ lw     $s2, 0x58($sp)
/* 1200 */ lw     $s3, 0x5C($sp)
/* 1204 */ lw     $s4, 0x60($sp)
/* 1208 */ lw     $s5, 0x64($sp)
/* 120C */ jr     $ra
/* 1210 */ addiu  $sp, $sp, 0xF0

# Counts hits; the third one, or hit type 5 or 15, blows the barrel up.
glabel CFbarrel_checkHits
/* 1214 */ lui    $gp, 0x0
/* 1218 */ ori    $gp, $gp, 0x0
/* 121C */ nop
/* 1220 */ addiu  $sp, $sp, -0x40
/* 1224 */ sw     $s0, 0x24($sp)
/* 1228 */ or     $s0, $a0, $zero
/* 122C */ sw     $ra, 0x2C($sp)
/* 1230 */ sw     $gp, 0x28($sp)
/* 1234 */ lw     $t9, GOT_objGetHit($gp)
/* 1238 */ lw     $v1, 0xB8($s0)
/* 123C */ or     $a0, $s0, $zero
/* 1240 */ addiu  $a1, $sp, 0x38
/* 1244 */ or     $a2, $zero, $zero
/* 1248 */ or     $a3, $zero, $zero
/* 124C */ jalr   $t9
/* 1250 */ sw     $v1, 0x3C($sp)
/* 1254 */ lw     $gp, 0x28($sp)
/* 1258 */ beqz   $v0, .L148C
/* 125C */ lw     $v1, 0x3C($sp)
/* 1260 */ lw     $t6, 0x38($sp)
/* 1264 */ lw     $t7, 0x30($s0)
/* 1268 */ beql   $t6, $t7, .L1490
/* 126C */ lw     $ra, 0x2C($sp)
/* 1270 */ lbu    $t8, 0x12($v1)
/* 1274 */ addiu  $t1, $zero, 0x5
/* 1278 */ addiu  $at, $zero, 0xF
/* 127C */ addiu  $t9, $t8, 0x1
/* 1280 */ beq    $v0, $t1, .L128C
/* 1284 */ sb     $t9, 0x12($v1)
/* 1288 */ bne    $v0, $at, .L1294
.L128C:
/* 128C */ addiu  $t2, $zero, 0x3
/* 1290 */ sb     $t2, 0x12($v1)
.L1294:
/* 1294 */ lbu    $t3, 0x12($v1)
/* 1298 */ addiu  $at, $zero, 0x3
/* 129C */ bne    $t3, $at, .L1454
/* 12A0 */ nop
/* 12A4 */ lw     $v0, 0x54($s0)
/* 12A8 */ addiu  $t7, $zero, 0x4
/* 12AC */ addiu  $t0, $zero, 0x10
/* 12B0 */ lh     $t4, 0x58($v0)
/* 12B4 */ lui    $at, 0x42C8
/* 12B8 */ mtc1   $at, $f4
/* 12BC */ ori    $t5, $t4, 0x4
/* 12C0 */ sh     $t5, 0x58($v0)
/* 12C4 */ lw     $t6, 0x54($s0)
/* 12C8 */ addiu  $t5, $zero, 0x14
/* 12CC */ or     $a0, $s0, $zero
/* 12D0 */ sb     $t1, 0x5F($t6)
/* 12D4 */ lw     $t8, 0x54($s0)
/* 12D8 */ addiu  $a1, $zero, 0x860
/* 12DC */ addiu  $a2, $zero, 0x7F
/* 12E0 */ sb     $t7, 0x60($t8)
/* 12E4 */ lw     $t9, 0x54($s0)
/* 12E8 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 12EC */ or     $a3, $zero, $zero
/* 12F0 */ sw     $t0, 0x44($t9)
/* 12F4 */ lw     $t2, 0x54($s0)
/* 12F8 */ sw     $t0, 0x40($t2)
/* 12FC */ lw     $v0, 0x54($s0)
/* 1300 */ lh     $t3, 0x58($v0)
/* 1304 */ ori    $t4, $t3, 0x1
/* 1308 */ sh     $t4, 0x58($v0)
/* 130C */ lw     $t6, 0x54($s0)
/* 1310 */ sh     $t5, 0x52($t6)
/* 1314 */ swc1   $f4, 0xA8($s0)
/* 1318 */ lw     $t7, 0x0($t7)
/* 131C */ sw     $v1, 0x3C($sp)
/* 1320 */ sw     $zero, 0x18($sp)
/* 1324 */ sw     $zero, 0x14($sp)
/* 1328 */ sw     $zero, 0x10($sp)
/* 132C */ lw     $t8, 0x0($t7)
/* 1330 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1334 */ jalr   $t9
/* 1338 */ nop
/* 133C */ lui    $at, 0x4120
/* 1340 */ mtc1   $at, $f8
/* 1344 */ lwc1   $f6, 0x10($s0)
/* 1348 */ lw     $gp, 0x28($sp)
/* 134C */ addiu  $a0, $zero, 0x24
/* 1350 */ add.s  $f10, $f6, $f8
/* 1354 */ addiu  $a1, $zero, 0x253
/* 1358 */ swc1   $f10, 0x10($s0)
/* 135C */ lw     $t9, GOT_objNewPlacement($gp)
/* 1360 */ jalr   $t9
/* 1364 */ nop
/* 1368 */ lwc1   $f16, 0xC($s0)
/* 136C */ lw     $gp, 0x28($sp)
/* 1370 */ or     $a0, $v0, $zero
/* 1374 */ swc1   $f16, 0x8($v0)
/* 1378 */ lwc1   $f18, 0x10($s0)
/* 137C */ addiu  $a1, $zero, 0x5
/* 1380 */ addiu  $a3, $zero, -0x1
/* 1384 */ swc1   $f18, 0xC($v0)
/* 1388 */ lwc1   $f4, 0x14($s0)
/* 138C */ swc1   $f4, 0x10($v0)
/* 1390 */ lw     $t9, GOT_objCreate($gp)
/* 1394 */ lw     $t2, 0x30($s0)
/* 1398 */ lb     $a2, 0xAC($s0)
/* 139C */ jalr   $t9
/* 13A0 */ sw     $t2, 0x10($sp)
/* 13A4 */ lw     $v1, 0x3C($sp)
/* 13A8 */ lw     $gp, 0x28($sp)
/* 13AC */ addiu  $t3, $zero, 0x1
/* 13B0 */ sb     $t3, 0x13($v1)
/* 13B4 */ lw     $t4, 0x30($s0)
/* 13B8 */ lui    $at, 0x4060
/* 13BC */ beql   $t4, $zero, .L13D8
/* 13C0 */ mtc1   $at, $f8
/* 13C4 */ lui    $at, 0x4060
/* 13C8 */ mtc1   $at, $f6
/* 13CC */ b      .L13E0
/* 13D0 */ swc1   $f6, 0x2C($v1)
/* 13D4 */ mtc1   $at, $f8
.L13D8:
/* 13D8 */ nop
/* 13DC */ swc1   $f8, 0x2C($v1)
.L13E0:
/* 13E0 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 13E4 */ addiu  $t5, $zero, -0x1
/* 13E8 */ sw     $t5, 0x10($sp)
/* 13EC */ lw     $t6, 0x0($t6)
/* 13F0 */ sw     $zero, 0x14($sp)
/* 13F4 */ or     $a0, $s0, $zero
/* 13F8 */ lw     $t7, 0x0($t6)
/* 13FC */ addiu  $a1, $zero, 0x355
/* 1400 */ or     $a2, $zero, $zero
/* 1404 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1408 */ or     $a3, $zero, $zero
/* 140C */ jalr   $t9
/* 1410 */ nop
/* 1414 */ lw     $gp, 0x28($sp)
/* 1418 */ addiu  $t8, $zero, -0x1
/* 141C */ sw     $t8, 0x10($sp)
/* 1420 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 1424 */ sw     $zero, 0x14($sp)
/* 1428 */ or     $a0, $s0, $zero
/* 142C */ lw     $t2, 0x0($t2)
/* 1430 */ addiu  $a1, $zero, 0x352
/* 1434 */ or     $a2, $zero, $zero
/* 1438 */ lw     $t3, 0x0($t2)
/* 143C */ or     $a3, $zero, $zero
/* 1440 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 1444 */ jalr   $t9
/* 1448 */ nop
/* 144C */ b      .L148C
/* 1450 */ lw     $gp, 0x28($sp)
.L1454:
/* 1454 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 1458 */ sw     $zero, 0x10($sp)
/* 145C */ sw     $zero, 0x14($sp)
/* 1460 */ lw     $t4, 0x0($t4)
/* 1464 */ sw     $zero, 0x18($sp)
/* 1468 */ or     $a0, $s0, $zero
/* 146C */ lw     $t5, 0x0($t4)
/* 1470 */ addiu  $a1, $zero, 0x372
/* 1474 */ addiu  $a2, $zero, 0x7F
/* 1478 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 147C */ or     $a3, $zero, $zero
/* 1480 */ jalr   $t9
/* 1484 */ nop
/* 1488 */ lw     $gp, 0x28($sp)
.L148C:
/* 148C */ lw     $ra, 0x2C($sp)
.L1490:
/* 1490 */ lw     $s0, 0x24($sp)
/* 1494 */ addiu  $sp, $sp, 0x40
/* 1498 */ jr     $ra
/* 149C */ nop

# While falling, pulls the barrel to the nearest object of group 0x20 (CFAttractor) and turns it upright.
glabel CFbarrel_steerToAttractor
/* 14A0 */ lui    $gp, 0x0
/* 14A4 */ ori    $gp, $gp, 0x0
/* 14A8 */ nop
/* 14AC */ addiu  $sp, $sp, -0x60
/* 14B0 */ sll    $a3, $a1, 16
/* 14B4 */ sra    $t6, $a3, 16
/* 14B8 */ sw     $s0, 0x24($sp)
/* 14BC */ or     $s0, $a0, $zero
/* 14C0 */ or     $a3, $t6, $zero
/* 14C4 */ sw     $ra, 0x2C($sp)
/* 14C8 */ sw     $gp, 0x28($sp)
/* 14CC */ sw     $a1, 0x64($sp)
/* 14D0 */ sw     $a2, 0x68($sp)
/* 14D4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 14D8 */ lui    $at, 0x4396
/* 14DC */ mtc1   $at, $f4
/* 14E0 */ sh     $a3, 0x66($sp)
/* 14E4 */ jalr   $t9
/* 14E8 */ swc1   $f4, 0x44($sp)
/* 14EC */ lw     $gp, 0x28($sp)
/* 14F0 */ sw     $v0, 0x40($sp)
/* 14F4 */ addiu  $a0, $zero, 0x20
/* 14F8 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 14FC */ or     $a1, $s0, $zero
/* 1500 */ addiu  $a2, $sp, 0x44
/* 1504 */ jalr   $t9
/* 1508 */ nop
/* 150C */ lw     $gp, 0x28($sp)
/* 1510 */ lh     $a3, 0x66($sp)
/* 1514 */ lh     $t0, 0x6A($sp)
/* 1518 */ beqz   $v0, .L17E0
/* 151C */ or     $v1, $v0, $zero
/* 1520 */ lw     $t7, 0x40($sp)
/* 1524 */ lwc1   $f0, 0x10($v0)
/* 1528 */ lui    $at, 0x41F0
/* 152C */ lwc1   $f2, 0x10($t7)
/* 1530 */ mtc1   $at, $f6
/* 1534 */ c.le.s $f2, $f0
/* 1538 */ nop
/* 153C */ bc1fl  .L1550
/* 1540 */ sub.s  $f12, $f0, $f2
/* 1544 */ b      .L1554
/* 1548 */ sub.s  $f12, $f0, $f2
/* 154C */ sub.s  $f12, $f0, $f2
.L1550:
/* 1550 */ neg.s  $f12, $f12
.L1554:
/* 1554 */ c.lt.s $f12, $f6
/* 1558 */ nop
/* 155C */ bc1tl  .L17E4
/* 1560 */ lw     $ra, 0x2C($sp)
/* 1564 */ lwc1   $f8, 0xC($v0)
/* 1568 */ lwc1   $f10, 0xC($s0)
/* 156C */ mtc1   $zero, $f18
/* 1570 */ lui    $at, 0x3F80
/* 1574 */ sub.s  $f4, $f8, $f10
/* 1578 */ swc1   $f4, 0x58($sp)
/* 157C */ lwc1   $f6, 0x10($s0)
/* 1580 */ sub.s  $f12, $f0, $f6
/* 1584 */ c.lt.s $f18, $f12
/* 1588 */ nop
/* 158C */ bc1tl  .L17E4
/* 1590 */ lw     $ra, 0x2C($sp)
/* 1594 */ mtc1   $zero, $f4
/* 1598 */ lwc1   $f8, 0x14($v0)
/* 159C */ lwc1   $f10, 0x14($s0)
/* 15A0 */ c.eq.s $f12, $f4
/* 15A4 */ sub.s  $f16, $f8, $f10
/* 15A8 */ mtc1   $at, $f8
/* 15AC */ bc1tl  .L15C4
/* 15B0 */ mov.s  $f2, $f18
/* 15B4 */ lwc1   $f6, 0x28($s0)
/* 15B8 */ b      .L15C4
/* 15BC */ div.s  $f2, $f6, $f12
/* 15C0 */ mov.s  $f2, $f18
.L15C4:
/* 15C4 */ c.le.s $f8, $f2
/* 15C8 */ nop
/* 15CC */ bc1fl  .L1690
/* 15D0 */ lwc1   $f8, 0x58($sp)
/* 15D4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 15D8 */ sw     $zero, 0x10($sp)
/* 15DC */ sw     $zero, 0x14($sp)
/* 15E0 */ lw     $t8, 0x0($t8)
/* 15E4 */ sw     $zero, 0x18($sp)
/* 15E8 */ sw     $v1, 0x5C($sp)
/* 15EC */ swc1   $f12, 0x54($sp)
/* 15F0 */ swc1   $f16, 0x50($sp)
/* 15F4 */ lw     $t9, 0x0($t8)
/* 15F8 */ or     $a0, $s0, $zero
/* 15FC */ addiu  $a1, $zero, 0x8E2
/* 1600 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 1604 */ addiu  $a2, $zero, 0x7F
/* 1608 */ or     $a3, $zero, $zero
/* 160C */ jalr   $t9
/* 1610 */ nop
/* 1614 */ lwc1   $f12, 0x54($sp)
/* 1618 */ lw     $v1, 0x5C($sp)
/* 161C */ lw     $gp, 0x28($sp)
/* 1620 */ lwc1   $f16, 0x50($sp)
/* 1624 */ lui    $at, 0x41A0
/* 1628 */ swc1   $f12, 0x28($s0)
/* 162C */ mtc1   $at, $f14
/* 1630 */ lwc1   $f6, 0x2C($v1)
/* 1634 */ lwc1   $f10, 0xC($v1)
/* 1638 */ lui    $at, 0x3F80
/* 163C */ add.s  $f8, $f6, $f14
/* 1640 */ mtc1   $at, $f2
/* 1644 */ lui    $at, 0x4334
/* 1648 */ add.s  $f4, $f10, $f14
/* 164C */ swc1   $f8, 0x2C($v1)
/* 1650 */ mtc1   $at, $f10
/* 1654 */ lwc1   $f0, 0x2C($v1)
/* 1658 */ mtc1   $zero, $f18
/* 165C */ or     $a3, $zero, $zero
/* 1660 */ c.lt.s $f10, $f0
/* 1664 */ or     $t0, $zero, $zero
/* 1668 */ swc1   $f4, 0xC($v1)
/* 166C */ bc1fl  .L1688
/* 1670 */ sh     $zero, 0x2($s0)
/* 1674 */ lwc1   $f4, 0xC($v1)
/* 1678 */ swc1   $f18, 0x2C($v1)
/* 167C */ sub.s  $f6, $f4, $f0
/* 1680 */ swc1   $f6, 0xC($v1)
/* 1684 */ sh     $zero, 0x2($s0)
.L1688:
/* 1688 */ sh     $zero, 0x4($s0)
/* 168C */ lwc1   $f8, 0x58($sp)
.L1690:
/* 1690 */ addiu  $at, $zero, 0x1
/* 1694 */ mul.s  $f10, $f8, $f2
/* 1698 */ nop
/* 169C */ mul.s  $f4, $f16, $f2
/* 16A0 */ swc1   $f10, 0x24($s0)
/* 16A4 */ beqz   $a3, .L1754
/* 16A8 */ swc1   $f4, 0x2C($s0)
/* 16AC */ bnel   $a3, $at, .L16F8
/* 16B0 */ mtc1   $a3, $f10
/* 16B4 */ lh     $v0, 0x2($s0)
/* 16B8 */ lui    $at, 0x4F80
/* 16BC */ andi   $t1, $v0, 0xFFFF
/* 16C0 */ mtc1   $t1, $f6
/* 16C4 */ bgez   $t1, .L16D8
/* 16C8 */ cvt.s.w $f0, $f6
/* 16CC */ mtc1   $at, $f8
/* 16D0 */ nop
/* 16D4 */ add.s  $f0, $f0, $f8
.L16D8:
/* 16D8 */ lui    $at, 0x4780
/* 16DC */ mtc1   $at, $f10
/* 16E0 */ nop
/* 16E4 */ sub.s  $f4, $f10, $f0
/* 16E8 */ mul.s  $f0, $f4, $f2
/* 16EC */ b      .L1738
/* 16F0 */ mtc1   $v0, $f8
/* 16F4 */ mtc1   $a3, $f10
.L16F8:
/* 16F8 */ lh     $v0, 0x2($s0)
/* 16FC */ lui    $at, 0x4F80
/* 1700 */ cvt.s.w $f4, $f10
/* 1704 */ andi   $t2, $v0, 0xFFFF
/* 1708 */ mtc1   $t2, $f6
/* 170C */ nop
/* 1710 */ cvt.s.w $f0, $f6
/* 1714 */ mul.s  $f6, $f2, $f4
/* 1718 */ bgez   $t2, .L172C
/* 171C */ nop
/* 1720 */ mtc1   $at, $f8
/* 1724 */ nop
/* 1728 */ add.s  $f0, $f0, $f8
.L172C:
/* 172C */ mul.s  $f0, $f0, $f6
/* 1730 */ nop
/* 1734 */ mtc1   $v0, $f8
.L1738:
/* 1738 */ nop
/* 173C */ cvt.s.w $f10, $f8
/* 1740 */ add.s  $f4, $f10, $f0
/* 1744 */ trunc.w.s $f6, $f4
/* 1748 */ mfc1   $t4, $f6
/* 174C */ nop
/* 1750 */ sh     $t4, 0x2($s0)
.L1754:
/* 1754 */ beqz   $t0, .L17E0
/* 1758 */ addiu  $at, $zero, 0x1
/* 175C */ bnel   $t0, $at, .L1784
/* 1760 */ mtc1   $t0, $f8
/* 1764 */ lh     $v0, 0x4($s0)
/* 1768 */ andi   $t5, $v0, 0xFFFF
/* 176C */ mtc1   $t5, $f8
/* 1770 */ bgez   $t5, .L1778
/* 1774 */ cvt.s.w $f0, $f8
.L1778:
/* 1778 */ b      .L17C0
/* 177C */ mov.s  $f0, $f18
/* 1780 */ mtc1   $t0, $f8
.L1784:
/* 1784 */ lh     $v0, 0x4($s0)
/* 1788 */ lui    $at, 0x4F80
/* 178C */ cvt.s.w $f10, $f8
/* 1790 */ andi   $t6, $v0, 0xFFFF
/* 1794 */ mtc1   $t6, $f4
/* 1798 */ nop
/* 179C */ cvt.s.w $f0, $f4
/* 17A0 */ mul.s  $f4, $f2, $f10
/* 17A4 */ bgez   $t6, .L17B8
/* 17A8 */ nop
/* 17AC */ mtc1   $at, $f6
/* 17B0 */ nop
/* 17B4 */ add.s  $f0, $f0, $f6
.L17B8:
/* 17B8 */ mul.s  $f0, $f0, $f4
/* 17BC */ nop
.L17C0:
/* 17C0 */ mtc1   $v0, $f6
/* 17C4 */ nop
/* 17C8 */ cvt.s.w $f8, $f6
/* 17CC */ add.s  $f10, $f8, $f0
/* 17D0 */ trunc.w.s $f4, $f10
/* 17D4 */ mfc1   $t8, $f4
/* 17D8 */ nop
/* 17DC */ sh     $t8, 0x4($s0)
.L17E0:
/* 17E0 */ lw     $ra, 0x2C($sp)
.L17E4:
/* 17E4 */ lw     $s0, 0x24($sp)
/* 17E8 */ addiu  $sp, $sp, 0x60
/* 17EC */ jr     $ra
/* 17F0 */ nop

# Export: adds a vector to the velocity unless the barrel is being carried; starts the falling code.
# export 7
glabel CFbarrel_addVelocity
/* 17F4 */ lw     $v0, 0xB8($a0)
/* 17F8 */ lbu    $t6, 0x11($v0)
/* 17FC */ bnez   $t6, .L1840
/* 1800 */ nop
/* 1804 */ lwc1   $f4, 0x1C($v0)
/* 1808 */ lwc1   $f6, 0x4($a1)
/* 180C */ lwc1   $f10, 0x18($v0)
/* 1810 */ lbu    $t7, 0x3D($v0)
/* 1814 */ add.s  $f8, $f4, $f6
/* 1818 */ lwc1   $f4, 0x20($v0)
/* 181C */ ori    $t8, $t7, 0x1
/* 1820 */ swc1   $f8, 0x1C($v0)
/* 1824 */ lwc1   $f16, 0x0($a1)
/* 1828 */ add.s  $f18, $f10, $f16
/* 182C */ swc1   $f18, 0x18($v0)
/* 1830 */ lwc1   $f6, 0x8($a1)
/* 1834 */ sb     $t8, 0x3D($v0)
/* 1838 */ add.s  $f8, $f4, $f6
/* 183C */ swc1   $f8, 0x20($v0)
.L1840:
/* 1840 */ jr     $ra
/* 1844 */ nop

# Reads the object messages: 15 = held, 16 = let go.
glabel CFbarrel_handleMessages
/* 1848 */ lui    $gp, 0x0
/* 184C */ ori    $gp, $gp, 0x0
/* 1850 */ nop
/* 1854 */ addiu  $sp, $sp, -0x40
/* 1858 */ sw     $s4, 0x24($sp)
/* 185C */ sw     $s3, 0x20($sp)
/* 1860 */ sw     $s0, 0x14($sp)
/* 1864 */ or     $s0, $a0, $zero
/* 1868 */ addiu  $s3, $sp, 0x3C
/* 186C */ addiu  $s4, $sp, 0x38
/* 1870 */ sw     $ra, 0x2C($sp)
/* 1874 */ sw     $gp, 0x28($sp)
/* 1878 */ sw     $s2, 0x1C($sp)
/* 187C */ sw     $s1, 0x18($sp)
/* 1880 */ lw     $t9, GOT_objPopMessage($gp)
/* 1884 */ sw     $zero, 0x3C($sp)
/* 1888 */ sw     $zero, 0x38($sp)
/* 188C */ or     $a0, $s0, $zero
/* 1890 */ or     $a1, $s3, $zero
/* 1894 */ or     $a2, $zero, $zero
/* 1898 */ jalr   $t9
/* 189C */ or     $a3, $s4, $zero
/* 18A0 */ beqz   $v0, .L1928
/* 18A4 */ lw     $gp, 0x28($sp)
/* 18A8 */ addiu  $s2, $zero, 0x10
/* 18AC */ addiu  $s1, $zero, 0xF
.L18B0:
/* 18B0 */ lw     $t6, 0x3C($sp)
/* 18B4 */ beq    $t6, $s1, .L18CC
/* 18B8 */ nop
/* 18BC */ beq    $t6, $s2, .L18EC
/* 18C0 */ nop
/* 18C4 */ b      .L1908
/* 18C8 */ nop
.L18CC:
/* 18CC */ lw     $t9, GOT_text($gp)
/* 18D0 */ or     $a0, $s0, $zero
/* 18D4 */ addiu  $a1, $zero, 0x1
/* 18D8 */ addiu  $t9, $t9, %lo(CFbarrel_setHeld)
/* 18DC */ jalr   $t9
/* 18E0 */ nop
/* 18E4 */ b      .L1908
/* 18E8 */ lw     $gp, 0x28($sp)
.L18EC:
/* 18EC */ lw     $t9, GOT_text($gp)
/* 18F0 */ or     $a0, $s0, $zero
/* 18F4 */ or     $a1, $zero, $zero
/* 18F8 */ addiu  $t9, $t9, %lo(CFbarrel_setHeld)
/* 18FC */ jalr   $t9
/* 1900 */ nop
/* 1904 */ lw     $gp, 0x28($sp)
.L1908:
/* 1908 */ lw     $t9, GOT_objPopMessage($gp)
/* 190C */ or     $a0, $s0, $zero
/* 1910 */ or     $a1, $s3, $zero
/* 1914 */ or     $a2, $zero, $zero
/* 1918 */ jalr   $t9
/* 191C */ or     $a3, $s4, $zero
/* 1920 */ bnez   $v0, .L18B0
/* 1924 */ lw     $gp, 0x28($sp)
.L1928:
/* 1928 */ lw     $ra, 0x2C($sp)
/* 192C */ lw     $s0, 0x14($sp)
/* 1930 */ lw     $s1, 0x18($sp)
/* 1934 */ lw     $s2, 0x1C($sp)
/* 1938 */ lw     $s3, 0x20($sp)
/* 193C */ lw     $s4, 0x24($sp)
/* 1940 */ jr     $ra
/* 1944 */ addiu  $sp, $sp, 0x40

# Held: hit type 1 and no interaction; let go: values of the definition back and falling starts.
glabel CFbarrel_setHeld
/* 1948 */ lui    $gp, 0x0
/* 194C */ ori    $gp, $gp, 0x0
/* 1950 */ nop
/* 1954 */ addiu  $sp, $sp, -0x28
/* 1958 */ sw     $a1, 0x2C($sp)
/* 195C */ andi   $t6, $a1, 0xFF
/* 1960 */ or     $a1, $t6, $zero
/* 1964 */ sw     $ra, 0x1C($sp)
/* 1968 */ sw     $gp, 0x18($sp)
/* 196C */ lw     $v0, 0xB8($a0)
/* 1970 */ beqz   $a1, .L19B0
/* 1974 */ lw     $a2, 0x54($a0)
/* 1978 */ addiu  $a1, $zero, 0x1
/* 197C */ sb     $a1, 0x5B($a2)
/* 1980 */ sb     $a1, 0x5C($a2)
/* 1984 */ lw     $v1, 0x54($a0)
/* 1988 */ lh     $t7, 0x58($v1)
/* 198C */ ori    $t8, $t7, 0x400
/* 1990 */ sh     $t8, 0x58($v1)
/* 1994 */ lbu    $t9, 0xAF($a0)
/* 1998 */ ori    $t0, $t9, 0x8
/* 199C */ sb     $t0, 0xAF($a0)
/* 19A0 */ lbu    $t2, 0x3E($v0)
/* 19A4 */ ori    $t3, $t2, 0x80
/* 19A8 */ b      .L1A20
/* 19AC */ sb     $t3, 0x3E($v0)
.L19B0:
/* 19B0 */ lw     $t4, 0x50($a0)
/* 19B4 */ addiu  $a1, $zero, 0x18
/* 19B8 */ lbu    $t5, 0x91($t4)
/* 19BC */ sb     $t5, 0x5B($a2)
/* 19C0 */ lw     $t6, 0x50($a0)
/* 19C4 */ lbu    $t7, 0x92($t6)
/* 19C8 */ sb     $t7, 0x5C($a2)
/* 19CC */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 19D0 */ sw     $a0, 0x28($sp)
/* 19D4 */ sw     $v0, 0x24($sp)
/* 19D8 */ jalr   $t9
/* 19DC */ nop
/* 19E0 */ lw     $v0, 0x24($sp)
/* 19E4 */ lw     $a0, 0x28($sp)
/* 19E8 */ lw     $gp, 0x18($sp)
/* 19EC */ lbu    $t8, 0x3E($v0)
/* 19F0 */ andi   $t9, $t8, 0xFF7F
/* 19F4 */ sb     $t9, 0x3E($v0)
/* 19F8 */ lbu    $t0, 0xAF($a0)
/* 19FC */ lw     $v1, 0x54($a0)
/* 1A00 */ andi   $t1, $t0, 0xFFF7
/* 1A04 */ sb     $t1, 0xAF($a0)
/* 1A08 */ lh     $t2, 0x58($v1)
/* 1A0C */ andi   $t3, $t2, 0xFBFF
/* 1A10 */ sh     $t3, 0x58($v1)
/* 1A14 */ lbu    $t4, 0x3D($v0)
/* 1A18 */ ori    $t5, $t4, 0x1
/* 1A1C */ sb     $t5, 0x3D($v0)
.L1A20:
/* 1A20 */ lw     $ra, 0x1C($sp)
/* 1A24 */ addiu  $sp, $sp, 0x28
/* 1A28 */ jr     $ra
/* 1A2C */ nop

dll_rodata
ro_0:
    .asciz " Should has Set position  %i %f %f \n"
    .balign 4
ro_28:
    .asciz " floating "
    .balign 4
    .asciz " Line IDNO %i \n"
    .balign 4
    .asciz " Hit Line "
    .balign 4
    .asciz " No check "
    .balign 4
    .asciz " Landed On World Obj "
    .balign 4
    .asciz " ob Obj %x  Defno %i \n\n"
    .balign 4
    .asciz " Object Hit "
    .balign 4
    .asciz " landed "
    .balign 4
    .asciz " Force Applied x %f y %f z%f \n"
    .balign 4
    .asciz " In ELEVATOR"
    .balign 4
    .asciz "Out of ELEVATOR"
    .balign 4
ro_E8:
    .word 0x3DCCCCCD  # 0.1f
ro_EC:
    .word 0x3DCCCCCD  # 0.1f
ro_F0:
    .word 0x3F7D70A4  # 0.99f
ro_F4:
    .word 0xBF8CCCCD  # -1.1f
ro_F8:
    .word 0x3C23D70A  # 0.01f
ro_FC:
    .word 0x3DCCCCCD  # 0.1f
ro_100:
    .word 0x461C4000  # 10000f
ro_104:
    .word 0x3DCCCCCD  # 0.1f
ro_108:
    .word 0xBE4CCCCD  # -0.2f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0xFFFF0000
    .word 0x00000001
    .word 0x00010000
    .word 0x0000FFFF
data_14:
    .word 0x00020003
    .word 0x00000001
    .word 0x00000000
