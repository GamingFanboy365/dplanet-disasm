# DLL 239 (id 0x801E): WG_Tentacle (objects: WG_Tentacle)
# text 0xD30, rodata 0x10, data 0x30, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WG_Tentacle_ctor
dll_dtor   WG_Tentacle_dtor
dll_export WG_Tentacle_setup  # 0
dll_export WG_Tentacle_control  # 1
dll_export WG_Tentacle_update  # 2
dll_export WG_Tentacle_print  # 3
dll_export WG_Tentacle_free  # 4
dll_export WG_Tentacle_getModelFlags  # 5
dll_export WG_Tentacle_getStateSize  # 6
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
got_import gDLL_amsfx, 0x38
got_import gDLL_objfsa, 0x3C
got_import objDrawModel, 0x40
got_import objFreeObjectType, 0x44
got_import objFreeObject, 0x48
got_import objHitsOn, 0x4C
got_import objSetAttack, 0x50
got_import hitAddExtraObject, 0x54
got_import objSendMessageToAll, 0x58
got_import D_8008C950, 0x5C
dll_gp_relocs
    .word WG_Tentacle_initStates
    .word WG_Tentacle_ctor
    .word WG_Tentacle_setup
    .word WG_Tentacle_control
    .word WG_Tentacle_print
    .word WG_Tentacle_free
    .word WG_Tentacle_stateWaitTarget
    .word WG_Tentacle_stateAttack
    .word WG_Tentacle_stateDying
    .word WG_Tentacle_stateDead
dll_data_relocs
dll_got_end

dll_text

# same code as WG_PollenPod_initStates: fills the tables of 4 move states and 1 logic state
glabel WG_Tentacle_initStates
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
/* 002C */ addiu  $t6, $t6, %lo(WG_Tentacle_stateWaitTarget)
/* 0030 */ addiu  $t7, $t7, %lo(WG_Tentacle_stateAttack)
/* 0034 */ addiu  $t8, $t8, %lo(WG_Tentacle_stateDying)
/* 0038 */ addiu  $t9, $t9, %lo(WG_Tentacle_stateDead)
/* 003C */ sw     $t6, 0x0($v0)
/* 0040 */ sw     $t7, 0x4($v0)
/* 0044 */ sw     $t8, 0x8($v0)
/* 0048 */ sw     $t9, 0xC($v0)
/* 004C */ addiu  $t0, $t0, %lo(WG_Tentacle_stateEmpty)
/* 0050 */ sw     $t0, %lo(bss_10)($at)
/* 0054 */ jr     $ra
/* 0058 */ nop

glabel WG_Tentacle_ctor
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x20
/* 006C */ sw     $ra, 0x1C($sp)
/* 0070 */ sw     $gp, 0x18($sp)
/* 0074 */ sw     $a0, 0x20($sp)
/* 0078 */ lw     $t9, GOT_text($gp)
/* 007C */ addiu  $t9, $t9, %lo(WG_Tentacle_initStates)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ addiu  $sp, $sp, 0x20
/* 0094 */ jr     $ra
/* 0098 */ nop

glabel WG_Tentacle_dtor
/* 009C */ sw     $a0, 0x0($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 0
glabel WG_Tentacle_setup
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
glabel WG_Tentacle_control
/* 01DC */ lui    $gp, 0x0
/* 01E0 */ ori    $gp, $gp, 0x0
/* 01E4 */ nop
/* 01E8 */ addiu  $sp, $sp, -0x98
/* 01EC */ sw     $s0, 0x30($sp)
/* 01F0 */ or     $s0, $a0, $zero
/* 01F4 */ sw     $ra, 0x3C($sp)
/* 01F8 */ sw     $gp, 0x38($sp)
/* 01FC */ sw     $s1, 0x34($sp)
/* 0200 */ lw     $t7, GOT_data($gp)
/* 0204 */ addiu  $t6, $sp, 0x90
/* 0208 */ addiu  $t7, $t7, %lo(data_1C)
/* 020C */ lw     $at, 0x0($t7)
/* 0210 */ lw     $t2, 0x4($t7)
/* 0214 */ sw     $at, 0x0($t6)
/* 0218 */ sw     $t2, 0x4($t6)
/* 021C */ lw     $s1, 0xB8($s0)
/* 0220 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0224 */ lw     $v1, 0x4C($s0)
/* 0228 */ lw     $t3, 0x3F4($s1)
/* 022C */ sw     $v1, 0x8C($sp)
/* 0230 */ jalr   $t9
/* 0234 */ sw     $t3, 0x80($sp)
/* 0238 */ sw     $v0, 0x7C($sp)
/* 023C */ lw     $t4, 0xDC($s0)
/* 0240 */ lw     $gp, 0x38($sp)
/* 0244 */ lw     $v1, 0x8C($sp)
/* 0248 */ bnel   $t4, $zero, .L6EC
/* 024C */ lw     $ra, 0x3C($sp)
/* 0250 */ lw     $t5, 0xE0($s0)
/* 0254 */ bnez   $t5, .L2A8
/* 0258 */ nop
/* 025C */ lwc1   $f4, 0x8($v1)
/* 0260 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 0264 */ or     $a1, $s0, $zero
/* 0268 */ swc1   $f4, 0xC($s0)
/* 026C */ lwc1   $f6, 0xC($v1)
/* 0270 */ addiu  $a2, $zero, -0x1
/* 0274 */ swc1   $f6, 0x10($s0)
/* 0278 */ lwc1   $f8, 0x10($v1)
/* 027C */ swc1   $f8, 0x14($s0)
/* 0280 */ lw     $t9, 0x0($t9)
/* 0284 */ lb     $a0, 0x2E($v1)
/* 0288 */ lw     $t8, 0x0($t9)
/* 028C */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0290 */ jalr   $t9
/* 0294 */ nop
/* 0298 */ lw     $gp, 0x38($sp)
/* 029C */ addiu  $t6, $zero, 0x1
/* 02A0 */ b      .L6E8
/* 02A4 */ sw     $t6, 0xE0($s0)
.L2A8:
/* 02A8 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 02AC */ or     $a0, $s0, $zero
/* 02B0 */ or     $a1, $s1, $zero
/* 02B4 */ lw     $t7, 0x0($t7)
/* 02B8 */ or     $a2, $zero, $zero
/* 02BC */ lw     $t2, 0x0($t7)
/* 02C0 */ lw     $t9, 0x30($t2)  # gDLL_baddiecontrol[11]
/* 02C4 */ jalr   $t9
/* 02C8 */ nop
/* 02CC */ beqz   $v0, .L6E8
/* 02D0 */ lw     $gp, 0x38($sp)
/* 02D4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 02D8 */ lw     $t3, 0x80($sp)
/* 02DC */ lw     $a2, GOT_D_8008C958($gp)
/* 02E0 */ or     $a0, $s0, $zero
/* 02E4 */ or     $a3, $zero, $zero
/* 02E8 */ lw     $a1, 0x0($t3)
/* 02EC */ jalr   $t9
/* 02F0 */ lw     $a2, 0x0($a2)
/* 02F4 */ lw     $v1, 0x7C($sp)
/* 02F8 */ mtc1   $zero, $f10
/* 02FC */ lw     $gp, 0x38($sp)
/* 0300 */ sw     $zero, 0x2C8($s1)
/* 0304 */ beqz   $v1, .L3BC
/* 0308 */ swc1   $f10, 0x2B8($s1)
/* 030C */ lh     $v0, 0x26C($s1)
/* 0310 */ addiu  $at, $zero, 0x2
/* 0314 */ beq    $v0, $at, .L3BC
/* 0318 */ addiu  $at, $zero, 0x3
/* 031C */ beql   $v0, $at, .L3C0
/* 0320 */ lbu    $t8, 0x3B0($s1)
/* 0324 */ lwc1   $f16, 0x18($v1)
/* 0328 */ lwc1   $f18, 0x18($s0)
/* 032C */ lw     $t9, GOT_sqrtf($gp)
/* 0330 */ sub.s  $f4, $f16, $f18
/* 0334 */ swc1   $f4, 0x70($sp)
/* 0338 */ lwc1   $f8, 0x1C($s0)
/* 033C */ lwc1   $f6, 0x1C($v1)
/* 0340 */ sub.s  $f10, $f6, $f8
/* 0344 */ lwc1   $f6, 0x70($sp)
/* 0348 */ swc1   $f10, 0x74($sp)
/* 034C */ lwc1   $f18, 0x20($s0)
/* 0350 */ lwc1   $f16, 0x20($v1)
/* 0354 */ mul.s  $f8, $f6, $f6
/* 0358 */ lwc1   $f10, 0x74($sp)
/* 035C */ sub.s  $f4, $f16, $f18
/* 0360 */ mul.s  $f16, $f10, $f10
/* 0364 */ swc1   $f4, 0x78($sp)
/* 0368 */ lwc1   $f4, 0x78($sp)
/* 036C */ mul.s  $f6, $f4, $f4
/* 0370 */ add.s  $f18, $f8, $f16
/* 0374 */ jalr   $t9
/* 0378 */ add.s  $f12, $f6, $f18
/* 037C */ lhu    $t4, 0x3E2($s1)
/* 0380 */ lw     $gp, 0x38($sp)
/* 0384 */ lui    $at, 0x4F80
/* 0388 */ mtc1   $t4, $f10
/* 038C */ lw     $t5, 0x7C($sp)
/* 0390 */ bgez   $t4, .L3A4
/* 0394 */ cvt.s.w $f8, $f10
/* 0398 */ mtc1   $at, $f16
/* 039C */ nop
/* 03A0 */ add.s  $f8, $f8, $f16
.L3A4:
/* 03A4 */ c.lt.s $f0, $f8
/* 03A8 */ nop
/* 03AC */ bc1fl  .L3C0
/* 03B0 */ lbu    $t8, 0x3B0($s1)
/* 03B4 */ sw     $t5, 0x2C8($s1)
/* 03B8 */ swc1   $f0, 0x2B8($s1)
.L3BC:
/* 03BC */ lbu    $t8, 0x3B0($s1)
.L3C0:
/* 03C0 */ addiu  $t7, $zero, -0x1
/* 03C4 */ andi   $t6, $t8, 0x20
/* 03C8 */ bnez   $t6, .L410
/* 03CC */ nop
/* 03D0 */ sw     $t7, 0x10($sp)
/* 03D4 */ lh     $t2, 0x3A6($s1)
/* 03D8 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 03DC */ or     $a0, $s0, $zero
/* 03E0 */ sw     $t2, 0x14($sp)
/* 03E4 */ lh     $t9, 0x3A4($s1)
/* 03E8 */ lw     $t3, 0x0($t3)
/* 03EC */ or     $a1, $s1, $zero
/* 03F0 */ sw     $t9, 0x18($sp)
/* 03F4 */ lw     $t4, 0x0($t3)
/* 03F8 */ addiu  $a2, $s1, 0x3B2
/* 03FC */ addiu  $a3, $zero, -0x1
/* 0400 */ lw     $t9, 0x3C($t4)  # gDLL_baddiecontrol[14]
/* 0404 */ jalr   $t9
/* 0408 */ nop
/* 040C */ lw     $gp, 0x38($sp)
.L410:
/* 0410 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 0414 */ lh     $a3, 0x39E($s1)
/* 0418 */ addiu  $a2, $s1, 0x34C
/* 041C */ lw     $t5, 0x0($t5)
/* 0420 */ sw     $a2, 0x44($sp)
/* 0424 */ sw     $zero, 0x1C($sp)
/* 0428 */ sw     $zero, 0x18($sp)
/* 042C */ sw     $zero, 0x14($sp)
/* 0430 */ sw     $zero, 0x10($sp)
/* 0434 */ lw     $t8, 0x0($t5)
/* 0438 */ or     $a0, $s0, $zero
/* 043C */ or     $a1, $s1, $zero
/* 0440 */ lw     $t9, 0x54($t8)  # gDLL_baddiecontrol[20]
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lb     $t6, 0x348($s1)
/* 0450 */ lw     $gp, 0x38($sp)
/* 0454 */ lw     $a2, 0x44($sp)
/* 0458 */ blez   $t6, .L5D8
/* 045C */ addiu  $t2, $s1, 0x3A8
/* 0460 */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0464 */ lh     $a3, 0x39E($s1)
/* 0468 */ lw     $t7, GOT_data($gp)
/* 046C */ lw     $t4, 0x0($t4)
/* 0470 */ addiu  $t3, $sp, 0x58
/* 0474 */ addiu  $t7, $t7, %lo(data_0)
/* 0478 */ sw     $t7, 0x14($sp)
/* 047C */ sw     $t3, 0x20($sp)
/* 0480 */ sw     $t2, 0x1C($sp)
/* 0484 */ sw     $zero, 0x18($sp)
/* 0488 */ sw     $zero, 0x10($sp)
/* 048C */ lw     $t5, 0x0($t4)
/* 0490 */ or     $a0, $s0, $zero
/* 0494 */ or     $a1, $s1, $zero
/* 0498 */ lw     $t9, 0x50($t5)  # gDLL_baddiecontrol[19]
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ beqz   $v0, .L65C
/* 04A8 */ lw     $gp, 0x38($sp)
/* 04AC */ lw     $t8, 0x7C($sp)
/* 04B0 */ lw     $a0, 0xC8($t8)
/* 04B4 */ lw     $t6, 0x68($a0)
/* 04B8 */ lw     $t7, 0x0($t6)
/* 04BC */ lw     $t9, 0x50($t7)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ slti   $at, $v0, 0x4
/* 04CC */ lw     $gp, 0x38($sp)
/* 04D0 */ bnez   $at, .L4DC
/* 04D4 */ or     $v1, $v0, $zero
/* 04D8 */ addiu  $v1, $zero, 0x3
.L4DC:
/* 04DC */ sll    $t2, $v1, 1
/* 04E0 */ addiu  $t3, $sp, 0x90
/* 04E4 */ addu   $t1, $t2, $t3
/* 04E8 */ lh     $t4, 0x0($t1)
/* 04EC */ lw     $t8, GOT_gDLL_partfx($gp)
/* 04F0 */ addiu  $t5, $zero, -0x1
/* 04F4 */ mtc1   $t4, $f4
/* 04F8 */ lw     $t8, 0x0($t8)
/* 04FC */ sw     $t5, 0x10($sp)
/* 0500 */ cvt.s.w $f6, $f4
/* 0504 */ sw     $t1, 0x44($sp)
/* 0508 */ sw     $zero, 0x14($sp)
/* 050C */ lui    $a3, 0x20
/* 0510 */ ori    $a3, $a3, 0x1
/* 0514 */ or     $a0, $s0, $zero
/* 0518 */ swc1   $f6, 0x60($sp)
/* 051C */ lw     $t6, 0x0($t8)
/* 0520 */ addiu  $a1, $zero, 0x323
/* 0524 */ addiu  $a2, $sp, 0x58
/* 0528 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 052C */ jalr   $t9
/* 0530 */ nop
/* 0534 */ lwc1   $f18, 0x64($sp)
/* 0538 */ lwc1   $f10, 0xC($s0)
/* 053C */ lwc1   $f8, 0x68($sp)
/* 0540 */ lw     $t1, 0x44($sp)
/* 0544 */ sub.s  $f16, $f18, $f10
/* 0548 */ lwc1   $f18, 0x6C($sp)
/* 054C */ lw     $gp, 0x38($sp)
/* 0550 */ addiu  $t0, $zero, 0x3
/* 0554 */ swc1   $f16, 0x64($sp)
/* 0558 */ lwc1   $f4, 0x10($s0)
/* 055C */ sub.s  $f6, $f8, $f4
/* 0560 */ swc1   $f6, 0x68($sp)
/* 0564 */ lwc1   $f10, 0x14($s0)
/* 0568 */ sub.s  $f16, $f18, $f10
/* 056C */ swc1   $f16, 0x6C($sp)
/* 0570 */ lh     $t7, 0x0($t1)
/* 0574 */ mtc1   $t7, $f8
/* 0578 */ nop
/* 057C */ cvt.s.w $f4, $f8
/* 0580 */ swc1   $f4, 0x60($sp)
.L584:
/* 0584 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0588 */ addiu  $t2, $zero, -0x1
/* 058C */ sw     $t2, 0x10($sp)
/* 0590 */ lw     $t3, 0x0($t3)
/* 0594 */ sw     $zero, 0x14($sp)
/* 0598 */ sw     $t0, 0x54($sp)
/* 059C */ lw     $t4, 0x0($t3)
/* 05A0 */ or     $a0, $s0, $zero
/* 05A4 */ addiu  $a1, $zero, 0x324
/* 05A8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 05AC */ addiu  $a2, $sp, 0x58
/* 05B0 */ addiu  $a3, $zero, 0x2
/* 05B4 */ jalr   $t9
/* 05B8 */ nop
/* 05BC */ lw     $t0, 0x54($sp)
/* 05C0 */ lw     $gp, 0x38($sp)
/* 05C4 */ or     $v1, $t0, $zero
/* 05C8 */ bnez   $t0, .L584
/* 05CC */ addiu  $t0, $t0, -0x1
/* 05D0 */ b      .L65C
/* 05D4 */ nop
.L5D8:
/* 05D8 */ lh     $v0, 0x26C($s1)
/* 05DC */ addiu  $at, $zero, 0x3
/* 05E0 */ beq    $v0, $at, .L65C
/* 05E4 */ addiu  $at, $zero, 0x2
/* 05E8 */ beq    $v0, $at, .L65C
/* 05EC */ nop
/* 05F0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 05F4 */ sw     $zero, 0x10($sp)
/* 05F8 */ sw     $zero, 0x14($sp)
/* 05FC */ lw     $t5, 0x0($t5)
/* 0600 */ sw     $zero, 0x18($sp)
/* 0604 */ or     $a0, $s0, $zero
/* 0608 */ lw     $t8, 0x0($t5)
/* 060C */ addiu  $a1, $zero, 0xB05
/* 0610 */ addiu  $a2, $zero, 0x7F
/* 0614 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0618 */ or     $a3, $zero, $zero
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $gp, 0x38($sp)
/* 0628 */ or     $a0, $s0, $zero
/* 062C */ or     $a1, $s1, $zero
/* 0630 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0634 */ addiu  $a2, $zero, 0x2
/* 0638 */ lw     $t6, 0x0($t6)
/* 063C */ lw     $t7, 0x0($t6)
/* 0640 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 0644 */ jalr   $t9
/* 0648 */ nop
/* 064C */ lw     $t3, 0x80($sp)
/* 0650 */ lw     $gp, 0x38($sp)
/* 0654 */ addiu  $t2, $zero, 0x1
/* 0658 */ sb     $t2, 0x4($t3)
.L65C:
/* 065C */ lw     $t4, GOT_gDLL_baddiecontrol($gp)
/* 0660 */ or     $a0, $s0, $zero
/* 0664 */ or     $a1, $s1, $zero
/* 0668 */ lw     $t4, 0x0($t4)
/* 066C */ addiu  $a2, $zero, 0x0
/* 0670 */ addiu  $a3, $zero, -0x1
/* 0674 */ lw     $t5, 0x0($t4)
/* 0678 */ lw     $t9, 0x2C($t5)  # gDLL_baddiecontrol[10]
/* 067C */ jalr   $t9
/* 0680 */ nop
/* 0684 */ lw     $gp, 0x38($sp)
/* 0688 */ lw     $t8, 0xC0($s0)
/* 068C */ or     $a0, $s0, $zero
/* 0690 */ lw     $t2, GOT_gDLL_objfsa($gp)
/* 0694 */ lw     $t6, GOT_bss($gp)
/* 0698 */ lw     $t7, GOT_bss($gp)
/* 069C */ sw     $t8, 0x3AC($s1)
/* 06A0 */ sw     $zero, 0xC0($s0)
/* 06A4 */ lw     $t2, 0x0($t2)
/* 06A8 */ lw     $at, GOT_D_8008C958($gp)
/* 06AC */ addiu  $t6, $t6, %lo(bss_0)
/* 06B0 */ addiu  $t7, $t7, %lo(bss_10)
/* 06B4 */ sw     $t7, 0x14($sp)
/* 06B8 */ sw     $t6, 0x10($sp)
/* 06BC */ lw     $t3, 0x0($t2)
/* 06C0 */ lwc1   $f0, 0x0($at)
/* 06C4 */ or     $a1, $s1, $zero
/* 06C8 */ lw     $t9, 0x8($t3)  # gDLL_objfsa[1]
/* 06CC */ mfc1   $a2, $f0
/* 06D0 */ mfc1   $a3, $f0
/* 06D4 */ jalr   $t9
/* 06D8 */ nop
/* 06DC */ lw     $t4, 0x3AC($s1)
/* 06E0 */ lw     $gp, 0x38($sp)
/* 06E4 */ sw     $t4, 0xC0($s0)
.L6E8:
/* 06E8 */ lw     $ra, 0x3C($sp)
.L6EC:
/* 06EC */ lw     $s0, 0x30($sp)
/* 06F0 */ lw     $s1, 0x34($sp)
/* 06F4 */ jr     $ra
/* 06F8 */ addiu  $sp, $sp, 0x98

# export 2
glabel WG_Tentacle_update
/* 06FC */ sw     $a0, 0x0($sp)
/* 0700 */ jr     $ra
/* 0704 */ nop

# export 3
glabel WG_Tentacle_print
/* 0708 */ lui    $gp, 0x0
/* 070C */ ori    $gp, $gp, 0x0
/* 0710 */ nop
/* 0714 */ addiu  $sp, $sp, -0x28
/* 0718 */ sw     $ra, 0x24($sp)
/* 071C */ sw     $gp, 0x20($sp)
/* 0720 */ lb     $t6, 0x3F($sp)
/* 0724 */ beql   $t6, $zero, .L75C
/* 0728 */ lw     $ra, 0x24($sp)
/* 072C */ lw     $t7, 0xDC($a0)
/* 0730 */ lw     $t8, 0x38($sp)
/* 0734 */ lui    $at, 0x3F80
/* 0738 */ bnel   $t7, $zero, .L75C
/* 073C */ lw     $ra, 0x24($sp)
/* 0740 */ lw     $t9, GOT_objDrawModel($gp)
/* 0744 */ mtc1   $at, $f18
/* 0748 */ sw     $t8, 0x10($sp)
/* 074C */ jalr   $t9
/* 0750 */ swc1   $f18, 0x14($sp)
/* 0754 */ lw     $gp, 0x20($sp)
/* 0758 */ lw     $ra, 0x24($sp)
.L75C:
/* 075C */ addiu  $sp, $sp, 0x28
/* 0760 */ jr     $ra
/* 0764 */ nop

# export 4
glabel WG_Tentacle_free
/* 0768 */ lui    $gp, 0x0
/* 076C */ ori    $gp, $gp, 0x0
/* 0770 */ nop
/* 0774 */ addiu  $sp, $sp, -0x28
/* 0778 */ sw     $ra, 0x1C($sp)
/* 077C */ sw     $gp, 0x18($sp)
/* 0780 */ sw     $a1, 0x2C($sp)
/* 0784 */ or     $a3, $a0, $zero
/* 0788 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 078C */ lw     $t6, 0xB8($a3)
/* 0790 */ sw     $a3, 0x28($sp)
/* 0794 */ or     $a0, $a3, $zero
/* 0798 */ addiu  $a1, $zero, 0x4
/* 079C */ jalr   $t9
/* 07A0 */ sw     $t6, 0x24($sp)
/* 07A4 */ lw     $a3, 0x28($sp)
/* 07A8 */ lw     $gp, 0x18($sp)
/* 07AC */ lw     $a0, 0xC8($a3)
/* 07B0 */ beqz   $a0, .L7D4
/* 07B4 */ nop
/* 07B8 */ lw     $t9, GOT_objFreeObject($gp)
/* 07BC */ sw     $a3, 0x28($sp)
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ lw     $a3, 0x28($sp)
/* 07CC */ lw     $gp, 0x18($sp)
/* 07D0 */ sw     $zero, 0xC8($a3)
.L7D4:
/* 07D4 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 07D8 */ or     $a0, $a3, $zero
/* 07DC */ lw     $a1, 0x24($sp)
/* 07E0 */ lw     $t7, 0x0($t7)
/* 07E4 */ addiu  $a2, $zero, 0x20
/* 07E8 */ lw     $t8, 0x0($t7)
/* 07EC */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 07F0 */ jalr   $t9
/* 07F4 */ nop
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ lw     $ra, 0x1C($sp)
/* 0800 */ addiu  $sp, $sp, 0x28
/* 0804 */ jr     $ra
/* 0808 */ nop

# export 5
glabel WG_Tentacle_getModelFlags
/* 080C */ sw     $a0, 0x0($sp)
/* 0810 */ addiu  $v0, $zero, 0x9
/* 0814 */ jr     $ra
/* 0818 */ nop

# export 6
glabel WG_Tentacle_getStateSize
/* 081C */ sw     $a0, 0x0($sp)
/* 0820 */ sw     $a1, 0x4($sp)
/* 0824 */ addiu  $v0, $zero, 0x404
/* 0828 */ jr     $ra
/* 082C */ nop

# same code as WG_Triffid_stateWaitTarget
glabel WG_Tentacle_stateWaitTarget
/* 0830 */ lui    $gp, 0x0
/* 0834 */ ori    $gp, $gp, 0x0
/* 0838 */ nop
/* 083C */ addiu  $sp, $sp, -0x28
/* 0840 */ sw     $s0, 0x18($sp)
/* 0844 */ or     $s0, $a0, $zero
/* 0848 */ sw     $ra, 0x24($sp)
/* 084C */ sw     $gp, 0x20($sp)
/* 0850 */ sw     $s1, 0x1C($sp)
/* 0854 */ sw     $a1, 0x2C($sp)
/* 0858 */ sw     $a2, 0x30($sp)
/* 085C */ lw     $v0, 0xB8($s0)
/* 0860 */ lw     $t6, 0x2C($sp)
/* 0864 */ lw     $s1, 0x3F4($v0)
/* 0868 */ sb     $zero, 0x341($t6)
/* 086C */ lbu    $t7, 0x4($s1)
/* 0870 */ beqz   $t7, .L8B4
/* 0874 */ nop
/* 0878 */ mtc1   $zero, $f0
/* 087C */ sb     $zero, 0x4($s1)
/* 0880 */ or     $a0, $s0, $zero
/* 0884 */ swc1   $f0, 0x0($s1)
/* 0888 */ lw     $t9, GOT_objSetAnim($gp)
/* 088C */ mfc1   $a2, $f0
/* 0890 */ or     $a1, $zero, $zero
/* 0894 */ jalr   $t9
/* 0898 */ or     $a3, $zero, $zero
/* 089C */ lw     $gp, 0x20($sp)
/* 08A0 */ or     $a0, $s0, $zero
/* 08A4 */ lw     $t9, GOT_objHitsOn($gp)
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ lw     $gp, 0x20($sp)
.L8B4:
/* 08B4 */ lw     $t9, GOT_objSetAttack($gp)
/* 08B8 */ or     $a0, $s0, $zero
/* 08BC */ addiu  $a1, $zero, 0xA
/* 08C0 */ addiu  $a2, $zero, 0x1
/* 08C4 */ jalr   $t9
/* 08C8 */ addiu  $a3, $zero, -0x1
/* 08CC */ lw     $t9, 0x54($s0)
/* 08D0 */ lw     $gp, 0x20($sp)
/* 08D4 */ addiu  $t8, $zero, 0xA
/* 08D8 */ sb     $t8, 0x5D($t9)
/* 08DC */ lw     $t1, 0x54($s0)
/* 08E0 */ addiu  $t0, $zero, 0x1
/* 08E4 */ or     $a0, $s0, $zero
/* 08E8 */ sb     $t0, 0x5E($t1)
/* 08EC */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 08F0 */ jalr   $t9
/* 08F4 */ nop
/* 08F8 */ lw     $t2, 0x2C($sp)
/* 08FC */ lw     $gp, 0x20($sp)
/* 0900 */ lw     $t3, 0x2C8($t2)
/* 0904 */ beql   $t3, $zero, .L940
/* 0908 */ or     $v0, $zero, $zero
/* 090C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0910 */ or     $a0, $s0, $zero
/* 0914 */ or     $a1, $t2, $zero
/* 0918 */ lw     $t4, 0x0($t4)
/* 091C */ addiu  $a2, $zero, 0x1
/* 0920 */ lw     $t5, 0x0($t4)
/* 0924 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lw     $gp, 0x20($sp)
/* 0934 */ addiu  $t6, $zero, 0x1
/* 0938 */ sb     $t6, 0x4($s1)
/* 093C */ or     $v0, $zero, $zero
.L940:
/* 0940 */ lw     $ra, 0x24($sp)
/* 0944 */ lw     $s0, 0x18($sp)
/* 0948 */ lw     $s1, 0x1C($sp)
/* 094C */ jr     $ra
/* 0950 */ addiu  $sp, $sp, 0x28

# state 1: sound 0xB04 and one animation with the hit area on, then state 0
glabel WG_Tentacle_stateAttack
/* 0954 */ lui    $gp, 0x0
/* 0958 */ ori    $gp, $gp, 0x0
/* 095C */ nop
/* 0960 */ addiu  $sp, $sp, -0x38
/* 0964 */ sw     $s0, 0x28($sp)
/* 0968 */ or     $s0, $a0, $zero
/* 096C */ sw     $ra, 0x34($sp)
/* 0970 */ sw     $gp, 0x30($sp)
/* 0974 */ sw     $s1, 0x2C($sp)
/* 0978 */ sw     $a1, 0x3C($sp)
/* 097C */ sw     $a2, 0x40($sp)
/* 0980 */ lw     $v0, 0xB8($s0)
/* 0984 */ lw     $t6, 0x3C($sp)
/* 0988 */ lw     $s1, 0x3F4($v0)
/* 098C */ sb     $zero, 0x341($t6)
/* 0990 */ lbu    $t7, 0x4($s1)
/* 0994 */ beqz   $t7, .LA18
/* 0998 */ nop
/* 099C */ lw     $at, GOT_ro($gp)
/* 09A0 */ sb     $zero, 0x4($s1)
/* 09A4 */ or     $a0, $s0, $zero
/* 09A8 */ lwc1   $f4, %lo(ro_0)($at)
/* 09AC */ or     $a1, $zero, $zero
/* 09B0 */ addiu  $a2, $zero, 0x0
/* 09B4 */ swc1   $f4, 0x0($s1)
/* 09B8 */ lw     $t9, GOT_objSetAnim($gp)
/* 09BC */ or     $a3, $zero, $zero
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lw     $gp, 0x30($sp)
/* 09CC */ sw     $zero, 0x10($sp)
/* 09D0 */ sw     $zero, 0x14($sp)
/* 09D4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 09D8 */ sw     $zero, 0x18($sp)
/* 09DC */ or     $a0, $s0, $zero
/* 09E0 */ lw     $t8, 0x0($t8)
/* 09E4 */ addiu  $a1, $zero, 0xB04
/* 09E8 */ addiu  $a2, $zero, 0x7F
/* 09EC */ lw     $t9, 0x0($t8)
/* 09F0 */ or     $a3, $zero, $zero
/* 09F4 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 09F8 */ jalr   $t9
/* 09FC */ nop
/* 0A00 */ lw     $gp, 0x30($sp)
/* 0A04 */ or     $a0, $s0, $zero
/* 0A08 */ lw     $t9, GOT_objHitsOn($gp)
/* 0A0C */ jalr   $t9
/* 0A10 */ nop
/* 0A14 */ lw     $gp, 0x30($sp)
.LA18:
/* 0A18 */ lw     $t9, GOT_objSetAttack($gp)
/* 0A1C */ or     $a0, $s0, $zero
/* 0A20 */ addiu  $a1, $zero, 0xA
/* 0A24 */ addiu  $a2, $zero, 0x1
/* 0A28 */ jalr   $t9
/* 0A2C */ addiu  $a3, $zero, -0x1
/* 0A30 */ lw     $t1, 0x54($s0)
/* 0A34 */ lw     $gp, 0x30($sp)
/* 0A38 */ addiu  $t0, $zero, 0xA
/* 0A3C */ sb     $t0, 0x5D($t1)
/* 0A40 */ lw     $t3, 0x54($s0)
/* 0A44 */ addiu  $t2, $zero, 0x1
/* 0A48 */ or     $a0, $s0, $zero
/* 0A4C */ sb     $t2, 0x5E($t3)
/* 0A50 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ lh     $t4, 0xA0($s0)
/* 0A60 */ lw     $gp, 0x30($sp)
/* 0A64 */ lui    $at, 0x3F80
/* 0A68 */ bnel   $t4, $zero, .LABC
/* 0A6C */ or     $v0, $zero, $zero
/* 0A70 */ mtc1   $at, $f6
/* 0A74 */ lwc1   $f8, 0x98($s0)
/* 0A78 */ c.eq.s $f6, $f8
/* 0A7C */ nop
/* 0A80 */ bc1fl  .LABC
/* 0A84 */ or     $v0, $zero, $zero
/* 0A88 */ lw     $t5, GOT_gDLL_objfsa($gp)
/* 0A8C */ or     $a0, $s0, $zero
/* 0A90 */ lw     $a1, 0x3C($sp)
/* 0A94 */ lw     $t5, 0x0($t5)
/* 0A98 */ or     $a2, $zero, $zero
/* 0A9C */ lw     $t6, 0x0($t5)
/* 0AA0 */ lw     $t9, 0x14($t6)  # gDLL_objfsa[4]
/* 0AA4 */ jalr   $t9
/* 0AA8 */ nop
/* 0AAC */ lw     $gp, 0x30($sp)
/* 0AB0 */ addiu  $t7, $zero, 0x1
/* 0AB4 */ sb     $t7, 0x4($s1)
/* 0AB8 */ or     $v0, $zero, $zero
.LABC:
/* 0ABC */ lw     $ra, 0x34($sp)
/* 0AC0 */ lw     $s0, 0x28($sp)
/* 0AC4 */ lw     $s1, 0x2C($sp)
/* 0AC8 */ jr     $ra
/* 0ACC */ addiu  $sp, $sp, 0x38

# same code as WG_Triffid_stateDying
glabel WG_Tentacle_stateDying
/* 0AD0 */ lui    $gp, 0x0
/* 0AD4 */ ori    $gp, $gp, 0x0
/* 0AD8 */ nop
/* 0ADC */ addiu  $sp, $sp, -0x28
/* 0AE0 */ sw     $ra, 0x1C($sp)
/* 0AE4 */ sw     $gp, 0x18($sp)
/* 0AE8 */ sw     $a1, 0x2C($sp)
/* 0AEC */ sw     $a2, 0x30($sp)
/* 0AF0 */ lw     $v0, 0xB8($a0)
/* 0AF4 */ lw     $t6, 0x2C($sp)
/* 0AF8 */ lw     $v1, 0x3F4($v0)
/* 0AFC */ sb     $zero, 0x341($t6)
/* 0B00 */ lbu    $t7, 0x4($v1)
/* 0B04 */ beql   $t7, $zero, .LB60
/* 0B08 */ lw     $t8, 0x54($a0)
/* 0B0C */ lw     $at, GOT_ro($gp)
/* 0B10 */ sb     $zero, 0x4($v1)
/* 0B14 */ or     $a1, $zero, $zero
/* 0B18 */ lwc1   $f4, %lo(ro_4)($at)
/* 0B1C */ addiu  $a2, $zero, 0x0
/* 0B20 */ or     $a3, $zero, $zero
/* 0B24 */ swc1   $f4, 0x0($v1)
/* 0B28 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B2C */ sw     $a0, 0x28($sp)
/* 0B30 */ sw     $v1, 0x20($sp)
/* 0B34 */ jalr   $t9
/* 0B38 */ nop
/* 0B3C */ lw     $gp, 0x18($sp)
/* 0B40 */ lw     $a0, 0x28($sp)
/* 0B44 */ lw     $t9, GOT_objHitsOff($gp)
/* 0B48 */ jalr   $t9
/* 0B4C */ nop
/* 0B50 */ lw     $gp, 0x18($sp)
/* 0B54 */ lw     $v1, 0x20($sp)
/* 0B58 */ lw     $a0, 0x28($sp)
/* 0B5C */ lw     $t8, 0x54($a0)
.LB60:
/* 0B60 */ lui    $at, 0x3F80
/* 0B64 */ sb     $zero, 0x5E($t8)
/* 0B68 */ lh     $t9, 0xA0($a0)
/* 0B6C */ bnel   $t9, $zero, .LBC4
/* 0B70 */ or     $v0, $zero, $zero
/* 0B74 */ mtc1   $at, $f6
/* 0B78 */ lwc1   $f8, 0x98($a0)
/* 0B7C */ c.eq.s $f6, $f8
/* 0B80 */ nop
/* 0B84 */ bc1fl  .LBC4
/* 0B88 */ or     $v0, $zero, $zero
/* 0B8C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0B90 */ sw     $v1, 0x20($sp)
/* 0B94 */ lw     $a1, 0x2C($sp)
/* 0B98 */ lw     $t0, 0x0($t0)
/* 0B9C */ addiu  $a2, $zero, 0x3
/* 0BA0 */ lw     $t1, 0x0($t0)
/* 0BA4 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 0BA8 */ jalr   $t9
/* 0BAC */ nop
/* 0BB0 */ lw     $v1, 0x20($sp)
/* 0BB4 */ lw     $gp, 0x18($sp)
/* 0BB8 */ addiu  $t2, $zero, 0x1
/* 0BBC */ sb     $t2, 0x4($v1)
/* 0BC0 */ or     $v0, $zero, $zero
.LBC4:
/* 0BC4 */ lw     $ra, 0x1C($sp)
/* 0BC8 */ addiu  $sp, $sp, 0x28
/* 0BCC */ jr     $ra
/* 0BD0 */ nop

# same code as WG_Triffid_stateDead
glabel WG_Tentacle_stateDead
/* 0BD4 */ lui    $gp, 0x0
/* 0BD8 */ ori    $gp, $gp, 0x0
/* 0BDC */ nop
/* 0BE0 */ addiu  $sp, $sp, -0x30
/* 0BE4 */ sw     $s0, 0x1C($sp)
/* 0BE8 */ or     $s0, $a0, $zero
/* 0BEC */ sw     $ra, 0x24($sp)
/* 0BF0 */ sw     $gp, 0x20($sp)
/* 0BF4 */ sw     $a1, 0x34($sp)
/* 0BF8 */ sw     $a2, 0x38($sp)
/* 0BFC */ lw     $v1, 0xB8($s0)
/* 0C00 */ lw     $t6, 0x34($sp)
/* 0C04 */ or     $a0, $zero, $zero
/* 0C08 */ lw     $v0, 0x3F4($v1)
/* 0C0C */ sb     $zero, 0x341($t6)
/* 0C10 */ addiu  $a1, $zero, 0x3
/* 0C14 */ lbu    $t7, 0x4($v0)
/* 0C18 */ or     $a2, $s0, $zero
/* 0C1C */ beql   $t7, $zero, .LCAC
/* 0C20 */ lw     $t4, 0x54($s0)
/* 0C24 */ sb     $zero, 0x4($v0)
/* 0C28 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0C2C */ sw     $v1, 0x2C($sp)
/* 0C30 */ sw     $s0, 0x10($sp)
/* 0C34 */ jalr   $t9
/* 0C38 */ lui    $a3, 0xE
/* 0C3C */ lw     $gp, 0x20($sp)
/* 0C40 */ lw     $t8, 0x2C($sp)
/* 0C44 */ or     $a0, $s0, $zero
/* 0C48 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0C4C */ addiu  $a2, $zero, -0x1
/* 0C50 */ or     $a3, $zero, $zero
/* 0C54 */ lw     $t9, 0x0($t9)
/* 0C58 */ lh     $a1, 0x3E0($t8)
/* 0C5C */ lw     $t0, 0x0($t9)
/* 0C60 */ lw     $t9, 0x4C($t0)  # gDLL_baddiecontrol[18]
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ lw     $gp, 0x20($sp)
/* 0C70 */ sw     $zero, 0x10($sp)
/* 0C74 */ or     $a0, $s0, $zero
/* 0C78 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0C7C */ lw     $a1, 0x34($sp)
/* 0C80 */ addiu  $a2, $zero, 0x3C
/* 0C84 */ lw     $t1, 0x0($t1)
/* 0C88 */ addiu  $a3, $zero, 0xA
/* 0C8C */ lw     $t2, 0x0($t1)
/* 0C90 */ lw     $t9, 0x58($t2)  # gDLL_objfsa[21]
/* 0C94 */ jalr   $t9
/* 0C98 */ nop
/* 0C9C */ lw     $t3, 0x2C($sp)
/* 0CA0 */ lw     $gp, 0x20($sp)
/* 0CA4 */ sb     $zero, 0x3B4($t3)
/* 0CA8 */ lw     $t4, 0x54($s0)
.LCAC:
/* 0CAC */ lw     $v1, GOT_D_8008C950($gp)
/* 0CB0 */ sb     $zero, 0x5E($t4)
/* 0CB4 */ lbu    $v1, 0x0($v1)
/* 0CB8 */ lbu    $v0, 0x36($s0)
/* 0CBC */ sll    $t5, $v1, 1
/* 0CC0 */ slt    $at, $v0, $t5
/* 0CC4 */ bnez   $at, .LCD4
/* 0CC8 */ subu   $t6, $v0, $t5
/* 0CCC */ b      .LCD8
/* 0CD0 */ sb     $t6, 0x36($s0)
.LCD4:
/* 0CD4 */ sb     $zero, 0x36($s0)
.LCD8:
/* 0CD8 */ lbu    $t7, 0x36($s0)
/* 0CDC */ bnel   $t7, $zero, .LCFC
/* 0CE0 */ or     $v0, $zero, $zero
/* 0CE4 */ lw     $t9, GOT_objFreeObject($gp)
/* 0CE8 */ or     $a0, $s0, $zero
/* 0CEC */ jalr   $t9
/* 0CF0 */ nop
/* 0CF4 */ lw     $gp, 0x20($sp)
/* 0CF8 */ or     $v0, $zero, $zero
.LCFC:
/* 0CFC */ lw     $ra, 0x24($sp)
/* 0D00 */ lw     $s0, 0x1C($sp)
/* 0D04 */ addiu  $sp, $sp, 0x30
/* 0D08 */ jr     $ra
/* 0D0C */ nop

# same code as WG_PollenPod_stateEmpty: only logic state: returns 0
glabel WG_Tentacle_stateEmpty
/* 0D10 */ sw     $a0, 0x0($sp)
/* 0D14 */ sw     $a1, 0x4($sp)
/* 0D18 */ sw     $a2, 0x8($sp)
/* 0D1C */ or     $v0, $zero, $zero
/* 0D20 */ jr     $ra
/* 0D24 */ nop
/* 0D28 */ nop
/* 0D2C */ nop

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
