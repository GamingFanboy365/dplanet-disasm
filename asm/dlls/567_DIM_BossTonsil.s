# DLL 567 (id 0x8166): DIM_BossTonsil (objects: DIM_BossTonsil)
# text 0x15A0, rodata 0x10, data 0x10, bss 0x40
.include "dll.inc"

dll_header 9, 1, 1
dll_ctor   DIM_BossTonsil_ctor
dll_dtor   DIM_BossTonsil_dtor
dll_export DIM_BossTonsil_setup  # 0
dll_export DIM_BossTonsil_control  # 1
dll_export DIM_BossTonsil_update  # 2
dll_export DIM_BossTonsil_print  # 3
dll_export DIM_BossTonsil_free  # 4
dll_export DIM_BossTonsil_getModelFlags  # 5
dll_export DIM_BossTonsil_getStateSize  # 6
dll_export DIM_BossTonsil_getState  # 7
dll_export DIM_BossTonsil_emptyExport8  # 8
dll_header_end

dll_got
got_import gDLL_baddiecontrol, 0x10
got_import gDLL_objfsa, 0x14
got_import bitTableGet, 0x18
got_import gDLL_animseq, 0x1C
got_import objGetPlayer, 0x20
got_import objSetNextColour, 0x24
got_import objDrawModel, 0x28
got_import objGetAttachPoint, 0x2C
got_import gDLL_partfx, 0x30
got_import shadowSetPosition, 0x34
got_import objFreeObjectType, 0x38
got_import objFreeObject, 0x3C
got_import gDLL_gameplay, 0x40
got_import envLightFxStart, 0x44
got_import gDLL_amsfx, 0x48
got_import D_8008C958, 0x4C
got_import bitTableSet, 0x50
got_import objGetHit, 0x54
got_import D_80092A70, 0x58
got_import D_80092A74, 0x5C
got_import objSendMessage, 0x60
got_import objSetAnim, 0x64
got_import camSetShake, 0x68
dll_gp_relocs
    .word DIM_BossTonsil_initStates
    .word DIM_BossTonsil_ctor
    .word DIM_BossTonsil_setup
    .word DIM_BossTonsil_control
    .word DIM_BossTonsil_update
    .word DIM_BossTonsil_print
    .word DIM_BossTonsil_free
    .word DIM_BossTonsil_seqCallback
    .word DIM_BossTonsil_fight
    .word DIM_BossTonsil_handleHit
    .word DIM_BossTonsil_stateIdle
    .word DIM_BossTonsil_stateHit
    .word DIM_BossTonsil_logicIdle
    .word DIM_BossTonsil_logicHit
dll_data_relocs
dll_got_end

dll_text

# fills the tables of 2 movement and 2 logic states
glabel DIM_BossTonsil_initStates
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ lw     $v1, GOT_bss($gp)
/* 0014 */ addiu  $v0, $v0, %lo(bss_0)
/* 0018 */ addiu  $v1, $v1, %lo(bss_8)
/* 001C */ lw     $t6, GOT_text($gp)
/* 0020 */ lw     $t7, GOT_text($gp)
/* 0024 */ lw     $t8, GOT_text($gp)
/* 0028 */ lw     $t9, GOT_text($gp)
/* 002C */ addiu  $t6, $t6, %lo(DIM_BossTonsil_stateIdle)
/* 0030 */ addiu  $t7, $t7, %lo(DIM_BossTonsil_stateHit)
/* 0034 */ addiu  $t8, $t8, %lo(DIM_BossTonsil_logicIdle)
/* 0038 */ addiu  $t9, $t9, %lo(DIM_BossTonsil_logicHit)
/* 003C */ sw     $t6, 0x0($v0)
/* 0040 */ sw     $t7, 0x4($v0)
/* 0044 */ sw     $t8, 0x0($v1)
/* 0048 */ sw     $t9, 0x4($v1)
/* 004C */ jr     $ra
/* 0050 */ nop

glabel DIM_BossTonsil_ctor
/* 0054 */ lui    $gp, 0x0
/* 0058 */ ori    $gp, $gp, 0x0
/* 005C */ nop
/* 0060 */ addiu  $sp, $sp, -0x20
/* 0064 */ sw     $ra, 0x1C($sp)
/* 0068 */ sw     $gp, 0x18($sp)
/* 006C */ sw     $a0, 0x20($sp)
/* 0070 */ lw     $t9, GOT_text($gp)
/* 0074 */ addiu  $t9, $t9, %lo(DIM_BossTonsil_initStates)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lw     $ra, 0x1C($sp)
/* 0088 */ addiu  $sp, $sp, 0x20
/* 008C */ jr     $ra
/* 0090 */ nop

glabel DIM_BossTonsil_dtor
/* 0094 */ sw     $a0, 0x0($sp)
/* 0098 */ jr     $ra
/* 009C */ nop

# export 0
glabel DIM_BossTonsil_setup
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x38
/* 00B0 */ sw     $s1, 0x2C($sp)
/* 00B4 */ or     $s1, $a0, $zero
/* 00B8 */ sw     $ra, 0x34($sp)
/* 00BC */ sw     $gp, 0x30($sp)
/* 00C0 */ sw     $s0, 0x28($sp)
/* 00C4 */ lw     $s0, 0xB8($s1)
/* 00C8 */ beqz   $a2, .LD4
/* 00CC */ addiu  $v0, $zero, 0x6
/* 00D0 */ addiu  $v0, $zero, 0x7
.LD4:
/* 00D4 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 00D8 */ lui    $at, 0x41A0
/* 00DC */ mtc1   $at, $f4
/* 00E0 */ lw     $t8, 0x0($t8)
/* 00E4 */ addiu  $t6, $zero, 0x2
/* 00E8 */ addiu  $t7, $zero, 0x102
/* 00EC */ sw     $t7, 0x14($sp)
/* 00F0 */ sw     $t6, 0x10($sp)
/* 00F4 */ sw     $v0, 0x18($sp)
/* 00F8 */ swc1   $f4, 0x1C($sp)
/* 00FC */ lw     $t9, 0x0($t8)
/* 0100 */ or     $a0, $s1, $zero
/* 0104 */ or     $a2, $s0, $zero
/* 0108 */ lw     $t9, 0x58($t9)  # gDLL_baddiecontrol[21]
/* 010C */ addiu  $a3, $zero, 0x2
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lw     $gp, 0x30($sp)
/* 011C */ or     $a0, $s1, $zero
/* 0120 */ or     $a1, $s0, $zero
/* 0124 */ lw     $t0, GOT_text($gp)
/* 0128 */ lw     $t1, GOT_gDLL_objfsa($gp)
/* 012C */ or     $a2, $zero, $zero
/* 0130 */ addiu  $t0, $t0, %lo(DIM_BossTonsil_seqCallback)
/* 0134 */ sw     $t0, 0xBC($s1)
/* 0138 */ lw     $t1, 0x0($t1)
/* 013C */ lw     $t2, 0x0($t1)
/* 0140 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $gp, 0x30($sp)
/* 0150 */ sh     $zero, 0x268($s0)
/* 0154 */ addiu  $a0, $zero, 0x20C
/* 0158 */ lw     $t9, GOT_bitTableGet($gp)
/* 015C */ jalr   $t9
/* 0160 */ nop
/* 0164 */ lw     $gp, 0x30($sp)
/* 0168 */ addiu  $t5, $zero, 0x7
/* 016C */ addiu  $t3, $zero, 0x3
/* 0170 */ lw     $a0, GOT_bss($gp)
/* 0174 */ addiu  $a0, $a0, %lo(bss_20)
/* 0178 */ sb     $v0, 0x0($a0)
/* 017C */ lb     $v1, 0x0($a0)
/* 0180 */ slti   $at, $v1, 0x3
/* 0184 */ beqz   $at, .L198
/* 0188 */ subu   $t6, $t5, $v1
/* 018C */ subu   $t4, $t3, $v1
/* 0190 */ b      .L19C
/* 0194 */ sb     $t4, 0x348($s0)
.L198:
/* 0198 */ sb     $t6, 0x348($s0)
.L19C:
/* 019C */ lw     $v0, 0x64($s1)
/* 01A0 */ lui    $at, 0x1
/* 01A4 */ mtc1   $zero, $f0
/* 01A8 */ lw     $t7, 0x30($v0)
/* 01AC */ or     $t8, $t7, $at
/* 01B0 */ sw     $t8, 0x30($v0)
/* 01B4 */ lw     $v0, 0x64($s1)
/* 01B8 */ addiu  $at, $zero, -0x9
/* 01BC */ lw     $t0, 0x30($v0)
/* 01C0 */ and    $t1, $t0, $at
/* 01C4 */ lw     $at, GOT_bss($gp)
/* 01C8 */ sw     $t1, 0x30($v0)
/* 01CC */ lw     $ra, 0x34($sp)
/* 01D0 */ swc1   $f0, %lo(bss_10)($at)
/* 01D4 */ lw     $at, GOT_bss($gp)
/* 01D8 */ swc1   $f0, %lo(bss_14)($at)
/* 01DC */ lw     $at, GOT_bss($gp)
/* 01E0 */ swc1   $f0, %lo(bss_1C)($at)
/* 01E4 */ lui    $at, 0x41F0
/* 01E8 */ mtc1   $at, $f6
/* 01EC */ lw     $at, GOT_bss($gp)
/* 01F0 */ swc1   $f6, %lo(bss_18)($at)
/* 01F4 */ lw     $s0, 0x28($sp)
/* 01F8 */ lw     $s1, 0x2C($sp)
/* 01FC */ jr     $ra
/* 0200 */ addiu  $sp, $sp, 0x38

# export 1
glabel DIM_BossTonsil_control
/* 0204 */ lui    $gp, 0x0
/* 0208 */ ori    $gp, $gp, 0x0
/* 020C */ nop
/* 0210 */ addiu  $sp, $sp, -0x40
/* 0214 */ sw     $s1, 0x34($sp)
/* 0218 */ or     $s1, $a0, $zero
/* 021C */ sw     $ra, 0x3C($sp)
/* 0220 */ sw     $gp, 0x38($sp)
/* 0224 */ sw     $s0, 0x30($sp)
/* 0228 */ lw     $t6, 0xDC($s1)
/* 022C */ lw     $s0, 0xB8($s1)
/* 0230 */ lw     $v0, 0x4C($s1)
/* 0234 */ bnel   $t6, $zero, .L36C
/* 0238 */ lw     $ra, 0x3C($sp)
/* 023C */ lw     $t7, 0xE0($s1)
/* 0240 */ bnel   $t7, $zero, .L298
/* 0244 */ lhu    $t1, 0x3B2($s0)
/* 0248 */ lwc1   $f4, 0x8($v0)
/* 024C */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0250 */ or     $a1, $s1, $zero
/* 0254 */ swc1   $f4, 0xC($s1)
/* 0258 */ lwc1   $f6, 0xC($v0)
/* 025C */ addiu  $a2, $zero, -0x1
/* 0260 */ swc1   $f6, 0x10($s1)
/* 0264 */ lwc1   $f8, 0x10($v0)
/* 0268 */ swc1   $f8, 0x14($s1)
/* 026C */ lw     $t8, 0x0($t8)
/* 0270 */ lb     $a0, 0x2E($v0)
/* 0274 */ lw     $t9, 0x0($t8)
/* 0278 */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x38($sp)
/* 0288 */ addiu  $t0, $zero, 0x1
/* 028C */ b      .L368
/* 0290 */ sw     $t0, 0xE0($s1)
/* 0294 */ lhu    $t1, 0x3B2($s0)
.L298:
/* 0298 */ lui    $at, 0x4443
/* 029C */ addiu  $t3, $s0, 0x3B4
/* 02A0 */ andi   $t2, $t1, 0x2
/* 02A4 */ beqz   $t2, .L308
/* 02A8 */ nop
/* 02AC */ mtc1   $at, $f10
/* 02B0 */ lw     $at, GOT_bss($gp)
/* 02B4 */ lw     $t5, GOT_gDLL_baddiecontrol($gp)
/* 02B8 */ addiu  $t4, $zero, 0x1
/* 02BC */ swc1   $f10, %lo(bss_10)($at)
/* 02C0 */ lh     $a3, 0x39E($s0)
/* 02C4 */ lw     $t5, 0x0($t5)
/* 02C8 */ sw     $t4, 0x20($sp)
/* 02CC */ sw     $zero, 0x1C($sp)
/* 02D0 */ sw     $zero, 0x18($sp)
/* 02D4 */ sw     $zero, 0x14($sp)
/* 02D8 */ sw     $t3, 0x10($sp)
/* 02DC */ lw     $t6, 0x0($t5)
/* 02E0 */ or     $a0, $s1, $zero
/* 02E4 */ or     $a1, $s0, $zero
/* 02E8 */ lw     $t9, 0x28($t6)  # gDLL_baddiecontrol[9]
/* 02EC */ addiu  $a2, $s0, 0x34C
/* 02F0 */ jalr   $t9
/* 02F4 */ nop
/* 02F8 */ lhu    $t7, 0x3B2($s0)
/* 02FC */ lw     $gp, 0x38($sp)
/* 0300 */ andi   $t8, $t7, 0xFFFD
/* 0304 */ sh     $t8, 0x3B2($s0)
.L308:
/* 0308 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 030C */ or     $a0, $s1, $zero
/* 0310 */ or     $a1, $s0, $zero
/* 0314 */ lw     $t0, 0x0($t0)
/* 0318 */ addiu  $a2, $zero, 0x1
/* 031C */ lw     $t1, 0x0($t0)
/* 0320 */ lw     $t9, 0x30($t1)  # gDLL_baddiecontrol[11]
/* 0324 */ jalr   $t9
/* 0328 */ nop
/* 032C */ beqz   $v0, .L368
/* 0330 */ lw     $gp, 0x38($sp)
/* 0334 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0338 */ jalr   $t9
/* 033C */ nop
/* 0340 */ lw     $gp, 0x38($sp)
/* 0344 */ sw     $v0, 0x2C8($s0)
/* 0348 */ or     $a0, $s1, $zero
/* 034C */ lw     $t9, GOT_text($gp)
/* 0350 */ or     $a1, $zero, $zero
/* 0354 */ or     $a2, $s0, $zero
/* 0358 */ addiu  $t9, $t9, %lo(DIM_BossTonsil_fight)
/* 035C */ jalr   $t9
/* 0360 */ or     $a3, $s0, $zero
/* 0364 */ lw     $gp, 0x38($sp)
.L368:
/* 0368 */ lw     $ra, 0x3C($sp)
.L36C:
/* 036C */ lw     $s0, 0x30($sp)
/* 0370 */ lw     $s1, 0x34($sp)
/* 0374 */ jr     $ra
/* 0378 */ addiu  $sp, $sp, 0x40

# export 2
glabel DIM_BossTonsil_update
/* 037C */ lui    $gp, 0x0
/* 0380 */ ori    $gp, $gp, 0x0
/* 0384 */ nop
/* 0388 */ addiu  $sp, $sp, -0x20
/* 038C */ sw     $ra, 0x1C($sp)
/* 0390 */ sw     $gp, 0x18($sp)
/* 0394 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 0398 */ lw     $a2, GOT_bss($gp)
/* 039C */ lw     $a1, 0xB8($a0)
/* 03A0 */ lw     $t6, 0x0($t6)
/* 03A4 */ addiu  $a2, $a2, %lo(bss_0)
/* 03A8 */ lw     $t7, 0x0($t6)
/* 03AC */ lw     $t9, 0xC($t7)  # gDLL_objfsa[2]
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x18($sp)
/* 03BC */ lw     $ra, 0x1C($sp)
/* 03C0 */ addiu  $sp, $sp, 0x20
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# export 3
glabel DIM_BossTonsil_print
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x48
/* 03DC */ sw     $s0, 0x1C($sp)
/* 03E0 */ or     $s0, $a0, $zero
/* 03E4 */ sw     $ra, 0x24($sp)
/* 03E8 */ sw     $gp, 0x20($sp)
/* 03EC */ sw     $a1, 0x4C($sp)
/* 03F0 */ sw     $a2, 0x50($sp)
/* 03F4 */ sw     $a3, 0x54($sp)
/* 03F8 */ lb     $t6, 0x5F($sp)
/* 03FC */ lw     $v0, 0xB8($s0)
/* 0400 */ beql   $t6, $zero, .L5F4
/* 0404 */ lw     $ra, 0x24($sp)
/* 0408 */ lw     $t7, 0xDC($s0)
/* 040C */ bnel   $t7, $zero, .L5F4
/* 0410 */ lw     $ra, 0x24($sp)
/* 0414 */ lw     $t9, 0x64($s0)
/* 0418 */ addiu  $t8, $zero, 0x20
/* 041C */ mtc1   $zero, $f4
/* 0420 */ sh     $t8, 0x36($t9)
/* 0424 */ lwc1   $f0, 0x3E8($v0)
/* 0428 */ addiu  $a3, $zero, 0x1
/* 042C */ c.eq.s $f4, $f0
/* 0430 */ nop
/* 0434 */ bc1t   .L4D8
/* 0438 */ nop
/* 043C */ cfc1   $t0, $31
/* 0440 */ ctc1   $a3, $31
/* 0444 */ addiu  $a0, $zero, 0xC8
/* 0448 */ or     $a1, $zero, $zero
/* 044C */ cvt.w.s $f6, $f0
/* 0450 */ or     $a2, $zero, $zero
/* 0454 */ lui    $at, 0x4F00
/* 0458 */ cfc1   $a3, $31
/* 045C */ nop
/* 0460 */ andi   $a3, $a3, 0x78
/* 0464 */ beql   $a3, $zero, .L4B4
/* 0468 */ mfc1   $a3, $f6
/* 046C */ mtc1   $at, $f6
/* 0470 */ addiu  $a3, $zero, 0x1
/* 0474 */ sub.s  $f6, $f0, $f6
/* 0478 */ ctc1   $a3, $31
/* 047C */ nop
/* 0480 */ cvt.w.s $f6, $f6
/* 0484 */ cfc1   $a3, $31
/* 0488 */ nop
/* 048C */ andi   $a3, $a3, 0x78
/* 0490 */ bnez   $a3, .L4A8
/* 0494 */ nop
/* 0498 */ mfc1   $a3, $f6
/* 049C */ lui    $at, 0x8000
/* 04A0 */ b      .L4C0
/* 04A4 */ or     $a3, $a3, $at
.L4A8:
/* 04A8 */ b      .L4C0
/* 04AC */ addiu  $a3, $zero, -0x1
/* 04B0 */ mfc1   $a3, $f6
.L4B4:
/* 04B4 */ nop
/* 04B8 */ bltz   $a3, .L4A8
/* 04BC */ nop
.L4C0:
/* 04C0 */ lw     $t9, GOT_objSetNextColour($gp)
/* 04C4 */ ctc1   $t0, $31
/* 04C8 */ andi   $t1, $a3, 0xFF
/* 04CC */ jalr   $t9
/* 04D0 */ or     $a3, $t1, $zero
/* 04D4 */ lw     $gp, 0x20($sp)
.L4D8:
/* 04D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04DC */ lui    $at, 0x3F80
/* 04E0 */ mtc1   $at, $f8
/* 04E4 */ lw     $t2, 0x58($sp)
/* 04E8 */ or     $a0, $s0, $zero
/* 04EC */ lw     $a1, 0x4C($sp)
/* 04F0 */ lw     $a2, 0x50($sp)
/* 04F4 */ lw     $a3, 0x54($sp)
/* 04F8 */ sw     $t2, 0x10($sp)
/* 04FC */ jalr   $t9
/* 0500 */ swc1   $f8, 0x14($sp)
/* 0504 */ lw     $gp, 0x20($sp)
/* 0508 */ addiu  $t3, $sp, 0x40
/* 050C */ sw     $t3, 0x10($sp)
/* 0510 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0514 */ or     $a0, $s0, $zero
/* 0518 */ addiu  $a1, $zero, 0x1
/* 051C */ addiu  $a2, $sp, 0x38
/* 0520 */ addiu  $a3, $sp, 0x3C
/* 0524 */ jalr   $t9
/* 0528 */ sw     $zero, 0x14($sp)
/* 052C */ lw     $gp, 0x20($sp)
/* 0530 */ addiu  $t4, $zero, -0x1
/* 0534 */ sw     $t4, 0x10($sp)
/* 0538 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 053C */ sw     $zero, 0x14($sp)
/* 0540 */ lui    $a3, 0x20
/* 0544 */ lw     $t5, 0x0($t5)
/* 0548 */ ori    $a3, $a3, 0x1
/* 054C */ or     $a0, $s0, $zero
/* 0550 */ lw     $t6, 0x0($t5)
/* 0554 */ addiu  $a1, $zero, 0x4BD
/* 0558 */ addiu  $a2, $sp, 0x2C
/* 055C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0560 */ jalr   $t9
/* 0564 */ nop
/* 0568 */ lw     $gp, 0x20($sp)
/* 056C */ addiu  $t7, $sp, 0x40
/* 0570 */ sw     $t7, 0x10($sp)
/* 0574 */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0578 */ or     $a0, $s0, $zero
/* 057C */ or     $a1, $zero, $zero
/* 0580 */ addiu  $a2, $sp, 0x38
/* 0584 */ addiu  $a3, $sp, 0x3C
/* 0588 */ jalr   $t9
/* 058C */ sw     $zero, 0x14($sp)
/* 0590 */ lw     $gp, 0x20($sp)
/* 0594 */ or     $a0, $s0, $zero
/* 0598 */ lw     $a1, 0x38($sp)
/* 059C */ lw     $t9, GOT_shadowSetPosition($gp)
/* 05A0 */ lw     $a2, 0x3C($sp)
/* 05A4 */ lw     $a3, 0x40($sp)
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x20($sp)
/* 05B4 */ addiu  $t8, $zero, -0x1
/* 05B8 */ sw     $t8, 0x10($sp)
/* 05BC */ lw     $t0, GOT_gDLL_partfx($gp)
/* 05C0 */ sw     $zero, 0x14($sp)
/* 05C4 */ lui    $a3, 0x20
/* 05C8 */ lw     $t0, 0x0($t0)
/* 05CC */ ori    $a3, $a3, 0x1
/* 05D0 */ or     $a0, $s0, $zero
/* 05D4 */ lw     $t1, 0x0($t0)
/* 05D8 */ addiu  $a1, $zero, 0x4BD
/* 05DC */ addiu  $a2, $sp, 0x2C
/* 05E0 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x20($sp)
/* 05F0 */ lw     $ra, 0x24($sp)
.L5F4:
/* 05F4 */ lw     $s0, 0x1C($sp)
/* 05F8 */ addiu  $sp, $sp, 0x48
/* 05FC */ jr     $ra
/* 0600 */ nop

# export 4
glabel DIM_BossTonsil_free
/* 0604 */ lui    $gp, 0x0
/* 0608 */ ori    $gp, $gp, 0x0
/* 060C */ nop
/* 0610 */ addiu  $sp, $sp, -0x28
/* 0614 */ sw     $ra, 0x1C($sp)
/* 0618 */ sw     $gp, 0x18($sp)
/* 061C */ sw     $a1, 0x2C($sp)
/* 0620 */ or     $a3, $a0, $zero
/* 0624 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0628 */ lw     $t6, 0xB8($a3)
/* 062C */ sw     $a3, 0x28($sp)
/* 0630 */ or     $a0, $a3, $zero
/* 0634 */ addiu  $a1, $zero, 0x4
/* 0638 */ jalr   $t9
/* 063C */ sw     $t6, 0x24($sp)
/* 0640 */ lw     $a3, 0x28($sp)
/* 0644 */ lw     $gp, 0x18($sp)
/* 0648 */ lw     $a0, 0xC8($a3)
/* 064C */ beqz   $a0, .L670
/* 0650 */ nop
/* 0654 */ lw     $t9, GOT_objFreeObject($gp)
/* 0658 */ sw     $a3, 0x28($sp)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lw     $a3, 0x28($sp)
/* 0668 */ lw     $gp, 0x18($sp)
/* 066C */ sw     $zero, 0xC8($a3)
.L670:
/* 0670 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0674 */ or     $a0, $a3, $zero
/* 0678 */ lw     $a1, 0x24($sp)
/* 067C */ lw     $t7, 0x0($t7)
/* 0680 */ addiu  $a2, $zero, 0x1
/* 0684 */ lw     $t8, 0x0($t7)
/* 0688 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 068C */ jalr   $t9
/* 0690 */ nop
/* 0694 */ lw     $gp, 0x18($sp)
/* 0698 */ lw     $ra, 0x1C($sp)
/* 069C */ addiu  $sp, $sp, 0x28
/* 06A0 */ jr     $ra
/* 06A4 */ nop

# export 5
glabel DIM_BossTonsil_getModelFlags
/* 06A8 */ sw     $a0, 0x0($sp)
/* 06AC */ addiu  $v0, $zero, 0x4B
/* 06B0 */ jr     $ra
/* 06B4 */ nop

# export 6
glabel DIM_BossTonsil_getStateSize
/* 06B8 */ sw     $a0, 0x0($sp)
/* 06BC */ sw     $a1, 0x4($sp)
/* 06C0 */ addiu  $v0, $zero, 0x3FC
/* 06C4 */ jr     $ra
/* 06C8 */ nop

# export 7; returns the movement state number
# export 7
glabel DIM_BossTonsil_getState
/* 06CC */ lw     $v1, 0xB8($a0)
/* 06D0 */ lh     $v0, 0x26C($v1)
/* 06D4 */ jr     $ra
/* 06D8 */ nop

# does nothing
# export 8
glabel DIM_BossTonsil_emptyExport8
/* 06DC */ sw     $a0, 0x0($sp)
/* 06E0 */ sw     $a1, 0x4($sp)
/* 06E4 */ jr     $ra
/* 06E8 */ nop

# sequence callback; events set light effects and group 0x1C/1, beats the heart sound
glabel DIM_BossTonsil_seqCallback
/* 06EC */ lui    $gp, 0x0
/* 06F0 */ ori    $gp, $gp, 0x0
/* 06F4 */ nop
/* 06F8 */ addiu  $sp, $sp, -0x48
/* 06FC */ sw     $s3, 0x30($sp)
/* 0700 */ sw     $s1, 0x28($sp)
/* 0704 */ or     $s1, $a2, $zero
/* 0708 */ or     $s3, $a0, $zero
/* 070C */ sw     $ra, 0x3C($sp)
/* 0710 */ sw     $gp, 0x38($sp)
/* 0714 */ sw     $s4, 0x34($sp)
/* 0718 */ sw     $s2, 0x2C($sp)
/* 071C */ sw     $s0, 0x24($sp)
/* 0720 */ sw     $a1, 0x4C($sp)
/* 0724 */ sw     $a3, 0x54($sp)
/* 0728 */ lw     $t6, 0x4C($s3)
/* 072C */ lw     $s4, 0xB8($s3)
/* 0730 */ sw     $t6, 0x40($sp)
/* 0734 */ lw     $t7, 0xDC($s3)
/* 0738 */ beql   $t7, $zero, .L74C
/* 073C */ lbu    $a0, 0x98($s1)
/* 0740 */ b      .LAC4
/* 0744 */ or     $v0, $zero, $zero
/* 0748 */ lbu    $a0, 0x98($s1)
.L74C:
/* 074C */ or     $s0, $s1, $zero
/* 0750 */ blez   $a0, .L864
/* 0754 */ nop
/* 0758 */ lw     $s2, GOT_gDLL_gameplay($gp)
/* 075C */ lbu    $v0, 0x8E($s0)
.L760:
/* 0760 */ addiu  $at, $zero, 0x1
/* 0764 */ beq    $v0, $at, .L784
/* 0768 */ addiu  $at, $zero, 0x2
/* 076C */ beq    $v0, $at, .L7F8
/* 0770 */ addiu  $at, $zero, 0x3
/* 0774 */ beql   $v0, $at, .L82C
/* 0778 */ lw     $t0, 0x0($s2)
/* 077C */ b      .L854
/* 0780 */ addu   $v1, $a0, $s1
.L784:
/* 0784 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0788 */ jalr   $t9
/* 078C */ nop
/* 0790 */ lw     $gp, 0x38($sp)
/* 0794 */ or     $a0, $s3, $zero
/* 0798 */ or     $a1, $v0, $zero
/* 079C */ lw     $t9, GOT_envLightFxStart($gp)
/* 07A0 */ addiu  $a2, $zero, 0xF2
/* 07A4 */ or     $a3, $zero, $zero
/* 07A8 */ sw     $zero, 0x10($sp)
/* 07AC */ jalr   $t9
/* 07B0 */ sw     $zero, 0x14($sp)
/* 07B4 */ lw     $gp, 0x38($sp)
/* 07B8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x38($sp)
/* 07C8 */ or     $a0, $s3, $zero
/* 07CC */ or     $a1, $v0, $zero
/* 07D0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 07D4 */ addiu  $a2, $zero, 0x126
/* 07D8 */ or     $a3, $zero, $zero
/* 07DC */ sw     $zero, 0x10($sp)
/* 07E0 */ jalr   $t9
/* 07E4 */ sw     $zero, 0x14($sp)
/* 07E8 */ lbu    $a0, 0x98($s1)
/* 07EC */ lw     $gp, 0x38($sp)
/* 07F0 */ b      .L854
/* 07F4 */ addu   $v1, $a0, $s1
.L7F8:
/* 07F8 */ lw     $t8, 0x0($s2)
/* 07FC */ addiu  $a0, $zero, 0x1C
/* 0800 */ addiu  $a1, $zero, 0x1
/* 0804 */ lw     $t9, 0x0($t8)
/* 0808 */ addiu  $a2, $zero, 0x1
/* 080C */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ lbu    $a0, 0x98($s1)
/* 081C */ lw     $gp, 0x38($sp)
/* 0820 */ b      .L854
/* 0824 */ addu   $v1, $a0, $s1
/* 0828 */ lw     $t0, 0x0($s2)
.L82C:
/* 082C */ addiu  $a0, $zero, 0x1C
/* 0830 */ addiu  $a1, $zero, 0x1
/* 0834 */ lw     $t1, 0x0($t0)
/* 0838 */ or     $a2, $zero, $zero
/* 083C */ lw     $t9, 0x50($t1)  # gDLL_gameplay[19]
/* 0840 */ jalr   $t9
/* 0844 */ nop
/* 0848 */ lbu    $a0, 0x98($s1)
/* 084C */ lw     $gp, 0x38($sp)
/* 0850 */ addu   $v1, $a0, $s1
.L854:
/* 0854 */ addiu  $s0, $s0, 0x1
/* 0858 */ sltu   $at, $s0, $v1
/* 085C */ bnel   $at, $zero, .L760
/* 0860 */ lbu    $v0, 0x8E($s0)
.L864:
/* 0864 */ lw     $s0, GOT_bss($gp)
/* 0868 */ lw     $s2, GOT_bss($gp)
/* 086C */ addiu  $s0, $s0, %lo(bss_18)
/* 0870 */ addiu  $s2, $s2, %lo(bss_14)
/* 0874 */ lwc1   $f0, 0x0($s2)
/* 0878 */ lwc1   $f4, 0x0($s0)
/* 087C */ c.le.s $f4, $f0
/* 0880 */ nop
/* 0884 */ bc1f   .L8DC
/* 0888 */ nop
/* 088C */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0890 */ sw     $zero, 0x10($sp)
/* 0894 */ sw     $zero, 0x14($sp)
/* 0898 */ lw     $t2, 0x0($t2)
/* 089C */ sw     $zero, 0x18($sp)
/* 08A0 */ or     $a0, $s3, $zero
/* 08A4 */ lw     $t3, 0x0($t2)
/* 08A8 */ addiu  $a1, $zero, 0x3F7
/* 08AC */ addiu  $a2, $zero, 0x7F
/* 08B0 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 08B4 */ or     $a3, $zero, $zero
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ lui    $at, 0x42C8
/* 08C4 */ mtc1   $at, $f8
/* 08C8 */ lwc1   $f6, 0x0($s0)
/* 08CC */ lw     $gp, 0x38($sp)
/* 08D0 */ lwc1   $f0, 0x0($s2)
/* 08D4 */ add.s  $f10, $f6, $f8
/* 08D8 */ swc1   $f10, 0x0($s0)
.L8DC:
/* 08DC */ lw     $at, GOT_D_8008C958($gp)
/* 08E0 */ addiu  $s0, $zero, -0x1
/* 08E4 */ lwc1   $f16, 0x0($at)
/* 08E8 */ add.s  $f18, $f0, $f16
/* 08EC */ swc1   $f18, 0x0($s2)
/* 08F0 */ lh     $v0, 0xB4($s3)
/* 08F4 */ beq    $s0, $v0, .LAA4
/* 08F8 */ nop
/* 08FC */ lw     $s2, GOT_gDLL_baddiecontrol($gp)
/* 0900 */ or     $a0, $s3, $zero
/* 0904 */ or     $a1, $s4, $zero
/* 0908 */ lw     $t4, 0x0($s2)
/* 090C */ addiu  $a2, $zero, 0x1
/* 0910 */ lw     $t5, 0x0($t4)
/* 0914 */ lw     $t9, 0x30($t5)  # gDLL_baddiecontrol[11]
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ bnez   $v0, .L930
/* 0924 */ lw     $gp, 0x38($sp)
/* 0928 */ b      .LAC4
/* 092C */ addiu  $v0, $zero, 0x1
.L930:
/* 0930 */ lh     $a0, 0x3A0($s4)
/* 0934 */ beql   $s0, $a0, .L980
/* 0938 */ lbu    $v0, 0x3B4($s4)
/* 093C */ lw     $t9, GOT_bitTableGet($gp)
/* 0940 */ jalr   $t9
/* 0944 */ nop
/* 0948 */ beqz   $v0, .L97C
/* 094C */ lw     $gp, 0x38($sp)
/* 0950 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0954 */ lw     $t6, 0x40($sp)
/* 0958 */ or     $a0, $s1, $zero
/* 095C */ lw     $t7, 0x0($t7)
/* 0960 */ lh     $a1, 0x2C($t6)
/* 0964 */ lw     $t8, 0x0($t7)
/* 0968 */ lw     $t9, 0x58($t8)  # gDLL_animseq[21]
/* 096C */ jalr   $t9
/* 0970 */ nop
/* 0974 */ lw     $gp, 0x38($sp)
/* 0978 */ sh     $s0, 0x3A0($s4)
.L97C:
/* 097C */ lbu    $v0, 0x3B4($s4)
.L980:
/* 0980 */ addiu  $at, $zero, 0x1
/* 0984 */ beql   $v0, $zero, .LA94
/* 0988 */ sh     $s0, 0x7A($s1)
/* 098C */ beq    $v0, $at, .LA24
/* 0990 */ addiu  $at, $zero, 0x2
/* 0994 */ bne    $v0, $at, .LA90
/* 0998 */ or     $a0, $s3, $zero
/* 099C */ lw     $t9, GOT_text($gp)
/* 09A0 */ sh     $zero, 0x7A($s1)
/* 09A4 */ or     $a1, $s1, $zero
/* 09A8 */ addiu  $t9, $t9, %lo(DIM_BossTonsil_fight)
/* 09AC */ or     $a2, $s4, $zero
/* 09B0 */ jalr   $t9
/* 09B4 */ or     $a3, $s4, $zero
/* 09B8 */ lbu    $t0, 0x3B4($s4)
/* 09BC */ addiu  $at, $zero, 0x1
/* 09C0 */ lw     $gp, 0x38($sp)
/* 09C4 */ bne    $t0, $at, .LA1C
/* 09C8 */ nop
/* 09CC */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 09D0 */ lw     $t1, GOT_bss($gp)
/* 09D4 */ lw     $t2, GOT_bss($gp)
/* 09D8 */ sh     $zero, 0x268($s4)
/* 09DC */ lw     $t3, 0x0($t3)
/* 09E0 */ addiu  $t1, $t1, %lo(bss_0)
/* 09E4 */ addiu  $t2, $t2, %lo(bss_8)
/* 09E8 */ sw     $t2, 0x14($sp)
/* 09EC */ sw     $t1, 0x10($sp)
/* 09F0 */ lw     $t4, 0x0($t3)
/* 09F4 */ lui    $at, 0x3F80
/* 09F8 */ mtc1   $at, $f0
/* 09FC */ lw     $t9, 0x8($t4)  # gDLL_objfsa[1]
/* 0A00 */ or     $a0, $s3, $zero
/* 0A04 */ mfc1   $a2, $f0
/* 0A08 */ mfc1   $a3, $f0
/* 0A0C */ jalr   $t9
/* 0A10 */ or     $a1, $s4, $zero
/* 0A14 */ lw     $gp, 0x38($sp)
/* 0A18 */ sb     $zero, 0x62($s1)
.LA1C:
/* 0A1C */ b      .LAA4
/* 0A20 */ lh     $v0, 0xB4($s3)
.LA24:
/* 0A24 */ lw     $t5, GOT_bss($gp)
/* 0A28 */ lw     $t6, 0x0($s2)
/* 0A2C */ sw     $zero, 0x14($sp)
/* 0A30 */ addiu  $t5, $t5, %lo(bss_8)
/* 0A34 */ sw     $t5, 0x10($sp)
/* 0A38 */ lw     $t7, 0x0($t6)
/* 0A3C */ lw     $a3, GOT_bss($gp)
/* 0A40 */ or     $a0, $s3, $zero
/* 0A44 */ lw     $t9, 0x34($t7)  # gDLL_baddiecontrol[12]
/* 0A48 */ or     $a1, $s1, $zero
/* 0A4C */ or     $a2, $s4, $zero
/* 0A50 */ jalr   $t9
/* 0A54 */ addiu  $a3, $a3, %lo(bss_0)
/* 0A58 */ beqz   $v0, .LA88
/* 0A5C */ lw     $gp, 0x38($sp)
/* 0A60 */ lw     $t8, 0x0($s2)
/* 0A64 */ or     $a0, $s3, $zero
/* 0A68 */ or     $a1, $s4, $zero
/* 0A6C */ lw     $t0, 0x0($t8)
/* 0A70 */ addiu  $a2, $zero, 0x0
/* 0A74 */ addiu  $a3, $zero, 0x1
/* 0A78 */ lw     $t9, 0x2C($t0)  # gDLL_baddiecontrol[10]
/* 0A7C */ jalr   $t9
/* 0A80 */ nop
/* 0A84 */ lw     $gp, 0x38($sp)
.LA88:
/* 0A88 */ b      .LAA4
/* 0A8C */ lh     $v0, 0xB4($s3)
.LA90:
/* 0A90 */ sh     $s0, 0x7A($s1)
.LA94:
/* 0A94 */ lh     $t1, 0x7A($s1)
/* 0A98 */ andi   $t2, $t1, 0xFFBF
/* 0A9C */ sh     $t2, 0x7A($s1)
/* 0AA0 */ lh     $v0, 0xB4($s3)
.LAA4:
/* 0AA4 */ bnel   $s0, $v0, .LAC4
/* 0AA8 */ or     $v0, $zero, $zero
/* 0AAC */ lhu    $t3, 0x3B2($s4)
/* 0AB0 */ or     $v0, $zero, $zero
/* 0AB4 */ ori    $t4, $t3, 0x2
/* 0AB8 */ b      .LAC4
/* 0ABC */ sh     $t4, 0x3B2($s4)
/* 0AC0 */ or     $v0, $zero, $zero
.LAC4:
/* 0AC4 */ lw     $ra, 0x3C($sp)
/* 0AC8 */ lw     $s0, 0x24($sp)
/* 0ACC */ lw     $s1, 0x28($sp)
/* 0AD0 */ lw     $s2, 0x2C($sp)
/* 0AD4 */ lw     $s3, 0x30($sp)
/* 0AD8 */ lw     $s4, 0x34($sp)
/* 0ADC */ jr     $ra
/* 0AE0 */ addiu  $sp, $sp, 0x48

# per frame: timers, beat sound, hits, and both state machines
glabel DIM_BossTonsil_fight
/* 0AE4 */ lui    $gp, 0x0
/* 0AE8 */ ori    $gp, $gp, 0x0
/* 0AEC */ nop
/* 0AF0 */ addiu  $sp, $sp, -0x38
/* 0AF4 */ sw     $s0, 0x24($sp)
/* 0AF8 */ or     $s0, $a0, $zero
/* 0AFC */ sw     $ra, 0x2C($sp)
/* 0B00 */ sw     $gp, 0x28($sp)
/* 0B04 */ sw     $a1, 0x3C($sp)
/* 0B08 */ sw     $a2, 0x40($sp)
/* 0B0C */ sw     $a3, 0x44($sp)
/* 0B10 */ lw     $v0, 0x54($s0)
/* 0B14 */ lw     $t0, GOT_gDLL_baddiecontrol($gp)
/* 0B18 */ addiu  $t8, $zero, 0x1
/* 0B1C */ lh     $t6, 0x58($v0)
/* 0B20 */ or     $a0, $s0, $zero
/* 0B24 */ addiu  $a2, $zero, 0x0
/* 0B28 */ ori    $t7, $t6, 0x1
/* 0B2C */ sh     $t7, 0x58($v0)
/* 0B30 */ lw     $a1, 0x44($sp)
/* 0B34 */ addiu  $a3, $zero, 0x1
/* 0B38 */ sb     $t8, 0x25B($a1)
/* 0B3C */ lw     $t0, 0x0($t0)
/* 0B40 */ lw     $t1, 0x0($t0)
/* 0B44 */ lw     $t9, 0x2C($t1)  # gDLL_baddiecontrol[10]
/* 0B48 */ jalr   $t9
/* 0B4C */ nop
/* 0B50 */ lw     $gp, 0x28($sp)
/* 0B54 */ lw     $v0, 0x40($sp)
/* 0B58 */ or     $a0, $s0, $zero
/* 0B5C */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0B60 */ lh     $a3, 0x39E($v0)
/* 0B64 */ addiu  $t2, $v0, 0x3B4
/* 0B68 */ lw     $t3, 0x0($t3)
/* 0B6C */ sw     $t2, 0x10($sp)
/* 0B70 */ sw     $zero, 0x1C($sp)
/* 0B74 */ sw     $zero, 0x18($sp)
/* 0B78 */ sw     $zero, 0x14($sp)
/* 0B7C */ lw     $t4, 0x0($t3)
/* 0B80 */ lw     $a1, 0x44($sp)
/* 0B84 */ addiu  $a2, $v0, 0x34C
/* 0B88 */ lw     $t9, 0x54($t4)  # gDLL_baddiecontrol[20]
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ lw     $gp, 0x28($sp)
/* 0B98 */ mtc1   $zero, $f4
/* 0B9C */ lui    $at, 0x42C8
/* 0BA0 */ lw     $v1, GOT_bss($gp)
/* 0BA4 */ addiu  $v1, $v1, %lo(bss_10)
/* 0BA8 */ lwc1   $f0, 0x0($v1)
/* 0BAC */ c.eq.s $f4, $f0
/* 0BB0 */ nop
/* 0BB4 */ bc1tl  .LC94
/* 0BB8 */ mtc1   $zero, $f4
/* 0BBC */ lw     $at, GOT_D_8008C958($gp)
/* 0BC0 */ lwc1   $f6, 0x0($at)
/* 0BC4 */ lui    $at, 0x3E00
/* 0BC8 */ mtc1   $at, $f10
/* 0BCC */ sub.s  $f8, $f0, $f6
/* 0BD0 */ lui    $at, 0x3F80
/* 0BD4 */ mtc1   $at, $f16
/* 0BD8 */ swc1   $f8, 0x0($v1)
/* 0BDC */ lwc1   $f0, 0x0($v1)
/* 0BE0 */ c.le.s $f0, $f16
/* 0BE4 */ mul.s  $f2, $f0, $f10
/* 0BE8 */ bc1f   .LCA0
/* 0BEC */ nop
/* 0BF0 */ mtc1   $zero, $f18
/* 0BF4 */ lw     $t5, 0x44($sp)
/* 0BF8 */ addiu  $a0, $zero, 0x20E
/* 0BFC */ swc1   $f18, 0x0($v1)
/* 0C00 */ sb     $zero, 0x33D($t5)
/* 0C04 */ lw     $v0, 0x54($s0)
/* 0C08 */ or     $a1, $zero, $zero
/* 0C0C */ lh     $t6, 0x58($v0)
/* 0C10 */ andi   $t7, $t6, 0xFFFE
/* 0C14 */ sh     $t7, 0x58($v0)
/* 0C18 */ lbu    $t8, 0xAF($s0)
/* 0C1C */ ori    $t0, $t8, 0x8
/* 0C20 */ sb     $t0, 0xAF($s0)
/* 0C24 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C28 */ swc1   $f2, 0x34($sp)
/* 0C2C */ jalr   $t9
/* 0C30 */ nop
/* 0C34 */ lw     $gp, 0x28($sp)
/* 0C38 */ lwc1   $f2, 0x34($sp)
/* 0C3C */ lw     $t1, GOT_bss($gp)
/* 0C40 */ lb     $t1, %lo(bss_20)($t1)
/* 0C44 */ slti   $at, $t1, 0x7
/* 0C48 */ bnez   $at, .LC70
/* 0C4C */ nop
/* 0C50 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C54 */ addiu  $a0, $zero, 0x311
/* 0C58 */ addiu  $a1, $zero, 0x1
/* 0C5C */ jalr   $t9
/* 0C60 */ swc1   $f2, 0x34($sp)
/* 0C64 */ lw     $gp, 0x28($sp)
/* 0C68 */ b      .LCA0
/* 0C6C */ lwc1   $f2, 0x34($sp)
.LC70:
/* 0C70 */ lw     $t9, GOT_bitTableSet($gp)
/* 0C74 */ addiu  $a0, $zero, 0x268
/* 0C78 */ addiu  $a1, $zero, 0x1
/* 0C7C */ jalr   $t9
/* 0C80 */ swc1   $f2, 0x34($sp)
/* 0C84 */ lw     $gp, 0x28($sp)
/* 0C88 */ b      .LCA0
/* 0C8C */ lwc1   $f2, 0x34($sp)
/* 0C90 */ mtc1   $zero, $f4
.LC94:
/* 0C94 */ mtc1   $at, $f6
/* 0C98 */ nop
/* 0C9C */ add.s  $f2, $f4, $f6
.LCA0:
/* 0CA0 */ lw     $v0, GOT_bss($gp)
/* 0CA4 */ lw     $at, GOT_bss($gp)
/* 0CA8 */ addiu  $v0, $v0, %lo(bss_18)
/* 0CAC */ lwc1   $f8, 0x0($v0)
/* 0CB0 */ lwc1   $f0, %lo(bss_14)($at)
/* 0CB4 */ c.le.s $f8, $f0
/* 0CB8 */ nop
/* 0CBC */ bc1f   .LD54
/* 0CC0 */ nop
/* 0CC4 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0CC8 */ sw     $zero, 0x10($sp)
/* 0CCC */ sw     $zero, 0x14($sp)
/* 0CD0 */ lw     $t2, 0x0($t2)
/* 0CD4 */ sw     $zero, 0x18($sp)
/* 0CD8 */ swc1   $f2, 0x34($sp)
/* 0CDC */ lw     $t3, 0x0($t2)
/* 0CE0 */ or     $a0, $s0, $zero
/* 0CE4 */ addiu  $a1, $zero, 0x3F7
/* 0CE8 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0CEC */ addiu  $a2, $zero, 0x7F
/* 0CF0 */ or     $a3, $zero, $zero
/* 0CF4 */ jalr   $t9
/* 0CF8 */ nop
/* 0CFC */ lui    $at, 0x42C8
/* 0D00 */ mtc1   $at, $f0
/* 0D04 */ lwc1   $f2, 0x34($sp)
/* 0D08 */ lw     $gp, 0x28($sp)
/* 0D0C */ lui    $at, 0x41F0
/* 0D10 */ c.lt.s $f0, $f2
/* 0D14 */ lw     $v0, GOT_bss($gp)
/* 0D18 */ bc1f   .LD24
/* 0D1C */ addiu  $v0, $v0, %lo(bss_18)
/* 0D20 */ mov.s  $f2, $f0
.LD24:
/* 0D24 */ mtc1   $at, $f0
/* 0D28 */ nop
/* 0D2C */ c.lt.s $f2, $f0
/* 0D30 */ nop
/* 0D34 */ bc1fl  .LD44
/* 0D38 */ lwc1   $f10, 0x0($v0)
/* 0D3C */ mov.s  $f2, $f0
/* 0D40 */ lwc1   $f10, 0x0($v0)
.LD44:
/* 0D44 */ lw     $at, GOT_bss($gp)
/* 0D48 */ add.s  $f16, $f10, $f2
/* 0D4C */ swc1   $f16, 0x0($v0)
/* 0D50 */ lwc1   $f0, %lo(bss_14)($at)
.LD54:
/* 0D54 */ lw     $at, GOT_D_8008C958($gp)
/* 0D58 */ lw     $t9, GOT_text($gp)
/* 0D5C */ or     $a0, $s0, $zero
/* 0D60 */ lwc1   $f18, 0x0($at)
/* 0D64 */ lw     $at, GOT_bss($gp)
/* 0D68 */ addiu  $t9, $t9, %lo(DIM_BossTonsil_handleHit)
/* 0D6C */ add.s  $f4, $f0, $f18
/* 0D70 */ lw     $a1, 0x44($sp)
/* 0D74 */ jalr   $t9
/* 0D78 */ swc1   $f4, %lo(bss_14)($at)
/* 0D7C */ lw     $gp, 0x28($sp)
/* 0D80 */ mtc1   $zero, $f6
/* 0D84 */ lw     $v1, GOT_bss($gp)
/* 0D88 */ addiu  $v1, $v1, %lo(bss_1C)
/* 0D8C */ lwc1   $f0, 0x0($v1)
/* 0D90 */ c.eq.s $f6, $f0
/* 0D94 */ nop
/* 0D98 */ bc1tl  .LE58
/* 0D9C */ lw     $t1, 0xC0($s0)
/* 0DA0 */ lw     $at, GOT_D_8008C958($gp)
/* 0DA4 */ mtc1   $zero, $f16
/* 0DA8 */ lwc1   $f8, 0x0($at)
/* 0DAC */ sub.s  $f10, $f0, $f8
/* 0DB0 */ swc1   $f10, 0x0($v1)
/* 0DB4 */ lwc1   $f18, 0x0($v1)
/* 0DB8 */ c.le.s $f18, $f16
/* 0DBC */ nop
/* 0DC0 */ bc1fl  .LE58
/* 0DC4 */ lw     $t1, 0xC0($s0)
/* 0DC8 */ mtc1   $zero, $f4
/* 0DCC */ lw     $t4, 0x44($sp)
/* 0DD0 */ addiu  $a0, $zero, 0x20E
/* 0DD4 */ swc1   $f4, 0x0($v1)
/* 0DD8 */ sb     $zero, 0x33D($t4)
/* 0DDC */ lw     $v0, 0x54($s0)
/* 0DE0 */ or     $a1, $zero, $zero
/* 0DE4 */ lh     $t5, 0x58($v0)
/* 0DE8 */ andi   $t6, $t5, 0xFFFE
/* 0DEC */ sh     $t6, 0x58($v0)
/* 0DF0 */ lbu    $t7, 0xAF($s0)
/* 0DF4 */ ori    $t8, $t7, 0x8
/* 0DF8 */ sb     $t8, 0xAF($s0)
/* 0DFC */ lw     $t9, GOT_bitTableSet($gp)
/* 0E00 */ jalr   $t9
/* 0E04 */ nop
/* 0E08 */ lw     $gp, 0x28($sp)
/* 0E0C */ addiu  $at, $zero, 0x3
/* 0E10 */ lw     $t0, GOT_bss($gp)
/* 0E14 */ lb     $t0, %lo(bss_20)($t0)
/* 0E18 */ bne    $t0, $at, .LE3C
/* 0E1C */ nop
/* 0E20 */ lw     $t9, GOT_bitTableSet($gp)
/* 0E24 */ addiu  $a0, $zero, 0x268
/* 0E28 */ addiu  $a1, $zero, 0x1
/* 0E2C */ jalr   $t9
/* 0E30 */ nop
/* 0E34 */ b      .LE54
/* 0E38 */ lw     $gp, 0x28($sp)
.LE3C:
/* 0E3C */ lw     $t9, GOT_bitTableSet($gp)
/* 0E40 */ addiu  $a0, $zero, 0x311
/* 0E44 */ addiu  $a1, $zero, 0x1
/* 0E48 */ jalr   $t9
/* 0E4C */ nop
/* 0E50 */ lw     $gp, 0x28($sp)
.LE54:
/* 0E54 */ lw     $t1, 0xC0($s0)
.LE58:
/* 0E58 */ lw     $t2, 0x40($sp)
/* 0E5C */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0E60 */ lw     $t3, GOT_bss($gp)
/* 0E64 */ lw     $t9, GOT_bss($gp)
/* 0E68 */ sw     $t1, 0x3AC($t2)
/* 0E6C */ sw     $zero, 0xC0($s0)
/* 0E70 */ lw     $t4, 0x0($t4)
/* 0E74 */ lw     $at, GOT_D_8008C958($gp)
/* 0E78 */ addiu  $t3, $t3, %lo(bss_0)
/* 0E7C */ addiu  $t9, $t9, %lo(bss_8)
/* 0E80 */ sw     $t9, 0x14($sp)
/* 0E84 */ sw     $t3, 0x10($sp)
/* 0E88 */ lw     $t5, 0x0($t4)
/* 0E8C */ lwc1   $f0, 0x0($at)
/* 0E90 */ lw     $a1, 0x44($sp)
/* 0E94 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0E98 */ mfc1   $a2, $f0
/* 0E9C */ mfc1   $a3, $f0
/* 0EA0 */ jalr   $t9
/* 0EA4 */ or     $a0, $s0, $zero
/* 0EA8 */ lw     $t6, 0x40($sp)
/* 0EAC */ lw     $gp, 0x28($sp)
/* 0EB0 */ lw     $t7, 0x3AC($t6)
/* 0EB4 */ sw     $t7, 0xC0($s0)
/* 0EB8 */ lw     $ra, 0x2C($sp)
/* 0EBC */ lw     $s0, 0x24($sp)
/* 0EC0 */ jr     $ra
/* 0EC4 */ addiu  $sp, $sp, 0x38

# counts hits by the player's weapon in bit 0x20C; hits 3 and 7 end a round
glabel DIM_BossTonsil_handleHit
/* 0EC8 */ lui    $gp, 0x0
/* 0ECC */ ori    $gp, $gp, 0x0
/* 0ED0 */ nop
/* 0ED4 */ addiu  $sp, $sp, -0x60
/* 0ED8 */ sw     $s2, 0x24($sp)
/* 0EDC */ sw     $s1, 0x20($sp)
/* 0EE0 */ mtc1   $zero, $f12
/* 0EE4 */ or     $s1, $a1, $zero
/* 0EE8 */ or     $s2, $a0, $zero
/* 0EEC */ sw     $ra, 0x2C($sp)
/* 0EF0 */ sw     $gp, 0x28($sp)
/* 0EF4 */ sw     $s0, 0x1C($sp)
/* 0EF8 */ lw     $t7, GOT_data($gp)
/* 0EFC */ lw     $s0, 0xB8($s2)
/* 0F00 */ addiu  $t6, $sp, 0x3C
/* 0F04 */ addiu  $t7, $t7, %lo(data_0)
/* 0F08 */ lw     $at, 0x0($t7)
/* 0F0C */ lw     $t3, 0x4($t7)
/* 0F10 */ or     $a0, $s2, $zero
/* 0F14 */ sw     $at, 0x0($t6)
/* 0F18 */ sw     $t3, 0x4($t6)
/* 0F1C */ lwc1   $f0, 0x3E8($s0)
/* 0F20 */ c.lt.s $f12, $f0
/* 0F24 */ nop
/* 0F28 */ bc1f   .LF94
/* 0F2C */ nop
/* 0F30 */ lw     $at, GOT_D_8008C958($gp)
/* 0F34 */ lwc1   $f2, 0x3EC($s0)
/* 0F38 */ lwc1   $f4, 0x0($at)
/* 0F3C */ lui    $at, 0x42F0
/* 0F40 */ mul.s  $f6, $f4, $f2
/* 0F44 */ add.s  $f8, $f0, $f6
/* 0F48 */ swc1   $f8, 0x3E8($s0)
/* 0F4C */ lwc1   $f0, 0x3E8($s0)
/* 0F50 */ c.lt.s $f0, $f12
/* 0F54 */ nop
/* 0F58 */ bc1fl  .LF6C
/* 0F5C */ mtc1   $at, $f12
/* 0F60 */ b      .LF94
/* 0F64 */ swc1   $f12, 0x3E8($s0)
/* 0F68 */ mtc1   $at, $f12
.LF6C:
/* 0F6C */ nop
/* 0F70 */ c.lt.s $f12, $f0
/* 0F74 */ nop
/* 0F78 */ bc1f   .LF94
/* 0F7C */ nop
/* 0F80 */ sub.s  $f10, $f0, $f12
/* 0F84 */ neg.s  $f18, $f2
/* 0F88 */ sub.s  $f16, $f12, $f10
/* 0F8C */ swc1   $f18, 0x3EC($s0)
/* 0F90 */ swc1   $f16, 0x3E8($s0)
.LF94:
/* 0F94 */ lw     $at, GOT_bss($gp)
/* 0F98 */ mtc1   $zero, $f4
/* 0F9C */ lwc1   $f6, %lo(bss_1C)($at)
/* 0FA0 */ c.eq.s $f4, $f6
/* 0FA4 */ nop
/* 0FA8 */ bc1fl  .L11E8
/* 0FAC */ lw     $ra, 0x2C($sp)
/* 0FB0 */ lw     $t9, GOT_objGetHit($gp)
/* 0FB4 */ addiu  $a1, $sp, 0x4C
/* 0FB8 */ addiu  $a2, $sp, 0x54
/* 0FBC */ jalr   $t9
/* 0FC0 */ addiu  $a3, $sp, 0x50
/* 0FC4 */ beqz   $v0, .L11E4
/* 0FC8 */ lw     $gp, 0x28($sp)
/* 0FCC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0FD0 */ sw     $v0, 0x58($sp)
/* 0FD4 */ jalr   $t9
/* 0FD8 */ nop
/* 0FDC */ lw     $t4, 0x4C($sp)
/* 0FE0 */ lw     $t5, 0xC8($v0)
/* 0FE4 */ lw     $gp, 0x28($sp)
/* 0FE8 */ lw     $t1, 0x58($sp)
/* 0FEC */ bne    $t4, $t5, .L11E4
/* 0FF0 */ lui    $at, 0x3F80
/* 0FF4 */ lb     $t8, 0x348($s1)
/* 0FF8 */ lw     $t2, GOT_bss($gp)
/* 0FFC */ addiu  $t9, $zero, 0x1
/* 1000 */ addiu  $t6, $t8, -0x1
/* 1004 */ sb     $t9, 0x272($s1)
/* 1008 */ sb     $zero, 0x33A($s1)
/* 100C */ sb     $t1, 0x343($s1)
/* 1010 */ sb     $t6, 0x348($s1)
/* 1014 */ addiu  $t2, $t2, %lo(bss_20)
/* 1018 */ lb     $t7, 0x0($t2)
/* 101C */ mtc1   $at, $f8
/* 1020 */ lui    $at, 0x4140
/* 1024 */ mtc1   $at, $f10
/* 1028 */ addiu  $t3, $t7, 0x1
/* 102C */ sb     $t3, 0x0($t2)
/* 1030 */ swc1   $f8, 0x3E8($s0)
/* 1034 */ swc1   $f10, 0x3EC($s0)
/* 1038 */ lb     $t5, 0xAD($s2)
/* 103C */ lw     $t4, 0x7C($s2)
/* 1040 */ lw     $t6, 0x54($sp)
/* 1044 */ sll    $t9, $t5, 2
/* 1048 */ addu   $t8, $t4, $t9
/* 104C */ lw     $v1, 0x0($t8)
/* 1050 */ lw     $at, GOT_D_80092A70($gp)
/* 1054 */ sll    $t7, $t6, 4
/* 1058 */ lw     $t0, 0x24($v1)
/* 105C */ lwc1   $f18, 0x0($at)
/* 1060 */ lw     $at, GOT_bss($gp)
/* 1064 */ addu   $v0, $t0, $t7
/* 1068 */ lwc1   $f16, 0x4($v0)
/* 106C */ lw     $t5, GOT_gDLL_partfx($gp)
/* 1070 */ addiu  $t3, $zero, -0x1
/* 1074 */ add.s  $f4, $f16, $f18
/* 1078 */ lw     $t5, 0x0($t5)
/* 107C */ lw     $a2, GOT_bss($gp)
/* 1080 */ lui    $a3, 0x20
/* 1084 */ swc1   $f4, %lo(bss_34)($at)
/* 1088 */ lwc1   $f6, 0x8($v0)
/* 108C */ lw     $at, GOT_bss($gp)
/* 1090 */ ori    $a3, $a3, 0x1
/* 1094 */ or     $a0, $s2, $zero
/* 1098 */ swc1   $f6, %lo(bss_38)($at)
/* 109C */ lw     $at, GOT_D_80092A74($gp)
/* 10A0 */ lwc1   $f8, 0xC($v0)
/* 10A4 */ sw     $zero, 0x14($sp)
/* 10A8 */ lwc1   $f10, 0x0($at)
/* 10AC */ lw     $at, GOT_bss($gp)
/* 10B0 */ sw     $t3, 0x10($sp)
/* 10B4 */ add.s  $f16, $f8, $f10
/* 10B8 */ addiu  $a1, $zero, 0x4B2
/* 10BC */ addiu  $a2, $a2, %lo(bss_28)
/* 10C0 */ swc1   $f16, %lo(bss_3C)($at)
/* 10C4 */ lw     $t4, 0x0($t5)
/* 10C8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 10CC */ jalr   $t9
/* 10D0 */ nop
/* 10D4 */ lw     $gp, 0x28($sp)
/* 10D8 */ addiu  $t8, $zero, -0x1
/* 10DC */ sw     $t8, 0x10($sp)
/* 10E0 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 10E4 */ sw     $zero, 0x14($sp)
/* 10E8 */ lw     $a2, GOT_bss($gp)
/* 10EC */ lw     $t6, 0x0($t6)
/* 10F0 */ lui    $a3, 0x20
/* 10F4 */ ori    $a3, $a3, 0x1
/* 10F8 */ lw     $t7, 0x0($t6)
/* 10FC */ or     $a0, $s2, $zero
/* 1100 */ addiu  $a1, $zero, 0x4B3
/* 1104 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 1108 */ addiu  $a2, $a2, %lo(bss_28)
/* 110C */ jalr   $t9
/* 1110 */ nop
/* 1114 */ lw     $gp, 0x28($sp)
/* 1118 */ addiu  $a0, $zero, 0x20C
/* 111C */ lw     $t9, GOT_bitTableSet($gp)
/* 1120 */ lw     $a1, GOT_bss($gp)
/* 1124 */ jalr   $t9
/* 1128 */ lb     $a1, %lo(bss_20)($a1)
/* 112C */ lw     $gp, 0x28($sp)
/* 1130 */ addiu  $at, $zero, 0x3
/* 1134 */ lw     $v0, GOT_bss($gp)
/* 1138 */ lb     $v0, %lo(bss_20)($v0)
/* 113C */ beq    $v0, $at, .L1148
/* 1140 */ addiu  $at, $zero, 0x7
/* 1144 */ bne    $v0, $at, .L115C
.L1148:
/* 1148 */ lui    $at, 0x4270
/* 114C */ mtc1   $at, $f18
/* 1150 */ lw     $at, GOT_bss($gp)
/* 1154 */ b      .L1198
/* 1158 */ swc1   $f18, %lo(bss_1C)($at)
.L115C:
/* 115C */ lw     $t3, GOT_gDLL_objfsa($gp)
/* 1160 */ or     $a0, $s2, $zero
/* 1164 */ or     $a1, $s1, $zero
/* 1168 */ lw     $t3, 0x0($t3)
/* 116C */ addiu  $a2, $zero, 0x1
/* 1170 */ lw     $t5, 0x0($t3)
/* 1174 */ lw     $t9, 0x14($t5)  # gDLL_objfsa[4]
/* 1178 */ jalr   $t9
/* 117C */ nop
/* 1180 */ lw     $gp, 0x28($sp)
/* 1184 */ mtc1   $zero, $f4
/* 1188 */ addiu  $t4, $zero, 0x1
/* 118C */ lw     $at, GOT_bss($gp)
/* 1190 */ sh     $t4, 0x268($s1)
/* 1194 */ swc1   $f4, %lo(bss_1C)($at)
.L1198:
/* 1198 */ lw     $a0, 0x3A8($s0)
/* 119C */ beqz   $a0, .L11C4
/* 11A0 */ nop
/* 11A4 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 11A8 */ lw     $t8, 0x0($t8)
/* 11AC */ lw     $t6, 0x0($t8)
/* 11B0 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 11B4 */ jalr   $t9
/* 11B8 */ nop
/* 11BC */ lw     $gp, 0x28($sp)
/* 11C0 */ sw     $zero, 0x3A8($s0)
.L11C4:
/* 11C4 */ lw     $t9, GOT_objSendMessage($gp)
/* 11C8 */ lui    $a1, 0xE
/* 11CC */ ori    $a1, $a1, 0x1
/* 11D0 */ lw     $a0, 0x4C($sp)
/* 11D4 */ or     $a2, $s2, $zero
/* 11D8 */ jalr   $t9
/* 11DC */ or     $a3, $zero, $zero
/* 11E0 */ lw     $gp, 0x28($sp)
.L11E4:
/* 11E4 */ lw     $ra, 0x2C($sp)
.L11E8:
/* 11E8 */ lw     $s0, 0x1C($sp)
/* 11EC */ lw     $s1, 0x20($sp)
/* 11F0 */ lw     $s2, 0x24($sp)
/* 11F4 */ jr     $ra
/* 11F8 */ addiu  $sp, $sp, 0x60

# movement state 0: animation 0
glabel DIM_BossTonsil_stateIdle
/* 11FC */ lui    $gp, 0x0
/* 1200 */ ori    $gp, $gp, 0x0
/* 1204 */ nop
/* 1208 */ addiu  $sp, $sp, -0x20
/* 120C */ sw     $ra, 0x1C($sp)
/* 1210 */ sw     $gp, 0x18($sp)
/* 1214 */ sw     $a1, 0x24($sp)
/* 1218 */ sw     $a2, 0x28($sp)
/* 121C */ lw     $t6, 0x24($sp)
/* 1220 */ lb     $t7, 0x272($t6)
/* 1224 */ beqz   $t7, .L124C
/* 1228 */ nop
/* 122C */ lw     $t9, GOT_objSetAnim($gp)
/* 1230 */ or     $a1, $zero, $zero
/* 1234 */ addiu  $a2, $zero, 0x0
/* 1238 */ jalr   $t9
/* 123C */ or     $a3, $zero, $zero
/* 1240 */ lw     $t8, 0x24($sp)
/* 1244 */ lw     $gp, 0x18($sp)
/* 1248 */ sb     $zero, 0x33A($t8)
.L124C:
/* 124C */ lw     $at, GOT_ro($gp)
/* 1250 */ lw     $t9, 0x24($sp)
/* 1254 */ or     $v0, $zero, $zero
/* 1258 */ lwc1   $f4, %lo(ro_0)($at)
/* 125C */ swc1   $f4, 0x298($t9)
/* 1260 */ lw     $ra, 0x1C($sp)
/* 1264 */ jr     $ra
/* 1268 */ addiu  $sp, $sp, 0x20

# movement state 1: swing animation by the side of the player, sound and shake
glabel DIM_BossTonsil_stateHit
/* 126C */ lui    $gp, 0x0
/* 1270 */ ori    $gp, $gp, 0x0
/* 1274 */ nop
/* 1278 */ addiu  $sp, $sp, -0x40
/* 127C */ sw     $s0, 0x24($sp)
/* 1280 */ or     $s0, $a1, $zero
/* 1284 */ sw     $ra, 0x2C($sp)
/* 1288 */ sw     $gp, 0x28($sp)
/* 128C */ sw     $a0, 0x40($sp)
/* 1290 */ sw     $a2, 0x48($sp)
/* 1294 */ lb     $t6, 0x272($s0)
/* 1298 */ beql   $t6, $zero, .L14B4
/* 129C */ or     $v0, $zero, $zero
/* 12A0 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 12A4 */ sw     $zero, 0x10($sp)
/* 12A8 */ sw     $zero, 0x14($sp)
/* 12AC */ lw     $t7, 0x0($t7)
/* 12B0 */ sw     $zero, 0x18($sp)
/* 12B4 */ lw     $a0, 0x40($sp)
/* 12B8 */ lw     $t8, 0x0($t7)
/* 12BC */ addiu  $a1, $zero, 0x3F8
/* 12C0 */ addiu  $a2, $zero, 0x7F
/* 12C4 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 12C8 */ or     $a3, $zero, $zero
/* 12CC */ jalr   $t9
/* 12D0 */ nop
/* 12D4 */ lb     $t0, 0x348($s0)
/* 12D8 */ lw     $gp, 0x28($sp)
/* 12DC */ beqz   $t0, .L131C
/* 12E0 */ lw     $v1, GOT_gDLL_amsfx($gp)
/* 12E4 */ lw     $t1, 0x0($v1)
/* 12E8 */ sw     $zero, 0x10($sp)
/* 12EC */ sw     $zero, 0x14($sp)
/* 12F0 */ sw     $zero, 0x18($sp)
/* 12F4 */ lw     $t2, 0x0($t1)
/* 12F8 */ lw     $a0, 0x40($sp)
/* 12FC */ addiu  $a1, $zero, 0x384
/* 1300 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 1304 */ addiu  $a2, $zero, 0x28
/* 1308 */ or     $a3, $zero, $zero
/* 130C */ jalr   $t9
/* 1310 */ nop
/* 1314 */ b      .L1350
/* 1318 */ lw     $gp, 0x28($sp)
.L131C:
/* 131C */ lw     $t3, 0x0($v1)
/* 1320 */ sw     $zero, 0x10($sp)
/* 1324 */ sw     $zero, 0x14($sp)
/* 1328 */ sw     $zero, 0x18($sp)
/* 132C */ lw     $t4, 0x0($t3)
/* 1330 */ lw     $a0, 0x40($sp)
/* 1334 */ addiu  $a1, $zero, 0x70E
/* 1338 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 133C */ addiu  $a2, $zero, 0x7F
/* 1340 */ or     $a3, $zero, $zero
/* 1344 */ jalr   $t9
/* 1348 */ nop
/* 134C */ lw     $gp, 0x28($sp)
.L1350:
/* 1350 */ lw     $at, GOT_bss($gp)
/* 1354 */ lw     $t9, GOT_camSetShake($gp)
/* 1358 */ lwc1   $f4, %lo(bss_14)($at)
/* 135C */ lw     $at, GOT_bss($gp)
/* 1360 */ swc1   $f4, %lo(bss_18)($at)
/* 1364 */ lui    $at, 0x4040
/* 1368 */ mtc1   $at, $f12
/* 136C */ jalr   $t9
/* 1370 */ nop
/* 1374 */ lw     $gp, 0x28($sp)
/* 1378 */ lw     $t9, GOT_objGetPlayer($gp)
/* 137C */ jalr   $t9
/* 1380 */ nop
/* 1384 */ lw     $gp, 0x28($sp)
/* 1388 */ addiu  $t5, $sp, 0x3C
/* 138C */ addiu  $t6, $sp, 0x3A
/* 1390 */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 1394 */ sw     $t6, 0x14($sp)
/* 1398 */ sw     $t5, 0x10($sp)
/* 139C */ lw     $t7, 0x0($t7)
/* 13A0 */ lw     $a0, 0x40($sp)
/* 13A4 */ or     $a1, $v0, $zero
/* 13A8 */ lw     $t8, 0x0($t7)
/* 13AC */ addiu  $a2, $zero, 0x4
/* 13B0 */ addiu  $a3, $sp, 0x3E
/* 13B4 */ lw     $t9, 0x14($t8)  # gDLL_baddiecontrol[4]
/* 13B8 */ jalr   $t9
/* 13BC */ nop
/* 13C0 */ lhu    $v0, 0x3E($sp)
/* 13C4 */ lw     $gp, 0x28($sp)
/* 13C8 */ addiu  $at, $zero, 0x1
/* 13CC */ beql   $v0, $zero, .L13F0
/* 13D0 */ lb     $t0, 0x272($s0)
/* 13D4 */ beq    $v0, $at, .L141C
/* 13D8 */ addiu  $at, $zero, 0x2
/* 13DC */ beql   $v0, $at, .L1450
/* 13E0 */ lb     $t2, 0x272($s0)
/* 13E4 */ b      .L147C
/* 13E8 */ lw     $a0, 0x40($sp)
/* 13EC */ lb     $t0, 0x272($s0)
.L13F0:
/* 13F0 */ lw     $a0, 0x40($sp)
/* 13F4 */ beqz   $t0, .L14A4
/* 13F8 */ nop
/* 13FC */ lw     $t9, GOT_objSetAnim($gp)
/* 1400 */ addiu  $a1, $zero, 0x1
/* 1404 */ addiu  $a2, $zero, 0x0
/* 1408 */ jalr   $t9
/* 140C */ or     $a3, $zero, $zero
/* 1410 */ lw     $gp, 0x28($sp)
/* 1414 */ b      .L14A4
/* 1418 */ sb     $zero, 0x33A($s0)
.L141C:
/* 141C */ lb     $t1, 0x272($s0)
/* 1420 */ lw     $a0, 0x40($sp)
/* 1424 */ beqz   $t1, .L14A4
/* 1428 */ nop
/* 142C */ lw     $t9, GOT_objSetAnim($gp)
/* 1430 */ addiu  $a1, $zero, 0x3
/* 1434 */ addiu  $a2, $zero, 0x0
/* 1438 */ jalr   $t9
/* 143C */ or     $a3, $zero, $zero
/* 1440 */ lw     $gp, 0x28($sp)
/* 1444 */ b      .L14A4
/* 1448 */ sb     $zero, 0x33A($s0)
/* 144C */ lb     $t2, 0x272($s0)
.L1450:
/* 1450 */ lw     $a0, 0x40($sp)
/* 1454 */ beqz   $t2, .L14A4
/* 1458 */ nop
/* 145C */ lw     $t9, GOT_objSetAnim($gp)
/* 1460 */ addiu  $a1, $zero, 0x2
/* 1464 */ addiu  $a2, $zero, 0x0
/* 1468 */ jalr   $t9
/* 146C */ or     $a3, $zero, $zero
/* 1470 */ lw     $gp, 0x28($sp)
/* 1474 */ b      .L14A4
/* 1478 */ sb     $zero, 0x33A($s0)
.L147C:
/* 147C */ lb     $t3, 0x272($s0)
/* 1480 */ beqz   $t3, .L14A4
/* 1484 */ nop
/* 1488 */ lw     $t9, GOT_objSetAnim($gp)
/* 148C */ addiu  $a1, $zero, 0x4
/* 1490 */ addiu  $a2, $zero, 0x0
/* 1494 */ jalr   $t9
/* 1498 */ or     $a3, $zero, $zero
/* 149C */ lw     $gp, 0x28($sp)
/* 14A0 */ sb     $zero, 0x33A($s0)
.L14A4:
/* 14A4 */ lw     $at, GOT_ro($gp)
/* 14A8 */ lwc1   $f6, %lo(ro_4)($at)
/* 14AC */ swc1   $f6, 0x298($s0)
/* 14B0 */ or     $v0, $zero, $zero
.L14B4:
/* 14B4 */ lw     $ra, 0x2C($sp)
/* 14B8 */ lw     $s0, 0x24($sp)
/* 14BC */ addiu  $sp, $sp, 0x40
/* 14C0 */ jr     $ra
/* 14C4 */ nop

# logic state 0: sets movement state 0
glabel DIM_BossTonsil_logicIdle
/* 14C8 */ lui    $gp, 0x0
/* 14CC */ ori    $gp, $gp, 0x0
/* 14D0 */ nop
/* 14D4 */ addiu  $sp, $sp, -0x20
/* 14D8 */ sw     $ra, 0x1C($sp)
/* 14DC */ sw     $gp, 0x18($sp)
/* 14E0 */ sw     $a2, 0x28($sp)
/* 14E4 */ lb     $t6, 0x272($a1)
/* 14E8 */ beql   $t6, $zero, .L1514
/* 14EC */ or     $v0, $zero, $zero
/* 14F0 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 14F4 */ or     $a2, $zero, $zero
/* 14F8 */ lw     $t7, 0x0($t7)
/* 14FC */ lw     $t8, 0x0($t7)
/* 1500 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 1504 */ jalr   $t9
/* 1508 */ nop
/* 150C */ lw     $gp, 0x18($sp)
/* 1510 */ or     $v0, $zero, $zero
.L1514:
/* 1514 */ lw     $ra, 0x1C($sp)
/* 1518 */ addiu  $sp, $sp, 0x20
/* 151C */ jr     $ra
/* 1520 */ nop

# logic state 1: sets movement state 1 and ends with its animation
glabel DIM_BossTonsil_logicHit
/* 1524 */ lui    $gp, 0x0
/* 1528 */ ori    $gp, $gp, 0x0
/* 152C */ nop
/* 1530 */ addiu  $sp, $sp, -0x20
/* 1534 */ sw     $ra, 0x1C($sp)
/* 1538 */ sw     $gp, 0x18($sp)
/* 153C */ sw     $a2, 0x28($sp)
/* 1540 */ lb     $t6, 0x272($a1)
/* 1544 */ beql   $t6, $zero, .L1578
/* 1548 */ lb     $t0, 0x33A($a1)
/* 154C */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 1550 */ sw     $a1, 0x24($sp)
/* 1554 */ addiu  $a2, $zero, 0x1
/* 1558 */ lw     $t7, 0x0($t7)
/* 155C */ lw     $t8, 0x0($t7)
/* 1560 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lw     $gp, 0x18($sp)
/* 1570 */ lw     $a1, 0x24($sp)
/* 1574 */ lb     $t0, 0x33A($a1)
.L1578:
/* 1578 */ lw     $ra, 0x1C($sp)
/* 157C */ or     $v0, $zero, $zero
/* 1580 */ beqz   $t0, .L1590
/* 1584 */ nop
/* 1588 */ b      .L1590
/* 158C */ addiu  $v0, $zero, 0x1
.L1590:
/* 1590 */ jr     $ra
/* 1594 */ addiu  $sp, $sp, 0x20
/* 1598 */ nop
/* 159C */ nop

dll_rodata
ro_0:
    .word 0x3C23D70A  # 0.01f
ro_4:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x8
bss_8: .space 0x8
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x4
bss_1C: .space 0x4
bss_20: .space 0x8
bss_28: .space 0xC
bss_34: .space 0x4
bss_38: .space 0x4
bss_3C: .space 0x4
