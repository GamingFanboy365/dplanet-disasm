# DLL 369 (id 0x80A0): CFGuardian (objects: CFGuardian)
# text 0x2990, rodata 0x270, data 0x270, bss 0x0
.include "dll.inc"

dll_header 8, 1, 1
dll_ctor   CFGuardian_ctor
dll_dtor   CFGuardian_dtor
dll_export CFGuardian_setup  # 0
dll_export CFGuardian_control  # 1
dll_export CFGuardian_update  # 2
dll_export CFGuardian_print  # 3
dll_export CFGuardian_free  # 4
dll_export CFGuardian_getModelFlags  # 5
dll_export CFGuardian_getStateSize  # 6
dll_export CFGuardian_isIdle  # 7
dll_header_end

dll_got
got_import objAllocMessages, 0x10
got_import objAddToGroup, 0x14
got_import bitTableGet, 0x18
got_import gDLL_objcollide, 0x1C
got_import objHitsOn, 0x20
got_import menuSet, 0x24
got_import D_8008CA24, 0x28
got_import objDrawModel, 0x2C
got_import gDLL_amsfx, 0x30
got_import objDelete, 0x34
got_import objRemoveFromGroup, 0x38
got_import func_80014A80, 0x3C
got_import mapSaveObjectPosition, 0x40
got_import func_80060B20, 0x44
got_import objGetPlayer, 0x48
got_import objSetAnim, 0x4C
got_import bitTableSet, 0x50
got_import vec3fDistance, 0x54
got_import gDLL_animseq, 0x58
got_import D_8008C958, 0x5C
got_import hitTrackHeightNearest, 0x60
got_import objSetBlendTime, 0x64
got_import objFindNearestInGroup, 0x68
got_import vec3fDistanceXZ, 0x6C
got_import objListRemove, 0x70
got_import gDLL_camcontrol, 0x74
got_import objPopMessage, 0x78
got_import joyMaskButtons, 0x7C
got_import gDLL_hud, 0x80
got_import D_8008C950, 0x84
got_import objAdvanceAnim, 0x88
got_import mathRnd, 0x8C
got_import func_80034B54, 0x90
got_import objUpdateJawSound, 0x94
got_import objBlinkEyes, 0x98
got_import objNewPlacement, 0x9C
got_import objCreate, 0xA0
got_import vec3fRotate, 0xA4
got_import gDLL_partfx, 0xA8
got_import gDLL_curves, 0xAC
got_import sqrtf, 0xB0
got_import guNormalize, 0xB4
got_import objMove, 0xB8
got_import objCalcAnimSpeed, 0xBC
got_import arctan2f, 0xC0
got_import curveMoveAdvance, 0xC4
dll_gp_relocs
    .word CFGuardian_setup
    .word CFGuardian_control
    .word CFGuardian_print
    .word CFGuardian_free
    .word CFGuardian_seqCallback
    .word CFGuardian_updateState
    .word CFGuardian_createDust
    .word CFGuardian_updateDust
    .word CFGuardian_findRoutePoint
    .word CFGuardian_moveTo
    .word CFGuardian_walkRoute
    .word CFGuardian_startRoute
    .word CFGuardian_advanceRoute
    .word CFGuardian_playAnimSounds
dll_data_relocs
dll_got_end

dll_text

glabel CFGuardian_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFGuardian_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFGuardian_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x58
/* 0028 */ sw     $s1, 0x24($sp)
/* 002C */ or     $s1, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s0, 0x20($sp)
/* 003C */ sw     $a1, 0x5C($sp)
/* 0040 */ sw     $a2, 0x60($sp)
/* 0044 */ lw     $t6, GOT_data($gp)
/* 0048 */ lw     $t8, GOT_data($gp)
/* 004C */ addiu  $t7, $sp, 0x3C
/* 0050 */ lw     $t6, %lo(data_1DC)($t6)
/* 0054 */ addiu  $t8, $t8, %lo(data_1E0)
/* 0058 */ lw     $t2, GOT_data($gp)
/* 005C */ sw     $t6, 0x48($sp)
/* 0060 */ lw     $at, 0x0($t8)
/* 0064 */ lw     $t1, 0x4($t8)
/* 0068 */ sw     $at, 0x0($t7)
/* 006C */ lhu    $at, 0x8($t8)
/* 0070 */ sw     $t1, 0x4($t7)
/* 0074 */ sh     $at, 0x8($t7)
/* 0078 */ lw     $t2, %lo(data_1EC)($t2)
/* 007C */ sw     $t2, 0x38($sp)
/* 0080 */ lw     $s0, 0xB8($s1)
/* 0084 */ beql   $s0, $zero, .L2DC
/* 0088 */ lw     $ra, 0x2C($sp)
/* 008C */ lw     $t9, GOT_objAllocMessages($gp)
/* 0090 */ or     $a0, $s1, $zero
/* 0094 */ addiu  $a1, $zero, 0x4
/* 0098 */ jalr   $t9
/* 009C */ nop
/* 00A0 */ lw     $gp, 0x28($sp)
/* 00A4 */ or     $a0, $s1, $zero
/* 00A8 */ addiu  $a1, $zero, 0x18
/* 00AC */ lw     $t9, GOT_objAddToGroup($gp)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x28($sp)
/* 00BC */ addiu  $a0, $zero, 0x4B
/* 00C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lw     $v1, 0x5C($sp)
/* 00D0 */ lw     $gp, 0x28($sp)
/* 00D4 */ sb     $v0, 0x8F8($s0)
/* 00D8 */ lwc1   $f4, 0x8($v1)
/* 00DC */ lw     $t4, GOT_text($gp)
/* 00E0 */ addiu  $t3, $zero, 0x1
/* 00E4 */ swc1   $f4, 0xC($s1)
/* 00E8 */ lwc1   $f6, 0xC($v1)
/* 00EC */ addiu  $t4, $t4, %lo(CFGuardian_seqCallback)
/* 00F0 */ mtc1   $zero, $f10
/* 00F4 */ swc1   $f6, 0x10($s1)
/* 00F8 */ lwc1   $f8, 0x10($v1)
/* 00FC */ sw     $t3, 0xDC($s1)
/* 0100 */ sw     $t4, 0xBC($s1)
/* 0104 */ swc1   $f8, 0x14($s1)
/* 0108 */ lb     $t5, 0x18($v1)
/* 010C */ lw     $t9, GOT_gDLL_objcollide($gp)
/* 0110 */ addiu  $t0, $zero, 0x6
/* 0114 */ sll    $t6, $t5, 8
/* 0118 */ sh     $t6, 0x0($s1)
/* 011C */ sw     $zero, 0x90C($s0)
/* 0120 */ sw     $t0, 0x908($s0)
/* 0124 */ sb     $zero, 0x912($s0)
/* 0128 */ swc1   $f10, 0x67C($s0)
/* 012C */ lw     $t9, 0x0($t9)
/* 0130 */ addiu  $a0, $s0, 0x680
/* 0134 */ sw     $a0, 0x34($sp)
/* 0138 */ lw     $t7, 0x0($t9)
/* 013C */ lui    $a2, 0x4
/* 0140 */ ori    $a2, $a2, 0x2083
/* 0144 */ lw     $t9, 0x4($t7)  # gDLL_objcollide[0]
/* 0148 */ lui    $a1, 0x200
/* 014C */ addiu  $a3, $zero, 0x1
/* 0150 */ jalr   $t9
/* 0154 */ nop
/* 0158 */ lw     $gp, 0x28($sp)
/* 015C */ addiu  $t8, $sp, 0x38
/* 0160 */ sw     $t8, 0x10($sp)
/* 0164 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 0168 */ lw     $a2, GOT_data($gp)
/* 016C */ lw     $a3, GOT_data($gp)
/* 0170 */ lw     $t1, 0x0($t1)
/* 0174 */ lw     $a0, 0x34($sp)
/* 0178 */ addiu  $a1, $zero, 0x4
/* 017C */ lw     $t2, 0x0($t1)
/* 0180 */ addiu  $a2, $a2, %lo(data_1C)
/* 0184 */ addiu  $a3, $a3, %lo(data_4C)
/* 0188 */ lw     $t9, 0xC($t2)  # gDLL_objcollide[2]
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ lw     $gp, 0x28($sp)
/* 0198 */ addiu  $t3, $zero, 0x8
/* 019C */ sw     $t3, 0x10($sp)
/* 01A0 */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 01A4 */ lw     $a2, GOT_data($gp)
/* 01A8 */ lw     $a3, GOT_data($gp)
/* 01AC */ lw     $t4, 0x0($t4)
/* 01B0 */ lw     $a0, 0x34($sp)
/* 01B4 */ addiu  $a1, $zero, 0x4
/* 01B8 */ lw     $t5, 0x0($t4)
/* 01BC */ addiu  $a2, $a2, %lo(data_1C)
/* 01C0 */ addiu  $a3, $a3, %lo(data_4C)
/* 01C4 */ lw     $t9, 0x8($t5)  # gDLL_objcollide[1]
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ lw     $gp, 0x28($sp)
/* 01D4 */ lbu    $t6, 0x4A9($s0)
/* 01D8 */ addiu  $t7, $zero, 0x1
/* 01DC */ sb     $t7, 0x910($s0)
/* 01E0 */ ori    $t0, $t6, 0x28
/* 01E4 */ sb     $t0, 0x4A9($s0)
/* 01E8 */ sb     $zero, 0x911($s0)
/* 01EC */ lw     $t9, GOT_bitTableGet($gp)
/* 01F0 */ addiu  $a0, $zero, 0x57
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ beqz   $v0, .L20C
/* 0200 */ lw     $gp, 0x28($sp)
/* 0204 */ addiu  $t8, $zero, 0x6
/* 0208 */ sb     $t8, 0x8F8($s0)
.L20C:
/* 020C */ lw     $t9, GOT_bitTableGet($gp)
/* 0210 */ addiu  $a0, $zero, 0x4C1
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ beqz   $v0, .L22C
/* 0220 */ lw     $gp, 0x28($sp)
/* 0224 */ addiu  $t1, $zero, 0xC
/* 0228 */ sb     $t1, 0x8F8($s0)
.L22C:
/* 022C */ lw     $t9, GOT_objHitsOn($gp)
/* 0230 */ or     $a0, $s1, $zero
/* 0234 */ jalr   $t9
/* 0238 */ nop
/* 023C */ lw     $gp, 0x28($sp)
/* 0240 */ addiu  $a0, $zero, 0x35
/* 0244 */ lw     $t9, GOT_menuSet($gp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ addiu  $t2, $zero, 0x3
/* 0258 */ sw     $t2, 0x10($sp)
/* 025C */ lw     $t3, GOT_D_8008CA24($gp)
/* 0260 */ or     $a0, $s1, $zero
/* 0264 */ or     $a1, $s0, $zero
/* 0268 */ lw     $t3, 0x4($t3)
/* 026C */ addiu  $a2, $zero, -0x1FFF
/* 0270 */ addiu  $a3, $zero, 0x2800
/* 0274 */ lw     $t4, 0x0($t3)
/* 0278 */ lw     $t9, 0xC($t4)
/* 027C */ jalr   $t9
/* 0280 */ nop
/* 0284 */ lw     $gp, 0x28($sp)
/* 0288 */ or     $a0, $s0, $zero
/* 028C */ addiu  $a1, $zero, 0x12C
/* 0290 */ lw     $s1, GOT_D_8008CA24($gp)
/* 0294 */ addiu  $a2, $zero, 0x78
/* 0298 */ lw     $t5, 0x4($s1)
/* 029C */ lw     $t6, 0x0($t5)
/* 02A0 */ lw     $t9, 0x18($t6)
/* 02A4 */ jalr   $t9
/* 02A8 */ nop
/* 02AC */ lw     $t0, 0x4($s1)
/* 02B0 */ lw     $gp, 0x28($sp)
/* 02B4 */ or     $a0, $s0, $zero
/* 02B8 */ lw     $t7, 0x0($t0)
/* 02BC */ or     $a1, $zero, $zero
/* 02C0 */ addiu  $a2, $sp, 0x3C
/* 02C4 */ lw     $t9, 0x1C($t7)
/* 02C8 */ addiu  $a3, $zero, 0x3
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x28($sp)
/* 02D8 */ lw     $ra, 0x2C($sp)
.L2DC:
/* 02DC */ lw     $s0, 0x20($sp)
/* 02E0 */ lw     $s1, 0x24($sp)
/* 02E4 */ jr     $ra
/* 02E8 */ addiu  $sp, $sp, 0x58

# export 1
glabel CFGuardian_control
/* 02EC */ lui    $gp, 0x0
/* 02F0 */ ori    $gp, $gp, 0x0
/* 02F4 */ nop
/* 02F8 */ addiu  $sp, $sp, -0x20
/* 02FC */ sw     $ra, 0x1C($sp)
/* 0300 */ sw     $gp, 0x18($sp)
/* 0304 */ lw     $t9, GOT_text($gp)
/* 0308 */ addiu  $t9, $t9, %lo(CFGuardian_updateState)
/* 030C */ jalr   $t9
/* 0310 */ nop
/* 0314 */ lw     $gp, 0x18($sp)
/* 0318 */ lw     $ra, 0x1C($sp)
/* 031C */ addiu  $sp, $sp, 0x20
/* 0320 */ jr     $ra
/* 0324 */ nop

# export 2
glabel CFGuardian_update
/* 0328 */ lwc1   $f4, 0xC($a0)
/* 032C */ lwc1   $f6, 0x10($a0)
/* 0330 */ lwc1   $f8, 0x14($a0)
/* 0334 */ swc1   $f4, 0x80($a0)
/* 0338 */ swc1   $f6, 0x84($a0)
/* 033C */ swc1   $f8, 0x88($a0)
/* 0340 */ jr     $ra
/* 0344 */ nop

# export 3
glabel CFGuardian_print
/* 0348 */ lui    $gp, 0x0
/* 034C */ ori    $gp, $gp, 0x0
/* 0350 */ nop
/* 0354 */ addiu  $sp, $sp, -0x30
/* 0358 */ sw     $ra, 0x24($sp)
/* 035C */ sw     $gp, 0x20($sp)
/* 0360 */ lb     $t7, 0x47($sp)
/* 0364 */ lw     $t6, 0xB8($a0)
/* 0368 */ lw     $t8, 0x40($sp)
/* 036C */ beqz   $t7, .L3BC
/* 0370 */ sw     $t6, 0x2C($sp)
/* 0374 */ lw     $t9, GOT_objDrawModel($gp)
/* 0378 */ lui    $at, 0x3F80
/* 037C */ mtc1   $at, $f4
/* 0380 */ sw     $t8, 0x10($sp)
/* 0384 */ sw     $a0, 0x30($sp)
/* 0388 */ jalr   $t9
/* 038C */ swc1   $f4, 0x14($sp)
/* 0390 */ lw     $gp, 0x20($sp)
/* 0394 */ lw     $a0, 0x30($sp)
/* 0398 */ lw     $a1, 0x2C($sp)
/* 039C */ lw     $t9, GOT_D_8008CA24($gp)
/* 03A0 */ or     $a2, $zero, $zero
/* 03A4 */ lw     $t9, 0x4($t9)
/* 03A8 */ lw     $t0, 0x0($t9)
/* 03AC */ lw     $t9, 0x10($t0)
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x20($sp)
.L3BC:
/* 03BC */ lw     $ra, 0x24($sp)
/* 03C0 */ addiu  $sp, $sp, 0x30
/* 03C4 */ jr     $ra
/* 03C8 */ nop

# export 4
glabel CFGuardian_free
/* 03CC */ lui    $gp, 0x0
/* 03D0 */ ori    $gp, $gp, 0x0
/* 03D4 */ nop
/* 03D8 */ addiu  $sp, $sp, -0x28
/* 03DC */ sw     $s0, 0x14($sp)
/* 03E0 */ or     $s0, $a1, $zero
/* 03E4 */ sw     $ra, 0x24($sp)
/* 03E8 */ sw     $gp, 0x20($sp)
/* 03EC */ sw     $s2, 0x1C($sp)
/* 03F0 */ sw     $s1, 0x18($sp)
/* 03F4 */ sw     $a0, 0x28($sp)
/* 03F8 */ lw     $t6, 0x28($sp)
/* 03FC */ lw     $s2, 0xB8($t6)
/* 0400 */ lw     $a2, 0x500($s2)
/* 0404 */ beqz   $a2, .L430
/* 0408 */ nop
/* 040C */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0410 */ or     $a0, $a2, $zero
/* 0414 */ lw     $t7, 0x0($t7)
/* 0418 */ lw     $t8, 0x0($t7)
/* 041C */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0420 */ jalr   $t9
/* 0424 */ nop
/* 0428 */ lw     $gp, 0x20($sp)
/* 042C */ sw     $zero, 0x500($s2)
.L430:
/* 0430 */ bnez   $s0, .L468
/* 0434 */ or     $s1, $s2, $zero
/* 0438 */ or     $s0, $zero, $zero
/* 043C */ addiu  $s2, $zero, 0x18
.L440:
/* 0440 */ lw     $a0, 0x50C($s1)
/* 0444 */ beql   $a0, $zero, .L460
/* 0448 */ addiu  $s0, $s0, 0x4
/* 044C */ lw     $t9, GOT_objDelete($gp)
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ lw     $gp, 0x20($sp)
/* 045C */ addiu  $s0, $s0, 0x4
.L460:
/* 0460 */ bne    $s0, $s2, .L440
/* 0464 */ addiu  $s1, $s1, 0x4
.L468:
/* 0468 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 046C */ lw     $a0, 0x28($sp)
/* 0470 */ addiu  $a1, $zero, 0x18
/* 0474 */ jalr   $t9
/* 0478 */ nop
/* 047C */ lw     $gp, 0x20($sp)
/* 0480 */ addiu  $a0, $zero, 0x35
/* 0484 */ lw     $t9, GOT_func_80014A80($gp)
/* 0488 */ jalr   $t9
/* 048C */ nop
/* 0490 */ lw     $gp, 0x20($sp)
/* 0494 */ lw     $ra, 0x24($sp)
/* 0498 */ lw     $s0, 0x14($sp)
/* 049C */ lw     $s1, 0x18($sp)
/* 04A0 */ lw     $s2, 0x1C($sp)
/* 04A4 */ jr     $ra
/* 04A8 */ addiu  $sp, $sp, 0x28

# export 5
glabel CFGuardian_getModelFlags
/* 04AC */ sw     $a0, 0x0($sp)
/* 04B0 */ addiu  $v0, $zero, 0x41
/* 04B4 */ jr     $ra
/* 04B8 */ nop

# export 6
glabel CFGuardian_getStateSize
/* 04BC */ sw     $a0, 0x0($sp)
/* 04C0 */ sw     $a1, 0x4($sp)
/* 04C4 */ addiu  $v0, $zero, 0x914
/* 04C8 */ jr     $ra
/* 04CC */ nop

# turns the neck to the player; command 2 makes six bone dusts, 3 ends the sequence
glabel CFGuardian_seqCallback
/* 04D0 */ lui    $gp, 0x0
/* 04D4 */ ori    $gp, $gp, 0x0
/* 04D8 */ nop
/* 04DC */ addiu  $sp, $sp, -0x50
/* 04E0 */ sw     $s1, 0x20($sp)
/* 04E4 */ sw     $s0, 0x1C($sp)
/* 04E8 */ or     $s0, $a0, $zero
/* 04EC */ or     $s1, $a2, $zero
/* 04F0 */ sw     $ra, 0x2C($sp)
/* 04F4 */ sw     $gp, 0x28($sp)
/* 04F8 */ sw     $s2, 0x24($sp)
/* 04FC */ sw     $a1, 0x54($sp)
/* 0500 */ addiu  $v0, $sp, 0x3C
/* 0504 */ lw     $t6, GOT_data($gp)
/* 0508 */ lw     $s2, 0xB8($s0)
/* 050C */ addiu  $t6, $t6, %lo(data_1F0)
/* 0510 */ lw     $at, 0x0($t6)
/* 0514 */ sw     $at, 0x0($v0)
/* 0518 */ lw     $t9, 0x4($t6)
/* 051C */ sw     $t9, 0x4($v0)
/* 0520 */ lw     $at, 0x8($t6)
/* 0524 */ sw     $at, 0x8($v0)
/* 0528 */ lw     $t9, 0xC($t6)
/* 052C */ sw     $t9, 0xC($v0)
/* 0530 */ lh     $t0, 0xB4($s0)
/* 0534 */ bgezl  $t0, .L56C
/* 0538 */ lbu    $t1, 0x8F8($s2)
/* 053C */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 0540 */ lwc1   $f4, 0x14($s0)
/* 0544 */ lw     $a0, 0x4C($s0)
/* 0548 */ lb     $a1, 0xAC($s0)
/* 054C */ lw     $a2, 0xC($s0)
/* 0550 */ lw     $a3, 0x10($s0)
/* 0554 */ jalr   $t9
/* 0558 */ swc1   $f4, 0x10($sp)
/* 055C */ lw     $gp, 0x28($sp)
/* 0560 */ b      .L660
/* 0564 */ or     $v0, $zero, $zero
/* 0568 */ lbu    $t1, 0x8F8($s2)
.L56C:
/* 056C */ addiu  $at, $zero, 0x6
/* 0570 */ addiu  $v1, $sp, 0x44
/* 0574 */ beq    $t1, $at, .L584
/* 0578 */ nop
/* 057C */ b      .L584
/* 0580 */ or     $v1, $v0, $zero
.L584:
/* 0584 */ lw     $t9, GOT_func_80060B20($gp)
/* 0588 */ lw     $a0, GOT_ro($gp)
/* 058C */ sw     $v1, 0x38($sp)
/* 0590 */ jalr   $t9
/* 0594 */ addiu  $a0, $a0, %lo(ro_50)
/* 0598 */ lw     $gp, 0x28($sp)
/* 059C */ lw     $v1, 0x38($sp)
/* 05A0 */ or     $a0, $s0, $zero
/* 05A4 */ lw     $t3, GOT_D_8008CA24($gp)
/* 05A8 */ lw     $t2, 0x4($v1)
/* 05AC */ lh     $a3, 0x2($v1)
/* 05B0 */ lw     $t3, 0x4($t3)
/* 05B4 */ sw     $t2, 0x10($sp)
/* 05B8 */ or     $a1, $s1, $zero
/* 05BC */ lw     $t4, 0x0($t3)
/* 05C0 */ or     $a2, $s2, $zero
/* 05C4 */ lw     $t9, 0x14($t4)
/* 05C8 */ jalr   $t9
/* 05CC */ nop
/* 05D0 */ beqz   $v0, .L5E0
/* 05D4 */ lw     $gp, 0x28($sp)
/* 05D8 */ b      .L660
/* 05DC */ addiu  $v0, $zero, 0x1
.L5E0:
/* 05E0 */ lbu    $v0, 0x8D($s1)
/* 05E4 */ addiu  $at, $zero, 0x2
/* 05E8 */ bnel   $v0, $at, .L620
/* 05EC */ addiu  $at, $zero, 0x3
/* 05F0 */ lw     $t9, GOT_text($gp)
/* 05F4 */ or     $a0, $s0, $zero
/* 05F8 */ addiu  $a1, $s2, 0x50C
/* 05FC */ addiu  $t9, $t9, %lo(CFGuardian_createDust)
/* 0600 */ jalr   $t9
/* 0604 */ addiu  $a2, $s2, 0x524
/* 0608 */ lbu    $t5, 0x9D($s1)
/* 060C */ lw     $gp, 0x28($sp)
/* 0610 */ lbu    $v0, 0x8D($s1)
/* 0614 */ ori    $t8, $t5, 0x8
/* 0618 */ sb     $t8, 0x9D($s1)
/* 061C */ addiu  $at, $zero, 0x3
.L620:
/* 0620 */ bne    $v0, $at, .L634
/* 0624 */ addiu  $a1, $s2, 0x50C
/* 0628 */ lbu    $t7, 0x9D($s1)
/* 062C */ ori    $t6, $t7, 0x4
/* 0630 */ sb     $t6, 0x9D($s1)
.L634:
/* 0634 */ lw     $t9, GOT_text($gp)
/* 0638 */ addiu  $t0, $zero, 0x6
/* 063C */ sw     $t0, 0x14($sp)
/* 0640 */ addiu  $t9, $t9, %lo(CFGuardian_updateDust)
/* 0644 */ or     $a0, $s0, $zero
/* 0648 */ addiu  $a2, $zero, 0x500
/* 064C */ or     $a3, $zero, $zero
/* 0650 */ jalr   $t9
/* 0654 */ sw     $zero, 0x10($sp)
/* 0658 */ lw     $gp, 0x28($sp)
/* 065C */ or     $v0, $zero, $zero
.L660:
/* 0660 */ lw     $ra, 0x2C($sp)
/* 0664 */ lw     $s0, 0x1C($sp)
/* 0668 */ lw     $s1, 0x20($sp)
/* 066C */ lw     $s2, 0x24($sp)
/* 0670 */ jr     $ra
/* 0674 */ addiu  $sp, $sp, 0x50

# states 0 to 14: walks its ways, rides the wind lift, talks and takes item 0x2E8
glabel CFGuardian_updateState
/* 0678 */ lui    $gp, 0x0
/* 067C */ ori    $gp, $gp, 0x0
/* 0680 */ nop
/* 0684 */ addiu  $sp, $sp, -0x98
/* 0688 */ sw     $s0, 0x20($sp)
/* 068C */ or     $s0, $a0, $zero
/* 0690 */ sw     $ra, 0x2C($sp)
/* 0694 */ sw     $gp, 0x28($sp)
/* 0698 */ sw     $s1, 0x24($sp)
/* 069C */ lui    $at, 0x447A
/* 06A0 */ mtc1   $at, $f4
/* 06A4 */ lui    $at, 0x3F80
/* 06A8 */ mtc1   $at, $f6
/* 06AC */ addiu  $t6, $zero, 0x1
/* 06B0 */ sw     $zero, 0x74($sp)
/* 06B4 */ sw     $zero, 0x70($sp)
/* 06B8 */ sw     $t6, 0x6C($sp)
/* 06BC */ swc1   $f4, 0x88($sp)
/* 06C0 */ swc1   $f6, 0x84($sp)
/* 06C4 */ lw     $s1, 0xB8($s0)
/* 06C8 */ lw     $a0, GOT_ro($gp)
/* 06CC */ lbu    $t7, 0x912($s1)
/* 06D0 */ addiu  $a0, $a0, %lo(ro_5C)
/* 06D4 */ andi   $t8, $t7, 0xFFFD
/* 06D8 */ sb     $t8, 0x912($s1)
/* 06DC */ lw     $t9, GOT_func_80060B20($gp)
/* 06E0 */ jalr   $t9
/* 06E4 */ nop
/* 06E8 */ lw     $gp, 0x28($sp)
/* 06EC */ lw     $at, GOT_ro($gp)
/* 06F0 */ lwc1   $f8, %lo(ro_1E4)($at)
/* 06F4 */ swc1   $f8, 0x67C($s1)
/* 06F8 */ lw     $t9, GOT_objGetPlayer($gp)
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ sw     $v0, 0x90($sp)
/* 0708 */ lbu    $t9, 0x8F8($s1)
/* 070C */ lw     $gp, 0x28($sp)
/* 0710 */ sltiu  $at, $t9, 0xF
/* 0714 */ beqz   $at, .L15A8
/* 0718 */ nop
/* 071C */ lw     $at, GOT_ro($gp)
/* 0720 */ sll    $t9, $t9, 2
/* 0724 */ addu   $at, $at, $t9
/* 0728 */ lw     $t9, %lo(jtbl_1E8)($at)
/* 072C */ addu   $t9, $t9, $gp
/* 0730 */ jr     $t9
/* 0734 */ nop
.L738:
/* 0738 */ lbu    $t0, 0x910($s1)
/* 073C */ addiu  $at, $zero, 0x2
/* 0740 */ addiu  $v0, $zero, 0x1
/* 0744 */ bne    $t0, $at, .L754
/* 0748 */ nop
/* 074C */ sb     $v0, 0x8F8($s1)
/* 0750 */ sb     $v0, 0x910($s1)
.L754:
/* 0754 */ b      .L15A8
/* 0758 */ sw     $zero, 0x6C($sp)
.L75C:
/* 075C */ lbu    $t1, 0x910($s1)
/* 0760 */ addiu  $at, $zero, 0x2
/* 0764 */ addiu  $v0, $zero, 0x1
/* 0768 */ bne    $t1, $at, .L774
/* 076C */ nop
/* 0770 */ sb     $v0, 0x910($s1)
.L774:
/* 0774 */ lw     $t9, GOT_bitTableGet($gp)
/* 0778 */ addiu  $a0, $zero, 0x257
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ beqz   $v0, .L7CC
/* 0788 */ lw     $gp, 0x28($sp)
/* 078C */ addiu  $t2, $zero, 0x2
/* 0790 */ sb     $t2, 0x8F8($s1)
/* 0794 */ lw     $t9, GOT_objSetAnim($gp)
/* 0798 */ or     $a0, $s0, $zero
/* 079C */ addiu  $a1, $zero, 0x1A
/* 07A0 */ addiu  $a2, $zero, 0x0
/* 07A4 */ jalr   $t9
/* 07A8 */ or     $a3, $zero, $zero
/* 07AC */ lw     $gp, 0x28($sp)
/* 07B0 */ sw     $zero, 0xDC($s0)
/* 07B4 */ addiu  $a0, $zero, 0x48
/* 07B8 */ lw     $t9, GOT_bitTableSet($gp)
/* 07BC */ addiu  $a1, $zero, 0x1
/* 07C0 */ jalr   $t9
/* 07C4 */ nop
/* 07C8 */ lw     $gp, 0x28($sp)
.L7CC:
/* 07CC */ b      .L15A8
/* 07D0 */ sw     $zero, 0x6C($sp)
.L7D4:
/* 07D4 */ lbu    $t3, 0x910($s1)
/* 07D8 */ addiu  $at, $zero, 0x2
/* 07DC */ or     $a0, $s0, $zero
/* 07E0 */ bne    $t3, $at, .L7F0
/* 07E4 */ addiu  $a1, $s1, 0x53C
/* 07E8 */ addiu  $v0, $zero, 0x1
/* 07EC */ sb     $v0, 0x910($s1)
.L7F0:
/* 07F0 */ lbu    $t4, 0x912($s1)
/* 07F4 */ lw     $t9, GOT_text($gp)
/* 07F8 */ lui    $a2, 0x3F33
/* 07FC */ ori    $t5, $t4, 0x2
/* 0800 */ sb     $t5, 0x912($s1)
/* 0804 */ addiu  $t6, $s1, 0x67C
/* 0808 */ addiu  $t9, $t9, %lo(CFGuardian_walkRoute)
/* 080C */ sw     $t6, 0x10($sp)
/* 0810 */ ori    $a2, $a2, 0x3333
/* 0814 */ jalr   $t9
/* 0818 */ or     $a3, $zero, $zero
/* 081C */ beqz   $v0, .L15A8
/* 0820 */ lw     $gp, 0x28($sp)
/* 0824 */ addiu  $t7, $zero, 0x3
/* 0828 */ b      .L15A8
/* 082C */ sb     $t7, 0x8F8($s1)
.L830:
/* 0830 */ lbu    $t8, 0x498($s1)
/* 0834 */ addiu  $at, $zero, 0x1
/* 0838 */ bne    $t8, $at, .L15A8
/* 083C */ nop
/* 0840 */ lw     $t9, 0x49C($s1)
/* 0844 */ bne    $v0, $t9, .L15A8
/* 0848 */ nop
/* 084C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0850 */ lw     $a1, 0x90($sp)
/* 0854 */ addiu  $a0, $s0, 0x18
/* 0858 */ jalr   $t9
/* 085C */ addiu  $a1, $a1, 0x18
/* 0860 */ lui    $at, 0x42A0
/* 0864 */ mtc1   $at, $f10
/* 0868 */ lw     $gp, 0x28($sp)
/* 086C */ c.lt.s $f0, $f10
/* 0870 */ nop
/* 0874 */ bc1f   .L15A8
/* 0878 */ nop
/* 087C */ lw     $t0, GOT_gDLL_animseq($gp)
/* 0880 */ addiu  $a0, $zero, 0x2
/* 0884 */ or     $a1, $s0, $zero
/* 0888 */ lw     $t0, 0x0($t0)
/* 088C */ addiu  $a2, $zero, -0x1
/* 0890 */ lw     $t1, 0x0($t0)
/* 0894 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lw     $gp, 0x28($sp)
/* 08A4 */ addiu  $a0, $zero, 0x60
/* 08A8 */ addiu  $a1, $zero, 0x1
/* 08AC */ lw     $t9, GOT_bitTableSet($gp)
/* 08B0 */ jalr   $t9
/* 08B4 */ nop
/* 08B8 */ lw     $gp, 0x28($sp)
/* 08BC */ addiu  $t2, $zero, 0x4
/* 08C0 */ b      .L15A8
/* 08C4 */ sb     $t2, 0x8F8($s1)
.L8C8:
/* 08C8 */ lw     $t9, GOT_bitTableGet($gp)
/* 08CC */ addiu  $a0, $zero, 0x57
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ beqz   $v0, .L8F0
/* 08DC */ lw     $gp, 0x28($sp)
/* 08E0 */ addiu  $t3, $zero, 0x6
/* 08E4 */ sb     $t3, 0x8F8($s1)
/* 08E8 */ b      .L15A8
/* 08EC */ sb     $zero, 0x911($s1)
.L8F0:
/* 08F0 */ lbu    $t4, 0x910($s1)
/* 08F4 */ addiu  $at, $zero, 0x2
/* 08F8 */ bne    $t4, $at, .L15A8
/* 08FC */ nop
/* 0900 */ lb     $t5, 0x911($s1)
/* 0904 */ addiu  $v0, $zero, 0x1
/* 0908 */ sb     $v0, 0x910($s1)
/* 090C */ addiu  $t6, $t5, 0x1
/* 0910 */ bgez   $t6, .L924
/* 0914 */ andi   $t7, $t6, 0x1
/* 0918 */ beqz   $t7, .L924
/* 091C */ nop
/* 0920 */ addiu  $t7, $t7, -0x2
.L924:
/* 0924 */ b      .L15A8
/* 0928 */ sb     $t7, 0x911($s1)
.L92C:
/* 092C */ lw     $t9, GOT_func_80060B20($gp)
/* 0930 */ lw     $a0, GOT_ro($gp)
/* 0934 */ jalr   $t9
/* 0938 */ addiu  $a0, $a0, %lo(ro_68)
/* 093C */ lw     $v1, 0x90C($s1)
/* 0940 */ lw     $gp, 0x28($sp)
/* 0944 */ beqz   $v1, .LDE8
/* 0948 */ slti   $at, $v1, 0x2
/* 094C */ bnel   $at, $zero, .LB00
/* 0950 */ lui    $at, 0x43C8
/* 0954 */ mtc1   $zero, $f16
/* 0958 */ mtc1   $zero, $f18
/* 095C */ lw     $at, GOT_D_8008C958($gp)
/* 0960 */ swc1   $f16, 0x24($s0)
/* 0964 */ swc1   $f18, 0x2C($s0)
/* 0968 */ lwc1   $f4, 0x28($s0)
/* 096C */ lwc1   $f6, 0x0($at)
/* 0970 */ lwc1   $f10, 0x10($s0)
/* 0974 */ lw     $a1, 0xC($s0)
/* 0978 */ mul.s  $f8, $f4, $f6
/* 097C */ lw     $a3, 0x14($s0)
/* 0980 */ addiu  $t8, $sp, 0x84
/* 0984 */ or     $a0, $s0, $zero
/* 0988 */ add.s  $f16, $f10, $f8
/* 098C */ swc1   $f16, 0x10($s0)
/* 0990 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 0994 */ lw     $a2, 0x10($s0)
/* 0998 */ sw     $zero, 0x14($sp)
/* 099C */ jalr   $t9
/* 09A0 */ sw     $t8, 0x10($sp)
/* 09A4 */ lh     $t0, 0x0($s0)
/* 09A8 */ addiu  $t9, $zero, 0xC0
/* 09AC */ lw     $v1, 0x54($s0)
/* 09B0 */ addiu  $t1, $t0, 0x8
/* 09B4 */ sllv   $t2, $t9, $t1
/* 09B8 */ lw     $gp, 0x28($sp)
/* 09BC */ sra    $t3, $t2, 1
/* 09C0 */ sh     $t3, 0x0($s0)
/* 09C4 */ lh     $t4, 0x58($v1)
/* 09C8 */ lui    $at, 0x3F80
/* 09CC */ mtc1   $at, $f18
/* 09D0 */ andi   $t5, $t4, 0xFBFF
/* 09D4 */ sh     $t5, 0x58($v1)
/* 09D8 */ lwc1   $f4, 0x84($sp)
/* 09DC */ addiu  $t6, $zero, 0x2
/* 09E0 */ c.le.s $f4, $f18
/* 09E4 */ nop
/* 09E8 */ bc1f   .LAE4
/* 09EC */ nop
/* 09F0 */ sw     $t6, 0x90C($s1)
/* 09F4 */ lwc1   $f6, 0x10($s0)
/* 09F8 */ lwc1   $f10, 0x84($sp)
/* 09FC */ or     $a0, $s0, $zero
/* 0A00 */ or     $a1, $zero, $zero
/* 0A04 */ sub.s  $f8, $f6, $f10
/* 0A08 */ addiu  $a2, $zero, 0x0
/* 0A0C */ or     $a3, $zero, $zero
/* 0A10 */ swc1   $f8, 0x10($s0)
/* 0A14 */ sb     $zero, 0x910($s1)
/* 0A18 */ sw     $zero, 0xDC($s0)
/* 0A1C */ lw     $t9, GOT_objSetAnim($gp)
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lw     $gp, 0x28($sp)
/* 0A2C */ or     $a0, $s0, $zero
/* 0A30 */ or     $a1, $zero, $zero
/* 0A34 */ lw     $t9, GOT_text($gp)
/* 0A38 */ or     $a2, $zero, $zero
/* 0A3C */ addiu  $a3, $zero, 0x2
/* 0A40 */ addiu  $t9, $t9, %lo(CFGuardian_findRoutePoint)
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ lw     $gp, 0x28($sp)
/* 0A50 */ or     $a0, $v0, $zero
/* 0A54 */ addiu  $a1, $s1, 0x8E0
/* 0A58 */ lw     $t9, GOT_text($gp)
/* 0A5C */ addiu  $t9, $t9, %lo(CFGuardian_poseFromPoint)
/* 0A60 */ jalr   $t9
/* 0A64 */ nop
/* 0A68 */ lwc1   $f2, 0x8F0($s1)
/* 0A6C */ lwc1   $f0, 0x10($s0)
/* 0A70 */ lui    $at, 0x4316
/* 0A74 */ mtc1   $at, $f16
/* 0A78 */ c.le.s $f0, $f2
/* 0A7C */ lw     $gp, 0x28($sp)
/* 0A80 */ bc1fl  .LA94
/* 0A84 */ sub.s  $f12, $f2, $f0
/* 0A88 */ b      .LA98
/* 0A8C */ sub.s  $f12, $f2, $f0
/* 0A90 */ sub.s  $f12, $f2, $f0
.LA94:
/* 0A94 */ neg.s  $f12, $f12
.LA98:
/* 0A98 */ c.lt.s $f12, $f16
/* 0A9C */ nop
/* 0AA0 */ bc1f   .LAE4
/* 0AA4 */ nop
/* 0AA8 */ lw     $t9, GOT_objAddToGroup($gp)
/* 0AAC */ or     $a0, $s0, $zero
/* 0AB0 */ addiu  $a1, $zero, 0x18
/* 0AB4 */ jalr   $t9
/* 0AB8 */ nop
/* 0ABC */ lw     $gp, 0x28($sp)
/* 0AC0 */ addiu  $t7, $zero, 0x7
/* 0AC4 */ sb     $t7, 0x8F8($s1)
/* 0AC8 */ lw     $t9, GOT_objSetAnim($gp)
/* 0ACC */ or     $a0, $s0, $zero
/* 0AD0 */ addiu  $a1, $zero, 0x1A
/* 0AD4 */ addiu  $a2, $zero, 0x0
/* 0AD8 */ jalr   $t9
/* 0ADC */ or     $a3, $zero, $zero
/* 0AE0 */ lw     $gp, 0x28($sp)
.LAE4:
/* 0AE4 */ lw     $at, GOT_ro($gp)
/* 0AE8 */ lwc1   $f18, 0x28($s0)
/* 0AEC */ lwc1   $f4, %lo(ro_224)($at)
/* 0AF0 */ sub.s  $f6, $f18, $f4
/* 0AF4 */ b      .LBF8
/* 0AF8 */ swc1   $f6, 0x28($s0)
/* 0AFC */ lui    $at, 0x43C8
.LB00:
/* 0B00 */ mtc1   $at, $f8
/* 0B04 */ lwc1   $f10, 0x28($s0)
/* 0B08 */ mtc1   $zero, $f16
/* 0B0C */ mul.s  $f0, $f10, $f8
/* 0B10 */ c.le.s $f16, $f0
/* 0B14 */ nop
/* 0B18 */ bc1fl  .LB2C
/* 0B1C */ neg.s  $f12, $f0
/* 0B20 */ b      .LB2C
/* 0B24 */ mov.s  $f12, $f0
/* 0B28 */ neg.s  $f12, $f0
.LB2C:
/* 0B2C */ lh     $t8, 0x0($s0)
/* 0B30 */ lw     $at, GOT_ro($gp)
/* 0B34 */ addiu  $a0, $zero, 0x8E9
/* 0B38 */ mtc1   $t8, $f18
/* 0B3C */ nop
/* 0B40 */ cvt.s.w $f4, $f18
/* 0B44 */ add.s  $f6, $f4, $f12
/* 0B48 */ trunc.w.s $f10, $f6
/* 0B4C */ mfc1   $t9, $f10
/* 0B50 */ nop
/* 0B54 */ sh     $t9, 0x0($s0)
/* 0B58 */ lwc1   $f8, %lo(ro_228)($at)
/* 0B5C */ swc1   $f8, 0x67C($s1)
/* 0B60 */ lw     $t9, GOT_bitTableGet($gp)
/* 0B64 */ jalr   $t9
/* 0B68 */ nop
/* 0B6C */ beqz   $v0, .LBF8
/* 0B70 */ lw     $gp, 0x28($sp)
/* 0B74 */ lw     $t9, GOT_objSetAnim($gp)
/* 0B78 */ or     $a0, $s0, $zero
/* 0B7C */ or     $a1, $zero, $zero
/* 0B80 */ addiu  $a2, $zero, 0x0
/* 0B84 */ jalr   $t9
/* 0B88 */ or     $a3, $zero, $zero
/* 0B8C */ lw     $gp, 0x28($sp)
/* 0B90 */ or     $a0, $s0, $zero
/* 0B94 */ addiu  $a1, $zero, 0x32
/* 0B98 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0B9C */ jalr   $t9
/* 0BA0 */ nop
/* 0BA4 */ mtc1   $zero, $f16
/* 0BA8 */ lw     $gp, 0x28($sp)
/* 0BAC */ or     $a0, $s0, $zero
/* 0BB0 */ swc1   $f16, 0x28($s0)
/* 0BB4 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0BB8 */ addiu  $a1, $zero, 0x18
/* 0BBC */ jalr   $t9
/* 0BC0 */ nop
/* 0BC4 */ lw     $gp, 0x28($sp)
/* 0BC8 */ mtc1   $zero, $f18
/* 0BCC */ mtc1   $zero, $f6
/* 0BD0 */ lw     $at, GOT_ro($gp)
/* 0BD4 */ swc1   $f18, 0x24($s0)
/* 0BD8 */ addiu  $t1, $zero, 0x2
/* 0BDC */ lwc1   $f4, %lo(ro_22C)($at)
/* 0BE0 */ swc1   $f6, 0x2C($s0)
/* 0BE4 */ swc1   $f4, 0x28($s0)
/* 0BE8 */ lbu    $t2, 0x912($s1)
/* 0BEC */ sw     $t1, 0x90C($s1)
/* 0BF0 */ andi   $t3, $t2, 0xFFFE
/* 0BF4 */ sb     $t3, 0x912($s1)
.LBF8:
/* 0BF8 */ lw     $t4, 0x90C($s1)
/* 0BFC */ slti   $at, $t4, 0x2
/* 0C00 */ beqz   $at, .L15A8
/* 0C04 */ nop
/* 0C08 */ lw     $v0, GOT_D_8008C958($gp)
/* 0C0C */ lwc1   $f8, 0x24($s0)
/* 0C10 */ lwc1   $f18, 0xC($s0)
/* 0C14 */ lwc1   $f10, 0x0($v0)
/* 0C18 */ lw     $t5, GOT_gDLL_objcollide($gp)
/* 0C1C */ addiu  $a1, $s1, 0x680
/* 0C20 */ mul.s  $f16, $f10, $f8
/* 0C24 */ lwc1   $f10, 0x2C($s0)
/* 0C28 */ or     $a0, $s0, $zero
/* 0C2C */ add.s  $f4, $f18, $f16
/* 0C30 */ lwc1   $f18, 0x14($s0)
/* 0C34 */ swc1   $f4, 0xC($s0)
/* 0C38 */ lwc1   $f6, 0x0($v0)
/* 0C3C */ mul.s  $f8, $f6, $f10
/* 0C40 */ add.s  $f16, $f18, $f8
/* 0C44 */ swc1   $f16, 0x14($s0)
/* 0C48 */ lw     $t5, 0x0($t5)
/* 0C4C */ sw     $a1, 0x38($sp)
/* 0C50 */ lw     $a2, 0x0($v0)
/* 0C54 */ lw     $t6, 0x0($t5)
/* 0C58 */ lw     $t9, 0x10($t6)  # gDLL_objcollide[3]
/* 0C5C */ jalr   $t9
/* 0C60 */ nop
/* 0C64 */ lw     $gp, 0x28($sp)
/* 0C68 */ or     $a0, $s0, $zero
/* 0C6C */ lw     $a1, 0x38($sp)
/* 0C70 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 0C74 */ lw     $t7, 0x0($t7)
/* 0C78 */ lw     $t8, 0x0($t7)
/* 0C7C */ lw     $t9, 0x14($t8)  # gDLL_objcollide[4]
/* 0C80 */ jalr   $t9
/* 0C84 */ nop
/* 0C88 */ lw     $gp, 0x28($sp)
/* 0C8C */ or     $a0, $s0, $zero
/* 0C90 */ lw     $a1, 0x38($sp)
/* 0C94 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 0C98 */ lw     $a2, GOT_D_8008C958($gp)
/* 0C9C */ lw     $t0, 0x0($t0)
/* 0CA0 */ lw     $a2, 0x0($a2)
/* 0CA4 */ lw     $t1, 0x0($t0)
/* 0CA8 */ lw     $t9, 0x18($t1)  # gDLL_objcollide[5]
/* 0CAC */ jalr   $t9
/* 0CB0 */ nop
/* 0CB4 */ lbu    $t2, 0x8DA($s1)
/* 0CB8 */ lw     $gp, 0x28($sp)
/* 0CBC */ beql   $t2, $zero, .LCF4
/* 0CC0 */ lwc1   $f4, 0xC($s0)
/* 0CC4 */ lw     $at, GOT_ro($gp)
/* 0CC8 */ lwc1   $f4, 0x24($s0)
/* 0CCC */ lwc1   $f18, 0x2C($s0)
/* 0CD0 */ lwc1   $f0, %lo(ro_230)($at)
/* 0CD4 */ neg.s  $f6, $f4
/* 0CD8 */ neg.s  $f8, $f18
/* 0CDC */ mul.s  $f10, $f6, $f0
/* 0CE0 */ nop
/* 0CE4 */ mul.s  $f16, $f8, $f0
/* 0CE8 */ swc1   $f10, 0x24($s0)
/* 0CEC */ swc1   $f16, 0x2C($s0)
/* 0CF0 */ lwc1   $f4, 0xC($s0)
.LCF4:
/* 0CF4 */ lwc1   $f6, 0x80($s0)
/* 0CF8 */ lw     $at, GOT_ro($gp)
/* 0CFC */ lw     $a0, GOT_ro($gp)
/* 0D00 */ sub.s  $f10, $f4, $f6
/* 0D04 */ lwc1   $f2, %lo(ro_234)($at)
/* 0D08 */ lui    $at, 0x3F80
/* 0D0C */ addiu  $a1, $s0, 0x24
/* 0D10 */ swc1   $f10, 0x44($sp)
/* 0D14 */ lwc1   $f8, 0x84($s0)
/* 0D18 */ lwc1   $f18, 0x10($s0)
/* 0D1C */ addiu  $a2, $s0, 0x2C
/* 0D20 */ addiu  $a0, $a0, %lo(ro_A8)
/* 0D24 */ sub.s  $f16, $f18, $f8
/* 0D28 */ mtc1   $at, $f18
/* 0D2C */ lw     $at, GOT_D_8008C958($gp)
/* 0D30 */ swc1   $f16, 0x48($sp)
/* 0D34 */ lwc1   $f8, 0x0($at)
/* 0D38 */ lwc1   $f6, 0x88($s0)
/* 0D3C */ lwc1   $f4, 0x14($s0)
/* 0D40 */ div.s  $f16, $f18, $f8
/* 0D44 */ lw     $at, GOT_ro($gp)
/* 0D48 */ lwc1   $f18, 0x48($sp)
/* 0D4C */ sub.s  $f10, $f4, $f6
/* 0D50 */ lwc1   $f4, %lo(ro_238)($at)
/* 0D54 */ lwc1   $f6, 0x44($sp)
/* 0D58 */ swc1   $f10, 0x4C($sp)
/* 0D5C */ mul.s  $f0, $f4, $f16
/* 0D60 */ lwc1   $f4, 0x4C($sp)
/* 0D64 */ mul.s  $f10, $f6, $f0
/* 0D68 */ nop
/* 0D6C */ mul.s  $f8, $f18, $f0
/* 0D70 */ nop
/* 0D74 */ mul.s  $f16, $f4, $f0
/* 0D78 */ swc1   $f10, 0x44($sp)
/* 0D7C */ swc1   $f8, 0x48($sp)
/* 0D80 */ swc1   $f16, 0x4C($sp)
/* 0D84 */ lwc1   $f6, 0x24($s0)
/* 0D88 */ lwc1   $f8, 0x28($s0)
/* 0D8C */ add.s  $f18, $f6, $f10
/* 0D90 */ lwc1   $f6, 0x2C($s0)
/* 0D94 */ swc1   $f18, 0x24($s0)
/* 0D98 */ lwc1   $f4, 0x48($sp)
/* 0D9C */ add.s  $f16, $f8, $f4
/* 0DA0 */ lwc1   $f8, 0x24($s0)
/* 0DA4 */ swc1   $f16, 0x28($s0)
/* 0DA8 */ lwc1   $f10, 0x4C($sp)
/* 0DAC */ mul.s  $f4, $f8, $f2
/* 0DB0 */ lwc1   $f16, 0x28($s0)
/* 0DB4 */ add.s  $f18, $f6, $f10
/* 0DB8 */ mul.s  $f6, $f16, $f2
/* 0DBC */ swc1   $f18, 0x2C($s0)
/* 0DC0 */ lwc1   $f10, 0x2C($s0)
/* 0DC4 */ swc1   $f4, 0x24($s0)
/* 0DC8 */ mul.s  $f18, $f10, $f2
/* 0DCC */ swc1   $f6, 0x28($s0)
/* 0DD0 */ swc1   $f18, 0x2C($s0)
/* 0DD4 */ lw     $t9, GOT_func_80060B20($gp)
/* 0DD8 */ jalr   $t9
/* 0DDC */ nop
/* 0DE0 */ b      .L15A8
/* 0DE4 */ lw     $gp, 0x28($sp)
.LDE8:
/* 0DE8 */ lbu    $t3, 0x910($s1)
/* 0DEC */ addiu  $at, $zero, 0x2
/* 0DF0 */ addiu  $v0, $zero, 0x1
/* 0DF4 */ bne    $t3, $at, .L15A8
/* 0DF8 */ nop
/* 0DFC */ b      .L15A8
/* 0E00 */ sb     $v0, 0x910($s1)
.LE04:
/* 0E04 */ lbu    $t4, 0x910($s1)
/* 0E08 */ addiu  $at, $zero, 0x2
/* 0E0C */ or     $a0, $s0, $zero
/* 0E10 */ bne    $t4, $at, .LE20
/* 0E14 */ addiu  $a1, $s1, 0x53C
/* 0E18 */ addiu  $v0, $zero, 0x1
/* 0E1C */ sb     $v0, 0x910($s1)
.LE20:
/* 0E20 */ lw     $at, GOT_ro($gp)
/* 0E24 */ lbu    $t5, 0x912($s1)
/* 0E28 */ lw     $t9, GOT_text($gp)
/* 0E2C */ lwc1   $f2, %lo(ro_23C)($at)
/* 0E30 */ ori    $t6, $t5, 0x2
/* 0E34 */ sb     $t6, 0x912($s1)
/* 0E38 */ addiu  $t7, $s1, 0x67C
/* 0E3C */ addiu  $t9, $t9, %lo(CFGuardian_walkRoute)
/* 0E40 */ mfc1   $a2, $f2
/* 0E44 */ sw     $t7, 0x10($sp)
/* 0E48 */ jalr   $t9
/* 0E4C */ addiu  $a3, $zero, 0x1
/* 0E50 */ beqz   $v0, .L15A8
/* 0E54 */ lw     $gp, 0x28($sp)
/* 0E58 */ addiu  $t8, $zero, 0x8
/* 0E5C */ sb     $t8, 0x8F8($s1)
/* 0E60 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 0E64 */ or     $a0, $s0, $zero
/* 0E68 */ addiu  $a1, $zero, 0x32
/* 0E6C */ jalr   $t9
/* 0E70 */ nop
/* 0E74 */ b      .L15A8
/* 0E78 */ lw     $gp, 0x28($sp)
.LE7C:
/* 0E7C */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0E80 */ addiu  $a0, $zero, 0x4
/* 0E84 */ or     $a1, $s0, $zero
/* 0E88 */ jalr   $t9
/* 0E8C */ addiu  $a2, $sp, 0x88
/* 0E90 */ lw     $gp, 0x28($sp)
/* 0E94 */ beqz   $v0, .LEE4
/* 0E98 */ or     $a1, $v0, $zero
/* 0E9C */ lui    $at, 0x4396
/* 0EA0 */ mtc1   $at, $f4
/* 0EA4 */ lwc1   $f8, 0x88($sp)
/* 0EA8 */ c.lt.s $f8, $f4
/* 0EAC */ nop
/* 0EB0 */ bc1fl  .LEE8
/* 0EB4 */ lui    $at, 0x4396
/* 0EB8 */ lw     $t0, GOT_D_8008CA24($gp)
/* 0EBC */ or     $a0, $s1, $zero
/* 0EC0 */ lw     $t0, 0x4($t0)
/* 0EC4 */ lw     $t1, 0x0($t0)
/* 0EC8 */ lw     $t9, 0x8($t1)
/* 0ECC */ jalr   $t9
/* 0ED0 */ nop
/* 0ED4 */ lbu    $t2, 0xAF($s0)
/* 0ED8 */ lw     $gp, 0x28($sp)
/* 0EDC */ ori    $t3, $t2, 0x10
/* 0EE0 */ sb     $t3, 0xAF($s0)
.LEE4:
/* 0EE4 */ lui    $at, 0x4396
.LEE8:
/* 0EE8 */ mtc1   $at, $f16
/* 0EEC */ lwc1   $f6, 0x88($sp)
/* 0EF0 */ c.lt.s $f16, $f6
/* 0EF4 */ nop
/* 0EF8 */ bc1fl  .L1000
/* 0EFC */ lbu    $v0, 0x912($s1)
/* 0F00 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 0F04 */ lw     $a0, 0x90($sp)
/* 0F08 */ addiu  $a1, $s0, 0x18
/* 0F0C */ jalr   $t9
/* 0F10 */ addiu  $a0, $a0, 0x18
/* 0F14 */ lui    $at, 0x42A0
/* 0F18 */ mtc1   $at, $f10
/* 0F1C */ lw     $gp, 0x28($sp)
/* 0F20 */ c.lt.s $f0, $f10
/* 0F24 */ nop
/* 0F28 */ bc1fl  .L1000
/* 0F2C */ lbu    $v0, 0x912($s1)
/* 0F30 */ lbu    $t4, 0xAF($s0)
/* 0F34 */ andi   $t5, $t4, 0xFFEF
/* 0F38 */ sb     $t5, 0xAF($s0)
/* 0F3C */ lbu    $t6, 0x912($s1)
/* 0F40 */ andi   $t7, $t6, 0x4
/* 0F44 */ bnel   $t7, $zero, .LFB8
/* 0F48 */ lbu    $t2, 0x910($s1)
/* 0F4C */ lbu    $t8, 0x8F8($s1)
/* 0F50 */ lw     $t1, GOT_data($gp)
/* 0F54 */ sll    $t0, $t8, 2
/* 0F58 */ addiu  $t1, $t1, %lo(data_188)
/* 0F5C */ addu   $t9, $t0, $t1
/* 0F60 */ lw     $t2, 0x0($t9)
/* 0F64 */ beql   $t2, $zero, .LFB8
/* 0F68 */ lbu    $t2, 0x910($s1)
/* 0F6C */ lw     $t3, GOT_D_8008CA24($gp)
/* 0F70 */ addiu  $a0, $zero, 0xF
/* 0F74 */ addiu  $a1, $s1, 0x8E0
/* 0F78 */ lw     $t3, 0x4($t3)
/* 0F7C */ lw     $t4, 0x0($t3)
/* 0F80 */ lw     $t9, 0x28($t4)
/* 0F84 */ jalr   $t9
/* 0F88 */ nop
/* 0F8C */ lw     $gp, 0x28($sp)
/* 0F90 */ lbu    $t5, 0x912($s1)
/* 0F94 */ lbu    $t7, 0x8F8($s1)
/* 0F98 */ lw     $t0, GOT_data($gp)
/* 0F9C */ ori    $t6, $t5, 0x5
/* 0FA0 */ sll    $t8, $t7, 2
/* 0FA4 */ addiu  $t0, $t0, %lo(data_188)
/* 0FA8 */ sb     $t6, 0x912($s1)
/* 0FAC */ addu   $t1, $t8, $t0
/* 0FB0 */ sw     $zero, 0x0($t1)
/* 0FB4 */ lbu    $t2, 0x910($s1)
.LFB8:
/* 0FB8 */ addiu  $at, $zero, 0x2
/* 0FBC */ bnel   $t2, $at, .LFF0
/* 0FC0 */ lbu    $v1, 0x912($s1)
/* 0FC4 */ lb     $t3, 0x911($s1)
/* 0FC8 */ addiu  $v0, $zero, 0x1
/* 0FCC */ sb     $v0, 0x910($s1)
/* 0FD0 */ addiu  $t4, $t3, 0x1
/* 0FD4 */ bgez   $t4, .LFE8
/* 0FD8 */ andi   $t9, $t4, 0x1
/* 0FDC */ beqz   $t9, .LFE8
/* 0FE0 */ nop
/* 0FE4 */ addiu  $t9, $t9, -0x2
.LFE8:
/* 0FE8 */ sb     $t9, 0x911($s1)
/* 0FEC */ lbu    $v1, 0x912($s1)
.LFF0:
/* 0FF0 */ andi   $t5, $v1, 0x4
/* 0FF4 */ b      .L108C
/* 0FF8 */ or     $v1, $t5, $zero
/* 0FFC */ lbu    $v0, 0x912($s1)
.L1000:
/* 1000 */ andi   $v1, $v0, 0x4
/* 1004 */ bnez   $v1, .L108C
/* 1008 */ nop
/* 100C */ lbu    $t6, 0x8F8($s1)
/* 1010 */ lw     $t8, GOT_data($gp)
/* 1014 */ addiu  $at, $zero, 0xE
/* 1018 */ sll    $t7, $t6, 2
/* 101C */ addiu  $t8, $t8, %lo(data_188)
/* 1020 */ addu   $t0, $t7, $t8
/* 1024 */ lw     $t1, 0x0($t0)
/* 1028 */ addiu  $t2, $zero, 0x2
/* 102C */ ori    $t3, $v0, 0x5
/* 1030 */ beq    $t1, $at, .L108C
/* 1034 */ nop
/* 1038 */ lw     $t4, GOT_D_8008CA24($gp)
/* 103C */ sb     $t2, 0x910($s1)
/* 1040 */ sb     $t3, 0x912($s1)
/* 1044 */ lw     $t4, 0x4($t4)
/* 1048 */ addiu  $a0, $zero, 0xE
/* 104C */ addiu  $a1, $s1, 0x8E0
/* 1050 */ lw     $t9, 0x0($t4)
/* 1054 */ lw     $t9, 0x20($t9)
/* 1058 */ jalr   $t9
/* 105C */ nop
/* 1060 */ lw     $gp, 0x28($sp)
/* 1064 */ lbu    $t6, 0x8F8($s1)
/* 1068 */ addiu  $t5, $zero, 0xE
/* 106C */ lw     $t8, GOT_data($gp)
/* 1070 */ sll    $t7, $t6, 2
/* 1074 */ addiu  $t8, $t8, %lo(data_188)
/* 1078 */ addu   $t0, $t7, $t8
/* 107C */ sw     $t5, 0x0($t0)
/* 1080 */ lbu    $v1, 0x912($s1)
/* 1084 */ andi   $t1, $v1, 0x4
/* 1088 */ or     $v1, $t1, $zero
.L108C:
/* 108C */ beqz   $v1, .L10DC
/* 1090 */ or     $a0, $s0, $zero
/* 1094 */ lw     $t9, GOT_text($gp)
/* 1098 */ addiu  $a1, $s1, 0x8E0
/* 109C */ lui    $a2, 0x3F00
/* 10A0 */ addiu  $t9, $t9, %lo(CFGuardian_moveTo)
/* 10A4 */ jalr   $t9
/* 10A8 */ addiu  $a3, $s1, 0x67C
/* 10AC */ beqz   $v0, .L10DC
/* 10B0 */ lw     $gp, 0x28($sp)
/* 10B4 */ lw     $t9, GOT_objSetAnim($gp)
/* 10B8 */ or     $a0, $s0, $zero
/* 10BC */ addiu  $a1, $zero, 0x1A
/* 10C0 */ addiu  $a2, $zero, 0x0
/* 10C4 */ jalr   $t9
/* 10C8 */ or     $a3, $zero, $zero
/* 10CC */ lbu    $t2, 0x912($s1)
/* 10D0 */ lw     $gp, 0x28($sp)
/* 10D4 */ andi   $t3, $t2, 0xFFFA
/* 10D8 */ sb     $t3, 0x912($s1)
.L10DC:
/* 10DC */ lw     $t9, GOT_bitTableGet($gp)
/* 10E0 */ addiu  $a0, $zero, 0x43
/* 10E4 */ jalr   $t9
/* 10E8 */ nop
/* 10EC */ beqz   $v0, .L15A8
/* 10F0 */ lw     $gp, 0x28($sp)
/* 10F4 */ addiu  $t4, $zero, 0x9
/* 10F8 */ sb     $t4, 0x8F8($s1)
/* 10FC */ b      .L15A8
/* 1100 */ sb     $zero, 0x911($s1)
.L1104:
/* 1104 */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 1108 */ addiu  $a0, $zero, 0x4
/* 110C */ or     $a1, $s0, $zero
/* 1110 */ jalr   $t9
/* 1114 */ addiu  $a2, $sp, 0x88
/* 1118 */ lw     $gp, 0x28($sp)
/* 111C */ beqz   $v0, .L1160
/* 1120 */ or     $a1, $v0, $zero
/* 1124 */ lui    $at, 0x4396
/* 1128 */ mtc1   $at, $f8
/* 112C */ lwc1   $f18, 0x88($sp)
/* 1130 */ c.lt.s $f18, $f8
/* 1134 */ nop
/* 1138 */ bc1fl  .L1164
/* 113C */ lui    $at, 0x4396
/* 1140 */ lw     $t9, GOT_D_8008CA24($gp)
/* 1144 */ or     $a0, $s1, $zero
/* 1148 */ lw     $t9, 0x4($t9)
/* 114C */ lw     $t6, 0x0($t9)
/* 1150 */ lw     $t9, 0x8($t6)
/* 1154 */ jalr   $t9
/* 1158 */ nop
/* 115C */ lw     $gp, 0x28($sp)
.L1160:
/* 1160 */ lui    $at, 0x4396
.L1164:
/* 1164 */ mtc1   $at, $f4
/* 1168 */ lwc1   $f16, 0x88($sp)
/* 116C */ c.lt.s $f4, $f16
/* 1170 */ nop
/* 1174 */ bc1fl  .L1270
/* 1178 */ lbu    $v0, 0x912($s1)
/* 117C */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 1180 */ lw     $a0, 0x90($sp)
/* 1184 */ addiu  $a1, $s0, 0x18
/* 1188 */ jalr   $t9
/* 118C */ addiu  $a0, $a0, 0x18
/* 1190 */ lui    $at, 0x42A0
/* 1194 */ mtc1   $at, $f6
/* 1198 */ lw     $gp, 0x28($sp)
/* 119C */ c.lt.s $f0, $f6
/* 11A0 */ nop
/* 11A4 */ bc1fl  .L1270
/* 11A8 */ lbu    $v0, 0x912($s1)
/* 11AC */ lbu    $t7, 0x912($s1)
/* 11B0 */ andi   $t8, $t7, 0x4
/* 11B4 */ bnel   $t8, $zero, .L1228
/* 11B8 */ lbu    $t3, 0x910($s1)
/* 11BC */ lbu    $t5, 0x8F8($s1)
/* 11C0 */ lw     $t1, GOT_data($gp)
/* 11C4 */ sll    $t0, $t5, 2
/* 11C8 */ addiu  $t1, $t1, %lo(data_188)
/* 11CC */ addu   $t2, $t0, $t1
/* 11D0 */ lw     $t3, 0x0($t2)
/* 11D4 */ beql   $t3, $zero, .L1228
/* 11D8 */ lbu    $t3, 0x910($s1)
/* 11DC */ lw     $t4, GOT_D_8008CA24($gp)
/* 11E0 */ addiu  $a0, $zero, 0xF
/* 11E4 */ addiu  $a1, $s1, 0x8E0
/* 11E8 */ lw     $t4, 0x4($t4)
/* 11EC */ lw     $t6, 0x0($t4)
/* 11F0 */ lw     $t9, 0x28($t6)
/* 11F4 */ jalr   $t9
/* 11F8 */ nop
/* 11FC */ lw     $gp, 0x28($sp)
/* 1200 */ lbu    $t7, 0x912($s1)
/* 1204 */ lbu    $t5, 0x8F8($s1)
/* 1208 */ lw     $t1, GOT_data($gp)
/* 120C */ ori    $t8, $t7, 0x5
/* 1210 */ sll    $t0, $t5, 2
/* 1214 */ addiu  $t1, $t1, %lo(data_188)
/* 1218 */ sb     $t8, 0x912($s1)
/* 121C */ addu   $t2, $t0, $t1
/* 1220 */ sw     $zero, 0x0($t2)
/* 1224 */ lbu    $t3, 0x910($s1)
.L1228:
/* 1228 */ addiu  $at, $zero, 0x2
/* 122C */ bnel   $t3, $at, .L1260
/* 1230 */ lbu    $v1, 0x912($s1)
/* 1234 */ lb     $t4, 0x911($s1)
/* 1238 */ addiu  $v0, $zero, 0x1
/* 123C */ sb     $v0, 0x910($s1)
/* 1240 */ addiu  $t6, $t4, 0x1
/* 1244 */ bgez   $t6, .L1258
/* 1248 */ andi   $t9, $t6, 0x1
/* 124C */ beqz   $t9, .L1258
/* 1250 */ nop
/* 1254 */ addiu  $t9, $t9, -0x2
.L1258:
/* 1258 */ sb     $t9, 0x911($s1)
/* 125C */ lbu    $v1, 0x912($s1)
.L1260:
/* 1260 */ andi   $t7, $v1, 0x4
/* 1264 */ b      .L12FC
/* 1268 */ or     $v1, $t7, $zero
/* 126C */ lbu    $v0, 0x912($s1)
.L1270:
/* 1270 */ andi   $v1, $v0, 0x4
/* 1274 */ bnez   $v1, .L12FC
/* 1278 */ nop
/* 127C */ lbu    $t8, 0x8F8($s1)
/* 1280 */ lw     $t0, GOT_data($gp)
/* 1284 */ addiu  $at, $zero, 0xE
/* 1288 */ sll    $t5, $t8, 2
/* 128C */ addiu  $t0, $t0, %lo(data_188)
/* 1290 */ addu   $t1, $t5, $t0
/* 1294 */ lw     $t2, 0x0($t1)
/* 1298 */ addiu  $t3, $zero, 0x2
/* 129C */ ori    $t4, $v0, 0x5
/* 12A0 */ beq    $t2, $at, .L12FC
/* 12A4 */ nop
/* 12A8 */ lw     $t6, GOT_D_8008CA24($gp)
/* 12AC */ sb     $t3, 0x910($s1)
/* 12B0 */ sb     $t4, 0x912($s1)
/* 12B4 */ lw     $t6, 0x4($t6)
/* 12B8 */ addiu  $a0, $zero, 0xE
/* 12BC */ addiu  $a1, $s1, 0x8E0
/* 12C0 */ lw     $t9, 0x0($t6)
/* 12C4 */ lw     $t9, 0x20($t9)
/* 12C8 */ jalr   $t9
/* 12CC */ nop
/* 12D0 */ lw     $gp, 0x28($sp)
/* 12D4 */ lbu    $t8, 0x8F8($s1)
/* 12D8 */ addiu  $t7, $zero, 0xE
/* 12DC */ lw     $t0, GOT_data($gp)
/* 12E0 */ sll    $t5, $t8, 2
/* 12E4 */ addiu  $t0, $t0, %lo(data_188)
/* 12E8 */ addu   $t1, $t5, $t0
/* 12EC */ sw     $t7, 0x0($t1)
/* 12F0 */ lbu    $v1, 0x912($s1)
/* 12F4 */ andi   $t2, $v1, 0x4
/* 12F8 */ or     $v1, $t2, $zero
.L12FC:
/* 12FC */ beqz   $v1, .L134C
/* 1300 */ or     $a0, $s0, $zero
/* 1304 */ lw     $t9, GOT_text($gp)
/* 1308 */ addiu  $a1, $s1, 0x8E0
/* 130C */ lui    $a2, 0x3F00
/* 1310 */ addiu  $t9, $t9, %lo(CFGuardian_moveTo)
/* 1314 */ jalr   $t9
/* 1318 */ addiu  $a3, $s1, 0x67C
/* 131C */ beqz   $v0, .L134C
/* 1320 */ lw     $gp, 0x28($sp)
/* 1324 */ lw     $t9, GOT_objSetAnim($gp)
/* 1328 */ or     $a0, $s0, $zero
/* 132C */ addiu  $a1, $zero, 0x1A
/* 1330 */ addiu  $a2, $zero, 0x0
/* 1334 */ jalr   $t9
/* 1338 */ or     $a3, $zero, $zero
/* 133C */ lbu    $t3, 0x912($s1)
/* 1340 */ lw     $gp, 0x28($sp)
/* 1344 */ andi   $t4, $t3, 0xFFFA
/* 1348 */ sb     $t4, 0x912($s1)
.L134C:
/* 134C */ lw     $t9, GOT_bitTableGet($gp)
/* 1350 */ addiu  $a0, $zero, 0x4BE
/* 1354 */ jalr   $t9
/* 1358 */ nop
/* 135C */ beqz   $v0, .L15A8
/* 1360 */ lw     $gp, 0x28($sp)
/* 1364 */ addiu  $t6, $zero, 0xA
/* 1368 */ sb     $t6, 0x8F8($s1)
/* 136C */ lw     $t9, GOT_objSetAnim($gp)
/* 1370 */ or     $a0, $s0, $zero
/* 1374 */ addiu  $a1, $zero, 0x1A
/* 1378 */ addiu  $a2, $zero, 0x0
/* 137C */ jalr   $t9
/* 1380 */ or     $a3, $zero, $zero
/* 1384 */ lw     $gp, 0x28($sp)
/* 1388 */ b      .L15A8
/* 138C */ sw     $zero, 0xDC($s0)
.L1390:
/* 1390 */ lbu    $t9, 0x910($s1)
/* 1394 */ addiu  $at, $zero, 0x2
/* 1398 */ or     $a0, $s0, $zero
/* 139C */ bne    $t9, $at, .L13AC
/* 13A0 */ addiu  $a1, $s1, 0x53C
/* 13A4 */ addiu  $v0, $zero, 0x1
/* 13A8 */ sb     $v0, 0x910($s1)
.L13AC:
/* 13AC */ lbu    $t8, 0x912($s1)
/* 13B0 */ lw     $t9, GOT_text($gp)
/* 13B4 */ lui    $a2, 0x3F19
/* 13B8 */ ori    $t5, $t8, 0x2
/* 13BC */ sb     $t5, 0x912($s1)
/* 13C0 */ addiu  $t0, $s1, 0x67C
/* 13C4 */ addiu  $t9, $t9, %lo(CFGuardian_walkRoute)
/* 13C8 */ sw     $t0, 0x10($sp)
/* 13CC */ ori    $a2, $a2, 0x999A
/* 13D0 */ jalr   $t9
/* 13D4 */ addiu  $a3, $zero, 0x2
/* 13D8 */ beqz   $v0, .L15A8
/* 13DC */ lw     $gp, 0x28($sp)
/* 13E0 */ addiu  $t7, $zero, 0xB
/* 13E4 */ b      .L15A8
/* 13E8 */ sb     $t7, 0x8F8($s1)
.L13EC:
/* 13EC */ lbu    $t1, 0x910($s1)
/* 13F0 */ addiu  $at, $zero, 0x2
/* 13F4 */ addiu  $v0, $zero, 0x1
/* 13F8 */ bnel   $t1, $at, .L1408
/* 13FC */ lw     $v1, 0x54($s0)
/* 1400 */ sb     $v0, 0x910($s1)
/* 1404 */ lw     $v1, 0x54($s0)
.L1408:
/* 1408 */ sb     $zero, 0x36($s0)
/* 140C */ or     $a0, $s0, $zero
/* 1410 */ lh     $t2, 0x58($v1)
/* 1414 */ andi   $t3, $t2, 0xFFFE
/* 1418 */ sh     $t3, 0x58($v1)
/* 141C */ lw     $t9, GOT_objListRemove($gp)
/* 1420 */ jalr   $t9
/* 1424 */ nop
/* 1428 */ lh     $t4, 0x6($s0)
/* 142C */ lw     $gp, 0x28($sp)
/* 1430 */ addiu  $t9, $zero, 0xF
/* 1434 */ ori    $t6, $t4, 0x4000
/* 1438 */ sh     $t6, 0x6($s0)
/* 143C */ b      .L15A8
/* 1440 */ sb     $t9, 0x8F8($s1)
.L1444:
/* 1444 */ lbu    $t8, 0x910($s1)
/* 1448 */ addiu  $at, $zero, 0x2
/* 144C */ addiu  $v0, $zero, 0x1
/* 1450 */ bne    $t8, $at, .L145C
/* 1454 */ nop
/* 1458 */ sb     $v0, 0x910($s1)
.L145C:
/* 145C */ lw     $t9, GOT_bitTableGet($gp)
/* 1460 */ addiu  $a0, $zero, 0x4B7
/* 1464 */ jalr   $t9
/* 1468 */ nop
/* 146C */ beqz   $v0, .L14D4
/* 1470 */ lw     $gp, 0x28($sp)
/* 1474 */ lw     $t5, GOT_gDLL_camcontrol($gp)
/* 1478 */ or     $a0, $s0, $zero
/* 147C */ lw     $t5, 0x0($t5)
/* 1480 */ lw     $t0, 0x0($t5)
/* 1484 */ lw     $t9, 0x48($t0)  # gDLL_camcontrol[17]
/* 1488 */ jalr   $t9
/* 148C */ nop
/* 1490 */ lw     $gp, 0x28($sp)
/* 1494 */ addiu  $a0, $zero, 0xB
/* 1498 */ or     $a1, $s0, $zero
/* 149C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 14A0 */ addiu  $a2, $zero, -0x1
/* 14A4 */ lw     $t7, 0x0($t7)
/* 14A8 */ lw     $t1, 0x0($t7)
/* 14AC */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 14B0 */ jalr   $t9
/* 14B4 */ nop
/* 14B8 */ lw     $gp, 0x28($sp)
/* 14BC */ addiu  $a0, $zero, 0x4B7
/* 14C0 */ or     $a1, $zero, $zero
/* 14C4 */ lw     $t9, GOT_bitTableSet($gp)
/* 14C8 */ jalr   $t9
/* 14CC */ nop
/* 14D0 */ lw     $gp, 0x28($sp)
.L14D4:
/* 14D4 */ lw     $t9, GOT_bitTableGet($gp)
/* 14D8 */ addiu  $a0, $zero, 0x49A
/* 14DC */ jalr   $t9
/* 14E0 */ nop
/* 14E4 */ beqz   $v0, .L15A8
/* 14E8 */ lw     $gp, 0x28($sp)
/* 14EC */ addiu  $t2, $zero, 0xD
/* 14F0 */ b      .L15A8
/* 14F4 */ sb     $t2, 0x8F8($s1)
.L14F8:
/* 14F8 */ lbu    $t3, 0x910($s1)
/* 14FC */ addiu  $at, $zero, 0x2
/* 1500 */ addiu  $v0, $zero, 0x1
/* 1504 */ bne    $t3, $at, .L1510
/* 1508 */ nop
/* 150C */ sb     $v0, 0x910($s1)
.L1510:
/* 1510 */ lw     $t9, GOT_bitTableGet($gp)
/* 1514 */ addiu  $a0, $zero, 0x4B7
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ beqz   $v0, .L1588
/* 1524 */ lw     $gp, 0x28($sp)
/* 1528 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 152C */ or     $a0, $s0, $zero
/* 1530 */ lw     $t4, 0x0($t4)
/* 1534 */ lw     $t6, 0x0($t4)
/* 1538 */ lw     $t9, 0x48($t6)  # gDLL_camcontrol[17]
/* 153C */ jalr   $t9
/* 1540 */ nop
/* 1544 */ lw     $gp, 0x28($sp)
/* 1548 */ addiu  $a0, $zero, 0xA
/* 154C */ or     $a1, $s0, $zero
/* 1550 */ lw     $t8, GOT_gDLL_animseq($gp)
/* 1554 */ addiu  $a2, $zero, -0x1
/* 1558 */ lw     $t8, 0x0($t8)
/* 155C */ lw     $t5, 0x0($t8)
/* 1560 */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lw     $gp, 0x28($sp)
/* 1570 */ addiu  $a0, $zero, 0x4B7
/* 1574 */ or     $a1, $zero, $zero
/* 1578 */ lw     $t9, GOT_bitTableSet($gp)
/* 157C */ jalr   $t9
/* 1580 */ nop
/* 1584 */ lw     $gp, 0x28($sp)
.L1588:
/* 1588 */ lw     $t9, GOT_bitTableGet($gp)
/* 158C */ addiu  $a0, $zero, 0x4AA
/* 1590 */ jalr   $t9
/* 1594 */ nop
/* 1598 */ beqz   $v0, .L15A8
/* 159C */ lw     $gp, 0x28($sp)
/* 15A0 */ addiu  $t0, $zero, 0xE
/* 15A4 */ sb     $t0, 0x8F8($s1)
.L15A8:
/* 15A8 */ lw     $t7, GOT_D_8008CA24($gp)
/* 15AC */ or     $a0, $s0, $zero
/* 15B0 */ or     $a1, $s1, $zero
/* 15B4 */ lw     $t7, 0x4($t7)
/* 15B8 */ lw     $t1, 0x0($t7)
/* 15BC */ lw     $t9, 0x4($t1)
/* 15C0 */ jalr   $t9
/* 15C4 */ nop
/* 15C8 */ lw     $gp, 0x28($sp)
/* 15CC */ or     $a0, $s0, $zero
/* 15D0 */ addiu  $a1, $sp, 0x74
/* 15D4 */ lw     $t9, GOT_objPopMessage($gp)
/* 15D8 */ or     $a2, $zero, $zero
/* 15DC */ addiu  $a3, $sp, 0x70
/* 15E0 */ jalr   $t9
/* 15E4 */ nop
/* 15E8 */ beqz   $v0, .L1708
/* 15EC */ lw     $gp, 0x28($sp)
.L15F0:
/* 15F0 */ lw     $v0, 0x74($sp)
/* 15F4 */ addiu  $at, $zero, 0xF
/* 15F8 */ addiu  $t2, $zero, 0x6
/* 15FC */ beq    $v0, $at, .L1618
/* 1600 */ or     $a0, $s0, $zero
/* 1604 */ addiu  $at, $zero, 0x10
/* 1608 */ beq    $v0, $at, .L1688
/* 160C */ or     $a0, $s0, $zero
/* 1610 */ b      .L16E8
/* 1614 */ nop
.L1618:
/* 1618 */ sb     $t2, 0x8F8($s1)
/* 161C */ lw     $t9, GOT_objSetAnim($gp)
/* 1620 */ addiu  $a1, $zero, 0x9
/* 1624 */ addiu  $a2, $zero, 0x0
/* 1628 */ jalr   $t9
/* 162C */ or     $a3, $zero, $zero
/* 1630 */ lw     $gp, 0x28($sp)
/* 1634 */ or     $a0, $s0, $zero
/* 1638 */ addiu  $a1, $zero, 0xFA
/* 163C */ lw     $t9, GOT_objSetBlendTime($gp)
/* 1640 */ jalr   $t9
/* 1644 */ nop
/* 1648 */ mtc1   $zero, $f0
/* 164C */ lw     $gp, 0x28($sp)
/* 1650 */ addiu  $t3, $zero, 0x1
/* 1654 */ sw     $t3, 0x90C($s1)
/* 1658 */ lw     $v1, 0x54($s0)
/* 165C */ swc1   $f0, 0x2C($s0)
/* 1660 */ swc1   $f0, 0x28($s0)
/* 1664 */ swc1   $f0, 0x24($s0)
/* 1668 */ lh     $t4, 0x58($v1)
/* 166C */ ori    $t6, $t4, 0x400
/* 1670 */ sh     $t6, 0x58($v1)
/* 1674 */ lbu    $t8, 0x912($s1)
/* 1678 */ sb     $zero, 0x910($s1)
/* 167C */ ori    $t5, $t8, 0x1
/* 1680 */ b      .L16E8
/* 1684 */ sb     $t5, 0x912($s1)
.L1688:
/* 1688 */ lw     $t9, GOT_objSetAnim($gp)
/* 168C */ or     $a1, $zero, $zero
/* 1690 */ addiu  $a2, $zero, 0x0
/* 1694 */ jalr   $t9
/* 1698 */ or     $a3, $zero, $zero
/* 169C */ lw     $gp, 0x28($sp)
/* 16A0 */ or     $a0, $s0, $zero
/* 16A4 */ addiu  $a1, $zero, 0x32
/* 16A8 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 16AC */ jalr   $t9
/* 16B0 */ nop
/* 16B4 */ lw     $gp, 0x28($sp)
/* 16B8 */ mtc1   $zero, $f10
/* 16BC */ mtc1   $zero, $f8
/* 16C0 */ lw     $at, GOT_ro($gp)
/* 16C4 */ swc1   $f10, 0x24($s0)
/* 16C8 */ addiu  $t0, $zero, 0x2
/* 16CC */ lwc1   $f18, %lo(ro_240)($at)
/* 16D0 */ swc1   $f8, 0x2C($s0)
/* 16D4 */ swc1   $f18, 0x28($s0)
/* 16D8 */ lbu    $t7, 0x912($s1)
/* 16DC */ sw     $t0, 0x90C($s1)
/* 16E0 */ andi   $t1, $t7, 0xFFFE
/* 16E4 */ sb     $t1, 0x912($s1)
.L16E8:
/* 16E8 */ lw     $t9, GOT_objPopMessage($gp)
/* 16EC */ or     $a0, $s0, $zero
/* 16F0 */ addiu  $a1, $sp, 0x74
/* 16F4 */ or     $a2, $zero, $zero
/* 16F8 */ jalr   $t9
/* 16FC */ addiu  $a3, $sp, 0x70
/* 1700 */ bnez   $v0, .L15F0
/* 1704 */ lw     $gp, 0x28($sp)
.L1708:
/* 1708 */ lbu    $t9, 0xAF($s0)
/* 170C */ andi   $t2, $t9, 0x1
/* 1710 */ beqz   $t2, .L17E0
/* 1714 */ nop
/* 1718 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 171C */ or     $a0, $zero, $zero
/* 1720 */ ori    $a1, $zero, 0x8000
/* 1724 */ jalr   $t9
/* 1728 */ nop
/* 172C */ lw     $gp, 0x28($sp)
/* 1730 */ addiu  $a0, $zero, 0x2E8
/* 1734 */ lw     $t3, GOT_gDLL_hud($gp)
/* 1738 */ lw     $t3, 0x0($t3)
/* 173C */ lw     $t4, 0x0($t3)
/* 1740 */ lw     $t9, 0x20($t4)  # gDLL_hud[7]
/* 1744 */ jalr   $t9
/* 1748 */ nop
/* 174C */ beqz   $v0, .L1770
/* 1750 */ lw     $gp, 0x28($sp)
/* 1754 */ lw     $t9, GOT_bitTableSet($gp)
/* 1758 */ addiu  $a0, $zero, 0x4AB
/* 175C */ addiu  $a1, $zero, 0x1
/* 1760 */ jalr   $t9
/* 1764 */ nop
/* 1768 */ b      .L17E0
/* 176C */ lw     $gp, 0x28($sp)
.L1770:
/* 1770 */ lbu    $t6, 0x910($s1)
/* 1774 */ addiu  $at, $zero, 0x1
/* 1778 */ bne    $t6, $at, .L17E0
/* 177C */ nop
/* 1780 */ lw     $t9, GOT_text($gp)
/* 1784 */ lw     $a0, GOT_data($gp)
/* 1788 */ lw     $a2, GOT_data($gp)
/* 178C */ addiu  $t9, $t9, %lo(CFGuardian_lookUp)
/* 1790 */ lbu    $a1, 0x8F8($s1)
/* 1794 */ lb     $a3, 0x911($s1)
/* 1798 */ addiu  $a0, $a0, %lo(data_5C)
/* 179C */ jalr   $t9
/* 17A0 */ lw     $a2, %lo(data_180)($a2)
/* 17A4 */ addiu  $at, $zero, -0x1
/* 17A8 */ lw     $gp, 0x28($sp)
/* 17AC */ beq    $v0, $at, .L17E0
/* 17B0 */ or     $a0, $v0, $zero
/* 17B4 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 17B8 */ addiu  $t8, $zero, 0x2
/* 17BC */ sb     $t8, 0x910($s1)
/* 17C0 */ lw     $t5, 0x0($t5)
/* 17C4 */ or     $a1, $s0, $zero
/* 17C8 */ addiu  $a2, $zero, -0x1
/* 17CC */ lw     $t0, 0x0($t5)
/* 17D0 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 17D4 */ jalr   $t9
/* 17D8 */ nop
/* 17DC */ lw     $gp, 0x28($sp)
.L17E0:
/* 17E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 17E4 */ addiu  $a0, $zero, 0x902
/* 17E8 */ jalr   $t9
/* 17EC */ nop
/* 17F0 */ beqz   $v0, .L1870
/* 17F4 */ lw     $gp, 0x28($sp)
/* 17F8 */ lw     $t9, GOT_text($gp)
/* 17FC */ lw     $a0, GOT_data($gp)
/* 1800 */ lw     $a2, GOT_data($gp)
/* 1804 */ addiu  $t9, $t9, %lo(CFGuardian_lookUp)
/* 1808 */ lbu    $a1, 0x8F8($s1)
/* 180C */ lb     $a3, 0x911($s1)
/* 1810 */ addiu  $a0, $a0, %lo(data_5C)
/* 1814 */ jalr   $t9
/* 1818 */ lw     $a2, %lo(data_180)($a2)
/* 181C */ addiu  $at, $zero, -0x1
/* 1820 */ lw     $gp, 0x28($sp)
/* 1824 */ beq    $v0, $at, .L1870
/* 1828 */ or     $a0, $v0, $zero
/* 182C */ lw     $t1, GOT_gDLL_animseq($gp)
/* 1830 */ addiu  $t7, $zero, 0x2
/* 1834 */ sb     $t7, 0x910($s1)
/* 1838 */ lw     $t1, 0x0($t1)
/* 183C */ or     $a1, $s0, $zero
/* 1840 */ addiu  $a2, $zero, -0x1
/* 1844 */ lw     $t2, 0x0($t1)
/* 1848 */ lw     $t9, 0x48($t2)  # gDLL_animseq[17]
/* 184C */ jalr   $t9
/* 1850 */ nop
/* 1854 */ lw     $gp, 0x28($sp)
/* 1858 */ addiu  $a0, $zero, 0x902
/* 185C */ or     $a1, $zero, $zero
/* 1860 */ lw     $t9, GOT_bitTableSet($gp)
/* 1864 */ jalr   $t9
/* 1868 */ nop
/* 186C */ lw     $gp, 0x28($sp)
.L1870:
/* 1870 */ lbu    $t3, 0x8F8($s1)
/* 1874 */ lw     $t6, GOT_data($gp)
/* 1878 */ addiu  $at, $zero, -0x1
/* 187C */ sll    $t4, $t3, 2
/* 1880 */ addiu  $t6, $t6, %lo(data_188)
/* 1884 */ addu   $t8, $t4, $t6
/* 1888 */ lw     $a1, 0x0($t8)
/* 188C */ beq    $a1, $at, .L18E0
/* 1890 */ nop
/* 1894 */ lbu    $t5, 0x912($s1)
/* 1898 */ andi   $t0, $t5, 0x1
/* 189C */ bnez   $t0, .L18E0
/* 18A0 */ nop
/* 18A4 */ lh     $t7, 0xA0($s0)
/* 18A8 */ beq    $t7, $a1, .L18E0
/* 18AC */ nop
/* 18B0 */ lw     $t9, GOT_objSetAnim($gp)
/* 18B4 */ or     $a0, $s0, $zero
/* 18B8 */ addiu  $a2, $zero, 0x0
/* 18BC */ jalr   $t9
/* 18C0 */ or     $a3, $zero, $zero
/* 18C4 */ lw     $gp, 0x28($sp)
/* 18C8 */ or     $a0, $s0, $zero
/* 18CC */ addiu  $a1, $zero, 0x50
/* 18D0 */ lw     $t9, GOT_objSetBlendTime($gp)
/* 18D4 */ jalr   $t9
/* 18D8 */ nop
/* 18DC */ lw     $gp, 0x28($sp)
.L18E0:
/* 18E0 */ lw     $t1, GOT_D_8008C950($gp)
/* 18E4 */ or     $a0, $s0, $zero
/* 18E8 */ lw     $a1, 0x67C($s1)
/* 18EC */ lbu    $t1, 0x0($t1)
/* 18F0 */ mtc1   $t1, $f4
/* 18F4 */ bgez   $t1, .L190C
/* 18F8 */ cvt.s.w $f4, $f4
/* 18FC */ lui    $at, 0x4F80
/* 1900 */ mtc1   $at, $f16
/* 1904 */ nop
/* 1908 */ add.s  $f4, $f4, $f16
.L190C:
/* 190C */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 1910 */ mfc1   $a2, $f4
/* 1914 */ addiu  $a3, $sp, 0x50
/* 1918 */ jalr   $t9
/* 191C */ nop
/* 1920 */ beqz   $v0, .L1A44
/* 1924 */ lw     $gp, 0x28($sp)
/* 1928 */ lbu    $v0, 0x912($s1)
/* 192C */ andi   $t2, $v0, 0x1
/* 1930 */ beqz   $t2, .L1958
/* 1934 */ nop
/* 1938 */ lh     $v1, 0xA0($s0)
/* 193C */ addiu  $at, $zero, 0x1A
/* 1940 */ beq    $v1, $at, .L1A44
/* 1944 */ addiu  $at, $zero, 0x9
/* 1948 */ beq    $v1, $at, .L1A44
/* 194C */ andi   $t9, $v0, 0xFFFE
/* 1950 */ b      .L1A44
/* 1954 */ sb     $t9, 0x912($s1)
.L1958:
/* 1958 */ lw     $t9, GOT_mathRnd($gp)
/* 195C */ or     $a0, $zero, $zero
/* 1960 */ addiu  $a1, $zero, 0x6
/* 1964 */ jalr   $t9
/* 1968 */ nop
/* 196C */ bnez   $v0, .L1A44
/* 1970 */ lw     $gp, 0x28($sp)
/* 1974 */ lw     $t3, 0x6C($sp)
/* 1978 */ beqz   $t3, .L1A44
/* 197C */ nop
/* 1980 */ lw     $t9, GOT_mathRnd($gp)
/* 1984 */ or     $a0, $zero, $zero
/* 1988 */ addiu  $a1, $zero, 0x1
/* 198C */ jalr   $t9
/* 1990 */ nop
/* 1994 */ lw     $gp, 0x28($sp)
/* 1998 */ lh     $a1, 0xA0($s0)
/* 199C */ or     $a3, $v0, $zero
/* 19A0 */ lw     $t9, GOT_text($gp)
/* 19A4 */ lw     $a0, GOT_data($gp)
/* 19A8 */ lw     $a2, GOT_data($gp)
/* 19AC */ addiu  $t9, $t9, %lo(CFGuardian_lookUp)
/* 19B0 */ addiu  $a0, $a0, %lo(data_168)
/* 19B4 */ jalr   $t9
/* 19B8 */ lw     $a2, %lo(data_184)($a2)
/* 19BC */ addiu  $at, $zero, -0x1
/* 19C0 */ lw     $gp, 0x28($sp)
/* 19C4 */ beq    $v0, $at, .L1A14
/* 19C8 */ sw     $v0, 0x80($sp)
/* 19CC */ lw     $t9, GOT_objSetBlendTime($gp)
/* 19D0 */ or     $a0, $s0, $zero
/* 19D4 */ addiu  $a1, $zero, 0x28
/* 19D8 */ jalr   $t9
/* 19DC */ nop
/* 19E0 */ lw     $gp, 0x28($sp)
/* 19E4 */ or     $a0, $s0, $zero
/* 19E8 */ lw     $a1, 0x80($sp)
/* 19EC */ lw     $t9, GOT_objSetAnim($gp)
/* 19F0 */ addiu  $a2, $zero, 0x0
/* 19F4 */ or     $a3, $zero, $zero
/* 19F8 */ jalr   $t9
/* 19FC */ nop
/* 1A00 */ lbu    $t4, 0x912($s1)
/* 1A04 */ lw     $gp, 0x28($sp)
/* 1A08 */ ori    $t6, $t4, 0x1
/* 1A0C */ b      .L1A44
/* 1A10 */ sb     $t6, 0x912($s1)
.L1A14:
/* 1A14 */ lbu    $t8, 0x8F8($s1)
/* 1A18 */ lw     $t0, GOT_data($gp)
/* 1A1C */ lw     $t9, GOT_objSetAnim($gp)
/* 1A20 */ sll    $t5, $t8, 2
/* 1A24 */ addiu  $t0, $t0, %lo(data_188)
/* 1A28 */ addu   $t7, $t5, $t0
/* 1A2C */ lw     $a1, 0x0($t7)
/* 1A30 */ or     $a0, $s0, $zero
/* 1A34 */ addiu  $a2, $zero, 0x0
/* 1A38 */ jalr   $t9
/* 1A3C */ or     $a3, $zero, $zero
/* 1A40 */ lw     $gp, 0x28($sp)
.L1A44:
/* 1A44 */ lw     $t9, GOT_text($gp)
/* 1A48 */ lw     $a2, GOT_data($gp)
/* 1A4C */ or     $a0, $s0, $zero
/* 1A50 */ addiu  $t9, $t9, %lo(CFGuardian_playAnimSounds)
/* 1A54 */ addiu  $a1, $sp, 0x50
/* 1A58 */ jalr   $t9
/* 1A5C */ addiu  $a2, $a2, %lo(data_0)
/* 1A60 */ lw     $gp, 0x28($sp)
/* 1A64 */ or     $a0, $zero, $zero
/* 1A68 */ addiu  $a1, $zero, 0x3C
/* 1A6C */ lw     $t9, GOT_mathRnd($gp)
/* 1A70 */ jalr   $t9
/* 1A74 */ nop
/* 1A78 */ bnez   $v0, .L1AC0
/* 1A7C */ lw     $gp, 0x28($sp)
/* 1A80 */ lw     $t9, GOT_mathRnd($gp)
/* 1A84 */ or     $a0, $zero, $zero
/* 1A88 */ addiu  $a1, $zero, 0x4
/* 1A8C */ jalr   $t9
/* 1A90 */ nop
/* 1A94 */ lw     $gp, 0x28($sp)
/* 1A98 */ sll    $t1, $v0, 2
/* 1A9C */ or     $a0, $s0, $zero
/* 1AA0 */ lw     $t2, GOT_data($gp)
/* 1AA4 */ lw     $t9, GOT_func_80034B54($gp)
/* 1AA8 */ addiu  $a1, $s1, 0x4B8
/* 1AAC */ addiu  $t2, $t2, %lo(data_8)
/* 1AB0 */ addu   $a2, $t1, $t2
/* 1AB4 */ jalr   $t9
/* 1AB8 */ or     $a3, $zero, $zero
/* 1ABC */ lw     $gp, 0x28($sp)
.L1AC0:
/* 1AC0 */ lw     $t9, GOT_objUpdateJawSound($gp)
/* 1AC4 */ or     $a0, $s0, $zero
/* 1AC8 */ addiu  $a1, $s1, 0x4B8
/* 1ACC */ jalr   $t9
/* 1AD0 */ nop
/* 1AD4 */ lw     $gp, 0x28($sp)
/* 1AD8 */ or     $a0, $s0, $zero
/* 1ADC */ addiu  $a1, $s1, 0x4DC
/* 1AE0 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 1AE4 */ jalr   $t9
/* 1AE8 */ nop
/* 1AEC */ lw     $gp, 0x28($sp)
/* 1AF0 */ addiu  $t9, $zero, 0x6
/* 1AF4 */ sw     $t9, 0x14($sp)
/* 1AF8 */ lw     $t9, GOT_text($gp)
/* 1AFC */ or     $a0, $s0, $zero
/* 1B00 */ addiu  $a1, $s1, 0x50C
/* 1B04 */ addiu  $t9, $t9, %lo(CFGuardian_updateDust)
/* 1B08 */ addiu  $a2, $zero, 0x500
/* 1B0C */ or     $a3, $zero, $zero
/* 1B10 */ jalr   $t9
/* 1B14 */ sw     $zero, 0x10($sp)
/* 1B18 */ lw     $gp, 0x28($sp)
/* 1B1C */ addiu  $a0, $zero, 0x4B
/* 1B20 */ lw     $t9, GOT_bitTableGet($gp)
/* 1B24 */ jalr   $t9
/* 1B28 */ nop
/* 1B2C */ lbu    $a1, 0x8F8($s1)
/* 1B30 */ lw     $gp, 0x28($sp)
/* 1B34 */ beq    $v0, $a1, .L1B50
/* 1B38 */ nop
/* 1B3C */ lw     $t9, GOT_bitTableSet($gp)
/* 1B40 */ addiu  $a0, $zero, 0x4B
/* 1B44 */ jalr   $t9
/* 1B48 */ nop
/* 1B4C */ lw     $gp, 0x28($sp)
.L1B50:
/* 1B50 */ lw     $t9, GOT_mapSaveObjectPosition($gp)
/* 1B54 */ lwc1   $f6, 0x14($s0)
/* 1B58 */ lw     $a0, 0x4C($s0)
/* 1B5C */ lb     $a1, 0xAC($s0)
/* 1B60 */ lw     $a2, 0xC($s0)
/* 1B64 */ lw     $a3, 0x10($s0)
/* 1B68 */ jalr   $t9
/* 1B6C */ swc1   $f6, 0x10($sp)
/* 1B70 */ lw     $gp, 0x28($sp)
/* 1B74 */ or     $v0, $zero, $zero
/* 1B78 */ lw     $ra, 0x2C($sp)
/* 1B7C */ lw     $s0, 0x20($sp)
/* 1B80 */ lw     $s1, 0x24($sp)
/* 1B84 */ jr     $ra
/* 1B88 */ addiu  $sp, $sp, 0x98

# creates six BoneDust objects around it
glabel CFGuardian_createDust
/* 1B8C */ lui    $gp, 0x0
/* 1B90 */ ori    $gp, $gp, 0x0
/* 1B94 */ nop
/* 1B98 */ addiu  $sp, $sp, -0xB8
/* 1B9C */ sw     $s4, 0x2C($sp)
/* 1BA0 */ or     $s4, $a0, $zero
/* 1BA4 */ sw     $ra, 0x44($sp)
/* 1BA8 */ sw     $fp, 0x40($sp)
/* 1BAC */ sw     $gp, 0x3C($sp)
/* 1BB0 */ sw     $s7, 0x38($sp)
/* 1BB4 */ sw     $s6, 0x34($sp)
/* 1BB8 */ sw     $s5, 0x30($sp)
/* 1BBC */ sw     $s3, 0x28($sp)
/* 1BC0 */ sw     $s2, 0x24($sp)
/* 1BC4 */ sw     $s1, 0x20($sp)
/* 1BC8 */ sw     $s0, 0x1C($sp)
/* 1BCC */ lw     $t7, GOT_data($gp)
/* 1BD0 */ addiu  $t6, $sp, 0x70
/* 1BD4 */ addiu  $t1, $sp, 0x5C
/* 1BD8 */ addiu  $t7, $t7, %lo(data_200)
/* 1BDC */ addiu  $t0, $t7, 0x48
.L1BE0:
/* 1BE0 */ lw     $at, 0x0($t7)
/* 1BE4 */ addiu  $t7, $t7, 0xC
/* 1BE8 */ addiu  $t6, $t6, 0xC
/* 1BEC */ sw     $at, -0xC($t6)
/* 1BF0 */ lw     $at, -0x8($t7)
/* 1BF4 */ sw     $at, -0x8($t6)
/* 1BF8 */ lw     $at, -0x4($t7)
/* 1BFC */ bne    $t7, $t0, .L1BE0
/* 1C00 */ sw     $at, -0x4($t6)
/* 1C04 */ lw     $t2, GOT_data($gp)
/* 1C08 */ or     $s0, $a2, $zero
/* 1C0C */ addiu  $s2, $sp, 0x70
/* 1C10 */ addiu  $t2, $t2, %lo(data_248)
/* 1C14 */ lw     $at, 0x0($t2)
/* 1C18 */ lw     $t5, 0x4($t2)
/* 1C1C */ addiu  $s1, $sp, 0x5C
/* 1C20 */ sw     $at, 0x0($t1)
/* 1C24 */ lw     $at, 0x8($t2)
/* 1C28 */ sw     $t5, 0x4($t1)
/* 1C2C */ lw     $t5, 0xC($t2)
/* 1C30 */ sw     $at, 0x8($t1)
/* 1C34 */ lhu    $at, 0x10($t2)
/* 1C38 */ or     $s5, $a1, $zero
/* 1C3C */ addiu  $fp, $zero, 0x4
/* 1C40 */ addiu  $s7, $zero, 0xFF
/* 1C44 */ addiu  $s6, $zero, 0x2
/* 1C48 */ addiu  $s3, $zero, -0x1
/* 1C4C */ sw     $t5, 0xC($t1)
/* 1C50 */ sh     $at, 0x10($t1)
.L1C54:
/* 1C54 */ lw     $t9, GOT_objNewPlacement($gp)
/* 1C58 */ addiu  $a0, $zero, 0x30
/* 1C5C */ addiu  $a1, $zero, 0x49
/* 1C60 */ jalr   $t9
/* 1C64 */ nop
/* 1C68 */ lw     $gp, 0x3C($sp)
/* 1C6C */ sw     $v0, 0x0($s0)
/* 1C70 */ sb     $s6, 0x1A($v0)
/* 1C74 */ lw     $t9, 0x0($s0)
/* 1C78 */ addiu  $a1, $zero, 0x5
/* 1C7C */ or     $a3, $s3, $zero
/* 1C80 */ sh     $s3, 0x2C($t9)
/* 1C84 */ lw     $t8, 0x0($s0)
/* 1C88 */ addiu  $t9, $zero, 0x1
/* 1C8C */ sh     $s3, 0x1C($t8)
/* 1C90 */ lwc1   $f6, 0xC($s4)
/* 1C94 */ lwc1   $f4, 0x0($s2)
/* 1C98 */ lw     $t0, 0x0($s0)
/* 1C9C */ add.s  $f8, $f4, $f6
/* 1CA0 */ swc1   $f8, 0x8($t0)
/* 1CA4 */ lwc1   $f16, 0x10($s4)
/* 1CA8 */ lwc1   $f10, 0x4($s2)
/* 1CAC */ lw     $t7, 0x0($s0)
/* 1CB0 */ add.s  $f18, $f10, $f16
/* 1CB4 */ swc1   $f18, 0xC($t7)
/* 1CB8 */ lwc1   $f6, 0x14($s4)
/* 1CBC */ lwc1   $f4, 0x8($s2)
/* 1CC0 */ lw     $t6, 0x0($s0)
/* 1CC4 */ add.s  $f8, $f4, $f6
/* 1CC8 */ swc1   $f8, 0x10($t6)
/* 1CCC */ lw     $t4, 0x0($s0)
/* 1CD0 */ sh     $s3, 0x24($t4)
/* 1CD4 */ lw     $t3, 0x0($s0)
/* 1CD8 */ sb     $s6, 0x4($t3)
/* 1CDC */ lw     $t1, 0x0($s0)
/* 1CE0 */ sb     $fp, 0x5($t1)
/* 1CE4 */ lw     $t2, 0x0($s0)
/* 1CE8 */ sb     $s7, 0x6($t2)
/* 1CEC */ lw     $t5, 0x0($s0)
/* 1CF0 */ sb     $s7, 0x7($t5)
/* 1CF4 */ lw     $t8, 0x0($s0)
/* 1CF8 */ sb     $t9, 0x27($t8)
/* 1CFC */ lw     $t7, 0x0($s0)
/* 1D00 */ lbu    $t0, 0x0($s1)
/* 1D04 */ sb     $t0, 0x28($t7)
/* 1D08 */ lw     $t4, 0x0($s0)
/* 1D0C */ lbu    $t6, 0x1($s1)
/* 1D10 */ sb     $t6, 0x29($t4)
/* 1D14 */ lw     $t1, 0x0($s0)
/* 1D18 */ lbu    $t3, 0x2($s1)
/* 1D1C */ sb     $t3, 0x2A($t1)
/* 1D20 */ lw     $t9, GOT_objCreate($gp)
/* 1D24 */ lb     $a2, 0xAC($s4)
/* 1D28 */ lw     $a0, 0x0($s0)
/* 1D2C */ jalr   $t9
/* 1D30 */ sw     $zero, 0x10($sp)
/* 1D34 */ addiu  $s1, $s1, 0x3
/* 1D38 */ addiu  $t2, $sp, 0x6E
/* 1D3C */ lw     $gp, 0x3C($sp)
/* 1D40 */ addiu  $s0, $s0, 0x4
/* 1D44 */ addiu  $s2, $s2, 0xC
/* 1D48 */ addiu  $s5, $s5, 0x4
/* 1D4C */ bne    $s1, $t2, .L1C54
/* 1D50 */ sw     $v0, -0x4($s5)
/* 1D54 */ lw     $ra, 0x44($sp)
/* 1D58 */ lw     $s0, 0x1C($sp)
/* 1D5C */ lw     $s1, 0x20($sp)
/* 1D60 */ lw     $s2, 0x24($sp)
/* 1D64 */ lw     $s3, 0x28($sp)
/* 1D68 */ lw     $s4, 0x2C($sp)
/* 1D6C */ lw     $s5, 0x30($sp)
/* 1D70 */ lw     $s6, 0x34($sp)
/* 1D74 */ lw     $s7, 0x38($sp)
/* 1D78 */ lw     $fp, 0x40($sp)
/* 1D7C */ jr     $ra
/* 1D80 */ addiu  $sp, $sp, 0xB8

# circles the dust objects around it and deletes the finished ones
glabel CFGuardian_updateDust
/* 1D84 */ lui    $gp, 0x0
/* 1D88 */ ori    $gp, $gp, 0x0
/* 1D8C */ nop
/* 1D90 */ addiu  $sp, $sp, -0xB8
/* 1D94 */ sw     $s7, 0x40($sp)
/* 1D98 */ sw     $s6, 0x3C($sp)
/* 1D9C */ sll    $s6, $a2, 16
/* 1DA0 */ sll    $s7, $a3, 16
/* 1DA4 */ sra    $t7, $s7, 16
/* 1DA8 */ sra    $t6, $s6, 16
/* 1DAC */ sw     $s3, 0x30($sp)
/* 1DB0 */ sw     $s0, 0x24($sp)
/* 1DB4 */ or     $s0, $a1, $zero
/* 1DB8 */ or     $s3, $a0, $zero
/* 1DBC */ or     $s6, $t6, $zero
/* 1DC0 */ or     $s7, $t7, $zero
/* 1DC4 */ sw     $ra, 0x4C($sp)
/* 1DC8 */ sw     $fp, 0x48($sp)
/* 1DCC */ sw     $gp, 0x44($sp)
/* 1DD0 */ sw     $s5, 0x38($sp)
/* 1DD4 */ sw     $s4, 0x34($sp)
/* 1DD8 */ sw     $s2, 0x2C($sp)
/* 1DDC */ sw     $s1, 0x28($sp)
/* 1DE0 */ sdc1   $f20, 0x18($sp)
/* 1DE4 */ sw     $a2, 0xC0($sp)
/* 1DE8 */ sw     $a3, 0xC4($sp)
/* 1DEC */ lw     $t9, GOT_data($gp)
/* 1DF0 */ sw     $zero, 0x9C($sp)
/* 1DF4 */ addiu  $t8, $sp, 0x68
/* 1DF8 */ addiu  $t9, $t9, %lo(data_25C)
/* 1DFC */ lw     $at, 0x0($t9)
/* 1E00 */ lw     $t2, 0x4($t9)
/* 1E04 */ sw     $at, 0x0($t8)
/* 1E08 */ lw     $at, 0x8($t9)
/* 1E0C */ sw     $t2, 0x4($t8)
/* 1E10 */ lw     $t2, 0xC($t9)
/* 1E14 */ sw     $at, 0x8($t8)
/* 1E18 */ lhu    $at, 0x10($t9)
/* 1E1C */ sw     $t2, 0xC($t8)
/* 1E20 */ sh     $at, 0x10($t8)
/* 1E24 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1E28 */ jalr   $t9
/* 1E2C */ nop
/* 1E30 */ lw     $s5, 0xCC($sp)
/* 1E34 */ lui    $at, 0x4040
/* 1E38 */ mtc1   $at, $f6
/* 1E3C */ lwc1   $f4, 0x10($s3)
/* 1E40 */ lw     $gp, 0x44($sp)
/* 1E44 */ or     $s4, $zero, $zero
/* 1E48 */ blez   $s5, .L1FB8
/* 1E4C */ add.s  $f20, $f4, $f6
/* 1E50 */ or     $s1, $s0, $zero
/* 1E54 */ lh     $fp, 0xCA($sp)
.L1E58:
/* 1E58 */ lw     $s0, 0x0($s1)
/* 1E5C */ beql   $s0, $zero, .L1FB0
/* 1E60 */ addiu  $s4, $s4, 0x1
/* 1E64 */ lw     $t3, 0xDC($s0)
/* 1E68 */ beql   $t3, $zero, .L1E90
/* 1E6C */ lwc1   $f8, 0xC($s0)
/* 1E70 */ lw     $t9, GOT_objDelete($gp)
/* 1E74 */ or     $a0, $s0, $zero
/* 1E78 */ jalr   $t9
/* 1E7C */ nop
/* 1E80 */ lw     $gp, 0x44($sp)
/* 1E84 */ b      .L1FAC
/* 1E88 */ sw     $zero, 0x0($s1)
/* 1E8C */ lwc1   $f8, 0xC($s0)
.L1E90:
/* 1E90 */ lwc1   $f10, 0xC($s3)
/* 1E94 */ lw     $t9, GOT_vec3fRotate($gp)
/* 1E98 */ sll    $t6, $s4, 2
/* 1E9C */ sub.s  $f16, $f8, $f10
/* 1EA0 */ subu   $t6, $t6, $s4
/* 1EA4 */ addiu  $t7, $sp, 0x68
/* 1EA8 */ addiu  $t1, $zero, 0x1
/* 1EAC */ swc1   $f16, 0xA4($sp)
/* 1EB0 */ lw     $t4, 0x0($s1)
/* 1EB4 */ lwc1   $f4, 0x10($s3)
/* 1EB8 */ addu   $s2, $t6, $t7
/* 1EBC */ lwc1   $f18, 0x10($t4)
/* 1EC0 */ addiu  $a0, $sp, 0xB0
/* 1EC4 */ addiu  $a1, $sp, 0xA4
/* 1EC8 */ sub.s  $f6, $f18, $f4
/* 1ECC */ swc1   $f6, 0xA8($sp)
/* 1ED0 */ lw     $t5, 0x0($s1)
/* 1ED4 */ lwc1   $f10, 0x14($s3)
/* 1ED8 */ lwc1   $f8, 0x14($t5)
/* 1EDC */ sh     $s6, 0xB0($sp)
/* 1EE0 */ sh     $s7, 0xB2($sp)
/* 1EE4 */ sub.s  $f16, $f8, $f10
/* 1EE8 */ sh     $fp, 0xB4($sp)
/* 1EEC */ sw     $t1, 0x9C($sp)
/* 1EF0 */ jalr   $t9
/* 1EF4 */ swc1   $f16, 0xAC($sp)
/* 1EF8 */ lwc1   $f18, 0xA4($sp)
/* 1EFC */ lwc1   $f4, 0xC($s3)
/* 1F00 */ lw     $t0, 0x0($s1)
/* 1F04 */ lw     $gp, 0x44($sp)
/* 1F08 */ add.s  $f6, $f18, $f4
/* 1F0C */ swc1   $f6, 0xC($t0)
/* 1F10 */ lwc1   $f10, 0x10($s3)
/* 1F14 */ lwc1   $f8, 0xA8($sp)
/* 1F18 */ lw     $t8, 0x0($s1)
/* 1F1C */ add.s  $f16, $f8, $f10
/* 1F20 */ swc1   $f16, 0x10($t8)
/* 1F24 */ lw     $s0, 0x0($s1)
/* 1F28 */ lwc1   $f0, 0x10($s0)
/* 1F2C */ c.lt.s $f0, $f20
/* 1F30 */ nop
/* 1F34 */ bc1fl  .L1F50
/* 1F38 */ lwc1   $f6, 0xAC($sp)
/* 1F3C */ sub.s  $f18, $f20, $f0
/* 1F40 */ add.s  $f4, $f18, $f20
/* 1F44 */ swc1   $f4, 0x10($s0)
/* 1F48 */ lw     $s0, 0x0($s1)
/* 1F4C */ lwc1   $f6, 0xAC($sp)
.L1F50:
/* 1F50 */ lwc1   $f8, 0x14($s3)
/* 1F54 */ lw     $t5, GOT_gDLL_partfx($gp)
/* 1F58 */ addiu  $t4, $zero, -0x1
/* 1F5C */ add.s  $f10, $f6, $f8
/* 1F60 */ addiu  $a1, $zero, 0x357
/* 1F64 */ addiu  $a2, $sp, 0x7C
/* 1F68 */ or     $a3, $zero, $zero
/* 1F6C */ swc1   $f10, 0x14($s0)
/* 1F70 */ lbu    $t9, 0x0($s2)
/* 1F74 */ lw     $t5, 0x0($t5)
/* 1F78 */ sh     $t9, 0x80($sp)
/* 1F7C */ lbu    $t2, 0x1($s2)
/* 1F80 */ sh     $t2, 0x7E($sp)
/* 1F84 */ lbu    $t3, 0x2($s2)
/* 1F88 */ sh     $t3, 0x7C($sp)
/* 1F8C */ lw     $a0, 0x0($s1)
/* 1F90 */ sw     $zero, 0x14($sp)
/* 1F94 */ sw     $t4, 0x10($sp)
/* 1F98 */ lw     $t6, 0x0($t5)
/* 1F9C */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 1FA0 */ jalr   $t9
/* 1FA4 */ nop
/* 1FA8 */ lw     $gp, 0x44($sp)
.L1FAC:
/* 1FAC */ addiu  $s4, $s4, 0x1
.L1FB0:
/* 1FB0 */ bne    $s4, $s5, .L1E58
/* 1FB4 */ addiu  $s1, $s1, 0x4
.L1FB8:
/* 1FB8 */ lw     $v0, 0x9C($sp)
/* 1FBC */ lw     $ra, 0x4C($sp)
/* 1FC0 */ ldc1   $f20, 0x18($sp)
/* 1FC4 */ lw     $s0, 0x24($sp)
/* 1FC8 */ lw     $s1, 0x28($sp)
/* 1FCC */ lw     $s2, 0x2C($sp)
/* 1FD0 */ lw     $s3, 0x30($sp)
/* 1FD4 */ lw     $s4, 0x34($sp)
/* 1FD8 */ lw     $s5, 0x38($sp)
/* 1FDC */ lw     $s6, 0x3C($sp)
/* 1FE0 */ lw     $s7, 0x40($sp)
/* 1FE4 */ lw     $fp, 0x48($sp)
/* 1FE8 */ jr     $ra
/* 1FEC */ addiu  $sp, $sp, 0xB8

# copies place and direction of a route point
glabel CFGuardian_poseFromPoint
/* 1FF0 */ lwc1   $f4, 0x8($a0)
/* 1FF4 */ or     $v0, $a1, $zero
/* 1FF8 */ swc1   $f4, 0xC($a1)
/* 1FFC */ lwc1   $f6, 0xC($a0)
/* 2000 */ swc1   $f6, 0x10($a1)
/* 2004 */ lwc1   $f8, 0x10($a0)
/* 2008 */ swc1   $f8, 0x14($a1)
/* 200C */ lb     $t6, 0x2C($a0)
/* 2010 */ sll    $t7, $t6, 8
/* 2014 */ sh     $t7, 0x0($a1)
/* 2018 */ jr     $ra
/* 201C */ nop

# nearest route point of a kind and way
glabel CFGuardian_findRoutePoint
/* 2020 */ lui    $gp, 0x0
/* 2024 */ ori    $gp, $gp, 0x0
/* 2028 */ nop
/* 202C */ addiu  $sp, $sp, -0x38
/* 2030 */ sw     $ra, 0x24($sp)
/* 2034 */ sw     $gp, 0x20($sp)
/* 2038 */ sw     $a2, 0x40($sp)
/* 203C */ addiu  $at, $zero, 0x1
/* 2040 */ bne    $a3, $at, .L2054
/* 2044 */ or     $t0, $zero, $zero
/* 2048 */ sw     $zero, 0x2C($sp)
/* 204C */ b      .L2064
/* 2050 */ sw     $zero, 0x30($sp)
.L2054:
/* 2054 */ addiu  $t6, $zero, 0x19
/* 2058 */ addiu  $t7, $zero, 0x15
/* 205C */ sw     $t6, 0x2C($sp)
/* 2060 */ sw     $t7, 0x30($sp)
.L2064:
/* 2064 */ lw     $t9, GOT_gDLL_curves($gp)
/* 2068 */ lwc1   $f12, 0xC($a0)
/* 206C */ lwc1   $f14, 0x10($a0)
/* 2070 */ lw     $a2, 0x14($a0)
/* 2074 */ lw     $t9, 0x0($t9)
/* 2078 */ addiu  $t8, $zero, 0x2
/* 207C */ sw     $t8, 0x10($sp)
/* 2080 */ sw     $t0, 0x28($sp)
/* 2084 */ sw     $a1, 0x14($sp)
/* 2088 */ lw     $t1, 0x0($t9)
/* 208C */ addiu  $a3, $sp, 0x2C
/* 2090 */ lw     $t9, 0x14($t1)  # gDLL_curves[4]
/* 2094 */ jalr   $t9
/* 2098 */ nop
/* 209C */ lw     $gp, 0x20($sp)
/* 20A0 */ lw     $t0, 0x28($sp)
/* 20A4 */ bltz   $v0, .L20F0
/* 20A8 */ or     $a0, $v0, $zero
/* 20AC */ lw     $t2, GOT_gDLL_curves($gp)
/* 20B0 */ lw     $t2, 0x0($t2)
/* 20B4 */ lw     $t3, 0x0($t2)
/* 20B8 */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 20BC */ jalr   $t9
/* 20C0 */ nop
/* 20C4 */ lw     $v1, 0x40($sp)
/* 20C8 */ lw     $gp, 0x20($sp)
/* 20CC */ or     $t0, $v0, $zero
/* 20D0 */ beql   $v1, $zero, .L20F4
/* 20D4 */ or     $v0, $t0, $zero
/* 20D8 */ lwc1   $f4, 0x8($v0)
/* 20DC */ swc1   $f4, 0x0($v1)
/* 20E0 */ lwc1   $f6, 0xC($v0)
/* 20E4 */ swc1   $f6, 0x4($v1)
/* 20E8 */ lwc1   $f8, 0x10($v0)
/* 20EC */ swc1   $f8, 0x8($v1)
.L20F0:
/* 20F0 */ or     $v0, $t0, $zero
.L20F4:
/* 20F4 */ lw     $ra, 0x24($sp)
/* 20F8 */ addiu  $sp, $sp, 0x38
/* 20FC */ jr     $ra
/* 2100 */ nop

# moves straight to a point and turns; true when there
glabel CFGuardian_moveTo
/* 2104 */ lui    $gp, 0x0
/* 2108 */ ori    $gp, $gp, 0x0
/* 210C */ nop
/* 2110 */ addiu  $sp, $sp, -0x50
/* 2114 */ sdc1   $f20, 0x18($sp)
/* 2118 */ sw     $s1, 0x24($sp)
/* 211C */ sw     $s0, 0x20($sp)
/* 2120 */ mtc1   $a2, $f20
/* 2124 */ or     $s0, $a0, $zero
/* 2128 */ or     $s1, $a1, $zero
/* 212C */ sw     $ra, 0x2C($sp)
/* 2130 */ sw     $gp, 0x28($sp)
/* 2134 */ sw     $a3, 0x5C($sp)
/* 2138 */ bnel   $s1, $zero, .L214C
/* 213C */ lwc1   $f4, 0xC($s1)
/* 2140 */ b      .L2330
/* 2144 */ or     $v0, $zero, $zero
/* 2148 */ lwc1   $f4, 0xC($s1)
.L214C:
/* 214C */ lwc1   $f6, 0xC($s0)
/* 2150 */ lw     $t9, GOT_sqrtf($gp)
/* 2154 */ sub.s  $f8, $f4, $f6
/* 2158 */ swc1   $f8, 0x4C($sp)
/* 215C */ lwc1   $f16, 0x10($s0)
/* 2160 */ lwc1   $f10, 0x10($s1)
/* 2164 */ sub.s  $f18, $f10, $f16
/* 2168 */ lwc1   $f10, 0x4C($sp)
/* 216C */ swc1   $f18, 0x48($sp)
/* 2170 */ lwc1   $f6, 0x14($s0)
/* 2174 */ lwc1   $f4, 0x14($s1)
/* 2178 */ mul.s  $f16, $f10, $f10
/* 217C */ lwc1   $f18, 0x48($sp)
/* 2180 */ sub.s  $f8, $f4, $f6
/* 2184 */ mul.s  $f4, $f18, $f18
/* 2188 */ swc1   $f8, 0x44($sp)
/* 218C */ lwc1   $f8, 0x44($sp)
/* 2190 */ mul.s  $f10, $f8, $f8
/* 2194 */ add.s  $f6, $f16, $f4
/* 2198 */ jalr   $t9
/* 219C */ add.s  $f12, $f6, $f10
/* 21A0 */ lui    $at, 0x40A0
/* 21A4 */ mtc1   $at, $f18
/* 21A8 */ lw     $gp, 0x28($sp)
/* 21AC */ mov.s  $f2, $f0
/* 21B0 */ mul.s  $f16, $f20, $f18
/* 21B4 */ addiu  $a0, $sp, 0x4C
/* 21B8 */ c.lt.s $f0, $f16
/* 21BC */ nop
/* 21C0 */ bc1f   .L21D0
/* 21C4 */ nop
/* 21C8 */ b      .L2330
/* 21CC */ addiu  $v0, $zero, 0x1
.L21D0:
/* 21D0 */ lw     $t9, GOT_guNormalize($gp)
/* 21D4 */ addiu  $a1, $sp, 0x48
/* 21D8 */ addiu  $a2, $sp, 0x44
/* 21DC */ jalr   $t9
/* 21E0 */ swc1   $f2, 0x40($sp)
/* 21E4 */ lwc1   $f4, 0x4C($sp)
/* 21E8 */ lw     $gp, 0x28($sp)
/* 21EC */ lwc1   $f2, 0x40($sp)
/* 21F0 */ mul.s  $f8, $f4, $f20
/* 21F4 */ lw     $t0, GOT_D_8008C958($gp)
/* 21F8 */ lh     $v1, 0x0($s0)
/* 21FC */ ori    $at, $zero, 0x8000
/* 2200 */ lwc1   $f6, 0x0($t0)
/* 2204 */ mul.s  $f10, $f8, $f6
/* 2208 */ swc1   $f10, 0x24($s0)
/* 220C */ lwc1   $f18, 0x48($sp)
/* 2210 */ lwc1   $f4, 0x0($t0)
/* 2214 */ mul.s  $f16, $f18, $f20
/* 2218 */ nop
/* 221C */ mul.s  $f8, $f16, $f4
/* 2220 */ swc1   $f8, 0x28($s0)
/* 2224 */ lwc1   $f6, 0x44($sp)
/* 2228 */ lwc1   $f18, 0x0($t0)
/* 222C */ mul.s  $f10, $f6, $f20
/* 2230 */ nop
/* 2234 */ mul.s  $f16, $f10, $f18
/* 2238 */ swc1   $f16, 0x2C($s0)
/* 223C */ lh     $t6, 0x0($s1)
/* 2240 */ subu   $v0, $t6, $v1
/* 2244 */ addu   $v0, $v0, $at
/* 2248 */ sll    $t8, $v0, 16
/* 224C */ sra    $t9, $t8, 16
/* 2250 */ ori    $at, $zero, 0x8001
/* 2254 */ slt    $at, $t9, $at
/* 2258 */ bnez   $at, .L2274
/* 225C */ or     $v0, $t9, $zero
/* 2260 */ lui    $at, 0xFFFF
/* 2264 */ ori    $at, $at, 0x1
/* 2268 */ addu   $v0, $t9, $at
/* 226C */ sll    $t1, $v0, 16
/* 2270 */ sra    $v0, $t1, 16
.L2274:
/* 2274 */ slti   $at, $v0, -0x8000
/* 2278 */ beqz   $at, .L228C
/* 227C */ ori    $at, $zero, 0xFFFF
/* 2280 */ addu   $v0, $v0, $at
/* 2284 */ sll    $t3, $v0, 16
/* 2288 */ sra    $v0, $t3, 16
.L228C:
/* 228C */ mtc1   $v0, $f4
/* 2290 */ lwc1   $f18, 0x0($t0)
/* 2294 */ lui    $at, 0x3F00
/* 2298 */ cvt.s.w $f8, $f4
/* 229C */ mul.s  $f16, $f20, $f18
/* 22A0 */ mtc1   $at, $f6
/* 22A4 */ or     $a0, $s0, $zero
/* 22A8 */ lw     $a1, 0x24($s0)
/* 22AC */ lw     $a2, 0x28($s0)
/* 22B0 */ add.s  $f10, $f8, $f6
/* 22B4 */ mtc1   $v1, $f6
/* 22B8 */ lw     $a3, 0x2C($s0)
/* 22BC */ mul.s  $f4, $f10, $f16
/* 22C0 */ cvt.s.w $f18, $f6
/* 22C4 */ div.s  $f8, $f4, $f2
/* 22C8 */ add.s  $f10, $f18, $f8
/* 22CC */ trunc.w.s $f16, $f10
/* 22D0 */ mfc1   $t6, $f16
/* 22D4 */ nop
/* 22D8 */ sh     $t6, 0x0($s0)
/* 22DC */ lw     $t9, GOT_objMove($gp)
/* 22E0 */ jalr   $t9
/* 22E4 */ nop
/* 22E8 */ lh     $t7, 0xA0($s0)
/* 22EC */ addiu  $at, $zero, 0x1A
/* 22F0 */ lw     $gp, 0x28($sp)
/* 22F4 */ beq    $t7, $at, .L2314
/* 22F8 */ or     $a0, $s0, $zero
/* 22FC */ lw     $t9, GOT_objSetAnim($gp)
/* 2300 */ addiu  $a1, $zero, 0x1A
/* 2304 */ addiu  $a2, $zero, 0x0
/* 2308 */ jalr   $t9
/* 230C */ or     $a3, $zero, $zero
/* 2310 */ lw     $gp, 0x28($sp)
.L2314:
/* 2314 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 2318 */ mfc1   $a1, $f20
/* 231C */ or     $a0, $s0, $zero
/* 2320 */ jalr   $t9
/* 2324 */ lw     $a2, 0x5C($sp)
/* 2328 */ lw     $gp, 0x28($sp)
/* 232C */ or     $v0, $zero, $zero
.L2330:
/* 2330 */ lw     $ra, 0x2C($sp)
/* 2334 */ ldc1   $f20, 0x18($sp)
/* 2338 */ lw     $s0, 0x20($sp)
/* 233C */ lw     $s1, 0x24($sp)
/* 2340 */ jr     $ra
/* 2344 */ addiu  $sp, $sp, 0x50

# walks to the start of a way and along it; true at the end
glabel CFGuardian_walkRoute
/* 2348 */ lui    $gp, 0x0
/* 234C */ ori    $gp, $gp, 0x0
/* 2350 */ nop
/* 2354 */ addiu  $sp, $sp, -0x60
/* 2358 */ sw     $s0, 0x1C($sp)
/* 235C */ or     $s0, $a0, $zero
/* 2360 */ sw     $ra, 0x24($sp)
/* 2364 */ sw     $gp, 0x20($sp)
/* 2368 */ sw     $a1, 0x64($sp)
/* 236C */ sw     $a2, 0x68($sp)
/* 2370 */ sw     $a3, 0x6C($sp)
/* 2374 */ mtc1   $zero, $f4
/* 2378 */ sw     $zero, 0x54($sp)
/* 237C */ addiu  $at, $zero, -0x1
/* 2380 */ swc1   $f4, 0x50($sp)
/* 2384 */ lw     $v0, 0xDC($s0)
/* 2388 */ bne    $v0, $at, .L2398
/* 238C */ nop
/* 2390 */ b      .L2598
/* 2394 */ addiu  $v0, $zero, 0x1
.L2398:
/* 2398 */ bnez   $v0, .L243C
/* 239C */ or     $a0, $s0, $zero
/* 23A0 */ lw     $t9, GOT_text($gp)
/* 23A4 */ lbu    $a1, 0x6F($sp)
/* 23A8 */ or     $a2, $zero, $zero
/* 23AC */ addiu  $t9, $t9, %lo(CFGuardian_findRoutePoint)
/* 23B0 */ addiu  $a3, $zero, 0x2
/* 23B4 */ jalr   $t9
/* 23B8 */ sw     $a1, 0x30($sp)
/* 23BC */ lw     $gp, 0x20($sp)
/* 23C0 */ or     $a0, $v0, $zero
/* 23C4 */ addiu  $a1, $sp, 0x38
/* 23C8 */ lw     $t9, GOT_text($gp)
/* 23CC */ addiu  $t9, $t9, %lo(CFGuardian_poseFromPoint)
/* 23D0 */ jalr   $t9
/* 23D4 */ nop
/* 23D8 */ lw     $gp, 0x20($sp)
/* 23DC */ or     $a0, $s0, $zero
/* 23E0 */ addiu  $a1, $sp, 0x38
/* 23E4 */ lw     $t9, GOT_text($gp)
/* 23E8 */ lw     $a2, 0x68($sp)
/* 23EC */ lw     $a3, 0x70($sp)
/* 23F0 */ addiu  $t9, $t9, %lo(CFGuardian_moveTo)
/* 23F4 */ jalr   $t9
/* 23F8 */ nop
/* 23FC */ beqz   $v0, .L24A4
/* 2400 */ lw     $gp, 0x20($sp)
/* 2404 */ lw     $t9, GOT_text($gp)
/* 2408 */ lui    $at, 0x4348
/* 240C */ mtc1   $at, $f6
/* 2410 */ addiu  $t9, $t9, %lo(CFGuardian_startRoute)
/* 2414 */ or     $a0, $s0, $zero
/* 2418 */ lw     $a1, 0x64($sp)
/* 241C */ addiu  $a2, $zero, 0x2
/* 2420 */ lw     $a3, 0x30($sp)
/* 2424 */ jalr   $t9
/* 2428 */ swc1   $f6, 0x10($sp)
/* 242C */ lw     $gp, 0x20($sp)
/* 2430 */ addiu  $t6, $zero, 0x1
/* 2434 */ b      .L24A4
/* 2438 */ sw     $t6, 0xDC($s0)
.L243C:
/* 243C */ lw     $t9, GOT_text($gp)
/* 2440 */ or     $a0, $s0, $zero
/* 2444 */ lw     $a1, 0x64($sp)
/* 2448 */ addiu  $t9, $t9, %lo(CFGuardian_advanceRoute)
/* 244C */ jalr   $t9
/* 2450 */ lw     $a2, 0x68($sp)
/* 2454 */ lw     $gp, 0x20($sp)
/* 2458 */ beqz   $v0, .L2468
/* 245C */ sw     $v0, 0x54($sp)
/* 2460 */ addiu  $t7, $zero, -0x1
/* 2464 */ sw     $t7, 0xDC($s0)
.L2468:
/* 2468 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 246C */ lw     $a1, 0xC($s0)
/* 2470 */ lw     $a2, 0x10($s0)
/* 2474 */ lw     $a3, 0x14($s0)
/* 2478 */ addiu  $t8, $sp, 0x50
/* 247C */ sw     $t8, 0x10($sp)
/* 2480 */ sw     $zero, 0x14($sp)
/* 2484 */ jalr   $t9
/* 2488 */ or     $a0, $s0, $zero
/* 248C */ bnez   $v0, .L24A4
/* 2490 */ lw     $gp, 0x20($sp)
/* 2494 */ lwc1   $f8, 0x10($s0)
/* 2498 */ lwc1   $f10, 0x50($sp)
/* 249C */ sub.s  $f16, $f8, $f10
/* 24A0 */ swc1   $f16, 0x10($s0)
.L24A4:
/* 24A4 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 24A8 */ or     $a0, $s0, $zero
/* 24AC */ lw     $a1, 0x68($sp)
/* 24B0 */ jalr   $t9
/* 24B4 */ lw     $a2, 0x70($sp)
/* 24B8 */ lwc1   $f2, 0x80($s0)
/* 24BC */ lwc1   $f0, 0xC($s0)
/* 24C0 */ lw     $gp, 0x20($sp)
/* 24C4 */ c.eq.s $f2, $f0
/* 24C8 */ nop
/* 24CC */ bc1f   .L24EC
/* 24D0 */ nop
/* 24D4 */ lwc1   $f18, 0x88($s0)
/* 24D8 */ lwc1   $f4, 0x14($s0)
/* 24DC */ c.eq.s $f18, $f4
/* 24E0 */ nop
/* 24E4 */ bc1tl  .L256C
/* 24E8 */ lh     $t1, 0xA0($s0)
.L24EC:
/* 24EC */ lw     $t9, GOT_arctan2f($gp)
/* 24F0 */ lwc1   $f6, 0x14($s0)
/* 24F4 */ lwc1   $f8, 0x88($s0)
/* 24F8 */ sub.s  $f12, $f0, $f2
/* 24FC */ jalr   $t9
/* 2500 */ sub.s  $f14, $f6, $f8
/* 2504 */ lh     $a0, 0x0($s0)
/* 2508 */ ori    $at, $zero, 0x8000
/* 250C */ addu   $t1, $v0, $at
/* 2510 */ subu   $v1, $t1, $a0
/* 2514 */ sll    $t3, $v1, 16
/* 2518 */ sra    $t4, $t3, 16
/* 251C */ ori    $at, $zero, 0x8001
/* 2520 */ slt    $at, $t4, $at
/* 2524 */ lw     $gp, 0x20($sp)
/* 2528 */ bnez   $at, .L2544
/* 252C */ or     $v1, $t4, $zero
/* 2530 */ lui    $at, 0xFFFF
/* 2534 */ ori    $at, $at, 0x1
/* 2538 */ addu   $v1, $t4, $at
/* 253C */ sll    $t5, $v1, 16
/* 2540 */ sra    $v1, $t5, 16
.L2544:
/* 2544 */ slti   $at, $v1, -0x8000
/* 2548 */ beqz   $at, .L255C
/* 254C */ ori    $at, $zero, 0xFFFF
/* 2550 */ addu   $v1, $v1, $at
/* 2554 */ sll    $t7, $v1, 16
/* 2558 */ sra    $v1, $t7, 16
.L255C:
/* 255C */ sra    $t9, $v1, 3
/* 2560 */ addu   $t0, $a0, $t9
/* 2564 */ sh     $t0, 0x0($s0)
/* 2568 */ lh     $t1, 0xA0($s0)
.L256C:
/* 256C */ addiu  $at, $zero, 0x1A
/* 2570 */ or     $a0, $s0, $zero
/* 2574 */ beql   $t1, $at, .L2598
/* 2578 */ lw     $v0, 0x54($sp)
/* 257C */ lw     $t9, GOT_objSetAnim($gp)
/* 2580 */ addiu  $a1, $zero, 0x1A
/* 2584 */ addiu  $a2, $zero, 0x0
/* 2588 */ jalr   $t9
/* 258C */ or     $a3, $zero, $zero
/* 2590 */ lw     $gp, 0x20($sp)
/* 2594 */ lw     $v0, 0x54($sp)
.L2598:
/* 2598 */ lw     $ra, 0x24($sp)
/* 259C */ lw     $s0, 0x1C($sp)
/* 25A0 */ addiu  $sp, $sp, 0x60
/* 25A4 */ jr     $ra
/* 25A8 */ nop

# starts moving along a way
glabel CFGuardian_startRoute
/* 25AC */ lui    $gp, 0x0
/* 25B0 */ ori    $gp, $gp, 0x0
/* 25B4 */ nop
/* 25B8 */ addiu  $sp, $sp, -0x30
/* 25BC */ sw     $ra, 0x24($sp)
/* 25C0 */ sw     $gp, 0x20($sp)
/* 25C4 */ sw     $a0, 0x30($sp)
/* 25C8 */ sw     $a1, 0x34($sp)
/* 25CC */ sw     $a3, 0x3C($sp)
/* 25D0 */ addiu  $at, $zero, 0x1
/* 25D4 */ bne    $a2, $at, .L25E8
/* 25D8 */ addiu  $t6, $zero, 0x19
/* 25DC */ sw     $zero, 0x28($sp)
/* 25E0 */ b      .L25F4
/* 25E4 */ sw     $zero, 0x2C($sp)
.L25E8:
/* 25E8 */ addiu  $t7, $zero, 0x15
/* 25EC */ sw     $t6, 0x28($sp)
/* 25F0 */ sw     $t7, 0x2C($sp)
.L25F4:
/* 25F4 */ lw     $t9, GOT_gDLL_curves($gp)
/* 25F8 */ lw     $t8, 0x3C($sp)
/* 25FC */ lw     $a0, 0x34($sp)
/* 2600 */ lw     $t9, 0x0($t9)
/* 2604 */ sw     $t8, 0x10($sp)
/* 2608 */ lw     $a1, 0x30($sp)
/* 260C */ lw     $t0, 0x0($t9)
/* 2610 */ lw     $a2, 0x40($sp)
/* 2614 */ addiu  $a3, $sp, 0x28
/* 2618 */ lw     $t9, 0x8C($t0)  # gDLL_curves[34]
/* 261C */ jalr   $t9
/* 2620 */ nop
/* 2624 */ lw     $gp, 0x20($sp)
/* 2628 */ lw     $ra, 0x24($sp)
/* 262C */ addiu  $sp, $sp, 0x30
/* 2630 */ jr     $ra
/* 2634 */ nop

# one step along the way; true at the end
glabel CFGuardian_advanceRoute
/* 2638 */ lui    $gp, 0x0
/* 263C */ ori    $gp, $gp, 0x0
/* 2640 */ nop
/* 2644 */ addiu  $sp, $sp, -0x28
/* 2648 */ mtc1   $a2, $f12
/* 264C */ or     $a2, $a1, $zero
/* 2650 */ sw     $ra, 0x1C($sp)
/* 2654 */ sw     $gp, 0x18($sp)
/* 2658 */ sw     $a0, 0x28($sp)
/* 265C */ sw     $a1, 0x2C($sp)
/* 2660 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 2664 */ mfc1   $a1, $f12
/* 2668 */ or     $a0, $a2, $zero
/* 266C */ sw     $zero, 0x24($sp)
/* 2670 */ jalr   $t9
/* 2674 */ sw     $a2, 0x2C($sp)
/* 2678 */ lw     $gp, 0x18($sp)
/* 267C */ lw     $v1, 0x24($sp)
/* 2680 */ lw     $a1, 0x28($sp)
/* 2684 */ bnez   $v0, .L2698
/* 2688 */ lw     $a2, 0x2C($sp)
/* 268C */ lw     $t6, 0x10($a2)
/* 2690 */ beql   $t6, $zero, .L26CC
/* 2694 */ lwc1   $f4, 0x68($a2)
.L2698:
/* 2698 */ lw     $t7, GOT_gDLL_curves($gp)
/* 269C */ sw     $a2, 0x2C($sp)
/* 26A0 */ or     $a0, $a2, $zero
/* 26A4 */ lw     $t7, 0x0($t7)
/* 26A8 */ lw     $t8, 0x0($t7)
/* 26AC */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 26B0 */ jalr   $t9
/* 26B4 */ nop
/* 26B8 */ lw     $gp, 0x18($sp)
/* 26BC */ lw     $a1, 0x28($sp)
/* 26C0 */ lw     $a2, 0x2C($sp)
/* 26C4 */ or     $v1, $v0, $zero
/* 26C8 */ lwc1   $f4, 0x68($a2)
.L26CC:
/* 26CC */ or     $v0, $v1, $zero
/* 26D0 */ swc1   $f4, 0xC($a1)
/* 26D4 */ lwc1   $f6, 0x6C($a2)
/* 26D8 */ swc1   $f6, 0x10($a1)
/* 26DC */ lwc1   $f8, 0x70($a2)
/* 26E0 */ swc1   $f8, 0x14($a1)
/* 26E4 */ lw     $ra, 0x1C($sp)
/* 26E8 */ jr     $ra
/* 26EC */ addiu  $sp, $sp, 0x28

# does nothing
glabel CFGuardian_empty26F0
/* 26F0 */ jr     $ra
/* 26F4 */ nop

# does nothing
glabel CFGuardian_empty26F8
/* 26F8 */ jr     $ra
/* 26FC */ nop

# value from a table of threes by key and column, or -1
glabel CFGuardian_lookUp
/* 2700 */ blez   $a2, .L2740
/* 2704 */ or     $v1, $zero, $zero
/* 2708 */ lw     $t6, 0x0($a0)
/* 270C */ addiu  $v0, $zero, 0xC
/* 2710 */ beq    $a1, $t6, .L2740
/* 2714 */ nop
/* 2718 */ addiu  $v1, $v1, 0x1
.L271C:
/* 271C */ slt    $at, $v1, $a2
/* 2720 */ beqz   $at, .L2740
/* 2724 */ nop
/* 2728 */ multu  $v1, $v0
/* 272C */ mflo   $t7
/* 2730 */ addu   $t8, $a0, $t7
/* 2734 */ lw     $t9, 0x0($t8)
/* 2738 */ bnel   $a1, $t9, .L271C
/* 273C */ addiu  $v1, $v1, 0x1
.L2740:
/* 2740 */ beq    $v1, $a2, .L2768
/* 2744 */ addiu  $v0, $zero, -0x1
/* 2748 */ sll    $t0, $v1, 2
/* 274C */ subu   $t0, $t0, $v1
/* 2750 */ sll    $t0, $t0, 2
/* 2754 */ addu   $t1, $a0, $t0
/* 2758 */ sll    $t2, $a3, 2
/* 275C */ addu   $t3, $t1, $t2
/* 2760 */ jr     $ra
/* 2764 */ lw     $v0, 0x4($t3)
.L2768:
/* 2768 */ jr     $ra
/* 276C */ nop

# does nothing
glabel CFGuardian_empty2770
/* 2770 */ jr     $ra
/* 2774 */ nop

# is it not walking a way now?
# export 7
glabel CFGuardian_isIdle
/* 2778 */ lw     $v1, 0xB8($a0)
/* 277C */ lbu    $v0, 0x912($v1)
/* 2780 */ andi   $t6, $v0, 0x2
/* 2784 */ sltiu  $v0, $t6, 0x1
/* 2788 */ jr     $ra
/* 278C */ nop

# sounds for the events of the animation; returns the step number
glabel CFGuardian_playAnimSounds
/* 2790 */ lui    $gp, 0x0
/* 2794 */ ori    $gp, $gp, 0x0
/* 2798 */ nop
/* 279C */ addiu  $sp, $sp, -0x48
/* 27A0 */ sw     $s5, 0x3C($sp)
/* 27A4 */ sw     $s3, 0x34($sp)
/* 27A8 */ sw     $s0, 0x28($sp)
/* 27AC */ or     $s0, $a1, $zero
/* 27B0 */ or     $s3, $a2, $zero
/* 27B4 */ or     $s5, $a0, $zero
/* 27B8 */ sw     $ra, 0x44($sp)
/* 27BC */ sw     $gp, 0x40($sp)
/* 27C0 */ sw     $s4, 0x38($sp)
/* 27C4 */ sw     $s2, 0x30($sp)
/* 27C8 */ sw     $s1, 0x2C($sp)
/* 27CC */ lb     $v1, 0x1B($s0)
/* 27D0 */ or     $s2, $zero, $zero
/* 27D4 */ or     $s1, $s0, $zero
/* 27D8 */ blez   $v1, .L2924
/* 27DC */ nop
/* 27E0 */ lw     $s4, GOT_gDLL_amsfx($gp)
/* 27E4 */ lbu    $t6, 0x13($s1)
.L27E8:
/* 27E8 */ sltiu  $at, $t6, 0xA
/* 27EC */ beql   $at, $zero, .L2914
/* 27F0 */ addu   $v0, $v1, $s0
/* 27F4 */ lw     $at, GOT_ro($gp)
/* 27F8 */ sll    $t6, $t6, 2
/* 27FC */ addu   $at, $at, $t6
/* 2800 */ lw     $t6, %lo(jtbl_244)($at)
/* 2804 */ addu   $t6, $t6, $gp
/* 2808 */ jr     $t6
/* 280C */ nop
.L2810:
/* 2810 */ beqz   $s3, .L2850
/* 2814 */ nop
/* 2818 */ lhu    $a1, 0x0($s3)
/* 281C */ lw     $t7, 0x0($s4)
/* 2820 */ sw     $zero, 0x18($sp)
/* 2824 */ sw     $zero, 0x14($sp)
/* 2828 */ sw     $zero, 0x10($sp)
/* 282C */ lw     $t8, 0x0($t7)
/* 2830 */ or     $a0, $s5, $zero
/* 2834 */ addiu  $a2, $zero, 0x7F
/* 2838 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 283C */ or     $a3, $zero, $zero
/* 2840 */ jalr   $t9
/* 2844 */ nop
/* 2848 */ lw     $gp, 0x40($sp)
/* 284C */ lb     $v1, 0x1B($s0)
.L2850:
/* 2850 */ b      .L2914
/* 2854 */ addu   $v0, $v1, $s0
.L2858:
/* 2858 */ beqz   $s3, .L2898
/* 285C */ nop
/* 2860 */ lhu    $a1, 0x2($s3)
/* 2864 */ lw     $t0, 0x0($s4)
/* 2868 */ sw     $zero, 0x18($sp)
/* 286C */ sw     $zero, 0x14($sp)
/* 2870 */ sw     $zero, 0x10($sp)
/* 2874 */ lw     $t1, 0x0($t0)
/* 2878 */ or     $a0, $s5, $zero
/* 287C */ addiu  $a2, $zero, 0x7F
/* 2880 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 2884 */ or     $a3, $zero, $zero
/* 2888 */ jalr   $t9
/* 288C */ nop
/* 2890 */ lw     $gp, 0x40($sp)
/* 2894 */ lb     $v1, 0x1B($s0)
.L2898:
/* 2898 */ b      .L2914
/* 289C */ addu   $v0, $v1, $s0
.L28A0:
/* 28A0 */ addiu  $s2, $zero, 0x1
/* 28A4 */ b      .L2914
/* 28A8 */ addu   $v0, $v1, $s0
.L28AC:
/* 28AC */ addiu  $s2, $zero, 0x2
/* 28B0 */ b      .L2914
/* 28B4 */ addu   $v0, $v1, $s0
.L28B8:
/* 28B8 */ addiu  $s2, $zero, 0x3
/* 28BC */ b      .L2914
/* 28C0 */ addu   $v0, $v1, $s0
.L28C4:
/* 28C4 */ addiu  $s2, $zero, 0x4
/* 28C8 */ b      .L2914
/* 28CC */ addu   $v0, $v1, $s0
.L28D0:
/* 28D0 */ lw     $t2, 0x0($s4)
/* 28D4 */ sw     $zero, 0x10($sp)
/* 28D8 */ sw     $zero, 0x14($sp)
/* 28DC */ sw     $zero, 0x18($sp)
/* 28E0 */ lw     $t3, 0x0($t2)
/* 28E4 */ or     $a0, $s5, $zero
/* 28E8 */ addiu  $a1, $zero, 0x8EB
/* 28EC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 28F0 */ addiu  $a2, $zero, 0x7F
/* 28F4 */ or     $a3, $zero, $zero
/* 28F8 */ jalr   $t9
/* 28FC */ nop
/* 2900 */ lb     $v1, 0x1B($s0)
/* 2904 */ lw     $gp, 0x40($sp)
/* 2908 */ b      .L2914
/* 290C */ addu   $v0, $v1, $s0
.L2910:
/* 2910 */ addu   $v0, $v1, $s0
.L2914:
/* 2914 */ addiu  $s1, $s1, 0x1
/* 2918 */ sltu   $at, $s1, $v0
/* 291C */ bnel   $at, $zero, .L27E8
/* 2920 */ lbu    $t6, 0x13($s1)
.L2924:
/* 2924 */ beqz   $s2, .L2968
/* 2928 */ lw     $s4, GOT_gDLL_amsfx($gp)
/* 292C */ beql   $s3, $zero, .L296C
/* 2930 */ or     $v0, $s2, $zero
/* 2934 */ lhu    $a1, 0x4($s3)
/* 2938 */ lw     $t4, 0x0($s4)
/* 293C */ sw     $zero, 0x18($sp)
/* 2940 */ sw     $zero, 0x14($sp)
/* 2944 */ sw     $zero, 0x10($sp)
/* 2948 */ lw     $t5, 0x0($t4)
/* 294C */ or     $a0, $s5, $zero
/* 2950 */ addiu  $a2, $zero, 0x7F
/* 2954 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 2958 */ or     $a3, $zero, $zero
/* 295C */ jalr   $t9
/* 2960 */ nop
/* 2964 */ lw     $gp, 0x40($sp)
.L2968:
/* 2968 */ or     $v0, $s2, $zero
.L296C:
/* 296C */ lw     $ra, 0x44($sp)
/* 2970 */ lw     $s0, 0x28($sp)
/* 2974 */ lw     $s1, 0x2C($sp)
/* 2978 */ lw     $s2, 0x30($sp)
/* 297C */ lw     $s3, 0x34($sp)
/* 2980 */ lw     $s4, 0x38($sp)
/* 2984 */ lw     $s5, 0x3C($sp)
/* 2988 */ jr     $ra
/* 298C */ addiu  $sp, $sp, 0x48

dll_rodata
ro_0:
    .asciz " Initalise Guardian State %i "
    .balign 4
    .asciz " GUARDIAN POS : %f %f %f \n"
    .balign 4
    .asciz " FREEING GUARDIAN "
    .balign 4
ro_50:
    .asciz " TURN NECK "
    .balign 4
ro_5C:
    .asciz "Guardian "
    .balign 4
ro_68:
    .asciz " UpWind Lift "
    .balign 4
    .asciz " LANDING "
    .balign 4
    .asciz "Guardian Out of WindLIft Boyo !!! "
    .balign 4
ro_A8:
    .asciz " Xvel %f Zvel %f \n"
    .balign 4
    .asciz " Stand "
    .balign 4
    .asciz " Idle Tow "
    .balign 4
    .asciz " Stand "
    .balign 4
    .asciz " Idle Tow "
    .balign 4
    .word 0x47440000  # 50176f
    .asciz " Guardian In Elevatoe "
    .balign 4
    .asciz "Guardian Out of WindLIft "
    .balign 4
    .asciz " Set Anim "
    .balign 4
    .asciz " OVeride Set "
    .balign 4
    .asciz " animnum %i "
    .balign 4
    .asciz " Make Sound "
    .balign 4
    .asciz " Set State %i "
    .balign 4
    .asciz " Error Could not find node "
    .balign 4
    .asciz "Got Curve "
    .balign 4
    .asciz " PathId %i Loc id %i \n"
    .balign 4
    .asciz " Tangent 1 %f %f %f \n"
    .balign 4
    .asciz " Tangent 2 %f %f %f \n"
    .balign 4
    .asciz "t value %f "
    .balign 4
ro_1E4:
    .word 0x3BA3D70A  # 0.005f
jtbl_1E8:
    .gpword .L738
    .gpword .L75C
    .gpword .L7D4
    .gpword .L830
    .gpword .L8C8
    .gpword .L15A8
    .gpword .L92C
    .gpword .LE04
    .gpword .LE7C
    .gpword .L1104
    .gpword .L1390
    .gpword .L13EC
    .gpword .L1444
    .gpword .L14F8
    .gpword .L15A8
ro_224:
    .word 0x3DF5C28F  # 0.12f
ro_228:
    .word 0x3D23D70A  # 0.04f
ro_22C:
    .word 0xBA83126F  # -0.001f
ro_230:
    .word 0x3F4CCCCD  # 0.8f
ro_234:
    .word 0x3E99999A  # 0.3f
ro_238:
    .word 0x3F733333  # 0.95f
ro_23C:
    .word 0x3E99999A  # 0.3f
ro_240:
    .word 0xBA83126F  # -0.001f
jtbl_244:
    .gpword .L2810
    .gpword .L28A0
    .gpword .L28AC
    .gpword .L28B8
    .gpword .L28C4
    .gpword .L2910
    .gpword .L2910
    .gpword .L2858
    .gpword .L2910
    .gpword .L28D0
    .word 0x00000000

dll_data
data_0:
    .word 0x08DD08DE
    .word 0x08EA0000
data_8:
    .word 0x08DD1000
    .word 0x08DE1000
    .word 0x08DF1000
    .word 0x08E01000
    .word 0x08E11000
data_1C:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41B00000  # 22f
    .word 0x00000000
    .word 0x00000000
    .word 0x41C00000  # 24f
    .word 0x41C80000  # 25f
    .word 0x00000000
    .word 0x41F00000  # 30f
    .word 0xC1C80000  # -25f
data_4C:
    .word 0x00000000
    .word 0x41B80000  # 23f
    .word 0x41A00000  # 20f
    .word 0x41800000  # 16f
data_5C:
    .word 0x00000000
    .word 0x00000001
    .word 0xFFFFFFFF
    .word 0x00000001
    .word 0x00000004
    .word 0xFFFFFFFF
    .word 0x00000002
    .word 0x00000005
    .word 0xFFFFFFFF
    .word 0x00000003
    .word 0x00000002
    .word 0xFFFFFFFF
    .word 0x00000004
    .word 0x00000008
    .word 0x0000000C
    .word 0x00000005
    .word 0x00000006
    .word 0xFFFFFFFF
    .word 0x00000006
    .word 0x00000005
    .word 0xFFFFFFFF
    .word 0x00000007
    .word 0x00000007
    .word 0x00000006
    .word 0x00000008
    .word 0x00000007
    .word 0x00000006
    .word 0x00000009
    .word 0x00000009
    .word 0x00000006
    .word 0x0000000A
    .word 0x00000005
    .word 0xFFFFFFFF
    .word 0x0000000C
    .word 0x0000000B
    .word 0xFFFFFFFF
    .word 0x0000000D
    .word 0x0000000A
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000008
    .word 0x00000001
    .word 0x00000008
    .word 0x00000002
    .word 0x00000008
    .word 0x00000003
    .word 0x0000000A
    .word 0x00000004
    .word 0x0000000A
    .word 0x00000005
    .word 0x0000000A
    .word 0x00000006
    .word 0x0000000B
    .word 0x00000007
    .word 0x0000000B
    .word 0x00000008
    .word 0x0000000C
    .word 0x00000009
    .word 0x0000000C
    .word 0x0000000A
    .word 0xFFFFFFFF
    .word 0x0000000C
    .word 0xFFFFFFFF
    .word 0x0000000D
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x00000000
data_168:
    .word 0x00000000
    .word 0x00000012
    .word 0xFFFFFFFF
    .word 0x0000000E
    .word 0x0000000A
    .word 0x0000000C
data_180:
    .word 0x0000000D
data_184:
    .word 0x00000002
data_188:
    .word 0xFFFFFFFF
    .word 0x00000000
    .word 0x0000001A
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0x0000001A
    .word 0x0000000E
    .word 0x0000000E
    .word 0x0000001A
    .word 0x0000001A
    .word 0x00000000
    .word 0x00000000
    .word 0xFFFFFFFF
    .word 0x0000000A
    .word 0x0000000B
    .word 0x0000000C
    .word 0x0000000D
    .word 0x0000000E
    .word 0x00000005
data_1DC:
    .word 0x00010606
data_1E0:
    .word 0x0005000F
    .word 0x000F0000
    .word 0x00000000
data_1EC:
    .word 0x01010101
data_1F0:
    .word 0x00000007
    .word 0x00000008
    .word 0x00000007
    .word 0x00000008
data_200:
    .word 0x42340000  # 45f
    .word 0x42480000  # 50f
    .word 0x00000000
    .word 0x00000000
    .word 0x42480000  # 50f
    .word 0x41A00000  # 20f
    .word 0xC1A00000  # -20f
    .word 0x42480000  # 50f
    .word 0x00000000
    .word 0x00000000
    .word 0x42480000  # 50f
    .word 0xC1A00000  # -20f
    .word 0x41900000  # 18f
    .word 0x42480000  # 50f
    .word 0x41900000  # 18f
    .word 0xC1900000  # -18f
    .word 0x42480000  # 50f
    .word 0xC1900000  # -18f
data_248:
    .word 0xFF000000
    .word 0xFF000000
    .word 0xFFFFFF00
    .word 0x00FFFFFF
    .word 0xFFFF0000
data_25C:
    .word 0xFF000000
    .word 0xFF000000
    .word 0xFFFFFF00
    .word 0x00FFFFFF
    .word 0xFFFF0000
