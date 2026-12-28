# DLL 255 (id 0x802E): projball (objects: projball)
# text 0xD20, rodata 0x0, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   projball_ctor
dll_dtor   projball_dtor
dll_export projball_setup  # 0
dll_export projball_control  # 1
dll_export projball_update  # 2
dll_export projball_print  # 3
dll_export projball_free  # 4
dll_export projball_getModelFlags  # 5
dll_export projball_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import envLightFxStart, 0x14
got_import vec3fLength, 0x18
got_import D_8008C958, 0x1C
got_import objSetAttack, 0x20
got_import gDLL_amsfx, 0x24
got_import gDLL_waterfx, 0x28
got_import objClearAttack, 0x2C
got_import objFreeObject, 0x30
got_import D_8008C950, 0x34
got_import gDLL_partfx, 0x38
got_import hitTrackHeightNearest, 0x3C
got_import mathSinF, 0x40
got_import mathCosF, 0x44
got_import gDLL_modgfx, 0x48
got_import gDLL_expgfx, 0x4C
got_import arctan2f, 0x50
got_import sqrtf, 0x54
dll_gp_relocs
    .word projball_setup
    .word projball_control
    .word projball_update
    .word projball_free
    .word projball_homeOnTarget
dll_data_relocs
dll_got_end

dll_text

glabel projball_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel projball_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel projball_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x38
/* 0028 */ sw     $s0, 0x20($sp)
/* 002C */ or     $s0, $a0, $zero
/* 0030 */ sw     $ra, 0x2C($sp)
/* 0034 */ sw     $gp, 0x28($sp)
/* 0038 */ sw     $s1, 0x24($sp)
/* 003C */ sw     $a1, 0x3C($sp)
/* 0040 */ sw     $a2, 0x40($sp)
/* 0044 */ lw     $t9, GOT_mathRnd($gp)
/* 0048 */ lw     $t6, 0x4C($s0)
/* 004C */ lw     $s1, 0xB8($s0)
/* 0050 */ addiu  $a0, $zero, 0x258
/* 0054 */ addiu  $a1, $zero, 0x384
/* 0058 */ jalr   $t9
/* 005C */ sw     $t6, 0x30($sp)
/* 0060 */ lw     $gp, 0x28($sp)
/* 0064 */ sh     $v0, 0x34($s1)
/* 0068 */ addiu  $a0, $zero, -0x258
/* 006C */ lw     $t9, GOT_mathRnd($gp)
/* 0070 */ addiu  $a1, $zero, 0x258
/* 0074 */ jalr   $t9
/* 0078 */ nop
/* 007C */ lw     $gp, 0x28($sp)
/* 0080 */ sh     $v0, 0x36($s1)
/* 0084 */ lw     $t7, 0x30($sp)
/* 0088 */ addiu  $at, $zero, 0x1
/* 008C */ or     $a0, $s0, $zero
/* 0090 */ lb     $v1, 0x19($t7)
/* 0094 */ or     $a1, $s0, $zero
/* 0098 */ addiu  $a2, $zero, 0x203
/* 009C */ bnel   $v1, $at, .LC4
/* 00A0 */ addiu  $at, $zero, 0x2
/* 00A4 */ lw     $t9, GOT_envLightFxStart($gp)
/* 00A8 */ or     $a3, $zero, $zero
/* 00AC */ sw     $zero, 0x10($sp)
/* 00B0 */ jalr   $t9
/* 00B4 */ sw     $zero, 0x14($sp)
/* 00B8 */ b      .L144
/* 00BC */ lw     $gp, 0x28($sp)
/* 00C0 */ addiu  $at, $zero, 0x2
.LC4:
/* 00C4 */ bne    $v1, $at, .LF0
/* 00C8 */ or     $a0, $s0, $zero
/* 00CC */ lw     $t9, GOT_envLightFxStart($gp)
/* 00D0 */ or     $a1, $s0, $zero
/* 00D4 */ addiu  $a2, $zero, 0x204
/* 00D8 */ or     $a3, $zero, $zero
/* 00DC */ sw     $zero, 0x10($sp)
/* 00E0 */ jalr   $t9
/* 00E4 */ sw     $zero, 0x14($sp)
/* 00E8 */ b      .L144
/* 00EC */ lw     $gp, 0x28($sp)
.LF0:
/* 00F0 */ addiu  $at, $zero, 0x3
/* 00F4 */ bne    $v1, $at, .L124
/* 00F8 */ or     $a0, $s0, $zero
/* 00FC */ lw     $t9, GOT_envLightFxStart($gp)
/* 0100 */ or     $a0, $s0, $zero
/* 0104 */ or     $a1, $s0, $zero
/* 0108 */ addiu  $a2, $zero, 0x204
/* 010C */ or     $a3, $zero, $zero
/* 0110 */ sw     $zero, 0x10($sp)
/* 0114 */ jalr   $t9
/* 0118 */ sw     $zero, 0x14($sp)
/* 011C */ b      .L144
/* 0120 */ lw     $gp, 0x28($sp)
.L124:
/* 0124 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0128 */ or     $a1, $s0, $zero
/* 012C */ addiu  $a2, $zero, 0x201
/* 0130 */ or     $a3, $zero, $zero
/* 0134 */ sw     $zero, 0x10($sp)
/* 0138 */ jalr   $t9
/* 013C */ sw     $zero, 0x14($sp)
/* 0140 */ lw     $gp, 0x28($sp)
.L144:
/* 0144 */ lw     $t8, 0x30($sp)
/* 0148 */ addiu  $t2, $zero, 0x1
/* 014C */ lh     $t9, 0x1A($t8)
/* 0150 */ beql   $t9, $zero, .L168
/* 0154 */ lw     $v0, 0x54($s0)
/* 0158 */ lbu    $t0, 0x3E($s1)
/* 015C */ ori    $t1, $t0, 0x4
/* 0160 */ sb     $t1, 0x3E($s1)
/* 0164 */ lw     $v0, 0x54($s0)
.L168:
/* 0168 */ beql   $v0, $zero, .L178
/* 016C */ lw     $ra, 0x2C($sp)
/* 0170 */ sb     $t2, 0xA1($v0)
/* 0174 */ lw     $ra, 0x2C($sp)
.L178:
/* 0178 */ lw     $s0, 0x20($sp)
/* 017C */ lw     $s1, 0x24($sp)
/* 0180 */ jr     $ra
/* 0184 */ addiu  $sp, $sp, 0x38

# export 1
glabel projball_control
/* 0188 */ lui    $gp, 0x0
/* 018C */ ori    $gp, $gp, 0x0
/* 0190 */ nop
/* 0194 */ addiu  $sp, $sp, -0x70
/* 0198 */ sw     $s0, 0x28($sp)
/* 019C */ or     $s0, $a0, $zero
/* 01A0 */ sw     $ra, 0x34($sp)
/* 01A4 */ sw     $gp, 0x30($sp)
/* 01A8 */ sw     $s1, 0x2C($sp)
/* 01AC */ lw     $t6, 0xE0($s0)
/* 01B0 */ lw     $s1, 0xB8($s0)
/* 01B4 */ mtc1   $zero, $f4
/* 01B8 */ sw     $t6, 0x68($sp)
/* 01BC */ lwc1   $f2, 0x18($s1)
/* 01C0 */ lw     $v1, 0x4C($s0)
/* 01C4 */ c.eq.s $f4, $f2
/* 01C8 */ nop
/* 01CC */ bc1f   .L204
/* 01D0 */ nop
/* 01D4 */ lw     $t9, GOT_vec3fLength($gp)
/* 01D8 */ addiu  $a0, $s0, 0x24
/* 01DC */ sw     $v1, 0x64($sp)
/* 01E0 */ jalr   $t9
/* 01E4 */ nop
/* 01E8 */ lui    $at, 0x4270
/* 01EC */ mtc1   $at, $f6
/* 01F0 */ lw     $gp, 0x30($sp)
/* 01F4 */ lw     $v1, 0x64($sp)
/* 01F8 */ div.s  $f8, $f6, $f0
/* 01FC */ lwc1   $f2, 0x18($s1)
/* 0200 */ swc1   $f8, 0x14($s1)
.L204:
/* 0204 */ lw     $at, GOT_D_8008C958($gp)
/* 0208 */ lwc1   $f18, 0x14($s1)
/* 020C */ or     $a0, $s0, $zero
/* 0210 */ lwc1   $f10, 0x0($at)
/* 0214 */ add.s  $f16, $f2, $f10
/* 0218 */ swc1   $f16, 0x18($s1)
/* 021C */ lwc1   $f4, 0x18($s1)
/* 0220 */ c.lt.s $f18, $f4
/* 0224 */ nop
/* 0228 */ bc1fl  .L268
/* 022C */ mtc1   $zero, $f0
/* 0230 */ lb     $t7, 0x19($v1)
/* 0234 */ addiu  $a2, $zero, 0x1
/* 0238 */ beqz   $t7, .L248
/* 023C */ nop
/* 0240 */ b      .L248
/* 0244 */ addiu  $a2, $zero, 0x3
.L248:
/* 0248 */ lw     $t9, GOT_objSetAttack($gp)
/* 024C */ addiu  $a1, $zero, 0xF
/* 0250 */ or     $a3, $zero, $zero
/* 0254 */ jalr   $t9
/* 0258 */ sw     $v1, 0x64($sp)
/* 025C */ lw     $gp, 0x30($sp)
/* 0260 */ lw     $v1, 0x64($sp)
/* 0264 */ mtc1   $zero, $f0
.L268:
/* 0268 */ nop
/* 026C */ swc1   $f0, 0x58($sp)
/* 0270 */ swc1   $f0, 0x5C($sp)
/* 0274 */ swc1   $f0, 0x60($sp)
/* 0278 */ lb     $t8, 0x19($v1)
/* 027C */ mtc1   $t8, $f6
/* 0280 */ nop
/* 0284 */ cvt.s.w $f8, $f6
/* 0288 */ swc1   $f8, 0x54($sp)
/* 028C */ lbu    $v0, 0x3E($s1)
/* 0290 */ andi   $t9, $v0, 0x1
/* 0294 */ bnel   $t9, $zero, .L2C0
/* 0298 */ lw     $v0, 0x54($s0)
/* 029C */ lwc1   $f10, 0xC($s0)
/* 02A0 */ ori    $t0, $v0, 0x1
/* 02A4 */ swc1   $f10, 0x8($s1)
/* 02A8 */ lwc1   $f16, 0x10($s0)
/* 02AC */ swc1   $f16, 0xC($s1)
/* 02B0 */ lwc1   $f18, 0x14($s0)
/* 02B4 */ sb     $t0, 0x3E($s1)
/* 02B8 */ swc1   $f18, 0x10($s1)
/* 02BC */ lw     $v0, 0x54($s0)
.L2C0:
/* 02C0 */ lb     $t1, 0x9D($v0)
/* 02C4 */ beql   $t1, $zero, .L3C8
/* 02C8 */ lh     $t4, 0x3A($s1)
/* 02CC */ lb     $t2, 0x9C($v0)
/* 02D0 */ addiu  $at, $zero, 0xE
/* 02D4 */ beq    $t2, $at, .L318
/* 02D8 */ nop
/* 02DC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 02E0 */ sw     $zero, 0x10($sp)
/* 02E4 */ sw     $zero, 0x14($sp)
/* 02E8 */ lw     $t3, 0x0($t3)
/* 02EC */ sw     $zero, 0x18($sp)
/* 02F0 */ or     $a0, $s0, $zero
/* 02F4 */ lw     $t4, 0x0($t3)
/* 02F8 */ addiu  $a1, $zero, 0x6C3
/* 02FC */ addiu  $a2, $zero, 0x7F
/* 0300 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0304 */ or     $a3, $zero, $zero
/* 0308 */ jalr   $t9
/* 030C */ nop
/* 0310 */ b      .L3B8
/* 0314 */ lw     $gp, 0x30($sp)
.L318:
/* 0318 */ lw     $t5, GOT_gDLL_amsfx($gp)
/* 031C */ sw     $zero, 0x10($sp)
/* 0320 */ sw     $zero, 0x14($sp)
/* 0324 */ lw     $t5, 0x0($t5)
/* 0328 */ sw     $zero, 0x18($sp)
/* 032C */ or     $a0, $s0, $zero
/* 0330 */ lw     $t6, 0x0($t5)
/* 0334 */ addiu  $a1, $zero, 0xB62
/* 0338 */ addiu  $a2, $zero, 0x7F
/* 033C */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 0340 */ or     $a3, $zero, $zero
/* 0344 */ jalr   $t9
/* 0348 */ nop
/* 034C */ lw     $gp, 0x30($sp)
/* 0350 */ lwc1   $f12, 0xC($s0)
/* 0354 */ lwc1   $f14, 0x10($s0)
/* 0358 */ lw     $t7, GOT_gDLL_waterfx($gp)
/* 035C */ lw     $a2, 0x14($s0)
/* 0360 */ addiu  $a3, $zero, 0x0
/* 0364 */ lw     $t7, 0x0($t7)
/* 0368 */ lw     $t8, 0x0($t7)
/* 036C */ lw     $t9, 0x10($t8)  # gDLL_waterfx[3]
/* 0370 */ jalr   $t9
/* 0374 */ nop
/* 0378 */ lw     $gp, 0x30($sp)
/* 037C */ mtc1   $zero, $f4
/* 0380 */ lwc1   $f12, 0xC($s0)
/* 0384 */ lw     $t1, GOT_gDLL_waterfx($gp)
/* 0388 */ lwc1   $f14, 0x10($s0)
/* 038C */ lw     $a2, 0x14($s0)
/* 0390 */ lw     $t1, 0x0($t1)
/* 0394 */ lh     $a3, 0x0($s0)
/* 0398 */ addiu  $t0, $zero, 0x2
/* 039C */ sw     $t0, 0x14($sp)
/* 03A0 */ swc1   $f4, 0x10($sp)
/* 03A4 */ lw     $t2, 0x0($t1)
/* 03A8 */ lw     $t9, 0x14($t2)  # gDLL_waterfx[4]
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ lw     $gp, 0x30($sp)
.L3B8:
/* 03B8 */ addiu  $t3, $zero, 0x32
/* 03BC */ mtc1   $zero, $f0
/* 03C0 */ sh     $t3, 0x3A($s1)
/* 03C4 */ lh     $t4, 0x3A($s1)
.L3C8:
/* 03C8 */ beql   $t4, $zero, .L464
/* 03CC */ lwc1   $f6, 0xC($s0)
/* 03D0 */ lbu    $t5, 0x3E($s1)
/* 03D4 */ or     $a0, $s0, $zero
/* 03D8 */ or     $a1, $s0, $zero
/* 03DC */ andi   $t6, $t5, 0x2
/* 03E0 */ bnez   $t6, .L410
/* 03E4 */ addiu  $a2, $zero, 0x1
/* 03E8 */ lw     $t9, GOT_envLightFxStart($gp)
/* 03EC */ or     $a3, $zero, $zero
/* 03F0 */ sw     $zero, 0x10($sp)
/* 03F4 */ jalr   $t9
/* 03F8 */ sw     $zero, 0x14($sp)
/* 03FC */ lbu    $t7, 0x3E($s1)
/* 0400 */ lw     $gp, 0x30($sp)
/* 0404 */ mtc1   $zero, $f0
/* 0408 */ ori    $t8, $t7, 0x2
/* 040C */ sb     $t8, 0x3E($s1)
.L410:
/* 0410 */ swc1   $f0, 0x24($s0)
/* 0414 */ swc1   $f0, 0x28($s0)
/* 0418 */ swc1   $f0, 0x2C($s0)
/* 041C */ lw     $t9, GOT_objClearAttack($gp)
/* 0420 */ or     $a0, $s0, $zero
/* 0424 */ jalr   $t9
/* 0428 */ nop
/* 042C */ lh     $t0, 0x3A($s1)
/* 0430 */ lw     $gp, 0x30($sp)
/* 0434 */ addiu  $t1, $t0, -0x1
/* 0438 */ sh     $t1, 0x3A($s1)
/* 043C */ lh     $t2, 0x3A($s1)
/* 0440 */ bgtzl  $t2, .L7CC
/* 0444 */ lw     $ra, 0x34($sp)
/* 0448 */ lw     $t9, GOT_objFreeObject($gp)
/* 044C */ or     $a0, $s0, $zero
/* 0450 */ jalr   $t9
/* 0454 */ nop
/* 0458 */ b      .L7C8
/* 045C */ lw     $gp, 0x30($sp)
/* 0460 */ lwc1   $f6, 0xC($s0)
.L464:
/* 0464 */ lwc1   $f8, 0x10($s0)
/* 0468 */ lwc1   $f10, 0x14($s0)
/* 046C */ lw     $v0, GOT_D_8008C950($gp)
/* 0470 */ swc1   $f6, 0x80($s0)
/* 0474 */ swc1   $f8, 0x84($s0)
/* 0478 */ swc1   $f10, 0x88($s0)
/* 047C */ lh     $t9, 0x36($s1)
/* 0480 */ lbu    $t3, 0x0($v0)
/* 0484 */ lh     $t5, 0x0($s0)
/* 0488 */ lh     $t1, 0x4($s0)
/* 048C */ multu  $t9, $t3
/* 0490 */ lw     $t3, GOT_gDLL_partfx($gp)
/* 0494 */ addiu  $t9, $zero, -0x1
/* 0498 */ or     $a0, $s0, $zero
/* 049C */ addiu  $a1, $zero, 0x514
/* 04A0 */ addiu  $a2, $sp, 0x4C
/* 04A4 */ addiu  $a3, $zero, 0x4
/* 04A8 */ mflo   $t4
/* 04AC */ addu   $t6, $t5, $t4
/* 04B0 */ sh     $t6, 0x0($s0)
/* 04B4 */ lh     $t7, 0x34($s1)
/* 04B8 */ lbu    $t8, 0x0($v0)
/* 04BC */ multu  $t7, $t8
/* 04C0 */ mflo   $t0
/* 04C4 */ addu   $t2, $t1, $t0
/* 04C8 */ sh     $t2, 0x4($s0)
/* 04CC */ lw     $t3, 0x0($t3)
/* 04D0 */ sw     $zero, 0x14($sp)
/* 04D4 */ sw     $t9, 0x10($sp)
/* 04D8 */ lw     $t5, 0x0($t3)
/* 04DC */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 04E0 */ jalr   $t9
/* 04E4 */ nop
/* 04E8 */ lw     $gp, 0x30($sp)
/* 04EC */ lh     $t4, 0x38($s1)
/* 04F0 */ lw     $t6, GOT_D_8008C950($gp)
/* 04F4 */ lbu    $t6, 0x0($t6)
/* 04F8 */ subu   $t7, $t4, $t6
/* 04FC */ sh     $t7, 0x38($s1)
/* 0500 */ lh     $t8, 0x38($s1)
/* 0504 */ bgtzl  $t8, .L5C0
/* 0508 */ lw     $t0, 0x68($sp)
/* 050C */ lw     $t0, GOT_gDLL_partfx($gp)
/* 0510 */ addiu  $t1, $zero, -0x1
/* 0514 */ sw     $t1, 0x10($sp)
/* 0518 */ lw     $t0, 0x0($t0)
/* 051C */ sw     $zero, 0x14($sp)
/* 0520 */ or     $a0, $s0, $zero
/* 0524 */ lw     $t2, 0x0($t0)
/* 0528 */ addiu  $a1, $zero, 0x515
/* 052C */ addiu  $a2, $sp, 0x4C
/* 0530 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0534 */ addiu  $a3, $zero, 0x4
/* 0538 */ jalr   $t9
/* 053C */ nop
/* 0540 */ lw     $gp, 0x30($sp)
/* 0544 */ addiu  $t3, $zero, -0x1
/* 0548 */ sw     $t3, 0x10($sp)
/* 054C */ lw     $t5, GOT_gDLL_partfx($gp)
/* 0550 */ sw     $zero, 0x14($sp)
/* 0554 */ or     $a0, $s0, $zero
/* 0558 */ lw     $t5, 0x0($t5)
/* 055C */ addiu  $a1, $zero, 0x516
/* 0560 */ addiu  $a2, $sp, 0x4C
/* 0564 */ lw     $t4, 0x0($t5)
/* 0568 */ addiu  $a3, $zero, 0x4
/* 056C */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0570 */ jalr   $t9
/* 0574 */ nop
/* 0578 */ lw     $gp, 0x30($sp)
/* 057C */ addiu  $t6, $zero, -0x1
/* 0580 */ sw     $t6, 0x10($sp)
/* 0584 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0588 */ sw     $zero, 0x14($sp)
/* 058C */ or     $a0, $s0, $zero
/* 0590 */ lw     $t7, 0x0($t7)
/* 0594 */ addiu  $a1, $zero, 0x518
/* 0598 */ addiu  $a2, $sp, 0x4C
/* 059C */ lw     $t8, 0x0($t7)
/* 05A0 */ addiu  $a3, $zero, 0x4
/* 05A4 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $gp, 0x30($sp)
/* 05B4 */ addiu  $t1, $zero, 0x32
/* 05B8 */ sh     $t1, 0x38($s1)
/* 05BC */ lw     $t0, 0x68($sp)
.L5C0:
/* 05C0 */ beqz   $t0, .L5FC
/* 05C4 */ nop
/* 05C8 */ lhu    $t2, 0xB0($t0)
/* 05CC */ andi   $t3, $t2, 0x40
/* 05D0 */ beqz   $t3, .L5E0
/* 05D4 */ nop
/* 05D8 */ b      .L5FC
/* 05DC */ sw     $zero, 0xE0($s0)
.L5E0:
/* 05E0 */ lw     $t9, GOT_text($gp)
/* 05E4 */ or     $a0, $s0, $zero
/* 05E8 */ or     $a1, $s1, $zero
/* 05EC */ addiu  $t9, $t9, %lo(projball_homeOnTarget)
/* 05F0 */ jalr   $t9
/* 05F4 */ lw     $a2, 0x68($sp)
/* 05F8 */ lw     $gp, 0x30($sp)
.L5FC:
/* 05FC */ lw     $at, GOT_D_8008C958($gp)
/* 0600 */ lwc1   $f16, 0x24($s0)
/* 0604 */ lwc1   $f6, 0x8($s1)
/* 0608 */ lwc1   $f18, 0x0($at)
/* 060C */ lw     $at, GOT_D_8008C958($gp)
/* 0610 */ lw     $t4, GOT_D_8008C950($gp)
/* 0614 */ mul.s  $f4, $f16, $f18
/* 0618 */ lhu    $t5, 0x3C($s1)
/* 061C */ lbu    $t8, 0x3E($s1)
/* 0620 */ andi   $t9, $t8, 0x4
/* 0624 */ add.s  $f8, $f6, $f4
/* 0628 */ lwc1   $f6, 0xC($s1)
/* 062C */ swc1   $f8, 0x8($s1)
/* 0630 */ lwc1   $f10, 0x28($s0)
/* 0634 */ lwc1   $f16, 0x0($at)
/* 0638 */ lw     $at, GOT_D_8008C958($gp)
/* 063C */ mul.s  $f18, $f10, $f16
/* 0640 */ add.s  $f4, $f6, $f18
/* 0644 */ lwc1   $f6, 0x10($s1)
/* 0648 */ swc1   $f4, 0xC($s1)
/* 064C */ lwc1   $f8, 0x2C($s0)
/* 0650 */ lwc1   $f10, 0x0($at)
/* 0654 */ mul.s  $f16, $f8, $f10
/* 0658 */ add.s  $f18, $f6, $f16
/* 065C */ swc1   $f18, 0x10($s1)
/* 0660 */ lbu    $t4, 0x0($t4)
/* 0664 */ sll    $t6, $t4, 2
/* 0668 */ subu   $t6, $t6, $t4
/* 066C */ sll    $t6, $t6, 4
/* 0670 */ subu   $t6, $t6, $t4
/* 0674 */ sll    $t6, $t6, 3
/* 0678 */ subu   $t6, $t6, $t4
/* 067C */ sll    $t6, $t6, 2
/* 0680 */ addu   $t7, $t5, $t6
/* 0684 */ beqz   $t9, .L720
/* 0688 */ sh     $t7, 0x3C($s1)
/* 068C */ lw     $at, GOT_D_8008C958($gp)
/* 0690 */ lwc1   $f4, 0xC($s1)
/* 0694 */ lw     $a1, 0x8($s1)
/* 0698 */ lwc1   $f0, 0x0($at)
/* 069C */ lw     $a3, 0x10($s1)
/* 06A0 */ addiu  $t1, $sp, 0x48
/* 06A4 */ add.s  $f8, $f0, $f0
/* 06A8 */ or     $a0, $s0, $zero
/* 06AC */ sub.s  $f10, $f4, $f8
/* 06B0 */ swc1   $f10, 0xC($s1)
/* 06B4 */ lw     $t9, GOT_hitTrackHeightNearest($gp)
/* 06B8 */ lw     $a2, 0xC($s1)
/* 06BC */ sw     $zero, 0x14($sp)
/* 06C0 */ jalr   $t9
/* 06C4 */ sw     $t1, 0x10($sp)
/* 06C8 */ bnez   $v0, .L720
/* 06CC */ lw     $gp, 0x30($sp)
/* 06D0 */ lui    $at, 0x4120
/* 06D4 */ lwc1   $f0, 0x48($sp)
/* 06D8 */ mtc1   $at, $f6
/* 06DC */ mtc1   $zero, $f16
/* 06E0 */ lui    $at, 0xC170
/* 06E4 */ sub.s  $f0, $f0, $f6
/* 06E8 */ c.lt.s $f0, $f16
/* 06EC */ swc1   $f0, 0x48($sp)
/* 06F0 */ bc1fl  .L724
/* 06F4 */ lwc1   $f6, 0x8($s1)
/* 06F8 */ mtc1   $at, $f18
/* 06FC */ swc1   $f0, 0x48($sp)
/* 0700 */ lwc1   $f8, 0x48($sp)
/* 0704 */ c.lt.s $f18, $f0
/* 0708 */ nop
/* 070C */ bc1fl  .L724
/* 0710 */ lwc1   $f6, 0x8($s1)
/* 0714 */ lwc1   $f4, 0xC($s1)
/* 0718 */ sub.s  $f10, $f4, $f8
/* 071C */ swc1   $f10, 0xC($s1)
.L720:
/* 0720 */ lwc1   $f6, 0x8($s1)
.L724:
/* 0724 */ swc1   $f6, 0xC($s0)
/* 0728 */ lwc1   $f16, 0xC($s1)
/* 072C */ swc1   $f16, 0x10($s0)
/* 0730 */ lwc1   $f18, 0x10($s1)
/* 0734 */ swc1   $f18, 0x14($s0)
/* 0738 */ lw     $t0, 0x68($sp)
/* 073C */ beqz   $t0, .L79C
/* 0740 */ nop
/* 0744 */ lw     $t9, GOT_mathSinF($gp)
/* 0748 */ lh     $a0, 0x3C($s1)
/* 074C */ jalr   $t9
/* 0750 */ nop
/* 0754 */ lui    $at, 0x4100
/* 0758 */ mtc1   $at, $f8
/* 075C */ lwc1   $f4, 0xC($s0)
/* 0760 */ lw     $gp, 0x30($sp)
/* 0764 */ mul.s  $f10, $f0, $f8
/* 0768 */ add.s  $f6, $f4, $f10
/* 076C */ swc1   $f6, 0xC($s0)
/* 0770 */ lw     $t9, GOT_mathCosF($gp)
/* 0774 */ lh     $a0, 0x3C($s1)
/* 0778 */ jalr   $t9
/* 077C */ nop
/* 0780 */ lui    $at, 0x4100
/* 0784 */ mtc1   $at, $f18
/* 0788 */ lwc1   $f16, 0x14($s0)
/* 078C */ lw     $gp, 0x30($sp)
/* 0790 */ mul.s  $f8, $f0, $f18
/* 0794 */ add.s  $f4, $f16, $f8
/* 0798 */ swc1   $f4, 0x14($s0)
.L79C:
/* 079C */ lw     $t3, GOT_D_8008C950($gp)
/* 07A0 */ lw     $t2, 0xDC($s0)
/* 07A4 */ lbu    $t3, 0x0($t3)
/* 07A8 */ subu   $t4, $t2, $t3
/* 07AC */ bgez   $t4, .L7C8
/* 07B0 */ sw     $t4, 0xDC($s0)
/* 07B4 */ lw     $t9, GOT_objFreeObject($gp)
/* 07B8 */ or     $a0, $s0, $zero
/* 07BC */ jalr   $t9
/* 07C0 */ nop
/* 07C4 */ lw     $gp, 0x30($sp)
.L7C8:
/* 07C8 */ lw     $ra, 0x34($sp)
.L7CC:
/* 07CC */ lw     $s0, 0x28($sp)
/* 07D0 */ lw     $s1, 0x2C($sp)
/* 07D4 */ jr     $ra
/* 07D8 */ addiu  $sp, $sp, 0x70

# export 2
glabel projball_update
/* 07DC */ lui    $gp, 0x0
/* 07E0 */ ori    $gp, $gp, 0x0
/* 07E4 */ nop
/* 07E8 */ addiu  $sp, $sp, -0x48
/* 07EC */ mtc1   $zero, $f0
/* 07F0 */ sw     $ra, 0x24($sp)
/* 07F4 */ sw     $gp, 0x20($sp)
/* 07F8 */ lw     $t6, 0xB8($a0)
/* 07FC */ sw     $t6, 0x44($sp)
/* 0800 */ lw     $v0, 0x4C($a0)
/* 0804 */ swc1   $f0, 0x38($sp)
/* 0808 */ swc1   $f0, 0x3C($sp)
/* 080C */ swc1   $f0, 0x40($sp)
/* 0810 */ lb     $t7, 0x19($v0)
/* 0814 */ mtc1   $t7, $f4
/* 0818 */ nop
/* 081C */ cvt.s.w $f6, $f4
/* 0820 */ swc1   $f6, 0x34($sp)
/* 0824 */ lw     $t8, 0x54($a0)
/* 0828 */ lw     $t9, 0x48($t8)
/* 082C */ beql   $t9, $zero, .L8EC
/* 0830 */ lw     $ra, 0x24($sp)
/* 0834 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 0838 */ addiu  $t0, $zero, -0x1
/* 083C */ sw     $t0, 0x10($sp)
/* 0840 */ lw     $t1, 0x0($t1)
/* 0844 */ sw     $zero, 0x14($sp)
/* 0848 */ sw     $a0, 0x48($sp)
/* 084C */ lw     $t2, 0x0($t1)
/* 0850 */ addiu  $a1, $zero, 0x517
/* 0854 */ addiu  $a2, $sp, 0x2C
/* 0858 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 085C */ addiu  $a3, $zero, 0x1
/* 0860 */ jalr   $t9
/* 0864 */ nop
/* 0868 */ lw     $gp, 0x20($sp)
/* 086C */ addiu  $t3, $zero, -0x1
/* 0870 */ sw     $t3, 0x10($sp)
/* 0874 */ lw     $t4, GOT_gDLL_partfx($gp)
/* 0878 */ sw     $zero, 0x14($sp)
/* 087C */ lw     $a0, 0x48($sp)
/* 0880 */ lw     $t4, 0x0($t4)
/* 0884 */ addiu  $a1, $zero, 0x517
/* 0888 */ addiu  $a2, $sp, 0x2C
/* 088C */ lw     $t5, 0x0($t4)
/* 0890 */ addiu  $a3, $zero, 0x1
/* 0894 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 0898 */ jalr   $t9
/* 089C */ nop
/* 08A0 */ lw     $gp, 0x20($sp)
/* 08A4 */ addiu  $t6, $zero, -0x1
/* 08A8 */ sw     $t6, 0x10($sp)
/* 08AC */ lw     $t7, GOT_gDLL_partfx($gp)
/* 08B0 */ sw     $zero, 0x14($sp)
/* 08B4 */ lw     $a0, 0x48($sp)
/* 08B8 */ lw     $t7, 0x0($t7)
/* 08BC */ addiu  $a1, $zero, 0x517
/* 08C0 */ addiu  $a2, $sp, 0x2C
/* 08C4 */ lw     $t8, 0x0($t7)
/* 08C8 */ addiu  $a3, $zero, 0x1
/* 08CC */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 08D0 */ jalr   $t9
/* 08D4 */ nop
/* 08D8 */ lw     $t1, 0x44($sp)
/* 08DC */ lw     $gp, 0x20($sp)
/* 08E0 */ addiu  $t0, $zero, 0x32
/* 08E4 */ sh     $t0, 0x3A($t1)
/* 08E8 */ lw     $ra, 0x24($sp)
.L8EC:
/* 08EC */ addiu  $sp, $sp, 0x48
/* 08F0 */ jr     $ra
/* 08F4 */ nop

# export 3
glabel projball_print
/* 08F8 */ sw     $a0, 0x0($sp)
/* 08FC */ sw     $a1, 0x4($sp)
/* 0900 */ sw     $a2, 0x8($sp)
/* 0904 */ sw     $a3, 0xC($sp)
/* 0908 */ jr     $ra
/* 090C */ nop

# export 4
glabel projball_free
/* 0910 */ lui    $gp, 0x0
/* 0914 */ ori    $gp, $gp, 0x0
/* 0918 */ nop
/* 091C */ addiu  $sp, $sp, -0x30
/* 0920 */ sw     $ra, 0x24($sp)
/* 0924 */ sw     $gp, 0x20($sp)
/* 0928 */ sw     $a1, 0x34($sp)
/* 092C */ lw     $v0, 0xB8($a0)
/* 0930 */ or     $a1, $a0, $zero
/* 0934 */ addiu  $a2, $zero, 0x1
/* 0938 */ lbu    $t6, 0x3E($v0)
/* 093C */ or     $a3, $zero, $zero
/* 0940 */ andi   $t7, $t6, 0x2
/* 0944 */ bnez   $t7, .L97C
/* 0948 */ nop
/* 094C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0950 */ sw     $zero, 0x10($sp)
/* 0954 */ sw     $zero, 0x14($sp)
/* 0958 */ sw     $v0, 0x2C($sp)
/* 095C */ jalr   $t9
/* 0960 */ sw     $a0, 0x30($sp)
/* 0964 */ lw     $v0, 0x2C($sp)
/* 0968 */ lw     $gp, 0x20($sp)
/* 096C */ lw     $a0, 0x30($sp)
/* 0970 */ lbu    $t8, 0x3E($v0)
/* 0974 */ ori    $t9, $t8, 0x2
/* 0978 */ sb     $t9, 0x3E($v0)
.L97C:
/* 097C */ lw     $t0, GOT_gDLL_modgfx($gp)
/* 0980 */ sw     $a0, 0x30($sp)
/* 0984 */ lw     $t0, 0x0($t0)
/* 0988 */ lw     $t1, 0x0($t0)
/* 098C */ lw     $t9, 0x18($t1)  # gDLL_modgfx[5]
/* 0990 */ jalr   $t9
/* 0994 */ nop
/* 0998 */ lw     $gp, 0x20($sp)
/* 099C */ lw     $a0, 0x30($sp)
/* 09A0 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 09A4 */ lw     $t2, 0x0($t2)
/* 09A8 */ lw     $t3, 0x0($t2)
/* 09AC */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 09B0 */ jalr   $t9
/* 09B4 */ nop
/* 09B8 */ lw     $gp, 0x20($sp)
/* 09BC */ lw     $ra, 0x24($sp)
/* 09C0 */ addiu  $sp, $sp, 0x30
/* 09C4 */ jr     $ra
/* 09C8 */ nop

# export 5
glabel projball_getModelFlags
/* 09CC */ sw     $a0, 0x0($sp)
/* 09D0 */ or     $v0, $zero, $zero
/* 09D4 */ jr     $ra
/* 09D8 */ nop

# export 6
glabel projball_getStateSize
/* 09DC */ sw     $a0, 0x0($sp)
/* 09E0 */ sw     $a1, 0x4($sp)
/* 09E4 */ addiu  $v0, $zero, 0x40
/* 09E8 */ jr     $ra
/* 09EC */ nop

# turns its flight direction a limited step towards the target point; speed stays 5
glabel projball_homeOnTarget
/* 09F0 */ lui    $gp, 0x0
/* 09F4 */ ori    $gp, $gp, 0x0
/* 09F8 */ nop
/* 09FC */ addiu  $sp, $sp, -0x40
/* 0A00 */ sw     $s0, 0x14($sp)
/* 0A04 */ or     $s0, $a0, $zero
/* 0A08 */ sw     $ra, 0x1C($sp)
/* 0A0C */ sw     $gp, 0x18($sp)
/* 0A10 */ lbu    $t7, 0xD4($a2)
/* 0A14 */ lw     $t6, 0x74($a2)
/* 0A18 */ sll    $t8, $t7, 2
/* 0A1C */ subu   $t8, $t8, $t7
/* 0A20 */ sll    $t8, $t8, 3
/* 0A24 */ addu   $v0, $t6, $t8
/* 0A28 */ beql   $v0, $zero, .LD0C
/* 0A2C */ lw     $ra, 0x1C($sp)
/* 0A30 */ lwc1   $f4, 0xC($v0)
/* 0A34 */ lwc1   $f6, 0x8($a1)
/* 0A38 */ lui    $at, 0x4100
/* 0A3C */ mtc1   $at, $f16
/* 0A40 */ sub.s  $f8, $f4, $f6
/* 0A44 */ lw     $t9, GOT_arctan2f($gp)
/* 0A48 */ swc1   $f8, 0x3C($sp)
/* 0A4C */ lwc1   $f10, 0x10($v0)
/* 0A50 */ lwc1   $f4, 0xC($a1)
/* 0A54 */ sub.s  $f18, $f10, $f16
/* 0A58 */ sub.s  $f6, $f18, $f4
/* 0A5C */ swc1   $f6, 0x38($sp)
/* 0A60 */ lwc1   $f10, 0x10($a1)
/* 0A64 */ lwc1   $f8, 0x14($v0)
/* 0A68 */ sub.s  $f16, $f8, $f10
/* 0A6C */ swc1   $f16, 0x34($sp)
/* 0A70 */ lwc1   $f14, 0x2C($s0)
/* 0A74 */ jalr   $t9
/* 0A78 */ lwc1   $f12, 0x24($s0)
/* 0A7C */ sh     $v0, 0x26($sp)
/* 0A80 */ lwc1   $f0, 0x24($s0)
/* 0A84 */ lwc1   $f2, 0x2C($s0)
/* 0A88 */ lw     $gp, 0x18($sp)
/* 0A8C */ mul.s  $f18, $f0, $f0
/* 0A90 */ lw     $t9, GOT_sqrtf($gp)
/* 0A94 */ mul.s  $f4, $f2, $f2
/* 0A98 */ jalr   $t9
/* 0A9C */ add.s  $f12, $f18, $f4
/* 0AA0 */ lw     $gp, 0x18($sp)
/* 0AA4 */ lwc1   $f12, 0x28($s0)
/* 0AA8 */ mov.s  $f14, $f0
/* 0AAC */ lw     $t9, GOT_arctan2f($gp)
/* 0AB0 */ jalr   $t9
/* 0AB4 */ nop
/* 0AB8 */ lw     $gp, 0x18($sp)
/* 0ABC */ sh     $v0, 0x22($sp)
/* 0AC0 */ lwc1   $f12, 0x3C($sp)
/* 0AC4 */ lw     $t9, GOT_arctan2f($gp)
/* 0AC8 */ lwc1   $f14, 0x34($sp)
/* 0ACC */ jalr   $t9
/* 0AD0 */ nop
/* 0AD4 */ lwc1   $f6, 0x3C($sp)
/* 0AD8 */ lwc1   $f10, 0x34($sp)
/* 0ADC */ lw     $gp, 0x18($sp)
/* 0AE0 */ mul.s  $f8, $f6, $f6
/* 0AE4 */ or     $t9, $v0, $zero
/* 0AE8 */ sh     $t9, 0x24($sp)
/* 0AEC */ mul.s  $f16, $f10, $f10
/* 0AF0 */ lw     $t9, GOT_sqrtf($gp)
/* 0AF4 */ jalr   $t9
/* 0AF8 */ add.s  $f12, $f8, $f16
/* 0AFC */ lw     $gp, 0x18($sp)
/* 0B00 */ lwc1   $f12, 0x38($sp)
/* 0B04 */ mov.s  $f14, $f0
/* 0B08 */ lw     $t9, GOT_arctan2f($gp)
/* 0B0C */ jalr   $t9
/* 0B10 */ nop
/* 0B14 */ lh     $a1, 0x24($sp)
/* 0B18 */ lh     $a2, 0x26($sp)
/* 0B1C */ ori    $a0, $zero, 0x8001
/* 0B20 */ lw     $gp, 0x18($sp)
/* 0B24 */ subu   $a1, $a1, $a2
/* 0B28 */ sll    $t2, $a1, 16
/* 0B2C */ sra    $t3, $t2, 16
/* 0B30 */ slt    $at, $t3, $a0
/* 0B34 */ bnez   $at, .LB50
/* 0B38 */ or     $a1, $t3, $zero
/* 0B3C */ lui    $at, 0xFFFF
/* 0B40 */ ori    $at, $at, 0x1
/* 0B44 */ addu   $a1, $t3, $at
/* 0B48 */ sll    $t4, $a1, 16
/* 0B4C */ sra    $a1, $t4, 16
.LB50:
/* 0B50 */ slti   $at, $a1, -0x8000
/* 0B54 */ beqz   $at, .LB6C
/* 0B58 */ lh     $a3, 0x22($sp)
/* 0B5C */ ori    $at, $zero, 0xFFFF
/* 0B60 */ addu   $a1, $a1, $at
/* 0B64 */ sll    $t7, $a1, 16
/* 0B68 */ sra    $a1, $t7, 16
.LB6C:
/* 0B6C */ subu   $v1, $v0, $a3
/* 0B70 */ sll    $t1, $v1, 16
/* 0B74 */ sra    $t2, $t1, 16
/* 0B78 */ slt    $at, $t2, $a0
/* 0B7C */ bnez   $at, .LB98
/* 0B80 */ or     $v1, $t2, $zero
/* 0B84 */ lui    $at, 0xFFFF
/* 0B88 */ ori    $at, $at, 0x1
/* 0B8C */ addu   $v1, $t2, $at
/* 0B90 */ sll    $t3, $v1, 16
/* 0B94 */ sra    $v1, $t3, 16
.LB98:
/* 0B98 */ slti   $at, $v1, -0x8000
/* 0B9C */ beqz   $at, .LBB4
/* 0BA0 */ sra    $t6, $a1, 5
/* 0BA4 */ ori    $at, $zero, 0xFFFF
/* 0BA8 */ addu   $v1, $v1, $at
/* 0BAC */ sll    $t5, $v1, 16
/* 0BB0 */ sra    $v1, $t5, 16
.LBB4:
/* 0BB4 */ sll    $t8, $t6, 16
/* 0BB8 */ sra    $a1, $t8, 16
/* 0BBC */ slti   $at, $a1, 0x16D
/* 0BC0 */ bnez   $at, .LBCC
/* 0BC4 */ sra    $t0, $v1, 4
/* 0BC8 */ addiu  $a1, $zero, 0x16C
.LBCC:
/* 0BCC */ slti   $at, $a1, -0x16C
/* 0BD0 */ beqz   $at, .LBDC
/* 0BD4 */ sll    $t1, $t0, 16
/* 0BD8 */ addiu  $a1, $zero, -0x16C
.LBDC:
/* 0BDC */ sra    $v1, $t1, 16
/* 0BE0 */ slti   $at, $v1, 0x2D9
/* 0BE4 */ bnel   $at, $zero, .LBF4
/* 0BE8 */ slti   $at, $v1, -0x2D8
/* 0BEC */ addiu  $v1, $zero, 0x2D8
/* 0BF0 */ slti   $at, $v1, -0x2D8
.LBF4:
/* 0BF4 */ beqz   $at, .LC00
/* 0BF8 */ nop
/* 0BFC */ addiu  $v1, $zero, -0x2D8
.LC00:
/* 0C00 */ lw     $v0, GOT_D_8008C950($gp)
/* 0C04 */ lbu    $v0, 0x0($v0)
/* 0C08 */ multu  $v0, $a1
/* 0C0C */ mflo   $t3
/* 0C10 */ addu   $t5, $a2, $t3
/* 0C14 */ sll    $a0, $t5, 16
/* 0C18 */ multu  $v0, $v1
/* 0C1C */ sra    $t9, $a0, 16
/* 0C20 */ or     $a0, $t9, $zero
/* 0C24 */ lw     $t9, GOT_mathSinF($gp)
/* 0C28 */ sh     $t5, 0x26($sp)
/* 0C2C */ mflo   $t7
/* 0C30 */ addu   $t8, $a3, $t7
/* 0C34 */ jalr   $t9
/* 0C38 */ sh     $t8, 0x22($sp)
/* 0C3C */ lw     $gp, 0x18($sp)
/* 0C40 */ swc1   $f0, 0x24($s0)
/* 0C44 */ lh     $a0, 0x26($sp)
/* 0C48 */ lw     $t9, GOT_mathCosF($gp)
/* 0C4C */ jalr   $t9
/* 0C50 */ nop
/* 0C54 */ lw     $gp, 0x18($sp)
/* 0C58 */ swc1   $f0, 0x2C($s0)
/* 0C5C */ lh     $a0, 0x22($sp)
/* 0C60 */ lw     $t9, GOT_mathSinF($gp)
/* 0C64 */ jalr   $t9
/* 0C68 */ nop
/* 0C6C */ lw     $gp, 0x18($sp)
/* 0C70 */ lh     $a0, 0x22($sp)
/* 0C74 */ swc1   $f0, 0x2C($sp)
/* 0C78 */ lw     $t9, GOT_mathCosF($gp)
/* 0C7C */ jalr   $t9
/* 0C80 */ nop
/* 0C84 */ mtc1   $zero, $f18
/* 0C88 */ lw     $gp, 0x18($sp)
/* 0C8C */ lwc1   $f14, 0x2C($sp)
/* 0C90 */ c.eq.s $f0, $f18
/* 0C94 */ nop
/* 0C98 */ bc1tl  .LCA8
/* 0C9C */ lwc1   $f0, 0x24($s0)
/* 0CA0 */ div.s  $f14, $f14, $f0
/* 0CA4 */ lwc1   $f0, 0x24($s0)
.LCA8:
/* 0CA8 */ lwc1   $f2, 0x2C($s0)
/* 0CAC */ swc1   $f14, 0x28($s0)
/* 0CB0 */ mul.s  $f4, $f0, $f0
/* 0CB4 */ lw     $t9, GOT_sqrtf($gp)
/* 0CB8 */ mul.s  $f6, $f14, $f14
/* 0CBC */ add.s  $f10, $f4, $f6
/* 0CC0 */ mul.s  $f8, $f2, $f2
/* 0CC4 */ jalr   $t9
/* 0CC8 */ add.s  $f12, $f8, $f10
/* 0CCC */ lui    $at, 0x40A0
/* 0CD0 */ mtc1   $at, $f16
/* 0CD4 */ lwc1   $f18, 0x24($s0)
/* 0CD8 */ lwc1   $f6, 0x28($s0)
/* 0CDC */ div.s  $f2, $f16, $f0
/* 0CE0 */ lwc1   $f10, 0x2C($s0)
/* 0CE4 */ lw     $gp, 0x18($sp)
/* 0CE8 */ mul.s  $f4, $f18, $f2
/* 0CEC */ nop
/* 0CF0 */ mul.s  $f8, $f6, $f2
/* 0CF4 */ nop
/* 0CF8 */ mul.s  $f16, $f10, $f2
/* 0CFC */ swc1   $f4, 0x24($s0)
/* 0D00 */ swc1   $f8, 0x28($s0)
/* 0D04 */ swc1   $f16, 0x2C($s0)
/* 0D08 */ lw     $ra, 0x1C($sp)
.LD0C:
/* 0D0C */ lw     $s0, 0x14($sp)
/* 0D10 */ addiu  $sp, $sp, 0x40
/* 0D14 */ jr     $ra
/* 0D18 */ nop
/* 0D1C */ nop

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
