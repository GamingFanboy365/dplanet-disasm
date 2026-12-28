# DLL 708 (id 0x81F3): Nurse (objects: Nurse)
# text 0x13A0, rodata 0x20, data 0x30, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Nurse_ctor
dll_dtor   Nurse_dtor
dll_export Nurse_setup  # 0
dll_export Nurse_control  # 1
dll_export Nurse_update  # 2
dll_export Nurse_print  # 3
dll_export Nurse_free  # 4
dll_export Nurse_getModelFlags  # 5
dll_export Nurse_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import objHitsOn, 0x1C
got_import objSendMessage, 0x20
got_import gDLL_amsfx, 0x24
got_import objGetPlayer, 0x28
got_import gDLL_animseq, 0x2C
got_import D_8008C950, 0x30
got_import D_8008C958, 0x34
got_import objAddContactCallback, 0x38
got_import objAdvanceAnim, 0x3C
got_import sqrtf, 0x40
got_import gDLL_partfx, 0x44
got_import gDLL_objfsa, 0x48
got_import objDrawModel, 0x4C
got_import objRemoveFromGroup, 0x50
got_import objDelete, 0x54
got_import objFindNearestById, 0x58
got_import arctan2Table, 0x5C
got_import sinTable, 0x60
got_import mathRnd, 0x64
got_import func_800162F4, 0x68
got_import objMove, 0x6C
got_import func_800267A4, 0x70
got_import objSendMessageToAll, 0x74
dll_gp_relocs
    .word Nurse_initStates
    .word Nurse_ctor
    .word Nurse_setup
    .word Nurse_touchPlayer
    .word Nurse_control
    .word Nurse_print
    .word Nurse_free
    .word Nurse_stateFly
    .word Nurse_fall
    .word Nurse_stateDie
    .word Nurse_stateDead
dll_data_relocs
dll_got_end

dll_text

# called by ctor: three movement states and one logic state
glabel Nurse_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $v0, $v0, %lo(bss_0)
/* 0014 */ lw     $t6, GOT_text($gp)
/* 0018 */ lw     $t7, GOT_text($gp)
/* 001C */ lw     $t8, GOT_text($gp)
/* 0020 */ lw     $t9, GOT_text($gp)
/* 0024 */ lw     $at, GOT_bss($gp)
/* 0028 */ addiu  $t6, $t6, %lo(Nurse_stateFly)
/* 002C */ addiu  $t7, $t7, %lo(Nurse_stateDie)
/* 0030 */ addiu  $t8, $t8, %lo(Nurse_stateDead)
/* 0034 */ sw     $t6, 0x0($v0)
/* 0038 */ sw     $t7, 0x4($v0)
/* 003C */ sw     $t8, 0x8($v0)
/* 0040 */ addiu  $t9, $t9, %lo(Nurse_logicNone)
/* 0044 */ sw     $t9, %lo(bss_C)($at)
/* 0048 */ jr     $ra
/* 004C */ nop

glabel Nurse_ctor
/* 0050 */ lui    $gp, 0x0
/* 0054 */ ori    $gp, $gp, 0x0
/* 0058 */ nop
/* 005C */ addiu  $sp, $sp, -0x20
/* 0060 */ sw     $ra, 0x1C($sp)
/* 0064 */ sw     $gp, 0x18($sp)
/* 0068 */ sw     $a0, 0x20($sp)
/* 006C */ lw     $t9, GOT_text($gp)
/* 0070 */ addiu  $t9, $t9, %lo(Nurse_initStates)
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x18($sp)
/* 0080 */ lw     $ra, 0x1C($sp)
/* 0084 */ addiu  $sp, $sp, 0x20
/* 0088 */ jr     $ra
/* 008C */ nop

glabel Nurse_dtor
/* 0090 */ sw     $a0, 0x0($sp)
/* 0094 */ jr     $ra
/* 0098 */ nop

# export 0
glabel Nurse_setup
/* 009C */ lui    $gp, 0x0
/* 00A0 */ ori    $gp, $gp, 0x0
/* 00A4 */ nop
/* 00A8 */ addiu  $sp, $sp, -0x38
/* 00AC */ sw     $s2, 0x2C($sp)
/* 00B0 */ or     $s2, $a0, $zero
/* 00B4 */ sw     $ra, 0x34($sp)
/* 00B8 */ sw     $gp, 0x30($sp)
/* 00BC */ sw     $s1, 0x28($sp)
/* 00C0 */ sw     $s0, 0x24($sp)
/* 00C4 */ lw     $s1, 0xB8($s2)
/* 00C8 */ beqz   $a2, .LD4
/* 00CC */ addiu  $v0, $zero, 0x6
/* 00D0 */ addiu  $v0, $zero, 0x7
.LD4:
/* 00D4 */ lbu    $t6, 0x2B($a1)
/* 00D8 */ addiu  $t0, $zero, 0x1
/* 00DC */ addiu  $t1, $zero, 0x108
/* 00E0 */ andi   $t7, $t6, 0x20
/* 00E4 */ bnez   $t7, .LF4
/* 00E8 */ lui    $at, 0x41A0
/* 00EC */ ori    $t8, $v0, 0x8
/* 00F0 */ andi   $v0, $t8, 0xFF
.LF4:
/* 00F4 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 00F8 */ mtc1   $at, $f4
/* 00FC */ sw     $t0, 0x10($sp)
/* 0100 */ lw     $t2, 0x0($t2)
/* 0104 */ sw     $t1, 0x14($sp)
/* 0108 */ sw     $v0, 0x18($sp)
/* 010C */ swc1   $f4, 0x1C($sp)
/* 0110 */ lw     $t3, 0x0($t2)
/* 0114 */ or     $a0, $s2, $zero
/* 0118 */ or     $a2, $s1, $zero
/* 011C */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 0120 */ addiu  $a3, $zero, 0x3
/* 0124 */ jalr   $t9
/* 0128 */ nop
/* 012C */ lw     $gp, 0x30($sp)
/* 0130 */ sw     $zero, 0xBC($s2)
/* 0134 */ lw     $s0, 0x3F4($s1)
/* 0138 */ lw     $t9, GOT_bzero($gp)
/* 013C */ addiu  $a1, $zero, 0x20
/* 0140 */ or     $a0, $s0, $zero
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lbu    $t5, 0x1E($s0)
/* 0150 */ lw     $gp, 0x30($sp)
/* 0154 */ addiu  $t1, $zero, 0x5DC
/* 0158 */ ori    $t7, $t5, 0x8
/* 015C */ andi   $t8, $t7, 0xF
/* 0160 */ sb     $t7, 0x1E($s0)
/* 0164 */ ori    $t0, $t8, 0x50
/* 0168 */ sb     $t0, 0x1E($s0)
/* 016C */ sh     $t1, 0x1C($s0)
/* 0170 */ lwc1   $f6, 0x10($s2)
/* 0174 */ or     $a0, $s2, $zero
/* 0178 */ or     $a1, $zero, $zero
/* 017C */ swc1   $f6, 0x4($s0)
/* 0180 */ lw     $t9, GOT_objSetAnim($gp)
/* 0184 */ lui    $a2, 0x3F80
/* 0188 */ or     $a3, $zero, $zero
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x30($sp)
/* 0198 */ addiu  $t9, $zero, 0x3
/* 019C */ or     $a0, $s2, $zero
/* 01A0 */ lw     $at, GOT_ro($gp)
/* 01A4 */ lwc1   $f8, %lo(ro_0)($at)
/* 01A8 */ lui    $at, 0x100
/* 01AC */ swc1   $f8, 0x0($s0)
/* 01B0 */ lw     $t2, 0x0($s1)
/* 01B4 */ sh     $zero, 0x26C($s1)
/* 01B8 */ sh     $zero, 0x268($s1)
/* 01BC */ or     $t3, $t2, $at
/* 01C0 */ sw     $t3, 0x0($s1)
/* 01C4 */ sb     $t9, 0x348($s1)
/* 01C8 */ sh     $zero, 0x3B6($s1)
/* 01CC */ sb     $zero, 0x3B4($s1)
/* 01D0 */ sb     $zero, 0x25B($s1)
/* 01D4 */ lw     $t9, GOT_objHitsOn($gp)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x30($sp)
/* 01E4 */ lw     $ra, 0x34($sp)
/* 01E8 */ lw     $s0, 0x24($sp)
/* 01EC */ lw     $s1, 0x28($sp)
/* 01F0 */ lw     $s2, 0x2C($sp)
/* 01F4 */ jr     $ra
/* 01F8 */ addiu  $sp, $sp, 0x38

# contact callback: message 0x60004 with 1 (as SandGrabber and Tentacle send) and a sound
glabel Nurse_touchPlayer
/* 01FC */ lui    $gp, 0x0
/* 0200 */ ori    $gp, $gp, 0x0
/* 0204 */ nop
/* 0208 */ addiu  $sp, $sp, -0x38
/* 020C */ sw     $ra, 0x2C($sp)
/* 0210 */ sw     $gp, 0x28($sp)
/* 0214 */ sw     $a1, 0x3C($sp)
/* 0218 */ or     $a2, $a0, $zero
/* 021C */ lw     $t9, GOT_objSendMessage($gp)
/* 0220 */ lw     $t6, 0xB8($a2)
/* 0224 */ lui    $a1, 0x6
/* 0228 */ ori    $a1, $a1, 0x4
/* 022C */ sw     $a2, 0x38($sp)
/* 0230 */ lw     $a0, 0x3C($sp)
/* 0234 */ addiu  $a3, $zero, 0x1
/* 0238 */ jalr   $t9
/* 023C */ sw     $t6, 0x34($sp)
/* 0240 */ lw     $gp, 0x28($sp)
/* 0244 */ sw     $zero, 0x10($sp)
/* 0248 */ sw     $zero, 0x14($sp)
/* 024C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0250 */ sw     $zero, 0x18($sp)
/* 0254 */ lw     $a3, 0x34($sp)
/* 0258 */ lw     $t7, 0x0($t7)
/* 025C */ lw     $a0, 0x38($sp)
/* 0260 */ addiu  $a1, $zero, 0x9A6
/* 0264 */ lw     $t8, 0x0($t7)
/* 0268 */ addiu  $a2, $zero, 0x7F
/* 026C */ addiu  $a3, $a3, 0x3A8
/* 0270 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0274 */ jalr   $t9
/* 0278 */ nop
/* 027C */ lw     $gp, 0x28($sp)
/* 0280 */ lw     $ra, 0x2C($sp)
/* 0284 */ addiu  $sp, $sp, 0x38
/* 0288 */ jr     $ra
/* 028C */ nop

# export 1
glabel Nurse_control
/* 0290 */ lui    $gp, 0x0
/* 0294 */ ori    $gp, $gp, 0x0
/* 0298 */ nop
/* 029C */ addiu  $sp, $sp, -0x90
/* 02A0 */ sw     $s0, 0x2C($sp)
/* 02A4 */ or     $s0, $a0, $zero
/* 02A8 */ sw     $ra, 0x3C($sp)
/* 02AC */ sw     $gp, 0x38($sp)
/* 02B0 */ sw     $s2, 0x34($sp)
/* 02B4 */ sw     $s1, 0x30($sp)
/* 02B8 */ lw     $t7, GOT_data($gp)
/* 02BC */ addiu  $t6, $sp, 0x88
/* 02C0 */ addiu  $t7, $t7, %lo(data_1C)
/* 02C4 */ lw     $at, 0x0($t7)
/* 02C8 */ lw     $t1, 0x4($t7)
/* 02CC */ sw     $at, 0x0($t6)
/* 02D0 */ sw     $t1, 0x4($t6)
/* 02D4 */ lw     $s1, 0xB8($s0)
/* 02D8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 02DC */ lw     $v1, 0x4C($s0)
/* 02E0 */ lw     $s2, 0x3F4($s1)
/* 02E4 */ jalr   $t9
/* 02E8 */ sw     $v1, 0x84($sp)
/* 02EC */ sw     $v0, 0x74($sp)
/* 02F0 */ lw     $t2, 0xDC($s0)
/* 02F4 */ lw     $gp, 0x38($sp)
/* 02F8 */ lw     $v1, 0x84($sp)
/* 02FC */ bnel   $t2, $zero, .L974
/* 0300 */ lw     $ra, 0x3C($sp)
/* 0304 */ lw     $t3, 0xE0($s0)
/* 0308 */ bnez   $t3, .L35C
/* 030C */ nop
/* 0310 */ lwc1   $f4, 0x8($v1)
/* 0314 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0318 */ or     $a1, $s0, $zero
/* 031C */ swc1   $f4, 0xC($s0)
/* 0320 */ lwc1   $f6, 0xC($v1)
/* 0324 */ addiu  $a2, $zero, -0x1
/* 0328 */ swc1   $f6, 0x10($s0)
/* 032C */ lwc1   $f8, 0x10($v1)
/* 0330 */ swc1   $f8, 0x14($s0)
/* 0334 */ lw     $t4, 0x0($t4)
/* 0338 */ lb     $a0, 0x2E($v1)
/* 033C */ lw     $t5, 0x0($t4)
/* 0340 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x38($sp)
/* 0350 */ addiu  $t8, $zero, 0x1
/* 0354 */ b      .L970
/* 0358 */ sw     $t8, 0xE0($s0)
.L35C:
/* 035C */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 0360 */ sw     $v1, 0x84($sp)
/* 0364 */ or     $a0, $s0, $zero
/* 0368 */ lw     $t6, 0x0($t6)
/* 036C */ or     $a1, $s1, $zero
/* 0370 */ or     $a2, $zero, $zero
/* 0374 */ lw     $t7, 0x0($t6)
/* 0378 */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lw     $gp, 0x38($sp)
/* 0388 */ beqz   $v0, .L970
/* 038C */ lw     $v1, 0x84($sp)
/* 0390 */ lh     $t1, 0x26C($s1)
/* 0394 */ addiu  $at, $zero, 0x2
/* 0398 */ bnel   $t1, $at, .L53C
/* 039C */ lw     $t2, 0x1C($s2)
/* 03A0 */ lw     $t2, GOT_D_8008C950($gp)
/* 03A4 */ lhu    $v0, 0x1C($s2)
/* 03A8 */ lbu    $t2, 0x0($t2)
/* 03AC */ slt    $at, $t2, $v0
/* 03B0 */ bnel   $at, $zero, .L488
/* 03B4 */ mtc1   $v0, $f8
/* 03B8 */ lwc1   $f10, 0x8($v1)
/* 03BC */ addiu  $t5, $zero, 0xFF
/* 03C0 */ lui    $at, 0x100
/* 03C4 */ swc1   $f10, 0xC($s0)
/* 03C8 */ lwc1   $f16, 0xC($v1)
/* 03CC */ addiu  $t7, $zero, 0x3
/* 03D0 */ or     $a0, $s0, $zero
/* 03D4 */ swc1   $f16, 0x10($s0)
/* 03D8 */ lwc1   $f18, 0x10($v1)
/* 03DC */ swc1   $f18, 0x14($s0)
/* 03E0 */ lb     $t3, 0x2A($v1)
/* 03E4 */ sb     $t5, 0x36($s0)
/* 03E8 */ sll    $t4, $t3, 8
/* 03EC */ sh     $t4, 0x0($s0)
/* 03F0 */ lw     $t8, 0x0($s1)
/* 03F4 */ sh     $zero, 0x26C($s1)
/* 03F8 */ sh     $zero, 0x268($s1)
/* 03FC */ or     $t6, $t8, $at
/* 0400 */ sw     $t6, 0x0($s1)
/* 0404 */ sb     $t7, 0x348($s1)
/* 0408 */ lbu    $t1, 0x1E($s2)
/* 040C */ addiu  $t8, $zero, 0x5DC
/* 0410 */ lbu    $t6, 0x1F($s2)
/* 0414 */ ori    $t3, $t1, 0x8
/* 0418 */ andi   $t4, $t3, 0xF
/* 041C */ sb     $t3, 0x1E($s2)
/* 0420 */ ori    $t5, $t4, 0x50
/* 0424 */ sb     $t5, 0x1E($s2)
/* 0428 */ sh     $t8, 0x1C($s2)
/* 042C */ lwc1   $f4, 0x10($s0)
/* 0430 */ lw     $at, GOT_ro($gp)
/* 0434 */ andi   $t7, $t6, 0xFFDF
/* 0438 */ sb     $t7, 0x1F($s2)
/* 043C */ swc1   $f4, 0x4($s2)
/* 0440 */ lwc1   $f6, %lo(ro_4)($at)
/* 0444 */ swc1   $f6, 0x0($s2)
/* 0448 */ sh     $zero, 0x3B6($s1)
/* 044C */ sb     $zero, 0x3B4($s1)
/* 0450 */ lw     $t9, GOT_objHitsOn($gp)
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lw     $gp, 0x38($sp)
/* 0460 */ or     $a0, $s0, $zero
/* 0464 */ or     $a1, $zero, $zero
/* 0468 */ lw     $t9, GOT_objSetAnim($gp)
/* 046C */ lui    $a2, 0x3F80
/* 0470 */ or     $a3, $zero, $zero
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ b      .L538
/* 0480 */ lw     $gp, 0x38($sp)
/* 0484 */ mtc1   $v0, $f8
.L488:
/* 0488 */ lui    $at, 0x4F80
/* 048C */ bgez   $v0, .L4A0
/* 0490 */ cvt.s.w $f10, $f8
/* 0494 */ mtc1   $at, $f16
/* 0498 */ nop
/* 049C */ add.s  $f10, $f10, $f16
.L4A0:
/* 04A0 */ lw     $at, GOT_D_8008C958($gp)
/* 04A4 */ addiu  $t1, $zero, 0x1
/* 04A8 */ lwc1   $f18, 0x0($at)
/* 04AC */ lui    $at, 0x4F00
/* 04B0 */ sub.s  $f4, $f10, $f18
/* 04B4 */ cfc1   $t9, $31
/* 04B8 */ ctc1   $t1, $31
/* 04BC */ nop
/* 04C0 */ cvt.w.s $f6, $f4
/* 04C4 */ cfc1   $t1, $31
/* 04C8 */ nop
/* 04CC */ andi   $t1, $t1, 0x78
/* 04D0 */ beql   $t1, $zero, .L520
/* 04D4 */ mfc1   $t1, $f6
/* 04D8 */ mtc1   $at, $f6
/* 04DC */ addiu  $t1, $zero, 0x1
/* 04E0 */ sub.s  $f6, $f4, $f6
/* 04E4 */ ctc1   $t1, $31
/* 04E8 */ nop
/* 04EC */ cvt.w.s $f6, $f6
/* 04F0 */ cfc1   $t1, $31
/* 04F4 */ nop
/* 04F8 */ andi   $t1, $t1, 0x78
/* 04FC */ bnez   $t1, .L514
/* 0500 */ nop
/* 0504 */ mfc1   $t1, $f6
/* 0508 */ lui    $at, 0x8000
/* 050C */ b      .L52C
/* 0510 */ or     $t1, $t1, $at
.L514:
/* 0514 */ b      .L52C
/* 0518 */ addiu  $t1, $zero, -0x1
/* 051C */ mfc1   $t1, $f6
.L520:
/* 0520 */ nop
/* 0524 */ bltz   $t1, .L514
/* 0528 */ nop
.L52C:
/* 052C */ ctc1   $t9, $31
/* 0530 */ sh     $t1, 0x1C($s2)
/* 0534 */ nop
.L538:
/* 0538 */ lw     $t2, 0x1C($s2)
.L53C:
/* 053C */ or     $a0, $s0, $zero
/* 0540 */ sll    $t4, $t2, 27
/* 0544 */ bltz   $t4, .L574
/* 0548 */ nop
/* 054C */ lw     $t9, GOT_objAddContactCallback($gp)
/* 0550 */ lw     $a2, GOT_text($gp)
/* 0554 */ lw     $a1, 0x74($sp)
/* 0558 */ jalr   $t9
/* 055C */ addiu  $a2, $a2, %lo(Nurse_touchPlayer)
/* 0560 */ beqz   $v0, .L574
/* 0564 */ lw     $gp, 0x38($sp)
/* 0568 */ lbu    $t8, 0x1F($s2)
/* 056C */ ori    $t6, $t8, 0x10
/* 0570 */ sb     $t6, 0x1F($s2)
.L574:
/* 0574 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0578 */ lw     $a2, GOT_D_8008C958($gp)
/* 057C */ or     $a0, $s0, $zero
/* 0580 */ lw     $a1, 0x0($s2)
/* 0584 */ or     $a3, $zero, $zero
/* 0588 */ jalr   $t9
/* 058C */ lw     $a2, 0x0($a2)
/* 0590 */ lbu    $t2, 0x1E($s2)
/* 0594 */ sll    $t9, $v0, 2
/* 0598 */ andi   $t1, $t9, 0x4
/* 059C */ andi   $t3, $t2, 0xFFFB
/* 05A0 */ or     $t4, $t1, $t3
/* 05A4 */ lw     $gp, 0x38($sp)
/* 05A8 */ sb     $t4, 0x1E($s2)
/* 05AC */ lh     $t5, 0xA0($s0)
/* 05B0 */ bnel   $t5, $zero, .L610
/* 05B4 */ lw     $v0, 0x2C8($s1)
/* 05B8 */ lw     $t8, 0x1C($s2)
/* 05BC */ sll    $t7, $t8, 21
/* 05C0 */ bgezl  $t7, .L610
/* 05C4 */ lw     $v0, 0x2C8($s1)
/* 05C8 */ lh     $t9, 0x26C($s1)
/* 05CC */ bnel   $t9, $zero, .L610
/* 05D0 */ lw     $v0, 0x2C8($s1)
/* 05D4 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 05D8 */ sw     $zero, 0x10($sp)
/* 05DC */ sw     $zero, 0x14($sp)
/* 05E0 */ lw     $t2, 0x0($t2)
/* 05E4 */ sw     $zero, 0x18($sp)
/* 05E8 */ or     $a0, $s0, $zero
/* 05EC */ lw     $t1, 0x0($t2)
/* 05F0 */ addiu  $a1, $zero, 0x9A5
/* 05F4 */ addiu  $a2, $zero, 0x37
/* 05F8 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 05FC */ or     $a3, $zero, $zero
/* 0600 */ jalr   $t9
/* 0604 */ nop
/* 0608 */ lw     $gp, 0x38($sp)
/* 060C */ lw     $v0, 0x2C8($s1)
.L610:
/* 0610 */ beql   $v0, $zero, .L684
/* 0614 */ lbu    $t5, 0x3B0($s1)
/* 0618 */ lwc1   $f8, 0x18($v0)
/* 061C */ lwc1   $f16, 0x18($s0)
/* 0620 */ lw     $t9, GOT_sqrtf($gp)
/* 0624 */ sub.s  $f10, $f8, $f16
/* 0628 */ swc1   $f10, 0x68($sp)
/* 062C */ lw     $t3, 0x2C8($s1)
/* 0630 */ lwc1   $f4, 0x1C($s0)
/* 0634 */ lwc1   $f18, 0x1C($t3)
/* 0638 */ sub.s  $f6, $f18, $f4
/* 063C */ lwc1   $f18, 0x68($sp)
/* 0640 */ swc1   $f6, 0x6C($sp)
/* 0644 */ lw     $t4, 0x2C8($s1)
/* 0648 */ lwc1   $f16, 0x20($s0)
/* 064C */ mul.s  $f4, $f18, $f18
/* 0650 */ lwc1   $f8, 0x20($t4)
/* 0654 */ lwc1   $f6, 0x6C($sp)
/* 0658 */ sub.s  $f10, $f8, $f16
/* 065C */ mul.s  $f8, $f6, $f6
/* 0660 */ swc1   $f10, 0x70($sp)
/* 0664 */ lwc1   $f10, 0x70($sp)
/* 0668 */ mul.s  $f18, $f10, $f10
/* 066C */ add.s  $f16, $f4, $f8
/* 0670 */ jalr   $t9
/* 0674 */ add.s  $f12, $f18, $f16
/* 0678 */ lw     $gp, 0x38($sp)
/* 067C */ swc1   $f0, 0x2B8($s1)
/* 0680 */ lbu    $t5, 0x3B0($s1)
.L684:
/* 0684 */ addiu  $t6, $zero, -0x1
/* 0688 */ andi   $t8, $t5, 0x20
/* 068C */ bnez   $t8, .L6D4
/* 0690 */ nop
/* 0694 */ sw     $t6, 0x10($sp)
/* 0698 */ lh     $t7, 0x3A6($s1)
/* 069C */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 06A0 */ or     $a0, $s0, $zero
/* 06A4 */ sw     $t7, 0x14($sp)
/* 06A8 */ lh     $t2, 0x3A4($s1)
/* 06AC */ lw     $t1, 0x0($t1)
/* 06B0 */ or     $a1, $s1, $zero
/* 06B4 */ sw     $t2, 0x18($sp)
/* 06B8 */ lw     $t9, 0x0($t1)
/* 06BC */ addiu  $a2, $s1, 0x3B2
/* 06C0 */ addiu  $a3, $zero, -0x1
/* 06C4 */ lw     $t9, 0x3C($t9)  # gDLL_baddiecontrol[14]
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $gp, 0x38($sp)
.L6D4:
/* 06D4 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 06D8 */ lh     $a3, 0x39E($s1)
/* 06DC */ addiu  $a2, $s1, 0x34C
/* 06E0 */ lw     $t3, 0x0($t3)
/* 06E4 */ sw     $a2, 0x40($sp)
/* 06E8 */ sw     $zero, 0x1C($sp)
/* 06EC */ sw     $zero, 0x18($sp)
/* 06F0 */ sw     $zero, 0x14($sp)
/* 06F4 */ sw     $zero, 0x10($sp)
/* 06F8 */ lw     $t4, 0x0($t3)
/* 06FC */ or     $a0, $s0, $zero
/* 0700 */ or     $a1, $s1, $zero
/* 0704 */ lw     $t9, 0x54($t4)  # gDLL_baddiecontrol[20]
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lb     $t5, 0x348($s1)
/* 0714 */ lw     $gp, 0x38($sp)
/* 0718 */ lw     $a2, 0x40($sp)
/* 071C */ blez   $t5, .L894
/* 0720 */ addiu  $t6, $s1, 0x3A8
/* 0724 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0728 */ lh     $a3, 0x39E($s1)
/* 072C */ lw     $t8, GOT_data($gp)
/* 0730 */ lw     $t2, 0x0($t2)
/* 0734 */ addiu  $t7, $sp, 0x50
/* 0738 */ addiu  $t8, $t8, %lo(data_0)
/* 073C */ sw     $t8, 0x14($sp)
/* 0740 */ sw     $t7, 0x20($sp)
/* 0744 */ sw     $t6, 0x1C($sp)
/* 0748 */ sw     $zero, 0x18($sp)
/* 074C */ sw     $zero, 0x10($sp)
/* 0750 */ lw     $t1, 0x0($t2)
/* 0754 */ or     $a0, $s0, $zero
/* 0758 */ or     $a1, $s1, $zero
/* 075C */ lw     $t9, 0x50($t1)  # gDLL_baddiecontrol[19]
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ beqz   $v0, .L8E4
/* 076C */ lw     $gp, 0x38($sp)
/* 0770 */ lw     $t3, 0x74($sp)
/* 0774 */ lw     $a0, 0xC8($t3)
/* 0778 */ lw     $t4, 0x68($a0)
/* 077C */ lw     $t5, 0x0($t4)
/* 0780 */ lw     $t9, 0x50($t5)
/* 0784 */ jalr   $t9
/* 0788 */ nop
/* 078C */ slti   $at, $v0, 0x4
/* 0790 */ lw     $gp, 0x38($sp)
/* 0794 */ bnez   $at, .L7A0
/* 0798 */ or     $v1, $v0, $zero
/* 079C */ addiu  $v1, $zero, 0x3
.L7A0:
/* 07A0 */ sll    $t8, $v1, 1
/* 07A4 */ addiu  $t6, $sp, 0x88
/* 07A8 */ addu   $s2, $t8, $t6
/* 07AC */ lh     $t7, 0x0($s2)
/* 07B0 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 07B4 */ addiu  $t2, $zero, -0x1
/* 07B8 */ mtc1   $t7, $f6
/* 07BC */ lw     $t1, 0x0($t1)
/* 07C0 */ sw     $t2, 0x10($sp)
/* 07C4 */ cvt.s.w $f4, $f6
/* 07C8 */ sw     $zero, 0x14($sp)
/* 07CC */ lui    $a3, 0x20
/* 07D0 */ ori    $a3, $a3, 0x1
/* 07D4 */ or     $a0, $s0, $zero
/* 07D8 */ addiu  $a1, $zero, 0x323
/* 07DC */ swc1   $f4, 0x58($sp)
/* 07E0 */ lw     $t3, 0x0($t1)
/* 07E4 */ addiu  $a2, $sp, 0x50
/* 07E8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 07EC */ jalr   $t9
/* 07F0 */ nop
/* 07F4 */ lwc1   $f8, 0x5C($sp)
/* 07F8 */ lwc1   $f10, 0xC($s0)
/* 07FC */ lwc1   $f16, 0x60($sp)
/* 0800 */ lw     $gp, 0x38($sp)
/* 0804 */ sub.s  $f18, $f8, $f10
/* 0808 */ lwc1   $f8, 0x64($sp)
/* 080C */ addiu  $t0, $zero, 0x3
/* 0810 */ swc1   $f18, 0x5C($sp)
/* 0814 */ lwc1   $f6, 0x10($s0)
/* 0818 */ sub.s  $f4, $f16, $f6
/* 081C */ swc1   $f4, 0x60($sp)
/* 0820 */ lwc1   $f10, 0x14($s0)
/* 0824 */ sub.s  $f18, $f8, $f10
/* 0828 */ swc1   $f18, 0x64($sp)
/* 082C */ lh     $t4, 0x0($s2)
/* 0830 */ mtc1   $t4, $f16
/* 0834 */ nop
/* 0838 */ cvt.s.w $f6, $f16
/* 083C */ swc1   $f6, 0x58($sp)
.L840:
/* 0840 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 0844 */ addiu  $t5, $zero, -0x1
/* 0848 */ sw     $t5, 0x10($sp)
/* 084C */ lw     $t8, 0x0($t8)
/* 0850 */ sw     $zero, 0x14($sp)
/* 0854 */ sw     $t0, 0x4C($sp)
/* 0858 */ lw     $t6, 0x0($t8)
/* 085C */ or     $a0, $s0, $zero
/* 0860 */ addiu  $a1, $zero, 0x324
/* 0864 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0868 */ addiu  $a2, $sp, 0x50
/* 086C */ addiu  $a3, $zero, 0x2
/* 0870 */ jalr   $t9
/* 0874 */ nop
/* 0878 */ lw     $t0, 0x4C($sp)
/* 087C */ lw     $gp, 0x38($sp)
/* 0880 */ or     $v1, $t0, $zero
/* 0884 */ bnez   $t0, .L840
/* 0888 */ addiu  $t0, $t0, -0x1
/* 088C */ b      .L8E4
/* 0890 */ nop
.L894:
/* 0894 */ lh     $v0, 0x26C($s1)
/* 0898 */ addiu  $at, $zero, 0x2
/* 089C */ beq    $v0, $at, .L8E4
/* 08A0 */ addiu  $at, $zero, 0x1
/* 08A4 */ beq    $v0, $at, .L8E4
/* 08A8 */ nop
/* 08AC */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 08B0 */ or     $a0, $s0, $zero
/* 08B4 */ or     $a1, $s1, $zero
/* 08B8 */ lw     $t7, 0x0($t7)
/* 08BC */ addiu  $a2, $zero, 0x1
/* 08C0 */ lw     $t2, 0x0($t7)
/* 08C4 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lbu    $t3, 0x1E($s2)
/* 08D4 */ lw     $gp, 0x38($sp)
/* 08D8 */ ori    $t4, $t3, 0x8
/* 08DC */ sb     $t4, 0x1E($s2)
/* 08E0 */ sw     $zero, 0x2C8($s1)
.L8E4:
/* 08E4 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 08E8 */ or     $a0, $s0, $zero
/* 08EC */ or     $a1, $s1, $zero
/* 08F0 */ lw     $t5, 0x0($t5)
/* 08F4 */ addiu  $a2, $zero, 0x0
/* 08F8 */ addiu  $a3, $zero, -0x1
/* 08FC */ lw     $t8, 0x0($t5)
/* 0900 */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 0904 */ jalr   $t9
/* 0908 */ nop
/* 090C */ lw     $gp, 0x38($sp)
/* 0910 */ lw     $t6, 0xC0($s0)
/* 0914 */ or     $a0, $s0, $zero
/* 0918 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 091C */ lw     $t7, GOT_bss($gp)
/* 0920 */ lw     $t2, GOT_bss($gp)
/* 0924 */ sw     $t6, 0x3AC($s1)
/* 0928 */ sw     $zero, 0xC0($s0)
/* 092C */ lw     $t1, 0x0($t1)
/* 0930 */ lw     $at, GOT_D_8008C958($gp)
/* 0934 */ addiu  $t7, $t7, %lo(bss_0)
/* 0938 */ addiu  $t2, $t2, %lo(bss_C)
/* 093C */ sw     $t2, 0x14($sp)
/* 0940 */ sw     $t7, 0x10($sp)
/* 0944 */ lw     $t3, 0x0($t1)
/* 0948 */ lwc1   $f0, 0x0($at)
/* 094C */ or     $a1, $s1, $zero
/* 0950 */ lw     $t9, 0x8($t3)  # gDLL_objfsa[1]
/* 0954 */ mfc1   $a2, $f0
/* 0958 */ mfc1   $a3, $f0
/* 095C */ jalr   $t9
/* 0960 */ nop
/* 0964 */ lw     $t4, 0x3AC($s1)
/* 0968 */ lw     $gp, 0x38($sp)
/* 096C */ sw     $t4, 0xC0($s0)
.L970:
/* 0970 */ lw     $ra, 0x3C($sp)
.L974:
/* 0974 */ lw     $s0, 0x2C($sp)
/* 0978 */ lw     $s1, 0x30($sp)
/* 097C */ lw     $s2, 0x34($sp)
/* 0980 */ jr     $ra
/* 0984 */ addiu  $sp, $sp, 0x90

# export 2
glabel Nurse_update
/* 0988 */ sw     $a0, 0x0($sp)
/* 098C */ jr     $ra
/* 0990 */ nop

# export 3
glabel Nurse_print
/* 0994 */ lui    $gp, 0x0
/* 0998 */ ori    $gp, $gp, 0x0
/* 099C */ nop
/* 09A0 */ addiu  $sp, $sp, -0x28
/* 09A4 */ sw     $ra, 0x24($sp)
/* 09A8 */ sw     $gp, 0x20($sp)
/* 09AC */ lb     $t6, 0x3F($sp)
/* 09B0 */ beql   $t6, $zero, .L9E8
/* 09B4 */ lw     $ra, 0x24($sp)
/* 09B8 */ lw     $t7, 0xDC($a0)
/* 09BC */ lw     $t8, 0x38($sp)
/* 09C0 */ lui    $at, 0x3F80
/* 09C4 */ bnel   $t7, $zero, .L9E8
/* 09C8 */ lw     $ra, 0x24($sp)
/* 09CC */ lw     $t9, GOT_objDrawModel($gp)
/* 09D0 */ mtc1   $at, $f18
/* 09D4 */ sw     $t8, 0x10($sp)
/* 09D8 */ jalr   $t9
/* 09DC */ swc1   $f18, 0x14($sp)
/* 09E0 */ lw     $gp, 0x20($sp)
/* 09E4 */ lw     $ra, 0x24($sp)
.L9E8:
/* 09E8 */ addiu  $sp, $sp, 0x28
/* 09EC */ jr     $ra
/* 09F0 */ nop

# export 4
glabel Nurse_free
/* 09F4 */ lui    $gp, 0x0
/* 09F8 */ ori    $gp, $gp, 0x0
/* 09FC */ nop
/* 0A00 */ addiu  $sp, $sp, -0x28
/* 0A04 */ sw     $ra, 0x1C($sp)
/* 0A08 */ sw     $gp, 0x18($sp)
/* 0A0C */ sw     $a1, 0x2C($sp)
/* 0A10 */ or     $a3, $a0, $zero
/* 0A14 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0A18 */ lw     $t6, 0xB8($a3)
/* 0A1C */ sw     $a3, 0x28($sp)
/* 0A20 */ or     $a0, $a3, $zero
/* 0A24 */ addiu  $a1, $zero, 0x4
/* 0A28 */ jalr   $t9
/* 0A2C */ sw     $t6, 0x24($sp)
/* 0A30 */ lw     $a3, 0x28($sp)
/* 0A34 */ lw     $gp, 0x18($sp)
/* 0A38 */ lw     $a0, 0xC8($a3)
/* 0A3C */ beqz   $a0, .LA60
/* 0A40 */ nop
/* 0A44 */ lw     $t9, GOT_objDelete($gp)
/* 0A48 */ sw     $a3, 0x28($sp)
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $a3, 0x28($sp)
/* 0A58 */ lw     $gp, 0x18($sp)
/* 0A5C */ sw     $zero, 0xC8($a3)
.LA60:
/* 0A60 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0A64 */ or     $a0, $a3, $zero
/* 0A68 */ lw     $a1, 0x24($sp)
/* 0A6C */ lw     $t7, 0x0($t7)
/* 0A70 */ addiu  $a2, $zero, 0x20
/* 0A74 */ lw     $t8, 0x0($t7)
/* 0A78 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ lw     $gp, 0x18($sp)
/* 0A88 */ lw     $ra, 0x1C($sp)
/* 0A8C */ addiu  $sp, $sp, 0x28
/* 0A90 */ jr     $ra
/* 0A94 */ nop

# export 5
glabel Nurse_getModelFlags
/* 0A98 */ sw     $a0, 0x0($sp)
/* 0A9C */ addiu  $v0, $zero, 0x9
/* 0AA0 */ jr     $ra
/* 0AA4 */ nop

# export 6
glabel Nurse_getStateSize
/* 0AA8 */ sw     $a0, 0x0($sp)
/* 0AAC */ sw     $a1, 0x4($sp)
/* 0AB0 */ addiu  $v0, $zero, 0x41C
/* 0AB4 */ jr     $ra
/* 0AB8 */ nop

# movement 0: flies round the player, now and then right at him, turned to him
glabel Nurse_stateFly
/* 0ABC */ lui    $gp, 0x0
/* 0AC0 */ ori    $gp, $gp, 0x0
/* 0AC4 */ nop
/* 0AC8 */ addiu  $sp, $sp, -0x98
/* 0ACC */ sw     $s6, 0x54($sp)
/* 0AD0 */ sw     $s0, 0x3C($sp)
/* 0AD4 */ or     $s0, $a0, $zero
/* 0AD8 */ or     $s6, $a1, $zero
/* 0ADC */ sw     $ra, 0x5C($sp)
/* 0AE0 */ sw     $gp, 0x58($sp)
/* 0AE4 */ sw     $s5, 0x50($sp)
/* 0AE8 */ sw     $s4, 0x4C($sp)
/* 0AEC */ sw     $s3, 0x48($sp)
/* 0AF0 */ sw     $s2, 0x44($sp)
/* 0AF4 */ sw     $s1, 0x40($sp)
/* 0AF8 */ sdc1   $f28, 0x30($sp)
/* 0AFC */ sdc1   $f26, 0x28($sp)
/* 0B00 */ sdc1   $f24, 0x20($sp)
/* 0B04 */ sdc1   $f22, 0x18($sp)
/* 0B08 */ sdc1   $f20, 0x10($sp)
/* 0B0C */ sw     $a2, 0xA0($sp)
/* 0B10 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0B14 */ lw     $v0, 0xB8($s0)
/* 0B18 */ jalr   $t9
/* 0B1C */ lw     $s1, 0x3F4($v0)
/* 0B20 */ lw     $gp, 0x58($sp)
/* 0B24 */ lw     $t6, 0x1C($s1)
/* 0B28 */ or     $s4, $v0, $zero
/* 0B2C */ lw     $s5, GOT_D_8008C950($gp)
/* 0B30 */ sll    $t8, $t6, 20
/* 0B34 */ bgez   $t8, .LB48
/* 0B38 */ lbu    $s5, 0x0($s5)
/* 0B3C */ lbu    $t9, 0x1E($s1)
/* 0B40 */ andi   $t0, $t9, 0xFFF7
/* 0B44 */ sb     $t0, 0x1E($s1)
.LB48:
/* 0B48 */ or     $s2, $s5, $zero
/* 0B4C */ beqz   $s5, .LF74
/* 0B50 */ addiu  $s5, $s5, -0x1
/* 0B54 */ lui    $at, 0x4248
/* 0B58 */ mtc1   $at, $f28
/* 0B5C */ lw     $at, GOT_ro($gp)
/* 0B60 */ lwc1   $f26, %lo(ro_8)($at)
/* 0B64 */ lw     $at, GOT_ro($gp)
/* 0B68 */ lwc1   $f24, %lo(ro_C)($at)
/* 0B6C */ lui    $at, 0xC040
/* 0B70 */ mtc1   $at, $f22
/* 0B74 */ lui    $at, 0x4040
/* 0B78 */ mtc1   $at, $f20
/* 0B7C */ nop
.LB80:
/* 0B80 */ lhu    $t1, 0x1E($s1)
/* 0B84 */ addiu  $at, $zero, 0x1
/* 0B88 */ or     $a0, $s0, $zero
/* 0B8C */ srl    $t2, $t1, 12
/* 0B90 */ bnel   $t2, $at, .LC64
/* 0B94 */ lhu    $v0, 0x1A($s1)
/* 0B98 */ lw     $at, GOT_ro($gp)
/* 0B9C */ lw     $t9, GOT_objFindNearestById($gp)
/* 0BA0 */ addiu  $a1, $zero, 0x4D9
/* 0BA4 */ lwc1   $f4, %lo(ro_10)($at)
/* 0BA8 */ addiu  $a2, $sp, 0x78
/* 0BAC */ jalr   $t9
/* 0BB0 */ swc1   $f4, 0x78($sp)
/* 0BB4 */ lw     $gp, 0x58($sp)
/* 0BB8 */ lwc1   $f6, 0xC($s0)
/* 0BBC */ lwc1   $f8, 0xC($v0)
/* 0BC0 */ lw     $t9, GOT_arctan2Table($gp)
/* 0BC4 */ lwc1   $f10, 0x14($s0)
/* 0BC8 */ lwc1   $f16, 0x14($v0)
/* 0BCC */ sub.s  $f12, $f6, $f8
/* 0BD0 */ jalr   $t9
/* 0BD4 */ sub.s  $f14, $f10, $f16
/* 0BD8 */ lw     $gp, 0x58($sp)
/* 0BDC */ sll    $s3, $v0, 16
/* 0BE0 */ sll    $a0, $v0, 16
/* 0BE4 */ lw     $t9, GOT_sinTable($gp)
/* 0BE8 */ sra    $t3, $s3, 16
/* 0BEC */ sra    $t4, $a0, 16
/* 0BF0 */ or     $s3, $t3, $zero
/* 0BF4 */ jalr   $t9
/* 0BF8 */ or     $a0, $t4, $zero
/* 0BFC */ mul.s  $f18, $f0, $f28
/* 0C00 */ lwc1   $f4, 0xC($s4)
/* 0C04 */ lw     $gp, 0x58($sp)
/* 0C08 */ addiu  $a0, $zero, 0x1
/* 0C0C */ addiu  $a1, $zero, 0xF
/* 0C10 */ add.s  $f6, $f18, $f4
/* 0C14 */ swc1   $f6, 0x8($s1)
/* 0C18 */ lw     $t9, GOT_mathRnd($gp)
/* 0C1C */ jalr   $t9
/* 0C20 */ nop
/* 0C24 */ mtc1   $v0, $f8
/* 0C28 */ lwc1   $f16, 0x10($s4)
/* 0C2C */ lw     $gp, 0x58($sp)
/* 0C30 */ cvt.s.w $f10, $f8
/* 0C34 */ or     $a0, $s3, $zero
/* 0C38 */ add.s  $f18, $f10, $f16
/* 0C3C */ swc1   $f18, 0xC($s1)
/* 0C40 */ lw     $t9, GOT_func_800162F4($gp)
/* 0C44 */ jalr   $t9
/* 0C48 */ nop
/* 0C4C */ mul.s  $f4, $f0, $f28
/* 0C50 */ lwc1   $f6, 0x14($s4)
/* 0C54 */ lw     $gp, 0x58($sp)
/* 0C58 */ add.s  $f8, $f4, $f6
/* 0C5C */ swc1   $f8, 0x10($s1)
/* 0C60 */ lhu    $v0, 0x1A($s1)
.LC64:
/* 0C64 */ beqz   $v0, .LC74
/* 0C68 */ addiu  $t5, $v0, -0x1
/* 0C6C */ b      .LE00
/* 0C70 */ sh     $t5, 0x1A($s1)
.LC74:
/* 0C74 */ lhu    $v0, 0x1E($s1)
/* 0C78 */ srl    $t6, $v0, 12
/* 0C7C */ bnez   $t6, .LCBC
/* 0C80 */ or     $v0, $t6, $zero
/* 0C84 */ lw     $t9, GOT_mathRnd($gp)
/* 0C88 */ addiu  $a0, $zero, 0x5
/* 0C8C */ addiu  $a1, $zero, 0x7
/* 0C90 */ jalr   $t9
/* 0C94 */ nop
/* 0C98 */ lbu    $t0, 0x1E($s1)
/* 0C9C */ sll    $t9, $v0, 4
/* 0CA0 */ lw     $gp, 0x58($sp)
/* 0CA4 */ andi   $t1, $t0, 0xFF0F
/* 0CA8 */ or     $t2, $t9, $t1
/* 0CAC */ addiu  $t3, $zero, 0x1E
/* 0CB0 */ sb     $t2, 0x1E($s1)
/* 0CB4 */ b      .LE00
/* 0CB8 */ sh     $t3, 0x1A($s1)
.LCBC:
/* 0CBC */ lbu    $t7, 0x1E($s1)
/* 0CC0 */ addiu  $t4, $v0, -0x1
/* 0CC4 */ sll    $t6, $t4, 4
/* 0CC8 */ andi   $t8, $t7, 0xFF0F
/* 0CCC */ or     $t0, $t6, $t8
/* 0CD0 */ sb     $t0, 0x1E($s1)
/* 0CD4 */ lw     $t9, GOT_mathRnd($gp)
/* 0CD8 */ addiu  $a0, $zero, 0x24
/* 0CDC */ addiu  $a1, $zero, 0x60
/* 0CE0 */ jalr   $t9
/* 0CE4 */ nop
/* 0CE8 */ lhu    $t9, 0x1E($s1)
/* 0CEC */ lw     $gp, 0x58($sp)
/* 0CF0 */ sh     $v0, 0x1A($s1)
/* 0CF4 */ srl    $t1, $t9, 12
/* 0CF8 */ bnez   $t1, .LD1C
/* 0CFC */ nop
/* 0D00 */ lwc1   $f10, 0xC($s4)
/* 0D04 */ swc1   $f10, 0x8($s1)
/* 0D08 */ lwc1   $f16, 0x10($s4)
/* 0D0C */ swc1   $f16, 0xC($s1)
/* 0D10 */ lwc1   $f18, 0x14($s4)
/* 0D14 */ b      .LE00
/* 0D18 */ swc1   $f18, 0x10($s1)
.LD1C:
/* 0D1C */ lw     $t9, GOT_arctan2Table($gp)
/* 0D20 */ lwc1   $f4, 0xC($s0)
/* 0D24 */ lwc1   $f6, 0xC($s4)
/* 0D28 */ lwc1   $f8, 0x14($s0)
/* 0D2C */ lwc1   $f10, 0x14($s4)
/* 0D30 */ sub.s  $f12, $f4, $f6
/* 0D34 */ jalr   $t9
/* 0D38 */ sub.s  $f14, $f8, $f10
/* 0D3C */ lw     $gp, 0x58($sp)
/* 0D40 */ or     $s2, $v0, $zero
/* 0D44 */ addiu  $a0, $zero, -0x4000
/* 0D48 */ lw     $t9, GOT_mathRnd($gp)
/* 0D4C */ addiu  $a1, $zero, 0x4000
/* 0D50 */ jalr   $t9
/* 0D54 */ nop
/* 0D58 */ lw     $gp, 0x58($sp)
/* 0D5C */ addu   $s3, $v0, $s2
/* 0D60 */ sll    $t2, $s3, 16
/* 0D64 */ lw     $t9, GOT_mathRnd($gp)
/* 0D68 */ sra    $s3, $t2, 16
/* 0D6C */ addiu  $a0, $zero, 0x23
/* 0D70 */ jalr   $t9
/* 0D74 */ addiu  $a1, $zero, 0x32
/* 0D78 */ mtc1   $v0, $f16
/* 0D7C */ lw     $gp, 0x58($sp)
/* 0D80 */ or     $a0, $s3, $zero
/* 0D84 */ cvt.s.w $f18, $f16
/* 0D88 */ lw     $t9, GOT_sinTable($gp)
/* 0D8C */ jalr   $t9
/* 0D90 */ swc1   $f18, 0x78($sp)
/* 0D94 */ lwc1   $f4, 0x78($sp)
/* 0D98 */ lwc1   $f8, 0xC($s4)
/* 0D9C */ lw     $gp, 0x58($sp)
/* 0DA0 */ mul.s  $f6, $f0, $f4
/* 0DA4 */ addiu  $a0, $zero, 0x1
/* 0DA8 */ addiu  $a1, $zero, 0xF
/* 0DAC */ add.s  $f10, $f6, $f8
/* 0DB0 */ swc1   $f10, 0x8($s1)
/* 0DB4 */ lw     $t9, GOT_mathRnd($gp)
/* 0DB8 */ jalr   $t9
/* 0DBC */ nop
/* 0DC0 */ mtc1   $v0, $f16
/* 0DC4 */ lwc1   $f4, 0x10($s4)
/* 0DC8 */ lw     $gp, 0x58($sp)
/* 0DCC */ cvt.s.w $f18, $f16
/* 0DD0 */ or     $a0, $s3, $zero
/* 0DD4 */ add.s  $f6, $f18, $f4
/* 0DD8 */ swc1   $f6, 0xC($s1)
/* 0DDC */ lw     $t9, GOT_func_800162F4($gp)
/* 0DE0 */ jalr   $t9
/* 0DE4 */ nop
/* 0DE8 */ lwc1   $f8, 0x78($sp)
/* 0DEC */ lwc1   $f16, 0x14($s4)
/* 0DF0 */ lw     $gp, 0x58($sp)
/* 0DF4 */ mul.s  $f10, $f0, $f8
/* 0DF8 */ add.s  $f18, $f10, $f16
/* 0DFC */ swc1   $f18, 0x10($s1)
.LE00:
/* 0E00 */ lwc1   $f14, 0xC($s1)
/* 0E04 */ lwc1   $f0, 0x4($s1)
/* 0E08 */ c.lt.s $f14, $f0
/* 0E0C */ nop
/* 0E10 */ bc1fl  .LE24
/* 0E14 */ lwc1   $f4, 0x8($s1)
/* 0E18 */ swc1   $f0, 0xC($s1)
/* 0E1C */ lwc1   $f14, 0xC($s1)
/* 0E20 */ lwc1   $f4, 0x8($s1)
.LE24:
/* 0E24 */ lwc1   $f6, 0xC($s0)
/* 0E28 */ sub.s  $f8, $f4, $f6
/* 0E2C */ mul.s  $f12, $f8, $f24
/* 0E30 */ c.lt.s $f20, $f12
/* 0E34 */ nop
/* 0E38 */ bc1fl  .LE4C
/* 0E3C */ c.lt.s $f12, $f22
/* 0E40 */ b      .LE5C
/* 0E44 */ mov.s  $f12, $f20
/* 0E48 */ c.lt.s $f12, $f22
.LE4C:
/* 0E4C */ nop
/* 0E50 */ bc1fl  .LE60
/* 0E54 */ lwc1   $f10, 0x10($s0)
/* 0E58 */ mov.s  $f12, $f22
.LE5C:
/* 0E5C */ lwc1   $f10, 0x10($s0)
.LE60:
/* 0E60 */ sub.s  $f16, $f14, $f10
/* 0E64 */ mul.s  $f2, $f16, $f24
/* 0E68 */ c.lt.s $f20, $f2
/* 0E6C */ nop
/* 0E70 */ bc1fl  .LE84
/* 0E74 */ c.lt.s $f2, $f22
/* 0E78 */ b      .LE94
/* 0E7C */ mov.s  $f2, $f20
/* 0E80 */ c.lt.s $f2, $f22
.LE84:
/* 0E84 */ nop
/* 0E88 */ bc1fl  .LE98
/* 0E8C */ lwc1   $f18, 0x10($s1)
/* 0E90 */ mov.s  $f2, $f22
.LE94:
/* 0E94 */ lwc1   $f18, 0x10($s1)
.LE98:
/* 0E98 */ lwc1   $f4, 0x14($s0)
/* 0E9C */ sub.s  $f6, $f18, $f4
/* 0EA0 */ mul.s  $f0, $f6, $f24
/* 0EA4 */ c.lt.s $f20, $f0
/* 0EA8 */ nop
/* 0EAC */ bc1fl  .LEC0
/* 0EB0 */ c.lt.s $f0, $f22
/* 0EB4 */ b      .LED0
/* 0EB8 */ mov.s  $f0, $f20
/* 0EBC */ c.lt.s $f0, $f22
.LEC0:
/* 0EC0 */ nop
/* 0EC4 */ bc1fl  .LED4
/* 0EC8 */ lwc1   $f8, 0x24($s0)
/* 0ECC */ mov.s  $f0, $f22
.LED0:
/* 0ED0 */ lwc1   $f8, 0x24($s0)
.LED4:
/* 0ED4 */ lwc1   $f16, 0x28($s0)
/* 0ED8 */ lwc1   $f4, 0x2C($s0)
/* 0EDC */ add.s  $f10, $f8, $f12
/* 0EE0 */ or     $s2, $s5, $zero
/* 0EE4 */ add.s  $f18, $f16, $f2
/* 0EE8 */ swc1   $f10, 0x24($s0)
/* 0EEC */ lwc1   $f8, 0x24($s0)
/* 0EF0 */ add.s  $f6, $f4, $f0
/* 0EF4 */ swc1   $f18, 0x28($s0)
/* 0EF8 */ mul.s  $f10, $f8, $f26
/* 0EFC */ lwc1   $f16, 0x28($s0)
/* 0F00 */ swc1   $f6, 0x2C($s0)
/* 0F04 */ lwc1   $f4, 0x2C($s0)
/* 0F08 */ mul.s  $f18, $f16, $f26
/* 0F0C */ nop
/* 0F10 */ mul.s  $f6, $f4, $f26
/* 0F14 */ swc1   $f10, 0x24($s0)
/* 0F18 */ swc1   $f18, 0x28($s0)
/* 0F1C */ swc1   $f6, 0x2C($s0)
/* 0F20 */ lw     $t4, 0x0($s6)
/* 0F24 */ ori    $t5, $t4, 0x4000
/* 0F28 */ sw     $t5, 0x0($s6)
/* 0F2C */ lwc1   $f8, 0xC($s0)
/* 0F30 */ lwc1   $f10, 0x24($s0)
/* 0F34 */ lwc1   $f18, 0x10($s0)
/* 0F38 */ lwc1   $f4, 0x28($s0)
/* 0F3C */ add.s  $f16, $f8, $f10
/* 0F40 */ lwc1   $f10, 0x2C($s0)
/* 0F44 */ lwc1   $f8, 0x14($s0)
/* 0F48 */ lh     $v0, 0x2($s0)
/* 0F4C */ swc1   $f16, 0xC($s0)
/* 0F50 */ add.s  $f6, $f18, $f4
/* 0F54 */ sra    $t7, $v0, 2
/* 0F58 */ subu   $t6, $v0, $t7
/* 0F5C */ add.s  $f16, $f8, $f10
/* 0F60 */ sh     $t6, 0x2($s0)
/* 0F64 */ swc1   $f6, 0x10($s0)
/* 0F68 */ swc1   $f16, 0x14($s0)
/* 0F6C */ bnez   $s5, .LB80
/* 0F70 */ addiu  $s5, $s5, -0x1
.LF74:
/* 0F74 */ lw     $t9, GOT_arctan2Table($gp)
/* 0F78 */ lwc1   $f18, 0xC($s4)
/* 0F7C */ lwc1   $f4, 0xC($s0)
/* 0F80 */ lwc1   $f6, 0x14($s4)
/* 0F84 */ lwc1   $f8, 0x14($s0)
/* 0F88 */ sub.s  $f12, $f18, $f4
/* 0F8C */ jalr   $t9
/* 0F90 */ sub.s  $f14, $f6, $f8
/* 0F94 */ lw     $gp, 0x58($sp)
/* 0F98 */ sh     $v0, 0x0($s0)
/* 0F9C */ or     $v0, $zero, $zero
/* 0FA0 */ lw     $ra, 0x5C($sp)
/* 0FA4 */ ldc1   $f20, 0x10($sp)
/* 0FA8 */ ldc1   $f22, 0x18($sp)
/* 0FAC */ ldc1   $f24, 0x20($sp)
/* 0FB0 */ ldc1   $f26, 0x28($sp)
/* 0FB4 */ ldc1   $f28, 0x30($sp)
/* 0FB8 */ lw     $s0, 0x3C($sp)
/* 0FBC */ lw     $s1, 0x40($sp)
/* 0FC0 */ lw     $s2, 0x44($sp)
/* 0FC4 */ lw     $s3, 0x48($sp)
/* 0FC8 */ lw     $s4, 0x4C($sp)
/* 0FCC */ lw     $s5, 0x50($sp)
/* 0FD0 */ lw     $s6, 0x54($sp)
/* 0FD4 */ jr     $ra
/* 0FD8 */ addiu  $sp, $sp, 0x98

# falls to the start height, slows down and fades out
glabel Nurse_fall
/* 0FDC */ lui    $gp, 0x0
/* 0FE0 */ ori    $gp, $gp, 0x0
/* 0FE4 */ nop
/* 0FE8 */ addiu  $sp, $sp, -0x20
/* 0FEC */ lw     $at, GOT_ro($gp)
/* 0FF0 */ sw     $ra, 0x1C($sp)
/* 0FF4 */ sw     $gp, 0x18($sp)
/* 0FF8 */ sw     $a1, 0x24($sp)
/* 0FFC */ sw     $a2, 0x28($sp)
/* 1000 */ lwc1   $f0, %lo(ro_14)($at)
/* 1004 */ lui    $at, 0x4000
/* 1008 */ mtc1   $at, $f6
/* 100C */ lwc1   $f4, 0x28($a0)
/* 1010 */ lwc1   $f10, 0x24($a0)
/* 1014 */ sub.s  $f8, $f4, $f6
/* 1018 */ mul.s  $f16, $f10, $f0
/* 101C */ lwc1   $f6, 0x2C($a0)
/* 1020 */ swc1   $f8, 0x28($a0)
/* 1024 */ lwc1   $f18, 0x28($a0)
/* 1028 */ mul.s  $f4, $f18, $f0
/* 102C */ swc1   $f16, 0x24($a0)
/* 1030 */ lw     $a1, 0x24($a0)
/* 1034 */ mul.s  $f8, $f6, $f0
/* 1038 */ swc1   $f4, 0x28($a0)
/* 103C */ lw     $a2, 0x28($a0)
/* 1040 */ swc1   $f8, 0x2C($a0)
/* 1044 */ lw     $t9, GOT_objMove($gp)
/* 1048 */ lw     $a3, 0x2C($a0)
/* 104C */ sw     $a0, 0x20($sp)
/* 1050 */ jalr   $t9
/* 1054 */ nop
/* 1058 */ lw     $a0, 0x20($sp)
/* 105C */ lw     $t6, 0x24($sp)
/* 1060 */ lw     $gp, 0x18($sp)
/* 1064 */ lwc1   $f10, 0x10($a0)
/* 1068 */ lwc1   $f0, 0x4($t6)
/* 106C */ c.lt.s $f10, $f0
/* 1070 */ nop
/* 1074 */ bc1fl  .L1084
/* 1078 */ lw     $v1, 0x28($sp)
/* 107C */ swc1   $f0, 0x10($a0)
/* 1080 */ lw     $v1, 0x28($sp)
.L1084:
/* 1084 */ lbu    $v0, 0x36($a0)
/* 1088 */ sll    $t7, $v1, 1
/* 108C */ slt    $at, $v0, $t7
/* 1090 */ bnez   $at, .L10A0
/* 1094 */ subu   $t8, $v0, $t7
/* 1098 */ b      .L10A4
/* 109C */ sb     $t8, 0x36($a0)
.L10A0:
/* 10A0 */ sb     $zero, 0x36($a0)
.L10A4:
/* 10A4 */ lw     $ra, 0x1C($sp)
/* 10A8 */ addiu  $sp, $sp, 0x20
/* 10AC */ jr     $ra
/* 10B0 */ nop

# movement 1: animation 0, particles, falls, drops its item, then movement 2
glabel Nurse_stateDie
/* 10B4 */ lui    $gp, 0x0
/* 10B8 */ ori    $gp, $gp, 0x0
/* 10BC */ nop
/* 10C0 */ addiu  $sp, $sp, -0x38
/* 10C4 */ sw     $s1, 0x28($sp)
/* 10C8 */ or     $s1, $a0, $zero
/* 10CC */ sw     $ra, 0x34($sp)
/* 10D0 */ sw     $gp, 0x30($sp)
/* 10D4 */ sw     $s2, 0x2C($sp)
/* 10D8 */ sw     $s0, 0x24($sp)
/* 10DC */ sw     $a1, 0x3C($sp)
/* 10E0 */ sw     $a2, 0x40($sp)
/* 10E4 */ lw     $s2, 0xB8($s1)
/* 10E8 */ lw     $s0, 0x3F4($s2)
/* 10EC */ lw     $t6, 0x1C($s0)
/* 10F0 */ sll    $t8, $t6, 20
/* 10F4 */ bgez   $t8, .L11DC
/* 10F8 */ nop
/* 10FC */ lbu    $t9, 0x1E($s0)
/* 1100 */ or     $a0, $s1, $zero
/* 1104 */ or     $a1, $zero, $zero
/* 1108 */ andi   $t0, $t9, 0xFFF7
/* 110C */ sb     $t0, 0x1E($s0)
/* 1110 */ lw     $t9, GOT_objSetAnim($gp)
/* 1114 */ addiu  $a2, $zero, 0x0
/* 1118 */ or     $a3, $zero, $zero
/* 111C */ jalr   $t9
/* 1120 */ nop
/* 1124 */ lw     $gp, 0x30($sp)
/* 1128 */ or     $a0, $s1, $zero
/* 112C */ lw     $at, GOT_ro($gp)
/* 1130 */ lwc1   $f4, %lo(ro_18)($at)
/* 1134 */ swc1   $f4, 0x0($s0)
/* 1138 */ lw     $t9, GOT_func_800267A4($gp)
/* 113C */ jalr   $t9
/* 1140 */ nop
/* 1144 */ lw     $gp, 0x30($sp)
/* 1148 */ sw     $zero, 0x10($sp)
/* 114C */ or     $a0, $s1, $zero
/* 1150 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 1154 */ lw     $a1, 0x3C($sp)
/* 1158 */ addiu  $a2, $zero, 0x3C
/* 115C */ lw     $t1, 0x0($t1)
/* 1160 */ addiu  $a3, $zero, 0xA
/* 1164 */ lw     $t2, 0x0($t1)
/* 1168 */ lw     $t9, 0x58($t2)  # gDLL_objfsa[21]
/* 116C */ jalr   $t9
/* 1170 */ nop
/* 1174 */ lw     $a0, 0x3A8($s2)
/* 1178 */ lw     $gp, 0x30($sp)
/* 117C */ beqz   $a0, .L11A4
/* 1180 */ nop
/* 1184 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 1188 */ lw     $t3, 0x0($t3)
/* 118C */ lw     $t4, 0x0($t3)
/* 1190 */ lw     $t9, 0x1C($t4)  # gDLL_amsfx[6]
/* 1194 */ jalr   $t9
/* 1198 */ nop
/* 119C */ lw     $gp, 0x30($sp)
/* 11A0 */ sw     $zero, 0x3A8($s2)
.L11A4:
/* 11A4 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 11A8 */ sw     $zero, 0x10($sp)
/* 11AC */ sw     $zero, 0x14($sp)
/* 11B0 */ lw     $t5, 0x0($t5)
/* 11B4 */ sw     $zero, 0x18($sp)
/* 11B8 */ or     $a0, $s1, $zero
/* 11BC */ lw     $t6, 0x0($t5)
/* 11C0 */ addiu  $a1, $zero, 0x9A8
/* 11C4 */ addiu  $a2, $zero, 0x7F
/* 11C8 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 11CC */ addiu  $a3, $s2, 0x3A8
/* 11D0 */ jalr   $t9
/* 11D4 */ nop
/* 11D8 */ lw     $gp, 0x30($sp)
.L11DC:
/* 11DC */ lw     $t9, GOT_text($gp)
/* 11E0 */ lw     $a2, GOT_D_8008C950($gp)
/* 11E4 */ or     $a0, $s1, $zero
/* 11E8 */ addiu  $t9, $t9, %lo(Nurse_fall)
/* 11EC */ or     $a1, $s0, $zero
/* 11F0 */ jalr   $t9
/* 11F4 */ lbu    $a2, 0x0($a2)
/* 11F8 */ lh     $t7, 0xA0($s1)
/* 11FC */ lw     $gp, 0x30($sp)
/* 1200 */ bnel   $t7, $zero, .L121C
/* 1204 */ lbu    $t2, 0x36($s1)
/* 1208 */ lw     $t8, 0x1C($s0)
/* 120C */ sll    $t1, $t8, 21
/* 1210 */ bltz   $t1, .L1224
/* 1214 */ nop
/* 1218 */ lbu    $t2, 0x36($s1)
.L121C:
/* 121C */ bnel   $t2, $zero, .L1264
/* 1220 */ lwc1   $f6, 0x4($s0)
.L1224:
/* 1224 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1228 */ or     $a0, $s1, $zero
/* 122C */ lw     $a1, 0x3C($sp)
/* 1230 */ lw     $t3, 0x0($t3)
/* 1234 */ addiu  $a2, $zero, 0x2
/* 1238 */ lw     $t4, 0x0($t3)
/* 123C */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 1240 */ jalr   $t9
/* 1244 */ nop
/* 1248 */ lbu    $t6, 0x1E($s0)
/* 124C */ lw     $gp, 0x30($sp)
/* 1250 */ ori    $t7, $t6, 0x8
/* 1254 */ sb     $t7, 0x1E($s0)
/* 1258 */ lw     $t8, 0x3C($sp)
/* 125C */ sw     $zero, 0x2C8($t8)
/* 1260 */ lwc1   $f6, 0x4($s0)
.L1264:
/* 1264 */ lwc1   $f8, 0x10($s1)
/* 1268 */ c.eq.s $f6, $f8
/* 126C */ nop
/* 1270 */ bc1fl  .L12C4
/* 1274 */ or     $v0, $zero, $zero
/* 1278 */ lw     $t0, 0x1C($s0)
/* 127C */ sll    $t2, $t0, 26
/* 1280 */ bltzl  $t2, .L12C4
/* 1284 */ or     $v0, $zero, $zero
/* 1288 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 128C */ or     $a0, $s1, $zero
/* 1290 */ lh     $a1, 0x3E0($s2)
/* 1294 */ lw     $t3, 0x0($t3)
/* 1298 */ addiu  $a2, $zero, -0x1
/* 129C */ or     $a3, $zero, $zero
/* 12A0 */ lw     $t4, 0x0($t3)
/* 12A4 */ lw     $t9, 0x4C($t4)  # gDLL_baddiecontrol[18]
/* 12A8 */ jalr   $t9
/* 12AC */ nop
/* 12B0 */ lbu    $t6, 0x1F($s0)
/* 12B4 */ lw     $gp, 0x30($sp)
/* 12B8 */ ori    $t7, $t6, 0x20
/* 12BC */ sb     $t7, 0x1F($s0)
/* 12C0 */ or     $v0, $zero, $zero
.L12C4:
/* 12C4 */ lw     $ra, 0x34($sp)
/* 12C8 */ lw     $s0, 0x24($sp)
/* 12CC */ lw     $s1, 0x28($sp)
/* 12D0 */ lw     $s2, 0x2C($sp)
/* 12D4 */ jr     $ra
/* 12D8 */ addiu  $sp, $sp, 0x38

# movement 2: tells all it is dead; control brings it back after 1500 ticks
glabel Nurse_stateDead
/* 12DC */ lui    $gp, 0x0
/* 12E0 */ ori    $gp, $gp, 0x0
/* 12E4 */ nop
/* 12E8 */ addiu  $sp, $sp, -0x28
/* 12EC */ sw     $ra, 0x24($sp)
/* 12F0 */ sw     $gp, 0x20($sp)
/* 12F4 */ sw     $s0, 0x1C($sp)
/* 12F8 */ sw     $a0, 0x28($sp)
/* 12FC */ sw     $a1, 0x2C($sp)
/* 1300 */ sw     $a2, 0x30($sp)
/* 1304 */ lw     $t6, 0x28($sp)
/* 1308 */ lw     $v0, 0xB8($t6)
/* 130C */ lw     $s0, 0x3F4($v0)
/* 1310 */ lw     $t7, 0x1C($s0)
/* 1314 */ sll    $t9, $t7, 20
/* 1318 */ bgez   $t9, .L1350
/* 131C */ nop
/* 1320 */ lbu    $t0, 0x1E($s0)
/* 1324 */ or     $a0, $zero, $zero
/* 1328 */ addiu  $a1, $zero, 0x3
/* 132C */ andi   $t1, $t0, 0xFFF7
/* 1330 */ sb     $t1, 0x1E($s0)
/* 1334 */ sb     $zero, 0x3B4($v0)
/* 1338 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 133C */ lw     $a2, 0x28($sp)
/* 1340 */ lui    $a3, 0xE
/* 1344 */ jalr   $t9
/* 1348 */ sw     $a2, 0x10($sp)
/* 134C */ lw     $gp, 0x20($sp)
.L1350:
/* 1350 */ lw     $t9, GOT_text($gp)
/* 1354 */ lw     $a2, GOT_D_8008C950($gp)
/* 1358 */ lw     $a0, 0x28($sp)
/* 135C */ addiu  $t9, $t9, %lo(Nurse_fall)
/* 1360 */ or     $a1, $s0, $zero
/* 1364 */ jalr   $t9
/* 1368 */ lbu    $a2, 0x0($a2)
/* 136C */ lw     $gp, 0x20($sp)
/* 1370 */ or     $v0, $zero, $zero
/* 1374 */ lw     $ra, 0x24($sp)
/* 1378 */ lw     $s0, 0x1C($sp)
/* 137C */ addiu  $sp, $sp, 0x28
/* 1380 */ jr     $ra
/* 1384 */ nop

# the only logic state, does nothing
glabel Nurse_logicNone
/* 1388 */ sw     $a0, 0x0($sp)
/* 138C */ sw     $a1, 0x4($sp)
/* 1390 */ sw     $a2, 0x8($sp)
/* 1394 */ or     $v0, $zero, $zero
/* 1398 */ jr     $ra
/* 139C */ nop

dll_rodata
ro_0:
    .word 0x3D7A43FE  # 0.0611f
ro_4:
    .word 0x3D7A43FE  # 0.0611f
ro_8:
    .word 0x3F4CCCCD  # 0.8f
ro_C:
    .word 0x3CA3D70A  # 0.02f
ro_10:
    .word 0x49742400  # 1e+06f
ro_14:
    .word 0x3F4CCCCD  # 0.8f
ro_18:
    .word 0x3B89A027  # 0.0042f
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
bss_0: .space 0xC
bss_C: .space 0x4
