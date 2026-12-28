# DLL 54 (id 0x36): carryable (objects the player can pick up, carry and drop)
# text 0x8D0, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 12, 1, 0
dll_ctor   carryable_ctor
dll_dtor   carryable_dtor
dll_export carryableInit  # 0
dll_export carryableUpdate  # 1
dll_export carryableIsDrawn  # 2
dll_export carryableFree  # 3
dll_export carryableGetState  # 4
dll_export carryableWasPickedUp  # 5
dll_export carryableGetGroundType  # 6
dll_export carryableSetFalls  # 7
dll_export carryableSetCannotDrop  # 8
dll_export carryableCannotDrop  # 9
dll_export carryableSetNoSavePosition  # 10
dll_export carryableDrop  # 11
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import objGetPlayer, 0x14
got_import objHitsClearFlag40, 0x18
got_import D_8008C958, 0x1C
got_import hitTrackGetHeights, 0x20
got_import objHitsSetFlag40, 0x24
got_import joyGetPressed, 0x28
got_import joyMaskButtons, 0x2C
got_import gDLL_amsfx, 0x30
got_import mapSaveObjectPosition, 0x34
got_import objSendMessage, 0x38
got_import objFreeObjectType, 0x3C
dll_gp_relocs
    .word carryableInit
    .word carryableUpdate
    .word carryableFree
    .word carryableDrop
    .word carryableCheckPickup
dll_data_relocs
dll_got_end

dll_text

glabel carryable_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel carryable_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Adds the object to group 0x12 and sets a value.
# export 0
glabel carryableInit
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a1, 0x24($sp)
/* 0034 */ sw     $a2, 0x28($sp)
/* 0038 */ lw     $t9, GOT_objAddObjectType($gp)
/* 003C */ addiu  $a1, $zero, 0x12
/* 0040 */ jalr   $t9
/* 0044 */ nop
/* 0048 */ lh     $t6, 0x2A($sp)
/* 004C */ lw     $t7, 0x24($sp)
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ sh     $t6, 0x2($t7)
/* 0058 */ lw     $ra, 0x1C($sp)
/* 005C */ jr     $ra
/* 0060 */ addiu  $sp, $sp, 0x20

# Pick up, fall to the ground, carry and drop with the A button.
# export 1
glabel carryableUpdate
/* 0064 */ lui    $gp, 0x0
/* 0068 */ ori    $gp, $gp, 0x0
/* 006C */ nop
/* 0070 */ addiu  $sp, $sp, -0x70
/* 0074 */ sw     $s1, 0x2C($sp)
/* 0078 */ or     $s1, $a0, $zero
/* 007C */ sw     $ra, 0x34($sp)
/* 0080 */ sw     $gp, 0x30($sp)
/* 0084 */ sw     $s0, 0x28($sp)
/* 0088 */ lw     $s0, 0xB8($s1)
/* 008C */ lbu    $t6, 0x7($s0)
/* 0090 */ sb     $zero, 0x8($s0)
/* 0094 */ andi   $t7, $t6, 0xFFFE
/* 0098 */ sb     $t7, 0x7($s0)
/* 009C */ lw     $t9, GOT_objGetPlayer($gp)
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ lb     $t8, 0x5($s0)
/* 00AC */ lw     $gp, 0x30($sp)
/* 00B0 */ or     $a1, $v0, $zero
/* 00B4 */ bnez   $t8, .L448
/* 00B8 */ nop
/* 00BC */ lw     $t9, GOT_text($gp)
/* 00C0 */ or     $a0, $s1, $zero
/* 00C4 */ or     $a2, $s0, $zero
/* 00C8 */ addiu  $t9, $t9, %lo(carryableCheckPickup)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lw     $gp, 0x30($sp)
/* 00D8 */ sb     $v0, 0x5($s0)
/* 00DC */ lb     $t9, 0x5($s0)
/* 00E0 */ beql   $t9, $zero, .L100
/* 00E4 */ lw     $t6, 0xE0($s1)
/* 00E8 */ lbu    $t3, 0x7($s0)
/* 00EC */ addiu  $t5, $zero, 0x1
/* 00F0 */ sb     $t5, 0x6($s0)
/* 00F4 */ ori    $t4, $t3, 0x1
/* 00F8 */ sb     $t4, 0x7($s0)
/* 00FC */ lw     $t6, 0xE0($s1)
.L100:
/* 0100 */ bnel   $t6, $zero, .L5C8
/* 0104 */ lb     $v0, 0x5($s0)
/* 0108 */ lw     $t9, GOT_objHitsClearFlag40($gp)
/* 010C */ or     $a0, $s1, $zero
/* 0110 */ jalr   $t9
/* 0114 */ nop
/* 0118 */ lbu    $t7, 0xAF($s1)
/* 011C */ lw     $gp, 0x30($sp)
/* 0120 */ or     $a0, $s1, $zero
/* 0124 */ andi   $t8, $t7, 0xFFF7
/* 0128 */ sb     $t8, 0xAF($s1)
/* 012C */ lbu    $t9, 0x7($s0)
/* 0130 */ addiu  $t4, $sp, 0x58
/* 0134 */ addiu  $t5, $zero, 0x1
/* 0138 */ andi   $t3, $t9, 0x2
/* 013C */ bnez   $t3, .L17C
/* 0140 */ nop
/* 0144 */ lw     $v0, GOT_D_8008C958($gp)
/* 0148 */ lw     $at, GOT_ro($gp)
/* 014C */ lwc1   $f10, 0x28($s1)
/* 0150 */ lwc1   $f6, 0x0($v0)
/* 0154 */ lwc1   $f4, %lo(ro_0)($at)
/* 0158 */ mul.s  $f8, $f4, $f6
/* 015C */ sub.s  $f18, $f10, $f8
/* 0160 */ lwc1   $f8, 0x10($s1)
/* 0164 */ swc1   $f18, 0x28($s1)
/* 0168 */ lwc1   $f4, 0x28($s1)
/* 016C */ lwc1   $f6, 0x0($v0)
/* 0170 */ mul.s  $f10, $f4, $f6
/* 0174 */ add.s  $f18, $f8, $f10
/* 0178 */ swc1   $f18, 0x10($s1)
.L17C:
/* 017C */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 0180 */ lw     $a1, 0xC($s1)
/* 0184 */ lw     $a2, 0x10($s1)
/* 0188 */ lw     $a3, 0x14($s1)
/* 018C */ sw     $t5, 0x18($sp)
/* 0190 */ sw     $zero, 0x14($sp)
/* 0194 */ jalr   $t9
/* 0198 */ sw     $t4, 0x10($sp)
/* 019C */ lw     $gp, 0x30($sp)
/* 01A0 */ or     $t0, $v0, $zero
/* 01A4 */ or     $t2, $zero, $zero
/* 01A8 */ blez   $v0, .L228
/* 01AC */ or     $a3, $zero, $zero
/* 01B0 */ lui    $at, 0x4220
/* 01B4 */ mtc1   $at, $f2
/* 01B8 */ lw     $a1, 0x58($sp)
/* 01BC */ addiu  $v1, $zero, 0xE
.L1C0:
/* 01C0 */ lw     $a0, 0x0($a1)
/* 01C4 */ addiu  $a3, $a3, 0x1
/* 01C8 */ slt    $at, $a3, $t0
/* 01CC */ lb     $t6, 0x14($a0)
/* 01D0 */ beq    $v1, $t6, .L21C
/* 01D4 */ nop
/* 01D8 */ lwc1   $f12, 0x10($s1)
/* 01DC */ lwc1   $f0, 0x0($a0)
/* 01E0 */ c.lt.s $f12, $f0
/* 01E4 */ nop
/* 01E8 */ bc1f   .L21C
/* 01EC */ nop
/* 01F0 */ sub.s  $f4, $f0, $f2
/* 01F4 */ c.lt.s $f4, $f12
/* 01F8 */ nop
/* 01FC */ bc1f   .L21C
/* 0200 */ nop
/* 0204 */ mtc1   $zero, $f16
/* 0208 */ lw     $t2, 0x10($a0)
/* 020C */ swc1   $f0, 0x10($s1)
/* 0210 */ or     $a3, $zero, $zero
/* 0214 */ b      .L228
/* 0218 */ swc1   $f16, 0x28($s1)
.L21C:
/* 021C */ bnez   $at, .L1C0
/* 0220 */ addiu  $a1, $a1, 0x4
/* 0224 */ or     $a3, $zero, $zero
.L228:
/* 0228 */ mtc1   $zero, $f16
/* 022C */ blez   $v0, .L418
/* 0230 */ andi   $v1, $v0, 0x3
/* 0234 */ beqz   $v1, .L2AC
/* 0238 */ or     $a1, $v1, $zero
/* 023C */ lui    $at, 0x40A0
/* 0240 */ mtc1   $at, $f14
/* 0244 */ sll    $a2, $a3, 2
.L248:
/* 0248 */ lw     $t7, 0x58($sp)
/* 024C */ lwc1   $f6, 0x10($s1)
/* 0250 */ addiu  $a3, $a3, 0x1
/* 0254 */ addu   $t8, $t7, $a2
/* 0258 */ lw     $a0, 0x0($t8)
/* 025C */ lwc1   $f8, 0x0($a0)
/* 0260 */ sub.s  $f2, $f6, $f8
/* 0264 */ c.lt.s $f2, $f16
/* 0268 */ mov.s  $f0, $f2
/* 026C */ bc1fl  .L27C
/* 0270 */ c.lt.s $f0, $f14
/* 0274 */ neg.s  $f0, $f2
/* 0278 */ c.lt.s $f0, $f14
.L27C:
/* 027C */ nop
/* 0280 */ bc1f   .L2A0
/* 0284 */ nop
/* 0288 */ lb     $v1, 0x14($a0)
/* 028C */ lbu    $t9, 0x8($s0)
/* 0290 */ slt    $at, $t9, $v1
/* 0294 */ beqz   $at, .L2A0
/* 0298 */ nop
/* 029C */ sb     $v1, 0x8($s0)
.L2A0:
/* 02A0 */ bne    $a1, $a3, .L248
/* 02A4 */ addiu  $a2, $a2, 0x4
/* 02A8 */ beq    $a3, $v0, .L418
.L2AC:
/* 02AC */ lui    $at, 0x40A0
/* 02B0 */ mtc1   $at, $f14
/* 02B4 */ sll    $a2, $a3, 2
/* 02B8 */ sll    $t1, $t0, 2
/* 02BC */ lw     $t3, 0x58($sp)
.L2C0:
/* 02C0 */ lwc1   $f12, 0x10($s1)
/* 02C4 */ addu   $a1, $t3, $a2
/* 02C8 */ lw     $a0, 0x0($a1)
/* 02CC */ lwc1   $f10, 0x0($a0)
/* 02D0 */ sub.s  $f2, $f12, $f10
/* 02D4 */ c.lt.s $f2, $f16
/* 02D8 */ mov.s  $f0, $f2
/* 02DC */ bc1fl  .L2EC
/* 02E0 */ c.lt.s $f0, $f14
/* 02E4 */ neg.s  $f0, $f2
/* 02E8 */ c.lt.s $f0, $f14
.L2EC:
/* 02EC */ nop
/* 02F0 */ bc1fl  .L320
/* 02F4 */ lw     $v0, 0x4($a1)
/* 02F8 */ lb     $v1, 0x14($a0)
/* 02FC */ lbu    $t4, 0x8($s0)
/* 0300 */ slt    $at, $t4, $v1
/* 0304 */ beql   $at, $zero, .L320
/* 0308 */ lw     $v0, 0x4($a1)
/* 030C */ sb     $v1, 0x8($s0)
/* 0310 */ lw     $t5, 0x58($sp)
/* 0314 */ lwc1   $f12, 0x10($s1)
/* 0318 */ addu   $a1, $t5, $a2
/* 031C */ lw     $v0, 0x4($a1)
.L320:
/* 0320 */ lwc1   $f18, 0x0($v0)
/* 0324 */ sub.s  $f0, $f12, $f18
/* 0328 */ c.lt.s $f0, $f16
/* 032C */ nop
/* 0330 */ bc1fl  .L340
/* 0334 */ c.lt.s $f0, $f14
/* 0338 */ neg.s  $f0, $f0
/* 033C */ c.lt.s $f0, $f14
.L340:
/* 0340 */ nop
/* 0344 */ bc1fl  .L374
/* 0348 */ lw     $v0, 0x8($a1)
/* 034C */ lb     $v1, 0x14($v0)
/* 0350 */ lbu    $t6, 0x8($s0)
/* 0354 */ slt    $at, $t6, $v1
/* 0358 */ beql   $at, $zero, .L374
/* 035C */ lw     $v0, 0x8($a1)
/* 0360 */ sb     $v1, 0x8($s0)
/* 0364 */ lw     $t7, 0x58($sp)
/* 0368 */ lwc1   $f12, 0x10($s1)
/* 036C */ addu   $a1, $t7, $a2
/* 0370 */ lw     $v0, 0x8($a1)
.L374:
/* 0374 */ lwc1   $f4, 0x0($v0)
/* 0378 */ sub.s  $f0, $f12, $f4
/* 037C */ c.lt.s $f0, $f16
/* 0380 */ nop
/* 0384 */ bc1fl  .L394
/* 0388 */ c.lt.s $f0, $f14
/* 038C */ neg.s  $f0, $f0
/* 0390 */ c.lt.s $f0, $f14
.L394:
/* 0394 */ nop
/* 0398 */ bc1fl  .L3C8
/* 039C */ lw     $v0, 0xC($a1)
/* 03A0 */ lb     $v1, 0x14($v0)
/* 03A4 */ lbu    $t8, 0x8($s0)
/* 03A8 */ slt    $at, $t8, $v1
/* 03AC */ beql   $at, $zero, .L3C8
/* 03B0 */ lw     $v0, 0xC($a1)
/* 03B4 */ sb     $v1, 0x8($s0)
/* 03B8 */ lw     $t9, 0x58($sp)
/* 03BC */ lwc1   $f12, 0x10($s1)
/* 03C0 */ addu   $a1, $t9, $a2
/* 03C4 */ lw     $v0, 0xC($a1)
.L3C8:
/* 03C8 */ addiu  $a2, $a2, 0x10
/* 03CC */ lwc1   $f6, 0x0($v0)
/* 03D0 */ sub.s  $f0, $f12, $f6
/* 03D4 */ c.lt.s $f0, $f16
/* 03D8 */ nop
/* 03DC */ bc1fl  .L3EC
/* 03E0 */ c.lt.s $f0, $f14
/* 03E4 */ neg.s  $f0, $f0
/* 03E8 */ c.lt.s $f0, $f14
.L3EC:
/* 03EC */ nop
/* 03F0 */ bc1f   .L410
/* 03F4 */ nop
/* 03F8 */ lb     $v1, 0x14($v0)
/* 03FC */ lbu    $t3, 0x8($s0)
/* 0400 */ slt    $at, $t3, $v1
/* 0404 */ beqz   $at, .L410
/* 0408 */ nop
/* 040C */ sb     $v1, 0x8($s0)
.L410:
/* 0410 */ bnel   $a2, $t1, .L2C0
/* 0414 */ lw     $t3, 0x58($sp)
.L418:
/* 0418 */ beql   $t2, $zero, .L5C8
/* 041C */ lb     $v0, 0x5($s0)
/* 0420 */ lw     $v0, 0x58($t2)
/* 0424 */ lb     $t4, 0x10F($v0)
/* 0428 */ sll    $t5, $t4, 2
/* 042C */ addu   $t6, $v0, $t5
/* 0430 */ sw     $s1, 0x100($t6)
/* 0434 */ lw     $v0, 0x58($t2)
/* 0438 */ lb     $t7, 0x10F($v0)
/* 043C */ addiu  $t8, $t7, 0x1
/* 0440 */ b      .L5C4
/* 0444 */ sb     $t8, 0x10F($v0)
.L448:
/* 0448 */ lw     $t9, GOT_objHitsSetFlag40($gp)
/* 044C */ or     $a0, $s1, $zero
/* 0450 */ sw     $a1, 0x6C($sp)
/* 0454 */ jalr   $t9
/* 0458 */ nop
/* 045C */ lbu    $t9, 0xAF($s1)
/* 0460 */ lw     $gp, 0x30($sp)
/* 0464 */ or     $a0, $zero, $zero
/* 0468 */ ori    $t3, $t9, 0x8
/* 046C */ sb     $t3, 0xAF($s1)
/* 0470 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ andi   $t4, $v0, 0x8000
/* 0480 */ beqz   $t4, .L510
/* 0484 */ lw     $gp, 0x30($sp)
/* 0488 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 048C */ or     $a0, $zero, $zero
/* 0490 */ ori    $a1, $zero, 0x8000
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lbu    $t5, 0x7($s0)
/* 04A0 */ lw     $gp, 0x30($sp)
/* 04A4 */ lw     $a0, 0x6C($sp)
/* 04A8 */ andi   $t6, $t5, 0x4
/* 04AC */ bnez   $t6, .L4D0
/* 04B0 */ nop
/* 04B4 */ lw     $t7, 0x68($a0)
/* 04B8 */ lw     $t8, 0x0($t7)
/* 04BC */ lw     $t9, 0xC8($t8)
/* 04C0 */ jalr   $t9
/* 04C4 */ nop
/* 04C8 */ bnez   $v0, .L50C
/* 04CC */ lw     $gp, 0x30($sp)
.L4D0:
/* 04D0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 04D4 */ sw     $zero, 0x10($sp)
/* 04D8 */ sw     $zero, 0x14($sp)
/* 04DC */ lw     $t3, 0x0($t3)
/* 04E0 */ sw     $zero, 0x18($sp)
/* 04E4 */ lw     $a0, 0x6C($sp)
/* 04E8 */ lw     $t4, 0x0($t3)
/* 04EC */ addiu  $a1, $zero, 0x912
/* 04F0 */ addiu  $a2, $zero, 0x7F
/* 04F4 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 04F8 */ or     $a3, $zero, $zero
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ b      .L510
/* 0508 */ lw     $gp, 0x30($sp)
.L50C:
/* 050C */ sb     $zero, 0x6($s0)
.L510:
/* 0510 */ lw     $t5, 0xE0($s1)
/* 0514 */ addiu  $at, $zero, 0x1
/* 0518 */ addiu  $t6, $zero, 0x2
/* 051C */ bnel   $t5, $at, .L52C
/* 0520 */ lb     $t7, 0x5($s0)
/* 0524 */ sb     $t6, 0x5($s0)
/* 0528 */ lb     $t7, 0x5($s0)
.L52C:
/* 052C */ addiu  $at, $zero, 0x2
/* 0530 */ bnel   $t7, $at, .L590
/* 0534 */ lb     $t9, 0x6($s0)
/* 0538 */ lw     $t8, 0xE0($s1)
/* 053C */ bnel   $t8, $zero, .L590
/* 0540 */ lb     $t9, 0x6($s0)
/* 0544 */ lbu    $t3, 0x7($s0)
/* 0548 */ sb     $zero, 0x5($s0)
/* 054C */ sb     $zero, 0x6($s0)
/* 0550 */ andi   $t4, $t3, 0x8
/* 0554 */ bnez   $t4, .L58C
/* 0558 */ lui    $at, 0x4120
/* 055C */ lwc1   $f8, 0x10($s1)
/* 0560 */ mtc1   $at, $f10
/* 0564 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0568 */ lwc1   $f4, 0x14($s1)
/* 056C */ add.s  $f18, $f8, $f10
/* 0570 */ lw     $a0, 0x4C($s1)
/* 0574 */ lb     $a1, 0xAC($s1)
/* 0578 */ lw     $a2, 0xC($s1)
/* 057C */ mfc1   $a3, $f18
/* 0580 */ jalr   $t9
/* 0584 */ swc1   $f4, 0x10($sp)
/* 0588 */ lw     $gp, 0x30($sp)
.L58C:
/* 058C */ lb     $t9, 0x6($s0)
.L590:
/* 0590 */ lui    $a1, 0x10
/* 0594 */ ori    $a1, $a1, 0x8
/* 0598 */ beqz   $t9, .L5C4
/* 059C */ lw     $a0, 0x6C($sp)
/* 05A0 */ lh     $t5, 0x2($s0)
/* 05A4 */ lh     $t7, 0x0($s0)
/* 05A8 */ lw     $t9, GOT_objSendMessage($gp)
/* 05AC */ sll    $t6, $t5, 16
/* 05B0 */ andi   $t8, $t7, 0xFFFF
/* 05B4 */ or     $a3, $t6, $t8
/* 05B8 */ jalr   $t9
/* 05BC */ or     $a2, $s1, $zero
/* 05C0 */ lw     $gp, 0x30($sp)
.L5C4:
/* 05C4 */ lb     $v0, 0x5($s0)
.L5C8:
/* 05C8 */ lw     $ra, 0x34($sp)
/* 05CC */ lw     $s0, 0x28($sp)
/* 05D0 */ lw     $s1, 0x2C($sp)
/* 05D4 */ jr     $ra
/* 05D8 */ addiu  $sp, $sp, 0x70

# Is the object to be drawn while carried?
# export 2
glabel carryableIsDrawn
/* 05DC */ lw     $t6, 0x50($a0)
/* 05E0 */ addiu  $at, $zero, 0x2
/* 05E4 */ lh     $t7, 0x48($t6)
/* 05E8 */ bnel   $t7, $at, .L62C
/* 05EC */ lw     $t3, 0xE0($a0)
/* 05F0 */ lh     $t8, 0xB4($a0)
/* 05F4 */ addiu  $at, $zero, -0x1
/* 05F8 */ bnel   $t8, $at, .L61C
/* 05FC */ lw     $v0, 0x64($a0)
/* 0600 */ lw     $v0, 0x64($a0)
/* 0604 */ addiu  $at, $zero, -0x1001
/* 0608 */ lw     $t9, 0x30($v0)
/* 060C */ and    $t0, $t9, $at
/* 0610 */ b      .L628
/* 0614 */ sw     $t0, 0x30($v0)
/* 0618 */ lw     $v0, 0x64($a0)
.L61C:
/* 061C */ lw     $t1, 0x30($v0)
/* 0620 */ ori    $t2, $t1, 0x1000
/* 0624 */ sw     $t2, 0x30($v0)
.L628:
/* 0628 */ lw     $t3, 0xE0($a0)
.L62C:
/* 062C */ addiu  $at, $zero, -0x1
/* 0630 */ beqz   $t3, .L648
/* 0634 */ nop
/* 0638 */ beql   $a1, $at, .L65C
/* 063C */ addiu  $v0, $zero, 0x1
/* 0640 */ jr     $ra
/* 0644 */ or     $v0, $zero, $zero
.L648:
/* 0648 */ bnel   $a1, $zero, .L65C
/* 064C */ addiu  $v0, $zero, 0x1
/* 0650 */ jr     $ra
/* 0654 */ or     $v0, $zero, $zero
/* 0658 */ addiu  $v0, $zero, 0x1
.L65C:
/* 065C */ jr     $ra
/* 0660 */ nop

# Takes the object out of group 0x12.
# export 3
glabel carryableFree
/* 0664 */ lui    $gp, 0x0
/* 0668 */ ori    $gp, $gp, 0x0
/* 066C */ nop
/* 0670 */ addiu  $sp, $sp, -0x20
/* 0674 */ sw     $ra, 0x1C($sp)
/* 0678 */ sw     $gp, 0x18($sp)
/* 067C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0680 */ addiu  $a1, $zero, 0x12
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ lw     $gp, 0x18($sp)
/* 0690 */ lw     $ra, 0x1C($sp)
/* 0694 */ addiu  $sp, $sp, 0x20
/* 0698 */ jr     $ra
/* 069C */ nop

# 0 lying, not 0 picked up or carried
# export 4
glabel carryableGetState
/* 06A0 */ lb     $v0, 0x5($a0)
/* 06A4 */ jr     $ra
/* 06A8 */ nop

# was the object picked up in this frame?
# export 5
glabel carryableWasPickedUp
/* 06AC */ lbu    $v0, 0x7($a0)
/* 06B0 */ andi   $t6, $v0, 0x1
/* 06B4 */ or     $v0, $t6, $zero
/* 06B8 */ jr     $ra
/* 06BC */ nop

# highest ground type below the lying object, from the track
# export 6
glabel carryableGetGroundType
/* 06C0 */ lbu    $v0, 0x8($a0)
/* 06C4 */ jr     $ra
/* 06C8 */ nop

# Does it fall to the ground?
# export 7
glabel carryableSetFalls
/* 06CC */ sw     $a1, 0x4($sp)
/* 06D0 */ andi   $t6, $a1, 0xFF
/* 06D4 */ or     $a1, $t6, $zero
/* 06D8 */ beql   $a1, $zero, .L6F4
/* 06DC */ lbu    $t9, 0x7($a0)
/* 06E0 */ lbu    $t7, 0x7($a0)
/* 06E4 */ andi   $t8, $t7, 0xFFFD
/* 06E8 */ jr     $ra
/* 06EC */ sb     $t8, 0x7($a0)
/* 06F0 */ lbu    $t9, 0x7($a0)
.L6F4:
/* 06F4 */ ori    $t0, $t9, 0x2
/* 06F8 */ sb     $t0, 0x7($a0)
/* 06FC */ jr     $ra
/* 0700 */ nop

# while set the A button only plays the refusal sound 0x912
# export 8
glabel carryableSetCannotDrop
/* 0704 */ sw     $a1, 0x4($sp)
/* 0708 */ andi   $t6, $a1, 0xFF
/* 070C */ or     $a1, $t6, $zero
/* 0710 */ beql   $a1, $zero, .L72C
/* 0714 */ lbu    $t9, 0x7($a0)
/* 0718 */ lbu    $t7, 0x7($a0)
/* 071C */ ori    $t8, $t7, 0x4
/* 0720 */ jr     $ra
/* 0724 */ sb     $t8, 0x7($a0)
/* 0728 */ lbu    $t9, 0x7($a0)
.L72C:
/* 072C */ andi   $t0, $t9, 0xFFFB
/* 0730 */ sb     $t0, 0x7($a0)
/* 0734 */ jr     $ra
/* 0738 */ nop

# reads this flag
# export 9
glabel carryableCannotDrop
/* 073C */ lbu    $t6, 0x7($a0)
/* 0740 */ or     $v0, $zero, $zero
/* 0744 */ andi   $t7, $t6, 0x4
/* 0748 */ beqz   $t7, .L758
/* 074C */ nop
/* 0750 */ jr     $ra
/* 0754 */ addiu  $v0, $zero, 0x1
.L758:
/* 0758 */ jr     $ra
/* 075C */ nop

# while set the place where the object is put down is not stored in the map state; barrels set it
# export 10
glabel carryableSetNoSavePosition
/* 0760 */ sw     $a1, 0x4($sp)
/* 0764 */ andi   $t6, $a1, 0xFF
/* 0768 */ or     $a1, $t6, $zero
/* 076C */ beql   $a1, $zero, .L788
/* 0770 */ lbu    $t9, 0x7($a0)
/* 0774 */ lbu    $t7, 0x7($a0)
/* 0778 */ ori    $t8, $t7, 0x8
/* 077C */ jr     $ra
/* 0780 */ sb     $t8, 0x7($a0)
/* 0784 */ lbu    $t9, 0x7($a0)
.L788:
/* 0788 */ andi   $t0, $t9, 0xFFF7
/* 078C */ sb     $t0, 0x7($a0)
/* 0790 */ jr     $ra
/* 0794 */ nop

# Makes the player let go of the object.
# export 11
glabel carryableDrop
/* 0798 */ lui    $gp, 0x0
/* 079C */ ori    $gp, $gp, 0x0
/* 07A0 */ nop
/* 07A4 */ addiu  $sp, $sp, -0x28
/* 07A8 */ sw     $ra, 0x1C($sp)
/* 07AC */ sw     $gp, 0x18($sp)
/* 07B0 */ sw     $a0, 0x28($sp)
/* 07B4 */ sw     $a1, 0x2C($sp)
/* 07B8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $t6, 0x2C($sp)
/* 07C8 */ lw     $gp, 0x18($sp)
/* 07CC */ or     $a0, $v0, $zero
/* 07D0 */ sb     $zero, 0x5($t6)
/* 07D4 */ sw     $v0, 0x24($sp)
/* 07D8 */ lw     $t7, 0x68($v0)
/* 07DC */ addiu  $a1, $sp, 0x20
/* 07E0 */ lw     $t8, 0x0($t7)
/* 07E4 */ lw     $t9, 0x2C($t8)
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $t0, 0x20($sp)
/* 07F4 */ lw     $t1, 0x28($sp)
/* 07F8 */ lw     $gp, 0x18($sp)
/* 07FC */ lw     $a2, 0x24($sp)
/* 0800 */ bnel   $t0, $t1, .L82C
/* 0804 */ lw     $ra, 0x1C($sp)
/* 0808 */ lw     $t2, 0x68($a2)
/* 080C */ or     $a0, $a2, $zero
/* 0810 */ or     $a1, $zero, $zero
/* 0814 */ lw     $t3, 0x0($t2)
/* 0818 */ lw     $t9, 0x30($t3)
/* 081C */ jalr   $t9
/* 0820 */ nop
/* 0824 */ lw     $gp, 0x18($sp)
/* 0828 */ lw     $ra, 0x1C($sp)
.L82C:
/* 082C */ addiu  $sp, $sp, 0x28
/* 0830 */ jr     $ra
/* 0834 */ nop

# Was the A button pressed next to the object?
glabel carryableCheckPickup
/* 0838 */ lui    $gp, 0x0
/* 083C */ ori    $gp, $gp, 0x0
/* 0840 */ nop
/* 0844 */ addiu  $sp, $sp, -0x20
/* 0848 */ sw     $ra, 0x1C($sp)
/* 084C */ sw     $gp, 0x18($sp)
/* 0850 */ sw     $a1, 0x24($sp)
/* 0854 */ lbu    $t7, 0xD4($a0)
/* 0858 */ lw     $t6, 0x78($a0)
/* 085C */ addiu  $at, $zero, 0x6
/* 0860 */ sll    $t8, $t7, 2
/* 0864 */ addu   $t8, $t8, $t7
/* 0868 */ addu   $t9, $t6, $t8
/* 086C */ lbu    $t0, 0x4($t9)
/* 0870 */ or     $v1, $zero, $zero
/* 0874 */ andi   $t1, $t0, 0xF
/* 0878 */ bnel   $t1, $at, .L8C0
/* 087C */ or     $v0, $v1, $zero
/* 0880 */ lbu    $t2, 0xAF($a0)
/* 0884 */ andi   $t3, $t2, 0x1
/* 0888 */ beql   $t3, $zero, .L8C0
/* 088C */ or     $v0, $v1, $zero
/* 0890 */ lw     $t4, 0xE0($a0)
/* 0894 */ bnel   $t4, $zero, .L8C0
/* 0898 */ or     $v0, $v1, $zero
/* 089C */ sh     $zero, 0x0($a2)
/* 08A0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 08A4 */ or     $a0, $zero, $zero
/* 08A8 */ ori    $a1, $zero, 0x8000
/* 08AC */ jalr   $t9
/* 08B0 */ nop
/* 08B4 */ lw     $gp, 0x18($sp)
/* 08B8 */ addiu  $v1, $zero, 0x1
/* 08BC */ or     $v0, $v1, $zero
.L8C0:
/* 08C0 */ lw     $ra, 0x1C($sp)
/* 08C4 */ addiu  $sp, $sp, 0x20
/* 08C8 */ jr     $ra
/* 08CC */ nop

dll_rodata
ro_0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
