# DLL 396 (id 0x80BB): CFSupTreasureCh (objects: CFSupTreasureCh)
# text 0xD10, rodata 0xC0, data 0x0, bss 0x0
.include "dll.inc"

dll_header 10, 1, 0
dll_ctor   CFSupTreasureCh_ctor
dll_dtor   CFSupTreasureCh_dtor
dll_export CFSupTreasureCh_setup  # 0
dll_export CFSupTreasureCh_control  # 1
dll_export CFSupTreasureCh_update  # 2
dll_export CFSupTreasureCh_print  # 3
dll_export CFSupTreasureCh_free  # 4
dll_export CFSupTreasureCh_getModelFlags  # 5
dll_export CFSupTreasureCh_getStateSize  # 6
dll_export CFSupTreasureCh_canBeStolen  # 7
dll_export CFSupTreasureCh_carriedBy  # 8
dll_export CFSupTreasureCh_drop  # 9
dll_header_end

dll_got
got_import objAddToGroup, 0x10
got_import bitTableGet, 0x14
got_import gDLL_gameplay, 0x18
got_import gDLL_animseq, 0x1C
got_import objFindNearestInGroup, 0x20
got_import mapSaveObjectPosition, 0x24
got_import objDrawModel, 0x28
got_import objRemoveFromGroup, 0x2C
got_import gDLL_hud, 0x30
got_import bitTableSet, 0x34
got_import objSetModelNo, 0x38
got_import func_800267A4, 0x3C
got_import objHitsOn, 0x40
got_import objFindTexture, 0x44
got_import D_8008C950, 0x48
got_import sinCosF_A, 0x4C
got_import gDLL_curves, 0x50
dll_gp_relocs
    .word CFSupTreasureCh_setup
    .word CFSupTreasureCh_control
    .word CFSupTreasureCh_print
    .word CFSupTreasureCh_free
    .word CFSupTreasureCh_seqCallback
    .word CFSupTreasureCh_carriedBy
    .word CFSupTreasureCh_drop
    .word CFSupTreasureCh_followCarrier
    .word CFSupTreasureCh_placeAtTag
    .word CFSupTreasureCh_distanceToTag
dll_data_relocs
dll_got_end

dll_text

glabel CFSupTreasureCh_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFSupTreasureCh_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFSupTreasureCh_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ or     $a3, $a0, $zero
/* 0040 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0044 */ lw     $s0, 0xB8($a3)
/* 0048 */ sw     $a3, 0x20($sp)
/* 004C */ or     $a0, $a3, $zero
/* 0050 */ jalr   $t9
/* 0054 */ addiu  $a1, $zero, 0x21
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ lw     $a3, 0x20($sp)
/* 0060 */ lw     $v0, 0x24($sp)
/* 0064 */ lw     $t6, GOT_text($gp)
/* 0068 */ addiu  $t6, $t6, %lo(CFSupTreasureCh_seqCallback)
/* 006C */ sw     $t6, 0xBC($a3)
/* 0070 */ lbu    $t7, 0x1A($v0)
/* 0074 */ sll    $t8, $t7, 8
/* 0078 */ sh     $t8, 0x0($a3)
/* 007C */ lbu    $t9, 0x18($v0)
/* 0080 */ beql   $t9, $zero, .LEC
/* 0084 */ sw     $zero, 0x4($s0)
/* 0088 */ lw     $t9, GOT_bitTableGet($gp)
/* 008C */ addiu  $a0, $zero, 0x337
/* 0090 */ sw     $a3, 0x20($sp)
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $gp, 0x18($sp)
/* 00A0 */ beqz   $v0, .LB4
/* 00A4 */ lw     $a3, 0x20($sp)
/* 00A8 */ addiu  $t0, $zero, -0x1
/* 00AC */ b      .LEC
/* 00B0 */ sw     $t0, 0x4($s0)
.LB4:
/* 00B4 */ lw     $t1, GOT_gDLL_gameplay($gp)
/* 00B8 */ lb     $a0, 0xAC($a3)
/* 00BC */ addiu  $a1, $zero, 0x4
/* 00C0 */ lw     $t1, 0x0($t1)
/* 00C4 */ addiu  $a2, $zero, 0x1
/* 00C8 */ lw     $t2, 0x0($t1)
/* 00CC */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 00D0 */ jalr   $t9
/* 00D4 */ nop
/* 00D8 */ lw     $gp, 0x18($sp)
/* 00DC */ addiu  $t3, $zero, 0x1
/* 00E0 */ b      .LEC
/* 00E4 */ sw     $t3, 0x4($s0)
/* 00E8 */ sw     $zero, 0x4($s0)
.LEC:
/* 00EC */ lw     $t9, GOT_bitTableGet($gp)
/* 00F0 */ addiu  $a0, $zero, 0x529
/* 00F4 */ jalr   $t9
/* 00F8 */ nop
/* 00FC */ bnez   $v0, .L110
/* 0100 */ lw     $gp, 0x18($sp)
/* 0104 */ lbu    $t4, 0x8($s0)
/* 0108 */ ori    $t5, $t4, 0x1
/* 010C */ sb     $t5, 0x8($s0)
.L110:
/* 0110 */ lw     $ra, 0x1C($sp)
/* 0114 */ lw     $s0, 0x14($sp)
/* 0118 */ addiu  $sp, $sp, 0x20
/* 011C */ jr     $ra
/* 0120 */ nop

# export 1
glabel CFSupTreasureCh_control
/* 0124 */ lui    $gp, 0x0
/* 0128 */ ori    $gp, $gp, 0x0
/* 012C */ nop
/* 0130 */ addiu  $sp, $sp, -0x38
/* 0134 */ sw     $s0, 0x1C($sp)
/* 0138 */ or     $s0, $a0, $zero
/* 013C */ sw     $ra, 0x24($sp)
/* 0140 */ sw     $gp, 0x20($sp)
/* 0144 */ lui    $at, 0x43FA
/* 0148 */ mtc1   $at, $f4
/* 014C */ lw     $v1, 0xB8($s0)
/* 0150 */ swc1   $f4, 0x2C($sp)
/* 0154 */ lbu    $t6, 0x8($v1)
/* 0158 */ andi   $t7, $t6, 0x1
/* 015C */ beql   $t7, $zero, .L1B4
/* 0160 */ lw     $t2, 0x4($v1)
/* 0164 */ lw     $a0, 0x4($v1)
/* 0168 */ addiu  $at, $zero, -0x1
/* 016C */ beql   $a0, $at, .L1B4
/* 0170 */ lw     $t2, 0x4($v1)
/* 0174 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 0178 */ sw     $v1, 0x34($sp)
/* 017C */ or     $a1, $s0, $zero
/* 0180 */ lw     $t8, 0x0($t8)
/* 0184 */ addiu  $a2, $zero, -0x1
/* 0188 */ lw     $t9, 0x0($t8)
/* 018C */ lw     $t9, 0x48($t9)  # gDLL_animseq[17]
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ lw     $v1, 0x34($sp)
/* 019C */ lw     $gp, 0x20($sp)
/* 01A0 */ lbu    $t0, 0x8($v1)
/* 01A4 */ andi   $t1, $t0, 0xFFFE
/* 01A8 */ b      .L300
/* 01AC */ sb     $t1, 0x8($v1)
/* 01B0 */ lw     $t2, 0x4($v1)
.L1B4:
/* 01B4 */ addiu  $at, $zero, 0x1
/* 01B8 */ addiu  $a0, $zero, 0x22
/* 01BC */ bnel   $t2, $at, .L20C
/* 01C0 */ lbu    $v0, 0x8($v1)
/* 01C4 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 01C8 */ or     $a1, $s0, $zero
/* 01CC */ addiu  $a2, $sp, 0x2C
/* 01D0 */ jalr   $t9
/* 01D4 */ sw     $v1, 0x34($sp)
/* 01D8 */ lw     $gp, 0x20($sp)
/* 01DC */ beqz   $v0, .L208
/* 01E0 */ lw     $v1, 0x34($sp)
/* 01E4 */ lwc1   $f6, 0xC($s0)
/* 01E8 */ lui    $at, 0x4000
/* 01EC */ mtc1   $at, $f10
/* 01F0 */ swc1   $f6, 0xC($v0)
/* 01F4 */ lwc1   $f8, 0x10($s0)
/* 01F8 */ add.s  $f16, $f8, $f10
/* 01FC */ swc1   $f16, 0x10($v0)
/* 0200 */ lwc1   $f18, 0x14($s0)
/* 0204 */ swc1   $f18, 0x14($v0)
.L208:
/* 0208 */ lbu    $v0, 0x8($v1)
.L20C:
/* 020C */ andi   $t3, $v0, 0x2
/* 0210 */ beqz   $t3, .L24C
/* 0214 */ andi   $t4, $v0, 0x4
/* 0218 */ beql   $t4, $zero, .L250
/* 021C */ lbu    $t7, 0x8($v1)
/* 0220 */ lw     $t9, GOT_bitTableGet($gp)
/* 0224 */ addiu  $a0, $zero, 0x253
/* 0228 */ sw     $v1, 0x34($sp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x20($sp)
/* 0238 */ beqz   $v0, .L24C
/* 023C */ lw     $v1, 0x34($sp)
/* 0240 */ lbu    $t5, 0x8($v1)
/* 0244 */ andi   $t6, $t5, 0xFFFB
/* 0248 */ sb     $t6, 0x8($v1)
.L24C:
/* 024C */ lbu    $t7, 0x8($v1)
.L250:
/* 0250 */ andi   $t8, $t7, 0x10
/* 0254 */ beql   $t8, $zero, .L304
/* 0258 */ lw     $ra, 0x24($sp)
/* 025C */ lw     $at, GOT_ro($gp)
/* 0260 */ addiu  $t9, $zero, 0xFF
/* 0264 */ sb     $t9, 0x36($s0)
/* 0268 */ lwc1   $f4, 0x28($s0)
/* 026C */ lwc1   $f6, %lo(ro_A8)($at)
/* 0270 */ lwc1   $f10, 0x10($s0)
/* 0274 */ lh     $v0, 0x0($s0)
/* 0278 */ sub.s  $f8, $f4, $f6
/* 027C */ sra    $t0, $v0, 1
/* 0280 */ swc1   $f8, 0x28($s0)
/* 0284 */ lwc1   $f16, 0x28($s0)
/* 0288 */ add.s  $f18, $f10, $f16
/* 028C */ beqz   $v0, .L298
/* 0290 */ swc1   $f18, 0x10($s0)
/* 0294 */ sh     $t0, 0x0($s0)
.L298:
/* 0298 */ lwc1   $f0, 0x0($v1)
/* 029C */ lwc1   $f4, 0x10($s0)
/* 02A0 */ c.le.s $f4, $f0
/* 02A4 */ nop
/* 02A8 */ bc1f   .L2C4
/* 02AC */ nop
/* 02B0 */ swc1   $f0, 0x10($s0)
/* 02B4 */ lbu    $t1, 0x8($v1)
/* 02B8 */ sh     $zero, 0xA($v1)
/* 02BC */ andi   $t2, $t1, 0xFFEF
/* 02C0 */ sb     $t2, 0x8($v1)
.L2C4:
/* 02C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 02C8 */ addiu  $a0, $zero, 0x526
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ beqz   $v0, .L300
/* 02D8 */ lw     $gp, 0x20($sp)
/* 02DC */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 02E0 */ lwc1   $f6, 0x14($s0)
/* 02E4 */ lw     $a0, 0x4C($s0)
/* 02E8 */ lb     $a1, 0xAC($s0)
/* 02EC */ lw     $a2, 0xC($s0)
/* 02F0 */ lw     $a3, 0x10($s0)
/* 02F4 */ jalr   $t9
/* 02F8 */ swc1   $f6, 0x10($sp)
/* 02FC */ lw     $gp, 0x20($sp)
.L300:
/* 0300 */ lw     $ra, 0x24($sp)
.L304:
/* 0304 */ lw     $s0, 0x1C($sp)
/* 0308 */ addiu  $sp, $sp, 0x38
/* 030C */ jr     $ra
/* 0310 */ nop

# export 2
glabel CFSupTreasureCh_update
/* 0314 */ sw     $a0, 0x0($sp)
/* 0318 */ jr     $ra
/* 031C */ nop

# export 3
glabel CFSupTreasureCh_print
/* 0320 */ lui    $gp, 0x0
/* 0324 */ ori    $gp, $gp, 0x0
/* 0328 */ nop
/* 032C */ addiu  $sp, $sp, -0x28
/* 0330 */ sw     $ra, 0x24($sp)
/* 0334 */ sw     $gp, 0x20($sp)
/* 0338 */ lb     $t6, 0x3F($sp)
/* 033C */ lw     $t7, 0x38($sp)
/* 0340 */ lui    $at, 0x3F80
/* 0344 */ beql   $t6, $zero, .L368
/* 0348 */ lw     $ra, 0x24($sp)
/* 034C */ lw     $t9, GOT_objDrawModel($gp)
/* 0350 */ mtc1   $at, $f18
/* 0354 */ sw     $t7, 0x10($sp)
/* 0358 */ jalr   $t9
/* 035C */ swc1   $f18, 0x14($sp)
/* 0360 */ lw     $gp, 0x20($sp)
/* 0364 */ lw     $ra, 0x24($sp)
.L368:
/* 0368 */ addiu  $sp, $sp, 0x28
/* 036C */ jr     $ra
/* 0370 */ nop

# export 4
glabel CFSupTreasureCh_free
/* 0374 */ lui    $gp, 0x0
/* 0378 */ ori    $gp, $gp, 0x0
/* 037C */ nop
/* 0380 */ addiu  $sp, $sp, -0x28
/* 0384 */ sw     $ra, 0x1C($sp)
/* 0388 */ sw     $gp, 0x18($sp)
/* 038C */ sw     $a1, 0x2C($sp)
/* 0390 */ or     $a3, $a0, $zero
/* 0394 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0398 */ lw     $t6, 0x4C($a3)
/* 039C */ sw     $a3, 0x28($sp)
/* 03A0 */ or     $a0, $a3, $zero
/* 03A4 */ addiu  $a1, $zero, 0x21
/* 03A8 */ jalr   $t9
/* 03AC */ sw     $t6, 0x24($sp)
/* 03B0 */ lw     $t7, 0x24($sp)
/* 03B4 */ lw     $gp, 0x18($sp)
/* 03B8 */ lw     $a3, 0x28($sp)
/* 03BC */ lbu    $t8, 0x18($t7)
/* 03C0 */ beql   $t8, $zero, .L3F4
/* 03C4 */ lw     $ra, 0x1C($sp)
/* 03C8 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 03CC */ lb     $a0, 0xAC($a3)
/* 03D0 */ addiu  $a1, $zero, 0x4
/* 03D4 */ lw     $t9, 0x0($t9)
/* 03D8 */ or     $a2, $zero, $zero
/* 03DC */ lw     $t0, 0x0($t9)
/* 03E0 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 03E4 */ jalr   $t9
/* 03E8 */ nop
/* 03EC */ lw     $gp, 0x18($sp)
/* 03F0 */ lw     $ra, 0x1C($sp)
.L3F4:
/* 03F4 */ addiu  $sp, $sp, 0x28
/* 03F8 */ jr     $ra
/* 03FC */ nop

# export 5
glabel CFSupTreasureCh_getModelFlags
/* 0400 */ sw     $a0, 0x0($sp)
/* 0404 */ or     $v0, $zero, $zero
/* 0408 */ jr     $ra
/* 040C */ nop

# export 6
glabel CFSupTreasureCh_getStateSize
/* 0410 */ sw     $a0, 0x0($sp)
/* 0414 */ sw     $a1, 0x4($sp)
/* 0418 */ addiu  $v0, $zero, 0xC
/* 041C */ jr     $ra
/* 0420 */ nop

# Holds the treasure in place; using item 0x336 sets bit 0x337 and ends the sequence.
glabel CFSupTreasureCh_seqCallback
/* 0424 */ lui    $gp, 0x0
/* 0428 */ ori    $gp, $gp, 0x0
/* 042C */ nop
/* 0430 */ addiu  $sp, $sp, -0x38
/* 0434 */ sw     $s0, 0x1C($sp)
/* 0438 */ or     $s0, $a0, $zero
/* 043C */ sw     $ra, 0x24($sp)
/* 0440 */ sw     $gp, 0x20($sp)
/* 0444 */ sw     $a1, 0x3C($sp)
/* 0448 */ sw     $a3, 0x44($sp)
/* 044C */ lw     $t9, GOT_bitTableGet($gp)
/* 0450 */ lui    $at, 0x43FA
/* 0454 */ lw     $v1, 0xB8($s0)
/* 0458 */ mtc1   $at, $f4
/* 045C */ sw     $a2, 0x40($sp)
/* 0460 */ addiu  $a0, $zero, 0x529
/* 0464 */ sw     $v1, 0x34($sp)
/* 0468 */ jalr   $t9
/* 046C */ swc1   $f4, 0x2C($sp)
/* 0470 */ lw     $gp, 0x20($sp)
/* 0474 */ lw     $v1, 0x34($sp)
/* 0478 */ beqz   $v0, .L49C
/* 047C */ lw     $a2, 0x40($sp)
/* 0480 */ lw     $t7, 0x50($s0)
/* 0484 */ addiu  $t6, $zero, 0xFF
/* 0488 */ sb     $t6, 0x36($s0)
/* 048C */ lwc1   $f6, 0x4($t7)
/* 0490 */ or     $v0, $zero, $zero
/* 0494 */ b      .L6EC
/* 0498 */ swc1   $f6, 0x8($s0)
.L49C:
/* 049C */ lw     $t8, 0x4($v1)
/* 04A0 */ addiu  $at, $zero, 0x2
/* 04A4 */ bnel   $t8, $at, .L4B8
/* 04A8 */ lh     $t9, 0x7A($a2)
/* 04AC */ b      .L6EC
/* 04B0 */ or     $v0, $zero, $zero
/* 04B4 */ lh     $t9, 0x7A($a2)
.L4B8:
/* 04B8 */ addiu  $at, $zero, 0x1
/* 04BC */ addiu  $a0, $zero, 0x22
/* 04C0 */ andi   $t0, $t9, 0xFFFE
/* 04C4 */ sh     $t0, 0x7A($a2)
/* 04C8 */ lh     $t1, 0x7A($a2)
/* 04CC */ andi   $t2, $t1, 0xFFFD
/* 04D0 */ sh     $t2, 0x7A($a2)
/* 04D4 */ lw     $t3, 0x4($v1)
/* 04D8 */ bnel   $t3, $at, .L63C
/* 04DC */ lbu    $t9, 0xAF($s0)
/* 04E0 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 04E4 */ or     $a1, $s0, $zero
/* 04E8 */ addiu  $a2, $sp, 0x2C
/* 04EC */ jalr   $t9
/* 04F0 */ sw     $v1, 0x34($sp)
/* 04F4 */ lw     $gp, 0x20($sp)
/* 04F8 */ lw     $v1, 0x34($sp)
/* 04FC */ beqz   $v0, .L53C
/* 0500 */ or     $a2, $v0, $zero
/* 0504 */ lbu    $t4, 0xAF($v0)
/* 0508 */ lui    $at, 0x4000
/* 050C */ mtc1   $at, $f4
/* 0510 */ ori    $t5, $t4, 0x8
/* 0514 */ sb     $t5, 0xAF($v0)
/* 0518 */ lwc1   $f8, 0xC($s0)
/* 051C */ swc1   $f8, 0xC($v0)
/* 0520 */ lwc1   $f10, 0x10($s0)
/* 0524 */ swc1   $f10, 0x10($v0)
/* 0528 */ lwc1   $f18, 0x10($v0)
/* 052C */ lwc1   $f16, 0x14($s0)
/* 0530 */ add.s  $f6, $f18, $f4
/* 0534 */ swc1   $f16, 0x14($v0)
/* 0538 */ swc1   $f6, 0x10($v0)
.L53C:
/* 053C */ lbu    $t6, 0xAF($s0)
/* 0540 */ addiu  $at, $zero, -0x11
/* 0544 */ andi   $t7, $t6, 0xFFF7
/* 0548 */ andi   $t8, $t7, 0xFF
/* 054C */ and    $t9, $t8, $at
/* 0550 */ sb     $t7, 0xAF($s0)
/* 0554 */ andi   $t1, $t9, 0x1
/* 0558 */ beqz   $t1, .L64C
/* 055C */ sb     $t9, 0xAF($s0)
/* 0560 */ lw     $t2, GOT_gDLL_hud($gp)
/* 0564 */ sw     $v1, 0x34($sp)
/* 0568 */ sw     $a2, 0x30($sp)
/* 056C */ lw     $t2, 0x0($t2)
/* 0570 */ addiu  $a0, $zero, 0x336
/* 0574 */ lw     $t3, 0x0($t2)
/* 0578 */ lw     $t9, 0x20($t3)  # gDLL_hud[7]
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ lw     $gp, 0x20($sp)
/* 0588 */ lw     $v1, 0x34($sp)
/* 058C */ beqz   $v0, .L64C
/* 0590 */ lw     $a2, 0x30($sp)
/* 0594 */ lw     $t9, GOT_bitTableSet($gp)
/* 0598 */ addiu  $a0, $zero, 0x337
/* 059C */ addiu  $a1, $zero, 0x1
/* 05A0 */ sw     $v1, 0x34($sp)
/* 05A4 */ jalr   $t9
/* 05A8 */ sw     $a2, 0x30($sp)
/* 05AC */ lw     $gp, 0x20($sp)
/* 05B0 */ addiu  $a0, $zero, 0x336
/* 05B4 */ or     $a1, $zero, $zero
/* 05B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 05BC */ jalr   $t9
/* 05C0 */ nop
/* 05C4 */ lw     $a2, 0x30($sp)
/* 05C8 */ lw     $gp, 0x20($sp)
/* 05CC */ lw     $v1, 0x34($sp)
/* 05D0 */ beql   $a2, $zero, .L614
/* 05D4 */ addiu  $t1, $zero, 0x2
/* 05D8 */ sw     $v1, 0x34($sp)
/* 05DC */ lw     $t4, 0x68($a2)
/* 05E0 */ or     $a0, $a2, $zero
/* 05E4 */ lw     $t5, 0x0($t4)
/* 05E8 */ lw     $t9, 0x24($t5)
/* 05EC */ jalr   $t9
/* 05F0 */ nop
/* 05F4 */ lw     $v1, 0x34($sp)
/* 05F8 */ lw     $gp, 0x20($sp)
/* 05FC */ lbu    $t6, 0x8($v1)
/* 0600 */ ori    $t8, $t6, 0x2
/* 0604 */ ori    $t0, $t8, 0x4
/* 0608 */ sb     $t8, 0x8($v1)
/* 060C */ sb     $t0, 0x8($v1)
/* 0610 */ addiu  $t1, $zero, 0x2
.L614:
/* 0614 */ sw     $t1, 0x4($v1)
/* 0618 */ lbu    $t2, 0xAF($s0)
/* 061C */ addiu  $v0, $zero, 0x4
/* 0620 */ ori    $t3, $t2, 0x8
/* 0624 */ sb     $t3, 0xAF($s0)
/* 0628 */ lbu    $t4, 0x8($v1)
/* 062C */ ori    $t5, $t4, 0x1
/* 0630 */ b      .L6EC
/* 0634 */ sb     $t5, 0x8($v1)
/* 0638 */ lbu    $t9, 0xAF($s0)
.L63C:
/* 063C */ ori    $t7, $t9, 0x8
/* 0640 */ sb     $t7, 0xAF($s0)
/* 0644 */ andi   $t8, $t7, 0xFFEF
/* 0648 */ sb     $t8, 0xAF($s0)
.L64C:
/* 064C */ lw     $t0, 0x4($v1)
/* 0650 */ addiu  $at, $zero, 0x1
/* 0654 */ addiu  $a0, $zero, 0x22
/* 0658 */ bnel   $t0, $at, .L6A8
/* 065C */ lbu    $v0, 0x8($v1)
/* 0660 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0664 */ or     $a1, $s0, $zero
/* 0668 */ addiu  $a2, $sp, 0x2C
/* 066C */ jalr   $t9
/* 0670 */ sw     $v1, 0x34($sp)
/* 0674 */ lw     $gp, 0x20($sp)
/* 0678 */ beqz   $v0, .L6A4
/* 067C */ lw     $v1, 0x34($sp)
/* 0680 */ lwc1   $f8, 0xC($s0)
/* 0684 */ lui    $at, 0x4000
/* 0688 */ mtc1   $at, $f16
/* 068C */ swc1   $f8, 0xC($v0)
/* 0690 */ lwc1   $f10, 0x10($s0)
/* 0694 */ add.s  $f18, $f10, $f16
/* 0698 */ swc1   $f18, 0x10($v0)
/* 069C */ lwc1   $f4, 0x14($s0)
/* 06A0 */ swc1   $f4, 0x14($v0)
.L6A4:
/* 06A4 */ lbu    $v0, 0x8($v1)
.L6A8:
/* 06A8 */ andi   $t1, $v0, 0x10
/* 06AC */ beqz   $t1, .L6BC
/* 06B0 */ andi   $t2, $v0, 0x18
/* 06B4 */ b      .L6EC
/* 06B8 */ addiu  $v0, $zero, 0x4
.L6BC:
/* 06BC */ beql   $t2, $zero, .L6EC
/* 06C0 */ or     $v0, $zero, $zero
/* 06C4 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 06C8 */ lwc1   $f6, 0x14($s0)
/* 06CC */ lw     $a0, 0x4C($s0)
/* 06D0 */ lb     $a1, 0xAC($s0)
/* 06D4 */ lw     $a2, 0xC($s0)
/* 06D8 */ lw     $a3, 0x10($s0)
/* 06DC */ jalr   $t9
/* 06E0 */ swc1   $f6, 0x10($sp)
/* 06E4 */ lw     $gp, 0x20($sp)
/* 06E8 */ or     $v0, $zero, $zero
.L6EC:
/* 06EC */ lw     $ra, 0x24($sp)
/* 06F0 */ lw     $s0, 0x1C($sp)
/* 06F4 */ addiu  $sp, $sp, 0x38
/* 06F8 */ jr     $ra
/* 06FC */ nop

# Export: true while the "carried" flag 4 is not set.
# export 7
glabel CFSupTreasureCh_canBeStolen
/* 0700 */ lw     $v1, 0xB8($a0)
/* 0704 */ lbu    $v0, 0x8($v1)
/* 0708 */ andi   $t6, $v0, 0x4
/* 070C */ sltiu  $v0, $t6, 0x1
/* 0710 */ jr     $ra
/* 0714 */ nop

# Export: called each frame by CFTreasRobo, marks it carried and follows the carrier.
# export 8
glabel CFSupTreasureCh_carriedBy
/* 0718 */ lui    $gp, 0x0
/* 071C */ ori    $gp, $gp, 0x0
/* 0720 */ nop
/* 0724 */ addiu  $sp, $sp, -0x28
/* 0728 */ sw     $ra, 0x1C($sp)
/* 072C */ sw     $gp, 0x18($sp)
/* 0730 */ sw     $a0, 0x28($sp)
/* 0734 */ sw     $a1, 0x2C($sp)
/* 0738 */ lw     $t6, 0x28($sp)
/* 073C */ lw     $v0, 0xB8($t6)
/* 0740 */ lbu    $v1, 0x8($v0)
/* 0744 */ andi   $t7, $v1, 0x8
/* 0748 */ bnez   $t7, .L784
/* 074C */ nop
/* 0750 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0754 */ or     $a0, $t6, $zero
/* 0758 */ addiu  $a1, $zero, 0x1
/* 075C */ jalr   $t9
/* 0760 */ sw     $v0, 0x24($sp)
/* 0764 */ lw     $gp, 0x18($sp)
/* 0768 */ lw     $a0, 0x28($sp)
/* 076C */ lw     $t9, GOT_func_800267A4($gp)
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ lw     $v0, 0x24($sp)
/* 077C */ lw     $gp, 0x18($sp)
/* 0780 */ lbu    $v1, 0x8($v0)
.L784:
/* 0784 */ lw     $t9, GOT_text($gp)
/* 0788 */ ori    $t8, $v1, 0xC
/* 078C */ sb     $t8, 0x8($v0)
/* 0790 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_followCarrier)
/* 0794 */ lw     $a1, 0x2C($sp)
/* 0798 */ lw     $a0, 0x28($sp)
/* 079C */ jalr   $t9
/* 07A0 */ addiu  $a2, $v0, 0xA
/* 07A4 */ lw     $gp, 0x18($sp)
/* 07A8 */ lw     $ra, 0x1C($sp)
/* 07AC */ addiu  $sp, $sp, 0x28
/* 07B0 */ jr     $ra
/* 07B4 */ nop

# Export: carrier lets go; picks the nearer curve point and falls to the given height.
# export 9
glabel CFSupTreasureCh_drop
/* 07B8 */ lui    $gp, 0x0
/* 07BC */ ori    $gp, $gp, 0x0
/* 07C0 */ nop
/* 07C4 */ addiu  $sp, $sp, -0x48
/* 07C8 */ sw     $s0, 0x14($sp)
/* 07CC */ mtc1   $a2, $f12
/* 07D0 */ or     $s0, $a0, $zero
/* 07D4 */ sw     $ra, 0x1C($sp)
/* 07D8 */ sw     $gp, 0x18($sp)
/* 07DC */ sw     $a1, 0x4C($sp)
/* 07E0 */ lw     $v0, 0xB8($s0)
/* 07E4 */ or     $a0, $s0, $zero
/* 07E8 */ addiu  $a1, $zero, 0xA
/* 07EC */ lbu    $t6, 0x8($v0)
/* 07F0 */ swc1   $f12, 0x0($v0)
/* 07F4 */ andi   $t8, $t6, 0xFFF3
/* 07F8 */ ori    $t9, $t8, 0x10
/* 07FC */ sb     $t8, 0x8($v0)
/* 0800 */ sb     $t9, 0x8($v0)
/* 0804 */ lw     $t0, 0x50($s0)
/* 0808 */ lw     $t9, GOT_text($gp)
/* 080C */ lwc1   $f4, 0x4($t0)
/* 0810 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_distanceToTag)
/* 0814 */ jalr   $t9
/* 0818 */ swc1   $f4, 0x8($s0)
/* 081C */ lw     $gp, 0x18($sp)
/* 0820 */ swc1   $f0, 0x24($sp)
/* 0824 */ or     $a0, $s0, $zero
/* 0828 */ lw     $t9, GOT_text($gp)
/* 082C */ addiu  $a1, $zero, 0xC
/* 0830 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_distanceToTag)
/* 0834 */ jalr   $t9
/* 0838 */ nop
/* 083C */ lwc1   $f6, 0x24($sp)
/* 0840 */ lw     $gp, 0x18($sp)
/* 0844 */ c.lt.s $f6, $f0
/* 0848 */ nop
/* 084C */ bc1f   .L874
/* 0850 */ nop
/* 0854 */ lw     $t9, GOT_text($gp)
/* 0858 */ or     $a0, $s0, $zero
/* 085C */ addiu  $a1, $zero, 0xA
/* 0860 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_distanceToTag)
/* 0864 */ jalr   $t9
/* 0868 */ nop
/* 086C */ b      .L890
/* 0870 */ lw     $gp, 0x18($sp)
.L874:
/* 0874 */ lw     $t9, GOT_text($gp)
/* 0878 */ or     $a0, $s0, $zero
/* 087C */ addiu  $a1, $zero, 0xC
/* 0880 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_distanceToTag)
/* 0884 */ jalr   $t9
/* 0888 */ nop
/* 088C */ lw     $gp, 0x18($sp)
.L890:
/* 0890 */ lui    $at, 0xBF80
/* 0894 */ mtc1   $at, $f8
/* 0898 */ lui    $at, 0x42C8
/* 089C */ c.eq.s $f0, $f8
/* 08A0 */ nop
/* 08A4 */ bc1t   .L968
/* 08A8 */ nop
/* 08AC */ mtc1   $at, $f10
/* 08B0 */ nop
/* 08B4 */ c.lt.s $f0, $f10
/* 08B8 */ nop
/* 08BC */ bc1f   .L968
/* 08C0 */ nop
/* 08C4 */ lw     $t9, GOT_text($gp)
/* 08C8 */ or     $a0, $s0, $zero
/* 08CC */ addiu  $a1, $zero, 0xB
/* 08D0 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_distanceToTag)
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ lw     $gp, 0x18($sp)
/* 08E0 */ swc1   $f0, 0x24($sp)
/* 08E4 */ or     $a0, $s0, $zero
/* 08E8 */ lw     $t9, GOT_text($gp)
/* 08EC */ addiu  $a1, $zero, 0xD
/* 08F0 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_distanceToTag)
/* 08F4 */ jalr   $t9
/* 08F8 */ nop
/* 08FC */ lwc1   $f16, 0x24($sp)
/* 0900 */ lw     $gp, 0x18($sp)
/* 0904 */ c.lt.s $f16, $f0
/* 0908 */ nop
/* 090C */ bc1f   .L934
/* 0910 */ nop
/* 0914 */ lw     $t9, GOT_text($gp)
/* 0918 */ addiu  $a0, $zero, 0xB
/* 091C */ addiu  $a1, $sp, 0x28
/* 0920 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_placeAtTag)
/* 0924 */ jalr   $t9
/* 0928 */ nop
/* 092C */ b      .L950
/* 0930 */ lw     $gp, 0x18($sp)
.L934:
/* 0934 */ lw     $t9, GOT_text($gp)
/* 0938 */ addiu  $a0, $zero, 0xD
/* 093C */ addiu  $a1, $sp, 0x28
/* 0940 */ addiu  $t9, $t9, %lo(CFSupTreasureCh_placeAtTag)
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ lw     $gp, 0x18($sp)
.L950:
/* 0950 */ lwc1   $f18, 0x34($sp)
/* 0954 */ swc1   $f18, 0xC($s0)
/* 0958 */ lwc1   $f4, 0x3C($sp)
/* 095C */ swc1   $f4, 0x14($s0)
/* 0960 */ lh     $t1, 0x28($sp)
/* 0964 */ sh     $t1, 0x0($s0)
.L968:
/* 0968 */ lw     $t9, GOT_objHitsOn($gp)
/* 096C */ or     $a0, $s0, $zero
/* 0970 */ jalr   $t9
/* 0974 */ nop
/* 0978 */ lw     $gp, 0x18($sp)
/* 097C */ or     $a0, $s0, $zero
/* 0980 */ or     $a1, $zero, $zero
/* 0984 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0988 */ jalr   $t9
/* 098C */ nop
/* 0990 */ mtc1   $zero, $f6
/* 0994 */ lw     $gp, 0x18($sp)
/* 0998 */ addiu  $t2, $zero, 0xFF
/* 099C */ sb     $t2, 0x36($s0)
/* 09A0 */ swc1   $f6, 0x28($s0)
/* 09A4 */ lw     $ra, 0x1C($sp)
/* 09A8 */ lw     $s0, 0x14($sp)
/* 09AC */ addiu  $sp, $sp, 0x48
/* 09B0 */ jr     $ra
/* 09B4 */ nop

# Shrinks to 60 %, glides and bobs below the carrier, scrolls its texture.
glabel CFSupTreasureCh_followCarrier
/* 09B8 */ lui    $gp, 0x0
/* 09BC */ ori    $gp, $gp, 0x0
/* 09C0 */ nop
/* 09C4 */ addiu  $sp, $sp, -0x28
/* 09C8 */ lw     $at, GOT_ro($gp)
/* 09CC */ sw     $ra, 0x1C($sp)
/* 09D0 */ sw     $gp, 0x18($sp)
/* 09D4 */ sw     $a1, 0x2C($sp)
/* 09D8 */ sw     $a2, 0x30($sp)
/* 09DC */ or     $a3, $a0, $zero
/* 09E0 */ lwc1   $f12, %lo(ro_AC)($at)
/* 09E4 */ lw     $v0, 0x50($a3)
/* 09E8 */ lwc1   $f0, 0x8($a3)
/* 09EC */ lui    $at, 0x3F00
/* 09F0 */ lwc1   $f4, 0x4($v0)
/* 09F4 */ or     $a0, $a3, $zero
/* 09F8 */ mul.s  $f2, $f4, $f12
/* 09FC */ c.eq.s $f2, $f0
/* 0A00 */ nop
/* 0A04 */ bc1t   .LA68
/* 0A08 */ nop
/* 0A0C */ add.s  $f6, $f0, $f2
/* 0A10 */ mtc1   $at, $f8
/* 0A14 */ nop
/* 0A18 */ mul.s  $f10, $f6, $f8
/* 0A1C */ swc1   $f10, 0x8($a3)
/* 0A20 */ lwc1   $f4, 0x4($v0)
/* 0A24 */ lwc1   $f0, 0x8($a3)
/* 0A28 */ mul.s  $f2, $f4, $f12
/* 0A2C */ c.le.s $f2, $f0
/* 0A30 */ nop
/* 0A34 */ bc1fl  .LA48
/* 0A38 */ sub.s  $f12, $f0, $f2
/* 0A3C */ b      .LA4C
/* 0A40 */ sub.s  $f12, $f0, $f2
/* 0A44 */ sub.s  $f12, $f0, $f2
.LA48:
/* 0A48 */ neg.s  $f12, $f12
.LA4C:
/* 0A4C */ lw     $at, GOT_ro($gp)
/* 0A50 */ lwc1   $f6, %lo(ro_B0)($at)
/* 0A54 */ c.lt.s $f12, $f6
/* 0A58 */ nop
/* 0A5C */ bc1f   .LA68
/* 0A60 */ nop
/* 0A64 */ swc1   $f2, 0x8($a3)
.LA68:
/* 0A68 */ lw     $t9, GOT_objFindTexture($gp)
/* 0A6C */ or     $a1, $zero, $zero
/* 0A70 */ or     $a2, $zero, $zero
/* 0A74 */ jalr   $t9
/* 0A78 */ sw     $a3, 0x28($sp)
/* 0A7C */ lw     $gp, 0x18($sp)
/* 0A80 */ beqz   $v0, .LAF4
/* 0A84 */ lw     $a3, 0x28($sp)
/* 0A88 */ lh     $t6, 0xA($v0)
/* 0A8C */ lw     $t3, GOT_D_8008C950($gp)
/* 0A90 */ lw     $t2, 0x0($v0)
/* 0A94 */ addiu  $t7, $t6, 0x40
/* 0A98 */ bgez   $t7, .LAAC
/* 0A9C */ andi   $t8, $t7, 0x7FF
/* 0AA0 */ beqz   $t8, .LAAC
/* 0AA4 */ nop
/* 0AA8 */ addiu  $t8, $t8, -0x800
.LAAC:
/* 0AAC */ sh     $t8, 0xA($v0)
/* 0AB0 */ lh     $t9, 0xA($v0)
/* 0AB4 */ addiu  $t0, $t9, 0x8
/* 0AB8 */ bgez   $t0, .LACC
/* 0ABC */ andi   $t1, $t0, 0x7FF
/* 0AC0 */ beqz   $t1, .LACC
/* 0AC4 */ nop
/* 0AC8 */ addiu  $t1, $t1, -0x800
.LACC:
/* 0ACC */ sh     $t1, 0x8($v0)
/* 0AD0 */ lbu    $t3, 0x0($t3)
/* 0AD4 */ sll    $t4, $t3, 6
/* 0AD8 */ addu   $t5, $t2, $t4
/* 0ADC */ bgez   $t5, .LAF0
/* 0AE0 */ andi   $t6, $t5, 0x7FF
/* 0AE4 */ beqz   $t6, .LAF0
/* 0AE8 */ nop
/* 0AEC */ addiu  $t6, $t6, -0x800
.LAF0:
/* 0AF0 */ sw     $t6, 0x0($v0)
.LAF4:
/* 0AF4 */ lw     $t7, 0x2C($sp)
/* 0AF8 */ lw     $t8, 0x30($sp)
/* 0AFC */ lw     $t9, GOT_sinCosF_A($gp)
/* 0B00 */ lwc1   $f8, 0xC($t7)
/* 0B04 */ swc1   $f8, 0x24($sp)
/* 0B08 */ lh     $a0, 0x0($t8)
/* 0B0C */ jalr   $t9
/* 0B10 */ sw     $a3, 0x28($sp)
/* 0B14 */ lw     $t9, 0x2C($sp)
/* 0B18 */ lui    $at, 0x41F0
/* 0B1C */ mtc1   $at, $f4
/* 0B20 */ lwc1   $f10, 0x10($t9)
/* 0B24 */ lui    $at, 0x40A0
/* 0B28 */ mtc1   $at, $f8
/* 0B2C */ sub.s  $f6, $f10, $f4
/* 0B30 */ lw     $a3, 0x28($sp)
/* 0B34 */ mul.s  $f10, $f0, $f8
/* 0B38 */ lwc1   $f4, 0x24($sp)
/* 0B3C */ lwc1   $f2, 0xC($a3)
/* 0B40 */ lui    $at, 0x3F00
/* 0B44 */ lwc1   $f12, 0x10($a3)
/* 0B48 */ sub.s  $f8, $f4, $f2
/* 0B4C */ lwc1   $f18, 0x14($t9)
/* 0B50 */ lwc1   $f14, 0x14($a3)
/* 0B54 */ add.s  $f16, $f10, $f6
/* 0B58 */ mtc1   $at, $f10
/* 0B5C */ lui    $at, 0x3E00
/* 0B60 */ lw     $gp, 0x18($sp)
/* 0B64 */ mul.s  $f6, $f8, $f10
/* 0B68 */ sub.s  $f8, $f16, $f12
/* 0B6C */ mtc1   $at, $f10
/* 0B70 */ lui    $at, 0x3F00
/* 0B74 */ lbu    $t0, 0xAF($a3)
/* 0B78 */ lh     $t4, 0x0($a3)
/* 0B7C */ add.s  $f4, $f2, $f6
/* 0B80 */ mul.s  $f6, $f8, $f10
/* 0B84 */ mtc1   $at, $f10
/* 0B88 */ sub.s  $f8, $f18, $f14
/* 0B8C */ swc1   $f4, 0xC($a3)
/* 0B90 */ ori    $t3, $t0, 0x8
/* 0B94 */ andi   $t2, $t3, 0xFFEF
/* 0B98 */ sb     $t3, 0xAF($a3)
/* 0B9C */ add.s  $f4, $f12, $f6
/* 0BA0 */ mul.s  $f6, $f8, $f10
/* 0BA4 */ addiu  $t5, $t4, 0x100
/* 0BA8 */ sb     $t2, 0xAF($a3)
/* 0BAC */ swc1   $f4, 0x10($a3)
/* 0BB0 */ sh     $t5, 0x0($a3)
/* 0BB4 */ add.s  $f4, $f14, $f6
/* 0BB8 */ swc1   $f4, 0x14($a3)
/* 0BBC */ lw     $t6, 0x30($sp)
/* 0BC0 */ lh     $t7, 0x0($t6)
/* 0BC4 */ addiu  $t8, $t7, 0x500
/* 0BC8 */ sh     $t8, 0x0($t6)
/* 0BCC */ lw     $ra, 0x1C($sp)
/* 0BD0 */ jr     $ra
/* 0BD4 */ addiu  $sp, $sp, 0x28

# Reads position and angle of the curve point with a tag.
glabel CFSupTreasureCh_placeAtTag
/* 0BD8 */ lui    $gp, 0x0
/* 0BDC */ ori    $gp, $gp, 0x0
/* 0BE0 */ nop
/* 0BE4 */ addiu  $sp, $sp, -0x20
/* 0BE8 */ sw     $ra, 0x1C($sp)
/* 0BEC */ sw     $gp, 0x18($sp)
/* 0BF0 */ lw     $t6, GOT_gDLL_curves($gp)
/* 0BF4 */ sw     $a1, 0x24($sp)
/* 0BF8 */ lw     $t6, 0x0($t6)
/* 0BFC */ lw     $t7, 0x0($t6)
/* 0C00 */ lw     $t9, 0x40($t7)  # gDLL_curves[15]
/* 0C04 */ jalr   $t9
/* 0C08 */ nop
/* 0C0C */ lw     $gp, 0x18($sp)
/* 0C10 */ lw     $a1, 0x24($sp)
/* 0C14 */ bltz   $v0, .LC6C
/* 0C18 */ or     $a0, $v0, $zero
/* 0C1C */ lw     $t8, GOT_gDLL_curves($gp)
/* 0C20 */ sw     $a1, 0x24($sp)
/* 0C24 */ lw     $t8, 0x0($t8)
/* 0C28 */ lw     $t0, 0x0($t8)
/* 0C2C */ lw     $t9, 0x1C($t0)  # gDLL_curves[6]
/* 0C30 */ jalr   $t9
/* 0C34 */ nop
/* 0C38 */ lw     $a1, 0x24($sp)
/* 0C3C */ lwc1   $f4, 0x8($v0)
/* 0C40 */ lw     $gp, 0x18($sp)
/* 0C44 */ swc1   $f4, 0xC($a1)
/* 0C48 */ lwc1   $f6, 0xC($v0)
/* 0C4C */ swc1   $f6, 0x10($a1)
/* 0C50 */ lwc1   $f8, 0x10($v0)
/* 0C54 */ swc1   $f8, 0x14($a1)
/* 0C58 */ lb     $t1, 0x2C($v0)
/* 0C5C */ addiu  $v0, $zero, 0x1
/* 0C60 */ sll    $t2, $t1, 8
/* 0C64 */ b      .LC70
/* 0C68 */ sh     $t2, 0x0($a1)
.LC6C:
/* 0C6C */ or     $v0, $zero, $zero
.LC70:
/* 0C70 */ lw     $ra, 0x1C($sp)
/* 0C74 */ addiu  $sp, $sp, 0x20
/* 0C78 */ jr     $ra
/* 0C7C */ nop

# Distance to the curve point with a tag, -1 if there is none.
glabel CFSupTreasureCh_distanceToTag
/* 0C80 */ lui    $gp, 0x0
/* 0C84 */ ori    $gp, $gp, 0x0
/* 0C88 */ nop
/* 0C8C */ addiu  $sp, $sp, -0x20
/* 0C90 */ sw     $ra, 0x1C($sp)
/* 0C94 */ sw     $gp, 0x18($sp)
/* 0C98 */ sw     $a0, 0x20($sp)
/* 0C9C */ lw     $t6, GOT_gDLL_curves($gp)
/* 0CA0 */ or     $a0, $a1, $zero
/* 0CA4 */ lw     $t6, 0x0($t6)
/* 0CA8 */ lw     $t7, 0x0($t6)
/* 0CAC */ lw     $t9, 0x40($t7)  # gDLL_curves[15]
/* 0CB0 */ jalr   $t9
/* 0CB4 */ nop
/* 0CB8 */ lw     $gp, 0x18($sp)
/* 0CBC */ bltz   $v0, .LCE8
/* 0CC0 */ or     $a1, $v0, $zero
/* 0CC4 */ lw     $t8, GOT_gDLL_curves($gp)
/* 0CC8 */ lw     $a0, 0x20($sp)
/* 0CCC */ lw     $t8, 0x0($t8)
/* 0CD0 */ lw     $t0, 0x0($t8)
/* 0CD4 */ lw     $t9, 0x24($t0)  # gDLL_curves[8]
/* 0CD8 */ jalr   $t9
/* 0CDC */ nop
/* 0CE0 */ b      .LCF4
/* 0CE4 */ lw     $gp, 0x18($sp)
.LCE8:
/* 0CE8 */ lui    $at, 0xBF80
/* 0CEC */ mtc1   $at, $f0
/* 0CF0 */ nop
.LCF4:
/* 0CF4 */ lw     $ra, 0x1C($sp)
/* 0CF8 */ addiu  $sp, $sp, 0x20
/* 0CFC */ jr     $ra
/* 0D00 */ nop
/* 0D04 */ nop
/* 0D08 */ nop
/* 0D0C */ nop

dll_rodata
ro_0:
    .asciz " Treasure Created  With the Baby"
    .balign 4
    .asciz " NO TREASURE FAIL "
    .balign 4
    .asciz " Treasure Freeded"
    .balign 4
    .asciz " RET "
    .balign 4
    .asciz " FLY AWAY BADY "
    .balign 4
    .asciz " Error Could not find node "
    .balign 4
    .asciz "CURVEPOINT :Error Could not find node "
    .balign 4
ro_A8:
    .word 0x3CF5C28F  # 0.03f
ro_AC:
    .word 0x3F19999A  # 0.6f
ro_B0:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
