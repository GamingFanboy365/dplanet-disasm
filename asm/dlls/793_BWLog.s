# DLL 793 (id 0x8248): BWLog (objects: BWLog)
# text 0x2750, rodata 0xA0, data 0x40, bss 0x0
.include "dll.inc"

dll_header 21, 1, 1
dll_ctor   BWLog_ctor
dll_dtor   BWLog_dtor
dll_export BWLog_setup  # 0
dll_export BWLog_control  # 1
dll_export BWLog_update  # 2
dll_export BWLog_print  # 3
dll_export BWLog_free  # 4
dll_export BWLog_getModelFlags  # 5
dll_export BWLog_getStateSize  # 6
dll_export BWLog_tryMount  # 7
dll_export BWLog_getMountSide  # 8
dll_export BWLog_getSeatPos  # 9
dll_export BWLog_checkDismount  # 10
dll_export BWLog_getDismountSide  # 11
dll_export BWLog_getCameraFocus  # 12
dll_export BWLog_getRideState  # 13
dll_export BWLog_setRideState  # 14
dll_export BWLog_getSteerLean  # 15
dll_export BWLog_getRiderAnimSpeed  # 16
dll_export BWLog_getRacePlace  # 17
dll_export BWLog_emptyExport18  # 18
dll_export BWLog_emptyExport19  # 19
dll_export BWLog_emptyExport20  # 20
dll_header_end

dll_got
got_import gDLL_objcollide, 0x10
got_import objAddToGroup, 0x14
got_import objFindNearestInGroup, 0x18
got_import vec3fDistance, 0x1C
got_import mtxfFromTransform, 0x20
got_import mtxfFromInverseTransform, 0x24
got_import mtxfTransformPoint, 0x28
got_import sqrtf, 0x2C
got_import D_8008C958, 0x30
got_import arctan2f, 0x34
got_import objDrawModel, 0x38
got_import objRemoveFromGroup, 0x3C
got_import gDLL_amsfx, 0x40
got_import objGetPlayer, 0x44
got_import joyGetPressed, 0x48
got_import objLeaveMap, 0x4C
got_import gDLL_camcontrol, 0x50
got_import objUpdateMap, 0x54
got_import diPrintf, 0x58
got_import sinCosF_A, 0x5C
got_import D_8008C950, 0x60
got_import joyClampStickX, 0x64
got_import joyClampStickY, 0x68
got_import curveEvalHermite, 0x6C
got_import objGetGroup, 0x70
got_import sinCosF_B, 0x74
got_import gDLL_partfx, 0x78
dll_gp_relocs
    .word BWLog_setup
    .word BWLog_control
    .word BWLog_print
    .word BWLog_free
    .word BWLog_tryMount
    .word BWLog_getMountSide
    .word BWLog_checkDismount
    .word BWLog_getCameraFocus
    .word BWLog_setRideState
    .word BWLog_getRiderAnimSpeed
    .word BWLog_floatEnd
    .word BWLog_readPad
    .word BWLog_startRoll
    .word BWLog_updateRoll
    .word BWLog_updateSteering
    .word BWLog_sampleCurrents
    .word BWLog_updateSounds
    .word BWLog_waterFx
dll_data_relocs
dll_got_end

dll_text

glabel BWLog_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BWLog_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BWLog_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ sw     $a1, 0x34($sp)
/* 0040 */ sw     $a2, 0x38($sp)
/* 0044 */ lw     $t6, GOT_gDLL_objcollide($gp)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ lui    $a2, 0x804
/* 0050 */ lw     $t6, 0x0($t6)
/* 0054 */ ori    $a2, $a2, 0x23
/* 0058 */ or     $a1, $zero, $zero
/* 005C */ lw     $t7, 0x0($t6)
/* 0060 */ addiu  $a3, $zero, 0x1
/* 0064 */ or     $a0, $s1, $zero
/* 0068 */ lw     $t9, 0x4($t7)  # gDLL_objcollide[0]
/* 006C */ jalr   $t9
/* 0070 */ nop
/* 0074 */ lw     $gp, 0x28($sp)
/* 0078 */ or     $a0, $s1, $zero
/* 007C */ addiu  $a1, $zero, 0x2
/* 0080 */ lw     $t0, GOT_gDLL_objcollide($gp)
/* 0084 */ lw     $t8, GOT_data($gp)
/* 0088 */ lw     $a2, GOT_data($gp)
/* 008C */ lw     $t0, 0x0($t0)
/* 0090 */ addiu  $t8, $t8, %lo(data_20)
/* 0094 */ sw     $t8, 0x10($sp)
/* 0098 */ lw     $t1, 0x0($t0)
/* 009C */ lw     $a3, GOT_data($gp)
/* 00A0 */ addiu  $a2, $a2, %lo(data_0)
/* 00A4 */ lw     $t9, 0xC($t1)  # gDLL_objcollide[2]
/* 00A8 */ addiu  $a3, $a3, %lo(data_18)
/* 00AC */ jalr   $t9
/* 00B0 */ nop
/* 00B4 */ lw     $gp, 0x28($sp)
/* 00B8 */ addiu  $t2, $zero, 0x64
/* 00BC */ sb     $t2, 0x254($s1)
/* 00C0 */ lw     $t9, GOT_objAddToGroup($gp)
/* 00C4 */ or     $a0, $s0, $zero
/* 00C8 */ addiu  $a1, $zero, 0xB
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ lui    $at, 0x4170
/* 00D8 */ mtc1   $at, $f4
/* 00DC */ lw     $gp, 0x28($sp)
/* 00E0 */ addiu  $t3, $zero, 0x2000
/* 00E4 */ sh     $t3, 0x31E($s1)
/* 00E8 */ swc1   $f4, 0x2B4($s1)
/* 00EC */ lw     $a0, 0x64($s0)
/* 00F0 */ lui    $at, 0x4
/* 00F4 */ ori    $at, $at, 0xA50
/* 00F8 */ lw     $t4, 0x30($a0)
/* 00FC */ addiu  $a1, $zero, 0xFF
/* 0100 */ addiu  $t0, $zero, 0x7F
/* 0104 */ or     $t5, $t4, $at
/* 0108 */ sw     $t5, 0x30($a0)
/* 010C */ lw     $t6, 0x64($s0)
/* 0110 */ addiu  $a0, $zero, 0x2
/* 0114 */ or     $v1, $zero, $zero
/* 0118 */ sb     $a1, 0x3C($t6)
/* 011C */ lw     $t7, 0x64($s0)
/* 0120 */ or     $v0, $s1, $zero
/* 0124 */ sb     $a1, 0x3D($t7)
/* 0128 */ lw     $t8, 0x64($s0)
/* 012C */ sb     $a1, 0x3E($t8)
/* 0130 */ lw     $t1, 0x64($s0)
/* 0134 */ sb     $t0, 0x3F($t1)
.L138:
/* 0138 */ lwc1   $f6, 0xC($s0)
/* 013C */ addiu  $v1, $v1, 0x1
/* 0140 */ addiu  $v0, $v0, 0xC
/* 0144 */ swc1   $f6, 0x254($v0)
/* 0148 */ lwc1   $f8, 0x10($s0)
/* 014C */ swc1   $f8, 0x258($v0)
/* 0150 */ lwc1   $f10, 0x14($s0)
/* 0154 */ bne    $v1, $a0, .L138
/* 0158 */ swc1   $f10, 0x25C($v0)
/* 015C */ lw     $ra, 0x2C($sp)
/* 0160 */ lw     $s0, 0x20($sp)
/* 0164 */ lw     $s1, 0x24($sp)
/* 0168 */ jr     $ra
/* 016C */ addiu  $sp, $sp, 0x30

# export 1
glabel BWLog_control
/* 0170 */ lui    $gp, 0x0
/* 0174 */ ori    $gp, $gp, 0x0
/* 0178 */ nop
/* 017C */ addiu  $sp, $sp, -0x198
/* 0180 */ sw     $ra, 0x5C($sp)
/* 0184 */ sw     $fp, 0x58($sp)
/* 0188 */ sw     $gp, 0x54($sp)
/* 018C */ sw     $s7, 0x50($sp)
/* 0190 */ sw     $s6, 0x4C($sp)
/* 0194 */ sw     $s5, 0x48($sp)
/* 0198 */ sw     $s4, 0x44($sp)
/* 019C */ sw     $s3, 0x40($sp)
/* 01A0 */ sw     $s2, 0x3C($sp)
/* 01A4 */ sw     $s1, 0x38($sp)
/* 01A8 */ sw     $s0, 0x34($sp)
/* 01AC */ sdc1   $f22, 0x28($sp)
/* 01B0 */ sdc1   $f20, 0x20($sp)
/* 01B4 */ or     $a1, $a0, $zero
/* 01B8 */ lw     $at, GOT_ro($gp)
/* 01BC */ lw     $t9, GOT_objFindNearestInGroup($gp)
/* 01C0 */ lw     $t6, 0xB8($a1)
/* 01C4 */ lwc1   $f4, %lo(ro_1C)($at)
/* 01C8 */ sw     $a1, 0x198($sp)
/* 01CC */ addiu  $a0, $zero, 0x17
/* 01D0 */ addiu  $a2, $sp, 0x98
/* 01D4 */ sw     $t6, 0x194($sp)
/* 01D8 */ jalr   $t9
/* 01DC */ swc1   $f4, 0x98($sp)
/* 01E0 */ lw     $a2, 0x194($sp)
/* 01E4 */ lw     $gp, 0x54($sp)
/* 01E8 */ beqz   $v0, .L2BC
/* 01EC */ sw     $v0, 0x338($a2)
/* 01F0 */ lw     $t9, GOT_vec3fDistance($gp)
/* 01F4 */ lw     $a0, 0x198($sp)
/* 01F8 */ lw     $s0, 0x4C($v0)
/* 01FC */ addiu  $a1, $v0, 0x18
/* 0200 */ jalr   $t9
/* 0204 */ addiu  $a0, $a0, 0x18
/* 0208 */ lw     $v1, 0x194($sp)
/* 020C */ swc1   $f0, 0x98($sp)
/* 0210 */ addiu  $v0, $zero, 0x2
/* 0214 */ lbu    $t7, 0x32E($v1)
/* 0218 */ lw     $gp, 0x54($sp)
/* 021C */ lui    $at, 0x3F00
/* 0220 */ bne    $v0, $t7, .L234
/* 0224 */ or     $s2, $zero, $zero
/* 0228 */ lw     $at, GOT_ro($gp)
/* 022C */ b      .L23C
/* 0230 */ lwc1   $f2, %lo(ro_20)($at)
.L234:
/* 0234 */ mtc1   $at, $f2
/* 0238 */ nop
.L23C:
/* 023C */ lh     $t8, 0x1A($s0)
/* 0240 */ or     $s0, $v1, $zero
/* 0244 */ mtc1   $t8, $f6
/* 0248 */ nop
/* 024C */ cvt.s.w $f8, $f6
/* 0250 */ c.lt.s $f0, $f8
/* 0254 */ nop
/* 0258 */ bc1fl  .L2B8
/* 025C */ sw     $zero, 0x338($v1)
/* 0260 */ lwc1   $f16, 0x278($s0)
/* 0264 */ addiu  $s2, $s2, 0x1
/* 0268 */ lwc1   $f20, 0x280($s0)
/* 026C */ mul.s  $f22, $f16, $f2
/* 0270 */ beq    $s2, $v0, .L29C
/* 0274 */ nop
.L278:
/* 0278 */ mul.s  $f18, $f20, $f2
/* 027C */ lwc1   $f16, 0x284($s0)
/* 0280 */ lwc1   $f20, 0x28C($s0)
/* 0284 */ addiu  $s2, $s2, 0x1
/* 0288 */ swc1   $f22, 0x278($s0)
/* 028C */ mul.s  $f22, $f16, $f2
/* 0290 */ addiu  $s0, $s0, 0xC
/* 0294 */ bne    $s2, $v0, .L278
/* 0298 */ swc1   $f18, 0x274($s0)
.L29C:
/* 029C */ mul.s  $f18, $f20, $f2
/* 02A0 */ addiu  $s0, $s0, 0xC
/* 02A4 */ swc1   $f22, 0x26C($s0)
/* 02A8 */ swc1   $f18, 0x274($s0)
/* 02AC */ b      .L2BC
/* 02B0 */ lw     $a2, 0x194($sp)
/* 02B4 */ sw     $zero, 0x338($v1)
.L2B8:
/* 02B8 */ lw     $a2, 0x194($sp)
.L2BC:
/* 02BC */ lw     $t9, GOT_text($gp)
/* 02C0 */ lw     $a0, 0x198($sp)
/* 02C4 */ or     $a1, $a2, $zero
/* 02C8 */ addiu  $t9, $t9, %lo(BWLog_sampleCurrents)
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $t9, 0x194($sp)
/* 02D8 */ addiu  $at, $zero, 0x2
/* 02DC */ lw     $gp, 0x54($sp)
/* 02E0 */ lbu    $t0, 0x32E($t9)
/* 02E4 */ bne    $t0, $at, .L3EC
/* 02E8 */ or     $a1, $t9, $zero
/* 02EC */ lw     $t9, GOT_text($gp)
/* 02F0 */ lw     $a0, 0x198($sp)
/* 02F4 */ addiu  $t9, $t9, %lo(BWLog_readPad)
/* 02F8 */ jalr   $t9
/* 02FC */ nop
/* 0300 */ lw     $a1, 0x194($sp)
/* 0304 */ addiu  $at, $zero, 0x1
/* 0308 */ lw     $gp, 0x54($sp)
/* 030C */ lbu    $v0, 0x32A($a1)
/* 0310 */ beq    $v0, $at, .L338
/* 0314 */ addiu  $at, $zero, 0x2
/* 0318 */ beq    $v0, $at, .L338
/* 031C */ addiu  $at, $zero, 0x3
/* 0320 */ beq    $v0, $at, .L354
/* 0324 */ addiu  $at, $zero, 0x4
/* 0328 */ beq    $v0, $at, .L354
/* 032C */ nop
/* 0330 */ b      .L370
/* 0334 */ nop
.L338:
/* 0338 */ lw     $t9, GOT_text($gp)
/* 033C */ lw     $a0, 0x198($sp)
/* 0340 */ addiu  $t9, $t9, %lo(BWLog_updateRoll)
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ b      .L388
/* 0350 */ lw     $gp, 0x54($sp)
.L354:
/* 0354 */ lw     $t9, GOT_text($gp)
/* 0358 */ lw     $a0, 0x198($sp)
/* 035C */ addiu  $t9, $t9, %lo(BWLog_emptyMove)
/* 0360 */ jalr   $t9
/* 0364 */ nop
/* 0368 */ b      .L388
/* 036C */ lw     $gp, 0x54($sp)
.L370:
/* 0370 */ lw     $t9, GOT_text($gp)
/* 0374 */ lw     $a0, 0x198($sp)
/* 0378 */ addiu  $t9, $t9, %lo(BWLog_updateSteering)
/* 037C */ jalr   $t9
/* 0380 */ nop
/* 0384 */ lw     $gp, 0x54($sp)
.L388:
/* 0388 */ lw     $v1, 0x194($sp)
/* 038C */ lw     $at, GOT_ro($gp)
/* 0390 */ lw     $v0, 0x198($sp)
/* 0394 */ lh     $t1, 0x324($v1)
/* 0398 */ lwc1   $f10, %lo(ro_24)($at)
/* 039C */ lh     $t2, 0x322($v1)
/* 03A0 */ mtc1   $t1, $f6
/* 03A4 */ lui    $at, 0x4270
/* 03A8 */ mtc1   $at, $f18
/* 03AC */ cvt.s.w $f8, $f6
/* 03B0 */ mtc1   $t2, $f6
/* 03B4 */ lw     $at, GOT_ro($gp)
/* 03B8 */ lh     $t7, 0x0($v0)
/* 03BC */ mul.s  $f16, $f8, $f10
/* 03C0 */ cvt.s.w $f8, $f6
/* 03C4 */ sub.s  $f4, $f18, $f16
/* 03C8 */ lwc1   $f18, %lo(ro_28)($at)
/* 03CC */ mul.s  $f10, $f8, $f4
/* 03D0 */ nop
/* 03D4 */ mul.s  $f16, $f10, $f18
/* 03D8 */ trunc.w.s $f6, $f16
/* 03DC */ mfc1   $t6, $f6
/* 03E0 */ nop
/* 03E4 */ subu   $t8, $t7, $t6
/* 03E8 */ sh     $t8, 0x0($v0)
.L3EC:
/* 03EC */ lw     $v0, 0x198($sp)
/* 03F0 */ lui    $at, 0x3F80
/* 03F4 */ mtc1   $at, $f8
/* 03F8 */ lh     $t0, 0x0($v0)
/* 03FC */ addiu  $s0, $sp, 0x160
/* 0400 */ or     $a1, $s0, $zero
/* 0404 */ sh     $t0, 0x160($sp)
/* 0408 */ lh     $t9, 0x2($v0)
/* 040C */ addiu  $a0, $sp, 0x120
/* 0410 */ sh     $t9, 0x162($sp)
/* 0414 */ lh     $t1, 0x4($v0)
/* 0418 */ swc1   $f8, 0x168($sp)
/* 041C */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0420 */ sh     $t1, 0x164($sp)
/* 0424 */ lwc1   $f4, 0xC($v0)
/* 0428 */ swc1   $f4, 0x16C($sp)
/* 042C */ lwc1   $f10, 0x10($v0)
/* 0430 */ swc1   $f10, 0x170($sp)
/* 0434 */ lwc1   $f18, 0x14($v0)
/* 0438 */ jalr   $t9
/* 043C */ swc1   $f18, 0x174($sp)
/* 0440 */ lw     $gp, 0x54($sp)
/* 0444 */ mtc1   $zero, $f0
/* 0448 */ sh     $zero, 0x164($sp)
/* 044C */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0450 */ addiu  $a0, $sp, 0xE0
/* 0454 */ or     $a1, $s0, $zero
/* 0458 */ swc1   $f0, 0x16C($sp)
/* 045C */ swc1   $f0, 0x170($sp)
/* 0460 */ jalr   $t9
/* 0464 */ swc1   $f0, 0x174($sp)
/* 0468 */ lw     $gp, 0x54($sp)
/* 046C */ lh     $t2, 0x160($sp)
/* 0470 */ lh     $t4, 0x162($sp)
/* 0474 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 0478 */ negu   $t3, $t2
/* 047C */ negu   $t5, $t4
/* 0480 */ sh     $t3, 0x160($sp)
/* 0484 */ sh     $t5, 0x162($sp)
/* 0488 */ addiu  $a0, $sp, 0xA0
/* 048C */ jalr   $t9
/* 0490 */ or     $a1, $s0, $zero
/* 0494 */ lw     $s1, 0x194($sp)
/* 0498 */ lw     $gp, 0x54($sp)
/* 049C */ mtc1   $zero, $f20
/* 04A0 */ or     $s2, $zero, $zero
/* 04A4 */ lw     $s3, GOT_data($gp)
/* 04A8 */ lw     $at, GOT_ro($gp)
/* 04AC */ or     $s0, $s1, $zero
/* 04B0 */ addiu  $s4, $s1, 0x260
/* 04B4 */ addiu  $s5, $s1, 0x264
/* 04B8 */ addiu  $s6, $s1, 0x268
/* 04BC */ addiu  $s7, $s1, 0x278
/* 04C0 */ addiu  $fp, $s1, 0x280
/* 04C4 */ addiu  $s3, $s3, %lo(data_0)
/* 04C8 */ lwc1   $f22, %lo(ro_2C)($at)
.L4CC:
/* 04CC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 04D0 */ addiu  $a0, $sp, 0x120
/* 04D4 */ lw     $a1, 0x0($s3)
/* 04D8 */ lw     $a2, 0x4($s3)
/* 04DC */ lw     $a3, 0x8($s3)
/* 04E0 */ sw     $s4, 0x10($sp)
/* 04E4 */ sw     $s5, 0x14($sp)
/* 04E8 */ jalr   $t9
/* 04EC */ sw     $s6, 0x18($sp)
/* 04F0 */ lw     $gp, 0x54($sp)
/* 04F4 */ lw     $a0, 0x198($sp)
/* 04F8 */ lw     $a1, 0x194($sp)
/* 04FC */ lw     $t9, GOT_text($gp)
/* 0500 */ or     $a2, $s2, $zero
/* 0504 */ addiu  $t9, $t9, %lo(BWLog_floatEnd)
/* 0508 */ jalr   $t9
/* 050C */ nop
/* 0510 */ lw     $gp, 0x54($sp)
/* 0514 */ lw     $a1, 0x2D0($s1)
/* 0518 */ lw     $a3, 0x2E0($s1)
/* 051C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0520 */ mfc1   $a2, $f20
/* 0524 */ addiu  $t7, $sp, 0x184
/* 0528 */ addiu  $t6, $sp, 0x188
/* 052C */ addiu  $t8, $sp, 0x18C
/* 0530 */ sw     $t8, 0x18($sp)
/* 0534 */ sw     $t6, 0x14($sp)
/* 0538 */ sw     $t7, 0x10($sp)
/* 053C */ jalr   $t9
/* 0540 */ addiu  $a0, $sp, 0xA0
/* 0544 */ lui    $at, 0xBF00
/* 0548 */ lwc1   $f0, 0x184($sp)
/* 054C */ mtc1   $at, $f16
/* 0550 */ lui    $at, 0x3F00
/* 0554 */ lwc1   $f2, 0x18C($sp)
/* 0558 */ mul.s  $f0, $f0, $f16
/* 055C */ mtc1   $at, $f6
/* 0560 */ lw     $gp, 0x54($sp)
/* 0564 */ mul.s  $f2, $f2, $f6
/* 0568 */ lw     $t9, GOT_sqrtf($gp)
/* 056C */ mul.s  $f8, $f0, $f0
/* 0570 */ swc1   $f0, 0x184($sp)
/* 0574 */ mul.s  $f4, $f2, $f2
/* 0578 */ swc1   $f2, 0x18C($sp)
/* 057C */ jalr   $t9
/* 0580 */ add.s  $f12, $f8, $f4
/* 0584 */ lw     $v0, 0x194($sp)
/* 0588 */ lw     $gp, 0x54($sp)
/* 058C */ mfc1   $a2, $f20
/* 0590 */ swc1   $f0, 0x310($v0)
/* 0594 */ lwc1   $f10, 0x18C($sp)
/* 0598 */ lwc1   $f18, 0x2FC($v0)
/* 059C */ lw     $v1, GOT_D_8008C958($gp)
/* 05A0 */ addiu  $a0, $sp, 0xE0
/* 05A4 */ add.s  $f16, $f10, $f18
/* 05A8 */ lwc1   $f8, 0x0($v1)
/* 05AC */ addiu  $t9, $sp, 0x9C
/* 05B0 */ swc1   $f16, 0x18C($sp)
/* 05B4 */ lwc1   $f2, 0x290($s1)
/* 05B8 */ sub.s  $f6, $f16, $f2
/* 05BC */ mul.s  $f4, $f6, $f8
/* 05C0 */ nop
/* 05C4 */ mul.s  $f10, $f4, $f22
/* 05C8 */ add.s  $f18, $f2, $f10
/* 05CC */ swc1   $f18, 0x290($s1)
/* 05D0 */ lbu    $t0, 0x32A($v0)
/* 05D4 */ lwc1   $f16, 0x184($sp)
/* 05D8 */ bnez   $t0, .L600
/* 05DC */ nop
/* 05E0 */ lwc1   $f0, 0x298($s1)
/* 05E4 */ lwc1   $f8, 0x0($v1)
/* 05E8 */ sub.s  $f6, $f16, $f0
/* 05EC */ mul.s  $f4, $f6, $f8
/* 05F0 */ nop
/* 05F4 */ mul.s  $f10, $f4, $f22
/* 05F8 */ add.s  $f18, $f0, $f10
/* 05FC */ swc1   $f18, 0x298($s1)
.L600:
/* 0600 */ lwc1   $f16, 0x290($s1)
/* 0604 */ lw     $a1, 0x298($s1)
/* 0608 */ sw     $t9, 0x14($sp)
/* 060C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0610 */ neg.s  $f6, $f16
/* 0614 */ sw     $fp, 0x18($sp)
/* 0618 */ mfc1   $a3, $f6
/* 061C */ jalr   $t9
/* 0620 */ sw     $s7, 0x10($sp)
/* 0624 */ lw     $gp, 0x54($sp)
/* 0628 */ lwc1   $f8, 0x278($s0)
/* 062C */ addiu  $s2, $s2, 0x1
/* 0630 */ lw     $at, GOT_D_8008C958($gp)
/* 0634 */ addiu  $s0, $s0, 0xC
/* 0638 */ addiu  $s3, $s3, 0xC
/* 063C */ lwc1   $f0, 0x0($at)
/* 0640 */ addiu  $at, $zero, 0x2
/* 0644 */ addiu  $s4, $s4, 0xC
/* 0648 */ mul.s  $f4, $f8, $f0
/* 064C */ addiu  $s5, $s5, 0xC
/* 0650 */ addiu  $s6, $s6, 0xC
/* 0654 */ addiu  $s1, $s1, 0x4
/* 0658 */ addiu  $s7, $s7, 0xC
/* 065C */ addiu  $fp, $fp, 0xC
/* 0660 */ swc1   $f4, 0x184($sp)
/* 0664 */ lwc1   $f10, 0x270($s0)
/* 0668 */ lwc1   $f8, 0x184($sp)
/* 066C */ mul.s  $f18, $f10, $f0
/* 0670 */ swc1   $f18, 0x188($sp)
/* 0674 */ lwc1   $f16, 0x274($s0)
/* 0678 */ mul.s  $f6, $f16, $f0
/* 067C */ swc1   $f6, 0x18C($sp)
/* 0680 */ lwc1   $f4, 0x254($s0)
/* 0684 */ lwc1   $f16, 0x258($s0)
/* 0688 */ add.s  $f10, $f8, $f4
/* 068C */ lwc1   $f4, 0x25C($s0)
/* 0690 */ swc1   $f10, 0x254($s0)
/* 0694 */ lwc1   $f18, 0x188($sp)
/* 0698 */ add.s  $f6, $f18, $f16
/* 069C */ swc1   $f6, 0x258($s0)
/* 06A0 */ lwc1   $f8, 0x18C($sp)
/* 06A4 */ add.s  $f10, $f8, $f4
/* 06A8 */ bne    $s2, $at, .L4CC
/* 06AC */ swc1   $f10, 0x25C($s0)
/* 06B0 */ lw     $t1, 0x194($sp)
/* 06B4 */ lui    $at, 0x3F00
/* 06B8 */ lw     $t2, 0x198($sp)
/* 06BC */ lwc1   $f18, 0x26C($t1)
/* 06C0 */ lwc1   $f16, 0x260($t1)
/* 06C4 */ add.s  $f6, $f18, $f16
/* 06C8 */ swc1   $f6, 0x178($sp)
/* 06CC */ lwc1   $f4, 0x264($t1)
/* 06D0 */ lwc1   $f8, 0x270($t1)
/* 06D4 */ add.s  $f10, $f8, $f4
/* 06D8 */ mtc1   $at, $f4
/* 06DC */ swc1   $f10, 0x17C($sp)
/* 06E0 */ lwc1   $f16, 0x268($t1)
/* 06E4 */ lwc1   $f18, 0x274($t1)
/* 06E8 */ add.s  $f8, $f18, $f16
/* 06EC */ mul.s  $f18, $f6, $f4
/* 06F0 */ mtc1   $at, $f16
/* 06F4 */ mtc1   $at, $f4
/* 06F8 */ swc1   $f8, 0x180($sp)
/* 06FC */ mul.s  $f6, $f10, $f16
/* 0700 */ swc1   $f18, 0xC($t2)
/* 0704 */ mul.s  $f18, $f8, $f4
/* 0708 */ swc1   $f6, 0x10($t2)
/* 070C */ swc1   $f18, 0x14($t2)
/* 0710 */ lwc1   $f16, 0x260($t1)
/* 0714 */ lwc1   $f10, 0x26C($t1)
/* 0718 */ lw     $t9, GOT_sqrtf($gp)
/* 071C */ sub.s  $f6, $f10, $f16
/* 0720 */ swc1   $f6, 0x178($sp)
/* 0724 */ lwc1   $f4, 0x264($t1)
/* 0728 */ lwc1   $f8, 0x270($t1)
/* 072C */ sub.s  $f18, $f8, $f4
/* 0730 */ mul.s  $f4, $f6, $f6
/* 0734 */ swc1   $f18, 0x17C($sp)
/* 0738 */ lwc1   $f16, 0x268($t1)
/* 073C */ lwc1   $f10, 0x274($t1)
/* 0740 */ sub.s  $f8, $f10, $f16
/* 0744 */ mul.s  $f18, $f8, $f8
/* 0748 */ swc1   $f8, 0x180($sp)
/* 074C */ jalr   $t9
/* 0750 */ add.s  $f12, $f4, $f18
/* 0754 */ lw     $gp, 0x54($sp)
/* 0758 */ lwc1   $f12, 0x17C($sp)
/* 075C */ mov.s  $f14, $f0
/* 0760 */ lw     $t9, GOT_arctan2f($gp)
/* 0764 */ jalr   $t9
/* 0768 */ nop
/* 076C */ lw     $gp, 0x54($sp)
/* 0770 */ lw     $a0, 0x198($sp)
/* 0774 */ negu   $t3, $v0
/* 0778 */ lw     $s0, GOT_gDLL_objcollide($gp)
/* 077C */ sh     $t3, 0x2($a0)
/* 0780 */ lw     $a2, GOT_D_8008C958($gp)
/* 0784 */ lw     $t5, 0x0($s0)
/* 0788 */ lw     $a1, 0x194($sp)
/* 078C */ lw     $a2, 0x0($a2)
/* 0790 */ lw     $t7, 0x0($t5)
/* 0794 */ lw     $t9, 0x10($t7)  # gDLL_objcollide[3]
/* 0798 */ jalr   $t9
/* 079C */ nop
/* 07A0 */ lw     $t6, 0x0($s0)
/* 07A4 */ lw     $gp, 0x54($sp)
/* 07A8 */ lw     $a0, 0x198($sp)
/* 07AC */ lw     $t8, 0x0($t6)
/* 07B0 */ lw     $a1, 0x194($sp)
/* 07B4 */ lw     $t9, 0x14($t8)  # gDLL_objcollide[4]
/* 07B8 */ jalr   $t9
/* 07BC */ nop
/* 07C0 */ lw     $t0, 0x0($s0)
/* 07C4 */ lw     $gp, 0x54($sp)
/* 07C8 */ lw     $a0, 0x198($sp)
/* 07CC */ lw     $t2, 0x0($t0)
/* 07D0 */ lw     $a2, GOT_D_8008C958($gp)
/* 07D4 */ lw     $a1, 0x194($sp)
/* 07D8 */ lw     $t9, 0x18($t2)  # gDLL_objcollide[5]
/* 07DC */ lw     $a2, 0x0($a2)
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ lw     $gp, 0x54($sp)
/* 07EC */ lw     $a0, 0x198($sp)
/* 07F0 */ lw     $a1, 0x194($sp)
/* 07F4 */ lw     $t9, GOT_text($gp)
/* 07F8 */ addiu  $t9, $t9, %lo(BWLog_updateSounds)
/* 07FC */ jalr   $t9
/* 0800 */ nop
/* 0804 */ lw     $gp, 0x54($sp)
/* 0808 */ lw     $a0, 0x198($sp)
/* 080C */ lw     $a1, 0x194($sp)
/* 0810 */ lw     $t9, GOT_text($gp)
/* 0814 */ addiu  $t9, $t9, %lo(BWLog_waterFx)
/* 0818 */ jalr   $t9
/* 081C */ nop
/* 0820 */ lw     $gp, 0x54($sp)
/* 0824 */ lw     $ra, 0x5C($sp)
/* 0828 */ ldc1   $f20, 0x20($sp)
/* 082C */ ldc1   $f22, 0x28($sp)
/* 0830 */ lw     $s0, 0x34($sp)
/* 0834 */ lw     $s1, 0x38($sp)
/* 0838 */ lw     $s2, 0x3C($sp)
/* 083C */ lw     $s3, 0x40($sp)
/* 0840 */ lw     $s4, 0x44($sp)
/* 0844 */ lw     $s5, 0x48($sp)
/* 0848 */ lw     $s6, 0x4C($sp)
/* 084C */ lw     $s7, 0x50($sp)
/* 0850 */ lw     $fp, 0x58($sp)
/* 0854 */ jr     $ra
/* 0858 */ addiu  $sp, $sp, 0x198

# export 2
glabel BWLog_update
/* 085C */ sw     $a0, 0x0($sp)
/* 0860 */ jr     $ra
/* 0864 */ nop

# export 3
glabel BWLog_print
/* 0868 */ lui    $gp, 0x0
/* 086C */ ori    $gp, $gp, 0x0
/* 0870 */ nop
/* 0874 */ addiu  $sp, $sp, -0x28
/* 0878 */ sw     $ra, 0x24($sp)
/* 087C */ sw     $gp, 0x20($sp)
/* 0880 */ lb     $t6, 0x3F($sp)
/* 0884 */ lw     $t7, 0x38($sp)
/* 0888 */ lui    $at, 0x3F80
/* 088C */ beql   $t6, $zero, .L8B0
/* 0890 */ lw     $ra, 0x24($sp)
/* 0894 */ lw     $t9, GOT_objDrawModel($gp)
/* 0898 */ mtc1   $at, $f18
/* 089C */ sw     $t7, 0x10($sp)
/* 08A0 */ jalr   $t9
/* 08A4 */ swc1   $f18, 0x14($sp)
/* 08A8 */ lw     $gp, 0x20($sp)
/* 08AC */ lw     $ra, 0x24($sp)
.L8B0:
/* 08B0 */ addiu  $sp, $sp, 0x28
/* 08B4 */ jr     $ra
/* 08B8 */ nop

# export 4
glabel BWLog_free
/* 08BC */ lui    $gp, 0x0
/* 08C0 */ ori    $gp, $gp, 0x0
/* 08C4 */ nop
/* 08C8 */ addiu  $sp, $sp, -0x28
/* 08CC */ sw     $ra, 0x1C($sp)
/* 08D0 */ sw     $gp, 0x18($sp)
/* 08D4 */ sw     $a1, 0x2C($sp)
/* 08D8 */ lw     $t9, GOT_objRemoveFromGroup($gp)
/* 08DC */ lw     $t6, 0xB8($a0)
/* 08E0 */ addiu  $a1, $zero, 0xB
/* 08E4 */ jalr   $t9
/* 08E8 */ sw     $t6, 0x24($sp)
/* 08EC */ lw     $t7, 0x24($sp)
/* 08F0 */ lw     $gp, 0x18($sp)
/* 08F4 */ lw     $a0, 0x314($t7)
/* 08F8 */ beql   $a0, $zero, .L920
/* 08FC */ lw     $ra, 0x1C($sp)
/* 0900 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0904 */ lw     $t8, 0x0($t8)
/* 0908 */ lw     $t9, 0x0($t8)
/* 090C */ lw     $t9, 0x1C($t9)  # gDLL_amsfx[6]
/* 0910 */ jalr   $t9
/* 0914 */ nop
/* 0918 */ lw     $gp, 0x18($sp)
/* 091C */ lw     $ra, 0x1C($sp)
.L920:
/* 0920 */ addiu  $sp, $sp, 0x28
/* 0924 */ jr     $ra
/* 0928 */ nop

# export 5
glabel BWLog_getModelFlags
/* 092C */ sw     $a0, 0x0($sp)
/* 0930 */ or     $v0, $zero, $zero
/* 0934 */ jr     $ra
/* 0938 */ nop

# export 6
glabel BWLog_getStateSize
/* 093C */ sw     $a0, 0x0($sp)
/* 0940 */ sw     $a1, 0x4($sp)
/* 0944 */ addiu  $v0, $zero, 0x33C
/* 0948 */ jr     $ra
/* 094C */ nop

# true if free, near a place of group 0x17 and player nearer than 50
# export 7
glabel BWLog_tryMount
/* 0950 */ lui    $gp, 0x0
/* 0954 */ ori    $gp, $gp, 0x0
/* 0958 */ nop
/* 095C */ addiu  $sp, $sp, -0x20
/* 0960 */ sw     $ra, 0x1C($sp)
/* 0964 */ sw     $gp, 0x18($sp)
/* 0968 */ or     $a2, $a0, $zero
/* 096C */ or     $a3, $a1, $zero
/* 0970 */ lw     $v0, 0xB8($a2)
/* 0974 */ lbu    $t6, 0x32E($v0)
/* 0978 */ bnel   $t6, $zero, .L9D0
/* 097C */ or     $v0, $zero, $zero
/* 0980 */ lw     $t7, 0x338($v0)
/* 0984 */ beql   $t7, $zero, .L9D0
/* 0988 */ or     $v0, $zero, $zero
/* 098C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0990 */ addiu  $a0, $a3, 0x18
/* 0994 */ addiu  $a1, $a2, 0x18
/* 0998 */ jalr   $t9
/* 099C */ nop
/* 09A0 */ lui    $at, 0x4248
/* 09A4 */ mtc1   $at, $f4
/* 09A8 */ lw     $gp, 0x18($sp)
/* 09AC */ or     $v0, $zero, $zero
/* 09B0 */ c.lt.s $f0, $f4
/* 09B4 */ nop
/* 09B8 */ bc1fl  .L9D4
/* 09BC */ lw     $ra, 0x1C($sp)
/* 09C0 */ addiu  $v0, $zero, 0x1
/* 09C4 */ b      .L9D4
/* 09C8 */ lw     $ra, 0x1C($sp)
/* 09CC */ or     $v0, $zero, $zero
.L9D0:
/* 09D0 */ lw     $ra, 0x1C($sp)
.L9D4:
/* 09D4 */ addiu  $sp, $sp, 0x20
/* 09D8 */ jr     $ra
/* 09DC */ nop

# same code as DFlog_getMountSide: Export: 1 or 2, on which side of the log the player stands.
# export 8
glabel BWLog_getMountSide
/* 09E0 */ lui    $gp, 0x0
/* 09E4 */ ori    $gp, $gp, 0x0
/* 09E8 */ nop
/* 09EC */ addiu  $sp, $sp, -0xA0
/* 09F0 */ sw     $s0, 0x24($sp)
/* 09F4 */ or     $s0, $a0, $zero
/* 09F8 */ sw     $ra, 0x2C($sp)
/* 09FC */ sw     $gp, 0x28($sp)
/* 0A00 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0A04 */ jalr   $t9
/* 0A08 */ nop
/* 0A0C */ beqz   $v0, .LB10
/* 0A10 */ lw     $gp, 0x28($sp)
/* 0A14 */ lh     $t6, 0x0($s0)
/* 0A18 */ mtc1   $zero, $f0
/* 0A1C */ lui    $at, 0x3F80
/* 0A20 */ addiu  $t7, $t6, 0x4000
/* 0A24 */ sh     $t7, 0x88($sp)
/* 0A28 */ lh     $t8, 0x2($s0)
/* 0A2C */ mtc1   $at, $f4
/* 0A30 */ addiu  $a0, $sp, 0x48
/* 0A34 */ sh     $t8, 0x8A($sp)
/* 0A38 */ lh     $t9, 0x4($s0)
/* 0A3C */ sw     $v0, 0x30($sp)
/* 0A40 */ addiu  $a1, $sp, 0x88
/* 0A44 */ sh     $t9, 0x8C($sp)
/* 0A48 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0A4C */ swc1   $f0, 0x94($sp)
/* 0A50 */ swc1   $f0, 0x98($sp)
/* 0A54 */ swc1   $f0, 0x9C($sp)
/* 0A58 */ jalr   $t9
/* 0A5C */ swc1   $f4, 0x90($sp)
/* 0A60 */ lw     $gp, 0x28($sp)
/* 0A64 */ mtc1   $zero, $f0
/* 0A68 */ addiu  $t0, $sp, 0x44
/* 0A6C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0A70 */ addiu  $t1, $sp, 0x40
/* 0A74 */ addiu  $t2, $sp, 0x3C
/* 0A78 */ mfc1   $a1, $f0
/* 0A7C */ mfc1   $a2, $f0
/* 0A80 */ sw     $t2, 0x18($sp)
/* 0A84 */ sw     $t1, 0x14($sp)
/* 0A88 */ sw     $t0, 0x10($sp)
/* 0A8C */ addiu  $a0, $sp, 0x48
/* 0A90 */ jalr   $t9
/* 0A94 */ lui    $a3, 0x3F80
/* 0A98 */ lwc1   $f6, 0xC($s0)
/* 0A9C */ lwc1   $f8, 0x44($sp)
/* 0AA0 */ lwc1   $f16, 0x40($sp)
/* 0AA4 */ lwc1   $f18, 0x10($s0)
/* 0AA8 */ mul.s  $f10, $f6, $f8
/* 0AAC */ lw     $v1, 0x30($sp)
/* 0AB0 */ lw     $gp, 0x28($sp)
/* 0AB4 */ mul.s  $f4, $f16, $f18
/* 0AB8 */ lwc1   $f18, 0x3C($sp)
/* 0ABC */ add.s  $f6, $f10, $f4
/* 0AC0 */ lwc1   $f10, 0x14($s0)
/* 0AC4 */ mul.s  $f4, $f18, $f10
/* 0AC8 */ lwc1   $f10, 0xC($v1)
/* 0ACC */ add.s  $f0, $f6, $f4
/* 0AD0 */ mul.s  $f6, $f10, $f8
/* 0AD4 */ lwc1   $f4, 0x10($v1)
/* 0AD8 */ neg.s  $f0, $f0
/* 0ADC */ mul.s  $f10, $f16, $f4
/* 0AE0 */ lwc1   $f16, 0x14($v1)
/* 0AE4 */ mul.s  $f4, $f18, $f16
/* 0AE8 */ add.s  $f8, $f6, $f10
/* 0AEC */ mtc1   $zero, $f10
/* 0AF0 */ add.s  $f6, $f8, $f4
/* 0AF4 */ add.s  $f2, $f6, $f0
/* 0AF8 */ c.lt.s $f2, $f10
/* 0AFC */ nop
/* 0B00 */ bc1fl  .LB14
/* 0B04 */ addiu  $v0, $zero, 0x2
/* 0B08 */ b      .LB14
/* 0B0C */ addiu  $v0, $zero, 0x1
.LB10:
/* 0B10 */ addiu  $v0, $zero, 0x2
.LB14:
/* 0B14 */ lw     $ra, 0x2C($sp)
/* 0B18 */ lw     $s0, 0x24($sp)
/* 0B1C */ addiu  $sp, $sp, 0xA0
/* 0B20 */ jr     $ra
/* 0B24 */ nop

# same code as DFlog_getSeatPos: Export: own position for the rider.
# export 9
glabel BWLog_getSeatPos
/* 0B28 */ lwc1   $f4, 0xC($a0)
/* 0B2C */ swc1   $f4, 0x0($a1)
/* 0B30 */ lwc1   $f6, 0x10($a0)
/* 0B34 */ swc1   $f6, 0x0($a2)
/* 0B38 */ lwc1   $f8, 0x14($a0)
/* 0B3C */ swc1   $f8, 0x0($a3)
/* 0B40 */ jr     $ra
/* 0B44 */ nop

# true for B near a landing place when the log is slow (under 2)
# export 10
glabel BWLog_checkDismount
/* 0B48 */ lui    $gp, 0x0
/* 0B4C */ ori    $gp, $gp, 0x0
/* 0B50 */ nop
/* 0B54 */ addiu  $sp, $sp, -0x30
/* 0B58 */ sw     $ra, 0x2C($sp)
/* 0B5C */ sw     $gp, 0x28($sp)
/* 0B60 */ sw     $s2, 0x24($sp)
/* 0B64 */ sw     $s1, 0x20($sp)
/* 0B68 */ sw     $s0, 0x1C($sp)
/* 0B6C */ sdc1   $f20, 0x10($sp)
/* 0B70 */ sw     $a1, 0x34($sp)
/* 0B74 */ lw     $s2, 0xB8($a0)
/* 0B78 */ lw     $t6, 0x338($s2)
/* 0B7C */ beql   $t6, $zero, .LC20
/* 0B80 */ or     $v0, $zero, $zero
/* 0B84 */ lbu    $t7, 0x32E($s2)
/* 0B88 */ addiu  $at, $zero, 0x2
/* 0B8C */ bnel   $t7, $at, .LC20
/* 0B90 */ or     $v0, $zero, $zero
/* 0B94 */ lw     $t9, GOT_joyGetPressed($gp)
/* 0B98 */ or     $a0, $zero, $zero
/* 0B9C */ jalr   $t9
/* 0BA0 */ nop
/* 0BA4 */ andi   $t8, $v0, 0x4000
/* 0BA8 */ beqz   $t8, .LC1C
/* 0BAC */ lw     $gp, 0x28($sp)
/* 0BB0 */ or     $s0, $s2, $zero
/* 0BB4 */ mtc1   $zero, $f20
/* 0BB8 */ addiu  $s2, $zero, 0x18
/* 0BBC */ or     $s1, $zero, $zero
.LBC0:
/* 0BC0 */ lwc1   $f0, 0x280($s0)
/* 0BC4 */ lwc1   $f2, 0x278($s0)
/* 0BC8 */ lw     $t9, GOT_sqrtf($gp)
/* 0BCC */ mul.s  $f4, $f0, $f0
/* 0BD0 */ nop
/* 0BD4 */ mul.s  $f6, $f2, $f2
/* 0BD8 */ jalr   $t9
/* 0BDC */ add.s  $f12, $f4, $f6
/* 0BE0 */ addiu  $s1, $s1, 0xC
/* 0BE4 */ addiu  $s0, $s0, 0xC
/* 0BE8 */ lw     $gp, 0x28($sp)
/* 0BEC */ bne    $s1, $s2, .LBC0
/* 0BF0 */ add.s  $f20, $f20, $f0
/* 0BF4 */ lui    $at, 0x4000
/* 0BF8 */ mtc1   $at, $f8
/* 0BFC */ or     $v0, $zero, $zero
/* 0C00 */ c.lt.s $f20, $f8
/* 0C04 */ nop
/* 0C08 */ bc1fl  .LC24
/* 0C0C */ lw     $ra, 0x2C($sp)
/* 0C10 */ addiu  $v0, $zero, 0x1
/* 0C14 */ b      .LC24
/* 0C18 */ lw     $ra, 0x2C($sp)
.LC1C:
/* 0C1C */ or     $v0, $zero, $zero
.LC20:
/* 0C20 */ lw     $ra, 0x2C($sp)
.LC24:
/* 0C24 */ ldc1   $f20, 0x10($sp)
/* 0C28 */ lw     $s0, 0x1C($sp)
/* 0C2C */ lw     $s1, 0x20($sp)
/* 0C30 */ lw     $s2, 0x24($sp)
/* 0C34 */ jr     $ra
/* 0C38 */ addiu  $sp, $sp, 0x30

# always 0
# export 11
glabel BWLog_getDismountSide
/* 0C3C */ sw     $a0, 0x0($sp)
/* 0C40 */ or     $v0, $zero, $zero
/* 0C44 */ jr     $ra
/* 0C48 */ nop

# point (0, 0, -10) in the log's space for the camera
# export 12
glabel BWLog_getCameraFocus
/* 0C4C */ lui    $gp, 0x0
/* 0C50 */ ori    $gp, $gp, 0x0
/* 0C54 */ nop
/* 0C58 */ addiu  $sp, $sp, -0x88
/* 0C5C */ sw     $ra, 0x2C($sp)
/* 0C60 */ sw     $gp, 0x28($sp)
/* 0C64 */ sw     $a0, 0x88($sp)
/* 0C68 */ sw     $a1, 0x8C($sp)
/* 0C6C */ sw     $a2, 0x90($sp)
/* 0C70 */ sw     $a3, 0x94($sp)
/* 0C74 */ lw     $t6, 0x88($sp)
/* 0C78 */ lui    $at, 0x3F80
/* 0C7C */ mtc1   $at, $f4
/* 0C80 */ lh     $t7, 0x0($t6)
/* 0C84 */ sh     $zero, 0x32($sp)
/* 0C88 */ sh     $zero, 0x34($sp)
/* 0C8C */ sh     $t7, 0x30($sp)
/* 0C90 */ swc1   $f4, 0x38($sp)
/* 0C94 */ lwc1   $f6, 0xC($t6)
/* 0C98 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0C9C */ addiu  $a0, $sp, 0x48
/* 0CA0 */ swc1   $f6, 0x3C($sp)
/* 0CA4 */ lwc1   $f8, 0x10($t6)
/* 0CA8 */ addiu  $a1, $sp, 0x30
/* 0CAC */ swc1   $f8, 0x40($sp)
/* 0CB0 */ lwc1   $f10, 0x14($t6)
/* 0CB4 */ jalr   $t9
/* 0CB8 */ swc1   $f10, 0x44($sp)
/* 0CBC */ lw     $t9, 0x90($sp)
/* 0CC0 */ lw     $gp, 0x28($sp)
/* 0CC4 */ mtc1   $zero, $f0
/* 0CC8 */ sw     $t9, 0x14($sp)
/* 0CCC */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0CD0 */ lw     $t8, 0x8C($sp)
/* 0CD4 */ lw     $t0, 0x94($sp)
/* 0CD8 */ mfc1   $a1, $f0
/* 0CDC */ mfc1   $a2, $f0
/* 0CE0 */ addiu  $a0, $sp, 0x48
/* 0CE4 */ lui    $a3, 0xC120
/* 0CE8 */ sw     $t8, 0x10($sp)
/* 0CEC */ jalr   $t9
/* 0CF0 */ sw     $t0, 0x18($sp)
/* 0CF4 */ lw     $gp, 0x28($sp)
/* 0CF8 */ lw     $ra, 0x2C($sp)
/* 0CFC */ addiu  $sp, $sp, 0x88
/* 0D00 */ jr     $ra
/* 0D04 */ nop

# ride state in 0x32E
# export 13
glabel BWLog_getRideState
/* 0D08 */ lw     $v1, 0xB8($a0)
/* 0D0C */ lbu    $v0, 0x32E($v1)
/* 0D10 */ jr     $ra
/* 0D14 */ nop

# stores ride state, tells the player and switches the camera to action 0x2B or back
# export 14
glabel BWLog_setRideState
/* 0D18 */ lui    $gp, 0x0
/* 0D1C */ ori    $gp, $gp, 0x0
/* 0D20 */ nop
/* 0D24 */ addiu  $sp, $sp, -0x28
/* 0D28 */ sw     $ra, 0x1C($sp)
/* 0D2C */ sw     $gp, 0x18($sp)
/* 0D30 */ sw     $a1, 0x2C($sp)
/* 0D34 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0D38 */ sw     $a0, 0x28($sp)
/* 0D3C */ jalr   $t9
/* 0D40 */ nop
/* 0D44 */ lw     $a0, 0x28($sp)
/* 0D48 */ lw     $t7, 0x2C($sp)
/* 0D4C */ lw     $gp, 0x18($sp)
/* 0D50 */ lw     $t6, 0xB8($a0)
/* 0D54 */ or     $a2, $v0, $zero
/* 0D58 */ beqz   $t7, .LDBC
/* 0D5C */ sw     $t6, 0x20($sp)
/* 0D60 */ lw     $t9, GOT_objLeaveMap($gp)
/* 0D64 */ sw     $v0, 0x24($sp)
/* 0D68 */ jalr   $t9
/* 0D6C */ nop
/* 0D70 */ lw     $a0, 0x24($sp)
/* 0D74 */ lw     $gp, 0x18($sp)
/* 0D78 */ addiu  $a1, $zero, 0x1
/* 0D7C */ lw     $t8, 0x68($a0)
/* 0D80 */ lw     $t9, 0x0($t8)
/* 0D84 */ lw     $t9, 0x74($t9)
/* 0D88 */ jalr   $t9
/* 0D8C */ nop
/* 0D90 */ lw     $gp, 0x18($sp)
/* 0D94 */ or     $a0, $zero, $zero
/* 0D98 */ addiu  $a1, $zero, 0x2B
/* 0D9C */ lw     $t0, GOT_gDLL_camcontrol($gp)
/* 0DA0 */ lw     $t0, 0x0($t0)
/* 0DA4 */ lw     $t1, 0x0($t0)
/* 0DA8 */ lw     $t9, 0x24($t1)  # gDLL_camcontrol[8]
/* 0DAC */ jalr   $t9
/* 0DB0 */ nop
/* 0DB4 */ b      .LE14
/* 0DB8 */ lw     $gp, 0x18($sp)
.LDBC:
/* 0DBC */ lw     $t9, GOT_objUpdateMap($gp)
/* 0DC0 */ sw     $a2, 0x24($sp)
/* 0DC4 */ jalr   $t9
/* 0DC8 */ nop
/* 0DCC */ lw     $a0, 0x24($sp)
/* 0DD0 */ lw     $gp, 0x18($sp)
/* 0DD4 */ addiu  $a1, $zero, 0x1
/* 0DD8 */ lw     $t2, 0x68($a0)
/* 0DDC */ lw     $t3, 0x0($t2)
/* 0DE0 */ lw     $t9, 0x78($t3)
/* 0DE4 */ jalr   $t9
/* 0DE8 */ nop
/* 0DEC */ lw     $gp, 0x18($sp)
/* 0DF0 */ or     $a0, $zero, $zero
/* 0DF4 */ addiu  $a1, $zero, 0x1
/* 0DF8 */ lw     $t4, GOT_gDLL_camcontrol($gp)
/* 0DFC */ lw     $t4, 0x0($t4)
/* 0E00 */ lw     $t5, 0x0($t4)
/* 0E04 */ lw     $t9, 0x24($t5)  # gDLL_camcontrol[8]
/* 0E08 */ jalr   $t9
/* 0E0C */ nop
/* 0E10 */ lw     $gp, 0x18($sp)
.LE14:
/* 0E14 */ lw     $t6, 0x2C($sp)
/* 0E18 */ lw     $t7, 0x20($sp)
/* 0E1C */ sb     $t6, 0x32E($t7)
/* 0E20 */ lw     $ra, 0x1C($sp)
/* 0E24 */ jr     $ra
/* 0E28 */ addiu  $sp, $sp, 0x28

# progress of the roll and which side, for the rider's animation
# export 15
glabel BWLog_getSteerLean
/* 0E2C */ lw     $v0, 0xB8($a0)
/* 0E30 */ lwc1   $f4, 0x2CC($v0)
/* 0E34 */ swc1   $f4, 0x0($a1)
/* 0E38 */ lbu    $t6, 0x32B($v0)
/* 0E3C */ sw     $t6, 0x0($a2)
/* 0E40 */ jr     $ra
/* 0E44 */ nop

# always -0.006
# export 16
glabel BWLog_getRiderAnimSpeed
/* 0E48 */ lui    $gp, 0x0
/* 0E4C */ ori    $gp, $gp, 0x0
/* 0E50 */ nop
/* 0E54 */ sw     $a0, 0x0($sp)
/* 0E58 */ lw     $at, GOT_ro($gp)
/* 0E5C */ mtc1   $zero, $f0
/* 0E60 */ lwc1   $f4, %lo(ro_30)($at)
/* 0E64 */ swc1   $f4, 0x0($a1)
/* 0E68 */ jr     $ra
/* 0E6C */ nop

# always 0
# export 17
glabel BWLog_getRacePlace
/* 0E70 */ sw     $a0, 0x0($sp)
/* 0E74 */ or     $v0, $zero, $zero
/* 0E78 */ jr     $ra
/* 0E7C */ nop

# does nothing
# export 18
glabel BWLog_emptyExport18
/* 0E80 */ sw     $a0, 0x0($sp)
/* 0E84 */ jr     $ra
/* 0E88 */ nop

# does nothing
# export 19
glabel BWLog_emptyExport19
/* 0E8C */ sw     $a0, 0x0($sp)
/* 0E90 */ sw     $a1, 0x4($sp)
/* 0E94 */ jr     $ra
/* 0E98 */ nop

# does nothing
# export 20
glabel BWLog_emptyExport20
/* 0E9C */ sw     $a0, 0x0($sp)
/* 0EA0 */ sw     $a1, 0x4($sp)
/* 0EA4 */ sw     $a2, 0x8($sp)
/* 0EA8 */ jr     $ra
/* 0EAC */ nop

# buoyancy, drag and splash sounds of one end of the log ("Water too high")
glabel BWLog_floatEnd
/* 0EB0 */ lui    $gp, 0x0
/* 0EB4 */ ori    $gp, $gp, 0x0
/* 0EB8 */ nop
/* 0EBC */ addiu  $sp, $sp, -0x70
/* 0EC0 */ sw     $s0, 0x2C($sp)
/* 0EC4 */ or     $s0, $a1, $zero
/* 0EC8 */ sw     $ra, 0x34($sp)
/* 0ECC */ sw     $gp, 0x30($sp)
/* 0ED0 */ sdc1   $f20, 0x20($sp)
/* 0ED4 */ sw     $a0, 0x70($sp)
/* 0ED8 */ sw     $a2, 0x78($sp)
/* 0EDC */ lw     $t6, 0x78($sp)
/* 0EE0 */ lwc1   $f6, 0x2B4($s0)
/* 0EE4 */ lui    $at, 0x41F0
/* 0EE8 */ sll    $t8, $t6, 2
/* 0EEC */ sll    $t7, $t6, 2
/* 0EF0 */ subu   $t8, $t8, $t6
/* 0EF4 */ addu   $t0, $s0, $t7
/* 0EF8 */ sll    $t8, $t8, 2
/* 0EFC */ lwc1   $f4, 0x1FC($t0)
/* 0F00 */ addu   $t1, $s0, $t8
/* 0F04 */ lwc1   $f8, 0x264($t1)
/* 0F08 */ mtc1   $at, $f10
/* 0F0C */ add.s  $f20, $f4, $f6
/* 0F10 */ add.s  $f4, $f8, $f10
/* 0F14 */ c.lt.s $f4, $f20
/* 0F18 */ nop
/* 0F1C */ bc1fl  .LF4C
/* 0F20 */ lw     $t9, 0x78($sp)
/* 0F24 */ lw     $t9, GOT_diPrintf($gp)
/* 0F28 */ lw     $a0, GOT_ro($gp)
/* 0F2C */ sw     $t0, 0x40($sp)
/* 0F30 */ sw     $t1, 0x3C($sp)
/* 0F34 */ jalr   $t9
/* 0F38 */ addiu  $a0, $a0, %lo(ro_0)
/* 0F3C */ lw     $gp, 0x30($sp)
/* 0F40 */ lw     $t0, 0x40($sp)
/* 0F44 */ lw     $t1, 0x3C($sp)
/* 0F48 */ lw     $t9, 0x78($sp)
.LF4C:
/* 0F4C */ sll    $t2, $t9, 1
/* 0F50 */ lw     $t9, GOT_sinCosF_A($gp)
/* 0F54 */ addu   $v0, $s0, $t2
/* 0F58 */ lh     $a0, 0x31C($v0)
/* 0F5C */ sw     $t1, 0x3C($sp)
/* 0F60 */ sw     $t0, 0x40($sp)
/* 0F64 */ jalr   $t9
/* 0F68 */ sw     $v0, 0x38($sp)
/* 0F6C */ lui    $at, 0x3FC0
/* 0F70 */ mtc1   $at, $f6
/* 0F74 */ lw     $gp, 0x30($sp)
/* 0F78 */ lw     $v0, 0x38($sp)
/* 0F7C */ mul.s  $f8, $f0, $f6
/* 0F80 */ lw     $at, GOT_D_8008C958($gp)
/* 0F84 */ lhu    $t3, 0x31C($v0)
/* 0F88 */ mtc1   $zero, $f12
/* 0F8C */ lwc1   $f10, 0x0($at)
/* 0F90 */ lui    $at, 0x4400
/* 0F94 */ mtc1   $at, $f4
/* 0F98 */ add.s  $f20, $f20, $f8
/* 0F9C */ mtc1   $t3, $f8
/* 0FA0 */ mul.s  $f6, $f10, $f4
/* 0FA4 */ lw     $t0, 0x40($sp)
/* 0FA8 */ lw     $t1, 0x3C($sp)
/* 0FAC */ lui    $at, 0x4F80
/* 0FB0 */ bgez   $t3, .LFC4
/* 0FB4 */ cvt.s.w $f10, $f8
/* 0FB8 */ mtc1   $at, $f4
/* 0FBC */ nop
/* 0FC0 */ add.s  $f10, $f10, $f4
.LFC4:
/* 0FC4 */ add.s  $f8, $f10, $f6
/* 0FC8 */ addiu  $t5, $zero, 0x1
/* 0FCC */ lui    $at, 0x4F00
/* 0FD0 */ cfc1   $t4, $31
/* 0FD4 */ ctc1   $t5, $31
/* 0FD8 */ nop
/* 0FDC */ cvt.w.s $f4, $f8
/* 0FE0 */ cfc1   $t5, $31
/* 0FE4 */ nop
/* 0FE8 */ andi   $t5, $t5, 0x78
/* 0FEC */ beql   $t5, $zero, .L103C
/* 0FF0 */ mfc1   $t5, $f4
/* 0FF4 */ mtc1   $at, $f4
/* 0FF8 */ addiu  $t5, $zero, 0x1
/* 0FFC */ sub.s  $f4, $f8, $f4
/* 1000 */ ctc1   $t5, $31
/* 1004 */ nop
/* 1008 */ cvt.w.s $f4, $f4
/* 100C */ cfc1   $t5, $31
/* 1010 */ nop
/* 1014 */ andi   $t5, $t5, 0x78
/* 1018 */ bnez   $t5, .L1030
/* 101C */ nop
/* 1020 */ mfc1   $t5, $f4
/* 1024 */ lui    $at, 0x8000
/* 1028 */ b      .L1048
/* 102C */ or     $t5, $t5, $at
.L1030:
/* 1030 */ b      .L1048
/* 1034 */ addiu  $t5, $zero, -0x1
/* 1038 */ mfc1   $t5, $f4
.L103C:
/* 103C */ nop
/* 1040 */ bltz   $t5, .L1030
/* 1044 */ nop
.L1048:
/* 1048 */ sh     $t5, 0x31C($v0)
/* 104C */ ctc1   $t4, $31
/* 1050 */ lwc1   $f10, 0x264($t1)
/* 1054 */ sub.s  $f6, $f20, $f10
/* 1058 */ swc1   $f6, 0x60($sp)
/* 105C */ lwc1   $f8, 0x60($sp)
/* 1060 */ c.lt.s $f12, $f8
/* 1064 */ nop
/* 1068 */ bc1fl  .L11AC
/* 106C */ lwc1   $f4, 0x60($sp)
/* 1070 */ lwc1   $f4, 0x300($t0)
/* 1074 */ lui    $at, 0x42FE
/* 1078 */ c.lt.s $f4, $f12
/* 107C */ nop
/* 1080 */ bc1fl  .L11AC
/* 1084 */ lwc1   $f4, 0x60($sp)
/* 1088 */ mtc1   $at, $f2
/* 108C */ lwc1   $f10, 0x27C($t1)
/* 1090 */ lui    $at, 0x41A0
/* 1094 */ mtc1   $at, $f6
/* 1098 */ mul.s  $f0, $f10, $f2
/* 109C */ addiu  $a2, $zero, 0x1
/* 10A0 */ c.lt.s $f0, $f12
/* 10A4 */ nop
/* 10A8 */ bc1fl  .L10B8
/* 10AC */ c.lt.s $f2, $f0
/* 10B0 */ neg.s  $f0, $f0
/* 10B4 */ c.lt.s $f2, $f0
.L10B8:
/* 10B8 */ nop
/* 10BC */ bc1fl  .L10CC
/* 10C0 */ c.lt.s $f6, $f0
/* 10C4 */ mov.s  $f0, $f2
/* 10C8 */ c.lt.s $f6, $f0
.L10CC:
/* 10CC */ nop
/* 10D0 */ bc1fl  .L12F4
/* 10D4 */ lwc1   $f10, 0x60($sp)
/* 10D8 */ cfc1   $t7, $31
/* 10DC */ ctc1   $a2, $31
/* 10E0 */ lw     $a0, 0x70($sp)
/* 10E4 */ addiu  $a1, $zero, 0xA75
/* 10E8 */ cvt.w.s $f8, $f0
/* 10EC */ lui    $at, 0x4F00
/* 10F0 */ cfc1   $a2, $31
/* 10F4 */ nop
/* 10F8 */ andi   $a2, $a2, 0x78
/* 10FC */ beql   $a2, $zero, .L114C
/* 1100 */ mfc1   $a2, $f8
/* 1104 */ mtc1   $at, $f8
/* 1108 */ addiu  $a2, $zero, 0x1
/* 110C */ sub.s  $f8, $f0, $f8
/* 1110 */ ctc1   $a2, $31
/* 1114 */ nop
/* 1118 */ cvt.w.s $f8, $f8
/* 111C */ cfc1   $a2, $31
/* 1120 */ nop
/* 1124 */ andi   $a2, $a2, 0x78
/* 1128 */ bnez   $a2, .L1140
/* 112C */ nop
/* 1130 */ mfc1   $a2, $f8
/* 1134 */ lui    $at, 0x8000
/* 1138 */ b      .L1158
/* 113C */ or     $a2, $a2, $at
.L1140:
/* 1140 */ b      .L1158
/* 1144 */ addiu  $a2, $zero, -0x1
/* 1148 */ mfc1   $a2, $f8
.L114C:
/* 114C */ nop
/* 1150 */ bltz   $a2, .L1140
/* 1154 */ nop
.L1158:
/* 1158 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 115C */ sw     $zero, 0x10($sp)
/* 1160 */ sw     $zero, 0x14($sp)
/* 1164 */ lw     $t8, 0x0($t8)
/* 1168 */ sw     $zero, 0x18($sp)
/* 116C */ sw     $t0, 0x40($sp)
/* 1170 */ sw     $t1, 0x3C($sp)
/* 1174 */ lw     $t9, 0x0($t8)
/* 1178 */ ctc1   $t7, $31
/* 117C */ andi   $t6, $a2, 0xFF
/* 1180 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 1184 */ or     $a2, $t6, $zero
/* 1188 */ or     $a3, $zero, $zero
/* 118C */ jalr   $t9
/* 1190 */ nop
/* 1194 */ mtc1   $zero, $f12
/* 1198 */ lw     $gp, 0x30($sp)
/* 119C */ lw     $t0, 0x40($sp)
/* 11A0 */ b      .L12F0
/* 11A4 */ lw     $t1, 0x3C($sp)
/* 11A8 */ lwc1   $f4, 0x60($sp)
.L11AC:
/* 11AC */ c.lt.s $f4, $f12
/* 11B0 */ nop
/* 11B4 */ bc1fl  .L12F4
/* 11B8 */ lwc1   $f10, 0x60($sp)
/* 11BC */ lwc1   $f10, 0x300($t0)
/* 11C0 */ lui    $at, 0x42FE
/* 11C4 */ c.lt.s $f12, $f10
/* 11C8 */ nop
/* 11CC */ bc1fl  .L12F4
/* 11D0 */ lwc1   $f10, 0x60($sp)
/* 11D4 */ mtc1   $at, $f2
/* 11D8 */ lwc1   $f6, 0x27C($t1)
/* 11DC */ lui    $at, 0x41A0
/* 11E0 */ mtc1   $at, $f8
/* 11E4 */ mul.s  $f0, $f6, $f2
/* 11E8 */ addiu  $a2, $zero, 0x1
/* 11EC */ c.lt.s $f0, $f12
/* 11F0 */ nop
/* 11F4 */ bc1fl  .L1204
/* 11F8 */ c.lt.s $f2, $f0
/* 11FC */ neg.s  $f0, $f0
/* 1200 */ c.lt.s $f2, $f0
.L1204:
/* 1204 */ nop
/* 1208 */ bc1fl  .L1218
/* 120C */ c.lt.s $f8, $f0
/* 1210 */ mov.s  $f0, $f2
/* 1214 */ c.lt.s $f8, $f0
.L1218:
/* 1218 */ nop
/* 121C */ bc1fl  .L12F4
/* 1220 */ lwc1   $f10, 0x60($sp)
/* 1224 */ cfc1   $t2, $31
/* 1228 */ ctc1   $a2, $31
/* 122C */ lw     $a0, 0x70($sp)
/* 1230 */ addiu  $a1, $zero, 0xA74
/* 1234 */ cvt.w.s $f4, $f0
/* 1238 */ lui    $at, 0x4F00
/* 123C */ cfc1   $a2, $31
/* 1240 */ nop
/* 1244 */ andi   $a2, $a2, 0x78
/* 1248 */ beql   $a2, $zero, .L1298
/* 124C */ mfc1   $a2, $f4
/* 1250 */ mtc1   $at, $f4
/* 1254 */ addiu  $a2, $zero, 0x1
/* 1258 */ sub.s  $f4, $f0, $f4
/* 125C */ ctc1   $a2, $31
/* 1260 */ nop
/* 1264 */ cvt.w.s $f4, $f4
/* 1268 */ cfc1   $a2, $31
/* 126C */ nop
/* 1270 */ andi   $a2, $a2, 0x78
/* 1274 */ bnez   $a2, .L128C
/* 1278 */ nop
/* 127C */ mfc1   $a2, $f4
/* 1280 */ lui    $at, 0x8000
/* 1284 */ b      .L12A4
/* 1288 */ or     $a2, $a2, $at
.L128C:
/* 128C */ b      .L12A4
/* 1290 */ addiu  $a2, $zero, -0x1
/* 1294 */ mfc1   $a2, $f4
.L1298:
/* 1298 */ nop
/* 129C */ bltz   $a2, .L128C
/* 12A0 */ nop
.L12A4:
/* 12A4 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 12A8 */ sw     $zero, 0x10($sp)
/* 12AC */ sw     $zero, 0x14($sp)
/* 12B0 */ lw     $t4, 0x0($t4)
/* 12B4 */ sw     $zero, 0x18($sp)
/* 12B8 */ sw     $t0, 0x40($sp)
/* 12BC */ sw     $t1, 0x3C($sp)
/* 12C0 */ lw     $t5, 0x0($t4)
/* 12C4 */ ctc1   $t2, $31
/* 12C8 */ andi   $t3, $a2, 0xFF
/* 12CC */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 12D0 */ or     $a2, $t3, $zero
/* 12D4 */ or     $a3, $zero, $zero
/* 12D8 */ jalr   $t9
/* 12DC */ nop
/* 12E0 */ mtc1   $zero, $f12
/* 12E4 */ lw     $gp, 0x30($sp)
/* 12E8 */ lw     $t0, 0x40($sp)
/* 12EC */ lw     $t1, 0x3C($sp)
.L12F0:
/* 12F0 */ lwc1   $f10, 0x60($sp)
.L12F4:
/* 12F4 */ lui    $at, 0x41C8
/* 12F8 */ mtc1   $at, $f14
/* 12FC */ swc1   $f10, 0x300($t0)
/* 1300 */ lwc1   $f6, 0x60($sp)
/* 1304 */ c.lt.s $f14, $f6
/* 1308 */ nop
/* 130C */ bc1fl  .L131C
/* 1310 */ lwc1   $f8, 0x60($sp)
/* 1314 */ swc1   $f14, 0x60($sp)
/* 1318 */ lwc1   $f8, 0x60($sp)
.L131C:
/* 131C */ c.lt.s $f8, $f12
/* 1320 */ nop
/* 1324 */ bc1f   .L1330
/* 1328 */ nop
/* 132C */ swc1   $f12, 0x60($sp)
.L1330:
/* 1330 */ lw     $at, GOT_ro($gp)
/* 1334 */ lwc1   $f4, 0x60($sp)
/* 1338 */ lw     $v1, GOT_D_8008C950($gp)
/* 133C */ lwc1   $f20, %lo(ro_34)($at)
/* 1340 */ lui    $at, 0x4170
/* 1344 */ mtc1   $at, $f10
/* 1348 */ lw     $at, GOT_ro($gp)
/* 134C */ lw     $a0, GOT_ro($gp)
/* 1350 */ div.s  $f6, $f4, $f10
/* 1354 */ lwc1   $f8, %lo(ro_38)($at)
/* 1358 */ lw     $at, GOT_D_8008C958($gp)
/* 135C */ addiu  $a2, $sp, 0x60
/* 1360 */ addiu  $a0, $a0, %lo(ro_10)
/* 1364 */ lwc1   $f10, 0x0($at)
/* 1368 */ lw     $at, GOT_D_8008C958($gp)
/* 136C */ mul.s  $f4, $f6, $f8
/* 1370 */ lwc1   $f8, 0x27C($t1)
/* 1374 */ mul.s  $f6, $f4, $f10
/* 1378 */ add.s  $f4, $f8, $f6
/* 137C */ swc1   $f4, 0x27C($t1)
/* 1380 */ lwc1   $f8, 0x0($at)
/* 1384 */ lwc1   $f10, 0x27C($t1)
/* 1388 */ mul.s  $f6, $f20, $f8
/* 138C */ sub.s  $f4, $f10, $f6
/* 1390 */ swc1   $f4, 0x27C($t1)
/* 1394 */ lw     $t9, GOT_diPrintf($gp)
/* 1398 */ lbu    $v1, 0x0($v1)
/* 139C */ sw     $t1, 0x3C($sp)
/* 13A0 */ sw     $t0, 0x40($sp)
/* 13A4 */ lw     $a1, 0x78($sp)
/* 13A8 */ jalr   $t9
/* 13AC */ sw     $v1, 0x50($sp)
/* 13B0 */ mtc1   $zero, $f12
/* 13B4 */ lwc1   $f8, 0x60($sp)
/* 13B8 */ lui    $at, 0x41C8
/* 13BC */ mtc1   $at, $f14
/* 13C0 */ c.lt.s $f12, $f8
/* 13C4 */ lw     $gp, 0x30($sp)
/* 13C8 */ lw     $v1, 0x50($sp)
/* 13CC */ lw     $t0, 0x40($sp)
/* 13D0 */ bc1f   .L1588
/* 13D4 */ lw     $t1, 0x3C($sp)
/* 13D8 */ lwc1   $f10, 0x27C($t1)
/* 13DC */ lwc1   $f4, 0x60($sp)
/* 13E0 */ c.lt.s $f10, $f12
/* 13E4 */ nop
/* 13E8 */ bc1fl  .L14C0
/* 13EC */ div.s  $f2, $f4, $f14
/* 13F0 */ div.s  $f2, $f8, $f14
/* 13F4 */ lui    $at, 0x3F80
/* 13F8 */ mtc1   $at, $f12
/* 13FC */ nop
/* 1400 */ c.lt.s $f12, $f2
/* 1404 */ add.s  $f18, $f12, $f2
/* 1408 */ bc1f   .L1414
/* 140C */ nop
/* 1410 */ mov.s  $f2, $f12
.L1414:
/* 1414 */ lw     $at, GOT_ro($gp)
/* 1418 */ sub.s  $f2, $f12, $f2
/* 141C */ or     $v0, $v1, $zero
/* 1420 */ lwc1   $f6, %lo(ro_3C)($at)
/* 1424 */ lw     $at, GOT_ro($gp)
/* 1428 */ mul.s  $f4, $f6, $f2
/* 142C */ lwc1   $f10, %lo(ro_40)($at)
/* 1430 */ add.s  $f14, $f4, $f10
/* 1434 */ beqz   $v1, .L15EC
/* 1438 */ addiu  $v1, $v1, -0x1
/* 143C */ lw     $at, GOT_ro($gp)
/* 1440 */ mtc1   $zero, $f16
/* 1444 */ lwc1   $f12, %lo(ro_44)($at)
.L1448:
/* 1448 */ lwc1   $f0, 0x27C($t1)
/* 144C */ c.lt.s $f16, $f0
/* 1450 */ nop
/* 1454 */ bc1fl  .L1468
/* 1458 */ neg.s  $f2, $f0
/* 145C */ b      .L1468
/* 1460 */ mov.s  $f2, $f0
/* 1464 */ neg.s  $f2, $f0
.L1468:
/* 1468 */ mul.s  $f8, $f0, $f2
/* 146C */ or     $v0, $v1, $zero
/* 1470 */ mul.s  $f6, $f8, $f20
/* 1474 */ nop
/* 1478 */ mul.s  $f4, $f6, $f18
/* 147C */ sub.s  $f10, $f0, $f4
/* 1480 */ swc1   $f10, 0x27C($t1)
/* 1484 */ lwc1   $f8, 0x290($t0)
/* 1488 */ lwc1   $f4, 0x298($t0)
/* 148C */ mul.s  $f6, $f8, $f14
/* 1490 */ nop
/* 1494 */ mul.s  $f10, $f4, $f14
/* 1498 */ swc1   $f6, 0x290($t0)
/* 149C */ swc1   $f10, 0x298($t0)
/* 14A0 */ lwc1   $f8, 0x2FC($s0)
/* 14A4 */ mul.s  $f6, $f8, $f12
/* 14A8 */ swc1   $f6, 0x2FC($s0)
/* 14AC */ bnez   $v1, .L1448
/* 14B0 */ addiu  $v1, $v1, -0x1
/* 14B4 */ b      .L15F0
/* 14B8 */ lw     $ra, 0x34($sp)
/* 14BC */ div.s  $f2, $f4, $f14
.L14C0:
/* 14C0 */ lui    $at, 0x3F80
/* 14C4 */ mtc1   $at, $f12
/* 14C8 */ nop
/* 14CC */ c.lt.s $f12, $f2
/* 14D0 */ add.s  $f18, $f12, $f2
/* 14D4 */ bc1f   .L14E0
/* 14D8 */ nop
/* 14DC */ mov.s  $f2, $f12
.L14E0:
/* 14E0 */ lw     $at, GOT_ro($gp)
/* 14E4 */ sub.s  $f2, $f12, $f2
/* 14E8 */ or     $v0, $v1, $zero
/* 14EC */ lwc1   $f10, %lo(ro_48)($at)
/* 14F0 */ lw     $at, GOT_ro($gp)
/* 14F4 */ mul.s  $f8, $f10, $f2
/* 14F8 */ lwc1   $f6, %lo(ro_4C)($at)
/* 14FC */ add.s  $f14, $f8, $f6
/* 1500 */ beqz   $v1, .L15EC
/* 1504 */ addiu  $v1, $v1, -0x1
/* 1508 */ lw     $at, GOT_ro($gp)
/* 150C */ mtc1   $zero, $f16
/* 1510 */ lwc1   $f12, %lo(ro_50)($at)
.L1514:
/* 1514 */ lwc1   $f0, 0x27C($t1)
/* 1518 */ c.lt.s $f16, $f0
/* 151C */ nop
/* 1520 */ bc1fl  .L1534
/* 1524 */ neg.s  $f2, $f0
/* 1528 */ b      .L1534
/* 152C */ mov.s  $f2, $f0
/* 1530 */ neg.s  $f2, $f0
.L1534:
/* 1534 */ mul.s  $f4, $f0, $f2
/* 1538 */ or     $v0, $v1, $zero
/* 153C */ mul.s  $f10, $f4, $f20
/* 1540 */ nop
/* 1544 */ mul.s  $f8, $f10, $f18
/* 1548 */ sub.s  $f6, $f0, $f8
/* 154C */ swc1   $f6, 0x27C($t1)
/* 1550 */ lwc1   $f4, 0x290($t0)
/* 1554 */ lwc1   $f8, 0x298($t0)
/* 1558 */ mul.s  $f10, $f4, $f14
/* 155C */ nop
/* 1560 */ mul.s  $f6, $f8, $f14
/* 1564 */ swc1   $f10, 0x290($t0)
/* 1568 */ swc1   $f6, 0x298($t0)
/* 156C */ lwc1   $f4, 0x2FC($s0)
/* 1570 */ mul.s  $f10, $f4, $f12
/* 1574 */ swc1   $f10, 0x2FC($s0)
/* 1578 */ bnez   $v1, .L1514
/* 157C */ addiu  $v1, $v1, -0x1
/* 1580 */ b      .L15F0
/* 1584 */ lw     $ra, 0x34($sp)
.L1588:
/* 1588 */ or     $v0, $v1, $zero
/* 158C */ beqz   $v1, .L15EC
/* 1590 */ addiu  $v1, $v1, -0x1
/* 1594 */ lw     $at, GOT_ro($gp)
/* 1598 */ lwc1   $f12, %lo(ro_54)($at)
/* 159C */ lw     $at, GOT_ro($gp)
/* 15A0 */ lwc1   $f2, %lo(ro_58)($at)
/* 15A4 */ lw     $at, GOT_ro($gp)
/* 15A8 */ lwc1   $f0, %lo(ro_5C)($at)
.L15AC:
/* 15AC */ lwc1   $f8, 0x27C($t1)
/* 15B0 */ or     $v0, $v1, $zero
/* 15B4 */ mul.s  $f6, $f8, $f0
/* 15B8 */ swc1   $f6, 0x27C($t1)
/* 15BC */ lwc1   $f4, 0x290($t0)
/* 15C0 */ lwc1   $f8, 0x298($t0)
/* 15C4 */ mul.s  $f10, $f4, $f2
/* 15C8 */ nop
/* 15CC */ mul.s  $f6, $f8, $f12
/* 15D0 */ swc1   $f10, 0x290($t0)
/* 15D4 */ swc1   $f6, 0x298($t0)
/* 15D8 */ lwc1   $f4, 0x2FC($s0)
/* 15DC */ mul.s  $f10, $f4, $f12
/* 15E0 */ swc1   $f10, 0x2FC($s0)
/* 15E4 */ bnez   $v1, .L15AC
/* 15E8 */ addiu  $v1, $v1, -0x1
.L15EC:
/* 15EC */ lw     $ra, 0x34($sp)
.L15F0:
/* 15F0 */ ldc1   $f20, 0x20($sp)
/* 15F4 */ lw     $s0, 0x2C($sp)
/* 15F8 */ jr     $ra
/* 15FC */ addiu  $sp, $sp, 0x70

# A twice within 15 ticks with the stick aside starts a roll, A alone pushes
glabel BWLog_readPad
/* 1600 */ lui    $gp, 0x0
/* 1604 */ ori    $gp, $gp, 0x0
/* 1608 */ nop
/* 160C */ addiu  $sp, $sp, -0x20
/* 1610 */ sw     $s0, 0x14($sp)
/* 1614 */ or     $s0, $a1, $zero
/* 1618 */ sw     $ra, 0x1C($sp)
/* 161C */ sw     $gp, 0x18($sp)
/* 1620 */ sw     $a0, 0x20($sp)
/* 1624 */ lw     $t9, GOT_joyGetPressed($gp)
/* 1628 */ or     $a0, $zero, $zero
/* 162C */ jalr   $t9
/* 1630 */ nop
/* 1634 */ lw     $gp, 0x18($sp)
/* 1638 */ sh     $v0, 0x320($s0)
/* 163C */ or     $a0, $zero, $zero
/* 1640 */ lw     $t9, GOT_joyClampStickX($gp)
/* 1644 */ jalr   $t9
/* 1648 */ nop
/* 164C */ lw     $gp, 0x18($sp)
/* 1650 */ sh     $v0, 0x322($s0)
/* 1654 */ or     $a0, $zero, $zero
/* 1658 */ lw     $t9, GOT_joyClampStickY($gp)
/* 165C */ jalr   $t9
/* 1660 */ nop
/* 1664 */ lw     $gp, 0x18($sp)
/* 1668 */ sh     $v0, 0x324($s0)
/* 166C */ lwc1   $f4, 0x2F8($s0)
/* 1670 */ lw     $at, GOT_D_8008C958($gp)
/* 1674 */ mtc1   $zero, $f0
/* 1678 */ lwc1   $f6, 0x0($at)
/* 167C */ sub.s  $f8, $f4, $f6
/* 1680 */ swc1   $f8, 0x2F8($s0)
/* 1684 */ lwc1   $f10, 0x2F8($s0)
/* 1688 */ c.le.s $f10, $f0
/* 168C */ nop
/* 1690 */ bc1fl  .L16A4
/* 1694 */ lhu    $t6, 0x320($s0)
/* 1698 */ sb     $zero, 0x32C($s0)
/* 169C */ swc1   $f0, 0x2F8($s0)
/* 16A0 */ lhu    $t6, 0x320($s0)
.L16A4:
/* 16A4 */ or     $v0, $zero, $zero
/* 16A8 */ andi   $t7, $t6, 0x8000
/* 16AC */ beqz   $t7, .L16E4
/* 16B0 */ nop
/* 16B4 */ lbu    $t8, 0x32C($s0)
/* 16B8 */ lui    $at, 0x4170
/* 16BC */ beql   $t8, $zero, .L16D8
/* 16C0 */ mtc1   $at, $f16
/* 16C4 */ addiu  $v0, $zero, 0x1
/* 16C8 */ sb     $zero, 0x32C($s0)
/* 16CC */ b      .L16E4
/* 16D0 */ swc1   $f0, 0x2F8($s0)
/* 16D4 */ mtc1   $at, $f16
.L16D8:
/* 16D8 */ addiu  $t9, $zero, 0x1
/* 16DC */ sb     $t9, 0x32C($s0)
/* 16E0 */ swc1   $f16, 0x2F8($s0)
.L16E4:
/* 16E4 */ beql   $v0, $zero, .L175C
/* 16E8 */ lhu    $t2, 0x320($s0)
/* 16EC */ lh     $v0, 0x322($s0)
/* 16F0 */ slti   $at, $v0, 0x15
/* 16F4 */ bnel   $at, $zero, .L1728
/* 16F8 */ slti   $at, $v0, -0x14
/* 16FC */ lw     $t9, GOT_text($gp)
/* 1700 */ lw     $a0, 0x20($sp)
/* 1704 */ or     $a1, $s0, $zero
/* 1708 */ addiu  $t9, $t9, %lo(BWLog_startRoll)
/* 170C */ jalr   $t9
/* 1710 */ or     $a2, $zero, $zero
/* 1714 */ lw     $gp, 0x18($sp)
/* 1718 */ addiu  $t0, $zero, 0x2
/* 171C */ b      .L1778
/* 1720 */ sb     $t0, 0x32A($s0)
/* 1724 */ slti   $at, $v0, -0x14
.L1728:
/* 1728 */ beql   $at, $zero, .L177C
/* 172C */ lw     $ra, 0x1C($sp)
/* 1730 */ lw     $t9, GOT_text($gp)
/* 1734 */ lw     $a0, 0x20($sp)
/* 1738 */ or     $a1, $s0, $zero
/* 173C */ addiu  $t9, $t9, %lo(BWLog_startRoll)
/* 1740 */ jalr   $t9
/* 1744 */ addiu  $a2, $zero, 0x1
/* 1748 */ lw     $gp, 0x18($sp)
/* 174C */ addiu  $t1, $zero, 0x1
/* 1750 */ b      .L1778
/* 1754 */ sb     $t1, 0x32A($s0)
/* 1758 */ lhu    $t2, 0x320($s0)
.L175C:
/* 175C */ lui    $at, 0x41F0
/* 1760 */ andi   $t3, $t2, 0x8000
/* 1764 */ beql   $t3, $zero, .L177C
/* 1768 */ lw     $ra, 0x1C($sp)
/* 176C */ mtc1   $at, $f18
/* 1770 */ nop
/* 1774 */ swc1   $f18, 0x2B8($s0)
.L1778:
/* 1778 */ lw     $ra, 0x1C($sp)
.L177C:
/* 177C */ lw     $s0, 0x14($sp)
/* 1780 */ addiu  $sp, $sp, 0x20
/* 1784 */ jr     $ra
/* 1788 */ nop

# sets speed and curve for a full turn to the left or right
glabel BWLog_startRoll
/* 178C */ lui    $gp, 0x0
/* 1790 */ ori    $gp, $gp, 0x0
/* 1794 */ nop
/* 1798 */ sw     $a0, 0x0($sp)
/* 179C */ beqz   $a2, .L17F0
/* 17A0 */ lui    $at, 0x4020
/* 17A4 */ lui    $at, 0xC020
/* 17A8 */ mtc1   $at, $f0
/* 17AC */ lw     $at, GOT_ro($gp)
/* 17B0 */ addiu  $t6, $zero, 0x2
/* 17B4 */ lwc1   $f4, %lo(ro_60)($at)
/* 17B8 */ lui    $at, 0x43FA
/* 17BC */ mtc1   $at, $f6
/* 17C0 */ lui    $at, 0x44FA
/* 17C4 */ mtc1   $at, $f8
/* 17C8 */ lui    $at, 0x457A
/* 17CC */ mtc1   $at, $f10
/* 17D0 */ sb     $t6, 0x32B($a1)
/* 17D4 */ swc1   $f0, 0x298($a1)
/* 17D8 */ swc1   $f0, 0x29C($a1)
/* 17DC */ swc1   $f4, 0x2A0($a1)
/* 17E0 */ swc1   $f6, 0x2A4($a1)
/* 17E4 */ swc1   $f8, 0x2A8($a1)
/* 17E8 */ b      .L1834
/* 17EC */ swc1   $f10, 0x2AC($a1)
.L17F0:
/* 17F0 */ mtc1   $at, $f0
/* 17F4 */ lw     $at, GOT_ro($gp)
/* 17F8 */ addiu  $t7, $zero, 0x3
/* 17FC */ lwc1   $f16, %lo(ro_64)($at)
/* 1800 */ lui    $at, 0xC3FA
/* 1804 */ mtc1   $at, $f18
/* 1808 */ lui    $at, 0xC4FA
/* 180C */ mtc1   $at, $f4
/* 1810 */ lui    $at, 0xC57A
/* 1814 */ mtc1   $at, $f6
/* 1818 */ sb     $t7, 0x32B($a1)
/* 181C */ swc1   $f0, 0x298($a1)
/* 1820 */ swc1   $f0, 0x29C($a1)
/* 1824 */ swc1   $f16, 0x2A0($a1)
/* 1828 */ swc1   $f18, 0x2A4($a1)
/* 182C */ swc1   $f4, 0x2A8($a1)
/* 1830 */ swc1   $f6, 0x2AC($a1)
.L1834:
/* 1834 */ mtc1   $zero, $f0
/* 1838 */ lwc1   $f8, 0x2A0($a1)
/* 183C */ sw     $zero, 0x318($a1)
/* 1840 */ swc1   $f0, 0x2BC($a1)
/* 1844 */ swc1   $f8, 0x2B0($a1)
/* 1848 */ swc1   $f0, 0x2C8($a1)
/* 184C */ swc1   $f0, 0x2CC($a1)
/* 1850 */ jr     $ra
/* 1854 */ nop

# turns the log about its long axis by a Hermite curve until a full turn is done
glabel BWLog_updateRoll
/* 1858 */ lui    $gp, 0x0
/* 185C */ ori    $gp, $gp, 0x0
/* 1860 */ nop
/* 1864 */ addiu  $sp, $sp, -0x20
/* 1868 */ mtc1   $zero, $f12
/* 186C */ sw     $ra, 0x1C($sp)
/* 1870 */ sw     $gp, 0x18($sp)
/* 1874 */ sw     $a0, 0x20($sp)
/* 1878 */ or     $a3, $a1, $zero
/* 187C */ lui    $at, 0x42C8
/* 1880 */ mtc1   $at, $f4
/* 1884 */ lwc1   $f0, 0x2BC($a3)
/* 1888 */ lw     $at, GOT_D_8008C958($gp)
/* 188C */ addiu  $a0, $a3, 0x2A0
/* 1890 */ div.s  $f6, $f0, $f4
/* 1894 */ swc1   $f6, 0x2C8($a3)
/* 1898 */ lwc1   $f2, 0x2C8($a3)
/* 189C */ lwc1   $f8, 0x0($at)
/* 18A0 */ lui    $at, 0x3F80
/* 18A4 */ c.lt.s $f2, $f12
/* 18A8 */ add.s  $f10, $f0, $f8
/* 18AC */ bc1f   .L18C0
/* 18B0 */ swc1   $f10, 0x2BC($a3)
/* 18B4 */ swc1   $f12, 0x2C8($a3)
/* 18B8 */ b      .L18E8
/* 18BC */ lwc1   $f2, 0x2C8($a3)
.L18C0:
/* 18C0 */ mtc1   $at, $f16
/* 18C4 */ lui    $at, 0x3F80
/* 18C8 */ c.lt.s $f16, $f2
/* 18CC */ nop
/* 18D0 */ bc1f   .L18E8
/* 18D4 */ nop
/* 18D8 */ mtc1   $at, $f18
/* 18DC */ sb     $zero, 0x32A($a3)
/* 18E0 */ swc1   $f18, 0x2C8($a3)
/* 18E4 */ lwc1   $f2, 0x2C8($a3)
.L18E8:
/* 18E8 */ lw     $t9, GOT_curveEvalHermite($gp)
/* 18EC */ mfc1   $a1, $f2
/* 18F0 */ or     $a2, $zero, $zero
/* 18F4 */ jalr   $t9
/* 18F8 */ sw     $a3, 0x24($sp)
/* 18FC */ lw     $gp, 0x18($sp)
/* 1900 */ lw     $a3, 0x24($sp)
/* 1904 */ mtc1   $zero, $f12
/* 1908 */ lw     $v0, GOT_D_8008C950($gp)
/* 190C */ swc1   $f0, 0x2B0($a3)
/* 1910 */ lbu    $v0, 0x0($v0)
/* 1914 */ or     $v1, $v0, $zero
/* 1918 */ beqz   $v0, .L1950
/* 191C */ addiu  $v0, $v0, -0x1
/* 1920 */ lw     $at, GOT_ro($gp)
/* 1924 */ lwc1   $f0, %lo(ro_68)($at)
.L1928:
/* 1928 */ lwc1   $f4, 0x298($a3)
/* 192C */ lwc1   $f8, 0x29C($a3)
/* 1930 */ or     $v1, $v0, $zero
/* 1934 */ mul.s  $f6, $f4, $f0
/* 1938 */ nop
/* 193C */ mul.s  $f10, $f8, $f0
/* 1940 */ swc1   $f6, 0x298($a3)
/* 1944 */ swc1   $f10, 0x29C($a3)
/* 1948 */ bnez   $v0, .L1928
/* 194C */ addiu  $v0, $v0, -0x1
.L1950:
/* 1950 */ lw     $at, GOT_D_8008C958($gp)
/* 1954 */ lw     $t6, 0x318($a3)
/* 1958 */ lwc1   $f18, 0x2B0($a3)
/* 195C */ lwc1   $f16, 0x0($at)
/* 1960 */ mtc1   $t6, $f6
/* 1964 */ lw     $at, GOT_ro($gp)
/* 1968 */ mul.s  $f4, $f16, $f18
/* 196C */ cvt.s.w $f8, $f6
/* 1970 */ add.s  $f10, $f8, $f4
/* 1974 */ trunc.w.s $f16, $f10
/* 1978 */ mfc1   $t9, $f16
/* 197C */ nop
/* 1980 */ mtc1   $t9, $f18
/* 1984 */ sw     $t9, 0x318($a3)
/* 1988 */ lwc1   $f8, %lo(ro_6C)($at)
/* 198C */ cvt.s.w $f6, $f18
/* 1990 */ lui    $at, 0x3F80
/* 1994 */ div.s  $f0, $f6, $f8
/* 1998 */ c.lt.s $f0, $f12
/* 199C */ swc1   $f0, 0x2CC($a3)
/* 19A0 */ mtc1   $at, $f0
/* 19A4 */ bc1fl  .L19BC
/* 19A8 */ lwc1   $f16, 0x2CC($a3)
/* 19AC */ lwc1   $f4, 0x2CC($a3)
/* 19B0 */ neg.s  $f10, $f4
/* 19B4 */ swc1   $f10, 0x2CC($a3)
/* 19B8 */ lwc1   $f16, 0x2CC($a3)
.L19BC:
/* 19BC */ c.lt.s $f0, $f16
/* 19C0 */ nop
/* 19C4 */ bc1fl  .L19D4
/* 19C8 */ lw     $v0, 0x318($a3)
/* 19CC */ swc1   $f0, 0x2CC($a3)
/* 19D0 */ lw     $v0, 0x318($a3)
.L19D4:
/* 19D4 */ lui    $at, 0x1
/* 19D8 */ slt    $at, $v0, $at
/* 19DC */ beqz   $at, .L19F4
/* 19E0 */ lui    $at, 0xFFFF
/* 19E4 */ ori    $at, $at, 0x1
/* 19E8 */ slt    $at, $v0, $at
/* 19EC */ beqz   $at, .L19F8
/* 19F0 */ nop
.L19F4:
/* 19F4 */ sb     $zero, 0x32A($a3)
.L19F8:
/* 19F8 */ lw     $at, GOT_ro($gp)
/* 19FC */ lwc1   $f6, 0x2C8($a3)
/* 1A00 */ lwc1   $f18, %lo(ro_70)($at)
/* 1A04 */ lui    $at, 0xC000
/* 1A08 */ c.lt.s $f18, $f6
/* 1A0C */ nop
/* 1A10 */ bc1fl  .L1A2C
/* 1A14 */ mtc1   $at, $f4
/* 1A18 */ lui    $at, 0x4170
/* 1A1C */ mtc1   $at, $f8
/* 1A20 */ b      .L1A34
/* 1A24 */ swc1   $f8, 0x2B4($a3)
/* 1A28 */ mtc1   $at, $f4
.L1A2C:
/* 1A2C */ nop
/* 1A30 */ swc1   $f4, 0x2B4($a3)
.L1A34:
/* 1A34 */ lw     $t0, 0x318($a3)
/* 1A38 */ lw     $t1, 0x20($sp)
/* 1A3C */ sh     $t0, 0x4($t1)
/* 1A40 */ lw     $ra, 0x1C($sp)
/* 1A44 */ jr     $ra
/* 1A48 */ addiu  $sp, $sp, 0x20

# called for moves 3 and 4, does nothing
glabel BWLog_emptyMove
/* 1A4C */ sw     $a0, 0x0($sp)
/* 1A50 */ sw     $a1, 0x4($sp)
/* 1A54 */ jr     $ra
/* 1A58 */ nop

# normal ride: leans, turns with the stick, A pushes forward for 30 ticks
glabel BWLog_updateSteering
/* 1A5C */ lui    $gp, 0x0
/* 1A60 */ ori    $gp, $gp, 0x0
/* 1A64 */ nop
/* 1A68 */ lw     $a2, GOT_D_8008C958($gp)
/* 1A6C */ lui    $at, 0x4170
/* 1A70 */ mtc1   $at, $f4
/* 1A74 */ lwc1   $f6, 0x2C0($a1)
/* 1A78 */ lwc1   $f16, 0x2B0($a1)
/* 1A7C */ swc1   $f4, 0x2B4($a1)
/* 1A80 */ lwc1   $f8, 0x0($a2)
/* 1A84 */ lw     $v0, GOT_D_8008C950($gp)
/* 1A88 */ addiu  $t2, $zero, 0x1
/* 1A8C */ mul.s  $f10, $f6, $f8
/* 1A90 */ add.s  $f18, $f16, $f10
/* 1A94 */ swc1   $f18, 0x2B0($a1)
/* 1A98 */ lbu    $v0, 0x0($v0)
/* 1A9C */ or     $v1, $v0, $zero
/* 1AA0 */ beqz   $v0, .L1AC8
/* 1AA4 */ addiu  $v0, $v0, -0x1
/* 1AA8 */ lw     $at, GOT_ro($gp)
/* 1AAC */ lwc1   $f0, %lo(ro_74)($at)
.L1AB0:
/* 1AB0 */ lwc1   $f4, 0x2B0($a1)
/* 1AB4 */ or     $v1, $v0, $zero
/* 1AB8 */ mul.s  $f6, $f4, $f0
/* 1ABC */ swc1   $f6, 0x2B0($a1)
/* 1AC0 */ bnez   $v0, .L1AB0
/* 1AC4 */ addiu  $v0, $v0, -0x1
.L1AC8:
/* 1AC8 */ lwc1   $f8, 0x2B0($a1)
/* 1ACC */ lwc1   $f16, 0x0($a2)
/* 1AD0 */ lh     $t8, 0x4($a0)
/* 1AD4 */ mtc1   $zero, $f2
/* 1AD8 */ mul.s  $f10, $f8, $f16
/* 1ADC */ trunc.w.s $f18, $f10
/* 1AE0 */ mfc1   $t7, $f18
/* 1AE4 */ nop
/* 1AE8 */ addu   $t9, $t8, $t7
/* 1AEC */ sh     $t9, 0x4($a0)
/* 1AF0 */ lwc1   $f4, 0x2B8($a1)
/* 1AF4 */ lwc1   $f6, 0x0($a2)
/* 1AF8 */ sub.s  $f8, $f4, $f6
/* 1AFC */ swc1   $f8, 0x2B8($a1)
/* 1B00 */ lwc1   $f0, 0x2B8($a1)
/* 1B04 */ c.lt.s $f0, $f2
/* 1B08 */ nop
/* 1B0C */ bc1fl  .L1B20
/* 1B10 */ lh     $t0, 0x4($a0)
/* 1B14 */ swc1   $f2, 0x2B8($a1)
/* 1B18 */ lwc1   $f0, 0x2B8($a1)
/* 1B1C */ lh     $t0, 0x4($a0)
.L1B20:
/* 1B20 */ lui    $at, 0x42C8
/* 1B24 */ mtc1   $at, $f18
/* 1B28 */ negu   $t1, $t0
/* 1B2C */ mtc1   $t1, $f16
/* 1B30 */ c.lt.s $f2, $f0
/* 1B34 */ lui    $at, 0x4158
/* 1B38 */ cvt.s.w $f10, $f16
/* 1B3C */ div.s  $f4, $f10, $f18
/* 1B40 */ bc1f   .L1B78
/* 1B44 */ swc1   $f4, 0x2C0($a1)
/* 1B48 */ mtc1   $at, $f6
/* 1B4C */ lui    $at, 0x40A0
/* 1B50 */ mtc1   $at, $f16
/* 1B54 */ lwc1   $f8, 0x2C0($a1)
/* 1B58 */ lui    $at, 0x4000
/* 1B5C */ mtc1   $at, $f18
/* 1B60 */ sub.s  $f10, $f8, $f16
/* 1B64 */ sb     $t2, 0x32B($a1)
/* 1B68 */ swc1   $f6, 0x2B4($a1)
/* 1B6C */ swc1   $f18, 0x2FC($a1)
/* 1B70 */ b      .L1B7C
/* 1B74 */ swc1   $f10, 0x2C0($a1)
.L1B78:
/* 1B78 */ sb     $zero, 0x32B($a1)
.L1B7C:
/* 1B7C */ lh     $t3, 0x322($a1)
/* 1B80 */ lw     $at, GOT_ro($gp)
/* 1B84 */ lwc1   $f6, 0x2C0($a1)
/* 1B88 */ mtc1   $t3, $f4
/* 1B8C */ lwc1   $f14, %lo(ro_78)($at)
/* 1B90 */ lui    $at, 0x3F00
/* 1B94 */ cvt.s.w $f0, $f4
/* 1B98 */ mtc1   $at, $f8
/* 1B9C */ lwc1   $f18, 0x290($a1)
/* 1BA0 */ lw     $at, GOT_ro($gp)
/* 1BA4 */ lwc1   $f2, 0x298($a1)
/* 1BA8 */ lwc1   $f12, 0x29C($a1)
/* 1BAC */ mul.s  $f16, $f0, $f8
/* 1BB0 */ sub.s  $f10, $f6, $f16
/* 1BB4 */ mul.s  $f4, $f18, $f0
/* 1BB8 */ swc1   $f10, 0x2C0($a1)
/* 1BBC */ lwc1   $f8, %lo(ro_7C)($at)
/* 1BC0 */ lwc1   $f10, 0x0($a2)
/* 1BC4 */ lw     $at, GOT_ro($gp)
/* 1BC8 */ mul.s  $f6, $f4, $f8
/* 1BCC */ sub.s  $f16, $f6, $f2
/* 1BD0 */ lwc1   $f6, 0x294($a1)
/* 1BD4 */ mul.s  $f18, $f16, $f10
/* 1BD8 */ neg.s  $f16, $f6
/* 1BDC */ mul.s  $f4, $f18, $f14
/* 1BE0 */ add.s  $f8, $f2, $f4
/* 1BE4 */ mul.s  $f10, $f16, $f0
/* 1BE8 */ swc1   $f8, 0x298($a1)
/* 1BEC */ lwc1   $f18, %lo(ro_80)($at)
/* 1BF0 */ lwc1   $f6, 0x0($a2)
/* 1BF4 */ mul.s  $f4, $f10, $f18
/* 1BF8 */ sub.s  $f8, $f4, $f12
/* 1BFC */ mul.s  $f16, $f8, $f6
/* 1C00 */ nop
/* 1C04 */ mul.s  $f10, $f16, $f14
/* 1C08 */ add.s  $f18, $f12, $f10
/* 1C0C */ swc1   $f18, 0x29C($a1)
/* 1C10 */ jr     $ra
/* 1C14 */ nop

# averages the water current objects (group 0x16) near both ends of the log
glabel BWLog_sampleCurrents
/* 1C18 */ lui    $gp, 0x0
/* 1C1C */ ori    $gp, $gp, 0x0
/* 1C20 */ nop
/* 1C24 */ addiu  $sp, $sp, -0x130
/* 1C28 */ sw     $s6, 0x6C($sp)
/* 1C2C */ or     $s6, $a1, $zero
/* 1C30 */ sw     $ra, 0x7C($sp)
/* 1C34 */ sw     $fp, 0x78($sp)
/* 1C38 */ sw     $gp, 0x74($sp)
/* 1C3C */ sw     $s7, 0x70($sp)
/* 1C40 */ sw     $s5, 0x68($sp)
/* 1C44 */ sw     $s4, 0x64($sp)
/* 1C48 */ sw     $s3, 0x60($sp)
/* 1C4C */ sw     $s2, 0x5C($sp)
/* 1C50 */ sw     $s1, 0x58($sp)
/* 1C54 */ sw     $s0, 0x54($sp)
/* 1C58 */ sdc1   $f30, 0x48($sp)
/* 1C5C */ sdc1   $f28, 0x40($sp)
/* 1C60 */ sdc1   $f26, 0x38($sp)
/* 1C64 */ sdc1   $f24, 0x30($sp)
/* 1C68 */ sdc1   $f22, 0x28($sp)
/* 1C6C */ sdc1   $f20, 0x20($sp)
/* 1C70 */ sw     $a0, 0x130($sp)
/* 1C74 */ mtc1   $zero, $f30
/* 1C78 */ or     $s0, $s6, $zero
/* 1C7C */ addiu  $v0, $sp, 0x120
/* 1C80 */ addiu  $v1, $sp, 0x128
.L1C84:
/* 1C84 */ addiu  $v0, $v0, 0x4
/* 1C88 */ sltu   $at, $v0, $v1
/* 1C8C */ swc1   $f30, 0x2D0($s0)
/* 1C90 */ swc1   $f30, 0x2E0($s0)
/* 1C94 */ addiu  $s0, $s0, 0x4
/* 1C98 */ bnez   $at, .L1C84
/* 1C9C */ sw     $zero, -0x4($v0)
/* 1CA0 */ lw     $t9, GOT_objGetGroup($gp)
/* 1CA4 */ addiu  $a0, $zero, 0x16
/* 1CA8 */ addiu  $a1, $sp, 0x11C
/* 1CAC */ jalr   $t9
/* 1CB0 */ nop
/* 1CB4 */ lw     $t6, 0x11C($sp)
/* 1CB8 */ lw     $gp, 0x74($sp)
/* 1CBC */ or     $s7, $zero, $zero
/* 1CC0 */ blez   $t6, .L1E34
/* 1CC4 */ or     $fp, $v0, $zero
/* 1CC8 */ lui    $at, 0x4120
/* 1CCC */ mtc1   $at, $f28
/* 1CD0 */ lui    $at, 0x3FC0
/* 1CD4 */ mtc1   $at, $f26
/* 1CD8 */ lui    $at, 0xC348
/* 1CDC */ mtc1   $at, $f24
/* 1CE0 */ lui    $at, 0x4348
/* 1CE4 */ mtc1   $at, $f22
/* 1CE8 */ addiu  $s5, $zero, 0x2
/* 1CEC */ lw     $s1, 0x0($fp)
.L1CF0:
/* 1CF0 */ or     $s4, $zero, $zero
/* 1CF4 */ or     $s2, $s6, $zero
.L1CF8:
/* 1CF8 */ lwc1   $f4, 0x10($s1)
/* 1CFC */ lwc1   $f6, 0x264($s2)
/* 1D00 */ sub.s  $f0, $f4, $f6
/* 1D04 */ c.le.s $f0, $f22
/* 1D08 */ nop
/* 1D0C */ bc1fl  .L1E10
/* 1D10 */ addiu  $s4, $s4, 0x1
/* 1D14 */ c.le.s $f24, $f0
/* 1D18 */ nop
/* 1D1C */ bc1fl  .L1E10
/* 1D20 */ addiu  $s4, $s4, 0x1
/* 1D24 */ lwc1   $f8, 0xC($s1)
/* 1D28 */ lwc1   $f10, 0x260($s2)
/* 1D2C */ lwc1   $f16, 0x14($s1)
/* 1D30 */ lwc1   $f18, 0x268($s2)
/* 1D34 */ sub.s  $f20, $f8, $f10
/* 1D38 */ lw     $t9, GOT_sqrtf($gp)
/* 1D3C */ sub.s  $f0, $f16, $f18
/* 1D40 */ mul.s  $f4, $f20, $f20
/* 1D44 */ nop
/* 1D48 */ mul.s  $f6, $f0, $f0
/* 1D4C */ jalr   $t9
/* 1D50 */ add.s  $f12, $f4, $f6
/* 1D54 */ lw     $t7, 0x4C($s1)
/* 1D58 */ lw     $gp, 0x74($sp)
/* 1D5C */ mov.s  $f20, $f0
/* 1D60 */ lbu    $t8, 0x19($t7)
/* 1D64 */ lui    $at, 0x4F80
/* 1D68 */ mtc1   $t8, $f8
/* 1D6C */ bgez   $t8, .L1D80
/* 1D70 */ cvt.s.w $f10, $f8
/* 1D74 */ mtc1   $at, $f16
/* 1D78 */ nop
/* 1D7C */ add.s  $f10, $f10, $f16
.L1D80:
/* 1D80 */ mul.s  $f2, $f10, $f26
/* 1D84 */ c.lt.s $f0, $f2
/* 1D88 */ nop
/* 1D8C */ bc1fl  .L1E10
/* 1D90 */ addiu  $s4, $s4, 0x1
/* 1D94 */ sub.s  $f18, $f2, $f20
/* 1D98 */ lwc1   $f4, 0x8($s1)
/* 1D9C */ sll    $v0, $s4, 2
/* 1DA0 */ addiu  $t9, $sp, 0x120
/* 1DA4 */ div.s  $f20, $f18, $f2
/* 1DA8 */ addu   $s3, $v0, $t9
/* 1DAC */ lw     $t9, GOT_sinCosF_A($gp)
/* 1DB0 */ addu   $s0, $s6, $v0
/* 1DB4 */ mul.s  $f6, $f4, $f28
/* 1DB8 */ lh     $a0, 0x0($s1)
/* 1DBC */ mul.s  $f20, $f20, $f6
/* 1DC0 */ jalr   $t9
/* 1DC4 */ nop
/* 1DC8 */ mul.s  $f16, $f0, $f20
/* 1DCC */ lwc1   $f8, 0x2D0($s0)
/* 1DD0 */ lw     $gp, 0x74($sp)
/* 1DD4 */ add.s  $f10, $f8, $f16
/* 1DD8 */ swc1   $f10, 0x2D0($s0)
/* 1DDC */ lw     $t9, GOT_sinCosF_B($gp)
/* 1DE0 */ lh     $a0, 0x0($s1)
/* 1DE4 */ jalr   $t9
/* 1DE8 */ nop
/* 1DEC */ mul.s  $f4, $f0, $f20
/* 1DF0 */ lwc1   $f18, 0x2E0($s0)
/* 1DF4 */ lw     $gp, 0x74($sp)
/* 1DF8 */ add.s  $f6, $f18, $f4
/* 1DFC */ swc1   $f6, 0x2E0($s0)
/* 1E00 */ lw     $t0, 0x0($s3)
/* 1E04 */ addiu  $t1, $t0, 0x1
/* 1E08 */ sw     $t1, 0x0($s3)
/* 1E0C */ addiu  $s4, $s4, 0x1
.L1E10:
/* 1E10 */ bne    $s4, $s5, .L1CF8
/* 1E14 */ addiu  $s2, $s2, 0xC
/* 1E18 */ lw     $v0, 0x11C($sp)
/* 1E1C */ addiu  $s7, $s7, 0x4
/* 1E20 */ addiu  $fp, $fp, 0x4
/* 1E24 */ sll    $t2, $v0, 2
/* 1E28 */ slt    $at, $s7, $t2
/* 1E2C */ bnel   $at, $zero, .L1CF0
/* 1E30 */ lw     $s1, 0x0($fp)
.L1E34:
/* 1E34 */ or     $s7, $zero, $zero
/* 1E38 */ addiu  $v0, $sp, 0x120
/* 1E3C */ addiu  $a0, $sp, 0x128
.L1E40:
/* 1E40 */ lw     $v1, 0x0($v0)
/* 1E44 */ beql   $v1, $zero, .L1E84
/* 1E48 */ addiu  $v0, $v0, 0x4
/* 1E4C */ mtc1   $v1, $f16
/* 1E50 */ addu   $s0, $s6, $s7
/* 1E54 */ lwc1   $f8, 0x2D0($s0)
/* 1E58 */ cvt.s.w $f10, $f16
/* 1E5C */ lwc1   $f4, 0x2E0($s0)
/* 1E60 */ div.s  $f18, $f8, $f10
/* 1E64 */ swc1   $f18, 0x2D0($s0)
/* 1E68 */ lw     $t3, 0x0($v0)
/* 1E6C */ mtc1   $t3, $f6
/* 1E70 */ nop
/* 1E74 */ cvt.s.w $f16, $f6
/* 1E78 */ div.s  $f8, $f4, $f16
/* 1E7C */ swc1   $f8, 0x2E0($s0)
/* 1E80 */ addiu  $v0, $v0, 0x4
.L1E84:
/* 1E84 */ sltu   $at, $v0, $a0
/* 1E88 */ bnez   $at, .L1E40
/* 1E8C */ addiu  $s7, $s7, 0x4
/* 1E90 */ lui    $at, 0x3F80
/* 1E94 */ or     $s0, $s6, $zero
/* 1E98 */ addiu  $s2, $s6, 0x2D0
/* 1E9C */ addiu  $s3, $s6, 0x2D8
/* 1EA0 */ addiu  $s4, $s6, 0x2E0
/* 1EA4 */ mtc1   $at, $f22
/* 1EA8 */ mtc1   $zero, $f20
/* 1EAC */ addiu  $s6, $zero, 0x4000
/* 1EB0 */ or     $s7, $zero, $zero
/* 1EB4 */ addiu  $fp, $sp, 0x100
/* 1EB8 */ addiu  $s5, $sp, 0xE0
/* 1EBC */ addiu  $s1, $sp, 0xA0
.L1EC0:
/* 1EC0 */ lw     $t9, GOT_arctan2f($gp)
/* 1EC4 */ lwc1   $f12, 0x2D0($s0)
/* 1EC8 */ lwc1   $f14, 0x2E0($s0)
/* 1ECC */ jalr   $t9
/* 1ED0 */ nop
/* 1ED4 */ lw     $gp, 0x74($sp)
/* 1ED8 */ sh     $v0, 0xE0($sp)
/* 1EDC */ sh     $zero, 0xE2($sp)
/* 1EE0 */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 1EE4 */ sh     $zero, 0xE4($sp)
/* 1EE8 */ swc1   $f22, 0xE8($sp)
/* 1EEC */ swc1   $f20, 0xEC($sp)
/* 1EF0 */ swc1   $f20, 0xF0($sp)
/* 1EF4 */ swc1   $f20, 0xF4($sp)
/* 1EF8 */ or     $a0, $s1, $zero
/* 1EFC */ jalr   $t9
/* 1F00 */ or     $a1, $s5, $zero
/* 1F04 */ lw     $gp, 0x74($sp)
/* 1F08 */ lw     $a1, 0x20C($s0)
/* 1F0C */ lw     $a2, 0x21C($s0)
/* 1F10 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1F14 */ lw     $a3, 0x22C($s0)
/* 1F18 */ addiu  $t4, $sp, 0xFC
/* 1F1C */ addiu  $t5, $sp, 0xF8
/* 1F20 */ sw     $t5, 0x18($sp)
/* 1F24 */ sw     $t4, 0x14($sp)
/* 1F28 */ sw     $fp, 0x10($sp)
/* 1F2C */ jalr   $t9
/* 1F30 */ or     $a0, $s1, $zero
/* 1F34 */ lw     $gp, 0x74($sp)
/* 1F38 */ sh     $zero, 0xE0($sp)
/* 1F3C */ lwc1   $f12, 0xFC($sp)
/* 1F40 */ lw     $t9, GOT_arctan2f($gp)
/* 1F44 */ lwc1   $f14, 0xF8($sp)
/* 1F48 */ jalr   $t9
/* 1F4C */ nop
/* 1F50 */ lw     $gp, 0x74($sp)
/* 1F54 */ subu   $t6, $s6, $v0
/* 1F58 */ sh     $t6, 0xE2($sp)
/* 1F5C */ lw     $t9, GOT_arctan2f($gp)
/* 1F60 */ lwc1   $f12, 0xFC($sp)
/* 1F64 */ lwc1   $f14, 0x100($sp)
/* 1F68 */ jalr   $t9
/* 1F6C */ nop
/* 1F70 */ lw     $gp, 0x74($sp)
/* 1F74 */ subu   $t7, $s6, $v0
/* 1F78 */ negu   $t8, $t7
/* 1F7C */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 1F80 */ sh     $t8, 0xE4($sp)
/* 1F84 */ or     $a0, $s1, $zero
/* 1F88 */ jalr   $t9
/* 1F8C */ or     $a1, $s5, $zero
/* 1F90 */ lw     $gp, 0x74($sp)
/* 1F94 */ lw     $a1, 0x2D0($s0)
/* 1F98 */ lw     $a3, 0x2E0($s0)
/* 1F9C */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 1FA0 */ mfc1   $a2, $f30
/* 1FA4 */ sw     $s4, 0x18($sp)
/* 1FA8 */ sw     $s3, 0x14($sp)
/* 1FAC */ sw     $s2, 0x10($sp)
/* 1FB0 */ jalr   $t9
/* 1FB4 */ or     $a0, $s1, $zero
/* 1FB8 */ addiu  $s7, $s7, 0x4
/* 1FBC */ addiu  $at, $zero, 0x8
/* 1FC0 */ addiu  $s0, $s0, 0x4
/* 1FC4 */ addiu  $s2, $s2, 0x4
/* 1FC8 */ addiu  $s3, $s3, 0x4
/* 1FCC */ addiu  $s4, $s4, 0x4
/* 1FD0 */ bne    $s7, $at, .L1EC0
/* 1FD4 */ lw     $gp, 0x74($sp)
/* 1FD8 */ lw     $ra, 0x7C($sp)
/* 1FDC */ ldc1   $f20, 0x20($sp)
/* 1FE0 */ ldc1   $f22, 0x28($sp)
/* 1FE4 */ ldc1   $f24, 0x30($sp)
/* 1FE8 */ ldc1   $f26, 0x38($sp)
/* 1FEC */ ldc1   $f28, 0x40($sp)
/* 1FF0 */ ldc1   $f30, 0x48($sp)
/* 1FF4 */ lw     $s0, 0x54($sp)
/* 1FF8 */ lw     $s1, 0x58($sp)
/* 1FFC */ lw     $s2, 0x5C($sp)
/* 2000 */ lw     $s3, 0x60($sp)
/* 2004 */ lw     $s4, 0x64($sp)
/* 2008 */ lw     $s5, 0x68($sp)
/* 200C */ lw     $s6, 0x6C($sp)
/* 2010 */ lw     $s7, 0x70($sp)
/* 2014 */ lw     $fp, 0x78($sp)
/* 2018 */ jr     $ra
/* 201C */ addiu  $sp, $sp, 0x130

# water sound by speed and depth, bump sound 0x76D on new wall contact
glabel BWLog_updateSounds
/* 2020 */ lui    $gp, 0x0
/* 2024 */ ori    $gp, $gp, 0x0
/* 2028 */ nop
/* 202C */ addiu  $sp, $sp, -0x40
/* 2030 */ sw     $s0, 0x24($sp)
/* 2034 */ or     $s0, $a1, $zero
/* 2038 */ sw     $ra, 0x2C($sp)
/* 203C */ sw     $gp, 0x28($sp)
/* 2040 */ sw     $a0, 0x40($sp)
/* 2044 */ lw     $t6, 0x314($s0)
/* 2048 */ lui    $at, 0x42FE
/* 204C */ bnel   $t6, $zero, .L2094
/* 2050 */ lwc1   $f4, 0x310($s0)
/* 2054 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 2058 */ sw     $zero, 0x10($sp)
/* 205C */ sw     $zero, 0x14($sp)
/* 2060 */ lw     $t7, 0x0($t7)
/* 2064 */ sw     $zero, 0x18($sp)
/* 2068 */ lw     $a0, 0x40($sp)
/* 206C */ lw     $t8, 0x0($t7)
/* 2070 */ addiu  $a1, $zero, 0xA77
/* 2074 */ addiu  $a2, $zero, 0x7F
/* 2078 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 207C */ addiu  $a3, $s0, 0x314
/* 2080 */ jalr   $t9
/* 2084 */ nop
/* 2088 */ b      .L22A8
/* 208C */ lw     $gp, 0x28($sp)
/* 2090 */ lwc1   $f4, 0x310($s0)
.L2094:
/* 2094 */ mtc1   $at, $f6
/* 2098 */ lh     $a0, 0x328($s0)
/* 209C */ mul.s  $f8, $f4, $f6
/* 20A0 */ swc1   $f8, 0x30C($s0)
/* 20A4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 20A8 */ jalr   $t9
/* 20AC */ nop
/* 20B0 */ lui    $at, 0x41F0
/* 20B4 */ mtc1   $at, $f12
/* 20B8 */ lwc1   $f10, 0x30C($s0)
/* 20BC */ lw     $gp, 0x28($sp)
/* 20C0 */ mul.s  $f16, $f0, $f12
/* 20C4 */ lui    $at, 0x42FE
/* 20C8 */ addiu  $a1, $zero, 0x1
/* 20CC */ add.s  $f18, $f10, $f16
/* 20D0 */ swc1   $f18, 0x30C($s0)
/* 20D4 */ lwc1   $f2, 0x30C($s0)
/* 20D8 */ c.lt.s $f2, $f12
/* 20DC */ nop
/* 20E0 */ bc1fl  .L20F8
/* 20E4 */ mtc1   $at, $f4
/* 20E8 */ swc1   $f12, 0x30C($s0)
/* 20EC */ b      .L211C
/* 20F0 */ lwc1   $f2, 0x30C($s0)
/* 20F4 */ mtc1   $at, $f4
.L20F8:
/* 20F8 */ lui    $at, 0x42FE
/* 20FC */ c.lt.s $f4, $f2
/* 2100 */ nop
/* 2104 */ bc1fl  .L2120
/* 2108 */ cfc1   $t0, $31
/* 210C */ mtc1   $at, $f6
/* 2110 */ nop
/* 2114 */ swc1   $f6, 0x30C($s0)
/* 2118 */ lwc1   $f2, 0x30C($s0)
.L211C:
/* 211C */ cfc1   $t0, $31
.L2120:
/* 2120 */ ctc1   $a1, $31
/* 2124 */ lw     $a0, 0x314($s0)
/* 2128 */ lui    $at, 0x4F00
/* 212C */ cvt.w.s $f8, $f2
/* 2130 */ cfc1   $a1, $31
/* 2134 */ nop
/* 2138 */ andi   $a1, $a1, 0x78
/* 213C */ beql   $a1, $zero, .L218C
/* 2140 */ mfc1   $a1, $f8
/* 2144 */ mtc1   $at, $f8
/* 2148 */ addiu  $a1, $zero, 0x1
/* 214C */ sub.s  $f8, $f2, $f8
/* 2150 */ ctc1   $a1, $31
/* 2154 */ nop
/* 2158 */ cvt.w.s $f8, $f8
/* 215C */ cfc1   $a1, $31
/* 2160 */ nop
/* 2164 */ andi   $a1, $a1, 0x78
/* 2168 */ bnez   $a1, .L2180
/* 216C */ nop
/* 2170 */ mfc1   $a1, $f8
/* 2174 */ lui    $at, 0x8000
/* 2178 */ b      .L2198
/* 217C */ or     $a1, $a1, $at
.L2180:
/* 2180 */ b      .L2198
/* 2184 */ addiu  $a1, $zero, -0x1
/* 2188 */ mfc1   $a1, $f8
.L218C:
/* 218C */ nop
/* 2190 */ bltz   $a1, .L2180
/* 2194 */ nop
.L2198:
/* 2198 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 219C */ ctc1   $t0, $31
/* 21A0 */ andi   $t1, $a1, 0xFF
/* 21A4 */ lw     $t2, 0x0($t2)
/* 21A8 */ or     $a1, $t1, $zero
/* 21AC */ lw     $t3, 0x0($t2)
/* 21B0 */ lw     $t9, 0x14($t3)  # gDLL_amsfx[4]
/* 21B4 */ jalr   $t9
/* 21B8 */ nop
/* 21BC */ lwc1   $f10, 0x304($s0)
/* 21C0 */ lwc1   $f16, 0x300($s0)
/* 21C4 */ lui    $at, 0x3F00
/* 21C8 */ mtc1   $at, $f4
/* 21CC */ add.s  $f18, $f10, $f16
/* 21D0 */ lui    $at, 0x41C8
/* 21D4 */ mtc1   $at, $f8
/* 21D8 */ mtc1   $zero, $f2
/* 21DC */ mul.s  $f6, $f18, $f4
/* 21E0 */ lw     $gp, 0x28($sp)
/* 21E4 */ div.s  $f0, $f6, $f8
/* 21E8 */ c.lt.s $f0, $f2
/* 21EC */ swc1   $f0, 0x308($s0)
/* 21F0 */ bc1f   .L21FC
/* 21F4 */ nop
/* 21F8 */ swc1   $f2, 0x308($s0)
.L21FC:
/* 21FC */ lw     $at, GOT_ro($gp)
/* 2200 */ lwc1   $f16, 0x308($s0)
/* 2204 */ lh     $a0, 0x326($s0)
/* 2208 */ lwc1   $f0, %lo(ro_84)($at)
/* 220C */ lui    $at, 0x3F80
/* 2210 */ mtc1   $at, $f10
/* 2214 */ nop
/* 2218 */ sub.s  $f18, $f10, $f16
/* 221C */ swc1   $f18, 0x308($s0)
/* 2220 */ lwc1   $f4, 0x308($s0)
/* 2224 */ mul.s  $f6, $f4, $f0
/* 2228 */ add.s  $f8, $f6, $f0
/* 222C */ swc1   $f8, 0x308($s0)
/* 2230 */ lw     $t9, GOT_sinCosF_A($gp)
/* 2234 */ jalr   $t9
/* 2238 */ nop
/* 223C */ lw     $gp, 0x28($sp)
/* 2240 */ lwc1   $f10, 0x308($s0)
/* 2244 */ lw     $a0, 0x314($s0)
/* 2248 */ lw     $at, GOT_ro($gp)
/* 224C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 2250 */ lwc1   $f16, %lo(ro_88)($at)
/* 2254 */ mul.s  $f18, $f0, $f16
/* 2258 */ add.s  $f4, $f10, $f18
/* 225C */ swc1   $f4, 0x308($s0)
/* 2260 */ lw     $t4, 0x0($t4)
/* 2264 */ lw     $a1, 0x308($s0)
/* 2268 */ lw     $t5, 0x0($t4)
/* 226C */ lw     $t9, 0x18($t5)  # gDLL_amsfx[5]
/* 2270 */ jalr   $t9
/* 2274 */ nop
/* 2278 */ lw     $gp, 0x28($sp)
/* 227C */ lh     $t6, 0x326($s0)
/* 2280 */ lh     $t1, 0x328($s0)
/* 2284 */ lw     $v0, GOT_D_8008C950($gp)
/* 2288 */ lbu    $t7, 0x0($v0)
/* 228C */ sll    $t8, $t7, 8
/* 2290 */ addu   $t0, $t6, $t8
/* 2294 */ sh     $t0, 0x326($s0)
/* 2298 */ lbu    $t2, 0x0($v0)
/* 229C */ sll    $t3, $t2, 9
/* 22A0 */ addu   $t4, $t1, $t3
/* 22A4 */ sh     $t4, 0x328($s0)
.L22A8:
/* 22A8 */ lb     $t5, 0x25C($s0)
/* 22AC */ or     $v1, $zero, $zero
/* 22B0 */ andi   $t9, $t5, 0x3
/* 22B4 */ sb     $t9, 0x3E($sp)
/* 22B8 */ lbu    $t7, 0x32D($s0)
/* 22BC */ xor    $t6, $t9, $t7
/* 22C0 */ and    $a0, $t9, $t6
/* 22C4 */ andi   $t8, $a0, 0xFF
/* 22C8 */ andi   $t0, $t8, 0x1
/* 22CC */ beqz   $t0, .L2320
/* 22D0 */ or     $a1, $t8, $zero
/* 22D4 */ lwc1   $f0, 0x298($s0)
/* 22D8 */ lwc1   $f2, 0x290($s0)
/* 22DC */ lw     $t9, GOT_sqrtf($gp)
/* 22E0 */ mul.s  $f6, $f0, $f0
/* 22E4 */ sw     $t8, 0x30($sp)
/* 22E8 */ mul.s  $f8, $f2, $f2
/* 22EC */ jalr   $t9
/* 22F0 */ add.s  $f12, $f6, $f8
/* 22F4 */ lui    $at, 0x42FE
/* 22F8 */ mtc1   $at, $f16
/* 22FC */ lw     $gp, 0x28($sp)
/* 2300 */ lw     $a1, 0x30($sp)
/* 2304 */ mul.s  $f10, $f0, $f16
/* 2308 */ lw     $at, GOT_ro($gp)
/* 230C */ lwc1   $f18, %lo(ro_8C)($at)
/* 2310 */ div.s  $f4, $f10, $f18
/* 2314 */ trunc.w.s $f6, $f4
/* 2318 */ mfc1   $v1, $f6
/* 231C */ nop
.L2320:
/* 2320 */ andi   $t1, $a1, 0x2
/* 2324 */ beql   $t1, $zero, .L23E0
/* 2328 */ slti   $at, $v1, 0xB
/* 232C */ lwc1   $f0, 0x29C($s0)
/* 2330 */ lwc1   $f2, 0x294($s0)
/* 2334 */ lw     $t9, GOT_sqrtf($gp)
/* 2338 */ mul.s  $f8, $f0, $f0
/* 233C */ sw     $v1, 0x38($sp)
/* 2340 */ mul.s  $f16, $f2, $f2
/* 2344 */ jalr   $t9
/* 2348 */ add.s  $f12, $f8, $f16
/* 234C */ lui    $at, 0x42FE
/* 2350 */ mtc1   $at, $f18
/* 2354 */ lw     $gp, 0x28($sp)
/* 2358 */ lw     $v1, 0x38($sp)
/* 235C */ mul.s  $f4, $f0, $f18
/* 2360 */ lw     $at, GOT_ro($gp)
/* 2364 */ mtc1   $v1, $f10
/* 2368 */ lwc1   $f6, %lo(ro_90)($at)
/* 236C */ cvt.s.w $f2, $f10
/* 2370 */ div.s  $f8, $f4, $f6
/* 2374 */ c.lt.s $f8, $f2
/* 2378 */ nop
/* 237C */ bc1fl  .L2398
/* 2380 */ lwc1   $f0, 0x29C($s0)
/* 2384 */ trunc.w.s $f16, $f2
/* 2388 */ mfc1   $v1, $f16
/* 238C */ b      .L23E0
/* 2390 */ slti   $at, $v1, 0xB
/* 2394 */ lwc1   $f0, 0x29C($s0)
.L2398:
/* 2398 */ lwc1   $f2, 0x294($s0)
/* 239C */ lw     $t9, GOT_sqrtf($gp)
/* 23A0 */ mul.s  $f10, $f0, $f0
/* 23A4 */ nop
/* 23A8 */ mul.s  $f18, $f2, $f2
/* 23AC */ jalr   $t9
/* 23B0 */ add.s  $f12, $f10, $f18
/* 23B4 */ lui    $at, 0x42FE
/* 23B8 */ mtc1   $at, $f4
/* 23BC */ lw     $gp, 0x28($sp)
/* 23C0 */ mul.s  $f6, $f0, $f4
/* 23C4 */ lw     $at, GOT_ro($gp)
/* 23C8 */ lwc1   $f8, %lo(ro_94)($at)
/* 23CC */ div.s  $f16, $f6, $f8
/* 23D0 */ trunc.w.s $f10, $f16
/* 23D4 */ mfc1   $v1, $f10
/* 23D8 */ nop
/* 23DC */ slti   $at, $v1, 0xB
.L23E0:
/* 23E0 */ bnez   $at, .L242C
/* 23E4 */ slti   $at, $v1, 0x80
/* 23E8 */ bnez   $at, .L23F4
/* 23EC */ nop
/* 23F0 */ addiu  $v1, $zero, 0x7F
.L23F4:
/* 23F4 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 23F8 */ sw     $zero, 0x10($sp)
/* 23FC */ sw     $zero, 0x14($sp)
/* 2400 */ lw     $t5, 0x0($t5)
/* 2404 */ sw     $zero, 0x18($sp)
/* 2408 */ lw     $a0, 0x40($sp)
/* 240C */ lw     $t9, 0x0($t5)
/* 2410 */ addiu  $a1, $zero, 0x76D
/* 2414 */ andi   $a2, $v1, 0xFF
/* 2418 */ lw     $t9, 0xC($t9)  # gDLL_amsfx[2]
/* 241C */ or     $a3, $zero, $zero
/* 2420 */ jalr   $t9
/* 2424 */ nop
/* 2428 */ lw     $gp, 0x28($sp)
.L242C:
/* 242C */ lbu    $t7, 0x3E($sp)
/* 2430 */ sb     $t7, 0x32D($s0)
/* 2434 */ lw     $ra, 0x2C($sp)
/* 2438 */ lw     $s0, 0x24($sp)
/* 243C */ jr     $ra
/* 2440 */ addiu  $sp, $sp, 0x40

# particles 0x76C, more of them the more the current outruns the log
glabel BWLog_waterFx
/* 2444 */ lui    $gp, 0x0
/* 2448 */ ori    $gp, $gp, 0x0
/* 244C */ nop
/* 2450 */ addiu  $sp, $sp, -0x100
/* 2454 */ lui    $at, 0x3F00
/* 2458 */ sw     $s5, 0x54($sp)
/* 245C */ sw     $s0, 0x40($sp)
/* 2460 */ mtc1   $at, $f0
/* 2464 */ or     $s0, $a1, $zero
/* 2468 */ or     $s5, $a0, $zero
/* 246C */ sw     $ra, 0x5C($sp)
/* 2470 */ sw     $gp, 0x58($sp)
/* 2474 */ sw     $s4, 0x50($sp)
/* 2478 */ sw     $s3, 0x4C($sp)
/* 247C */ sw     $s2, 0x48($sp)
/* 2480 */ sw     $s1, 0x44($sp)
/* 2484 */ sdc1   $f24, 0x38($sp)
/* 2488 */ sdc1   $f22, 0x30($sp)
/* 248C */ sdc1   $f20, 0x28($sp)
/* 2490 */ lwc1   $f4, 0x2D4($s0)
/* 2494 */ lwc1   $f6, 0x2D0($s0)
/* 2498 */ lwc1   $f10, 0x2E4($s0)
/* 249C */ lwc1   $f16, 0x2E0($s0)
/* 24A0 */ add.s  $f8, $f4, $f6
/* 24A4 */ lw     $t9, GOT_sqrtf($gp)
/* 24A8 */ add.s  $f18, $f10, $f16
/* 24AC */ mul.s  $f20, $f8, $f0
/* 24B0 */ nop
/* 24B4 */ mul.s  $f22, $f18, $f0
/* 24B8 */ nop
/* 24BC */ mul.s  $f4, $f20, $f20
/* 24C0 */ nop
/* 24C4 */ mul.s  $f6, $f22, $f22
/* 24C8 */ jalr   $t9
/* 24CC */ add.s  $f12, $f4, $f6
/* 24D0 */ mtc1   $zero, $f24
/* 24D4 */ lw     $gp, 0x58($sp)
/* 24D8 */ mov.s  $f2, $f0
/* 24DC */ c.eq.s $f0, $f24
/* 24E0 */ nop
/* 24E4 */ bc1t   .L24F4
/* 24E8 */ nop
/* 24EC */ div.s  $f20, $f20, $f0
/* 24F0 */ div.s  $f22, $f22, $f0
.L24F4:
/* 24F4 */ lw     $t9, GOT_sinCosF_A($gp)
/* 24F8 */ lh     $a0, 0x0($s5)
/* 24FC */ swc1   $f2, 0xEC($sp)
/* 2500 */ jalr   $t9
/* 2504 */ nop
/* 2508 */ lw     $gp, 0x58($sp)
/* 250C */ swc1   $f0, 0xF4($sp)
/* 2510 */ lh     $a0, 0x0($s5)
/* 2514 */ lw     $t9, GOT_sinCosF_B($gp)
/* 2518 */ jalr   $t9
/* 251C */ nop
/* 2520 */ lw     $gp, 0x58($sp)
/* 2524 */ lui    $at, 0xC3C8
/* 2528 */ mtc1   $at, $f16
/* 252C */ lw     $t9, GOT_arctan2f($gp)
/* 2530 */ lui    $at, 0x43C8
/* 2534 */ lwc1   $f10, 0xF4($sp)
/* 2538 */ mtc1   $at, $f18
/* 253C */ neg.s  $f8, $f0
/* 2540 */ mov.s  $f12, $f20
/* 2544 */ swc1   $f8, 0xE4($sp)
/* 2548 */ mov.s  $f14, $f22
/* 254C */ swc1   $f16, 0xD4($sp)
/* 2550 */ swc1   $f10, 0xE0($sp)
/* 2554 */ jalr   $t9
/* 2558 */ swc1   $f18, 0xD8($sp)
/* 255C */ lui    $at, 0x3F00
/* 2560 */ mtc1   $at, $f0
/* 2564 */ lui    $at, 0x3F80
/* 2568 */ mtc1   $at, $f4
/* 256C */ sh     $v0, 0xA8($sp)
/* 2570 */ sh     $zero, 0xAA($sp)
/* 2574 */ sh     $zero, 0xAC($sp)
/* 2578 */ swc1   $f24, 0xB4($sp)
/* 257C */ swc1   $f24, 0xB8($sp)
/* 2580 */ swc1   $f24, 0xBC($sp)
/* 2584 */ swc1   $f4, 0xB0($sp)
/* 2588 */ lwc1   $f8, 0x278($s0)
/* 258C */ lwc1   $f6, 0x284($s0)
/* 2590 */ lw     $gp, 0x58($sp)
/* 2594 */ addiu  $s1, $sp, 0x68
/* 2598 */ add.s  $f10, $f6, $f8
/* 259C */ lw     $t9, GOT_mtxfFromInverseTransform($gp)
/* 25A0 */ addiu  $s4, $sp, 0xA8
/* 25A4 */ or     $a1, $s4, $zero
/* 25A8 */ mul.s  $f16, $f10, $f0
/* 25AC */ or     $a0, $s1, $zero
/* 25B0 */ swc1   $f16, 0xCC($sp)
/* 25B4 */ lwc1   $f4, 0x280($s0)
/* 25B8 */ lwc1   $f18, 0x28C($s0)
/* 25BC */ add.s  $f6, $f18, $f4
/* 25C0 */ mul.s  $f8, $f6, $f0
/* 25C4 */ jalr   $t9
/* 25C8 */ swc1   $f8, 0xC8($sp)
/* 25CC */ lw     $gp, 0x58($sp)
/* 25D0 */ addiu  $t6, $sp, 0xF4
/* 25D4 */ addiu  $t7, $sp, 0xD0
/* 25D8 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 25DC */ addiu  $t8, $sp, 0xE8
/* 25E0 */ sw     $t8, 0x18($sp)
/* 25E4 */ sw     $t7, 0x14($sp)
/* 25E8 */ sw     $t6, 0x10($sp)
/* 25EC */ or     $a0, $s1, $zero
/* 25F0 */ lw     $a1, 0xCC($sp)
/* 25F4 */ addiu  $a2, $zero, 0x0
/* 25F8 */ jalr   $t9
/* 25FC */ lw     $a3, 0xC8($sp)
/* 2600 */ lui    $at, 0x3FC0
/* 2604 */ lwc1   $f2, 0xEC($sp)
/* 2608 */ mtc1   $at, $f10
/* 260C */ lwc1   $f16, 0xE8($sp)
/* 2610 */ lw     $gp, 0x58($sp)
/* 2614 */ mul.s  $f2, $f2, $f10
/* 2618 */ sub.s  $f2, $f2, $f16
/* 261C */ c.lt.s $f2, $f24
/* 2620 */ nop
/* 2624 */ bc1f   .L2630
/* 2628 */ nop
/* 262C */ mov.s  $f2, $f24
.L2630:
/* 2630 */ lw     $at, GOT_ro($gp)
/* 2634 */ trunc.w.s $f18, $f2
/* 2638 */ lwc1   $f16, 0xE4($sp)
/* 263C */ lwc1   $f4, %lo(ro_98)($at)
/* 2640 */ lw     $at, GOT_ro($gp)
/* 2644 */ mfc1   $v0, $f18
/* 2648 */ mul.s  $f6, $f4, $f2
/* 264C */ lwc1   $f8, %lo(ro_9C)($at)
/* 2650 */ lwc1   $f4, 0xE0($sp)
/* 2654 */ mul.s  $f18, $f20, $f16
/* 2658 */ or     $s3, $v0, $zero
/* 265C */ add.s  $f10, $f6, $f8
/* 2660 */ mul.s  $f6, $f22, $f4
/* 2664 */ swc1   $f10, 0xDC($sp)
/* 2668 */ add.s  $f0, $f18, $f6
/* 266C */ c.lt.s $f0, $f24
/* 2670 */ swc1   $f0, 0xB4($sp)
/* 2674 */ bc1f   .L26D0
/* 2678 */ nop
/* 267C */ blez   $v0, .L271C
/* 2680 */ or     $s0, $zero, $zero
/* 2684 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 2688 */ addiu  $s1, $sp, 0xD4
.L268C:
/* 268C */ lw     $t1, 0x0($s2)
/* 2690 */ addiu  $t0, $zero, -0x1
/* 2694 */ sw     $t0, 0x10($sp)
/* 2698 */ sw     $s1, 0x14($sp)
/* 269C */ lw     $t2, 0x0($t1)
/* 26A0 */ or     $a0, $s5, $zero
/* 26A4 */ addiu  $a1, $zero, 0x76C
/* 26A8 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 26AC */ or     $a2, $s4, $zero
/* 26B0 */ addiu  $a3, $zero, 0x4
/* 26B4 */ jalr   $t9
/* 26B8 */ nop
/* 26BC */ addiu  $s0, $s0, 0x1
/* 26C0 */ bne    $s0, $s3, .L268C
/* 26C4 */ lw     $gp, 0x58($sp)
/* 26C8 */ b      .L2720
/* 26CC */ lw     $ra, 0x5C($sp)
.L26D0:
/* 26D0 */ blez   $v0, .L271C
/* 26D4 */ or     $s0, $zero, $zero
/* 26D8 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 26DC */ addiu  $s1, $sp, 0xD4
.L26E0:
/* 26E0 */ lw     $t4, 0x0($s2)
/* 26E4 */ addiu  $t3, $zero, -0x1
/* 26E8 */ sw     $t3, 0x10($sp)
/* 26EC */ sw     $s1, 0x14($sp)
/* 26F0 */ lw     $t5, 0x0($t4)
/* 26F4 */ or     $a0, $s5, $zero
/* 26F8 */ addiu  $a1, $zero, 0x76C
/* 26FC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 2700 */ or     $a2, $s4, $zero
/* 2704 */ addiu  $a3, $zero, 0x4
/* 2708 */ jalr   $t9
/* 270C */ nop
/* 2710 */ addiu  $s0, $s0, 0x1
/* 2714 */ bne    $s0, $s3, .L26E0
/* 2718 */ lw     $gp, 0x58($sp)
.L271C:
/* 271C */ lw     $ra, 0x5C($sp)
.L2720:
/* 2720 */ ldc1   $f20, 0x28($sp)
/* 2724 */ ldc1   $f22, 0x30($sp)
/* 2728 */ ldc1   $f24, 0x38($sp)
/* 272C */ lw     $s0, 0x40($sp)
/* 2730 */ lw     $s1, 0x44($sp)
/* 2734 */ lw     $s2, 0x48($sp)
/* 2738 */ lw     $s3, 0x4C($sp)
/* 273C */ lw     $s4, 0x50($sp)
/* 2740 */ lw     $s5, 0x54($sp)
/* 2744 */ jr     $ra
/* 2748 */ addiu  $sp, $sp, 0x100
/* 274C */ nop

dll_rodata
ro_0:
    .asciz "Water too high\n"
    .balign 4
ro_10:
    .word 0x5B25645D
    .asciz "=%f\n"
    .balign 4
ro_1C:
    .word 0x461C4000  # 10000f
ro_20:
    .word 0x3F733333  # 0.95f
ro_24:
    .word 0x3D4CCCCD  # 0.05f
ro_28:
    .word 0x3E4CCCCD  # 0.2f
ro_2C:
    .word 0x3DCCCCCD  # 0.1f
ro_30:
    .word 0xBBC49BA6  # -0.006f
ro_34:
    .word 0x3DCCCCCD  # 0.1f
ro_38:
    .word 0x3E19999A  # 0.15f
ro_3C:
    .word 0x3BE56080  # 0.00700003f
ro_40:
    .word 0x3F7CED91  # 0.988f
ro_44:
    .word 0x3F7D70A4  # 0.99f
ro_48:
    .word 0x3BE56080  # 0.00700003f
ro_4C:
    .word 0x3F7CED91  # 0.988f
ro_50:
    .word 0x3F7D70A4  # 0.99f
ro_54:
    .word 0x3F7D70A4  # 0.99f
ro_58:
    .word 0x3F7EB852  # 0.995f
ro_5C:
    .word 0x3F7E76C9  # 0.994f
ro_60:
    .word 0x44BB8000  # 1500f
ro_64:
    .word 0xC4BB8000  # -1500f
ro_68:
    .word 0x3F7C28F6  # 0.985f
ro_6C:
    .word 0x477FFF00  # 65535f
ro_70:
    .word 0x3F333333  # 0.7f
ro_74:
    .word 0x3F7851EC  # 0.97f
ro_78:
    .word 0x3CA3D70A  # 0.02f
ro_7C:
    .word 0x3CF5C28F  # 0.03f
ro_80:
    .word 0x3D4CCCCD  # 0.05f
ro_84:
    .word 0x3E4CCCCD  # 0.2f
ro_88:
    .word 0x3DCCCCCD  # 0.1f
ro_8C:
    .word 0x3F733333  # 0.95f
ro_90:
    .word 0x3F733333  # 0.95f
ro_94:
    .word 0x3F733333  # 0.95f
ro_98:
    .word 0x3A83126F  # 0.001f
ro_9C:
    .word 0x3B83126F  # 0.004f

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0xC1F00000  # -30f
    .word 0x00000000
    .word 0x00000000
    .word 0x41F00000  # 30f
data_18:
    .word 0x41000000  # 8f
    .word 0x41000000  # 8f
data_20:
    .word 0x01010000
    .word 0x43FA0000  # 500f
    .word 0x43FA0000  # 500f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
