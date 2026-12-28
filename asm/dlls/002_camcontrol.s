# DLL 2 (id 0x2): camcontrol (camera manager: hands out the camera DLLs 84-103)
# text 0x25F0, rodata 0x40, data 0x20, bss 0x1E0
.include "dll.inc"

dll_header 27, 1, 1
dll_ctor   camcontrol_ctor
dll_dtor   camcontrol_dtor
dll_export camcontrolInit  # 0
dll_export camcontrolUpdate  # 1
dll_export camcontrolGetState  # 2
dll_export camcontrolGetMode  # 3
dll_export camcontrolGetEntry  # 4
dll_export camcontrolFindNormal  # 5
dll_export camcontrolSetMode  # 6
dll_export camcontrolLoadAction  # 7
dll_export camcontrolStartAction  # 8
dll_export camcontrolSetFocus  # 9
dll_export camcontrolSetFocusPos  # 10
dll_export camcontrolMove  # 11
dll_export camcontrolStartSpeedCurve  # 12
dll_export camcontrolGetOffset  # 13
dll_export camcontrolGetLocked  # 14
dll_export camcontrolGetTarget  # 15
dll_export camcontrolForceTargetMode  # 16
dll_export camcontrolSetTarget  # 17
dll_export camcontrolIsBlending  # 18
dll_export camcontrolUpdateTarget  # 19
dll_export camcontrolDrawTarget  # 20
dll_export camcontrolSetBars  # 21
dll_export camcontrolCallExport3  # 22
dll_export camcontrolGetTargetText  # 23
dll_export camcontrolAddFlags  # 24
dll_export camcontrolSetTargetButton  # 25
dll_export camcontrolRestoreMode  # 26
dll_header_end

dll_got
got_import bzero, 0x10
got_import voxInit, 0x14
got_import voxFree, 0x18
got_import menuGetCurrent, 0x1C
got_import voxSetObject, 0x20
got_import carrierToWorld, 0x24
got_import mmFree, 0x28
got_import mmAlloc, 0x2C
got_import bcopy, 0x30
got_func   camcontrolSetMode, 0x34
got_import queueReadFilePart, 0x38
got_func   camcontrolLoadAction, 0x3C
got_import gDLL_gameplay, 0x40
got_func   camcontrolFindNormal, 0x44
got_import sqrtf, 0x48
got_import objGetPlayer, 0x4C
got_import joyGetPressed, 0x50
got_import gDLL_amsfx, 0x54
got_import D_8008C950, 0x58
got_import D_8008C958, 0x5C
got_import camSetBarHeight, 0x60
got_import dllFree, 0x64
got_import dllLoad, 0x68
got_import camSetActive, 0x6C
got_import camGetActive, 0x70
got_import curveEvalHermite, 0x74
got_import camGetFov, 0x78
got_import camSetFov, 0x7C
got_import camCalcWorldPlace, 0x80
got_import trackSetCentre, 0x84
got_import camGetBarHeight, 0x88
got_import gDLL_hud, 0x8C
got_import atan2s, 0x90
got_import voxWorldToCell, 0x94
got_import voxLineOfSight, 0x98
got_import objNewPlacement, 0x9C
got_import objSetupObject, 0xA0
got_import carrierFromWorld, 0xA4
got_import objDrawModel, 0xA8
dll_gp_relocs
    .word camcontrol_ctor
    .word camcontrol_dtor
    .word camcontrolInit
    .word camcontrolUpdate
    .word camcontrolGetState
    .word camcontrolGetMode
    .word camcontrolGetEntry
    .word camcontrolFindNormal
    .word camcontrolSetMode
    .word camcontrolRestoreMode
    .word camcontrolCallExport3
    .word camcontrolLoadAction
    .word camcontrolStartAction
    .word camcontrolSetFocus
    .word camcontrolSetFocusPos
    .word camcontrolMove
    .word camcontrolStartSpeedCurve
    .word camcontrolGetOffset
    .word camcontrolGetLocked
    .word camcontrolGetTarget
    .word camcontrolSetTarget
    .word camcontrolIsBlending
    .word camcontrolUpdateTarget
    .word camcontrolDrawTarget
    .word camcontrolSetBars
    .word camcontrolAddFlags
    .word camcontrolForceTargetMode
    .word camcontrolSetTargetButton
    .word camcontrolFindMode
    .word camcontrolFreeMode
    .word camcontrolLoadMode
    .word camcontrolApply
    .word camcontrolChangeMode
    .word camcontrolSaveFocusPos
    .word camcontrolRestoreFocusPos
    .word camcontrolAverageSpeed
    .word camcontrolChooseTarget
    .word camcontrolCreateMarker
    .word camcontrolDrawMarker
    .word camcontrolGetTargetText
dll_data_relocs
dll_got_end

dll_text

glabel camcontrol_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ lw     $v0, GOT_bss($gp)
/* 0010 */ addiu  $sp, $sp, -0x20
/* 0014 */ sw     $ra, 0x1C($sp)
/* 0018 */ sw     $gp, 0x18($sp)
/* 001C */ sw     $a0, 0x20($sp)
/* 0020 */ addiu  $v0, $v0, %lo(bss_11C)
/* 0024 */ lw     $t6, GOT_bss($gp)
/* 0028 */ addiu  $a1, $zero, 0x11C
/* 002C */ addiu  $a0, $t6, %lo(bss_0)
/* 0030 */ sw     $a0, 0x0($v0)
/* 0034 */ lw     $t9, GOT_bzero($gp)
/* 0038 */ jalr   $t9
/* 003C */ nop
/* 0040 */ lw     $gp, 0x18($sp)
/* 0044 */ lw     $t9, GOT_voxInit($gp)
/* 0048 */ jalr   $t9
/* 004C */ nop
/* 0050 */ lw     $gp, 0x18($sp)
/* 0054 */ addiu  $v0, $zero, -0x1
/* 0058 */ lw     $at, GOT_bss($gp)
/* 005C */ lw     $t9, GOT_text($gp)
/* 0060 */ sw     $v0, %lo(bss_178)($at)
/* 0064 */ lw     $at, GOT_bss($gp)
/* 0068 */ addiu  $t9, $t9, %lo(camcontrolCreateMarker)
/* 006C */ sw     $v0, %lo(bss_17C)($at)
/* 0070 */ lw     $at, GOT_bss($gp)
/* 0074 */ sw     $v0, %lo(bss_180)($at)
/* 0078 */ lw     $at, GOT_bss($gp)
/* 007C */ sw     $zero, %lo(bss_1C4)($at)
/* 0080 */ lw     $at, GOT_bss($gp)
/* 0084 */ jalr   $t9
/* 0088 */ sb     $v0, %lo(bss_1C8)($at)
/* 008C */ lw     $gp, 0x18($sp)
/* 0090 */ lw     $ra, 0x1C($sp)
/* 0094 */ addiu  $sp, $sp, 0x20
/* 0098 */ jr     $ra
/* 009C */ nop

glabel camcontrol_dtor
/* 00A0 */ lui    $gp, 0x0
/* 00A4 */ ori    $gp, $gp, 0x0
/* 00A8 */ nop
/* 00AC */ addiu  $sp, $sp, -0x20
/* 00B0 */ sw     $ra, 0x1C($sp)
/* 00B4 */ sw     $gp, 0x18($sp)
/* 00B8 */ sw     $a0, 0x20($sp)
/* 00BC */ lw     $t9, GOT_voxFree($gp)
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x18($sp)
/* 00CC */ addiu  $t6, $zero, -0x1
/* 00D0 */ lw     $ra, 0x1C($sp)
/* 00D4 */ lw     $at, GOT_bss($gp)
/* 00D8 */ sb     $t6, %lo(bss_1C8)($at)
/* 00DC */ jr     $ra
/* 00E0 */ addiu  $sp, $sp, 0x20

# Clears the camera record and sets position and the object that the camera follows.
# export 0
glabel camcontrolInit
/* 00E4 */ lui    $gp, 0x0
/* 00E8 */ ori    $gp, $gp, 0x0
/* 00EC */ nop
/* 00F0 */ addiu  $sp, $sp, -0x20
/* 00F4 */ lw     $v0, GOT_bss($gp)
/* 00F8 */ mtc1   $a1, $f12
/* 00FC */ mtc1   $a2, $f14
/* 0100 */ sw     $ra, 0x1C($sp)
/* 0104 */ sw     $gp, 0x18($sp)
/* 0108 */ sw     $a0, 0x20($sp)
/* 010C */ sw     $a3, 0x2C($sp)
/* 0110 */ addiu  $v0, $v0, %lo(bss_11C)
/* 0114 */ lw     $t9, GOT_bzero($gp)
/* 0118 */ lw     $a0, 0x0($v0)
/* 011C */ addiu  $a1, $zero, 0x11C
/* 0120 */ swc1   $f12, 0x24($sp)
/* 0124 */ jalr   $t9
/* 0128 */ swc1   $f14, 0x28($sp)
/* 012C */ lw     $gp, 0x18($sp)
/* 0130 */ lwc1   $f12, 0x24($sp)
/* 0134 */ lwc1   $f0, 0x2C($sp)
/* 0138 */ lw     $v0, GOT_bss($gp)
/* 013C */ lwc1   $f14, 0x28($sp)
/* 0140 */ addiu  $v0, $v0, %lo(bss_11C)
/* 0144 */ lw     $t6, 0x0($v0)
/* 0148 */ swc1   $f12, 0xC($t6)
/* 014C */ lw     $t7, 0x0($v0)
/* 0150 */ swc1   $f14, 0x10($t7)
/* 0154 */ lw     $t8, 0x0($v0)
/* 0158 */ swc1   $f0, 0x14($t8)
/* 015C */ lw     $t9, 0x0($v0)
/* 0160 */ swc1   $f12, 0x18($t9)
/* 0164 */ lw     $t0, 0x0($v0)
/* 0168 */ swc1   $f14, 0x1C($t0)
/* 016C */ lw     $t1, 0x0($v0)
/* 0170 */ swc1   $f0, 0x20($t1)
/* 0174 */ lw     $t2, 0x0($v0)
/* 0178 */ swc1   $f12, 0xA4($t2)
/* 017C */ lw     $t3, 0x0($v0)
/* 0180 */ swc1   $f14, 0xA8($t3)
/* 0184 */ lw     $t4, 0x0($v0)
/* 0188 */ swc1   $f0, 0xAC($t4)
/* 018C */ lw     $t6, 0x0($v0)
/* 0190 */ lw     $t5, 0x20($sp)
/* 0194 */ sw     $t5, 0xA0($t6)
/* 0198 */ lw     $ra, 0x1C($sp)
/* 019C */ jr     $ra
/* 01A0 */ addiu  $sp, $sp, 0x20

# Main function: takes the followed object, runs the camera DLL, sets the camera.
# export 1
glabel camcontrolUpdate
/* 01A4 */ lui    $gp, 0x0
/* 01A8 */ ori    $gp, $gp, 0x0
/* 01AC */ nop
/* 01B0 */ addiu  $sp, $sp, -0x48
/* 01B4 */ sw     $ra, 0x34($sp)
/* 01B8 */ sw     $gp, 0x30($sp)
/* 01BC */ sw     $s1, 0x2C($sp)
/* 01C0 */ sw     $s0, 0x28($sp)
/* 01C4 */ lw     $t9, GOT_menuGetCurrent($gp)
/* 01C8 */ jalr   $t9
/* 01CC */ nop
/* 01D0 */ addiu  $at, $zero, 0x4
/* 01D4 */ bne    $v0, $at, .L1E8
/* 01D8 */ lw     $gp, 0x30($sp)
/* 01DC */ addiu  $t6, $zero, 0x1
/* 01E0 */ b      .L1EC
/* 01E4 */ sb     $t6, 0x3F($sp)
.L1E8:
/* 01E8 */ sb     $zero, 0x3F($sp)
.L1EC:
/* 01EC */ lw     $s1, GOT_bss($gp)
/* 01F0 */ addiu  $s1, $s1, %lo(bss_11C)
/* 01F4 */ lw     $t7, 0x0($s1)
/* 01F8 */ lw     $s0, 0xA0($t7)
/* 01FC */ beql   $s0, $zero, .L56C
/* 0200 */ lw     $ra, 0x34($sp)
/* 0204 */ lw     $t9, GOT_voxSetObject($gp)
/* 0208 */ lw     $a0, 0x30($s0)
/* 020C */ jalr   $t9
/* 0210 */ nop
/* 0214 */ lw     $gp, 0x30($sp)
/* 0218 */ or     $a0, $s0, $zero
/* 021C */ lw     $t9, GOT_text($gp)
/* 0220 */ addiu  $t9, $t9, %lo(camcontrolSaveFocusPos)
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ lw     $gp, 0x30($sp)
/* 0230 */ lw     $a0, 0x0($s1)
/* 0234 */ or     $a1, $s0, $zero
/* 0238 */ lw     $t9, GOT_text($gp)
/* 023C */ addiu  $t9, $t9, %lo(camcontrolAverageSpeed)
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lw     $a2, 0x0($s1)
/* 024C */ lw     $gp, 0x30($sp)
/* 0250 */ addiu  $a3, $s0, 0xC
/* 0254 */ lbu    $t8, 0x117($a2)
/* 0258 */ addiu  $t5, $s0, 0x10
/* 025C */ addiu  $t6, $s0, 0x14
/* 0260 */ beql   $t8, $zero, .L2B8
/* 0264 */ lw     $v0, 0x30($s0)
/* 0268 */ lwc1   $f4, 0xCC($a2)
/* 026C */ swc1   $f4, 0xC($s0)
/* 0270 */ lw     $t9, 0x0($s1)
/* 0274 */ lwc1   $f6, 0xD0($t9)
/* 0278 */ swc1   $f6, 0x10($s0)
/* 027C */ lw     $t0, 0x0($s1)
/* 0280 */ lwc1   $f8, 0xD4($t0)
/* 0284 */ swc1   $f8, 0x14($s0)
/* 0288 */ lw     $t1, 0x0($s1)
/* 028C */ lwc1   $f10, 0xCC($t1)
/* 0290 */ swc1   $f10, 0x18($s0)
/* 0294 */ lw     $t2, 0x0($s1)
/* 0298 */ lwc1   $f16, 0xD0($t2)
/* 029C */ swc1   $f16, 0x1C($s0)
/* 02A0 */ lw     $t3, 0x0($s1)
/* 02A4 */ lwc1   $f18, 0xD4($t3)
/* 02A8 */ swc1   $f18, 0x20($s0)
/* 02AC */ lw     $t4, 0x0($s1)
/* 02B0 */ sb     $zero, 0x117($t4)
/* 02B4 */ lw     $v0, 0x30($s0)
.L2B8:
/* 02B8 */ beqz   $v0, .L2F8
/* 02BC */ nop
/* 02C0 */ lw     $t9, GOT_carrierToWorld($gp)
/* 02C4 */ lwc1   $f12, 0xC($s0)
/* 02C8 */ lwc1   $f14, 0x10($s0)
/* 02CC */ lw     $a2, 0x14($s0)
/* 02D0 */ sw     $v0, 0x18($sp)
/* 02D4 */ sw     $t6, 0x14($sp)
/* 02D8 */ jalr   $t9
/* 02DC */ sw     $t5, 0x10($sp)
/* 02E0 */ lw     $t8, 0x30($s0)
/* 02E4 */ lh     $t7, 0x0($s0)
/* 02E8 */ lw     $gp, 0x30($sp)
/* 02EC */ lh     $t9, 0x0($t8)
/* 02F0 */ addu   $t0, $t7, $t9
/* 02F4 */ sh     $t0, 0x0($s0)
.L2F8:
/* 02F8 */ lw     $t1, GOT_bss($gp)
/* 02FC */ lbu    $t1, %lo(bss_190)($t1)
/* 0300 */ beqz   $t1, .L47C
/* 0304 */ nop
/* 0308 */ lw     $v0, GOT_bss($gp)
/* 030C */ lw     $a2, 0x0($s1)
/* 0310 */ lw     $v0, %lo(bss_194)($v0)
/* 0314 */ slti   $at, $v0, 0x2
/* 0318 */ bnel   $at, $zero, .L380
/* 031C */ mtc1   $zero, $f10
/* 0320 */ mtc1   $v0, $f4
/* 0324 */ lui    $at, 0x3F80
/* 0328 */ mtc1   $at, $f2
/* 032C */ cvt.s.w $f6, $f4
/* 0330 */ mtc1   $zero, $f8
/* 0334 */ div.s  $f0, $f2, $f6
/* 0338 */ c.le.s $f0, $f8
/* 033C */ nop
/* 0340 */ bc1tl  .L35C
/* 0344 */ mov.s  $f0, $f2
/* 0348 */ c.lt.s $f2, $f0
/* 034C */ nop
/* 0350 */ bc1fl  .L360
/* 0354 */ swc1   $f2, 0xE4($a2)
/* 0358 */ mov.s  $f0, $f2
.L35C:
/* 035C */ swc1   $f2, 0xE4($a2)
.L360:
/* 0360 */ lw     $t2, 0x0($s1)
/* 0364 */ lw     $t3, GOT_bss($gp)
/* 0368 */ swc1   $f0, 0xE8($t2)
/* 036C */ lw     $t4, 0x0($s1)
/* 0370 */ lbu    $t3, %lo(bss_198)($t3)
/* 0374 */ b      .L394
/* 0378 */ sb     $t3, 0x119($t4)
/* 037C */ mtc1   $zero, $f10
.L380:
/* 0380 */ lui    $at, 0x3F80
/* 0384 */ mtc1   $at, $f2
/* 0388 */ swc1   $f10, 0xE4($a2)
/* 038C */ lw     $t5, 0x0($s1)
/* 0390 */ sb     $zero, 0x119($t5)
.L394:
/* 0394 */ lw     $a2, 0x0($s1)
/* 0398 */ lwc1   $f16, 0xE4($a2)
/* 039C */ c.eq.s $f2, $f16
/* 03A0 */ nop
/* 03A4 */ bc1f   .L3FC
/* 03A8 */ nop
/* 03AC */ lwc1   $f18, 0xC($a2)
/* 03B0 */ swc1   $f18, 0xFC($a2)
/* 03B4 */ lw     $a2, 0x0($s1)
/* 03B8 */ lwc1   $f4, 0x10($a2)
/* 03BC */ swc1   $f4, 0x100($a2)
/* 03C0 */ lw     $a2, 0x0($s1)
/* 03C4 */ lwc1   $f6, 0x14($a2)
/* 03C8 */ swc1   $f6, 0x104($a2)
/* 03CC */ lw     $a2, 0x0($s1)
/* 03D0 */ lh     $t6, 0x0($a2)
/* 03D4 */ sh     $t6, 0xF6($a2)
/* 03D8 */ lw     $a2, 0x0($s1)
/* 03DC */ lh     $t8, 0x2($a2)
/* 03E0 */ sh     $t8, 0xF8($a2)
/* 03E4 */ lw     $a2, 0x0($s1)
/* 03E8 */ lh     $t7, 0x4($a2)
/* 03EC */ sh     $t7, 0xFA($a2)
/* 03F0 */ lw     $a2, 0x0($s1)
/* 03F4 */ lwc1   $f8, 0xB0($a2)
/* 03F8 */ swc1   $f8, 0x108($a2)
.L3FC:
/* 03FC */ lw     $t9, GOT_bss($gp)
/* 0400 */ lw     $at, GOT_bss($gp)
/* 0404 */ lw     $t0, GOT_bss($gp)
/* 0408 */ lw     $t9, %lo(bss_178)($t9)
/* 040C */ lw     $t1, GOT_bss($gp)
/* 0410 */ lw     $t0, %lo(bss_184)($t0)
/* 0414 */ sw     $t9, %lo(bss_19C)($at)
/* 0418 */ lw     $at, GOT_bss($gp)
/* 041C */ lw     $t9, GOT_text($gp)
/* 0420 */ lw     $a0, GOT_bss($gp)
/* 0424 */ sw     $t0, %lo(bss_1A0)($at)
/* 0428 */ lw     $at, GOT_bss($gp)
/* 042C */ lw     $a1, GOT_bss($gp)
/* 0430 */ lw     $t1, %lo(bss_188)($t1)
/* 0434 */ addiu  $t9, $t9, %lo(camcontrolChangeMode)
/* 0438 */ lhu    $a0, %lo(bss_182)($a0)
/* 043C */ lw     $a1, %lo(bss_18C)($a1)
/* 0440 */ jalr   $t9
/* 0444 */ sw     $t1, %lo(bss_1A4)($at)
/* 0448 */ lw     $gp, 0x30($sp)
/* 044C */ lw     $a0, GOT_bss($gp)
/* 0450 */ lw     $at, GOT_bss($gp)
/* 0454 */ lw     $a0, %lo(bss_18C)($a0)
/* 0458 */ sb     $zero, %lo(bss_190)($at)
/* 045C */ beqz   $a0, .L47C
/* 0460 */ nop
/* 0464 */ lw     $t9, GOT_mmFree($gp)
/* 0468 */ jalr   $t9
/* 046C */ nop
/* 0470 */ lw     $gp, 0x30($sp)
/* 0474 */ lw     $at, GOT_bss($gp)
/* 0478 */ sw     $zero, %lo(bss_18C)($at)
.L47C:
/* 047C */ lw     $v0, GOT_bss($gp)
/* 0480 */ lw     $a2, 0x0($s1)
/* 0484 */ lw     $v0, %lo(bss_174)($v0)
/* 0488 */ beql   $v0, $zero, .L4CC
/* 048C */ lbu    $t4, 0x3F($sp)
/* 0490 */ lw     $t2, 0x4($v0)
/* 0494 */ or     $a0, $a2, $zero
/* 0498 */ lw     $t3, 0x0($t2)
/* 049C */ lw     $t9, 0x8($t3)
/* 04A0 */ jalr   $t9
/* 04A4 */ nop
/* 04A8 */ lw     $gp, 0x30($sp)
/* 04AC */ lw     $a0, 0x0($s1)
/* 04B0 */ lw     $t9, GOT_text($gp)
/* 04B4 */ addiu  $t9, $t9, %lo(camcontrolApply)
/* 04B8 */ jalr   $t9
/* 04BC */ nop
/* 04C0 */ lw     $gp, 0x30($sp)
/* 04C4 */ lw     $a2, 0x0($s1)
/* 04C8 */ lbu    $t4, 0x3F($sp)
.L4CC:
/* 04CC */ bnel   $t4, $zero, .L530
/* 04D0 */ lwc1   $f10, 0xC($a2)
/* 04D4 */ lw     $t5, 0x10C($a2)
/* 04D8 */ bnez   $t5, .L508
/* 04DC */ nop
/* 04E0 */ lw     $t9, GOT_text($gp)
/* 04E4 */ or     $a0, $a2, $zero
/* 04E8 */ or     $a1, $s0, $zero
/* 04EC */ addiu  $t9, $t9, %lo(camcontrolChooseTarget)
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ lw     $t6, 0x0($s1)
/* 04FC */ lw     $gp, 0x30($sp)
/* 0500 */ sw     $v0, 0x110($t6)
/* 0504 */ lw     $a2, 0x0($s1)
.L508:
/* 0508 */ lw     $t8, GOT_bss($gp)
/* 050C */ addiu  $at, $zero, 0x55
/* 0510 */ lw     $t8, %lo(bss_178)($t8)
/* 0514 */ beql   $t8, $at, .L530
/* 0518 */ lwc1   $f10, 0xC($a2)
/* 051C */ lbu    $t7, 0x11B($a2)
/* 0520 */ andi   $t0, $t7, 0xFFFE
/* 0524 */ sb     $t0, 0x11B($a2)
/* 0528 */ lw     $a2, 0x0($s1)
/* 052C */ lwc1   $f10, 0xC($a2)
.L530:
/* 0530 */ lw     $t9, GOT_text($gp)
/* 0534 */ or     $a0, $s0, $zero
/* 0538 */ swc1   $f10, 0xA4($a2)
/* 053C */ lw     $a2, 0x0($s1)
/* 0540 */ addiu  $t9, $t9, %lo(camcontrolRestoreFocusPos)
/* 0544 */ lwc1   $f16, 0x10($a2)
/* 0548 */ swc1   $f16, 0xA8($a2)
/* 054C */ lw     $a2, 0x0($s1)
/* 0550 */ lwc1   $f18, 0x14($a2)
/* 0554 */ swc1   $f18, 0xAC($a2)
/* 0558 */ lw     $t1, 0x0($s1)
/* 055C */ jalr   $t9
/* 0560 */ sb     $zero, 0x11A($t1)
/* 0564 */ lw     $gp, 0x30($sp)
/* 0568 */ lw     $ra, 0x34($sp)
.L56C:
/* 056C */ lw     $s0, 0x28($sp)
/* 0570 */ lw     $s1, 0x2C($sp)
/* 0574 */ jr     $ra
/* 0578 */ addiu  $sp, $sp, 0x48

# Address of the camera record.
# export 2
glabel camcontrolGetState
/* 057C */ lui    $gp, 0x0
/* 0580 */ ori    $gp, $gp, 0x0
/* 0584 */ nop
/* 0588 */ lw     $v0, GOT_bss($gp)
/* 058C */ lw     $v0, %lo(bss_11C)($v0)
/* 0590 */ jr     $ra
/* 0594 */ nop

# Number of the current camera DLL.
# export 3
glabel camcontrolGetMode
/* 0598 */ lui    $gp, 0x0
/* 059C */ ori    $gp, $gp, 0x0
/* 05A0 */ nop
/* 05A4 */ lw     $v0, GOT_bss($gp)
/* 05A8 */ lw     $v0, %lo(bss_178)($v0)
/* 05AC */ jr     $ra
/* 05B0 */ nop

# List entry of the current camera DLL.
# export 4
glabel camcontrolGetEntry
/* 05B4 */ lui    $gp, 0x0
/* 05B8 */ ori    $gp, $gp, 0x0
/* 05BC */ nop
/* 05C0 */ lw     $v0, GOT_bss($gp)
/* 05C4 */ lw     $v0, %lo(bss_174)($v0)
/* 05C8 */ jr     $ra
/* 05CC */ nop

# List entry of the normal camera, DLL 0x54, or 0.
# export 5
glabel camcontrolFindNormal
/* 05D0 */ lui    $gp, 0x0
/* 05D4 */ ori    $gp, $gp, 0x0
/* 05D8 */ nop
/* 05DC */ lw     $v1, GOT_bss($gp)
/* 05E0 */ or     $v0, $zero, $zero
/* 05E4 */ lbu    $v1, %lo(bss_170)($v1)
/* 05E8 */ blezl  $v1, .L628
/* 05EC */ or     $v0, $zero, $zero
/* 05F0 */ lw     $a0, GOT_bss($gp)
/* 05F4 */ addiu  $a2, $zero, 0x54
/* 05F8 */ addiu  $a0, $a0, %lo(bss_120)
.L5FC:
/* 05FC */ lw     $a1, 0x0($a0)
/* 0600 */ addiu  $v0, $v0, 0x1
/* 0604 */ slt    $at, $v0, $v1
/* 0608 */ lhu    $t6, 0x0($a1)
/* 060C */ bne    $a2, $t6, .L61C
/* 0610 */ nop
/* 0614 */ jr     $ra
/* 0618 */ or     $v0, $a1, $zero
.L61C:
/* 061C */ bnez   $at, .L5FC
/* 0620 */ addiu  $a0, $a0, 0x4
/* 0624 */ or     $v0, $zero, $zero
.L628:
/* 0628 */ jr     $ra
/* 062C */ nop

# Asks for another camera DLL with its settings and a time for the change.
# export 6
glabel camcontrolSetMode
/* 0630 */ lui    $gp, 0x0
/* 0634 */ ori    $gp, $gp, 0x0
/* 0638 */ nop
/* 063C */ addiu  $sp, $sp, -0x28
/* 0640 */ lw     $v1, GOT_bss($gp)
/* 0644 */ sw     $ra, 0x1C($sp)
/* 0648 */ sw     $gp, 0x18($sp)
/* 064C */ sw     $a0, 0x28($sp)
/* 0650 */ sw     $a1, 0x2C($sp)
/* 0654 */ sw     $a2, 0x30($sp)
/* 0658 */ sw     $a3, 0x34($sp)
/* 065C */ addiu  $v1, $v1, %lo(bss_18C)
/* 0660 */ lw     $t6, 0x0($v1)
/* 0664 */ beqz   $t6, .L694
/* 0668 */ sw     $t6, 0x24($sp)
/* 066C */ lw     $t9, GOT_mmFree($gp)
/* 0670 */ or     $a0, $t6, $zero
/* 0674 */ jalr   $t9
/* 0678 */ nop
/* 067C */ lw     $gp, 0x18($sp)
/* 0680 */ lw     $v1, GOT_bss($gp)
/* 0684 */ lw     $at, GOT_bss($gp)
/* 0688 */ addiu  $v1, $v1, %lo(bss_18C)
/* 068C */ sw     $zero, 0x0($v1)
/* 0690 */ sb     $zero, %lo(bss_190)($at)
.L694:
/* 0694 */ lw     $t8, 0x28($sp)
/* 0698 */ lw     $at, GOT_bss($gp)
/* 069C */ lw     $t0, 0x38($sp)
/* 06A0 */ lw     $t9, 0x3C($sp)
/* 06A4 */ sw     $t8, %lo(bss_180)($at)
/* 06A8 */ lw     $at, GOT_bss($gp)
/* 06AC */ beqz   $t0, .L6F8
/* 06B0 */ sw     $t9, %lo(bss_194)($at)
/* 06B4 */ lw     $t9, GOT_mmAlloc($gp)
/* 06B8 */ lw     $a0, 0x34($sp)
/* 06BC */ addiu  $a1, $zero, 0xF
/* 06C0 */ jalr   $t9
/* 06C4 */ or     $a2, $zero, $zero
/* 06C8 */ lw     $gp, 0x18($sp)
/* 06CC */ lw     $a0, 0x38($sp)
/* 06D0 */ or     $a1, $v0, $zero
/* 06D4 */ lw     $v1, GOT_bss($gp)
/* 06D8 */ lw     $a2, 0x34($sp)
/* 06DC */ addiu  $v1, $v1, %lo(bss_18C)
/* 06E0 */ sw     $v0, 0x0($v1)
/* 06E4 */ lw     $t9, GOT_bcopy($gp)
/* 06E8 */ jalr   $t9
/* 06EC */ nop
/* 06F0 */ b      .L6FC
/* 06F4 */ lw     $gp, 0x18($sp)
.L6F8:
/* 06F8 */ sw     $zero, 0x0($v1)
.L6FC:
/* 06FC */ lw     $t1, 0x2C($sp)
/* 0700 */ lw     $at, GOT_bss($gp)
/* 0704 */ lw     $t2, 0x30($sp)
/* 0708 */ addiu  $t3, $zero, 0x1
/* 070C */ sb     $t1, %lo(bss_192)($at)
/* 0710 */ lw     $at, GOT_bss($gp)
/* 0714 */ lbu    $t4, 0x43($sp)
/* 0718 */ lw     $ra, 0x1C($sp)
/* 071C */ sb     $t2, %lo(bss_191)($at)
/* 0720 */ lw     $at, GOT_bss($gp)
/* 0724 */ sb     $t3, %lo(bss_190)($at)
/* 0728 */ lw     $at, GOT_bss($gp)
/* 072C */ sb     $t4, %lo(bss_198)($at)
/* 0730 */ jr     $ra
/* 0734 */ addiu  $sp, $sp, 0x28

# Asks for the camera DLL that was kept before.
# export 26
glabel camcontrolRestoreMode
/* 0738 */ lui    $gp, 0x0
/* 073C */ ori    $gp, $gp, 0x0
/* 0740 */ nop
/* 0744 */ addiu  $sp, $sp, -0x38
/* 0748 */ sw     $ra, 0x2C($sp)
/* 074C */ sw     $gp, 0x28($sp)
/* 0750 */ sw     $a0, 0x38($sp)
/* 0754 */ sw     $a1, 0x3C($sp)
/* 0758 */ lw     $t6, GOT_bss($gp)
/* 075C */ addiu  $at, $zero, -0x1
/* 0760 */ or     $a3, $zero, $zero
/* 0764 */ lw     $t6, %lo(bss_19C)($t6)
/* 0768 */ beq    $t6, $at, .L7A4
/* 076C */ sw     $t6, 0x34($sp)
/* 0770 */ lw     $t9, GOT_camcontrolSetMode($gp)
/* 0774 */ lw     $a1, GOT_bss($gp)
/* 0778 */ lw     $a2, GOT_bss($gp)
/* 077C */ lw     $t7, 0x38($sp)
/* 0780 */ lbu    $t8, 0x3F($sp)
/* 0784 */ or     $a0, $t6, $zero
/* 0788 */ sw     $zero, 0x10($sp)
/* 078C */ lw     $a1, %lo(bss_1A0)($a1)
/* 0790 */ lw     $a2, %lo(bss_1A4)($a2)
/* 0794 */ sw     $t7, 0x14($sp)
/* 0798 */ jalr   $t9
/* 079C */ sw     $t8, 0x18($sp)
/* 07A0 */ lw     $gp, 0x28($sp)
.L7A4:
/* 07A4 */ lw     $ra, 0x2C($sp)
/* 07A8 */ addiu  $sp, $sp, 0x38
/* 07AC */ jr     $ra
/* 07B0 */ nop

# Calls export 3 of the current camera DLL.
# export 22
glabel camcontrolCallExport3
/* 07B4 */ lui    $gp, 0x0
/* 07B8 */ ori    $gp, $gp, 0x0
/* 07BC */ nop
/* 07C0 */ addiu  $sp, $sp, -0x20
/* 07C4 */ sw     $ra, 0x1C($sp)
/* 07C8 */ sw     $gp, 0x18($sp)
/* 07CC */ lw     $v0, GOT_bss($gp)
/* 07D0 */ lw     $v0, %lo(bss_174)($v0)
/* 07D4 */ beql   $v0, $zero, .L7F8
/* 07D8 */ lw     $ra, 0x1C($sp)
/* 07DC */ lw     $t6, 0x4($v0)
/* 07E0 */ lw     $t7, 0x0($t6)
/* 07E4 */ lw     $t9, 0x10($t7)
/* 07E8 */ jalr   $t9
/* 07EC */ nop
/* 07F0 */ lw     $gp, 0x18($sp)
/* 07F4 */ lw     $ra, 0x1C($sp)
.L7F8:
/* 07F8 */ addiu  $sp, $sp, 0x20
/* 07FC */ jr     $ra
/* 0800 */ nop

# Reads a 16 byte record from CAMACTIONS (file 0xB).
# export 7
glabel camcontrolLoadAction
/* 0804 */ lui    $gp, 0x0
/* 0808 */ ori    $gp, $gp, 0x0
/* 080C */ nop
/* 0810 */ addiu  $sp, $sp, -0x28
/* 0814 */ sw     $ra, 0x1C($sp)
/* 0818 */ sw     $gp, 0x18($sp)
/* 081C */ or     $a3, $a0, $zero
/* 0820 */ bnez   $a3, .L830
/* 0824 */ addiu  $a0, $zero, 0x10
/* 0828 */ b      .L878
/* 082C */ or     $v0, $zero, $zero
.L830:
/* 0830 */ lw     $t9, GOT_mmAlloc($gp)
/* 0834 */ addiu  $a3, $a3, -0x1
/* 0838 */ sw     $a3, 0x28($sp)
/* 083C */ addiu  $a1, $zero, 0xF
/* 0840 */ jalr   $t9
/* 0844 */ or     $a2, $zero, $zero
/* 0848 */ lw     $gp, 0x18($sp)
/* 084C */ lw     $a2, 0x28($sp)
/* 0850 */ sw     $v0, 0x24($sp)
/* 0854 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 0858 */ sll    $t6, $a2, 4
/* 085C */ or     $a2, $t6, $zero
/* 0860 */ or     $a0, $v0, $zero
/* 0864 */ addiu  $a1, $zero, 0xB
/* 0868 */ jalr   $t9
/* 086C */ addiu  $a3, $zero, 0x10
/* 0870 */ lw     $gp, 0x18($sp)
/* 0874 */ lw     $v0, 0x24($sp)
.L878:
/* 0878 */ lw     $ra, 0x1C($sp)
/* 087C */ addiu  $sp, $sp, 0x28
/* 0880 */ jr     $ra
/* 0884 */ nop

# Starts a camera by type and number, or by a record of file 0xB.
# export 8
glabel camcontrolStartAction
/* 0888 */ lui    $gp, 0x0
/* 088C */ ori    $gp, $gp, 0x0
/* 0890 */ nop
/* 0894 */ addiu  $sp, $sp, -0x58
/* 0898 */ sw     $ra, 0x2C($sp)
/* 089C */ sw     $gp, 0x28($sp)
/* 08A0 */ sw     $a1, 0x5C($sp)
/* 08A4 */ sltiu  $at, $a0, 0x5
/* 08A8 */ beql   $at, $zero, .L9D4
/* 08AC */ lw     $t4, 0x5C($sp)
/* 08B0 */ lw     $at, GOT_ro($gp)
/* 08B4 */ sll    $t6, $a0, 2
/* 08B8 */ addu   $at, $at, $t6
/* 08BC */ lw     $t6, %lo(jtbl_0)($at)
/* 08C0 */ addu   $t6, $t6, $gp
/* 08C4 */ jr     $t6
/* 08C8 */ nop
.L8CC:
/* 08CC */ lw     $t7, 0x5C($sp)
/* 08D0 */ addiu  $t0, $sp, 0x50
/* 08D4 */ addiu  $t1, $zero, 0x78
/* 08D8 */ andi   $t9, $t7, 0x80
/* 08DC */ sb     $t9, 0x54($sp)
/* 08E0 */ lw     $t9, GOT_camcontrolSetMode($gp)
/* 08E4 */ addiu  $t2, $zero, 0xFF
/* 08E8 */ andi   $t8, $t7, 0x7F
/* 08EC */ sw     $t8, 0x50($sp)
/* 08F0 */ sw     $t2, 0x18($sp)
/* 08F4 */ sw     $t1, 0x14($sp)
/* 08F8 */ sw     $t0, 0x10($sp)
/* 08FC */ addiu  $a0, $zero, 0x5A
/* 0900 */ addiu  $a1, $zero, 0x1
/* 0904 */ or     $a2, $zero, $zero
/* 0908 */ jalr   $t9
/* 090C */ addiu  $a3, $zero, 0x8
/* 0910 */ b      .LAF8
/* 0914 */ lw     $gp, 0x28($sp)
.L918:
/* 0918 */ lw     $t3, 0x5C($sp)
/* 091C */ lw     $t9, GOT_camcontrolSetMode($gp)
/* 0920 */ addiu  $t6, $sp, 0x48
/* 0924 */ addiu  $t8, $zero, 0x78
/* 0928 */ addiu  $t7, $zero, 0xFF
/* 092C */ andi   $t4, $t3, 0x7F
/* 0930 */ andi   $t5, $t3, 0x80
/* 0934 */ sw     $t4, 0x48($sp)
/* 0938 */ sb     $t5, 0x4C($sp)
/* 093C */ sw     $t7, 0x18($sp)
/* 0940 */ sw     $t8, 0x14($sp)
/* 0944 */ sw     $t6, 0x10($sp)
/* 0948 */ addiu  $a0, $zero, 0x59
/* 094C */ addiu  $a1, $zero, 0x1
/* 0950 */ or     $a2, $zero, $zero
/* 0954 */ jalr   $t9
/* 0958 */ addiu  $a3, $zero, 0x8
/* 095C */ b      .LAF8
/* 0960 */ lw     $gp, 0x28($sp)
.L964:
/* 0964 */ addiu  $t9, $zero, 0x78
/* 0968 */ sw     $t9, 0x14($sp)
/* 096C */ lw     $t9, GOT_camcontrolSetMode($gp)
/* 0970 */ addiu  $t0, $zero, 0xFF
/* 0974 */ sw     $t0, 0x18($sp)
/* 0978 */ addiu  $a0, $zero, 0x54
/* 097C */ or     $a1, $zero, $zero
/* 0980 */ addiu  $a2, $zero, 0x1
/* 0984 */ or     $a3, $zero, $zero
/* 0988 */ jalr   $t9
/* 098C */ sw     $zero, 0x10($sp)
/* 0990 */ b      .LAF8
/* 0994 */ lw     $gp, 0x28($sp)
.L998:
/* 0998 */ lw     $t9, GOT_camcontrolSetMode($gp)
/* 099C */ lw     $a0, 0x5C($sp)
/* 09A0 */ addiu  $t1, $zero, 0x78
/* 09A4 */ addiu  $t2, $zero, 0xFF
/* 09A8 */ sw     $t2, 0x18($sp)
/* 09AC */ sw     $t1, 0x14($sp)
/* 09B0 */ addiu  $a1, $zero, 0x1
/* 09B4 */ or     $a2, $zero, $zero
/* 09B8 */ or     $a3, $zero, $zero
/* 09BC */ sw     $zero, 0x10($sp)
/* 09C0 */ jalr   $t9
/* 09C4 */ addiu  $a0, $a0, 0x54
/* 09C8 */ b      .LAF8
/* 09CC */ lw     $gp, 0x28($sp)
.L9D0:
/* 09D0 */ lw     $t4, 0x5C($sp)
.L9D4:
/* 09D4 */ beql   $t4, $zero, .L9F8
/* 09D8 */ lw     $t3, 0x44($sp)
/* 09DC */ lw     $t9, GOT_camcontrolLoadAction($gp)
/* 09E0 */ or     $a0, $t4, $zero
/* 09E4 */ jalr   $t9
/* 09E8 */ nop
/* 09EC */ lw     $gp, 0x28($sp)
/* 09F0 */ sw     $v0, 0x44($sp)
/* 09F4 */ lw     $t3, 0x44($sp)
.L9F8:
/* 09F8 */ beql   $t3, $zero, .LAFC
/* 09FC */ lw     $ra, 0x2C($sp)
/* 0A00 */ lw     $t5, GOT_gDLL_gameplay($gp)
/* 0A04 */ lw     $t5, 0x0($t5)
/* 0A08 */ lw     $t6, 0x0($t5)
/* 0A0C */ lw     $t9, 0x98($t6)  # gDLL_gameplay[37]
/* 0A10 */ jalr   $t9
/* 0A14 */ nop
/* 0A18 */ lw     $gp, 0x28($sp)
/* 0A1C */ lw     $t8, 0x5C($sp)
/* 0A20 */ addiu  $at, $zero, 0x5B
/* 0A24 */ lw     $v1, GOT_bss($gp)
/* 0A28 */ sh     $t8, 0x12($v0)
/* 0A2C */ lw     $v1, %lo(bss_178)($v1)
/* 0A30 */ beq    $v1, $at, .LA40
/* 0A34 */ addiu  $at, $zero, 0x5E
/* 0A38 */ bnel   $v1, $at, .LA78
/* 0A3C */ lw     $v1, 0x44($sp)
.LA40:
/* 0A40 */ lw     $t9, GOT_camcontrolFindNormal($gp)
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ lw     $t7, 0x4($v0)
/* 0A50 */ lw     $gp, 0x28($sp)
/* 0A54 */ lw     $a0, 0x44($sp)
/* 0A58 */ lw     $t0, 0x0($t7)
/* 0A5C */ addiu  $a1, $zero, 0x10
/* 0A60 */ lw     $t9, 0x10($t0)
/* 0A64 */ jalr   $t9
/* 0A68 */ nop
/* 0A6C */ b      .LAE4
/* 0A70 */ lw     $gp, 0x28($sp)
/* 0A74 */ lw     $v1, 0x44($sp)
.LA78:
/* 0A78 */ addiu  $at, $zero, 0x1
/* 0A7C */ addiu  $a0, $zero, 0x54
/* 0A80 */ lb     $v0, 0x0($v1)
/* 0A84 */ or     $a1, $zero, $zero
/* 0A88 */ addiu  $a2, $zero, 0x2
/* 0A8C */ beqz   $v0, .LA9C
/* 0A90 */ addiu  $a3, $zero, 0x10
/* 0A94 */ beq    $v0, $at, .LABC
/* 0A98 */ addiu  $t2, $zero, 0xFF
.LA9C:
/* 0A9C */ lw     $t9, GOT_camcontrolSetMode($gp)
/* 0AA0 */ addiu  $t1, $zero, 0xFF
/* 0AA4 */ sw     $t1, 0x18($sp)
/* 0AA8 */ sw     $v1, 0x10($sp)
/* 0AAC */ jalr   $t9
/* 0AB0 */ sw     $zero, 0x14($sp)
/* 0AB4 */ b      .LAE4
/* 0AB8 */ lw     $gp, 0x28($sp)
.LABC:
/* 0ABC */ lw     $t9, GOT_camcontrolSetMode($gp)
/* 0AC0 */ addiu  $a0, $zero, 0x5D
/* 0AC4 */ addiu  $a1, $zero, 0x1
/* 0AC8 */ addiu  $a2, $zero, 0x2
/* 0ACC */ addiu  $a3, $zero, 0x10
/* 0AD0 */ sw     $v1, 0x10($sp)
/* 0AD4 */ sw     $zero, 0x14($sp)
/* 0AD8 */ jalr   $t9
/* 0ADC */ sw     $t2, 0x18($sp)
/* 0AE0 */ lw     $gp, 0x28($sp)
.LAE4:
/* 0AE4 */ lw     $t9, GOT_mmFree($gp)
/* 0AE8 */ lw     $a0, 0x44($sp)
/* 0AEC */ jalr   $t9
/* 0AF0 */ nop
/* 0AF4 */ lw     $gp, 0x28($sp)
.LAF8:
/* 0AF8 */ lw     $ra, 0x2C($sp)
.LAFC:
/* 0AFC */ addiu  $sp, $sp, 0x58
/* 0B00 */ jr     $ra
/* 0B04 */ nop

# Sets the object that the camera follows.
# export 9
glabel camcontrolSetFocus
/* 0B08 */ lui    $gp, 0x0
/* 0B0C */ ori    $gp, $gp, 0x0
/* 0B10 */ nop
/* 0B14 */ sw     $a1, 0x4($sp)
/* 0B18 */ lw     $v0, GOT_bss($gp)
/* 0B1C */ lw     $v0, %lo(bss_11C)($v0)
/* 0B20 */ lw     $t6, 0xA0($v0)
/* 0B24 */ beq    $a0, $t6, .LB30
/* 0B28 */ nop
/* 0B2C */ sw     $a0, 0xA0($v0)
.LB30:
/* 0B30 */ jr     $ra
/* 0B34 */ nop

# Position used in place of that of the followed object in the next frame.
# export 10
glabel camcontrolSetFocusPos
/* 0B38 */ lui    $gp, 0x0
/* 0B3C */ ori    $gp, $gp, 0x0
/* 0B40 */ nop
/* 0B44 */ lw     $v0, GOT_bss($gp)
/* 0B48 */ sw     $a2, 0x8($sp)
/* 0B4C */ addiu  $v0, $v0, %lo(bss_11C)
/* 0B50 */ lw     $t7, 0x0($v0)
/* 0B54 */ addiu  $t6, $zero, 0x1
/* 0B58 */ sb     $t6, 0x117($t7)
/* 0B5C */ lw     $t8, 0x0($v0)
/* 0B60 */ swc1   $f12, 0xCC($t8)
/* 0B64 */ lw     $t9, 0x0($v0)
/* 0B68 */ swc1   $f14, 0xD0($t9)
/* 0B6C */ lw     $t0, 0x0($v0)
/* 0B70 */ lwc1   $f4, 0x8($sp)
/* 0B74 */ swc1   $f4, 0xD4($t0)
/* 0B78 */ jr     $ra
/* 0B7C */ nop

# Adds to the camera position.
# export 11
glabel camcontrolMove
/* 0B80 */ lui    $gp, 0x0
/* 0B84 */ ori    $gp, $gp, 0x0
/* 0B88 */ nop
/* 0B8C */ lw     $v1, GOT_bss($gp)
/* 0B90 */ sw     $a2, 0x8($sp)
/* 0B94 */ addiu  $v1, $v1, %lo(bss_11C)
/* 0B98 */ lw     $v0, 0x0($v1)
/* 0B9C */ lwc1   $f4, 0xC($v0)
/* 0BA0 */ add.s  $f6, $f4, $f12
/* 0BA4 */ swc1   $f6, 0xC($v0)
/* 0BA8 */ lw     $v0, 0x0($v1)
/* 0BAC */ lwc1   $f8, 0x10($v0)
/* 0BB0 */ add.s  $f10, $f8, $f14
/* 0BB4 */ swc1   $f10, 0x10($v0)
/* 0BB8 */ lw     $v0, 0x0($v1)
/* 0BBC */ lwc1   $f18, 0x8($sp)
/* 0BC0 */ lwc1   $f16, 0x14($v0)
/* 0BC4 */ add.s  $f4, $f16, $f18
/* 0BC8 */ swc1   $f4, 0x14($v0)
/* 0BCC */ jr     $ra
/* 0BD0 */ nop

# Fills a speed record from a distance and the smallest and largest speed.
# export 12
glabel camcontrolStartSpeedCurve
/* 0BD4 */ lui    $gp, 0x0
/* 0BD8 */ ori    $gp, $gp, 0x0
/* 0BDC */ nop
/* 0BE0 */ mtc1   $a2, $f14
/* 0BE4 */ sw     $a3, 0xC($sp)
/* 0BE8 */ div.s  $f0, $f12, $f14
/* 0BEC */ lwc1   $f4, 0xC($sp)
/* 0BF0 */ mtc1   $zero, $f8
/* 0BF4 */ c.lt.s $f0, $f4
/* 0BF8 */ nop
/* 0BFC */ bc1fl  .LC0C
/* 0C00 */ swc1   $f0, 0x0($a1)
/* 0C04 */ mov.s  $f0, $f4
/* 0C08 */ swc1   $f0, 0x0($a1)
.LC0C:
/* 0C0C */ lwc1   $f6, 0x10($sp)
/* 0C10 */ swc1   $f8, 0x8($a1)
/* 0C14 */ swc1   $f6, 0x4($a1)
/* 0C18 */ lwc1   $f10, 0x14($sp)
/* 0C1C */ swc1   $f10, 0xC($a1)
/* 0C20 */ jr     $ra
/* 0C24 */ nop

# Distance of the camera from the followed object on each axis and on the ground.
# export 13
glabel camcontrolGetOffset
/* 0C28 */ lui    $gp, 0x0
/* 0C2C */ ori    $gp, $gp, 0x0
/* 0C30 */ nop
/* 0C34 */ addiu  $sp, $sp, -0x20
/* 0C38 */ sw     $s0, 0x14($sp)
/* 0C3C */ lw     $s0, 0x30($sp)
/* 0C40 */ sw     $ra, 0x1C($sp)
/* 0C44 */ sw     $gp, 0x18($sp)
/* 0C48 */ lw     $t6, GOT_bss($gp)
/* 0C4C */ lwc1   $f4, 0xC($a0)
/* 0C50 */ lw     $t6, %lo(bss_11C)($t6)
/* 0C54 */ lw     $v0, 0xA0($t6)
/* 0C58 */ lwc1   $f6, 0xC($v0)
/* 0C5C */ sub.s  $f8, $f4, $f6
/* 0C60 */ swc1   $f8, 0x0($a1)
/* 0C64 */ lwc1   $f16, 0x34($sp)
/* 0C68 */ lwc1   $f10, 0x10($v0)
/* 0C6C */ lwc1   $f4, 0x10($a0)
/* 0C70 */ add.s  $f18, $f10, $f16
/* 0C74 */ sub.s  $f6, $f4, $f18
/* 0C78 */ swc1   $f6, 0x0($a2)
/* 0C7C */ lwc1   $f8, 0x14($a0)
/* 0C80 */ lwc1   $f10, 0x14($v0)
/* 0C84 */ sub.s  $f16, $f8, $f10
/* 0C88 */ beqz   $s0, .LCFC
/* 0C8C */ swc1   $f16, 0x0($a3)
/* 0C90 */ lwc1   $f0, 0x0($a3)
/* 0C94 */ lwc1   $f2, 0x0($a1)
/* 0C98 */ mtc1   $zero, $f8
/* 0C9C */ mul.s  $f4, $f0, $f0
/* 0CA0 */ nop
/* 0CA4 */ mul.s  $f18, $f2, $f2
/* 0CA8 */ add.s  $f6, $f4, $f18
/* 0CAC */ swc1   $f6, 0x0($s0)
/* 0CB0 */ lwc1   $f12, 0x0($s0)
/* 0CB4 */ c.lt.s $f8, $f12
/* 0CB8 */ nop
/* 0CBC */ bc1f   .LCDC
/* 0CC0 */ nop
/* 0CC4 */ lw     $t9, GOT_sqrtf($gp)
/* 0CC8 */ jalr   $t9
/* 0CCC */ nop
/* 0CD0 */ lw     $gp, 0x18($sp)
/* 0CD4 */ swc1   $f0, 0x0($s0)
/* 0CD8 */ lwc1   $f12, 0x0($s0)
.LCDC:
/* 0CDC */ lui    $at, 0x40A0
/* 0CE0 */ mtc1   $at, $f0
/* 0CE4 */ nop
/* 0CE8 */ c.lt.s $f12, $f0
/* 0CEC */ nop
/* 0CF0 */ bc1fl  .LD00
/* 0CF4 */ lw     $ra, 0x1C($sp)
/* 0CF8 */ swc1   $f0, 0x0($s0)
.LCFC:
/* 0CFC */ lw     $ra, 0x1C($sp)
.LD00:
/* 0D00 */ lw     $s0, 0x14($sp)
/* 0D04 */ addiu  $sp, $sp, 0x20
/* 0D08 */ jr     $ra
/* 0D0C */ nop

# Object that the player is locked on to.
# export 14
glabel camcontrolGetLocked
/* 0D10 */ lui    $gp, 0x0
/* 0D14 */ ori    $gp, $gp, 0x0
/* 0D18 */ nop
/* 0D1C */ lw     $t6, GOT_bss($gp)
/* 0D20 */ lw     $t6, %lo(bss_11C)($t6)
/* 0D24 */ lw     $v0, 0x10C($t6)
/* 0D28 */ jr     $ra
/* 0D2C */ nop

# Object that the target marker is on.
# export 15
glabel camcontrolGetTarget
/* 0D30 */ lui    $gp, 0x0
/* 0D34 */ ori    $gp, $gp, 0x0
/* 0D38 */ nop
/* 0D3C */ lw     $t6, GOT_bss($gp)
/* 0D40 */ lw     $t6, %lo(bss_11C)($t6)
/* 0D44 */ lw     $v0, 0x110($t6)
/* 0D48 */ jr     $ra
/* 0D4C */ nop

# Sets both the lock and the target object.
# export 17
glabel camcontrolSetTarget
/* 0D50 */ lui    $gp, 0x0
/* 0D54 */ ori    $gp, $gp, 0x0
/* 0D58 */ nop
/* 0D5C */ lw     $v0, GOT_bss($gp)
/* 0D60 */ addiu  $v0, $v0, %lo(bss_11C)
/* 0D64 */ lw     $t6, 0x0($v0)
/* 0D68 */ sw     $a0, 0x10C($t6)
/* 0D6C */ lw     $t7, 0x0($v0)
/* 0D70 */ sw     $a0, 0x110($t7)
/* 0D74 */ jr     $ra
/* 0D78 */ nop

# Is a change between two cameras still running?
# export 18
glabel camcontrolIsBlending
/* 0D7C */ lui    $gp, 0x0
/* 0D80 */ ori    $gp, $gp, 0x0
/* 0D84 */ nop
/* 0D88 */ lw     $t6, GOT_bss($gp)
/* 0D8C */ mtc1   $zero, $f4
/* 0D90 */ or     $v0, $zero, $zero
/* 0D94 */ lw     $t6, %lo(bss_11C)($t6)
/* 0D98 */ lwc1   $f6, 0xE4($t6)
/* 0D9C */ c.lt.s $f4, $f6
/* 0DA0 */ nop
/* 0DA4 */ bc1f   .LDB0
/* 0DA8 */ nop
/* 0DAC */ addiu  $v0, $zero, 0x1
.LDB0:
/* 0DB0 */ jr     $ra
/* 0DB4 */ nop

# Chooses, locks and releases the target and moves its marker.
# export 19
glabel camcontrolUpdateTarget
/* 0DB8 */ lui    $gp, 0x0
/* 0DBC */ ori    $gp, $gp, 0x0
/* 0DC0 */ nop
/* 0DC4 */ addiu  $sp, $sp, -0x40
/* 0DC8 */ sw     $ra, 0x2C($sp)
/* 0DCC */ sw     $gp, 0x28($sp)
/* 0DD0 */ sw     $s0, 0x24($sp)
/* 0DD4 */ lw     $t6, GOT_bss($gp)
/* 0DD8 */ lw     $t1, GOT_bss($gp)
/* 0DDC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0DE0 */ lw     $t6, %lo(bss_11C)($t6)
/* 0DE4 */ lw     $t1, %lo(bss_1D0)($t1)
/* 0DE8 */ lw     $s0, 0x110($t6)
/* 0DEC */ jalr   $t9
/* 0DF0 */ sw     $t1, 0x38($sp)
/* 0DF4 */ lw     $gp, 0x28($sp)
/* 0DF8 */ sw     $v0, 0x34($sp)
/* 0DFC */ lw     $t9, GOT_menuGetCurrent($gp)
/* 0E00 */ jalr   $t9
/* 0E04 */ nop
/* 0E08 */ addiu  $at, $zero, 0x4
/* 0E0C */ lw     $gp, 0x28($sp)
/* 0E10 */ lw     $a0, 0x34($sp)
/* 0E14 */ beq    $v0, $at, .L13F4
/* 0E18 */ lw     $t1, 0x38($sp)
/* 0E1C */ lw     $a2, GOT_bss($gp)
/* 0E20 */ addiu  $a2, $a2, %lo(bss_11C)
/* 0E24 */ lw     $v0, 0x0($a2)
/* 0E28 */ lbu    $t7, 0x11B($v0)
/* 0E2C */ andi   $t8, $t7, 0xFFFB
/* 0E30 */ beqz   $a0, .LE48
/* 0E34 */ sb     $t8, 0x11B($v0)
/* 0E38 */ lhu    $t9, 0xB0($a0)
/* 0E3C */ andi   $t4, $t9, 0x1000
/* 0E40 */ beqz   $t4, .LE58
/* 0E44 */ nop
.LE48:
/* 0E48 */ lw     $t0, GOT_bss($gp)
/* 0E4C */ addiu  $t0, $t0, %lo(bss_1CA)
/* 0E50 */ b      .L13F4
/* 0E54 */ sb     $zero, 0x0($t0)
.LE58:
/* 0E58 */ beqz   $s0, .LFEC
/* 0E5C */ nop
/* 0E60 */ lbu    $v0, 0xD4($s0)
/* 0E64 */ lw     $t5, 0x78($s0)
/* 0E68 */ lw     $t4, 0x74($s0)
/* 0E6C */ sll    $t6, $v0, 2
/* 0E70 */ addu   $t6, $t6, $v0
/* 0E74 */ addu   $t7, $t5, $t6
/* 0E78 */ lbu    $t8, 0x0($t7)
/* 0E7C */ sll    $t5, $v0, 2
/* 0E80 */ subu   $t5, $t5, $v0
/* 0E84 */ sll    $t9, $t8, 2
/* 0E88 */ mtc1   $t9, $f4
/* 0E8C */ sll    $t5, $t5, 3
/* 0E90 */ addu   $a1, $t4, $t5
/* 0E94 */ cvt.s.w $f0, $f4
/* 0E98 */ lwc1   $f8, 0xC($a1)
/* 0E9C */ lwc1   $f6, 0x18($a0)
/* 0EA0 */ lbu    $v1, 0xAF($s0)
/* 0EA4 */ lwc1   $f16, 0x14($a1)
/* 0EA8 */ sub.s  $f12, $f6, $f8
/* 0EAC */ mul.s  $f0, $f0, $f0
/* 0EB0 */ lwc1   $f10, 0x20($a0)
/* 0EB4 */ andi   $t6, $v1, 0x80
/* 0EB8 */ mul.s  $f6, $f12, $f12
/* 0EBC */ beqz   $t6, .LED0
/* 0EC0 */ sub.s  $f14, $f10, $f16
/* 0EC4 */ mtc1   $zero, $f2
/* 0EC8 */ b      .LEDC
/* 0ECC */ nop
.LED0:
/* 0ED0 */ lwc1   $f18, 0x1C($a0)
/* 0ED4 */ lwc1   $f4, 0x10($a1)
/* 0ED8 */ sub.s  $f2, $f18, $f4
.LEDC:
/* 0EDC */ mul.s  $f8, $f14, $f14
/* 0EE0 */ lui    $at, 0xC2C8
/* 0EE4 */ add.s  $f10, $f6, $f8
/* 0EE8 */ c.lt.s $f10, $f0
/* 0EEC */ nop
/* 0EF0 */ bc1fl  .LF44
/* 0EF4 */ andi   $t4, $v1, 0x4
/* 0EF8 */ mtc1   $at, $f16
/* 0EFC */ lui    $at, 0x42C8
/* 0F00 */ c.lt.s $f16, $f2
/* 0F04 */ nop
/* 0F08 */ bc1fl  .LF44
/* 0F0C */ andi   $t4, $v1, 0x4
/* 0F10 */ mtc1   $at, $f18
/* 0F14 */ ori    $t7, $v1, 0x4
/* 0F18 */ c.lt.s $f2, $f18
/* 0F1C */ nop
/* 0F20 */ bc1fl  .LF44
/* 0F24 */ andi   $t4, $v1, 0x4
/* 0F28 */ sb     $t7, 0xAF($s0)
/* 0F2C */ lw     $v0, 0x0($a2)
/* 0F30 */ lbu    $t8, 0x11B($v0)
/* 0F34 */ ori    $t9, $t8, 0x4
/* 0F38 */ sb     $t9, 0x11B($v0)
/* 0F3C */ lbu    $v1, 0xAF($s0)
/* 0F40 */ andi   $t4, $v1, 0x4
.LF44:
/* 0F44 */ beqz   $t4, .LFEC
/* 0F48 */ andi   $t5, $v1, 0x10
/* 0F4C */ bnez   $t5, .LF88
/* 0F50 */ nop
/* 0F54 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0F58 */ or     $a0, $zero, $zero
/* 0F5C */ sw     $t1, 0x38($sp)
/* 0F60 */ jalr   $t9
/* 0F64 */ nop
/* 0F68 */ andi   $t6, $v0, 0x8000
/* 0F6C */ lw     $gp, 0x28($sp)
/* 0F70 */ beqz   $t6, .LFEC
/* 0F74 */ lw     $t1, 0x38($sp)
/* 0F78 */ lbu    $t7, 0xAF($s0)
/* 0F7C */ ori    $t8, $t7, 0x1
/* 0F80 */ b      .LFEC
/* 0F84 */ sb     $t8, 0xAF($s0)
.LF88:
/* 0F88 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0F8C */ or     $a0, $zero, $zero
/* 0F90 */ sw     $t1, 0x38($sp)
/* 0F94 */ jalr   $t9
/* 0F98 */ nop
/* 0F9C */ andi   $t9, $v0, 0x8000
/* 0FA0 */ lw     $gp, 0x28($sp)
/* 0FA4 */ beqz   $t9, .LFEC
/* 0FA8 */ lw     $t1, 0x38($sp)
/* 0FAC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0FB0 */ sw     $zero, 0x10($sp)
/* 0FB4 */ sw     $zero, 0x14($sp)
/* 0FB8 */ lw     $t4, 0x0($t3)
/* 0FBC */ sw     $zero, 0x18($sp)
/* 0FC0 */ sw     $t1, 0x38($sp)
/* 0FC4 */ lw     $t5, 0x0($t4)
/* 0FC8 */ or     $a0, $s0, $zero
/* 0FCC */ addiu  $a1, $zero, 0x6E6
/* 0FD0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 0FD4 */ addiu  $a2, $zero, 0x7F
/* 0FD8 */ or     $a3, $zero, $zero
/* 0FDC */ jalr   $t9
/* 0FE0 */ nop
/* 0FE4 */ lw     $gp, 0x28($sp)
/* 0FE8 */ lw     $t1, 0x38($sp)
.LFEC:
/* 0FEC */ lw     $t0, GOT_bss($gp)
/* 0FF0 */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 0FF4 */ addiu  $t0, $t0, %lo(bss_1CA)
/* 0FF8 */ lbu    $t6, 0x0($t0)
/* 0FFC */ sltiu  $at, $t6, 0x5
/* 1000 */ beqz   $at, .L1024
/* 1004 */ nop
/* 1008 */ lw     $at, GOT_ro($gp)
/* 100C */ sll    $t6, $t6, 2
/* 1010 */ addu   $at, $at, $t6
/* 1014 */ lw     $t6, %lo(jtbl_14)($at)
/* 1018 */ addu   $t6, $t6, $gp
/* 101C */ jr     $t6
/* 1020 */ nop
.L1024:
/* 1024 */ lw     $t2, GOT_bss($gp)
/* 1028 */ addiu  $t7, $zero, 0xFF
/* 102C */ addiu  $t2, $t2, %lo(bss_1CC)
/* 1030 */ sh     $zero, 0x0($t2)
/* 1034 */ beqz   $s0, .L1044
/* 1038 */ sb     $t7, 0x36($t1)
/* 103C */ addiu  $t8, $zero, 0x2
/* 1040 */ sb     $t8, 0x0($t0)
.L1044:
/* 1044 */ lw     $a0, GOT_D_8008C950($gp)
/* 1048 */ lh     $v1, 0x0($t2)
/* 104C */ b      .L13D0
/* 1050 */ lbu    $a0, 0x0($a0)
.L1054:
/* 1054 */ lw     $t2, GOT_bss($gp)
/* 1058 */ addiu  $t4, $zero, 0xFF
/* 105C */ addiu  $t5, $zero, 0x3
/* 1060 */ addiu  $t2, $t2, %lo(bss_1CC)
/* 1064 */ sh     $zero, 0x0($t2)
/* 1068 */ sb     $t4, 0x36($t1)
/* 106C */ lw     $t9, 0x0($t3)
/* 1070 */ sb     $t5, 0x0($t0)
/* 1074 */ sw     $t1, 0x38($sp)
/* 1078 */ sw     $zero, 0x18($sp)
/* 107C */ sw     $zero, 0x14($sp)
/* 1080 */ sw     $zero, 0x10($sp)
/* 1084 */ lw     $t6, 0x0($t9)
/* 1088 */ or     $a0, $s0, $zero
/* 108C */ addiu  $a1, $zero, 0x43C
/* 1090 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 1094 */ addiu  $a2, $zero, 0x7F
/* 1098 */ or     $a3, $zero, $zero
/* 109C */ jalr   $t9
/* 10A0 */ nop
/* 10A4 */ lw     $gp, 0x28($sp)
/* 10A8 */ lw     $t1, 0x38($sp)
/* 10AC */ lw     $t2, GOT_bss($gp)
/* 10B0 */ lw     $a0, GOT_D_8008C950($gp)
/* 10B4 */ addiu  $t2, $t2, %lo(bss_1CC)
/* 10B8 */ lh     $v1, 0x0($t2)
/* 10BC */ b      .L13D0
/* 10C0 */ lbu    $a0, 0x0($a0)
.L10C4:
/* 10C4 */ beql   $s0, $zero, .L10F8
/* 10C8 */ lw     $t4, 0x0($t3)
/* 10CC */ lw     $v0, GOT_bss($gp)
/* 10D0 */ addiu  $at, $zero, 0x56
/* 10D4 */ lw     $v0, %lo(bss_178)($v0)
/* 10D8 */ beql   $v0, $at, .L10F8
/* 10DC */ lw     $t4, 0x0($t3)
/* 10E0 */ lbu    $t7, 0xAF($s0)
/* 10E4 */ addiu  $at, $zero, 0x5B
/* 10E8 */ andi   $t8, $t7, 0x28
/* 10EC */ beqz   $t8, .L115C
/* 10F0 */ nop
/* 10F4 */ lw     $t4, 0x0($t3)
.L10F8:
/* 10F8 */ sw     $zero, 0x10($sp)
/* 10FC */ sw     $zero, 0x14($sp)
/* 1100 */ sw     $zero, 0x18($sp)
/* 1104 */ sw     $t1, 0x38($sp)
/* 1108 */ lw     $t5, 0x0($t4)
/* 110C */ or     $a0, $s0, $zero
/* 1110 */ addiu  $a1, $zero, 0x72E
/* 1114 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1118 */ addiu  $a2, $zero, 0x7F
/* 111C */ or     $a3, $zero, $zero
/* 1120 */ jalr   $t9
/* 1124 */ nop
/* 1128 */ lw     $gp, 0x28($sp)
/* 112C */ addiu  $t6, $zero, 0x1
/* 1130 */ lw     $t1, 0x38($sp)
/* 1134 */ lw     $t0, GOT_bss($gp)
/* 1138 */ lw     $v1, GOT_bss($gp)
/* 113C */ lw     $a0, GOT_D_8008C950($gp)
/* 1140 */ lw     $t2, GOT_bss($gp)
/* 1144 */ addiu  $t0, $t0, %lo(bss_1CA)
/* 1148 */ sb     $t6, 0x0($t0)
/* 114C */ lh     $v1, %lo(bss_1CC)($v1)
/* 1150 */ lbu    $a0, 0x0($a0)
/* 1154 */ b      .L13D0
/* 1158 */ addiu  $t2, $t2, %lo(bss_1CC)
.L115C:
/* 115C */ bne    $v0, $at, .L11C0
/* 1160 */ nop
/* 1164 */ lw     $t7, 0x0($t3)
/* 1168 */ sw     $zero, 0x10($sp)
/* 116C */ sw     $zero, 0x14($sp)
/* 1170 */ sw     $zero, 0x18($sp)
/* 1174 */ sw     $t1, 0x38($sp)
/* 1178 */ lw     $t8, 0x0($t7)
/* 117C */ or     $a0, $s0, $zero
/* 1180 */ addiu  $a1, $zero, 0x72D
/* 1184 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 1188 */ addiu  $a2, $zero, 0x7F
/* 118C */ or     $a3, $zero, $zero
/* 1190 */ jalr   $t9
/* 1194 */ nop
/* 1198 */ lw     $gp, 0x28($sp)
/* 119C */ addiu  $t4, $zero, 0x4
/* 11A0 */ addiu  $t5, $zero, 0x3C
/* 11A4 */ lw     $a1, GOT_bss($gp)
/* 11A8 */ lw     $t0, GOT_bss($gp)
/* 11AC */ lw     $t1, 0x38($sp)
/* 11B0 */ addiu  $a1, $a1, %lo(bss_1C9)
/* 11B4 */ addiu  $t0, $t0, %lo(bss_1CA)
/* 11B8 */ sb     $t4, 0x0($t0)
/* 11BC */ sb     $t5, 0x0($a1)
.L11C0:
/* 11C0 */ lw     $t2, GOT_bss($gp)
/* 11C4 */ addiu  $t2, $t2, %lo(bss_1CC)
/* 11C8 */ lh     $v1, 0x0($t2)
/* 11CC */ blez   $v1, .L11EC
/* 11D0 */ nop
/* 11D4 */ lw     $a2, GOT_D_8008C950($gp)
/* 11D8 */ lbu    $t6, 0x0($a2)
/* 11DC */ sll    $t7, $t6, 3
/* 11E0 */ subu   $t8, $v1, $t7
/* 11E4 */ sh     $t8, 0x0($t2)
/* 11E8 */ lh     $v1, 0x0($t2)
.L11EC:
/* 11EC */ lw     $a0, GOT_D_8008C950($gp)
/* 11F0 */ b      .L13D0
/* 11F4 */ lbu    $a0, 0x0($a0)
.L11F8:
/* 11F8 */ beql   $s0, $zero, .L1214
/* 11FC */ lw     $t4, 0x0($t3)
/* 1200 */ lbu    $v1, 0xAF($s0)
/* 1204 */ andi   $t9, $v1, 0x28
/* 1208 */ beqz   $t9, .L1278
/* 120C */ nop
/* 1210 */ lw     $t4, 0x0($t3)
.L1214:
/* 1214 */ sw     $zero, 0x10($sp)
/* 1218 */ sw     $zero, 0x14($sp)
/* 121C */ sw     $zero, 0x18($sp)
/* 1220 */ sw     $t1, 0x38($sp)
/* 1224 */ lw     $t5, 0x0($t4)
/* 1228 */ or     $a0, $s0, $zero
/* 122C */ addiu  $a1, $zero, 0x72E
/* 1230 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1234 */ addiu  $a2, $zero, 0x7F
/* 1238 */ or     $a3, $zero, $zero
/* 123C */ jalr   $t9
/* 1240 */ nop
/* 1244 */ lw     $gp, 0x28($sp)
/* 1248 */ addiu  $t6, $zero, 0x1
/* 124C */ lw     $t1, 0x38($sp)
/* 1250 */ lw     $t0, GOT_bss($gp)
/* 1254 */ lw     $v1, GOT_bss($gp)
/* 1258 */ lw     $a0, GOT_D_8008C950($gp)
/* 125C */ lw     $t2, GOT_bss($gp)
/* 1260 */ addiu  $t0, $t0, %lo(bss_1CA)
/* 1264 */ sb     $t6, 0x0($t0)
/* 1268 */ lh     $v1, %lo(bss_1CC)($v1)
/* 126C */ lbu    $a0, 0x0($a0)
/* 1270 */ b      .L13D0
/* 1274 */ addiu  $t2, $t2, %lo(bss_1CC)
.L1278:
/* 1278 */ lw     $t7, GOT_bss($gp)
/* 127C */ addiu  $at, $zero, 0x5B
/* 1280 */ addiu  $t8, $zero, 0x3
/* 1284 */ lw     $t7, %lo(bss_178)($t7)
/* 1288 */ beq    $t7, $at, .L1298
/* 128C */ nop
/* 1290 */ sb     $t8, 0x0($t0)
/* 1294 */ lbu    $v1, 0xAF($s0)
.L1298:
/* 1298 */ lw     $a1, GOT_bss($gp)
/* 129C */ ori    $t4, $v1, 0x2
/* 12A0 */ sb     $t4, 0xAF($s0)
/* 12A4 */ addiu  $a1, $a1, %lo(bss_1C9)
/* 12A8 */ lb     $v0, 0x0($a1)
/* 12AC */ blez   $v0, .L12DC
/* 12B0 */ nop
/* 12B4 */ lw     $a2, GOT_D_8008C950($gp)
/* 12B8 */ lw     $t2, GOT_bss($gp)
/* 12BC */ addiu  $t9, $zero, 0x400
/* 12C0 */ lbu    $a0, 0x0($a2)
/* 12C4 */ addiu  $t2, $t2, %lo(bss_1CC)
/* 12C8 */ sh     $t9, 0x0($t2)
/* 12CC */ subu   $t5, $v0, $a0
/* 12D0 */ sb     $t5, 0x0($a1)
/* 12D4 */ b      .L13D0
/* 12D8 */ lh     $v1, 0x0($t2)
.L12DC:
/* 12DC */ lw     $t2, GOT_bss($gp)
/* 12E0 */ addiu  $t2, $t2, %lo(bss_1CC)
/* 12E4 */ lh     $v1, 0x0($t2)
/* 12E8 */ slti   $at, $v1, 0x201
/* 12EC */ bnez   $at, .L130C
/* 12F0 */ nop
/* 12F4 */ lw     $a2, GOT_D_8008C950($gp)
/* 12F8 */ lbu    $t6, 0x0($a2)
/* 12FC */ sll    $t7, $t6, 3
/* 1300 */ subu   $t8, $v1, $t7
/* 1304 */ sh     $t8, 0x0($t2)
/* 1308 */ lh     $v1, 0x0($t2)
.L130C:
/* 130C */ lw     $a0, GOT_D_8008C950($gp)
/* 1310 */ slti   $at, $v1, 0x200
/* 1314 */ beqz   $at, .L13D0
/* 1318 */ lbu    $a0, 0x0($a0)
/* 131C */ addiu  $t4, $zero, 0x200
/* 1320 */ sh     $t4, 0x0($t2)
/* 1324 */ b      .L13D0
/* 1328 */ lh     $v1, 0x0($t2)
.L132C:
/* 132C */ lw     $a2, GOT_D_8008C950($gp)
/* 1330 */ lbu    $t5, 0x36($t1)
/* 1334 */ lbu    $t9, 0x0($a2)
/* 1338 */ sll    $t6, $t9, 2
/* 133C */ subu   $t6, $t6, $t9
/* 1340 */ sll    $t6, $t6, 2
/* 1344 */ subu   $v0, $t5, $t6
/* 1348 */ bgezl  $v0, .L1358
/* 134C */ andi   $t7, $v0, 0xFF
/* 1350 */ or     $v0, $zero, $zero
/* 1354 */ andi   $t7, $v0, 0xFF
.L1358:
/* 1358 */ blez   $t7, .L13A8
/* 135C */ sb     $v0, 0x36($t1)
/* 1360 */ lw     $a1, GOT_bss($gp)
/* 1364 */ lw     $v0, GOT_D_8008C958($gp)
/* 1368 */ lbu    $t4, 0x0($a2)
/* 136C */ addiu  $a1, $a1, %lo(bss_1C9)
/* 1370 */ lb     $t8, 0x0($a1)
/* 1374 */ lwc1   $f0, 0x0($v0)
/* 1378 */ subu   $t9, $t8, $t4
/* 137C */ add.s  $f6, $f0, $f0
/* 1380 */ sb     $t9, 0x0($a1)
/* 1384 */ lwc1   $f4, 0x10($t1)
/* 1388 */ lwc1   $f10, 0x1C($t1)
/* 138C */ add.s  $f8, $f4, $f6
/* 1390 */ swc1   $f8, 0x10($t1)
/* 1394 */ lwc1   $f0, 0x0($v0)
/* 1398 */ add.s  $f16, $f0, $f0
/* 139C */ add.s  $f18, $f10, $f16
/* 13A0 */ b      .L13AC
/* 13A4 */ swc1   $f18, 0x1C($t1)
.L13A8:
/* 13A8 */ sb     $zero, 0x0($t0)
.L13AC:
/* 13AC */ beqz   $s0, .L13B8
/* 13B0 */ addiu  $t5, $zero, 0x2
/* 13B4 */ sb     $t5, 0x0($t0)
.L13B8:
/* 13B8 */ lw     $v1, GOT_bss($gp)
/* 13BC */ lw     $a0, GOT_D_8008C950($gp)
/* 13C0 */ lw     $t2, GOT_bss($gp)
/* 13C4 */ lh     $v1, %lo(bss_1CC)($v1)
/* 13C8 */ lbu    $a0, 0x0($a0)
/* 13CC */ addiu  $t2, $t2, %lo(bss_1CC)
.L13D0:
/* 13D0 */ bgez   $v1, .L13E0
/* 13D4 */ nop
/* 13D8 */ sh     $zero, 0x0($t2)
/* 13DC */ lh     $v1, 0x0($t2)
.L13E0:
/* 13E0 */ multu  $v1, $a0
/* 13E4 */ lh     $t6, 0x0($t1)
/* 13E8 */ mflo   $t7
/* 13EC */ addu   $t8, $t6, $t7
/* 13F0 */ sh     $t8, 0x0($t1)
.L13F4:
/* 13F4 */ lw     $ra, 0x2C($sp)
/* 13F8 */ lw     $s0, 0x24($sp)
/* 13FC */ addiu  $sp, $sp, 0x40
/* 1400 */ jr     $ra
/* 1404 */ nop

# Draws the target marker, unless menu 4 is open.
# export 20
glabel camcontrolDrawTarget
/* 1408 */ lui    $gp, 0x0
/* 140C */ ori    $gp, $gp, 0x0
/* 1410 */ nop
/* 1414 */ addiu  $sp, $sp, -0x28
/* 1418 */ sw     $ra, 0x24($sp)
/* 141C */ sw     $gp, 0x20($sp)
/* 1420 */ sw     $a0, 0x28($sp)
/* 1424 */ sw     $a1, 0x2C($sp)
/* 1428 */ sw     $a2, 0x30($sp)
/* 142C */ sw     $a3, 0x34($sp)
/* 1430 */ lw     $t9, GOT_menuGetCurrent($gp)
/* 1434 */ jalr   $t9
/* 1438 */ nop
/* 143C */ addiu  $at, $zero, 0x4
/* 1440 */ beq    $v0, $at, .L1498
/* 1444 */ lw     $gp, 0x20($sp)
/* 1448 */ lw     $t7, GOT_bss($gp)
/* 144C */ lw     $at, GOT_data($gp)
/* 1450 */ lw     $t9, 0x30($sp)
/* 1454 */ lw     $t7, %lo(bss_11C)($t7)
/* 1458 */ addiu  $t6, $zero, -0x1
/* 145C */ lw     $a1, GOT_bss($gp)
/* 1460 */ sh     $t6, %lo(data_0)($at)
/* 1464 */ lw     $a0, 0x110($t7)
/* 1468 */ sw     $t9, 0x10($sp)
/* 146C */ lw     $t9, GOT_text($gp)
/* 1470 */ lw     $a1, %lo(bss_178)($a1)
/* 1474 */ lw     $t0, 0x34($sp)
/* 1478 */ addiu  $t9, $t9, %lo(camcontrolDrawMarker)
/* 147C */ xori   $t8, $a1, 0x5B
/* 1480 */ sltiu  $a1, $t8, 0x1
/* 1484 */ lw     $a2, 0x28($sp)
/* 1488 */ lw     $a3, 0x2C($sp)
/* 148C */ jalr   $t9
/* 1490 */ sw     $t0, 0x14($sp)
/* 1494 */ lw     $gp, 0x20($sp)
.L1498:
/* 1498 */ lw     $ra, 0x24($sp)
/* 149C */ addiu  $sp, $sp, 0x28
/* 14A0 */ jr     $ra
/* 14A4 */ nop

# Asks for the black bars above and below the picture.
# export 21
glabel camcontrolSetBars
/* 14A8 */ lui    $gp, 0x0
/* 14AC */ ori    $gp, $gp, 0x0
/* 14B0 */ nop
/* 14B4 */ lw     $v1, GOT_bss($gp)
/* 14B8 */ addiu  $sp, $sp, -0x20
/* 14BC */ sw     $ra, 0x1C($sp)
/* 14C0 */ sw     $gp, 0x18($sp)
/* 14C4 */ or     $a2, $a0, $zero
/* 14C8 */ addiu  $v1, $v1, %lo(bss_11C)
/* 14CC */ lw     $v0, 0x0($v1)
/* 14D0 */ lb     $t6, 0x115($v0)
/* 14D4 */ slt    $at, $t6, $a2
/* 14D8 */ beql   $at, $zero, .L1514
/* 14DC */ lw     $ra, 0x1C($sp)
/* 14E0 */ sb     $a2, 0x115($v0)
/* 14E4 */ lw     $t8, 0x0($v1)
/* 14E8 */ addiu  $t7, $zero, 0x1
/* 14EC */ beqz   $a1, .L1510
/* 14F0 */ sb     $t7, 0x116($t8)
/* 14F4 */ sll    $a0, $a2, 16
/* 14F8 */ sra    $t9, $a0, 16
/* 14FC */ or     $a0, $t9, $zero
/* 1500 */ lw     $t9, GOT_camSetBarHeight($gp)
/* 1504 */ jalr   $t9
/* 1508 */ nop
/* 150C */ lw     $gp, 0x18($sp)
.L1510:
/* 1510 */ lw     $ra, 0x1C($sp)
.L1514:
/* 1514 */ addiu  $sp, $sp, 0x20
/* 1518 */ jr     $ra
/* 151C */ nop

# Sets bits in the flags for the next frame.
# export 24
glabel camcontrolAddFlags
/* 1520 */ lui    $gp, 0x0
/* 1524 */ ori    $gp, $gp, 0x0
/* 1528 */ nop
/* 152C */ lw     $v0, GOT_bss($gp)
/* 1530 */ lw     $v0, %lo(bss_11C)($v0)
/* 1534 */ lbu    $t6, 0x11A($v0)
/* 1538 */ or     $t7, $t6, $a0
/* 153C */ sb     $t7, 0x11A($v0)
/* 1540 */ jr     $ra
/* 1544 */ nop

# sets or clears flag 2: target camera starts without Z and cannot be left; used by DIM_Boss
# export 16
glabel camcontrolForceTargetMode
/* 1548 */ lui    $gp, 0x0
/* 154C */ ori    $gp, $gp, 0x0
/* 1550 */ nop
/* 1554 */ beqz   $a0, .L1574
/* 1558 */ nop
/* 155C */ lw     $v0, GOT_bss($gp)
/* 1560 */ lw     $v0, %lo(bss_11C)($v0)
/* 1564 */ lbu    $t6, 0x11B($v0)
/* 1568 */ ori    $t7, $t6, 0x2
/* 156C */ jr     $ra
/* 1570 */ sb     $t7, 0x11B($v0)
.L1574:
/* 1574 */ lw     $v0, GOT_bss($gp)
/* 1578 */ addiu  $at, $zero, -0x3
/* 157C */ lw     $v0, %lo(bss_11C)($v0)
/* 1580 */ lbu    $t8, 0x11B($v0)
/* 1584 */ and    $t9, $t8, $at
/* 1588 */ sb     $t9, 0x11B($v0)
/* 158C */ jr     $ra
/* 1590 */ nop

# Setting of the options menu for the Z button, as two bits.
# export 25
glabel camcontrolSetTargetButton
/* 1594 */ lui    $gp, 0x0
/* 1598 */ ori    $gp, $gp, 0x0
/* 159C */ nop
/* 15A0 */ lw     $v0, GOT_bss($gp)
/* 15A4 */ sll    $t7, $a0, 3
/* 15A8 */ andi   $t8, $t7, 0x18
/* 15AC */ lw     $v0, %lo(bss_11C)($v0)
/* 15B0 */ lbu    $t6, 0x11B($v0)
/* 15B4 */ or     $t9, $t6, $t8
/* 15B8 */ sb     $t9, 0x11B($v0)
/* 15BC */ jr     $ra
/* 15C0 */ nop

# Place of a camera DLL in the list, or -1.
glabel camcontrolFindMode
/* 15C4 */ lui    $gp, 0x0
/* 15C8 */ ori    $gp, $gp, 0x0
/* 15CC */ nop
/* 15D0 */ sw     $a0, 0x0($sp)
/* 15D4 */ andi   $t6, $a0, 0xFFFF
/* 15D8 */ or     $a0, $t6, $zero
/* 15DC */ lw     $v0, GOT_bss($gp)
/* 15E0 */ or     $v1, $zero, $zero
/* 15E4 */ lbu    $v0, %lo(bss_170)($v0)
/* 15E8 */ blezl  $v0, .L1628
/* 15EC */ addiu  $v0, $zero, -0x1
/* 15F0 */ lw     $a2, GOT_bss($gp)
/* 15F4 */ or     $a1, $a0, $zero
/* 15F8 */ addiu  $a2, $a2, %lo(bss_120)
.L15FC:
/* 15FC */ lw     $t7, 0x0($a2)
/* 1600 */ lhu    $t8, 0x0($t7)
/* 1604 */ bnel   $a1, $t8, .L1618
/* 1608 */ addiu  $v1, $v1, 0x1
/* 160C */ jr     $ra
/* 1610 */ or     $v0, $v1, $zero
/* 1614 */ addiu  $v1, $v1, 0x1
.L1618:
/* 1618 */ slt    $at, $v1, $v0
/* 161C */ bnez   $at, .L15FC
/* 1620 */ addiu  $a2, $a2, 0x4
/* 1624 */ addiu  $v0, $zero, -0x1
.L1628:
/* 1628 */ jr     $ra
/* 162C */ nop

# Frees a camera DLL and its place in the list.
glabel camcontrolFreeMode
/* 1630 */ lui    $gp, 0x0
/* 1634 */ ori    $gp, $gp, 0x0
/* 1638 */ nop
/* 163C */ addiu  $sp, $sp, -0x28
/* 1640 */ sw     $ra, 0x1C($sp)
/* 1644 */ sw     $gp, 0x18($sp)
/* 1648 */ or     $a1, $a0, $zero
/* 164C */ lw     $t7, GOT_bss($gp)
/* 1650 */ sll    $t6, $a1, 2
/* 1654 */ lw     $t9, GOT_dllFree($gp)
/* 1658 */ addiu  $t7, $t7, %lo(bss_120)
/* 165C */ addu   $v0, $t6, $t7
/* 1660 */ lw     $t8, 0x0($v0)
/* 1664 */ lw     $a0, 0x4($t8)
/* 1668 */ jalr   $t9
/* 166C */ sw     $v0, 0x24($sp)
/* 1670 */ lw     $t9, 0x24($sp)
/* 1674 */ lw     $gp, 0x18($sp)
/* 1678 */ lw     $a0, 0x0($t9)
/* 167C */ lw     $t9, GOT_mmFree($gp)
/* 1680 */ jalr   $t9
/* 1684 */ nop
/* 1688 */ lw     $gp, 0x18($sp)
/* 168C */ lw     $t4, 0x24($sp)
/* 1690 */ lw     $v1, GOT_bss($gp)
/* 1694 */ lw     $t1, GOT_bss($gp)
/* 1698 */ addiu  $v1, $v1, %lo(bss_170)
/* 169C */ lbu    $v0, 0x0($v1)
/* 16A0 */ addiu  $t1, $t1, %lo(bss_120)
/* 16A4 */ sll    $t0, $v0, 2
/* 16A8 */ addu   $t2, $t0, $t1
/* 16AC */ lw     $t3, -0x4($t2)
/* 16B0 */ addiu  $t5, $v0, -0x1
/* 16B4 */ sw     $t3, 0x0($t4)
/* 16B8 */ sb     $t5, 0x0($v1)
/* 16BC */ lw     $ra, 0x1C($sp)
/* 16C0 */ jr     $ra
/* 16C4 */ addiu  $sp, $sp, 0x28

# Loads a camera DLL and adds it to the list.
glabel camcontrolLoadMode
/* 16C8 */ lui    $gp, 0x0
/* 16CC */ ori    $gp, $gp, 0x0
/* 16D0 */ nop
/* 16D4 */ addiu  $sp, $sp, -0x28
/* 16D8 */ sw     $ra, 0x1C($sp)
/* 16DC */ sw     $gp, 0x18($sp)
/* 16E0 */ sw     $a0, 0x28($sp)
/* 16E4 */ sw     $a1, 0x2C($sp)
/* 16E8 */ lw     $t9, GOT_mmAlloc($gp)
/* 16EC */ addiu  $a0, $zero, 0xC
/* 16F0 */ addiu  $a1, $zero, 0xF
/* 16F4 */ jalr   $t9
/* 16F8 */ or     $a2, $zero, $zero
/* 16FC */ lw     $gp, 0x18($sp)
/* 1700 */ lhu    $a0, 0x2A($sp)
/* 1704 */ addiu  $a1, $zero, 0x4
/* 1708 */ lw     $a2, GOT_bss($gp)
/* 170C */ lw     $t7, GOT_bss($gp)
/* 1710 */ addiu  $a2, $a2, %lo(bss_170)
/* 1714 */ lbu    $v1, 0x0($a2)
/* 1718 */ addiu  $t7, $t7, %lo(bss_120)
/* 171C */ sll    $t6, $v1, 2
/* 1720 */ addu   $t8, $t6, $t7
/* 1724 */ sw     $v0, 0x0($t8)
/* 1728 */ addiu  $t9, $v1, 0x1
/* 172C */ sb     $t9, 0x0($a2)
/* 1730 */ sw     $v0, 0x24($sp)
/* 1734 */ sh     $a0, 0x0($v0)
/* 1738 */ lw     $t0, 0x2C($sp)
/* 173C */ sb     $t0, 0x8($v0)
/* 1740 */ lw     $t9, GOT_dllLoad($gp)
/* 1744 */ jalr   $t9
/* 1748 */ nop
/* 174C */ lw     $t1, 0x24($sp)
/* 1750 */ lw     $gp, 0x18($sp)
/* 1754 */ sw     $v0, 0x4($t1)
/* 1758 */ lw     $v0, GOT_bss($gp)
/* 175C */ lw     $ra, 0x1C($sp)
/* 1760 */ lbu    $v0, %lo(bss_170)($v0)
/* 1764 */ addiu  $v0, $v0, -0x1
/* 1768 */ jr     $ra
/* 176C */ addiu  $sp, $sp, 0x28

# Copies the camera record to the real camera, with a blend after a change.
glabel camcontrolApply
/* 1770 */ lui    $gp, 0x0
/* 1774 */ ori    $gp, $gp, 0x0
/* 1778 */ nop
/* 177C */ addiu  $sp, $sp, -0x40
/* 1780 */ sw     $ra, 0x1C($sp)
/* 1784 */ sw     $gp, 0x18($sp)
/* 1788 */ sw     $s0, 0x14($sp)
/* 178C */ or     $a3, $a0, $zero
/* 1790 */ lw     $t9, GOT_camSetActive($gp)
/* 1794 */ or     $a0, $zero, $zero
/* 1798 */ sw     $a3, 0x40($sp)
/* 179C */ jalr   $t9
/* 17A0 */ nop
/* 17A4 */ lw     $gp, 0x18($sp)
/* 17A8 */ lw     $t9, GOT_camGetActive($gp)
/* 17AC */ jalr   $t9
/* 17B0 */ nop
/* 17B4 */ lw     $a3, 0x40($sp)
/* 17B8 */ lw     $gp, 0x18($sp)
/* 17BC */ mtc1   $zero, $f2
/* 17C0 */ lh     $t6, 0x0($a3)
/* 17C4 */ lw     $at, GOT_bss($gp)
/* 17C8 */ or     $s0, $v0, $zero
/* 17CC */ sh     $t6, 0x0($v0)
/* 17D0 */ lh     $t7, 0x2($a3)
/* 17D4 */ sh     $t7, 0x2($v0)
/* 17D8 */ lh     $t8, 0x4($a3)
/* 17DC */ sh     $t8, 0x4($v0)
/* 17E0 */ lwc1   $f4, 0xC($a3)
/* 17E4 */ swc1   $f4, 0xC($v0)
/* 17E8 */ lwc1   $f6, 0x10($a3)
/* 17EC */ swc1   $f6, 0x10($v0)
/* 17F0 */ lwc1   $f8, 0x14($a3)
/* 17F4 */ swc1   $f8, 0x14($v0)
/* 17F8 */ lwc1   $f10, 0xB0($a3)
/* 17FC */ swc1   $f10, %lo(bss_1C0)($at)
/* 1800 */ lwc1   $f0, 0xE4($a3)
/* 1804 */ c.lt.s $f2, $f0
/* 1808 */ nop
/* 180C */ bc1f   .L1A60
/* 1810 */ nop
/* 1814 */ lw     $at, GOT_D_8008C958($gp)
/* 1818 */ lwc1   $f16, 0xE8($a3)
/* 181C */ addiu  $a0, $sp, 0x28
/* 1820 */ lwc1   $f18, 0x0($at)
/* 1824 */ lui    $at, 0x3F80
/* 1828 */ mtc1   $at, $f8
/* 182C */ mul.s  $f4, $f16, $f18
/* 1830 */ or     $a2, $zero, $zero
/* 1834 */ sub.s  $f6, $f0, $f4
/* 1838 */ swc1   $f6, 0xE4($a3)
/* 183C */ lw     $t9, GOT_curveEvalHermite($gp)
/* 1840 */ swc1   $f2, 0x34($sp)
/* 1844 */ swc1   $f2, 0x30($sp)
/* 1848 */ swc1   $f2, 0x28($sp)
/* 184C */ swc1   $f8, 0x2C($sp)
/* 1850 */ lw     $a1, 0xE4($a3)
/* 1854 */ jalr   $t9
/* 1858 */ sw     $a3, 0x40($sp)
/* 185C */ lw     $a3, 0x40($sp)
/* 1860 */ lui    $at, 0x3F80
/* 1864 */ mtc1   $at, $f10
/* 1868 */ lbu    $v1, 0x119($a3)
/* 186C */ lw     $gp, 0x18($sp)
/* 1870 */ sub.s  $f2, $f10, $f0
/* 1874 */ andi   $t9, $v1, 0x8
/* 1878 */ beql   $t9, $zero, .L18A0
/* 187C */ andi   $t0, $v1, 0x10
/* 1880 */ lwc1   $f0, 0xFC($a3)
/* 1884 */ lwc1   $f16, 0xC($s0)
/* 1888 */ sub.s  $f18, $f16, $f0
/* 188C */ mul.s  $f4, $f18, $f2
/* 1890 */ add.s  $f6, $f0, $f4
/* 1894 */ swc1   $f6, 0xC($s0)
/* 1898 */ lbu    $v1, 0x119($a3)
/* 189C */ andi   $t0, $v1, 0x10
.L18A0:
/* 18A0 */ beql   $t0, $zero, .L18C8
/* 18A4 */ andi   $t1, $v1, 0x20
/* 18A8 */ lwc1   $f0, 0x100($a3)
/* 18AC */ lwc1   $f8, 0x10($s0)
/* 18B0 */ sub.s  $f10, $f8, $f0
/* 18B4 */ mul.s  $f16, $f10, $f2
/* 18B8 */ add.s  $f18, $f0, $f16
/* 18BC */ swc1   $f18, 0x10($s0)
/* 18C0 */ lbu    $v1, 0x119($a3)
/* 18C4 */ andi   $t1, $v1, 0x20
.L18C8:
/* 18C8 */ beql   $t1, $zero, .L18F0
/* 18CC */ andi   $t2, $v1, 0x1
/* 18D0 */ lwc1   $f0, 0x104($a3)
/* 18D4 */ lwc1   $f4, 0x14($s0)
/* 18D8 */ sub.s  $f6, $f4, $f0
/* 18DC */ mul.s  $f8, $f6, $f2
/* 18E0 */ add.s  $f10, $f0, $f8
/* 18E4 */ swc1   $f10, 0x14($s0)
/* 18E8 */ lbu    $v1, 0x119($a3)
/* 18EC */ andi   $t2, $v1, 0x1
.L18F0:
/* 18F0 */ beql   $t2, $zero, .L1970
/* 18F4 */ andi   $t5, $v1, 0x2
/* 18F8 */ lh     $t3, 0xF6($a3)
/* 18FC */ lh     $t5, 0x0($s0)
/* 1900 */ ori    $a0, $zero, 0x8001
/* 1904 */ subu   $t6, $t3, $t5
/* 1908 */ sh     $t6, 0xF0($a3)
/* 190C */ lh     $v0, 0xF0($a3)
/* 1910 */ slt    $at, $v0, $a0
/* 1914 */ bnez   $at, .L192C
/* 1918 */ lui    $at, 0xFFFF
/* 191C */ ori    $at, $at, 0x1
/* 1920 */ addu   $t7, $v0, $at
/* 1924 */ sh     $t7, 0xF0($a3)
/* 1928 */ lh     $v0, 0xF0($a3)
.L192C:
/* 192C */ slti   $at, $v0, -0x8000
/* 1930 */ beqz   $at, .L1944
/* 1934 */ ori    $at, $zero, 0xFFFF
/* 1938 */ addu   $t8, $v0, $at
/* 193C */ sh     $t8, 0xF0($a3)
/* 1940 */ lh     $v0, 0xF0($a3)
.L1944:
/* 1944 */ mtc1   $v0, $f16
/* 1948 */ lh     $t9, 0xF6($a3)
/* 194C */ cvt.s.w $f18, $f16
/* 1950 */ mul.s  $f4, $f18, $f2
/* 1954 */ trunc.w.s $f6, $f4
/* 1958 */ mfc1   $t4, $f6
/* 195C */ nop
/* 1960 */ subu   $t3, $t9, $t4
/* 1964 */ sh     $t3, 0x0($s0)
/* 1968 */ lbu    $v1, 0x119($a3)
/* 196C */ andi   $t5, $v1, 0x2
.L1970:
/* 1970 */ beqz   $t5, .L19E8
/* 1974 */ ori    $a0, $zero, 0x8001
/* 1978 */ lh     $t6, 0xF8($a3)
/* 197C */ lh     $t8, 0x2($s0)
/* 1980 */ subu   $t0, $t6, $t8
/* 1984 */ sh     $t0, 0xF2($a3)
/* 1988 */ lh     $v0, 0xF2($a3)
/* 198C */ slt    $at, $v0, $a0
/* 1990 */ bnez   $at, .L19A8
/* 1994 */ lui    $at, 0xFFFF
/* 1998 */ ori    $at, $at, 0x1
/* 199C */ addu   $t1, $v0, $at
/* 19A0 */ sh     $t1, 0xF2($a3)
/* 19A4 */ lh     $v0, 0xF2($a3)
.L19A8:
/* 19A8 */ slti   $at, $v0, -0x8000
/* 19AC */ beqz   $at, .L19C0
/* 19B0 */ ori    $at, $zero, 0xFFFF
/* 19B4 */ addu   $t2, $v0, $at
/* 19B8 */ sh     $t2, 0xF2($a3)
/* 19BC */ lh     $v0, 0xF2($a3)
.L19C0:
/* 19C0 */ mtc1   $v0, $f8
/* 19C4 */ lh     $t9, 0xF8($a3)
/* 19C8 */ cvt.s.w $f10, $f8
/* 19CC */ mul.s  $f16, $f10, $f2
/* 19D0 */ trunc.w.s $f18, $f16
/* 19D4 */ mfc1   $t7, $f18
/* 19D8 */ nop
/* 19DC */ subu   $t6, $t9, $t7
/* 19E0 */ sh     $t6, 0x2($s0)
/* 19E4 */ lbu    $v1, 0x119($a3)
.L19E8:
/* 19E8 */ andi   $t8, $v1, 0x4
/* 19EC */ beqz   $t8, .L1A60
/* 19F0 */ nop
/* 19F4 */ lh     $t0, 0xFA($a3)
/* 19F8 */ lh     $t2, 0x4($s0)
/* 19FC */ subu   $t4, $t0, $t2
/* 1A00 */ sh     $t4, 0xF4($a3)
/* 1A04 */ lh     $v0, 0xF4($a3)
/* 1A08 */ slt    $at, $v0, $a0
/* 1A0C */ bnez   $at, .L1A24
/* 1A10 */ lui    $at, 0xFFFF
/* 1A14 */ ori    $at, $at, 0x1
/* 1A18 */ addu   $t3, $v0, $at
/* 1A1C */ sh     $t3, 0xF4($a3)
/* 1A20 */ lh     $v0, 0xF4($a3)
.L1A24:
/* 1A24 */ slti   $at, $v0, -0x8000
/* 1A28 */ beqz   $at, .L1A3C
/* 1A2C */ ori    $at, $zero, 0xFFFF
/* 1A30 */ addu   $t5, $v0, $at
/* 1A34 */ sh     $t5, 0xF4($a3)
/* 1A38 */ lh     $v0, 0xF4($a3)
.L1A3C:
/* 1A3C */ mtc1   $v0, $f4
/* 1A40 */ lh     $t9, 0xFA($a3)
/* 1A44 */ cvt.s.w $f6, $f4
/* 1A48 */ mul.s  $f8, $f6, $f2
/* 1A4C */ trunc.w.s $f10, $f8
/* 1A50 */ mfc1   $t1, $f10
/* 1A54 */ nop
/* 1A58 */ subu   $t0, $t9, $t1
/* 1A5C */ sh     $t0, 0x4($s0)
.L1A60:
/* 1A60 */ lw     $t9, GOT_camGetFov($gp)
/* 1A64 */ sw     $a3, 0x40($sp)
/* 1A68 */ jalr   $t9
/* 1A6C */ nop
/* 1A70 */ lw     $gp, 0x18($sp)
/* 1A74 */ lw     $a3, 0x40($sp)
/* 1A78 */ lw     $at, GOT_bss($gp)
/* 1A7C */ lwc1   $f12, %lo(bss_1C0)($at)
/* 1A80 */ c.eq.s $f0, $f12
/* 1A84 */ nop
/* 1A88 */ bc1t   .L1AA8
/* 1A8C */ nop
/* 1A90 */ lw     $t9, GOT_camSetFov($gp)
/* 1A94 */ sw     $a3, 0x40($sp)
/* 1A98 */ jalr   $t9
/* 1A9C */ nop
/* 1AA0 */ lw     $gp, 0x18($sp)
/* 1AA4 */ lw     $a3, 0x40($sp)
.L1AA8:
/* 1AA8 */ lw     $t9, GOT_camCalcWorldPlace($gp)
/* 1AAC */ or     $a0, $s0, $zero
/* 1AB0 */ sw     $a3, 0x40($sp)
/* 1AB4 */ jalr   $t9
/* 1AB8 */ nop
/* 1ABC */ lw     $gp, 0x18($sp)
/* 1AC0 */ lwc1   $f12, 0x44($s0)
/* 1AC4 */ lwc1   $f14, 0x48($s0)
/* 1AC8 */ lw     $t9, GOT_trackSetCentre($gp)
/* 1ACC */ lw     $a2, 0x4C($s0)
/* 1AD0 */ jalr   $t9
/* 1AD4 */ nop
/* 1AD8 */ lw     $gp, 0x18($sp)
/* 1ADC */ lw     $t9, GOT_camGetBarHeight($gp)
/* 1AE0 */ jalr   $t9
/* 1AE4 */ nop
/* 1AE8 */ lw     $gp, 0x18($sp)
/* 1AEC */ lw     $a3, 0x40($sp)
/* 1AF0 */ lw     $a1, GOT_bss($gp)
/* 1AF4 */ addiu  $a1, $a1, %lo(bss_1D4)
/* 1AF8 */ sh     $v0, 0x0($a1)
/* 1AFC */ lh     $a0, 0x0($a1)
/* 1B00 */ lb     $v1, 0x115($a3)
/* 1B04 */ beq    $v1, $a0, .L1BB8
/* 1B08 */ slt    $at, $a0, $v1
/* 1B0C */ beqz   $at, .L1B5C
/* 1B10 */ nop
/* 1B14 */ lw     $at, GOT_D_8008C958($gp)
/* 1B18 */ lb     $t2, 0x116($a3)
/* 1B1C */ lwc1   $f16, 0x0($at)
/* 1B20 */ trunc.w.s $f18, $f16
/* 1B24 */ mfc1   $t3, $f18
/* 1B28 */ nop
/* 1B2C */ multu  $t2, $t3
/* 1B30 */ mflo   $t5
/* 1B34 */ addu   $t7, $a0, $t5
/* 1B38 */ sh     $t7, 0x0($a1)
/* 1B3C */ lh     $a0, 0x0($a1)
/* 1B40 */ lb     $v1, 0x115($a3)
/* 1B44 */ slt    $at, $v1, $a0
/* 1B48 */ beqz   $at, .L1BA0
/* 1B4C */ nop
/* 1B50 */ sh     $v1, 0x0($a1)
/* 1B54 */ b      .L1BA0
/* 1B58 */ lh     $a0, 0x0($a1)
.L1B5C:
/* 1B5C */ lw     $at, GOT_D_8008C958($gp)
/* 1B60 */ lb     $t6, 0x116($a3)
/* 1B64 */ lwc1   $f4, 0x0($at)
/* 1B68 */ trunc.w.s $f6, $f4
/* 1B6C */ mfc1   $t9, $f6
/* 1B70 */ nop
/* 1B74 */ multu  $t6, $t9
/* 1B78 */ mflo   $t1
/* 1B7C */ subu   $t0, $a0, $t1
/* 1B80 */ sh     $t0, 0x0($a1)
/* 1B84 */ lb     $v1, 0x115($a3)
/* 1B88 */ lh     $a0, 0x0($a1)
/* 1B8C */ slt    $at, $a0, $v1
/* 1B90 */ beqz   $at, .L1BA0
/* 1B94 */ nop
/* 1B98 */ sh     $v1, 0x0($a1)
/* 1B9C */ lh     $a0, 0x0($a1)
.L1BA0:
/* 1BA0 */ lw     $t9, GOT_camSetBarHeight($gp)
/* 1BA4 */ sw     $a3, 0x40($sp)
/* 1BA8 */ jalr   $t9
/* 1BAC */ nop
/* 1BB0 */ lw     $gp, 0x18($sp)
/* 1BB4 */ lw     $a3, 0x40($sp)
.L1BB8:
/* 1BB8 */ sb     $zero, 0x115($a3)
/* 1BBC */ lw     $ra, 0x1C($sp)
/* 1BC0 */ lw     $s0, 0x14($sp)
/* 1BC4 */ addiu  $sp, $sp, 0x40
/* 1BC8 */ jr     $ra
/* 1BCC */ nop

# Ends the old camera DLL and starts the new one.
glabel camcontrolChangeMode
/* 1BD0 */ lui    $gp, 0x0
/* 1BD4 */ ori    $gp, $gp, 0x0
/* 1BD8 */ nop
/* 1BDC */ addiu  $sp, $sp, -0x20
/* 1BE0 */ lw     $a3, GOT_bss($gp)
/* 1BE4 */ sw     $ra, 0x1C($sp)
/* 1BE8 */ sw     $gp, 0x18($sp)
/* 1BEC */ sw     $a0, 0x20($sp)
/* 1BF0 */ sw     $a1, 0x24($sp)
/* 1BF4 */ addiu  $a3, $a3, %lo(bss_174)
/* 1BF8 */ lw     $v0, 0x0($a3)
/* 1BFC */ beqz   $v0, .L1C90
/* 1C00 */ nop
/* 1C04 */ lw     $t6, GOT_bss($gp)
/* 1C08 */ lhu    $t7, 0x22($sp)
/* 1C0C */ lw     $t6, %lo(bss_178)($t6)
/* 1C10 */ beq    $t6, $t7, .L1C90
/* 1C14 */ nop
/* 1C18 */ lw     $t8, 0x4($v0)
/* 1C1C */ lw     $a0, GOT_bss($gp)
/* 1C20 */ lw     $t9, 0x0($t8)
/* 1C24 */ lw     $a0, %lo(bss_11C)($a0)
/* 1C28 */ lw     $t9, 0xC($t9)
/* 1C2C */ jalr   $t9
/* 1C30 */ nop
/* 1C34 */ lw     $gp, 0x18($sp)
/* 1C38 */ addiu  $at, $zero, 0x1
/* 1C3C */ lw     $a3, GOT_bss($gp)
/* 1C40 */ addiu  $a3, $a3, %lo(bss_174)
/* 1C44 */ lw     $t1, 0x0($a3)
/* 1C48 */ lbu    $t2, 0x8($t1)
/* 1C4C */ bne    $t2, $at, .L1C90
/* 1C50 */ nop
/* 1C54 */ lw     $t9, GOT_text($gp)
/* 1C58 */ lw     $a0, GOT_bss($gp)
/* 1C5C */ addiu  $t9, $t9, %lo(camcontrolFreeMode)
/* 1C60 */ jalr   $t9
/* 1C64 */ lw     $a0, %lo(bss_17C)($a0)
/* 1C68 */ lw     $gp, 0x18($sp)
/* 1C6C */ addiu  $t3, $zero, -0x1
/* 1C70 */ addiu  $t4, $zero, -0x1
/* 1C74 */ lw     $a3, GOT_bss($gp)
/* 1C78 */ lw     $at, GOT_bss($gp)
/* 1C7C */ addiu  $a3, $a3, %lo(bss_174)
/* 1C80 */ sw     $zero, 0x0($a3)
/* 1C84 */ sw     $t3, %lo(bss_178)($at)
/* 1C88 */ lw     $at, GOT_bss($gp)
/* 1C8C */ sw     $t4, %lo(bss_17C)($at)
.L1C90:
/* 1C90 */ lw     $t9, GOT_text($gp)
/* 1C94 */ lhu    $a0, 0x22($sp)
/* 1C98 */ addiu  $t9, $t9, %lo(camcontrolFindMode)
/* 1C9C */ jalr   $t9
/* 1CA0 */ nop
/* 1CA4 */ lw     $gp, 0x18($sp)
/* 1CA8 */ addiu  $a2, $zero, -0x1
/* 1CAC */ or     $v1, $v0, $zero
/* 1CB0 */ lw     $t0, GOT_bss($gp)
/* 1CB4 */ lw     $a3, GOT_bss($gp)
/* 1CB8 */ addiu  $t0, $t0, %lo(bss_17C)
/* 1CBC */ sw     $v0, 0x0($t0)
/* 1CC0 */ bne    $a2, $v0, .L1D00
/* 1CC4 */ addiu  $a3, $a3, %lo(bss_174)
/* 1CC8 */ lw     $t9, GOT_text($gp)
/* 1CCC */ lw     $a1, GOT_bss($gp)
/* 1CD0 */ lhu    $a0, 0x22($sp)
/* 1CD4 */ addiu  $t9, $t9, %lo(camcontrolLoadMode)
/* 1CD8 */ jalr   $t9
/* 1CDC */ lb     $a1, %lo(bss_192)($a1)
/* 1CE0 */ lw     $gp, 0x18($sp)
/* 1CE4 */ addiu  $a2, $zero, -0x1
/* 1CE8 */ or     $v1, $v0, $zero
/* 1CEC */ lw     $t0, GOT_bss($gp)
/* 1CF0 */ lw     $a3, GOT_bss($gp)
/* 1CF4 */ addiu  $t0, $t0, %lo(bss_17C)
/* 1CF8 */ sw     $v0, 0x0($t0)
/* 1CFC */ addiu  $a3, $a3, %lo(bss_174)
.L1D00:
/* 1D00 */ beq    $a2, $v1, .L1D5C
/* 1D04 */ nop
/* 1D08 */ lw     $t6, GOT_bss($gp)
/* 1D0C */ sll    $t5, $v1, 2
/* 1D10 */ lw     $at, GOT_bss($gp)
/* 1D14 */ addiu  $t6, $t6, %lo(bss_120)
/* 1D18 */ addu   $t7, $t5, $t6
/* 1D1C */ lw     $t8, 0x0($t7)
/* 1D20 */ lw     $a0, GOT_bss($gp)
/* 1D24 */ lw     $a1, GOT_bss($gp)
/* 1D28 */ sw     $t8, 0x0($a3)
/* 1D2C */ lhu    $t9, 0x0($t8)
/* 1D30 */ lw     $a2, 0x24($sp)
/* 1D34 */ lw     $a0, %lo(bss_11C)($a0)
/* 1D38 */ sw     $t9, %lo(bss_178)($at)
/* 1D3C */ lw     $t1, 0x4($t8)
/* 1D40 */ lb     $a1, %lo(bss_191)($a1)
/* 1D44 */ lw     $t2, 0x0($t1)
/* 1D48 */ lw     $t9, 0x4($t2)
/* 1D4C */ jalr   $t9
/* 1D50 */ nop
/* 1D54 */ b      .L1D68
/* 1D58 */ lw     $gp, 0x18($sp)
.L1D5C:
/* 1D5C */ lw     $at, GOT_bss($gp)
/* 1D60 */ sw     $zero, 0x0($a3)
/* 1D64 */ sw     $a2, %lo(bss_178)($at)
.L1D68:
/* 1D68 */ lw     $t3, GOT_bss($gp)
/* 1D6C */ lw     $at, GOT_bss($gp)
/* 1D70 */ lw     $t4, GOT_bss($gp)
/* 1D74 */ lb     $t3, %lo(bss_192)($t3)
/* 1D78 */ lw     $ra, 0x1C($sp)
/* 1D7C */ lb     $t4, %lo(bss_191)($t4)
/* 1D80 */ sw     $t3, %lo(bss_184)($at)
/* 1D84 */ lw     $at, GOT_bss($gp)
/* 1D88 */ sw     $t4, %lo(bss_188)($at)
/* 1D8C */ jr     $ra
/* 1D90 */ addiu  $sp, $sp, 0x20

# Keeps the two positions of the followed object.
glabel camcontrolSaveFocusPos
/* 1D94 */ lui    $gp, 0x0
/* 1D98 */ ori    $gp, $gp, 0x0
/* 1D9C */ nop
/* 1DA0 */ lwc1   $f4, 0xC($a0)
/* 1DA4 */ lw     $at, GOT_bss($gp)
/* 1DA8 */ swc1   $f4, %lo(bss_1A8)($at)
/* 1DAC */ lwc1   $f6, 0x10($a0)
/* 1DB0 */ lw     $at, GOT_bss($gp)
/* 1DB4 */ swc1   $f6, %lo(bss_1AC)($at)
/* 1DB8 */ lwc1   $f8, 0x14($a0)
/* 1DBC */ lw     $at, GOT_bss($gp)
/* 1DC0 */ swc1   $f8, %lo(bss_1B0)($at)
/* 1DC4 */ lwc1   $f10, 0x18($a0)
/* 1DC8 */ lw     $at, GOT_bss($gp)
/* 1DCC */ swc1   $f10, %lo(bss_1B4)($at)
/* 1DD0 */ lwc1   $f16, 0x1C($a0)
/* 1DD4 */ lw     $at, GOT_bss($gp)
/* 1DD8 */ swc1   $f16, %lo(bss_1B8)($at)
/* 1DDC */ lwc1   $f18, 0x20($a0)
/* 1DE0 */ lw     $at, GOT_bss($gp)
/* 1DE4 */ swc1   $f18, %lo(bss_1BC)($at)
/* 1DE8 */ jr     $ra
/* 1DEC */ nop

# Gives the followed object its two positions back.
glabel camcontrolRestoreFocusPos
/* 1DF0 */ lui    $gp, 0x0
/* 1DF4 */ ori    $gp, $gp, 0x0
/* 1DF8 */ nop
/* 1DFC */ lw     $at, GOT_bss($gp)
/* 1E00 */ lw     $v0, 0x30($a0)
/* 1E04 */ lwc1   $f4, %lo(bss_1A8)($at)
/* 1E08 */ lw     $at, GOT_bss($gp)
/* 1E0C */ swc1   $f4, 0xC($a0)
/* 1E10 */ lwc1   $f6, %lo(bss_1AC)($at)
/* 1E14 */ lw     $at, GOT_bss($gp)
/* 1E18 */ swc1   $f6, 0x10($a0)
/* 1E1C */ lwc1   $f8, %lo(bss_1B0)($at)
/* 1E20 */ lw     $at, GOT_bss($gp)
/* 1E24 */ swc1   $f8, 0x14($a0)
/* 1E28 */ lwc1   $f10, %lo(bss_1B4)($at)
/* 1E2C */ lw     $at, GOT_bss($gp)
/* 1E30 */ swc1   $f10, 0x18($a0)
/* 1E34 */ lwc1   $f16, %lo(bss_1B8)($at)
/* 1E38 */ lw     $at, GOT_bss($gp)
/* 1E3C */ swc1   $f16, 0x1C($a0)
/* 1E40 */ lwc1   $f18, %lo(bss_1BC)($at)
/* 1E44 */ beqz   $v0, .L1E5C
/* 1E48 */ swc1   $f18, 0x20($a0)
/* 1E4C */ lh     $t6, 0x0($a0)
/* 1E50 */ lh     $t7, 0x0($v0)
/* 1E54 */ subu   $t8, $t6, $t7
/* 1E58 */ sh     $t8, 0x0($a0)
.L1E5C:
/* 1E5C */ jr     $ra
/* 1E60 */ nop

# Mean of the last five speeds of the followed object.
glabel camcontrolAverageSpeed
/* 1E64 */ lui    $gp, 0x0
/* 1E68 */ ori    $gp, $gp, 0x0
/* 1E6C */ nop
/* 1E70 */ addiu  $sp, $sp, -0x20
/* 1E74 */ sw     $ra, 0x1C($sp)
/* 1E78 */ sw     $gp, 0x18($sp)
/* 1E7C */ or     $v1, $zero, $zero
/* 1E80 */ or     $v0, $a0, $zero
.L1E84:
/* 1E84 */ lwc1   $f4, 0xBC($v0)
/* 1E88 */ addiu  $v1, $v1, 0x1
/* 1E8C */ slti   $at, $v1, 0x4
/* 1E90 */ addiu  $v0, $v0, 0x4
/* 1E94 */ bnez   $at, .L1E84
/* 1E98 */ swc1   $f4, 0xB4($v0)
/* 1E9C */ lwc1   $f0, 0x24($a1)
/* 1EA0 */ lwc1   $f2, 0x2C($a1)
/* 1EA4 */ mtc1   $zero, $f14
/* 1EA8 */ mul.s  $f6, $f0, $f0
/* 1EAC */ nop
/* 1EB0 */ mul.s  $f8, $f2, $f2
/* 1EB4 */ add.s  $f12, $f6, $f8
/* 1EB8 */ c.lt.s $f14, $f12
/* 1EBC */ nop
/* 1EC0 */ bc1f   .L1EE8
/* 1EC4 */ nop
/* 1EC8 */ lw     $t9, GOT_sqrtf($gp)
/* 1ECC */ sw     $a0, 0x20($sp)
/* 1ED0 */ jalr   $t9
/* 1ED4 */ nop
/* 1ED8 */ mtc1   $zero, $f14
/* 1EDC */ lw     $gp, 0x18($sp)
/* 1EE0 */ lw     $a0, 0x20($sp)
/* 1EE4 */ mov.s  $f12, $f0
.L1EE8:
/* 1EE8 */ swc1   $f14, 0xB4($a0)
/* 1EEC */ lwc1   $f10, 0xB4($a0)
/* 1EF0 */ lwc1   $f16, 0xB8($a0)
/* 1EF4 */ addiu  $v1, $zero, 0x1
/* 1EF8 */ sll    $t6, $v1, 2
/* 1EFC */ add.s  $f18, $f10, $f16
/* 1F00 */ swc1   $f12, 0xC8($a0)
/* 1F04 */ addu   $v0, $a0, $t6
/* 1F08 */ lw     $at, GOT_ro($gp)
/* 1F0C */ swc1   $f18, 0xB4($a0)
/* 1F10 */ lwc1   $f4, 0xB4($a0)
/* 1F14 */ lwc1   $f6, 0xB8($v0)
/* 1F18 */ add.s  $f8, $f4, $f6
/* 1F1C */ swc1   $f8, 0xB4($a0)
/* 1F20 */ lwc1   $f10, 0xB4($a0)
/* 1F24 */ lwc1   $f16, 0xBC($v0)
/* 1F28 */ add.s  $f18, $f10, $f16
/* 1F2C */ swc1   $f18, 0xB4($a0)
/* 1F30 */ lwc1   $f4, 0xB4($a0)
/* 1F34 */ lwc1   $f6, 0xC0($v0)
/* 1F38 */ add.s  $f8, $f4, $f6
/* 1F3C */ swc1   $f8, 0xB4($a0)
/* 1F40 */ lwc1   $f10, 0xB4($a0)
/* 1F44 */ lwc1   $f16, 0xC4($v0)
/* 1F48 */ add.s  $f18, $f10, $f16
/* 1F4C */ swc1   $f18, 0xB4($a0)
/* 1F50 */ lwc1   $f4, 0xB4($a0)
/* 1F54 */ lwc1   $f6, %lo(ro_28)($at)
/* 1F58 */ mul.s  $f8, $f4, $f6
/* 1F5C */ swc1   $f8, 0xB4($a0)
/* 1F60 */ lwc1   $f0, 0xB4($a0)
/* 1F64 */ c.lt.s $f0, $f14
/* 1F68 */ nop
/* 1F6C */ bc1fl  .L1F80
/* 1F70 */ lw     $ra, 0x1C($sp)
/* 1F74 */ neg.s  $f10, $f0
/* 1F78 */ swc1   $f10, 0xB4($a0)
/* 1F7C */ lw     $ra, 0x1C($sp)
.L1F80:
/* 1F80 */ addiu  $sp, $sp, 0x20
/* 1F84 */ jr     $ra
/* 1F88 */ nop

# Looks through the objects near the camera and picks the best one as target.
glabel camcontrolChooseTarget
/* 1F8C */ lui    $gp, 0x0
/* 1F90 */ ori    $gp, $gp, 0x0
/* 1F94 */ nop
/* 1F98 */ addiu  $sp, $sp, -0xC8
/* 1F9C */ sw     $s3, 0x28($sp)
/* 1FA0 */ or     $s3, $a1, $zero
/* 1FA4 */ sw     $ra, 0x44($sp)
/* 1FA8 */ sw     $fp, 0x40($sp)
/* 1FAC */ sw     $gp, 0x3C($sp)
/* 1FB0 */ sw     $s7, 0x38($sp)
/* 1FB4 */ sw     $s6, 0x34($sp)
/* 1FB8 */ sw     $s5, 0x30($sp)
/* 1FBC */ sw     $s4, 0x2C($sp)
/* 1FC0 */ sw     $s2, 0x24($sp)
/* 1FC4 */ sw     $s1, 0x20($sp)
/* 1FC8 */ sw     $s0, 0x1C($sp)
/* 1FCC */ sw     $a0, 0xC8($sp)
/* 1FD0 */ lw     $t6, 0xC8($sp)
/* 1FD4 */ lbu    $t7, 0x11A($t6)
/* 1FD8 */ andi   $t8, $t7, 0x2
/* 1FDC */ beqz   $t8, .L1FEC
/* 1FE0 */ nop
/* 1FE4 */ b      .L233C
/* 1FE8 */ or     $v0, $zero, $zero
.L1FEC:
/* 1FEC */ lw     $t9, GOT_gDLL_hud($gp)
/* 1FF0 */ lui    $at, 0x447A
/* 1FF4 */ mtc1   $at, $f4
/* 1FF8 */ lw     $t9, 0x0($t9)
/* 1FFC */ addiu  $s7, $sp, 0xA8
/* 2000 */ swc1   $f4, 0x10($sp)
/* 2004 */ lw     $t1, 0x0($t9)
/* 2008 */ or     $a0, $s7, $zero
/* 200C */ addiu  $a1, $zero, 0x8
/* 2010 */ lw     $t9, 0x18($t1)  # gDLL_hud[5]
/* 2014 */ addiu  $a2, $zero, 0xFF
/* 2018 */ addiu  $a3, $zero, 0x1
/* 201C */ jalr   $t9
/* 2020 */ nop
/* 2024 */ lw     $gp, 0x3C($sp)
/* 2028 */ or     $fp, $v0, $zero
/* 202C */ blez   $v0, .L2304
/* 2030 */ or     $s2, $zero, $zero
/* 2034 */ addiu  $s4, $sp, 0xA8
/* 2038 */ sll    $t3, $v0, 2
/* 203C */ addu   $t4, $t3, $s4
/* 2040 */ sw     $t4, 0x4C($sp)
/* 2044 */ addiu  $s6, $sp, 0x6C
/* 2048 */ addiu  $s5, $sp, 0x74
/* 204C */ lw     $s0, 0x0($s4)
.L2050:
/* 2050 */ lbu    $t5, 0x36($s0)
/* 2054 */ beql   $t5, $zero, .L22F4
/* 2058 */ lw     $t8, 0x4C($sp)
/* 205C */ lh     $t6, 0x6($s0)
/* 2060 */ andi   $t7, $t6, 0x4000
/* 2064 */ bnel   $t7, $zero, .L22F4
/* 2068 */ lw     $t8, 0x4C($sp)
/* 206C */ lhu    $t8, 0xB0($s0)
/* 2070 */ andi   $t1, $t8, 0x40
/* 2074 */ bnel   $t1, $zero, .L22F4
/* 2078 */ lw     $t8, 0x4C($sp)
/* 207C */ lbu    $a0, 0xAF($s0)
/* 2080 */ andi   $t9, $a0, 0x28
/* 2084 */ bnel   $t9, $zero, .L22F4
/* 2088 */ lw     $t8, 0x4C($sp)
/* 208C */ lw     $t3, 0x50($s0)
/* 2090 */ lbu    $v0, 0xD4($s0)
/* 2094 */ lw     $a3, 0x74($s0)
/* 2098 */ lbu    $t2, 0x9B($t3)
/* 209C */ lw     $a1, 0x78($s0)
/* 20A0 */ or     $v1, $zero, $zero
/* 20A4 */ slt    $at, $v0, $t2
/* 20A8 */ beqz   $at, .L20B8
/* 20AC */ andi   $t4, $a0, 0x80
/* 20B0 */ b      .L20B8
/* 20B4 */ or     $v1, $v0, $zero
.L20B8:
/* 20B8 */ beqz   $a3, .L22F0
/* 20BC */ sll    $t0, $v1, 2
/* 20C0 */ subu   $t0, $t0, $v1
/* 20C4 */ sll    $t0, $t0, 3
/* 20C8 */ addu   $v0, $a3, $t0
/* 20CC */ lwc1   $f8, 0x0($v0)
/* 20D0 */ lwc1   $f6, 0x18($s3)
/* 20D4 */ lwc1   $f16, 0x8($v0)
/* 20D8 */ lwc1   $f10, 0x20($s3)
/* 20DC */ sub.s  $f12, $f6, $f8
/* 20E0 */ beqz   $t4, .L20F4
/* 20E4 */ sub.s  $f14, $f10, $f16
/* 20E8 */ mtc1   $zero, $f2
/* 20EC */ b      .L2104
/* 20F0 */ sll    $t5, $v1, 2
.L20F4:
/* 20F4 */ lwc1   $f18, 0x1C($s3)
/* 20F8 */ lwc1   $f4, 0x4($v0)
/* 20FC */ sub.s  $f2, $f18, $f4
/* 2100 */ sll    $t5, $v1, 2
.L2104:
/* 2104 */ addu   $t5, $t5, $v1
/* 2108 */ addu   $s1, $a1, $t5
/* 210C */ lbu    $t6, 0x2($s1)
/* 2110 */ lui    $at, 0xC2C8
/* 2114 */ sll    $t7, $t6, 2
/* 2118 */ mtc1   $t7, $f6
/* 211C */ nop
/* 2120 */ cvt.s.w $f0, $f6
/* 2124 */ mul.s  $f0, $f0, $f0
/* 2128 */ nop
/* 212C */ mul.s  $f8, $f12, $f12
/* 2130 */ nop
/* 2134 */ mul.s  $f10, $f14, $f14
/* 2138 */ add.s  $f16, $f8, $f10
/* 213C */ c.lt.s $f16, $f0
/* 2140 */ nop
/* 2144 */ bc1f   .L22F0
/* 2148 */ nop
/* 214C */ mtc1   $at, $f18
/* 2150 */ lui    $at, 0x42C8
/* 2154 */ c.lt.s $f18, $f2
/* 2158 */ nop
/* 215C */ bc1fl  .L22F4
/* 2160 */ lw     $t8, 0x4C($sp)
/* 2164 */ mtc1   $at, $f4
/* 2168 */ nop
/* 216C */ c.lt.s $f2, $f4
/* 2170 */ nop
/* 2174 */ bc1fl  .L22F4
/* 2178 */ lw     $t8, 0x4C($sp)
/* 217C */ lw     $t8, GOT_bss($gp)
/* 2180 */ addiu  $at, $zero, 0x5B
/* 2184 */ lw     $t8, %lo(bss_178)($t8)
/* 2188 */ bnel   $t8, $at, .L219C
/* 218C */ lbu    $t1, 0x3($s1)
/* 2190 */ b      .L21D8
/* 2194 */ ori    $a2, $zero, 0x8000
/* 2198 */ lbu    $t1, 0x3($s1)
.L219C:
/* 219C */ lui    $at, 0x4F80
/* 21A0 */ mtc1   $t1, $f6
/* 21A4 */ bgez   $t1, .L21B8
/* 21A8 */ cvt.s.w $f8, $f6
/* 21AC */ mtc1   $at, $f10
/* 21B0 */ nop
/* 21B4 */ add.s  $f8, $f8, $f10
.L21B8:
/* 21B8 */ lw     $at, GOT_ro($gp)
/* 21BC */ lwc1   $f16, %lo(ro_2C)($at)
/* 21C0 */ mul.s  $f18, $f8, $f16
/* 21C4 */ trunc.w.s $f4, $f18
/* 21C8 */ mfc1   $a2, $f4
/* 21CC */ nop
/* 21D0 */ sll    $t3, $a2, 16
/* 21D4 */ sra    $a2, $t3, 16
.L21D8:
/* 21D8 */ trunc.w.s $f6, $f12
/* 21DC */ lw     $t9, GOT_atan2s($gp)
/* 21E0 */ sw     $a2, 0x60($sp)
/* 21E4 */ trunc.w.s $f10, $f14
/* 21E8 */ mfc1   $a0, $f6
/* 21EC */ sw     $a3, 0x68($sp)
/* 21F0 */ sw     $t0, 0x54($sp)
/* 21F4 */ mfc1   $a1, $f10
/* 21F8 */ jalr   $t9
/* 21FC */ nop
/* 2200 */ lh     $t6, 0x0($s3)
/* 2204 */ andi   $t7, $v0, 0xFFFF
/* 2208 */ ori    $at, $zero, 0x8001
/* 220C */ subu   $v1, $t6, $t7
/* 2210 */ slt    $at, $v1, $at
/* 2214 */ lw     $gp, 0x3C($sp)
/* 2218 */ lw     $a2, 0x60($sp)
/* 221C */ lw     $a3, 0x68($sp)
/* 2220 */ bnez   $at, .L2234
/* 2224 */ lw     $t0, 0x54($sp)
/* 2228 */ lui    $at, 0xFFFF
/* 222C */ ori    $at, $at, 0x1
/* 2230 */ addu   $v1, $v1, $at
.L2234:
/* 2234 */ slti   $at, $v1, -0x8000
/* 2238 */ beqz   $at, .L2248
/* 223C */ negu   $t8, $a2
/* 2240 */ ori    $at, $zero, 0xFFFF
/* 2244 */ addu   $v1, $v1, $at
.L2248:
/* 2248 */ slt    $at, $v1, $a2
/* 224C */ beqz   $at, .L22F0
/* 2250 */ slt    $at, $t8, $v1
/* 2254 */ beql   $at, $zero, .L22F4
/* 2258 */ lw     $t8, 0x4C($sp)
/* 225C */ lbu    $t1, 0x4($s1)
/* 2260 */ sll    $t6, $s2, 2
/* 2264 */ addu   $t7, $s7, $t6
/* 2268 */ andi   $t9, $t1, 0x20
/* 226C */ beql   $t9, $zero, .L22EC
/* 2270 */ sw     $s0, 0x0($t7)
/* 2274 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 2278 */ addu   $a0, $t0, $a3
/* 227C */ or     $a1, $s5, $zero
/* 2280 */ jalr   $t9
/* 2284 */ addiu  $s1, $s3, 0xC
/* 2288 */ lw     $gp, 0x3C($sp)
/* 228C */ or     $a0, $s1, $zero
/* 2290 */ or     $a1, $s6, $zero
/* 2294 */ lw     $t9, GOT_voxWorldToCell($gp)
/* 2298 */ jalr   $t9
/* 229C */ nop
/* 22A0 */ lw     $gp, 0x3C($sp)
/* 22A4 */ lh     $t3, 0x6E($sp)
/* 22A8 */ or     $a0, $s5, $zero
/* 22AC */ lw     $t9, GOT_voxLineOfSight($gp)
/* 22B0 */ addiu  $t2, $t3, 0x2
/* 22B4 */ sh     $t2, 0x6E($sp)
/* 22B8 */ or     $a1, $s6, $zero
/* 22BC */ or     $a2, $zero, $zero
/* 22C0 */ or     $a3, $zero, $zero
/* 22C4 */ jalr   $t9
/* 22C8 */ sw     $zero, 0x10($sp)
/* 22CC */ beqz   $v0, .L22F0
/* 22D0 */ lw     $gp, 0x3C($sp)
/* 22D4 */ sll    $t4, $s2, 2
/* 22D8 */ addu   $t5, $s7, $t4
/* 22DC */ sw     $s0, 0x0($t5)
/* 22E0 */ b      .L22F0
/* 22E4 */ addiu  $s2, $s2, 0x1
/* 22E8 */ sw     $s0, 0x0($t7)
.L22EC:
/* 22EC */ addiu  $s2, $s2, 0x1
.L22F0:
/* 22F0 */ lw     $t8, 0x4C($sp)
.L22F4:
/* 22F4 */ addiu  $s4, $s4, 0x4
/* 22F8 */ sltu   $at, $s4, $t8
/* 22FC */ bnel   $at, $zero, .L2050
/* 2300 */ lw     $s0, 0x0($s4)
.L2304:
/* 2304 */ lw     $v1, 0xC8($sp)
/* 2308 */ lbu    $t1, 0x114($v1)
/* 230C */ slt    $at, $t1, $s2
/* 2310 */ bnez   $at, .L231C
/* 2314 */ nop
/* 2318 */ sb     $zero, 0x114($v1)
.L231C:
/* 231C */ beql   $s2, $zero, .L233C
/* 2320 */ or     $v0, $zero, $zero
/* 2324 */ lbu    $t9, 0x114($v1)
/* 2328 */ sll    $t3, $t9, 2
/* 232C */ addu   $t2, $s7, $t3
/* 2330 */ b      .L233C
/* 2334 */ lw     $v0, 0x0($t2)
/* 2338 */ or     $v0, $zero, $zero
.L233C:
/* 233C */ lw     $ra, 0x44($sp)
/* 2340 */ lw     $s0, 0x1C($sp)
/* 2344 */ lw     $s1, 0x20($sp)
/* 2348 */ lw     $s2, 0x24($sp)
/* 234C */ lw     $s3, 0x28($sp)
/* 2350 */ lw     $s4, 0x2C($sp)
/* 2354 */ lw     $s5, 0x30($sp)
/* 2358 */ lw     $s6, 0x34($sp)
/* 235C */ lw     $s7, 0x38($sp)
/* 2360 */ lw     $fp, 0x40($sp)
/* 2364 */ jr     $ra
/* 2368 */ addiu  $sp, $sp, 0xC8

# Creates the target marker, object 0x1FE.
glabel camcontrolCreateMarker
/* 236C */ lui    $gp, 0x0
/* 2370 */ ori    $gp, $gp, 0x0
/* 2374 */ nop
/* 2378 */ addiu  $sp, $sp, -0x28
/* 237C */ sw     $ra, 0x24($sp)
/* 2380 */ sw     $gp, 0x20($sp)
/* 2384 */ lw     $t9, GOT_objNewPlacement($gp)
/* 2388 */ addiu  $a0, $zero, 0x18
/* 238C */ addiu  $a1, $zero, 0x1FE
/* 2390 */ jalr   $t9
/* 2394 */ nop
/* 2398 */ lw     $gp, 0x20($sp)
/* 239C */ or     $a0, $v0, $zero
/* 23A0 */ or     $a1, $zero, $zero
/* 23A4 */ lw     $t9, GOT_objSetupObject($gp)
/* 23A8 */ addiu  $a2, $zero, -0x1
/* 23AC */ addiu  $a3, $zero, -0x1
/* 23B0 */ jalr   $t9
/* 23B4 */ sw     $zero, 0x10($sp)
/* 23B8 */ lw     $gp, 0x20($sp)
/* 23BC */ lw     $ra, 0x24($sp)
/* 23C0 */ lw     $at, GOT_bss($gp)
/* 23C4 */ sw     $v0, %lo(bss_1D0)($at)
/* 23C8 */ jr     $ra
/* 23CC */ addiu  $sp, $sp, 0x28

# Sets colour and size of the target marker by the target's settings and draws it.
glabel camcontrolDrawMarker
/* 23D0 */ lui    $gp, 0x0
/* 23D4 */ ori    $gp, $gp, 0x0
/* 23D8 */ nop
/* 23DC */ addiu  $sp, $sp, -0x38
/* 23E0 */ sw     $s1, 0x2C($sp)
/* 23E4 */ or     $s1, $a0, $zero
/* 23E8 */ sw     $ra, 0x34($sp)
/* 23EC */ sw     $gp, 0x30($sp)
/* 23F0 */ sw     $s0, 0x28($sp)
/* 23F4 */ sw     $a1, 0x3C($sp)
/* 23F8 */ sw     $a2, 0x40($sp)
/* 23FC */ sw     $a3, 0x44($sp)
/* 2400 */ lw     $s0, GOT_bss($gp)
/* 2404 */ lw     $s0, %lo(bss_1D0)($s0)
/* 2408 */ lbu    $v1, 0x36($s0)
/* 240C */ beql   $v1, $zero, .L25C4
/* 2410 */ lw     $ra, 0x34($sp)
/* 2414 */ lw     $v0, GOT_bss($gp)
/* 2418 */ addiu  $at, $zero, 0x3
/* 241C */ lb     $v0, %lo(bss_1CA)($v0)
/* 2420 */ beq    $v0, $at, .L2438
/* 2424 */ addiu  $at, $zero, 0x4
/* 2428 */ beq    $v0, $at, .L2438
/* 242C */ addiu  $at, $zero, 0x1
/* 2430 */ bnel   $v0, $at, .L25C4
/* 2434 */ lw     $ra, 0x34($sp)
.L2438:
/* 2438 */ beqz   $s1, .L2554
/* 243C */ nop
/* 2440 */ lw     $a2, 0x74($s1)
/* 2444 */ beql   $a2, $zero, .L25C4
/* 2448 */ lw     $ra, 0x34($sp)
/* 244C */ lbu    $v0, 0xD4($s1)
/* 2450 */ lw     $t7, 0x78($s1)
/* 2454 */ sll    $t8, $v0, 2
/* 2458 */ addu   $t8, $t8, $v0
/* 245C */ addu   $t9, $t7, $t8
/* 2460 */ lbu    $a0, 0x4($t9)
/* 2464 */ sll    $t6, $v0, 2
/* 2468 */ subu   $t6, $t6, $v0
/* 246C */ andi   $t0, $a0, 0xF
/* 2470 */ sll    $t6, $t6, 3
/* 2474 */ addiu  $a1, $t0, -0x1
/* 2478 */ bgez   $a1, .L2484
/* 247C */ addu   $a3, $t6, $a2
/* 2480 */ or     $a1, $zero, $zero
.L2484:
/* 2484 */ lbu    $t1, 0xAF($s1)
/* 2488 */ andi   $t2, $t1, 0x10
/* 248C */ bnez   $t2, .L24AC
/* 2490 */ addiu  $t1, $s0, 0x10
/* 2494 */ lw     $t3, GOT_bss($gp)
/* 2498 */ lw     $t3, %lo(bss_11C)($t3)
/* 249C */ lbu    $t4, 0x11B($t3)
/* 24A0 */ andi   $t5, $t4, 0x4
/* 24A4 */ bnel   $t5, $zero, .L24B4
/* 24A8 */ lbu    $v0, 0xD8($s1)
.L24AC:
/* 24AC */ addiu  $a1, $a1, 0x6
/* 24B0 */ lbu    $v0, 0xD8($s1)
.L24B4:
/* 24B4 */ addiu  $t2, $s0, 0x14
/* 24B8 */ slti   $at, $v0, 0x4
/* 24BC */ bnel   $at, $zero, .L24CC
/* 24C0 */ lw     $t6, 0x50($s1)
/* 24C4 */ or     $v0, $zero, $zero
/* 24C8 */ lw     $t6, 0x50($s1)
.L24CC:
/* 24CC */ sll    $t7, $v0, 1
/* 24D0 */ lw     $at, GOT_data($gp)
/* 24D4 */ addu   $t8, $t6, $t7
/* 24D8 */ lh     $t9, 0xA2($t8)
/* 24DC */ sh     $t9, %lo(data_0)($at)
/* 24E0 */ lwc1   $f4, 0x0($a3)
/* 24E4 */ swc1   $f4, 0x18($s0)
/* 24E8 */ lwc1   $f6, 0x4($a3)
/* 24EC */ swc1   $f6, 0x1C($s0)
/* 24F0 */ lwc1   $f8, 0x8($a3)
/* 24F4 */ sb     $a1, 0xAD($s0)
/* 24F8 */ addiu  $a3, $s0, 0xC
/* 24FC */ swc1   $f8, 0x20($s0)
/* 2500 */ lw     $t0, 0x30($s1)
/* 2504 */ beqz   $t0, .L2538
/* 2508 */ sw     $t0, 0x30($s0)
/* 250C */ lw     $t9, GOT_carrierFromWorld($gp)
/* 2510 */ lwc1   $f12, 0x18($s0)
/* 2514 */ lwc1   $f14, 0x1C($s0)
/* 2518 */ lw     $a2, 0x20($s0)
/* 251C */ sw     $t0, 0x18($sp)
/* 2520 */ sw     $t2, 0x14($sp)
/* 2524 */ jalr   $t9
/* 2528 */ sw     $t1, 0x10($sp)
/* 252C */ lw     $gp, 0x30($sp)
/* 2530 */ b      .L2554
/* 2534 */ lbu    $v1, 0x36($s0)
.L2538:
/* 2538 */ lwc1   $f10, 0x18($s0)
/* 253C */ lwc1   $f16, 0x1C($s0)
/* 2540 */ lwc1   $f18, 0x20($s0)
/* 2544 */ lbu    $v1, 0x36($s0)
/* 2548 */ swc1   $f10, 0xC($s0)
/* 254C */ swc1   $f16, 0x10($s0)
/* 2550 */ swc1   $f18, 0x14($s0)
.L2554:
/* 2554 */ lw     $at, GOT_ro($gp)
/* 2558 */ sh     $zero, 0x2($s0)
/* 255C */ sh     $zero, 0x4($s0)
/* 2560 */ lwc1   $f4, %lo(ro_30)($at)
/* 2564 */ sb     $v1, 0x37($s0)
/* 2568 */ lui    $at, 0x3F80
/* 256C */ swc1   $f4, 0x8($s0)
/* 2570 */ lw     $t9, GOT_objDrawModel($gp)
/* 2574 */ lw     $t3, 0x4C($sp)
/* 2578 */ mtc1   $at, $f6
/* 257C */ lw     $a3, 0x48($sp)
/* 2580 */ lw     $a2, 0x44($sp)
/* 2584 */ lw     $a1, 0x40($sp)
/* 2588 */ or     $a0, $s0, $zero
/* 258C */ sw     $t3, 0x10($sp)
/* 2590 */ jalr   $t9
/* 2594 */ swc1   $f6, 0x14($sp)
/* 2598 */ lb     $t5, 0xAD($s0)
/* 259C */ lw     $t4, 0x7C($s0)
/* 25A0 */ addiu  $at, $zero, -0x9
/* 25A4 */ sll    $t6, $t5, 2
/* 25A8 */ addu   $t7, $t4, $t6
/* 25AC */ lw     $v0, 0x0($t7)
/* 25B0 */ lw     $gp, 0x30($sp)
/* 25B4 */ lhu    $t8, 0x34($v0)
/* 25B8 */ and    $t9, $t8, $at
/* 25BC */ sh     $t9, 0x34($v0)
/* 25C0 */ lw     $ra, 0x34($sp)
.L25C4:
/* 25C4 */ lw     $s0, 0x28($sp)
/* 25C8 */ lw     $s1, 0x2C($sp)
/* 25CC */ jr     $ra
/* 25D0 */ addiu  $sp, $sp, 0x38

# returns the text number that camcontrolDrawMarker took from the marked object, for the info box
# export 23
glabel camcontrolGetTargetText
/* 25D4 */ lui    $gp, 0x0
/* 25D8 */ ori    $gp, $gp, 0x0
/* 25DC */ nop
/* 25E0 */ lw     $v0, GOT_data($gp)
/* 25E4 */ lh     $v0, %lo(data_0)($v0)
/* 25E8 */ jr     $ra
/* 25EC */ nop

dll_rodata
jtbl_0:
    .gpword .L9D0
    .gpword .L8CC
    .gpword .L918
    .gpword .L964
    .gpword .L998
jtbl_14:
    .gpword .L1024
    .gpword .L132C
    .gpword .L1054
    .gpword .L10C4
    .gpword .L11F8
ro_28:
    .word 0x3E4CCCCD  # 0.2f
ro_2C:
    .word 0x43360A3D  # 182.04f
ro_30:
    .word 0x3DA3D70A  # 0.08f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0xFFFF0000
    .word 0x00F900FC
    .word 0x01020104
    .word 0x01060108
    .word 0x00FA00FD
    .word 0x01030105
    .word 0x01070109
    .word 0xFF000000

dll_bss
bss_0: .space 0x11C
bss_11C: .space 0x4
bss_120: .space 0x50
bss_170: .space 0x4
bss_174: .space 0x4
bss_178: .space 0x4
bss_17C: .space 0x4
bss_180: .space 0x2
bss_182: .space 0x2
bss_184: .space 0x4
bss_188: .space 0x4
bss_18C: .space 0x4
bss_190: .space 0x1
bss_191: .space 0x1
bss_192: .space 0x2
bss_194: .space 0x4
bss_198: .space 0x4
bss_19C: .space 0x4
bss_1A0: .space 0x4
bss_1A4: .space 0x4
bss_1A8: .space 0x4
bss_1AC: .space 0x4
bss_1B0: .space 0x4
bss_1B4: .space 0x4
bss_1B8: .space 0x4
bss_1BC: .space 0x4
bss_1C0: .space 0x4
bss_1C4: .space 0x4
bss_1C8: .space 0x1
bss_1C9: .space 0x1
bss_1CA: .space 0x2
bss_1CC: .space 0x4
bss_1D0: .space 0x4
bss_1D4: .space 0xC
