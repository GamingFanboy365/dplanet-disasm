# DLL 417 (id 0x80D0): DFlog (objects: DFlog)
# text 0x2200, rodata 0x70, data 0x110, bss 0x0
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   DFlog_ctor
dll_dtor   DFlog_dtor
dll_export DFlog_setup  # 0
dll_export DFlog_control  # 1
dll_export DFlog_update  # 2
dll_export DFlog_print  # 3
dll_export DFlog_free  # 4
dll_export DFlog_getModelFlags  # 5
dll_export DFlog_getStateSize  # 6
dll_export DFlog_canMount  # 7
dll_export DFlog_getMountSide  # 8
dll_export DFlog_getSeatPos  # 9
dll_export DFlog_wantsDismount  # 10
dll_export DFlog_getDismountSide  # 11
dll_export DFlog_getFocusPos  # 12
dll_export DFlog_getRideState  # 13
dll_export DFlog_setRideState  # 14
dll_export DFlog_getLean  # 15
dll_export DFlog_getAnimSpeed  # 16
dll_export DFlog_returnZeroExport17  # 17
dll_export DFlog_emptyExport18  # 18
dll_export DFlog_emptyExport19  # 19
dll_export DFlog_emptyExport20  # 20
dll_header_end

dll_got
got_import dllLoad, 0x10
got_import objAddToGroup, 0x14
got_import gDLL_objcollide, 0x18
got_import objHitsOn, 0x1C
got_import objDrawModel, 0x20
got_import dllFree, 0x24
got_import objRemoveFromGroup, 0x28
got_import func_800267A4, 0x2C
got_import vec3fDistance, 0x30
got_import objGetPlayer, 0x34
got_import mtxfFromTransform, 0x38
got_import mtxfTransformPoint, 0x3C
got_import gDLL_camcontrol, 0x40
got_import gDLL_hud, 0x44
got_import joyGetPressed, 0x48
got_import sqrtf, 0x4C
got_import sinCosF_A, 0x50
got_import objGetGroup, 0x54
got_import sinCosF_B, 0x58
got_import objFindNearestInGroup, 0x5C
got_import joyClampStickX, 0x60
got_import D_8008C958, 0x64
got_import D_8008C950, 0x68
got_import arctan2f, 0x6C
got_import gDLL_amsfx, 0x70
got_import gDLL_partfx, 0x74
got_import mathRnd, 0x78
got_import hitTrackGetHeights, 0x7C
dll_gp_relocs
    .word DFlog_setup
    .word DFlog_control
    .word DFlog_print
    .word DFlog_free
    .word DFlog_seqCallback
    .word DFlog_canMount
    .word DFlog_getMountSide
    .word DFlog_wantsDismount
    .word DFlog_getFocusPos
    .word DFlog_setRideState
    .word DFlog_getLean
    .word DFlog_getAnimSpeed
    .word DFlog_updateEnds
    .word DFlog_sampleCurrents
    .word DFlog_updateMotion
    .word DFlog_findWaterHeight
dll_data_relocs
dll_got_end

dll_text

glabel DFlog_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DFlog_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DFlog_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x1C($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s2, 0x24($sp)
/* 003C */ sw     $s1, 0x20($sp)
/* 0040 */ sw     $a1, 0x34($sp)
/* 0044 */ sw     $a2, 0x38($sp)
/* 0048 */ lw     $t9, GOT_dllLoad($gp)
/* 004C */ lw     $s2, 0xB8($s0)
/* 0050 */ addiu  $a0, $zero, 0x1020
/* 0054 */ jalr   $t9
/* 0058 */ addiu  $a1, $zero, 0x1
/* 005C */ lw     $gp, 0x28($sp)
/* 0060 */ or     $a0, $s0, $zero
/* 0064 */ addiu  $a1, $zero, 0xB
/* 0068 */ lw     $t9, GOT_objAddToGroup($gp)
/* 006C */ lw     $at, GOT_data($gp)
/* 0070 */ jalr   $t9
/* 0074 */ sw     $v0, %lo(data_0)($at)
/* 0078 */ lw     $gp, 0x28($sp)
/* 007C */ addiu  $s1, $s2, 0x28C
/* 0080 */ lui    $a2, 0x4
/* 0084 */ lw     $t6, GOT_text($gp)
/* 0088 */ lw     $t1, GOT_gDLL_objcollide($gp)
/* 008C */ ori    $a2, $a2, 0x2
/* 0090 */ addiu  $t6, $t6, %lo(DFlog_seqCallback)
/* 0094 */ sw     $t6, 0xBC($s0)
/* 0098 */ lw     $t7, 0x34($sp)
/* 009C */ or     $a0, $s1, $zero
/* 00A0 */ or     $a1, $zero, $zero
/* 00A4 */ lb     $t9, 0x18($t7)
/* 00A8 */ addiu  $a3, $zero, 0x1
/* 00AC */ sll    $t0, $t9, 8
/* 00B0 */ sh     $t0, 0x0($s0)
/* 00B4 */ lw     $t1, 0x0($t1)
/* 00B8 */ lw     $t2, 0x0($t1)
/* 00BC */ lw     $t9, 0x4($t2)  # gDLL_objcollide[0]
/* 00C0 */ jalr   $t9
/* 00C4 */ nop
/* 00C8 */ lw     $gp, 0x28($sp)
/* 00CC */ addiu  $t3, $zero, 0x8
/* 00D0 */ sw     $t3, 0x10($sp)
/* 00D4 */ lw     $t4, GOT_gDLL_objcollide($gp)
/* 00D8 */ lw     $a2, GOT_data($gp)
/* 00DC */ lw     $a3, GOT_data($gp)
/* 00E0 */ lw     $t4, 0x0($t4)
/* 00E4 */ or     $a0, $s1, $zero
/* 00E8 */ addiu  $a1, $zero, 0x2
/* 00EC */ lw     $t5, 0x0($t4)
/* 00F0 */ addiu  $a2, $a2, %lo(data_EC)
/* 00F4 */ addiu  $a3, $a3, %lo(data_104)
/* 00F8 */ lw     $t9, 0x8($t5)  # gDLL_objcollide[1]
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ or     $a0, $s1, $zero
/* 010C */ addiu  $a1, $zero, 0x2
/* 0110 */ lw     $t7, GOT_gDLL_objcollide($gp)
/* 0114 */ lw     $t6, GOT_data($gp)
/* 0118 */ lw     $a2, GOT_data($gp)
/* 011C */ lw     $t7, 0x0($t7)
/* 0120 */ addiu  $t6, $t6, %lo(data_E8)
/* 0124 */ sw     $t6, 0x10($sp)
/* 0128 */ lw     $t8, 0x0($t7)
/* 012C */ lw     $a3, GOT_data($gp)
/* 0130 */ addiu  $a2, $a2, %lo(data_C8)
/* 0134 */ lw     $t9, 0xC($t8)  # gDLL_objcollide[2]
/* 0138 */ addiu  $a3, $a3, %lo(data_E0)
/* 013C */ jalr   $t9
/* 0140 */ nop
/* 0144 */ lw     $gp, 0x28($sp)
/* 0148 */ or     $a0, $s0, $zero
/* 014C */ or     $a1, $s1, $zero
/* 0150 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 0154 */ lw     $t0, 0x0($t0)
/* 0158 */ lw     $t1, 0x0($t0)
/* 015C */ lw     $t9, 0x20($t1)  # gDLL_objcollide[7]
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $a0, 0x54($s0)
/* 016C */ lw     $gp, 0x28($sp)
/* 0170 */ or     $v1, $zero, $zero
/* 0174 */ lh     $t2, 0x58($a0)
/* 0178 */ or     $v0, $s2, $zero
/* 017C */ ori    $t3, $t2, 0x1
/* 0180 */ sh     $t3, 0x58($a0)
/* 0184 */ lw     $a0, 0x54($s0)
/* 0188 */ lh     $t4, 0x58($a0)
/* 018C */ ori    $t5, $t4, 0x4
/* 0190 */ sh     $t5, 0x58($a0)
/* 0194 */ sb     $zero, 0x4EC($s2)
/* 0198 */ sb     $zero, 0x4ED($s2)
/* 019C */ sb     $zero, 0x4EE($s2)
/* 01A0 */ addiu  $a0, $zero, 0x2
.L1A4:
/* 01A4 */ lwc1   $f4, 0xC($s0)
/* 01A8 */ addiu  $v1, $v1, 0x1
/* 01AC */ addiu  $v0, $v0, 0xC
/* 01B0 */ swc1   $f4, 0x234($v0)
/* 01B4 */ lwc1   $f6, 0x10($s0)
/* 01B8 */ swc1   $f6, 0x238($v0)
/* 01BC */ lwc1   $f8, 0x14($s0)
/* 01C0 */ bne    $v1, $a0, .L1A4
/* 01C4 */ swc1   $f8, 0x23C($v0)
/* 01C8 */ lw     $t9, GOT_text($gp)
/* 01CC */ or     $a0, $s0, $zero
/* 01D0 */ addiu  $t9, $t9, %lo(DFlog_updateEnds)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ mtc1   $zero, $f10
/* 01E0 */ lw     $gp, 0x28($sp)
/* 01E4 */ sh     $zero, 0x4F2($s2)
/* 01E8 */ sh     $zero, 0x4F0($s2)
/* 01EC */ swc1   $f10, 0x288($s2)
/* 01F0 */ lw     $ra, 0x2C($sp)
/* 01F4 */ lw     $s0, 0x1C($sp)
/* 01F8 */ lw     $s1, 0x20($sp)
/* 01FC */ lw     $s2, 0x24($sp)
/* 0200 */ jr     $ra
/* 0204 */ addiu  $sp, $sp, 0x30

# export 1
glabel DFlog_control
/* 0208 */ lui    $gp, 0x0
/* 020C */ ori    $gp, $gp, 0x0
/* 0210 */ nop
/* 0214 */ addiu  $sp, $sp, -0x48
/* 0218 */ sw     $s1, 0x1C($sp)
/* 021C */ or     $s1, $a0, $zero
/* 0220 */ sw     $ra, 0x24($sp)
/* 0224 */ sw     $gp, 0x20($sp)
/* 0228 */ sw     $s0, 0x18($sp)
/* 022C */ lw     $t9, GOT_objHitsOn($gp)
/* 0230 */ lw     $s0, 0xB8($s1)
/* 0234 */ or     $a0, $s1, $zero
/* 0238 */ jalr   $t9
/* 023C */ nop
/* 0240 */ lw     $gp, 0x20($sp)
/* 0244 */ or     $a0, $s1, $zero
/* 0248 */ lw     $t9, GOT_text($gp)
/* 024C */ addiu  $t9, $t9, %lo(DFlog_updateEnds)
/* 0250 */ jalr   $t9
/* 0254 */ nop
/* 0258 */ lw     $gp, 0x20($sp)
/* 025C */ or     $a0, $s1, $zero
/* 0260 */ lw     $t9, GOT_text($gp)
/* 0264 */ addiu  $t9, $t9, %lo(DFlog_sampleCurrents)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x20($sp)
/* 0274 */ or     $a0, $s1, $zero
/* 0278 */ lw     $t9, GOT_text($gp)
/* 027C */ addiu  $t9, $t9, %lo(DFlog_updateMotion)
/* 0280 */ jalr   $t9
/* 0284 */ nop
/* 0288 */ lwc1   $f4, 0x240($s0)
/* 028C */ lui    $at, 0x4120
/* 0290 */ mtc1   $at, $f18
/* 0294 */ swc1   $f4, 0x38($sp)
/* 0298 */ lwc1   $f6, 0x244($s0)
/* 029C */ lw     $gp, 0x20($sp)
/* 02A0 */ lw     $ra, 0x24($sp)
/* 02A4 */ swc1   $f6, 0x3C($sp)
/* 02A8 */ lwc1   $f8, 0x248($s0)
/* 02AC */ mtc1   $zero, $f6
/* 02B0 */ swc1   $f8, 0x40($sp)
/* 02B4 */ lwc1   $f10, 0x260($s0)
/* 02B8 */ swc1   $f6, 0x30($sp)
/* 02BC */ neg.s  $f16, $f10
/* 02C0 */ mul.s  $f4, $f16, $f18
/* 02C4 */ swc1   $f4, 0x2C($sp)
/* 02C8 */ lw     $s0, 0x18($sp)
/* 02CC */ lw     $s1, 0x1C($sp)
/* 02D0 */ jr     $ra
/* 02D4 */ addiu  $sp, $sp, 0x48

# export 2
glabel DFlog_update
/* 02D8 */ sw     $a0, 0x0($sp)
/* 02DC */ jr     $ra
/* 02E0 */ nop

# export 3
glabel DFlog_print
/* 02E4 */ lui    $gp, 0x0
/* 02E8 */ ori    $gp, $gp, 0x0
/* 02EC */ nop
/* 02F0 */ addiu  $sp, $sp, -0x28
/* 02F4 */ sw     $ra, 0x24($sp)
/* 02F8 */ sw     $gp, 0x20($sp)
/* 02FC */ lb     $t6, 0x3F($sp)
/* 0300 */ lw     $t7, 0x38($sp)
/* 0304 */ lui    $at, 0x3F80
/* 0308 */ beql   $t6, $zero, .L32C
/* 030C */ lw     $ra, 0x24($sp)
/* 0310 */ lw     $t9, GOT_objDrawModel($gp)
/* 0314 */ mtc1   $at, $f18
/* 0318 */ sw     $t7, 0x10($sp)
/* 031C */ jalr   $t9
/* 0320 */ swc1   $f18, 0x14($sp)
/* 0324 */ lw     $gp, 0x20($sp)
/* 0328 */ lw     $ra, 0x24($sp)
.L32C:
/* 032C */ addiu  $sp, $sp, 0x28
/* 0330 */ jr     $ra
/* 0334 */ nop

# export 4
glabel DFlog_free
/* 0338 */ lui    $gp, 0x0
/* 033C */ ori    $gp, $gp, 0x0
/* 0340 */ nop
/* 0344 */ addiu  $sp, $sp, -0x20
/* 0348 */ sw     $ra, 0x1C($sp)
/* 034C */ sw     $gp, 0x18($sp)
/* 0350 */ sw     $a0, 0x20($sp)
/* 0354 */ sw     $a1, 0x24($sp)
/* 0358 */ lw     $t9, GOT_dllFree($gp)
/* 035C */ lw     $a0, GOT_data($gp)
/* 0360 */ jalr   $t9
/* 0364 */ lw     $a0, %lo(data_0)($a0)
/* 0368 */ lw     $gp, 0x18($sp)
/* 036C */ lw     $a0, 0x20($sp)
/* 0370 */ addiu  $a1, $zero, 0xB
/* 0374 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x18($sp)
/* 0384 */ lw     $ra, 0x1C($sp)
/* 0388 */ addiu  $sp, $sp, 0x20
/* 038C */ jr     $ra
/* 0390 */ nop

# export 5
glabel DFlog_getModelFlags
/* 0394 */ sw     $a0, 0x0($sp)
/* 0398 */ addiu  $v0, $zero, 0x1
/* 039C */ jr     $ra
/* 03A0 */ nop

# export 6
glabel DFlog_getStateSize
/* 03A4 */ sw     $a0, 0x0($sp)
/* 03A8 */ sw     $a1, 0x4($sp)
/* 03AC */ addiu  $v0, $zero, 0x4F8
/* 03B0 */ jr     $ra
/* 03B4 */ nop

# Turns the hits off during a sequence.
glabel DFlog_seqCallback
/* 03B8 */ lui    $gp, 0x0
/* 03BC */ ori    $gp, $gp, 0x0
/* 03C0 */ nop
/* 03C4 */ addiu  $sp, $sp, -0x20
/* 03C8 */ sw     $ra, 0x1C($sp)
/* 03CC */ sw     $gp, 0x18($sp)
/* 03D0 */ sw     $a1, 0x24($sp)
/* 03D4 */ sw     $a2, 0x28($sp)
/* 03D8 */ sw     $a3, 0x2C($sp)
/* 03DC */ lw     $t9, GOT_func_800267A4($gp)
/* 03E0 */ jalr   $t9
/* 03E4 */ nop
/* 03E8 */ lw     $gp, 0x18($sp)
/* 03EC */ or     $v0, $zero, $zero
/* 03F0 */ lw     $ra, 0x1C($sp)
/* 03F4 */ addiu  $sp, $sp, 0x20
/* 03F8 */ jr     $ra
/* 03FC */ nop

# Export: free, close to the bank and the player within 50 units.
# export 7
glabel DFlog_canMount
/* 0400 */ lui    $gp, 0x0
/* 0404 */ ori    $gp, $gp, 0x0
/* 0408 */ nop
/* 040C */ addiu  $sp, $sp, -0x20
/* 0410 */ sw     $ra, 0x1C($sp)
/* 0414 */ sw     $gp, 0x18($sp)
/* 0418 */ or     $a2, $a0, $zero
/* 041C */ or     $a3, $a1, $zero
/* 0420 */ lw     $v0, 0xB8($a2)
/* 0424 */ lbu    $t6, 0x4EC($v0)
/* 0428 */ bnel   $t6, $zero, .L480
/* 042C */ or     $v0, $zero, $zero
/* 0430 */ lw     $t7, 0x4F4($v0)
/* 0434 */ beql   $t7, $zero, .L480
/* 0438 */ or     $v0, $zero, $zero
/* 043C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0440 */ addiu  $a0, $a3, 0x18
/* 0444 */ addiu  $a1, $a2, 0x18
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lui    $at, 0x4248
/* 0454 */ mtc1   $at, $f4
/* 0458 */ lw     $gp, 0x18($sp)
/* 045C */ or     $v0, $zero, $zero
/* 0460 */ c.lt.s $f0, $f4
/* 0464 */ nop
/* 0468 */ bc1fl  .L484
/* 046C */ lw     $ra, 0x1C($sp)
/* 0470 */ addiu  $v0, $zero, 0x1
/* 0474 */ b      .L484
/* 0478 */ lw     $ra, 0x1C($sp)
/* 047C */ or     $v0, $zero, $zero
.L480:
/* 0480 */ lw     $ra, 0x1C($sp)
.L484:
/* 0484 */ addiu  $sp, $sp, 0x20
/* 0488 */ jr     $ra
/* 048C */ nop

# Export: 1 or 2, on which side of the log the player stands.
# export 8
glabel DFlog_getMountSide
/* 0490 */ lui    $gp, 0x0
/* 0494 */ ori    $gp, $gp, 0x0
/* 0498 */ nop
/* 049C */ addiu  $sp, $sp, -0xA0
/* 04A0 */ sw     $s0, 0x24($sp)
/* 04A4 */ or     $s0, $a0, $zero
/* 04A8 */ sw     $ra, 0x2C($sp)
/* 04AC */ sw     $gp, 0x28($sp)
/* 04B0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 04B4 */ jalr   $t9
/* 04B8 */ nop
/* 04BC */ beqz   $v0, .L5C0
/* 04C0 */ lw     $gp, 0x28($sp)
/* 04C4 */ lh     $t6, 0x0($s0)
/* 04C8 */ mtc1   $zero, $f0
/* 04CC */ lui    $at, 0x3F80
/* 04D0 */ addiu  $t7, $t6, 0x4000
/* 04D4 */ sh     $t7, 0x88($sp)
/* 04D8 */ lh     $t8, 0x2($s0)
/* 04DC */ mtc1   $at, $f4
/* 04E0 */ addiu  $a0, $sp, 0x48
/* 04E4 */ sh     $t8, 0x8A($sp)
/* 04E8 */ lh     $t9, 0x4($s0)
/* 04EC */ sw     $v0, 0x30($sp)
/* 04F0 */ addiu  $a1, $sp, 0x88
/* 04F4 */ sh     $t9, 0x8C($sp)
/* 04F8 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 04FC */ swc1   $f0, 0x94($sp)
/* 0500 */ swc1   $f0, 0x98($sp)
/* 0504 */ swc1   $f0, 0x9C($sp)
/* 0508 */ jalr   $t9
/* 050C */ swc1   $f4, 0x90($sp)
/* 0510 */ lw     $gp, 0x28($sp)
/* 0514 */ mtc1   $zero, $f0
/* 0518 */ addiu  $t0, $sp, 0x44
/* 051C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0520 */ addiu  $t1, $sp, 0x40
/* 0524 */ addiu  $t2, $sp, 0x3C
/* 0528 */ mfc1   $a1, $f0
/* 052C */ mfc1   $a2, $f0
/* 0530 */ sw     $t2, 0x18($sp)
/* 0534 */ sw     $t1, 0x14($sp)
/* 0538 */ sw     $t0, 0x10($sp)
/* 053C */ addiu  $a0, $sp, 0x48
/* 0540 */ jalr   $t9
/* 0544 */ lui    $a3, 0x3F80
/* 0548 */ lwc1   $f6, 0xC($s0)
/* 054C */ lwc1   $f8, 0x44($sp)
/* 0550 */ lwc1   $f16, 0x40($sp)
/* 0554 */ lwc1   $f18, 0x10($s0)
/* 0558 */ mul.s  $f10, $f6, $f8
/* 055C */ lw     $v1, 0x30($sp)
/* 0560 */ lw     $gp, 0x28($sp)
/* 0564 */ mul.s  $f4, $f16, $f18
/* 0568 */ lwc1   $f18, 0x3C($sp)
/* 056C */ add.s  $f6, $f10, $f4
/* 0570 */ lwc1   $f10, 0x14($s0)
/* 0574 */ mul.s  $f4, $f18, $f10
/* 0578 */ lwc1   $f10, 0xC($v1)
/* 057C */ add.s  $f0, $f6, $f4
/* 0580 */ mul.s  $f6, $f10, $f8
/* 0584 */ lwc1   $f4, 0x10($v1)
/* 0588 */ neg.s  $f0, $f0
/* 058C */ mul.s  $f10, $f16, $f4
/* 0590 */ lwc1   $f16, 0x14($v1)
/* 0594 */ mul.s  $f4, $f18, $f16
/* 0598 */ add.s  $f8, $f6, $f10
/* 059C */ mtc1   $zero, $f10
/* 05A0 */ add.s  $f6, $f8, $f4
/* 05A4 */ add.s  $f2, $f6, $f0
/* 05A8 */ c.lt.s $f2, $f10
/* 05AC */ nop
/* 05B0 */ bc1fl  .L5C4
/* 05B4 */ addiu  $v0, $zero, 0x2
/* 05B8 */ b      .L5C4
/* 05BC */ addiu  $v0, $zero, 0x1
.L5C0:
/* 05C0 */ addiu  $v0, $zero, 0x2
.L5C4:
/* 05C4 */ lw     $ra, 0x2C($sp)
/* 05C8 */ lw     $s0, 0x24($sp)
/* 05CC */ addiu  $sp, $sp, 0xA0
/* 05D0 */ jr     $ra
/* 05D4 */ nop

# Export: own position for the rider.
# export 9
glabel DFlog_getSeatPos
/* 05D8 */ lwc1   $f4, 0xC($a0)
/* 05DC */ swc1   $f4, 0x0($a1)
/* 05E0 */ lwc1   $f6, 0x10($a0)
/* 05E4 */ swc1   $f6, 0x0($a2)
/* 05E8 */ lwc1   $f8, 0x14($a0)
/* 05EC */ swc1   $f8, 0x0($a3)
/* 05F0 */ jr     $ra
/* 05F4 */ nop

# Export: B pressed near the bank while the log is slow.
# export 10
glabel DFlog_wantsDismount
/* 05F8 */ lui    $gp, 0x0
/* 05FC */ ori    $gp, $gp, 0x0
/* 0600 */ nop
/* 0604 */ addiu  $sp, $sp, -0x30
/* 0608 */ sw     $s0, 0x1C($sp)
/* 060C */ or     $s0, $a1, $zero
/* 0610 */ sw     $ra, 0x2C($sp)
/* 0614 */ sw     $gp, 0x28($sp)
/* 0618 */ sw     $s2, 0x24($sp)
/* 061C */ sw     $s1, 0x20($sp)
/* 0620 */ sdc1   $f20, 0x10($sp)
/* 0624 */ lw     $s2, 0xB8($a0)
/* 0628 */ lw     $t6, 0x4F4($s2)
/* 062C */ beql   $t6, $zero, .L720
/* 0630 */ lw     $t3, 0x68($s0)
/* 0634 */ lbu    $t7, 0x4EC($s2)
/* 0638 */ addiu  $at, $zero, 0x2
/* 063C */ bnel   $t7, $at, .L720
/* 0640 */ lw     $t3, 0x68($s0)
/* 0644 */ lw     $t8, GOT_gDLL_camcontrol($gp)
/* 0648 */ lw     $t8, 0x0($t8)
/* 064C */ lw     $t9, 0x0($t8)
/* 0650 */ lw     $t9, 0x10($t9)  # gDLL_camcontrol[3]
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ addiu  $at, $zero, 0x56
/* 0660 */ beq    $v0, $at, .L71C
/* 0664 */ lw     $gp, 0x28($sp)
/* 0668 */ addiu  $at, $zero, 0x60
/* 066C */ beql   $v0, $at, .L720
/* 0670 */ lw     $t3, 0x68($s0)
/* 0674 */ lw     $t0, GOT_gDLL_hud($gp)
/* 0678 */ lw     $t0, 0x0($t0)
/* 067C */ lw     $t1, 0x0($t0)
/* 0680 */ lw     $t9, 0x1C($t1)  # gDLL_hud[6]
/* 0684 */ jalr   $t9
/* 0688 */ nop
/* 068C */ bnez   $v0, .L71C
/* 0690 */ lw     $gp, 0x28($sp)
/* 0694 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0698 */ or     $a0, $zero, $zero
/* 069C */ jalr   $t9
/* 06A0 */ nop
/* 06A4 */ andi   $t2, $v0, 0x4000
/* 06A8 */ beqz   $t2, .L71C
/* 06AC */ lw     $gp, 0x28($sp)
/* 06B0 */ or     $s0, $s2, $zero
/* 06B4 */ mtc1   $zero, $f20
/* 06B8 */ addiu  $s2, $zero, 0x18
/* 06BC */ or     $s1, $zero, $zero
.L6C0:
/* 06C0 */ lwc1   $f0, 0x260($s0)
/* 06C4 */ lwc1   $f2, 0x258($s0)
/* 06C8 */ lw     $t9, GOT_sqrtf($gp)
/* 06CC */ mul.s  $f4, $f0, $f0
/* 06D0 */ nop
/* 06D4 */ mul.s  $f6, $f2, $f2
/* 06D8 */ jalr   $t9
/* 06DC */ add.s  $f12, $f4, $f6
/* 06E0 */ addiu  $s1, $s1, 0xC
/* 06E4 */ addiu  $s0, $s0, 0xC
/* 06E8 */ lw     $gp, 0x28($sp)
/* 06EC */ bne    $s1, $s2, .L6C0
/* 06F0 */ add.s  $f20, $f20, $f0
/* 06F4 */ lui    $at, 0x4000
/* 06F8 */ mtc1   $at, $f8
/* 06FC */ or     $v0, $zero, $zero
/* 0700 */ c.lt.s $f20, $f8
/* 0704 */ nop
/* 0708 */ bc1fl  .L744
/* 070C */ lw     $ra, 0x2C($sp)
/* 0710 */ addiu  $v0, $zero, 0x1
/* 0714 */ b      .L744
/* 0718 */ lw     $ra, 0x2C($sp)
.L71C:
/* 071C */ lw     $t3, 0x68($s0)
.L720:
/* 0720 */ or     $a0, $s0, $zero
/* 0724 */ addiu  $a1, $zero, 0x1
/* 0728 */ lw     $t4, 0x0($t3)
/* 072C */ lw     $t9, 0x74($t4)
/* 0730 */ jalr   $t9
/* 0734 */ nop
/* 0738 */ lw     $gp, 0x28($sp)
/* 073C */ or     $v0, $zero, $zero
/* 0740 */ lw     $ra, 0x2C($sp)
.L744:
/* 0744 */ ldc1   $f20, 0x10($sp)
/* 0748 */ lw     $s0, 0x1C($sp)
/* 074C */ lw     $s1, 0x20($sp)
/* 0750 */ lw     $s2, 0x24($sp)
/* 0754 */ jr     $ra
/* 0758 */ addiu  $sp, $sp, 0x30

# Export: always 0.
# export 11
glabel DFlog_getDismountSide
/* 075C */ sw     $a0, 0x0($sp)
/* 0760 */ or     $v0, $zero, $zero
/* 0764 */ jr     $ra
/* 0768 */ nop

# Export: point 30 above the log for the camera.
# export 12
glabel DFlog_getFocusPos
/* 076C */ lui    $gp, 0x0
/* 0770 */ ori    $gp, $gp, 0x0
/* 0774 */ nop
/* 0778 */ addiu  $sp, $sp, -0x88
/* 077C */ sw     $s0, 0x24($sp)
/* 0780 */ or     $s0, $a0, $zero
/* 0784 */ sw     $ra, 0x2C($sp)
/* 0788 */ sw     $gp, 0x28($sp)
/* 078C */ sw     $a1, 0x8C($sp)
/* 0790 */ sw     $a2, 0x90($sp)
/* 0794 */ sw     $a3, 0x94($sp)
/* 0798 */ lwc1   $f4, 0xC($s0)
/* 079C */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 07A0 */ lui    $at, 0x3F80
/* 07A4 */ swc1   $f4, 0x3C($sp)
/* 07A8 */ lwc1   $f6, 0x10($s0)
/* 07AC */ mtc1   $at, $f10
/* 07B0 */ addiu  $a0, $sp, 0x48
/* 07B4 */ swc1   $f6, 0x40($sp)
/* 07B8 */ lwc1   $f8, 0x14($s0)
/* 07BC */ addiu  $a1, $sp, 0x30
/* 07C0 */ swc1   $f8, 0x44($sp)
/* 07C4 */ lh     $t6, 0x0($s0)
/* 07C8 */ sh     $t6, 0x30($sp)
/* 07CC */ lh     $t7, 0x2($s0)
/* 07D0 */ sh     $t7, 0x32($sp)
/* 07D4 */ lh     $t8, 0x4($s0)
/* 07D8 */ swc1   $f10, 0x38($sp)
/* 07DC */ jalr   $t9
/* 07E0 */ sh     $t8, 0x34($sp)
/* 07E4 */ lw     $t9, 0x8C($sp)
/* 07E8 */ lw     $gp, 0x28($sp)
/* 07EC */ lw     $t0, 0x90($sp)
/* 07F0 */ sw     $t9, 0x10($sp)
/* 07F4 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 07F8 */ lw     $t1, 0x94($sp)
/* 07FC */ addiu  $a0, $sp, 0x48
/* 0800 */ addiu  $a1, $zero, 0x0
/* 0804 */ lui    $a2, 0x3FC0
/* 0808 */ lui    $a3, 0xBF80
/* 080C */ sw     $t0, 0x14($sp)
/* 0810 */ jalr   $t9
/* 0814 */ sw     $t1, 0x18($sp)
/* 0818 */ lwc1   $f16, 0xC($s0)
/* 081C */ lw     $t2, 0x8C($sp)
/* 0820 */ lw     $gp, 0x28($sp)
/* 0824 */ lui    $at, 0x41F0
/* 0828 */ swc1   $f16, 0x0($t2)
/* 082C */ lwc1   $f18, 0x10($s0)
/* 0830 */ mtc1   $at, $f4
/* 0834 */ lw     $t3, 0x90($sp)
/* 0838 */ add.s  $f6, $f18, $f4
/* 083C */ swc1   $f6, 0x0($t3)
/* 0840 */ lw     $t4, 0x94($sp)
/* 0844 */ lwc1   $f8, 0x14($s0)
/* 0848 */ swc1   $f8, 0x0($t4)
/* 084C */ lw     $ra, 0x2C($sp)
/* 0850 */ lw     $s0, 0x24($sp)
/* 0854 */ jr     $ra
/* 0858 */ addiu  $sp, $sp, 0x88

# Export: byte 0x4EC (0 = free, 2 = ridden).
# export 13
glabel DFlog_getRideState
/* 085C */ lw     $v1, 0xB8($a0)
/* 0860 */ lbu    $v0, 0x4EC($v1)
/* 0864 */ jr     $ra
/* 0868 */ nop

# Export: sets 0x4EC, tells the player and chooses camera action 0x2B or 1.
# export 14
glabel DFlog_setRideState
/* 086C */ lui    $gp, 0x0
/* 0870 */ ori    $gp, $gp, 0x0
/* 0874 */ nop
/* 0878 */ addiu  $sp, $sp, -0x28
/* 087C */ sw     $ra, 0x1C($sp)
/* 0880 */ sw     $gp, 0x18($sp)
/* 0884 */ sw     $a1, 0x2C($sp)
/* 0888 */ lw     $t9, GOT_objGetPlayer($gp)
/* 088C */ lw     $t6, 0xB8($a0)
/* 0890 */ jalr   $t9
/* 0894 */ sw     $t6, 0x24($sp)
/* 0898 */ lw     $v1, 0x2C($sp)
/* 089C */ lw     $t7, 0x24($sp)
/* 08A0 */ lw     $gp, 0x18($sp)
/* 08A4 */ or     $a0, $v0, $zero
/* 08A8 */ beqz   $v1, .L8F4
/* 08AC */ sb     $v1, 0x4EC($t7)
/* 08B0 */ lw     $t8, 0x68($v0)
/* 08B4 */ addiu  $a1, $zero, 0x1
/* 08B8 */ lw     $t9, 0x0($t8)
/* 08BC */ lw     $t9, 0x74($t9)
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x18($sp)
/* 08CC */ or     $a0, $zero, $zero
/* 08D0 */ addiu  $a1, $zero, 0x2B
/* 08D4 */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 08D8 */ lw     $t0, 0x0($t0)
/* 08DC */ lw     $t1, 0x0($t0)
/* 08E0 */ lw     $t9, 0x24($t1)  # gDLL_camcontrol[8]
/* 08E4 */ jalr   $t9
/* 08E8 */ nop
/* 08EC */ b      .L934
/* 08F0 */ lw     $gp, 0x18($sp)
.L8F4:
/* 08F4 */ lw     $t2, 0x68($a0)
/* 08F8 */ addiu  $a1, $zero, 0x1
/* 08FC */ lw     $t3, 0x0($t2)
/* 0900 */ lw     $t9, 0x78($t3)
/* 0904 */ jalr   $t9
/* 0908 */ nop
/* 090C */ lw     $gp, 0x18($sp)
/* 0910 */ or     $a0, $zero, $zero
/* 0914 */ addiu  $a1, $zero, 0x1
/* 0918 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 091C */ lw     $t4, 0x0($t4)
/* 0920 */ lw     $t5, 0x0($t4)
/* 0924 */ lw     $t9, 0x24($t5)  # gDLL_camcontrol[8]
/* 0928 */ jalr   $t9
/* 092C */ nop
/* 0930 */ lw     $gp, 0x18($sp)
.L934:
/* 0934 */ lw     $ra, 0x1C($sp)
/* 0938 */ addiu  $sp, $sp, 0x28
/* 093C */ jr     $ra
/* 0940 */ nop

# Export: sine of the pitch and its sign for the rider's blend animation.
# export 15
glabel DFlog_getLean
/* 0944 */ lui    $gp, 0x0
/* 0948 */ ori    $gp, $gp, 0x0
/* 094C */ nop
/* 0950 */ addiu  $sp, $sp, -0x20
/* 0954 */ sw     $ra, 0x1C($sp)
/* 0958 */ sw     $gp, 0x18($sp)
/* 095C */ sw     $a0, 0x20($sp)
/* 0960 */ sw     $a1, 0x24($sp)
/* 0964 */ sw     $a2, 0x28($sp)
/* 0968 */ lw     $t9, GOT_sinCosF_A($gp)
/* 096C */ lw     $t6, 0x20($sp)
/* 0970 */ jalr   $t9
/* 0974 */ lh     $a0, 0x2($t6)
/* 0978 */ lw     $t7, 0x20($sp)
/* 097C */ mtc1   $zero, $f4
/* 0980 */ lw     $gp, 0x18($sp)
/* 0984 */ lh     $t8, 0x2($t7)
/* 0988 */ lw     $v0, 0x28($sp)
/* 098C */ lw     $v1, 0x24($sp)
/* 0990 */ blezl  $t8, .L9A4
/* 0994 */ addiu  $t9, $zero, 0x1
/* 0998 */ b      .L9A8
/* 099C */ sw     $zero, 0x0($v0)
/* 09A0 */ addiu  $t9, $zero, 0x1
.L9A4:
/* 09A4 */ sw     $t9, 0x0($v0)
.L9A8:
/* 09A8 */ c.le.s $f4, $f0
/* 09AC */ nop
/* 09B0 */ bc1fl  .L9C4
/* 09B4 */ neg.s  $f6, $f0
/* 09B8 */ b      .L9C8
/* 09BC */ swc1   $f0, 0x0($v1)
/* 09C0 */ neg.s  $f6, $f0
.L9C4:
/* 09C4 */ swc1   $f6, 0x0($v1)
.L9C8:
/* 09C8 */ lw     $ra, 0x1C($sp)
/* 09CC */ addiu  $sp, $sp, 0x20
/* 09D0 */ jr     $ra
/* 09D4 */ nop

# Export: paddle speed 0x288 as animation speed.
# export 16
glabel DFlog_getAnimSpeed
/* 09D8 */ lui    $gp, 0x0
/* 09DC */ ori    $gp, $gp, 0x0
/* 09E0 */ nop
/* 09E4 */ lw     $v0, 0xB8($a0)
/* 09E8 */ lw     $at, GOT_ro($gp)
/* 09EC */ mtc1   $zero, $f6
/* 09F0 */ lwc1   $f0, 0x288($v0)
/* 09F4 */ lwc1   $f4, %lo(ro_0)($at)
/* 09F8 */ lui    $at, 0xBF80
/* 09FC */ c.le.s $f6, $f0
/* 0A00 */ mul.s  $f2, $f0, $f4
/* 0A04 */ bc1fl  .LA18
/* 0A08 */ neg.s  $f12, $f0
/* 0A0C */ b      .LA18
/* 0A10 */ mov.s  $f12, $f0
/* 0A14 */ neg.s  $f12, $f0
.LA18:
/* 0A18 */ mtc1   $at, $f0
/* 0A1C */ lw     $at, GOT_ro($gp)
/* 0A20 */ c.lt.s $f2, $f0
/* 0A24 */ lwc1   $f8, %lo(ro_4)($at)
/* 0A28 */ lui    $at, 0x3F80
/* 0A2C */ mul.s  $f10, $f12, $f8
/* 0A30 */ bc1f   .LA3C
/* 0A34 */ swc1   $f10, 0x0($a1)
/* 0A38 */ mov.s  $f2, $f0
.LA3C:
/* 0A3C */ mtc1   $at, $f0
/* 0A40 */ nop
/* 0A44 */ c.lt.s $f0, $f2
/* 0A48 */ nop
/* 0A4C */ bc1fl  .LA5C
/* 0A50 */ mov.s  $f0, $f2
/* 0A54 */ mov.s  $f2, $f0
/* 0A58 */ mov.s  $f0, $f2
.LA5C:
/* 0A5C */ jr     $ra
/* 0A60 */ nop

# Always 0; bikes give the result of the race here.
# export 17
glabel DFlog_returnZeroExport17
/* 0A64 */ sw     $a0, 0x0($sp)
/* 0A68 */ or     $v0, $zero, $zero
/* 0A6C */ jr     $ra
/* 0A70 */ nop

# Does nothing.
# export 18
glabel DFlog_emptyExport18
/* 0A74 */ sw     $a0, 0x0($sp)
/* 0A78 */ jr     $ra
/* 0A7C */ nop

# Does nothing.
# export 19
glabel DFlog_emptyExport19
/* 0A80 */ sw     $a0, 0x0($sp)
/* 0A84 */ sw     $a1, 0x4($sp)
/* 0A88 */ jr     $ra
/* 0A8C */ nop

# World position of the two ends of the log.
glabel DFlog_updateEnds
/* 0A90 */ lui    $gp, 0x0
/* 0A94 */ ori    $gp, $gp, 0x0
/* 0A98 */ nop
/* 0A9C */ addiu  $sp, $sp, -0xC8
/* 0AA0 */ sw     $s6, 0x3C($sp)
/* 0AA4 */ addiu  $s6, $sp, 0x68
/* 0AA8 */ sw     $ra, 0x44($sp)
/* 0AAC */ sw     $gp, 0x40($sp)
/* 0AB0 */ sw     $s5, 0x38($sp)
/* 0AB4 */ sw     $s4, 0x34($sp)
/* 0AB8 */ sw     $s3, 0x30($sp)
/* 0ABC */ sw     $s2, 0x2C($sp)
/* 0AC0 */ sw     $s1, 0x28($sp)
/* 0AC4 */ sw     $s0, 0x24($sp)
/* 0AC8 */ or     $a2, $a0, $zero
/* 0ACC */ lh     $t6, 0x0($a2)
/* 0AD0 */ lw     $v1, 0xB8($a2)
/* 0AD4 */ lui    $at, 0x3F80
/* 0AD8 */ sh     $t6, 0xA8($sp)
/* 0ADC */ lh     $t7, 0x2($a2)
/* 0AE0 */ mtc1   $at, $f4
/* 0AE4 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0AE8 */ sh     $t7, 0xAA($sp)
/* 0AEC */ lh     $t8, 0x4($a2)
/* 0AF0 */ swc1   $f4, 0xB0($sp)
/* 0AF4 */ or     $a0, $s6, $zero
/* 0AF8 */ sh     $t8, 0xAC($sp)
/* 0AFC */ lwc1   $f6, 0xC($a2)
/* 0B00 */ addiu  $a1, $sp, 0xA8
/* 0B04 */ swc1   $f6, 0xB4($sp)
/* 0B08 */ lwc1   $f8, 0x10($a2)
/* 0B0C */ swc1   $f8, 0xB8($sp)
/* 0B10 */ lwc1   $f10, 0x14($a2)
/* 0B14 */ sw     $v1, 0xC4($sp)
/* 0B18 */ jalr   $t9
/* 0B1C */ swc1   $f10, 0xBC($sp)
/* 0B20 */ lw     $v1, 0xC4($sp)
/* 0B24 */ lw     $gp, 0x40($sp)
/* 0B28 */ or     $s1, $zero, $zero
/* 0B2C */ lbu    $t9, 0x4E4($v1)
/* 0B30 */ addiu  $s5, $v1, 0x28C
/* 0B34 */ addiu  $s2, $v1, 0x240
/* 0B38 */ andi   $t0, $t9, 0xF
/* 0B3C */ blezl  $t0, .LBA4
/* 0B40 */ lw     $ra, 0x44($sp)
/* 0B44 */ lw     $s0, GOT_data($gp)
/* 0B48 */ addiu  $s3, $v1, 0x244
/* 0B4C */ addiu  $s4, $v1, 0x248
/* 0B50 */ addiu  $s0, $s0, %lo(data_EC)
.LB54:
/* 0B54 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0B58 */ or     $a0, $s6, $zero
/* 0B5C */ lw     $a1, 0x0($s0)
/* 0B60 */ lw     $a2, 0x4($s0)
/* 0B64 */ lw     $a3, 0x8($s0)
/* 0B68 */ sw     $s2, 0x10($sp)
/* 0B6C */ sw     $s3, 0x14($sp)
/* 0B70 */ jalr   $t9
/* 0B74 */ sw     $s4, 0x18($sp)
/* 0B78 */ lbu    $t1, 0x258($s5)
/* 0B7C */ addiu  $s1, $s1, 0x1
/* 0B80 */ addiu  $s2, $s2, 0xC
/* 0B84 */ andi   $t2, $t1, 0xF
/* 0B88 */ slt    $at, $s1, $t2
/* 0B8C */ addiu  $s3, $s3, 0xC
/* 0B90 */ addiu  $s4, $s4, 0xC
/* 0B94 */ addiu  $s0, $s0, 0xC
/* 0B98 */ bnez   $at, .LB54
/* 0B9C */ lw     $gp, 0x40($sp)
/* 0BA0 */ lw     $ra, 0x44($sp)
.LBA4:
/* 0BA4 */ lw     $s0, 0x24($sp)
/* 0BA8 */ lw     $s1, 0x28($sp)
/* 0BAC */ lw     $s2, 0x2C($sp)
/* 0BB0 */ lw     $s3, 0x30($sp)
/* 0BB4 */ lw     $s4, 0x34($sp)
/* 0BB8 */ lw     $s5, 0x38($sp)
/* 0BBC */ lw     $s6, 0x3C($sp)
/* 0BC0 */ jr     $ra
/* 0BC4 */ addiu  $sp, $sp, 0xC8

# Adds up the currents of group 0x16 (DFriverflow) near both ends and averages them.
glabel DFlog_sampleCurrents
/* 0BC8 */ lui    $gp, 0x0
/* 0BCC */ ori    $gp, $gp, 0x0
/* 0BD0 */ nop
/* 0BD4 */ addiu  $sp, $sp, -0xB0
/* 0BD8 */ sw     $ra, 0x64($sp)
/* 0BDC */ sw     $fp, 0x60($sp)
/* 0BE0 */ sw     $gp, 0x5C($sp)
/* 0BE4 */ sw     $s7, 0x58($sp)
/* 0BE8 */ sw     $s6, 0x54($sp)
/* 0BEC */ sw     $s5, 0x50($sp)
/* 0BF0 */ sw     $s4, 0x4C($sp)
/* 0BF4 */ sw     $s3, 0x48($sp)
/* 0BF8 */ sw     $s2, 0x44($sp)
/* 0BFC */ sw     $s1, 0x40($sp)
/* 0C00 */ sw     $s0, 0x3C($sp)
/* 0C04 */ sdc1   $f28, 0x30($sp)
/* 0C08 */ sdc1   $f26, 0x28($sp)
/* 0C0C */ sdc1   $f24, 0x20($sp)
/* 0C10 */ sdc1   $f22, 0x18($sp)
/* 0C14 */ sdc1   $f20, 0x10($sp)
/* 0C18 */ lw     $s6, 0xB8($a0)
/* 0C1C */ mtc1   $zero, $f0
/* 0C20 */ addiu  $a0, $sp, 0xA4
/* 0C24 */ or     $fp, $zero, $zero
/* 0C28 */ addiu  $v1, $sp, 0x9C
/* 0C2C */ or     $v0, $s6, $zero
.LC30:
/* 0C30 */ addiu  $v1, $v1, 0x4
/* 0C34 */ sltu   $at, $v1, $a0
/* 0C38 */ swc1   $f0, 0x270($v0)
/* 0C3C */ swc1   $f0, 0x278($v0)
/* 0C40 */ addiu  $v0, $v0, 0x4
/* 0C44 */ bnez   $at, .LC30
/* 0C48 */ sw     $zero, -0x4($v1)
/* 0C4C */ lw     $t9, GOT_objGetGroup($gp)
/* 0C50 */ addiu  $a0, $zero, 0x16
/* 0C54 */ addiu  $a1, $sp, 0x98
/* 0C58 */ jalr   $t9
/* 0C5C */ nop
/* 0C60 */ lw     $t6, 0x98($sp)
/* 0C64 */ lw     $gp, 0x5C($sp)
/* 0C68 */ or     $fp, $zero, $zero
/* 0C6C */ blez   $t6, .LDF0
/* 0C70 */ or     $s7, $v0, $zero
/* 0C74 */ lui    $at, 0x4120
/* 0C78 */ mtc1   $at, $f28
/* 0C7C */ lui    $at, 0x3FC0
/* 0C80 */ mtc1   $at, $f26
/* 0C84 */ lui    $at, 0xC348
/* 0C88 */ mtc1   $at, $f24
/* 0C8C */ lui    $at, 0x4348
/* 0C90 */ mtc1   $at, $f22
/* 0C94 */ addiu  $s5, $zero, 0x2
/* 0C98 */ lw     $s1, 0x0($s7)
.LC9C:
/* 0C9C */ or     $s4, $zero, $zero
/* 0CA0 */ or     $s2, $s6, $zero
/* 0CA4 */ lw     $t7, 0x4C($s1)
/* 0CA8 */ lbu    $t8, 0x1A($t7)
/* 0CAC */ andi   $t9, $t8, 0x1
/* 0CB0 */ beql   $t9, $zero, .LDDC
/* 0CB4 */ lw     $t5, 0x98($sp)
.LCB8:
/* 0CB8 */ lwc1   $f4, 0x10($s1)
/* 0CBC */ lwc1   $f6, 0x244($s2)
/* 0CC0 */ sub.s  $f0, $f4, $f6
/* 0CC4 */ c.le.s $f0, $f22
/* 0CC8 */ nop
/* 0CCC */ bc1fl  .LDD0
/* 0CD0 */ addiu  $s4, $s4, 0x1
/* 0CD4 */ c.le.s $f24, $f0
/* 0CD8 */ nop
/* 0CDC */ bc1fl  .LDD0
/* 0CE0 */ addiu  $s4, $s4, 0x1
/* 0CE4 */ lwc1   $f8, 0xC($s1)
/* 0CE8 */ lwc1   $f10, 0x240($s2)
/* 0CEC */ lwc1   $f16, 0x14($s1)
/* 0CF0 */ lwc1   $f18, 0x248($s2)
/* 0CF4 */ sub.s  $f20, $f8, $f10
/* 0CF8 */ lw     $t9, GOT_sqrtf($gp)
/* 0CFC */ sub.s  $f0, $f16, $f18
/* 0D00 */ mul.s  $f4, $f20, $f20
/* 0D04 */ nop
/* 0D08 */ mul.s  $f6, $f0, $f0
/* 0D0C */ jalr   $t9
/* 0D10 */ add.s  $f12, $f4, $f6
/* 0D14 */ lw     $t0, 0x4C($s1)
/* 0D18 */ lw     $gp, 0x5C($sp)
/* 0D1C */ mov.s  $f20, $f0
/* 0D20 */ lbu    $t1, 0x19($t0)
/* 0D24 */ lui    $at, 0x4F80
/* 0D28 */ mtc1   $t1, $f8
/* 0D2C */ bgez   $t1, .LD40
/* 0D30 */ cvt.s.w $f10, $f8
/* 0D34 */ mtc1   $at, $f16
/* 0D38 */ nop
/* 0D3C */ add.s  $f10, $f10, $f16
.LD40:
/* 0D40 */ mul.s  $f2, $f10, $f26
/* 0D44 */ c.lt.s $f0, $f2
/* 0D48 */ nop
/* 0D4C */ bc1fl  .LDD0
/* 0D50 */ addiu  $s4, $s4, 0x1
/* 0D54 */ sub.s  $f18, $f2, $f20
/* 0D58 */ lwc1   $f4, 0x8($s1)
/* 0D5C */ lw     $t9, GOT_sinCosF_A($gp)
/* 0D60 */ sll    $v0, $s4, 2
/* 0D64 */ div.s  $f20, $f18, $f2
/* 0D68 */ addiu  $t2, $sp, 0x9C
/* 0D6C */ addu   $s3, $v0, $t2
/* 0D70 */ addu   $s0, $s6, $v0
/* 0D74 */ mul.s  $f6, $f4, $f28
/* 0D78 */ lh     $a0, 0x0($s1)
/* 0D7C */ mul.s  $f20, $f20, $f6
/* 0D80 */ jalr   $t9
/* 0D84 */ nop
/* 0D88 */ mul.s  $f16, $f0, $f20
/* 0D8C */ lwc1   $f8, 0x270($s0)
/* 0D90 */ lw     $gp, 0x5C($sp)
/* 0D94 */ add.s  $f10, $f8, $f16
/* 0D98 */ swc1   $f10, 0x270($s0)
/* 0D9C */ lw     $t9, GOT_sinCosF_B($gp)
/* 0DA0 */ lh     $a0, 0x0($s1)
/* 0DA4 */ jalr   $t9
/* 0DA8 */ nop
/* 0DAC */ mul.s  $f4, $f0, $f20
/* 0DB0 */ lwc1   $f18, 0x278($s0)
/* 0DB4 */ lw     $gp, 0x5C($sp)
/* 0DB8 */ add.s  $f6, $f18, $f4
/* 0DBC */ swc1   $f6, 0x278($s0)
/* 0DC0 */ lw     $t3, 0x0($s3)
/* 0DC4 */ addiu  $t4, $t3, 0x1
/* 0DC8 */ sw     $t4, 0x0($s3)
/* 0DCC */ addiu  $s4, $s4, 0x1
.LDD0:
/* 0DD0 */ bne    $s4, $s5, .LCB8
/* 0DD4 */ addiu  $s2, $s2, 0xC
/* 0DD8 */ lw     $t5, 0x98($sp)
.LDDC:
/* 0DDC */ addiu  $fp, $fp, 0x1
/* 0DE0 */ addiu  $s7, $s7, 0x4
/* 0DE4 */ slt    $at, $fp, $t5
/* 0DE8 */ bnel   $at, $zero, .LC9C
/* 0DEC */ lw     $s1, 0x0($s7)
.LDF0:
/* 0DF0 */ or     $a0, $zero, $zero
/* 0DF4 */ addiu  $v1, $sp, 0x9C
/* 0DF8 */ addiu  $a2, $sp, 0xA4
.LDFC:
/* 0DFC */ lw     $a1, 0x0($v1)
/* 0E00 */ beql   $a1, $zero, .LE40
/* 0E04 */ addiu  $v1, $v1, 0x4
/* 0E08 */ mtc1   $a1, $f16
/* 0E0C */ addu   $v0, $s6, $a0
/* 0E10 */ lwc1   $f8, 0x270($v0)
/* 0E14 */ cvt.s.w $f10, $f16
/* 0E18 */ lwc1   $f4, 0x278($v0)
/* 0E1C */ div.s  $f18, $f8, $f10
/* 0E20 */ swc1   $f18, 0x270($v0)
/* 0E24 */ lw     $t6, 0x0($v1)
/* 0E28 */ mtc1   $t6, $f6
/* 0E2C */ nop
/* 0E30 */ cvt.s.w $f16, $f6
/* 0E34 */ div.s  $f8, $f4, $f16
/* 0E38 */ swc1   $f8, 0x278($v0)
/* 0E3C */ addiu  $v1, $v1, 0x4
.LE40:
/* 0E40 */ bne    $v1, $a2, .LDFC
/* 0E44 */ addiu  $a0, $a0, 0x4
/* 0E48 */ lw     $ra, 0x64($sp)
/* 0E4C */ ldc1   $f20, 0x10($sp)
/* 0E50 */ ldc1   $f22, 0x18($sp)
/* 0E54 */ ldc1   $f24, 0x20($sp)
/* 0E58 */ ldc1   $f26, 0x28($sp)
/* 0E5C */ ldc1   $f28, 0x30($sp)
/* 0E60 */ lw     $s0, 0x3C($sp)
/* 0E64 */ lw     $s1, 0x40($sp)
/* 0E68 */ lw     $s2, 0x44($sp)
/* 0E6C */ lw     $s3, 0x48($sp)
/* 0E70 */ lw     $s4, 0x4C($sp)
/* 0E74 */ lw     $s5, 0x50($sp)
/* 0E78 */ lw     $s6, 0x54($sp)
/* 0E7C */ lw     $s7, 0x58($sp)
/* 0E80 */ lw     $fp, 0x60($sp)
/* 0E84 */ jr     $ra
/* 0E88 */ addiu  $sp, $sp, 0xB0

# Paddling, steering, current, floating of both ends, collision with bump sound 0x76D.
glabel DFlog_updateMotion
/* 0E8C */ lui    $gp, 0x0
/* 0E90 */ ori    $gp, $gp, 0x0
/* 0E94 */ nop
/* 0E98 */ addiu  $sp, $sp, -0x100
/* 0E9C */ sw     $s5, 0x4C($sp)
/* 0EA0 */ or     $s5, $a0, $zero
/* 0EA4 */ sw     $ra, 0x54($sp)
/* 0EA8 */ sw     $gp, 0x50($sp)
/* 0EAC */ sw     $s4, 0x48($sp)
/* 0EB0 */ sw     $s3, 0x44($sp)
/* 0EB4 */ sw     $s2, 0x40($sp)
/* 0EB8 */ sw     $s1, 0x3C($sp)
/* 0EBC */ sw     $s0, 0x38($sp)
/* 0EC0 */ sdc1   $f22, 0x30($sp)
/* 0EC4 */ sdc1   $f20, 0x28($sp)
/* 0EC8 */ lw     $at, GOT_ro($gp)
/* 0ECC */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 0ED0 */ lw     $s4, 0xB8($s5)
/* 0ED4 */ lwc1   $f4, %lo(ro_8)($at)
/* 0ED8 */ sb     $zero, 0x8D($sp)
/* 0EDC */ addiu  $a0, $zero, 0x17
/* 0EE0 */ or     $a1, $s5, $zero
/* 0EE4 */ addiu  $a2, $sp, 0xBC
/* 0EE8 */ jalr   $t9
/* 0EEC */ swc1   $f4, 0xBC($sp)
/* 0EF0 */ lw     $gp, 0x50($sp)
/* 0EF4 */ beqz   $v0, .LFBC
/* 0EF8 */ sw     $v0, 0x4F4($s4)
/* 0EFC */ lw     $t9, GOT_vec3fDistance($gp)
/* 0F00 */ lw     $s0, 0x4C($v0)
/* 0F04 */ addiu  $a0, $s5, 0x18
/* 0F08 */ jalr   $t9
/* 0F0C */ addiu  $a1, $v0, 0x18
/* 0F10 */ swc1   $f0, 0xBC($sp)
/* 0F14 */ lbu    $t6, 0x4EC($s4)
/* 0F18 */ addiu  $v0, $zero, 0x2
/* 0F1C */ lw     $gp, 0x50($sp)
/* 0F20 */ bne    $v0, $t6, .LF34
/* 0F24 */ lui    $at, 0x3F00
/* 0F28 */ lw     $at, GOT_ro($gp)
/* 0F2C */ b      .LF3C
/* 0F30 */ lwc1   $f2, %lo(ro_C)($at)
.LF34:
/* 0F34 */ mtc1   $at, $f2
/* 0F38 */ nop
.LF3C:
/* 0F3C */ lh     $t7, 0x1A($s0)
/* 0F40 */ or     $s0, $s4, $zero
/* 0F44 */ or     $s2, $zero, $zero
/* 0F48 */ mtc1   $t7, $f6
/* 0F4C */ nop
/* 0F50 */ cvt.s.w $f8, $f6
/* 0F54 */ c.lt.s $f0, $f8
/* 0F58 */ nop
/* 0F5C */ bc1fl  .LFBC
/* 0F60 */ sw     $zero, 0x4F4($s4)
/* 0F64 */ lwc1   $f16, 0x258($s0)
/* 0F68 */ addiu  $s2, $s2, 0x1
/* 0F6C */ lwc1   $f20, 0x260($s0)
/* 0F70 */ mul.s  $f22, $f16, $f2
/* 0F74 */ beq    $s2, $v0, .LFA0
/* 0F78 */ nop
.LF7C:
/* 0F7C */ mul.s  $f18, $f20, $f2
/* 0F80 */ lwc1   $f16, 0x264($s0)
/* 0F84 */ lwc1   $f20, 0x26C($s0)
/* 0F88 */ addiu  $s2, $s2, 0x1
/* 0F8C */ swc1   $f22, 0x258($s0)
/* 0F90 */ mul.s  $f22, $f16, $f2
/* 0F94 */ addiu  $s0, $s0, 0xC
/* 0F98 */ bne    $s2, $v0, .LF7C
/* 0F9C */ swc1   $f18, 0x254($s0)
.LFA0:
/* 0FA0 */ mul.s  $f18, $f20, $f2
/* 0FA4 */ addiu  $s0, $s0, 0xC
/* 0FA8 */ swc1   $f22, 0x24C($s0)
/* 0FAC */ swc1   $f18, 0x254($s0)
/* 0FB0 */ b      .LFC0
/* 0FB4 */ lbu    $t8, 0x4EC($s4)
/* 0FB8 */ sw     $zero, 0x4F4($s4)
.LFBC:
/* 0FBC */ lbu    $t8, 0x4EC($s4)
.LFC0:
/* 0FC0 */ lw     $at, GOT_ro($gp)
/* 0FC4 */ addiu  $v0, $zero, 0x2
/* 0FC8 */ bne    $v0, $t8, .L1184
/* 0FCC */ lwc1   $f20, %lo(ro_14)($at)
/* 0FD0 */ lw     $t9, GOT_gDLL_camcontrol($gp)
/* 0FD4 */ lw     $t9, 0x0($t9)
/* 0FD8 */ lw     $t4, 0x0($t9)
/* 0FDC */ lw     $t9, 0x10($t4)  # gDLL_camcontrol[3]
/* 0FE0 */ jalr   $t9
/* 0FE4 */ nop
/* 0FE8 */ addiu  $at, $zero, 0x60
/* 0FEC */ beq    $v0, $at, .L1184
/* 0FF0 */ lw     $gp, 0x50($sp)
/* 0FF4 */ lw     $t9, GOT_joyClampStickX($gp)
/* 0FF8 */ or     $a0, $zero, $zero
/* 0FFC */ jalr   $t9
/* 1000 */ nop
/* 1004 */ lw     $gp, 0x50($sp)
/* 1008 */ mtc1   $v0, $f10
/* 100C */ or     $a0, $zero, $zero
/* 1010 */ lw     $at, GOT_ro($gp)
/* 1014 */ cvt.s.w $f4, $f10
/* 1018 */ lwc1   $f6, %lo(ro_18)($at)
/* 101C */ mul.s  $f8, $f4, $f6
/* 1020 */ swc1   $f8, 0x280($s4)
/* 1024 */ lw     $t9, GOT_joyGetPressed($gp)
/* 1028 */ jalr   $t9
/* 102C */ nop
/* 1030 */ andi   $t5, $v0, 0x8000
/* 1034 */ beqz   $t5, .L106C
/* 1038 */ lw     $gp, 0x50($sp)
/* 103C */ lw     $at, GOT_ro($gp)
/* 1040 */ lwc1   $f0, 0x288($s4)
/* 1044 */ lwc1   $f10, %lo(ro_1C)($at)
/* 1048 */ lw     $at, GOT_ro($gp)
/* 104C */ sub.s  $f4, $f10, $f0
/* 1050 */ lwc1   $f6, %lo(ro_20)($at)
/* 1054 */ lw     $at, GOT_ro($gp)
/* 1058 */ div.s  $f8, $f4, $f6
/* 105C */ lwc1   $f10, %lo(ro_24)($at)
/* 1060 */ mul.s  $f12, $f8, $f10
/* 1064 */ b      .L107C
/* 1068 */ add.s  $f4, $f0, $f12
.L106C:
/* 106C */ lw     $at, GOT_ro($gp)
/* 1070 */ lwc1   $f0, 0x288($s4)
/* 1074 */ lwc1   $f12, %lo(ro_28)($at)
/* 1078 */ add.s  $f4, $f0, $f12
.L107C:
/* 107C */ or     $a0, $zero, $zero
/* 1080 */ swc1   $f4, 0x288($s4)
/* 1084 */ lw     $t9, GOT_joyGetPressed($gp)
/* 1088 */ jalr   $t9
/* 108C */ nop
/* 1090 */ andi   $t6, $v0, 0x8000
/* 1094 */ beqz   $t6, .L10C4
/* 1098 */ lw     $gp, 0x50($sp)
/* 109C */ lw     $at, GOT_ro($gp)
/* 10A0 */ lwc1   $f6, 0x25C($s4)
/* 10A4 */ lwc1   $f4, 0x268($s4)
/* 10A8 */ lwc1   $f8, %lo(ro_2C)($at)
/* 10AC */ lw     $at, GOT_ro($gp)
/* 10B0 */ add.s  $f10, $f6, $f8
/* 10B4 */ swc1   $f10, 0x25C($s4)
/* 10B8 */ lwc1   $f6, %lo(ro_30)($at)
/* 10BC */ sub.s  $f8, $f4, $f6
/* 10C0 */ swc1   $f8, 0x268($s4)
.L10C4:
/* 10C4 */ lw     $t9, GOT_joyGetPressed($gp)
/* 10C8 */ or     $a0, $zero, $zero
/* 10CC */ jalr   $t9
/* 10D0 */ nop
/* 10D4 */ andi   $t7, $v0, 0x8000
/* 10D8 */ beqz   $t7, .L10EC
/* 10DC */ lw     $gp, 0x50($sp)
/* 10E0 */ lw     $at, GOT_ro($gp)
/* 10E4 */ b      .L10F4
/* 10E8 */ lwc1   $f12, %lo(ro_34)($at)
.L10EC:
/* 10EC */ lw     $at, GOT_ro($gp)
/* 10F0 */ lwc1   $f12, %lo(ro_38)($at)
.L10F4:
/* 10F4 */ mtc1   $zero, $f22
/* 10F8 */ lwc1   $f0, 0x288($s4)
/* 10FC */ lwc1   $f10, 0x284($s4)
/* 1100 */ c.lt.s $f0, $f22
/* 1104 */ sub.s  $f4, $f10, $f12
/* 1108 */ bc1f   .L1118
/* 110C */ swc1   $f4, 0x284($s4)
/* 1110 */ b      .L1140
/* 1114 */ swc1   $f22, 0x288($s4)
.L1118:
/* 1118 */ lw     $at, GOT_ro($gp)
/* 111C */ lwc1   $f2, %lo(ro_3C)($at)
/* 1120 */ c.lt.s $f2, $f0
/* 1124 */ nop
/* 1128 */ bc1fl  .L113C
/* 112C */ mov.s  $f12, $f0
/* 1130 */ b      .L113C
/* 1134 */ mov.s  $f12, $f2
/* 1138 */ mov.s  $f12, $f0
.L113C:
/* 113C */ swc1   $f12, 0x288($s4)
.L1140:
/* 1140 */ lw     $at, GOT_ro($gp)
/* 1144 */ lwc1   $f0, 0x284($s4)
/* 1148 */ lwc1   $f2, %lo(ro_40)($at)
/* 114C */ c.lt.s $f0, $f2
/* 1150 */ nop
/* 1154 */ bc1fl  .L1168
/* 1158 */ c.lt.s $f22, $f0
/* 115C */ b      .L1184
/* 1160 */ swc1   $f2, 0x284($s4)
/* 1164 */ c.lt.s $f22, $f0
.L1168:
/* 1168 */ nop
/* 116C */ bc1fl  .L1180
/* 1170 */ mov.s  $f12, $f0
/* 1174 */ b      .L1180
/* 1178 */ mov.s  $f12, $f22
/* 117C */ mov.s  $f12, $f0
.L1180:
/* 1180 */ swc1   $f12, 0x284($s4)
.L1184:
/* 1184 */ lw     $t9, GOT_sinCosF_A($gp)
/* 1188 */ mtc1   $zero, $f22
/* 118C */ lh     $a0, 0x0($s5)
/* 1190 */ jalr   $t9
/* 1194 */ nop
/* 1198 */ lwc1   $f6, 0x284($s4)
/* 119C */ lw     $gp, 0x50($sp)
/* 11A0 */ mul.s  $f8, $f0, $f6
/* 11A4 */ lw     $t9, GOT_sinCosF_B($gp)
/* 11A8 */ swc1   $f8, 0xC4($sp)
/* 11AC */ jalr   $t9
/* 11B0 */ lh     $a0, 0x0($s5)
/* 11B4 */ lwc1   $f10, 0x284($s4)
/* 11B8 */ lwc1   $f16, 0xC4($sp)
/* 11BC */ lwc1   $f4, 0x258($s4)
/* 11C0 */ mul.s  $f2, $f0, $f10
/* 11C4 */ lwc1   $f8, 0x260($s4)
/* 11C8 */ add.s  $f6, $f4, $f16
/* 11CC */ lw     $gp, 0x50($sp)
/* 11D0 */ lwc1   $f4, 0x264($s4)
/* 11D4 */ swc1   $f6, 0x258($s4)
/* 11D8 */ add.s  $f10, $f8, $f2
/* 11DC */ lwc1   $f8, 0x26C($s4)
/* 11E0 */ add.s  $f6, $f4, $f16
/* 11E4 */ swc1   $f10, 0x260($s4)
/* 11E8 */ add.s  $f10, $f8, $f2
/* 11EC */ swc1   $f6, 0x264($s4)
/* 11F0 */ swc1   $f10, 0x26C($s4)
/* 11F4 */ lh     $a0, 0x0($s5)
/* 11F8 */ lw     $t9, GOT_sinCosF_A($gp)
/* 11FC */ addiu  $a0, $a0, 0x4000
/* 1200 */ sll    $t8, $a0, 16
/* 1204 */ jalr   $t9
/* 1208 */ sra    $a0, $t8, 16
/* 120C */ lwc1   $f4, 0x280($s4)
/* 1210 */ lw     $gp, 0x50($sp)
/* 1214 */ mul.s  $f6, $f0, $f4
/* 1218 */ swc1   $f6, 0xC4($sp)
/* 121C */ lh     $a0, 0x0($s5)
/* 1220 */ addiu  $a0, $a0, 0x4000
/* 1224 */ sll    $t9, $a0, 16
/* 1228 */ sra    $a0, $t9, 16
/* 122C */ lw     $t9, GOT_sinCosF_B($gp)
/* 1230 */ jalr   $t9
/* 1234 */ nop
/* 1238 */ lw     $gp, 0x50($sp)
/* 123C */ lwc1   $f8, 0x280($s4)
/* 1240 */ lwc1   $f16, 0xC4($sp)
/* 1244 */ lw     $at, GOT_ro($gp)
/* 1248 */ mul.s  $f2, $f0, $f8
/* 124C */ lwc1   $f10, 0x258($s4)
/* 1250 */ lwc1   $f12, %lo(ro_44)($at)
/* 1254 */ lw     $at, GOT_ro($gp)
/* 1258 */ lwc1   $f8, 0x260($s4)
/* 125C */ mul.s  $f4, $f16, $f12
/* 1260 */ lwc1   $f14, %lo(ro_48)($at)
/* 1264 */ lw     $t9, GOT_text($gp)
/* 1268 */ or     $a0, $s5, $zero
/* 126C */ addiu  $t9, $t9, %lo(DFlog_findWaterHeight)
/* 1270 */ add.s  $f6, $f10, $f4
/* 1274 */ mul.s  $f10, $f2, $f12
/* 1278 */ swc1   $f6, 0x258($s4)
/* 127C */ lwc1   $f6, 0x264($s4)
/* 1280 */ add.s  $f4, $f8, $f10
/* 1284 */ mul.s  $f8, $f16, $f14
/* 1288 */ swc1   $f4, 0x260($s4)
/* 128C */ lwc1   $f4, 0x26C($s4)
/* 1290 */ sub.s  $f10, $f6, $f8
/* 1294 */ mul.s  $f6, $f2, $f14
/* 1298 */ swc1   $f10, 0x264($s4)
/* 129C */ sub.s  $f8, $f4, $f6
/* 12A0 */ swc1   $f8, 0x26C($s4)
/* 12A4 */ lw     $a3, 0x14($s5)
/* 12A8 */ lw     $a2, 0xC($s5)
/* 12AC */ jalr   $t9
/* 12B0 */ lw     $a1, 0x10($s5)
/* 12B4 */ lw     $gp, 0x50($sp)
/* 12B8 */ swc1   $f0, 0xD0($sp)
/* 12BC */ or     $s2, $zero, $zero
/* 12C0 */ or     $s0, $s4, $zero
/* 12C4 */ or     $s3, $zero, $zero
/* 12C8 */ or     $t1, $s4, $zero
/* 12CC */ addiu  $t0, $sp, 0xC8
.L12D0:
/* 12D0 */ lw     $at, GOT_ro($gp)
/* 12D4 */ lwc1   $f10, 0x270($t1)
/* 12D8 */ lwc1   $f8, 0x258($s0)
/* 12DC */ lwc1   $f18, %lo(ro_4C)($at)
/* 12E0 */ lw     $at, GOT_ro($gp)
/* 12E4 */ lwc1   $f4, %lo(ro_50)($at)
/* 12E8 */ lw     $at, GOT_ro($gp)
/* 12EC */ mul.s  $f6, $f10, $f4
/* 12F0 */ sub.s  $f10, $f8, $f6
/* 12F4 */ swc1   $f10, 0x258($s0)
/* 12F8 */ lwc1   $f4, 0x278($t1)
/* 12FC */ lwc1   $f8, %lo(ro_54)($at)
/* 1300 */ lwc1   $f10, 0x260($s0)
/* 1304 */ mul.s  $f6, $f4, $f8
/* 1308 */ lwc1   $f8, 0x258($s0)
/* 130C */ sub.s  $f4, $f10, $f6
/* 1310 */ mul.s  $f10, $f8, $f18
/* 1314 */ swc1   $f4, 0x260($s0)
/* 1318 */ lwc1   $f6, 0x260($s0)
/* 131C */ mul.s  $f4, $f6, $f18
/* 1320 */ swc1   $f10, 0x258($s0)
/* 1324 */ lwc1   $f0, 0x258($s0)
/* 1328 */ swc1   $f4, 0x260($s0)
/* 132C */ lwc1   $f2, 0x260($s0)
/* 1330 */ lw     $t9, GOT_sqrtf($gp)
/* 1334 */ sw     $t1, 0x74($sp)
/* 1338 */ mul.s  $f8, $f2, $f2
/* 133C */ sw     $t0, 0x6C($sp)
/* 1340 */ mul.s  $f10, $f0, $f0
/* 1344 */ jalr   $t9
/* 1348 */ add.s  $f12, $f8, $f10
/* 134C */ c.lt.s $f20, $f0
/* 1350 */ lw     $gp, 0x50($sp)
/* 1354 */ lw     $t0, 0x6C($sp)
/* 1358 */ lw     $t1, 0x74($sp)
/* 135C */ bc1f   .L138C
/* 1360 */ swc1   $f0, 0xBC($sp)
/* 1364 */ div.s  $f6, $f20, $f0
/* 1368 */ swc1   $f6, 0xBC($sp)
/* 136C */ lwc1   $f8, 0xBC($sp)
/* 1370 */ lwc1   $f4, 0x258($s0)
/* 1374 */ lwc1   $f6, 0x260($s0)
/* 1378 */ mul.s  $f10, $f4, $f8
/* 137C */ swc1   $f10, 0x258($s0)
/* 1380 */ lwc1   $f4, 0xBC($sp)
/* 1384 */ mul.s  $f8, $f6, $f4
/* 1388 */ swc1   $f8, 0x260($s0)
.L138C:
/* 138C */ lw     $t9, GOT_text($gp)
/* 1390 */ lw     $a1, 0x244($s0)
/* 1394 */ lw     $a2, 0x240($s0)
/* 1398 */ lw     $a3, 0x248($s0)
/* 139C */ addiu  $t9, $t9, %lo(DFlog_findWaterHeight)
/* 13A0 */ sw     $t1, 0x74($sp)
/* 13A4 */ sw     $t0, 0x6C($sp)
/* 13A8 */ jalr   $t9
/* 13AC */ or     $a0, $s5, $zero
/* 13B0 */ lw     $t0, 0x6C($sp)
/* 13B4 */ lw     $gp, 0x50($sp)
/* 13B8 */ lw     $t1, 0x74($sp)
/* 13BC */ swc1   $f0, 0x0($t0)
/* 13C0 */ lwc1   $f2, 0x244($s0)
/* 13C4 */ lui    $at, 0xC000
/* 13C8 */ mtc1   $at, $f14
/* 13CC */ sub.s  $f10, $f0, $f2
/* 13D0 */ lui    $at, 0x4000
/* 13D4 */ mtc1   $at, $f16
/* 13D8 */ addiu  $t2, $zero, 0x1
/* 13DC */ c.lt.s $f14, $f10
/* 13E0 */ lw     $t3, GOT_D_8008C958($gp)
/* 13E4 */ bc1fl  .L1490
/* 13E8 */ lwc1   $f12, 0x0($t0)
/* 13EC */ lwc1   $f6, 0x0($t0)
/* 13F0 */ lwc1   $f4, 0xD0($sp)
/* 13F4 */ sub.s  $f0, $f6, $f2
/* 13F8 */ c.lt.s $f0, $f16
/* 13FC */ nop
/* 1400 */ bc1fl  .L1490
/* 1404 */ lwc1   $f12, 0x0($t0)
/* 1408 */ lwc1   $f8, 0x10($s5)
/* 140C */ sub.s  $f12, $f4, $f8
/* 1410 */ c.lt.s $f14, $f12
/* 1414 */ nop
/* 1418 */ bc1fl  .L15B0
/* 141C */ lwc1   $f4, 0x258($s0)
/* 1420 */ c.lt.s $f12, $f16
/* 1424 */ nop
/* 1428 */ bc1fl  .L15B0
/* 142C */ lwc1   $f4, 0x258($s0)
/* 1430 */ lw     $at, GOT_ro($gp)
/* 1434 */ lwc1   $f10, 0x25C($s0)
/* 1438 */ addiu  $t6, $sp, 0x90
/* 143C */ lwc1   $f6, %lo(ro_58)($at)
/* 1440 */ addu   $s1, $s3, $t6
/* 1444 */ sll    $t7, $s2, 1
/* 1448 */ mul.s  $f4, $f0, $f6
/* 144C */ addu   $v1, $s4, $t7
/* 1450 */ add.s  $f8, $f10, $f4
/* 1454 */ swc1   $f8, 0x25C($s0)
/* 1458 */ lwc1   $f6, 0x25C($s0)
/* 145C */ mul.s  $f10, $f6, $f20
/* 1460 */ swc1   $f10, 0x25C($s0)
/* 1464 */ sw     $t2, 0x0($s1)
/* 1468 */ lh     $v0, 0x4F0($v1)
/* 146C */ blezl  $v0, .L1480
/* 1470 */ sra    $t8, $v0, 1
/* 1474 */ sw     $v0, 0x0($s1)
/* 1478 */ lh     $v0, 0x4F0($v1)
/* 147C */ sra    $t8, $v0, 1
.L1480:
/* 1480 */ sh     $t8, 0x4F0($v1)
/* 1484 */ b      .L15AC
/* 1488 */ lwc1   $f2, 0x244($s0)
/* 148C */ lwc1   $f12, 0x0($t0)
.L1490:
/* 1490 */ sll    $t4, $s2, 1
/* 1494 */ addu   $v1, $s4, $t4
/* 1498 */ sub.s  $f0, $f12, $f2
/* 149C */ c.lt.s $f16, $f0
/* 14A0 */ nop
/* 14A4 */ bc1fl  .L1538
/* 14A8 */ c.lt.s $f0, $f14
/* 14AC */ lwc1   $f0, 0x25C($s0)
/* 14B0 */ addiu  $t9, $sp, 0x90
/* 14B4 */ addu   $s1, $s3, $t9
/* 14B8 */ c.lt.s $f22, $f0
/* 14BC */ nop
/* 14C0 */ bc1fl  .L14D4
/* 14C4 */ neg.s  $f12, $f0
/* 14C8 */ b      .L14D4
/* 14CC */ mov.s  $f12, $f0
/* 14D0 */ neg.s  $f12, $f0
.L14D4:
/* 14D4 */ mul.s  $f4, $f0, $f12
/* 14D8 */ lw     $at, GOT_ro($gp)
/* 14DC */ lwc1   $f8, %lo(ro_5C)($at)
/* 14E0 */ lw     $at, GOT_ro($gp)
/* 14E4 */ mul.s  $f6, $f4, $f8
/* 14E8 */ sub.s  $f10, $f0, $f6
/* 14EC */ swc1   $f10, 0x25C($s0)
/* 14F0 */ lwc1   $f4, 0x0($t0)
/* 14F4 */ lwc1   $f6, %lo(ro_60)($at)
/* 14F8 */ sub.s  $f8, $f4, $f2
/* 14FC */ lwc1   $f4, 0x25C($s0)
/* 1500 */ mul.s  $f10, $f8, $f6
/* 1504 */ add.s  $f8, $f4, $f10
/* 1508 */ swc1   $f8, 0x25C($s0)
/* 150C */ sw     $t2, 0x0($s1)
/* 1510 */ lh     $v0, 0x4F0($v1)
/* 1514 */ blezl  $v0, .L1528
/* 1518 */ sra    $t5, $v0, 1
/* 151C */ sw     $v0, 0x0($s1)
/* 1520 */ lh     $v0, 0x4F0($v1)
/* 1524 */ sra    $t5, $v0, 1
.L1528:
/* 1528 */ sh     $t5, 0x4F0($v1)
/* 152C */ b      .L15AC
/* 1530 */ lwc1   $f2, 0x244($s0)
/* 1534 */ c.lt.s $f0, $f14
.L1538:
/* 1538 */ addiu  $t4, $sp, 0x90
/* 153C */ addu   $s1, $s3, $t4
/* 1540 */ bc1fl  .L1588
/* 1544 */ swc1   $f12, 0x244($s0)
/* 1548 */ lwc1   $f6, 0x25C($s0)
/* 154C */ lw     $at, GOT_ro($gp)
/* 1550 */ lw     $t7, GOT_D_8008C950($gp)
/* 1554 */ mul.s  $f4, $f6, $f20
/* 1558 */ swc1   $f4, 0x25C($s0)
/* 155C */ lwc1   $f10, 0x25C($s0)
/* 1560 */ lwc1   $f8, %lo(ro_64)($at)
/* 1564 */ sub.s  $f6, $f10, $f8
/* 1568 */ swc1   $f6, 0x25C($s0)
/* 156C */ lh     $t6, 0x4F0($v1)
/* 1570 */ lbu    $t7, 0x0($t7)
/* 1574 */ addu   $t8, $t6, $t7
/* 1578 */ sh     $t8, 0x4F0($v1)
/* 157C */ b      .L15AC
/* 1580 */ lwc1   $f2, 0x244($s0)
/* 1584 */ swc1   $f12, 0x244($s0)
.L1588:
/* 1588 */ sw     $t2, 0x0($s1)
/* 158C */ lh     $v0, 0x4F0($v1)
/* 1590 */ blezl  $v0, .L15A4
/* 1594 */ sra    $t9, $v0, 1
/* 1598 */ sw     $v0, 0x0($s1)
/* 159C */ lh     $v0, 0x4F0($v1)
/* 15A0 */ sra    $t9, $v0, 1
.L15A4:
/* 15A4 */ sh     $t9, 0x4F0($v1)
/* 15A8 */ lwc1   $f2, 0x244($s0)
.L15AC:
/* 15AC */ lwc1   $f4, 0x258($s0)
.L15B0:
/* 15B0 */ lwc1   $f10, 0x0($t3)
/* 15B4 */ lwc1   $f6, 0x240($s0)
/* 15B8 */ addiu  $s2, $s2, 0x1
/* 15BC */ mul.s  $f8, $f4, $f10
/* 15C0 */ lwc1   $f10, 0x25C($s0)
/* 15C4 */ slti   $at, $s2, 0x2
/* 15C8 */ addiu  $s0, $s0, 0xC
/* 15CC */ addiu  $s3, $s3, 0x4
/* 15D0 */ addiu  $t1, $t1, 0x4
/* 15D4 */ addiu  $t0, $t0, 0x4
/* 15D8 */ add.s  $f4, $f6, $f8
/* 15DC */ swc1   $f4, 0x234($s0)
/* 15E0 */ lwc1   $f6, 0x0($t3)
/* 15E4 */ mul.s  $f8, $f10, $f6
/* 15E8 */ lwc1   $f10, 0x254($s0)
/* 15EC */ add.s  $f4, $f2, $f8
/* 15F0 */ swc1   $f4, 0x238($s0)
/* 15F4 */ lwc1   $f6, 0x0($t3)
/* 15F8 */ lwc1   $f4, 0x23C($s0)
/* 15FC */ mul.s  $f8, $f10, $f6
/* 1600 */ add.s  $f10, $f4, $f8
/* 1604 */ bnez   $at, .L12D0
/* 1608 */ swc1   $f10, 0x23C($s0)
/* 160C */ lwc1   $f6, 0x24C($s4)
/* 1610 */ lwc1   $f4, 0x240($s4)
/* 1614 */ lui    $at, 0x3F00
/* 1618 */ mtc1   $at, $f14
/* 161C */ add.s  $f8, $f6, $f4
/* 1620 */ mul.s  $f10, $f8, $f14
/* 1624 */ swc1   $f10, 0xC($s5)
/* 1628 */ lwc1   $f4, 0x244($s4)
/* 162C */ lwc1   $f6, 0x250($s4)
/* 1630 */ add.s  $f8, $f6, $f4
/* 1634 */ mul.s  $f10, $f8, $f14
/* 1638 */ swc1   $f10, 0x10($s5)
/* 163C */ lwc1   $f4, 0x248($s4)
/* 1640 */ lwc1   $f6, 0x254($s4)
/* 1644 */ add.s  $f8, $f6, $f4
/* 1648 */ mul.s  $f10, $f8, $f14
/* 164C */ swc1   $f10, 0x14($s5)
/* 1650 */ lwc1   $f4, 0x240($s4)
/* 1654 */ lwc1   $f6, 0x24C($s4)
/* 1658 */ lwc1   $f10, 0x244($s4)
/* 165C */ lwc1   $f8, 0x250($s4)
/* 1660 */ sub.s  $f0, $f6, $f4
/* 1664 */ lw     $t9, GOT_sqrtf($gp)
/* 1668 */ sub.s  $f6, $f8, $f10
/* 166C */ mul.s  $f10, $f0, $f0
/* 1670 */ swc1   $f6, 0xD8($sp)
/* 1674 */ lwc1   $f8, 0x248($s4)
/* 1678 */ lwc1   $f4, 0x254($s4)
/* 167C */ swc1   $f0, 0xD4($sp)
/* 1680 */ sub.s  $f2, $f4, $f8
/* 1684 */ mul.s  $f6, $f2, $f2
/* 1688 */ swc1   $f2, 0xDC($sp)
/* 168C */ jalr   $t9
/* 1690 */ add.s  $f12, $f10, $f6
/* 1694 */ lw     $gp, 0x50($sp)
/* 1698 */ swc1   $f0, 0xBC($sp)
/* 169C */ lwc1   $f12, 0xD8($sp)
/* 16A0 */ lw     $t9, GOT_arctan2f($gp)
/* 16A4 */ mov.s  $f14, $f0
/* 16A8 */ jalr   $t9
/* 16AC */ nop
/* 16B0 */ lw     $gp, 0x50($sp)
/* 16B4 */ negu   $t5, $v0
/* 16B8 */ sh     $t5, 0x2($s5)
/* 16BC */ lw     $t9, GOT_arctan2f($gp)
/* 16C0 */ lwc1   $f14, 0xDC($sp)
/* 16C4 */ lwc1   $f12, 0xD4($sp)
/* 16C8 */ jalr   $t9
/* 16CC */ nop
/* 16D0 */ lw     $gp, 0x50($sp)
/* 16D4 */ sh     $v0, 0x0($s5)
/* 16D8 */ addiu  $s1, $s4, 0x28C
/* 16DC */ lw     $s2, GOT_gDLL_objcollide($gp)
/* 16E0 */ lw     $t3, GOT_D_8008C958($gp)
/* 16E4 */ or     $a1, $s1, $zero
/* 16E8 */ lw     $t6, 0x0($s2)
/* 16EC */ or     $a0, $s5, $zero
/* 16F0 */ lw     $a2, 0x0($t3)
/* 16F4 */ lw     $t7, 0x0($t6)
/* 16F8 */ lw     $t9, 0x10($t7)  # gDLL_objcollide[3]
/* 16FC */ jalr   $t9
/* 1700 */ nop
/* 1704 */ lw     $t8, 0x0($s2)
/* 1708 */ lw     $gp, 0x50($sp)
/* 170C */ or     $a0, $s5, $zero
/* 1710 */ lw     $t4, 0x0($t8)
/* 1714 */ or     $a1, $s1, $zero
/* 1718 */ lw     $t9, 0x14($t4)  # gDLL_objcollide[4]
/* 171C */ jalr   $t9
/* 1720 */ nop
/* 1724 */ lw     $t5, 0x0($s2)
/* 1728 */ lw     $gp, 0x50($sp)
/* 172C */ or     $a0, $s5, $zero
/* 1730 */ lw     $t6, 0x0($t5)
/* 1734 */ lw     $t3, GOT_D_8008C958($gp)
/* 1738 */ or     $a1, $s1, $zero
/* 173C */ lw     $t9, 0x18($t6)  # gDLL_objcollide[5]
/* 1740 */ lw     $a2, 0x0($t3)
/* 1744 */ jalr   $t9
/* 1748 */ nop
/* 174C */ lbu    $t7, 0x4E6($s4)
/* 1750 */ lb     $t8, 0x4E8($s4)
/* 1754 */ lbu    $t6, 0x4EE($s4)
/* 1758 */ lw     $gp, 0x50($sp)
/* 175C */ or     $t4, $t7, $t8
/* 1760 */ andi   $s2, $t4, 0x3
/* 1764 */ xor    $t9, $s2, $t6
/* 1768 */ and    $v1, $s2, $t9
/* 176C */ andi   $s1, $v1, 0xFF
/* 1770 */ andi   $t8, $s1, 0x1
/* 1774 */ beql   $t8, $zero, .L1840
/* 1778 */ andi   $t6, $s1, 0x2
/* 177C */ lwc1   $f2, 0x260($s4)
/* 1780 */ lwc1   $f0, 0x258($s4)
/* 1784 */ lw     $t9, GOT_sqrtf($gp)
/* 1788 */ mul.s  $f4, $f2, $f2
/* 178C */ nop
/* 1790 */ mul.s  $f8, $f0, $f0
/* 1794 */ jalr   $t9
/* 1798 */ add.s  $f12, $f4, $f8
/* 179C */ lui    $at, 0x42FE
/* 17A0 */ mtc1   $at, $f10
/* 17A4 */ addiu  $t5, $zero, 0x1
/* 17A8 */ lui    $at, 0x4F00
/* 17AC */ mul.s  $f6, $f0, $f10
/* 17B0 */ lw     $gp, 0x50($sp)
/* 17B4 */ div.s  $f4, $f6, $f20
/* 17B8 */ cfc1   $t4, $31
/* 17BC */ ctc1   $t5, $31
/* 17C0 */ nop
/* 17C4 */ cvt.w.s $f8, $f4
/* 17C8 */ cfc1   $t5, $31
/* 17CC */ nop
/* 17D0 */ andi   $t5, $t5, 0x78
/* 17D4 */ beql   $t5, $zero, .L1824
/* 17D8 */ mfc1   $t5, $f8
/* 17DC */ mtc1   $at, $f8
/* 17E0 */ addiu  $t5, $zero, 0x1
/* 17E4 */ sub.s  $f8, $f4, $f8
/* 17E8 */ ctc1   $t5, $31
/* 17EC */ nop
/* 17F0 */ cvt.w.s $f8, $f8
/* 17F4 */ cfc1   $t5, $31
/* 17F8 */ nop
/* 17FC */ andi   $t5, $t5, 0x78
/* 1800 */ bnez   $t5, .L1818
/* 1804 */ nop
/* 1808 */ mfc1   $t5, $f8
/* 180C */ lui    $at, 0x8000
/* 1810 */ b      .L1830
/* 1814 */ or     $t5, $t5, $at
.L1818:
/* 1818 */ b      .L1830
/* 181C */ addiu  $t5, $zero, -0x1
/* 1820 */ mfc1   $t5, $f8
.L1824:
/* 1824 */ nop
/* 1828 */ bltz   $t5, .L1818
/* 182C */ nop
.L1830:
/* 1830 */ ctc1   $t4, $31
/* 1834 */ sb     $t5, 0x8D($sp)
/* 1838 */ nop
/* 183C */ andi   $t6, $s1, 0x2
.L1840:
/* 1840 */ beql   $t6, $zero, .L19FC
/* 1844 */ lbu    $t6, 0x8D($sp)
/* 1848 */ lwc1   $f2, 0x26C($s4)
/* 184C */ lwc1   $f0, 0x264($s4)
/* 1850 */ lw     $t9, GOT_sqrtf($gp)
/* 1854 */ mul.s  $f10, $f2, $f2
/* 1858 */ nop
/* 185C */ mul.s  $f6, $f0, $f0
/* 1860 */ jalr   $t9
/* 1864 */ add.s  $f12, $f10, $f6
/* 1868 */ lbu    $t9, 0x8D($sp)
/* 186C */ lw     $gp, 0x50($sp)
/* 1870 */ lui    $at, 0x4F80
/* 1874 */ mtc1   $t9, $f4
/* 1878 */ addiu  $t8, $zero, 0x1
/* 187C */ bgez   $t9, .L1890
/* 1880 */ cvt.s.w $f2, $f4
/* 1884 */ mtc1   $at, $f8
/* 1888 */ nop
/* 188C */ add.s  $f2, $f2, $f8
.L1890:
/* 1890 */ lui    $at, 0x42FE
/* 1894 */ mtc1   $at, $f10
/* 1898 */ nop
/* 189C */ mul.s  $f6, $f0, $f10
/* 18A0 */ div.s  $f4, $f6, $f20
/* 18A4 */ c.lt.s $f4, $f2
/* 18A8 */ nop
/* 18AC */ bc1fl  .L193C
/* 18B0 */ lwc1   $f2, 0x26C($s4)
/* 18B4 */ cfc1   $t7, $31
/* 18B8 */ ctc1   $t8, $31
/* 18BC */ lui    $at, 0x4F00
/* 18C0 */ cvt.w.s $f8, $f2
/* 18C4 */ cfc1   $t8, $31
/* 18C8 */ nop
/* 18CC */ andi   $t8, $t8, 0x78
/* 18D0 */ beql   $t8, $zero, .L1920
/* 18D4 */ mfc1   $t8, $f8
/* 18D8 */ mtc1   $at, $f8
/* 18DC */ addiu  $t8, $zero, 0x1
/* 18E0 */ sub.s  $f8, $f2, $f8
/* 18E4 */ ctc1   $t8, $31
/* 18E8 */ nop
/* 18EC */ cvt.w.s $f8, $f8
/* 18F0 */ cfc1   $t8, $31
/* 18F4 */ nop
/* 18F8 */ andi   $t8, $t8, 0x78
/* 18FC */ bnez   $t8, .L1914
/* 1900 */ nop
/* 1904 */ mfc1   $t8, $f8
/* 1908 */ lui    $at, 0x8000
/* 190C */ b      .L192C
/* 1910 */ or     $t8, $t8, $at
.L1914:
/* 1914 */ b      .L192C
/* 1918 */ addiu  $t8, $zero, -0x1
/* 191C */ mfc1   $t8, $f8
.L1920:
/* 1920 */ nop
/* 1924 */ bltz   $t8, .L1914
/* 1928 */ nop
.L192C:
/* 192C */ ctc1   $t7, $31
/* 1930 */ b      .L19F8
/* 1934 */ sb     $t8, 0x8D($sp)
/* 1938 */ lwc1   $f2, 0x26C($s4)
.L193C:
/* 193C */ lwc1   $f0, 0x264($s4)
/* 1940 */ lw     $t9, GOT_sqrtf($gp)
/* 1944 */ mul.s  $f10, $f2, $f2
/* 1948 */ nop
/* 194C */ mul.s  $f6, $f0, $f0
/* 1950 */ jalr   $t9
/* 1954 */ add.s  $f12, $f10, $f6
/* 1958 */ lui    $at, 0x42FE
/* 195C */ mtc1   $at, $f4
/* 1960 */ addiu  $t5, $zero, 0x1
/* 1964 */ lui    $at, 0x4F00
/* 1968 */ mul.s  $f8, $f0, $f4
/* 196C */ lw     $gp, 0x50($sp)
/* 1970 */ div.s  $f10, $f8, $f20
/* 1974 */ cfc1   $t4, $31
/* 1978 */ ctc1   $t5, $31
/* 197C */ nop
/* 1980 */ cvt.w.s $f6, $f10
/* 1984 */ cfc1   $t5, $31
/* 1988 */ nop
/* 198C */ andi   $t5, $t5, 0x78
/* 1990 */ beql   $t5, $zero, .L19E0
/* 1994 */ mfc1   $t5, $f6
/* 1998 */ mtc1   $at, $f6
/* 199C */ addiu  $t5, $zero, 0x1
/* 19A0 */ sub.s  $f6, $f10, $f6
/* 19A4 */ ctc1   $t5, $31
/* 19A8 */ nop
/* 19AC */ cvt.w.s $f6, $f6
/* 19B0 */ cfc1   $t5, $31
/* 19B4 */ nop
/* 19B8 */ andi   $t5, $t5, 0x78
/* 19BC */ bnez   $t5, .L19D4
/* 19C0 */ nop
/* 19C4 */ mfc1   $t5, $f6
/* 19C8 */ lui    $at, 0x8000
/* 19CC */ b      .L19EC
/* 19D0 */ or     $t5, $t5, $at
.L19D4:
/* 19D4 */ b      .L19EC
/* 19D8 */ addiu  $t5, $zero, -0x1
/* 19DC */ mfc1   $t5, $f6
.L19E0:
/* 19E0 */ nop
/* 19E4 */ bltz   $t5, .L19D4
/* 19E8 */ nop
.L19EC:
/* 19EC */ ctc1   $t4, $31
/* 19F0 */ sb     $t5, 0x8D($sp)
/* 19F4 */ nop
.L19F8:
/* 19F8 */ lbu    $t6, 0x8D($sp)
.L19FC:
/* 19FC */ slti   $at, $t6, 0xB
/* 1A00 */ bnel   $at, $zero, .L1A44
/* 1A04 */ lbu    $t8, 0x4EC($s4)
/* 1A08 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 1A0C */ sw     $zero, 0x10($sp)
/* 1A10 */ sw     $zero, 0x14($sp)
/* 1A14 */ lw     $t9, 0x0($t9)
/* 1A18 */ sw     $zero, 0x18($sp)
/* 1A1C */ or     $a0, $s5, $zero
/* 1A20 */ lw     $t7, 0x0($t9)
/* 1A24 */ addiu  $a1, $zero, 0x76D
/* 1A28 */ or     $a2, $t6, $zero
/* 1A2C */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 1A30 */ or     $a3, $zero, $zero
/* 1A34 */ jalr   $t9
/* 1A38 */ nop
/* 1A3C */ lw     $gp, 0x50($sp)
/* 1A40 */ lbu    $t8, 0x4EC($s4)
.L1A44:
/* 1A44 */ sb     $s2, 0x4EE($s4)
/* 1A48 */ addiu  $at, $zero, 0x2
/* 1A4C */ bne    $t8, $at, .L1CCC
/* 1A50 */ lw     $t4, 0x90($sp)
/* 1A54 */ beqz   $t4, .L1CCC
/* 1A58 */ lw     $t5, 0x94($sp)
/* 1A5C */ beql   $t5, $zero, .L1CD0
/* 1A60 */ lui    $at, 0x3F80
/* 1A64 */ lw     $t9, GOT_objGetPlayer($gp)
/* 1A68 */ jalr   $t9
/* 1A6C */ nop
/* 1A70 */ lw     $a0, 0xC8($v0)
/* 1A74 */ lw     $gp, 0x50($sp)
/* 1A78 */ beql   $a0, $zero, .L1CD0
/* 1A7C */ lui    $at, 0x3F80
/* 1A80 */ lw     $t6, 0x68($a0)
/* 1A84 */ addiu  $a1, $sp, 0xAC
/* 1A88 */ addiu  $a2, $sp, 0xA0
/* 1A8C */ lw     $t7, 0x0($t6)
/* 1A90 */ lw     $t9, 0x48($t7)
/* 1A94 */ jalr   $t9
/* 1A98 */ nop
/* 1A9C */ lwc1   $f2, 0xB0($sp)
/* 1AA0 */ lwc1   $f4, 0xD0($sp)
/* 1AA4 */ lwc1   $f10, 0xA4($sp)
/* 1AA8 */ lw     $gp, 0x50($sp)
/* 1AAC */ sub.s  $f8, $f2, $f4
/* 1AB0 */ lui    $at, 0x3F80
/* 1AB4 */ sub.s  $f6, $f2, $f10
/* 1AB8 */ div.s  $f0, $f8, $f6
/* 1ABC */ c.le.s $f22, $f0
/* 1AC0 */ mov.s  $f14, $f0
/* 1AC4 */ bc1fl  .L1CC0
/* 1AC8 */ lbu    $v0, 0x4ED($s4)
/* 1ACC */ mtc1   $at, $f16
/* 1AD0 */ nop
/* 1AD4 */ c.le.s $f0, $f16
/* 1AD8 */ nop
/* 1ADC */ bc1fl  .L1CC0
/* 1AE0 */ lbu    $v0, 0x4ED($s4)
/* 1AE4 */ lbu    $t8, 0x4ED($s4)
/* 1AE8 */ bnel   $t8, $zero, .L1B3C
/* 1AEC */ lwc1   $f4, 0xA0($sp)
/* 1AF0 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 1AF4 */ sw     $zero, 0x10($sp)
/* 1AF8 */ sw     $zero, 0x14($sp)
/* 1AFC */ lw     $t4, 0x0($t4)
/* 1B00 */ sw     $zero, 0x18($sp)
/* 1B04 */ swc1   $f14, 0x9C($sp)
/* 1B08 */ lw     $t5, 0x0($t4)
/* 1B0C */ or     $a0, $s5, $zero
/* 1B10 */ addiu  $a1, $zero, 0x8F
/* 1B14 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 1B18 */ addiu  $a2, $zero, 0x7F
/* 1B1C */ or     $a3, $zero, $zero
/* 1B20 */ jalr   $t9
/* 1B24 */ nop
/* 1B28 */ lw     $gp, 0x50($sp)
/* 1B2C */ lwc1   $f14, 0x9C($sp)
/* 1B30 */ addiu  $t6, $zero, 0x2
/* 1B34 */ sb     $t6, 0x4ED($s4)
/* 1B38 */ lwc1   $f4, 0xA0($sp)
.L1B3C:
/* 1B3C */ lwc1   $f10, 0xAC($sp)
/* 1B40 */ lw     $t9, GOT_sqrtf($gp)
/* 1B44 */ sub.s  $f8, $f4, $f10
/* 1B48 */ mul.s  $f6, $f8, $f14
/* 1B4C */ lwc1   $f8, 0xC8($sp)
/* 1B50 */ swc1   $f8, 0xF0($sp)
/* 1B54 */ add.s  $f4, $f6, $f10
/* 1B58 */ lwc1   $f10, 0xB4($sp)
/* 1B5C */ lwc1   $f6, 0xA8($sp)
/* 1B60 */ swc1   $f4, 0xEC($sp)
/* 1B64 */ sub.s  $f4, $f6, $f10
/* 1B68 */ mul.s  $f8, $f4, $f14
/* 1B6C */ add.s  $f6, $f8, $f10
/* 1B70 */ swc1   $f6, 0xF4($sp)
/* 1B74 */ lwc1   $f2, 0x260($s0)
/* 1B78 */ lwc1   $f0, 0x258($s0)
/* 1B7C */ mul.s  $f4, $f2, $f2
/* 1B80 */ nop
/* 1B84 */ mul.s  $f8, $f0, $f0
/* 1B88 */ jalr   $t9
/* 1B8C */ add.s  $f12, $f4, $f8
/* 1B90 */ lui    $at, 0x40A0
/* 1B94 */ mtc1   $at, $f10
/* 1B98 */ lw     $gp, 0x50($sp)
/* 1B9C */ lui    $at, 0x3F80
/* 1BA0 */ mul.s  $f2, $f0, $f10
/* 1BA4 */ c.lt.s $f2, $f22
/* 1BA8 */ nop
/* 1BAC */ bc1fl  .L1BC0
/* 1BB0 */ mtc1   $at, $f6
/* 1BB4 */ b      .L1BE8
/* 1BB8 */ swc1   $f22, 0xE8($sp)
/* 1BBC */ mtc1   $at, $f6
.L1BC0:
/* 1BC0 */ lui    $at, 0x3F80
/* 1BC4 */ c.lt.s $f6, $f2
/* 1BC8 */ nop
/* 1BCC */ bc1fl  .L1BE4
/* 1BD0 */ mov.s  $f12, $f2
/* 1BD4 */ mtc1   $at, $f12
/* 1BD8 */ b      .L1BE8
/* 1BDC */ swc1   $f12, 0xE8($sp)
/* 1BE0 */ mov.s  $f12, $f2
.L1BE4:
/* 1BE4 */ swc1   $f12, 0xE8($sp)
.L1BE8:
/* 1BE8 */ lw     $t9, GOT_arctan2f($gp)
/* 1BEC */ lwc1   $f4, 0x240($s4)
/* 1BF0 */ lwc1   $f8, 0x24C($s4)
/* 1BF4 */ lwc1   $f10, 0x248($s4)
/* 1BF8 */ lwc1   $f6, 0x254($s4)
/* 1BFC */ sub.s  $f12, $f4, $f8
/* 1C00 */ jalr   $t9
/* 1C04 */ sub.s  $f14, $f10, $f6
/* 1C08 */ ori    $at, $zero, 0x8000
/* 1C0C */ addu   $t4, $v0, $at
/* 1C10 */ sh     $t4, 0xE0($sp)
/* 1C14 */ lwc1   $f8, 0xC($s5)
/* 1C18 */ lwc1   $f4, 0xEC($sp)
/* 1C1C */ lwc1   $f6, 0xF0($sp)
/* 1C20 */ lw     $gp, 0x50($sp)
/* 1C24 */ sub.s  $f10, $f4, $f8
/* 1C28 */ addiu  $t5, $zero, -0x1
/* 1C2C */ lw     $t9, GOT_gDLL_partfx($gp)
/* 1C30 */ or     $a0, $s5, $zero
/* 1C34 */ swc1   $f10, 0xEC($sp)
/* 1C38 */ lwc1   $f4, 0x10($s5)
/* 1C3C */ lwc1   $f10, 0xF4($sp)
/* 1C40 */ lw     $t9, 0x0($t9)
/* 1C44 */ sub.s  $f8, $f6, $f4
/* 1C48 */ addiu  $a1, $zero, 0x3C4
/* 1C4C */ addiu  $a2, $sp, 0xE0
/* 1C50 */ or     $a3, $zero, $zero
/* 1C54 */ swc1   $f8, 0xF0($sp)
/* 1C58 */ lwc1   $f6, 0x14($s5)
/* 1C5C */ sw     $zero, 0x14($sp)
/* 1C60 */ sw     $t5, 0x10($sp)
/* 1C64 */ sub.s  $f4, $f10, $f6
/* 1C68 */ swc1   $f4, 0xF4($sp)
/* 1C6C */ lw     $t6, 0x0($t9)
/* 1C70 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 1C74 */ jalr   $t9
/* 1C78 */ nop
/* 1C7C */ lw     $gp, 0x50($sp)
/* 1C80 */ addiu  $t7, $zero, -0x1
/* 1C84 */ sw     $t7, 0x10($sp)
/* 1C88 */ lw     $t8, GOT_gDLL_partfx($gp)
/* 1C8C */ sw     $zero, 0x14($sp)
/* 1C90 */ or     $a0, $s5, $zero
/* 1C94 */ lw     $t8, 0x0($t8)
/* 1C98 */ addiu  $a1, $zero, 0x3C5
/* 1C9C */ addiu  $a2, $sp, 0xE0
/* 1CA0 */ lw     $t4, 0x0($t8)
/* 1CA4 */ or     $a3, $zero, $zero
/* 1CA8 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 1CAC */ jalr   $t9
/* 1CB0 */ nop
/* 1CB4 */ b      .L1CCC
/* 1CB8 */ lw     $gp, 0x50($sp)
/* 1CBC */ lbu    $v0, 0x4ED($s4)
.L1CC0:
/* 1CC0 */ beqz   $v0, .L1CCC
/* 1CC4 */ srl    $t5, $v0, 1
/* 1CC8 */ sb     $t5, 0x4ED($s4)
.L1CCC:
/* 1CCC */ lui    $at, 0x3F80
.L1CD0:
/* 1CD0 */ mtc1   $at, $f16
/* 1CD4 */ or     $s2, $zero, $zero
/* 1CD8 */ or     $s3, $zero, $zero
/* 1CDC */ addiu  $s1, $sp, 0x90
.L1CE0:
/* 1CE0 */ lw     $v0, 0x0($s1)
/* 1CE4 */ beqz   $v0, .L1E54
/* 1CE8 */ slti   $at, $v0, 0xB
/* 1CEC */ bnez   $at, .L1D48
/* 1CF0 */ sll    $t6, $s2, 2
/* 1CF4 */ subu   $t6, $t6, $s2
/* 1CF8 */ sll    $t6, $t6, 2
/* 1CFC */ addu   $t7, $s4, $t6
/* 1D00 */ lwc1   $f2, 0x244($t7)
/* 1D04 */ lwc1   $f0, 0x10($s5)
/* 1D08 */ addiu  $t8, $sp, 0xC8
/* 1D0C */ addu   $t4, $s3, $t8
/* 1D10 */ c.eq.s $f0, $f2
/* 1D14 */ nop
/* 1D18 */ bc1tl  .L1D38
/* 1D1C */ mov.s  $f14, $f16
/* 1D20 */ lwc1   $f8, 0x0($t4)
/* 1D24 */ sub.s  $f6, $f2, $f0
/* 1D28 */ sub.s  $f10, $f2, $f8
/* 1D2C */ b      .L1D38
/* 1D30 */ div.s  $f14, $f10, $f6
/* 1D34 */ mov.s  $f14, $f16
.L1D38:
/* 1D38 */ c.lt.s $f14, $f22
/* 1D3C */ nop
/* 1D40 */ bc1f   .L1D48
/* 1D44 */ nop
.L1D48:
/* 1D48 */ lw     $t9, GOT_mathRnd($gp)
/* 1D4C */ or     $a0, $zero, $zero
/* 1D50 */ addiu  $a1, $zero, 0x5
/* 1D54 */ jalr   $t9
/* 1D58 */ nop
/* 1D5C */ bnez   $v0, .L1E54
/* 1D60 */ lw     $gp, 0x50($sp)
/* 1D64 */ sll    $t9, $s2, 2
/* 1D68 */ subu   $t9, $t9, $s2
/* 1D6C */ sll    $t9, $t9, 2
/* 1D70 */ addu   $s0, $s4, $t9
/* 1D74 */ lwc1   $f4, 0x240($s0)
/* 1D78 */ lw     $t9, GOT_sqrtf($gp)
/* 1D7C */ swc1   $f4, 0xEC($sp)
/* 1D80 */ lwc1   $f2, 0x260($s0)
/* 1D84 */ lwc1   $f0, 0x258($s0)
/* 1D88 */ mul.s  $f8, $f2, $f2
/* 1D8C */ nop
/* 1D90 */ mul.s  $f10, $f0, $f0
/* 1D94 */ jalr   $t9
/* 1D98 */ add.s  $f12, $f8, $f10
/* 1D9C */ lw     $gp, 0x50($sp)
/* 1DA0 */ swc1   $f0, 0xE8($sp)
/* 1DA4 */ lw     $at, GOT_ro($gp)
/* 1DA8 */ lwc1   $f6, %lo(ro_68)($at)
/* 1DAC */ c.lt.s $f6, $f0
/* 1DB0 */ nop
/* 1DB4 */ bc1fl  .L1E58
/* 1DB8 */ lui    $at, 0x3F80
/* 1DBC */ lwc1   $f4, 0x10($s5)
/* 1DC0 */ lw     $t9, GOT_arctan2f($gp)
/* 1DC4 */ swc1   $f4, 0xF0($sp)
/* 1DC8 */ lwc1   $f8, 0x248($s0)
/* 1DCC */ swc1   $f8, 0xF4($sp)
/* 1DD0 */ lwc1   $f14, 0x260($s0)
/* 1DD4 */ jalr   $t9
/* 1DD8 */ lwc1   $f12, 0x258($s0)
/* 1DDC */ ori    $at, $zero, 0x8000
/* 1DE0 */ addu   $t7, $v0, $at
/* 1DE4 */ sh     $t7, 0xE0($sp)
/* 1DE8 */ lwc1   $f6, 0xC($s5)
/* 1DEC */ lwc1   $f10, 0xEC($sp)
/* 1DF0 */ lwc1   $f8, 0xF0($sp)
/* 1DF4 */ lw     $gp, 0x50($sp)
/* 1DF8 */ sub.s  $f4, $f10, $f6
/* 1DFC */ addiu  $t8, $zero, -0x1
/* 1E00 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 1E04 */ or     $a0, $s5, $zero
/* 1E08 */ swc1   $f4, 0xEC($sp)
/* 1E0C */ lwc1   $f10, 0x10($s5)
/* 1E10 */ lwc1   $f4, 0xF4($sp)
/* 1E14 */ lw     $t4, 0x0($t4)
/* 1E18 */ sub.s  $f6, $f8, $f10
/* 1E1C */ addiu  $a1, $zero, 0x3C4
/* 1E20 */ addiu  $a2, $sp, 0xE0
/* 1E24 */ or     $a3, $zero, $zero
/* 1E28 */ swc1   $f6, 0xF0($sp)
/* 1E2C */ lwc1   $f8, 0x14($s5)
/* 1E30 */ sw     $zero, 0x14($sp)
/* 1E34 */ sw     $t8, 0x10($sp)
/* 1E38 */ sub.s  $f10, $f4, $f8
/* 1E3C */ swc1   $f10, 0xF4($sp)
/* 1E40 */ lw     $t9, 0x0($t4)
/* 1E44 */ lw     $t9, 0x8($t9)  # gDLL_partfx[1]
/* 1E48 */ jalr   $t9
/* 1E4C */ nop
/* 1E50 */ lw     $gp, 0x50($sp)
.L1E54:
/* 1E54 */ lui    $at, 0x3F80
.L1E58:
/* 1E58 */ mtc1   $at, $f16
/* 1E5C */ addiu  $at, $zero, 0x2
/* 1E60 */ addiu  $s2, $s2, 0x1
/* 1E64 */ addiu  $s3, $s3, 0x4
/* 1E68 */ bne    $s2, $at, .L1CE0
/* 1E6C */ addiu  $s1, $s1, 0x4
/* 1E70 */ lw     $ra, 0x54($sp)
/* 1E74 */ ldc1   $f20, 0x28($sp)
/* 1E78 */ ldc1   $f22, 0x30($sp)
/* 1E7C */ lw     $s0, 0x38($sp)
/* 1E80 */ lw     $s1, 0x3C($sp)
/* 1E84 */ lw     $s2, 0x40($sp)
/* 1E88 */ lw     $s3, 0x44($sp)
/* 1E8C */ lw     $s4, 0x48($sp)
/* 1E90 */ lw     $s5, 0x4C($sp)
/* 1E94 */ jr     $ra
/* 1E98 */ addiu  $sp, $sp, 0x100

# Nearest water surface (kind 14), or the ground if that is higher.
glabel DFlog_findWaterHeight
/* 1E9C */ lui    $gp, 0x0
/* 1EA0 */ ori    $gp, $gp, 0x0
/* 1EA4 */ nop
/* 1EA8 */ addiu  $sp, $sp, -0x78
/* 1EAC */ mtc1   $a1, $f12
/* 1EB0 */ mtc1   $a2, $f14
/* 1EB4 */ mtc1   $zero, $f18
/* 1EB8 */ sw     $ra, 0x2C($sp)
/* 1EBC */ sw     $gp, 0x28($sp)
/* 1EC0 */ sw     $a3, 0x84($sp)
/* 1EC4 */ add.s  $f0, $f12, $f12
/* 1EC8 */ mfc1   $a1, $f14
/* 1ECC */ addiu  $t6, $sp, 0x74
/* 1ED0 */ c.le.s $f18, $f0
/* 1ED4 */ nop
/* 1ED8 */ bc1fl  .L1EF0
/* 1EDC */ neg.s  $f6, $f0
/* 1EE0 */ neg.s  $f4, $f0
/* 1EE4 */ b      .L1EF8
/* 1EE8 */ swc1   $f4, 0x68($sp)
/* 1EEC */ neg.s  $f6, $f0
.L1EF0:
/* 1EF0 */ neg.s  $f8, $f6
/* 1EF4 */ swc1   $f8, 0x68($sp)
.L1EF8:
/* 1EF8 */ lw     $t9, GOT_hitTrackGetHeights($gp)
/* 1EFC */ lw     $a2, 0x10($a0)
/* 1F00 */ swc1   $f12, 0x7C($sp)
/* 1F04 */ sw     $zero, 0x18($sp)
/* 1F08 */ sw     $zero, 0x14($sp)
/* 1F0C */ sw     $t6, 0x10($sp)
/* 1F10 */ jalr   $t9
/* 1F14 */ lw     $a3, 0x84($sp)
/* 1F18 */ mtc1   $zero, $f18
/* 1F1C */ lw     $gp, 0x28($sp)
/* 1F20 */ lwc1   $f12, 0x7C($sp)
/* 1F24 */ beqz   $v0, .L21CC
/* 1F28 */ or     $t1, $v0, $zero
/* 1F2C */ lw     $t7, 0x74($sp)
/* 1F30 */ or     $a3, $zero, $zero
/* 1F34 */ mov.s  $f16, $f18
/* 1F38 */ lw     $t8, 0x0($t7)
/* 1F3C */ addiu  $a1, $zero, -0x1
/* 1F40 */ andi   $a0, $v0, 0x1
/* 1F44 */ lwc1   $f0, 0x0($t8)
/* 1F48 */ lw     $t7, 0x74($sp)
/* 1F4C */ lui    $at, 0x4120
/* 1F50 */ c.le.s $f0, $f12
/* 1F54 */ nop
/* 1F58 */ bc1fl  .L1F6C
/* 1F5C */ sub.s  $f14, $f12, $f0
/* 1F60 */ b      .L1F70
/* 1F64 */ sub.s  $f14, $f12, $f0
/* 1F68 */ sub.s  $f14, $f12, $f0
.L1F6C:
/* 1F6C */ neg.s  $f14, $f14
.L1F70:
/* 1F70 */ blez   $v0, .L2134
/* 1F74 */ or     $v1, $zero, $zero
/* 1F78 */ beqz   $a0, .L2000
/* 1F7C */ lw     $t3, 0x74($sp)
/* 1F80 */ lw     $t9, 0x74($sp)
/* 1F84 */ addiu  $t0, $zero, 0xE
/* 1F88 */ lw     $v1, 0x0($t9)
/* 1F8C */ lb     $t2, 0x14($v1)
/* 1F90 */ bnel   $t0, $t2, .L1FC8
/* 1F94 */ lwc1   $f0, 0x0($v1)
/* 1F98 */ lwc1   $f0, 0x0($v1)
/* 1F9C */ or     $a1, $zero, $zero
/* 1FA0 */ c.le.s $f0, $f12
/* 1FA4 */ nop
/* 1FA8 */ bc1fl  .L1FBC
/* 1FAC */ sub.s  $f2, $f12, $f0
/* 1FB0 */ b      .L1FC0
/* 1FB4 */ sub.s  $f2, $f12, $f0
/* 1FB8 */ sub.s  $f2, $f12, $f0
.L1FBC:
/* 1FBC */ neg.s  $f2, $f2
.L1FC0:
/* 1FC0 */ mov.s  $f16, $f2
/* 1FC4 */ lwc1   $f0, 0x0($v1)
.L1FC8:
/* 1FC8 */ addiu  $v1, $zero, 0x1
/* 1FCC */ c.le.s $f0, $f12
/* 1FD0 */ sub.s  $f2, $f12, $f0
/* 1FD4 */ bc1fl  .L1FE8
/* 1FD8 */ neg.s  $f0, $f2
/* 1FDC */ b      .L1FE8
/* 1FE0 */ mov.s  $f0, $f2
/* 1FE4 */ neg.s  $f0, $f2
.L1FE8:
/* 1FE8 */ c.lt.s $f0, $f14
/* 1FEC */ nop
/* 1FF0 */ bc1f   .L1FFC
/* 1FF4 */ nop
/* 1FF8 */ mov.s  $f14, $f0
.L1FFC:
/* 1FFC */ beq    $v1, $v0, .L2134
.L2000:
/* 2000 */ sll    $t4, $v1, 2
/* 2004 */ addu   $a0, $t3, $t4
/* 2008 */ addiu  $t0, $zero, 0xE
/* 200C */ addiu  $a2, $zero, -0x1
.L2010:
/* 2010 */ lw     $v0, 0x0($a0)
/* 2014 */ lb     $t5, 0x14($v0)
/* 2018 */ bnel   $t0, $t5, .L2068
/* 201C */ lwc1   $f0, 0x0($v0)
/* 2020 */ lwc1   $f0, 0x0($v0)
/* 2024 */ c.le.s $f0, $f12
/* 2028 */ nop
/* 202C */ bc1fl  .L2040
/* 2030 */ sub.s  $f2, $f12, $f0
/* 2034 */ b      .L2044
/* 2038 */ sub.s  $f2, $f12, $f0
/* 203C */ sub.s  $f2, $f12, $f0
.L2040:
/* 2040 */ neg.s  $f2, $f2
.L2044:
/* 2044 */ c.lt.s $f2, $f16
/* 2048 */ nop
/* 204C */ bc1tl  .L2060
/* 2050 */ mov.s  $f16, $f2
/* 2054 */ bnel   $a1, $a2, .L2068
/* 2058 */ lwc1   $f0, 0x0($v0)
/* 205C */ mov.s  $f16, $f2
.L2060:
/* 2060 */ or     $a1, $v1, $zero
/* 2064 */ lwc1   $f0, 0x0($v0)
.L2068:
/* 2068 */ c.le.s $f0, $f12
/* 206C */ sub.s  $f2, $f12, $f0
/* 2070 */ bc1fl  .L2084
/* 2074 */ neg.s  $f0, $f2
/* 2078 */ b      .L2084
/* 207C */ mov.s  $f0, $f2
/* 2080 */ neg.s  $f0, $f2
.L2084:
/* 2084 */ c.lt.s $f0, $f14
/* 2088 */ nop
/* 208C */ bc1fl  .L20A0
/* 2090 */ lw     $v0, 0x4($a0)
/* 2094 */ mov.s  $f14, $f0
/* 2098 */ or     $a3, $v1, $zero
/* 209C */ lw     $v0, 0x4($a0)
.L20A0:
/* 20A0 */ lb     $t6, 0x14($v0)
/* 20A4 */ bnel   $t0, $t6, .L20F4
/* 20A8 */ lwc1   $f0, 0x0($v0)
/* 20AC */ lwc1   $f0, 0x0($v0)
/* 20B0 */ c.le.s $f0, $f12
/* 20B4 */ nop
/* 20B8 */ bc1fl  .L20CC
/* 20BC */ sub.s  $f2, $f12, $f0
/* 20C0 */ b      .L20D0
/* 20C4 */ sub.s  $f2, $f12, $f0
/* 20C8 */ sub.s  $f2, $f12, $f0
.L20CC:
/* 20CC */ neg.s  $f2, $f2
.L20D0:
/* 20D0 */ c.lt.s $f2, $f16
/* 20D4 */ nop
/* 20D8 */ bc1tl  .L20EC
/* 20DC */ mov.s  $f16, $f2
/* 20E0 */ bnel   $a1, $a2, .L20F4
/* 20E4 */ lwc1   $f0, 0x0($v0)
/* 20E8 */ mov.s  $f16, $f2
.L20EC:
/* 20EC */ addiu  $a1, $v1, 0x1
/* 20F0 */ lwc1   $f0, 0x0($v0)
.L20F4:
/* 20F4 */ c.le.s $f0, $f12
/* 20F8 */ sub.s  $f2, $f12, $f0
/* 20FC */ bc1fl  .L2110
/* 2100 */ neg.s  $f0, $f2
/* 2104 */ b      .L2110
/* 2108 */ mov.s  $f0, $f2
/* 210C */ neg.s  $f0, $f2
.L2110:
/* 2110 */ c.lt.s $f0, $f14
/* 2114 */ nop
/* 2118 */ bc1fl  .L212C
/* 211C */ addiu  $v1, $v1, 0x2
/* 2120 */ mov.s  $f14, $f0
/* 2124 */ addiu  $a3, $v1, 0x1
/* 2128 */ addiu  $v1, $v1, 0x2
.L212C:
/* 212C */ bne    $v1, $t1, .L2010
/* 2130 */ addiu  $a0, $a0, 0x8
.L2134:
/* 2134 */ addiu  $a2, $zero, -0x1
/* 2138 */ beq    $a1, $a2, .L2154
/* 213C */ addiu  $t0, $zero, 0xE
/* 2140 */ sll    $t8, $a1, 2
/* 2144 */ addu   $t9, $t7, $t8
/* 2148 */ lw     $t2, 0x0($t9)
/* 214C */ lwc1   $f10, 0x0($t2)
/* 2150 */ swc1   $f10, 0x68($sp)
.L2154:
/* 2154 */ lw     $t3, 0x74($sp)
/* 2158 */ sll    $t4, $a3, 2
/* 215C */ lwc1   $f4, 0x68($sp)
/* 2160 */ addu   $t5, $t3, $t4
/* 2164 */ lw     $v0, 0x0($t5)
/* 2168 */ lwc1   $f14, 0x0($v0)
/* 216C */ c.lt.s $f4, $f14
/* 2170 */ sub.s  $f0, $f12, $f14
/* 2174 */ bc1fl  .L21D4
/* 2178 */ lwc1   $f0, 0x68($sp)
/* 217C */ c.le.s $f18, $f0
/* 2180 */ mtc1   $at, $f6
/* 2184 */ bc1fl  .L2198
/* 2188 */ neg.s  $f2, $f0
/* 218C */ b      .L2198
/* 2190 */ mov.s  $f2, $f0
/* 2194 */ neg.s  $f2, $f0
.L2198:
/* 2198 */ c.lt.s $f2, $f6
/* 219C */ nop
/* 21A0 */ bc1fl  .L21D4
/* 21A4 */ lwc1   $f0, 0x68($sp)
/* 21A8 */ lb     $t6, 0x14($v0)
/* 21AC */ lui    $at, 0x4080
/* 21B0 */ beql   $t0, $t6, .L21D4
/* 21B4 */ lwc1   $f0, 0x68($sp)
/* 21B8 */ mtc1   $at, $f8
/* 21BC */ nop
/* 21C0 */ add.s  $f10, $f14, $f8
/* 21C4 */ b      .L21D0
/* 21C8 */ swc1   $f10, 0x68($sp)
.L21CC:
/* 21CC */ swc1   $f12, 0x68($sp)
.L21D0:
/* 21D0 */ lwc1   $f0, 0x68($sp)
.L21D4:
/* 21D4 */ lw     $ra, 0x2C($sp)
/* 21D8 */ addiu  $sp, $sp, 0x78
/* 21DC */ jr     $ra
/* 21E0 */ nop

# Does nothing.
# export 20
glabel DFlog_emptyExport20
/* 21E4 */ sw     $a0, 0x0($sp)
/* 21E8 */ sw     $a1, 0x4($sp)
/* 21EC */ sw     $a2, 0x8($sp)
/* 21F0 */ jr     $ra
/* 21F4 */ nop
/* 21F8 */ nop
/* 21FC */ nop

dll_rodata
ro_0:
    .word 0x3F99999A  # 1.2f
ro_4:
    .word 0x3CA3D70A  # 0.02f
ro_8:
    .word 0x461C4000  # 10000f
ro_C:
    .word 0x3F733333  # 0.95f
    .word 0x3F733333  # 0.95f
ro_14:
    .word 0x3F733333  # 0.95f
ro_18:
    .word 0x3C23D70A  # 0.01f
ro_1C:
    .word 0x3FA66666  # 1.3f
ro_20:
    .word 0x3FA66666  # 1.3f
ro_24:
    .word 0x3F4CCCCD  # 0.8f
ro_28:
    .word 0xBD4CCCCD  # -0.05f
ro_2C:
    .word 0x3DA3D70A  # 0.08f
ro_30:
    .word 0x3D75C28F  # 0.06f
ro_34:
    .word 0x3DA3D70A  # 0.08f
ro_38:
    .word 0xBCA3D70A  # -0.02f
ro_3C:
    .word 0x3FA66666  # 1.3f
ro_40:
    .word 0xBDCCCCCD  # -0.1f
ro_44:
    .word 0x3D4CCCCD  # 0.05f
ro_48:
    .word 0x3CCCCCCD  # 0.025f
ro_4C:
    .word 0x3F7D70A4  # 0.99f
ro_50:
    .word 0x3D4CCCCD  # 0.05f
ro_54:
    .word 0x3D4CCCCD  # 0.05f
ro_58:
    .word 0x3CA3D70A  # 0.02f
ro_5C:
    .word 0x3DCCCCCD  # 0.1f
ro_60:
    .word 0x3C23D70A  # 0.01f
ro_64:
    .word 0x3E3851EC  # 0.18f
ro_68:
    .word 0x3DCCCCCD  # 0.1f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x40000102  # 2.00006f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40010302  # 2.01581f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40020304  # 2.03143f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40030504  # 2.04718f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40040506  # 2.06281f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40050706  # 2.07855f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40060708  # 2.09418f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40070908  # 2.10993f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x4008090A  # 2.12555f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x40090B0A  # 2.1413f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x400A0B0C  # 2.15692f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x400B0D0C  # 2.17267f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
data_C8:
    .word 0x00000000
    .word 0x00000000
    .word 0xC1F00000  # -30f
    .word 0x00000000
    .word 0x00000000
    .word 0x41F00000  # 30f
data_E0:
    .word 0x41000000  # 8f
    .word 0x41000000  # 8f
data_E8:
    .word 0x01010000
data_EC:
    .word 0x00000000
    .word 0x00000000
    .word 0xC1F00000  # -30f
    .word 0x00000000
    .word 0x00000000
    .word 0x41F00000  # 30f
data_104:
    .word 0x41000000  # 8f
    .word 0x41000000  # 8f
    .word 0x00000000
