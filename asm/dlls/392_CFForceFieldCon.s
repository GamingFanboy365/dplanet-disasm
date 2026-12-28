# DLL 392 (id 0x80B7): CFForceFieldCon (objects: CFForceFieldCon)
# text 0xE20, rodata 0x30, data 0x0, bss 0x0
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   CFForceFieldCon_ctor
dll_dtor   CFForceFieldCon_dtor
dll_export CFForceFieldCon_setup  # 0
dll_export CFForceFieldCon_control  # 1
dll_export CFForceFieldCon_update  # 2
dll_export CFForceFieldCon_print  # 3
dll_export CFForceFieldCon_free  # 4
dll_export CFForceFieldCon_getModelFlags  # 5
dll_export CFForceFieldCon_getStateSize  # 6
dll_header_end

dll_got
got_import objHitsOn, 0x10
got_import objSetAttack, 0x14
got_import objHitsAreOn, 0x18
got_import bitTableSet, 0x1C
got_import bitTableGet, 0x20
got_import objListRemove, 0x24
got_import gDLL_amsfx, 0x28
got_import objGetSidekick, 0x2C
got_import gDLL_expgfx, 0x30
got_import objNewPlacement, 0x34
got_import objSetupObject, 0x38
got_import guNormalize, 0x3C
got_import mathRnd, 0x40
got_import gDLL_partfx, 0x44
got_import D_8008C958, 0x48
got_import mathSinF, 0x4C
got_import mathCosF, 0x50
got_import D_8008C950, 0x54
got_import sqrtf, 0x58
got_import arctan2f, 0x5C
dll_gp_relocs
    .word CFForceFieldCon_setup
    .word CFForceFieldCon_control
    .word CFForceFieldCon_update
    .word CFForceFieldCon_free
    .word CFForceFieldCon_spawnField
    .word CFForceFieldCon_startBolt
    .word CFForceFieldCon_drawBolt
    .word CFForceFieldCon_vectorToAngles
    .word CFForceFieldCon_anglesToVector
    .word CFForceFieldCon_spawnFlash
dll_data_relocs
dll_got_end

dll_text

glabel CFForceFieldCon_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel CFForceFieldCon_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel CFForceFieldCon_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ sw     $s0, 0x18($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x24($sp)
/* 0034 */ sw     $gp, 0x20($sp)
/* 0038 */ sw     $s1, 0x1C($sp)
/* 003C */ sw     $a1, 0x2C($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ lw     $t9, GOT_objHitsOn($gp)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ or     $a0, $s0, $zero
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x20($sp)
/* 005C */ or     $a0, $s0, $zero
/* 0060 */ addiu  $a1, $zero, 0x7
/* 0064 */ lw     $t9, GOT_objSetAttack($gp)
/* 0068 */ or     $a2, $zero, $zero
/* 006C */ addiu  $a3, $zero, -0x1
/* 0070 */ jalr   $t9
/* 0074 */ nop
/* 0078 */ lw     $gp, 0x20($sp)
/* 007C */ or     $a0, $s0, $zero
/* 0080 */ lw     $t9, GOT_objHitsAreOn($gp)
/* 0084 */ jalr   $t9
/* 0088 */ nop
/* 008C */ lw     $v0, 0x2C($sp)
/* 0090 */ mtc1   $zero, $f4
/* 0094 */ lw     $gp, 0x20($sp)
/* 0098 */ lwc1   $f2, 0x1C($v0)
/* 009C */ lui    $at, 0x437F
/* 00A0 */ c.eq.s $f4, $f2
/* 00A4 */ nop
/* 00A8 */ bc1tl  .LDC
/* 00AC */ lbu    $t7, 0x18($v0)
/* 00B0 */ mtc1   $at, $f6
/* 00B4 */ lw     $t6, 0x50($s0)
/* 00B8 */ lui    $at, 0x43C8
/* 00BC */ div.s  $f0, $f2, $f6
/* 00C0 */ lwc1   $f8, 0x4($t6)
/* 00C4 */ mtc1   $at, $f16
/* 00C8 */ nop
/* 00CC */ swc1   $f16, 0xA8($s0)
/* 00D0 */ mul.s  $f10, $f8, $f0
/* 00D4 */ swc1   $f10, 0x8($s0)
/* 00D8 */ lbu    $t7, 0x18($v0)
.LDC:
/* 00DC */ lui    $at, 0x4F80
/* 00E0 */ mtc1   $t7, $f18
/* 00E4 */ bgez   $t7, .LF8
/* 00E8 */ cvt.s.w $f4, $f18
/* 00EC */ mtc1   $at, $f6
/* 00F0 */ nop
/* 00F4 */ add.s  $f4, $f4, $f6
.LF8:
/* 00F8 */ swc1   $f4, 0x3C($s1)
/* 00FC */ lwc1   $f8, 0x1C($v0)
/* 0100 */ lui    $at, 0x42B4
/* 0104 */ mtc1   $at, $f16
/* 0108 */ trunc.w.s $f10, $f8
/* 010C */ addiu  $t0, $zero, 0x1
/* 0110 */ addiu  $t1, $zero, 0x51
/* 0114 */ sw     $t0, 0x34($s1)
/* 0118 */ mfc1   $t9, $f10
/* 011C */ sw     $t1, 0x30($s1)
/* 0120 */ swc1   $f16, 0x4C($s1)
/* 0124 */ sw     $t9, 0x38($s1)
/* 0128 */ lw     $t9, GOT_bitTableSet($gp)
/* 012C */ addiu  $a0, $zero, 0x30B
/* 0130 */ addiu  $a1, $zero, 0x1
/* 0134 */ jalr   $t9
/* 0138 */ nop
/* 013C */ lw     $gp, 0x20($sp)
/* 0140 */ or     $a0, $s1, $zero
/* 0144 */ lw     $t9, GOT_text($gp)
/* 0148 */ addiu  $t9, $t9, %lo(CFForceFieldCon_resetBolt)
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x20($sp)
/* 0158 */ lw     $ra, 0x24($sp)
/* 015C */ lw     $s0, 0x18($sp)
/* 0160 */ lw     $s1, 0x1C($sp)
/* 0164 */ jr     $ra
/* 0168 */ addiu  $sp, $sp, 0x28

# export 1
glabel CFForceFieldCon_control
/* 016C */ lui    $gp, 0x0
/* 0170 */ ori    $gp, $gp, 0x0
/* 0174 */ nop
/* 0178 */ addiu  $sp, $sp, -0x38
/* 017C */ sw     $s1, 0x2C($sp)
/* 0180 */ or     $s1, $a0, $zero
/* 0184 */ sw     $ra, 0x34($sp)
/* 0188 */ sw     $gp, 0x30($sp)
/* 018C */ sw     $s0, 0x28($sp)
/* 0190 */ lw     $t9, GOT_bitTableGet($gp)
/* 0194 */ lw     $s0, 0xB8($s1)
/* 0198 */ addiu  $a0, $zero, 0x2E1
/* 019C */ jalr   $t9
/* 01A0 */ nop
/* 01A4 */ beqz   $v0, .L23C
/* 01A8 */ lw     $gp, 0x30($sp)
/* 01AC */ lw     $t9, GOT_bitTableSet($gp)
/* 01B0 */ addiu  $a0, $zero, 0x30B
/* 01B4 */ or     $a1, $zero, $zero
/* 01B8 */ jalr   $t9
/* 01BC */ nop
/* 01C0 */ lw     $gp, 0x30($sp)
/* 01C4 */ or     $a0, $s1, $zero
/* 01C8 */ lw     $t9, GOT_objListRemove($gp)
/* 01CC */ jalr   $t9
/* 01D0 */ nop
/* 01D4 */ lw     $gp, 0x30($sp)
/* 01D8 */ sw     $zero, 0x10($sp)
/* 01DC */ sw     $zero, 0x14($sp)
/* 01E0 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 01E4 */ sw     $zero, 0x18($sp)
/* 01E8 */ or     $a0, $s1, $zero
/* 01EC */ lw     $t6, 0x0($t6)
/* 01F0 */ addiu  $a1, $zero, 0x5B9
/* 01F4 */ addiu  $a2, $zero, 0x7F
/* 01F8 */ lw     $t7, 0x0($t6)
/* 01FC */ or     $a3, $zero, $zero
/* 0200 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $a0, 0x54($s0)
/* 0210 */ lw     $gp, 0x30($sp)
/* 0214 */ beql   $a0, $zero, .L314
/* 0218 */ lw     $ra, 0x34($sp)
/* 021C */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0220 */ lw     $t8, 0x0($t8)
/* 0224 */ lw     $t0, 0x0($t8)
/* 0228 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 022C */ jalr   $t9
/* 0230 */ nop
/* 0234 */ b      .L310
/* 0238 */ lw     $gp, 0x30($sp)
.L23C:
/* 023C */ lw     $v0, 0x30($s0)
/* 0240 */ addiu  $at, $zero, 0x14
/* 0244 */ beql   $v0, $zero, .L298
/* 0248 */ lw     $t4, 0x54($s0)
/* 024C */ div    $zero, $v0, $at
/* 0250 */ mfhi   $t1
/* 0254 */ bnel   $t1, $zero, .L27C
/* 0258 */ addiu  $t2, $v0, -0x1
/* 025C */ lw     $t9, GOT_text($gp)
/* 0260 */ or     $a0, $s1, $zero
/* 0264 */ addiu  $t9, $t9, %lo(CFForceFieldCon_spawnField)
/* 0268 */ jalr   $t9
/* 026C */ nop
/* 0270 */ lw     $gp, 0x30($sp)
/* 0274 */ lw     $v0, 0x30($s0)
/* 0278 */ addiu  $t2, $v0, -0x1
.L27C:
/* 027C */ bnez   $t2, .L294
/* 0280 */ sw     $t2, 0x30($s0)
/* 0284 */ lwc1   $f4, 0x10($s1)
/* 0288 */ lwc1   $f6, 0x3C($s0)
/* 028C */ sub.s  $f8, $f4, $f6
/* 0290 */ swc1   $f8, 0x10($s1)
.L294:
/* 0294 */ lw     $t4, 0x54($s0)
.L298:
/* 0298 */ bnez   $t4, .L2D8
/* 029C */ nop
/* 02A0 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 02A4 */ sw     $zero, 0x10($sp)
/* 02A8 */ sw     $zero, 0x14($sp)
/* 02AC */ lw     $t5, 0x0($t5)
/* 02B0 */ sw     $zero, 0x18($sp)
/* 02B4 */ or     $a0, $s1, $zero
/* 02B8 */ lw     $t6, 0x0($t5)
/* 02BC */ addiu  $a1, $zero, 0x5B7
/* 02C0 */ addiu  $a2, $zero, 0x7F
/* 02C4 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 02C8 */ addiu  $a3, $s0, 0x54
/* 02CC */ jalr   $t9
/* 02D0 */ nop
/* 02D4 */ lw     $gp, 0x30($sp)
.L2D8:
/* 02D8 */ lw     $t9, GOT_objSetAttack($gp)
/* 02DC */ or     $a0, $s1, $zero
/* 02E0 */ addiu  $a1, $zero, 0x8
/* 02E4 */ addiu  $a2, $zero, 0x1
/* 02E8 */ jalr   $t9
/* 02EC */ or     $a3, $zero, $zero
/* 02F0 */ lw     $gp, 0x30($sp)
/* 02F4 */ or     $a0, $s1, $zero
/* 02F8 */ or     $a1, $s0, $zero
/* 02FC */ lw     $t9, GOT_text($gp)
/* 0300 */ addiu  $t9, $t9, %lo(CFForceFieldCon_drawBolt)
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x30($sp)
.L310:
/* 0310 */ lw     $ra, 0x34($sp)
.L314:
/* 0314 */ lw     $s0, 0x28($sp)
/* 0318 */ lw     $s1, 0x2C($sp)
/* 031C */ jr     $ra
/* 0320 */ addiu  $sp, $sp, 0x38

# export 2
glabel CFForceFieldCon_update
/* 0324 */ lui    $gp, 0x0
/* 0328 */ ori    $gp, $gp, 0x0
/* 032C */ nop
/* 0330 */ addiu  $sp, $sp, -0x48
/* 0334 */ sw     $s0, 0x24($sp)
/* 0338 */ or     $s0, $a0, $zero
/* 033C */ sw     $ra, 0x2C($sp)
/* 0340 */ sw     $gp, 0x28($sp)
/* 0344 */ lw     $t6, 0xB8($s0)
/* 0348 */ sw     $t6, 0x44($sp)
/* 034C */ lw     $v0, 0x54($s0)
/* 0350 */ lw     $v1, 0x48($v0)
/* 0354 */ beql   $v1, $zero, .L470
/* 0358 */ lw     $ra, 0x2C($sp)
/* 035C */ beql   $v1, $zero, .L470
/* 0360 */ lw     $ra, 0x2C($sp)
/* 0364 */ lw     $t9, GOT_objGetSidekick($gp)
/* 0368 */ sw     $v1, 0x40($sp)
/* 036C */ jalr   $t9
/* 0370 */ nop
/* 0374 */ lw     $v0, 0x40($sp)
/* 0378 */ lwc1   $f6, 0xC($s0)
/* 037C */ lw     $t7, 0x44($sp)
/* 0380 */ lwc1   $f4, 0xC($v0)
/* 0384 */ lw     $gp, 0x28($sp)
/* 0388 */ lui    $at, 0x42C8
/* 038C */ sub.s  $f8, $f4, $f6
/* 0390 */ swc1   $f8, 0x3C($sp)
/* 0394 */ lwc1   $f16, 0x10($s0)
/* 0398 */ lwc1   $f10, 0x10($v0)
/* 039C */ sub.s  $f18, $f10, $f16
/* 03A0 */ lwc1   $f10, 0x3C($sp)
/* 03A4 */ swc1   $f18, 0x38($sp)
/* 03A8 */ lwc1   $f6, 0x14($s0)
/* 03AC */ lwc1   $f4, 0x14($v0)
/* 03B0 */ sub.s  $f8, $f4, $f6
/* 03B4 */ swc1   $f8, 0x34($sp)
/* 03B8 */ lh     $t8, 0x4($t7)
/* 03BC */ bnez   $t8, .L400
/* 03C0 */ nop
/* 03C4 */ mtc1   $at, $f0
/* 03C8 */ lwc1   $f18, 0x38($sp)
/* 03CC */ lwc1   $f6, 0x34($sp)
/* 03D0 */ div.s  $f16, $f10, $f0
/* 03D4 */ lw     $t9, GOT_text($gp)
/* 03D8 */ or     $a0, $s0, $zero
/* 03DC */ addiu  $t9, $t9, %lo(CFForceFieldCon_spawnFlash)
/* 03E0 */ div.s  $f4, $f18, $f0
/* 03E4 */ mfc1   $a1, $f16
/* 03E8 */ div.s  $f8, $f6, $f0
/* 03EC */ mfc1   $a2, $f4
/* 03F0 */ mfc1   $a3, $f8
/* 03F4 */ jalr   $t9
/* 03F8 */ nop
/* 03FC */ lw     $gp, 0x28($sp)
.L400:
/* 0400 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0404 */ sw     $zero, 0x10($sp)
/* 0408 */ sw     $zero, 0x14($sp)
/* 040C */ lw     $t9, 0x0($t9)
/* 0410 */ sw     $zero, 0x18($sp)
/* 0414 */ or     $a0, $s0, $zero
/* 0418 */ lw     $t0, 0x0($t9)
/* 041C */ addiu  $a1, $zero, 0x5B8
/* 0420 */ addiu  $a2, $zero, 0x7F
/* 0424 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 0428 */ or     $a3, $zero, $zero
/* 042C */ jalr   $t9
/* 0430 */ nop
/* 0434 */ lw     $gp, 0x28($sp)
/* 0438 */ lui    $at, 0x4220
/* 043C */ mtc1   $at, $f16
/* 0440 */ lw     $t9, GOT_text($gp)
/* 0444 */ lwc1   $f10, 0x34($sp)
/* 0448 */ or     $a0, $s0, $zero
/* 044C */ addiu  $t9, $t9, %lo(CFForceFieldCon_startBolt)
/* 0450 */ lw     $a1, 0x44($sp)
/* 0454 */ lw     $a2, 0x3C($sp)
/* 0458 */ lw     $a3, 0x38($sp)
/* 045C */ swc1   $f16, 0x14($sp)
/* 0460 */ jalr   $t9
/* 0464 */ swc1   $f10, 0x10($sp)
/* 0468 */ lw     $gp, 0x28($sp)
/* 046C */ lw     $ra, 0x2C($sp)
.L470:
/* 0470 */ lw     $s0, 0x24($sp)
/* 0474 */ addiu  $sp, $sp, 0x48
/* 0478 */ jr     $ra
/* 047C */ nop

# export 3
glabel CFForceFieldCon_print
/* 0480 */ sw     $a0, 0x0($sp)
/* 0484 */ sw     $a1, 0x4($sp)
/* 0488 */ sw     $a2, 0x8($sp)
/* 048C */ sw     $a3, 0xC($sp)
/* 0490 */ jr     $ra
/* 0494 */ nop

# export 4
glabel CFForceFieldCon_free
/* 0498 */ lui    $gp, 0x0
/* 049C */ ori    $gp, $gp, 0x0
/* 04A0 */ nop
/* 04A4 */ addiu  $sp, $sp, -0x20
/* 04A8 */ sw     $ra, 0x1C($sp)
/* 04AC */ sw     $gp, 0x18($sp)
/* 04B0 */ sw     $a1, 0x24($sp)
/* 04B4 */ or     $a2, $a0, $zero
/* 04B8 */ lw     $v0, 0xB8($a2)
/* 04BC */ lw     $a1, 0x54($v0)
/* 04C0 */ beqz   $a1, .L4F0
/* 04C4 */ nop
/* 04C8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 04CC */ sw     $a2, 0x20($sp)
/* 04D0 */ or     $a0, $a1, $zero
/* 04D4 */ lw     $t6, 0x0($t6)
/* 04D8 */ lw     $t7, 0x0($t6)
/* 04DC */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lw     $gp, 0x18($sp)
/* 04EC */ lw     $a2, 0x20($sp)
.L4F0:
/* 04F0 */ lw     $t8, GOT_gDLL_expgfx($gp)
/* 04F4 */ or     $a0, $a2, $zero
/* 04F8 */ lw     $t8, 0x0($t8)
/* 04FC */ lw     $t0, 0x0($t8)
/* 0500 */ lw     $t9, 0x18($t0)  # gDLL_expgfx[5]
/* 0504 */ jalr   $t9
/* 0508 */ nop
/* 050C */ lw     $gp, 0x18($sp)
/* 0510 */ lw     $ra, 0x1C($sp)
/* 0514 */ addiu  $sp, $sp, 0x20
/* 0518 */ jr     $ra
/* 051C */ nop

# export 5
glabel CFForceFieldCon_getModelFlags
/* 0520 */ sw     $a0, 0x0($sp)
/* 0524 */ or     $v0, $zero, $zero
/* 0528 */ jr     $ra
/* 052C */ nop

# export 6
glabel CFForceFieldCon_getStateSize
/* 0530 */ sw     $a0, 0x0($sp)
/* 0534 */ sw     $a1, 0x4($sp)
/* 0538 */ addiu  $v0, $zero, 0x58
/* 053C */ jr     $ra
/* 0540 */ nop

# Creates a CFForceField at its own position with its own height; control does it every 20 frames.
glabel CFForceFieldCon_spawnField
/* 0544 */ lui    $gp, 0x0
/* 0548 */ ori    $gp, $gp, 0x0
/* 054C */ nop
/* 0550 */ addiu  $sp, $sp, -0x38
/* 0554 */ sw     $s0, 0x1C($sp)
/* 0558 */ or     $s0, $a0, $zero
/* 055C */ sw     $ra, 0x24($sp)
/* 0560 */ sw     $gp, 0x20($sp)
/* 0564 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0568 */ lw     $v1, 0x4C($s0)
/* 056C */ lw     $t6, 0xB8($s0)
/* 0570 */ addiu  $a0, $zero, 0x20
/* 0574 */ addiu  $a1, $zero, 0x83
/* 0578 */ sw     $v1, 0x30($sp)
/* 057C */ jalr   $t9
/* 0580 */ sw     $t6, 0x2C($sp)
/* 0584 */ lwc1   $f4, 0xC($s0)
/* 0588 */ lw     $gp, 0x20($sp)
/* 058C */ lw     $v1, 0x30($sp)
/* 0590 */ swc1   $f4, 0x8($v0)
/* 0594 */ lwc1   $f6, 0x10($s0)
/* 0598 */ lui    $at, 0x42B4
/* 059C */ mtc1   $at, $f10
/* 05A0 */ swc1   $f6, 0xC($v0)
/* 05A4 */ lwc1   $f8, 0x14($s0)
/* 05A8 */ addiu  $t6, $zero, 0x83
/* 05AC */ or     $a0, $v0, $zero
/* 05B0 */ swc1   $f8, 0x10($v0)
/* 05B4 */ lbu    $t7, 0x4($v1)
/* 05B8 */ addiu  $a1, $zero, 0x5
/* 05BC */ addiu  $a3, $zero, -0x1
/* 05C0 */ sb     $t7, 0x4($v0)
/* 05C4 */ lbu    $t8, 0x5($v1)
/* 05C8 */ sb     $t8, 0x5($v0)
/* 05CC */ lbu    $t9, 0x6($v1)
/* 05D0 */ sb     $t9, 0x6($v0)
/* 05D4 */ lbu    $t0, 0x7($v1)
/* 05D8 */ swc1   $f10, 0x1C($v0)
/* 05DC */ sb     $t0, 0x7($v0)
/* 05E0 */ lw     $t1, 0x2C($sp)
/* 05E4 */ lwc1   $f16, 0x3C($t1)
/* 05E8 */ sh     $t6, 0x0($v0)
/* 05EC */ trunc.w.s $f18, $f16
/* 05F0 */ mfc1   $t5, $f18
/* 05F4 */ nop
/* 05F8 */ sb     $t5, 0x18($v0)
/* 05FC */ lw     $t9, GOT_objSetupObject($gp)
/* 0600 */ lb     $a2, 0xAC($s0)
/* 0604 */ sw     $zero, 0x10($sp)
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lw     $gp, 0x20($sp)
/* 0614 */ lw     $ra, 0x24($sp)
/* 0618 */ lw     $s0, 0x1C($sp)
/* 061C */ addiu  $sp, $sp, 0x38
/* 0620 */ jr     $ra
/* 0624 */ nop

# Clears the bolt timer (0x04) and phase (0x2C).
glabel CFForceFieldCon_resetBolt
/* 0628 */ sh     $zero, 0x4($a0)
/* 062C */ sh     $zero, 0x2C($a0)
/* 0630 */ jr     $ra
/* 0634 */ nop

# On contact: 3 to 9 branches in the direction of the visitor for 50 ticks, with particle 0x35B.
glabel CFForceFieldCon_startBolt
/* 0638 */ lui    $gp, 0x0
/* 063C */ ori    $gp, $gp, 0x0
/* 0640 */ nop
/* 0644 */ addiu  $sp, $sp, -0x48
/* 0648 */ sw     $s0, 0x1C($sp)
/* 064C */ mtc1   $zero, $f0
/* 0650 */ or     $s0, $a1, $zero
/* 0654 */ sw     $ra, 0x24($sp)
/* 0658 */ sw     $gp, 0x20($sp)
/* 065C */ sw     $a0, 0x48($sp)
/* 0660 */ sw     $a2, 0x50($sp)
/* 0664 */ sw     $a3, 0x54($sp)
/* 0668 */ lwc1   $f4, 0x50($sp)
/* 066C */ lwc1   $f6, 0x54($sp)
/* 0670 */ c.eq.s $f4, $f0
/* 0674 */ nop
/* 0678 */ bc1f   .L6A0
/* 067C */ nop
/* 0680 */ c.eq.s $f6, $f0
/* 0684 */ lwc1   $f8, 0x58($sp)
/* 0688 */ bc1f   .L6A0
/* 068C */ nop
/* 0690 */ c.eq.s $f8, $f0
/* 0694 */ nop
/* 0698 */ bc1tl  .L6BC
/* 069C */ lh     $t6, 0x4($s0)
.L6A0:
/* 06A0 */ lw     $t9, GOT_guNormalize($gp)
/* 06A4 */ addiu  $a0, $sp, 0x50
/* 06A8 */ addiu  $a1, $sp, 0x54
/* 06AC */ jalr   $t9
/* 06B0 */ addiu  $a2, $sp, 0x58
/* 06B4 */ lw     $gp, 0x20($sp)
/* 06B8 */ lh     $t6, 0x4($s0)
.L6BC:
/* 06BC */ bnel   $t6, $zero, .L764
/* 06C0 */ lwc1   $f0, 0x5C($sp)
/* 06C4 */ lw     $t9, GOT_mathRnd($gp)
/* 06C8 */ addiu  $a0, $zero, 0x3
/* 06CC */ addiu  $a1, $zero, 0x9
/* 06D0 */ jalr   $t9
/* 06D4 */ nop
/* 06D8 */ lw     $gp, 0x20($sp)
/* 06DC */ sh     $v0, 0x2A($s0)
/* 06E0 */ addiu  $t7, $s0, 0x18
/* 06E4 */ lw     $t9, GOT_text($gp)
/* 06E8 */ sw     $t7, 0x10($sp)
/* 06EC */ lw     $a2, 0x58($sp)
/* 06F0 */ addiu  $t9, $t9, %lo(CFForceFieldCon_vectorToAngles)
/* 06F4 */ lwc1   $f14, 0x54($sp)
/* 06F8 */ lwc1   $f12, 0x50($sp)
/* 06FC */ jalr   $t9
/* 0700 */ addiu  $a3, $s0, 0x6
/* 0704 */ lh     $t8, 0x2A($s0)
/* 0708 */ lw     $gp, 0x20($sp)
/* 070C */ addiu  $v1, $zero, 0x1
/* 0710 */ slti   $at, $t8, 0x2
/* 0714 */ bnez   $at, .L748
/* 0718 */ addiu  $t2, $zero, 0x32
/* 071C */ addiu  $v0, $s0, 0x2
/* 0720 */ lh     $t9, 0x6($s0)
.L724:
/* 0724 */ addiu  $v1, $v1, 0x1
/* 0728 */ addiu  $v0, $v0, 0x2
/* 072C */ sh     $t9, 0x4($v0)
/* 0730 */ lh     $t0, 0x18($s0)
/* 0734 */ sh     $t0, 0x16($v0)
/* 0738 */ lh     $t1, 0x2A($s0)
/* 073C */ slt    $at, $v1, $t1
/* 0740 */ bnel   $at, $zero, .L724
/* 0744 */ lh     $t9, 0x6($s0)
.L748:
/* 0748 */ lh     $t3, 0x2C($s0)
/* 074C */ lwc1   $f0, 0x5C($sp)
/* 0750 */ sh     $t2, 0x4($s0)
/* 0754 */ addiu  $t4, $t3, 0x500
/* 0758 */ sh     $t4, 0x2C($s0)
/* 075C */ swc1   $f0, 0x0($s0)
/* 0760 */ lwc1   $f0, 0x5C($sp)
.L764:
/* 0764 */ lwc1   $f10, 0x50($sp)
/* 0768 */ lwc1   $f18, 0x54($sp)
/* 076C */ lwc1   $f6, 0x58($sp)
/* 0770 */ mul.s  $f16, $f10, $f0
/* 0774 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0778 */ addiu  $t5, $zero, -0x1
/* 077C */ mul.s  $f4, $f18, $f0
/* 0780 */ lw     $t6, 0x0($t6)
/* 0784 */ sw     $t5, 0x10($sp)
/* 0788 */ mul.s  $f8, $f6, $f0
/* 078C */ swc1   $f16, 0x38($sp)
/* 0790 */ sw     $zero, 0x14($sp)
/* 0794 */ lw     $a0, 0x48($sp)
/* 0798 */ swc1   $f4, 0x3C($sp)
/* 079C */ addiu  $a1, $zero, 0x35B
/* 07A0 */ addiu  $a2, $sp, 0x2C
/* 07A4 */ swc1   $f8, 0x40($sp)
/* 07A8 */ lw     $t7, 0x0($t6)
/* 07AC */ or     $a3, $zero, $zero
/* 07B0 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 07B4 */ jalr   $t9
/* 07B8 */ nop
/* 07BC */ lw     $gp, 0x20($sp)
/* 07C0 */ lw     $ra, 0x24($sp)
/* 07C4 */ lw     $s0, 0x1C($sp)
/* 07C8 */ addiu  $sp, $sp, 0x48
/* 07CC */ jr     $ra
/* 07D0 */ nop

# Moves the branches around and emits particle 0x35A along them until the timer is up.
glabel CFForceFieldCon_drawBolt
/* 07D4 */ lui    $gp, 0x0
/* 07D8 */ ori    $gp, $gp, 0x0
/* 07DC */ nop
/* 07E0 */ addiu  $sp, $sp, -0x98
/* 07E4 */ sw     $s5, 0x48($sp)
/* 07E8 */ sw     $s4, 0x44($sp)
/* 07EC */ or     $s4, $a1, $zero
/* 07F0 */ or     $s5, $a0, $zero
/* 07F4 */ sw     $ra, 0x5C($sp)
/* 07F8 */ sw     $fp, 0x58($sp)
/* 07FC */ sw     $gp, 0x54($sp)
/* 0800 */ sw     $s7, 0x50($sp)
/* 0804 */ sw     $s6, 0x4C($sp)
/* 0808 */ sw     $s3, 0x40($sp)
/* 080C */ sw     $s2, 0x3C($sp)
/* 0810 */ sw     $s1, 0x38($sp)
/* 0814 */ sw     $s0, 0x34($sp)
/* 0818 */ sdc1   $f24, 0x28($sp)
/* 081C */ sdc1   $f22, 0x20($sp)
/* 0820 */ sdc1   $f20, 0x18($sp)
/* 0824 */ lh     $v0, 0x4($s4)
/* 0828 */ beql   $v0, $zero, .LABC
/* 082C */ lw     $ra, 0x5C($sp)
/* 0830 */ lw     $at, GOT_D_8008C958($gp)
/* 0834 */ or     $v1, $zero, $zero
/* 0838 */ addiu  $s7, $sp, 0x80
/* 083C */ lwc1   $f4, 0x0($at)
/* 0840 */ lui    $at, 0x3F00
/* 0844 */ mtc1   $at, $f6
/* 0848 */ lui    $at, 0x43D4
/* 084C */ addiu  $s6, $sp, 0x8C
/* 0850 */ mul.s  $f8, $f4, $f6
/* 0854 */ trunc.w.s $f10, $f8
/* 0858 */ mfc1   $t7, $f10
/* 085C */ nop
/* 0860 */ blez   $t7, .LA98
/* 0864 */ sw     $t7, 0x6C($sp)
/* 0868 */ mtc1   $at, $f24
/* 086C */ lui    $at, 0x4414
/* 0870 */ mtc1   $at, $f22
/* 0874 */ lw     $fp, GOT_gDLL_partfx($gp)
/* 0878 */ lh     $v0, 0x4($s4)
.L87C:
/* 087C */ or     $s2, $zero, $zero
/* 0880 */ or     $s0, $s4, $zero
/* 0884 */ sll    $t8, $v0, 1
/* 0888 */ slti   $at, $t8, 0x100
/* 088C */ bnez   $at, .L8A0
/* 0890 */ or     $v0, $t8, $zero
/* 0894 */ addiu  $t9, $zero, 0xFF
/* 0898 */ b      .L8A4
/* 089C */ sh     $t9, 0x84($sp)
.L8A0:
/* 08A0 */ sh     $v0, 0x84($sp)
.L8A4:
/* 08A4 */ lh     $t0, 0x2A($s4)
/* 08A8 */ blezl  $t0, .LA88
/* 08AC */ lw     $t7, 0x6C($sp)
/* 08B0 */ sw     $v1, 0x70($sp)
.L8B4:
/* 08B4 */ lw     $t9, GOT_text($gp)
/* 08B8 */ lh     $a0, 0x6($s0)
/* 08BC */ lh     $a1, 0x18($s0)
/* 08C0 */ addiu  $t9, $t9, %lo(CFForceFieldCon_anglesToVector)
/* 08C4 */ or     $a2, $s6, $zero
/* 08C8 */ jalr   $t9
/* 08CC */ lw     $a3, 0x0($s4)
/* 08D0 */ lw     $t2, 0x0($fp)
/* 08D4 */ addiu  $t1, $zero, -0x1
/* 08D8 */ sw     $t1, 0x10($sp)
/* 08DC */ sw     $zero, 0x14($sp)
/* 08E0 */ lw     $t3, 0x0($t2)
/* 08E4 */ lw     $gp, 0x54($sp)
/* 08E8 */ or     $a0, $s5, $zero
/* 08EC */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 08F0 */ addiu  $a1, $zero, 0x35A
/* 08F4 */ or     $a2, $s7, $zero
/* 08F8 */ jalr   $t9
/* 08FC */ or     $a3, $zero, $zero
/* 0900 */ lh     $t4, 0x2A($s4)
/* 0904 */ ori    $t5, $zero, 0xFFFF
/* 0908 */ lh     $t8, 0x2C($s4)
/* 090C */ div    $zero, $t5, $t4
/* 0910 */ mflo   $t6
/* 0914 */ lw     $gp, 0x54($sp)
/* 0918 */ bnez   $t4, .L924
/* 091C */ nop
/* 0920 */ break  7
.L924:
/* 0924 */ addiu  $at, $zero, -0x1
/* 0928 */ bne    $t4, $at, .L93C
/* 092C */ lui    $at, 0x8000
/* 0930 */ bne    $t5, $at, .L93C
/* 0934 */ nop
/* 0938 */ break  6
.L93C:
/* 093C */ multu  $t6, $s2
/* 0940 */ lw     $t9, GOT_mathSinF($gp)
/* 0944 */ mflo   $t7
/* 0948 */ addu   $s1, $t7, $t8
/* 094C */ sll    $t0, $s1, 16
/* 0950 */ sra    $t1, $t0, 16
/* 0954 */ sll    $a0, $t1, 16
/* 0958 */ sra    $t2, $a0, 16
/* 095C */ or     $s1, $t1, $zero
/* 0960 */ jalr   $t9
/* 0964 */ or     $a0, $t2, $zero
/* 0968 */ lw     $gp, 0x54($sp)
/* 096C */ mov.s  $f20, $f0
/* 0970 */ or     $a0, $zero, $zero
/* 0974 */ lw     $t9, GOT_mathRnd($gp)
/* 0978 */ addiu  $a1, $zero, 0x350
/* 097C */ jalr   $t9
/* 0980 */ nop
/* 0984 */ mtc1   $v0, $f16
/* 0988 */ mul.s  $f4, $f20, $f22
/* 098C */ lw     $gp, 0x54($sp)
/* 0990 */ sll    $a0, $s1, 16
/* 0994 */ sra    $t4, $a0, 16
/* 0998 */ or     $a0, $t4, $zero
/* 099C */ cvt.s.w $f18, $f16
/* 09A0 */ add.s  $f6, $f18, $f4
/* 09A4 */ sub.s  $f8, $f6, $f24
/* 09A8 */ trunc.w.s $f10, $f8
/* 09AC */ mfc1   $s3, $f10
/* 09B0 */ nop
/* 09B4 */ sll    $t9, $s3, 16
/* 09B8 */ sra    $s3, $t9, 16
/* 09BC */ lw     $t9, GOT_mathCosF($gp)
/* 09C0 */ jalr   $t9
/* 09C4 */ nop
/* 09C8 */ lw     $gp, 0x54($sp)
/* 09CC */ mov.s  $f20, $f0
/* 09D0 */ or     $a0, $zero, $zero
/* 09D4 */ lw     $t9, GOT_mathRnd($gp)
/* 09D8 */ addiu  $a1, $zero, 0x350
/* 09DC */ jalr   $t9
/* 09E0 */ nop
/* 09E4 */ mtc1   $s3, $f16
/* 09E8 */ lh     $t6, 0x6($s0)
/* 09EC */ lh     $t9, 0x18($s0)
/* 09F0 */ cvt.s.w $f0, $f16
/* 09F4 */ mtc1   $t6, $f18
/* 09F8 */ mtc1   $v0, $f16
/* 09FC */ lw     $gp, 0x54($sp)
/* 0A00 */ addiu  $s2, $s2, 0x1
/* 0A04 */ cvt.s.w $f4, $f18
/* 0A08 */ addiu  $s0, $s0, 0x2
/* 0A0C */ add.s  $f6, $f0, $f0
/* 0A10 */ cvt.s.w $f18, $f16
/* 0A14 */ add.s  $f8, $f4, $f6
/* 0A18 */ mul.s  $f4, $f20, $f22
/* 0A1C */ trunc.w.s $f10, $f8
/* 0A20 */ add.s  $f6, $f18, $f4
/* 0A24 */ mfc1   $t8, $f10
/* 0A28 */ mtc1   $t9, $f18
/* 0A2C */ sub.s  $f8, $f6, $f24
/* 0A30 */ sh     $t8, 0x4($s0)
/* 0A34 */ cvt.s.w $f4, $f18
/* 0A38 */ trunc.w.s $f10, $f8
/* 0A3C */ mfc1   $t1, $f10
/* 0A40 */ nop
/* 0A44 */ sll    $t2, $t1, 16
/* 0A48 */ sra    $t3, $t2, 16
/* 0A4C */ mtc1   $t3, $f16
/* 0A50 */ nop
/* 0A54 */ cvt.s.w $f2, $f16
/* 0A58 */ add.s  $f6, $f2, $f2
/* 0A5C */ add.s  $f8, $f4, $f6
/* 0A60 */ trunc.w.s $f10, $f8
/* 0A64 */ mfc1   $t4, $f10
/* 0A68 */ nop
/* 0A6C */ sh     $t4, 0x16($s0)
/* 0A70 */ lh     $t6, 0x2A($s4)
/* 0A74 */ slt    $at, $s2, $t6
/* 0A78 */ bnez   $at, .L8B4
/* 0A7C */ nop
/* 0A80 */ lw     $v1, 0x70($sp)
/* 0A84 */ lw     $t7, 0x6C($sp)
.LA88:
/* 0A88 */ addiu  $v1, $v1, 0x1
/* 0A8C */ bnel   $v1, $t7, .L87C
/* 0A90 */ lh     $v0, 0x4($s4)
/* 0A94 */ lh     $v0, 0x4($s4)
.LA98:
/* 0A98 */ lw     $t8, GOT_D_8008C950($gp)
/* 0A9C */ lbu    $t8, 0x0($t8)
/* 0AA0 */ subu   $t0, $v0, $t8
/* 0AA4 */ sh     $t0, 0x4($s4)
/* 0AA8 */ lh     $t1, 0x4($s4)
/* 0AAC */ bgezl  $t1, .LABC
/* 0AB0 */ lw     $ra, 0x5C($sp)
/* 0AB4 */ sh     $zero, 0x4($s4)
/* 0AB8 */ lw     $ra, 0x5C($sp)
.LABC:
/* 0ABC */ ldc1   $f20, 0x18($sp)
/* 0AC0 */ ldc1   $f22, 0x20($sp)
/* 0AC4 */ ldc1   $f24, 0x28($sp)
/* 0AC8 */ lw     $s0, 0x34($sp)
/* 0ACC */ lw     $s1, 0x38($sp)
/* 0AD0 */ lw     $s2, 0x3C($sp)
/* 0AD4 */ lw     $s3, 0x40($sp)
/* 0AD8 */ lw     $s4, 0x44($sp)
/* 0ADC */ lw     $s5, 0x48($sp)
/* 0AE0 */ lw     $s6, 0x4C($sp)
/* 0AE4 */ lw     $s7, 0x50($sp)
/* 0AE8 */ lw     $fp, 0x58($sp)
/* 0AEC */ jr     $ra
/* 0AF0 */ addiu  $sp, $sp, 0x98

# Direction vector to yaw and pitch with arctan2f.
glabel CFForceFieldCon_vectorToAngles
/* 0AF4 */ lui    $gp, 0x0
/* 0AF8 */ ori    $gp, $gp, 0x0
/* 0AFC */ nop
/* 0B00 */ addiu  $sp, $sp, -0x28
/* 0B04 */ sw     $ra, 0x1C($sp)
/* 0B08 */ sw     $gp, 0x18($sp)
/* 0B0C */ swc1   $f12, 0x28($sp)
/* 0B10 */ swc1   $f14, 0x2C($sp)
/* 0B14 */ sw     $a2, 0x30($sp)
/* 0B18 */ sw     $a3, 0x34($sp)
/* 0B1C */ lwc1   $f4, 0x28($sp)
/* 0B20 */ lwc1   $f8, 0x30($sp)
/* 0B24 */ lw     $t9, GOT_sqrtf($gp)
/* 0B28 */ mul.s  $f6, $f4, $f4
/* 0B2C */ nop
/* 0B30 */ mul.s  $f10, $f8, $f8
/* 0B34 */ jalr   $t9
/* 0B38 */ add.s  $f12, $f6, $f10
/* 0B3C */ lw     $gp, 0x18($sp)
/* 0B40 */ swc1   $f0, 0x24($sp)
/* 0B44 */ lwc1   $f12, 0x30($sp)
/* 0B48 */ lw     $t9, GOT_arctan2f($gp)
/* 0B4C */ lwc1   $f14, 0x28($sp)
/* 0B50 */ jalr   $t9
/* 0B54 */ nop
/* 0B58 */ lw     $t6, 0x34($sp)
/* 0B5C */ lw     $gp, 0x18($sp)
/* 0B60 */ sh     $v0, 0x0($t6)
/* 0B64 */ lw     $t9, GOT_arctan2f($gp)
/* 0B68 */ lwc1   $f14, 0x2C($sp)
/* 0B6C */ lwc1   $f12, 0x24($sp)
/* 0B70 */ jalr   $t9
/* 0B74 */ nop
/* 0B78 */ lw     $t7, 0x38($sp)
/* 0B7C */ lw     $gp, 0x18($sp)
/* 0B80 */ sh     $v0, 0x0($t7)
/* 0B84 */ lw     $ra, 0x1C($sp)
/* 0B88 */ jr     $ra
/* 0B8C */ addiu  $sp, $sp, 0x28

# Yaw, pitch and length to a vector; height always positive.
glabel CFForceFieldCon_anglesToVector
/* 0B90 */ lui    $gp, 0x0
/* 0B94 */ ori    $gp, $gp, 0x0
/* 0B98 */ nop
/* 0B9C */ addiu  $sp, $sp, -0x30
/* 0BA0 */ sw     $s0, 0x1C($sp)
/* 0BA4 */ sll    $s0, $a1, 16
/* 0BA8 */ sdc1   $f20, 0x10($sp)
/* 0BAC */ sra    $t6, $s0, 16
/* 0BB0 */ mtc1   $a3, $f20
/* 0BB4 */ or     $s0, $t6, $zero
/* 0BB8 */ sw     $ra, 0x24($sp)
/* 0BBC */ sw     $gp, 0x20($sp)
/* 0BC0 */ sw     $a0, 0x30($sp)
/* 0BC4 */ sw     $a1, 0x34($sp)
/* 0BC8 */ sw     $a2, 0x38($sp)
/* 0BCC */ lw     $t9, GOT_mathSinF($gp)
/* 0BD0 */ sll    $a0, $s0, 16
/* 0BD4 */ sra    $t7, $a0, 16
/* 0BD8 */ jalr   $t9
/* 0BDC */ or     $a0, $t7, $zero
/* 0BE0 */ lw     $gp, 0x20($sp)
/* 0BE4 */ swc1   $f0, 0x2C($sp)
/* 0BE8 */ lh     $a0, 0x32($sp)
/* 0BEC */ lw     $t9, GOT_mathCosF($gp)
/* 0BF0 */ jalr   $t9
/* 0BF4 */ nop
/* 0BF8 */ lwc1   $f4, 0x2C($sp)
/* 0BFC */ lw     $t8, 0x38($sp)
/* 0C00 */ lw     $gp, 0x20($sp)
/* 0C04 */ mul.s  $f6, $f0, $f4
/* 0C08 */ sll    $a0, $s0, 16
/* 0C0C */ sra    $t9, $a0, 16
/* 0C10 */ or     $a0, $t9, $zero
/* 0C14 */ mul.s  $f8, $f6, $f20
/* 0C18 */ swc1   $f8, 0x0($t8)
/* 0C1C */ lw     $t9, GOT_mathCosF($gp)
/* 0C20 */ jalr   $t9
/* 0C24 */ nop
/* 0C28 */ mul.s  $f10, $f0, $f20
/* 0C2C */ mtc1   $zero, $f16
/* 0C30 */ lw     $gp, 0x20($sp)
/* 0C34 */ c.le.s $f16, $f10
/* 0C38 */ nop
/* 0C3C */ bc1f   .LC6C
/* 0C40 */ nop
/* 0C44 */ lw     $t9, GOT_mathCosF($gp)
/* 0C48 */ sll    $a0, $s0, 16
/* 0C4C */ sra    $t0, $a0, 16
/* 0C50 */ jalr   $t9
/* 0C54 */ or     $a0, $t0, $zero
/* 0C58 */ mul.s  $f18, $f0, $f20
/* 0C5C */ lw     $t1, 0x38($sp)
/* 0C60 */ lw     $gp, 0x20($sp)
/* 0C64 */ b      .LC94
/* 0C68 */ swc1   $f18, 0x4($t1)
.LC6C:
/* 0C6C */ lw     $t9, GOT_mathCosF($gp)
/* 0C70 */ sll    $a0, $s0, 16
/* 0C74 */ sra    $t2, $a0, 16
/* 0C78 */ jalr   $t9
/* 0C7C */ or     $a0, $t2, $zero
/* 0C80 */ mul.s  $f4, $f0, $f20
/* 0C84 */ lw     $t3, 0x38($sp)
/* 0C88 */ lw     $gp, 0x20($sp)
/* 0C8C */ neg.s  $f6, $f4
/* 0C90 */ swc1   $f6, 0x4($t3)
.LC94:
/* 0C94 */ lw     $t9, GOT_mathSinF($gp)
/* 0C98 */ sll    $a0, $s0, 16
/* 0C9C */ sra    $t4, $a0, 16
/* 0CA0 */ jalr   $t9
/* 0CA4 */ or     $a0, $t4, $zero
/* 0CA8 */ lw     $gp, 0x20($sp)
/* 0CAC */ swc1   $f0, 0x2C($sp)
/* 0CB0 */ lh     $a0, 0x32($sp)
/* 0CB4 */ lw     $t9, GOT_mathSinF($gp)
/* 0CB8 */ jalr   $t9
/* 0CBC */ nop
/* 0CC0 */ lwc1   $f8, 0x2C($sp)
/* 0CC4 */ lw     $t5, 0x38($sp)
/* 0CC8 */ lw     $gp, 0x20($sp)
/* 0CCC */ mul.s  $f10, $f0, $f8
/* 0CD0 */ nop
/* 0CD4 */ mul.s  $f16, $f10, $f20
/* 0CD8 */ swc1   $f16, 0x8($t5)
/* 0CDC */ lw     $ra, 0x24($sp)
/* 0CE0 */ ldc1   $f20, 0x10($sp)
/* 0CE4 */ lw     $s0, 0x1C($sp)
/* 0CE8 */ jr     $ra
/* 0CEC */ addiu  $sp, $sp, 0x30

# Creates a light flash (LFXEmitter) 100 units along the direction of the contact.
glabel CFForceFieldCon_spawnFlash
/* 0CF0 */ lui    $gp, 0x0
/* 0CF4 */ ori    $gp, $gp, 0x0
/* 0CF8 */ nop
/* 0CFC */ addiu  $sp, $sp, -0x30
/* 0D00 */ sw     $s1, 0x24($sp)
/* 0D04 */ or     $s1, $a0, $zero
/* 0D08 */ sw     $ra, 0x2C($sp)
/* 0D0C */ sw     $gp, 0x28($sp)
/* 0D10 */ sw     $s0, 0x20($sp)
/* 0D14 */ sw     $a1, 0x34($sp)
/* 0D18 */ sw     $a2, 0x38($sp)
/* 0D1C */ sw     $a3, 0x3C($sp)
/* 0D20 */ lw     $t9, GOT_objNewPlacement($gp)
/* 0D24 */ addiu  $a0, $zero, 0x28
/* 0D28 */ addiu  $a1, $zero, 0x263
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x28($sp)
/* 0D38 */ addiu  $v1, $zero, 0xFF
/* 0D3C */ lui    $at, 0x42C8
/* 0D40 */ sb     $v1, 0x6($v0)
/* 0D44 */ sb     $v1, 0x7($v0)
/* 0D48 */ mtc1   $at, $f0
/* 0D4C */ lwc1   $f6, 0x34($sp)
/* 0D50 */ lwc1   $f4, 0xC($s1)
/* 0D54 */ addiu  $t6, $zero, 0x3C
/* 0D58 */ mul.s  $f8, $f6, $f0
/* 0D5C */ addiu  $t7, $zero, 0x19C
/* 0D60 */ or     $s0, $v0, $zero
/* 0D64 */ addiu  $a0, $zero, -0xFA0
/* 0D68 */ addiu  $a1, $zero, 0xFA0
/* 0D6C */ add.s  $f10, $f4, $f8
/* 0D70 */ swc1   $f10, 0x8($v0)
/* 0D74 */ lwc1   $f18, 0x38($sp)
/* 0D78 */ lwc1   $f16, 0x10($s1)
/* 0D7C */ mul.s  $f6, $f18, $f0
/* 0D80 */ add.s  $f4, $f16, $f6
/* 0D84 */ swc1   $f4, 0xC($v0)
/* 0D88 */ lwc1   $f10, 0x3C($sp)
/* 0D8C */ lwc1   $f8, 0x14($s1)
/* 0D90 */ sh     $t6, 0x20($v0)
/* 0D94 */ mul.s  $f18, $f10, $f0
/* 0D98 */ sh     $t7, 0x1E($v0)
/* 0D9C */ add.s  $f16, $f8, $f18
/* 0DA0 */ swc1   $f16, 0x10($v0)
/* 0DA4 */ lw     $t9, GOT_mathRnd($gp)
/* 0DA8 */ jalr   $t9
/* 0DAC */ nop
/* 0DB0 */ lw     $gp, 0x28($sp)
/* 0DB4 */ sh     $v0, 0x18($s0)
/* 0DB8 */ sh     $zero, 0x1A($s0)
/* 0DBC */ lw     $t9, GOT_mathRnd($gp)
/* 0DC0 */ addiu  $a0, $zero, -0xFA0
/* 0DC4 */ addiu  $a1, $zero, 0xFA0
/* 0DC8 */ jalr   $t9
/* 0DCC */ nop
/* 0DD0 */ lw     $gp, 0x28($sp)
/* 0DD4 */ addiu  $t8, $zero, 0x95
/* 0DD8 */ sh     $v0, 0x1C($s0)
/* 0DDC */ sb     $zero, 0x24($s0)
/* 0DE0 */ sh     $t8, 0x22($s0)
/* 0DE4 */ lw     $t9, 0x30($s1)
/* 0DE8 */ lb     $a2, 0xAC($s1)
/* 0DEC */ or     $a0, $s0, $zero
/* 0DF0 */ sw     $t9, 0x10($sp)
/* 0DF4 */ lw     $t9, GOT_objSetupObject($gp)
/* 0DF8 */ addiu  $a1, $zero, 0x1
/* 0DFC */ addiu  $a3, $zero, -0x1
/* 0E00 */ jalr   $t9
/* 0E04 */ nop
/* 0E08 */ lw     $gp, 0x28($sp)
/* 0E0C */ lw     $ra, 0x2C($sp)
/* 0E10 */ lw     $s0, 0x20($sp)
/* 0E14 */ lw     $s1, 0x24($sp)
/* 0E18 */ jr     $ra
/* 0E1C */ addiu  $sp, $sp, 0x30

dll_rodata
ro_0:
    .asciz " Side %x ObHit %x Romdef %i"
    .balign 4
    .asciz " Creating Light "
    .balign 4
