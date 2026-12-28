# DLL 230 (id 0x8015): SandGrabber (objects: SandGrabber)
# text 0x1110, rodata 0x40, data 0x30, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SandGrabber_ctor
dll_dtor   SandGrabber_dtor
dll_export SandGrabber_setup  # 0
dll_export SandGrabber_control  # 1
dll_export SandGrabber_update  # 2
dll_export SandGrabber_print  # 3
dll_export SandGrabber_free  # 4
dll_export SandGrabber_getModelFlags  # 5
dll_export SandGrabber_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import objHitsOff, 0x1C
got_import objAddObjectType, 0x20
got_import objSendMessage, 0x24
got_import gDLL_amsfx, 0x28
got_import gDLL_animseq, 0x2C
got_import objGetPlayer, 0x30
got_import objAddContactCallback, 0x34
got_import D_8008C958, 0x38
got_import objAdvanceAnim, 0x3C
got_import gDLL_partfx, 0x40
got_import objGetSidekick, 0x44
got_import vec3fDistanceSquared, 0x48
got_import gDLL_objfsa, 0x4C
got_import objFreeObjectType, 0x50
got_import objDrawModel, 0x54
got_import objFreeObject, 0x58
got_import objSetAttack, 0x5C
got_import hitAddExtraObject, 0x60
got_import objFindNearestById, 0x64
got_import arctan2f, 0x68
got_import objHitsOn, 0x6C
got_import objSendMessageToAll, 0x70
got_import D_8008C950, 0x74
dll_gp_relocs
    .word SandGrabber_ctor
    .word SandGrabber_setup
    .word SandGrabber_touchPlayer
    .word SandGrabber_control
    .word SandGrabber_print
    .word SandGrabber_free
    .word SandGrabber_moveStateHide
    .word SandGrabber_moveStateGrab
    .word SandGrabber_moveStateDie
    .word SandGrabber_moveStateFadeOut
dll_data_relocs
dll_got_end

dll_text

glabel SandGrabber_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ sw     $a0, 0x0($sp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ lw     $t6, GOT_text($gp)
/* 001C */ lw     $t7, GOT_text($gp)
/* 0020 */ lw     $t8, GOT_text($gp)
/* 0024 */ lw     $t9, GOT_text($gp)
/* 0028 */ lw     $t0, GOT_text($gp)
/* 002C */ lw     $at, GOT_bss($gp)
/* 0030 */ addiu  $t6, $t6, %lo(SandGrabber_moveStateHide)
/* 0034 */ addiu  $t7, $t7, %lo(SandGrabber_moveStateGrab)
/* 0038 */ addiu  $t8, $t8, %lo(SandGrabber_moveStateDie)
/* 003C */ addiu  $t9, $t9, %lo(SandGrabber_moveStateFadeOut)
/* 0040 */ sw     $t6, 0x0($v0)
/* 0044 */ sw     $t7, 0x4($v0)
/* 0048 */ sw     $t8, 0x8($v0)
/* 004C */ sw     $t9, 0xC($v0)
/* 0050 */ addiu  $t0, $t0, %lo(SandGrabber_emptyState)
/* 0054 */ sw     $t0, %lo(bss_10)($at)
/* 0058 */ jr     $ra
/* 005C */ nop

glabel SandGrabber_dtor
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 0
glabel SandGrabber_setup
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x38
/* 007C */ sw     $s2, 0x2C($sp)
/* 0080 */ or     $s2, $a0, $zero
/* 0084 */ sw     $ra, 0x34($sp)
/* 0088 */ sw     $gp, 0x30($sp)
/* 008C */ sw     $s1, 0x28($sp)
/* 0090 */ sw     $s0, 0x24($sp)
/* 0094 */ lw     $s0, 0xB8($s2)
/* 0098 */ beqz   $a2, .LA4
/* 009C */ addiu  $v0, $zero, 0x2
/* 00A0 */ addiu  $v0, $zero, 0x3
.LA4:
/* 00A4 */ lbu    $t6, 0x2B($a1)
/* 00A8 */ lui    $at, 0x41A0
/* 00AC */ mtc1   $at, $f4
/* 00B0 */ andi   $t7, $t6, 0x20
/* 00B4 */ bnez   $t7, .LC4
/* 00B8 */ addiu  $t0, $zero, 0x1
/* 00BC */ ori    $t8, $v0, 0x8
/* 00C0 */ andi   $v0, $t8, 0xFF
.LC4:
/* 00C4 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 00C8 */ sw     $t0, 0x10($sp)
/* 00CC */ sw     $zero, 0x14($sp)
/* 00D0 */ lw     $t1, 0x0($t1)
/* 00D4 */ sw     $v0, 0x18($sp)
/* 00D8 */ swc1   $f4, 0x1C($sp)
/* 00DC */ lw     $t2, 0x0($t1)
/* 00E0 */ or     $a0, $s2, $zero
/* 00E4 */ or     $a2, $s0, $zero
/* 00E8 */ lw     $t9, 0x58($t2)  # gDLL_baddiecontrol[21]
/* 00EC */ addiu  $a3, $zero, 0x4
/* 00F0 */ jalr   $t9
/* 00F4 */ nop
/* 00F8 */ lw     $gp, 0x30($sp)
/* 00FC */ sw     $zero, 0xBC($s2)
/* 0100 */ lw     $s1, 0x3F4($s0)
/* 0104 */ lw     $t9, GOT_bzero($gp)
/* 0108 */ addiu  $a1, $zero, 0x8
/* 010C */ or     $a0, $s1, $zero
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lbu    $t4, 0x6($s1)
/* 011C */ lw     $gp, 0x30($sp)
/* 0120 */ mtc1   $zero, $f0
/* 0124 */ ori    $t5, $t4, 0x80
/* 0128 */ sb     $t5, 0x6($s1)
/* 012C */ swc1   $f0, 0x0($s1)
/* 0130 */ lw     $t9, GOT_objSetAnim($gp)
/* 0134 */ mfc1   $a2, $f0
/* 0138 */ or     $a0, $s2, $zero
/* 013C */ or     $a1, $zero, $zero
/* 0140 */ jalr   $t9
/* 0144 */ or     $a3, $zero, $zero
/* 0148 */ lw     $gp, 0x30($sp)
/* 014C */ lw     $t6, 0x0($s0)
/* 0150 */ lui    $at, 0x100
/* 0154 */ addiu  $t8, $zero, 0x1
/* 0158 */ or     $t7, $t6, $at
/* 015C */ sh     $zero, 0x26C($s0)
/* 0160 */ sh     $zero, 0x268($s0)
/* 0164 */ sw     $t7, 0x0($s0)
/* 0168 */ sb     $t8, 0x348($s0)
/* 016C */ sh     $zero, 0x3B6($s0)
/* 0170 */ sb     $zero, 0x3B4($s0)
/* 0174 */ sb     $zero, 0x25B($s0)
/* 0178 */ lw     $t9, GOT_objHitsOff($gp)
/* 017C */ or     $a0, $s2, $zero
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ or     $a0, $s2, $zero
/* 0190 */ addiu  $a1, $zero, 0x33
/* 0194 */ lw     $t9, GOT_objAddObjectType($gp)
/* 0198 */ jalr   $t9
/* 019C */ nop
/* 01A0 */ lw     $gp, 0x30($sp)
/* 01A4 */ lw     $ra, 0x34($sp)
/* 01A8 */ lw     $s0, 0x24($sp)
/* 01AC */ lw     $s1, 0x28($sp)
/* 01B0 */ lw     $s2, 0x2C($sp)
/* 01B4 */ jr     $ra
/* 01B8 */ addiu  $sp, $sp, 0x38

# contact callback for the player: message 0x60004 (damage 1) and a sound
glabel SandGrabber_touchPlayer
/* 01BC */ lui    $gp, 0x0
/* 01C0 */ ori    $gp, $gp, 0x0
/* 01C4 */ nop
/* 01C8 */ addiu  $sp, $sp, -0x38
/* 01CC */ sw     $ra, 0x2C($sp)
/* 01D0 */ sw     $gp, 0x28($sp)
/* 01D4 */ sw     $a1, 0x3C($sp)
/* 01D8 */ or     $a2, $a0, $zero
/* 01DC */ lw     $t9, GOT_objSendMessage($gp)
/* 01E0 */ lw     $t6, 0xB8($a2)
/* 01E4 */ lui    $a1, 0x6
/* 01E8 */ ori    $a1, $a1, 0x4
/* 01EC */ sw     $a2, 0x38($sp)
/* 01F0 */ lw     $a0, 0x3C($sp)
/* 01F4 */ addiu  $a3, $zero, 0x1
/* 01F8 */ jalr   $t9
/* 01FC */ sw     $t6, 0x34($sp)
/* 0200 */ lw     $gp, 0x28($sp)
/* 0204 */ sw     $zero, 0x10($sp)
/* 0208 */ sw     $zero, 0x14($sp)
/* 020C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0210 */ sw     $zero, 0x18($sp)
/* 0214 */ lw     $a3, 0x34($sp)
/* 0218 */ lw     $t7, 0x0($t7)
/* 021C */ lw     $a0, 0x38($sp)
/* 0220 */ addiu  $a1, $zero, 0xAE1
/* 0224 */ lw     $t8, 0x0($t7)
/* 0228 */ addiu  $a2, $zero, 0x7F
/* 022C */ addiu  $a3, $a3, 0x3A8
/* 0230 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $gp, 0x28($sp)
/* 0240 */ lw     $ra, 0x2C($sp)
/* 0244 */ addiu  $sp, $sp, 0x38
/* 0248 */ jr     $ra
/* 024C */ nop

# export 1
glabel SandGrabber_control
/* 0250 */ lui    $gp, 0x0
/* 0254 */ ori    $gp, $gp, 0x0
/* 0258 */ nop
/* 025C */ addiu  $sp, $sp, -0xB8
/* 0260 */ sw     $s2, 0x34($sp)
/* 0264 */ or     $s2, $a0, $zero
/* 0268 */ sw     $ra, 0x44($sp)
/* 026C */ sw     $gp, 0x40($sp)
/* 0270 */ sw     $s4, 0x3C($sp)
/* 0274 */ sw     $s3, 0x38($sp)
/* 0278 */ sw     $s1, 0x30($sp)
/* 027C */ sw     $s0, 0x2C($sp)
/* 0280 */ lw     $t7, GOT_data($gp)
/* 0284 */ addiu  $t6, $sp, 0xB0
/* 0288 */ addiu  $t7, $t7, %lo(data_1C)
/* 028C */ lw     $at, 0x0($t7)
/* 0290 */ lw     $t1, 0x4($t7)
/* 0294 */ sw     $at, 0x0($t6)
/* 0298 */ sw     $t1, 0x4($t6)
/* 029C */ lw     $s4, 0xB8($s2)
/* 02A0 */ lw     $v0, 0x4C($s2)
/* 02A4 */ lw     $t2, 0x3F4($s4)
/* 02A8 */ sw     $t2, 0xA0($sp)
/* 02AC */ lw     $t3, 0xDC($s2)
/* 02B0 */ bnel   $t3, $zero, .L8BC
/* 02B4 */ lw     $ra, 0x44($sp)
/* 02B8 */ lw     $t4, 0xE0($s2)
/* 02BC */ bnez   $t4, .L310
/* 02C0 */ nop
/* 02C4 */ lwc1   $f4, 0x8($v0)
/* 02C8 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 02CC */ or     $a1, $s2, $zero
/* 02D0 */ swc1   $f4, 0xC($s2)
/* 02D4 */ lwc1   $f6, 0xC($v0)
/* 02D8 */ addiu  $a2, $zero, -0x1
/* 02DC */ swc1   $f6, 0x10($s2)
/* 02E0 */ lwc1   $f8, 0x10($v0)
/* 02E4 */ swc1   $f8, 0x14($s2)
/* 02E8 */ lw     $t5, 0x0($t5)
/* 02EC */ lb     $a0, 0x2E($v0)
/* 02F0 */ lw     $t9, 0x0($t5)
/* 02F4 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x40($sp)
/* 0304 */ addiu  $t8, $zero, 0x1
/* 0308 */ b      .L8B8
/* 030C */ sw     $t8, 0xE0($s2)
.L310:
/* 0310 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 0314 */ or     $a0, $s2, $zero
/* 0318 */ or     $a1, $s4, $zero
/* 031C */ lw     $t6, 0x0($t6)
/* 0320 */ or     $a2, $zero, $zero
/* 0324 */ lw     $t7, 0x0($t6)
/* 0328 */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 032C */ jalr   $t9
/* 0330 */ nop
/* 0334 */ beqz   $v0, .L8B8
/* 0338 */ lw     $gp, 0x40($sp)
/* 033C */ lw     $t1, 0xA0($sp)
/* 0340 */ lw     $t2, 0x4($t1)
/* 0344 */ sll    $t4, $t2, 18
/* 0348 */ bltz   $t4, .L390
/* 034C */ nop
/* 0350 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0354 */ jalr   $t9
/* 0358 */ nop
/* 035C */ lw     $gp, 0x40($sp)
/* 0360 */ or     $a0, $s2, $zero
/* 0364 */ or     $a1, $v0, $zero
/* 0368 */ lw     $t9, GOT_objAddContactCallback($gp)
/* 036C */ lw     $a2, GOT_text($gp)
/* 0370 */ jalr   $t9
/* 0374 */ addiu  $a2, $a2, %lo(SandGrabber_touchPlayer)
/* 0378 */ beqz   $v0, .L390
/* 037C */ lw     $gp, 0x40($sp)
/* 0380 */ lw     $v0, 0xA0($sp)
/* 0384 */ lbu    $t8, 0x6($v0)
/* 0388 */ ori    $t6, $t8, 0x20
/* 038C */ sb     $t6, 0x6($v0)
.L390:
/* 0390 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0394 */ lw     $t7, 0xA0($sp)
/* 0398 */ lw     $a2, GOT_D_8008C958($gp)
/* 039C */ or     $a0, $s2, $zero
/* 03A0 */ addiu  $a3, $sp, 0x6C
/* 03A4 */ lw     $a1, 0x0($t7)
/* 03A8 */ jalr   $t9
/* 03AC */ lw     $a2, 0x0($a2)
/* 03B0 */ lw     $t3, 0xA0($sp)
/* 03B4 */ sll    $t1, $v0, 6
/* 03B8 */ andi   $t2, $t1, 0x40
/* 03BC */ lbu    $t4, 0x6($t3)
/* 03C0 */ lw     $gp, 0x40($sp)
/* 03C4 */ addiu  $s0, $sp, 0x6C
/* 03C8 */ andi   $t5, $t4, 0xFFBF
/* 03CC */ or     $t8, $t2, $t5
/* 03D0 */ sb     $t8, 0x6($t3)
/* 03D4 */ lb     $t6, 0x87($sp)
/* 03D8 */ blezl  $t6, .L520
/* 03DC */ lbu    $t8, 0x3B0($s4)
/* 03E0 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 03E4 */ lw     $s1, GOT_gDLL_amsfx($gp)
/* 03E8 */ lb     $v1, 0x13($s0)
.L3EC:
/* 03EC */ addiu  $at, $zero, 0x7
/* 03F0 */ beql   $v1, $zero, .L41C
/* 03F4 */ lw     $t9, 0x0($s1)
/* 03F8 */ beq    $v1, $at, .L45C
/* 03FC */ lb     $a0, 0x87($sp)
/* 0400 */ addiu  $at, $zero, 0x9
/* 0404 */ beq    $v1, $at, .L4A0
/* 0408 */ addiu  $t3, $zero, -0x1
/* 040C */ addiu  $t7, $sp, 0x6C
/* 0410 */ b      .L50C
/* 0414 */ addu   $v1, $a0, $t7
/* 0418 */ lw     $t9, 0x0($s1)
.L41C:
/* 041C */ sw     $zero, 0x10($sp)
/* 0420 */ sw     $zero, 0x14($sp)
/* 0424 */ sw     $zero, 0x18($sp)
/* 0428 */ lw     $t1, 0x0($t9)
/* 042C */ or     $a0, $s2, $zero
/* 0430 */ addiu  $a1, $zero, 0xAE2
/* 0434 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0438 */ addiu  $a2, $zero, 0x7F
/* 043C */ or     $a3, $zero, $zero
/* 0440 */ jalr   $t9
/* 0444 */ nop
/* 0448 */ lb     $a0, 0x87($sp)
/* 044C */ addiu  $t4, $sp, 0x6C
/* 0450 */ lw     $gp, 0x40($sp)
/* 0454 */ b      .L50C
/* 0458 */ addu   $v1, $a0, $t4
.L45C:
/* 045C */ lw     $t2, 0x0($s1)
/* 0460 */ sw     $zero, 0x10($sp)
/* 0464 */ sw     $zero, 0x14($sp)
/* 0468 */ sw     $zero, 0x18($sp)
/* 046C */ lw     $t5, 0x0($t2)
/* 0470 */ or     $a0, $s2, $zero
/* 0474 */ addiu  $a1, $zero, 0xAE4
/* 0478 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 047C */ addiu  $a2, $zero, 0x7F
/* 0480 */ or     $a3, $zero, $zero
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ lb     $a0, 0x87($sp)
/* 0490 */ addiu  $t8, $sp, 0x6C
/* 0494 */ lw     $gp, 0x40($sp)
/* 0498 */ b      .L50C
/* 049C */ addu   $v1, $a0, $t8
.L4A0:
/* 04A0 */ lw     $t6, 0x0($s3)
/* 04A4 */ sw     $t3, 0x10($sp)
/* 04A8 */ sw     $zero, 0x14($sp)
/* 04AC */ lw     $t7, 0x0($t6)
/* 04B0 */ or     $a0, $s2, $zero
/* 04B4 */ addiu  $a1, $zero, 0x3CA
/* 04B8 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 04BC */ or     $a2, $zero, $zero
/* 04C0 */ addiu  $a3, $zero, 0x1
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $t4, 0x0($s3)
/* 04D0 */ addiu  $t1, $zero, -0x1
/* 04D4 */ sw     $t1, 0x10($sp)
/* 04D8 */ sw     $zero, 0x14($sp)
/* 04DC */ lw     $t2, 0x0($t4)
/* 04E0 */ lw     $gp, 0x40($sp)
/* 04E4 */ or     $a0, $s2, $zero
/* 04E8 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 04EC */ addiu  $a1, $zero, 0x3CA
/* 04F0 */ or     $a2, $zero, $zero
/* 04F4 */ jalr   $t9
/* 04F8 */ addiu  $a3, $zero, 0x1
/* 04FC */ lb     $a0, 0x87($sp)
/* 0500 */ addiu  $t5, $sp, 0x6C
/* 0504 */ lw     $gp, 0x40($sp)
/* 0508 */ addu   $v1, $a0, $t5
.L50C:
/* 050C */ addiu  $s0, $s0, 0x1
/* 0510 */ sltu   $at, $s0, $v1
/* 0514 */ bnel   $at, $zero, .L3EC
/* 0518 */ lb     $v1, 0x13($s0)
/* 051C */ lbu    $t8, 0x3B0($s4)
.L520:
/* 0520 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 0524 */ addiu  $t6, $zero, -0x1
/* 0528 */ andi   $t3, $t8, 0x20
/* 052C */ bnez   $t3, .L574
/* 0530 */ nop
/* 0534 */ sw     $t6, 0x10($sp)
/* 0538 */ lh     $t7, 0x3A6($s4)
/* 053C */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0540 */ or     $a0, $s2, $zero
/* 0544 */ sw     $t7, 0x14($sp)
/* 0548 */ lh     $t1, 0x3A4($s4)
/* 054C */ lw     $t4, 0x0($t4)
/* 0550 */ or     $a1, $s4, $zero
/* 0554 */ sw     $t1, 0x18($sp)
/* 0558 */ lw     $t2, 0x0($t4)
/* 055C */ addiu  $a2, $s4, 0x3B2
/* 0560 */ addiu  $a3, $zero, -0x1
/* 0564 */ lw     $t9, 0x3C($t2)  # gDLL_baddiecontrol[14]
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x40($sp)
.L574:
/* 0574 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0578 */ lh     $a3, 0x39E($s4)
/* 057C */ sw     $zero, 0x1C($sp)
/* 0580 */ lw     $t5, 0x0($t5)
/* 0584 */ sw     $zero, 0x18($sp)
/* 0588 */ sw     $zero, 0x14($sp)
/* 058C */ sw     $zero, 0x10($sp)
/* 0590 */ lw     $t8, 0x0($t5)
/* 0594 */ addiu  $s1, $s4, 0x34C
/* 0598 */ or     $a2, $s1, $zero
/* 059C */ lw     $t9, 0x54($t8)  # gDLL_baddiecontrol[20]
/* 05A0 */ or     $a0, $s2, $zero
/* 05A4 */ or     $a1, $s4, $zero
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lb     $t3, 0x348($s4)
/* 05B4 */ lw     $gp, 0x40($sp)
/* 05B8 */ blezl  $t3, .L7B0
/* 05BC */ lh     $v0, 0x26C($s4)
/* 05C0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ lw     $gp, 0x40($sp)
/* 05D0 */ sw     $v0, 0x54($sp)
/* 05D4 */ lh     $a3, 0x39E($s4)
/* 05D8 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 05DC */ lw     $t6, GOT_data($gp)
/* 05E0 */ addiu  $s0, $sp, 0x88
/* 05E4 */ lw     $t1, 0x0($t1)
/* 05E8 */ addiu  $t7, $s4, 0x3A8
/* 05EC */ addiu  $t6, $t6, %lo(data_0)
/* 05F0 */ sw     $t6, 0x14($sp)
/* 05F4 */ sw     $t7, 0x1C($sp)
/* 05F8 */ sw     $s0, 0x20($sp)
/* 05FC */ sw     $zero, 0x18($sp)
/* 0600 */ sw     $zero, 0x10($sp)
/* 0604 */ lw     $t4, 0x0($t1)
/* 0608 */ or     $a0, $s2, $zero
/* 060C */ or     $a1, $s4, $zero
/* 0610 */ lw     $t9, 0x50($t4)  # gDLL_baddiecontrol[19]
/* 0614 */ or     $a2, $s1, $zero
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ beqz   $v0, .L73C
/* 0624 */ lw     $gp, 0x40($sp)
/* 0628 */ lw     $t2, 0x54($sp)
/* 062C */ lw     $a0, 0xC8($t2)
/* 0630 */ lw     $t5, 0x68($a0)
/* 0634 */ lw     $t8, 0x0($t5)
/* 0638 */ lw     $t9, 0x50($t8)
/* 063C */ jalr   $t9
/* 0640 */ nop
/* 0644 */ slti   $at, $v0, 0x4
/* 0648 */ lw     $gp, 0x40($sp)
/* 064C */ bnez   $at, .L658
/* 0650 */ or     $v1, $v0, $zero
/* 0654 */ addiu  $v1, $zero, 0x3
.L658:
/* 0658 */ sll    $t3, $v1, 1
/* 065C */ addiu  $t6, $sp, 0xB0
/* 0660 */ addu   $s1, $t3, $t6
/* 0664 */ lh     $t7, 0x0($s1)
/* 0668 */ lw     $t4, 0x0($s3)
/* 066C */ addiu  $t1, $zero, -0x1
/* 0670 */ mtc1   $t7, $f10
/* 0674 */ sw     $t1, 0x10($sp)
/* 0678 */ sw     $zero, 0x14($sp)
/* 067C */ cvt.s.w $f16, $f10
/* 0680 */ lui    $a3, 0x20
/* 0684 */ ori    $a3, $a3, 0x1
/* 0688 */ or     $a0, $s2, $zero
/* 068C */ addiu  $a1, $zero, 0x323
/* 0690 */ or     $a2, $s0, $zero
/* 0694 */ swc1   $f16, 0x90($sp)
/* 0698 */ lw     $t2, 0x0($t4)
/* 069C */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ lwc1   $f18, 0x94($sp)
/* 06AC */ lwc1   $f4, 0xC($s2)
/* 06B0 */ lwc1   $f8, 0x98($sp)
/* 06B4 */ lw     $gp, 0x40($sp)
/* 06B8 */ sub.s  $f6, $f18, $f4
/* 06BC */ lwc1   $f18, 0x9C($sp)
/* 06C0 */ addiu  $t0, $zero, 0x3
/* 06C4 */ swc1   $f6, 0x94($sp)
/* 06C8 */ lwc1   $f10, 0x10($s2)
/* 06CC */ sub.s  $f16, $f8, $f10
/* 06D0 */ swc1   $f16, 0x98($sp)
/* 06D4 */ lwc1   $f4, 0x14($s2)
/* 06D8 */ sub.s  $f6, $f18, $f4
/* 06DC */ swc1   $f6, 0x9C($sp)
/* 06E0 */ lh     $t5, 0x0($s1)
/* 06E4 */ mtc1   $t5, $f8
/* 06E8 */ nop
/* 06EC */ cvt.s.w $f10, $f8
/* 06F0 */ swc1   $f10, 0x90($sp)
.L6F4:
/* 06F4 */ lw     $t3, 0x0($s3)
/* 06F8 */ addiu  $t8, $zero, -0x1
/* 06FC */ sw     $t8, 0x10($sp)
/* 0700 */ sw     $zero, 0x14($sp)
/* 0704 */ sw     $t0, 0x68($sp)
/* 0708 */ lw     $t6, 0x0($t3)
/* 070C */ or     $a0, $s2, $zero
/* 0710 */ addiu  $a1, $zero, 0x324
/* 0714 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0718 */ or     $a2, $s0, $zero
/* 071C */ addiu  $a3, $zero, 0x2
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $t0, 0x68($sp)
/* 072C */ lw     $gp, 0x40($sp)
/* 0730 */ or     $v1, $t0, $zero
/* 0734 */ bnez   $t0, .L6F4
/* 0738 */ addiu  $t0, $t0, -0x1
.L73C:
/* 073C */ lw     $t9, GOT_objGetSidekick($gp)
/* 0740 */ jalr   $t9
/* 0744 */ nop
/* 0748 */ lw     $gp, 0x40($sp)
/* 074C */ beqz   $v0, .L82C
/* 0750 */ or     $s0, $v0, $zero
/* 0754 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 0758 */ lw     $a1, 0x54($sp)
/* 075C */ addiu  $a0, $s2, 0x18
/* 0760 */ jalr   $t9
/* 0764 */ addiu  $a1, $a1, 0x18
/* 0768 */ lw     $gp, 0x40($sp)
/* 076C */ lw     $at, GOT_ro($gp)
/* 0770 */ lwc1   $f16, %lo(ro_28)($at)
/* 0774 */ c.le.s $f0, $f16
/* 0778 */ nop
/* 077C */ bc1f   .L82C
/* 0780 */ nop
/* 0784 */ lw     $t7, 0x68($s0)
/* 0788 */ or     $a0, $s0, $zero
/* 078C */ addiu  $a1, $zero, 0x1
/* 0790 */ lw     $t1, 0x0($t7)
/* 0794 */ lw     $t9, 0x3C($t1)
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lw     $gp, 0x40($sp)
/* 07A4 */ b      .L82C
/* 07A8 */ nop
/* 07AC */ lh     $v0, 0x26C($s4)
.L7B0:
/* 07B0 */ addiu  $at, $zero, 0x2
/* 07B4 */ beq    $v0, $at, .L7FC
/* 07B8 */ addiu  $at, $zero, 0x3
/* 07BC */ beq    $v0, $at, .L7FC
/* 07C0 */ nop
/* 07C4 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 07C8 */ or     $a0, $s2, $zero
/* 07CC */ or     $a1, $s4, $zero
/* 07D0 */ lw     $t4, 0x0($t4)
/* 07D4 */ addiu  $a2, $zero, 0x2
/* 07D8 */ lw     $t2, 0x0($t4)
/* 07DC */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $t5, 0xA0($sp)
/* 07EC */ lw     $gp, 0x40($sp)
/* 07F0 */ lbu    $t3, 0x6($t5)
/* 07F4 */ ori    $t6, $t3, 0x80
/* 07F8 */ sb     $t6, 0x6($t5)
.L7FC:
/* 07FC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0800 */ or     $a0, $s2, $zero
/* 0804 */ addiu  $a1, $zero, 0x33
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ lw     $gp, 0x40($sp)
/* 0814 */ or     $a0, $s2, $zero
/* 0818 */ addiu  $a1, $zero, 0x4
/* 081C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ lw     $gp, 0x40($sp)
.L82C:
/* 082C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0830 */ or     $a0, $s2, $zero
/* 0834 */ or     $a1, $s4, $zero
/* 0838 */ lw     $t7, 0x0($t7)
/* 083C */ addiu  $a2, $zero, 0x0
/* 0840 */ addiu  $a3, $zero, -0x1
/* 0844 */ lw     $t1, 0x0($t7)
/* 0848 */ lw     $t9, 0x2C($t1)  # gDLL_baddiecontrol[10]
/* 084C */ jalr   $t9
/* 0850 */ nop
/* 0854 */ lw     $gp, 0x40($sp)
/* 0858 */ lw     $t4, 0xC0($s2)
/* 085C */ or     $a0, $s2, $zero
/* 0860 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0864 */ lw     $t2, GOT_bss($gp)
/* 0868 */ lw     $t8, GOT_bss($gp)
/* 086C */ sw     $t4, 0x3AC($s4)
/* 0870 */ sw     $zero, 0xC0($s2)
/* 0874 */ lw     $t3, 0x0($t3)
/* 0878 */ lw     $at, GOT_D_8008C958($gp)
/* 087C */ addiu  $t2, $t2, %lo(bss_0)
/* 0880 */ addiu  $t8, $t8, %lo(bss_10)
/* 0884 */ sw     $t8, 0x14($sp)
/* 0888 */ sw     $t2, 0x10($sp)
/* 088C */ lw     $t6, 0x0($t3)
/* 0890 */ lwc1   $f0, 0x0($at)
/* 0894 */ or     $a1, $s4, $zero
/* 0898 */ lw     $t9, 0x8($t6)  # gDLL_objfsa[1]
/* 089C */ mfc1   $a2, $f0
/* 08A0 */ mfc1   $a3, $f0
/* 08A4 */ jalr   $t9
/* 08A8 */ nop
/* 08AC */ lw     $t5, 0x3AC($s4)
/* 08B0 */ lw     $gp, 0x40($sp)
/* 08B4 */ sw     $t5, 0xC0($s2)
.L8B8:
/* 08B8 */ lw     $ra, 0x44($sp)
.L8BC:
/* 08BC */ lw     $s0, 0x2C($sp)
/* 08C0 */ lw     $s1, 0x30($sp)
/* 08C4 */ lw     $s2, 0x34($sp)
/* 08C8 */ lw     $s3, 0x38($sp)
/* 08CC */ lw     $s4, 0x3C($sp)
/* 08D0 */ jr     $ra
/* 08D4 */ addiu  $sp, $sp, 0xB8

# export 2
glabel SandGrabber_update
/* 08D8 */ sw     $a0, 0x0($sp)
/* 08DC */ jr     $ra
/* 08E0 */ nop

# export 3
glabel SandGrabber_print
/* 08E4 */ lui    $gp, 0x0
/* 08E8 */ ori    $gp, $gp, 0x0
/* 08EC */ nop
/* 08F0 */ addiu  $sp, $sp, -0x28
/* 08F4 */ sw     $ra, 0x24($sp)
/* 08F8 */ sw     $gp, 0x20($sp)
/* 08FC */ lb     $t6, 0x3F($sp)
/* 0900 */ beql   $t6, $zero, .L938
/* 0904 */ lw     $ra, 0x24($sp)
/* 0908 */ lw     $t7, 0xDC($a0)
/* 090C */ lw     $t8, 0x38($sp)
/* 0910 */ lui    $at, 0x3F80
/* 0914 */ bnel   $t7, $zero, .L938
/* 0918 */ lw     $ra, 0x24($sp)
/* 091C */ lw     $t9, GOT_objDrawModel($gp)
/* 0920 */ mtc1   $at, $f18
/* 0924 */ sw     $t8, 0x10($sp)
/* 0928 */ jalr   $t9
/* 092C */ swc1   $f18, 0x14($sp)
/* 0930 */ lw     $gp, 0x20($sp)
/* 0934 */ lw     $ra, 0x24($sp)
.L938:
/* 0938 */ addiu  $sp, $sp, 0x28
/* 093C */ jr     $ra
/* 0940 */ nop

# export 4
glabel SandGrabber_free
/* 0944 */ lui    $gp, 0x0
/* 0948 */ ori    $gp, $gp, 0x0
/* 094C */ nop
/* 0950 */ addiu  $sp, $sp, -0x28
/* 0954 */ sw     $s0, 0x14($sp)
/* 0958 */ or     $s0, $a0, $zero
/* 095C */ sw     $ra, 0x1C($sp)
/* 0960 */ sw     $gp, 0x18($sp)
/* 0964 */ sw     $a1, 0x2C($sp)
/* 0968 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 096C */ lw     $t6, 0xB8($s0)
/* 0970 */ or     $a0, $s0, $zero
/* 0974 */ addiu  $a1, $zero, 0x4
/* 0978 */ jalr   $t9
/* 097C */ sw     $t6, 0x24($sp)
/* 0980 */ lw     $gp, 0x18($sp)
/* 0984 */ or     $a0, $s0, $zero
/* 0988 */ addiu  $a1, $zero, 0x33
/* 098C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0990 */ jalr   $t9
/* 0994 */ nop
/* 0998 */ lw     $a0, 0xC8($s0)
/* 099C */ lw     $gp, 0x18($sp)
/* 09A0 */ beqz   $a0, .L9BC
/* 09A4 */ nop
/* 09A8 */ lw     $t9, GOT_objFreeObject($gp)
/* 09AC */ jalr   $t9
/* 09B0 */ nop
/* 09B4 */ lw     $gp, 0x18($sp)
/* 09B8 */ sw     $zero, 0xC8($s0)
.L9BC:
/* 09BC */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 09C0 */ or     $a0, $s0, $zero
/* 09C4 */ lw     $a1, 0x24($sp)
/* 09C8 */ lw     $t7, 0x0($t7)
/* 09CC */ addiu  $a2, $zero, 0x20
/* 09D0 */ lw     $t8, 0x0($t7)
/* 09D4 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 09D8 */ jalr   $t9
/* 09DC */ nop
/* 09E0 */ lw     $gp, 0x18($sp)
/* 09E4 */ lw     $ra, 0x1C($sp)
/* 09E8 */ lw     $s0, 0x14($sp)
/* 09EC */ addiu  $sp, $sp, 0x28
/* 09F0 */ jr     $ra
/* 09F4 */ nop

# export 5
glabel SandGrabber_getModelFlags
/* 09F8 */ sw     $a0, 0x0($sp)
/* 09FC */ addiu  $v0, $zero, 0x49
/* 0A00 */ jr     $ra
/* 0A04 */ nop

# export 6
glabel SandGrabber_getStateSize
/* 0A08 */ sw     $a0, 0x0($sp)
/* 0A0C */ sw     $a1, 0x4($sp)
/* 0A10 */ addiu  $v0, $zero, 0x404
/* 0A14 */ jr     $ra
/* 0A18 */ nop

# move state 0: undrawn; turns to the nearest object in range and grabs for it (state 1)
glabel SandGrabber_moveStateHide
/* 0A1C */ lui    $gp, 0x0
/* 0A20 */ ori    $gp, $gp, 0x0
/* 0A24 */ nop
/* 0A28 */ addiu  $sp, $sp, -0x38
/* 0A2C */ sw     $s2, 0x1C($sp)
/* 0A30 */ sw     $s0, 0x14($sp)
/* 0A34 */ or     $s0, $a0, $zero
/* 0A38 */ or     $s2, $a1, $zero
/* 0A3C */ sw     $ra, 0x24($sp)
/* 0A40 */ sw     $gp, 0x20($sp)
/* 0A44 */ sw     $s1, 0x18($sp)
/* 0A48 */ sw     $a2, 0x40($sp)
/* 0A4C */ lw     $t6, 0xB8($s0)
/* 0A50 */ sw     $t6, 0x34($sp)
/* 0A54 */ lw     $s1, 0x3F4($t6)
/* 0A58 */ sb     $zero, 0x341($s2)
/* 0A5C */ lh     $t9, 0x6($s1)
/* 0A60 */ bgez   $t9, .LAB8
/* 0A64 */ nop
/* 0A68 */ lbu    $t0, 0x6($s1)
/* 0A6C */ mtc1   $zero, $f0
/* 0A70 */ or     $a0, $s0, $zero
/* 0A74 */ andi   $t1, $t0, 0xFF7F
/* 0A78 */ sb     $t1, 0x6($s1)
/* 0A7C */ swc1   $f0, 0x0($s1)
/* 0A80 */ lw     $t9, GOT_objSetAnim($gp)
/* 0A84 */ mfc1   $a2, $f0
/* 0A88 */ or     $a1, $zero, $zero
/* 0A8C */ jalr   $t9
/* 0A90 */ or     $a3, $zero, $zero
/* 0A94 */ lw     $gp, 0x20($sp)
/* 0A98 */ or     $a0, $s0, $zero
/* 0A9C */ lw     $t9, GOT_objHitsOff($gp)
/* 0AA0 */ jalr   $t9
/* 0AA4 */ nop
/* 0AA8 */ lh     $t2, 0x6($s0)
/* 0AAC */ lw     $gp, 0x20($sp)
/* 0AB0 */ ori    $t3, $t2, 0x4000
/* 0AB4 */ sh     $t3, 0x6($s0)
.LAB8:
/* 0AB8 */ lw     $t9, GOT_objSetAttack($gp)
/* 0ABC */ or     $a0, $s0, $zero
/* 0AC0 */ addiu  $a1, $zero, 0xA
/* 0AC4 */ addiu  $a2, $zero, 0x1
/* 0AC8 */ jalr   $t9
/* 0ACC */ addiu  $a3, $zero, -0x1
/* 0AD0 */ lw     $t5, 0x54($s0)
/* 0AD4 */ lw     $gp, 0x20($sp)
/* 0AD8 */ addiu  $t4, $zero, 0xA
/* 0ADC */ sb     $t4, 0x5D($t5)
/* 0AE0 */ lw     $t7, 0x54($s0)
/* 0AE4 */ addiu  $t6, $zero, 0x1
/* 0AE8 */ or     $a0, $s0, $zero
/* 0AEC */ sb     $t6, 0x5E($t7)
/* 0AF0 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0AF4 */ jalr   $t9
/* 0AF8 */ nop
/* 0AFC */ mtc1   $zero, $f4
/* 0B00 */ lw     $gp, 0x20($sp)
/* 0B04 */ sw     $zero, 0x2C8($s2)
/* 0B08 */ swc1   $f4, 0x2B8($s2)
/* 0B0C */ lw     $t8, 0x34($sp)
/* 0B10 */ lui    $at, 0x4F80
/* 0B14 */ or     $a0, $s0, $zero
/* 0B18 */ lhu    $t9, 0x3E2($t8)
/* 0B1C */ mtc1   $t9, $f6
/* 0B20 */ bgez   $t9, .LB34
/* 0B24 */ cvt.s.w $f8, $f6
/* 0B28 */ mtc1   $at, $f10
/* 0B2C */ nop
/* 0B30 */ add.s  $f8, $f8, $f10
.LB34:
/* 0B34 */ lw     $t9, GOT_objFindNearestById($gp)
/* 0B38 */ swc1   $f8, 0x28($sp)
/* 0B3C */ addiu  $a1, $zero, -0x1
/* 0B40 */ jalr   $t9
/* 0B44 */ addiu  $a2, $sp, 0x28
/* 0B48 */ lw     $gp, 0x20($sp)
/* 0B4C */ beqz   $v0, .LBE0
/* 0B50 */ or     $v1, $v0, $zero
/* 0B54 */ lh     $t0, 0x46($v0)
/* 0B58 */ addiu  $at, $zero, 0x14B
/* 0B5C */ bnel   $t0, $at, .LB70
/* 0B60 */ sw     $v1, 0x2C8($s2)
/* 0B64 */ b      .LBE4
/* 0B68 */ or     $v0, $zero, $zero
/* 0B6C */ sw     $v1, 0x2C8($s2)
.LB70:
/* 0B70 */ lwc1   $f16, 0x28($sp)
/* 0B74 */ swc1   $f16, 0x2B8($s2)
/* 0B78 */ lw     $t9, GOT_arctan2f($gp)
/* 0B7C */ lwc1   $f10, 0x14($v1)
/* 0B80 */ lwc1   $f6, 0x14($s0)
/* 0B84 */ lwc1   $f4, 0xC($v1)
/* 0B88 */ lwc1   $f18, 0xC($s0)
/* 0B8C */ sub.s  $f14, $f6, $f10
/* 0B90 */ jalr   $t9
/* 0B94 */ sub.s  $f12, $f18, $f4
/* 0B98 */ lw     $gp, 0x20($sp)
/* 0B9C */ sh     $v0, 0x0($s0)
/* 0BA0 */ or     $a0, $s0, $zero
/* 0BA4 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0BA8 */ or     $a1, $s2, $zero
/* 0BAC */ addiu  $a2, $zero, 0x1
/* 0BB0 */ lw     $t1, 0x0($t1)
/* 0BB4 */ lw     $t2, 0x0($t1)
/* 0BB8 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 0BBC */ jalr   $t9
/* 0BC0 */ nop
/* 0BC4 */ lbu    $t4, 0x6($s1)
/* 0BC8 */ lw     $gp, 0x20($sp)
/* 0BCC */ ori    $t5, $t4, 0x80
/* 0BD0 */ sb     $t5, 0x6($s1)
/* 0BD4 */ lh     $t6, 0x6($s0)
/* 0BD8 */ andi   $t7, $t6, 0xBFFF
/* 0BDC */ sh     $t7, 0x6($s0)
.LBE0:
/* 0BE0 */ or     $v0, $zero, $zero
.LBE4:
/* 0BE4 */ lw     $ra, 0x24($sp)
/* 0BE8 */ lw     $s0, 0x14($sp)
/* 0BEC */ lw     $s1, 0x18($sp)
/* 0BF0 */ lw     $s2, 0x1C($sp)
/* 0BF4 */ jr     $ra
/* 0BF8 */ addiu  $sp, $sp, 0x38

# move state 1: animation 2 or 3 by distance with attack; calls export 23 of a caught helper
glabel SandGrabber_moveStateGrab
/* 0BFC */ lui    $gp, 0x0
/* 0C00 */ ori    $gp, $gp, 0x0
/* 0C04 */ nop
/* 0C08 */ addiu  $sp, $sp, -0x40
/* 0C0C */ sw     $s2, 0x2C($sp)
/* 0C10 */ sw     $s0, 0x24($sp)
/* 0C14 */ or     $s0, $a0, $zero
/* 0C18 */ or     $s2, $a1, $zero
/* 0C1C */ sw     $ra, 0x34($sp)
/* 0C20 */ sw     $gp, 0x30($sp)
/* 0C24 */ sw     $s1, 0x28($sp)
/* 0C28 */ sw     $a2, 0x48($sp)
/* 0C2C */ lw     $v0, 0xB8($s0)
/* 0C30 */ addiu  $t6, $zero, 0x1
/* 0C34 */ lw     $s1, 0x3F4($v0)
/* 0C38 */ sb     $t6, 0x341($s2)
/* 0C3C */ lh     $t8, 0x6($s1)
/* 0C40 */ bgezl  $t8, .LD28
/* 0C44 */ lw     $v0, 0x2C8($s2)
/* 0C48 */ lw     $t9, GOT_objHitsOn($gp)
/* 0C4C */ or     $a0, $s0, $zero
/* 0C50 */ sw     $v0, 0x3C($sp)
/* 0C54 */ jalr   $t9
/* 0C58 */ nop
/* 0C5C */ lw     $gp, 0x30($sp)
/* 0C60 */ lbu    $t9, 0x6($s1)
/* 0C64 */ lw     $at, GOT_ro($gp)
/* 0C68 */ andi   $t0, $t9, 0xFF7F
/* 0C6C */ sb     $t0, 0x6($s1)
/* 0C70 */ lwc1   $f4, %lo(ro_2C)($at)
/* 0C74 */ lui    $at, 0x4F80
/* 0C78 */ swc1   $f4, 0x0($s1)
/* 0C7C */ lw     $t1, 0x3C($sp)
/* 0C80 */ lwc1   $f6, 0x2B8($s2)
/* 0C84 */ lhu    $t2, 0x3E2($t1)
/* 0C88 */ mtc1   $t2, $f8
/* 0C8C */ bgez   $t2, .LCA0
/* 0C90 */ cvt.s.w $f10, $f8
/* 0C94 */ mtc1   $at, $f16
/* 0C98 */ nop
/* 0C9C */ add.s  $f10, $f10, $f16
.LCA0:
/* 0CA0 */ div.s  $f18, $f6, $f10
/* 0CA4 */ lui    $at, 0x4000
/* 0CA8 */ mtc1   $at, $f4
/* 0CAC */ lw     $t9, GOT_objSetAnim($gp)
/* 0CB0 */ or     $a0, $s0, $zero
/* 0CB4 */ addiu  $a2, $zero, 0x0
/* 0CB8 */ or     $a3, $zero, $zero
/* 0CBC */ mul.s  $f8, $f18, $f4
/* 0CC0 */ trunc.w.s $f16, $f8
/* 0CC4 */ mfc1   $a1, $f16
/* 0CC8 */ jalr   $t9
/* 0CCC */ addiu  $a1, $a1, 0x2
/* 0CD0 */ lw     $gp, 0x30($sp)
/* 0CD4 */ or     $a0, $s0, $zero
/* 0CD8 */ lw     $t9, GOT_objHitsOn($gp)
/* 0CDC */ jalr   $t9
/* 0CE0 */ nop
/* 0CE4 */ lw     $gp, 0x30($sp)
/* 0CE8 */ sw     $zero, 0x10($sp)
/* 0CEC */ sw     $zero, 0x14($sp)
/* 0CF0 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0CF4 */ sw     $zero, 0x18($sp)
/* 0CF8 */ lw     $a3, 0x3C($sp)
/* 0CFC */ lw     $t4, 0x0($t4)
/* 0D00 */ or     $a0, $s0, $zero
/* 0D04 */ addiu  $a1, $zero, 0xAE0
/* 0D08 */ lw     $t5, 0x0($t4)
/* 0D0C */ addiu  $a2, $zero, 0x7F
/* 0D10 */ addiu  $a3, $a3, 0x3A8
/* 0D14 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0D18 */ jalr   $t9
/* 0D1C */ nop
/* 0D20 */ lw     $gp, 0x30($sp)
/* 0D24 */ lw     $v0, 0x2C8($s2)
.LD28:
/* 0D28 */ beqz   $v0, .LD58
/* 0D2C */ nop
/* 0D30 */ lw     $t9, GOT_arctan2f($gp)
/* 0D34 */ lwc1   $f6, 0xC($s0)
/* 0D38 */ lwc1   $f10, 0xC($v0)
/* 0D3C */ lwc1   $f18, 0x14($s0)
/* 0D40 */ lwc1   $f4, 0x14($v0)
/* 0D44 */ sub.s  $f12, $f6, $f10
/* 0D48 */ jalr   $t9
/* 0D4C */ sub.s  $f14, $f18, $f4
/* 0D50 */ lw     $gp, 0x30($sp)
/* 0D54 */ sh     $v0, 0x0($s0)
.LD58:
/* 0D58 */ lw     $t9, GOT_objSetAttack($gp)
/* 0D5C */ or     $a0, $s0, $zero
/* 0D60 */ addiu  $a1, $zero, 0xA
/* 0D64 */ addiu  $a2, $zero, 0x1
/* 0D68 */ jalr   $t9
/* 0D6C */ addiu  $a3, $zero, -0x1
/* 0D70 */ lw     $t7, 0x54($s0)
/* 0D74 */ lw     $gp, 0x30($sp)
/* 0D78 */ addiu  $t6, $zero, 0xA
/* 0D7C */ sb     $t6, 0x5D($t7)
/* 0D80 */ lw     $t0, 0x54($s0)
/* 0D84 */ addiu  $t8, $zero, 0x1
/* 0D88 */ or     $a0, $s0, $zero
/* 0D8C */ sb     $t8, 0x5E($t0)
/* 0D90 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0D94 */ jalr   $t9
/* 0D98 */ nop
/* 0D9C */ lui    $at, 0x3F00
/* 0DA0 */ mtc1   $at, $f8
/* 0DA4 */ lwc1   $f16, 0x98($s0)
/* 0DA8 */ lw     $gp, 0x30($sp)
/* 0DAC */ c.lt.s $f8, $f16
/* 0DB0 */ nop
/* 0DB4 */ bc1fl  .LE08
/* 0DB8 */ lh     $t5, 0xA0($s0)
/* 0DBC */ lw     $t1, 0x2C8($s2)
/* 0DC0 */ beql   $t1, $zero, .LE08
/* 0DC4 */ lh     $t5, 0xA0($s0)
/* 0DC8 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0DCC */ jalr   $t9
/* 0DD0 */ nop
/* 0DD4 */ lw     $t2, 0x2C8($s2)
/* 0DD8 */ lw     $gp, 0x30($sp)
/* 0DDC */ or     $a0, $v0, $zero
/* 0DE0 */ bnel   $v0, $t2, .LE08
/* 0DE4 */ lh     $t5, 0xA0($s0)
/* 0DE8 */ lw     $t3, 0x68($v0)
/* 0DEC */ lw     $t4, 0x0($t3)
/* 0DF0 */ lw     $t9, 0x60($t4)
/* 0DF4 */ jalr   $t9
/* 0DF8 */ nop
/* 0DFC */ lw     $gp, 0x30($sp)
/* 0E00 */ sw     $zero, 0x2C8($s2)
/* 0E04 */ lh     $t5, 0xA0($s0)
.LE08:
/* 0E08 */ blezl  $t5, .LE58
/* 0E0C */ or     $v0, $zero, $zero
/* 0E10 */ lw     $t6, 0x4($s1)
/* 0E14 */ sll    $t8, $t6, 17
/* 0E18 */ bgezl  $t8, .LE58
/* 0E1C */ or     $v0, $zero, $zero
/* 0E20 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0E24 */ or     $a0, $s0, $zero
/* 0E28 */ or     $a1, $s2, $zero
/* 0E2C */ lw     $t0, 0x0($t0)
/* 0E30 */ or     $a2, $zero, $zero
/* 0E34 */ lw     $t1, 0x0($t0)
/* 0E38 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 0E3C */ jalr   $t9
/* 0E40 */ nop
/* 0E44 */ lbu    $t3, 0x6($s1)
/* 0E48 */ lw     $gp, 0x30($sp)
/* 0E4C */ ori    $t4, $t3, 0x80
/* 0E50 */ sb     $t4, 0x6($s1)
/* 0E54 */ or     $v0, $zero, $zero
.LE58:
/* 0E58 */ lw     $ra, 0x34($sp)
/* 0E5C */ lw     $s0, 0x24($sp)
/* 0E60 */ lw     $s1, 0x28($sp)
/* 0E64 */ lw     $s2, 0x2C($sp)
/* 0E68 */ jr     $ra
/* 0E6C */ addiu  $sp, $sp, 0x40

# move state 2: animation 1 with sound, then move state 3
glabel SandGrabber_moveStateDie
/* 0E70 */ lui    $gp, 0x0
/* 0E74 */ ori    $gp, $gp, 0x0
/* 0E78 */ nop
/* 0E7C */ addiu  $sp, $sp, -0x38
/* 0E80 */ sw     $s1, 0x2C($sp)
/* 0E84 */ or     $s1, $a0, $zero
/* 0E88 */ sw     $ra, 0x34($sp)
/* 0E8C */ sw     $gp, 0x30($sp)
/* 0E90 */ sw     $s0, 0x28($sp)
/* 0E94 */ sw     $a1, 0x3C($sp)
/* 0E98 */ sw     $a2, 0x40($sp)
/* 0E9C */ lw     $v0, 0xB8($s1)
/* 0EA0 */ lw     $t6, 0x3C($sp)
/* 0EA4 */ lw     $s0, 0x3F4($v0)
/* 0EA8 */ sb     $zero, 0x341($t6)
/* 0EAC */ lh     $t8, 0x6($s0)
/* 0EB0 */ bgezl  $t8, .LF40
/* 0EB4 */ lw     $t3, 0x54($s1)
/* 0EB8 */ lbu    $t9, 0x6($s0)
/* 0EBC */ lw     $at, GOT_ro($gp)
/* 0EC0 */ or     $a0, $s1, $zero
/* 0EC4 */ andi   $t0, $t9, 0xFF7F
/* 0EC8 */ sb     $t0, 0x6($s0)
/* 0ECC */ lwc1   $f4, %lo(ro_30)($at)
/* 0ED0 */ addiu  $a1, $zero, 0x1
/* 0ED4 */ addiu  $a2, $zero, 0x0
/* 0ED8 */ swc1   $f4, 0x0($s0)
/* 0EDC */ lw     $t9, GOT_objSetAnim($gp)
/* 0EE0 */ or     $a3, $zero, $zero
/* 0EE4 */ jalr   $t9
/* 0EE8 */ nop
/* 0EEC */ lw     $gp, 0x30($sp)
/* 0EF0 */ sw     $zero, 0x10($sp)
/* 0EF4 */ sw     $zero, 0x14($sp)
/* 0EF8 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0EFC */ sw     $zero, 0x18($sp)
/* 0F00 */ or     $a0, $s1, $zero
/* 0F04 */ lw     $t1, 0x0($t1)
/* 0F08 */ addiu  $a1, $zero, 0xAE3
/* 0F0C */ addiu  $a2, $zero, 0x7F
/* 0F10 */ lw     $t2, 0x0($t1)
/* 0F14 */ or     $a3, $zero, $zero
/* 0F18 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0F1C */ jalr   $t9
/* 0F20 */ nop
/* 0F24 */ lw     $gp, 0x30($sp)
/* 0F28 */ or     $a0, $s1, $zero
/* 0F2C */ lw     $t9, GOT_objHitsOff($gp)
/* 0F30 */ jalr   $t9
/* 0F34 */ nop
/* 0F38 */ lw     $gp, 0x30($sp)
/* 0F3C */ lw     $t3, 0x54($s1)
.LF40:
/* 0F40 */ addiu  $at, $zero, 0x1
/* 0F44 */ sb     $zero, 0x5E($t3)
/* 0F48 */ lh     $t4, 0xA0($s1)
/* 0F4C */ bnel   $t4, $at, .LF9C
/* 0F50 */ or     $v0, $zero, $zero
/* 0F54 */ lw     $t5, 0x4($s0)
/* 0F58 */ sll    $t7, $t5, 17
/* 0F5C */ bgezl  $t7, .LF9C
/* 0F60 */ or     $v0, $zero, $zero
/* 0F64 */ lw     $t8, GOT_gDLL_objfsa($gp)
/* 0F68 */ or     $a0, $s1, $zero
/* 0F6C */ lw     $a1, 0x3C($sp)
/* 0F70 */ lw     $t8, 0x0($t8)
/* 0F74 */ addiu  $a2, $zero, 0x3
/* 0F78 */ lw     $t0, 0x0($t8)
/* 0F7C */ lw     $t9, 0x14($t0)  # gDLL_objfsa[4]
/* 0F80 */ jalr   $t9
/* 0F84 */ nop
/* 0F88 */ lbu    $t2, 0x6($s0)
/* 0F8C */ lw     $gp, 0x30($sp)
/* 0F90 */ ori    $t3, $t2, 0x80
/* 0F94 */ sb     $t3, 0x6($s0)
/* 0F98 */ or     $v0, $zero, $zero
.LF9C:
/* 0F9C */ lw     $ra, 0x34($sp)
/* 0FA0 */ lw     $s0, 0x28($sp)
/* 0FA4 */ lw     $s1, 0x2C($sp)
/* 0FA8 */ jr     $ra
/* 0FAC */ addiu  $sp, $sp, 0x38

# move state 3: tells all others, drops the item, particles, fades and deletes itself
glabel SandGrabber_moveStateFadeOut
/* 0FB0 */ lui    $gp, 0x0
/* 0FB4 */ ori    $gp, $gp, 0x0
/* 0FB8 */ nop
/* 0FBC */ addiu  $sp, $sp, -0x30
/* 0FC0 */ sw     $s0, 0x1C($sp)
/* 0FC4 */ or     $s0, $a0, $zero
/* 0FC8 */ sw     $ra, 0x24($sp)
/* 0FCC */ sw     $gp, 0x20($sp)
/* 0FD0 */ sw     $a1, 0x34($sp)
/* 0FD4 */ sw     $a2, 0x38($sp)
/* 0FD8 */ lw     $v1, 0xB8($s0)
/* 0FDC */ lw     $t6, 0x34($sp)
/* 0FE0 */ or     $a0, $zero, $zero
/* 0FE4 */ lw     $v0, 0x3F4($v1)
/* 0FE8 */ sb     $zero, 0x341($t6)
/* 0FEC */ lh     $t8, 0x6($v0)
/* 0FF0 */ bgezl  $t8, .L1090
/* 0FF4 */ lw     $t7, 0x54($s0)
/* 0FF8 */ lbu    $t9, 0x6($v0)
/* 0FFC */ addiu  $a1, $zero, 0x3
/* 1000 */ or     $a2, $s0, $zero
/* 1004 */ andi   $t0, $t9, 0xFF7F
/* 1008 */ sb     $t0, 0x6($v0)
/* 100C */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 1010 */ sw     $v1, 0x2C($sp)
/* 1014 */ sw     $s0, 0x10($sp)
/* 1018 */ jalr   $t9
/* 101C */ lui    $a3, 0xE
/* 1020 */ lw     $gp, 0x20($sp)
/* 1024 */ lw     $t1, 0x2C($sp)
/* 1028 */ or     $a0, $s0, $zero
/* 102C */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 1030 */ addiu  $a2, $zero, -0x1
/* 1034 */ or     $a3, $zero, $zero
/* 1038 */ lw     $t2, 0x0($t2)
/* 103C */ lh     $a1, 0x3E0($t1)
/* 1040 */ lw     $t3, 0x0($t2)
/* 1044 */ lw     $t9, 0x4C($t3)  # gDLL_baddiecontrol[18]
/* 1048 */ jalr   $t9
/* 104C */ nop
/* 1050 */ lw     $gp, 0x20($sp)
/* 1054 */ sw     $zero, 0x10($sp)
/* 1058 */ or     $a0, $s0, $zero
/* 105C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 1060 */ lw     $a1, 0x34($sp)
/* 1064 */ addiu  $a2, $zero, 0x3C
/* 1068 */ lw     $t4, 0x0($t4)
/* 106C */ addiu  $a3, $zero, 0xA
/* 1070 */ lw     $t5, 0x0($t4)
/* 1074 */ lw     $t9, 0x58($t5)  # gDLL_objfsa[21]
/* 1078 */ jalr   $t9
/* 107C */ nop
/* 1080 */ lw     $t6, 0x2C($sp)
/* 1084 */ lw     $gp, 0x20($sp)
/* 1088 */ sb     $zero, 0x3B4($t6)
/* 108C */ lw     $t7, 0x54($s0)
.L1090:
/* 1090 */ lw     $v1, GOT_D_8008C950($gp)
/* 1094 */ sb     $zero, 0x5E($t7)
/* 1098 */ lbu    $v1, 0x0($v1)
/* 109C */ lbu    $v0, 0x36($s0)
/* 10A0 */ sll    $t8, $v1, 1
/* 10A4 */ slt    $at, $v0, $t8
/* 10A8 */ bnez   $at, .L10B8
/* 10AC */ subu   $t0, $v0, $t8
/* 10B0 */ b      .L10BC
/* 10B4 */ sb     $t0, 0x36($s0)
.L10B8:
/* 10B8 */ sb     $zero, 0x36($s0)
.L10BC:
/* 10BC */ lbu    $t1, 0x36($s0)
/* 10C0 */ bnel   $t1, $zero, .L10E0
/* 10C4 */ or     $v0, $zero, $zero
/* 10C8 */ lw     $t9, GOT_objFreeObject($gp)
/* 10CC */ or     $a0, $s0, $zero
/* 10D0 */ jalr   $t9
/* 10D4 */ nop
/* 10D8 */ lw     $gp, 0x20($sp)
/* 10DC */ or     $v0, $zero, $zero
.L10E0:
/* 10E0 */ lw     $ra, 0x24($sp)
/* 10E4 */ lw     $s0, 0x1C($sp)
/* 10E8 */ addiu  $sp, $sp, 0x30
/* 10EC */ jr     $ra
/* 10F0 */ nop

# returns 0; stands as a state in the logic table
glabel SandGrabber_emptyState
/* 10F4 */ sw     $a0, 0x0($sp)
/* 10F8 */ sw     $a1, 0x4($sp)
/* 10FC */ sw     $a2, 0x8($sp)
/* 1100 */ or     $v0, $zero, $zero
/* 1104 */ jr     $ra
/* 1108 */ nop
/* 110C */ nop

dll_rodata
ro_0:
    .asciz " Loack Range %f "
    .balign 4
    .asciz " Attack Anim %i "
    .balign 4
ro_28:
    .word 0x471C4000  # 40000f
ro_2C:
    .word 0x3C23D70A  # 0.01f
ro_30:
    .word 0x3B89A027  # 0.0042f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFF0000
data_1C:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x10
bss_10: .space 0x10
