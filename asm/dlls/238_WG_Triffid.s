# DLL 238 (id 0x801D): WG_Triffid (objects: WG_Triffid)
# text 0xCB0, rodata 0x10, data 0x30, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WG_Triffid_ctor
dll_dtor   WG_Triffid_dtor
dll_export WG_Triffid_setup  # 0
dll_export WG_Triffid_control  # 1
dll_export WG_Triffid_update  # 2
dll_export WG_Triffid_print  # 3
dll_export WG_Triffid_free  # 4
dll_export WG_Triffid_getModelFlags  # 5
dll_export WG_Triffid_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import objHitsOff, 0x1C
got_import objGetPlayer, 0x20
got_import gDLL_animseq, 0x24
got_import D_8008C958, 0x28
got_import objAdvanceAnim, 0x2C
got_import sqrtf, 0x30
got_import gDLL_partfx, 0x34
got_import gDLL_objfsa, 0x38
got_import objDrawModel, 0x3C
got_import objFreeObjectType, 0x40
got_import objFreeObject, 0x44
got_import objHitsOn, 0x48
got_import objSetAttack, 0x4C
got_import hitAddExtraObject, 0x50
got_import objSendMessageToAll, 0x54
got_import D_8008C950, 0x58
dll_gp_relocs
    .word WG_Triffid_initStates
    .word WG_Triffid_ctor
    .word WG_Triffid_setup
    .word WG_Triffid_control
    .word WG_Triffid_print
    .word WG_Triffid_free
    .word WG_Triffid_stateWaitTarget
    .word WG_Triffid_stateAttack
    .word WG_Triffid_stateDying
    .word WG_Triffid_stateDead
dll_data_relocs
dll_got_end

dll_text

# same code as WG_PollenPod_initStates: fills the tables of 4 move states and 1 logic state
glabel WG_Triffid_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $v0, $v0, %lo(bss_0)
/* 0014 */ lw     $t6, GOT_text($gp)
/* 0018 */ lw     $t7, GOT_text($gp)
/* 001C */ lw     $t8, GOT_text($gp)
/* 0020 */ lw     $t9, GOT_text($gp)
/* 0024 */ lw     $t0, GOT_text($gp)
/* 0028 */ lw     $at, GOT_bss($gp)
/* 002C */ addiu  $t6, $t6, %lo(WG_Triffid_stateWaitTarget)
/* 0030 */ addiu  $t7, $t7, %lo(WG_Triffid_stateAttack)
/* 0034 */ addiu  $t8, $t8, %lo(WG_Triffid_stateDying)
/* 0038 */ addiu  $t9, $t9, %lo(WG_Triffid_stateDead)
/* 003C */ sw     $t6, 0x0($v0)
/* 0040 */ sw     $t7, 0x4($v0)
/* 0044 */ sw     $t8, 0x8($v0)
/* 0048 */ sw     $t9, 0xC($v0)
/* 004C */ addiu  $t0, $t0, %lo(WG_Triffid_stateEmpty)
/* 0050 */ sw     $t0, %lo(bss_10)($at)
/* 0054 */ jr     $ra
/* 0058 */ nop

glabel WG_Triffid_ctor
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x20
/* 006C */ sw     $ra, 0x1C($sp)
/* 0070 */ sw     $gp, 0x18($sp)
/* 0074 */ sw     $a0, 0x20($sp)
/* 0078 */ lw     $t9, GOT_text($gp)
/* 007C */ addiu  $t9, $t9, %lo(WG_Triffid_initStates)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ addiu  $sp, $sp, 0x20
/* 0094 */ jr     $ra
/* 0098 */ nop

glabel WG_Triffid_dtor
/* 009C */ sw     $a0, 0x0($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 0
glabel WG_Triffid_setup
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0x48
/* 00B8 */ sw     $s1, 0x2C($sp)
/* 00BC */ or     $s1, $a0, $zero
/* 00C0 */ sw     $ra, 0x34($sp)
/* 00C4 */ sw     $gp, 0x30($sp)
/* 00C8 */ sw     $s0, 0x28($sp)
/* 00CC */ lw     $s0, 0xB8($s1)
/* 00D0 */ beqz   $a2, .LDC
/* 00D4 */ addiu  $v0, $zero, 0x6
/* 00D8 */ addiu  $v0, $zero, 0x7
.LDC:
/* 00DC */ lbu    $t6, 0x2B($a1)
/* 00E0 */ addiu  $t0, $zero, 0x1
/* 00E4 */ addiu  $t1, $zero, 0x108
/* 00E8 */ andi   $t7, $t6, 0x20
/* 00EC */ bnez   $t7, .LFC
/* 00F0 */ lui    $at, 0x41A0
/* 00F4 */ ori    $t8, $v0, 0x8
/* 00F8 */ andi   $v0, $t8, 0xFF
.LFC:
/* 00FC */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0100 */ mtc1   $at, $f4
/* 0104 */ sw     $t0, 0x10($sp)
/* 0108 */ lw     $t2, 0x0($t2)
/* 010C */ sw     $t1, 0x14($sp)
/* 0110 */ sw     $v0, 0x18($sp)
/* 0114 */ swc1   $f4, 0x1C($sp)
/* 0118 */ lw     $t3, 0x0($t2)
/* 011C */ or     $a0, $s1, $zero
/* 0120 */ or     $a2, $s0, $zero
/* 0124 */ lw     $t9, 0x58($t3)  # gDLL_baddiecontrol[21]
/* 0128 */ addiu  $a3, $zero, 0x4
/* 012C */ jalr   $t9
/* 0130 */ nop
/* 0134 */ lw     $gp, 0x30($sp)
/* 0138 */ sw     $zero, 0xBC($s1)
/* 013C */ lw     $a0, 0x3F4($s0)
/* 0140 */ lw     $t9, GOT_bzero($gp)
/* 0144 */ addiu  $a1, $zero, 0x8
/* 0148 */ sw     $a0, 0x3C($sp)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $v0, 0x3C($sp)
/* 0158 */ lw     $gp, 0x30($sp)
/* 015C */ mtc1   $zero, $f0
/* 0160 */ addiu  $t4, $zero, 0x1
/* 0164 */ sb     $t4, 0x4($v0)
/* 0168 */ swc1   $f0, 0x0($v0)
/* 016C */ lw     $t9, GOT_objSetAnim($gp)
/* 0170 */ mfc1   $a2, $f0
/* 0174 */ or     $a0, $s1, $zero
/* 0178 */ or     $a1, $zero, $zero
/* 017C */ jalr   $t9
/* 0180 */ or     $a3, $zero, $zero
/* 0184 */ lw     $gp, 0x30($sp)
/* 0188 */ lw     $t5, 0x0($s0)
/* 018C */ lui    $at, 0x100
/* 0190 */ addiu  $t7, $zero, 0x1
/* 0194 */ or     $t6, $t5, $at
/* 0198 */ sh     $zero, 0x26C($s0)
/* 019C */ sh     $zero, 0x268($s0)
/* 01A0 */ sw     $t6, 0x0($s0)
/* 01A4 */ sb     $t7, 0x348($s0)
/* 01A8 */ sh     $zero, 0x3B6($s0)
/* 01AC */ sb     $zero, 0x3B4($s0)
/* 01B0 */ sb     $zero, 0x25B($s0)
/* 01B4 */ lw     $t9, GOT_objHitsOff($gp)
/* 01B8 */ or     $a0, $s1, $zero
/* 01BC */ jalr   $t9
/* 01C0 */ nop
/* 01C4 */ lw     $gp, 0x30($sp)
/* 01C8 */ lw     $ra, 0x34($sp)
/* 01CC */ lw     $s0, 0x28($sp)
/* 01D0 */ lw     $s1, 0x2C($sp)
/* 01D4 */ jr     $ra
/* 01D8 */ addiu  $sp, $sp, 0x48

# export 1
glabel WG_Triffid_control
/* 01DC */ lui    $gp, 0x0
/* 01E0 */ ori    $gp, $gp, 0x0
/* 01E4 */ nop
/* 01E8 */ addiu  $sp, $sp, -0xA0
/* 01EC */ sw     $s2, 0x34($sp)
/* 01F0 */ or     $s2, $a0, $zero
/* 01F4 */ sw     $ra, 0x44($sp)
/* 01F8 */ sw     $gp, 0x40($sp)
/* 01FC */ sw     $s4, 0x3C($sp)
/* 0200 */ sw     $s3, 0x38($sp)
/* 0204 */ sw     $s1, 0x30($sp)
/* 0208 */ sw     $s0, 0x2C($sp)
/* 020C */ lw     $t7, GOT_data($gp)
/* 0210 */ addiu  $t6, $sp, 0x98
/* 0214 */ addiu  $t7, $t7, %lo(data_1C)
/* 0218 */ lw     $at, 0x0($t7)
/* 021C */ lw     $t1, 0x4($t7)
/* 0220 */ sw     $at, 0x0($t6)
/* 0224 */ sw     $t1, 0x4($t6)
/* 0228 */ lw     $t9, GOT_objGetPlayer($gp)
/* 022C */ lw     $s4, 0xB8($s2)
/* 0230 */ lw     $s0, 0x4C($s2)
/* 0234 */ jalr   $t9
/* 0238 */ lw     $s3, 0x3F4($s4)
/* 023C */ lw     $t2, 0xDC($s2)
/* 0240 */ lw     $gp, 0x40($sp)
/* 0244 */ or     $s1, $v0, $zero
/* 0248 */ bnel   $t2, $zero, .L698
/* 024C */ lw     $ra, 0x44($sp)
/* 0250 */ lw     $t3, 0xE0($s2)
/* 0254 */ bnez   $t3, .L2A8
/* 0258 */ nop
/* 025C */ lwc1   $f4, 0x8($s0)
/* 0260 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0264 */ or     $a1, $s2, $zero
/* 0268 */ swc1   $f4, 0xC($s2)
/* 026C */ lwc1   $f6, 0xC($s0)
/* 0270 */ addiu  $a2, $zero, -0x1
/* 0274 */ swc1   $f6, 0x10($s2)
/* 0278 */ lwc1   $f8, 0x10($s0)
/* 027C */ swc1   $f8, 0x14($s2)
/* 0280 */ lw     $t4, 0x0($t4)
/* 0284 */ lb     $a0, 0x2E($s0)
/* 0288 */ lw     $t5, 0x0($t4)
/* 028C */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x40($sp)
/* 029C */ addiu  $t8, $zero, 0x1
/* 02A0 */ b      .L694
/* 02A4 */ sw     $t8, 0xE0($s2)
.L2A8:
/* 02A8 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 02AC */ or     $a0, $s2, $zero
/* 02B0 */ or     $a1, $s4, $zero
/* 02B4 */ lw     $t6, 0x0($t6)
/* 02B8 */ or     $a2, $zero, $zero
/* 02BC */ lw     $t7, 0x0($t6)
/* 02C0 */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ beqz   $v0, .L694
/* 02D0 */ lw     $gp, 0x40($sp)
/* 02D4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 02D8 */ lw     $a2, GOT_D_8008C958($gp)
/* 02DC */ or     $a0, $s2, $zero
/* 02E0 */ lw     $a1, 0x0($s3)
/* 02E4 */ or     $a3, $zero, $zero
/* 02E8 */ jalr   $t9
/* 02EC */ lw     $a2, 0x0($a2)
/* 02F0 */ mtc1   $zero, $f10
/* 02F4 */ lw     $gp, 0x40($sp)
/* 02F8 */ sw     $zero, 0x2C8($s4)
/* 02FC */ beqz   $s1, .L3B0
/* 0300 */ swc1   $f10, 0x2B8($s4)
/* 0304 */ lh     $v0, 0x26C($s4)
/* 0308 */ addiu  $at, $zero, 0x2
/* 030C */ beq    $v0, $at, .L3B0
/* 0310 */ addiu  $at, $zero, 0x3
/* 0314 */ beql   $v0, $at, .L3B4
/* 0318 */ lbu    $t2, 0x3B0($s4)
/* 031C */ lwc1   $f16, 0x18($s1)
/* 0320 */ lwc1   $f18, 0x18($s2)
/* 0324 */ lw     $t9, GOT_sqrtf($gp)
/* 0328 */ sub.s  $f4, $f16, $f18
/* 032C */ swc1   $f4, 0x78($sp)
/* 0330 */ lwc1   $f8, 0x1C($s2)
/* 0334 */ lwc1   $f6, 0x1C($s1)
/* 0338 */ sub.s  $f10, $f6, $f8
/* 033C */ lwc1   $f6, 0x78($sp)
/* 0340 */ swc1   $f10, 0x7C($sp)
/* 0344 */ lwc1   $f18, 0x20($s2)
/* 0348 */ lwc1   $f16, 0x20($s1)
/* 034C */ mul.s  $f8, $f6, $f6
/* 0350 */ lwc1   $f10, 0x7C($sp)
/* 0354 */ sub.s  $f4, $f16, $f18
/* 0358 */ mul.s  $f16, $f10, $f10
/* 035C */ swc1   $f4, 0x80($sp)
/* 0360 */ lwc1   $f4, 0x80($sp)
/* 0364 */ mul.s  $f6, $f4, $f4
/* 0368 */ add.s  $f18, $f8, $f16
/* 036C */ jalr   $t9
/* 0370 */ add.s  $f12, $f6, $f18
/* 0374 */ lhu    $t1, 0x3E2($s4)
/* 0378 */ lw     $gp, 0x40($sp)
/* 037C */ lui    $at, 0x4F80
/* 0380 */ mtc1   $t1, $f10
/* 0384 */ bgez   $t1, .L398
/* 0388 */ cvt.s.w $f8, $f10
/* 038C */ mtc1   $at, $f16
/* 0390 */ nop
/* 0394 */ add.s  $f8, $f8, $f16
.L398:
/* 0398 */ c.lt.s $f0, $f8
/* 039C */ nop
/* 03A0 */ bc1fl  .L3B4
/* 03A4 */ lbu    $t2, 0x3B0($s4)
/* 03A8 */ sw     $s1, 0x2C8($s4)
/* 03AC */ swc1   $f0, 0x2B8($s4)
.L3B0:
/* 03B0 */ lbu    $t2, 0x3B0($s4)
.L3B4:
/* 03B4 */ addiu  $t4, $zero, -0x1
/* 03B8 */ andi   $t3, $t2, 0x20
/* 03BC */ bnez   $t3, .L404
/* 03C0 */ nop
/* 03C4 */ sw     $t4, 0x10($sp)
/* 03C8 */ lh     $t5, 0x3A6($s4)
/* 03CC */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 03D0 */ or     $a0, $s2, $zero
/* 03D4 */ sw     $t5, 0x14($sp)
/* 03D8 */ lh     $t8, 0x3A4($s4)
/* 03DC */ lw     $t6, 0x0($t6)
/* 03E0 */ or     $a1, $s4, $zero
/* 03E4 */ sw     $t8, 0x18($sp)
/* 03E8 */ lw     $t7, 0x0($t6)
/* 03EC */ addiu  $a2, $s4, 0x3B2
/* 03F0 */ addiu  $a3, $zero, -0x1
/* 03F4 */ lw     $t9, 0x3C($t7)  # gDLL_baddiecontrol[14]
/* 03F8 */ jalr   $t9
/* 03FC */ nop
/* 0400 */ lw     $gp, 0x40($sp)
.L404:
/* 0404 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0408 */ lh     $a3, 0x39E($s4)
/* 040C */ sw     $zero, 0x1C($sp)
/* 0410 */ lw     $t1, 0x0($t1)
/* 0414 */ sw     $zero, 0x18($sp)
/* 0418 */ sw     $zero, 0x14($sp)
/* 041C */ sw     $zero, 0x10($sp)
/* 0420 */ lw     $t2, 0x0($t1)
/* 0424 */ addiu  $s0, $s4, 0x34C
/* 0428 */ or     $a2, $s0, $zero
/* 042C */ lw     $t9, 0x54($t2)  # gDLL_baddiecontrol[20]
/* 0430 */ or     $a0, $s2, $zero
/* 0434 */ or     $a1, $s4, $zero
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ lb     $t3, 0x348($s4)
/* 0444 */ lw     $gp, 0x40($sp)
/* 0448 */ addiu  $t5, $s4, 0x3A8
/* 044C */ blezl  $t3, .L5C4
/* 0450 */ lh     $v0, 0x26C($s4)
/* 0454 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0458 */ lh     $a3, 0x39E($s4)
/* 045C */ lw     $t4, GOT_data($gp)
/* 0460 */ lw     $t8, 0x0($t8)
/* 0464 */ addiu  $s3, $sp, 0x60
/* 0468 */ addiu  $t4, $t4, %lo(data_0)
/* 046C */ sw     $t4, 0x14($sp)
/* 0470 */ sw     $s3, 0x20($sp)
/* 0474 */ sw     $t5, 0x1C($sp)
/* 0478 */ sw     $zero, 0x18($sp)
/* 047C */ sw     $zero, 0x10($sp)
/* 0480 */ lw     $t6, 0x0($t8)
/* 0484 */ or     $a0, $s2, $zero
/* 0488 */ or     $a1, $s4, $zero
/* 048C */ lw     $t9, 0x50($t6)  # gDLL_baddiecontrol[19]
/* 0490 */ or     $a2, $s0, $zero
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ beqz   $v0, .L608
/* 04A0 */ lw     $gp, 0x40($sp)
/* 04A4 */ lw     $a0, 0xC8($s1)
/* 04A8 */ lw     $t7, 0x68($a0)
/* 04AC */ lw     $t1, 0x0($t7)
/* 04B0 */ lw     $t9, 0x50($t1)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ slti   $at, $v0, 0x4
/* 04C0 */ lw     $gp, 0x40($sp)
/* 04C4 */ bnez   $at, .L4D0
/* 04C8 */ or     $v1, $v0, $zero
/* 04CC */ addiu  $v1, $zero, 0x3
.L4D0:
/* 04D0 */ sll    $t2, $v1, 1
/* 04D4 */ addiu  $t3, $sp, 0x98
/* 04D8 */ addu   $t0, $t2, $t3
/* 04DC */ lh     $t4, 0x0($t0)
/* 04E0 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 04E4 */ addiu  $t5, $zero, -0x1
/* 04E8 */ mtc1   $t4, $f4
/* 04EC */ lw     $t8, 0x0($s1)
/* 04F0 */ sw     $t5, 0x10($sp)
/* 04F4 */ cvt.s.w $f6, $f4
/* 04F8 */ sw     $t0, 0x4C($sp)
/* 04FC */ sw     $zero, 0x14($sp)
/* 0500 */ lui    $a3, 0x20
/* 0504 */ ori    $a3, $a3, 0x1
/* 0508 */ or     $a0, $s2, $zero
/* 050C */ swc1   $f6, 0x68($sp)
/* 0510 */ lw     $t6, 0x0($t8)
/* 0514 */ addiu  $a1, $zero, 0x323
/* 0518 */ or     $a2, $s3, $zero
/* 051C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lwc1   $f18, 0x6C($sp)
/* 052C */ lwc1   $f10, 0xC($s2)
/* 0530 */ lwc1   $f8, 0x70($sp)
/* 0534 */ lw     $t0, 0x4C($sp)
/* 0538 */ sub.s  $f16, $f18, $f10
/* 053C */ lwc1   $f18, 0x74($sp)
/* 0540 */ lw     $gp, 0x40($sp)
/* 0544 */ addiu  $s0, $zero, 0x3
/* 0548 */ swc1   $f16, 0x6C($sp)
/* 054C */ lwc1   $f4, 0x10($s2)
/* 0550 */ sub.s  $f6, $f8, $f4
/* 0554 */ swc1   $f6, 0x70($sp)
/* 0558 */ lwc1   $f10, 0x14($s2)
/* 055C */ sub.s  $f16, $f18, $f10
/* 0560 */ swc1   $f16, 0x74($sp)
/* 0564 */ lh     $t7, 0x0($t0)
/* 0568 */ mtc1   $t7, $f8
/* 056C */ nop
/* 0570 */ cvt.s.w $f4, $f8
/* 0574 */ swc1   $f4, 0x68($sp)
.L578:
/* 0578 */ lw     $t2, 0x0($s1)
/* 057C */ addiu  $t1, $zero, -0x1
/* 0580 */ sw     $t1, 0x10($sp)
/* 0584 */ sw     $zero, 0x14($sp)
/* 0588 */ lw     $t3, 0x0($t2)
/* 058C */ or     $a0, $s2, $zero
/* 0590 */ addiu  $a1, $zero, 0x324
/* 0594 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0598 */ or     $a2, $s3, $zero
/* 059C */ addiu  $a3, $zero, 0x2
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ or     $v1, $s0, $zero
/* 05AC */ lw     $gp, 0x40($sp)
/* 05B0 */ bnez   $s0, .L578
/* 05B4 */ addiu  $s0, $s0, -0x1
/* 05B8 */ b      .L608
/* 05BC */ nop
/* 05C0 */ lh     $v0, 0x26C($s4)
.L5C4:
/* 05C4 */ addiu  $at, $zero, 0x3
/* 05C8 */ beq    $v0, $at, .L608
/* 05CC */ addiu  $at, $zero, 0x2
/* 05D0 */ beq    $v0, $at, .L608
/* 05D4 */ nop
/* 05D8 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 05DC */ or     $a0, $s2, $zero
/* 05E0 */ or     $a1, $s4, $zero
/* 05E4 */ lw     $t4, 0x0($t4)
/* 05E8 */ addiu  $a2, $zero, 0x2
/* 05EC */ lw     $t5, 0x0($t4)
/* 05F0 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 05F4 */ jalr   $t9
/* 05F8 */ nop
/* 05FC */ lw     $gp, 0x40($sp)
/* 0600 */ addiu  $t8, $zero, 0x1
/* 0604 */ sb     $t8, 0x4($s3)
.L608:
/* 0608 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 060C */ or     $a0, $s2, $zero
/* 0610 */ or     $a1, $s4, $zero
/* 0614 */ lw     $t6, 0x0($t6)
/* 0618 */ addiu  $a2, $zero, 0x0
/* 061C */ addiu  $a3, $zero, -0x1
/* 0620 */ lw     $t7, 0x0($t6)
/* 0624 */ lw     $t9, 0x2C($t7)  # gDLL_baddiecontrol[10]
/* 0628 */ jalr   $t9
/* 062C */ nop
/* 0630 */ lw     $gp, 0x40($sp)
/* 0634 */ lw     $t1, 0xC0($s2)
/* 0638 */ or     $a0, $s2, $zero
/* 063C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0640 */ lw     $t2, GOT_bss($gp)
/* 0644 */ lw     $t3, GOT_bss($gp)
/* 0648 */ sw     $t1, 0x3AC($s4)
/* 064C */ sw     $zero, 0xC0($s2)
/* 0650 */ lw     $t4, 0x0($t4)
/* 0654 */ lw     $at, GOT_D_8008C958($gp)
/* 0658 */ addiu  $t2, $t2, %lo(bss_0)
/* 065C */ addiu  $t3, $t3, %lo(bss_10)
/* 0660 */ sw     $t3, 0x14($sp)
/* 0664 */ sw     $t2, 0x10($sp)
/* 0668 */ lw     $t5, 0x0($t4)
/* 066C */ lwc1   $f0, 0x0($at)
/* 0670 */ or     $a1, $s4, $zero
/* 0674 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0678 */ mfc1   $a2, $f0
/* 067C */ mfc1   $a3, $f0
/* 0680 */ jalr   $t9
/* 0684 */ nop
/* 0688 */ lw     $t8, 0x3AC($s4)
/* 068C */ lw     $gp, 0x40($sp)
/* 0690 */ sw     $t8, 0xC0($s2)
.L694:
/* 0694 */ lw     $ra, 0x44($sp)
.L698:
/* 0698 */ lw     $s0, 0x2C($sp)
/* 069C */ lw     $s1, 0x30($sp)
/* 06A0 */ lw     $s2, 0x34($sp)
/* 06A4 */ lw     $s3, 0x38($sp)
/* 06A8 */ lw     $s4, 0x3C($sp)
/* 06AC */ jr     $ra
/* 06B0 */ addiu  $sp, $sp, 0xA0

# export 2
glabel WG_Triffid_update
/* 06B4 */ sw     $a0, 0x0($sp)
/* 06B8 */ jr     $ra
/* 06BC */ nop

# export 3
glabel WG_Triffid_print
/* 06C0 */ lui    $gp, 0x0
/* 06C4 */ ori    $gp, $gp, 0x0
/* 06C8 */ nop
/* 06CC */ addiu  $sp, $sp, -0x28
/* 06D0 */ sw     $ra, 0x24($sp)
/* 06D4 */ sw     $gp, 0x20($sp)
/* 06D8 */ lb     $t6, 0x3F($sp)
/* 06DC */ beql   $t6, $zero, .L714
/* 06E0 */ lw     $ra, 0x24($sp)
/* 06E4 */ lw     $t7, 0xDC($a0)
/* 06E8 */ lw     $t8, 0x38($sp)
/* 06EC */ lui    $at, 0x3F80
/* 06F0 */ bnel   $t7, $zero, .L714
/* 06F4 */ lw     $ra, 0x24($sp)
/* 06F8 */ lw     $t9, GOT_objDrawModel($gp)
/* 06FC */ mtc1   $at, $f18
/* 0700 */ sw     $t8, 0x10($sp)
/* 0704 */ jalr   $t9
/* 0708 */ swc1   $f18, 0x14($sp)
/* 070C */ lw     $gp, 0x20($sp)
/* 0710 */ lw     $ra, 0x24($sp)
.L714:
/* 0714 */ addiu  $sp, $sp, 0x28
/* 0718 */ jr     $ra
/* 071C */ nop

# export 4
glabel WG_Triffid_free
/* 0720 */ lui    $gp, 0x0
/* 0724 */ ori    $gp, $gp, 0x0
/* 0728 */ nop
/* 072C */ addiu  $sp, $sp, -0x28
/* 0730 */ sw     $ra, 0x1C($sp)
/* 0734 */ sw     $gp, 0x18($sp)
/* 0738 */ sw     $a1, 0x2C($sp)
/* 073C */ or     $a3, $a0, $zero
/* 0740 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0744 */ lw     $t6, 0xB8($a3)
/* 0748 */ sw     $a3, 0x28($sp)
/* 074C */ or     $a0, $a3, $zero
/* 0750 */ addiu  $a1, $zero, 0x4
/* 0754 */ jalr   $t9
/* 0758 */ sw     $t6, 0x24($sp)
/* 075C */ lw     $a3, 0x28($sp)
/* 0760 */ lw     $gp, 0x18($sp)
/* 0764 */ lw     $a0, 0xC8($a3)
/* 0768 */ beqz   $a0, .L78C
/* 076C */ nop
/* 0770 */ lw     $t9, GOT_objFreeObject($gp)
/* 0774 */ sw     $a3, 0x28($sp)
/* 0778 */ jalr   $t9
/* 077C */ nop
/* 0780 */ lw     $a3, 0x28($sp)
/* 0784 */ lw     $gp, 0x18($sp)
/* 0788 */ sw     $zero, 0xC8($a3)
.L78C:
/* 078C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0790 */ or     $a0, $a3, $zero
/* 0794 */ lw     $a1, 0x24($sp)
/* 0798 */ lw     $t7, 0x0($t7)
/* 079C */ addiu  $a2, $zero, 0x20
/* 07A0 */ lw     $t8, 0x0($t7)
/* 07A4 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 07A8 */ jalr   $t9
/* 07AC */ nop
/* 07B0 */ lw     $gp, 0x18($sp)
/* 07B4 */ lw     $ra, 0x1C($sp)
/* 07B8 */ addiu  $sp, $sp, 0x28
/* 07BC */ jr     $ra
/* 07C0 */ nop

# export 5
glabel WG_Triffid_getModelFlags
/* 07C4 */ sw     $a0, 0x0($sp)
/* 07C8 */ addiu  $v0, $zero, 0x9
/* 07CC */ jr     $ra
/* 07D0 */ nop

# export 6
glabel WG_Triffid_getStateSize
/* 07D4 */ sw     $a0, 0x0($sp)
/* 07D8 */ sw     $a1, 0x4($sp)
/* 07DC */ addiu  $v0, $zero, 0x404
/* 07E0 */ jr     $ra
/* 07E4 */ nop

# state 0: idle until it has a target
glabel WG_Triffid_stateWaitTarget
/* 07E8 */ lui    $gp, 0x0
/* 07EC */ ori    $gp, $gp, 0x0
/* 07F0 */ nop
/* 07F4 */ addiu  $sp, $sp, -0x28
/* 07F8 */ sw     $s0, 0x18($sp)
/* 07FC */ or     $s0, $a0, $zero
/* 0800 */ sw     $ra, 0x24($sp)
/* 0804 */ sw     $gp, 0x20($sp)
/* 0808 */ sw     $s1, 0x1C($sp)
/* 080C */ sw     $a1, 0x2C($sp)
/* 0810 */ sw     $a2, 0x30($sp)
/* 0814 */ lw     $v0, 0xB8($s0)
/* 0818 */ lw     $t6, 0x2C($sp)
/* 081C */ lw     $s1, 0x3F4($v0)
/* 0820 */ sb     $zero, 0x341($t6)
/* 0824 */ lbu    $t7, 0x4($s1)
/* 0828 */ beqz   $t7, .L86C
/* 082C */ nop
/* 0830 */ mtc1   $zero, $f0
/* 0834 */ sb     $zero, 0x4($s1)
/* 0838 */ or     $a0, $s0, $zero
/* 083C */ swc1   $f0, 0x0($s1)
/* 0840 */ lw     $t9, GOT_objSetAnim($gp)
/* 0844 */ mfc1   $a2, $f0
/* 0848 */ or     $a1, $zero, $zero
/* 084C */ jalr   $t9
/* 0850 */ or     $a3, $zero, $zero
/* 0854 */ lw     $gp, 0x20($sp)
/* 0858 */ or     $a0, $s0, $zero
/* 085C */ lw     $t9, GOT_objHitsOn($gp)
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ lw     $gp, 0x20($sp)
.L86C:
/* 086C */ lw     $t9, GOT_objSetAttack($gp)
/* 0870 */ or     $a0, $s0, $zero
/* 0874 */ addiu  $a1, $zero, 0xA
/* 0878 */ addiu  $a2, $zero, 0x1
/* 087C */ jalr   $t9
/* 0880 */ addiu  $a3, $zero, -0x1
/* 0884 */ lw     $t9, 0x54($s0)
/* 0888 */ lw     $gp, 0x20($sp)
/* 088C */ addiu  $t8, $zero, 0xA
/* 0890 */ sb     $t8, 0x5D($t9)
/* 0894 */ lw     $t1, 0x54($s0)
/* 0898 */ addiu  $t0, $zero, 0x1
/* 089C */ or     $a0, $s0, $zero
/* 08A0 */ sb     $t0, 0x5E($t1)
/* 08A4 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ lw     $t2, 0x2C($sp)
/* 08B4 */ lw     $gp, 0x20($sp)
/* 08B8 */ lw     $t3, 0x2C8($t2)
/* 08BC */ beql   $t3, $zero, .L8F8
/* 08C0 */ or     $v0, $zero, $zero
/* 08C4 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 08C8 */ or     $a0, $s0, $zero
/* 08CC */ or     $a1, $t2, $zero
/* 08D0 */ lw     $t4, 0x0($t4)
/* 08D4 */ addiu  $a2, $zero, 0x1
/* 08D8 */ lw     $t5, 0x0($t4)
/* 08DC */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 08E0 */ jalr   $t9
/* 08E4 */ nop
/* 08E8 */ lw     $gp, 0x20($sp)
/* 08EC */ addiu  $t6, $zero, 0x1
/* 08F0 */ sb     $t6, 0x4($s1)
/* 08F4 */ or     $v0, $zero, $zero
.L8F8:
/* 08F8 */ lw     $ra, 0x24($sp)
/* 08FC */ lw     $s0, 0x18($sp)
/* 0900 */ lw     $s1, 0x1C($sp)
/* 0904 */ jr     $ra
/* 0908 */ addiu  $sp, $sp, 0x28

# state 1: plays its animation once with the hit area on, then state 0
glabel WG_Triffid_stateAttack
/* 090C */ lui    $gp, 0x0
/* 0910 */ ori    $gp, $gp, 0x0
/* 0914 */ nop
/* 0918 */ addiu  $sp, $sp, -0x28
/* 091C */ sw     $s0, 0x18($sp)
/* 0920 */ or     $s0, $a0, $zero
/* 0924 */ sw     $ra, 0x24($sp)
/* 0928 */ sw     $gp, 0x20($sp)
/* 092C */ sw     $s1, 0x1C($sp)
/* 0930 */ sw     $a1, 0x2C($sp)
/* 0934 */ sw     $a2, 0x30($sp)
/* 0938 */ lw     $v0, 0xB8($s0)
/* 093C */ lw     $t6, 0x2C($sp)
/* 0940 */ lw     $s1, 0x3F4($v0)
/* 0944 */ sb     $zero, 0x341($t6)
/* 0948 */ lbu    $t7, 0x4($s1)
/* 094C */ beqz   $t7, .L998
/* 0950 */ nop
/* 0954 */ lw     $at, GOT_ro($gp)
/* 0958 */ sb     $zero, 0x4($s1)
/* 095C */ or     $a0, $s0, $zero
/* 0960 */ lwc1   $f4, %lo(ro_0)($at)
/* 0964 */ or     $a1, $zero, $zero
/* 0968 */ addiu  $a2, $zero, 0x0
/* 096C */ swc1   $f4, 0x0($s1)
/* 0970 */ lw     $t9, GOT_objSetAnim($gp)
/* 0974 */ or     $a3, $zero, $zero
/* 0978 */ jalr   $t9
/* 097C */ nop
/* 0980 */ lw     $gp, 0x20($sp)
/* 0984 */ or     $a0, $s0, $zero
/* 0988 */ lw     $t9, GOT_objHitsOn($gp)
/* 098C */ jalr   $t9
/* 0990 */ nop
/* 0994 */ lw     $gp, 0x20($sp)
.L998:
/* 0998 */ lw     $t9, GOT_objSetAttack($gp)
/* 099C */ or     $a0, $s0, $zero
/* 09A0 */ addiu  $a1, $zero, 0xA
/* 09A4 */ addiu  $a2, $zero, 0x1
/* 09A8 */ jalr   $t9
/* 09AC */ addiu  $a3, $zero, -0x1
/* 09B0 */ lw     $t9, 0x54($s0)
/* 09B4 */ lw     $gp, 0x20($sp)
/* 09B8 */ addiu  $t8, $zero, 0xA
/* 09BC */ sb     $t8, 0x5D($t9)
/* 09C0 */ lw     $t1, 0x54($s0)
/* 09C4 */ addiu  $t0, $zero, 0x1
/* 09C8 */ or     $a0, $s0, $zero
/* 09CC */ sb     $t0, 0x5E($t1)
/* 09D0 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 09D4 */ jalr   $t9
/* 09D8 */ nop
/* 09DC */ lh     $t2, 0xA0($s0)
/* 09E0 */ lw     $gp, 0x20($sp)
/* 09E4 */ lui    $at, 0x3F80
/* 09E8 */ bnel   $t2, $zero, .LA3C
/* 09EC */ or     $v0, $zero, $zero
/* 09F0 */ mtc1   $at, $f6
/* 09F4 */ lwc1   $f8, 0x98($s0)
/* 09F8 */ c.eq.s $f6, $f8
/* 09FC */ nop
/* 0A00 */ bc1fl  .LA3C
/* 0A04 */ or     $v0, $zero, $zero
/* 0A08 */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 0A0C */ or     $a0, $s0, $zero
/* 0A10 */ lw     $a1, 0x2C($sp)
/* 0A14 */ lw     $t3, 0x0($t3)
/* 0A18 */ or     $a2, $zero, $zero
/* 0A1C */ lw     $t4, 0x0($t3)
/* 0A20 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 0A24 */ jalr   $t9
/* 0A28 */ nop
/* 0A2C */ lw     $gp, 0x20($sp)
/* 0A30 */ addiu  $t5, $zero, 0x1
/* 0A34 */ sb     $t5, 0x4($s1)
/* 0A38 */ or     $v0, $zero, $zero
.LA3C:
/* 0A3C */ lw     $ra, 0x24($sp)
/* 0A40 */ lw     $s0, 0x18($sp)
/* 0A44 */ lw     $s1, 0x1C($sp)
/* 0A48 */ jr     $ra
/* 0A4C */ addiu  $sp, $sp, 0x28

# state 2: death animation without hits, then state 3
glabel WG_Triffid_stateDying
/* 0A50 */ lui    $gp, 0x0
/* 0A54 */ ori    $gp, $gp, 0x0
/* 0A58 */ nop
/* 0A5C */ addiu  $sp, $sp, -0x28
/* 0A60 */ sw     $ra, 0x1C($sp)
/* 0A64 */ sw     $gp, 0x18($sp)
/* 0A68 */ sw     $a1, 0x2C($sp)
/* 0A6C */ sw     $a2, 0x30($sp)
/* 0A70 */ lw     $v0, 0xB8($a0)
/* 0A74 */ lw     $t6, 0x2C($sp)
/* 0A78 */ lw     $v1, 0x3F4($v0)
/* 0A7C */ sb     $zero, 0x341($t6)
/* 0A80 */ lbu    $t7, 0x4($v1)
/* 0A84 */ beql   $t7, $zero, .LAE0
/* 0A88 */ lw     $t8, 0x54($a0)
/* 0A8C */ lw     $at, GOT_ro($gp)
/* 0A90 */ sb     $zero, 0x4($v1)
/* 0A94 */ or     $a1, $zero, $zero
/* 0A98 */ lwc1   $f4, %lo(ro_4)($at)
/* 0A9C */ addiu  $a2, $zero, 0x0
/* 0AA0 */ or     $a3, $zero, $zero
/* 0AA4 */ swc1   $f4, 0x0($v1)
/* 0AA8 */ lw     $t9, GOT_objSetAnim($gp)
/* 0AAC */ sw     $a0, 0x28($sp)
/* 0AB0 */ sw     $v1, 0x20($sp)
/* 0AB4 */ jalr   $t9
/* 0AB8 */ nop
/* 0ABC */ lw     $gp, 0x18($sp)
/* 0AC0 */ lw     $a0, 0x28($sp)
/* 0AC4 */ lw     $t9, GOT_objHitsOff($gp)
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ lw     $gp, 0x18($sp)
/* 0AD4 */ lw     $v1, 0x20($sp)
/* 0AD8 */ lw     $a0, 0x28($sp)
/* 0ADC */ lw     $t8, 0x54($a0)
.LAE0:
/* 0AE0 */ lui    $at, 0x3F80
/* 0AE4 */ sb     $zero, 0x5E($t8)
/* 0AE8 */ lh     $t9, 0xA0($a0)
/* 0AEC */ bnel   $t9, $zero, .LB44
/* 0AF0 */ or     $v0, $zero, $zero
/* 0AF4 */ mtc1   $at, $f6
/* 0AF8 */ lwc1   $f8, 0x98($a0)
/* 0AFC */ c.eq.s $f6, $f8
/* 0B00 */ nop
/* 0B04 */ bc1fl  .LB44
/* 0B08 */ or     $v0, $zero, $zero
/* 0B0C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0B10 */ sw     $v1, 0x20($sp)
/* 0B14 */ lw     $a1, 0x2C($sp)
/* 0B18 */ lw     $t0, 0x0($t0)
/* 0B1C */ addiu  $a2, $zero, 0x3
/* 0B20 */ lw     $t1, 0x0($t0)
/* 0B24 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 0B28 */ jalr   $t9
/* 0B2C */ nop
/* 0B30 */ lw     $v1, 0x20($sp)
/* 0B34 */ lw     $gp, 0x18($sp)
/* 0B38 */ addiu  $t2, $zero, 0x1
/* 0B3C */ sb     $t2, 0x4($v1)
/* 0B40 */ or     $v0, $zero, $zero
.LB44:
/* 0B44 */ lw     $ra, 0x1C($sp)
/* 0B48 */ addiu  $sp, $sp, 0x28
/* 0B4C */ jr     $ra
/* 0B50 */ nop

# state 3: drops its item, fades out and deletes itself
glabel WG_Triffid_stateDead
/* 0B54 */ lui    $gp, 0x0
/* 0B58 */ ori    $gp, $gp, 0x0
/* 0B5C */ nop
/* 0B60 */ addiu  $sp, $sp, -0x30
/* 0B64 */ sw     $s0, 0x1C($sp)
/* 0B68 */ or     $s0, $a0, $zero
/* 0B6C */ sw     $ra, 0x24($sp)
/* 0B70 */ sw     $gp, 0x20($sp)
/* 0B74 */ sw     $a1, 0x34($sp)
/* 0B78 */ sw     $a2, 0x38($sp)
/* 0B7C */ lw     $v1, 0xB8($s0)
/* 0B80 */ lw     $t6, 0x34($sp)
/* 0B84 */ or     $a0, $zero, $zero
/* 0B88 */ lw     $v0, 0x3F4($v1)
/* 0B8C */ sb     $zero, 0x341($t6)
/* 0B90 */ addiu  $a1, $zero, 0x3
/* 0B94 */ lbu    $t7, 0x4($v0)
/* 0B98 */ or     $a2, $s0, $zero
/* 0B9C */ beql   $t7, $zero, .LC2C
/* 0BA0 */ lw     $t4, 0x54($s0)
/* 0BA4 */ sb     $zero, 0x4($v0)
/* 0BA8 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0BAC */ sw     $v1, 0x2C($sp)
/* 0BB0 */ sw     $s0, 0x10($sp)
/* 0BB4 */ jalr   $t9
/* 0BB8 */ lui    $a3, 0xE
/* 0BBC */ lw     $gp, 0x20($sp)
/* 0BC0 */ lw     $t8, 0x2C($sp)
/* 0BC4 */ or     $a0, $s0, $zero
/* 0BC8 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0BCC */ addiu  $a2, $zero, -0x1
/* 0BD0 */ or     $a3, $zero, $zero
/* 0BD4 */ lw     $t9, 0x0($t9)
/* 0BD8 */ lh     $a1, 0x3E0($t8)
/* 0BDC */ lw     $t0, 0x0($t9)
/* 0BE0 */ lw     $t9, 0x4C($t0)  # gDLL_baddiecontrol[18]
/* 0BE4 */ jalr   $t9
/* 0BE8 */ nop
/* 0BEC */ lw     $gp, 0x20($sp)
/* 0BF0 */ sw     $zero, 0x10($sp)
/* 0BF4 */ or     $a0, $s0, $zero
/* 0BF8 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0BFC */ lw     $a1, 0x34($sp)
/* 0C00 */ addiu  $a2, $zero, 0x3C
/* 0C04 */ lw     $t1, 0x0($t1)
/* 0C08 */ addiu  $a3, $zero, 0xA
/* 0C0C */ lw     $t2, 0x0($t1)
/* 0C10 */ lw     $t9, 0x58($t2)  # gDLL_objfsa[21]
/* 0C14 */ jalr   $t9
/* 0C18 */ nop
/* 0C1C */ lw     $t3, 0x2C($sp)
/* 0C20 */ lw     $gp, 0x20($sp)
/* 0C24 */ sb     $zero, 0x3B4($t3)
/* 0C28 */ lw     $t4, 0x54($s0)
.LC2C:
/* 0C2C */ lw     $v1, GOT_D_8008C950($gp)
/* 0C30 */ sb     $zero, 0x5E($t4)
/* 0C34 */ lbu    $v1, 0x0($v1)
/* 0C38 */ lbu    $v0, 0x36($s0)
/* 0C3C */ sll    $t5, $v1, 1
/* 0C40 */ slt    $at, $v0, $t5
/* 0C44 */ bnez   $at, .LC54
/* 0C48 */ subu   $t6, $v0, $t5
/* 0C4C */ b      .LC58
/* 0C50 */ sb     $t6, 0x36($s0)
.LC54:
/* 0C54 */ sb     $zero, 0x36($s0)
.LC58:
/* 0C58 */ lbu    $t7, 0x36($s0)
/* 0C5C */ bnel   $t7, $zero, .LC7C
/* 0C60 */ or     $v0, $zero, $zero
/* 0C64 */ lw     $t9, GOT_objFreeObject($gp)
/* 0C68 */ or     $a0, $s0, $zero
/* 0C6C */ jalr   $t9
/* 0C70 */ nop
/* 0C74 */ lw     $gp, 0x20($sp)
/* 0C78 */ or     $v0, $zero, $zero
.LC7C:
/* 0C7C */ lw     $ra, 0x24($sp)
/* 0C80 */ lw     $s0, 0x1C($sp)
/* 0C84 */ addiu  $sp, $sp, 0x30
/* 0C88 */ jr     $ra
/* 0C8C */ nop

# same code as WG_PollenPod_stateEmpty: only logic state: returns 0
glabel WG_Triffid_stateEmpty
/* 0C90 */ sw     $a0, 0x0($sp)
/* 0C94 */ sw     $a1, 0x4($sp)
/* 0C98 */ sw     $a2, 0x8($sp)
/* 0C9C */ or     $v0, $zero, $zero
/* 0CA0 */ jr     $ra
/* 0CA4 */ nop
/* 0CA8 */ nop
/* 0CAC */ nop

dll_rodata
ro_0:
    .word 0x3C75C28F  # 0.015f
ro_4:
    .word 0x3B89A027  # 0.0042f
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
