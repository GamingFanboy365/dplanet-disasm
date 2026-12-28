# DLL 242 (id 0x8021): GP_ChimneySwipe (objects: GP_ChimneySwipe)
# text 0x780, rodata 0x0, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   GP_ChimneySwipe_ctor
dll_dtor   GP_ChimneySwipe_dtor
dll_export GP_ChimneySwipe_setup  # 0
dll_export GP_ChimneySwipe_control  # 1
dll_export GP_ChimneySwipe_update  # 2
dll_export GP_ChimneySwipe_print  # 3
dll_export GP_ChimneySwipe_free  # 4
dll_export GP_ChimneySwipe_getModelFlags  # 5
dll_export GP_ChimneySwipe_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import bitTableSet, 0x14
got_import timerIsFinished, 0x18
got_import gDLL_baddiecontrol, 0x1C
got_import objSetAnim, 0x20
got_import bzero, 0x24
got_import objHitsOff, 0x28
got_import objPopMessage, 0x2C
got_import D_8008C958, 0x30
got_import gDLL_objfsa, 0x34
got_import objDrawModel, 0x38
got_import objFreeObjectType, 0x3C
got_import objFreeObject, 0x40
got_import objGetPlayer, 0x44
got_import objSendMessage, 0x48
dll_gp_relocs
    .word GP_ChimneySwipe_initStates
    .word GP_ChimneySwipe_ctor
    .word GP_ChimneySwipe_seqCallback
    .word GP_ChimneySwipe_setup
    .word GP_ChimneySwipe_handleMessages
    .word GP_ChimneySwipe_control
    .word GP_ChimneySwipe_print
    .word GP_ChimneySwipe_free
    .word GP_ChimneySwipe_stateIdle
dll_data_relocs
dll_got_end

dll_text

# fills in the one movement state and the logic state
glabel GP_ChimneySwipe_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $t6, GOT_text($gp)
/* 0010 */ lw     $at, GOT_bss($gp)
/* 0014 */ lw     $t7, GOT_text($gp)
/* 0018 */ addiu  $t6, $t6, %lo(GP_ChimneySwipe_stateIdle)
/* 001C */ sw     $t6, %lo(bss_0)($at)
/* 0020 */ lw     $at, GOT_bss($gp)
/* 0024 */ addiu  $t7, $t7, %lo(GP_ChimneySwipe_stateEmpty)
/* 0028 */ sw     $t7, %lo(bss_4)($at)
/* 002C */ jr     $ra
/* 0030 */ nop

glabel GP_ChimneySwipe_ctor
/* 0034 */ lui    $gp, 0x0
/* 0038 */ ori    $gp, $gp, 0x0
/* 003C */ nop
/* 0040 */ addiu  $sp, $sp, -0x20
/* 0044 */ sw     $ra, 0x1C($sp)
/* 0048 */ sw     $gp, 0x18($sp)
/* 004C */ sw     $a0, 0x20($sp)
/* 0050 */ lw     $t9, GOT_text($gp)
/* 0054 */ addiu  $t9, $t9, %lo(GP_ChimneySwipe_initStates)
/* 0058 */ jalr   $t9
/* 005C */ nop
/* 0060 */ lw     $gp, 0x18($sp)
/* 0064 */ lw     $ra, 0x1C($sp)
/* 0068 */ addiu  $sp, $sp, 0x20
/* 006C */ jr     $ra
/* 0070 */ nop

glabel GP_ChimneySwipe_dtor
/* 0074 */ sw     $a0, 0x0($sp)
/* 0078 */ jr     $ra
/* 007C */ nop

# sequence callback: event 1 holds the sequence until the timer is finished; clears bit 0x8F6
glabel GP_ChimneySwipe_seqCallback
/* 0080 */ lui    $gp, 0x0
/* 0084 */ ori    $gp, $gp, 0x0
/* 0088 */ nop
/* 008C */ addiu  $sp, $sp, -0x28
/* 0090 */ sw     $a1, 0x2C($sp)
/* 0094 */ sw     $a3, 0x34($sp)
/* 0098 */ or     $a3, $a2, $zero
/* 009C */ or     $a1, $a0, $zero
/* 00A0 */ sw     $ra, 0x1C($sp)
/* 00A4 */ sw     $gp, 0x18($sp)
/* 00A8 */ sw     $a0, 0x28($sp)
/* 00AC */ sw     $a2, 0x30($sp)
/* 00B0 */ lw     $v0, 0xB8($a1)
/* 00B4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00B8 */ addiu  $a0, $zero, 0x8F6
/* 00BC */ lw     $t0, 0x3F4($v0)
/* 00C0 */ sw     $a3, 0x30($sp)
/* 00C4 */ jalr   $t9
/* 00C8 */ sw     $t0, 0x20($sp)
/* 00CC */ lw     $gp, 0x18($sp)
/* 00D0 */ lw     $a3, 0x30($sp)
/* 00D4 */ beqz   $v0, .L100
/* 00D8 */ lw     $t0, 0x20($sp)
/* 00DC */ lw     $t9, GOT_bitTableSet($gp)
/* 00E0 */ addiu  $a0, $zero, 0x8F6
/* 00E4 */ or     $a1, $zero, $zero
/* 00E8 */ sw     $a3, 0x30($sp)
/* 00EC */ jalr   $t9
/* 00F0 */ sw     $t0, 0x20($sp)
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ lw     $a3, 0x30($sp)
/* 00FC */ lw     $t0, 0x20($sp)
.L100:
/* 0100 */ lbu    $v0, 0x4($t0)
/* 0104 */ addiu  $a1, $zero, 0x1
/* 0108 */ beql   $v0, $zero, .L12C
/* 010C */ lbu    $a0, 0x98($a3)
/* 0110 */ beq    $v0, $a1, .L16C
/* 0114 */ addiu  $at, $zero, 0x2
/* 0118 */ beq    $v0, $at, .L198
/* 011C */ nop
/* 0120 */ b      .L1A0
/* 0124 */ or     $v0, $zero, $zero
/* 0128 */ lbu    $a0, 0x98($a3)
.L12C:
/* 012C */ or     $v0, $zero, $zero
/* 0130 */ or     $v1, $a3, $zero
/* 0134 */ blez   $a0, .L164
/* 0138 */ addiu  $a2, $zero, 0x1
/* 013C */ addiu  $a1, $zero, 0x1
.L140:
/* 0140 */ lbu    $t6, 0x8E($v1)
/* 0144 */ addiu  $v0, $v0, 0x1
/* 0148 */ bnel   $a1, $t6, .L15C
/* 014C */ slt    $at, $v0, $a0
/* 0150 */ sb     $a2, 0x4($t0)
/* 0154 */ lbu    $a0, 0x98($a3)
/* 0158 */ slt    $at, $v0, $a0
.L15C:
/* 015C */ bnez   $at, .L140
/* 0160 */ addiu  $v1, $v1, 0x1
.L164:
/* 0164 */ b      .L1A0
/* 0168 */ or     $v0, $zero, $zero
.L16C:
/* 016C */ lw     $t9, GOT_timerIsFinished($gp)
/* 0170 */ sw     $t0, 0x20($sp)
/* 0174 */ jalr   $t9
/* 0178 */ nop
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ beqz   $v0, .L190
/* 0184 */ lw     $t0, 0x20($sp)
/* 0188 */ addiu  $t7, $zero, 0x2
/* 018C */ sb     $t7, 0x4($t0)
.L190:
/* 0190 */ b      .L1A0
/* 0194 */ addiu  $v0, $zero, 0x1
.L198:
/* 0198 */ b      .L1A0
/* 019C */ or     $v0, $zero, $zero
.L1A0:
/* 01A0 */ lw     $ra, 0x1C($sp)
/* 01A4 */ addiu  $sp, $sp, 0x28
/* 01A8 */ jr     $ra
/* 01AC */ nop

# export 0
glabel GP_ChimneySwipe_setup
/* 01B0 */ lui    $gp, 0x0
/* 01B4 */ ori    $gp, $gp, 0x0
/* 01B8 */ nop
/* 01BC */ addiu  $sp, $sp, -0x48
/* 01C0 */ sw     $s1, 0x2C($sp)
/* 01C4 */ or     $s1, $a0, $zero
/* 01C8 */ sw     $ra, 0x34($sp)
/* 01CC */ sw     $gp, 0x30($sp)
/* 01D0 */ sw     $s0, 0x28($sp)
/* 01D4 */ lw     $s0, 0xB8($s1)
/* 01D8 */ beqz   $a2, .L1E4
/* 01DC */ or     $v0, $zero, $zero
/* 01E0 */ addiu  $v0, $zero, 0x1
.L1E4:
/* 01E4 */ lbu    $t6, 0x2B($a1)
/* 01E8 */ lui    $at, 0x41A0
/* 01EC */ mtc1   $at, $f4
/* 01F0 */ andi   $t7, $t6, 0x20
/* 01F4 */ bnez   $t7, .L204
/* 01F8 */ addiu  $t0, $zero, 0x1
/* 01FC */ ori    $t8, $v0, 0x8
/* 0200 */ andi   $v0, $t8, 0xFF
.L204:
/* 0204 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0208 */ sw     $t0, 0x10($sp)
/* 020C */ sw     $zero, 0x14($sp)
/* 0210 */ lw     $t1, 0x0($t1)
/* 0214 */ sw     $v0, 0x18($sp)
/* 0218 */ swc1   $f4, 0x1C($sp)
/* 021C */ lw     $t2, 0x0($t1)
/* 0220 */ or     $a0, $s1, $zero
/* 0224 */ or     $a2, $s0, $zero
/* 0228 */ lw     $t9, 0x58($t2)  # gDLL_baddiecontrol[21]
/* 022C */ addiu  $a3, $zero, 0x1
/* 0230 */ jalr   $t9
/* 0234 */ nop
/* 0238 */ lw     $gp, 0x30($sp)
/* 023C */ or     $a0, $s1, $zero
/* 0240 */ or     $a1, $zero, $zero
/* 0244 */ lw     $t3, GOT_text($gp)
/* 0248 */ addiu  $a2, $zero, 0x0
/* 024C */ or     $a3, $zero, $zero
/* 0250 */ addiu  $t3, $t3, %lo(GP_ChimneySwipe_seqCallback)
/* 0254 */ sw     $t3, 0xBC($s1)
/* 0258 */ lw     $t9, GOT_objSetAnim($gp)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x30($sp)
/* 0268 */ lw     $a0, 0x3F4($s0)
/* 026C */ addiu  $a1, $zero, 0x5
/* 0270 */ lw     $t9, GOT_bzero($gp)
/* 0274 */ sw     $a0, 0x3C($sp)
/* 0278 */ jalr   $t9
/* 027C */ nop
/* 0280 */ lw     $a2, 0x3C($sp)
/* 0284 */ lw     $gp, 0x30($sp)
/* 0288 */ addiu  $t4, $zero, 0x1
/* 028C */ sb     $t4, 0x0($a2)
/* 0290 */ sb     $zero, 0x3($a2)
/* 0294 */ sb     $zero, 0x4($a2)
/* 0298 */ lw     $t5, 0x0($s0)
/* 029C */ lui    $at, 0x100
/* 02A0 */ addiu  $t7, $zero, 0xC
/* 02A4 */ or     $t6, $t5, $at
/* 02A8 */ sh     $zero, 0x26C($s0)
/* 02AC */ sh     $zero, 0x268($s0)
/* 02B0 */ sw     $t6, 0x0($s0)
/* 02B4 */ sb     $t7, 0x348($s0)
/* 02B8 */ sh     $zero, 0x3B6($s0)
/* 02BC */ sb     $zero, 0x3B4($s0)
/* 02C0 */ sb     $zero, 0x25B($s0)
/* 02C4 */ lw     $t9, GOT_objHitsOff($gp)
/* 02C8 */ or     $a0, $s1, $zero
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x30($sp)
/* 02D8 */ lw     $ra, 0x34($sp)
/* 02DC */ lw     $s0, 0x28($sp)
/* 02E0 */ lw     $s1, 0x2C($sp)
/* 02E4 */ jr     $ra
/* 02E8 */ addiu  $sp, $sp, 0x48

# messages 0x80/0x81 from a trigger cylinder: something inside yes/no
glabel GP_ChimneySwipe_handleMessages
/* 02EC */ lui    $gp, 0x0
/* 02F0 */ ori    $gp, $gp, 0x0
/* 02F4 */ nop
/* 02F8 */ addiu  $sp, $sp, -0x50
/* 02FC */ sw     $fp, 0x38($sp)
/* 0300 */ sw     $s7, 0x30($sp)
/* 0304 */ sw     $s6, 0x2C($sp)
/* 0308 */ sw     $s5, 0x28($sp)
/* 030C */ sw     $s0, 0x14($sp)
/* 0310 */ or     $s0, $a1, $zero
/* 0314 */ or     $s5, $a0, $zero
/* 0318 */ addiu  $s6, $sp, 0x48
/* 031C */ addiu  $s7, $sp, 0x4C
/* 0320 */ addiu  $fp, $sp, 0x44
/* 0324 */ sw     $ra, 0x3C($sp)
/* 0328 */ sw     $gp, 0x34($sp)
/* 032C */ sw     $s4, 0x24($sp)
/* 0330 */ sw     $s3, 0x20($sp)
/* 0334 */ sw     $s2, 0x1C($sp)
/* 0338 */ sw     $s1, 0x18($sp)
/* 033C */ lw     $t9, GOT_objPopMessage($gp)
/* 0340 */ sw     $zero, 0x44($sp)
/* 0344 */ or     $a0, $s5, $zero
/* 0348 */ or     $a1, $s6, $zero
/* 034C */ or     $a2, $s7, $zero
/* 0350 */ jalr   $t9
/* 0354 */ or     $a3, $fp, $zero
/* 0358 */ beqz   $v0, .L3C8
/* 035C */ lw     $gp, 0x34($sp)
/* 0360 */ addiu  $s4, $zero, 0x1
/* 0364 */ addiu  $s3, $zero, 0x81
/* 0368 */ addiu  $s2, $zero, 0x80
/* 036C */ addiu  $s1, $zero, 0x230
.L370:
/* 0370 */ lw     $t6, 0x4C($sp)
/* 0374 */ lw     $v0, 0x48($sp)
/* 0378 */ or     $a0, $s5, $zero
/* 037C */ lh     $t7, 0x46($t6)
/* 0380 */ bne    $s1, $t7, .L3AC
/* 0384 */ nop
/* 0388 */ beq    $v0, $s2, .L3A0
/* 038C */ nop
/* 0390 */ beql   $v0, $s3, .L3AC
/* 0394 */ sb     $zero, 0x3($s0)
/* 0398 */ b      .L3AC
/* 039C */ nop
.L3A0:
/* 03A0 */ b      .L3AC
/* 03A4 */ sb     $s4, 0x3($s0)
/* 03A8 */ sb     $zero, 0x3($s0)
.L3AC:
/* 03AC */ lw     $t9, GOT_objPopMessage($gp)
/* 03B0 */ or     $a1, $s6, $zero
/* 03B4 */ or     $a2, $s7, $zero
/* 03B8 */ jalr   $t9
/* 03BC */ or     $a3, $fp, $zero
/* 03C0 */ bnez   $v0, .L370
/* 03C4 */ lw     $gp, 0x34($sp)
.L3C8:
/* 03C8 */ lw     $ra, 0x3C($sp)
/* 03CC */ lw     $s0, 0x14($sp)
/* 03D0 */ lw     $s1, 0x18($sp)
/* 03D4 */ lw     $s2, 0x1C($sp)
/* 03D8 */ lw     $s3, 0x20($sp)
/* 03DC */ lw     $s4, 0x24($sp)
/* 03E0 */ lw     $s5, 0x28($sp)
/* 03E4 */ lw     $s6, 0x2C($sp)
/* 03E8 */ lw     $s7, 0x30($sp)
/* 03EC */ lw     $fp, 0x38($sp)
/* 03F0 */ jr     $ra
/* 03F4 */ addiu  $sp, $sp, 0x50

# export 1
glabel GP_ChimneySwipe_control
/* 03F8 */ lui    $gp, 0x0
/* 03FC */ ori    $gp, $gp, 0x0
/* 0400 */ nop
/* 0404 */ addiu  $sp, $sp, -0x40
/* 0408 */ sw     $s1, 0x2C($sp)
/* 040C */ or     $s1, $a0, $zero
/* 0410 */ sw     $ra, 0x34($sp)
/* 0414 */ sw     $gp, 0x30($sp)
/* 0418 */ sw     $s0, 0x28($sp)
/* 041C */ lw     $s0, 0xB8($s1)
/* 0420 */ lw     $t6, 0x3F4($s0)
/* 0424 */ sw     $t6, 0x38($sp)
/* 0428 */ lw     $t7, 0xDC($s1)
/* 042C */ bnel   $t7, $zero, .L560
/* 0430 */ lw     $ra, 0x34($sp)
/* 0434 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0438 */ or     $a0, $s1, $zero
/* 043C */ or     $a1, $s0, $zero
/* 0440 */ lw     $t8, 0x0($t8)
/* 0444 */ or     $a2, $zero, $zero
/* 0448 */ lw     $t9, 0x0($t8)
/* 044C */ lw     $t9, 0x30($t9)  # gDLL_baddiecontrol[11]
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ beqz   $v0, .L55C
/* 045C */ lw     $gp, 0x30($sp)
/* 0460 */ lbu    $t0, 0x3B0($s0)
/* 0464 */ addiu  $t2, $zero, -0x1
/* 0468 */ andi   $t1, $t0, 0x20
/* 046C */ bnez   $t1, .L4B4
/* 0470 */ nop
/* 0474 */ sw     $t2, 0x10($sp)
/* 0478 */ lh     $t3, 0x3A6($s0)
/* 047C */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0480 */ or     $a0, $s1, $zero
/* 0484 */ sw     $t3, 0x14($sp)
/* 0488 */ lh     $t4, 0x3A4($s0)
/* 048C */ lw     $t5, 0x0($t5)
/* 0490 */ or     $a1, $s0, $zero
/* 0494 */ sw     $t4, 0x18($sp)
/* 0498 */ lw     $t6, 0x0($t5)
/* 049C */ addiu  $a2, $s0, 0x3B2
/* 04A0 */ addiu  $a3, $zero, -0x1
/* 04A4 */ lw     $t9, 0x3C($t6)  # gDLL_baddiecontrol[14]
/* 04A8 */ jalr   $t9
/* 04AC */ nop
/* 04B0 */ lw     $gp, 0x30($sp)
.L4B4:
/* 04B4 */ lw     $t9, GOT_text($gp)
/* 04B8 */ or     $a0, $s1, $zero
/* 04BC */ lw     $a1, 0x38($sp)
/* 04C0 */ addiu  $t9, $t9, %lo(GP_ChimneySwipe_handleMessages)
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $gp, 0x30($sp)
/* 04D0 */ or     $a0, $s1, $zero
/* 04D4 */ or     $a1, $s0, $zero
/* 04D8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 04DC */ addiu  $a2, $zero, 0x0
/* 04E0 */ addiu  $a3, $zero, -0x1
/* 04E4 */ lw     $t7, 0x0($t7)
/* 04E8 */ lw     $t8, 0x0($t7)
/* 04EC */ lw     $t9, 0x2C($t8)  # gDLL_baddiecontrol[10]
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ lw     $gp, 0x30($sp)
/* 04FC */ lw     $t0, 0xC0($s1)
/* 0500 */ or     $a0, $s1, $zero
/* 0504 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0508 */ lw     $t1, GOT_bss($gp)
/* 050C */ lw     $t2, GOT_bss($gp)
/* 0510 */ sw     $t0, 0x3AC($s0)
/* 0514 */ sw     $zero, 0xC0($s1)
/* 0518 */ lw     $t3, 0x0($t3)
/* 051C */ lw     $at, GOT_D_8008C958($gp)
/* 0520 */ addiu  $t1, $t1, %lo(bss_0)
/* 0524 */ addiu  $t2, $t2, %lo(bss_4)
/* 0528 */ sw     $t2, 0x14($sp)
/* 052C */ sw     $t1, 0x10($sp)
/* 0530 */ lw     $t4, 0x0($t3)
/* 0534 */ lwc1   $f0, 0x0($at)
/* 0538 */ or     $a1, $s0, $zero
/* 053C */ lw     $t9, 0x8($t4)  # gDLL_objfsa[1]
/* 0540 */ mfc1   $a2, $f0
/* 0544 */ mfc1   $a3, $f0
/* 0548 */ jalr   $t9
/* 054C */ nop
/* 0550 */ lw     $t5, 0x3AC($s0)
/* 0554 */ lw     $gp, 0x30($sp)
/* 0558 */ sw     $t5, 0xC0($s1)
.L55C:
/* 055C */ lw     $ra, 0x34($sp)
.L560:
/* 0560 */ lw     $s0, 0x28($sp)
/* 0564 */ lw     $s1, 0x2C($sp)
/* 0568 */ jr     $ra
/* 056C */ addiu  $sp, $sp, 0x40

# export 2
glabel GP_ChimneySwipe_update
/* 0570 */ sw     $a0, 0x0($sp)
/* 0574 */ jr     $ra
/* 0578 */ nop

# export 3
glabel GP_ChimneySwipe_print
/* 057C */ lui    $gp, 0x0
/* 0580 */ ori    $gp, $gp, 0x0
/* 0584 */ nop
/* 0588 */ addiu  $sp, $sp, -0x28
/* 058C */ sw     $ra, 0x24($sp)
/* 0590 */ sw     $gp, 0x20($sp)
/* 0594 */ lb     $t6, 0x3F($sp)
/* 0598 */ beql   $t6, $zero, .L5D0
/* 059C */ lw     $ra, 0x24($sp)
/* 05A0 */ lw     $t7, 0xDC($a0)
/* 05A4 */ lw     $t8, 0x38($sp)
/* 05A8 */ lui    $at, 0x3F80
/* 05AC */ bnel   $t7, $zero, .L5D0
/* 05B0 */ lw     $ra, 0x24($sp)
/* 05B4 */ lw     $t9, GOT_objDrawModel($gp)
/* 05B8 */ mtc1   $at, $f18
/* 05BC */ sw     $t8, 0x10($sp)
/* 05C0 */ jalr   $t9
/* 05C4 */ swc1   $f18, 0x14($sp)
/* 05C8 */ lw     $gp, 0x20($sp)
/* 05CC */ lw     $ra, 0x24($sp)
.L5D0:
/* 05D0 */ addiu  $sp, $sp, 0x28
/* 05D4 */ jr     $ra
/* 05D8 */ nop

# export 4
glabel GP_ChimneySwipe_free
/* 05DC */ lui    $gp, 0x0
/* 05E0 */ ori    $gp, $gp, 0x0
/* 05E4 */ nop
/* 05E8 */ addiu  $sp, $sp, -0x28
/* 05EC */ sw     $ra, 0x1C($sp)
/* 05F0 */ sw     $gp, 0x18($sp)
/* 05F4 */ sw     $a1, 0x2C($sp)
/* 05F8 */ or     $a3, $a0, $zero
/* 05FC */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0600 */ lw     $t6, 0xB8($a3)
/* 0604 */ sw     $a3, 0x28($sp)
/* 0608 */ or     $a0, $a3, $zero
/* 060C */ addiu  $a1, $zero, 0x4
/* 0610 */ jalr   $t9
/* 0614 */ sw     $t6, 0x24($sp)
/* 0618 */ lw     $a3, 0x28($sp)
/* 061C */ lw     $gp, 0x18($sp)
/* 0620 */ lw     $a0, 0xC8($a3)
/* 0624 */ beqz   $a0, .L648
/* 0628 */ nop
/* 062C */ lw     $t9, GOT_objFreeObject($gp)
/* 0630 */ sw     $a3, 0x28($sp)
/* 0634 */ jalr   $t9
/* 0638 */ nop
/* 063C */ lw     $a3, 0x28($sp)
/* 0640 */ lw     $gp, 0x18($sp)
/* 0644 */ sw     $zero, 0xC8($a3)
.L648:
/* 0648 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 064C */ or     $a0, $a3, $zero
/* 0650 */ lw     $a1, 0x24($sp)
/* 0654 */ lw     $t7, 0x0($t7)
/* 0658 */ addiu  $a2, $zero, 0x20
/* 065C */ lw     $t8, 0x0($t7)
/* 0660 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0664 */ jalr   $t9
/* 0668 */ nop
/* 066C */ lw     $gp, 0x18($sp)
/* 0670 */ lw     $ra, 0x1C($sp)
/* 0674 */ addiu  $sp, $sp, 0x28
/* 0678 */ jr     $ra
/* 067C */ nop

# export 5
glabel GP_ChimneySwipe_getModelFlags
/* 0680 */ sw     $a0, 0x0($sp)
/* 0684 */ addiu  $v0, $zero, 0x9
/* 0688 */ jr     $ra
/* 068C */ nop

# export 6
glabel GP_ChimneySwipe_getStateSize
/* 0690 */ sw     $a0, 0x0($sp)
/* 0694 */ sw     $a1, 0x4($sp)
/* 0698 */ addiu  $v0, $zero, 0x401
/* 069C */ jr     $ra
/* 06A0 */ nop

# passes bit 0x8F6 on to 0x7EB; sends the player message 0x60004 while the trigger is active
glabel GP_ChimneySwipe_stateIdle
/* 06A4 */ lui    $gp, 0x0
/* 06A8 */ ori    $gp, $gp, 0x0
/* 06AC */ nop
/* 06B0 */ addiu  $sp, $sp, -0x28
/* 06B4 */ sw     $ra, 0x1C($sp)
/* 06B8 */ sw     $gp, 0x18($sp)
/* 06BC */ sw     $a0, 0x28($sp)
/* 06C0 */ sw     $a2, 0x30($sp)
/* 06C4 */ lw     $t6, 0x28($sp)
/* 06C8 */ addiu  $a0, $zero, 0x8F6
/* 06CC */ lw     $v0, 0xB8($t6)
/* 06D0 */ lw     $t7, 0x3F4($v0)
/* 06D4 */ sw     $t7, 0x20($sp)
/* 06D8 */ sb     $zero, 0x341($a1)
/* 06DC */ lw     $t9, GOT_bitTableGet($gp)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ beqz   $v0, .L708
/* 06EC */ lw     $gp, 0x18($sp)
/* 06F0 */ lw     $t9, GOT_bitTableSet($gp)
/* 06F4 */ addiu  $a0, $zero, 0x7EB
/* 06F8 */ addiu  $a1, $zero, 0x1
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ lw     $gp, 0x18($sp)
.L708:
/* 0708 */ lw     $t8, 0x20($sp)
/* 070C */ addiu  $at, $zero, 0x1
/* 0710 */ lbu    $t9, 0x3($t8)
/* 0714 */ bnel   $t9, $at, .L750
/* 0718 */ or     $v0, $zero, $zero
/* 071C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0720 */ jalr   $t9
/* 0724 */ nop
/* 0728 */ lw     $gp, 0x18($sp)
/* 072C */ lui    $a1, 0x6
/* 0730 */ ori    $a1, $a1, 0x4
/* 0734 */ lw     $t9, GOT_objSendMessage($gp)
/* 0738 */ or     $a0, $v0, $zero
/* 073C */ lw     $a2, 0x28($sp)
/* 0740 */ jalr   $t9
/* 0744 */ or     $a3, $zero, $zero
/* 0748 */ lw     $gp, 0x18($sp)
/* 074C */ or     $v0, $zero, $zero
.L750:
/* 0750 */ lw     $ra, 0x1C($sp)
/* 0754 */ addiu  $sp, $sp, 0x28
/* 0758 */ jr     $ra
/* 075C */ nop

# same code as WG_PollenPod_stateEmpty
glabel GP_ChimneySwipe_stateEmpty
/* 0760 */ sw     $a0, 0x0($sp)
/* 0764 */ sw     $a1, 0x4($sp)
/* 0768 */ sw     $a2, 0x8($sp)
/* 076C */ or     $v0, $zero, $zero
/* 0770 */ jr     $ra
/* 0774 */ nop
/* 0778 */ nop
/* 077C */ nop

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
