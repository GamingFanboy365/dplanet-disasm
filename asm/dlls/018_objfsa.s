# DLL 18 (id 0x12): objfsa (finite state machine library used by the player and the enemies)
# text 0x2230, rodata 0x30, data 0x10, bss 0x20
.include "dll.inc"

dll_header 23, 1, 1
dll_ctor   objfsa_ctor
dll_dtor   objfsa_dtor
dll_export objfsaInit  # 0
dll_export objfsaUpdate  # 1
dll_export objfsaRerun  # 2
dll_export objfsaSetSnapPoint  # 3
dll_export objfsaSetState  # 4
dll_export objfsaStickToPoint  # 5
dll_export objfsaStickToPointRange  # 6
dll_export objfsaAnimate  # 7
dll_export objfsaTurnByStick  # 8
dll_export objfsaMoveToTarget  # 9
dll_export objfsaTurnToTarget  # 10
dll_export objfsaTurnToEnemy  # 11
dll_export objfsaEventSound  # 12
dll_export objfsaEventSoundEx  # 13
dll_export objfsaFindCurve  # 14
dll_export objfsaFollowCurve  # 15
dll_export objfsaStickToSpeed  # 16
dll_export objfsaClearSpeed  # 17
dll_export objfsaSetWalkAnims  # 18
dll_export objfsaWalkAnim  # 19
dll_export objfsaPlayModgfx  # 20
dll_export objfsaPlayPartfx  # 21
dll_export objfsaEmptyExport22  # 22
dll_header_end

dll_got
got_import sqrtf, 0x10
got_import gDLL_objcollide, 0x14
got_import objSendMessage, 0x18
got_import sinCosF_A, 0x1C
got_import sinCosF_B, 0x20
got_import D_8008C958, 0x24
got_import objAdvanceAnim, 0x28
got_import objHandleAnimEvents, 0x2C
got_import arctan2f, 0x30
got_import gDLL_amsfx, 0x34
got_import gDLL_curves, 0x38
got_func   objfsaStickToPoint, 0x3C
got_func   objfsaEmptyExport22, 0x40
got_import objSetAnim, 0x44
got_import objCalcAnimSpeed, 0x48
got_import objSetBlendAnim, 0x4C
got_import dllLoad, 0x50
got_import dllFree, 0x54
got_import gDLL_partfx, 0x58
got_import mtxfFromTransform, 0x5C
got_import mtxfTransformPoint, 0x60
got_import objMove, 0x64
dll_gp_relocs
    .word objfsaInit
    .word objfsaUpdate
    .word objfsaRerun
    .word objfsaSetSnapPoint
    .word objfsaSetState
    .word objfsaRunMoveStates
    .word objfsaRunLogicStates
    .word objfsaAnimate
    .word objfsaTurnByStick
    .word objfsaMoveToTarget
    .word objfsaTurnToTarget
    .word objfsaTurnToEnemy
    .word objfsaEventSound
    .word objfsaEventSoundEx
    .word objfsaFindCurve
    .word objfsaFollowCurve
    .word objfsaStickToSpeed
    .word objfsaClearSpeed
    .word objfsaSetWalkAnims
    .word objfsaWalkAnim
    .word objfsaPlayModgfx
    .word objfsaPlayPartfx
    .word objfsaReadStick
    .word objfsaMove
    .word objfsaMakeAxes
    .word objfsaStickToPoint
    .word objfsaStickToPointRange
dll_data_relocs
dll_got_end

dll_text

glabel objfsa_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel objfsa_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# Clears the state record and sets the number of states.
# export 0
glabel objfsaInit
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a0, 0x0($sp)
/* 0028 */ or     $v0, $zero, $zero
/* 002C */ sb     $zero, 0x0($a1)
/* 0030 */ or     $v1, $a1, $zero
/* 0034 */ addiu  $a0, $zero, 0x34C
.L38:
/* 0038 */ addiu  $v0, $v0, 0x4
/* 003C */ sb     $zero, 0x0($v1)
/* 0040 */ sb     $zero, 0x1($v1)
/* 0044 */ sb     $zero, 0x2($v1)
/* 0048 */ sb     $zero, 0x3($v1)
/* 004C */ bne    $v0, $a0, .L38
/* 0050 */ addiu  $v1, $v1, 0x4
/* 0054 */ lui    $at, 0x4120
/* 0058 */ mtc1   $at, $f4
/* 005C */ addiu  $v0, $zero, 0x1
/* 0060 */ addiu  $v1, $zero, -0x1
/* 0064 */ sh     $a2, 0x264($a1)
/* 0068 */ sh     $a3, 0x266($a1)
/* 006C */ sh     $zero, 0x268($a1)
/* 0070 */ sh     $zero, 0x26C($a1)
/* 0074 */ sb     $v0, 0x272($a1)
/* 0078 */ sb     $v0, 0x273($a1)
/* 007C */ sw     $v1, 0x330($a1)
/* 0080 */ sw     $v1, 0x334($a1)
/* 0084 */ swc1   $f4, 0x2B0($a1)
/* 0088 */ jr     $ra
/* 008C */ nop

# Per frame: pad, both state machines, movement and collision.
# export 1
glabel objfsaUpdate
/* 0090 */ lui    $gp, 0x0
/* 0094 */ ori    $gp, $gp, 0x0
/* 0098 */ nop
/* 009C */ addiu  $sp, $sp, -0x50
/* 00A0 */ sw     $s1, 0x1C($sp)
/* 00A4 */ sw     $s0, 0x18($sp)
/* 00A8 */ or     $s0, $a1, $zero
/* 00AC */ or     $s1, $a0, $zero
/* 00B0 */ sw     $ra, 0x24($sp)
/* 00B4 */ sw     $gp, 0x20($sp)
/* 00B8 */ sw     $a2, 0x58($sp)
/* 00BC */ sw     $a3, 0x5C($sp)
/* 00C0 */ lw     $at, GOT_bss($gp)
/* 00C4 */ sb     $zero, %lo(bss_2)($at)
/* 00C8 */ lb     $t6, 0x341($s0)
/* 00CC */ sb     $t6, 0x2F($sp)
/* 00D0 */ lw     $v0, 0x2C8($s0)
/* 00D4 */ beql   $v0, $zero, .L11C
/* 00D8 */ mtc1   $zero, $f8
/* 00DC */ lwc1   $f4, 0xC($v0)
/* 00E0 */ lwc1   $f6, 0xC($s1)
/* 00E4 */ lwc1   $f8, 0x14($v0)
/* 00E8 */ lwc1   $f10, 0x14($s1)
/* 00EC */ sub.s  $f0, $f4, $f6
/* 00F0 */ lw     $t9, GOT_sqrtf($gp)
/* 00F4 */ sub.s  $f2, $f8, $f10
/* 00F8 */ mul.s  $f4, $f0, $f0
/* 00FC */ nop
/* 0100 */ mul.s  $f6, $f2, $f2
/* 0104 */ jalr   $t9
/* 0108 */ add.s  $f12, $f4, $f6
/* 010C */ lw     $gp, 0x20($sp)
/* 0110 */ b      .L124
/* 0114 */ swc1   $f0, 0x2B8($s0)
/* 0118 */ mtc1   $zero, $f8
.L11C:
/* 011C */ nop
/* 0120 */ swc1   $f8, 0x2B8($s0)
.L124:
/* 0124 */ lw     $t7, 0x0($s0)
/* 0128 */ lw     $v0, 0xC0($s1)
/* 012C */ andi   $t8, $t7, 0x8000
/* 0130 */ beql   $t8, $zero, .L1B4
/* 0134 */ lw     $t4, 0x0($s0)
/* 0138 */ bnez   $v0, .L1B0
/* 013C */ or     $a0, $s1, $zero
/* 0140 */ lw     $t9, GOT_text($gp)
/* 0144 */ or     $a1, $s0, $zero
/* 0148 */ lw     $a2, 0x58($sp)
/* 014C */ addiu  $t9, $t9, %lo(objfsaRunLogicStates)
/* 0150 */ jalr   $t9
/* 0154 */ lw     $a3, 0x64($sp)
/* 0158 */ lh     $t9, 0x322($s0)
/* 015C */ lwc1   $f6, 0x58($sp)
/* 0160 */ lw     $gp, 0x20($sp)
/* 0164 */ mtc1   $t9, $f10
/* 0168 */ addiu  $t3, $zero, 0x2710
/* 016C */ lw     $at, GOT_ro($gp)
/* 0170 */ cvt.s.w $f4, $f10
/* 0174 */ add.s  $f8, $f4, $f6
/* 0178 */ trunc.w.s $f10, $f8
/* 017C */ mfc1   $t1, $f10
/* 0180 */ nop
/* 0184 */ sh     $t1, 0x322($s0)
/* 0188 */ lh     $t2, 0x322($s0)
/* 018C */ lwc1   $f4, %lo(ro_0)($at)
/* 0190 */ mtc1   $t2, $f6
/* 0194 */ nop
/* 0198 */ cvt.s.w $f8, $f6
/* 019C */ c.lt.s $f4, $f8
/* 01A0 */ nop
/* 01A4 */ bc1fl  .L1B4
/* 01A8 */ lw     $t4, 0x0($s0)
/* 01AC */ sh     $t3, 0x322($s0)
.L1B0:
/* 01B0 */ lw     $t4, 0x0($s0)
.L1B4:
/* 01B4 */ lw     $t6, 0x274($s0)
/* 01B8 */ ori    $t5, $t4, 0x8000
/* 01BC */ beqz   $t6, .L1E0
/* 01C0 */ sw     $t5, 0x0($s0)
/* 01C4 */ lw     $t9, GOT_text($gp)
/* 01C8 */ or     $a0, $s1, $zero
/* 01CC */ or     $a1, $s0, $zero
/* 01D0 */ addiu  $t9, $t9, %lo(objfsaMakeAxes)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x20($sp)
.L1E0:
/* 01E0 */ lw     $t9, GOT_text($gp)
/* 01E4 */ or     $a0, $s1, $zero
/* 01E8 */ or     $a1, $s0, $zero
/* 01EC */ addiu  $t9, $t9, %lo(objfsaReadStick)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $t7, 0x0($s0)
/* 01FC */ lw     $gp, 0x20($sp)
/* 0200 */ lui    $at, 0xFFDF
/* 0204 */ ori    $at, $at, 0xFFFF
/* 0208 */ and    $t8, $t7, $at
/* 020C */ lw     $at, GOT_bss($gp)
/* 0210 */ sw     $t8, 0x0($s0)
/* 0214 */ sb     $zero, 0x341($s0)
/* 0218 */ sb     $zero, %lo(bss_1C)($at)
/* 021C */ lw     $t9, 0x0($s0)
/* 0220 */ lui    $at, 0xFFF7
/* 0224 */ ori    $at, $at, 0xFFFF
/* 0228 */ and    $t0, $t9, $at
/* 022C */ lw     $t9, GOT_text($gp)
/* 0230 */ lw     $at, GOT_bss($gp)
/* 0234 */ sw     $t0, 0x0($s0)
/* 0238 */ sb     $zero, 0x340($s0)
/* 023C */ addiu  $t9, $t9, %lo(objfsaRunMoveStates)
/* 0240 */ lw     $a3, 0x60($sp)
/* 0244 */ lw     $a2, 0x58($sp)
/* 0248 */ or     $a0, $s1, $zero
/* 024C */ or     $a1, $s0, $zero
/* 0250 */ jalr   $t9
/* 0254 */ sb     $zero, %lo(bss_1)($at)
/* 0258 */ lh     $t1, 0x32C($s0)
/* 025C */ lwc1   $f4, 0x58($sp)
/* 0260 */ lw     $gp, 0x20($sp)
/* 0264 */ mtc1   $t1, $f10
/* 0268 */ addiu  $t5, $zero, 0x2710
/* 026C */ lw     $at, GOT_ro($gp)
/* 0270 */ cvt.s.w $f6, $f10
/* 0274 */ add.s  $f8, $f6, $f4
/* 0278 */ trunc.w.s $f10, $f8
/* 027C */ mfc1   $t3, $f10
/* 0280 */ nop
/* 0284 */ sh     $t3, 0x32C($s0)
/* 0288 */ lh     $t4, 0x32C($s0)
/* 028C */ lwc1   $f6, %lo(ro_4)($at)
/* 0290 */ mtc1   $t4, $f4
/* 0294 */ nop
/* 0298 */ cvt.s.w $f8, $f4
/* 029C */ c.lt.s $f6, $f8
/* 02A0 */ nop
/* 02A4 */ bc1fl  .L2B4
/* 02A8 */ lwc1   $f10, 0xC($s1)
/* 02AC */ sh     $t5, 0x32C($s0)
/* 02B0 */ lwc1   $f10, 0xC($s1)
.L2B4:
/* 02B4 */ lw     $at, GOT_bss($gp)
/* 02B8 */ swc1   $f10, %lo(bss_8)($at)
/* 02BC */ lwc1   $f4, 0x14($s1)
/* 02C0 */ lw     $at, GOT_bss($gp)
/* 02C4 */ swc1   $f4, %lo(bss_C)($at)
/* 02C8 */ lw     $t6, 0x0($s0)
/* 02CC */ sll    $t7, $t6, 7
/* 02D0 */ bltz   $t7, .L2F4
/* 02D4 */ nop
/* 02D8 */ lw     $t9, GOT_text($gp)
/* 02DC */ or     $a0, $s1, $zero
/* 02E0 */ or     $a1, $s0, $zero
/* 02E4 */ addiu  $t9, $t9, %lo(objfsaMove)
/* 02E8 */ jalr   $t9
/* 02EC */ lw     $a2, 0x58($sp)
/* 02F0 */ lw     $gp, 0x20($sp)
.L2F4:
/* 02F4 */ lw     $v0, GOT_data($gp)
/* 02F8 */ lw     $v0, %lo(data_0)($v0)
/* 02FC */ beqz   $v0, .L44C
/* 0300 */ nop
/* 0304 */ lw     $at, GOT_bss($gp)
/* 0308 */ lwc1   $f6, 0xC($v0)
/* 030C */ lwc1   $f10, 0x14($v0)
/* 0310 */ lwc1   $f8, %lo(bss_8)($at)
/* 0314 */ lw     $at, GOT_bss($gp)
/* 0318 */ lw     $t9, GOT_sqrtf($gp)
/* 031C */ sub.s  $f14, $f6, $f8
/* 0320 */ lwc1   $f4, %lo(bss_C)($at)
/* 0324 */ sw     $v0, 0x34($sp)
/* 0328 */ sub.s  $f16, $f10, $f4
/* 032C */ mul.s  $f6, $f14, $f14
/* 0330 */ swc1   $f14, 0x3C($sp)
/* 0334 */ mul.s  $f8, $f16, $f16
/* 0338 */ swc1   $f16, 0x38($sp)
/* 033C */ jalr   $t9
/* 0340 */ add.s  $f12, $f6, $f8
/* 0344 */ lui    $at, 0x4120
/* 0348 */ mtc1   $at, $f10
/* 034C */ lw     $gp, 0x20($sp)
/* 0350 */ lw     $v0, 0x34($sp)
/* 0354 */ c.lt.s $f0, $f10
/* 0358 */ lwc1   $f14, 0x3C($sp)
/* 035C */ lwc1   $f16, 0x38($sp)
/* 0360 */ mov.s  $f18, $f0
/* 0364 */ bc1f   .L44C
/* 0368 */ nop
/* 036C */ lw     $at, GOT_bss($gp)
/* 0370 */ lwc1   $f4, 0xC($s1)
/* 0374 */ lwc1   $f8, 0x14($s1)
/* 0378 */ lwc1   $f6, %lo(bss_8)($at)
/* 037C */ lw     $at, GOT_bss($gp)
/* 0380 */ lw     $t9, GOT_sqrtf($gp)
/* 0384 */ sub.s  $f0, $f4, $f6
/* 0388 */ lwc1   $f10, %lo(bss_C)($at)
/* 038C */ swc1   $f18, 0x40($sp)
/* 0390 */ swc1   $f16, 0x38($sp)
/* 0394 */ sub.s  $f2, $f8, $f10
/* 0398 */ mul.s  $f4, $f0, $f0
/* 039C */ swc1   $f14, 0x3C($sp)
/* 03A0 */ sw     $v0, 0x34($sp)
/* 03A4 */ mul.s  $f6, $f2, $f2
/* 03A8 */ jalr   $t9
/* 03AC */ add.s  $f12, $f4, $f6
/* 03B0 */ lw     $gp, 0x20($sp)
/* 03B4 */ lw     $v0, 0x34($sp)
/* 03B8 */ lwc1   $f14, 0x3C($sp)
/* 03BC */ lw     $at, GOT_ro($gp)
/* 03C0 */ lwc1   $f16, 0x38($sp)
/* 03C4 */ lwc1   $f18, 0x40($sp)
/* 03C8 */ lwc1   $f12, %lo(ro_8)($at)
/* 03CC */ lui    $at, 0x3F80
/* 03D0 */ mtc1   $at, $f8
/* 03D4 */ c.lt.s $f0, $f12
/* 03D8 */ mov.s  $f2, $f0
/* 03DC */ bc1fl  .L3EC
/* 03E0 */ c.lt.s $f18, $f8
/* 03E4 */ mov.s  $f2, $f12
/* 03E8 */ c.lt.s $f18, $f8
.L3EC:
/* 03EC */ nop
/* 03F0 */ bc1fl  .L410
/* 03F4 */ c.lt.s $f18, $f2
/* 03F8 */ lwc1   $f10, 0xC($v0)
/* 03FC */ swc1   $f10, 0xC($s1)
/* 0400 */ lwc1   $f4, 0x14($v0)
/* 0404 */ b      .L44C
/* 0408 */ swc1   $f4, 0x14($s1)
/* 040C */ c.lt.s $f18, $f2
.L410:
/* 0410 */ div.s  $f14, $f14, $f18
/* 0414 */ bc1fl  .L424
/* 0418 */ div.s  $f16, $f16, $f18
/* 041C */ mov.s  $f2, $f18
/* 0420 */ div.s  $f16, $f16, $f18
.L424:
/* 0424 */ lw     $at, GOT_bss($gp)
/* 0428 */ mul.s  $f6, $f14, $f2
/* 042C */ lwc1   $f8, %lo(bss_8)($at)
/* 0430 */ lw     $at, GOT_bss($gp)
/* 0434 */ add.s  $f10, $f6, $f8
/* 0438 */ mul.s  $f4, $f16, $f2
/* 043C */ swc1   $f10, 0xC($s1)
/* 0440 */ lwc1   $f6, %lo(bss_C)($at)
/* 0444 */ add.s  $f8, $f4, $f6
/* 0448 */ swc1   $f8, 0x14($s1)
.L44C:
/* 044C */ lw     $at, GOT_data($gp)
/* 0450 */ sw     $zero, %lo(data_0)($at)
/* 0454 */ lw     $v1, 0x0($s0)
/* 0458 */ lui    $at, 0x40
/* 045C */ sll    $t8, $v1, 7
/* 0460 */ bltzl  $t8, .L59C
/* 0464 */ lw     $a0, 0x2C8($s0)
/* 0468 */ and    $t9, $v1, $at
/* 046C */ bnel   $t9, $zero, .L59C
/* 0470 */ lw     $a0, 0x2C8($s0)
/* 0474 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 0478 */ addiu  $a1, $s0, 0x4
/* 047C */ sw     $a1, 0x28($sp)
/* 0480 */ lw     $t0, 0x0($t0)
/* 0484 */ or     $a0, $s1, $zero
/* 0488 */ lw     $a2, 0x58($sp)
/* 048C */ lw     $t1, 0x0($t0)
/* 0490 */ lw     $t9, 0x10($t1)  # gDLL_objcollide[3]
/* 0494 */ jalr   $t9
/* 0498 */ nop
/* 049C */ lw     $gp, 0x20($sp)
/* 04A0 */ or     $a0, $s1, $zero
/* 04A4 */ lw     $a1, 0x28($sp)
/* 04A8 */ lw     $t2, GOT_gDLL_objcollide($gp)
/* 04AC */ lw     $t2, 0x0($t2)
/* 04B0 */ lw     $t3, 0x0($t2)
/* 04B4 */ lw     $t9, 0x14($t3)  # gDLL_objcollide[4]
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x20($sp)
/* 04C4 */ or     $a0, $s1, $zero
/* 04C8 */ lw     $a1, 0x28($sp)
/* 04CC */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 04D0 */ lw     $a2, 0x5C($sp)
/* 04D4 */ lw     $t4, 0x0($t4)
/* 04D8 */ lw     $t5, 0x0($t4)
/* 04DC */ lw     $t9, 0x18($t5)  # gDLL_objcollide[5]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lb     $t6, 0x260($s0)
/* 04EC */ lw     $gp, 0x20($sp)
/* 04F0 */ andi   $t7, $t6, 0x10
/* 04F4 */ beql   $t7, $zero, .L514
/* 04F8 */ lw     $t1, 0x0($s0)
/* 04FC */ lw     $t8, 0x0($s0)
/* 0500 */ lui    $at, 0x4
/* 0504 */ or     $t0, $t8, $at
/* 0508 */ b      .L524
/* 050C */ sw     $t0, 0x0($s0)
/* 0510 */ lw     $t1, 0x0($s0)
.L514:
/* 0514 */ lui    $at, 0xFFFB
/* 0518 */ ori    $at, $at, 0xFFFF
/* 051C */ and    $t2, $t1, $at
/* 0520 */ sw     $t2, 0x0($s0)
.L524:
/* 0524 */ lw     $v1, 0x0($s0)
/* 0528 */ lui    $at, 0xFF7F
/* 052C */ ori    $at, $at, 0xFFFF
/* 0530 */ sll    $t3, $v1, 8
/* 0534 */ bgezl  $t3, .L59C
/* 0538 */ lw     $a0, 0x2C8($s0)
/* 053C */ lb     $t4, 0x260($s0)
/* 0540 */ andi   $t5, $t4, 0x2
/* 0544 */ bnel   $t5, $zero, .L55C
/* 0548 */ lw     $v0, 0x54($s1)
/* 054C */ lbu    $t9, 0x25E($s0)
/* 0550 */ beql   $t9, $zero, .L594
/* 0554 */ and    $t6, $v1, $at
/* 0558 */ lw     $v0, 0x54($s1)
.L55C:
/* 055C */ lwc1   $f10, 0xC($s1)
/* 0560 */ lwc1   $f8, 0x58($sp)
/* 0564 */ lwc1   $f4, 0x10($v0)
/* 0568 */ sub.s  $f6, $f10, $f4
/* 056C */ lwc1   $f4, 0x14($s1)
/* 0570 */ div.s  $f10, $f6, $f8
/* 0574 */ swc1   $f10, 0x24($s1)
/* 0578 */ lwc1   $f6, 0x18($v0)
/* 057C */ lwc1   $f10, 0x58($sp)
/* 0580 */ sub.s  $f8, $f4, $f6
/* 0584 */ div.s  $f4, $f8, $f10
/* 0588 */ swc1   $f4, 0x2C($s1)
/* 058C */ lw     $v1, 0x0($s0)
/* 0590 */ and    $t6, $v1, $at
.L594:
/* 0594 */ sw     $t6, 0x0($s0)
/* 0598 */ lw     $a0, 0x2C8($s0)
.L59C:
/* 059C */ lb     $t7, 0x2F($sp)
/* 05A0 */ beql   $a0, $zero, .L5D0
/* 05A4 */ lw     $ra, 0x24($sp)
/* 05A8 */ lb     $v0, 0x341($s0)
/* 05AC */ beql   $t7, $v0, .L5D0
/* 05B0 */ lw     $ra, 0x24($sp)
/* 05B4 */ lw     $t9, GOT_objSendMessage($gp)
/* 05B8 */ or     $a3, $v0, $zero
/* 05BC */ addiu  $a1, $zero, 0xB
/* 05C0 */ jalr   $t9
/* 05C4 */ or     $a2, $s1, $zero
/* 05C8 */ lw     $gp, 0x20($sp)
/* 05CC */ lw     $ra, 0x24($sp)
.L5D0:
/* 05D0 */ lw     $s0, 0x18($sp)
/* 05D4 */ lw     $s1, 0x1C($sp)
/* 05D8 */ jr     $ra
/* 05DC */ addiu  $sp, $sp, 0x50

# Runs the movement state a second time with the speed after collision.
# export 2
glabel objfsaRerun
/* 05E0 */ lui    $gp, 0x0
/* 05E4 */ ori    $gp, $gp, 0x0
/* 05E8 */ nop
/* 05EC */ addiu  $sp, $sp, -0x28
/* 05F0 */ sw     $s0, 0x14($sp)
/* 05F4 */ or     $s0, $a0, $zero
/* 05F8 */ sw     $ra, 0x1C($sp)
/* 05FC */ sw     $gp, 0x18($sp)
/* 0600 */ sw     $a2, 0x30($sp)
/* 0604 */ lb     $t6, 0x340($a1)
/* 0608 */ andi   $t7, $t6, 0x1
/* 060C */ beql   $t7, $zero, .L74C
/* 0610 */ lw     $ra, 0x1C($sp)
/* 0614 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0618 */ lh     $a0, 0x0($s0)
/* 061C */ sw     $a1, 0x2C($sp)
/* 0620 */ jalr   $t9
/* 0624 */ nop
/* 0628 */ lw     $gp, 0x18($sp)
/* 062C */ lh     $a0, 0x0($s0)
/* 0630 */ swc1   $f0, 0x24($sp)
/* 0634 */ lw     $t9, GOT_sinCosF_B($gp)
/* 0638 */ jalr   $t9
/* 063C */ nop
/* 0640 */ lw     $a1, 0x2C($sp)
/* 0644 */ lw     $gp, 0x18($sp)
/* 0648 */ lwc1   $f2, 0x24($sp)
/* 064C */ lb     $v0, 0x340($a1)
/* 0650 */ andi   $t8, $v0, 0x8
/* 0654 */ beql   $t8, $zero, .L68C
/* 0658 */ lwc1   $f6, 0x24($s0)
/* 065C */ lwc1   $f4, 0x2C($s0)
/* 0660 */ lwc1   $f10, 0x24($s0)
/* 0664 */ neg.s  $f6, $f4
/* 0668 */ mul.s  $f8, $f6, $f0
/* 066C */ nop
/* 0670 */ mul.s  $f16, $f10, $f2
/* 0674 */ sub.s  $f18, $f8, $f16
/* 0678 */ swc1   $f18, 0x278($a1)
/* 067C */ lwc1   $f4, 0x278($a1)
/* 0680 */ b      .L6F8
/* 0684 */ swc1   $f4, 0x28C($a1)
/* 0688 */ lwc1   $f6, 0x24($s0)
.L68C:
/* 068C */ lwc1   $f8, 0x2C($s0)
/* 0690 */ andi   $t9, $v0, 0x4
/* 0694 */ mul.s  $f10, $f6, $f0
/* 0698 */ nop
/* 069C */ mul.s  $f16, $f8, $f2
/* 06A0 */ sub.s  $f18, $f10, $f16
/* 06A4 */ swc1   $f18, 0x27C($a1)
/* 06A8 */ lwc1   $f4, 0x2C($s0)
/* 06AC */ lwc1   $f10, 0x24($s0)
/* 06B0 */ neg.s  $f6, $f4
/* 06B4 */ mul.s  $f8, $f6, $f0
/* 06B8 */ nop
/* 06BC */ mul.s  $f16, $f10, $f2
/* 06C0 */ sub.s  $f18, $f8, $f16
/* 06C4 */ beqz   $t9, .L6F8
/* 06C8 */ swc1   $f18, 0x278($a1)
/* 06CC */ lwc1   $f2, 0x24($s0)
/* 06D0 */ lwc1   $f0, 0x2C($s0)
/* 06D4 */ lw     $t9, GOT_sqrtf($gp)
/* 06D8 */ mul.s  $f4, $f2, $f2
/* 06DC */ sw     $a1, 0x2C($sp)
/* 06E0 */ mul.s  $f6, $f0, $f0
/* 06E4 */ jalr   $t9
/* 06E8 */ add.s  $f12, $f4, $f6
/* 06EC */ lw     $a1, 0x2C($sp)
/* 06F0 */ lw     $gp, 0x18($sp)
/* 06F4 */ swc1   $f0, 0x28C($a1)
.L6F8:
/* 06F8 */ lw     $t0, 0x0($a1)
/* 06FC */ lui    $at, 0x8
/* 0700 */ addiu  $v0, $zero, 0x1
/* 0704 */ or     $t1, $t0, $at
/* 0708 */ lw     $at, GOT_bss($gp)
/* 070C */ sb     $zero, 0x340($a1)
/* 0710 */ sw     $t1, 0x0($a1)
/* 0714 */ sb     $v0, %lo(bss_1C)($at)
/* 0718 */ lw     $at, GOT_bss($gp)
/* 071C */ lw     $t9, GOT_text($gp)
/* 0720 */ lw     $a2, GOT_D_8008C958($gp)
/* 0724 */ sb     $zero, %lo(bss_1)($at)
/* 0728 */ lw     $at, GOT_bss($gp)
/* 072C */ addiu  $t9, $t9, %lo(objfsaRunMoveStates)
/* 0730 */ lw     $a3, 0x30($sp)
/* 0734 */ or     $a0, $s0, $zero
/* 0738 */ lw     $a2, 0x0($a2)
/* 073C */ jalr   $t9
/* 0740 */ sb     $v0, %lo(bss_2)($at)
/* 0744 */ lw     $gp, 0x18($sp)
/* 0748 */ lw     $ra, 0x1C($sp)
.L74C:
/* 074C */ lw     $s0, 0x14($sp)
/* 0750 */ addiu  $sp, $sp, 0x28
/* 0754 */ jr     $ra
/* 0758 */ nop

# place the object is put on exactly if the next objfsaUpdate brings it nearer than 1 unit
# export 3
glabel objfsaSetSnapPoint
/* 075C */ lui    $gp, 0x0
/* 0760 */ ori    $gp, $gp, 0x0
/* 0764 */ nop
/* 0768 */ lw     $at, GOT_data($gp)
/* 076C */ sw     $a0, %lo(data_0)($at)
/* 0770 */ jr     $ra
/* 0774 */ nop

# Changes the movement state and calls the end function of the old one.
# export 4
glabel objfsaSetState
/* 0778 */ lui    $gp, 0x0
/* 077C */ ori    $gp, $gp, 0x0
/* 0780 */ nop
/* 0784 */ addiu  $sp, $sp, -0x20
/* 0788 */ sw     $ra, 0x1C($sp)
/* 078C */ sw     $gp, 0x18($sp)
/* 0790 */ sw     $a0, 0x20($sp)
/* 0794 */ lh     $v0, 0x26C($a1)
/* 0798 */ beql   $a2, $v0, .L7E0
/* 079C */ addiu  $t6, $zero, 0x1
/* 07A0 */ lw     $v1, 0x2FC($a1)
/* 07A4 */ lw     $a0, 0x20($sp)
/* 07A8 */ beql   $v1, $zero, .L7D8
/* 07AC */ sh     $v0, 0x26E($a1)
/* 07B0 */ sw     $a1, 0x24($sp)
/* 07B4 */ sw     $a2, 0x28($sp)
/* 07B8 */ jalr   $v1
/* 07BC */ or     $t9, $v1, $zero
/* 07C0 */ lw     $a1, 0x24($sp)
/* 07C4 */ lw     $gp, 0x18($sp)
/* 07C8 */ lw     $a2, 0x28($sp)
/* 07CC */ sw     $zero, 0x2FC($a1)
/* 07D0 */ lh     $v0, 0x26C($a1)
/* 07D4 */ sh     $v0, 0x26E($a1)
.L7D8:
/* 07D8 */ sh     $a2, 0x26C($a1)
/* 07DC */ addiu  $t6, $zero, 0x1
.L7E0:
/* 07E0 */ sh     $zero, 0x32C($a1)
/* 07E4 */ sb     $t6, 0x272($a1)
/* 07E8 */ sb     $zero, 0x341($a1)
/* 07EC */ sb     $zero, 0x340($a1)
/* 07F0 */ sb     $zero, 0x34A($a1)
/* 07F4 */ sh     $zero, 0x270($a1)
/* 07F8 */ lw     $t7, 0x20($sp)
/* 07FC */ lw     $v0, 0x54($t7)
/* 0800 */ beql   $v0, $zero, .L810
/* 0804 */ lw     $ra, 0x1C($sp)
/* 0808 */ sb     $zero, 0x61($v0)
/* 080C */ lw     $ra, 0x1C($sp)
.L810:
/* 0810 */ addiu  $sp, $sp, 0x20
/* 0814 */ jr     $ra
/* 0818 */ nop

# Calls the state functions of the movement; the result picks the next state.
glabel objfsaRunMoveStates
/* 081C */ lui    $gp, 0x0
/* 0820 */ ori    $gp, $gp, 0x0
/* 0824 */ nop
/* 0828 */ addiu  $sp, $sp, -0x88
/* 082C */ sdc1   $f20, 0x10($sp)
/* 0830 */ sw     $fp, 0x40($sp)
/* 0834 */ sw     $s4, 0x2C($sp)
/* 0838 */ sw     $s0, 0x1C($sp)
/* 083C */ mtc1   $a2, $f20
/* 0840 */ or     $s0, $a1, $zero
/* 0844 */ or     $s4, $a0, $zero
/* 0848 */ or     $fp, $a3, $zero
/* 084C */ sw     $ra, 0x44($sp)
/* 0850 */ sw     $gp, 0x3C($sp)
/* 0854 */ sw     $s7, 0x38($sp)
/* 0858 */ sw     $s6, 0x34($sp)
/* 085C */ sw     $s5, 0x30($sp)
/* 0860 */ sw     $s3, 0x28($sp)
/* 0864 */ sw     $s2, 0x24($sp)
/* 0868 */ sw     $s1, 0x20($sp)
/* 086C */ lw     $at, GOT_bss($gp)
/* 0870 */ or     $s7, $zero, $zero
/* 0874 */ or     $s5, $zero, $zero
/* 0878 */ sb     $zero, %lo(bss_0)($at)
/* 087C */ lw     $at, GOT_bss($gp)
/* 0880 */ addiu  $s6, $zero, 0x1
/* 0884 */ sb     $zero, %lo(bss_10)($at)
/* 0888 */ lh     $t7, 0x26C($s0)
/* 088C */ lh     $t6, 0x26E($s0)
/* 0890 */ beql   $t6, $t7, .L8A4
/* 0894 */ addiu  $s6, $zero, 0x1
/* 0898 */ sb     $s6, 0x272($s0)
/* 089C */ sh     $zero, 0x32C($s0)
/* 08A0 */ addiu  $s6, $zero, 0x1
.L8A4:
/* 08A4 */ lh     $v0, 0x26C($s0)
.L8A8:
/* 08A8 */ mfc1   $a2, $f20
/* 08AC */ or     $s1, $zero, $zero
/* 08B0 */ sll    $t8, $v0, 2
/* 08B4 */ addu   $t9, $fp, $t8
/* 08B8 */ lw     $v1, 0x0($t9)
/* 08BC */ or     $a0, $s4, $zero
/* 08C0 */ or     $a1, $s0, $zero
/* 08C4 */ or     $s3, $v0, $zero
/* 08C8 */ jalr   $v1
/* 08CC */ or     $t9, $v1, $zero
/* 08D0 */ lw     $gp, 0x3C($sp)
/* 08D4 */ blez   $v0, .L93C
/* 08D8 */ or     $s2, $v0, $zero
/* 08DC */ lw     $v0, 0x2FC($s0)
/* 08E0 */ or     $a0, $s4, $zero
/* 08E4 */ or     $a1, $s0, $zero
/* 08E8 */ beql   $v0, $zero, .L904
/* 08EC */ lh     $t0, 0x26C($s0)
/* 08F0 */ jalr   $v0
/* 08F4 */ or     $t9, $v0, $zero
/* 08F8 */ lw     $gp, 0x3C($sp)
/* 08FC */ sw     $zero, 0x2FC($s0)
/* 0900 */ lh     $t0, 0x26C($s0)
.L904:
/* 0904 */ addiu  $t1, $s2, -0x1
/* 0908 */ sh     $t1, 0x26C($s0)
/* 090C */ sb     $s6, 0x272($s0)
/* 0910 */ sh     $zero, 0x32C($s0)
/* 0914 */ sb     $zero, 0x341($s0)
/* 0918 */ sb     $zero, 0x340($s0)
/* 091C */ sb     $zero, 0x34A($s0)
/* 0920 */ sh     $zero, 0x270($s0)
/* 0924 */ sh     $t0, 0x26E($s0)
/* 0928 */ lw     $v0, 0x54($s4)
/* 092C */ beql   $v0, $zero, .L9B0
/* 0930 */ addiu  $s5, $s5, 0x1
/* 0934 */ b      .L9AC
/* 0938 */ sb     $zero, 0x61($v0)
.L93C:
/* 093C */ bgez   $v0, .L9AC
/* 0940 */ or     $s1, $s6, $zero
/* 0944 */ negu   $s2, $v0
/* 0948 */ beq    $s2, $s3, .L9A0
/* 094C */ addiu  $s7, $zero, 0x1
/* 0950 */ lw     $v0, 0x2FC($s0)
/* 0954 */ or     $a0, $s4, $zero
/* 0958 */ or     $a1, $s0, $zero
/* 095C */ beql   $v0, $zero, .L978
/* 0960 */ sh     $s3, 0x26E($s0)
/* 0964 */ jalr   $v0
/* 0968 */ or     $t9, $v0, $zero
/* 096C */ lw     $gp, 0x3C($sp)
/* 0970 */ sw     $zero, 0x2FC($s0)
/* 0974 */ sh     $s3, 0x26E($s0)
.L978:
/* 0978 */ sb     $s6, 0x272($s0)
/* 097C */ sh     $zero, 0x32C($s0)
/* 0980 */ sb     $zero, 0x341($s0)
/* 0984 */ sb     $zero, 0x340($s0)
/* 0988 */ sb     $zero, 0x34A($s0)
/* 098C */ sh     $zero, 0x270($s0)
/* 0990 */ lw     $v0, 0x54($s4)
/* 0994 */ beql   $v0, $zero, .L9A4
/* 0998 */ sh     $s2, 0x26C($s0)
/* 099C */ sb     $zero, 0x61($v0)
.L9A0:
/* 09A0 */ sh     $s2, 0x26C($s0)
.L9A4:
/* 09A4 */ b      .L9AC
/* 09A8 */ or     $s1, $s6, $zero
.L9AC:
/* 09AC */ addiu  $s5, $s5, 0x1
.L9B0:
/* 09B0 */ slti   $at, $s5, 0x100
/* 09B4 */ bnez   $at, .L9C0
/* 09B8 */ nop
/* 09BC */ or     $s1, $s6, $zero
.L9C0:
/* 09C0 */ beql   $s1, $zero, .L8A8
/* 09C4 */ lh     $v0, 0x26C($s0)
/* 09C8 */ lh     $t2, 0x26C($s0)
/* 09CC */ bnez   $s7, .L9D8
/* 09D0 */ sh     $t2, 0x26E($s0)
/* 09D4 */ sb     $zero, 0x272($s0)
.L9D8:
/* 09D8 */ lw     $t3, GOT_bss($gp)
/* 09DC */ lb     $t3, %lo(bss_10)($t3)
/* 09E0 */ bnel   $t3, $zero, .LA94
/* 09E4 */ lw     $t5, 0x0($s0)
/* 09E8 */ lb     $t4, 0x340($s0)
/* 09EC */ addiu  $s1, $sp, 0x50
/* 09F0 */ or     $a3, $s1, $zero
/* 09F4 */ andi   $t5, $t4, 0x1
/* 09F8 */ bnez   $t5, .LA90
/* 09FC */ or     $a0, $s4, $zero
/* 0A00 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0A04 */ sb     $zero, 0x6B($sp)
/* 0A08 */ mfc1   $a2, $f20
/* 0A0C */ jalr   $t9
/* 0A10 */ lw     $a1, 0x298($s0)
/* 0A14 */ lw     $gp, 0x3C($sp)
/* 0A18 */ sb     $v0, 0x33A($s0)
/* 0A1C */ sw     $zero, 0x308($s0)
/* 0A20 */ lb     $t6, 0x6B($sp)
/* 0A24 */ addiu  $v0, $sp, 0x50
/* 0A28 */ or     $v1, $zero, $zero
/* 0A2C */ blez   $t6, .LA64
/* 0A30 */ or     $a0, $s4, $zero
/* 0A34 */ lb     $t8, 0x13($v0)
.LA38:
/* 0A38 */ lw     $t7, 0x308($s0)
/* 0A3C */ addiu  $t9, $zero, 0x1
/* 0A40 */ sllv   $t0, $t9, $t8
/* 0A44 */ or     $t1, $t7, $t0
/* 0A48 */ sw     $t1, 0x308($s0)
/* 0A4C */ lb     $t2, 0x6B($sp)
/* 0A50 */ addiu  $v1, $v1, 0x1
/* 0A54 */ addiu  $v0, $v0, 0x1
/* 0A58 */ slt    $at, $v1, $t2
/* 0A5C */ bnel   $at, $zero, .LA38
/* 0A60 */ lb     $t8, 0x13($v0)
.LA64:
/* 0A64 */ lw     $t9, GOT_objHandleAnimEvents($gp)
/* 0A68 */ mfc1   $a1, $f20
/* 0A6C */ or     $a2, $s1, $zero
/* 0A70 */ jalr   $t9
/* 0A74 */ or     $a3, $zero, $zero
/* 0A78 */ lw     $t3, 0x0($s0)
/* 0A7C */ lui    $at, 0xFFFE
/* 0A80 */ ori    $at, $at, 0xFFFF
/* 0A84 */ lw     $gp, 0x3C($sp)
/* 0A88 */ and    $t4, $t3, $at
/* 0A8C */ sw     $t4, 0x0($s0)
.LA90:
/* 0A90 */ lw     $t5, 0x0($s0)
.LA94:
/* 0A94 */ andi   $t6, $t5, 0x4000
/* 0A98 */ bnel   $t6, $zero, .LB04
/* 0A9C */ lw     $ra, 0x44($sp)
/* 0AA0 */ lh     $v0, 0x2($s4)
/* 0AA4 */ lh     $v1, 0x4($s4)
/* 0AA8 */ lui    $at, 0x3E00
/* 0AAC */ mtc1   $v0, $f4
/* 0AB0 */ mtc1   $v1, $f18
/* 0AB4 */ mtc1   $at, $f0
/* 0AB8 */ cvt.s.w $f6, $f4
/* 0ABC */ cvt.s.w $f4, $f18
/* 0AC0 */ mul.s  $f8, $f6, $f20
/* 0AC4 */ nop
/* 0AC8 */ mul.s  $f10, $f8, $f0
/* 0ACC */ nop
/* 0AD0 */ mul.s  $f6, $f4, $f20
/* 0AD4 */ trunc.w.s $f16, $f10
/* 0AD8 */ mul.s  $f8, $f6, $f0
/* 0ADC */ mfc1   $t0, $f16
/* 0AE0 */ nop
/* 0AE4 */ subu   $t1, $v0, $t0
/* 0AE8 */ trunc.w.s $f10, $f8
/* 0AEC */ sh     $t1, 0x2($s4)
/* 0AF0 */ mfc1   $t5, $f10
/* 0AF4 */ nop
/* 0AF8 */ subu   $t6, $v1, $t5
/* 0AFC */ sh     $t6, 0x4($s4)
/* 0B00 */ lw     $ra, 0x44($sp)
.LB04:
/* 0B04 */ ldc1   $f20, 0x10($sp)
/* 0B08 */ lw     $s0, 0x1C($sp)
/* 0B0C */ lw     $s1, 0x20($sp)
/* 0B10 */ lw     $s2, 0x24($sp)
/* 0B14 */ lw     $s3, 0x28($sp)
/* 0B18 */ lw     $s4, 0x2C($sp)
/* 0B1C */ lw     $s5, 0x30($sp)
/* 0B20 */ lw     $s6, 0x34($sp)
/* 0B24 */ lw     $s7, 0x38($sp)
/* 0B28 */ lw     $fp, 0x40($sp)
/* 0B2C */ jr     $ra
/* 0B30 */ addiu  $sp, $sp, 0x88

# Calls the state functions of the second machine; the result picks the next state.
glabel objfsaRunLogicStates
/* 0B34 */ lui    $gp, 0x0
/* 0B38 */ ori    $gp, $gp, 0x0
/* 0B3C */ nop
/* 0B40 */ addiu  $sp, $sp, -0x48
/* 0B44 */ sdc1   $f20, 0x18($sp)
/* 0B48 */ sw     $s7, 0x3C($sp)
/* 0B4C */ sw     $s6, 0x38($sp)
/* 0B50 */ sw     $s0, 0x20($sp)
/* 0B54 */ mtc1   $a2, $f20
/* 0B58 */ or     $s0, $a1, $zero
/* 0B5C */ or     $s6, $a3, $zero
/* 0B60 */ or     $s7, $a0, $zero
/* 0B64 */ sw     $ra, 0x44($sp)
/* 0B68 */ sw     $gp, 0x40($sp)
/* 0B6C */ sw     $s5, 0x34($sp)
/* 0B70 */ sw     $s4, 0x30($sp)
/* 0B74 */ sw     $s3, 0x2C($sp)
/* 0B78 */ sw     $s2, 0x28($sp)
/* 0B7C */ sw     $s1, 0x24($sp)
/* 0B80 */ lh     $t6, 0x26A($s0)
/* 0B84 */ lh     $t7, 0x268($s0)
/* 0B88 */ or     $s5, $zero, $zero
/* 0B8C */ or     $s3, $zero, $zero
/* 0B90 */ beq    $t6, $t7, .LBA0
/* 0B94 */ addiu  $s4, $zero, 0x1
/* 0B98 */ sb     $s4, 0x273($s0)
/* 0B9C */ sh     $zero, 0x322($s0)
.LBA0:
/* 0BA0 */ addiu  $s4, $zero, 0x1
/* 0BA4 */ lh     $v0, 0x268($s0)
.LBA8:
/* 0BA8 */ mfc1   $a2, $f20
/* 0BAC */ or     $s1, $zero, $zero
/* 0BB0 */ sll    $t8, $v0, 2
/* 0BB4 */ addu   $t9, $s6, $t8
/* 0BB8 */ lw     $v1, 0x0($t9)
/* 0BBC */ or     $a0, $s7, $zero
/* 0BC0 */ or     $a1, $s0, $zero
/* 0BC4 */ or     $s2, $v0, $zero
/* 0BC8 */ jalr   $v1
/* 0BCC */ or     $t9, $v1, $zero
/* 0BD0 */ blez   $v0, .LBF4
/* 0BD4 */ lw     $gp, 0x40($sp)
/* 0BD8 */ lh     $t0, 0x268($s0)
/* 0BDC */ addiu  $t1, $v0, -0x1
/* 0BE0 */ sh     $t1, 0x268($s0)
/* 0BE4 */ sb     $s4, 0x273($s0)
/* 0BE8 */ sh     $zero, 0x322($s0)
/* 0BEC */ b      .LC28
/* 0BF0 */ sh     $t0, 0x26A($s0)
.LBF4:
/* 0BF4 */ bgez   $v0, .LC28
/* 0BF8 */ or     $s1, $s4, $zero
/* 0BFC */ negu   $v1, $v0
/* 0C00 */ beq    $v1, $s2, .LC18
/* 0C04 */ addiu  $s5, $zero, 0x1
/* 0C08 */ sh     $s2, 0x26A($s0)
/* 0C0C */ sb     $s4, 0x273($s0)
/* 0C10 */ b      .LC1C
/* 0C14 */ sh     $zero, 0x322($s0)
.LC18:
/* 0C18 */ sb     $zero, 0x273($s0)
.LC1C:
/* 0C1C */ sh     $v1, 0x268($s0)
/* 0C20 */ b      .LC28
/* 0C24 */ or     $s1, $s4, $zero
.LC28:
/* 0C28 */ addiu  $s3, $s3, 0x1
/* 0C2C */ slti   $at, $s3, 0x100
/* 0C30 */ bnez   $at, .LC3C
/* 0C34 */ nop
/* 0C38 */ or     $s1, $s4, $zero
.LC3C:
/* 0C3C */ beql   $s1, $zero, .LBA8
/* 0C40 */ lh     $v0, 0x268($s0)
/* 0C44 */ lh     $t2, 0x268($s0)
/* 0C48 */ bnez   $s5, .LC54
/* 0C4C */ sh     $t2, 0x26A($s0)
/* 0C50 */ sb     $zero, 0x273($s0)
.LC54:
/* 0C54 */ lw     $ra, 0x44($sp)
/* 0C58 */ ldc1   $f20, 0x18($sp)
/* 0C5C */ lw     $s0, 0x20($sp)
/* 0C60 */ lw     $s1, 0x24($sp)
/* 0C64 */ lw     $s2, 0x28($sp)
/* 0C68 */ lw     $s3, 0x2C($sp)
/* 0C6C */ lw     $s4, 0x30($sp)
/* 0C70 */ lw     $s5, 0x34($sp)
/* 0C74 */ lw     $s6, 0x38($sp)
/* 0C78 */ lw     $s7, 0x3C($sp)
/* 0C7C */ jr     $ra
/* 0C80 */ addiu  $sp, $sp, 0x48

# Advances the animation, collects its events and moves the object with it.
# export 7
glabel objfsaAnimate
/* 0C84 */ lui    $gp, 0x0
/* 0C88 */ ori    $gp, $gp, 0x0
/* 0C8C */ nop
/* 0C90 */ addiu  $sp, $sp, -0x50
/* 0C94 */ sw     $s1, 0x1C($sp)
/* 0C98 */ sw     $s0, 0x18($sp)
/* 0C9C */ mtc1   $a2, $f12
/* 0CA0 */ or     $s0, $a1, $zero
/* 0CA4 */ or     $s1, $a3, $zero
/* 0CA8 */ sw     $ra, 0x24($sp)
/* 0CAC */ sw     $gp, 0x20($sp)
/* 0CB0 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0CB4 */ sb     $zero, 0x46($sp)
/* 0CB8 */ lw     $a1, 0x298($s0)
/* 0CBC */ mfc1   $a2, $f12
/* 0CC0 */ swc1   $f12, 0x58($sp)
/* 0CC4 */ sw     $a0, 0x50($sp)
/* 0CC8 */ jalr   $t9
/* 0CCC */ addiu  $a3, $sp, 0x34
/* 0CD0 */ lwc1   $f12, 0x58($sp)
/* 0CD4 */ lw     $gp, 0x20($sp)
/* 0CD8 */ lw     $a0, 0x50($sp)
/* 0CDC */ sb     $v0, 0x33A($s0)
/* 0CE0 */ sw     $zero, 0x308($s0)
/* 0CE4 */ lb     $t6, 0x4F($sp)
/* 0CE8 */ mfc1   $a1, $f12
/* 0CEC */ or     $v1, $zero, $zero
/* 0CF0 */ blez   $t6, .LD2C
/* 0CF4 */ addiu  $a2, $sp, 0x34
/* 0CF8 */ addiu  $v0, $sp, 0x34
/* 0CFC */ lb     $t8, 0x13($v0)
.LD00:
/* 0D00 */ lw     $t7, 0x308($s0)
/* 0D04 */ addiu  $t9, $zero, 0x1
/* 0D08 */ sllv   $t0, $t9, $t8
/* 0D0C */ or     $t1, $t7, $t0
/* 0D10 */ sw     $t1, 0x308($s0)
/* 0D14 */ lb     $t2, 0x4F($sp)
/* 0D18 */ addiu  $v1, $v1, 0x1
/* 0D1C */ addiu  $v0, $v0, 0x1
/* 0D20 */ slt    $at, $v1, $t2
/* 0D24 */ bnel   $at, $zero, .LD00
/* 0D28 */ lb     $t8, 0x13($v0)
.LD2C:
/* 0D2C */ lw     $t9, GOT_objHandleAnimEvents($gp)
/* 0D30 */ or     $a3, $zero, $zero
/* 0D34 */ sw     $a0, 0x50($sp)
/* 0D38 */ jalr   $t9
/* 0D3C */ swc1   $f12, 0x58($sp)
/* 0D40 */ lw     $t3, 0x0($s0)
/* 0D44 */ lui    $at, 0xFFFE
/* 0D48 */ ori    $at, $at, 0xFFFF
/* 0D4C */ lw     $gp, 0x20($sp)
/* 0D50 */ lw     $a0, 0x50($sp)
/* 0D54 */ lwc1   $f12, 0x58($sp)
/* 0D58 */ and    $t4, $t3, $at
/* 0D5C */ sw     $t4, 0x0($s0)
/* 0D60 */ lbu    $t5, 0x46($sp)
/* 0D64 */ andi   $t6, $s1, 0x10
/* 0D68 */ beql   $t5, $zero, .LE34
/* 0D6C */ mtc1   $zero, $f0
/* 0D70 */ beqz   $t6, .LDC8
/* 0D74 */ andi   $t4, $s1, 0x1
/* 0D78 */ andi   $t9, $s1, 0x1
/* 0D7C */ beqz   $t9, .LD90
/* 0D80 */ andi   $t8, $s1, 0x2
/* 0D84 */ lwc1   $f4, 0x3C($sp)
/* 0D88 */ neg.s  $f6, $f4
/* 0D8C */ swc1   $f6, 0x2AC($s0)
.LD90:
/* 0D90 */ beqz   $t8, .LDA0
/* 0D94 */ andi   $t7, $s1, 0x4
/* 0D98 */ lwc1   $f8, 0x34($sp)
/* 0D9C */ swc1   $f8, 0x2AC($s0)
.LDA0:
/* 0DA0 */ beqz   $t7, .LDB0
/* 0DA4 */ andi   $t0, $s1, 0x8
/* 0DA8 */ lwc1   $f10, 0x38($sp)
/* 0DAC */ swc1   $f10, 0x2AC($s0)
.LDB0:
/* 0DB0 */ beqz   $t0, .LE40
/* 0DB4 */ lh     $t2, 0x42($sp)
/* 0DB8 */ lh     $t1, 0x0($a0)
/* 0DBC */ addu   $t3, $t1, $t2
/* 0DC0 */ b      .LE40
/* 0DC4 */ sh     $t3, 0x0($a0)
.LDC8:
/* 0DC8 */ beqz   $t4, .LDE0
/* 0DCC */ andi   $t5, $s1, 0x2
/* 0DD0 */ lwc1   $f16, 0x3C($sp)
/* 0DD4 */ neg.s  $f18, $f16
/* 0DD8 */ div.s  $f4, $f18, $f12
/* 0DDC */ swc1   $f4, 0x278($s0)
.LDE0:
/* 0DE0 */ beqz   $t5, .LDF4
/* 0DE4 */ andi   $t6, $s1, 0x8
/* 0DE8 */ lwc1   $f6, 0x34($sp)
/* 0DEC */ div.s  $f8, $f6, $f12
/* 0DF0 */ swc1   $f8, 0x27C($s0)
.LDF4:
/* 0DF4 */ beqz   $t6, .LE0C
/* 0DF8 */ andi   $t0, $s1, 0x4
/* 0DFC */ lh     $t9, 0x0($a0)
/* 0E00 */ lh     $t8, 0x42($sp)
/* 0E04 */ addu   $t7, $t9, $t8
/* 0E08 */ sh     $t7, 0x0($a0)
.LE0C:
/* 0E0C */ beqz   $t0, .LE40
/* 0E10 */ lwc1   $f10, 0x38($sp)
/* 0E14 */ div.s  $f16, $f10, $f12
/* 0E18 */ lw     $t1, 0x0($s0)
/* 0E1C */ lui    $at, 0x1
/* 0E20 */ or     $t2, $t1, $at
/* 0E24 */ sw     $t2, 0x0($s0)
/* 0E28 */ b      .LE40
/* 0E2C */ swc1   $f16, 0x280($s0)
/* 0E30 */ mtc1   $zero, $f0
.LE34:
/* 0E34 */ nop
/* 0E38 */ swc1   $f0, 0x278($s0)
/* 0E3C */ swc1   $f0, 0x27C($s0)
.LE40:
/* 0E40 */ lw     $at, GOT_bss($gp)
/* 0E44 */ addiu  $t3, $zero, 0x1
/* 0E48 */ lw     $ra, 0x24($sp)
/* 0E4C */ sb     $t3, %lo(bss_10)($at)
/* 0E50 */ lw     $s0, 0x18($sp)
/* 0E54 */ lw     $s1, 0x1C($sp)
/* 0E58 */ jr     $ra
/* 0E5C */ addiu  $sp, $sp, 0x50

# Turns the object while the stick is pushed.
# export 8
glabel objfsaTurnByStick
/* 0E60 */ lui    $gp, 0x0
/* 0E64 */ ori    $gp, $gp, 0x0
/* 0E68 */ nop
/* 0E6C */ mtc1   $a2, $f14
/* 0E70 */ mtc1   $a3, $f12
/* 0E74 */ nop
/* 0E78 */ lw     $at, GOT_ro($gp)
/* 0E7C */ lwc1   $f6, 0x290($a1)
/* 0E80 */ lwc1   $f4, %lo(ro_C)($at)
/* 0E84 */ c.lt.s $f4, $f6
/* 0E88 */ nop
/* 0E8C */ bc1f   .LECC
/* 0E90 */ nop
/* 0E94 */ mul.s  $f8, $f12, $f14
/* 0E98 */ lwc1   $f10, 0x10($sp)
/* 0E9C */ lh     $t6, 0x0($a0)
/* 0EA0 */ lui    $at, 0x4336
/* 0EA4 */ mtc1   $at, $f18
/* 0EA8 */ mtc1   $t6, $f6
/* 0EAC */ div.s  $f16, $f8, $f10
/* 0EB0 */ cvt.s.w $f8, $f6
/* 0EB4 */ mul.s  $f4, $f16, $f18
/* 0EB8 */ add.s  $f10, $f8, $f4
/* 0EBC */ trunc.w.s $f16, $f10
/* 0EC0 */ mfc1   $t8, $f16
/* 0EC4 */ nop
/* 0EC8 */ sh     $t8, 0x0($a0)
.LECC:
/* 0ECC */ jr     $ra
/* 0ED0 */ nop

# Moves the object a part of the way to a target.
# export 9
glabel objfsaMoveToTarget
/* 0ED4 */ lui    $gp, 0x0
/* 0ED8 */ ori    $gp, $gp, 0x0
/* 0EDC */ nop
/* 0EE0 */ mtc1   $a2, $f14
/* 0EE4 */ mtc1   $a3, $f12
/* 0EE8 */ lui    $at, 0x3F80
/* 0EEC */ mtc1   $at, $f16
/* 0EF0 */ mul.s  $f4, $f12, $f14
/* 0EF4 */ nop
/* 0EF8 */ lwc1   $f2, 0x2A4($a1)
/* 0EFC */ add.s  $f0, $f2, $f4
/* 0F00 */ c.lt.s $f16, $f0
/* 0F04 */ nop
/* 0F08 */ bc1fl  .LF18
/* 0F0C */ sub.s  $f12, $f0, $f2
/* 0F10 */ mov.s  $f0, $f16
/* 0F14 */ sub.s  $f12, $f0, $f2
.LF18:
/* 0F18 */ mtc1   $zero, $f6
/* 0F1C */ nop
/* 0F20 */ c.lt.s $f6, $f12
/* 0F24 */ nop
/* 0F28 */ bc1f   .LF70
/* 0F2C */ nop
/* 0F30 */ lwc1   $f10, 0x2EC($a1)
/* 0F34 */ lwc1   $f8, 0xC($a0)
/* 0F38 */ lwc1   $f6, 0x10($a0)
/* 0F3C */ mul.s  $f18, $f10, $f12
/* 0F40 */ add.s  $f4, $f8, $f18
/* 0F44 */ swc1   $f4, 0xC($a0)
/* 0F48 */ lwc1   $f10, 0x2F0($a1)
/* 0F4C */ lwc1   $f4, 0x14($a0)
/* 0F50 */ mul.s  $f8, $f10, $f12
/* 0F54 */ add.s  $f18, $f6, $f8
/* 0F58 */ swc1   $f18, 0x10($a0)
/* 0F5C */ lwc1   $f10, 0x2F4($a1)
/* 0F60 */ mul.s  $f6, $f10, $f12
/* 0F64 */ add.s  $f8, $f4, $f6
/* 0F68 */ swc1   $f8, 0x14($a0)
/* 0F6C */ swc1   $f0, 0x2A4($a1)
.LF70:
/* 0F70 */ jr     $ra
/* 0F74 */ nop

# Turns the object a part of the way to a target angle.
# export 10
glabel objfsaTurnToTarget
/* 0F78 */ lui    $gp, 0x0
/* 0F7C */ ori    $gp, $gp, 0x0
/* 0F80 */ nop
/* 0F84 */ mtc1   $a2, $f14
/* 0F88 */ mtc1   $a3, $f12
/* 0F8C */ lui    $at, 0x3F80
/* 0F90 */ mtc1   $at, $f16
/* 0F94 */ mul.s  $f4, $f12, $f14
/* 0F98 */ nop
/* 0F9C */ lwc1   $f2, 0x2A0($a1)
/* 0FA0 */ add.s  $f0, $f2, $f4
/* 0FA4 */ c.lt.s $f16, $f0
/* 0FA8 */ nop
/* 0FAC */ bc1fl  .LFBC
/* 0FB0 */ sub.s  $f12, $f0, $f2
/* 0FB4 */ mov.s  $f0, $f16
/* 0FB8 */ sub.s  $f12, $f0, $f2
.LFBC:
/* 0FBC */ mtc1   $zero, $f6
/* 0FC0 */ nop
/* 0FC4 */ c.lt.s $f6, $f12
/* 0FC8 */ nop
/* 0FCC */ bc1f   .L1000
/* 0FD0 */ nop
/* 0FD4 */ lwc1   $f8, 0x2F8($a1)
/* 0FD8 */ lh     $t6, 0x0($a0)
/* 0FDC */ mul.s  $f10, $f8, $f12
/* 0FE0 */ trunc.w.s $f18, $f10
/* 0FE4 */ mfc1   $t8, $f18
/* 0FE8 */ nop
/* 0FEC */ sll    $t9, $t8, 16
/* 0FF0 */ sra    $t0, $t9, 16
/* 0FF4 */ addu   $t1, $t6, $t0
/* 0FF8 */ sh     $t1, 0x0($a0)
/* 0FFC */ swc1   $f0, 0x2A0($a1)
.L1000:
/* 1000 */ jr     $ra
/* 1004 */ nop

# Turns the object to its target object.
# export 11
glabel objfsaTurnToEnemy
/* 1008 */ lui    $gp, 0x0
/* 100C */ ori    $gp, $gp, 0x0
/* 1010 */ nop
/* 1014 */ addiu  $sp, $sp, -0x20
/* 1018 */ sw     $ra, 0x1C($sp)
/* 101C */ sw     $gp, 0x18($sp)
/* 1020 */ sw     $a2, 0x28($sp)
/* 1024 */ sw     $a3, 0x2C($sp)
/* 1028 */ lw     $v0, 0x2C8($a1)
/* 102C */ beql   $v0, $zero, .L1114
/* 1030 */ lw     $ra, 0x1C($sp)
/* 1034 */ lw     $t6, 0x30($a0)
/* 1038 */ lw     $t7, 0x30($v0)
/* 103C */ bnel   $t6, $t7, .L1064
/* 1040 */ lwc1   $f16, 0x18($a0)
/* 1044 */ lwc1   $f4, 0xC($v0)
/* 1048 */ lwc1   $f6, 0xC($a0)
/* 104C */ lwc1   $f8, 0x14($v0)
/* 1050 */ lwc1   $f10, 0x14($a0)
/* 1054 */ sub.s  $f0, $f4, $f6
/* 1058 */ b      .L1078
/* 105C */ sub.s  $f2, $f8, $f10
/* 1060 */ lwc1   $f16, 0x18($a0)
.L1064:
/* 1064 */ lwc1   $f18, 0x18($v0)
/* 1068 */ lwc1   $f4, 0x20($a0)
/* 106C */ lwc1   $f6, 0x20($v0)
/* 1070 */ sub.s  $f0, $f16, $f18
/* 1074 */ sub.s  $f2, $f4, $f6
.L1078:
/* 1078 */ lw     $t9, GOT_arctan2f($gp)
/* 107C */ neg.s  $f12, $f0
/* 1080 */ neg.s  $f14, $f2
/* 1084 */ jalr   $t9
/* 1088 */ sw     $a0, 0x20($sp)
/* 108C */ lw     $a0, 0x20($sp)
/* 1090 */ ori    $at, $zero, 0x8001
/* 1094 */ lw     $gp, 0x18($sp)
/* 1098 */ lh     $a1, 0x0($a0)
/* 109C */ andi   $t8, $a1, 0xFFFF
/* 10A0 */ subu   $v1, $v0, $t8
/* 10A4 */ slt    $at, $v1, $at
/* 10A8 */ bnez   $at, .L10B8
/* 10AC */ lui    $at, 0xFFFF
/* 10B0 */ ori    $at, $at, 0x1
/* 10B4 */ addu   $v1, $v1, $at
.L10B8:
/* 10B8 */ slti   $at, $v1, -0x8000
/* 10BC */ beqz   $at, .L10C8
/* 10C0 */ ori    $at, $zero, 0xFFFF
/* 10C4 */ addu   $v1, $v1, $at
.L10C8:
/* 10C8 */ mtc1   $v1, $f8
/* 10CC */ lw     $t9, 0x2C($sp)
/* 10D0 */ lw     $at, GOT_D_8008C958($gp)
/* 10D4 */ cvt.s.w $f10, $f8
/* 10D8 */ mtc1   $t9, $f4
/* 10DC */ lwc1   $f16, 0x0($at)
/* 10E0 */ lui    $at, 0x4040
/* 10E4 */ mtc1   $at, $f8
/* 10E8 */ cvt.s.w $f6, $f4
/* 10EC */ mul.s  $f18, $f10, $f16
/* 10F0 */ nop
/* 10F4 */ mul.s  $f10, $f6, $f8
/* 10F8 */ div.s  $f16, $f18, $f10
/* 10FC */ trunc.w.s $f4, $f16
/* 1100 */ mfc1   $t1, $f4
/* 1104 */ nop
/* 1108 */ addu   $t2, $a1, $t1
/* 110C */ sh     $t2, 0x0($a0)
/* 1110 */ lw     $ra, 0x1C($sp)
.L1114:
/* 1114 */ addiu  $sp, $sp, 0x20
/* 1118 */ jr     $ra
/* 111C */ nop

# Plays a sound when an animation event has happened.
# export 12
glabel objfsaEventSound
/* 1120 */ lui    $gp, 0x0
/* 1124 */ ori    $gp, $gp, 0x0
/* 1128 */ nop
/* 112C */ addiu  $sp, $sp, -0x30
/* 1130 */ sw     $ra, 0x2C($sp)
/* 1134 */ sw     $gp, 0x28($sp)
/* 1138 */ sw     $a1, 0x34($sp)
/* 113C */ sw     $a3, 0x3C($sp)
/* 1140 */ lw     $t6, 0x34($sp)
/* 1144 */ addiu  $t7, $zero, 0x1
/* 1148 */ sllv   $v0, $t7, $a2
/* 114C */ lw     $v1, 0x308($t6)
/* 1150 */ and    $t8, $v1, $v0
/* 1154 */ beql   $t8, $zero, .L11B0
/* 1158 */ lw     $ra, 0x2C($sp)
/* 115C */ not    $t9, $v0
/* 1160 */ and    $t0, $v1, $t9
/* 1164 */ sw     $t0, 0x308($t6)
/* 1168 */ lw     $t2, 0x3C($sp)
/* 116C */ lw     $t1, 0x40($sp)
/* 1170 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1174 */ sll    $t3, $t2, 2
/* 1178 */ addu   $t4, $t1, $t3
/* 117C */ lhu    $a1, 0x2($t4)
/* 1180 */ lw     $t5, 0x0($t5)
/* 1184 */ sw     $zero, 0x18($sp)
/* 1188 */ sw     $zero, 0x14($sp)
/* 118C */ sw     $zero, 0x10($sp)
/* 1190 */ lw     $t7, 0x0($t5)
/* 1194 */ addiu  $a2, $zero, 0x7F
/* 1198 */ or     $a3, $zero, $zero
/* 119C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 11A0 */ jalr   $t9
/* 11A4 */ nop
/* 11A8 */ lw     $gp, 0x28($sp)
/* 11AC */ lw     $ra, 0x2C($sp)
.L11B0:
/* 11B0 */ addiu  $sp, $sp, 0x30
/* 11B4 */ jr     $ra
/* 11B8 */ nop

# As objfsaEventSound with volume and pitch.
# export 13
glabel objfsaEventSoundEx
/* 11BC */ lui    $gp, 0x0
/* 11C0 */ ori    $gp, $gp, 0x0
/* 11C4 */ nop
/* 11C8 */ addiu  $sp, $sp, -0x30
/* 11CC */ sw     $ra, 0x2C($sp)
/* 11D0 */ sw     $gp, 0x28($sp)
/* 11D4 */ sw     $a1, 0x34($sp)
/* 11D8 */ sw     $a3, 0x3C($sp)
/* 11DC */ lw     $t6, 0x34($sp)
/* 11E0 */ addiu  $t7, $zero, 0x1
/* 11E4 */ sllv   $v0, $t7, $a2
/* 11E8 */ lw     $v1, 0x308($t6)
/* 11EC */ and    $t8, $v1, $v0
/* 11F0 */ beql   $t8, $zero, .L1274
/* 11F4 */ lw     $ra, 0x2C($sp)
/* 11F8 */ not    $t9, $v0
/* 11FC */ and    $t0, $v1, $t9
/* 1200 */ sw     $t0, 0x308($t6)
/* 1204 */ lw     $t2, 0x3C($sp)
/* 1208 */ lw     $t1, 0x40($sp)
/* 120C */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 1210 */ sll    $t3, $t2, 2
/* 1214 */ addu   $t4, $t1, $t3
/* 1218 */ lhu    $a1, 0x2($t4)
/* 121C */ lw     $t5, 0x0($t5)
/* 1220 */ sw     $zero, 0x18($sp)
/* 1224 */ sw     $zero, 0x14($sp)
/* 1228 */ sw     $zero, 0x10($sp)
/* 122C */ lw     $t7, 0x0($t5)
/* 1230 */ lbu    $a2, 0x4B($sp)
/* 1234 */ or     $a3, $zero, $zero
/* 1238 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 123C */ jalr   $t9
/* 1240 */ nop
/* 1244 */ lw     $gp, 0x28($sp)
/* 1248 */ beqz   $v0, .L1270
/* 124C */ or     $a0, $v0, $zero
/* 1250 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 1254 */ lw     $a1, 0x44($sp)
/* 1258 */ lw     $t8, 0x0($t8)
/* 125C */ lw     $t0, 0x0($t8)
/* 1260 */ lw     $t9, 0x18($t0)  # gDLL_amsfx[5]
/* 1264 */ jalr   $t9
/* 1268 */ nop
/* 126C */ lw     $gp, 0x28($sp)
.L1270:
/* 1270 */ lw     $ra, 0x2C($sp)
.L1274:
/* 1274 */ addiu  $sp, $sp, 0x30
/* 1278 */ jr     $ra
/* 127C */ nop

# Finds the nearest curve point of a type.
# export 14
glabel objfsaFindCurve
/* 1280 */ lui    $gp, 0x0
/* 1284 */ ori    $gp, $gp, 0x0
/* 1288 */ nop
/* 128C */ addiu  $sp, $sp, -0x28
/* 1290 */ sw     $ra, 0x24($sp)
/* 1294 */ sw     $gp, 0x20($sp)
/* 1298 */ sw     $a1, 0x2C($sp)
/* 129C */ sw     $a2, 0x30($sp)
/* 12A0 */ lw     $t7, 0x2C($sp)
/* 12A4 */ lw     $t9, GOT_gDLL_curves($gp)
/* 12A8 */ lwc1   $f12, 0xC($a0)
/* 12AC */ lwc1   $f14, 0x10($a0)
/* 12B0 */ lw     $a2, 0x14($a0)
/* 12B4 */ addiu  $t6, $zero, 0x1
/* 12B8 */ sw     $t6, 0x10($sp)
/* 12BC */ lb     $t8, 0x338($t7)
/* 12C0 */ lw     $t9, 0x0($t9)
/* 12C4 */ addiu  $a3, $sp, 0x30
/* 12C8 */ sw     $t8, 0x14($sp)
/* 12CC */ lw     $t0, 0x0($t9)
/* 12D0 */ lw     $t9, 0x14($t0)  # gDLL_curves[4]
/* 12D4 */ jalr   $t9
/* 12D8 */ nop
/* 12DC */ lw     $t1, 0x2C($sp)
/* 12E0 */ lw     $gp, 0x20($sp)
/* 12E4 */ sw     $v0, 0x330($t1)
/* 12E8 */ lw     $ra, 0x24($sp)
/* 12EC */ jr     $ra
/* 12F0 */ addiu  $sp, $sp, 0x28

# Pushes the stick to the curve point; goes on to the next one when near.
# export 15
glabel objfsaFollowCurve
/* 12F4 */ lui    $gp, 0x0
/* 12F8 */ ori    $gp, $gp, 0x0
/* 12FC */ nop
/* 1300 */ addiu  $sp, $sp, -0x28
/* 1304 */ sw     $s0, 0x1C($sp)
/* 1308 */ or     $s0, $a1, $zero
/* 130C */ sw     $ra, 0x24($sp)
/* 1310 */ sw     $gp, 0x20($sp)
/* 1314 */ sw     $a0, 0x28($sp)
/* 1318 */ sw     $a2, 0x30($sp)
/* 131C */ sw     $a3, 0x34($sp)
/* 1320 */ lw     $a2, 0x330($s0)
/* 1324 */ addiu  $at, $zero, -0x1
/* 1328 */ bne    $a2, $at, .L133C
/* 132C */ nop
/* 1330 */ mtc1   $zero, $f4
/* 1334 */ b      .L13D0
/* 1338 */ swc1   $f4, 0x2B4($s0)
.L133C:
/* 133C */ lw     $t6, GOT_gDLL_curves($gp)
/* 1340 */ or     $a0, $a2, $zero
/* 1344 */ lw     $t6, 0x0($t6)
/* 1348 */ lw     $t7, 0x0($t6)
/* 134C */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 1350 */ jalr   $t9
/* 1354 */ nop
/* 1358 */ lw     $gp, 0x20($sp)
/* 135C */ bnez   $v0, .L1370
/* 1360 */ or     $v1, $v0, $zero
/* 1364 */ mtc1   $zero, $f6
/* 1368 */ b      .L13D0
/* 136C */ swc1   $f6, 0x2B4($s0)
.L1370:
/* 1370 */ lw     $t9, GOT_objfsaStickToPoint($gp)
/* 1374 */ lwc1   $f8, 0x30($sp)
/* 1378 */ lw     $a2, 0x8($v1)
/* 137C */ lw     $a3, 0x10($v1)
/* 1380 */ addiu  $t8, $zero, 0x1
/* 1384 */ sw     $t8, 0x14($sp)
/* 1388 */ lw     $a0, 0x28($sp)
/* 138C */ or     $a1, $s0, $zero
/* 1390 */ jalr   $t9
/* 1394 */ swc1   $f8, 0x10($sp)
/* 1398 */ lui    $at, 0x41A0
/* 139C */ mtc1   $at, $f16
/* 13A0 */ lwc1   $f10, 0x2B4($s0)
/* 13A4 */ lw     $gp, 0x20($sp)
/* 13A8 */ c.lt.s $f10, $f16
/* 13AC */ nop
/* 13B0 */ bc1fl  .L13D4
/* 13B4 */ lw     $ra, 0x24($sp)
/* 13B8 */ lw     $t9, GOT_objfsaEmptyExport22($gp)
/* 13BC */ or     $a0, $s0, $zero
/* 13C0 */ or     $a1, $zero, $zero
/* 13C4 */ jalr   $t9
/* 13C8 */ nop
/* 13CC */ lw     $gp, 0x20($sp)
.L13D0:
/* 13D0 */ lw     $ra, 0x24($sp)
.L13D4:
/* 13D4 */ lw     $s0, 0x1C($sp)
/* 13D8 */ addiu  $sp, $sp, 0x28
/* 13DC */ jr     $ra
/* 13E0 */ nop

# does nothing; objfsaFollowCurve calls it
# export 22
glabel objfsaEmptyExport22
/* 13E4 */ sw     $a0, 0x0($sp)
/* 13E8 */ sw     $a1, 0x4($sp)
/* 13EC */ jr     $ra
/* 13F0 */ nop

# Speed of the object from the direction and strength of the stick.
# export 16
glabel objfsaStickToSpeed
/* 13F4 */ lui    $gp, 0x0
/* 13F8 */ ori    $gp, $gp, 0x0
/* 13FC */ nop
/* 1400 */ addiu  $sp, $sp, -0x38
/* 1404 */ sw     $s1, 0x1C($sp)
/* 1408 */ sw     $s0, 0x18($sp)
/* 140C */ or     $s0, $a0, $zero
/* 1410 */ or     $s1, $a1, $zero
/* 1414 */ sw     $ra, 0x24($sp)
/* 1418 */ sw     $gp, 0x20($sp)
/* 141C */ sw     $a2, 0x40($sp)
/* 1420 */ sw     $a3, 0x44($sp)
/* 1424 */ lb     $t6, 0x340($s1)
/* 1428 */ lw     $t8, GOT_bss($gp)
/* 142C */ ori    $t7, $t6, 0x1
/* 1430 */ sb     $t7, 0x340($s1)
/* 1434 */ lb     $t8, %lo(bss_1C)($t8)
/* 1438 */ bnel   $t8, $zero, .L14FC
/* 143C */ lb     $t9, 0x340($s1)
/* 1440 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1444 */ lw     $a0, GOT_bss($gp)
/* 1448 */ jalr   $t9
/* 144C */ lh     $a0, %lo(bss_4)($a0)
/* 1450 */ lwc1   $f6, 0x290($s1)
/* 1454 */ neg.s  $f4, $f0
/* 1458 */ lwc1   $f10, 0x44($sp)
/* 145C */ mul.s  $f8, $f4, $f6
/* 1460 */ lw     $gp, 0x20($sp)
/* 1464 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1468 */ lw     $a0, GOT_bss($gp)
/* 146C */ mul.s  $f12, $f8, $f10
/* 1470 */ lh     $a0, %lo(bss_4)($a0)
/* 1474 */ jalr   $t9
/* 1478 */ swc1   $f12, 0x34($sp)
/* 147C */ lw     $gp, 0x20($sp)
/* 1480 */ lwc1   $f2, 0x290($s1)
/* 1484 */ neg.s  $f18, $f0
/* 1488 */ lw     $at, GOT_ro($gp)
/* 148C */ mul.s  $f4, $f18, $f2
/* 1490 */ lwc1   $f6, 0x44($sp)
/* 1494 */ lwc1   $f8, %lo(ro_10)($at)
/* 1498 */ lwc1   $f12, 0x34($sp)
/* 149C */ c.lt.s $f2, $f8
/* 14A0 */ mul.s  $f14, $f4, $f6
/* 14A4 */ bc1fl  .L14BC
/* 14A8 */ lwc1   $f0, 0x24($s0)
/* 14AC */ mtc1   $zero, $f12
/* 14B0 */ mtc1   $zero, $f14
/* 14B4 */ nop
/* 14B8 */ lwc1   $f0, 0x24($s0)
.L14BC:
/* 14BC */ lwc1   $f16, 0x40($sp)
/* 14C0 */ lwc1   $f4, 0x2B0($s1)
/* 14C4 */ sub.s  $f10, $f12, $f0
/* 14C8 */ lwc1   $f2, 0x2C($s0)
/* 14CC */ mul.s  $f18, $f10, $f16
/* 14D0 */ sub.s  $f10, $f14, $f2
/* 14D4 */ div.s  $f6, $f18, $f4
/* 14D8 */ mul.s  $f18, $f10, $f16
/* 14DC */ add.s  $f8, $f0, $f6
/* 14E0 */ swc1   $f8, 0x24($s0)
/* 14E4 */ lwc1   $f4, 0x2B0($s1)
/* 14E8 */ div.s  $f6, $f18, $f4
/* 14EC */ add.s  $f8, $f2, $f6
/* 14F0 */ b      .L1504
/* 14F4 */ swc1   $f8, 0x2C($s0)
/* 14F8 */ lb     $t9, 0x340($s1)
.L14FC:
/* 14FC */ andi   $t0, $t9, 0xFFFE
/* 1500 */ sb     $t0, 0x340($s1)
.L1504:
/* 1504 */ lwc1   $f0, 0x24($s0)
/* 1508 */ lwc1   $f2, 0x2C($s0)
/* 150C */ lw     $t9, GOT_sqrtf($gp)
/* 1510 */ mul.s  $f10, $f0, $f0
/* 1514 */ nop
/* 1518 */ mul.s  $f18, $f2, $f2
/* 151C */ jalr   $t9
/* 1520 */ add.s  $f12, $f10, $f18
/* 1524 */ lw     $gp, 0x20($sp)
/* 1528 */ swc1   $f0, 0x28C($s1)
/* 152C */ mtc1   $zero, $f2
/* 1530 */ lw     $at, GOT_ro($gp)
/* 1534 */ lwc1   $f4, %lo(ro_14)($at)
/* 1538 */ c.lt.s $f0, $f4
/* 153C */ nop
/* 1540 */ bc1f   .L1554
/* 1544 */ nop
/* 1548 */ swc1   $f2, 0x28C($s1)
/* 154C */ swc1   $f2, 0x24($s0)
/* 1550 */ swc1   $f2, 0x2C($s0)
.L1554:
/* 1554 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1558 */ lh     $a0, 0x0($s0)
/* 155C */ jalr   $t9
/* 1560 */ nop
/* 1564 */ lw     $gp, 0x20($sp)
/* 1568 */ lh     $a0, 0x0($s0)
/* 156C */ swc1   $f0, 0x2C($sp)
/* 1570 */ lw     $t9, GOT_sinCosF_B($gp)
/* 1574 */ jalr   $t9
/* 1578 */ nop
/* 157C */ lwc1   $f6, 0x24($s0)
/* 1580 */ lwc1   $f2, 0x2C($sp)
/* 1584 */ lwc1   $f10, 0x2C($s0)
/* 1588 */ mul.s  $f8, $f6, $f0
/* 158C */ lw     $gp, 0x20($sp)
/* 1590 */ mul.s  $f18, $f10, $f2
/* 1594 */ sub.s  $f4, $f8, $f18
/* 1598 */ swc1   $f4, 0x27C($s1)
/* 159C */ lwc1   $f6, 0x2C($s0)
/* 15A0 */ lwc1   $f18, 0x24($s0)
/* 15A4 */ neg.s  $f10, $f6
/* 15A8 */ mul.s  $f8, $f10, $f0
/* 15AC */ nop
/* 15B0 */ mul.s  $f4, $f18, $f2
/* 15B4 */ sub.s  $f6, $f8, $f4
/* 15B8 */ swc1   $f6, 0x278($s1)
/* 15BC */ lw     $ra, 0x24($sp)
/* 15C0 */ lw     $s0, 0x18($sp)
/* 15C4 */ lw     $s1, 0x1C($sp)
/* 15C8 */ jr     $ra
/* 15CC */ addiu  $sp, $sp, 0x38

# Sets speeds of object and state record to 0.
# export 17
glabel objfsaClearSpeed
/* 15D0 */ lui    $gp, 0x0
/* 15D4 */ ori    $gp, $gp, 0x0
/* 15D8 */ nop
/* 15DC */ mtc1   $zero, $f0
/* 15E0 */ nop
/* 15E4 */ swc1   $f0, 0x24($a0)
/* 15E8 */ swc1   $f0, 0x2C($a0)
/* 15EC */ swc1   $f0, 0x28C($a1)
/* 15F0 */ swc1   $f0, 0x278($a1)
/* 15F4 */ swc1   $f0, 0x27C($a1)
/* 15F8 */ jr     $ra
/* 15FC */ nop

# sets the forward and backward animation for objfsaWalkAnim
# export 18
glabel objfsaSetWalkAnims
/* 1600 */ lui    $gp, 0x0
/* 1604 */ ori    $gp, $gp, 0x0
/* 1608 */ nop
/* 160C */ sw     $a0, 0x0($sp)
/* 1610 */ sw     $a1, 0x4($sp)
/* 1614 */ lw     $at, GOT_bss($gp)
/* 1618 */ sw     $a2, %lo(bss_14)($at)
/* 161C */ lw     $at, GOT_bss($gp)
/* 1620 */ sw     $a3, %lo(bss_18)($at)
/* 1624 */ jr     $ra
/* 1628 */ nop

# Forward or backward animation by the speed, blended with a side one.
# export 19
glabel objfsaWalkAnim
/* 162C */ lui    $gp, 0x0
/* 1630 */ ori    $gp, $gp, 0x0
/* 1634 */ nop
/* 1638 */ addiu  $sp, $sp, -0x38
/* 163C */ sw     $s0, 0x14($sp)
/* 1640 */ or     $s0, $a1, $zero
/* 1644 */ sw     $ra, 0x1C($sp)
/* 1648 */ sw     $gp, 0x18($sp)
/* 164C */ sw     $a2, 0x40($sp)
/* 1650 */ sw     $a3, 0x44($sp)
/* 1654 */ lw     $t6, GOT_bss($gp)
/* 1658 */ lb     $t6, %lo(bss_1C)($t6)
/* 165C */ beql   $t6, $zero, .L1814
/* 1660 */ lw     $ra, 0x1C($sp)
/* 1664 */ lwc1   $f2, 0x278($s0)
/* 1668 */ mtc1   $zero, $f4
/* 166C */ nop
/* 1670 */ c.lt.s $f4, $f2
/* 1674 */ nop
/* 1678 */ bc1fl  .L16C0
/* 167C */ mtc1   $zero, $f6
/* 1680 */ lw     $a1, GOT_bss($gp)
/* 1684 */ lh     $t7, 0xA0($a0)
/* 1688 */ lw     $a1, %lo(bss_14)($a1)
/* 168C */ beql   $a1, $t7, .L16C0
/* 1690 */ mtc1   $zero, $f6
/* 1694 */ lw     $t9, GOT_objSetAnim($gp)
/* 1698 */ lw     $a2, 0x98($a0)
/* 169C */ sw     $a0, 0x38($sp)
/* 16A0 */ jalr   $t9
/* 16A4 */ or     $a3, $zero, $zero
/* 16A8 */ lw     $gp, 0x18($sp)
/* 16AC */ lw     $a0, 0x38($sp)
/* 16B0 */ sb     $zero, 0x33A($s0)
/* 16B4 */ b      .L170C
/* 16B8 */ lwc1   $f2, 0x278($s0)
/* 16BC */ mtc1   $zero, $f6
.L16C0:
/* 16C0 */ nop
/* 16C4 */ c.lt.s $f2, $f6
/* 16C8 */ nop
/* 16CC */ bc1f   .L170C
/* 16D0 */ nop
/* 16D4 */ lw     $a1, GOT_bss($gp)
/* 16D8 */ lh     $t8, 0xA0($a0)
/* 16DC */ lw     $a1, %lo(bss_18)($a1)
/* 16E0 */ beq    $a1, $t8, .L170C
/* 16E4 */ nop
/* 16E8 */ lw     $t9, GOT_objSetAnim($gp)
/* 16EC */ lw     $a2, 0x98($a0)
/* 16F0 */ sw     $a0, 0x38($sp)
/* 16F4 */ jalr   $t9
/* 16F8 */ or     $a3, $zero, $zero
/* 16FC */ lw     $gp, 0x18($sp)
/* 1700 */ lw     $a0, 0x38($sp)
/* 1704 */ sb     $zero, 0x33A($s0)
/* 1708 */ lwc1   $f2, 0x278($s0)
.L170C:
/* 170C */ mul.s  $f8, $f2, $f2
/* 1710 */ lwc1   $f0, 0x27C($s0)
/* 1714 */ lw     $t9, GOT_sqrtf($gp)
/* 1718 */ sw     $a0, 0x38($sp)
/* 171C */ mul.s  $f10, $f0, $f0
/* 1720 */ jalr   $t9
/* 1724 */ add.s  $f12, $f8, $f10
/* 1728 */ lw     $gp, 0x18($sp)
/* 172C */ mfc1   $a1, $f0
/* 1730 */ lw     $a0, 0x38($sp)
/* 1734 */ lw     $t9, GOT_objCalcAnimSpeed($gp)
/* 1738 */ addiu  $a2, $sp, 0x34
/* 173C */ swc1   $f0, 0x30($sp)
/* 1740 */ jalr   $t9
/* 1744 */ nop
/* 1748 */ lw     $gp, 0x18($sp)
/* 174C */ lw     $a0, 0x38($sp)
/* 1750 */ beqz   $v0, .L1760
/* 1754 */ lwc1   $f2, 0x30($sp)
/* 1758 */ lwc1   $f16, 0x34($sp)
/* 175C */ swc1   $f16, 0x298($s0)
.L1760:
/* 1760 */ mtc1   $zero, $f18
/* 1764 */ nop
/* 1768 */ c.eq.s $f2, $f18
/* 176C */ nop
/* 1770 */ bc1tl  .L178C
/* 1774 */ mtc1   $zero, $f8
/* 1778 */ lwc1   $f4, 0x27C($s0)
/* 177C */ div.s  $f6, $f4, $f2
/* 1780 */ b      .L1794
/* 1784 */ swc1   $f6, 0x34($sp)
/* 1788 */ mtc1   $zero, $f8
.L178C:
/* 178C */ nop
/* 1790 */ swc1   $f8, 0x34($sp)
.L1794:
/* 1794 */ lw     $at, GOT_ro($gp)
/* 1798 */ lwc1   $f10, 0x34($sp)
/* 179C */ mtc1   $zero, $f6
/* 17A0 */ lwc1   $f16, %lo(ro_18)($at)
/* 17A4 */ mul.s  $f18, $f10, $f16
/* 17A8 */ trunc.w.s $f4, $f18
/* 17AC */ mfc1   $v0, $f4
/* 17B0 */ nop
/* 17B4 */ bgez   $v0, .L17C0
/* 17B8 */ or     $a2, $v0, $zero
/* 17BC */ negu   $a2, $v0
.L17C0:
/* 17C0 */ slti   $at, $a2, 0x400
/* 17C4 */ bnel   $at, $zero, .L17D4
/* 17C8 */ lwc1   $f8, 0x27C($s0)
/* 17CC */ addiu  $a2, $zero, 0x3FF
/* 17D0 */ lwc1   $f8, 0x27C($s0)
.L17D4:
/* 17D4 */ c.lt.s $f6, $f8
/* 17D8 */ nop
/* 17DC */ bc1f   .L17FC
/* 17E0 */ nop
/* 17E4 */ lw     $t9, GOT_objSetBlendAnim($gp)
/* 17E8 */ lw     $a1, 0x44($sp)
/* 17EC */ jalr   $t9
/* 17F0 */ nop
/* 17F4 */ b      .L1810
/* 17F8 */ lw     $gp, 0x18($sp)
.L17FC:
/* 17FC */ lw     $t9, GOT_objSetBlendAnim($gp)
/* 1800 */ lw     $a1, 0x40($sp)
/* 1804 */ jalr   $t9
/* 1808 */ nop
/* 180C */ lw     $gp, 0x18($sp)
.L1810:
/* 1810 */ lw     $ra, 0x1C($sp)
.L1814:
/* 1814 */ lw     $s0, 0x14($sp)
/* 1818 */ addiu  $sp, $sp, 0x38
/* 181C */ jr     $ra
/* 1820 */ nop

# Plays an effect of a DLL several times.
# export 20
glabel objfsaPlayModgfx
/* 1824 */ lui    $gp, 0x0
/* 1828 */ ori    $gp, $gp, 0x0
/* 182C */ nop
/* 1830 */ addiu  $sp, $sp, -0x40
/* 1834 */ sw     $s2, 0x28($sp)
/* 1838 */ sw     $s0, 0x20($sp)
/* 183C */ or     $s0, $a3, $zero
/* 1840 */ or     $s2, $a0, $zero
/* 1844 */ sw     $ra, 0x3C($sp)
/* 1848 */ sw     $gp, 0x38($sp)
/* 184C */ sw     $s5, 0x34($sp)
/* 1850 */ sw     $s4, 0x30($sp)
/* 1854 */ sw     $s3, 0x2C($sp)
/* 1858 */ sw     $s1, 0x24($sp)
/* 185C */ sw     $a1, 0x44($sp)
/* 1860 */ lw     $t9, GOT_dllLoad($gp)
/* 1864 */ addiu  $a0, $a2, 0x1000
/* 1868 */ andi   $t6, $a0, 0xFFFF
/* 186C */ or     $a0, $t6, $zero
/* 1870 */ jalr   $t9
/* 1874 */ addiu  $a1, $zero, 0x1
/* 1878 */ lw     $gp, 0x38($sp)
/* 187C */ beqz   $s0, .L1940
/* 1880 */ or     $s3, $v0, $zero
/* 1884 */ addiu  $s5, $zero, 0x2
/* 1888 */ addiu  $s4, $zero, 0x1
/* 188C */ lw     $s1, 0x54($sp)
.L1890:
/* 1890 */ bnez   $s1, .L18C8
/* 1894 */ addiu  $t7, $zero, -0x1
/* 1898 */ sw     $t7, 0x10($sp)
/* 189C */ sw     $zero, 0x14($sp)
/* 18A0 */ lw     $t8, 0x0($s3)
/* 18A4 */ or     $a0, $s2, $zero
/* 18A8 */ or     $a1, $zero, $zero
/* 18AC */ lw     $t9, 0x4($t8)
/* 18B0 */ or     $a2, $zero, $zero
/* 18B4 */ addiu  $a3, $zero, 0x1
/* 18B8 */ jalr   $t9
/* 18BC */ nop
/* 18C0 */ b      .L1934
/* 18C4 */ lw     $gp, 0x38($sp)
.L18C8:
/* 18C8 */ bne    $s1, $s4, .L1900
/* 18CC */ addiu  $t0, $zero, -0x1
/* 18D0 */ sw     $t0, 0x10($sp)
/* 18D4 */ sw     $zero, 0x14($sp)
/* 18D8 */ lw     $t1, 0x0($s3)
/* 18DC */ or     $a0, $s2, $zero
/* 18E0 */ or     $a1, $zero, $zero
/* 18E4 */ lw     $t9, 0x4($t1)
/* 18E8 */ or     $a2, $zero, $zero
/* 18EC */ addiu  $a3, $zero, 0x2
/* 18F0 */ jalr   $t9
/* 18F4 */ nop
/* 18F8 */ b      .L1934
/* 18FC */ lw     $gp, 0x38($sp)
.L1900:
/* 1900 */ bne    $s1, $s5, .L1934
/* 1904 */ addiu  $t2, $zero, -0x1
/* 1908 */ sw     $t2, 0x10($sp)
/* 190C */ sw     $zero, 0x14($sp)
/* 1910 */ lw     $t3, 0x0($s3)
/* 1914 */ or     $a0, $s2, $zero
/* 1918 */ or     $a1, $zero, $zero
/* 191C */ lw     $t9, 0x4($t3)
/* 1920 */ or     $a2, $zero, $zero
/* 1924 */ addiu  $a3, $zero, 0x4
/* 1928 */ jalr   $t9
/* 192C */ nop
/* 1930 */ lw     $gp, 0x38($sp)
.L1934:
/* 1934 */ addiu  $s0, $s0, -0x1
/* 1938 */ bnez   $s0, .L1890
/* 193C */ nop
.L1940:
/* 1940 */ lw     $t9, GOT_dllFree($gp)
/* 1944 */ or     $a0, $s3, $zero
/* 1948 */ jalr   $t9
/* 194C */ nop
/* 1950 */ lw     $gp, 0x38($sp)
/* 1954 */ lw     $ra, 0x3C($sp)
/* 1958 */ lw     $s0, 0x20($sp)
/* 195C */ lw     $s1, 0x24($sp)
/* 1960 */ lw     $s2, 0x28($sp)
/* 1964 */ lw     $s3, 0x2C($sp)
/* 1968 */ lw     $s4, 0x30($sp)
/* 196C */ lw     $s5, 0x34($sp)
/* 1970 */ jr     $ra
/* 1974 */ addiu  $sp, $sp, 0x40

# Starts a particle effect several times.
# export 21
glabel objfsaPlayPartfx
/* 1978 */ lui    $gp, 0x0
/* 197C */ ori    $gp, $gp, 0x0
/* 1980 */ nop
/* 1984 */ addiu  $sp, $sp, -0x40
/* 1988 */ sw     $s4, 0x2C($sp)
/* 198C */ sw     $s3, 0x28($sp)
/* 1990 */ sw     $s0, 0x1C($sp)
/* 1994 */ or     $s0, $a0, $zero
/* 1998 */ or     $s3, $a3, $zero
/* 199C */ or     $s4, $a2, $zero
/* 19A0 */ sw     $ra, 0x3C($sp)
/* 19A4 */ sw     $gp, 0x38($sp)
/* 19A8 */ sw     $s6, 0x34($sp)
/* 19AC */ sw     $s5, 0x30($sp)
/* 19B0 */ sw     $s2, 0x24($sp)
/* 19B4 */ sw     $s1, 0x20($sp)
/* 19B8 */ sw     $a1, 0x44($sp)
/* 19BC */ beql   $s3, $zero, .L1AA0
/* 19C0 */ lw     $ra, 0x3C($sp)
/* 19C4 */ beqz   $s0, .L1A9C
/* 19C8 */ addiu  $s6, $zero, 0x2
/* 19CC */ addiu  $s5, $zero, 0x1
/* 19D0 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 19D4 */ lw     $s1, 0x50($sp)
.L19D8:
/* 19D8 */ bnez   $s1, .L1A14
/* 19DC */ addiu  $t6, $zero, -0x1
/* 19E0 */ lw     $t7, 0x0($s2)
/* 19E4 */ sw     $t6, 0x10($sp)
/* 19E8 */ sw     $zero, 0x14($sp)
/* 19EC */ lw     $t8, 0x0($t7)
/* 19F0 */ or     $a0, $s0, $zero
/* 19F4 */ or     $a1, $s4, $zero
/* 19F8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 19FC */ or     $a2, $zero, $zero
/* 1A00 */ addiu  $a3, $zero, 0x2
/* 1A04 */ jalr   $t9
/* 1A08 */ nop
/* 1A0C */ b      .L1A88
/* 1A10 */ lw     $gp, 0x38($sp)
.L1A14:
/* 1A14 */ bne    $s1, $s5, .L1A50
/* 1A18 */ addiu  $t0, $zero, -0x1
/* 1A1C */ lw     $t1, 0x0($s2)
/* 1A20 */ sw     $t0, 0x10($sp)
/* 1A24 */ sw     $zero, 0x14($sp)
/* 1A28 */ lw     $t2, 0x0($t1)
/* 1A2C */ or     $a0, $s0, $zero
/* 1A30 */ or     $a1, $s4, $zero
/* 1A34 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 1A38 */ or     $a2, $zero, $zero
/* 1A3C */ addiu  $a3, $zero, 0x2
/* 1A40 */ jalr   $t9
/* 1A44 */ nop
/* 1A48 */ b      .L1A88
/* 1A4C */ lw     $gp, 0x38($sp)
.L1A50:
/* 1A50 */ bne    $s1, $s6, .L1A88
/* 1A54 */ addiu  $t3, $zero, -0x1
/* 1A58 */ lw     $t4, 0x0($s2)
/* 1A5C */ sw     $t3, 0x10($sp)
/* 1A60 */ sw     $zero, 0x14($sp)
/* 1A64 */ lw     $t5, 0x0($t4)
/* 1A68 */ or     $a0, $s0, $zero
/* 1A6C */ or     $a1, $s4, $zero
/* 1A70 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 1A74 */ or     $a2, $zero, $zero
/* 1A78 */ addiu  $a3, $zero, 0x4
/* 1A7C */ jalr   $t9
/* 1A80 */ nop
/* 1A84 */ lw     $gp, 0x38($sp)
.L1A88:
/* 1A88 */ addiu  $s3, $s3, -0x1
/* 1A8C */ beql   $s3, $zero, .L1AA0
/* 1A90 */ lw     $ra, 0x3C($sp)
/* 1A94 */ bnez   $s0, .L19D8
/* 1A98 */ nop
.L1A9C:
/* 1A9C */ lw     $ra, 0x3C($sp)
.L1AA0:
/* 1AA0 */ lw     $s0, 0x1C($sp)
/* 1AA4 */ lw     $s1, 0x20($sp)
/* 1AA8 */ lw     $s2, 0x24($sp)
/* 1AAC */ lw     $s3, 0x28($sp)
/* 1AB0 */ lw     $s4, 0x2C($sp)
/* 1AB4 */ lw     $s5, 0x30($sp)
/* 1AB8 */ lw     $s6, 0x34($sp)
/* 1ABC */ jr     $ra
/* 1AC0 */ addiu  $sp, $sp, 0x40

# Strength and angle of the stick, and the angle to the object.
glabel objfsaReadStick
/* 1AC4 */ lui    $gp, 0x0
/* 1AC8 */ ori    $gp, $gp, 0x0
/* 1ACC */ nop
/* 1AD0 */ addiu  $sp, $sp, -0x20
/* 1AD4 */ sw     $ra, 0x1C($sp)
/* 1AD8 */ sw     $gp, 0x18($sp)
/* 1ADC */ sw     $a0, 0x20($sp)
/* 1AE0 */ lwc1   $f0, 0x288($a1)
/* 1AE4 */ lwc1   $f2, 0x284($a1)
/* 1AE8 */ lwc1   $f4, 0x290($a1)
/* 1AEC */ mul.s  $f6, $f0, $f0
/* 1AF0 */ swc1   $f4, 0x294($a1)
/* 1AF4 */ mul.s  $f8, $f2, $f2
/* 1AF8 */ lw     $t9, GOT_sqrtf($gp)
/* 1AFC */ sw     $a1, 0x24($sp)
/* 1B00 */ jalr   $t9
/* 1B04 */ add.s  $f12, $f6, $f8
/* 1B08 */ lui    $at, 0x4282
/* 1B0C */ mtc1   $at, $f2
/* 1B10 */ lw     $a1, 0x24($sp)
/* 1B14 */ lw     $gp, 0x18($sp)
/* 1B18 */ c.lt.s $f2, $f0
/* 1B1C */ swc1   $f0, 0x290($a1)
/* 1B20 */ bc1fl  .L1B30
/* 1B24 */ lwc1   $f10, 0x290($a1)
/* 1B28 */ swc1   $f2, 0x290($a1)
/* 1B2C */ lwc1   $f10, 0x290($a1)
.L1B30:
/* 1B30 */ lwc1   $f14, 0x284($a1)
/* 1B34 */ lwc1   $f12, 0x288($a1)
/* 1B38 */ div.s  $f16, $f10, $f2
/* 1B3C */ neg.s  $f14, $f14
/* 1B40 */ swc1   $f16, 0x290($a1)
/* 1B44 */ lw     $t9, GOT_arctan2f($gp)
/* 1B48 */ sw     $a1, 0x24($sp)
/* 1B4C */ jalr   $t9
/* 1B50 */ nop
/* 1B54 */ lw     $gp, 0x18($sp)
/* 1B58 */ lw     $a1, 0x24($sp)
/* 1B5C */ lw     $t9, 0x20($sp)
/* 1B60 */ lw     $a0, GOT_bss($gp)
/* 1B64 */ ori    $at, $zero, 0x8001
/* 1B68 */ addiu  $a0, $a0, %lo(bss_4)
/* 1B6C */ sh     $v0, 0x0($a0)
/* 1B70 */ lh     $t6, 0x0($a0)
/* 1B74 */ lh     $t7, 0x324($a1)
/* 1B78 */ subu   $t8, $t6, $t7
/* 1B7C */ sh     $t8, 0x0($a0)
/* 1B80 */ lh     $t0, 0x0($t9)
/* 1B84 */ lh     $v1, 0x0($a0)
/* 1B88 */ andi   $t1, $t0, 0xFFFF
/* 1B8C */ subu   $v1, $v1, $t1
/* 1B90 */ slt    $at, $v1, $at
/* 1B94 */ bnez   $at, .L1BA8
/* 1B98 */ addiu  $t0, $zero, 0x4
/* 1B9C */ lui    $at, 0xFFFF
/* 1BA0 */ ori    $at, $at, 0x1
/* 1BA4 */ addu   $v1, $v1, $at
.L1BA8:
/* 1BA8 */ slti   $at, $v1, -0x8000
/* 1BAC */ beqz   $at, .L1BB8
/* 1BB0 */ ori    $at, $zero, 0xFFFF
/* 1BB4 */ addu   $v1, $v1, $at
.L1BB8:
/* 1BB8 */ mtc1   $v1, $f18
/* 1BBC */ lw     $at, GOT_ro($gp)
/* 1BC0 */ cvt.s.w $f4, $f18
/* 1BC4 */ lwc1   $f6, %lo(ro_1C)($at)
/* 1BC8 */ div.s  $f8, $f4, $f6
/* 1BCC */ trunc.w.s $f10, $f8
/* 1BD0 */ mfc1   $t3, $f10
/* 1BD4 */ bgez   $v1, .L1BEC
/* 1BD8 */ sh     $t3, 0x32A($a1)
/* 1BDC */ lh     $t4, 0x32A($a1)
/* 1BE0 */ negu   $t5, $t4
/* 1BE4 */ b      .L1BF4
/* 1BE8 */ sh     $t5, 0x328($a1)
.L1BEC:
/* 1BEC */ lh     $t6, 0x32A($a1)
/* 1BF0 */ sh     $t6, 0x328($a1)
.L1BF4:
/* 1BF4 */ lw     $at, GOT_ro($gp)
/* 1BF8 */ lwc1   $f16, 0x290($a1)
/* 1BFC */ negu   $t7, $v1
/* 1C00 */ lwc1   $f18, %lo(ro_20)($at)
/* 1C04 */ ori    $t8, $zero, 0x8000
/* 1C08 */ subu   $a0, $t8, $t7
/* 1C0C */ c.lt.s $f16, $f18
/* 1C10 */ addiu  $v0, $a0, 0x2000
/* 1C14 */ bc1f   .L1C24
/* 1C18 */ nop
/* 1C1C */ b      .L1C60
/* 1C20 */ sb     $zero, 0x33F($a1)
.L1C24:
/* 1C24 */ bgez   $v0, .L1C30
/* 1C28 */ ori    $at, $zero, 0xFFFF
/* 1C2C */ addu   $v0, $v0, $at
.L1C30:
/* 1C30 */ lui    $at, 0x1
/* 1C34 */ slt    $at, $v0, $at
/* 1C38 */ bnez   $at, .L1C48
/* 1C3C */ lui    $at, 0xFFFF
/* 1C40 */ ori    $at, $at, 0x1
/* 1C44 */ addu   $v0, $v0, $at
.L1C48:
/* 1C48 */ bgez   $v0, .L1C58
/* 1C4C */ sra    $t9, $v0, 14
/* 1C50 */ addiu  $at, $v0, 0x3FFF
/* 1C54 */ sra    $t9, $at, 14
.L1C58:
/* 1C58 */ subu   $t1, $t0, $t9
/* 1C5C */ sb     $t1, 0x33F($a1)
.L1C60:
/* 1C60 */ lw     $ra, 0x1C($sp)
/* 1C64 */ addiu  $sp, $sp, 0x20
/* 1C68 */ jr     $ra
/* 1C6C */ nop

# Pull to the ground, speed from the local axes, then moves the object.
glabel objfsaMove
/* 1C70 */ lui    $gp, 0x0
/* 1C74 */ ori    $gp, $gp, 0x0
/* 1C78 */ nop
/* 1C7C */ addiu  $sp, $sp, -0xA0
/* 1C80 */ sw     $s1, 0x2C($sp)
/* 1C84 */ sw     $s0, 0x28($sp)
/* 1C88 */ mtc1   $a2, $f12
/* 1C8C */ or     $s0, $a0, $zero
/* 1C90 */ or     $s1, $a1, $zero
/* 1C94 */ sw     $ra, 0x34($sp)
/* 1C98 */ sw     $gp, 0x30($sp)
/* 1C9C */ lw     $v0, 0x0($s1)
/* 1CA0 */ sll    $t6, $v0, 6
/* 1CA4 */ bltz   $t6, .L1E1C
/* 1CA8 */ sll    $t7, $v0, 10
/* 1CAC */ bltz   $t7, .L1CDC
/* 1CB0 */ addiu  $a0, $sp, 0x48
/* 1CB4 */ lw     $at, GOT_ro($gp)
/* 1CB8 */ lwc1   $f4, 0x28($s0)
/* 1CBC */ lwc1   $f6, %lo(ro_24)($at)
/* 1CC0 */ mul.s  $f8, $f4, $f6
/* 1CC4 */ swc1   $f8, 0x28($s0)
/* 1CC8 */ lwc1   $f16, 0x29C($s1)
/* 1CCC */ lwc1   $f10, 0x28($s0)
/* 1CD0 */ mul.s  $f18, $f16, $f12
/* 1CD4 */ sub.s  $f4, $f10, $f18
/* 1CD8 */ swc1   $f4, 0x28($s0)
.L1CDC:
/* 1CDC */ lb     $v0, 0x340($s1)
/* 1CE0 */ lui    $at, 0x3F80
/* 1CE4 */ addiu  $a1, $sp, 0x88
/* 1CE8 */ andi   $t8, $v0, 0x1
/* 1CEC */ beqz   $t8, .L1CFC
/* 1CF0 */ andi   $t9, $v0, 0x4
/* 1CF4 */ beql   $t9, $zero, .L1DE4
/* 1CF8 */ lwc1   $f8, 0x24($s0)
.L1CFC:
/* 1CFC */ lh     $t0, 0x0($s0)
/* 1D00 */ mtc1   $zero, $f0
/* 1D04 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1D08 */ sh     $t0, 0x88($sp)
/* 1D0C */ lh     $t1, 0x2($s0)
/* 1D10 */ mtc1   $at, $f6
/* 1D14 */ sh     $zero, 0x8C($sp)
/* 1D18 */ swc1   $f12, 0xA8($sp)
/* 1D1C */ swc1   $f0, 0x94($sp)
/* 1D20 */ swc1   $f0, 0x98($sp)
/* 1D24 */ swc1   $f0, 0x9C($sp)
/* 1D28 */ sh     $t1, 0x8A($sp)
/* 1D2C */ jalr   $t9
/* 1D30 */ swc1   $f6, 0x90($sp)
/* 1D34 */ lw     $t2, 0x0($s1)
/* 1D38 */ lw     $gp, 0x30($sp)
/* 1D3C */ addiu  $a0, $sp, 0x48
/* 1D40 */ sll    $t3, $t2, 15
/* 1D44 */ bgez   $t3, .L1D90
/* 1D48 */ lwc1   $f12, 0xA8($sp)
/* 1D4C */ lwc1   $f8, 0x278($s1)
/* 1D50 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1D54 */ lw     $a1, 0x27C($s1)
/* 1D58 */ neg.s  $f16, $f8
/* 1D5C */ lw     $a2, 0x280($s1)
/* 1D60 */ mfc1   $a3, $f16
/* 1D64 */ addiu  $t4, $sp, 0x40
/* 1D68 */ addiu  $t5, $s0, 0x28
/* 1D6C */ addiu  $t6, $sp, 0x3C
/* 1D70 */ sw     $t6, 0x18($sp)
/* 1D74 */ sw     $t5, 0x14($sp)
/* 1D78 */ sw     $t4, 0x10($sp)
/* 1D7C */ jalr   $t9
/* 1D80 */ swc1   $f12, 0xA8($sp)
/* 1D84 */ lw     $gp, 0x30($sp)
/* 1D88 */ b      .L1DD0
/* 1D8C */ lwc1   $f12, 0xA8($sp)
.L1D90:
/* 1D90 */ lwc1   $f10, 0x278($s1)
/* 1D94 */ lw     $a1, 0x27C($s1)
/* 1D98 */ addiu  $t9, $sp, 0x3C
/* 1D9C */ sw     $t9, 0x18($sp)
/* 1DA0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1DA4 */ neg.s  $f18, $f10
/* 1DA8 */ addiu  $t7, $sp, 0x40
/* 1DAC */ mfc1   $a3, $f18
/* 1DB0 */ addiu  $t8, $sp, 0x44
/* 1DB4 */ sw     $t8, 0x14($sp)
/* 1DB8 */ sw     $t7, 0x10($sp)
/* 1DBC */ swc1   $f12, 0xA8($sp)
/* 1DC0 */ jalr   $t9
/* 1DC4 */ addiu  $a2, $zero, 0x0
/* 1DC8 */ lw     $gp, 0x30($sp)
/* 1DCC */ lwc1   $f12, 0xA8($sp)
.L1DD0:
/* 1DD0 */ lwc1   $f4, 0x40($sp)
/* 1DD4 */ swc1   $f4, 0x24($s0)
/* 1DD8 */ lwc1   $f6, 0x3C($sp)
/* 1DDC */ swc1   $f6, 0x2C($s0)
/* 1DE0 */ lwc1   $f8, 0x24($s0)
.L1DE4:
/* 1DE4 */ lwc1   $f10, 0x28($s0)
/* 1DE8 */ lwc1   $f4, 0x2C($s0)
/* 1DEC */ mul.s  $f16, $f8, $f12
/* 1DF0 */ lw     $t9, GOT_objMove($gp)
/* 1DF4 */ or     $a0, $s0, $zero
/* 1DF8 */ mul.s  $f18, $f10, $f12
/* 1DFC */ nop
/* 1E00 */ mul.s  $f6, $f4, $f12
/* 1E04 */ mfc1   $a1, $f16
/* 1E08 */ mfc1   $a2, $f18
/* 1E0C */ mfc1   $a3, $f6
/* 1E10 */ jalr   $t9
/* 1E14 */ nop
/* 1E18 */ lw     $gp, 0x30($sp)
.L1E1C:
/* 1E1C */ lw     $ra, 0x34($sp)
/* 1E20 */ lw     $s0, 0x28($sp)
/* 1E24 */ lw     $s1, 0x2C($sp)
/* 1E28 */ jr     $ra
/* 1E2C */ addiu  $sp, $sp, 0xA0

# Three axes of the object in the world.
glabel objfsaMakeAxes
/* 1E30 */ lui    $gp, 0x0
/* 1E34 */ ori    $gp, $gp, 0x0
/* 1E38 */ nop
/* 1E3C */ addiu  $sp, $sp, -0x90
/* 1E40 */ mtc1   $zero, $f0
/* 1E44 */ sw     $ra, 0x2C($sp)
/* 1E48 */ sw     $gp, 0x28($sp)
/* 1E4C */ sw     $a1, 0x94($sp)
/* 1E50 */ or     $a2, $a0, $zero
/* 1E54 */ lh     $t6, 0x0($a2)
/* 1E58 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 1E5C */ lui    $at, 0x3F80
/* 1E60 */ sh     $t6, 0x38($sp)
/* 1E64 */ lh     $t7, 0x2($a2)
/* 1E68 */ mtc1   $at, $f4
/* 1E6C */ addiu  $a0, $sp, 0x50
/* 1E70 */ sh     $t7, 0x3A($sp)
/* 1E74 */ lh     $t8, 0x4($a2)
/* 1E78 */ swc1   $f0, 0x44($sp)
/* 1E7C */ swc1   $f0, 0x48($sp)
/* 1E80 */ swc1   $f0, 0x4C($sp)
/* 1E84 */ addiu  $a1, $sp, 0x38
/* 1E88 */ swc1   $f4, 0x40($sp)
/* 1E8C */ jalr   $t9
/* 1E90 */ sh     $t8, 0x3C($sp)
/* 1E94 */ lw     $t9, 0x94($sp)
/* 1E98 */ lw     $gp, 0x28($sp)
/* 1E9C */ mtc1   $zero, $f0
/* 1EA0 */ lw     $v0, 0x274($t9)
/* 1EA4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1EA8 */ mfc1   $a1, $f0
/* 1EAC */ addiu  $t0, $v0, 0x4
/* 1EB0 */ addiu  $t1, $v0, 0x8
/* 1EB4 */ mfc1   $a2, $f0
/* 1EB8 */ sw     $t1, 0x18($sp)
/* 1EBC */ sw     $t0, 0x14($sp)
/* 1EC0 */ addiu  $a0, $sp, 0x50
/* 1EC4 */ lui    $a3, 0x3F80
/* 1EC8 */ jalr   $t9
/* 1ECC */ sw     $v0, 0x10($sp)
/* 1ED0 */ lw     $t2, 0x94($sp)
/* 1ED4 */ lw     $gp, 0x28($sp)
/* 1ED8 */ mtc1   $zero, $f0
/* 1EDC */ lw     $v0, 0x274($t2)
/* 1EE0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1EE4 */ mfc1   $a1, $f0
/* 1EE8 */ addiu  $t3, $v0, 0xC
/* 1EEC */ addiu  $t4, $v0, 0x10
/* 1EF0 */ addiu  $t5, $v0, 0x14
/* 1EF4 */ mfc1   $a3, $f0
/* 1EF8 */ sw     $t5, 0x18($sp)
/* 1EFC */ sw     $t4, 0x14($sp)
/* 1F00 */ sw     $t3, 0x10($sp)
/* 1F04 */ addiu  $a0, $sp, 0x50
/* 1F08 */ jalr   $t9
/* 1F0C */ lui    $a2, 0x3F80
/* 1F10 */ lw     $t6, 0x94($sp)
/* 1F14 */ lw     $gp, 0x28($sp)
/* 1F18 */ mtc1   $zero, $f0
/* 1F1C */ lw     $v0, 0x274($t6)
/* 1F20 */ addiu  $a0, $sp, 0x50
/* 1F24 */ mfc1   $a2, $f0
/* 1F28 */ addiu  $t9, $v0, 0x20
/* 1F2C */ sw     $t9, 0x18($sp)
/* 1F30 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1F34 */ addiu  $t7, $v0, 0x18
/* 1F38 */ addiu  $t8, $v0, 0x1C
/* 1F3C */ mfc1   $a3, $f0
/* 1F40 */ sw     $t8, 0x14($sp)
/* 1F44 */ sw     $t7, 0x10($sp)
/* 1F48 */ jalr   $t9
/* 1F4C */ lui    $a1, 0x3F80
/* 1F50 */ lw     $gp, 0x28($sp)
/* 1F54 */ lw     $ra, 0x2C($sp)
/* 1F58 */ addiu  $sp, $sp, 0x90
/* 1F5C */ jr     $ra
/* 1F60 */ nop

# Stick values that lead to a point.
# export 5
glabel objfsaStickToPoint
/* 1F64 */ lui    $gp, 0x0
/* 1F68 */ ori    $gp, $gp, 0x0
/* 1F6C */ nop
/* 1F70 */ addiu  $sp, $sp, -0x28
/* 1F74 */ sw     $ra, 0x1C($sp)
/* 1F78 */ sw     $gp, 0x18($sp)
/* 1F7C */ sw     $a2, 0x30($sp)
/* 1F80 */ sw     $a3, 0x34($sp)
/* 1F84 */ lw     $t6, 0x0($a1)
/* 1F88 */ lui    $at, 0xFFEF
/* 1F8C */ ori    $at, $at, 0xFFFF
/* 1F90 */ and    $t7, $t6, $at
/* 1F94 */ sw     $t7, 0x0($a1)
/* 1F98 */ lwc1   $f6, 0x30($sp)
/* 1F9C */ lwc1   $f4, 0xC($a0)
/* 1FA0 */ lwc1   $f10, 0x34($sp)
/* 1FA4 */ lwc1   $f8, 0x14($a0)
/* 1FA8 */ sub.s  $f2, $f4, $f6
/* 1FAC */ lw     $t9, GOT_sqrtf($gp)
/* 1FB0 */ sw     $a1, 0x2C($sp)
/* 1FB4 */ sub.s  $f14, $f8, $f10
/* 1FB8 */ mul.s  $f4, $f2, $f2
/* 1FBC */ swc1   $f2, 0x24($sp)
/* 1FC0 */ mul.s  $f6, $f14, $f14
/* 1FC4 */ swc1   $f14, 0x20($sp)
/* 1FC8 */ jalr   $t9
/* 1FCC */ add.s  $f12, $f4, $f6
/* 1FD0 */ lw     $a1, 0x2C($sp)
/* 1FD4 */ lui    $at, 0x4282
/* 1FD8 */ mtc1   $at, $f18
/* 1FDC */ lw     $gp, 0x18($sp)
/* 1FE0 */ lwc1   $f2, 0x24($sp)
/* 1FE4 */ lwc1   $f14, 0x20($sp)
/* 1FE8 */ lui    $at, 0x4170
/* 1FEC */ swc1   $f0, 0x2B4($a1)
/* 1FF0 */ mtc1   $at, $f8
/* 1FF4 */ lwc1   $f12, 0x2B4($a1)
/* 1FF8 */ lui    $at, 0x4040
/* 1FFC */ mov.s  $f16, $f18
/* 2000 */ c.lt.s $f12, $f8
/* 2004 */ nop
/* 2008 */ bc1fl  .L2030
/* 200C */ c.lt.s $f16, $f0
/* 2010 */ mtc1   $at, $f10
/* 2014 */ lw     $at, GOT_ro($gp)
/* 2018 */ lwc1   $f4, 0x28C($a1)
/* 201C */ mul.s  $f16, $f12, $f10
/* 2020 */ lwc1   $f6, %lo(ro_28)($at)
/* 2024 */ mul.s  $f8, $f4, $f6
/* 2028 */ swc1   $f8, 0x28C($a1)
/* 202C */ c.lt.s $f16, $f0
.L2030:
/* 2030 */ lui    $at, 0xC282
/* 2034 */ bc1fl  .L204C
/* 2038 */ lwc1   $f12, 0x38($sp)
/* 203C */ div.s  $f12, $f0, $f16
/* 2040 */ div.s  $f2, $f2, $f12
/* 2044 */ div.s  $f14, $f14, $f12
/* 2048 */ lwc1   $f12, 0x38($sp)
.L204C:
/* 204C */ neg.s  $f10, $f14
/* 2050 */ mul.s  $f0, $f2, $f12
/* 2054 */ mtc1   $at, $f2
/* 2058 */ mul.s  $f4, $f10, $f12
/* 205C */ swc1   $f0, 0x288($a1)
/* 2060 */ c.lt.s $f18, $f0
/* 2064 */ swc1   $f4, 0x284($a1)
/* 2068 */ bc1fl  .L2078
/* 206C */ lwc1   $f6, 0x288($a1)
/* 2070 */ swc1   $f18, 0x288($a1)
/* 2074 */ lwc1   $f6, 0x288($a1)
.L2078:
/* 2078 */ c.lt.s $f6, $f2
/* 207C */ nop
/* 2080 */ bc1fl  .L2090
/* 2084 */ lwc1   $f0, 0x284($a1)
/* 2088 */ swc1   $f2, 0x288($a1)
/* 208C */ lwc1   $f0, 0x284($a1)
.L2090:
/* 2090 */ c.lt.s $f18, $f0
/* 2094 */ nop
/* 2098 */ bc1fl  .L20AC
/* 209C */ c.lt.s $f0, $f2
/* 20A0 */ swc1   $f18, 0x284($a1)
/* 20A4 */ lwc1   $f0, 0x284($a1)
/* 20A8 */ c.lt.s $f0, $f2
.L20AC:
/* 20AC */ nop
/* 20B0 */ bc1fl  .L20C0
/* 20B4 */ lw     $ra, 0x1C($sp)
/* 20B8 */ swc1   $f2, 0x284($a1)
/* 20BC */ lw     $ra, 0x1C($sp)
.L20C0:
/* 20C0 */ addiu  $sp, $sp, 0x28
/* 20C4 */ jr     $ra
/* 20C8 */ nop

# As objfsaStickToPoint, but stops within a range.
# export 6
glabel objfsaStickToPointRange
/* 20CC */ lui    $gp, 0x0
/* 20D0 */ ori    $gp, $gp, 0x0
/* 20D4 */ nop
/* 20D8 */ addiu  $sp, $sp, -0x28
/* 20DC */ sw     $ra, 0x1C($sp)
/* 20E0 */ sw     $gp, 0x18($sp)
/* 20E4 */ sw     $a2, 0x30($sp)
/* 20E8 */ sw     $a3, 0x34($sp)
/* 20EC */ lwc1   $f4, 0xC($a0)
/* 20F0 */ lwc1   $f6, 0x30($sp)
/* 20F4 */ lwc1   $f8, 0x14($a0)
/* 20F8 */ lwc1   $f10, 0x34($sp)
/* 20FC */ sub.s  $f2, $f4, $f6
/* 2100 */ lw     $t9, GOT_sqrtf($gp)
/* 2104 */ sw     $a1, 0x2C($sp)
/* 2108 */ sub.s  $f14, $f8, $f10
/* 210C */ mul.s  $f16, $f2, $f2
/* 2110 */ swc1   $f2, 0x24($sp)
/* 2114 */ mul.s  $f18, $f14, $f14
/* 2118 */ swc1   $f14, 0x20($sp)
/* 211C */ jalr   $t9
/* 2120 */ add.s  $f12, $f16, $f18
/* 2124 */ mtc1   $zero, $f12
/* 2128 */ lw     $a1, 0x2C($sp)
/* 212C */ lw     $gp, 0x18($sp)
/* 2130 */ c.eq.s $f0, $f12
/* 2134 */ lwc1   $f2, 0x24($sp)
/* 2138 */ lwc1   $f14, 0x20($sp)
/* 213C */ swc1   $f0, 0x2B4($a1)
/* 2140 */ bc1t   .L2150
/* 2144 */ lwc1   $f4, 0x38($sp)
/* 2148 */ div.s  $f2, $f2, $f0
/* 214C */ div.s  $f14, $f14, $f0
.L2150:
/* 2150 */ lwc1   $f6, 0x3C($sp)
/* 2154 */ lwc1   $f10, 0x2B4($a1)
/* 2158 */ lwc1   $f0, 0x40($sp)
/* 215C */ add.s  $f8, $f4, $f6
/* 2160 */ c.lt.s $f8, $f10
/* 2164 */ nop
/* 2168 */ bc1f   .L2188
/* 216C */ nop
/* 2170 */ mul.s  $f16, $f2, $f0
/* 2174 */ neg.s  $f18, $f14
/* 2178 */ mul.s  $f4, $f18, $f0
/* 217C */ swc1   $f16, 0x288($a1)
/* 2180 */ b      .L21A4
/* 2184 */ swc1   $f4, 0x284($a1)
.L2188:
/* 2188 */ lw     $at, GOT_ro($gp)
/* 218C */ lwc1   $f6, 0x28C($a1)
/* 2190 */ lwc1   $f8, %lo(ro_2C)($at)
/* 2194 */ swc1   $f12, 0x288($a1)
/* 2198 */ swc1   $f12, 0x284($a1)
/* 219C */ mul.s  $f10, $f6, $f8
/* 21A0 */ swc1   $f10, 0x28C($a1)
.L21A4:
/* 21A4 */ lui    $at, 0x4282
/* 21A8 */ mtc1   $at, $f2
/* 21AC */ lwc1   $f0, 0x288($a1)
/* 21B0 */ lui    $at, 0xC282
/* 21B4 */ mtc1   $at, $f12
/* 21B8 */ c.lt.s $f2, $f0
/* 21BC */ nop
/* 21C0 */ bc1fl  .L21D4
/* 21C4 */ c.lt.s $f0, $f12
/* 21C8 */ swc1   $f2, 0x288($a1)
/* 21CC */ lwc1   $f0, 0x288($a1)
/* 21D0 */ c.lt.s $f0, $f12
.L21D4:
/* 21D4 */ nop
/* 21D8 */ bc1fl  .L21E8
/* 21DC */ lwc1   $f0, 0x284($a1)
/* 21E0 */ swc1   $f12, 0x288($a1)
/* 21E4 */ lwc1   $f0, 0x284($a1)
.L21E8:
/* 21E8 */ c.lt.s $f2, $f0
/* 21EC */ nop
/* 21F0 */ bc1fl  .L2204
/* 21F4 */ c.lt.s $f0, $f12
/* 21F8 */ swc1   $f2, 0x284($a1)
/* 21FC */ lwc1   $f0, 0x284($a1)
/* 2200 */ c.lt.s $f0, $f12
.L2204:
/* 2204 */ nop
/* 2208 */ bc1fl  .L2218
/* 220C */ lw     $ra, 0x1C($sp)
/* 2210 */ swc1   $f12, 0x284($a1)
/* 2214 */ lw     $ra, 0x1C($sp)
.L2218:
/* 2218 */ addiu  $sp, $sp, 0x28
/* 221C */ jr     $ra
/* 2220 */ nop
/* 2224 */ nop
/* 2228 */ nop
/* 222C */ nop

dll_rodata
ro_0:
    .word 0x461C4000  # 10000f
ro_4:
    .word 0x461C4000  # 10000f
ro_8:
    .word 0x3DCCCCCD  # 0.1f
ro_C:
    .word 0x3DCCCCCD  # 0.1f
ro_10:
    .word 0x3CA3D70A  # 0.02f
ro_14:
    .word 0x3D23D70A  # 0.04f
ro_18:
    .word 0x447FC000  # 1023f
ro_1C:
    .word 0x43360A3D  # 182.04f
ro_20:
    .word 0x3D4CCCCD  # 0.05f
ro_24:
    .word 0x3F7851EC  # 0.97f
ro_28:
    .word 0x3F666666  # 0.9f
ro_2C:
    .word 0x3F666666  # 0.9f

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x1
bss_1: .space 0x1
bss_2: .space 0x2
bss_4: .space 0x4
bss_8: .space 0x4
bss_C: .space 0x4
bss_10: .space 0x4
bss_14: .space 0x4
bss_18: .space 0x4
bss_1C: .space 0x4
