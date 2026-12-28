# DLL 300 (id 0x805B): foodbag (objects: foodbagGreenApp, foodbagRedApple, foodbagBrownApp, foodbagNewFish, foodbagSmokedFi, foodbagNewMeat, foodbagOldMeat, foodbagGreenBea ... (17))
# text 0x8A0, rodata 0x270, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   foodbag_ctor
dll_dtor   foodbag_dtor
dll_export foodbag_setup  # 0
dll_export foodbag_control  # 1
dll_export foodbag_update  # 2
dll_export foodbag_print  # 3
dll_export foodbag_free  # 4
dll_export foodbag_getModelFlags  # 5
dll_export foodbag_getStateSize  # 6
dll_export foodbag_getField1  # 7
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import objAllocMessages, 0x14
got_import gDLL_animseq, 0x18
got_import D_8008C958, 0x1C
got_import objPopMessage, 0x20
got_import objAdvanceAnim, 0x24
got_import objSendMessage, 0x28
dll_gp_relocs
    .word foodbag_setup
    .word foodbag_control
dll_data_relocs
dll_got_end

dll_text

glabel foodbag_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel foodbag_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel foodbag_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $v0, 0xB8($a0)
/* 003C */ sb     $zero, 0x0($v0)
/* 0040 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0044 */ sw     $a0, 0x20($sp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ lw     $a0, 0x20($sp)
/* 0058 */ lh     $t6, 0x0($v0)
/* 005C */ lw     $at, GOT_ro($gp)
/* 0060 */ lhu    $t7, 0xB0($a0)
/* 0064 */ sh     $t6, 0x0($a0)
/* 0068 */ lh     $v1, 0x46($a0)
/* 006C */ lwc1   $f4, %lo(ro_0)($at)
/* 0070 */ ori    $t9, $t7, 0x4000
/* 0074 */ ori    $t0, $t9, 0x2000
/* 0078 */ sh     $t9, 0xB0($a0)
/* 007C */ slti   $at, $v1, 0x314
/* 0080 */ sh     $t0, 0xB0($a0)
/* 0084 */ bnez   $at, .LD4
/* 0088 */ swc1   $f4, 0x8($a0)
/* 008C */ slti   $at, $v1, 0x315
/* 0090 */ bnez   $at, .LC0
/* 0094 */ addiu  $t1, $v1, -0x400
/* 0098 */ sltiu  $at, $t1, 0x25
/* 009C */ beqz   $at, .LD4
/* 00A0 */ nop
/* 00A4 */ lw     $at, GOT_ro($gp)
/* 00A8 */ sll    $t1, $t1, 2
/* 00AC */ addu   $at, $at, $t1
/* 00B0 */ lw     $t1, %lo(jtbl_4)($at)
/* 00B4 */ addu   $t1, $t1, $gp
/* 00B8 */ jr     $t1
/* 00BC */ nop
.LC0:
/* 00C0 */ addiu  $at, $zero, 0x314
/* 00C4 */ beq    $v1, $at, .LD4
/* 00C8 */ nop
/* 00CC */ b      .LD4
/* 00D0 */ nop
.LD4:
/* 00D4 */ lw     $t9, GOT_objAllocMessages($gp)
/* 00D8 */ addiu  $a1, $zero, 0x1
/* 00DC */ jalr   $t9
/* 00E0 */ nop
/* 00E4 */ lw     $gp, 0x18($sp)
/* 00E8 */ lw     $ra, 0x1C($sp)
/* 00EC */ addiu  $sp, $sp, 0x20
/* 00F0 */ jr     $ra
/* 00F4 */ nop

# export 1
glabel foodbag_control
/* 00F8 */ lui    $gp, 0x0
/* 00FC */ ori    $gp, $gp, 0x0
/* 0100 */ nop
/* 0104 */ addiu  $sp, $sp, -0x38
/* 0108 */ sw     $ra, 0x1C($sp)
/* 010C */ sw     $gp, 0x18($sp)
/* 0110 */ sw     $a0, 0x38($sp)
/* 0114 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lw     $t6, 0x38($sp)
/* 0124 */ sw     $v0, 0x2C($sp)
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $v1, 0xB8($t6)
/* 0130 */ lbu    $t7, 0x0($v1)
/* 0134 */ bnel   $t7, $zero, .L17C
/* 0138 */ lbu    $v0, 0x1($v1)
/* 013C */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0140 */ sw     $v1, 0x28($sp)
/* 0144 */ or     $a0, $zero, $zero
/* 0148 */ lw     $t8, 0x0($t8)
/* 014C */ or     $a1, $t6, $zero
/* 0150 */ addiu  $a2, $zero, -0x1
/* 0154 */ lw     $t9, 0x0($t8)
/* 0158 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $t1, 0x28($sp)
/* 0168 */ lw     $gp, 0x18($sp)
/* 016C */ addiu  $t0, $zero, 0x1
/* 0170 */ b      .L81C
/* 0174 */ sb     $t0, 0x0($t1)
/* 0178 */ lbu    $v0, 0x1($v1)
.L17C:
/* 017C */ addiu  $a1, $sp, 0x34
/* 0180 */ or     $a2, $zero, $zero
/* 0184 */ beqz   $v0, .L344
/* 0188 */ nop
/* 018C */ mtc1   $v0, $f4
/* 0190 */ lui    $at, 0x4F80
/* 0194 */ bgez   $v0, .L1A8
/* 0198 */ cvt.s.w $f6, $f4
/* 019C */ mtc1   $at, $f8
/* 01A0 */ nop
/* 01A4 */ add.s  $f6, $f6, $f8
.L1A8:
/* 01A8 */ lw     $at, GOT_D_8008C958($gp)
/* 01AC */ addiu  $t3, $zero, 0x1
/* 01B0 */ lwc1   $f10, 0x0($at)
/* 01B4 */ lui    $at, 0x4F00
/* 01B8 */ add.s  $f16, $f6, $f10
/* 01BC */ cfc1   $t2, $31
/* 01C0 */ ctc1   $t3, $31
/* 01C4 */ nop
/* 01C8 */ cvt.w.s $f18, $f16
/* 01CC */ cfc1   $t3, $31
/* 01D0 */ nop
/* 01D4 */ andi   $t3, $t3, 0x78
/* 01D8 */ beql   $t3, $zero, .L228
/* 01DC */ mfc1   $t3, $f18
/* 01E0 */ mtc1   $at, $f18
/* 01E4 */ addiu  $t3, $zero, 0x1
/* 01E8 */ sub.s  $f18, $f16, $f18
/* 01EC */ ctc1   $t3, $31
/* 01F0 */ nop
/* 01F4 */ cvt.w.s $f18, $f18
/* 01F8 */ cfc1   $t3, $31
/* 01FC */ nop
/* 0200 */ andi   $t3, $t3, 0x78
/* 0204 */ bnez   $t3, .L21C
/* 0208 */ nop
/* 020C */ mfc1   $t3, $f18
/* 0210 */ lui    $at, 0x8000
/* 0214 */ b      .L234
/* 0218 */ or     $t3, $t3, $at
.L21C:
/* 021C */ b      .L234
/* 0220 */ addiu  $t3, $zero, -0x1
/* 0224 */ mfc1   $t3, $f18
.L228:
/* 0228 */ nop
/* 022C */ bltz   $t3, .L21C
/* 0230 */ nop
.L234:
/* 0234 */ andi   $t4, $t3, 0xFF
/* 0238 */ ctc1   $t2, $31
/* 023C */ slti   $at, $t4, 0x81
/* 0240 */ bnez   $at, .L81C
/* 0244 */ sb     $t3, 0x1($v1)
/* 0248 */ lw     $t5, 0x38($sp)
/* 024C */ lh     $v1, 0x46($t5)
/* 0250 */ slti   $at, $v1, 0x314
/* 0254 */ bnez   $at, .L2A0
/* 0258 */ slti   $at, $v1, 0x315
/* 025C */ bnez   $at, .L28C
/* 0260 */ addiu  $t7, $v1, -0x400
/* 0264 */ sltiu  $at, $t7, 0x25
/* 0268 */ beql   $at, $zero, .L820
/* 026C */ lw     $ra, 0x1C($sp)
/* 0270 */ lw     $at, GOT_ro($gp)
/* 0274 */ sll    $t7, $t7, 2
/* 0278 */ addu   $at, $at, $t7
/* 027C */ lw     $t7, %lo(jtbl_98)($at)
/* 0280 */ addu   $t7, $t7, $gp
/* 0284 */ jr     $t7
/* 0288 */ nop
.L28C:
/* 028C */ addiu  $at, $zero, 0x314
/* 0290 */ beql   $v1, $at, .L2C0
/* 0294 */ lw     $a0, 0x2C($sp)
/* 0298 */ b      .L820
/* 029C */ lw     $ra, 0x1C($sp)
.L2A0:
/* 02A0 */ addiu  $at, $zero, 0x3B
/* 02A4 */ beq    $v1, $at, .L2BC
/* 02A8 */ addiu  $at, $zero, 0x2DB
/* 02AC */ beq    $v1, $at, .L2BC
/* 02B0 */ addiu  $at, $zero, 0x313
/* 02B4 */ bnel   $v1, $at, .L820
/* 02B8 */ lw     $ra, 0x1C($sp)
.L2BC:
/* 02BC */ lw     $a0, 0x2C($sp)
.L2C0:
/* 02C0 */ addiu  $a1, $zero, 0xF
/* 02C4 */ lw     $t8, 0x68($a0)
/* 02C8 */ lw     $t9, 0x0($t8)
/* 02CC */ lw     $t9, 0x10C($t9)
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ lw     $t0, 0x68($v0)
/* 02DC */ lw     $gp, 0x18($sp)
/* 02E0 */ or     $a0, $v0, $zero
/* 02E4 */ lw     $t1, 0x0($t0)
/* 02E8 */ lw     $a1, 0x38($sp)
/* 02EC */ lw     $t9, 0x28($t1)
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ b      .L81C
/* 02FC */ lw     $gp, 0x18($sp)
.L300:
/* 0300 */ lw     $a0, 0x2C($sp)
/* 0304 */ addiu  $a1, $zero, 0x10
/* 0308 */ lw     $t3, 0x68($a0)
/* 030C */ lw     $t4, 0x0($t3)
/* 0310 */ lw     $t9, 0x10C($t4)
/* 0314 */ jalr   $t9
/* 0318 */ nop
/* 031C */ lw     $t5, 0x68($v0)
/* 0320 */ lw     $gp, 0x18($sp)
/* 0324 */ or     $a0, $v0, $zero
/* 0328 */ lw     $t7, 0x0($t5)
/* 032C */ lw     $a1, 0x38($sp)
/* 0330 */ lw     $t9, 0x28($t7)
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ b      .L81C
/* 0340 */ lw     $gp, 0x18($sp)
.L344:
/* 0344 */ lw     $t9, GOT_objPopMessage($gp)
/* 0348 */ lw     $a0, 0x38($sp)
/* 034C */ or     $a3, $zero, $zero
/* 0350 */ jalr   $t9
/* 0354 */ sw     $v1, 0x28($sp)
/* 0358 */ beqz   $v0, .L738
/* 035C */ lw     $gp, 0x18($sp)
.L360:
/* 0360 */ lw     $t6, 0x34($sp)
/* 0364 */ lui    $at, 0x7
/* 0368 */ ori    $at, $at, 0xB
/* 036C */ bne    $t6, $at, .L71C
/* 0370 */ addiu  $a1, $sp, 0x34
/* 0374 */ lw     $t8, 0x38($sp)
/* 0378 */ lh     $v1, 0x46($t8)
/* 037C */ slti   $at, $v1, 0x314
/* 0380 */ bnez   $at, .L3CC
/* 0384 */ slti   $at, $v1, 0x315
/* 0388 */ bnez   $at, .L3B8
/* 038C */ addiu  $t0, $v1, -0x400
/* 0390 */ sltiu  $at, $t0, 0x25
/* 0394 */ beql   $at, $zero, .L710
/* 0398 */ lw     $t6, 0x28($sp)
/* 039C */ lw     $at, GOT_ro($gp)
/* 03A0 */ sll    $t0, $t0, 2
/* 03A4 */ addu   $at, $at, $t0
/* 03A8 */ lw     $t0, %lo(jtbl_12C)($at)
/* 03AC */ addu   $t0, $t0, $gp
/* 03B0 */ jr     $t0
/* 03B4 */ nop
.L3B8:
/* 03B8 */ addiu  $at, $zero, 0x314
/* 03BC */ beql   $v1, $at, .L3EC
/* 03C0 */ lw     $a0, 0x2C($sp)
/* 03C4 */ b      .L710
/* 03C8 */ lw     $t6, 0x28($sp)
.L3CC:
/* 03CC */ addiu  $at, $zero, 0x3B
/* 03D0 */ beq    $v1, $at, .L3E8
/* 03D4 */ addiu  $at, $zero, 0x2DB
/* 03D8 */ beq    $v1, $at, .L3E8
/* 03DC */ addiu  $at, $zero, 0x313
/* 03E0 */ bnel   $v1, $at, .L710
/* 03E4 */ lw     $t6, 0x28($sp)
.L3E8:
/* 03E8 */ lw     $a0, 0x2C($sp)
.L3EC:
/* 03EC */ addiu  $a1, $zero, 0xF
/* 03F0 */ lw     $t1, 0x68($a0)
/* 03F4 */ lw     $t2, 0x0($t1)
/* 03F8 */ lw     $t9, 0x10C($t2)
/* 03FC */ jalr   $t9
/* 0400 */ nop
/* 0404 */ lw     $t3, 0x38($sp)
/* 0408 */ lw     $gp, 0x18($sp)
/* 040C */ or     $a0, $v0, $zero
/* 0410 */ lh     $v1, 0x46($t3)
/* 0414 */ slti   $at, $v1, 0x314
/* 0418 */ bnez   $at, .L464
/* 041C */ addiu  $t4, $v1, -0x41A
/* 0420 */ slti   $at, $v1, 0x315
/* 0424 */ bnez   $at, .L450
/* 0428 */ sltiu  $at, $t4, 0x7
/* 042C */ beql   $at, $zero, .L710
/* 0430 */ lw     $t6, 0x28($sp)
/* 0434 */ lw     $at, GOT_ro($gp)
/* 0438 */ sll    $t4, $t4, 2
/* 043C */ addu   $at, $at, $t4
/* 0440 */ lw     $t4, %lo(jtbl_1C0)($at)
/* 0444 */ addu   $t4, $t4, $gp
/* 0448 */ jr     $t4
/* 044C */ nop
.L450:
/* 0450 */ addiu  $at, $zero, 0x314
/* 0454 */ beql   $v1, $at, .L4EC
/* 0458 */ lw     $t2, 0x68($a0)
/* 045C */ b      .L710
/* 0460 */ lw     $t6, 0x28($sp)
.L464:
/* 0464 */ addiu  $at, $zero, 0x3B
/* 0468 */ beq    $v1, $at, .L4A8
/* 046C */ addiu  $at, $zero, 0x2DB
/* 0470 */ beq    $v1, $at, .L568
/* 0474 */ addiu  $at, $zero, 0x313
/* 0478 */ beql   $v1, $at, .L52C
/* 047C */ lw     $t7, 0x68($a0)
/* 0480 */ b      .L710
/* 0484 */ lw     $t6, 0x28($sp)
.L488:
/* 0488 */ lw     $t5, 0x68($a0)
/* 048C */ addiu  $a1, $zero, 0x1
/* 0490 */ lw     $t7, 0x0($t5)
/* 0494 */ lw     $t9, 0x30($t7)
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ b      .L70C
/* 04A4 */ lw     $gp, 0x18($sp)
.L4A8:
/* 04A8 */ lw     $t6, 0x68($a0)
/* 04AC */ addiu  $a1, $zero, 0x2
/* 04B0 */ lw     $t8, 0x0($t6)
/* 04B4 */ lw     $t9, 0x30($t8)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ b      .L70C
/* 04C4 */ lw     $gp, 0x18($sp)
.L4C8:
/* 04C8 */ lw     $t0, 0x68($a0)
/* 04CC */ addiu  $a1, $zero, 0x4
/* 04D0 */ lw     $t1, 0x0($t0)
/* 04D4 */ lw     $t9, 0x30($t1)
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ b      .L70C
/* 04E4 */ lw     $gp, 0x18($sp)
/* 04E8 */ lw     $t2, 0x68($a0)
.L4EC:
/* 04EC */ addiu  $a1, $zero, 0x8
/* 04F0 */ lw     $t3, 0x0($t2)
/* 04F4 */ lw     $t9, 0x30($t3)
/* 04F8 */ jalr   $t9
/* 04FC */ nop
/* 0500 */ b      .L70C
/* 0504 */ lw     $gp, 0x18($sp)
.L508:
/* 0508 */ lw     $t4, 0x68($a0)
/* 050C */ addiu  $a1, $zero, 0x10
/* 0510 */ lw     $t5, 0x0($t4)
/* 0514 */ lw     $t9, 0x30($t5)
/* 0518 */ jalr   $t9
/* 051C */ nop
/* 0520 */ b      .L70C
/* 0524 */ lw     $gp, 0x18($sp)
/* 0528 */ lw     $t7, 0x68($a0)
.L52C:
/* 052C */ addiu  $a1, $zero, 0x20
/* 0530 */ lw     $t6, 0x0($t7)
/* 0534 */ lw     $t9, 0x30($t6)
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ b      .L70C
/* 0544 */ lw     $gp, 0x18($sp)
.L548:
/* 0548 */ lw     $t8, 0x68($a0)
/* 054C */ addiu  $a1, $zero, 0x40
/* 0550 */ lw     $t0, 0x0($t8)
/* 0554 */ lw     $t9, 0x30($t0)
/* 0558 */ jalr   $t9
/* 055C */ nop
/* 0560 */ b      .L70C
/* 0564 */ lw     $gp, 0x18($sp)
.L568:
/* 0568 */ lw     $t1, 0x68($a0)
/* 056C */ addiu  $a1, $zero, 0x80
/* 0570 */ lw     $t2, 0x0($t1)
/* 0574 */ lw     $t9, 0x30($t2)
/* 0578 */ jalr   $t9
/* 057C */ nop
/* 0580 */ b      .L70C
/* 0584 */ lw     $gp, 0x18($sp)
.L588:
/* 0588 */ lw     $t3, 0x68($a0)
/* 058C */ addiu  $a1, $zero, 0x100
/* 0590 */ lw     $t4, 0x0($t3)
/* 0594 */ lw     $t9, 0x30($t4)
/* 0598 */ jalr   $t9
/* 059C */ nop
/* 05A0 */ b      .L70C
/* 05A4 */ lw     $gp, 0x18($sp)
.L5A8:
/* 05A8 */ lw     $t5, 0x68($a0)
/* 05AC */ addiu  $a1, $zero, 0x200
/* 05B0 */ lw     $t7, 0x0($t5)
/* 05B4 */ lw     $t9, 0x30($t7)
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ b      .L70C
/* 05C4 */ lw     $gp, 0x18($sp)
.L5C8:
/* 05C8 */ lw     $t6, 0x68($a0)
/* 05CC */ addiu  $a1, $zero, 0x400
/* 05D0 */ lw     $t8, 0x0($t6)
/* 05D4 */ lw     $t9, 0x30($t8)
/* 05D8 */ jalr   $t9
/* 05DC */ nop
/* 05E0 */ b      .L70C
/* 05E4 */ lw     $gp, 0x18($sp)
.L5E8:
/* 05E8 */ lw     $a0, 0x2C($sp)
/* 05EC */ addiu  $a1, $zero, 0x10
/* 05F0 */ lw     $t0, 0x68($a0)
/* 05F4 */ lw     $t1, 0x0($t0)
/* 05F8 */ lw     $t9, 0x10C($t1)
/* 05FC */ jalr   $t9
/* 0600 */ nop
/* 0604 */ lw     $t2, 0x38($sp)
/* 0608 */ addiu  $at, $zero, 0x400
/* 060C */ lw     $gp, 0x18($sp)
/* 0610 */ lh     $v1, 0x46($t2)
/* 0614 */ or     $a0, $v0, $zero
/* 0618 */ beq    $v1, $at, .L650
/* 061C */ addiu  $at, $zero, 0x401
/* 0620 */ beq    $v1, $at, .L6B0
/* 0624 */ addiu  $at, $zero, 0x421
/* 0628 */ beq    $v1, $at, .L670
/* 062C */ addiu  $at, $zero, 0x422
/* 0630 */ beq    $v1, $at, .L6D0
/* 0634 */ addiu  $at, $zero, 0x423
/* 0638 */ beq    $v1, $at, .L690
/* 063C */ addiu  $at, $zero, 0x424
/* 0640 */ beql   $v1, $at, .L6F4
/* 0644 */ lw     $t4, 0x68($a0)
/* 0648 */ b      .L710
/* 064C */ lw     $t6, 0x28($sp)
.L650:
/* 0650 */ lw     $t3, 0x68($a0)
/* 0654 */ addiu  $a1, $zero, 0x1
/* 0658 */ lw     $t4, 0x0($t3)
/* 065C */ lw     $t9, 0x30($t4)
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ b      .L70C
/* 066C */ lw     $gp, 0x18($sp)
.L670:
/* 0670 */ lw     $t5, 0x68($a0)
/* 0674 */ addiu  $a1, $zero, 0x2
/* 0678 */ lw     $t7, 0x0($t5)
/* 067C */ lw     $t9, 0x30($t7)
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ b      .L70C
/* 068C */ lw     $gp, 0x18($sp)
.L690:
/* 0690 */ lw     $t6, 0x68($a0)
/* 0694 */ addiu  $a1, $zero, 0x4
/* 0698 */ lw     $t8, 0x0($t6)
/* 069C */ lw     $t9, 0x30($t8)
/* 06A0 */ jalr   $t9
/* 06A4 */ nop
/* 06A8 */ b      .L70C
/* 06AC */ lw     $gp, 0x18($sp)
.L6B0:
/* 06B0 */ lw     $t0, 0x68($a0)
/* 06B4 */ addiu  $a1, $zero, 0x8
/* 06B8 */ lw     $t1, 0x0($t0)
/* 06BC */ lw     $t9, 0x30($t1)
/* 06C0 */ jalr   $t9
/* 06C4 */ nop
/* 06C8 */ b      .L70C
/* 06CC */ lw     $gp, 0x18($sp)
.L6D0:
/* 06D0 */ lw     $t2, 0x68($a0)
/* 06D4 */ addiu  $a1, $zero, 0x10
/* 06D8 */ lw     $t3, 0x0($t2)
/* 06DC */ lw     $t9, 0x30($t3)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ b      .L70C
/* 06EC */ lw     $gp, 0x18($sp)
/* 06F0 */ lw     $t4, 0x68($a0)
.L6F4:
/* 06F4 */ addiu  $a1, $zero, 0x20
/* 06F8 */ lw     $t5, 0x0($t4)
/* 06FC */ lw     $t9, 0x30($t5)
/* 0700 */ jalr   $t9
/* 0704 */ nop
/* 0708 */ lw     $gp, 0x18($sp)
.L70C:
/* 070C */ lw     $t6, 0x28($sp)
.L710:
/* 0710 */ addiu  $t7, $zero, 0x1
/* 0714 */ b      .L81C
/* 0718 */ sb     $t7, 0x1($t6)
.L71C:
/* 071C */ lw     $t9, GOT_objPopMessage($gp)
/* 0720 */ lw     $a0, 0x38($sp)
/* 0724 */ or     $a2, $zero, $zero
/* 0728 */ jalr   $t9
/* 072C */ or     $a3, $zero, $zero
/* 0730 */ bnez   $v0, .L360
/* 0734 */ lw     $gp, 0x18($sp)
.L738:
/* 0738 */ lw     $t8, 0x38($sp)
/* 073C */ lh     $v1, 0x46($t8)
/* 0740 */ slti   $at, $v1, 0x314
/* 0744 */ bnez   $at, .L790
/* 0748 */ slti   $at, $v1, 0x315
/* 074C */ bnez   $at, .L77C
/* 0750 */ addiu  $t0, $v1, -0x400
/* 0754 */ sltiu  $at, $t0, 0x25
/* 0758 */ beql   $at, $zero, .L7DC
/* 075C */ lw     $t1, 0x38($sp)
/* 0760 */ lw     $at, GOT_ro($gp)
/* 0764 */ sll    $t0, $t0, 2
/* 0768 */ addu   $at, $at, $t0
/* 076C */ lw     $t0, %lo(jtbl_1DC)($at)
/* 0770 */ addu   $t0, $t0, $gp
/* 0774 */ jr     $t0
/* 0778 */ nop
.L77C:
/* 077C */ addiu  $at, $zero, 0x314
/* 0780 */ beql   $v1, $at, .L7DC
/* 0784 */ lw     $t1, 0x38($sp)
/* 0788 */ b      .L7DC
/* 078C */ lw     $t1, 0x38($sp)
.L790:
/* 0790 */ addiu  $at, $zero, 0x3B
/* 0794 */ beq    $v1, $at, .L7D8
/* 0798 */ addiu  $at, $zero, 0x2DB
/* 079C */ beq    $v1, $at, .L7D8
/* 07A0 */ addiu  $at, $zero, 0x313
/* 07A4 */ beql   $v1, $at, .L7DC
/* 07A8 */ lw     $t1, 0x38($sp)
/* 07AC */ b      .L7DC
/* 07B0 */ lw     $t1, 0x38($sp)
.L7B4:
/* 07B4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 07B8 */ lw     $a2, GOT_D_8008C958($gp)
/* 07BC */ lui    $a1, 0x3C23
/* 07C0 */ ori    $a1, $a1, 0xD70A
/* 07C4 */ lw     $a0, 0x38($sp)
/* 07C8 */ or     $a3, $zero, $zero
/* 07CC */ jalr   $t9
/* 07D0 */ lw     $a2, 0x0($a2)
/* 07D4 */ lw     $gp, 0x18($sp)
.L7D8:
/* 07D8 */ lw     $t1, 0x38($sp)
.L7DC:
/* 07DC */ lbu    $t2, 0xAF($t1)
/* 07E0 */ andi   $t3, $t2, 0x1
/* 07E4 */ beql   $t3, $zero, .L820
/* 07E8 */ lw     $ra, 0x1C($sp)
/* 07EC */ lw     $t9, GOT_objGetPlayer($gp)
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ lui    $a1, 0x7
/* 0800 */ ori    $a1, $a1, 0xA
/* 0804 */ lw     $t9, GOT_objSendMessage($gp)
/* 0808 */ or     $a0, $v0, $zero
/* 080C */ lw     $a2, 0x38($sp)
/* 0810 */ jalr   $t9
/* 0814 */ addiu  $a3, $zero, 0x95
/* 0818 */ lw     $gp, 0x18($sp)
.L81C:
/* 081C */ lw     $ra, 0x1C($sp)
.L820:
/* 0820 */ addiu  $sp, $sp, 0x38
/* 0824 */ jr     $ra
/* 0828 */ nop

# export 2
glabel foodbag_update
/* 082C */ sw     $a0, 0x0($sp)
/* 0830 */ jr     $ra
/* 0834 */ nop

# export 3
glabel foodbag_print
/* 0838 */ sw     $a0, 0x0($sp)
/* 083C */ sw     $a1, 0x4($sp)
/* 0840 */ sw     $a2, 0x8($sp)
/* 0844 */ sw     $a3, 0xC($sp)
/* 0848 */ jr     $ra
/* 084C */ nop

# export 4
glabel foodbag_free
/* 0850 */ sw     $a0, 0x0($sp)
/* 0854 */ sw     $a1, 0x4($sp)
/* 0858 */ jr     $ra
/* 085C */ nop

# export 5
glabel foodbag_getModelFlags
/* 0860 */ sw     $a0, 0x0($sp)
/* 0864 */ or     $v0, $zero, $zero
/* 0868 */ jr     $ra
/* 086C */ nop

# export 6
glabel foodbag_getStateSize
/* 0870 */ sw     $a0, 0x0($sp)
/* 0874 */ sw     $a1, 0x4($sp)
/* 0878 */ addiu  $v0, $zero, 0x2
/* 087C */ jr     $ra
/* 0880 */ nop

# returns byte 1 of its state
# export 7
glabel foodbag_getField1
/* 0884 */ sw     $a1, 0x4($sp)
/* 0888 */ lw     $v1, 0xB8($a0)
/* 088C */ lbu    $v0, 0x1($v1)
/* 0890 */ jr     $ra
/* 0894 */ nop
/* 0898 */ nop
/* 089C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
jtbl_4:
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
    .gpword .LD4
jtbl_98:
    .gpword .L300
    .gpword .L300
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L81C
    .gpword .L2BC
    .gpword .L2BC
    .gpword .L2BC
    .gpword .L2BC
    .gpword .L2BC
    .gpword .L2BC
    .gpword .L2BC
    .gpword .L300
    .gpword .L300
    .gpword .L300
    .gpword .L300
jtbl_12C:
    .gpword .L5E8
    .gpword .L5E8
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L70C
    .gpword .L3E8
    .gpword .L3E8
    .gpword .L3E8
    .gpword .L3E8
    .gpword .L3E8
    .gpword .L3E8
    .gpword .L3E8
    .gpword .L5E8
    .gpword .L5E8
    .gpword .L5E8
    .gpword .L5E8
jtbl_1C0:
    .gpword .L488
    .gpword .L4C8
    .gpword .L508
    .gpword .L548
    .gpword .L588
    .gpword .L5A8
    .gpword .L5C8
jtbl_1DC:
    .gpword .L7D8
    .gpword .L7B4
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7D8
    .gpword .L7B4
    .gpword .L7D8
    .gpword .L7B4
