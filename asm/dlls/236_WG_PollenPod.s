# DLL 236 (id 0x801B): WG_PollenPod (objects: WG_PollenPod)
# text 0xEC0, rodata 0x10, data 0x30, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WG_PollenPod_ctor
dll_dtor   WG_PollenPod_dtor
dll_export WG_PollenPod_setup  # 0
dll_export WG_PollenPod_control  # 1
dll_export WG_PollenPod_update  # 2
dll_export WG_PollenPod_print  # 3
dll_export WG_PollenPod_free  # 4
dll_export WG_PollenPod_getModelFlags  # 5
dll_export WG_PollenPod_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import bzero, 0x14
got_import objSetAnim, 0x18
got_import func_800267A4, 0x1C
got_import objGetPlayer, 0x20
got_import gDLL_animseq, 0x24
got_import D_8008C958, 0x28
got_import objAdvanceAnim, 0x2C
got_import sqrtf, 0x30
got_import gDLL_partfx, 0x34
got_import gDLL_objfsa, 0x38
got_import objDrawModel, 0x3C
got_import objRemoveFromGroup, 0x40
got_import objDelete, 0x44
got_import objNewPlacement, 0x48
got_import sinTable, 0x4C
got_import func_800162F4, 0x50
got_import objCreate, 0x54
got_import mathRnd, 0x58
got_import objHitsOn, 0x5C
got_import objSetAttack, 0x60
got_import hitAddExtraObject, 0x64
got_import objSendMessageToAll, 0x68
got_import D_8008C950, 0x6C
dll_gp_relocs
    .word WG_PollenPod_initStates
    .word WG_PollenPod_ctor
    .word WG_PollenPod_setup
    .word WG_PollenPod_control
    .word WG_PollenPod_print
    .word WG_PollenPod_free
    .word WG_PollenPod_shootPollen
    .word WG_PollenPod_moveStateWait
    .word WG_PollenPod_moveStateShoot
    .word WG_PollenPod_moveStateDie
    .word WG_PollenPod_moveStateDead
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 4 move states and 1 logic state
glabel WG_PollenPod_initStates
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
/* 002C */ addiu  $t6, $t6, %lo(WG_PollenPod_moveStateWait)
/* 0030 */ addiu  $t7, $t7, %lo(WG_PollenPod_moveStateShoot)
/* 0034 */ addiu  $t8, $t8, %lo(WG_PollenPod_moveStateDie)
/* 0038 */ addiu  $t9, $t9, %lo(WG_PollenPod_moveStateDead)
/* 003C */ sw     $t6, 0x0($v0)
/* 0040 */ sw     $t7, 0x4($v0)
/* 0044 */ sw     $t8, 0x8($v0)
/* 0048 */ sw     $t9, 0xC($v0)
/* 004C */ addiu  $t0, $t0, %lo(WG_PollenPod_stateEmpty)
/* 0050 */ sw     $t0, %lo(bss_10)($at)
/* 0054 */ jr     $ra
/* 0058 */ nop

glabel WG_PollenPod_ctor
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x20
/* 006C */ sw     $ra, 0x1C($sp)
/* 0070 */ sw     $gp, 0x18($sp)
/* 0074 */ sw     $a0, 0x20($sp)
/* 0078 */ lw     $t9, GOT_text($gp)
/* 007C */ addiu  $t9, $t9, %lo(WG_PollenPod_initStates)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ addiu  $sp, $sp, 0x20
/* 0094 */ jr     $ra
/* 0098 */ nop

glabel WG_PollenPod_dtor
/* 009C */ sw     $a0, 0x0($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 0
glabel WG_PollenPod_setup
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
/* 015C */ mtc1   $zero, $f6
/* 0160 */ addiu  $t4, $zero, 0x1
/* 0164 */ sb     $t4, 0x5($v0)
/* 0168 */ swc1   $f6, 0x0($v0)
/* 016C */ lw     $t9, GOT_objSetAnim($gp)
/* 0170 */ or     $a0, $s1, $zero
/* 0174 */ or     $a1, $zero, $zero
/* 0178 */ lui    $a2, 0x3F00
/* 017C */ jalr   $t9
/* 0180 */ or     $a3, $zero, $zero
/* 0184 */ lw     $t5, 0x0($s0)
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ lui    $at, 0x100
/* 0190 */ or     $t6, $t5, $at
/* 0194 */ sw     $t6, 0x0($s0)
/* 0198 */ addiu  $t7, $zero, 0x1
/* 019C */ ori    $t0, $t6, 0x4000
/* 01A0 */ sh     $zero, 0x26C($s0)
/* 01A4 */ sh     $zero, 0x268($s0)
/* 01A8 */ sb     $t7, 0x348($s0)
/* 01AC */ sw     $t0, 0x0($s0)
/* 01B0 */ addiu  $t1, $zero, 0x4000
/* 01B4 */ sh     $t1, 0x2($s1)
/* 01B8 */ sh     $zero, 0x3B6($s0)
/* 01BC */ sb     $zero, 0x3B4($s0)
/* 01C0 */ sb     $zero, 0x25B($s0)
/* 01C4 */ lw     $t9, GOT_func_800267A4($gp)
/* 01C8 */ or     $a0, $s1, $zero
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x30($sp)
/* 01D8 */ lw     $ra, 0x34($sp)
/* 01DC */ lw     $s0, 0x28($sp)
/* 01E0 */ lw     $s1, 0x2C($sp)
/* 01E4 */ jr     $ra
/* 01E8 */ addiu  $sp, $sp, 0x48

# export 1
glabel WG_PollenPod_control
/* 01EC */ lui    $gp, 0x0
/* 01F0 */ ori    $gp, $gp, 0x0
/* 01F4 */ nop
/* 01F8 */ addiu  $sp, $sp, -0xA0
/* 01FC */ sw     $s2, 0x34($sp)
/* 0200 */ or     $s2, $a0, $zero
/* 0204 */ sw     $ra, 0x44($sp)
/* 0208 */ sw     $gp, 0x40($sp)
/* 020C */ sw     $s4, 0x3C($sp)
/* 0210 */ sw     $s3, 0x38($sp)
/* 0214 */ sw     $s1, 0x30($sp)
/* 0218 */ sw     $s0, 0x2C($sp)
/* 021C */ lw     $t7, GOT_data($gp)
/* 0220 */ addiu  $t6, $sp, 0x98
/* 0224 */ addiu  $t7, $t7, %lo(data_1C)
/* 0228 */ lw     $at, 0x0($t7)
/* 022C */ lw     $t1, 0x4($t7)
/* 0230 */ sw     $at, 0x0($t6)
/* 0234 */ sw     $t1, 0x4($t6)
/* 0238 */ lw     $t9, GOT_objGetPlayer($gp)
/* 023C */ lw     $s4, 0xB8($s2)
/* 0240 */ lw     $s0, 0x4C($s2)
/* 0244 */ jalr   $t9
/* 0248 */ lw     $s3, 0x3F4($s4)
/* 024C */ lw     $t2, 0xDC($s2)
/* 0250 */ lw     $gp, 0x40($sp)
/* 0254 */ or     $s1, $v0, $zero
/* 0258 */ bnel   $t2, $zero, .L6A8
/* 025C */ lw     $ra, 0x44($sp)
/* 0260 */ lw     $t3, 0xE0($s2)
/* 0264 */ bnez   $t3, .L2B8
/* 0268 */ nop
/* 026C */ lwc1   $f4, 0x8($s0)
/* 0270 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0274 */ or     $a1, $s2, $zero
/* 0278 */ swc1   $f4, 0xC($s2)
/* 027C */ lwc1   $f6, 0xC($s0)
/* 0280 */ addiu  $a2, $zero, -0x1
/* 0284 */ swc1   $f6, 0x10($s2)
/* 0288 */ lwc1   $f8, 0x10($s0)
/* 028C */ swc1   $f8, 0x14($s2)
/* 0290 */ lw     $t4, 0x0($t4)
/* 0294 */ lb     $a0, 0x2E($s0)
/* 0298 */ lw     $t5, 0x0($t4)
/* 029C */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 02A0 */ jalr   $t9
/* 02A4 */ nop
/* 02A8 */ lw     $gp, 0x40($sp)
/* 02AC */ addiu  $t8, $zero, 0x1
/* 02B0 */ b      .L6A4
/* 02B4 */ sw     $t8, 0xE0($s2)
.L2B8:
/* 02B8 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 02BC */ or     $a0, $s2, $zero
/* 02C0 */ or     $a1, $s4, $zero
/* 02C4 */ lw     $t6, 0x0($t6)
/* 02C8 */ or     $a2, $zero, $zero
/* 02CC */ lw     $t7, 0x0($t6)
/* 02D0 */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 02D4 */ jalr   $t9
/* 02D8 */ nop
/* 02DC */ beqz   $v0, .L6A4
/* 02E0 */ lw     $gp, 0x40($sp)
/* 02E4 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 02E8 */ lw     $a2, GOT_D_8008C958($gp)
/* 02EC */ or     $a0, $s2, $zero
/* 02F0 */ lw     $a1, 0x0($s3)
/* 02F4 */ or     $a3, $zero, $zero
/* 02F8 */ jalr   $t9
/* 02FC */ lw     $a2, 0x0($a2)
/* 0300 */ mtc1   $zero, $f10
/* 0304 */ lw     $gp, 0x40($sp)
/* 0308 */ sw     $zero, 0x2C8($s4)
/* 030C */ beqz   $s1, .L3C0
/* 0310 */ swc1   $f10, 0x2B8($s4)
/* 0314 */ lh     $v0, 0x26C($s4)
/* 0318 */ addiu  $at, $zero, 0x2
/* 031C */ beq    $v0, $at, .L3C0
/* 0320 */ addiu  $at, $zero, 0x3
/* 0324 */ beql   $v0, $at, .L3C4
/* 0328 */ lbu    $t2, 0x3B0($s4)
/* 032C */ lwc1   $f16, 0x18($s1)
/* 0330 */ lwc1   $f18, 0x18($s2)
/* 0334 */ lw     $t9, GOT_sqrtf($gp)
/* 0338 */ sub.s  $f4, $f16, $f18
/* 033C */ swc1   $f4, 0x78($sp)
/* 0340 */ lwc1   $f8, 0x1C($s2)
/* 0344 */ lwc1   $f6, 0x1C($s1)
/* 0348 */ sub.s  $f10, $f6, $f8
/* 034C */ lwc1   $f6, 0x78($sp)
/* 0350 */ swc1   $f10, 0x7C($sp)
/* 0354 */ lwc1   $f18, 0x20($s2)
/* 0358 */ lwc1   $f16, 0x20($s1)
/* 035C */ mul.s  $f8, $f6, $f6
/* 0360 */ lwc1   $f10, 0x7C($sp)
/* 0364 */ sub.s  $f4, $f16, $f18
/* 0368 */ mul.s  $f16, $f10, $f10
/* 036C */ swc1   $f4, 0x80($sp)
/* 0370 */ lwc1   $f4, 0x80($sp)
/* 0374 */ mul.s  $f6, $f4, $f4
/* 0378 */ add.s  $f18, $f8, $f16
/* 037C */ jalr   $t9
/* 0380 */ add.s  $f12, $f6, $f18
/* 0384 */ lhu    $t1, 0x3E2($s4)
/* 0388 */ lw     $gp, 0x40($sp)
/* 038C */ lui    $at, 0x4F80
/* 0390 */ mtc1   $t1, $f10
/* 0394 */ bgez   $t1, .L3A8
/* 0398 */ cvt.s.w $f8, $f10
/* 039C */ mtc1   $at, $f16
/* 03A0 */ nop
/* 03A4 */ add.s  $f8, $f8, $f16
.L3A8:
/* 03A8 */ c.lt.s $f0, $f8
/* 03AC */ nop
/* 03B0 */ bc1fl  .L3C4
/* 03B4 */ lbu    $t2, 0x3B0($s4)
/* 03B8 */ sw     $s1, 0x2C8($s4)
/* 03BC */ swc1   $f0, 0x2B8($s4)
.L3C0:
/* 03C0 */ lbu    $t2, 0x3B0($s4)
.L3C4:
/* 03C4 */ addiu  $t4, $zero, -0x1
/* 03C8 */ andi   $t3, $t2, 0x20
/* 03CC */ bnez   $t3, .L414
/* 03D0 */ nop
/* 03D4 */ sw     $t4, 0x10($sp)
/* 03D8 */ lh     $t5, 0x3A6($s4)
/* 03DC */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 03E0 */ or     $a0, $s2, $zero
/* 03E4 */ sw     $t5, 0x14($sp)
/* 03E8 */ lh     $t8, 0x3A4($s4)
/* 03EC */ lw     $t6, 0x0($t6)
/* 03F0 */ or     $a1, $s4, $zero
/* 03F4 */ sw     $t8, 0x18($sp)
/* 03F8 */ lw     $t7, 0x0($t6)
/* 03FC */ addiu  $a2, $s4, 0x3B2
/* 0400 */ addiu  $a3, $zero, -0x1
/* 0404 */ lw     $t9, 0x3C($t7)  # gDLL_baddiecontrol[14]
/* 0408 */ jalr   $t9
/* 040C */ nop
/* 0410 */ lw     $gp, 0x40($sp)
.L414:
/* 0414 */ lw     $t1, GOT_gDLL_baddiecontrol($gp)
/* 0418 */ lh     $a3, 0x39E($s4)
/* 041C */ sw     $zero, 0x1C($sp)
/* 0420 */ lw     $t1, 0x0($t1)
/* 0424 */ sw     $zero, 0x18($sp)
/* 0428 */ sw     $zero, 0x14($sp)
/* 042C */ sw     $zero, 0x10($sp)
/* 0430 */ lw     $t2, 0x0($t1)
/* 0434 */ addiu  $s0, $s4, 0x34C
/* 0438 */ or     $a2, $s0, $zero
/* 043C */ lw     $t9, 0x54($t2)  # gDLL_baddiecontrol[20]
/* 0440 */ or     $a0, $s2, $zero
/* 0444 */ or     $a1, $s4, $zero
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lb     $t3, 0x348($s4)
/* 0454 */ lw     $gp, 0x40($sp)
/* 0458 */ addiu  $t5, $s4, 0x3A8
/* 045C */ blezl  $t3, .L5D4
/* 0460 */ lh     $v0, 0x26C($s4)
/* 0464 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0468 */ lh     $a3, 0x39E($s4)
/* 046C */ lw     $t4, GOT_data($gp)
/* 0470 */ lw     $t8, 0x0($t8)
/* 0474 */ addiu  $s3, $sp, 0x60
/* 0478 */ addiu  $t4, $t4, %lo(data_0)
/* 047C */ sw     $t4, 0x14($sp)
/* 0480 */ sw     $s3, 0x20($sp)
/* 0484 */ sw     $t5, 0x1C($sp)
/* 0488 */ sw     $zero, 0x18($sp)
/* 048C */ sw     $zero, 0x10($sp)
/* 0490 */ lw     $t6, 0x0($t8)
/* 0494 */ or     $a0, $s2, $zero
/* 0498 */ or     $a1, $s4, $zero
/* 049C */ lw     $t9, 0x50($t6)  # gDLL_baddiecontrol[19]
/* 04A0 */ or     $a2, $s0, $zero
/* 04A4 */ jalr   $t9
/* 04A8 */ nop
/* 04AC */ beqz   $v0, .L618
/* 04B0 */ lw     $gp, 0x40($sp)
/* 04B4 */ lw     $a0, 0xC8($s1)
/* 04B8 */ lw     $t7, 0x68($a0)
/* 04BC */ lw     $t1, 0x0($t7)
/* 04C0 */ lw     $t9, 0x50($t1)
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ slti   $at, $v0, 0x4
/* 04D0 */ lw     $gp, 0x40($sp)
/* 04D4 */ bnez   $at, .L4E0
/* 04D8 */ or     $v1, $v0, $zero
/* 04DC */ addiu  $v1, $zero, 0x3
.L4E0:
/* 04E0 */ sll    $t2, $v1, 1
/* 04E4 */ addiu  $t3, $sp, 0x98
/* 04E8 */ addu   $t0, $t2, $t3
/* 04EC */ lh     $t4, 0x0($t0)
/* 04F0 */ lw     $s1, GOT_gDLL_partfx($gp)
/* 04F4 */ addiu  $t5, $zero, -0x1
/* 04F8 */ mtc1   $t4, $f4
/* 04FC */ lw     $t8, 0x0($s1)
/* 0500 */ sw     $t5, 0x10($sp)
/* 0504 */ cvt.s.w $f6, $f4
/* 0508 */ sw     $t0, 0x4C($sp)
/* 050C */ sw     $zero, 0x14($sp)
/* 0510 */ lui    $a3, 0x20
/* 0514 */ ori    $a3, $a3, 0x1
/* 0518 */ or     $a0, $s2, $zero
/* 051C */ swc1   $f6, 0x68($sp)
/* 0520 */ lw     $t6, 0x0($t8)
/* 0524 */ addiu  $a1, $zero, 0x323
/* 0528 */ or     $a2, $s3, $zero
/* 052C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lwc1   $f18, 0x6C($sp)
/* 053C */ lwc1   $f10, 0xC($s2)
/* 0540 */ lwc1   $f8, 0x70($sp)
/* 0544 */ lw     $t0, 0x4C($sp)
/* 0548 */ sub.s  $f16, $f18, $f10
/* 054C */ lwc1   $f18, 0x74($sp)
/* 0550 */ lw     $gp, 0x40($sp)
/* 0554 */ addiu  $s0, $zero, 0x3
/* 0558 */ swc1   $f16, 0x6C($sp)
/* 055C */ lwc1   $f4, 0x10($s2)
/* 0560 */ sub.s  $f6, $f8, $f4
/* 0564 */ swc1   $f6, 0x70($sp)
/* 0568 */ lwc1   $f10, 0x14($s2)
/* 056C */ sub.s  $f16, $f18, $f10
/* 0570 */ swc1   $f16, 0x74($sp)
/* 0574 */ lh     $t7, 0x0($t0)
/* 0578 */ mtc1   $t7, $f8
/* 057C */ nop
/* 0580 */ cvt.s.w $f4, $f8
/* 0584 */ swc1   $f4, 0x68($sp)
.L588:
/* 0588 */ lw     $t2, 0x0($s1)
/* 058C */ addiu  $t1, $zero, -0x1
/* 0590 */ sw     $t1, 0x10($sp)
/* 0594 */ sw     $zero, 0x14($sp)
/* 0598 */ lw     $t3, 0x0($t2)
/* 059C */ or     $a0, $s2, $zero
/* 05A0 */ addiu  $a1, $zero, 0x324
/* 05A4 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 05A8 */ or     $a2, $s3, $zero
/* 05AC */ addiu  $a3, $zero, 0x2
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ or     $v1, $s0, $zero
/* 05BC */ lw     $gp, 0x40($sp)
/* 05C0 */ bnez   $s0, .L588
/* 05C4 */ addiu  $s0, $s0, -0x1
/* 05C8 */ b      .L618
/* 05CC */ nop
/* 05D0 */ lh     $v0, 0x26C($s4)
.L5D4:
/* 05D4 */ addiu  $at, $zero, 0x3
/* 05D8 */ beq    $v0, $at, .L618
/* 05DC */ addiu  $at, $zero, 0x2
/* 05E0 */ beq    $v0, $at, .L618
/* 05E4 */ nop
/* 05E8 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 05EC */ or     $a0, $s2, $zero
/* 05F0 */ or     $a1, $s4, $zero
/* 05F4 */ lw     $t4, 0x0($t4)
/* 05F8 */ addiu  $a2, $zero, 0x2
/* 05FC */ lw     $t5, 0x0($t4)
/* 0600 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 0604 */ jalr   $t9
/* 0608 */ nop
/* 060C */ lw     $gp, 0x40($sp)
/* 0610 */ addiu  $t8, $zero, 0x1
/* 0614 */ sb     $t8, 0x5($s3)
.L618:
/* 0618 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 061C */ or     $a0, $s2, $zero
/* 0620 */ or     $a1, $s4, $zero
/* 0624 */ lw     $t6, 0x0($t6)
/* 0628 */ addiu  $a2, $zero, 0x0
/* 062C */ addiu  $a3, $zero, -0x1
/* 0630 */ lw     $t7, 0x0($t6)
/* 0634 */ lw     $t9, 0x2C($t7)  # gDLL_baddiecontrol[10]
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $gp, 0x40($sp)
/* 0644 */ lw     $t1, 0xC0($s2)
/* 0648 */ or     $a0, $s2, $zero
/* 064C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0650 */ lw     $t2, GOT_bss($gp)
/* 0654 */ lw     $t3, GOT_bss($gp)
/* 0658 */ sw     $t1, 0x3AC($s4)
/* 065C */ sw     $zero, 0xC0($s2)
/* 0660 */ lw     $t4, 0x0($t4)
/* 0664 */ lw     $at, GOT_D_8008C958($gp)
/* 0668 */ addiu  $t2, $t2, %lo(bss_0)
/* 066C */ addiu  $t3, $t3, %lo(bss_10)
/* 0670 */ sw     $t3, 0x14($sp)
/* 0674 */ sw     $t2, 0x10($sp)
/* 0678 */ lw     $t5, 0x0($t4)
/* 067C */ lwc1   $f0, 0x0($at)
/* 0680 */ or     $a1, $s4, $zero
/* 0684 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0688 */ mfc1   $a2, $f0
/* 068C */ mfc1   $a3, $f0
/* 0690 */ jalr   $t9
/* 0694 */ nop
/* 0698 */ lw     $t8, 0x3AC($s4)
/* 069C */ lw     $gp, 0x40($sp)
/* 06A0 */ sw     $t8, 0xC0($s2)
.L6A4:
/* 06A4 */ lw     $ra, 0x44($sp)
.L6A8:
/* 06A8 */ lw     $s0, 0x2C($sp)
/* 06AC */ lw     $s1, 0x30($sp)
/* 06B0 */ lw     $s2, 0x34($sp)
/* 06B4 */ lw     $s3, 0x38($sp)
/* 06B8 */ lw     $s4, 0x3C($sp)
/* 06BC */ jr     $ra
/* 06C0 */ addiu  $sp, $sp, 0xA0

# export 2
glabel WG_PollenPod_update
/* 06C4 */ sw     $a0, 0x0($sp)
/* 06C8 */ jr     $ra
/* 06CC */ nop

# export 3
glabel WG_PollenPod_print
/* 06D0 */ lui    $gp, 0x0
/* 06D4 */ ori    $gp, $gp, 0x0
/* 06D8 */ nop
/* 06DC */ addiu  $sp, $sp, -0x28
/* 06E0 */ sw     $ra, 0x24($sp)
/* 06E4 */ sw     $gp, 0x20($sp)
/* 06E8 */ lb     $t6, 0x3F($sp)
/* 06EC */ beql   $t6, $zero, .L724
/* 06F0 */ lw     $ra, 0x24($sp)
/* 06F4 */ lw     $t7, 0xDC($a0)
/* 06F8 */ lw     $t8, 0x38($sp)
/* 06FC */ lui    $at, 0x3F80
/* 0700 */ bnel   $t7, $zero, .L724
/* 0704 */ lw     $ra, 0x24($sp)
/* 0708 */ lw     $t9, GOT_objDrawModel($gp)
/* 070C */ mtc1   $at, $f18
/* 0710 */ sw     $t8, 0x10($sp)
/* 0714 */ jalr   $t9
/* 0718 */ swc1   $f18, 0x14($sp)
/* 071C */ lw     $gp, 0x20($sp)
/* 0720 */ lw     $ra, 0x24($sp)
.L724:
/* 0724 */ addiu  $sp, $sp, 0x28
/* 0728 */ jr     $ra
/* 072C */ nop

# export 4
glabel WG_PollenPod_free
/* 0730 */ lui    $gp, 0x0
/* 0734 */ ori    $gp, $gp, 0x0
/* 0738 */ nop
/* 073C */ addiu  $sp, $sp, -0x28
/* 0740 */ sw     $ra, 0x1C($sp)
/* 0744 */ sw     $gp, 0x18($sp)
/* 0748 */ sw     $a1, 0x2C($sp)
/* 074C */ or     $a3, $a0, $zero
/* 0750 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0754 */ lw     $t6, 0xB8($a3)
/* 0758 */ sw     $a3, 0x28($sp)
/* 075C */ or     $a0, $a3, $zero
/* 0760 */ addiu  $a1, $zero, 0x4
/* 0764 */ jalr   $t9
/* 0768 */ sw     $t6, 0x24($sp)
/* 076C */ lw     $a3, 0x28($sp)
/* 0770 */ lw     $gp, 0x18($sp)
/* 0774 */ lw     $a0, 0xC8($a3)
/* 0778 */ beqz   $a0, .L79C
/* 077C */ nop
/* 0780 */ lw     $t9, GOT_objDelete($gp)
/* 0784 */ sw     $a3, 0x28($sp)
/* 0788 */ jalr   $t9
/* 078C */ nop
/* 0790 */ lw     $a3, 0x28($sp)
/* 0794 */ lw     $gp, 0x18($sp)
/* 0798 */ sw     $zero, 0xC8($a3)
.L79C:
/* 079C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 07A0 */ or     $a0, $a3, $zero
/* 07A4 */ lw     $a1, 0x24($sp)
/* 07A8 */ lw     $t7, 0x0($t7)
/* 07AC */ addiu  $a2, $zero, 0x20
/* 07B0 */ lw     $t8, 0x0($t7)
/* 07B4 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $gp, 0x18($sp)
/* 07C4 */ lw     $ra, 0x1C($sp)
/* 07C8 */ addiu  $sp, $sp, 0x28
/* 07CC */ jr     $ra
/* 07D0 */ nop

# export 5
glabel WG_PollenPod_getModelFlags
/* 07D4 */ sw     $a0, 0x0($sp)
/* 07D8 */ addiu  $v0, $zero, 0x9
/* 07DC */ jr     $ra
/* 07E0 */ nop

# export 6
glabel WG_PollenPod_getStateSize
/* 07E4 */ sw     $a0, 0x0($sp)
/* 07E8 */ sw     $a1, 0x4($sp)
/* 07EC */ addiu  $v0, $zero, 0x404
/* 07F0 */ jr     $ra
/* 07F4 */ nop

# creates one pollen (object 0x47B) 16 in front with speed 4 in a slightly random direction
glabel WG_PollenPod_shootPollen
/* 07F8 */ lui    $gp, 0x0
/* 07FC */ ori    $gp, $gp, 0x0
/* 0800 */ nop
/* 0804 */ addiu  $sp, $sp, -0x58
/* 0808 */ sw     $s2, 0x3C($sp)
/* 080C */ or     $s2, $a0, $zero
/* 0810 */ sw     $ra, 0x54($sp)
/* 0814 */ sw     $gp, 0x50($sp)
/* 0818 */ sw     $s6, 0x4C($sp)
/* 081C */ sw     $s5, 0x48($sp)
/* 0820 */ sw     $s4, 0x44($sp)
/* 0824 */ sw     $s3, 0x40($sp)
/* 0828 */ sw     $s1, 0x38($sp)
/* 082C */ sw     $s0, 0x34($sp)
/* 0830 */ sdc1   $f24, 0x28($sp)
/* 0834 */ sdc1   $f22, 0x20($sp)
/* 0838 */ sdc1   $f20, 0x18($sp)
/* 083C */ sw     $a1, 0x5C($sp)
/* 0840 */ lui    $at, 0x4180
/* 0844 */ mtc1   $at, $f24
/* 0848 */ lui    $at, 0x4080
/* 084C */ mtc1   $at, $f22
/* 0850 */ or     $s4, $zero, $zero
/* 0854 */ addiu  $s6, $zero, 0xFF
/* 0858 */ addiu  $s5, $zero, 0x1
.L85C:
/* 085C */ lw     $t9, GOT_objNewPlacement($gp)
/* 0860 */ addiu  $a0, $zero, 0x24
/* 0864 */ addiu  $a1, $zero, 0x47B
/* 0868 */ jalr   $t9
/* 086C */ nop
/* 0870 */ lw     $gp, 0x50($sp)
/* 0874 */ or     $s0, $v0, $zero
/* 0878 */ lh     $a0, 0x0($s2)
/* 087C */ lw     $t9, GOT_sinTable($gp)
/* 0880 */ jalr   $t9
/* 0884 */ nop
/* 0888 */ mul.s  $f4, $f0, $f24
/* 088C */ lwc1   $f6, 0xC($s2)
/* 0890 */ lw     $gp, 0x50($sp)
/* 0894 */ add.s  $f8, $f4, $f6
/* 0898 */ swc1   $f8, 0x8($s0)
/* 089C */ lwc1   $f10, 0x10($s2)
/* 08A0 */ swc1   $f10, 0xC($s0)
/* 08A4 */ lw     $t9, GOT_func_800162F4($gp)
/* 08A8 */ lh     $a0, 0x0($s2)
/* 08AC */ jalr   $t9
/* 08B0 */ nop
/* 08B4 */ mul.s  $f16, $f0, $f24
/* 08B8 */ lwc1   $f18, 0x14($s2)
/* 08BC */ lw     $gp, 0x50($sp)
/* 08C0 */ sb     $s5, 0x4($s0)
/* 08C4 */ sb     $s5, 0x5($s0)
/* 08C8 */ sb     $s6, 0x6($s0)
/* 08CC */ sb     $s6, 0x7($s0)
/* 08D0 */ add.s  $f4, $f16, $f18
/* 08D4 */ or     $a0, $s0, $zero
/* 08D8 */ addiu  $a1, $zero, 0x5
/* 08DC */ addiu  $a2, $zero, -0x1
/* 08E0 */ swc1   $f4, 0x10($s0)
/* 08E4 */ lw     $t9, GOT_objCreate($gp)
/* 08E8 */ sw     $zero, 0x10($sp)
/* 08EC */ addiu  $a3, $zero, -0x1
/* 08F0 */ jalr   $t9
/* 08F4 */ nop
/* 08F8 */ lw     $gp, 0x50($sp)
/* 08FC */ beqz   $v0, .L9E0
/* 0900 */ or     $s0, $v0, $zero
/* 0904 */ lw     $t9, GOT_mathRnd($gp)
/* 0908 */ addiu  $a0, $zero, -0x7D0
/* 090C */ addiu  $a1, $zero, 0x7D0
/* 0910 */ jalr   $t9
/* 0914 */ nop
/* 0918 */ lw     $gp, 0x50($sp)
/* 091C */ lh     $t6, 0x0($s2)
/* 0920 */ addiu  $a0, $zero, -0x7D0
/* 0924 */ lw     $t9, GOT_mathRnd($gp)
/* 0928 */ addu   $s3, $v0, $t6
/* 092C */ sll    $t7, $s3, 16
/* 0930 */ sra    $s3, $t7, 16
/* 0934 */ jalr   $t9
/* 0938 */ addiu  $a1, $zero, 0x7D0
/* 093C */ lw     $gp, 0x50($sp)
/* 0940 */ sll    $s1, $v0, 16
/* 0944 */ sra    $t9, $s1, 16
/* 0948 */ or     $s1, $t9, $zero
/* 094C */ lw     $t9, GOT_func_800162F4($gp)
/* 0950 */ sll    $a0, $v0, 16
/* 0954 */ sra    $t0, $a0, 16
/* 0958 */ jalr   $t9
/* 095C */ or     $a0, $t0, $zero
/* 0960 */ lw     $gp, 0x50($sp)
/* 0964 */ mov.s  $f20, $f0
/* 0968 */ or     $a0, $s3, $zero
/* 096C */ lw     $t9, GOT_sinTable($gp)
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ mul.s  $f6, $f0, $f20
/* 097C */ lw     $gp, 0x50($sp)
/* 0980 */ or     $a0, $s1, $zero
/* 0984 */ mul.s  $f8, $f6, $f22
/* 0988 */ swc1   $f8, 0x24($s0)
/* 098C */ lw     $t9, GOT_sinTable($gp)
/* 0990 */ jalr   $t9
/* 0994 */ nop
/* 0998 */ mul.s  $f10, $f0, $f22
/* 099C */ lw     $gp, 0x50($sp)
/* 09A0 */ or     $a0, $s1, $zero
/* 09A4 */ swc1   $f10, 0x28($s0)
/* 09A8 */ lw     $t9, GOT_func_800162F4($gp)
/* 09AC */ jalr   $t9
/* 09B0 */ nop
/* 09B4 */ lw     $gp, 0x50($sp)
/* 09B8 */ mov.s  $f20, $f0
/* 09BC */ or     $a0, $s3, $zero
/* 09C0 */ lw     $t9, GOT_func_800162F4($gp)
/* 09C4 */ jalr   $t9
/* 09C8 */ nop
/* 09CC */ mul.s  $f16, $f0, $f20
/* 09D0 */ lw     $gp, 0x50($sp)
/* 09D4 */ sw     $s2, 0xC4($s0)
/* 09D8 */ mul.s  $f18, $f16, $f22
/* 09DC */ swc1   $f18, 0x2C($s0)
.L9E0:
/* 09E0 */ or     $v0, $s4, $zero
/* 09E4 */ bnez   $s4, .L85C
/* 09E8 */ addiu  $s4, $s4, -0x1
/* 09EC */ lw     $ra, 0x54($sp)
/* 09F0 */ ldc1   $f20, 0x18($sp)
/* 09F4 */ ldc1   $f22, 0x20($sp)
/* 09F8 */ ldc1   $f24, 0x28($sp)
/* 09FC */ lw     $s0, 0x34($sp)
/* 0A00 */ lw     $s1, 0x38($sp)
/* 0A04 */ lw     $s2, 0x3C($sp)
/* 0A08 */ lw     $s3, 0x40($sp)
/* 0A0C */ lw     $s4, 0x44($sp)
/* 0A10 */ lw     $s5, 0x48($sp)
/* 0A14 */ lw     $s6, 0x4C($sp)
/* 0A18 */ jr     $ra
/* 0A1C */ addiu  $sp, $sp, 0x58

# move state 0: still; player in range: state 1
glabel WG_PollenPod_moveStateWait
/* 0A20 */ lui    $gp, 0x0
/* 0A24 */ ori    $gp, $gp, 0x0
/* 0A28 */ nop
/* 0A2C */ addiu  $sp, $sp, -0x28
/* 0A30 */ sw     $s0, 0x18($sp)
/* 0A34 */ or     $s0, $a0, $zero
/* 0A38 */ sw     $ra, 0x24($sp)
/* 0A3C */ sw     $gp, 0x20($sp)
/* 0A40 */ sw     $s1, 0x1C($sp)
/* 0A44 */ sw     $a1, 0x2C($sp)
/* 0A48 */ sw     $a2, 0x30($sp)
/* 0A4C */ lw     $v0, 0xB8($s0)
/* 0A50 */ lw     $t6, 0x2C($sp)
/* 0A54 */ lw     $s1, 0x3F4($v0)
/* 0A58 */ sb     $zero, 0x341($t6)
/* 0A5C */ lbu    $t7, 0x5($s1)
/* 0A60 */ beqz   $t7, .LAA4
/* 0A64 */ nop
/* 0A68 */ mtc1   $zero, $f4
/* 0A6C */ sb     $zero, 0x5($s1)
/* 0A70 */ or     $a0, $s0, $zero
/* 0A74 */ swc1   $f4, 0x0($s1)
/* 0A78 */ lw     $t9, GOT_objSetAnim($gp)
/* 0A7C */ or     $a1, $zero, $zero
/* 0A80 */ lui    $a2, 0x3F00
/* 0A84 */ jalr   $t9
/* 0A88 */ or     $a3, $zero, $zero
/* 0A8C */ lw     $gp, 0x20($sp)
/* 0A90 */ or     $a0, $s0, $zero
/* 0A94 */ lw     $t9, GOT_objHitsOn($gp)
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ lw     $gp, 0x20($sp)
.LAA4:
/* 0AA4 */ lw     $t9, GOT_objSetAttack($gp)
/* 0AA8 */ or     $a0, $s0, $zero
/* 0AAC */ addiu  $a1, $zero, 0xA
/* 0AB0 */ addiu  $a2, $zero, 0x1
/* 0AB4 */ jalr   $t9
/* 0AB8 */ addiu  $a3, $zero, -0x1
/* 0ABC */ lw     $t9, 0x54($s0)
/* 0AC0 */ lw     $gp, 0x20($sp)
/* 0AC4 */ addiu  $t8, $zero, 0xA
/* 0AC8 */ sb     $t8, 0x5D($t9)
/* 0ACC */ lw     $t1, 0x54($s0)
/* 0AD0 */ addiu  $t0, $zero, 0x1
/* 0AD4 */ or     $a0, $s0, $zero
/* 0AD8 */ sb     $t0, 0x5E($t1)
/* 0ADC */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0AE0 */ jalr   $t9
/* 0AE4 */ nop
/* 0AE8 */ lw     $t2, 0x2C($sp)
/* 0AEC */ lw     $gp, 0x20($sp)
/* 0AF0 */ lw     $t3, 0x2C8($t2)
/* 0AF4 */ beql   $t3, $zero, .LB30
/* 0AF8 */ or     $v0, $zero, $zero
/* 0AFC */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0B00 */ or     $a0, $s0, $zero
/* 0B04 */ or     $a1, $t2, $zero
/* 0B08 */ lw     $t4, 0x0($t4)
/* 0B0C */ addiu  $a2, $zero, 0x1
/* 0B10 */ lw     $t5, 0x0($t4)
/* 0B14 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 0B18 */ jalr   $t9
/* 0B1C */ nop
/* 0B20 */ lw     $gp, 0x20($sp)
/* 0B24 */ addiu  $t6, $zero, 0x1
/* 0B28 */ sb     $t6, 0x5($s1)
/* 0B2C */ or     $v0, $zero, $zero
.LB30:
/* 0B30 */ lw     $ra, 0x24($sp)
/* 0B34 */ lw     $s0, 0x18($sp)
/* 0B38 */ lw     $s1, 0x1C($sp)
/* 0B3C */ jr     $ra
/* 0B40 */ addiu  $sp, $sp, 0x28

# move state 1: shoots one pollen, once; no way back to state 0
glabel WG_PollenPod_moveStateShoot
/* 0B44 */ lui    $gp, 0x0
/* 0B48 */ ori    $gp, $gp, 0x0
/* 0B4C */ nop
/* 0B50 */ addiu  $sp, $sp, -0x30
/* 0B54 */ sw     $s0, 0x18($sp)
/* 0B58 */ or     $s0, $a0, $zero
/* 0B5C */ sw     $ra, 0x24($sp)
/* 0B60 */ sw     $gp, 0x20($sp)
/* 0B64 */ sw     $s1, 0x1C($sp)
/* 0B68 */ sw     $a2, 0x38($sp)
/* 0B6C */ lw     $t6, 0xB8($s0)
/* 0B70 */ addiu  $t8, $zero, 0x1
/* 0B74 */ sw     $t6, 0x2C($sp)
/* 0B78 */ lw     $s1, 0x3F4($t6)
/* 0B7C */ sb     $t8, 0x341($a1)
/* 0B80 */ lbu    $t9, 0x5($s1)
/* 0B84 */ beqz   $t9, .LBD4
/* 0B88 */ nop
/* 0B8C */ lw     $at, GOT_ro($gp)
/* 0B90 */ sb     $zero, 0x5($s1)
/* 0B94 */ sb     $zero, 0x6($s1)
/* 0B98 */ lwc1   $f4, %lo(ro_0)($at)
/* 0B9C */ or     $a0, $s0, $zero
/* 0BA0 */ or     $a1, $zero, $zero
/* 0BA4 */ swc1   $f4, 0x0($s1)
/* 0BA8 */ lw     $t9, GOT_objSetAnim($gp)
/* 0BAC */ lui    $a2, 0x3F00
/* 0BB0 */ or     $a3, $zero, $zero
/* 0BB4 */ jalr   $t9
/* 0BB8 */ nop
/* 0BBC */ lw     $gp, 0x20($sp)
/* 0BC0 */ or     $a0, $s0, $zero
/* 0BC4 */ lw     $t9, GOT_objHitsOn($gp)
/* 0BC8 */ jalr   $t9
/* 0BCC */ nop
/* 0BD0 */ lw     $gp, 0x20($sp)
.LBD4:
/* 0BD4 */ lw     $t9, GOT_objSetAttack($gp)
/* 0BD8 */ or     $a0, $s0, $zero
/* 0BDC */ addiu  $a1, $zero, 0xA
/* 0BE0 */ addiu  $a2, $zero, 0x1
/* 0BE4 */ jalr   $t9
/* 0BE8 */ addiu  $a3, $zero, -0x1
/* 0BEC */ lw     $t1, 0x54($s0)
/* 0BF0 */ lw     $gp, 0x20($sp)
/* 0BF4 */ addiu  $t0, $zero, 0xA
/* 0BF8 */ sb     $t0, 0x5D($t1)
/* 0BFC */ lw     $t3, 0x54($s0)
/* 0C00 */ addiu  $t2, $zero, 0x1
/* 0C04 */ or     $a0, $s0, $zero
/* 0C08 */ sb     $t2, 0x5E($t3)
/* 0C0C */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 0C10 */ jalr   $t9
/* 0C14 */ nop
/* 0C18 */ lbu    $t4, 0x6($s1)
/* 0C1C */ lw     $gp, 0x20($sp)
/* 0C20 */ addiu  $t5, $zero, 0x1
/* 0C24 */ bnel   $t4, $zero, .LC4C
/* 0C28 */ or     $v0, $zero, $zero
/* 0C2C */ lw     $t9, GOT_text($gp)
/* 0C30 */ sb     $t5, 0x6($s1)
/* 0C34 */ lw     $a1, 0x2C($sp)
/* 0C38 */ addiu  $t9, $t9, %lo(WG_PollenPod_shootPollen)
/* 0C3C */ jalr   $t9
/* 0C40 */ or     $a0, $s0, $zero
/* 0C44 */ lw     $gp, 0x20($sp)
/* 0C48 */ or     $v0, $zero, $zero
.LC4C:
/* 0C4C */ lw     $ra, 0x24($sp)
/* 0C50 */ lw     $s0, 0x18($sp)
/* 0C54 */ lw     $s1, 0x1C($sp)
/* 0C58 */ jr     $ra
/* 0C5C */ addiu  $sp, $sp, 0x30

# move state 2: life 0; hits off, animation 0 to its end, then state 3
glabel WG_PollenPod_moveStateDie
/* 0C60 */ lui    $gp, 0x0
/* 0C64 */ ori    $gp, $gp, 0x0
/* 0C68 */ nop
/* 0C6C */ addiu  $sp, $sp, -0x28
/* 0C70 */ sw     $ra, 0x1C($sp)
/* 0C74 */ sw     $gp, 0x18($sp)
/* 0C78 */ sw     $a1, 0x2C($sp)
/* 0C7C */ sw     $a2, 0x30($sp)
/* 0C80 */ lw     $v0, 0xB8($a0)
/* 0C84 */ lw     $t6, 0x2C($sp)
/* 0C88 */ lw     $v1, 0x3F4($v0)
/* 0C8C */ sb     $zero, 0x341($t6)
/* 0C90 */ lbu    $t7, 0x5($v1)
/* 0C94 */ beql   $t7, $zero, .LCF0
/* 0C98 */ lw     $t8, 0x54($a0)
/* 0C9C */ lw     $at, GOT_ro($gp)
/* 0CA0 */ sb     $zero, 0x5($v1)
/* 0CA4 */ or     $a1, $zero, $zero
/* 0CA8 */ lwc1   $f4, %lo(ro_4)($at)
/* 0CAC */ lui    $a2, 0x3F00
/* 0CB0 */ or     $a3, $zero, $zero
/* 0CB4 */ swc1   $f4, 0x0($v1)
/* 0CB8 */ lw     $t9, GOT_objSetAnim($gp)
/* 0CBC */ sw     $a0, 0x28($sp)
/* 0CC0 */ sw     $v1, 0x20($sp)
/* 0CC4 */ jalr   $t9
/* 0CC8 */ nop
/* 0CCC */ lw     $gp, 0x18($sp)
/* 0CD0 */ lw     $a0, 0x28($sp)
/* 0CD4 */ lw     $t9, GOT_func_800267A4($gp)
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ lw     $gp, 0x18($sp)
/* 0CE4 */ lw     $v1, 0x20($sp)
/* 0CE8 */ lw     $a0, 0x28($sp)
/* 0CEC */ lw     $t8, 0x54($a0)
.LCF0:
/* 0CF0 */ lui    $at, 0x3F80
/* 0CF4 */ sb     $zero, 0x5E($t8)
/* 0CF8 */ lh     $t9, 0xA0($a0)
/* 0CFC */ bnel   $t9, $zero, .LD54
/* 0D00 */ or     $v0, $zero, $zero
/* 0D04 */ mtc1   $at, $f6
/* 0D08 */ lwc1   $f8, 0x98($a0)
/* 0D0C */ c.eq.s $f6, $f8
/* 0D10 */ nop
/* 0D14 */ bc1fl  .LD54
/* 0D18 */ or     $v0, $zero, $zero
/* 0D1C */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 0D20 */ sw     $v1, 0x20($sp)
/* 0D24 */ lw     $a1, 0x2C($sp)
/* 0D28 */ lw     $t0, 0x0($t0)
/* 0D2C */ addiu  $a2, $zero, 0x3
/* 0D30 */ lw     $t1, 0x0($t0)
/* 0D34 */ lw     $t9, 0x14($t1)  # gDLL_objfsa[4]
/* 0D38 */ jalr   $t9
/* 0D3C */ nop
/* 0D40 */ lw     $v1, 0x20($sp)
/* 0D44 */ lw     $gp, 0x18($sp)
/* 0D48 */ addiu  $t2, $zero, 0x1
/* 0D4C */ sb     $t2, 0x5($v1)
/* 0D50 */ or     $v0, $zero, $zero
.LD54:
/* 0D54 */ lw     $ra, 0x1C($sp)
/* 0D58 */ addiu  $sp, $sp, 0x28
/* 0D5C */ jr     $ra
/* 0D60 */ nop

# move state 3: message to all, item, particles, fades out and is deleted
glabel WG_PollenPod_moveStateDead
/* 0D64 */ lui    $gp, 0x0
/* 0D68 */ ori    $gp, $gp, 0x0
/* 0D6C */ nop
/* 0D70 */ addiu  $sp, $sp, -0x30
/* 0D74 */ sw     $s0, 0x1C($sp)
/* 0D78 */ or     $s0, $a0, $zero
/* 0D7C */ sw     $ra, 0x24($sp)
/* 0D80 */ sw     $gp, 0x20($sp)
/* 0D84 */ sw     $a1, 0x34($sp)
/* 0D88 */ sw     $a2, 0x38($sp)
/* 0D8C */ lw     $v1, 0xB8($s0)
/* 0D90 */ lw     $t6, 0x34($sp)
/* 0D94 */ or     $a0, $zero, $zero
/* 0D98 */ lw     $v0, 0x3F4($v1)
/* 0D9C */ sb     $zero, 0x341($t6)
/* 0DA0 */ addiu  $a1, $zero, 0x3
/* 0DA4 */ lbu    $t7, 0x5($v0)
/* 0DA8 */ or     $a2, $s0, $zero
/* 0DAC */ beql   $t7, $zero, .LE3C
/* 0DB0 */ lw     $t4, 0x54($s0)
/* 0DB4 */ sb     $zero, 0x5($v0)
/* 0DB8 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 0DBC */ sw     $v1, 0x2C($sp)
/* 0DC0 */ sw     $s0, 0x10($sp)
/* 0DC4 */ jalr   $t9
/* 0DC8 */ lui    $a3, 0xE
/* 0DCC */ lw     $gp, 0x20($sp)
/* 0DD0 */ lw     $t8, 0x2C($sp)
/* 0DD4 */ or     $a0, $s0, $zero
/* 0DD8 */ lw     $t9, GOT_gDLL_baddiecontrol($gp)
/* 0DDC */ addiu  $a2, $zero, -0x1
/* 0DE0 */ or     $a3, $zero, $zero
/* 0DE4 */ lw     $t9, 0x0($t9)
/* 0DE8 */ lh     $a1, 0x3E0($t8)
/* 0DEC */ lw     $t0, 0x0($t9)
/* 0DF0 */ lw     $t9, 0x4C($t0)  # gDLL_baddiecontrol[18]
/* 0DF4 */ jalr   $t9
/* 0DF8 */ nop
/* 0DFC */ lw     $gp, 0x20($sp)
/* 0E00 */ sw     $zero, 0x10($sp)
/* 0E04 */ or     $a0, $s0, $zero
/* 0E08 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 0E0C */ lw     $a1, 0x34($sp)
/* 0E10 */ addiu  $a2, $zero, 0x3C
/* 0E14 */ lw     $t1, 0x0($t1)
/* 0E18 */ addiu  $a3, $zero, 0xA
/* 0E1C */ lw     $t2, 0x0($t1)
/* 0E20 */ lw     $t9, 0x58($t2)  # gDLL_objfsa[21]
/* 0E24 */ jalr   $t9
/* 0E28 */ nop
/* 0E2C */ lw     $t3, 0x2C($sp)
/* 0E30 */ lw     $gp, 0x20($sp)
/* 0E34 */ sb     $zero, 0x3B4($t3)
/* 0E38 */ lw     $t4, 0x54($s0)
.LE3C:
/* 0E3C */ lw     $v1, GOT_D_8008C950($gp)
/* 0E40 */ sb     $zero, 0x5E($t4)
/* 0E44 */ lbu    $v1, 0x0($v1)
/* 0E48 */ lbu    $v0, 0x36($s0)
/* 0E4C */ sll    $t5, $v1, 1
/* 0E50 */ slt    $at, $v0, $t5
/* 0E54 */ bnez   $at, .LE64
/* 0E58 */ subu   $t6, $v0, $t5
/* 0E5C */ b      .LE68
/* 0E60 */ sb     $t6, 0x36($s0)
.LE64:
/* 0E64 */ sb     $zero, 0x36($s0)
.LE68:
/* 0E68 */ lbu    $t7, 0x36($s0)
/* 0E6C */ bnel   $t7, $zero, .LE8C
/* 0E70 */ or     $v0, $zero, $zero
/* 0E74 */ lw     $t9, GOT_objDelete($gp)
/* 0E78 */ or     $a0, $s0, $zero
/* 0E7C */ jalr   $t9
/* 0E80 */ nop
/* 0E84 */ lw     $gp, 0x20($sp)
/* 0E88 */ or     $v0, $zero, $zero
.LE8C:
/* 0E8C */ lw     $ra, 0x24($sp)
/* 0E90 */ lw     $s0, 0x1C($sp)
/* 0E94 */ addiu  $sp, $sp, 0x30
/* 0E98 */ jr     $ra
/* 0E9C */ nop

# only logic state: returns 0
glabel WG_PollenPod_stateEmpty
/* 0EA0 */ sw     $a0, 0x0($sp)
/* 0EA4 */ sw     $a1, 0x4($sp)
/* 0EA8 */ sw     $a2, 0x8($sp)
/* 0EAC */ or     $v0, $zero, $zero
/* 0EB0 */ jr     $ra
/* 0EB4 */ nop
/* 0EB8 */ nop
/* 0EBC */ nop

dll_rodata
ro_0:
    .word 0x3CA3D70A  # 0.02f
ro_4:
    .word 0x3C23D70A  # 0.01f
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
