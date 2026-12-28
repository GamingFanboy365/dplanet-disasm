# DLL 496 (id 0x811F): NWmammothhelp (objects: NWmammothhelp, NWmammothsquirt, NWmammothwalk, NWmammothguardi, NWguardiandaugh)
# text 0x2330, rodata 0xD0, data 0x310, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   NWmammothhelp_ctor
dll_dtor   NWmammothhelp_dtor
dll_export NWmammothhelp_setup  # 0
dll_export NWmammothhelp_control  # 1
dll_export NWmammothhelp_update  # 2
dll_export NWmammothhelp_print  # 3
dll_export NWmammothhelp_free  # 4
dll_export NWmammothhelp_getModelFlags  # 5
dll_export NWmammothhelp_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import gDLL_objcollide, 0x14
got_import objGetPlayer, 0x18
got_import vec3fDistanceSquaredXZ, 0x1C
got_import objLookUpdate, 0x20
got_import objBlinkEyes, 0x24
got_import objReactToHit, 0x28
got_import gDLL_gameplay, 0x2C
got_import gDLL_newday, 0x30
got_import vec3fDistance, 0x34
got_import D_8008C958, 0x38
got_import objSetAnim, 0x3C
got_import objAdvanceAnim, 0x40
got_import objHandleAnimEvents, 0x44
got_import mathRnd, 0x48
got_import gDLL_animseq, 0x4C
got_import joyMaskButtons, 0x50
got_import objDrawModel, 0x54
got_import objGetAttachPoint, 0x58
got_import bitTableSet, 0x5C
got_import objFindTexture, 0x60
got_import gDLL_amsfx, 0x64
got_import D_8008C950, 0x68
got_import vec3fDistanceSquared, 0x6C
got_import bitTableGet, 0x70
got_import gDLL_hud, 0x74
got_import bitTableDecrement, 0x78
got_import vec3fRotate, 0x7C
got_import objFindJoint, 0x80
got_import arctan2f, 0x84
got_import sinCosF_A, 0x88
got_import sinCosF_B, 0x8C
got_import gDLL_curves, 0x90
got_import hitsFindZone, 0x94
got_import curveMoveAdvance, 0x98
got_import sqrtf, 0x9C
got_import D_8008C960, 0xA0
got_import objCalcAnimSpeed, 0xA4
got_import gDLL_subtitles, 0xA8
got_import objIsActivated, 0xAC
got_import objFindNearestInGroup, 0xB0
got_import func_80060B20, 0xB4
dll_gp_relocs
    .word NWmammothhelp_setup
    .word NWmammothhelp_control
    .word NWmammothhelp_print
    .word NWmammothhelp_free
    .word NWmammothhelp_seqCallback
    .word NWmammothhelp_updateSleep
    .word NWmammothhelp_lookAtPlayer
    .word NWmammothhelp_updateItemQuest
    .word NWmammothhelp_updateTurning
    .word NWmammothhelp_setupWalker
    .word NWmammothhelp_updateWalker
    .word NWmammothhelp_setupWeedEater
    .word NWmammothhelp_updateWeedEater
    .word NWmammothhelp_setupKind5
dll_data_relocs
dll_got_end

dll_text

glabel NWmammothhelp_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel NWmammothhelp_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel NWmammothhelp_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x40
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ or     $a3, $a1, $zero
/* 0040 */ lw     $t6, GOT_data($gp)
/* 0044 */ lw     $s0, 0xB8($s1)
/* 0048 */ lw     $t9, GOT_text($gp)
/* 004C */ lw     $t6, %lo(data_300)($t6)
/* 0050 */ addiu  $t9, $t9, %lo(NWmammothhelp_seqCallback)
/* 0054 */ sw     $t6, 0x34($sp)
/* 0058 */ lb     $t7, 0x1C($a3)
/* 005C */ sw     $t9, 0xBC($s1)
/* 0060 */ sll    $t8, $t7, 8
/* 0064 */ bnez   $a2, .L238
/* 0068 */ sh     $t8, 0x0($s1)
/* 006C */ lw     $t9, GOT_objAddToGroup($gp)
/* 0070 */ or     $a0, $s1, $zero
/* 0074 */ addiu  $a1, $zero, 0xC
/* 0078 */ jalr   $t9
/* 007C */ sw     $a3, 0x44($sp)
/* 0080 */ lw     $gp, 0x28($sp)
/* 0084 */ lw     $a3, 0x44($sp)
/* 0088 */ lw     $at, GOT_ro($gp)
/* 008C */ lwc1   $f4, %lo(ro_28)($at)
/* 0090 */ swc1   $f4, 0x50($s0)
/* 0094 */ lh     $t0, 0x18($a3)
/* 0098 */ sh     $t0, 0x4($s0)
/* 009C */ lh     $t1, 0x1A($a3)
/* 00A0 */ sll    $t2, $t1, 4
/* 00A4 */ subu   $t2, $t2, $t1
/* 00A8 */ sll    $t2, $t2, 2
/* 00AC */ sh     $t2, 0x6($s0)
/* 00B0 */ lbu    $t3, 0xAF($s1)
/* 00B4 */ ori    $t4, $t3, 0x8
/* 00B8 */ sb     $t4, 0xAF($s1)
/* 00BC */ lbu    $t5, 0x1D($a3)
/* 00C0 */ sltiu  $at, $t5, 0x6
/* 00C4 */ beql   $at, $zero, .L188
/* 00C8 */ lbu    $t6, 0x424($s0)
/* 00CC */ lw     $at, GOT_ro($gp)
/* 00D0 */ sll    $t5, $t5, 2
/* 00D4 */ addu   $at, $at, $t5
/* 00D8 */ lw     $t5, %lo(jtbl_2C)($at)
/* 00DC */ addu   $t5, $t5, $gp
/* 00E0 */ jr     $t5
/* 00E4 */ nop
.LE8:
/* 00E8 */ lw     $t9, GOT_text($gp)
/* 00EC */ or     $a0, $s1, $zero
/* 00F0 */ or     $a1, $s0, $zero
/* 00F4 */ addiu  $t9, $t9, %lo(NWmammothhelp_setupItemQuest)
/* 00F8 */ jalr   $t9
/* 00FC */ or     $a2, $a3, $zero
/* 0100 */ b      .L184
/* 0104 */ lw     $gp, 0x28($sp)
.L108:
/* 0108 */ lw     $t9, GOT_text($gp)
/* 010C */ or     $a0, $s1, $zero
/* 0110 */ or     $a1, $s0, $zero
/* 0114 */ addiu  $t9, $t9, %lo(NWmammothhelp_setupTurning)
/* 0118 */ jalr   $t9
/* 011C */ or     $a2, $a3, $zero
/* 0120 */ b      .L184
/* 0124 */ lw     $gp, 0x28($sp)
.L128:
/* 0128 */ lw     $t9, GOT_text($gp)
/* 012C */ or     $a0, $s1, $zero
/* 0130 */ or     $a1, $s0, $zero
/* 0134 */ addiu  $t9, $t9, %lo(NWmammothhelp_setupWalker)
/* 0138 */ jalr   $t9
/* 013C */ or     $a2, $a3, $zero
/* 0140 */ b      .L184
/* 0144 */ lw     $gp, 0x28($sp)
.L148:
/* 0148 */ lw     $t9, GOT_text($gp)
/* 014C */ or     $a0, $s1, $zero
/* 0150 */ or     $a1, $s0, $zero
/* 0154 */ addiu  $t9, $t9, %lo(NWmammothhelp_setupWeedEater)
/* 0158 */ jalr   $t9
/* 015C */ or     $a2, $a3, $zero
/* 0160 */ b      .L184
/* 0164 */ lw     $gp, 0x28($sp)
.L168:
/* 0168 */ lw     $t9, GOT_text($gp)
/* 016C */ or     $a0, $s1, $zero
/* 0170 */ or     $a1, $s0, $zero
/* 0174 */ addiu  $t9, $t9, %lo(NWmammothhelp_setupKind5)
/* 0178 */ jalr   $t9
/* 017C */ or     $a2, $a3, $zero
/* 0180 */ lw     $gp, 0x28($sp)
.L184:
/* 0184 */ lbu    $t6, 0x424($s0)
.L188:
/* 0188 */ andi   $t7, $t6, 0x1
/* 018C */ beql   $t7, $zero, .L22C
/* 0190 */ lw     $v0, 0x64($s1)
/* 0194 */ lw     $t8, GOT_gDLL_objcollide($gp)
/* 0198 */ addiu  $a0, $s0, 0x170
/* 019C */ sw     $a0, 0x30($sp)
/* 01A0 */ lw     $t8, 0x0($t8)
/* 01A4 */ lui    $a1, 0x600
/* 01A8 */ or     $a2, $zero, $zero
/* 01AC */ lw     $t9, 0x0($t8)
/* 01B0 */ addiu  $a3, $zero, 0x1
/* 01B4 */ lw     $t9, 0x4($t9)  # gDLL_objcollide[0]
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x28($sp)
/* 01C4 */ addiu  $t0, $sp, 0x34
/* 01C8 */ sw     $t0, 0x10($sp)
/* 01CC */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 01D0 */ lw     $s0, 0x30($sp)
/* 01D4 */ lw     $a2, GOT_data($gp)
/* 01D8 */ lw     $t1, 0x0($t1)
/* 01DC */ lw     $a3, GOT_data($gp)
/* 01E0 */ addiu  $a1, $zero, 0x4
/* 01E4 */ lw     $t2, 0x0($t1)
/* 01E8 */ or     $a0, $s0, $zero
/* 01EC */ addiu  $a2, $a2, %lo(data_230)
/* 01F0 */ lw     $t9, 0xC($t2)  # gDLL_objcollide[2]
/* 01F4 */ addiu  $a3, $a3, %lo(data_260)
/* 01F8 */ jalr   $t9
/* 01FC */ nop
/* 0200 */ lw     $gp, 0x28($sp)
/* 0204 */ or     $a0, $s1, $zero
/* 0208 */ or     $a1, $s0, $zero
/* 020C */ lw     $t3, GOT_gDLL_objcollide($gp)
/* 0210 */ lw     $t3, 0x0($t3)
/* 0214 */ lw     $t4, 0x0($t3)
/* 0218 */ lw     $t9, 0x20($t4)  # gDLL_objcollide[7]
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ lw     $v0, 0x64($s1)
.L22C:
/* 022C */ lw     $t5, 0x30($v0)
/* 0230 */ ori    $t6, $t5, 0xA10
/* 0234 */ sw     $t6, 0x30($v0)
.L238:
/* 0238 */ lw     $ra, 0x2C($sp)
/* 023C */ lw     $s0, 0x20($sp)
/* 0240 */ lw     $s1, 0x24($sp)
/* 0244 */ jr     $ra
/* 0248 */ addiu  $sp, $sp, 0x40

# export 1
glabel NWmammothhelp_control
/* 024C */ lui    $gp, 0x0
/* 0250 */ ori    $gp, $gp, 0x0
/* 0254 */ nop
/* 0258 */ addiu  $sp, $sp, -0x70
/* 025C */ sw     $s1, 0x24($sp)
/* 0260 */ or     $s1, $a0, $zero
/* 0264 */ sw     $ra, 0x2C($sp)
/* 0268 */ sw     $gp, 0x28($sp)
/* 026C */ sw     $s0, 0x20($sp)
/* 0270 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0274 */ lw     $t6, 0x4C($s1)
/* 0278 */ lw     $s0, 0xB8($s1)
/* 027C */ jalr   $t9
/* 0280 */ sw     $t6, 0x64($sp)
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ addiu  $a0, $s1, 0x18
/* 028C */ sw     $v0, 0x60($sp)
/* 0290 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 0294 */ sw     $a0, 0x34($sp)
/* 0298 */ addiu  $a1, $v0, 0x18
/* 029C */ jalr   $t9
/* 02A0 */ nop
/* 02A4 */ lh     $v0, 0x4($s0)
/* 02A8 */ lw     $gp, 0x28($sp)
/* 02AC */ multu  $v0, $v0
/* 02B0 */ mflo   $t7
/* 02B4 */ mtc1   $t7, $f4
/* 02B8 */ nop
/* 02BC */ cvt.s.w $f2, $f4
/* 02C0 */ add.s  $f6, $f2, $f2
/* 02C4 */ c.lt.s $f0, $f6
/* 02C8 */ nop
/* 02CC */ bc1fl  .L2F4
/* 02D0 */ lbu    $v0, 0x424($s0)
/* 02D4 */ lbu    $v0, 0x424($s0)
/* 02D8 */ andi   $t8, $v0, 0x80
/* 02DC */ bnez   $t8, .L308
/* 02E0 */ ori    $t9, $v0, 0x80
/* 02E4 */ sb     $t9, 0x424($s0)
/* 02E8 */ b      .L308
/* 02EC */ andi   $v0, $t9, 0xFF
/* 02F0 */ lbu    $v0, 0x424($s0)
.L2F4:
/* 02F4 */ andi   $t0, $v0, 0x80
/* 02F8 */ beqz   $t0, .L308
/* 02FC */ andi   $t1, $v0, 0xFF7F
/* 0300 */ sb     $t1, 0x424($s0)
/* 0304 */ andi   $v0, $t1, 0xFF
.L308:
/* 0308 */ andi   $t2, $v0, 0x40
/* 030C */ beqz   $t2, .L34C
/* 0310 */ nop
/* 0314 */ lw     $t9, GOT_text($gp)
/* 0318 */ or     $a0, $s1, $zero
/* 031C */ andi   $a1, $v0, 0x4
/* 0320 */ addiu  $t9, $t9, %lo(NWmammothhelp_lookAtPlayer)
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ lw     $gp, 0x28($sp)
/* 0330 */ or     $a0, $s1, $zero
/* 0334 */ addiu  $a1, $s0, 0x400
/* 0338 */ lw     $t9, GOT_objLookUpdate($gp)
/* 033C */ lw     $a2, 0x58($s0)
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x28($sp)
.L34C:
/* 034C */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0350 */ or     $a0, $s1, $zero
/* 0354 */ addiu  $a1, $s0, 0x400
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lhu    $t3, 0xC($s0)
/* 0364 */ lw     $gp, 0x28($sp)
/* 0368 */ or     $a0, $s1, $zero
/* 036C */ andi   $t4, $t3, 0x4000
/* 0370 */ beqz   $t4, .L380
/* 0374 */ addiu  $a2, $zero, 0x1C
/* 0378 */ b      .L384
/* 037C */ addiu  $v0, $zero, 0x1
.L380:
/* 0380 */ or     $v0, $zero, $zero
.L384:
/* 0384 */ lw     $t9, GOT_objReactToHit($gp)
/* 0388 */ lw     $a1, GOT_data($gp)
/* 038C */ addiu  $t5, $s0, 0x54
/* 0390 */ sw     $t5, 0x10($sp)
/* 0394 */ andi   $a3, $v0, 0xFF
/* 0398 */ jalr   $t9
/* 039C */ addiu  $a1, $a1, %lo(data_0)
/* 03A0 */ beqz   $v0, .L3B8
/* 03A4 */ lw     $gp, 0x28($sp)
/* 03A8 */ lhu    $t6, 0xC($s0)
/* 03AC */ ori    $t7, $t6, 0x4000
/* 03B0 */ b      .L75C
/* 03B4 */ sh     $t7, 0xC($s0)
.L3B8:
/* 03B8 */ lhu    $t8, 0xC($s0)
/* 03BC */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 03C0 */ andi   $t9, $t8, 0xBFFF
/* 03C4 */ sh     $t9, 0xC($s0)
/* 03C8 */ lw     $t0, 0x0($t0)
/* 03CC */ lb     $a0, 0xAC($s1)
/* 03D0 */ lw     $t1, 0x0($t0)
/* 03D4 */ lw     $t9, 0x40($t1)  # gDLL_gameplay[15]
/* 03D8 */ jalr   $t9
/* 03DC */ nop
/* 03E0 */ lw     $gp, 0x28($sp)
/* 03E4 */ sb     $v0, 0x427($s0)
/* 03E8 */ addiu  $a0, $sp, 0x68
/* 03EC */ lw     $t2, GOT_gDLL_newday($gp)
/* 03F0 */ lw     $t2, 0x0($t2)
/* 03F4 */ lw     $t3, 0x0($t2)
/* 03F8 */ lw     $t9, 0x24($t3)  # gDLL_newday[8]
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $gp, 0x28($sp)
/* 0408 */ lw     $at, GOT_data($gp)
/* 040C */ sb     $v0, %lo(data_270)($at)
/* 0410 */ lhu    $t4, 0xC($s0)
/* 0414 */ andi   $t5, $t4, 0x8000
/* 0418 */ beqz   $t5, .L43C
/* 041C */ nop
/* 0420 */ lw     $t9, GOT_text($gp)
/* 0424 */ or     $a0, $s1, $zero
/* 0428 */ addiu  $t9, $t9, %lo(NWmammothhelp_updateSleep)
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ bnez   $v0, .L75C
/* 0438 */ lw     $gp, 0x28($sp)
.L43C:
/* 043C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0440 */ lw     $a1, 0x60($sp)
/* 0444 */ lw     $a0, 0x34($sp)
/* 0448 */ jalr   $t9
/* 044C */ addiu  $a1, $a1, 0x18
/* 0450 */ lw     $a2, 0x64($sp)
/* 0454 */ lw     $gp, 0x28($sp)
/* 0458 */ swc1   $f0, 0x20($s0)
/* 045C */ lbu    $t6, 0x1D($a2)
/* 0460 */ sltiu  $at, $t6, 0x6
/* 0464 */ beql   $at, $zero, .L528
/* 0468 */ lbu    $t7, 0x424($s0)
/* 046C */ lw     $at, GOT_ro($gp)
/* 0470 */ sll    $t6, $t6, 2
/* 0474 */ addu   $at, $at, $t6
/* 0478 */ lw     $t6, %lo(jtbl_44)($at)
/* 047C */ addu   $t6, $t6, $gp
/* 0480 */ jr     $t6
/* 0484 */ nop
.L488:
/* 0488 */ lw     $t9, GOT_text($gp)
/* 048C */ or     $a0, $s1, $zero
/* 0490 */ or     $a1, $s0, $zero
/* 0494 */ addiu  $t9, $t9, %lo(NWmammothhelp_updateItemQuest)
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ b      .L524
/* 04A4 */ lw     $gp, 0x28($sp)
.L4A8:
/* 04A8 */ lw     $t9, GOT_text($gp)
/* 04AC */ or     $a0, $s1, $zero
/* 04B0 */ or     $a1, $s0, $zero
/* 04B4 */ addiu  $t9, $t9, %lo(NWmammothhelp_updateTurning)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ b      .L524
/* 04C4 */ lw     $gp, 0x28($sp)
.L4C8:
/* 04C8 */ lw     $t9, GOT_text($gp)
/* 04CC */ or     $a0, $s1, $zero
/* 04D0 */ or     $a1, $s0, $zero
/* 04D4 */ addiu  $t9, $t9, %lo(NWmammothhelp_updateWalker)
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ b      .L524
/* 04E4 */ lw     $gp, 0x28($sp)
.L4E8:
/* 04E8 */ lw     $t9, GOT_text($gp)
/* 04EC */ or     $a0, $s1, $zero
/* 04F0 */ or     $a1, $s0, $zero
/* 04F4 */ addiu  $t9, $t9, %lo(NWmammothhelp_updateWeedEater)
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ b      .L524
/* 0504 */ lw     $gp, 0x28($sp)
.L508:
/* 0508 */ lw     $t9, GOT_text($gp)
/* 050C */ or     $a0, $s1, $zero
/* 0510 */ or     $a1, $s0, $zero
/* 0514 */ addiu  $t9, $t9, %lo(NWmammothhelp_emptyUpdateKind5)
/* 0518 */ jalr   $t9
/* 051C */ nop
/* 0520 */ lw     $gp, 0x28($sp)
.L524:
/* 0524 */ lbu    $t7, 0x424($s0)
.L528:
/* 0528 */ andi   $t8, $t7, 0x1
/* 052C */ beql   $t8, $zero, .L5B8
/* 0530 */ lw     $v0, 0x44($s0)
/* 0534 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 0538 */ addiu  $a1, $s0, 0x170
/* 053C */ sw     $a1, 0x34($sp)
/* 0540 */ lw     $t0, 0x0($t0)
/* 0544 */ lw     $a2, GOT_D_8008C958($gp)
/* 0548 */ or     $a0, $s1, $zero
/* 054C */ lw     $t1, 0x0($t0)
/* 0550 */ lw     $a2, 0x0($a2)
/* 0554 */ lw     $t9, 0x10($t1)  # gDLL_objcollide[3]
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ lw     $gp, 0x28($sp)
/* 0564 */ or     $a0, $s1, $zero
/* 0568 */ lw     $a1, 0x34($sp)
/* 056C */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 0570 */ lw     $t2, 0x0($t2)
/* 0574 */ lw     $t3, 0x0($t2)
/* 0578 */ lw     $t9, 0x14($t3)  # gDLL_objcollide[4]
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x28($sp)
/* 0588 */ or     $a0, $s1, $zero
/* 058C */ lw     $a1, 0x34($sp)
/* 0590 */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 0594 */ lw     $a2, GOT_D_8008C958($gp)
/* 0598 */ lw     $t4, 0x0($t4)
/* 059C */ lw     $a2, 0x0($a2)
/* 05A0 */ lw     $t5, 0x0($t4)
/* 05A4 */ lw     $t9, 0x18($t5)  # gDLL_objcollide[5]
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x28($sp)
/* 05B4 */ lw     $v0, 0x44($s0)
.L5B8:
/* 05B8 */ lui    $at, 0xFFFF
/* 05BC */ beql   $v0, $zero, .L6A0
/* 05C0 */ lw     $t0, 0x4C($s0)
/* 05C4 */ lhu    $v1, 0xC($s0)
/* 05C8 */ ori    $at, $at, 0x7FFF
/* 05CC */ lh     $t0, 0xA0($s1)
/* 05D0 */ and    $t6, $v1, $at
/* 05D4 */ sll    $t7, $t6, 1
/* 05D8 */ addu   $t8, $v0, $t7
/* 05DC */ lh     $a1, 0x0($t8)
/* 05E0 */ or     $a0, $s1, $zero
/* 05E4 */ beq    $t0, $a1, .L63C
/* 05E8 */ nop
/* 05EC */ lw     $t9, GOT_objSetAnim($gp)
/* 05F0 */ addiu  $a2, $zero, 0x0
/* 05F4 */ or     $a3, $zero, $zero
/* 05F8 */ jalr   $t9
/* 05FC */ sw     $t6, 0x40($sp)
/* 0600 */ lw     $v1, 0x40($sp)
/* 0604 */ lw     $t1, 0x48($s0)
/* 0608 */ mtc1   $zero, $f8
/* 060C */ sll    $t2, $v1, 2
/* 0610 */ addu   $t3, $t1, $t2
/* 0614 */ lwc1   $f0, 0x0($t3)
/* 0618 */ lw     $gp, 0x28($sp)
/* 061C */ c.le.s $f8, $f0
/* 0620 */ nop
/* 0624 */ bc1fl  .L634
/* 0628 */ lbu    $t4, 0x424($s0)
/* 062C */ swc1   $f0, 0x50($s0)
/* 0630 */ lbu    $t4, 0x424($s0)
.L634:
/* 0634 */ andi   $t5, $t4, 0xFFF7
/* 0638 */ sb     $t5, 0x424($s0)
.L63C:
/* 063C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0640 */ lw     $a2, GOT_D_8008C958($gp)
/* 0644 */ or     $a0, $s1, $zero
/* 0648 */ lw     $a1, 0x50($s0)
/* 064C */ addiu  $a3, $sp, 0x44
/* 0650 */ jalr   $t9
/* 0654 */ lw     $a2, 0x0($a2)
/* 0658 */ beqz   $v0, .L670
/* 065C */ lw     $gp, 0x28($sp)
/* 0660 */ lbu    $t9, 0x424($s0)
/* 0664 */ ori    $t6, $t9, 0x8
/* 0668 */ b      .L67C
/* 066C */ sb     $t6, 0x424($s0)
.L670:
/* 0670 */ lbu    $t7, 0x424($s0)
/* 0674 */ andi   $t8, $t7, 0xFFF7
/* 0678 */ sb     $t8, 0x424($s0)
.L67C:
/* 067C */ lw     $t9, GOT_objHandleAnimEvents($gp)
/* 0680 */ lw     $a1, GOT_D_8008C958($gp)
/* 0684 */ or     $a0, $s1, $zero
/* 0688 */ addiu  $a2, $sp, 0x44
/* 068C */ or     $a3, $zero, $zero
/* 0690 */ jalr   $t9
/* 0694 */ lw     $a1, 0x0($a1)
/* 0698 */ lw     $gp, 0x28($sp)
/* 069C */ lw     $t0, 0x4C($s0)
.L6A0:
/* 06A0 */ beql   $t0, $zero, .L760
/* 06A4 */ lw     $ra, 0x2C($sp)
/* 06A8 */ lbu    $t1, 0xAF($s1)
/* 06AC */ andi   $t2, $t1, 0x1
/* 06B0 */ beql   $t2, $zero, .L760
/* 06B4 */ lw     $ra, 0x2C($sp)
/* 06B8 */ lbu    $t3, 0x424($s0)
/* 06BC */ andi   $t4, $t3, 0x20
/* 06C0 */ beql   $t4, $zero, .L6F0
/* 06C4 */ lbu    $v1, 0x425($s0)
/* 06C8 */ lw     $t9, GOT_mathRnd($gp)
/* 06CC */ lbu    $a1, 0x426($s0)
/* 06D0 */ or     $a0, $zero, $zero
/* 06D4 */ jalr   $t9
/* 06D8 */ addiu  $a1, $a1, -0x1
/* 06DC */ lw     $gp, 0x28($sp)
/* 06E0 */ or     $a3, $v0, $zero
/* 06E4 */ b      .L6F4
/* 06E8 */ lbu    $v1, 0x425($s0)
/* 06EC */ lbu    $v1, 0x425($s0)
.L6F0:
/* 06F0 */ or     $a3, $v1, $zero
.L6F4:
/* 06F4 */ lbu    $t6, 0x426($s0)
/* 06F8 */ addiu  $t5, $v1, 0x1
/* 06FC */ andi   $t9, $t5, 0xFF
/* 0700 */ slt    $at, $t9, $t6
/* 0704 */ bnez   $at, .L710
/* 0708 */ sb     $t5, 0x425($s0)
/* 070C */ sb     $zero, 0x425($s0)
.L710:
/* 0710 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0714 */ lw     $t7, 0x4C($s0)
/* 0718 */ sll    $t8, $a3, 2
/* 071C */ lw     $t1, 0x0($t1)
/* 0720 */ addu   $t0, $t7, $t8
/* 0724 */ lw     $a0, 0x0($t0)
/* 0728 */ lw     $t2, 0x0($t1)
/* 072C */ or     $a1, $s1, $zero
/* 0730 */ addiu  $a2, $zero, -0x1
/* 0734 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0738 */ jalr   $t9
/* 073C */ nop
/* 0740 */ lw     $gp, 0x28($sp)
/* 0744 */ or     $a0, $zero, $zero
/* 0748 */ ori    $a1, $zero, 0x8000
/* 074C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0750 */ jalr   $t9
/* 0754 */ nop
/* 0758 */ lw     $gp, 0x28($sp)
.L75C:
/* 075C */ lw     $ra, 0x2C($sp)
.L760:
/* 0760 */ lw     $s0, 0x20($sp)
/* 0764 */ lw     $s1, 0x24($sp)
/* 0768 */ jr     $ra
/* 076C */ addiu  $sp, $sp, 0x70

# export 2
glabel NWmammothhelp_update
/* 0770 */ sw     $a0, 0x0($sp)
/* 0774 */ jr     $ra
/* 0778 */ nop

# export 3
glabel NWmammothhelp_print
/* 077C */ lui    $gp, 0x0
/* 0780 */ ori    $gp, $gp, 0x0
/* 0784 */ nop
/* 0788 */ addiu  $sp, $sp, -0x30
/* 078C */ sw     $ra, 0x24($sp)
/* 0790 */ sw     $gp, 0x20($sp)
/* 0794 */ lb     $t6, 0x47($sp)
/* 0798 */ lw     $v0, 0xB8($a0)
/* 079C */ lw     $t7, 0x40($sp)
/* 07A0 */ beqz   $t6, .L7F4
/* 07A4 */ lui    $at, 0x3F80
/* 07A8 */ lw     $t9, GOT_objDrawModel($gp)
/* 07AC */ mtc1   $at, $f4
/* 07B0 */ sw     $t7, 0x10($sp)
/* 07B4 */ sw     $v0, 0x2C($sp)
/* 07B8 */ sw     $a0, 0x30($sp)
/* 07BC */ jalr   $t9
/* 07C0 */ swc1   $f4, 0x14($sp)
/* 07C4 */ lw     $gp, 0x20($sp)
/* 07C8 */ lw     $v0, 0x2C($sp)
/* 07CC */ lw     $a0, 0x30($sp)
/* 07D0 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 07D4 */ addiu  $t8, $v0, 0x1C
/* 07D8 */ sw     $t8, 0x10($sp)
/* 07DC */ addiu  $a1, $zero, 0x1
/* 07E0 */ sw     $zero, 0x14($sp)
/* 07E4 */ addiu  $a2, $v0, 0x14
/* 07E8 */ jalr   $t9
/* 07EC */ addiu  $a3, $v0, 0x18
/* 07F0 */ lw     $gp, 0x20($sp)
.L7F4:
/* 07F4 */ lw     $ra, 0x24($sp)
/* 07F8 */ addiu  $sp, $sp, 0x30
/* 07FC */ jr     $ra
/* 0800 */ nop

# export 4
glabel NWmammothhelp_free
/* 0804 */ lui    $gp, 0x0
/* 0808 */ ori    $gp, $gp, 0x0
/* 080C */ nop
/* 0810 */ sw     $a0, 0x0($sp)
/* 0814 */ sw     $a1, 0x4($sp)
/* 0818 */ lw     $at, GOT_data($gp)
/* 081C */ sb     $zero, %lo(data_274)($at)
/* 0820 */ jr     $ra
/* 0824 */ nop

# export 5
glabel NWmammothhelp_getModelFlags
/* 0828 */ sw     $a0, 0x0($sp)
/* 082C */ addiu  $v0, $zero, 0xCB
/* 0830 */ jr     $ra
/* 0834 */ nop

# export 6
glabel NWmammothhelp_getStateSize
/* 0838 */ sw     $a0, 0x0($sp)
/* 083C */ sw     $a1, 0x4($sp)
/* 0840 */ addiu  $v0, $zero, 0x42C
/* 0844 */ jr     $ra
/* 0848 */ nop

# Event 3 sets bit 0x5A0; keeps the animation running.
glabel NWmammothhelp_seqCallback
/* 084C */ lui    $gp, 0x0
/* 0850 */ ori    $gp, $gp, 0x0
/* 0854 */ nop
/* 0858 */ addiu  $sp, $sp, -0x30
/* 085C */ sw     $s1, 0x18($sp)
/* 0860 */ sw     $s0, 0x14($sp)
/* 0864 */ sw     $a3, 0x3C($sp)
/* 0868 */ sll    $t6, $a3, 24
/* 086C */ sra    $a3, $t6, 24
/* 0870 */ or     $s0, $a0, $zero
/* 0874 */ or     $s1, $a2, $zero
/* 0878 */ sw     $ra, 0x24($sp)
/* 087C */ sw     $gp, 0x20($sp)
/* 0880 */ sw     $s2, 0x1C($sp)
/* 0884 */ sw     $a1, 0x34($sp)
/* 0888 */ lw     $t8, 0xB8($s0)
/* 088C */ or     $a0, $s0, $zero
/* 0890 */ beqz   $a3, .L8B8
/* 0894 */ sw     $t8, 0x2C($sp)
/* 0898 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 089C */ lw     $a2, GOT_D_8008C958($gp)
/* 08A0 */ lui    $a1, 0x3BA3
/* 08A4 */ ori    $a1, $a1, 0xD70A
/* 08A8 */ or     $a3, $zero, $zero
/* 08AC */ jalr   $t9
/* 08B0 */ lw     $a2, 0x0($a2)
/* 08B4 */ lw     $gp, 0x20($sp)
.L8B8:
/* 08B8 */ lw     $t9, 0x2C($sp)
/* 08BC */ lbu    $t0, 0x424($t9)
/* 08C0 */ andi   $t1, $t0, 0x1
/* 08C4 */ beql   $t1, $zero, .L8F4
/* 08C8 */ lbu    $t4, 0xAF($s0)
/* 08CC */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 08D0 */ addiu  $a1, $t9, 0x170
/* 08D4 */ or     $a0, $s0, $zero
/* 08D8 */ lw     $t2, 0x0($t2)
/* 08DC */ lw     $t3, 0x0($t2)
/* 08E0 */ lw     $t9, 0x20($t3)  # gDLL_objcollide[7]
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x20($sp)
/* 08F0 */ lbu    $t4, 0xAF($s0)
.L8F4:
/* 08F4 */ addiu  $s2, $zero, 0x3
/* 08F8 */ ori    $t5, $t4, 0x8
/* 08FC */ sb     $t5, 0xAF($s0)
/* 0900 */ lbu    $v1, 0x98($s1)
/* 0904 */ sb     $zero, 0x62($s1)
/* 0908 */ or     $s0, $s1, $zero
/* 090C */ blezl  $v1, .L95C
/* 0910 */ mtc1   $zero, $f4
/* 0914 */ lbu    $t6, 0x8E($s0)
.L918:
/* 0918 */ addu   $v0, $v1, $s1
/* 091C */ bne    $s2, $t6, .L948
/* 0920 */ nop
/* 0924 */ lw     $t9, GOT_bitTableSet($gp)
/* 0928 */ addiu  $a0, $zero, 0x5A0
/* 092C */ addiu  $a1, $zero, 0x1
/* 0930 */ jalr   $t9
/* 0934 */ nop
/* 0938 */ lbu    $v1, 0x98($s1)
/* 093C */ lw     $gp, 0x20($sp)
/* 0940 */ b      .L948
/* 0944 */ addu   $v0, $v1, $s1
.L948:
/* 0948 */ addiu  $s0, $s0, 0x1
/* 094C */ sltu   $at, $s0, $v0
/* 0950 */ bnel   $at, $zero, .L918
/* 0954 */ lbu    $t6, 0x8E($s0)
/* 0958 */ mtc1   $zero, $f4
.L95C:
/* 095C */ lw     $t7, 0x2C($sp)
/* 0960 */ or     $v0, $zero, $zero
/* 0964 */ swc1   $f4, 0x58($t7)
/* 0968 */ lw     $ra, 0x24($sp)
/* 096C */ lw     $s0, 0x14($sp)
/* 0970 */ lw     $s1, 0x18($sp)
/* 0974 */ lw     $s2, 0x1C($sp)
/* 0978 */ jr     $ra
/* 097C */ addiu  $sp, $sp, 0x30

# At night: lies down, sleeps and wakes (animations 4 to 6), with sounds.
glabel NWmammothhelp_updateSleep
/* 0980 */ lui    $gp, 0x0
/* 0984 */ ori    $gp, $gp, 0x0
/* 0988 */ nop
/* 098C */ addiu  $sp, $sp, -0x68
/* 0990 */ sw     $s0, 0x24($sp)
/* 0994 */ or     $s0, $a0, $zero
/* 0998 */ sw     $ra, 0x2C($sp)
/* 099C */ sw     $gp, 0x28($sp)
/* 09A0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 09A4 */ lw     $t6, 0xB8($s0)
/* 09A8 */ lw     $a2, GOT_D_8008C958($gp)
/* 09AC */ lui    $a1, 0x3BC4
/* 09B0 */ ori    $a1, $a1, 0x9BA6
/* 09B4 */ or     $a0, $s0, $zero
/* 09B8 */ addiu  $a3, $sp, 0x4C
/* 09BC */ sw     $t6, 0x48($sp)
/* 09C0 */ jalr   $t9
/* 09C4 */ lw     $a2, 0x0($a2)
/* 09C8 */ lb     $t7, 0x67($sp)
/* 09CC */ lw     $gp, 0x28($sp)
/* 09D0 */ sw     $v0, 0x3C($sp)
/* 09D4 */ beqz   $t7, .L9EC
/* 09D8 */ or     $a0, $s0, $zero
/* 09DC */ lb     $a3, 0x5F($sp)
/* 09E0 */ sltiu  $t8, $a3, 0x1
/* 09E4 */ b      .L9F0
/* 09E8 */ or     $a3, $t8, $zero
.L9EC:
/* 09EC */ or     $a3, $zero, $zero
.L9F0:
/* 09F0 */ lw     $t9, GOT_objFindTexture($gp)
/* 09F4 */ addiu  $a1, $zero, 0x5
/* 09F8 */ or     $a2, $zero, $zero
/* 09FC */ jalr   $t9
/* 0A00 */ sw     $a3, 0x38($sp)
/* 0A04 */ lw     $gp, 0x28($sp)
/* 0A08 */ sw     $v0, 0x44($sp)
/* 0A0C */ or     $a0, $s0, $zero
/* 0A10 */ lw     $t9, GOT_objFindTexture($gp)
/* 0A14 */ addiu  $a1, $zero, 0x4
/* 0A18 */ or     $a2, $zero, $zero
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lbu    $t9, 0xAF($s0)
/* 0A28 */ lh     $v1, 0xA0($s0)
/* 0A2C */ lw     $gp, 0x28($sp)
/* 0A30 */ lw     $a3, 0x38($sp)
/* 0A34 */ addiu  $at, $zero, 0x4
/* 0A38 */ ori    $t1, $t9, 0x8
/* 0A3C */ or     $t0, $v0, $zero
/* 0A40 */ beq    $v1, $at, .LA64
/* 0A44 */ sb     $t1, 0xAF($s0)
/* 0A48 */ addiu  $at, $zero, 0x5
/* 0A4C */ beq    $v1, $at, .LB1C
/* 0A50 */ addiu  $at, $zero, 0x6
/* 0A54 */ beq    $v1, $at, .LBDC
/* 0A58 */ lw     $v0, 0x48($sp)
/* 0A5C */ b      .LC68
/* 0A60 */ or     $a0, $s0, $zero
.LA64:
/* 0A64 */ beql   $a3, $zero, .LAB0
/* 0A68 */ lw     $t4, 0x3C($sp)
/* 0A6C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0A70 */ sw     $zero, 0x10($sp)
/* 0A74 */ sw     $zero, 0x14($sp)
/* 0A78 */ lw     $t2, 0x0($t2)
/* 0A7C */ sw     $zero, 0x18($sp)
/* 0A80 */ sw     $t0, 0x40($sp)
/* 0A84 */ lw     $t3, 0x0($t2)
/* 0A88 */ or     $a0, $s0, $zero
/* 0A8C */ addiu  $a1, $zero, 0x129
/* 0A90 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0A94 */ addiu  $a2, $zero, 0x7F
/* 0A98 */ or     $a3, $zero, $zero
/* 0A9C */ jalr   $t9
/* 0AA0 */ nop
/* 0AA4 */ lw     $gp, 0x28($sp)
/* 0AA8 */ lw     $t0, 0x40($sp)
/* 0AAC */ lw     $t4, 0x3C($sp)
.LAB0:
/* 0AB0 */ or     $a0, $s0, $zero
/* 0AB4 */ addiu  $a1, $zero, 0x5
/* 0AB8 */ beql   $t4, $zero, .LCB0
/* 0ABC */ addiu  $v0, $zero, 0x1
/* 0AC0 */ lw     $t9, GOT_objSetAnim($gp)
/* 0AC4 */ addiu  $a2, $zero, 0x0
/* 0AC8 */ or     $a3, $zero, $zero
/* 0ACC */ jalr   $t9
/* 0AD0 */ sw     $t0, 0x40($sp)
/* 0AD4 */ lw     $v1, 0x44($sp)
/* 0AD8 */ lw     $gp, 0x28($sp)
/* 0ADC */ lw     $t0, 0x40($sp)
/* 0AE0 */ beqz   $v1, .LAEC
/* 0AE4 */ addiu  $t5, $zero, 0x200
/* 0AE8 */ sw     $t5, 0x0($v1)
.LAEC:
/* 0AEC */ beqz   $t0, .LAF8
/* 0AF0 */ addiu  $t6, $zero, 0x200
/* 0AF4 */ sw     $t6, 0x0($t0)
.LAF8:
/* 0AF8 */ lw     $t9, GOT_mathRnd($gp)
/* 0AFC */ or     $a0, $zero, $zero
/* 0B00 */ addiu  $a1, $zero, 0x12C
/* 0B04 */ jalr   $t9
/* 0B08 */ nop
/* 0B0C */ lw     $t7, 0x48($sp)
/* 0B10 */ lw     $gp, 0x28($sp)
/* 0B14 */ b      .LCAC
/* 0B18 */ sh     $v0, 0xA($t7)
.LB1C:
/* 0B1C */ beql   $a3, $zero, .LB68
/* 0B20 */ lw     $v0, 0x48($sp)
/* 0B24 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0B28 */ sw     $zero, 0x10($sp)
/* 0B2C */ sw     $zero, 0x14($sp)
/* 0B30 */ lw     $t8, 0x0($t8)
/* 0B34 */ sw     $zero, 0x18($sp)
/* 0B38 */ sw     $t0, 0x40($sp)
/* 0B3C */ lw     $t1, 0x0($t8)
/* 0B40 */ or     $a0, $s0, $zero
/* 0B44 */ addiu  $a1, $zero, 0x12A
/* 0B48 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0B4C */ addiu  $a2, $zero, 0x7F
/* 0B50 */ or     $a3, $zero, $zero
/* 0B54 */ jalr   $t9
/* 0B58 */ nop
/* 0B5C */ lw     $gp, 0x28($sp)
/* 0B60 */ lw     $t0, 0x40($sp)
/* 0B64 */ lw     $v0, 0x48($sp)
.LB68:
/* 0B68 */ lw     $t3, GOT_D_8008C950($gp)
/* 0B6C */ lw     $t5, GOT_data($gp)
/* 0B70 */ lh     $t2, 0xA($v0)
/* 0B74 */ lbu    $t3, 0x0($t3)
/* 0B78 */ subu   $t4, $t2, $t3
/* 0B7C */ sh     $t4, 0xA($v0)
/* 0B80 */ lbu    $t5, %lo(data_270)($t5)
/* 0B84 */ bnel   $t5, $zero, .LCB0
/* 0B88 */ addiu  $v0, $zero, 0x1
/* 0B8C */ lh     $t6, 0xA($v0)
/* 0B90 */ or     $a0, $s0, $zero
/* 0B94 */ addiu  $a1, $zero, 0x6
/* 0B98 */ bgtzl  $t6, .LCB0
/* 0B9C */ addiu  $v0, $zero, 0x1
/* 0BA0 */ lw     $t9, GOT_objSetAnim($gp)
/* 0BA4 */ addiu  $a2, $zero, 0x0
/* 0BA8 */ or     $a3, $zero, $zero
/* 0BAC */ jalr   $t9
/* 0BB0 */ sw     $t0, 0x40($sp)
/* 0BB4 */ lw     $v1, 0x44($sp)
/* 0BB8 */ lw     $gp, 0x28($sp)
/* 0BBC */ lw     $t0, 0x40($sp)
/* 0BC0 */ beqz   $v1, .LBCC
/* 0BC4 */ nop
/* 0BC8 */ sw     $zero, 0x0($v1)
.LBCC:
/* 0BCC */ beql   $t0, $zero, .LCB0
/* 0BD0 */ addiu  $v0, $zero, 0x1
/* 0BD4 */ b      .LCAC
/* 0BD8 */ sw     $zero, 0x0($t0)
.LBDC:
/* 0BDC */ beql   $a3, $zero, .LC20
/* 0BE0 */ lw     $t1, 0x3C($sp)
/* 0BE4 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0BE8 */ sw     $zero, 0x10($sp)
/* 0BEC */ sw     $zero, 0x14($sp)
/* 0BF0 */ lw     $t7, 0x0($t7)
/* 0BF4 */ sw     $zero, 0x18($sp)
/* 0BF8 */ or     $a0, $s0, $zero
/* 0BFC */ lw     $t8, 0x0($t7)
/* 0C00 */ addiu  $a1, $zero, 0x12B
/* 0C04 */ addiu  $a2, $zero, 0x7F
/* 0C08 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0C0C */ or     $a3, $zero, $zero
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ lw     $gp, 0x28($sp)
/* 0C1C */ lw     $t1, 0x3C($sp)
.LC20:
/* 0C20 */ or     $a0, $s0, $zero
/* 0C24 */ beql   $t1, $zero, .LCB0
/* 0C28 */ addiu  $v0, $zero, 0x1
/* 0C2C */ lw     $t9, GOT_objSetAnim($gp)
/* 0C30 */ or     $a1, $zero, $zero
/* 0C34 */ addiu  $a2, $zero, 0x0
/* 0C38 */ jalr   $t9
/* 0C3C */ or     $a3, $zero, $zero
/* 0C40 */ lw     $v1, 0x48($sp)
/* 0C44 */ lw     $gp, 0x28($sp)
/* 0C48 */ or     $v0, $zero, $zero
/* 0C4C */ lhu    $t2, 0xC($v1)
/* 0C50 */ andi   $t3, $t2, 0x7FFF
/* 0C54 */ sh     $t3, 0xC($v1)
/* 0C58 */ lbu    $t4, 0xAF($s0)
/* 0C5C */ andi   $t5, $t4, 0xFFF7
/* 0C60 */ b      .LCB0
/* 0C64 */ sb     $t5, 0xAF($s0)
.LC68:
/* 0C68 */ lw     $t7, GOT_D_8008C950($gp)
/* 0C6C */ lh     $t6, 0xA($v0)
/* 0C70 */ lbu    $t7, 0x0($t7)
/* 0C74 */ subu   $t8, $t6, $t7
/* 0C78 */ sh     $t8, 0xA($v0)
/* 0C7C */ lh     $t9, 0xA($v0)
/* 0C80 */ bgtzl  $t9, .LCB0
/* 0C84 */ addiu  $v0, $zero, 0x1
/* 0C88 */ lw     $t9, GOT_objSetAnim($gp)
/* 0C8C */ addiu  $a1, $zero, 0x4
/* 0C90 */ addiu  $a2, $zero, 0x0
/* 0C94 */ jalr   $t9
/* 0C98 */ or     $a3, $zero, $zero
/* 0C9C */ mtc1   $zero, $f4
/* 0CA0 */ lw     $t1, 0x48($sp)
/* 0CA4 */ lw     $gp, 0x28($sp)
/* 0CA8 */ swc1   $f4, 0x58($t1)
.LCAC:
/* 0CAC */ addiu  $v0, $zero, 0x1
.LCB0:
/* 0CB0 */ lw     $ra, 0x2C($sp)
/* 0CB4 */ lw     $s0, 0x24($sp)
/* 0CB8 */ addiu  $sp, $sp, 0x68
/* 0CBC */ jr     $ra
/* 0CC0 */ nop

# Looks at the player when he is within 200 units.
glabel NWmammothhelp_lookAtPlayer
/* 0CC4 */ lui    $gp, 0x0
/* 0CC8 */ ori    $gp, $gp, 0x0
/* 0CCC */ nop
/* 0CD0 */ addiu  $sp, $sp, -0x28
/* 0CD4 */ sw     $ra, 0x1C($sp)
/* 0CD8 */ sw     $gp, 0x18($sp)
/* 0CDC */ sw     $a1, 0x2C($sp)
/* 0CE0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0CE4 */ lw     $v1, 0xB8($a0)
/* 0CE8 */ jalr   $t9
/* 0CEC */ sw     $v1, 0x24($sp)
/* 0CF0 */ lw     $t6, 0x2C($sp)
/* 0CF4 */ lw     $gp, 0x18($sp)
/* 0CF8 */ lw     $v1, 0x24($sp)
/* 0CFC */ beql   $t6, $zero, .LD4C
/* 0D00 */ sb     $zero, 0x400($v1)
/* 0D04 */ beqz   $v0, .LD48
/* 0D08 */ lui    $at, 0x4348
/* 0D0C */ lwc1   $f4, 0x20($v1)
/* 0D10 */ mtc1   $at, $f6
/* 0D14 */ addiu  $t7, $zero, 0x1
/* 0D18 */ c.lt.s $f4, $f6
/* 0D1C */ nop
/* 0D20 */ bc1fl  .LD4C
/* 0D24 */ sb     $zero, 0x400($v1)
/* 0D28 */ sb     $t7, 0x400($v1)
/* 0D2C */ lwc1   $f8, 0xC($v0)
/* 0D30 */ swc1   $f8, 0x404($v1)
/* 0D34 */ lwc1   $f10, 0x10($v0)
/* 0D38 */ swc1   $f10, 0x408($v1)
/* 0D3C */ lwc1   $f16, 0x14($v0)
/* 0D40 */ b      .LD4C
/* 0D44 */ swc1   $f16, 0x40C($v1)
.LD48:
/* 0D48 */ sb     $zero, 0x400($v1)
.LD4C:
/* 0D4C */ lw     $ra, 0x1C($sp)
/* 0D50 */ addiu  $sp, $sp, 0x28
/* 0D54 */ jr     $ra
/* 0D58 */ nop

# Kind 0: stage 0, looks at the player.
glabel NWmammothhelp_setupItemQuest
/* 0D5C */ sw     $a0, 0x0($sp)
/* 0D60 */ lbu    $t6, 0x424($a1)
/* 0D64 */ sh     $zero, 0xC($a1)
/* 0D68 */ ori    $t7, $t6, 0x44
/* 0D6C */ sb     $t7, 0x424($a1)
/* 0D70 */ lh     $t8, 0x18($a2)
/* 0D74 */ sh     $t8, 0x4($a1)
/* 0D78 */ jr     $ra
/* 0D7C */ nop

# Kind 0: talks by stage; wants item 0x576 twice (bit 0x578); sleeps at night.
glabel NWmammothhelp_updateItemQuest
/* 0D80 */ lui    $gp, 0x0
/* 0D84 */ ori    $gp, $gp, 0x0
/* 0D88 */ nop
/* 0D8C */ addiu  $sp, $sp, -0x28
/* 0D90 */ sw     $s1, 0x1C($sp)
/* 0D94 */ sw     $s0, 0x18($sp)
/* 0D98 */ or     $s0, $a0, $zero
/* 0D9C */ or     $s1, $a1, $zero
/* 0DA0 */ sw     $ra, 0x24($sp)
/* 0DA4 */ sw     $gp, 0x20($sp)
/* 0DA8 */ sw     $a2, 0x30($sp)
/* 0DAC */ lw     $t6, GOT_data($gp)
/* 0DB0 */ lbu    $t6, %lo(data_270)($t6)
/* 0DB4 */ beql   $t6, $zero, .LE00
/* 0DB8 */ lhu    $t3, 0xC($s1)
/* 0DBC */ lw     $t9, GOT_mathRnd($gp)
/* 0DC0 */ or     $a0, $zero, $zero
/* 0DC4 */ addiu  $a1, $zero, 0x12C
/* 0DC8 */ jalr   $t9
/* 0DCC */ nop
/* 0DD0 */ lhu    $t7, 0xC($s1)
/* 0DD4 */ lw     $gp, 0x20($sp)
/* 0DD8 */ sh     $v0, 0xA($s1)
/* 0DDC */ ori    $t8, $t7, 0x8000
/* 0DE0 */ sh     $t8, 0xC($s1)
/* 0DE4 */ lbu    $t9, 0xAF($s0)
/* 0DE8 */ ori    $t1, $t9, 0x8
/* 0DEC */ sb     $t1, 0xAF($s0)
/* 0DF0 */ andi   $t2, $t1, 0xFFFE
/* 0DF4 */ b      .L11B0
/* 0DF8 */ sb     $t2, 0xAF($s0)
/* 0DFC */ lhu    $t3, 0xC($s1)
.LE00:
/* 0E00 */ or     $a0, $s0, $zero
/* 0E04 */ andi   $t4, $t3, 0x7FFF
/* 0E08 */ sh     $t4, 0xC($s1)
/* 0E0C */ lh     $t5, 0xA0($s0)
/* 0E10 */ beqz   $t5, .LE30
/* 0E14 */ nop
/* 0E18 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E1C */ or     $a1, $zero, $zero
/* 0E20 */ addiu  $a2, $zero, 0x0
/* 0E24 */ jalr   $t9
/* 0E28 */ or     $a3, $zero, $zero
/* 0E2C */ lw     $gp, 0x20($sp)
.LE30:
/* 0E30 */ lw     $t6, GOT_D_8008C950($gp)
/* 0E34 */ or     $a0, $s0, $zero
/* 0E38 */ lw     $a1, 0x50($s1)
/* 0E3C */ lbu    $t6, 0x0($t6)
/* 0E40 */ lui    $at, 0x4F80
/* 0E44 */ mtc1   $t6, $f4
/* 0E48 */ bgez   $t6, .LE5C
/* 0E4C */ cvt.s.w $f4, $f4
/* 0E50 */ mtc1   $at, $f6
/* 0E54 */ nop
/* 0E58 */ add.s  $f4, $f4, $f6
.LE5C:
/* 0E5C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0E60 */ mfc1   $a2, $f4
/* 0E64 */ or     $a3, $zero, $zero
/* 0E68 */ jalr   $t9
/* 0E6C */ nop
/* 0E70 */ lw     $gp, 0x20($sp)
/* 0E74 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0E78 */ jalr   $t9
/* 0E7C */ nop
/* 0E80 */ beqz   $v0, .L11B0
/* 0E84 */ lw     $gp, 0x20($sp)
/* 0E88 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0E8C */ addiu  $a0, $s0, 0x18
/* 0E90 */ addiu  $a1, $v0, 0x18
/* 0E94 */ jalr   $t9
/* 0E98 */ nop
/* 0E9C */ lh     $t7, 0x4($s1)
/* 0EA0 */ lw     $gp, 0x20($sp)
/* 0EA4 */ mtc1   $t7, $f8
/* 0EA8 */ nop
/* 0EAC */ cvt.s.w $f2, $f8
/* 0EB0 */ mul.s  $f10, $f2, $f2
/* 0EB4 */ c.lt.s $f10, $f0
/* 0EB8 */ nop
/* 0EBC */ bc1fl  .LF38
/* 0EC0 */ sh     $zero, 0xA($s1)
/* 0EC4 */ lw     $t9, GOT_D_8008C950($gp)
/* 0EC8 */ lh     $t8, 0xA($s1)
/* 0ECC */ lbu    $t9, 0x0($t9)
/* 0ED0 */ addu   $t0, $t8, $t9
/* 0ED4 */ sh     $t0, 0xA($s1)
/* 0ED8 */ lh     $t1, 0xA($s1)
/* 0EDC */ slti   $at, $t1, 0x385
/* 0EE0 */ bnel   $at, $zero, .L11B4
/* 0EE4 */ lw     $ra, 0x24($sp)
/* 0EE8 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 0EEC */ addiu  $a0, $zero, 0x7
/* 0EF0 */ or     $a1, $s0, $zero
/* 0EF4 */ lw     $t2, 0x0($t2)
/* 0EF8 */ addiu  $a2, $zero, -0x1
/* 0EFC */ lw     $t3, 0x0($t2)
/* 0F00 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 0F04 */ jalr   $t9
/* 0F08 */ nop
/* 0F0C */ lw     $gp, 0x20($sp)
/* 0F10 */ or     $a0, $zero, $zero
/* 0F14 */ addiu  $a1, $zero, 0x32
/* 0F18 */ lw     $t9, GOT_mathRnd($gp)
/* 0F1C */ jalr   $t9
/* 0F20 */ nop
/* 0F24 */ lw     $gp, 0x20($sp)
/* 0F28 */ negu   $t4, $v0
/* 0F2C */ b      .L11B0
/* 0F30 */ sh     $t4, 0xA($s1)
/* 0F34 */ sh     $zero, 0xA($s1)
.LF38:
/* 0F38 */ lbu    $t5, 0xAF($s0)
/* 0F3C */ andi   $t6, $t5, 0xFFF7
/* 0F40 */ sb     $t6, 0xAF($s0)
/* 0F44 */ lhu    $t7, 0xC($s1)
/* 0F48 */ sltiu  $at, $t7, 0x7
/* 0F4C */ beql   $at, $zero, .L1154
/* 0F50 */ lbu    $v0, 0xAF($s0)
/* 0F54 */ lw     $at, GOT_ro($gp)
/* 0F58 */ sll    $t7, $t7, 2
/* 0F5C */ addu   $at, $at, $t7
/* 0F60 */ lw     $t7, %lo(jtbl_5C)($at)
/* 0F64 */ addu   $t7, $t7, $gp
/* 0F68 */ jr     $t7
/* 0F6C */ nop
.LF70:
/* 0F70 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F74 */ addiu  $a0, $zero, 0xD3
/* 0F78 */ jalr   $t9
/* 0F7C */ nop
/* 0F80 */ beqz   $v0, .LF90
/* 0F84 */ lw     $gp, 0x20($sp)
/* 0F88 */ addiu  $t8, $zero, 0x1
/* 0F8C */ sh     $t8, 0xC($s1)
.LF90:
/* 0F90 */ b      .L1154
/* 0F94 */ lbu    $v0, 0xAF($s0)
.LF98:
/* 0F98 */ lw     $t9, GOT_bitTableGet($gp)
/* 0F9C */ addiu  $a0, $zero, 0x578
/* 0FA0 */ jalr   $t9
/* 0FA4 */ nop
/* 0FA8 */ beqz   $v0, .LFC8
/* 0FAC */ lw     $gp, 0x20($sp)
/* 0FB0 */ addiu  $at, $zero, 0x1
/* 0FB4 */ beq    $v0, $at, .L1004
/* 0FB8 */ addiu  $t2, $zero, 0x4
/* 0FBC */ addiu  $t0, $zero, 0x6
/* 0FC0 */ b      .L1008
/* 0FC4 */ sh     $t0, 0xC($s1)
.LFC8:
/* 0FC8 */ lw     $t9, GOT_bitTableGet($gp)
/* 0FCC */ addiu  $a0, $zero, 0x8E
/* 0FD0 */ jalr   $t9
/* 0FD4 */ nop
/* 0FD8 */ bnez   $v0, .LFF8
/* 0FDC */ lw     $gp, 0x20($sp)
/* 0FE0 */ lw     $t9, GOT_bitTableGet($gp)
/* 0FE4 */ addiu  $a0, $zero, 0x116
/* 0FE8 */ jalr   $t9
/* 0FEC */ nop
/* 0FF0 */ beqz   $v0, .L1008
/* 0FF4 */ lw     $gp, 0x20($sp)
.LFF8:
/* 0FF8 */ addiu  $t1, $zero, 0x2
/* 0FFC */ b      .L1008
/* 1000 */ sh     $t1, 0xC($s1)
.L1004:
/* 1004 */ sh     $t2, 0xC($s1)
.L1008:
/* 1008 */ b      .L1154
/* 100C */ lbu    $v0, 0xAF($s0)
.L1010:
/* 1010 */ lbu    $t3, 0xAF($s0)
/* 1014 */ andi   $t9, $t3, 0x4
/* 1018 */ beqz   $t9, .L10A4
/* 101C */ nop
/* 1020 */ lw     $t4, GOT_gDLL_hud($gp)
/* 1024 */ addiu  $a0, $zero, 0x576
/* 1028 */ lw     $t4, 0x0($t4)
/* 102C */ lw     $t5, 0x0($t4)
/* 1030 */ lw     $t9, 0x20($t5)  # gDLL_hud[7]
/* 1034 */ jalr   $t9
/* 1038 */ nop
/* 103C */ beqz   $v0, .L10A4
/* 1040 */ lw     $gp, 0x20($sp)
/* 1044 */ lw     $t9, GOT_bitTableSet($gp)
/* 1048 */ addiu  $a0, $zero, 0x578
/* 104C */ addiu  $a1, $zero, 0x1
/* 1050 */ jalr   $t9
/* 1054 */ nop
/* 1058 */ lw     $gp, 0x20($sp)
/* 105C */ addiu  $a0, $zero, 0x576
/* 1060 */ lw     $t9, GOT_bitTableDecrement($gp)
/* 1064 */ jalr   $t9
/* 1068 */ nop
/* 106C */ lw     $gp, 0x20($sp)
/* 1070 */ addiu  $a0, $zero, 0x3
/* 1074 */ or     $a1, $s0, $zero
/* 1078 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 107C */ addiu  $a2, $zero, -0x1
/* 1080 */ lw     $t6, 0x0($t6)
/* 1084 */ lw     $t7, 0x0($t6)
/* 1088 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 108C */ jalr   $t9
/* 1090 */ nop
/* 1094 */ lw     $gp, 0x20($sp)
/* 1098 */ addiu  $t8, $zero, 0x4
/* 109C */ b      .L11B0
/* 10A0 */ sh     $t8, 0xC($s1)
.L10A4:
/* 10A4 */ b      .L1154
/* 10A8 */ lbu    $v0, 0xAF($s0)
.L10AC:
/* 10AC */ lbu    $t0, 0xAF($s0)
/* 10B0 */ andi   $t1, $t0, 0x4
/* 10B4 */ beqz   $t1, .L1140
/* 10B8 */ nop
/* 10BC */ lw     $t2, GOT_gDLL_hud($gp)
/* 10C0 */ addiu  $a0, $zero, 0x576
/* 10C4 */ lw     $t2, 0x0($t2)
/* 10C8 */ lw     $t3, 0x0($t2)
/* 10CC */ lw     $t9, 0x20($t3)  # gDLL_hud[7]
/* 10D0 */ jalr   $t9
/* 10D4 */ nop
/* 10D8 */ beqz   $v0, .L1140
/* 10DC */ lw     $gp, 0x20($sp)
/* 10E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 10E4 */ addiu  $a0, $zero, 0x578
/* 10E8 */ addiu  $a1, $zero, 0x2
/* 10EC */ jalr   $t9
/* 10F0 */ nop
/* 10F4 */ lw     $gp, 0x20($sp)
/* 10F8 */ addiu  $a0, $zero, 0x576
/* 10FC */ lw     $t9, GOT_bitTableDecrement($gp)
/* 1100 */ jalr   $t9
/* 1104 */ nop
/* 1108 */ lw     $gp, 0x20($sp)
/* 110C */ addiu  $a0, $zero, 0x5
/* 1110 */ or     $a1, $s0, $zero
/* 1114 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 1118 */ addiu  $a2, $zero, -0x1
/* 111C */ lw     $t4, 0x0($t4)
/* 1120 */ lw     $t5, 0x0($t4)
/* 1124 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 1128 */ jalr   $t9
/* 112C */ nop
/* 1130 */ lw     $gp, 0x20($sp)
/* 1134 */ addiu  $t6, $zero, 0x6
/* 1138 */ b      .L11B0
/* 113C */ sh     $t6, 0xC($s1)
.L1140:
/* 1140 */ b      .L1154
/* 1144 */ lbu    $v0, 0xAF($s0)
.L1148:
/* 1148 */ b      .L1154
/* 114C */ lbu    $v0, 0xAF($s0)
.L1150:
/* 1150 */ lbu    $v0, 0xAF($s0)
.L1154:
/* 1154 */ andi   $t7, $v0, 0x1
/* 1158 */ beqz   $t7, .L11B0
/* 115C */ andi   $t8, $v0, 0xFFFE
/* 1160 */ sb     $t8, 0xAF($s0)
/* 1164 */ lhu    $a0, 0xC($s1)
/* 1168 */ slti   $at, $a0, 0x7
/* 116C */ beql   $at, $zero, .L11B4
/* 1170 */ lw     $ra, 0x24($sp)
/* 1174 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 1178 */ or     $a1, $s0, $zero
/* 117C */ addiu  $a2, $zero, -0x1
/* 1180 */ lw     $t0, 0x0($t0)
/* 1184 */ lw     $t1, 0x0($t0)
/* 1188 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 118C */ jalr   $t9
/* 1190 */ nop
/* 1194 */ lw     $gp, 0x20($sp)
/* 1198 */ or     $a0, $zero, $zero
/* 119C */ ori    $a1, $zero, 0x8000
/* 11A0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 11A4 */ jalr   $t9
/* 11A8 */ nop
/* 11AC */ lw     $gp, 0x20($sp)
.L11B0:
/* 11B0 */ lw     $ra, 0x24($sp)
.L11B4:
/* 11B4 */ lw     $s0, 0x18($sp)
/* 11B8 */ lw     $s1, 0x1C($sp)
/* 11BC */ jr     $ra
/* 11C0 */ addiu  $sp, $sp, 0x28

# Kind 2: only sets the flags to look at the player.
glabel NWmammothhelp_setupTurning
/* 11C4 */ sw     $a0, 0x0($sp)
/* 11C8 */ sw     $a2, 0x8($sp)
/* 11CC */ lbu    $t6, 0x424($a1)
/* 11D0 */ ori    $t7, $t6, 0x44
/* 11D4 */ sb     $t7, 0x424($a1)
/* 11D8 */ jr     $ra
/* 11DC */ nop

# Kind 2: now and then plays animation 1 towards where the player is going.
glabel NWmammothhelp_updateTurning
/* 11E0 */ lui    $gp, 0x0
/* 11E4 */ ori    $gp, $gp, 0x0
/* 11E8 */ nop
/* 11EC */ addiu  $sp, $sp, -0x80
/* 11F0 */ sw     $s0, 0x18($sp)
/* 11F4 */ or     $s0, $a0, $zero
/* 11F8 */ sw     $ra, 0x24($sp)
/* 11FC */ sw     $gp, 0x20($sp)
/* 1200 */ sw     $s1, 0x1C($sp)
/* 1204 */ sw     $a1, 0x84($sp)
/* 1208 */ sw     $a2, 0x88($sp)
/* 120C */ lw     $t6, GOT_D_8008C950($gp)
/* 1210 */ lui    $a1, 0x3BA3
/* 1214 */ lw     $s1, 0xB8($s0)
/* 1218 */ lbu    $t6, 0x0($t6)
/* 121C */ ori    $a1, $a1, 0xD70A
/* 1220 */ or     $a0, $s0, $zero
/* 1224 */ mtc1   $t6, $f4
/* 1228 */ lui    $at, 0x4F80
/* 122C */ bgez   $t6, .L1240
/* 1230 */ cvt.s.w $f4, $f4
/* 1234 */ mtc1   $at, $f6
/* 1238 */ nop
/* 123C */ add.s  $f4, $f4, $f6
.L1240:
/* 1240 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1244 */ mfc1   $a2, $f4
/* 1248 */ or     $a3, $zero, $zero
/* 124C */ jalr   $t9
/* 1250 */ nop
/* 1254 */ lhu    $v1, 0xC($s1)
/* 1258 */ lw     $gp, 0x20($sp)
/* 125C */ sltiu  $at, $v1, 0x6
/* 1260 */ beql   $at, $zero, .L173C
/* 1264 */ lw     $ra, 0x24($sp)
/* 1268 */ lw     $at, GOT_ro($gp)
/* 126C */ sll    $t7, $v1, 2
/* 1270 */ addu   $at, $at, $t7
/* 1274 */ lw     $t7, %lo(jtbl_78)($at)
/* 1278 */ addu   $t7, $t7, $gp
/* 127C */ jr     $t7
/* 1280 */ nop
.L1284:
/* 1284 */ mtc1   $zero, $f0
/* 1288 */ lui    $at, 0x4120
/* 128C */ mtc1   $at, $f8
/* 1290 */ lui    $at, 0xC1C8
/* 1294 */ mtc1   $at, $f10
/* 1298 */ lw     $t9, GOT_vec3fRotate($gp)
/* 129C */ sh     $zero, 0x60($sp)
/* 12A0 */ sh     $zero, 0x5E($sp)
/* 12A4 */ swc1   $f0, 0x50($sp)
/* 12A8 */ swc1   $f0, 0x70($sp)
/* 12AC */ swc1   $f0, 0x6C($sp)
/* 12B0 */ swc1   $f0, 0x68($sp)
/* 12B4 */ swc1   $f8, 0x54($sp)
/* 12B8 */ swc1   $f10, 0x58($sp)
/* 12BC */ lhu    $t8, 0xE($s1)
/* 12C0 */ addiu  $a0, $sp, 0x5C
/* 12C4 */ addiu  $a1, $sp, 0x50
/* 12C8 */ swc1   $f0, 0x64($sp)
/* 12CC */ jalr   $t9
/* 12D0 */ sh     $t8, 0x5C($sp)
/* 12D4 */ lwc1   $f16, 0x50($sp)
/* 12D8 */ lwc1   $f18, 0x14($s1)
/* 12DC */ lwc1   $f6, 0x54($sp)
/* 12E0 */ lw     $gp, 0x20($sp)
/* 12E4 */ add.s  $f4, $f16, $f18
/* 12E8 */ lwc1   $f16, 0x58($sp)
/* 12EC */ addiu  $t9, $zero, 0x1
/* 12F0 */ swc1   $f4, 0x68($sp)
/* 12F4 */ lwc1   $f8, 0x10($s0)
/* 12F8 */ add.s  $f10, $f6, $f8
/* 12FC */ swc1   $f10, 0x6C($sp)
/* 1300 */ lwc1   $f18, 0x1C($s1)
/* 1304 */ sh     $zero, 0x5C($sp)
/* 1308 */ add.s  $f4, $f16, $f18
/* 130C */ swc1   $f4, 0x70($sp)
/* 1310 */ b      .L1738
/* 1314 */ sh     $t9, 0xC($s1)
.L1318:
/* 1318 */ lui    $at, 0x3E80
/* 131C */ mtc1   $at, $f6
/* 1320 */ lwc1   $f8, 0x98($s0)
/* 1324 */ lui    $at, 0x41A0
/* 1328 */ addiu  $a0, $sp, 0x5C
/* 132C */ c.lt.s $f6, $f8
/* 1330 */ addiu  $a1, $sp, 0x50
/* 1334 */ bc1fl  .L173C
/* 1338 */ lw     $ra, 0x24($sp)
/* 133C */ mtc1   $zero, $f0
/* 1340 */ mtc1   $at, $f10
/* 1344 */ lui    $at, 0xC1A0
/* 1348 */ mtc1   $at, $f16
/* 134C */ lw     $t9, GOT_vec3fRotate($gp)
/* 1350 */ sh     $zero, 0x60($sp)
/* 1354 */ sh     $zero, 0x5E($sp)
/* 1358 */ swc1   $f0, 0x50($sp)
/* 135C */ swc1   $f0, 0x70($sp)
/* 1360 */ swc1   $f0, 0x6C($sp)
/* 1364 */ swc1   $f0, 0x68($sp)
/* 1368 */ swc1   $f10, 0x54($sp)
/* 136C */ swc1   $f16, 0x58($sp)
/* 1370 */ lhu    $t1, 0xE($s1)
/* 1374 */ swc1   $f0, 0x64($sp)
/* 1378 */ jalr   $t9
/* 137C */ sh     $t1, 0x5C($sp)
/* 1380 */ lwc1   $f18, 0x50($sp)
/* 1384 */ lwc1   $f4, 0x14($s1)
/* 1388 */ lwc1   $f8, 0x54($sp)
/* 138C */ lw     $gp, 0x20($sp)
/* 1390 */ add.s  $f6, $f18, $f4
/* 1394 */ lwc1   $f18, 0x58($sp)
/* 1398 */ addiu  $t2, $zero, 0x2
/* 139C */ swc1   $f6, 0x68($sp)
/* 13A0 */ lwc1   $f10, 0x10($s0)
/* 13A4 */ add.s  $f16, $f8, $f10
/* 13A8 */ swc1   $f16, 0x6C($sp)
/* 13AC */ lwc1   $f4, 0x1C($s1)
/* 13B0 */ sh     $zero, 0x5C($sp)
/* 13B4 */ add.s  $f6, $f18, $f4
/* 13B8 */ swc1   $f6, 0x70($sp)
/* 13BC */ b      .L1738
/* 13C0 */ sh     $t2, 0xC($s1)
.L13C4:
/* 13C4 */ lw     $at, GOT_ro($gp)
/* 13C8 */ lwc1   $f10, 0x98($s0)
/* 13CC */ addiu  $a0, $sp, 0x5C
/* 13D0 */ lwc1   $f8, %lo(ro_90)($at)
/* 13D4 */ lui    $at, 0xC220
/* 13D8 */ addiu  $a1, $sp, 0x50
/* 13DC */ c.lt.s $f8, $f10
/* 13E0 */ nop
/* 13E4 */ bc1fl  .L173C
/* 13E8 */ lw     $ra, 0x24($sp)
/* 13EC */ mtc1   $zero, $f0
/* 13F0 */ mtc1   $at, $f16
/* 13F4 */ lw     $t9, GOT_vec3fRotate($gp)
/* 13F8 */ sh     $zero, 0x60($sp)
/* 13FC */ sh     $zero, 0x5E($sp)
/* 1400 */ swc1   $f0, 0x50($sp)
/* 1404 */ swc1   $f0, 0x54($sp)
/* 1408 */ swc1   $f0, 0x70($sp)
/* 140C */ swc1   $f0, 0x6C($sp)
/* 1410 */ swc1   $f0, 0x68($sp)
/* 1414 */ swc1   $f16, 0x58($sp)
/* 1418 */ lhu    $t3, 0xE($s1)
/* 141C */ swc1   $f0, 0x64($sp)
/* 1420 */ jalr   $t9
/* 1424 */ sh     $t3, 0x5C($sp)
/* 1428 */ lui    $at, 0x4220
/* 142C */ mtc1   $at, $f6
/* 1430 */ lwc1   $f4, 0x10($s0)
/* 1434 */ lwc1   $f18, 0x14($s1)
/* 1438 */ lw     $gp, 0x20($sp)
/* 143C */ add.s  $f8, $f4, $f6
/* 1440 */ lwc1   $f2, 0x18($s0)
/* 1444 */ lwc1   $f12, 0x1C($s0)
/* 1448 */ lwc1   $f14, 0x20($s0)
/* 144C */ swc1   $f8, 0x1C($s0)
/* 1450 */ swc1   $f18, 0x18($s0)
/* 1454 */ sh     $zero, 0x5C($sp)
/* 1458 */ addiu  $t4, $zero, 0x3
/* 145C */ swc1   $f2, 0x18($s0)
/* 1460 */ swc1   $f12, 0x1C($s0)
/* 1464 */ swc1   $f14, 0x20($s0)
/* 1468 */ b      .L1738
/* 146C */ sh     $t4, 0xC($s1)
.L1470:
/* 1470 */ mtc1   $zero, $f0
/* 1474 */ lui    $at, 0xC270
/* 1478 */ mtc1   $at, $f10
/* 147C */ lw     $t9, GOT_vec3fRotate($gp)
/* 1480 */ sh     $zero, 0x60($sp)
/* 1484 */ sh     $zero, 0x5E($sp)
/* 1488 */ swc1   $f0, 0x50($sp)
/* 148C */ swc1   $f0, 0x54($sp)
/* 1490 */ swc1   $f0, 0x70($sp)
/* 1494 */ swc1   $f0, 0x6C($sp)
/* 1498 */ swc1   $f0, 0x68($sp)
/* 149C */ swc1   $f10, 0x58($sp)
/* 14A0 */ lhu    $t5, 0xE($s1)
/* 14A4 */ addiu  $a0, $sp, 0x5C
/* 14A8 */ addiu  $a1, $sp, 0x50
/* 14AC */ swc1   $f0, 0x64($sp)
/* 14B0 */ jalr   $t9
/* 14B4 */ sh     $t5, 0x5C($sp)
/* 14B8 */ lwc1   $f16, 0x50($sp)
/* 14BC */ lwc1   $f18, 0x14($s1)
/* 14C0 */ lwc1   $f2, 0x18($s0)
/* 14C4 */ lw     $gp, 0x20($sp)
/* 14C8 */ add.s  $f4, $f16, $f18
/* 14CC */ lwc1   $f12, 0x1C($s0)
/* 14D0 */ lwc1   $f14, 0x20($s0)
/* 14D4 */ addiu  $t6, $zero, 0x4
/* 14D8 */ swc1   $f4, 0x18($s0)
/* 14DC */ lwc1   $f6, 0x54($sp)
/* 14E0 */ add.s  $f8, $f6, $f12
/* 14E4 */ swc1   $f8, 0x1C($s0)
/* 14E8 */ sh     $zero, 0x5C($sp)
/* 14EC */ swc1   $f2, 0x18($s0)
/* 14F0 */ swc1   $f12, 0x1C($s0)
/* 14F4 */ swc1   $f14, 0x20($s0)
/* 14F8 */ b      .L1738
/* 14FC */ sh     $t6, 0xC($s1)
.L1500:
/* 1500 */ beqz   $v0, .L1738
/* 1504 */ or     $a0, $s0, $zero
/* 1508 */ mtc1   $zero, $f0
/* 150C */ lw     $t9, GOT_objSetAnim($gp)
/* 1510 */ or     $a1, $zero, $zero
/* 1514 */ mfc1   $a2, $f0
/* 1518 */ jalr   $t9
/* 151C */ or     $a3, $zero, $zero
/* 1520 */ lw     $gp, 0x20($sp)
/* 1524 */ addiu  $t7, $zero, 0x5
/* 1528 */ b      .L1738
/* 152C */ sh     $t7, 0xC($s1)
.L1530:
/* 1530 */ lw     $t8, GOT_data($gp)
/* 1534 */ ori    $t9, $v1, 0x8000
/* 1538 */ lbu    $t8, %lo(data_270)($t8)
/* 153C */ beqz   $t8, .L1560
/* 1540 */ nop
/* 1544 */ sh     $t9, 0xC($s1)
/* 1548 */ lbu    $t1, 0xAF($s0)
/* 154C */ ori    $t3, $t1, 0x8
/* 1550 */ sb     $t3, 0xAF($s0)
/* 1554 */ andi   $t4, $t3, 0xFFFE
/* 1558 */ b      .L1738
/* 155C */ sb     $t4, 0xAF($s0)
.L1560:
/* 1560 */ lw     $t6, GOT_D_8008C950($gp)
/* 1564 */ lh     $t5, 0x8($s1)
/* 1568 */ lh     $t8, 0x6($s1)
/* 156C */ lbu    $t6, 0x0($t6)
/* 1570 */ addu   $t7, $t5, $t6
/* 1574 */ sh     $t7, 0x8($s1)
/* 1578 */ lh     $t9, 0x8($s1)
/* 157C */ slt    $at, $t8, $t9
/* 1580 */ beql   $at, $zero, .L173C
/* 1584 */ lw     $ra, 0x24($sp)
/* 1588 */ sh     $zero, 0x8($s1)
/* 158C */ lw     $t9, GOT_objFindJoint($gp)
/* 1590 */ or     $a0, $s0, $zero
/* 1594 */ or     $a1, $zero, $zero
/* 1598 */ jalr   $t9
/* 159C */ nop
/* 15A0 */ sw     $v0, 0x78($sp)
/* 15A4 */ lh     $t1, 0x2($v0)
/* 15A8 */ lw     $gp, 0x20($sp)
/* 15AC */ ori    $t2, $zero, 0x8000
/* 15B0 */ subu   $t3, $t2, $t1
/* 15B4 */ sh     $t3, 0xE($s1)
/* 15B8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 15BC */ jalr   $t9
/* 15C0 */ nop
/* 15C4 */ lui    $at, 0x4270
/* 15C8 */ mtc1   $at, $f0
/* 15CC */ lwc1   $f16, 0x24($v0)
/* 15D0 */ lwc1   $f10, 0x18($v0)
/* 15D4 */ lw     $gp, 0x20($sp)
/* 15D8 */ mul.s  $f18, $f16, $f0
/* 15DC */ lwc1   $f16, 0x2C($v0)
/* 15E0 */ lwc1   $f6, 0x18($s0)
/* 15E4 */ lwc1   $f8, 0x20($v0)
/* 15E8 */ lw     $t9, GOT_arctan2f($gp)
/* 15EC */ add.s  $f4, $f10, $f18
/* 15F0 */ mul.s  $f10, $f16, $f0
/* 15F4 */ sub.s  $f12, $f4, $f6
/* 15F8 */ lwc1   $f4, 0x20($s0)
/* 15FC */ sw     $v0, 0x74($sp)
/* 1600 */ add.s  $f18, $f8, $f10
/* 1604 */ jalr   $t9
/* 1608 */ sub.s  $f14, $f18, $f4
/* 160C */ lh     $t4, 0x0($s0)
/* 1610 */ ori    $at, $zero, 0x8000
/* 1614 */ lw     $gp, 0x20($sp)
/* 1618 */ andi   $t5, $t4, 0xFFFF
/* 161C */ subu   $v1, $v0, $t5
/* 1620 */ addu   $v1, $v1, $at
/* 1624 */ ori    $at, $zero, 0x8001
/* 1628 */ slt    $at, $v1, $at
/* 162C */ bnez   $at, .L1640
/* 1630 */ lw     $t0, 0x74($sp)
/* 1634 */ lui    $at, 0xFFFF
/* 1638 */ ori    $at, $at, 0x1
/* 163C */ addu   $v1, $v1, $at
.L1640:
/* 1640 */ slti   $at, $v1, -0x8000
/* 1644 */ beqz   $at, .L1654
/* 1648 */ or     $a0, $s0, $zero
/* 164C */ ori    $at, $zero, 0xFFFF
/* 1650 */ addu   $v1, $v1, $at
.L1654:
/* 1654 */ mtc1   $zero, $f0
/* 1658 */ lw     $t9, GOT_objSetAnim($gp)
/* 165C */ addiu  $a1, $zero, 0x1
/* 1660 */ mfc1   $a2, $f0
/* 1664 */ or     $a3, $zero, $zero
/* 1668 */ sw     $v1, 0x3C($sp)
/* 166C */ jalr   $t9
/* 1670 */ sw     $t0, 0x74($sp)
/* 1674 */ lw     $v1, 0x3C($sp)
/* 1678 */ lw     $gp, 0x20($sp)
/* 167C */ lw     $t0, 0x74($sp)
/* 1680 */ slti   $at, $v1, -0xBB7
/* 1684 */ bnez   $at, .L16BC
/* 1688 */ lw     $t8, 0x78($sp)
/* 168C */ slti   $at, $v1, 0xBB8
/* 1690 */ beql   $at, $zero, .L16C0
/* 1694 */ lh     $t7, 0x0($s0)
/* 1698 */ lwc1   $f6, 0xC($t0)
/* 169C */ lhu    $t6, 0xE($s1)
/* 16A0 */ swc1   $f6, 0x38($s1)
/* 16A4 */ lwc1   $f16, 0x10($t0)
/* 16A8 */ swc1   $f16, 0x3C($s1)
/* 16AC */ lwc1   $f8, 0x14($t0)
/* 16B0 */ sh     $t6, 0x2C($s1)
/* 16B4 */ b      .L1734
/* 16B8 */ swc1   $f8, 0x40($s1)
.L16BC:
/* 16BC */ lh     $t7, 0x0($s0)
.L16C0:
/* 16C0 */ lh     $t9, 0x2($t8)
/* 16C4 */ addu   $v0, $t7, $t9
/* 16C8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 16CC */ sll    $a0, $v0, 16
/* 16D0 */ sra    $t2, $a0, 16
/* 16D4 */ or     $a0, $t2, $zero
/* 16D8 */ jalr   $t9
/* 16DC */ sw     $t2, 0x2C($sp)
/* 16E0 */ lui    $at, 0x437A
/* 16E4 */ mtc1   $at, $f18
/* 16E8 */ lwc1   $f10, 0xC($s0)
/* 16EC */ lw     $gp, 0x20($sp)
/* 16F0 */ mul.s  $f4, $f0, $f18
/* 16F4 */ lw     $a0, 0x2C($sp)
/* 16F8 */ sub.s  $f6, $f10, $f4
/* 16FC */ swc1   $f6, 0x38($s1)
/* 1700 */ lwc1   $f16, 0x10($s0)
/* 1704 */ swc1   $f16, 0x3C($s1)
/* 1708 */ lw     $t9, GOT_sinCosF_B($gp)
/* 170C */ jalr   $t9
/* 1710 */ nop
/* 1714 */ lui    $at, 0x437A
/* 1718 */ mtc1   $at, $f18
/* 171C */ lwc1   $f8, 0x14($s0)
/* 1720 */ lw     $gp, 0x20($sp)
/* 1724 */ mul.s  $f10, $f0, $f18
/* 1728 */ sh     $zero, 0x2C($s1)
/* 172C */ sub.s  $f4, $f8, $f10
/* 1730 */ swc1   $f4, 0x40($s1)
.L1734:
/* 1734 */ sh     $zero, 0xC($s1)
.L1738:
/* 1738 */ lw     $ra, 0x24($sp)
.L173C:
/* 173C */ lw     $s0, 0x18($sp)
/* 1740 */ lw     $s1, 0x1C($sp)
/* 1744 */ jr     $ra
/* 1748 */ addiu  $sp, $sp, 0x80

# Kinds 1 and 3: finds the path; sequence list by bits 0x22B, 0x123, 0x9E.
glabel NWmammothhelp_setupWalker
/* 174C */ lui    $gp, 0x0
/* 1750 */ ori    $gp, $gp, 0x0
/* 1754 */ nop
/* 1758 */ addiu  $sp, $sp, -0x30
/* 175C */ sw     $s0, 0x1C($sp)
/* 1760 */ or     $s0, $a1, $zero
/* 1764 */ or     $a1, $a0, $zero
/* 1768 */ sw     $ra, 0x24($sp)
/* 176C */ sw     $gp, 0x20($sp)
/* 1770 */ sw     $a0, 0x30($sp)
/* 1774 */ sw     $a2, 0x38($sp)
/* 1778 */ addiu  $t6, $zero, 0x19
/* 177C */ sw     $t6, 0x2C($sp)
/* 1780 */ lbu    $t7, 0x424($s0)
/* 1784 */ lw     $t9, GOT_data($gp)
/* 1788 */ lw     $t0, GOT_data($gp)
/* 178C */ lw     $t2, GOT_gDLL_curves($gp)
/* 1790 */ ori    $t8, $t7, 0x45
/* 1794 */ addiu  $t9, $t9, %lo(data_27C)
/* 1798 */ addiu  $t0, $t0, %lo(data_280)
/* 179C */ sb     $t8, 0x424($s0)
/* 17A0 */ sw     $t9, 0x44($s0)
/* 17A4 */ sw     $t0, 0x48($s0)
/* 17A8 */ lw     $t2, 0x0($t2)
/* 17AC */ addiu  $t1, $zero, -0x1
/* 17B0 */ sw     $t1, 0x10($sp)
/* 17B4 */ sw     $a1, 0x30($sp)
/* 17B8 */ lw     $t3, 0x0($t2)
/* 17BC */ addiu  $a0, $s0, 0x60
/* 17C0 */ lui    $a2, 0x447A
/* 17C4 */ lw     $t9, 0x8C($t3)  # gDLL_curves[34]
/* 17C8 */ addiu  $a3, $sp, 0x2C
/* 17CC */ jalr   $t9
/* 17D0 */ nop
/* 17D4 */ lw     $gp, 0x20($sp)
/* 17D8 */ bnez   $v0, .L1808
/* 17DC */ lw     $a1, 0x30($sp)
/* 17E0 */ lwc1   $f4, 0xC8($s0)
/* 17E4 */ lui    $at, 0x3F00
/* 17E8 */ mtc1   $at, $f8
/* 17EC */ swc1   $f4, 0xC($a1)
/* 17F0 */ lwc1   $f6, 0xD0($s0)
/* 17F4 */ addiu  $t4, $zero, 0x1
/* 17F8 */ swc1   $f6, 0x14($a1)
/* 17FC */ sh     $t4, 0xC($s0)
/* 1800 */ b      .L180C
/* 1804 */ swc1   $f8, 0x58($s0)
.L1808:
/* 1808 */ sh     $zero, 0xC($s0)
.L180C:
/* 180C */ lw     $t5, 0x38($sp)
/* 1810 */ addiu  $v0, $zero, 0x1
/* 1814 */ lb     $t6, 0x1D($t5)
/* 1818 */ bne    $v0, $t6, .L18C8
/* 181C */ nop
/* 1820 */ lw     $t9, GOT_bitTableGet($gp)
/* 1824 */ addiu  $a0, $zero, 0x22B
/* 1828 */ jalr   $t9
/* 182C */ nop
/* 1830 */ beqz   $v0, .L1850
/* 1834 */ lw     $gp, 0x20($sp)
/* 1838 */ lw     $t7, GOT_data($gp)
/* 183C */ addiu  $t8, $zero, 0x2
/* 1840 */ sb     $t8, 0x426($s0)
/* 1844 */ addiu  $t7, $t7, %lo(data_2E8)
/* 1848 */ b      .L196C
/* 184C */ sw     $t7, 0x4C($s0)
.L1850:
/* 1850 */ lw     $t9, GOT_bitTableGet($gp)
/* 1854 */ addiu  $a0, $zero, 0x123
/* 1858 */ jalr   $t9
/* 185C */ nop
/* 1860 */ beqz   $v0, .L1880
/* 1864 */ lw     $gp, 0x20($sp)
/* 1868 */ lw     $t0, GOT_data($gp)
/* 186C */ addiu  $t1, $zero, 0x1
/* 1870 */ sb     $t1, 0x426($s0)
/* 1874 */ addiu  $t0, $t0, %lo(data_2DC)
/* 1878 */ b      .L196C
/* 187C */ sw     $t0, 0x4C($s0)
.L1880:
/* 1880 */ lw     $t9, GOT_bitTableGet($gp)
/* 1884 */ addiu  $a0, $zero, 0x9E
/* 1888 */ jalr   $t9
/* 188C */ nop
/* 1890 */ beqz   $v0, .L18B0
/* 1894 */ lw     $gp, 0x20($sp)
/* 1898 */ lw     $t2, GOT_data($gp)
/* 189C */ addiu  $t3, $zero, 0x1
/* 18A0 */ sb     $t3, 0x426($s0)
/* 18A4 */ addiu  $t2, $t2, %lo(data_2D4)
/* 18A8 */ b      .L196C
/* 18AC */ sw     $t2, 0x4C($s0)
.L18B0:
/* 18B0 */ lw     $t9, GOT_data($gp)
/* 18B4 */ addiu  $t4, $zero, 0x2
/* 18B8 */ sb     $t4, 0x426($s0)
/* 18BC */ addiu  $t9, $t9, %lo(data_2C8)
/* 18C0 */ b      .L196C
/* 18C4 */ sw     $t9, 0x4C($s0)
.L18C8:
/* 18C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 18CC */ addiu  $a0, $zero, 0x22B
/* 18D0 */ jalr   $t9
/* 18D4 */ nop
/* 18D8 */ beqz   $v0, .L18F8
/* 18DC */ lw     $gp, 0x20($sp)
/* 18E0 */ lw     $t5, GOT_data($gp)
/* 18E4 */ addiu  $t6, $zero, 0x2
/* 18E8 */ sb     $t6, 0x426($s0)
/* 18EC */ addiu  $t5, $t5, %lo(data_2E0)
/* 18F0 */ b      .L196C
/* 18F4 */ sw     $t5, 0x4C($s0)
.L18F8:
/* 18F8 */ lw     $t9, GOT_bitTableGet($gp)
/* 18FC */ addiu  $a0, $zero, 0x123
/* 1900 */ jalr   $t9
/* 1904 */ nop
/* 1908 */ beqz   $v0, .L1928
/* 190C */ lw     $gp, 0x20($sp)
/* 1910 */ lw     $t7, GOT_data($gp)
/* 1914 */ addiu  $t8, $zero, 0x1
/* 1918 */ sb     $t8, 0x426($s0)
/* 191C */ addiu  $t7, $t7, %lo(data_2D8)
/* 1920 */ b      .L196C
/* 1924 */ sw     $t7, 0x4C($s0)
.L1928:
/* 1928 */ lw     $t9, GOT_bitTableGet($gp)
/* 192C */ addiu  $a0, $zero, 0x9E
/* 1930 */ jalr   $t9
/* 1934 */ nop
/* 1938 */ beqz   $v0, .L1958
/* 193C */ lw     $gp, 0x20($sp)
/* 1940 */ lw     $t0, GOT_data($gp)
/* 1944 */ addiu  $t1, $zero, 0x1
/* 1948 */ sb     $t1, 0x426($s0)
/* 194C */ addiu  $t0, $t0, %lo(data_2D0)
/* 1950 */ b      .L196C
/* 1954 */ sw     $t0, 0x4C($s0)
.L1958:
/* 1958 */ lw     $t2, GOT_data($gp)
/* 195C */ addiu  $t3, $zero, 0x2
/* 1960 */ sb     $t3, 0x426($s0)
/* 1964 */ addiu  $t2, $t2, %lo(data_2C0)
/* 1968 */ sw     $t2, 0x4C($s0)
.L196C:
/* 196C */ lw     $ra, 0x24($sp)
/* 1970 */ lw     $s0, 0x1C($sp)
/* 1974 */ addiu  $sp, $sp, 0x30
/* 1978 */ jr     $ra
/* 197C */ nop

# Kinds 1 and 3: walks along the path, stops when the player is near, sleeps at night.
glabel NWmammothhelp_updateWalker
/* 1980 */ lui    $gp, 0x0
/* 1984 */ ori    $gp, $gp, 0x0
/* 1988 */ nop
/* 198C */ addiu  $sp, $sp, -0x40
/* 1990 */ sw     $s1, 0x1C($sp)
/* 1994 */ sw     $s0, 0x18($sp)
/* 1998 */ or     $s0, $a1, $zero
/* 199C */ or     $s1, $a0, $zero
/* 19A0 */ sw     $ra, 0x24($sp)
/* 19A4 */ sw     $gp, 0x20($sp)
/* 19A8 */ sw     $a2, 0x48($sp)
/* 19AC */ lw     $t6, GOT_data($gp)
/* 19B0 */ lbu    $t6, %lo(data_270)($t6)
/* 19B4 */ beql   $t6, $zero, .L1A24
/* 19B8 */ lbu    $t9, 0xAF($s1)
/* 19BC */ lwc1   $f0, 0x58($s0)
/* 19C0 */ mtc1   $zero, $f4
/* 19C4 */ nop
/* 19C8 */ c.lt.s $f4, $f0
/* 19CC */ nop
/* 19D0 */ bc1fl  .L19F0
/* 19D4 */ lhu    $t7, 0xC($s0)
/* 19D8 */ lw     $at, GOT_ro($gp)
/* 19DC */ lwc1   $f6, %lo(ro_94)($at)
/* 19E0 */ sub.s  $f8, $f0, $f6
/* 19E4 */ b      .L1ABC
/* 19E8 */ swc1   $f8, 0x58($s0)
/* 19EC */ lhu    $t7, 0xC($s0)
.L19F0:
/* 19F0 */ mtc1   $zero, $f10
/* 19F4 */ or     $a0, $zero, $zero
/* 19F8 */ ori    $t8, $t7, 0x8000
/* 19FC */ sh     $t8, 0xC($s0)
/* 1A00 */ swc1   $f10, 0x58($s0)
/* 1A04 */ lw     $t9, GOT_mathRnd($gp)
/* 1A08 */ addiu  $a1, $zero, 0x12C
/* 1A0C */ jalr   $t9
/* 1A10 */ nop
/* 1A14 */ lw     $gp, 0x20($sp)
/* 1A18 */ b      .L1C8C
/* 1A1C */ sh     $v0, 0xA($s0)
/* 1A20 */ lbu    $t9, 0xAF($s1)
.L1A24:
/* 1A24 */ lui    $at, 0x42A0
/* 1A28 */ andi   $t0, $t9, 0x4
/* 1A2C */ bnez   $t0, .L1A50
/* 1A30 */ nop
/* 1A34 */ lwc1   $f16, 0x20($s0)
/* 1A38 */ mtc1   $at, $f18
/* 1A3C */ lui    $at, 0x3F00
/* 1A40 */ c.lt.s $f16, $f18
/* 1A44 */ nop
/* 1A48 */ bc1fl  .L1A90
/* 1A4C */ mtc1   $at, $f0
.L1A50:
/* 1A50 */ lw     $at, GOT_ro($gp)
/* 1A54 */ lwc1   $f4, 0x58($s0)
/* 1A58 */ lwc1   $f6, %lo(ro_98)($at)
/* 1A5C */ lw     $at, GOT_ro($gp)
/* 1A60 */ sub.s  $f8, $f4, $f6
/* 1A64 */ swc1   $f8, 0x58($s0)
/* 1A68 */ lwc1   $f10, 0x58($s0)
/* 1A6C */ lwc1   $f16, %lo(ro_9C)($at)
/* 1A70 */ c.lt.s $f10, $f16
/* 1A74 */ nop
/* 1A78 */ bc1f   .L1ABC
/* 1A7C */ nop
/* 1A80 */ mtc1   $zero, $f18
/* 1A84 */ b      .L1ABC
/* 1A88 */ swc1   $f18, 0x58($s0)
/* 1A8C */ mtc1   $at, $f0
.L1A90:
/* 1A90 */ lw     $at, GOT_ro($gp)
/* 1A94 */ lwc1   $f4, 0x58($s0)
/* 1A98 */ lwc1   $f6, %lo(ro_A0)($at)
/* 1A9C */ add.s  $f8, $f4, $f6
/* 1AA0 */ swc1   $f8, 0x58($s0)
/* 1AA4 */ lwc1   $f10, 0x58($s0)
/* 1AA8 */ c.lt.s $f0, $f10
/* 1AAC */ nop
/* 1AB0 */ bc1f   .L1ABC
/* 1AB4 */ nop
/* 1AB8 */ swc1   $f0, 0x58($s0)
.L1ABC:
/* 1ABC */ lw     $t1, GOT_data($gp)
/* 1AC0 */ lbu    $t1, %lo(data_274)($t1)
/* 1AC4 */ beql   $t1, $zero, .L1B1C
/* 1AC8 */ lbu    $t4, 0xAF($s1)
/* 1ACC */ lw     $t9, GOT_hitsFindZone($gp)
/* 1AD0 */ lwc1   $f12, 0x18($s1)
/* 1AD4 */ lwc1   $f14, 0x1C($s1)
/* 1AD8 */ jalr   $t9
/* 1ADC */ lw     $a2, 0x20($s1)
/* 1AE0 */ addiu  $at, $zero, 0xA
/* 1AE4 */ bne    $v0, $at, .L1B18
/* 1AE8 */ lw     $gp, 0x20($sp)
/* 1AEC */ lw     $t2, GOT_gDLL_animseq($gp)
/* 1AF0 */ addiu  $a0, $zero, 0x10
/* 1AF4 */ or     $a1, $s1, $zero
/* 1AF8 */ lw     $t2, 0x0($t2)
/* 1AFC */ addiu  $a2, $zero, -0x1
/* 1B00 */ lw     $t3, 0x0($t2)
/* 1B04 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 1B08 */ jalr   $t9
/* 1B0C */ nop
/* 1B10 */ b      .L1C8C
/* 1B14 */ lw     $gp, 0x20($sp)
.L1B18:
/* 1B18 */ lbu    $t4, 0xAF($s1)
.L1B1C:
/* 1B1C */ addiu  $at, $zero, 0x1
/* 1B20 */ andi   $t5, $t4, 0xFFF7
/* 1B24 */ sb     $t5, 0xAF($s1)
/* 1B28 */ lhu    $v0, 0xC($s0)
/* 1B2C */ beql   $v0, $zero, .L1C60
/* 1B30 */ lbu    $t3, 0x424($s0)
/* 1B34 */ beq    $v0, $at, .L1B44
/* 1B38 */ addiu  $a3, $s0, 0x60
/* 1B3C */ b      .L1C8C
/* 1B40 */ sh     $zero, 0xC($s0)
.L1B44:
/* 1B44 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 1B48 */ lw     $a1, 0x58($s0)
/* 1B4C */ sw     $a3, 0x28($sp)
/* 1B50 */ jalr   $t9
/* 1B54 */ or     $a0, $a3, $zero
/* 1B58 */ lw     $gp, 0x20($sp)
/* 1B5C */ bnez   $v0, .L1B70
/* 1B60 */ lw     $a3, 0x28($sp)
/* 1B64 */ lw     $t6, 0x10($a3)
/* 1B68 */ beql   $t6, $zero, .L1B9C
/* 1B6C */ lwc1   $f16, 0x68($a3)
.L1B70:
/* 1B70 */ lw     $t7, GOT_gDLL_curves($gp)
/* 1B74 */ sw     $a3, 0x28($sp)
/* 1B78 */ or     $a0, $a3, $zero
/* 1B7C */ lw     $t7, 0x0($t7)
/* 1B80 */ lw     $t8, 0x0($t7)
/* 1B84 */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 1B88 */ jalr   $t9
/* 1B8C */ nop
/* 1B90 */ lw     $gp, 0x20($sp)
/* 1B94 */ lw     $a3, 0x28($sp)
/* 1B98 */ lwc1   $f16, 0x68($a3)
.L1B9C:
/* 1B9C */ lwc1   $f18, 0xC($s1)
/* 1BA0 */ lwc1   $f4, 0x70($a3)
/* 1BA4 */ lwc1   $f6, 0x14($s1)
/* 1BA8 */ sub.s  $f0, $f16, $f18
/* 1BAC */ lw     $t9, GOT_sqrtf($gp)
/* 1BB0 */ sw     $a3, 0x28($sp)
/* 1BB4 */ sub.s  $f2, $f4, $f6
/* 1BB8 */ mul.s  $f8, $f0, $f0
/* 1BBC */ nop
/* 1BC0 */ mul.s  $f10, $f2, $f2
/* 1BC4 */ jalr   $t9
/* 1BC8 */ add.s  $f12, $f8, $f10
/* 1BCC */ lw     $gp, 0x20($sp)
/* 1BD0 */ or     $a0, $s1, $zero
/* 1BD4 */ addiu  $a2, $s0, 0x50
/* 1BD8 */ lw     $at, GOT_D_8008C960($gp)
/* 1BDC */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 1BE0 */ lwc1   $f16, 0x0($at)
/* 1BE4 */ mul.s  $f2, $f0, $f16
/* 1BE8 */ mfc1   $a1, $f2
/* 1BEC */ jalr   $t9
/* 1BF0 */ nop
/* 1BF4 */ lw     $gp, 0x20($sp)
/* 1BF8 */ lw     $a3, 0x28($sp)
/* 1BFC */ lw     $t9, GOT_arctan2f($gp)
/* 1C00 */ lwc1   $f12, 0x74($a3)
/* 1C04 */ lwc1   $f14, 0x7C($a3)
/* 1C08 */ jalr   $t9
/* 1C0C */ nop
/* 1C10 */ lw     $a3, 0x28($sp)
/* 1C14 */ ori    $at, $zero, 0x8000
/* 1C18 */ addu   $t0, $v0, $at
/* 1C1C */ lw     $gp, 0x20($sp)
/* 1C20 */ sh     $t0, 0x0($s1)
/* 1C24 */ lwc1   $f18, 0x68($a3)
/* 1C28 */ mtc1   $zero, $f6
/* 1C2C */ swc1   $f18, 0xC($s1)
/* 1C30 */ lwc1   $f4, 0x70($a3)
/* 1C34 */ swc1   $f4, 0x14($s1)
/* 1C38 */ lwc1   $f8, 0x58($s0)
/* 1C3C */ lbu    $t1, 0x424($s0)
/* 1C40 */ c.le.s $f8, $f6
/* 1C44 */ andi   $t2, $t1, 0xFFFB
/* 1C48 */ sb     $t2, 0x424($s0)
/* 1C4C */ bc1fl  .L1C90
/* 1C50 */ lw     $ra, 0x24($sp)
/* 1C54 */ b      .L1C8C
/* 1C58 */ sh     $zero, 0xC($s0)
/* 1C5C */ lbu    $t3, 0x424($s0)
.L1C60:
/* 1C60 */ lw     $at, GOT_ro($gp)
/* 1C64 */ lwc1   $f16, 0x58($s0)
/* 1C68 */ ori    $t4, $t3, 0x4
/* 1C6C */ sb     $t4, 0x424($s0)
/* 1C70 */ lwc1   $f10, %lo(ro_A4)($at)
/* 1C74 */ addiu  $t5, $zero, 0x1
/* 1C78 */ c.lt.s $f10, $f16
/* 1C7C */ nop
/* 1C80 */ bc1fl  .L1C90
/* 1C84 */ lw     $ra, 0x24($sp)
/* 1C88 */ sh     $t5, 0xC($s0)
.L1C8C:
/* 1C8C */ lw     $ra, 0x24($sp)
.L1C90:
/* 1C90 */ lw     $s0, 0x18($sp)
/* 1C94 */ lw     $s1, 0x1C($sp)
/* 1C98 */ jr     $ra
/* 1C9C */ addiu  $sp, $sp, 0x40

# Kind 4: stage from bit 0x115, count of weeds from 0x48B.
glabel NWmammothhelp_setupWeedEater
/* 1CA0 */ lui    $gp, 0x0
/* 1CA4 */ ori    $gp, $gp, 0x0
/* 1CA8 */ nop
/* 1CAC */ addiu  $sp, $sp, -0x20
/* 1CB0 */ sw     $s0, 0x14($sp)
/* 1CB4 */ or     $s0, $a1, $zero
/* 1CB8 */ sw     $ra, 0x1C($sp)
/* 1CBC */ sw     $gp, 0x18($sp)
/* 1CC0 */ sw     $a0, 0x20($sp)
/* 1CC4 */ sw     $a2, 0x28($sp)
/* 1CC8 */ lw     $t9, GOT_bitTableGet($gp)
/* 1CCC */ addiu  $a0, $zero, 0x115
/* 1CD0 */ jalr   $t9
/* 1CD4 */ nop
/* 1CD8 */ andi   $t6, $v0, 0xFFFF
/* 1CDC */ lw     $gp, 0x18($sp)
/* 1CE0 */ slti   $at, $t6, 0x6
/* 1CE4 */ beqz   $at, .L1D24
/* 1CE8 */ sh     $v0, 0xC($s0)
/* 1CEC */ lw     $t9, GOT_bitTableGet($gp)
/* 1CF0 */ addiu  $a0, $zero, 0x123
/* 1CF4 */ jalr   $t9
/* 1CF8 */ nop
/* 1CFC */ beqz   $v0, .L1D24
/* 1D00 */ lw     $gp, 0x18($sp)
/* 1D04 */ addiu  $t7, $zero, 0x6
/* 1D08 */ sh     $t7, 0xC($s0)
/* 1D0C */ lw     $t9, GOT_bitTableSet($gp)
/* 1D10 */ andi   $a1, $t7, 0xFFFF
/* 1D14 */ addiu  $a0, $zero, 0x115
/* 1D18 */ jalr   $t9
/* 1D1C */ nop
/* 1D20 */ lw     $gp, 0x18($sp)
.L1D24:
/* 1D24 */ lw     $t8, GOT_data($gp)
/* 1D28 */ lw     $t9, GOT_data($gp)
/* 1D2C */ addiu  $a0, $zero, 0x48B
/* 1D30 */ addiu  $t8, $t8, %lo(data_288)
/* 1D34 */ addiu  $t9, $t9, %lo(data_298)
/* 1D38 */ sw     $t8, 0x44($s0)
/* 1D3C */ sw     $t9, 0x48($s0)
/* 1D40 */ lw     $t9, GOT_bitTableGet($gp)
/* 1D44 */ jalr   $t9
/* 1D48 */ nop
/* 1D4C */ lw     $gp, 0x18($sp)
/* 1D50 */ sb     $v0, 0x428($s0)
/* 1D54 */ lw     $ra, 0x1C($sp)
/* 1D58 */ lw     $s0, 0x14($sp)
/* 1D5C */ addiu  $sp, $sp, 0x20
/* 1D60 */ jr     $ra
/* 1D64 */ nop

# Kind 4: collects 12 tumbleweeds (prints "noweeds=%d"), then sets bit 0x102.
glabel NWmammothhelp_updateWeedEater
/* 1D68 */ lui    $gp, 0x0
/* 1D6C */ ori    $gp, $gp, 0x0
/* 1D70 */ nop
/* 1D74 */ addiu  $sp, $sp, -0x38
/* 1D78 */ sw     $s0, 0x24($sp)
/* 1D7C */ or     $s0, $a1, $zero
/* 1D80 */ sw     $ra, 0x2C($sp)
/* 1D84 */ sw     $gp, 0x28($sp)
/* 1D88 */ sw     $a2, 0x40($sp)
/* 1D8C */ lbu    $t6, 0xAF($a0)
/* 1D90 */ andi   $t7, $t6, 0xFFF7
/* 1D94 */ sb     $t7, 0xAF($a0)
/* 1D98 */ lhu    $v0, 0xC($s0)
/* 1D9C */ sltiu  $at, $v0, 0x8
/* 1DA0 */ beql   $at, $zero, .L22A8
/* 1DA4 */ slti   $at, $v0, 0x2
/* 1DA8 */ lw     $at, GOT_ro($gp)
/* 1DAC */ sll    $t8, $v0, 2
/* 1DB0 */ addu   $at, $at, $t8
/* 1DB4 */ lw     $t8, %lo(jtbl_A8)($at)
/* 1DB8 */ addu   $t8, $t8, $gp
/* 1DBC */ jr     $t8
/* 1DC0 */ nop
.L1DC4:
/* 1DC4 */ lw     $t0, GOT_D_8008C950($gp)
/* 1DC8 */ lh     $t9, 0x8($s0)
/* 1DCC */ lbu    $t0, 0x0($t0)
/* 1DD0 */ addu   $t1, $t9, $t0
/* 1DD4 */ sh     $t1, 0x8($s0)
/* 1DD8 */ lh     $t2, 0x8($s0)
/* 1DDC */ slti   $at, $t2, 0x3E9
/* 1DE0 */ bnel   $at, $zero, .L1E4C
/* 1DE4 */ lbu    $t7, 0xAF($a0)
/* 1DE8 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1DEC */ sw     $zero, 0x10($sp)
/* 1DF0 */ sw     $zero, 0x14($sp)
/* 1DF4 */ lw     $t3, 0x0($t3)
/* 1DF8 */ sw     $zero, 0x18($sp)
/* 1DFC */ sw     $a0, 0x38($sp)
/* 1E00 */ lw     $t4, 0x0($t3)
/* 1E04 */ addiu  $a1, $zero, 0x1E2
/* 1E08 */ addiu  $a2, $zero, 0x7F
/* 1E0C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 1E10 */ or     $a3, $zero, $zero
/* 1E14 */ jalr   $t9
/* 1E18 */ nop
/* 1E1C */ lw     $gp, 0x28($sp)
/* 1E20 */ addiu  $a0, $zero, 0xA
/* 1E24 */ lw     $t5, GOT_gDLL_subtitles($gp)
/* 1E28 */ lw     $t5, 0x0($t5)
/* 1E2C */ lw     $t6, 0x0($t5)
/* 1E30 */ lw     $t9, 0x10($t6)  # gDLL_subtitles[3]
/* 1E34 */ jalr   $t9
/* 1E38 */ nop
/* 1E3C */ lw     $gp, 0x28($sp)
/* 1E40 */ sh     $zero, 0x8($s0)
/* 1E44 */ lw     $a0, 0x38($sp)
/* 1E48 */ lbu    $t7, 0xAF($a0)
.L1E4C:
/* 1E4C */ addiu  $t0, $zero, 0x1
/* 1E50 */ andi   $t8, $t7, 0x4
/* 1E54 */ beqz   $t8, .L1E60
/* 1E58 */ nop
/* 1E5C */ sh     $t0, 0xC($s0)
.L1E60:
/* 1E60 */ b      .L22A4
/* 1E64 */ lhu    $v0, 0xC($s0)
.L1E68:
/* 1E68 */ lw     $t9, GOT_objIsActivated($gp)
/* 1E6C */ sw     $a0, 0x38($sp)
/* 1E70 */ jalr   $t9
/* 1E74 */ nop
/* 1E78 */ beqz   $v0, .L1EC8
/* 1E7C */ lw     $gp, 0x28($sp)
/* 1E80 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 1E84 */ or     $a0, $zero, $zero
/* 1E88 */ lw     $a1, 0x38($sp)
/* 1E8C */ lw     $t1, 0x0($t1)
/* 1E90 */ addiu  $a2, $zero, -0x1
/* 1E94 */ lw     $t2, 0x0($t1)
/* 1E98 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 1E9C */ jalr   $t9
/* 1EA0 */ nop
/* 1EA4 */ lw     $gp, 0x28($sp)
/* 1EA8 */ addiu  $t3, $zero, 0x2
/* 1EAC */ sh     $t3, 0xC($s0)
/* 1EB0 */ lw     $t9, GOT_bitTableSet($gp)
/* 1EB4 */ andi   $a1, $t3, 0xFFFF
/* 1EB8 */ addiu  $a0, $zero, 0x115
/* 1EBC */ jalr   $t9
/* 1EC0 */ nop
/* 1EC4 */ lw     $gp, 0x28($sp)
.L1EC8:
/* 1EC8 */ b      .L22A4
/* 1ECC */ lhu    $v0, 0xC($s0)
.L1ED0:
/* 1ED0 */ lw     $t9, GOT_objIsActivated($gp)
/* 1ED4 */ sw     $a0, 0x38($sp)
/* 1ED8 */ jalr   $t9
/* 1EDC */ nop
/* 1EE0 */ beqz   $v0, .L1F10
/* 1EE4 */ lw     $gp, 0x28($sp)
/* 1EE8 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 1EEC */ addiu  $a0, $zero, 0x1
/* 1EF0 */ lw     $a1, 0x38($sp)
/* 1EF4 */ lw     $t4, 0x0($t4)
/* 1EF8 */ addiu  $a2, $zero, -0x1
/* 1EFC */ lw     $t5, 0x0($t4)
/* 1F00 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 1F04 */ jalr   $t9
/* 1F08 */ nop
/* 1F0C */ lw     $gp, 0x28($sp)
.L1F10:
/* 1F10 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 1F14 */ addiu  $a0, $zero, 0x4
/* 1F18 */ lw     $a1, 0x38($sp)
/* 1F1C */ jalr   $t9
/* 1F20 */ or     $a2, $zero, $zero
/* 1F24 */ lw     $t6, 0x38($sp)
/* 1F28 */ lw     $gp, 0x28($sp)
/* 1F2C */ beqz   $v0, .L202C
/* 1F30 */ lw     $v1, 0x4C($t6)
/* 1F34 */ lh     $t7, 0x46($v0)
/* 1F38 */ addiu  $at, $zero, 0x3FB
/* 1F3C */ addiu  $a0, $t6, 0x18
/* 1F40 */ bne    $t7, $at, .L202C
/* 1F44 */ nop
/* 1F48 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 1F4C */ addiu  $a1, $v0, 0x18
/* 1F50 */ sw     $v1, 0x40($sp)
/* 1F54 */ jalr   $t9
/* 1F58 */ sw     $v0, 0x34($sp)
/* 1F5C */ lw     $v1, 0x40($sp)
/* 1F60 */ lw     $gp, 0x28($sp)
/* 1F64 */ lw     $a2, 0x34($sp)
/* 1F68 */ lh     $v0, 0x18($v1)
/* 1F6C */ multu  $v0, $v0
/* 1F70 */ mflo   $t8
/* 1F74 */ mtc1   $t8, $f4
/* 1F78 */ nop
/* 1F7C */ cvt.s.w $f6, $f4
/* 1F80 */ c.lt.s $f0, $f6
/* 1F84 */ nop
/* 1F88 */ bc1f   .L202C
/* 1F8C */ nop
/* 1F90 */ sw     $a2, 0x34($sp)
/* 1F94 */ lw     $t0, 0x68($a2)
/* 1F98 */ or     $a0, $a2, $zero
/* 1F9C */ lw     $t1, 0x0($t0)
/* 1FA0 */ lw     $t9, 0x30($t1)
/* 1FA4 */ jalr   $t9
/* 1FA8 */ nop
/* 1FAC */ lw     $gp, 0x28($sp)
/* 1FB0 */ bnez   $v0, .L202C
/* 1FB4 */ lw     $a2, 0x34($sp)
/* 1FB8 */ sw     $a2, 0x34($sp)
/* 1FBC */ lw     $t2, 0x68($a2)
/* 1FC0 */ or     $a0, $a2, $zero
/* 1FC4 */ addiu  $a1, $s0, 0x14
/* 1FC8 */ lw     $t3, 0x0($t2)
/* 1FCC */ lw     $t9, 0x2C($t3)
/* 1FD0 */ jalr   $t9
/* 1FD4 */ nop
/* 1FD8 */ lb     $t4, 0x428($s0)
/* 1FDC */ lw     $a2, 0x34($sp)
/* 1FE0 */ lw     $gp, 0x28($sp)
/* 1FE4 */ addiu  $t5, $t4, 0x1
/* 1FE8 */ sb     $t5, 0x428($s0)
/* 1FEC */ lb     $v0, 0x428($s0)
/* 1FF0 */ addiu  $t7, $zero, 0xC
/* 1FF4 */ sw     $a2, 0x28($s0)
/* 1FF8 */ slti   $at, $v0, 0xD
/* 1FFC */ bnez   $at, .L200C
/* 2000 */ nop
/* 2004 */ sb     $t7, 0x428($s0)
/* 2008 */ lb     $v0, 0x428($s0)
.L200C:
/* 200C */ lw     $t9, GOT_bitTableSet($gp)
/* 2010 */ addiu  $a0, $zero, 0x48B
/* 2014 */ or     $a1, $v0, $zero
/* 2018 */ jalr   $t9
/* 201C */ nop
/* 2020 */ lw     $gp, 0x28($sp)
/* 2024 */ addiu  $t6, $zero, 0x3
/* 2028 */ sh     $t6, 0xC($s0)
.L202C:
/* 202C */ b      .L22A4
/* 2030 */ lhu    $v0, 0xC($s0)
.L2034:
/* 2034 */ lw     $t9, GOT_vec3fDistanceSquaredXZ($gp)
/* 2038 */ lw     $a1, 0x28($s0)
/* 203C */ addiu  $a0, $s0, 0x14
/* 2040 */ jalr   $t9
/* 2044 */ addiu  $a1, $a1, 0x18
/* 2048 */ lui    $at, 0x40C8
/* 204C */ mtc1   $at, $f8
/* 2050 */ lw     $gp, 0x28($sp)
/* 2054 */ addiu  $t8, $zero, 0x4
/* 2058 */ c.lt.s $f0, $f8
/* 205C */ nop
/* 2060 */ bc1f   .L206C
/* 2064 */ nop
/* 2068 */ sh     $t8, 0xC($s0)
.L206C:
/* 206C */ b      .L22A4
/* 2070 */ lhu    $v0, 0xC($s0)
.L2074:
/* 2074 */ lbu    $t0, 0x424($s0)
/* 2078 */ andi   $t1, $t0, 0x8
/* 207C */ beql   $t1, $zero, .L22A8
/* 2080 */ slti   $at, $v0, 0x2
/* 2084 */ lb     $v0, 0x428($s0)
/* 2088 */ slti   $at, $v0, 0xC
/* 208C */ bnel   $at, $zero, .L20D8
/* 2090 */ addiu  $at, $zero, 0x3
/* 2094 */ lw     $t9, GOT_bitTableSet($gp)
/* 2098 */ addiu  $a0, $zero, 0x102
/* 209C */ addiu  $a1, $zero, 0x1
/* 20A0 */ jalr   $t9
/* 20A4 */ nop
/* 20A8 */ lw     $gp, 0x28($sp)
/* 20AC */ addiu  $t2, $zero, 0x5
/* 20B0 */ sh     $t2, 0xC($s0)
/* 20B4 */ lw     $t9, GOT_bitTableSet($gp)
/* 20B8 */ andi   $a1, $t2, 0xFFFF
/* 20BC */ addiu  $a0, $zero, 0x115
/* 20C0 */ jalr   $t9
/* 20C4 */ nop
/* 20C8 */ lw     $gp, 0x28($sp)
/* 20CC */ b      .L22A4
/* 20D0 */ lhu    $v0, 0xC($s0)
/* 20D4 */ addiu  $at, $zero, 0x3
.L20D8:
/* 20D8 */ div    $zero, $v0, $at
/* 20DC */ mfhi   $t3
/* 20E0 */ bnel   $t3, $zero, .L2140
/* 20E4 */ addiu  $t6, $zero, 0x2
/* 20E8 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 20EC */ sw     $zero, 0x10($sp)
/* 20F0 */ sw     $zero, 0x14($sp)
/* 20F4 */ lw     $t9, 0x0($t9)
/* 20F8 */ sw     $zero, 0x18($sp)
/* 20FC */ addiu  $a1, $zero, 0x74B
/* 2100 */ lw     $t4, 0x0($t9)
/* 2104 */ addiu  $a2, $zero, 0x7F
/* 2108 */ or     $a3, $zero, $zero
/* 210C */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 2110 */ jalr   $t9
/* 2114 */ nop
/* 2118 */ lw     $gp, 0x28($sp)
/* 211C */ addiu  $a0, $zero, 0x2
/* 2120 */ lw     $t5, GOT_gDLL_subtitles($gp)
/* 2124 */ lw     $t5, 0x0($t5)
/* 2128 */ lw     $t7, 0x0($t5)
/* 212C */ lw     $t9, 0x10($t7)  # gDLL_subtitles[3]
/* 2130 */ jalr   $t9
/* 2134 */ nop
/* 2138 */ lw     $gp, 0x28($sp)
/* 213C */ addiu  $t6, $zero, 0x2
.L2140:
/* 2140 */ sh     $t6, 0xC($s0)
/* 2144 */ b      .L22A4
/* 2148 */ andi   $v0, $t6, 0xFFFF
.L214C:
/* 214C */ lw     $t9, GOT_objIsActivated($gp)
/* 2150 */ sw     $a0, 0x38($sp)
/* 2154 */ jalr   $t9
/* 2158 */ nop
/* 215C */ beqz   $v0, .L21E4
/* 2160 */ lw     $gp, 0x28($sp)
/* 2164 */ lbu    $t8, 0x425($s0)
/* 2168 */ bgez   $t8, .L217C
/* 216C */ andi   $t0, $t8, 0x1
/* 2170 */ beqz   $t0, .L217C
/* 2174 */ nop
/* 2178 */ addiu  $t0, $t0, -0x2
.L217C:
/* 217C */ beqz   $t0, .L21B0
/* 2180 */ nop
/* 2184 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 2188 */ addiu  $a0, $zero, 0x3
/* 218C */ lw     $a1, 0x38($sp)
/* 2190 */ lw     $t1, 0x0($t1)
/* 2194 */ addiu  $a2, $zero, -0x1
/* 2198 */ lw     $t2, 0x0($t1)
/* 219C */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 21A0 */ jalr   $t9
/* 21A4 */ nop
/* 21A8 */ b      .L21D8
/* 21AC */ lw     $gp, 0x28($sp)
.L21B0:
/* 21B0 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 21B4 */ addiu  $a0, $zero, 0x2
/* 21B8 */ lw     $a1, 0x38($sp)
/* 21BC */ lw     $t3, 0x0($t3)
/* 21C0 */ addiu  $a2, $zero, -0x1
/* 21C4 */ lw     $t4, 0x0($t3)
/* 21C8 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 21CC */ jalr   $t9
/* 21D0 */ nop
/* 21D4 */ lw     $gp, 0x28($sp)
.L21D8:
/* 21D8 */ lbu    $t5, 0x425($s0)
/* 21DC */ addiu  $t7, $t5, 0x1
/* 21E0 */ sb     $t7, 0x425($s0)
.L21E4:
/* 21E4 */ b      .L22A4
/* 21E8 */ lhu    $v0, 0xC($s0)
.L21EC:
/* 21EC */ lw     $t9, GOT_objIsActivated($gp)
/* 21F0 */ sw     $a0, 0x38($sp)
/* 21F4 */ jalr   $t9
/* 21F8 */ nop
/* 21FC */ beqz   $v0, .L2230
/* 2200 */ lw     $gp, 0x28($sp)
/* 2204 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 2208 */ addiu  $a0, $zero, 0x4
/* 220C */ lw     $a1, 0x38($sp)
/* 2210 */ lw     $t6, 0x0($t6)
/* 2214 */ addiu  $a2, $zero, -0x1
/* 2218 */ lw     $t8, 0x0($t6)
/* 221C */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 2220 */ jalr   $t9
/* 2224 */ nop
/* 2228 */ b      .L228C
/* 222C */ lw     $gp, 0x28($sp)
.L2230:
/* 2230 */ lw     $t0, GOT_gDLL_hud($gp)
/* 2234 */ addiu  $a0, $zero, 0x123
/* 2238 */ lw     $t0, 0x0($t0)
/* 223C */ lw     $t1, 0x0($t0)
/* 2240 */ lw     $t9, 0x20($t1)  # gDLL_hud[7]
/* 2244 */ jalr   $t9
/* 2248 */ nop
/* 224C */ beqz   $v0, .L228C
/* 2250 */ lw     $gp, 0x28($sp)
/* 2254 */ lw     $t9, GOT_bitTableSet($gp)
/* 2258 */ addiu  $a0, $zero, 0x22B
/* 225C */ addiu  $a1, $zero, 0x1
/* 2260 */ jalr   $t9
/* 2264 */ nop
/* 2268 */ lw     $gp, 0x28($sp)
/* 226C */ addiu  $t2, $zero, 0x7
/* 2270 */ sh     $t2, 0xC($s0)
/* 2274 */ lw     $t9, GOT_bitTableSet($gp)
/* 2278 */ andi   $a1, $t2, 0xFFFF
/* 227C */ addiu  $a0, $zero, 0x115
/* 2280 */ jalr   $t9
/* 2284 */ nop
/* 2288 */ lw     $gp, 0x28($sp)
.L228C:
/* 228C */ b      .L22A4
/* 2290 */ lhu    $v0, 0xC($s0)
.L2294:
/* 2294 */ lbu    $t3, 0xAF($a0)
/* 2298 */ ori    $t4, $t3, 0x8
/* 229C */ sb     $t4, 0xAF($a0)
/* 22A0 */ lhu    $v0, 0xC($s0)
.L22A4:
/* 22A4 */ slti   $at, $v0, 0x2
.L22A8:
/* 22A8 */ bnez   $at, .L22D0
/* 22AC */ slti   $at, $v0, 0x5
/* 22B0 */ beql   $at, $zero, .L22D4
/* 22B4 */ lw     $ra, 0x2C($sp)
/* 22B8 */ lw     $t9, GOT_func_80060B20($gp)
/* 22BC */ lw     $a0, GOT_ro($gp)
/* 22C0 */ lb     $a1, 0x428($s0)
/* 22C4 */ jalr   $t9
/* 22C8 */ addiu  $a0, $a0, %lo(ro_1C)
/* 22CC */ lw     $gp, 0x28($sp)
.L22D0:
/* 22D0 */ lw     $ra, 0x2C($sp)
.L22D4:
/* 22D4 */ lw     $s0, 0x24($sp)
/* 22D8 */ addiu  $sp, $sp, 0x38
/* 22DC */ jr     $ra
/* 22E0 */ nop

# Kind 5: only sets the animation list and speeds.
glabel NWmammothhelp_setupKind5
/* 22E4 */ lui    $gp, 0x0
/* 22E8 */ ori    $gp, $gp, 0x0
/* 22EC */ nop
/* 22F0 */ sw     $a0, 0x0($sp)
/* 22F4 */ sw     $a2, 0x8($sp)
/* 22F8 */ lw     $t6, GOT_data($gp)
/* 22FC */ lw     $t7, GOT_data($gp)
/* 2300 */ addiu  $t6, $t6, %lo(data_2B8)
/* 2304 */ addiu  $t7, $t7, %lo(data_2BC)
/* 2308 */ sw     $t6, 0x44($a1)
/* 230C */ sw     $t7, 0x48($a1)
/* 2310 */ jr     $ra
/* 2314 */ nop

# Kind 5 has no logic of its own.
glabel NWmammothhelp_emptyUpdateKind5
/* 2318 */ sw     $a0, 0x0($sp)
/* 231C */ sw     $a1, 0x4($sp)
/* 2320 */ sw     $a2, 0x8($sp)
/* 2324 */ jr     $ra
/* 2328 */ nop
/* 232C */ nop

dll_rodata
ro_0:
    .asciz "MAM: curve setup failed\n"
    .balign 4
ro_1C:
    .asciz "noweeds=%d\n"
    .balign 4
ro_28:
    .word 0x3BA3D70A  # 0.005f
jtbl_2C:
    .gpword .LE8
    .gpword .L128
    .gpword .L108
    .gpword .L128
    .gpword .L148
    .gpword .L168
jtbl_44:
    .gpword .L488
    .gpword .L4C8
    .gpword .L4A8
    .gpword .L4C8
    .gpword .L4E8
    .gpword .L508
jtbl_5C:
    .gpword .LF70
    .gpword .LF98
    .gpword .L1010
    .gpword .L1150
    .gpword .L10AC
    .gpword .L1150
    .gpword .L1148
jtbl_78:
    .gpword .L1284
    .gpword .L1318
    .gpword .L13C4
    .gpword .L1470
    .gpword .L1500
    .gpword .L1530
ro_90:
    .word 0x3F266666  # 0.65f
ro_94:
    .word 0x3CCCCCCD  # 0.025f
ro_98:
    .word 0x3CCCCCCD  # 0.025f
ro_9C:
    .word 0x3D4CCCCD  # 0.05f
ro_A0:
    .word 0x3CCCCCCD  # 0.025f
ro_A4:
    .word 0x3DCCCCCD  # 0.1f
jtbl_A8:
    .gpword .L1DC4
    .gpword .L1E68
    .gpword .L1ED0
    .gpword .L2034
    .gpword .L2074
    .gpword .L214C
    .gpword .L21EC
    .gpword .L2294
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x0377FFFF
    .word 0x002F0030
    .word 0x00000000
    .word 0x3C449BA6  # 0.012f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0x002F0030
    .word 0x00000000
    .word 0x3C449BA6  # 0.012f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0x002A0030
    .word 0x00000000
    .word 0x3C343958  # 0.011f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0677FFFF
    .word 0xFFFFFFFF
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0677FFFF
    .word 0xFFFFFFFF
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0x002A0030
    .word 0x00000000
    .word 0x3C343958  # 0.011f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0x002A0030
    .word 0x00000000
    .word 0x3C343958  # 0.011f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0x002A0030
    .word 0x00000000
    .word 0x3C343958  # 0.011f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0x002E0030
    .word 0x00000000
    .word 0x3C449BA6  # 0.012f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0x002D0030
    .word 0x00000000
    .word 0x3C449BA6  # 0.012f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0x002C0030
    .word 0x00000000
    .word 0x3C75C28F  # 0.015f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0x002B0030
    .word 0x00000000
    .word 0x3C75C28F  # 0.015f
    .word 0x3BA3D70A  # 0.005f
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x0377FFFF
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_230:
    .word 0xC1400000  # -12f
    .word 0x00000000
    .word 0xC1A00000  # -20f
    .word 0x41400000  # 12f
    .word 0x00000000
    .word 0xC1A00000  # -20f
    .word 0x41400000  # 12f
    .word 0x00000000
    .word 0x41A00000  # 20f
    .word 0xC1400000  # -12f
    .word 0x00000000
    .word 0x41A00000  # 20f
data_260:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_270:
    .word 0x00000000
data_274:
    .word 0x00000000
    .word 0x00000000
data_27C:
    .word 0x00000003
data_280:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000
data_288:
    .word 0x00230023
    .word 0x00230023
    .word 0x00290000
    .word 0x00000000
data_298:
    .word 0x3BA3D70A  # 0.005f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3C03126F  # 0.008f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3BA3D70A  # 0.005f
    .word 0x3BA3D70A  # 0.005f
data_2B8:
    .word 0x00000000
data_2BC:
    .word 0x3BA3D70A  # 0.005f
data_2C0:
    .word 0x00000000
    .word 0x00000001
data_2C8:
    .word 0x00000002
    .word 0x00000003
data_2D0:
    .word 0x00000004
data_2D4:
    .word 0x00000005
data_2D8:
    .word 0x00000006
data_2DC:
    .word 0x00000007
data_2E0:
    .word 0x00000008
    .word 0x00000009
data_2E8:
    .word 0x00000009
    .word 0x0000000B
    .word 0x0000000C
    .word 0x0000000D
    .word 0x0000000E
    .word 0x0000000F
data_300:
    .word 0x01010101
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
