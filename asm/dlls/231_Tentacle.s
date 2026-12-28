# DLL 231 (id 0x8016): Tentacle (objects: Tentacle)
# text 0x28D0, rodata 0xA0, data 0x30, bss 0x140
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Tentacle_ctor
dll_dtor   Tentacle_dtor
dll_export Tentacle_setup  # 0
dll_export Tentacle_control  # 1
dll_export Tentacle_update  # 2
dll_export Tentacle_print  # 3
dll_export Tentacle_free  # 4
dll_export Tentacle_getModelFlags  # 5
dll_export Tentacle_getStateSize  # 6
dll_header_end

dll_got
got_import texFree, 0x10
got_import func_8003CD7C, 0x14
got_import gDLL_baddiecontrol, 0x18
got_import bzero, 0x1C
got_import mathRnd, 0x20
got_import objSetAnim, 0x24
got_import func_800267A4, 0x28
got_import modelSetMorph, 0x2C
got_import modelSetMorphAmount, 0x30
got_import angleDiff, 0x34
got_import sinTable, 0x38
got_import func_800162F4, 0x3C
got_import objGetPlayer, 0x40
got_import D_8008C950, 0x44
got_import arctan2f, 0x48
got_import bcopy, 0x4C
got_import objSendMessage, 0x50
got_import gDLL_animseq, 0x54
got_import objAddContactCallback, 0x58
got_import D_8008C958, 0x5C
got_import gDLL_amsfx, 0x60
got_import sqrtf, 0x64
got_import gDLL_partfx, 0x68
got_import gDLL_objfsa, 0x6C
got_import func_800038CC, 0x70
got_import D_80092A70, 0x74
got_import D_80092A74, 0x78
got_import mtxfTransformPoint, 0x7C
got_import camGetPointOnScreen, 0x80
got_import arctan2Table, 0x84
got_import func_800038BC, 0x88
got_import camGetDepth, 0x8C
got_import texSetup, 0x90
got_import objDrawModel, 0x94
got_import objRemoveFromGroup, 0x98
got_import objDelete, 0x9C
got_import objHitsOn, 0xA0
got_import objSetAttack, 0xA4
got_import hitAddExtraObject, 0xA8
dll_gp_relocs
    .word Tentacle_initStates
    .word Tentacle_ctor
    .word Tentacle_dtor
    .word Tentacle_setup
    .word Tentacle_easeAngle
    .word Tentacle_poseIdle
    .word Tentacle_poseAttack
    .word Tentacle_blendPose
    .word Tentacle_updateArms
    .word Tentacle_touchPlayer
    .word Tentacle_control
    .word Tentacle_drawSegment
    .word Tentacle_drawArms
    .word Tentacle_print
    .word Tentacle_free
    .word Tentacle_moveStateActive
    .word Tentacle_stateStart
    .word Tentacle_stateWait
    .word Tentacle_stateAttack
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 1 move state and 3 logic states
glabel Tentacle_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $v0, $v0, %lo(bss_8)
/* 0014 */ lw     $t6, GOT_text($gp)
/* 0018 */ lw     $at, GOT_bss($gp)
/* 001C */ lw     $t7, GOT_text($gp)
/* 0020 */ lw     $t8, GOT_text($gp)
/* 0024 */ lw     $t9, GOT_text($gp)
/* 0028 */ addiu  $t6, $t6, %lo(Tentacle_moveStateActive)
/* 002C */ sw     $t6, %lo(bss_0)($at)
/* 0030 */ addiu  $t7, $t7, %lo(Tentacle_stateStart)
/* 0034 */ addiu  $t8, $t8, %lo(Tentacle_stateWait)
/* 0038 */ addiu  $t9, $t9, %lo(Tentacle_stateAttack)
/* 003C */ sw     $t7, 0x0($v0)
/* 0040 */ sw     $t8, 0x4($v0)
/* 0044 */ sw     $t9, 0x8($v0)
/* 0048 */ jr     $ra
/* 004C */ nop

glabel Tentacle_ctor
/* 0050 */ lui    $gp, 0x0
/* 0054 */ ori    $gp, $gp, 0x0
/* 0058 */ nop
/* 005C */ addiu  $sp, $sp, -0x20
/* 0060 */ sw     $ra, 0x1C($sp)
/* 0064 */ sw     $gp, 0x18($sp)
/* 0068 */ sw     $a0, 0x20($sp)
/* 006C */ lw     $t9, GOT_text($gp)
/* 0070 */ addiu  $t9, $t9, %lo(Tentacle_initStates)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $ra, 0x1C($sp)
/* 0084 */ addiu  $sp, $sp, 0x20
/* 0088 */ jr     $ra
/* 008C */ nop

glabel Tentacle_dtor
/* 0090 */ lui    $gp, 0x0
/* 0094 */ ori    $gp, $gp, 0x0
/* 0098 */ nop
/* 009C */ addiu  $sp, $sp, -0x20
/* 00A0 */ sw     $ra, 0x1C($sp)
/* 00A4 */ sw     $gp, 0x18($sp)
/* 00A8 */ sw     $a0, 0x20($sp)
/* 00AC */ lw     $a0, GOT_data($gp)
/* 00B0 */ lw     $a0, %lo(data_10)($a0)
/* 00B4 */ beql   $a0, $zero, .LD0
/* 00B8 */ lw     $ra, 0x1C($sp)
/* 00BC */ lw     $t9, GOT_texFree($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ lw     $ra, 0x1C($sp)
.LD0:
/* 00D0 */ addiu  $sp, $sp, 0x20
/* 00D4 */ jr     $ra
/* 00D8 */ nop

# export 0
glabel Tentacle_setup
/* 00DC */ lui    $gp, 0x0
/* 00E0 */ ori    $gp, $gp, 0x0
/* 00E4 */ nop
/* 00E8 */ addiu  $sp, $sp, -0x58
/* 00EC */ sw     $s2, 0x38($sp)
/* 00F0 */ sw     $s0, 0x30($sp)
/* 00F4 */ or     $s0, $a0, $zero
/* 00F8 */ or     $s2, $a2, $zero
/* 00FC */ sw     $ra, 0x44($sp)
/* 0100 */ sw     $gp, 0x40($sp)
/* 0104 */ sw     $s3, 0x3C($sp)
/* 0108 */ sw     $s1, 0x34($sp)
/* 010C */ sdc1   $f20, 0x28($sp)
/* 0110 */ sw     $a1, 0x5C($sp)
/* 0114 */ lw     $t6, GOT_data($gp)
/* 0118 */ lw     $s3, 0xB8($s0)
/* 011C */ addiu  $s1, $zero, 0x2
/* 0120 */ lw     $t6, %lo(data_10)($t6)
/* 0124 */ bnez   $t6, .L148
/* 0128 */ nop
/* 012C */ lw     $t9, GOT_func_8003CD7C($gp)
/* 0130 */ addiu  $a0, $zero, 0x463
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x40($sp)
/* 0140 */ lw     $at, GOT_data($gp)
/* 0144 */ sw     $v0, %lo(data_10)($at)
.L148:
/* 0148 */ beqz   $s2, .L154
/* 014C */ addiu  $t7, $zero, 0x3
/* 0150 */ addiu  $s1, $zero, 0x3
.L154:
/* 0154 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0158 */ lui    $at, 0x41A0
/* 015C */ mtc1   $at, $f4
/* 0160 */ lw     $t9, 0x0($t9)
/* 0164 */ addiu  $t8, $zero, 0x100
/* 0168 */ sw     $t8, 0x14($sp)
/* 016C */ sw     $t7, 0x10($sp)
/* 0170 */ sw     $s1, 0x18($sp)
/* 0174 */ swc1   $f4, 0x1C($sp)
/* 0178 */ lw     $t0, 0x0($t9)
/* 017C */ or     $a0, $s0, $zero
/* 0180 */ lw     $a1, 0x5C($sp)
/* 0184 */ lw     $t9, 0x58($t0)  # gDLL_baddiecontrol[21]
/* 0188 */ or     $a2, $s3, $zero
/* 018C */ addiu  $a3, $zero, 0x1
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $gp, 0x40($sp)
/* 019C */ lw     $a0, 0x3F4($s3)
/* 01A0 */ addiu  $a1, $zero, 0x48C
/* 01A4 */ lw     $t9, GOT_bzero($gp)
/* 01A8 */ sw     $a0, 0x4C($sp)
/* 01AC */ jalr   $t9
/* 01B0 */ nop
/* 01B4 */ lw     $a0, 0x4C($sp)
/* 01B8 */ lw     $v1, 0x5C($sp)
/* 01BC */ lw     $gp, 0x40($sp)
/* 01C0 */ addiu  $t1, $zero, 0x2EE
/* 01C4 */ addiu  $t2, $zero, 0x1
/* 01C8 */ sh     $t1, 0x46C($a0)
/* 01CC */ sh     $zero, 0x46E($a0)
/* 01D0 */ sh     $zero, 0x470($a0)
/* 01D4 */ sh     $zero, 0x472($a0)
/* 01D8 */ sb     $t2, 0x476($a0)
/* 01DC */ lb     $v0, 0x27($v1)
/* 01E0 */ lui    $at, 0x3F80
/* 01E4 */ addiu  $s2, $zero, 0x2
/* 01E8 */ bgtz   $v0, .L1FC
/* 01EC */ or     $s1, $a0, $zero
/* 01F0 */ addiu  $t3, $zero, 0x1
/* 01F4 */ sb     $t3, 0x27($v1)
/* 01F8 */ lb     $v0, 0x27($v1)
.L1FC:
/* 01FC */ mtc1   $v0, $f6
/* 0200 */ mtc1   $at, $f12
/* 0204 */ lw     $at, GOT_ro($gp)
/* 0208 */ cvt.s.w $f8, $f6
/* 020C */ lwc1   $f10, %lo(ro_78)($at)
/* 0210 */ lw     $at, GOT_ro($gp)
/* 0214 */ mul.s  $f16, $f8, $f10
/* 0218 */ swc1   $f16, 0x47C($a0)
/* 021C */ lwc1   $f2, 0x47C($a0)
/* 0220 */ lwc1   $f18, %lo(ro_7C)($at)
/* 0224 */ lui    $at, 0x43FA
/* 0228 */ div.s  $f4, $f12, $f2
/* 022C */ mul.s  $f0, $f2, $f18
/* 0230 */ swc1   $f0, 0x484($a0)
/* 0234 */ div.s  $f6, $f12, $f0
/* 0238 */ swc1   $f4, 0x480($a0)
/* 023C */ swc1   $f6, 0x488($a0)
/* 0240 */ swc1   $f0, 0x8($s0)
/* 0244 */ lbu    $t4, 0x2B($v1)
/* 0248 */ andi   $t5, $t4, 0x1
/* 024C */ bnel   $t5, $zero, .L264
/* 0250 */ lb     $t9, 0x28($v1)
/* 0254 */ lbu    $t7, 0x477($a0)
/* 0258 */ ori    $t8, $t7, 0x40
/* 025C */ sb     $t8, 0x477($a0)
/* 0260 */ lb     $t9, 0x28($v1)
.L264:
/* 0264 */ lbu    $t3, 0x478($a0)
/* 0268 */ mtc1   $at, $f0
/* 026C */ sll    $t2, $t9, 1
/* 0270 */ andi   $t4, $t3, 0xFF01
/* 0274 */ or     $t5, $t2, $t4
/* 0278 */ sb     $t5, 0x478($a0)
/* 027C */ lw     $t6, 0x54($s0)
/* 0280 */ lui    $at, 0x4348
/* 0284 */ mtc1   $at, $f8
/* 0288 */ swc1   $f0, 0x2C($t6)
/* 028C */ lw     $t7, 0x54($s0)
/* 0290 */ lui    $at, 0x4170
/* 0294 */ mtc1   $at, $f20
/* 0298 */ swc1   $f0, 0x30($t7)
/* 029C */ sw     $zero, 0xBC($s0)
/* 02A0 */ swc1   $f8, 0xA8($s0)
.L2A4:
/* 02A4 */ sw     $zero, 0xF0($s1)
/* 02A8 */ lw     $t9, GOT_mathRnd($gp)
/* 02AC */ or     $a0, $zero, $zero
/* 02B0 */ ori    $a1, $zero, 0xFFFF
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x40($sp)
/* 02C0 */ sh     $v0, 0xF4($s1)
/* 02C4 */ addiu  $a0, $zero, 0x1C2
/* 02C8 */ lw     $t9, GOT_mathRnd($gp)
/* 02CC */ addiu  $a1, $zero, 0x3E8
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $gp, 0x40($sp)
/* 02DC */ sh     $v0, 0xF6($s1)
/* 02E0 */ sh     $zero, 0xF8($s1)
/* 02E4 */ sh     $zero, 0xFA($s1)
/* 02E8 */ sh     $zero, 0xFC($s1)
/* 02EC */ addiu  $a0, $zero, 0xE
/* 02F0 */ addiu  $v1, $s1, 0xE0
.L2F4:
/* 02F4 */ lwc1   $f10, 0xC($s0)
/* 02F8 */ or     $v0, $a0, $zero
/* 02FC */ addiu  $v1, $v1, -0x10
/* 0300 */ swc1   $f10, 0x10($v1)
/* 0304 */ lwc1   $f16, 0x10($s0)
/* 0308 */ add.s  $f18, $f16, $f20
/* 030C */ swc1   $f18, 0x14($v1)
/* 0310 */ lwc1   $f4, 0x14($s0)
/* 0314 */ swc1   $f4, 0x18($v1)
/* 0318 */ bnez   $a0, .L2F4
/* 031C */ addiu  $a0, $a0, -0x1
/* 0320 */ or     $v0, $s2, $zero
/* 0324 */ addiu  $s1, $s1, 0x100
/* 0328 */ bnez   $s2, .L2A4
/* 032C */ addiu  $s2, $s2, -0x1
/* 0330 */ mtc1   $zero, $f20
/* 0334 */ lw     $t9, GOT_objSetAnim($gp)
/* 0338 */ or     $a0, $s0, $zero
/* 033C */ mfc1   $a2, $f20
/* 0340 */ or     $a1, $zero, $zero
/* 0344 */ jalr   $t9
/* 0348 */ or     $a3, $zero, $zero
/* 034C */ lw     $gp, 0x40($sp)
/* 0350 */ sh     $zero, 0x26C($s3)
/* 0354 */ sh     $zero, 0x268($s3)
/* 0358 */ sh     $zero, 0x3B6($s3)
/* 035C */ sb     $zero, 0x3B4($s3)
/* 0360 */ sb     $zero, 0x25B($s3)
/* 0364 */ lw     $t9, GOT_func_800267A4($gp)
/* 0368 */ or     $a0, $s0, $zero
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $t8, 0x54($s0)
/* 0378 */ lw     $gp, 0x40($sp)
/* 037C */ sb     $zero, 0xAD($s0)
/* 0380 */ sb     $zero, 0xA0($t8)
/* 0384 */ lb     $t9, 0xAD($s0)
/* 0388 */ lw     $t0, 0x7C($s0)
/* 038C */ mfc1   $a3, $f20
/* 0390 */ sll    $t1, $t9, 2
/* 0394 */ lw     $t9, GOT_modelSetMorph($gp)
/* 0398 */ addu   $t3, $t0, $t1
/* 039C */ lw     $s1, 0x0($t3)
/* 03A0 */ sw     $zero, 0x14($sp)
/* 03A4 */ sw     $zero, 0x10($sp)
/* 03A8 */ or     $a1, $zero, $zero
/* 03AC */ addiu  $a2, $zero, 0x1
/* 03B0 */ jalr   $t9
/* 03B4 */ or     $a0, $s1, $zero
/* 03B8 */ lw     $gp, 0x40($sp)
/* 03BC */ mfc1   $a2, $f20
/* 03C0 */ or     $a0, $s1, $zero
/* 03C4 */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 03C8 */ or     $a1, $zero, $zero
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ lw     $gp, 0x40($sp)
/* 03D8 */ lw     $ra, 0x44($sp)
/* 03DC */ ldc1   $f20, 0x28($sp)
/* 03E0 */ lw     $s0, 0x30($sp)
/* 03E4 */ lw     $s1, 0x34($sp)
/* 03E8 */ lw     $s2, 0x38($sp)
/* 03EC */ lw     $s3, 0x3C($sp)
/* 03F0 */ jr     $ra
/* 03F4 */ addiu  $sp, $sp, 0x58

# angle between two angles on a cosine curve
glabel Tentacle_easeAngle
/* 03F8 */ lui    $gp, 0x0
/* 03FC */ ori    $gp, $gp, 0x0
/* 0400 */ nop
/* 0404 */ addiu  $sp, $sp, -0x28
/* 0408 */ sw     $a1, 0x2C($sp)
/* 040C */ sll    $t6, $a1, 16
/* 0410 */ sra    $a1, $t6, 16
/* 0414 */ sw     $ra, 0x1C($sp)
/* 0418 */ sw     $gp, 0x18($sp)
/* 041C */ sw     $a0, 0x28($sp)
/* 0420 */ sw     $a2, 0x30($sp)
/* 0424 */ lw     $t9, GOT_angleDiff($gp)
/* 0428 */ lh     $a0, 0x2A($sp)
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ lw     $gp, 0x18($sp)
/* 0438 */ lhu    $a0, 0x32($sp)
/* 043C */ ori    $at, $zero, 0xC000
/* 0440 */ lw     $t9, GOT_sinTable($gp)
/* 0444 */ sra    $t8, $a0, 1
/* 0448 */ sh     $v0, 0x26($sp)
/* 044C */ jalr   $t9
/* 0450 */ addu   $a0, $t8, $at
/* 0454 */ lui    $at, 0x3F80
/* 0458 */ mtc1   $at, $f4
/* 045C */ lh     $t9, 0x26($sp)
/* 0460 */ lui    $at, 0x3F00
/* 0464 */ add.s  $f6, $f0, $f4
/* 0468 */ mtc1   $at, $f8
/* 046C */ mtc1   $t9, $f16
/* 0470 */ lh     $t0, 0x2A($sp)
/* 0474 */ mul.s  $f10, $f6, $f8
/* 0478 */ lw     $gp, 0x18($sp)
/* 047C */ mtc1   $t0, $f6
/* 0480 */ lw     $ra, 0x1C($sp)
/* 0484 */ cvt.s.w $f18, $f16
/* 0488 */ cvt.s.w $f8, $f6
/* 048C */ mul.s  $f4, $f10, $f18
/* 0490 */ add.s  $f0, $f4, $f8
/* 0494 */ jr     $ra
/* 0498 */ addiu  $sp, $sp, 0x28

# places the 15 points of one arm: slow swaying
glabel Tentacle_poseIdle
/* 049C */ lui    $gp, 0x0
/* 04A0 */ ori    $gp, $gp, 0x0
/* 04A4 */ nop
/* 04A8 */ addiu  $sp, $sp, -0xB8
/* 04AC */ sw     $s4, 0x54($sp)
/* 04B0 */ sw     $s2, 0x4C($sp)
/* 04B4 */ or     $s2, $a1, $zero
/* 04B8 */ or     $s4, $a0, $zero
/* 04BC */ sw     $ra, 0x6C($sp)
/* 04C0 */ sw     $fp, 0x68($sp)
/* 04C4 */ sw     $gp, 0x64($sp)
/* 04C8 */ sw     $s7, 0x60($sp)
/* 04CC */ sw     $s6, 0x5C($sp)
/* 04D0 */ sw     $s5, 0x58($sp)
/* 04D4 */ sw     $s3, 0x50($sp)
/* 04D8 */ sw     $s1, 0x48($sp)
/* 04DC */ sw     $s0, 0x44($sp)
/* 04E0 */ sdc1   $f30, 0x38($sp)
/* 04E4 */ sdc1   $f28, 0x30($sp)
/* 04E8 */ sdc1   $f26, 0x28($sp)
/* 04EC */ sdc1   $f24, 0x20($sp)
/* 04F0 */ sdc1   $f22, 0x18($sp)
/* 04F4 */ sdc1   $f20, 0x10($sp)
/* 04F8 */ lw     $v0, 0xB8($s4)
/* 04FC */ addiu  $at, $zero, 0x5555
/* 0500 */ addiu  $t6, $zero, 0x2225
/* 0504 */ lw     $s1, 0x3F4($v0)
/* 0508 */ addiu  $t0, $zero, -0x1147
/* 050C */ or     $s3, $s2, $zero
/* 0510 */ subu   $t7, $s2, $s1
/* 0514 */ sra    $t8, $t7, 8
/* 0518 */ multu  $t8, $at
/* 051C */ lui    $at, 0x4040
/* 0520 */ mtc1   $at, $f30
/* 0524 */ lui    $at, 0x4140
/* 0528 */ mtc1   $at, $f28
/* 052C */ lw     $at, GOT_ro($gp)
/* 0530 */ sw     $t0, 0x74($sp)
/* 0534 */ sw     $t6, 0x7C($sp)
/* 0538 */ lwc1   $f26, %lo(ro_80)($at)
/* 053C */ lui    $at, 0x44FA
/* 0540 */ mflo   $t9
/* 0544 */ mtc1   $at, $f24
/* 0548 */ sw     $t9, 0x78($sp)
/* 054C */ addiu  $s5, $zero, 0xE
/* 0550 */ addiu  $s6, $zero, 0x1
/* 0554 */ addiu  $s7, $zero, 0x708
/* 0558 */ addiu  $fp, $zero, 0x5994
.L55C:
/* 055C */ lw     $t1, 0x468($s1)
/* 0560 */ lui    $at, 0x1
/* 0564 */ subu   $v0, $t1, $s7
/* 0568 */ bgezl  $v0, .L578
/* 056C */ slt    $at, $v0, $at
/* 0570 */ or     $v0, $zero, $zero
/* 0574 */ slt    $at, $v0, $at
.L578:
/* 0578 */ bnez   $at, .L584
/* 057C */ nop
/* 0580 */ ori    $v0, $zero, 0xFFFF
.L584:
/* 0584 */ lw     $t9, GOT_text($gp)
/* 0588 */ lh     $a0, 0x470($s1)
/* 058C */ lh     $a1, 0x472($s1)
/* 0590 */ addiu  $t9, $t9, %lo(Tentacle_easeAngle)
/* 0594 */ jalr   $t9
/* 0598 */ andi   $a2, $v0, 0xFFFF
/* 059C */ trunc.w.s $f4, $f0
/* 05A0 */ lw     $gp, 0x64($sp)
/* 05A4 */ lh     $t7, 0xF4($s2)
/* 05A8 */ mfc1   $t3, $f4
/* 05AC */ nop
/* 05B0 */ sh     $t3, 0xF8($s2)
/* 05B4 */ lh     $t4, 0xF8($s2)
/* 05B8 */ lw     $t5, 0x78($sp)
/* 05BC */ addu   $t6, $t4, $t5
/* 05C0 */ sh     $t6, 0xF8($s2)
/* 05C4 */ lw     $t9, GOT_sinTable($gp)
/* 05C8 */ lw     $t8, 0x74($sp)
/* 05CC */ jalr   $t9
/* 05D0 */ addu   $a0, $t7, $t8
/* 05D4 */ mtc1   $s6, $f16
/* 05D8 */ mul.s  $f6, $f0, $f24
/* 05DC */ lw     $gp, 0x64($sp)
/* 05E0 */ lw     $at, GOT_data($gp)
/* 05E4 */ lw     $t9, GOT_func_800162F4($gp)
/* 05E8 */ cvt.s.w $f18, $f16
/* 05EC */ add.s  $f8, $f6, $f26
/* 05F0 */ mul.s  $f4, $f18, $f28
/* 05F4 */ lwc1   $f6, %lo(data_18)($at)
/* 05F8 */ trunc.w.s $f10, $f8
/* 05FC */ mul.s  $f8, $f4, $f6
/* 0600 */ mfc1   $v0, $f10
/* 0604 */ lwc1   $f10, 0x47C($s1)
/* 0608 */ sll    $s0, $v0, 16
/* 060C */ sll    $a0, $v0, 16
/* 0610 */ sra    $t0, $s0, 16
/* 0614 */ sra    $t1, $a0, 16
/* 0618 */ mul.s  $f22, $f8, $f10
/* 061C */ or     $s0, $t0, $zero
/* 0620 */ jalr   $t9
/* 0624 */ or     $a0, $t1, $zero
/* 0628 */ lw     $gp, 0x64($sp)
/* 062C */ mov.s  $f20, $f0
/* 0630 */ lh     $a0, 0xF8($s2)
/* 0634 */ lw     $t9, GOT_sinTable($gp)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ mul.s  $f16, $f0, $f20
/* 0644 */ lwc1   $f4, 0xC($s4)
/* 0648 */ lw     $gp, 0x64($sp)
/* 064C */ or     $a0, $s0, $zero
/* 0650 */ mul.s  $f18, $f16, $f22
/* 0654 */ add.s  $f6, $f18, $f4
/* 0658 */ swc1   $f6, 0x0($s3)
/* 065C */ lw     $t9, GOT_sinTable($gp)
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x64($sp)
/* 066C */ mul.s  $f8, $f0, $f22
/* 0670 */ lwc1   $f4, 0x47C($s1)
/* 0674 */ lw     $at, GOT_data($gp)
/* 0678 */ lwc1   $f10, 0x10($s4)
/* 067C */ or     $a0, $s0, $zero
/* 0680 */ lwc1   $f18, %lo(data_14)($at)
/* 0684 */ add.s  $f16, $f8, $f10
/* 0688 */ mul.s  $f6, $f18, $f4
/* 068C */ add.s  $f8, $f16, $f6
/* 0690 */ swc1   $f8, 0x4($s3)
/* 0694 */ lw     $t9, GOT_func_800162F4($gp)
/* 0698 */ jalr   $t9
/* 069C */ nop
/* 06A0 */ lw     $gp, 0x64($sp)
/* 06A4 */ mov.s  $f20, $f0
/* 06A8 */ lh     $a0, 0xF8($s2)
/* 06AC */ lw     $t9, GOT_func_800162F4($gp)
/* 06B0 */ jalr   $t9
/* 06B4 */ nop
/* 06B8 */ mul.s  $f10, $f0, $f20
/* 06BC */ lwc1   $f4, 0x14($s4)
/* 06C0 */ lw     $gp, 0x64($sp)
/* 06C4 */ mul.s  $f18, $f10, $f22
/* 06C8 */ add.s  $f16, $f18, $f4
/* 06CC */ swc1   $f16, 0x8($s3)
/* 06D0 */ lw     $t9, GOT_sinTable($gp)
/* 06D4 */ lw     $t3, 0x7C($sp)
/* 06D8 */ lh     $t2, 0x474($s1)
/* 06DC */ jalr   $t9
/* 06E0 */ addu   $a0, $t2, $t3
/* 06E4 */ lw     $gp, 0x64($sp)
/* 06E8 */ mov.s  $f20, $f0
/* 06EC */ or     $a0, $fp, $zero
/* 06F0 */ lw     $t9, GOT_sinTable($gp)
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ add.s  $f6, $f20, $f30
/* 0700 */ lw     $gp, 0x64($sp)
/* 0704 */ or     $v0, $s5, $zero
/* 0708 */ addiu  $s5, $s5, -0x1
/* 070C */ mul.s  $f8, $f0, $f6
/* 0710 */ addiu  $s3, $s3, 0x10
/* 0714 */ addiu  $s6, $s6, 0x1
/* 0718 */ addiu  $s7, $s7, 0x708
/* 071C */ addiu  $fp, $fp, -0x666
/* 0720 */ swc1   $f8, -0x4($s3)
/* 0724 */ lw     $t6, 0x74($sp)
/* 0728 */ lw     $t4, 0x7C($sp)
/* 072C */ addiu  $t7, $t6, -0x1147
/* 0730 */ addiu  $t5, $t4, 0x2225
/* 0734 */ sw     $t5, 0x7C($sp)
/* 0738 */ bnez   $v0, .L55C
/* 073C */ sw     $t7, 0x74($sp)
/* 0740 */ lw     $ra, 0x6C($sp)
/* 0744 */ ldc1   $f20, 0x10($sp)
/* 0748 */ ldc1   $f22, 0x18($sp)
/* 074C */ ldc1   $f24, 0x20($sp)
/* 0750 */ ldc1   $f26, 0x28($sp)
/* 0754 */ ldc1   $f28, 0x30($sp)
/* 0758 */ ldc1   $f30, 0x38($sp)
/* 075C */ lw     $s0, 0x44($sp)
/* 0760 */ lw     $s1, 0x48($sp)
/* 0764 */ lw     $s2, 0x4C($sp)
/* 0768 */ lw     $s3, 0x50($sp)
/* 076C */ lw     $s4, 0x54($sp)
/* 0770 */ lw     $s5, 0x58($sp)
/* 0774 */ lw     $s6, 0x5C($sp)
/* 0778 */ lw     $s7, 0x60($sp)
/* 077C */ lw     $fp, 0x68($sp)
/* 0780 */ jr     $ra
/* 0784 */ addiu  $sp, $sp, 0xB8

# as poseIdle, but the arm nearest to the player lashes at him
glabel Tentacle_poseAttack
/* 0788 */ lui    $gp, 0x0
/* 078C */ ori    $gp, $gp, 0x0
/* 0790 */ nop
/* 0794 */ addiu  $sp, $sp, -0xB8
/* 0798 */ sw     $s7, 0x60($sp)
/* 079C */ sw     $s6, 0x5C($sp)
/* 07A0 */ or     $s6, $a1, $zero
/* 07A4 */ or     $s7, $a0, $zero
/* 07A8 */ sw     $ra, 0x6C($sp)
/* 07AC */ sw     $fp, 0x68($sp)
/* 07B0 */ sw     $gp, 0x64($sp)
/* 07B4 */ sw     $s5, 0x58($sp)
/* 07B8 */ sw     $s4, 0x54($sp)
/* 07BC */ sw     $s3, 0x50($sp)
/* 07C0 */ sw     $s2, 0x4C($sp)
/* 07C4 */ sw     $s1, 0x48($sp)
/* 07C8 */ sw     $s0, 0x44($sp)
/* 07CC */ sdc1   $f30, 0x38($sp)
/* 07D0 */ sdc1   $f28, 0x30($sp)
/* 07D4 */ sdc1   $f26, 0x28($sp)
/* 07D8 */ sdc1   $f24, 0x20($sp)
/* 07DC */ sdc1   $f22, 0x18($sp)
/* 07E0 */ sdc1   $f20, 0x10($sp)
/* 07E4 */ lw     $v0, 0xB8($s7)
/* 07E8 */ addiu  $at, $zero, 0x5555
/* 07EC */ addiu  $t8, $zero, 0x708
/* 07F0 */ lw     $s2, 0x3F4($v0)
/* 07F4 */ addiu  $t9, $zero, 0x5994
/* 07F8 */ addiu  $t0, $zero, 0x2225
/* 07FC */ subu   $t6, $s6, $s2
/* 0800 */ sra    $t7, $t6, 8
/* 0804 */ multu  $t7, $at
/* 0808 */ lui    $at, 0x44FA
/* 080C */ mtc1   $at, $f30
/* 0810 */ lui    $at, 0x3F00
/* 0814 */ mtc1   $at, $f28
/* 0818 */ lui    $at, 0xBF00
/* 081C */ mtc1   $at, $f26
/* 0820 */ lui    $at, 0x447A
/* 0824 */ mtc1   $at, $f24
/* 0828 */ or     $s3, $s6, $zero
/* 082C */ mflo   $t1
/* 0830 */ sw     $t1, 0x70($sp)
/* 0834 */ sw     $t7, 0x88($sp)
/* 0838 */ sw     $t0, 0x78($sp)
/* 083C */ sw     $t9, 0x7C($sp)
/* 0840 */ sw     $t8, 0x80($sp)
/* 0844 */ addiu  $fp, $zero, 0xE
/* 0848 */ addiu  $s5, $zero, 0x1
.L84C:
/* 084C */ lw     $t2, 0x468($s2)
/* 0850 */ lw     $t3, 0x80($sp)
/* 0854 */ lui    $at, 0x1
/* 0858 */ subu   $s0, $t2, $t3
/* 085C */ bgezl  $s0, .L86C
/* 0860 */ slt    $at, $s0, $at
/* 0864 */ or     $s0, $zero, $zero
/* 0868 */ slt    $at, $s0, $at
.L86C:
/* 086C */ bnez   $at, .L878
/* 0870 */ nop
/* 0874 */ ori    $s0, $zero, 0xFFFF
.L878:
/* 0878 */ lw     $t9, GOT_text($gp)
/* 087C */ lh     $a0, 0x470($s2)
/* 0880 */ lh     $a1, 0x472($s2)
/* 0884 */ addiu  $t9, $t9, %lo(Tentacle_easeAngle)
/* 0888 */ jalr   $t9
/* 088C */ andi   $a2, $s0, 0xFFFF
/* 0890 */ trunc.w.s $f4, $f0
/* 0894 */ lw     $gp, 0x64($sp)
/* 0898 */ lw     $t9, 0x70($sp)
/* 089C */ lw     $t1, 0x88($sp)
/* 08A0 */ lw     $t2, GOT_bss($gp)
/* 08A4 */ mfc1   $t8, $f4
/* 08A8 */ negu   $at, $s5
/* 08AC */ lw     $t2, %lo(bss_18)($t2)
/* 08B0 */ addu   $s1, $t8, $t9
/* 08B4 */ sll    $t0, $s1, 16
/* 08B8 */ bne    $t1, $t2, .L950
/* 08BC */ sra    $s1, $t0, 16
/* 08C0 */ sll    $s4, $s5, 2
/* 08C4 */ addu   $s4, $s4, $s5
/* 08C8 */ sll    $s4, $s4, 2
/* 08CC */ addu   $s4, $s4, $s5
/* 08D0 */ lw     $t9, GOT_sinTable($gp)
/* 08D4 */ sll    $s4, $s4, 2
/* 08D8 */ subu   $s4, $s4, $s5
/* 08DC */ sll    $s4, $s4, 2
/* 08E0 */ addu   $s4, $s4, $s5
/* 08E4 */ jalr   $t9
/* 08E8 */ sll    $a0, $s0, 1
/* 08EC */ mtc1   $s1, $f6
/* 08F0 */ mul.s  $f10, $f0, $f24
/* 08F4 */ lw     $gp, 0x64($sp)
/* 08F8 */ sll    $a0, $s0, 2
/* 08FC */ lw     $t9, GOT_func_800162F4($gp)
/* 0900 */ cvt.s.w $f8, $f6
/* 0904 */ add.s  $f16, $f8, $f10
/* 0908 */ trunc.w.s $f18, $f16
/* 090C */ mfc1   $s1, $f18
/* 0910 */ nop
/* 0914 */ sll    $t4, $s1, 16
/* 0918 */ jalr   $t9
/* 091C */ sra    $s1, $t4, 16
/* 0920 */ mul.s  $f4, $f0, $f26
/* 0924 */ lw     $gp, 0x64($sp)
/* 0928 */ add.s  $f6, $f4, $f28
/* 092C */ mul.s  $f8, $f6, $f30
/* 0930 */ trunc.w.s $f10, $f8
/* 0934 */ mfc1   $t0, $f10
/* 0938 */ nop
/* 093C */ subu   $s0, $t0, $s4
/* 0940 */ addiu  $s0, $s0, 0x1383
/* 0944 */ sll    $t7, $s0, 16
/* 0948 */ b      .L9B0
/* 094C */ sra    $s0, $t7, 16
.L950:
/* 0950 */ sll    $t3, $at, 4
/* 0954 */ addu   $t3, $t3, $at
/* 0958 */ sll    $t3, $t3, 2
/* 095C */ addu   $t3, $t3, $at
/* 0960 */ sll    $t3, $t3, 3
/* 0964 */ lw     $t9, GOT_sinTable($gp)
/* 0968 */ addu   $t3, $t3, $at
/* 096C */ lh     $t2, 0xF4($s6)
/* 0970 */ sll    $t3, $t3, 3
/* 0974 */ subu   $t3, $t3, $at
/* 0978 */ jalr   $t9
/* 097C */ addu   $a0, $t2, $t3
/* 0980 */ lui    $at, 0x44FA
/* 0984 */ mtc1   $at, $f16
/* 0988 */ lw     $gp, 0x64($sp)
/* 098C */ mul.s  $f18, $f0, $f16
/* 0990 */ lw     $at, GOT_ro($gp)
/* 0994 */ lwc1   $f4, %lo(ro_84)($at)
/* 0998 */ add.s  $f6, $f18, $f4
/* 099C */ trunc.w.s $f8, $f6
/* 09A0 */ mfc1   $s0, $f8
/* 09A4 */ nop
/* 09A8 */ sll    $t5, $s0, 16
/* 09AC */ sra    $s0, $t5, 16
.L9B0:
/* 09B0 */ mtc1   $s5, $f10
/* 09B4 */ lui    $at, 0x4140
/* 09B8 */ mtc1   $at, $f18
/* 09BC */ cvt.s.w $f16, $f10
/* 09C0 */ lw     $at, GOT_data($gp)
/* 09C4 */ sh     $s1, 0xF8($s6)
/* 09C8 */ lwc1   $f10, 0x47C($s2)
/* 09CC */ lwc1   $f6, %lo(data_18)($at)
/* 09D0 */ lw     $t9, GOT_func_800162F4($gp)
/* 09D4 */ mul.s  $f4, $f16, $f18
/* 09D8 */ or     $a0, $s0, $zero
/* 09DC */ mul.s  $f8, $f4, $f6
/* 09E0 */ nop
/* 09E4 */ mul.s  $f22, $f8, $f10
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x64($sp)
/* 09F4 */ mov.s  $f20, $f0
/* 09F8 */ lh     $a0, 0xF8($s6)
/* 09FC */ lw     $t9, GOT_sinTable($gp)
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ mul.s  $f16, $f0, $f20
/* 0A0C */ lwc1   $f4, 0xC($s7)
/* 0A10 */ lw     $gp, 0x64($sp)
/* 0A14 */ or     $a0, $s0, $zero
/* 0A18 */ mul.s  $f18, $f16, $f22
/* 0A1C */ add.s  $f6, $f18, $f4
/* 0A20 */ swc1   $f6, 0x0($s3)
/* 0A24 */ lw     $t9, GOT_sinTable($gp)
/* 0A28 */ jalr   $t9
/* 0A2C */ nop
/* 0A30 */ lw     $gp, 0x64($sp)
/* 0A34 */ mul.s  $f8, $f0, $f22
/* 0A38 */ lwc1   $f4, 0x47C($s2)
/* 0A3C */ lw     $at, GOT_data($gp)
/* 0A40 */ lwc1   $f10, 0x10($s7)
/* 0A44 */ or     $a0, $s0, $zero
/* 0A48 */ lwc1   $f18, %lo(data_14)($at)
/* 0A4C */ add.s  $f16, $f8, $f10
/* 0A50 */ mul.s  $f6, $f18, $f4
/* 0A54 */ add.s  $f8, $f16, $f6
/* 0A58 */ swc1   $f8, 0x4($s3)
/* 0A5C */ lw     $t9, GOT_func_800162F4($gp)
/* 0A60 */ jalr   $t9
/* 0A64 */ nop
/* 0A68 */ lw     $gp, 0x64($sp)
/* 0A6C */ mov.s  $f20, $f0
/* 0A70 */ lh     $a0, 0xF8($s6)
/* 0A74 */ lw     $t9, GOT_func_800162F4($gp)
/* 0A78 */ jalr   $t9
/* 0A7C */ nop
/* 0A80 */ mul.s  $f10, $f0, $f20
/* 0A84 */ lwc1   $f4, 0x14($s7)
/* 0A88 */ lw     $gp, 0x64($sp)
/* 0A8C */ mul.s  $f18, $f10, $f22
/* 0A90 */ add.s  $f16, $f18, $f4
/* 0A94 */ swc1   $f16, 0x8($s3)
/* 0A98 */ lw     $t9, 0x78($sp)
/* 0A9C */ lh     $t8, 0x474($s2)
/* 0AA0 */ addu   $a0, $t8, $t9
/* 0AA4 */ lw     $t9, GOT_sinTable($gp)
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ lw     $gp, 0x64($sp)
/* 0AB4 */ mov.s  $f20, $f0
/* 0AB8 */ lw     $a0, 0x7C($sp)
/* 0ABC */ lw     $t9, GOT_sinTable($gp)
/* 0AC0 */ jalr   $t9
/* 0AC4 */ nop
/* 0AC8 */ lui    $at, 0x4040
/* 0ACC */ mtc1   $at, $f6
/* 0AD0 */ lw     $gp, 0x64($sp)
/* 0AD4 */ or     $v0, $fp, $zero
/* 0AD8 */ add.s  $f8, $f20, $f6
/* 0ADC */ addiu  $fp, $fp, -0x1
/* 0AE0 */ addiu  $s3, $s3, 0x10
/* 0AE4 */ addiu  $s5, $s5, 0x1
/* 0AE8 */ mul.s  $f10, $f0, $f8
/* 0AEC */ swc1   $f10, -0x4($s3)
/* 0AF0 */ lw     $t3, 0x78($sp)
/* 0AF4 */ lw     $t1, 0x7C($sp)
/* 0AF8 */ lw     $t0, 0x80($sp)
/* 0AFC */ addiu  $t4, $t3, 0x2225
/* 0B00 */ addiu  $t2, $t1, -0x666
/* 0B04 */ addiu  $t7, $t0, 0x708
/* 0B08 */ sw     $t7, 0x80($sp)
/* 0B0C */ sw     $t2, 0x7C($sp)
/* 0B10 */ bnez   $v0, .L84C
/* 0B14 */ sw     $t4, 0x78($sp)
/* 0B18 */ lw     $ra, 0x6C($sp)
/* 0B1C */ ldc1   $f20, 0x10($sp)
/* 0B20 */ ldc1   $f22, 0x18($sp)
/* 0B24 */ ldc1   $f24, 0x20($sp)
/* 0B28 */ ldc1   $f26, 0x28($sp)
/* 0B2C */ ldc1   $f28, 0x30($sp)
/* 0B30 */ ldc1   $f30, 0x38($sp)
/* 0B34 */ lw     $s0, 0x44($sp)
/* 0B38 */ lw     $s1, 0x48($sp)
/* 0B3C */ lw     $s2, 0x4C($sp)
/* 0B40 */ lw     $s3, 0x50($sp)
/* 0B44 */ lw     $s4, 0x54($sp)
/* 0B48 */ lw     $s5, 0x58($sp)
/* 0B4C */ lw     $s6, 0x5C($sp)
/* 0B50 */ lw     $s7, 0x60($sp)
/* 0B54 */ lw     $fp, 0x68($sp)
/* 0B58 */ jr     $ra
/* 0B5C */ addiu  $sp, $sp, 0xB8

# mixes two poses of an arm
glabel Tentacle_blendPose
/* 0B60 */ lui    $gp, 0x0
/* 0B64 */ ori    $gp, $gp, 0x0
/* 0B68 */ nop
/* 0B6C */ addiu  $sp, $sp, -0x30
/* 0B70 */ sw     $ra, 0x1C($sp)
/* 0B74 */ sw     $gp, 0x18($sp)
/* 0B78 */ sw     $a0, 0x30($sp)
/* 0B7C */ sw     $a1, 0x34($sp)
/* 0B80 */ mtc1   $a2, $f4
/* 0B84 */ lw     $at, GOT_ro($gp)
/* 0B88 */ lw     $t6, 0x34($sp)
/* 0B8C */ cvt.s.w $f6, $f4
/* 0B90 */ lwc1   $f8, %lo(ro_88)($at)
/* 0B94 */ lw     $t7, 0x30($sp)
/* 0B98 */ lw     $t9, GOT_angleDiff($gp)
/* 0B9C */ lh     $a1, 0xF8($t6)
/* 0BA0 */ lh     $a0, 0xF8($t7)
/* 0BA4 */ div.s  $f16, $f6, $f8
/* 0BA8 */ sw     $t6, 0x28($sp)
/* 0BAC */ sw     $t7, 0x24($sp)
/* 0BB0 */ jalr   $t9
/* 0BB4 */ swc1   $f16, 0x20($sp)
/* 0BB8 */ sll    $t9, $v0, 16
/* 0BBC */ sra    $t0, $t9, 16
/* 0BC0 */ mtc1   $t0, $f4
/* 0BC4 */ lw     $a2, 0x34($sp)
/* 0BC8 */ lwc1   $f16, 0x20($sp)
/* 0BCC */ cvt.s.w $f6, $f4
/* 0BD0 */ lh     $t8, 0xF8($a2)
/* 0BD4 */ lw     $gp, 0x18($sp)
/* 0BD8 */ lw     $v1, 0x28($sp)
/* 0BDC */ mtc1   $t8, $f10
/* 0BE0 */ lw     $a3, 0x24($sp)
/* 0BE4 */ mul.s  $f8, $f6, $f16
/* 0BE8 */ addiu  $a1, $zero, 0xF
/* 0BEC */ addiu  $a0, $zero, 0xE
/* 0BF0 */ cvt.s.w $f18, $f10
/* 0BF4 */ add.s  $f10, $f18, $f8
/* 0BF8 */ trunc.w.s $f4, $f10
/* 0BFC */ mfc1   $t2, $f4
/* 0C00 */ beqz   $a1, .LC7C
/* 0C04 */ sh     $t2, 0xF8($a2)
.LC08:
/* 0C08 */ lwc1   $f0, 0x0($v1)
/* 0C0C */ lwc1   $f6, 0x0($a3)
/* 0C10 */ lwc1   $f2, 0x4($v1)
/* 0C14 */ lwc1   $f12, 0x8($v1)
/* 0C18 */ sub.s  $f18, $f6, $f0
/* 0C1C */ lwc1   $f14, 0xC($v1)
/* 0C20 */ or     $a1, $a0, $zero
/* 0C24 */ addiu  $v1, $v1, 0x10
/* 0C28 */ mul.s  $f8, $f18, $f16
/* 0C2C */ addiu  $a3, $a3, 0x10
/* 0C30 */ add.s  $f10, $f0, $f8
/* 0C34 */ swc1   $f10, -0x10($v1)
/* 0C38 */ lwc1   $f4, -0xC($a3)
/* 0C3C */ sub.s  $f6, $f4, $f2
/* 0C40 */ mul.s  $f18, $f6, $f16
/* 0C44 */ add.s  $f8, $f2, $f18
/* 0C48 */ swc1   $f8, -0xC($v1)
/* 0C4C */ lwc1   $f10, -0x8($a3)
/* 0C50 */ sub.s  $f4, $f10, $f12
/* 0C54 */ mul.s  $f6, $f4, $f16
/* 0C58 */ add.s  $f18, $f12, $f6
/* 0C5C */ swc1   $f18, -0x8($v1)
/* 0C60 */ lwc1   $f8, -0x4($a3)
/* 0C64 */ sub.s  $f10, $f8, $f14
/* 0C68 */ mul.s  $f4, $f10, $f16
/* 0C6C */ add.s  $f6, $f14, $f4
/* 0C70 */ swc1   $f6, -0x4($v1)
/* 0C74 */ bnez   $a0, .LC08
/* 0C78 */ addiu  $a0, $a0, -0x1
.LC7C:
/* 0C7C */ lw     $ra, 0x1C($sp)
/* 0C80 */ addiu  $sp, $sp, 0x30
/* 0C84 */ jr     $ra
/* 0C88 */ nop

# every frame: picks the arm nearest to the player, poses the three arms, writes their hit spheres
glabel Tentacle_updateArms
/* 0C8C */ lui    $gp, 0x0
/* 0C90 */ ori    $gp, $gp, 0x0
/* 0C94 */ nop
/* 0C98 */ addiu  $sp, $sp, -0x38
/* 0C9C */ sw     $s3, 0x20($sp)
/* 0CA0 */ or     $s3, $a0, $zero
/* 0CA4 */ sw     $ra, 0x34($sp)
/* 0CA8 */ sw     $gp, 0x30($sp)
/* 0CAC */ sw     $s6, 0x2C($sp)
/* 0CB0 */ sw     $s5, 0x28($sp)
/* 0CB4 */ sw     $s4, 0x24($sp)
/* 0CB8 */ sw     $s2, 0x1C($sp)
/* 0CBC */ sw     $s1, 0x18($sp)
/* 0CC0 */ sw     $s0, 0x14($sp)
/* 0CC4 */ lb     $t7, 0xAD($s3)
/* 0CC8 */ lw     $t6, 0x7C($s3)
/* 0CCC */ lw     $s4, 0xB8($s3)
/* 0CD0 */ sll    $t8, $t7, 2
/* 0CD4 */ addu   $t9, $t6, $t8
/* 0CD8 */ lw     $v0, 0x0($t9)
/* 0CDC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0CE0 */ lw     $s1, 0x3F4($s4)
/* 0CE4 */ lw     $s0, 0x0($v0)
/* 0CE8 */ jalr   $t9
/* 0CEC */ nop
/* 0CF0 */ lw     $gp, 0x30($sp)
/* 0CF4 */ lh     $t1, 0x474($s1)
/* 0CF8 */ or     $s2, $v0, $zero
/* 0CFC */ lw     $t2, GOT_D_8008C950($gp)
/* 0D00 */ lbu    $t2, 0x0($t2)
/* 0D04 */ sll    $t3, $t2, 2
/* 0D08 */ subu   $t3, $t3, $t2
/* 0D0C */ sll    $t3, $t3, 4
/* 0D10 */ subu   $t3, $t3, $t2
/* 0D14 */ sll    $t3, $t3, 3
/* 0D18 */ subu   $t3, $t3, $t2
/* 0D1C */ sll    $t3, $t3, 2
/* 0D20 */ subu   $t4, $t1, $t3
/* 0D24 */ sh     $t4, 0x474($s1)
/* 0D28 */ lw     $t9, GOT_sinTable($gp)
/* 0D2C */ lh     $a0, 0x474($s1)
/* 0D30 */ jalr   $t9
/* 0D34 */ nop
/* 0D38 */ lui    $at, 0xC040
/* 0D3C */ mtc1   $at, $f4
/* 0D40 */ lui    $at, 0x4170
/* 0D44 */ mtc1   $at, $f8
/* 0D48 */ mul.s  $f6, $f0, $f4
/* 0D4C */ lw     $gp, 0x30($sp)
/* 0D50 */ ori    $v1, $zero, 0xFFFF
/* 0D54 */ lw     $at, GOT_data($gp)
/* 0D58 */ add.s  $f10, $f6, $f8
/* 0D5C */ swc1   $f10, %lo(data_14)($at)
/* 0D60 */ lw     $v0, 0x468($s1)
/* 0D64 */ ori    $at, $zero, 0xFFFF
/* 0D68 */ slt    $at, $v0, $at
/* 0D6C */ beqz   $at, .LD7C
/* 0D70 */ nop
/* 0D74 */ b      .LD7C
/* 0D78 */ or     $v1, $v0, $zero
.LD7C:
/* 0D7C */ lw     $t9, GOT_text($gp)
/* 0D80 */ lh     $a0, 0x470($s1)
/* 0D84 */ lh     $a1, 0x472($s1)
/* 0D88 */ addiu  $t9, $t9, %lo(Tentacle_easeAngle)
/* 0D8C */ jalr   $t9
/* 0D90 */ andi   $a2, $v1, 0xFFFF
/* 0D94 */ trunc.w.s $f16, $f0
/* 0D98 */ lw     $gp, 0x30($sp)
/* 0D9C */ lui    $at, 0x1
/* 0DA0 */ ori    $at, $at, 0x86A1
/* 0DA4 */ mfc1   $t7, $f16
/* 0DA8 */ lw     $t8, GOT_D_8008C950($gp)
/* 0DAC */ lw     $t3, GOT_D_8008C950($gp)
/* 0DB0 */ sh     $t7, 0x46E($s1)
/* 0DB4 */ sh     $zero, 0x0($s3)
/* 0DB8 */ lhu    $v0, 0x46C($s1)
/* 0DBC */ lbu    $t8, 0x0($t8)
/* 0DC0 */ lw     $t6, 0x468($s1)
/* 0DC4 */ multu  $v0, $t8
/* 0DC8 */ mflo   $t9
/* 0DCC */ addu   $t2, $t6, $t9
/* 0DD0 */ sw     $t2, 0x468($s1)
/* 0DD4 */ lbu    $t3, 0x0($t3)
/* 0DD8 */ multu  $v0, $t3
/* 0DDC */ mflo   $t4
/* 0DE0 */ addu   $t5, $t2, $t4
/* 0DE4 */ slt    $at, $t5, $at
/* 0DE8 */ bnez   $at, .LF28
/* 0DEC */ nop
/* 0DF0 */ lh     $t7, 0x268($s4)
/* 0DF4 */ addiu  $at, $zero, 0x2
/* 0DF8 */ bnel   $t7, $at, .LEE4
/* 0DFC */ lbu    $t8, 0x476($s1)
/* 0E00 */ beqz   $s2, .LED8
/* 0E04 */ nop
/* 0E08 */ lw     $t9, GOT_arctan2f($gp)
/* 0E0C */ lwc1   $f18, 0xC($s3)
/* 0E10 */ lwc1   $f4, 0xC($s2)
/* 0E14 */ lwc1   $f6, 0x14($s3)
/* 0E18 */ lwc1   $f8, 0x14($s2)
/* 0E1C */ sub.s  $f12, $f18, $f4
/* 0E20 */ jalr   $t9
/* 0E24 */ sub.s  $f14, $f6, $f8
/* 0E28 */ ori    $at, $zero, 0x8000
/* 0E2C */ addu   $s6, $v0, $at
/* 0E30 */ sll    $t8, $s6, 16
/* 0E34 */ lui    $s4, 0x7FFF
/* 0E38 */ sra    $s6, $t8, 16
/* 0E3C */ lw     $gp, 0x30($sp)
/* 0E40 */ ori    $s4, $s4, 0xFFFF
/* 0E44 */ addiu  $s5, $zero, 0x2
/* 0E48 */ addiu  $s2, $s1, 0x200
.LE4C:
/* 0E4C */ lw     $t9, GOT_angleDiff($gp)
/* 0E50 */ lh     $a0, 0xF8($s2)
/* 0E54 */ or     $a1, $s6, $zero
/* 0E58 */ jalr   $t9
/* 0E5C */ nop
/* 0E60 */ lw     $gp, 0x30($sp)
/* 0E64 */ bgez   $v0, .LE70
/* 0E68 */ or     $v1, $v0, $zero
/* 0E6C */ negu   $v1, $v0
.LE70:
/* 0E70 */ slt    $at, $v1, $s4
/* 0E74 */ beqz   $at, .LE88
/* 0E78 */ or     $v0, $s5, $zero
/* 0E7C */ lw     $at, GOT_bss($gp)
/* 0E80 */ or     $s4, $v1, $zero
/* 0E84 */ sw     $s5, %lo(bss_18)($at)
.LE88:
/* 0E88 */ addiu  $s2, $s2, -0x100
/* 0E8C */ bnez   $s5, .LE4C
/* 0E90 */ addiu  $s5, $s5, -0x1
/* 0E94 */ lbu    $t9, 0x476($s1)
/* 0E98 */ addiu  $s4, $zero, 0x1
/* 0E9C */ addiu  $t2, $zero, 0x3
/* 0EA0 */ bne    $s4, $t9, .LEB0
/* 0EA4 */ addiu  $t3, $zero, 0x2
/* 0EA8 */ b      .LEB4
/* 0EAC */ sb     $t2, 0x476($s1)
.LEB0:
/* 0EB0 */ sb     $t3, 0x476($s1)
.LEB4:
/* 0EB4 */ lh     $t1, 0x46E($s1)
/* 0EB8 */ lw     $t4, GOT_bss($gp)
/* 0EBC */ addiu  $at, $zero, 0x5555
/* 0EC0 */ sh     $t1, 0x470($s1)
/* 0EC4 */ lw     $t4, %lo(bss_18)($t4)
/* 0EC8 */ multu  $t4, $at
/* 0ECC */ mflo   $t5
/* 0ED0 */ subu   $t7, $s6, $t5
/* 0ED4 */ sh     $t7, 0x472($s1)
.LED8:
/* 0ED8 */ b      .LF28
/* 0EDC */ sw     $zero, 0x468($s1)
/* 0EE0 */ lbu    $t8, 0x476($s1)
.LEE4:
/* 0EE4 */ addiu  $at, $zero, 0x2
/* 0EE8 */ addiu  $t6, $zero, 0x4
/* 0EEC */ bne    $t8, $at, .LEFC
/* 0EF0 */ addiu  $t9, $zero, 0x1
/* 0EF4 */ b      .LF00
/* 0EF8 */ sb     $t6, 0x476($s1)
.LEFC:
/* 0EFC */ sb     $t9, 0x476($s1)
.LF00:
/* 0F00 */ lh     $t2, 0x46E($s1)
/* 0F04 */ or     $a0, $zero, $zero
/* 0F08 */ ori    $a1, $zero, 0xFFFF
/* 0F0C */ sh     $t2, 0x470($s1)
/* 0F10 */ lw     $t9, GOT_mathRnd($gp)
/* 0F14 */ jalr   $t9
/* 0F18 */ nop
/* 0F1C */ lw     $gp, 0x30($sp)
/* 0F20 */ sh     $v0, 0x472($s1)
/* 0F24 */ sw     $zero, 0x468($s1)
.LF28:
/* 0F28 */ lw     $s6, GOT_bss($gp)
/* 0F2C */ addiu  $s4, $zero, 0x1
/* 0F30 */ or     $s2, $s1, $zero
/* 0F34 */ addiu  $s5, $zero, 0x2
/* 0F38 */ addiu  $s6, $s6, %lo(bss_20)
.LF3C:
/* 0F3C */ lw     $t1, GOT_D_8008C950($gp)
/* 0F40 */ lh     $t3, 0xF6($s2)
/* 0F44 */ lh     $t5, 0xF4($s2)
/* 0F48 */ lbu    $t1, 0x0($t1)
/* 0F4C */ addiu  $at, $zero, 0x2
/* 0F50 */ multu  $t3, $t1
/* 0F54 */ mflo   $t4
/* 0F58 */ addu   $t7, $t5, $t4
/* 0F5C */ sh     $t7, 0xF4($s2)
/* 0F60 */ lbu    $v0, 0x476($s1)
/* 0F64 */ beq    $v0, $s4, .LF8C
/* 0F68 */ nop
/* 0F6C */ beq    $v0, $at, .LFAC
/* 0F70 */ addiu  $at, $zero, 0x3
/* 0F74 */ beq    $v0, $at, .LFCC
/* 0F78 */ addiu  $at, $zero, 0x4
/* 0F7C */ beq    $v0, $at, .L1044
/* 0F80 */ nop
/* 0F84 */ b      .L10BC
/* 0F88 */ or     $v0, $s5, $zero
.LF8C:
/* 0F8C */ lw     $t9, GOT_text($gp)
/* 0F90 */ or     $a0, $s3, $zero
/* 0F94 */ or     $a1, $s2, $zero
/* 0F98 */ addiu  $t9, $t9, %lo(Tentacle_poseIdle)
/* 0F9C */ jalr   $t9
/* 0FA0 */ nop
/* 0FA4 */ b      .L10B8
/* 0FA8 */ lw     $gp, 0x30($sp)
.LFAC:
/* 0FAC */ lw     $t9, GOT_text($gp)
/* 0FB0 */ or     $a0, $s3, $zero
/* 0FB4 */ or     $a1, $s2, $zero
/* 0FB8 */ addiu  $t9, $t9, %lo(Tentacle_poseAttack)
/* 0FBC */ jalr   $t9
/* 0FC0 */ nop
/* 0FC4 */ b      .L10B8
/* 0FC8 */ lw     $gp, 0x30($sp)
.LFCC:
/* 0FCC */ lw     $t9, GOT_text($gp)
/* 0FD0 */ or     $a0, $s3, $zero
/* 0FD4 */ or     $a1, $s2, $zero
/* 0FD8 */ addiu  $t9, $t9, %lo(Tentacle_poseAttack)
/* 0FDC */ jalr   $t9
/* 0FE0 */ nop
/* 0FE4 */ lw     $gp, 0x30($sp)
/* 0FE8 */ or     $a0, $s2, $zero
/* 0FEC */ or     $a1, $s6, $zero
/* 0FF0 */ lw     $t9, GOT_bcopy($gp)
/* 0FF4 */ addiu  $a2, $zero, 0x100
/* 0FF8 */ jalr   $t9
/* 0FFC */ nop
/* 1000 */ lw     $gp, 0x30($sp)
/* 1004 */ or     $a0, $s3, $zero
/* 1008 */ or     $a1, $s2, $zero
/* 100C */ lw     $t9, GOT_text($gp)
/* 1010 */ addiu  $t9, $t9, %lo(Tentacle_poseIdle)
/* 1014 */ jalr   $t9
/* 1018 */ nop
/* 101C */ lw     $gp, 0x30($sp)
/* 1020 */ or     $a0, $s6, $zero
/* 1024 */ or     $a1, $s2, $zero
/* 1028 */ lw     $t9, GOT_text($gp)
/* 102C */ lw     $a2, 0x468($s1)
/* 1030 */ addiu  $t9, $t9, %lo(Tentacle_blendPose)
/* 1034 */ jalr   $t9
/* 1038 */ nop
/* 103C */ b      .L10B8
/* 1040 */ lw     $gp, 0x30($sp)
.L1044:
/* 1044 */ lw     $t9, GOT_text($gp)
/* 1048 */ or     $a0, $s3, $zero
/* 104C */ or     $a1, $s2, $zero
/* 1050 */ addiu  $t9, $t9, %lo(Tentacle_poseIdle)
/* 1054 */ jalr   $t9
/* 1058 */ nop
/* 105C */ lw     $gp, 0x30($sp)
/* 1060 */ or     $a0, $s2, $zero
/* 1064 */ or     $a1, $s6, $zero
/* 1068 */ lw     $t9, GOT_bcopy($gp)
/* 106C */ addiu  $a2, $zero, 0x100
/* 1070 */ jalr   $t9
/* 1074 */ nop
/* 1078 */ lw     $gp, 0x30($sp)
/* 107C */ or     $a0, $s3, $zero
/* 1080 */ or     $a1, $s2, $zero
/* 1084 */ lw     $t9, GOT_text($gp)
/* 1088 */ addiu  $t9, $t9, %lo(Tentacle_poseAttack)
/* 108C */ jalr   $t9
/* 1090 */ nop
/* 1094 */ lw     $gp, 0x30($sp)
/* 1098 */ or     $a0, $s6, $zero
/* 109C */ or     $a1, $s2, $zero
/* 10A0 */ lw     $t9, GOT_text($gp)
/* 10A4 */ lw     $a2, 0x468($s1)
/* 10A8 */ addiu  $t9, $t9, %lo(Tentacle_blendPose)
/* 10AC */ jalr   $t9
/* 10B0 */ nop
/* 10B4 */ lw     $gp, 0x30($sp)
.L10B8:
/* 10B8 */ or     $v0, $s5, $zero
.L10BC:
/* 10BC */ addiu  $s2, $s2, 0x100
/* 10C0 */ bnez   $s5, .LF3C
/* 10C4 */ addiu  $s5, $s5, -0x1
/* 10C8 */ lui    $at, 0x41A0
/* 10CC */ mtc1   $at, $f2
/* 10D0 */ lui    $at, 0x41C8
/* 10D4 */ mtc1   $at, $f0
/* 10D8 */ or     $a1, $s4, $zero
/* 10DC */ or     $a3, $zero, $zero
/* 10E0 */ or     $s2, $s1, $zero
/* 10E4 */ addiu  $v1, $zero, 0xE
/* 10E8 */ addiu  $t0, $zero, 0x300
/* 10EC */ addiu  $a2, $zero, 0xF
.L10F0:
/* 10F0 */ or     $v0, $s2, $zero
/* 10F4 */ or     $a0, $zero, $zero
/* 10F8 */ lwc1   $f12, 0xC($v0)
/* 10FC */ lwc1   $f14, 0x47C($s1)
/* 1100 */ addiu  $a0, $a0, 0x1
/* 1104 */ mul.s  $f18, $f12, $f14
/* 1108 */ beql   $a0, $a2, .L1208
/* 110C */ swc1   $f18, 0xC($v0)
/* 1110 */ lwc1   $f16, 0x0($v0)
.L1114:
/* 1114 */ swc1   $f18, 0xC($v0)
/* 1118 */ lwc1   $f14, 0xC($s3)
/* 111C */ lwc1   $f12, 0x488($s1)
/* 1120 */ lw     $t9, 0x28($s0)
/* 1124 */ sub.s  $f14, $f16, $f14
/* 1128 */ addiu  $a0, $a0, 0x1
/* 112C */ addu   $t2, $t9, $v1
/* 1130 */ addiu  $v0, $v0, 0x10
/* 1134 */ mul.s  $f12, $f14, $f12
/* 1138 */ trunc.w.s $f12, $f12
/* 113C */ mfc1   $t6, $f12
/* 1140 */ nop
/* 1144 */ sh     $t6, 0x4($t2)
/* 1148 */ lwc1   $f12, -0xC($v0)
/* 114C */ lwc1   $f14, 0x10($s3)
/* 1150 */ lwc1   $f16, 0x488($s1)
/* 1154 */ lw     $t5, 0x28($s0)
/* 1158 */ sub.s  $f14, $f12, $f14
/* 115C */ addu   $t4, $t5, $v1
/* 1160 */ mul.s  $f16, $f14, $f16
/* 1164 */ trunc.w.s $f16, $f16
/* 1168 */ mfc1   $t1, $f16
/* 116C */ nop
/* 1170 */ sh     $t1, 0x6($t4)
/* 1174 */ lwc1   $f16, -0x8($v0)
/* 1178 */ lwc1   $f14, 0x14($s3)
/* 117C */ lwc1   $f12, 0x488($s1)
/* 1180 */ lw     $t9, 0x28($s0)
/* 1184 */ sub.s  $f14, $f16, $f14
/* 1188 */ addu   $t6, $t9, $v1
/* 118C */ mul.s  $f12, $f14, $f12
/* 1190 */ trunc.w.s $f12, $f12
/* 1194 */ mfc1   $t8, $f12
/* 1198 */ nop
/* 119C */ sh     $t8, 0x8($t6)
/* 11A0 */ lwc1   $f12, -0x4($v0)
/* 11A4 */ lw     $t5, 0x28($s0)
/* 11A8 */ mul.s  $f12, $f12, $f0
/* 11AC */ addu   $t1, $t5, $v1
/* 11B0 */ add.s  $f12, $f12, $f2
/* 11B4 */ trunc.w.s $f12, $f12
/* 11B8 */ mfc1   $t3, $f12
/* 11BC */ nop
/* 11C0 */ sh     $t3, 0x2($t1)
/* 11C4 */ lw     $t4, 0x28($s0)
/* 11C8 */ addu   $t7, $t4, $v1
/* 11CC */ sb     $a1, 0xC($t7)
/* 11D0 */ lw     $t9, 0x28($s0)
/* 11D4 */ addiu  $a1, $a1, 0x1
/* 11D8 */ addu   $t8, $t9, $v1
/* 11DC */ sb     $s4, 0xD($t8)
/* 11E0 */ lw     $t6, 0x28($s0)
/* 11E4 */ addu   $t2, $t6, $v1
/* 11E8 */ sh     $zero, 0xA($t2)
/* 11EC */ lwc1   $f12, 0xC($v0)
/* 11F0 */ lwc1   $f14, 0x47C($s1)
/* 11F4 */ addiu  $v1, $v1, 0xE
/* 11F8 */ mul.s  $f18, $f12, $f14
/* 11FC */ bnel   $a0, $a2, .L1114
/* 1200 */ lwc1   $f16, 0x0($v0)
/* 1204 */ swc1   $f18, 0xC($v0)
.L1208:
/* 1208 */ lwc1   $f14, 0xC($s3)
/* 120C */ lwc1   $f16, 0x0($v0)
/* 1210 */ lwc1   $f12, 0x488($s1)
/* 1214 */ lw     $t9, 0x28($s0)
/* 1218 */ sub.s  $f14, $f16, $f14
/* 121C */ addiu  $v0, $v0, 0x10
/* 1220 */ addu   $t2, $t9, $v1
/* 1224 */ mul.s  $f12, $f14, $f12
/* 1228 */ trunc.w.s $f12, $f12
/* 122C */ mfc1   $t6, $f12
/* 1230 */ nop
/* 1234 */ sh     $t6, 0x4($t2)
/* 1238 */ lwc1   $f14, 0x10($s3)
/* 123C */ lwc1   $f12, -0xC($v0)
/* 1240 */ lwc1   $f16, 0x488($s1)
/* 1244 */ lw     $t5, 0x28($s0)
/* 1248 */ sub.s  $f14, $f12, $f14
/* 124C */ addu   $t4, $t5, $v1
/* 1250 */ mul.s  $f16, $f14, $f16
/* 1254 */ trunc.w.s $f16, $f16
/* 1258 */ mfc1   $t1, $f16
/* 125C */ nop
/* 1260 */ sh     $t1, 0x6($t4)
/* 1264 */ lwc1   $f14, 0x14($s3)
/* 1268 */ lwc1   $f16, -0x8($v0)
/* 126C */ lwc1   $f12, 0x488($s1)
/* 1270 */ lw     $t9, 0x28($s0)
/* 1274 */ sub.s  $f14, $f16, $f14
/* 1278 */ addu   $t6, $t9, $v1
/* 127C */ mul.s  $f12, $f14, $f12
/* 1280 */ trunc.w.s $f12, $f12
/* 1284 */ mfc1   $t8, $f12
/* 1288 */ nop
/* 128C */ sh     $t8, 0x8($t6)
/* 1290 */ lwc1   $f12, -0x4($v0)
/* 1294 */ lw     $t5, 0x28($s0)
/* 1298 */ mul.s  $f12, $f12, $f0
/* 129C */ addu   $t1, $t5, $v1
/* 12A0 */ add.s  $f12, $f12, $f2
/* 12A4 */ trunc.w.s $f12, $f12
/* 12A8 */ mfc1   $t3, $f12
/* 12AC */ nop
/* 12B0 */ sh     $t3, 0x2($t1)
/* 12B4 */ lw     $t4, 0x28($s0)
/* 12B8 */ addu   $t7, $t4, $v1
/* 12BC */ sb     $a1, 0xC($t7)
/* 12C0 */ lw     $t9, 0x28($s0)
/* 12C4 */ addiu  $a1, $a1, 0x1
/* 12C8 */ addu   $t8, $t9, $v1
/* 12CC */ sb     $s4, 0xD($t8)
/* 12D0 */ lw     $t6, 0x28($s0)
/* 12D4 */ addu   $t2, $t6, $v1
/* 12D8 */ sh     $zero, 0xA($t2)
/* 12DC */ addiu  $v1, $v1, 0xE
/* 12E0 */ addiu  $a3, $a3, 0x100
/* 12E4 */ bne    $a3, $t0, .L10F0
/* 12E8 */ addiu  $s2, $s2, 0x100
/* 12EC */ lw     $ra, 0x34($sp)
/* 12F0 */ lw     $s0, 0x14($sp)
/* 12F4 */ lw     $s1, 0x18($sp)
/* 12F8 */ lw     $s2, 0x1C($sp)
/* 12FC */ lw     $s3, 0x20($sp)
/* 1300 */ lw     $s4, 0x24($sp)
/* 1304 */ lw     $s5, 0x28($sp)
/* 1308 */ lw     $s6, 0x2C($sp)
/* 130C */ jr     $ra
/* 1310 */ addiu  $sp, $sp, 0x38

# contact callback for the player: sends him message 0x60004
glabel Tentacle_touchPlayer
/* 1314 */ lui    $gp, 0x0
/* 1318 */ ori    $gp, $gp, 0x0
/* 131C */ nop
/* 1320 */ addiu  $sp, $sp, -0x20
/* 1324 */ sw     $ra, 0x1C($sp)
/* 1328 */ sw     $gp, 0x18($sp)
/* 132C */ sw     $a1, 0x24($sp)
/* 1330 */ or     $a2, $a0, $zero
/* 1334 */ lw     $t9, GOT_objSendMessage($gp)
/* 1338 */ lui    $a1, 0x6
/* 133C */ ori    $a1, $a1, 0x4
/* 1340 */ lw     $a0, 0x24($sp)
/* 1344 */ jalr   $t9
/* 1348 */ addiu  $a3, $zero, 0x1
/* 134C */ lw     $gp, 0x18($sp)
/* 1350 */ lw     $ra, 0x1C($sp)
/* 1354 */ addiu  $sp, $sp, 0x20
/* 1358 */ jr     $ra
/* 135C */ nop

# export 1
glabel Tentacle_control
/* 1360 */ lui    $gp, 0x0
/* 1364 */ ori    $gp, $gp, 0x0
/* 1368 */ nop
/* 136C */ addiu  $sp, $sp, -0x90
/* 1370 */ sw     $s0, 0x30($sp)
/* 1374 */ or     $s0, $a0, $zero
/* 1378 */ sw     $ra, 0x3C($sp)
/* 137C */ sw     $gp, 0x38($sp)
/* 1380 */ sw     $s1, 0x34($sp)
/* 1384 */ lw     $t7, GOT_data($gp)
/* 1388 */ addiu  $t6, $sp, 0x88
/* 138C */ addiu  $t7, $t7, %lo(data_1C)
/* 1390 */ lw     $at, 0x0($t7)
/* 1394 */ lw     $t2, 0x4($t7)
/* 1398 */ sw     $at, 0x0($t6)
/* 139C */ sw     $t2, 0x4($t6)
/* 13A0 */ lw     $s1, 0xB8($s0)
/* 13A4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 13A8 */ lw     $v1, 0x4C($s0)
/* 13AC */ lw     $t3, 0x3F4($s1)
/* 13B0 */ sw     $v1, 0x84($sp)
/* 13B4 */ jalr   $t9
/* 13B8 */ sw     $t3, 0x7C($sp)
/* 13BC */ sw     $v0, 0x74($sp)
/* 13C0 */ lb     $t5, 0xAD($s0)
/* 13C4 */ lw     $t4, 0x7C($s0)
/* 13C8 */ lw     $gp, 0x38($sp)
/* 13CC */ sll    $t9, $t5, 2
/* 13D0 */ addu   $t8, $t4, $t9
/* 13D4 */ lw     $t6, 0x0($t8)
/* 13D8 */ lw     $v1, 0x84($sp)
/* 13DC */ sw     $t6, 0x70($sp)
/* 13E0 */ lw     $t7, 0xDC($s0)
/* 13E4 */ bnel   $t7, $zero, .L1B0C
/* 13E8 */ lw     $ra, 0x3C($sp)
/* 13EC */ beql   $v0, $zero, .L1B0C
/* 13F0 */ lw     $ra, 0x3C($sp)
/* 13F4 */ lw     $t2, 0xE0($s0)
/* 13F8 */ bnez   $t2, .L144C
/* 13FC */ nop
/* 1400 */ lwc1   $f4, 0x8($v1)
/* 1404 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 1408 */ or     $a1, $s0, $zero
/* 140C */ swc1   $f4, 0xC($s0)
/* 1410 */ lwc1   $f6, 0xC($v1)
/* 1414 */ addiu  $a2, $zero, -0x1
/* 1418 */ swc1   $f6, 0x10($s0)
/* 141C */ lwc1   $f8, 0x10($v1)
/* 1420 */ swc1   $f8, 0x14($s0)
/* 1424 */ lw     $t3, 0x0($t3)
/* 1428 */ lb     $a0, 0x2E($v1)
/* 142C */ lw     $t5, 0x0($t3)
/* 1430 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 1434 */ jalr   $t9
/* 1438 */ nop
/* 143C */ lw     $gp, 0x38($sp)
/* 1440 */ addiu  $t4, $zero, 0x1
/* 1444 */ b      .L1B08
/* 1448 */ sw     $t4, 0xE0($s0)
.L144C:
/* 144C */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 1450 */ or     $a0, $s0, $zero
/* 1454 */ or     $a1, $s1, $zero
/* 1458 */ lw     $t8, 0x0($t8)
/* 145C */ or     $a2, $zero, $zero
/* 1460 */ lw     $t6, 0x0($t8)
/* 1464 */ lw     $t9, 0x30($t6)  # gDLL_baddiecontrol[11]
/* 1468 */ jalr   $t9
/* 146C */ nop
/* 1470 */ beqz   $v0, .L1B08
/* 1474 */ lw     $gp, 0x38($sp)
/* 1478 */ lw     $v1, 0x7C($sp)
/* 147C */ lb     $t2, 0x477($v1)
/* 1480 */ bltzl  $t2, .L14BC
/* 1484 */ lw     $v1, 0x7C($sp)
/* 1488 */ lw     $t9, GOT_objAddContactCallback($gp)
/* 148C */ lw     $a2, GOT_text($gp)
/* 1490 */ or     $a0, $s0, $zero
/* 1494 */ lw     $a1, 0x74($sp)
/* 1498 */ jalr   $t9
/* 149C */ addiu  $a2, $a2, %lo(Tentacle_touchPlayer)
/* 14A0 */ beqz   $v0, .L14B8
/* 14A4 */ lw     $gp, 0x38($sp)
/* 14A8 */ lw     $t3, 0x7C($sp)
/* 14AC */ lbu    $t4, 0x477($t3)
/* 14B0 */ ori    $t8, $t4, 0x80
/* 14B4 */ sb     $t8, 0x477($t3)
.L14B8:
/* 14B8 */ lw     $v1, 0x7C($sp)
.L14BC:
/* 14BC */ lhu    $v0, 0x47A($v1)
/* 14C0 */ beqz   $v0, .L15C4
/* 14C4 */ nop
/* 14C8 */ lw     $at, GOT_D_8008C958($gp)
/* 14CC */ mtc1   $v0, $f10
/* 14D0 */ lwc1   $f0, 0x0($at)
/* 14D4 */ bgez   $v0, .L14EC
/* 14D8 */ cvt.s.w $f12, $f10
/* 14DC */ lui    $at, 0x4F80
/* 14E0 */ mtc1   $at, $f16
/* 14E4 */ nop
/* 14E8 */ add.s  $f12, $f12, $f16
.L14EC:
/* 14EC */ c.lt.s $f0, $f12
/* 14F0 */ nop
/* 14F4 */ bc1f   .L15BC
/* 14F8 */ nop
/* 14FC */ sub.s  $f18, $f12, $f0
/* 1500 */ addiu  $t9, $zero, 0x1
/* 1504 */ lw     $v0, GOT_data($gp)
/* 1508 */ lui    $at, 0x4F00
/* 150C */ cfc1   $t6, $31
/* 1510 */ ctc1   $t9, $31
/* 1514 */ addiu  $v0, $v0, %lo(data_18)
/* 1518 */ cvt.w.s $f4, $f18
/* 151C */ cfc1   $t9, $31
/* 1520 */ nop
/* 1524 */ andi   $t9, $t9, 0x78
/* 1528 */ beql   $t9, $zero, .L1578
/* 152C */ mfc1   $t9, $f4
/* 1530 */ mtc1   $at, $f4
/* 1534 */ addiu  $t9, $zero, 0x1
/* 1538 */ sub.s  $f4, $f18, $f4
/* 153C */ ctc1   $t9, $31
/* 1540 */ nop
/* 1544 */ cvt.w.s $f4, $f4
/* 1548 */ cfc1   $t9, $31
/* 154C */ nop
/* 1550 */ andi   $t9, $t9, 0x78
/* 1554 */ bnez   $t9, .L156C
/* 1558 */ nop
/* 155C */ mfc1   $t9, $f4
/* 1560 */ lui    $at, 0x8000
/* 1564 */ b      .L1584
/* 1568 */ or     $t9, $t9, $at
.L156C:
/* 156C */ b      .L1584
/* 1570 */ addiu  $t9, $zero, -0x1
/* 1574 */ mfc1   $t9, $f4
.L1578:
/* 1578 */ nop
/* 157C */ bltz   $t9, .L156C
/* 1580 */ nop
.L1584:
/* 1584 */ sh     $t9, 0x47A($v1)
/* 1588 */ ctc1   $t6, $31
/* 158C */ lwc1   $f2, 0x0($v0)
/* 1590 */ mtc1   $zero, $f6
/* 1594 */ nop
/* 1598 */ c.lt.s $f6, $f2
/* 159C */ nop
/* 15A0 */ bc1f   .L164C
/* 15A4 */ nop
/* 15A8 */ lw     $at, GOT_ro($gp)
/* 15AC */ lwc1   $f8, %lo(ro_8C)($at)
/* 15B0 */ sub.s  $f10, $f2, $f8
/* 15B4 */ b      .L164C
/* 15B8 */ swc1   $f10, 0x0($v0)
.L15BC:
/* 15BC */ b      .L164C
/* 15C0 */ sh     $zero, 0x47A($v1)
.L15C4:
/* 15C4 */ lw     $t9, GOT_mathRnd($gp)
/* 15C8 */ or     $a0, $zero, $zero
/* 15CC */ addiu  $a1, $zero, 0xA
/* 15D0 */ jalr   $t9
/* 15D4 */ nop
/* 15D8 */ bnez   $v0, .L1618
/* 15DC */ lw     $gp, 0x38($sp)
/* 15E0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 15E4 */ sw     $zero, 0x10($sp)
/* 15E8 */ sw     $zero, 0x14($sp)
/* 15EC */ lw     $t7, 0x0($t7)
/* 15F0 */ sw     $zero, 0x18($sp)
/* 15F4 */ or     $a0, $s0, $zero
/* 15F8 */ lw     $t2, 0x0($t7)
/* 15FC */ addiu  $a1, $zero, 0xB07
/* 1600 */ addiu  $a2, $zero, 0x7F
/* 1604 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1608 */ or     $a3, $zero, $zero
/* 160C */ jalr   $t9
/* 1610 */ nop
/* 1614 */ lw     $gp, 0x38($sp)
.L1618:
/* 1618 */ lw     $v0, GOT_data($gp)
/* 161C */ lui    $at, 0x3F80
/* 1620 */ mtc1   $at, $f16
/* 1624 */ addiu  $v0, $v0, %lo(data_18)
/* 1628 */ lwc1   $f2, 0x0($v0)
/* 162C */ c.lt.s $f2, $f16
/* 1630 */ nop
/* 1634 */ bc1f   .L164C
/* 1638 */ nop
/* 163C */ lw     $at, GOT_ro($gp)
/* 1640 */ lwc1   $f18, %lo(ro_90)($at)
/* 1644 */ add.s  $f4, $f2, $f18
/* 1648 */ swc1   $f4, 0x0($v0)
.L164C:
/* 164C */ lw     $t9, GOT_sinTable($gp)
/* 1650 */ lw     $v1, 0x7C($sp)
/* 1654 */ jalr   $t9
/* 1658 */ lh     $a0, 0x474($v1)
/* 165C */ lui    $at, 0x3F00
/* 1660 */ mtc1   $at, $f2
/* 1664 */ lw     $gp, 0x38($sp)
/* 1668 */ lw     $a0, 0x70($sp)
/* 166C */ mul.s  $f6, $f0, $f2
/* 1670 */ lw     $t9, GOT_modelSetMorphAmount($gp)
/* 1674 */ or     $a1, $zero, $zero
/* 1678 */ add.s  $f8, $f6, $f2
/* 167C */ mfc1   $a2, $f8
/* 1680 */ jalr   $t9
/* 1684 */ nop
/* 1688 */ lw     $gp, 0x38($sp)
/* 168C */ or     $a0, $s0, $zero
/* 1690 */ lw     $t9, GOT_text($gp)
/* 1694 */ addiu  $t9, $t9, %lo(Tentacle_updateArms)
/* 1698 */ jalr   $t9
/* 169C */ nop
/* 16A0 */ lbu    $t5, 0x3B4($s1)
/* 16A4 */ lw     $gp, 0x38($sp)
/* 16A8 */ bnel   $t5, $zero, .L176C
/* 16AC */ lhu    $t8, 0x3E2($s1)
/* 16B0 */ lhu    $t4, 0x3E2($s1)
/* 16B4 */ or     $a0, $s0, $zero
/* 16B8 */ or     $a1, $s1, $zero
/* 16BC */ mtc1   $t4, $f10
/* 16C0 */ lui    $at, 0x4F80
/* 16C4 */ bgez   $t4, .L16D8
/* 16C8 */ cvt.s.w $f10, $f10
/* 16CC */ mtc1   $at, $f16
/* 16D0 */ nop
/* 16D4 */ add.s  $f10, $f10, $f16
.L16D8:
/* 16D8 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 16DC */ mfc1   $a2, $f10
/* 16E0 */ ori    $a3, $zero, 0x8000
/* 16E4 */ lw     $t8, 0x0($t8)
/* 16E8 */ lw     $t3, 0x0($t8)
/* 16EC */ lw     $t9, 0x48($t3)  # gDLL_baddiecontrol[17]
/* 16F0 */ jalr   $t9
/* 16F4 */ nop
/* 16F8 */ beqz   $v0, .L17D8
/* 16FC */ lw     $gp, 0x38($sp)
/* 1700 */ lh     $a3, 0x39E($s1)
/* 1704 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1708 */ addiu  $t6, $zero, -0x1
/* 170C */ sw     $t6, 0x20($sp)
/* 1710 */ lw     $t7, 0x0($t7)
/* 1714 */ sw     $v0, 0x6C($sp)
/* 1718 */ sw     $zero, 0x1C($sp)
/* 171C */ sw     $zero, 0x18($sp)
/* 1720 */ sw     $zero, 0x14($sp)
/* 1724 */ sw     $zero, 0x10($sp)
/* 1728 */ lw     $t2, 0x0($t7)
/* 172C */ or     $a0, $s0, $zero
/* 1730 */ or     $a1, $s1, $zero
/* 1734 */ lw     $t9, 0x28($t2)  # gDLL_baddiecontrol[9]
/* 1738 */ addiu  $a2, $s1, 0x34C
/* 173C */ jalr   $t9
/* 1740 */ nop
/* 1744 */ lw     $v1, 0x6C($sp)
/* 1748 */ lw     $gp, 0x38($sp)
/* 174C */ addiu  $t5, $zero, 0x1
/* 1750 */ addiu  $t4, $zero, 0x2
/* 1754 */ sb     $zero, 0x33D($s1)
/* 1758 */ sh     $t5, 0x3B6($s1)
/* 175C */ sb     $t4, 0x3B4($s1)
/* 1760 */ b      .L17D8
/* 1764 */ sw     $v1, 0x2C8($s1)
/* 1768 */ lhu    $t8, 0x3E2($s1)
.L176C:
/* 176C */ or     $a0, $s0, $zero
/* 1770 */ or     $a1, $s1, $zero
/* 1774 */ mtc1   $t8, $f18
/* 1778 */ lui    $at, 0x4F80
/* 177C */ bgez   $t8, .L1790
/* 1780 */ cvt.s.w $f4, $f18
/* 1784 */ mtc1   $at, $f6
/* 1788 */ nop
/* 178C */ add.s  $f4, $f4, $f6
.L1790:
/* 1790 */ lw     $at, GOT_ro($gp)
/* 1794 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 1798 */ addiu  $a3, $zero, 0x1
/* 179C */ lwc1   $f8, %lo(ro_94)($at)
/* 17A0 */ lw     $t3, 0x0($t3)
/* 17A4 */ mul.s  $f10, $f4, $f8
/* 17A8 */ lw     $t6, 0x0($t3)
/* 17AC */ lw     $t9, 0x44($t6)  # gDLL_baddiecontrol[16]
/* 17B0 */ mfc1   $a2, $f10
/* 17B4 */ jalr   $t9
/* 17B8 */ nop
/* 17BC */ beqz   $v0, .L17D8
/* 17C0 */ lw     $gp, 0x38($sp)
/* 17C4 */ addiu  $t7, $zero, 0x2
/* 17C8 */ sw     $zero, 0x2C8($s1)
/* 17CC */ sb     $zero, 0x33D($s1)
/* 17D0 */ sh     $t7, 0x3B6($s1)
/* 17D4 */ sb     $zero, 0x3B4($s1)
.L17D8:
/* 17D8 */ lw     $v0, 0x2C8($s1)
/* 17DC */ addiu  $t2, $s1, 0x34C
/* 17E0 */ sw     $t2, 0x4C($sp)
/* 17E4 */ beqz   $v0, .L1854
/* 17E8 */ nop
/* 17EC */ lwc1   $f16, 0x18($v0)
/* 17F0 */ lwc1   $f18, 0x18($s0)
/* 17F4 */ lw     $t9, GOT_sqrtf($gp)
/* 17F8 */ sub.s  $f6, $f16, $f18
/* 17FC */ swc1   $f6, 0x60($sp)
/* 1800 */ lw     $t5, 0x2C8($s1)
/* 1804 */ lwc1   $f8, 0x1C($s0)
/* 1808 */ lwc1   $f4, 0x1C($t5)
/* 180C */ sub.s  $f10, $f4, $f8
/* 1810 */ lwc1   $f4, 0x60($sp)
/* 1814 */ swc1   $f10, 0x64($sp)
/* 1818 */ lw     $t4, 0x2C8($s1)
/* 181C */ lwc1   $f18, 0x20($s0)
/* 1820 */ mul.s  $f8, $f4, $f4
/* 1824 */ lwc1   $f16, 0x20($t4)
/* 1828 */ lwc1   $f10, 0x64($sp)
/* 182C */ sub.s  $f6, $f16, $f18
/* 1830 */ mul.s  $f16, $f10, $f10
/* 1834 */ swc1   $f6, 0x68($sp)
/* 1838 */ lwc1   $f6, 0x68($sp)
/* 183C */ mul.s  $f4, $f6, $f6
/* 1840 */ add.s  $f18, $f8, $f16
/* 1844 */ jalr   $t9
/* 1848 */ add.s  $f12, $f4, $f18
/* 184C */ lw     $gp, 0x38($sp)
/* 1850 */ swc1   $f0, 0x2B8($s1)
.L1854:
/* 1854 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 1858 */ lh     $a3, 0x39E($s1)
/* 185C */ sw     $zero, 0x1C($sp)
/* 1860 */ lw     $t8, 0x0($t8)
/* 1864 */ sw     $zero, 0x18($sp)
/* 1868 */ sw     $zero, 0x14($sp)
/* 186C */ sw     $zero, 0x10($sp)
/* 1870 */ lw     $t3, 0x0($t8)
/* 1874 */ or     $a0, $s0, $zero
/* 1878 */ or     $a1, $s1, $zero
/* 187C */ lw     $t9, 0x54($t3)  # gDLL_baddiecontrol[20]
/* 1880 */ lw     $a2, 0x4C($sp)
/* 1884 */ jalr   $t9
/* 1888 */ nop
/* 188C */ lb     $t6, 0x348($s1)
/* 1890 */ lw     $gp, 0x38($sp)
/* 1894 */ addiu  $t7, $zero, 0x1
/* 1898 */ blez   $t6, .L1A7C
/* 189C */ addiu  $t2, $s1, 0x3A8
/* 18A0 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 18A4 */ lh     $a3, 0x39E($s1)
/* 18A8 */ lw     $t5, GOT_bss($gp)
/* 18AC */ lw     $t4, 0x0($t4)
/* 18B0 */ sw     $t2, 0x1C($sp)
/* 18B4 */ addiu  $t5, $t5, %lo(bss_120)
/* 18B8 */ sw     $t5, 0x20($sp)
/* 18BC */ sw     $t7, 0x18($sp)
/* 18C0 */ sw     $zero, 0x14($sp)
/* 18C4 */ sw     $zero, 0x10($sp)
/* 18C8 */ lw     $t8, 0x0($t4)
/* 18CC */ or     $a0, $s0, $zero
/* 18D0 */ or     $a1, $s1, $zero
/* 18D4 */ lw     $t9, 0x50($t8)  # gDLL_baddiecontrol[19]
/* 18D8 */ lw     $a2, 0x4C($sp)
/* 18DC */ jalr   $t9
/* 18E0 */ nop
/* 18E4 */ beqz   $v0, .L1A7C
/* 18E8 */ lw     $gp, 0x38($sp)
/* 18EC */ lw     $t3, 0x7C($sp)
/* 18F0 */ lw     $t6, 0x478($t3)
/* 18F4 */ srl    $t7, $t6, 25
/* 18F8 */ sll    $t2, $t7, 4
/* 18FC */ subu   $t2, $t2, $t7
/* 1900 */ sll    $t2, $t2, 2
/* 1904 */ sh     $t2, 0x47A($t3)
/* 1908 */ lw     $t5, 0x74($sp)
/* 190C */ lw     $a0, 0xC8($t5)
/* 1910 */ lw     $t4, 0x68($a0)
/* 1914 */ lw     $t8, 0x0($t4)
/* 1918 */ lw     $t9, 0x50($t8)
/* 191C */ jalr   $t9
/* 1920 */ nop
/* 1924 */ slti   $at, $v0, 0x4
/* 1928 */ lw     $gp, 0x38($sp)
/* 192C */ bnez   $at, .L1938
/* 1930 */ or     $v1, $v0, $zero
/* 1934 */ addiu  $v1, $zero, 0x3
.L1938:
/* 1938 */ sll    $t6, $v1, 1
/* 193C */ addiu  $t7, $sp, 0x88
/* 1940 */ addu   $t1, $t6, $t7
/* 1944 */ lh     $t2, 0x0($t1)
/* 1948 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 194C */ lw     $at, GOT_bss($gp)
/* 1950 */ mtc1   $t2, $f10
/* 1954 */ lw     $t5, 0x0($t5)
/* 1958 */ addiu  $t3, $zero, -0x1
/* 195C */ cvt.s.w $f8, $f10
/* 1960 */ sw     $t3, 0x10($sp)
/* 1964 */ sw     $t1, 0x4C($sp)
/* 1968 */ sw     $zero, 0x14($sp)
/* 196C */ lw     $a2, GOT_bss($gp)
/* 1970 */ lui    $a3, 0x20
/* 1974 */ swc1   $f8, %lo(bss_128)($at)
/* 1978 */ lw     $t4, 0x0($t5)
/* 197C */ ori    $a3, $a3, 0x1
/* 1980 */ or     $a0, $s0, $zero
/* 1984 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1988 */ addiu  $a1, $zero, 0x323
/* 198C */ addiu  $a2, $a2, %lo(bss_120)
/* 1990 */ jalr   $t9
/* 1994 */ nop
/* 1998 */ lw     $gp, 0x38($sp)
/* 199C */ lwc1   $f6, 0xC($s0)
/* 19A0 */ lw     $t1, 0x4C($sp)
/* 19A4 */ lw     $at, GOT_bss($gp)
/* 19A8 */ addiu  $t0, $zero, 0x3
/* 19AC */ lwc1   $f16, %lo(bss_12C)($at)
/* 19B0 */ sub.s  $f4, $f16, $f6
/* 19B4 */ swc1   $f4, %lo(bss_12C)($at)
/* 19B8 */ lw     $at, GOT_bss($gp)
/* 19BC */ lwc1   $f10, 0x10($s0)
/* 19C0 */ lwc1   $f18, %lo(bss_130)($at)
/* 19C4 */ sub.s  $f8, $f18, $f10
/* 19C8 */ swc1   $f8, %lo(bss_130)($at)
/* 19CC */ lw     $at, GOT_bss($gp)
/* 19D0 */ lwc1   $f6, 0x14($s0)
/* 19D4 */ lwc1   $f16, %lo(bss_134)($at)
/* 19D8 */ sub.s  $f4, $f16, $f6
/* 19DC */ swc1   $f4, %lo(bss_134)($at)
/* 19E0 */ lh     $t8, 0x0($t1)
/* 19E4 */ lw     $at, GOT_bss($gp)
/* 19E8 */ mtc1   $t8, $f18
/* 19EC */ nop
/* 19F0 */ cvt.s.w $f10, $f18
/* 19F4 */ swc1   $f10, %lo(bss_128)($at)
.L19F8:
/* 19F8 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 19FC */ addiu  $t6, $zero, -0x1
/* 1A00 */ sw     $t6, 0x10($sp)
/* 1A04 */ lw     $t7, 0x0($t7)
/* 1A08 */ sw     $zero, 0x14($sp)
/* 1A0C */ sw     $t0, 0x5C($sp)
/* 1A10 */ lw     $t2, 0x0($t7)
/* 1A14 */ lw     $a2, GOT_bss($gp)
/* 1A18 */ or     $a0, $s0, $zero
/* 1A1C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1A20 */ addiu  $a1, $zero, 0x324
/* 1A24 */ addiu  $a3, $zero, 0x2
/* 1A28 */ jalr   $t9
/* 1A2C */ addiu  $a2, $a2, %lo(bss_120)
/* 1A30 */ lw     $t0, 0x5C($sp)
/* 1A34 */ lw     $gp, 0x38($sp)
/* 1A38 */ or     $v1, $t0, $zero
/* 1A3C */ bnez   $t0, .L19F8
/* 1A40 */ addiu  $t0, $t0, -0x1
/* 1A44 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1A48 */ sw     $zero, 0x10($sp)
/* 1A4C */ sw     $zero, 0x14($sp)
/* 1A50 */ lw     $t3, 0x0($t3)
/* 1A54 */ sw     $zero, 0x18($sp)
/* 1A58 */ or     $a0, $s0, $zero
/* 1A5C */ lw     $t5, 0x0($t3)
/* 1A60 */ addiu  $a1, $zero, 0xB06
/* 1A64 */ addiu  $a2, $zero, 0x7F
/* 1A68 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1A6C */ or     $a3, $zero, $zero
/* 1A70 */ jalr   $t9
/* 1A74 */ nop
/* 1A78 */ lw     $gp, 0x38($sp)
.L1A7C:
/* 1A7C */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 1A80 */ or     $a0, $s0, $zero
/* 1A84 */ or     $a1, $s1, $zero
/* 1A88 */ lw     $t4, 0x0($t4)
/* 1A8C */ addiu  $a2, $zero, 0x0
/* 1A90 */ addiu  $a3, $zero, -0x1
/* 1A94 */ lw     $t8, 0x0($t4)
/* 1A98 */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 1A9C */ jalr   $t9
/* 1AA0 */ nop
/* 1AA4 */ lw     $gp, 0x38($sp)
/* 1AA8 */ lw     $t6, 0xC0($s0)
/* 1AAC */ or     $a0, $s0, $zero
/* 1AB0 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1AB4 */ lw     $t7, GOT_bss($gp)
/* 1AB8 */ lw     $t2, GOT_bss($gp)
/* 1ABC */ sw     $t6, 0x3AC($s1)
/* 1AC0 */ sw     $zero, 0xC0($s0)
/* 1AC4 */ lw     $t3, 0x0($t3)
/* 1AC8 */ lw     $at, GOT_D_8008C958($gp)
/* 1ACC */ addiu  $t7, $t7, %lo(bss_0)
/* 1AD0 */ addiu  $t2, $t2, %lo(bss_8)
/* 1AD4 */ sw     $t2, 0x14($sp)
/* 1AD8 */ sw     $t7, 0x10($sp)
/* 1ADC */ lw     $t5, 0x0($t3)
/* 1AE0 */ lwc1   $f0, 0x0($at)
/* 1AE4 */ or     $a1, $s1, $zero
/* 1AE8 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 1AEC */ mfc1   $a2, $f0
/* 1AF0 */ mfc1   $a3, $f0
/* 1AF4 */ jalr   $t9
/* 1AF8 */ nop
/* 1AFC */ lw     $t4, 0x3AC($s1)
/* 1B00 */ lw     $gp, 0x38($sp)
/* 1B04 */ sw     $t4, 0xC0($s0)
.L1B08:
/* 1B08 */ lw     $ra, 0x3C($sp)
.L1B0C:
/* 1B0C */ lw     $s0, 0x30($sp)
/* 1B10 */ lw     $s1, 0x34($sp)
/* 1B14 */ jr     $ra
/* 1B18 */ addiu  $sp, $sp, 0x90

# export 2
glabel Tentacle_update
/* 1B1C */ sw     $a0, 0x0($sp)
/* 1B20 */ jr     $ra
/* 1B24 */ nop

# one segment of an arm as a flat textured strip facing the camera
glabel Tentacle_drawSegment
/* 1B28 */ lui    $gp, 0x0
/* 1B2C */ ori    $gp, $gp, 0x0
/* 1B30 */ nop
/* 1B34 */ addiu  $sp, $sp, -0xA0
/* 1B38 */ sw     $s1, 0x2C($sp)
/* 1B3C */ sw     $s0, 0x28($sp)
/* 1B40 */ or     $s0, $a1, $zero
/* 1B44 */ or     $s1, $a2, $zero
/* 1B48 */ sw     $ra, 0x34($sp)
/* 1B4C */ sw     $gp, 0x30($sp)
/* 1B50 */ sw     $a0, 0xA0($sp)
/* 1B54 */ sw     $a3, 0xAC($sp)
/* 1B58 */ lw     $t9, GOT_func_800038CC($gp)
/* 1B5C */ jalr   $t9
/* 1B60 */ nop
/* 1B64 */ lw     $gp, 0x30($sp)
/* 1B68 */ sw     $v0, 0x98($sp)
/* 1B6C */ lwc1   $f4, 0x0($s0)
/* 1B70 */ lw     $at, GOT_D_80092A70($gp)
/* 1B74 */ lwc1   $f10, 0x8($s0)
/* 1B78 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1B7C */ lwc1   $f6, 0x0($at)
/* 1B80 */ lw     $at, GOT_D_80092A74($gp)
/* 1B84 */ lw     $a2, 0x4($s0)
/* 1B88 */ sub.s  $f8, $f4, $f6
/* 1B8C */ lwc1   $f4, 0x0($at)
/* 1B90 */ addiu  $t6, $sp, 0x90
/* 1B94 */ addiu  $t7, $sp, 0x8C
/* 1B98 */ sub.s  $f6, $f10, $f4
/* 1B9C */ mfc1   $a1, $f8
/* 1BA0 */ addiu  $t8, $sp, 0x88
/* 1BA4 */ sw     $t8, 0x18($sp)
/* 1BA8 */ mfc1   $a3, $f6
/* 1BAC */ sw     $t7, 0x14($sp)
/* 1BB0 */ sw     $t6, 0x10($sp)
/* 1BB4 */ jalr   $t9
/* 1BB8 */ or     $a0, $v0, $zero
/* 1BBC */ lw     $gp, 0x30($sp)
/* 1BC0 */ addiu  $v0, $s0, 0x10
/* 1BC4 */ lwc1   $f8, 0x0($v0)
/* 1BC8 */ lw     $at, GOT_D_80092A70($gp)
/* 1BCC */ lwc1   $f6, 0x8($v0)
/* 1BD0 */ lw     $a2, 0x4($v0)
/* 1BD4 */ lwc1   $f10, 0x0($at)
/* 1BD8 */ lw     $at, GOT_D_80092A74($gp)
/* 1BDC */ addiu  $t9, $sp, 0x84
/* 1BE0 */ sub.s  $f4, $f8, $f10
/* 1BE4 */ lwc1   $f8, 0x0($at)
/* 1BE8 */ sw     $t9, 0x10($sp)
/* 1BEC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1BF0 */ sub.s  $f10, $f6, $f8
/* 1BF4 */ mfc1   $a1, $f4
/* 1BF8 */ addiu  $t1, $sp, 0x80
/* 1BFC */ addiu  $t2, $sp, 0x7C
/* 1C00 */ mfc1   $a3, $f10
/* 1C04 */ sw     $t2, 0x18($sp)
/* 1C08 */ sw     $t1, 0x14($sp)
/* 1C0C */ jalr   $t9
/* 1C10 */ lw     $a0, 0x98($sp)
/* 1C14 */ lui    $at, 0xC120
/* 1C18 */ mtc1   $at, $f2
/* 1C1C */ lwc1   $f16, 0x88($sp)
/* 1C20 */ lw     $gp, 0x30($sp)
/* 1C24 */ lwc1   $f18, 0x7C($sp)
/* 1C28 */ c.lt.s $f2, $f16
/* 1C2C */ addiu  $a3, $sp, 0x6C
/* 1C30 */ addiu  $t3, $sp, 0x68
/* 1C34 */ bc1fl  .L1C50
/* 1C38 */ c.lt.s $f2, $f16
/* 1C3C */ c.lt.s $f2, $f18
/* 1C40 */ nop
/* 1C44 */ bc1tl  .L22F0
/* 1C48 */ lw     $ra, 0x34($sp)
/* 1C4C */ c.lt.s $f2, $f16
.L1C50:
/* 1C50 */ lwc1   $f18, 0x7C($sp)
/* 1C54 */ bc1fl  .L1CA8
/* 1C58 */ c.lt.s $f2, $f18
/* 1C5C */ sub.s  $f4, $f2, $f16
/* 1C60 */ lwc1   $f12, 0x90($sp)
/* 1C64 */ lwc1   $f8, 0x84($sp)
/* 1C68 */ sub.s  $f6, $f18, $f16
/* 1C6C */ lwc1   $f14, 0x8C($sp)
/* 1C70 */ mov.s  $f16, $f2
/* 1C74 */ sub.s  $f10, $f8, $f12
/* 1C78 */ div.s  $f0, $f4, $f6
/* 1C7C */ lwc1   $f6, 0x80($sp)
/* 1C80 */ sub.s  $f8, $f6, $f14
/* 1C84 */ mul.s  $f4, $f10, $f0
/* 1C88 */ nop
/* 1C8C */ mul.s  $f10, $f8, $f0
/* 1C90 */ add.s  $f12, $f12, $f4
/* 1C94 */ add.s  $f14, $f14, $f10
/* 1C98 */ swc1   $f12, 0x90($sp)
/* 1C9C */ b      .L1CF4
/* 1CA0 */ swc1   $f14, 0x8C($sp)
/* 1CA4 */ c.lt.s $f2, $f18
.L1CA8:
/* 1CA8 */ nop
/* 1CAC */ bc1f   .L1CF4
/* 1CB0 */ nop
/* 1CB4 */ sub.s  $f4, $f2, $f18
/* 1CB8 */ lwc1   $f12, 0x90($sp)
/* 1CBC */ lwc1   $f8, 0x84($sp)
/* 1CC0 */ sub.s  $f6, $f16, $f18
/* 1CC4 */ lwc1   $f14, 0x8C($sp)
/* 1CC8 */ swc1   $f2, 0x7C($sp)
/* 1CCC */ sub.s  $f10, $f12, $f8
/* 1CD0 */ div.s  $f0, $f4, $f6
/* 1CD4 */ mul.s  $f4, $f10, $f0
/* 1CD8 */ lwc1   $f10, 0x80($sp)
/* 1CDC */ add.s  $f6, $f8, $f4
/* 1CE0 */ sub.s  $f8, $f14, $f10
/* 1CE4 */ swc1   $f6, 0x84($sp)
/* 1CE8 */ mul.s  $f4, $f8, $f0
/* 1CEC */ add.s  $f6, $f10, $f4
/* 1CF0 */ swc1   $f6, 0x80($sp)
.L1CF4:
/* 1CF4 */ lw     $t9, GOT_camGetPointOnScreen($gp)
/* 1CF8 */ mfc1   $a2, $f16
/* 1CFC */ lwc1   $f12, 0x90($sp)
/* 1D00 */ lwc1   $f14, 0x8C($sp)
/* 1D04 */ sw     $t3, 0x10($sp)
/* 1D08 */ sw     $zero, 0x14($sp)
/* 1D0C */ jalr   $t9
/* 1D10 */ swc1   $f16, 0x88($sp)
/* 1D14 */ beqz   $v0, .L22EC
/* 1D18 */ lw     $gp, 0x30($sp)
/* 1D1C */ lwc1   $f18, 0x7C($sp)
/* 1D20 */ lw     $t9, GOT_camGetPointOnScreen($gp)
/* 1D24 */ addiu  $t4, $sp, 0x60
/* 1D28 */ mfc1   $a2, $f18
/* 1D2C */ sw     $t4, 0x10($sp)
/* 1D30 */ lwc1   $f12, 0x84($sp)
/* 1D34 */ lwc1   $f14, 0x80($sp)
/* 1D38 */ addiu  $a3, $sp, 0x64
/* 1D3C */ jalr   $t9
/* 1D40 */ sw     $zero, 0x14($sp)
/* 1D44 */ beqz   $v0, .L22EC
/* 1D48 */ lw     $gp, 0x30($sp)
/* 1D4C */ lwc1   $f8, 0x64($sp)
/* 1D50 */ lwc1   $f10, 0x6C($sp)
/* 1D54 */ lwc1   $f4, 0x60($sp)
/* 1D58 */ lwc1   $f6, 0x68($sp)
/* 1D5C */ sub.s  $f0, $f8, $f10
/* 1D60 */ sub.s  $f2, $f4, $f6
/* 1D64 */ mul.s  $f8, $f0, $f0
/* 1D68 */ mtc1   $zero, $f4
/* 1D6C */ swc1   $f0, 0x74($sp)
/* 1D70 */ mul.s  $f10, $f2, $f2
/* 1D74 */ swc1   $f2, 0x70($sp)
/* 1D78 */ add.s  $f12, $f8, $f10
/* 1D7C */ c.lt.s $f4, $f12
/* 1D80 */ nop
/* 1D84 */ bc1f   .L1DCC
/* 1D88 */ nop
/* 1D8C */ lw     $t9, GOT_sqrtf($gp)
/* 1D90 */ jalr   $t9
/* 1D94 */ nop
/* 1D98 */ lui    $at, 0x4040
/* 1D9C */ mtc1   $at, $f8
/* 1DA0 */ lwc1   $f6, 0xC($s0)
/* 1DA4 */ lwc1   $f4, 0x74($sp)
/* 1DA8 */ lw     $gp, 0x30($sp)
/* 1DAC */ mul.s  $f10, $f6, $f8
/* 1DB0 */ lwc1   $f8, 0x70($sp)
/* 1DB4 */ div.s  $f14, $f10, $f0
/* 1DB8 */ mul.s  $f6, $f4, $f14
/* 1DBC */ nop
/* 1DC0 */ mul.s  $f10, $f8, $f14
/* 1DC4 */ swc1   $f6, 0x74($sp)
/* 1DC8 */ swc1   $f10, 0x70($sp)
.L1DCC:
/* 1DCC */ lw     $at, GOT_D_80092A70($gp)
/* 1DD0 */ lwc1   $f4, 0x0($s0)
/* 1DD4 */ lwc1   $f10, 0x8($s0)
/* 1DD8 */ lwc1   $f6, 0x0($at)
/* 1DDC */ lw     $at, GOT_D_80092A74($gp)
/* 1DE0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1DE4 */ sub.s  $f8, $f4, $f6
/* 1DE8 */ lwc1   $f4, 0x0($at)
/* 1DEC */ lw     $a2, 0x4($s0)
/* 1DF0 */ addiu  $t5, $sp, 0x90
/* 1DF4 */ sub.s  $f6, $f10, $f4
/* 1DF8 */ mfc1   $a1, $f8
/* 1DFC */ addiu  $t6, $sp, 0x8C
/* 1E00 */ addiu  $t7, $sp, 0x88
/* 1E04 */ mfc1   $a3, $f6
/* 1E08 */ sw     $t7, 0x18($sp)
/* 1E0C */ sw     $t6, 0x14($sp)
/* 1E10 */ sw     $t5, 0x10($sp)
/* 1E14 */ jalr   $t9
/* 1E18 */ lw     $a0, 0x98($sp)
/* 1E1C */ lw     $gp, 0x30($sp)
/* 1E20 */ lwc1   $f12, 0x74($sp)
/* 1E24 */ lwc1   $f14, 0x70($sp)
/* 1E28 */ lw     $t9, GOT_arctan2Table($gp)
/* 1E2C */ jalr   $t9
/* 1E30 */ nop
/* 1E34 */ lwc1   $f2, 0x70($sp)
/* 1E38 */ lwc1   $f8, 0x90($sp)
/* 1E3C */ lw     $gp, 0x30($sp)
/* 1E40 */ lw     $t8, 0xB0($sp)
/* 1E44 */ add.s  $f10, $f8, $f2
/* 1E48 */ lw     $t4, GOT_bss($gp)
/* 1E4C */ lw     $s0, 0xB4($sp)
/* 1E50 */ sll    $t9, $t8, 4
/* 1E54 */ trunc.w.s $f4, $f10
/* 1E58 */ lw     $t4, %lo(bss_14)($t4)
/* 1E5C */ subu   $t9, $t9, $t8
/* 1E60 */ addu   $t2, $t9, $s0
/* 1E64 */ mfc1   $t6, $f4
/* 1E68 */ sll    $t3, $t2, 5
/* 1E6C */ lwc1   $f0, 0x74($sp)
/* 1E70 */ sh     $v0, 0x5E($sp)
/* 1E74 */ addu   $v1, $t3, $t4
/* 1E78 */ sh     $t6, 0x0($v1)
/* 1E7C */ lwc1   $f6, 0x8C($sp)
/* 1E80 */ sll    $a0, $v0, 16
/* 1E84 */ ori    $at, $zero, 0x8000
/* 1E88 */ add.s  $f8, $f6, $f0
/* 1E8C */ trunc.w.s $f10, $f8
/* 1E90 */ mfc1   $t8, $f10
/* 1E94 */ nop
/* 1E98 */ sh     $t8, 0x2($v1)
/* 1E9C */ lwc1   $f4, 0x88($sp)
/* 1EA0 */ sra    $t8, $a0, 16
/* 1EA4 */ addu   $a0, $t8, $at
/* 1EA8 */ trunc.w.s $f6, $f4
/* 1EAC */ mfc1   $t1, $f6
/* 1EB0 */ nop
/* 1EB4 */ sh     $t1, 0x4($v1)
/* 1EB8 */ lwc1   $f8, 0x90($sp)
/* 1EBC */ sub.s  $f10, $f8, $f2
/* 1EC0 */ trunc.w.s $f4, $f10
/* 1EC4 */ mfc1   $t3, $f4
/* 1EC8 */ nop
/* 1ECC */ sh     $t3, 0x10($v1)
/* 1ED0 */ lwc1   $f6, 0x8C($sp)
/* 1ED4 */ sub.s  $f8, $f6, $f0
/* 1ED8 */ trunc.w.s $f10, $f8
/* 1EDC */ mfc1   $t5, $f10
/* 1EE0 */ nop
/* 1EE4 */ sh     $t5, 0x12($v1)
/* 1EE8 */ lwc1   $f4, 0x88($sp)
/* 1EEC */ trunc.w.s $f6, $f4
/* 1EF0 */ mfc1   $t7, $f6
/* 1EF4 */ nop
/* 1EF8 */ sh     $t7, 0x14($v1)
/* 1EFC */ lw     $t9, GOT_sinTable($gp)
/* 1F00 */ sw     $v1, 0x58($sp)
/* 1F04 */ jalr   $t9
/* 1F08 */ nop
/* 1F0C */ lui    $at, 0x4400
/* 1F10 */ mtc1   $at, $f8
/* 1F14 */ lui    $at, 0x43D7
/* 1F18 */ mtc1   $at, $f10
/* 1F1C */ lw     $v1, 0x58($sp)
/* 1F20 */ lw     $gp, 0x30($sp)
/* 1F24 */ mul.s  $f4, $f0, $f10
/* 1F28 */ addiu  $t2, $zero, 0x200
/* 1F2C */ addiu  $v0, $v1, 0x10
/* 1F30 */ ori    $at, $zero, 0x8000
/* 1F34 */ sub.s  $f6, $f8, $f4
/* 1F38 */ trunc.w.s $f10, $f6
/* 1F3C */ mfc1   $t1, $f10
/* 1F40 */ nop
/* 1F44 */ sh     $t1, 0x8($v1)
/* 1F48 */ sh     $t2, 0x8($v0)
/* 1F4C */ lw     $t9, GOT_func_800162F4($gp)
/* 1F50 */ lh     $a0, 0x5E($sp)
/* 1F54 */ sw     $v0, 0x40($sp)
/* 1F58 */ jalr   $t9
/* 1F5C */ addu   $a0, $a0, $at
/* 1F60 */ lui    $at, 0x4400
/* 1F64 */ mtc1   $at, $f8
/* 1F68 */ lui    $at, 0x43D7
/* 1F6C */ mtc1   $at, $f4
/* 1F70 */ addiu  $t6, $zero, 0xF
/* 1F74 */ subu   $t7, $t6, $s0
/* 1F78 */ mul.s  $f6, $f0, $f4
/* 1F7C */ lui    $at, 0x4170
/* 1F80 */ addiu  $a0, $zero, 0x1
/* 1F84 */ lw     $v1, 0x58($sp)
/* 1F88 */ lw     $v0, 0x40($sp)
/* 1F8C */ lw     $gp, 0x30($sp)
/* 1F90 */ addiu  $t5, $zero, 0x200
/* 1F94 */ sub.s  $f10, $f8, $f6
/* 1F98 */ mtc1   $t7, $f8
/* 1F9C */ nop
/* 1FA0 */ cvt.s.w $f6, $f8
/* 1FA4 */ trunc.w.s $f4, $f10
/* 1FA8 */ mtc1   $at, $f10
/* 1FAC */ lui    $at, 0x41E8
/* 1FB0 */ div.s  $f2, $f6, $f10
/* 1FB4 */ mfc1   $t4, $f4
/* 1FB8 */ mtc1   $at, $f4
/* 1FBC */ lui    $at, 0x426C
/* 1FC0 */ mtc1   $at, $f6
/* 1FC4 */ sh     $t4, 0xA($v1)
/* 1FC8 */ lui    $at, 0x4F00
/* 1FCC */ sh     $t5, 0xA($v0)
/* 1FD0 */ mul.s  $f8, $f4, $f2
/* 1FD4 */ add.s  $f10, $f8, $f6
/* 1FD8 */ cfc1   $t8, $31
/* 1FDC */ ctc1   $a0, $31
/* 1FE0 */ nop
/* 1FE4 */ cvt.w.s $f4, $f10
/* 1FE8 */ cfc1   $a0, $31
/* 1FEC */ nop
/* 1FF0 */ andi   $a0, $a0, 0x78
/* 1FF4 */ beql   $a0, $zero, .L2044
/* 1FF8 */ mfc1   $a0, $f4
/* 1FFC */ mtc1   $at, $f4
/* 2000 */ addiu  $a0, $zero, 0x1
/* 2004 */ sub.s  $f4, $f10, $f4
/* 2008 */ ctc1   $a0, $31
/* 200C */ nop
/* 2010 */ cvt.w.s $f4, $f4
/* 2014 */ cfc1   $a0, $31
/* 2018 */ nop
/* 201C */ andi   $a0, $a0, 0x78
/* 2020 */ bnez   $a0, .L2038
/* 2024 */ nop
/* 2028 */ mfc1   $a0, $f4
/* 202C */ lui    $at, 0x8000
/* 2030 */ b      .L2050
/* 2034 */ or     $a0, $a0, $at
.L2038:
/* 2038 */ b      .L2050
/* 203C */ addiu  $a0, $zero, -0x1
/* 2040 */ mfc1   $a0, $f4
.L2044:
/* 2044 */ nop
/* 2048 */ bltz   $a0, .L2038
/* 204C */ nop
.L2050:
/* 2050 */ lui    $at, 0x4274
/* 2054 */ ctc1   $t8, $31
/* 2058 */ mtc1   $at, $f8
/* 205C */ lui    $at, 0x42F6
/* 2060 */ mtc1   $at, $f10
/* 2064 */ mul.s  $f6, $f8, $f2
/* 2068 */ addiu  $a1, $zero, 0x1
/* 206C */ sb     $a0, 0xC($v1)
/* 2070 */ lui    $at, 0x4F00
/* 2074 */ add.s  $f4, $f6, $f10
/* 2078 */ cfc1   $t9, $31
/* 207C */ ctc1   $a1, $31
/* 2080 */ nop
/* 2084 */ cvt.w.s $f8, $f4
/* 2088 */ cfc1   $a1, $31
/* 208C */ nop
/* 2090 */ andi   $a1, $a1, 0x78
/* 2094 */ beql   $a1, $zero, .L20E4
/* 2098 */ mfc1   $a1, $f8
/* 209C */ mtc1   $at, $f8
/* 20A0 */ addiu  $a1, $zero, 0x1
/* 20A4 */ sub.s  $f8, $f4, $f8
/* 20A8 */ ctc1   $a1, $31
/* 20AC */ nop
/* 20B0 */ cvt.w.s $f8, $f8
/* 20B4 */ cfc1   $a1, $31
/* 20B8 */ nop
/* 20BC */ andi   $a1, $a1, 0x78
/* 20C0 */ bnez   $a1, .L20D8
/* 20C4 */ nop
/* 20C8 */ mfc1   $a1, $f8
/* 20CC */ lui    $at, 0x8000
/* 20D0 */ b      .L20F0
/* 20D4 */ or     $a1, $a1, $at
.L20D8:
/* 20D8 */ b      .L20F0
/* 20DC */ addiu  $a1, $zero, -0x1
/* 20E0 */ mfc1   $a1, $f8
.L20E4:
/* 20E4 */ nop
/* 20E8 */ bltz   $a1, .L20D8
/* 20EC */ nop
.L20F0:
/* 20F0 */ lui    $at, 0x4120
/* 20F4 */ ctc1   $t9, $31
/* 20F8 */ mtc1   $at, $f6
/* 20FC */ lui    $at, 0x41A8
/* 2100 */ mtc1   $at, $f4
/* 2104 */ mul.s  $f10, $f6, $f2
/* 2108 */ addiu  $a2, $zero, 0x1
/* 210C */ sb     $a1, 0xD($v1)
/* 2110 */ lui    $at, 0x4F00
/* 2114 */ add.s  $f8, $f10, $f4
/* 2118 */ cfc1   $t1, $31
/* 211C */ ctc1   $a2, $31
/* 2120 */ nop
/* 2124 */ cvt.w.s $f6, $f8
/* 2128 */ cfc1   $a2, $31
/* 212C */ nop
/* 2130 */ andi   $a2, $a2, 0x78
/* 2134 */ beql   $a2, $zero, .L2184
/* 2138 */ mfc1   $a2, $f6
/* 213C */ mtc1   $at, $f6
/* 2140 */ addiu  $a2, $zero, 0x1
/* 2144 */ sub.s  $f6, $f8, $f6
/* 2148 */ ctc1   $a2, $31
/* 214C */ nop
/* 2150 */ cvt.w.s $f6, $f6
/* 2154 */ cfc1   $a2, $31
/* 2158 */ nop
/* 215C */ andi   $a2, $a2, 0x78
/* 2160 */ bnez   $a2, .L2178
/* 2164 */ nop
/* 2168 */ mfc1   $a2, $f6
/* 216C */ lui    $at, 0x8000
/* 2170 */ b      .L2190
/* 2174 */ or     $a2, $a2, $at
.L2178:
/* 2178 */ b      .L2190
/* 217C */ addiu  $a2, $zero, -0x1
/* 2180 */ mfc1   $a2, $f6
.L2184:
/* 2184 */ nop
/* 2188 */ bltz   $a2, .L2178
/* 218C */ nop
.L2190:
/* 2190 */ lui    $at, 0x434F
/* 2194 */ ctc1   $t1, $31
/* 2198 */ mtc1   $at, $f10
/* 219C */ lui    $at, 0x4240
/* 21A0 */ mtc1   $at, $f8
/* 21A4 */ mul.s  $f4, $f10, $f2
/* 21A8 */ addiu  $a3, $zero, 0x1
/* 21AC */ sb     $a2, 0xE($v1)
/* 21B0 */ lui    $at, 0x4F00
/* 21B4 */ add.s  $f6, $f4, $f8
/* 21B8 */ cfc1   $t2, $31
/* 21BC */ ctc1   $a3, $31
/* 21C0 */ nop
/* 21C4 */ cvt.w.s $f10, $f6
/* 21C8 */ cfc1   $a3, $31
/* 21CC */ nop
/* 21D0 */ andi   $a3, $a3, 0x78
/* 21D4 */ beql   $a3, $zero, .L2224
/* 21D8 */ mfc1   $a3, $f10
/* 21DC */ mtc1   $at, $f10
/* 21E0 */ addiu  $a3, $zero, 0x1
/* 21E4 */ sub.s  $f10, $f6, $f10
/* 21E8 */ ctc1   $a3, $31
/* 21EC */ nop
/* 21F0 */ cvt.w.s $f10, $f10
/* 21F4 */ cfc1   $a3, $31
/* 21F8 */ nop
/* 21FC */ andi   $a3, $a3, 0x78
/* 2200 */ bnez   $a3, .L2218
/* 2204 */ nop
/* 2208 */ mfc1   $a3, $f10
/* 220C */ lui    $at, 0x8000
/* 2210 */ b      .L2230
/* 2214 */ or     $a3, $a3, $at
.L2218:
/* 2218 */ b      .L2230
/* 221C */ addiu  $a3, $zero, -0x1
/* 2220 */ mfc1   $a3, $f10
.L2224:
/* 2224 */ nop
/* 2228 */ bltz   $a3, .L2218
/* 222C */ nop
.L2230:
/* 2230 */ sb     $a3, 0xF($v1)
/* 2234 */ ctc1   $t2, $31
/* 2238 */ slti   $at, $s0, 0xD
/* 223C */ sb     $a0, 0xC($v0)
/* 2240 */ sb     $a1, 0xD($v0)
/* 2244 */ sb     $a2, 0xE($v0)
/* 2248 */ beqz   $at, .L22EC
/* 224C */ sb     $a3, 0xF($v0)
/* 2250 */ lw     $s0, 0x0($s1)
/* 2254 */ lui    $t4, 0xDC38
/* 2258 */ ori    $t4, $t4, 0xE
/* 225C */ addiu  $t3, $s0, 0x8
/* 2260 */ sw     $t3, 0x0($s1)
/* 2264 */ sw     $t4, 0x0($s0)
/* 2268 */ lw     $t9, GOT_func_800038BC($gp)
/* 226C */ sw     $v1, 0x58($sp)
/* 2270 */ jalr   $t9
/* 2274 */ nop
/* 2278 */ lui    $t0, 0x8000
/* 227C */ addu   $t5, $v0, $t0
/* 2280 */ lw     $gp, 0x30($sp)
/* 2284 */ lw     $v1, 0x58($sp)
/* 2288 */ sw     $t5, 0x4($s0)
/* 228C */ lw     $a0, 0x0($s1)
/* 2290 */ lui    $t7, 0xDB0C
/* 2294 */ lui    $t8, 0x1
/* 2298 */ addiu  $t6, $a0, 0x8
/* 229C */ sw     $t6, 0x0($s1)
/* 22A0 */ sw     $t8, 0x4($a0)
/* 22A4 */ sw     $t7, 0x0($a0)
/* 22A8 */ lw     $a0, 0x0($s1)
/* 22AC */ lui    $t1, 0x100
/* 22B0 */ ori    $t1, $t1, 0x4008
/* 22B4 */ addiu  $t9, $a0, 0x8
/* 22B8 */ sw     $t9, 0x0($s1)
/* 22BC */ addu   $t2, $v1, $t0
/* 22C0 */ sw     $t2, 0x4($a0)
/* 22C4 */ sw     $t1, 0x0($a0)
/* 22C8 */ lw     $a0, 0x0($s1)
/* 22CC */ lui    $t4, 0x600
/* 22D0 */ lui    $t5, 0x602
/* 22D4 */ addiu  $t3, $a0, 0x8
/* 22D8 */ sw     $t3, 0x0($s1)
/* 22DC */ ori    $t5, $t5, 0x604
/* 22E0 */ ori    $t4, $t4, 0x204
/* 22E4 */ sw     $t4, 0x0($a0)
/* 22E8 */ sw     $t5, 0x4($a0)
.L22EC:
/* 22EC */ lw     $ra, 0x34($sp)
.L22F0:
/* 22F0 */ lw     $s0, 0x28($sp)
/* 22F4 */ lw     $s1, 0x2C($sp)
/* 22F8 */ jr     $ra
/* 22FC */ addiu  $sp, $sp, 0xA0

# sorts the segments of the three arms by depth and draws them
glabel Tentacle_drawArms
/* 2300 */ lui    $gp, 0x0
/* 2304 */ ori    $gp, $gp, 0x0
/* 2308 */ nop
/* 230C */ addiu  $sp, $sp, -0x90
/* 2310 */ lw     $t0, GOT_bss($gp)
/* 2314 */ sw     $s7, 0x40($sp)
/* 2318 */ or     $s7, $a1, $zero
/* 231C */ sw     $ra, 0x4C($sp)
/* 2320 */ sw     $fp, 0x48($sp)
/* 2324 */ sw     $gp, 0x44($sp)
/* 2328 */ sw     $s6, 0x3C($sp)
/* 232C */ sw     $s5, 0x38($sp)
/* 2330 */ sw     $s4, 0x34($sp)
/* 2334 */ sw     $s3, 0x30($sp)
/* 2338 */ sw     $s2, 0x2C($sp)
/* 233C */ sw     $s1, 0x28($sp)
/* 2340 */ sw     $s0, 0x24($sp)
/* 2344 */ sw     $a0, 0x90($sp)
/* 2348 */ sw     $a2, 0x98($sp)
/* 234C */ addiu  $t0, $t0, %lo(bss_14)
/* 2350 */ lw     $t6, 0x90($sp)
/* 2354 */ lw     $t7, 0x0($a3)
/* 2358 */ or     $s3, $zero, $zero
/* 235C */ lw     $v0, 0xB8($t6)
/* 2360 */ addiu  $t9, $t7, 0x5A0
/* 2364 */ or     $s5, $zero, $zero
/* 2368 */ lw     $s6, 0x3F4($v0)
/* 236C */ sw     $t7, 0x0($t0)
/* 2370 */ sw     $t9, 0x0($a3)
/* 2374 */ addiu  $s0, $s6, 0x300
/* 2378 */ sw     $s0, 0x50($sp)
/* 237C */ addiu  $fp, $zero, 0x3
/* 2380 */ addiu  $s4, $zero, 0xF
/* 2384 */ sw     $s6, 0x88($sp)
.L2388:
/* 2388 */ or     $s1, $s6, $zero
/* 238C */ or     $s2, $zero, $zero
.L2390:
/* 2390 */ lw     $t9, GOT_camGetDepth($gp)
/* 2394 */ lwc1   $f12, 0x0($s1)
/* 2398 */ lwc1   $f14, 0x4($s1)
/* 239C */ jalr   $t9
/* 23A0 */ lw     $a2, 0x8($s1)
/* 23A4 */ lw     $gp, 0x44($sp)
/* 23A8 */ sb     $s2, 0x5($s0)
/* 23AC */ neg.s  $f4, $f0
/* 23B0 */ addiu  $s2, $s2, 0x1
/* 23B4 */ swc1   $f4, 0x0($s0)
/* 23B8 */ sb     $s5, 0x4($s0)
/* 23BC */ addiu  $s0, $s0, 0x8
/* 23C0 */ addiu  $s3, $s3, 0x1
/* 23C4 */ bne    $s2, $s4, .L2390
/* 23C8 */ addiu  $s1, $s1, 0x10
/* 23CC */ addiu  $s5, $s5, 0x1
/* 23D0 */ bne    $s5, $fp, .L2388
/* 23D4 */ addiu  $s6, $s6, 0x100
/* 23D8 */ beqz   $s3, .L2578
/* 23DC */ lw     $s0, 0x50($sp)
/* 23E0 */ addiu  $s4, $s3, -0x1
/* 23E4 */ slt    $a0, $zero, $s4
/* 23E8 */ addiu  $s1, $s3, -0x2
/* 23EC */ or     $v1, $zero, $zero
.L23F0:
/* 23F0 */ beqz   $a0, .L2450
/* 23F4 */ or     $s2, $s1, $zero
.L23F8:
/* 23F8 */ lwc1   $f2, 0x0($s0)
/* 23FC */ lwc1   $f12, 0x8($s0)
/* 2400 */ c.lt.s $f2, $f12
/* 2404 */ nop
/* 2408 */ bc1fl  .L2440
/* 240C */ slt    $v0, $zero, $s2
/* 2410 */ lbu    $v0, 0x4($s0)
/* 2414 */ lbu    $t2, 0xC($s0)
/* 2418 */ lbu    $t3, 0xD($s0)
/* 241C */ sb     $v0, 0xC($s0)
/* 2420 */ lbu    $v0, 0x5($s0)
/* 2424 */ swc1   $f12, 0x0($s0)
/* 2428 */ swc1   $f2, 0x8($s0)
/* 242C */ addiu  $v1, $zero, 0x1
/* 2430 */ sb     $t2, 0x4($s0)
/* 2434 */ sb     $t3, 0x5($s0)
/* 2438 */ sb     $v0, 0xD($s0)
/* 243C */ slt    $v0, $zero, $s2
.L2440:
/* 2440 */ addiu  $s2, $s2, -0x1
/* 2444 */ bnez   $v0, .L23F8
/* 2448 */ addiu  $s0, $s0, 0x8
/* 244C */ lw     $s0, 0x50($sp)
.L2450:
/* 2450 */ bnel   $v1, $zero, .L23F0
/* 2454 */ or     $v1, $zero, $zero
/* 2458 */ lui    $s3, 0xE700
/* 245C */ lw     $v0, 0x0($s7)
/* 2460 */ or     $a0, $s7, $zero
/* 2464 */ or     $a2, $zero, $zero
/* 2468 */ addiu  $t4, $v0, 0x8
/* 246C */ sw     $t4, 0x0($s7)
/* 2470 */ sw     $zero, 0x4($v0)
/* 2474 */ sw     $s3, 0x0($v0)
/* 2478 */ lw     $t5, 0x88($sp)
/* 247C */ lw     $t6, 0x474($t5)
/* 2480 */ lui    $a3, 0x8000
/* 2484 */ ori    $a3, $a3, 0x3
/* 2488 */ sll    $t8, $t6, 25
/* 248C */ bgez   $t8, .L24CC
/* 2490 */ addiu  $t2, $zero, 0x1
/* 2494 */ addiu  $t9, $zero, 0x1
/* 2498 */ sw     $t9, 0x18($sp)
/* 249C */ lw     $t9, GOT_texSetup($gp)
/* 24A0 */ lw     $a1, GOT_data($gp)
/* 24A4 */ lui    $a3, 0x8000
/* 24A8 */ ori    $a3, $a3, 0x17
/* 24AC */ or     $a0, $s7, $zero
/* 24B0 */ or     $a2, $zero, $zero
/* 24B4 */ sw     $zero, 0x10($sp)
/* 24B8 */ sw     $zero, 0x14($sp)
/* 24BC */ jalr   $t9
/* 24C0 */ lw     $a1, %lo(data_10)($a1)
/* 24C4 */ b      .L24EC
/* 24C8 */ lw     $gp, 0x44($sp)
.L24CC:
/* 24CC */ lw     $t9, GOT_texSetup($gp)
/* 24D0 */ lw     $a1, GOT_data($gp)
/* 24D4 */ sw     $zero, 0x10($sp)
/* 24D8 */ sw     $zero, 0x14($sp)
/* 24DC */ sw     $t2, 0x18($sp)
/* 24E0 */ jalr   $t9
/* 24E4 */ lw     $a1, %lo(data_10)($a1)
/* 24E8 */ lw     $gp, 0x44($sp)
.L24EC:
/* 24EC */ lw     $v0, 0x0($s7)
/* 24F0 */ addiu  $at, $zero, -0x2
/* 24F4 */ addiu  $t3, $v0, 0x8
/* 24F8 */ sw     $t3, 0x0($s7)
/* 24FC */ sw     $zero, 0x4($v0)
/* 2500 */ sw     $s3, 0x0($v0)
/* 2504 */ beq    $s1, $at, .L2564
/* 2508 */ or     $s2, $s4, $zero
.L250C:
/* 250C */ lbu    $v1, 0x5($s0)
/* 2510 */ lw     $a0, 0x90($sp)
/* 2514 */ lw     $t4, 0x88($sp)
/* 2518 */ slti   $at, $v1, 0xE
/* 251C */ beqz   $at, .L2554
/* 2520 */ sll    $t7, $v1, 4
/* 2524 */ lbu    $v0, 0x4($s0)
/* 2528 */ lw     $t9, GOT_text($gp)
/* 252C */ sw     $v1, 0x14($sp)
/* 2530 */ sll    $t5, $v0, 8
/* 2534 */ addu   $t6, $t4, $t5
/* 2538 */ addiu  $t9, $t9, %lo(Tentacle_drawSegment)
/* 253C */ addu   $a1, $t6, $t7
/* 2540 */ or     $a2, $s7, $zero
/* 2544 */ lw     $a3, 0x98($sp)
/* 2548 */ jalr   $t9
/* 254C */ sw     $v0, 0x10($sp)
/* 2550 */ lw     $gp, 0x44($sp)
.L2554:
/* 2554 */ or     $v0, $s2, $zero
/* 2558 */ addiu  $s0, $s0, 0x8
/* 255C */ bnez   $s2, .L250C
/* 2560 */ addiu  $s2, $s2, -0x1
.L2564:
/* 2564 */ lw     $v0, 0x0($s7)
/* 2568 */ addiu  $t8, $v0, 0x8
/* 256C */ sw     $t8, 0x0($s7)
/* 2570 */ sw     $zero, 0x4($v0)
/* 2574 */ sw     $s3, 0x0($v0)
.L2578:
/* 2578 */ lw     $ra, 0x4C($sp)
/* 257C */ lw     $s0, 0x24($sp)
/* 2580 */ lw     $s1, 0x28($sp)
/* 2584 */ lw     $s2, 0x2C($sp)
/* 2588 */ lw     $s3, 0x30($sp)
/* 258C */ lw     $s4, 0x34($sp)
/* 2590 */ lw     $s5, 0x38($sp)
/* 2594 */ lw     $s6, 0x3C($sp)
/* 2598 */ lw     $s7, 0x40($sp)
/* 259C */ lw     $fp, 0x48($sp)
/* 25A0 */ jr     $ra
/* 25A4 */ addiu  $sp, $sp, 0x90

# export 3
glabel Tentacle_print
/* 25A8 */ lui    $gp, 0x0
/* 25AC */ ori    $gp, $gp, 0x0
/* 25B0 */ nop
/* 25B4 */ addiu  $sp, $sp, -0x28
/* 25B8 */ sw     $ra, 0x24($sp)
/* 25BC */ sw     $gp, 0x20($sp)
/* 25C0 */ sw     $a1, 0x2C($sp)
/* 25C4 */ sw     $a2, 0x30($sp)
/* 25C8 */ sw     $a3, 0x34($sp)
/* 25CC */ lb     $t6, 0x3F($sp)
/* 25D0 */ beql   $t6, $zero, .L2650
/* 25D4 */ lw     $ra, 0x24($sp)
/* 25D8 */ lw     $t7, 0xDC($a0)
/* 25DC */ lw     $a1, 0x2C($sp)
/* 25E0 */ lw     $a2, 0x30($sp)
/* 25E4 */ bnez   $t7, .L264C
/* 25E8 */ lw     $a3, 0x34($sp)
/* 25EC */ lw     $t9, GOT_objDrawModel($gp)
/* 25F0 */ lui    $at, 0x3F80
/* 25F4 */ mtc1   $at, $f4
/* 25F8 */ lw     $t8, 0x38($sp)
/* 25FC */ sw     $a0, 0x28($sp)
/* 2600 */ swc1   $f4, 0x14($sp)
/* 2604 */ jalr   $t9
/* 2608 */ sw     $t8, 0x10($sp)
/* 260C */ lw     $gp, 0x20($sp)
/* 2610 */ mtc1   $zero, $f6
/* 2614 */ lw     $a0, 0x28($sp)
/* 2618 */ lw     $at, GOT_data($gp)
/* 261C */ lwc1   $f8, %lo(data_18)($at)
/* 2620 */ c.lt.s $f6, $f8
/* 2624 */ nop
/* 2628 */ bc1fl  .L2650
/* 262C */ lw     $ra, 0x24($sp)
/* 2630 */ lw     $t9, GOT_text($gp)
/* 2634 */ lw     $a1, 0x2C($sp)
/* 2638 */ lw     $a2, 0x30($sp)
/* 263C */ addiu  $t9, $t9, %lo(Tentacle_drawArms)
/* 2640 */ jalr   $t9
/* 2644 */ lw     $a3, 0x34($sp)
/* 2648 */ lw     $gp, 0x20($sp)
.L264C:
/* 264C */ lw     $ra, 0x24($sp)
.L2650:
/* 2650 */ addiu  $sp, $sp, 0x28
/* 2654 */ jr     $ra
/* 2658 */ nop

# export 4
glabel Tentacle_free
/* 265C */ lui    $gp, 0x0
/* 2660 */ ori    $gp, $gp, 0x0
/* 2664 */ nop
/* 2668 */ addiu  $sp, $sp, -0x28
/* 266C */ sw     $ra, 0x1C($sp)
/* 2670 */ sw     $gp, 0x18($sp)
/* 2674 */ sw     $a1, 0x2C($sp)
/* 2678 */ or     $a3, $a0, $zero
/* 267C */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 2680 */ lw     $t6, 0xB8($a3)
/* 2684 */ sw     $a3, 0x28($sp)
/* 2688 */ or     $a0, $a3, $zero
/* 268C */ addiu  $a1, $zero, 0x4
/* 2690 */ jalr   $t9
/* 2694 */ sw     $t6, 0x24($sp)
/* 2698 */ lw     $a3, 0x28($sp)
/* 269C */ lw     $gp, 0x18($sp)
/* 26A0 */ lw     $a0, 0xC8($a3)
/* 26A4 */ beqz   $a0, .L26C8
/* 26A8 */ nop
/* 26AC */ lw     $t9, GOT_objDelete($gp)
/* 26B0 */ sw     $a3, 0x28($sp)
/* 26B4 */ jalr   $t9
/* 26B8 */ nop
/* 26BC */ lw     $a3, 0x28($sp)
/* 26C0 */ lw     $gp, 0x18($sp)
/* 26C4 */ sw     $zero, 0xC8($a3)
.L26C8:
/* 26C8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 26CC */ or     $a0, $a3, $zero
/* 26D0 */ lw     $a1, 0x24($sp)
/* 26D4 */ lw     $t7, 0x0($t7)
/* 26D8 */ or     $a2, $zero, $zero
/* 26DC */ lw     $t8, 0x0($t7)
/* 26E0 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 26E4 */ jalr   $t9
/* 26E8 */ nop
/* 26EC */ lw     $gp, 0x18($sp)
/* 26F0 */ lw     $ra, 0x1C($sp)
/* 26F4 */ addiu  $sp, $sp, 0x28
/* 26F8 */ jr     $ra
/* 26FC */ nop

# export 5
glabel Tentacle_getModelFlags
/* 2700 */ sw     $a0, 0x0($sp)
/* 2704 */ or     $v0, $zero, $zero
/* 2708 */ jr     $ra
/* 270C */ nop

# export 6
glabel Tentacle_getStateSize
/* 2710 */ sw     $a0, 0x0($sp)
/* 2714 */ sw     $a1, 0x4($sp)
/* 2718 */ addiu  $v0, $zero, 0x888
/* 271C */ jr     $ra
/* 2720 */ nop

# only move state: attack kind 10 all the time
glabel Tentacle_moveStateActive
/* 2724 */ lui    $gp, 0x0
/* 2728 */ ori    $gp, $gp, 0x0
/* 272C */ nop
/* 2730 */ addiu  $sp, $sp, -0x20
/* 2734 */ sw     $ra, 0x1C($sp)
/* 2738 */ sw     $gp, 0x18($sp)
/* 273C */ sw     $a2, 0x28($sp)
/* 2740 */ lb     $v0, 0x272($a1)
/* 2744 */ addiu  $t6, $zero, 0x1
/* 2748 */ sb     $t6, 0x341($a1)
/* 274C */ beqz   $v0, .L276C
/* 2750 */ nop
/* 2754 */ lw     $t9, GOT_objHitsOn($gp)
/* 2758 */ sw     $a0, 0x20($sp)
/* 275C */ jalr   $t9
/* 2760 */ nop
/* 2764 */ lw     $gp, 0x18($sp)
/* 2768 */ lw     $a0, 0x20($sp)
.L276C:
/* 276C */ lw     $t9, GOT_objSetAttack($gp)
/* 2770 */ addiu  $a1, $zero, 0xA
/* 2774 */ addiu  $a2, $zero, 0x1
/* 2778 */ addiu  $a3, $zero, -0x1
/* 277C */ jalr   $t9
/* 2780 */ sw     $a0, 0x20($sp)
/* 2784 */ lw     $a0, 0x20($sp)
/* 2788 */ lw     $gp, 0x18($sp)
/* 278C */ addiu  $t7, $zero, 0xA
/* 2790 */ lw     $t8, 0x54($a0)
/* 2794 */ addiu  $t9, $zero, 0x1
/* 2798 */ sb     $t7, 0x5D($t8)
/* 279C */ lw     $t0, 0x54($a0)
/* 27A0 */ sb     $t9, 0x5E($t0)
/* 27A4 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 27A8 */ jalr   $t9
/* 27AC */ nop
/* 27B0 */ lw     $gp, 0x18($sp)
/* 27B4 */ or     $v0, $zero, $zero
/* 27B8 */ lw     $ra, 0x1C($sp)
/* 27BC */ addiu  $sp, $sp, 0x20
/* 27C0 */ jr     $ra
/* 27C4 */ nop

# state 0: goes to state 1 as soon as there is a target
glabel Tentacle_stateStart
/* 27C8 */ lui    $gp, 0x0
/* 27CC */ ori    $gp, $gp, 0x0
/* 27D0 */ nop
/* 27D4 */ sw     $a0, 0x0($sp)
/* 27D8 */ sw     $a2, 0x8($sp)
/* 27DC */ lw     $t6, 0x2C8($a1)
/* 27E0 */ or     $v0, $zero, $zero
/* 27E4 */ beqz   $t6, .L2804
/* 27E8 */ nop
/* 27EC */ mtc1   $zero, $f0
/* 27F0 */ sh     $zero, 0x26C($a1)
/* 27F4 */ addiu  $v0, $zero, 0x2
/* 27F8 */ swc1   $f0, 0x27C($a1)
/* 27FC */ jr     $ra
/* 2800 */ swc1   $f0, 0x278($a1)
.L2804:
/* 2804 */ jr     $ra
/* 2808 */ nop

# state 1: target closer than its range: state 2
glabel Tentacle_stateWait
/* 280C */ lui    $gp, 0x0
/* 2810 */ ori    $gp, $gp, 0x0
/* 2814 */ nop
/* 2818 */ sw     $a2, 0x8($sp)
/* 281C */ lw     $v0, 0xB8($a0)
/* 2820 */ lwc1   $f4, 0x2B8($a1)
/* 2824 */ lui    $at, 0x4F80
/* 2828 */ lhu    $t6, 0x3E2($v0)
/* 282C */ or     $v0, $zero, $zero
/* 2830 */ mtc1   $t6, $f6
/* 2834 */ bgez   $t6, .L2848
/* 2838 */ cvt.s.w $f8, $f6
/* 283C */ mtc1   $at, $f10
/* 2840 */ nop
/* 2844 */ add.s  $f8, $f8, $f10
.L2848:
/* 2848 */ c.lt.s $f4, $f8
/* 284C */ nop
/* 2850 */ bc1f   .L2860
/* 2854 */ nop
/* 2858 */ jr     $ra
/* 285C */ addiu  $v0, $zero, 0x3
.L2860:
/* 2860 */ jr     $ra
/* 2864 */ nop

# state 2: arms lash (see updateArms) until the target is out of range again
glabel Tentacle_stateAttack
/* 2868 */ lui    $gp, 0x0
/* 286C */ ori    $gp, $gp, 0x0
/* 2870 */ nop
/* 2874 */ sw     $a2, 0x8($sp)
/* 2878 */ lw     $v0, 0xB8($a0)
/* 287C */ lui    $at, 0x4F80
/* 2880 */ lhu    $t6, 0x3E2($v0)
/* 2884 */ or     $v0, $zero, $zero
/* 2888 */ mtc1   $t6, $f4
/* 288C */ bgez   $t6, .L28A0
/* 2890 */ cvt.s.w $f6, $f4
/* 2894 */ mtc1   $at, $f8
/* 2898 */ nop
/* 289C */ add.s  $f6, $f6, $f8
.L28A0:
/* 28A0 */ lw     $at, GOT_ro($gp)
/* 28A4 */ lwc1   $f18, 0x2B8($a1)
/* 28A8 */ lwc1   $f10, %lo(ro_98)($at)
/* 28AC */ mul.s  $f16, $f6, $f10
/* 28B0 */ c.lt.s $f16, $f18
/* 28B4 */ nop
/* 28B8 */ bc1f   .L28C8
/* 28BC */ nop
/* 28C0 */ jr     $ra
/* 28C4 */ addiu  $v0, $zero, 0x2
.L28C8:
/* 28C8 */ jr     $ra
/* 28CC */ nop

dll_rodata
ro_0:
    .asciz "New State [%s]\n"
    .balign 4
    .asciz "normalState"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiTop"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiIdle"
    .balign 4
    .asciz "New AI State [%s]\n"
    .balign 4
    .asciz "aiFlailAtPlayer"
    .balign 4
ro_78:
    .word 0x3D4CCCCD  # 0.05f
ro_7C:
    .word 0x3E19999A  # 0.15f
ro_80:
    .word 0x45B86000  # 5900f
ro_84:
    .word 0x45B86000  # 5900f
ro_88:
    .word 0x47C35000  # 100000f
ro_8C:
    .word 0x3D4CCCCD  # 0.05f
ro_90:
    .word 0x3D4CCCCD  # 0.05f
ro_94:
    .word 0x3F99999A  # 1.2f
ro_98:
    .word 0x3F99999A  # 1.2f
    .word 0x00000000

dll_data
data_0:
    .word 0x06050403
    .word 0x02010000
    .word 0x00000000
    .word 0x00000000
data_10:
    .word 0x00000000
data_14:
    .word 0x41700000  # 15f
data_18:
    .word 0x3F800000  # 1f
data_1C:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0xC
bss_14: .space 0x4
bss_18: .space 0x8
bss_20: .space 0x100
bss_120: .space 0x8
bss_128: .space 0x4
bss_12C: .space 0x4
bss_130: .space 0x4
bss_134: .space 0xC
