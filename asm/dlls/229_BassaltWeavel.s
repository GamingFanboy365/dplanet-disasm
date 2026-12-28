# DLL 229 (id 0x8014): BassaltWeavel (objects: BassaltWeavel)
# text 0x2FE0, rodata 0x60, data 0x10, bss 0x110
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   BassaltWeavel_ctor
dll_dtor   BassaltWeavel_dtor
dll_export BassaltWeavel_setup  # 0
dll_export BassaltWeavel_control  # 1
dll_export BassaltWeavel_update  # 2
dll_export BassaltWeavel_print  # 3
dll_export BassaltWeavel_free  # 4
dll_export BassaltWeavel_getModelFlags  # 5
dll_export BassaltWeavel_getStateSize  # 6
dll_export BassaltWeavel_getMoveState  # 7
dll_export BassaltWeavel_emptyExport8  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import func_800267A4, 0x1C
got_import D_80092A74, 0x20
got_import D_80092A70, 0x24
got_import hitTrackGetHeights, 0x28
got_import objGetPlayer, 0x2C
got_import gDLL_animseq, 0x30
got_import D_8008C958, 0x34
got_import sqrtf, 0x38
got_import gDLL_partfx, 0x3C
got_import gDLL_objfsa, 0x40
got_import sinTable, 0x44
got_import func_800162F4, 0x48
got_import arctan2f, 0x4C
got_import mtxfFromTransform, 0x50
got_import mtxfQueue, 0x54
got_import modelUpdateHitSpheres, 0x58
got_import objDrawModel, 0x5C
got_import objRemoveFromGroup, 0x60
got_import objDelete, 0x64
got_import objHitsOn, 0x68
got_import objSetAttack, 0x6C
got_import gDLL_objcollide, 0x70
got_import mathRnd, 0x74
got_import hitLinesMove, 0x78
got_import bcopy, 0x7C
got_import voxPathUpdate, 0x80
got_import angleDiff, 0x84
got_import objMove, 0x88
dll_gp_relocs
    .word BassaltWeavel_initStates
    .word BassaltWeavel_ctor
    .word BassaltWeavel_setup
    .word BassaltWeavel_putJointsOnGround
    .word BassaltWeavel_control
    .word BassaltWeavel_poseStraight
    .word BassaltWeavel_poseTurn
    .word BassaltWeavel_poseCurlUp
    .word BassaltWeavel_poseWheel
    .word BassaltWeavel_poseUncurl
    .word BassaltWeavel_poseRaise
    .word BassaltWeavel_poseLook
    .word BassaltWeavel_poseLower
    .word BassaltWeavel_initPoses
    .word BassaltWeavel_pitchJoint
    .word BassaltWeavel_buildPose
    .word BassaltWeavel_print
    .word BassaltWeavel_free
    .word BassaltWeavel_moveStateNormal
    .word BassaltWeavel_stateStart
    .word BassaltWeavel_stateIdle
    .word BassaltWeavel_stateRaise
    .word BassaltWeavel_stateLook
    .word BassaltWeavel_stateLower
    .word BassaltWeavel_stateTurn
    .word BassaltWeavel_isWayBlocked
    .word BassaltWeavel_stateAim
    .word BassaltWeavel_stateCurlUp
    .word BassaltWeavel_stateRoll
    .word BassaltWeavel_stateUncurl
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 1 move state and 10 logic states
glabel BassaltWeavel_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $v0, $v0, %lo(bss_8)
/* 0014 */ lw     $t6, GOT_text($gp)
/* 0018 */ lw     $at, GOT_bss($gp)
/* 001C */ lw     $t7, GOT_text($gp)
/* 0020 */ addiu  $t6, $t6, %lo(BassaltWeavel_moveStateNormal)
/* 0024 */ sw     $t6, %lo(bss_0)($at)
/* 0028 */ lw     $t8, GOT_text($gp)
/* 002C */ lw     $t9, GOT_text($gp)
/* 0030 */ lw     $t0, GOT_text($gp)
/* 0034 */ lw     $t1, GOT_text($gp)
/* 0038 */ lw     $t2, GOT_text($gp)
/* 003C */ lw     $t3, GOT_text($gp)
/* 0040 */ lw     $t4, GOT_text($gp)
/* 0044 */ lw     $t5, GOT_text($gp)
/* 0048 */ lw     $t6, GOT_text($gp)
/* 004C */ addiu  $t7, $t7, %lo(BassaltWeavel_stateStart)
/* 0050 */ addiu  $t8, $t8, %lo(BassaltWeavel_stateIdle)
/* 0054 */ addiu  $t9, $t9, %lo(BassaltWeavel_stateRaise)
/* 0058 */ addiu  $t0, $t0, %lo(BassaltWeavel_stateLook)
/* 005C */ addiu  $t1, $t1, %lo(BassaltWeavel_stateLower)
/* 0060 */ addiu  $t2, $t2, %lo(BassaltWeavel_stateTurn)
/* 0064 */ addiu  $t3, $t3, %lo(BassaltWeavel_stateAim)
/* 0068 */ addiu  $t4, $t4, %lo(BassaltWeavel_stateCurlUp)
/* 006C */ addiu  $t5, $t5, %lo(BassaltWeavel_stateRoll)
/* 0070 */ addiu  $t6, $t6, %lo(BassaltWeavel_stateUncurl)
/* 0074 */ sw     $t7, 0x0($v0)
/* 0078 */ sw     $t8, 0x4($v0)
/* 007C */ sw     $t9, 0x8($v0)
/* 0080 */ sw     $t0, 0xC($v0)
/* 0084 */ sw     $t1, 0x10($v0)
/* 0088 */ sw     $t2, 0x14($v0)
/* 008C */ sw     $t3, 0x18($v0)
/* 0090 */ sw     $t4, 0x1C($v0)
/* 0094 */ sw     $t5, 0x20($v0)
/* 0098 */ sw     $t6, 0x24($v0)
/* 009C */ jr     $ra
/* 00A0 */ nop

glabel BassaltWeavel_ctor
/* 00A4 */ lui    $gp, 0x0
/* 00A8 */ ori    $gp, $gp, 0x0
/* 00AC */ nop
/* 00B0 */ addiu  $sp, $sp, -0x20
/* 00B4 */ sw     $ra, 0x1C($sp)
/* 00B8 */ sw     $gp, 0x18($sp)
/* 00BC */ sw     $a0, 0x20($sp)
/* 00C0 */ lw     $t9, GOT_text($gp)
/* 00C4 */ addiu  $t9, $t9, %lo(BassaltWeavel_initStates)
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lw     $t9, GOT_text($gp)
/* 00D8 */ addiu  $t9, $t9, %lo(BassaltWeavel_initPoses)
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lw     $ra, 0x1C($sp)
/* 00EC */ addiu  $sp, $sp, 0x20
/* 00F0 */ jr     $ra
/* 00F4 */ nop

glabel BassaltWeavel_dtor
/* 00F8 */ sw     $a0, 0x0($sp)
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 0
glabel BassaltWeavel_setup
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x38
/* 0114 */ sw     $s1, 0x28($sp)
/* 0118 */ or     $s1, $a0, $zero
/* 011C */ sw     $ra, 0x34($sp)
/* 0120 */ sw     $gp, 0x30($sp)
/* 0124 */ sw     $s2, 0x2C($sp)
/* 0128 */ sw     $s0, 0x24($sp)
/* 012C */ lw     $s2, 0xB8($s1)
/* 0130 */ beqz   $a2, .L13C
/* 0134 */ addiu  $v0, $zero, 0x6
/* 0138 */ addiu  $v0, $zero, 0x7
.L13C:
/* 013C */ lbu    $t6, 0x2B($a1)
/* 0140 */ addiu  $t0, $zero, 0xA
/* 0144 */ addiu  $t1, $zero, 0x108
/* 0148 */ andi   $t7, $t6, 0x20
/* 014C */ bnez   $t7, .L15C
/* 0150 */ lui    $at, 0x41A0
/* 0154 */ ori    $t8, $v0, 0x8
/* 0158 */ andi   $v0, $t8, 0xFF
.L15C:
/* 015C */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0160 */ mtc1   $at, $f4
/* 0164 */ sw     $t0, 0x10($sp)
/* 0168 */ lw     $t2, 0x0($t2)
/* 016C */ sw     $t1, 0x14($sp)
/* 0170 */ sw     $v0, 0x18($sp)
/* 0174 */ swc1   $f4, 0x1C($sp)
/* 0178 */ lw     $t3, 0x0($t2)
/* 017C */ or     $a0, $s1, $zero
/* 0180 */ or     $a2, $s2, $zero
/* 0184 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 0188 */ addiu  $a3, $zero, 0x1
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lui    $at, 0x4040
/* 0198 */ mtc1   $at, $f8
/* 019C */ lwc1   $f6, 0xA8($s1)
/* 01A0 */ lw     $gp, 0x30($sp)
/* 01A4 */ sw     $zero, 0xBC($s1)
/* 01A8 */ mul.s  $f10, $f6, $f8
/* 01AC */ addiu  $a1, $zero, 0x1C
/* 01B0 */ swc1   $f10, 0xA8($s1)
/* 01B4 */ lw     $t9, GOT_bzero($gp)
/* 01B8 */ lw     $s0, 0x3F4($s2)
/* 01BC */ jalr   $t9
/* 01C0 */ or     $a0, $s0, $zero
/* 01C4 */ lh     $t4, 0x0($s1)
/* 01C8 */ lw     $gp, 0x30($sp)
/* 01CC */ mtc1   $zero, $f0
/* 01D0 */ sh     $t4, 0x10($s0)
/* 01D4 */ lh     $t5, 0x0($s1)
/* 01D8 */ sh     $zero, 0x14($s0)
/* 01DC */ sb     $zero, 0x19($s0)
/* 01E0 */ sb     $zero, 0x1A($s0)
/* 01E4 */ swc1   $f0, 0x0($s0)
/* 01E8 */ swc1   $f0, 0x4($s0)
/* 01EC */ sh     $t5, 0x12($s0)
/* 01F0 */ lw     $t9, GOT_objSetAnim($gp)
/* 01F4 */ mfc1   $a2, $f0
/* 01F8 */ or     $a0, $s1, $zero
/* 01FC */ or     $a1, $zero, $zero
/* 0200 */ jalr   $t9
/* 0204 */ or     $a3, $zero, $zero
/* 0208 */ lw     $gp, 0x30($sp)
/* 020C */ sh     $zero, 0x26C($s2)
/* 0210 */ sh     $zero, 0x268($s2)
/* 0214 */ sh     $zero, 0x3B6($s2)
/* 0218 */ sb     $zero, 0x3B4($s2)
/* 021C */ sb     $zero, 0x25B($s2)
/* 0220 */ lw     $t9, GOT_func_800267A4($gp)
/* 0224 */ or     $a0, $s1, $zero
/* 0228 */ jalr   $t9
/* 022C */ nop
/* 0230 */ lw     $gp, 0x30($sp)
/* 0234 */ lw     $ra, 0x34($sp)
/* 0238 */ lw     $s0, 0x24($sp)
/* 023C */ lw     $s1, 0x28($sp)
/* 0240 */ lw     $s2, 0x2C($sp)
/* 0244 */ jr     $ra
/* 0248 */ addiu  $sp, $sp, 0x38

# sets the height of each joint to the ground below it
glabel BassaltWeavel_putJointsOnGround
/* 024C */ lui    $gp, 0x0
/* 0250 */ ori    $gp, $gp, 0x0
/* 0254 */ nop
/* 0258 */ addiu  $sp, $sp, -0x98
/* 025C */ sw     $s2, 0x48($sp)
/* 0260 */ or     $s2, $a0, $zero
/* 0264 */ sw     $ra, 0x64($sp)
/* 0268 */ sw     $gp, 0x60($sp)
/* 026C */ sw     $s7, 0x5C($sp)
/* 0270 */ sw     $s6, 0x58($sp)
/* 0274 */ sw     $s5, 0x54($sp)
/* 0278 */ sw     $s4, 0x50($sp)
/* 027C */ sw     $s3, 0x4C($sp)
/* 0280 */ sw     $s1, 0x44($sp)
/* 0284 */ sw     $s0, 0x40($sp)
/* 0288 */ sdc1   $f24, 0x38($sp)
/* 028C */ sdc1   $f22, 0x30($sp)
/* 0290 */ sdc1   $f20, 0x28($sp)
/* 0294 */ sw     $a1, 0x9C($sp)
/* 0298 */ lw     $s1, GOT_bss($gp)
/* 029C */ lui    $at, 0xBF80
/* 02A0 */ mtc1   $at, $f24
/* 02A4 */ mtc1   $zero, $f22
/* 02A8 */ addiu  $s3, $zero, 0x6
/* 02AC */ addiu  $s7, $zero, -0x1
/* 02B0 */ addiu  $s6, $sp, 0x90
/* 02B4 */ lw     $s5, GOT_D_80092A74($gp)
/* 02B8 */ lw     $s4, GOT_D_80092A70($gp)
/* 02BC */ addiu  $s1, $s1, %lo(bss_C0)
.L2C0:
/* 02C0 */ lwc1   $f4, 0xC($s1)
/* 02C4 */ lwc1   $f6, 0x0($s4)
/* 02C8 */ lwc1   $f10, 0x14($s1)
/* 02CC */ lwc1   $f16, 0x0($s5)
/* 02D0 */ add.s  $f8, $f4, $f6
/* 02D4 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 02D8 */ lw     $at, GOT_ro($gp)
/* 02DC */ add.s  $f18, $f10, $f16
/* 02E0 */ lw     $a2, 0x10($s2)
/* 02E4 */ mfc1   $a1, $f8
/* 02E8 */ sw     $zero, 0x18($sp)
/* 02EC */ mfc1   $a3, $f18
/* 02F0 */ sw     $zero, 0x14($sp)
/* 02F4 */ sw     $s6, 0x10($sp)
/* 02F8 */ or     $a0, $s2, $zero
/* 02FC */ addiu  $s0, $zero, -0x1
/* 0300 */ jalr   $t9
/* 0304 */ lwc1   $f20, %lo(ro_0)($at)
/* 0308 */ lw     $gp, 0x60($sp)
/* 030C */ beqz   $v0, .L370
/* 0310 */ addiu  $v1, $v0, -0x1
/* 0314 */ lw     $t6, 0x90($sp)
/* 0318 */ sll    $t7, $v1, 2
/* 031C */ lwc1   $f2, 0x10($s2)
/* 0320 */ addu   $a0, $t6, $t7
.L324:
/* 0324 */ lw     $t8, 0x0($a0)
/* 0328 */ or     $v0, $v1, $zero
/* 032C */ addiu  $a0, $a0, -0x4
/* 0330 */ lwc1   $f4, 0x0($t8)
/* 0334 */ sub.s  $f0, $f4, $f2
/* 0338 */ c.lt.s $f0, $f22
/* 033C */ nop
/* 0340 */ bc1fl  .L354
/* 0344 */ c.lt.s $f0, $f20
/* 0348 */ mul.s  $f0, $f0, $f24
/* 034C */ nop
/* 0350 */ c.lt.s $f0, $f20
.L354:
/* 0354 */ nop
/* 0358 */ bc1f   .L368
/* 035C */ nop
/* 0360 */ or     $s0, $v1, $zero
/* 0364 */ mov.s  $f20, $f0
.L368:
/* 0368 */ bnez   $v1, .L324
/* 036C */ addiu  $v1, $v1, -0x1
.L370:
/* 0370 */ beq    $s0, $s7, .L3A0
/* 0374 */ or     $v0, $s3, $zero
/* 0378 */ lw     $t9, 0x90($sp)
/* 037C */ sll    $t0, $s0, 2
/* 0380 */ lwc1   $f6, 0x10($s1)
/* 0384 */ lwc1   $f8, 0x10($s2)
/* 0388 */ addu   $t1, $t9, $t0
/* 038C */ lw     $t2, 0x0($t1)
/* 0390 */ sub.s  $f0, $f6, $f8
/* 0394 */ lwc1   $f10, 0x0($t2)
/* 0398 */ add.s  $f16, $f10, $f0
/* 039C */ swc1   $f16, 0x10($s1)
.L3A0:
/* 03A0 */ addiu  $s1, $s1, -0x18
/* 03A4 */ bnez   $s3, .L2C0
/* 03A8 */ addiu  $s3, $s3, -0x1
/* 03AC */ lw     $ra, 0x64($sp)
/* 03B0 */ ldc1   $f20, 0x28($sp)
/* 03B4 */ ldc1   $f22, 0x30($sp)
/* 03B8 */ ldc1   $f24, 0x38($sp)
/* 03BC */ lw     $s0, 0x40($sp)
/* 03C0 */ lw     $s1, 0x44($sp)
/* 03C4 */ lw     $s2, 0x48($sp)
/* 03C8 */ lw     $s3, 0x4C($sp)
/* 03CC */ lw     $s4, 0x50($sp)
/* 03D0 */ lw     $s5, 0x54($sp)
/* 03D4 */ lw     $s6, 0x58($sp)
/* 03D8 */ lw     $s7, 0x5C($sp)
/* 03DC */ jr     $ra
/* 03E0 */ addiu  $sp, $sp, 0x98

# export 1
glabel BassaltWeavel_control
/* 03E4 */ lui    $gp, 0x0
/* 03E8 */ ori    $gp, $gp, 0x0
/* 03EC */ nop
/* 03F0 */ addiu  $sp, $sp, -0x80
/* 03F4 */ sw     $s1, 0x34($sp)
/* 03F8 */ or     $s1, $a0, $zero
/* 03FC */ sw     $ra, 0x3C($sp)
/* 0400 */ sw     $gp, 0x38($sp)
/* 0404 */ sw     $s0, 0x30($sp)
/* 0408 */ lw     $t7, GOT_data($gp)
/* 040C */ addiu  $t6, $sp, 0x78
/* 0410 */ addiu  $t7, $t7, %lo(data_8)
/* 0414 */ lw     $at, 0x0($t7)
/* 0418 */ lw     $t2, 0x4($t7)
/* 041C */ sw     $at, 0x0($t6)
/* 0420 */ sw     $t2, 0x4($t6)
/* 0424 */ lw     $s0, 0xB8($s1)
/* 0428 */ lw     $t9, GOT_objGetPlayer($gp)
/* 042C */ lw     $a3, 0x4C($s1)
/* 0430 */ lw     $v1, 0x3F4($s0)
/* 0434 */ sw     $a3, 0x74($sp)
/* 0438 */ jalr   $t9
/* 043C */ sw     $v1, 0x68($sp)
/* 0440 */ sw     $v0, 0x64($sp)
/* 0444 */ lw     $t3, 0xDC($s1)
/* 0448 */ lw     $gp, 0x38($sp)
/* 044C */ lw     $v1, 0x68($sp)
/* 0450 */ bnez   $t3, .L9BC
/* 0454 */ lw     $a3, 0x74($sp)
/* 0458 */ lw     $t4, 0xE0($s1)
/* 045C */ bnez   $t4, .L4B0
/* 0460 */ nop
/* 0464 */ lwc1   $f4, 0x8($a3)
/* 0468 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 046C */ or     $a1, $s1, $zero
/* 0470 */ swc1   $f4, 0xC($s1)
/* 0474 */ lwc1   $f6, 0xC($a3)
/* 0478 */ addiu  $a2, $zero, -0x1
/* 047C */ swc1   $f6, 0x10($s1)
/* 0480 */ lwc1   $f8, 0x10($a3)
/* 0484 */ swc1   $f8, 0x14($s1)
/* 0488 */ lw     $t5, 0x0($t5)
/* 048C */ lb     $a0, 0x2E($a3)
/* 0490 */ lw     $t9, 0x0($t5)
/* 0494 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ lw     $gp, 0x38($sp)
/* 04A4 */ addiu  $t8, $zero, 0x1
/* 04A8 */ b      .L9BC
/* 04AC */ sw     $t8, 0xE0($s1)
.L4B0:
/* 04B0 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 04B4 */ sw     $v1, 0x68($sp)
/* 04B8 */ or     $a0, $s1, $zero
/* 04BC */ lw     $t6, 0x0($t6)
/* 04C0 */ or     $a1, $s0, $zero
/* 04C4 */ or     $a2, $zero, $zero
/* 04C8 */ lw     $t7, 0x0($t6)
/* 04CC */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 04D0 */ jalr   $t9
/* 04D4 */ nop
/* 04D8 */ lw     $gp, 0x38($sp)
/* 04DC */ beqz   $v0, .L9BC
/* 04E0 */ lw     $v1, 0x68($sp)
/* 04E4 */ lbu    $t2, 0x19($v1)
/* 04E8 */ bnez   $t2, .L504
/* 04EC */ nop
/* 04F0 */ mtc1   $zero, $f10
/* 04F4 */ mtc1   $zero, $f16
/* 04F8 */ swc1   $f10, 0x0($v1)
/* 04FC */ b      .L520
/* 0500 */ swc1   $f16, 0x4($v1)
.L504:
/* 0504 */ lw     $at, GOT_D_8008C958($gp)
/* 0508 */ lwc1   $f18, 0x4($v1)
/* 050C */ lwc1   $f8, 0x0($v1)
/* 0510 */ lwc1   $f4, 0x0($at)
/* 0514 */ mul.s  $f6, $f18, $f4
/* 0518 */ add.s  $f10, $f8, $f6
/* 051C */ swc1   $f10, 0x0($v1)
.L520:
/* 0520 */ lui    $at, 0x4000
/* 0524 */ mtc1   $at, $f0
/* 0528 */ lwc1   $f16, 0x0($v1)
/* 052C */ c.le.s $f0, $f16
/* 0530 */ nop
/* 0534 */ bc1fl  .L574
/* 0538 */ lh     $t5, 0x3B6($s0)
/* 053C */ mtc1   $zero, $f18
/* 0540 */ lwc1   $f4, 0x4($v1)
/* 0544 */ c.eq.s $f18, $f4
/* 0548 */ nop
/* 054C */ bc1tl  .L574
/* 0550 */ lh     $t5, 0x3B6($s0)
/* 0554 */ lbu    $t3, 0x1A($v1)
/* 0558 */ mtc1   $zero, $f8
/* 055C */ swc1   $f0, 0x0($v1)
/* 0560 */ beqz   $t3, .L570
/* 0564 */ swc1   $f8, 0x4($v1)
/* 0568 */ lh     $t4, 0x12($v1)
/* 056C */ sh     $t4, 0x0($s1)
.L570:
/* 0570 */ lh     $t5, 0x3B6($s0)
.L574:
/* 0574 */ addiu  $at, $zero, 0x1
/* 0578 */ beql   $t5, $at, .L690
/* 057C */ lw     $v0, 0x2C8($s0)
/* 0580 */ lhu    $t8, 0x3E2($s0)
/* 0584 */ or     $a0, $s1, $zero
/* 0588 */ or     $a1, $s0, $zero
/* 058C */ mtc1   $t8, $f6
/* 0590 */ lui    $at, 0x4F80
/* 0594 */ bgez   $t8, .L5A8
/* 0598 */ cvt.s.w $f6, $f6
/* 059C */ mtc1   $at, $f10
/* 05A0 */ nop
/* 05A4 */ add.s  $f6, $f6, $f10
.L5A8:
/* 05A8 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 05AC */ mfc1   $a2, $f6
/* 05B0 */ ori    $a3, $zero, 0x8000
/* 05B4 */ lw     $t6, 0x0($t6)
/* 05B8 */ lw     $t7, 0x0($t6)
/* 05BC */ lw     $t9, 0x48($t7)  # gDLL_baddiecontrol[17]
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ beqz   $v0, .L634
/* 05CC */ lw     $gp, 0x38($sp)
/* 05D0 */ lh     $a3, 0x39E($s0)
/* 05D4 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 05D8 */ addiu  $t2, $zero, -0x1
/* 05DC */ sw     $t2, 0x20($sp)
/* 05E0 */ lw     $t3, 0x0($t3)
/* 05E4 */ sw     $v0, 0x60($sp)
/* 05E8 */ sw     $zero, 0x1C($sp)
/* 05EC */ sw     $zero, 0x18($sp)
/* 05F0 */ sw     $zero, 0x14($sp)
/* 05F4 */ sw     $zero, 0x10($sp)
/* 05F8 */ lw     $t4, 0x0($t3)
/* 05FC */ or     $a0, $s1, $zero
/* 0600 */ or     $a1, $s0, $zero
/* 0604 */ lw     $t9, 0x28($t4)  # gDLL_baddiecontrol[9]
/* 0608 */ addiu  $a2, $s0, 0x34C
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ lw     $v1, 0x60($sp)
/* 0618 */ lw     $gp, 0x38($sp)
/* 061C */ addiu  $t5, $zero, 0x1
/* 0620 */ addiu  $t8, $zero, 0x2
/* 0624 */ sb     $zero, 0x33D($s0)
/* 0628 */ sh     $t5, 0x3B6($s0)
/* 062C */ sb     $t8, 0x3B4($s0)
/* 0630 */ sw     $v1, 0x2C8($s0)
.L634:
/* 0634 */ lw     $t6, 0x2C8($s0)
/* 0638 */ beql   $t6, $zero, .L690
/* 063C */ lw     $v0, 0x2C8($s0)
/* 0640 */ lh     $t7, 0x3B6($s0)
/* 0644 */ addiu  $at, $zero, 0x2
/* 0648 */ bnel   $t7, $at, .L690
/* 064C */ lw     $v0, 0x2C8($s0)
/* 0650 */ lhu    $t2, 0x3E2($s0)
/* 0654 */ lui    $at, 0x4F80
/* 0658 */ addiu  $t3, $zero, 0x1
/* 065C */ mtc1   $t2, $f16
/* 0660 */ bgez   $t2, .L674
/* 0664 */ cvt.s.w $f18, $f16
/* 0668 */ mtc1   $at, $f4
/* 066C */ nop
/* 0670 */ add.s  $f18, $f18, $f4
.L674:
/* 0674 */ lwc1   $f8, 0x2B8($s0)
/* 0678 */ c.le.s $f8, $f18
/* 067C */ nop
/* 0680 */ bc1fl  .L690
/* 0684 */ lw     $v0, 0x2C8($s0)
/* 0688 */ sh     $t3, 0x3B6($s0)
/* 068C */ lw     $v0, 0x2C8($s0)
.L690:
/* 0690 */ addiu  $t4, $s0, 0x34C
/* 0694 */ sw     $t4, 0x44($sp)
/* 0698 */ beql   $v0, $zero, .L70C
/* 069C */ lbu    $t8, 0x3B0($s0)
/* 06A0 */ lwc1   $f6, 0x18($v0)
/* 06A4 */ lwc1   $f10, 0x18($s1)
/* 06A8 */ sub.s  $f16, $f6, $f10
/* 06AC */ swc1   $f16, 0x54($sp)
/* 06B0 */ lw     $t9, 0x2C8($s0)
/* 06B4 */ lwc1   $f18, 0x1C($s1)
/* 06B8 */ lwc1   $f4, 0x1C($t9)
/* 06BC */ lw     $t9, GOT_sqrtf($gp)
/* 06C0 */ sub.s  $f8, $f4, $f18
/* 06C4 */ lwc1   $f4, 0x54($sp)
/* 06C8 */ swc1   $f8, 0x58($sp)
/* 06CC */ lw     $t5, 0x2C8($s0)
/* 06D0 */ lwc1   $f10, 0x20($s1)
/* 06D4 */ mul.s  $f18, $f4, $f4
/* 06D8 */ lwc1   $f6, 0x20($t5)
/* 06DC */ lwc1   $f8, 0x58($sp)
/* 06E0 */ sub.s  $f16, $f6, $f10
/* 06E4 */ mul.s  $f6, $f8, $f8
/* 06E8 */ swc1   $f16, 0x5C($sp)
/* 06EC */ lwc1   $f16, 0x5C($sp)
/* 06F0 */ mul.s  $f4, $f16, $f16
/* 06F4 */ add.s  $f10, $f18, $f6
/* 06F8 */ jalr   $t9
/* 06FC */ add.s  $f12, $f4, $f10
/* 0700 */ lw     $gp, 0x38($sp)
/* 0704 */ swc1   $f0, 0x2B8($s0)
/* 0708 */ lbu    $t8, 0x3B0($s0)
.L70C:
/* 070C */ addiu  $t7, $zero, -0x1
/* 0710 */ andi   $t6, $t8, 0x20
/* 0714 */ bnez   $t6, .L75C
/* 0718 */ nop
/* 071C */ sw     $t7, 0x10($sp)
/* 0720 */ lh     $t2, 0x3A6($s0)
/* 0724 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0728 */ or     $a0, $s1, $zero
/* 072C */ sw     $t2, 0x14($sp)
/* 0730 */ lh     $t3, 0x3A4($s0)
/* 0734 */ lw     $t4, 0x0($t4)
/* 0738 */ or     $a1, $s0, $zero
/* 073C */ sw     $t3, 0x18($sp)
/* 0740 */ lw     $t9, 0x0($t4)
/* 0744 */ addiu  $a2, $s0, 0x3B2
/* 0748 */ addiu  $a3, $zero, -0x1
/* 074C */ lw     $t9, 0x3C($t9)  # gDLL_baddiecontrol[14]
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $gp, 0x38($sp)
.L75C:
/* 075C */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0760 */ lh     $a3, 0x39E($s0)
/* 0764 */ sw     $zero, 0x1C($sp)
/* 0768 */ lw     $t5, 0x0($t5)
/* 076C */ sw     $zero, 0x18($sp)
/* 0770 */ sw     $zero, 0x14($sp)
/* 0774 */ sw     $zero, 0x10($sp)
/* 0778 */ lw     $t8, 0x0($t5)
/* 077C */ or     $a0, $s1, $zero
/* 0780 */ or     $a1, $s0, $zero
/* 0784 */ lw     $t9, 0x54($t8)  # gDLL_baddiecontrol[20]
/* 0788 */ lw     $a2, 0x44($sp)
/* 078C */ jalr   $t9
/* 0790 */ nop
/* 0794 */ lb     $t6, 0x348($s0)
/* 0798 */ lw     $gp, 0x38($sp)
/* 079C */ addiu  $t7, $zero, 0x1
/* 07A0 */ blez   $t6, .L930
/* 07A4 */ addiu  $t2, $s0, 0x3A8
/* 07A8 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 07AC */ lh     $a3, 0x39E($s0)
/* 07B0 */ lw     $t3, GOT_bss($gp)
/* 07B4 */ lw     $t4, 0x0($t4)
/* 07B8 */ sw     $t2, 0x1C($sp)
/* 07BC */ addiu  $t3, $t3, %lo(bss_D8)
/* 07C0 */ sw     $t3, 0x20($sp)
/* 07C4 */ sw     $t7, 0x18($sp)
/* 07C8 */ sw     $zero, 0x14($sp)
/* 07CC */ sw     $zero, 0x10($sp)
/* 07D0 */ lw     $t5, 0x0($t4)
/* 07D4 */ or     $a0, $s1, $zero
/* 07D8 */ or     $a1, $s0, $zero
/* 07DC */ lw     $t9, 0x50($t5)  # gDLL_baddiecontrol[19]
/* 07E0 */ lw     $a2, 0x44($sp)
/* 07E4 */ jalr   $t9
/* 07E8 */ nop
/* 07EC */ beqz   $v0, .L930
/* 07F0 */ lw     $gp, 0x38($sp)
/* 07F4 */ lw     $t8, 0x64($sp)
/* 07F8 */ lw     $a0, 0xC8($t8)
/* 07FC */ lw     $t6, 0x68($a0)
/* 0800 */ lw     $t7, 0x0($t6)
/* 0804 */ lw     $t9, 0x50($t7)
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ slti   $at, $v0, 0x4
/* 0814 */ lw     $gp, 0x38($sp)
/* 0818 */ bnez   $at, .L824
/* 081C */ or     $v1, $v0, $zero
/* 0820 */ addiu  $v1, $zero, 0x3
.L824:
/* 0824 */ sll    $t2, $v1, 1
/* 0828 */ addiu  $t3, $sp, 0x78
/* 082C */ addu   $t1, $t2, $t3
/* 0830 */ lh     $t4, 0x0($t1)
/* 0834 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0838 */ lw     $at, GOT_bss($gp)
/* 083C */ mtc1   $t4, $f8
/* 0840 */ lw     $t8, 0x0($t8)
/* 0844 */ addiu  $t5, $zero, -0x1
/* 0848 */ cvt.s.w $f18, $f8
/* 084C */ sw     $t5, 0x10($sp)
/* 0850 */ sw     $t1, 0x44($sp)
/* 0854 */ sw     $zero, 0x14($sp)
/* 0858 */ lw     $a2, GOT_bss($gp)
/* 085C */ lui    $a3, 0x20
/* 0860 */ swc1   $f18, %lo(bss_E0)($at)
/* 0864 */ lw     $t6, 0x0($t8)
/* 0868 */ ori    $a3, $a3, 0x1
/* 086C */ or     $a0, $s1, $zero
/* 0870 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0874 */ addiu  $a1, $zero, 0x323
/* 0878 */ addiu  $a2, $a2, %lo(bss_D8)
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $gp, 0x38($sp)
/* 0888 */ lwc1   $f16, 0xC($s1)
/* 088C */ lw     $t1, 0x44($sp)
/* 0890 */ lw     $at, GOT_bss($gp)
/* 0894 */ addiu  $t0, $zero, 0x3
/* 0898 */ lwc1   $f6, %lo(bss_E4)($at)
/* 089C */ sub.s  $f4, $f6, $f16
/* 08A0 */ swc1   $f4, %lo(bss_E4)($at)
/* 08A4 */ lw     $at, GOT_bss($gp)
/* 08A8 */ lwc1   $f8, 0x10($s1)
/* 08AC */ lwc1   $f10, %lo(bss_E8)($at)
/* 08B0 */ sub.s  $f18, $f10, $f8
/* 08B4 */ swc1   $f18, %lo(bss_E8)($at)
/* 08B8 */ lw     $at, GOT_bss($gp)
/* 08BC */ lwc1   $f16, 0x14($s1)
/* 08C0 */ lwc1   $f6, %lo(bss_EC)($at)
/* 08C4 */ sub.s  $f4, $f6, $f16
/* 08C8 */ swc1   $f4, %lo(bss_EC)($at)
/* 08CC */ lh     $t7, 0x0($t1)
/* 08D0 */ lw     $at, GOT_bss($gp)
/* 08D4 */ mtc1   $t7, $f10
/* 08D8 */ nop
/* 08DC */ cvt.s.w $f8, $f10
/* 08E0 */ swc1   $f8, %lo(bss_E0)($at)
.L8E4:
/* 08E4 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 08E8 */ addiu  $t2, $zero, -0x1
/* 08EC */ sw     $t2, 0x10($sp)
/* 08F0 */ lw     $t3, 0x0($t3)
/* 08F4 */ sw     $zero, 0x14($sp)
/* 08F8 */ sw     $t0, 0x50($sp)
/* 08FC */ lw     $t4, 0x0($t3)
/* 0900 */ lw     $a2, GOT_bss($gp)
/* 0904 */ or     $a0, $s1, $zero
/* 0908 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 090C */ addiu  $a1, $zero, 0x324
/* 0910 */ addiu  $a3, $zero, 0x2
/* 0914 */ jalr   $t9
/* 0918 */ addiu  $a2, $a2, %lo(bss_D8)
/* 091C */ lw     $t0, 0x50($sp)
/* 0920 */ lw     $gp, 0x38($sp)
/* 0924 */ or     $v1, $t0, $zero
/* 0928 */ bnez   $t0, .L8E4
/* 092C */ addiu  $t0, $t0, -0x1
.L930:
/* 0930 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0934 */ or     $a0, $s1, $zero
/* 0938 */ or     $a1, $s0, $zero
/* 093C */ lw     $t5, 0x0($t5)
/* 0940 */ addiu  $a2, $zero, 0x0
/* 0944 */ addiu  $a3, $zero, -0x1
/* 0948 */ lw     $t8, 0x0($t5)
/* 094C */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ lw     $gp, 0x38($sp)
/* 095C */ lw     $t6, 0xC0($s1)
/* 0960 */ or     $a0, $s1, $zero
/* 0964 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0968 */ lw     $t7, GOT_bss($gp)
/* 096C */ lw     $t2, GOT_bss($gp)
/* 0970 */ sw     $t6, 0x3AC($s0)
/* 0974 */ sw     $zero, 0xC0($s1)
/* 0978 */ lw     $t3, 0x0($t3)
/* 097C */ lw     $at, GOT_D_8008C958($gp)
/* 0980 */ addiu  $t7, $t7, %lo(bss_0)
/* 0984 */ addiu  $t2, $t2, %lo(bss_8)
/* 0988 */ sw     $t2, 0x14($sp)
/* 098C */ sw     $t7, 0x10($sp)
/* 0990 */ lw     $t4, 0x0($t3)
/* 0994 */ lwc1   $f0, 0x0($at)
/* 0998 */ or     $a1, $s0, $zero
/* 099C */ lw     $t9, 0x8($t4)  # gDLL_objfsa[1]
/* 09A0 */ mfc1   $a2, $f0
/* 09A4 */ mfc1   $a3, $f0
/* 09A8 */ jalr   $t9
/* 09AC */ nop
/* 09B0 */ lw     $t5, 0x3AC($s0)
/* 09B4 */ lw     $gp, 0x38($sp)
/* 09B8 */ sw     $t5, 0xC0($s1)
.L9BC:
/* 09BC */ lw     $ra, 0x3C($sp)
/* 09C0 */ lw     $s0, 0x30($sp)
/* 09C4 */ lw     $s1, 0x34($sp)
/* 09C8 */ jr     $ra
/* 09CC */ addiu  $sp, $sp, 0x80

# export 2
glabel BassaltWeavel_update
/* 09D0 */ sw     $a0, 0x0($sp)
/* 09D4 */ jr     $ra
/* 09D8 */ nop

# pose 0: joints in a row, 9 apart, along its direction
glabel BassaltWeavel_poseStraight
/* 09DC */ lui    $gp, 0x0
/* 09E0 */ ori    $gp, $gp, 0x0
/* 09E4 */ nop
/* 09E8 */ addiu  $sp, $sp, -0x28
/* 09EC */ sw     $ra, 0x1C($sp)
/* 09F0 */ sw     $gp, 0x18($sp)
/* 09F4 */ or     $a3, $a0, $zero
/* 09F8 */ mtc1   $a2, $f4
/* 09FC */ lui    $at, 0x4060
/* 0A00 */ mtc1   $at, $f8
/* 0A04 */ cvt.s.w $f6, $f4
/* 0A08 */ sub.s  $f10, $f6, $f8
/* 0A0C */ swc1   $f10, 0x24($sp)
/* 0A10 */ lh     $t6, 0x0($a3)
/* 0A14 */ sh     $t6, 0x0($a1)
/* 0A18 */ lh     $t7, 0x2($a3)
/* 0A1C */ sh     $t7, 0x2($a1)
/* 0A20 */ lh     $t8, 0x4($a3)
/* 0A24 */ sh     $t8, 0x4($a1)
/* 0A28 */ lw     $t9, GOT_sinTable($gp)
/* 0A2C */ lh     $a0, 0x0($a3)
/* 0A30 */ sw     $a3, 0x28($sp)
/* 0A34 */ jalr   $t9
/* 0A38 */ sw     $a1, 0x2C($sp)
/* 0A3C */ lui    $at, 0x4110
/* 0A40 */ mtc1   $at, $f16
/* 0A44 */ lwc1   $f4, 0x24($sp)
/* 0A48 */ lw     $a3, 0x28($sp)
/* 0A4C */ mul.s  $f18, $f0, $f16
/* 0A50 */ lw     $a1, 0x2C($sp)
/* 0A54 */ lwc1   $f8, 0xC($a3)
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ lui    $at, 0x40A0
/* 0A60 */ mul.s  $f6, $f18, $f4
/* 0A64 */ mtc1   $at, $f18
/* 0A68 */ add.s  $f10, $f6, $f8
/* 0A6C */ swc1   $f10, 0xC($a1)
/* 0A70 */ lwc1   $f16, 0x10($a3)
/* 0A74 */ add.s  $f4, $f16, $f18
/* 0A78 */ swc1   $f4, 0x10($a1)
/* 0A7C */ lw     $t9, GOT_func_800162F4($gp)
/* 0A80 */ lh     $a0, 0x0($a3)
/* 0A84 */ jalr   $t9
/* 0A88 */ nop
/* 0A8C */ lui    $at, 0x4110
/* 0A90 */ mtc1   $at, $f6
/* 0A94 */ lwc1   $f10, 0x24($sp)
/* 0A98 */ lw     $a3, 0x28($sp)
/* 0A9C */ mul.s  $f8, $f0, $f6
/* 0AA0 */ lw     $a1, 0x2C($sp)
/* 0AA4 */ lwc1   $f18, 0x14($a3)
/* 0AA8 */ lw     $gp, 0x18($sp)
/* 0AAC */ mul.s  $f16, $f8, $f10
/* 0AB0 */ add.s  $f4, $f16, $f18
/* 0AB4 */ swc1   $f4, 0x14($a1)
/* 0AB8 */ lwc1   $f6, 0x8($a3)
/* 0ABC */ swc1   $f6, 0x8($a1)
/* 0AC0 */ lw     $ra, 0x1C($sp)
/* 0AC4 */ jr     $ra
/* 0AC8 */ addiu  $sp, $sp, 0x28

# pose 1: a wave of up to 8 height runs along the body while it turns to a new direction
glabel BassaltWeavel_poseTurn
/* 0ACC */ lui    $gp, 0x0
/* 0AD0 */ ori    $gp, $gp, 0x0
/* 0AD4 */ nop
/* 0AD8 */ addiu  $sp, $sp, -0x48
/* 0ADC */ lui    $at, 0x4780
/* 0AE0 */ sw     $s1, 0x1C($sp)
/* 0AE4 */ sw     $s0, 0x18($sp)
/* 0AE8 */ mtc1   $at, $f12
/* 0AEC */ or     $s0, $a0, $zero
/* 0AF0 */ or     $s1, $a1, $zero
/* 0AF4 */ sw     $ra, 0x24($sp)
/* 0AF8 */ sw     $gp, 0x20($sp)
/* 0AFC */ mtc1   $a2, $f4
/* 0B00 */ lui    $at, 0x4060
/* 0B04 */ mtc1   $at, $f6
/* 0B08 */ cvt.s.w $f0, $f4
/* 0B0C */ lui    $at, 0x40E0
/* 0B10 */ mtc1   $at, $f16
/* 0B14 */ lw     $v0, 0xB8($s0)
/* 0B18 */ lui    $at, 0x4780
/* 0B1C */ div.s  $f18, $f0, $f16
/* 0B20 */ lw     $v1, 0x3F4($v0)
/* 0B24 */ sub.s  $f8, $f0, $f6
/* 0B28 */ mtc1   $at, $f6
/* 0B2C */ swc1   $f8, 0x38($sp)
/* 0B30 */ lwc1   $f10, 0x0($v1)
/* 0B34 */ sub.s  $f4, $f10, $f18
/* 0B38 */ mul.s  $f2, $f4, $f6
/* 0B3C */ c.le.s $f12, $f2
/* 0B40 */ nop
/* 0B44 */ bc1fl  .LB58
/* 0B48 */ mtc1   $zero, $f0
/* 0B4C */ b      .LB70
/* 0B50 */ mov.s  $f2, $f12
/* 0B54 */ mtc1   $zero, $f0
.LB58:
/* 0B58 */ nop
/* 0B5C */ c.lt.s $f2, $f0
/* 0B60 */ nop
/* 0B64 */ bc1fl  .LB74
/* 0B68 */ trunc.w.s $f8, $f2
/* 0B6C */ mov.s  $f2, $f0
.LB70:
/* 0B70 */ trunc.w.s $f8, $f2
.LB74:
/* 0B74 */ lw     $t9, GOT_func_800162F4($gp)
/* 0B78 */ sw     $v1, 0x40($sp)
/* 0B7C */ swc1   $f2, 0x34($sp)
/* 0B80 */ mfc1   $a0, $f8
/* 0B84 */ jalr   $t9
/* 0B88 */ nop
/* 0B8C */ lui    $at, 0xBF00
/* 0B90 */ mtc1   $at, $f16
/* 0B94 */ lui    $at, 0x3F00
/* 0B98 */ mtc1   $at, $f18
/* 0B9C */ lui    $at, 0x4000
/* 0BA0 */ lwc1   $f2, 0x34($sp)
/* 0BA4 */ mtc1   $at, $f6
/* 0BA8 */ mul.s  $f10, $f0, $f16
/* 0BAC */ lw     $gp, 0x20($sp)
/* 0BB0 */ lw     $t9, GOT_func_800162F4($gp)
/* 0BB4 */ div.s  $f8, $f2, $f6
/* 0BB8 */ add.s  $f4, $f10, $f18
/* 0BBC */ swc1   $f4, 0x30($sp)
/* 0BC0 */ trunc.w.s $f16, $f8
/* 0BC4 */ mfc1   $a0, $f16
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lw     $v1, 0x40($sp)
/* 0BD4 */ lui    $at, 0xBF00
/* 0BD8 */ mtc1   $at, $f10
/* 0BDC */ lh     $t8, 0x14($v1)
/* 0BE0 */ lui    $at, 0x3F00
/* 0BE4 */ mul.s  $f18, $f0, $f10
/* 0BE8 */ mtc1   $t8, $f8
/* 0BEC */ mtc1   $at, $f4
/* 0BF0 */ lh     $t9, 0x10($v1)
/* 0BF4 */ lw     $gp, 0x20($sp)
/* 0BF8 */ cvt.s.w $f16, $f8
/* 0BFC */ add.s  $f6, $f18, $f4
/* 0C00 */ mtc1   $t9, $f18
/* 0C04 */ mul.s  $f10, $f16, $f6
/* 0C08 */ cvt.s.w $f4, $f18
/* 0C0C */ add.s  $f8, $f4, $f10
/* 0C10 */ trunc.w.s $f16, $f8
/* 0C14 */ mfc1   $a0, $f16
/* 0C18 */ nop
/* 0C1C */ sll    $t1, $a0, 16
/* 0C20 */ sra    $a0, $t1, 16
/* 0C24 */ sh     $a0, 0x0($s1)
/* 0C28 */ lh     $t3, 0x2($s0)
/* 0C2C */ sh     $t3, 0x2($s1)
/* 0C30 */ lh     $t4, 0x4($s0)
/* 0C34 */ sh     $t4, 0x4($s1)
/* 0C38 */ lw     $t9, GOT_sinTable($gp)
/* 0C3C */ sh     $a0, 0x2A($sp)
/* 0C40 */ jalr   $t9
/* 0C44 */ nop
/* 0C48 */ lui    $at, 0x4110
/* 0C4C */ mtc1   $at, $f6
/* 0C50 */ lwc1   $f4, 0x38($sp)
/* 0C54 */ lwc1   $f8, 0xC($s0)
/* 0C58 */ mul.s  $f18, $f0, $f6
/* 0C5C */ lw     $gp, 0x20($sp)
/* 0C60 */ lh     $a0, 0x2A($sp)
/* 0C64 */ lui    $at, 0x4100
/* 0C68 */ mul.s  $f10, $f18, $f4
/* 0C6C */ mtc1   $at, $f18
/* 0C70 */ lui    $at, 0x40A0
/* 0C74 */ add.s  $f16, $f10, $f8
/* 0C78 */ swc1   $f16, 0xC($s1)
/* 0C7C */ lwc1   $f6, 0x30($sp)
/* 0C80 */ lwc1   $f10, 0x10($s0)
/* 0C84 */ mtc1   $at, $f16
/* 0C88 */ mul.s  $f4, $f6, $f18
/* 0C8C */ add.s  $f8, $f10, $f4
/* 0C90 */ add.s  $f6, $f8, $f16
/* 0C94 */ swc1   $f6, 0x10($s1)
/* 0C98 */ lw     $t9, GOT_func_800162F4($gp)
/* 0C9C */ jalr   $t9
/* 0CA0 */ nop
/* 0CA4 */ lui    $at, 0x4110
/* 0CA8 */ mtc1   $at, $f18
/* 0CAC */ lwc1   $f4, 0x38($sp)
/* 0CB0 */ lwc1   $f16, 0x14($s0)
/* 0CB4 */ mul.s  $f10, $f0, $f18
/* 0CB8 */ lw     $gp, 0x20($sp)
/* 0CBC */ mul.s  $f8, $f10, $f4
/* 0CC0 */ add.s  $f6, $f8, $f16
/* 0CC4 */ swc1   $f6, 0x14($s1)
/* 0CC8 */ lwc1   $f18, 0x8($s0)
/* 0CCC */ swc1   $f18, 0x8($s1)
/* 0CD0 */ lw     $ra, 0x24($sp)
/* 0CD4 */ lw     $s0, 0x18($sp)
/* 0CD8 */ lw     $s1, 0x1C($sp)
/* 0CDC */ jr     $ra
/* 0CE0 */ addiu  $sp, $sp, 0x48

# pose 2: from the straight row to a circle of radius 12
glabel BassaltWeavel_poseCurlUp
/* 0CE4 */ lui    $gp, 0x0
/* 0CE8 */ ori    $gp, $gp, 0x0
/* 0CEC */ nop
/* 0CF0 */ addiu  $sp, $sp, -0x58
/* 0CF4 */ sw     $s1, 0x1C($sp)
/* 0CF8 */ sw     $s0, 0x18($sp)
/* 0CFC */ or     $s0, $a0, $zero
/* 0D00 */ or     $s1, $a1, $zero
/* 0D04 */ sw     $ra, 0x24($sp)
/* 0D08 */ sw     $gp, 0x20($sp)
/* 0D0C */ lui    $t0, 0x1
/* 0D10 */ mtc1   $a2, $f4
/* 0D14 */ lui    $at, 0x4060
/* 0D18 */ mtc1   $at, $f6
/* 0D1C */ cvt.s.w $f12, $f4
/* 0D20 */ lw     $v1, 0xB8($s0)
/* 0D24 */ lui    $at, 0x4780
/* 0D28 */ mtc1   $at, $f16
/* 0D2C */ lw     $a3, 0x3F4($v1)
/* 0D30 */ sub.s  $f8, $f12, $f6
/* 0D34 */ swc1   $f8, 0x48($sp)
/* 0D38 */ lwc1   $f10, 0x0($a3)
/* 0D3C */ mul.s  $f18, $f10, $f16
/* 0D40 */ trunc.w.s $f4, $f18
/* 0D44 */ mfc1   $v0, $f4
/* 0D48 */ nop
/* 0D4C */ slt    $at, $v0, $t0
/* 0D50 */ bnez   $at, .LD60
/* 0D54 */ nop
/* 0D58 */ b      .LD6C
/* 0D5C */ or     $v0, $t0, $zero
.LD60:
/* 0D60 */ bgez   $v0, .LD6C
/* 0D64 */ nop
/* 0D68 */ or     $v0, $zero, $zero
.LD6C:
/* 0D6C */ lw     $t9, GOT_sinTable($gp)
/* 0D70 */ sra    $a0, $v0, 2
/* 0D74 */ addiu  $a0, $a0, -0x4000
/* 0D78 */ jalr   $t9
/* 0D7C */ swc1   $f12, 0x30($sp)
/* 0D80 */ lui    $at, 0x3F80
/* 0D84 */ mtc1   $at, $f6
/* 0D88 */ lui    $at, 0x40E0
/* 0D8C */ lwc1   $f12, 0x30($sp)
/* 0D90 */ mtc1   $at, $f8
/* 0D94 */ lui    $at, 0x4780
/* 0D98 */ mtc1   $at, $f16
/* 0D9C */ div.s  $f10, $f12, $f8
/* 0DA0 */ lui    $at, 0x4700
/* 0DA4 */ mtc1   $at, $f4
/* 0DA8 */ lw     $gp, 0x20($sp)
/* 0DAC */ add.s  $f2, $f0, $f6
/* 0DB0 */ swc1   $f2, 0x40($sp)
/* 0DB4 */ mul.s  $f18, $f10, $f16
/* 0DB8 */ add.s  $f6, $f18, $f4
/* 0DBC */ trunc.w.s $f8, $f6
/* 0DC0 */ mfc1   $a0, $f8
/* 0DC4 */ nop
/* 0DC8 */ sll    $t8, $a0, 16
/* 0DCC */ sra    $t9, $t8, 16
/* 0DD0 */ or     $a0, $t9, $zero
/* 0DD4 */ sw     $t9, 0x2C($sp)
/* 0DD8 */ lw     $t9, GOT_sinTable($gp)
/* 0DDC */ jalr   $t9
/* 0DE0 */ nop
/* 0DE4 */ lwc1   $f2, 0x40($sp)
/* 0DE8 */ lui    $at, 0x4110
/* 0DEC */ mtc1   $at, $f12
/* 0DF0 */ mul.s  $f10, $f0, $f2
/* 0DF4 */ lui    $at, 0x4140
/* 0DF8 */ mtc1   $at, $f16
/* 0DFC */ lui    $at, 0x3F80
/* 0E00 */ mtc1   $at, $f4
/* 0E04 */ lui    $at, 0x40E0
/* 0E08 */ lw     $gp, 0x20($sp)
/* 0E0C */ sub.s  $f6, $f4, $f2
/* 0E10 */ mul.s  $f18, $f10, $f16
/* 0E14 */ lwc1   $f10, 0x48($sp)
/* 0E18 */ lw     $t9, GOT_func_800162F4($gp)
/* 0E1C */ mul.s  $f8, $f6, $f12
/* 0E20 */ lw     $a0, 0x2C($sp)
/* 0E24 */ mul.s  $f16, $f8, $f10
/* 0E28 */ mtc1   $at, $f8
/* 0E2C */ lui    $at, 0x3F00
/* 0E30 */ mul.s  $f6, $f2, $f12
/* 0E34 */ add.s  $f4, $f18, $f16
/* 0E38 */ mtc1   $at, $f18
/* 0E3C */ mul.s  $f10, $f6, $f8
/* 0E40 */ nop
/* 0E44 */ mul.s  $f16, $f10, $f18
/* 0E48 */ add.s  $f6, $f4, $f16
/* 0E4C */ jalr   $t9
/* 0E50 */ swc1   $f6, 0x38($sp)
/* 0E54 */ lui    $at, 0x4140
/* 0E58 */ mtc1   $at, $f12
/* 0E5C */ lwc1   $f2, 0x40($sp)
/* 0E60 */ lui    $at, 0x3F00
/* 0E64 */ mtc1   $at, $f10
/* 0E68 */ mul.s  $f8, $f2, $f12
/* 0E6C */ lui    $at, 0x4080
/* 0E70 */ lw     $gp, 0x20($sp)
/* 0E74 */ mul.s  $f18, $f8, $f10
/* 0E78 */ mtc1   $at, $f8
/* 0E7C */ mul.s  $f4, $f0, $f2
/* 0E80 */ nop
/* 0E84 */ mul.s  $f16, $f4, $f12
/* 0E88 */ add.s  $f6, $f16, $f18
/* 0E8C */ mul.s  $f10, $f2, $f8
/* 0E90 */ add.s  $f4, $f6, $f10
/* 0E94 */ swc1   $f4, 0x34($sp)
/* 0E98 */ lh     $t1, 0x0($s0)
/* 0E9C */ sh     $t1, 0x0($s1)
/* 0EA0 */ lw     $t3, 0x2C($sp)
/* 0EA4 */ lh     $t2, 0x2($s0)
/* 0EA8 */ mtc1   $t3, $f8
/* 0EAC */ mtc1   $t2, $f16
/* 0EB0 */ cvt.s.w $f6, $f8
/* 0EB4 */ cvt.s.w $f18, $f16
/* 0EB8 */ mul.s  $f10, $f2, $f6
/* 0EBC */ add.s  $f4, $f18, $f10
/* 0EC0 */ trunc.w.s $f16, $f4
/* 0EC4 */ mfc1   $t5, $f16
/* 0EC8 */ nop
/* 0ECC */ sh     $t5, 0x2($s1)
/* 0ED0 */ lh     $t6, 0x4($s0)
/* 0ED4 */ sh     $t6, 0x4($s1)
/* 0ED8 */ lw     $t9, GOT_sinTable($gp)
/* 0EDC */ lh     $a0, 0x0($s0)
/* 0EE0 */ jalr   $t9
/* 0EE4 */ nop
/* 0EE8 */ lwc1   $f8, 0x38($sp)
/* 0EEC */ lwc1   $f18, 0xC($s0)
/* 0EF0 */ lw     $gp, 0x20($sp)
/* 0EF4 */ mul.s  $f6, $f0, $f8
/* 0EF8 */ lui    $at, 0x40A0
/* 0EFC */ add.s  $f10, $f6, $f18
/* 0F00 */ mtc1   $at, $f6
/* 0F04 */ swc1   $f10, 0xC($s1)
/* 0F08 */ lwc1   $f16, 0x34($sp)
/* 0F0C */ lwc1   $f4, 0x10($s0)
/* 0F10 */ add.s  $f8, $f4, $f16
/* 0F14 */ add.s  $f18, $f8, $f6
/* 0F18 */ swc1   $f18, 0x10($s1)
/* 0F1C */ lw     $t9, GOT_func_800162F4($gp)
/* 0F20 */ lh     $a0, 0x0($s0)
/* 0F24 */ jalr   $t9
/* 0F28 */ nop
/* 0F2C */ lwc1   $f10, 0x38($sp)
/* 0F30 */ lwc1   $f16, 0x14($s0)
/* 0F34 */ lw     $gp, 0x20($sp)
/* 0F38 */ mul.s  $f4, $f0, $f10
/* 0F3C */ add.s  $f8, $f4, $f16
/* 0F40 */ swc1   $f8, 0x14($s1)
/* 0F44 */ lwc1   $f6, 0x8($s0)
/* 0F48 */ swc1   $f6, 0x8($s1)
/* 0F4C */ lw     $ra, 0x24($sp)
/* 0F50 */ lw     $s0, 0x18($sp)
/* 0F54 */ lw     $s1, 0x1C($sp)
/* 0F58 */ jr     $ra
/* 0F5C */ addiu  $sp, $sp, 0x58

# pose 3: joints on a circle that rolls on by 2 pi times 12 per turn
glabel BassaltWeavel_poseWheel
/* 0F60 */ lui    $gp, 0x0
/* 0F64 */ ori    $gp, $gp, 0x0
/* 0F68 */ nop
/* 0F6C */ addiu  $sp, $sp, -0x40
/* 0F70 */ sw     $s1, 0x1C($sp)
/* 0F74 */ sw     $s0, 0x18($sp)
/* 0F78 */ or     $s0, $a0, $zero
/* 0F7C */ or     $s1, $a1, $zero
/* 0F80 */ sw     $ra, 0x24($sp)
/* 0F84 */ sw     $gp, 0x20($sp)
/* 0F88 */ mtc1   $a2, $f4
/* 0F8C */ lui    $at, 0x40E0
/* 0F90 */ mtc1   $at, $f8
/* 0F94 */ cvt.s.w $f6, $f4
/* 0F98 */ lw     $v0, 0xB8($s0)
/* 0F9C */ lui    $at, 0x4780
/* 0FA0 */ mtc1   $at, $f4
/* 0FA4 */ lw     $v1, 0x3F4($v0)
/* 0FA8 */ ori    $at, $zero, 0x8000
/* 0FAC */ div.s  $f10, $f6, $f8
/* 0FB0 */ lwc1   $f16, 0x0($v1)
/* 0FB4 */ lw     $t9, GOT_sinTable($gp)
/* 0FB8 */ sw     $v1, 0x38($sp)
/* 0FBC */ add.s  $f18, $f16, $f10
/* 0FC0 */ mul.s  $f6, $f18, $f4
/* 0FC4 */ trunc.w.s $f8, $f6
/* 0FC8 */ mfc1   $a0, $f8
/* 0FCC */ nop
/* 0FD0 */ addu   $a0, $a0, $at
/* 0FD4 */ sll    $t7, $a0, 16
/* 0FD8 */ sra    $a0, $t7, 16
/* 0FDC */ jalr   $t9
/* 0FE0 */ sh     $a0, 0x32($sp)
/* 0FE4 */ lw     $gp, 0x20($sp)
/* 0FE8 */ lw     $v1, 0x38($sp)
/* 0FEC */ lh     $a0, 0x32($sp)
/* 0FF0 */ lw     $at, GOT_ro($gp)
/* 0FF4 */ lwc1   $f16, 0x0($v1)
/* 0FF8 */ lw     $t9, GOT_func_800162F4($gp)
/* 0FFC */ lwc1   $f10, %lo(ro_4)($at)
/* 1000 */ lui    $at, 0x4140
/* 1004 */ mtc1   $at, $f4
/* 1008 */ mul.s  $f18, $f16, $f10
/* 100C */ nop
/* 1010 */ mul.s  $f6, $f0, $f4
/* 1014 */ add.s  $f8, $f6, $f18
/* 1018 */ jalr   $t9
/* 101C */ swc1   $f8, 0x2C($sp)
/* 1020 */ lui    $at, 0x4140
/* 1024 */ mtc1   $at, $f16
/* 1028 */ lui    $at, 0x40C0
/* 102C */ mtc1   $at, $f4
/* 1030 */ mul.s  $f10, $f0, $f16
/* 1034 */ lui    $at, 0x4080
/* 1038 */ mtc1   $at, $f18
/* 103C */ lw     $gp, 0x20($sp)
/* 1040 */ add.s  $f6, $f10, $f4
/* 1044 */ add.s  $f8, $f6, $f18
/* 1048 */ swc1   $f8, 0x28($sp)
/* 104C */ lh     $t9, 0x0($s0)
/* 1050 */ sh     $t9, 0x0($s1)
/* 1054 */ lh     $t1, 0x32($sp)
/* 1058 */ lh     $t0, 0x2($s0)
/* 105C */ addu   $t2, $t0, $t1
/* 1060 */ sh     $t2, 0x2($s1)
/* 1064 */ lh     $t3, 0x4($s0)
/* 1068 */ sh     $t3, 0x4($s1)
/* 106C */ lw     $t9, GOT_sinTable($gp)
/* 1070 */ lh     $a0, 0x0($s0)
/* 1074 */ jalr   $t9
/* 1078 */ nop
/* 107C */ lwc1   $f16, 0x2C($sp)
/* 1080 */ lwc1   $f4, 0xC($s0)
/* 1084 */ lw     $gp, 0x20($sp)
/* 1088 */ mul.s  $f10, $f0, $f16
/* 108C */ lui    $at, 0x40A0
/* 1090 */ add.s  $f6, $f10, $f4
/* 1094 */ mtc1   $at, $f10
/* 1098 */ swc1   $f6, 0xC($s1)
/* 109C */ lwc1   $f8, 0x28($sp)
/* 10A0 */ lwc1   $f18, 0x10($s0)
/* 10A4 */ add.s  $f16, $f18, $f8
/* 10A8 */ add.s  $f4, $f16, $f10
/* 10AC */ swc1   $f4, 0x10($s1)
/* 10B0 */ lw     $t9, GOT_func_800162F4($gp)
/* 10B4 */ lh     $a0, 0x0($s0)
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lwc1   $f6, 0x2C($sp)
/* 10C4 */ lwc1   $f8, 0x14($s0)
/* 10C8 */ lw     $gp, 0x20($sp)
/* 10CC */ mul.s  $f18, $f0, $f6
/* 10D0 */ add.s  $f16, $f18, $f8
/* 10D4 */ swc1   $f16, 0x14($s1)
/* 10D8 */ lwc1   $f10, 0x8($s0)
/* 10DC */ swc1   $f10, 0x8($s1)
/* 10E0 */ lw     $ra, 0x24($sp)
/* 10E4 */ lw     $s0, 0x18($sp)
/* 10E8 */ lw     $s1, 0x1C($sp)
/* 10EC */ jr     $ra
/* 10F0 */ addiu  $sp, $sp, 0x40

# pose 4: from the circle back to the straight row
glabel BassaltWeavel_poseUncurl
/* 10F4 */ lui    $gp, 0x0
/* 10F8 */ ori    $gp, $gp, 0x0
/* 10FC */ nop
/* 1100 */ addiu  $sp, $sp, -0x58
/* 1104 */ sw     $s1, 0x1C($sp)
/* 1108 */ sw     $s0, 0x18($sp)
/* 110C */ or     $s0, $a0, $zero
/* 1110 */ or     $s1, $a1, $zero
/* 1114 */ sw     $ra, 0x24($sp)
/* 1118 */ sw     $gp, 0x20($sp)
/* 111C */ lui    $t0, 0x1
/* 1120 */ mtc1   $a2, $f4
/* 1124 */ lui    $at, 0x4060
/* 1128 */ mtc1   $at, $f6
/* 112C */ cvt.s.w $f12, $f4
/* 1130 */ lw     $v1, 0xB8($s0)
/* 1134 */ lui    $at, 0x4780
/* 1138 */ mtc1   $at, $f16
/* 113C */ lw     $a3, 0x3F4($v1)
/* 1140 */ sub.s  $f8, $f12, $f6
/* 1144 */ swc1   $f8, 0x48($sp)
/* 1148 */ lwc1   $f10, 0x0($a3)
/* 114C */ mul.s  $f18, $f10, $f16
/* 1150 */ trunc.w.s $f4, $f18
/* 1154 */ mfc1   $v0, $f4
/* 1158 */ nop
/* 115C */ slt    $at, $v0, $t0
/* 1160 */ bnez   $at, .L1170
/* 1164 */ nop
/* 1168 */ b      .L117C
/* 116C */ or     $v0, $t0, $zero
.L1170:
/* 1170 */ bgez   $v0, .L117C
/* 1174 */ nop
/* 1178 */ or     $v0, $zero, $zero
.L117C:
/* 117C */ lw     $t9, GOT_sinTable($gp)
/* 1180 */ sra    $a0, $v0, 2
/* 1184 */ addiu  $at, $zero, -0x8000
/* 1188 */ addu   $a0, $a0, $at
/* 118C */ jalr   $t9
/* 1190 */ swc1   $f12, 0x30($sp)
/* 1194 */ lui    $at, 0x3F80
/* 1198 */ mtc1   $at, $f6
/* 119C */ lui    $at, 0x40E0
/* 11A0 */ lwc1   $f12, 0x30($sp)
/* 11A4 */ mtc1   $at, $f8
/* 11A8 */ lui    $at, 0x4780
/* 11AC */ mtc1   $at, $f16
/* 11B0 */ div.s  $f10, $f12, $f8
/* 11B4 */ lui    $at, 0x4700
/* 11B8 */ mtc1   $at, $f4
/* 11BC */ lw     $gp, 0x20($sp)
/* 11C0 */ add.s  $f2, $f0, $f6
/* 11C4 */ swc1   $f2, 0x40($sp)
/* 11C8 */ mul.s  $f18, $f10, $f16
/* 11CC */ add.s  $f6, $f18, $f4
/* 11D0 */ trunc.w.s $f8, $f6
/* 11D4 */ mfc1   $a0, $f8
/* 11D8 */ nop
/* 11DC */ sll    $t8, $a0, 16
/* 11E0 */ sra    $t9, $t8, 16
/* 11E4 */ or     $a0, $t9, $zero
/* 11E8 */ sw     $t9, 0x2C($sp)
/* 11EC */ lw     $t9, GOT_sinTable($gp)
/* 11F0 */ jalr   $t9
/* 11F4 */ nop
/* 11F8 */ lui    $at, 0x3F80
/* 11FC */ mtc1   $at, $f10
/* 1200 */ lwc1   $f2, 0x40($sp)
/* 1204 */ lui    $at, 0x4110
/* 1208 */ mtc1   $at, $f18
/* 120C */ sub.s  $f16, $f10, $f2
/* 1210 */ lui    $at, 0x4140
/* 1214 */ mtc1   $at, $f6
/* 1218 */ lwc1   $f10, 0x48($sp)
/* 121C */ mul.s  $f12, $f16, $f18
/* 1220 */ lui    $at, 0x40E0
/* 1224 */ lw     $gp, 0x20($sp)
/* 1228 */ mul.s  $f4, $f0, $f2
/* 122C */ lw     $a0, 0x2C($sp)
/* 1230 */ lw     $t9, GOT_func_800162F4($gp)
/* 1234 */ mul.s  $f8, $f4, $f6
/* 1238 */ mtc1   $at, $f4
/* 123C */ lui    $at, 0x3F00
/* 1240 */ mul.s  $f16, $f12, $f10
/* 1244 */ mtc1   $at, $f10
/* 1248 */ mul.s  $f6, $f12, $f4
/* 124C */ add.s  $f18, $f8, $f16
/* 1250 */ mul.s  $f8, $f6, $f10
/* 1254 */ add.s  $f16, $f18, $f8
/* 1258 */ jalr   $t9
/* 125C */ swc1   $f16, 0x38($sp)
/* 1260 */ lui    $at, 0x4140
/* 1264 */ mtc1   $at, $f12
/* 1268 */ lwc1   $f2, 0x40($sp)
/* 126C */ lui    $at, 0x3F00
/* 1270 */ mtc1   $at, $f6
/* 1274 */ mul.s  $f4, $f2, $f12
/* 1278 */ lui    $at, 0x4080
/* 127C */ lw     $gp, 0x20($sp)
/* 1280 */ mul.s  $f10, $f4, $f6
/* 1284 */ mtc1   $at, $f4
/* 1288 */ mul.s  $f18, $f0, $f2
/* 128C */ nop
/* 1290 */ mul.s  $f8, $f18, $f12
/* 1294 */ add.s  $f16, $f8, $f10
/* 1298 */ mul.s  $f6, $f2, $f4
/* 129C */ add.s  $f18, $f16, $f6
/* 12A0 */ swc1   $f18, 0x34($sp)
/* 12A4 */ lh     $t1, 0x0($s0)
/* 12A8 */ sh     $t1, 0x0($s1)
/* 12AC */ lw     $t3, 0x2C($sp)
/* 12B0 */ lh     $t2, 0x2($s0)
/* 12B4 */ mtc1   $t3, $f4
/* 12B8 */ mtc1   $t2, $f8
/* 12BC */ cvt.s.w $f16, $f4
/* 12C0 */ cvt.s.w $f10, $f8
/* 12C4 */ mul.s  $f6, $f2, $f16
/* 12C8 */ add.s  $f18, $f10, $f6
/* 12CC */ trunc.w.s $f8, $f18
/* 12D0 */ mfc1   $t5, $f8
/* 12D4 */ nop
/* 12D8 */ sh     $t5, 0x2($s1)
/* 12DC */ lh     $t6, 0x4($s0)
/* 12E0 */ sh     $t6, 0x4($s1)
/* 12E4 */ lw     $t9, GOT_sinTable($gp)
/* 12E8 */ lh     $a0, 0x0($s0)
/* 12EC */ jalr   $t9
/* 12F0 */ nop
/* 12F4 */ lwc1   $f4, 0x38($sp)
/* 12F8 */ lwc1   $f10, 0xC($s0)
/* 12FC */ lw     $gp, 0x20($sp)
/* 1300 */ mul.s  $f16, $f0, $f4
/* 1304 */ lui    $at, 0x40A0
/* 1308 */ add.s  $f6, $f16, $f10
/* 130C */ mtc1   $at, $f16
/* 1310 */ swc1   $f6, 0xC($s1)
/* 1314 */ lwc1   $f8, 0x34($sp)
/* 1318 */ lwc1   $f18, 0x10($s0)
/* 131C */ add.s  $f4, $f18, $f8
/* 1320 */ add.s  $f10, $f4, $f16
/* 1324 */ swc1   $f10, 0x10($s1)
/* 1328 */ lw     $t9, GOT_func_800162F4($gp)
/* 132C */ lh     $a0, 0x0($s0)
/* 1330 */ jalr   $t9
/* 1334 */ nop
/* 1338 */ lwc1   $f6, 0x38($sp)
/* 133C */ lwc1   $f8, 0x14($s0)
/* 1340 */ lw     $gp, 0x20($sp)
/* 1344 */ mul.s  $f18, $f0, $f6
/* 1348 */ add.s  $f4, $f18, $f8
/* 134C */ swc1   $f4, 0x14($s1)
/* 1350 */ lwc1   $f16, 0x8($s0)
/* 1354 */ swc1   $f16, 0x8($s1)
/* 1358 */ lw     $ra, 0x24($sp)
/* 135C */ lw     $s0, 0x18($sp)
/* 1360 */ lw     $s1, 0x1C($sp)
/* 1364 */ jr     $ra
/* 1368 */ addiu  $sp, $sp, 0x58

# pose 5: lifts the front part and turns it sideways
glabel BassaltWeavel_poseRaise
/* 136C */ lui    $gp, 0x0
/* 1370 */ ori    $gp, $gp, 0x0
/* 1374 */ nop
/* 1378 */ addiu  $sp, $sp, -0x50
/* 137C */ lui    $at, 0x4780
/* 1380 */ sw     $s1, 0x1C($sp)
/* 1384 */ sw     $s0, 0x18($sp)
/* 1388 */ mtc1   $at, $f12
/* 138C */ or     $s0, $a0, $zero
/* 1390 */ or     $s1, $a1, $zero
/* 1394 */ sw     $ra, 0x24($sp)
/* 1398 */ sw     $gp, 0x20($sp)
/* 139C */ mtc1   $a2, $f4
/* 13A0 */ lui    $at, 0x40E0
/* 13A4 */ mtc1   $at, $f6
/* 13A8 */ cvt.s.w $f16, $f4
/* 13AC */ lw     $at, GOT_ro($gp)
/* 13B0 */ lw     $v0, 0xB8($s0)
/* 13B4 */ lwc1   $f10, %lo(ro_8)($at)
/* 13B8 */ lw     $v1, 0x3F4($v0)
/* 13BC */ div.s  $f14, $f16, $f6
/* 13C0 */ lui    $at, 0x4000
/* 13C4 */ lwc1   $f8, 0x0($v1)
/* 13C8 */ mtc1   $at, $f6
/* 13CC */ mul.s  $f18, $f14, $f10
/* 13D0 */ sub.s  $f4, $f8, $f18
/* 13D4 */ mul.s  $f2, $f4, $f12
/* 13D8 */ c.le.s $f12, $f2
/* 13DC */ nop
/* 13E0 */ bc1fl  .L13F4
/* 13E4 */ mtc1   $zero, $f0
/* 13E8 */ b      .L140C
/* 13EC */ mov.s  $f2, $f12
/* 13F0 */ mtc1   $zero, $f0
.L13F4:
/* 13F4 */ nop
/* 13F8 */ c.lt.s $f2, $f0
/* 13FC */ nop
/* 1400 */ bc1fl  .L1410
/* 1404 */ div.s  $f10, $f2, $f6
/* 1408 */ mov.s  $f2, $f0
.L140C:
/* 140C */ div.s  $f10, $f2, $f6
.L1410:
/* 1410 */ lw     $t9, GOT_func_800162F4($gp)
/* 1414 */ sw     $v1, 0x48($sp)
/* 1418 */ swc1   $f14, 0x44($sp)
/* 141C */ swc1   $f16, 0x2C($sp)
/* 1420 */ trunc.w.s $f8, $f10
/* 1424 */ mfc1   $a0, $f8
/* 1428 */ jalr   $t9
/* 142C */ nop
/* 1430 */ lui    $at, 0xBF00
/* 1434 */ mtc1   $at, $f18
/* 1438 */ lw     $v1, 0x48($sp)
/* 143C */ lui    $at, 0x3F00
/* 1440 */ mul.s  $f4, $f0, $f18
/* 1444 */ mtc1   $at, $f6
/* 1448 */ lh     $t8, 0x14($v1)
/* 144C */ lwc1   $f14, 0x44($sp)
/* 1450 */ lh     $t7, 0x10($v1)
/* 1454 */ lui    $at, 0x4700
/* 1458 */ lw     $gp, 0x20($sp)
/* 145C */ add.s  $f10, $f4, $f6
/* 1460 */ mtc1   $t8, $f4
/* 1464 */ mtc1   $t7, $f8
/* 1468 */ mul.s  $f2, $f10, $f14
/* 146C */ cvt.s.w $f6, $f4
/* 1470 */ cvt.s.w $f18, $f8
/* 1474 */ mul.s  $f10, $f6, $f2
/* 1478 */ mtc1   $at, $f6
/* 147C */ add.s  $f8, $f18, $f10
/* 1480 */ mul.s  $f18, $f2, $f6
/* 1484 */ trunc.w.s $f4, $f8
/* 1488 */ trunc.w.s $f10, $f18
/* 148C */ mfc1   $t1, $f4
/* 1490 */ nop
/* 1494 */ sh     $t1, 0x0($s1)
/* 1498 */ lh     $t2, 0x2($s0)
/* 149C */ mfc1   $a0, $f10
/* 14A0 */ sh     $t2, 0x2($s1)
/* 14A4 */ lh     $t3, 0x4($s0)
/* 14A8 */ sh     $t3, 0x4($s1)
/* 14AC */ lw     $t9, GOT_func_800162F4($gp)
/* 14B0 */ sh     $t1, 0x32($sp)
/* 14B4 */ jalr   $t9
/* 14B8 */ nop
/* 14BC */ lui    $at, 0x3F80
/* 14C0 */ mtc1   $at, $f8
/* 14C4 */ lw     $v1, 0x48($sp)
/* 14C8 */ lw     $gp, 0x20($sp)
/* 14CC */ sub.s  $f4, $f8, $f0
/* 14D0 */ lwc1   $f6, 0x8($v1)
/* 14D4 */ lw     $t9, GOT_sinTable($gp)
/* 14D8 */ lh     $a0, 0x32($sp)
/* 14DC */ mul.s  $f18, $f4, $f6
/* 14E0 */ jalr   $t9
/* 14E4 */ swc1   $f18, 0x34($sp)
/* 14E8 */ lui    $at, 0x4060
/* 14EC */ mtc1   $at, $f8
/* 14F0 */ lwc1   $f10, 0x2C($sp)
/* 14F4 */ lui    $at, 0x4110
/* 14F8 */ mtc1   $at, $f6
/* 14FC */ sub.s  $f4, $f10, $f8
/* 1500 */ lwc1   $f10, 0xC($s0)
/* 1504 */ lw     $gp, 0x20($sp)
/* 1508 */ lui    $at, 0x40A0
/* 150C */ mul.s  $f2, $f6, $f4
/* 1510 */ nop
/* 1514 */ mul.s  $f18, $f0, $f2
/* 1518 */ add.s  $f8, $f18, $f10
/* 151C */ mtc1   $at, $f10
/* 1520 */ swc1   $f8, 0xC($s1)
/* 1524 */ lwc1   $f4, 0x34($sp)
/* 1528 */ lwc1   $f6, 0x10($s0)
/* 152C */ add.s  $f18, $f6, $f4
/* 1530 */ add.s  $f8, $f18, $f10
/* 1534 */ swc1   $f8, 0x10($s1)
/* 1538 */ lw     $t9, GOT_func_800162F4($gp)
/* 153C */ swc1   $f2, 0x28($sp)
/* 1540 */ lh     $a0, 0x32($sp)
/* 1544 */ jalr   $t9
/* 1548 */ nop
/* 154C */ lwc1   $f2, 0x28($sp)
/* 1550 */ lwc1   $f4, 0x14($s0)
/* 1554 */ lw     $gp, 0x20($sp)
/* 1558 */ mul.s  $f6, $f0, $f2
/* 155C */ add.s  $f18, $f6, $f4
/* 1560 */ swc1   $f18, 0x14($s1)
/* 1564 */ lwc1   $f10, 0x8($s0)
/* 1568 */ swc1   $f10, 0x8($s1)
/* 156C */ lw     $ra, 0x24($sp)
/* 1570 */ lw     $s0, 0x18($sp)
/* 1574 */ lw     $s1, 0x1C($sp)
/* 1578 */ jr     $ra
/* 157C */ addiu  $sp, $sp, 0x50

# pose 6: moves the lifted front from one side and height to another
glabel BassaltWeavel_poseLook
/* 1580 */ lui    $gp, 0x0
/* 1584 */ ori    $gp, $gp, 0x0
/* 1588 */ nop
/* 158C */ addiu  $sp, $sp, -0x60
/* 1590 */ lui    $at, 0x4780
/* 1594 */ sw     $s3, 0x24($sp)
/* 1598 */ sw     $s2, 0x20($sp)
/* 159C */ mtc1   $at, $f14
/* 15A0 */ or     $s2, $a0, $zero
/* 15A4 */ or     $s3, $a1, $zero
/* 15A8 */ sw     $ra, 0x2C($sp)
/* 15AC */ sw     $gp, 0x28($sp)
/* 15B0 */ sw     $s1, 0x1C($sp)
/* 15B4 */ sw     $s0, 0x18($sp)
/* 15B8 */ mtc1   $a2, $f4
/* 15BC */ lui    $at, 0x40E0
/* 15C0 */ mtc1   $at, $f6
/* 15C4 */ cvt.s.w $f16, $f4
/* 15C8 */ lw     $at, GOT_ro($gp)
/* 15CC */ lw     $v0, 0xB8($s2)
/* 15D0 */ lwc1   $f10, %lo(ro_C)($at)
/* 15D4 */ lw     $s0, 0x3F4($v0)
/* 15D8 */ div.s  $f12, $f16, $f6
/* 15DC */ lwc1   $f8, 0x0($s0)
/* 15E0 */ mul.s  $f18, $f12, $f10
/* 15E4 */ mov.s  $f2, $f12
/* 15E8 */ sub.s  $f4, $f8, $f18
/* 15EC */ mul.s  $f0, $f4, $f14
/* 15F0 */ c.le.s $f14, $f0
/* 15F4 */ nop
/* 15F8 */ bc1fl  .L160C
/* 15FC */ mtc1   $zero, $f14
/* 1600 */ b      .L1624
/* 1604 */ mov.s  $f0, $f14
/* 1608 */ mtc1   $zero, $f14
.L160C:
/* 160C */ nop
/* 1610 */ c.lt.s $f0, $f14
/* 1614 */ nop
/* 1618 */ bc1fl  .L1628
/* 161C */ lh     $v0, 0x14($s0)
/* 1620 */ mov.s  $f0, $f14
.L1624:
/* 1624 */ lh     $v0, 0x14($s0)
.L1628:
/* 1628 */ lh     $t9, 0x16($s0)
/* 162C */ lui    $at, 0x4000
/* 1630 */ mtc1   $v0, $f6
/* 1634 */ addu   $t0, $v0, $t9
/* 1638 */ mtc1   $t0, $f4
/* 163C */ cvt.s.w $f10, $f6
/* 1640 */ lw     $t9, GOT_func_800162F4($gp)
/* 1644 */ swc1   $f16, 0x38($sp)
/* 1648 */ swc1   $f12, 0x34($sp)
/* 164C */ swc1   $f2, 0x54($sp)
/* 1650 */ cvt.s.w $f6, $f4
/* 1654 */ mul.s  $f8, $f10, $f2
/* 1658 */ trunc.w.s $f18, $f8
/* 165C */ mul.s  $f10, $f6, $f2
/* 1660 */ mfc1   $t8, $f18
/* 1664 */ mtc1   $at, $f18
/* 1668 */ nop
/* 166C */ div.s  $f4, $f0, $f18
/* 1670 */ trunc.w.s $f8, $f10
/* 1674 */ mfc1   $t3, $f8
/* 1678 */ nop
/* 167C */ subu   $t4, $t3, $t8
/* 1680 */ sh     $t4, 0x42($sp)
/* 1684 */ trunc.w.s $f6, $f4
/* 1688 */ mfc1   $a0, $f6
/* 168C */ jalr   $t9
/* 1690 */ sw     $a0, 0x30($sp)
/* 1694 */ lui    $at, 0xBF00
/* 1698 */ mtc1   $at, $f10
/* 169C */ lh     $t6, 0x42($sp)
/* 16A0 */ lui    $at, 0x3F00
/* 16A4 */ mul.s  $f8, $f0, $f10
/* 16A8 */ mtc1   $t6, $f6
/* 16AC */ mtc1   $at, $f18
/* 16B0 */ lh     $t8, 0x14($s0)
/* 16B4 */ lh     $t7, 0x10($s0)
/* 16B8 */ lwc1   $f2, 0x54($sp)
/* 16BC */ cvt.s.w $f10, $f6
/* 16C0 */ lw     $gp, 0x28($sp)
/* 16C4 */ add.s  $f4, $f8, $f18
/* 16C8 */ mtc1   $t7, $f18
/* 16CC */ mul.s  $f8, $f4, $f10
/* 16D0 */ mtc1   $t8, $f4
/* 16D4 */ nop
/* 16D8 */ cvt.s.w $f10, $f4
/* 16DC */ cvt.s.w $f6, $f18
/* 16E0 */ mul.s  $f18, $f10, $f2
/* 16E4 */ add.s  $f4, $f6, $f18
/* 16E8 */ add.s  $f10, $f8, $f4
/* 16EC */ trunc.w.s $f6, $f10
/* 16F0 */ mfc1   $s1, $f6
/* 16F4 */ nop
/* 16F8 */ sll    $t0, $s1, 16
/* 16FC */ sra    $s1, $t0, 16
/* 1700 */ sh     $s1, 0x0($s3)
/* 1704 */ lh     $t2, 0x2($s2)
/* 1708 */ sh     $t2, 0x2($s3)
/* 170C */ lh     $t3, 0x4($s2)
/* 1710 */ sh     $t3, 0x4($s3)
/* 1714 */ lw     $t9, GOT_func_800162F4($gp)
/* 1718 */ lw     $a0, 0x30($sp)
/* 171C */ jalr   $t9
/* 1720 */ nop
/* 1724 */ lw     $gp, 0x28($sp)
/* 1728 */ swc1   $f0, 0x3C($sp)
/* 172C */ lw     $a0, 0x30($sp)
/* 1730 */ lw     $t9, GOT_func_800162F4($gp)
/* 1734 */ jalr   $t9
/* 1738 */ nop
/* 173C */ lui    $at, 0x3F00
/* 1740 */ mtc1   $at, $f2
/* 1744 */ lui    $at, 0xBF00
/* 1748 */ mtc1   $at, $f18
/* 174C */ lwc1   $f10, 0xC($s0)
/* 1750 */ lui    $at, 0x4700
/* 1754 */ mul.s  $f8, $f0, $f18
/* 1758 */ lwc1   $f18, 0x3C($sp)
/* 175C */ lwc1   $f12, 0x34($sp)
/* 1760 */ lw     $gp, 0x28($sp)
/* 1764 */ lw     $t9, GOT_func_800162F4($gp)
/* 1768 */ add.s  $f4, $f8, $f2
/* 176C */ mul.s  $f6, $f4, $f10
/* 1770 */ lwc1   $f10, 0x8($s0)
/* 1774 */ mul.s  $f8, $f18, $f2
/* 1778 */ add.s  $f4, $f8, $f2
/* 177C */ mul.s  $f18, $f4, $f10
/* 1780 */ mtc1   $at, $f4
/* 1784 */ nop
/* 1788 */ mul.s  $f10, $f12, $f4
/* 178C */ add.s  $f8, $f6, $f18
/* 1790 */ trunc.w.s $f6, $f10
/* 1794 */ swc1   $f8, 0x48($sp)
/* 1798 */ mfc1   $a0, $f6
/* 179C */ jalr   $t9
/* 17A0 */ nop
/* 17A4 */ lui    $at, 0x3F80
/* 17A8 */ mtc1   $at, $f18
/* 17AC */ lwc1   $f4, 0x48($sp)
/* 17B0 */ lw     $gp, 0x28($sp)
/* 17B4 */ sub.s  $f8, $f18, $f0
/* 17B8 */ or     $a0, $s1, $zero
/* 17BC */ lw     $t9, GOT_sinTable($gp)
/* 17C0 */ mul.s  $f10, $f8, $f4
/* 17C4 */ jalr   $t9
/* 17C8 */ swc1   $f10, 0x48($sp)
/* 17CC */ lui    $at, 0x4060
/* 17D0 */ mtc1   $at, $f18
/* 17D4 */ lwc1   $f6, 0x38($sp)
/* 17D8 */ lui    $at, 0x4110
/* 17DC */ mtc1   $at, $f4
/* 17E0 */ sub.s  $f8, $f6, $f18
/* 17E4 */ lwc1   $f6, 0xC($s2)
/* 17E8 */ lw     $gp, 0x28($sp)
/* 17EC */ lui    $at, 0x40A0
/* 17F0 */ mul.s  $f2, $f4, $f8
/* 17F4 */ or     $a0, $s1, $zero
/* 17F8 */ mul.s  $f10, $f0, $f2
/* 17FC */ add.s  $f18, $f10, $f6
/* 1800 */ mtc1   $at, $f6
/* 1804 */ swc1   $f18, 0xC($s3)
/* 1808 */ lwc1   $f8, 0x48($sp)
/* 180C */ lwc1   $f4, 0x10($s2)
/* 1810 */ add.s  $f10, $f4, $f8
/* 1814 */ add.s  $f18, $f10, $f6
/* 1818 */ swc1   $f18, 0x10($s3)
/* 181C */ lw     $t9, GOT_func_800162F4($gp)
/* 1820 */ swc1   $f2, 0x34($sp)
/* 1824 */ jalr   $t9
/* 1828 */ nop
/* 182C */ lwc1   $f2, 0x34($sp)
/* 1830 */ lwc1   $f8, 0x14($s2)
/* 1834 */ lw     $gp, 0x28($sp)
/* 1838 */ mul.s  $f4, $f0, $f2
/* 183C */ add.s  $f10, $f4, $f8
/* 1840 */ swc1   $f10, 0x14($s3)
/* 1844 */ lwc1   $f6, 0x8($s2)
/* 1848 */ swc1   $f6, 0x8($s3)
/* 184C */ lw     $ra, 0x2C($sp)
/* 1850 */ lw     $s0, 0x18($sp)
/* 1854 */ lw     $s1, 0x1C($sp)
/* 1858 */ lw     $s2, 0x20($sp)
/* 185C */ lw     $s3, 0x24($sp)
/* 1860 */ jr     $ra
/* 1864 */ addiu  $sp, $sp, 0x60

# pose 7: puts the lifted front down in the new direction
glabel BassaltWeavel_poseLower
/* 1868 */ lui    $gp, 0x0
/* 186C */ ori    $gp, $gp, 0x0
/* 1870 */ nop
/* 1874 */ addiu  $sp, $sp, -0x50
/* 1878 */ lui    $at, 0x4780
/* 187C */ sw     $s1, 0x1C($sp)
/* 1880 */ sw     $s0, 0x18($sp)
/* 1884 */ mtc1   $at, $f12
/* 1888 */ or     $s0, $a0, $zero
/* 188C */ or     $s1, $a1, $zero
/* 1890 */ sw     $ra, 0x24($sp)
/* 1894 */ sw     $gp, 0x20($sp)
/* 1898 */ mtc1   $a2, $f4
/* 189C */ lui    $at, 0x40E0
/* 18A0 */ mtc1   $at, $f6
/* 18A4 */ cvt.s.w $f16, $f4
/* 18A8 */ lw     $at, GOT_ro($gp)
/* 18AC */ lw     $v0, 0xB8($s0)
/* 18B0 */ lwc1   $f10, %lo(ro_10)($at)
/* 18B4 */ lw     $v1, 0x3F4($v0)
/* 18B8 */ div.s  $f14, $f16, $f6
/* 18BC */ lui    $at, 0x4000
/* 18C0 */ lwc1   $f8, 0x0($v1)
/* 18C4 */ mtc1   $at, $f6
/* 18C8 */ mul.s  $f18, $f14, $f10
/* 18CC */ sub.s  $f4, $f8, $f18
/* 18D0 */ mul.s  $f2, $f4, $f12
/* 18D4 */ c.le.s $f12, $f2
/* 18D8 */ nop
/* 18DC */ bc1fl  .L18F0
/* 18E0 */ mtc1   $zero, $f0
/* 18E4 */ b      .L1908
/* 18E8 */ mov.s  $f2, $f12
/* 18EC */ mtc1   $zero, $f0
.L18F0:
/* 18F0 */ nop
/* 18F4 */ c.lt.s $f2, $f0
/* 18F8 */ nop
/* 18FC */ bc1fl  .L190C
/* 1900 */ div.s  $f10, $f2, $f6
/* 1904 */ mov.s  $f2, $f0
.L1908:
/* 1908 */ div.s  $f10, $f2, $f6
.L190C:
/* 190C */ lw     $t9, GOT_func_800162F4($gp)
/* 1910 */ sw     $v1, 0x48($sp)
/* 1914 */ swc1   $f14, 0x44($sp)
/* 1918 */ swc1   $f16, 0x2C($sp)
/* 191C */ trunc.w.s $f8, $f10
/* 1920 */ mfc1   $a0, $f8
/* 1924 */ jalr   $t9
/* 1928 */ nop
/* 192C */ lui    $at, 0x3F00
/* 1930 */ mtc1   $at, $f12
/* 1934 */ lw     $v1, 0x48($sp)
/* 1938 */ lwc1   $f14, 0x44($sp)
/* 193C */ mul.s  $f18, $f0, $f12
/* 1940 */ lh     $t8, 0x14($v1)
/* 1944 */ lh     $t7, 0x10($v1)
/* 1948 */ lui    $at, 0x4700
/* 194C */ mtc1   $t8, $f8
/* 1950 */ mtc1   $t7, $f6
/* 1954 */ lw     $gp, 0x20($sp)
/* 1958 */ add.s  $f4, $f18, $f12
/* 195C */ cvt.s.w $f18, $f8
/* 1960 */ mul.s  $f2, $f4, $f14
/* 1964 */ cvt.s.w $f10, $f6
/* 1968 */ mul.s  $f4, $f18, $f2
/* 196C */ mtc1   $at, $f18
/* 1970 */ add.s  $f6, $f10, $f4
/* 1974 */ mul.s  $f10, $f2, $f18
/* 1978 */ trunc.w.s $f8, $f6
/* 197C */ trunc.w.s $f4, $f10
/* 1980 */ mfc1   $t1, $f8
/* 1984 */ nop
/* 1988 */ sh     $t1, 0x0($s1)
/* 198C */ lh     $t2, 0x2($s0)
/* 1990 */ mfc1   $a0, $f4
/* 1994 */ sh     $t2, 0x2($s1)
/* 1998 */ lh     $t3, 0x4($s0)
/* 199C */ sh     $t3, 0x4($s1)
/* 19A0 */ lw     $t9, GOT_func_800162F4($gp)
/* 19A4 */ sh     $t1, 0x32($sp)
/* 19A8 */ jalr   $t9
/* 19AC */ nop
/* 19B0 */ lui    $at, 0x3F80
/* 19B4 */ mtc1   $at, $f6
/* 19B8 */ lw     $v1, 0x48($sp)
/* 19BC */ lw     $gp, 0x20($sp)
/* 19C0 */ sub.s  $f8, $f6, $f0
/* 19C4 */ lwc1   $f18, 0xC($v1)
/* 19C8 */ lw     $t9, GOT_sinTable($gp)
/* 19CC */ lh     $a0, 0x32($sp)
/* 19D0 */ mul.s  $f10, $f8, $f18
/* 19D4 */ jalr   $t9
/* 19D8 */ swc1   $f10, 0x34($sp)
/* 19DC */ lui    $at, 0x4060
/* 19E0 */ mtc1   $at, $f6
/* 19E4 */ lwc1   $f4, 0x2C($sp)
/* 19E8 */ lui    $at, 0x4110
/* 19EC */ mtc1   $at, $f18
/* 19F0 */ sub.s  $f8, $f4, $f6
/* 19F4 */ lwc1   $f4, 0xC($s0)
/* 19F8 */ lw     $gp, 0x20($sp)
/* 19FC */ lui    $at, 0x40A0
/* 1A00 */ mul.s  $f2, $f18, $f8
/* 1A04 */ nop
/* 1A08 */ mul.s  $f10, $f0, $f2
/* 1A0C */ add.s  $f6, $f10, $f4
/* 1A10 */ mtc1   $at, $f4
/* 1A14 */ swc1   $f6, 0xC($s1)
/* 1A18 */ lwc1   $f8, 0x34($sp)
/* 1A1C */ lwc1   $f18, 0x10($s0)
/* 1A20 */ add.s  $f10, $f18, $f8
/* 1A24 */ add.s  $f6, $f10, $f4
/* 1A28 */ swc1   $f6, 0x10($s1)
/* 1A2C */ lw     $t9, GOT_func_800162F4($gp)
/* 1A30 */ swc1   $f2, 0x28($sp)
/* 1A34 */ lh     $a0, 0x32($sp)
/* 1A38 */ jalr   $t9
/* 1A3C */ nop
/* 1A40 */ lwc1   $f2, 0x28($sp)
/* 1A44 */ lwc1   $f8, 0x14($s0)
/* 1A48 */ lw     $gp, 0x20($sp)
/* 1A4C */ mul.s  $f18, $f0, $f2
/* 1A50 */ add.s  $f10, $f18, $f8
/* 1A54 */ swc1   $f10, 0x14($s1)
/* 1A58 */ lwc1   $f4, 0x8($s0)
/* 1A5C */ swc1   $f4, 0x8($s1)
/* 1A60 */ lw     $ra, 0x24($sp)
/* 1A64 */ lw     $s0, 0x18($sp)
/* 1A68 */ lw     $s1, 0x1C($sp)
/* 1A6C */ jr     $ra
/* 1A70 */ addiu  $sp, $sp, 0x50

# fills the table of 8 pose functions
glabel BassaltWeavel_initPoses
/* 1A74 */ lui    $gp, 0x0
/* 1A78 */ ori    $gp, $gp, 0x0
/* 1A7C */ nop
/* 1A80 */ lw     $v0, GOT_bss($gp)
/* 1A84 */ addiu  $v0, $v0, %lo(bss_F0)
/* 1A88 */ lw     $t6, GOT_text($gp)
/* 1A8C */ lw     $t7, GOT_text($gp)
/* 1A90 */ lw     $t8, GOT_text($gp)
/* 1A94 */ lw     $t9, GOT_text($gp)
/* 1A98 */ lw     $t0, GOT_text($gp)
/* 1A9C */ lw     $t1, GOT_text($gp)
/* 1AA0 */ lw     $t2, GOT_text($gp)
/* 1AA4 */ lw     $t3, GOT_text($gp)
/* 1AA8 */ addiu  $t6, $t6, %lo(BassaltWeavel_poseStraight)
/* 1AAC */ addiu  $t7, $t7, %lo(BassaltWeavel_poseTurn)
/* 1AB0 */ addiu  $t8, $t8, %lo(BassaltWeavel_poseCurlUp)
/* 1AB4 */ addiu  $t9, $t9, %lo(BassaltWeavel_poseWheel)
/* 1AB8 */ addiu  $t0, $t0, %lo(BassaltWeavel_poseUncurl)
/* 1ABC */ addiu  $t1, $t1, %lo(BassaltWeavel_poseRaise)
/* 1AC0 */ addiu  $t2, $t2, %lo(BassaltWeavel_poseLook)
/* 1AC4 */ addiu  $t3, $t3, %lo(BassaltWeavel_poseLower)
/* 1AC8 */ sw     $t6, 0x0($v0)
/* 1ACC */ sw     $t7, 0x4($v0)
/* 1AD0 */ sw     $t8, 0x8($v0)
/* 1AD4 */ sw     $t9, 0xC($v0)
/* 1AD8 */ sw     $t0, 0x10($v0)
/* 1ADC */ sw     $t1, 0x14($v0)
/* 1AE0 */ sw     $t2, 0x18($v0)
/* 1AE4 */ sw     $t3, 0x1C($v0)
/* 1AE8 */ jr     $ra
/* 1AEC */ nop

# tilts a joint along the line to the next one
glabel BassaltWeavel_pitchJoint
/* 1AF0 */ lui    $gp, 0x0
/* 1AF4 */ ori    $gp, $gp, 0x0
/* 1AF8 */ nop
/* 1AFC */ addiu  $sp, $sp, -0x28
/* 1B00 */ sw     $ra, 0x1C($sp)
/* 1B04 */ sw     $gp, 0x18($sp)
/* 1B08 */ lwc1   $f8, 0x10($a0)
/* 1B0C */ lwc1   $f10, 0x10($a1)
/* 1B10 */ lwc1   $f4, 0xC($a0)
/* 1B14 */ lwc1   $f6, 0xC($a1)
/* 1B18 */ sub.s  $f16, $f8, $f10
/* 1B1C */ lw     $t9, GOT_sqrtf($gp)
/* 1B20 */ sub.s  $f0, $f4, $f6
/* 1B24 */ swc1   $f16, 0x20($sp)
/* 1B28 */ lwc1   $f4, 0x14($a1)
/* 1B2C */ lwc1   $f18, 0x14($a0)
/* 1B30 */ mul.s  $f6, $f0, $f0
/* 1B34 */ sw     $a0, 0x28($sp)
/* 1B38 */ sub.s  $f2, $f18, $f4
/* 1B3C */ mul.s  $f8, $f2, $f2
/* 1B40 */ jalr   $t9
/* 1B44 */ add.s  $f12, $f6, $f8
/* 1B48 */ lw     $gp, 0x18($sp)
/* 1B4C */ lwc1   $f12, 0x20($sp)
/* 1B50 */ mov.s  $f14, $f0
/* 1B54 */ lw     $t9, GOT_arctan2f($gp)
/* 1B58 */ jalr   $t9
/* 1B5C */ nop
/* 1B60 */ lw     $a0, 0x28($sp)
/* 1B64 */ lw     $gp, 0x18($sp)
/* 1B68 */ sh     $v0, 0x2($a0)
/* 1B6C */ lw     $ra, 0x1C($sp)
/* 1B70 */ jr     $ra
/* 1B74 */ addiu  $sp, $sp, 0x28

# before drawing: calls the pose function for each joint, ground, tilt, then makes the matrices
glabel BassaltWeavel_buildPose
/* 1B78 */ lui    $gp, 0x0
/* 1B7C */ ori    $gp, $gp, 0x0
/* 1B80 */ nop
/* 1B84 */ addiu  $sp, $sp, -0x58
/* 1B88 */ sw     $s4, 0x30($sp)
/* 1B8C */ or     $s4, $a0, $zero
/* 1B90 */ sw     $ra, 0x3C($sp)
/* 1B94 */ sw     $gp, 0x38($sp)
/* 1B98 */ sw     $s5, 0x34($sp)
/* 1B9C */ sw     $s3, 0x2C($sp)
/* 1BA0 */ sw     $s2, 0x28($sp)
/* 1BA4 */ sw     $s1, 0x24($sp)
/* 1BA8 */ sw     $s0, 0x20($sp)
/* 1BAC */ lw     $t6, 0xB8($s4)
/* 1BB0 */ lw     $t1, GOT_bss($gp)
/* 1BB4 */ sw     $t6, 0x54($sp)
/* 1BB8 */ lw     $t8, 0x3F4($t6)
/* 1BBC */ addiu  $t1, $t1, %lo(bss_F0)
/* 1BC0 */ sw     $t8, 0x50($sp)
/* 1BC4 */ lb     $t4, 0xAD($s4)
/* 1BC8 */ lw     $t3, 0x7C($s4)
/* 1BCC */ lbu    $t9, 0x19($t8)
/* 1BD0 */ sll    $t5, $t4, 2
/* 1BD4 */ addu   $t6, $t3, $t5
/* 1BD8 */ lw     $s5, 0x0($t6)
/* 1BDC */ sll    $t0, $t9, 2
/* 1BE0 */ addu   $t2, $t0, $t1
/* 1BE4 */ beqz   $s5, .L1E5C
/* 1BE8 */ lw     $s3, 0x0($t2)
/* 1BEC */ lw     $t7, 0x30($s4)
/* 1BF0 */ bnel   $t7, $zero, .L1C24
/* 1BF4 */ lhu    $t8, 0x34($s5)
/* 1BF8 */ lw     $at, GOT_D_80092A70($gp)
/* 1BFC */ lwc1   $f4, 0xC($s4)
/* 1C00 */ lwc1   $f10, 0x14($s4)
/* 1C04 */ lwc1   $f6, 0x0($at)
/* 1C08 */ lw     $at, GOT_D_80092A74($gp)
/* 1C0C */ sub.s  $f8, $f4, $f6
/* 1C10 */ swc1   $f8, 0xC($s4)
/* 1C14 */ lwc1   $f16, 0x0($at)
/* 1C18 */ sub.s  $f18, $f10, $f16
/* 1C1C */ swc1   $f18, 0x14($s4)
/* 1C20 */ lhu    $t8, 0x34($s5)
.L1C24:
/* 1C24 */ andi   $t9, $t8, 0x8
/* 1C28 */ bnel   $t9, $zero, .L1E2C
/* 1C2C */ lw     $t8, 0x30($s4)
/* 1C30 */ lw     $t0, 0x0($s5)
/* 1C34 */ sw     $t0, 0x40($sp)
/* 1C38 */ lbu    $s1, 0x6F($t0)
/* 1C3C */ or     $t1, $t0, $zero
/* 1C40 */ or     $v0, $s1, $zero
/* 1C44 */ beqz   $s1, .L1C9C
/* 1C48 */ addiu  $s1, $s1, -0x1
/* 1C4C */ lw     $t4, GOT_bss($gp)
/* 1C50 */ lw     $t3, GOT_data($gp)
/* 1C54 */ sll    $t2, $s1, 2
/* 1C58 */ subu   $t2, $t2, $s1
/* 1C5C */ sll    $t2, $t2, 3
/* 1C60 */ addiu  $t4, $t4, %lo(bss_30)
/* 1C64 */ addiu  $t3, $t3, %lo(data_0)
/* 1C68 */ addu   $s2, $s1, $t3
/* 1C6C */ addu   $s0, $t2, $t4
.L1C70:
/* 1C70 */ or     $a0, $s4, $zero
/* 1C74 */ or     $a1, $s0, $zero
/* 1C78 */ lbu    $a2, 0x0($s2)
/* 1C7C */ jalr   $s3
/* 1C80 */ or     $t9, $s3, $zero
/* 1C84 */ or     $v0, $s1, $zero
/* 1C88 */ lw     $gp, 0x38($sp)
/* 1C8C */ addiu  $s0, $s0, -0x18
/* 1C90 */ addiu  $s2, $s2, -0x1
/* 1C94 */ bnez   $s1, .L1C70
/* 1C98 */ addiu  $s1, $s1, -0x1
.L1C9C:
/* 1C9C */ lw     $t9, GOT_text($gp)
/* 1CA0 */ or     $a0, $s4, $zero
/* 1CA4 */ lw     $a1, 0x54($sp)
/* 1CA8 */ addiu  $t9, $t9, %lo(BassaltWeavel_putJointsOnGround)
/* 1CAC */ jalr   $t9
/* 1CB0 */ nop
/* 1CB4 */ lw     $t5, 0x50($sp)
/* 1CB8 */ addiu  $t7, $zero, 0x1
/* 1CBC */ lw     $gp, 0x38($sp)
/* 1CC0 */ lbu    $t6, 0x19($t5)
/* 1CC4 */ lw     $t0, 0x40($sp)
/* 1CC8 */ sllv   $t8, $t7, $t6
/* 1CCC */ andi   $t9, $t8, 0x1C
/* 1CD0 */ bnel   $t9, $zero, .L1D4C
/* 1CD4 */ lhu    $t3, 0x34($s5)
/* 1CD8 */ lbu    $s1, 0x6F($t0)
/* 1CDC */ addiu  $s1, $s1, -0x1
/* 1CE0 */ or     $v0, $s1, $zero
/* 1CE4 */ beqz   $s1, .L1D38
/* 1CE8 */ addiu  $s1, $s1, -0x1
/* 1CEC */ lw     $t2, GOT_bss($gp)
/* 1CF0 */ sll    $t1, $s1, 2
/* 1CF4 */ subu   $t1, $t1, $s1
/* 1CF8 */ sll    $t1, $t1, 3
/* 1CFC */ addiu  $t2, $t2, %lo(bss_30)
/* 1D00 */ addu   $s0, $t1, $t2
/* 1D04 */ addiu  $s2, $s0, 0x18
.L1D08:
/* 1D08 */ lw     $t9, GOT_text($gp)
/* 1D0C */ or     $a0, $s2, $zero
/* 1D10 */ or     $a1, $s0, $zero
/* 1D14 */ addiu  $t9, $t9, %lo(BassaltWeavel_pitchJoint)
/* 1D18 */ jalr   $t9
/* 1D1C */ nop
/* 1D20 */ or     $v0, $s1, $zero
/* 1D24 */ lw     $gp, 0x38($sp)
/* 1D28 */ addiu  $s0, $s0, -0x18
/* 1D2C */ addiu  $s2, $s2, -0x18
/* 1D30 */ bnez   $s1, .L1D08
/* 1D34 */ addiu  $s1, $s1, -0x1
.L1D38:
/* 1D38 */ lw     $v0, GOT_bss($gp)
/* 1D3C */ addiu  $v0, $v0, %lo(bss_30)
/* 1D40 */ lh     $t4, 0x1A($v0)
/* 1D44 */ sh     $t4, 0x2($v0)
/* 1D48 */ lhu    $t3, 0x34($s5)
.L1D4C:
/* 1D4C */ xori   $t5, $t3, 0x1
/* 1D50 */ sh     $t5, 0x34($s5)
/* 1D54 */ lw     $t8, 0x40($sp)
/* 1D58 */ andi   $t7, $t5, 0x1
/* 1D5C */ sll    $t6, $t7, 2
/* 1D60 */ lbu    $a1, 0x6F($t8)
/* 1D64 */ addu   $s3, $s5, $t6
/* 1D68 */ lw     $a0, 0xC($s3)
/* 1D6C */ or     $s1, $a1, $zero
/* 1D70 */ or     $v1, $t7, $zero
/* 1D74 */ or     $v0, $a1, $zero
/* 1D78 */ or     $s2, $a0, $zero
/* 1D7C */ beqz   $s1, .L1DD4
/* 1D80 */ addiu  $s1, $s1, -0x1
/* 1D84 */ lw     $t0, GOT_bss($gp)
/* 1D88 */ sll    $t9, $s1, 2
/* 1D8C */ subu   $t9, $t9, $s1
/* 1D90 */ sll    $t9, $t9, 3
/* 1D94 */ addiu  $t0, $t0, %lo(bss_30)
/* 1D98 */ addu   $s0, $t9, $t0
.L1D9C:
/* 1D9C */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1DA0 */ or     $a0, $s2, $zero
/* 1DA4 */ or     $a1, $s0, $zero
/* 1DA8 */ jalr   $t9
/* 1DAC */ nop
/* 1DB0 */ or     $v0, $s1, $zero
/* 1DB4 */ lw     $gp, 0x38($sp)
/* 1DB8 */ addiu  $s2, $s2, 0x40
/* 1DBC */ addiu  $s0, $s0, -0x18
/* 1DC0 */ bnez   $s1, .L1D9C
/* 1DC4 */ addiu  $s1, $s1, -0x1
/* 1DC8 */ lw     $t1, 0x40($sp)
/* 1DCC */ lw     $a0, 0xC($s3)
/* 1DD0 */ lbu    $a1, 0x6F($t1)
.L1DD4:
/* 1DD4 */ lw     $t9, GOT_mtxfQueue($gp)
/* 1DD8 */ jalr   $t9
/* 1DDC */ nop
/* 1DE0 */ lhu    $t2, 0x34($s5)
/* 1DE4 */ lw     $gp, 0x38($sp)
/* 1DE8 */ or     $a0, $s5, $zero
/* 1DEC */ xori   $t3, $t2, 0x2
/* 1DF0 */ sh     $t3, 0x34($s5)
/* 1DF4 */ ori    $t5, $t3, 0x8
/* 1DF8 */ sh     $t5, 0x34($s5)
/* 1DFC */ lw     $t7, 0x40($sp)
/* 1E00 */ lbu    $t6, 0x6E($t7)
/* 1E04 */ or     $a1, $t7, $zero
/* 1E08 */ beql   $t6, $zero, .L1E2C
/* 1E0C */ lw     $t8, 0x30($s4)
/* 1E10 */ lw     $t9, GOT_modelUpdateHitSpheres($gp)
/* 1E14 */ or     $a2, $s4, $zero
/* 1E18 */ or     $a3, $zero, $zero
/* 1E1C */ jalr   $t9
/* 1E20 */ sw     $s4, 0x10($sp)
/* 1E24 */ lw     $gp, 0x38($sp)
/* 1E28 */ lw     $t8, 0x30($s4)
.L1E2C:
/* 1E2C */ bnel   $t8, $zero, .L1E60
/* 1E30 */ lw     $ra, 0x3C($sp)
/* 1E34 */ lw     $at, GOT_D_80092A70($gp)
/* 1E38 */ lwc1   $f4, 0xC($s4)
/* 1E3C */ lwc1   $f10, 0x14($s4)
/* 1E40 */ lwc1   $f6, 0x0($at)
/* 1E44 */ lw     $at, GOT_D_80092A74($gp)
/* 1E48 */ add.s  $f8, $f4, $f6
/* 1E4C */ swc1   $f8, 0xC($s4)
/* 1E50 */ lwc1   $f16, 0x0($at)
/* 1E54 */ add.s  $f18, $f10, $f16
/* 1E58 */ swc1   $f18, 0x14($s4)
.L1E5C:
/* 1E5C */ lw     $ra, 0x3C($sp)
.L1E60:
/* 1E60 */ lw     $s0, 0x20($sp)
/* 1E64 */ lw     $s1, 0x24($sp)
/* 1E68 */ lw     $s2, 0x28($sp)
/* 1E6C */ lw     $s3, 0x2C($sp)
/* 1E70 */ lw     $s4, 0x30($sp)
/* 1E74 */ lw     $s5, 0x34($sp)
/* 1E78 */ jr     $ra
/* 1E7C */ addiu  $sp, $sp, 0x58

# export 3
glabel BassaltWeavel_print
/* 1E80 */ lui    $gp, 0x0
/* 1E84 */ ori    $gp, $gp, 0x0
/* 1E88 */ nop
/* 1E8C */ addiu  $sp, $sp, -0x28
/* 1E90 */ sw     $ra, 0x24($sp)
/* 1E94 */ sw     $gp, 0x20($sp)
/* 1E98 */ sw     $a1, 0x2C($sp)
/* 1E9C */ sw     $a2, 0x30($sp)
/* 1EA0 */ sw     $a3, 0x34($sp)
/* 1EA4 */ lw     $t9, GOT_text($gp)
/* 1EA8 */ sw     $a0, 0x28($sp)
/* 1EAC */ addiu  $t9, $t9, %lo(BassaltWeavel_buildPose)
/* 1EB0 */ jalr   $t9
/* 1EB4 */ nop
/* 1EB8 */ lb     $t6, 0x3F($sp)
/* 1EBC */ lw     $gp, 0x20($sp)
/* 1EC0 */ lw     $a0, 0x28($sp)
/* 1EC4 */ beql   $t6, $zero, .L1F04
/* 1EC8 */ lw     $ra, 0x24($sp)
/* 1ECC */ lw     $t7, 0xDC($a0)
/* 1ED0 */ lw     $a1, 0x2C($sp)
/* 1ED4 */ lw     $a2, 0x30($sp)
/* 1ED8 */ bnez   $t7, .L1F00
/* 1EDC */ lw     $t8, 0x38($sp)
/* 1EE0 */ lw     $t9, GOT_objDrawModel($gp)
/* 1EE4 */ lui    $at, 0x3F80
/* 1EE8 */ mtc1   $at, $f4
/* 1EEC */ lw     $a3, 0x34($sp)
/* 1EF0 */ sw     $t8, 0x10($sp)
/* 1EF4 */ jalr   $t9
/* 1EF8 */ swc1   $f4, 0x14($sp)
/* 1EFC */ lw     $gp, 0x20($sp)
.L1F00:
/* 1F00 */ lw     $ra, 0x24($sp)
.L1F04:
/* 1F04 */ addiu  $sp, $sp, 0x28
/* 1F08 */ jr     $ra
/* 1F0C */ nop

# export 4
glabel BassaltWeavel_free
/* 1F10 */ lui    $gp, 0x0
/* 1F14 */ ori    $gp, $gp, 0x0
/* 1F18 */ nop
/* 1F1C */ addiu  $sp, $sp, -0x28
/* 1F20 */ sw     $ra, 0x1C($sp)
/* 1F24 */ sw     $gp, 0x18($sp)
/* 1F28 */ sw     $a1, 0x2C($sp)
/* 1F2C */ or     $a3, $a0, $zero
/* 1F30 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 1F34 */ lw     $t6, 0xB8($a3)
/* 1F38 */ sw     $a3, 0x28($sp)
/* 1F3C */ or     $a0, $a3, $zero
/* 1F40 */ addiu  $a1, $zero, 0x4
/* 1F44 */ jalr   $t9
/* 1F48 */ sw     $t6, 0x24($sp)
/* 1F4C */ lw     $a3, 0x28($sp)
/* 1F50 */ lw     $gp, 0x18($sp)
/* 1F54 */ lw     $a0, 0xC8($a3)
/* 1F58 */ beqz   $a0, .L1F7C
/* 1F5C */ nop
/* 1F60 */ lw     $t9, GOT_objDelete($gp)
/* 1F64 */ sw     $a3, 0x28($sp)
/* 1F68 */ jalr   $t9
/* 1F6C */ nop
/* 1F70 */ lw     $a3, 0x28($sp)
/* 1F74 */ lw     $gp, 0x18($sp)
/* 1F78 */ sw     $zero, 0xC8($a3)
.L1F7C:
/* 1F7C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1F80 */ or     $a0, $a3, $zero
/* 1F84 */ lw     $a1, 0x24($sp)
/* 1F88 */ lw     $t7, 0x0($t7)
/* 1F8C */ addiu  $a2, $zero, 0x20
/* 1F90 */ lw     $t8, 0x0($t7)
/* 1F94 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 1F98 */ jalr   $t9
/* 1F9C */ nop
/* 1FA0 */ lw     $gp, 0x18($sp)
/* 1FA4 */ lw     $ra, 0x1C($sp)
/* 1FA8 */ addiu  $sp, $sp, 0x28
/* 1FAC */ jr     $ra
/* 1FB0 */ nop

# export 5
glabel BassaltWeavel_getModelFlags
/* 1FB4 */ sw     $a0, 0x0($sp)
/* 1FB8 */ addiu  $v0, $zero, 0x49
/* 1FBC */ jr     $ra
/* 1FC0 */ nop

# export 6
glabel BassaltWeavel_getStateSize
/* 1FC4 */ sw     $a0, 0x0($sp)
/* 1FC8 */ sw     $a1, 0x4($sp)
/* 1FCC */ addiu  $v0, $zero, 0x418
/* 1FD0 */ jr     $ra
/* 1FD4 */ nop

# returns the number of the move state
# export 7
glabel BassaltWeavel_getMoveState
/* 1FD8 */ sw     $a1, 0x4($sp)
/* 1FDC */ lw     $v1, 0xB8($a0)
/* 1FE0 */ lh     $v0, 0x26C($v1)
/* 1FE4 */ jr     $ra
/* 1FE8 */ nop

# does nothing; orders from outside go here in other enemies
# export 8
glabel BassaltWeavel_emptyExport8
/* 1FEC */ sw     $a0, 0x0($sp)
/* 1FF0 */ sw     $a1, 0x4($sp)
/* 1FF4 */ sw     $a2, 0x8($sp)
/* 1FF8 */ jr     $ra
/* 1FFC */ nop

# the only move state: hits on, attack kind 10 on contact, collision
glabel BassaltWeavel_moveStateNormal
/* 2000 */ lui    $gp, 0x0
/* 2004 */ ori    $gp, $gp, 0x0
/* 2008 */ nop
/* 200C */ addiu  $sp, $sp, -0x20
/* 2010 */ sw     $ra, 0x1C($sp)
/* 2014 */ sw     $gp, 0x18($sp)
/* 2018 */ sw     $a1, 0x24($sp)
/* 201C */ sw     $a2, 0x28($sp)
/* 2020 */ lw     $t7, 0x24($sp)
/* 2024 */ addiu  $t6, $zero, 0x1
/* 2028 */ lb     $t8, 0x272($t7)
/* 202C */ sb     $t6, 0x341($t7)
/* 2030 */ beqz   $t8, .L2050
/* 2034 */ nop
/* 2038 */ lw     $t9, GOT_objHitsOn($gp)
/* 203C */ sw     $a0, 0x20($sp)
/* 2040 */ jalr   $t9
/* 2044 */ nop
/* 2048 */ lw     $gp, 0x18($sp)
/* 204C */ lw     $a0, 0x20($sp)
.L2050:
/* 2050 */ lw     $t9, GOT_objSetAttack($gp)
/* 2054 */ addiu  $a1, $zero, 0xA
/* 2058 */ addiu  $a2, $zero, 0x1
/* 205C */ addiu  $a3, $zero, -0x1
/* 2060 */ jalr   $t9
/* 2064 */ sw     $a0, 0x20($sp)
/* 2068 */ lw     $a0, 0x20($sp)
/* 206C */ lw     $gp, 0x18($sp)
/* 2070 */ addiu  $t9, $zero, 0xA
/* 2074 */ lw     $t0, 0x54($a0)
/* 2078 */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 207C */ addiu  $t1, $zero, 0x1
/* 2080 */ sb     $t9, 0x5D($t0)
/* 2084 */ lw     $t2, 0x54($a0)
/* 2088 */ lw     $a2, GOT_D_8008C958($gp)
/* 208C */ sb     $t1, 0x5E($t2)
/* 2090 */ lw     $t3, 0x0($t3)
/* 2094 */ lw     $a1, 0x24($sp)
/* 2098 */ lw     $a2, 0x0($a2)
/* 209C */ lw     $t4, 0x0($t3)
/* 20A0 */ addiu  $a1, $a1, 0x4
/* 20A4 */ lw     $t9, 0x18($t4)  # gDLL_objcollide[5]
/* 20A8 */ jalr   $t9
/* 20AC */ nop
/* 20B0 */ lw     $gp, 0x18($sp)
/* 20B4 */ or     $v0, $zero, $zero
/* 20B8 */ lw     $ra, 0x1C($sp)
/* 20BC */ addiu  $sp, $sp, 0x20
/* 20C0 */ jr     $ra
/* 20C4 */ nop

# state 0: clears speeds and move state, goes to state 1
glabel BassaltWeavel_stateStart
/* 20C8 */ lui    $gp, 0x0
/* 20CC */ ori    $gp, $gp, 0x0
/* 20D0 */ nop
/* 20D4 */ mtc1   $zero, $f0
/* 20D8 */ sw     $a0, 0x0($sp)
/* 20DC */ sw     $a2, 0x8($sp)
/* 20E0 */ swc1   $f0, 0x27C($a1)
/* 20E4 */ swc1   $f0, 0x278($a1)
/* 20E8 */ sh     $zero, 0x26C($a1)
/* 20EC */ addiu  $v0, $zero, 0x2
/* 20F0 */ jr     $ra
/* 20F4 */ nop

# state 1: straight; with a target state 6, else by chance looks round (2) or turns (5)
glabel BassaltWeavel_stateIdle
/* 20F8 */ lui    $gp, 0x0
/* 20FC */ ori    $gp, $gp, 0x0
/* 2100 */ nop
/* 2104 */ addiu  $sp, $sp, -0x20
/* 2108 */ sw     $ra, 0x1C($sp)
/* 210C */ sw     $gp, 0x18($sp)
/* 2110 */ sw     $a2, 0x28($sp)
/* 2114 */ lb     $t6, 0x273($a1)
/* 2118 */ lw     $v1, 0xB8($a0)
/* 211C */ beqz   $t6, .L2154
/* 2120 */ lw     $v0, 0x3F4($v1)
/* 2124 */ mtc1   $zero, $f4
/* 2128 */ lw     $at, GOT_ro($gp)
/* 212C */ sb     $zero, 0x19($v0)
/* 2130 */ swc1   $f4, 0x0($v0)
/* 2134 */ lwc1   $f6, %lo(ro_14)($at)
/* 2138 */ swc1   $f6, 0x4($v0)
/* 213C */ lh     $t7, 0x0($a0)
/* 2140 */ sh     $t7, 0x10($v0)
/* 2144 */ lh     $t8, 0x0($a0)
/* 2148 */ sh     $zero, 0x14($v0)
/* 214C */ sb     $zero, 0x1A($v0)
/* 2150 */ sh     $t8, 0x12($v0)
.L2154:
/* 2154 */ lh     $t9, 0x3B6($v1)
/* 2158 */ addiu  $at, $zero, 0x1
/* 215C */ bne    $t9, $at, .L216C
/* 2160 */ nop
/* 2164 */ b      .L21A8
/* 2168 */ addiu  $v0, $zero, 0x7
.L216C:
/* 216C */ lw     $t9, GOT_mathRnd($gp)
/* 2170 */ addiu  $a0, $zero, 0x1
/* 2174 */ addiu  $a1, $zero, 0x64
/* 2178 */ jalr   $t9
/* 217C */ nop
/* 2180 */ slti   $at, $v0, 0x4
/* 2184 */ beqz   $at, .L2194
/* 2188 */ lw     $gp, 0x18($sp)
/* 218C */ b      .L21A8
/* 2190 */ addiu  $v0, $zero, 0x3
.L2194:
/* 2194 */ slti   $at, $v0, 0xA
/* 2198 */ beqz   $at, .L21A8
/* 219C */ or     $v0, $zero, $zero
/* 21A0 */ b      .L21A8
/* 21A4 */ addiu  $v0, $zero, 0x6
.L21A8:
/* 21A8 */ lw     $ra, 0x1C($sp)
/* 21AC */ addiu  $sp, $sp, 0x20
/* 21B0 */ jr     $ra
/* 21B4 */ nop

# state 2: lifts its front to a random side and height, then state 3
glabel BassaltWeavel_stateRaise
/* 21B8 */ lui    $gp, 0x0
/* 21BC */ ori    $gp, $gp, 0x0
/* 21C0 */ nop
/* 21C4 */ addiu  $sp, $sp, -0x28
/* 21C8 */ sw     $a2, 0x30($sp)
/* 21CC */ or     $a2, $a0, $zero
/* 21D0 */ sw     $ra, 0x1C($sp)
/* 21D4 */ sw     $gp, 0x18($sp)
/* 21D8 */ sw     $a0, 0x28($sp)
/* 21DC */ lb     $t6, 0x273($a1)
/* 21E0 */ lw     $v0, 0xB8($a2)
/* 21E4 */ addiu  $t7, $zero, 0x5
/* 21E8 */ beqz   $t6, .L228C
/* 21EC */ lw     $v1, 0x3F4($v0)
/* 21F0 */ mtc1   $zero, $f4
/* 21F4 */ lw     $at, GOT_ro($gp)
/* 21F8 */ sb     $t7, 0x19($v1)
/* 21FC */ swc1   $f4, 0x0($v1)
/* 2200 */ lwc1   $f6, %lo(ro_18)($at)
/* 2204 */ addiu  $a0, $zero, -0x8000
/* 2208 */ addiu  $a1, $zero, 0x7FFF
/* 220C */ swc1   $f6, 0x4($v1)
/* 2210 */ lh     $t8, 0x0($a2)
/* 2214 */ sh     $t8, 0x10($v1)
/* 2218 */ lw     $t9, GOT_mathRnd($gp)
/* 221C */ sw     $a2, 0x28($sp)
/* 2220 */ sw     $v1, 0x20($sp)
/* 2224 */ jalr   $t9
/* 2228 */ nop
/* 222C */ lw     $v1, 0x20($sp)
/* 2230 */ lw     $a2, 0x28($sp)
/* 2234 */ lw     $gp, 0x18($sp)
/* 2238 */ sh     $v0, 0x14($v1)
/* 223C */ lh     $t0, 0x14($v1)
/* 2240 */ lh     $t9, 0x0($a2)
/* 2244 */ sb     $zero, 0x1A($v1)
/* 2248 */ sh     $zero, 0x16($v1)
/* 224C */ addu   $t1, $t9, $t0
/* 2250 */ sh     $t1, 0x12($v1)
/* 2254 */ lw     $t9, GOT_mathRnd($gp)
/* 2258 */ addiu  $a0, $zero, 0x1F4
/* 225C */ addiu  $a1, $zero, 0x4B0
/* 2260 */ jalr   $t9
/* 2264 */ nop
/* 2268 */ lw     $gp, 0x18($sp)
/* 226C */ mtc1   $v0, $f8
/* 2270 */ lw     $v1, 0x20($sp)
/* 2274 */ lw     $at, GOT_ro($gp)
/* 2278 */ cvt.s.w $f10, $f8
/* 227C */ lwc1   $f16, %lo(ro_1C)($at)
/* 2280 */ mul.s  $f0, $f10, $f16
/* 2284 */ swc1   $f0, 0x8($v1)
/* 2288 */ swc1   $f0, 0xC($v1)
.L228C:
/* 228C */ lui    $at, 0x4000
/* 2290 */ mtc1   $at, $f18
/* 2294 */ lwc1   $f4, 0x0($v1)
/* 2298 */ lw     $ra, 0x1C($sp)
/* 229C */ or     $v0, $zero, $zero
/* 22A0 */ c.eq.s $f18, $f4
/* 22A4 */ nop
/* 22A8 */ bc1f   .L22B8
/* 22AC */ nop
/* 22B0 */ b      .L22B8
/* 22B4 */ addiu  $v0, $zero, 0x4
.L22B8:
/* 22B8 */ jr     $ra
/* 22BC */ addiu  $sp, $sp, 0x28

# state 3: looks to random sides again and again, ends 1 of 3 times with state 4
glabel BassaltWeavel_stateLook
/* 22C0 */ lui    $gp, 0x0
/* 22C4 */ ori    $gp, $gp, 0x0
/* 22C8 */ nop
/* 22CC */ addiu  $sp, $sp, -0x28
/* 22D0 */ sw     $ra, 0x24($sp)
/* 22D4 */ sw     $gp, 0x20($sp)
/* 22D8 */ sw     $s1, 0x1C($sp)
/* 22DC */ sw     $s0, 0x18($sp)
/* 22E0 */ sw     $a2, 0x30($sp)
/* 22E4 */ lb     $t6, 0x273($a1)
/* 22E8 */ lw     $v0, 0xB8($a0)
/* 22EC */ addiu  $t7, $zero, 0x6
/* 22F0 */ beqz   $t6, .L2310
/* 22F4 */ lw     $s0, 0x3F4($v0)
/* 22F8 */ mtc1   $zero, $f4
/* 22FC */ lw     $at, GOT_ro($gp)
/* 2300 */ sb     $t7, 0x19($s0)
/* 2304 */ swc1   $f4, 0x0($s0)
/* 2308 */ lwc1   $f6, %lo(ro_20)($at)
/* 230C */ swc1   $f6, 0x4($s0)
.L2310:
/* 2310 */ lui    $at, 0x4000
/* 2314 */ mtc1   $at, $f8
/* 2318 */ lwc1   $f10, 0x0($s0)
/* 231C */ or     $v0, $zero, $zero
/* 2320 */ c.eq.s $f8, $f10
/* 2324 */ nop
/* 2328 */ bc1f   .L23FC
/* 232C */ nop
/* 2330 */ lh     $t8, 0x14($s0)
/* 2334 */ lh     $t9, 0x16($s0)
/* 2338 */ lh     $t1, 0x10($s0)
/* 233C */ addiu  $a0, $zero, 0x1
/* 2340 */ addu   $t0, $t8, $t9
/* 2344 */ sh     $t0, 0x14($s0)
/* 2348 */ lh     $t2, 0x14($s0)
/* 234C */ addiu  $a1, $zero, 0x3
/* 2350 */ addu   $t3, $t1, $t2
/* 2354 */ sh     $t3, 0x12($s0)
/* 2358 */ lw     $t9, GOT_mathRnd($gp)
/* 235C */ jalr   $t9
/* 2360 */ nop
/* 2364 */ addiu  $at, $zero, 0x1
/* 2368 */ bne    $v0, $at, .L2378
/* 236C */ lw     $gp, 0x20($sp)
/* 2370 */ b      .L23FC
/* 2374 */ addiu  $v0, $zero, 0x5
.L2378:
/* 2378 */ ori    $s1, $zero, 0x8000
.L237C:
/* 237C */ lw     $t9, GOT_mathRnd($gp)
/* 2380 */ addiu  $a0, $zero, -0x8000
/* 2384 */ addiu  $a1, $zero, 0x7FFF
/* 2388 */ jalr   $t9
/* 238C */ nop
/* 2390 */ lw     $gp, 0x20($sp)
/* 2394 */ sh     $v0, 0x16($s0)
/* 2398 */ lh     $t5, 0x16($s0)
/* 239C */ lh     $t4, 0x14($s0)
/* 23A0 */ addu   $v1, $t4, $t5
/* 23A4 */ slt    $at, $v1, $s1
/* 23A8 */ beqz   $at, .L237C
/* 23AC */ nop
/* 23B0 */ slti   $at, $v1, -0x8000
/* 23B4 */ bnez   $at, .L237C
/* 23B8 */ nop
/* 23BC */ lwc1   $f16, 0xC($s0)
/* 23C0 */ addiu  $a0, $zero, 0x1F4
/* 23C4 */ addiu  $a1, $zero, 0x4B0
/* 23C8 */ swc1   $f16, 0x8($s0)
/* 23CC */ lw     $t9, GOT_mathRnd($gp)
/* 23D0 */ jalr   $t9
/* 23D4 */ nop
/* 23D8 */ lw     $gp, 0x20($sp)
/* 23DC */ mtc1   $v0, $f18
/* 23E0 */ addiu  $v0, $zero, 0x4
/* 23E4 */ lw     $at, GOT_ro($gp)
/* 23E8 */ cvt.s.w $f4, $f18
/* 23EC */ lwc1   $f6, %lo(ro_24)($at)
/* 23F0 */ mul.s  $f8, $f4, $f6
/* 23F4 */ b      .L23FC
/* 23F8 */ swc1   $f8, 0xC($s0)
.L23FC:
/* 23FC */ lw     $ra, 0x24($sp)
/* 2400 */ lw     $s0, 0x18($sp)
/* 2404 */ lw     $s1, 0x1C($sp)
/* 2408 */ jr     $ra
/* 240C */ addiu  $sp, $sp, 0x28

# state 4: puts its front down, then state 1
glabel BassaltWeavel_stateLower
/* 2410 */ lui    $gp, 0x0
/* 2414 */ ori    $gp, $gp, 0x0
/* 2418 */ nop
/* 241C */ sw     $a2, 0x8($sp)
/* 2420 */ lb     $t6, 0x273($a1)
/* 2424 */ lw     $v0, 0xB8($a0)
/* 2428 */ addiu  $t7, $zero, 0x7
/* 242C */ beqz   $t6, .L244C
/* 2430 */ lw     $v1, 0x3F4($v0)
/* 2434 */ mtc1   $zero, $f4
/* 2438 */ lw     $at, GOT_ro($gp)
/* 243C */ sb     $t7, 0x19($v1)
/* 2440 */ swc1   $f4, 0x0($v1)
/* 2444 */ lwc1   $f6, %lo(ro_28)($at)
/* 2448 */ swc1   $f6, 0x4($v1)
.L244C:
/* 244C */ lui    $at, 0x4000
/* 2450 */ mtc1   $at, $f8
/* 2454 */ lwc1   $f10, 0x0($v1)
/* 2458 */ or     $v0, $zero, $zero
/* 245C */ c.eq.s $f8, $f10
/* 2460 */ nop
/* 2464 */ bc1f   .L2474
/* 2468 */ nop
/* 246C */ jr     $ra
/* 2470 */ addiu  $v0, $zero, 0x2
.L2474:
/* 2474 */ jr     $ra
/* 2478 */ nop

# state 5: turns by a random angle, then state 1
glabel BassaltWeavel_stateTurn
/* 247C */ lui    $gp, 0x0
/* 2480 */ ori    $gp, $gp, 0x0
/* 2484 */ nop
/* 2488 */ addiu  $sp, $sp, -0x28
/* 248C */ sw     $a2, 0x30($sp)
/* 2490 */ or     $a2, $a0, $zero
/* 2494 */ sw     $ra, 0x1C($sp)
/* 2498 */ sw     $gp, 0x18($sp)
/* 249C */ sw     $a0, 0x28($sp)
/* 24A0 */ lb     $t6, 0x273($a1)
/* 24A4 */ lw     $v0, 0xB8($a2)
/* 24A8 */ addiu  $a0, $zero, -0x1F40
/* 24AC */ beqz   $t6, .L2574
/* 24B0 */ lw     $v1, 0x3F4($v0)
/* 24B4 */ lw     $t9, GOT_mathRnd($gp)
/* 24B8 */ addiu  $a1, $zero, 0x1F40
/* 24BC */ sw     $v1, 0x20($sp)
/* 24C0 */ jalr   $t9
/* 24C4 */ sw     $a2, 0x28($sp)
/* 24C8 */ sll    $a0, $v0, 16
/* 24CC */ sra    $t7, $a0, 16
/* 24D0 */ lw     $gp, 0x18($sp)
/* 24D4 */ lw     $v1, 0x20($sp)
/* 24D8 */ lw     $a2, 0x28($sp)
/* 24DC */ blez   $t7, .L24F8
/* 24E0 */ or     $a0, $t7, $zero
/* 24E4 */ addiu  $v0, $t7, 0x1388
/* 24E8 */ sll    $t8, $v0, 16
/* 24EC */ sra    $t9, $t8, 16
/* 24F0 */ b      .L2504
/* 24F4 */ or     $v0, $t9, $zero
.L24F8:
/* 24F8 */ addiu  $v0, $a0, -0x1388
/* 24FC */ sll    $t0, $v0, 16
/* 2500 */ sra    $v0, $t0, 16
.L2504:
/* 2504 */ mtc1   $zero, $f4
/* 2508 */ addiu  $a1, $zero, 0x1
/* 250C */ sb     $a1, 0x19($v1)
/* 2510 */ blez   $v0, .L2520
/* 2514 */ swc1   $f4, 0x0($v1)
/* 2518 */ b      .L2524
/* 251C */ or     $a0, $v0, $zero
.L2520:
/* 2520 */ negu   $a0, $v0
.L2524:
/* 2524 */ addiu  $t2, $a0, -0x800
/* 2528 */ mtc1   $t2, $f6
/* 252C */ lw     $at, GOT_ro($gp)
/* 2530 */ cvt.s.w $f8, $f6
/* 2534 */ lwc1   $f10, %lo(ro_2C)($at)
/* 2538 */ lw     $at, GOT_ro($gp)
/* 253C */ lwc1   $f18, %lo(ro_30)($at)
/* 2540 */ mul.s  $f16, $f8, $f10
/* 2544 */ lw     $at, GOT_ro($gp)
/* 2548 */ lwc1   $f6, %lo(ro_34)($at)
/* 254C */ mul.s  $f4, $f16, $f18
/* 2550 */ add.s  $f8, $f4, $f6
/* 2554 */ swc1   $f8, 0x4($v1)
/* 2558 */ lh     $t3, 0x0($a2)
/* 255C */ sh     $t3, 0x10($v1)
/* 2560 */ lh     $t4, 0x0($a2)
/* 2564 */ sh     $v0, 0x14($v1)
/* 2568 */ sb     $a1, 0x1A($v1)
/* 256C */ addu   $t5, $t4, $v0
/* 2570 */ sh     $t5, 0x12($v1)
.L2574:
/* 2574 */ lui    $at, 0x4000
/* 2578 */ mtc1   $at, $f10
/* 257C */ lwc1   $f16, 0x0($v1)
/* 2580 */ lw     $ra, 0x1C($sp)
/* 2584 */ or     $v0, $zero, $zero
/* 2588 */ c.eq.s $f10, $f16
/* 258C */ nop
/* 2590 */ bc1f   .L25A0
/* 2594 */ nop
/* 2598 */ b      .L25A0
/* 259C */ addiu  $v0, $zero, 0x2
.L25A0:
/* 25A0 */ jr     $ra
/* 25A4 */ addiu  $sp, $sp, 0x28

# line test from its place to a point x, z
glabel BassaltWeavel_isWayBlocked
/* 25A8 */ lui    $gp, 0x0
/* 25AC */ ori    $gp, $gp, 0x0
/* 25B0 */ nop
/* 25B4 */ addiu  $sp, $sp, -0xA8
/* 25B8 */ mtc1   $a1, $f12
/* 25BC */ mtc1   $a2, $f14
/* 25C0 */ sw     $ra, 0x34($sp)
/* 25C4 */ sw     $gp, 0x30($sp)
/* 25C8 */ sw     $a0, 0xA8($sp)
/* 25CC */ lw     $t6, 0xA8($sp)
/* 25D0 */ lui    $at, 0x4120
/* 25D4 */ mtc1   $at, $f6
/* 25D8 */ lw     $v0, 0xB8($t6)
/* 25DC */ swc1   $f12, 0x9C($sp)
/* 25E0 */ lwc1   $f4, 0x10($t6)
/* 25E4 */ addiu  $t7, $sp, 0x48
/* 25E8 */ swc1   $f14, 0xA4($sp)
/* 25EC */ add.s  $f8, $f4, $f6
/* 25F0 */ sw     $t7, 0x10($sp)
/* 25F4 */ sw     $t6, 0x14($sp)
/* 25F8 */ addiu  $t9, $zero, -0x1
/* 25FC */ swc1   $f8, 0xA0($sp)
/* 2600 */ lb     $t8, 0x25D($v0)
/* 2604 */ sw     $t9, 0x1C($sp)
/* 2608 */ lw     $t9, GOT_hitLinesMove($gp)
/* 260C */ sw     $zero, 0x24($sp)
/* 2610 */ sw     $zero, 0x20($sp)
/* 2614 */ addiu  $a1, $sp, 0x9C
/* 2618 */ lui    $a2, 0x41A0
/* 261C */ or     $a3, $zero, $zero
/* 2620 */ addiu  $a0, $t6, 0xC
/* 2624 */ jalr   $t9
/* 2628 */ sw     $t8, 0x18($sp)
/* 262C */ lw     $gp, 0x30($sp)
/* 2630 */ lw     $ra, 0x34($sp)
/* 2634 */ addiu  $sp, $sp, 0xA8
/* 2638 */ jr     $ra
/* 263C */ nop

# state 6: turns in steps to the voxel path to its enemy; when in line, state 7
glabel BassaltWeavel_stateAim
/* 2640 */ lui    $gp, 0x0
/* 2644 */ ori    $gp, $gp, 0x0
/* 2648 */ nop
/* 264C */ addiu  $sp, $sp, -0x40
/* 2650 */ sw     $ra, 0x1C($sp)
/* 2654 */ sw     $gp, 0x18($sp)
/* 2658 */ sw     $a0, 0x40($sp)
/* 265C */ sw     $a1, 0x44($sp)
/* 2660 */ sw     $a2, 0x48($sp)
/* 2664 */ lw     $t6, 0x40($sp)
/* 2668 */ lw     $t9, GOT_bcopy($gp)
/* 266C */ addiu  $a2, $zero, 0xC
/* 2670 */ lw     $v1, 0xB8($t6)
/* 2674 */ addiu  $a0, $t6, 0xC
/* 2678 */ lw     $a3, 0x3F4($v1)
/* 267C */ addiu  $a1, $v1, 0x34C
/* 2680 */ sw     $a1, 0x24($sp)
/* 2684 */ sw     $v1, 0x3C($sp)
/* 2688 */ jalr   $t9
/* 268C */ sw     $a3, 0x38($sp)
/* 2690 */ lw     $gp, 0x18($sp)
/* 2694 */ lw     $t7, 0x44($sp)
/* 2698 */ lw     $v1, 0x3C($sp)
/* 269C */ lw     $t9, GOT_bcopy($gp)
/* 26A0 */ lw     $a0, 0x2C8($t7)
/* 26A4 */ addiu  $a2, $zero, 0xC
/* 26A8 */ addiu  $a1, $v1, 0x358
/* 26AC */ jalr   $t9
/* 26B0 */ addiu  $a0, $a0, 0xC
/* 26B4 */ lw     $gp, 0x18($sp)
/* 26B8 */ lw     $v1, 0x3C($sp)
/* 26BC */ lw     $a0, 0x24($sp)
/* 26C0 */ lw     $t9, GOT_voxPathUpdate($gp)
/* 26C4 */ addiu  $a1, $v1, 0x374
/* 26C8 */ jalr   $t9
/* 26CC */ nop
/* 26D0 */ lw     $a3, 0x38($sp)
/* 26D4 */ lui    $at, 0x4000
/* 26D8 */ mtc1   $at, $f6
/* 26DC */ lwc1   $f4, 0x0($a3)
/* 26E0 */ lw     $gp, 0x18($sp)
/* 26E4 */ lw     $v1, 0x3C($sp)
/* 26E8 */ c.le.s $f6, $f4
/* 26EC */ sb     $v0, 0x1B($a3)
/* 26F0 */ lw     $t0, 0x44($sp)
/* 26F4 */ bc1fl  .L27AC
/* 26F8 */ mtc1   $zero, $f2
/* 26FC */ lw     $t8, 0x2C8($t0)
/* 2700 */ addiu  $t2, $zero, 0x2
/* 2704 */ addiu  $v0, $zero, 0x2
/* 2708 */ beqz   $t8, .L275C
/* 270C */ nop
/* 2710 */ lhu    $t9, 0x3E2($v1)
/* 2714 */ lui    $at, 0x4F80
/* 2718 */ mtc1   $t9, $f8
/* 271C */ bgez   $t9, .L2730
/* 2720 */ cvt.s.w $f10, $f8
/* 2724 */ mtc1   $at, $f16
/* 2728 */ nop
/* 272C */ add.s  $f10, $f10, $f16
.L2730:
/* 2730 */ lui    $at, 0x4020
/* 2734 */ mtc1   $at, $f18
/* 2738 */ lwc1   $f6, 0x2B8($t0)
/* 273C */ mul.s  $f4, $f10, $f18
/* 2740 */ c.lt.s $f4, $f6
/* 2744 */ nop
/* 2748 */ bc1t   .L275C
/* 274C */ nop
/* 2750 */ lbu    $t1, 0x1B($a3)
/* 2754 */ bnel   $t1, $zero, .L2768
/* 2758 */ lw     $v0, 0x24($sp)
.L275C:
/* 275C */ b      .L29D4
/* 2760 */ sh     $t2, 0x3B6($v1)
/* 2764 */ lw     $v0, 0x24($sp)
.L2768:
/* 2768 */ lw     $t9, GOT_text($gp)
/* 276C */ lw     $a0, 0x40($sp)
/* 2770 */ lw     $a1, 0x18($v0)
/* 2774 */ lw     $a2, 0x20($v0)
/* 2778 */ addiu  $t9, $t9, %lo(BassaltWeavel_isWayBlocked)
/* 277C */ sw     $a3, 0x38($sp)
/* 2780 */ jalr   $t9
/* 2784 */ sw     $v1, 0x3C($sp)
/* 2788 */ lw     $gp, 0x18($sp)
/* 278C */ lw     $v1, 0x3C($sp)
/* 2790 */ beqz   $v0, .L27A8
/* 2794 */ lw     $a3, 0x38($sp)
/* 2798 */ addiu  $t3, $zero, 0x2
/* 279C */ sh     $t3, 0x3B6($v1)
/* 27A0 */ b      .L29D4
/* 27A4 */ addiu  $v0, $zero, 0x2
.L27A8:
/* 27A8 */ mtc1   $zero, $f2
.L27AC:
/* 27AC */ lwc1   $f0, 0x0($a3)
/* 27B0 */ lui    $at, 0x4000
/* 27B4 */ c.eq.s $f2, $f0
/* 27B8 */ nop
/* 27BC */ bc1tl  .L27E0
/* 27C0 */ lwc1   $f16, 0x4($a3)
/* 27C4 */ mtc1   $at, $f8
/* 27C8 */ nop
/* 27CC */ c.eq.s $f8, $f0
/* 27D0 */ nop
/* 27D4 */ bc1fl  .L29D4
/* 27D8 */ or     $v0, $zero, $zero
/* 27DC */ lwc1   $f16, 0x4($a3)
.L27E0:
/* 27E0 */ lw     $v0, 0x40($sp)
/* 27E4 */ lw     $t4, 0x24($sp)
/* 27E8 */ c.eq.s $f2, $f16
/* 27EC */ nop
/* 27F0 */ bc1fl  .L29D4
/* 27F4 */ or     $v0, $zero, $zero
/* 27F8 */ lwc1   $f18, 0xC($v0)
/* 27FC */ lw     $t9, GOT_arctan2f($gp)
/* 2800 */ lwc1   $f16, 0x18($t4)
/* 2804 */ lwc1   $f10, 0x14($v0)
/* 2808 */ lwc1   $f8, 0x20($t4)
/* 280C */ sub.s  $f12, $f18, $f16
/* 2810 */ sw     $a3, 0x38($sp)
/* 2814 */ jalr   $t9
/* 2818 */ sub.s  $f14, $f10, $f8
/* 281C */ lw     $gp, 0x18($sp)
/* 2820 */ lw     $t6, 0x40($sp)
/* 2824 */ sll    $a0, $v0, 16
/* 2828 */ lw     $t9, GOT_angleDiff($gp)
/* 282C */ sh     $v0, 0x36($sp)
/* 2830 */ sra    $t5, $a0, 16
/* 2834 */ or     $a0, $t5, $zero
/* 2838 */ jalr   $t9
/* 283C */ lh     $a1, 0x0($t6)
/* 2840 */ lw     $t7, 0x24($sp)
/* 2844 */ ori    $a2, $zero, 0x8000
/* 2848 */ lw     $gp, 0x18($sp)
/* 284C */ lbu    $t8, 0x24($t7)
/* 2850 */ lw     $a3, 0x38($sp)
/* 2854 */ addiu  $a0, $zero, 0x1
/* 2858 */ beqz   $t8, .L28A8
/* 285C */ addu   $v1, $v0, $a2
/* 2860 */ ori    $a2, $zero, 0x8000
/* 2864 */ addu   $v1, $v0, $a2
/* 2868 */ sll    $t9, $v1, 16
/* 286C */ sra    $t1, $t9, 16
/* 2870 */ slti   $at, $t1, -0xBB7
/* 2874 */ bnez   $at, .L28E4
/* 2878 */ slti   $at, $t1, 0xBB8
/* 287C */ beqz   $at, .L28E4
/* 2880 */ lw     $t2, 0x44($sp)
/* 2884 */ lui    $at, 0x41FC
/* 2888 */ mtc1   $at, $f16
/* 288C */ lwc1   $f8, 0x2B8($t2)
/* 2890 */ c.lt.s $f8, $f16
/* 2894 */ nop
/* 2898 */ bc1f   .L28E4
/* 289C */ nop
/* 28A0 */ b      .L28E4
/* 28A4 */ or     $a0, $zero, $zero
.L28A8:
/* 28A8 */ sll    $t3, $v1, 16
/* 28AC */ sra    $t4, $t3, 16
/* 28B0 */ slti   $at, $t4, -0xBB7
/* 28B4 */ bnez   $at, .L28E4
/* 28B8 */ slti   $at, $t4, 0xBB8
/* 28BC */ beqz   $at, .L28E4
/* 28C0 */ lw     $t5, 0x44($sp)
/* 28C4 */ lui    $at, 0x43FA
/* 28C8 */ mtc1   $at, $f18
/* 28CC */ lwc1   $f10, 0x2B8($t5)
/* 28D0 */ c.lt.s $f10, $f18
/* 28D4 */ nop
/* 28D8 */ bc1f   .L28E4
/* 28DC */ nop
/* 28E0 */ or     $a0, $zero, $zero
.L28E4:
/* 28E4 */ beqz   $a0, .L28FC
/* 28E8 */ addiu  $at, $zero, 0x1
/* 28EC */ beq    $a0, $at, .L2904
/* 28F0 */ addiu  $t6, $zero, 0x1
/* 28F4 */ b      .L290C
/* 28F8 */ lw     $t7, 0x40($sp)
.L28FC:
/* 28FC */ b      .L29D4
/* 2900 */ addiu  $v0, $zero, 0x8
.L2904:
/* 2904 */ sb     $t6, 0x19($a3)
/* 2908 */ lw     $t7, 0x40($sp)
.L290C:
/* 290C */ lw     $t9, GOT_angleDiff($gp)
/* 2910 */ lh     $t8, 0x36($sp)
/* 2914 */ lh     $a0, 0x0($t7)
/* 2918 */ sw     $a3, 0x38($sp)
/* 291C */ jalr   $t9
/* 2920 */ addu   $a1, $t8, $a2
/* 2924 */ sll    $t1, $v0, 16
/* 2928 */ sll    $v1, $v0, 16
/* 292C */ sra    $t2, $t1, 16
/* 2930 */ sra    $t9, $v1, 16
/* 2934 */ slti   $at, $t2, 0x2329
/* 2938 */ or     $v1, $t9, $zero
/* 293C */ lw     $gp, 0x18($sp)
/* 2940 */ bnez   $at, .L294C
/* 2944 */ lw     $a3, 0x38($sp)
/* 2948 */ addiu  $v1, $zero, 0x2328
.L294C:
/* 294C */ slti   $at, $v1, -0x2328
/* 2950 */ mtc1   $zero, $f4
/* 2954 */ beqz   $at, .L2960
/* 2958 */ nop
/* 295C */ addiu  $v1, $zero, -0x2328
.L2960:
/* 2960 */ blez   $v1, .L2970
/* 2964 */ swc1   $f4, 0x0($a3)
/* 2968 */ b      .L2974
/* 296C */ or     $v0, $v1, $zero
.L2970:
/* 2970 */ negu   $v0, $v1
.L2974:
/* 2974 */ addiu  $t3, $v0, -0x800
/* 2978 */ mtc1   $t3, $f6
/* 297C */ lw     $at, GOT_ro($gp)
/* 2980 */ addiu  $t9, $zero, 0x1
/* 2984 */ cvt.s.w $f8, $f6
/* 2988 */ lwc1   $f16, %lo(ro_38)($at)
/* 298C */ lw     $at, GOT_ro($gp)
/* 2990 */ lwc1   $f18, %lo(ro_3C)($at)
/* 2994 */ mul.s  $f10, $f8, $f16
/* 2998 */ lw     $at, GOT_ro($gp)
/* 299C */ lwc1   $f6, %lo(ro_40)($at)
/* 29A0 */ mul.s  $f4, $f10, $f18
/* 29A4 */ add.s  $f8, $f4, $f6
/* 29A8 */ swc1   $f8, 0x4($a3)
/* 29AC */ lw     $t4, 0x40($sp)
/* 29B0 */ lh     $t5, 0x0($t4)
/* 29B4 */ sh     $t5, 0x10($a3)
/* 29B8 */ lw     $t6, 0x40($sp)
/* 29BC */ lh     $t7, 0x0($t6)
/* 29C0 */ sh     $v1, 0x14($a3)
/* 29C4 */ sb     $t9, 0x1A($a3)
/* 29C8 */ addu   $t8, $t7, $v1
/* 29CC */ sh     $t8, 0x12($a3)
/* 29D0 */ or     $v0, $zero, $zero
.L29D4:
/* 29D4 */ lw     $ra, 0x1C($sp)
/* 29D8 */ addiu  $sp, $sp, 0x40
/* 29DC */ jr     $ra
/* 29E0 */ nop

# state 7: turns the rest of the way and curls up, unless the way is blocked; then state 8
glabel BassaltWeavel_stateCurlUp
/* 29E4 */ lui    $gp, 0x0
/* 29E8 */ ori    $gp, $gp, 0x0
/* 29EC */ nop
/* 29F0 */ addiu  $sp, $sp, -0x48
/* 29F4 */ sw     $s1, 0x18($sp)
/* 29F8 */ or     $s1, $a0, $zero
/* 29FC */ sw     $ra, 0x24($sp)
/* 2A00 */ sw     $gp, 0x20($sp)
/* 2A04 */ sw     $s2, 0x1C($sp)
/* 2A08 */ sw     $s0, 0x14($sp)
/* 2A0C */ sw     $a1, 0x4C($sp)
/* 2A10 */ sw     $a2, 0x50($sp)
/* 2A14 */ lw     $s2, 0xB8($s1)
/* 2A18 */ lw     $t9, GOT_arctan2f($gp)
/* 2A1C */ lwc1   $f18, 0xC($s1)
/* 2A20 */ lwc1   $f16, 0x364($s2)
/* 2A24 */ lwc1   $f10, 0x14($s1)
/* 2A28 */ lwc1   $f8, 0x36C($s2)
/* 2A2C */ sub.s  $f12, $f18, $f16
/* 2A30 */ lw     $s0, 0x3F4($s2)
/* 2A34 */ jalr   $t9
/* 2A38 */ sub.s  $f14, $f10, $f8
/* 2A3C */ lw     $gp, 0x20($sp)
/* 2A40 */ sll    $a1, $v0, 16
/* 2A44 */ sra    $t6, $a1, 16
/* 2A48 */ lw     $t9, GOT_angleDiff($gp)
/* 2A4C */ ori    $at, $zero, 0x8000
/* 2A50 */ addu   $a1, $t6, $at
/* 2A54 */ jalr   $t9
/* 2A58 */ lh     $a0, 0x0($s1)
/* 2A5C */ lw     $t8, 0x4C($sp)
/* 2A60 */ sll    $v1, $v0, 16
/* 2A64 */ sra    $t7, $v1, 16
/* 2A68 */ lb     $t9, 0x273($t8)
/* 2A6C */ or     $v1, $t7, $zero
/* 2A70 */ lw     $gp, 0x20($sp)
/* 2A74 */ beqz   $t9, .L2B40
/* 2A78 */ addiu  $t0, $zero, 0x2
/* 2A7C */ mtc1   $zero, $f16
/* 2A80 */ lw     $at, GOT_ro($gp)
/* 2A84 */ sb     $t0, 0x19($s0)
/* 2A88 */ swc1   $f16, 0x0($s0)
/* 2A8C */ lwc1   $f18, %lo(ro_44)($at)
/* 2A90 */ swc1   $f18, 0x4($s0)
/* 2A94 */ lh     $t1, 0x0($s1)
/* 2A98 */ sh     $t7, 0x14($s0)
/* 2A9C */ sb     $zero, 0x1A($s0)
/* 2AA0 */ sh     $t1, 0x10($s0)
/* 2AA4 */ lh     $t2, 0x10($s0)
/* 2AA8 */ addu   $t3, $t2, $t7
/* 2AAC */ sh     $t3, 0x12($s0)
/* 2AB0 */ lw     $t9, GOT_sinTable($gp)
/* 2AB4 */ lh     $a0, 0x12($s0)
/* 2AB8 */ sh     $t7, 0x38($sp)
/* 2ABC */ jalr   $t9
/* 2AC0 */ nop
/* 2AC4 */ lw     $gp, 0x20($sp)
/* 2AC8 */ swc1   $f0, 0x2C($sp)
/* 2ACC */ lh     $a0, 0x12($s0)
/* 2AD0 */ lw     $t9, GOT_func_800162F4($gp)
/* 2AD4 */ jalr   $t9
/* 2AD8 */ nop
/* 2ADC */ lw     $gp, 0x20($sp)
/* 2AE0 */ lwc1   $f4, 0x2C($sp)
/* 2AE4 */ lwc1   $f8, 0xC($s1)
/* 2AE8 */ lw     $at, GOT_ro($gp)
/* 2AEC */ lwc1   $f18, 0x14($s1)
/* 2AF0 */ lw     $t9, GOT_text($gp)
/* 2AF4 */ lwc1   $f2, %lo(ro_48)($at)
/* 2AF8 */ or     $a0, $s1, $zero
/* 2AFC */ addiu  $t9, $t9, %lo(BassaltWeavel_isWayBlocked)
/* 2B00 */ mul.s  $f6, $f4, $f2
/* 2B04 */ nop
/* 2B08 */ mul.s  $f16, $f0, $f2
/* 2B0C */ add.s  $f10, $f6, $f8
/* 2B10 */ add.s  $f4, $f16, $f18
/* 2B14 */ mfc1   $a1, $f10
/* 2B18 */ mfc1   $a2, $f4
/* 2B1C */ jalr   $t9
/* 2B20 */ nop
/* 2B24 */ lw     $gp, 0x20($sp)
/* 2B28 */ beqz   $v0, .L2B40
/* 2B2C */ lh     $v1, 0x38($sp)
/* 2B30 */ addiu  $t4, $zero, 0x2
/* 2B34 */ sh     $t4, 0x3B6($s2)
/* 2B38 */ b      .L2C48
/* 2B3C */ addiu  $v0, $zero, 0x2
.L2B40:
/* 2B40 */ sh     $v1, 0x14($s0)
/* 2B44 */ lh     $t6, 0x14($s0)
/* 2B48 */ lh     $v0, 0x10($s0)
/* 2B4C */ lwc1   $f10, 0x0($s0)
/* 2B50 */ mtc1   $t6, $f6
/* 2B54 */ mtc1   $v0, $f18
/* 2B58 */ addu   $t5, $v0, $v1
/* 2B5C */ cvt.s.w $f8, $f6
/* 2B60 */ sh     $t5, 0x12($s0)
/* 2B64 */ lui    $at, 0x3F80
/* 2B68 */ or     $v0, $zero, $zero
/* 2B6C */ cvt.s.w $f4, $f18
/* 2B70 */ mul.s  $f16, $f8, $f10
/* 2B74 */ mtc1   $at, $f18
/* 2B78 */ add.s  $f6, $f4, $f16
/* 2B7C */ trunc.w.s $f8, $f6
/* 2B80 */ mfc1   $t8, $f8
/* 2B84 */ nop
/* 2B88 */ sh     $t8, 0x0($s1)
/* 2B8C */ lwc1   $f10, 0x0($s0)
/* 2B90 */ c.le.s $f18, $f10
/* 2B94 */ nop
/* 2B98 */ bc1f   .L2C48
/* 2B9C */ nop
/* 2BA0 */ lw     $t9, GOT_sinTable($gp)
/* 2BA4 */ lh     $a0, 0x0($s1)
/* 2BA8 */ jalr   $t9
/* 2BAC */ nop
/* 2BB0 */ lw     $gp, 0x20($sp)
/* 2BB4 */ swc1   $f0, 0x2C($sp)
/* 2BB8 */ lh     $a0, 0x0($s1)
/* 2BBC */ lw     $t9, GOT_func_800162F4($gp)
/* 2BC0 */ jalr   $t9
/* 2BC4 */ nop
/* 2BC8 */ lui    $at, 0x4110
/* 2BCC */ mtc1   $at, $f2
/* 2BD0 */ lwc1   $f4, 0x2C($sp)
/* 2BD4 */ lui    $at, 0x40E0
/* 2BD8 */ mtc1   $at, $f12
/* 2BDC */ mul.s  $f16, $f4, $f2
/* 2BE0 */ lui    $at, 0x3F00
/* 2BE4 */ mtc1   $at, $f14
/* 2BE8 */ lw     $gp, 0x20($sp)
/* 2BEC */ or     $a0, $s1, $zero
/* 2BF0 */ addiu  $a2, $zero, 0x0
/* 2BF4 */ lw     $t9, GOT_objMove($gp)
/* 2BF8 */ mul.s  $f6, $f16, $f12
/* 2BFC */ nop
/* 2C00 */ mul.s  $f8, $f6, $f14
/* 2C04 */ nop
/* 2C08 */ mul.s  $f10, $f0, $f2
/* 2C0C */ mfc1   $a1, $f8
/* 2C10 */ mul.s  $f18, $f10, $f12
/* 2C14 */ nop
/* 2C18 */ mul.s  $f4, $f18, $f14
/* 2C1C */ mfc1   $a3, $f4
/* 2C20 */ jalr   $t9
/* 2C24 */ nop
/* 2C28 */ mtc1   $zero, $f16
/* 2C2C */ mtc1   $zero, $f6
/* 2C30 */ lw     $gp, 0x20($sp)
/* 2C34 */ sb     $zero, 0x19($s0)
/* 2C38 */ addiu  $v0, $zero, 0x9
/* 2C3C */ swc1   $f16, 0x0($s0)
/* 2C40 */ b      .L2C48
/* 2C44 */ swc1   $f6, 0x4($s0)
.L2C48:
/* 2C48 */ lw     $ra, 0x24($sp)
/* 2C4C */ lw     $s0, 0x14($sp)
/* 2C50 */ lw     $s1, 0x18($sp)
/* 2C54 */ lw     $s2, 0x1C($sp)
/* 2C58 */ jr     $ra
/* 2C5C */ addiu  $sp, $sp, 0x48

# state 8: rolls on turn by turn until the enemy is no longer ahead, then state 9; blocked: state 1
glabel BassaltWeavel_stateRoll
/* 2C60 */ lui    $gp, 0x0
/* 2C64 */ ori    $gp, $gp, 0x0
/* 2C68 */ nop
/* 2C6C */ addiu  $sp, $sp, -0x48
/* 2C70 */ sw     $s0, 0x18($sp)
/* 2C74 */ or     $s0, $a0, $zero
/* 2C78 */ sw     $ra, 0x24($sp)
/* 2C7C */ sw     $gp, 0x20($sp)
/* 2C80 */ sw     $s1, 0x1C($sp)
/* 2C84 */ sw     $a2, 0x50($sp)
/* 2C88 */ lb     $t6, 0x273($a1)
/* 2C8C */ lw     $v0, 0xB8($s0)
/* 2C90 */ addiu  $t7, $zero, 0x3
/* 2C94 */ beqz   $t6, .L2CCC
/* 2C98 */ lw     $s1, 0x3F4($v0)
/* 2C9C */ mtc1   $zero, $f4
/* 2CA0 */ lw     $at, GOT_ro($gp)
/* 2CA4 */ sb     $t7, 0x19($s1)
/* 2CA8 */ swc1   $f4, 0x0($s1)
/* 2CAC */ lwc1   $f6, %lo(ro_4C)($at)
/* 2CB0 */ swc1   $f6, 0x4($s1)
/* 2CB4 */ lh     $t8, 0x0($s0)
/* 2CB8 */ sh     $t8, 0x10($s1)
/* 2CBC */ lh     $t9, 0x0($s0)
/* 2CC0 */ sh     $zero, 0x14($s1)
/* 2CC4 */ sb     $zero, 0x1A($s1)
/* 2CC8 */ sh     $t9, 0x12($s1)
.L2CCC:
/* 2CCC */ lui    $at, 0x3F80
/* 2CD0 */ mtc1   $at, $f10
/* 2CD4 */ lwc1   $f8, 0x0($s1)
/* 2CD8 */ c.le.s $f10, $f8
/* 2CDC */ nop
/* 2CE0 */ bc1fl  .L2E78
/* 2CE4 */ or     $v0, $zero, $zero
/* 2CE8 */ lw     $t9, GOT_sinTable($gp)
/* 2CEC */ lh     $a0, 0x0($s0)
/* 2CF0 */ sw     $v0, 0x44($sp)
/* 2CF4 */ jalr   $t9
/* 2CF8 */ nop
/* 2CFC */ lw     $gp, 0x20($sp)
/* 2D00 */ swc1   $f0, 0x2C($sp)
/* 2D04 */ lh     $a0, 0x0($s0)
/* 2D08 */ lw     $t9, GOT_func_800162F4($gp)
/* 2D0C */ jalr   $t9
/* 2D10 */ nop
/* 2D14 */ lw     $gp, 0x20($sp)
/* 2D18 */ lwc1   $f16, 0x2C($sp)
/* 2D1C */ or     $a0, $s0, $zero
/* 2D20 */ lw     $at, GOT_ro($gp)
/* 2D24 */ lw     $t9, GOT_objMove($gp)
/* 2D28 */ addiu  $a2, $zero, 0x0
/* 2D2C */ lwc1   $f2, %lo(ro_50)($at)
/* 2D30 */ mul.s  $f18, $f16, $f2
/* 2D34 */ nop
/* 2D38 */ mul.s  $f4, $f0, $f2
/* 2D3C */ mfc1   $a1, $f18
/* 2D40 */ mfc1   $a3, $f4
/* 2D44 */ jalr   $t9
/* 2D48 */ nop
/* 2D4C */ lw     $gp, 0x20($sp)
/* 2D50 */ lw     $v1, 0x44($sp)
/* 2D54 */ lwc1   $f18, 0xC($s0)
/* 2D58 */ lw     $t9, GOT_arctan2f($gp)
/* 2D5C */ lwc1   $f16, 0x364($v1)
/* 2D60 */ lwc1   $f10, 0x14($s0)
/* 2D64 */ lwc1   $f8, 0x36C($v1)
/* 2D68 */ sub.s  $f12, $f18, $f16
/* 2D6C */ addiu  $v1, $v1, 0x34C
/* 2D70 */ jalr   $t9
/* 2D74 */ sub.s  $f14, $f10, $f8
/* 2D78 */ lw     $gp, 0x20($sp)
/* 2D7C */ sll    $a1, $v0, 16
/* 2D80 */ sra    $t0, $a1, 16
/* 2D84 */ lw     $t9, GOT_angleDiff($gp)
/* 2D88 */ ori    $at, $zero, 0x8000
/* 2D8C */ addu   $a1, $t0, $at
/* 2D90 */ jalr   $t9
/* 2D94 */ lh     $a0, 0x0($s0)
/* 2D98 */ sll    $v1, $v0, 16
/* 2D9C */ sra    $t1, $v1, 16
/* 2DA0 */ slti   $at, $t1, -0xBB8
/* 2DA4 */ bnez   $at, .L2DB8
/* 2DA8 */ lw     $gp, 0x20($sp)
/* 2DAC */ slti   $at, $t1, 0xBB9
/* 2DB0 */ bnez   $at, .L2DD4
/* 2DB4 */ nop
.L2DB8:
/* 2DB8 */ mtc1   $zero, $f18
/* 2DBC */ mtc1   $zero, $f4
/* 2DC0 */ sb     $zero, 0x19($s1)
/* 2DC4 */ addiu  $v0, $zero, 0xA
/* 2DC8 */ swc1   $f18, 0x0($s1)
/* 2DCC */ b      .L2E78
/* 2DD0 */ swc1   $f4, 0x4($s1)
.L2DD4:
/* 2DD4 */ lw     $t9, GOT_sinTable($gp)
/* 2DD8 */ lh     $a0, 0x0($s0)
/* 2DDC */ jalr   $t9
/* 2DE0 */ nop
/* 2DE4 */ lw     $gp, 0x20($sp)
/* 2DE8 */ swc1   $f0, 0x2C($sp)
/* 2DEC */ lh     $a0, 0x0($s0)
/* 2DF0 */ lw     $t9, GOT_func_800162F4($gp)
/* 2DF4 */ jalr   $t9
/* 2DF8 */ nop
/* 2DFC */ lw     $gp, 0x20($sp)
/* 2E00 */ lwc1   $f6, 0x2C($sp)
/* 2E04 */ lwc1   $f10, 0xC($s0)
/* 2E08 */ lw     $at, GOT_ro($gp)
/* 2E0C */ lwc1   $f4, 0x14($s0)
/* 2E10 */ lw     $t9, GOT_text($gp)
/* 2E14 */ lwc1   $f2, %lo(ro_54)($at)
/* 2E18 */ or     $a0, $s0, $zero
/* 2E1C */ addiu  $t9, $t9, %lo(BassaltWeavel_isWayBlocked)
/* 2E20 */ mul.s  $f8, $f6, $f2
/* 2E24 */ nop
/* 2E28 */ mul.s  $f18, $f0, $f2
/* 2E2C */ add.s  $f16, $f8, $f10
/* 2E30 */ add.s  $f6, $f18, $f4
/* 2E34 */ mfc1   $a1, $f16
/* 2E38 */ mfc1   $a2, $f6
/* 2E3C */ jalr   $t9
/* 2E40 */ nop
/* 2E44 */ beqz   $v0, .L2E60
/* 2E48 */ lw     $gp, 0x20($sp)
/* 2E4C */ lw     $t3, 0x44($sp)
/* 2E50 */ addiu  $t2, $zero, 0x2
/* 2E54 */ addiu  $v0, $zero, 0x2
/* 2E58 */ b      .L2E78
/* 2E5C */ sh     $t2, 0x3B6($t3)
.L2E60:
/* 2E60 */ lui    $at, 0x3F80
/* 2E64 */ mtc1   $at, $f10
/* 2E68 */ lwc1   $f8, 0x0($s1)
/* 2E6C */ sub.s  $f16, $f8, $f10
/* 2E70 */ swc1   $f16, 0x0($s1)
/* 2E74 */ or     $v0, $zero, $zero
.L2E78:
/* 2E78 */ lw     $ra, 0x24($sp)
/* 2E7C */ lw     $s0, 0x18($sp)
/* 2E80 */ lw     $s1, 0x1C($sp)
/* 2E84 */ jr     $ra
/* 2E88 */ addiu  $sp, $sp, 0x48

# state 9: uncurls, then aims again in state 6
glabel BassaltWeavel_stateUncurl
/* 2E8C */ lui    $gp, 0x0
/* 2E90 */ ori    $gp, $gp, 0x0
/* 2E94 */ nop
/* 2E98 */ addiu  $sp, $sp, -0x30
/* 2E9C */ sw     $s0, 0x14($sp)
/* 2EA0 */ or     $s0, $a0, $zero
/* 2EA4 */ sw     $ra, 0x1C($sp)
/* 2EA8 */ sw     $gp, 0x18($sp)
/* 2EAC */ sw     $a2, 0x38($sp)
/* 2EB0 */ lb     $t6, 0x273($a1)
/* 2EB4 */ lw     $v0, 0xB8($s0)
/* 2EB8 */ addiu  $t7, $zero, 0x4
/* 2EBC */ beqz   $t6, .L2EF4
/* 2EC0 */ lw     $v1, 0x3F4($v0)
/* 2EC4 */ mtc1   $zero, $f4
/* 2EC8 */ lw     $at, GOT_ro($gp)
/* 2ECC */ sb     $t7, 0x19($v1)
/* 2ED0 */ swc1   $f4, 0x0($v1)
/* 2ED4 */ lwc1   $f6, %lo(ro_58)($at)
/* 2ED8 */ swc1   $f6, 0x4($v1)
/* 2EDC */ lh     $t8, 0x0($s0)
/* 2EE0 */ sh     $t8, 0x10($v1)
/* 2EE4 */ lh     $t9, 0x0($s0)
/* 2EE8 */ sh     $zero, 0x14($v1)
/* 2EEC */ sb     $zero, 0x1A($v1)
/* 2EF0 */ sh     $t9, 0x12($v1)
.L2EF4:
/* 2EF4 */ lui    $at, 0x3F80
/* 2EF8 */ mtc1   $at, $f10
/* 2EFC */ lwc1   $f8, 0x0($v1)
/* 2F00 */ or     $v0, $zero, $zero
/* 2F04 */ c.le.s $f10, $f8
/* 2F08 */ nop
/* 2F0C */ bc1f   .L2FC4
/* 2F10 */ nop
/* 2F14 */ lw     $t9, GOT_sinTable($gp)
/* 2F18 */ lh     $a0, 0x0($s0)
/* 2F1C */ sw     $v1, 0x28($sp)
/* 2F20 */ jalr   $t9
/* 2F24 */ nop
/* 2F28 */ lw     $gp, 0x18($sp)
/* 2F2C */ swc1   $f0, 0x20($sp)
/* 2F30 */ lh     $a0, 0x0($s0)
/* 2F34 */ lw     $t9, GOT_func_800162F4($gp)
/* 2F38 */ jalr   $t9
/* 2F3C */ nop
/* 2F40 */ lui    $at, 0x4110
/* 2F44 */ mtc1   $at, $f2
/* 2F48 */ lwc1   $f16, 0x20($sp)
/* 2F4C */ lui    $at, 0x40E0
/* 2F50 */ mtc1   $at, $f12
/* 2F54 */ mul.s  $f18, $f16, $f2
/* 2F58 */ lui    $at, 0x3F00
/* 2F5C */ mtc1   $at, $f14
/* 2F60 */ lw     $gp, 0x18($sp)
/* 2F64 */ or     $a0, $s0, $zero
/* 2F68 */ addiu  $a2, $zero, 0x0
/* 2F6C */ lw     $t9, GOT_objMove($gp)
/* 2F70 */ mul.s  $f4, $f18, $f12
/* 2F74 */ nop
/* 2F78 */ mul.s  $f6, $f4, $f14
/* 2F7C */ nop
/* 2F80 */ mul.s  $f8, $f0, $f2
/* 2F84 */ mfc1   $a1, $f6
/* 2F88 */ mul.s  $f10, $f8, $f12
/* 2F8C */ nop
/* 2F90 */ mul.s  $f16, $f10, $f14
/* 2F94 */ mfc1   $a3, $f16
/* 2F98 */ jalr   $t9
/* 2F9C */ nop
/* 2FA0 */ lw     $v1, 0x28($sp)
/* 2FA4 */ mtc1   $zero, $f18
/* 2FA8 */ mtc1   $zero, $f4
/* 2FAC */ lw     $gp, 0x18($sp)
/* 2FB0 */ addiu  $v0, $zero, 0x7
/* 2FB4 */ sb     $zero, 0x19($v1)
/* 2FB8 */ swc1   $f18, 0x0($v1)
/* 2FBC */ b      .L2FC4
/* 2FC0 */ swc1   $f4, 0x4($v1)
.L2FC4:
/* 2FC4 */ lw     $ra, 0x1C($sp)
/* 2FC8 */ lw     $s0, 0x14($sp)
/* 2FCC */ addiu  $sp, $sp, 0x30
/* 2FD0 */ jr     $ra
/* 2FD4 */ nop
/* 2FD8 */ nop
/* 2FDC */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x429721FB  # 75.5664f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0x3DCCCCCD  # 0.1f
ro_10:
    .word 0x3DCCCCCD  # 0.1f
ro_14:
    .word 0x3C23D70A  # 0.01f
ro_18:
    .word 0x3D23D70A  # 0.04f
ro_1C:
    .word 0x3C23D70A  # 0.01f
ro_20:
    .word 0x3CF5C28F  # 0.03f
ro_24:
    .word 0x3C23D70A  # 0.01f
ro_28:
    .word 0x3D23D70A  # 0.04f
ro_2C:
    .word 0x38088889  # 3.25521e-05f
ro_30:
    .word 0x3CA3D70A  # 0.02f
ro_34:
    .word 0x3D23D70A  # 0.04f
ro_38:
    .word 0x38088889  # 3.25521e-05f
ro_3C:
    .word 0x3CA3D70A  # 0.02f
ro_40:
    .word 0x3D23D70A  # 0.04f
ro_44:
    .word 0x3D4CCCCD  # 0.05f
ro_48:
    .word 0x430A90FE  # 138.566f
ro_4C:
    .word 0x3CF5C28F  # 0.03f
ro_50:
    .word 0x429721FB  # 75.5664f
ro_54:
    .word 0x42D621FB  # 107.066f
ro_58:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000

dll_data
data_0:
    .word 0x06050403
    .word 0x02010000
data_8:
    .word 0x02060167
    .word 0x01650206

dll_bss
bss_0: .space 0x8
bss_8: .space 0x28
bss_30: .space 0x90
bss_C0: .space 0x18
bss_D8: .space 0x8
bss_E0: .space 0x4
bss_E4: .space 0x4
bss_E8: .space 0x4
bss_EC: .space 0x4
bss_F0: .space 0x20
