# DLL 240 (id 0x801F): Skeetla (objects: Skeetla)
# text 0x3000, rodata 0x90, data 0x90, bss 0x30
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   Skeetla_ctor
dll_dtor   Skeetla_dtor
dll_export Skeetla_setup  # 0
dll_export Skeetla_control  # 1
dll_export Skeetla_update  # 2
dll_export Skeetla_print  # 3
dll_export Skeetla_free  # 4
dll_export Skeetla_getModelFlags  # 5
dll_export Skeetla_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_objfsa, 0x10
got_import gDLL_baddiecontrol, 0x14
got_import bzero, 0x18
got_import objSetAnim, 0x1C
got_import objHitsOff, 0x20
got_import objGetPlayer, 0x24
got_import objFindNearestById, 0x28
got_import gDLL_animseq, 0x2C
got_import objAddContactCallback, 0x30
got_import D_8008C958, 0x34
got_import objAdvanceAnim, 0x38
got_import sqrtf, 0x3C
got_import gDLL_partfx, 0x40
got_import hitLinesMove, 0x44
got_import mathRnd, 0x48
got_import vec3fNormalise, 0x4C
got_import vec3fCross, 0x50
got_import mtxfFromScale, 0x54
got_import mtxfMulAffine, 0x58
got_import D_80092A70, 0x5C
got_import D_80092A74, 0x60
got_import objSetNextMatrix, 0x64
got_import objDrawModel, 0x68
got_import objFreeObjectType, 0x6C
got_import objFreeObject, 0x70
got_import geomBoxOfSpheres, 0x74
got_import hitTrackCollect, 0x78
got_import hitTrackMoveSpheres, 0x7C
got_import objMove, 0x80
got_import arctan2Table, 0x84
got_import objHitsOn, 0x88
got_import sinTable, 0x8C
got_import cosTable, 0x90
got_import objSetAttack, 0x94
got_import hitAddExtraObject, 0x98
got_import gDLL_objcollide, 0x9C
got_import D_8008C950, 0xA0
got_import bitTableGet, 0xA4
got_import objSendMessageToAll, 0xA8
got_import bitTableSet, 0xAC
dll_gp_relocs
    .word Skeetla_initStates
    .word Skeetla_ctor
    .word Skeetla_contactCallback
    .word Skeetla_setup
    .word Skeetla_control
    .word Skeetla_makeWallMatrix
    .word Skeetla_print
    .word Skeetla_free
    .word Skeetla_planeFromPoints
    .word Skeetla_steerTo
    .word Skeetla_attachToSurface
    .word Skeetla_crawlOnTrack
    .word Skeetla_crawlInBox
    .word Skeetla_fall
    .word Skeetla_move
    .word Skeetla_stateCrawl
    .word Skeetla_stateChase
    .word Skeetla_stateBounceOff
    .word Skeetla_stateDying
    .word Skeetla_stateDead
dll_data_relocs
dll_got_end

dll_text

# same code as WG_PollenCannon_initStates
glabel Skeetla_initStates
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
/* 0028 */ lw     $t1, GOT_text($gp)
/* 002C */ lw     $at, GOT_bss($gp)
/* 0030 */ addiu  $t6, $t6, %lo(Skeetla_stateCrawl)
/* 0034 */ addiu  $t7, $t7, %lo(Skeetla_stateChase)
/* 0038 */ addiu  $t8, $t8, %lo(Skeetla_stateBounceOff)
/* 003C */ addiu  $t9, $t9, %lo(Skeetla_stateDying)
/* 0040 */ addiu  $t0, $t0, %lo(Skeetla_stateDead)
/* 0044 */ sw     $t6, 0x0($v0)
/* 0048 */ sw     $t7, 0x4($v0)
/* 004C */ sw     $t8, 0x8($v0)
/* 0050 */ sw     $t9, 0xC($v0)
/* 0054 */ sw     $t0, 0x10($v0)
/* 0058 */ addiu  $t1, $t1, %lo(Skeetla_logicIdle)
/* 005C */ sw     $t1, %lo(bss_14)($at)
/* 0060 */ jr     $ra
/* 0064 */ nop

glabel Skeetla_ctor
/* 0068 */ lui    $gp, 0x0
/* 006C */ ori    $gp, $gp, 0x0
/* 0070 */ nop
/* 0074 */ addiu  $sp, $sp, -0x20
/* 0078 */ sw     $ra, 0x1C($sp)
/* 007C */ sw     $gp, 0x18($sp)
/* 0080 */ sw     $a0, 0x20($sp)
/* 0084 */ lw     $t9, GOT_text($gp)
/* 0088 */ addiu  $t9, $t9, %lo(Skeetla_initStates)
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x18($sp)
/* 0098 */ lw     $ra, 0x1C($sp)
/* 009C */ addiu  $sp, $sp, 0x20
/* 00A0 */ jr     $ra
/* 00A4 */ nop

glabel Skeetla_dtor
/* 00A8 */ sw     $a0, 0x0($sp)
/* 00AC */ jr     $ra
/* 00B0 */ nop

# contact callback with the player: switches to state 2 (bounce back)
glabel Skeetla_contactCallback
/* 00B4 */ lui    $gp, 0x0
/* 00B8 */ ori    $gp, $gp, 0x0
/* 00BC */ nop
/* 00C0 */ addiu  $sp, $sp, -0x20
/* 00C4 */ sw     $ra, 0x1C($sp)
/* 00C8 */ sw     $gp, 0x18($sp)
/* 00CC */ sw     $a1, 0x24($sp)
/* 00D0 */ lw     $t6, GOT_gDLL_objfsa($gp)
/* 00D4 */ lw     $a1, 0xB8($a0)
/* 00D8 */ addiu  $a2, $zero, 0x2
/* 00DC */ lw     $t6, 0x0($t6)
/* 00E0 */ lw     $t7, 0x0($t6)
/* 00E4 */ lw     $t9, 0x14($t7)  # gDLL_objfsa[4]
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lw     $gp, 0x18($sp)
/* 00F4 */ lw     $ra, 0x1C($sp)
/* 00F8 */ addiu  $sp, $sp, 0x20
/* 00FC */ jr     $ra
/* 0100 */ nop

# export 0
glabel Skeetla_setup
/* 0104 */ lui    $gp, 0x0
/* 0108 */ ori    $gp, $gp, 0x0
/* 010C */ nop
/* 0110 */ addiu  $sp, $sp, -0x38
/* 0114 */ sw     $s2, 0x2C($sp)
/* 0118 */ or     $s2, $a0, $zero
/* 011C */ sw     $ra, 0x34($sp)
/* 0120 */ sw     $gp, 0x30($sp)
/* 0124 */ sw     $s1, 0x28($sp)
/* 0128 */ sw     $s0, 0x24($sp)
/* 012C */ sw     $a1, 0x3C($sp)
/* 0130 */ lw     $s1, 0xB8($s2)
/* 0134 */ beqz   $a2, .L140
/* 0138 */ addiu  $v0, $zero, 0x6
/* 013C */ addiu  $v0, $zero, 0x7
.L140:
/* 0140 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 0144 */ lui    $at, 0x41A0
/* 0148 */ mtc1   $at, $f4
/* 014C */ lw     $t8, 0x0($t8)
/* 0150 */ addiu  $t6, $zero, 0x1
/* 0154 */ addiu  $t7, $zero, 0x108
/* 0158 */ sw     $t7, 0x14($sp)
/* 015C */ sw     $t6, 0x10($sp)
/* 0160 */ sw     $v0, 0x18($sp)
/* 0164 */ swc1   $f4, 0x1C($sp)
/* 0168 */ lw     $t9, 0x0($t8)
/* 016C */ or     $a0, $s2, $zero
/* 0170 */ lw     $a1, 0x3C($sp)
/* 0174 */ lw     $t9, 0x58($t9)  # gDLL_baddiecontrol[21]
/* 0178 */ or     $a2, $s1, $zero
/* 017C */ addiu  $a3, $zero, 0x5
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x30($sp)
/* 018C */ sw     $zero, 0xBC($s2)
/* 0190 */ lw     $s0, 0x3F4($s1)
/* 0194 */ lw     $t9, GOT_bzero($gp)
/* 0198 */ addiu  $a1, $zero, 0x94
/* 019C */ or     $a0, $s0, $zero
/* 01A0 */ jalr   $t9
/* 01A4 */ nop
/* 01A8 */ lw     $gp, 0x30($sp)
/* 01AC */ lbu    $t1, 0x92($s0)
/* 01B0 */ mtc1   $zero, $f0
/* 01B4 */ lui    $at, 0x3F80
/* 01B8 */ mtc1   $at, $f2
/* 01BC */ andi   $t2, $t1, 0xFF0F
/* 01C0 */ addiu  $t0, $zero, 0x5
/* 01C4 */ ori    $t3, $t2, 0x30
/* 01C8 */ sb     $t0, 0x90($s0)
/* 01CC */ sb     $t3, 0x92($s0)
/* 01D0 */ swc1   $f0, 0x7C($s0)
/* 01D4 */ swc1   $f0, 0x84($s0)
/* 01D8 */ swc1   $f2, 0x80($s0)
/* 01DC */ lwc1   $f6, 0x10($s2)
/* 01E0 */ mfc1   $a2, $f0
/* 01E4 */ or     $a0, $s2, $zero
/* 01E8 */ neg.s  $f8, $f6
/* 01EC */ or     $a1, $zero, $zero
/* 01F0 */ swc1   $f8, 0x88($s0)
/* 01F4 */ lwc1   $f10, 0xC($s2)
/* 01F8 */ or     $a3, $zero, $zero
/* 01FC */ swc1   $f10, 0x70($s0)
/* 0200 */ lwc1   $f16, 0x10($s2)
/* 0204 */ swc1   $f16, 0x74($s0)
/* 0208 */ lwc1   $f18, 0x14($s2)
/* 020C */ swc1   $f18, 0x78($s0)
/* 0210 */ lw     $t9, GOT_objSetAnim($gp)
/* 0214 */ jalr   $t9
/* 0218 */ nop
/* 021C */ lw     $t4, 0x3C($sp)
/* 0220 */ lw     $gp, 0x30($sp)
/* 0224 */ addiu  $t6, $zero, 0x1
/* 0228 */ lbu    $t5, 0x2B($t4)
/* 022C */ bnel   $t5, $zero, .L240
/* 0230 */ sh     $t6, 0x26C($s1)
/* 0234 */ b      .L240
/* 0238 */ sh     $zero, 0x26C($s1)
/* 023C */ sh     $t6, 0x26C($s1)
.L240:
/* 0240 */ sh     $zero, 0x268($s1)
/* 0244 */ sh     $zero, 0x3B6($s1)
/* 0248 */ sb     $zero, 0x3B4($s1)
/* 024C */ sb     $zero, 0x25B($s1)
/* 0250 */ lw     $t9, GOT_objHitsOff($gp)
/* 0254 */ or     $a0, $s2, $zero
/* 0258 */ jalr   $t9
/* 025C */ nop
/* 0260 */ lui    $at, 0x3F80
/* 0264 */ mtc1   $at, $f2
/* 0268 */ lw     $gp, 0x30($sp)
/* 026C */ swc1   $f2, 0x4($s0)
/* 0270 */ swc1   $f2, 0x18($s0)
/* 0274 */ swc1   $f2, 0x2C($s0)
/* 0278 */ swc1   $f2, 0x40($s0)
/* 027C */ lw     $ra, 0x34($sp)
/* 0280 */ lw     $s0, 0x24($sp)
/* 0284 */ lw     $s1, 0x28($sp)
/* 0288 */ lw     $s2, 0x2C($sp)
/* 028C */ jr     $ra
/* 0290 */ addiu  $sp, $sp, 0x38

# export 1
glabel Skeetla_control
/* 0294 */ lui    $gp, 0x0
/* 0298 */ ori    $gp, $gp, 0x0
/* 029C */ nop
/* 02A0 */ addiu  $sp, $sp, -0xD8
/* 02A4 */ sw     $s0, 0x2C($sp)
/* 02A8 */ or     $s0, $a0, $zero
/* 02AC */ sw     $ra, 0x3C($sp)
/* 02B0 */ sw     $gp, 0x38($sp)
/* 02B4 */ sw     $s2, 0x34($sp)
/* 02B8 */ sw     $s1, 0x30($sp)
/* 02BC */ lw     $t7, GOT_data($gp)
/* 02C0 */ addiu  $t6, $sp, 0xD0
/* 02C4 */ addiu  $t7, $t7, %lo(data_84)
/* 02C8 */ lw     $at, 0x0($t7)
/* 02CC */ lw     $t2, 0x4($t7)
/* 02D0 */ sw     $at, 0x0($t6)
/* 02D4 */ sw     $t2, 0x4($t6)
/* 02D8 */ lw     $s1, 0xB8($s0)
/* 02DC */ lw     $t9, GOT_objGetPlayer($gp)
/* 02E0 */ lw     $v1, 0x4C($s0)
/* 02E4 */ lw     $s2, 0x3F4($s1)
/* 02E8 */ jalr   $t9
/* 02EC */ sw     $v1, 0xCC($sp)
/* 02F0 */ lw     $gp, 0x38($sp)
/* 02F4 */ sw     $v0, 0xBC($sp)
/* 02F8 */ lw     $v1, 0xCC($sp)
/* 02FC */ lw     $at, GOT_ro($gp)
/* 0300 */ lwc1   $f4, %lo(ro_0)($at)
/* 0304 */ swc1   $f4, 0xB8($sp)
/* 0308 */ lw     $t3, 0x0($s2)
/* 030C */ bnel   $t3, $zero, .L3A8
/* 0310 */ lw     $t2, 0xDC($s0)
/* 0314 */ lhu    $t5, 0x92($s2)
/* 0318 */ addiu  $t4, $zero, 0x6
/* 031C */ sb     $t4, 0x90($s2)
/* 0320 */ srl    $t9, $t5, 12
/* 0324 */ beqz   $t9, .L3A4
/* 0328 */ or     $a0, $s0, $zero
/* 032C */ lw     $t9, GOT_objFindNearestById($gp)
/* 0330 */ addiu  $a1, $zero, 0x4AD
/* 0334 */ addiu  $a2, $sp, 0xB8
/* 0338 */ jalr   $t9
/* 033C */ sw     $v1, 0xCC($sp)
/* 0340 */ lw     $gp, 0x38($sp)
/* 0344 */ lw     $v1, 0xCC($sp)
/* 0348 */ beqz   $v0, .L384
/* 034C */ sw     $v0, 0x0($s2)
/* 0350 */ sw     $v1, 0xCC($sp)
/* 0354 */ lw     $t8, 0x68($v0)
/* 0358 */ or     $a0, $v0, $zero
/* 035C */ addiu  $a1, $s2, 0x48
/* 0360 */ lw     $t6, 0x0($t8)
/* 0364 */ addiu  $a2, $s2, 0x91
/* 0368 */ lw     $t9, 0x20($t6)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $gp, 0x38($sp)
/* 0378 */ lw     $v1, 0xCC($sp)
/* 037C */ addiu  $t7, $zero, 0x5
/* 0380 */ sb     $t7, 0x90($s2)
.L384:
/* 0384 */ lhu    $t2, 0x92($s2)
/* 0388 */ lbu    $t6, 0x92($s2)
/* 038C */ srl    $t3, $t2, 12
/* 0390 */ addiu  $t4, $t3, -0x1
/* 0394 */ sll    $t8, $t4, 4
/* 0398 */ andi   $t9, $t6, 0xFF0F
/* 039C */ or     $t7, $t8, $t9
/* 03A0 */ sb     $t7, 0x92($s2)
.L3A4:
/* 03A4 */ lw     $t2, 0xDC($s0)
.L3A8:
/* 03A8 */ bnel   $t2, $zero, .L95C
/* 03AC */ lw     $ra, 0x3C($sp)
/* 03B0 */ lw     $t3, 0xE0($s0)
/* 03B4 */ bnez   $t3, .L408
/* 03B8 */ nop
/* 03BC */ lwc1   $f6, 0x8($v1)
/* 03C0 */ lw     $t4, GOT_gDLL_animseq($gp)
/* 03C4 */ or     $a1, $s0, $zero
/* 03C8 */ swc1   $f6, 0xC($s0)
/* 03CC */ lwc1   $f8, 0xC($v1)
/* 03D0 */ addiu  $a2, $zero, -0x1
/* 03D4 */ swc1   $f8, 0x10($s0)
/* 03D8 */ lwc1   $f10, 0x10($v1)
/* 03DC */ swc1   $f10, 0x14($s0)
/* 03E0 */ lw     $t4, 0x0($t4)
/* 03E4 */ lb     $a0, 0x2E($v1)
/* 03E8 */ lw     $t5, 0x0($t4)
/* 03EC */ lw     $t9, 0x48($t5)  # gDLL_animseq[17]
/* 03F0 */ jalr   $t9
/* 03F4 */ nop
/* 03F8 */ lw     $gp, 0x38($sp)
/* 03FC */ addiu  $t6, $zero, 0x1
/* 0400 */ b      .L958
/* 0404 */ sw     $t6, 0xE0($s0)
.L408:
/* 0408 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 040C */ or     $a0, $s0, $zero
/* 0410 */ or     $a1, $s1, $zero
/* 0414 */ lw     $t8, 0x0($t8)
/* 0418 */ or     $a2, $zero, $zero
/* 041C */ lw     $t7, 0x0($t8)
/* 0420 */ lw     $t9, 0x30($t7)  # gDLL_baddiecontrol[11]
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ beqz   $v0, .L958
/* 0430 */ lw     $gp, 0x38($sp)
/* 0434 */ lw     $t2, 0x90($s2)
/* 0438 */ or     $a0, $s0, $zero
/* 043C */ sll    $t4, $t2, 22
/* 0440 */ bltz   $t4, .L470
/* 0444 */ nop
/* 0448 */ lw     $t9, GOT_objAddContactCallback($gp)
/* 044C */ lw     $a2, GOT_text($gp)
/* 0450 */ lw     $a1, 0xBC($sp)
/* 0454 */ jalr   $t9
/* 0458 */ addiu  $a2, $a2, %lo(Skeetla_contactCallback)
/* 045C */ beqz   $v0, .L470
/* 0460 */ lw     $gp, 0x38($sp)
/* 0464 */ lbu    $t6, 0x92($s2)
/* 0468 */ ori    $t8, $t6, 0x2
/* 046C */ sb     $t8, 0x92($s2)
.L470:
/* 0470 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0474 */ lw     $a2, GOT_D_8008C958($gp)
/* 0478 */ or     $a0, $s0, $zero
/* 047C */ lw     $a1, 0x44($s2)
/* 0480 */ or     $a3, $zero, $zero
/* 0484 */ jalr   $t9
/* 0488 */ lw     $a2, 0x0($a2)
/* 048C */ lh     $t7, 0x3B6($s1)
/* 0490 */ addiu  $at, $zero, 0x1
/* 0494 */ lw     $gp, 0x38($sp)
/* 0498 */ beql   $t7, $at, .L5B4
/* 049C */ lw     $v0, 0x2C8($s1)
/* 04A0 */ lhu    $t9, 0x3E2($s1)
/* 04A4 */ or     $a0, $s0, $zero
/* 04A8 */ or     $a1, $s1, $zero
/* 04AC */ mtc1   $t9, $f16
/* 04B0 */ lui    $at, 0x4F80
/* 04B4 */ bgez   $t9, .L4C8
/* 04B8 */ cvt.s.w $f16, $f16
/* 04BC */ mtc1   $at, $f18
/* 04C0 */ nop
/* 04C4 */ add.s  $f16, $f16, $f18
.L4C8:
/* 04C8 */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 04CC */ mfc1   $a2, $f16
/* 04D0 */ ori    $a3, $zero, 0x8000
/* 04D4 */ lw     $t2, 0x0($t2)
/* 04D8 */ lw     $t3, 0x0($t2)
/* 04DC */ lw     $t9, 0x48($t3)  # gDLL_baddiecontrol[17]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ beqz   $v0, .L558
/* 04EC */ lw     $gp, 0x38($sp)
/* 04F0 */ lh     $a3, 0x39E($s1)
/* 04F4 */ lw     $t6, GOT_gDLL_baddiecontrol($gp)
/* 04F8 */ addiu  $t4, $zero, 0x1
/* 04FC */ addiu  $t5, $zero, -0x1
/* 0500 */ lw     $t6, 0x0($t6)
/* 0504 */ sw     $t5, 0x20($sp)
/* 0508 */ sw     $t4, 0x18($sp)
/* 050C */ sw     $v0, 0xB4($sp)
/* 0510 */ sw     $zero, 0x1C($sp)
/* 0514 */ sw     $zero, 0x14($sp)
/* 0518 */ sw     $zero, 0x10($sp)
/* 051C */ lw     $t8, 0x0($t6)
/* 0520 */ or     $a0, $s0, $zero
/* 0524 */ or     $a1, $s1, $zero
/* 0528 */ lw     $t9, 0x28($t8)  # gDLL_baddiecontrol[9]
/* 052C */ addiu  $a2, $s1, 0x34C
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ lw     $v1, 0xB4($sp)
/* 053C */ lw     $gp, 0x38($sp)
/* 0540 */ addiu  $t7, $zero, 0x1
/* 0544 */ addiu  $t2, $zero, 0x2
/* 0548 */ sb     $zero, 0x33D($s1)
/* 054C */ sh     $t7, 0x3B6($s1)
/* 0550 */ sb     $t2, 0x3B4($s1)
/* 0554 */ sw     $v1, 0x2C8($s1)
.L558:
/* 0558 */ lw     $t3, 0x2C8($s1)
/* 055C */ beql   $t3, $zero, .L5B4
/* 0560 */ lw     $v0, 0x2C8($s1)
/* 0564 */ lh     $t4, 0x3B6($s1)
/* 0568 */ addiu  $at, $zero, 0x2
/* 056C */ bnel   $t4, $at, .L5B4
/* 0570 */ lw     $v0, 0x2C8($s1)
/* 0574 */ lhu    $t5, 0x3E2($s1)
/* 0578 */ lui    $at, 0x4F80
/* 057C */ addiu  $t6, $zero, 0x1
/* 0580 */ mtc1   $t5, $f4
/* 0584 */ bgez   $t5, .L598
/* 0588 */ cvt.s.w $f6, $f4
/* 058C */ mtc1   $at, $f8
/* 0590 */ nop
/* 0594 */ add.s  $f6, $f6, $f8
.L598:
/* 0598 */ lwc1   $f10, 0x2B8($s1)
/* 059C */ c.le.s $f10, $f6
/* 05A0 */ nop
/* 05A4 */ bc1fl  .L5B4
/* 05A8 */ lw     $v0, 0x2C8($s1)
/* 05AC */ sh     $t6, 0x3B6($s1)
/* 05B0 */ lw     $v0, 0x2C8($s1)
.L5B4:
/* 05B4 */ addiu  $t8, $s1, 0x34C
/* 05B8 */ sw     $t8, 0x44($sp)
/* 05BC */ beqz   $v0, .L62C
/* 05C0 */ nop
/* 05C4 */ lwc1   $f16, 0x18($v0)
/* 05C8 */ lwc1   $f18, 0x18($s0)
/* 05CC */ sub.s  $f4, $f16, $f18
/* 05D0 */ swc1   $f4, 0xA8($sp)
/* 05D4 */ lw     $t9, 0x2C8($s1)
/* 05D8 */ lwc1   $f6, 0x1C($s0)
/* 05DC */ lwc1   $f8, 0x1C($t9)
/* 05E0 */ lw     $t9, GOT_sqrtf($gp)
/* 05E4 */ sub.s  $f10, $f8, $f6
/* 05E8 */ lwc1   $f8, 0xA8($sp)
/* 05EC */ swc1   $f10, 0xAC($sp)
/* 05F0 */ lw     $t7, 0x2C8($s1)
/* 05F4 */ lwc1   $f18, 0x20($s0)
/* 05F8 */ mul.s  $f6, $f8, $f8
/* 05FC */ lwc1   $f16, 0x20($t7)
/* 0600 */ lwc1   $f10, 0xAC($sp)
/* 0604 */ sub.s  $f4, $f16, $f18
/* 0608 */ mul.s  $f16, $f10, $f10
/* 060C */ swc1   $f4, 0xB0($sp)
/* 0610 */ lwc1   $f4, 0xB0($sp)
/* 0614 */ mul.s  $f8, $f4, $f4
/* 0618 */ add.s  $f18, $f6, $f16
/* 061C */ jalr   $t9
/* 0620 */ add.s  $f12, $f8, $f18
/* 0624 */ lw     $gp, 0x38($sp)
/* 0628 */ swc1   $f0, 0x2B8($s1)
.L62C:
/* 062C */ lw     $t2, GOT_gDLL_baddiecontrol($gp)
/* 0630 */ lh     $a3, 0x39E($s1)
/* 0634 */ sw     $zero, 0x1C($sp)
/* 0638 */ lw     $t2, 0x0($t2)
/* 063C */ sw     $zero, 0x18($sp)
/* 0640 */ sw     $zero, 0x14($sp)
/* 0644 */ sw     $zero, 0x10($sp)
/* 0648 */ lw     $t3, 0x0($t2)
/* 064C */ or     $a0, $s0, $zero
/* 0650 */ or     $a1, $s1, $zero
/* 0654 */ lw     $t9, 0x54($t3)  # gDLL_baddiecontrol[20]
/* 0658 */ lw     $a2, 0x44($sp)
/* 065C */ jalr   $t9
/* 0660 */ nop
/* 0664 */ lb     $v1, 0x348($s1)
/* 0668 */ lw     $gp, 0x38($sp)
/* 066C */ addiu  $t6, $s1, 0x3A8
/* 0670 */ blez   $v1, .L824
/* 0674 */ nop
/* 0678 */ lh     $a3, 0x39E($s1)
/* 067C */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0680 */ lw     $t4, GOT_data($gp)
/* 0684 */ lw     $t5, GOT_data($gp)
/* 0688 */ lw     $t8, GOT_bss($gp)
/* 068C */ lw     $t7, 0x0($t7)
/* 0690 */ addiu  $t4, $t4, %lo(data_0)
/* 0694 */ addiu  $t5, $t5, %lo(data_68)
/* 0698 */ addiu  $t8, $t8, %lo(bss_18)
/* 069C */ sw     $t8, 0x20($sp)
/* 06A0 */ sw     $t5, 0x14($sp)
/* 06A4 */ sw     $t4, 0x10($sp)
/* 06A8 */ sw     $v1, 0xA0($sp)
/* 06AC */ sw     $t6, 0x1C($sp)
/* 06B0 */ sw     $zero, 0x18($sp)
/* 06B4 */ lw     $t2, 0x0($t7)
/* 06B8 */ or     $a0, $s0, $zero
/* 06BC */ or     $a1, $s1, $zero
/* 06C0 */ lw     $t9, 0x50($t2)  # gDLL_baddiecontrol[19]
/* 06C4 */ lw     $a2, 0x44($sp)
/* 06C8 */ jalr   $t9
/* 06CC */ nop
/* 06D0 */ lw     $v1, 0xA0($sp)
/* 06D4 */ lb     $t3, 0x348($s1)
/* 06D8 */ lw     $gp, 0x38($sp)
/* 06DC */ lw     $t4, 0xBC($sp)
/* 06E0 */ slt    $at, $t3, $v1
/* 06E4 */ beqz   $at, .L824
/* 06E8 */ nop
/* 06EC */ lw     $a0, 0xC8($t4)
/* 06F0 */ lw     $t5, 0x68($a0)
/* 06F4 */ lw     $t6, 0x0($t5)
/* 06F8 */ lw     $t9, 0x50($t6)
/* 06FC */ jalr   $t9
/* 0700 */ nop
/* 0704 */ slti   $at, $v0, 0x4
/* 0708 */ lw     $gp, 0x38($sp)
/* 070C */ bnez   $at, .L718
/* 0710 */ or     $v1, $v0, $zero
/* 0714 */ addiu  $v1, $zero, 0x3
.L718:
/* 0718 */ sll    $t8, $v1, 1
/* 071C */ addiu  $t7, $sp, 0xD0
/* 0720 */ addu   $t1, $t8, $t7
/* 0724 */ lh     $t2, 0x0($t1)
/* 0728 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 072C */ lw     $at, GOT_bss($gp)
/* 0730 */ mtc1   $t2, $f10
/* 0734 */ lw     $t4, 0x0($t4)
/* 0738 */ addiu  $t3, $zero, -0x1
/* 073C */ cvt.s.w $f6, $f10
/* 0740 */ sw     $t3, 0x10($sp)
/* 0744 */ sw     $t1, 0x44($sp)
/* 0748 */ sw     $zero, 0x14($sp)
/* 074C */ lw     $a2, GOT_bss($gp)
/* 0750 */ lui    $a3, 0x20
/* 0754 */ swc1   $f6, %lo(bss_20)($at)
/* 0758 */ lw     $t5, 0x0($t4)
/* 075C */ ori    $a3, $a3, 0x1
/* 0760 */ or     $a0, $s0, $zero
/* 0764 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0768 */ addiu  $a1, $zero, 0x323
/* 076C */ addiu  $a2, $a2, %lo(bss_18)
/* 0770 */ jalr   $t9
/* 0774 */ nop
/* 0778 */ lw     $gp, 0x38($sp)
/* 077C */ lwc1   $f4, 0xC($s0)
/* 0780 */ lw     $t1, 0x44($sp)
/* 0784 */ lw     $at, GOT_bss($gp)
/* 0788 */ addiu  $t0, $zero, 0x3
/* 078C */ lwc1   $f16, %lo(bss_24)($at)
/* 0790 */ sub.s  $f8, $f16, $f4
/* 0794 */ swc1   $f8, %lo(bss_24)($at)
/* 0798 */ lw     $at, GOT_bss($gp)
/* 079C */ lwc1   $f10, 0x10($s0)
/* 07A0 */ lwc1   $f18, %lo(bss_28)($at)
/* 07A4 */ sub.s  $f6, $f18, $f10
/* 07A8 */ swc1   $f6, %lo(bss_28)($at)
/* 07AC */ lw     $at, GOT_bss($gp)
/* 07B0 */ lwc1   $f4, 0x14($s0)
/* 07B4 */ lwc1   $f16, %lo(bss_2C)($at)
/* 07B8 */ sub.s  $f8, $f16, $f4
/* 07BC */ swc1   $f8, %lo(bss_2C)($at)
/* 07C0 */ lh     $t6, 0x0($t1)
/* 07C4 */ lw     $at, GOT_bss($gp)
/* 07C8 */ mtc1   $t6, $f18
/* 07CC */ nop
/* 07D0 */ cvt.s.w $f10, $f18
/* 07D4 */ swc1   $f10, %lo(bss_20)($at)
.L7D8:
/* 07D8 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 07DC */ addiu  $t8, $zero, -0x1
/* 07E0 */ sw     $t8, 0x10($sp)
/* 07E4 */ lw     $t7, 0x0($t7)
/* 07E8 */ sw     $zero, 0x14($sp)
/* 07EC */ sw     $t0, 0xA4($sp)
/* 07F0 */ lw     $t2, 0x0($t7)
/* 07F4 */ lw     $a2, GOT_bss($gp)
/* 07F8 */ or     $a0, $s0, $zero
/* 07FC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0800 */ addiu  $a1, $zero, 0x324
/* 0804 */ addiu  $a3, $zero, 0x2
/* 0808 */ jalr   $t9
/* 080C */ addiu  $a2, $a2, %lo(bss_18)
/* 0810 */ lw     $t0, 0xA4($sp)
/* 0814 */ lw     $gp, 0x38($sp)
/* 0818 */ or     $v1, $t0, $zero
/* 081C */ bnez   $t0, .L7D8
/* 0820 */ addiu  $t0, $t0, -0x1
.L824:
/* 0824 */ lw     $t3, GOT_gDLL_baddiecontrol($gp)
/* 0828 */ or     $a0, $s0, $zero
/* 082C */ or     $a1, $s1, $zero
/* 0830 */ lw     $t3, 0x0($t3)
/* 0834 */ addiu  $a2, $zero, 0x0
/* 0838 */ addiu  $a3, $zero, -0x1
/* 083C */ lw     $t4, 0x0($t3)
/* 0840 */ lw     $t9, 0x2C($t4)  # gDLL_baddiecontrol[10]
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ lw     $gp, 0x38($sp)
/* 0850 */ lw     $t5, 0xC0($s0)
/* 0854 */ or     $a0, $s0, $zero
/* 0858 */ lw     $t7, GOT_gDLL_objfsa($gp)
/* 085C */ lw     $t6, GOT_bss($gp)
/* 0860 */ lw     $t8, GOT_bss($gp)
/* 0864 */ sw     $t5, 0x3AC($s1)
/* 0868 */ sw     $zero, 0xC0($s0)
/* 086C */ lw     $t7, 0x0($t7)
/* 0870 */ lw     $at, GOT_D_8008C958($gp)
/* 0874 */ addiu  $t6, $t6, %lo(bss_0)
/* 0878 */ addiu  $t8, $t8, %lo(bss_14)
/* 087C */ sw     $t8, 0x14($sp)
/* 0880 */ sw     $t6, 0x10($sp)
/* 0884 */ lw     $t2, 0x0($t7)
/* 0888 */ lwc1   $f0, 0x0($at)
/* 088C */ or     $a1, $s1, $zero
/* 0890 */ lw     $t9, 0x8($t2)  # gDLL_objfsa[1]
/* 0894 */ mfc1   $a2, $f0
/* 0898 */ mfc1   $a3, $f0
/* 089C */ jalr   $t9
/* 08A0 */ nop
/* 08A4 */ lw     $t3, 0x3AC($s1)
/* 08A8 */ lw     $gp, 0x38($sp)
/* 08AC */ sw     $t3, 0xC0($s0)
/* 08B0 */ lbu    $t4, 0x92($s2)
/* 08B4 */ andi   $t5, $t4, 0x1
/* 08B8 */ bnel   $t5, $zero, .L95C
/* 08BC */ lw     $ra, 0x3C($sp)
/* 08C0 */ lbu    $t6, 0x90($s2)
/* 08C4 */ addiu  $at, $zero, 0x6
/* 08C8 */ addiu  $a0, $s0, 0x80
/* 08CC */ bne    $t6, $at, .L958
/* 08D0 */ addiu  $a1, $s0, 0xC
/* 08D4 */ addiu  $t9, $zero, 0xFF
/* 08D8 */ sw     $t9, 0x20($sp)
/* 08DC */ lw     $t9, GOT_hitLinesMove($gp)
/* 08E0 */ addiu  $t8, $sp, 0x4C
/* 08E4 */ addiu  $t7, $zero, -0x7C
/* 08E8 */ addiu  $t2, $zero, -0x1
/* 08EC */ sw     $t2, 0x1C($sp)
/* 08F0 */ sw     $t7, 0x18($sp)
/* 08F4 */ sw     $t8, 0x10($sp)
/* 08F8 */ lui    $a2, 0x40C0
/* 08FC */ or     $a3, $zero, $zero
/* 0900 */ sw     $s0, 0x14($sp)
/* 0904 */ jalr   $t9
/* 0908 */ sw     $zero, 0x24($sp)
/* 090C */ beqz   $v0, .L958
/* 0910 */ lw     $gp, 0x38($sp)
/* 0914 */ lb     $t3, 0x9C($sp)
/* 0918 */ addiu  $at, $zero, 0xD
/* 091C */ bnel   $t3, $at, .L95C
/* 0920 */ lw     $ra, 0x3C($sp)
/* 0924 */ lbu    $t5, 0x92($s2)
/* 0928 */ addiu  $a0, $zero, 0xA
/* 092C */ addiu  $a1, $zero, 0xF
/* 0930 */ ori    $t6, $t5, 0x1
/* 0934 */ sb     $t6, 0x92($s2)
/* 0938 */ lw     $t9, GOT_mathRnd($gp)
/* 093C */ jalr   $t9
/* 0940 */ nop
/* 0944 */ sll    $t8, $v0, 4
/* 0948 */ subu   $t8, $t8, $v0
/* 094C */ sll    $t8, $t8, 2
/* 0950 */ lw     $gp, 0x38($sp)
/* 0954 */ sh     $t8, 0x8E($s2)
.L958:
/* 0958 */ lw     $ra, 0x3C($sp)
.L95C:
/* 095C */ lw     $s0, 0x2C($sp)
/* 0960 */ lw     $s1, 0x30($sp)
/* 0964 */ lw     $s2, 0x34($sp)
/* 0968 */ jr     $ra
/* 096C */ addiu  $sp, $sp, 0xD8

# export 2
glabel Skeetla_update
/* 0970 */ sw     $a0, 0x0($sp)
/* 0974 */ jr     $ra
/* 0978 */ nop

# builds the rotation for drawing from its speed and the normal of the surface it sits on
glabel Skeetla_makeWallMatrix
/* 097C */ lui    $gp, 0x0
/* 0980 */ ori    $gp, $gp, 0x0
/* 0984 */ nop
/* 0988 */ addiu  $sp, $sp, -0x48
/* 098C */ sw     $s0, 0x14($sp)
/* 0990 */ or     $s0, $a0, $zero
/* 0994 */ sw     $ra, 0x1C($sp)
/* 0998 */ sw     $gp, 0x18($sp)
/* 099C */ sw     $a2, 0x50($sp)
/* 09A0 */ lwc1   $f4, 0x0($a1)
/* 09A4 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 09A8 */ addiu  $a0, $sp, 0x24
/* 09AC */ swc1   $f4, 0x24($sp)
/* 09B0 */ lwc1   $f6, 0x4($a1)
/* 09B4 */ swc1   $f6, 0x28($sp)
/* 09B8 */ lwc1   $f8, 0x8($a1)
/* 09BC */ jalr   $t9
/* 09C0 */ swc1   $f8, 0x2C($sp)
/* 09C4 */ lw     $gp, 0x18($sp)
/* 09C8 */ lw     $a0, 0x50($sp)
/* 09CC */ addiu  $a1, $sp, 0x24
/* 09D0 */ lw     $t9, GOT_vec3fCross($gp)
/* 09D4 */ addiu  $a2, $sp, 0x3C
/* 09D8 */ jalr   $t9
/* 09DC */ nop
/* 09E0 */ lw     $gp, 0x18($sp)
/* 09E4 */ addiu  $a0, $sp, 0x3C
/* 09E8 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 09EC */ jalr   $t9
/* 09F0 */ nop
/* 09F4 */ lw     $gp, 0x18($sp)
/* 09F8 */ addiu  $a0, $sp, 0x3C
/* 09FC */ addiu  $a1, $sp, 0x24
/* 0A00 */ lw     $t9, GOT_vec3fCross($gp)
/* 0A04 */ addiu  $a2, $sp, 0x30
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $gp, 0x18($sp)
/* 0A14 */ addiu  $a0, $sp, 0x30
/* 0A18 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ lwc1   $f10, 0x3C($sp)
/* 0A28 */ lw     $gp, 0x18($sp)
/* 0A2C */ neg.s  $f16, $f10
/* 0A30 */ swc1   $f16, 0x0($s0)
/* 0A34 */ lwc1   $f18, 0x40($sp)
/* 0A38 */ neg.s  $f4, $f18
/* 0A3C */ swc1   $f4, 0x4($s0)
/* 0A40 */ lwc1   $f6, 0x44($sp)
/* 0A44 */ neg.s  $f8, $f6
/* 0A48 */ swc1   $f8, 0x8($s0)
/* 0A4C */ lwc1   $f10, 0x30($sp)
/* 0A50 */ neg.s  $f16, $f10
/* 0A54 */ swc1   $f16, 0x10($s0)
/* 0A58 */ lwc1   $f18, 0x34($sp)
/* 0A5C */ neg.s  $f4, $f18
/* 0A60 */ swc1   $f4, 0x14($s0)
/* 0A64 */ lwc1   $f6, 0x38($sp)
/* 0A68 */ neg.s  $f8, $f6
/* 0A6C */ swc1   $f8, 0x18($s0)
/* 0A70 */ lwc1   $f10, 0x24($sp)
/* 0A74 */ neg.s  $f16, $f10
/* 0A78 */ swc1   $f16, 0x20($s0)
/* 0A7C */ lwc1   $f18, 0x28($sp)
/* 0A80 */ neg.s  $f4, $f18
/* 0A84 */ swc1   $f4, 0x24($s0)
/* 0A88 */ lwc1   $f6, 0x2C($sp)
/* 0A8C */ neg.s  $f8, $f6
/* 0A90 */ swc1   $f8, 0x28($s0)
/* 0A94 */ lw     $ra, 0x1C($sp)
/* 0A98 */ lw     $s0, 0x14($sp)
/* 0A9C */ jr     $ra
/* 0AA0 */ addiu  $sp, $sp, 0x48

# export 3
glabel Skeetla_print
/* 0AA4 */ lui    $gp, 0x0
/* 0AA8 */ ori    $gp, $gp, 0x0
/* 0AAC */ nop
/* 0AB0 */ addiu  $sp, $sp, -0x80
/* 0AB4 */ sw     $s0, 0x1C($sp)
/* 0AB8 */ or     $s0, $a0, $zero
/* 0ABC */ sw     $ra, 0x24($sp)
/* 0AC0 */ sw     $gp, 0x20($sp)
/* 0AC4 */ sw     $a1, 0x84($sp)
/* 0AC8 */ sw     $a2, 0x88($sp)
/* 0ACC */ sw     $a3, 0x8C($sp)
/* 0AD0 */ lb     $t6, 0x97($sp)
/* 0AD4 */ lw     $v0, 0xB8($s0)
/* 0AD8 */ beqz   $t6, .LC2C
/* 0ADC */ lw     $v1, 0x3F4($v0)
/* 0AE0 */ lw     $t7, 0xDC($s0)
/* 0AE4 */ bnel   $t7, $zero, .LC30
/* 0AE8 */ lw     $ra, 0x24($sp)
/* 0AEC */ lbu    $t8, 0x90($v1)
/* 0AF0 */ addiu  $at, $zero, 0x6
/* 0AF4 */ or     $a0, $s0, $zero
/* 0AF8 */ bne    $t8, $at, .LC04
/* 0AFC */ lw     $a1, 0x84($sp)
/* 0B00 */ lw     $v0, 0x90($v1)
/* 0B04 */ sll    $t0, $v0, 20
/* 0B08 */ bgez   $t0, .LC04
/* 0B0C */ sll    $t2, $v0, 21
/* 0B10 */ bltz   $t2, .LB38
/* 0B14 */ addiu  $a0, $v1, 0x4
/* 0B18 */ lw     $t9, GOT_text($gp)
/* 0B1C */ addiu  $a1, $s0, 0x24
/* 0B20 */ addiu  $a2, $v1, 0x7C
/* 0B24 */ addiu  $t9, $t9, %lo(Skeetla_makeWallMatrix)
/* 0B28 */ jalr   $t9
/* 0B2C */ sw     $v1, 0x78($sp)
/* 0B30 */ lw     $gp, 0x20($sp)
/* 0B34 */ lw     $v1, 0x78($sp)
.LB38:
/* 0B38 */ lwc1   $f0, 0x8($s0)
/* 0B3C */ lw     $t9, GOT_mtxfFromScale($gp)
/* 0B40 */ addiu  $t3, $v1, 0x4
/* 0B44 */ mfc1   $a1, $f0
/* 0B48 */ mfc1   $a2, $f0
/* 0B4C */ mfc1   $a3, $f0
/* 0B50 */ sw     $t3, 0x30($sp)
/* 0B54 */ jalr   $t9
/* 0B58 */ addiu  $a0, $sp, 0x34
/* 0B5C */ lw     $gp, 0x20($sp)
/* 0B60 */ addiu  $a0, $sp, 0x34
/* 0B64 */ or     $a2, $a0, $zero
/* 0B68 */ lw     $t9, GOT_mtxfMulAffine($gp)
/* 0B6C */ lw     $a1, 0x30($sp)
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $gp, 0x20($sp)
/* 0B7C */ lwc1   $f4, 0xC($s0)
/* 0B80 */ addiu  $a0, $sp, 0x34
/* 0B84 */ lw     $at, GOT_D_80092A70($gp)
/* 0B88 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 0B8C */ lwc1   $f6, 0x0($at)
/* 0B90 */ lw     $at, GOT_D_80092A74($gp)
/* 0B94 */ sub.s  $f8, $f4, $f6
/* 0B98 */ lwc1   $f18, 0x0($at)
/* 0B9C */ swc1   $f8, 0x64($sp)
/* 0BA0 */ lwc1   $f10, 0x10($s0)
/* 0BA4 */ swc1   $f10, 0x68($sp)
/* 0BA8 */ lwc1   $f16, 0x14($s0)
/* 0BAC */ sub.s  $f4, $f16, $f18
/* 0BB0 */ jalr   $t9
/* 0BB4 */ swc1   $f4, 0x6C($sp)
/* 0BB8 */ lw     $gp, 0x20($sp)
/* 0BBC */ lui    $at, 0x3F80
/* 0BC0 */ mtc1   $at, $f6
/* 0BC4 */ lw     $t9, GOT_objDrawModel($gp)
/* 0BC8 */ lw     $t4, 0x90($sp)
/* 0BCC */ or     $a0, $s0, $zero
/* 0BD0 */ lw     $a1, 0x84($sp)
/* 0BD4 */ lw     $a2, 0x88($sp)
/* 0BD8 */ lw     $a3, 0x8C($sp)
/* 0BDC */ swc1   $f6, 0x14($sp)
/* 0BE0 */ jalr   $t9
/* 0BE4 */ sw     $t4, 0x10($sp)
/* 0BE8 */ lw     $gp, 0x20($sp)
/* 0BEC */ or     $a0, $zero, $zero
/* 0BF0 */ lw     $t9, GOT_objSetNextMatrix($gp)
/* 0BF4 */ jalr   $t9
/* 0BF8 */ nop
/* 0BFC */ b      .LC2C
/* 0C00 */ lw     $gp, 0x20($sp)
.LC04:
/* 0C04 */ lw     $t9, GOT_objDrawModel($gp)
/* 0C08 */ lui    $at, 0x3F80
/* 0C0C */ mtc1   $at, $f8
/* 0C10 */ lw     $t5, 0x90($sp)
/* 0C14 */ lw     $a2, 0x88($sp)
/* 0C18 */ lw     $a3, 0x8C($sp)
/* 0C1C */ sw     $t5, 0x10($sp)
/* 0C20 */ jalr   $t9
/* 0C24 */ swc1   $f8, 0x14($sp)
/* 0C28 */ lw     $gp, 0x20($sp)
.LC2C:
/* 0C2C */ lw     $ra, 0x24($sp)
.LC30:
/* 0C30 */ lw     $s0, 0x1C($sp)
/* 0C34 */ addiu  $sp, $sp, 0x80
/* 0C38 */ jr     $ra
/* 0C3C */ nop

# export 4
glabel Skeetla_free
/* 0C40 */ lui    $gp, 0x0
/* 0C44 */ ori    $gp, $gp, 0x0
/* 0C48 */ nop
/* 0C4C */ addiu  $sp, $sp, -0x28
/* 0C50 */ sw     $ra, 0x1C($sp)
/* 0C54 */ sw     $gp, 0x18($sp)
/* 0C58 */ sw     $a1, 0x2C($sp)
/* 0C5C */ or     $a3, $a0, $zero
/* 0C60 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0C64 */ lw     $t6, 0xB8($a3)
/* 0C68 */ sw     $a3, 0x28($sp)
/* 0C6C */ or     $a0, $a3, $zero
/* 0C70 */ addiu  $a1, $zero, 0x4
/* 0C74 */ jalr   $t9
/* 0C78 */ sw     $t6, 0x24($sp)
/* 0C7C */ lw     $a3, 0x28($sp)
/* 0C80 */ lw     $gp, 0x18($sp)
/* 0C84 */ lw     $a0, 0xC8($a3)
/* 0C88 */ beqz   $a0, .LCAC
/* 0C8C */ nop
/* 0C90 */ lw     $t9, GOT_objFreeObject($gp)
/* 0C94 */ sw     $a3, 0x28($sp)
/* 0C98 */ jalr   $t9
/* 0C9C */ nop
/* 0CA0 */ lw     $a3, 0x28($sp)
/* 0CA4 */ lw     $gp, 0x18($sp)
/* 0CA8 */ sw     $zero, 0xC8($a3)
.LCAC:
/* 0CAC */ lw     $t7, GOT_gDLL_baddiecontrol($gp)
/* 0CB0 */ or     $a0, $a3, $zero
/* 0CB4 */ lw     $a1, 0x24($sp)
/* 0CB8 */ lw     $t7, 0x0($t7)
/* 0CBC */ or     $a2, $zero, $zero
/* 0CC0 */ lw     $t8, 0x0($t7)
/* 0CC4 */ lw     $t9, 0x40($t8)  # gDLL_baddiecontrol[15]
/* 0CC8 */ jalr   $t9
/* 0CCC */ nop
/* 0CD0 */ lw     $gp, 0x18($sp)
/* 0CD4 */ lw     $ra, 0x1C($sp)
/* 0CD8 */ addiu  $sp, $sp, 0x28
/* 0CDC */ jr     $ra
/* 0CE0 */ nop

# export 5
glabel Skeetla_getModelFlags
/* 0CE4 */ sw     $a0, 0x0($sp)
/* 0CE8 */ addiu  $v0, $zero, 0x49
/* 0CEC */ jr     $ra
/* 0CF0 */ nop

# export 6
glabel Skeetla_getStateSize
/* 0CF4 */ sw     $a0, 0x0($sp)
/* 0CF8 */ sw     $a1, 0x4($sp)
/* 0CFC */ addiu  $v0, $zero, 0x490
/* 0D00 */ jr     $ra
/* 0D04 */ nop

# normalised normal and distance of the plane through three points
glabel Skeetla_planeFromPoints
/* 0D08 */ lui    $gp, 0x0
/* 0D0C */ ori    $gp, $gp, 0x0
/* 0D10 */ nop
/* 0D14 */ addiu  $sp, $sp, -0x58
/* 0D18 */ sw     $ra, 0x1C($sp)
/* 0D1C */ sw     $gp, 0x18($sp)
/* 0D20 */ swc1   $f12, 0x58($sp)
/* 0D24 */ sw     $a2, 0x60($sp)
/* 0D28 */ sw     $a3, 0x64($sp)
/* 0D2C */ lwc1   $f4, 0x6C($sp)
/* 0D30 */ lwc1   $f6, 0x78($sp)
/* 0D34 */ lw     $t9, GOT_sqrtf($gp)
/* 0D38 */ swc1   $f4, 0x20($sp)
/* 0D3C */ sub.s  $f10, $f4, $f6
/* 0D40 */ swc1   $f6, 0x28($sp)
/* 0D44 */ swc1   $f14, 0x5C($sp)
/* 0D48 */ mul.s  $f8, $f10, $f14
/* 0D4C */ lwc1   $f10, 0x60($sp)
/* 0D50 */ swc1   $f10, 0x2C($sp)
/* 0D54 */ sub.s  $f4, $f6, $f10
/* 0D58 */ swc1   $f8, 0x24($sp)
/* 0D5C */ lwc1   $f8, 0x68($sp)
/* 0D60 */ lwc1   $f6, 0x24($sp)
/* 0D64 */ mul.s  $f4, $f8, $f4
/* 0D68 */ swc1   $f8, 0x24($sp)
/* 0D6C */ add.s  $f6, $f6, $f4
/* 0D70 */ lwc1   $f4, 0x20($sp)
/* 0D74 */ sub.s  $f8, $f10, $f4
/* 0D78 */ swc1   $f6, 0x20($sp)
/* 0D7C */ lwc1   $f6, 0x74($sp)
/* 0D80 */ lwc1   $f10, 0x20($sp)
/* 0D84 */ swc1   $f4, 0x20($sp)
/* 0D88 */ mul.s  $f8, $f6, $f8
/* 0D8C */ swc1   $f6, 0x30($sp)
/* 0D90 */ lwc1   $f6, 0x2C($sp)
/* 0D94 */ add.s  $f2, $f10, $f8
/* 0D98 */ lwc1   $f8, 0x70($sp)
/* 0D9C */ lwc1   $f10, 0x64($sp)
/* 0DA0 */ swc1   $f2, 0x54($sp)
/* 0DA4 */ sub.s  $f4, $f10, $f8
/* 0DA8 */ swc1   $f10, 0x2C($sp)
/* 0DAC */ swc1   $f2, 0x44($sp)
/* 0DB0 */ mul.s  $f4, $f4, $f6
/* 0DB4 */ lwc1   $f6, 0x58($sp)
/* 0DB8 */ sub.s  $f10, $f8, $f6
/* 0DBC */ swc1   $f4, 0x34($sp)
/* 0DC0 */ lwc1   $f4, 0x20($sp)
/* 0DC4 */ mul.s  $f4, $f4, $f10
/* 0DC8 */ lwc1   $f10, 0x34($sp)
/* 0DCC */ swc1   $f8, 0x34($sp)
/* 0DD0 */ add.s  $f10, $f10, $f4
/* 0DD4 */ lwc1   $f4, 0x2C($sp)
/* 0DD8 */ sub.s  $f8, $f6, $f4
/* 0DDC */ swc1   $f10, 0x2C($sp)
/* 0DE0 */ lwc1   $f10, 0x28($sp)
/* 0DE4 */ mul.s  $f10, $f10, $f8
/* 0DE8 */ lwc1   $f8, 0x2C($sp)
/* 0DEC */ swc1   $f4, 0x2C($sp)
/* 0DF0 */ add.s  $f16, $f8, $f10
/* 0DF4 */ lwc1   $f10, 0x30($sp)
/* 0DF8 */ lwc1   $f8, 0x24($sp)
/* 0DFC */ swc1   $f6, 0x30($sp)
/* 0E00 */ lwc1   $f4, 0x30($sp)
/* 0E04 */ sub.s  $f6, $f8, $f10
/* 0E08 */ swc1   $f16, 0x50($sp)
/* 0E0C */ swc1   $f16, 0x40($sp)
/* 0E10 */ sub.s  $f10, $f10, $f14
/* 0E14 */ mul.s  $f6, $f6, $f4
/* 0E18 */ lwc1   $f4, 0x2C($sp)
/* 0E1C */ mul.s  $f4, $f4, $f10
/* 0E20 */ add.s  $f10, $f6, $f4
/* 0E24 */ lwc1   $f6, 0x34($sp)
/* 0E28 */ sub.s  $f4, $f14, $f8
/* 0E2C */ mul.s  $f8, $f6, $f4
/* 0E30 */ add.s  $f18, $f10, $f8
/* 0E34 */ mul.s  $f6, $f2, $f2
/* 0E38 */ nop
/* 0E3C */ mul.s  $f4, $f16, $f16
/* 0E40 */ swc1   $f18, 0x4C($sp)
/* 0E44 */ swc1   $f18, 0x3C($sp)
/* 0E48 */ mul.s  $f8, $f18, $f18
/* 0E4C */ add.s  $f10, $f6, $f4
/* 0E50 */ jalr   $t9
/* 0E54 */ add.s  $f12, $f10, $f8
/* 0E58 */ mtc1   $zero, $f6
/* 0E5C */ lw     $gp, 0x18($sp)
/* 0E60 */ lwc1   $f2, 0x44($sp)
/* 0E64 */ c.lt.s $f6, $f0
/* 0E68 */ lwc1   $f14, 0x5C($sp)
/* 0E6C */ lwc1   $f16, 0x40($sp)
/* 0E70 */ lwc1   $f18, 0x3C($sp)
/* 0E74 */ bc1f   .LEA8
/* 0E78 */ lui    $at, 0x3F80
/* 0E7C */ mtc1   $at, $f4
/* 0E80 */ nop
/* 0E84 */ div.s  $f12, $f4, $f0
/* 0E88 */ mul.s  $f10, $f2, $f12
/* 0E8C */ nop
/* 0E90 */ mul.s  $f8, $f16, $f12
/* 0E94 */ nop
/* 0E98 */ mul.s  $f6, $f18, $f12
/* 0E9C */ swc1   $f10, 0x54($sp)
/* 0EA0 */ swc1   $f8, 0x50($sp)
/* 0EA4 */ swc1   $f6, 0x4C($sp)
.LEA8:
/* 0EA8 */ lw     $v0, 0x7C($sp)
/* 0EAC */ lwc1   $f4, 0x54($sp)
/* 0EB0 */ swc1   $f4, 0x0($v0)
/* 0EB4 */ lwc1   $f10, 0x50($sp)
/* 0EB8 */ swc1   $f10, 0x4($v0)
/* 0EBC */ lwc1   $f8, 0x4C($sp)
/* 0EC0 */ swc1   $f8, 0x8($v0)
/* 0EC4 */ lwc1   $f4, 0x54($sp)
/* 0EC8 */ lwc1   $f6, 0x58($sp)
/* 0ECC */ lwc1   $f8, 0x50($sp)
/* 0ED0 */ mul.s  $f10, $f6, $f4
/* 0ED4 */ nop
/* 0ED8 */ mul.s  $f6, $f14, $f8
/* 0EDC */ lwc1   $f8, 0x60($sp)
/* 0EE0 */ add.s  $f4, $f10, $f6
/* 0EE4 */ lwc1   $f10, 0x4C($sp)
/* 0EE8 */ mul.s  $f6, $f8, $f10
/* 0EEC */ add.s  $f8, $f4, $f6
/* 0EF0 */ neg.s  $f10, $f8
/* 0EF4 */ swc1   $f10, 0xC($v0)
/* 0EF8 */ lw     $ra, 0x1C($sp)
/* 0EFC */ jr     $ra
/* 0F00 */ addiu  $sp, $sp, 0x58

# turns its speed towards a point by a factor and keeps it in the plane it crawls on
glabel Skeetla_steerTo
/* 0F04 */ lui    $gp, 0x0
/* 0F08 */ ori    $gp, $gp, 0x0
/* 0F0C */ nop
/* 0F10 */ addiu  $sp, $sp, -0x40
/* 0F14 */ mtc1   $a1, $f14
/* 0F18 */ sw     $ra, 0x34($sp)
/* 0F1C */ sw     $gp, 0x30($sp)
/* 0F20 */ sdc1   $f24, 0x28($sp)
/* 0F24 */ sdc1   $f22, 0x20($sp)
/* 0F28 */ sdc1   $f20, 0x18($sp)
/* 0F2C */ sw     $a2, 0x48($sp)
/* 0F30 */ sw     $a3, 0x4C($sp)
/* 0F34 */ lw     $v0, 0xB8($a0)
/* 0F38 */ lw     $v1, 0x3F4($v0)
/* 0F3C */ lw     $t6, 0x90($v1)
/* 0F40 */ sll    $t8, $t6, 21
/* 0F44 */ bltzl  $t8, .L11E0
/* 0F48 */ lw     $ra, 0x34($sp)
/* 0F4C */ lwc1   $f4, 0xC($a0)
/* 0F50 */ lwc1   $f6, 0x48($sp)
/* 0F54 */ lwc1   $f8, 0x10($a0)
/* 0F58 */ sub.s  $f20, $f14, $f4
/* 0F5C */ lwc1   $f10, 0x4C($sp)
/* 0F60 */ lwc1   $f18, 0x14($a0)
/* 0F64 */ sub.s  $f22, $f6, $f8
/* 0F68 */ mul.s  $f4, $f20, $f20
/* 0F6C */ lw     $t9, GOT_sqrtf($gp)
/* 0F70 */ sub.s  $f24, $f10, $f18
/* 0F74 */ mul.s  $f6, $f22, $f22
/* 0F78 */ sw     $a0, 0x40($sp)
/* 0F7C */ sw     $v1, 0x38($sp)
/* 0F80 */ mul.s  $f10, $f24, $f24
/* 0F84 */ add.s  $f8, $f4, $f6
/* 0F88 */ jalr   $t9
/* 0F8C */ add.s  $f12, $f8, $f10
/* 0F90 */ mtc1   $zero, $f16
/* 0F94 */ lw     $gp, 0x30($sp)
/* 0F98 */ lw     $v1, 0x38($sp)
/* 0F9C */ c.le.s $f16, $f0
/* 0FA0 */ lw     $a0, 0x40($sp)
/* 0FA4 */ bc1fl  .LFD0
/* 0FA8 */ lwc1   $f0, 0x24($a0)
/* 0FAC */ lwc1   $f18, 0x60($v1)
/* 0FB0 */ div.s  $f2, $f18, $f0
/* 0FB4 */ mul.s  $f20, $f20, $f2
/* 0FB8 */ nop
/* 0FBC */ mul.s  $f22, $f22, $f2
/* 0FC0 */ nop
/* 0FC4 */ mul.s  $f24, $f24, $f2
/* 0FC8 */ nop
/* 0FCC */ lwc1   $f0, 0x24($a0)
.LFD0:
/* 0FD0 */ lwc1   $f2, 0x28($a0)
/* 0FD4 */ lwc1   $f14, 0x50($sp)
/* 0FD8 */ sub.s  $f4, $f20, $f0
/* 0FDC */ lwc1   $f12, 0x2C($a0)
/* 0FE0 */ lbu    $t9, 0x90($v1)
/* 0FE4 */ sub.s  $f8, $f22, $f2
/* 0FE8 */ mul.s  $f6, $f4, $f14
/* 0FEC */ sltiu  $at, $t9, 0x7
/* 0FF0 */ sub.s  $f18, $f24, $f12
/* 0FF4 */ mul.s  $f10, $f8, $f14
/* 0FF8 */ nop
/* 0FFC */ mul.s  $f4, $f18, $f14
/* 1000 */ add.s  $f20, $f0, $f6
/* 1004 */ add.s  $f22, $f2, $f10
/* 1008 */ beqz   $at, .L11D0
/* 100C */ add.s  $f24, $f12, $f4
/* 1010 */ lw     $at, GOT_ro($gp)
/* 1014 */ sll    $t9, $t9, 2
/* 1018 */ addu   $at, $at, $t9
/* 101C */ lw     $t9, %lo(jtbl_4)($at)
/* 1020 */ addu   $t9, $t9, $gp
/* 1024 */ jr     $t9
/* 1028 */ nop
.L102C:
/* 102C */ mul.s  $f6, $f22, $f22
/* 1030 */ lw     $t9, GOT_sqrtf($gp)
/* 1034 */ mov.s  $f20, $f16
/* 1038 */ mul.s  $f8, $f24, $f24
/* 103C */ sw     $v1, 0x38($sp)
/* 1040 */ sw     $a0, 0x40($sp)
/* 1044 */ jalr   $t9
/* 1048 */ add.s  $f12, $f6, $f8
/* 104C */ mtc1   $zero, $f10
/* 1050 */ lw     $gp, 0x30($sp)
/* 1054 */ lw     $v1, 0x38($sp)
/* 1058 */ c.eq.s $f0, $f10
/* 105C */ lw     $a0, 0x40($sp)
/* 1060 */ bc1tl  .L11D4
/* 1064 */ swc1   $f20, 0x24($a0)
/* 1068 */ lwc1   $f18, 0x60($v1)
/* 106C */ div.s  $f2, $f18, $f0
/* 1070 */ mul.s  $f22, $f22, $f2
/* 1074 */ nop
/* 1078 */ mul.s  $f24, $f24, $f2
/* 107C */ b      .L11D0
/* 1080 */ nop
.L1084:
/* 1084 */ mul.s  $f4, $f20, $f20
/* 1088 */ lw     $t9, GOT_sqrtf($gp)
/* 108C */ mov.s  $f24, $f16
/* 1090 */ mul.s  $f6, $f22, $f22
/* 1094 */ sw     $v1, 0x38($sp)
/* 1098 */ sw     $a0, 0x40($sp)
/* 109C */ jalr   $t9
/* 10A0 */ add.s  $f12, $f4, $f6
/* 10A4 */ mtc1   $zero, $f8
/* 10A8 */ lw     $gp, 0x30($sp)
/* 10AC */ lw     $v1, 0x38($sp)
/* 10B0 */ c.eq.s $f0, $f8
/* 10B4 */ lw     $a0, 0x40($sp)
/* 10B8 */ bc1tl  .L11D4
/* 10BC */ swc1   $f20, 0x24($a0)
/* 10C0 */ lwc1   $f10, 0x60($v1)
/* 10C4 */ div.s  $f2, $f10, $f0
/* 10C8 */ mul.s  $f20, $f20, $f2
/* 10CC */ nop
/* 10D0 */ mul.s  $f22, $f22, $f2
/* 10D4 */ b      .L11D0
/* 10D8 */ nop
.L10DC:
/* 10DC */ mul.s  $f18, $f20, $f20
/* 10E0 */ lw     $t9, GOT_sqrtf($gp)
/* 10E4 */ mov.s  $f22, $f16
/* 10E8 */ mul.s  $f4, $f24, $f24
/* 10EC */ sw     $v1, 0x38($sp)
/* 10F0 */ sw     $a0, 0x40($sp)
/* 10F4 */ jalr   $t9
/* 10F8 */ add.s  $f12, $f18, $f4
/* 10FC */ mtc1   $zero, $f6
/* 1100 */ lw     $gp, 0x30($sp)
/* 1104 */ lw     $v1, 0x38($sp)
/* 1108 */ c.eq.s $f0, $f6
/* 110C */ lw     $a0, 0x40($sp)
/* 1110 */ bc1tl  .L11D4
/* 1114 */ swc1   $f20, 0x24($a0)
/* 1118 */ lwc1   $f8, 0x60($v1)
/* 111C */ div.s  $f2, $f8, $f0
/* 1120 */ mul.s  $f20, $f20, $f2
/* 1124 */ nop
/* 1128 */ mul.s  $f24, $f24, $f2
/* 112C */ b      .L11D0
/* 1130 */ nop
.L1134:
/* 1134 */ lwc1   $f2, 0x7C($v1)
/* 1138 */ lwc1   $f14, 0x80($v1)
/* 113C */ lwc1   $f16, 0x84($v1)
/* 1140 */ mul.s  $f10, $f2, $f20
/* 1144 */ lw     $t9, GOT_sqrtf($gp)
/* 1148 */ sw     $a0, 0x40($sp)
/* 114C */ mul.s  $f18, $f22, $f14
/* 1150 */ sw     $v1, 0x38($sp)
/* 1154 */ mul.s  $f6, $f24, $f16
/* 1158 */ add.s  $f4, $f10, $f18
/* 115C */ add.s  $f0, $f4, $f6
/* 1160 */ mul.s  $f8, $f0, $f2
/* 1164 */ sub.s  $f20, $f20, $f8
/* 1168 */ mul.s  $f10, $f0, $f14
/* 116C */ sub.s  $f22, $f22, $f10
/* 1170 */ mul.s  $f18, $f0, $f16
/* 1174 */ sub.s  $f24, $f24, $f18
/* 1178 */ mul.s  $f4, $f20, $f20
/* 117C */ nop
/* 1180 */ mul.s  $f6, $f22, $f22
/* 1184 */ add.s  $f8, $f4, $f6
/* 1188 */ mul.s  $f10, $f24, $f24
/* 118C */ jalr   $t9
/* 1190 */ add.s  $f12, $f8, $f10
/* 1194 */ mtc1   $zero, $f18
/* 1198 */ lw     $gp, 0x30($sp)
/* 119C */ lw     $v1, 0x38($sp)
/* 11A0 */ c.eq.s $f0, $f18
/* 11A4 */ lw     $a0, 0x40($sp)
/* 11A8 */ bc1tl  .L11D4
/* 11AC */ swc1   $f20, 0x24($a0)
/* 11B0 */ lwc1   $f4, 0x60($v1)
/* 11B4 */ div.s  $f2, $f4, $f0
/* 11B8 */ mul.s  $f20, $f20, $f2
/* 11BC */ nop
/* 11C0 */ mul.s  $f22, $f22, $f2
/* 11C4 */ nop
/* 11C8 */ mul.s  $f24, $f24, $f2
/* 11CC */ nop
.L11D0:
/* 11D0 */ swc1   $f20, 0x24($a0)
.L11D4:
/* 11D4 */ swc1   $f22, 0x28($a0)
/* 11D8 */ swc1   $f24, 0x2C($a0)
/* 11DC */ lw     $ra, 0x34($sp)
.L11E0:
/* 11E0 */ ldc1   $f20, 0x18($sp)
/* 11E4 */ ldc1   $f22, 0x20($sp)
/* 11E8 */ ldc1   $f24, 0x28($sp)
/* 11EC */ jr     $ra
/* 11F0 */ addiu  $sp, $sp, 0x40

# takes over a new surface normal, turns the speed along the edge and moves onto the surface
glabel Skeetla_attachToSurface
/* 11F4 */ lui    $gp, 0x0
/* 11F8 */ ori    $gp, $gp, 0x0
/* 11FC */ nop
/* 1200 */ addiu  $sp, $sp, -0x78
/* 1204 */ lui    $at, 0x42C8
/* 1208 */ sw     $s2, 0x34($sp)
/* 120C */ sw     $s1, 0x30($sp)
/* 1210 */ sw     $s0, 0x2C($sp)
/* 1214 */ mtc1   $at, $f0
/* 1218 */ or     $s0, $a0, $zero
/* 121C */ or     $s1, $a1, $zero
/* 1220 */ or     $s2, $a2, $zero
/* 1224 */ sw     $ra, 0x3C($sp)
/* 1228 */ sw     $gp, 0x38($sp)
/* 122C */ sw     $a3, 0x84($sp)
/* 1230 */ lwc1   $f6, 0x7C($s1)
/* 1234 */ lwc1   $f4, 0xC($s0)
/* 1238 */ lw     $t9, GOT_text($gp)
/* 123C */ mul.s  $f8, $f6, $f0
/* 1240 */ addiu  $t6, $sp, 0x44
/* 1244 */ addiu  $t9, $t9, %lo(Skeetla_planeFromPoints)
/* 1248 */ add.s  $f10, $f4, $f8
/* 124C */ swc1   $f10, 0x6C($sp)
/* 1250 */ lwc1   $f18, 0x80($s1)
/* 1254 */ lwc1   $f16, 0x10($s0)
/* 1258 */ lwc1   $f12, 0x6C($sp)
/* 125C */ mul.s  $f6, $f18, $f0
/* 1260 */ add.s  $f4, $f16, $f6
/* 1264 */ swc1   $f4, 0x70($sp)
/* 1268 */ lwc1   $f10, 0x84($s1)
/* 126C */ lwc1   $f8, 0x14($s0)
/* 1270 */ lwc1   $f14, 0x70($sp)
/* 1274 */ mul.s  $f18, $f10, $f0
/* 1278 */ add.s  $f16, $f8, $f18
/* 127C */ swc1   $f16, 0x74($sp)
/* 1280 */ lwc1   $f4, 0x24($s0)
/* 1284 */ lwc1   $f6, 0xC($s0)
/* 1288 */ lw     $a2, 0x74($sp)
/* 128C */ mul.s  $f10, $f4, $f0
/* 1290 */ add.s  $f8, $f6, $f10
/* 1294 */ swc1   $f8, 0x60($sp)
/* 1298 */ lwc1   $f16, 0x28($s0)
/* 129C */ lwc1   $f18, 0x10($s0)
/* 12A0 */ lw     $a3, 0x60($sp)
/* 12A4 */ mul.s  $f4, $f16, $f0
/* 12A8 */ add.s  $f6, $f18, $f4
/* 12AC */ swc1   $f6, 0x64($sp)
/* 12B0 */ lwc1   $f8, 0x2C($s0)
/* 12B4 */ lwc1   $f10, 0x14($s0)
/* 12B8 */ lwc1   $f4, 0x64($sp)
/* 12BC */ mul.s  $f16, $f8, $f0
/* 12C0 */ swc1   $f4, 0x10($sp)
/* 12C4 */ add.s  $f18, $f10, $f16
/* 12C8 */ swc1   $f18, 0x68($sp)
/* 12CC */ lwc1   $f6, 0x68($sp)
/* 12D0 */ swc1   $f6, 0x14($sp)
/* 12D4 */ lwc1   $f8, 0xC($s0)
/* 12D8 */ swc1   $f8, 0x18($sp)
/* 12DC */ lwc1   $f10, 0x10($s0)
/* 12E0 */ swc1   $f10, 0x1C($sp)
/* 12E4 */ lwc1   $f16, 0x14($s0)
/* 12E8 */ sw     $t6, 0x24($sp)
/* 12EC */ jalr   $t9
/* 12F0 */ swc1   $f16, 0x20($sp)
/* 12F4 */ lw     $gp, 0x38($sp)
/* 12F8 */ addiu  $a0, $sp, 0x44
/* 12FC */ or     $a1, $s2, $zero
/* 1300 */ lw     $t9, GOT_vec3fCross($gp)
/* 1304 */ addiu  $a2, $sp, 0x54
/* 1308 */ jalr   $t9
/* 130C */ nop
/* 1310 */ lw     $gp, 0x38($sp)
/* 1314 */ addiu  $a0, $sp, 0x54
/* 1318 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 131C */ jalr   $t9
/* 1320 */ nop
/* 1324 */ lw     $gp, 0x38($sp)
/* 1328 */ lwc1   $f18, 0x54($sp)
/* 132C */ lw     $v0, 0x84($sp)
/* 1330 */ lw     $at, GOT_ro($gp)
/* 1334 */ lwc1   $f0, %lo(ro_20)($at)
/* 1338 */ mul.s  $f4, $f18, $f0
/* 133C */ swc1   $f4, 0x24($s0)
/* 1340 */ lwc1   $f6, 0x58($sp)
/* 1344 */ mul.s  $f8, $f6, $f0
/* 1348 */ swc1   $f8, 0x28($s0)
/* 134C */ lwc1   $f10, 0x5C($sp)
/* 1350 */ mul.s  $f16, $f10, $f0
/* 1354 */ swc1   $f16, 0x2C($s0)
/* 1358 */ lwc1   $f18, 0x0($s2)
/* 135C */ swc1   $f18, 0x7C($s1)
/* 1360 */ lwc1   $f4, 0x4($s2)
/* 1364 */ lwc1   $f16, 0x7C($s1)
/* 1368 */ swc1   $f4, 0x80($s1)
/* 136C */ lwc1   $f6, 0x8($s2)
/* 1370 */ swc1   $f6, 0x84($s1)
/* 1374 */ lwc1   $f8, 0xC($s2)
/* 1378 */ swc1   $f8, 0x88($s1)
/* 137C */ lwc1   $f10, 0x0($v0)
/* 1380 */ add.s  $f18, $f10, $f16
/* 1384 */ swc1   $f18, 0xC($s0)
/* 1388 */ lwc1   $f6, 0x80($s1)
/* 138C */ lwc1   $f4, 0x4($v0)
/* 1390 */ add.s  $f8, $f4, $f6
/* 1394 */ swc1   $f8, 0x10($s0)
/* 1398 */ lwc1   $f16, 0x84($s1)
/* 139C */ lwc1   $f10, 0x8($v0)
/* 13A0 */ add.s  $f18, $f10, $f16
/* 13A4 */ swc1   $f18, 0x14($s0)
/* 13A8 */ lw     $ra, 0x3C($sp)
/* 13AC */ lw     $s0, 0x2C($sp)
/* 13B0 */ lw     $s1, 0x30($sp)
/* 13B4 */ lw     $s2, 0x34($sp)
/* 13B8 */ jr     $ra
/* 13BC */ addiu  $sp, $sp, 0x78

# moves along the track geometry round inner and outer edges; falls if there is no surface
glabel Skeetla_crawlOnTrack
/* 13C0 */ lui    $gp, 0x0
/* 13C4 */ ori    $gp, $gp, 0x0
/* 13C8 */ nop
/* 13CC */ addiu  $sp, $sp, -0x128
/* 13D0 */ sw     $s4, 0x48($sp)
/* 13D4 */ sw     $s0, 0x38($sp)
/* 13D8 */ or     $s0, $a0, $zero
/* 13DC */ or     $s4, $a1, $zero
/* 13E0 */ sw     $ra, 0x54($sp)
/* 13E4 */ sw     $gp, 0x50($sp)
/* 13E8 */ sw     $s5, 0x4C($sp)
/* 13EC */ sw     $s3, 0x44($sp)
/* 13F0 */ sw     $s2, 0x40($sp)
/* 13F4 */ sw     $s1, 0x3C($sp)
/* 13F8 */ sdc1   $f24, 0x30($sp)
/* 13FC */ sdc1   $f22, 0x28($sp)
/* 1400 */ sdc1   $f20, 0x20($sp)
/* 1404 */ lwc1   $f0, 0x24($s0)
/* 1408 */ lwc1   $f2, 0x28($s0)
/* 140C */ lwc1   $f14, 0x2C($s0)
/* 1410 */ mul.s  $f4, $f0, $f0
/* 1414 */ lw     $t9, GOT_sqrtf($gp)
/* 1418 */ mul.s  $f6, $f2, $f2
/* 141C */ add.s  $f8, $f4, $f6
/* 1420 */ mul.s  $f10, $f14, $f14
/* 1424 */ jalr   $t9
/* 1428 */ add.s  $f12, $f8, $f10
/* 142C */ mtc1   $zero, $f20
/* 1430 */ addiu  $t6, $zero, 0x3
/* 1434 */ sb     $t6, 0xD8($sp)
/* 1438 */ swc1   $f20, 0xC4($sp)
/* 143C */ lwc1   $f16, 0xC($s0)
/* 1440 */ lw     $gp, 0x50($sp)
/* 1444 */ lui    $at, 0x42C8
/* 1448 */ swc1   $f16, 0x108($sp)
/* 144C */ lwc1   $f18, 0x10($s0)
/* 1450 */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 1454 */ addiu  $s2, $sp, 0x6C
/* 1458 */ swc1   $f18, 0x10C($sp)
/* 145C */ lwc1   $f4, 0x14($s0)
/* 1460 */ addiu  $s3, $sp, 0xFC
/* 1464 */ addiu  $s5, $sp, 0x108
/* 1468 */ swc1   $f4, 0x110($sp)
/* 146C */ lwc1   $f8, 0x24($s0)
/* 1470 */ lwc1   $f6, 0xC($s0)
/* 1474 */ addiu  $t7, $zero, 0x1
/* 1478 */ mov.s  $f22, $f0
/* 147C */ add.s  $f10, $f6, $f8
/* 1480 */ or     $a1, $s5, $zero
/* 1484 */ or     $a2, $s3, $zero
/* 1488 */ or     $a0, $s2, $zero
/* 148C */ swc1   $f10, 0xFC($sp)
/* 1490 */ lwc1   $f18, 0x28($s0)
/* 1494 */ lwc1   $f16, 0x10($s0)
/* 1498 */ addiu  $a3, $sp, 0x114
/* 149C */ add.s  $f4, $f16, $f18
/* 14A0 */ mtc1   $at, $f16
/* 14A4 */ swc1   $f4, 0x100($sp)
/* 14A8 */ lwc1   $f8, 0x2C($s0)
/* 14AC */ lwc1   $f6, 0x14($s0)
/* 14B0 */ sw     $t7, 0x10($sp)
/* 14B4 */ swc1   $f16, 0x114($sp)
/* 14B8 */ add.s  $f10, $f6, $f8
/* 14BC */ jalr   $t9
/* 14C0 */ swc1   $f10, 0x104($sp)
/* 14C4 */ lw     $gp, 0x50($sp)
/* 14C8 */ or     $a0, $s0, $zero
/* 14CC */ or     $a1, $s2, $zero
/* 14D0 */ lw     $t9, GOT_hitTrackCollect($gp)
/* 14D4 */ or     $a2, $zero, $zero
/* 14D8 */ jalr   $t9
/* 14DC */ nop
/* 14E0 */ mtc1   $zero, $f18
/* 14E4 */ addiu  $s1, $zero, 0x1
/* 14E8 */ lw     $gp, 0x50($sp)
/* 14EC */ c.lt.s $f18, $f22
/* 14F0 */ slti   $at, $s1, 0xA
/* 14F4 */ bc1fl  .L163C
/* 14F8 */ lwc1   $f16, 0xC($s0)
/* 14FC */ beqz   $at, .L1638
/* 1500 */ lui    $at, 0x3F80
/* 1504 */ mtc1   $at, $f24
/* 1508 */ addiu  $s2, $sp, 0x84
/* 150C */ div.s  $f10, $f20, $f22
.L1510:
/* 1510 */ lwc1   $f4, 0xC($s0)
/* 1514 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 1518 */ addiu  $t8, $zero, 0x20
/* 151C */ swc1   $f4, 0x108($sp)
/* 1520 */ lwc1   $f6, 0x10($s0)
/* 1524 */ or     $a0, $s0, $zero
/* 1528 */ or     $a1, $s5, $zero
/* 152C */ swc1   $f6, 0x10C($sp)
/* 1530 */ lwc1   $f8, 0x14($s0)
/* 1534 */ or     $a2, $s3, $zero
/* 1538 */ addiu  $a3, $zero, 0x1
/* 153C */ swc1   $f8, 0x110($sp)
/* 1540 */ lwc1   $f18, 0x24($s0)
/* 1544 */ lwc1   $f16, 0xC($s0)
/* 1548 */ sub.s  $f0, $f24, $f10
/* 154C */ mul.s  $f4, $f18, $f0
/* 1550 */ add.s  $f6, $f16, $f4
/* 1554 */ swc1   $f6, 0xFC($sp)
/* 1558 */ lwc1   $f10, 0x28($s0)
/* 155C */ lwc1   $f8, 0x10($s0)
/* 1560 */ mul.s  $f18, $f10, $f0
/* 1564 */ add.s  $f16, $f8, $f18
/* 1568 */ swc1   $f16, 0x100($sp)
/* 156C */ lwc1   $f6, 0x2C($s0)
/* 1570 */ lwc1   $f4, 0x14($s0)
/* 1574 */ sw     $t8, 0x14($sp)
/* 1578 */ mul.s  $f10, $f6, $f0
/* 157C */ sw     $s2, 0x10($sp)
/* 1580 */ add.s  $f8, $f4, $f10
/* 1584 */ jalr   $t9
/* 1588 */ swc1   $f8, 0x104($sp)
/* 158C */ beqz   $v0, .L1600
/* 1590 */ lw     $gp, 0x50($sp)
/* 1594 */ lwc1   $f18, 0xFC($sp)
/* 1598 */ lwc1   $f16, 0x108($sp)
/* 159C */ lwc1   $f6, 0x100($sp)
/* 15A0 */ lwc1   $f4, 0x10C($sp)
/* 15A4 */ sub.s  $f0, $f18, $f16
/* 15A8 */ lwc1   $f10, 0x104($sp)
/* 15AC */ lwc1   $f8, 0x110($sp)
/* 15B0 */ sub.s  $f2, $f6, $f4
/* 15B4 */ mul.s  $f18, $f0, $f0
/* 15B8 */ lw     $t9, GOT_sqrtf($gp)
/* 15BC */ sub.s  $f14, $f10, $f8
/* 15C0 */ mul.s  $f16, $f2, $f2
/* 15C4 */ add.s  $f6, $f18, $f16
/* 15C8 */ mul.s  $f4, $f14, $f14
/* 15CC */ jalr   $t9
/* 15D0 */ add.s  $f12, $f6, $f4
/* 15D4 */ lw     $gp, 0x50($sp)
/* 15D8 */ add.s  $f20, $f20, $f0
/* 15DC */ or     $a0, $s0, $zero
/* 15E0 */ lw     $t9, GOT_text($gp)
/* 15E4 */ or     $a1, $s4, $zero
/* 15E8 */ or     $a2, $s2, $zero
/* 15EC */ addiu  $t9, $t9, %lo(Skeetla_attachToSurface)
/* 15F0 */ jalr   $t9
/* 15F4 */ or     $a3, $s3, $zero
/* 15F8 */ b      .L161C
/* 15FC */ lw     $gp, 0x50($sp)
.L1600:
/* 1600 */ lwc1   $f10, 0xFC($sp)
/* 1604 */ mov.s  $f20, $f22
/* 1608 */ swc1   $f10, 0xC($s0)
/* 160C */ lwc1   $f8, 0x100($sp)
/* 1610 */ swc1   $f8, 0x10($s0)
/* 1614 */ lwc1   $f18, 0x104($sp)
/* 1618 */ swc1   $f18, 0x14($s0)
.L161C:
/* 161C */ c.lt.s $f20, $f22
/* 1620 */ addiu  $s1, $s1, 0x1
/* 1624 */ slti   $at, $s1, 0xA
/* 1628 */ bc1fl  .L163C
/* 162C */ lwc1   $f16, 0xC($s0)
/* 1630 */ bnel   $at, $zero, .L1510
/* 1634 */ div.s  $f10, $f20, $f22
.L1638:
/* 1638 */ lwc1   $f16, 0xC($s0)
.L163C:
/* 163C */ lui    $at, 0x4080
/* 1640 */ mtc1   $at, $f0
/* 1644 */ swc1   $f16, 0x108($sp)
/* 1648 */ lwc1   $f6, 0x10($s0)
/* 164C */ addiu  $t9, $zero, 0x3
/* 1650 */ addiu  $s2, $sp, 0x84
/* 1654 */ swc1   $f6, 0x10C($sp)
/* 1658 */ lwc1   $f4, 0x14($s0)
/* 165C */ addiu  $t0, $zero, 0x20
/* 1660 */ or     $a0, $s0, $zero
/* 1664 */ swc1   $f4, 0x110($sp)
/* 1668 */ lwc1   $f8, 0x7C($s4)
/* 166C */ lwc1   $f10, 0xC($s0)
/* 1670 */ or     $a1, $s5, $zero
/* 1674 */ mul.s  $f18, $f8, $f0
/* 1678 */ or     $a2, $s3, $zero
/* 167C */ addiu  $a3, $zero, 0x1
/* 1680 */ sub.s  $f16, $f10, $f18
/* 1684 */ swc1   $f16, 0xFC($sp)
/* 1688 */ lwc1   $f4, 0x80($s4)
/* 168C */ lwc1   $f6, 0x10($s0)
/* 1690 */ mul.s  $f8, $f4, $f0
/* 1694 */ sub.s  $f10, $f6, $f8
/* 1698 */ mtc1   $zero, $f8
/* 169C */ swc1   $f10, 0x100($sp)
/* 16A0 */ lwc1   $f16, 0x84($s4)
/* 16A4 */ lwc1   $f18, 0x14($s0)
/* 16A8 */ sb     $t9, 0xD8($sp)
/* 16AC */ mul.s  $f4, $f16, $f0
/* 16B0 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 16B4 */ sw     $t0, 0x14($sp)
/* 16B8 */ sw     $s2, 0x10($sp)
/* 16BC */ swc1   $f8, 0xC4($sp)
/* 16C0 */ sub.s  $f6, $f18, $f4
/* 16C4 */ jalr   $t9
/* 16C8 */ swc1   $f6, 0x104($sp)
/* 16CC */ beqz   $v0, .L1774
/* 16D0 */ lw     $gp, 0x50($sp)
/* 16D4 */ lwc1   $f10, 0x7C($s4)
/* 16D8 */ lwc1   $f16, 0x84($sp)
/* 16DC */ lwc1   $f4, 0x88($sp)
/* 16E0 */ or     $a0, $s0, $zero
/* 16E4 */ c.eq.s $f10, $f16
/* 16E8 */ nop
/* 16EC */ bc1f   .L173C
/* 16F0 */ nop
/* 16F4 */ lwc1   $f18, 0x80($s4)
/* 16F8 */ lwc1   $f8, 0x8C($sp)
/* 16FC */ c.eq.s $f18, $f4
/* 1700 */ nop
/* 1704 */ bc1f   .L173C
/* 1708 */ nop
/* 170C */ lwc1   $f6, 0x84($s4)
/* 1710 */ lwc1   $f16, 0x90($sp)
/* 1714 */ c.eq.s $f6, $f8
/* 1718 */ nop
/* 171C */ bc1f   .L173C
/* 1720 */ nop
/* 1724 */ lwc1   $f10, 0x88($s4)
/* 1728 */ lwc1   $f18, 0xFC($sp)
/* 172C */ c.eq.s $f10, $f16
/* 1730 */ nop
/* 1734 */ bc1tl  .L1760
/* 1738 */ swc1   $f18, 0xC($s0)
.L173C:
/* 173C */ lw     $t9, GOT_text($gp)
/* 1740 */ or     $a1, $s4, $zero
/* 1744 */ or     $a2, $s2, $zero
/* 1748 */ addiu  $t9, $t9, %lo(Skeetla_attachToSurface)
/* 174C */ jalr   $t9
/* 1750 */ or     $a3, $s3, $zero
/* 1754 */ b      .L189C
/* 1758 */ lw     $gp, 0x50($sp)
/* 175C */ swc1   $f18, 0xC($s0)
.L1760:
/* 1760 */ lwc1   $f4, 0x100($sp)
/* 1764 */ swc1   $f4, 0x10($s0)
/* 1768 */ lwc1   $f6, 0x104($sp)
/* 176C */ b      .L189C
/* 1770 */ swc1   $f6, 0x14($s0)
.L1774:
/* 1774 */ lwc1   $f8, 0xFC($sp)
/* 1778 */ lwc1   $f10, 0x100($sp)
/* 177C */ lwc1   $f16, 0x104($sp)
/* 1780 */ swc1   $f8, 0x108($sp)
/* 1784 */ swc1   $f10, 0x10C($sp)
/* 1788 */ swc1   $f16, 0x110($sp)
/* 178C */ lwc1   $f18, 0x24($s0)
/* 1790 */ lw     $t9, GOT_vec3fNormalise($gp)
/* 1794 */ or     $a0, $s3, $zero
/* 1798 */ neg.s  $f4, $f18
/* 179C */ swc1   $f4, 0xFC($sp)
/* 17A0 */ lwc1   $f6, 0x28($s0)
/* 17A4 */ neg.s  $f8, $f6
/* 17A8 */ swc1   $f8, 0x100($sp)
/* 17AC */ lwc1   $f10, 0x2C($s0)
/* 17B0 */ neg.s  $f16, $f10
/* 17B4 */ jalr   $t9
/* 17B8 */ swc1   $f16, 0x104($sp)
/* 17BC */ lui    $at, 0x4120
/* 17C0 */ mtc1   $at, $f2
/* 17C4 */ lwc1   $f18, 0xFC($sp)
/* 17C8 */ lwc1   $f6, 0x108($sp)
/* 17CC */ lwc1   $f10, 0x100($sp)
/* 17D0 */ mul.s  $f4, $f18, $f2
/* 17D4 */ lwc1   $f18, 0x10C($sp)
/* 17D8 */ lw     $gp, 0x50($sp)
/* 17DC */ mul.s  $f16, $f10, $f2
/* 17E0 */ lwc1   $f10, 0x110($sp)
/* 17E4 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 17E8 */ addiu  $t1, $zero, 0x3
/* 17EC */ addiu  $t2, $zero, 0x20
/* 17F0 */ add.s  $f8, $f4, $f6
/* 17F4 */ lwc1   $f6, 0x104($sp)
/* 17F8 */ sb     $t1, 0xD8($sp)
/* 17FC */ add.s  $f4, $f16, $f18
/* 1800 */ swc1   $f8, 0xFC($sp)
/* 1804 */ mul.s  $f8, $f6, $f2
/* 1808 */ mtc1   $zero, $f18
/* 180C */ swc1   $f4, 0x100($sp)
/* 1810 */ sw     $t2, 0x14($sp)
/* 1814 */ or     $a0, $s0, $zero
/* 1818 */ or     $a1, $s5, $zero
/* 181C */ or     $a2, $s3, $zero
/* 1820 */ add.s  $f16, $f8, $f10
/* 1824 */ addiu  $a3, $zero, 0x1
/* 1828 */ sw     $s2, 0x10($sp)
/* 182C */ swc1   $f18, 0xC4($sp)
/* 1830 */ jalr   $t9
/* 1834 */ swc1   $f16, 0x104($sp)
/* 1838 */ beqz   $v0, .L1864
/* 183C */ lw     $gp, 0x50($sp)
/* 1840 */ lw     $t9, GOT_text($gp)
/* 1844 */ or     $a0, $s0, $zero
/* 1848 */ or     $a1, $s4, $zero
/* 184C */ addiu  $t9, $t9, %lo(Skeetla_attachToSurface)
/* 1850 */ or     $a2, $s2, $zero
/* 1854 */ jalr   $t9
/* 1858 */ or     $a3, $s3, $zero
/* 185C */ b      .L189C
/* 1860 */ lw     $gp, 0x50($sp)
.L1864:
/* 1864 */ lui    $at, 0x40C0
/* 1868 */ mtc1   $at, $f0
/* 186C */ lwc1   $f4, 0x7C($s4)
/* 1870 */ mul.s  $f6, $f4, $f0
/* 1874 */ swc1   $f6, 0x24($s0)
/* 1878 */ lwc1   $f8, 0x80($s4)
/* 187C */ mul.s  $f10, $f8, $f0
/* 1880 */ swc1   $f10, 0x28($s0)
/* 1884 */ lwc1   $f16, 0x84($s4)
/* 1888 */ mul.s  $f18, $f16, $f0
/* 188C */ swc1   $f18, 0x2C($s0)
/* 1890 */ lbu    $t4, 0x92($s4)
/* 1894 */ ori    $t5, $t4, 0x4
/* 1898 */ sb     $t5, 0x92($s4)
.L189C:
/* 189C */ lbu    $t7, 0x92($s4)
/* 18A0 */ ori    $t8, $t7, 0x8
/* 18A4 */ sb     $t8, 0x92($s4)
/* 18A8 */ lw     $ra, 0x54($sp)
/* 18AC */ ldc1   $f20, 0x20($sp)
/* 18B0 */ ldc1   $f22, 0x28($sp)
/* 18B4 */ ldc1   $f24, 0x30($sp)
/* 18B8 */ lw     $s0, 0x38($sp)
/* 18BC */ lw     $s1, 0x3C($sp)
/* 18C0 */ lw     $s2, 0x40($sp)
/* 18C4 */ lw     $s3, 0x44($sp)
/* 18C8 */ lw     $s4, 0x48($sp)
/* 18CC */ lw     $s5, 0x4C($sp)
/* 18D0 */ jr     $ra
/* 18D4 */ addiu  $sp, $sp, 0x128

# moves on the six faces of its wall box, changes face at an allowed edge and sets the angles
glabel Skeetla_crawlInBox
/* 18D8 */ lui    $gp, 0x0
/* 18DC */ ori    $gp, $gp, 0x0
/* 18E0 */ nop
/* 18E4 */ addiu  $sp, $sp, -0x20
/* 18E8 */ sw     $s0, 0x14($sp)
/* 18EC */ or     $s0, $a1, $zero
/* 18F0 */ sw     $ra, 0x1C($sp)
/* 18F4 */ sw     $gp, 0x18($sp)
/* 18F8 */ lw     $t9, GOT_objMove($gp)
/* 18FC */ lw     $a1, 0x24($a0)
/* 1900 */ lw     $a2, 0x28($a0)
/* 1904 */ lw     $a3, 0x2C($a0)
/* 1908 */ jalr   $t9
/* 190C */ sw     $a0, 0x20($sp)
/* 1910 */ lbu    $v1, 0x90($s0)
/* 1914 */ lw     $gp, 0x18($sp)
/* 1918 */ lw     $a0, 0x20($sp)
/* 191C */ sltiu  $at, $v1, 0x6
/* 1920 */ beql   $at, $zero, .L2054
/* 1924 */ sltiu  $at, $v1, 0x6
/* 1928 */ lw     $at, GOT_ro($gp)
/* 192C */ sll    $t6, $v1, 2
/* 1930 */ addu   $at, $at, $t6
/* 1934 */ lw     $t6, %lo(jtbl_24)($at)
/* 1938 */ addu   $t6, $t6, $gp
/* 193C */ jr     $t6
/* 1940 */ nop
.L1944:
/* 1944 */ lwc1   $f0, 0x10($a0)
/* 1948 */ lwc1   $f2, 0x5C($s0)
/* 194C */ c.lt.s $f0, $f2
/* 1950 */ nop
/* 1954 */ bc1fl  .L1998
/* 1958 */ lwc1   $f2, 0x58($s0)
/* 195C */ swc1   $f2, 0x10($a0)
/* 1960 */ lbu    $t7, 0x91($s0)
/* 1964 */ mtc1   $zero, $f8
/* 1968 */ andi   $t8, $t7, 0x20
/* 196C */ beql   $t8, $zero, .L198C
/* 1970 */ swc1   $f8, 0x28($a0)
/* 1974 */ lwc1   $f4, 0x28($a0)
/* 1978 */ addiu  $t9, $zero, 0x5
/* 197C */ neg.s  $f6, $f4
/* 1980 */ swc1   $f6, 0x24($a0)
/* 1984 */ sb     $t9, 0x90($s0)
/* 1988 */ swc1   $f8, 0x28($a0)
.L198C:
/* 198C */ b      .L2050
/* 1990 */ lbu    $v1, 0x90($s0)
/* 1994 */ lwc1   $f2, 0x58($s0)
.L1998:
/* 1998 */ c.lt.s $f2, $f0
/* 199C */ nop
/* 19A0 */ bc1fl  .L19E0
/* 19A4 */ lwc1   $f0, 0x50($s0)
/* 19A8 */ swc1   $f2, 0x10($a0)
/* 19AC */ lbu    $t0, 0x91($s0)
/* 19B0 */ mtc1   $zero, $f16
/* 19B4 */ andi   $t1, $t0, 0x10
/* 19B8 */ beql   $t1, $zero, .L19D4
/* 19BC */ swc1   $f16, 0x28($a0)
/* 19C0 */ lwc1   $f10, 0x28($a0)
/* 19C4 */ addiu  $t2, $zero, 0x4
/* 19C8 */ swc1   $f10, 0x24($a0)
/* 19CC */ sb     $t2, 0x90($s0)
/* 19D0 */ swc1   $f16, 0x28($a0)
.L19D4:
/* 19D4 */ b      .L2050
/* 19D8 */ lbu    $v1, 0x90($s0)
/* 19DC */ lwc1   $f0, 0x50($s0)
.L19E0:
/* 19E0 */ lwc1   $f2, 0x14($a0)
/* 19E4 */ c.lt.s $f0, $f2
/* 19E8 */ nop
/* 19EC */ bc1fl  .L1A2C
/* 19F0 */ lwc1   $f0, 0x54($s0)
/* 19F4 */ swc1   $f0, 0x14($a0)
/* 19F8 */ lbu    $t3, 0x91($s0)
/* 19FC */ mtc1   $zero, $f4
/* 1A00 */ andi   $t4, $t3, 0x4
/* 1A04 */ beql   $t4, $zero, .L1A20
/* 1A08 */ swc1   $f4, 0x2C($a0)
/* 1A0C */ lwc1   $f18, 0x2C($a0)
/* 1A10 */ addiu  $t5, $zero, 0x2
/* 1A14 */ swc1   $f18, 0x24($a0)
/* 1A18 */ sb     $t5, 0x90($s0)
/* 1A1C */ swc1   $f4, 0x2C($a0)
.L1A20:
/* 1A20 */ b      .L2050
/* 1A24 */ lbu    $v1, 0x90($s0)
/* 1A28 */ lwc1   $f0, 0x54($s0)
.L1A2C:
/* 1A2C */ c.lt.s $f2, $f0
/* 1A30 */ nop
/* 1A34 */ bc1fl  .L2054
/* 1A38 */ sltiu  $at, $v1, 0x6
/* 1A3C */ swc1   $f0, 0x14($a0)
/* 1A40 */ lbu    $t6, 0x91($s0)
/* 1A44 */ mtc1   $zero, $f10
/* 1A48 */ andi   $t7, $t6, 0x8
/* 1A4C */ beql   $t7, $zero, .L1A6C
/* 1A50 */ swc1   $f10, 0x2C($a0)
/* 1A54 */ lwc1   $f6, 0x2C($a0)
/* 1A58 */ addiu  $t8, $zero, 0x3
/* 1A5C */ neg.s  $f8, $f6
/* 1A60 */ swc1   $f8, 0x24($a0)
/* 1A64 */ sb     $t8, 0x90($s0)
/* 1A68 */ swc1   $f10, 0x2C($a0)
.L1A6C:
/* 1A6C */ b      .L2050
/* 1A70 */ lbu    $v1, 0x90($s0)
.L1A74:
/* 1A74 */ lwc1   $f0, 0x10($a0)
/* 1A78 */ lwc1   $f2, 0x5C($s0)
/* 1A7C */ c.lt.s $f0, $f2
/* 1A80 */ nop
/* 1A84 */ bc1fl  .L1AC4
/* 1A88 */ lwc1   $f2, 0x58($s0)
/* 1A8C */ swc1   $f2, 0x10($a0)
/* 1A90 */ lbu    $t9, 0x91($s0)
/* 1A94 */ mtc1   $zero, $f18
/* 1A98 */ andi   $t0, $t9, 0x20
/* 1A9C */ beql   $t0, $zero, .L1AB8
/* 1AA0 */ swc1   $f18, 0x28($a0)
/* 1AA4 */ lwc1   $f16, 0x28($a0)
/* 1AA8 */ addiu  $t1, $zero, 0x5
/* 1AAC */ swc1   $f16, 0x24($a0)
/* 1AB0 */ sb     $t1, 0x90($s0)
/* 1AB4 */ swc1   $f18, 0x28($a0)
.L1AB8:
/* 1AB8 */ b      .L2050
/* 1ABC */ lbu    $v1, 0x90($s0)
/* 1AC0 */ lwc1   $f2, 0x58($s0)
.L1AC4:
/* 1AC4 */ c.lt.s $f2, $f0
/* 1AC8 */ nop
/* 1ACC */ bc1fl  .L1B10
/* 1AD0 */ lwc1   $f0, 0x50($s0)
/* 1AD4 */ swc1   $f2, 0x10($a0)
/* 1AD8 */ lbu    $t2, 0x91($s0)
/* 1ADC */ mtc1   $zero, $f8
/* 1AE0 */ andi   $t3, $t2, 0x10
/* 1AE4 */ beql   $t3, $zero, .L1B04
/* 1AE8 */ swc1   $f8, 0x28($a0)
/* 1AEC */ lwc1   $f4, 0x28($a0)
/* 1AF0 */ addiu  $t4, $zero, 0x4
/* 1AF4 */ neg.s  $f6, $f4
/* 1AF8 */ swc1   $f6, 0x24($a0)
/* 1AFC */ sb     $t4, 0x90($s0)
/* 1B00 */ swc1   $f8, 0x28($a0)
.L1B04:
/* 1B04 */ b      .L2050
/* 1B08 */ lbu    $v1, 0x90($s0)
/* 1B0C */ lwc1   $f0, 0x50($s0)
.L1B10:
/* 1B10 */ lwc1   $f2, 0x14($a0)
/* 1B14 */ c.lt.s $f0, $f2
/* 1B18 */ nop
/* 1B1C */ bc1fl  .L1B60
/* 1B20 */ lwc1   $f0, 0x54($s0)
/* 1B24 */ swc1   $f0, 0x14($a0)
/* 1B28 */ lbu    $t5, 0x91($s0)
/* 1B2C */ mtc1   $zero, $f18
/* 1B30 */ andi   $t6, $t5, 0x4
/* 1B34 */ beql   $t6, $zero, .L1B54
/* 1B38 */ swc1   $f18, 0x2C($a0)
/* 1B3C */ lwc1   $f10, 0x2C($a0)
/* 1B40 */ addiu  $t7, $zero, 0x2
/* 1B44 */ neg.s  $f16, $f10
/* 1B48 */ swc1   $f16, 0x24($a0)
/* 1B4C */ sb     $t7, 0x90($s0)
/* 1B50 */ swc1   $f18, 0x2C($a0)
.L1B54:
/* 1B54 */ b      .L2050
/* 1B58 */ lbu    $v1, 0x90($s0)
/* 1B5C */ lwc1   $f0, 0x54($s0)
.L1B60:
/* 1B60 */ c.lt.s $f2, $f0
/* 1B64 */ nop
/* 1B68 */ bc1fl  .L2054
/* 1B6C */ sltiu  $at, $v1, 0x6
/* 1B70 */ swc1   $f0, 0x14($a0)
/* 1B74 */ lbu    $t8, 0x91($s0)
/* 1B78 */ mtc1   $zero, $f6
/* 1B7C */ andi   $t9, $t8, 0x8
/* 1B80 */ beql   $t9, $zero, .L1B9C
/* 1B84 */ swc1   $f6, 0x2C($a0)
/* 1B88 */ lwc1   $f4, 0x2C($a0)
/* 1B8C */ addiu  $t0, $zero, 0x3
/* 1B90 */ swc1   $f4, 0x24($a0)
/* 1B94 */ sb     $t0, 0x90($s0)
/* 1B98 */ swc1   $f6, 0x2C($a0)
.L1B9C:
/* 1B9C */ b      .L2050
/* 1BA0 */ lbu    $v1, 0x90($s0)
.L1BA4:
/* 1BA4 */ lwc1   $f0, 0xC($a0)
/* 1BA8 */ lwc1   $f2, 0x48($s0)
/* 1BAC */ c.lt.s $f0, $f2
/* 1BB0 */ nop
/* 1BB4 */ bc1fl  .L1BF0
/* 1BB8 */ lwc1   $f2, 0x4C($s0)
/* 1BBC */ swc1   $f2, 0xC($a0)
/* 1BC0 */ lbu    $t1, 0x91($s0)
/* 1BC4 */ mtc1   $zero, $f10
/* 1BC8 */ andi   $t2, $t1, 0x1
/* 1BCC */ beql   $t2, $zero, .L1BE4
/* 1BD0 */ swc1   $f10, 0x24($a0)
/* 1BD4 */ lwc1   $f8, 0x24($a0)
/* 1BD8 */ swc1   $f8, 0x2C($a0)
/* 1BDC */ sb     $zero, 0x90($s0)
/* 1BE0 */ swc1   $f10, 0x24($a0)
.L1BE4:
/* 1BE4 */ b      .L2050
/* 1BE8 */ lbu    $v1, 0x90($s0)
/* 1BEC */ lwc1   $f2, 0x4C($s0)
.L1BF0:
/* 1BF0 */ c.lt.s $f2, $f0
/* 1BF4 */ nop
/* 1BF8 */ bc1fl  .L1C3C
/* 1BFC */ lwc1   $f0, 0x10($a0)
/* 1C00 */ swc1   $f2, 0xC($a0)
/* 1C04 */ lbu    $t3, 0x91($s0)
/* 1C08 */ mtc1   $zero, $f4
/* 1C0C */ andi   $t4, $t3, 0x2
/* 1C10 */ beql   $t4, $zero, .L1C30
/* 1C14 */ swc1   $f4, 0x24($a0)
/* 1C18 */ lwc1   $f16, 0x24($a0)
/* 1C1C */ addiu  $t5, $zero, 0x1
/* 1C20 */ neg.s  $f18, $f16
/* 1C24 */ swc1   $f18, 0x2C($a0)
/* 1C28 */ sb     $t5, 0x90($s0)
/* 1C2C */ swc1   $f4, 0x24($a0)
.L1C30:
/* 1C30 */ b      .L2050
/* 1C34 */ lbu    $v1, 0x90($s0)
/* 1C38 */ lwc1   $f0, 0x10($a0)
.L1C3C:
/* 1C3C */ lwc1   $f2, 0x5C($s0)
/* 1C40 */ c.lt.s $f0, $f2
/* 1C44 */ nop
/* 1C48 */ bc1fl  .L1C88
/* 1C4C */ lwc1   $f2, 0x58($s0)
/* 1C50 */ swc1   $f2, 0x10($a0)
/* 1C54 */ lbu    $t6, 0x91($s0)
/* 1C58 */ mtc1   $zero, $f8
/* 1C5C */ andi   $t7, $t6, 0x20
/* 1C60 */ beql   $t7, $zero, .L1C7C
/* 1C64 */ swc1   $f8, 0x28($a0)
/* 1C68 */ lwc1   $f6, 0x28($a0)
/* 1C6C */ addiu  $t8, $zero, 0x5
/* 1C70 */ swc1   $f6, 0x2C($a0)
/* 1C74 */ sb     $t8, 0x90($s0)
/* 1C78 */ swc1   $f8, 0x28($a0)
.L1C7C:
/* 1C7C */ b      .L2050
/* 1C80 */ lbu    $v1, 0x90($s0)
/* 1C84 */ lwc1   $f2, 0x58($s0)
.L1C88:
/* 1C88 */ c.lt.s $f2, $f0
/* 1C8C */ nop
/* 1C90 */ bc1fl  .L2054
/* 1C94 */ sltiu  $at, $v1, 0x6
/* 1C98 */ swc1   $f2, 0x10($a0)
/* 1C9C */ lbu    $t9, 0x91($s0)
/* 1CA0 */ mtc1   $zero, $f18
/* 1CA4 */ andi   $t0, $t9, 0x10
/* 1CA8 */ beql   $t0, $zero, .L1CC8
/* 1CAC */ swc1   $f18, 0x28($a0)
/* 1CB0 */ lwc1   $f10, 0x28($a0)
/* 1CB4 */ addiu  $t1, $zero, 0x4
/* 1CB8 */ neg.s  $f16, $f10
/* 1CBC */ swc1   $f16, 0x2C($a0)
/* 1CC0 */ sb     $t1, 0x90($s0)
/* 1CC4 */ swc1   $f18, 0x28($a0)
.L1CC8:
/* 1CC8 */ b      .L2050
/* 1CCC */ lbu    $v1, 0x90($s0)
.L1CD0:
/* 1CD0 */ lwc1   $f0, 0xC($a0)
/* 1CD4 */ lwc1   $f2, 0x48($s0)
/* 1CD8 */ c.lt.s $f0, $f2
/* 1CDC */ nop
/* 1CE0 */ bc1fl  .L1D20
/* 1CE4 */ lwc1   $f2, 0x4C($s0)
/* 1CE8 */ swc1   $f2, 0xC($a0)
/* 1CEC */ lbu    $t2, 0x91($s0)
/* 1CF0 */ mtc1   $zero, $f8
/* 1CF4 */ andi   $t3, $t2, 0x1
/* 1CF8 */ beql   $t3, $zero, .L1D14
/* 1CFC */ swc1   $f8, 0x24($a0)
/* 1D00 */ lwc1   $f4, 0x24($a0)
/* 1D04 */ neg.s  $f6, $f4
/* 1D08 */ swc1   $f6, 0x2C($a0)
/* 1D0C */ sb     $zero, 0x90($s0)
/* 1D10 */ swc1   $f8, 0x24($a0)
.L1D14:
/* 1D14 */ b      .L2050
/* 1D18 */ lbu    $v1, 0x90($s0)
/* 1D1C */ lwc1   $f2, 0x4C($s0)
.L1D20:
/* 1D20 */ c.lt.s $f2, $f0
/* 1D24 */ nop
/* 1D28 */ bc1fl  .L1D68
/* 1D2C */ lwc1   $f0, 0x10($a0)
/* 1D30 */ swc1   $f2, 0xC($a0)
/* 1D34 */ lbu    $t4, 0x91($s0)
/* 1D38 */ mtc1   $zero, $f16
/* 1D3C */ andi   $t5, $t4, 0x2
/* 1D40 */ beql   $t5, $zero, .L1D5C
/* 1D44 */ swc1   $f16, 0x24($a0)
/* 1D48 */ lwc1   $f10, 0x24($a0)
/* 1D4C */ addiu  $t6, $zero, 0x1
/* 1D50 */ swc1   $f10, 0x2C($a0)
/* 1D54 */ sb     $t6, 0x90($s0)
/* 1D58 */ swc1   $f16, 0x24($a0)
.L1D5C:
/* 1D5C */ b      .L2050
/* 1D60 */ lbu    $v1, 0x90($s0)
/* 1D64 */ lwc1   $f0, 0x10($a0)
.L1D68:
/* 1D68 */ lwc1   $f2, 0x5C($s0)
/* 1D6C */ c.lt.s $f0, $f2
/* 1D70 */ nop
/* 1D74 */ bc1fl  .L1DB8
/* 1D78 */ lwc1   $f2, 0x58($s0)
/* 1D7C */ swc1   $f2, 0x10($a0)
/* 1D80 */ lbu    $t7, 0x91($s0)
/* 1D84 */ mtc1   $zero, $f6
/* 1D88 */ andi   $t8, $t7, 0x20
/* 1D8C */ beql   $t8, $zero, .L1DAC
/* 1D90 */ swc1   $f6, 0x28($a0)
/* 1D94 */ lwc1   $f18, 0x28($a0)
/* 1D98 */ addiu  $t9, $zero, 0x5
/* 1D9C */ neg.s  $f4, $f18
/* 1DA0 */ swc1   $f4, 0x2C($a0)
/* 1DA4 */ sb     $t9, 0x90($s0)
/* 1DA8 */ swc1   $f6, 0x28($a0)
.L1DAC:
/* 1DAC */ b      .L2050
/* 1DB0 */ lbu    $v1, 0x90($s0)
/* 1DB4 */ lwc1   $f2, 0x58($s0)
.L1DB8:
/* 1DB8 */ c.lt.s $f2, $f0
/* 1DBC */ nop
/* 1DC0 */ bc1fl  .L2054
/* 1DC4 */ sltiu  $at, $v1, 0x6
/* 1DC8 */ swc1   $f2, 0x10($a0)
/* 1DCC */ lbu    $t0, 0x91($s0)
/* 1DD0 */ mtc1   $zero, $f10
/* 1DD4 */ andi   $t1, $t0, 0x10
/* 1DD8 */ beql   $t1, $zero, .L1DF4
/* 1DDC */ swc1   $f10, 0x28($a0)
/* 1DE0 */ lwc1   $f8, 0x28($a0)
/* 1DE4 */ addiu  $t2, $zero, 0x4
/* 1DE8 */ swc1   $f8, 0x2C($a0)
/* 1DEC */ sb     $t2, 0x90($s0)
/* 1DF0 */ swc1   $f10, 0x28($a0)
.L1DF4:
/* 1DF4 */ b      .L2050
/* 1DF8 */ lbu    $v1, 0x90($s0)
.L1DFC:
/* 1DFC */ lwc1   $f0, 0xC($a0)
/* 1E00 */ lwc1   $f2, 0x48($s0)
/* 1E04 */ c.lt.s $f0, $f2
/* 1E08 */ nop
/* 1E0C */ bc1fl  .L1E4C
/* 1E10 */ lwc1   $f2, 0x4C($s0)
/* 1E14 */ swc1   $f2, 0xC($a0)
/* 1E18 */ lbu    $t3, 0x91($s0)
/* 1E1C */ mtc1   $zero, $f4
/* 1E20 */ andi   $t4, $t3, 0x1
/* 1E24 */ beql   $t4, $zero, .L1E40
/* 1E28 */ swc1   $f4, 0x24($a0)
/* 1E2C */ lwc1   $f16, 0x24($a0)
/* 1E30 */ neg.s  $f18, $f16
/* 1E34 */ swc1   $f18, 0x28($a0)
/* 1E38 */ sb     $zero, 0x90($s0)
/* 1E3C */ swc1   $f4, 0x24($a0)
.L1E40:
/* 1E40 */ b      .L2050
/* 1E44 */ lbu    $v1, 0x90($s0)
/* 1E48 */ lwc1   $f2, 0x4C($s0)
.L1E4C:
/* 1E4C */ c.lt.s $f2, $f0
/* 1E50 */ nop
/* 1E54 */ bc1fl  .L1E94
/* 1E58 */ lwc1   $f0, 0x50($s0)
/* 1E5C */ swc1   $f2, 0xC($a0)
/* 1E60 */ lbu    $t5, 0x91($s0)
/* 1E64 */ mtc1   $zero, $f8
/* 1E68 */ andi   $t6, $t5, 0x2
/* 1E6C */ beql   $t6, $zero, .L1E88
/* 1E70 */ swc1   $f8, 0x24($a0)
/* 1E74 */ lwc1   $f6, 0x24($a0)
/* 1E78 */ addiu  $t7, $zero, 0x1
/* 1E7C */ swc1   $f6, 0x28($a0)
/* 1E80 */ sb     $t7, 0x90($s0)
/* 1E84 */ swc1   $f8, 0x24($a0)
.L1E88:
/* 1E88 */ b      .L2050
/* 1E8C */ lbu    $v1, 0x90($s0)
/* 1E90 */ lwc1   $f0, 0x50($s0)
.L1E94:
/* 1E94 */ lwc1   $f2, 0x14($a0)
/* 1E98 */ c.lt.s $f0, $f2
/* 1E9C */ nop
/* 1EA0 */ bc1fl  .L1EE0
/* 1EA4 */ lwc1   $f0, 0x54($s0)
/* 1EA8 */ swc1   $f0, 0x14($a0)
/* 1EAC */ lbu    $t8, 0x91($s0)
/* 1EB0 */ mtc1   $zero, $f16
/* 1EB4 */ andi   $t9, $t8, 0x4
/* 1EB8 */ beql   $t9, $zero, .L1ED4
/* 1EBC */ swc1   $f16, 0x2C($a0)
/* 1EC0 */ lwc1   $f10, 0x2C($a0)
/* 1EC4 */ addiu  $t0, $zero, 0x2
/* 1EC8 */ swc1   $f10, 0x28($a0)
/* 1ECC */ sb     $t0, 0x90($s0)
/* 1ED0 */ swc1   $f16, 0x2C($a0)
.L1ED4:
/* 1ED4 */ b      .L2050
/* 1ED8 */ lbu    $v1, 0x90($s0)
/* 1EDC */ lwc1   $f0, 0x54($s0)
.L1EE0:
/* 1EE0 */ c.lt.s $f2, $f0
/* 1EE4 */ nop
/* 1EE8 */ bc1fl  .L2054
/* 1EEC */ sltiu  $at, $v1, 0x6
/* 1EF0 */ swc1   $f0, 0x14($a0)
/* 1EF4 */ lbu    $t1, 0x91($s0)
/* 1EF8 */ mtc1   $zero, $f6
/* 1EFC */ andi   $t2, $t1, 0x8
/* 1F00 */ beql   $t2, $zero, .L1F20
/* 1F04 */ swc1   $f6, 0x2C($a0)
/* 1F08 */ lwc1   $f18, 0x2C($a0)
/* 1F0C */ addiu  $t3, $zero, 0x3
/* 1F10 */ neg.s  $f4, $f18
/* 1F14 */ swc1   $f4, 0x28($a0)
/* 1F18 */ sb     $t3, 0x90($s0)
/* 1F1C */ swc1   $f6, 0x2C($a0)
.L1F20:
/* 1F20 */ b      .L2050
/* 1F24 */ lbu    $v1, 0x90($s0)
.L1F28:
/* 1F28 */ lwc1   $f0, 0xC($a0)
/* 1F2C */ lwc1   $f2, 0x48($s0)
/* 1F30 */ c.lt.s $f0, $f2
/* 1F34 */ nop
/* 1F38 */ bc1fl  .L1F74
/* 1F3C */ lwc1   $f2, 0x4C($s0)
/* 1F40 */ swc1   $f2, 0xC($a0)
/* 1F44 */ lbu    $t4, 0x91($s0)
/* 1F48 */ mtc1   $zero, $f10
/* 1F4C */ andi   $t5, $t4, 0x1
/* 1F50 */ beql   $t5, $zero, .L1F68
/* 1F54 */ swc1   $f10, 0x24($a0)
/* 1F58 */ lwc1   $f8, 0x24($a0)
/* 1F5C */ swc1   $f8, 0x28($a0)
/* 1F60 */ sb     $zero, 0x90($s0)
/* 1F64 */ swc1   $f10, 0x24($a0)
.L1F68:
/* 1F68 */ b      .L2050
/* 1F6C */ lbu    $v1, 0x90($s0)
/* 1F70 */ lwc1   $f2, 0x4C($s0)
.L1F74:
/* 1F74 */ c.lt.s $f2, $f0
/* 1F78 */ nop
/* 1F7C */ bc1fl  .L1FC0
/* 1F80 */ lwc1   $f0, 0x50($s0)
/* 1F84 */ swc1   $f2, 0xC($a0)
/* 1F88 */ lbu    $t6, 0x91($s0)
/* 1F8C */ mtc1   $zero, $f4
/* 1F90 */ andi   $t7, $t6, 0x2
/* 1F94 */ beql   $t7, $zero, .L1FB4
/* 1F98 */ swc1   $f4, 0x24($a0)
/* 1F9C */ lwc1   $f16, 0x24($a0)
/* 1FA0 */ addiu  $t8, $zero, 0x1
/* 1FA4 */ neg.s  $f18, $f16
/* 1FA8 */ swc1   $f18, 0x28($a0)
/* 1FAC */ sb     $t8, 0x90($s0)
/* 1FB0 */ swc1   $f4, 0x24($a0)
.L1FB4:
/* 1FB4 */ b      .L2050
/* 1FB8 */ lbu    $v1, 0x90($s0)
/* 1FBC */ lwc1   $f0, 0x50($s0)
.L1FC0:
/* 1FC0 */ lwc1   $f2, 0x14($a0)
/* 1FC4 */ c.lt.s $f0, $f2
/* 1FC8 */ nop
/* 1FCC */ bc1fl  .L2010
/* 1FD0 */ lwc1   $f0, 0x54($s0)
/* 1FD4 */ swc1   $f0, 0x14($a0)
/* 1FD8 */ lbu    $t9, 0x91($s0)
/* 1FDC */ mtc1   $zero, $f10
/* 1FE0 */ andi   $t0, $t9, 0x4
/* 1FE4 */ beql   $t0, $zero, .L2004
/* 1FE8 */ swc1   $f10, 0x2C($a0)
/* 1FEC */ lwc1   $f6, 0x2C($a0)
/* 1FF0 */ addiu  $t1, $zero, 0x2
/* 1FF4 */ neg.s  $f8, $f6
/* 1FF8 */ swc1   $f8, 0x28($a0)
/* 1FFC */ sb     $t1, 0x90($s0)
/* 2000 */ swc1   $f10, 0x2C($a0)
.L2004:
/* 2004 */ b      .L2050
/* 2008 */ lbu    $v1, 0x90($s0)
/* 200C */ lwc1   $f0, 0x54($s0)
.L2010:
/* 2010 */ c.lt.s $f2, $f0
/* 2014 */ nop
/* 2018 */ bc1fl  .L2054
/* 201C */ sltiu  $at, $v1, 0x6
/* 2020 */ swc1   $f0, 0x14($a0)
/* 2024 */ lbu    $t2, 0x91($s0)
/* 2028 */ mtc1   $zero, $f18
/* 202C */ andi   $t3, $t2, 0x8
/* 2030 */ beql   $t3, $zero, .L204C
/* 2034 */ swc1   $f18, 0x2C($a0)
/* 2038 */ lwc1   $f16, 0x2C($a0)
/* 203C */ addiu  $t4, $zero, 0x3
/* 2040 */ swc1   $f16, 0x28($a0)
/* 2044 */ sb     $t4, 0x90($s0)
/* 2048 */ swc1   $f18, 0x2C($a0)
.L204C:
/* 204C */ lbu    $v1, 0x90($s0)
.L2050:
/* 2050 */ sltiu  $at, $v1, 0x6
.L2054:
/* 2054 */ beql   $at, $zero, .L21B8
/* 2058 */ lw     $ra, 0x1C($sp)
/* 205C */ lw     $at, GOT_ro($gp)
/* 2060 */ sll    $t5, $v1, 2
/* 2064 */ addu   $at, $at, $t5
/* 2068 */ lw     $t5, %lo(jtbl_3C)($at)
/* 206C */ addu   $t5, $t5, $gp
/* 2070 */ jr     $t5
/* 2074 */ nop
.L2078:
/* 2078 */ sh     $zero, 0x0($a0)
/* 207C */ lw     $t9, GOT_arctan2Table($gp)
/* 2080 */ lwc1   $f12, 0x2C($a0)
/* 2084 */ lwc1   $f14, 0x28($a0)
/* 2088 */ jalr   $t9
/* 208C */ sw     $a0, 0x20($sp)
/* 2090 */ lw     $a0, 0x20($sp)
/* 2094 */ lw     $gp, 0x18($sp)
/* 2098 */ addiu  $t6, $v0, 0x4000
/* 209C */ addiu  $t7, $zero, -0x4000
/* 20A0 */ sh     $t6, 0x2($a0)
/* 20A4 */ b      .L21B4
/* 20A8 */ sh     $t7, 0x4($a0)
.L20AC:
/* 20AC */ sh     $zero, 0x0($a0)
/* 20B0 */ lw     $t9, GOT_arctan2Table($gp)
/* 20B4 */ lwc1   $f12, 0x2C($a0)
/* 20B8 */ lwc1   $f14, 0x28($a0)
/* 20BC */ jalr   $t9
/* 20C0 */ sw     $a0, 0x20($sp)
/* 20C4 */ lw     $a0, 0x20($sp)
/* 20C8 */ lw     $gp, 0x18($sp)
/* 20CC */ addiu  $s0, $zero, 0x4000
/* 20D0 */ addiu  $t8, $v0, 0x4000
/* 20D4 */ sh     $t8, 0x2($a0)
/* 20D8 */ b      .L21B4
/* 20DC */ sh     $s0, 0x4($a0)
.L20E0:
/* 20E0 */ addiu  $s0, $zero, 0x4000
/* 20E4 */ sh     $s0, 0x0($a0)
/* 20E8 */ lw     $t9, GOT_arctan2Table($gp)
/* 20EC */ lwc1   $f12, 0x24($a0)
/* 20F0 */ lwc1   $f14, 0x28($a0)
/* 20F4 */ jalr   $t9
/* 20F8 */ sw     $a0, 0x20($sp)
/* 20FC */ lw     $a0, 0x20($sp)
/* 2100 */ lw     $gp, 0x18($sp)
/* 2104 */ addiu  $t9, $v0, 0x4000
/* 2108 */ addiu  $t0, $zero, -0x4000
/* 210C */ sh     $t9, 0x2($a0)
/* 2110 */ b      .L21B4
/* 2114 */ sh     $t0, 0x4($a0)
.L2118:
/* 2118 */ addiu  $s0, $zero, 0x4000
/* 211C */ sh     $s0, 0x0($a0)
/* 2120 */ lw     $t9, GOT_arctan2Table($gp)
/* 2124 */ lwc1   $f12, 0x24($a0)
/* 2128 */ lwc1   $f14, 0x28($a0)
/* 212C */ jalr   $t9
/* 2130 */ sw     $a0, 0x20($sp)
/* 2134 */ lw     $a0, 0x20($sp)
/* 2138 */ lw     $gp, 0x18($sp)
/* 213C */ addiu  $t1, $v0, 0x4000
/* 2140 */ sh     $t1, 0x2($a0)
/* 2144 */ b      .L21B4
/* 2148 */ sh     $s0, 0x4($a0)
.L214C:
/* 214C */ lw     $t9, GOT_arctan2Table($gp)
/* 2150 */ lwc1   $f12, 0x24($a0)
/* 2154 */ lwc1   $f14, 0x2C($a0)
/* 2158 */ jalr   $t9
/* 215C */ sw     $a0, 0x20($sp)
/* 2160 */ lw     $a0, 0x20($sp)
/* 2164 */ lw     $gp, 0x18($sp)
/* 2168 */ ori    $at, $zero, 0x8000
/* 216C */ addu   $t2, $v0, $at
/* 2170 */ sh     $t2, 0x0($a0)
/* 2174 */ sh     $zero, 0x2($a0)
/* 2178 */ b      .L21B4
/* 217C */ sh     $zero, 0x4($a0)
.L2180:
/* 2180 */ lw     $t9, GOT_arctan2Table($gp)
/* 2184 */ lwc1   $f12, 0x24($a0)
/* 2188 */ lwc1   $f14, 0x2C($a0)
/* 218C */ jalr   $t9
/* 2190 */ sw     $a0, 0x20($sp)
/* 2194 */ lw     $a0, 0x20($sp)
/* 2198 */ lw     $gp, 0x18($sp)
/* 219C */ ori    $at, $zero, 0x8000
/* 21A0 */ addu   $t3, $v0, $at
/* 21A4 */ addiu  $t4, $zero, -0x8000
/* 21A8 */ sh     $t3, 0x0($a0)
/* 21AC */ sh     $zero, 0x2($a0)
/* 21B0 */ sh     $t4, 0x4($a0)
.L21B4:
/* 21B4 */ lw     $ra, 0x1C($sp)
.L21B8:
/* 21B8 */ lw     $s0, 0x14($sp)
/* 21BC */ addiu  $sp, $sp, 0x20
/* 21C0 */ jr     $ra
/* 21C4 */ nop

# gravity and drag until a sphere test hits the track, then attaches there
glabel Skeetla_fall
/* 21C8 */ lui    $gp, 0x0
/* 21CC */ ori    $gp, $gp, 0x0
/* 21D0 */ nop
/* 21D4 */ addiu  $sp, $sp, -0xC8
/* 21D8 */ lw     $at, GOT_ro($gp)
/* 21DC */ sw     $s0, 0x1C($sp)
/* 21E0 */ or     $s0, $a0, $zero
/* 21E4 */ sw     $ra, 0x24($sp)
/* 21E8 */ sw     $gp, 0x20($sp)
/* 21EC */ sw     $a1, 0xCC($sp)
/* 21F0 */ lwc1   $f0, %lo(ro_54)($at)
/* 21F4 */ lui    $at, 0x42C8
/* 21F8 */ mtc1   $at, $f4
/* 21FC */ lui    $at, 0x3F80
/* 2200 */ mtc1   $at, $f8
/* 2204 */ swc1   $f4, 0x28($sp)
/* 2208 */ lwc1   $f6, 0x28($s0)
/* 220C */ lwc1   $f16, 0x24($s0)
/* 2210 */ addiu  $t6, $zero, 0x3
/* 2214 */ sub.s  $f10, $f6, $f8
/* 2218 */ mul.s  $f18, $f16, $f0
/* 221C */ lwc1   $f8, 0x2C($s0)
/* 2220 */ lwc1   $f16, 0xC($s0)
/* 2224 */ swc1   $f10, 0x28($s0)
/* 2228 */ lwc1   $f4, 0x28($s0)
/* 222C */ addiu  $t7, $zero, 0x1
/* 2230 */ addiu  $a0, $sp, 0x44
/* 2234 */ mul.s  $f6, $f4, $f0
/* 2238 */ swc1   $f18, 0x24($s0)
/* 223C */ addiu  $a1, $sp, 0x38
/* 2240 */ mul.s  $f10, $f8, $f0
/* 2244 */ addiu  $a2, $sp, 0x2C
/* 2248 */ addiu  $a3, $sp, 0x28
/* 224C */ swc1   $f6, 0x28($s0)
/* 2250 */ swc1   $f10, 0x2C($s0)
/* 2254 */ swc1   $f16, 0x38($sp)
/* 2258 */ lwc1   $f18, 0x10($s0)
/* 225C */ lw     $t9, GOT_geomBoxOfSpheres($gp)
/* 2260 */ swc1   $f18, 0x3C($sp)
/* 2264 */ lwc1   $f4, 0x14($s0)
/* 2268 */ swc1   $f4, 0x40($sp)
/* 226C */ lwc1   $f8, 0x24($s0)
/* 2270 */ lwc1   $f6, 0xC($s0)
/* 2274 */ add.s  $f10, $f6, $f8
/* 2278 */ swc1   $f10, 0x2C($sp)
/* 227C */ lwc1   $f18, 0x28($s0)
/* 2280 */ lwc1   $f16, 0x10($s0)
/* 2284 */ add.s  $f4, $f16, $f18
/* 2288 */ mtc1   $zero, $f16
/* 228C */ swc1   $f4, 0x30($sp)
/* 2290 */ lwc1   $f8, 0x2C($s0)
/* 2294 */ lwc1   $f6, 0x14($s0)
/* 2298 */ sb     $t6, 0xB0($sp)
/* 229C */ sw     $t7, 0x10($sp)
/* 22A0 */ add.s  $f10, $f6, $f8
/* 22A4 */ swc1   $f16, 0x9C($sp)
/* 22A8 */ jalr   $t9
/* 22AC */ swc1   $f10, 0x34($sp)
/* 22B0 */ lw     $gp, 0x20($sp)
/* 22B4 */ or     $a0, $s0, $zero
/* 22B8 */ addiu  $a1, $sp, 0x44
/* 22BC */ lw     $t9, GOT_hitTrackCollect($gp)
/* 22C0 */ or     $a2, $zero, $zero
/* 22C4 */ jalr   $t9
/* 22C8 */ nop
/* 22CC */ lw     $gp, 0x20($sp)
/* 22D0 */ addiu  $t9, $zero, 0x20
/* 22D4 */ sw     $t9, 0x14($sp)
/* 22D8 */ lw     $t9, GOT_hitTrackMoveSpheres($gp)
/* 22DC */ addiu  $t8, $sp, 0x5C
/* 22E0 */ sw     $t8, 0x10($sp)
/* 22E4 */ or     $a0, $s0, $zero
/* 22E8 */ addiu  $a1, $sp, 0x38
/* 22EC */ addiu  $a2, $sp, 0x2C
/* 22F0 */ jalr   $t9
/* 22F4 */ addiu  $a3, $zero, 0x1
/* 22F8 */ beqz   $v0, .L2330
/* 22FC */ lw     $gp, 0x20($sp)
/* 2300 */ lw     $a1, 0xCC($sp)
/* 2304 */ lw     $t9, GOT_text($gp)
/* 2308 */ or     $a0, $s0, $zero
/* 230C */ lbu    $t0, 0x92($a1)
/* 2310 */ addiu  $t9, $t9, %lo(Skeetla_attachToSurface)
/* 2314 */ addiu  $a2, $sp, 0x5C
/* 2318 */ andi   $t1, $t0, 0xFFFB
/* 231C */ addiu  $a3, $sp, 0x2C
/* 2320 */ jalr   $t9
/* 2324 */ sb     $t1, 0x92($a1)
/* 2328 */ b      .L2348
/* 232C */ lw     $gp, 0x20($sp)
.L2330:
/* 2330 */ lwc1   $f18, 0x2C($sp)
/* 2334 */ swc1   $f18, 0xC($s0)
/* 2338 */ lwc1   $f4, 0x30($sp)
/* 233C */ swc1   $f4, 0x10($s0)
/* 2340 */ lwc1   $f6, 0x34($sp)
/* 2344 */ swc1   $f6, 0x14($s0)
.L2348:
/* 2348 */ lw     $ra, 0x24($sp)
/* 234C */ lw     $s0, 0x1C($sp)
/* 2350 */ addiu  $sp, $sp, 0xC8
/* 2354 */ jr     $ra
/* 2358 */ nop

# chooses box crawling, track crawling or falling
glabel Skeetla_move
/* 235C */ lui    $gp, 0x0
/* 2360 */ ori    $gp, $gp, 0x0
/* 2364 */ nop
/* 2368 */ addiu  $sp, $sp, -0x20
/* 236C */ sw     $ra, 0x1C($sp)
/* 2370 */ sw     $gp, 0x18($sp)
/* 2374 */ lbu    $t6, 0x90($a1)
/* 2378 */ addiu  $at, $zero, 0x6
/* 237C */ bne    $t6, $at, .L23C4
/* 2380 */ nop
/* 2384 */ lw     $t7, 0x90($a1)
/* 2388 */ sll    $t9, $t7, 21
/* 238C */ bgez   $t9, .L23AC
/* 2390 */ nop
/* 2394 */ lw     $t9, GOT_text($gp)
/* 2398 */ addiu  $t9, $t9, %lo(Skeetla_fall)
/* 239C */ jalr   $t9
/* 23A0 */ nop
/* 23A4 */ b      .L23D8
/* 23A8 */ lw     $gp, 0x18($sp)
.L23AC:
/* 23AC */ lw     $t9, GOT_text($gp)
/* 23B0 */ addiu  $t9, $t9, %lo(Skeetla_crawlOnTrack)
/* 23B4 */ jalr   $t9
/* 23B8 */ nop
/* 23BC */ b      .L23D8
/* 23C0 */ lw     $gp, 0x18($sp)
.L23C4:
/* 23C4 */ lw     $t9, GOT_text($gp)
/* 23C8 */ addiu  $t9, $t9, %lo(Skeetla_crawlInBox)
/* 23CC */ jalr   $t9
/* 23D0 */ nop
/* 23D4 */ lw     $gp, 0x18($sp)
.L23D8:
/* 23D8 */ lw     $ra, 0x1C($sp)
/* 23DC */ addiu  $sp, $sp, 0x20
/* 23E0 */ jr     $ra
/* 23E4 */ nop

# state 0: starts at speed 2.6 along its angle and crawls on without a target
glabel Skeetla_stateCrawl
/* 23E8 */ lui    $gp, 0x0
/* 23EC */ ori    $gp, $gp, 0x0
/* 23F0 */ nop
/* 23F4 */ addiu  $sp, $sp, -0x28
/* 23F8 */ sw     $s2, 0x1C($sp)
/* 23FC */ sw     $s0, 0x14($sp)
/* 2400 */ or     $s0, $a0, $zero
/* 2404 */ or     $s2, $a1, $zero
/* 2408 */ sw     $ra, 0x24($sp)
/* 240C */ sw     $gp, 0x20($sp)
/* 2410 */ sw     $s1, 0x18($sp)
/* 2414 */ sw     $a2, 0x30($sp)
/* 2418 */ lw     $v0, 0xB8($s0)
/* 241C */ lb     $t7, 0x272($s2)
/* 2420 */ addiu  $t6, $zero, 0x1
/* 2424 */ lw     $s1, 0x3F4($v0)
/* 2428 */ beqz   $t7, .L24DC
/* 242C */ sb     $t6, 0x341($s2)
/* 2430 */ lw     $at, GOT_ro($gp)
/* 2434 */ or     $a0, $s0, $zero
/* 2438 */ lwc1   $f4, %lo(ro_58)($at)
/* 243C */ swc1   $f4, 0x60($s1)
/* 2440 */ lw     $t9, GOT_objHitsOn($gp)
/* 2444 */ jalr   $t9
/* 2448 */ nop
/* 244C */ lw     $gp, 0x20($sp)
/* 2450 */ lh     $a0, 0x0($s0)
/* 2454 */ lw     $t9, GOT_sinTable($gp)
/* 2458 */ jalr   $t9
/* 245C */ nop
/* 2460 */ lwc1   $f6, 0x60($s1)
/* 2464 */ lw     $gp, 0x20($sp)
/* 2468 */ mtc1   $zero, $f16
/* 246C */ neg.s  $f8, $f6
/* 2470 */ lh     $a0, 0x0($s0)
/* 2474 */ mul.s  $f10, $f0, $f8
/* 2478 */ swc1   $f16, 0x28($s0)
/* 247C */ swc1   $f10, 0x24($s0)
/* 2480 */ lw     $t9, GOT_cosTable($gp)
/* 2484 */ jalr   $t9
/* 2488 */ nop
/* 248C */ lwc1   $f18, 0x60($s1)
/* 2490 */ lw     $gp, 0x20($sp)
/* 2494 */ lui    $at, 0x200
/* 2498 */ neg.s  $f4, $f18
/* 249C */ ori    $at, $at, 0x4000
/* 24A0 */ mul.s  $f6, $f0, $f4
/* 24A4 */ or     $a0, $s0, $zero
/* 24A8 */ or     $a1, $zero, $zero
/* 24AC */ addiu  $a2, $zero, 0x0
/* 24B0 */ or     $a3, $zero, $zero
/* 24B4 */ swc1   $f6, 0x2C($s0)
/* 24B8 */ lw     $t8, 0x0($s2)
/* 24BC */ or     $t9, $t8, $at
/* 24C0 */ sw     $t9, 0x0($s2)
/* 24C4 */ lw     $t9, GOT_objSetAnim($gp)
/* 24C8 */ jalr   $t9
/* 24CC */ nop
/* 24D0 */ mtc1   $zero, $f8
/* 24D4 */ lw     $gp, 0x20($sp)
/* 24D8 */ swc1   $f8, 0x44($s1)
.L24DC:
/* 24DC */ lw     $t9, GOT_objSetAttack($gp)
/* 24E0 */ or     $a0, $s0, $zero
/* 24E4 */ addiu  $a1, $zero, 0x9
/* 24E8 */ addiu  $a2, $zero, 0x1
/* 24EC */ jalr   $t9
/* 24F0 */ addiu  $a3, $zero, -0x1
/* 24F4 */ lw     $t1, 0x54($s0)
/* 24F8 */ lw     $gp, 0x20($sp)
/* 24FC */ addiu  $t0, $zero, 0x9
/* 2500 */ sb     $t0, 0x5D($t1)
/* 2504 */ lw     $t3, 0x54($s0)
/* 2508 */ addiu  $t2, $zero, 0x1
/* 250C */ or     $a0, $s0, $zero
/* 2510 */ sb     $t2, 0x5E($t3)
/* 2514 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 2518 */ jalr   $t9
/* 251C */ nop
/* 2520 */ lw     $gp, 0x20($sp)
/* 2524 */ or     $a0, $s0, $zero
/* 2528 */ addiu  $a1, $s2, 0x4
/* 252C */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 2530 */ lw     $a2, GOT_D_8008C958($gp)
/* 2534 */ lw     $t4, 0x0($t4)
/* 2538 */ lw     $a2, 0x0($a2)
/* 253C */ lw     $t5, 0x0($t4)
/* 2540 */ lw     $t9, 0x18($t5)  # gDLL_objcollide[5]
/* 2544 */ jalr   $t9
/* 2548 */ nop
/* 254C */ lb     $t6, 0x272($s2)
/* 2550 */ lw     $gp, 0x20($sp)
/* 2554 */ beql   $t6, $zero, .L257C
/* 2558 */ or     $v0, $zero, $zero
/* 255C */ lw     $t9, GOT_text($gp)
/* 2560 */ or     $a0, $s0, $zero
/* 2564 */ or     $a1, $s1, $zero
/* 2568 */ addiu  $t9, $t9, %lo(Skeetla_move)
/* 256C */ jalr   $t9
/* 2570 */ nop
/* 2574 */ lw     $gp, 0x20($sp)
/* 2578 */ or     $v0, $zero, $zero
.L257C:
/* 257C */ lw     $ra, 0x24($sp)
/* 2580 */ lw     $s0, 0x14($sp)
/* 2584 */ lw     $s1, 0x18($sp)
/* 2588 */ lw     $s2, 0x1C($sp)
/* 258C */ jr     $ra
/* 2590 */ addiu  $sp, $sp, 0x28

# state 1: heads for the player if inside its box, else for random points; flees if bit 0x698 is set
glabel Skeetla_stateChase
/* 2594 */ lui    $gp, 0x0
/* 2598 */ ori    $gp, $gp, 0x0
/* 259C */ nop
/* 25A0 */ addiu  $sp, $sp, -0x50
/* 25A4 */ sw     $s1, 0x24($sp)
/* 25A8 */ or     $s1, $a0, $zero
/* 25AC */ sw     $ra, 0x2C($sp)
/* 25B0 */ sw     $gp, 0x28($sp)
/* 25B4 */ sw     $s0, 0x20($sp)
/* 25B8 */ sw     $a1, 0x54($sp)
/* 25BC */ sw     $a2, 0x58($sp)
/* 25C0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 25C4 */ lw     $v0, 0xB8($s1)
/* 25C8 */ jalr   $t9
/* 25CC */ lw     $s0, 0x3F4($v0)
/* 25D0 */ lw     $t7, 0x54($sp)
/* 25D4 */ lw     $gp, 0x28($sp)
/* 25D8 */ addiu  $t6, $zero, 0x1
/* 25DC */ lb     $t8, 0x272($t7)
/* 25E0 */ or     $t0, $v0, $zero
/* 25E4 */ sb     $t6, 0x341($t7)
/* 25E8 */ beqz   $t8, .L26AC
/* 25EC */ nop
/* 25F0 */ lw     $at, GOT_ro($gp)
/* 25F4 */ or     $a0, $s1, $zero
/* 25F8 */ lwc1   $f4, %lo(ro_5C)($at)
/* 25FC */ swc1   $f4, 0x60($s0)
/* 2600 */ lw     $t9, GOT_objHitsOn($gp)
/* 2604 */ sw     $v0, 0x44($sp)
/* 2608 */ jalr   $t9
/* 260C */ nop
/* 2610 */ lw     $gp, 0x28($sp)
/* 2614 */ lh     $a0, 0x0($s1)
/* 2618 */ lw     $t9, GOT_sinTable($gp)
/* 261C */ jalr   $t9
/* 2620 */ nop
/* 2624 */ lwc1   $f6, 0x60($s0)
/* 2628 */ lw     $gp, 0x28($sp)
/* 262C */ mtc1   $zero, $f16
/* 2630 */ neg.s  $f8, $f6
/* 2634 */ lh     $a0, 0x0($s1)
/* 2638 */ mul.s  $f10, $f0, $f8
/* 263C */ swc1   $f16, 0x28($s1)
/* 2640 */ swc1   $f10, 0x24($s1)
/* 2644 */ lw     $t9, GOT_cosTable($gp)
/* 2648 */ jalr   $t9
/* 264C */ nop
/* 2650 */ lwc1   $f18, 0x60($s0)
/* 2654 */ lw     $v0, 0x54($sp)
/* 2658 */ lw     $gp, 0x28($sp)
/* 265C */ neg.s  $f4, $f18
/* 2660 */ lui    $at, 0x200
/* 2664 */ mul.s  $f6, $f0, $f4
/* 2668 */ ori    $at, $at, 0x4000
/* 266C */ or     $a0, $s1, $zero
/* 2670 */ or     $a1, $zero, $zero
/* 2674 */ addiu  $a2, $zero, 0x0
/* 2678 */ or     $a3, $zero, $zero
/* 267C */ swc1   $f6, 0x2C($s1)
/* 2680 */ lw     $t9, 0x0($v0)
/* 2684 */ or     $t1, $t9, $at
/* 2688 */ sw     $t1, 0x0($v0)
/* 268C */ lw     $t9, GOT_objSetAnim($gp)
/* 2690 */ jalr   $t9
/* 2694 */ nop
/* 2698 */ lw     $gp, 0x28($sp)
/* 269C */ lw     $t0, 0x44($sp)
/* 26A0 */ lw     $at, GOT_ro($gp)
/* 26A4 */ lwc1   $f8, %lo(ro_60)($at)
/* 26A8 */ swc1   $f8, 0x44($s0)
.L26AC:
/* 26AC */ lw     $t9, GOT_objSetAttack($gp)
/* 26B0 */ or     $a0, $s1, $zero
/* 26B4 */ addiu  $a1, $zero, 0x9
/* 26B8 */ addiu  $a2, $zero, 0x1
/* 26BC */ addiu  $a3, $zero, -0x1
/* 26C0 */ jalr   $t9
/* 26C4 */ sw     $t0, 0x44($sp)
/* 26C8 */ lw     $t3, 0x54($s1)
/* 26CC */ lw     $gp, 0x28($sp)
/* 26D0 */ addiu  $t2, $zero, 0x9
/* 26D4 */ sb     $t2, 0x5D($t3)
/* 26D8 */ lw     $t5, 0x54($s1)
/* 26DC */ addiu  $t4, $zero, 0x1
/* 26E0 */ or     $a0, $s1, $zero
/* 26E4 */ sb     $t4, 0x5E($t5)
/* 26E8 */ lw     $t9, GOT_hitAddExtraObject($gp)
/* 26EC */ jalr   $t9
/* 26F0 */ nop
/* 26F4 */ lw     $gp, 0x28($sp)
/* 26F8 */ lw     $a1, 0x54($sp)
/* 26FC */ or     $a0, $s1, $zero
/* 2700 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 2704 */ lw     $a2, GOT_D_8008C958($gp)
/* 2708 */ addiu  $a1, $a1, 0x4
/* 270C */ lw     $t6, 0x0($t6)
/* 2710 */ lw     $a2, 0x0($a2)
/* 2714 */ lw     $t7, 0x0($t6)
/* 2718 */ lw     $t9, 0x18($t7)  # gDLL_objcollide[5]
/* 271C */ jalr   $t9
/* 2720 */ nop
/* 2724 */ lbu    $t8, 0x90($s0)
/* 2728 */ addiu  $at, $zero, 0x6
/* 272C */ lw     $gp, 0x28($sp)
/* 2730 */ beq    $t8, $at, .L27D4
/* 2734 */ lw     $t0, 0x44($sp)
/* 2738 */ beqz   $t0, .L27CC
/* 273C */ nop
/* 2740 */ lwc1   $f0, 0x18($t0)
/* 2744 */ lwc1   $f10, 0x48($s0)
/* 2748 */ c.le.s $f10, $f0
/* 274C */ nop
/* 2750 */ bc1f   .L27CC
/* 2754 */ nop
/* 2758 */ lwc1   $f16, 0x4C($s0)
/* 275C */ c.le.s $f0, $f16
/* 2760 */ nop
/* 2764 */ bc1f   .L27CC
/* 2768 */ nop
/* 276C */ lwc1   $f0, 0x1C($t0)
/* 2770 */ lwc1   $f18, 0x5C($s0)
/* 2774 */ c.le.s $f18, $f0
/* 2778 */ nop
/* 277C */ bc1f   .L27CC
/* 2780 */ nop
/* 2784 */ lwc1   $f4, 0x58($s0)
/* 2788 */ c.le.s $f0, $f4
/* 278C */ nop
/* 2790 */ bc1f   .L27CC
/* 2794 */ nop
/* 2798 */ lwc1   $f0, 0x20($t0)
/* 279C */ lwc1   $f6, 0x54($s0)
/* 27A0 */ c.le.s $f6, $f0
/* 27A4 */ nop
/* 27A8 */ bc1f   .L27CC
/* 27AC */ nop
/* 27B0 */ lwc1   $f8, 0x50($s0)
/* 27B4 */ c.le.s $f0, $f8
/* 27B8 */ nop
/* 27BC */ bc1f   .L27CC
/* 27C0 */ nop
/* 27C4 */ b      .L2818
/* 27C8 */ or     $v1, $zero, $zero
.L27CC:
/* 27CC */ b      .L2818
/* 27D0 */ addiu  $v1, $zero, 0x1
.L27D4:
/* 27D4 */ lbu    $a0, 0x92($s0)
/* 27D8 */ or     $v1, $zero, $zero
/* 27DC */ andi   $t1, $a0, 0x1
/* 27E0 */ beqz   $t1, .L2818
/* 27E4 */ nop
/* 27E8 */ lw     $v0, GOT_D_8008C950($gp)
/* 27EC */ lhu    $a1, 0x8E($s0)
/* 27F0 */ addiu  $v1, $zero, 0x2
/* 27F4 */ lbu    $v0, 0x0($v0)
/* 27F8 */ andi   $t2, $a0, 0xFFFE
/* 27FC */ slt    $at, $v0, $a1
/* 2800 */ bnez   $at, .L2810
/* 2804 */ subu   $t3, $a1, $v0
/* 2808 */ b      .L2818
/* 280C */ sb     $t2, 0x92($s0)
.L2810:
/* 2810 */ b      .L2818
/* 2814 */ sh     $t3, 0x8E($s0)
.L2818:
/* 2818 */ beqz   $v1, .L2838
/* 281C */ addiu  $at, $zero, 0x1
/* 2820 */ beq    $v1, $at, .L2890
/* 2824 */ addiu  $at, $zero, 0x2
/* 2828 */ beql   $v1, $at, .L2994
/* 282C */ lwc1   $f10, 0x70($s0)
/* 2830 */ b      .L29B4
/* 2834 */ nop
.L2838:
/* 2838 */ lwc1   $f10, 0xC($t0)
/* 283C */ lui    $at, 0x40A0
/* 2840 */ mtc1   $at, $f18
/* 2844 */ swc1   $f10, 0x40($sp)
/* 2848 */ lwc1   $f16, 0x10($t0)
/* 284C */ lw     $at, GOT_ro($gp)
/* 2850 */ lw     $t9, GOT_bitTableGet($gp)
/* 2854 */ sub.s  $f4, $f16, $f18
/* 2858 */ lwc1   $f8, %lo(ro_64)($at)
/* 285C */ addiu  $a0, $zero, 0x698
/* 2860 */ swc1   $f4, 0x3C($sp)
/* 2864 */ lwc1   $f6, 0x14($t0)
/* 2868 */ swc1   $f8, 0x34($sp)
/* 286C */ jalr   $t9
/* 2870 */ swc1   $f6, 0x38($sp)
/* 2874 */ beqz   $v0, .L29B4
/* 2878 */ lw     $gp, 0x28($sp)
/* 287C */ lw     $at, GOT_ro($gp)
/* 2880 */ lwc1   $f10, %lo(ro_68)($at)
/* 2884 */ neg.s  $f16, $f10
/* 2888 */ b      .L29B4
/* 288C */ swc1   $f16, 0x34($sp)
.L2890:
/* 2890 */ lw     $v0, GOT_D_8008C950($gp)
/* 2894 */ lhu    $v1, 0x8C($s0)
/* 2898 */ lbu    $v0, 0x0($v0)
/* 289C */ slt    $at, $v0, $v1
/* 28A0 */ bnez   $at, .L2964
/* 28A4 */ subu   $t1, $v1, $v0
/* 28A8 */ lwc1   $f18, 0x48($s0)
/* 28AC */ lwc1   $f6, 0x4C($s0)
/* 28B0 */ lw     $t9, GOT_mathRnd($gp)
/* 28B4 */ trunc.w.s $f4, $f18
/* 28B8 */ trunc.w.s $f8, $f6
/* 28BC */ mfc1   $a0, $f4
/* 28C0 */ mfc1   $a1, $f8
/* 28C4 */ jalr   $t9
/* 28C8 */ nop
/* 28CC */ mtc1   $v0, $f10
/* 28D0 */ lwc1   $f18, 0x5C($s0)
/* 28D4 */ lwc1   $f6, 0x58($s0)
/* 28D8 */ cvt.s.w $f16, $f10
/* 28DC */ lw     $gp, 0x28($sp)
/* 28E0 */ trunc.w.s $f4, $f18
/* 28E4 */ swc1   $f16, 0x64($s0)
/* 28E8 */ lw     $t9, GOT_mathRnd($gp)
/* 28EC */ trunc.w.s $f8, $f6
/* 28F0 */ mfc1   $a0, $f4
/* 28F4 */ mfc1   $a1, $f8
/* 28F8 */ jalr   $t9
/* 28FC */ nop
/* 2900 */ mtc1   $v0, $f10
/* 2904 */ lwc1   $f18, 0x54($s0)
/* 2908 */ lwc1   $f6, 0x50($s0)
/* 290C */ cvt.s.w $f16, $f10
/* 2910 */ lw     $gp, 0x28($sp)
/* 2914 */ trunc.w.s $f4, $f18
/* 2918 */ swc1   $f16, 0x68($s0)
/* 291C */ lw     $t9, GOT_mathRnd($gp)
/* 2920 */ trunc.w.s $f8, $f6
/* 2924 */ mfc1   $a0, $f4
/* 2928 */ mfc1   $a1, $f8
/* 292C */ jalr   $t9
/* 2930 */ nop
/* 2934 */ mtc1   $v0, $f10
/* 2938 */ lw     $gp, 0x28($sp)
/* 293C */ addiu  $a0, $zero, 0x12C
/* 2940 */ cvt.s.w $f16, $f10
/* 2944 */ addiu  $a1, $zero, 0x258
/* 2948 */ swc1   $f16, 0x6C($s0)
/* 294C */ lw     $t9, GOT_mathRnd($gp)
/* 2950 */ jalr   $t9
/* 2954 */ nop
/* 2958 */ lw     $gp, 0x28($sp)
/* 295C */ b      .L2968
/* 2960 */ sh     $v0, 0x8C($s0)
.L2964:
/* 2964 */ sh     $t1, 0x8C($s0)
.L2968:
/* 2968 */ lwc1   $f18, 0x64($s0)
/* 296C */ lw     $at, GOT_ro($gp)
/* 2970 */ swc1   $f18, 0x40($sp)
/* 2974 */ lwc1   $f4, 0x68($s0)
/* 2978 */ lwc1   $f8, %lo(ro_6C)($at)
/* 297C */ swc1   $f4, 0x3C($sp)
/* 2980 */ lwc1   $f6, 0x6C($s0)
/* 2984 */ swc1   $f8, 0x34($sp)
/* 2988 */ b      .L29B4
/* 298C */ swc1   $f6, 0x38($sp)
/* 2990 */ lwc1   $f10, 0x70($s0)
.L2994:
/* 2994 */ lw     $at, GOT_ro($gp)
/* 2998 */ swc1   $f10, 0x40($sp)
/* 299C */ lwc1   $f16, 0x74($s0)
/* 29A0 */ lwc1   $f4, %lo(ro_70)($at)
/* 29A4 */ swc1   $f16, 0x3C($sp)
/* 29A8 */ lwc1   $f18, 0x78($s0)
/* 29AC */ swc1   $f4, 0x34($sp)
/* 29B0 */ swc1   $f18, 0x38($sp)
.L29B4:
/* 29B4 */ lw     $t9, GOT_text($gp)
/* 29B8 */ lwc1   $f6, 0x34($sp)
/* 29BC */ or     $a0, $s1, $zero
/* 29C0 */ addiu  $t9, $t9, %lo(Skeetla_steerTo)
/* 29C4 */ lw     $a1, 0x40($sp)
/* 29C8 */ lw     $a2, 0x3C($sp)
/* 29CC */ lw     $a3, 0x38($sp)
/* 29D0 */ jalr   $t9
/* 29D4 */ swc1   $f6, 0x10($sp)
/* 29D8 */ lw     $gp, 0x28($sp)
/* 29DC */ or     $a0, $s1, $zero
/* 29E0 */ or     $a1, $s0, $zero
/* 29E4 */ lw     $t9, GOT_text($gp)
/* 29E8 */ addiu  $t9, $t9, %lo(Skeetla_move)
/* 29EC */ jalr   $t9
/* 29F0 */ nop
/* 29F4 */ lw     $gp, 0x28($sp)
/* 29F8 */ or     $v0, $zero, $zero
/* 29FC */ lw     $ra, 0x2C($sp)
/* 2A00 */ lw     $s0, 0x20($sp)
/* 2A04 */ lw     $s1, 0x24($sp)
/* 2A08 */ jr     $ra
/* 2A0C */ addiu  $sp, $sp, 0x50

# state 2: hits off, speed 4.2 away from the player for 60 ticks, then state 1
glabel Skeetla_stateBounceOff
/* 2A10 */ lui    $gp, 0x0
/* 2A14 */ ori    $gp, $gp, 0x0
/* 2A18 */ nop
/* 2A1C */ addiu  $sp, $sp, -0x48
/* 2A20 */ sw     $ra, 0x24($sp)
/* 2A24 */ sw     $gp, 0x20($sp)
/* 2A28 */ sw     $s0, 0x1C($sp)
/* 2A2C */ sw     $a1, 0x4C($sp)
/* 2A30 */ sw     $a2, 0x50($sp)
/* 2A34 */ lw     $v0, 0xB8($a0)
/* 2A38 */ lw     $t9, GOT_objGetPlayer($gp)
/* 2A3C */ lw     $s0, 0x3F4($v0)
/* 2A40 */ jalr   $t9
/* 2A44 */ sw     $a0, 0x48($sp)
/* 2A48 */ lw     $a1, 0x4C($sp)
/* 2A4C */ lw     $gp, 0x20($sp)
/* 2A50 */ lw     $a0, 0x48($sp)
/* 2A54 */ lb     $t7, 0x272($a1)
/* 2A58 */ addiu  $t6, $zero, 0x1
/* 2A5C */ or     $v1, $v0, $zero
/* 2A60 */ beqz   $t7, .L2A9C
/* 2A64 */ sb     $t6, 0x341($a1)
/* 2A68 */ lw     $at, GOT_ro($gp)
/* 2A6C */ addiu  $t8, $zero, 0x3C
/* 2A70 */ sh     $t8, 0x8E($s0)
/* 2A74 */ lwc1   $f4, %lo(ro_74)($at)
/* 2A78 */ swc1   $f4, 0x60($s0)
/* 2A7C */ lw     $t9, GOT_objHitsOff($gp)
/* 2A80 */ sw     $a0, 0x48($sp)
/* 2A84 */ sw     $v0, 0x3C($sp)
/* 2A88 */ jalr   $t9
/* 2A8C */ nop
/* 2A90 */ lw     $gp, 0x20($sp)
/* 2A94 */ lw     $v1, 0x3C($sp)
/* 2A98 */ lw     $a0, 0x48($sp)
.L2A9C:
/* 2A9C */ lbu    $t9, 0x90($s0)
/* 2AA0 */ addiu  $at, $zero, 0x6
/* 2AA4 */ beql   $t9, $at, .L2B68
/* 2AA8 */ lwc1   $f0, 0xC($a0)
/* 2AAC */ beql   $v1, $zero, .L2B44
/* 2AB0 */ lwc1   $f10, 0xC($a0)
/* 2AB4 */ lwc1   $f0, 0x18($v1)
/* 2AB8 */ lwc1   $f6, 0x48($s0)
/* 2ABC */ c.lt.s $f0, $f6
/* 2AC0 */ nop
/* 2AC4 */ bc1tl  .L2B44
/* 2AC8 */ lwc1   $f10, 0xC($a0)
/* 2ACC */ lwc1   $f8, 0x4C($s0)
/* 2AD0 */ c.lt.s $f8, $f0
/* 2AD4 */ nop
/* 2AD8 */ bc1fl  .L2AFC
/* 2ADC */ lwc1   $f6, 0x58($s0)
/* 2AE0 */ lwc1   $f10, 0x1C($v1)
/* 2AE4 */ lwc1   $f4, 0x5C($s0)
/* 2AE8 */ c.lt.s $f10, $f4
/* 2AEC */ nop
/* 2AF0 */ bc1tl  .L2B44
/* 2AF4 */ lwc1   $f10, 0xC($a0)
/* 2AF8 */ lwc1   $f6, 0x58($s0)
.L2AFC:
/* 2AFC */ lwc1   $f8, 0x1C($v1)
/* 2B00 */ c.lt.s $f6, $f8
/* 2B04 */ nop
/* 2B08 */ bc1fl  .L2B2C
/* 2B0C */ lwc1   $f6, 0x50($s0)
/* 2B10 */ lwc1   $f10, 0x20($v1)
/* 2B14 */ lwc1   $f4, 0x54($s0)
/* 2B18 */ c.lt.s $f10, $f4
/* 2B1C */ nop
/* 2B20 */ bc1tl  .L2B44
/* 2B24 */ lwc1   $f10, 0xC($a0)
/* 2B28 */ lwc1   $f6, 0x50($s0)
.L2B2C:
/* 2B2C */ lwc1   $f8, 0x20($v1)
/* 2B30 */ c.lt.s $f6, $f8
/* 2B34 */ nop
/* 2B38 */ bc1fl  .L2B68
/* 2B3C */ lwc1   $f0, 0xC($a0)
/* 2B40 */ lwc1   $f10, 0xC($a0)
.L2B44:
/* 2B44 */ mtc1   $zero, $f8
/* 2B48 */ swc1   $f10, 0x38($sp)
/* 2B4C */ lwc1   $f4, 0x10($a0)
/* 2B50 */ swc1   $f4, 0x34($sp)
/* 2B54 */ lwc1   $f6, 0x14($a0)
/* 2B58 */ swc1   $f8, 0x2C($sp)
/* 2B5C */ b      .L2BB8
/* 2B60 */ swc1   $f6, 0x30($sp)
/* 2B64 */ lwc1   $f0, 0xC($a0)
.L2B68:
/* 2B68 */ lwc1   $f10, 0xC($v1)
/* 2B6C */ lui    $at, 0x3F80
/* 2B70 */ sub.s  $f14, $f10, $f0
/* 2B74 */ add.s  $f4, $f14, $f14
/* 2B78 */ sub.s  $f6, $f0, $f4
/* 2B7C */ swc1   $f6, 0x38($sp)
/* 2B80 */ lwc1   $f8, 0x10($v1)
/* 2B84 */ lwc1   $f2, 0x10($a0)
/* 2B88 */ sub.s  $f16, $f8, $f2
/* 2B8C */ add.s  $f10, $f16, $f16
/* 2B90 */ sub.s  $f4, $f2, $f10
/* 2B94 */ swc1   $f4, 0x34($sp)
/* 2B98 */ lwc1   $f6, 0x14($v1)
/* 2B9C */ lwc1   $f12, 0x14($a0)
/* 2BA0 */ mtc1   $at, $f4
/* 2BA4 */ sub.s  $f18, $f6, $f12
/* 2BA8 */ swc1   $f4, 0x2C($sp)
/* 2BAC */ add.s  $f8, $f18, $f18
/* 2BB0 */ sub.s  $f10, $f12, $f8
/* 2BB4 */ swc1   $f10, 0x30($sp)
.L2BB8:
/* 2BB8 */ lw     $t9, GOT_text($gp)
/* 2BBC */ lwc1   $f6, 0x2C($sp)
/* 2BC0 */ lw     $a1, 0x38($sp)
/* 2BC4 */ addiu  $t9, $t9, %lo(Skeetla_steerTo)
/* 2BC8 */ lw     $a2, 0x34($sp)
/* 2BCC */ lw     $a3, 0x30($sp)
/* 2BD0 */ sw     $a0, 0x48($sp)
/* 2BD4 */ jalr   $t9
/* 2BD8 */ swc1   $f6, 0x10($sp)
/* 2BDC */ lw     $gp, 0x20($sp)
/* 2BE0 */ lw     $a0, 0x48($sp)
/* 2BE4 */ or     $a1, $s0, $zero
/* 2BE8 */ lw     $t9, GOT_text($gp)
/* 2BEC */ addiu  $t9, $t9, %lo(Skeetla_move)
/* 2BF0 */ jalr   $t9
/* 2BF4 */ nop
/* 2BF8 */ lw     $gp, 0x20($sp)
/* 2BFC */ lhu    $v1, 0x8E($s0)
/* 2C00 */ lw     $v0, GOT_D_8008C950($gp)
/* 2C04 */ lbu    $v0, 0x0($v0)
/* 2C08 */ slt    $at, $v0, $v1
/* 2C0C */ bnez   $at, .L2C1C
/* 2C10 */ subu   $t0, $v1, $v0
/* 2C14 */ b      .L2C24
/* 2C18 */ addiu  $v0, $zero, 0x2
.L2C1C:
/* 2C1C */ sh     $t0, 0x8E($s0)
/* 2C20 */ or     $v0, $zero, $zero
.L2C24:
/* 2C24 */ lw     $ra, 0x24($sp)
/* 2C28 */ lw     $s0, 0x1C($sp)
/* 2C2C */ addiu  $sp, $sp, 0x48
/* 2C30 */ jr     $ra
/* 2C34 */ nop

# state 3: thrown back, bounces off the box walls and fades with the animation, then deletes itself
glabel Skeetla_stateDying
/* 2C38 */ lui    $gp, 0x0
/* 2C3C */ ori    $gp, $gp, 0x0
/* 2C40 */ nop
/* 2C44 */ addiu  $sp, $sp, -0x30
/* 2C48 */ sw     $s0, 0x1C($sp)
/* 2C4C */ or     $s0, $a0, $zero
/* 2C50 */ sw     $ra, 0x24($sp)
/* 2C54 */ sw     $gp, 0x20($sp)
/* 2C58 */ sw     $a1, 0x34($sp)
/* 2C5C */ sw     $a2, 0x38($sp)
/* 2C60 */ lw     $t7, 0x34($sp)
/* 2C64 */ lw     $v0, 0xB8($s0)
/* 2C68 */ addiu  $t6, $zero, 0x3
/* 2C6C */ lb     $t8, 0x272($t7)
/* 2C70 */ lw     $v1, 0x3F4($v0)
/* 2C74 */ sb     $t6, 0x341($t7)
/* 2C78 */ beqz   $t8, .L2CF0
/* 2C7C */ nop
/* 2C80 */ lw     $t9, GOT_objHitsOff($gp)
/* 2C84 */ or     $a0, $s0, $zero
/* 2C88 */ sw     $v1, 0x28($sp)
/* 2C8C */ jalr   $t9
/* 2C90 */ nop
/* 2C94 */ lui    $at, 0x40A0
/* 2C98 */ mtc1   $at, $f10
/* 2C9C */ lwc1   $f8, 0x28($s0)
/* 2CA0 */ lwc1   $f4, 0x24($s0)
/* 2CA4 */ lwc1   $f18, 0x2C($s0)
/* 2CA8 */ add.s  $f16, $f8, $f10
/* 2CAC */ lw     $gp, 0x20($sp)
/* 2CB0 */ or     $a0, $s0, $zero
/* 2CB4 */ neg.s  $f6, $f4
/* 2CB8 */ neg.s  $f4, $f18
/* 2CBC */ swc1   $f6, 0x24($s0)
/* 2CC0 */ swc1   $f16, 0x28($s0)
/* 2CC4 */ swc1   $f4, 0x2C($s0)
/* 2CC8 */ lw     $t9, GOT_objSetAnim($gp)
/* 2CCC */ addiu  $a1, $zero, 0x3
/* 2CD0 */ addiu  $a2, $zero, 0x0
/* 2CD4 */ jalr   $t9
/* 2CD8 */ or     $a3, $zero, $zero
/* 2CDC */ lw     $gp, 0x20($sp)
/* 2CE0 */ lw     $v1, 0x28($sp)
/* 2CE4 */ lw     $at, GOT_ro($gp)
/* 2CE8 */ lwc1   $f6, %lo(ro_78)($at)
/* 2CEC */ swc1   $f6, 0x44($v1)
.L2CF0:
/* 2CF0 */ lw     $at, GOT_ro($gp)
/* 2CF4 */ lw     $t9, 0x54($s0)
/* 2CF8 */ or     $a0, $s0, $zero
/* 2CFC */ lwc1   $f0, %lo(ro_7C)($at)
/* 2D00 */ sb     $zero, 0x5E($t9)
/* 2D04 */ lw     $t0, 0x34($sp)
/* 2D08 */ lw     $at, GOT_ro($gp)
/* 2D0C */ lw     $t1, 0x0($t0)
/* 2D10 */ ori    $t2, $t1, 0x4000
/* 2D14 */ sw     $t2, 0x0($t0)
/* 2D18 */ lwc1   $f8, 0x24($s0)
/* 2D1C */ lwc1   $f16, 0x28($s0)
/* 2D20 */ mul.s  $f10, $f8, $f0
/* 2D24 */ swc1   $f10, 0x24($s0)
/* 2D28 */ lwc1   $f18, %lo(ro_80)($at)
/* 2D2C */ lw     $at, GOT_ro($gp)
/* 2D30 */ lwc1   $f10, 0x2C($s0)
/* 2D34 */ sub.s  $f4, $f16, $f18
/* 2D38 */ lwc1   $f6, %lo(ro_84)($at)
/* 2D3C */ lw     $a1, 0x24($s0)
/* 2D40 */ mul.s  $f8, $f4, $f6
/* 2D44 */ nop
/* 2D48 */ mul.s  $f16, $f10, $f0
/* 2D4C */ swc1   $f8, 0x28($s0)
/* 2D50 */ lw     $a2, 0x28($s0)
/* 2D54 */ swc1   $f16, 0x2C($s0)
/* 2D58 */ lw     $t9, GOT_objMove($gp)
/* 2D5C */ lw     $a3, 0x2C($s0)
/* 2D60 */ sw     $v1, 0x28($sp)
/* 2D64 */ jalr   $t9
/* 2D68 */ nop
/* 2D6C */ lw     $v1, 0x28($sp)
/* 2D70 */ lwc1   $f0, 0xC($s0)
/* 2D74 */ lw     $gp, 0x20($sp)
/* 2D78 */ lwc1   $f2, 0x48($v1)
/* 2D7C */ c.lt.s $f0, $f2
/* 2D80 */ nop
/* 2D84 */ bc1fl  .L2DB0
/* 2D88 */ lwc1   $f2, 0x4C($v1)
/* 2D8C */ lw     $at, GOT_ro($gp)
/* 2D90 */ lwc1   $f18, 0x24($s0)
/* 2D94 */ lwc1   $f12, %lo(ro_88)($at)
/* 2D98 */ neg.s  $f4, $f18
/* 2D9C */ swc1   $f2, 0xC($s0)
/* 2DA0 */ mul.s  $f6, $f4, $f12
/* 2DA4 */ lwc1   $f0, 0xC($s0)
/* 2DA8 */ swc1   $f6, 0x24($s0)
/* 2DAC */ lwc1   $f2, 0x4C($v1)
.L2DB0:
/* 2DB0 */ lw     $at, GOT_ro($gp)
/* 2DB4 */ c.lt.s $f2, $f0
/* 2DB8 */ lwc1   $f12, %lo(ro_8C)($at)
/* 2DBC */ lui    $at, 0x3F80
/* 2DC0 */ bc1fl  .L2DE0
/* 2DC4 */ lwc1   $f0, 0x10($s0)
/* 2DC8 */ lwc1   $f8, 0x24($s0)
/* 2DCC */ swc1   $f2, 0xC($s0)
/* 2DD0 */ neg.s  $f10, $f8
/* 2DD4 */ mul.s  $f16, $f10, $f12
/* 2DD8 */ swc1   $f16, 0x24($s0)
/* 2DDC */ lwc1   $f0, 0x10($s0)
.L2DE0:
/* 2DE0 */ lwc1   $f2, 0x5C($v1)
/* 2DE4 */ c.lt.s $f0, $f2
/* 2DE8 */ nop
/* 2DEC */ bc1fl  .L2E10
/* 2DF0 */ lwc1   $f2, 0x58($v1)
/* 2DF4 */ lwc1   $f18, 0x28($s0)
/* 2DF8 */ swc1   $f2, 0x10($s0)
/* 2DFC */ lwc1   $f0, 0x10($s0)
/* 2E00 */ neg.s  $f4, $f18
/* 2E04 */ mul.s  $f6, $f4, $f12
/* 2E08 */ swc1   $f6, 0x28($s0)
/* 2E0C */ lwc1   $f2, 0x58($v1)
.L2E10:
/* 2E10 */ or     $a0, $zero, $zero
/* 2E14 */ addiu  $a1, $zero, 0x3
/* 2E18 */ c.lt.s $f2, $f0
/* 2E1C */ nop
/* 2E20 */ bc1fl  .L2E40
/* 2E24 */ lwc1   $f0, 0x14($s0)
/* 2E28 */ lwc1   $f8, 0x28($s0)
/* 2E2C */ swc1   $f2, 0x10($s0)
/* 2E30 */ neg.s  $f10, $f8
/* 2E34 */ mul.s  $f16, $f10, $f12
/* 2E38 */ swc1   $f16, 0x28($s0)
/* 2E3C */ lwc1   $f0, 0x14($s0)
.L2E40:
/* 2E40 */ lwc1   $f2, 0x54($v1)
/* 2E44 */ c.lt.s $f0, $f2
/* 2E48 */ nop
/* 2E4C */ bc1fl  .L2E70
/* 2E50 */ lwc1   $f2, 0x50($v1)
/* 2E54 */ lwc1   $f18, 0x2C($s0)
/* 2E58 */ swc1   $f2, 0x14($s0)
/* 2E5C */ lwc1   $f0, 0x14($s0)
/* 2E60 */ neg.s  $f4, $f18
/* 2E64 */ mul.s  $f6, $f4, $f12
/* 2E68 */ swc1   $f6, 0x2C($s0)
/* 2E6C */ lwc1   $f2, 0x50($v1)
.L2E70:
/* 2E70 */ mtc1   $at, $f18
/* 2E74 */ lui    $at, 0x437F
/* 2E78 */ c.lt.s $f2, $f0
/* 2E7C */ nop
/* 2E80 */ bc1fl  .L2EA0
/* 2E84 */ lwc1   $f0, 0x98($s0)
/* 2E88 */ lwc1   $f8, 0x2C($s0)
/* 2E8C */ swc1   $f2, 0x14($s0)
/* 2E90 */ neg.s  $f10, $f8
/* 2E94 */ mul.s  $f16, $f10, $f12
/* 2E98 */ swc1   $f16, 0x2C($s0)
/* 2E9C */ lwc1   $f0, 0x98($s0)
.L2EA0:
/* 2EA0 */ c.eq.s $f18, $f0
/* 2EA4 */ nop
/* 2EA8 */ bc1fl  .L2EE8
/* 2EAC */ mtc1   $at, $f4
/* 2EB0 */ lw     $t9, GOT_objSendMessageToAll($gp)
/* 2EB4 */ or     $a2, $s0, $zero
/* 2EB8 */ lui    $a3, 0xE
/* 2EBC */ jalr   $t9
/* 2EC0 */ sw     $s0, 0x10($sp)
/* 2EC4 */ lw     $gp, 0x20($sp)
/* 2EC8 */ or     $a0, $s0, $zero
/* 2ECC */ lw     $t9, GOT_objFreeObject($gp)
/* 2ED0 */ jalr   $t9
/* 2ED4 */ nop
/* 2ED8 */ lw     $gp, 0x20($sp)
/* 2EDC */ b      .L2F08
/* 2EE0 */ addiu  $v0, $zero, 0x5
/* 2EE4 */ mtc1   $at, $f4
.L2EE8:
/* 2EE8 */ addiu  $t5, $zero, 0xFF
/* 2EEC */ or     $v0, $zero, $zero
/* 2EF0 */ mul.s  $f6, $f0, $f4
/* 2EF4 */ trunc.w.s $f8, $f6
/* 2EF8 */ mfc1   $t4, $f8
/* 2EFC */ nop
/* 2F00 */ subu   $t6, $t5, $t4
/* 2F04 */ sb     $t6, 0x36($s0)
.L2F08:
/* 2F08 */ lw     $ra, 0x24($sp)
/* 2F0C */ lw     $s0, 0x1C($sp)
/* 2F10 */ addiu  $sp, $sp, 0x30
/* 2F14 */ jr     $ra
/* 2F18 */ nop

# state 4: drops its item, particles, sets its bit
glabel Skeetla_stateDead
/* 2F1C */ lui    $gp, 0x0
/* 2F20 */ ori    $gp, $gp, 0x0
/* 2F24 */ nop
/* 2F28 */ addiu  $sp, $sp, -0x30
/* 2F2C */ sw     $ra, 0x24($sp)
/* 2F30 */ sw     $gp, 0x20($sp)
/* 2F34 */ sw     $a1, 0x34($sp)
/* 2F38 */ sw     $a2, 0x38($sp)
/* 2F3C */ lw     $t6, 0x34($sp)
/* 2F40 */ lw     $v0, 0xB8($a0)
/* 2F44 */ lb     $t7, 0x272($t6)
/* 2F48 */ beql   $t7, $zero, .L2FD8
/* 2F4C */ or     $v0, $zero, $zero
/* 2F50 */ lw     $t8, GOT_gDLL_baddiecontrol($gp)
/* 2F54 */ lh     $a1, 0x3E0($v0)
/* 2F58 */ sw     $a0, 0x30($sp)
/* 2F5C */ lw     $t8, 0x0($t8)
/* 2F60 */ sw     $v0, 0x2C($sp)
/* 2F64 */ addiu  $a2, $zero, -0x1
/* 2F68 */ lw     $t9, 0x0($t8)
/* 2F6C */ or     $a3, $zero, $zero
/* 2F70 */ lw     $t9, 0x4C($t9)  # gDLL_baddiecontrol[18]
/* 2F74 */ jalr   $t9
/* 2F78 */ nop
/* 2F7C */ lw     $gp, 0x20($sp)
/* 2F80 */ sw     $zero, 0x10($sp)
/* 2F84 */ lw     $a0, 0x30($sp)
/* 2F88 */ lw     $t0, GOT_gDLL_objfsa($gp)
/* 2F8C */ lw     $a1, 0x34($sp)
/* 2F90 */ addiu  $a2, $zero, 0x3C
/* 2F94 */ lw     $t0, 0x0($t0)
/* 2F98 */ addiu  $a3, $zero, 0xA
/* 2F9C */ lw     $t1, 0x0($t0)
/* 2FA0 */ lw     $t9, 0x58($t1)  # gDLL_objfsa[21]
/* 2FA4 */ jalr   $t9
/* 2FA8 */ nop
/* 2FAC */ lw     $gp, 0x20($sp)
/* 2FB0 */ lw     $t2, 0x2C($sp)
/* 2FB4 */ addiu  $a1, $zero, 0x1
/* 2FB8 */ lw     $t9, GOT_bitTableSet($gp)
/* 2FBC */ lh     $a0, 0x39C($t2)
/* 2FC0 */ jalr   $t9
/* 2FC4 */ nop
/* 2FC8 */ lw     $t3, 0x2C($sp)
/* 2FCC */ lw     $gp, 0x20($sp)
/* 2FD0 */ sb     $zero, 0x3B4($t3)
/* 2FD4 */ or     $v0, $zero, $zero
.L2FD8:
/* 2FD8 */ lw     $ra, 0x24($sp)
/* 2FDC */ addiu  $sp, $sp, 0x30
/* 2FE0 */ jr     $ra
/* 2FE4 */ nop

# only state of the logic machine; does nothing
glabel Skeetla_logicIdle
/* 2FE8 */ sw     $a0, 0x0($sp)
/* 2FEC */ sw     $a1, 0x4($sp)
/* 2FF0 */ sw     $a2, 0x8($sp)
/* 2FF4 */ or     $v0, $zero, $zero
/* 2FF8 */ jr     $ra
/* 2FFC */ nop

dll_rodata
ro_0:
    .word 0x49742400  # 1e+06f
jtbl_4:
    .gpword .L102C
    .gpword .L102C
    .gpword .L1084
    .gpword .L1084
    .gpword .L10DC
    .gpword .L10DC
    .gpword .L1134
ro_20:
    .word 0x40266666  # 2.6f
jtbl_24:
    .gpword .L1944
    .gpword .L1A74
    .gpword .L1BA4
    .gpword .L1CD0
    .gpword .L1F28
    .gpword .L1DFC
jtbl_3C:
    .gpword .L2078
    .gpword .L20AC
    .gpword .L20E0
    .gpword .L2118
    .gpword .L2180
    .gpword .L214C
ro_54:
    .word 0x3F7851EC  # 0.97f
ro_58:
    .word 0x40266666  # 2.6f
ro_5C:
    .word 0x40266666  # 2.6f
ro_60:
    .word 0x3DCCCCCD  # 0.1f
ro_64:
    .word 0x3DA3D70A  # 0.08f
ro_68:
    .word 0x3DA3D70A  # 0.08f
ro_6C:
    .word 0x3BA3D70A  # 0.005f
ro_70:
    .word 0x3DA3D70A  # 0.08f
ro_74:
    .word 0x40866666  # 4.2f
ro_78:
    .word 0x3C449BA6  # 0.012f
ro_7C:
    .word 0x3F7C28F6  # 0.985f
ro_80:
    .word 0x3ECCCCCD  # 0.4f
ro_84:
    .word 0x3F71EB85  # 0.945f
ro_88:
    .word 0x3F666666  # 0.9f
ro_8C:
    .word 0x3F666666  # 0.9f

dll_data
data_0:
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0xFFFFFFFF
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
    .word 0x00000003
data_68:
    .word 0xFFFFFFFF
    .word 0xFFFFFF00
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFFFFFF
    .word 0xFFFF0000
data_84:
    .word 0x02060167
    .word 0x01650206
    .word 0x00000000

dll_bss
bss_0: .space 0x14
bss_14: .space 0x4
bss_18: .space 0x8
bss_20: .space 0x4
bss_24: .space 0x4
bss_28: .space 0x4
bss_2C: .space 0x4
