# DLL 400 (id 0x80BF): CFLevelControl (objects: CFLevelControl)
# text 0x13C0, rodata 0x150, data 0x150, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   CFLevelControl_ctor
dll_dtor   CFLevelControl_dtor
dll_export CFLevelControl_setup  # 0
dll_export CFLevelControl_control  # 1
dll_export CFLevelControl_update  # 2
dll_export CFLevelControl_print  # 3
dll_export CFLevelControl_free  # 4
dll_export CFLevelControl_getModelFlags  # 5
dll_export CFLevelControl_getStateSize  # 6
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import dllLoad, 0x14
got_import menuSet, 0x18
got_import bitTableSet, 0x1C
got_import func_80048498, 0x20
got_import func_80060B20, 0x24
got_import objDrawModel, 0x28
got_import func_80014A80, 0x2C
got_import dllFree, 0x30
got_import gDLL_gameplay, 0x34
got_import objFindByPlacementId, 0x38
got_import camDistanceToActive, 0x3C
got_import objFindNearestInGroupTo, 0x40
got_import D_8008CA24, 0x44
got_import trackFindRecord, 0x48
got_import mapSaveObjectPosition, 0x4C
got_import gDLL_screenfade, 0x50
got_import gDLL_amsfx, 0x54
got_import mathRnd, 0x58
dll_gp_relocs
    .word CFLevelControl_setup
    .word CFLevelControl_control
    .word CFLevelControl_print
    .word CFLevelControl_free
    .word CFLevelControl_getBit
    .word CFLevelControl_updateGroups
    .word CFLevelControl_initGroups
    .word CFLevelControl_setWhenAllSet
    .word CFLevelControl_updateBits41And43
    .word CFLevelControl_unloadFinishedGroups
    .word CFLevelControl_loadRequestedGroups
    .word CFLevelControl_updateGroupsByDistance
    .word CFLevelControl_savePositions
    .word CFLevelControl_findSavedPosition
    .word CFLevelControl_unloadTreasureGroup
    .word CFLevelControl_updateExplosions
dll_data_relocs
    .word data_D4
    .word data_DC
    .word data_E4
    .word data_EC
    .word data_F4
    .word data_FC
    .word data_104
    .word data_10C
dll_got_end

dll_text

glabel CFLevelControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFLevelControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFLevelControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $a0, 0x20($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t6, 0x20($sp)
/* 0040 */ addiu  $t7, $zero, 0x1
/* 0044 */ addiu  $a0, $zero, 0x575
/* 0048 */ lw     $v0, 0xB8($t6)
/* 004C */ sb     $t7, 0x1($v0)
/* 0050 */ lw     $t9, GOT_bitTableGet($gp)
/* 0054 */ jalr   $t9
/* 0058 */ nop
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lw     $a0, 0x20($sp)
/* 0064 */ lw     $t9, GOT_text($gp)
/* 0068 */ lw     $at, GOT_data($gp)
/* 006C */ lw     $a1, GOT_data($gp)
/* 0070 */ lw     $a2, GOT_data($gp)
/* 0074 */ addiu  $t9, $t9, %lo(CFLevelControl_initGroups)
/* 0078 */ sw     $v0, %lo(data_0)($at)
/* 007C */ addiu  $a1, $a1, %lo(data_D0)
/* 0080 */ jalr   $t9
/* 0084 */ lw     $a2, %lo(data_110)($a2)
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ addiu  $a0, $zero, 0x2004
/* 0090 */ addiu  $a1, $zero, 0x1
/* 0094 */ lw     $t9, GOT_dllLoad($gp)
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ addiu  $a0, $zero, 0x35
/* 00A8 */ lw     $t9, GOT_menuSet($gp)
/* 00AC */ lw     $at, GOT_data($gp)
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $v0, %lo(data_4)($at)
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x20
/* 00C4 */ jr     $ra
/* 00C8 */ nop

# export 1
glabel CFLevelControl_control
/* 00CC */ lui    $gp, 0x0
/* 00D0 */ ori    $gp, $gp, 0x0
/* 00D4 */ nop
/* 00D8 */ addiu  $sp, $sp, -0x28
/* 00DC */ sw     $ra, 0x1C($sp)
/* 00E0 */ sw     $gp, 0x18($sp)
/* 00E4 */ sw     $a0, 0x28($sp)
/* 00E8 */ lw     $t6, 0x28($sp)
/* 00EC */ lw     $v0, 0xB8($t6)
/* 00F0 */ lbu    $t7, 0x1($v0)
/* 00F4 */ andi   $t8, $t7, 0x1
/* 00F8 */ beqz   $t8, .L130
/* 00FC */ nop
/* 0100 */ lw     $t9, GOT_text($gp)
/* 0104 */ lw     $a0, GOT_data($gp)
/* 0108 */ addiu  $a1, $zero, 0x5
/* 010C */ addiu  $t9, $t9, %lo(CFLevelControl_savePositions)
/* 0110 */ sw     $v0, 0x24($sp)
/* 0114 */ jalr   $t9
/* 0118 */ addiu  $a0, $a0, %lo(data_6C)
/* 011C */ lw     $v0, 0x24($sp)
/* 0120 */ lw     $gp, 0x18($sp)
/* 0124 */ lbu    $t9, 0x1($v0)
/* 0128 */ andi   $t0, $t9, 0xFFFE
/* 012C */ sb     $t0, 0x1($v0)
.L130:
/* 0130 */ lw     $t9, GOT_text($gp)
/* 0134 */ lw     $a1, GOT_data($gp)
/* 0138 */ lw     $a2, GOT_data($gp)
/* 013C */ addiu  $t9, $t9, %lo(CFLevelControl_updateGroups)
/* 0140 */ lw     $a0, 0x28($sp)
/* 0144 */ addiu  $a1, $a1, %lo(data_D0)
/* 0148 */ jalr   $t9
/* 014C */ lw     $a2, %lo(data_110)($a2)
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ addiu  $a0, $zero, 0x30A
/* 0158 */ addiu  $a2, $zero, 0x4
/* 015C */ lw     $t9, GOT_text($gp)
/* 0160 */ lw     $a1, GOT_data($gp)
/* 0164 */ addiu  $t9, $t9, %lo(CFLevelControl_setWhenAllSet)
/* 0168 */ jalr   $t9
/* 016C */ addiu  $a1, $a1, %lo(data_20)
/* 0170 */ beqz   $v0, .L190
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ lw     $t9, GOT_bitTableSet($gp)
/* 017C */ addiu  $a0, $zero, 0x33D
/* 0180 */ addiu  $a1, $zero, 0x1
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x18($sp)
.L190:
/* 0190 */ lw     $t9, GOT_text($gp)
/* 0194 */ lw     $a1, GOT_data($gp)
/* 0198 */ addiu  $a0, $zero, 0x4BE
/* 019C */ addiu  $t9, $t9, %lo(CFLevelControl_setWhenAllSet)
/* 01A0 */ addiu  $a2, $zero, 0x2
/* 01A4 */ jalr   $t9
/* 01A8 */ addiu  $a1, $a1, %lo(data_34)
/* 01AC */ lw     $gp, 0x18($sp)
/* 01B0 */ addiu  $a0, $zero, 0x4DD
/* 01B4 */ addiu  $a2, $zero, 0x2
/* 01B8 */ lw     $t9, GOT_text($gp)
/* 01BC */ lw     $a1, GOT_data($gp)
/* 01C0 */ addiu  $t9, $t9, %lo(CFLevelControl_setWhenAllSet)
/* 01C4 */ jalr   $t9
/* 01C8 */ addiu  $a1, $a1, %lo(data_2C)
/* 01CC */ lw     $gp, 0x18($sp)
/* 01D0 */ lw     $t9, GOT_text($gp)
/* 01D4 */ addiu  $t9, $t9, %lo(CFLevelControl_updateBits41And43)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lw     $gp, 0x18($sp)
/* 01E4 */ addiu  $a1, $zero, 0x3
/* 01E8 */ lw     $t9, GOT_text($gp)
/* 01EC */ lw     $a0, GOT_data($gp)
/* 01F0 */ addiu  $t9, $t9, %lo(CFLevelControl_unloadFinishedGroups)
/* 01F4 */ jalr   $t9
/* 01F8 */ addiu  $a0, $a0, %lo(data_54)
/* 01FC */ lw     $gp, 0x18($sp)
/* 0200 */ addiu  $a1, $zero, 0x5
/* 0204 */ lw     $t9, GOT_text($gp)
/* 0208 */ lw     $a0, GOT_data($gp)
/* 020C */ addiu  $t9, $t9, %lo(CFLevelControl_updateGroupsByDistance)
/* 0210 */ jalr   $t9
/* 0214 */ addiu  $a0, $a0, %lo(data_6C)
/* 0218 */ lw     $gp, 0x18($sp)
/* 021C */ addiu  $a0, $zero, 0x526
/* 0220 */ lw     $t9, GOT_bitTableGet($gp)
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ bnez   $v0, .L250
/* 0230 */ lw     $gp, 0x18($sp)
/* 0234 */ lw     $t9, GOT_text($gp)
/* 0238 */ lw     $a0, GOT_data($gp)
/* 023C */ addiu  $a1, $zero, 0x1
/* 0240 */ addiu  $t9, $t9, %lo(CFLevelControl_loadRequestedGroups)
/* 0244 */ jalr   $t9
/* 0248 */ addiu  $a0, $a0, %lo(data_114)
/* 024C */ lw     $gp, 0x18($sp)
.L250:
/* 0250 */ lw     $t9, GOT_text($gp)
/* 0254 */ lw     $a0, 0x28($sp)
/* 0258 */ addiu  $t9, $t9, %lo(CFLevelControl_updateExplosions)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $gp, 0x18($sp)
/* 0268 */ lw     $t9, GOT_text($gp)
/* 026C */ addiu  $t9, $t9, %lo(CFLevelControl_unloadTreasureGroup)
/* 0270 */ jalr   $t9
/* 0274 */ nop
/* 0278 */ lw     $gp, 0x18($sp)
/* 027C */ lw     $t9, GOT_func_80048498($gp)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lw     $gp, 0x18($sp)
/* 028C */ or     $a1, $v0, $zero
/* 0290 */ lw     $t9, GOT_func_80060B20($gp)
/* 0294 */ lw     $a0, GOT_ro($gp)
/* 0298 */ jalr   $t9
/* 029C */ addiu  $a0, $a0, %lo(ro_0)
/* 02A0 */ lw     $gp, 0x18($sp)
/* 02A4 */ lw     $ra, 0x1C($sp)
/* 02A8 */ addiu  $sp, $sp, 0x28
/* 02AC */ jr     $ra
/* 02B0 */ nop

# export 2
glabel CFLevelControl_update
/* 02B4 */ sw     $a0, 0x0($sp)
/* 02B8 */ jr     $ra
/* 02BC */ nop

# export 3
glabel CFLevelControl_print
/* 02C0 */ lui    $gp, 0x0
/* 02C4 */ ori    $gp, $gp, 0x0
/* 02C8 */ nop
/* 02CC */ addiu  $sp, $sp, -0x28
/* 02D0 */ sw     $ra, 0x24($sp)
/* 02D4 */ sw     $gp, 0x20($sp)
/* 02D8 */ lb     $t6, 0x3F($sp)
/* 02DC */ lw     $t7, 0x38($sp)
/* 02E0 */ lui    $at, 0x3F80
/* 02E4 */ beql   $t6, $zero, .L308
/* 02E8 */ lw     $ra, 0x24($sp)
/* 02EC */ lw     $t9, GOT_objDrawModel($gp)
/* 02F0 */ mtc1   $at, $f18
/* 02F4 */ sw     $t7, 0x10($sp)
/* 02F8 */ jalr   $t9
/* 02FC */ swc1   $f18, 0x14($sp)
/* 0300 */ lw     $gp, 0x20($sp)
/* 0304 */ lw     $ra, 0x24($sp)
.L308:
/* 0308 */ addiu  $sp, $sp, 0x28
/* 030C */ jr     $ra
/* 0310 */ nop

# export 4
glabel CFLevelControl_free
/* 0314 */ lui    $gp, 0x0
/* 0318 */ ori    $gp, $gp, 0x0
/* 031C */ nop
/* 0320 */ addiu  $sp, $sp, -0x20
/* 0324 */ sw     $ra, 0x1C($sp)
/* 0328 */ sw     $gp, 0x18($sp)
/* 032C */ sw     $a0, 0x20($sp)
/* 0330 */ sw     $a1, 0x24($sp)
/* 0334 */ lw     $t9, GOT_func_80014A80($gp)
/* 0338 */ addiu  $a0, $zero, 0x35
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x18($sp)
/* 0348 */ lw     $a0, GOT_data($gp)
/* 034C */ lw     $a0, %lo(data_4)($a0)
/* 0350 */ beql   $a0, $zero, .L36C
/* 0354 */ lw     $ra, 0x1C($sp)
/* 0358 */ lw     $t9, GOT_dllFree($gp)
/* 035C */ jalr   $t9
/* 0360 */ nop
/* 0364 */ lw     $gp, 0x18($sp)
/* 0368 */ lw     $ra, 0x1C($sp)
.L36C:
/* 036C */ addiu  $sp, $sp, 0x20
/* 0370 */ jr     $ra
/* 0374 */ nop

# export 5
glabel CFLevelControl_getModelFlags
/* 0378 */ sw     $a0, 0x0($sp)
/* 037C */ or     $v0, $zero, $zero
/* 0380 */ jr     $ra
/* 0384 */ nop

# export 6
glabel CFLevelControl_getStateSize
/* 0388 */ sw     $a0, 0x0($sp)
/* 038C */ sw     $a1, 0x4($sp)
/* 0390 */ addiu  $v0, $zero, 0x4
/* 0394 */ jr     $ra
/* 0398 */ nop

# One bit of a bit table value.
glabel CFLevelControl_getBit
/* 039C */ lui    $gp, 0x0
/* 03A0 */ ori    $gp, $gp, 0x0
/* 03A4 */ nop
/* 03A8 */ addiu  $sp, $sp, -0x20
/* 03AC */ sw     $a0, 0x20($sp)
/* 03B0 */ sll    $t6, $a0, 16
/* 03B4 */ sra    $a0, $t6, 16
/* 03B8 */ sw     $ra, 0x1C($sp)
/* 03BC */ sw     $gp, 0x18($sp)
/* 03C0 */ sw     $a1, 0x24($sp)
/* 03C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 03C8 */ jalr   $t9
/* 03CC */ nop
/* 03D0 */ lw     $t8, 0x24($sp)
/* 03D4 */ lw     $gp, 0x18($sp)
/* 03D8 */ lw     $ra, 0x1C($sp)
/* 03DC */ srlv   $v0, $v0, $t8
/* 03E0 */ andi   $t9, $v0, 0x1
/* 03E4 */ or     $v0, $t9, $zero
/* 03E8 */ jr     $ra
/* 03EC */ addiu  $sp, $sp, 0x20

# When a bit of a list gets set, switches the object group of that list; group 5 turns the others off and on again.
glabel CFLevelControl_updateGroups
/* 03F0 */ lui    $gp, 0x0
/* 03F4 */ ori    $gp, $gp, 0x0
/* 03F8 */ nop
/* 03FC */ addiu  $sp, $sp, -0x58
/* 0400 */ sw     $s6, 0x2C($sp)
/* 0404 */ or     $s6, $a0, $zero
/* 0408 */ sw     $ra, 0x3C($sp)
/* 040C */ sw     $fp, 0x38($sp)
/* 0410 */ sw     $gp, 0x34($sp)
/* 0414 */ sw     $s7, 0x30($sp)
/* 0418 */ sw     $s5, 0x28($sp)
/* 041C */ sw     $s4, 0x24($sp)
/* 0420 */ sw     $s3, 0x20($sp)
/* 0424 */ sw     $s2, 0x1C($sp)
/* 0428 */ sw     $s1, 0x18($sp)
/* 042C */ sw     $s0, 0x14($sp)
/* 0430 */ sw     $a1, 0x5C($sp)
/* 0434 */ sw     $a2, 0x60($sp)
/* 0438 */ lw     $t6, 0x60($sp)
/* 043C */ sw     $zero, 0x54($sp)
/* 0440 */ addiu  $fp, $zero, 0x1F
/* 0444 */ blez   $t6, .L64C
/* 0448 */ addiu  $s3, $zero, -0x1
/* 044C */ lw     $s7, GOT_gDLL_gameplay($gp)
.L450:
/* 0450 */ lw     $t7, 0x54($sp)
/* 0454 */ lw     $t9, 0x5C($sp)
/* 0458 */ or     $s4, $zero, $zero
/* 045C */ sll    $t8, $t7, 3
/* 0460 */ addu   $s5, $t8, $t9
/* 0464 */ lw     $v0, 0x4($s5)
/* 0468 */ sw     $zero, 0x40($sp)
/* 046C */ lbu    $t0, 0x1($s5)
/* 0470 */ or     $s2, $s5, $zero
/* 0474 */ or     $s1, $zero, $zero
/* 0478 */ blez   $t0, .L4CC
/* 047C */ or     $s0, $v0, $zero
.L480:
/* 0480 */ lh     $a0, 0x0($s0)
/* 0484 */ bne    $s3, $a0, .L498
/* 0488 */ nop
/* 048C */ lbu    $v0, 0x1($s2)
/* 0490 */ b      .L4BC
/* 0494 */ sll    $v1, $v0, 1
.L498:
/* 0498 */ lw     $t9, GOT_bitTableGet($gp)
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ beqz   $v0, .L4B4
/* 04A8 */ lw     $gp, 0x34($sp)
/* 04AC */ sh     $s3, 0x0($s0)
/* 04B0 */ addiu  $s4, $zero, 0x1
.L4B4:
/* 04B4 */ lbu    $v0, 0x1($s2)
/* 04B8 */ sll    $v1, $v0, 1
.L4BC:
/* 04BC */ addiu  $s1, $s1, 0x2
/* 04C0 */ slt    $at, $s1, $v1
/* 04C4 */ bnez   $at, .L480
/* 04C8 */ addiu  $s0, $s0, 0x2
.L4CC:
/* 04CC */ beql   $s4, $zero, .L528
/* 04D0 */ lw     $t4, 0x40($sp)
/* 04D4 */ lw     $t9, GOT_text($gp)
/* 04D8 */ addiu  $a0, $zero, 0x458
/* 04DC */ lbu    $a1, 0x2($s5)
/* 04E0 */ addiu  $t9, $t9, %lo(CFLevelControl_getBit)
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lbu    $a2, 0x0($s5)
/* 04F0 */ lw     $gp, 0x34($sp)
/* 04F4 */ beql   $v0, $a2, .L528
/* 04F8 */ lw     $t4, 0x40($sp)
/* 04FC */ lw     $t1, 0x0($s7)
/* 0500 */ lb     $a0, 0xAC($s6)
/* 0504 */ lbu    $a1, 0x2($s5)
/* 0508 */ lw     $t2, 0x0($t1)
/* 050C */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 0510 */ jalr   $t9
/* 0514 */ nop
/* 0518 */ addiu  $t3, $zero, 0x1
/* 051C */ lw     $gp, 0x34($sp)
/* 0520 */ sw     $t3, 0x40($sp)
/* 0524 */ lw     $t4, 0x40($sp)
.L528:
/* 0528 */ beql   $t4, $zero, .L63C
/* 052C */ lw     $t7, 0x54($sp)
/* 0530 */ lbu    $t5, 0x2($s5)
/* 0534 */ addiu  $at, $zero, 0x5
/* 0538 */ bnel   $t5, $at, .L63C
/* 053C */ lw     $t7, 0x54($sp)
/* 0540 */ lbu    $t6, 0x0($s5)
/* 0544 */ addiu  $at, $zero, 0x1
/* 0548 */ or     $v0, $zero, $zero
/* 054C */ bne    $t6, $at, .L5CC
/* 0550 */ nop
/* 0554 */ lw     $s1, GOT_data($gp)
/* 0558 */ or     $s0, $zero, $zero
/* 055C */ addiu  $s1, $s1, %lo(data_11C)
.L560:
/* 0560 */ lw     $t9, GOT_text($gp)
/* 0564 */ addiu  $a0, $zero, 0x458
/* 0568 */ or     $a1, $s0, $zero
/* 056C */ addiu  $t9, $t9, %lo(CFLevelControl_getBit)
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ beqz   $v0, .L5B8
/* 057C */ lw     $gp, 0x34($sp)
/* 0580 */ lbu    $t7, 0x2($s5)
/* 0584 */ beql   $s0, $t7, .L5BC
/* 0588 */ addiu  $s0, $s0, 0x1
/* 058C */ lw     $t8, 0x0($s7)
/* 0590 */ sh     $s0, 0x0($s1)
/* 0594 */ addiu  $s1, $s1, 0x2
/* 0598 */ lw     $t0, 0x0($t8)
/* 059C */ lb     $a0, 0xAC($s6)
/* 05A0 */ or     $a1, $s0, $zero
/* 05A4 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 05A8 */ or     $a2, $zero, $zero
/* 05AC */ jalr   $t9
/* 05B0 */ nop
/* 05B4 */ lw     $gp, 0x34($sp)
.L5B8:
/* 05B8 */ addiu  $s0, $s0, 0x1
.L5BC:
/* 05BC */ bne    $s0, $fp, .L560
/* 05C0 */ nop
/* 05C4 */ b      .L638
/* 05C8 */ sh     $s3, 0x0($s1)
.L5CC:
/* 05CC */ lw     $t1, GOT_data($gp)
/* 05D0 */ lh     $t1, %lo(data_11C)($t1)
/* 05D4 */ beql   $s3, $t1, .L63C
/* 05D8 */ lw     $t7, 0x54($sp)
/* 05DC */ lw     $t3, GOT_data($gp)
/* 05E0 */ sll    $t2, $v0, 1
/* 05E4 */ addiu  $t3, $t3, %lo(data_11C)
/* 05E8 */ addu   $s1, $t2, $t3
/* 05EC */ lh     $s0, 0x0($s1)
/* 05F0 */ lw     $t4, 0x0($s7)
.L5F4:
/* 05F4 */ lb     $a0, 0xAC($s6)
/* 05F8 */ or     $a1, $s0, $zero
/* 05FC */ lw     $t5, 0x0($t4)
/* 0600 */ addiu  $a2, $zero, 0x1
/* 0604 */ lw     $t9, 0x50($t5)  # gDLL_gameplay[19]
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lh     $s0, 0x2($s1)
/* 0614 */ lw     $gp, 0x34($sp)
/* 0618 */ addiu  $s1, $s1, 0x2
/* 061C */ beql   $s3, $s0, .L63C
/* 0620 */ lw     $t7, 0x54($sp)
/* 0624 */ lw     $t6, GOT_data($gp)
/* 0628 */ addiu  $t6, $t6, 0x15A
/* 062C */ sltu   $at, $s1, $t6
/* 0630 */ bnel   $at, $zero, .L5F4
/* 0634 */ lw     $t4, 0x0($s7)
.L638:
/* 0638 */ lw     $t7, 0x54($sp)
.L63C:
/* 063C */ lw     $t0, 0x60($sp)
/* 0640 */ addiu  $t8, $t7, 0x1
/* 0644 */ bne    $t8, $t0, .L450
/* 0648 */ sw     $t8, 0x54($sp)
.L64C:
/* 064C */ lw     $ra, 0x3C($sp)
/* 0650 */ lw     $s0, 0x14($sp)
/* 0654 */ lw     $s1, 0x18($sp)
/* 0658 */ lw     $s2, 0x1C($sp)
/* 065C */ lw     $s3, 0x20($sp)
/* 0660 */ lw     $s4, 0x24($sp)
/* 0664 */ lw     $s5, 0x28($sp)
/* 0668 */ lw     $s6, 0x2C($sp)
/* 066C */ lw     $s7, 0x30($sp)
/* 0670 */ lw     $fp, 0x38($sp)
/* 0674 */ jr     $ra
/* 0678 */ addiu  $sp, $sp, 0x58

# Same lists at the start: compares the bits for on and off and loads the groups that should be on.
glabel CFLevelControl_initGroups
/* 067C */ lui    $gp, 0x0
/* 0680 */ ori    $gp, $gp, 0x0
/* 0684 */ nop
/* 0688 */ addiu  $sp, $sp, -0x40
/* 068C */ sw     $s7, 0x30($sp)
/* 0690 */ or     $s7, $a1, $zero
/* 0694 */ sw     $ra, 0x3C($sp)
/* 0698 */ sw     $fp, 0x38($sp)
/* 069C */ sw     $gp, 0x34($sp)
/* 06A0 */ sw     $s6, 0x2C($sp)
/* 06A4 */ sw     $s5, 0x28($sp)
/* 06A8 */ sw     $s4, 0x24($sp)
/* 06AC */ sw     $s3, 0x20($sp)
/* 06B0 */ sw     $s2, 0x1C($sp)
/* 06B4 */ sw     $s1, 0x18($sp)
/* 06B8 */ sw     $s0, 0x14($sp)
/* 06BC */ sw     $a0, 0x40($sp)
/* 06C0 */ sw     $a2, 0x48($sp)
/* 06C4 */ lw     $t6, 0x48($sp)
/* 06C8 */ or     $s6, $zero, $zero
/* 06CC */ addiu  $s4, $zero, -0x1
/* 06D0 */ blezl  $t6, .L800
/* 06D4 */ lw     $ra, 0x3C($sp)
/* 06D8 */ lw     $fp, GOT_gDLL_gameplay($gp)
/* 06DC */ sll    $t7, $s6, 3
.L6E0:
/* 06E0 */ addu   $s2, $t7, $s7
/* 06E4 */ lbu    $t8, 0x1($s2)
/* 06E8 */ lw     $v0, 0x4($s2)
/* 06EC */ or     $s3, $zero, $zero
/* 06F0 */ blez   $t8, .L748
/* 06F4 */ or     $s1, $zero, $zero
/* 06F8 */ or     $s0, $v0, $zero
.L6FC:
/* 06FC */ lh     $a0, 0x0($s0)
/* 0700 */ bne    $s4, $a0, .L714
/* 0704 */ nop
/* 0708 */ lbu    $v0, 0x1($s2)
/* 070C */ b      .L738
/* 0710 */ sll    $v1, $v0, 1
.L714:
/* 0714 */ lw     $t9, GOT_bitTableGet($gp)
/* 0718 */ jalr   $t9
/* 071C */ nop
/* 0720 */ beqz   $v0, .L730
/* 0724 */ lw     $gp, 0x34($sp)
/* 0728 */ sh     $s4, 0x0($s0)
/* 072C */ addiu  $s3, $s3, 0x1
.L730:
/* 0730 */ lbu    $v0, 0x1($s2)
/* 0734 */ sll    $v1, $v0, 1
.L738:
/* 0738 */ addiu  $s1, $s1, 0x2
/* 073C */ slt    $at, $s1, $v1
/* 0740 */ bnez   $at, .L6FC
/* 0744 */ addiu  $s0, $s0, 0x2
.L748:
/* 0748 */ addiu  $s6, $s6, 0x1
/* 074C */ sll    $t9, $s6, 3
/* 0750 */ addu   $s5, $t9, $s7
/* 0754 */ lbu    $t0, 0x1($s5)
/* 0758 */ or     $s2, $s5, $zero
/* 075C */ lw     $v0, 0x4($s5)
/* 0760 */ blez   $t0, .L7B8
/* 0764 */ or     $s1, $zero, $zero
/* 0768 */ or     $s0, $v0, $zero
.L76C:
/* 076C */ lh     $a0, 0x0($s0)
/* 0770 */ bne    $s4, $a0, .L784
/* 0774 */ nop
/* 0778 */ lbu    $v0, 0x1($s2)
/* 077C */ b      .L7A8
/* 0780 */ sll    $v1, $v0, 1
.L784:
/* 0784 */ lw     $t9, GOT_bitTableGet($gp)
/* 0788 */ jalr   $t9
/* 078C */ nop
/* 0790 */ beqz   $v0, .L7A0
/* 0794 */ lw     $gp, 0x34($sp)
/* 0798 */ sh     $s4, 0x0($s0)
/* 079C */ addiu  $s3, $s3, -0x1
.L7A0:
/* 07A0 */ lbu    $v0, 0x1($s2)
/* 07A4 */ sll    $v1, $v0, 1
.L7A8:
/* 07A8 */ addiu  $s1, $s1, 0x2
/* 07AC */ slt    $at, $s1, $v1
/* 07B0 */ bnez   $at, .L76C
/* 07B4 */ addiu  $s0, $s0, 0x2
.L7B8:
/* 07B8 */ beql   $s3, $zero, .L7EC
/* 07BC */ lw     $t4, 0x48($sp)
/* 07C0 */ lw     $t2, 0x0($fp)
/* 07C4 */ lw     $t1, 0x40($sp)
/* 07C8 */ lbu    $a1, 0x2($s5)
/* 07CC */ lw     $t3, 0x0($t2)
/* 07D0 */ addiu  $a2, $zero, 0x1
/* 07D4 */ lb     $a0, 0xAC($t1)
/* 07D8 */ lw     $t9, 0x50($t3)  # gDLL_gameplay[19]
/* 07DC */ jalr   $t9
/* 07E0 */ nop
/* 07E4 */ lw     $gp, 0x34($sp)
/* 07E8 */ lw     $t4, 0x48($sp)
.L7EC:
/* 07EC */ addiu  $s6, $s6, 0x1
/* 07F0 */ slt    $at, $s6, $t4
/* 07F4 */ bnel   $at, $zero, .L6E0
/* 07F8 */ sll    $t7, $s6, 3
/* 07FC */ lw     $ra, 0x3C($sp)
.L800:
/* 0800 */ lw     $s0, 0x14($sp)
/* 0804 */ lw     $s1, 0x18($sp)
/* 0808 */ lw     $s2, 0x1C($sp)
/* 080C */ lw     $s3, 0x20($sp)
/* 0810 */ lw     $s4, 0x24($sp)
/* 0814 */ lw     $s5, 0x28($sp)
/* 0818 */ lw     $s6, 0x2C($sp)
/* 081C */ lw     $s7, 0x30($sp)
/* 0820 */ lw     $fp, 0x38($sp)
/* 0824 */ jr     $ra
/* 0828 */ addiu  $sp, $sp, 0x40

# Sets a bit once all bits of a list are set; true if it is set.
glabel CFLevelControl_setWhenAllSet
/* 082C */ lui    $gp, 0x0
/* 0830 */ ori    $gp, $gp, 0x0
/* 0834 */ nop
/* 0838 */ addiu  $sp, $sp, -0x30
/* 083C */ sw     $s3, 0x24($sp)
/* 0840 */ sw     $s1, 0x1C($sp)
/* 0844 */ or     $s1, $a1, $zero
/* 0848 */ or     $s3, $a2, $zero
/* 084C */ sw     $ra, 0x2C($sp)
/* 0850 */ sw     $gp, 0x28($sp)
/* 0854 */ sw     $s2, 0x20($sp)
/* 0858 */ sw     $s0, 0x18($sp)
/* 085C */ sw     $a0, 0x30($sp)
/* 0860 */ lw     $t9, GOT_bitTableGet($gp)
/* 0864 */ or     $s2, $zero, $zero
/* 0868 */ lh     $a0, 0x32($sp)
/* 086C */ jalr   $t9
/* 0870 */ nop
/* 0874 */ beqz   $v0, .L884
/* 0878 */ lw     $gp, 0x28($sp)
/* 087C */ b      .L8F8
/* 0880 */ addiu  $v0, $zero, 0x1
.L884:
/* 0884 */ blez   $s3, .L8D0
/* 0888 */ or     $s0, $zero, $zero
.L88C:
/* 088C */ lw     $t9, GOT_bitTableGet($gp)
/* 0890 */ lh     $a0, 0x0($s1)
/* 0894 */ jalr   $t9
/* 0898 */ nop
/* 089C */ bnez   $v0, .L8AC
/* 08A0 */ lw     $gp, 0x28($sp)
/* 08A4 */ b      .L8F8
/* 08A8 */ or     $v0, $zero, $zero
.L8AC:
/* 08AC */ lw     $t9, GOT_bitTableGet($gp)
/* 08B0 */ addiu  $s2, $s2, 0x1
/* 08B4 */ lh     $a0, 0x0($s1)
/* 08B8 */ jalr   $t9
/* 08BC */ nop
/* 08C0 */ addiu  $s0, $s0, 0x1
/* 08C4 */ lw     $gp, 0x28($sp)
/* 08C8 */ bne    $s0, $s3, .L88C
/* 08CC */ addiu  $s1, $s1, 0x2
.L8D0:
/* 08D0 */ bne    $s3, $s2, .L8F8
/* 08D4 */ or     $v0, $zero, $zero
/* 08D8 */ lw     $t9, GOT_bitTableSet($gp)
/* 08DC */ lh     $a0, 0x32($sp)
/* 08E0 */ addiu  $a1, $zero, 0x1
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ lw     $gp, 0x28($sp)
/* 08F0 */ b      .L8F8
/* 08F4 */ addiu  $v0, $zero, 0x1
.L8F8:
/* 08F8 */ lw     $ra, 0x2C($sp)
/* 08FC */ lw     $s0, 0x18($sp)
/* 0900 */ lw     $s1, 0x1C($sp)
/* 0904 */ lw     $s2, 0x20($sp)
/* 0908 */ lw     $s3, 0x24($sp)
/* 090C */ jr     $ra
/* 0910 */ addiu  $sp, $sp, 0x30

# Bit 0x41 without 0x43: 0x46E becomes 0x11 and 0x454 is set, else 0x454 is cleared.
glabel CFLevelControl_updateBits41And43
/* 0914 */ lui    $gp, 0x0
/* 0918 */ ori    $gp, $gp, 0x0
/* 091C */ nop
/* 0920 */ addiu  $sp, $sp, -0x20
/* 0924 */ sw     $ra, 0x1C($sp)
/* 0928 */ sw     $gp, 0x18($sp)
/* 092C */ lw     $t9, GOT_bitTableGet($gp)
/* 0930 */ addiu  $a0, $zero, 0x41
/* 0934 */ jalr   $t9
/* 0938 */ nop
/* 093C */ beqz   $v0, .L9AC
/* 0940 */ lw     $gp, 0x18($sp)
/* 0944 */ lw     $t9, GOT_bitTableGet($gp)
/* 0948 */ addiu  $a0, $zero, 0x43
/* 094C */ jalr   $t9
/* 0950 */ nop
/* 0954 */ bnez   $v0, .L9AC
/* 0958 */ lw     $gp, 0x18($sp)
/* 095C */ lw     $t9, GOT_bitTableGet($gp)
/* 0960 */ addiu  $a0, $zero, 0x46E
/* 0964 */ jalr   $t9
/* 0968 */ nop
/* 096C */ addiu  $at, $zero, 0x11
/* 0970 */ beq    $v0, $at, .L9DC
/* 0974 */ lw     $gp, 0x18($sp)
/* 0978 */ lw     $t9, GOT_bitTableSet($gp)
/* 097C */ addiu  $a0, $zero, 0x46E
/* 0980 */ addiu  $a1, $zero, 0x11
/* 0984 */ jalr   $t9
/* 0988 */ nop
/* 098C */ lw     $gp, 0x18($sp)
/* 0990 */ addiu  $a0, $zero, 0x454
/* 0994 */ addiu  $a1, $zero, 0x1
/* 0998 */ lw     $t9, GOT_bitTableSet($gp)
/* 099C */ jalr   $t9
/* 09A0 */ nop
/* 09A4 */ b      .L9DC
/* 09A8 */ lw     $gp, 0x18($sp)
.L9AC:
/* 09AC */ lw     $t9, GOT_bitTableGet($gp)
/* 09B0 */ addiu  $a0, $zero, 0x454
/* 09B4 */ jalr   $t9
/* 09B8 */ nop
/* 09BC */ beqz   $v0, .L9DC
/* 09C0 */ lw     $gp, 0x18($sp)
/* 09C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 09C8 */ addiu  $a0, $zero, 0x454
/* 09CC */ or     $a1, $zero, $zero
/* 09D0 */ jalr   $t9
/* 09D4 */ nop
/* 09D8 */ lw     $gp, 0x18($sp)
.L9DC:
/* 09DC */ lw     $ra, 0x1C($sp)
/* 09E0 */ addiu  $sp, $sp, 0x20
/* 09E4 */ jr     $ra
/* 09E8 */ nop

# Bit set and the object says it is done (export 7): its group is turned off and the bit cleared.
glabel CFLevelControl_unloadFinishedGroups
/* 09EC */ lui    $gp, 0x0
/* 09F0 */ ori    $gp, $gp, 0x0
/* 09F4 */ nop
/* 09F8 */ addiu  $sp, $sp, -0x30
/* 09FC */ sw     $s2, 0x20($sp)
/* 0A00 */ sw     $s1, 0x1C($sp)
/* 0A04 */ or     $s1, $a0, $zero
/* 0A08 */ or     $s2, $a1, $zero
/* 0A0C */ sw     $ra, 0x2C($sp)
/* 0A10 */ sw     $gp, 0x28($sp)
/* 0A14 */ sw     $s3, 0x24($sp)
/* 0A18 */ sw     $s0, 0x18($sp)
/* 0A1C */ or     $v0, $s2, $zero
/* 0A20 */ beqz   $s2, .LACC
/* 0A24 */ addiu  $s2, $s2, -0x1
/* 0A28 */ lw     $s3, GOT_gDLL_gameplay($gp)
.LA2C:
/* 0A2C */ lw     $t9, GOT_bitTableGet($gp)
/* 0A30 */ lh     $a0, 0x4($s1)
/* 0A34 */ jalr   $t9
/* 0A38 */ nop
/* 0A3C */ beqz   $v0, .LABC
/* 0A40 */ lw     $gp, 0x28($sp)
/* 0A44 */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 0A48 */ lw     $a0, 0x0($s1)
/* 0A4C */ jalr   $t9
/* 0A50 */ nop
/* 0A54 */ lw     $gp, 0x28($sp)
/* 0A58 */ beqz   $v0, .LABC
/* 0A5C */ or     $s0, $v0, $zero
/* 0A60 */ lw     $t6, 0x68($v0)
/* 0A64 */ or     $a0, $v0, $zero
/* 0A68 */ lw     $t7, 0x0($t6)
/* 0A6C */ lw     $t9, 0x20($t7)
/* 0A70 */ jalr   $t9
/* 0A74 */ nop
/* 0A78 */ beqz   $v0, .LABC
/* 0A7C */ lw     $gp, 0x28($sp)
/* 0A80 */ lw     $t8, 0x0($s3)
/* 0A84 */ lb     $a0, 0xAC($s0)
/* 0A88 */ lbu    $a1, 0x6($s1)
/* 0A8C */ lw     $t0, 0x0($t8)
/* 0A90 */ or     $a2, $zero, $zero
/* 0A94 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ lw     $gp, 0x28($sp)
/* 0AA4 */ lh     $a0, 0x4($s1)
/* 0AA8 */ or     $a1, $zero, $zero
/* 0AAC */ lw     $t9, GOT_bitTableSet($gp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lw     $gp, 0x28($sp)
.LABC:
/* 0ABC */ or     $v0, $s2, $zero
/* 0AC0 */ addiu  $s1, $s1, 0x8
/* 0AC4 */ bnez   $s2, .LA2C
/* 0AC8 */ addiu  $s2, $s2, -0x1
.LACC:
/* 0ACC */ lw     $ra, 0x2C($sp)
/* 0AD0 */ lw     $s0, 0x18($sp)
/* 0AD4 */ lw     $s1, 0x1C($sp)
/* 0AD8 */ lw     $s2, 0x20($sp)
/* 0ADC */ lw     $s3, 0x24($sp)
/* 0AE0 */ jr     $ra
/* 0AE4 */ addiu  $sp, $sp, 0x30

# Turns on groups of map 0xC whose request bit is set and whose blocking bit is not.
glabel CFLevelControl_loadRequestedGroups
/* 0AE8 */ lui    $gp, 0x0
/* 0AEC */ ori    $gp, $gp, 0x0
/* 0AF0 */ nop
/* 0AF4 */ addiu  $sp, $sp, -0x28
/* 0AF8 */ sw     $s1, 0x18($sp)
/* 0AFC */ sw     $s0, 0x14($sp)
/* 0B00 */ or     $s0, $a0, $zero
/* 0B04 */ or     $s1, $a1, $zero
/* 0B08 */ sw     $ra, 0x24($sp)
/* 0B0C */ sw     $gp, 0x20($sp)
/* 0B10 */ sw     $s2, 0x1C($sp)
/* 0B14 */ or     $v0, $s1, $zero
/* 0B18 */ beqz   $s1, .LBA0
/* 0B1C */ addiu  $s1, $s1, -0x1
/* 0B20 */ lw     $s2, GOT_gDLL_gameplay($gp)
.LB24:
/* 0B24 */ lw     $t9, GOT_bitTableGet($gp)
/* 0B28 */ lh     $a0, 0x0($s0)
/* 0B2C */ jalr   $t9
/* 0B30 */ nop
/* 0B34 */ beqz   $v0, .LB90
/* 0B38 */ lw     $gp, 0x20($sp)
/* 0B3C */ lw     $t9, GOT_bitTableGet($gp)
/* 0B40 */ lh     $a0, 0x2($s0)
/* 0B44 */ jalr   $t9
/* 0B48 */ nop
/* 0B4C */ bnez   $v0, .LB90
/* 0B50 */ lw     $gp, 0x20($sp)
/* 0B54 */ lw     $t6, 0x0($s2)
/* 0B58 */ addiu  $a0, $zero, 0xC
/* 0B5C */ lh     $a1, 0x4($s0)
/* 0B60 */ lw     $t7, 0x0($t6)
/* 0B64 */ addiu  $a2, $zero, 0x1
/* 0B68 */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 0B6C */ jalr   $t9
/* 0B70 */ nop
/* 0B74 */ lw     $gp, 0x20($sp)
/* 0B78 */ lh     $a0, 0x0($s0)
/* 0B7C */ or     $a1, $zero, $zero
/* 0B80 */ lw     $t9, GOT_bitTableSet($gp)
/* 0B84 */ jalr   $t9
/* 0B88 */ nop
/* 0B8C */ lw     $gp, 0x20($sp)
.LB90:
/* 0B90 */ or     $v0, $s1, $zero
/* 0B94 */ addiu  $s0, $s0, 0x6
/* 0B98 */ bnez   $s1, .LB24
/* 0B9C */ addiu  $s1, $s1, -0x1
.LBA0:
/* 0BA0 */ lw     $ra, 0x24($sp)
/* 0BA4 */ lw     $s0, 0x14($sp)
/* 0BA8 */ lw     $s1, 0x18($sp)
/* 0BAC */ lw     $s2, 0x1C($sp)
/* 0BB0 */ jr     $ra
/* 0BB4 */ addiu  $sp, $sp, 0x28

# Groups on and off by the distance of a placement to the camera or the nearest object of group 0x35.
glabel CFLevelControl_updateGroupsByDistance
/* 0BB8 */ lui    $gp, 0x0
/* 0BBC */ ori    $gp, $gp, 0x0
/* 0BC0 */ nop
/* 0BC4 */ addiu  $sp, $sp, -0x50
/* 0BC8 */ sw     $s2, 0x1C($sp)
/* 0BCC */ sw     $s1, 0x18($sp)
/* 0BD0 */ or     $s1, $a0, $zero
/* 0BD4 */ or     $s2, $a1, $zero
/* 0BD8 */ sw     $ra, 0x34($sp)
/* 0BDC */ sw     $gp, 0x30($sp)
/* 0BE0 */ sw     $s6, 0x2C($sp)
/* 0BE4 */ sw     $s5, 0x28($sp)
/* 0BE8 */ sw     $s4, 0x24($sp)
/* 0BEC */ sw     $s3, 0x20($sp)
/* 0BF0 */ sw     $s0, 0x14($sp)
/* 0BF4 */ or     $v0, $s2, $zero
/* 0BF8 */ beqz   $s2, .LD98
/* 0BFC */ addiu  $s2, $s2, -0x1
/* 0C00 */ addiu  $s6, $zero, 0x1
/* 0C04 */ addiu  $s5, $sp, 0x44
/* 0C08 */ lw     $s4, GOT_gDLL_gameplay($gp)
/* 0C0C */ addiu  $s3, $zero, -0x1
.LC10:
/* 0C10 */ lh     $a0, 0x10($s1)
/* 0C14 */ beq    $s3, $a0, .LC30
/* 0C18 */ nop
/* 0C1C */ lw     $t9, GOT_bitTableGet($gp)
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ beqz   $v0, .LD88
/* 0C2C */ lw     $gp, 0x30($sp)
.LC30:
/* 0C30 */ lw     $t9, GOT_text($gp)
/* 0C34 */ lw     $a0, 0x0($s1)
/* 0C38 */ addiu  $t9, $t9, %lo(CFLevelControl_findSavedPosition)
/* 0C3C */ jalr   $t9
/* 0C40 */ nop
/* 0C44 */ lw     $gp, 0x30($sp)
/* 0C48 */ beqz   $v0, .LD88
/* 0C4C */ or     $s0, $v0, $zero
/* 0C50 */ lw     $t9, GOT_camDistanceToActive($gp)
/* 0C54 */ lwc1   $f12, 0x0($v0)
/* 0C58 */ lwc1   $f14, 0x4($v0)
/* 0C5C */ jalr   $t9
/* 0C60 */ lw     $a2, 0x8($v0)
/* 0C64 */ lw     $gp, 0x30($sp)
/* 0C68 */ swc1   $f0, 0x44($sp)
/* 0C6C */ addiu  $a0, $zero, 0x35
/* 0C70 */ lw     $t9, GOT_objFindNearestInGroupTo($gp)
/* 0C74 */ or     $a1, $s0, $zero
/* 0C78 */ or     $a2, $s5, $zero
/* 0C7C */ jalr   $t9
/* 0C80 */ nop
/* 0C84 */ lw     $gp, 0x30($sp)
/* 0C88 */ lw     $a0, 0x0($s1)
/* 0C8C */ lw     $t9, GOT_objFindByPlacementId($gp)
/* 0C90 */ jalr   $t9
/* 0C94 */ nop
/* 0C98 */ lw     $gp, 0x30($sp)
/* 0C9C */ beqz   $v0, .LD28
/* 0CA0 */ or     $s0, $v0, $zero
/* 0CA4 */ lwc1   $f4, 0x4($s1)
/* 0CA8 */ lwc1   $f6, 0x44($sp)
/* 0CAC */ c.lt.s $f4, $f6
/* 0CB0 */ nop
/* 0CB4 */ bc1fl  .LD8C
/* 0CB8 */ or     $v0, $s2, $zero
/* 0CBC */ lh     $a0, 0xC($s1)
/* 0CC0 */ beql   $s3, $a0, .LCE0
/* 0CC4 */ lw     $t6, 0x68($s0)
/* 0CC8 */ lw     $t9, GOT_bitTableGet($gp)
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ bnez   $v0, .LD88
/* 0CD8 */ lw     $gp, 0x30($sp)
/* 0CDC */ lw     $t6, 0x68($s0)
.LCE0:
/* 0CE0 */ or     $a0, $s0, $zero
/* 0CE4 */ lw     $t7, 0x0($t6)
/* 0CE8 */ lw     $t9, 0x20($t7)
/* 0CEC */ jalr   $t9
/* 0CF0 */ nop
/* 0CF4 */ beqz   $v0, .LD88
/* 0CF8 */ lw     $gp, 0x30($sp)
/* 0CFC */ sb     $zero, 0xF($s1)
/* 0D00 */ lw     $t8, 0x0($s4)
/* 0D04 */ lb     $a0, 0xAC($s0)
/* 0D08 */ lbu    $a1, 0xE($s1)
/* 0D0C */ lw     $t0, 0x0($t8)
/* 0D10 */ andi   $a2, $zero, 0xFF
/* 0D14 */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 0D18 */ jalr   $t9
/* 0D1C */ nop
/* 0D20 */ b      .LD88
/* 0D24 */ lw     $gp, 0x30($sp)
.LD28:
/* 0D28 */ lwc1   $f8, 0x44($sp)
/* 0D2C */ lwc1   $f10, 0x4($s1)
/* 0D30 */ c.lt.s $f8, $f10
/* 0D34 */ nop
/* 0D38 */ bc1tl  .LD64
/* 0D3C */ sb     $s6, 0xF($s1)
/* 0D40 */ lh     $a0, 0xC($s1)
/* 0D44 */ beql   $s3, $a0, .LD8C
/* 0D48 */ or     $v0, $s2, $zero
/* 0D4C */ lw     $t9, GOT_bitTableGet($gp)
/* 0D50 */ jalr   $t9
/* 0D54 */ nop
/* 0D58 */ beqz   $v0, .LD88
/* 0D5C */ lw     $gp, 0x30($sp)
/* 0D60 */ sb     $s6, 0xF($s1)
.LD64:
/* 0D64 */ lw     $t1, 0x0($s4)
/* 0D68 */ lw     $a0, 0x8($s1)
/* 0D6C */ lbu    $a1, 0xE($s1)
/* 0D70 */ lw     $t2, 0x0($t1)
/* 0D74 */ andi   $a2, $s6, 0xFF
/* 0D78 */ lw     $t9, 0x50($t2)  # gDLL_gameplay[19]
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ lw     $gp, 0x30($sp)
.LD88:
/* 0D88 */ or     $v0, $s2, $zero
.LD8C:
/* 0D8C */ addiu  $s1, $s1, 0x14
/* 0D90 */ bnez   $s2, .LC10
/* 0D94 */ addiu  $s2, $s2, -0x1
.LD98:
/* 0D98 */ lw     $ra, 0x34($sp)
/* 0D9C */ lw     $s0, 0x14($sp)
/* 0DA0 */ lw     $s1, 0x18($sp)
/* 0DA4 */ lw     $s2, 0x1C($sp)
/* 0DA8 */ lw     $s3, 0x20($sp)
/* 0DAC */ lw     $s4, 0x24($sp)
/* 0DB0 */ lw     $s5, 0x28($sp)
/* 0DB4 */ lw     $s6, 0x2C($sp)
/* 0DB8 */ jr     $ra
/* 0DBC */ addiu  $sp, $sp, 0x50

# Once: stores the start positions of five placements in the saved position list.
glabel CFLevelControl_savePositions
/* 0DC0 */ lui    $gp, 0x0
/* 0DC4 */ ori    $gp, $gp, 0x0
/* 0DC8 */ nop
/* 0DCC */ addiu  $sp, $sp, -0x60
/* 0DD0 */ sw     $s2, 0x24($sp)
/* 0DD4 */ sw     $s1, 0x20($sp)
/* 0DD8 */ or     $s1, $a0, $zero
/* 0DDC */ or     $s2, $a1, $zero
/* 0DE0 */ sw     $ra, 0x34($sp)
/* 0DE4 */ sw     $gp, 0x30($sp)
/* 0DE8 */ sw     $s4, 0x2C($sp)
/* 0DEC */ sw     $s3, 0x28($sp)
/* 0DF0 */ sw     $s0, 0x1C($sp)
/* 0DF4 */ or     $v0, $s2, $zero
/* 0DF8 */ beqz   $s2, .LEA8
/* 0DFC */ addiu  $s2, $s2, -0x1
/* 0E00 */ lw     $s4, GOT_D_8008CA24($gp)
/* 0E04 */ addiu  $s3, $sp, 0x44
.LE08:
/* 0E08 */ lw     $t9, GOT_trackFindRecord($gp)
/* 0E0C */ lw     $a0, 0x0($s1)
/* 0E10 */ sw     $zero, 0x10($sp)
/* 0E14 */ or     $a1, $zero, $zero
/* 0E18 */ or     $a2, $zero, $zero
/* 0E1C */ jalr   $t9
/* 0E20 */ or     $a3, $zero, $zero
/* 0E24 */ lw     $gp, 0x30($sp)
/* 0E28 */ beqz   $v0, .LE98
/* 0E2C */ or     $s0, $v0, $zero
/* 0E30 */ lbu    $v0, 0x12($s1)
/* 0E34 */ beqz   $v0, .LE74
/* 0E38 */ nop
/* 0E3C */ lw     $t6, 0x4($s4)
/* 0E40 */ or     $a0, $v0, $zero
/* 0E44 */ or     $a1, $s3, $zero
/* 0E48 */ lw     $t7, 0x0($t6)
/* 0E4C */ lw     $t9, 0x20($t7)
/* 0E50 */ jalr   $t9
/* 0E54 */ nop
/* 0E58 */ lwc1   $f4, 0x50($sp)
/* 0E5C */ lw     $gp, 0x30($sp)
/* 0E60 */ swc1   $f4, 0x8($s0)
/* 0E64 */ lwc1   $f6, 0x54($sp)
/* 0E68 */ swc1   $f6, 0xC($s0)
/* 0E6C */ lwc1   $f8, 0x58($sp)
/* 0E70 */ swc1   $f8, 0x10($s0)
.LE74:
/* 0E74 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0E78 */ lwc1   $f10, 0x10($s0)
/* 0E7C */ lw     $a1, 0x8($s1)
/* 0E80 */ lw     $a2, 0x8($s0)
/* 0E84 */ lw     $a3, 0xC($s0)
/* 0E88 */ or     $a0, $s0, $zero
/* 0E8C */ jalr   $t9
/* 0E90 */ swc1   $f10, 0x10($sp)
/* 0E94 */ lw     $gp, 0x30($sp)
.LE98:
/* 0E98 */ or     $v0, $s2, $zero
/* 0E9C */ addiu  $s1, $s1, 0x14
/* 0EA0 */ bnez   $s2, .LE08
/* 0EA4 */ addiu  $s2, $s2, -0x1
.LEA8:
/* 0EA8 */ lw     $ra, 0x34($sp)
/* 0EAC */ lw     $s0, 0x1C($sp)
/* 0EB0 */ lw     $s1, 0x20($sp)
/* 0EB4 */ lw     $s2, 0x24($sp)
/* 0EB8 */ lw     $s3, 0x28($sp)
/* 0EBC */ lw     $s4, 0x2C($sp)
/* 0EC0 */ jr     $ra
/* 0EC4 */ addiu  $sp, $sp, 0x60

# Looks up a placement in the saved position list, returns its coordinates.
glabel CFLevelControl_findSavedPosition
/* 0EC8 */ lui    $gp, 0x0
/* 0ECC */ ori    $gp, $gp, 0x0
/* 0ED0 */ nop
/* 0ED4 */ addiu  $sp, $sp, -0x28
/* 0ED8 */ sw     $ra, 0x1C($sp)
/* 0EDC */ sw     $gp, 0x18($sp)
/* 0EE0 */ or     $a2, $a0, $zero
/* 0EE4 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 0EE8 */ sw     $a2, 0x28($sp)
/* 0EEC */ lw     $t6, 0x0($t6)
/* 0EF0 */ lw     $t7, 0x0($t6)
/* 0EF4 */ lw     $t9, 0x80($t7)  # gDLL_gameplay[31]
/* 0EF8 */ jalr   $t9
/* 0EFC */ nop
/* 0F00 */ lw     $gp, 0x18($sp)
/* 0F04 */ sh     $v0, 0x26($sp)
/* 0F08 */ lw     $t3, GOT_gDLL_gameplay($gp)
/* 0F0C */ lw     $t3, 0x0($t3)
/* 0F10 */ lw     $t4, 0x0($t3)
/* 0F14 */ lw     $t9, 0x7C($t4)  # gDLL_gameplay[30]
/* 0F18 */ jalr   $t9
/* 0F1C */ nop
/* 0F20 */ lh     $t1, 0x26($sp)
/* 0F24 */ lw     $gp, 0x18($sp)
/* 0F28 */ lw     $a2, 0x28($sp)
/* 0F2C */ or     $a3, $v0, $zero
/* 0F30 */ blez   $t1, .LFEC
/* 0F34 */ or     $a1, $zero, $zero
/* 0F38 */ andi   $t2, $t1, 0x3
/* 0F3C */ beqz   $t2, .LF7C
/* 0F40 */ or     $t0, $t2, $zero
/* 0F44 */ or     $a0, $zero, $zero
/* 0F48 */ sll    $a0, $a0, 4
/* 0F4C */ addu   $v1, $v0, $a0
.LF50:
/* 0F50 */ lw     $t5, 0x0($v1)
/* 0F54 */ addiu  $a1, $a1, 0x1
/* 0F58 */ addiu  $v1, $v1, 0x14
/* 0F5C */ bne    $a2, $t5, .LF70
/* 0F60 */ nop
/* 0F64 */ addu   $v0, $a0, $a3
/* 0F68 */ b      .LFF0
/* 0F6C */ addiu  $v0, $v0, 0x8
.LF70:
/* 0F70 */ bne    $t0, $a1, .LF50
/* 0F74 */ addiu  $a0, $a0, 0x14
/* 0F78 */ beq    $a1, $t1, .LFEC
.LF7C:
/* 0F7C */ sll    $a0, $a1, 2
/* 0F80 */ addu   $a0, $a0, $a1
/* 0F84 */ sll    $a0, $a0, 2
/* 0F88 */ addu   $v1, $v0, $a0
.LF8C:
/* 0F8C */ lw     $t6, 0x0($v1)
/* 0F90 */ addiu  $a1, $a1, 0x4
/* 0F94 */ bne    $a2, $t6, .LFA4
/* 0F98 */ addu   $v0, $a0, $a3
/* 0F9C */ b      .LFF0
/* 0FA0 */ addiu  $v0, $v0, 0x8
.LFA4:
/* 0FA4 */ lw     $t7, 0x14($v1)
/* 0FA8 */ bne    $a2, $t7, .LFB8
/* 0FAC */ addu   $v0, $a0, $a3
/* 0FB0 */ b      .LFF0
/* 0FB4 */ addiu  $v0, $v0, 0x1C
.LFB8:
/* 0FB8 */ lw     $t8, 0x28($v1)
/* 0FBC */ bne    $a2, $t8, .LFCC
/* 0FC0 */ addu   $v0, $a0, $a3
/* 0FC4 */ b      .LFF0
/* 0FC8 */ addiu  $v0, $v0, 0x30
.LFCC:
/* 0FCC */ lw     $t3, 0x3C($v1)
/* 0FD0 */ addiu  $v1, $v1, 0x50
/* 0FD4 */ bne    $a2, $t3, .LFE4
/* 0FD8 */ addu   $v0, $a0, $a3
/* 0FDC */ b      .LFF0
/* 0FE0 */ addiu  $v0, $v0, 0x44
.LFE4:
/* 0FE4 */ bne    $a1, $t1, .LF8C
/* 0FE8 */ addiu  $a0, $a0, 0x50
.LFEC:
/* 0FEC */ or     $v0, $zero, $zero
.LFF0:
/* 0FF0 */ lw     $ra, 0x1C($sp)
/* 0FF4 */ addiu  $sp, $sp, 0x28
/* 0FF8 */ jr     $ra
/* 0FFC */ nop

# Turns off group 0x17 when bit 0x337 (treasure returned) is set; also prints bit 0x526.
glabel CFLevelControl_unloadTreasureGroup
/* 1000 */ lui    $gp, 0x0
/* 1004 */ ori    $gp, $gp, 0x0
/* 1008 */ nop
/* 100C */ addiu  $sp, $sp, -0x20
/* 1010 */ sw     $ra, 0x1C($sp)
/* 1014 */ sw     $gp, 0x18($sp)
/* 1018 */ lw     $t9, GOT_bitTableGet($gp)
/* 101C */ addiu  $a0, $zero, 0x526
/* 1020 */ jalr   $t9
/* 1024 */ nop
/* 1028 */ lw     $gp, 0x18($sp)
/* 102C */ or     $a1, $v0, $zero
/* 1030 */ lw     $t9, GOT_func_80060B20($gp)
/* 1034 */ lw     $a0, GOT_ro($gp)
/* 1038 */ jalr   $t9
/* 103C */ addiu  $a0, $a0, %lo(ro_104)
/* 1040 */ lw     $gp, 0x18($sp)
/* 1044 */ addiu  $a0, $zero, 0xC
/* 1048 */ addiu  $a1, $zero, 0x17
/* 104C */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 1050 */ lw     $t6, 0x0($t6)
/* 1054 */ lw     $t7, 0x0($t6)
/* 1058 */ lw     $t9, 0x4C($t7)  # gDLL_gameplay[18]
/* 105C */ jalr   $t9
/* 1060 */ nop
/* 1064 */ beqz   $v0, .L10AC
/* 1068 */ lw     $gp, 0x18($sp)
/* 106C */ lw     $t9, GOT_bitTableGet($gp)
/* 1070 */ addiu  $a0, $zero, 0x337
/* 1074 */ jalr   $t9
/* 1078 */ nop
/* 107C */ beqz   $v0, .L10AC
/* 1080 */ lw     $gp, 0x18($sp)
/* 1084 */ lw     $t8, GOT_gDLL_gameplay($gp)
/* 1088 */ addiu  $a0, $zero, 0xC
/* 108C */ addiu  $a1, $zero, 0x17
/* 1090 */ lw     $t8, 0x0($t8)
/* 1094 */ or     $a2, $zero, $zero
/* 1098 */ lw     $t0, 0x0($t8)
/* 109C */ lw     $t9, 0x50($t0)  # gDLL_gameplay[19]
/* 10A0 */ jalr   $t9
/* 10A4 */ nop
/* 10A8 */ lw     $gp, 0x18($sp)
.L10AC:
/* 10AC */ lw     $ra, 0x1C($sp)
/* 10B0 */ addiu  $sp, $sp, 0x20
/* 10B4 */ jr     $ra
/* 10B8 */ nop

# Screen flash, effect and sound 0x73 when bit 0x575 changes, or at random while 0x577 is set.
glabel CFLevelControl_updateExplosions
/* 10BC */ lui    $gp, 0x0
/* 10C0 */ ori    $gp, $gp, 0x0
/* 10C4 */ nop
/* 10C8 */ addiu  $sp, $sp, -0x50
/* 10CC */ sw     $s0, 0x24($sp)
/* 10D0 */ or     $s0, $a0, $zero
/* 10D4 */ sw     $ra, 0x2C($sp)
/* 10D8 */ sw     $gp, 0x28($sp)
/* 10DC */ lui    $at, 0x4396
/* 10E0 */ mtc1   $at, $f4
/* 10E4 */ lui    $at, 0xC2C8
/* 10E8 */ mtc1   $at, $f6
/* 10EC */ lw     $t9, GOT_bitTableGet($gp)
/* 10F0 */ lui    $at, 0x4000
/* 10F4 */ mtc1   $zero, $f8
/* 10F8 */ mtc1   $at, $f10
/* 10FC */ sh     $zero, 0x38($sp)
/* 1100 */ sh     $zero, 0x36($sp)
/* 1104 */ sh     $zero, 0x34($sp)
/* 1108 */ addiu  $a0, $zero, 0x575
/* 110C */ swc1   $f4, 0x40($sp)
/* 1110 */ swc1   $f6, 0x44($sp)
/* 1114 */ swc1   $f8, 0x48($sp)
/* 1118 */ jalr   $t9
/* 111C */ swc1   $f10, 0x3C($sp)
/* 1120 */ lw     $gp, 0x28($sp)
/* 1124 */ lw     $t6, GOT_data($gp)
/* 1128 */ lw     $t6, %lo(data_0)($t6)
/* 112C */ beq    $v0, $t6, .L1278
/* 1130 */ nop
/* 1134 */ lw     $t7, GOT_gDLL_screenfade($gp)
/* 1138 */ lui    $a2, 0x3E99
/* 113C */ ori    $a2, $a2, 0x999A
/* 1140 */ lw     $t7, 0x0($t7)
/* 1144 */ addiu  $a0, $zero, 0xA
/* 1148 */ addiu  $a1, $zero, 0x2
/* 114C */ lw     $t8, 0x0($t7)
/* 1150 */ lw     $t9, 0x10($t8)  # gDLL_screenfade[3]
/* 1154 */ jalr   $t9
/* 1158 */ nop
/* 115C */ lw     $gp, 0x28($sp)
/* 1160 */ addiu  $t0, $zero, -0x1
/* 1164 */ addiu  $t1, $zero, 0x4
/* 1168 */ lw     $t2, GOT_data($gp)
/* 116C */ sw     $t1, 0x14($sp)
/* 1170 */ sw     $t0, 0x10($sp)
/* 1174 */ lw     $t2, %lo(data_4)($t2)
/* 1178 */ sw     $zero, 0x18($sp)
/* 117C */ or     $a0, $s0, $zero
/* 1180 */ lw     $t3, 0x0($t2)
/* 1184 */ addiu  $a1, $zero, 0x2
/* 1188 */ addiu  $a2, $sp, 0x34
/* 118C */ lw     $t9, 0x4($t3)
/* 1190 */ addiu  $a3, $zero, 0x1
/* 1194 */ jalr   $t9
/* 1198 */ nop
/* 119C */ lw     $gp, 0x28($sp)
/* 11A0 */ addiu  $t4, $zero, -0x1
/* 11A4 */ addiu  $t5, $zero, 0x4
/* 11A8 */ lw     $t6, GOT_data($gp)
/* 11AC */ sw     $t5, 0x14($sp)
/* 11B0 */ sw     $t4, 0x10($sp)
/* 11B4 */ lw     $t6, %lo(data_4)($t6)
/* 11B8 */ sw     $zero, 0x18($sp)
/* 11BC */ or     $a0, $s0, $zero
/* 11C0 */ lw     $t7, 0x0($t6)
/* 11C4 */ addiu  $a1, $zero, 0x2
/* 11C8 */ addiu  $a2, $sp, 0x34
/* 11CC */ lw     $t9, 0x4($t7)
/* 11D0 */ addiu  $a3, $zero, 0x1
/* 11D4 */ jalr   $t9
/* 11D8 */ nop
/* 11DC */ lw     $gp, 0x28($sp)
/* 11E0 */ addiu  $t8, $zero, -0x1
/* 11E4 */ addiu  $t0, $zero, 0x4
/* 11E8 */ lw     $t1, GOT_data($gp)
/* 11EC */ sw     $t0, 0x14($sp)
/* 11F0 */ sw     $t8, 0x10($sp)
/* 11F4 */ lw     $t1, %lo(data_4)($t1)
/* 11F8 */ sw     $zero, 0x18($sp)
/* 11FC */ or     $a0, $s0, $zero
/* 1200 */ lw     $t2, 0x0($t1)
/* 1204 */ addiu  $a1, $zero, 0x2
/* 1208 */ addiu  $a2, $sp, 0x34
/* 120C */ lw     $t9, 0x4($t2)
/* 1210 */ addiu  $a3, $zero, 0x1
/* 1214 */ jalr   $t9
/* 1218 */ nop
/* 121C */ lw     $gp, 0x28($sp)
/* 1220 */ sw     $zero, 0x10($sp)
/* 1224 */ sw     $zero, 0x14($sp)
/* 1228 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 122C */ sw     $zero, 0x18($sp)
/* 1230 */ or     $a0, $s0, $zero
/* 1234 */ lw     $t3, 0x0($t3)
/* 1238 */ addiu  $a1, $zero, 0x73
/* 123C */ addiu  $a2, $zero, 0x7F
/* 1240 */ lw     $t4, 0x0($t3)
/* 1244 */ or     $a3, $zero, $zero
/* 1248 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 124C */ jalr   $t9
/* 1250 */ nop
/* 1254 */ lw     $gp, 0x28($sp)
/* 1258 */ addiu  $a0, $zero, 0x575
/* 125C */ lw     $t9, GOT_bitTableGet($gp)
/* 1260 */ jalr   $t9
/* 1264 */ nop
/* 1268 */ lw     $gp, 0x28($sp)
/* 126C */ lw     $at, GOT_data($gp)
/* 1270 */ b      .L139C
/* 1274 */ sw     $v0, %lo(data_0)($at)
.L1278:
/* 1278 */ lw     $t9, GOT_mathRnd($gp)
/* 127C */ or     $a0, $zero, $zero
/* 1280 */ addiu  $a1, $zero, 0x64
/* 1284 */ jalr   $t9
/* 1288 */ nop
/* 128C */ bnez   $v0, .L139C
/* 1290 */ lw     $gp, 0x28($sp)
/* 1294 */ lw     $t9, GOT_bitTableGet($gp)
/* 1298 */ addiu  $a0, $zero, 0x577
/* 129C */ jalr   $t9
/* 12A0 */ nop
/* 12A4 */ beqz   $v0, .L139C
/* 12A8 */ lw     $gp, 0x28($sp)
/* 12AC */ lw     $t9, GOT_mathRnd($gp)
/* 12B0 */ addiu  $a0, $zero, 0x5
/* 12B4 */ addiu  $a1, $zero, 0xA
/* 12B8 */ jalr   $t9
/* 12BC */ nop
/* 12C0 */ lw     $gp, 0x28($sp)
/* 12C4 */ mtc1   $v0, $f16
/* 12C8 */ sw     $v0, 0x4C($sp)
/* 12CC */ lw     $at, GOT_ro($gp)
/* 12D0 */ cvt.s.w $f18, $f16
/* 12D4 */ lw     $t5, GOT_gDLL_screenfade($gp)
/* 12D8 */ lwc1   $f4, %lo(ro_140)($at)
/* 12DC */ lw     $at, GOT_ro($gp)
/* 12E0 */ lw     $t5, 0x0($t5)
/* 12E4 */ or     $a0, $v0, $zero
/* 12E8 */ mul.s  $f6, $f18, $f4
/* 12EC */ lwc1   $f8, %lo(ro_144)($at)
/* 12F0 */ lw     $t6, 0x0($t5)
/* 12F4 */ addiu  $a1, $zero, 0x2
/* 12F8 */ lw     $t9, 0x10($t6)  # gDLL_screenfade[3]
/* 12FC */ add.s  $f10, $f6, $f8
/* 1300 */ mfc1   $a2, $f10
/* 1304 */ jalr   $t9
/* 1308 */ nop
/* 130C */ lw     $gp, 0x28($sp)
/* 1310 */ addiu  $t7, $zero, -0x1
/* 1314 */ addiu  $t8, $zero, 0x4
/* 1318 */ lw     $t0, GOT_data($gp)
/* 131C */ sw     $t8, 0x14($sp)
/* 1320 */ sw     $t7, 0x10($sp)
/* 1324 */ lw     $t0, %lo(data_4)($t0)
/* 1328 */ sw     $zero, 0x18($sp)
/* 132C */ or     $a0, $s0, $zero
/* 1330 */ lw     $t1, 0x0($t0)
/* 1334 */ addiu  $a1, $zero, 0x2
/* 1338 */ or     $a2, $zero, $zero
/* 133C */ lw     $t9, 0x4($t1)
/* 1340 */ addiu  $a3, $zero, 0x1
/* 1344 */ jalr   $t9
/* 1348 */ nop
/* 134C */ lw     $gp, 0x28($sp)
/* 1350 */ lw     $a2, 0x4C($sp)
/* 1354 */ sw     $zero, 0x10($sp)
/* 1358 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 135C */ sw     $zero, 0x14($sp)
/* 1360 */ sw     $zero, 0x18($sp)
/* 1364 */ lw     $t4, 0x0($t4)
/* 1368 */ sll    $t2, $a2, 2
/* 136C */ addu   $t2, $t2, $a2
/* 1370 */ lw     $t5, 0x0($t4)
/* 1374 */ sll    $t2, $t2, 1
/* 1378 */ addiu  $a2, $t2, 0x4D
/* 137C */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1380 */ andi   $t3, $a2, 0xFF
/* 1384 */ or     $a2, $t3, $zero
/* 1388 */ or     $a0, $s0, $zero
/* 138C */ addiu  $a1, $zero, 0x73
/* 1390 */ jalr   $t9
/* 1394 */ or     $a3, $zero, $zero
/* 1398 */ lw     $gp, 0x28($sp)
.L139C:
/* 139C */ addiu  $v0, $zero, 0x1
/* 13A0 */ lw     $ra, 0x2C($sp)
/* 13A4 */ lw     $s0, 0x24($sp)
/* 13A8 */ addiu  $sp, $sp, 0x50
/* 13AC */ jr     $ra
/* 13B0 */ nop
/* 13B4 */ nop
/* 13B8 */ nop
/* 13BC */ nop

dll_rodata
ro_0:
    .asciz " Layer NO %i : "
    .balign 4
    .asciz " Loading Group %i \n"
    .balign 4
    .asciz " Cnt %i V %i "
    .balign 4
    .asciz " cnt %i v %i "
    .balign 4
    .asciz " RESETING GROUP LOAD "
    .balign 4
    .word 0x20256900
    .asciz " KYTE TRAPPED \n "
    .balign 4
    .asciz " KYTE ESCAPPED \n "
    .balign 4
    .asciz " CRAP IS BOLLOX "
    .balign 4
    .asciz " Freeing Baby "
    .balign 4
    .asciz " CRAP IS BOLLOX "
    .balign 4
    .asciz " CRAP IS BOLLOX "
    .balign 4
    .asciz " CRAP IS BOLLOX "
    .balign 4
    .asciz " Couldn't find romdef %i "
    .balign 4
ro_104:
    .asciz " STart Seq Val %i "
    .balign 4
    .asciz " you have Passed "
    .balign 4
    .asciz " Lighting Flash "
    .balign 4
ro_140:
    .word 0x3D4CCCCD  # 0.05f
ro_144:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
data_4:
    .word 0x00000000
data_8:
    .word 0x024F0250
    .word 0x02510252
    .word 0x02530000
data_14:
    .word 0x02FC02FD
    .word 0x02FE02FF
    .word 0x03000000
data_20:
    .word 0x02FC02FD
    .word 0x02FE02FF
    .word 0xFFFF0000
data_2C:
    .word 0x04DC04B8
data_30:
    .word 0x030A0000
data_34:
    .word 0x08D10300
data_38:
    .word 0x04770000
data_3C:
    .word 0x05260000
data_40:
    .word 0x05280000
data_44:
    .word 0x04BE0000
data_48:
    .word 0x04C10000
    .word 0x04BE0000
    .word 0x04C10000
data_54:
    .word 0x000029B3
    .word 0x050C1600
    .word 0x0000236A
    .word 0x050D1400
    .word 0x000029FA
    .word 0x050E1500
data_6C:
    .word 0x00002A4F
    .word 0x44480000  # 800f
    .word 0x00000010
    .word 0x04E00300
    .word 0xFFFF0000
    .word 0x00032CFA
    .word 0x43C80000  # 400f
    .word 0x0000000F
    .word 0x05290500
    .word 0x08CC0A00
    .word 0x00031D36
    .word 0x43C80000  # 400f
    .word 0x0000000F
    .word 0x05290600
    .word 0x08CC0B00
    .word 0x00031D0C
    .word 0x43C80000  # 400f
    .word 0x0000000F
    .word 0x05290700
    .word 0x08CC0C00
    .word 0x00031D0D
    .word 0x43C80000  # 400f
    .word 0x0000000F
    .word 0x05290800
    .word 0x08CC0D00
data_D0:
    .word 0x01050500
data_D4:
    .word data_8
    .word 0x00050500
data_DC:
    .word data_14
    .word 0x01010300
data_E4:
    .word data_30
    .word 0x00010300
data_EC:
    .word data_38
    .word 0x01011900
data_F4:
    .word data_44
    .word 0x00011900
data_FC:
    .word data_48
    .word 0x01011600
data_104:
    .word data_3C
    .word 0x00011600
data_10C:
    .word data_40
data_110:
    .word 0x00000008
data_114:
    .word 0x05240525
    .word 0x00160000
data_11C:
    .word 0xFFFF0000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x00032CFA
    .word 0x00031D36
    .word 0x00031D0C
    .word 0x00031D0D
