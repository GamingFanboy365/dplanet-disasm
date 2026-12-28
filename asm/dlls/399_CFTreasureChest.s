# DLL 399 (id 0x80BE): CFTreasureChest (objects: CFTreasureChest)
# text 0x5F0, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFTreasureChest_ctor
dll_dtor   CFTreasureChest_dtor
dll_export CFTreasureChest_setup  # 0
dll_export CFTreasureChest_control  # 1
dll_export CFTreasureChest_update  # 2
dll_export CFTreasureChest_print  # 3
dll_export CFTreasureChest_free  # 4
dll_export CFTreasureChest_getModelFlags  # 5
dll_export CFTreasureChest_getStateSize  # 6
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import bitTableGet, 0x14
got_import objListRemove, 0x18
got_import objGetPlayer, 0x1C
got_import objFindNearestInGroup, 0x20
got_import func_800267A4, 0x24
got_import objRemoveFromGroup, 0x28
got_import bitTableSet, 0x2C
got_import objSendMessage, 0x30
got_import gDLL_animseq, 0x34
got_import objDrawModel, 0x38
got_import objGetAttachPoint, 0x3C
dll_gp_relocs
    .word CFTreasureChest_setup
    .word CFTreasureChest_control
    .word CFTreasureChest_print
    .word CFTreasureChest_drawAtJoint
    .word CFTreasureChest_free
dll_data_relocs
dll_got_end

dll_text

glabel CFTreasureChest_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFTreasureChest_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFTreasureChest_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $a2, 0x28($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a0, 0x20($sp)
/* 0040 */ or     $a3, $a1, $zero
/* 0044 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0048 */ lw     $s0, 0xB8($a2)
/* 004C */ sw     $a3, 0x24($sp)
/* 0050 */ sw     $a2, 0x20($sp)
/* 0054 */ or     $a0, $a2, $zero
/* 0058 */ jalr   $t9
/* 005C */ addiu  $a1, $zero, 0x20
/* 0060 */ lw     $a2, 0x20($sp)
/* 0064 */ lw     $a3, 0x24($sp)
/* 0068 */ lw     $gp, 0x18($sp)
/* 006C */ lw     $v0, 0x54($a2)
/* 0070 */ sw     $zero, 0xDC($a2)
/* 0074 */ lui    $at, 0x4F80
/* 0078 */ lh     $t6, 0x58($v0)
/* 007C */ andi   $t7, $t6, 0xFFFE
/* 0080 */ sh     $t7, 0x58($v0)
/* 0084 */ lbu    $t8, 0x1B($a3)
/* 0088 */ sll    $t9, $t8, 8
/* 008C */ sh     $t9, 0x0($a2)
/* 0090 */ lbu    $t0, 0x22($a3)
/* 0094 */ sll    $t1, $t0, 8
/* 0098 */ sh     $t1, 0x2($a2)
/* 009C */ lbu    $t2, 0x23($a3)
/* 00A0 */ sll    $t3, $t2, 8
/* 00A4 */ sh     $t3, 0x4($a2)
/* 00A8 */ lbu    $t5, 0x0($s0)
/* 00AC */ ori    $t7, $t5, 0x80
/* 00B0 */ andi   $v1, $t7, 0xDF
/* 00B4 */ sll    $t9, $v1, 26
/* 00B8 */ srl    $t0, $t9, 31
/* 00BC */ sll    $t1, $t0, 6
/* 00C0 */ sb     $t7, 0x0($s0)
/* 00C4 */ andi   $t2, $t1, 0x40
/* 00C8 */ andi   $t3, $v1, 0xFFBF
/* 00CC */ or     $t4, $t2, $t3
/* 00D0 */ sb     $v1, 0x0($s0)
/* 00D4 */ sb     $t4, 0x0($s0)
/* 00D8 */ lbu    $t5, 0x1A($a3)
/* 00DC */ mtc1   $t5, $f4
/* 00E0 */ bgez   $t5, .LF4
/* 00E4 */ cvt.s.w $f6, $f4
/* 00E8 */ mtc1   $at, $f8
/* 00EC */ nop
/* 00F0 */ add.s  $f6, $f6, $f8
.LF4:
/* 00F4 */ lui    $at, 0x3C80
/* 00F8 */ mtc1   $at, $f10
/* 00FC */ lw     $t6, 0x50($a2)
/* 0100 */ mul.s  $f16, $f6, $f10
/* 0104 */ swc1   $f16, 0x8($a2)
/* 0108 */ lwc1   $f18, 0x8($a2)
/* 010C */ lwc1   $f4, 0x4($t6)
/* 0110 */ mul.s  $f8, $f18, $f4
/* 0114 */ swc1   $f8, 0x8($a2)
/* 0118 */ lw     $t9, GOT_bitTableGet($gp)
/* 011C */ lh     $a0, 0x24($a3)
/* 0120 */ sw     $a3, 0x24($sp)
/* 0124 */ jalr   $t9
/* 0128 */ sw     $a2, 0x20($sp)
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lw     $a2, 0x20($sp)
/* 0134 */ beqz   $v0, .L148
/* 0138 */ lw     $a3, 0x24($sp)
/* 013C */ lbu    $t8, 0x0($s0)
/* 0140 */ ori    $t9, $t8, 0x40
/* 0144 */ sb     $t9, 0x0($s0)
.L148:
/* 0148 */ lw     $t9, GOT_bitTableGet($gp)
/* 014C */ lh     $a0, 0x1C($a3)
/* 0150 */ sw     $a2, 0x20($sp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ beqz   $v0, .L188
/* 0164 */ lw     $a2, 0x20($sp)
/* 0168 */ lw     $t9, GOT_objListRemove($gp)
/* 016C */ or     $a0, $a2, $zero
/* 0170 */ jalr   $t9
/* 0174 */ nop
/* 0178 */ lbu    $t1, 0x0($s0)
/* 017C */ lw     $gp, 0x18($sp)
/* 0180 */ ori    $t2, $t1, 0x20
/* 0184 */ sb     $t2, 0x0($s0)
.L188:
/* 0188 */ lw     $ra, 0x1C($sp)
/* 018C */ lw     $s0, 0x14($sp)
/* 0190 */ addiu  $sp, $sp, 0x20
/* 0194 */ jr     $ra
/* 0198 */ nop

# export 1
glabel CFTreasureChest_control
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x48
/* 01AC */ sw     $s0, 0x18($sp)
/* 01B0 */ or     $s0, $a0, $zero
/* 01B4 */ sw     $ra, 0x24($sp)
/* 01B8 */ sw     $gp, 0x20($sp)
/* 01BC */ sw     $s1, 0x1C($sp)
/* 01C0 */ lw     $t6, 0x4C($s0)
/* 01C4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01C8 */ sw     $t6, 0x44($sp)
/* 01CC */ jalr   $t9
/* 01D0 */ lw     $s1, 0xB8($s0)
/* 01D4 */ lui    $at, 0x44FA
/* 01D8 */ mtc1   $at, $f4
/* 01DC */ sw     $v0, 0x3C($sp)
/* 01E0 */ lw     $gp, 0x20($sp)
/* 01E4 */ swc1   $f4, 0x30($sp)
/* 01E8 */ lw     $v1, 0xDC($s0)
/* 01EC */ slti   $at, $v1, 0x2
/* 01F0 */ bnez   $at, .L20C
/* 01F4 */ addiu  $at, $zero, 0x2
/* 01F8 */ bne    $v1, $at, .L208
/* 01FC */ addiu  $t7, $v1, -0x1
/* 0200 */ b      .L20C
/* 0204 */ sw     $zero, 0xDC($s0)
.L208:
/* 0208 */ sw     $t7, 0xDC($s0)
.L20C:
/* 020C */ lbu    $v0, 0x0($s1)
/* 0210 */ sll    $t8, $v0, 25
/* 0214 */ srl    $t9, $t8, 31
/* 0218 */ beqz   $t9, .L360
/* 021C */ sll    $t1, $v0, 27
/* 0220 */ bltzl  $t1, .L2E8
/* 0224 */ lw     $v0, 0x54($s0)
/* 0228 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 022C */ addiu  $a0, $zero, 0x4
/* 0230 */ or     $a1, $s0, $zero
/* 0234 */ jalr   $t9
/* 0238 */ addiu  $a2, $sp, 0x30
/* 023C */ lw     $gp, 0x20($sp)
/* 0240 */ beqz   $v0, .L2E4
/* 0244 */ or     $a0, $v0, $zero
/* 0248 */ lbu    $t2, 0x36($v0)
/* 024C */ bnel   $t2, $zero, .L2E8
/* 0250 */ lw     $v0, 0x54($s0)
/* 0254 */ sw     $v0, 0x34($sp)
/* 0258 */ lw     $t3, 0x68($v0)
/* 025C */ or     $a1, $zero, $zero
/* 0260 */ or     $a2, $zero, $zero
/* 0264 */ lw     $t4, 0x0($t3)
/* 0268 */ lw     $t9, 0x28($t4)
/* 026C */ jalr   $t9
/* 0270 */ nop
/* 0274 */ lw     $gp, 0x20($sp)
/* 0278 */ lw     $a0, 0x34($sp)
/* 027C */ lw     $t9, GOT_objListRemove($gp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $a0, 0x34($sp)
/* 028C */ lw     $gp, 0x20($sp)
/* 0290 */ lhu    $t7, 0xB0($a0)
/* 0294 */ lh     $t5, 0x6($a0)
/* 0298 */ ori    $t0, $t7, 0x2000
/* 029C */ ori    $t1, $t0, 0x8000
/* 02A0 */ sh     $t0, 0xB0($a0)
/* 02A4 */ ori    $t6, $t5, 0x4000
/* 02A8 */ sh     $t6, 0x6($a0)
/* 02AC */ sh     $t1, 0xB0($a0)
/* 02B0 */ lw     $t9, GOT_func_800267A4($gp)
/* 02B4 */ jalr   $t9
/* 02B8 */ nop
/* 02BC */ lw     $gp, 0x20($sp)
/* 02C0 */ lw     $a0, 0x34($sp)
/* 02C4 */ addiu  $a1, $zero, 0x4
/* 02C8 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lbu    $t3, 0x0($s1)
/* 02D8 */ lw     $gp, 0x20($sp)
/* 02DC */ ori    $t4, $t3, 0x10
/* 02E0 */ sb     $t4, 0x0($s1)
.L2E4:
/* 02E4 */ lw     $v0, 0x54($s0)
.L2E8:
/* 02E8 */ lh     $t9, 0x58($v0)
/* 02EC */ ori    $t5, $t9, 0x1
/* 02F0 */ sh     $t5, 0x58($v0)
/* 02F4 */ lbu    $t6, 0xAF($s0)
/* 02F8 */ andi   $t8, $t6, 0xFFF7
/* 02FC */ andi   $t0, $t8, 0xFFEF
/* 0300 */ andi   $v1, $t0, 0xFF
/* 0304 */ sb     $t8, 0xAF($s0)
/* 0308 */ andi   $t1, $v1, 0x1
/* 030C */ beqz   $t1, .L360
/* 0310 */ sb     $t0, 0xAF($s0)
/* 0314 */ ori    $t2, $v1, 0x8
/* 0318 */ sb     $t2, 0xAF($s0)
/* 031C */ lbu    $t4, 0x0($s1)
/* 0320 */ addiu  $a1, $zero, 0x1
/* 0324 */ ori    $t9, $t4, 0x20
/* 0328 */ sb     $t9, 0x0($s1)
/* 032C */ lw     $t9, GOT_bitTableSet($gp)
/* 0330 */ lw     $t5, 0x44($sp)
/* 0334 */ jalr   $t9
/* 0338 */ lh     $a0, 0x1C($t5)
/* 033C */ lw     $gp, 0x20($sp)
/* 0340 */ lui    $a1, 0x7
/* 0344 */ ori    $a1, $a1, 0xA
/* 0348 */ lw     $t9, GOT_objSendMessage($gp)
/* 034C */ lw     $a0, 0x3C($sp)
/* 0350 */ or     $a2, $s0, $zero
/* 0354 */ jalr   $t9
/* 0358 */ lui    $a3, 0x1
/* 035C */ lw     $gp, 0x20($sp)
.L360:
/* 0360 */ lbu    $v0, 0x0($s1)
/* 0364 */ sll    $t7, $v0, 25
/* 0368 */ bltz   $t7, .L3AC
/* 036C */ srl    $t8, $v0, 7
/* 0370 */ bnel   $t8, $zero, .L3B0
/* 0374 */ lw     $ra, 0x24($sp)
/* 0378 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 037C */ or     $a0, $zero, $zero
/* 0380 */ or     $a1, $s0, $zero
/* 0384 */ lw     $t0, 0x0($t0)
/* 0388 */ addiu  $a2, $zero, -0x1
/* 038C */ lw     $t1, 0x0($t0)
/* 0390 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0394 */ jalr   $t9
/* 0398 */ nop
/* 039C */ lbu    $t3, 0x0($s1)
/* 03A0 */ lw     $gp, 0x20($sp)
/* 03A4 */ ori    $t4, $t3, 0x40
/* 03A8 */ sb     $t4, 0x0($s1)
.L3AC:
/* 03AC */ lw     $ra, 0x24($sp)
.L3B0:
/* 03B0 */ lw     $s0, 0x18($sp)
/* 03B4 */ lw     $s1, 0x1C($sp)
/* 03B8 */ jr     $ra
/* 03BC */ addiu  $sp, $sp, 0x48

# export 2
glabel CFTreasureChest_update
/* 03C0 */ sw     $a0, 0x0($sp)
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# export 3
glabel CFTreasureChest_print
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x38
/* 03DC */ sw     $s0, 0x1C($sp)
/* 03E0 */ or     $s0, $a0, $zero
/* 03E4 */ sw     $ra, 0x24($sp)
/* 03E8 */ sw     $gp, 0x20($sp)
/* 03EC */ sw     $a1, 0x3C($sp)
/* 03F0 */ sw     $a2, 0x40($sp)
/* 03F4 */ sw     $a3, 0x44($sp)
/* 03F8 */ lui    $at, 0x44FA
/* 03FC */ mtc1   $at, $f4
/* 0400 */ lw     $v0, 0x4C($s0)
/* 0404 */ lw     $v1, 0xB8($s0)
/* 0408 */ lw     $t9, GOT_bitTableGet($gp)
/* 040C */ swc1   $f4, 0x28($sp)
/* 0410 */ lh     $a0, 0x24($v0)
/* 0414 */ jalr   $t9
/* 0418 */ sw     $v1, 0x34($sp)
/* 041C */ lw     $gp, 0x20($sp)
/* 0420 */ bnez   $v0, .L478
/* 0424 */ lw     $v1, 0x34($sp)
/* 0428 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 042C */ addiu  $a0, $zero, 0x4
/* 0430 */ or     $a1, $s0, $zero
/* 0434 */ addiu  $a2, $sp, 0x28
/* 0438 */ jalr   $t9
/* 043C */ sw     $v1, 0x34($sp)
/* 0440 */ lw     $gp, 0x20($sp)
/* 0444 */ lw     $v1, 0x34($sp)
/* 0448 */ beqz   $v0, .L484
/* 044C */ or     $a0, $v0, $zero
/* 0450 */ lw     $t6, 0x68($v0)
/* 0454 */ lw     $a2, GOT_text($gp)
/* 0458 */ or     $a1, $s0, $zero
/* 045C */ lw     $t7, 0x0($t6)
/* 0460 */ addiu  $a2, $a2, %lo(CFTreasureChest_drawAtJoint)
/* 0464 */ lw     $t9, 0x28($t7)
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ b      .L4CC
/* 0474 */ lw     $gp, 0x20($sp)
.L478:
/* 0478 */ lbu    $t8, 0x0($v1)
/* 047C */ andi   $t0, $t8, 0xFF7F
/* 0480 */ sb     $t0, 0x0($v1)
.L484:
/* 0484 */ lb     $t1, 0x4F($sp)
/* 0488 */ beql   $t1, $zero, .L4D0
/* 048C */ lw     $ra, 0x24($sp)
/* 0490 */ lbu    $t2, 0x0($v1)
/* 0494 */ or     $a0, $s0, $zero
/* 0498 */ lw     $a1, 0x3C($sp)
/* 049C */ sll    $t4, $t2, 26
/* 04A0 */ bltz   $t4, .L4CC
/* 04A4 */ lw     $a2, 0x40($sp)
/* 04A8 */ lw     $t9, GOT_objDrawModel($gp)
/* 04AC */ lui    $at, 0x3F80
/* 04B0 */ mtc1   $at, $f6
/* 04B4 */ lw     $t5, 0x48($sp)
/* 04B8 */ lw     $a3, 0x44($sp)
/* 04BC */ swc1   $f6, 0x14($sp)
/* 04C0 */ jalr   $t9
/* 04C4 */ sw     $t5, 0x10($sp)
/* 04C8 */ lw     $gp, 0x20($sp)
.L4CC:
/* 04CC */ lw     $ra, 0x24($sp)
.L4D0:
/* 04D0 */ lw     $s0, 0x1C($sp)
/* 04D4 */ addiu  $sp, $sp, 0x38
/* 04D8 */ jr     $ra
/* 04DC */ nop

# Places another object at attach point 2 of the chest and draws it.
glabel CFTreasureChest_drawAtJoint
/* 04E0 */ lui    $gp, 0x0
/* 04E4 */ ori    $gp, $gp, 0x0
/* 04E8 */ nop
/* 04EC */ addiu  $sp, $sp, -0x28
/* 04F0 */ sw     $ra, 0x24($sp)
/* 04F4 */ sw     $gp, 0x20($sp)
/* 04F8 */ sw     $a0, 0x28($sp)
/* 04FC */ sw     $a1, 0x2C($sp)
/* 0500 */ sw     $a2, 0x30($sp)
/* 0504 */ sw     $a3, 0x34($sp)
/* 0508 */ lw     $t6, 0x38($sp)
/* 050C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0510 */ lw     $a0, 0x3C($sp)
/* 0514 */ addiu  $t7, $t6, 0x14
/* 0518 */ sw     $t7, 0x10($sp)
/* 051C */ addiu  $a1, $zero, 0x2
/* 0520 */ sw     $zero, 0x14($sp)
/* 0524 */ addiu  $a2, $t6, 0xC
/* 0528 */ jalr   $t9
/* 052C */ addiu  $a3, $t6, 0x10
/* 0530 */ lw     $t8, 0x3C($sp)
/* 0534 */ lw     $a0, 0x38($sp)
/* 0538 */ lw     $gp, 0x20($sp)
/* 053C */ lh     $t9, 0x0($t8)
/* 0540 */ lui    $at, 0x3F80
/* 0544 */ mtc1   $at, $f4
/* 0548 */ addiu  $t0, $t9, 0x4000
/* 054C */ sh     $t0, 0x0($a0)
/* 0550 */ lw     $t9, GOT_objDrawModel($gp)
/* 0554 */ lw     $t1, 0x34($sp)
/* 0558 */ lw     $a3, 0x30($sp)
/* 055C */ lw     $a2, 0x2C($sp)
/* 0560 */ lw     $a1, 0x28($sp)
/* 0564 */ swc1   $f4, 0x14($sp)
/* 0568 */ jalr   $t9
/* 056C */ sw     $t1, 0x10($sp)
/* 0570 */ lw     $gp, 0x20($sp)
/* 0574 */ lw     $ra, 0x24($sp)
/* 0578 */ addiu  $sp, $sp, 0x28
/* 057C */ jr     $ra
/* 0580 */ nop

# export 4
glabel CFTreasureChest_free
/* 0584 */ lui    $gp, 0x0
/* 0588 */ ori    $gp, $gp, 0x0
/* 058C */ nop
/* 0590 */ addiu  $sp, $sp, -0x20
/* 0594 */ sw     $ra, 0x1C($sp)
/* 0598 */ sw     $gp, 0x18($sp)
/* 059C */ sw     $a1, 0x24($sp)
/* 05A0 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 05A4 */ addiu  $a1, $zero, 0x20
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x18($sp)
/* 05B4 */ lw     $ra, 0x1C($sp)
/* 05B8 */ addiu  $sp, $sp, 0x20
/* 05BC */ jr     $ra
/* 05C0 */ nop

# export 5
glabel CFTreasureChest_getModelFlags
/* 05C4 */ sw     $a0, 0x0($sp)
/* 05C8 */ or     $v0, $zero, $zero
/* 05CC */ jr     $ra
/* 05D0 */ nop

# export 6
glabel CFTreasureChest_getStateSize
/* 05D4 */ sw     $a0, 0x0($sp)
/* 05D8 */ sw     $a1, 0x4($sp)
/* 05DC */ addiu  $v0, $zero, 0x1
/* 05E0 */ jr     $ra
/* 05E4 */ nop
/* 05E8 */ nop
/* 05EC */ nop

dll_rodata
ro_0:
    .asciz " Bit %i Set\n"
    .balign 4
    .asciz " Should be Starting Sequence "
    .balign 4
