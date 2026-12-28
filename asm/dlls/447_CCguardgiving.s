# DLL 447 (id 0x80EE): CCguardgiving (objects: CCguardgiving)
# text 0x710, rodata 0x20, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CCguardgiving_ctor
dll_dtor   CCguardgiving_dtor
dll_export CCguardgiving_setup  # 0
dll_export CCguardgiving_control  # 1
dll_export CCguardgiving_update  # 2
dll_export CCguardgiving_print  # 3
dll_export CCguardgiving_free  # 4
dll_export CCguardgiving_getModelFlags  # 5
dll_export CCguardgiving_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objFindNearestInGroup, 0x14
got_import objSetTargetArea, 0x18
got_import gDLL_animseq, 0x1C
got_import objIsActivated, 0x20
got_import gDLL_hud, 0x24
got_import bitTableSet, 0x28
got_import objGetPlayer, 0x2C
got_import objUpdateDefPoints, 0x30
dll_gp_relocs
    .word CCguardgiving_setup
    .word CCguardgiving_control
    .word CCguardgiving_update
dll_data_relocs
dll_got_end

dll_text

glabel CCguardgiving_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CCguardgiving_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CCguardgiving_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $a1, 0x2C($sp)
/* 002C */ or     $a1, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $a0, 0x28($sp)
/* 003C */ sw     $a2, 0x30($sp)
/* 0040 */ lw     $v1, 0xB8($a1)
/* 0044 */ addiu  $a0, $zero, 0x82F
/* 0048 */ sw     $zero, 0x4($v1)
/* 004C */ lw     $t9, GOT_bitTableGet($gp)
/* 0050 */ sw     $v1, 0x24($sp)
/* 0054 */ jalr   $t9
/* 0058 */ nop
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ beqz   $v0, .L7C
/* 0064 */ lw     $v1, 0x24($sp)
/* 0068 */ addiu  $t6, $zero, 0x4
/* 006C */ addiu  $t7, $zero, 0x1
/* 0070 */ sb     $t6, 0x0($v1)
/* 0074 */ b      .LB8
/* 0078 */ sb     $t7, 0x1($v1)
.L7C:
/* 007C */ lw     $t9, GOT_bitTableGet($gp)
/* 0080 */ addiu  $a0, $zero, 0x88
/* 0084 */ sw     $v1, 0x24($sp)
/* 0088 */ jalr   $t9
/* 008C */ nop
/* 0090 */ lw     $gp, 0x18($sp)
/* 0094 */ beqz   $v0, .LB0
/* 0098 */ lw     $v1, 0x24($sp)
/* 009C */ addiu  $t8, $zero, 0x2
/* 00A0 */ addiu  $t9, $zero, 0x1
/* 00A4 */ sb     $t8, 0x0($v1)
/* 00A8 */ b      .LB8
/* 00AC */ sb     $t9, 0x1($v1)
.LB0:
/* 00B0 */ sb     $zero, 0x0($v1)
/* 00B4 */ sb     $zero, 0x1($v1)
.LB8:
/* 00B8 */ sb     $zero, 0x2($v1)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x28
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 1
glabel CCguardgiving_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x48
/* 00DC */ sw     $s0, 0x20($sp)
/* 00E0 */ or     $s0, $a0, $zero
/* 00E4 */ sw     $ra, 0x2C($sp)
/* 00E8 */ sw     $gp, 0x28($sp)
/* 00EC */ sw     $s1, 0x24($sp)
/* 00F0 */ lui    $at, 0x42C8
/* 00F4 */ mtc1   $at, $f4
/* 00F8 */ nop
/* 00FC */ swc1   $f4, 0x44($sp)
/* 0100 */ lw     $s1, 0xB8($s0)
/* 0104 */ lw     $v0, 0x4($s1)
/* 0108 */ bnel   $v0, $zero, .L160
/* 010C */ lwc1   $f6, 0xC($v0)
/* 0110 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0114 */ addiu  $a0, $zero, 0x4
/* 0118 */ or     $a1, $s0, $zero
/* 011C */ jalr   $t9
/* 0120 */ addiu  $a2, $sp, 0x44
/* 0124 */ lw     $gp, 0x28($sp)
/* 0128 */ beqz   $v0, .L658
/* 012C */ sw     $v0, 0x4($s1)
/* 0130 */ lw     $t9, GOT_objSetTargetArea($gp)
/* 0134 */ addiu  $t6, $zero, 0x2
/* 0138 */ sw     $t6, 0x14($sp)
/* 013C */ or     $a0, $s0, $zero
/* 0140 */ or     $a1, $zero, $zero
/* 0144 */ or     $a2, $zero, $zero
/* 0148 */ or     $a3, $zero, $zero
/* 014C */ jalr   $t9
/* 0150 */ sw     $zero, 0x10($sp)
/* 0154 */ lw     $gp, 0x28($sp)
/* 0158 */ lw     $v0, 0x4($s1)
/* 015C */ lwc1   $f6, 0xC($v0)
.L160:
/* 0160 */ swc1   $f6, 0xC($s0)
/* 0164 */ lw     $t7, 0x4($s1)
/* 0168 */ lwc1   $f8, 0x10($t7)
/* 016C */ swc1   $f8, 0x10($s0)
/* 0170 */ lw     $t8, 0x4($s1)
/* 0174 */ lwc1   $f10, 0x14($t8)
/* 0178 */ swc1   $f10, 0x14($s0)
/* 017C */ lw     $t9, 0x4($s1)
/* 0180 */ lh     $t0, 0x0($t9)
/* 0184 */ sh     $t0, 0x0($s0)
/* 0188 */ lw     $t1, 0x4($s1)
/* 018C */ lh     $t2, 0x4($t1)
/* 0190 */ sh     $t2, 0x4($s0)
/* 0194 */ lw     $t3, 0x4($s1)
/* 0198 */ lh     $t4, 0x2($t3)
/* 019C */ sh     $t4, 0x2($s0)
/* 01A0 */ lbu    $t5, 0x1($s1)
/* 01A4 */ beql   $t5, $zero, .L204
/* 01A8 */ lw     $v0, 0x4($s1)
/* 01AC */ lw     $t6, GOT_gDLL_animseq($gp)
/* 01B0 */ or     $a0, $s0, $zero
/* 01B4 */ addiu  $a1, $zero, 0x20D
/* 01B8 */ lw     $t6, 0x0($t6)
/* 01BC */ lw     $t7, 0x0($t6)
/* 01C0 */ lw     $t9, 0x54($t7)  # gDLL_animseq[20]
/* 01C4 */ jalr   $t9
/* 01C8 */ nop
/* 01CC */ lw     $gp, 0x28($sp)
/* 01D0 */ addiu  $a0, $zero, 0x2
/* 01D4 */ or     $a1, $s0, $zero
/* 01D8 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 01DC */ addiu  $a2, $zero, 0x2
/* 01E0 */ lw     $t8, 0x0($t8)
/* 01E4 */ lw     $t0, 0x0($t8)
/* 01E8 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x28($sp)
/* 01F8 */ b      .L658
/* 01FC */ sb     $zero, 0x1($s1)
/* 0200 */ lw     $v0, 0x4($s1)
.L204:
/* 0204 */ lbu    $t1, 0xAF($v0)
/* 0208 */ ori    $t2, $t1, 0x20
/* 020C */ sb     $t2, 0xAF($v0)
/* 0210 */ lbu    $t3, 0x0($s1)
/* 0214 */ sltiu  $at, $t3, 0x5
/* 0218 */ beql   $at, $zero, .L65C
/* 021C */ lw     $ra, 0x2C($sp)
/* 0220 */ lw     $at, GOT_ro($gp)
/* 0224 */ sll    $t3, $t3, 2
/* 0228 */ addu   $at, $at, $t3
/* 022C */ lw     $t3, %lo(jtbl_0)($at)
/* 0230 */ addu   $t3, $t3, $gp
/* 0234 */ jr     $t3
/* 0238 */ nop
.L23C:
/* 023C */ lw     $t9, GOT_objIsActivated($gp)
/* 0240 */ or     $a0, $s0, $zero
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ beqz   $v0, .L29C
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 0258 */ lbu    $a0, 0x2($s1)
/* 025C */ or     $a1, $s0, $zero
/* 0260 */ lw     $t4, 0x0($t4)
/* 0264 */ addiu  $a2, $zero, -0x1
/* 0268 */ lw     $t5, 0x0($t4)
/* 026C */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ lbu    $t6, 0x2($s1)
/* 027C */ lw     $gp, 0x28($sp)
/* 0280 */ addiu  $t7, $zero, 0x1
/* 0284 */ bnez   $t6, .L294
/* 0288 */ nop
/* 028C */ b      .L658
/* 0290 */ sb     $t7, 0x2($s1)
.L294:
/* 0294 */ b      .L658
/* 0298 */ sb     $zero, 0x2($s1)
.L29C:
/* 029C */ lw     $t8, GOT_gDLL_hud($gp)
/* 02A0 */ lw     $t8, 0x0($t8)
/* 02A4 */ lw     $t0, 0x0($t8)
/* 02A8 */ lw     $t9, 0x28($t0)  # gDLL_hud[9]
/* 02AC */ jalr   $t9
/* 02B0 */ nop
/* 02B4 */ addiu  $at, $zero, 0x3
/* 02B8 */ bne    $v0, $at, .L658
/* 02BC */ lw     $gp, 0x28($sp)
/* 02C0 */ addiu  $t1, $zero, 0x1
/* 02C4 */ sb     $t1, 0x0($s1)
/* 02C8 */ lw     $t9, GOT_objSetTargetArea($gp)
/* 02CC */ addiu  $t2, $zero, 0x3
/* 02D0 */ sw     $t2, 0x14($sp)
/* 02D4 */ sw     $zero, 0x10($sp)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ or     $a1, $zero, $zero
/* 02E0 */ or     $a2, $zero, $zero
/* 02E4 */ jalr   $t9
/* 02E8 */ or     $a3, $zero, $zero
/* 02EC */ b      .L658
/* 02F0 */ lw     $gp, 0x28($sp)
.L2F4:
/* 02F4 */ lw     $t3, GOT_gDLL_hud($gp)
/* 02F8 */ addiu  $a0, $zero, 0x395
/* 02FC */ lw     $t3, 0x0($t3)
/* 0300 */ lw     $t4, 0x0($t3)
/* 0304 */ lw     $t9, 0x20($t4)  # gDLL_hud[7]
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ beqz   $v0, .L38C
/* 0314 */ lw     $gp, 0x28($sp)
/* 0318 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 031C */ addiu  $a0, $zero, 0x2
/* 0320 */ or     $a1, $s0, $zero
/* 0324 */ lw     $t5, 0x0($t5)
/* 0328 */ addiu  $a2, $zero, -0x1
/* 032C */ lw     $t6, 0x0($t5)
/* 0330 */ lw     $t9, 0x48($t6)  # gDLL_animseq[17]
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ lw     $gp, 0x28($sp)
/* 0340 */ addiu  $t7, $zero, 0x2
/* 0344 */ sb     $t7, 0x0($s1)
/* 0348 */ lw     $t9, GOT_objSetTargetArea($gp)
/* 034C */ addiu  $t8, $zero, 0x2
/* 0350 */ sw     $t8, 0x14($sp)
/* 0354 */ sw     $zero, 0x10($sp)
/* 0358 */ or     $a0, $s0, $zero
/* 035C */ or     $a1, $zero, $zero
/* 0360 */ or     $a2, $zero, $zero
/* 0364 */ jalr   $t9
/* 0368 */ or     $a3, $zero, $zero
/* 036C */ lw     $gp, 0x28($sp)
/* 0370 */ addiu  $a0, $zero, 0x88
/* 0374 */ addiu  $a1, $zero, 0x1
/* 0378 */ lw     $t9, GOT_bitTableSet($gp)
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ b      .L658
/* 0388 */ lw     $gp, 0x28($sp)
.L38C:
/* 038C */ lw     $t0, GOT_gDLL_hud($gp)
/* 0390 */ addiu  $a0, $zero, 0x3E4
/* 0394 */ lw     $t0, 0x0($t0)
/* 0398 */ lw     $t1, 0x0($t0)
/* 039C */ lw     $t9, 0x20($t1)  # gDLL_hud[7]
/* 03A0 */ jalr   $t9
/* 03A4 */ nop
/* 03A8 */ beqz   $v0, .L3DC
/* 03AC */ lw     $gp, 0x28($sp)
/* 03B0 */ lw     $t2, GOT_gDLL_animseq($gp)
/* 03B4 */ addiu  $a0, $zero, 0x6
/* 03B8 */ or     $a1, $s0, $zero
/* 03BC */ lw     $t2, 0x0($t2)
/* 03C0 */ addiu  $a2, $zero, -0x1
/* 03C4 */ lw     $t3, 0x0($t2)
/* 03C8 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 03CC */ jalr   $t9
/* 03D0 */ nop
/* 03D4 */ b      .L658
/* 03D8 */ lw     $gp, 0x28($sp)
.L3DC:
/* 03DC */ lw     $t4, GOT_gDLL_hud($gp)
/* 03E0 */ lw     $t4, 0x0($t4)
/* 03E4 */ lw     $t5, 0x0($t4)
/* 03E8 */ lw     $t9, 0x28($t5)  # gDLL_hud[9]
/* 03EC */ jalr   $t9
/* 03F0 */ nop
/* 03F4 */ addiu  $at, $zero, 0x3
/* 03F8 */ beq    $v0, $at, .L658
/* 03FC */ lw     $gp, 0x28($sp)
/* 0400 */ sb     $zero, 0x0($s1)
/* 0404 */ lw     $t9, GOT_objSetTargetArea($gp)
/* 0408 */ addiu  $t6, $zero, 0x2
/* 040C */ sw     $t6, 0x14($sp)
/* 0410 */ sw     $zero, 0x10($sp)
/* 0414 */ or     $a0, $s0, $zero
/* 0418 */ or     $a1, $zero, $zero
/* 041C */ or     $a2, $zero, $zero
/* 0420 */ jalr   $t9
/* 0424 */ or     $a3, $zero, $zero
/* 0428 */ b      .L658
/* 042C */ lw     $gp, 0x28($sp)
.L430:
/* 0430 */ lw     $t9, GOT_objIsActivated($gp)
/* 0434 */ or     $a0, $s0, $zero
/* 0438 */ jalr   $t9
/* 043C */ nop
/* 0440 */ beqz   $v0, .L474
/* 0444 */ lw     $gp, 0x28($sp)
/* 0448 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 044C */ addiu  $a0, $zero, 0x3
/* 0450 */ or     $a1, $s0, $zero
/* 0454 */ lw     $t7, 0x0($t7)
/* 0458 */ addiu  $a2, $zero, -0x1
/* 045C */ lw     $t8, 0x0($t7)
/* 0460 */ lw     $t9, 0x48($t8)  # gDLL_animseq[17]
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ b      .L658
/* 0470 */ lw     $gp, 0x28($sp)
.L474:
/* 0474 */ lw     $t0, GOT_gDLL_hud($gp)
/* 0478 */ lw     $t0, 0x0($t0)
/* 047C */ lw     $t1, 0x0($t0)
/* 0480 */ lw     $t9, 0x28($t1)  # gDLL_hud[9]
/* 0484 */ jalr   $t9
/* 0488 */ nop
/* 048C */ addiu  $at, $zero, 0x3
/* 0490 */ bne    $v0, $at, .L658
/* 0494 */ lw     $gp, 0x28($sp)
/* 0498 */ addiu  $t2, $zero, 0x3
/* 049C */ sb     $t2, 0x0($s1)
/* 04A0 */ lw     $t9, GOT_objSetTargetArea($gp)
/* 04A4 */ addiu  $t3, $zero, 0x3
/* 04A8 */ sw     $t3, 0x14($sp)
/* 04AC */ sw     $zero, 0x10($sp)
/* 04B0 */ or     $a0, $s0, $zero
/* 04B4 */ or     $a1, $zero, $zero
/* 04B8 */ or     $a2, $zero, $zero
/* 04BC */ jalr   $t9
/* 04C0 */ or     $a3, $zero, $zero
/* 04C4 */ b      .L658
/* 04C8 */ lw     $gp, 0x28($sp)
.L4CC:
/* 04CC */ lw     $t4, GOT_gDLL_hud($gp)
/* 04D0 */ addiu  $a0, $zero, 0x3E4
/* 04D4 */ lw     $t4, 0x0($t4)
/* 04D8 */ lw     $t5, 0x0($t4)
/* 04DC */ lw     $t9, 0x20($t5)  # gDLL_hud[7]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ beqz   $v0, .L5C0
/* 04EC */ lw     $gp, 0x28($sp)
/* 04F0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 04F4 */ jalr   $t9
/* 04F8 */ nop
/* 04FC */ sw     $v0, 0x38($sp)
/* 0500 */ lw     $t6, 0x68($v0)
/* 0504 */ lw     $gp, 0x28($sp)
/* 0508 */ or     $a0, $v0, $zero
/* 050C */ lw     $t7, 0x0($t6)
/* 0510 */ lw     $t9, 0x54($t7)
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ slti   $at, $v0, 0xA
/* 0520 */ lw     $gp, 0x28($sp)
/* 0524 */ bnez   $at, .L658
/* 0528 */ lw     $a2, 0x38($sp)
/* 052C */ lw     $t8, 0x68($a2)
/* 0530 */ or     $a0, $a2, $zero
/* 0534 */ addiu  $a1, $v0, -0xA
/* 0538 */ lw     $t0, 0x0($t8)
/* 053C */ lw     $t9, 0x4C($t0)
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ lw     $gp, 0x28($sp)
/* 054C */ addiu  $a0, $zero, 0x4
/* 0550 */ or     $a1, $s0, $zero
/* 0554 */ lw     $t1, GOT_gDLL_animseq($gp)
/* 0558 */ addiu  $a2, $zero, -0x1
/* 055C */ lw     $t1, 0x0($t1)
/* 0560 */ lw     $t2, 0x0($t1)
/* 0564 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ lw     $gp, 0x28($sp)
/* 0574 */ addiu  $t3, $zero, 0x4
/* 0578 */ sb     $t3, 0x0($s1)
/* 057C */ lw     $t9, GOT_objSetTargetArea($gp)
/* 0580 */ addiu  $t4, $zero, 0x2
/* 0584 */ sw     $t4, 0x14($sp)
/* 0588 */ sw     $zero, 0x10($sp)
/* 058C */ or     $a0, $s0, $zero
/* 0590 */ or     $a1, $zero, $zero
/* 0594 */ or     $a2, $zero, $zero
/* 0598 */ jalr   $t9
/* 059C */ or     $a3, $zero, $zero
/* 05A0 */ lw     $gp, 0x28($sp)
/* 05A4 */ addiu  $a0, $zero, 0x82F
/* 05A8 */ addiu  $a1, $zero, 0x1
/* 05AC */ lw     $t9, GOT_bitTableSet($gp)
/* 05B0 */ jalr   $t9
/* 05B4 */ nop
/* 05B8 */ b      .L658
/* 05BC */ lw     $gp, 0x28($sp)
.L5C0:
/* 05C0 */ lw     $t5, GOT_gDLL_hud($gp)
/* 05C4 */ lw     $t5, 0x0($t5)
/* 05C8 */ lw     $t6, 0x0($t5)
/* 05CC */ lw     $t9, 0x28($t6)  # gDLL_hud[9]
/* 05D0 */ jalr   $t9
/* 05D4 */ nop
/* 05D8 */ addiu  $at, $zero, 0x3
/* 05DC */ beq    $v0, $at, .L658
/* 05E0 */ lw     $gp, 0x28($sp)
/* 05E4 */ addiu  $t7, $zero, 0x2
/* 05E8 */ sb     $t7, 0x0($s1)
/* 05EC */ lw     $t9, GOT_objSetTargetArea($gp)
/* 05F0 */ addiu  $t8, $zero, 0x2
/* 05F4 */ sw     $t8, 0x14($sp)
/* 05F8 */ sw     $zero, 0x10($sp)
/* 05FC */ or     $a0, $s0, $zero
/* 0600 */ or     $a1, $zero, $zero
/* 0604 */ or     $a2, $zero, $zero
/* 0608 */ jalr   $t9
/* 060C */ or     $a3, $zero, $zero
/* 0610 */ b      .L658
/* 0614 */ lw     $gp, 0x28($sp)
.L618:
/* 0618 */ lw     $t9, GOT_objIsActivated($gp)
/* 061C */ or     $a0, $s0, $zero
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ beqz   $v0, .L658
/* 062C */ lw     $gp, 0x28($sp)
/* 0630 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0634 */ addiu  $a0, $zero, 0x5
/* 0638 */ or     $a1, $s0, $zero
/* 063C */ lw     $t0, 0x0($t0)
/* 0640 */ addiu  $a2, $zero, -0x1
/* 0644 */ lw     $t1, 0x0($t0)
/* 0648 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x28($sp)
.L658:
/* 0658 */ lw     $ra, 0x2C($sp)
.L65C:
/* 065C */ lw     $s0, 0x20($sp)
/* 0660 */ lw     $s1, 0x24($sp)
/* 0664 */ jr     $ra
/* 0668 */ addiu  $sp, $sp, 0x48

# export 2
glabel CCguardgiving_update
/* 066C */ lui    $gp, 0x0
/* 0670 */ ori    $gp, $gp, 0x0
/* 0674 */ nop
/* 0678 */ addiu  $sp, $sp, -0x20
/* 067C */ sw     $ra, 0x1C($sp)
/* 0680 */ sw     $gp, 0x18($sp)
/* 0684 */ lw     $t6, 0x50($a0)
/* 0688 */ lw     $t7, 0x44($t6)
/* 068C */ andi   $t8, $t7, 0x1
/* 0690 */ beql   $t8, $zero, .L6B8
/* 0694 */ lw     $ra, 0x1C($sp)
/* 0698 */ lw     $t9, 0x74($a0)
/* 069C */ beql   $t9, $zero, .L6B8
/* 06A0 */ lw     $ra, 0x1C($sp)
/* 06A4 */ lw     $t9, GOT_objUpdateDefPoints($gp)
/* 06A8 */ jalr   $t9
/* 06AC */ nop
/* 06B0 */ lw     $gp, 0x18($sp)
/* 06B4 */ lw     $ra, 0x1C($sp)
.L6B8:
/* 06B8 */ addiu  $sp, $sp, 0x20
/* 06BC */ jr     $ra
/* 06C0 */ nop

# export 3
glabel CCguardgiving_print
/* 06C4 */ sw     $a0, 0x0($sp)
/* 06C8 */ sw     $a1, 0x4($sp)
/* 06CC */ sw     $a2, 0x8($sp)
/* 06D0 */ sw     $a3, 0xC($sp)
/* 06D4 */ jr     $ra
/* 06D8 */ nop

# export 4
glabel CCguardgiving_free
/* 06DC */ sw     $a0, 0x0($sp)
/* 06E0 */ sw     $a1, 0x4($sp)
/* 06E4 */ jr     $ra
/* 06E8 */ nop

# export 5
glabel CCguardgiving_getModelFlags
/* 06EC */ sw     $a0, 0x0($sp)
/* 06F0 */ or     $v0, $zero, $zero
/* 06F4 */ jr     $ra
/* 06F8 */ nop

# export 6
glabel CCguardgiving_getStateSize
/* 06FC */ sw     $a0, 0x0($sp)
/* 0700 */ sw     $a1, 0x4($sp)
/* 0704 */ addiu  $v0, $zero, 0x8
/* 0708 */ jr     $ra
/* 070C */ nop

dll_rodata
jtbl_0:
    .gpword .L23C
    .gpword .L2F4
    .gpword .L430
    .gpword .L4CC
    .gpword .L618
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
