# DLL 779 (id 0x823A): WCLevelControl (objects: WCLevelControl)
# text 0x1DC0, rodata 0x150, data 0x100, bss 0x80
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   WCLevelControl_ctor
dll_dtor   WCLevelControl_dtor
dll_export WCLevelControl_setup  # 0
dll_export WCLevelControl_control  # 1
dll_export WCLevelControl_update  # 2
dll_export WCLevelControl_print  # 3
dll_export WCLevelControl_free  # 4
dll_export WCLevelControl_getModelFlags  # 5
dll_export WCLevelControl_getStateSize  # 6
dll_export WCLevelControl_sunTileToWorld  # 7
dll_export WCLevelControl_sunWorldToTile  # 8
dll_export WCLevelControl_sunSetTile  # 9
dll_export WCLevelControl_sunGetTile  # 10
dll_export WCLevelControl_sunFindStart  # 11
dll_export WCLevelControl_sunFindSolved  # 12
dll_export WCLevelControl_sunFindSlideEnd  # 13
dll_export WCLevelControl_moonTileToWorld  # 14
dll_export WCLevelControl_moonWorldToTile  # 15
dll_export WCLevelControl_moonSetTile  # 16
dll_export WCLevelControl_moonGetTile  # 17
dll_export WCLevelControl_moonFindStart  # 18
dll_export WCLevelControl_moonFindSolved  # 19
dll_export WCLevelControl_moonFindSlideEnd  # 20
dll_header_end

dll_got
got_import bitTableGet, 0x10
got_import objAddObjectType, 0x14
got_import bitTableSet, 0x18
got_import envFxActionStart, 0x1C
got_import envLightFxStart, 0x20
got_import gDLL_gameplay, 0x24
got_import gDLL_newday, 0x28
got_import objDrawModel, 0x2C
got_import objFreeObjectType, 0x30
got_import trackGetBlockCorner, 0x34
got_func   WCLevelControl_sunTileToWorld, 0x38
got_func   WCLevelControl_moonTileToWorld, 0x3C
got_import D_8008C958, 0x40
got_import gDLL_amseq2, 0x44
got_import timerStart, 0x48
got_import timerPlaySound, 0x4C
got_import timerCancel, 0x50
got_import gDLL_animseq, 0x54
got_import timerIsFinished, 0x58
got_import bcopy, 0x5C
dll_gp_relocs
    .word WCLevelControl_setup
    .word WCLevelControl_control
    .word WCLevelControl_print
    .word WCLevelControl_free
    .word WCLevelControl_sunTileToWorld
    .word WCLevelControl_sunWorldToTile
    .word WCLevelControl_sunSetTile
    .word WCLevelControl_sunGetTile
    .word WCLevelControl_sunFindStart
    .word WCLevelControl_sunFindSolved
    .word WCLevelControl_sunFindSlideEnd
    .word WCLevelControl_moonTileToWorld
    .word WCLevelControl_moonWorldToTile
    .word WCLevelControl_moonSetTile
    .word WCLevelControl_moonGetTile
    .word WCLevelControl_moonFindStart
    .word WCLevelControl_moonFindSolved
    .word WCLevelControl_moonFindSlideEnd
    .word WCLevelControl_seqCallback
    .word WCLevelControl_controlAct1
    .word WCLevelControl_controlAct2
    .word WCLevelControl_resetSunPuzzle
    .word WCLevelControl_resetMoonPuzzle
dll_data_relocs
dll_got_end

dll_text

glabel WCLevelControl_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WCLevelControl_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WCLevelControl_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x20
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a1, 0x24($sp)
/* 0038 */ sw     $a2, 0x28($sp)
/* 003C */ lw     $t6, GOT_text($gp)
/* 0040 */ lw     $t9, GOT_text($gp)
/* 0044 */ lw     $s0, 0xB8($a0)
/* 0048 */ addiu  $t6, $t6, %lo(WCLevelControl_seqCallback)
/* 004C */ sw     $t6, 0xBC($a0)
/* 0050 */ addiu  $t9, $t9, %lo(WCLevelControl_resetSunPuzzle)
/* 0054 */ jalr   $t9
/* 0058 */ sw     $a0, 0x20($sp)
/* 005C */ lw     $gp, 0x18($sp)
/* 0060 */ lw     $t9, GOT_text($gp)
/* 0064 */ addiu  $t9, $t9, %lo(WCLevelControl_resetMoonPuzzle)
/* 0068 */ jalr   $t9
/* 006C */ nop
/* 0070 */ lw     $gp, 0x18($sp)
/* 0074 */ addiu  $a0, $zero, 0x7FA
/* 0078 */ lw     $t9, GOT_bitTableGet($gp)
/* 007C */ jalr   $t9
/* 0080 */ nop
/* 0084 */ beqz   $v0, .L98
/* 0088 */ lw     $gp, 0x18($sp)
/* 008C */ lbu    $t7, 0x5($s0)
/* 0090 */ ori    $t8, $t7, 0x8
/* 0094 */ sb     $t8, 0x5($s0)
.L98:
/* 0098 */ lw     $t9, GOT_bitTableGet($gp)
/* 009C */ addiu  $a0, $zero, 0x7F9
/* 00A0 */ jalr   $t9
/* 00A4 */ nop
/* 00A8 */ beqz   $v0, .LBC
/* 00AC */ lw     $gp, 0x18($sp)
/* 00B0 */ lbu    $t9, 0x5($s0)
/* 00B4 */ ori    $t0, $t9, 0x4
/* 00B8 */ sb     $t0, 0x5($s0)
.LBC:
/* 00BC */ lw     $t9, GOT_bitTableGet($gp)
/* 00C0 */ addiu  $a0, $zero, 0x813
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ beqz   $v0, .LE0
/* 00D0 */ lw     $gp, 0x18($sp)
/* 00D4 */ lbu    $t1, 0x5($s0)
/* 00D8 */ ori    $t2, $t1, 0x20
/* 00DC */ sb     $t2, 0x5($s0)
.LE0:
/* 00E0 */ lw     $t9, GOT_bitTableGet($gp)
/* 00E4 */ addiu  $a0, $zero, 0x812
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ beqz   $v0, .L104
/* 00F4 */ lw     $gp, 0x18($sp)
/* 00F8 */ lbu    $t3, 0x5($s0)
/* 00FC */ ori    $t4, $t3, 0x10
/* 0100 */ sb     $t4, 0x5($s0)
.L104:
/* 0104 */ lw     $t9, GOT_bitTableGet($gp)
/* 0108 */ addiu  $a0, $zero, 0x2A5
/* 010C */ jalr   $t9
/* 0110 */ nop
/* 0114 */ beqz   $v0, .L128
/* 0118 */ lw     $gp, 0x18($sp)
/* 011C */ lbu    $t5, 0x5($s0)
/* 0120 */ ori    $t6, $t5, 0x40
/* 0124 */ sb     $t6, 0x5($s0)
.L128:
/* 0128 */ lw     $t9, GOT_objAddObjectType($gp)
/* 012C */ lw     $a0, 0x20($sp)
/* 0130 */ addiu  $a1, $zero, 0xA
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x18($sp)
/* 0140 */ addiu  $a0, $zero, 0x226
/* 0144 */ addiu  $a1, $zero, 0x1
/* 0148 */ lw     $t9, GOT_bitTableSet($gp)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ addiu  $a0, $zero, 0x2A6
/* 015C */ addiu  $a1, $zero, 0x1
/* 0160 */ lw     $t9, GOT_bitTableSet($gp)
/* 0164 */ jalr   $t9
/* 0168 */ nop
/* 016C */ lw     $gp, 0x18($sp)
/* 0170 */ addiu  $a0, $zero, 0x206
/* 0174 */ addiu  $a1, $zero, 0x1
/* 0178 */ lw     $t9, GOT_bitTableSet($gp)
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $gp, 0x18($sp)
/* 0188 */ addiu  $a0, $zero, 0x25F
/* 018C */ addiu  $a1, $zero, 0x1
/* 0190 */ lw     $t9, GOT_bitTableSet($gp)
/* 0194 */ jalr   $t9
/* 0198 */ nop
/* 019C */ lw     $gp, 0x18($sp)
/* 01A0 */ lw     $ra, 0x1C($sp)
/* 01A4 */ lw     $s0, 0x14($sp)
/* 01A8 */ addiu  $sp, $sp, 0x20
/* 01AC */ jr     $ra
/* 01B0 */ nop

# export 1
glabel WCLevelControl_control
/* 01B4 */ lui    $gp, 0x0
/* 01B8 */ ori    $gp, $gp, 0x0
/* 01BC */ nop
/* 01C0 */ addiu  $sp, $sp, -0x38
/* 01C4 */ sw     $s0, 0x1C($sp)
/* 01C8 */ or     $s0, $a0, $zero
/* 01CC */ sw     $ra, 0x24($sp)
/* 01D0 */ sw     $gp, 0x20($sp)
/* 01D4 */ lw     $t6, 0xB8($s0)
/* 01D8 */ or     $a0, $s0, $zero
/* 01DC */ sw     $t6, 0x34($sp)
/* 01E0 */ lw     $t7, 0xDC($s0)
/* 01E4 */ bnez   $t7, .L294
/* 01E8 */ nop
/* 01EC */ lw     $t9, GOT_envFxActionStart($gp)
/* 01F0 */ or     $a1, $s0, $zero
/* 01F4 */ addiu  $a2, $zero, 0x1FB
/* 01F8 */ jalr   $t9
/* 01FC */ or     $a3, $zero, $zero
/* 0200 */ lw     $gp, 0x20($sp)
/* 0204 */ or     $a0, $s0, $zero
/* 0208 */ or     $a1, $s0, $zero
/* 020C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0210 */ addiu  $a2, $zero, 0x1FC
/* 0214 */ or     $a3, $zero, $zero
/* 0218 */ jalr   $t9
/* 021C */ nop
/* 0220 */ lw     $gp, 0x20($sp)
/* 0224 */ or     $a0, $s0, $zero
/* 0228 */ or     $a1, $s0, $zero
/* 022C */ lw     $t9, GOT_envFxActionStart($gp)
/* 0230 */ addiu  $a2, $zero, 0x149
/* 0234 */ or     $a3, $zero, $zero
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x20($sp)
/* 0244 */ or     $a0, $s0, $zero
/* 0248 */ or     $a1, $s0, $zero
/* 024C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0250 */ addiu  $a2, $zero, 0x97
/* 0254 */ or     $a3, $zero, $zero
/* 0258 */ sw     $zero, 0x10($sp)
/* 025C */ jalr   $t9
/* 0260 */ sw     $zero, 0x14($sp)
/* 0264 */ lw     $gp, 0x20($sp)
/* 0268 */ or     $a0, $s0, $zero
/* 026C */ or     $a1, $s0, $zero
/* 0270 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0274 */ addiu  $a2, $zero, 0x24F
/* 0278 */ or     $a3, $zero, $zero
/* 027C */ sw     $zero, 0x10($sp)
/* 0280 */ jalr   $t9
/* 0284 */ sw     $zero, 0x14($sp)
/* 0288 */ lw     $gp, 0x20($sp)
/* 028C */ addiu  $t8, $zero, 0x1
/* 0290 */ sw     $t8, 0xDC($s0)
.L294:
/* 0294 */ lw     $t9, GOT_gDLL_gameplay($gp)
/* 0298 */ lb     $a0, 0xAC($s0)
/* 029C */ lw     $t9, 0x0($t9)
/* 02A0 */ lw     $t0, 0x0($t9)
/* 02A4 */ lw     $t9, 0x40($t0)  # gDLL_gameplay[15]
/* 02A8 */ jalr   $t9
/* 02AC */ nop
/* 02B0 */ addiu  $at, $zero, 0x1
/* 02B4 */ beq    $v0, $at, .L2C8
/* 02B8 */ lw     $gp, 0x20($sp)
/* 02BC */ addiu  $at, $zero, 0x2
/* 02C0 */ beq    $v0, $at, .L2E8
/* 02C4 */ nop
.L2C8:
/* 02C8 */ lw     $t9, GOT_text($gp)
/* 02CC */ or     $a0, $s0, $zero
/* 02D0 */ lw     $a1, 0x34($sp)
/* 02D4 */ addiu  $t9, $t9, %lo(WCLevelControl_controlAct1)
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ b      .L304
/* 02E4 */ lw     $gp, 0x20($sp)
.L2E8:
/* 02E8 */ lw     $t9, GOT_text($gp)
/* 02EC */ or     $a0, $s0, $zero
/* 02F0 */ lw     $a1, 0x34($sp)
/* 02F4 */ addiu  $t9, $t9, %lo(WCLevelControl_controlAct2)
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $gp, 0x20($sp)
.L304:
/* 0304 */ lw     $t1, GOT_gDLL_newday($gp)
/* 0308 */ addiu  $a0, $sp, 0x30
/* 030C */ lw     $t1, 0x0($t1)
/* 0310 */ lw     $t2, 0x0($t1)
/* 0314 */ lw     $t9, 0x24($t2)  # gDLL_newday[8]
/* 0318 */ jalr   $t9
/* 031C */ nop
/* 0320 */ beqz   $v0, .L35C
/* 0324 */ lw     $gp, 0x20($sp)
/* 0328 */ lw     $t9, GOT_bitTableSet($gp)
/* 032C */ addiu  $a0, $zero, 0x7F3
/* 0330 */ addiu  $a1, $zero, 0x1
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ lw     $gp, 0x20($sp)
/* 0340 */ addiu  $a0, $zero, 0x7F1
/* 0344 */ or     $a1, $zero, $zero
/* 0348 */ lw     $t9, GOT_bitTableSet($gp)
/* 034C */ jalr   $t9
/* 0350 */ nop
/* 0354 */ b      .L38C
/* 0358 */ lw     $gp, 0x20($sp)
.L35C:
/* 035C */ lw     $t9, GOT_bitTableSet($gp)
/* 0360 */ addiu  $a0, $zero, 0x7F3
/* 0364 */ or     $a1, $zero, $zero
/* 0368 */ jalr   $t9
/* 036C */ nop
/* 0370 */ lw     $gp, 0x20($sp)
/* 0374 */ addiu  $a0, $zero, 0x7F1
/* 0378 */ addiu  $a1, $zero, 0x1
/* 037C */ lw     $t9, GOT_bitTableSet($gp)
/* 0380 */ jalr   $t9
/* 0384 */ nop
/* 0388 */ lw     $gp, 0x20($sp)
.L38C:
/* 038C */ lw     $ra, 0x24($sp)
/* 0390 */ lw     $s0, 0x1C($sp)
/* 0394 */ addiu  $sp, $sp, 0x38
/* 0398 */ jr     $ra
/* 039C */ nop

# export 2
glabel WCLevelControl_update
/* 03A0 */ sw     $a0, 0x0($sp)
/* 03A4 */ jr     $ra
/* 03A8 */ nop

# export 3
glabel WCLevelControl_print
/* 03AC */ lui    $gp, 0x0
/* 03B0 */ ori    $gp, $gp, 0x0
/* 03B4 */ nop
/* 03B8 */ addiu  $sp, $sp, -0x28
/* 03BC */ sw     $ra, 0x24($sp)
/* 03C0 */ sw     $gp, 0x20($sp)
/* 03C4 */ lb     $t6, 0x3F($sp)
/* 03C8 */ lw     $t7, 0x38($sp)
/* 03CC */ lui    $at, 0x3F80
/* 03D0 */ beql   $t6, $zero, .L3F4
/* 03D4 */ lw     $ra, 0x24($sp)
/* 03D8 */ lw     $t9, GOT_objDrawModel($gp)
/* 03DC */ mtc1   $at, $f18
/* 03E0 */ sw     $t7, 0x10($sp)
/* 03E4 */ jalr   $t9
/* 03E8 */ swc1   $f18, 0x14($sp)
/* 03EC */ lw     $gp, 0x20($sp)
/* 03F0 */ lw     $ra, 0x24($sp)
.L3F4:
/* 03F4 */ addiu  $sp, $sp, 0x28
/* 03F8 */ jr     $ra
/* 03FC */ nop

# export 4
glabel WCLevelControl_free
/* 0400 */ lui    $gp, 0x0
/* 0404 */ ori    $gp, $gp, 0x0
/* 0408 */ nop
/* 040C */ addiu  $sp, $sp, -0x20
/* 0410 */ sw     $ra, 0x1C($sp)
/* 0414 */ sw     $gp, 0x18($sp)
/* 0418 */ sw     $a1, 0x24($sp)
/* 041C */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0420 */ addiu  $a1, $zero, 0xA
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lw     $gp, 0x18($sp)
/* 0430 */ lw     $ra, 0x1C($sp)
/* 0434 */ addiu  $sp, $sp, 0x20
/* 0438 */ jr     $ra
/* 043C */ nop

# export 5
glabel WCLevelControl_getModelFlags
/* 0440 */ sw     $a0, 0x0($sp)
/* 0444 */ or     $v0, $zero, $zero
/* 0448 */ jr     $ra
/* 044C */ nop

# export 6
glabel WCLevelControl_getStateSize
/* 0450 */ sw     $a0, 0x0($sp)
/* 0454 */ sw     $a1, 0x4($sp)
/* 0458 */ addiu  $v0, $zero, 0x8
/* 045C */ jr     $ra
/* 0460 */ nop

# centre of tile (x, z) of the day puzzle: 48 wide, from the map block's corner
# export 7
glabel WCLevelControl_sunTileToWorld
/* 0464 */ lui    $gp, 0x0
/* 0468 */ ori    $gp, $gp, 0x0
/* 046C */ nop
/* 0470 */ addiu  $sp, $sp, -0x30
/* 0474 */ sw     $ra, 0x24($sp)
/* 0478 */ sw     $gp, 0x20($sp)
/* 047C */ sw     $a1, 0x34($sp)
/* 0480 */ sw     $a2, 0x38($sp)
/* 0484 */ sw     $a3, 0x3C($sp)
/* 0488 */ lw     $t9, GOT_trackGetBlockCorner($gp)
/* 048C */ lwc1   $f12, 0xC($a0)
/* 0490 */ lwc1   $f14, 0x10($a0)
/* 0494 */ lw     $a2, 0x14($a0)
/* 0498 */ addiu  $t6, $sp, 0x28
/* 049C */ sw     $t6, 0x10($sp)
/* 04A0 */ jalr   $t9
/* 04A4 */ addiu  $a3, $sp, 0x2C
/* 04A8 */ lh     $t7, 0x36($sp)
/* 04AC */ addiu  $v0, $zero, 0x30
/* 04B0 */ lui    $at, 0x41C0
/* 04B4 */ multu  $t7, $v0
/* 04B8 */ mtc1   $at, $f0
/* 04BC */ lui    $at, 0x4200
/* 04C0 */ mtc1   $at, $f6
/* 04C4 */ lwc1   $f4, 0x2C($sp)
/* 04C8 */ lw     $t9, 0x3C($sp)
/* 04CC */ lw     $gp, 0x20($sp)
/* 04D0 */ add.s  $f8, $f4, $f6
/* 04D4 */ lui    $at, 0x4301
/* 04D8 */ mflo   $t8
/* 04DC */ mtc1   $t8, $f10
/* 04E0 */ nop
/* 04E4 */ cvt.s.w $f16, $f10
/* 04E8 */ mtc1   $at, $f10
/* 04EC */ add.s  $f18, $f8, $f16
/* 04F0 */ add.s  $f4, $f18, $f0
/* 04F4 */ swc1   $f4, 0x0($t9)
/* 04F8 */ lh     $t0, 0x3A($sp)
/* 04FC */ lwc1   $f6, 0x28($sp)
/* 0500 */ lw     $t2, 0x40($sp)
/* 0504 */ multu  $t0, $v0
/* 0508 */ add.s  $f8, $f6, $f10
/* 050C */ mflo   $t1
/* 0510 */ mtc1   $t1, $f16
/* 0514 */ nop
/* 0518 */ cvt.s.w $f18, $f16
/* 051C */ add.s  $f4, $f8, $f18
/* 0520 */ add.s  $f6, $f4, $f0
/* 0524 */ swc1   $f6, 0x0($t2)
/* 0528 */ lw     $ra, 0x24($sp)
/* 052C */ jr     $ra
/* 0530 */ addiu  $sp, $sp, 0x30

# tile (x, z) of a place in the day puzzle
# export 8
glabel WCLevelControl_sunWorldToTile
/* 0534 */ lui    $gp, 0x0
/* 0538 */ ori    $gp, $gp, 0x0
/* 053C */ nop
/* 0540 */ addiu  $sp, $sp, -0x30
/* 0544 */ sw     $ra, 0x24($sp)
/* 0548 */ sw     $gp, 0x20($sp)
/* 054C */ sw     $a1, 0x34($sp)
/* 0550 */ sw     $a2, 0x38($sp)
/* 0554 */ sw     $a3, 0x3C($sp)
/* 0558 */ lw     $t9, GOT_trackGetBlockCorner($gp)
/* 055C */ lwc1   $f12, 0xC($a0)
/* 0560 */ lwc1   $f14, 0x10($a0)
/* 0564 */ lw     $a2, 0x14($a0)
/* 0568 */ addiu  $t6, $sp, 0x28
/* 056C */ sw     $t6, 0x10($sp)
/* 0570 */ jalr   $t9
/* 0574 */ addiu  $a3, $sp, 0x2C
/* 0578 */ lwc1   $f4, 0x34($sp)
/* 057C */ lwc1   $f6, 0x2C($sp)
/* 0580 */ lui    $at, 0x4200
/* 0584 */ mtc1   $at, $f10
/* 0588 */ sub.s  $f8, $f4, $f6
/* 058C */ addiu  $v0, $zero, 0x30
/* 0590 */ lw     $t2, 0x3C($sp)
/* 0594 */ lw     $gp, 0x20($sp)
/* 0598 */ sub.s  $f16, $f8, $f10
/* 059C */ trunc.w.s $f18, $f16
/* 05A0 */ mfc1   $t8, $f18
/* 05A4 */ nop
/* 05A8 */ sll    $t9, $t8, 16
/* 05AC */ sra    $t0, $t9, 16
/* 05B0 */ div    $zero, $t0, $v0
/* 05B4 */ mflo   $t1
/* 05B8 */ sh     $t1, 0x0($t2)
/* 05BC */ bnez   $v0, .L5C8
/* 05C0 */ nop
/* 05C4 */ break  7
.L5C8:
/* 05C8 */ addiu  $at, $zero, -0x1
/* 05CC */ bne    $v0, $at, .L5E0
/* 05D0 */ lui    $at, 0x8000
/* 05D4 */ bne    $t0, $at, .L5E0
/* 05D8 */ nop
/* 05DC */ break  6
.L5E0:
/* 05E0 */ lwc1   $f6, 0x28($sp)
/* 05E4 */ lwc1   $f4, 0x38($sp)
/* 05E8 */ lui    $at, 0x4301
/* 05EC */ mtc1   $at, $f10
/* 05F0 */ sub.s  $f8, $f4, $f6
/* 05F4 */ lw     $t8, 0x40($sp)
/* 05F8 */ sub.s  $f16, $f8, $f10
/* 05FC */ trunc.w.s $f18, $f16
/* 0600 */ mfc1   $t4, $f18
/* 0604 */ nop
/* 0608 */ sll    $t5, $t4, 16
/* 060C */ sra    $t6, $t5, 16
/* 0610 */ div    $zero, $t6, $v0
/* 0614 */ mflo   $t7
/* 0618 */ sh     $t7, 0x0($t8)
/* 061C */ bnez   $v0, .L628
/* 0620 */ nop
/* 0624 */ break  7
.L628:
/* 0628 */ addiu  $at, $zero, -0x1
/* 062C */ bne    $v0, $at, .L640
/* 0630 */ lui    $at, 0x8000
/* 0634 */ bne    $t6, $at, .L640
/* 0638 */ nop
/* 063C */ break  6
.L640:
/* 0640 */ lw     $ra, 0x24($sp)
/* 0644 */ jr     $ra
/* 0648 */ addiu  $sp, $sp, 0x30

# writes one tile of the 8 x 8 day puzzle
# export 9
glabel WCLevelControl_sunSetTile
/* 064C */ lui    $gp, 0x0
/* 0650 */ ori    $gp, $gp, 0x0
/* 0654 */ nop
/* 0658 */ sll    $t8, $a1, 16
/* 065C */ sra    $t9, $t8, 16
/* 0660 */ sw     $a0, 0x0($sp)
/* 0664 */ sll    $t6, $a0, 16
/* 0668 */ sw     $a1, 0x4($sp)
/* 066C */ sw     $a2, 0x8($sp)
/* 0670 */ sll    $t0, $a2, 16
/* 0674 */ sra    $a2, $t0, 16
/* 0678 */ or     $a1, $t9, $zero
/* 067C */ sra    $a0, $t6, 16
/* 0680 */ bltz   $a1, .L6B8
/* 0684 */ slti   $at, $a1, 0x8
/* 0688 */ beqz   $at, .L6B8
/* 068C */ nop
/* 0690 */ bltz   $a2, .L6B8
/* 0694 */ slti   $at, $a2, 0x8
/* 0698 */ beqz   $at, .L6B8
/* 069C */ nop
/* 06A0 */ lw     $t4, GOT_bss($gp)
/* 06A4 */ sll    $t2, $a1, 3
/* 06A8 */ addu   $t3, $t2, $a2
/* 06AC */ addiu  $t4, $t4, %lo(bss_0)
/* 06B0 */ addu   $t5, $t3, $t4
/* 06B4 */ sb     $a0, 0x0($t5)
.L6B8:
/* 06B8 */ jr     $ra
/* 06BC */ nop

# reads one tile of the 8 x 8 day puzzle
# export 10
glabel WCLevelControl_sunGetTile
/* 06C0 */ lui    $gp, 0x0
/* 06C4 */ ori    $gp, $gp, 0x0
/* 06C8 */ nop
/* 06CC */ sll    $t8, $a1, 16
/* 06D0 */ sra    $t9, $t8, 16
/* 06D4 */ sw     $a0, 0x0($sp)
/* 06D8 */ sll    $t6, $a0, 16
/* 06DC */ sw     $a1, 0x4($sp)
/* 06E0 */ or     $a1, $t9, $zero
/* 06E4 */ sra    $a0, $t6, 16
/* 06E8 */ bltz   $a0, .L708
/* 06EC */ slti   $at, $a0, 0x8
/* 06F0 */ beqz   $at, .L708
/* 06F4 */ nop
/* 06F8 */ bltz   $a1, .L708
/* 06FC */ slti   $at, $a1, 0x8
/* 0700 */ bnez   $at, .L710
/* 0704 */ nop
.L708:
/* 0708 */ jr     $ra
/* 070C */ or     $v0, $zero, $zero
.L710:
/* 0710 */ lw     $t2, GOT_bss($gp)
/* 0714 */ sll    $t0, $a0, 3
/* 0718 */ addu   $t1, $t0, $a1
/* 071C */ addiu  $t2, $t2, %lo(bss_0)
/* 0720 */ addu   $t3, $t1, $t2
/* 0724 */ lbu    $v0, 0x0($t3)
/* 0728 */ jr     $ra
/* 072C */ nop

# tile of the start layout that holds the given block number
# export 11
glabel WCLevelControl_sunFindStart
/* 0730 */ lui    $gp, 0x0
/* 0734 */ ori    $gp, $gp, 0x0
/* 0738 */ nop
/* 073C */ addiu  $sp, $sp, -0x8
/* 0740 */ sw     $s0, 0x4($sp)
/* 0744 */ sw     $a0, 0x8($sp)
/* 0748 */ sll    $t6, $a0, 16
/* 074C */ sra    $a0, $t6, 16
/* 0750 */ or     $s0, $a1, $zero
/* 0754 */ lw     $a3, GOT_data($gp)
/* 0758 */ or     $v0, $zero, $zero
/* 075C */ addiu  $t0, $zero, 0x8
/* 0760 */ addiu  $a3, $a3, %lo(data_0)
.L764:
/* 0764 */ or     $v1, $zero, $zero
/* 0768 */ or     $a1, $a3, $zero
.L76C:
/* 076C */ lbu    $t8, 0x0($a1)
/* 0770 */ bnel   $a0, $t8, .L788
/* 0774 */ lbu    $t9, 0x1($a1)
/* 0778 */ sh     $v0, 0x0($s0)
/* 077C */ b      .L7F0
/* 0780 */ sh     $v1, 0x0($a2)
/* 0784 */ lbu    $t9, 0x1($a1)
.L788:
/* 0788 */ bnel   $a0, $t9, .L7A4
/* 078C */ lbu    $t2, 0x2($a1)
/* 0790 */ sh     $v0, 0x0($s0)
/* 0794 */ addiu  $t1, $v1, 0x1
/* 0798 */ b      .L7F0
/* 079C */ sh     $t1, 0x0($a2)
/* 07A0 */ lbu    $t2, 0x2($a1)
.L7A4:
/* 07A4 */ bnel   $a0, $t2, .L7C0
/* 07A8 */ lbu    $t4, 0x3($a1)
/* 07AC */ sh     $v0, 0x0($s0)
/* 07B0 */ addiu  $t3, $v1, 0x2
/* 07B4 */ b      .L7F0
/* 07B8 */ sh     $t3, 0x0($a2)
/* 07BC */ lbu    $t4, 0x3($a1)
.L7C0:
/* 07C0 */ bnel   $a0, $t4, .L7DC
/* 07C4 */ addiu  $v1, $v1, 0x4
/* 07C8 */ sh     $v0, 0x0($s0)
/* 07CC */ addiu  $t5, $v1, 0x3
/* 07D0 */ b      .L7F0
/* 07D4 */ sh     $t5, 0x0($a2)
/* 07D8 */ addiu  $v1, $v1, 0x4
.L7DC:
/* 07DC */ bne    $v1, $t0, .L76C
/* 07E0 */ addiu  $a1, $a1, 0x4
/* 07E4 */ addiu  $v0, $v0, 0x1
/* 07E8 */ bne    $v0, $t0, .L764
/* 07EC */ addiu  $a3, $a3, 0x8
.L7F0:
/* 07F0 */ lw     $s0, 0x4($sp)
/* 07F4 */ jr     $ra
/* 07F8 */ addiu  $sp, $sp, 0x8

# tile of the finished layout that holds the given block number
# export 12
glabel WCLevelControl_sunFindSolved
/* 07FC */ lui    $gp, 0x0
/* 0800 */ ori    $gp, $gp, 0x0
/* 0804 */ nop
/* 0808 */ addiu  $sp, $sp, -0x8
/* 080C */ sw     $s0, 0x4($sp)
/* 0810 */ sw     $a0, 0x8($sp)
/* 0814 */ sll    $t6, $a0, 16
/* 0818 */ sra    $a0, $t6, 16
/* 081C */ or     $s0, $a1, $zero
/* 0820 */ lw     $a3, GOT_data($gp)
/* 0824 */ or     $v0, $zero, $zero
/* 0828 */ addiu  $t0, $zero, 0x8
/* 082C */ addiu  $a3, $a3, %lo(data_40)
.L830:
/* 0830 */ or     $v1, $zero, $zero
/* 0834 */ or     $a1, $a3, $zero
.L838:
/* 0838 */ lbu    $t8, 0x0($a1)
/* 083C */ bnel   $a0, $t8, .L854
/* 0840 */ lbu    $t9, 0x1($a1)
/* 0844 */ sh     $v0, 0x0($s0)
/* 0848 */ b      .L8BC
/* 084C */ sh     $v1, 0x0($a2)
/* 0850 */ lbu    $t9, 0x1($a1)
.L854:
/* 0854 */ bnel   $a0, $t9, .L870
/* 0858 */ lbu    $t2, 0x2($a1)
/* 085C */ sh     $v0, 0x0($s0)
/* 0860 */ addiu  $t1, $v1, 0x1
/* 0864 */ b      .L8BC
/* 0868 */ sh     $t1, 0x0($a2)
/* 086C */ lbu    $t2, 0x2($a1)
.L870:
/* 0870 */ bnel   $a0, $t2, .L88C
/* 0874 */ lbu    $t4, 0x3($a1)
/* 0878 */ sh     $v0, 0x0($s0)
/* 087C */ addiu  $t3, $v1, 0x2
/* 0880 */ b      .L8BC
/* 0884 */ sh     $t3, 0x0($a2)
/* 0888 */ lbu    $t4, 0x3($a1)
.L88C:
/* 088C */ bnel   $a0, $t4, .L8A8
/* 0890 */ addiu  $v1, $v1, 0x4
/* 0894 */ sh     $v0, 0x0($s0)
/* 0898 */ addiu  $t5, $v1, 0x3
/* 089C */ b      .L8BC
/* 08A0 */ sh     $t5, 0x0($a2)
/* 08A4 */ addiu  $v1, $v1, 0x4
.L8A8:
/* 08A8 */ bne    $v1, $t0, .L838
/* 08AC */ addiu  $a1, $a1, 0x4
/* 08B0 */ addiu  $v0, $v0, 0x1
/* 08B4 */ bne    $v0, $t0, .L830
/* 08B8 */ addiu  $a3, $a3, 0x8
.L8BC:
/* 08BC */ lw     $s0, 0x4($sp)
/* 08C0 */ jr     $ra
/* 08C4 */ addiu  $sp, $sp, 0x8

# where a pushed block stops: 1 at a block, 2 on a goal (tile 5 or more), 4 outside
# export 13
glabel WCLevelControl_sunFindSlideEnd
/* 08C8 */ lui    $gp, 0x0
/* 08CC */ ori    $gp, $gp, 0x0
/* 08D0 */ nop
/* 08D4 */ addiu  $sp, $sp, -0x48
/* 08D8 */ sw     $s2, 0x24($sp)
/* 08DC */ sw     $s0, 0x1C($sp)
/* 08E0 */ sll    $s0, $a2, 16
/* 08E4 */ sll    $s2, $a1, 16
/* 08E8 */ sra    $t6, $s2, 16
/* 08EC */ sra    $t7, $s0, 16
/* 08F0 */ sw     $s1, 0x20($sp)
/* 08F4 */ lw     $s1, 0x5C($sp)
/* 08F8 */ or     $s0, $t7, $zero
/* 08FC */ or     $s2, $t6, $zero
/* 0900 */ sw     $ra, 0x2C($sp)
/* 0904 */ sw     $gp, 0x28($sp)
/* 0908 */ sw     $a0, 0x48($sp)
/* 090C */ sw     $a1, 0x4C($sp)
/* 0910 */ sw     $a2, 0x50($sp)
/* 0914 */ beqz   $s1, .LA58
/* 0918 */ addiu  $at, $zero, -0x1
/* 091C */ bne    $s1, $at, .L968
/* 0920 */ lw     $a0, 0x48($sp)
/* 0924 */ lw     $t9, 0x58($sp)
/* 0928 */ sll    $a2, $s0, 16
/* 092C */ sra    $t8, $a2, 16
/* 0930 */ sw     $t9, 0x10($sp)
/* 0934 */ lw     $t9, GOT_WCLevelControl_sunTileToWorld($gp)
/* 0938 */ or     $a2, $t8, $zero
/* 093C */ lw     $a0, 0x48($sp)
/* 0940 */ addiu  $a1, $zero, 0x7
/* 0944 */ jalr   $t9
/* 0948 */ sw     $a3, 0x54($sp)
/* 094C */ addiu  $s2, $s2, 0x1
/* 0950 */ sll    $t0, $s2, 16
/* 0954 */ lw     $gp, 0x28($sp)
/* 0958 */ lw     $a3, 0x54($sp)
/* 095C */ sra    $s2, $t0, 16
/* 0960 */ b      .L9A4
/* 0964 */ addiu  $a1, $zero, 0x8
.L968:
/* 0968 */ lw     $t9, GOT_WCLevelControl_sunTileToWorld($gp)
/* 096C */ lw     $t3, 0x58($sp)
/* 0970 */ sll    $a2, $s0, 16
/* 0974 */ sra    $t2, $a2, 16
/* 0978 */ or     $a2, $t2, $zero
/* 097C */ or     $a1, $zero, $zero
/* 0980 */ sw     $a3, 0x54($sp)
/* 0984 */ jalr   $t9
/* 0988 */ sw     $t3, 0x10($sp)
/* 098C */ addiu  $s2, $s2, -0x1
/* 0990 */ sll    $t4, $s2, 16
/* 0994 */ lw     $gp, 0x28($sp)
/* 0998 */ lw     $a3, 0x54($sp)
/* 099C */ sra    $s2, $t4, 16
/* 09A0 */ addiu  $a1, $zero, -0x1
.L9A4:
/* 09A4 */ beq    $s2, $a1, .LB8C
/* 09A8 */ or     $v0, $s2, $zero
/* 09AC */ lw     $a0, GOT_bss($gp)
/* 09B0 */ sll    $a2, $s0, 16
/* 09B4 */ sra    $t3, $a2, 16
/* 09B8 */ addiu  $a0, $a0, %lo(bss_0)
/* 09BC */ sll    $t6, $v0, 3
.L9C0:
/* 09C0 */ addu   $t7, $a0, $t6
/* 09C4 */ addu   $t8, $t7, $s0
/* 09C8 */ lbu    $v1, 0x0($t8)
/* 09CC */ beqz   $v1, .LA44
/* 09D0 */ slti   $at, $v1, 0x5
/* 09D4 */ beqz   $at, .LA18
/* 09D8 */ lw     $a0, 0x48($sp)
/* 09DC */ addu   $v0, $v0, $s1
/* 09E0 */ sll    $a1, $v0, 16
/* 09E4 */ sra    $t9, $a1, 16
/* 09E8 */ or     $a1, $t9, $zero
/* 09EC */ lw     $t9, GOT_WCLevelControl_sunTileToWorld($gp)
/* 09F0 */ sll    $a2, $s0, 16
/* 09F4 */ sra    $t0, $a2, 16
/* 09F8 */ addiu  $t1, $sp, 0x38
/* 09FC */ sw     $t1, 0x10($sp)
/* 0A00 */ or     $a2, $t0, $zero
/* 0A04 */ jalr   $t9
/* 0A08 */ lw     $a0, 0x48($sp)
/* 0A0C */ lw     $gp, 0x28($sp)
/* 0A10 */ b      .LB90
/* 0A14 */ addiu  $v0, $zero, 0x1
.LA18:
/* 0A18 */ lw     $t9, GOT_WCLevelControl_sunTileToWorld($gp)
/* 0A1C */ sll    $a1, $v0, 16
/* 0A20 */ sra    $t2, $a1, 16
/* 0A24 */ addiu  $t4, $sp, 0x38
/* 0A28 */ sw     $t4, 0x10($sp)
/* 0A2C */ or     $a1, $t2, $zero
/* 0A30 */ jalr   $t9
/* 0A34 */ or     $a2, $t3, $zero
/* 0A38 */ lw     $gp, 0x28($sp)
/* 0A3C */ b      .LB90
/* 0A40 */ addiu  $v0, $zero, 0x2
.LA44:
/* 0A44 */ subu   $v0, $v0, $s1
/* 0A48 */ bnel   $v0, $a1, .L9C0
/* 0A4C */ sll    $t6, $v0, 3
/* 0A50 */ b      .LB90
/* 0A54 */ addiu  $v0, $zero, 0x4
.LA58:
/* 0A58 */ lw     $s1, 0x60($sp)
/* 0A5C */ addiu  $at, $zero, -0x1
/* 0A60 */ lw     $a0, 0x48($sp)
/* 0A64 */ bne    $s1, $at, .LAA8
/* 0A68 */ sll    $a1, $s2, 16
/* 0A6C */ lw     $t9, GOT_WCLevelControl_sunTileToWorld($gp)
/* 0A70 */ lw     $t6, 0x58($sp)
/* 0A74 */ sll    $a1, $s2, 16
/* 0A78 */ sra    $t5, $a1, 16
/* 0A7C */ or     $a1, $t5, $zero
/* 0A80 */ lw     $a0, 0x48($sp)
/* 0A84 */ addiu  $a2, $zero, 0x7
/* 0A88 */ jalr   $t9
/* 0A8C */ sw     $t6, 0x10($sp)
/* 0A90 */ addiu  $s0, $s0, 0x1
/* 0A94 */ sll    $t7, $s0, 16
/* 0A98 */ lw     $gp, 0x28($sp)
/* 0A9C */ sra    $s0, $t7, 16
/* 0AA0 */ b      .LAD8
/* 0AA4 */ addiu  $a1, $zero, 0x8
.LAA8:
/* 0AA8 */ sra    $t9, $a1, 16
/* 0AAC */ or     $a1, $t9, $zero
/* 0AB0 */ lw     $t9, GOT_WCLevelControl_sunTileToWorld($gp)
/* 0AB4 */ lw     $t0, 0x58($sp)
/* 0AB8 */ or     $a2, $zero, $zero
/* 0ABC */ jalr   $t9
/* 0AC0 */ sw     $t0, 0x10($sp)
/* 0AC4 */ addiu  $s0, $s0, -0x1
/* 0AC8 */ sll    $t1, $s0, 16
/* 0ACC */ lw     $gp, 0x28($sp)
/* 0AD0 */ sra    $s0, $t1, 16
/* 0AD4 */ addiu  $a1, $zero, -0x1
.LAD8:
/* 0AD8 */ beq    $s0, $a1, .LB8C
/* 0ADC */ or     $v0, $s0, $zero
/* 0AE0 */ lw     $t4, GOT_bss($gp)
/* 0AE4 */ sll    $t3, $s2, 3
/* 0AE8 */ addiu  $a3, $sp, 0x38
/* 0AEC */ addiu  $t4, $t4, %lo(bss_0)
/* 0AF0 */ addu   $a0, $t3, $t4
/* 0AF4 */ addu   $t5, $a0, $v0
.LAF8:
/* 0AF8 */ lbu    $v1, 0x0($t5)
/* 0AFC */ beqz   $v1, .LB80
/* 0B00 */ slti   $at, $v1, 0x5
/* 0B04 */ beqz   $at, .LB4C
/* 0B08 */ lw     $a0, 0x48($sp)
/* 0B0C */ lw     $t9, GOT_WCLevelControl_sunTileToWorld($gp)
/* 0B10 */ addu   $v0, $v0, $s1
/* 0B14 */ lw     $t8, 0x58($sp)
/* 0B18 */ sll    $a2, $v0, 16
/* 0B1C */ sll    $a1, $s2, 16
/* 0B20 */ sra    $t6, $a1, 16
/* 0B24 */ sra    $t7, $a2, 16
/* 0B28 */ or     $a2, $t7, $zero
/* 0B2C */ or     $a1, $t6, $zero
/* 0B30 */ lw     $a0, 0x48($sp)
/* 0B34 */ addiu  $a3, $sp, 0x38
/* 0B38 */ jalr   $t9
/* 0B3C */ sw     $t8, 0x10($sp)
/* 0B40 */ lw     $gp, 0x28($sp)
/* 0B44 */ b      .LB90
/* 0B48 */ addiu  $v0, $zero, 0x1
.LB4C:
/* 0B4C */ sll    $a1, $s2, 16
/* 0B50 */ sra    $t9, $a1, 16
/* 0B54 */ or     $a1, $t9, $zero
/* 0B58 */ lw     $t9, GOT_WCLevelControl_sunTileToWorld($gp)
/* 0B5C */ lw     $t1, 0x58($sp)
/* 0B60 */ sll    $a2, $v0, 16
/* 0B64 */ sra    $t0, $a2, 16
/* 0B68 */ or     $a2, $t0, $zero
/* 0B6C */ jalr   $t9
/* 0B70 */ sw     $t1, 0x10($sp)
/* 0B74 */ lw     $gp, 0x28($sp)
/* 0B78 */ b      .LB90
/* 0B7C */ addiu  $v0, $zero, 0x2
.LB80:
/* 0B80 */ subu   $v0, $v0, $s1
/* 0B84 */ bnel   $v0, $a1, .LAF8
/* 0B88 */ addu   $t5, $a0, $v0
.LB8C:
/* 0B8C */ addiu  $v0, $zero, 0x4
.LB90:
/* 0B90 */ lw     $ra, 0x2C($sp)
/* 0B94 */ lw     $s0, 0x1C($sp)
/* 0B98 */ lw     $s1, 0x20($sp)
/* 0B9C */ lw     $s2, 0x24($sp)
/* 0BA0 */ jr     $ra
/* 0BA4 */ addiu  $sp, $sp, 0x48

# centre of tile (x, z) of the night puzzle
# export 14
glabel WCLevelControl_moonTileToWorld
/* 0BA8 */ lui    $gp, 0x0
/* 0BAC */ ori    $gp, $gp, 0x0
/* 0BB0 */ nop
/* 0BB4 */ addiu  $sp, $sp, -0x30
/* 0BB8 */ sw     $ra, 0x24($sp)
/* 0BBC */ sw     $gp, 0x20($sp)
/* 0BC0 */ sw     $a1, 0x34($sp)
/* 0BC4 */ sw     $a2, 0x38($sp)
/* 0BC8 */ sw     $a3, 0x3C($sp)
/* 0BCC */ lw     $t9, GOT_trackGetBlockCorner($gp)
/* 0BD0 */ lwc1   $f12, 0xC($a0)
/* 0BD4 */ lwc1   $f14, 0x10($a0)
/* 0BD8 */ lw     $a2, 0x14($a0)
/* 0BDC */ addiu  $t6, $sp, 0x28
/* 0BE0 */ sw     $t6, 0x10($sp)
/* 0BE4 */ jalr   $t9
/* 0BE8 */ addiu  $a3, $sp, 0x2C
/* 0BEC */ lh     $t7, 0x36($sp)
/* 0BF0 */ addiu  $v0, $zero, 0x30
/* 0BF4 */ lui    $at, 0x41C0
/* 0BF8 */ multu  $t7, $v0
/* 0BFC */ mtc1   $at, $f0
/* 0C00 */ lui    $at, 0x4360
/* 0C04 */ mtc1   $at, $f6
/* 0C08 */ lwc1   $f4, 0x2C($sp)
/* 0C0C */ lw     $t9, 0x3C($sp)
/* 0C10 */ lw     $gp, 0x20($sp)
/* 0C14 */ add.s  $f8, $f4, $f6
/* 0C18 */ lui    $at, 0x4300
/* 0C1C */ mflo   $t8
/* 0C20 */ mtc1   $t8, $f10
/* 0C24 */ nop
/* 0C28 */ cvt.s.w $f16, $f10
/* 0C2C */ mtc1   $at, $f10
/* 0C30 */ add.s  $f18, $f8, $f16
/* 0C34 */ add.s  $f4, $f18, $f0
/* 0C38 */ swc1   $f4, 0x0($t9)
/* 0C3C */ lh     $t0, 0x3A($sp)
/* 0C40 */ lwc1   $f6, 0x28($sp)
/* 0C44 */ lw     $t2, 0x40($sp)
/* 0C48 */ multu  $t0, $v0
/* 0C4C */ add.s  $f8, $f6, $f10
/* 0C50 */ mflo   $t1
/* 0C54 */ mtc1   $t1, $f16
/* 0C58 */ nop
/* 0C5C */ cvt.s.w $f18, $f16
/* 0C60 */ add.s  $f4, $f8, $f18
/* 0C64 */ add.s  $f6, $f4, $f0
/* 0C68 */ swc1   $f6, 0x0($t2)
/* 0C6C */ lw     $ra, 0x24($sp)
/* 0C70 */ jr     $ra
/* 0C74 */ addiu  $sp, $sp, 0x30

# tile (x, z) of a place in the night puzzle
# export 15
glabel WCLevelControl_moonWorldToTile
/* 0C78 */ lui    $gp, 0x0
/* 0C7C */ ori    $gp, $gp, 0x0
/* 0C80 */ nop
/* 0C84 */ addiu  $sp, $sp, -0x30
/* 0C88 */ sw     $ra, 0x24($sp)
/* 0C8C */ sw     $gp, 0x20($sp)
/* 0C90 */ sw     $a1, 0x34($sp)
/* 0C94 */ sw     $a2, 0x38($sp)
/* 0C98 */ sw     $a3, 0x3C($sp)
/* 0C9C */ lw     $t9, GOT_trackGetBlockCorner($gp)
/* 0CA0 */ lwc1   $f12, 0xC($a0)
/* 0CA4 */ lwc1   $f14, 0x10($a0)
/* 0CA8 */ lw     $a2, 0x14($a0)
/* 0CAC */ addiu  $t6, $sp, 0x28
/* 0CB0 */ sw     $t6, 0x10($sp)
/* 0CB4 */ jalr   $t9
/* 0CB8 */ addiu  $a3, $sp, 0x2C
/* 0CBC */ lwc1   $f4, 0x34($sp)
/* 0CC0 */ lwc1   $f6, 0x2C($sp)
/* 0CC4 */ lui    $at, 0x4360
/* 0CC8 */ mtc1   $at, $f10
/* 0CCC */ sub.s  $f8, $f4, $f6
/* 0CD0 */ addiu  $v0, $zero, 0x30
/* 0CD4 */ lw     $t2, 0x3C($sp)
/* 0CD8 */ lw     $gp, 0x20($sp)
/* 0CDC */ sub.s  $f16, $f8, $f10
/* 0CE0 */ trunc.w.s $f18, $f16
/* 0CE4 */ mfc1   $t8, $f18
/* 0CE8 */ nop
/* 0CEC */ sll    $t9, $t8, 16
/* 0CF0 */ sra    $t0, $t9, 16
/* 0CF4 */ div    $zero, $t0, $v0
/* 0CF8 */ mflo   $t1
/* 0CFC */ sh     $t1, 0x0($t2)
/* 0D00 */ bnez   $v0, .LD0C
/* 0D04 */ nop
/* 0D08 */ break  7
.LD0C:
/* 0D0C */ addiu  $at, $zero, -0x1
/* 0D10 */ bne    $v0, $at, .LD24
/* 0D14 */ lui    $at, 0x8000
/* 0D18 */ bne    $t0, $at, .LD24
/* 0D1C */ nop
/* 0D20 */ break  6
.LD24:
/* 0D24 */ lwc1   $f6, 0x28($sp)
/* 0D28 */ lwc1   $f4, 0x38($sp)
/* 0D2C */ lui    $at, 0x4300
/* 0D30 */ mtc1   $at, $f10
/* 0D34 */ sub.s  $f8, $f4, $f6
/* 0D38 */ lw     $t8, 0x40($sp)
/* 0D3C */ sub.s  $f16, $f8, $f10
/* 0D40 */ trunc.w.s $f18, $f16
/* 0D44 */ mfc1   $t4, $f18
/* 0D48 */ nop
/* 0D4C */ sll    $t5, $t4, 16
/* 0D50 */ sra    $t6, $t5, 16
/* 0D54 */ div    $zero, $t6, $v0
/* 0D58 */ mflo   $t7
/* 0D5C */ sh     $t7, 0x0($t8)
/* 0D60 */ bnez   $v0, .LD6C
/* 0D64 */ nop
/* 0D68 */ break  7
.LD6C:
/* 0D6C */ addiu  $at, $zero, -0x1
/* 0D70 */ bne    $v0, $at, .LD84
/* 0D74 */ lui    $at, 0x8000
/* 0D78 */ bne    $t6, $at, .LD84
/* 0D7C */ nop
/* 0D80 */ break  6
.LD84:
/* 0D84 */ lw     $ra, 0x24($sp)
/* 0D88 */ jr     $ra
/* 0D8C */ addiu  $sp, $sp, 0x30

# writes one tile of the 8 x 8 night puzzle
# export 16
glabel WCLevelControl_moonSetTile
/* 0D90 */ lui    $gp, 0x0
/* 0D94 */ ori    $gp, $gp, 0x0
/* 0D98 */ nop
/* 0D9C */ sll    $t8, $a1, 16
/* 0DA0 */ sra    $t9, $t8, 16
/* 0DA4 */ sw     $a0, 0x0($sp)
/* 0DA8 */ sll    $t6, $a0, 16
/* 0DAC */ sw     $a1, 0x4($sp)
/* 0DB0 */ sw     $a2, 0x8($sp)
/* 0DB4 */ sll    $t0, $a2, 16
/* 0DB8 */ sra    $a2, $t0, 16
/* 0DBC */ or     $a1, $t9, $zero
/* 0DC0 */ sra    $a0, $t6, 16
/* 0DC4 */ bltz   $a1, .LDFC
/* 0DC8 */ slti   $at, $a1, 0x8
/* 0DCC */ beqz   $at, .LDFC
/* 0DD0 */ nop
/* 0DD4 */ bltz   $a2, .LDFC
/* 0DD8 */ slti   $at, $a2, 0x8
/* 0DDC */ beqz   $at, .LDFC
/* 0DE0 */ nop
/* 0DE4 */ lw     $t4, GOT_bss($gp)
/* 0DE8 */ sll    $t2, $a1, 3
/* 0DEC */ addu   $t3, $t2, $a2
/* 0DF0 */ addiu  $t4, $t4, %lo(bss_40)
/* 0DF4 */ addu   $t5, $t3, $t4
/* 0DF8 */ sb     $a0, 0x0($t5)
.LDFC:
/* 0DFC */ jr     $ra
/* 0E00 */ nop

# reads one tile of the 8 x 8 night puzzle
# export 17
glabel WCLevelControl_moonGetTile
/* 0E04 */ lui    $gp, 0x0
/* 0E08 */ ori    $gp, $gp, 0x0
/* 0E0C */ nop
/* 0E10 */ sll    $t8, $a1, 16
/* 0E14 */ sra    $t9, $t8, 16
/* 0E18 */ sw     $a0, 0x0($sp)
/* 0E1C */ sll    $t6, $a0, 16
/* 0E20 */ sw     $a1, 0x4($sp)
/* 0E24 */ or     $a1, $t9, $zero
/* 0E28 */ sra    $a0, $t6, 16
/* 0E2C */ bltz   $a0, .LE4C
/* 0E30 */ slti   $at, $a0, 0x8
/* 0E34 */ beqz   $at, .LE4C
/* 0E38 */ nop
/* 0E3C */ bltz   $a1, .LE4C
/* 0E40 */ slti   $at, $a1, 0x8
/* 0E44 */ bnez   $at, .LE54
/* 0E48 */ nop
.LE4C:
/* 0E4C */ jr     $ra
/* 0E50 */ or     $v0, $zero, $zero
.LE54:
/* 0E54 */ lw     $t2, GOT_bss($gp)
/* 0E58 */ sll    $t0, $a0, 3
/* 0E5C */ addu   $t1, $t0, $a1
/* 0E60 */ addiu  $t2, $t2, %lo(bss_40)
/* 0E64 */ addu   $t3, $t1, $t2
/* 0E68 */ lbu    $v0, 0x0($t3)
/* 0E6C */ jr     $ra
/* 0E70 */ nop

# as sunFindStart for the night puzzle
# export 18
glabel WCLevelControl_moonFindStart
/* 0E74 */ lui    $gp, 0x0
/* 0E78 */ ori    $gp, $gp, 0x0
/* 0E7C */ nop
/* 0E80 */ addiu  $sp, $sp, -0x8
/* 0E84 */ sw     $s0, 0x4($sp)
/* 0E88 */ sw     $a0, 0x8($sp)
/* 0E8C */ sll    $t6, $a0, 16
/* 0E90 */ sra    $a0, $t6, 16
/* 0E94 */ or     $s0, $a1, $zero
/* 0E98 */ lw     $a3, GOT_data($gp)
/* 0E9C */ or     $v0, $zero, $zero
/* 0EA0 */ addiu  $t0, $zero, 0x8
/* 0EA4 */ addiu  $a3, $a3, %lo(data_80)
.LEA8:
/* 0EA8 */ or     $v1, $zero, $zero
/* 0EAC */ or     $a1, $a3, $zero
.LEB0:
/* 0EB0 */ lbu    $t8, 0x0($a1)
/* 0EB4 */ bnel   $a0, $t8, .LECC
/* 0EB8 */ lbu    $t9, 0x1($a1)
/* 0EBC */ sh     $v0, 0x0($s0)
/* 0EC0 */ b      .LF34
/* 0EC4 */ sh     $v1, 0x0($a2)
/* 0EC8 */ lbu    $t9, 0x1($a1)
.LECC:
/* 0ECC */ bnel   $a0, $t9, .LEE8
/* 0ED0 */ lbu    $t2, 0x2($a1)
/* 0ED4 */ sh     $v0, 0x0($s0)
/* 0ED8 */ addiu  $t1, $v1, 0x1
/* 0EDC */ b      .LF34
/* 0EE0 */ sh     $t1, 0x0($a2)
/* 0EE4 */ lbu    $t2, 0x2($a1)
.LEE8:
/* 0EE8 */ bnel   $a0, $t2, .LF04
/* 0EEC */ lbu    $t4, 0x3($a1)
/* 0EF0 */ sh     $v0, 0x0($s0)
/* 0EF4 */ addiu  $t3, $v1, 0x2
/* 0EF8 */ b      .LF34
/* 0EFC */ sh     $t3, 0x0($a2)
/* 0F00 */ lbu    $t4, 0x3($a1)
.LF04:
/* 0F04 */ bnel   $a0, $t4, .LF20
/* 0F08 */ addiu  $v1, $v1, 0x4
/* 0F0C */ sh     $v0, 0x0($s0)
/* 0F10 */ addiu  $t5, $v1, 0x3
/* 0F14 */ b      .LF34
/* 0F18 */ sh     $t5, 0x0($a2)
/* 0F1C */ addiu  $v1, $v1, 0x4
.LF20:
/* 0F20 */ bne    $v1, $t0, .LEB0
/* 0F24 */ addiu  $a1, $a1, 0x4
/* 0F28 */ addiu  $v0, $v0, 0x1
/* 0F2C */ bne    $v0, $t0, .LEA8
/* 0F30 */ addiu  $a3, $a3, 0x8
.LF34:
/* 0F34 */ lw     $s0, 0x4($sp)
/* 0F38 */ jr     $ra
/* 0F3C */ addiu  $sp, $sp, 0x8

# as sunFindSolved for the night puzzle
# export 19
glabel WCLevelControl_moonFindSolved
/* 0F40 */ lui    $gp, 0x0
/* 0F44 */ ori    $gp, $gp, 0x0
/* 0F48 */ nop
/* 0F4C */ addiu  $sp, $sp, -0x8
/* 0F50 */ sw     $s0, 0x4($sp)
/* 0F54 */ sw     $a0, 0x8($sp)
/* 0F58 */ sll    $t6, $a0, 16
/* 0F5C */ sra    $a0, $t6, 16
/* 0F60 */ or     $s0, $a1, $zero
/* 0F64 */ lw     $a3, GOT_data($gp)
/* 0F68 */ or     $v0, $zero, $zero
/* 0F6C */ addiu  $t0, $zero, 0x8
/* 0F70 */ addiu  $a3, $a3, %lo(data_C0)
.LF74:
/* 0F74 */ or     $v1, $zero, $zero
/* 0F78 */ or     $a1, $a3, $zero
.LF7C:
/* 0F7C */ lbu    $t8, 0x0($a1)
/* 0F80 */ bnel   $a0, $t8, .LF98
/* 0F84 */ lbu    $t9, 0x1($a1)
/* 0F88 */ sh     $v0, 0x0($s0)
/* 0F8C */ b      .L1000
/* 0F90 */ sh     $v1, 0x0($a2)
/* 0F94 */ lbu    $t9, 0x1($a1)
.LF98:
/* 0F98 */ bnel   $a0, $t9, .LFB4
/* 0F9C */ lbu    $t2, 0x2($a1)
/* 0FA0 */ sh     $v0, 0x0($s0)
/* 0FA4 */ addiu  $t1, $v1, 0x1
/* 0FA8 */ b      .L1000
/* 0FAC */ sh     $t1, 0x0($a2)
/* 0FB0 */ lbu    $t2, 0x2($a1)
.LFB4:
/* 0FB4 */ bnel   $a0, $t2, .LFD0
/* 0FB8 */ lbu    $t4, 0x3($a1)
/* 0FBC */ sh     $v0, 0x0($s0)
/* 0FC0 */ addiu  $t3, $v1, 0x2
/* 0FC4 */ b      .L1000
/* 0FC8 */ sh     $t3, 0x0($a2)
/* 0FCC */ lbu    $t4, 0x3($a1)
.LFD0:
/* 0FD0 */ bnel   $a0, $t4, .LFEC
/* 0FD4 */ addiu  $v1, $v1, 0x4
/* 0FD8 */ sh     $v0, 0x0($s0)
/* 0FDC */ addiu  $t5, $v1, 0x3
/* 0FE0 */ b      .L1000
/* 0FE4 */ sh     $t5, 0x0($a2)
/* 0FE8 */ addiu  $v1, $v1, 0x4
.LFEC:
/* 0FEC */ bne    $v1, $t0, .LF7C
/* 0FF0 */ addiu  $a1, $a1, 0x4
/* 0FF4 */ addiu  $v0, $v0, 0x1
/* 0FF8 */ bne    $v0, $t0, .LF74
/* 0FFC */ addiu  $a3, $a3, 0x8
.L1000:
/* 1000 */ lw     $s0, 0x4($sp)
/* 1004 */ jr     $ra
/* 1008 */ addiu  $sp, $sp, 0x8

# as sunFindSlideEnd for the night puzzle
# export 20
glabel WCLevelControl_moonFindSlideEnd
/* 100C */ lui    $gp, 0x0
/* 1010 */ ori    $gp, $gp, 0x0
/* 1014 */ nop
/* 1018 */ addiu  $sp, $sp, -0x48
/* 101C */ sw     $s2, 0x24($sp)
/* 1020 */ sw     $s0, 0x1C($sp)
/* 1024 */ sll    $s0, $a2, 16
/* 1028 */ sll    $s2, $a1, 16
/* 102C */ sra    $t6, $s2, 16
/* 1030 */ sra    $t7, $s0, 16
/* 1034 */ sw     $s1, 0x20($sp)
/* 1038 */ lw     $s1, 0x5C($sp)
/* 103C */ or     $s0, $t7, $zero
/* 1040 */ or     $s2, $t6, $zero
/* 1044 */ sw     $ra, 0x2C($sp)
/* 1048 */ sw     $gp, 0x28($sp)
/* 104C */ sw     $a0, 0x48($sp)
/* 1050 */ sw     $a1, 0x4C($sp)
/* 1054 */ sw     $a2, 0x50($sp)
/* 1058 */ beqz   $s1, .L119C
/* 105C */ addiu  $at, $zero, -0x1
/* 1060 */ bne    $s1, $at, .L10AC
/* 1064 */ lw     $a0, 0x48($sp)
/* 1068 */ lw     $t9, 0x58($sp)
/* 106C */ sll    $a2, $s0, 16
/* 1070 */ sra    $t8, $a2, 16
/* 1074 */ sw     $t9, 0x10($sp)
/* 1078 */ lw     $t9, GOT_WCLevelControl_moonTileToWorld($gp)
/* 107C */ or     $a2, $t8, $zero
/* 1080 */ lw     $a0, 0x48($sp)
/* 1084 */ addiu  $a1, $zero, 0x7
/* 1088 */ jalr   $t9
/* 108C */ sw     $a3, 0x54($sp)
/* 1090 */ addiu  $s2, $s2, 0x1
/* 1094 */ sll    $t0, $s2, 16
/* 1098 */ lw     $gp, 0x28($sp)
/* 109C */ lw     $a3, 0x54($sp)
/* 10A0 */ sra    $s2, $t0, 16
/* 10A4 */ b      .L10E8
/* 10A8 */ addiu  $a1, $zero, 0x8
.L10AC:
/* 10AC */ lw     $t9, GOT_WCLevelControl_moonTileToWorld($gp)
/* 10B0 */ lw     $t3, 0x58($sp)
/* 10B4 */ sll    $a2, $s0, 16
/* 10B8 */ sra    $t2, $a2, 16
/* 10BC */ or     $a2, $t2, $zero
/* 10C0 */ or     $a1, $zero, $zero
/* 10C4 */ sw     $a3, 0x54($sp)
/* 10C8 */ jalr   $t9
/* 10CC */ sw     $t3, 0x10($sp)
/* 10D0 */ addiu  $s2, $s2, -0x1
/* 10D4 */ sll    $t4, $s2, 16
/* 10D8 */ lw     $gp, 0x28($sp)
/* 10DC */ lw     $a3, 0x54($sp)
/* 10E0 */ sra    $s2, $t4, 16
/* 10E4 */ addiu  $a1, $zero, -0x1
.L10E8:
/* 10E8 */ beq    $s2, $a1, .L12D0
/* 10EC */ or     $v0, $s2, $zero
/* 10F0 */ lw     $a0, GOT_bss($gp)
/* 10F4 */ sll    $a2, $s0, 16
/* 10F8 */ sra    $t3, $a2, 16
/* 10FC */ addiu  $a0, $a0, %lo(bss_40)
/* 1100 */ sll    $t6, $v0, 3
.L1104:
/* 1104 */ addu   $t7, $a0, $t6
/* 1108 */ addu   $t8, $t7, $s0
/* 110C */ lbu    $v1, 0x0($t8)
/* 1110 */ beqz   $v1, .L1188
/* 1114 */ slti   $at, $v1, 0x5
/* 1118 */ beqz   $at, .L115C
/* 111C */ lw     $a0, 0x48($sp)
/* 1120 */ addu   $v0, $v0, $s1
/* 1124 */ sll    $a1, $v0, 16
/* 1128 */ sra    $t9, $a1, 16
/* 112C */ or     $a1, $t9, $zero
/* 1130 */ lw     $t9, GOT_WCLevelControl_moonTileToWorld($gp)
/* 1134 */ sll    $a2, $s0, 16
/* 1138 */ sra    $t0, $a2, 16
/* 113C */ addiu  $t1, $sp, 0x38
/* 1140 */ sw     $t1, 0x10($sp)
/* 1144 */ or     $a2, $t0, $zero
/* 1148 */ jalr   $t9
/* 114C */ lw     $a0, 0x48($sp)
/* 1150 */ lw     $gp, 0x28($sp)
/* 1154 */ b      .L12D4
/* 1158 */ addiu  $v0, $zero, 0x1
.L115C:
/* 115C */ lw     $t9, GOT_WCLevelControl_moonTileToWorld($gp)
/* 1160 */ sll    $a1, $v0, 16
/* 1164 */ sra    $t2, $a1, 16
/* 1168 */ addiu  $t4, $sp, 0x38
/* 116C */ sw     $t4, 0x10($sp)
/* 1170 */ or     $a1, $t2, $zero
/* 1174 */ jalr   $t9
/* 1178 */ or     $a2, $t3, $zero
/* 117C */ lw     $gp, 0x28($sp)
/* 1180 */ b      .L12D4
/* 1184 */ addiu  $v0, $zero, 0x2
.L1188:
/* 1188 */ subu   $v0, $v0, $s1
/* 118C */ bnel   $v0, $a1, .L1104
/* 1190 */ sll    $t6, $v0, 3
/* 1194 */ b      .L12D4
/* 1198 */ addiu  $v0, $zero, 0x4
.L119C:
/* 119C */ lw     $s1, 0x60($sp)
/* 11A0 */ addiu  $at, $zero, -0x1
/* 11A4 */ lw     $a0, 0x48($sp)
/* 11A8 */ bne    $s1, $at, .L11EC
/* 11AC */ sll    $a1, $s2, 16
/* 11B0 */ lw     $t9, GOT_WCLevelControl_moonTileToWorld($gp)
/* 11B4 */ lw     $t6, 0x58($sp)
/* 11B8 */ sll    $a1, $s2, 16
/* 11BC */ sra    $t5, $a1, 16
/* 11C0 */ or     $a1, $t5, $zero
/* 11C4 */ lw     $a0, 0x48($sp)
/* 11C8 */ addiu  $a2, $zero, 0x7
/* 11CC */ jalr   $t9
/* 11D0 */ sw     $t6, 0x10($sp)
/* 11D4 */ addiu  $s0, $s0, 0x1
/* 11D8 */ sll    $t7, $s0, 16
/* 11DC */ lw     $gp, 0x28($sp)
/* 11E0 */ sra    $s0, $t7, 16
/* 11E4 */ b      .L121C
/* 11E8 */ addiu  $a1, $zero, 0x8
.L11EC:
/* 11EC */ sra    $t9, $a1, 16
/* 11F0 */ or     $a1, $t9, $zero
/* 11F4 */ lw     $t9, GOT_WCLevelControl_moonTileToWorld($gp)
/* 11F8 */ lw     $t0, 0x58($sp)
/* 11FC */ or     $a2, $zero, $zero
/* 1200 */ jalr   $t9
/* 1204 */ sw     $t0, 0x10($sp)
/* 1208 */ addiu  $s0, $s0, -0x1
/* 120C */ sll    $t1, $s0, 16
/* 1210 */ lw     $gp, 0x28($sp)
/* 1214 */ sra    $s0, $t1, 16
/* 1218 */ addiu  $a1, $zero, -0x1
.L121C:
/* 121C */ beq    $s0, $a1, .L12D0
/* 1220 */ or     $v0, $s0, $zero
/* 1224 */ lw     $t4, GOT_bss($gp)
/* 1228 */ sll    $t3, $s2, 3
/* 122C */ addiu  $a3, $sp, 0x38
/* 1230 */ addiu  $t4, $t4, %lo(bss_40)
/* 1234 */ addu   $a0, $t3, $t4
/* 1238 */ addu   $t5, $a0, $v0
.L123C:
/* 123C */ lbu    $v1, 0x0($t5)
/* 1240 */ beqz   $v1, .L12C4
/* 1244 */ slti   $at, $v1, 0x5
/* 1248 */ beqz   $at, .L1290
/* 124C */ lw     $a0, 0x48($sp)
/* 1250 */ lw     $t9, GOT_WCLevelControl_moonTileToWorld($gp)
/* 1254 */ addu   $v0, $v0, $s1
/* 1258 */ lw     $t8, 0x58($sp)
/* 125C */ sll    $a2, $v0, 16
/* 1260 */ sll    $a1, $s2, 16
/* 1264 */ sra    $t6, $a1, 16
/* 1268 */ sra    $t7, $a2, 16
/* 126C */ or     $a2, $t7, $zero
/* 1270 */ or     $a1, $t6, $zero
/* 1274 */ lw     $a0, 0x48($sp)
/* 1278 */ addiu  $a3, $sp, 0x38
/* 127C */ jalr   $t9
/* 1280 */ sw     $t8, 0x10($sp)
/* 1284 */ lw     $gp, 0x28($sp)
/* 1288 */ b      .L12D4
/* 128C */ addiu  $v0, $zero, 0x1
.L1290:
/* 1290 */ sll    $a1, $s2, 16
/* 1294 */ sra    $t9, $a1, 16
/* 1298 */ or     $a1, $t9, $zero
/* 129C */ lw     $t9, GOT_WCLevelControl_moonTileToWorld($gp)
/* 12A0 */ lw     $t1, 0x58($sp)
/* 12A4 */ sll    $a2, $v0, 16
/* 12A8 */ sra    $t0, $a2, 16
/* 12AC */ or     $a2, $t0, $zero
/* 12B0 */ jalr   $t9
/* 12B4 */ sw     $t1, 0x10($sp)
/* 12B8 */ lw     $gp, 0x28($sp)
/* 12BC */ b      .L12D4
/* 12C0 */ addiu  $v0, $zero, 0x2
.L12C4:
/* 12C4 */ subu   $v0, $v0, $s1
/* 12C8 */ bnel   $v0, $a1, .L123C
/* 12CC */ addu   $t5, $a0, $v0
.L12D0:
/* 12D0 */ addiu  $v0, $zero, 0x4
.L12D4:
/* 12D4 */ lw     $ra, 0x2C($sp)
/* 12D8 */ lw     $s0, 0x1C($sp)
/* 12DC */ lw     $s1, 0x20($sp)
/* 12E0 */ lw     $s2, 0x24($sp)
/* 12E4 */ jr     $ra
/* 12E8 */ addiu  $sp, $sp, 0x48

# sequence callback: delayed bit 0x7F7 or 0x802; command 1 starts the timed part of act 2
glabel WCLevelControl_seqCallback
/* 12EC */ lui    $gp, 0x0
/* 12F0 */ ori    $gp, $gp, 0x0
/* 12F4 */ nop
/* 12F8 */ addiu  $sp, $sp, -0x28
/* 12FC */ sw     $ra, 0x1C($sp)
/* 1300 */ sw     $gp, 0x18($sp)
/* 1304 */ sw     $a1, 0x2C($sp)
/* 1308 */ sw     $a3, 0x34($sp)
/* 130C */ addiu  $t0, $zero, 0x1
/* 1310 */ lw     $a3, 0xB8($a0)
/* 1314 */ addiu  $at, $zero, -0x3
/* 1318 */ lbu    $t6, 0x5($a3)
/* 131C */ lbu    $v0, 0x6($a3)
/* 1320 */ ori    $t7, $t6, 0x1
/* 1324 */ andi   $t8, $t7, 0xFF
/* 1328 */ and    $t9, $t8, $at
/* 132C */ sb     $t7, 0x5($a3)
/* 1330 */ bne    $t0, $v0, .L1390
/* 1334 */ sb     $t9, 0x5($a3)
/* 1338 */ lw     $at, GOT_D_8008C958($gp)
/* 133C */ lwc1   $f4, 0x0($a3)
/* 1340 */ mtc1   $zero, $f10
/* 1344 */ lwc1   $f6, 0x0($at)
/* 1348 */ addiu  $a0, $zero, 0x7F7
/* 134C */ sub.s  $f8, $f4, $f6
/* 1350 */ swc1   $f8, 0x0($a3)
/* 1354 */ lwc1   $f16, 0x0($a3)
/* 1358 */ c.le.s $f16, $f10
/* 135C */ nop
/* 1360 */ bc1fl  .L13F4
/* 1364 */ lbu    $a0, 0x98($a2)
/* 1368 */ lw     $t9, GOT_bitTableSet($gp)
/* 136C */ addiu  $a1, $zero, 0x1
/* 1370 */ sw     $a2, 0x30($sp)
/* 1374 */ jalr   $t9
/* 1378 */ sw     $a3, 0x24($sp)
/* 137C */ lw     $gp, 0x18($sp)
/* 1380 */ lw     $a2, 0x30($sp)
/* 1384 */ lw     $a3, 0x24($sp)
/* 1388 */ b      .L13F0
/* 138C */ addiu  $t0, $zero, 0x1
.L1390:
/* 1390 */ addiu  $at, $zero, 0x2
/* 1394 */ bnel   $v0, $at, .L13F4
/* 1398 */ lbu    $a0, 0x98($a2)
/* 139C */ lw     $at, GOT_D_8008C958($gp)
/* 13A0 */ lwc1   $f18, 0x0($a3)
/* 13A4 */ mtc1   $zero, $f8
/* 13A8 */ lwc1   $f4, 0x0($at)
/* 13AC */ addiu  $a0, $zero, 0x802
/* 13B0 */ sub.s  $f6, $f18, $f4
/* 13B4 */ swc1   $f6, 0x0($a3)
/* 13B8 */ lwc1   $f10, 0x0($a3)
/* 13BC */ c.le.s $f10, $f8
/* 13C0 */ nop
/* 13C4 */ bc1fl  .L13F4
/* 13C8 */ lbu    $a0, 0x98($a2)
/* 13CC */ lw     $t9, GOT_bitTableSet($gp)
/* 13D0 */ addiu  $a1, $zero, 0x1
/* 13D4 */ sw     $a2, 0x30($sp)
/* 13D8 */ jalr   $t9
/* 13DC */ sw     $a3, 0x24($sp)
/* 13E0 */ lw     $gp, 0x18($sp)
/* 13E4 */ lw     $a2, 0x30($sp)
/* 13E8 */ lw     $a3, 0x24($sp)
/* 13EC */ addiu  $t0, $zero, 0x1
.L13F0:
/* 13F0 */ lbu    $a0, 0x98($a2)
.L13F4:
/* 13F4 */ or     $v1, $a2, $zero
/* 13F8 */ blezl  $a0, .L1434
/* 13FC */ or     $v0, $zero, $zero
/* 1400 */ lbu    $t1, 0x8E($v1)
.L1404:
/* 1404 */ addiu  $v1, $v1, 0x1
/* 1408 */ addiu  $t2, $zero, 0x6
/* 140C */ bne    $t0, $t1, .L1424
/* 1410 */ addu   $v0, $a0, $a2
/* 1414 */ sb     $t2, 0x4($a3)
/* 1418 */ lbu    $a0, 0x98($a2)
/* 141C */ b      .L1424
/* 1420 */ addu   $v0, $a0, $a2
.L1424:
/* 1424 */ sltu   $at, $v1, $v0
/* 1428 */ bnel   $at, $zero, .L1404
/* 142C */ lbu    $t1, 0x8E($v1)
/* 1430 */ or     $v0, $zero, $zero
.L1434:
/* 1434 */ lw     $ra, 0x1C($sp)
/* 1438 */ addiu  $sp, $sp, 0x28
/* 143C */ jr     $ra
/* 1440 */ nop

# two runs with a 60 s timer and own music, sequence 0 when both are done
glabel WCLevelControl_controlAct1
/* 1444 */ lui    $gp, 0x0
/* 1448 */ ori    $gp, $gp, 0x0
/* 144C */ nop
/* 1450 */ addiu  $sp, $sp, -0x28
/* 1454 */ sw     $s0, 0x1C($sp)
/* 1458 */ or     $s0, $a1, $zero
/* 145C */ sw     $ra, 0x24($sp)
/* 1460 */ sw     $gp, 0x20($sp)
/* 1464 */ sw     $a0, 0x28($sp)
/* 1468 */ lbu    $t6, 0x5($s0)
/* 146C */ andi   $t7, $t6, 0x2
/* 1470 */ bnel   $t7, $zero, .L1918
/* 1474 */ lw     $ra, 0x24($sp)
/* 1478 */ lbu    $v0, 0x4($s0)
/* 147C */ addiu  $at, $zero, 0x1
/* 1480 */ beq    $v0, $at, .L14A4
/* 1484 */ sb     $v0, 0x6($s0)
/* 1488 */ addiu  $at, $zero, 0x2
/* 148C */ beq    $v0, $at, .L1670
/* 1490 */ addiu  $at, $zero, 0x3
/* 1494 */ beq    $v0, $at, .L183C
/* 1498 */ nop
/* 149C */ b      .L1848
/* 14A0 */ lbu    $t1, 0x5($s0)
.L14A4:
/* 14A4 */ lbu    $t8, 0x5($s0)
/* 14A8 */ andi   $t9, $t8, 0x1
/* 14AC */ beqz   $t9, .L1510
/* 14B0 */ nop
/* 14B4 */ lw     $t0, GOT_gDLL_amseq2($gp)
/* 14B8 */ sw     $zero, 0x10($sp)
/* 14BC */ or     $a0, $zero, $zero
/* 14C0 */ lw     $t0, 0x0($t0)
/* 14C4 */ addiu  $a1, $zero, 0x106
/* 14C8 */ or     $a2, $zero, $zero
/* 14CC */ lw     $t1, 0x0($t0)
/* 14D0 */ or     $a3, $zero, $zero
/* 14D4 */ lw     $t9, 0x4($t1)  # gDLL_amseq2[0]
/* 14D8 */ jalr   $t9
/* 14DC */ nop
/* 14E0 */ lw     $gp, 0x20($sp)
/* 14E4 */ addiu  $a0, $zero, 0x11
/* 14E8 */ addiu  $a1, $zero, 0x3C
/* 14EC */ lw     $t9, GOT_timerStart($gp)
/* 14F0 */ jalr   $t9
/* 14F4 */ nop
/* 14F8 */ lw     $gp, 0x20($sp)
/* 14FC */ lw     $t9, GOT_timerPlaySound($gp)
/* 1500 */ jalr   $t9
/* 1504 */ nop
/* 1508 */ b      .L1668
/* 150C */ lw     $gp, 0x20($sp)
.L1510:
/* 1510 */ lw     $t9, GOT_bitTableGet($gp)
/* 1514 */ addiu  $a0, $zero, 0x7F9
/* 1518 */ jalr   $t9
/* 151C */ nop
/* 1520 */ beqz   $v0, .L15F0
/* 1524 */ lw     $gp, 0x20($sp)
/* 1528 */ lbu    $t2, 0x5($s0)
/* 152C */ lw     $t4, GOT_gDLL_amseq2($gp)
/* 1530 */ or     $a0, $zero, $zero
/* 1534 */ ori    $t3, $t2, 0x4
/* 1538 */ sb     $t3, 0x5($s0)
/* 153C */ lw     $t4, 0x0($t4)
/* 1540 */ sw     $zero, 0x10($sp)
/* 1544 */ addiu  $a1, $zero, 0x104
/* 1548 */ lw     $t5, 0x0($t4)
/* 154C */ or     $a2, $zero, $zero
/* 1550 */ or     $a3, $zero, $zero
/* 1554 */ lw     $t9, 0x4($t5)  # gDLL_amseq2[0]
/* 1558 */ jalr   $t9
/* 155C */ nop
/* 1560 */ lw     $gp, 0x20($sp)
/* 1564 */ lw     $t9, GOT_timerCancel($gp)
/* 1568 */ jalr   $t9
/* 156C */ nop
/* 1570 */ lw     $gp, 0x20($sp)
/* 1574 */ addiu  $a0, $zero, 0x7FA
/* 1578 */ lw     $t9, GOT_bitTableGet($gp)
/* 157C */ jalr   $t9
/* 1580 */ nop
/* 1584 */ beqz   $v0, .L15C0
/* 1588 */ lw     $gp, 0x20($sp)
/* 158C */ lw     $t6, GOT_gDLL_animseq($gp)
/* 1590 */ or     $a0, $zero, $zero
/* 1594 */ lw     $a1, 0x28($sp)
/* 1598 */ lw     $t6, 0x0($t6)
/* 159C */ addiu  $a2, $zero, -0x1
/* 15A0 */ lw     $t7, 0x0($t6)
/* 15A4 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 15A8 */ jalr   $t9
/* 15AC */ nop
/* 15B0 */ lw     $gp, 0x20($sp)
/* 15B4 */ addiu  $t8, $zero, 0x3
/* 15B8 */ b      .L1668
/* 15BC */ sb     $t8, 0x4($s0)
.L15C0:
/* 15C0 */ lw     $t0, GOT_gDLL_animseq($gp)
/* 15C4 */ addiu  $a0, $zero, 0x1
/* 15C8 */ lw     $a1, 0x28($sp)
/* 15CC */ lw     $t0, 0x0($t0)
/* 15D0 */ addiu  $a2, $zero, -0x1
/* 15D4 */ lw     $t1, 0x0($t0)
/* 15D8 */ lw     $t9, 0x48($t1)  # gDLL_animseq[17]
/* 15DC */ jalr   $t9
/* 15E0 */ nop
/* 15E4 */ lw     $gp, 0x20($sp)
/* 15E8 */ b      .L1668
/* 15EC */ sb     $zero, 0x4($s0)
.L15F0:
/* 15F0 */ lw     $t9, GOT_timerIsFinished($gp)
/* 15F4 */ jalr   $t9
/* 15F8 */ nop
/* 15FC */ beqz   $v0, .L1668
/* 1600 */ lw     $gp, 0x20($sp)
/* 1604 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 1608 */ sw     $zero, 0x10($sp)
/* 160C */ or     $a0, $zero, $zero
/* 1610 */ lw     $t2, 0x0($t2)
/* 1614 */ addiu  $a1, $zero, 0x104
/* 1618 */ or     $a2, $zero, $zero
/* 161C */ lw     $t3, 0x0($t2)
/* 1620 */ or     $a3, $zero, $zero
/* 1624 */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 1628 */ jalr   $t9
/* 162C */ nop
/* 1630 */ lw     $gp, 0x20($sp)
/* 1634 */ addiu  $a0, $zero, 0x7EF
/* 1638 */ or     $a1, $zero, $zero
/* 163C */ lw     $t9, GOT_bitTableSet($gp)
/* 1640 */ jalr   $t9
/* 1644 */ nop
/* 1648 */ lw     $gp, 0x20($sp)
/* 164C */ addiu  $a0, $zero, 0x7ED
/* 1650 */ or     $a1, $zero, $zero
/* 1654 */ lw     $t9, GOT_bitTableSet($gp)
/* 1658 */ jalr   $t9
/* 165C */ nop
/* 1660 */ lw     $gp, 0x20($sp)
/* 1664 */ sb     $zero, 0x4($s0)
.L1668:
/* 1668 */ b      .L190C
/* 166C */ lbu    $v0, 0x5($s0)
.L1670:
/* 1670 */ lbu    $t4, 0x5($s0)
/* 1674 */ andi   $t5, $t4, 0x1
/* 1678 */ beqz   $t5, .L16DC
/* 167C */ nop
/* 1680 */ lw     $t6, GOT_gDLL_amseq2($gp)
/* 1684 */ sw     $zero, 0x10($sp)
/* 1688 */ or     $a0, $zero, $zero
/* 168C */ lw     $t6, 0x0($t6)
/* 1690 */ addiu  $a1, $zero, 0x106
/* 1694 */ or     $a2, $zero, $zero
/* 1698 */ lw     $t7, 0x0($t6)
/* 169C */ or     $a3, $zero, $zero
/* 16A0 */ lw     $t9, 0x4($t7)  # gDLL_amseq2[0]
/* 16A4 */ jalr   $t9
/* 16A8 */ nop
/* 16AC */ lw     $gp, 0x20($sp)
/* 16B0 */ addiu  $a0, $zero, 0x11
/* 16B4 */ addiu  $a1, $zero, 0x3C
/* 16B8 */ lw     $t9, GOT_timerStart($gp)
/* 16BC */ jalr   $t9
/* 16C0 */ nop
/* 16C4 */ lw     $gp, 0x20($sp)
/* 16C8 */ lw     $t9, GOT_timerPlaySound($gp)
/* 16CC */ jalr   $t9
/* 16D0 */ nop
/* 16D4 */ b      .L1834
/* 16D8 */ lw     $gp, 0x20($sp)
.L16DC:
/* 16DC */ lw     $t9, GOT_bitTableGet($gp)
/* 16E0 */ addiu  $a0, $zero, 0x7FA
/* 16E4 */ jalr   $t9
/* 16E8 */ nop
/* 16EC */ beqz   $v0, .L17BC
/* 16F0 */ lw     $gp, 0x20($sp)
/* 16F4 */ lbu    $t8, 0x5($s0)
/* 16F8 */ lw     $t1, GOT_gDLL_amseq2($gp)
/* 16FC */ or     $a0, $zero, $zero
/* 1700 */ ori    $t0, $t8, 0x8
/* 1704 */ sb     $t0, 0x5($s0)
/* 1708 */ lw     $t1, 0x0($t1)
/* 170C */ sw     $zero, 0x10($sp)
/* 1710 */ addiu  $a1, $zero, 0x104
/* 1714 */ lw     $t2, 0x0($t1)
/* 1718 */ or     $a2, $zero, $zero
/* 171C */ or     $a3, $zero, $zero
/* 1720 */ lw     $t9, 0x4($t2)  # gDLL_amseq2[0]
/* 1724 */ jalr   $t9
/* 1728 */ nop
/* 172C */ lw     $gp, 0x20($sp)
/* 1730 */ lw     $t9, GOT_timerCancel($gp)
/* 1734 */ jalr   $t9
/* 1738 */ nop
/* 173C */ lw     $gp, 0x20($sp)
/* 1740 */ addiu  $a0, $zero, 0x7F9
/* 1744 */ lw     $t9, GOT_bitTableGet($gp)
/* 1748 */ jalr   $t9
/* 174C */ nop
/* 1750 */ beqz   $v0, .L178C
/* 1754 */ lw     $gp, 0x20($sp)
/* 1758 */ lw     $t3, GOT_gDLL_animseq($gp)
/* 175C */ or     $a0, $zero, $zero
/* 1760 */ lw     $a1, 0x28($sp)
/* 1764 */ lw     $t3, 0x0($t3)
/* 1768 */ addiu  $a2, $zero, -0x1
/* 176C */ lw     $t4, 0x0($t3)
/* 1770 */ lw     $t9, 0x48($t4)  # gDLL_animseq[17]
/* 1774 */ jalr   $t9
/* 1778 */ nop
/* 177C */ lw     $gp, 0x20($sp)
/* 1780 */ addiu  $t5, $zero, 0x3
/* 1784 */ b      .L1834
/* 1788 */ sb     $t5, 0x4($s0)
.L178C:
/* 178C */ lw     $t6, GOT_gDLL_animseq($gp)
/* 1790 */ addiu  $a0, $zero, 0x1
/* 1794 */ lw     $a1, 0x28($sp)
/* 1798 */ lw     $t6, 0x0($t6)
/* 179C */ addiu  $a2, $zero, -0x1
/* 17A0 */ lw     $t7, 0x0($t6)
/* 17A4 */ lw     $t9, 0x48($t7)  # gDLL_animseq[17]
/* 17A8 */ jalr   $t9
/* 17AC */ nop
/* 17B0 */ lw     $gp, 0x20($sp)
/* 17B4 */ b      .L1834
/* 17B8 */ sb     $zero, 0x4($s0)
.L17BC:
/* 17BC */ lw     $t9, GOT_timerIsFinished($gp)
/* 17C0 */ jalr   $t9
/* 17C4 */ nop
/* 17C8 */ beqz   $v0, .L1834
/* 17CC */ lw     $gp, 0x20($sp)
/* 17D0 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 17D4 */ sw     $zero, 0x10($sp)
/* 17D8 */ or     $a0, $zero, $zero
/* 17DC */ lw     $t8, 0x0($t8)
/* 17E0 */ addiu  $a1, $zero, 0x104
/* 17E4 */ or     $a2, $zero, $zero
/* 17E8 */ lw     $t0, 0x0($t8)
/* 17EC */ or     $a3, $zero, $zero
/* 17F0 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 17F4 */ jalr   $t9
/* 17F8 */ nop
/* 17FC */ lw     $gp, 0x20($sp)
/* 1800 */ addiu  $a0, $zero, 0x7F0
/* 1804 */ or     $a1, $zero, $zero
/* 1808 */ lw     $t9, GOT_bitTableSet($gp)
/* 180C */ jalr   $t9
/* 1810 */ nop
/* 1814 */ lw     $gp, 0x20($sp)
/* 1818 */ addiu  $a0, $zero, 0x7EE
/* 181C */ or     $a1, $zero, $zero
/* 1820 */ lw     $t9, GOT_bitTableSet($gp)
/* 1824 */ jalr   $t9
/* 1828 */ nop
/* 182C */ lw     $gp, 0x20($sp)
/* 1830 */ sb     $zero, 0x4($s0)
.L1834:
/* 1834 */ b      .L190C
/* 1838 */ lbu    $v0, 0x5($s0)
.L183C:
/* 183C */ b      .L190C
/* 1840 */ lbu    $v0, 0x5($s0)
/* 1844 */ lbu    $t1, 0x5($s0)
.L1848:
/* 1848 */ andi   $t2, $t1, 0x4
/* 184C */ bnel   $t2, $zero, .L18AC
/* 1850 */ lbu    $t6, 0x5($s0)
/* 1854 */ lw     $t9, GOT_bitTableGet($gp)
/* 1858 */ addiu  $a0, $zero, 0x7ED
/* 185C */ jalr   $t9
/* 1860 */ nop
/* 1864 */ beqz   $v0, .L18A8
/* 1868 */ lw     $gp, 0x20($sp)
/* 186C */ lw     $t9, GOT_bitTableSet($gp)
/* 1870 */ addiu  $a0, $zero, 0x7EF
/* 1874 */ addiu  $a1, $zero, 0x1
/* 1878 */ jalr   $t9
/* 187C */ nop
/* 1880 */ lbu    $t4, 0x5($s0)
/* 1884 */ lui    $at, 0x428C
/* 1888 */ mtc1   $at, $f4
/* 188C */ lw     $gp, 0x20($sp)
/* 1890 */ addiu  $t3, $zero, 0x1
/* 1894 */ ori    $t5, $t4, 0x2
/* 1898 */ sb     $t3, 0x4($s0)
/* 189C */ sb     $t5, 0x5($s0)
/* 18A0 */ b      .L1908
/* 18A4 */ swc1   $f4, 0x0($s0)
.L18A8:
/* 18A8 */ lbu    $t6, 0x5($s0)
.L18AC:
/* 18AC */ andi   $t7, $t6, 0x8
/* 18B0 */ bnel   $t7, $zero, .L190C
/* 18B4 */ lbu    $v0, 0x5($s0)
/* 18B8 */ lw     $t9, GOT_bitTableGet($gp)
/* 18BC */ addiu  $a0, $zero, 0x7EE
/* 18C0 */ jalr   $t9
/* 18C4 */ nop
/* 18C8 */ beqz   $v0, .L1908
/* 18CC */ lw     $gp, 0x20($sp)
/* 18D0 */ lw     $t9, GOT_bitTableSet($gp)
/* 18D4 */ addiu  $a0, $zero, 0x7F0
/* 18D8 */ addiu  $a1, $zero, 0x1
/* 18DC */ jalr   $t9
/* 18E0 */ nop
/* 18E4 */ lbu    $t0, 0x5($s0)
/* 18E8 */ lui    $at, 0x428C
/* 18EC */ mtc1   $at, $f6
/* 18F0 */ lw     $gp, 0x20($sp)
/* 18F4 */ addiu  $t8, $zero, 0x2
/* 18F8 */ ori    $t9, $t0, 0x2
/* 18FC */ sb     $t8, 0x4($s0)
/* 1900 */ sb     $t9, 0x5($s0)
/* 1904 */ swc1   $f6, 0x0($s0)
.L1908:
/* 1908 */ lbu    $v0, 0x5($s0)
.L190C:
/* 190C */ andi   $t1, $v0, 0xFFFE
/* 1910 */ sb     $t1, 0x5($s0)
/* 1914 */ lw     $ra, 0x24($sp)
.L1918:
/* 1918 */ lw     $s0, 0x1C($sp)
/* 191C */ addiu  $sp, $sp, 0x28
/* 1920 */ jr     $ra
/* 1924 */ nop

# 60 s timer with doors, and both block puzzles, reset when day or night comes
glabel WCLevelControl_controlAct2
/* 1928 */ lui    $gp, 0x0
/* 192C */ ori    $gp, $gp, 0x0
/* 1930 */ nop
/* 1934 */ addiu  $sp, $sp, -0x38
/* 1938 */ sw     $s0, 0x1C($sp)
/* 193C */ or     $s0, $a1, $zero
/* 1940 */ sw     $ra, 0x24($sp)
/* 1944 */ sw     $gp, 0x20($sp)
/* 1948 */ sw     $a0, 0x38($sp)
/* 194C */ lw     $t6, GOT_gDLL_newday($gp)
/* 1950 */ addiu  $a0, $sp, 0x30
/* 1954 */ lw     $t6, 0x0($t6)
/* 1958 */ lw     $t7, 0x0($t6)
/* 195C */ lw     $t9, 0x24($t7)  # gDLL_newday[8]
/* 1960 */ jalr   $t9
/* 1964 */ nop
/* 1968 */ sb     $v0, 0x37($sp)
/* 196C */ lbu    $v1, 0x4($s0)
/* 1970 */ addiu  $at, $zero, 0x4
/* 1974 */ lw     $gp, 0x20($sp)
/* 1978 */ beq    $v1, $at, .L19F0
/* 197C */ addiu  $at, $zero, 0x6
/* 1980 */ bnel   $v1, $at, .L1AFC
/* 1984 */ lbu    $t6, 0x5($s0)
/* 1988 */ lw     $t8, GOT_gDLL_amseq2($gp)
/* 198C */ sw     $zero, 0x10($sp)
/* 1990 */ or     $a0, $zero, $zero
/* 1994 */ lw     $t8, 0x0($t8)
/* 1998 */ addiu  $a1, $zero, 0x106
/* 199C */ or     $a2, $zero, $zero
/* 19A0 */ lw     $t0, 0x0($t8)
/* 19A4 */ or     $a3, $zero, $zero
/* 19A8 */ lw     $t9, 0x4($t0)  # gDLL_amseq2[0]
/* 19AC */ jalr   $t9
/* 19B0 */ nop
/* 19B4 */ lw     $gp, 0x20($sp)
/* 19B8 */ addiu  $a0, $zero, 0x11
/* 19BC */ addiu  $a1, $zero, 0x3C
/* 19C0 */ lw     $t9, GOT_timerStart($gp)
/* 19C4 */ jalr   $t9
/* 19C8 */ nop
/* 19CC */ lw     $gp, 0x20($sp)
/* 19D0 */ lw     $t9, GOT_timerPlaySound($gp)
/* 19D4 */ jalr   $t9
/* 19D8 */ nop
/* 19DC */ lw     $gp, 0x20($sp)
/* 19E0 */ addiu  $t1, $zero, 0x4
/* 19E4 */ sb     $t1, 0x4($s0)
/* 19E8 */ b      .L1BBC
/* 19EC */ lbu    $v0, 0x5($s0)
.L19F0:
/* 19F0 */ lw     $t9, GOT_timerIsFinished($gp)
/* 19F4 */ jalr   $t9
/* 19F8 */ nop
/* 19FC */ beqz   $v0, .L1AF0
/* 1A00 */ lw     $gp, 0x20($sp)
/* 1A04 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 1A08 */ sw     $zero, 0x10($sp)
/* 1A0C */ or     $a0, $zero, $zero
/* 1A10 */ lw     $t2, 0x0($t2)
/* 1A14 */ addiu  $a1, $zero, 0x104
/* 1A18 */ or     $a2, $zero, $zero
/* 1A1C */ lw     $t3, 0x0($t2)
/* 1A20 */ or     $a3, $zero, $zero
/* 1A24 */ lw     $t9, 0x4($t3)  # gDLL_amseq2[0]
/* 1A28 */ jalr   $t9
/* 1A2C */ nop
/* 1A30 */ lw     $gp, 0x20($sp)
/* 1A34 */ addiu  $a0, $zero, 0x2A5
/* 1A38 */ lw     $t9, GOT_bitTableGet($gp)
/* 1A3C */ jalr   $t9
/* 1A40 */ nop
/* 1A44 */ beqz   $v0, .L1A5C
/* 1A48 */ lw     $gp, 0x20($sp)
/* 1A4C */ lbu    $t4, 0x5($s0)
/* 1A50 */ ori    $t5, $t4, 0x40
/* 1A54 */ b      .L1AEC
/* 1A58 */ sb     $t5, 0x5($s0)
.L1A5C:
/* 1A5C */ lw     $t9, GOT_bitTableSet($gp)
/* 1A60 */ addiu  $a0, $zero, 0x274
/* 1A64 */ or     $a1, $zero, $zero
/* 1A68 */ jalr   $t9
/* 1A6C */ nop
/* 1A70 */ lw     $gp, 0x20($sp)
/* 1A74 */ addiu  $a0, $zero, 0x2B1
/* 1A78 */ or     $a1, $zero, $zero
/* 1A7C */ lw     $t9, GOT_bitTableSet($gp)
/* 1A80 */ jalr   $t9
/* 1A84 */ nop
/* 1A88 */ lw     $gp, 0x20($sp)
/* 1A8C */ addiu  $a0, $zero, 0x226
/* 1A90 */ addiu  $a1, $zero, 0x1
/* 1A94 */ lw     $t9, GOT_bitTableSet($gp)
/* 1A98 */ jalr   $t9
/* 1A9C */ nop
/* 1AA0 */ lw     $gp, 0x20($sp)
/* 1AA4 */ addiu  $a0, $zero, 0x2A6
/* 1AA8 */ addiu  $a1, $zero, 0x1
/* 1AAC */ lw     $t9, GOT_bitTableSet($gp)
/* 1AB0 */ jalr   $t9
/* 1AB4 */ nop
/* 1AB8 */ lw     $gp, 0x20($sp)
/* 1ABC */ addiu  $a0, $zero, 0x206
/* 1AC0 */ addiu  $a1, $zero, 0x1
/* 1AC4 */ lw     $t9, GOT_bitTableSet($gp)
/* 1AC8 */ jalr   $t9
/* 1ACC */ nop
/* 1AD0 */ lw     $gp, 0x20($sp)
/* 1AD4 */ addiu  $a0, $zero, 0x25F
/* 1AD8 */ addiu  $a1, $zero, 0x1
/* 1ADC */ lw     $t9, GOT_bitTableSet($gp)
/* 1AE0 */ jalr   $t9
/* 1AE4 */ nop
/* 1AE8 */ lw     $gp, 0x20($sp)
.L1AEC:
/* 1AEC */ sb     $zero, 0x4($s0)
.L1AF0:
/* 1AF0 */ b      .L1BBC
/* 1AF4 */ lbu    $v0, 0x5($s0)
/* 1AF8 */ lbu    $t6, 0x5($s0)
.L1AFC:
/* 1AFC */ andi   $t7, $t6, 0x40
/* 1B00 */ bnel   $t7, $zero, .L1BBC
/* 1B04 */ lbu    $v0, 0x5($s0)
/* 1B08 */ lw     $t9, GOT_bitTableGet($gp)
/* 1B0C */ addiu  $a0, $zero, 0x2B1
/* 1B10 */ jalr   $t9
/* 1B14 */ nop
/* 1B18 */ beqz   $v0, .L1BB8
/* 1B1C */ lw     $gp, 0x20($sp)
/* 1B20 */ lw     $t9, GOT_bitTableGet($gp)
/* 1B24 */ addiu  $a0, $zero, 0x204
/* 1B28 */ jalr   $t9
/* 1B2C */ nop
/* 1B30 */ beqz   $v0, .L1BB8
/* 1B34 */ lw     $gp, 0x20($sp)
/* 1B38 */ lw     $t9, GOT_bitTableSet($gp)
/* 1B3C */ addiu  $a0, $zero, 0x226
/* 1B40 */ or     $a1, $zero, $zero
/* 1B44 */ jalr   $t9
/* 1B48 */ nop
/* 1B4C */ lw     $gp, 0x20($sp)
/* 1B50 */ addiu  $a0, $zero, 0x2A6
/* 1B54 */ or     $a1, $zero, $zero
/* 1B58 */ lw     $t9, GOT_bitTableSet($gp)
/* 1B5C */ jalr   $t9
/* 1B60 */ nop
/* 1B64 */ lw     $gp, 0x20($sp)
/* 1B68 */ addiu  $a0, $zero, 0x206
/* 1B6C */ or     $a1, $zero, $zero
/* 1B70 */ lw     $t9, GOT_bitTableSet($gp)
/* 1B74 */ jalr   $t9
/* 1B78 */ nop
/* 1B7C */ lw     $gp, 0x20($sp)
/* 1B80 */ addiu  $a0, $zero, 0x25F
/* 1B84 */ or     $a1, $zero, $zero
/* 1B88 */ lw     $t9, GOT_bitTableSet($gp)
/* 1B8C */ jalr   $t9
/* 1B90 */ nop
/* 1B94 */ lw     $gp, 0x20($sp)
/* 1B98 */ addiu  $a0, $zero, 0x274
/* 1B9C */ addiu  $a1, $zero, 0x1
/* 1BA0 */ lw     $t9, GOT_bitTableSet($gp)
/* 1BA4 */ jalr   $t9
/* 1BA8 */ nop
/* 1BAC */ lw     $gp, 0x20($sp)
/* 1BB0 */ addiu  $t8, $zero, 0x6
/* 1BB4 */ sb     $t8, 0x4($s0)
.L1BB8:
/* 1BB8 */ lbu    $v0, 0x5($s0)
.L1BBC:
/* 1BBC */ andi   $t0, $v0, 0x10
/* 1BC0 */ bnel   $t0, $zero, .L1C4C
/* 1BC4 */ lbu    $t4, 0x5($s0)
/* 1BC8 */ lw     $t9, GOT_bitTableGet($gp)
/* 1BCC */ addiu  $a0, $zero, 0x810
/* 1BD0 */ jalr   $t9
/* 1BD4 */ nop
/* 1BD8 */ andi   $t1, $v0, 0xFF
/* 1BDC */ addiu  $at, $zero, 0x4
/* 1BE0 */ bne    $t1, $at, .L1C10
/* 1BE4 */ lw     $gp, 0x20($sp)
/* 1BE8 */ lw     $t9, GOT_bitTableSet($gp)
/* 1BEC */ addiu  $a0, $zero, 0x812
/* 1BF0 */ addiu  $a1, $zero, 0x1
/* 1BF4 */ jalr   $t9
/* 1BF8 */ nop
/* 1BFC */ lbu    $t2, 0x5($s0)
/* 1C00 */ lw     $gp, 0x20($sp)
/* 1C04 */ ori    $t3, $t2, 0x10
/* 1C08 */ b      .L1C48
/* 1C0C */ sb     $t3, 0x5($s0)
.L1C10:
/* 1C10 */ lbu    $t9, 0x37($sp)
/* 1C14 */ bnez   $t9, .L1C34
/* 1C18 */ nop
/* 1C1C */ lw     $t9, GOT_bitTableGet($gp)
/* 1C20 */ addiu  $a0, $zero, 0x808
/* 1C24 */ jalr   $t9
/* 1C28 */ nop
/* 1C2C */ beqz   $v0, .L1C48
/* 1C30 */ lw     $gp, 0x20($sp)
.L1C34:
/* 1C34 */ lw     $t9, GOT_text($gp)
/* 1C38 */ addiu  $t9, $t9, %lo(WCLevelControl_resetSunPuzzle)
/* 1C3C */ jalr   $t9
/* 1C40 */ nop
/* 1C44 */ lw     $gp, 0x20($sp)
.L1C48:
/* 1C48 */ lbu    $t4, 0x5($s0)
.L1C4C:
/* 1C4C */ andi   $t5, $t4, 0x20
/* 1C50 */ bnel   $t5, $zero, .L1CDC
/* 1C54 */ lbu    $t1, 0x5($s0)
/* 1C58 */ lw     $t9, GOT_bitTableGet($gp)
/* 1C5C */ addiu  $a0, $zero, 0x811
/* 1C60 */ jalr   $t9
/* 1C64 */ nop
/* 1C68 */ andi   $t6, $v0, 0xFF
/* 1C6C */ addiu  $at, $zero, 0x4
/* 1C70 */ bne    $t6, $at, .L1CA0
/* 1C74 */ lw     $gp, 0x20($sp)
/* 1C78 */ lw     $t9, GOT_bitTableSet($gp)
/* 1C7C */ addiu  $a0, $zero, 0x813
/* 1C80 */ addiu  $a1, $zero, 0x1
/* 1C84 */ jalr   $t9
/* 1C88 */ nop
/* 1C8C */ lbu    $t7, 0x5($s0)
/* 1C90 */ lw     $gp, 0x20($sp)
/* 1C94 */ ori    $t8, $t7, 0x20
/* 1C98 */ b      .L1CD8
/* 1C9C */ sb     $t8, 0x5($s0)
.L1CA0:
/* 1CA0 */ lbu    $t0, 0x37($sp)
/* 1CA4 */ beqz   $t0, .L1CC4
/* 1CA8 */ nop
/* 1CAC */ lw     $t9, GOT_bitTableGet($gp)
/* 1CB0 */ addiu  $a0, $zero, 0x809
/* 1CB4 */ jalr   $t9
/* 1CB8 */ nop
/* 1CBC */ beqz   $v0, .L1CD8
/* 1CC0 */ lw     $gp, 0x20($sp)
.L1CC4:
/* 1CC4 */ lw     $t9, GOT_text($gp)
/* 1CC8 */ addiu  $t9, $t9, %lo(WCLevelControl_resetMoonPuzzle)
/* 1CCC */ jalr   $t9
/* 1CD0 */ nop
/* 1CD4 */ lw     $gp, 0x20($sp)
.L1CD8:
/* 1CD8 */ lbu    $t1, 0x5($s0)
.L1CDC:
/* 1CDC */ andi   $t2, $t1, 0xFFFE
/* 1CE0 */ sb     $t2, 0x5($s0)
/* 1CE4 */ lw     $ra, 0x24($sp)
/* 1CE8 */ lw     $s0, 0x1C($sp)
/* 1CEC */ jr     $ra
/* 1CF0 */ addiu  $sp, $sp, 0x38

# copies the start layout of the day puzzle back, count bit 0x810 to 0
glabel WCLevelControl_resetSunPuzzle
/* 1CF4 */ lui    $gp, 0x0
/* 1CF8 */ ori    $gp, $gp, 0x0
/* 1CFC */ nop
/* 1D00 */ addiu  $sp, $sp, -0x20
/* 1D04 */ sw     $ra, 0x1C($sp)
/* 1D08 */ sw     $gp, 0x18($sp)
/* 1D0C */ lw     $t9, GOT_bitTableSet($gp)
/* 1D10 */ addiu  $a0, $zero, 0x810
/* 1D14 */ or     $a1, $zero, $zero
/* 1D18 */ jalr   $t9
/* 1D1C */ nop
/* 1D20 */ lw     $gp, 0x18($sp)
/* 1D24 */ addiu  $a2, $zero, 0x40
/* 1D28 */ lw     $t9, GOT_bcopy($gp)
/* 1D2C */ lw     $a0, GOT_data($gp)
/* 1D30 */ lw     $a1, GOT_bss($gp)
/* 1D34 */ addiu  $a0, $a0, %lo(data_0)
/* 1D38 */ jalr   $t9
/* 1D3C */ addiu  $a1, $a1, %lo(bss_0)
/* 1D40 */ lw     $gp, 0x18($sp)
/* 1D44 */ lw     $ra, 0x1C($sp)
/* 1D48 */ addiu  $sp, $sp, 0x20
/* 1D4C */ jr     $ra
/* 1D50 */ nop

# copies the start layout of the night puzzle back, count bit 0x811 to 0
glabel WCLevelControl_resetMoonPuzzle
/* 1D54 */ lui    $gp, 0x0
/* 1D58 */ ori    $gp, $gp, 0x0
/* 1D5C */ nop
/* 1D60 */ addiu  $sp, $sp, -0x20
/* 1D64 */ sw     $ra, 0x1C($sp)
/* 1D68 */ sw     $gp, 0x18($sp)
/* 1D6C */ lw     $t9, GOT_bitTableSet($gp)
/* 1D70 */ addiu  $a0, $zero, 0x811
/* 1D74 */ or     $a1, $zero, $zero
/* 1D78 */ jalr   $t9
/* 1D7C */ nop
/* 1D80 */ lw     $gp, 0x18($sp)
/* 1D84 */ addiu  $a2, $zero, 0x40
/* 1D88 */ lw     $t9, GOT_bcopy($gp)
/* 1D8C */ lw     $a0, GOT_data($gp)
/* 1D90 */ lw     $a1, GOT_bss($gp)
/* 1D94 */ addiu  $a0, $a0, %lo(data_80)
/* 1D98 */ jalr   $t9
/* 1D9C */ addiu  $a1, $a1, %lo(bss_40)
/* 1DA0 */ lw     $gp, 0x18($sp)
/* 1DA4 */ lw     $ra, 0x1C($sp)
/* 1DA8 */ addiu  $sp, $sp, 0x20
/* 1DAC */ jr     $ra
/* 1DB0 */ nop
/* 1DB4 */ nop
/* 1DB8 */ nop
/* 1DBC */ nop

dll_rodata
ro_0:
    .asciz "SUNBLOCK: invalid grid position\n"
    .balign 4
    .asciz "SUNBLOCK: invalid grid position\n"
    .balign 4
    .asciz "SUN GRID PUZZLE: Error cannot find given id\n"
    .balign 4
    .asciz "SUN GRID PUZZLE: Error cannot find given id\n"
    .balign 4
    .asciz "MOONBLOCK: invalid grid position\n"
    .balign 4
    .asciz "MOONBLOCK: invalid grid position\n"
    .balign 4
    .asciz "MOON GRID PUZZLE: Error cannot find given id\n"
    .balign 4
    .asciz "MOON GRID PUZZLE: Error cannot find given id\n"
    .balign 4

dll_data
data_0:
    .word 0x00000000
    .word 0x00000800
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x04000000
    .word 0x00020000
    .word 0x00000300
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000007
    .word 0x00000000
    .word 0x06000000
    .word 0x00050000
    .word 0x01000000
data_40:
    .word 0x00000000
    .word 0x00000400
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000003
    .word 0x00000000
    .word 0x02000000
    .word 0x00010000
    .word 0x00000000
data_80:
    .word 0x00000000
    .word 0x00000000
    .word 0x00010500
    .word 0x00020000
    .word 0x00000000
    .word 0x00000003
    .word 0x00000000
    .word 0x00000600
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000007
    .word 0x00080000
    .word 0x04000000
    .word 0x00000000
    .word 0x00000000
data_C0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000100
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000200
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000003
    .word 0x00040000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_bss
bss_0: .space 0x40
bss_40: .space 0x40
