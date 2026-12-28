# DLL 212 (id 0x8003): Kyte (objects: Kyte)
# text 0x4130, rodata 0x520, data 0x1C0, bss 0x10
.include "dll.inc"

dll_header 27, 1, 1
dll_ctor   Kyte_ctor
dll_dtor   Kyte_dtor
dll_export Kyte_setup  # 0
dll_export Kyte_control  # 1
dll_export Kyte_update  # 2
dll_export Kyte_print  # 3
dll_export Kyte_free  # 4
dll_export Kyte_getModelFlags  # 5
dll_export Kyte_getStateSize  # 6
dll_export Kyte_returnZeroExport7  # 7
dll_export Kyte_emptyExport8  # 8
dll_export Kyte_emptyExport9  # 9
dll_export Kyte_emptyExport10  # 10
dll_export Kyte_returnZeroExport11  # 11
dll_export Kyte_returnZeroExport12  # 12
dll_export Kyte_takeCommands  # 13
dll_export Kyte_offerCommand  # 14
dll_export Kyte_getStat0  # 15
dll_export Kyte_getEnergy  # 16
dll_export Kyte_getStatSum  # 17
dll_export Kyte_setEnergy  # 18
dll_export Kyte_stopFlame  # 19
dll_export Kyte_emptyExport20  # 20
dll_export Kyte_emptyExport21  # 21
dll_export Kyte_emptyExport22  # 22
dll_export Kyte_emptyExport23  # 23
dll_export Kyte_isDistracting  # 24
dll_export Kyte_returnZeroExport25  # 25
dll_export Kyte_getCommand  # 26
dll_header_end

dll_got
got_import objAddObjectType, 0x10
got_import routeAlloc, 0x14
got_import gDLL_gameplay, 0x18
got_import bitTableSet, 0x1C
got_import objGetPlayer, 0x20
got_import bitTableGet, 0x24
got_import gDLL_hud, 0x28
got_import objGetNearestType, 0x2C
got_import vec3fDistanceSquared, 0x30
got_import mathRnd, 0x34
got_import gDLL_walkgroups, 0x38
got_import objDrawModel, 0x3C
got_import objGetAttachPoint, 0x40
got_import arctan2f, 0x44
got_import sqrtf, 0x48
got_import objFreeObjectType, 0x4C
got_import routeFree, 0x50
got_import objHitsOff, 0x54
got_import objFindJoint, 0x58
got_func   Kyte_offerCommand, 0x5C
got_import gDLL_curves, 0x60
got_import vec3fRotate, 0x64
got_import hitLinesMove, 0x68
got_import routeNextPoint, 0x6C
got_import routeInit, 0x70
got_import routeSearch, 0x74
got_import routeBuild, 0x78
got_import trackSphereInView, 0x7C
got_import objGetGroup, 0x80
got_import vec3fDistance, 0x84
got_import hitTrackHeightNearest, 0x88
got_import D_8008C958, 0x8C
got_import curveMoveAdvance, 0x90
got_import objAdvanceAnim, 0x94
got_import objSetAnim, 0x98
got_import objSetBlendAnim, 0x9C
got_import D_8008C960, 0xA0
got_import objCalcAnimSpeed, 0xA4
got_import hitTrackHeightBelow, 0xA8
got_import objTurnHeadTo3d, 0xAC
got_import objGetAngleTo, 0xB0
got_import objSetAttack, 0xB4
got_import D_8008C950, 0xB8
got_import joyMaskButtons, 0xBC
got_import gDLL_animseq, 0xC0
got_import dllLoad, 0xC4
got_import objNewPlacement, 0xC8
got_import objSetupObject, 0xCC
got_import gDLL_partfx, 0xD0
got_import gDLL_amsfx, 0xD4
got_import dllFree, 0xD8
got_import objFreeObject, 0xDC
got_import diPrintf, 0xE0
dll_gp_relocs
    .word Kyte_setup
    .word Kyte_control
    .word Kyte_print
    .word Kyte_free
    .word Kyte_seqCallback
    .word Kyte_returnZeroExport11
    .word Kyte_takeCommands
    .word Kyte_offerCommand
    .word Kyte_startOnCurve
    .word Kyte_makePlayerPoint
    .word Kyte_findPointNearPlayer
    .word Kyte_chooseNextPoint
    .word Kyte_chooseRoutePoint
    .word Kyte_checkPointBits
    .word Kyte_chooseGroupPoint
    .word Kyte_chooseNearestLink
    .word Kyte_findSpotObject
    .word Kyte_initMovement
    .word Kyte_moveOnCurve
    .word Kyte_moveFlying
    .word Kyte_moveSlow
    .word Kyte_moveGrounded
    .word Kyte_placeShadow
    .word Kyte_turnHead
    .word Kyte_applySpotFlags
    .word Kyte_updateSpotAction
    .word Kyte_startFlame
    .word Kyte_findDistractSpot
    .word Kyte_drawFlame
    .word Kyte_endFlame
    .word Kyte_getCommand
    .word Kyte_isCommandUnlocked
dll_data_relocs
    .word data_A4
    .word data_BC
    .word data_D4
dll_got_end

dll_text

glabel Kyte_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel Kyte_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel Kyte_setup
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
/* 0040 */ sw     $a1, 0x24($sp)
/* 0044 */ lw     $t6, GOT_text($gp)
/* 0048 */ lw     $s0, 0xB8($a2)
/* 004C */ or     $a0, $a2, $zero
/* 0050 */ addiu  $t6, $t6, %lo(Kyte_seqCallback)
/* 0054 */ sw     $t6, 0xBC($a2)
/* 0058 */ lw     $t9, GOT_objAddObjectType($gp)
/* 005C */ sw     $a2, 0x20($sp)
/* 0060 */ addiu  $a1, $zero, 0x1
/* 0064 */ jalr   $t9
/* 0068 */ nop
/* 006C */ lw     $gp, 0x18($sp)
/* 0070 */ addiu  $a0, $s0, 0x240
/* 0074 */ lw     $t9, GOT_routeAlloc($gp)
/* 0078 */ jalr   $t9
/* 007C */ nop
/* 0080 */ lw     $gp, 0x18($sp)
/* 0084 */ lw     $t7, GOT_gDLL_gameplay($gp)
/* 0088 */ lw     $t7, 0x0($t7)
/* 008C */ lw     $t8, 0x0($t7)
/* 0090 */ lw     $t9, 0x94($t8)  # gDLL_gameplay[36]
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $a2, 0x20($sp)
/* 00A0 */ lw     $gp, 0x18($sp)
/* 00A4 */ addiu  $t0, $zero, 0x1
/* 00A8 */ sw     $v0, 0x0($s0)
/* 00AC */ sb     $t0, 0x22D($s0)
/* 00B0 */ sb     $zero, 0x4($s0)
/* 00B4 */ lw     $v1, 0x64($a2)
/* 00B8 */ beql   $v1, $zero, .LE0
/* 00BC */ lw     $t6, 0x0($s0)
/* 00C0 */ lw     $t1, 0x30($v1)
/* 00C4 */ ori    $t2, $t1, 0xA30
/* 00C8 */ sw     $t2, 0x30($v1)
/* 00CC */ lw     $v1, 0x64($a2)
/* 00D0 */ lw     $t3, 0x30($v1)
/* 00D4 */ ori    $t4, $t3, 0x8000
/* 00D8 */ sw     $t4, 0x30($v1)
/* 00DC */ lw     $t6, 0x0($s0)
.LE0:
/* 00E0 */ addiu  $t5, $zero, 0x24
/* 00E4 */ addiu  $t7, $zero, 0xA
/* 00E8 */ sb     $t5, 0x0($t6)
/* 00EC */ lw     $t8, 0x0($s0)
/* 00F0 */ addiu  $a0, $zero, 0x3CB
/* 00F4 */ addiu  $a1, $zero, 0x1
/* 00F8 */ sb     $t7, 0x1($t8)
/* 00FC */ lw     $t9, GOT_bitTableSet($gp)
/* 0100 */ jalr   $t9
/* 0104 */ nop
/* 0108 */ lw     $gp, 0x18($sp)
/* 010C */ lw     $ra, 0x1C($sp)
/* 0110 */ lw     $s0, 0x14($sp)
/* 0114 */ addiu  $sp, $sp, 0x20
/* 0118 */ jr     $ra
/* 011C */ nop

# export 1
glabel Kyte_control
/* 0120 */ lui    $gp, 0x0
/* 0124 */ ori    $gp, $gp, 0x0
/* 0128 */ nop
/* 012C */ addiu  $sp, $sp, -0x78
/* 0130 */ sw     $s0, 0x1C($sp)
/* 0134 */ addiu  $s0, $sp, 0x44
/* 0138 */ sw     $ra, 0x2C($sp)
/* 013C */ sw     $gp, 0x28($sp)
/* 0140 */ sw     $s2, 0x24($sp)
/* 0144 */ sw     $s1, 0x20($sp)
/* 0148 */ sw     $a0, 0x78($sp)
/* 014C */ lw     $t6, 0x78($sp)
/* 0150 */ lui    $at, 0x447A
/* 0154 */ mtc1   $at, $f4
/* 0158 */ lw     $t7, GOT_data($gp)
/* 015C */ lw     $s1, 0xB8($t6)
/* 0160 */ swc1   $f4, 0x4C($sp)
/* 0164 */ addiu  $t7, $t7, %lo(data_154)
/* 0168 */ lw     $at, 0x0($t7)
/* 016C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0170 */ sw     $at, 0x0($s0)
/* 0174 */ lw     $t0, 0x4($t7)
/* 0178 */ jalr   $t9
/* 017C */ sw     $t0, 0x4($s0)
/* 0180 */ lw     $gp, 0x28($sp)
/* 0184 */ or     $s2, $v0, $zero
/* 0188 */ addiu  $a0, $zero, 0x46E
/* 018C */ lw     $t9, GOT_bitTableGet($gp)
/* 0190 */ jalr   $t9
/* 0194 */ nop
/* 0198 */ sw     $v0, 0x6C($sp)
/* 019C */ lbu    $v1, 0x4($s1)
/* 01A0 */ lw     $gp, 0x28($sp)
/* 01A4 */ addiu  $at, $zero, 0x1
/* 01A8 */ beqz   $v1, .L1C0
/* 01AC */ nop
/* 01B0 */ beq    $v1, $at, .L1DC
/* 01B4 */ nop
/* 01B8 */ b      .L624
/* 01BC */ nop
.L1C0:
/* 01C0 */ lw     $t9, GOT_text($gp)
/* 01C4 */ lw     $a0, 0x78($sp)
/* 01C8 */ addiu  $t9, $t9, %lo(Kyte_startOnCurve)
/* 01CC */ jalr   $t9
/* 01D0 */ lw     $a1, 0xB8($a0)
/* 01D4 */ b      .L624
/* 01D8 */ lw     $gp, 0x28($sp)
.L1DC:
/* 01DC */ lw     $t2, GOT_gDLL_hud($gp)
/* 01E0 */ or     $a0, $s0, $zero
/* 01E4 */ addiu  $a1, $zero, 0x2
/* 01E8 */ lw     $t2, 0x0($t2)
/* 01EC */ lw     $t3, 0x0($t2)
/* 01F0 */ lw     $t9, 0x24($t3)  # gDLL_hud[8]
/* 01F4 */ jalr   $t9
/* 01F8 */ nop
/* 01FC */ sltiu  $at, $v0, 0x6
/* 0200 */ lw     $gp, 0x28($sp)
/* 0204 */ beqz   $at, .L324
/* 0208 */ sw     $v0, 0x54($sp)
/* 020C */ lw     $at, GOT_ro($gp)
/* 0210 */ sll    $t4, $v0, 2
/* 0214 */ addu   $at, $at, $t4
/* 0218 */ lw     $t4, %lo(jtbl_4B8)($at)
/* 021C */ addu   $t4, $t4, $gp
/* 0220 */ jr     $t4
/* 0224 */ nop
.L228:
/* 0228 */ lw     $t5, 0xA8($s1)
/* 022C */ lhu    $t6, 0x4($t5)
/* 0230 */ beql   $t6, $zero, .L328
/* 0234 */ lw     $v1, 0xA4($s1)
/* 0238 */ lw     $t9, GOT_bitTableSet($gp)
/* 023C */ sw     $zero, 0x6C($sp)
/* 0240 */ addiu  $a0, $zero, 0x46E
/* 0244 */ jalr   $t9
/* 0248 */ or     $a1, $zero, $zero
/* 024C */ lw     $gp, 0x28($sp)
/* 0250 */ addiu  $a0, $s1, 0x1D8
/* 0254 */ or     $a1, $zero, $zero
/* 0258 */ lw     $t9, GOT_text($gp)
/* 025C */ lh     $a2, 0x56($sp)
/* 0260 */ addiu  $t9, $t9, %lo(Kyte_setCommand)
/* 0264 */ jalr   $t9
/* 0268 */ nop
/* 026C */ b      .L324
/* 0270 */ lw     $gp, 0x28($sp)
.L274:
/* 0274 */ lui    $at, 0x447A
/* 0278 */ mtc1   $at, $f6
/* 027C */ lw     $s0, GOT_data($gp)
/* 0280 */ swc1   $f6, 0x5C($sp)
/* 0284 */ addiu  $s0, $s0, %lo(data_E8)
.L288:
/* 0288 */ lw     $t9, GOT_objGetNearestType($gp)
/* 028C */ lw     $a0, 0x0($s0)
/* 0290 */ or     $a1, $s2, $zero
/* 0294 */ jalr   $t9
/* 0298 */ addiu  $a2, $sp, 0x5C
/* 029C */ beqz   $v0, .L2A8
/* 02A0 */ lw     $gp, 0x28($sp)
/* 02A4 */ sw     $v0, 0x64($sp)
.L2A8:
/* 02A8 */ lw     $t8, GOT_data($gp)
/* 02AC */ addiu  $s0, $s0, 0x4
/* 02B0 */ addiu  $t8, $t8, %lo(data_EC)
/* 02B4 */ bne    $s0, $t8, .L288
/* 02B8 */ nop
/* 02BC */ lw     $t7, 0x64($sp)
/* 02C0 */ lw     $t0, 0x6C($sp)
/* 02C4 */ beql   $t7, $zero, .L328
/* 02C8 */ lw     $v1, 0xA4($s1)
/* 02CC */ lw     $t9, GOT_text($gp)
/* 02D0 */ sw     $t0, 0x1D4($s1)
/* 02D4 */ lw     $a0, 0x64($sp)
/* 02D8 */ addiu  $t9, $t9, %lo(Kyte_findDistractSpot)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ beqz   $v0, .L324
/* 02E8 */ lw     $gp, 0x28($sp)
/* 02EC */ lw     $t9, GOT_bitTableSet($gp)
/* 02F0 */ lhu    $a1, 0x4($v0)
/* 02F4 */ addiu  $a0, $zero, 0x46E
/* 02F8 */ jalr   $t9
/* 02FC */ sw     $a1, 0x6C($sp)
/* 0300 */ lw     $gp, 0x28($sp)
/* 0304 */ addiu  $a0, $s1, 0x1D8
/* 0308 */ lw     $a1, 0x6C($sp)
/* 030C */ lw     $t9, GOT_text($gp)
/* 0310 */ lh     $a2, 0x56($sp)
/* 0314 */ addiu  $t9, $t9, %lo(Kyte_setCommand)
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ lw     $gp, 0x28($sp)
.L324:
/* 0324 */ lw     $v1, 0xA4($s1)
.L328:
/* 0328 */ addiu  $a0, $zero, 0x2
/* 032C */ lb     $t2, 0x1A($v1)
/* 0330 */ bnel   $a0, $t2, .L474
/* 0334 */ lbu    $t1, 0x5($s1)
/* 0338 */ lw     $v0, 0xA8($s1)
/* 033C */ lw     $t9, 0x6C($sp)
/* 0340 */ lb     $t3, 0x1A($v0)
/* 0344 */ bnel   $a0, $t3, .L474
/* 0348 */ lbu    $t1, 0x5($s1)
/* 034C */ lhu    $t4, 0x4($v1)
/* 0350 */ beql   $t9, $t4, .L368
/* 0354 */ lbu    $v0, 0x5($s1)
/* 0358 */ lhu    $t5, 0x4($v0)
/* 035C */ bnel   $t9, $t5, .L474
/* 0360 */ lbu    $t1, 0x5($s1)
/* 0364 */ lbu    $v0, 0x5($s1)
.L368:
/* 0368 */ bnez   $v0, .L38C
/* 036C */ nop
/* 0370 */ lwc1   $f8, 0x12C($s1)
/* 0374 */ mtc1   $zero, $f10
/* 0378 */ nop
/* 037C */ c.le.s $f10, $f8
/* 0380 */ nop
/* 0384 */ bc1t   .L3AC
/* 0388 */ nop
.L38C:
/* 038C */ beql   $v0, $zero, .L474
/* 0390 */ lbu    $t1, 0x5($s1)
/* 0394 */ mtc1   $zero, $f16
/* 0398 */ lwc1   $f18, 0x12C($s1)
/* 039C */ c.le.s $f18, $f16
/* 03A0 */ nop
/* 03A4 */ bc1fl  .L474
/* 03A8 */ lbu    $t1, 0x5($s1)
.L3AC:
/* 03AC */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 03B0 */ lw     $a1, 0x78($sp)
/* 03B4 */ addiu  $a0, $s2, 0x18
/* 03B8 */ jalr   $t9
/* 03BC */ addiu  $a1, $a1, 0x18
/* 03C0 */ lwc1   $f4, 0x18($s2)
/* 03C4 */ lwc1   $f6, 0x1E4($s1)
/* 03C8 */ lwc1   $f8, 0x1C($s2)
/* 03CC */ lwc1   $f10, 0x1E8($s1)
/* 03D0 */ sub.s  $f2, $f4, $f6
/* 03D4 */ lwc1   $f16, 0x20($s2)
/* 03D8 */ lwc1   $f18, 0x1EC($s1)
/* 03DC */ sub.s  $f12, $f8, $f10
/* 03E0 */ mul.s  $f4, $f2, $f2
/* 03E4 */ lw     $gp, 0x28($sp)
/* 03E8 */ sub.s  $f14, $f16, $f18
/* 03EC */ mul.s  $f6, $f12, $f12
/* 03F0 */ add.s  $f8, $f4, $f6
/* 03F4 */ mul.s  $f10, $f14, $f14
/* 03F8 */ add.s  $f16, $f8, $f10
/* 03FC */ c.lt.s $f16, $f0
/* 0400 */ swc1   $f16, 0x5C($sp)
/* 0404 */ bc1fl  .L474
/* 0408 */ lbu    $t1, 0x5($s1)
/* 040C */ lw     $at, GOT_ro($gp)
/* 0410 */ lwc1   $f18, %lo(ro_4D0)($at)
/* 0414 */ c.lt.s $f18, $f0
/* 0418 */ nop
/* 041C */ bc1fl  .L474
/* 0420 */ lbu    $t1, 0x5($s1)
/* 0424 */ lw     $t9, GOT_mathRnd($gp)
/* 0428 */ or     $a0, $zero, $zero
/* 042C */ addiu  $a1, $zero, 0x63
/* 0430 */ jalr   $t9
/* 0434 */ nop
/* 0438 */ slti   $at, $v0, 0xA
/* 043C */ beqz   $at, .L470
/* 0440 */ lw     $gp, 0x28($sp)
/* 0444 */ lbu    $t6, 0x5($s1)
/* 0448 */ lw     $s0, GOT_gDLL_walkgroups($gp)
/* 044C */ addiu  $a0, $s1, 0x8
/* 0450 */ xori   $t8, $t6, 0x1
/* 0454 */ sb     $t8, 0x5($s1)
/* 0458 */ lw     $t7, 0x0($s0)
/* 045C */ lw     $t0, 0x0($t7)
/* 0460 */ lw     $t9, 0x30($t0)  # gDLL_walkgroups[11]
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x28($sp)
.L470:
/* 0470 */ lbu    $t1, 0x5($s1)
.L474:
/* 0474 */ addiu  $t2, $s1, 0x8
/* 0478 */ lw     $s0, GOT_gDLL_walkgroups($gp)
/* 047C */ sw     $t1, 0x88($s1)
/* 0480 */ lw     $t3, 0x6C($sp)
/* 0484 */ sw     $t2, 0x38($sp)
/* 0488 */ bnel   $t3, $zero, .L4B4
/* 048C */ sb     $zero, 0x22C($s1)
/* 0490 */ lw     $t9, GOT_text($gp)
/* 0494 */ or     $a0, $s1, $zero
/* 0498 */ or     $a1, $s2, $zero
/* 049C */ addiu  $t9, $t9, %lo(Kyte_makePlayerPoint)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ b      .L4B4
/* 04AC */ lw     $gp, 0x28($sp)
/* 04B0 */ sb     $zero, 0x22C($s1)
.L4B4:
/* 04B4 */ lbu    $v0, 0x5($s1)
/* 04B8 */ bnez   $v0, .L4CC
/* 04BC */ nop
/* 04C0 */ lw     $t4, 0x18($s1)
/* 04C4 */ bnez   $t4, .L4E0
/* 04C8 */ nop
.L4CC:
/* 04CC */ beqz   $v0, .L524
/* 04D0 */ or     $a0, $s1, $zero
/* 04D4 */ lw     $t5, 0x18($s1)
/* 04D8 */ bnez   $t5, .L524
/* 04DC */ nop
.L4E0:
/* 04E0 */ lw     $t9, GOT_text($gp)
/* 04E4 */ or     $a0, $s1, $zero
/* 04E8 */ lw     $a1, 0xAC($s1)
/* 04EC */ addiu  $t9, $t9, %lo(Kyte_chooseNextPoint)
/* 04F0 */ addiu  $a2, $sp, 0x6C
/* 04F4 */ jalr   $t9
/* 04F8 */ lw     $a3, 0x88($s1)
/* 04FC */ lw     $t6, 0x0($s0)
/* 0500 */ lw     $gp, 0x28($sp)
/* 0504 */ lw     $a0, 0x38($sp)
/* 0508 */ lw     $t8, 0x0($t6)
/* 050C */ or     $a1, $v0, $zero
/* 0510 */ lw     $t9, 0x28($t8)  # gDLL_walkgroups[9]
/* 0514 */ jalr   $t9
/* 0518 */ nop
/* 051C */ b      .L560
/* 0520 */ lw     $gp, 0x28($sp)
.L524:
/* 0524 */ lw     $t9, GOT_text($gp)
/* 0528 */ lw     $a1, 0xA8($s1)
/* 052C */ addiu  $a2, $sp, 0x6C
/* 0530 */ addiu  $t9, $t9, %lo(Kyte_chooseNextPoint)
/* 0534 */ jalr   $t9
/* 0538 */ lw     $a3, 0x88($s1)
/* 053C */ lw     $t7, 0x0($s0)
/* 0540 */ lw     $gp, 0x28($sp)
/* 0544 */ lw     $a0, 0x38($sp)
/* 0548 */ lw     $t0, 0x0($t7)
/* 054C */ or     $a1, $v0, $zero
/* 0550 */ lw     $t9, 0x2C($t0)  # gDLL_walkgroups[10]
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ lw     $gp, 0x28($sp)
.L560:
/* 0560 */ lw     $t9, GOT_text($gp)
/* 0564 */ addiu  $s0, $s1, 0x148
/* 0568 */ or     $a1, $s0, $zero
/* 056C */ addiu  $t9, $t9, %lo(Kyte_turnHead)
/* 0570 */ jalr   $t9
/* 0574 */ lw     $a0, 0x78($sp)
/* 0578 */ lw     $gp, 0x28($sp)
/* 057C */ lbu    $t1, 0x5($s1)
/* 0580 */ addiu  $a1, $s1, 0x118
/* 0584 */ lw     $t9, GOT_text($gp)
/* 0588 */ lw     $a3, 0x120($s1)
/* 058C */ sw     $a1, 0x34($sp)
/* 0590 */ addiu  $t9, $t9, %lo(Kyte_moveOnCurve)
/* 0594 */ lw     $a0, 0x78($sp)
/* 0598 */ lw     $a2, 0x38($sp)
/* 059C */ jalr   $t9
/* 05A0 */ sw     $t1, 0x10($sp)
/* 05A4 */ mtc1   $zero, $f4
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ lw     $a0, 0x78($sp)
/* 05B0 */ c.eq.s $f0, $f4
/* 05B4 */ nop
/* 05B8 */ bc1fl  .L5E4
/* 05BC */ lw     $t2, 0xAC($s1)
/* 05C0 */ lw     $t9, GOT_text($gp)
/* 05C4 */ lw     $a1, 0x34($sp)
/* 05C8 */ or     $a2, $s0, $zero
/* 05CC */ addiu  $t9, $t9, %lo(Kyte_updateSpotAction)
/* 05D0 */ jalr   $t9
/* 05D4 */ addiu  $a3, $s1, 0x194
/* 05D8 */ beqz   $v0, .L60C
/* 05DC */ lw     $gp, 0x28($sp)
/* 05E0 */ lw     $t2, 0xAC($s1)
.L5E4:
/* 05E4 */ lw     $t9, GOT_text($gp)
/* 05E8 */ addiu  $t3, $s1, 0x194
/* 05EC */ lb     $a3, 0x1A($t2)
/* 05F0 */ addiu  $t9, $t9, %lo(Kyte_applySpotFlags)
/* 05F4 */ sw     $t3, 0x10($sp)
/* 05F8 */ lw     $a0, 0x78($sp)
/* 05FC */ lw     $a1, 0x34($sp)
/* 0600 */ jalr   $t9
/* 0604 */ or     $a2, $s0, $zero
/* 0608 */ lw     $gp, 0x28($sp)
.L60C:
/* 060C */ lw     $t9, GOT_text($gp)
/* 0610 */ lw     $a0, 0x78($sp)
/* 0614 */ addiu  $t9, $t9, %lo(Kyte_placeShadow)
/* 0618 */ jalr   $t9
/* 061C */ nop
/* 0620 */ lw     $gp, 0x28($sp)
.L624:
/* 0624 */ lw     $t9, GOT_text($gp)
/* 0628 */ addiu  $a0, $zero, 0x2
/* 062C */ addiu  $t9, $t9, %lo(Kyte_isCommandUnlocked)
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ beqz   $v0, .L684
/* 063C */ lw     $gp, 0x28($sp)
/* 0640 */ lw     $s0, GOT_data($gp)
/* 0644 */ addiu  $s0, $s0, %lo(data_E8)
.L648:
/* 0648 */ lw     $t9, GOT_objGetNearestType($gp)
/* 064C */ lw     $a0, 0x0($s0)
/* 0650 */ or     $a1, $s2, $zero
/* 0654 */ jalr   $t9
/* 0658 */ addiu  $a2, $sp, 0x4C
/* 065C */ beqz   $v0, .L670
/* 0660 */ lw     $gp, 0x28($sp)
/* 0664 */ lbu    $t4, 0x22D($s1)
/* 0668 */ ori    $t5, $t4, 0x4
/* 066C */ sb     $t5, 0x22D($s1)
.L670:
/* 0670 */ lw     $t6, GOT_data($gp)
/* 0674 */ addiu  $s0, $s0, 0x4
/* 0678 */ addiu  $t6, $t6, %lo(data_EC)
/* 067C */ bne    $s0, $t6, .L648
/* 0680 */ nop
.L684:
/* 0684 */ lw     $v0, 0x78($sp)
/* 0688 */ lwc1   $f6, 0x18($v0)
/* 068C */ swc1   $f6, 0x1E4($s1)
/* 0690 */ lwc1   $f8, 0x1C($v0)
/* 0694 */ swc1   $f8, 0x1E8($s1)
/* 0698 */ lwc1   $f10, 0x20($v0)
/* 069C */ swc1   $f10, 0x1EC($s1)
/* 06A0 */ lw     $ra, 0x2C($sp)
/* 06A4 */ lw     $s0, 0x1C($sp)
/* 06A8 */ lw     $s1, 0x20($sp)
/* 06AC */ lw     $s2, 0x24($sp)
/* 06B0 */ jr     $ra
/* 06B4 */ addiu  $sp, $sp, 0x78

# export 2
glabel Kyte_update
/* 06B8 */ sw     $a0, 0x0($sp)
/* 06BC */ jr     $ra
/* 06C0 */ nop

# export 3
glabel Kyte_print
/* 06C4 */ lui    $gp, 0x0
/* 06C8 */ ori    $gp, $gp, 0x0
/* 06CC */ nop
/* 06D0 */ addiu  $sp, $sp, -0x50
/* 06D4 */ sw     $s2, 0x24($sp)
/* 06D8 */ sw     $s0, 0x1C($sp)
/* 06DC */ lb     $s0, 0x67($sp)
/* 06E0 */ or     $s2, $a0, $zero
/* 06E4 */ sw     $ra, 0x2C($sp)
/* 06E8 */ sw     $gp, 0x28($sp)
/* 06EC */ sw     $s1, 0x20($sp)
/* 06F0 */ lw     $t7, GOT_data($gp)
/* 06F4 */ lw     $s1, 0xB8($s2)
/* 06F8 */ addiu  $t6, $sp, 0x38
/* 06FC */ addiu  $t7, $t7, %lo(data_15C)
/* 0700 */ lw     $at, 0x0($t7)
/* 0704 */ lw     $t0, 0x4($t7)
/* 0708 */ sw     $at, 0x0($t6)
/* 070C */ lw     $at, 0x8($t7)
/* 0710 */ sw     $t0, 0x4($t6)
/* 0714 */ sw     $at, 0x8($t6)
/* 0718 */ beqz   $s0, .L850
/* 071C */ sb     $s0, 0x146($s1)
/* 0720 */ lw     $t9, GOT_objDrawModel($gp)
/* 0724 */ lui    $at, 0x3F80
/* 0728 */ mtc1   $at, $f4
/* 072C */ lw     $t1, 0x60($sp)
/* 0730 */ or     $a0, $s2, $zero
/* 0734 */ swc1   $f4, 0x14($sp)
/* 0738 */ jalr   $t9
/* 073C */ sw     $t1, 0x10($sp)
/* 0740 */ lw     $gp, 0x28($sp)
/* 0744 */ addiu  $t2, $s1, 0x1C0
/* 0748 */ sw     $t2, 0x10($sp)
/* 074C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 0750 */ or     $a0, $s2, $zero
/* 0754 */ addiu  $a1, $zero, 0x5
/* 0758 */ addiu  $a2, $s1, 0x1B8
/* 075C */ addiu  $a3, $s1, 0x1BC
/* 0760 */ jalr   $t9
/* 0764 */ sw     $zero, 0x14($sp)
/* 0768 */ lw     $gp, 0x28($sp)
/* 076C */ addiu  $s0, $s1, 0x1AC
/* 0770 */ sh     $zero, 0x2($s0)
/* 0774 */ sh     $zero, 0x4($s0)
/* 0778 */ sh     $zero, 0x0($s0)
/* 077C */ lw     $t3, 0x1C8($s1)
/* 0780 */ or     $a0, $s2, $zero
/* 0784 */ addiu  $a1, $zero, 0x5
/* 0788 */ andi   $t4, $t3, 0x10
/* 078C */ beqz   $t4, .L834
/* 0790 */ addiu  $a2, $sp, 0x38
/* 0794 */ addiu  $t9, $zero, 0x1
/* 0798 */ sw     $t9, 0x14($sp)
/* 079C */ lw     $t9, GOT_objGetAttachPoint($gp)
/* 07A0 */ addiu  $t5, $sp, 0x40
/* 07A4 */ sw     $t5, 0x10($sp)
/* 07A8 */ jalr   $t9
/* 07AC */ addiu  $a3, $sp, 0x3C
/* 07B0 */ lwc1   $f6, 0x38($sp)
/* 07B4 */ lwc1   $f8, 0x0($s0)
/* 07B8 */ lwc1   $f16, 0x3C($sp)
/* 07BC */ lw     $gp, 0x28($sp)
/* 07C0 */ sub.s  $f12, $f6, $f8
/* 07C4 */ lwc1   $f6, 0x40($sp)
/* 07C8 */ lw     $t9, GOT_arctan2f($gp)
/* 07CC */ swc1   $f12, 0x38($sp)
/* 07D0 */ lwc1   $f18, 0x4($s0)
/* 07D4 */ sub.s  $f4, $f16, $f18
/* 07D8 */ swc1   $f4, 0x3C($sp)
/* 07DC */ lwc1   $f8, 0x8($s0)
/* 07E0 */ sub.s  $f14, $f6, $f8
/* 07E4 */ jalr   $t9
/* 07E8 */ swc1   $f14, 0x40($sp)
/* 07EC */ lw     $gp, 0x28($sp)
/* 07F0 */ sh     $v0, 0x0($s0)
/* 07F4 */ lwc1   $f18, 0x38($sp)
/* 07F8 */ lwc1   $f6, 0x40($sp)
/* 07FC */ lw     $t9, GOT_sqrtf($gp)
/* 0800 */ mul.s  $f4, $f18, $f18
/* 0804 */ nop
/* 0808 */ mul.s  $f8, $f6, $f6
/* 080C */ jalr   $t9
/* 0810 */ add.s  $f12, $f4, $f8
/* 0814 */ lw     $gp, 0x28($sp)
/* 0818 */ mov.s  $f12, $f0
/* 081C */ lwc1   $f14, 0x3C($sp)
/* 0820 */ lw     $t9, GOT_arctan2f($gp)
/* 0824 */ jalr   $t9
/* 0828 */ nop
/* 082C */ lw     $gp, 0x28($sp)
/* 0830 */ sh     $v0, 0x2($s0)
.L834:
/* 0834 */ lw     $t9, GOT_text($gp)
/* 0838 */ or     $a0, $s2, $zero
/* 083C */ addiu  $a1, $s1, 0x194
/* 0840 */ addiu  $t9, $t9, %lo(Kyte_drawFlame)
/* 0844 */ jalr   $t9
/* 0848 */ nop
/* 084C */ lw     $gp, 0x28($sp)
.L850:
/* 0850 */ lw     $ra, 0x2C($sp)
/* 0854 */ lw     $s0, 0x1C($sp)
/* 0858 */ lw     $s1, 0x20($sp)
/* 085C */ lw     $s2, 0x24($sp)
/* 0860 */ jr     $ra
/* 0864 */ addiu  $sp, $sp, 0x50

# export 4
glabel Kyte_free
/* 0868 */ lui    $gp, 0x0
/* 086C */ ori    $gp, $gp, 0x0
/* 0870 */ nop
/* 0874 */ addiu  $sp, $sp, -0x28
/* 0878 */ sw     $ra, 0x1C($sp)
/* 087C */ sw     $gp, 0x18($sp)
/* 0880 */ sw     $a1, 0x2C($sp)
/* 0884 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0888 */ lw     $t6, 0xB8($a0)
/* 088C */ addiu  $a1, $zero, 0x1
/* 0890 */ jalr   $t9
/* 0894 */ sw     $t6, 0x24($sp)
/* 0898 */ lw     $gp, 0x18($sp)
/* 089C */ lw     $a0, 0x24($sp)
/* 08A0 */ lw     $t9, GOT_routeFree($gp)
/* 08A4 */ addiu  $a0, $a0, 0x240
/* 08A8 */ jalr   $t9
/* 08AC */ nop
/* 08B0 */ lw     $gp, 0x18($sp)
/* 08B4 */ lw     $ra, 0x1C($sp)
/* 08B8 */ addiu  $sp, $sp, 0x28
/* 08BC */ jr     $ra
/* 08C0 */ nop

# export 5
glabel Kyte_getModelFlags
/* 08C4 */ sw     $a0, 0x0($sp)
/* 08C8 */ or     $v0, $zero, $zero
/* 08CC */ jr     $ra
/* 08D0 */ nop

# export 6
glabel Kyte_getStateSize
/* 08D4 */ sw     $a0, 0x0($sp)
/* 08D8 */ sw     $a1, 0x4($sp)
/* 08DC */ addiu  $v0, $zero, 0x278
/* 08E0 */ jr     $ra
/* 08E4 */ nop

# stands at 0xBC of the object: runs during sequences, reads the sequence's events, moves shadow; back to state 0
glabel Kyte_seqCallback
/* 08E8 */ lui    $gp, 0x0
/* 08EC */ ori    $gp, $gp, 0x0
/* 08F0 */ nop
/* 08F4 */ addiu  $sp, $sp, -0x38
/* 08F8 */ sw     $s1, 0x24($sp)
/* 08FC */ sw     $s0, 0x20($sp)
/* 0900 */ or     $s0, $a2, $zero
/* 0904 */ or     $s1, $a0, $zero
/* 0908 */ sw     $ra, 0x2C($sp)
/* 090C */ sw     $gp, 0x28($sp)
/* 0910 */ sw     $a1, 0x3C($sp)
/* 0914 */ sw     $a3, 0x44($sp)
/* 0918 */ lw     $v1, 0xB8($s1)
/* 091C */ or     $a0, $s1, $zero
/* 0920 */ sb     $zero, 0x4($v1)
/* 0924 */ lw     $t9, GOT_objHitsOff($gp)
/* 0928 */ sw     $v1, 0x34($sp)
/* 092C */ jalr   $t9
/* 0930 */ nop
/* 0934 */ lb     $t6, 0x62($s0)
/* 0938 */ addiu  $at, $zero, 0x4
/* 093C */ lw     $gp, 0x28($sp)
/* 0940 */ bne    $t6, $at, .L978
/* 0944 */ lw     $v1, 0x34($sp)
/* 0948 */ lw     $t9, GOT_objFindJoint($gp)
/* 094C */ or     $a0, $s1, $zero
/* 0950 */ or     $a1, $zero, $zero
/* 0954 */ jalr   $t9
/* 0958 */ sw     $v1, 0x34($sp)
/* 095C */ lh     $t7, 0x2($v0)
/* 0960 */ lw     $gp, 0x28($sp)
/* 0964 */ lw     $v1, 0x34($sp)
/* 0968 */ sh     $t7, 0x120($s0)
/* 096C */ lh     $t8, 0x0($v0)
/* 0970 */ sb     $zero, 0x62($s0)
/* 0974 */ sh     $t8, 0x122($s0)
.L978:
/* 0978 */ lh     $t9, 0xB4($s1)
/* 097C */ addiu  $at, $zero, -0x1
/* 0980 */ beql   $t9, $at, .L9D8
/* 0984 */ lbu    $v0, 0x98($s0)
/* 0988 */ lw     $t0, 0x1C8($v1)
/* 098C */ or     $a0, $s1, $zero
/* 0990 */ addiu  $a1, $v1, 0x118
/* 0994 */ andi   $t1, $t0, 0x3000
/* 0998 */ beqz   $t1, .L9D4
/* 099C */ addiu  $a2, $v1, 0x8
/* 09A0 */ lw     $t2, GOT_text($gp)
/* 09A4 */ lh     $t3, 0x7A($s0)
/* 09A8 */ lw     $t9, GOT_text($gp)
/* 09AC */ addiu  $t2, $t2, %lo(Kyte_seqEndCallback)
/* 09B0 */ andi   $t4, $t3, 0xFFFB
/* 09B4 */ sw     $t2, 0xF4($s0)
/* 09B8 */ sh     $t4, 0x7A($s0)
/* 09BC */ lbu    $t5, 0x5($v1)
/* 09C0 */ lw     $a3, 0x120($v1)
/* 09C4 */ addiu  $t9, $t9, %lo(Kyte_moveOnCurve)
/* 09C8 */ jalr   $t9
/* 09CC */ sw     $t5, 0x10($sp)
/* 09D0 */ lw     $gp, 0x28($sp)
.L9D4:
/* 09D4 */ lbu    $v0, 0x98($s0)
.L9D8:
/* 09D8 */ or     $v1, $s0, $zero
/* 09DC */ blez   $v0, .LA34
/* 09E0 */ addu   $a0, $v0, $s0
/* 09E4 */ lw     $a3, GOT_data($gp)
/* 09E8 */ addiu  $a2, $zero, 0x2
/* 09EC */ addiu  $a1, $zero, 0x1
/* 09F0 */ lw     $a3, %lo(data_168)($a3)
/* 09F4 */ lbu    $v0, 0x8E($v1)
.L9F8:
/* 09F8 */ addiu  $v1, $v1, 0x1
/* 09FC */ sltu   $at, $v1, $a0
/* 0A00 */ beq    $v0, $a1, .LA18
/* 0A04 */ nop
/* 0A08 */ beql   $v0, $a2, .LA24
/* 0A0C */ addiu  $a3, $zero, -0x1
/* 0A10 */ b      .LA24
/* 0A14 */ nop
.LA18:
/* 0A18 */ b      .LA24
/* 0A1C */ or     $a3, $a2, $zero
/* 0A20 */ addiu  $a3, $zero, -0x1
.LA24:
/* 0A24 */ bnel   $at, $zero, .L9F8
/* 0A28 */ lbu    $v0, 0x8E($v1)
/* 0A2C */ lw     $at, GOT_data($gp)
/* 0A30 */ sw     $a3, %lo(data_168)($at)
.LA34:
/* 0A34 */ lw     $a3, GOT_data($gp)
/* 0A38 */ addiu  $at, $zero, -0x1
/* 0A3C */ or     $a0, $s1, $zero
/* 0A40 */ lw     $a3, %lo(data_168)($a3)
/* 0A44 */ beq    $a3, $at, .LA64
/* 0A48 */ nop
/* 0A4C */ lw     $t9, GOT_Kyte_offerCommand($gp)
/* 0A50 */ lw     $at, GOT_data($gp)
/* 0A54 */ or     $a1, $a3, $zero
/* 0A58 */ jalr   $t9
/* 0A5C */ sw     $a3, %lo(data_168)($at)
/* 0A60 */ lw     $gp, 0x28($sp)
.LA64:
/* 0A64 */ lw     $t9, GOT_text($gp)
/* 0A68 */ or     $a0, $s1, $zero
/* 0A6C */ addiu  $t9, $t9, %lo(Kyte_placeShadow)
/* 0A70 */ jalr   $t9
/* 0A74 */ nop
/* 0A78 */ lw     $gp, 0x28($sp)
/* 0A7C */ or     $v0, $zero, $zero
/* 0A80 */ lw     $ra, 0x2C($sp)
/* 0A84 */ lw     $s0, 0x20($sp)
/* 0A88 */ lw     $s1, 0x24($sp)
/* 0A8C */ jr     $ra
/* 0A90 */ addiu  $sp, $sp, 0x38

# put into the sequence record at 0xF4: clears command timer, look and spot flags
glabel Kyte_seqEndCallback
/* 0A94 */ sw     $a1, 0x4($sp)
/* 0A98 */ sw     $a2, 0x8($sp)
/* 0A9C */ lw     $v0, 0xB8($a0)
/* 0AA0 */ sh     $zero, 0x144($v0)
/* 0AA4 */ sb     $zero, 0x190($v0)
/* 0AA8 */ sw     $zero, 0x1C8($v0)
/* 0AAC */ jr     $ra
/* 0AB0 */ nop

# returns 0
# export 7
glabel Kyte_returnZeroExport7
/* 0AB4 */ sw     $a0, 0x0($sp)
/* 0AB8 */ or     $v0, $zero, $zero
/* 0ABC */ jr     $ra
/* 0AC0 */ nop

# does nothing
# export 8
glabel Kyte_emptyExport8
/* 0AC4 */ sw     $a0, 0x0($sp)
/* 0AC8 */ sw     $a1, 0x4($sp)
/* 0ACC */ sw     $a2, 0x8($sp)
/* 0AD0 */ sw     $a3, 0xC($sp)
/* 0AD4 */ jr     $ra
/* 0AD8 */ nop

# does nothing
# export 9
glabel Kyte_emptyExport9
/* 0ADC */ sw     $a0, 0x0($sp)
/* 0AE0 */ sw     $a1, 0x4($sp)
/* 0AE4 */ jr     $ra
/* 0AE8 */ nop

# does nothing
# export 10
glabel Kyte_emptyExport10
/* 0AEC */ sw     $a0, 0x0($sp)
/* 0AF0 */ sw     $a1, 0x4($sp)
/* 0AF4 */ sw     $a2, 0x8($sp)
/* 0AF8 */ sw     $a3, 0xC($sp)
/* 0AFC */ jr     $ra
/* 0B00 */ nop

# returns 0.0; Tricky's version gives his field 0x20
# export 11
glabel Kyte_returnZeroExport11
/* 0B04 */ lui    $gp, 0x0
/* 0B08 */ ori    $gp, $gp, 0x0
/* 0B0C */ nop
/* 0B10 */ sw     $a0, 0x0($sp)
/* 0B14 */ mtc1   $zero, $f0
/* 0B18 */ nop
/* 0B1C */ jr     $ra
/* 0B20 */ nop

# returns 0
# export 12
glabel Kyte_returnZeroExport12
/* 0B24 */ sw     $a0, 0x0($sp)
/* 0B28 */ or     $v0, $zero, $zero
/* 0B2C */ jr     $ra
/* 0B30 */ nop

# gives the mask of commands possible now (for the HUD) and sets it back to 1; -1 without bit 0x3CB
# export 13
glabel Kyte_takeCommands
/* 0B34 */ lui    $gp, 0x0
/* 0B38 */ ori    $gp, $gp, 0x0
/* 0B3C */ nop
/* 0B40 */ addiu  $sp, $sp, -0x28
/* 0B44 */ sw     $ra, 0x1C($sp)
/* 0B48 */ sw     $gp, 0x18($sp)
/* 0B4C */ or     $a2, $a0, $zero
/* 0B50 */ lw     $t9, GOT_bitTableGet($gp)
/* 0B54 */ lw     $a1, 0xB8($a2)
/* 0B58 */ addiu  $a0, $zero, 0x3CB
/* 0B5C */ jalr   $t9
/* 0B60 */ sw     $a1, 0x24($sp)
/* 0B64 */ lw     $gp, 0x18($sp)
/* 0B68 */ beqz   $v0, .LB80
/* 0B6C */ lw     $a1, 0x24($sp)
/* 0B70 */ lbu    $v0, 0x22D($a1)
/* 0B74 */ addiu  $t6, $zero, 0x1
/* 0B78 */ b      .LB84
/* 0B7C */ sb     $t6, 0x22D($a1)
.LB80:
/* 0B80 */ addiu  $v0, $zero, -0x1
.LB84:
/* 0B84 */ lw     $ra, 0x1C($sp)
/* 0B88 */ addiu  $sp, $sp, 0x28
/* 0B8C */ jr     $ra
/* 0B90 */ nop

# marks command n as possible now, if its game bit is set
# export 14
glabel Kyte_offerCommand
/* 0B94 */ lui    $gp, 0x0
/* 0B98 */ ori    $gp, $gp, 0x0
/* 0B9C */ nop
/* 0BA0 */ addiu  $sp, $sp, -0x28
/* 0BA4 */ sw     $ra, 0x1C($sp)
/* 0BA8 */ sw     $gp, 0x18($sp)
/* 0BAC */ slti   $at, $a1, 0x6
/* 0BB0 */ beqz   $at, .LBF4
/* 0BB4 */ lw     $v1, 0xB8($a0)
/* 0BB8 */ lw     $t9, GOT_text($gp)
/* 0BBC */ andi   $a0, $a1, 0xFF
/* 0BC0 */ sw     $v1, 0x24($sp)
/* 0BC4 */ addiu  $t9, $t9, %lo(Kyte_isCommandUnlocked)
/* 0BC8 */ jalr   $t9
/* 0BCC */ sw     $a1, 0x2C($sp)
/* 0BD0 */ lw     $gp, 0x18($sp)
/* 0BD4 */ lw     $v1, 0x24($sp)
/* 0BD8 */ beqz   $v0, .LBF4
/* 0BDC */ lw     $a1, 0x2C($sp)
/* 0BE0 */ lbu    $t6, 0x22D($v1)
/* 0BE4 */ addiu  $t7, $zero, 0x1
/* 0BE8 */ sllv   $t8, $t7, $a1
/* 0BEC */ or     $t9, $t6, $t8
/* 0BF0 */ sb     $t9, 0x22D($v1)
.LBF4:
/* 0BF4 */ lw     $ra, 0x1C($sp)
/* 0BF8 */ addiu  $sp, $sp, 0x28
/* 0BFC */ jr     $ra
/* 0C00 */ nop

# first byte of the helper record from gameplayGetHelperStats
# export 15
glabel Kyte_getStat0
/* 0C04 */ lw     $v1, 0xB8($a0)
/* 0C08 */ lw     $t6, 0x0($v1)
/* 0C0C */ lbu    $v0, 0x0($t6)
/* 0C10 */ jr     $ra
/* 0C14 */ nop

# second byte of the helper record: fireflies add to it, each flame takes one
# export 16
glabel Kyte_getEnergy
/* 0C18 */ lw     $v1, 0xB8($a0)
/* 0C1C */ lw     $t6, 0x0($v1)
/* 0C20 */ lbu    $v0, 0x1($t6)
/* 0C24 */ jr     $ra
/* 0C28 */ nop

# sum of the first two bytes of the helper record
# export 17
glabel Kyte_getStatSum
/* 0C2C */ lw     $v1, 0xB8($a0)
/* 0C30 */ lw     $a1, 0x0($v1)
/* 0C34 */ lbu    $t6, 0x0($a1)
/* 0C38 */ lbu    $t7, 0x1($a1)
/* 0C3C */ addu   $v0, $t6, $t7
/* 0C40 */ jr     $ra
/* 0C44 */ nop

# writes the second byte of the helper record
# export 18
glabel Kyte_setEnergy
/* 0C48 */ lw     $v0, 0xB8($a0)
/* 0C4C */ lw     $t6, 0x0($v0)
/* 0C50 */ sb     $a1, 0x1($t6)
/* 0C54 */ jr     $ra
/* 0C58 */ nop

# sets the flame timer (0x194 + 0x30) to -1, which ends the flame; returns 1
# export 19
glabel Kyte_stopFlame
/* 0C5C */ lw     $v1, 0xB8($a0)
/* 0C60 */ addiu  $t6, $zero, -0x1
/* 0C64 */ addiu  $v0, $zero, 0x1
/* 0C68 */ sw     $t6, 0x1C4($v1)
/* 0C6C */ jr     $ra
/* 0C70 */ nop

# does nothing
# export 20
glabel Kyte_emptyExport20
/* 0C74 */ sw     $a0, 0x0($sp)
/* 0C78 */ sw     $a1, 0x4($sp)
/* 0C7C */ sw     $a2, 0x8($sp)
/* 0C80 */ sw     $a3, 0xC($sp)
/* 0C84 */ jr     $ra
/* 0C88 */ nop

# does nothing; Tricky's version sets the enemy to distract
# export 21
glabel Kyte_emptyExport21
/* 0C8C */ sw     $a0, 0x0($sp)
/* 0C90 */ sw     $a2, 0x8($sp)
/* 0C94 */ jr     $ra
/* 0C98 */ nop

# does nothing
# export 22
glabel Kyte_emptyExport22
/* 0C9C */ sw     $a0, 0x0($sp)
/* 0CA0 */ sw     $a1, 0x4($sp)
/* 0CA4 */ jr     $ra
/* 0CA8 */ nop

# flag 0x200000 of the present curve spot; cannons and laser aim at the helper while it is set
# export 24
glabel Kyte_isDistracting
/* 0CAC */ lw     $v1, 0xB8($a0)
/* 0CB0 */ lui    $at, 0x20
/* 0CB4 */ lw     $a1, 0x1C8($v1)
/* 0CB8 */ and    $v0, $a1, $at
/* 0CBC */ sltu   $t6, $zero, $v0
/* 0CC0 */ andi   $v0, $t6, 0xFF
/* 0CC4 */ jr     $ra
/* 0CC8 */ nop

# returns 0
# export 25
glabel Kyte_returnZeroExport25
/* 0CCC */ sw     $a0, 0x0($sp)
/* 0CD0 */ or     $v0, $zero, $zero
/* 0CD4 */ jr     $ra
/* 0CD8 */ nop

# does nothing
# export 23
glabel Kyte_emptyExport23
/* 0CDC */ sw     $a0, 0x0($sp)
/* 0CE0 */ jr     $ra
/* 0CE4 */ nop

# state 0: finds a start spot (group in bit 0x46E), starts the curve and goes to state 1
glabel Kyte_startOnCurve
/* 0CE8 */ lui    $gp, 0x0
/* 0CEC */ ori    $gp, $gp, 0x0
/* 0CF0 */ nop
/* 0CF4 */ addiu  $sp, $sp, -0x40
/* 0CF8 */ sw     $s1, 0x1C($sp)
/* 0CFC */ or     $s1, $a1, $zero
/* 0D00 */ sw     $ra, 0x24($sp)
/* 0D04 */ sw     $gp, 0x20($sp)
/* 0D08 */ sw     $s0, 0x18($sp)
/* 0D0C */ sw     $a0, 0x40($sp)
/* 0D10 */ lw     $t9, GOT_bitTableGet($gp)
/* 0D14 */ addiu  $a0, $zero, 0x454
/* 0D18 */ jalr   $t9
/* 0D1C */ nop
/* 0D20 */ lw     $gp, 0x20($sp)
/* 0D24 */ beqz   $v0, .LDBC
/* 0D28 */ sw     $v0, 0x38($sp)
/* 0D2C */ lw     $t9, GOT_bitTableGet($gp)
/* 0D30 */ addiu  $a0, $zero, 0x46E
/* 0D34 */ jalr   $t9
/* 0D38 */ nop
/* 0D3C */ lw     $gp, 0x20($sp)
/* 0D40 */ bnez   $v0, .LD88
/* 0D44 */ sw     $v0, 0x3C($sp)
/* 0D48 */ lw     $t6, GOT_gDLL_walkgroups($gp)
/* 0D4C */ lw     $a0, 0x40($sp)
/* 0D50 */ addiu  $a1, $zero, -0x1
/* 0D54 */ lw     $t6, 0x0($t6)
/* 0D58 */ lw     $t7, 0x0($t6)
/* 0D5C */ lw     $t9, 0x34($t7)  # gDLL_walkgroups[12]
/* 0D60 */ jalr   $t9
/* 0D64 */ nop
/* 0D68 */ lw     $gp, 0x20($sp)
/* 0D6C */ lhu    $a1, 0x4($v0)
/* 0D70 */ addiu  $a0, $zero, 0x46E
/* 0D74 */ lw     $t9, GOT_bitTableSet($gp)
/* 0D78 */ sw     $a1, 0x3C($sp)
/* 0D7C */ jalr   $t9
/* 0D80 */ nop
/* 0D84 */ lw     $gp, 0x20($sp)
.LD88:
/* 0D88 */ lw     $t0, GOT_gDLL_walkgroups($gp)
/* 0D8C */ lw     $a0, 0x40($sp)
/* 0D90 */ lw     $a1, 0x3C($sp)
/* 0D94 */ lw     $t0, 0x0($t0)
/* 0D98 */ lw     $t1, 0x0($t0)
/* 0D9C */ lw     $t9, 0x34($t1)  # gDLL_walkgroups[12]
/* 0DA0 */ jalr   $t9
/* 0DA4 */ nop
/* 0DA8 */ lw     $gp, 0x20($sp)
/* 0DAC */ bnez   $v0, .LE00
/* 0DB0 */ or     $s0, $v0, $zero
/* 0DB4 */ b      .LEF8
/* 0DB8 */ lw     $ra, 0x24($sp)
.LDBC:
/* 0DBC */ lw     $t2, GOT_gDLL_walkgroups($gp)
/* 0DC0 */ lw     $a0, 0x40($sp)
/* 0DC4 */ addiu  $a1, $zero, -0x1
/* 0DC8 */ lw     $t2, 0x0($t2)
/* 0DCC */ lw     $t3, 0x0($t2)
/* 0DD0 */ lw     $t9, 0x34($t3)  # gDLL_walkgroups[12]
/* 0DD4 */ jalr   $t9
/* 0DD8 */ nop
/* 0DDC */ lw     $gp, 0x20($sp)
/* 0DE0 */ beqz   $v0, .LEF4
/* 0DE4 */ or     $s0, $v0, $zero
/* 0DE8 */ lw     $t9, GOT_bitTableSet($gp)
/* 0DEC */ lhu    $a1, 0x4($v0)
/* 0DF0 */ addiu  $a0, $zero, 0x46E
/* 0DF4 */ jalr   $t9
/* 0DF8 */ sw     $a1, 0x3C($sp)
/* 0DFC */ lw     $gp, 0x20($sp)
.LE00:
/* 0E00 */ lb     $t5, 0x1A($s0)
/* 0E04 */ lw     $t6, 0x38($sp)
/* 0E08 */ or     $a0, $s1, $zero
/* 0E0C */ slti   $at, $t5, 0x18
/* 0E10 */ beqz   $at, .LEF4
/* 0E14 */ or     $a1, $s0, $zero
/* 0E18 */ beqz   $t6, .LE3C
/* 0E1C */ addiu  $a2, $sp, 0x3C
/* 0E20 */ lw     $v0, 0x40($sp)
/* 0E24 */ lwc1   $f4, 0x8($s0)
/* 0E28 */ swc1   $f4, 0xC($v0)
/* 0E2C */ lwc1   $f6, 0xC($s0)
/* 0E30 */ swc1   $f6, 0x10($v0)
/* 0E34 */ lwc1   $f8, 0x10($s0)
/* 0E38 */ swc1   $f8, 0x14($v0)
.LE3C:
/* 0E3C */ lw     $t9, GOT_text($gp)
/* 0E40 */ sb     $zero, 0x22C($s1)
/* 0E44 */ sb     $zero, 0x5($s1)
/* 0E48 */ addiu  $t9, $t9, %lo(Kyte_chooseNextPoint)
/* 0E4C */ sw     $zero, 0x88($s1)
/* 0E50 */ jalr   $t9
/* 0E54 */ or     $a3, $zero, $zero
/* 0E58 */ lw     $gp, 0x20($sp)
/* 0E5C */ sw     $v0, 0x30($sp)
/* 0E60 */ lw     $a3, 0x88($s1)
/* 0E64 */ lw     $t9, GOT_text($gp)
/* 0E68 */ or     $a0, $s1, $zero
/* 0E6C */ or     $a1, $v0, $zero
/* 0E70 */ addiu  $t9, $t9, %lo(Kyte_chooseNextPoint)
/* 0E74 */ jalr   $t9
/* 0E78 */ addiu  $a2, $sp, 0x3C
/* 0E7C */ lw     $gp, 0x20($sp)
/* 0E80 */ addiu  $a0, $s1, 0x8
/* 0E84 */ or     $a1, $s0, $zero
/* 0E88 */ lw     $t7, GOT_gDLL_walkgroups($gp)
/* 0E8C */ lw     $a2, 0x30($sp)
/* 0E90 */ or     $a3, $v0, $zero
/* 0E94 */ lw     $t7, 0x0($t7)
/* 0E98 */ lw     $t8, 0x0($t7)
/* 0E9C */ lw     $t9, 0x24($t8)  # gDLL_walkgroups[8]
/* 0EA0 */ jalr   $t9
/* 0EA4 */ nop
/* 0EA8 */ bnez   $v0, .LEF4
/* 0EAC */ lw     $gp, 0x20($sp)
/* 0EB0 */ lw     $t9, GOT_text($gp)
/* 0EB4 */ lw     $a2, GOT_data($gp)
/* 0EB8 */ lw     $a0, 0x40($sp)
/* 0EBC */ addiu  $t9, $t9, %lo(Kyte_initMovement)
/* 0EC0 */ addiu  $a1, $s1, 0x118
/* 0EC4 */ addiu  $a3, $zero, 0x2
/* 0EC8 */ jalr   $t9
/* 0ECC */ addiu  $a2, $a2, %lo(data_94)
/* 0ED0 */ lw     $gp, 0x20($sp)
/* 0ED4 */ addiu  $v0, $zero, -0x1
/* 0ED8 */ addiu  $t0, $zero, 0x1
/* 0EDC */ sb     $zero, 0x190($s1)
/* 0EE0 */ sb     $zero, 0x191($s1)
/* 0EE4 */ sw     $v0, 0x1D0($s1)
/* 0EE8 */ sw     $v0, 0x1D4($s1)
/* 0EEC */ sw     $zero, 0x1C8($s1)
/* 0EF0 */ sb     $t0, 0x4($s1)
.LEF4:
/* 0EF4 */ lw     $ra, 0x24($sp)
.LEF8:
/* 0EF8 */ lw     $s0, 0x18($sp)
/* 0EFC */ lw     $s1, 0x1C($sp)
/* 0F00 */ jr     $ra
/* 0F04 */ addiu  $sp, $sp, 0x40

# builds a curve point at the player's place between his two neighbour points, so that Kyte flies by him
glabel Kyte_makePlayerPoint
/* 0F08 */ lui    $gp, 0x0
/* 0F0C */ ori    $gp, $gp, 0x0
/* 0F10 */ nop
/* 0F14 */ addiu  $sp, $sp, -0x58
/* 0F18 */ sw     $s0, 0x14($sp)
/* 0F1C */ or     $s0, $a0, $zero
/* 0F20 */ sw     $ra, 0x1C($sp)
/* 0F24 */ sw     $gp, 0x18($sp)
/* 0F28 */ sw     $a1, 0x5C($sp)
/* 0F2C */ lw     $t9, GOT_text($gp)
/* 0F30 */ lw     $a0, 0x5C($sp)
/* 0F34 */ lbu    $a1, 0x8B($s0)
/* 0F38 */ addiu  $t9, $t9, %lo(Kyte_findPointNearPlayer)
/* 0F3C */ jalr   $t9
/* 0F40 */ addiu  $a2, $zero, 0x1
/* 0F44 */ lw     $gp, 0x18($sp)
/* 0F48 */ lbu    $a1, 0x8B($s0)
/* 0F4C */ sw     $v0, 0x54($sp)
/* 0F50 */ lw     $t9, GOT_text($gp)
/* 0F54 */ lw     $a0, 0x5C($sp)
/* 0F58 */ or     $a2, $zero, $zero
/* 0F5C */ addiu  $t9, $t9, %lo(Kyte_findPointNearPlayer)
/* 0F60 */ jalr   $t9
/* 0F64 */ nop
/* 0F68 */ lw     $a3, 0x54($sp)
/* 0F6C */ lw     $gp, 0x18($sp)
/* 0F70 */ lw     $t0, 0x5C($sp)
/* 0F74 */ beqz   $a3, .LF84
/* 0F78 */ lw     $a0, 0x5C($sp)
/* 0F7C */ bnez   $v0, .LFD4
/* 0F80 */ nop
.LF84:
/* 0F84 */ lw     $a1, 0x88($s0)
/* 0F88 */ lw     $t9, GOT_text($gp)
/* 0F8C */ or     $a2, $zero, $zero
/* 0F90 */ xori   $t6, $a1, 0x1
/* 0F94 */ addiu  $t9, $t9, %lo(Kyte_findPointNearPlayer)
/* 0F98 */ jalr   $t9
/* 0F9C */ andi   $a1, $t6, 0xFF
/* 0FA0 */ lw     $gp, 0x18($sp)
/* 0FA4 */ lw     $a1, 0x88($s0)
/* 0FA8 */ sw     $v0, 0x54($sp)
/* 0FAC */ lw     $t9, GOT_text($gp)
/* 0FB0 */ xori   $t8, $a1, 0x1
/* 0FB4 */ andi   $a1, $t8, 0xFF
/* 0FB8 */ addiu  $t9, $t9, %lo(Kyte_findPointNearPlayer)
/* 0FBC */ lw     $a0, 0x5C($sp)
/* 0FC0 */ jalr   $t9
/* 0FC4 */ addiu  $a2, $zero, 0x1
/* 0FC8 */ lw     $gp, 0x18($sp)
/* 0FCC */ lw     $a3, 0x54($sp)
/* 0FD0 */ lw     $t0, 0x5C($sp)
.LFD4:
/* 0FD4 */ beql   $a3, $zero, .L1124
/* 0FD8 */ lw     $ra, 0x1C($sp)
/* 0FDC */ beql   $v0, $zero, .L1124
/* 0FE0 */ lw     $ra, 0x1C($sp)
/* 0FE4 */ lb     $t1, 0x22C($s0)
/* 0FE8 */ addiu  $t4, $zero, 0x1
/* 0FEC */ addiu  $v1, $zero, 0x1
/* 0FF0 */ beql   $t1, $zero, .L1078
/* 0FF4 */ sb     $t4, 0x22C($s0)
/* 0FF8 */ lw     $v1, 0x1F0($s0)
/* 0FFC */ bnel   $a3, $v1, .L1028
/* 1000 */ lw     $a0, 0xA4($s0)
/* 1004 */ lw     $t2, 0xA4($s0)
/* 1008 */ beql   $a3, $t2, .L1028
/* 100C */ lw     $a0, 0xA4($s0)
/* 1010 */ lw     $t3, 0xA8($s0)
/* 1014 */ beql   $a3, $t3, .L1028
/* 1018 */ lw     $a0, 0xA4($s0)
/* 101C */ b      .L1078
/* 1020 */ addiu  $v1, $zero, 0x1
/* 1024 */ lw     $a0, 0xA4($s0)
.L1028:
/* 1028 */ beq    $a0, $v1, .L106C
/* 102C */ nop
/* 1030 */ lw     $a1, 0xA8($s0)
/* 1034 */ beq    $a1, $v1, .L106C
/* 1038 */ nop
/* 103C */ lw     $a2, 0xAC($s0)
/* 1040 */ beq    $a2, $v1, .L106C
/* 1044 */ nop
/* 1048 */ lw     $v1, 0x228($s0)
/* 104C */ beq    $a0, $v1, .L106C
/* 1050 */ nop
/* 1054 */ beq    $a1, $v1, .L106C
/* 1058 */ nop
/* 105C */ beq    $a2, $v1, .L106C
/* 1060 */ nop
/* 1064 */ b      .L1078
/* 1068 */ addiu  $v1, $zero, 0x1
.L106C:
/* 106C */ b      .L1078
/* 1070 */ or     $v1, $zero, $zero
/* 1074 */ sb     $t4, 0x22C($s0)
.L1078:
/* 1078 */ beql   $v1, $zero, .L1124
/* 107C */ lw     $ra, 0x1C($sp)
/* 1080 */ sw     $a3, 0x1F0($s0)
/* 1084 */ lwc1   $f4, 0xC($t0)
/* 1088 */ lw     $t6, 0x88($s0)
/* 108C */ addiu  $t5, $zero, -0x1
/* 1090 */ swc1   $f4, 0x1FC($s0)
/* 1094 */ lwc1   $f6, 0x10($t0)
/* 1098 */ addiu  $v1, $sp, 0x4E
/* 109C */ swc1   $f6, 0x200($s0)
/* 10A0 */ lwc1   $f8, 0x14($t0)
/* 10A4 */ sw     $t5, 0x208($s0)
/* 10A8 */ sb     $t6, 0x20F($s0)
/* 10AC */ swc1   $f8, 0x204($s0)
/* 10B0 */ lbu    $t8, 0x2C($a3)
/* 10B4 */ lbu    $t7, 0x2C($v0)
/* 10B8 */ addu   $t9, $t7, $t8
/* 10BC */ bgez   $t9, .L10CC
/* 10C0 */ sra    $t1, $t9, 1
/* 10C4 */ addiu  $at, $t9, 0x1
/* 10C8 */ sra    $t1, $at, 1
.L10CC:
/* 10CC */ sh     $t1, 0x4E($sp)
/* 10D0 */ lb     $t2, 0x0($v1)
/* 10D4 */ addiu  $t9, $zero, 0x10
/* 10D8 */ addiu  $t1, $zero, 0x5
/* 10DC */ sb     $t2, 0x220($s0)
/* 10E0 */ lbu    $t4, 0x2D($a3)
/* 10E4 */ lbu    $t3, 0x2D($v0)
/* 10E8 */ addu   $t5, $t3, $t4
/* 10EC */ bgez   $t5, .L10FC
/* 10F0 */ sra    $t6, $t5, 1
/* 10F4 */ addiu  $at, $t5, 0x1
/* 10F8 */ sra    $t6, $at, 1
.L10FC:
/* 10FC */ sh     $t6, 0x4E($sp)
/* 1100 */ lb     $t7, 0x0($v1)
/* 1104 */ sb     $t7, 0x221($s0)
/* 1108 */ lh     $t8, 0x34($sp)
/* 110C */ sb     $t9, 0x222($s0)
/* 1110 */ sh     $zero, 0x1F8($s0)
/* 1114 */ sb     $t1, 0x20E($s0)
/* 1118 */ sw     $v0, 0x228($s0)
/* 111C */ sb     $t8, 0x221($s0)
/* 1120 */ lw     $ra, 0x1C($sp)
.L1124:
/* 1124 */ lw     $s0, 0x14($sp)
/* 1128 */ addiu  $sp, $sp, 0x58
/* 112C */ jr     $ra
/* 1130 */ nop

# nearest visible curve point before or behind the player that runs in his direction
glabel Kyte_findPointNearPlayer
/* 1134 */ lui    $gp, 0x0
/* 1138 */ ori    $gp, $gp, 0x0
/* 113C */ nop
/* 1140 */ addiu  $sp, $sp, -0xC8
/* 1144 */ sw     $s6, 0x64($sp)
/* 1148 */ sw     $s2, 0x54($sp)
/* 114C */ or     $s2, $a0, $zero
/* 1150 */ andi   $s6, $a2, 0xFF
/* 1154 */ sw     $ra, 0x74($sp)
/* 1158 */ sw     $fp, 0x70($sp)
/* 115C */ sw     $gp, 0x6C($sp)
/* 1160 */ sw     $s7, 0x68($sp)
/* 1164 */ sw     $s5, 0x60($sp)
/* 1168 */ sw     $s4, 0x5C($sp)
/* 116C */ sw     $s3, 0x58($sp)
/* 1170 */ sw     $s1, 0x50($sp)
/* 1174 */ sw     $s0, 0x4C($sp)
/* 1178 */ sdc1   $f26, 0x40($sp)
/* 117C */ sdc1   $f24, 0x38($sp)
/* 1180 */ sdc1   $f22, 0x30($sp)
/* 1184 */ sdc1   $f20, 0x28($sp)
/* 1188 */ sw     $a1, 0xCC($sp)
/* 118C */ sw     $a2, 0xD0($sp)
/* 1190 */ lw     $t6, GOT_gDLL_curves($gp)
/* 1194 */ addiu  $a0, $sp, 0xB8
/* 1198 */ lw     $t6, 0x0($t6)
/* 119C */ lw     $t7, 0x0($t6)
/* 11A0 */ lw     $t9, 0x10($t7)  # gDLL_curves[3]
/* 11A4 */ jalr   $t9
/* 11A8 */ nop
/* 11AC */ lw     $gp, 0x6C($sp)
/* 11B0 */ lw     $t8, 0xB8($sp)
/* 11B4 */ or     $s7, $zero, $zero
/* 11B8 */ lw     $at, GOT_ro($gp)
/* 11BC */ or     $s3, $zero, $zero
/* 11C0 */ blez   $t8, .L13C0
/* 11C4 */ lwc1   $f24, %lo(ro_4D4)($at)
/* 11C8 */ lui    $at, 0x3F80
/* 11CC */ addiu  $a0, $s2, 0x18
/* 11D0 */ mtc1   $at, $f26
/* 11D4 */ mtc1   $zero, $f22
/* 11D8 */ sw     $a0, 0x7C($sp)
/* 11DC */ or     $s4, $v0, $zero
/* 11E0 */ addiu  $fp, $sp, 0x8C
/* 11E4 */ addiu  $s5, $zero, -0x1
.L11E8:
/* 11E8 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 11EC */ lw     $s1, 0x4($s4)
/* 11F0 */ lw     $a0, 0x7C($sp)
/* 11F4 */ jalr   $t9
/* 11F8 */ addiu  $a1, $s1, 0x8
/* 11FC */ lh     $v0, 0x0($s2)
/* 1200 */ lbu    $t3, 0xCF($sp)
/* 1204 */ lw     $gp, 0x6C($sp)
/* 1208 */ sra    $t0, $v0, 8
/* 120C */ sll    $t1, $t0, 24
/* 1210 */ sra    $t2, $t1, 24
/* 1214 */ mov.s  $f20, $f0
/* 1218 */ beqz   $t3, .L122C
/* 121C */ or     $v0, $t2, $zero
/* 1220 */ addiu  $v0, $t2, 0x80
/* 1224 */ sll    $t4, $v0, 24
/* 1228 */ sra    $v0, $t4, 24
.L122C:
/* 122C */ lwc1   $f4, 0x8($s1)
/* 1230 */ lwc1   $f6, 0xC($s2)
/* 1234 */ lb     $t6, 0x2C($s1)
/* 1238 */ lw     $t9, GOT_vec3fRotate($gp)
/* 123C */ sub.s  $f8, $f4, $f6
/* 1240 */ subu   $s0, $t6, $v0
/* 1244 */ sll    $t7, $s0, 24
/* 1248 */ sra    $s0, $t7, 24
/* 124C */ swc1   $f8, 0x94($sp)
/* 1250 */ lwc1   $f16, 0x10($s2)
/* 1254 */ lwc1   $f10, 0xC($s1)
/* 1258 */ or     $a0, $fp, $zero
/* 125C */ addiu  $a1, $sp, 0x94
/* 1260 */ sub.s  $f18, $f10, $f16
/* 1264 */ swc1   $f18, 0x98($sp)
/* 1268 */ lwc1   $f6, 0x14($s2)
/* 126C */ lwc1   $f4, 0x10($s1)
/* 1270 */ sub.s  $f8, $f4, $f6
/* 1274 */ swc1   $f8, 0x9C($sp)
/* 1278 */ lh     $t8, 0x0($s2)
/* 127C */ sh     $zero, 0x8E($sp)
/* 1280 */ sh     $zero, 0x90($sp)
/* 1284 */ negu   $t0, $t8
/* 1288 */ jalr   $t9
/* 128C */ sh     $t0, 0x8C($sp)
/* 1290 */ lwc1   $f10, 0x8($s1)
/* 1294 */ c.lt.s $f20, $f24
/* 1298 */ lw     $gp, 0x6C($sp)
/* 129C */ swc1   $f10, 0xA0($sp)
/* 12A0 */ lwc1   $f16, 0xC($s1)
/* 12A4 */ swc1   $f16, 0xA4($sp)
/* 12A8 */ lwc1   $f18, 0x10($s1)
/* 12AC */ bc1f   .L13A8
/* 12B0 */ swc1   $f18, 0xA8($sp)
/* 12B4 */ bltz   $s0, .L12C4
/* 12B8 */ negu   $v0, $s0
/* 12BC */ b      .L12C4
/* 12C0 */ or     $v0, $s0, $zero
.L12C4:
/* 12C4 */ slti   $at, $v0, 0x40
/* 12C8 */ beql   $at, $zero, .L13AC
/* 12CC */ lw     $t5, 0xB8($sp)
/* 12D0 */ beqz   $s6, .L12E8
/* 12D4 */ lwc1   $f4, 0x9C($sp)
/* 12D8 */ c.lt.s $f4, $f22
/* 12DC */ nop
/* 12E0 */ bc1tl  .L1304
/* 12E4 */ lb     $t1, 0x19($s1)
.L12E8:
/* 12E8 */ bnez   $s6, .L13A8
/* 12EC */ lwc1   $f6, 0x9C($sp)
/* 12F0 */ c.lt.s $f22, $f6
/* 12F4 */ nop
/* 12F8 */ bc1fl  .L13AC
/* 12FC */ lw     $t5, 0xB8($sp)
/* 1300 */ lb     $t1, 0x19($s1)
.L1304:
/* 1304 */ addiu  $at, $zero, 0x22
/* 1308 */ bnel   $t1, $at, .L13AC
/* 130C */ lw     $t5, 0xB8($sp)
/* 1310 */ lhu    $t2, 0x4($s1)
/* 1314 */ slti   $at, $t2, 0x3
/* 1318 */ beql   $at, $zero, .L13AC
/* 131C */ lw     $t5, 0xB8($sp)
/* 1320 */ lh     $a0, 0x30($s1)
/* 1324 */ beql   $s5, $a0, .L1344
/* 1328 */ lh     $a0, 0x32($s1)
/* 132C */ lw     $t9, GOT_bitTableGet($gp)
/* 1330 */ jalr   $t9
/* 1334 */ nop
/* 1338 */ beqz   $v0, .L13A8
/* 133C */ lw     $gp, 0x6C($sp)
/* 1340 */ lh     $a0, 0x32($s1)
.L1344:
/* 1344 */ beq    $s5, $a0, .L1360
/* 1348 */ nop
/* 134C */ lw     $t9, GOT_bitTableGet($gp)
/* 1350 */ jalr   $t9
/* 1354 */ nop
/* 1358 */ bnez   $v0, .L13A8
/* 135C */ lw     $gp, 0x6C($sp)
.L1360:
/* 1360 */ lw     $t9, GOT_hitLinesMove($gp)
/* 1364 */ mfc1   $a2, $f26
/* 1368 */ addiu  $t3, $zero, 0x2
/* 136C */ addiu  $t4, $zero, 0xFF
/* 1370 */ sw     $t4, 0x20($sp)
/* 1374 */ sw     $t3, 0x18($sp)
/* 1378 */ addiu  $a0, $s2, 0xC
/* 137C */ addiu  $a1, $sp, 0xA0
/* 1380 */ or     $a3, $zero, $zero
/* 1384 */ sw     $zero, 0x10($sp)
/* 1388 */ sw     $s2, 0x14($sp)
/* 138C */ sw     $s5, 0x1C($sp)
/* 1390 */ jalr   $t9
/* 1394 */ sw     $zero, 0x24($sp)
/* 1398 */ bnez   $v0, .L13A8
/* 139C */ lw     $gp, 0x6C($sp)
/* 13A0 */ or     $s7, $s1, $zero
/* 13A4 */ mov.s  $f24, $f20
.L13A8:
/* 13A8 */ lw     $t5, 0xB8($sp)
.L13AC:
/* 13AC */ addiu  $s3, $s3, 0x1
/* 13B0 */ addiu  $s4, $s4, 0x8
/* 13B4 */ slt    $at, $s3, $t5
/* 13B8 */ bnez   $at, .L11E8
/* 13BC */ nop
.L13C0:
/* 13C0 */ or     $v0, $s7, $zero
/* 13C4 */ lw     $ra, 0x74($sp)
/* 13C8 */ ldc1   $f20, 0x28($sp)
/* 13CC */ ldc1   $f22, 0x30($sp)
/* 13D0 */ ldc1   $f24, 0x38($sp)
/* 13D4 */ ldc1   $f26, 0x40($sp)
/* 13D8 */ lw     $s0, 0x4C($sp)
/* 13DC */ lw     $s1, 0x50($sp)
/* 13E0 */ lw     $s2, 0x54($sp)
/* 13E4 */ lw     $s3, 0x58($sp)
/* 13E8 */ lw     $s4, 0x5C($sp)
/* 13EC */ lw     $s5, 0x60($sp)
/* 13F0 */ lw     $s6, 0x64($sp)
/* 13F4 */ lw     $s7, 0x68($sp)
/* 13F8 */ lw     $fp, 0x70($sp)
/* 13FC */ jr     $ra
/* 1400 */ addiu  $sp, $sp, 0xC8

# next curve point: link in the wanted group, else route search, else any link; remembers the last answer
glabel Kyte_chooseNextPoint
/* 1404 */ lui    $gp, 0x0
/* 1408 */ ori    $gp, $gp, 0x0
/* 140C */ nop
/* 1410 */ addiu  $sp, $sp, -0x30
/* 1414 */ sw     $s0, 0x18($sp)
/* 1418 */ or     $s0, $a0, $zero
/* 141C */ sw     $ra, 0x24($sp)
/* 1420 */ sw     $gp, 0x20($sp)
/* 1424 */ sw     $s1, 0x1C($sp)
/* 1428 */ sw     $a1, 0x34($sp)
/* 142C */ sw     $a2, 0x38($sp)
/* 1430 */ sw     $a3, 0x3C($sp)
/* 1434 */ lw     $t6, 0x34($sp)
/* 1438 */ lw     $t7, 0x230($s0)
/* 143C */ or     $s1, $zero, $zero
/* 1440 */ lw     $t9, 0x38($sp)
/* 1444 */ bne    $t6, $t7, .L1498
/* 1448 */ nop
/* 144C */ lw     $t8, 0x238($s0)
/* 1450 */ lw     $t0, 0x0($t9)
/* 1454 */ lw     $t1, 0x3C($sp)
/* 1458 */ bne    $t8, $t0, .L1498
/* 145C */ nop
/* 1460 */ lw     $t2, 0x23C($s0)
/* 1464 */ bne    $t1, $t2, .L1498
/* 1468 */ nop
/* 146C */ lw     $s1, 0x234($s0)
/* 1470 */ addiu  $t3, $s0, 0x1F4
/* 1474 */ beq    $t3, $s1, .L1498
/* 1478 */ nop
/* 147C */ lw     $t9, GOT_text($gp)
/* 1480 */ or     $a0, $s1, $zero
/* 1484 */ addiu  $t9, $t9, %lo(Kyte_checkPointBits)
/* 1488 */ jalr   $t9
/* 148C */ nop
/* 1490 */ lw     $gp, 0x20($sp)
/* 1494 */ or     $s1, $v0, $zero
.L1498:
/* 1498 */ bnez   $s1, .L16F8
/* 149C */ lw     $t4, 0x38($sp)
/* 14A0 */ lw     $a2, 0x0($t4)
/* 14A4 */ lw     $t8, 0x34($sp)
/* 14A8 */ bnez   $a2, .L14D8
/* 14AC */ nop
/* 14B0 */ lb     $t5, 0x22C($s0)
/* 14B4 */ lw     $t6, 0x34($sp)
/* 14B8 */ or     $s1, $zero, $zero
/* 14BC */ beqz   $t5, .L14D8
/* 14C0 */ nop
/* 14C4 */ lw     $t7, 0x1F0($s0)
/* 14C8 */ bne    $t6, $t7, .L14D8
/* 14CC */ nop
/* 14D0 */ b      .L14D8
/* 14D4 */ addiu  $s1, $s0, 0x1F4
.L14D8:
/* 14D8 */ bnez   $s1, .L16F8
/* 14DC */ addiu  $t9, $s0, 0x1F4
/* 14E0 */ bne    $t9, $t8, .L1530
/* 14E4 */ nop
/* 14E8 */ lw     $s1, 0x228($s0)
/* 14EC */ lw     $t1, 0x38($sp)
/* 14F0 */ lw     $t9, GOT_text($gp)
/* 14F4 */ lhu    $t0, 0x4($s1)
/* 14F8 */ addiu  $a0, $s0, 0x1D8
/* 14FC */ addiu  $t9, $t9, %lo(Kyte_clearCommand)
/* 1500 */ sw     $t0, 0x0($t1)
/* 1504 */ jalr   $t9
/* 1508 */ lw     $a1, 0x238($s0)
/* 150C */ lw     $gp, 0x20($sp)
/* 1510 */ lw     $t2, 0x38($sp)
/* 1514 */ addiu  $a0, $zero, 0x46E
/* 1518 */ lw     $t9, GOT_bitTableSet($gp)
/* 151C */ lw     $a1, 0x0($t2)
/* 1520 */ jalr   $t9
/* 1524 */ nop
/* 1528 */ b      .L16F8
/* 152C */ lw     $gp, 0x20($sp)
.L1530:
/* 1530 */ lw     $t9, GOT_text($gp)
/* 1534 */ or     $a0, $s0, $zero
/* 1538 */ lw     $a1, 0x34($sp)
/* 153C */ addiu  $t9, $t9, %lo(Kyte_chooseGroupPoint)
/* 1540 */ jalr   $t9
/* 1544 */ lw     $a3, 0x3C($sp)
/* 1548 */ lw     $gp, 0x20($sp)
/* 154C */ bnez   $v0, .L16F8
/* 1550 */ or     $s1, $v0, $zero
/* 1554 */ lw     $a1, 0x34($sp)
/* 1558 */ lhu    $t3, 0x4($a1)
/* 155C */ sw     $zero, 0x114($s0)
/* 1560 */ sh     $t3, 0x110($s0)
/* 1564 */ lw     $t4, 0x38($sp)
/* 1568 */ lhu    $t5, 0x4($a1)
/* 156C */ lw     $a2, 0x0($t4)
/* 1570 */ beq    $t5, $a2, .L1630
/* 1574 */ nop
/* 1578 */ bnez   $a2, .L15A0
/* 157C */ nop
/* 1580 */ lb     $t6, 0x22C($s0)
/* 1584 */ beqz   $t6, .L1598
/* 1588 */ nop
/* 158C */ lw     $a2, 0x1F0($s0)
/* 1590 */ b      .L1608
/* 1594 */ sw     $a2, 0x114($s0)
.L1598:
/* 1598 */ b      .L1608
/* 159C */ or     $a2, $zero, $zero
.L15A0:
/* 15A0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 15A4 */ jalr   $t9
/* 15A8 */ nop
/* 15AC */ lw     $gp, 0x20($sp)
/* 15B0 */ lw     $t7, 0x38($sp)
/* 15B4 */ or     $a0, $v0, $zero
/* 15B8 */ lw     $t9, GOT_gDLL_walkgroups($gp)
/* 15BC */ lw     $a1, 0x0($t7)
/* 15C0 */ lw     $t9, 0x0($t9)
/* 15C4 */ lw     $t8, 0x0($t9)
/* 15C8 */ lw     $t9, 0x34($t8)  # gDLL_walkgroups[12]
/* 15CC */ jalr   $t9
/* 15D0 */ nop
/* 15D4 */ lw     $gp, 0x20($sp)
/* 15D8 */ lw     $t0, 0x38($sp)
/* 15DC */ lw     $a1, 0x238($s0)
/* 15E0 */ lw     $t9, GOT_text($gp)
/* 15E4 */ lw     $t1, 0x0($t0)
/* 15E8 */ addiu  $a0, $s0, 0x1D8
/* 15EC */ addiu  $t9, $t9, %lo(Kyte_clearCommand)
/* 15F0 */ sh     $t1, 0x112($s0)
/* 15F4 */ jalr   $t9
/* 15F8 */ sw     $v0, 0x28($sp)
/* 15FC */ lw     $gp, 0x20($sp)
/* 1600 */ lw     $a2, 0x28($sp)
/* 1604 */ lw     $a1, 0x34($sp)
.L1608:
/* 1608 */ beqz   $a2, .L1630
/* 160C */ nop
/* 1610 */ lw     $t9, GOT_text($gp)
/* 1614 */ or     $a0, $s0, $zero
/* 1618 */ addiu  $t9, $t9, %lo(Kyte_chooseRoutePoint)
/* 161C */ jalr   $t9
/* 1620 */ nop
/* 1624 */ lw     $gp, 0x20($sp)
/* 1628 */ or     $s1, $v0, $zero
/* 162C */ lw     $a1, 0x34($sp)
.L1630:
/* 1630 */ bnel   $s1, $zero, .L16FC
/* 1634 */ lw     $t6, 0x34($sp)
/* 1638 */ lw     $t9, GOT_text($gp)
/* 163C */ or     $a0, $s0, $zero
/* 1640 */ addiu  $a2, $zero, -0x1
/* 1644 */ addiu  $t9, $t9, %lo(Kyte_chooseGroupPoint)
/* 1648 */ jalr   $t9
/* 164C */ lw     $a3, 0x3C($sp)
/* 1650 */ lw     $gp, 0x20($sp)
/* 1654 */ bnez   $v0, .L16B8
/* 1658 */ or     $s1, $v0, $zero
/* 165C */ lw     $t9, GOT_text($gp)
/* 1660 */ lw     $t2, 0x38($sp)
/* 1664 */ or     $a0, $s0, $zero
/* 1668 */ addiu  $t9, $t9, %lo(Kyte_chooseNearestLink)
/* 166C */ lw     $a1, 0x34($sp)
/* 1670 */ lw     $a3, 0x3C($sp)
/* 1674 */ jalr   $t9
/* 1678 */ lw     $a2, 0x0($t2)
/* 167C */ lw     $gp, 0x20($sp)
/* 1680 */ bnez   $v0, .L16F8
/* 1684 */ or     $s1, $v0, $zero
/* 1688 */ lw     $t9, GOT_text($gp)
/* 168C */ or     $a0, $s0, $zero
/* 1690 */ lw     $a1, 0x34($sp)
/* 1694 */ addiu  $t9, $t9, %lo(Kyte_chooseNearestLink)
/* 1698 */ addiu  $a2, $zero, -0x1
/* 169C */ jalr   $t9
/* 16A0 */ lw     $a3, 0x3C($sp)
/* 16A4 */ lw     $gp, 0x20($sp)
/* 16A8 */ bnez   $v0, .L16F8
/* 16AC */ or     $s1, $v0, $zero
/* 16B0 */ b      .L16F8
/* 16B4 */ lw     $s1, 0x34($sp)
.L16B8:
/* 16B8 */ lhu    $t3, 0x4($s1)
/* 16BC */ lw     $t4, 0x38($sp)
/* 16C0 */ lw     $t9, GOT_text($gp)
/* 16C4 */ addiu  $a0, $s0, 0x1D8
/* 16C8 */ sw     $t3, 0x0($t4)
/* 16CC */ addiu  $t9, $t9, %lo(Kyte_clearCommand)
/* 16D0 */ jalr   $t9
/* 16D4 */ lw     $a1, 0x238($s0)
/* 16D8 */ lw     $gp, 0x20($sp)
/* 16DC */ lw     $t5, 0x38($sp)
/* 16E0 */ addiu  $a0, $zero, 0x46E
/* 16E4 */ lw     $t9, GOT_bitTableSet($gp)
/* 16E8 */ lw     $a1, 0x0($t5)
/* 16EC */ jalr   $t9
/* 16F0 */ nop
/* 16F4 */ lw     $gp, 0x20($sp)
.L16F8:
/* 16F8 */ lw     $t6, 0x34($sp)
.L16FC:
/* 16FC */ sw     $s1, 0x234($s0)
/* 1700 */ or     $v0, $s1, $zero
/* 1704 */ sw     $t6, 0x230($s0)
/* 1708 */ lw     $t7, 0x38($sp)
/* 170C */ lw     $t8, 0x0($t7)
/* 1710 */ sw     $t8, 0x238($s0)
/* 1714 */ lw     $t9, 0x3C($sp)
/* 1718 */ sw     $t9, 0x23C($s0)
/* 171C */ lw     $ra, 0x24($sp)
/* 1720 */ lw     $s0, 0x18($sp)
/* 1724 */ lw     $s1, 0x1C($sp)
/* 1728 */ jr     $ra
/* 172C */ addiu  $sp, $sp, 0x30

# searches a route over the curve points to a target point and returns its next point
glabel Kyte_chooseRoutePoint
/* 1730 */ lui    $gp, 0x0
/* 1734 */ ori    $gp, $gp, 0x0
/* 1738 */ nop
/* 173C */ addiu  $sp, $sp, -0x30
/* 1740 */ sw     $s1, 0x24($sp)
/* 1744 */ or     $s1, $a0, $zero
/* 1748 */ sw     $ra, 0x2C($sp)
/* 174C */ sw     $gp, 0x28($sp)
/* 1750 */ sw     $s0, 0x20($sp)
/* 1754 */ sw     $a1, 0x34($sp)
/* 1758 */ sw     $a2, 0x38($sp)
/* 175C */ lw     $t6, 0x38($sp)
/* 1760 */ lw     $t7, 0x274($s1)
/* 1764 */ lw     $t8, 0x34($sp)
/* 1768 */ bne    $t6, $t7, .L17C8
/* 176C */ nop
/* 1770 */ lw     $t9, 0x270($s1)
/* 1774 */ bne    $t8, $t9, .L17C8
/* 1778 */ nop
/* 177C */ lw     $t9, GOT_routeNextPoint($gp)
/* 1780 */ addiu  $a0, $s1, 0x240
/* 1784 */ jalr   $t9
/* 1788 */ nop
/* 178C */ lw     $gp, 0x28($sp)
/* 1790 */ bnez   $v0, .L17A0
/* 1794 */ sw     $v0, 0x270($s1)
/* 1798 */ b      .L1850
/* 179C */ or     $v0, $zero, $zero
.L17A0:
/* 17A0 */ lw     $t9, GOT_text($gp)
/* 17A4 */ lw     $a0, 0x270($s1)
/* 17A8 */ addiu  $t9, $t9, %lo(Kyte_checkPointBits)
/* 17AC */ jalr   $t9
/* 17B0 */ nop
/* 17B4 */ lw     $gp, 0x28($sp)
/* 17B8 */ beqz   $v0, .L17C8
/* 17BC */ sw     $v0, 0x270($s1)
/* 17C0 */ b      .L1854
/* 17C4 */ lw     $ra, 0x2C($sp)
.L17C8:
/* 17C8 */ lw     $t9, GOT_routeInit($gp)
/* 17CC */ lw     $a2, 0x38($sp)
/* 17D0 */ lw     $t0, 0x88($s1)
/* 17D4 */ addiu  $s0, $s1, 0x240
/* 17D8 */ or     $a0, $s0, $zero
/* 17DC */ lw     $a1, 0x34($sp)
/* 17E0 */ addiu  $a3, $s1, 0x110
/* 17E4 */ addiu  $a2, $a2, 0x8
/* 17E8 */ jalr   $t9
/* 17EC */ sw     $t0, 0x10($sp)
/* 17F0 */ lw     $gp, 0x28($sp)
/* 17F4 */ or     $a0, $s0, $zero
/* 17F8 */ addiu  $a1, $zero, 0xC8
/* 17FC */ lw     $t9, GOT_routeSearch($gp)
/* 1800 */ jalr   $t9
/* 1804 */ nop
/* 1808 */ addiu  $at, $zero, 0x1
/* 180C */ beq    $v0, $at, .L181C
/* 1810 */ lw     $gp, 0x28($sp)
/* 1814 */ b      .L1850
/* 1818 */ or     $v0, $zero, $zero
.L181C:
/* 181C */ lw     $t9, GOT_routeBuild($gp)
/* 1820 */ or     $a0, $s0, $zero
/* 1824 */ jalr   $t9
/* 1828 */ nop
/* 182C */ lw     $gp, 0x28($sp)
/* 1830 */ or     $a0, $s0, $zero
/* 1834 */ lw     $t9, GOT_routeNextPoint($gp)
/* 1838 */ jalr   $t9
/* 183C */ nop
/* 1840 */ lw     $gp, 0x28($sp)
/* 1844 */ sw     $v0, 0x270($s1)
/* 1848 */ lw     $t1, 0x38($sp)
/* 184C */ sw     $t1, 0x274($s1)
.L1850:
/* 1850 */ lw     $ra, 0x2C($sp)
.L1854:
/* 1854 */ lw     $s0, 0x20($sp)
/* 1858 */ lw     $s1, 0x24($sp)
/* 185C */ jr     $ra
/* 1860 */ addiu  $sp, $sp, 0x30

# same code as Tricky_checkPointBits: returns the route point if its two game bits allow it, else 0
glabel Kyte_checkPointBits
/* 1864 */ lui    $gp, 0x0
/* 1868 */ ori    $gp, $gp, 0x0
/* 186C */ nop
/* 1870 */ addiu  $sp, $sp, -0x20
/* 1874 */ sw     $ra, 0x1C($sp)
/* 1878 */ sw     $gp, 0x18($sp)
/* 187C */ or     $a2, $a0, $zero
/* 1880 */ lh     $a1, 0x30($a2)
/* 1884 */ addiu  $at, $zero, -0x1
/* 1888 */ beql   $a1, $at, .L18B4
/* 188C */ lh     $a0, 0x32($a2)
/* 1890 */ lw     $t9, GOT_bitTableGet($gp)
/* 1894 */ or     $a0, $a1, $zero
/* 1898 */ sw     $a2, 0x20($sp)
/* 189C */ jalr   $t9
/* 18A0 */ nop
/* 18A4 */ lw     $gp, 0x18($sp)
/* 18A8 */ beqz   $v0, .L18E4
/* 18AC */ lw     $a2, 0x20($sp)
/* 18B0 */ lh     $a0, 0x32($a2)
.L18B4:
/* 18B4 */ addiu  $at, $zero, -0x1
/* 18B8 */ beq    $a0, $at, .L18DC
/* 18BC */ nop
/* 18C0 */ lw     $t9, GOT_bitTableGet($gp)
/* 18C4 */ sw     $a2, 0x20($sp)
/* 18C8 */ jalr   $t9
/* 18CC */ nop
/* 18D0 */ lw     $gp, 0x18($sp)
/* 18D4 */ bnez   $v0, .L18E4
/* 18D8 */ lw     $a2, 0x20($sp)
.L18DC:
/* 18DC */ b      .L18E8
/* 18E0 */ or     $v0, $a2, $zero
.L18E4:
/* 18E4 */ or     $v0, $zero, $zero
.L18E8:
/* 18E8 */ lw     $ra, 0x1C($sp)
/* 18EC */ addiu  $sp, $sp, 0x20
/* 18F0 */ jr     $ra
/* 18F4 */ nop

# among links, two levels deep, of the wanted group picks the one nearest to the player; those in view count more
glabel Kyte_chooseGroupPoint
/* 18F8 */ lui    $gp, 0x0
/* 18FC */ ori    $gp, $gp, 0x0
/* 1900 */ nop
/* 1904 */ addiu  $sp, $sp, -0xB8
/* 1908 */ sw     $s6, 0x3C($sp)
/* 190C */ or     $s6, $a2, $zero
/* 1910 */ sw     $ra, 0x4C($sp)
/* 1914 */ sw     $fp, 0x48($sp)
/* 1918 */ sw     $gp, 0x44($sp)
/* 191C */ sw     $s7, 0x40($sp)
/* 1920 */ sw     $s5, 0x38($sp)
/* 1924 */ sw     $s4, 0x34($sp)
/* 1928 */ sw     $s3, 0x30($sp)
/* 192C */ sw     $s2, 0x2C($sp)
/* 1930 */ sw     $s1, 0x28($sp)
/* 1934 */ sw     $s0, 0x24($sp)
/* 1938 */ sdc1   $f22, 0x18($sp)
/* 193C */ sdc1   $f20, 0x10($sp)
/* 1940 */ sw     $a0, 0xB8($sp)
/* 1944 */ sw     $a1, 0xBC($sp)
/* 1948 */ sw     $a3, 0xC4($sp)
/* 194C */ lw     $t7, GOT_data($gp)
/* 1950 */ addiu  $t6, $sp, 0x88
/* 1954 */ addiu  $t7, $t7, %lo(data_16C)
/* 1958 */ addiu  $t0, $t7, 0x30
.L195C:
/* 195C */ lw     $at, 0x0($t7)
/* 1960 */ addiu  $t7, $t7, 0xC
/* 1964 */ addiu  $t6, $t6, 0xC
/* 1968 */ sw     $at, -0xC($t6)
/* 196C */ lw     $at, -0x8($t7)
/* 1970 */ sw     $at, -0x8($t6)
/* 1974 */ lw     $at, -0x4($t7)
/* 1978 */ bne    $t7, $t0, .L195C
/* 197C */ sw     $at, -0x4($t6)
/* 1980 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1984 */ jalr   $t9
/* 1988 */ nop
/* 198C */ lw     $gp, 0x44($sp)
/* 1990 */ lw     $t1, 0xC4($sp)
/* 1994 */ sw     $v0, 0x74($sp)
/* 1998 */ addiu  $t2, $zero, 0x1
/* 199C */ sh     $t2, 0x86($sp)
/* 19A0 */ lw     $v0, 0xBC($sp)
/* 19A4 */ or     $v1, $zero, $zero
/* 19A8 */ or     $s0, $zero, $zero
/* 19AC */ addiu  $s5, $zero, -0x1
/* 19B0 */ lw     $fp, GOT_gDLL_curves($gp)
/* 19B4 */ sb     $t1, 0x6B($sp)
.L19B8:
/* 19B8 */ sll    $t3, $v1, 2
/* 19BC */ addu   $t4, $v0, $t3
/* 19C0 */ lw     $a0, 0x1C($t4)
/* 19C4 */ sh     $v1, 0x80($sp)
/* 19C8 */ bltzl  $a0, .L1BB0
/* 19CC */ lhu    $v1, 0x80($sp)
/* 19D0 */ sh     $v1, 0x80($sp)
/* 19D4 */ lb     $t5, 0x1B($v0)
/* 19D8 */ lhu    $t9, 0x86($sp)
/* 19DC */ lbu    $t0, 0x6B($sp)
/* 19E0 */ and    $t8, $t5, $t9
/* 19E4 */ bnel   $t8, $t0, .L1BB0
/* 19E8 */ lhu    $v1, 0x80($sp)
/* 19EC */ lw     $t2, 0x0($fp)
/* 19F0 */ sh     $v1, 0x80($sp)
/* 19F4 */ sll    $t6, $s0, 2
/* 19F8 */ lw     $t3, 0x0($t2)
/* 19FC */ addiu  $t1, $sp, 0x88
/* 1A00 */ addu   $s7, $t6, $t1
/* 1A04 */ lw     $t9, 0x1C($t3)  # gDLL_curves[6]
/* 1A08 */ jalr   $t9
/* 1A0C */ nop
/* 1A10 */ lw     $gp, 0x44($sp)
/* 1A14 */ beqz   $v0, .L1BAC
/* 1A18 */ sw     $v0, 0x0($s7)
/* 1A1C */ lh     $a0, 0x30($v0)
/* 1A20 */ beql   $s5, $a0, .L1A44
/* 1A24 */ lh     $a0, 0x32($v0)
/* 1A28 */ lw     $t9, GOT_bitTableGet($gp)
/* 1A2C */ jalr   $t9
/* 1A30 */ nop
/* 1A34 */ beqz   $v0, .L1BA8
/* 1A38 */ lw     $gp, 0x44($sp)
/* 1A3C */ lw     $v0, 0x0($s7)
/* 1A40 */ lh     $a0, 0x32($v0)
.L1A44:
/* 1A44 */ beql   $s5, $a0, .L1A68
/* 1A48 */ lhu    $t4, 0x4($v0)
/* 1A4C */ lw     $t9, GOT_bitTableGet($gp)
/* 1A50 */ jalr   $t9
/* 1A54 */ nop
/* 1A58 */ bnez   $v0, .L1BA8
/* 1A5C */ lw     $gp, 0x44($sp)
/* 1A60 */ lw     $v0, 0x0($s7)
/* 1A64 */ lhu    $t4, 0x4($v0)
.L1A68:
/* 1A68 */ or     $s1, $zero, $zero
/* 1A6C */ lbu    $s2, 0xC7($sp)
/* 1A70 */ beq    $s6, $t4, .L1A8C
/* 1A74 */ addiu  $s3, $s0, 0x1
/* 1A78 */ bnel   $s6, $s5, .L1BAC
/* 1A7C */ sw     $zero, 0x0($s7)
/* 1A80 */ lb     $t5, 0x1A($v0)
/* 1A84 */ slti   $at, $t5, 0x3
/* 1A88 */ beqz   $at, .L1BA8
.L1A8C:
/* 1A8C */ andi   $t8, $s3, 0xFFFF
/* 1A90 */ or     $s3, $t8, $zero
/* 1A94 */ sw     $s0, 0x5C($sp)
/* 1A98 */ addiu  $s4, $zero, 0x1
.L1A9C:
/* 1A9C */ lw     $v0, 0x0($s7)
/* 1AA0 */ sll    $t0, $s1, 2
/* 1AA4 */ addu   $t7, $v0, $t0
/* 1AA8 */ lw     $a0, 0x1C($t7)
/* 1AAC */ bltzl  $a0, .L1B74
/* 1AB0 */ addiu  $s1, $s1, 0x1
/* 1AB4 */ lb     $t6, 0x1B($v0)
/* 1AB8 */ and    $t1, $t6, $s4
/* 1ABC */ bnel   $t1, $s2, .L1B74
/* 1AC0 */ addiu  $s1, $s1, 0x1
/* 1AC4 */ lw     $t4, 0x0($fp)
/* 1AC8 */ sll    $t3, $s3, 2
/* 1ACC */ addiu  $t9, $sp, 0x88
/* 1AD0 */ lw     $t5, 0x0($t4)
/* 1AD4 */ addu   $s0, $t3, $t9
/* 1AD8 */ lw     $t9, 0x1C($t5)  # gDLL_curves[6]
/* 1ADC */ jalr   $t9
/* 1AE0 */ nop
/* 1AE4 */ lw     $gp, 0x44($sp)
/* 1AE8 */ beqz   $v0, .L1B70
/* 1AEC */ sw     $v0, 0x0($s0)
/* 1AF0 */ lh     $a0, 0x30($v0)
/* 1AF4 */ beql   $s5, $a0, .L1B18
/* 1AF8 */ lh     $a0, 0x32($v0)
/* 1AFC */ lw     $t9, GOT_bitTableGet($gp)
/* 1B00 */ jalr   $t9
/* 1B04 */ nop
/* 1B08 */ beqz   $v0, .L1B6C
/* 1B0C */ lw     $gp, 0x44($sp)
/* 1B10 */ lw     $v0, 0x0($s0)
/* 1B14 */ lh     $a0, 0x32($v0)
.L1B18:
/* 1B18 */ beql   $s5, $a0, .L1B3C
/* 1B1C */ lhu    $t8, 0x4($v0)
/* 1B20 */ lw     $t9, GOT_bitTableGet($gp)
/* 1B24 */ jalr   $t9
/* 1B28 */ nop
/* 1B2C */ bnez   $v0, .L1B6C
/* 1B30 */ lw     $gp, 0x44($sp)
/* 1B34 */ lw     $v0, 0x0($s0)
/* 1B38 */ lhu    $t8, 0x4($v0)
.L1B3C:
/* 1B3C */ beql   $s6, $t8, .L1B60
/* 1B40 */ addiu  $s3, $s3, 0x1
/* 1B44 */ bnel   $s6, $s5, .L1B70
/* 1B48 */ sw     $zero, 0x0($s0)
/* 1B4C */ lb     $t0, 0x1A($v0)
/* 1B50 */ slti   $at, $t0, 0x3
/* 1B54 */ beql   $at, $zero, .L1B70
/* 1B58 */ sw     $zero, 0x0($s0)
/* 1B5C */ addiu  $s3, $s3, 0x1
.L1B60:
/* 1B60 */ andi   $t7, $s3, 0xFFFF
/* 1B64 */ b      .L1B70
/* 1B68 */ or     $s3, $t7, $zero
.L1B6C:
/* 1B6C */ sw     $zero, 0x0($s0)
.L1B70:
/* 1B70 */ addiu  $s1, $s1, 0x1
.L1B74:
/* 1B74 */ andi   $t6, $s1, 0xFFFF
/* 1B78 */ slti   $at, $t6, 0x4
/* 1B7C */ sll    $t1, $s4, 1
/* 1B80 */ sll    $t3, $s2, 1
/* 1B84 */ andi   $s2, $t3, 0xFF
/* 1B88 */ andi   $s4, $t1, 0xFFFF
/* 1B8C */ bnez   $at, .L1A9C
/* 1B90 */ or     $s1, $t6, $zero
/* 1B94 */ lw     $s0, 0x5C($sp)
/* 1B98 */ addiu  $s0, $s0, 0x4
/* 1B9C */ andi   $t5, $s0, 0xFFFF
/* 1BA0 */ b      .L1BAC
/* 1BA4 */ or     $s0, $t5, $zero
.L1BA8:
/* 1BA8 */ sw     $zero, 0x0($s7)
.L1BAC:
/* 1BAC */ lhu    $v1, 0x80($sp)
.L1BB0:
/* 1BB0 */ lhu    $t8, 0x86($sp)
/* 1BB4 */ lbu    $t7, 0x6B($sp)
/* 1BB8 */ addiu  $v1, $v1, 0x1
/* 1BBC */ andi   $t9, $v1, 0xFFFF
/* 1BC0 */ slti   $at, $t9, 0x4
/* 1BC4 */ sll    $t0, $t8, 1
/* 1BC8 */ sll    $t6, $t7, 1
/* 1BCC */ sb     $t6, 0x6B($sp)
/* 1BD0 */ sh     $t0, 0x86($sp)
/* 1BD4 */ or     $v1, $t9, $zero
/* 1BD8 */ bnez   $at, .L19B8
/* 1BDC */ lw     $v0, 0xBC($sp)
/* 1BE0 */ beqz   $s0, .L1CF4
/* 1BE4 */ or     $v0, $zero, $zero
/* 1BE8 */ lw     $s1, 0x74($sp)
/* 1BEC */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 1BF0 */ lw     $a1, 0x88($sp)
/* 1BF4 */ addiu  $s1, $s1, 0x18
/* 1BF8 */ or     $a0, $s1, $zero
/* 1BFC */ jalr   $t9
/* 1C00 */ addiu  $a1, $a1, 0x8
/* 1C04 */ lw     $gp, 0x44($sp)
/* 1C08 */ mov.s  $f22, $f0
/* 1C0C */ or     $s2, $zero, $zero
/* 1C10 */ or     $v1, $zero, $zero
/* 1C14 */ blez   $s0, .L1CBC
/* 1C18 */ sw     $s0, 0x5C($sp)
.L1C1C:
/* 1C1C */ sll    $t2, $v1, 2
/* 1C20 */ addiu  $t3, $sp, 0x88
/* 1C24 */ addu   $s0, $t2, $t3
/* 1C28 */ lw     $v0, 0x0($s0)
/* 1C2C */ sh     $v1, 0x80($sp)
/* 1C30 */ beql   $v0, $zero, .L1CA4
/* 1C34 */ lhu    $v1, 0x80($sp)
/* 1C38 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 1C3C */ or     $a0, $s1, $zero
/* 1C40 */ addiu  $a1, $v0, 0x8
/* 1C44 */ jalr   $t9
/* 1C48 */ sh     $v1, 0x80($sp)
/* 1C4C */ lw     $gp, 0x44($sp)
/* 1C50 */ lw     $a0, 0x0($s0)
/* 1C54 */ mov.s  $f20, $f0
/* 1C58 */ lw     $t9, GOT_trackSphereInView($gp)
/* 1C5C */ addiu  $a1, $zero, 0x0
/* 1C60 */ addiu  $a0, $a0, 0x8
/* 1C64 */ jalr   $t9
/* 1C68 */ nop
/* 1C6C */ beqz   $v0, .L1C88
/* 1C70 */ lw     $gp, 0x44($sp)
/* 1C74 */ lui    $at, 0x3D80
/* 1C78 */ mtc1   $at, $f4
/* 1C7C */ nop
/* 1C80 */ mul.s  $f20, $f20, $f4
/* 1C84 */ nop
.L1C88:
/* 1C88 */ c.lt.s $f20, $f22
/* 1C8C */ nop
/* 1C90 */ bc1fl  .L1CA4
/* 1C94 */ lhu    $v1, 0x80($sp)
/* 1C98 */ mov.s  $f22, $f20
/* 1C9C */ lhu    $s2, 0x80($sp)
/* 1CA0 */ lhu    $v1, 0x80($sp)
.L1CA4:
/* 1CA4 */ lw     $t5, 0x5C($sp)
/* 1CA8 */ addiu  $v1, $v1, 0x1
/* 1CAC */ andi   $t4, $v1, 0xFFFF
/* 1CB0 */ slt    $at, $t4, $t5
/* 1CB4 */ bnez   $at, .L1C1C
/* 1CB8 */ or     $v1, $t4, $zero
.L1CBC:
/* 1CBC */ or     $v1, $s2, $zero
/* 1CC0 */ sll    $t9, $s2, 2
/* 1CC4 */ bgez   $v1, .L1CD8
/* 1CC8 */ andi   $t8, $v1, 0x3
/* 1CCC */ beqz   $t8, .L1CD8
/* 1CD0 */ nop
/* 1CD4 */ addiu  $t8, $t8, -0x4
.L1CD8:
/* 1CD8 */ sll    $t0, $t8, 2
/* 1CDC */ negu   $t7, $t0
/* 1CE0 */ addu   $t6, $t9, $t7
/* 1CE4 */ addiu  $t1, $sp, 0x88
/* 1CE8 */ addu   $t2, $t6, $t1
/* 1CEC */ b      .L1CF4
/* 1CF0 */ lw     $v0, 0x0($t2)
.L1CF4:
/* 1CF4 */ lw     $ra, 0x4C($sp)
/* 1CF8 */ ldc1   $f20, 0x10($sp)
/* 1CFC */ ldc1   $f22, 0x18($sp)
/* 1D00 */ lw     $s0, 0x24($sp)
/* 1D04 */ lw     $s1, 0x28($sp)
/* 1D08 */ lw     $s2, 0x2C($sp)
/* 1D0C */ lw     $s3, 0x30($sp)
/* 1D10 */ lw     $s4, 0x34($sp)
/* 1D14 */ lw     $s5, 0x38($sp)
/* 1D18 */ lw     $s6, 0x3C($sp)
/* 1D1C */ lw     $s7, 0x40($sp)
/* 1D20 */ lw     $fp, 0x48($sp)
/* 1D24 */ jr     $ra
/* 1D28 */ addiu  $sp, $sp, 0xB8

# picks the linked curve point nearest to the player
glabel Kyte_chooseNearestLink
/* 1D2C */ lui    $gp, 0x0
/* 1D30 */ ori    $gp, $gp, 0x0
/* 1D34 */ nop
/* 1D38 */ addiu  $sp, $sp, -0x78
/* 1D3C */ sw     $fp, 0x40($sp)
/* 1D40 */ sw     $s4, 0x2C($sp)
/* 1D44 */ sw     $s3, 0x28($sp)
/* 1D48 */ or     $s3, $a1, $zero
/* 1D4C */ or     $s4, $a3, $zero
/* 1D50 */ or     $fp, $a2, $zero
/* 1D54 */ sw     $ra, 0x44($sp)
/* 1D58 */ sw     $gp, 0x3C($sp)
/* 1D5C */ sw     $s7, 0x38($sp)
/* 1D60 */ sw     $s6, 0x34($sp)
/* 1D64 */ sw     $s5, 0x30($sp)
/* 1D68 */ sw     $s2, 0x24($sp)
/* 1D6C */ sw     $s1, 0x20($sp)
/* 1D70 */ sw     $s0, 0x1C($sp)
/* 1D74 */ sdc1   $f20, 0x10($sp)
/* 1D78 */ sw     $a0, 0x78($sp)
/* 1D7C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1D80 */ jalr   $t9
/* 1D84 */ nop
/* 1D88 */ lw     $gp, 0x3C($sp)
/* 1D8C */ sw     $v0, 0x5C($sp)
/* 1D90 */ or     $s0, $zero, $zero
/* 1D94 */ or     $s5, $zero, $zero
/* 1D98 */ addiu  $s2, $zero, 0x1
/* 1D9C */ addiu  $s7, $zero, -0x1
/* 1DA0 */ lw     $s6, GOT_gDLL_curves($gp)
.L1DA4:
/* 1DA4 */ sll    $t6, $s0, 2
/* 1DA8 */ addu   $t7, $s3, $t6
/* 1DAC */ lw     $a0, 0x1C($t7)
/* 1DB0 */ bltzl  $a0, .L1E1C
/* 1DB4 */ addiu  $s0, $s0, 0x1
/* 1DB8 */ lb     $t8, 0x1B($s3)
/* 1DBC */ and    $t9, $t8, $s2
/* 1DC0 */ bnel   $t9, $s4, .L1E1C
/* 1DC4 */ addiu  $s0, $s0, 0x1
/* 1DC8 */ lw     $t3, 0x0($s6)
/* 1DCC */ sll    $t1, $s5, 2
/* 1DD0 */ addiu  $t2, $sp, 0x68
/* 1DD4 */ lw     $t4, 0x0($t3)
/* 1DD8 */ addu   $s1, $t1, $t2
/* 1DDC */ lw     $t9, 0x1C($t4)  # gDLL_curves[6]
/* 1DE0 */ jalr   $t9
/* 1DE4 */ nop
/* 1DE8 */ lw     $gp, 0x3C($sp)
/* 1DEC */ beqz   $v0, .L1E18
/* 1DF0 */ sw     $v0, 0x0($s1)
/* 1DF4 */ beql   $fp, $s7, .L1E10
/* 1DF8 */ addiu  $s5, $s5, 0x1
/* 1DFC */ lhu    $t5, 0x4($s3)
/* 1E00 */ lhu    $t7, 0x4($v0)
/* 1E04 */ bnel   $t5, $t7, .L1E1C
/* 1E08 */ addiu  $s0, $s0, 0x1
/* 1E0C */ addiu  $s5, $s5, 0x1
.L1E10:
/* 1E10 */ andi   $t8, $s5, 0xFFFF
/* 1E14 */ or     $s5, $t8, $zero
.L1E18:
/* 1E18 */ addiu  $s0, $s0, 0x1
.L1E1C:
/* 1E1C */ andi   $t0, $s0, 0xFFFF
/* 1E20 */ slti   $at, $t0, 0x4
/* 1E24 */ sll    $t1, $s2, 1
/* 1E28 */ sll    $t3, $s4, 1
/* 1E2C */ or     $s4, $t3, $zero
/* 1E30 */ andi   $s2, $t1, 0xFFFF
/* 1E34 */ bnez   $at, .L1DA4
/* 1E38 */ or     $s0, $t0, $zero
/* 1E3C */ beqz   $s5, .L1EDC
/* 1E40 */ lw     $s1, 0x5C($sp)
/* 1E44 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 1E48 */ lw     $a1, 0x68($sp)
/* 1E4C */ addiu  $s1, $s1, 0x18
/* 1E50 */ or     $a0, $s1, $zero
/* 1E54 */ jalr   $t9
/* 1E58 */ addiu  $a1, $a1, 0x8
/* 1E5C */ slti   $at, $s5, 0x2
/* 1E60 */ lw     $gp, 0x3C($sp)
/* 1E64 */ mov.s  $f20, $f0
/* 1E68 */ or     $s2, $zero, $zero
/* 1E6C */ addiu  $s0, $zero, 0x1
/* 1E70 */ bnez   $at, .L1EC8
/* 1E74 */ or     $s3, $s5, $zero
/* 1E78 */ addiu  $s4, $sp, 0x68
.L1E7C:
/* 1E7C */ sll    $t4, $s0, 2
/* 1E80 */ addu   $t9, $s4, $t4
/* 1E84 */ lw     $a1, 0x0($t9)
/* 1E88 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 1E8C */ or     $a0, $s1, $zero
/* 1E90 */ addiu  $a1, $a1, 0x8
/* 1E94 */ jalr   $t9
/* 1E98 */ nop
/* 1E9C */ c.lt.s $f0, $f20
/* 1EA0 */ lw     $gp, 0x3C($sp)
/* 1EA4 */ bc1fl  .L1EB8
/* 1EA8 */ addiu  $s0, $s0, 0x1
/* 1EAC */ mov.s  $f20, $f0
/* 1EB0 */ andi   $s2, $s0, 0xFFFF
/* 1EB4 */ addiu  $s0, $s0, 0x1
.L1EB8:
/* 1EB8 */ andi   $t6, $s0, 0xFFFF
/* 1EBC */ slt    $at, $t6, $s3
/* 1EC0 */ bnez   $at, .L1E7C
/* 1EC4 */ or     $s0, $t6, $zero
.L1EC8:
/* 1EC8 */ addiu  $s4, $sp, 0x68
/* 1ECC */ sll    $t5, $s2, 2
/* 1ED0 */ addu   $t7, $s4, $t5
/* 1ED4 */ b      .L1EE0
/* 1ED8 */ lw     $v0, 0x0($t7)
.L1EDC:
/* 1EDC */ or     $v0, $zero, $zero
.L1EE0:
/* 1EE0 */ lw     $ra, 0x44($sp)
/* 1EE4 */ ldc1   $f20, 0x10($sp)
/* 1EE8 */ lw     $s0, 0x1C($sp)
/* 1EEC */ lw     $s1, 0x20($sp)
/* 1EF0 */ lw     $s2, 0x24($sp)
/* 1EF4 */ lw     $s3, 0x28($sp)
/* 1EF8 */ lw     $s4, 0x2C($sp)
/* 1EFC */ lw     $s5, 0x30($sp)
/* 1F00 */ lw     $s6, 0x34($sp)
/* 1F04 */ lw     $s7, 0x38($sp)
/* 1F08 */ lw     $fp, 0x40($sp)
/* 1F0C */ jr     $ra
/* 1F10 */ addiu  $sp, $sp, 0x78

# nearest object of group 0x30 whose type mask (its export 10) fits
glabel Kyte_findSpotObject
/* 1F14 */ lui    $gp, 0x0
/* 1F18 */ ori    $gp, $gp, 0x0
/* 1F1C */ nop
/* 1F20 */ addiu  $sp, $sp, -0x58
/* 1F24 */ sw     $s3, 0x28($sp)
/* 1F28 */ sw     $s2, 0x24($sp)
/* 1F2C */ or     $s2, $a1, $zero
/* 1F30 */ or     $s3, $a0, $zero
/* 1F34 */ sw     $ra, 0x34($sp)
/* 1F38 */ sw     $gp, 0x30($sp)
/* 1F3C */ sw     $s4, 0x2C($sp)
/* 1F40 */ sw     $s1, 0x20($sp)
/* 1F44 */ sw     $s0, 0x1C($sp)
/* 1F48 */ sdc1   $f20, 0x10($sp)
/* 1F4C */ lw     $t9, GOT_objGetGroup($gp)
/* 1F50 */ lw     $at, GOT_ro($gp)
/* 1F54 */ or     $s4, $zero, $zero
/* 1F58 */ addiu  $a0, $zero, 0x30
/* 1F5C */ addiu  $a1, $sp, 0x4C
/* 1F60 */ jalr   $t9
/* 1F64 */ lwc1   $f20, %lo(ro_4D8)($at)
/* 1F68 */ lw     $t6, 0x4C($sp)
/* 1F6C */ lw     $gp, 0x30($sp)
/* 1F70 */ or     $s1, $zero, $zero
/* 1F74 */ blez   $t6, .L1FE4
/* 1F78 */ or     $s0, $v0, $zero
/* 1F7C */ lw     $a0, 0x0($s0)
.L1F80:
/* 1F80 */ lw     $t7, 0x68($a0)
/* 1F84 */ lw     $t8, 0x0($t7)
/* 1F88 */ lw     $t9, 0x2C($t8)
/* 1F8C */ jalr   $t9
/* 1F90 */ nop
/* 1F94 */ and    $t0, $v0, $s2
/* 1F98 */ beqz   $t0, .L1FCC
/* 1F9C */ lw     $gp, 0x30($sp)
/* 1FA0 */ lw     $t9, GOT_vec3fDistanceSquared($gp)
/* 1FA4 */ lw     $a1, 0x0($s0)
/* 1FA8 */ addiu  $a0, $s3, 0x18
/* 1FAC */ jalr   $t9
/* 1FB0 */ addiu  $a1, $a1, 0x18
/* 1FB4 */ c.lt.s $f0, $f20
/* 1FB8 */ lw     $gp, 0x30($sp)
/* 1FBC */ bc1fl  .L1FD0
/* 1FC0 */ lw     $t1, 0x4C($sp)
/* 1FC4 */ lw     $s4, 0x0($s0)
/* 1FC8 */ mov.s  $f20, $f0
.L1FCC:
/* 1FCC */ lw     $t1, 0x4C($sp)
.L1FD0:
/* 1FD0 */ addiu  $s1, $s1, 0x1
/* 1FD4 */ addiu  $s0, $s0, 0x4
/* 1FD8 */ slt    $at, $s1, $t1
/* 1FDC */ bnel   $at, $zero, .L1F80
/* 1FE0 */ lw     $a0, 0x0($s0)
.L1FE4:
/* 1FE4 */ or     $v0, $s4, $zero
/* 1FE8 */ lw     $ra, 0x34($sp)
/* 1FEC */ ldc1   $f20, 0x10($sp)
/* 1FF0 */ lw     $s0, 0x1C($sp)
/* 1FF4 */ lw     $s1, 0x20($sp)
/* 1FF8 */ lw     $s2, 0x24($sp)
/* 1FFC */ lw     $s3, 0x28($sp)
/* 2000 */ lw     $s4, 0x2C($sp)
/* 2004 */ jr     $ra
/* 2008 */ addiu  $sp, $sp, 0x58

# sets up the movement record with the three ways to move and their speeds
glabel Kyte_initMovement
/* 200C */ lui    $gp, 0x0
/* 2010 */ ori    $gp, $gp, 0x0
/* 2014 */ nop
/* 2018 */ lw     $v0, GOT_bss($gp)
/* 201C */ sw     $a0, 0x0($sp)
/* 2020 */ lui    $at, 0x3F00
/* 2024 */ addiu  $v0, $v0, %lo(bss_0)
/* 2028 */ mtc1   $at, $f4
/* 202C */ sll    $t6, $a3, 2
/* 2030 */ mtc1   $zero, $f6
/* 2034 */ subu   $t6, $t6, $a3
/* 2038 */ lui    $at, 0x4020
/* 203C */ mtc1   $at, $f8
/* 2040 */ sll    $t6, $t6, 3
/* 2044 */ addu   $t7, $t6, $a2
/* 2048 */ addiu  $t8, $zero, -0x1
/* 204C */ lw     $t9, GOT_text($gp)
/* 2050 */ lw     $t0, GOT_text($gp)
/* 2054 */ lw     $t1, GOT_text($gp)
/* 2058 */ sw     $a3, 0x0($a1)
/* 205C */ sw     $a3, 0x4($a1)
/* 2060 */ sw     $a3, 0xC($a1)
/* 2064 */ sw     $t7, 0x1C($a1)
/* 2068 */ sw     $a2, 0x20($a1)
/* 206C */ sw     $t8, 0x10($a1)
/* 2070 */ sh     $zero, 0x24($a1)
/* 2074 */ sh     $zero, 0x2C($a1)
/* 2078 */ swc1   $f4, 0x14($a1)
/* 207C */ swc1   $f6, 0x18($a1)
/* 2080 */ swc1   $f8, 0x4($a2)
/* 2084 */ addiu  $t9, $t9, %lo(Kyte_moveFlying)
/* 2088 */ addiu  $t0, $t0, %lo(Kyte_moveSlow)
/* 208C */ addiu  $t1, $t1, %lo(Kyte_moveGrounded)
/* 2090 */ sw     $t9, 0x0($v0)
/* 2094 */ sw     $t0, 0x4($v0)
/* 2098 */ sw     $t1, 0x8($v0)
/* 209C */ jr     $ra
/* 20A0 */ nop

# advances along the curve, keeps the height, calls the present way to move and changes it by speed
glabel Kyte_moveOnCurve
/* 20A4 */ lui    $gp, 0x0
/* 20A8 */ ori    $gp, $gp, 0x0
/* 20AC */ nop
/* 20B0 */ addiu  $sp, $sp, -0xA8
/* 20B4 */ sw     $s1, 0x2C($sp)
/* 20B8 */ sw     $s0, 0x28($sp)
/* 20BC */ or     $s0, $a1, $zero
/* 20C0 */ or     $s1, $a0, $zero
/* 20C4 */ sw     $ra, 0x34($sp)
/* 20C8 */ sw     $gp, 0x30($sp)
/* 20CC */ sw     $a2, 0xB0($sp)
/* 20D0 */ sw     $a3, 0xB4($sp)
/* 20D4 */ mtc1   $zero, $f4
/* 20D8 */ sw     $zero, 0x7C($sp)
/* 20DC */ sw     $zero, 0x74($sp)
/* 20E0 */ swc1   $f4, 0x98($sp)
/* 20E4 */ lw     $t6, 0x1C($s0)
/* 20E8 */ lui    $at, 0x4000
/* 20EC */ mtc1   $zero, $f2
/* 20F0 */ sw     $t6, 0x9C($sp)
/* 20F4 */ lbu    $t7, 0x2E($s0)
/* 20F8 */ mtc1   $at, $f16
/* 20FC */ bnel   $t7, $zero, .L2144
/* 2100 */ lui    $at, 0x4020
/* 2104 */ lw     $t9, GOT_objGetPlayer($gp)
/* 2108 */ swc1   $f16, 0x58($sp)
/* 210C */ jalr   $t9
/* 2110 */ nop
/* 2114 */ lw     $gp, 0x30($sp)
/* 2118 */ addiu  $a0, $v0, 0x18
/* 211C */ addiu  $a1, $s1, 0x18
/* 2120 */ lw     $t9, GOT_vec3fDistance($gp)
/* 2124 */ jalr   $t9
/* 2128 */ nop
/* 212C */ lui    $at, 0x43C8
/* 2130 */ mtc1   $at, $f6
/* 2134 */ lw     $gp, 0x30($sp)
/* 2138 */ lwc1   $f16, 0x58($sp)
/* 213C */ div.s  $f2, $f0, $f6
/* 2140 */ lui    $at, 0x4020
.L2144:
/* 2144 */ mtc1   $at, $f8
/* 2148 */ lw     $t8, 0x20($s0)
/* 214C */ lui    $at, 0x3F80
/* 2150 */ add.s  $f10, $f8, $f2
/* 2154 */ swc1   $f10, 0x4($t8)
/* 2158 */ lw     $t9, 0xB8($sp)
/* 215C */ lw     $t1, 0xB4($sp)
/* 2160 */ beqz   $t9, .L2178
/* 2164 */ sll    $t2, $t1, 2
/* 2168 */ lui    $at, 0xBF80
/* 216C */ mtc1   $at, $f14
/* 2170 */ b      .L2184
/* 2174 */ lw     $t0, 0x20($s0)
.L2178:
/* 2178 */ mtc1   $at, $f14
/* 217C */ nop
/* 2180 */ lw     $t0, 0x20($s0)
.L2184:
/* 2184 */ subu   $t2, $t2, $t1
/* 2188 */ sll    $t2, $t2, 3
/* 218C */ addu   $t3, $t0, $t2
/* 2190 */ lwc1   $f18, 0x4($t3)
/* 2194 */ lwc1   $f6, 0x14($s0)
/* 2198 */ lui    $at, 0x4170
/* 219C */ mul.s  $f4, $f18, $f14
/* 21A0 */ mtc1   $at, $f8
/* 21A4 */ lw     $t4, 0x9C($sp)
/* 21A8 */ sub.s  $f0, $f4, $f6
/* 21AC */ div.s  $f2, $f0, $f8
/* 21B0 */ swc1   $f2, 0xA4($sp)
/* 21B4 */ lwc1   $f12, 0xC($t4)
/* 21B8 */ c.lt.s $f12, $f2
/* 21BC */ nop
/* 21C0 */ bc1fl  .L21D4
/* 21C4 */ neg.s  $f0, $f12
/* 21C8 */ b      .L21E8
/* 21CC */ swc1   $f12, 0xA4($sp)
/* 21D0 */ neg.s  $f0, $f12
.L21D4:
/* 21D4 */ c.lt.s $f2, $f0
/* 21D8 */ nop
/* 21DC */ bc1fl  .L21EC
/* 21E0 */ lwc1   $f10, 0xC($s1)
/* 21E4 */ swc1   $f0, 0xA4($sp)
.L21E8:
/* 21E8 */ lwc1   $f10, 0xC($s1)
.L21EC:
/* 21EC */ swc1   $f10, 0x88($sp)
/* 21F0 */ lwc1   $f18, 0x10($s1)
/* 21F4 */ swc1   $f18, 0x8C($sp)
/* 21F8 */ lwc1   $f4, 0x14($s1)
/* 21FC */ sw     $zero, 0x78($sp)
/* 2200 */ swc1   $f4, 0x90($sp)
/* 2204 */ lhu    $v0, 0x2C($s0)
/* 2208 */ andi   $t5, $v0, 0x8
/* 220C */ beqz   $t5, .L2394
/* 2210 */ andi   $t6, $v0, 0x100
/* 2214 */ beqz   $t6, .L2230
/* 2218 */ andi   $t1, $v0, 0x80
/* 221C */ lw     $t7, 0xB0($sp)
/* 2220 */ addiu  $t9, $zero, 0x1
/* 2224 */ lw     $t8, 0x9C($t7)
/* 2228 */ lwc1   $f16, 0xC($t8)
/* 222C */ sw     $t9, 0x78($sp)
.L2230:
/* 2230 */ beql   $t1, $zero, .L2344
/* 2234 */ lw     $t3, 0x78($sp)
/* 2238 */ lw     $t9, GOT_text($gp)
/* 223C */ or     $a0, $s1, $zero
/* 2240 */ addiu  $a1, $zero, 0x4
/* 2244 */ addiu  $t9, $t9, %lo(Kyte_findSpotObject)
/* 2248 */ jalr   $t9
/* 224C */ swc1   $f16, 0x58($sp)
/* 2250 */ lw     $gp, 0x30($sp)
/* 2254 */ lwc1   $f16, 0x58($sp)
/* 2258 */ beqz   $v0, .L2340
/* 225C */ or     $a0, $v0, $zero
/* 2260 */ sw     $v0, 0x50($sp)
/* 2264 */ swc1   $f16, 0x58($sp)
/* 2268 */ lw     $t0, 0x68($v0)
/* 226C */ addiu  $a1, $zero, 0x1
/* 2270 */ addiu  $a2, $sp, 0x94
/* 2274 */ lw     $t2, 0x0($t0)
/* 2278 */ lw     $t9, 0x28($t2)
/* 227C */ jalr   $t9
/* 2280 */ nop
/* 2284 */ lw     $gp, 0x30($sp)
/* 2288 */ lw     $a0, 0x50($sp)
/* 228C */ beqz   $v0, .L2340
/* 2290 */ lwc1   $f16, 0x58($sp)
/* 2294 */ lwc1   $f6, 0x94($sp)
/* 2298 */ mtc1   $zero, $f8
/* 229C */ addiu  $t3, $zero, 0x1
/* 22A0 */ sw     $t3, 0x78($sp)
/* 22A4 */ c.eq.s $f6, $f8
/* 22A8 */ nop
/* 22AC */ bc1tl  .L2308
/* 22B0 */ lw     $t8, 0x68($a0)
/* 22B4 */ sw     $a0, 0x50($sp)
/* 22B8 */ lw     $t4, 0x68($a0)
/* 22BC */ or     $a1, $zero, $zero
/* 22C0 */ or     $a2, $zero, $zero
/* 22C4 */ lw     $t5, 0x0($t4)
/* 22C8 */ lw     $t9, 0x28($t5)
/* 22CC */ jalr   $t9
/* 22D0 */ nop
/* 22D4 */ lw     $gp, 0x30($sp)
/* 22D8 */ bnez   $v0, .L2304
/* 22DC */ lw     $a0, 0x50($sp)
/* 22E0 */ sw     $a0, 0x50($sp)
/* 22E4 */ lw     $t6, 0x68($a0)
/* 22E8 */ addiu  $a1, $zero, 0x5
/* 22EC */ lw     $t7, 0x0($t6)
/* 22F0 */ lw     $t9, 0x20($t7)
/* 22F4 */ jalr   $t9
/* 22F8 */ nop
/* 22FC */ lw     $gp, 0x30($sp)
/* 2300 */ lw     $a0, 0x50($sp)
.L2304:
/* 2304 */ lw     $t8, 0x68($a0)
.L2308:
/* 2308 */ addiu  $a1, $zero, 0x3
/* 230C */ or     $a2, $zero, $zero
/* 2310 */ lw     $t1, 0x0($t8)
/* 2314 */ lw     $t9, 0x28($t1)
/* 2318 */ jalr   $t9
/* 231C */ nop
/* 2320 */ beqz   $v0, .L2334
/* 2324 */ lw     $gp, 0x30($sp)
/* 2328 */ lhu    $t0, 0x2C($s0)
/* 232C */ andi   $t2, $t0, 0xFFED
/* 2330 */ sh     $t2, 0x2C($s0)
.L2334:
/* 2334 */ lwc1   $f10, 0x10($s1)
/* 2338 */ lwc1   $f18, 0x94($sp)
/* 233C */ add.s  $f16, $f10, $f18
.L2340:
/* 2340 */ lw     $t3, 0x78($sp)
.L2344:
/* 2344 */ or     $a0, $s1, $zero
/* 2348 */ addiu  $t4, $sp, 0x94
/* 234C */ bnel   $t3, $zero, .L2398
/* 2350 */ lhu    $v0, 0x2C($s0)
/* 2354 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 2358 */ lw     $a1, 0xC($s1)
/* 235C */ lw     $a2, 0x10($s1)
/* 2360 */ lw     $a3, 0x14($s1)
/* 2364 */ swc1   $f16, 0x58($sp)
/* 2368 */ sw     $zero, 0x14($sp)
/* 236C */ jalr   $t9
/* 2370 */ sw     $t4, 0x10($sp)
/* 2374 */ lw     $gp, 0x30($sp)
/* 2378 */ bnez   $v0, .L2394
/* 237C */ lwc1   $f16, 0x58($sp)
/* 2380 */ lwc1   $f4, 0x10($s1)
/* 2384 */ lwc1   $f6, 0x94($sp)
/* 2388 */ addiu  $t5, $zero, 0x1
/* 238C */ sw     $t5, 0x78($sp)
/* 2390 */ sub.s  $f16, $f4, $f6
.L2394:
/* 2394 */ lhu    $v0, 0x2C($s0)
.L2398:
/* 2398 */ lw     $t9, 0x78($sp)
/* 239C */ andi   $t6, $v0, 0x2
/* 23A0 */ bnez   $t6, .L2574
/* 23A4 */ nop
/* 23A8 */ lw     $at, GOT_D_8008C958($gp)
/* 23AC */ lwc1   $f8, 0xA4($sp)
/* 23B0 */ lwc1   $f4, 0x14($s0)
/* 23B4 */ lwc1   $f10, 0x0($at)
/* 23B8 */ lui    $at, 0x3F80
/* 23BC */ mul.s  $f18, $f8, $f10
/* 23C0 */ mtc1   $at, $f10
/* 23C4 */ add.s  $f6, $f4, $f18
/* 23C8 */ swc1   $f6, 0x14($s0)
/* 23CC */ lw     $t7, 0xB0($sp)
/* 23D0 */ lwc1   $f8, 0x0($t7)
/* 23D4 */ c.le.s $f10, $f8
/* 23D8 */ nop
/* 23DC */ bc1f   .L23F0
/* 23E0 */ nop
/* 23E4 */ lw     $at, GOT_ro($gp)
/* 23E8 */ lwc1   $f4, %lo(ro_4DC)($at)
/* 23EC */ swc1   $f4, 0x0($t7)
.L23F0:
/* 23F0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 23F4 */ lw     $a1, 0x14($s0)
/* 23F8 */ swc1   $f16, 0x58($sp)
/* 23FC */ jalr   $t9
/* 2400 */ lw     $a0, 0xB0($sp)
/* 2404 */ lw     $t8, 0xB0($sp)
/* 2408 */ addiu  $at, $zero, 0x4
/* 240C */ lw     $gp, 0x30($sp)
/* 2410 */ lw     $v1, 0x10($t8)
/* 2414 */ lwc1   $f16, 0x58($sp)
/* 2418 */ lw     $t1, 0xB8($sp)
/* 241C */ bne    $v1, $at, .L242C
/* 2420 */ nop
/* 2424 */ beql   $t1, $zero, .L2440
/* 2428 */ lhu    $v0, 0x2C($s0)
.L242C:
/* 242C */ bnez   $v1, .L246C
/* 2430 */ lw     $t9, 0xB8($sp)
/* 2434 */ beql   $t9, $zero, .L2470
/* 2438 */ lw     $t7, 0xB0($sp)
/* 243C */ lhu    $v0, 0x2C($s0)
.L2440:
/* 2440 */ addiu  $t5, $zero, 0x1
/* 2444 */ andi   $t0, $v0, 0x10
/* 2448 */ beqz   $t0, .L2460
/* 244C */ andi   $t3, $v0, 0xFFEF
/* 2450 */ sh     $t3, 0x2C($s0)
/* 2454 */ ori    $t4, $t3, 0x2
/* 2458 */ b      .L2464
/* 245C */ sh     $t4, 0x2C($s0)
.L2460:
/* 2460 */ sw     $t5, 0x7C($sp)
.L2464:
/* 2464 */ lw     $t6, 0xB4($sp)
/* 2468 */ sw     $t6, 0x0($s0)
.L246C:
/* 246C */ lw     $t7, 0xB0($sp)
.L2470:
/* 2470 */ lw     $t8, 0x78($sp)
/* 2474 */ lwc1   $f18, 0x68($t7)
/* 2478 */ swc1   $f18, 0x88($sp)
/* 247C */ lwc1   $f6, 0x6C($t7)
/* 2480 */ swc1   $f6, 0x8C($sp)
/* 2484 */ lwc1   $f8, 0x70($t7)
/* 2488 */ beqz   $t8, .L2494
/* 248C */ swc1   $f8, 0x90($sp)
/* 2490 */ swc1   $f16, 0x8C($sp)
.L2494:
/* 2494 */ lwc1   $f10, 0x88($sp)
/* 2498 */ lwc1   $f4, 0xC($s1)
/* 249C */ lwc1   $f6, 0x8C($sp)
/* 24A0 */ lw     $t9, GOT_sqrtf($gp)
/* 24A4 */ sub.s  $f18, $f10, $f4
/* 24A8 */ lwc1   $f4, 0x90($sp)
/* 24AC */ swc1   $f18, 0x68($sp)
/* 24B0 */ lwc1   $f8, 0x10($s1)
/* 24B4 */ sub.s  $f10, $f6, $f8
/* 24B8 */ swc1   $f10, 0x6C($sp)
/* 24BC */ lwc1   $f6, 0x14($s1)
/* 24C0 */ sub.s  $f8, $f4, $f6
/* 24C4 */ mul.s  $f4, $f18, $f18
/* 24C8 */ nop
/* 24CC */ mul.s  $f6, $f10, $f10
/* 24D0 */ swc1   $f8, 0x70($sp)
/* 24D4 */ mul.s  $f10, $f8, $f8
/* 24D8 */ add.s  $f18, $f4, $f6
/* 24DC */ jalr   $t9
/* 24E0 */ add.s  $f12, $f10, $f18
/* 24E4 */ lw     $gp, 0x30($sp)
/* 24E8 */ lw     $t1, 0x9C($sp)
/* 24EC */ lw     $at, GOT_D_8008C958($gp)
/* 24F0 */ lwc1   $f14, 0x8($t1)
/* 24F4 */ lwc1   $f12, 0x0($at)
/* 24F8 */ lw     $at, GOT_ro($gp)
/* 24FC */ lwc1   $f4, %lo(ro_4E0)($at)
/* 2500 */ add.s  $f6, $f14, $f4
/* 2504 */ mul.s  $f8, $f6, $f12
/* 2508 */ c.lt.s $f8, $f0
/* 250C */ nop
/* 2510 */ bc1f   .L25C4
/* 2514 */ nop
/* 2518 */ mul.s  $f10, $f14, $f12
/* 251C */ lwc1   $f18, 0x68($sp)
/* 2520 */ lwc1   $f6, 0x6C($sp)
/* 2524 */ div.s  $f2, $f10, $f0
/* 2528 */ lwc1   $f10, 0x70($sp)
/* 252C */ mul.s  $f4, $f18, $f2
/* 2530 */ nop
/* 2534 */ mul.s  $f8, $f6, $f2
/* 2538 */ nop
/* 253C */ mul.s  $f18, $f10, $f2
/* 2540 */ swc1   $f4, 0x5C($sp)
/* 2544 */ swc1   $f8, 0x60($sp)
/* 2548 */ swc1   $f18, 0x64($sp)
/* 254C */ lwc1   $f6, 0xC($s1)
/* 2550 */ add.s  $f10, $f4, $f6
/* 2554 */ swc1   $f10, 0x88($sp)
/* 2558 */ lwc1   $f4, 0x10($s1)
/* 255C */ add.s  $f6, $f8, $f4
/* 2560 */ swc1   $f6, 0x8C($sp)
/* 2564 */ lwc1   $f10, 0x14($s1)
/* 2568 */ add.s  $f8, $f18, $f10
/* 256C */ b      .L25C4
/* 2570 */ swc1   $f8, 0x90($sp)
.L2574:
/* 2574 */ beql   $t9, $zero, .L2588
/* 2578 */ andi   $t0, $v0, 0x20
/* 257C */ swc1   $f16, 0x8C($sp)
/* 2580 */ lhu    $v0, 0x2C($s0)
/* 2584 */ andi   $t0, $v0, 0x20
.L2588:
/* 2588 */ beqz   $t0, .L25C4
/* 258C */ nop
/* 2590 */ lwc1   $f4, 0x10($s1)
/* 2594 */ c.eq.s $f16, $f4
/* 2598 */ nop
/* 259C */ bc1f   .L25C4
/* 25A0 */ nop
/* 25A4 */ lw     $t2, 0x10($s0)
/* 25A8 */ addiu  $at, $zero, -0x1
/* 25AC */ bne    $t2, $at, .L25C4
/* 25B0 */ nop
/* 25B4 */ lw     $t3, 0x28($s0)
/* 25B8 */ andi   $t4, $v0, 0xFFDF
/* 25BC */ sh     $t4, 0x2C($s0)
/* 25C0 */ sw     $t3, 0x10($s0)
.L25C4:
/* 25C4 */ lw     $at, GOT_D_8008C958($gp)
/* 25C8 */ lwc1   $f6, 0x14($s0)
/* 25CC */ addiu  $t5, $s0, 0x10
/* 25D0 */ lwc1   $f18, 0x0($at)
/* 25D4 */ addiu  $t6, $sp, 0x98
/* 25D8 */ sw     $t6, 0x14($sp)
/* 25DC */ sw     $t5, 0x10($sp)
/* 25E0 */ sw     $s0, 0x18($sp)
/* 25E4 */ mul.s  $f10, $f6, $f18
/* 25E8 */ lw     $t7, 0x4($s0)
/* 25EC */ lw     $t1, GOT_bss($gp)
/* 25F0 */ or     $a0, $s1, $zero
/* 25F4 */ sll    $t8, $t7, 2
/* 25F8 */ addiu  $t1, $t1, %lo(bss_0)
/* 25FC */ addu   $t9, $t8, $t1
/* 2600 */ lw     $t9, 0x0($t9)
/* 2604 */ mfc1   $a2, $f10
/* 2608 */ addiu  $a1, $sp, 0x88
/* 260C */ jalr   $t9
/* 2610 */ lw     $a3, 0x9C($sp)
/* 2614 */ lw     $gp, 0x30($sp)
/* 2618 */ or     $a0, $s1, $zero
/* 261C */ lw     $a1, 0x98($sp)
/* 2620 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 2624 */ lw     $a2, GOT_D_8008C958($gp)
/* 2628 */ or     $a3, $zero, $zero
/* 262C */ jalr   $t9
/* 2630 */ lw     $a2, 0x0($a2)
/* 2634 */ beqz   $v0, .L264C
/* 2638 */ lw     $gp, 0x30($sp)
/* 263C */ addiu  $t0, $zero, -0x1
/* 2640 */ sw     $t0, 0x10($s0)
/* 2644 */ addiu  $t2, $zero, 0x1
/* 2648 */ sw     $t2, 0x74($sp)
.L264C:
/* 264C */ lwc1   $f8, 0x88($sp)
/* 2650 */ swc1   $f8, 0xC($s1)
/* 2654 */ lwc1   $f4, 0x8C($sp)
/* 2658 */ swc1   $f4, 0x10($s1)
/* 265C */ lwc1   $f6, 0x90($sp)
/* 2660 */ swc1   $f6, 0x14($s1)
/* 2664 */ lw     $t3, 0x74($sp)
/* 2668 */ beql   $t3, $zero, .L2684
/* 266C */ lw     $t5, 0xC($s0)
/* 2670 */ lw     $t4, 0x10($s0)
/* 2674 */ addiu  $at, $zero, -0x1
/* 2678 */ beql   $t4, $at, .L2694
/* 267C */ mtc1   $zero, $f12
/* 2680 */ lw     $t5, 0xC($s0)
.L2684:
/* 2684 */ lw     $t6, 0x4($s0)
/* 2688 */ bnel   $t5, $t6, .L27B0
/* 268C */ lh     $t0, 0x0($s1)
/* 2690 */ mtc1   $zero, $f12
.L2694:
/* 2694 */ lwc1   $f0, 0x14($s0)
/* 2698 */ lw     $a0, 0x9C($sp)
/* 269C */ c.le.s $f12, $f0
/* 26A0 */ nop
/* 26A4 */ bc1fl  .L26B8
/* 26A8 */ neg.s  $f2, $f0
/* 26AC */ b      .L26B8
/* 26B0 */ mov.s  $f2, $f0
/* 26B4 */ neg.s  $f2, $f0
.L26B8:
/* 26B8 */ lwc1   $f18, 0x0($a0)
/* 26BC */ c.lt.s $f2, $f18
/* 26C0 */ nop
/* 26C4 */ bc1fl  .L2734
/* 26C8 */ c.le.s $f12, $f0
/* 26CC */ lw     $v1, 0xC($s0)
/* 26D0 */ lw     $v0, 0x4($s0)
/* 26D4 */ beq    $v1, $v0, .L2730
/* 26D8 */ addiu  $t7, $v0, 0x1
/* 26DC */ bne    $v1, $t7, .L26F0
/* 26E0 */ addiu  $t1, $v0, 0x1
/* 26E4 */ lw     $t8, 0x0($s0)
/* 26E8 */ bnel   $v1, $t8, .L2734
/* 26EC */ c.le.s $f12, $f0
.L26F0:
/* 26F0 */ sw     $t1, 0x4($s0)
/* 26F4 */ lw     $t3, 0x14($a0)
/* 26F8 */ lw     $t9, 0x10($a0)
/* 26FC */ sll    $t0, $t1, 2
/* 2700 */ sll    $t4, $t3, 2
/* 2704 */ addu   $t2, $t9, $t0
/* 2708 */ lw     $t7, 0x20($s0)
/* 270C */ addu   $t5, $t2, $t4
/* 2710 */ sll    $t8, $t1, 2
/* 2714 */ lw     $t6, 0x0($t5)
/* 2718 */ subu   $t8, $t8, $t1
/* 271C */ sll    $t8, $t8, 3
/* 2720 */ addu   $t1, $t7, $t8
/* 2724 */ sw     $t1, 0x1C($s0)
/* 2728 */ lwc1   $f0, 0x14($s0)
/* 272C */ sw     $t6, 0x10($s0)
.L2730:
/* 2730 */ c.le.s $f12, $f0
.L2734:
/* 2734 */ nop
/* 2738 */ bc1fl  .L274C
/* 273C */ neg.s  $f2, $f0
/* 2740 */ b      .L274C
/* 2744 */ mov.s  $f2, $f0
/* 2748 */ neg.s  $f2, $f0
.L274C:
/* 274C */ lwc1   $f10, 0x8($a0)
/* 2750 */ c.lt.s $f10, $f2
/* 2754 */ nop
/* 2758 */ bc1fl  .L27B0
/* 275C */ lh     $t0, 0x0($s1)
/* 2760 */ lw     $v0, 0x4($s0)
/* 2764 */ beql   $v0, $zero, .L27B0
/* 2768 */ lh     $t0, 0x0($s1)
/* 276C */ addiu  $t9, $v0, -0x1
/* 2770 */ sw     $t9, 0x4($s0)
/* 2774 */ lw     $t4, 0x14($a0)
/* 2778 */ lw     $t0, 0x10($a0)
/* 277C */ sll    $t3, $t9, 2
/* 2780 */ sll    $t5, $t4, 2
/* 2784 */ addu   $t2, $t0, $t3
/* 2788 */ lw     $t8, 0x20($s0)
/* 278C */ addu   $t6, $t2, $t5
/* 2790 */ sll    $t1, $t9, 2
/* 2794 */ lw     $t7, 0x0($t6)
/* 2798 */ subu   $t1, $t1, $t9
/* 279C */ sll    $t1, $t1, 3
/* 27A0 */ addu   $t9, $t8, $t1
/* 27A4 */ sw     $t9, 0x1C($s0)
/* 27A8 */ sw     $t7, 0x10($s0)
/* 27AC */ lh     $t0, 0x0($s1)
.L27B0:
/* 27B0 */ sh     $t0, 0x24($s0)
/* 27B4 */ lw     $t3, 0x7C($sp)
/* 27B8 */ lw     $ra, 0x34($sp)
/* 27BC */ mtc1   $t3, $f8
/* 27C0 */ nop
/* 27C4 */ cvt.s.w $f0, $f8
/* 27C8 */ lw     $s0, 0x28($sp)
/* 27CC */ lw     $s1, 0x2C($sp)
/* 27D0 */ jr     $ra
/* 27D4 */ addiu  $sp, $sp, 0xA8

# way to move 0: turns and tilts along the path, banks in turns, animation by climb
glabel Kyte_moveFlying
/* 27D8 */ lui    $gp, 0x0
/* 27DC */ ori    $gp, $gp, 0x0
/* 27E0 */ nop
/* 27E4 */ addiu  $sp, $sp, -0x48
/* 27E8 */ sw     $ra, 0x1C($sp)
/* 27EC */ sw     $gp, 0x18($sp)
/* 27F0 */ sw     $a2, 0x50($sp)
/* 27F4 */ sw     $a3, 0x54($sp)
/* 27F8 */ addiu  $t6, $zero, -0x1
/* 27FC */ sw     $t6, 0x20($sp)
/* 2800 */ lwc1   $f6, 0xC($a0)
/* 2804 */ lwc1   $f4, 0x0($a1)
/* 2808 */ lwc1   $f10, 0x14($a0)
/* 280C */ lwc1   $f8, 0x8($a1)
/* 2810 */ sub.s  $f0, $f4, $f6
/* 2814 */ lwc1   $f6, 0x10($a0)
/* 2818 */ lwc1   $f4, 0x4($a1)
/* 281C */ sub.s  $f14, $f8, $f10
/* 2820 */ mul.s  $f10, $f0, $f0
/* 2824 */ lw     $t9, GOT_sqrtf($gp)
/* 2828 */ sub.s  $f8, $f4, $f6
/* 282C */ mul.s  $f4, $f14, $f14
/* 2830 */ swc1   $f8, 0x3C($sp)
/* 2834 */ lh     $t7, 0x0($a0)
/* 2838 */ swc1   $f14, 0x38($sp)
/* 283C */ swc1   $f0, 0x40($sp)
/* 2840 */ sw     $a0, 0x48($sp)
/* 2844 */ add.s  $f12, $f10, $f4
/* 2848 */ jalr   $t9
/* 284C */ sh     $t7, 0x32($sp)
/* 2850 */ lw     $gp, 0x18($sp)
/* 2854 */ lwc1   $f14, 0x38($sp)
/* 2858 */ swc1   $f0, 0x44($sp)
/* 285C */ lw     $t9, GOT_arctan2f($gp)
/* 2860 */ lwc1   $f12, 0x40($sp)
/* 2864 */ jalr   $t9
/* 2868 */ nop
/* 286C */ lw     $a0, 0x48($sp)
/* 2870 */ lw     $gp, 0x18($sp)
/* 2874 */ ori    $at, $zero, 0x8000
/* 2878 */ addu   $t8, $v0, $at
/* 287C */ sh     $t8, 0x0($a0)
/* 2880 */ lw     $t9, GOT_arctan2f($gp)
/* 2884 */ lwc1   $f14, 0x44($sp)
/* 2888 */ lwc1   $f12, 0x3C($sp)
/* 288C */ jalr   $t9
/* 2890 */ nop
/* 2894 */ lw     $a0, 0x48($sp)
/* 2898 */ lw     $gp, 0x18($sp)
/* 289C */ ori    $at, $zero, 0x8001
/* 28A0 */ sh     $v0, 0x2($a0)
/* 28A4 */ lh     $t1, 0x32($sp)
/* 28A8 */ lh     $t9, 0x0($a0)
/* 28AC */ mtc1   $zero, $f12
/* 28B0 */ subu   $v1, $t9, $t1
/* 28B4 */ sll    $t2, $v1, 16
/* 28B8 */ sra    $t3, $t2, 16
/* 28BC */ slt    $at, $t3, $at
/* 28C0 */ bnez   $at, .L28DC
/* 28C4 */ or     $v1, $t3, $zero
/* 28C8 */ lui    $at, 0xFFFF
/* 28CC */ ori    $at, $at, 0x1
/* 28D0 */ addu   $v1, $t3, $at
/* 28D4 */ sll    $t4, $v1, 16
/* 28D8 */ sra    $v1, $t4, 16
.L28DC:
/* 28DC */ slti   $at, $v1, -0x8000
/* 28E0 */ beqz   $at, .L28F4
/* 28E4 */ ori    $at, $zero, 0xFFFF
/* 28E8 */ addu   $v1, $v1, $at
/* 28EC */ sll    $t6, $v1, 16
/* 28F0 */ sra    $v1, $t6, 16
.L28F4:
/* 28F4 */ mtc1   $v1, $f6
/* 28F8 */ lui    $at, 0x4180
/* 28FC */ mtc1   $at, $f10
/* 2900 */ cvt.s.w $f8, $f6
/* 2904 */ lh     $t9, 0x4($a0)
/* 2908 */ addiu  $t3, $zero, 0x3000
/* 290C */ addiu  $t4, $zero, -0x3000
/* 2910 */ mul.s  $f4, $f8, $f10
/* 2914 */ trunc.w.s $f6, $f4
/* 2918 */ mfc1   $t0, $f6
/* 291C */ nop
/* 2920 */ addu   $t1, $t9, $t0
/* 2924 */ bgez   $t1, .L2934
/* 2928 */ sra    $t2, $t1, 1
/* 292C */ addiu  $at, $t1, 0x1
/* 2930 */ sra    $t2, $at, 1
.L2934:
/* 2934 */ sh     $t2, 0x4($a0)
/* 2938 */ lh     $v0, 0x4($a0)
/* 293C */ slti   $at, $v0, 0x3001
/* 2940 */ bnel   $at, $zero, .L2954
/* 2944 */ slti   $at, $v0, -0x3000
/* 2948 */ sh     $t3, 0x4($a0)
/* 294C */ lh     $v0, 0x4($a0)
/* 2950 */ slti   $at, $v0, -0x3000
.L2954:
/* 2954 */ beql   $at, $zero, .L2964
/* 2958 */ lwc1   $f8, 0x50($sp)
/* 295C */ sh     $t4, 0x4($a0)
/* 2960 */ lwc1   $f8, 0x50($sp)
.L2964:
/* 2964 */ c.eq.s $f8, $f12
/* 2968 */ nop
/* 296C */ bc1f   .L2980
/* 2970 */ nop
/* 2974 */ lw     $at, GOT_ro($gp)
/* 2978 */ lwc1   $f10, %lo(ro_4E4)($at)
/* 297C */ swc1   $f10, 0x50($sp)
.L2980:
/* 2980 */ lw     $at, GOT_ro($gp)
/* 2984 */ lwc1   $f4, 0x3C($sp)
/* 2988 */ lw     $t5, 0x58($sp)
/* 298C */ lwc1   $f6, %lo(ro_4E8)($at)
/* 2990 */ lw     $at, GOT_ro($gp)
/* 2994 */ lw     $a2, 0x54($sp)
/* 2998 */ mul.s  $f8, $f4, $f6
/* 299C */ lwc1   $f4, 0x44($sp)
/* 29A0 */ lwc1   $f10, %lo(ro_4EC)($at)
/* 29A4 */ lw     $at, GOT_ro($gp)
/* 29A8 */ mul.s  $f6, $f10, $f4
/* 29AC */ lwc1   $f4, %lo(ro_4F0)($at)
/* 29B0 */ lui    $at, 0x3F00
/* 29B4 */ mtc1   $at, $f16
/* 29B8 */ add.s  $f10, $f8, $f6
/* 29BC */ add.s  $f2, $f10, $f4
/* 29C0 */ c.lt.s $f2, $f12
/* 29C4 */ nop
/* 29C8 */ bc1fl  .L29DC
/* 29CC */ c.lt.s $f16, $f2
/* 29D0 */ mtc1   $zero, $f2
/* 29D4 */ nop
/* 29D8 */ c.lt.s $f16, $f2
.L29DC:
/* 29DC */ mtc1   $zero, $f14
/* 29E0 */ bc1fl  .L29F0
/* 29E4 */ lw     $v0, 0x0($t5)
/* 29E8 */ mov.s  $f2, $f16
/* 29EC */ lw     $v0, 0x0($t5)
.L29F0:
/* 29F0 */ addiu  $at, $zero, -0x1
/* 29F4 */ or     $a3, $zero, $zero
/* 29F8 */ beq    $v0, $at, .L2A30
/* 29FC */ lui    $at, 0x3F80
/* 2A00 */ mtc1   $at, $f18
/* 2A04 */ lw     $at, GOT_ro($gp)
/* 2A08 */ lwc1   $f0, 0x98($a0)
/* 2A0C */ or     $a1, $v0, $zero
/* 2A10 */ lwc1   $f8, %lo(ro_4F4)($at)
/* 2A14 */ sub.s  $f10, $f18, $f0
/* 2A18 */ lwc1   $f12, 0x28($sp)
/* 2A1C */ mul.s  $f6, $f0, $f8
/* 2A20 */ nop
/* 2A24 */ mul.s  $f4, $f2, $f10
/* 2A28 */ b      .L2AD8
/* 2A2C */ add.s  $f2, $f6, $f4
.L2A30:
/* 2A30 */ trunc.w.s $f8, $f14
/* 2A34 */ lw     $t9, 0x14($a2)
/* 2A38 */ lw     $v1, 0x10($a2)
/* 2A3C */ mfc1   $v0, $f8
/* 2A40 */ addiu  $t0, $t9, -0x1
/* 2A44 */ sll    $t7, $v0, 2
/* 2A48 */ addu   $t8, $v1, $t7
/* 2A4C */ slt    $at, $v0, $t0
/* 2A50 */ beqz   $at, .L2A84
/* 2A54 */ lw     $a1, 0x0($t8)
/* 2A58 */ lui    $at, 0x3F80
/* 2A5C */ mtc1   $at, $f18
/* 2A60 */ nop
/* 2A64 */ add.s  $f10, $f14, $f18
/* 2A68 */ trunc.w.s $f6, $f10
/* 2A6C */ mfc1   $t2, $f6
/* 2A70 */ nop
/* 2A74 */ sll    $t3, $t2, 2
/* 2A78 */ addu   $t4, $v1, $t3
/* 2A7C */ lw     $t5, 0x0($t4)
/* 2A80 */ sw     $t5, 0x20($sp)
.L2A84:
/* 2A84 */ lwc1   $f4, 0x3C($sp)
/* 2A88 */ lwc1   $f8, 0x50($sp)
/* 2A8C */ lui    $at, 0x3F80
/* 2A90 */ mtc1   $at, $f18
/* 2A94 */ div.s  $f10, $f4, $f8
/* 2A98 */ add.s  $f6, $f10, $f18
/* 2A9C */ mul.s  $f12, $f6, $f16
/* 2AA0 */ c.lt.s $f12, $f14
/* 2AA4 */ nop
/* 2AA8 */ bc1fl  .L2AB8
/* 2AAC */ c.lt.s $f18, $f12
/* 2AB0 */ mov.s  $f12, $f14
/* 2AB4 */ c.lt.s $f18, $f12
.L2AB8:
/* 2AB8 */ nop
/* 2ABC */ bc1f   .L2AC8
/* 2AC0 */ nop
/* 2AC4 */ mov.s  $f12, $f18
.L2AC8:
/* 2AC8 */ lw     $at, GOT_ro($gp)
/* 2ACC */ lwc1   $f4, %lo(ro_4F8)($at)
/* 2AD0 */ mul.s  $f12, $f12, $f4
/* 2AD4 */ nop
.L2AD8:
/* 2AD8 */ lw     $t6, 0x5C($sp)
/* 2ADC */ swc1   $f2, 0x0($t6)
/* 2AE0 */ lh     $t7, 0xA0($a0)
/* 2AE4 */ beql   $a1, $t7, .L2B10
/* 2AE8 */ lw     $t8, 0x20($sp)
/* 2AEC */ lw     $t9, GOT_objSetAnim($gp)
/* 2AF0 */ mfc1   $a2, $f14
/* 2AF4 */ sw     $a0, 0x48($sp)
/* 2AF8 */ jalr   $t9
/* 2AFC */ swc1   $f12, 0x28($sp)
/* 2B00 */ lw     $gp, 0x18($sp)
/* 2B04 */ lw     $a0, 0x48($sp)
/* 2B08 */ lwc1   $f12, 0x28($sp)
/* 2B0C */ lw     $t8, 0x20($sp)
.L2B10:
/* 2B10 */ addiu  $at, $zero, -0x1
/* 2B14 */ beql   $t8, $at, .L2B3C
/* 2B18 */ lw     $v1, 0x60($sp)
/* 2B1C */ trunc.w.s $f8, $f12
/* 2B20 */ lw     $t9, GOT_objSetBlendAnim($gp)
/* 2B24 */ or     $a1, $t8, $zero
/* 2B28 */ mfc1   $a2, $f8
/* 2B2C */ jalr   $t9
/* 2B30 */ nop
/* 2B34 */ lw     $gp, 0x18($sp)
/* 2B38 */ lw     $v1, 0x60($sp)
.L2B3C:
/* 2B3C */ or     $v0, $zero, $zero
/* 2B40 */ lhu    $t0, 0x2C($v1)
/* 2B44 */ andi   $t1, $t0, 0xFFF7
/* 2B48 */ sh     $t1, 0x2C($v1)
/* 2B4C */ lw     $ra, 0x1C($sp)
/* 2B50 */ jr     $ra
/* 2B54 */ addiu  $sp, $sp, 0x48

# way to move 1: levels out, turns a quarter of the way at a time
glabel Kyte_moveSlow
/* 2B58 */ lui    $gp, 0x0
/* 2B5C */ ori    $gp, $gp, 0x0
/* 2B60 */ nop
/* 2B64 */ addiu  $sp, $sp, -0x38
/* 2B68 */ mtc1   $zero, $f18
/* 2B6C */ sw     $ra, 0x1C($sp)
/* 2B70 */ sw     $gp, 0x18($sp)
/* 2B74 */ sw     $a2, 0x40($sp)
/* 2B78 */ sw     $a3, 0x44($sp)
/* 2B7C */ lh     $v0, 0x4($a0)
/* 2B80 */ mov.s  $f16, $f18
/* 2B84 */ beqz   $v0, .L2B90
/* 2B88 */ sra    $t6, $v0, 1
/* 2B8C */ sh     $t6, 0x4($a0)
.L2B90:
/* 2B90 */ lh     $v0, 0x2($a0)
/* 2B94 */ beqz   $v0, .L2BA0
/* 2B98 */ sra    $t7, $v0, 1
/* 2B9C */ sh     $t7, 0x2($a0)
.L2BA0:
/* 2BA0 */ lwc1   $f4, 0xC($a0)
/* 2BA4 */ lwc1   $f6, 0x0($a1)
/* 2BA8 */ lwc1   $f8, 0x14($a0)
/* 2BAC */ lwc1   $f10, 0x8($a1)
/* 2BB0 */ sub.s  $f0, $f4, $f6
/* 2BB4 */ lwc1   $f6, 0x4($a1)
/* 2BB8 */ lwc1   $f4, 0x10($a0)
/* 2BBC */ sub.s  $f14, $f8, $f10
/* 2BC0 */ lw     $t8, 0x50($sp)
/* 2BC4 */ sub.s  $f8, $f4, $f6
/* 2BC8 */ swc1   $f8, 0x2C($sp)
/* 2BCC */ lhu    $t9, 0x2C($t8)
/* 2BD0 */ andi   $t0, $t9, 0x4
/* 2BD4 */ bnez   $t0, .L2C80
/* 2BD8 */ nop
/* 2BDC */ mul.s  $f10, $f0, $f0
/* 2BE0 */ lw     $t9, GOT_sqrtf($gp)
/* 2BE4 */ sw     $a0, 0x38($sp)
/* 2BE8 */ mul.s  $f4, $f14, $f14
/* 2BEC */ swc1   $f0, 0x30($sp)
/* 2BF0 */ swc1   $f14, 0x28($sp)
/* 2BF4 */ jalr   $t9
/* 2BF8 */ add.s  $f12, $f10, $f4
/* 2BFC */ lw     $gp, 0x18($sp)
/* 2C00 */ lwc1   $f14, 0x28($sp)
/* 2C04 */ lwc1   $f12, 0x30($sp)
/* 2C08 */ lw     $t9, GOT_arctan2f($gp)
/* 2C0C */ swc1   $f0, 0x34($sp)
/* 2C10 */ jalr   $t9
/* 2C14 */ nop
/* 2C18 */ lw     $a0, 0x38($sp)
/* 2C1C */ ori    $at, $zero, 0x8001
/* 2C20 */ mtc1   $zero, $f18
/* 2C24 */ lh     $a1, 0x0($a0)
/* 2C28 */ lw     $gp, 0x18($sp)
/* 2C2C */ lwc1   $f16, 0x34($sp)
/* 2C30 */ subu   $v1, $v0, $a1
/* 2C34 */ sll    $t2, $v1, 16
/* 2C38 */ sra    $t3, $t2, 16
/* 2C3C */ slt    $at, $t3, $at
/* 2C40 */ bnez   $at, .L2C5C
/* 2C44 */ or     $v1, $t3, $zero
/* 2C48 */ lui    $at, 0xFFFF
/* 2C4C */ ori    $at, $at, 0x1
/* 2C50 */ addu   $v1, $t3, $at
/* 2C54 */ sll    $t4, $v1, 16
/* 2C58 */ sra    $v1, $t4, 16
.L2C5C:
/* 2C5C */ slti   $at, $v1, -0x8000
/* 2C60 */ beqz   $at, .L2C74
/* 2C64 */ ori    $at, $zero, 0xFFFF
/* 2C68 */ addu   $v1, $v1, $at
/* 2C6C */ sll    $t6, $v1, 16
/* 2C70 */ sra    $v1, $t6, 16
.L2C74:
/* 2C74 */ sra    $t8, $v1, 2
/* 2C78 */ addu   $t9, $a1, $t8
/* 2C7C */ sh     $t9, 0x0($a0)
.L2C80:
/* 2C80 */ lw     $at, GOT_ro($gp)
/* 2C84 */ lwc1   $f6, 0x2C($sp)
/* 2C88 */ mtc1   $zero, $f12
/* 2C8C */ lwc1   $f14, %lo(ro_4FC)($at)
/* 2C90 */ lw     $at, GOT_ro($gp)
/* 2C94 */ lw     $t0, 0x48($sp)
/* 2C98 */ lwc1   $f8, %lo(ro_500)($at)
/* 2C9C */ lw     $at, GOT_ro($gp)
/* 2CA0 */ mul.s  $f10, $f6, $f8
/* 2CA4 */ lwc1   $f4, %lo(ro_504)($at)
/* 2CA8 */ lui    $at, 0x3F00
/* 2CAC */ mtc1   $at, $f0
/* 2CB0 */ mul.s  $f6, $f4, $f16
/* 2CB4 */ add.s  $f8, $f10, $f6
/* 2CB8 */ add.s  $f2, $f8, $f14
/* 2CBC */ c.lt.s $f2, $f12
/* 2CC0 */ nop
/* 2CC4 */ bc1fl  .L2CD4
/* 2CC8 */ c.lt.s $f0, $f2
/* 2CCC */ mov.s  $f2, $f18
/* 2CD0 */ c.lt.s $f0, $f2
.L2CD4:
/* 2CD4 */ nop
/* 2CD8 */ bc1fl  .L2CE8
/* 2CDC */ lw     $v0, 0x0($t0)
/* 2CE0 */ mov.s  $f2, $f0
/* 2CE4 */ lw     $v0, 0x0($t0)
.L2CE8:
/* 2CE8 */ addiu  $at, $zero, -0x1
/* 2CEC */ beq    $v0, $at, .L2D18
/* 2CF0 */ lui    $at, 0x3F80
/* 2CF4 */ mtc1   $at, $f10
/* 2CF8 */ lwc1   $f0, 0x98($a0)
/* 2CFC */ or     $a1, $v0, $zero
/* 2D00 */ sub.s  $f6, $f10, $f0
/* 2D04 */ mul.s  $f4, $f0, $f14
/* 2D08 */ nop
/* 2D0C */ mul.s  $f8, $f2, $f6
/* 2D10 */ b      .L2D54
/* 2D14 */ add.s  $f2, $f4, $f8
.L2D18:
/* 2D18 */ c.lt.s $f18, $f16
/* 2D1C */ lui    $at, 0x3F80
/* 2D20 */ bc1fl  .L2D38
/* 2D24 */ mov.s  $f0, $f18
/* 2D28 */ mtc1   $at, $f0
/* 2D2C */ b      .L2D3C
/* 2D30 */ trunc.w.s $f10, $f0
/* 2D34 */ mov.s  $f0, $f18
.L2D38:
/* 2D38 */ trunc.w.s $f10, $f0
.L2D3C:
/* 2D3C */ lw     $t1, 0x44($sp)
/* 2D40 */ mfc1   $t4, $f10
/* 2D44 */ lw     $t2, 0x10($t1)
/* 2D48 */ sll    $t5, $t4, 2
/* 2D4C */ addu   $t6, $t2, $t5
/* 2D50 */ lw     $a1, 0x0($t6)
.L2D54:
/* 2D54 */ lh     $t7, 0xA0($a0)
/* 2D58 */ beql   $a1, $t7, .L2D80
/* 2D5C */ lw     $t8, 0x4C($sp)
/* 2D60 */ lw     $t9, GOT_objSetAnim($gp)
/* 2D64 */ mfc1   $a2, $f18
/* 2D68 */ or     $a3, $zero, $zero
/* 2D6C */ jalr   $t9
/* 2D70 */ swc1   $f2, 0x24($sp)
/* 2D74 */ lw     $gp, 0x18($sp)
/* 2D78 */ lwc1   $f2, 0x24($sp)
/* 2D7C */ lw     $t8, 0x4C($sp)
.L2D80:
/* 2D80 */ or     $v0, $zero, $zero
/* 2D84 */ swc1   $f2, 0x0($t8)
/* 2D88 */ lw     $t9, 0x50($sp)
/* 2D8C */ lhu    $t0, 0x2C($t9)
/* 2D90 */ andi   $t1, $t0, 0xFFF7
/* 2D94 */ sh     $t1, 0x2C($t9)
/* 2D98 */ lw     $ra, 0x1C($sp)
/* 2D9C */ jr     $ra
/* 2DA0 */ addiu  $sp, $sp, 0x38

# way to move 2: level, keeps to the ground, step animation by speed
glabel Kyte_moveGrounded
/* 2DA4 */ lui    $gp, 0x0
/* 2DA8 */ ori    $gp, $gp, 0x0
/* 2DAC */ nop
/* 2DB0 */ addiu  $sp, $sp, -0x48
/* 2DB4 */ sw     $s0, 0x14($sp)
/* 2DB8 */ or     $s0, $a0, $zero
/* 2DBC */ sw     $ra, 0x1C($sp)
/* 2DC0 */ sw     $gp, 0x18($sp)
/* 2DC4 */ sw     $a2, 0x50($sp)
/* 2DC8 */ mtc1   $zero, $f4
/* 2DCC */ nop
/* 2DD0 */ swc1   $f4, 0x38($sp)
/* 2DD4 */ lwc1   $f8, 0x0($a1)
/* 2DD8 */ lwc1   $f6, 0xC($s0)
/* 2DDC */ sub.s  $f10, $f6, $f8
/* 2DE0 */ swc1   $f10, 0x40($sp)
/* 2DE4 */ lh     $v0, 0x4($s0)
/* 2DE8 */ lwc1   $f18, 0x8($a1)
/* 2DEC */ lwc1   $f16, 0x14($s0)
/* 2DF0 */ sra    $t6, $v0, 1
/* 2DF4 */ beqz   $v0, .L2E00
/* 2DF8 */ sub.s  $f14, $f16, $f18
/* 2DFC */ sh     $t6, 0x4($s0)
.L2E00:
/* 2E00 */ lh     $v0, 0x2($s0)
/* 2E04 */ beqz   $v0, .L2E10
/* 2E08 */ sra    $t7, $v0, 1
/* 2E0C */ sh     $t7, 0x2($s0)
.L2E10:
/* 2E10 */ lw     $a0, 0x60($sp)
/* 2E14 */ lhu    $t8, 0x2C($a0)
/* 2E18 */ andi   $t9, $t8, 0x4
/* 2E1C */ bnel   $t9, $zero, .L2E50
/* 2E20 */ lw     $t0, 0x58($sp)
/* 2E24 */ lw     $t9, GOT_arctan2f($gp)
/* 2E28 */ lwc1   $f12, 0x40($sp)
/* 2E2C */ sw     $a3, 0x54($sp)
/* 2E30 */ jalr   $t9
/* 2E34 */ swc1   $f14, 0x3C($sp)
/* 2E38 */ lw     $gp, 0x18($sp)
/* 2E3C */ lw     $a0, 0x60($sp)
/* 2E40 */ lw     $a3, 0x54($sp)
/* 2E44 */ lwc1   $f14, 0x3C($sp)
/* 2E48 */ sh     $v0, 0x0($s0)
/* 2E4C */ lw     $t0, 0x58($sp)
.L2E50:
/* 2E50 */ addiu  $at, $zero, -0x1
/* 2E54 */ lw     $v0, 0x0($t0)
/* 2E58 */ beql   $v0, $at, .L2E84
/* 2E5C */ lhu    $v1, 0x2C($a0)
/* 2E60 */ lw     $at, GOT_ro($gp)
/* 2E64 */ or     $a1, $v0, $zero
/* 2E68 */ lwc1   $f4, %lo(ro_508)($at)
/* 2E6C */ swc1   $f4, 0x38($sp)
/* 2E70 */ lhu    $t1, 0x2C($a0)
/* 2E74 */ ori    $t2, $t1, 0x8
/* 2E78 */ b      .L2FC8
/* 2E7C */ sh     $t2, 0x2C($a0)
/* 2E80 */ lhu    $v1, 0x2C($a0)
.L2E84:
/* 2E84 */ andi   $t3, $v1, 0x2
/* 2E88 */ beqz   $t3, .L2F28
/* 2E8C */ ori    $t4, $v1, 0x8
/* 2E90 */ sh     $t4, 0x2C($a0)
/* 2E94 */ lh     $t5, 0x0($s0)
/* 2E98 */ lh     $t6, 0x24($a0)
/* 2E9C */ subu   $v0, $t5, $t6
/* 2EA0 */ bltz   $v0, .L2EB0
/* 2EA4 */ negu   $v1, $v0
/* 2EA8 */ b      .L2EB0
/* 2EAC */ or     $v1, $v0, $zero
.L2EB0:
/* 2EB0 */ mtc1   $v1, $f6
/* 2EB4 */ lw     $at, GOT_ro($gp)
/* 2EB8 */ cvt.s.w $f8, $f6
/* 2EBC */ lwc1   $f10, %lo(ro_50C)($at)
/* 2EC0 */ mul.s  $f16, $f8, $f10
/* 2EC4 */ swc1   $f16, 0x38($sp)
/* 2EC8 */ lh     $t8, 0x24($a0)
/* 2ECC */ lh     $t7, 0x0($s0)
/* 2ED0 */ subu   $v0, $t7, $t8
/* 2ED4 */ bltz   $v0, .L2EE4
/* 2ED8 */ negu   $v1, $v0
/* 2EDC */ b      .L2EE4
/* 2EE0 */ or     $v1, $v0, $zero
.L2EE4:
/* 2EE4 */ slti   $at, $v1, 0x101
/* 2EE8 */ bnel   $at, $zero, .L2F04
/* 2EEC */ lw     $t1, 0x10($a3)
/* 2EF0 */ lw     $t9, 0x10($a3)
/* 2EF4 */ lw     $t0, 0x4($t9)
/* 2EF8 */ b      .L2F0C
/* 2EFC */ sw     $t0, 0x30($sp)
/* 2F00 */ lw     $t1, 0x10($a3)
.L2F04:
/* 2F04 */ lw     $t2, 0x0($t1)
/* 2F08 */ sw     $t2, 0x30($sp)
.L2F0C:
/* 2F0C */ lw     $at, GOT_ro($gp)
/* 2F10 */ lwc1   $f18, 0x38($sp)
/* 2F14 */ lw     $a1, 0x30($sp)
/* 2F18 */ lwc1   $f4, %lo(ro_510)($at)
/* 2F1C */ add.s  $f6, $f18, $f4
/* 2F20 */ b      .L2FC8
/* 2F24 */ swc1   $f6, 0x38($sp)
.L2F28:
/* 2F28 */ ori    $t3, $v1, 0x8
/* 2F2C */ sh     $t3, 0x2C($a0)
/* 2F30 */ lwc1   $f8, 0x40($sp)
/* 2F34 */ lw     $t9, GOT_sqrtf($gp)
/* 2F38 */ sw     $a3, 0x54($sp)
/* 2F3C */ mul.s  $f10, $f8, $f8
/* 2F40 */ nop
/* 2F44 */ mul.s  $f16, $f14, $f14
/* 2F48 */ jalr   $t9
/* 2F4C */ add.s  $f12, $f10, $f16
/* 2F50 */ lw     $gp, 0x18($sp)
/* 2F54 */ lw     $a3, 0x54($sp)
/* 2F58 */ or     $a0, $s0, $zero
/* 2F5C */ lw     $at, GOT_D_8008C960($gp)
/* 2F60 */ lwc1   $f4, 0x8($a3)
/* 2F64 */ lw     $t4, 0x14($a3)
/* 2F68 */ lwc1   $f18, 0x0($at)
/* 2F6C */ lui    $at, 0x3F80
/* 2F70 */ addiu  $t5, $t4, -0x1
/* 2F74 */ mul.s  $f2, $f0, $f18
/* 2F78 */ mtc1   $t5, $f8
/* 2F7C */ mtc1   $at, $f18
/* 2F80 */ lw     $t6, 0x10($a3)
/* 2F84 */ addiu  $a2, $sp, 0x38
/* 2F88 */ cvt.s.w $f10, $f8
/* 2F8C */ mfc1   $a1, $f2
/* 2F90 */ div.s  $f6, $f2, $f4
/* 2F94 */ mul.s  $f16, $f6, $f10
/* 2F98 */ add.s  $f12, $f16, $f18
/* 2F9C */ trunc.w.s $f4, $f12
/* 2FA0 */ mfc1   $t8, $f4
/* 2FA4 */ nop
/* 2FA8 */ sll    $t9, $t8, 2
/* 2FAC */ addu   $t0, $t6, $t9
/* 2FB0 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 2FB4 */ lw     $t1, 0x0($t0)
/* 2FB8 */ jalr   $t9
/* 2FBC */ sw     $t1, 0x30($sp)
/* 2FC0 */ lw     $gp, 0x18($sp)
/* 2FC4 */ lw     $a1, 0x30($sp)
.L2FC8:
/* 2FC8 */ lh     $t2, 0xA0($s0)
/* 2FCC */ beql   $a1, $t2, .L2FF0
/* 2FD0 */ lwc1   $f8, 0x38($sp)
/* 2FD4 */ lw     $t9, GOT_objSetAnim($gp)
/* 2FD8 */ or     $a0, $s0, $zero
/* 2FDC */ addiu  $a2, $zero, 0x0
/* 2FE0 */ jalr   $t9
/* 2FE4 */ or     $a3, $zero, $zero
/* 2FE8 */ lw     $gp, 0x18($sp)
/* 2FEC */ lwc1   $f8, 0x38($sp)
.L2FF0:
/* 2FF0 */ lw     $t3, 0x5C($sp)
/* 2FF4 */ or     $v0, $zero, $zero
/* 2FF8 */ swc1   $f8, 0x0($t3)
/* 2FFC */ lw     $ra, 0x1C($sp)
/* 3000 */ lw     $s0, 0x14($sp)
/* 3004 */ jr     $ra
/* 3008 */ addiu  $sp, $sp, 0x48

# puts the shadow under the object: place of the object, height over the ground
glabel Kyte_placeShadow
/* 300C */ lui    $gp, 0x0
/* 3010 */ ori    $gp, $gp, 0x0
/* 3014 */ nop
/* 3018 */ addiu  $sp, $sp, -0x30
/* 301C */ sw     $ra, 0x24($sp)
/* 3020 */ sw     $gp, 0x20($sp)
/* 3024 */ mtc1   $zero, $f4
/* 3028 */ lw     $v1, 0x64($a0)
/* 302C */ addiu  $t6, $sp, 0x28
/* 3030 */ swc1   $f4, 0x28($sp)
/* 3034 */ lwc1   $f6, 0xC($a0)
/* 3038 */ swc1   $f6, 0x20($v1)
/* 303C */ lwc1   $f8, 0x14($a0)
/* 3040 */ swc1   $f8, 0x28($v1)
/* 3044 */ lw     $t9, GOT_hitTrackHeightBelow($gp)
/* 3048 */ lw     $a3, 0x14($a0)
/* 304C */ lw     $a2, 0x10($a0)
/* 3050 */ lw     $a1, 0xC($a0)
/* 3054 */ sw     $a0, 0x30($sp)
/* 3058 */ sw     $zero, 0x14($sp)
/* 305C */ sw     $t6, 0x10($sp)
/* 3060 */ jalr   $t9
/* 3064 */ sw     $v1, 0x2C($sp)
/* 3068 */ lw     $gp, 0x20($sp)
/* 306C */ lw     $v1, 0x2C($sp)
/* 3070 */ beqz   $v0, .L3088
/* 3074 */ lw     $a0, 0x30($sp)
/* 3078 */ lwc1   $f10, 0x10($a0)
/* 307C */ lwc1   $f16, 0x28($sp)
/* 3080 */ sub.s  $f18, $f10, $f16
/* 3084 */ swc1   $f18, 0x24($v1)
.L3088:
/* 3088 */ lw     $ra, 0x24($sp)
/* 308C */ addiu  $sp, $sp, 0x30
/* 3090 */ jr     $ra
/* 3094 */ nop

# turns head, and with flag 2 the body, to the player or the nearest object of a group
glabel Kyte_turnHead
/* 3098 */ lui    $gp, 0x0
/* 309C */ ori    $gp, $gp, 0x0
/* 30A0 */ nop
/* 30A4 */ addiu  $sp, $sp, -0x30
/* 30A8 */ sw     $s1, 0x1C($sp)
/* 30AC */ sw     $s0, 0x18($sp)
/* 30B0 */ or     $s0, $a0, $zero
/* 30B4 */ or     $s1, $a1, $zero
/* 30B8 */ sw     $ra, 0x24($sp)
/* 30BC */ sw     $gp, 0x20($sp)
/* 30C0 */ lbu    $t6, 0x48($s1)
/* 30C4 */ or     $a0, $s0, $zero
/* 30C8 */ bnel   $t6, $zero, .L30F4
/* 30CC */ lbu    $v0, 0x49($s1)
/* 30D0 */ lw     $t9, GOT_objTurnHeadTo3d($gp)
/* 30D4 */ or     $a1, $zero, $zero
/* 30D8 */ or     $a2, $s1, $zero
/* 30DC */ jalr   $t9
/* 30E0 */ addiu  $a3, $zero, 0x78
/* 30E4 */ lw     $gp, 0x20($sp)
/* 30E8 */ b      .L3188
/* 30EC */ or     $v0, $zero, $zero
/* 30F0 */ lbu    $v0, 0x49($s1)
.L30F4:
/* 30F4 */ bnez   $v0, .L3114
/* 30F8 */ nop
/* 30FC */ lw     $t9, GOT_objGetPlayer($gp)
/* 3100 */ jalr   $t9
/* 3104 */ nop
/* 3108 */ lw     $gp, 0x20($sp)
/* 310C */ b      .L3130
/* 3110 */ or     $a1, $v0, $zero
.L3114:
/* 3114 */ lw     $t9, GOT_objGetNearestType($gp)
/* 3118 */ or     $a0, $v0, $zero
/* 311C */ or     $a1, $s0, $zero
/* 3120 */ jalr   $t9
/* 3124 */ or     $a2, $zero, $zero
/* 3128 */ lw     $gp, 0x20($sp)
/* 312C */ or     $a1, $v0, $zero
.L3130:
/* 3130 */ lbu    $t7, 0x48($s1)
/* 3134 */ andi   $t8, $t7, 0x2
/* 3138 */ beqz   $t8, .L316C
/* 313C */ nop
/* 3140 */ lw     $t9, GOT_objGetAngleTo($gp)
/* 3144 */ or     $a0, $s0, $zero
/* 3148 */ or     $a2, $zero, $zero
/* 314C */ jalr   $t9
/* 3150 */ sw     $a1, 0x2C($sp)
/* 3154 */ lh     $t9, 0x0($s0)
/* 3158 */ sra    $t2, $v0, 3
/* 315C */ lw     $gp, 0x20($sp)
/* 3160 */ lw     $a1, 0x2C($sp)
/* 3164 */ addu   $t3, $t9, $t2
/* 3168 */ sh     $t3, 0x0($s0)
.L316C:
/* 316C */ lw     $t9, GOT_objTurnHeadTo3d($gp)
/* 3170 */ or     $a0, $s0, $zero
/* 3174 */ or     $a2, $s1, $zero
/* 3178 */ jalr   $t9
/* 317C */ addiu  $a3, $zero, 0x78
/* 3180 */ lw     $gp, 0x20($sp)
/* 3184 */ addiu  $v0, $zero, 0x1
.L3188:
/* 3188 */ lw     $ra, 0x24($sp)
/* 318C */ lw     $s0, 0x18($sp)
/* 3190 */ lw     $s1, 0x1C($sp)
/* 3194 */ jr     $ra
/* 3198 */ addiu  $sp, $sp, 0x30

# acts by the flags of the curve point's kind: way to move, look, waiting time, eat firefly, use perch or object
glabel Kyte_applySpotFlags
/* 319C */ lui    $gp, 0x0
/* 31A0 */ ori    $gp, $gp, 0x0
/* 31A4 */ nop
/* 31A8 */ addiu  $sp, $sp, -0x50
/* 31AC */ sw     $s0, 0x14($sp)
/* 31B0 */ or     $s0, $a1, $zero
/* 31B4 */ sw     $ra, 0x1C($sp)
/* 31B8 */ sw     $gp, 0x18($sp)
/* 31BC */ sw     $a0, 0x50($sp)
/* 31C0 */ addiu  $t1, $sp, 0x34
/* 31C4 */ lw     $t6, GOT_data($gp)
/* 31C8 */ lw     $t5, GOT_data($gp)
/* 31CC */ sll    $t4, $a3, 2
/* 31D0 */ addiu  $t6, $t6, %lo(data_19C)
/* 31D4 */ lw     $at, 0x0($t6)
/* 31D8 */ addiu  $t5, $t5, %lo(data_EC)
/* 31DC */ addu   $t8, $t4, $t5
/* 31E0 */ sw     $at, 0x0($t1)
/* 31E4 */ lw     $t9, 0x4($t6)
/* 31E8 */ sw     $t9, 0x4($t1)
/* 31EC */ lw     $at, 0x8($t6)
/* 31F0 */ sw     $at, 0x8($t1)
/* 31F4 */ lw     $t9, 0xC($t6)
/* 31F8 */ sltiu  $at, $a3, 0x18
/* 31FC */ sw     $t9, 0xC($t1)
/* 3200 */ lw     $t2, 0x60($sp)
/* 3204 */ lw     $t3, 0x34($t2)
/* 3208 */ sw     $t3, 0x38($t2)
/* 320C */ bnez   $at, .L321C
/* 3210 */ lw     $t0, 0x0($t8)
/* 3214 */ b      .L35AC
/* 3218 */ or     $v0, $zero, $zero
.L321C:
/* 321C */ andi   $t7, $t0, 0x2
/* 3220 */ beqz   $t7, .L322C
/* 3224 */ andi   $t6, $t0, 0x4
/* 3228 */ sw     $zero, 0x8($s0)
.L322C:
/* 322C */ beqz   $t6, .L323C
/* 3230 */ andi   $t3, $t0, 0x8
/* 3234 */ addiu  $t9, $zero, 0x1
/* 3238 */ sw     $t9, 0x8($s0)
.L323C:
/* 323C */ beqz   $t3, .L324C
/* 3240 */ andi   $t4, $t0, 0x40
/* 3244 */ addiu  $t2, $zero, 0x2
/* 3248 */ sw     $t2, 0x8($s0)
.L324C:
/* 324C */ beqz   $t4, .L326C
/* 3250 */ andi   $t9, $t0, 0x80
/* 3254 */ lbu    $t5, 0x48($a2)
/* 3258 */ ori    $t8, $t5, 0x2
/* 325C */ sb     $t8, 0x48($a2)
/* 3260 */ lhu    $t7, 0x2C($s0)
/* 3264 */ ori    $t6, $t7, 0x4
/* 3268 */ sh     $t6, 0x2C($s0)
.L326C:
/* 326C */ beqz   $t9, .L3280
/* 3270 */ andi   $a1, $t0, 0xF00
/* 3274 */ lbu    $t3, 0x48($a2)
/* 3278 */ ori    $t2, $t3, 0x1
/* 327C */ sb     $t2, 0x48($a2)
.L3280:
/* 3280 */ beqz   $a1, .L32BC
/* 3284 */ andi   $t3, $t0, 0x4000
/* 3288 */ sra    $v0, $a1, 8
/* 328C */ andi   $t4, $v0, 0x1
/* 3290 */ bnez   $t4, .L32AC
/* 3294 */ or     $v1, $zero, $zero
.L3298:
/* 3298 */ sra    $t5, $v0, 1
/* 329C */ andi   $t8, $t5, 0x1
/* 32A0 */ or     $v0, $t5, $zero
/* 32A4 */ beqz   $t8, .L3298
/* 32A8 */ addiu  $v1, $v1, 0x1
.L32AC:
/* 32AC */ sll    $t7, $v1, 2
/* 32B0 */ addu   $t6, $t1, $t7
/* 32B4 */ lw     $t9, 0x0($t6)
/* 32B8 */ sb     $t9, 0x49($a2)
.L32BC:
/* 32BC */ beqz   $t3, .L32D0
/* 32C0 */ andi   $t7, $t0, 0x8000
/* 32C4 */ lhu    $t2, 0x2C($s0)
/* 32C8 */ ori    $t4, $t2, 0x10
/* 32CC */ sh     $t4, 0x2C($s0)
.L32D0:
/* 32D0 */ lw     $t5, 0x60($sp)
/* 32D4 */ addiu  $at, $zero, -0x1
/* 32D8 */ sll    $t4, $t0, 3
/* 32DC */ lw     $t8, 0x3C($t5)
/* 32E0 */ bnel   $t8, $at, .L3320
/* 32E4 */ sll    $t6, $t0, 9
/* 32E8 */ beqz   $t7, .L32F8
/* 32EC */ lui    $at, 0x1
/* 32F0 */ addiu  $t6, $zero, 0x1F4
/* 32F4 */ sw     $t6, 0x3C($t5)
.L32F8:
/* 32F8 */ and    $t9, $t0, $at
/* 32FC */ beqz   $t9, .L330C
/* 3300 */ lw     $t2, 0x60($sp)
/* 3304 */ addiu  $t3, $zero, 0xC8
/* 3308 */ sw     $t3, 0x3C($t2)
.L330C:
/* 330C */ bgez   $t4, .L331C
/* 3310 */ lw     $t7, 0x60($sp)
/* 3314 */ addiu  $t8, $zero, 0x514
/* 3318 */ sw     $t8, 0x3C($t7)
.L331C:
/* 331C */ sll    $t6, $t0, 9
.L3320:
/* 3320 */ bgezl  $t6, .L33C0
/* 3324 */ sll    $t6, $t0, 14
/* 3328 */ lw     $t9, GOT_text($gp)
/* 332C */ lw     $a0, 0x50($sp)
/* 3330 */ addiu  $a1, $zero, 0x8
/* 3334 */ addiu  $t9, $t9, %lo(Kyte_findSpotObject)
/* 3338 */ jalr   $t9
/* 333C */ sw     $t0, 0x4C($sp)
/* 3340 */ lw     $gp, 0x18($sp)
/* 3344 */ beqz   $v0, .L33AC
/* 3348 */ lw     $t0, 0x4C($sp)
/* 334C */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 3350 */ sw     $v0, 0x30($sp)
/* 3354 */ sw     $t0, 0x4C($sp)
/* 3358 */ lw     $t5, 0x0($t5)
/* 335C */ lw     $t9, 0x0($t5)
/* 3360 */ lw     $t9, 0x94($t9)  # gDLL_gameplay[36]
/* 3364 */ jalr   $t9
/* 3368 */ nop
/* 336C */ lw     $a0, 0x30($sp)
/* 3370 */ sw     $v0, 0x2C($sp)
/* 3374 */ lw     $gp, 0x18($sp)
/* 3378 */ lw     $t3, 0x68($a0)
/* 337C */ addiu  $a1, $zero, 0x2
/* 3380 */ lw     $t2, 0x0($t3)
/* 3384 */ lw     $t9, 0x20($t2)
/* 3388 */ jalr   $t9
/* 338C */ nop
/* 3390 */ lw     $v1, 0x2C($sp)
/* 3394 */ lw     $gp, 0x18($sp)
/* 3398 */ lw     $t0, 0x4C($sp)
/* 339C */ lbu    $t4, 0x1($v1)
/* 33A0 */ addu   $t8, $t4, $v0
/* 33A4 */ b      .L33BC
/* 33A8 */ sb     $t8, 0x1($v1)
.L33AC:
/* 33AC */ lui    $at, 0xFFBF
/* 33B0 */ ori    $at, $at, 0xFFFF
/* 33B4 */ and    $t7, $t0, $at
/* 33B8 */ or     $t0, $t7, $zero
.L33BC:
/* 33BC */ sll    $t6, $t0, 14
.L33C0:
/* 33C0 */ bgezl  $t6, .L3440
/* 33C4 */ sll    $t6, $t0, 13
/* 33C8 */ lw     $t9, GOT_text($gp)
/* 33CC */ lw     $a0, 0x50($sp)
/* 33D0 */ addiu  $a1, $zero, 0x10
/* 33D4 */ addiu  $t9, $t9, %lo(Kyte_findSpotObject)
/* 33D8 */ jalr   $t9
/* 33DC */ sw     $t0, 0x4C($sp)
/* 33E0 */ lw     $gp, 0x18($sp)
/* 33E4 */ lw     $t0, 0x4C($sp)
/* 33E8 */ beqz   $v0, .L342C
/* 33EC */ or     $a0, $v0, $zero
/* 33F0 */ sw     $t0, 0x4C($sp)
/* 33F4 */ lw     $t5, 0x68($v0)
/* 33F8 */ addiu  $a1, $zero, 0x6
/* 33FC */ lw     $t3, 0x0($t5)
/* 3400 */ lw     $t9, 0x20($t3)
/* 3404 */ jalr   $t9
/* 3408 */ nop
/* 340C */ lhu    $t2, 0x2C($s0)
/* 3410 */ lw     $gp, 0x18($sp)
/* 3414 */ lw     $t0, 0x4C($sp)
/* 3418 */ addiu  $t8, $zero, 0x100
/* 341C */ ori    $t4, $t2, 0x20
/* 3420 */ sh     $t4, 0x2C($s0)
/* 3424 */ b      .L343C
/* 3428 */ sw     $t8, 0x28($s0)
.L342C:
/* 342C */ lui    $at, 0xFFFD
/* 3430 */ ori    $at, $at, 0xFFFF
/* 3434 */ and    $t7, $t0, $at
/* 3438 */ or     $t0, $t7, $zero
.L343C:
/* 343C */ sll    $t6, $t0, 13
.L3440:
/* 3440 */ bgezl  $t6, .L34C0
/* 3444 */ sll    $t6, $t0, 12
/* 3448 */ lw     $t9, GOT_text($gp)
/* 344C */ lw     $a0, 0x50($sp)
/* 3450 */ addiu  $a1, $zero, 0x20
/* 3454 */ addiu  $t9, $t9, %lo(Kyte_findSpotObject)
/* 3458 */ jalr   $t9
/* 345C */ sw     $t0, 0x4C($sp)
/* 3460 */ lw     $gp, 0x18($sp)
/* 3464 */ lw     $t0, 0x4C($sp)
/* 3468 */ beqz   $v0, .L34AC
/* 346C */ or     $a0, $v0, $zero
/* 3470 */ sw     $t0, 0x4C($sp)
/* 3474 */ lw     $t5, 0x68($v0)
/* 3478 */ addiu  $a1, $zero, 0x7
/* 347C */ lw     $t3, 0x0($t5)
/* 3480 */ lw     $t9, 0x20($t3)
/* 3484 */ jalr   $t9
/* 3488 */ nop
/* 348C */ lhu    $t2, 0x2C($s0)
/* 3490 */ lw     $gp, 0x18($sp)
/* 3494 */ lw     $t0, 0x4C($sp)
/* 3498 */ addiu  $t8, $zero, 0x100
/* 349C */ ori    $t4, $t2, 0x20
/* 34A0 */ sh     $t4, 0x2C($s0)
/* 34A4 */ b      .L34BC
/* 34A8 */ sw     $t8, 0x28($s0)
.L34AC:
/* 34AC */ lui    $at, 0xFFFB
/* 34B0 */ ori    $at, $at, 0xFFFF
/* 34B4 */ and    $t7, $t0, $at
/* 34B8 */ or     $t0, $t7, $zero
.L34BC:
/* 34BC */ sll    $t6, $t0, 12
.L34C0:
/* 34C0 */ bgez   $t6, .L3508
/* 34C4 */ addiu  $a1, $zero, 0x1A
/* 34C8 */ lhu    $t5, 0x2C($s0)
/* 34CC */ addiu  $t9, $zero, 0x100
/* 34D0 */ sw     $t9, 0x28($s0)
/* 34D4 */ ori    $t3, $t5, 0x20
/* 34D8 */ sh     $t3, 0x2C($s0)
/* 34DC */ lw     $t9, GOT_objSetAttack($gp)
/* 34E0 */ sw     $t0, 0x4C($sp)
/* 34E4 */ lw     $a0, 0x50($sp)
/* 34E8 */ addiu  $a2, $zero, 0x1
/* 34EC */ jalr   $t9
/* 34F0 */ addiu  $a3, $zero, -0x1
/* 34F4 */ mtc1   $zero, $f4
/* 34F8 */ lw     $t2, 0x50($sp)
/* 34FC */ lw     $gp, 0x18($sp)
/* 3500 */ lw     $t0, 0x4C($sp)
/* 3504 */ swc1   $f4, 0x98($t2)
.L3508:
/* 3508 */ sll    $t4, $t0, 8
/* 350C */ bgezl  $t4, .L358C
/* 3510 */ sll    $t8, $t0, 5
/* 3514 */ lhu    $t8, 0x2C($s0)
/* 3518 */ lw     $t9, GOT_text($gp)
/* 351C */ addiu  $a1, $zero, 0x4
/* 3520 */ ori    $t7, $t8, 0x80
/* 3524 */ sh     $t7, 0x2C($s0)
/* 3528 */ addiu  $t9, $t9, %lo(Kyte_findSpotObject)
/* 352C */ sw     $t0, 0x4C($sp)
/* 3530 */ jalr   $t9
/* 3534 */ lw     $a0, 0x50($sp)
/* 3538 */ lw     $gp, 0x18($sp)
/* 353C */ lw     $t0, 0x4C($sp)
/* 3540 */ beqz   $v0, .L357C
/* 3544 */ or     $a0, $v0, $zero
/* 3548 */ sw     $t0, 0x4C($sp)
/* 354C */ lw     $t6, 0x68($v0)
/* 3550 */ addiu  $a1, $zero, 0x2
/* 3554 */ or     $a2, $zero, $zero
/* 3558 */ lw     $t5, 0x0($t6)
/* 355C */ lw     $t9, 0x28($t5)
/* 3560 */ jalr   $t9
/* 3564 */ nop
/* 3568 */ lw     $t3, 0x60($sp)
/* 356C */ lw     $gp, 0x18($sp)
/* 3570 */ lw     $t0, 0x4C($sp)
/* 3574 */ b      .L3588
/* 3578 */ sw     $v0, 0x3C($t3)
.L357C:
/* 357C */ lw     $t4, 0x60($sp)
/* 3580 */ addiu  $t2, $zero, 0x1F4
/* 3584 */ sw     $t2, 0x3C($t4)
.L3588:
/* 3588 */ sll    $t8, $t0, 5
.L358C:
/* 358C */ bgezl  $t8, .L35A4
/* 3590 */ lw     $t5, 0x60($sp)
/* 3594 */ lhu    $t7, 0x2C($s0)
/* 3598 */ ori    $t6, $t7, 0x100
/* 359C */ sh     $t6, 0x2C($s0)
/* 35A0 */ lw     $t5, 0x60($sp)
.L35A4:
/* 35A4 */ addiu  $v0, $zero, 0x1
/* 35A8 */ sw     $t0, 0x34($t5)
.L35AC:
/* 35AC */ lw     $ra, 0x1C($sp)
/* 35B0 */ lw     $s0, 0x14($sp)
/* 35B4 */ addiu  $sp, $sp, 0x50
/* 35B8 */ jr     $ra
/* 35BC */ nop

# counts the waiting time at a spot, starts its sequence, starts and ends the flame
glabel Kyte_updateSpotAction
/* 35C0 */ lui    $gp, 0x0
/* 35C4 */ ori    $gp, $gp, 0x0
/* 35C8 */ nop
/* 35CC */ addiu  $sp, $sp, -0x40
/* 35D0 */ sw     $s0, 0x14($sp)
/* 35D4 */ or     $s0, $a3, $zero
/* 35D8 */ sw     $ra, 0x1C($sp)
/* 35DC */ sw     $gp, 0x18($sp)
/* 35E0 */ sw     $a0, 0x40($sp)
/* 35E4 */ sw     $a1, 0x44($sp)
/* 35E8 */ sw     $a2, 0x48($sp)
/* 35EC */ lw     $t6, 0x40($sp)
/* 35F0 */ sw     $zero, 0x28($sp)
/* 35F4 */ addiu  $a0, $zero, 0x488
/* 35F8 */ lbu    $t7, 0xAF($t6)
/* 35FC */ lw     $t0, 0xB8($t6)
/* 3600 */ ori    $t8, $t7, 0x8
/* 3604 */ sb     $t8, 0xAF($t6)
/* 3608 */ lw     $t9, GOT_bitTableGet($gp)
/* 360C */ sw     $t0, 0x24($sp)
/* 3610 */ jalr   $t9
/* 3614 */ nop
/* 3618 */ sb     $v0, 0x3B($sp)
/* 361C */ lw     $v1, 0x3C($s0)
/* 3620 */ addiu  $at, $zero, -0x1
/* 3624 */ lw     $gp, 0x18($sp)
/* 3628 */ beq    $v1, $at, .L36C4
/* 362C */ lw     $t0, 0x24($sp)
/* 3630 */ lw     $t9, GOT_D_8008C950($gp)
/* 3634 */ lbu    $t9, 0x0($t9)
/* 3638 */ subu   $t1, $v1, $t9
/* 363C */ bgez   $t1, .L36C4
/* 3640 */ sw     $t1, 0x3C($s0)
/* 3644 */ lw     $t3, 0x44($sp)
/* 3648 */ lhu    $t4, 0x2C($t3)
/* 364C */ andi   $t5, $t4, 0x2
/* 3650 */ bnel   $t5, $zero, .L36A8
/* 3654 */ addiu  $t6, $zero, -0x1
/* 3658 */ lw     $t7, 0x40($s0)
/* 365C */ addiu  $at, $zero, -0x1
/* 3660 */ beql   $t7, $at, .L36A8
/* 3664 */ addiu  $t6, $zero, -0x1
/* 3668 */ lw     $t9, GOT_text($gp)
/* 366C */ addiu  $a0, $t0, 0x1D8
/* 3670 */ lw     $a1, 0x238($t0)
/* 3674 */ addiu  $t9, $t9, %lo(Kyte_clearCommand)
/* 3678 */ jalr   $t9
/* 367C */ nop
/* 3680 */ lw     $gp, 0x18($sp)
/* 3684 */ addiu  $a0, $zero, 0x46E
/* 3688 */ lw     $a1, 0x40($s0)
/* 368C */ lw     $t9, GOT_bitTableSet($gp)
/* 3690 */ jalr   $t9
/* 3694 */ nop
/* 3698 */ lw     $gp, 0x18($sp)
/* 369C */ addiu  $t8, $zero, -0x1
/* 36A0 */ sw     $t8, 0x40($s0)
/* 36A4 */ addiu  $t6, $zero, -0x1
.L36A8:
/* 36A8 */ sw     $t6, 0x3C($s0)
/* 36AC */ lw     $t9, 0x44($sp)
/* 36B0 */ addiu  $t2, $zero, 0x1
/* 36B4 */ sh     $zero, 0x2C($t9)
/* 36B8 */ lw     $t1, 0x48($sp)
/* 36BC */ sb     $zero, 0x48($t1)
/* 36C0 */ sw     $t2, 0x28($sp)
.L36C4:
/* 36C4 */ lbu    $t3, 0x3B($sp)
/* 36C8 */ addiu  $at, $zero, 0xFF
/* 36CC */ beq    $t3, $at, .L37EC
/* 36D0 */ sw     $t3, 0x20($sp)
/* 36D4 */ lw     $v0, 0x34($s0)
/* 36D8 */ lw     $t5, 0x44($sp)
/* 36DC */ andi   $t4, $v0, 0x4000
/* 36E0 */ beql   $t4, $zero, .L37F0
/* 36E4 */ lw     $t7, 0x14($s0)
/* 36E8 */ lhu    $t7, 0x2C($t5)
/* 36EC */ andi   $t6, $v0, 0x1000
/* 36F0 */ andi   $t8, $t7, 0x2
/* 36F4 */ beql   $t8, $zero, .L37F0
/* 36F8 */ lw     $t7, 0x14($s0)
/* 36FC */ beqz   $t6, .L377C
/* 3700 */ lw     $a3, 0x40($sp)
/* 3704 */ lbu    $t9, 0xAF($a3)
/* 3708 */ andi   $t2, $t9, 0xFFF7
/* 370C */ andi   $t3, $t2, 0x1
/* 3710 */ beqz   $t3, .L377C
/* 3714 */ sb     $t2, 0xAF($a3)
/* 3718 */ lbu    $t4, 0x3B($sp)
/* 371C */ beql   $t4, $zero, .L3780
/* 3720 */ lw     $t8, 0x34($s0)
/* 3724 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 3728 */ or     $a0, $zero, $zero
/* 372C */ ori    $a1, $zero, 0x8000
/* 3730 */ jalr   $t9
/* 3734 */ nop
/* 3738 */ lw     $gp, 0x18($sp)
/* 373C */ lw     $a0, 0x20($sp)
/* 3740 */ lw     $a1, 0x40($sp)
/* 3744 */ lw     $t5, GOT_gDLL_animseq($gp)
/* 3748 */ addiu  $a2, $zero, -0x1
/* 374C */ lw     $t5, 0x0($t5)
/* 3750 */ lw     $t7, 0x0($t5)
/* 3754 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 3758 */ jalr   $t9
/* 375C */ nop
/* 3760 */ lw     $gp, 0x18($sp)
/* 3764 */ addiu  $a0, $zero, 0x488
/* 3768 */ addiu  $a1, $zero, 0xFF
/* 376C */ lw     $t9, GOT_bitTableSet($gp)
/* 3770 */ jalr   $t9
/* 3774 */ nop
/* 3778 */ lw     $gp, 0x18($sp)
.L377C:
/* 377C */ lw     $t8, 0x34($s0)
.L3780:
/* 3780 */ lw     $a3, 0x40($sp)
/* 3784 */ lbu    $t1, 0x3B($sp)
/* 3788 */ andi   $t6, $t8, 0x2000
/* 378C */ beql   $t6, $zero, .L37F0
/* 3790 */ lw     $t7, 0x14($s0)
/* 3794 */ beql   $t1, $zero, .L37F0
/* 3798 */ lw     $t7, 0x14($s0)
/* 379C */ lw     $t2, GOT_gDLL_animseq($gp)
/* 37A0 */ lw     $a0, 0x20($sp)
/* 37A4 */ or     $a1, $a3, $zero
/* 37A8 */ lw     $t2, 0x0($t2)
/* 37AC */ addiu  $a2, $zero, -0x1
/* 37B0 */ lw     $t3, 0x0($t2)
/* 37B4 */ lw     $t9, 0x48($t3)  # gDLL_animseq[17]
/* 37B8 */ jalr   $t9
/* 37BC */ nop
/* 37C0 */ lw     $t4, 0x34($s0)
/* 37C4 */ lw     $gp, 0x18($sp)
/* 37C8 */ addiu  $at, $zero, -0x2001
/* 37CC */ and    $t5, $t4, $at
/* 37D0 */ sw     $t5, 0x34($s0)
/* 37D4 */ lw     $t9, GOT_bitTableSet($gp)
/* 37D8 */ addiu  $a0, $zero, 0x488
/* 37DC */ addiu  $a1, $zero, 0xFF
/* 37E0 */ jalr   $t9
/* 37E4 */ nop
/* 37E8 */ lw     $gp, 0x18($sp)
.L37EC:
/* 37EC */ lw     $t7, 0x14($s0)
.L37F0:
/* 37F0 */ addiu  $at, $zero, 0x1
/* 37F4 */ lw     $a3, 0x40($sp)
/* 37F8 */ bne    $t7, $at, .L38A0
/* 37FC */ lw     $v0, 0x34($s0)
/* 3800 */ lw     $t6, GOT_D_8008C950($gp)
/* 3804 */ lw     $t8, 0x30($s0)
/* 3808 */ andi   $t2, $v0, 0x10
/* 380C */ lbu    $t6, 0x0($t6)
/* 3810 */ addiu  $t3, $zero, -0x1
/* 3814 */ subu   $t1, $t8, $t6
/* 3818 */ bnez   $t2, .L3824
/* 381C */ sw     $t1, 0x30($s0)
/* 3820 */ sw     $t3, 0x30($s0)
.L3824:
/* 3824 */ lw     $t9, 0x30($s0)
/* 3828 */ bgezl  $t9, .L3934
/* 382C */ lw     $t7, 0x34($s0)
/* 3830 */ lw     $t9, GOT_text($gp)
/* 3834 */ or     $a0, $a3, $zero
/* 3838 */ or     $a1, $s0, $zero
/* 383C */ addiu  $t9, $t9, %lo(Kyte_endFlame)
/* 3840 */ jalr   $t9
/* 3844 */ nop
/* 3848 */ lw     $gp, 0x18($sp)
/* 384C */ lw     $a0, 0x40($sp)
/* 3850 */ addiu  $a1, $zero, 0x2
/* 3854 */ lw     $t9, GOT_text($gp)
/* 3858 */ addiu  $t9, $t9, %lo(Kyte_findSpotObject)
/* 385C */ jalr   $t9
/* 3860 */ nop
/* 3864 */ beqz   $v0, .L388C
/* 3868 */ lw     $gp, 0x18($sp)
/* 386C */ lw     $t4, 0x68($v0)
/* 3870 */ or     $a0, $v0, $zero
/* 3874 */ addiu  $a1, $zero, 0x1
/* 3878 */ lw     $t5, 0x0($t4)
/* 387C */ lw     $t9, 0x20($t5)
/* 3880 */ jalr   $t9
/* 3884 */ nop
/* 3888 */ lw     $gp, 0x18($sp)
.L388C:
/* 388C */ lw     $t7, 0x34($s0)
/* 3890 */ addiu  $at, $zero, -0x11
/* 3894 */ and    $t8, $t7, $at
/* 3898 */ b      .L3930
/* 389C */ sw     $t8, 0x34($s0)
.L38A0:
/* 38A0 */ andi   $t6, $v0, 0x10
/* 38A4 */ beqz   $t6, .L3930
/* 38A8 */ andi   $t1, $v0, 0x4
/* 38AC */ bnez   $t1, .L38CC
/* 38B0 */ andi   $t2, $v0, 0x12
/* 38B4 */ beql   $t2, $zero, .L3934
/* 38B8 */ lw     $t7, 0x34($s0)
/* 38BC */ lw     $t3, 0x38($s0)
/* 38C0 */ andi   $t4, $t3, 0x10
/* 38C4 */ beql   $t4, $zero, .L3934
/* 38C8 */ lw     $t7, 0x34($s0)
.L38CC:
/* 38CC */ lw     $t9, GOT_text($gp)
/* 38D0 */ or     $a0, $a3, $zero
/* 38D4 */ addiu  $a1, $zero, 0x2
/* 38D8 */ addiu  $t9, $t9, %lo(Kyte_findSpotObject)
/* 38DC */ jalr   $t9
/* 38E0 */ nop
/* 38E4 */ beqz   $v0, .L3930
/* 38E8 */ lw     $gp, 0x18($sp)
/* 38EC */ lw     $t9, GOT_text($gp)
/* 38F0 */ lw     $a0, 0x40($sp)
/* 38F4 */ or     $a1, $s0, $zero
/* 38F8 */ addiu  $t9, $t9, %lo(Kyte_startFlame)
/* 38FC */ jalr   $t9
/* 3900 */ sw     $v0, 0x3C($sp)
/* 3904 */ lw     $gp, 0x18($sp)
/* 3908 */ beqz   $v0, .L3930
/* 390C */ lw     $a2, 0x3C($sp)
/* 3910 */ lw     $t5, 0x68($a2)
/* 3914 */ or     $a0, $a2, $zero
/* 3918 */ or     $a1, $zero, $zero
/* 391C */ lw     $t9, 0x0($t5)
/* 3920 */ lw     $t9, 0x20($t9)
/* 3924 */ jalr   $t9
/* 3928 */ nop
/* 392C */ lw     $gp, 0x18($sp)
.L3930:
/* 3930 */ lw     $t7, 0x34($s0)
.L3934:
/* 3934 */ lw     $a3, 0x40($sp)
/* 3938 */ sll    $t8, $t7, 9
/* 393C */ bgezl  $t8, .L3A18
/* 3940 */ lw     $v0, 0x28($sp)
/* 3944 */ lw     $t9, GOT_objGetNearestType($gp)
/* 3948 */ addiu  $a0, $zero, 0x32
/* 394C */ or     $a1, $a3, $zero
/* 3950 */ jalr   $t9
/* 3954 */ or     $a2, $zero, $zero
/* 3958 */ lwc1   $f4, 0xC($v0)
/* 395C */ lwc1   $f6, 0x18($s0)
/* 3960 */ lw     $gp, 0x18($sp)
/* 3964 */ sub.s  $f8, $f4, $f6
/* 3968 */ swc1   $f8, 0x2C($sp)
/* 396C */ lwc1   $f16, 0x1C($s0)
/* 3970 */ lwc1   $f10, 0x10($v0)
/* 3974 */ lwc1   $f0, 0x2C($sp)
/* 3978 */ sub.s  $f18, $f10, $f16
/* 397C */ swc1   $f18, 0x30($sp)
/* 3980 */ lwc1   $f6, 0x20($s0)
/* 3984 */ lwc1   $f4, 0x14($v0)
/* 3988 */ lwc1   $f2, 0x30($sp)
/* 398C */ sub.s  $f8, $f4, $f6
/* 3990 */ beqz   $v0, .L3A14
/* 3994 */ swc1   $f8, 0x34($sp)
/* 3998 */ mul.s  $f10, $f0, $f0
/* 399C */ lwc1   $f14, 0x34($sp)
/* 39A0 */ lw     $t9, GOT_sqrtf($gp)
/* 39A4 */ mul.s  $f16, $f2, $f2
/* 39A8 */ add.s  $f18, $f10, $f16
/* 39AC */ mul.s  $f4, $f14, $f14
/* 39B0 */ jalr   $t9
/* 39B4 */ add.s  $f12, $f4, $f18
/* 39B8 */ lui    $at, 0x4000
/* 39BC */ mtc1   $at, $f6
/* 39C0 */ lw     $gp, 0x18($sp)
/* 39C4 */ c.lt.s $f0, $f6
/* 39C8 */ nop
/* 39CC */ bc1fl  .L3A18
/* 39D0 */ lw     $v0, 0x28($sp)
/* 39D4 */ lw     $t9, GOT_text($gp)
/* 39D8 */ lw     $a0, 0x40($sp)
/* 39DC */ addiu  $a1, $zero, 0x8
/* 39E0 */ addiu  $t9, $t9, %lo(Kyte_findSpotObject)
/* 39E4 */ jalr   $t9
/* 39E8 */ nop
/* 39EC */ beqz   $v0, .L3A14
/* 39F0 */ lw     $gp, 0x18($sp)
/* 39F4 */ lw     $t6, 0x68($v0)
/* 39F8 */ or     $a0, $v0, $zero
/* 39FC */ addiu  $a1, $zero, 0x3
/* 3A00 */ lw     $t1, 0x0($t6)
/* 3A04 */ lw     $t9, 0x20($t1)
/* 3A08 */ jalr   $t9
/* 3A0C */ nop
/* 3A10 */ lw     $gp, 0x18($sp)
.L3A14:
/* 3A14 */ lw     $v0, 0x28($sp)
.L3A18:
/* 3A18 */ lw     $ra, 0x1C($sp)
/* 3A1C */ lw     $s0, 0x14($sp)
/* 3A20 */ addiu  $sp, $sp, 0x40
/* 3A24 */ jr     $ra
/* 3A28 */ nop

# needs energy, takes one; loads DLL 0x104A and creates three flame objects and a fourth at Kyte, for 500 ticks
glabel Kyte_startFlame
/* 3A2C */ lui    $gp, 0x0
/* 3A30 */ ori    $gp, $gp, 0x0
/* 3A34 */ nop
/* 3A38 */ addiu  $sp, $sp, -0x40
/* 3A3C */ sw     $s6, 0x34($sp)
/* 3A40 */ sw     $s2, 0x24($sp)
/* 3A44 */ sw     $s0, 0x1C($sp)
/* 3A48 */ lw     $s0, GOT_gDLL_gameplay($gp)
/* 3A4C */ or     $s2, $a0, $zero
/* 3A50 */ or     $s6, $a1, $zero
/* 3A54 */ sw     $ra, 0x3C($sp)
/* 3A58 */ sw     $gp, 0x38($sp)
/* 3A5C */ sw     $s5, 0x30($sp)
/* 3A60 */ sw     $s4, 0x2C($sp)
/* 3A64 */ sw     $s3, 0x28($sp)
/* 3A68 */ sw     $s1, 0x20($sp)
/* 3A6C */ lw     $t6, 0x0($s0)
/* 3A70 */ lw     $t7, 0x0($t6)
/* 3A74 */ lw     $t9, 0x94($t7)  # gDLL_gameplay[36]
/* 3A78 */ jalr   $t9
/* 3A7C */ nop
/* 3A80 */ lw     $t8, 0x0($s0)
/* 3A84 */ lw     $gp, 0x38($sp)
/* 3A88 */ lw     $t0, 0x0($t8)
/* 3A8C */ lw     $t9, 0x94($t0)  # gDLL_gameplay[36]
/* 3A90 */ jalr   $t9
/* 3A94 */ nop
/* 3A98 */ lbu    $t1, 0x1($v0)
/* 3A9C */ lw     $gp, 0x38($sp)
/* 3AA0 */ or     $v1, $v0, $zero
/* 3AA4 */ beqz   $t1, .L3ABC
/* 3AA8 */ nop
/* 3AAC */ lw     $t2, 0x14($s6)
/* 3AB0 */ addiu  $v0, $zero, 0x1
/* 3AB4 */ bnel   $v0, $t2, .L3AC8
/* 3AB8 */ lbu    $t3, 0x1($v1)
.L3ABC:
/* 3ABC */ b      .L3C24
/* 3AC0 */ or     $v0, $zero, $zero
/* 3AC4 */ lbu    $t3, 0x1($v1)
.L3AC8:
/* 3AC8 */ addiu  $t5, $zero, 0x1F4
/* 3ACC */ addiu  $a0, $zero, 0x104A
/* 3AD0 */ addiu  $t4, $t3, -0x1
/* 3AD4 */ sb     $t4, 0x1($v1)
/* 3AD8 */ sw     $v0, 0x14($s6)
/* 3ADC */ sw     $t5, 0x30($s6)
/* 3AE0 */ lw     $t9, GOT_dllLoad($gp)
/* 3AE4 */ addiu  $a1, $zero, 0x1
/* 3AE8 */ jalr   $t9
/* 3AEC */ nop
/* 3AF0 */ lw     $gp, 0x38($sp)
/* 3AF4 */ sw     $v0, 0x0($s6)
/* 3AF8 */ or     $s0, $zero, $zero
/* 3AFC */ or     $s1, $s6, $zero
/* 3B00 */ addiu  $s5, $zero, 0x2
/* 3B04 */ addiu  $s4, $zero, 0x1
/* 3B08 */ addiu  $s3, $zero, 0x1E
.L3B0C:
/* 3B0C */ lw     $t9, GOT_objNewPlacement($gp)
/* 3B10 */ addiu  $a0, $zero, 0x24
/* 3B14 */ addiu  $a1, $zero, 0x4F0
/* 3B18 */ jalr   $t9
/* 3B1C */ nop
/* 3B20 */ lwc1   $f4, 0xC($s2)
/* 3B24 */ lw     $gp, 0x38($sp)
/* 3B28 */ or     $a0, $v0, $zero
/* 3B2C */ swc1   $f4, 0x8($v0)
/* 3B30 */ lwc1   $f6, 0x10($s2)
/* 3B34 */ addiu  $a1, $zero, 0x5
/* 3B38 */ addiu  $a3, $zero, -0x1
/* 3B3C */ swc1   $f6, 0xC($v0)
/* 3B40 */ lwc1   $f8, 0x14($s2)
/* 3B44 */ sb     $s5, 0x4($v0)
/* 3B48 */ sb     $s4, 0x5($v0)
/* 3B4C */ sh     $s0, 0x1A($v0)
/* 3B50 */ swc1   $f8, 0x10($v0)
/* 3B54 */ lw     $t9, GOT_objSetupObject($gp)
/* 3B58 */ lw     $t6, 0x30($s2)
/* 3B5C */ lb     $a2, 0xAC($s2)
/* 3B60 */ jalr   $t9
/* 3B64 */ sw     $t6, 0x10($sp)
/* 3B68 */ addiu  $s0, $s0, 0xA
/* 3B6C */ lw     $gp, 0x38($sp)
/* 3B70 */ addiu  $s1, $s1, 0x4
/* 3B74 */ bne    $s0, $s3, .L3B0C
/* 3B78 */ sw     $v0, 0x0($s1)
/* 3B7C */ lw     $t9, GOT_objNewPlacement($gp)
/* 3B80 */ addiu  $a0, $zero, 0x2C
/* 3B84 */ addiu  $a1, $zero, 0xD4
/* 3B88 */ jalr   $t9
/* 3B8C */ nop
/* 3B90 */ lw     $gp, 0x38($sp)
/* 3B94 */ sb     $s5, 0x4($v0)
/* 3B98 */ sb     $s4, 0x5($v0)
/* 3B9C */ lwc1   $f10, 0xC($s2)
/* 3BA0 */ addiu  $a3, $zero, -0x1
/* 3BA4 */ addiu  $t7, $zero, 0x1
/* 3BA8 */ swc1   $f10, 0x8($v0)
/* 3BAC */ lwc1   $f16, 0x10($s2)
/* 3BB0 */ addiu  $t8, $zero, 0x4A
/* 3BB4 */ addiu  $t0, $zero, -0x1E
/* 3BB8 */ swc1   $f16, 0xC($v0)
/* 3BBC */ lwc1   $f18, 0x14($s2)
/* 3BC0 */ sh     $a3, 0x1E($v0)
/* 3BC4 */ sh     $a3, 0x20($v0)
/* 3BC8 */ sb     $zero, 0x24($v0)
/* 3BCC */ sb     $s4, 0x28($v0)
/* 3BD0 */ sb     $zero, 0x23($v0)
/* 3BD4 */ sb     $zero, 0x22($v0)
/* 3BD8 */ sb     $zero, 0x25($v0)
/* 3BDC */ sb     $zero, 0x26($v0)
/* 3BE0 */ sb     $zero, 0x27($v0)
/* 3BE4 */ sb     $zero, 0x18($v0)
/* 3BE8 */ sb     $t7, 0x19($v0)
/* 3BEC */ sh     $t8, 0x1A($v0)
/* 3BF0 */ sh     $t0, 0x1C($v0)
/* 3BF4 */ swc1   $f18, 0x10($v0)
/* 3BF8 */ lw     $t9, 0x30($s2)
/* 3BFC */ lb     $a2, 0xAC($s2)
/* 3C00 */ or     $a0, $v0, $zero
/* 3C04 */ sw     $t9, 0x10($sp)
/* 3C08 */ lw     $t9, GOT_objSetupObject($gp)
/* 3C0C */ addiu  $a1, $zero, 0x5
/* 3C10 */ jalr   $t9
/* 3C14 */ nop
/* 3C18 */ lw     $gp, 0x38($sp)
/* 3C1C */ sw     $v0, 0x10($s6)
/* 3C20 */ addiu  $v0, $zero, 0x1
.L3C24:
/* 3C24 */ lw     $ra, 0x3C($sp)
/* 3C28 */ lw     $s0, 0x1C($sp)
/* 3C2C */ lw     $s1, 0x20($sp)
/* 3C30 */ lw     $s2, 0x24($sp)
/* 3C34 */ lw     $s3, 0x28($sp)
/* 3C38 */ lw     $s4, 0x2C($sp)
/* 3C3C */ lw     $s5, 0x30($sp)
/* 3C40 */ lw     $s6, 0x34($sp)
/* 3C44 */ jr     $ra
/* 3C48 */ addiu  $sp, $sp, 0x40

# nearest curve spot, within 700, of the kinds 21, 9, 8 and 22 to an enemy
glabel Kyte_findDistractSpot
/* 3C4C */ lui    $gp, 0x0
/* 3C50 */ ori    $gp, $gp, 0x0
/* 3C54 */ nop
/* 3C58 */ addiu  $sp, $sp, -0x40
/* 3C5C */ sw     $s2, 0x28($sp)
/* 3C60 */ or     $s2, $a0, $zero
/* 3C64 */ sw     $ra, 0x3C($sp)
/* 3C68 */ sw     $gp, 0x38($sp)
/* 3C6C */ sw     $s5, 0x34($sp)
/* 3C70 */ sw     $s4, 0x30($sp)
/* 3C74 */ sw     $s3, 0x2C($sp)
/* 3C78 */ sw     $s1, 0x24($sp)
/* 3C7C */ sw     $s0, 0x20($sp)
/* 3C80 */ sdc1   $f20, 0x18($sp)
/* 3C84 */ lw     $s1, GOT_data($gp)
/* 3C88 */ lw     $s5, GOT_data($gp)
/* 3C8C */ lui    $at, 0x442F
/* 3C90 */ mtc1   $at, $f20
/* 3C94 */ or     $s3, $zero, $zero
/* 3C98 */ lw     $s4, GOT_gDLL_walkgroups($gp)
/* 3C9C */ addiu  $s1, $s1, %lo(data_1AC)
/* 3CA0 */ addiu  $s5, $s5, %lo(data_1BC)
/* 3CA4 */ lw     $t6, 0x0($s4)
.L3CA8:
/* 3CA8 */ or     $a0, $s2, $zero
/* 3CAC */ lw     $a1, 0x0($s1)
/* 3CB0 */ lw     $t7, 0x0($t6)
/* 3CB4 */ lw     $t9, 0x3C($t7)  # gDLL_walkgroups[14]
/* 3CB8 */ jalr   $t9
/* 3CBC */ nop
/* 3CC0 */ lw     $gp, 0x38($sp)
/* 3CC4 */ beqz   $v0, .L3CF8
/* 3CC8 */ or     $s0, $v0, $zero
/* 3CCC */ lw     $t9, GOT_vec3fDistance($gp)
/* 3CD0 */ addiu  $a0, $s2, 0x18
/* 3CD4 */ addiu  $a1, $v0, 0x8
/* 3CD8 */ jalr   $t9
/* 3CDC */ nop
/* 3CE0 */ c.lt.s $f0, $f20
/* 3CE4 */ lw     $gp, 0x38($sp)
/* 3CE8 */ bc1fl  .L3CFC
/* 3CEC */ addiu  $s1, $s1, 0x4
/* 3CF0 */ mov.s  $f20, $f0
/* 3CF4 */ or     $s3, $s0, $zero
.L3CF8:
/* 3CF8 */ addiu  $s1, $s1, 0x4
.L3CFC:
/* 3CFC */ bnel   $s1, $s5, .L3CA8
/* 3D00 */ lw     $t6, 0x0($s4)
/* 3D04 */ or     $v0, $s3, $zero
/* 3D08 */ lw     $ra, 0x3C($sp)
/* 3D0C */ ldc1   $f20, 0x18($sp)
/* 3D10 */ lw     $s0, 0x20($sp)
/* 3D14 */ lw     $s1, 0x24($sp)
/* 3D18 */ lw     $s2, 0x28($sp)
/* 3D1C */ lw     $s3, 0x2C($sp)
/* 3D20 */ lw     $s4, 0x30($sp)
/* 3D24 */ lw     $s5, 0x34($sp)
/* 3D28 */ jr     $ra
/* 3D2C */ addiu  $sp, $sp, 0x40

# per drawn frame: keeps the flame object at the mouth with particles; once a puff when it ends
glabel Kyte_drawFlame
/* 3D30 */ lui    $gp, 0x0
/* 3D34 */ ori    $gp, $gp, 0x0
/* 3D38 */ nop
/* 3D3C */ addiu  $sp, $sp, -0x60
/* 3D40 */ sw     $s4, 0x34($sp)
/* 3D44 */ sw     $s1, 0x28($sp)
/* 3D48 */ or     $s1, $a0, $zero
/* 3D4C */ or     $s4, $a1, $zero
/* 3D50 */ sw     $ra, 0x3C($sp)
/* 3D54 */ sw     $gp, 0x38($sp)
/* 3D58 */ sw     $s3, 0x30($sp)
/* 3D5C */ sw     $s2, 0x2C($sp)
/* 3D60 */ sw     $s0, 0x24($sp)
/* 3D64 */ lw     $t6, 0x14($s4)
/* 3D68 */ beql   $t6, $zero, .L3F28
/* 3D6C */ lw     $ra, 0x3C($sp)
/* 3D70 */ lwc1   $f4, 0x24($s4)
/* 3D74 */ lwc1   $f6, 0xC($s1)
/* 3D78 */ lui    $at, 0x3F80
/* 3D7C */ sub.s  $f8, $f4, $f6
/* 3D80 */ swc1   $f8, 0x54($sp)
/* 3D84 */ lwc1   $f16, 0x10($s1)
/* 3D88 */ lwc1   $f10, 0x28($s4)
/* 3D8C */ sub.s  $f18, $f10, $f16
/* 3D90 */ mtc1   $at, $f10
/* 3D94 */ addiu  $at, $zero, 0x1
/* 3D98 */ swc1   $f18, 0x58($sp)
/* 3D9C */ lwc1   $f6, 0x14($s1)
/* 3DA0 */ lwc1   $f4, 0x2C($s4)
/* 3DA4 */ swc1   $f10, 0x50($sp)
/* 3DA8 */ sub.s  $f8, $f4, $f6
/* 3DAC */ swc1   $f8, 0x5C($sp)
/* 3DB0 */ lh     $t7, 0x0($s1)
/* 3DB4 */ sh     $t7, 0x48($sp)
/* 3DB8 */ lh     $t8, 0x2($s1)
/* 3DBC */ sh     $t8, 0x4A($sp)
/* 3DC0 */ lh     $t9, 0x4($s1)
/* 3DC4 */ sh     $t9, 0x4C($sp)
/* 3DC8 */ lw     $t0, 0x14($s4)
/* 3DCC */ bne    $t0, $at, .L3E8C
/* 3DD0 */ nop
/* 3DD4 */ lwc1   $f16, 0x24($s4)
/* 3DD8 */ lw     $t1, 0x10($s4)
/* 3DDC */ lw     $s3, GOT_gDLL_partfx($gp)
/* 3DE0 */ addiu  $t0, $zero, -0x1
/* 3DE4 */ swc1   $f16, 0xC($t1)
/* 3DE8 */ lw     $t2, 0x10($s4)
/* 3DEC */ lwc1   $f18, 0x28($s4)
/* 3DF0 */ addiu  $s2, $sp, 0x48
/* 3DF4 */ or     $a2, $s2, $zero
/* 3DF8 */ swc1   $f18, 0x10($t2)
/* 3DFC */ lw     $t3, 0x10($s4)
/* 3E00 */ lwc1   $f4, 0x2C($s4)
/* 3E04 */ or     $a0, $s1, $zero
/* 3E08 */ addiu  $a1, $zero, 0x535
/* 3E0C */ swc1   $f4, 0x14($t3)
/* 3E10 */ lw     $t5, 0x10($s4)
/* 3E14 */ lh     $t4, 0x4($s1)
/* 3E18 */ addiu  $a3, $zero, 0x2
/* 3E1C */ sh     $t4, 0x4($t5)
/* 3E20 */ lw     $t7, 0x10($s4)
/* 3E24 */ lh     $t6, 0x2($s1)
/* 3E28 */ sh     $t6, 0x2($t7)
/* 3E2C */ lw     $t9, 0x10($s4)
/* 3E30 */ lh     $t8, 0x0($s1)
/* 3E34 */ sh     $t8, 0x0($t9)
/* 3E38 */ lw     $t1, 0x0($s3)
/* 3E3C */ sw     $zero, 0x14($sp)
/* 3E40 */ sw     $t0, 0x10($sp)
/* 3E44 */ lw     $t2, 0x0($t1)
/* 3E48 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 3E4C */ jalr   $t9
/* 3E50 */ nop
/* 3E54 */ lw     $t4, 0x0($s3)
/* 3E58 */ addiu  $t3, $zero, -0x1
/* 3E5C */ sw     $t3, 0x10($sp)
/* 3E60 */ sw     $zero, 0x14($sp)
/* 3E64 */ lw     $t5, 0x0($t4)
/* 3E68 */ lw     $gp, 0x38($sp)
/* 3E6C */ or     $a0, $s1, $zero
/* 3E70 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 3E74 */ addiu  $a1, $zero, 0x532
/* 3E78 */ or     $a2, $s2, $zero
/* 3E7C */ jalr   $t9
/* 3E80 */ addiu  $a3, $zero, 0x2
/* 3E84 */ b      .L3F24
/* 3E88 */ lw     $gp, 0x38($sp)
.L3E8C:
/* 3E8C */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 3E90 */ sw     $zero, 0x10($sp)
/* 3E94 */ sw     $zero, 0x14($sp)
/* 3E98 */ lw     $t6, 0x0($t6)
/* 3E9C */ sw     $zero, 0x18($sp)
/* 3EA0 */ or     $a0, $s1, $zero
/* 3EA4 */ lw     $t7, 0x0($t6)
/* 3EA8 */ addiu  $a1, $zero, 0x95B
/* 3EAC */ addiu  $a2, $zero, 0x7F
/* 3EB0 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 3EB4 */ or     $a3, $zero, $zero
/* 3EB8 */ jalr   $t9
/* 3EBC */ nop
/* 3EC0 */ addiu  $v0, $zero, 0x14
/* 3EC4 */ lw     $gp, 0x38($sp)
/* 3EC8 */ beqz   $v0, .L3F20
/* 3ECC */ addiu  $s0, $zero, 0x13
/* 3ED0 */ lw     $s3, GOT_gDLL_partfx($gp)
/* 3ED4 */ addiu  $s2, $sp, 0x48
.L3ED8:
/* 3ED8 */ lw     $t0, 0x0($s3)
/* 3EDC */ addiu  $t8, $zero, -0x1
/* 3EE0 */ sw     $t8, 0x10($sp)
/* 3EE4 */ sw     $zero, 0x14($sp)
/* 3EE8 */ lw     $t1, 0x0($t0)
/* 3EEC */ or     $a0, $s1, $zero
/* 3EF0 */ addiu  $a1, $zero, 0x533
/* 3EF4 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 3EF8 */ or     $a2, $s2, $zero
/* 3EFC */ addiu  $a3, $zero, 0x2
/* 3F00 */ jalr   $t9
/* 3F04 */ nop
/* 3F08 */ or     $v0, $s0, $zero
/* 3F0C */ addiu  $s0, $s0, -0x1
/* 3F10 */ andi   $t2, $s0, 0xFF
/* 3F14 */ or     $s0, $t2, $zero
/* 3F18 */ bnez   $v0, .L3ED8
/* 3F1C */ lw     $gp, 0x38($sp)
.L3F20:
/* 3F20 */ sw     $zero, 0x14($s4)
.L3F24:
/* 3F24 */ lw     $ra, 0x3C($sp)
.L3F28:
/* 3F28 */ lw     $s0, 0x24($sp)
/* 3F2C */ lw     $s1, 0x28($sp)
/* 3F30 */ lw     $s2, 0x2C($sp)
/* 3F34 */ lw     $s3, 0x30($sp)
/* 3F38 */ lw     $s4, 0x34($sp)
/* 3F3C */ jr     $ra
/* 3F40 */ addiu  $sp, $sp, 0x60

# frees the effect DLL and the four flame objects
glabel Kyte_endFlame
/* 3F44 */ lui    $gp, 0x0
/* 3F48 */ ori    $gp, $gp, 0x0
/* 3F4C */ nop
/* 3F50 */ addiu  $sp, $sp, -0x28
/* 3F54 */ sw     $s2, 0x1C($sp)
/* 3F58 */ or     $s2, $a1, $zero
/* 3F5C */ sw     $ra, 0x24($sp)
/* 3F60 */ sw     $gp, 0x20($sp)
/* 3F64 */ sw     $s1, 0x18($sp)
/* 3F68 */ sw     $s0, 0x14($sp)
/* 3F6C */ sw     $a0, 0x28($sp)
/* 3F70 */ lw     $t6, 0x14($s2)
/* 3F74 */ addiu  $at, $zero, 0x1
/* 3F78 */ addiu  $t7, $zero, 0x2
/* 3F7C */ bnel   $t6, $at, .L3FE0
/* 3F80 */ lw     $ra, 0x24($sp)
/* 3F84 */ sw     $t7, 0x14($s2)
/* 3F88 */ lw     $t9, GOT_dllFree($gp)
/* 3F8C */ lw     $a0, 0x0($s2)
/* 3F90 */ jalr   $t9
/* 3F94 */ nop
/* 3F98 */ lw     $gp, 0x20($sp)
/* 3F9C */ lw     $a0, 0x10($s2)
/* 3FA0 */ lw     $t9, GOT_objFreeObject($gp)
/* 3FA4 */ jalr   $t9
/* 3FA8 */ nop
/* 3FAC */ or     $s1, $s2, $zero
/* 3FB0 */ lw     $gp, 0x20($sp)
/* 3FB4 */ addiu  $s2, $zero, 0xC
/* 3FB8 */ or     $s0, $zero, $zero
.L3FBC:
/* 3FBC */ lw     $t9, GOT_objFreeObject($gp)
/* 3FC0 */ lw     $a0, 0x4($s1)
/* 3FC4 */ jalr   $t9
/* 3FC8 */ nop
/* 3FCC */ addiu  $s0, $s0, 0x4
/* 3FD0 */ lw     $gp, 0x20($sp)
/* 3FD4 */ bne    $s0, $s2, .L3FBC
/* 3FD8 */ addiu  $s1, $s1, 0x4
/* 3FDC */ lw     $ra, 0x24($sp)
.L3FE0:
/* 3FE0 */ lw     $s0, 0x14($sp)
/* 3FE4 */ lw     $s1, 0x18($sp)
/* 3FE8 */ lw     $s2, 0x1C($sp)
/* 3FEC */ jr     $ra
/* 3FF0 */ addiu  $sp, $sp, 0x28

# notes the command that is carried out and its target group, sets the active flag
glabel Kyte_setCommand
/* 3FF4 */ sw     $a2, 0x8($sp)
/* 3FF8 */ sll    $t6, $a2, 16
/* 3FFC */ sra    $a2, $t6, 16
/* 4000 */ lbu    $t8, 0x8($a0)
/* 4004 */ sw     $a1, 0x4($a0)
/* 4008 */ sh     $a2, 0x0($a0)
/* 400C */ andi   $t9, $t8, 0xFF7F
/* 4010 */ ori    $t0, $t9, 0x80
/* 4014 */ sb     $t0, 0x8($a0)
/* 4018 */ jr     $ra
/* 401C */ nop

# clears the active flag if the group is the one of the command
glabel Kyte_clearCommand
/* 4020 */ lw     $t6, 0x4($a0)
/* 4024 */ bne    $a1, $t6, .L4038
/* 4028 */ nop
/* 402C */ lbu    $t7, 0x8($a0)
/* 4030 */ andi   $t8, $t7, 0xFF7F
/* 4034 */ sb     $t8, 0x8($a0)
.L4038:
/* 4038 */ jr     $ra
/* 403C */ nop

# gives the active command, prints " COMMAND ACTIVE "
# export 26
glabel Kyte_getCommand
/* 4040 */ lui    $gp, 0x0
/* 4044 */ ori    $gp, $gp, 0x0
/* 4048 */ nop
/* 404C */ addiu  $sp, $sp, -0x28
/* 4050 */ sw     $ra, 0x1C($sp)
/* 4054 */ sw     $gp, 0x18($sp)
/* 4058 */ lw     $v0, 0xB8($a0)
/* 405C */ lw     $t6, 0x1E0($v0)
/* 4060 */ srl    $t7, $t6, 31
/* 4064 */ beql   $t7, $zero, .L40AC
/* 4068 */ or     $v0, $zero, $zero
/* 406C */ lw     $t9, GOT_diPrintf($gp)
/* 4070 */ lw     $a0, GOT_ro($gp)
/* 4074 */ sw     $v0, 0x24($sp)
/* 4078 */ sw     $a1, 0x2C($sp)
/* 407C */ jalr   $t9
/* 4080 */ addiu  $a0, $a0, %lo(ro_4A4)
/* 4084 */ lw     $a1, 0x2C($sp)
/* 4088 */ lw     $gp, 0x18($sp)
/* 408C */ lw     $v0, 0x24($sp)
/* 4090 */ beqz   $a1, .L40A0
/* 4094 */ nop
/* 4098 */ lh     $t8, 0x1D8($v0)
/* 409C */ sw     $t8, 0x0($a1)
.L40A0:
/* 40A0 */ b      .L40AC
/* 40A4 */ addiu  $v0, $zero, 0x1
/* 40A8 */ or     $v0, $zero, $zero
.L40AC:
/* 40AC */ lw     $ra, 0x1C($sp)
/* 40B0 */ addiu  $sp, $sp, 0x28
/* 40B4 */ jr     $ra
/* 40B8 */ nop

# looks up the game bit of command n in a table and tests it
glabel Kyte_isCommandUnlocked
/* 40BC */ lui    $gp, 0x0
/* 40C0 */ ori    $gp, $gp, 0x0
/* 40C4 */ nop
/* 40C8 */ addiu  $sp, $sp, -0x20
/* 40CC */ sw     $a0, 0x20($sp)
/* 40D0 */ andi   $t6, $a0, 0xFF
/* 40D4 */ or     $a0, $t6, $zero
/* 40D8 */ sw     $ra, 0x1C($sp)
/* 40DC */ sw     $gp, 0x18($sp)
/* 40E0 */ lw     $t8, GOT_data($gp)
/* 40E4 */ sll    $t7, $a0, 1
/* 40E8 */ addiu  $t8, $t8, %lo(data_148)
/* 40EC */ addu   $t9, $t7, $t8
/* 40F0 */ lh     $a1, 0x0($t9)
/* 40F4 */ addiu  $v0, $a1, 0x1
/* 40F8 */ sltiu  $v0, $v0, 0x1
/* 40FC */ bnel   $v0, $zero, .L4124
/* 4100 */ lw     $ra, 0x1C($sp)
/* 4104 */ lw     $t9, GOT_bitTableGet($gp)
/* 4108 */ or     $a0, $a1, $zero
/* 410C */ jalr   $t9
/* 4110 */ nop
/* 4114 */ sltu   $t0, $zero, $v0
/* 4118 */ or     $v0, $t0, $zero
/* 411C */ lw     $gp, 0x18($sp)
/* 4120 */ lw     $ra, 0x1C($sp)
.L4124:
/* 4124 */ addiu  $sp, $sp, 0x20
/* 4128 */ jr     $ra
/* 412C */ nop

dll_rodata
ro_0:
    .asciz "kyte has enterd an invalid state\n"
    .balign 4
    .asciz " In Seq "
    .balign 4
    .asciz " Enable Dis %i "
    .balign 4
    .asciz " cleaning Up Kyte "
    .balign 4
    .asciz "sideCommandEnable error, command number too high\n"
    .balign 4
    .asciz " Removing Distract "
    .balign 4
    .asciz "kyte startup warning, flight group is zero\n"
    .balign 4
    .asciz "\nInitialising On Flight Group %i \n "
    .balign 4
    .asciz "\n Starting On Flight Group %i \n "
    .balign 4
    .asciz " Kyte Start on anon valid node "
    .balign 4
    .asciz "error in setting up the curve network\n"
    .balign 4
    .asciz "curve %d, flightGroup %d, dir %d\n"
    .balign 4
    .asciz "1.) Same as last frame\n"
    .balign 4
    .asciz "2.) psuedonode\n"
    .balign 4
    .asciz "3.) After psuedonode\n"
    .balign 4
    .asciz "4.) Staying on the flight group %i \n"
    .balign 4
    .asciz "setting the flight group to %d\n"
    .balign 4
    .asciz "5.) Used route finding\n"
    .balign 4
    .asciz "6.) Next node of standard type (flightGroup %d)\n"
    .balign 4
    .asciz "7.) Staying on flight Group (even though invalid)\n"
    .balign 4
    .asciz "8.) Just taking any old curve\n"
    .balign 4
    .asciz "kyte error!, unable to find next curve node from %d!\n"
    .balign 4
    .asciz "Extract route failed.\n"
    .balign 4
    .asciz "Route finding, start %d finish %d\n"
    .balign 4
    .asciz "routeFindNode error: couldn't find route between %d %d, return val %d\n"
    .balign 4
    .asciz "Node exists in curve network, that isn't Kyte AI, from curvenode %d\n"
    .balign 4
    .asciz " Found Perch "
    .balign 4
    .asciz " Found Perch "
    .balign 4
    .asciz " Perching %f "
    .balign 4
    .asciz "vel %f  dir %f "
    .balign 4
    .asciz "\n\n CURVES MOVE | CURVES MOVE \n\n"
    .balign 4
    .asciz " Trams "
    .balign 4
    .asciz "Performing Kyte action "
    .balign 4
    .asciz "Performing Kyte action "
    .balign 4
    .asciz "     PERCH ::: READ KYTTE PERCH COMMAND \n\n"
    .balign 4
    .asciz " \n\n Timer Reset \n"
    .balign 4
    .asciz " LocK Activated "
    .balign 4
    .asciz "clearing up\n"
    .balign 4
ro_4A4:
    .asciz " COMMAND ACTIVE "
    .balign 4
jtbl_4B8:
    .gpword .L228
    .gpword .L324
    .gpword .L274
    .gpword .L324
    .gpword .L324
    .gpword .L324
ro_4D0:
    .word 0x461C4000  # 10000f
ro_4D4:
    .word 0x5368D4A5  # 1e+12f
ro_4D8:
    .word 0x7F7FFFFF  # 3.40282e+38f
ro_4DC:
    .word 0x3F7D70A4  # 0.99f
ro_4E0:
    .word 0x3ECCCCCD  # 0.4f
ro_4E4:
    .word 0x38D1B717  # 0.0001f
ro_4E8:
    .word 0x3C23D70A  # 0.01f
ro_4EC:
    .word 0x3A03126F  # 0.0005f
ro_4F0:
    .word 0x3CF5C28F  # 0.03f
ro_4F4:
    .word 0x3C23D70A  # 0.01f
ro_4F8:
    .word 0x447FC000  # 1023f
ro_4FC:
    .word 0x3C23D70A  # 0.01f
ro_500:
    .word 0x3A03126F  # 0.0005f
ro_504:
    .word 0x3BA3D70A  # 0.005f
ro_508:
    .word 0x3CA3D70A  # 0.02f
ro_50C:
    .word 0x3851B717  # 5e-05f
ro_510:
    .word 0x3BA3D70A  # 0.005f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x0000000D
    .word 0x00000005
    .word 0xFFFFFFFF
    .word 0x0000000B
    .word 0x0000030A
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
data_28:
    .word 0x00000006
    .word 0x00000013
    .word 0x00000012
    .word 0x00000015
    .word 0xFFFFFFFF
    .word 0x00000016
    .word 0x00000018
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
data_54:
    .word 0x00000000
    .word 0x00000009
    .word 0x00000008
    .word 0x00000004
    .word 0x00000002
    .word 0xFFFFFFFF
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x3F800000  # 1f
    .word 0x00000000
    .word 0x00000009
    .word 0x00000008
    .word 0x00000004
    .word 0x00000002
    .word 0xFFFFFFFF
data_94:
    .word 0x3FC00000  # 1.5f
    .word 0x40200000  # 2.5f
    .word 0x41A00000  # 20f
    .word 0x3E19999A  # 0.15f
data_A4:
    .word data_0
    .word 0x00000002
    .word 0x3EDC28F6  # 0.43f
    .word 0x3F99999A  # 1.2f
    .word 0x40000000  # 2f
    .word 0x3E4CCCCD  # 0.2f
data_BC:
    .word data_28
    .word 0x00000003
    .word 0x3DCCCCCD  # 0.1f
    .word 0x3ECCCCCD  # 0.4f
    .word 0x3EF0A3D7  # 0.47f
    .word 0x3E4CCCCD  # 0.2f
data_D4:
    .word data_54
    .word 0x00000003
    .word 0x00000002
    .word 0x00000000
    .word 0x00000001
data_E8:
    .word 0x00000004
data_EC:
    .word 0x00000008
    .word 0x00000002
    .word 0x00000004
    .word 0x0000C254
    .word 0x00000292
    .word 0x0000D144
    .word 0x004148C4
    .word 0x00404282
    .word 0x0020C444
    .word 0x08208482
    .word 0x00000004
    .word 0x00000002
    .word 0x00094248
    .word 0x00024248
    .word 0x00044248
    .word 0x00814008
    .word 0x00104048
    .word 0x0000D148
    .word 0x0000C148
    .word 0x0000C144
    .word 0x0400C148
    .word 0x08208444
    .word 0x18200482
data_148:
    .word 0xFFFFFFFF
    .word 0x08BBFFFF
    .word 0xFFFFFFFF
data_154:
    .word 0x00000000
    .word 0x00000002
data_15C:
    .word 0x00000000
    .word 0x00000000
    .word 0x3F800000  # 1f
data_168:
    .word 0xFFFFFFFF
data_16C:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_19C:
    .word 0x00000000
    .word 0x00000030
    .word 0x00000004
    .word 0x00000032
data_1AC:
    .word 0x00000015
    .word 0x00000009
    .word 0x00000008
    .word 0x00000016
data_1BC:
    .word 0x00000000

dll_bss
bss_0: .space 0x10
