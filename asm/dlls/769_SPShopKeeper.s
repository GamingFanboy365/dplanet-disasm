# DLL 769 (id 0x8230): SPShopKeeper (objects: SPShopKeeper)
# text 0x1F40, rodata 0xB0, data 0x20, bss 0x30
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   SPShopKeeper_ctor
dll_dtor   SPShopKeeper_dtor
dll_export SPShopKeeper_setup  # 0
dll_export SPShopKeeper_control  # 1
dll_export SPShopKeeper_update  # 2
dll_export SPShopKeeper_print  # 3
dll_export SPShopKeeper_free  # 4
dll_export SPShopKeeper_getModelFlags  # 5
dll_export SPShopKeeper_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import stackAlloc, 0x14
got_import menuSet, 0x18
got_import D_8008CA24, 0x1C
got_import objGetPlayer, 0x20
got_import objGetNearestType, 0x24
got_import D_8008C958, 0x28
got_import gDLL_objfsa, 0x2C
got_import objBlinkEyes, 0x30
got_import objDrawModel, 0x34
got_import stackFree, 0x38
got_import stackIsFull, 0x3C
got_import stackPush, 0x40
got_import stackIsEmpty, 0x44
got_import stackPop, 0x48
got_import gDLL_gameplay, 0x4C
got_import hitTrackHeightNearest, 0x50
got_import objNewPlacement, 0x54
got_import objSetupObject, 0x58
got_import sqrtf, 0x5C
got_import arctan2f, 0x60
got_import mathSinF, 0x64
got_import D_8008C950, 0x68
got_import menuRequest, 0x6C
got_import objAdvanceAnim, 0x70
got_import mapWarp, 0x74
got_import menuGetCurrent, 0x78
got_import menuGetDll, 0x7C
got_import gDLL_camcontrol, 0x80
got_import timerStart, 0x84
got_import timerPlaySound, 0x88
got_import bitTableSet, 0x8C
got_import mathFloor, 0x90
got_import gDLL_amseq2, 0x94
got_import joyGetStickSteps, 0x98
got_import joyGetPressed, 0x9C
got_import objFindTexture, 0xA0
got_import objSetAnim, 0xA4
got_import bitTableGet, 0xA8
got_import hitTrackGetHeights, 0xAC
got_import gDLL_animseq, 0xB0
got_import joyMaskButtons, 0xB4
got_import timerIsFinished, 0xB8
got_import timerStop, 0xBC
got_import gDLL_curves, 0xC0
dll_gp_relocs
    .word SPShopKeeper_fillStateTable
    .word SPShopKeeper_ctor
    .word SPShopKeeper_setup
    .word SPShopKeeper_control
    .word SPShopKeeper_print
    .word SPShopKeeper_free
    .word SPShopKeeper_pushState
    .word SPShopKeeper_popState
    .word SPShopKeeper_createScarabs
    .word SPShopKeeper_faceTarget
    .word SPShopKeeper_hover
    .word SPShopKeeper_seqCallback
    .word SPShopKeeper_seqEnd
    .word SPShopKeeper_seqCondition
    .word SPShopKeeper_showNumber
    .word SPShopKeeper_stateStart
    .word SPShopKeeper_stateCounter
    .word SPShopKeeper_stateOfferGame
    .word SPShopKeeper_stateScarabGame
    .word SPShopKeeper_stateGone
    .word SPShopKeeper_stateAppear
    .word SPShopKeeper_stateVanish
dll_data_relocs
dll_got_end

dll_text

# called by ctor: writes the 8 state functions into the table
glabel SPShopKeeper_fillStateTable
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
/* 002C */ lw     $t2, GOT_text($gp)
/* 0030 */ lw     $t3, GOT_text($gp)
/* 0034 */ lw     $t4, GOT_text($gp)
/* 0038 */ lw     $at, GOT_bss($gp)
/* 003C */ addiu  $t6, $t6, %lo(SPShopKeeper_stateStart)
/* 0040 */ addiu  $t7, $t7, %lo(SPShopKeeper_stateCounter)
/* 0044 */ addiu  $t8, $t8, %lo(SPShopKeeper_stateOfferGame)
/* 0048 */ addiu  $t9, $t9, %lo(SPShopKeeper_stateScarabGame)
/* 004C */ addiu  $t0, $t0, %lo(SPShopKeeper_stateGone)
/* 0050 */ addiu  $t1, $t1, %lo(SPShopKeeper_stateAppear)
/* 0054 */ addiu  $t2, $t2, %lo(SPShopKeeper_stateVanish)
/* 0058 */ addiu  $t3, $t3, %lo(SPShopKeeper_emptyState7)
/* 005C */ sw     $t6, 0x0($v0)
/* 0060 */ sw     $t7, 0x4($v0)
/* 0064 */ sw     $t8, 0x8($v0)
/* 0068 */ sw     $t9, 0xC($v0)
/* 006C */ sw     $t0, 0x10($v0)
/* 0070 */ sw     $t1, 0x14($v0)
/* 0074 */ sw     $t2, 0x18($v0)
/* 0078 */ sw     $t3, 0x1C($v0)
/* 007C */ addiu  $t4, $t4, %lo(SPShopKeeper_stateEmpty)
/* 0080 */ sw     $t4, %lo(bss_20)($at)
/* 0084 */ jr     $ra
/* 0088 */ nop

glabel SPShopKeeper_ctor
/* 008C */ lui    $gp, 0x0
/* 0090 */ ori    $gp, $gp, 0x0
/* 0094 */ nop
/* 0098 */ addiu  $sp, $sp, -0x20
/* 009C */ sw     $ra, 0x1C($sp)
/* 00A0 */ sw     $gp, 0x18($sp)
/* 00A4 */ sw     $a0, 0x20($sp)
/* 00A8 */ lw     $t9, GOT_text($gp)
/* 00AC */ addiu  $t9, $t9, %lo(SPShopKeeper_fillStateTable)
/* 00B0 */ jalr   $t9
/* 00B4 */ nop
/* 00B8 */ lw     $gp, 0x18($sp)
/* 00BC */ lw     $ra, 0x1C($sp)
/* 00C0 */ addiu  $sp, $sp, 0x20
/* 00C4 */ jr     $ra
/* 00C8 */ nop

glabel SPShopKeeper_dtor
/* 00CC */ sw     $a0, 0x0($sp)
/* 00D0 */ jr     $ra
/* 00D4 */ nop

# export 0
glabel SPShopKeeper_setup
/* 00D8 */ lui    $gp, 0x0
/* 00DC */ ori    $gp, $gp, 0x0
/* 00E0 */ nop
/* 00E4 */ addiu  $sp, $sp, -0x40
/* 00E8 */ sw     $s1, 0x24($sp)
/* 00EC */ or     $s1, $a0, $zero
/* 00F0 */ sw     $ra, 0x2C($sp)
/* 00F4 */ sw     $gp, 0x28($sp)
/* 00F8 */ sw     $s0, 0x20($sp)
/* 00FC */ sw     $a1, 0x44($sp)
/* 0100 */ sw     $a2, 0x48($sp)
/* 0104 */ lw     $t6, GOT_data($gp)
/* 0108 */ lw     $t7, GOT_data($gp)
/* 010C */ lw     $s0, 0xB8($s1)
/* 0110 */ lhu    $t6, %lo(data_C)($t6)
/* 0114 */ lhu    $t7, %lo(data_10)($t7)
/* 0118 */ lw     $t0, GOT_text($gp)
/* 011C */ sh     $t6, 0x38($sp)
/* 0120 */ sh     $t7, 0x34($sp)
/* 0124 */ lhu    $t8, 0xB0($s1)
/* 0128 */ lw     $v0, 0x64($s1)
/* 012C */ addiu  $t0, $t0, %lo(SPShopKeeper_seqCallback)
/* 0130 */ ori    $t9, $t8, 0x2000
/* 0134 */ sh     $t9, 0xB0($s1)
/* 0138 */ sw     $t0, 0xBC($s1)
/* 013C */ lw     $t1, 0x30($v0)
/* 0140 */ addiu  $a0, $zero, 0xF
/* 0144 */ addiu  $a1, $zero, 0x23
/* 0148 */ ori    $t2, $t1, 0x810
/* 014C */ sw     $t2, 0x30($v0)
/* 0150 */ lw     $t9, GOT_mathRnd($gp)
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x28($sp)
/* 0160 */ mtc1   $v0, $f4
/* 0164 */ addiu  $a0, $zero, 0x4
/* 0168 */ lw     $at, GOT_ro($gp)
/* 016C */ cvt.s.w $f6, $f4
/* 0170 */ addiu  $a1, $zero, 0x4
/* 0174 */ lwc1   $f8, %lo(ro_5C)($at)
/* 0178 */ mul.s  $f10, $f6, $f8
/* 017C */ swc1   $f10, 0x830($s0)
/* 0180 */ lw     $t9, GOT_stackAlloc($gp)
/* 0184 */ jalr   $t9
/* 0188 */ nop
/* 018C */ lw     $gp, 0x28($sp)
/* 0190 */ addiu  $t3, $zero, 0xFF
/* 0194 */ sw     $v0, 0x828($s0)
/* 0198 */ sb     $t3, 0x84A($s0)
/* 019C */ lw     $t9, GOT_menuSet($gp)
/* 01A0 */ addiu  $a0, $zero, 0x35
/* 01A4 */ jalr   $t9
/* 01A8 */ nop
/* 01AC */ lw     $gp, 0x28($sp)
/* 01B0 */ addiu  $t4, $zero, 0x2
/* 01B4 */ sw     $t4, 0x10($sp)
/* 01B8 */ lw     $t5, GOT_D_8008CA24($gp)
/* 01BC */ or     $a0, $s1, $zero
/* 01C0 */ addiu  $a1, $s0, 0x34C
/* 01C4 */ lw     $t5, 0x4($t5)
/* 01C8 */ addiu  $a2, $zero, -0x1C71
/* 01CC */ addiu  $a3, $zero, 0x3554
/* 01D0 */ lw     $t6, 0x0($t5)
/* 01D4 */ lw     $t9, 0xC($t6)
/* 01D8 */ jalr   $t9
/* 01DC */ nop
/* 01E0 */ lbu    $t7, 0x7F5($s0)
/* 01E4 */ lw     $gp, 0x28($sp)
/* 01E8 */ ori    $t8, $t7, 0x12
/* 01EC */ sb     $t8, 0x7F5($s0)
/* 01F0 */ lw     $ra, 0x2C($sp)
/* 01F4 */ lw     $s0, 0x20($sp)
/* 01F8 */ lw     $s1, 0x24($sp)
/* 01FC */ jr     $ra
/* 0200 */ addiu  $sp, $sp, 0x40

# export 1
glabel SPShopKeeper_control
/* 0204 */ lui    $gp, 0x0
/* 0208 */ ori    $gp, $gp, 0x0
/* 020C */ nop
/* 0210 */ addiu  $sp, $sp, -0x40
/* 0214 */ sw     $s1, 0x24($sp)
/* 0218 */ or     $s1, $a0, $zero
/* 021C */ sw     $ra, 0x2C($sp)
/* 0220 */ sw     $gp, 0x28($sp)
/* 0224 */ sw     $s0, 0x20($sp)
/* 0228 */ lw     $t9, GOT_objGetPlayer($gp)
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ lw     $gp, 0x28($sp)
/* 0238 */ lw     $s0, 0xB8($s1)
/* 023C */ or     $a3, $v0, $zero
/* 0240 */ lw     $at, GOT_ro($gp)
/* 0244 */ or     $a0, $s1, $zero
/* 0248 */ lwc1   $f4, %lo(ro_60)($at)
/* 024C */ swc1   $f4, 0x34($sp)
/* 0250 */ lbu    $t6, 0x848($s0)
/* 0254 */ andi   $t7, $t6, 0x4
/* 0258 */ beql   $t7, $zero, .L284
/* 025C */ lw     $t8, 0x50($s1)
/* 0260 */ lw     $t9, GOT_text($gp)
/* 0264 */ or     $a1, $v0, $zero
/* 0268 */ addiu  $a2, $zero, 0x1
/* 026C */ addiu  $t9, $t9, %lo(SPShopKeeper_faceTarget)
/* 0270 */ jalr   $t9
/* 0274 */ sw     $v0, 0x3C($sp)
/* 0278 */ lw     $gp, 0x28($sp)
/* 027C */ lw     $a3, 0x3C($sp)
/* 0280 */ lw     $t8, 0x50($s1)
.L284:
/* 0284 */ addiu  $a0, $zero, 0xA
/* 0288 */ lwc1   $f6, 0x4($t8)
/* 028C */ swc1   $f6, 0x8($s1)
/* 0290 */ lw     $t9, 0x82C($s0)
/* 0294 */ bnel   $t9, $zero, .L2C0
/* 0298 */ lw     $t0, 0x68($a3)
/* 029C */ lw     $t9, GOT_objGetNearestType($gp)
/* 02A0 */ or     $a1, $s1, $zero
/* 02A4 */ addiu  $a2, $sp, 0x34
/* 02A8 */ jalr   $t9
/* 02AC */ sw     $a3, 0x3C($sp)
/* 02B0 */ lw     $gp, 0x28($sp)
/* 02B4 */ lw     $a3, 0x3C($sp)
/* 02B8 */ sw     $v0, 0x82C($s0)
/* 02BC */ lw     $t0, 0x68($a3)
.L2C0:
/* 02C0 */ or     $a0, $a3, $zero
/* 02C4 */ lw     $t1, 0x0($t0)
/* 02C8 */ lw     $t9, 0x54($t1)
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x28($sp)
/* 02D8 */ sh     $v0, 0x83C($s0)
/* 02DC */ or     $a0, $s1, $zero
/* 02E0 */ lw     $t4, GOT_gDLL_objfsa($gp)
/* 02E4 */ lw     $t2, GOT_bss($gp)
/* 02E8 */ lw     $t3, GOT_bss($gp)
/* 02EC */ lw     $t4, 0x0($t4)
/* 02F0 */ lw     $at, GOT_D_8008C958($gp)
/* 02F4 */ addiu  $t2, $t2, %lo(bss_0)
/* 02F8 */ addiu  $t3, $t3, %lo(bss_20)
/* 02FC */ sw     $t3, 0x14($sp)
/* 0300 */ sw     $t2, 0x10($sp)
/* 0304 */ lw     $t5, 0x0($t4)
/* 0308 */ lwc1   $f0, 0x0($at)
/* 030C */ or     $a1, $s0, $zero
/* 0310 */ lw     $t9, 0x8($t5)  # gDLL_objfsa[1]
/* 0314 */ mfc1   $a2, $f0
/* 0318 */ mfc1   $a3, $f0
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x28($sp)
/* 0328 */ or     $a0, $s1, $zero
/* 032C */ addiu  $a1, $s0, 0x34C
/* 0330 */ lw     $t6, GOT_D_8008CA24($gp)
/* 0334 */ lw     $t6, 0x4($t6)
/* 0338 */ lw     $t7, 0x0($t6)
/* 033C */ lw     $t9, 0x4($t7)
/* 0340 */ jalr   $t9
/* 0344 */ nop
/* 0348 */ lw     $gp, 0x28($sp)
/* 034C */ or     $a0, $s1, $zero
/* 0350 */ addiu  $a1, $s0, 0x804
/* 0354 */ lw     $t9, GOT_objBlinkEyes($gp)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x28($sp)
/* 0364 */ lw     $ra, 0x2C($sp)
/* 0368 */ lw     $s0, 0x20($sp)
/* 036C */ lw     $s1, 0x24($sp)
/* 0370 */ jr     $ra
/* 0374 */ addiu  $sp, $sp, 0x40

# export 2
glabel SPShopKeeper_update
/* 0378 */ sw     $a0, 0x0($sp)
/* 037C */ jr     $ra
/* 0380 */ nop

# export 3
glabel SPShopKeeper_print
/* 0384 */ lui    $gp, 0x0
/* 0388 */ ori    $gp, $gp, 0x0
/* 038C */ nop
/* 0390 */ addiu  $sp, $sp, -0x30
/* 0394 */ sw     $ra, 0x24($sp)
/* 0398 */ sw     $gp, 0x20($sp)
/* 039C */ lw     $v0, 0xB8($a0)
/* 03A0 */ addiu  $at, $zero, 0x7
/* 03A4 */ lbu    $t6, 0x84A($v0)
/* 03A8 */ sb     $t6, 0x36($a0)
/* 03AC */ lh     $t7, 0x26C($v0)
/* 03B0 */ lb     $t8, 0x47($sp)
/* 03B4 */ beql   $t7, $at, .L41C
/* 03B8 */ lw     $ra, 0x24($sp)
/* 03BC */ beql   $t8, $zero, .L41C
/* 03C0 */ lw     $ra, 0x24($sp)
/* 03C4 */ lw     $t9, 0x40($sp)
/* 03C8 */ lui    $at, 0x3F80
/* 03CC */ mtc1   $at, $f4
/* 03D0 */ sw     $t9, 0x10($sp)
/* 03D4 */ lw     $t9, GOT_objDrawModel($gp)
/* 03D8 */ sw     $v0, 0x2C($sp)
/* 03DC */ sw     $a0, 0x30($sp)
/* 03E0 */ jalr   $t9
/* 03E4 */ swc1   $f4, 0x14($sp)
/* 03E8 */ lw     $gp, 0x20($sp)
/* 03EC */ lw     $v0, 0x2C($sp)
/* 03F0 */ lw     $a0, 0x30($sp)
/* 03F4 */ lw     $t0, GOT_D_8008CA24($gp)
/* 03F8 */ or     $a2, $zero, $zero
/* 03FC */ addiu  $a1, $v0, 0x34C
/* 0400 */ lw     $t0, 0x4($t0)
/* 0404 */ lw     $t1, 0x0($t0)
/* 0408 */ lw     $t9, 0x10($t1)
/* 040C */ jalr   $t9
/* 0410 */ nop
/* 0414 */ lw     $gp, 0x20($sp)
/* 0418 */ lw     $ra, 0x24($sp)
.L41C:
/* 041C */ addiu  $sp, $sp, 0x30
/* 0420 */ jr     $ra
/* 0424 */ nop

# export 4
glabel SPShopKeeper_free
/* 0428 */ lui    $gp, 0x0
/* 042C */ ori    $gp, $gp, 0x0
/* 0430 */ nop
/* 0434 */ addiu  $sp, $sp, -0x20
/* 0438 */ sw     $a1, 0x24($sp)
/* 043C */ or     $a1, $a0, $zero
/* 0440 */ sw     $ra, 0x1C($sp)
/* 0444 */ sw     $gp, 0x18($sp)
/* 0448 */ sw     $a0, 0x20($sp)
/* 044C */ lw     $t9, GOT_stackFree($gp)
/* 0450 */ lw     $v0, 0xB8($a1)
/* 0454 */ jalr   $t9
/* 0458 */ lw     $a0, 0x828($v0)
/* 045C */ lw     $gp, 0x18($sp)
/* 0460 */ lw     $ra, 0x1C($sp)
/* 0464 */ addiu  $sp, $sp, 0x20
/* 0468 */ jr     $ra
/* 046C */ nop

# export 5
glabel SPShopKeeper_getModelFlags
/* 0470 */ sw     $a0, 0x0($sp)
/* 0474 */ or     $v0, $zero, $zero
/* 0478 */ jr     $ra
/* 047C */ nop

# export 6
glabel SPShopKeeper_getStateSize
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ sw     $a1, 0x4($sp)
/* 0488 */ addiu  $v0, $zero, 0x84C
/* 048C */ jr     $ra
/* 0490 */ nop

# puts a state on the state stack unless it is full
glabel SPShopKeeper_pushState
/* 0494 */ lui    $gp, 0x0
/* 0498 */ ori    $gp, $gp, 0x0
/* 049C */ nop
/* 04A0 */ addiu  $sp, $sp, -0x20
/* 04A4 */ sw     $ra, 0x1C($sp)
/* 04A8 */ sw     $gp, 0x18($sp)
/* 04AC */ sw     $a0, 0x20($sp)
/* 04B0 */ sw     $a1, 0x24($sp)
/* 04B4 */ lw     $t9, GOT_stackIsFull($gp)
/* 04B8 */ lw     $a0, 0x20($sp)
/* 04BC */ jalr   $t9
/* 04C0 */ nop
/* 04C4 */ bnez   $v0, .L4E4
/* 04C8 */ lw     $gp, 0x18($sp)
/* 04CC */ lw     $t9, GOT_stackPush($gp)
/* 04D0 */ lw     $a0, 0x20($sp)
/* 04D4 */ addiu  $a1, $sp, 0x24
/* 04D8 */ jalr   $t9
/* 04DC */ nop
/* 04E0 */ lw     $gp, 0x18($sp)
.L4E4:
/* 04E4 */ lw     $ra, 0x1C($sp)
/* 04E8 */ addiu  $sp, $sp, 0x20
/* 04EC */ jr     $ra
/* 04F0 */ nop

# takes the state from the top of the stack, 0 if empty
glabel SPShopKeeper_popState
/* 04F4 */ lui    $gp, 0x0
/* 04F8 */ ori    $gp, $gp, 0x0
/* 04FC */ nop
/* 0500 */ addiu  $sp, $sp, -0x28
/* 0504 */ sw     $ra, 0x1C($sp)
/* 0508 */ sw     $gp, 0x18($sp)
/* 050C */ sw     $a0, 0x28($sp)
/* 0510 */ lw     $t9, GOT_stackIsEmpty($gp)
/* 0514 */ sw     $zero, 0x24($sp)
/* 0518 */ lw     $a0, 0x28($sp)
/* 051C */ jalr   $t9
/* 0520 */ nop
/* 0524 */ bnez   $v0, .L544
/* 0528 */ lw     $gp, 0x18($sp)
/* 052C */ lw     $t9, GOT_stackPop($gp)
/* 0530 */ lw     $a0, 0x28($sp)
/* 0534 */ addiu  $a1, $sp, 0x24
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lw     $gp, 0x18($sp)
.L544:
/* 0544 */ lw     $v0, 0x24($sp)
/* 0548 */ lw     $ra, 0x1C($sp)
/* 054C */ addiu  $sp, $sp, 0x28
/* 0550 */ jr     $ra
/* 0554 */ nop

# always 0; a removed test when the player comes in
glabel SPShopKeeper_emptyCheck1
/* 0558 */ or     $v0, $zero, $zero
/* 055C */ jr     $ra
/* 0560 */ nop

# always 0; second removed test when the player comes in
glabel SPShopKeeper_emptyCheck2
/* 0564 */ or     $v0, $zero, $zero
/* 0568 */ jr     $ra
/* 056C */ nop

# creates n scarabs and three quarters of n of the second kind
glabel SPShopKeeper_createScarabs
/* 0570 */ lui    $gp, 0x0
/* 0574 */ ori    $gp, $gp, 0x0
/* 0578 */ nop
/* 057C */ addiu  $sp, $sp, -0x58
/* 0580 */ sw     $s3, 0x28($sp)
/* 0584 */ sw     $s1, 0x20($sp)
/* 0588 */ or     $s1, $a0, $zero
/* 058C */ or     $s3, $a2, $zero
/* 0590 */ sw     $ra, 0x44($sp)
/* 0594 */ sw     $fp, 0x40($sp)
/* 0598 */ sw     $gp, 0x3C($sp)
/* 059C */ sw     $s7, 0x38($sp)
/* 05A0 */ sw     $s6, 0x34($sp)
/* 05A4 */ sw     $s5, 0x30($sp)
/* 05A8 */ sw     $s4, 0x2C($sp)
/* 05AC */ sw     $s2, 0x24($sp)
/* 05B0 */ sw     $s0, 0x1C($sp)
/* 05B4 */ sw     $a1, 0x5C($sp)
/* 05B8 */ lw     $t6, GOT_gDLL_gameplay($gp)
/* 05BC */ lb     $a0, 0xAC($s1)
/* 05C0 */ addiu  $a1, $zero, 0x6
/* 05C4 */ lw     $t6, 0x0($t6)
/* 05C8 */ addiu  $a2, $zero, 0x1
/* 05CC */ lw     $t7, 0x0($t6)
/* 05D0 */ lw     $t9, 0x50($t7)  # gDLL_gameplay[19]
/* 05D4 */ jalr   $t9
/* 05D8 */ nop
/* 05DC */ lw     $gp, 0x3C($sp)
/* 05E0 */ lw     $a1, 0xC($s1)
/* 05E4 */ lw     $a2, 0x10($s1)
/* 05E8 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 05EC */ lw     $a3, 0x14($s1)
/* 05F0 */ addiu  $t8, $sp, 0x4C
/* 05F4 */ sw     $t8, 0x10($sp)
/* 05F8 */ sw     $zero, 0x14($sp)
/* 05FC */ jalr   $t9
/* 0600 */ or     $a0, $s1, $zero
/* 0604 */ lw     $gp, 0x3C($sp)
/* 0608 */ blez   $s3, .L6D8
/* 060C */ or     $s2, $zero, $zero
/* 0610 */ addiu  $fp, $zero, 0x6
/* 0614 */ addiu  $s7, $zero, 0x10
/* 0618 */ addiu  $s6, $zero, 0xFF
/* 061C */ addiu  $s5, $zero, 0x1
.L620:
/* 0620 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0624 */ addiu  $a0, $zero, 0x24
/* 0628 */ addiu  $a1, $zero, 0x47F
/* 062C */ jalr   $t9
/* 0630 */ nop
/* 0634 */ lwc1   $f4, 0xC($s1)
/* 0638 */ lw     $gp, 0x3C($sp)
/* 063C */ or     $s0, $v0, $zero
/* 0640 */ swc1   $f4, 0x8($v0)
/* 0644 */ lwc1   $f6, 0x10($s1)
/* 0648 */ addiu  $a0, $zero, -0x80
/* 064C */ addiu  $a1, $zero, 0x7F
/* 0650 */ swc1   $f6, 0xC($v0)
/* 0654 */ lwc1   $f8, 0x14($s1)
/* 0658 */ swc1   $f8, 0x10($v0)
/* 065C */ lw     $t9, GOT_mathRnd($gp)
/* 0660 */ jalr   $t9
/* 0664 */ nop
/* 0668 */ lw     $gp, 0x3C($sp)
/* 066C */ sb     $v0, 0x18($s0)
/* 0670 */ lwc1   $f16, 0x4C($sp)
/* 0674 */ lwc1   $f10, 0x10($s1)
/* 0678 */ sb     $s5, 0x5($s0)
/* 067C */ sb     $s6, 0x7($s0)
/* 0680 */ sub.s  $f18, $f10, $f16
/* 0684 */ sb     $s7, 0x4($s0)
/* 0688 */ sb     $fp, 0x6($s0)
/* 068C */ or     $a0, $s0, $zero
/* 0690 */ trunc.w.s $f4, $f18
/* 0694 */ addiu  $a1, $zero, 0x5
/* 0698 */ addiu  $a3, $zero, -0x1
/* 069C */ mfc1   $t1, $f4
/* 06A0 */ nop
/* 06A4 */ sh     $t1, 0x1A($s0)
/* 06A8 */ lw     $t2, 0x5C($sp)
/* 06AC */ lw     $t3, 0x82C($t2)
/* 06B0 */ sw     $t3, 0x14($s0)
/* 06B4 */ lw     $t9, GOT_objSetupObject($gp)
/* 06B8 */ lw     $t4, 0x30($s1)
/* 06BC */ lb     $a2, 0xAC($s1)
/* 06C0 */ jalr   $t9
/* 06C4 */ sw     $t4, 0x10($sp)
/* 06C8 */ addiu  $s2, $s2, 0x1
/* 06CC */ bne    $s2, $s3, .L620
/* 06D0 */ lw     $gp, 0x3C($sp)
/* 06D4 */ or     $s2, $zero, $zero
.L6D8:
/* 06D8 */ sra    $t5, $s3, 1
/* 06DC */ sra    $t6, $s3, 2
/* 06E0 */ addu   $s3, $t5, $t6
/* 06E4 */ addiu  $s5, $zero, 0x1
/* 06E8 */ addiu  $s6, $zero, 0xFF
/* 06EC */ addiu  $s7, $zero, 0x10
/* 06F0 */ blez   $s3, .L7B4
/* 06F4 */ addiu  $fp, $zero, 0x6
/* 06F8 */ addiu  $s4, $zero, 0x1
.L6FC:
/* 06FC */ lw     $t9, GOT_objNewPlacement($gp)
/* 0700 */ addiu  $a0, $zero, 0x24
/* 0704 */ addiu  $a1, $zero, 0x47F
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ lwc1   $f6, 0xC($s1)
/* 0714 */ lw     $gp, 0x3C($sp)
/* 0718 */ or     $s0, $v0, $zero
/* 071C */ swc1   $f6, 0x8($v0)
/* 0720 */ lwc1   $f8, 0x10($s1)
/* 0724 */ addiu  $a0, $zero, -0x80
/* 0728 */ addiu  $a1, $zero, 0x7F
/* 072C */ swc1   $f8, 0xC($v0)
/* 0730 */ lwc1   $f10, 0x14($s1)
/* 0734 */ swc1   $f10, 0x10($v0)
/* 0738 */ lw     $t9, GOT_mathRnd($gp)
/* 073C */ jalr   $t9
/* 0740 */ nop
/* 0744 */ lw     $gp, 0x3C($sp)
/* 0748 */ sb     $v0, 0x18($s0)
/* 074C */ lwc1   $f18, 0x4C($sp)
/* 0750 */ lwc1   $f16, 0x10($s1)
/* 0754 */ sb     $s5, 0x5($s0)
/* 0758 */ sb     $s6, 0x7($s0)
/* 075C */ sub.s  $f4, $f16, $f18
/* 0760 */ sb     $s7, 0x4($s0)
/* 0764 */ sb     $fp, 0x6($s0)
/* 0768 */ sb     $s4, 0x19($s0)
/* 076C */ trunc.w.s $f6, $f4
/* 0770 */ or     $a0, $s0, $zero
/* 0774 */ addiu  $a1, $zero, 0x5
/* 0778 */ addiu  $a3, $zero, -0x1
/* 077C */ mfc1   $t9, $f6
/* 0780 */ nop
/* 0784 */ sh     $t9, 0x1A($s0)
/* 0788 */ lw     $t8, 0x5C($sp)
/* 078C */ lw     $t0, 0x82C($t8)
/* 0790 */ sw     $t0, 0x14($s0)
/* 0794 */ lw     $t9, GOT_objSetupObject($gp)
/* 0798 */ lw     $t1, 0x30($s1)
/* 079C */ lb     $a2, 0xAC($s1)
/* 07A0 */ jalr   $t9
/* 07A4 */ sw     $t1, 0x10($sp)
/* 07A8 */ addiu  $s2, $s2, 0x1
/* 07AC */ bne    $s2, $s3, .L6FC
/* 07B0 */ lw     $gp, 0x3C($sp)
.L7B4:
/* 07B4 */ lw     $ra, 0x44($sp)
/* 07B8 */ lw     $s0, 0x1C($sp)
/* 07BC */ lw     $s1, 0x20($sp)
/* 07C0 */ lw     $s2, 0x24($sp)
/* 07C4 */ lw     $s3, 0x28($sp)
/* 07C8 */ lw     $s4, 0x2C($sp)
/* 07CC */ lw     $s5, 0x30($sp)
/* 07D0 */ lw     $s6, 0x34($sp)
/* 07D4 */ lw     $s7, 0x38($sp)
/* 07D8 */ lw     $fp, 0x40($sp)
/* 07DC */ jr     $ra
/* 07E0 */ addiu  $sp, $sp, 0x58

# turns to an object, at once or slowly; returns the distance
glabel SPShopKeeper_faceTarget
/* 07E4 */ lui    $gp, 0x0
/* 07E8 */ ori    $gp, $gp, 0x0
/* 07EC */ nop
/* 07F0 */ addiu  $sp, $sp, -0x38
/* 07F4 */ sw     $ra, 0x24($sp)
/* 07F8 */ sw     $gp, 0x20($sp)
/* 07FC */ sdc1   $f20, 0x18($sp)
/* 0800 */ sw     $a2, 0x40($sp)
/* 0804 */ lwc1   $f4, 0xC($a1)
/* 0808 */ lwc1   $f6, 0xC($a0)
/* 080C */ lwc1   $f8, 0x14($a1)
/* 0810 */ lwc1   $f10, 0x14($a0)
/* 0814 */ sub.s  $f20, $f4, $f6
/* 0818 */ lw     $t9, GOT_sqrtf($gp)
/* 081C */ sw     $a0, 0x38($sp)
/* 0820 */ sub.s  $f14, $f8, $f10
/* 0824 */ mul.s  $f16, $f20, $f20
/* 0828 */ nop
/* 082C */ mul.s  $f18, $f14, $f14
/* 0830 */ swc1   $f14, 0x2C($sp)
/* 0834 */ jalr   $t9
/* 0838 */ add.s  $f12, $f16, $f18
/* 083C */ mtc1   $zero, $f4
/* 0840 */ lui    $at, 0x4120
/* 0844 */ mtc1   $at, $f6
/* 0848 */ c.eq.s $f0, $f4
/* 084C */ lw     $gp, 0x20($sp)
/* 0850 */ lw     $a0, 0x38($sp)
/* 0854 */ lwc1   $f14, 0x2C($sp)
/* 0858 */ bc1t   .L868
/* 085C */ mov.s  $f2, $f0
/* 0860 */ div.s  $f20, $f20, $f0
/* 0864 */ div.s  $f14, $f14, $f0
.L868:
/* 0868 */ c.lt.s $f6, $f0
/* 086C */ nop
/* 0870 */ bc1fl  .L940
/* 0874 */ mov.s  $f0, $f2
/* 0878 */ lw     $t9, GOT_arctan2f($gp)
/* 087C */ mov.s  $f12, $f20
/* 0880 */ sw     $a0, 0x38($sp)
/* 0884 */ jalr   $t9
/* 0888 */ swc1   $f2, 0x34($sp)
/* 088C */ lw     $t6, 0x40($sp)
/* 0890 */ lw     $gp, 0x20($sp)
/* 0894 */ lw     $a0, 0x38($sp)
/* 0898 */ beqz   $t6, .L8A8
/* 089C */ lwc1   $f2, 0x34($sp)
/* 08A0 */ b      .L93C
/* 08A4 */ sh     $v0, 0x0($a0)
.L8A8:
/* 08A8 */ lh     $a1, 0x0($a0)
/* 08AC */ ori    $at, $zero, 0x8001
/* 08B0 */ andi   $t7, $a1, 0xFFFF
/* 08B4 */ subu   $v1, $v0, $t7
/* 08B8 */ slt    $at, $v1, $at
/* 08BC */ bnez   $at, .L8CC
/* 08C0 */ lui    $at, 0xFFFF
/* 08C4 */ ori    $at, $at, 0x1
/* 08C8 */ addu   $v1, $v1, $at
.L8CC:
/* 08CC */ slti   $at, $v1, -0x8000
/* 08D0 */ beqz   $at, .L8DC
/* 08D4 */ ori    $at, $zero, 0xFFFF
/* 08D8 */ addu   $v1, $v1, $at
.L8DC:
/* 08DC */ slti   $at, $v1, 0x2001
/* 08E0 */ bnel   $at, $zero, .L8F4
/* 08E4 */ slti   $at, $v1, -0x2000
/* 08E8 */ b      .L908
/* 08EC */ addiu  $v1, $v1, -0x2000
/* 08F0 */ slti   $at, $v1, -0x2000
.L8F4:
/* 08F4 */ beql   $at, $zero, .L908
/* 08F8 */ or     $v1, $zero, $zero
/* 08FC */ b      .L908
/* 0900 */ addiu  $v1, $v1, 0x2000
/* 0904 */ or     $v1, $zero, $zero
.L908:
/* 0908 */ sra    $t8, $v1, 3
/* 090C */ mtc1   $t8, $f8
/* 0910 */ lw     $at, GOT_D_8008C958($gp)
/* 0914 */ mtc1   $a1, $f4
/* 0918 */ cvt.s.w $f10, $f8
/* 091C */ lwc1   $f16, 0x0($at)
/* 0920 */ cvt.s.w $f6, $f4
/* 0924 */ mul.s  $f18, $f10, $f16
/* 0928 */ add.s  $f8, $f6, $f18
/* 092C */ trunc.w.s $f10, $f8
/* 0930 */ mfc1   $t0, $f10
/* 0934 */ nop
/* 0938 */ sh     $t0, 0x0($a0)
.L93C:
/* 093C */ mov.s  $f0, $f2
.L940:
/* 0940 */ lw     $ra, 0x24($sp)
/* 0944 */ ldc1   $f20, 0x18($sp)
/* 0948 */ addiu  $sp, $sp, 0x38
/* 094C */ jr     $ra
/* 0950 */ nop

# moves up and down on a sine, new height each round
glabel SPShopKeeper_hover
/* 0954 */ lui    $gp, 0x0
/* 0958 */ ori    $gp, $gp, 0x0
/* 095C */ nop
/* 0960 */ addiu  $sp, $sp, -0x28
/* 0964 */ sw     $ra, 0x1C($sp)
/* 0968 */ sw     $gp, 0x18($sp)
/* 096C */ sw     $a0, 0x28($sp)
/* 0970 */ or     $a2, $a1, $zero
/* 0974 */ lw     $t9, GOT_mathSinF($gp)
/* 0978 */ lh     $a0, 0x83E($a2)
/* 097C */ sw     $a2, 0x2C($sp)
/* 0980 */ jalr   $t9
/* 0984 */ nop
/* 0988 */ lw     $a2, 0x2C($sp)
/* 098C */ lw     $gp, 0x18($sp)
/* 0990 */ lw     $t6, 0x28($sp)
/* 0994 */ lwc1   $f4, 0x830($a2)
/* 0998 */ lwc1   $f8, 0x834($a2)
/* 099C */ lw     $t8, GOT_D_8008C950($gp)
/* 09A0 */ mul.s  $f6, $f0, $f4
/* 09A4 */ lui    $at, 0x1
/* 09A8 */ addiu  $a0, $zero, 0xF
/* 09AC */ add.s  $f10, $f6, $f8
/* 09B0 */ swc1   $f10, 0x10($t6)
/* 09B4 */ lbu    $t8, 0x0($t8)
/* 09B8 */ lhu    $t7, 0x83E($a2)
/* 09BC */ sll    $t9, $t8, 8
/* 09C0 */ addu   $v1, $t7, $t9
/* 09C4 */ slt    $at, $v1, $at
/* 09C8 */ bnel   $at, $zero, .LA0C
/* 09CC */ sh     $v1, 0x83E($a2)
/* 09D0 */ lw     $t9, GOT_mathRnd($gp)
/* 09D4 */ addiu  $a1, $zero, 0x23
/* 09D8 */ sw     $v1, 0x24($sp)
/* 09DC */ jalr   $t9
/* 09E0 */ sw     $a2, 0x2C($sp)
/* 09E4 */ lw     $gp, 0x18($sp)
/* 09E8 */ mtc1   $v0, $f16
/* 09EC */ lw     $a2, 0x2C($sp)
/* 09F0 */ lw     $at, GOT_ro($gp)
/* 09F4 */ cvt.s.w $f18, $f16
/* 09F8 */ lw     $v1, 0x24($sp)
/* 09FC */ lwc1   $f4, %lo(ro_64)($at)
/* 0A00 */ mul.s  $f6, $f18, $f4
/* 0A04 */ swc1   $f6, 0x830($a2)
/* 0A08 */ sh     $v1, 0x83E($a2)
.LA0C:
/* 0A0C */ lw     $ra, 0x1C($sp)
/* 0A10 */ addiu  $sp, $sp, 0x28
/* 0A14 */ jr     $ra
/* 0A18 */ nop

# starts haggling with the current item, commands for scarabs, warps, menu and camera
glabel SPShopKeeper_seqCallback
/* 0A1C */ lui    $gp, 0x0
/* 0A20 */ ori    $gp, $gp, 0x0
/* 0A24 */ nop
/* 0A28 */ addiu  $sp, $sp, -0x58
/* 0A2C */ sw     $s2, 0x24($sp)
/* 0A30 */ sll    $s2, $a3, 24
/* 0A34 */ sra    $t6, $s2, 24
/* 0A38 */ sw     $s4, 0x2C($sp)
/* 0A3C */ sw     $s0, 0x1C($sp)
/* 0A40 */ or     $s0, $a2, $zero
/* 0A44 */ or     $s4, $a0, $zero
/* 0A48 */ or     $s2, $t6, $zero
/* 0A4C */ sw     $ra, 0x3C($sp)
/* 0A50 */ sw     $gp, 0x38($sp)
/* 0A54 */ sw     $s6, 0x34($sp)
/* 0A58 */ sw     $s5, 0x30($sp)
/* 0A5C */ sw     $s3, 0x28($sp)
/* 0A60 */ sw     $s1, 0x20($sp)
/* 0A64 */ sw     $a1, 0x5C($sp)
/* 0A68 */ sw     $a3, 0x64($sp)
/* 0A6C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A70 */ lw     $s6, 0xB8($s4)
/* 0A74 */ jalr   $t9
/* 0A78 */ or     $s1, $s6, $zero
/* 0A7C */ lw     $gp, 0x38($sp)
/* 0A80 */ sw     $v0, 0x40($sp)
/* 0A84 */ addiu  $a0, $zero, 0x10
/* 0A88 */ lw     $t9, GOT_menuRequest($gp)
/* 0A8C */ jalr   $t9
/* 0A90 */ nop
/* 0A94 */ lw     $gp, 0x38($sp)
/* 0A98 */ sw     $zero, 0x10($sp)
/* 0A9C */ or     $a0, $s4, $zero
/* 0AA0 */ lw     $t7, GOT_D_8008CA24($gp)
/* 0AA4 */ or     $a1, $s0, $zero
/* 0AA8 */ addiu  $a2, $s1, 0x34C
/* 0AAC */ lw     $t7, 0x4($t7)
/* 0AB0 */ or     $a3, $zero, $zero
/* 0AB4 */ lw     $t8, 0x0($t7)
/* 0AB8 */ lw     $t9, 0x14($t8)
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ beqz   $v0, .LAD4
/* 0AC8 */ lw     $gp, 0x38($sp)
/* 0ACC */ b      .LE58
/* 0AD0 */ addiu  $v0, $zero, 0x1
.LAD4:
/* 0AD4 */ lw     $t0, GOT_text($gp)
/* 0AD8 */ lh     $t1, 0x7A($s0)
/* 0ADC */ mtc1   $zero, $f0
/* 0AE0 */ addiu  $t0, $t0, %lo(SPShopKeeper_seqEnd)
/* 0AE4 */ andi   $t2, $t1, 0xFFDF
/* 0AE8 */ sw     $t0, 0xF4($s0)
/* 0AEC */ sh     $t2, 0x7A($s0)
/* 0AF0 */ swc1   $f0, 0x278($s6)
/* 0AF4 */ lbu    $t3, 0x848($s1)
/* 0AF8 */ ori    $t4, $t3, 0x4
/* 0AFC */ beqz   $s2, .LB24
/* 0B00 */ sb     $t4, 0x848($s1)
/* 0B04 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0B08 */ lw     $a2, GOT_D_8008C958($gp)
/* 0B0C */ mfc1   $a1, $f0
/* 0B10 */ or     $a0, $s4, $zero
/* 0B14 */ or     $a3, $zero, $zero
/* 0B18 */ jalr   $t9
/* 0B1C */ lw     $a2, 0x0($a2)
/* 0B20 */ lw     $gp, 0x38($sp)
.LB24:
/* 0B24 */ lh     $t5, 0xB4($s4)
/* 0B28 */ addiu  $s3, $zero, -0x1
/* 0B2C */ bnel   $s3, $t5, .LC04
/* 0B30 */ lbu    $v0, 0x98($s0)
/* 0B34 */ lb     $t6, 0x62($s0)
/* 0B38 */ beql   $t6, $zero, .LC04
/* 0B3C */ lbu    $v0, 0x98($s0)
/* 0B40 */ lw     $a0, 0x82C($s1)
/* 0B44 */ lw     $t7, 0x68($a0)
/* 0B48 */ lw     $t8, 0x0($t7)
/* 0B4C */ lw     $t9, 0x44($t8)
/* 0B50 */ jalr   $t9
/* 0B54 */ nop
/* 0B58 */ lw     $gp, 0x38($sp)
/* 0B5C */ beq    $v0, $s3, .LBD0
/* 0B60 */ or     $s2, $v0, $zero
/* 0B64 */ lw     $a0, 0x82C($s1)
/* 0B68 */ or     $a1, $v0, $zero
/* 0B6C */ lw     $t0, 0x68($a0)
/* 0B70 */ lw     $t1, 0x0($t0)
/* 0B74 */ lw     $t9, 0x38($t1)
/* 0B78 */ jalr   $t9
/* 0B7C */ nop
/* 0B80 */ lw     $a0, 0x82C($s1)
/* 0B84 */ lw     $gp, 0x38($sp)
/* 0B88 */ sh     $v0, 0x840($s1)
/* 0B8C */ lw     $t2, 0x68($a0)
/* 0B90 */ or     $a1, $s2, $zero
/* 0B94 */ lw     $t3, 0x0($t2)
/* 0B98 */ lw     $t9, 0x30($t3)
/* 0B9C */ jalr   $t9
/* 0BA0 */ nop
/* 0BA4 */ lw     $gp, 0x38($sp)
/* 0BA8 */ lh     $a1, 0x840($s1)
/* 0BAC */ sh     $v0, 0x842($s1)
/* 0BB0 */ lw     $t9, GOT_text($gp)
/* 0BB4 */ sb     $zero, 0x846($s1)
/* 0BB8 */ or     $a0, $s4, $zero
/* 0BBC */ addiu  $t9, $t9, %lo(SPShopKeeper_showNumber)
/* 0BC0 */ jalr   $t9
/* 0BC4 */ sh     $a1, 0x844($s1)
/* 0BC8 */ b      .LBF0
/* 0BCC */ lw     $gp, 0x38($sp)
.LBD0:
/* 0BD0 */ lw     $t9, GOT_text($gp)
/* 0BD4 */ addiu  $t4, $zero, 0x5
/* 0BD8 */ sb     $t4, 0x849($s1)
/* 0BDC */ addiu  $t9, $t9, %lo(SPShopKeeper_showNumber)
/* 0BE0 */ andi   $a1, $t4, 0xFF
/* 0BE4 */ jalr   $t9
/* 0BE8 */ or     $a0, $s4, $zero
/* 0BEC */ lw     $gp, 0x38($sp)
.LBF0:
/* 0BF0 */ lw     $t5, GOT_text($gp)
/* 0BF4 */ sb     $zero, 0x62($s0)
/* 0BF8 */ addiu  $t5, $t5, %lo(SPShopKeeper_seqCondition)
/* 0BFC */ sw     $t5, 0xF8($s0)
/* 0C00 */ lbu    $v0, 0x98($s0)
.LC04:
/* 0C04 */ or     $s2, $s0, $zero
/* 0C08 */ addiu  $s3, $zero, 0x10
/* 0C0C */ blezl  $v0, .LE58
/* 0C10 */ or     $v0, $zero, $zero
/* 0C14 */ lw     $s5, GOT_gDLL_objfsa($gp)
/* 0C18 */ lbu    $t6, 0x8E($s2)
.LC1C:
/* 0C1C */ addu   $v1, $v0, $s0
/* 0C20 */ addiu  $t7, $t6, -0x1
/* 0C24 */ sltiu  $at, $t7, 0x8
/* 0C28 */ beqz   $at, .LE44
/* 0C2C */ nop
/* 0C30 */ lw     $at, GOT_ro($gp)
/* 0C34 */ sll    $t7, $t7, 2
/* 0C38 */ addu   $at, $at, $t7
/* 0C3C */ lw     $t7, %lo(jtbl_68)($at)
/* 0C40 */ addu   $t7, $t7, $gp
/* 0C44 */ jr     $t7
/* 0C48 */ nop
.LC4C:
/* 0C4C */ lw     $t9, GOT_text($gp)
/* 0C50 */ or     $a0, $s4, $zero
/* 0C54 */ or     $a1, $s1, $zero
/* 0C58 */ addiu  $t9, $t9, %lo(SPShopKeeper_createScarabs)
/* 0C5C */ jalr   $t9
/* 0C60 */ lbu    $a2, 0x849($s1)
/* 0C64 */ lbu    $t8, 0x848($s1)
/* 0C68 */ lw     $gp, 0x38($sp)
/* 0C6C */ ori    $t0, $t8, 0x2
/* 0C70 */ sb     $t0, 0x848($s1)
/* 0C74 */ lbu    $v0, 0x98($s0)
/* 0C78 */ b      .LE44
/* 0C7C */ addu   $v1, $v0, $s0
.LC80:
/* 0C80 */ lw     $t1, 0x0($s5)
/* 0C84 */ or     $a0, $s4, $zero
/* 0C88 */ or     $a1, $s6, $zero
/* 0C8C */ lw     $t2, 0x0($t1)
/* 0C90 */ addiu  $a2, $zero, 0x3
/* 0C94 */ lw     $t9, 0x14($t2)  # gDLL_objfsa[4]
/* 0C98 */ jalr   $t9
/* 0C9C */ nop
/* 0CA0 */ lw     $gp, 0x38($sp)
/* 0CA4 */ sb     $zero, 0x84A($s1)
/* 0CA8 */ lbu    $v0, 0x98($s0)
/* 0CAC */ b      .LE44
/* 0CB0 */ addu   $v1, $v0, $s0
.LCB4:
/* 0CB4 */ lw     $t3, 0x0($s5)
/* 0CB8 */ or     $a0, $s4, $zero
/* 0CBC */ or     $a1, $s6, $zero
/* 0CC0 */ lw     $t4, 0x0($t3)
/* 0CC4 */ addiu  $a2, $zero, 0x2
/* 0CC8 */ lw     $t9, 0x14($t4)  # gDLL_objfsa[4]
/* 0CCC */ jalr   $t9
/* 0CD0 */ nop
/* 0CD4 */ lw     $gp, 0x38($sp)
/* 0CD8 */ addiu  $t5, $zero, 0xFF
/* 0CDC */ sb     $t5, 0x84A($s1)
/* 0CE0 */ lbu    $v0, 0x98($s0)
/* 0CE4 */ b      .LE44
/* 0CE8 */ addu   $v1, $v0, $s0
.LCEC:
/* 0CEC */ lw     $t6, 0x40($sp)
/* 0CF0 */ lh     $t7, 0x46($t6)
/* 0CF4 */ bnez   $t7, .LD18
/* 0CF8 */ nop
/* 0CFC */ lw     $t9, GOT_mapWarp($gp)
/* 0D00 */ addiu  $a0, $zero, 0xF
/* 0D04 */ or     $a1, $zero, $zero
/* 0D08 */ jalr   $t9
/* 0D0C */ nop
/* 0D10 */ b      .LD30
/* 0D14 */ lw     $gp, 0x38($sp)
.LD18:
/* 0D18 */ lw     $t9, GOT_mapWarp($gp)
/* 0D1C */ addiu  $a0, $zero, 0xE
/* 0D20 */ or     $a1, $zero, $zero
/* 0D24 */ jalr   $t9
/* 0D28 */ nop
/* 0D2C */ lw     $gp, 0x38($sp)
.LD30:
/* 0D30 */ lbu    $v0, 0x98($s0)
/* 0D34 */ b      .LE44
/* 0D38 */ addu   $v1, $v0, $s0
.LD3C:
/* 0D3C */ lw     $t9, GOT_menuGetCurrent($gp)
/* 0D40 */ jalr   $t9
/* 0D44 */ nop
/* 0D48 */ bne    $v0, $s3, .LD78
/* 0D4C */ lw     $gp, 0x38($sp)
/* 0D50 */ lw     $t9, GOT_menuGetDll($gp)
/* 0D54 */ jalr   $t9
/* 0D58 */ nop
/* 0D5C */ lw     $t8, 0x0($v0)
/* 0D60 */ lw     $gp, 0x38($sp)
/* 0D64 */ or     $a0, $zero, $zero
/* 0D68 */ lw     $t9, 0x10($t8)
/* 0D6C */ jalr   $t9
/* 0D70 */ nop
/* 0D74 */ lw     $gp, 0x38($sp)
.LD78:
/* 0D78 */ lbu    $v0, 0x98($s0)
/* 0D7C */ b      .LE44
/* 0D80 */ addu   $v1, $v0, $s0
.LD84:
/* 0D84 */ lw     $t9, GOT_menuGetCurrent($gp)
/* 0D88 */ jalr   $t9
/* 0D8C */ nop
/* 0D90 */ bne    $v0, $s3, .LDC0
/* 0D94 */ lw     $gp, 0x38($sp)
/* 0D98 */ lw     $t9, GOT_menuGetDll($gp)
/* 0D9C */ jalr   $t9
/* 0DA0 */ nop
/* 0DA4 */ lw     $t0, 0x0($v0)
/* 0DA8 */ lw     $gp, 0x38($sp)
/* 0DAC */ addiu  $a0, $zero, 0x2
/* 0DB0 */ lw     $t9, 0x10($t0)
/* 0DB4 */ jalr   $t9
/* 0DB8 */ nop
/* 0DBC */ lw     $gp, 0x38($sp)
.LDC0:
/* 0DC0 */ lbu    $v0, 0x98($s0)
/* 0DC4 */ b      .LE44
/* 0DC8 */ addu   $v1, $v0, $s0
.LDCC:
/* 0DCC */ lw     $t9, GOT_menuGetCurrent($gp)
/* 0DD0 */ jalr   $t9
/* 0DD4 */ nop
/* 0DD8 */ bne    $v0, $s3, .LE08
/* 0DDC */ lw     $gp, 0x38($sp)
/* 0DE0 */ lw     $t9, GOT_menuGetDll($gp)
/* 0DE4 */ jalr   $t9
/* 0DE8 */ nop
/* 0DEC */ lw     $t1, 0x0($v0)
/* 0DF0 */ lw     $gp, 0x38($sp)
/* 0DF4 */ addiu  $a0, $zero, 0x4
/* 0DF8 */ lw     $t9, 0x10($t1)
/* 0DFC */ jalr   $t9
/* 0E00 */ nop
/* 0E04 */ lw     $gp, 0x38($sp)
.LE08:
/* 0E08 */ lbu    $v0, 0x98($s0)
/* 0E0C */ b      .LE44
/* 0E10 */ addu   $v1, $v0, $s0
.LE14:
/* 0E14 */ lw     $t2, GOT_gDLL_camcontrol($gp)
/* 0E18 */ or     $a0, $zero, $zero
/* 0E1C */ addiu  $a1, $zero, 0x63
/* 0E20 */ lw     $t2, 0x0($t2)
/* 0E24 */ lw     $t3, 0x0($t2)
/* 0E28 */ lw     $t9, 0x24($t3)  # gDLL_camcontrol[8]
/* 0E2C */ jalr   $t9
/* 0E30 */ nop
/* 0E34 */ lbu    $v0, 0x98($s0)
/* 0E38 */ lw     $gp, 0x38($sp)
/* 0E3C */ b      .LE44
/* 0E40 */ addu   $v1, $v0, $s0
.LE44:
/* 0E44 */ addiu  $s2, $s2, 0x1
/* 0E48 */ sltu   $at, $s2, $v1
/* 0E4C */ bnel   $at, $zero, .LC1C
/* 0E50 */ lbu    $t6, 0x8E($s2)
/* 0E54 */ or     $v0, $zero, $zero
.LE58:
/* 0E58 */ lw     $ra, 0x3C($sp)
/* 0E5C */ lw     $s0, 0x1C($sp)
/* 0E60 */ lw     $s1, 0x20($sp)
/* 0E64 */ lw     $s2, 0x24($sp)
/* 0E68 */ lw     $s3, 0x28($sp)
/* 0E6C */ lw     $s4, 0x2C($sp)
/* 0E70 */ lw     $s5, 0x30($sp)
/* 0E74 */ lw     $s6, 0x34($sp)
/* 0E78 */ jr     $ra
/* 0E7C */ addiu  $sp, $sp, 0x58

# after the bet: starts the 30 s timer, music and the number of scarabs to catch
glabel SPShopKeeper_seqEnd
/* 0E80 */ lui    $gp, 0x0
/* 0E84 */ ori    $gp, $gp, 0x0
/* 0E88 */ nop
/* 0E8C */ addiu  $sp, $sp, -0x28
/* 0E90 */ sw     $ra, 0x24($sp)
/* 0E94 */ sw     $gp, 0x20($sp)
/* 0E98 */ sw     $s0, 0x1C($sp)
/* 0E9C */ sw     $a1, 0x2C($sp)
/* 0EA0 */ sw     $a2, 0x30($sp)
/* 0EA4 */ lw     $s0, 0xB8($a0)
/* 0EA8 */ lbu    $t6, 0x848($s0)
/* 0EAC */ andi   $t7, $t6, 0x2
/* 0EB0 */ beqz   $t7, .LF9C
/* 0EB4 */ nop
/* 0EB8 */ lw     $t9, GOT_timerStart($gp)
/* 0EBC */ addiu  $a0, $zero, 0x11
/* 0EC0 */ addiu  $a1, $zero, 0x1E
/* 0EC4 */ jalr   $t9
/* 0EC8 */ nop
/* 0ECC */ lw     $gp, 0x20($sp)
/* 0ED0 */ lw     $t9, GOT_timerPlaySound($gp)
/* 0ED4 */ jalr   $t9
/* 0ED8 */ nop
/* 0EDC */ lw     $gp, 0x20($sp)
/* 0EE0 */ addiu  $a0, $zero, 0xE
/* 0EE4 */ lw     $t9, GOT_menuRequest($gp)
/* 0EE8 */ jalr   $t9
/* 0EEC */ nop
/* 0EF0 */ lw     $gp, 0x20($sp)
/* 0EF4 */ addiu  $a0, $zero, 0x626
/* 0EF8 */ addiu  $a1, $zero, 0x1
/* 0EFC */ lw     $t9, GOT_bitTableSet($gp)
/* 0F00 */ jalr   $t9
/* 0F04 */ nop
/* 0F08 */ lbu    $t8, 0x849($s0)
/* 0F0C */ lw     $gp, 0x20($sp)
/* 0F10 */ lui    $at, 0x4F80
/* 0F14 */ mtc1   $t8, $f4
/* 0F18 */ bgez   $t8, .LF2C
/* 0F1C */ cvt.s.w $f6, $f4
/* 0F20 */ mtc1   $at, $f8
/* 0F24 */ nop
/* 0F28 */ add.s  $f6, $f6, $f8
.LF2C:
/* 0F2C */ lui    $at, 0x3F40
/* 0F30 */ mtc1   $at, $f10
/* 0F34 */ lw     $t9, GOT_mathFloor($gp)
/* 0F38 */ mul.s  $f12, $f6, $f10
/* 0F3C */ jalr   $t9
/* 0F40 */ nop
/* 0F44 */ lw     $a0, 0x82C($s0)
/* 0F48 */ lw     $gp, 0x20($sp)
/* 0F4C */ or     $a1, $v0, $zero
/* 0F50 */ lw     $t9, 0x68($a0)
/* 0F54 */ lw     $t0, 0x0($t9)
/* 0F58 */ lw     $t9, 0x4C($t0)
/* 0F5C */ jalr   $t9
/* 0F60 */ nop
/* 0F64 */ lw     $gp, 0x20($sp)
/* 0F68 */ sw     $zero, 0x10($sp)
/* 0F6C */ or     $a0, $zero, $zero
/* 0F70 */ lw     $t1, GOT_gDLL_amseq2($gp)
/* 0F74 */ addiu  $a1, $zero, 0xF5
/* 0F78 */ or     $a2, $zero, $zero
/* 0F7C */ lw     $t1, 0x0($t1)
/* 0F80 */ or     $a3, $zero, $zero
/* 0F84 */ lw     $t2, 0x0($t1)
/* 0F88 */ lw     $t9, 0x4($t2)  # gDLL_amseq2[0]
/* 0F8C */ jalr   $t9
/* 0F90 */ nop
/* 0F94 */ b      .LFB0
/* 0F98 */ lw     $gp, 0x20($sp)
.LF9C:
/* 0F9C */ lw     $t9, GOT_menuRequest($gp)
/* 0FA0 */ addiu  $a0, $zero, 0x1
/* 0FA4 */ jalr   $t9
/* 0FA8 */ nop
/* 0FAC */ lw     $gp, 0x20($sp)
.LFB0:
/* 0FB0 */ sb     $zero, 0x848($s0)
/* 0FB4 */ lw     $ra, 0x24($sp)
/* 0FB8 */ lw     $s0, 0x1C($sp)
/* 0FBC */ addiu  $sp, $sp, 0x28
/* 0FC0 */ jr     $ra
/* 0FC4 */ nop

# tests of the sequence: enter offer (20) or bet (23), accepted (21), refused for good (22)
glabel SPShopKeeper_seqCondition
/* 0FC8 */ lui    $gp, 0x0
/* 0FCC */ ori    $gp, $gp, 0x0
/* 0FD0 */ nop
/* 0FD4 */ addiu  $sp, $sp, -0x38
/* 0FD8 */ sw     $ra, 0x1C($sp)
/* 0FDC */ sw     $gp, 0x18($sp)
/* 0FE0 */ sw     $a1, 0x3C($sp)
/* 0FE4 */ sw     $a2, 0x40($sp)
/* 0FE8 */ or     $a3, $a0, $zero
/* 0FEC */ lw     $t6, 0x40($sp)
/* 0FF0 */ addiu  $at, $zero, 0x14
/* 0FF4 */ lw     $v1, 0xB8($a3)
/* 0FF8 */ bne    $t6, $at, .L10CC
/* 0FFC */ lw     $t1, 0x40($sp)
/* 1000 */ lw     $t9, GOT_joyGetStickSteps($gp)
/* 1004 */ or     $a0, $zero, $zero
/* 1008 */ addiu  $a1, $sp, 0x37
/* 100C */ addiu  $a2, $sp, 0x36
/* 1010 */ sw     $v1, 0x30($sp)
/* 1014 */ jalr   $t9
/* 1018 */ sw     $a3, 0x38($sp)
/* 101C */ lb     $v0, 0x36($sp)
/* 1020 */ lw     $gp, 0x18($sp)
/* 1024 */ lw     $v1, 0x30($sp)
/* 1028 */ bgez   $v0, .L1040
/* 102C */ lw     $a3, 0x38($sp)
/* 1030 */ lh     $t7, 0x844($v1)
/* 1034 */ addiu  $t8, $t7, -0x1
/* 1038 */ b      .L1054
/* 103C */ sh     $t8, 0x844($v1)
.L1040:
/* 1040 */ blezl  $v0, .L1058
/* 1044 */ lh     $v0, 0x83C($v1)
/* 1048 */ lh     $t9, 0x844($v1)
/* 104C */ addiu  $t0, $t9, 0x1
/* 1050 */ sh     $t0, 0x844($v1)
.L1054:
/* 1054 */ lh     $v0, 0x83C($v1)
.L1058:
/* 1058 */ lh     $a1, 0x844($v1)
/* 105C */ slt    $at, $v0, $a1
/* 1060 */ beql   $at, $zero, .L1074
/* 1064 */ lh     $v0, 0x840($v1)
/* 1068 */ sh     $v0, 0x844($v1)
/* 106C */ lh     $a1, 0x844($v1)
/* 1070 */ lh     $v0, 0x840($v1)
.L1074:
/* 1074 */ sll    $a0, $v0, 1
/* 1078 */ slt    $at, $a0, $a1
/* 107C */ beql   $at, $zero, .L1094
/* 1080 */ sra    $a0, $v0, 1
/* 1084 */ sh     $a0, 0x844($v1)
/* 1088 */ b      .L10A8
/* 108C */ lh     $a1, 0x844($v1)
/* 1090 */ sra    $a0, $v0, 1
.L1094:
/* 1094 */ slt    $at, $a1, $a0
/* 1098 */ beqz   $at, .L10A8
/* 109C */ nop
/* 10A0 */ sh     $a0, 0x844($v1)
/* 10A4 */ lh     $a1, 0x844($v1)
.L10A8:
/* 10A8 */ lw     $t9, GOT_text($gp)
/* 10AC */ or     $a0, $a3, $zero
/* 10B0 */ sw     $v1, 0x30($sp)
/* 10B4 */ addiu  $t9, $t9, %lo(SPShopKeeper_showNumber)
/* 10B8 */ jalr   $t9
/* 10BC */ nop
/* 10C0 */ lw     $gp, 0x18($sp)
/* 10C4 */ b      .L1194
/* 10C8 */ lw     $v1, 0x30($sp)
.L10CC:
/* 10CC */ addiu  $at, $zero, 0x17
/* 10D0 */ bne    $t1, $at, .L1194
/* 10D4 */ or     $a0, $zero, $zero
/* 10D8 */ lw     $t9, GOT_joyGetStickSteps($gp)
/* 10DC */ addiu  $a1, $sp, 0x37
/* 10E0 */ addiu  $a2, $sp, 0x36
/* 10E4 */ sw     $v1, 0x30($sp)
/* 10E8 */ jalr   $t9
/* 10EC */ sw     $a3, 0x38($sp)
/* 10F0 */ lb     $v0, 0x36($sp)
/* 10F4 */ lw     $gp, 0x18($sp)
/* 10F8 */ lw     $v1, 0x30($sp)
/* 10FC */ bgez   $v0, .L1114
/* 1100 */ lw     $a3, 0x38($sp)
/* 1104 */ lbu    $t2, 0x849($v1)
/* 1108 */ addiu  $t3, $t2, -0x1
/* 110C */ b      .L1128
/* 1110 */ sb     $t3, 0x849($v1)
.L1114:
/* 1114 */ blezl  $v0, .L112C
/* 1118 */ lh     $v0, 0x83C($v1)
/* 111C */ lbu    $t4, 0x849($v1)
/* 1120 */ addiu  $t5, $t4, 0x1
/* 1124 */ sb     $t5, 0x849($v1)
.L1128:
/* 1128 */ lh     $v0, 0x83C($v1)
.L112C:
/* 112C */ lbu    $a1, 0x849($v1)
/* 1130 */ addiu  $t6, $zero, 0x19
/* 1134 */ slt    $at, $v0, $a1
/* 1138 */ beql   $at, $zero, .L114C
/* 113C */ slti   $at, $a1, 0x1A
/* 1140 */ sb     $v0, 0x849($v1)
/* 1144 */ andi   $a1, $v0, 0xFF
/* 1148 */ slti   $at, $a1, 0x1A
.L114C:
/* 114C */ bnel   $at, $zero, .L1164
/* 1150 */ slti   $at, $a1, 0x5
/* 1154 */ sb     $t6, 0x849($v1)
/* 1158 */ b      .L1174
/* 115C */ andi   $a1, $t6, 0xFF
/* 1160 */ slti   $at, $a1, 0x5
.L1164:
/* 1164 */ beqz   $at, .L1174
/* 1168 */ addiu  $t7, $zero, 0x5
/* 116C */ sb     $t7, 0x849($v1)
/* 1170 */ andi   $a1, $t7, 0xFF
.L1174:
/* 1174 */ lw     $t9, GOT_text($gp)
/* 1178 */ or     $a0, $a3, $zero
/* 117C */ sw     $v1, 0x30($sp)
/* 1180 */ addiu  $t9, $t9, %lo(SPShopKeeper_showNumber)
/* 1184 */ jalr   $t9
/* 1188 */ nop
/* 118C */ lw     $gp, 0x18($sp)
/* 1190 */ lw     $v1, 0x30($sp)
.L1194:
/* 1194 */ lw     $t9, GOT_joyGetPressed($gp)
/* 1198 */ or     $a0, $zero, $zero
/* 119C */ sw     $v1, 0x30($sp)
/* 11A0 */ jalr   $t9
/* 11A4 */ nop
/* 11A8 */ andi   $t8, $v0, 0x8000
/* 11AC */ lw     $gp, 0x18($sp)
/* 11B0 */ bnez   $t8, .L11C0
/* 11B4 */ lw     $v1, 0x30($sp)
/* 11B8 */ b      .L1284
/* 11BC */ or     $v0, $zero, $zero
.L11C0:
/* 11C0 */ lh     $a1, 0x844($v1)
/* 11C4 */ lh     $t9, 0x842($v1)
/* 11C8 */ addiu  $a0, $zero, 0x1
/* 11CC */ lw     $t1, 0x40($sp)
/* 11D0 */ slt    $at, $a1, $t9
/* 11D4 */ beqz   $at, .L11FC
/* 11D8 */ nop
/* 11DC */ lbu    $t0, 0x846($v1)
/* 11E0 */ slti   $at, $t0, 0x2
/* 11E4 */ beqz   $at, .L11F4
/* 11E8 */ nop
/* 11EC */ b      .L11FC
/* 11F0 */ or     $a0, $zero, $zero
.L11F4:
/* 11F4 */ b      .L11FC
/* 11F8 */ addiu  $a0, $zero, 0x2
.L11FC:
/* 11FC */ addiu  $at, $zero, 0x14
/* 1200 */ beq    $t1, $at, .L1224
/* 1204 */ addiu  $at, $zero, 0x15
/* 1208 */ beq    $t1, $at, .L1244
/* 120C */ xori   $a2, $a0, 0x1
/* 1210 */ addiu  $at, $zero, 0x16
/* 1214 */ beq    $t1, $at, .L127C
/* 1218 */ xori   $v0, $a0, 0x2
/* 121C */ b      .L1284
/* 1220 */ or     $v0, $zero, $zero
.L1224:
/* 1224 */ sltiu  $a1, $a0, 0x1
/* 1228 */ beqz   $a1, .L123C
/* 122C */ nop
/* 1230 */ lbu    $t2, 0x846($v1)
/* 1234 */ addiu  $t3, $t2, 0x1
/* 1238 */ sb     $t3, 0x846($v1)
.L123C:
/* 123C */ b      .L1284
/* 1240 */ or     $v0, $a1, $zero
.L1244:
/* 1244 */ sltiu  $a2, $a2, 0x1
/* 1248 */ beqz   $a2, .L1274
/* 124C */ nop
/* 1250 */ lw     $a0, 0x82C($v1)
/* 1254 */ sw     $a2, 0x24($sp)
/* 1258 */ lw     $t4, 0x68($a0)
/* 125C */ lw     $t5, 0x0($t4)
/* 1260 */ lw     $t9, 0x48($t5)
/* 1264 */ jalr   $t9
/* 1268 */ nop
/* 126C */ lw     $gp, 0x18($sp)
/* 1270 */ lw     $a2, 0x24($sp)
.L1274:
/* 1274 */ b      .L1284
/* 1278 */ or     $v0, $a2, $zero
.L127C:
/* 127C */ b      .L1284
/* 1280 */ sltiu  $v0, $v0, 0x1
.L1284:
/* 1284 */ lw     $ra, 0x1C($sp)
/* 1288 */ addiu  $sp, $sp, 0x38
/* 128C */ jr     $ra
/* 1290 */ nop

# puts three digits on textures 6 to 8
glabel SPShopKeeper_showNumber
/* 1294 */ lui    $gp, 0x0
/* 1298 */ ori    $gp, $gp, 0x0
/* 129C */ nop
/* 12A0 */ addiu  $sp, $sp, -0x30
/* 12A4 */ sw     $ra, 0x1C($sp)
/* 12A8 */ sw     $gp, 0x18($sp)
/* 12AC */ sw     $a0, 0x30($sp)
/* 12B0 */ or     $a3, $a1, $zero
/* 12B4 */ addiu  $v1, $zero, 0xA
/* 12B8 */ div    $zero, $a3, $v1
/* 12BC */ lw     $t9, GOT_objFindTexture($gp)
/* 12C0 */ bnez   $v1, .L12CC
/* 12C4 */ nop
/* 12C8 */ break  7
.L12CC:
/* 12CC */ addiu  $at, $zero, -0x1
/* 12D0 */ bne    $v1, $at, .L12E4
/* 12D4 */ lui    $at, 0x8000
/* 12D8 */ bne    $a3, $at, .L12E4
/* 12DC */ nop
/* 12E0 */ break  6
.L12E4:
/* 12E4 */ mfhi   $t6
/* 12E8 */ mflo   $a3
/* 12EC */ sw     $t6, 0x2C($sp)
/* 12F0 */ sw     $a3, 0x34($sp)
/* 12F4 */ lw     $a0, 0x30($sp)
/* 12F8 */ addiu  $a1, $zero, 0x8
/* 12FC */ jalr   $t9
/* 1300 */ or     $a2, $zero, $zero
/* 1304 */ lw     $a3, 0x34($sp)
/* 1308 */ addiu  $v1, $zero, 0xA
/* 130C */ lw     $t7, 0x2C($sp)
/* 1310 */ div    $zero, $a3, $v1
/* 1314 */ lw     $gp, 0x18($sp)
/* 1318 */ sll    $t8, $t7, 8
/* 131C */ sw     $t8, 0x0($v0)
/* 1320 */ mfhi   $t9
/* 1324 */ sw     $t9, 0x28($sp)
/* 1328 */ lw     $t9, GOT_objFindTexture($gp)
/* 132C */ bnez   $v1, .L1338
/* 1330 */ nop
/* 1334 */ break  7
.L1338:
/* 1338 */ addiu  $at, $zero, -0x1
/* 133C */ bne    $v1, $at, .L1350
/* 1340 */ lui    $at, 0x8000
/* 1344 */ bne    $a3, $at, .L1350
/* 1348 */ nop
/* 134C */ break  6
.L1350:
/* 1350 */ mflo   $a3
/* 1354 */ sw     $a3, 0x34($sp)
/* 1358 */ lw     $a0, 0x30($sp)
/* 135C */ addiu  $a1, $zero, 0x7
/* 1360 */ jalr   $t9
/* 1364 */ or     $a2, $zero, $zero
/* 1368 */ lw     $v1, 0x34($sp)
/* 136C */ lw     $t0, 0x28($sp)
/* 1370 */ lw     $gp, 0x18($sp)
/* 1374 */ slti   $at, $v1, 0xA
/* 1378 */ sll    $t1, $t0, 8
/* 137C */ bnez   $at, .L1388
/* 1380 */ sw     $t1, 0x0($v0)
/* 1384 */ addiu  $v1, $zero, 0x9
.L1388:
/* 1388 */ lw     $t9, GOT_objFindTexture($gp)
/* 138C */ lw     $a0, 0x30($sp)
/* 1390 */ addiu  $a1, $zero, 0x6
/* 1394 */ or     $a2, $zero, $zero
/* 1398 */ jalr   $t9
/* 139C */ sw     $v1, 0x24($sp)
/* 13A0 */ lw     $v1, 0x24($sp)
/* 13A4 */ lw     $gp, 0x18($sp)
/* 13A8 */ sll    $t2, $v1, 8
/* 13AC */ sw     $t2, 0x0($v0)
/* 13B0 */ lw     $ra, 0x1C($sp)
/* 13B4 */ jr     $ra
/* 13B8 */ addiu  $sp, $sp, 0x30

# state 0: tells the shop which greeting to play (both tests always 0); goes to state 1
glabel SPShopKeeper_stateStart
/* 13BC */ lui    $gp, 0x0
/* 13C0 */ ori    $gp, $gp, 0x0
/* 13C4 */ nop
/* 13C8 */ addiu  $sp, $sp, -0x30
/* 13CC */ sw     $ra, 0x1C($sp)
/* 13D0 */ sw     $gp, 0x18($sp)
/* 13D4 */ sw     $a1, 0x34($sp)
/* 13D8 */ sw     $a2, 0x38($sp)
/* 13DC */ lw     $t6, 0xB8($a0)
/* 13E0 */ lw     $t9, GOT_text($gp)
/* 13E4 */ addiu  $t8, $zero, 0x1
/* 13E8 */ sw     $t6, 0x24($sp)
/* 13EC */ lw     $t7, 0x4C($a0)
/* 13F0 */ addiu  $t9, $t9, %lo(SPShopKeeper_emptyCheck1)
/* 13F4 */ sb     $t8, 0x2F($sp)
/* 13F8 */ jalr   $t9
/* 13FC */ sw     $t7, 0x20($sp)
/* 1400 */ beqz   $v0, .L1438
/* 1404 */ lw     $gp, 0x18($sp)
/* 1408 */ lw     $t9, 0x24($sp)
/* 140C */ lw     $t1, 0x20($sp)
/* 1410 */ or     $a2, $zero, $zero
/* 1414 */ lh     $t0, 0x83C($t9)
/* 1418 */ lbu    $t2, 0x18($t1)
/* 141C */ slt    $at, $t0, $t2
/* 1420 */ bnez   $at, .L1430
/* 1424 */ nop
/* 1428 */ b      .L145C
/* 142C */ addiu  $a2, $zero, 0x2
.L1430:
/* 1430 */ b      .L145C
/* 1434 */ sb     $zero, 0x2F($sp)
.L1438:
/* 1438 */ lw     $t9, GOT_text($gp)
/* 143C */ addiu  $t9, $t9, %lo(SPShopKeeper_emptyCheck2)
/* 1440 */ jalr   $t9
/* 1444 */ nop
/* 1448 */ beqz   $v0, .L1458
/* 144C */ lw     $gp, 0x18($sp)
/* 1450 */ b      .L145C
/* 1454 */ addiu  $a2, $zero, 0x1
.L1458:
/* 1458 */ or     $a2, $zero, $zero
.L145C:
/* 145C */ lw     $t3, 0x24($sp)
/* 1460 */ lbu    $a1, 0x2F($sp)
/* 1464 */ lw     $a0, 0x82C($t3)
/* 1468 */ lw     $t4, 0x68($a0)
/* 146C */ lw     $t5, 0x0($t4)
/* 1470 */ lw     $t9, 0x24($t5)
/* 1474 */ jalr   $t9
/* 1478 */ nop
/* 147C */ lbu    $t6, 0x2F($sp)
/* 1480 */ lw     $gp, 0x18($sp)
/* 1484 */ lw     $ra, 0x1C($sp)
/* 1488 */ beqz   $t6, .L1498
/* 148C */ addiu  $v0, $zero, 0x8
/* 1490 */ b      .L1498
/* 1494 */ addiu  $v0, $zero, 0x2
.L1498:
/* 1498 */ jr     $ra
/* 149C */ addiu  $sp, $sp, 0x30

# state 1: hovers with idle animations, A plays one of three sequences; leaves when bit 0x617 is off
glabel SPShopKeeper_stateCounter
/* 14A0 */ lui    $gp, 0x0
/* 14A4 */ ori    $gp, $gp, 0x0
/* 14A8 */ nop
/* 14AC */ addiu  $sp, $sp, -0x68
/* 14B0 */ sw     $s1, 0x2C($sp)
/* 14B4 */ or     $s1, $a0, $zero
/* 14B8 */ sw     $ra, 0x34($sp)
/* 14BC */ sw     $gp, 0x30($sp)
/* 14C0 */ sw     $s0, 0x28($sp)
/* 14C4 */ sw     $a1, 0x6C($sp)
/* 14C8 */ sw     $a2, 0x70($sp)
/* 14CC */ lw     $t9, GOT_objGetPlayer($gp)
/* 14D0 */ jalr   $t9
/* 14D4 */ nop
/* 14D8 */ lw     $t6, 0x6C($sp)
/* 14DC */ sw     $v0, 0x5C($sp)
/* 14E0 */ lw     $gp, 0x30($sp)
/* 14E4 */ lb     $t7, 0x272($t6)
/* 14E8 */ lw     $s0, 0xB8($s1)
/* 14EC */ beql   $t7, $zero, .L1528
/* 14F0 */ lbu    $t0, 0x848($s0)
/* 14F4 */ lw     $t9, GOT_mathRnd($gp)
/* 14F8 */ addiu  $a0, $zero, 0x1F4
/* 14FC */ addiu  $a1, $zero, 0x3E8
/* 1500 */ jalr   $t9
/* 1504 */ nop
/* 1508 */ mtc1   $v0, $f4
/* 150C */ lbu    $t8, 0x848($s0)
/* 1510 */ lw     $gp, 0x30($sp)
/* 1514 */ cvt.s.w $f6, $f4
/* 1518 */ andi   $t9, $t8, 0xFFF7
/* 151C */ sb     $t9, 0x848($s0)
/* 1520 */ swc1   $f6, 0x838($s0)
/* 1524 */ lbu    $t0, 0x848($s0)
.L1528:
/* 1528 */ lw     $t2, 0x6C($sp)
/* 152C */ andi   $t1, $t0, 0x8
/* 1530 */ beql   $t1, $zero, .L15F0
/* 1534 */ lh     $v0, 0xA0($s1)
/* 1538 */ lb     $t3, 0x33A($t2)
/* 153C */ beqz   $t3, .L162C
/* 1540 */ nop
/* 1544 */ lh     $t4, 0xA0($s1)
/* 1548 */ addiu  $at, $zero, 0x11
/* 154C */ or     $a0, $s1, $zero
/* 1550 */ bne    $t4, $at, .L1590
/* 1554 */ nop
/* 1558 */ mtc1   $zero, $f8
/* 155C */ lwc1   $f10, 0x298($t2)
/* 1560 */ addiu  $a1, $zero, 0x12
/* 1564 */ c.lt.s $f8, $f10
/* 1568 */ nop
/* 156C */ bc1f   .L1590
/* 1570 */ nop
/* 1574 */ lw     $t9, GOT_objSetAnim($gp)
/* 1578 */ or     $a0, $s1, $zero
/* 157C */ addiu  $a2, $zero, 0x0
/* 1580 */ jalr   $t9
/* 1584 */ or     $a3, $zero, $zero
/* 1588 */ b      .L15A8
/* 158C */ lw     $gp, 0x30($sp)
.L1590:
/* 1590 */ lw     $t9, GOT_objSetAnim($gp)
/* 1594 */ or     $a1, $zero, $zero
/* 1598 */ addiu  $a2, $zero, 0x0
/* 159C */ jalr   $t9
/* 15A0 */ or     $a3, $zero, $zero
/* 15A4 */ lw     $gp, 0x30($sp)
.L15A8:
/* 15A8 */ lw     $at, GOT_ro($gp)
/* 15AC */ lw     $t5, 0x6C($sp)
/* 15B0 */ addiu  $a0, $zero, 0x1F4
/* 15B4 */ lwc1   $f16, %lo(ro_88)($at)
/* 15B8 */ addiu  $a1, $zero, 0x3E8
/* 15BC */ swc1   $f16, 0x298($t5)
/* 15C0 */ lbu    $t6, 0x848($s0)
/* 15C4 */ andi   $t7, $t6, 0xFFF7
/* 15C8 */ sb     $t7, 0x848($s0)
/* 15CC */ lw     $t9, GOT_mathRnd($gp)
/* 15D0 */ jalr   $t9
/* 15D4 */ nop
/* 15D8 */ mtc1   $v0, $f18
/* 15DC */ lw     $gp, 0x30($sp)
/* 15E0 */ cvt.s.w $f4, $f18
/* 15E4 */ b      .L162C
/* 15E8 */ swc1   $f4, 0x838($s0)
/* 15EC */ lh     $v0, 0xA0($s1)
.L15F0:
/* 15F0 */ addiu  $at, $zero, 0x12
/* 15F4 */ beq    $v0, $at, .L162C
/* 15F8 */ nop
/* 15FC */ beqz   $v0, .L162C
/* 1600 */ or     $a0, $s1, $zero
/* 1604 */ lw     $t9, GOT_objSetAnim($gp)
/* 1608 */ or     $a1, $zero, $zero
/* 160C */ addiu  $a2, $zero, 0x0
/* 1610 */ jalr   $t9
/* 1614 */ or     $a3, $zero, $zero
/* 1618 */ lw     $gp, 0x30($sp)
/* 161C */ lw     $t8, 0x6C($sp)
/* 1620 */ lw     $at, GOT_ro($gp)
/* 1624 */ lwc1   $f6, %lo(ro_8C)($at)
/* 1628 */ swc1   $f6, 0x298($t8)
.L162C:
/* 162C */ lw     $at, GOT_D_8008C958($gp)
/* 1630 */ lwc1   $f8, 0x838($s0)
/* 1634 */ mtc1   $zero, $f18
/* 1638 */ lwc1   $f10, 0x0($at)
/* 163C */ sub.s  $f16, $f8, $f10
/* 1640 */ swc1   $f16, 0x838($s0)
/* 1644 */ lwc1   $f4, 0x838($s0)
/* 1648 */ c.le.s $f4, $f18
/* 164C */ nop
/* 1650 */ bc1f   .L171C
/* 1654 */ nop
/* 1658 */ lbu    $t9, 0x848($s0)
/* 165C */ andi   $t0, $t9, 0x8
/* 1660 */ bnez   $t0, .L171C
/* 1664 */ nop
/* 1668 */ lh     $t1, 0xA0($s1)
/* 166C */ addiu  $at, $zero, 0x12
/* 1670 */ or     $a0, $s1, $zero
/* 1674 */ bne    $t1, $at, .L16A8
/* 1678 */ addiu  $a1, $zero, 0x11
/* 167C */ lw     $t9, GOT_objSetAnim($gp)
/* 1680 */ lui    $a2, 0x3F7D
/* 1684 */ ori    $a2, $a2, 0x70A4
/* 1688 */ jalr   $t9
/* 168C */ or     $a3, $zero, $zero
/* 1690 */ lw     $gp, 0x30($sp)
/* 1694 */ lw     $t3, 0x6C($sp)
/* 1698 */ lw     $at, GOT_ro($gp)
/* 169C */ lwc1   $f6, %lo(ro_90)($at)
/* 16A0 */ b      .L1710
/* 16A4 */ swc1   $f6, 0x298($t3)
.L16A8:
/* 16A8 */ lw     $t9, GOT_mathRnd($gp)
/* 16AC */ or     $a0, $zero, $zero
/* 16B0 */ addiu  $a1, $zero, 0x1
/* 16B4 */ jalr   $t9
/* 16B8 */ nop
/* 16BC */ lw     $gp, 0x30($sp)
/* 16C0 */ sll    $t4, $v0, 1
/* 16C4 */ sw     $v0, 0x50($sp)
/* 16C8 */ lw     $t2, GOT_data($gp)
/* 16CC */ lw     $t9, GOT_objSetAnim($gp)
/* 16D0 */ or     $a0, $s1, $zero
/* 16D4 */ addiu  $t2, $t2, %lo(data_0)
/* 16D8 */ addu   $t5, $t4, $t2
/* 16DC */ lh     $a1, 0x0($t5)
/* 16E0 */ addiu  $a2, $zero, 0x0
/* 16E4 */ jalr   $t9
/* 16E8 */ or     $a3, $zero, $zero
/* 16EC */ lw     $gp, 0x30($sp)
/* 16F0 */ lw     $t6, 0x50($sp)
/* 16F4 */ lw     $t0, 0x6C($sp)
/* 16F8 */ lw     $t8, GOT_data($gp)
/* 16FC */ sll    $t7, $t6, 2
/* 1700 */ addiu  $t8, $t8, %lo(data_4)
/* 1704 */ addu   $t9, $t7, $t8
/* 1708 */ lwc1   $f8, 0x0($t9)
/* 170C */ swc1   $f8, 0x298($t0)
.L1710:
/* 1710 */ lbu    $t1, 0x848($s0)
/* 1714 */ ori    $t3, $t1, 0x8
/* 1718 */ sb     $t3, 0x848($s0)
.L171C:
/* 171C */ lw     $t9, GOT_bitTableGet($gp)
/* 1720 */ addiu  $a0, $zero, 0x617
/* 1724 */ jalr   $t9
/* 1728 */ nop
/* 172C */ bnez   $v0, .L1758
/* 1730 */ lw     $gp, 0x30($sp)
/* 1734 */ lw     $t9, GOT_text($gp)
/* 1738 */ lw     $a0, 0x828($s0)
/* 173C */ addiu  $a1, $zero, 0x4
/* 1740 */ addiu  $t9, $t9, %lo(SPShopKeeper_pushState)
/* 1744 */ jalr   $t9
/* 1748 */ nop
/* 174C */ lw     $gp, 0x30($sp)
/* 1750 */ b      .L1904
/* 1754 */ addiu  $v0, $zero, 0x7
.L1758:
/* 1758 */ lw     $t9, GOT_text($gp)
/* 175C */ or     $a0, $s1, $zero
/* 1760 */ lw     $a1, 0x5C($sp)
/* 1764 */ addiu  $t9, $t9, %lo(SPShopKeeper_faceTarget)
/* 1768 */ jalr   $t9
/* 176C */ or     $a2, $zero, $zero
/* 1770 */ lui    $at, 0x42A0
/* 1774 */ mtc1   $at, $f10
/* 1778 */ lw     $gp, 0x30($sp)
/* 177C */ lw     $t4, 0x6C($sp)
/* 1780 */ c.lt.s $f10, $f0
/* 1784 */ nop
/* 1788 */ bc1fl  .L17A0
/* 178C */ mtc1   $zero, $f12
/* 1790 */ lw     $at, GOT_ro($gp)
/* 1794 */ b      .L17A4
/* 1798 */ lwc1   $f12, %lo(ro_94)($at)
/* 179C */ mtc1   $zero, $f12
.L17A0:
/* 17A0 */ nop
.L17A4:
/* 17A4 */ lwc1   $f0, 0x278($t4)
/* 17A8 */ lw     $at, GOT_ro($gp)
/* 17AC */ sub.s  $f2, $f12, $f0
/* 17B0 */ lwc1   $f16, %lo(ro_98)($at)
/* 17B4 */ lw     $at, GOT_D_8008C958($gp)
/* 17B8 */ mul.s  $f18, $f2, $f16
/* 17BC */ lwc1   $f4, 0x0($at)
/* 17C0 */ lw     $at, GOT_ro($gp)
/* 17C4 */ mul.s  $f6, $f18, $f4
/* 17C8 */ mtc1   $zero, $f18
/* 17CC */ add.s  $f8, $f0, $f6
/* 17D0 */ swc1   $f8, 0x278($t4)
/* 17D4 */ lwc1   $f10, %lo(ro_9C)($at)
/* 17D8 */ c.lt.s $f10, $f8
/* 17DC */ nop
/* 17E0 */ bc1fl  .L17F8
/* 17E4 */ lw     $t2, 0x6C($sp)
/* 17E8 */ mtc1   $zero, $f16
/* 17EC */ nop
/* 17F0 */ swc1   $f16, 0x278($t4)
/* 17F4 */ lw     $t2, 0x6C($sp)
.L17F8:
/* 17F8 */ addiu  $t5, $sp, 0x48
/* 17FC */ or     $a0, $s1, $zero
/* 1800 */ swc1   $f18, 0x278($t2)
/* 1804 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 1808 */ lw     $a3, 0x14($s1)
/* 180C */ lw     $a2, 0x10($s1)
/* 1810 */ lw     $a1, 0xC($s1)
/* 1814 */ sw     $zero, 0x18($sp)
/* 1818 */ sw     $zero, 0x14($sp)
/* 181C */ jalr   $t9
/* 1820 */ sw     $t5, 0x10($sp)
/* 1824 */ lw     $gp, 0x30($sp)
/* 1828 */ or     $a0, $v0, $zero
/* 182C */ blez   $v0, .L187C
/* 1830 */ or     $v1, $zero, $zero
/* 1834 */ lwc1   $f2, 0x10($s1)
/* 1838 */ lw     $v0, 0x48($sp)
.L183C:
/* 183C */ lw     $t6, 0x0($v0)
/* 1840 */ addiu  $v1, $v1, 0x1
/* 1844 */ slt    $at, $v1, $a0
/* 1848 */ lwc1   $f0, 0x0($t6)
/* 184C */ c.lt.s $f0, $f2
/* 1850 */ nop
/* 1854 */ bc1f   .L1874
/* 1858 */ nop
/* 185C */ lui    $at, 0x40C0
/* 1860 */ mtc1   $at, $f4
/* 1864 */ nop
/* 1868 */ add.s  $f6, $f0, $f4
/* 186C */ b      .L187C
/* 1870 */ swc1   $f6, 0x834($s0)
.L1874:
/* 1874 */ bnez   $at, .L183C
/* 1878 */ addiu  $v0, $v0, 0x4
.L187C:
/* 187C */ lw     $t9, GOT_text($gp)
/* 1880 */ or     $a0, $s1, $zero
/* 1884 */ or     $a1, $s0, $zero
/* 1888 */ addiu  $t9, $t9, %lo(SPShopKeeper_hover)
/* 188C */ jalr   $t9
/* 1890 */ nop
/* 1894 */ lbu    $t7, 0xAF($s1)
/* 1898 */ lw     $gp, 0x30($sp)
/* 189C */ andi   $t8, $t7, 0x1
/* 18A0 */ beql   $t8, $zero, .L1904
/* 18A4 */ or     $v0, $zero, $zero
/* 18A8 */ lw     $t9, GOT_mathRnd($gp)
/* 18AC */ or     $a0, $zero, $zero
/* 18B0 */ addiu  $a1, $zero, 0x2
/* 18B4 */ jalr   $t9
/* 18B8 */ nop
/* 18BC */ lw     $gp, 0x30($sp)
/* 18C0 */ or     $a0, $v0, $zero
/* 18C4 */ or     $a1, $s1, $zero
/* 18C8 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 18CC */ addiu  $a2, $zero, -0x1
/* 18D0 */ lw     $t9, 0x0($t9)
/* 18D4 */ lw     $t0, 0x0($t9)
/* 18D8 */ lw     $t9, 0x48($t0)  # gDLL_animseq[17]
/* 18DC */ jalr   $t9
/* 18E0 */ nop
/* 18E4 */ lw     $gp, 0x30($sp)
/* 18E8 */ or     $a0, $zero, $zero
/* 18EC */ ori    $a1, $zero, 0x8000
/* 18F0 */ lw     $t9, GOT_joyMaskButtons($gp)
/* 18F4 */ jalr   $t9
/* 18F8 */ nop
/* 18FC */ lw     $gp, 0x30($sp)
/* 1900 */ or     $v0, $zero, $zero
.L1904:
/* 1904 */ lw     $ra, 0x34($sp)
/* 1908 */ lw     $s0, 0x28($sp)
/* 190C */ lw     $s1, 0x2C($sp)
/* 1910 */ jr     $ra
/* 1914 */ addiu  $sp, $sp, 0x68

# state 2: hovers, A sets bit 0x61D; leaves when bit 0x617 is off
glabel SPShopKeeper_stateOfferGame
/* 1918 */ lui    $gp, 0x0
/* 191C */ ori    $gp, $gp, 0x0
/* 1920 */ nop
/* 1924 */ addiu  $sp, $sp, -0x28
/* 1928 */ sw     $s0, 0x14($sp)
/* 192C */ or     $s0, $a0, $zero
/* 1930 */ sw     $ra, 0x1C($sp)
/* 1934 */ sw     $gp, 0x18($sp)
/* 1938 */ sw     $a1, 0x2C($sp)
/* 193C */ sw     $a2, 0x30($sp)
/* 1940 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1944 */ jalr   $t9
/* 1948 */ nop
/* 194C */ sw     $v0, 0x24($sp)
/* 1950 */ lw     $gp, 0x18($sp)
/* 1954 */ lw     $t6, 0xB8($s0)
/* 1958 */ addiu  $t7, $zero, 0xFF
/* 195C */ lw     $at, GOT_ro($gp)
/* 1960 */ sw     $t6, 0x20($sp)
/* 1964 */ sb     $t7, 0x84A($t6)
/* 1968 */ lw     $t9, 0x2C($sp)
/* 196C */ lwc1   $f4, %lo(ro_A0)($at)
/* 1970 */ or     $a0, $s0, $zero
/* 1974 */ swc1   $f4, 0x298($t9)
/* 1978 */ lh     $t0, 0xA0($s0)
/* 197C */ beql   $t0, $zero, .L19A0
/* 1980 */ lbu    $t1, 0xAF($s0)
/* 1984 */ lw     $t9, GOT_objSetAnim($gp)
/* 1988 */ or     $a1, $zero, $zero
/* 198C */ addiu  $a2, $zero, 0x0
/* 1990 */ jalr   $t9
/* 1994 */ or     $a3, $zero, $zero
/* 1998 */ lw     $gp, 0x18($sp)
/* 199C */ lbu    $t1, 0xAF($s0)
.L19A0:
/* 19A0 */ addiu  $a0, $zero, 0x617
/* 19A4 */ andi   $t2, $t1, 0xFFF7
/* 19A8 */ sb     $t2, 0xAF($s0)
/* 19AC */ lw     $t9, GOT_bitTableGet($gp)
/* 19B0 */ jalr   $t9
/* 19B4 */ nop
/* 19B8 */ bnez   $v0, .L19E4
/* 19BC */ lw     $gp, 0x18($sp)
/* 19C0 */ lw     $t9, GOT_text($gp)
/* 19C4 */ lw     $t3, 0x20($sp)
/* 19C8 */ addiu  $a1, $zero, 0x1
/* 19CC */ addiu  $t9, $t9, %lo(SPShopKeeper_pushState)
/* 19D0 */ jalr   $t9
/* 19D4 */ lw     $a0, 0x828($t3)
/* 19D8 */ lw     $gp, 0x18($sp)
/* 19DC */ b      .L1A60
/* 19E0 */ addiu  $v0, $zero, 0x7
.L19E4:
/* 19E4 */ lw     $t9, GOT_text($gp)
/* 19E8 */ or     $a0, $s0, $zero
/* 19EC */ lw     $a1, 0x24($sp)
/* 19F0 */ addiu  $t9, $t9, %lo(SPShopKeeper_faceTarget)
/* 19F4 */ jalr   $t9
/* 19F8 */ or     $a2, $zero, $zero
/* 19FC */ lw     $gp, 0x18($sp)
/* 1A00 */ or     $a0, $s0, $zero
/* 1A04 */ lw     $a1, 0x20($sp)
/* 1A08 */ lw     $t9, GOT_text($gp)
/* 1A0C */ addiu  $t9, $t9, %lo(SPShopKeeper_hover)
/* 1A10 */ jalr   $t9
/* 1A14 */ nop
/* 1A18 */ lbu    $t4, 0xAF($s0)
/* 1A1C */ lw     $gp, 0x18($sp)
/* 1A20 */ andi   $t5, $t4, 0x1
/* 1A24 */ beql   $t5, $zero, .L1A60
/* 1A28 */ or     $v0, $zero, $zero
/* 1A2C */ lw     $t9, GOT_bitTableSet($gp)
/* 1A30 */ addiu  $a0, $zero, 0x61D
/* 1A34 */ addiu  $a1, $zero, 0x1
/* 1A38 */ jalr   $t9
/* 1A3C */ nop
/* 1A40 */ lw     $gp, 0x18($sp)
/* 1A44 */ or     $a0, $zero, $zero
/* 1A48 */ ori    $a1, $zero, 0x8000
/* 1A4C */ lw     $t9, GOT_joyMaskButtons($gp)
/* 1A50 */ jalr   $t9
/* 1A54 */ nop
/* 1A58 */ lw     $gp, 0x18($sp)
/* 1A5C */ or     $v0, $zero, $zero
.L1A60:
/* 1A60 */ lw     $ra, 0x1C($sp)
/* 1A64 */ lw     $s0, 0x14($sp)
/* 1A68 */ addiu  $sp, $sp, 0x28
/* 1A6C */ jr     $ra
/* 1A70 */ nop

# state 3: invisible; ends when time is up or the goal is reached, bit 0x624 won, 0x625 lost
glabel SPShopKeeper_stateScarabGame
/* 1A74 */ lui    $gp, 0x0
/* 1A78 */ ori    $gp, $gp, 0x0
/* 1A7C */ nop
/* 1A80 */ addiu  $sp, $sp, -0x40
/* 1A84 */ sw     $ra, 0x24($sp)
/* 1A88 */ sw     $gp, 0x20($sp)
/* 1A8C */ sw     $a0, 0x40($sp)
/* 1A90 */ sw     $a1, 0x44($sp)
/* 1A94 */ sw     $a2, 0x48($sp)
/* 1A98 */ lw     $t6, 0x40($sp)
/* 1A9C */ addiu  $a1, $sp, 0x38
/* 1AA0 */ addiu  $a2, $sp, 0x34
/* 1AA4 */ lbu    $t7, 0xAF($t6)
/* 1AA8 */ lw     $v0, 0xB8($t6)
/* 1AAC */ addiu  $a3, $sp, 0x30
/* 1AB0 */ ori    $t8, $t7, 0x8
/* 1AB4 */ sb     $t8, 0xAF($t6)
/* 1AB8 */ lw     $a0, 0x82C($v0)
/* 1ABC */ sb     $zero, 0x84A($v0)
/* 1AC0 */ lw     $t9, 0x68($a0)
/* 1AC4 */ lw     $t0, 0x0($t9)
/* 1AC8 */ lw     $t9, 0x54($t0)
/* 1ACC */ jalr   $t9
/* 1AD0 */ nop
/* 1AD4 */ lw     $gp, 0x20($sp)
/* 1AD8 */ lw     $t1, 0x34($sp)
/* 1ADC */ lw     $t2, 0x38($sp)
/* 1AE0 */ lw     $t9, GOT_timerIsFinished($gp)
/* 1AE4 */ subu   $t3, $t1, $t2
/* 1AE8 */ jalr   $t9
/* 1AEC */ sw     $t3, 0x34($sp)
/* 1AF0 */ bnez   $v0, .L1B0C
/* 1AF4 */ lw     $gp, 0x20($sp)
/* 1AF8 */ lw     $t4, 0x34($sp)
/* 1AFC */ lw     $t5, 0x30($sp)
/* 1B00 */ slt    $at, $t4, $t5
/* 1B04 */ bnel   $at, $zero, .L1BF0
/* 1B08 */ or     $v0, $zero, $zero
.L1B0C:
/* 1B0C */ lw     $t9, GOT_timerStop($gp)
/* 1B10 */ jalr   $t9
/* 1B14 */ nop
/* 1B18 */ lw     $gp, 0x20($sp)
/* 1B1C */ addiu  $a0, $zero, 0x1
/* 1B20 */ lw     $t9, GOT_menuRequest($gp)
/* 1B24 */ jalr   $t9
/* 1B28 */ nop
/* 1B2C */ lw     $gp, 0x20($sp)
/* 1B30 */ addiu  $a0, $zero, 0x626
/* 1B34 */ or     $a1, $zero, $zero
/* 1B38 */ lw     $t9, GOT_bitTableSet($gp)
/* 1B3C */ jalr   $t9
/* 1B40 */ nop
/* 1B44 */ lw     $t7, 0x34($sp)
/* 1B48 */ lw     $t8, 0x30($sp)
/* 1B4C */ lw     $gp, 0x20($sp)
/* 1B50 */ slt    $at, $t7, $t8
/* 1B54 */ bnez   $at, .L1B78
/* 1B58 */ nop
/* 1B5C */ lw     $t9, GOT_bitTableSet($gp)
/* 1B60 */ addiu  $a0, $zero, 0x624
/* 1B64 */ addiu  $a1, $zero, 0x1
/* 1B68 */ jalr   $t9
/* 1B6C */ nop
/* 1B70 */ b      .L1B90
/* 1B74 */ lw     $gp, 0x20($sp)
.L1B78:
/* 1B78 */ lw     $t9, GOT_bitTableSet($gp)
/* 1B7C */ addiu  $a0, $zero, 0x625
/* 1B80 */ addiu  $a1, $zero, 0x1
/* 1B84 */ jalr   $t9
/* 1B88 */ nop
/* 1B8C */ lw     $gp, 0x20($sp)
.L1B90:
/* 1B90 */ lw     $t0, GOT_gDLL_gameplay($gp)
/* 1B94 */ lw     $t6, 0x40($sp)
/* 1B98 */ addiu  $a1, $zero, 0x6
/* 1B9C */ lw     $t0, 0x0($t0)
/* 1BA0 */ or     $a2, $zero, $zero
/* 1BA4 */ lb     $a0, 0xAC($t6)
/* 1BA8 */ lw     $t9, 0x0($t0)
/* 1BAC */ lw     $t9, 0x50($t9)  # gDLL_gameplay[19]
/* 1BB0 */ jalr   $t9
/* 1BB4 */ nop
/* 1BB8 */ lw     $gp, 0x20($sp)
/* 1BBC */ sw     $zero, 0x10($sp)
/* 1BC0 */ or     $a0, $zero, $zero
/* 1BC4 */ lw     $t1, GOT_gDLL_amseq2($gp)
/* 1BC8 */ addiu  $a1, $zero, 0xF3
/* 1BCC */ or     $a2, $zero, $zero
/* 1BD0 */ lw     $t1, 0x0($t1)
/* 1BD4 */ or     $a3, $zero, $zero
/* 1BD8 */ lw     $t2, 0x0($t1)
/* 1BDC */ lw     $t9, 0x4($t2)  # gDLL_amseq2[0]
/* 1BE0 */ jalr   $t9
/* 1BE4 */ nop
/* 1BE8 */ lw     $gp, 0x20($sp)
/* 1BEC */ or     $v0, $zero, $zero
.L1BF0:
/* 1BF0 */ lw     $ra, 0x24($sp)
/* 1BF4 */ addiu  $sp, $sp, 0x40
/* 1BF8 */ jr     $ra
/* 1BFC */ nop

# state 4: waits for bit 0x617, then appears
glabel SPShopKeeper_stateGone
/* 1C00 */ lui    $gp, 0x0
/* 1C04 */ ori    $gp, $gp, 0x0
/* 1C08 */ nop
/* 1C0C */ addiu  $sp, $sp, -0x20
/* 1C10 */ sw     $ra, 0x1C($sp)
/* 1C14 */ sw     $gp, 0x18($sp)
/* 1C18 */ sw     $a0, 0x20($sp)
/* 1C1C */ sw     $a1, 0x24($sp)
/* 1C20 */ sw     $a2, 0x28($sp)
/* 1C24 */ lw     $t9, GOT_bitTableGet($gp)
/* 1C28 */ addiu  $a0, $zero, 0x617
/* 1C2C */ jalr   $t9
/* 1C30 */ nop
/* 1C34 */ beqz   $v0, .L1C44
/* 1C38 */ lw     $gp, 0x18($sp)
/* 1C3C */ b      .L1C48
/* 1C40 */ addiu  $v0, $zero, 0x6
.L1C44:
/* 1C44 */ or     $v0, $zero, $zero
.L1C48:
/* 1C48 */ lw     $ra, 0x1C($sp)
/* 1C4C */ addiu  $sp, $sp, 0x20
/* 1C50 */ jr     $ra
/* 1C54 */ nop

# state 5: jumps to the spot nearest the player and fades in, then takes the state from the stack
glabel SPShopKeeper_stateAppear
/* 1C58 */ lui    $gp, 0x0
/* 1C5C */ ori    $gp, $gp, 0x0
/* 1C60 */ nop
/* 1C64 */ addiu  $sp, $sp, -0x48
/* 1C68 */ sw     $ra, 0x24($sp)
/* 1C6C */ sw     $gp, 0x20($sp)
/* 1C70 */ sw     $s0, 0x1C($sp)
/* 1C74 */ sw     $a0, 0x48($sp)
/* 1C78 */ sw     $a1, 0x4C($sp)
/* 1C7C */ sw     $a2, 0x50($sp)
/* 1C80 */ lw     $t7, GOT_data($gp)
/* 1C84 */ addiu  $t6, $sp, 0x40
/* 1C88 */ addiu  $t7, $t7, %lo(data_14)
/* 1C8C */ lw     $at, 0x0($t7)
/* 1C90 */ lw     $t1, 0x4($t7)
/* 1C94 */ sw     $at, 0x0($t6)
/* 1C98 */ sw     $t1, 0x4($t6)
/* 1C9C */ lw     $t9, GOT_objGetPlayer($gp)
/* 1CA0 */ jalr   $t9
/* 1CA4 */ nop
/* 1CA8 */ lw     $t2, 0x4C($sp)
/* 1CAC */ lw     $a1, 0x48($sp)
/* 1CB0 */ lw     $gp, 0x20($sp)
/* 1CB4 */ lb     $t3, 0x272($t2)
/* 1CB8 */ lw     $s0, 0xB8($a1)
/* 1CBC */ beqz   $t3, .L1E10
/* 1CC0 */ lbu    $t0, 0x84A($s0)
/* 1CC4 */ lw     $t9, GOT_stackIsEmpty($gp)
/* 1CC8 */ lw     $a0, 0x828($s0)
/* 1CCC */ sw     $t0, 0x30($sp)
/* 1CD0 */ jalr   $t9
/* 1CD4 */ sw     $v0, 0x38($sp)
/* 1CD8 */ lw     $gp, 0x20($sp)
/* 1CDC */ lw     $v1, 0x38($sp)
/* 1CE0 */ beqz   $v0, .L1E10
/* 1CE4 */ lw     $t0, 0x30($sp)
/* 1CE8 */ lw     $t9, GOT_gDLL_curves($gp)
/* 1CEC */ lwc1   $f12, 0xC($v1)
/* 1CF0 */ lwc1   $f14, 0x10($v1)
/* 1CF4 */ lw     $a2, 0x14($v1)
/* 1CF8 */ lw     $t9, 0x0($t9)
/* 1CFC */ addiu  $t4, $zero, 0x2
/* 1D00 */ addiu  $t5, $zero, -0x1
/* 1D04 */ sw     $t5, 0x14($sp)
/* 1D08 */ sw     $t4, 0x10($sp)
/* 1D0C */ sw     $t0, 0x30($sp)
/* 1D10 */ lw     $t8, 0x0($t9)
/* 1D14 */ addiu  $a3, $sp, 0x40
/* 1D18 */ lw     $t9, 0x14($t8)  # gDLL_curves[4]
/* 1D1C */ jalr   $t9
/* 1D20 */ nop
/* 1D24 */ addiu  $at, $zero, -0x1
/* 1D28 */ lw     $gp, 0x20($sp)
/* 1D2C */ lw     $t0, 0x30($sp)
/* 1D30 */ beq    $v0, $at, .L1DAC
/* 1D34 */ or     $a0, $v0, $zero
/* 1D38 */ lw     $t6, GOT_gDLL_curves($gp)
/* 1D3C */ sw     $t0, 0x30($sp)
/* 1D40 */ lw     $t6, 0x0($t6)
/* 1D44 */ lw     $t7, 0x0($t6)
/* 1D48 */ lw     $t9, 0x1C($t7)  # gDLL_curves[6]
/* 1D4C */ jalr   $t9
/* 1D50 */ nop
/* 1D54 */ sw     $v0, 0x3C($sp)
/* 1D58 */ lw     $a1, 0x48($sp)
/* 1D5C */ lwc1   $f4, 0x8($v0)
/* 1D60 */ lw     $gp, 0x20($sp)
/* 1D64 */ lw     $t0, 0x30($sp)
/* 1D68 */ lui    $at, 0x40C0
/* 1D6C */ swc1   $f4, 0xC($a1)
/* 1D70 */ mtc1   $at, $f0
/* 1D74 */ lwc1   $f6, 0xC($v0)
/* 1D78 */ add.s  $f8, $f6, $f0
/* 1D7C */ swc1   $f8, 0x10($a1)
/* 1D80 */ lwc1   $f10, 0x10($v0)
/* 1D84 */ swc1   $f10, 0x14($a1)
/* 1D88 */ lb     $t1, 0x2C($v0)
/* 1D8C */ sll    $t2, $t1, 8
/* 1D90 */ sh     $t2, 0x0($a1)
/* 1D94 */ lwc1   $f16, 0xC($v0)
/* 1D98 */ sh     $zero, 0x83E($s0)
/* 1D9C */ add.s  $f18, $f16, $f0
/* 1DA0 */ swc1   $f18, 0x834($s0)
/* 1DA4 */ lb     $t3, 0x19($v0)
/* 1DA8 */ sb     $t3, 0x847($s0)
.L1DAC:
/* 1DAC */ lw     $t4, 0x3C($sp)
/* 1DB0 */ addiu  $at, $zero, 0x2
/* 1DB4 */ lb     $t5, 0x19($t4)
/* 1DB8 */ bne    $t5, $at, .L1DE4
/* 1DBC */ nop
/* 1DC0 */ lw     $t9, GOT_text($gp)
/* 1DC4 */ lw     $a0, 0x828($s0)
/* 1DC8 */ sw     $t0, 0x30($sp)
/* 1DCC */ addiu  $t9, $t9, %lo(SPShopKeeper_pushState)
/* 1DD0 */ jalr   $t9
/* 1DD4 */ addiu  $a1, $zero, 0x1
/* 1DD8 */ lw     $gp, 0x20($sp)
/* 1DDC */ b      .L1E04
/* 1DE0 */ lw     $t0, 0x30($sp)
.L1DE4:
/* 1DE4 */ lw     $t9, GOT_text($gp)
/* 1DE8 */ lw     $a0, 0x828($s0)
/* 1DEC */ sw     $t0, 0x30($sp)
/* 1DF0 */ addiu  $t9, $t9, %lo(SPShopKeeper_pushState)
/* 1DF4 */ jalr   $t9
/* 1DF8 */ addiu  $a1, $zero, 0x2
/* 1DFC */ lw     $gp, 0x20($sp)
/* 1E00 */ lw     $t0, 0x30($sp)
.L1E04:
/* 1E04 */ mtc1   $zero, $f4
/* 1E08 */ lw     $t8, 0x4C($sp)
/* 1E0C */ swc1   $f4, 0x278($t8)
.L1E10:
/* 1E10 */ lw     $t6, GOT_D_8008C950($gp)
/* 1E14 */ or     $v0, $zero, $zero
/* 1E18 */ lbu    $t6, 0x0($t6)
/* 1E1C */ sll    $t7, $t6, 2
/* 1E20 */ addu   $t0, $t0, $t7
/* 1E24 */ slti   $at, $t0, 0x100
/* 1E28 */ bnel   $at, $zero, .L1E38
/* 1E2C */ andi   $t9, $t0, 0xFF
/* 1E30 */ addiu  $t0, $zero, 0xFF
/* 1E34 */ andi   $t9, $t0, 0xFF
.L1E38:
/* 1E38 */ addiu  $at, $zero, 0xFF
/* 1E3C */ bne    $t9, $at, .L1E64
/* 1E40 */ sb     $t0, 0x84A($s0)
/* 1E44 */ lw     $t9, GOT_text($gp)
/* 1E48 */ lw     $a0, 0x828($s0)
/* 1E4C */ addiu  $t9, $t9, %lo(SPShopKeeper_popState)
/* 1E50 */ jalr   $t9
/* 1E54 */ nop
/* 1E58 */ lw     $gp, 0x20($sp)
/* 1E5C */ b      .L1E64
/* 1E60 */ addiu  $v0, $v0, 0x1
.L1E64:
/* 1E64 */ lw     $ra, 0x24($sp)
/* 1E68 */ lw     $s0, 0x1C($sp)
/* 1E6C */ addiu  $sp, $sp, 0x48
/* 1E70 */ jr     $ra
/* 1E74 */ nop

# state 6: fades out, then takes the state from the stack
glabel SPShopKeeper_stateVanish
/* 1E78 */ lui    $gp, 0x0
/* 1E7C */ ori    $gp, $gp, 0x0
/* 1E80 */ nop
/* 1E84 */ addiu  $sp, $sp, -0x20
/* 1E88 */ sw     $ra, 0x1C($sp)
/* 1E8C */ sw     $gp, 0x18($sp)
/* 1E90 */ sw     $a2, 0x28($sp)
/* 1E94 */ lw     $t6, GOT_D_8008C950($gp)
/* 1E98 */ lw     $v1, 0xB8($a0)
/* 1E9C */ mtc1   $zero, $f4
/* 1EA0 */ lbu    $t6, 0x0($t6)
/* 1EA4 */ lbu    $v0, 0x84A($v1)
/* 1EA8 */ sll    $t7, $t6, 2
/* 1EAC */ subu   $v0, $v0, $t7
/* 1EB0 */ bgezl  $v0, .L1EC0
/* 1EB4 */ sb     $v0, 0x84A($v1)
/* 1EB8 */ or     $v0, $zero, $zero
/* 1EBC */ sb     $v0, 0x84A($v1)
.L1EC0:
/* 1EC0 */ swc1   $f4, 0x278($a1)
/* 1EC4 */ lbu    $t8, 0x84A($v1)
/* 1EC8 */ or     $v0, $zero, $zero
/* 1ECC */ bnez   $t8, .L1EF4
/* 1ED0 */ nop
/* 1ED4 */ lw     $t9, GOT_text($gp)
/* 1ED8 */ lw     $a0, 0x828($v1)
/* 1EDC */ addiu  $t9, $t9, %lo(SPShopKeeper_popState)
/* 1EE0 */ jalr   $t9
/* 1EE4 */ nop
/* 1EE8 */ lw     $gp, 0x18($sp)
/* 1EEC */ b      .L1EF4
/* 1EF0 */ addiu  $v0, $v0, 0x1
.L1EF4:
/* 1EF4 */ lw     $ra, 0x1C($sp)
/* 1EF8 */ addiu  $sp, $sp, 0x20
/* 1EFC */ jr     $ra
/* 1F00 */ nop

# state 7: returns 0
glabel SPShopKeeper_emptyState7
/* 1F04 */ sw     $a0, 0x0($sp)
/* 1F08 */ sw     $a1, 0x4($sp)
/* 1F0C */ sw     $a2, 0x8($sp)
/* 1F10 */ or     $v0, $zero, $zero
/* 1F14 */ jr     $ra
/* 1F18 */ nop

# same code as BigScorpionRobo_stateEmpty
glabel SPShopKeeper_stateEmpty
/* 1F1C */ sw     $a0, 0x0($sp)
/* 1F20 */ sw     $a1, 0x4($sp)
/* 1F24 */ sw     $a2, 0x8($sp)
/* 1F28 */ or     $v0, $zero, $zero
/* 1F2C */ jr     $ra
/* 1F30 */ nop
/* 1F34 */ nop
/* 1F38 */ nop
/* 1F3C */ nop

dll_rodata
ro_0:
    .asciz "TREX: state stack overflow\n"
    .balign 4
    .asciz "DISAPPEAR\n"
    .balign 4
    .asciz "APPEAR\n"
    .balign 4
    .asciz "SHOP KEEPER: Cannot find valid attach node\n"
    .balign 4
ro_5C:
    .word 0x3DCCCCCD  # 0.1f
ro_60:
    .word 0x461C4000  # 10000f
ro_64:
    .word 0x3DCCCCCD  # 0.1f
jtbl_68:
    .gpword .LC4C
    .gpword .LC80
    .gpword .LCB4
    .gpword .LCEC
    .gpword .LD3C
    .gpword .LD84
    .gpword .LDCC
    .gpword .LE14
ro_88:
    .word 0x3BE56042  # 0.007f
ro_8C:
    .word 0x3BE56042  # 0.007f
ro_90:
    .word 0xBC4CCCCD  # -0.0125f
ro_94:
    .word 0xBF666666  # -0.9f
ro_98:
    .word 0x3CA3D70A  # 0.02f
ro_9C:
    .word 0xBB03126F  # -0.002f
ro_A0:
    .word 0x3BE56042  # 0.007f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00130011
data_4:
    .word 0x3C23D70A  # 0.01f
    .word 0x3C4CCCCD  # 0.0125f
data_C:
    .word 0x00000000
data_10:
    .word 0x00190000
data_14:
    .word 0x00000002
    .word 0x00000003
    .word 0x00000000

dll_bss
bss_0: .space 0x20
bss_20: .space 0x10
