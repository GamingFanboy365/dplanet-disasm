# DLL 558 (id 0x815D): DIM2PrisonMammo (objects: DIM2PrisonMammo)
# text 0x820, rodata 0x10, data 0x10, bss 0x20
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DIM2PrisonMammo_ctor
dll_dtor   DIM2PrisonMammo_dtor
dll_export DIM2PrisonMammo_setup  # 0
dll_export DIM2PrisonMammo_control  # 1
dll_export DIM2PrisonMammo_update  # 2
dll_export DIM2PrisonMammo_print  # 3
dll_export DIM2PrisonMammo_free  # 4
dll_export DIM2PrisonMammo_getModelFlags  # 5
dll_export DIM2PrisonMammo_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_objfsa, 0x10
got_import objBlinkEyes, 0x14
got_import D_8008C958, 0x18
got_import mapSaveObjectPosition, 0x1C
got_import mtxfFromTransform, 0x20
got_import mtxfTransformPoint, 0x24
got_import objDrawModel, 0x28
got_import bitTableGet, 0x2C
got_import objSetAnim, 0x30
got_import mathRnd, 0x34
got_import bitTableSet, 0x38
got_import joyMaskButtons, 0x3C
dll_gp_relocs
    .word DIM2PrisonMammo_initStates
    .word DIM2PrisonMammo_ctor
    .word DIM2PrisonMammo_setup
    .word DIM2PrisonMammo_control
    .word DIM2PrisonMammo_updateFocusPoint
    .word DIM2PrisonMammo_print
    .word DIM2PrisonMammo_seqCallback
    .word DIM2PrisonMammo_stopMoving
    .word DIM2PrisonMammo_logicChoose
    .word DIM2PrisonMammo_stateTalkable
    .word DIM2PrisonMammo_stateIdle
    .word DIM2PrisonMammo_stateRandomAnim
dll_data_relocs
dll_got_end

dll_text

# same code as WG_PollenPod_initStates: fills the tables of 4 move states and 1 logic state
glabel DIM2PrisonMammo_initStates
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
/* 002C */ addiu  $t6, $t6, %lo(DIM2PrisonMammo_logicChoose)
/* 0030 */ addiu  $t7, $t7, %lo(DIM2PrisonMammo_stateTalkable)
/* 0034 */ addiu  $t8, $t8, %lo(DIM2PrisonMammo_stateIdle)
/* 0038 */ addiu  $t9, $t9, %lo(DIM2PrisonMammo_stateRandomAnim)
/* 003C */ sw     $t6, 0x0($v0)
/* 0040 */ sw     $t7, 0x4($v0)
/* 0044 */ sw     $t8, 0x8($v0)
/* 0048 */ sw     $t9, 0xC($v0)
/* 004C */ addiu  $t0, $t0, %lo(DIM2PrisonMammo_emptyState)
/* 0050 */ sw     $t0, %lo(bss_10)($at)
/* 0054 */ jr     $ra
/* 0058 */ nop

glabel DIM2PrisonMammo_ctor
/* 005C */ lui    $gp, 0x0
/* 0060 */ ori    $gp, $gp, 0x0
/* 0064 */ nop
/* 0068 */ addiu  $sp, $sp, -0x20
/* 006C */ sw     $ra, 0x1C($sp)
/* 0070 */ sw     $gp, 0x18($sp)
/* 0074 */ sw     $a0, 0x20($sp)
/* 0078 */ lw     $t9, GOT_text($gp)
/* 007C */ addiu  $t9, $t9, %lo(DIM2PrisonMammo_initStates)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lw     $ra, 0x1C($sp)
/* 0090 */ addiu  $sp, $sp, 0x20
/* 0094 */ jr     $ra
/* 0098 */ nop

glabel DIM2PrisonMammo_dtor
/* 009C */ sw     $a0, 0x0($sp)
/* 00A0 */ jr     $ra
/* 00A4 */ nop

# export 0
glabel DIM2PrisonMammo_setup
/* 00A8 */ lui    $gp, 0x0
/* 00AC */ ori    $gp, $gp, 0x0
/* 00B0 */ nop
/* 00B4 */ addiu  $sp, $sp, -0x30
/* 00B8 */ sw     $ra, 0x1C($sp)
/* 00BC */ sw     $gp, 0x18($sp)
/* 00C0 */ sw     $a2, 0x38($sp)
/* 00C4 */ lb     $t6, 0x18($a1)
/* 00C8 */ lw     $t8, GOT_text($gp)
/* 00CC */ lw     $t9, 0xB8($a0)
/* 00D0 */ sll    $t7, $t6, 8
/* 00D4 */ addiu  $t8, $t8, %lo(DIM2PrisonMammo_seqCallback)
/* 00D8 */ sh     $t7, 0x0($a0)
/* 00DC */ sw     $t8, 0xBC($a0)
/* 00E0 */ sw     $t9, 0x24($sp)
/* 00E4 */ lw     $v0, 0x64($a0)
/* 00E8 */ beqz   $v0, .L124
/* 00EC */ nop
/* 00F0 */ lw     $t0, 0x30($v0)
/* 00F4 */ lw     $at, GOT_ro($gp)
/* 00F8 */ ori    $t1, $t0, 0xA10
/* 00FC */ sw     $t1, 0x30($v0)
/* 0100 */ lw     $v0, 0x64($a0)
/* 0104 */ lw     $t2, 0x30($v0)
/* 0108 */ ori    $t3, $t2, 0x8020
/* 010C */ sw     $t3, 0x30($v0)
/* 0110 */ lw     $v0, 0x64($a0)
/* 0114 */ lwc1   $f6, %lo(ro_0)($at)
/* 0118 */ lwc1   $f4, 0x0($v0)
/* 011C */ mul.s  $f8, $f4, $f6
/* 0120 */ swc1   $f8, 0x2C($v0)
.L124:
/* 0124 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 0128 */ sw     $a0, 0x30($sp)
/* 012C */ lw     $a1, 0x24($sp)
/* 0130 */ lw     $t4, 0x0($t4)
/* 0134 */ addiu  $a2, $zero, 0x4
/* 0138 */ addiu  $a3, $zero, 0x1
/* 013C */ lw     $t5, 0x0($t4)
/* 0140 */ lw     $t9, 0x4($t5)  # gDLL_objfsa[0]
/* 0144 */ jalr   $t9
/* 0148 */ nop
/* 014C */ lw     $t6, 0x24($sp)
/* 0150 */ lw     $a0, 0x30($sp)
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ sb     $zero, 0x25B($t6)
/* 015C */ lhu    $t7, 0xB0($a0)
/* 0160 */ ori    $t8, $t7, 0x2000
/* 0164 */ sh     $t8, 0xB0($a0)
/* 0168 */ lw     $ra, 0x1C($sp)
/* 016C */ jr     $ra
/* 0170 */ addiu  $sp, $sp, 0x30

# export 1
glabel DIM2PrisonMammo_control
/* 0174 */ lui    $gp, 0x0
/* 0178 */ ori    $gp, $gp, 0x0
/* 017C */ nop
/* 0180 */ addiu  $sp, $sp, -0x30
/* 0184 */ sw     $s1, 0x24($sp)
/* 0188 */ or     $s1, $a0, $zero
/* 018C */ sw     $ra, 0x2C($sp)
/* 0190 */ sw     $gp, 0x28($sp)
/* 0194 */ sw     $s0, 0x20($sp)
/* 0198 */ lbu    $t6, 0xAF($s1)
/* 019C */ lw     $s0, 0xB8($s1)
/* 01A0 */ or     $a0, $s1, $zero
/* 01A4 */ andi   $t7, $t6, 0xFFF7
/* 01A8 */ sb     $t7, 0xAF($s1)
/* 01AC */ lw     $t9, GOT_objBlinkEyes($gp)
/* 01B0 */ addiu  $a1, $s0, 0x34C
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x28($sp)
/* 01C0 */ or     $a0, $s1, $zero
/* 01C4 */ lw     $t9, GOT_text($gp)
/* 01C8 */ addiu  $t9, $t9, %lo(DIM2PrisonMammo_updateFocusPoint)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x28($sp)
/* 01D8 */ lw     $t8, 0x0($s0)
/* 01DC */ lui    $at, 0xFFFF
/* 01E0 */ ori    $at, $at, 0x7FFF
/* 01E4 */ mtc1   $zero, $f2
/* 01E8 */ and    $t9, $t8, $at
/* 01EC */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 01F0 */ lui    $at, 0x40
/* 01F4 */ lw     $t2, GOT_bss($gp)
/* 01F8 */ lw     $t3, GOT_bss($gp)
/* 01FC */ sw     $t9, 0x0($s0)
/* 0200 */ or     $t1, $t9, $at
/* 0204 */ sb     $zero, 0x348($s0)
/* 0208 */ sw     $zero, 0x310($s0)
/* 020C */ sw     $zero, 0x30C($s0)
/* 0210 */ sh     $zero, 0x324($s0)
/* 0214 */ sw     $t1, 0x0($s0)
/* 0218 */ swc1   $f2, 0x288($s0)
/* 021C */ swc1   $f2, 0x284($s0)
/* 0220 */ lw     $t4, 0x0($t4)
/* 0224 */ lw     $at, GOT_D_8008C958($gp)
/* 0228 */ addiu  $t2, $t2, %lo(bss_0)
/* 022C */ addiu  $t3, $t3, %lo(bss_10)
/* 0230 */ sw     $t3, 0x14($sp)
/* 0234 */ sw     $t2, 0x10($sp)
/* 0238 */ lw     $t5, 0x0($t4)
/* 023C */ lwc1   $f0, 0x0($at)
/* 0240 */ or     $a0, $s1, $zero
/* 0244 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0248 */ mfc1   $a2, $f0
/* 024C */ mfc1   $a3, $f0
/* 0250 */ jalr   $t9
/* 0254 */ or     $a1, $s0, $zero
/* 0258 */ lw     $gp, 0x28($sp)
/* 025C */ lwc1   $f4, 0x14($s1)
/* 0260 */ lw     $a0, 0x4C($s1)
/* 0264 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0268 */ lb     $a1, 0xAC($s1)
/* 026C */ lw     $a2, 0xC($s1)
/* 0270 */ lw     $a3, 0x10($s1)
/* 0274 */ jalr   $t9
/* 0278 */ swc1   $f4, 0x10($sp)
/* 027C */ lw     $gp, 0x28($sp)
/* 0280 */ lw     $ra, 0x2C($sp)
/* 0284 */ lw     $s0, 0x20($sp)
/* 0288 */ lw     $s1, 0x24($sp)
/* 028C */ jr     $ra
/* 0290 */ addiu  $sp, $sp, 0x30

# puts the point (0, -30, -20) of the object into field 0x20 of its 0x64 record (shadow)
glabel DIM2PrisonMammo_updateFocusPoint
/* 0294 */ lui    $gp, 0x0
/* 0298 */ ori    $gp, $gp, 0x0
/* 029C */ nop
/* 02A0 */ addiu  $sp, $sp, -0x88
/* 02A4 */ sw     $s0, 0x24($sp)
/* 02A8 */ or     $s0, $a0, $zero
/* 02AC */ sw     $ra, 0x2C($sp)
/* 02B0 */ sw     $gp, 0x28($sp)
/* 02B4 */ lwc1   $f4, 0xC($s0)
/* 02B8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 02BC */ lui    $at, 0x3F80
/* 02C0 */ swc1   $f4, 0x7C($sp)
/* 02C4 */ lwc1   $f6, 0x10($s0)
/* 02C8 */ mtc1   $at, $f10
/* 02CC */ addiu  $a0, $sp, 0x30
/* 02D0 */ swc1   $f6, 0x80($sp)
/* 02D4 */ lwc1   $f8, 0x14($s0)
/* 02D8 */ addiu  $a1, $sp, 0x70
/* 02DC */ swc1   $f8, 0x84($sp)
/* 02E0 */ lh     $t6, 0x0($s0)
/* 02E4 */ sh     $t6, 0x70($sp)
/* 02E8 */ lh     $t7, 0x2($s0)
/* 02EC */ sh     $t7, 0x72($sp)
/* 02F0 */ lh     $t8, 0x4($s0)
/* 02F4 */ swc1   $f10, 0x78($sp)
/* 02F8 */ jalr   $t9
/* 02FC */ sh     $t8, 0x74($sp)
/* 0300 */ lw     $v0, 0x64($s0)
/* 0304 */ lw     $gp, 0x28($sp)
/* 0308 */ addiu  $a0, $sp, 0x30
/* 030C */ addiu  $t9, $v0, 0x20
/* 0310 */ sw     $t9, 0x10($sp)
/* 0314 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0318 */ addiu  $t0, $v0, 0x24
/* 031C */ addiu  $t1, $v0, 0x28
/* 0320 */ sw     $t1, 0x18($sp)
/* 0324 */ sw     $t0, 0x14($sp)
/* 0328 */ addiu  $a1, $zero, 0x0
/* 032C */ lui    $a2, 0xC1F0
/* 0330 */ jalr   $t9
/* 0334 */ lui    $a3, 0xC1A0
/* 0338 */ lw     $gp, 0x28($sp)
/* 033C */ lw     $ra, 0x2C($sp)
/* 0340 */ lw     $s0, 0x24($sp)
/* 0344 */ addiu  $sp, $sp, 0x88
/* 0348 */ jr     $ra
/* 034C */ nop

# export 2
glabel DIM2PrisonMammo_update
/* 0350 */ sw     $a0, 0x0($sp)
/* 0354 */ jr     $ra
/* 0358 */ nop

# export 3
glabel DIM2PrisonMammo_print
/* 035C */ lui    $gp, 0x0
/* 0360 */ ori    $gp, $gp, 0x0
/* 0364 */ nop
/* 0368 */ addiu  $sp, $sp, -0x28
/* 036C */ sw     $ra, 0x24($sp)
/* 0370 */ sw     $gp, 0x20($sp)
/* 0374 */ lb     $t6, 0x3F($sp)
/* 0378 */ lw     $t7, 0x38($sp)
/* 037C */ lui    $at, 0x3F80
/* 0380 */ beql   $t6, $zero, .L3A4
/* 0384 */ lw     $ra, 0x24($sp)
/* 0388 */ lw     $t9, GOT_objDrawModel($gp)
/* 038C */ mtc1   $at, $f18
/* 0390 */ sw     $t7, 0x10($sp)
/* 0394 */ jalr   $t9
/* 0398 */ swc1   $f18, 0x14($sp)
/* 039C */ lw     $gp, 0x20($sp)
/* 03A0 */ lw     $ra, 0x24($sp)
.L3A4:
/* 03A4 */ addiu  $sp, $sp, 0x28
/* 03A8 */ jr     $ra
/* 03AC */ nop

# export 4
glabel DIM2PrisonMammo_free
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ sw     $a1, 0x4($sp)
/* 03B8 */ jr     $ra
/* 03BC */ nop

# export 5
glabel DIM2PrisonMammo_getModelFlags
/* 03C0 */ sw     $a0, 0x0($sp)
/* 03C4 */ or     $v0, $zero, $zero
/* 03C8 */ jr     $ra
/* 03CC */ nop

# export 6
glabel DIM2PrisonMammo_getStateSize
/* 03D0 */ sw     $a0, 0x0($sp)
/* 03D4 */ sw     $a1, 0x4($sp)
/* 03D8 */ addiu  $v0, $zero, 0x374
/* 03DC */ jr     $ra
/* 03E0 */ nop

# sequence callback; sets state 2 and keeps the point up to date
glabel DIM2PrisonMammo_seqCallback
/* 03E4 */ lui    $gp, 0x0
/* 03E8 */ ori    $gp, $gp, 0x0
/* 03EC */ nop
/* 03F0 */ addiu  $sp, $sp, -0x20
/* 03F4 */ sw     $a3, 0x2C($sp)
/* 03F8 */ or     $a3, $a2, $zero
/* 03FC */ sw     $ra, 0x1C($sp)
/* 0400 */ sw     $gp, 0x18($sp)
/* 0404 */ sw     $a1, 0x24($sp)
/* 0408 */ sw     $a2, 0x28($sp)
/* 040C */ lh     $t6, 0x7C($a3)
/* 0410 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 0414 */ sb     $zero, 0x62($a3)
/* 0418 */ sh     $t6, 0x7A($a3)
/* 041C */ lw     $t7, 0x0($t7)
/* 0420 */ lw     $a1, 0xB8($a0)
/* 0424 */ sw     $a0, 0x20($sp)
/* 0428 */ lw     $t8, 0x0($t7)
/* 042C */ addiu  $a2, $zero, 0x2
/* 0430 */ lw     $t9, 0x14($t8)  # gDLL_objfsa[4]
/* 0434 */ jalr   $t9
/* 0438 */ nop
/* 043C */ lw     $gp, 0x18($sp)
/* 0440 */ lw     $a0, 0x20($sp)
/* 0444 */ lw     $t9, GOT_text($gp)
/* 0448 */ addiu  $t9, $t9, %lo(DIM2PrisonMammo_updateFocusPoint)
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x18($sp)
/* 0458 */ or     $v0, $zero, $zero
/* 045C */ lw     $ra, 0x1C($sp)
/* 0460 */ addiu  $sp, $sp, 0x20
/* 0464 */ jr     $ra
/* 0468 */ nop

# same code as Sabre_stopMoving: sets all speeds to 0
glabel DIM2PrisonMammo_stopMoving
/* 046C */ lui    $gp, 0x0
/* 0470 */ ori    $gp, $gp, 0x0
/* 0474 */ nop
/* 0478 */ mtc1   $zero, $f0
/* 047C */ nop
/* 0480 */ swc1   $f0, 0x28C($a1)
/* 0484 */ swc1   $f0, 0x27C($a1)
/* 0488 */ swc1   $f0, 0x278($a1)
/* 048C */ swc1   $f0, 0x24($a0)
/* 0490 */ swc1   $f0, 0x28($a0)
/* 0494 */ swc1   $f0, 0x2C($a0)
/* 0498 */ jr     $ra
/* 049C */ nop

# first entry of the logic table; picks the state from the placement and bits 0x224 and 0x2C3
glabel DIM2PrisonMammo_logicChoose
/* 04A0 */ lui    $gp, 0x0
/* 04A4 */ ori    $gp, $gp, 0x0
/* 04A8 */ nop
/* 04AC */ addiu  $sp, $sp, -0x20
/* 04B0 */ sw     $ra, 0x1C($sp)
/* 04B4 */ sw     $gp, 0x18($sp)
/* 04B8 */ sw     $a1, 0x24($sp)
/* 04BC */ sw     $a2, 0x28($sp)
/* 04C0 */ lw     $v0, 0x4C($a0)
/* 04C4 */ addiu  $at, $zero, 0x1
/* 04C8 */ lb     $v1, 0x19($v0)
/* 04CC */ beqz   $v1, .L4E4
/* 04D0 */ nop
/* 04D4 */ beq    $v1, $at, .L50C
/* 04D8 */ or     $v0, $zero, $zero
/* 04DC */ b      .L534
/* 04E0 */ nop
.L4E4:
/* 04E4 */ lw     $t9, GOT_bitTableGet($gp)
/* 04E8 */ addiu  $a0, $zero, 0x224
/* 04EC */ jalr   $t9
/* 04F0 */ nop
/* 04F4 */ beqz   $v0, .L504
/* 04F8 */ lw     $gp, 0x18($sp)
/* 04FC */ b      .L534
/* 0500 */ addiu  $v0, $zero, 0x3
.L504:
/* 0504 */ b      .L534
/* 0508 */ addiu  $v0, $zero, 0x2
.L50C:
/* 050C */ lw     $t9, GOT_bitTableGet($gp)
/* 0510 */ addiu  $a0, $zero, 0x2C3
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ beqz   $v0, .L52C
/* 0520 */ lw     $gp, 0x18($sp)
/* 0524 */ b      .L534
/* 0528 */ addiu  $v0, $zero, 0x3
.L52C:
/* 052C */ b      .L534
/* 0530 */ addiu  $v0, $zero, 0x3
.L534:
/* 0534 */ lw     $ra, 0x1C($sp)
/* 0538 */ addiu  $sp, $sp, 0x20
/* 053C */ jr     $ra
/* 0540 */ nop

# animation 5; sets bit 0x223 when the player presses A at it
glabel DIM2PrisonMammo_stateTalkable
/* 0544 */ lui    $gp, 0x0
/* 0548 */ ori    $gp, $gp, 0x0
/* 054C */ nop
/* 0550 */ addiu  $sp, $sp, -0x28
/* 0554 */ sw     $s0, 0x14($sp)
/* 0558 */ or     $s0, $a0, $zero
/* 055C */ sw     $ra, 0x1C($sp)
/* 0560 */ sw     $gp, 0x18($sp)
/* 0564 */ sw     $a2, 0x30($sp)
/* 0568 */ lw     $t9, GOT_text($gp)
/* 056C */ lw     $t6, 0xB8($s0)
/* 0570 */ sw     $a1, 0x2C($sp)
/* 0574 */ addiu  $t9, $t9, %lo(DIM2PrisonMammo_stopMoving)
/* 0578 */ or     $a0, $s0, $zero
/* 057C */ jalr   $t9
/* 0580 */ sw     $t6, 0x24($sp)
/* 0584 */ lw     $a1, 0x2C($sp)
/* 0588 */ lui    $at, 0x20
/* 058C */ lw     $gp, 0x18($sp)
/* 0590 */ lw     $t7, 0x0($a1)
/* 0594 */ lb     $t9, 0x272($a1)
/* 0598 */ or     $t8, $t7, $at
/* 059C */ beqz   $t9, .L5FC
/* 05A0 */ sw     $t8, 0x0($a1)
/* 05A4 */ lw     $at, GOT_ro($gp)
/* 05A8 */ or     $a0, $s0, $zero
/* 05AC */ lwc1   $f4, %lo(ro_4)($at)
/* 05B0 */ addiu  $at, $zero, 0x5
/* 05B4 */ swc1   $f4, 0x298($a1)
/* 05B8 */ lh     $t0, 0xA0($s0)
/* 05BC */ beq    $t0, $at, .L5DC
/* 05C0 */ nop
/* 05C4 */ lw     $t9, GOT_objSetAnim($gp)
/* 05C8 */ addiu  $a1, $zero, 0x5
/* 05CC */ addiu  $a2, $zero, 0x0
/* 05D0 */ jalr   $t9
/* 05D4 */ or     $a3, $zero, $zero
/* 05D8 */ lw     $gp, 0x18($sp)
.L5DC:
/* 05DC */ lw     $t9, GOT_mathRnd($gp)
/* 05E0 */ addiu  $a0, $zero, 0x4B0
/* 05E4 */ addiu  $a1, $zero, 0x960
/* 05E8 */ jalr   $t9
/* 05EC */ nop
/* 05F0 */ lw     $t1, 0x24($sp)
/* 05F4 */ lw     $gp, 0x18($sp)
/* 05F8 */ sh     $v0, 0x370($t1)
.L5FC:
/* 05FC */ lbu    $t2, 0xAF($s0)
/* 0600 */ andi   $t3, $t2, 0x1
/* 0604 */ beql   $t3, $zero, .L640
/* 0608 */ or     $v0, $zero, $zero
/* 060C */ lw     $t9, GOT_bitTableSet($gp)
/* 0610 */ addiu  $a0, $zero, 0x223
/* 0614 */ addiu  $a1, $zero, 0x1
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x18($sp)
/* 0624 */ or     $a0, $zero, $zero
/* 0628 */ ori    $a1, $zero, 0x8000
/* 062C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ lw     $gp, 0x18($sp)
/* 063C */ or     $v0, $zero, $zero
.L640:
/* 0640 */ lw     $ra, 0x1C($sp)
/* 0644 */ lw     $s0, 0x14($sp)
/* 0648 */ addiu  $sp, $sp, 0x28
/* 064C */ jr     $ra
/* 0650 */ nop

# animation 0, cannot be activated (flag 8 in 0xAF)
glabel DIM2PrisonMammo_stateIdle
/* 0654 */ lui    $gp, 0x0
/* 0658 */ ori    $gp, $gp, 0x0
/* 065C */ nop
/* 0660 */ addiu  $sp, $sp, -0x28
/* 0664 */ sw     $s0, 0x14($sp)
/* 0668 */ or     $s0, $a0, $zero
/* 066C */ sw     $ra, 0x1C($sp)
/* 0670 */ sw     $gp, 0x18($sp)
/* 0674 */ sw     $a2, 0x30($sp)
/* 0678 */ lw     $t9, GOT_text($gp)
/* 067C */ lw     $t6, 0xB8($s0)
/* 0680 */ sw     $a1, 0x2C($sp)
/* 0684 */ addiu  $t9, $t9, %lo(DIM2PrisonMammo_stopMoving)
/* 0688 */ or     $a0, $s0, $zero
/* 068C */ jalr   $t9
/* 0690 */ sw     $t6, 0x24($sp)
/* 0694 */ lw     $a1, 0x2C($sp)
/* 0698 */ lui    $at, 0x20
/* 069C */ lw     $gp, 0x18($sp)
/* 06A0 */ lw     $t7, 0x0($a1)
/* 06A4 */ lb     $t9, 0x272($a1)
/* 06A8 */ or     $t8, $t7, $at
/* 06AC */ beqz   $t9, .L708
/* 06B0 */ sw     $t8, 0x0($a1)
/* 06B4 */ lw     $at, GOT_ro($gp)
/* 06B8 */ or     $a0, $s0, $zero
/* 06BC */ lwc1   $f4, %lo(ro_8)($at)
/* 06C0 */ swc1   $f4, 0x298($a1)
/* 06C4 */ lh     $t0, 0xA0($s0)
/* 06C8 */ beqz   $t0, .L6E8
/* 06CC */ nop
/* 06D0 */ lw     $t9, GOT_objSetAnim($gp)
/* 06D4 */ or     $a1, $zero, $zero
/* 06D8 */ addiu  $a2, $zero, 0x0
/* 06DC */ jalr   $t9
/* 06E0 */ or     $a3, $zero, $zero
/* 06E4 */ lw     $gp, 0x18($sp)
.L6E8:
/* 06E8 */ lw     $t9, GOT_mathRnd($gp)
/* 06EC */ addiu  $a0, $zero, 0x4B0
/* 06F0 */ addiu  $a1, $zero, 0x960
/* 06F4 */ jalr   $t9
/* 06F8 */ nop
/* 06FC */ lw     $t1, 0x24($sp)
/* 0700 */ lw     $gp, 0x18($sp)
/* 0704 */ sh     $v0, 0x370($t1)
.L708:
/* 0708 */ lbu    $t2, 0xAF($s0)
/* 070C */ or     $v0, $zero, $zero
/* 0710 */ ori    $t3, $t2, 0x8
/* 0714 */ sb     $t3, 0xAF($s0)
/* 0718 */ lw     $ra, 0x1C($sp)
/* 071C */ lw     $s0, 0x14($sp)
/* 0720 */ jr     $ra
/* 0724 */ addiu  $sp, $sp, 0x28

# plays one of two animations from a table, -1 (state before) when it is over
glabel DIM2PrisonMammo_stateRandomAnim
/* 0728 */ lui    $gp, 0x0
/* 072C */ ori    $gp, $gp, 0x0
/* 0730 */ nop
/* 0734 */ addiu  $sp, $sp, -0x20
/* 0738 */ sw     $s0, 0x14($sp)
/* 073C */ or     $s0, $a1, $zero
/* 0740 */ sw     $ra, 0x1C($sp)
/* 0744 */ sw     $gp, 0x18($sp)
/* 0748 */ sw     $a0, 0x20($sp)
/* 074C */ sw     $a2, 0x28($sp)
/* 0750 */ lw     $t9, GOT_text($gp)
/* 0754 */ lw     $a0, 0x20($sp)
/* 0758 */ or     $a1, $s0, $zero
/* 075C */ addiu  $t9, $t9, %lo(DIM2PrisonMammo_stopMoving)
/* 0760 */ jalr   $t9
/* 0764 */ nop
/* 0768 */ lw     $t6, 0x0($s0)
/* 076C */ lb     $t8, 0x272($s0)
/* 0770 */ lui    $at, 0x20
/* 0774 */ lw     $gp, 0x18($sp)
/* 0778 */ or     $t7, $t6, $at
/* 077C */ beqz   $t8, .L7E0
/* 0780 */ sw     $t7, 0x0($s0)
/* 0784 */ lw     $t9, GOT_mathRnd($gp)
/* 0788 */ or     $a0, $zero, $zero
/* 078C */ addiu  $a1, $zero, 0x1
/* 0790 */ jalr   $t9
/* 0794 */ nop
/* 0798 */ lw     $gp, 0x18($sp)
/* 079C */ sll    $t9, $v0, 2
/* 07A0 */ sll    $t2, $v0, 1
/* 07A4 */ lw     $t0, GOT_data($gp)
/* 07A8 */ lw     $t3, GOT_data($gp)
/* 07AC */ addiu  $a2, $zero, 0x0
/* 07B0 */ addiu  $t0, $t0, %lo(data_4)
/* 07B4 */ addu   $t1, $t9, $t0
/* 07B8 */ lwc1   $f4, 0x0($t1)
/* 07BC */ addiu  $t3, $t3, %lo(data_0)
/* 07C0 */ addu   $t4, $t2, $t3
/* 07C4 */ swc1   $f4, 0x298($s0)
/* 07C8 */ lw     $t9, GOT_objSetAnim($gp)
/* 07CC */ lh     $a1, 0x0($t4)
/* 07D0 */ lw     $a0, 0x20($sp)
/* 07D4 */ jalr   $t9
/* 07D8 */ or     $a3, $zero, $zero
/* 07DC */ lw     $gp, 0x18($sp)
.L7E0:
/* 07E0 */ lb     $t5, 0x33A($s0)
/* 07E4 */ lw     $ra, 0x1C($sp)
/* 07E8 */ or     $v0, $zero, $zero
/* 07EC */ beqz   $t5, .L7FC
/* 07F0 */ nop
/* 07F4 */ b      .L7FC
/* 07F8 */ addiu  $v0, $zero, -0x1
.L7FC:
/* 07FC */ lw     $s0, 0x14($sp)
/* 0800 */ jr     $ra
/* 0804 */ addiu  $sp, $sp, 0x20

# returns 0
glabel DIM2PrisonMammo_emptyState
/* 0808 */ sw     $a0, 0x0($sp)
/* 080C */ sw     $a1, 0x4($sp)
/* 0810 */ sw     $a2, 0x8($sp)
/* 0814 */ or     $v0, $zero, $zero
/* 0818 */ jr     $ra
/* 081C */ nop

dll_rodata
ro_0:
    .word 0x3ECCCCCD  # 0.4f
ro_4:
    .word 0x3BA3D70A  # 0.005f
ro_8:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000

dll_data
data_0:
    .word 0x0103000B
data_4:
    .word 0x3B4B295F  # 0.0031f
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000

dll_bss
bss_0: .space 0x10
bss_10: .space 0x10
