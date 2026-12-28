# DLL 274 (id 0x8041): DIMPushBlock (objects: DIMPushBlock, DIM2IceBlock, CCboulder, NWboulder, VFP_Block2, WM5pushcrate, NWSH_colpush, NWSH_colpushped ... (9))
# text 0x2B20, rodata 0x80, data 0x50, bss 0x0
.include "dll.inc"

dll_header 11, 1, 1
dll_ctor   DIMPushBlock_ctor
dll_dtor   DIMPushBlock_dtor
dll_export DIMPushBlock_setup  # 0
dll_export DIMPushBlock_control  # 1
dll_export DIMPushBlock_update  # 2
dll_export DIMPushBlock_print  # 3
dll_export DIMPushBlock_free  # 4
dll_export DIMPushBlock_getModelFlags  # 5
dll_export DIMPushBlock_getStateSize  # 6
dll_export DIMPushBlock_push  # 7
dll_export DIMPushBlock_isInReach  # 8
dll_export DIMPushBlock_setFlagBit  # 9
dll_export DIMPushBlock_isAtWall  # 10
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objSetOrder, 0x14
got_import objSetAnim, 0x18
got_import objAllocMessages, 0x1C
got_import mtxfTransformPoint, 0x20
got_import bitTableGet, 0x24
got_import gDLL_animseq, 0x28
got_import bitTableSet, 0x2C
got_import objGetHit, 0x30
got_import mapSaveObjectPosition, 0x34
got_import D_8008C958, 0x38
got_import objUpdateCarrierMatrix, 0x3C
got_import carrierToWorld, 0x40
got_import geomBoxOfSpheres, 0x44
got_import hitTrackCollect, 0x48
got_import hitTrackGetHeights, 0x4C
got_import arctan2f, 0x50
got_import objSetNextColour, 0x54
got_import objDrawModel, 0x58
got_import gDLL_amsfx, 0x5C
got_import objFreeObjectType, 0x60
got_import objGetPlayer, 0x64
got_import mathRnd, 0x68
got_import mtxfFromTransform, 0x6C
got_import objMove, 0x70
got_import objAdvanceAnim, 0x74
got_import objSendMessage, 0x78
got_import sqrtf, 0x7C
got_import objPopMessage, 0x80
got_import objFreeObject, 0x84
got_import hitLinesMove, 0x88
got_import bcopy, 0x8C
got_import objFindTexture, 0x90
got_import objGetNearestType, 0x94
got_import dllLoad, 0x98
got_import dllFree, 0x9C
got_import vec3fRotate, 0xA0
dll_gp_relocs
    .word DIMPushBlock_setup
    .word DIMPushBlock_control
    .word DIMPushBlock_update
    .word DIMPushBlock_print
    .word DIMPushBlock_free
    .word DIMPushBlock_push
    .word DIMPushBlock_isInReach
    .word DIMPushBlock_getAnimStep
    .word DIMPushBlock_handleMessages
    .word DIMPushBlock_seqCallback
    .word DIMPushBlock_collideCorners
    .word DIMPushBlock_makeMatrix
    .word DIMPushBlock_initShrineColumn
    .word DIMPushBlock_updateShrineColumn
    .word DIMPushBlock_updateSlidingBlock
    .word DIMPushBlock_checkSplash
dll_data_relocs
dll_got_end

dll_text

glabel DIMPushBlock_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DIMPushBlock_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DIMPushBlock_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x68
/* 0028 */ sw     $s5, 0x3C($sp)
/* 002C */ or     $s5, $a0, $zero
/* 0030 */ sw     $ra, 0x44($sp)
/* 0034 */ sw     $gp, 0x40($sp)
/* 0038 */ sw     $s4, 0x38($sp)
/* 003C */ sw     $s3, 0x34($sp)
/* 0040 */ sw     $s2, 0x30($sp)
/* 0044 */ sw     $s1, 0x2C($sp)
/* 0048 */ sw     $s0, 0x28($sp)
/* 004C */ sw     $a1, 0x6C($sp)
/* 0050 */ sw     $a2, 0x70($sp)
/* 0054 */ lw     $t6, 0x6C($sp)
/* 0058 */ or     $a0, $s5, $zero
/* 005C */ addiu  $a1, $zero, 0x6
/* 0060 */ lbu    $t7, 0x22($t6)
/* 0064 */ sll    $t8, $t7, 8
/* 0068 */ sh     $t8, 0x0($s5)
/* 006C */ lw     $t9, GOT_objAddObjectType($gp)
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $gp, 0x40($sp)
/* 007C */ or     $a0, $s5, $zero
/* 0080 */ addiu  $a1, $zero, 0x5A
/* 0084 */ lw     $t9, GOT_objSetOrder($gp)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x40($sp)
/* 0094 */ lb     $t6, 0xAD($s5)
/* 0098 */ lw     $t5, 0x7C($s5)
/* 009C */ lw     $t9, GOT_text($gp)
/* 00A0 */ lw     $v1, 0x6C($sp)
/* 00A4 */ sll    $t7, $t6, 2
/* 00A8 */ addiu  $t9, $t9, %lo(DIMPushBlock_seqCallback)
/* 00AC */ sw     $t9, 0xBC($s5)
/* 00B0 */ addu   $t8, $t5, $t7
/* 00B4 */ lw     $v0, 0x0($t8)
/* 00B8 */ lw     $s1, 0xB8($s5)
/* 00BC */ lw     $t9, 0x1C($v1)
/* 00C0 */ lw     $s0, 0x0($v0)
/* 00C4 */ mtc1   $zero, $f12
/* 00C8 */ sw     $t9, 0x84($s1)
/* 00CC */ lhu    $t6, 0x20($v1)
/* 00D0 */ mtc1   $t6, $f4
/* 00D4 */ bgez   $t6, .LEC
/* 00D8 */ cvt.s.w $f6, $f4
/* 00DC */ lui    $at, 0x4F80
/* 00E0 */ mtc1   $at, $f8
/* 00E4 */ nop
/* 00E8 */ add.s  $f6, $f6, $f8
.LEC:
/* 00EC */ lw     $at, GOT_ro($gp)
/* 00F0 */ mfc1   $a2, $f12
/* 00F4 */ or     $a0, $s5, $zero
/* 00F8 */ lwc1   $f10, %lo(ro_34)($at)
/* 00FC */ lui    $at, 0x4120
/* 0100 */ or     $a1, $zero, $zero
/* 0104 */ div.s  $f16, $f6, $f10
/* 0108 */ or     $a3, $zero, $zero
/* 010C */ swc1   $f16, 0x10($s1)
/* 0110 */ lw     $t5, 0x50($s5)
/* 0114 */ lwc1   $f18, 0x10($s1)
/* 0118 */ lwc1   $f4, 0x4($t5)
/* 011C */ mul.s  $f8, $f18, $f4
/* 0120 */ mtc1   $at, $f4
/* 0124 */ swc1   $f8, 0x10($s1)
/* 0128 */ lw     $t7, 0x0($v0)
/* 012C */ lwc1   $f16, 0x10($s1)
/* 0130 */ lh     $t8, 0x60($t7)
/* 0134 */ swc1   $f12, 0x14($s1)
/* 0138 */ mtc1   $t8, $f6
/* 013C */ nop
/* 0140 */ cvt.s.w $f10, $f6
/* 0144 */ mul.s  $f18, $f10, $f16
/* 0148 */ add.s  $f8, $f18, $f4
/* 014C */ swc1   $f8, 0xC($s1)
/* 0150 */ lh     $t9, 0x18($v1)
/* 0154 */ sh     $t9, 0x80($s1)
/* 0158 */ lw     $t9, GOT_objSetAnim($gp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x40($sp)
/* 0168 */ or     $a0, $s5, $zero
/* 016C */ addiu  $a1, $zero, 0x4
/* 0170 */ lw     $t9, GOT_objAllocMessages($gp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lh     $t4, 0x62($s0)
/* 0180 */ mtc1   $zero, $f12
/* 0184 */ lw     $gp, 0x40($sp)
/* 0188 */ addiu  $t3, $zero, 0x2710
/* 018C */ blez   $t4, .L1C8
/* 0190 */ or     $t1, $zero, $zero
/* 0194 */ or     $t0, $zero, $zero
/* 0198 */ lw     $a3, 0x4($s0)
/* 019C */ sll    $v1, $t4, 4
.L1A0:
/* 01A0 */ lh     $v0, 0x2($a3)
/* 01A4 */ addiu  $t0, $t0, 0x10
/* 01A8 */ slt    $at, $v0, $t3
/* 01AC */ beql   $at, $zero, .L1BC
/* 01B0 */ slt    $at, $t0, $v1
/* 01B4 */ or     $t3, $v0, $zero
/* 01B8 */ slt    $at, $t0, $v1
.L1BC:
/* 01BC */ bnez   $at, .L1A0
/* 01C0 */ addiu  $a3, $a3, 0x10
/* 01C4 */ or     $t1, $zero, $zero
.L1C8:
/* 01C8 */ blez   $t4, .L2FC
/* 01CC */ or     $t0, $zero, $zero
/* 01D0 */ addiu  $t2, $zero, 0xC
.L1D4:
/* 01D4 */ lw     $t6, 0x4($s0)
/* 01D8 */ addiu  $t1, $t1, 0x1
/* 01DC */ addu   $a3, $t6, $t0
/* 01E0 */ lh     $t5, 0x2($a3)
/* 01E4 */ bnel   $t3, $t5, .L2F0
/* 01E8 */ slt    $at, $t1, $t4
/* 01EC */ lb     $a1, 0x88($s1)
/* 01F0 */ or     $a2, $zero, $zero
/* 01F4 */ or     $v0, $zero, $zero
/* 01F8 */ blez   $a1, .L25C
/* 01FC */ nop
/* 0200 */ lh     $a0, 0x0($a3)
.L204:
/* 0204 */ multu  $v0, $t2
/* 0208 */ mflo   $t7
/* 020C */ addu   $v1, $s1, $t7
/* 0210 */ lwc1   $f6, 0x18($v1)
/* 0214 */ trunc.w.s $f10, $f6
/* 0218 */ mfc1   $t9, $f10
/* 021C */ nop
/* 0220 */ bnel   $a0, $t9, .L250
/* 0224 */ addiu  $v0, $v0, 0x1
/* 0228 */ lwc1   $f16, 0x20($v1)
/* 022C */ lh     $t6, 0x4($a3)
/* 0230 */ trunc.w.s $f18, $f16
/* 0234 */ mfc1   $t7, $f18
/* 0238 */ nop
/* 023C */ bnel   $t6, $t7, .L250
/* 0240 */ addiu  $v0, $v0, 0x1
/* 0244 */ addiu  $a2, $zero, 0x1
/* 0248 */ or     $v0, $a1, $zero
/* 024C */ addiu  $v0, $v0, 0x1
.L250:
/* 0250 */ slt    $at, $v0, $a1
/* 0254 */ bnez   $at, .L204
/* 0258 */ nop
.L25C:
/* 025C */ bnel   $a2, $zero, .L2F0
/* 0260 */ slt    $at, $t1, $t4
/* 0264 */ multu  $a1, $t2
/* 0268 */ lh     $t8, 0x0($a3)
/* 026C */ mtc1   $t8, $f4
/* 0270 */ nop
/* 0274 */ cvt.s.w $f8, $f4
/* 0278 */ mflo   $t9
/* 027C */ addu   $t5, $s1, $t9
/* 0280 */ swc1   $f8, 0x18($t5)
/* 0284 */ lw     $t6, 0x4($s0)
/* 0288 */ lb     $t9, 0x88($s1)
/* 028C */ addu   $t7, $t6, $t0
/* 0290 */ multu  $t9, $t2
/* 0294 */ lh     $t8, 0x2($t7)
/* 0298 */ mtc1   $t8, $f6
/* 029C */ nop
/* 02A0 */ cvt.s.w $f10, $f6
/* 02A4 */ mflo   $t5
/* 02A8 */ addu   $t6, $s1, $t5
/* 02AC */ swc1   $f10, 0x1C($t6)
/* 02B0 */ lw     $t7, 0x4($s0)
/* 02B4 */ lb     $t5, 0x88($s1)
/* 02B8 */ addu   $t8, $t7, $t0
/* 02BC */ multu  $t5, $t2
/* 02C0 */ lh     $t9, 0x4($t8)
/* 02C4 */ mtc1   $t9, $f16
/* 02C8 */ nop
/* 02CC */ cvt.s.w $f18, $f16
/* 02D0 */ mflo   $t6
/* 02D4 */ addu   $t7, $s1, $t6
/* 02D8 */ swc1   $f18, 0x20($t7)
/* 02DC */ lb     $t8, 0x88($s1)
/* 02E0 */ addiu  $t9, $t8, 0x1
/* 02E4 */ sb     $t9, 0x88($s1)
/* 02E8 */ lh     $t4, 0x62($s0)
/* 02EC */ slt    $at, $t1, $t4
.L2F0:
/* 02F0 */ bnez   $at, .L1D4
/* 02F4 */ addiu  $t0, $t0, 0x10
/* 02F8 */ or     $t1, $zero, $zero
.L2FC:
/* 02FC */ lb     $a1, 0x88($s1)
/* 0300 */ addiu  $t2, $zero, 0xC
/* 0304 */ addiu  $t5, $zero, 0x4
/* 0308 */ slti   $at, $a1, 0x5
/* 030C */ bnez   $at, .L31C
/* 0310 */ or     $s0, $s1, $zero
/* 0314 */ sb     $t5, 0x88($s1)
/* 0318 */ lb     $a1, 0x88($s1)
.L31C:
/* 031C */ lw     $v0, 0x58($s5)
/* 0320 */ addiu  $s2, $s1, 0x48
/* 0324 */ addiu  $s3, $s1, 0x4C
/* 0328 */ lbu    $t6, 0x10C($v0)
/* 032C */ lui    $at, 0x3F00
/* 0330 */ addiu  $t8, $t6, 0x2
/* 0334 */ sll    $t9, $t8, 6
/* 0338 */ addu   $t5, $v0, $t9
/* 033C */ blez   $a1, .L408
/* 0340 */ sw     $t5, 0x48($sp)
/* 0344 */ mtc1   $at, $f2
/* 0348 */ addiu  $s4, $s1, 0x50
.L34C:
/* 034C */ lwc1   $f0, 0x18($s0)
/* 0350 */ c.lt.s $f0, $f12
/* 0354 */ nop
/* 0358 */ bc1fl  .L370
/* 035C */ sub.s  $f8, $f0, $f2
/* 0360 */ add.s  $f4, $f0, $f2
/* 0364 */ b      .L378
/* 0368 */ swc1   $f4, 0x18($s0)
/* 036C */ sub.s  $f8, $f0, $f2
.L370:
/* 0370 */ swc1   $f8, 0x18($s0)
/* 0374 */ sb     $t1, 0xD8($s1)
.L378:
/* 0378 */ lwc1   $f0, 0x20($s0)
/* 037C */ c.lt.s $f0, $f12
/* 0380 */ nop
/* 0384 */ bc1fl  .L39C
/* 0388 */ sub.s  $f10, $f0, $f2
/* 038C */ add.s  $f6, $f0, $f2
/* 0390 */ b      .L3A4
/* 0394 */ swc1   $f6, 0x20($s0)
/* 0398 */ sub.s  $f10, $f0, $f2
.L39C:
/* 039C */ swc1   $f10, 0x20($s0)
/* 03A0 */ sb     $t1, 0xD6($s1)
.L3A4:
/* 03A4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 03A8 */ lw     $a1, 0x18($s0)
/* 03AC */ lw     $a2, 0x1C($s0)
/* 03B0 */ lw     $a3, 0x20($s0)
/* 03B4 */ sw     $t1, 0x58($sp)
/* 03B8 */ sw     $s4, 0x18($sp)
/* 03BC */ sw     $s3, 0x14($sp)
/* 03C0 */ sw     $s2, 0x10($sp)
/* 03C4 */ jalr   $t9
/* 03C8 */ lw     $a0, 0x48($sp)
/* 03CC */ lw     $t1, 0x58($sp)
/* 03D0 */ lb     $a1, 0x88($s1)
/* 03D4 */ lui    $at, 0x3F00
/* 03D8 */ mtc1   $at, $f2
/* 03DC */ addiu  $t1, $t1, 0x1
/* 03E0 */ mtc1   $zero, $f12
/* 03E4 */ slt    $at, $t1, $a1
/* 03E8 */ addiu  $s0, $s0, 0xC
/* 03EC */ addiu  $s2, $s2, 0xC
/* 03F0 */ addiu  $s3, $s3, 0xC
/* 03F4 */ addiu  $s4, $s4, 0xC
/* 03F8 */ lw     $gp, 0x40($sp)
/* 03FC */ bnez   $at, .L34C
/* 0400 */ addiu  $t2, $zero, 0xC
/* 0404 */ or     $t1, $zero, $zero
.L408:
/* 0408 */ blez   $a1, .L4E4
/* 040C */ addiu  $v1, $zero, 0xC
/* 0410 */ lbu    $v0, 0xD8($s1)
.L414:
/* 0414 */ beql   $t1, $v0, .L474
/* 0418 */ lbu    $v0, 0xD6($s1)
/* 041C */ multu  $t1, $t2
/* 0420 */ mflo   $t6
/* 0424 */ addu   $s0, $s1, $t6
/* 0428 */ lwc1   $f16, 0x18($s0)
/* 042C */ c.lt.s $f16, $f12
/* 0430 */ nop
/* 0434 */ bc1fl  .L474
/* 0438 */ lbu    $v0, 0xD6($s1)
/* 043C */ multu  $v0, $v1
/* 0440 */ lwc1   $f18, 0x20($s0)
/* 0444 */ trunc.w.s $f4, $f18
/* 0448 */ mfc1   $t8, $f4
/* 044C */ mflo   $t9
/* 0450 */ addu   $t5, $s1, $t9
/* 0454 */ lwc1   $f8, 0x20($t5)
/* 0458 */ trunc.w.s $f6, $f8
/* 045C */ mfc1   $t7, $f6
/* 0460 */ nop
/* 0464 */ bnel   $t8, $t7, .L474
/* 0468 */ lbu    $v0, 0xD6($s1)
/* 046C */ sb     $t1, 0xD9($s1)
/* 0470 */ lbu    $v0, 0xD6($s1)
.L474:
/* 0474 */ beql   $t1, $v0, .L4D4
/* 0478 */ lb     $t8, 0x88($s1)
/* 047C */ multu  $t1, $t2
/* 0480 */ mflo   $t9
/* 0484 */ addu   $s0, $s1, $t9
/* 0488 */ lwc1   $f10, 0x20($s0)
/* 048C */ c.lt.s $f10, $f12
/* 0490 */ nop
/* 0494 */ bc1fl  .L4D4
/* 0498 */ lb     $t8, 0x88($s1)
/* 049C */ multu  $v0, $v1
/* 04A0 */ lwc1   $f16, 0x18($s0)
/* 04A4 */ trunc.w.s $f18, $f16
/* 04A8 */ mfc1   $t6, $f18
/* 04AC */ mflo   $t8
/* 04B0 */ addu   $t7, $s1, $t8
/* 04B4 */ lwc1   $f4, 0x18($t7)
/* 04B8 */ trunc.w.s $f8, $f4
/* 04BC */ mfc1   $t5, $f8
/* 04C0 */ nop
/* 04C4 */ bnel   $t6, $t5, .L4D4
/* 04C8 */ lb     $t8, 0x88($s1)
/* 04CC */ sb     $t1, 0xD7($s1)
/* 04D0 */ lb     $t8, 0x88($s1)
.L4D4:
/* 04D4 */ addiu  $t1, $t1, 0x1
/* 04D8 */ slt    $at, $t1, $t8
/* 04DC */ bnel   $at, $zero, .L414
/* 04E0 */ lbu    $v0, 0xD8($s1)
.L4E4:
/* 04E4 */ lh     $v0, 0x46($s5)
/* 04E8 */ addiu  $at, $zero, 0x21E
/* 04EC */ beq    $v0, $at, .L504
/* 04F0 */ addiu  $at, $zero, 0x411
/* 04F4 */ beq    $v0, $at, .L524
/* 04F8 */ lw     $t7, 0x6C($sp)
/* 04FC */ b      .L548
/* 0500 */ lh     $a0, 0x18($t7)
.L504:
/* 0504 */ lw     $t9, GOT_text($gp)
/* 0508 */ or     $a0, $s5, $zero
/* 050C */ or     $a1, $s1, $zero
/* 0510 */ addiu  $t9, $t9, %lo(DIMPushBlock_initShrineColumn)
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ b      .L570
/* 0520 */ lw     $gp, 0x40($sp)
.L524:
/* 0524 */ lw     $t9, GOT_text($gp)
/* 0528 */ or     $a0, $s5, $zero
/* 052C */ or     $a1, $s1, $zero
/* 0530 */ addiu  $t9, $t9, %lo(DIMPushBlock_initShrineColumn)
/* 0534 */ jalr   $t9
/* 0538 */ nop
/* 053C */ b      .L570
/* 0540 */ lw     $gp, 0x40($sp)
/* 0544 */ lh     $a0, 0x18($t7)
.L548:
/* 0548 */ bltzl  $a0, .L574
/* 054C */ lw     $v0, 0x64($s5)
/* 0550 */ lw     $t9, GOT_bitTableGet($gp)
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ beqz   $v0, .L570
/* 0560 */ lw     $gp, 0x40($sp)
/* 0564 */ lhu    $t9, 0xD4($s1)
/* 0568 */ ori    $t6, $t9, 0x1
/* 056C */ sh     $t6, 0xD4($s1)
.L570:
/* 0570 */ lw     $v0, 0x64($s5)
.L574:
/* 0574 */ beql   $v0, $zero, .L5A4
/* 0578 */ lhu    $t8, 0xD4($s1)
/* 057C */ lw     $t5, 0x30($v0)
/* 0580 */ addiu  $t7, $zero, 0x60
/* 0584 */ addiu  $t6, $zero, 0x40
/* 0588 */ ori    $t8, $t5, 0xA10
/* 058C */ sw     $t8, 0x30($v0)
/* 0590 */ lw     $t9, 0x64($s5)
/* 0594 */ sb     $t7, 0x3A($t9)
/* 0598 */ lw     $t5, 0x64($s5)
/* 059C */ sb     $t6, 0x3B($t5)
/* 05A0 */ lhu    $t8, 0xD4($s1)
.L5A4:
/* 05A4 */ addiu  $at, $zero, 0x54A
/* 05A8 */ ori    $t7, $t8, 0x40
/* 05AC */ sh     $t7, 0xD4($s1)
/* 05B0 */ lh     $t9, 0x46($s5)
/* 05B4 */ bnel   $t9, $at, .L618
/* 05B8 */ lw     $ra, 0x44($sp)
/* 05BC */ lw     $t9, GOT_bitTableGet($gp)
/* 05C0 */ lh     $a0, 0x80($s1)
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ beqz   $v0, .L614
/* 05D0 */ lw     $gp, 0x40($sp)
/* 05D4 */ lw     $at, GOT_ro($gp)
/* 05D8 */ lwc1   $f6, %lo(ro_38)($at)
/* 05DC */ lw     $at, GOT_ro($gp)
/* 05E0 */ swc1   $f6, 0xC($s5)
/* 05E4 */ lwc1   $f10, %lo(ro_3C)($at)
/* 05E8 */ lw     $at, GOT_ro($gp)
/* 05EC */ swc1   $f10, 0x10($s5)
/* 05F0 */ lwc1   $f16, %lo(ro_40)($at)
/* 05F4 */ sh     $zero, 0x4($s5)
/* 05F8 */ sh     $zero, 0x2($s5)
/* 05FC */ swc1   $f16, 0x14($s5)
/* 0600 */ lhu    $t6, 0xD4($s1)
/* 0604 */ andi   $t8, $t6, 0xFFFB
/* 0608 */ sh     $t8, 0xD4($s1)
/* 060C */ ori    $t7, $t8, 0x80
/* 0610 */ sh     $t7, 0xD4($s1)
.L614:
/* 0614 */ lw     $ra, 0x44($sp)
.L618:
/* 0618 */ lw     $s0, 0x28($sp)
/* 061C */ lw     $s1, 0x2C($sp)
/* 0620 */ lw     $s2, 0x30($sp)
/* 0624 */ lw     $s3, 0x34($sp)
/* 0628 */ lw     $s4, 0x38($sp)
/* 062C */ lw     $s5, 0x3C($sp)
/* 0630 */ jr     $ra
/* 0634 */ addiu  $sp, $sp, 0x68

# export 1
glabel DIMPushBlock_control
/* 0638 */ lui    $gp, 0x0
/* 063C */ ori    $gp, $gp, 0x0
/* 0640 */ nop
/* 0644 */ addiu  $sp, $sp, -0x40
/* 0648 */ sw     $s0, 0x20($sp)
/* 064C */ or     $s0, $a0, $zero
/* 0650 */ sw     $ra, 0x2C($sp)
/* 0654 */ sw     $gp, 0x28($sp)
/* 0658 */ sw     $s1, 0x24($sp)
/* 065C */ lw     $s1, 0xB8($s0)
/* 0660 */ addiu  $at, $zero, -0x3
/* 0664 */ mtc1   $zero, $f4
/* 0668 */ lhu    $t6, 0xD4($s1)
/* 066C */ and    $t7, $t6, $at
/* 0670 */ sh     $t7, 0xD4($s1)
/* 0674 */ lwc1   $f6, 0x28($s0)
/* 0678 */ ori    $t9, $t7, 0x2
/* 067C */ c.eq.s $f4, $f6
/* 0680 */ nop
/* 0684 */ bc1tl  .L694
/* 0688 */ lbu    $t0, 0xAF($s0)
/* 068C */ sh     $t9, 0xD4($s1)
/* 0690 */ lbu    $t0, 0xAF($s0)
.L694:
/* 0694 */ andi   $t1, $t0, 0x4
/* 0698 */ beql   $t1, $zero, .L700
/* 069C */ lh     $v0, 0x46($s0)
/* 06A0 */ lw     $t9, GOT_bitTableGet($gp)
/* 06A4 */ addiu  $a0, $zero, 0x913
/* 06A8 */ jalr   $t9
/* 06AC */ nop
/* 06B0 */ bnez   $v0, .L6FC
/* 06B4 */ lw     $gp, 0x28($sp)
/* 06B8 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 06BC */ or     $a0, $zero, $zero
/* 06C0 */ or     $a1, $s0, $zero
/* 06C4 */ lw     $t2, 0x0($t2)
/* 06C8 */ addiu  $a2, $zero, -0x1
/* 06CC */ lw     $t3, 0x0($t2)
/* 06D0 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ lw     $gp, 0x28($sp)
/* 06E0 */ addiu  $a0, $zero, 0x913
/* 06E4 */ addiu  $a1, $zero, 0x1
/* 06E8 */ lw     $t9, GOT_bitTableSet($gp)
/* 06EC */ jalr   $t9
/* 06F0 */ nop
/* 06F4 */ b      .L868
/* 06F8 */ lw     $gp, 0x28($sp)
.L6FC:
/* 06FC */ lh     $v0, 0x46($s0)
.L700:
/* 0700 */ addiu  $at, $zero, 0x108
/* 0704 */ beq    $v0, $at, .L828
/* 0708 */ addiu  $at, $zero, 0x21E
/* 070C */ beq    $v0, $at, .L72C
/* 0710 */ addiu  $at, $zero, 0x411
/* 0714 */ beq    $v0, $at, .L754
/* 0718 */ addiu  $at, $zero, 0x54A
/* 071C */ beq    $v0, $at, .L77C
/* 0720 */ or     $a0, $s0, $zero
/* 0724 */ b      .L844
/* 0728 */ nop
.L72C:
/* 072C */ lw     $t9, GOT_text($gp)
/* 0730 */ or     $a0, $s0, $zero
/* 0734 */ or     $a1, $s1, $zero
/* 0738 */ addiu  $t9, $t9, %lo(DIMPushBlock_updateShrineColumn)
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ beqz   $v0, .L844
/* 0748 */ lw     $gp, 0x28($sp)
/* 074C */ b      .L86C
/* 0750 */ lw     $ra, 0x2C($sp)
.L754:
/* 0754 */ lw     $t9, GOT_text($gp)
/* 0758 */ or     $a0, $s0, $zero
/* 075C */ or     $a1, $s1, $zero
/* 0760 */ addiu  $t9, $t9, %lo(DIMPushBlock_updateShrineColumn)
/* 0764 */ jalr   $t9
/* 0768 */ nop
/* 076C */ beqz   $v0, .L844
/* 0770 */ lw     $gp, 0x28($sp)
/* 0774 */ b      .L86C
/* 0778 */ lw     $ra, 0x2C($sp)
.L77C:
/* 077C */ lw     $t9, GOT_objGetHit($gp)
/* 0780 */ addiu  $a1, $sp, 0x34
/* 0784 */ or     $a2, $zero, $zero
/* 0788 */ jalr   $t9
/* 078C */ or     $a3, $zero, $zero
/* 0790 */ beqz   $v0, .L7C0
/* 0794 */ lw     $gp, 0x28($sp)
/* 0798 */ lw     $t4, 0x34($sp)
/* 079C */ beql   $t4, $zero, .L7C4
/* 07A0 */ lhu    $t6, 0xD4($s1)
/* 07A4 */ lh     $t5, 0x46($t4)
/* 07A8 */ addiu  $at, $zero, 0x3C5
/* 07AC */ bne    $t5, $at, .L7C0
/* 07B0 */ lui    $at, 0x42C8
/* 07B4 */ mtc1   $at, $f8
/* 07B8 */ b      .L808
/* 07BC */ swc1   $f8, 0x14($s1)
.L7C0:
/* 07C0 */ lhu    $t6, 0xD4($s1)
.L7C4:
/* 07C4 */ andi   $t7, $t6, 0x80
/* 07C8 */ beqz   $t7, .L808
/* 07CC */ nop
/* 07D0 */ beqz   $v0, .L808
/* 07D4 */ lw     $t8, 0x34($sp)
/* 07D8 */ beqz   $t8, .L808
/* 07DC */ nop
/* 07E0 */ lh     $t0, 0x46($t8)
/* 07E4 */ addiu  $at, $zero, 0x14B
/* 07E8 */ bne    $t0, $at, .L808
/* 07EC */ nop
/* 07F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 07F4 */ addiu  $a0, $zero, 0x4FA
/* 07F8 */ addiu  $a1, $zero, 0x1
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ lw     $gp, 0x28($sp)
.L808:
/* 0808 */ lw     $t9, GOT_text($gp)
/* 080C */ or     $a0, $s0, $zero
/* 0810 */ or     $a1, $s1, $zero
/* 0814 */ addiu  $t9, $t9, %lo(DIMPushBlock_updateSlidingBlock)
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ b      .L844
/* 0824 */ lw     $gp, 0x28($sp)
.L828:
/* 0828 */ lw     $t9, GOT_text($gp)
/* 082C */ or     $a0, $s0, $zero
/* 0830 */ or     $a1, $s1, $zero
/* 0834 */ addiu  $t9, $t9, %lo(DIMPushBlock_checkSplash)
/* 0838 */ jalr   $t9
/* 083C */ nop
/* 0840 */ lw     $gp, 0x28($sp)
.L844:
/* 0844 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0848 */ lwc1   $f10, 0x14($s0)
/* 084C */ lw     $a0, 0x4C($s0)
/* 0850 */ lb     $a1, 0xAC($s0)
/* 0854 */ lw     $a2, 0xC($s0)
/* 0858 */ lw     $a3, 0x10($s0)
/* 085C */ jalr   $t9
/* 0860 */ swc1   $f10, 0x10($sp)
/* 0864 */ lw     $gp, 0x28($sp)
.L868:
/* 0868 */ lw     $ra, 0x2C($sp)
.L86C:
/* 086C */ lw     $s0, 0x20($sp)
/* 0870 */ lw     $s1, 0x24($sp)
/* 0874 */ jr     $ra
/* 0878 */ addiu  $sp, $sp, 0x40

# export 2
glabel DIMPushBlock_update
/* 087C */ lui    $gp, 0x0
/* 0880 */ ori    $gp, $gp, 0x0
/* 0884 */ nop
/* 0888 */ addiu  $sp, $sp, -0x110
/* 088C */ sw     $s2, 0x2C($sp)
/* 0890 */ or     $s2, $a0, $zero
/* 0894 */ sw     $ra, 0x3C($sp)
/* 0898 */ sw     $gp, 0x38($sp)
/* 089C */ sw     $s4, 0x34($sp)
/* 08A0 */ sw     $s3, 0x30($sp)
/* 08A4 */ sw     $s1, 0x28($sp)
/* 08A8 */ sw     $s0, 0x24($sp)
/* 08AC */ lw     $t7, GOT_data($gp)
/* 08B0 */ addiu  $t6, $sp, 0x64
/* 08B4 */ addiu  $t7, $t7, %lo(data_30)
/* 08B8 */ lw     $at, 0x0($t7)
/* 08BC */ lw     $t4, 0x4($t7)
/* 08C0 */ sw     $at, 0x0($t6)
/* 08C4 */ sw     $t4, 0x4($t6)
/* 08C8 */ lw     $t4, 0xC($t7)
/* 08CC */ lw     $at, 0x8($t7)
/* 08D0 */ sw     $t4, 0xC($t6)
/* 08D4 */ sw     $at, 0x8($t6)
/* 08D8 */ lh     $v0, 0x46($s2)
/* 08DC */ addiu  $at, $zero, 0x21E
/* 08E0 */ lw     $s4, 0xB8($s2)
/* 08E4 */ beq    $v0, $at, .L904
/* 08E8 */ addiu  $at, $zero, 0x411
/* 08EC */ beq    $v0, $at, .L924
/* 08F0 */ addiu  $at, $zero, 0x54A
/* 08F4 */ beql   $v0, $at, .L940
/* 08F8 */ lhu    $t5, 0xD4($s4)
/* 08FC */ b      .L940
/* 0900 */ lhu    $t5, 0xD4($s4)
.L904:
/* 0904 */ lw     $t9, GOT_bitTableGet($gp)
/* 0908 */ lh     $a0, 0x80($s4)
/* 090C */ jalr   $t9
/* 0910 */ nop
/* 0914 */ beqz   $v0, .L93C
/* 0918 */ lw     $gp, 0x38($sp)
/* 091C */ b      .LEC8
/* 0920 */ lw     $ra, 0x3C($sp)
.L924:
/* 0924 */ lw     $t9, GOT_bitTableGet($gp)
/* 0928 */ lh     $a0, 0x80($s4)
/* 092C */ jalr   $t9
/* 0930 */ nop
/* 0934 */ bnez   $v0, .LEC4
/* 0938 */ lw     $gp, 0x38($sp)
.L93C:
/* 093C */ lhu    $t5, 0xD4($s4)
.L940:
/* 0940 */ andi   $t9, $t5, 0x4
/* 0944 */ beqz   $t9, .L984
/* 0948 */ nop
/* 094C */ lw     $v0, GOT_D_8008C958($gp)
/* 0950 */ lw     $at, GOT_ro($gp)
/* 0954 */ lwc1   $f10, 0x28($s2)
/* 0958 */ lwc1   $f6, 0x0($v0)
/* 095C */ lwc1   $f4, %lo(ro_44)($at)
/* 0960 */ mul.s  $f8, $f4, $f6
/* 0964 */ sub.s  $f4, $f10, $f8
/* 0968 */ swc1   $f4, 0x28($s2)
/* 096C */ lwc1   $f6, 0x28($s2)
/* 0970 */ lwc1   $f10, 0x0($v0)
/* 0974 */ lwc1   $f4, 0x10($s2)
/* 0978 */ mul.s  $f8, $f6, $f10
/* 097C */ add.s  $f6, $f4, $f8
/* 0980 */ swc1   $f6, 0x10($s2)
.L984:
/* 0984 */ lw     $t9, GOT_objUpdateCarrierMatrix($gp)
/* 0988 */ or     $a0, $s2, $zero
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lb     $t8, 0x88($s4)
/* 0998 */ lw     $gp, 0x38($sp)
/* 099C */ or     $s3, $zero, $zero
/* 09A0 */ blez   $t8, .LA10
/* 09A4 */ or     $s0, $s4, $zero
/* 09A8 */ addiu  $s1, $sp, 0x8C
/* 09AC */ addiu  $v0, $sp, 0x90
/* 09B0 */ addiu  $v1, $sp, 0x94
.L9B4:
/* 09B4 */ lwc1   $f12, 0x18($s0)
/* 09B8 */ lwc1   $f14, 0x1C($s0)
/* 09BC */ lw     $a2, 0x20($s0)
/* 09C0 */ lw     $t9, GOT_carrierToWorld($gp)
/* 09C4 */ sw     $v1, 0x4C($sp)
/* 09C8 */ sw     $v0, 0x50($sp)
/* 09CC */ sw     $s2, 0x18($sp)
/* 09D0 */ sw     $v1, 0x14($sp)
/* 09D4 */ sw     $v0, 0x10($sp)
/* 09D8 */ jalr   $t9
/* 09DC */ or     $a3, $s1, $zero
/* 09E0 */ lb     $t6, 0x88($s4)
/* 09E4 */ lw     $v0, 0x50($sp)
/* 09E8 */ lw     $v1, 0x4C($sp)
/* 09EC */ addiu  $s3, $s3, 0x1
/* 09F0 */ slt    $at, $s3, $t6
/* 09F4 */ addiu  $s0, $s0, 0xC
/* 09F8 */ addiu  $s1, $s1, 0xC
/* 09FC */ lw     $gp, 0x38($sp)
/* 0A00 */ addiu  $v0, $v0, 0xC
/* 0A04 */ bnez   $at, .L9B4
/* 0A08 */ addiu  $v1, $v1, 0xC
/* 0A0C */ or     $s3, $zero, $zero
.LA10:
/* 0A10 */ lhu    $t7, 0xD4($s4)
/* 0A14 */ addiu  $s0, $sp, 0x74
/* 0A18 */ or     $a0, $s0, $zero
/* 0A1C */ andi   $t4, $t7, 0x2
/* 0A20 */ beqz   $t4, .LE40
/* 0A24 */ addiu  $a1, $s4, 0x48
/* 0A28 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 0A2C */ addiu  $t5, $zero, 0x4
/* 0A30 */ sw     $t5, 0x10($sp)
/* 0A34 */ addiu  $a2, $sp, 0x8C
/* 0A38 */ jalr   $t9
/* 0A3C */ addiu  $a3, $sp, 0x64
/* 0A40 */ lw     $gp, 0x38($sp)
/* 0A44 */ or     $a0, $s2, $zero
/* 0A48 */ or     $a1, $s0, $zero
/* 0A4C */ lw     $t9, GOT_hitTrackCollect($gp)
/* 0A50 */ or     $a2, $zero, $zero
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ lb     $t9, 0x88($s4)
/* 0A60 */ mtc1   $zero, $f18
/* 0A64 */ lw     $gp, 0x38($sp)
/* 0A68 */ or     $t2, $zero, $zero
/* 0A6C */ or     $t1, $zero, $zero
/* 0A70 */ blez   $t9, .LCC8
/* 0A74 */ mov.s  $f16, $f18
/* 0A78 */ addiu  $s1, $sp, 0x8C
/* 0A7C */ addiu  $s0, $sp, 0xDC
.LA80:
/* 0A80 */ lwc1   $f0, 0x4($s1)
/* 0A84 */ lw     $a1, 0x0($s1)
/* 0A88 */ lw     $a3, 0x8($s1)
/* 0A8C */ swc1   $f0, 0x0($s0)
/* 0A90 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0A94 */ addiu  $t8, $sp, 0x10C
/* 0A98 */ addiu  $t6, $zero, -0x1
/* 0A9C */ mfc1   $a2, $f0
/* 0AA0 */ sw     $t6, 0x14($sp)
/* 0AA4 */ sw     $t8, 0x10($sp)
/* 0AA8 */ swc1   $f16, 0xEC($sp)
/* 0AAC */ swc1   $f18, 0xD8($sp)
/* 0AB0 */ sw     $t2, 0xC0($sp)
/* 0AB4 */ sw     $t1, 0xBC($sp)
/* 0AB8 */ sb     $zero, 0x10A($sp)
/* 0ABC */ sw     $zero, 0x18($sp)
/* 0AC0 */ or     $a0, $s2, $zero
/* 0AC4 */ jalr   $t9
/* 0AC8 */ or     $t0, $zero, $zero
/* 0ACC */ lui    $at, 0x4120
/* 0AD0 */ sll    $a1, $v0, 24
/* 0AD4 */ sll    $a0, $v0, 24
/* 0AD8 */ sra    $t7, $a1, 24
/* 0ADC */ mtc1   $at, $f14
/* 0AE0 */ mtc1   $zero, $f18
/* 0AE4 */ sra    $t4, $a0, 24
/* 0AE8 */ or     $a1, $t7, $zero
/* 0AEC */ lw     $gp, 0x38($sp)
/* 0AF0 */ lb     $t0, 0x10A($sp)
/* 0AF4 */ lw     $t1, 0xBC($sp)
/* 0AF8 */ lw     $t2, 0xC0($sp)
/* 0AFC */ addiu  $t3, $zero, 0xE
/* 0B00 */ lwc1   $f12, 0xD8($sp)
/* 0B04 */ lwc1   $f16, 0xEC($sp)
/* 0B08 */ beqz   $t4, .LCA8
/* 0B0C */ or     $a0, $t4, $zero
/* 0B10 */ blez   $t4, .LCA8
/* 0B14 */ or     $v0, $zero, $zero
/* 0B18 */ andi   $v1, $t4, 0x1
/* 0B1C */ beql   $v1, $zero, .LBA4
/* 0B20 */ lw     $a2, 0x10C($sp)
/* 0B24 */ lw     $v1, 0x10C($sp)
/* 0B28 */ lw     $v0, 0x0($v1)
/* 0B2C */ lb     $t5, 0x14($v0)
/* 0B30 */ bnel   $t3, $t5, .LB64
/* 0B34 */ lwc1   $f8, 0x4($s1)
/* 0B38 */ lwc1   $f10, 0x0($v0)
/* 0B3C */ lwc1   $f4, 0x10($s2)
/* 0B40 */ sub.s  $f2, $f10, $f4
/* 0B44 */ c.lt.s $f18, $f2
/* 0B48 */ nop
/* 0B4C */ bc1fl  .LB98
/* 0B50 */ addiu  $v0, $zero, 0x1
/* 0B54 */ add.s  $f12, $f18, $f2
/* 0B58 */ b      .LB94
/* 0B5C */ addiu  $t1, $t1, 0x1
/* 0B60 */ lwc1   $f8, 0x4($s1)
.LB64:
/* 0B64 */ lwc1   $f0, 0x0($v0)
/* 0B68 */ add.s  $f6, $f8, $f14
/* 0B6C */ c.lt.s $f0, $f6
/* 0B70 */ nop
/* 0B74 */ bc1fl  .LB98
/* 0B78 */ addiu  $v0, $zero, 0x1
/* 0B7C */ swc1   $f0, 0x0($s0)
/* 0B80 */ lw     $t9, 0x0($v1)
/* 0B84 */ addiu  $t2, $t2, 0x1
/* 0B88 */ addiu  $t0, $zero, 0x1
/* 0B8C */ lwc1   $f10, 0x0($t9)
/* 0B90 */ add.s  $f16, $f16, $f10
.LB94:
/* 0B94 */ addiu  $v0, $zero, 0x1
.LB98:
/* 0B98 */ beql   $v0, $a0, .LCAC
/* 0B9C */ lb     $t8, 0x88($s4)
/* 0BA0 */ lw     $a2, 0x10C($sp)
.LBA4:
/* 0BA4 */ sll    $t8, $v0, 2
/* 0BA8 */ sll    $t6, $a1, 2
/* 0BAC */ addu   $a0, $t6, $a2
/* 0BB0 */ addu   $v1, $a2, $t8
/* 0BB4 */ lw     $v0, 0x0($v1)
.LBB8:
/* 0BB8 */ lb     $t7, 0x14($v0)
/* 0BBC */ bne    $t3, $t7, .LBEC
/* 0BC0 */ nop
/* 0BC4 */ lwc1   $f4, 0x0($v0)
/* 0BC8 */ lwc1   $f8, 0x10($s2)
/* 0BCC */ sub.s  $f2, $f4, $f8
/* 0BD0 */ c.lt.s $f18, $f2
/* 0BD4 */ nop
/* 0BD8 */ bc1fl  .LC2C
/* 0BDC */ lw     $v0, 0x4($v1)
/* 0BE0 */ add.s  $f12, $f12, $f2
/* 0BE4 */ b      .LC28
/* 0BE8 */ addiu  $t1, $t1, 0x1
.LBEC:
/* 0BEC */ bnel   $t0, $zero, .LC2C
/* 0BF0 */ lw     $v0, 0x4($v1)
/* 0BF4 */ lwc1   $f6, 0x4($s1)
/* 0BF8 */ lwc1   $f0, 0x0($v0)
/* 0BFC */ add.s  $f10, $f6, $f14
/* 0C00 */ c.lt.s $f0, $f10
/* 0C04 */ nop
/* 0C08 */ bc1fl  .LC2C
/* 0C0C */ lw     $v0, 0x4($v1)
/* 0C10 */ swc1   $f0, 0x0($s0)
/* 0C14 */ lw     $t4, 0x0($v1)
/* 0C18 */ addiu  $t2, $t2, 0x1
/* 0C1C */ addiu  $t0, $zero, 0x1
/* 0C20 */ lwc1   $f4, 0x0($t4)
/* 0C24 */ add.s  $f16, $f16, $f4
.LC28:
/* 0C28 */ lw     $v0, 0x4($v1)
.LC2C:
/* 0C2C */ lb     $t5, 0x14($v0)
/* 0C30 */ bne    $t3, $t5, .LC60
/* 0C34 */ nop
/* 0C38 */ lwc1   $f8, 0x0($v0)
/* 0C3C */ lwc1   $f6, 0x10($s2)
/* 0C40 */ sub.s  $f0, $f8, $f6
/* 0C44 */ c.lt.s $f18, $f0
/* 0C48 */ nop
/* 0C4C */ bc1fl  .LCA0
/* 0C50 */ addiu  $v1, $v1, 0x8
/* 0C54 */ add.s  $f12, $f12, $f0
/* 0C58 */ b      .LC9C
/* 0C5C */ addiu  $t1, $t1, 0x1
.LC60:
/* 0C60 */ bnel   $t0, $zero, .LCA0
/* 0C64 */ addiu  $v1, $v1, 0x8
/* 0C68 */ lwc1   $f10, 0x4($s1)
/* 0C6C */ lwc1   $f0, 0x0($v0)
/* 0C70 */ add.s  $f4, $f10, $f14
/* 0C74 */ c.lt.s $f0, $f4
/* 0C78 */ nop
/* 0C7C */ bc1fl  .LCA0
/* 0C80 */ addiu  $v1, $v1, 0x8
/* 0C84 */ swc1   $f0, 0x0($s0)
/* 0C88 */ lw     $t9, 0x4($v1)
/* 0C8C */ addiu  $t2, $t2, 0x1
/* 0C90 */ addiu  $t0, $zero, 0x1
/* 0C94 */ lwc1   $f8, 0x0($t9)
/* 0C98 */ add.s  $f16, $f16, $f8
.LC9C:
/* 0C9C */ addiu  $v1, $v1, 0x8
.LCA0:
/* 0CA0 */ bnel   $v1, $a0, .LBB8
/* 0CA4 */ lw     $v0, 0x0($v1)
.LCA8:
/* 0CA8 */ lb     $t8, 0x88($s4)
.LCAC:
/* 0CAC */ addiu  $s3, $s3, 0x1
/* 0CB0 */ addiu  $s1, $s1, 0xC
/* 0CB4 */ slt    $at, $s3, $t8
/* 0CB8 */ bnez   $at, .LA80
/* 0CBC */ addiu  $s0, $s0, 0x4
/* 0CC0 */ or     $s3, $zero, $zero
/* 0CC4 */ swc1   $f12, 0xD8($sp)
.LCC8:
/* 0CC8 */ lwc1   $f6, 0xC8($s4)
/* 0CCC */ lwc1   $f12, 0xD8($sp)
/* 0CD0 */ beqz   $t1, .LCF0
/* 0CD4 */ swc1   $f6, 0xCC($s4)
/* 0CD8 */ mtc1   $t1, $f10
/* 0CDC */ nop
/* 0CE0 */ cvt.s.w $f4, $f10
/* 0CE4 */ div.s  $f8, $f12, $f4
/* 0CE8 */ b      .LCF4
/* 0CEC */ swc1   $f8, 0xC8($s4)
.LCF0:
/* 0CF0 */ swc1   $f18, 0xC8($s4)
.LCF4:
/* 0CF4 */ beql   $t2, $zero, .LE38
/* 0CF8 */ lhu    $t7, 0xD4($s4)
/* 0CFC */ mtc1   $t2, $f6
/* 0D00 */ swc1   $f18, 0x28($s2)
/* 0D04 */ addiu  $v1, $zero, 0xC
/* 0D08 */ cvt.s.w $f10, $f6
/* 0D0C */ addiu  $s1, $sp, 0xDC
/* 0D10 */ div.s  $f4, $f16, $f10
/* 0D14 */ swc1   $f4, 0x10($s2)
/* 0D18 */ lbu    $s0, 0xD6($s4)
/* 0D1C */ multu  $s0, $v1
/* 0D20 */ sll    $t6, $s0, 2
/* 0D24 */ addu   $t7, $s1, $t6
/* 0D28 */ lwc1   $f8, 0x0($t7)
/* 0D2C */ swc1   $f8, 0xF8($sp)
/* 0D30 */ mflo   $t4
/* 0D34 */ addu   $t5, $s4, $t4
/* 0D38 */ lwc1   $f6, 0x20($t5)
/* 0D3C */ swc1   $f6, 0xF0($sp)
/* 0D40 */ lbu    $s0, 0xD7($s4)
/* 0D44 */ lwc1   $f8, 0xF0($sp)
/* 0D48 */ multu  $s0, $v1
/* 0D4C */ sll    $t9, $s0, 2
/* 0D50 */ addu   $t8, $s1, $t9
/* 0D54 */ lwc1   $f10, 0x0($t8)
/* 0D58 */ lw     $t9, GOT_arctan2f($gp)
/* 0D5C */ swc1   $f10, 0xFC($sp)
/* 0D60 */ mflo   $t6
/* 0D64 */ addu   $t7, $s4, $t6
/* 0D68 */ lwc1   $f4, 0x20($t7)
/* 0D6C */ swc1   $f4, 0xF4($sp)
/* 0D70 */ lwc1   $f6, 0xF4($sp)
/* 0D74 */ lwc1   $f4, 0xF8($sp)
/* 0D78 */ sub.s  $f14, $f8, $f6
/* 0D7C */ lwc1   $f8, 0xFC($sp)
/* 0D80 */ sub.s  $f12, $f4, $f8
/* 0D84 */ swc1   $f14, 0xF0($sp)
/* 0D88 */ jalr   $t9
/* 0D8C */ swc1   $f12, 0xF8($sp)
/* 0D90 */ lw     $gp, 0x38($sp)
/* 0D94 */ negu   $t4, $v0
/* 0D98 */ sh     $t4, 0x2($s2)
/* 0D9C */ lbu    $s0, 0xD8($s4)
/* 0DA0 */ addiu  $v1, $zero, 0xC
/* 0DA4 */ lwc1   $f14, 0xF0($sp)
/* 0DA8 */ multu  $s0, $v1
/* 0DAC */ sll    $t5, $s0, 2
/* 0DB0 */ addu   $t9, $s1, $t5
/* 0DB4 */ lwc1   $f4, 0x0($t9)
/* 0DB8 */ swc1   $f4, 0xF8($sp)
/* 0DBC */ mflo   $t8
/* 0DC0 */ addu   $t6, $s4, $t8
/* 0DC4 */ lwc1   $f8, 0x18($t6)
/* 0DC8 */ swc1   $f8, 0x100($sp)
/* 0DCC */ lbu    $s0, 0xD9($s4)
/* 0DD0 */ lwc1   $f4, 0x100($sp)
/* 0DD4 */ multu  $s0, $v1
/* 0DD8 */ sll    $t7, $s0, 2
/* 0DDC */ addu   $t4, $s1, $t7
/* 0DE0 */ lwc1   $f6, 0x0($t4)
/* 0DE4 */ swc1   $f6, 0xFC($sp)
/* 0DE8 */ mflo   $t5
/* 0DEC */ addu   $t9, $s4, $t5
/* 0DF0 */ lwc1   $f10, 0x18($t9)
/* 0DF4 */ lw     $t9, GOT_arctan2f($gp)
/* 0DF8 */ swc1   $f10, 0x104($sp)
/* 0DFC */ lwc1   $f8, 0x104($sp)
/* 0E00 */ lwc1   $f10, 0xF8($sp)
/* 0E04 */ sub.s  $f6, $f4, $f8
/* 0E08 */ lwc1   $f4, 0xFC($sp)
/* 0E0C */ sub.s  $f12, $f10, $f4
/* 0E10 */ swc1   $f6, 0x100($sp)
/* 0E14 */ jalr   $t9
/* 0E18 */ swc1   $f12, 0xF8($sp)
/* 0E1C */ lw     $gp, 0x38($sp)
/* 0E20 */ sh     $v0, 0x4($s2)
/* 0E24 */ lhu    $t8, 0xD4($s4)
/* 0E28 */ andi   $t6, $t8, 0xFFF3
/* 0E2C */ b      .LE40
/* 0E30 */ sh     $t6, 0xD4($s4)
/* 0E34 */ lhu    $t7, 0xD4($s4)
.LE38:
/* 0E38 */ ori    $t4, $t7, 0xC
/* 0E3C */ sh     $t4, 0xD4($s4)
.LE40:
/* 0E40 */ lw     $t9, GOT_objUpdateCarrierMatrix($gp)
/* 0E44 */ or     $a0, $s2, $zero
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lb     $t5, 0x88($s4)
/* 0E54 */ lw     $gp, 0x38($sp)
/* 0E58 */ or     $s0, $s4, $zero
/* 0E5C */ blez   $t5, .LEC4
/* 0E60 */ addiu  $s1, $s4, 0x48
/* 0E64 */ addiu  $v0, $s4, 0x4C
/* 0E68 */ addiu  $v1, $s4, 0x50
.LE6C:
/* 0E6C */ lwc1   $f12, 0x18($s0)
/* 0E70 */ lwc1   $f14, 0x1C($s0)
/* 0E74 */ lw     $a2, 0x20($s0)
/* 0E78 */ lw     $t9, GOT_carrierToWorld($gp)
/* 0E7C */ sw     $v1, 0x4C($sp)
/* 0E80 */ sw     $v0, 0x50($sp)
/* 0E84 */ sw     $s2, 0x18($sp)
/* 0E88 */ sw     $v1, 0x14($sp)
/* 0E8C */ sw     $v0, 0x10($sp)
/* 0E90 */ jalr   $t9
/* 0E94 */ or     $a3, $s1, $zero
/* 0E98 */ lb     $t9, 0x88($s4)
/* 0E9C */ lw     $v0, 0x50($sp)
/* 0EA0 */ lw     $v1, 0x4C($sp)
/* 0EA4 */ addiu  $s3, $s3, 0x1
/* 0EA8 */ slt    $at, $s3, $t9
/* 0EAC */ addiu  $s0, $s0, 0xC
/* 0EB0 */ addiu  $s1, $s1, 0xC
/* 0EB4 */ lw     $gp, 0x38($sp)
/* 0EB8 */ addiu  $v0, $v0, 0xC
/* 0EBC */ bnez   $at, .LE6C
/* 0EC0 */ addiu  $v1, $v1, 0xC
.LEC4:
/* 0EC4 */ lw     $ra, 0x3C($sp)
.LEC8:
/* 0EC8 */ lw     $s0, 0x24($sp)
/* 0ECC */ lw     $s1, 0x28($sp)
/* 0ED0 */ lw     $s2, 0x2C($sp)
/* 0ED4 */ lw     $s3, 0x30($sp)
/* 0ED8 */ lw     $s4, 0x34($sp)
/* 0EDC */ jr     $ra
/* 0EE0 */ addiu  $sp, $sp, 0x110

# export 3
glabel DIMPushBlock_print
/* 0EE4 */ lui    $gp, 0x0
/* 0EE8 */ ori    $gp, $gp, 0x0
/* 0EEC */ nop
/* 0EF0 */ addiu  $sp, $sp, -0x28
/* 0EF4 */ sw     $ra, 0x24($sp)
/* 0EF8 */ sw     $gp, 0x20($sp)
/* 0EFC */ sw     $a0, 0x28($sp)
/* 0F00 */ sw     $a1, 0x2C($sp)
/* 0F04 */ sw     $a2, 0x30($sp)
/* 0F08 */ sw     $a3, 0x34($sp)
/* 0F0C */ lb     $t6, 0x3F($sp)
/* 0F10 */ lw     $t7, 0x28($sp)
/* 0F14 */ beql   $t6, $zero, .L104C
/* 0F18 */ lw     $ra, 0x24($sp)
/* 0F1C */ lh     $v1, 0x46($t7)
/* 0F20 */ addiu  $at, $zero, 0x21E
/* 0F24 */ lw     $v0, 0xB8($t7)
/* 0F28 */ beq    $v1, $at, .LF48
/* 0F2C */ addiu  $at, $zero, 0x411
/* 0F30 */ beq    $v1, $at, .LF68
/* 0F34 */ addiu  $at, $zero, 0x54A
/* 0F38 */ beql   $v1, $at, .LF8C
/* 0F3C */ lwc1   $f0, 0x14($v0)
/* 0F40 */ b      .LFF4
/* 0F44 */ lw     $t8, 0x28($sp)
.LF48:
/* 0F48 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F4C */ lh     $a0, 0x80($v0)
/* 0F50 */ jalr   $t9
/* 0F54 */ nop
/* 0F58 */ beqz   $v0, .LFF0
/* 0F5C */ lw     $gp, 0x20($sp)
/* 0F60 */ b      .L104C
/* 0F64 */ lw     $ra, 0x24($sp)
.LF68:
/* 0F68 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F6C */ lh     $a0, 0x80($v0)
/* 0F70 */ jalr   $t9
/* 0F74 */ nop
/* 0F78 */ beqz   $v0, .LFF0
/* 0F7C */ lw     $gp, 0x20($sp)
/* 0F80 */ b      .L104C
/* 0F84 */ lw     $ra, 0x24($sp)
/* 0F88 */ lwc1   $f0, 0x14($v0)
.LF8C:
/* 0F8C */ mtc1   $zero, $f4
/* 0F90 */ nop
/* 0F94 */ c.lt.s $f4, $f0
/* 0F98 */ nop
/* 0F9C */ bc1fl  .LFF4
/* 0FA0 */ lw     $t8, 0x28($sp)
/* 0FA4 */ lw     $at, GOT_D_8008C958($gp)
/* 0FA8 */ mtc1   $zero, $f2
/* 0FAC */ addiu  $a0, $zero, 0xC8
/* 0FB0 */ lwc1   $f6, 0x0($at)
/* 0FB4 */ sub.s  $f8, $f0, $f6
/* 0FB8 */ swc1   $f8, 0x14($v0)
/* 0FBC */ lwc1   $f10, 0x14($v0)
/* 0FC0 */ c.le.s $f10, $f2
/* 0FC4 */ nop
/* 0FC8 */ bc1f   .LFD8
/* 0FCC */ nop
/* 0FD0 */ b      .LFF0
/* 0FD4 */ swc1   $f2, 0x14($v0)
.LFD8:
/* 0FD8 */ lw     $t9, GOT_objSetNextColour($gp)
/* 0FDC */ or     $a1, $zero, $zero
/* 0FE0 */ or     $a2, $zero, $zero
/* 0FE4 */ jalr   $t9
/* 0FE8 */ addiu  $a3, $zero, 0xFF
/* 0FEC */ lw     $gp, 0x20($sp)
.LFF0:
/* 0FF0 */ lw     $t8, 0x28($sp)
.LFF4:
/* 0FF4 */ lui    $at, 0x3F80
/* 0FF8 */ mtc1   $at, $f16
/* 0FFC */ lb     $t0, 0xAD($t8)
/* 1000 */ lw     $t9, 0x7C($t8)
/* 1004 */ sll    $t1, $t0, 2
/* 1008 */ addu   $t2, $t9, $t1
/* 100C */ lw     $v1, 0x0($t2)
/* 1010 */ lw     $v0, 0x0($v1)
/* 1014 */ lbu    $t3, 0x71($v0)
/* 1018 */ ori    $t4, $t3, 0x2
/* 101C */ sb     $t4, 0x71($v0)
/* 1020 */ lw     $t9, GOT_objDrawModel($gp)
/* 1024 */ lw     $t5, 0x38($sp)
/* 1028 */ lw     $a3, 0x34($sp)
/* 102C */ lw     $a2, 0x30($sp)
/* 1030 */ lw     $a1, 0x2C($sp)
/* 1034 */ lw     $a0, 0x28($sp)
/* 1038 */ swc1   $f16, 0x14($sp)
/* 103C */ jalr   $t9
/* 1040 */ sw     $t5, 0x10($sp)
/* 1044 */ lw     $gp, 0x20($sp)
/* 1048 */ lw     $ra, 0x24($sp)
.L104C:
/* 104C */ addiu  $sp, $sp, 0x28
/* 1050 */ jr     $ra
/* 1054 */ nop

# export 4
glabel DIMPushBlock_free
/* 1058 */ lui    $gp, 0x0
/* 105C */ ori    $gp, $gp, 0x0
/* 1060 */ nop
/* 1064 */ addiu  $sp, $sp, -0x30
/* 1068 */ sw     $s1, 0x20($sp)
/* 106C */ or     $s1, $a0, $zero
/* 1070 */ sw     $ra, 0x2C($sp)
/* 1074 */ sw     $gp, 0x28($sp)
/* 1078 */ sw     $s2, 0x24($sp)
/* 107C */ sw     $s0, 0x1C($sp)
/* 1080 */ sw     $a1, 0x34($sp)
/* 1084 */ lh     $v0, 0x46($s1)
/* 1088 */ addiu  $at, $zero, 0x21E
/* 108C */ lw     $s0, 0x4C($s1)
/* 1090 */ beq    $v0, $at, .L10AC
/* 1094 */ lw     $s2, 0xB8($s1)
/* 1098 */ addiu  $at, $zero, 0x411
/* 109C */ beq    $v0, $at, .L10C8
/* 10A0 */ nop
/* 10A4 */ b      .L10E4
/* 10A8 */ or     $a0, $s0, $zero
.L10AC:
/* 10AC */ lw     $t9, GOT_bitTableSet($gp)
/* 10B0 */ lh     $a0, 0x80($s2)
/* 10B4 */ or     $a1, $zero, $zero
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ b      .L1110
/* 10C4 */ lw     $gp, 0x28($sp)
.L10C8:
/* 10C8 */ lw     $t9, GOT_bitTableSet($gp)
/* 10CC */ lh     $a0, 0x80($s2)
/* 10D0 */ or     $a1, $zero, $zero
/* 10D4 */ jalr   $t9
/* 10D8 */ nop
/* 10DC */ b      .L1110
/* 10E0 */ lw     $gp, 0x28($sp)
.L10E4:
/* 10E4 */ lh     $t6, 0x18($s0)
/* 10E8 */ bltzl  $t6, .L1114
/* 10EC */ lw     $a0, 0x78($s2)
/* 10F0 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 10F4 */ lwc1   $f4, 0x10($s0)
/* 10F8 */ lb     $a1, 0xAC($s1)
/* 10FC */ lw     $a2, 0x8($s0)
/* 1100 */ lw     $a3, 0xC($s0)
/* 1104 */ jalr   $t9
/* 1108 */ swc1   $f4, 0x10($sp)
/* 110C */ lw     $gp, 0x28($sp)
.L1110:
/* 1110 */ lw     $a0, 0x78($s2)
.L1114:
/* 1114 */ beqz   $a0, .L113C
/* 1118 */ nop
/* 111C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 1120 */ lw     $t7, 0x0($t7)
/* 1124 */ lw     $t8, 0x0($t7)
/* 1128 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 112C */ jalr   $t9
/* 1130 */ nop
/* 1134 */ lw     $gp, 0x28($sp)
/* 1138 */ sw     $zero, 0x78($s2)
.L113C:
/* 113C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 1140 */ or     $a0, $s1, $zero
/* 1144 */ addiu  $a1, $zero, 0x6
/* 1148 */ jalr   $t9
/* 114C */ nop
/* 1150 */ lw     $gp, 0x28($sp)
/* 1154 */ lw     $ra, 0x2C($sp)
/* 1158 */ lw     $s0, 0x1C($sp)
/* 115C */ lw     $s1, 0x20($sp)
/* 1160 */ lw     $s2, 0x24($sp)
/* 1164 */ jr     $ra
/* 1168 */ addiu  $sp, $sp, 0x30

# export 5
glabel DIMPushBlock_getModelFlags
/* 116C */ sw     $a0, 0x0($sp)
/* 1170 */ addiu  $v0, $zero, 0x48
/* 1174 */ jr     $ra
/* 1178 */ nop

# export 6
glabel DIMPushBlock_getStateSize
/* 117C */ sw     $a0, 0x0($sp)
/* 1180 */ sw     $a1, 0x4($sp)
/* 1184 */ addiu  $v0, $zero, 0xDC
/* 1188 */ jr     $ra
/* 118C */ nop

# moves with the pusher's animation, keeps corners out of walls, tells the pusher how far it is off
# export 7
glabel DIMPushBlock_push
/* 1190 */ lui    $gp, 0x0
/* 1194 */ ori    $gp, $gp, 0x0
/* 1198 */ nop
/* 119C */ addiu  $sp, $sp, -0x140
/* 11A0 */ sw     $s5, 0x38($sp)
/* 11A4 */ sw     $s3, 0x30($sp)
/* 11A8 */ sw     $s1, 0x28($sp)
/* 11AC */ sw     $s0, 0x24($sp)
/* 11B0 */ or     $s0, $a2, $zero
/* 11B4 */ or     $s1, $a1, $zero
/* 11B8 */ or     $s3, $a3, $zero
/* 11BC */ or     $s5, $a0, $zero
/* 11C0 */ sw     $ra, 0x44($sp)
/* 11C4 */ sw     $gp, 0x40($sp)
/* 11C8 */ sw     $s6, 0x3C($sp)
/* 11CC */ sw     $s4, 0x34($sp)
/* 11D0 */ sw     $s2, 0x2C($sp)
/* 11D4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 11D8 */ lw     $t6, 0x4C($s5)
/* 11DC */ jalr   $t9
/* 11E0 */ sw     $t6, 0x13C($sp)
/* 11E4 */ sw     $v0, 0x60($sp)
/* 11E8 */ lw     $s6, 0xB8($s5)
/* 11EC */ slti   $at, $s0, 0x2
/* 11F0 */ lw     $gp, 0x40($sp)
/* 11F4 */ beqz   $at, .L1208
/* 11F8 */ sb     $zero, 0xEB($sp)
/* 11FC */ slti   $at, $s0, -0x1
/* 1200 */ beql   $at, $zero, .L15F8
/* 1204 */ lw     $v0, 0x58($s5)
.L1208:
/* 1208 */ lhu    $v0, 0xD4($s6)
/* 120C */ andi   $t7, $v0, 0x8
/* 1210 */ bnez   $t7, .L15F4
/* 1214 */ ori    $t8, $v0, 0x2
/* 1218 */ bgez   $s0, .L1234
/* 121C */ sh     $t8, 0xD4($s6)
/* 1220 */ lw     $t9, GOT_data($gp)
/* 1224 */ negu   $s0, $s0
/* 1228 */ addiu  $t9, $t9, %lo(data_10)
/* 122C */ b      .L1240
/* 1230 */ sw     $t9, 0x68($sp)
.L1234:
/* 1234 */ lw     $t0, GOT_data($gp)
/* 1238 */ addiu  $t0, $t0, %lo(data_0)
/* 123C */ sw     $t0, 0x68($sp)
.L1240:
/* 1240 */ lw     $t1, 0x68($sp)
/* 1244 */ sll    $t2, $s0, 2
/* 1248 */ lh     $t4, 0xA0($s5)
/* 124C */ addu   $t3, $t1, $t2
/* 1250 */ lw     $a1, 0x0($t3)
/* 1254 */ beql   $t4, $a1, .L1290
/* 1258 */ lwc1   $f0, 0x98($s1)
/* 125C */ lw     $t9, GOT_objSetAnim($gp)
/* 1260 */ or     $a0, $s5, $zero
/* 1264 */ addiu  $a2, $zero, 0x0
/* 1268 */ jalr   $t9
/* 126C */ or     $a3, $zero, $zero
/* 1270 */ lwc1   $f4, 0x98($s1)
/* 1274 */ lw     $gp, 0x40($sp)
/* 1278 */ swc1   $f4, 0x138($sp)
/* 127C */ lhu    $t5, 0xD4($s6)
/* 1280 */ ori    $t6, $t5, 0x20
/* 1284 */ b      .L12C0
/* 1288 */ sh     $t6, 0xD4($s6)
/* 128C */ lwc1   $f0, 0x98($s1)
.L1290:
/* 1290 */ lwc1   $f2, 0x98($s5)
/* 1294 */ lui    $at, 0x3F80
/* 1298 */ c.le.s $f2, $f0
/* 129C */ nop
/* 12A0 */ bc1fl  .L12B8
/* 12A4 */ mtc1   $at, $f8
/* 12A8 */ sub.s  $f6, $f0, $f2
/* 12AC */ b      .L12C0
/* 12B0 */ swc1   $f6, 0x138($sp)
/* 12B4 */ mtc1   $at, $f8
.L12B8:
/* 12B8 */ nop
/* 12BC */ swc1   $f8, 0x138($sp)
.L12C0:
/* 12C0 */ lw     $at, GOT_ro($gp)
/* 12C4 */ lwc1   $f16, 0x98($s5)
/* 12C8 */ lwc1   $f10, %lo(ro_48)($at)
/* 12CC */ c.lt.s $f10, $f16
/* 12D0 */ nop
/* 12D4 */ bc1fl  .L1394
/* 12D8 */ lwc1   $f18, 0x8($s1)
/* 12DC */ lhu    $t7, 0xD4($s6)
/* 12E0 */ andi   $t8, $t7, 0x20
/* 12E4 */ beql   $t8, $zero, .L1394
/* 12E8 */ lwc1   $f18, 0x8($s1)
/* 12EC */ lw     $s2, GOT_gDLL_amsfx($gp)
/* 12F0 */ sw     $zero, 0x10($sp)
/* 12F4 */ sw     $zero, 0x14($sp)
/* 12F8 */ lw     $t9, 0x0($s2)
/* 12FC */ sw     $zero, 0x18($sp)
/* 1300 */ or     $a0, $s5, $zero
/* 1304 */ lw     $t0, 0x0($t9)
/* 1308 */ addiu  $a1, $zero, 0x43E
/* 130C */ addiu  $a2, $zero, 0x7F
/* 1310 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 1314 */ or     $a3, $zero, $zero
/* 1318 */ jalr   $t9
/* 131C */ nop
/* 1320 */ lw     $gp, 0x40($sp)
/* 1324 */ beqz   $v0, .L1384
/* 1328 */ or     $s0, $v0, $zero
/* 132C */ lw     $t9, GOT_mathRnd($gp)
/* 1330 */ addiu  $a0, $zero, -0x32
/* 1334 */ addiu  $a1, $zero, 0x32
/* 1338 */ jalr   $t9
/* 133C */ nop
/* 1340 */ mtc1   $v0, $f18
/* 1344 */ lui    $at, 0x44FA
/* 1348 */ mtc1   $at, $f6
/* 134C */ cvt.s.w $f4, $f18
/* 1350 */ lw     $t1, 0x0($s2)
/* 1354 */ lui    $at, 0x3F80
/* 1358 */ mtc1   $at, $f10
/* 135C */ lw     $t2, 0x0($t1)
/* 1360 */ lw     $gp, 0x40($sp)
/* 1364 */ div.s  $f8, $f4, $f6
/* 1368 */ lw     $t9, 0x18($t2)  # gDLL_amsfx[5]
/* 136C */ or     $a0, $s0, $zero
/* 1370 */ add.s  $f16, $f8, $f10
/* 1374 */ mfc1   $a1, $f16
/* 1378 */ jalr   $t9
/* 137C */ nop
/* 1380 */ lw     $gp, 0x40($sp)
.L1384:
/* 1384 */ lhu    $t3, 0xD4($s6)
/* 1388 */ andi   $t4, $t3, 0xFFDF
/* 138C */ sh     $t4, 0xD4($s6)
/* 1390 */ lwc1   $f18, 0x8($s1)
.L1394:
/* 1394 */ lw     $t9, GOT_text($gp)
/* 1398 */ or     $a0, $s5, $zero
/* 139C */ swc1   $f18, 0x8($s5)
/* 13A0 */ addiu  $t9, $t9, %lo(DIMPushBlock_getAnimStep)
/* 13A4 */ lw     $a2, 0x138($sp)
/* 13A8 */ or     $a1, $s6, $zero
/* 13AC */ jalr   $t9
/* 13B0 */ addiu  $a3, $sp, 0x134
/* 13B4 */ lhu    $t5, 0xD4($s6)
/* 13B8 */ mtc1   $zero, $f0
/* 13BC */ lw     $gp, 0x40($sp)
/* 13C0 */ andi   $t6, $t5, 0x80
/* 13C4 */ beqz   $t6, .L13D8
/* 13C8 */ addiu  $s0, $sp, 0xF4
/* 13CC */ mtc1   $zero, $f4
/* 13D0 */ nop
/* 13D4 */ swc1   $f4, 0x134($sp)
.L13D8:
/* 13D8 */ lw     $t7, 0x50($s5)
/* 13DC */ lui    $at, 0x3F80
/* 13E0 */ mtc1   $at, $f8
/* 13E4 */ lwc1   $f6, 0x4($t7)
/* 13E8 */ or     $a0, $s0, $zero
/* 13EC */ addiu  $a1, $sp, 0xCC
/* 13F0 */ swc1   $f6, 0x8($s5)
/* 13F4 */ lh     $t8, 0x0($s1)
/* 13F8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 13FC */ sh     $zero, 0xCE($sp)
/* 1400 */ sh     $zero, 0xD0($sp)
/* 1404 */ swc1   $f0, 0xD8($sp)
/* 1408 */ swc1   $f0, 0xDC($sp)
/* 140C */ swc1   $f0, 0xE0($sp)
/* 1410 */ swc1   $f8, 0xD4($sp)
/* 1414 */ jalr   $t9
/* 1418 */ sh     $t8, 0xCC($sp)
/* 141C */ lw     $gp, 0x40($sp)
/* 1420 */ mtc1   $zero, $f0
/* 1424 */ addiu  $t0, $s5, 0x24
/* 1428 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 142C */ addiu  $t1, $sp, 0x138
/* 1430 */ addiu  $t2, $s5, 0x2C
/* 1434 */ mfc1   $a1, $f0
/* 1438 */ mfc1   $a2, $f0
/* 143C */ sw     $t2, 0x18($sp)
/* 1440 */ sw     $t1, 0x14($sp)
/* 1444 */ sw     $t0, 0x10($sp)
/* 1448 */ or     $a0, $s0, $zero
/* 144C */ jalr   $t9
/* 1450 */ lw     $a3, 0x134($sp)
/* 1454 */ lw     $gp, 0x40($sp)
/* 1458 */ or     $a0, $s5, $zero
/* 145C */ lw     $a1, 0x24($s5)
/* 1460 */ lw     $t9, GOT_objMove($gp)
/* 1464 */ addiu  $a2, $zero, 0x0
/* 1468 */ lw     $a3, 0x2C($s5)
/* 146C */ jalr   $t9
/* 1470 */ nop
/* 1474 */ lwc1   $f10, 0xC($s1)
/* 1478 */ lwc1   $f16, 0xC($s5)
/* 147C */ lw     $gp, 0x40($sp)
/* 1480 */ or     $a0, $s5, $zero
/* 1484 */ sub.s  $f18, $f10, $f16
/* 1488 */ swc1   $f18, 0x0($s3)
/* 148C */ lwc1   $f6, 0x14($s5)
/* 1490 */ lwc1   $f4, 0x14($s1)
/* 1494 */ lw     $t9, 0x150($sp)
/* 1498 */ sub.s  $f8, $f4, $f6
/* 149C */ swc1   $f8, 0x0($t9)
/* 14A0 */ lw     $t9, GOT_objUpdateCarrierMatrix($gp)
/* 14A4 */ jalr   $t9
/* 14A8 */ nop
/* 14AC */ lb     $t3, 0x88($s6)
/* 14B0 */ lw     $gp, 0x40($sp)
/* 14B4 */ or     $s2, $zero, $zero
/* 14B8 */ blez   $t3, .L1558
/* 14BC */ or     $s0, $s6, $zero
/* 14C0 */ addiu  $s1, $sp, 0x9C
/* 14C4 */ addiu  $s3, $sp, 0xA0
/* 14C8 */ addiu  $s4, $sp, 0xA4
/* 14CC */ addiu  $v0, $sp, 0x6C
.L14D0:
/* 14D0 */ lw     $t9, GOT_carrierToWorld($gp)
/* 14D4 */ lwc1   $f12, 0x18($s0)
/* 14D8 */ lwc1   $f14, 0x1C($s0)
/* 14DC */ lw     $a2, 0x20($s0)
/* 14E0 */ sw     $v0, 0x48($sp)
/* 14E4 */ sw     $s5, 0x18($sp)
/* 14E8 */ sw     $s4, 0x14($sp)
/* 14EC */ sw     $s3, 0x10($sp)
/* 14F0 */ jalr   $t9
/* 14F4 */ or     $a3, $s1, $zero
/* 14F8 */ lwc1   $f10, 0xC($s5)
/* 14FC */ lwc1   $f16, 0x0($s1)
/* 1500 */ lw     $v0, 0x48($sp)
/* 1504 */ lw     $gp, 0x40($sp)
/* 1508 */ sub.s  $f18, $f10, $f16
/* 150C */ lwc1   $f6, 0x4($s1)
/* 1510 */ lwc1   $f16, 0x8($s1)
/* 1514 */ addiu  $s2, $s2, 0x1
/* 1518 */ swc1   $f18, 0x0($v0)
/* 151C */ lwc1   $f4, 0x10($s5)
/* 1520 */ addiu  $s0, $s0, 0xC
/* 1524 */ addiu  $s1, $s1, 0xC
/* 1528 */ sub.s  $f8, $f4, $f6
/* 152C */ addiu  $s3, $s3, 0xC
/* 1530 */ addiu  $s4, $s4, 0xC
/* 1534 */ addiu  $v0, $v0, 0xC
/* 1538 */ swc1   $f8, -0x8($v0)
/* 153C */ lwc1   $f10, 0x14($s5)
/* 1540 */ sub.s  $f18, $f10, $f16
/* 1544 */ swc1   $f18, -0x4($v0)
/* 1548 */ lb     $t4, 0x88($s6)
/* 154C */ slt    $at, $s2, $t4
/* 1550 */ bnez   $at, .L14D0
/* 1554 */ nop
.L1558:
/* 1558 */ lw     $t9, GOT_text($gp)
/* 155C */ or     $a0, $s5, $zero
/* 1560 */ or     $a1, $s6, $zero
/* 1564 */ addiu  $t9, $t9, %lo(DIMPushBlock_collideCorners)
/* 1568 */ jalr   $t9
/* 156C */ nop
/* 1570 */ lw     $gp, 0x40($sp)
/* 1574 */ or     $a0, $s5, $zero
/* 1578 */ lw     $t9, GOT_objUpdateCarrierMatrix($gp)
/* 157C */ jalr   $t9
/* 1580 */ nop
/* 1584 */ lw     $gp, 0x40($sp)
/* 1588 */ lw     $t5, 0x68($sp)
/* 158C */ lw     $t6, GOT_data($gp)
/* 1590 */ addiu  $t6, $t6, %lo(data_10)
/* 1594 */ bne    $t5, $t6, .L15EC
/* 1598 */ nop
/* 159C */ lhu    $v0, 0xD4($s6)
/* 15A0 */ andi   $t7, $v0, 0x1
/* 15A4 */ beqz   $t7, .L15EC
/* 15A8 */ andi   $t8, $v0, 0xFFFE
/* 15AC */ sh     $t8, 0xD4($s6)
/* 15B0 */ lw     $t0, 0x13C($sp)
/* 15B4 */ lh     $a0, 0x18($t0)
/* 15B8 */ bltz   $a0, .L15EC
/* 15BC */ nop
/* 15C0 */ lh     $v0, 0x46($s5)
/* 15C4 */ addiu  $at, $zero, 0x21E
/* 15C8 */ beq    $v0, $at, .L15EC
/* 15CC */ addiu  $at, $zero, 0x411
/* 15D0 */ beq    $v0, $at, .L15EC
/* 15D4 */ nop
/* 15D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 15DC */ or     $a1, $zero, $zero
/* 15E0 */ jalr   $t9
/* 15E4 */ nop
/* 15E8 */ lw     $gp, 0x40($sp)
.L15EC:
/* 15EC */ b      .L16B0
/* 15F0 */ lh     $v1, 0x46($s5)
.L15F4:
/* 15F4 */ lw     $v0, 0x58($s5)
.L15F8:
/* 15F8 */ lb     $t4, 0x88($s6)
/* 15FC */ or     $s2, $zero, $zero
/* 1600 */ lbu    $t1, 0x10C($v0)
/* 1604 */ or     $s0, $s6, $zero
/* 1608 */ addiu  $s1, $s6, 0x48
/* 160C */ addiu  $t9, $t1, 0x2
/* 1610 */ sll    $t3, $t9, 6
/* 1614 */ blez   $t4, .L1670
/* 1618 */ addu   $a0, $v0, $t3
/* 161C */ addiu  $s3, $s6, 0x4C
/* 1620 */ addiu  $s4, $s6, 0x50
/* 1624 */ sw     $a0, 0xF0($sp)
.L1628:
/* 1628 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 162C */ lw     $a1, 0x18($s0)
/* 1630 */ lw     $a2, 0x1C($s0)
/* 1634 */ lw     $a3, 0x20($s0)
/* 1638 */ lw     $a0, 0xF0($sp)
/* 163C */ sw     $s4, 0x18($sp)
/* 1640 */ sw     $s3, 0x14($sp)
/* 1644 */ jalr   $t9
/* 1648 */ sw     $s1, 0x10($sp)
/* 164C */ lb     $t5, 0x88($s6)
/* 1650 */ addiu  $s2, $s2, 0x1
/* 1654 */ addiu  $s0, $s0, 0xC
/* 1658 */ slt    $at, $s2, $t5
/* 165C */ addiu  $s1, $s1, 0xC
/* 1660 */ addiu  $s3, $s3, 0xC
/* 1664 */ addiu  $s4, $s4, 0xC
/* 1668 */ bnez   $at, .L1628
/* 166C */ lw     $gp, 0x40($sp)
.L1670:
/* 1670 */ lw     $t9, GOT_objSetAnim($gp)
/* 1674 */ or     $a0, $s5, $zero
/* 1678 */ or     $a1, $zero, $zero
/* 167C */ addiu  $a2, $zero, 0x0
/* 1680 */ jalr   $t9
/* 1684 */ or     $a3, $zero, $zero
/* 1688 */ lw     $gp, 0x40($sp)
/* 168C */ or     $a0, $s5, $zero
/* 1690 */ addiu  $a1, $zero, 0x0
/* 1694 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1698 */ lui    $a2, 0x3F80
/* 169C */ or     $a3, $zero, $zero
/* 16A0 */ jalr   $t9
/* 16A4 */ nop
/* 16A8 */ lw     $gp, 0x40($sp)
/* 16AC */ lh     $v1, 0x46($s5)
.L16B0:
/* 16B0 */ addiu  $at, $zero, 0x54A
/* 16B4 */ bnel   $v1, $at, .L172C
/* 16B8 */ lhu    $t0, 0xD4($s6)
/* 16BC */ mtc1   $zero, $f4
/* 16C0 */ lwc1   $f6, 0x14($s6)
/* 16C4 */ lw     $a0, 0x60($sp)
/* 16C8 */ c.lt.s $f4, $f6
/* 16CC */ nop
/* 16D0 */ bc1fl  .L172C
/* 16D4 */ lhu    $t0, 0xD4($s6)
/* 16D8 */ lw     $t7, 0x68($a0)
/* 16DC */ lw     $t8, 0x0($t7)
/* 16E0 */ lw     $t9, 0xCC($t8)
/* 16E4 */ jalr   $t9
/* 16E8 */ nop
/* 16EC */ addiu  $at, $zero, 0x1D7
/* 16F0 */ beq    $v0, $at, .L1728
/* 16F4 */ lw     $gp, 0x40($sp)
/* 16F8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 16FC */ jalr   $t9
/* 1700 */ nop
/* 1704 */ lw     $gp, 0x40($sp)
/* 1708 */ lui    $a1, 0x6
/* 170C */ ori    $a1, $a1, 0x4
/* 1710 */ lw     $t9, GOT_objSendMessage($gp)
/* 1714 */ or     $a0, $v0, $zero
/* 1718 */ or     $a2, $s5, $zero
/* 171C */ jalr   $t9
/* 1720 */ addiu  $a3, $zero, 0x1
/* 1724 */ lw     $gp, 0x40($sp)
.L1728:
/* 1728 */ lhu    $t0, 0xD4($s6)
.L172C:
/* 172C */ addiu  $t2, $zero, 0x2
/* 1730 */ andi   $t1, $t0, 0x8
/* 1734 */ beql   $t1, $zero, .L1744
/* 1738 */ lb     $v0, 0xEB($sp)
/* 173C */ sb     $t2, 0xEB($sp)
/* 1740 */ lb     $v0, 0xEB($sp)
.L1744:
/* 1744 */ lw     $ra, 0x44($sp)
/* 1748 */ lw     $s0, 0x24($sp)
/* 174C */ lw     $s1, 0x28($sp)
/* 1750 */ lw     $s2, 0x2C($sp)
/* 1754 */ lw     $s3, 0x30($sp)
/* 1758 */ lw     $s4, 0x34($sp)
/* 175C */ lw     $s5, 0x38($sp)
/* 1760 */ lw     $s6, 0x3C($sp)
/* 1764 */ jr     $ra
/* 1768 */ addiu  $sp, $sp, 0x140

# is an object within the reach of the block?
# export 8
glabel DIMPushBlock_isInReach
/* 176C */ lui    $gp, 0x0
/* 1770 */ ori    $gp, $gp, 0x0
/* 1774 */ nop
/* 1778 */ addiu  $sp, $sp, -0x38
/* 177C */ sw     $ra, 0x1C($sp)
/* 1780 */ sw     $gp, 0x18($sp)
/* 1784 */ lw     $t6, 0xB8($a0)
/* 1788 */ lw     $t9, GOT_sqrtf($gp)
/* 178C */ sw     $t6, 0x24($sp)
/* 1790 */ lwc1   $f6, 0xC($a0)
/* 1794 */ lwc1   $f4, 0xC($a1)
/* 1798 */ sub.s  $f8, $f4, $f6
/* 179C */ swc1   $f8, 0x2C($sp)
/* 17A0 */ lwc1   $f16, 0x10($a0)
/* 17A4 */ lwc1   $f10, 0x10($a1)
/* 17A8 */ sub.s  $f18, $f10, $f16
/* 17AC */ lwc1   $f10, 0x2C($sp)
/* 17B0 */ swc1   $f18, 0x30($sp)
/* 17B4 */ lwc1   $f6, 0x14($a0)
/* 17B8 */ lwc1   $f4, 0x14($a1)
/* 17BC */ mul.s  $f16, $f10, $f10
/* 17C0 */ lwc1   $f18, 0x30($sp)
/* 17C4 */ sub.s  $f8, $f4, $f6
/* 17C8 */ mul.s  $f4, $f18, $f18
/* 17CC */ swc1   $f8, 0x34($sp)
/* 17D0 */ lwc1   $f8, 0x34($sp)
/* 17D4 */ mul.s  $f10, $f8, $f8
/* 17D8 */ add.s  $f6, $f16, $f4
/* 17DC */ jalr   $t9
/* 17E0 */ add.s  $f12, $f10, $f6
/* 17E4 */ lw     $t7, 0x24($sp)
/* 17E8 */ lw     $gp, 0x18($sp)
/* 17EC */ or     $v0, $zero, $zero
/* 17F0 */ lwc1   $f18, 0xC($t7)
/* 17F4 */ lw     $ra, 0x1C($sp)
/* 17F8 */ c.lt.s $f0, $f18
/* 17FC */ nop
/* 1800 */ bc1f   .L180C
/* 1804 */ nop
/* 1808 */ addiu  $v0, $zero, 0x1
.L180C:
/* 180C */ jr     $ra
/* 1810 */ addiu  $sp, $sp, 0x38

# sets bit n of a mask; nothing else in the DLL reads it
# export 9
glabel DIMPushBlock_setFlagBit
/* 1814 */ lw     $v0, 0xB8($a0)
/* 1818 */ addiu  $t7, $zero, 0x1
/* 181C */ sllv   $t8, $t7, $a1
/* 1820 */ lw     $t6, 0x7C($v0)
/* 1824 */ or     $t9, $t6, $t8
/* 1828 */ sw     $t9, 0x7C($v0)
/* 182C */ jr     $ra
/* 1830 */ nop

# has a corner touched the target wall (flag 1)?
# export 10
glabel DIMPushBlock_isAtWall
/* 1834 */ lw     $v1, 0xB8($a0)
/* 1838 */ lhu    $v0, 0xD4($v1)
/* 183C */ andi   $t6, $v0, 0x1
/* 1840 */ or     $v0, $t6, $zero
/* 1844 */ jr     $ra
/* 1848 */ nop

# advances the animation and gives back the way it moves
glabel DIMPushBlock_getAnimStep
/* 184C */ lui    $gp, 0x0
/* 1850 */ ori    $gp, $gp, 0x0
/* 1854 */ nop
/* 1858 */ addiu  $sp, $sp, -0x40
/* 185C */ mtc1   $a2, $f12
/* 1860 */ sw     $ra, 0x1C($sp)
/* 1864 */ sw     $gp, 0x18($sp)
/* 1868 */ sw     $a1, 0x44($sp)
/* 186C */ sw     $a3, 0x4C($sp)
/* 1870 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1874 */ mfc1   $a1, $f12
/* 1878 */ sb     $zero, 0x36($sp)
/* 187C */ lui    $a2, 0x3F80
/* 1880 */ jalr   $t9
/* 1884 */ addiu  $a3, $sp, 0x24
/* 1888 */ lbu    $t6, 0x36($sp)
/* 188C */ lw     $gp, 0x18($sp)
/* 1890 */ lw     $a0, 0x4C($sp)
/* 1894 */ beqz   $t6, .L18A8
/* 1898 */ or     $v1, $v0, $zero
/* 189C */ lwc1   $f4, 0x2C($sp)
/* 18A0 */ b      .L18B4
/* 18A4 */ swc1   $f4, 0x0($a0)
.L18A8:
/* 18A8 */ mtc1   $zero, $f6
/* 18AC */ nop
/* 18B0 */ swc1   $f6, 0x0($a0)
.L18B4:
/* 18B4 */ or     $v0, $v1, $zero
/* 18B8 */ lw     $ra, 0x1C($sp)
/* 18BC */ addiu  $sp, $sp, 0x40
/* 18C0 */ jr     $ra
/* 18C4 */ nop

# 0xE deletes it, 0xF0003 sets an object, 0x40001 sets a value of the shrine columns
glabel DIMPushBlock_handleMessages
/* 18C8 */ lui    $gp, 0x0
/* 18CC */ ori    $gp, $gp, 0x0
/* 18D0 */ nop
/* 18D4 */ addiu  $sp, $sp, -0x58
/* 18D8 */ sw     $fp, 0x38($sp)
/* 18DC */ sw     $s7, 0x30($sp)
/* 18E0 */ sw     $s0, 0x14($sp)
/* 18E4 */ or     $s0, $a0, $zero
/* 18E8 */ addiu  $s7, $sp, 0x4C
/* 18EC */ addiu  $fp, $sp, 0x50
/* 18F0 */ sw     $ra, 0x3C($sp)
/* 18F4 */ sw     $gp, 0x34($sp)
/* 18F8 */ sw     $s6, 0x2C($sp)
/* 18FC */ sw     $s5, 0x28($sp)
/* 1900 */ sw     $s4, 0x24($sp)
/* 1904 */ sw     $s3, 0x20($sp)
/* 1908 */ sw     $s2, 0x1C($sp)
/* 190C */ sw     $s1, 0x18($sp)
/* 1910 */ sw     $a1, 0x5C($sp)
/* 1914 */ lw     $t9, GOT_objPopMessage($gp)
/* 1918 */ lw     $s1, 0xB8($s0)
/* 191C */ sw     $zero, 0x48($sp)
/* 1920 */ or     $a0, $s0, $zero
/* 1924 */ or     $a1, $s7, $zero
/* 1928 */ or     $a2, $fp, $zero
/* 192C */ jalr   $t9
/* 1930 */ addiu  $a3, $sp, 0x48
/* 1934 */ beqz   $v0, .L19F4
/* 1938 */ lw     $gp, 0x34($sp)
/* 193C */ lui    $s6, 0xF
/* 1940 */ lui    $s5, 0x4
/* 1944 */ ori    $s5, $s5, 0x1
/* 1948 */ ori    $s6, $s6, 0x3
/* 194C */ addiu  $s4, $zero, 0xE
/* 1950 */ addiu  $s3, $zero, 0x411
/* 1954 */ addiu  $s2, $zero, 0x21E
.L1958:
/* 1958 */ lw     $v0, 0x4C($sp)
/* 195C */ beql   $v0, $s4, .L1980
/* 1960 */ lh     $v0, 0x46($s0)
/* 1964 */ beql   $v0, $s5, .L19AC
/* 1968 */ lh     $v0, 0x46($s0)
/* 196C */ bne    $v0, $s6, .L19D4
/* 1970 */ lw     $t6, 0x50($sp)
/* 1974 */ b      .L19D4
/* 1978 */ sw     $t6, 0x8C($s1)
/* 197C */ lh     $v0, 0x46($s0)
.L1980:
/* 1980 */ beq    $s2, $v0, .L19D4
/* 1984 */ nop
/* 1988 */ beq    $s3, $v0, .L19D4
/* 198C */ nop
/* 1990 */ lw     $t9, GOT_objFreeObject($gp)
/* 1994 */ or     $a0, $s0, $zero
/* 1998 */ jalr   $t9
/* 199C */ nop
/* 19A0 */ b      .L19D4
/* 19A4 */ lw     $gp, 0x34($sp)
/* 19A8 */ lh     $v0, 0x46($s0)
.L19AC:
/* 19AC */ lw     $t7, 0x48($sp)
/* 19B0 */ bne    $s2, $v0, .L19C4
/* 19B4 */ nop
/* 19B8 */ lwc1   $f4, 0x0($t7)
/* 19BC */ swc1   $f4, 0xC4($s1)
/* 19C0 */ lh     $v0, 0x46($s0)
.L19C4:
/* 19C4 */ bne    $s3, $v0, .L19D4
/* 19C8 */ lw     $t8, 0x48($sp)
/* 19CC */ lwc1   $f6, 0x0($t8)
/* 19D0 */ swc1   $f6, 0xC4($s1)
.L19D4:
/* 19D4 */ lw     $t9, GOT_objPopMessage($gp)
/* 19D8 */ or     $a0, $s0, $zero
/* 19DC */ or     $a1, $s7, $zero
/* 19E0 */ or     $a2, $fp, $zero
/* 19E4 */ jalr   $t9
/* 19E8 */ addiu  $a3, $sp, 0x48
/* 19EC */ bnez   $v0, .L1958
/* 19F0 */ lw     $gp, 0x34($sp)
.L19F4:
/* 19F4 */ lw     $ra, 0x3C($sp)
/* 19F8 */ lw     $s0, 0x14($sp)
/* 19FC */ lw     $s1, 0x18($sp)
/* 1A00 */ lw     $s2, 0x1C($sp)
/* 1A04 */ lw     $s3, 0x20($sp)
/* 1A08 */ lw     $s4, 0x24($sp)
/* 1A0C */ lw     $s5, 0x28($sp)
/* 1A10 */ lw     $s6, 0x2C($sp)
/* 1A14 */ lw     $s7, 0x30($sp)
/* 1A18 */ lw     $fp, 0x38($sp)
/* 1A1C */ jr     $ra
/* 1A20 */ addiu  $sp, $sp, 0x58

# blends from the sequence place to its own; shrine column: pushed off by object 0x26 on it
glabel DIMPushBlock_seqCallback
/* 1A24 */ lui    $gp, 0x0
/* 1A28 */ ori    $gp, $gp, 0x0
/* 1A2C */ nop
/* 1A30 */ addiu  $sp, $sp, -0x38
/* 1A34 */ sw     $a3, 0x44($sp)
/* 1A38 */ or     $a3, $a0, $zero
/* 1A3C */ sw     $ra, 0x1C($sp)
/* 1A40 */ sw     $gp, 0x18($sp)
/* 1A44 */ sw     $a0, 0x38($sp)
/* 1A48 */ lw     $t6, 0xB8($a3)
/* 1A4C */ addiu  $t7, $zero, -0x1
/* 1A50 */ addiu  $t1, $zero, 0x2
/* 1A54 */ sw     $t6, 0x34($sp)
/* 1A58 */ lb     $v0, 0x62($a2)
/* 1A5C */ sh     $t7, 0x7A($a2)
/* 1A60 */ beql   $v0, $zero, .L1BB4
/* 1A64 */ lb     $t3, 0x62($a2)
/* 1A68 */ beq    $t1, $v0, .L1B78
/* 1A6C */ lui    $at, 0x3F80
/* 1A70 */ mtc1   $at, $f4
/* 1A74 */ ori    $v1, $zero, 0x8001
/* 1A78 */ lui    $a0, 0xFFFF
/* 1A7C */ swc1   $f4, 0x58($a2)
/* 1A80 */ lwc1   $f8, 0xC($a1)
/* 1A84 */ lwc1   $f6, 0xC($a3)
/* 1A88 */ ori    $a0, $a0, 0x1
/* 1A8C */ ori    $t0, $zero, 0xFFFF
/* 1A90 */ sub.s  $f10, $f6, $f8
/* 1A94 */ swc1   $f10, 0x4C($a2)
/* 1A98 */ lwc1   $f18, 0x10($a1)
/* 1A9C */ lwc1   $f16, 0x10($a3)
/* 1AA0 */ sub.s  $f4, $f16, $f18
/* 1AA4 */ swc1   $f4, 0x50($a2)
/* 1AA8 */ lwc1   $f8, 0x14($a1)
/* 1AAC */ lwc1   $f6, 0x14($a3)
/* 1AB0 */ sub.s  $f10, $f6, $f8
/* 1AB4 */ swc1   $f10, 0x54($a2)
/* 1AB8 */ lh     $t2, 0x0($a1)
/* 1ABC */ lh     $t8, 0x0($a3)
/* 1AC0 */ subu   $t3, $t8, $t2
/* 1AC4 */ sh     $t3, 0x5C($a2)
/* 1AC8 */ lh     $v0, 0x5C($a2)
/* 1ACC */ slt    $at, $v0, $v1
/* 1AD0 */ bnez   $at, .L1AE0
/* 1AD4 */ addu   $t4, $v0, $a0
/* 1AD8 */ sh     $t4, 0x5C($a2)
/* 1ADC */ lh     $v0, 0x5C($a2)
.L1AE0:
/* 1AE0 */ lui    $a0, 0xFFFF
/* 1AE4 */ slti   $at, $v0, -0x8000
/* 1AE8 */ beqz   $at, .L1AF8
/* 1AEC */ ori    $a0, $a0, 0x1
/* 1AF0 */ addu   $t5, $v0, $t0
/* 1AF4 */ sh     $t5, 0x5C($a2)
.L1AF8:
/* 1AF8 */ lh     $t6, 0x2($a3)
/* 1AFC */ lh     $t9, 0x2($a1)
/* 1B00 */ ori    $t0, $zero, 0xFFFF
/* 1B04 */ subu   $t8, $t6, $t9
/* 1B08 */ sh     $t8, 0x5E($a2)
/* 1B0C */ lh     $v0, 0x5E($a2)
/* 1B10 */ slt    $at, $v0, $v1
/* 1B14 */ bnez   $at, .L1B24
/* 1B18 */ addu   $t2, $v0, $a0
/* 1B1C */ sh     $t2, 0x5E($a2)
/* 1B20 */ lh     $v0, 0x5E($a2)
.L1B24:
/* 1B24 */ slti   $at, $v0, -0x8000
/* 1B28 */ beqz   $at, .L1B34
/* 1B2C */ addu   $t3, $v0, $t0
/* 1B30 */ sh     $t3, 0x5E($a2)
.L1B34:
/* 1B34 */ lh     $t4, 0x4($a1)
/* 1B38 */ lh     $t7, 0x4($a3)
/* 1B3C */ andi   $t5, $t4, 0xFFFF
/* 1B40 */ andi   $t6, $t7, 0xFFFF
/* 1B44 */ subu   $t9, $t5, $t6
/* 1B48 */ sh     $t9, 0x60($a2)
/* 1B4C */ lh     $v0, 0x60($a2)
/* 1B50 */ slt    $at, $v0, $v1
/* 1B54 */ bnez   $at, .L1B64
/* 1B58 */ addu   $t8, $v0, $a0
/* 1B5C */ sh     $t8, 0x60($a2)
/* 1B60 */ lh     $v0, 0x60($a2)
.L1B64:
/* 1B64 */ slti   $at, $v0, -0x8000
/* 1B68 */ beqz   $at, .L1B74
/* 1B6C */ addu   $t2, $v0, $t0
/* 1B70 */ sh     $t2, 0x60($a2)
.L1B74:
/* 1B74 */ sb     $t1, 0x62($a2)
.L1B78:
/* 1B78 */ lw     $at, GOT_D_8008C958($gp)
/* 1B7C */ lwc1   $f16, 0x24($a2)
/* 1B80 */ lwc1   $f6, 0x58($a2)
/* 1B84 */ lwc1   $f18, 0x0($at)
/* 1B88 */ mtc1   $zero, $f10
/* 1B8C */ mul.s  $f4, $f16, $f18
/* 1B90 */ sub.s  $f8, $f6, $f4
/* 1B94 */ swc1   $f8, 0x58($a2)
/* 1B98 */ lwc1   $f16, 0x58($a2)
/* 1B9C */ c.le.s $f16, $f10
/* 1BA0 */ nop
/* 1BA4 */ bc1fl  .L1BB4
/* 1BA8 */ lb     $t3, 0x62($a2)
/* 1BAC */ sb     $zero, 0x62($a2)
/* 1BB0 */ lb     $t3, 0x62($a2)
.L1BB4:
/* 1BB4 */ addiu  $t1, $zero, 0x2
/* 1BB8 */ bnel   $t3, $zero, .L1BD0
/* 1BBC */ lw     $t5, 0xE0($a3)
/* 1BC0 */ lw     $t7, 0x54($a3)
/* 1BC4 */ addiu  $t4, $zero, 0x8
/* 1BC8 */ sb     $t4, 0x5A($t7)
/* 1BCC */ lw     $t5, 0xE0($a3)
.L1BD0:
/* 1BD0 */ bnel   $t5, $zero, .L1BE0
/* 1BD4 */ lh     $v0, 0x46($a3)
/* 1BD8 */ sw     $t1, 0xE0($a3)
/* 1BDC */ lh     $v0, 0x46($a3)
.L1BE0:
/* 1BE0 */ addiu  $at, $zero, 0x21E
/* 1BE4 */ beq    $v0, $at, .L1BF4
/* 1BE8 */ addiu  $at, $zero, 0x411
/* 1BEC */ bnel   $v0, $at, .L1D08
/* 1BF0 */ or     $v0, $zero, $zero
.L1BF4:
/* 1BF4 */ lbu    $t6, 0xAF($a3)
/* 1BF8 */ lw     $v1, 0x58($a3)
/* 1BFC */ ori    $t9, $t6, 0x8
/* 1C00 */ sb     $t9, 0xAF($a3)
/* 1C04 */ lb     $t8, 0x10F($v1)
/* 1C08 */ blezl  $t8, .L1D08
/* 1C0C */ or     $v0, $zero, $zero
/* 1C10 */ lw     $v0, 0x100($v1)
/* 1C14 */ addiu  $at, $zero, 0x26
/* 1C18 */ lh     $t2, 0x44($v0)
/* 1C1C */ bnel   $t2, $at, .L1D08
/* 1C20 */ or     $v0, $zero, $zero
/* 1C24 */ lw     $t9, GOT_bitTableGet($gp)
/* 1C28 */ addiu  $a0, $zero, 0x103
/* 1C2C */ sw     $a3, 0x38($sp)
/* 1C30 */ jalr   $t9
/* 1C34 */ nop
/* 1C38 */ lw     $gp, 0x18($sp)
/* 1C3C */ bnez   $v0, .L1D04
/* 1C40 */ lw     $a3, 0x38($sp)
/* 1C44 */ lw     $t9, GOT_bitTableSet($gp)
/* 1C48 */ addiu  $a0, $zero, 0x103
/* 1C4C */ addiu  $a1, $zero, 0x1
/* 1C50 */ jalr   $t9
/* 1C54 */ sw     $a3, 0x38($sp)
/* 1C58 */ lw     $a3, 0x38($sp)
/* 1C5C */ lw     $gp, 0x18($sp)
/* 1C60 */ lbu    $t3, 0xAF($a3)
/* 1C64 */ andi   $t4, $t3, 0xFFF7
/* 1C68 */ sb     $t4, 0xAF($a3)
/* 1C6C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1C70 */ jalr   $t9
/* 1C74 */ nop
/* 1C78 */ lw     $a3, 0x38($sp)
/* 1C7C */ lwc1   $f6, 0xC($v0)
/* 1C80 */ lwc1   $f8, 0x14($v0)
/* 1C84 */ lwc1   $f18, 0xC($a3)
/* 1C88 */ lwc1   $f4, 0x14($a3)
/* 1C8C */ lw     $gp, 0x18($sp)
/* 1C90 */ sub.s  $f2, $f18, $f6
/* 1C94 */ lw     $t9, GOT_sqrtf($gp)
/* 1C98 */ sub.s  $f14, $f4, $f8
/* 1C9C */ mul.s  $f10, $f2, $f2
/* 1CA0 */ swc1   $f2, 0x28($sp)
/* 1CA4 */ mul.s  $f16, $f14, $f14
/* 1CA8 */ swc1   $f14, 0x24($sp)
/* 1CAC */ jalr   $t9
/* 1CB0 */ add.s  $f12, $f10, $f16
/* 1CB4 */ mtc1   $zero, $f18
/* 1CB8 */ lw     $gp, 0x18($sp)
/* 1CBC */ lwc1   $f2, 0x28($sp)
/* 1CC0 */ c.eq.s $f0, $f18
/* 1CC4 */ lwc1   $f14, 0x24($sp)
/* 1CC8 */ lui    $at, 0x4080
/* 1CCC */ bc1tl  .L1CE0
/* 1CD0 */ mtc1   $at, $f0
/* 1CD4 */ div.s  $f2, $f2, $f0
/* 1CD8 */ div.s  $f14, $f14, $f0
/* 1CDC */ mtc1   $at, $f0
.L1CE0:
/* 1CE0 */ lw     $v1, 0x34($sp)
/* 1CE4 */ mtc1   $zero, $f4
/* 1CE8 */ mul.s  $f6, $f2, $f0
/* 1CEC */ addiu  $v0, $zero, 0x4
/* 1CF0 */ swc1   $f4, 0x98($v1)
/* 1CF4 */ mul.s  $f8, $f14, $f0
/* 1CF8 */ swc1   $f6, 0x94($v1)
/* 1CFC */ b      .L1D08
/* 1D00 */ swc1   $f8, 0x9C($v1)
.L1D04:
/* 1D04 */ or     $v0, $zero, $zero
.L1D08:
/* 1D08 */ lw     $ra, 0x1C($sp)
/* 1D0C */ addiu  $sp, $sp, 0x38
/* 1D10 */ jr     $ra
/* 1D14 */ nop

# tests the four corners against hit lines, moves the block out and sets its bit at the target
glabel DIMPushBlock_collideCorners
/* 1D18 */ lui    $gp, 0x0
/* 1D1C */ ori    $gp, $gp, 0x0
/* 1D20 */ nop
/* 1D24 */ addiu  $sp, $sp, -0x188
/* 1D28 */ sw     $s2, 0x3C($sp)
/* 1D2C */ or     $s2, $a0, $zero
/* 1D30 */ sw     $ra, 0x5C($sp)
/* 1D34 */ sw     $fp, 0x58($sp)
/* 1D38 */ sw     $gp, 0x54($sp)
/* 1D3C */ sw     $s7, 0x50($sp)
/* 1D40 */ sw     $s6, 0x4C($sp)
/* 1D44 */ sw     $s5, 0x48($sp)
/* 1D48 */ sw     $s4, 0x44($sp)
/* 1D4C */ sw     $s3, 0x40($sp)
/* 1D50 */ sw     $s1, 0x38($sp)
/* 1D54 */ sw     $s0, 0x34($sp)
/* 1D58 */ sdc1   $f20, 0x28($sp)
/* 1D5C */ sw     $a1, 0x18C($sp)
/* 1D60 */ lw     $t6, 0x4C($s2)
/* 1D64 */ lw     $t7, 0x18C($sp)
/* 1D68 */ addiu  $t8, $zero, 0x7
/* 1D6C */ sw     $t6, 0x184($sp)
/* 1D70 */ lb     $v0, 0x88($t7)
/* 1D74 */ addiu  $t0, $zero, -0x80
/* 1D78 */ lui    $at, 0x3F00
/* 1D7C */ subu   $t9, $t8, $v0
/* 1D80 */ srav   $t3, $t0, $t9
/* 1D84 */ not    $t4, $t3
/* 1D88 */ sll    $t5, $t4, 24
/* 1D8C */ sb     $t3, 0xEA($sp)
/* 1D90 */ sra    $t6, $t5, 24
/* 1D94 */ beqz   $t6, .L1FC8
/* 1D98 */ sb     $t4, 0xEA($sp)
/* 1D9C */ mtc1   $at, $f20
/* 1DA0 */ nop
/* 1DA4 */ lb     $t7, 0xEA($sp)
.L1DA8:
/* 1DA8 */ or     $s3, $zero, $zero
/* 1DAC */ blez   $v0, .L1FBC
/* 1DB0 */ sb     $t7, 0xEB($sp)
/* 1DB4 */ lw     $t8, 0x18C($sp)
/* 1DB8 */ addiu  $s0, $sp, 0xEC
/* 1DBC */ addiu  $s5, $sp, 0xF0
/* 1DC0 */ addiu  $s6, $sp, 0xF4
/* 1DC4 */ addiu  $s4, $t8, 0x48
/* 1DC8 */ addiu  $s1, $t8, 0x18
.L1DCC:
/* 1DCC */ lw     $t9, GOT_text($gp)
/* 1DD0 */ or     $a0, $s2, $zero
/* 1DD4 */ addiu  $a1, $sp, 0x140
/* 1DD8 */ addiu  $t9, $t9, %lo(DIMPushBlock_makeMatrix)
/* 1DDC */ jalr   $t9
/* 1DE0 */ nop
/* 1DE4 */ lw     $gp, 0x54($sp)
/* 1DE8 */ lw     $a1, 0x0($s1)
/* 1DEC */ lw     $a2, 0x4($s1)
/* 1DF0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1DF4 */ lw     $a3, 0x8($s1)
/* 1DF8 */ sw     $s6, 0x18($sp)
/* 1DFC */ sw     $s5, 0x14($sp)
/* 1E00 */ sw     $s0, 0x10($sp)
/* 1E04 */ jalr   $t9
/* 1E08 */ addiu  $a0, $sp, 0x140
/* 1E0C */ lw     $gp, 0x54($sp)
/* 1E10 */ addiu  $t9, $zero, 0x8
/* 1E14 */ sw     $t9, 0x18($sp)
/* 1E18 */ lw     $t9, GOT_hitLinesMove($gp)
/* 1E1C */ mfc1   $a2, $f20
/* 1E20 */ addiu  $t0, $sp, 0x90
/* 1E24 */ addiu  $t1, $zero, 0xD
/* 1E28 */ addiu  $t2, $s3, 0x3
/* 1E2C */ addiu  $t3, $zero, 0xA
/* 1E30 */ sw     $t3, 0x24($sp)
/* 1E34 */ sw     $t2, 0x20($sp)
/* 1E38 */ sw     $t1, 0x1C($sp)
/* 1E3C */ sw     $t0, 0x10($sp)
/* 1E40 */ or     $a0, $s4, $zero
/* 1E44 */ or     $a1, $s0, $zero
/* 1E48 */ addiu  $a3, $zero, 0x1
/* 1E4C */ jalr   $t9
/* 1E50 */ sw     $s2, 0x14($sp)
/* 1E54 */ bnez   $v0, .L1E78
/* 1E58 */ lw     $gp, 0x54($sp)
/* 1E5C */ lb     $t4, 0xEB($sp)
/* 1E60 */ addiu  $t5, $zero, 0x1
/* 1E64 */ sllv   $t6, $t5, $s3
/* 1E68 */ not    $t7, $t6
/* 1E6C */ and    $t8, $t4, $t7
/* 1E70 */ b      .L1F94
/* 1E74 */ sb     $t8, 0xEB($sp)
.L1E78:
/* 1E78 */ lb     $t9, 0xE1($sp)
/* 1E7C */ addiu  $t0, $s2, 0x14
/* 1E80 */ addiu  $at, $zero, -0x1
/* 1E84 */ sw     $t0, 0x68($sp)
/* 1E88 */ addiu  $s7, $s2, 0xC
/* 1E8C */ beq    $t9, $at, .L1F20
/* 1E90 */ addiu  $fp, $s2, 0x10
/* 1E94 */ lw     $v1, 0x18C($sp)
/* 1E98 */ lhu    $v0, 0xD4($v1)
/* 1E9C */ andi   $t1, $v0, 0x1
/* 1EA0 */ bnez   $t1, .L1F20
/* 1EA4 */ ori    $t2, $v0, 0x1
/* 1EA8 */ sh     $t2, 0xD4($v1)
/* 1EAC */ lw     $t3, 0x184($sp)
/* 1EB0 */ lh     $a0, 0x18($t3)
/* 1EB4 */ bltz   $a0, .L1F20
/* 1EB8 */ nop
/* 1EBC */ lh     $v0, 0x46($s2)
/* 1EC0 */ addiu  $at, $zero, 0x21E
/* 1EC4 */ beq    $v0, $at, .L1F20
/* 1EC8 */ addiu  $at, $zero, 0x411
/* 1ECC */ beq    $v0, $at, .L1F20
/* 1ED0 */ nop
/* 1ED4 */ lw     $t9, GOT_bitTableSet($gp)
/* 1ED8 */ addiu  $a1, $zero, 0x1
/* 1EDC */ jalr   $t9
/* 1EE0 */ nop
/* 1EE4 */ lw     $gp, 0x54($sp)
/* 1EE8 */ sw     $zero, 0x10($sp)
/* 1EEC */ sw     $zero, 0x14($sp)
/* 1EF0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1EF4 */ sw     $zero, 0x18($sp)
/* 1EF8 */ or     $a0, $s2, $zero
/* 1EFC */ lw     $t5, 0x0($t5)
/* 1F00 */ addiu  $a1, $zero, 0xB01
/* 1F04 */ addiu  $a2, $zero, 0x7F
/* 1F08 */ lw     $t6, 0x0($t5)
/* 1F0C */ or     $a3, $zero, $zero
/* 1F10 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1F14 */ jalr   $t9
/* 1F18 */ nop
/* 1F1C */ lw     $gp, 0x54($sp)
.L1F20:
/* 1F20 */ lw     $t9, GOT_bcopy($gp)
/* 1F24 */ or     $a0, $s0, $zero
/* 1F28 */ or     $a1, $s4, $zero
/* 1F2C */ jalr   $t9
/* 1F30 */ addiu  $a2, $zero, 0xC
/* 1F34 */ lwc1   $f4, 0x0($s0)
/* 1F38 */ lw     $gp, 0x54($sp)
/* 1F3C */ lw     $t4, 0x68($sp)
/* 1F40 */ swc1   $f4, 0x170($sp)
/* 1F44 */ lwc1   $f6, 0x4($s0)
/* 1F48 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1F4C */ addiu  $a0, $sp, 0x140
/* 1F50 */ swc1   $f6, 0x174($sp)
/* 1F54 */ lwc1   $f8, 0x8($s0)
/* 1F58 */ swc1   $f8, 0x178($sp)
/* 1F5C */ lwc1   $f6, 0x8($s1)
/* 1F60 */ lwc1   $f18, 0x4($s1)
/* 1F64 */ lwc1   $f10, 0x0($s1)
/* 1F68 */ neg.s  $f8, $f6
/* 1F6C */ neg.s  $f4, $f18
/* 1F70 */ neg.s  $f16, $f10
/* 1F74 */ mfc1   $a2, $f4
/* 1F78 */ mfc1   $a1, $f16
/* 1F7C */ mfc1   $a3, $f8
/* 1F80 */ sw     $fp, 0x14($sp)
/* 1F84 */ sw     $s7, 0x10($sp)
/* 1F88 */ jalr   $t9
/* 1F8C */ sw     $t4, 0x18($sp)
/* 1F90 */ lw     $gp, 0x54($sp)
.L1F94:
/* 1F94 */ lw     $t7, 0x18C($sp)
/* 1F98 */ addiu  $s3, $s3, 0x1
/* 1F9C */ addiu  $s0, $s0, 0xC
/* 1FA0 */ lb     $v0, 0x88($t7)
/* 1FA4 */ addiu  $s5, $s5, 0xC
/* 1FA8 */ addiu  $s6, $s6, 0xC
/* 1FAC */ slt    $at, $s3, $v0
/* 1FB0 */ addiu  $s4, $s4, 0xC
/* 1FB4 */ bnez   $at, .L1DCC
/* 1FB8 */ addiu  $s1, $s1, 0xC
.L1FBC:
/* 1FBC */ lb     $t8, 0xEB($sp)
/* 1FC0 */ bnel   $t8, $zero, .L1DA8
/* 1FC4 */ lb     $t7, 0xEA($sp)
.L1FC8:
/* 1FC8 */ lw     $t9, GOT_bcopy($gp)
/* 1FCC */ lw     $a1, 0x18C($sp)
/* 1FD0 */ sll    $a2, $v0, 2
/* 1FD4 */ subu   $a2, $a2, $v0
/* 1FD8 */ sll    $a2, $a2, 2
/* 1FDC */ addiu  $a0, $sp, 0xEC
/* 1FE0 */ jalr   $t9
/* 1FE4 */ addiu  $a1, $a1, 0x48
/* 1FE8 */ lw     $gp, 0x54($sp)
/* 1FEC */ lw     $ra, 0x5C($sp)
/* 1FF0 */ ldc1   $f20, 0x28($sp)
/* 1FF4 */ lw     $s0, 0x34($sp)
/* 1FF8 */ lw     $s1, 0x38($sp)
/* 1FFC */ lw     $s2, 0x3C($sp)
/* 2000 */ lw     $s3, 0x40($sp)
/* 2004 */ lw     $s4, 0x44($sp)
/* 2008 */ lw     $s5, 0x48($sp)
/* 200C */ lw     $s6, 0x4C($sp)
/* 2010 */ lw     $s7, 0x50($sp)
/* 2014 */ lw     $fp, 0x58($sp)
/* 2018 */ jr     $ra
/* 201C */ addiu  $sp, $sp, 0x188

# matrix from its angles and position
glabel DIMPushBlock_makeMatrix
/* 2020 */ lui    $gp, 0x0
/* 2024 */ ori    $gp, $gp, 0x0
/* 2028 */ nop
/* 202C */ addiu  $sp, $sp, -0x38
/* 2030 */ sw     $ra, 0x1C($sp)
/* 2034 */ sw     $gp, 0x18($sp)
/* 2038 */ or     $a2, $a0, $zero
/* 203C */ or     $a3, $a1, $zero
/* 2040 */ lh     $t6, 0x0($a2)
/* 2044 */ lui    $at, 0x3F80
/* 2048 */ mtc1   $at, $f4
/* 204C */ sh     $t6, 0x20($sp)
/* 2050 */ lh     $t7, 0x2($a2)
/* 2054 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 2058 */ or     $a0, $a3, $zero
/* 205C */ sh     $t7, 0x22($sp)
/* 2060 */ lh     $t8, 0x4($a2)
/* 2064 */ swc1   $f4, 0x28($sp)
/* 2068 */ addiu  $a1, $sp, 0x20
/* 206C */ sh     $t8, 0x24($sp)
/* 2070 */ lwc1   $f6, 0xC($a2)
/* 2074 */ swc1   $f6, 0x2C($sp)
/* 2078 */ lwc1   $f8, 0x10($a2)
/* 207C */ swc1   $f8, 0x30($sp)
/* 2080 */ lwc1   $f10, 0x14($a2)
/* 2084 */ jalr   $t9
/* 2088 */ swc1   $f10, 0x34($sp)
/* 208C */ lw     $gp, 0x18($sp)
/* 2090 */ lw     $ra, 0x1C($sp)
/* 2094 */ addiu  $sp, $sp, 0x38
/* 2098 */ jr     $ra
/* 209C */ nop

# NWSH_colpush: start values of the glow; clears its bit
glabel DIMPushBlock_initShrineColumn
/* 20A0 */ lui    $gp, 0x0
/* 20A4 */ ori    $gp, $gp, 0x0
/* 20A8 */ nop
/* 20AC */ addiu  $sp, $sp, -0x28
/* 20B0 */ lw     $at, GOT_ro($gp)
/* 20B4 */ sw     $s0, 0x14($sp)
/* 20B8 */ or     $s0, $a1, $zero
/* 20BC */ sw     $ra, 0x1C($sp)
/* 20C0 */ sw     $gp, 0x18($sp)
/* 20C4 */ sw     $a0, 0x28($sp)
/* 20C8 */ lwc1   $f0, %lo(ro_4C)($at)
/* 20CC */ lw     $t6, 0x28($sp)
/* 20D0 */ lw     $at, GOT_ro($gp)
/* 20D4 */ addiu  $a0, $zero, 0x19
/* 20D8 */ lw     $t7, 0x4C($t6)
/* 20DC */ lwc1   $f4, %lo(ro_50)($at)
/* 20E0 */ addiu  $a1, $zero, 0x4B
/* 20E4 */ sw     $t7, 0x24($sp)
/* 20E8 */ swc1   $f0, 0xA4($s0)
/* 20EC */ swc1   $f0, 0xA8($s0)
/* 20F0 */ swc1   $f4, 0xA0($s0)
/* 20F4 */ lw     $t9, GOT_mathRnd($gp)
/* 20F8 */ jalr   $t9
/* 20FC */ nop
/* 2100 */ lw     $gp, 0x18($sp)
/* 2104 */ mtc1   $v0, $f6
/* 2108 */ addiu  $a0, $zero, 0x28
/* 210C */ lw     $at, GOT_ro($gp)
/* 2110 */ cvt.s.w $f8, $f6
/* 2114 */ addiu  $a1, $zero, 0x46
/* 2118 */ lwc1   $f10, %lo(ro_54)($at)
/* 211C */ mul.s  $f16, $f8, $f10
/* 2120 */ swc1   $f16, 0xB8($s0)
/* 2124 */ lw     $t9, GOT_mathRnd($gp)
/* 2128 */ jalr   $t9
/* 212C */ nop
/* 2130 */ mtc1   $v0, $f4
/* 2134 */ lwc1   $f18, 0xB8($s0)
/* 2138 */ lw     $v1, 0x24($sp)
/* 213C */ cvt.s.w $f6, $f4
/* 2140 */ mtc1   $zero, $f0
/* 2144 */ lw     $gp, 0x18($sp)
/* 2148 */ or     $a1, $zero, $zero
/* 214C */ swc1   $f0, 0xC0($s0)
/* 2150 */ div.s  $f8, $f18, $f6
/* 2154 */ swc1   $f8, 0xBC($s0)
/* 2158 */ lh     $t8, 0x18($v1)
/* 215C */ sh     $t8, 0x80($s0)
/* 2160 */ lh     $t9, 0x1A($v1)
/* 2164 */ sw     $zero, 0x90($s0)
/* 2168 */ swc1   $f0, 0xC4($s0)
/* 216C */ sh     $t9, 0x82($s0)
/* 2170 */ lw     $t9, GOT_bitTableSet($gp)
/* 2174 */ lh     $a0, 0x80($s0)
/* 2178 */ jalr   $t9
/* 217C */ nop
/* 2180 */ lw     $gp, 0x18($sp)
/* 2184 */ lw     $a0, 0x28($sp)
/* 2188 */ or     $a1, $zero, $zero
/* 218C */ lw     $t9, GOT_objFindTexture($gp)
/* 2190 */ or     $a2, $zero, $zero
/* 2194 */ jalr   $t9
/* 2198 */ nop
/* 219C */ lwc1   $f10, 0xB0($s0)
/* 21A0 */ lwc1   $f16, 0xA4($s0)
/* 21A4 */ lw     $gp, 0x18($sp)
/* 21A8 */ lui    $at, 0x437F
/* 21AC */ add.s  $f4, $f10, $f16
/* 21B0 */ mtc1   $at, $f0
/* 21B4 */ addiu  $v1, $zero, 0xA
/* 21B8 */ swc1   $f4, 0xB0($s0)
/* 21BC */ lwc1   $f2, 0xB0($s0)
/* 21C0 */ c.lt.s $f0, $f2
/* 21C4 */ nop
/* 21C8 */ bc1fl  .L21DC
/* 21CC */ mtc1   $zero, $f18
/* 21D0 */ b      .L21F4
/* 21D4 */ swc1   $f0, 0xB0($s0)
/* 21D8 */ mtc1   $zero, $f18
.L21DC:
/* 21DC */ nop
/* 21E0 */ c.lt.s $f2, $f18
/* 21E4 */ nop
/* 21E8 */ bc1fl  .L21F8
/* 21EC */ lwc1   $f6, 0xB4($s0)
/* 21F0 */ swc1   $f0, 0xB0($s0)
.L21F4:
/* 21F4 */ lwc1   $f6, 0xB4($s0)
.L21F8:
/* 21F8 */ lwc1   $f8, 0xA8($s0)
/* 21FC */ add.s  $f10, $f6, $f8
/* 2200 */ swc1   $f10, 0xB4($s0)
/* 2204 */ lwc1   $f2, 0xB4($s0)
/* 2208 */ c.lt.s $f0, $f2
/* 220C */ nop
/* 2210 */ bc1fl  .L2224
/* 2214 */ mtc1   $zero, $f16
/* 2218 */ b      .L223C
/* 221C */ swc1   $f0, 0xB4($s0)
/* 2220 */ mtc1   $zero, $f16
.L2224:
/* 2224 */ nop
/* 2228 */ c.lt.s $f2, $f16
/* 222C */ nop
/* 2230 */ bc1fl  .L2240
/* 2234 */ sb     $v1, 0xC($v0)
/* 2238 */ swc1   $f0, 0xB4($s0)
.L223C:
/* 223C */ sb     $v1, 0xC($v0)
.L2240:
/* 2240 */ sb     $v1, 0xD($v0)
/* 2244 */ sb     $v1, 0xE($v0)
/* 2248 */ lw     $ra, 0x1C($sp)
/* 224C */ lw     $s0, 0x14($sp)
/* 2250 */ addiu  $sp, $sp, 0x28
/* 2254 */ jr     $ra
/* 2258 */ nop

# NWSH_colpush: glows brighter near its goal, then sets its bit, bursts, shrinks and sinks
glabel DIMPushBlock_updateShrineColumn
/* 225C */ lui    $gp, 0x0
/* 2260 */ ori    $gp, $gp, 0x0
/* 2264 */ nop
/* 2268 */ addiu  $sp, $sp, -0x60
/* 226C */ sw     $s0, 0x24($sp)
/* 2270 */ or     $s0, $a0, $zero
/* 2274 */ sw     $ra, 0x2C($sp)
/* 2278 */ sw     $gp, 0x28($sp)
/* 227C */ or     $a3, $a1, $zero
/* 2280 */ lw     $at, GOT_ro($gp)
/* 2284 */ lw     $t9, GOT_text($gp)
/* 2288 */ sb     $zero, 0x57($sp)
/* 228C */ lwc1   $f4, %lo(ro_58)($at)
/* 2290 */ addiu  $t9, $t9, %lo(DIMPushBlock_handleMessages)
/* 2294 */ or     $a0, $s0, $zero
/* 2298 */ or     $a1, $zero, $zero
/* 229C */ sw     $a3, 0x64($sp)
/* 22A0 */ jalr   $t9
/* 22A4 */ swc1   $f4, 0x48($sp)
/* 22A8 */ lw     $gp, 0x28($sp)
/* 22AC */ lw     $a3, 0x64($sp)
/* 22B0 */ lw     $t9, GOT_bitTableGet($gp)
/* 22B4 */ lh     $a0, 0x80($a3)
/* 22B8 */ jalr   $t9
/* 22BC */ nop
/* 22C0 */ lw     $gp, 0x28($sp)
/* 22C4 */ beqz   $v0, .L2348
/* 22C8 */ lw     $a3, 0x64($sp)
/* 22CC */ lw     $at, GOT_ro($gp)
/* 22D0 */ lwc1   $f0, 0x8($s0)
/* 22D4 */ lwc1   $f2, %lo(ro_5C)($at)
/* 22D8 */ c.lt.s $f2, $f0
/* 22DC */ nop
/* 22E0 */ bc1f   .L2340
/* 22E4 */ nop
/* 22E8 */ lw     $at, GOT_ro($gp)
/* 22EC */ lwc1   $f6, %lo(ro_60)($at)
/* 22F0 */ lw     $at, GOT_D_8008C958($gp)
/* 22F4 */ lwc1   $f8, 0x0($at)
/* 22F8 */ lui    $at, 0x4396
/* 22FC */ mul.s  $f10, $f6, $f8
/* 2300 */ sub.s  $f18, $f0, $f10
/* 2304 */ swc1   $f18, 0x8($s0)
/* 2308 */ lwc1   $f4, 0x8($s0)
/* 230C */ c.le.s $f4, $f2
/* 2310 */ nop
/* 2314 */ bc1f   .L2340
/* 2318 */ nop
/* 231C */ lwc1   $f6, 0x10($s0)
/* 2320 */ mtc1   $at, $f8
/* 2324 */ lbu    $t6, 0xAF($s0)
/* 2328 */ mtc1   $zero, $f16
/* 232C */ sub.s  $f10, $f6, $f8
/* 2330 */ ori    $t7, $t6, 0x8
/* 2334 */ sb     $t7, 0xAF($s0)
/* 2338 */ swc1   $f16, 0x8($s0)
/* 233C */ swc1   $f10, 0x10($s0)
.L2340:
/* 2340 */ b      .L27B4
/* 2344 */ addiu  $v0, $zero, 0x1
.L2348:
/* 2348 */ lw     $v1, 0x90($a3)
/* 234C */ addiu  $a0, $zero, 0x13
/* 2350 */ bnez   $v1, .L237C
/* 2354 */ nop
/* 2358 */ lw     $t9, GOT_objGetNearestType($gp)
/* 235C */ or     $a1, $s0, $zero
/* 2360 */ addiu  $a2, $sp, 0x48
/* 2364 */ jalr   $t9
/* 2368 */ sw     $a3, 0x64($sp)
/* 236C */ lw     $a3, 0x64($sp)
/* 2370 */ lw     $gp, 0x28($sp)
/* 2374 */ or     $v1, $v0, $zero
/* 2378 */ sw     $v0, 0x90($a3)
.L237C:
/* 237C */ bnez   $v1, .L238C
/* 2380 */ lui    $at, 0x4316
/* 2384 */ b      .L27B4
/* 2388 */ or     $v0, $zero, $zero
.L238C:
/* 238C */ mtc1   $at, $f0
/* 2390 */ lwc1   $f18, 0xAC($a3)
/* 2394 */ lui    $at, 0xBF80
/* 2398 */ c.lt.s $f18, $f0
/* 239C */ nop
/* 23A0 */ bc1fl  .L23B4
/* 23A4 */ lwc1   $f4, 0x14($v1)
/* 23A8 */ swc1   $f0, 0xAC($a3)
/* 23AC */ lw     $v1, 0x90($a3)
/* 23B0 */ lwc1   $f4, 0x14($v1)
.L23B4:
/* 23B4 */ lwc1   $f6, 0x14($s0)
/* 23B8 */ mtc1   $zero, $f16
/* 23BC */ sub.s  $f2, $f4, $f6
/* 23C0 */ c.lt.s $f2, $f16
/* 23C4 */ nop
/* 23C8 */ bc1fl  .L23E4
/* 23CC */ lui    $at, 0x4120
/* 23D0 */ mtc1   $at, $f8
/* 23D4 */ nop
/* 23D8 */ mul.s  $f2, $f2, $f8
/* 23DC */ nop
/* 23E0 */ lui    $at, 0x4120
.L23E4:
/* 23E4 */ mtc1   $at, $f10
/* 23E8 */ lwc1   $f14, 0xC4($a3)
/* 23EC */ add.s  $f12, $f2, $f10
/* 23F0 */ c.lt.s $f14, $f12
/* 23F4 */ nop
/* 23F8 */ bc1fl  .L240C
/* 23FC */ lwc1   $f18, 0xC($v1)
/* 2400 */ b      .L27B4
/* 2404 */ or     $v0, $zero, $zero
/* 2408 */ lwc1   $f18, 0xC($v1)
.L240C:
/* 240C */ lwc1   $f4, 0xC($s0)
/* 2410 */ lui    $at, 0xBF80
/* 2414 */ sub.s  $f0, $f18, $f4
/* 2418 */ c.lt.s $f0, $f16
/* 241C */ nop
/* 2420 */ bc1fl  .L243C
/* 2424 */ lui    $at, 0x41F0
/* 2428 */ mtc1   $at, $f6
/* 242C */ nop
/* 2430 */ mul.s  $f0, $f0, $f6
/* 2434 */ nop
/* 2438 */ lui    $at, 0x41F0
.L243C:
/* 243C */ mtc1   $at, $f8
/* 2440 */ nop
/* 2444 */ c.lt.s $f8, $f0
/* 2448 */ nop
/* 244C */ bc1fl  .L2460
/* 2450 */ c.le.s $f12, $f14
/* 2454 */ b      .L27B4
/* 2458 */ or     $v0, $zero, $zero
/* 245C */ c.le.s $f12, $f14
.L2460:
/* 2460 */ lui    $at, 0x4220
/* 2464 */ bc1f   .L24A8
/* 2468 */ nop
/* 246C */ mtc1   $at, $f10
/* 2470 */ addiu  $t8, $zero, 0x1
/* 2474 */ addiu  $a0, $zero, 0x1C9
/* 2478 */ add.s  $f18, $f2, $f10
/* 247C */ c.le.s $f14, $f18
/* 2480 */ nop
/* 2484 */ bc1f   .L24A8
/* 2488 */ nop
/* 248C */ lw     $t9, GOT_bitTableSet($gp)
/* 2490 */ sb     $t8, 0x57($sp)
/* 2494 */ addiu  $a1, $zero, 0x1
/* 2498 */ jalr   $t9
/* 249C */ sw     $a3, 0x64($sp)
/* 24A0 */ lw     $gp, 0x28($sp)
/* 24A4 */ lw     $a3, 0x64($sp)
.L24A8:
/* 24A8 */ lw     $t9, GOT_objFindTexture($gp)
/* 24AC */ or     $a0, $s0, $zero
/* 24B0 */ or     $a1, $zero, $zero
/* 24B4 */ or     $a2, $zero, $zero
/* 24B8 */ jalr   $t9
/* 24BC */ sw     $a3, 0x64($sp)
/* 24C0 */ lw     $gp, 0x28($sp)
/* 24C4 */ lw     $a3, 0x64($sp)
/* 24C8 */ mtc1   $zero, $f16
/* 24CC */ lw     $at, GOT_D_8008C958($gp)
/* 24D0 */ lwc1   $f2, 0xBC($a3)
/* 24D4 */ lwc1   $f4, 0xC0($a3)
/* 24D8 */ lwc1   $f6, 0x0($at)
/* 24DC */ lwc1   $f18, 0xB8($a3)
/* 24E0 */ or     $v1, $v0, $zero
/* 24E4 */ mul.s  $f8, $f2, $f6
/* 24E8 */ lui    $at, 0xBF80
/* 24EC */ add.s  $f10, $f4, $f8
/* 24F0 */ swc1   $f10, 0xC0($a3)
/* 24F4 */ lwc1   $f0, 0xC0($a3)
/* 24F8 */ c.le.s $f18, $f0
/* 24FC */ nop
/* 2500 */ bc1fl  .L2520
/* 2504 */ c.lt.s $f0, $f16
/* 2508 */ mtc1   $at, $f6
/* 250C */ nop
/* 2510 */ mul.s  $f4, $f2, $f6
/* 2514 */ b      .L259C
/* 2518 */ swc1   $f4, 0xBC($a3)
/* 251C */ c.lt.s $f0, $f16
.L2520:
/* 2520 */ addiu  $a0, $zero, 0x19
/* 2524 */ bc1f   .L259C
/* 2528 */ nop
/* 252C */ lw     $t9, GOT_mathRnd($gp)
/* 2530 */ addiu  $a1, $zero, 0x4B
/* 2534 */ sw     $v1, 0x5C($sp)
/* 2538 */ jalr   $t9
/* 253C */ sw     $a3, 0x64($sp)
/* 2540 */ lw     $gp, 0x28($sp)
/* 2544 */ mtc1   $v0, $f8
/* 2548 */ lw     $a3, 0x64($sp)
/* 254C */ lw     $at, GOT_ro($gp)
/* 2550 */ cvt.s.w $f10, $f8
/* 2554 */ addiu  $a0, $zero, 0x28
/* 2558 */ lwc1   $f18, %lo(ro_64)($at)
/* 255C */ addiu  $a1, $zero, 0x46
/* 2560 */ mul.s  $f6, $f10, $f18
/* 2564 */ swc1   $f6, 0xB8($a3)
/* 2568 */ lw     $t9, GOT_mathRnd($gp)
/* 256C */ jalr   $t9
/* 2570 */ nop
/* 2574 */ mtc1   $v0, $f8
/* 2578 */ lw     $a3, 0x64($sp)
/* 257C */ mtc1   $zero, $f16
/* 2580 */ cvt.s.w $f10, $f8
/* 2584 */ lwc1   $f4, 0xB8($a3)
/* 2588 */ lw     $gp, 0x28($sp)
/* 258C */ lw     $v1, 0x5C($sp)
/* 2590 */ swc1   $f16, 0xC0($a3)
/* 2594 */ div.s  $f18, $f4, $f10
/* 2598 */ swc1   $f18, 0xBC($a3)
.L259C:
/* 259C */ beql   $v1, $zero, .L27B4
/* 25A0 */ or     $v0, $zero, $zero
/* 25A4 */ lwc1   $f6, 0xAC($a3)
/* 25A8 */ lwc1   $f8, 0xA0($a3)
/* 25AC */ lui    $at, 0x4361
/* 25B0 */ mtc1   $at, $f18
/* 25B4 */ add.s  $f4, $f6, $f8
/* 25B8 */ swc1   $f4, 0xAC($a3)
/* 25BC */ lwc1   $f10, 0xAC($a3)
/* 25C0 */ c.le.s $f18, $f10
/* 25C4 */ nop
/* 25C8 */ bc1fl  .L26D8
/* 25CC */ lwc1   $f6, 0xB0($a3)
/* 25D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 25D4 */ lh     $a0, 0x80($a3)
/* 25D8 */ addiu  $a1, $zero, 0x1
/* 25DC */ jalr   $t9
/* 25E0 */ nop
/* 25E4 */ lbu    $t9, 0x57($sp)
/* 25E8 */ lw     $gp, 0x28($sp)
/* 25EC */ beqz   $t9, .L260C
/* 25F0 */ nop
/* 25F4 */ lw     $t9, GOT_bitTableSet($gp)
/* 25F8 */ addiu  $a0, $zero, 0x1C9
/* 25FC */ or     $a1, $zero, $zero
/* 2600 */ jalr   $t9
/* 2604 */ nop
/* 2608 */ lw     $gp, 0x28($sp)
.L260C:
/* 260C */ lw     $t9, GOT_dllLoad($gp)
/* 2610 */ addiu  $a0, $zero, 0x1003
/* 2614 */ addiu  $a1, $zero, 0x1
/* 2618 */ jalr   $t9
/* 261C */ nop
/* 2620 */ addiu  $t0, $zero, -0x1
/* 2624 */ sw     $v0, 0x58($sp)
/* 2628 */ sw     $t0, 0x10($sp)
/* 262C */ sw     $zero, 0x14($sp)
/* 2630 */ lw     $t1, 0x0($v0)
/* 2634 */ lw     $gp, 0x28($sp)
/* 2638 */ or     $a0, $s0, $zero
/* 263C */ lw     $t9, 0x4($t1)
/* 2640 */ addiu  $a1, $zero, 0x14
/* 2644 */ or     $a2, $zero, $zero
/* 2648 */ jalr   $t9
/* 264C */ addiu  $a3, $zero, 0x2
/* 2650 */ lw     $t3, 0x58($sp)
/* 2654 */ addiu  $t2, $zero, -0x1
/* 2658 */ sw     $t2, 0x10($sp)
/* 265C */ sw     $zero, 0x14($sp)
/* 2660 */ lw     $t4, 0x0($t3)
/* 2664 */ lw     $gp, 0x28($sp)
/* 2668 */ or     $a0, $s0, $zero
/* 266C */ lw     $t9, 0x4($t4)
/* 2670 */ addiu  $a1, $zero, 0x14
/* 2674 */ or     $a2, $zero, $zero
/* 2678 */ jalr   $t9
/* 267C */ addiu  $a3, $zero, 0x2
/* 2680 */ lw     $gp, 0x28($sp)
/* 2684 */ lw     $a0, 0x58($sp)
/* 2688 */ lw     $t9, GOT_dllFree($gp)
/* 268C */ jalr   $t9
/* 2690 */ nop
/* 2694 */ lw     $gp, 0x28($sp)
/* 2698 */ sw     $zero, 0x10($sp)
/* 269C */ sw     $zero, 0x14($sp)
/* 26A0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 26A4 */ sw     $zero, 0x18($sp)
/* 26A8 */ or     $a0, $zero, $zero
/* 26AC */ lw     $t5, 0x0($t5)
/* 26B0 */ addiu  $a1, $zero, 0x778
/* 26B4 */ addiu  $a2, $zero, 0x64
/* 26B8 */ lw     $t6, 0x0($t5)
/* 26BC */ or     $a3, $zero, $zero
/* 26C0 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 26C4 */ jalr   $t9
/* 26C8 */ nop
/* 26CC */ b      .L27B0
/* 26D0 */ lw     $gp, 0x28($sp)
/* 26D4 */ lwc1   $f6, 0xB0($a3)
.L26D8:
/* 26D8 */ lwc1   $f8, 0xA4($a3)
/* 26DC */ lui    $at, 0x437F
/* 26E0 */ mtc1   $at, $f2
/* 26E4 */ add.s  $f4, $f6, $f8
/* 26E8 */ lui    $at, 0x3E80
/* 26EC */ mtc1   $at, $f8
/* 26F0 */ swc1   $f4, 0xB0($a3)
/* 26F4 */ lwc1   $f0, 0xB0($a3)
/* 26F8 */ c.lt.s $f2, $f0
/* 26FC */ nop
/* 2700 */ bc1fl  .L2714
/* 2704 */ c.lt.s $f0, $f16
/* 2708 */ b      .L2724
/* 270C */ swc1   $f2, 0xB0($a3)
/* 2710 */ c.lt.s $f0, $f16
.L2714:
/* 2714 */ nop
/* 2718 */ bc1fl  .L2728
/* 271C */ lwc1   $f10, 0xB4($a3)
/* 2720 */ swc1   $f2, 0xB0($a3)
.L2724:
/* 2724 */ lwc1   $f10, 0xB4($a3)
.L2728:
/* 2728 */ lwc1   $f18, 0xA8($a3)
/* 272C */ add.s  $f6, $f10, $f18
/* 2730 */ swc1   $f6, 0xB4($a3)
/* 2734 */ lwc1   $f0, 0xB4($a3)
/* 2738 */ c.lt.s $f2, $f0
/* 273C */ nop
/* 2740 */ bc1fl  .L2758
/* 2744 */ c.lt.s $f0, $f16
/* 2748 */ swc1   $f2, 0xB4($a3)
/* 274C */ b      .L276C
/* 2750 */ lwc1   $f0, 0xB4($a3)
/* 2754 */ c.lt.s $f0, $f16
.L2758:
/* 2758 */ nop
/* 275C */ bc1fl  .L2770
/* 2760 */ lwc1   $f4, 0xC0($a3)
/* 2764 */ swc1   $f2, 0xB4($a3)
/* 2768 */ lwc1   $f0, 0xB4($a3)
.L276C:
/* 276C */ lwc1   $f4, 0xC0($a3)
.L2770:
/* 2770 */ lwc1   $f10, 0xB0($a3)
/* 2774 */ lwc1   $f18, 0xAC($a3)
/* 2778 */ add.s  $f2, $f8, $f4
/* 277C */ trunc.w.s $f6, $f18
/* 2780 */ mul.s  $f12, $f10, $f2
/* 2784 */ nop
/* 2788 */ mul.s  $f14, $f0, $f2
/* 278C */ mfc1   $t1, $f6
/* 2790 */ nop
/* 2794 */ sb     $t1, 0xC($v1)
/* 2798 */ trunc.w.s $f8, $f12
/* 279C */ trunc.w.s $f4, $f14
/* 27A0 */ mfc1   $t5, $f8
/* 27A4 */ mfc1   $t9, $f4
/* 27A8 */ sb     $t5, 0xD($v1)
/* 27AC */ sb     $t9, 0xE($v1)
.L27B0:
/* 27B0 */ or     $v0, $zero, $zero
.L27B4:
/* 27B4 */ lw     $ra, 0x2C($sp)
/* 27B8 */ lw     $s0, 0x24($sp)
/* 27BC */ addiu  $sp, $sp, 0x60
/* 27C0 */ jr     $ra
/* 27C4 */ nop

# VFP_Block2: slides on by itself until x -15870, stops while an object of the player (export 66, no. 10) exists
glabel DIMPushBlock_updateSlidingBlock
/* 27C8 */ lui    $gp, 0x0
/* 27CC */ ori    $gp, $gp, 0x0
/* 27D0 */ nop
/* 27D4 */ addiu  $sp, $sp, -0x68
/* 27D8 */ sw     $s1, 0x2C($sp)
/* 27DC */ sw     $s0, 0x28($sp)
/* 27E0 */ or     $s0, $a1, $zero
/* 27E4 */ or     $s1, $a0, $zero
/* 27E8 */ sw     $ra, 0x34($sp)
/* 27EC */ sw     $gp, 0x30($sp)
/* 27F0 */ lw     $t7, GOT_data($gp)
/* 27F4 */ addiu  $t6, $sp, 0x44
/* 27F8 */ addiu  $t7, $t7, %lo(data_40)
/* 27FC */ lw     $at, 0x0($t7)
/* 2800 */ lw     $t0, 0x4($t7)
/* 2804 */ sw     $at, 0x0($t6)
/* 2808 */ lw     $at, 0x8($t7)
/* 280C */ sw     $t0, 0x4($t6)
/* 2810 */ sw     $at, 0x8($t6)
/* 2814 */ lw     $t9, GOT_objGetPlayer($gp)
/* 2818 */ jalr   $t9
/* 281C */ nop
/* 2820 */ lhu    $t1, 0xD4($s0)
/* 2824 */ lw     $gp, 0x30($sp)
/* 2828 */ or     $a0, $v0, $zero
/* 282C */ andi   $t2, $t1, 0x80
/* 2830 */ beql   $t2, $zero, .L2870
/* 2834 */ lw     $t5, 0x68($a0)
/* 2838 */ lw     $a0, 0x78($s0)
/* 283C */ beqz   $a0, .L2864
/* 2840 */ nop
/* 2844 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 2848 */ lw     $t3, 0x0($t3)
/* 284C */ lw     $t4, 0x0($t3)
/* 2850 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 2854 */ jalr   $t9
/* 2858 */ nop
/* 285C */ lw     $gp, 0x30($sp)
/* 2860 */ sw     $zero, 0x78($s0)
.L2864:
/* 2864 */ b      .L2A60
/* 2868 */ or     $v0, $zero, $zero
/* 286C */ lw     $t5, 0x68($a0)
.L2870:
/* 2870 */ addiu  $a1, $zero, 0xA
/* 2874 */ lw     $t8, 0x0($t5)
/* 2878 */ lw     $t9, 0x10C($t8)
/* 287C */ jalr   $t9
/* 2880 */ nop
/* 2884 */ beqz   $v0, .L28C0
/* 2888 */ lw     $gp, 0x30($sp)
/* 288C */ lw     $a0, 0x78($s0)
/* 2890 */ beqz   $a0, .L28B8
/* 2894 */ nop
/* 2898 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 289C */ lw     $t6, 0x0($t6)
/* 28A0 */ lw     $t7, 0x0($t6)
/* 28A4 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 28A8 */ jalr   $t9
/* 28AC */ nop
/* 28B0 */ lw     $gp, 0x30($sp)
/* 28B4 */ sw     $zero, 0x78($s0)
.L28B8:
/* 28B8 */ b      .L2A60
/* 28BC */ or     $v0, $zero, $zero
.L28C0:
/* 28C0 */ lw     $t0, 0x78($s0)
/* 28C4 */ bnel   $t0, $zero, .L2908
/* 28C8 */ lhu    $t3, 0xD4($s0)
/* 28CC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 28D0 */ sw     $zero, 0x10($sp)
/* 28D4 */ sw     $zero, 0x14($sp)
/* 28D8 */ lw     $t1, 0x0($t1)
/* 28DC */ sw     $zero, 0x18($sp)
/* 28E0 */ or     $a0, $s1, $zero
/* 28E4 */ lw     $t2, 0x0($t1)
/* 28E8 */ addiu  $a1, $zero, 0xA87
/* 28EC */ addiu  $a2, $zero, 0x7F
/* 28F0 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 28F4 */ addiu  $a3, $s0, 0x78
/* 28F8 */ jalr   $t9
/* 28FC */ nop
/* 2900 */ lw     $gp, 0x30($sp)
/* 2904 */ lhu    $t3, 0xD4($s0)
.L2908:
/* 2908 */ mtc1   $zero, $f0
/* 290C */ lui    $at, 0x3F80
/* 2910 */ ori    $t4, $t3, 0x2
/* 2914 */ sh     $t4, 0xD4($s0)
/* 2918 */ lh     $t5, 0x0($s1)
/* 291C */ lw     $t9, GOT_vec3fRotate($gp)
/* 2920 */ mtc1   $at, $f4
/* 2924 */ sh     $zero, 0x52($sp)
/* 2928 */ sh     $zero, 0x54($sp)
/* 292C */ addiu  $a0, $sp, 0x50
/* 2930 */ addiu  $a1, $sp, 0x44
/* 2934 */ swc1   $f0, 0x5C($sp)
/* 2938 */ swc1   $f0, 0x60($sp)
/* 293C */ swc1   $f0, 0x64($sp)
/* 2940 */ sh     $t5, 0x50($sp)
/* 2944 */ jalr   $t9
/* 2948 */ swc1   $f4, 0x58($sp)
/* 294C */ lw     $gp, 0x30($sp)
/* 2950 */ lwc1   $f6, 0x44($sp)
/* 2954 */ or     $a0, $s1, $zero
/* 2958 */ lw     $v0, GOT_D_8008C958($gp)
/* 295C */ lw     $a2, 0x98($s0)
/* 2960 */ lwc1   $f8, 0x0($v0)
/* 2964 */ mul.s  $f10, $f6, $f8
/* 2968 */ swc1   $f10, 0x94($s0)
/* 296C */ lwc1   $f16, 0x4C($sp)
/* 2970 */ lwc1   $f18, 0x0($v0)
/* 2974 */ lw     $a1, 0x94($s0)
/* 2978 */ mul.s  $f4, $f16, $f18
/* 297C */ swc1   $f4, 0x9C($s0)
/* 2980 */ lw     $t9, GOT_objMove($gp)
/* 2984 */ lw     $a3, 0x9C($s0)
/* 2988 */ jalr   $t9
/* 298C */ nop
/* 2990 */ lw     $gp, 0x30($sp)
/* 2994 */ or     $a0, $s1, $zero
/* 2998 */ or     $a1, $s0, $zero
/* 299C */ lw     $t9, GOT_text($gp)
/* 29A0 */ addiu  $t9, $t9, %lo(DIMPushBlock_collideCorners)
/* 29A4 */ jalr   $t9
/* 29A8 */ nop
/* 29AC */ lw     $gp, 0x30($sp)
/* 29B0 */ lwc1   $f6, 0xC($s1)
/* 29B4 */ lw     $at, GOT_ro($gp)
/* 29B8 */ lwc1   $f8, %lo(ro_68)($at)
/* 29BC */ c.lt.s $f6, $f8
/* 29C0 */ nop
/* 29C4 */ bc1fl  .L2A60
/* 29C8 */ or     $v0, $zero, $zero
/* 29CC */ lw     $at, GOT_ro($gp)
/* 29D0 */ addiu  $a1, $zero, 0x1
/* 29D4 */ lwc1   $f10, %lo(ro_6C)($at)
/* 29D8 */ lw     $at, GOT_ro($gp)
/* 29DC */ swc1   $f10, 0xC($s1)
/* 29E0 */ lwc1   $f16, %lo(ro_70)($at)
/* 29E4 */ lw     $at, GOT_ro($gp)
/* 29E8 */ swc1   $f16, 0x10($s1)
/* 29EC */ lwc1   $f18, %lo(ro_74)($at)
/* 29F0 */ sh     $zero, 0x4($s1)
/* 29F4 */ sh     $zero, 0x2($s1)
/* 29F8 */ swc1   $f18, 0x14($s1)
/* 29FC */ lhu    $t8, 0xD4($s0)
/* 2A00 */ lh     $a0, 0x80($s0)
/* 2A04 */ andi   $t7, $t8, 0xFFFB
/* 2A08 */ sh     $t7, 0xD4($s0)
/* 2A0C */ ori    $t0, $t7, 0x80
/* 2A10 */ sh     $t0, 0xD4($s0)
/* 2A14 */ lw     $t9, GOT_bitTableSet($gp)
/* 2A18 */ jalr   $t9
/* 2A1C */ nop
/* 2A20 */ lw     $gp, 0x30($sp)
/* 2A24 */ sw     $zero, 0x10($sp)
/* 2A28 */ sw     $zero, 0x14($sp)
/* 2A2C */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 2A30 */ sw     $zero, 0x18($sp)
/* 2A34 */ or     $a0, $s1, $zero
/* 2A38 */ lw     $t1, 0x0($t1)
/* 2A3C */ addiu  $a1, $zero, 0xA88
/* 2A40 */ addiu  $a2, $zero, 0x7F
/* 2A44 */ lw     $t2, 0x0($t1)
/* 2A48 */ or     $a3, $zero, $zero
/* 2A4C */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 2A50 */ jalr   $t9
/* 2A54 */ nop
/* 2A58 */ lw     $gp, 0x30($sp)
/* 2A5C */ or     $v0, $zero, $zero
.L2A60:
/* 2A60 */ lw     $ra, 0x34($sp)
/* 2A64 */ lw     $s0, 0x28($sp)
/* 2A68 */ lw     $s1, 0x2C($sp)
/* 2A6C */ jr     $ra
/* 2A70 */ addiu  $sp, $sp, 0x68

# DIM2IceBlock: on first contact with water plays a sound and sets bit 0x272
glabel DIMPushBlock_checkSplash
/* 2A74 */ lui    $gp, 0x0
/* 2A78 */ ori    $gp, $gp, 0x0
/* 2A7C */ nop
/* 2A80 */ addiu  $sp, $sp, -0x30
/* 2A84 */ mtc1   $zero, $f0
/* 2A88 */ sw     $ra, 0x2C($sp)
/* 2A8C */ sw     $gp, 0x28($sp)
/* 2A90 */ lwc1   $f4, 0xCC($a1)
/* 2A94 */ c.eq.s $f0, $f4
/* 2A98 */ nop
/* 2A9C */ bc1fl  .L2B08
/* 2AA0 */ or     $v0, $zero, $zero
/* 2AA4 */ lwc1   $f6, 0xC8($a1)
/* 2AA8 */ c.lt.s $f0, $f6
/* 2AAC */ nop
/* 2AB0 */ bc1fl  .L2B08
/* 2AB4 */ or     $v0, $zero, $zero
/* 2AB8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 2ABC */ sw     $zero, 0x10($sp)
/* 2AC0 */ sw     $zero, 0x14($sp)
/* 2AC4 */ lw     $t6, 0x0($t6)
/* 2AC8 */ sw     $zero, 0x18($sp)
/* 2ACC */ addiu  $a1, $zero, 0x3D8
/* 2AD0 */ lw     $t7, 0x0($t6)
/* 2AD4 */ addiu  $a2, $zero, 0x7F
/* 2AD8 */ or     $a3, $zero, $zero
/* 2ADC */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 2AE0 */ jalr   $t9
/* 2AE4 */ nop
/* 2AE8 */ lw     $gp, 0x28($sp)
/* 2AEC */ addiu  $a0, $zero, 0x272
/* 2AF0 */ addiu  $a1, $zero, 0x1
/* 2AF4 */ lw     $t9, GOT_bitTableSet($gp)
/* 2AF8 */ jalr   $t9
/* 2AFC */ nop
/* 2B00 */ lw     $gp, 0x28($sp)
/* 2B04 */ or     $v0, $zero, $zero
.L2B08:
/* 2B08 */ lw     $ra, 0x2C($sp)
/* 2B0C */ addiu  $sp, $sp, 0x30
/* 2B10 */ jr     $ra
/* 2B14 */ nop
/* 2B18 */ nop
/* 2B1C */ nop

dll_rodata
ro_0:
    .asciz "PUSHPULL OBJECT: hitpoint overflow\n"
    .balign 4
    .asciz "handle is %d\n"
    .balign 4
ro_34:
    .word 0x477FFF00  # 65535f
ro_38:
    .word 0xC6781000  # -15876f
ro_3C:
    .word 0xC4984000  # -1218f
ro_40:
    .word 0xC5EF8000  # -7664f
ro_44:
    .word 0x3DCCCCCD  # 0.1f
ro_48:
    .word 0x3DCCCCCD  # 0.1f
ro_4C:
    .word 0x3F19999A  # 0.6f
ro_50:
    .word 0x3F99999A  # 1.2f
ro_54:
    .word 0x3C23D70A  # 0.01f
ro_58:
    .word 0x461C4000  # 10000f
ro_5C:
    .word 0x3A83126F  # 0.001f
ro_60:
    .word 0x3CA3D70A  # 0.02f
ro_64:
    .word 0x3C23D70A  # 0.01f
ro_68:
    .word 0xC677F800  # -15870f
ro_6C:
    .word 0xC6781000  # -15876f
ro_70:
    .word 0xC4984000  # -1218f
ro_74:
    .word 0xC43F8000  # -766f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000001
    .word 0x00000002
    .word 0x00000003
data_10:
    .word 0x00000004
    .word 0x00000005
    .word 0x00000006
    .word 0x00000007
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_30:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_40:
    .word 0x00000000
    .word 0x00000000
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
