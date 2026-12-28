# DLL 598 (id 0x8185): WM_Wizard (objects: WM_Wizard)
# text 0x14A0, rodata 0x60, data 0x170, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WM_Wizard_ctor
dll_dtor   WM_Wizard_dtor
dll_export WM_Wizard_setup  # 0
dll_export WM_Wizard_control  # 1
dll_export WM_Wizard_update  # 2
dll_export WM_Wizard_print  # 3
dll_export WM_Wizard_free  # 4
dll_export WM_Wizard_getModelFlags  # 5
dll_export WM_Wizard_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objReactToHit, 0x14
got_import gDLL_gameplay, 0x18
got_import objDrawModel, 0x1C
got_import objGetPlayer, 0x20
got_import bitTableSet, 0x24
got_import objSetAnim, 0x28
got_import D_8008C950, 0x2C
got_import objAdvanceAnim, 0x30
got_import joyMaskButtons, 0x34
got_import D_8008C958, 0x38
got_import mathRnd, 0x3C
got_import gDLL_amsfx, 0x40
got_import gDLL_animseq, 0x44
got_import gDLL_hud, 0x48
got_import arctan2f, 0x4C
got_import diPrintf, 0x50
got_import sqrtf, 0x54
got_import objCalcAnimSpeed, 0x58
dll_gp_relocs
    .word WM_Wizard_setup
    .word WM_Wizard_control
    .word WM_Wizard_print
    .word WM_Wizard_seqCallback
    .word WM_Wizard_seqCallbackAct1
    .word WM_Wizard_seqCallbackAct6
    .word WM_Wizard_controlAct1
    .word WM_Wizard_controlAct2
    .word WM_Wizard_controlAct4
    .word WM_Wizard_controlAct6
dll_data_relocs
dll_got_end

dll_text

glabel WM_Wizard_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WM_Wizard_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WM_Wizard_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a2, 0x30($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $zero, 0xDC($a2)
/* 0040 */ lb     $t6, 0x18($a1)
/* 0044 */ lw     $t8, GOT_text($gp)
/* 0048 */ lw     $v1, 0xB8($a2)
/* 004C */ sll    $t7, $t6, 8
/* 0050 */ addiu  $t8, $t8, %lo(WM_Wizard_seqCallback)
/* 0054 */ sh     $t7, 0x0($a2)
/* 0058 */ sw     $t8, 0xBC($a2)
/* 005C */ lh     $t9, 0x0($a1)
/* 0060 */ sw     $zero, 0x1C($v1)
/* 0064 */ sh     $zero, 0x18($v1)
/* 0068 */ sb     $t9, 0x28($v1)
/* 006C */ lwc1   $f4, 0x8($a1)
/* 0070 */ addiu  $a0, $zero, 0xD0
/* 0074 */ swc1   $f4, 0x0($v1)
/* 0078 */ lwc1   $f6, 0xC($a1)
/* 007C */ swc1   $f6, 0x4($v1)
/* 0080 */ lwc1   $f8, 0x10($a1)
/* 0084 */ swc1   $f8, 0x8($v1)
/* 0088 */ lw     $t9, GOT_bitTableGet($gp)
/* 008C */ sw     $v1, 0x24($sp)
/* 0090 */ jalr   $t9
/* 0094 */ nop
/* 0098 */ lw     $v1, 0x24($sp)
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ lui    $at, 0x3F80
/* 00A4 */ mtc1   $zero, $f10
/* 00A8 */ mtc1   $at, $f16
/* 00AC */ addiu  $t0, $zero, 0x1
/* 00B0 */ addiu  $t1, $zero, 0xC
/* 00B4 */ addiu  $t2, $zero, 0x12C
/* 00B8 */ sb     $v0, 0x26($v1)
/* 00BC */ sb     $zero, 0x29($v1)
/* 00C0 */ sb     $t0, 0x24($v1)
/* 00C4 */ sb     $t1, 0x25($v1)
/* 00C8 */ sh     $t2, 0x20($v1)
/* 00CC */ swc1   $f10, 0xC($v1)
/* 00D0 */ swc1   $f16, 0x14($v1)
/* 00D4 */ lw     $ra, 0x1C($sp)
/* 00D8 */ addiu  $sp, $sp, 0x28
/* 00DC */ jr     $ra
/* 00E0 */ nop

# export 1
glabel WM_Wizard_control
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x30
/* 00F4 */ sw     $s0, 0x1C($sp)
/* 00F8 */ or     $s0, $a0, $zero
/* 00FC */ sw     $ra, 0x24($sp)
/* 0100 */ sw     $gp, 0x20($sp)
/* 0104 */ lw     $v1, 0xB8($s0)
/* 0108 */ or     $a0, $s0, $zero
/* 010C */ addiu  $a2, $zero, 0xB
/* 0110 */ lbu    $t6, 0x24($v1)
/* 0114 */ or     $v0, $zero, $zero
/* 0118 */ addiu  $t8, $v1, 0x10
/* 011C */ andi   $t7, $t6, 0x80
/* 0120 */ beqz   $t7, .L130
/* 0124 */ nop
/* 0128 */ b      .L130
/* 012C */ addiu  $v0, $zero, 0x1
.L130:
/* 0130 */ lw     $t9, GOT_objReactToHit($gp)
/* 0134 */ lw     $a1, GOT_data($gp)
/* 0138 */ andi   $a3, $v0, 0xFF
/* 013C */ sw     $t8, 0x10($sp)
/* 0140 */ sw     $v1, 0x2C($sp)
/* 0144 */ jalr   $t9
/* 0148 */ addiu  $a1, $a1, %lo(data_0)
/* 014C */ lw     $gp, 0x20($sp)
/* 0150 */ beqz   $v0, .L168
/* 0154 */ lw     $v1, 0x2C($sp)
/* 0158 */ lbu    $t9, 0x24($v1)
/* 015C */ ori    $t0, $t9, 0x80
/* 0160 */ b      .L224
/* 0164 */ sb     $t0, 0x24($v1)
.L168:
/* 0168 */ lbu    $t1, 0x24($v1)
/* 016C */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 0170 */ andi   $t2, $t1, 0xFF7F
/* 0174 */ sb     $t2, 0x24($v1)
/* 0178 */ lw     $t3, 0x0($t3)
/* 017C */ lb     $a0, 0xAC($s0)
/* 0180 */ lw     $t4, 0x0($t3)
/* 0184 */ lw     $t9, 0x40($t4)  # gDLL_gameplay[15]
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ sltiu  $at, $v0, 0x7
/* 0194 */ beqz   $at, .L224
/* 0198 */ lw     $gp, 0x20($sp)
/* 019C */ lw     $at, GOT_ro($gp)
/* 01A0 */ sll    $t5, $v0, 2
/* 01A4 */ addu   $at, $at, $t5
/* 01A8 */ lw     $t5, %lo(jtbl_C)($at)
/* 01AC */ addu   $t5, $t5, $gp
/* 01B0 */ jr     $t5
/* 01B4 */ nop
.L1B8:
/* 01B8 */ lw     $t9, GOT_text($gp)
/* 01BC */ or     $a0, $s0, $zero
/* 01C0 */ addiu  $t9, $t9, %lo(WM_Wizard_controlAct1)
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ b      .L224
/* 01D0 */ lw     $gp, 0x20($sp)
.L1D4:
/* 01D4 */ lw     $t9, GOT_text($gp)
/* 01D8 */ or     $a0, $s0, $zero
/* 01DC */ addiu  $t9, $t9, %lo(WM_Wizard_controlAct2)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ b      .L224
/* 01EC */ lw     $gp, 0x20($sp)
.L1F0:
/* 01F0 */ lw     $t9, GOT_text($gp)
/* 01F4 */ or     $a0, $s0, $zero
/* 01F8 */ addiu  $t9, $t9, %lo(WM_Wizard_controlAct4)
/* 01FC */ jalr   $t9
/* 0200 */ nop
/* 0204 */ b      .L224
/* 0208 */ lw     $gp, 0x20($sp)
.L20C:
/* 020C */ lw     $t9, GOT_text($gp)
/* 0210 */ or     $a0, $s0, $zero
/* 0214 */ addiu  $t9, $t9, %lo(WM_Wizard_controlAct6)
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x20($sp)
.L224:
/* 0224 */ lw     $ra, 0x24($sp)
/* 0228 */ lw     $s0, 0x1C($sp)
/* 022C */ addiu  $sp, $sp, 0x30
/* 0230 */ jr     $ra
/* 0234 */ nop

# export 2
glabel WM_Wizard_update
/* 0238 */ sw     $a0, 0x0($sp)
/* 023C */ jr     $ra
/* 0240 */ nop

# export 3
glabel WM_Wizard_print
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x28
/* 0254 */ sw     $ra, 0x24($sp)
/* 0258 */ sw     $gp, 0x20($sp)
/* 025C */ sw     $a0, 0x28($sp)
/* 0260 */ sw     $a1, 0x2C($sp)
/* 0264 */ sw     $a2, 0x30($sp)
/* 0268 */ sw     $a3, 0x34($sp)
/* 026C */ lb     $t6, 0x3F($sp)
/* 0270 */ beql   $t6, $zero, .L324
/* 0274 */ lw     $ra, 0x24($sp)
/* 0278 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 027C */ lw     $t7, 0x28($sp)
/* 0280 */ lw     $t8, 0x0($t8)
/* 0284 */ lb     $a0, 0xAC($t7)
/* 0288 */ lw     $t9, 0x0($t8)
/* 028C */ lw     $t9, 0x40($t9)  # gDLL_gameplay[15]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ addiu  $at, $zero, 0x4
/* 029C */ bne    $v0, $at, .L2F0
/* 02A0 */ lw     $gp, 0x20($sp)
/* 02A4 */ lw     $t9, GOT_bitTableGet($gp)
/* 02A8 */ addiu  $a0, $zero, 0x2BD
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ beqz   $v0, .L320
/* 02B8 */ lw     $gp, 0x20($sp)
/* 02BC */ lw     $t9, GOT_objDrawModel($gp)
/* 02C0 */ lui    $at, 0x3F80
/* 02C4 */ mtc1   $at, $f4
/* 02C8 */ lw     $t0, 0x38($sp)
/* 02CC */ lw     $a0, 0x28($sp)
/* 02D0 */ lw     $a1, 0x2C($sp)
/* 02D4 */ lw     $a2, 0x30($sp)
/* 02D8 */ lw     $a3, 0x34($sp)
/* 02DC */ sw     $t0, 0x10($sp)
/* 02E0 */ jalr   $t9
/* 02E4 */ swc1   $f4, 0x14($sp)
/* 02E8 */ b      .L320
/* 02EC */ lw     $gp, 0x20($sp)
.L2F0:
/* 02F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 02F4 */ lui    $at, 0x3F80
/* 02F8 */ mtc1   $at, $f6
/* 02FC */ lw     $t1, 0x38($sp)
/* 0300 */ lw     $a0, 0x28($sp)
/* 0304 */ lw     $a1, 0x2C($sp)
/* 0308 */ lw     $a2, 0x30($sp)
/* 030C */ lw     $a3, 0x34($sp)
/* 0310 */ sw     $t1, 0x10($sp)
/* 0314 */ jalr   $t9
/* 0318 */ swc1   $f6, 0x14($sp)
/* 031C */ lw     $gp, 0x20($sp)
.L320:
/* 0320 */ lw     $ra, 0x24($sp)
.L324:
/* 0324 */ addiu  $sp, $sp, 0x28
/* 0328 */ jr     $ra
/* 032C */ nop

# export 4
glabel WM_Wizard_free
/* 0330 */ sw     $a0, 0x0($sp)
/* 0334 */ sw     $a1, 0x4($sp)
/* 0338 */ jr     $ra
/* 033C */ nop

# export 5
glabel WM_Wizard_getModelFlags
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ addiu  $v0, $zero, 0x1
/* 0348 */ jr     $ra
/* 034C */ nop

# export 6
glabel WM_Wizard_getStateSize
/* 0350 */ sw     $a0, 0x0($sp)
/* 0354 */ sw     $a1, 0x4($sp)
/* 0358 */ addiu  $v0, $zero, 0x2C
/* 035C */ jr     $ra
/* 0360 */ nop

# sequence callback; hands on to one function per act of the map
glabel WM_Wizard_seqCallback
/* 0364 */ lui    $gp, 0x0
/* 0368 */ ori    $gp, $gp, 0x0
/* 036C */ nop
/* 0370 */ addiu  $sp, $sp, -0x20
/* 0374 */ sw     $s0, 0x14($sp)
/* 0378 */ sw     $a3, 0x2C($sp)
/* 037C */ sll    $t6, $a3, 24
/* 0380 */ sra    $a3, $t6, 24
/* 0384 */ or     $s0, $a0, $zero
/* 0388 */ sw     $ra, 0x1C($sp)
/* 038C */ sw     $gp, 0x18($sp)
/* 0390 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 0394 */ lb     $a0, 0xAC($s0)
/* 0398 */ sb     $a3, 0x2F($sp)
/* 039C */ lw     $t8, 0x0($t8)
/* 03A0 */ sw     $a2, 0x28($sp)
/* 03A4 */ sw     $a1, 0x24($sp)
/* 03A8 */ lw     $t9, 0x0($t8)
/* 03AC */ lw     $t9, 0x40($t9)  # gDLL_gameplay[15]
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ sltiu  $at, $v0, 0x7
/* 03BC */ lw     $gp, 0x18($sp)
/* 03C0 */ lw     $a1, 0x24($sp)
/* 03C4 */ lw     $a2, 0x28($sp)
/* 03C8 */ beqz   $at, .L458
/* 03CC */ lb     $a3, 0x2F($sp)
/* 03D0 */ lw     $at, GOT_ro($gp)
/* 03D4 */ sll    $t0, $v0, 2
/* 03D8 */ addu   $at, $at, $t0
/* 03DC */ lw     $t0, %lo(jtbl_28)($at)
/* 03E0 */ addu   $t0, $t0, $gp
/* 03E4 */ jr     $t0
/* 03E8 */ nop
.L3EC:
/* 03EC */ lw     $t9, GOT_text($gp)
/* 03F0 */ or     $a0, $s0, $zero
/* 03F4 */ addiu  $t9, $t9, %lo(WM_Wizard_seqCallbackAct1)
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ b      .L458
/* 0404 */ lw     $gp, 0x18($sp)
.L408:
/* 0408 */ lw     $t9, GOT_text($gp)
/* 040C */ or     $a0, $s0, $zero
/* 0410 */ addiu  $t9, $t9, %lo(WM_Wizard_emptyAct)
/* 0414 */ jalr   $t9
/* 0418 */ nop
/* 041C */ b      .L458
/* 0420 */ lw     $gp, 0x18($sp)
.L424:
/* 0424 */ lw     $t9, GOT_text($gp)
/* 0428 */ or     $a0, $s0, $zero
/* 042C */ addiu  $t9, $t9, %lo(WM_Wizard_seqCallbackAct4)
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ b      .L458
/* 043C */ lw     $gp, 0x18($sp)
.L440:
/* 0440 */ lw     $t9, GOT_text($gp)
/* 0444 */ or     $a0, $s0, $zero
/* 0448 */ addiu  $t9, $t9, %lo(WM_Wizard_seqCallbackAct6)
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x18($sp)
.L458:
/* 0458 */ or     $v0, $zero, $zero
/* 045C */ lw     $ra, 0x1C($sp)
/* 0460 */ lw     $s0, 0x14($sp)
/* 0464 */ addiu  $sp, $sp, 0x20
/* 0468 */ jr     $ra
/* 046C */ nop

# act 1: events set bit 0xD0 or give the player 5 of something
glabel WM_Wizard_seqCallbackAct1
/* 0470 */ lui    $gp, 0x0
/* 0474 */ ori    $gp, $gp, 0x0
/* 0478 */ nop
/* 047C */ addiu  $sp, $sp, -0x40
/* 0480 */ sw     $s3, 0x20($sp)
/* 0484 */ sw     $s2, 0x1C($sp)
/* 0488 */ or     $s2, $a2, $zero
/* 048C */ or     $s3, $a0, $zero
/* 0490 */ sw     $ra, 0x3C($sp)
/* 0494 */ sw     $fp, 0x38($sp)
/* 0498 */ sw     $gp, 0x34($sp)
/* 049C */ sw     $s7, 0x30($sp)
/* 04A0 */ sw     $s6, 0x2C($sp)
/* 04A4 */ sw     $s5, 0x28($sp)
/* 04A8 */ sw     $s4, 0x24($sp)
/* 04AC */ sw     $s1, 0x18($sp)
/* 04B0 */ sw     $s0, 0x14($sp)
/* 04B4 */ sw     $a1, 0x44($sp)
/* 04B8 */ sw     $a3, 0x4C($sp)
/* 04BC */ lw     $t9, GOT_objGetPlayer($gp)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ lbu    $t6, 0xAF($s3)
/* 04CC */ lw     $gp, 0x34($sp)
/* 04D0 */ or     $s0, $v0, $zero
/* 04D4 */ ori    $t7, $t6, 0x8
/* 04D8 */ sb     $t7, 0xAF($s3)
/* 04DC */ lbu    $v1, 0x98($s2)
/* 04E0 */ lw     $s5, 0xB8($s3)
/* 04E4 */ or     $s1, $zero, $zero
/* 04E8 */ blez   $v1, .L5DC
/* 04EC */ addiu  $fp, $zero, 0x3
/* 04F0 */ addiu  $s7, $zero, 0x1
/* 04F4 */ addiu  $s6, $zero, 0x4
/* 04F8 */ addiu  $s4, $zero, 0x2
/* 04FC */ addiu  $s3, $zero, 0x1
/* 0500 */ lbu    $v0, 0x27($s5)
.L504:
/* 0504 */ addu   $t8, $s2, $s1
/* 0508 */ bne    $s3, $v0, .L544
/* 050C */ nop
/* 0510 */ lbu    $t9, 0x8E($t8)
/* 0514 */ bnel   $s6, $t9, .L5D0
/* 0518 */ addiu  $s1, $s1, 0x1
/* 051C */ lw     $t0, 0x68($s0)
/* 0520 */ or     $a0, $s0, $zero
/* 0524 */ addiu  $a1, $zero, 0x5
/* 0528 */ lw     $t1, 0x0($t0)
/* 052C */ lw     $t9, 0x3C($t1)
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lw     $gp, 0x34($sp)
/* 053C */ b      .L5CC
/* 0540 */ lbu    $v1, 0x98($s2)
.L544:
/* 0544 */ beq    $s4, $v0, .L5CC
/* 0548 */ addu   $t2, $s2, $s1
/* 054C */ lbu    $v0, 0x8E($t2)
/* 0550 */ bne    $s3, $v0, .L57C
/* 0554 */ nop
/* 0558 */ lw     $t9, GOT_bitTableSet($gp)
/* 055C */ addiu  $a0, $zero, 0xD0
/* 0560 */ or     $a1, $s7, $zero
/* 0564 */ jalr   $t9
/* 0568 */ nop
/* 056C */ lw     $gp, 0x34($sp)
/* 0570 */ sb     $s7, 0x26($s5)
/* 0574 */ b      .L5CC
/* 0578 */ lbu    $v1, 0x98($s2)
.L57C:
/* 057C */ bnel   $s4, $v0, .L5D0
/* 0580 */ addiu  $s1, $s1, 0x1
/* 0584 */ lw     $t3, 0x68($s0)
/* 0588 */ or     $a0, $s0, $zero
/* 058C */ or     $a1, $zero, $zero
/* 0590 */ lw     $t4, 0x0($t3)
/* 0594 */ or     $a2, $s3, $zero
/* 0598 */ lw     $t9, 0xA8($t4)
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $t5, 0x68($s0)
/* 05A8 */ lw     $gp, 0x34($sp)
/* 05AC */ or     $a0, $s0, $zero
/* 05B0 */ lw     $t6, 0x0($t5)
/* 05B4 */ addiu  $a1, $zero, 0x5
/* 05B8 */ lw     $t9, 0x3C($t6)
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $gp, 0x34($sp)
/* 05C8 */ lbu    $v1, 0x98($s2)
.L5CC:
/* 05CC */ addiu  $s1, $s1, 0x1
.L5D0:
/* 05D0 */ slt    $at, $s1, $v1
/* 05D4 */ bnel   $at, $zero, .L504
/* 05D8 */ lbu    $v0, 0x27($s5)
.L5DC:
/* 05DC */ or     $v0, $zero, $zero
/* 05E0 */ lw     $ra, 0x3C($sp)
/* 05E4 */ lw     $s0, 0x14($sp)
/* 05E8 */ lw     $s1, 0x18($sp)
/* 05EC */ lw     $s2, 0x1C($sp)
/* 05F0 */ lw     $s3, 0x20($sp)
/* 05F4 */ lw     $s4, 0x24($sp)
/* 05F8 */ lw     $s5, 0x28($sp)
/* 05FC */ lw     $s6, 0x2C($sp)
/* 0600 */ lw     $s7, 0x30($sp)
/* 0604 */ lw     $fp, 0x38($sp)
/* 0608 */ jr     $ra
/* 060C */ addiu  $sp, $sp, 0x40

# same code as animseqReturnZeroExport15
glabel WM_Wizard_emptyAct
/* 0610 */ sw     $a0, 0x0($sp)
/* 0614 */ sw     $a1, 0x4($sp)
/* 0618 */ sw     $a2, 0x8($sp)
/* 061C */ sw     $a3, 0xC($sp)
/* 0620 */ or     $v0, $zero, $zero
/* 0624 */ jr     $ra
/* 0628 */ nop

# act 4: only switches activation off
glabel WM_Wizard_seqCallbackAct4
/* 062C */ sw     $a1, 0x4($sp)
/* 0630 */ sw     $a2, 0x8($sp)
/* 0634 */ sw     $a3, 0xC($sp)
/* 0638 */ lbu    $t6, 0xAF($a0)
/* 063C */ or     $v0, $zero, $zero
/* 0640 */ ori    $t7, $t6, 0x8
/* 0644 */ sb     $t7, 0xAF($a0)
/* 0648 */ jr     $ra
/* 064C */ nop

# act 6: event 1 sets bit 0x314 once two items were given
glabel WM_Wizard_seqCallbackAct6
/* 0650 */ lui    $gp, 0x0
/* 0654 */ ori    $gp, $gp, 0x0
/* 0658 */ nop
/* 065C */ addiu  $sp, $sp, -0x30
/* 0660 */ sw     $s0, 0x18($sp)
/* 0664 */ or     $s0, $a2, $zero
/* 0668 */ sw     $ra, 0x2C($sp)
/* 066C */ sw     $gp, 0x28($sp)
/* 0670 */ sw     $s3, 0x24($sp)
/* 0674 */ sw     $s2, 0x20($sp)
/* 0678 */ sw     $s1, 0x1C($sp)
/* 067C */ sw     $a1, 0x34($sp)
/* 0680 */ sw     $a3, 0x3C($sp)
/* 0684 */ lbu    $t6, 0xAF($a0)
/* 0688 */ lw     $s3, 0xB8($a0)
/* 068C */ or     $s1, $s0, $zero
/* 0690 */ ori    $t7, $t6, 0x8
/* 0694 */ sb     $t7, 0xAF($a0)
/* 0698 */ lbu    $v1, 0x98($s0)
/* 069C */ addiu  $s2, $zero, 0x1
/* 06A0 */ blezl  $v1, .L710
/* 06A4 */ or     $v0, $zero, $zero
/* 06A8 */ lbu    $v0, 0x8E($s1)
.L6AC:
/* 06AC */ beqz   $v0, .L6C4
/* 06B0 */ nop
/* 06B4 */ beql   $v0, $s2, .L6D0
/* 06B8 */ lbu    $t8, 0x29($s3)
/* 06BC */ b      .L6FC
/* 06C0 */ addu   $v0, $v1, $s0
.L6C4:
/* 06C4 */ b      .L6FC
/* 06C8 */ addu   $v0, $v1, $s0
/* 06CC */ lbu    $t8, 0x29($s3)
.L6D0:
/* 06D0 */ slti   $at, $t8, 0x2
/* 06D4 */ bnel   $at, $zero, .L6FC
/* 06D8 */ addu   $v0, $v1, $s0
/* 06DC */ lw     $t9, GOT_bitTableSet($gp)
/* 06E0 */ addiu  $a0, $zero, 0x314
/* 06E4 */ addiu  $a1, $zero, 0x1
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ lw     $gp, 0x28($sp)
/* 06F4 */ lbu    $v1, 0x98($s0)
/* 06F8 */ addu   $v0, $v1, $s0
.L6FC:
/* 06FC */ addiu  $s1, $s1, 0x1
/* 0700 */ sltu   $at, $s1, $v0
/* 0704 */ bnel   $at, $zero, .L6AC
/* 0708 */ lbu    $v0, 0x8E($s1)
/* 070C */ or     $v0, $zero, $zero
.L710:
/* 0710 */ lw     $ra, 0x2C($sp)
/* 0714 */ lw     $s0, 0x18($sp)
/* 0718 */ lw     $s1, 0x1C($sp)
/* 071C */ lw     $s2, 0x20($sp)
/* 0720 */ lw     $s3, 0x24($sp)
/* 0724 */ jr     $ra
/* 0728 */ addiu  $sp, $sp, 0x30

# act 1: stands, speaks at random times, starts sequence 1 or 2 when A is pressed
glabel WM_Wizard_controlAct1
/* 072C */ lui    $gp, 0x0
/* 0730 */ ori    $gp, $gp, 0x0
/* 0734 */ nop
/* 0738 */ addiu  $sp, $sp, -0x38
/* 073C */ sw     $s0, 0x28($sp)
/* 0740 */ or     $s0, $a0, $zero
/* 0744 */ sw     $ra, 0x34($sp)
/* 0748 */ sw     $gp, 0x30($sp)
/* 074C */ sw     $s1, 0x2C($sp)
/* 0750 */ lh     $t6, 0xA0($s0)
/* 0754 */ addiu  $at, $zero, 0x2
/* 0758 */ lw     $s1, 0xB8($s0)
/* 075C */ beq    $t6, $at, .L77C
/* 0760 */ or     $a0, $s0, $zero
/* 0764 */ lw     $t9, GOT_objSetAnim($gp)
/* 0768 */ addiu  $a1, $zero, 0x2
/* 076C */ addiu  $a2, $zero, 0x0
/* 0770 */ jalr   $t9
/* 0774 */ or     $a3, $zero, $zero
/* 0778 */ lw     $gp, 0x30($sp)
.L77C:
/* 077C */ lw     $t7, GOT_D_8008C950($gp)
/* 0780 */ lui    $a1, 0x3BA3
/* 0784 */ ori    $a1, $a1, 0xD70A
/* 0788 */ lbu    $t7, 0x0($t7)
/* 078C */ or     $a0, $s0, $zero
/* 0790 */ lui    $at, 0x4F80
/* 0794 */ mtc1   $t7, $f4
/* 0798 */ bgez   $t7, .L7AC
/* 079C */ cvt.s.w $f4, $f4
/* 07A0 */ mtc1   $at, $f6
/* 07A4 */ nop
/* 07A8 */ add.s  $f4, $f4, $f6
.L7AC:
/* 07AC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 07B0 */ mfc1   $a2, $f4
/* 07B4 */ or     $a3, $zero, $zero
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lbu    $t8, 0x26($s1)
/* 07C4 */ lw     $gp, 0x30($sp)
/* 07C8 */ bnel   $t8, $zero, .L8F0
/* 07CC */ lbu    $t2, 0xAF($s0)
/* 07D0 */ lbu    $t9, 0xAF($s0)
/* 07D4 */ andi   $t0, $t9, 0x1
/* 07D8 */ beqz   $t0, .L818
/* 07DC */ nop
/* 07E0 */ lw     $t9, GOT_bitTableSet($gp)
/* 07E4 */ addiu  $a0, $zero, 0xD0
/* 07E8 */ addiu  $a1, $zero, 0x1
/* 07EC */ jalr   $t9
/* 07F0 */ nop
/* 07F4 */ lw     $gp, 0x30($sp)
/* 07F8 */ addiu  $t1, $zero, 0x1
/* 07FC */ sb     $t1, 0x26($s1)
/* 0800 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0804 */ or     $a0, $zero, $zero
/* 0808 */ ori    $a1, $zero, 0x8000
/* 080C */ jalr   $t9
/* 0810 */ nop
/* 0814 */ lw     $gp, 0x30($sp)
.L818:
/* 0818 */ lw     $at, GOT_D_8008C958($gp)
/* 081C */ lh     $t2, 0x22($s1)
/* 0820 */ lwc1   $f8, 0x0($at)
/* 0824 */ trunc.w.s $f10, $f8
/* 0828 */ mfc1   $t6, $f10
/* 082C */ nop
/* 0830 */ subu   $t7, $t2, $t6
/* 0834 */ sh     $t7, 0x22($s1)
/* 0838 */ lh     $t8, 0x22($s1)
/* 083C */ bgtzl  $t8, .LA10
/* 0840 */ lw     $ra, 0x34($sp)
/* 0844 */ lbu    $t9, 0x26($s1)
/* 0848 */ bnel   $t9, $zero, .LA10
/* 084C */ lw     $ra, 0x34($sp)
/* 0850 */ lw     $t9, GOT_mathRnd($gp)
/* 0854 */ or     $a0, $zero, $zero
/* 0858 */ addiu  $a1, $zero, 0x258
/* 085C */ jalr   $t9
/* 0860 */ nop
/* 0864 */ lw     $gp, 0x30($sp)
/* 0868 */ addiu  $t0, $v0, 0x320
/* 086C */ sh     $t0, 0x22($s1)
/* 0870 */ lw     $t9, GOT_mathRnd($gp)
/* 0874 */ or     $a0, $zero, $zero
/* 0878 */ addiu  $a1, $zero, 0x2
/* 087C */ jalr   $t9
/* 0880 */ nop
/* 0884 */ lw     $gp, 0x30($sp)
/* 0888 */ or     $s0, $v0, $zero
/* 088C */ or     $a0, $zero, $zero
/* 0890 */ lw     $t9, GOT_mathRnd($gp)
/* 0894 */ addiu  $a1, $zero, 0x28
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lw     $gp, 0x30($sp)
/* 08A4 */ sw     $zero, 0x10($sp)
/* 08A8 */ sw     $zero, 0x14($sp)
/* 08AC */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 08B0 */ sw     $zero, 0x18($sp)
/* 08B4 */ addiu  $a1, $s0, 0xBA8
/* 08B8 */ lw     $t4, 0x0($t4)
/* 08BC */ addiu  $a2, $v0, 0x57
/* 08C0 */ andi   $t3, $a2, 0xFF
/* 08C4 */ lw     $t5, 0x0($t4)
/* 08C8 */ andi   $t1, $a1, 0xFFFF
/* 08CC */ or     $a1, $t1, $zero
/* 08D0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 08D4 */ or     $a2, $t3, $zero
/* 08D8 */ or     $a0, $zero, $zero
/* 08DC */ jalr   $t9
/* 08E0 */ or     $a3, $zero, $zero
/* 08E4 */ b      .LA0C
/* 08E8 */ lw     $gp, 0x30($sp)
/* 08EC */ lbu    $t2, 0xAF($s0)
.L8F0:
/* 08F0 */ andi   $t7, $t2, 0xFFF7
/* 08F4 */ andi   $t8, $t7, 0x1
/* 08F8 */ beqz   $t8, .LA0C
/* 08FC */ sb     $t7, 0xAF($s0)
/* 0900 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0904 */ jalr   $t9
/* 0908 */ nop
/* 090C */ lw     $t0, 0x68($v0)
/* 0910 */ lw     $gp, 0x30($sp)
/* 0914 */ or     $a0, $v0, $zero
/* 0918 */ lw     $t1, 0x0($t0)
/* 091C */ lw     $t9, 0x44($t1)
/* 0920 */ jalr   $t9
/* 0924 */ nop
/* 0928 */ blez   $v0, .L97C
/* 092C */ lw     $gp, 0x30($sp)
/* 0930 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0934 */ addiu  $t3, $zero, 0x2
/* 0938 */ sb     $t3, 0x27($s1)
/* 093C */ lw     $t4, 0x0($t4)
/* 0940 */ addiu  $a0, $zero, 0x2
/* 0944 */ or     $a1, $s0, $zero
/* 0948 */ lw     $t5, 0x0($t4)
/* 094C */ addiu  $a2, $zero, -0x1
/* 0950 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0954 */ jalr   $t9
/* 0958 */ nop
/* 095C */ lw     $gp, 0x30($sp)
/* 0960 */ or     $a0, $zero, $zero
/* 0964 */ ori    $a1, $zero, 0x8000
/* 0968 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 096C */ jalr   $t9
/* 0970 */ nop
/* 0974 */ b      .LA0C
/* 0978 */ lw     $gp, 0x30($sp)
.L97C:
/* 097C */ lw     $t9, GOT_bitTableGet($gp)
/* 0980 */ addiu  $a0, $zero, 0xB1
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ beqz   $v0, .L9C4
/* 0990 */ lw     $gp, 0x30($sp)
/* 0994 */ lw     $t9, GOT_bitTableGet($gp)
/* 0998 */ addiu  $a0, $zero, 0xB2
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ beqz   $v0, .L9C4
/* 09A8 */ lw     $gp, 0x30($sp)
/* 09AC */ lw     $t9, GOT_bitTableGet($gp)
/* 09B0 */ addiu  $a0, $zero, 0xB3
/* 09B4 */ jalr   $t9
/* 09B8 */ nop
/* 09BC */ bnez   $v0, .LA0C
/* 09C0 */ lw     $gp, 0x30($sp)
.L9C4:
/* 09C4 */ lw     $t6, GOT_gDLL_animseq($gp)
/* 09C8 */ addiu  $t2, $zero, 0x1
/* 09CC */ sb     $t2, 0x27($s1)
/* 09D0 */ lw     $t6, 0x0($t6)
/* 09D4 */ addiu  $a0, $zero, 0x1
/* 09D8 */ or     $a1, $s0, $zero
/* 09DC */ lw     $t7, 0x0($t6)
/* 09E0 */ addiu  $a2, $zero, -0x1
/* 09E4 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x30($sp)
/* 09F4 */ or     $a0, $zero, $zero
/* 09F8 */ ori    $a1, $zero, 0x8000
/* 09FC */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0A00 */ jalr   $t9
/* 0A04 */ nop
/* 0A08 */ lw     $gp, 0x30($sp)
.LA0C:
/* 0A0C */ lw     $ra, 0x34($sp)
.LA10:
/* 0A10 */ lw     $s0, 0x28($sp)
/* 0A14 */ lw     $s1, 0x2C($sp)
/* 0A18 */ jr     $ra
/* 0A1C */ addiu  $sp, $sp, 0x38

# act 2: walks between table places with animations, or takes the item used on him if bit 0x1FC is set
glabel WM_Wizard_controlAct2
/* 0A20 */ lui    $gp, 0x0
/* 0A24 */ ori    $gp, $gp, 0x0
/* 0A28 */ nop
/* 0A2C */ addiu  $sp, $sp, -0x78
/* 0A30 */ sw     $s0, 0x18($sp)
/* 0A34 */ or     $s0, $a0, $zero
/* 0A38 */ sw     $ra, 0x24($sp)
/* 0A3C */ sw     $gp, 0x20($sp)
/* 0A40 */ sw     $s1, 0x1C($sp)
/* 0A44 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A48 */ lw     $s1, 0xB8($s0)
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $gp, 0x20($sp)
/* 0A58 */ sw     $v0, 0x70($sp)
/* 0A5C */ addiu  $t6, $sp, 0x5C
/* 0A60 */ lw     $t7, GOT_data($gp)
/* 0A64 */ addiu  $a0, $zero, 0x1FC
/* 0A68 */ addiu  $t7, $t7, %lo(data_154)
/* 0A6C */ lw     $at, 0x0($t7)
/* 0A70 */ lw     $t1, 0x4($t7)
/* 0A74 */ sw     $at, 0x0($t6)
/* 0A78 */ lw     $at, 0x8($t7)
/* 0A7C */ sw     $t1, 0x4($t6)
/* 0A80 */ sw     $at, 0x8($t6)
/* 0A84 */ lwc1   $f4, 0x4($s1)
/* 0A88 */ swc1   $f4, 0x10($s0)
/* 0A8C */ lw     $t9, GOT_bitTableGet($gp)
/* 0A90 */ jalr   $t9
/* 0A94 */ nop
/* 0A98 */ beqz   $v0, .LBA0
/* 0A9C */ lw     $gp, 0x20($sp)
/* 0AA0 */ lbu    $t2, 0xAF($s0)
/* 0AA4 */ andi   $t4, $t2, 0xFFF7
/* 0AA8 */ andi   $t5, $t4, 0x1
/* 0AAC */ beqz   $t5, .L1110
/* 0AB0 */ sb     $t4, 0xAF($s0)
/* 0AB4 */ lw     $s0, GOT_gDLL_hud($gp)
/* 0AB8 */ lw     $t9, 0x0($s0)
/* 0ABC */ lw     $t8, 0x0($t9)
/* 0AC0 */ lw     $t9, 0x2C($t8)  # gDLL_hud[10]
/* 0AC4 */ jalr   $t9
/* 0AC8 */ nop
/* 0ACC */ addiu  $at, $zero, 0x387
/* 0AD0 */ bne    $v0, $at, .L1110
/* 0AD4 */ lw     $gp, 0x20($sp)
/* 0AD8 */ lw     $t6, 0x0($s0)
/* 0ADC */ addiu  $a0, $sp, 0x5C
/* 0AE0 */ addiu  $a1, $zero, 0x3
/* 0AE4 */ lw     $t7, 0x0($t6)
/* 0AE8 */ lw     $t9, 0x24($t7)  # gDLL_hud[8]
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x20($sp)
/* 0AF8 */ bltz   $v0, .L1110
/* 0AFC */ or     $s0, $v0, $zero
/* 0B00 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B04 */ addiu  $a0, $zero, 0x4D1
/* 0B08 */ addiu  $a1, $zero, 0x1
/* 0B0C */ jalr   $t9
/* 0B10 */ nop
/* 0B14 */ lbu    $t1, 0x29($s1)
/* 0B18 */ lw     $gp, 0x20($sp)
/* 0B1C */ addiu  $a0, $zero, 0x310
/* 0B20 */ addiu  $t2, $t1, 0x1
/* 0B24 */ sb     $t2, 0x29($s1)
/* 0B28 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B2C */ addiu  $a1, $zero, 0x1
/* 0B30 */ jalr   $t9
/* 0B34 */ nop
/* 0B38 */ lw     $a0, 0x70($sp)
/* 0B3C */ lw     $gp, 0x20($sp)
/* 0B40 */ addiu  $a1, $zero, 0xF
/* 0B44 */ lw     $t3, 0x68($a0)
/* 0B48 */ lw     $t4, 0x0($t3)
/* 0B4C */ lw     $t9, 0x10C($t4)
/* 0B50 */ jalr   $t9
/* 0B54 */ nop
/* 0B58 */ lw     $t8, 0x68($v0)
/* 0B5C */ sll    $a1, $s0, 16
/* 0B60 */ sra    $t5, $a1, 16
/* 0B64 */ lw     $t6, 0x0($t8)
/* 0B68 */ lw     $gp, 0x20($sp)
/* 0B6C */ or     $a1, $t5, $zero
/* 0B70 */ lw     $t9, 0x34($t6)
/* 0B74 */ or     $a0, $v0, $zero
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ lw     $gp, 0x20($sp)
/* 0B84 */ or     $a0, $zero, $zero
/* 0B88 */ ori    $a1, $zero, 0x8000
/* 0B8C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0B90 */ jalr   $t9
/* 0B94 */ nop
/* 0B98 */ b      .L1110
/* 0B9C */ lw     $gp, 0x20($sp)
.LBA0:
/* 0BA0 */ lbu    $t7, 0xAF($s0)
/* 0BA4 */ ori    $t1, $t7, 0x8
/* 0BA8 */ sb     $t1, 0xAF($s0)
/* 0BAC */ lh     $t2, 0x20($s1)
/* 0BB0 */ bgtzl  $t2, .LC88
/* 0BB4 */ lbu    $v1, 0x24($s1)
/* 0BB8 */ lw     $t9, GOT_mathRnd($gp)
/* 0BBC */ addiu  $a0, $zero, 0x1
/* 0BC0 */ addiu  $a1, $zero, 0x4
/* 0BC4 */ jalr   $t9
/* 0BC8 */ nop
/* 0BCC */ addiu  $t3, $v0, -0x1
/* 0BD0 */ sltiu  $at, $t3, 0x5
/* 0BD4 */ beqz   $at, .L1110
/* 0BD8 */ lw     $gp, 0x20($sp)
/* 0BDC */ lw     $at, GOT_ro($gp)
/* 0BE0 */ sll    $t3, $t3, 2
/* 0BE4 */ addu   $at, $at, $t3
/* 0BE8 */ lw     $t3, %lo(jtbl_44)($at)
/* 0BEC */ addu   $t3, $t3, $gp
/* 0BF0 */ jr     $t3
/* 0BF4 */ nop
.LBF8:
/* 0BF8 */ lbu    $t4, 0x24($s1)
/* 0BFC */ addiu  $t5, $zero, 0x1
/* 0C00 */ addiu  $t8, $zero, 0x190
/* 0C04 */ sb     $t5, 0x24($s1)
/* 0C08 */ sh     $t8, 0x20($s1)
/* 0C0C */ b      .L1110
/* 0C10 */ sb     $t4, 0x25($s1)
.LC14:
/* 0C14 */ lbu    $t6, 0x24($s1)
/* 0C18 */ addiu  $t9, $zero, 0x2
/* 0C1C */ addiu  $t7, $zero, 0x190
/* 0C20 */ sb     $t9, 0x24($s1)
/* 0C24 */ sh     $t7, 0x20($s1)
/* 0C28 */ b      .L1110
/* 0C2C */ sb     $t6, 0x25($s1)
.LC30:
/* 0C30 */ lbu    $t1, 0x24($s1)
/* 0C34 */ addiu  $t2, $zero, 0x3
/* 0C38 */ addiu  $t3, $zero, 0x190
/* 0C3C */ sb     $t2, 0x24($s1)
/* 0C40 */ sh     $t3, 0x20($s1)
/* 0C44 */ b      .L1110
/* 0C48 */ sb     $t1, 0x25($s1)
.LC4C:
/* 0C4C */ lbu    $t4, 0x24($s1)
/* 0C50 */ addiu  $t5, $zero, 0x4
/* 0C54 */ addiu  $t8, $zero, 0x190
/* 0C58 */ sb     $t5, 0x24($s1)
/* 0C5C */ sh     $t8, 0x20($s1)
/* 0C60 */ b      .L1110
/* 0C64 */ sb     $t4, 0x25($s1)
.LC68:
/* 0C68 */ lbu    $t6, 0x24($s1)
/* 0C6C */ addiu  $t9, $zero, 0x5
/* 0C70 */ addiu  $t7, $zero, 0x190
/* 0C74 */ sb     $t9, 0x24($s1)
/* 0C78 */ sh     $t7, 0x20($s1)
/* 0C7C */ b      .L1110
/* 0C80 */ sb     $t6, 0x25($s1)
/* 0C84 */ lbu    $v1, 0x24($s1)
.LC88:
/* 0C88 */ addiu  $at, $zero, 0xC
/* 0C8C */ bnel   $v1, $at, .LDDC
/* 0C90 */ addiu  $at, $zero, 0xD
/* 0C94 */ lbu    $t1, 0x25($s1)
/* 0C98 */ lw     $t4, GOT_data($gp)
/* 0C9C */ lw     $t9, GOT_arctan2f($gp)
/* 0CA0 */ sll    $t2, $t1, 2
/* 0CA4 */ addu   $t2, $t2, $t1
/* 0CA8 */ sll    $t3, $t2, 2
/* 0CAC */ addiu  $t4, $t4, %lo(data_DC)
/* 0CB0 */ addu   $v0, $t3, $t4
/* 0CB4 */ lwc1   $f12, 0x0($v0)
/* 0CB8 */ jalr   $t9
/* 0CBC */ lwc1   $f14, 0x4($v0)
/* 0CC0 */ lh     $t6, 0x0($s0)
/* 0CC4 */ lw     $gp, 0x20($sp)
/* 0CC8 */ subu   $a1, $v0, $t6
/* 0CCC */ sll    $t9, $a1, 16
/* 0CD0 */ sra    $a1, $t9, 16
/* 0CD4 */ lw     $t9, GOT_diPrintf($gp)
/* 0CD8 */ lw     $a0, GOT_ro($gp)
/* 0CDC */ sh     $a1, 0x4E($sp)
/* 0CE0 */ jalr   $t9
/* 0CE4 */ addiu  $a0, $a0, %lo(ro_0)
/* 0CE8 */ lh     $t0, 0x4E($sp)
/* 0CEC */ lw     $gp, 0x20($sp)
/* 0CF0 */ slti   $at, $t0, -0x3E8
/* 0CF4 */ bnez   $at, .LD04
/* 0CF8 */ slti   $at, $t0, 0x3E9
/* 0CFC */ bnel   $at, $zero, .LD68
/* 0D00 */ lbu    $t7, 0x25($s1)
.LD04:
/* 0D04 */ blez   $t0, .LD38
/* 0D08 */ nop
/* 0D0C */ lw     $t2, GOT_D_8008C950($gp)
/* 0D10 */ lh     $t1, 0x0($s0)
/* 0D14 */ lbu    $t2, 0x0($t2)
/* 0D18 */ sll    $t3, $t2, 2
/* 0D1C */ subu   $t3, $t3, $t2
/* 0D20 */ sll    $t3, $t3, 3
/* 0D24 */ addu   $t3, $t3, $t2
/* 0D28 */ sll    $t3, $t3, 2
/* 0D2C */ addu   $t4, $t1, $t3
/* 0D30 */ b      .L1110
/* 0D34 */ sh     $t4, 0x0($s0)
.LD38:
/* 0D38 */ lw     $t8, GOT_D_8008C950($gp)
/* 0D3C */ lh     $t5, 0x0($s0)
/* 0D40 */ lbu    $t8, 0x0($t8)
/* 0D44 */ sll    $t6, $t8, 2
/* 0D48 */ subu   $t6, $t6, $t8
/* 0D4C */ sll    $t6, $t6, 3
/* 0D50 */ addu   $t6, $t6, $t8
/* 0D54 */ sll    $t6, $t6, 2
/* 0D58 */ subu   $t9, $t5, $t6
/* 0D5C */ b      .L1110
/* 0D60 */ sh     $t9, 0x0($s0)
/* 0D64 */ lbu    $t7, 0x25($s1)
.LD68:
/* 0D68 */ lw     $t3, GOT_data($gp)
/* 0D6C */ lw     $t9, GOT_objSetAnim($gp)
/* 0D70 */ sll    $t2, $t7, 2
/* 0D74 */ addu   $t2, $t2, $t7
/* 0D78 */ sll    $t1, $t2, 2
/* 0D7C */ addiu  $t3, $t3, %lo(data_DC)
/* 0D80 */ addu   $t4, $t1, $t3
/* 0D84 */ lwc1   $f6, 0x8($t4)
/* 0D88 */ or     $a0, $s0, $zero
/* 0D8C */ addiu  $a2, $zero, 0x0
/* 0D90 */ trunc.w.s $f8, $f6
/* 0D94 */ or     $a3, $zero, $zero
/* 0D98 */ mfc1   $a1, $f8
/* 0D9C */ jalr   $t9
/* 0DA0 */ nop
/* 0DA4 */ lw     $gp, 0x20($sp)
/* 0DA8 */ lbu    $t5, 0x25($s1)
/* 0DAC */ addiu  $t1, $zero, 0xD
/* 0DB0 */ lw     $t7, GOT_data($gp)
/* 0DB4 */ sll    $t6, $t5, 2
/* 0DB8 */ addu   $t6, $t6, $t5
/* 0DBC */ sll    $t9, $t6, 2
/* 0DC0 */ addiu  $t7, $t7, %lo(data_DC)
/* 0DC4 */ addu   $t2, $t9, $t7
/* 0DC8 */ lwc1   $f10, 0x10($t2)
/* 0DCC */ sb     $t1, 0x24($s1)
/* 0DD0 */ b      .L1110
/* 0DD4 */ swc1   $f10, 0xC($s1)
/* 0DD8 */ addiu  $at, $zero, 0xD
.LDDC:
/* 0DDC */ bne    $v1, $at, .LEB8
/* 0DE0 */ sll    $t7, $v1, 2
/* 0DE4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0DE8 */ lw     $v0, GOT_D_8008C958($gp)
/* 0DEC */ or     $a0, $s0, $zero
/* 0DF0 */ lw     $a1, 0xC($s1)
/* 0DF4 */ addiu  $a3, $sp, 0x30
/* 0DF8 */ jalr   $t9
/* 0DFC */ lw     $a2, 0x0($v0)
/* 0E00 */ beqz   $v0, .LE90
/* 0E04 */ lw     $gp, 0x20($sp)
/* 0E08 */ lh     $t6, 0xA0($s0)
/* 0E0C */ lbu    $t3, 0x25($s1)
/* 0E10 */ lw     $t5, GOT_data($gp)
/* 0E14 */ mtc1   $t6, $f16
/* 0E18 */ sll    $t4, $t3, 2
/* 0E1C */ addu   $t4, $t4, $t3
/* 0E20 */ cvt.s.w $f18, $f16
/* 0E24 */ sll    $t8, $t4, 2
/* 0E28 */ addiu  $t5, $t5, %lo(data_DC)
/* 0E2C */ addu   $v0, $t8, $t5
/* 0E30 */ lwc1   $f4, 0x8($v0)
/* 0E34 */ c.eq.s $f18, $f4
/* 0E38 */ nop
/* 0E3C */ bc1f   .LE90
/* 0E40 */ nop
/* 0E44 */ lwc1   $f6, 0xC($v0)
/* 0E48 */ lw     $t9, GOT_objSetAnim($gp)
/* 0E4C */ or     $a0, $s0, $zero
/* 0E50 */ trunc.w.s $f8, $f6
/* 0E54 */ addiu  $a2, $zero, 0x0
/* 0E58 */ or     $a3, $zero, $zero
/* 0E5C */ mfc1   $a1, $f8
/* 0E60 */ jalr   $t9
/* 0E64 */ nop
/* 0E68 */ lw     $gp, 0x20($sp)
/* 0E6C */ lbu    $t7, 0x25($s1)
/* 0E70 */ lw     $t3, GOT_data($gp)
/* 0E74 */ sll    $t2, $t7, 2
/* 0E78 */ addu   $t2, $t2, $t7
/* 0E7C */ sll    $t1, $t2, 2
/* 0E80 */ addiu  $t3, $t3, %lo(data_DC)
/* 0E84 */ addu   $t4, $t1, $t3
/* 0E88 */ lwc1   $f10, 0x10($t4)
/* 0E8C */ swc1   $f10, 0xC($s1)
.LE90:
/* 0E90 */ lw     $t5, GOT_D_8008C950($gp)
/* 0E94 */ lh     $t8, 0x20($s1)
/* 0E98 */ lbu    $t5, 0x0($t5)
/* 0E9C */ subu   $t6, $t8, $t5
/* 0EA0 */ sh     $t6, 0x20($s1)
/* 0EA4 */ lh     $t9, 0x20($s1)
/* 0EA8 */ bgtzl  $t9, .L1114
/* 0EAC */ lw     $ra, 0x24($sp)
/* 0EB0 */ b      .L1110
/* 0EB4 */ sh     $zero, 0x20($s1)
.LEB8:
/* 0EB8 */ lw     $t1, GOT_data($gp)
/* 0EBC */ lwc1   $f16, 0xC($s0)
/* 0EC0 */ lwc1   $f18, 0x0($s1)
/* 0EC4 */ addu   $t7, $t7, $v1
/* 0EC8 */ sll    $t2, $t7, 2
/* 0ECC */ addiu  $t1, $t1, %lo(data_DC)
/* 0ED0 */ sub.s  $f4, $f16, $f18
/* 0ED4 */ lwc1   $f8, 0x14($s0)
/* 0ED8 */ lwc1   $f10, 0x8($s1)
/* 0EDC */ addu   $v0, $t2, $t1
/* 0EE0 */ lwc1   $f6, 0x0($v0)
/* 0EE4 */ sub.s  $f16, $f8, $f10
/* 0EE8 */ lwc1   $f18, 0x4($v0)
/* 0EEC */ lw     $t9, GOT_sqrtf($gp)
/* 0EF0 */ sub.s  $f0, $f6, $f4
/* 0EF4 */ sub.s  $f2, $f18, $f16
/* 0EF8 */ mul.s  $f6, $f0, $f0
/* 0EFC */ swc1   $f0, 0x58($sp)
/* 0F00 */ mul.s  $f4, $f2, $f2
/* 0F04 */ swc1   $f2, 0x54($sp)
/* 0F08 */ jalr   $t9
/* 0F0C */ add.s  $f12, $f6, $f4
/* 0F10 */ lw     $gp, 0x20($sp)
/* 0F14 */ swc1   $f0, 0x50($sp)
/* 0F18 */ lwc1   $f12, 0x58($sp)
/* 0F1C */ lw     $t9, GOT_arctan2f($gp)
/* 0F20 */ lwc1   $f14, 0x54($sp)
/* 0F24 */ jalr   $t9
/* 0F28 */ nop
/* 0F2C */ lh     $v1, 0x0($s0)
/* 0F30 */ lw     $gp, 0x20($sp)
/* 0F34 */ subu   $t0, $v0, $v1
/* 0F38 */ sll    $t8, $t0, 16
/* 0F3C */ sra    $t5, $t8, 16
/* 0F40 */ slti   $at, $t5, -0x3E8
/* 0F44 */ bnez   $at, .LFDC
/* 0F48 */ or     $t0, $t5, $zero
/* 0F4C */ slti   $at, $t5, 0x3E9
/* 0F50 */ beql   $at, $zero, .LFE0
/* 0F54 */ lh     $t9, 0xA0($s0)
/* 0F58 */ lh     $t6, 0xA0($s0)
/* 0F5C */ addiu  $at, $zero, 0x3B
/* 0F60 */ or     $a0, $s0, $zero
/* 0F64 */ beql   $t6, $at, .LF94
/* 0F68 */ lwc1   $f2, 0x50($sp)
/* 0F6C */ lw     $t9, GOT_objSetAnim($gp)
/* 0F70 */ addiu  $a1, $zero, 0x3B
/* 0F74 */ addiu  $a2, $zero, 0x0
/* 0F78 */ jalr   $t9
/* 0F7C */ or     $a3, $zero, $zero
/* 0F80 */ lw     $gp, 0x20($sp)
/* 0F84 */ lw     $at, GOT_ro($gp)
/* 0F88 */ lwc1   $f8, %lo(ro_58)($at)
/* 0F8C */ swc1   $f8, 0xC($s1)
/* 0F90 */ lwc1   $f2, 0x50($sp)
.LF94:
/* 0F94 */ lwc1   $f10, 0x58($sp)
/* 0F98 */ lui    $at, 0x3E80
/* 0F9C */ mtc1   $at, $f0
/* 0FA0 */ div.s  $f18, $f10, $f2
/* 0FA4 */ or     $a0, $s0, $zero
/* 0FA8 */ mfc1   $a1, $f0
/* 0FAC */ addiu  $a2, $s1, 0xC
/* 0FB0 */ mul.s  $f16, $f18, $f0
/* 0FB4 */ swc1   $f16, 0x24($s0)
/* 0FB8 */ lwc1   $f6, 0x54($sp)
/* 0FBC */ div.s  $f4, $f6, $f2
/* 0FC0 */ mul.s  $f8, $f4, $f0
/* 0FC4 */ swc1   $f8, 0x2C($s0)
/* 0FC8 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 0FCC */ jalr   $t9
/* 0FD0 */ nop
/* 0FD4 */ b      .L1080
/* 0FD8 */ lw     $gp, 0x20($sp)
.LFDC:
/* 0FDC */ lh     $t9, 0xA0($s0)
.LFE0:
/* 0FE0 */ addiu  $at, $zero, 0xC
/* 0FE4 */ or     $a0, $s0, $zero
/* 0FE8 */ beq    $t9, $at, .L101C
/* 0FEC */ addiu  $a1, $zero, 0xC
/* 0FF0 */ lw     $t9, GOT_objSetAnim($gp)
/* 0FF4 */ addiu  $a2, $zero, 0x0
/* 0FF8 */ or     $a3, $zero, $zero
/* 0FFC */ jalr   $t9
/* 1000 */ sh     $t0, 0x4E($sp)
/* 1004 */ lw     $gp, 0x20($sp)
/* 1008 */ lh     $t0, 0x4E($sp)
/* 100C */ lw     $at, GOT_ro($gp)
/* 1010 */ lwc1   $f10, %lo(ro_5C)($at)
/* 1014 */ swc1   $f10, 0xC($s1)
/* 1018 */ lh     $v1, 0x0($s0)
.L101C:
/* 101C */ blez   $t0, .L1054
/* 1020 */ nop
/* 1024 */ lw     $t7, GOT_D_8008C950($gp)
/* 1028 */ lbu    $t7, 0x0($t7)
/* 102C */ sll    $t2, $t7, 2
/* 1030 */ addu   $t2, $t2, $t7
/* 1034 */ sll    $t2, $t2, 2
/* 1038 */ subu   $t2, $t2, $t7
/* 103C */ sll    $t2, $t2, 2
/* 1040 */ subu   $t2, $t2, $t7
/* 1044 */ sll    $t2, $t2, 2
/* 1048 */ addu   $t1, $v1, $t2
/* 104C */ b      .L1080
/* 1050 */ sh     $t1, 0x0($s0)
.L1054:
/* 1054 */ lw     $t3, GOT_D_8008C950($gp)
/* 1058 */ lbu    $t3, 0x0($t3)
/* 105C */ sll    $t4, $t3, 2
/* 1060 */ addu   $t4, $t4, $t3
/* 1064 */ sll    $t4, $t4, 2
/* 1068 */ subu   $t4, $t4, $t3
/* 106C */ sll    $t4, $t4, 2
/* 1070 */ subu   $t4, $t4, $t3
/* 1074 */ sll    $t4, $t4, 2
/* 1078 */ subu   $t8, $v1, $t4
/* 107C */ sh     $t8, 0x0($s0)
.L1080:
/* 1080 */ lui    $at, 0x4080
/* 1084 */ mtc1   $at, $f16
/* 1088 */ lwc1   $f18, 0x50($sp)
/* 108C */ addiu  $t6, $zero, 0xC
/* 1090 */ c.lt.s $f18, $f16
/* 1094 */ nop
/* 1098 */ bc1f   .L10BC
/* 109C */ nop
/* 10A0 */ lbu    $t5, 0x24($s1)
/* 10A4 */ mtc1   $zero, $f6
/* 10A8 */ mtc1   $zero, $f4
/* 10AC */ sb     $t6, 0x24($s1)
/* 10B0 */ sb     $t5, 0x25($s1)
/* 10B4 */ swc1   $f6, 0x24($s0)
/* 10B8 */ swc1   $f4, 0x2C($s0)
.L10BC:
/* 10BC */ lw     $v0, GOT_D_8008C958($gp)
/* 10C0 */ lwc1   $f8, 0x24($s0)
/* 10C4 */ lwc1   $f16, 0xC($s0)
/* 10C8 */ lwc1   $f10, 0x0($v0)
/* 10CC */ lwc1   $f4, 0x2C($s0)
/* 10D0 */ or     $a0, $s0, $zero
/* 10D4 */ mul.s  $f18, $f8, $f10
/* 10D8 */ addiu  $a3, $sp, 0x30
/* 10DC */ add.s  $f6, $f16, $f18
/* 10E0 */ lwc1   $f16, 0x14($s0)
/* 10E4 */ swc1   $f6, 0xC($s0)
/* 10E8 */ lwc1   $f8, 0x0($v0)
/* 10EC */ mul.s  $f10, $f4, $f8
/* 10F0 */ add.s  $f18, $f16, $f10
/* 10F4 */ swc1   $f18, 0x14($s0)
/* 10F8 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 10FC */ lw     $a1, 0xC($s1)
/* 1100 */ lw     $a2, 0x0($v0)
/* 1104 */ jalr   $t9
/* 1108 */ nop
/* 110C */ lw     $gp, 0x20($sp)
.L1110:
/* 1110 */ lw     $ra, 0x24($sp)
.L1114:
/* 1114 */ lw     $s0, 0x18($sp)
/* 1118 */ lw     $s1, 0x1C($sp)
/* 111C */ jr     $ra
/* 1120 */ addiu  $sp, $sp, 0x78

# act 4: only plays animation 2
glabel WM_Wizard_controlAct4
/* 1124 */ lui    $gp, 0x0
/* 1128 */ ori    $gp, $gp, 0x0
/* 112C */ nop
/* 1130 */ addiu  $sp, $sp, -0x20
/* 1134 */ sw     $ra, 0x1C($sp)
/* 1138 */ sw     $gp, 0x18($sp)
/* 113C */ lbu    $t6, 0xAF($a0)
/* 1140 */ lh     $t8, 0xA0($a0)
/* 1144 */ addiu  $at, $zero, 0x2
/* 1148 */ ori    $t7, $t6, 0x8
/* 114C */ beq    $t8, $at, .L1174
/* 1150 */ sb     $t7, 0xAF($a0)
/* 1154 */ lw     $t9, GOT_objSetAnim($gp)
/* 1158 */ addiu  $a1, $zero, 0x2
/* 115C */ addiu  $a2, $zero, 0x0
/* 1160 */ or     $a3, $zero, $zero
/* 1164 */ jalr   $t9
/* 1168 */ sw     $a0, 0x20($sp)
/* 116C */ lw     $gp, 0x18($sp)
/* 1170 */ lw     $a0, 0x20($sp)
.L1174:
/* 1174 */ lw     $t9, GOT_D_8008C950($gp)
/* 1178 */ lui    $a1, 0x3BA3
/* 117C */ ori    $a1, $a1, 0xD70A
/* 1180 */ lbu    $t9, 0x0($t9)
/* 1184 */ lui    $at, 0x4F80
/* 1188 */ mtc1   $t9, $f4
/* 118C */ bgez   $t9, .L11A0
/* 1190 */ cvt.s.w $f4, $f4
/* 1194 */ mtc1   $at, $f6
/* 1198 */ nop
/* 119C */ add.s  $f4, $f4, $f6
.L11A0:
/* 11A0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 11A4 */ mfc1   $a2, $f4
/* 11A8 */ or     $a3, $zero, $zero
/* 11AC */ jalr   $t9
/* 11B0 */ nop
/* 11B4 */ lw     $gp, 0x18($sp)
/* 11B8 */ lw     $ra, 0x1C($sp)
/* 11BC */ addiu  $sp, $sp, 0x20
/* 11C0 */ jr     $ra
/* 11C4 */ nop

# act 6: animation by bit 0x2FB; takes the items used on him
glabel WM_Wizard_controlAct6
/* 11C8 */ lui    $gp, 0x0
/* 11CC */ ori    $gp, $gp, 0x0
/* 11D0 */ nop
/* 11D4 */ addiu  $sp, $sp, -0x40
/* 11D8 */ sw     $s0, 0x14($sp)
/* 11DC */ or     $s0, $a0, $zero
/* 11E0 */ sw     $ra, 0x1C($sp)
/* 11E4 */ sw     $gp, 0x18($sp)
/* 11E8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 11EC */ lw     $t6, 0xB8($s0)
/* 11F0 */ jalr   $t9
/* 11F4 */ sw     $t6, 0x3C($sp)
/* 11F8 */ lw     $gp, 0x18($sp)
/* 11FC */ sw     $v0, 0x38($sp)
/* 1200 */ addiu  $t7, $sp, 0x24
/* 1204 */ lw     $t8, GOT_data($gp)
/* 1208 */ addiu  $t8, $t8, %lo(data_160)
/* 120C */ lw     $at, 0x0($t8)
/* 1210 */ lw     $t1, 0x4($t8)
/* 1214 */ sw     $at, 0x0($t7)
/* 1218 */ lw     $at, 0x8($t8)
/* 121C */ sw     $t1, 0x4($t7)
/* 1220 */ sw     $at, 0x8($t7)
/* 1224 */ lbu    $v1, 0xAF($s0)
/* 1228 */ andi   $t2, $v1, 0x8
/* 122C */ beqz   $t2, .L1238
/* 1230 */ xori   $t3, $v1, 0x8
/* 1234 */ sb     $t3, 0xAF($s0)
.L1238:
/* 1238 */ lw     $t9, GOT_bitTableGet($gp)
/* 123C */ addiu  $a0, $zero, 0x2FB
/* 1240 */ jalr   $t9
/* 1244 */ nop
/* 1248 */ bnez   $v0, .L12C8
/* 124C */ lw     $gp, 0x18($sp)
/* 1250 */ lh     $t4, 0xA0($s0)
/* 1254 */ addiu  $at, $zero, 0x7
/* 1258 */ or     $a0, $s0, $zero
/* 125C */ beq    $t4, $at, .L127C
/* 1260 */ nop
/* 1264 */ lw     $t9, GOT_objSetAnim($gp)
/* 1268 */ addiu  $a1, $zero, 0x7
/* 126C */ addiu  $a2, $zero, 0x0
/* 1270 */ jalr   $t9
/* 1274 */ or     $a3, $zero, $zero
/* 1278 */ lw     $gp, 0x18($sp)
.L127C:
/* 127C */ lw     $t5, GOT_D_8008C950($gp)
/* 1280 */ lui    $a1, 0x3BA3
/* 1284 */ ori    $a1, $a1, 0xD70A
/* 1288 */ lbu    $t5, 0x0($t5)
/* 128C */ or     $a0, $s0, $zero
/* 1290 */ lui    $at, 0x4F80
/* 1294 */ mtc1   $t5, $f4
/* 1298 */ bgez   $t5, .L12AC
/* 129C */ cvt.s.w $f4, $f4
/* 12A0 */ mtc1   $at, $f6
/* 12A4 */ nop
/* 12A8 */ add.s  $f4, $f4, $f6
.L12AC:
/* 12AC */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 12B0 */ mfc1   $a2, $f4
/* 12B4 */ or     $a3, $zero, $zero
/* 12B8 */ jalr   $t9
/* 12BC */ nop
/* 12C0 */ b      .L133C
/* 12C4 */ lw     $gp, 0x18($sp)
.L12C8:
/* 12C8 */ lh     $t6, 0xA0($s0)
/* 12CC */ addiu  $at, $zero, 0x2
/* 12D0 */ or     $a0, $s0, $zero
/* 12D4 */ beq    $t6, $at, .L12F4
/* 12D8 */ nop
/* 12DC */ lw     $t9, GOT_objSetAnim($gp)
/* 12E0 */ addiu  $a1, $zero, 0x2
/* 12E4 */ addiu  $a2, $zero, 0x0
/* 12E8 */ jalr   $t9
/* 12EC */ or     $a3, $zero, $zero
/* 12F0 */ lw     $gp, 0x18($sp)
.L12F4:
/* 12F4 */ lw     $t0, GOT_D_8008C950($gp)
/* 12F8 */ lui    $a1, 0x3BA3
/* 12FC */ ori    $a1, $a1, 0xD70A
/* 1300 */ lbu    $t0, 0x0($t0)
/* 1304 */ or     $a0, $s0, $zero
/* 1308 */ lui    $at, 0x4F80
/* 130C */ mtc1   $t0, $f8
/* 1310 */ bgez   $t0, .L1324
/* 1314 */ cvt.s.w $f8, $f8
/* 1318 */ mtc1   $at, $f10
/* 131C */ nop
/* 1320 */ add.s  $f8, $f8, $f10
.L1324:
/* 1324 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1328 */ mfc1   $a2, $f8
/* 132C */ or     $a3, $zero, $zero
/* 1330 */ jalr   $t9
/* 1334 */ nop
/* 1338 */ lw     $gp, 0x18($sp)
.L133C:
/* 133C */ lbu    $t9, 0xAF($s0)
/* 1340 */ andi   $t7, $t9, 0x1
/* 1344 */ beql   $t7, $zero, .L13A4
/* 1348 */ lbu    $t1, 0xAF($s0)
/* 134C */ lw     $t9, GOT_bitTableGet($gp)
/* 1350 */ addiu  $a0, $zero, 0x2FB
/* 1354 */ jalr   $t9
/* 1358 */ nop
/* 135C */ bnez   $v0, .L13A0
/* 1360 */ lw     $gp, 0x18($sp)
/* 1364 */ lw     $t9, GOT_bitTableSet($gp)
/* 1368 */ addiu  $a0, $zero, 0x2FB
/* 136C */ addiu  $a1, $zero, 0x1
/* 1370 */ jalr   $t9
/* 1374 */ nop
/* 1378 */ lw     $t8, 0x3C($sp)
/* 137C */ lw     $gp, 0x18($sp)
/* 1380 */ or     $a0, $zero, $zero
/* 1384 */ sb     $zero, 0x29($t8)
/* 1388 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 138C */ ori    $a1, $zero, 0x8000
/* 1390 */ jalr   $t9
/* 1394 */ nop
/* 1398 */ b      .L1484
/* 139C */ lw     $gp, 0x18($sp)
.L13A0:
/* 13A0 */ lbu    $t1, 0xAF($s0)
.L13A4:
/* 13A4 */ andi   $t2, $t1, 0x1
/* 13A8 */ beql   $t2, $zero, .L1488
/* 13AC */ lw     $ra, 0x1C($sp)
/* 13B0 */ lw     $s0, GOT_gDLL_hud($gp)
/* 13B4 */ lw     $t3, 0x0($s0)
/* 13B8 */ lw     $t4, 0x0($t3)
/* 13BC */ lw     $t9, 0x2C($t4)  # gDLL_hud[10]
/* 13C0 */ jalr   $t9
/* 13C4 */ nop
/* 13C8 */ addiu  $at, $zero, 0x387
/* 13CC */ bne    $v0, $at, .L1484
/* 13D0 */ lw     $gp, 0x18($sp)
/* 13D4 */ lw     $t5, 0x0($s0)
/* 13D8 */ addiu  $a0, $sp, 0x24
/* 13DC */ addiu  $a1, $zero, 0x3
/* 13E0 */ lw     $t6, 0x0($t5)
/* 13E4 */ lw     $t9, 0x24($t6)  # gDLL_hud[8]
/* 13E8 */ jalr   $t9
/* 13EC */ nop
/* 13F0 */ lw     $gp, 0x18($sp)
/* 13F4 */ bltz   $v0, .L1484
/* 13F8 */ or     $s0, $v0, $zero
/* 13FC */ lw     $t9, GOT_bitTableSet($gp)
/* 1400 */ addiu  $a0, $zero, 0x310
/* 1404 */ addiu  $a1, $zero, 0x1
/* 1408 */ jalr   $t9
/* 140C */ nop
/* 1410 */ lw     $t0, 0x3C($sp)
/* 1414 */ lw     $a0, 0x38($sp)
/* 1418 */ lw     $gp, 0x18($sp)
/* 141C */ lbu    $t7, 0x29($t0)
/* 1420 */ addiu  $a1, $zero, 0xF
/* 1424 */ addiu  $t8, $t7, 0x1
/* 1428 */ sb     $t8, 0x29($t0)
/* 142C */ lw     $t1, 0x68($a0)
/* 1430 */ lw     $t2, 0x0($t1)
/* 1434 */ lw     $t9, 0x10C($t2)
/* 1438 */ jalr   $t9
/* 143C */ nop
/* 1440 */ lw     $t4, 0x68($v0)
/* 1444 */ sll    $a1, $s0, 16
/* 1448 */ sra    $t3, $a1, 16
/* 144C */ lw     $t5, 0x0($t4)
/* 1450 */ lw     $gp, 0x18($sp)
/* 1454 */ or     $a1, $t3, $zero
/* 1458 */ lw     $t9, 0x34($t5)
/* 145C */ or     $a0, $v0, $zero
/* 1460 */ jalr   $t9
/* 1464 */ nop
/* 1468 */ lw     $gp, 0x18($sp)
/* 146C */ or     $a0, $zero, $zero
/* 1470 */ ori    $a1, $zero, 0x8000
/* 1474 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 1478 */ jalr   $t9
/* 147C */ nop
/* 1480 */ lw     $gp, 0x18($sp)
.L1484:
/* 1484 */ lw     $ra, 0x1C($sp)
.L1488:
/* 1488 */ lw     $s0, 0x14($sp)
/* 148C */ addiu  $sp, $sp, 0x40
/* 1490 */ jr     $ra
/* 1494 */ nop
/* 1498 */ nop
/* 149C */ nop

dll_rodata
ro_0:
    .asciz "diff %d\n"
    .balign 4
jtbl_C:
    .gpword .L224
    .gpword .L1B8
    .gpword .L1D4
    .gpword .L224
    .gpword .L1F0
    .gpword .L224
    .gpword .L20C
jtbl_28:
    .gpword .L458
    .gpword .L3EC
    .gpword .L408
    .gpword .L458
    .gpword .L424
    .gpword .L458
    .gpword .L440
jtbl_44:
    .gpword .LBF8
    .gpword .LC14
    .gpword .LC30
    .gpword .LC4C
    .gpword .LC68
ro_58:
    .word 0x3D23D70A  # 0.04f
ro_5C:
    .word 0x3C23D70A  # 0.01f

dll_data
data_0:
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
data_DC:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x3CA3D70A  # 0.02f
    .word 0x429E0000  # 79f
    .word 0x43180000  # 152f
    .word 0x41A00000  # 20f
    .word 0x41A00000  # 20f
    .word 0x3C23D70A  # 0.01f
    .word 0x430A0000  # 138f
    .word 0xC0C00000  # -6f
    .word 0x41A00000  # 20f
    .word 0x41A00000  # 20f
    .word 0x3CA3D70A  # 0.02f
    .word 0xC2920000  # -73f
    .word 0xC2400000  # -48f
    .word 0x41A00000  # 20f
    .word 0x41A00000  # 20f
    .word 0x3CA3D70A  # 0.02f
    .word 0xC3780000  # -248f
    .word 0xC0E00000  # -7f
    .word 0x00000000
    .word 0x00000000
    .word 0x3CA3D70A  # 0.02f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x3CA3D70A  # 0.02f
data_154:
    .word 0x00000166
    .word 0x00000167
    .word 0x00000256
data_160:
    .word 0x00000166
    .word 0x00000167
    .word 0x00000256
    .word 0x00000000
