# DLL 698 (id 0x81E9): BossDrakor_Lase (objects: BossDrakor_Lase)
# text 0xA60, rodata 0x10, data 0x0, bss 0x0
.include "dll.inc"

dll_header 8, 1, 0
dll_ctor   BossDrakor_Lase_ctor
dll_dtor   BossDrakor_Lase_dtor
dll_export BossDrakor_Lase_setup  # 0
dll_export BossDrakor_Lase_control  # 1
dll_export BossDrakor_Lase_update  # 2
dll_export BossDrakor_Lase_print  # 3
dll_export BossDrakor_Lase_free  # 4
dll_export BossDrakor_Lase_getModelFlags  # 5
dll_export BossDrakor_Lase_getStateSize  # 6
dll_export BossDrakor_Lase_fire  # 7
dll_header_end

dll_got
got_import mtxfFromTransform, 0x10
got_import mtxfTransformPoint, 0x14
got_import D_8008C958, 0x18
got_import gDLL_modgfx, 0x1C
got_import gDLL_amsfx, 0x20
got_import camGetView, 0x24
got_import vec3fDistance, 0x28
got_import vec3fDistanceXZ, 0x2C
got_import gDLL_expgfx, 0x30
got_import dllLoad, 0x34
got_import dllFree, 0x38
got_import objGetList, 0x3C
got_import gDLL_partfx, 0x40
got_import geomLinePlane, 0x44
got_import geomLineSphere, 0x48
got_import objAddHit, 0x4C
dll_gp_relocs
    .word BossDrakor_Lase_control
    .word BossDrakor_Lase_free
    .word BossDrakor_Lase_fire
    .word BossDrakor_Lase_hitObjects
dll_data_relocs
dll_got_end

dll_text

glabel BossDrakor_Lase_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel BossDrakor_Lase_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel BossDrakor_Lase_setup
/* 0018 */ sw     $a1, 0x4($sp)
/* 001C */ sw     $a2, 0x8($sp)
/* 0020 */ lhu    $t6, 0xB0($a0)
/* 0024 */ sb     $zero, 0x36($a0)
/* 0028 */ ori    $t7, $t6, 0x6000
/* 002C */ sh     $t7, 0xB0($a0)
/* 0030 */ jr     $ra
/* 0034 */ nop

# export 1
glabel BossDrakor_Lase_control
/* 0038 */ lui    $gp, 0x0
/* 003C */ ori    $gp, $gp, 0x0
/* 0040 */ nop
/* 0044 */ addiu  $sp, $sp, -0x90
/* 0048 */ sw     $ra, 0x2C($sp)
/* 004C */ sw     $gp, 0x28($sp)
/* 0050 */ sw     $s0, 0x24($sp)
/* 0054 */ or     $a1, $a0, $zero
/* 0058 */ lw     $s0, 0xB8($a1)
/* 005C */ lh     $t6, 0x2($s0)
/* 0060 */ bnez   $t6, .L74
/* 0064 */ nop
/* 0068 */ lh     $t7, 0x4($s0)
/* 006C */ beql   $t7, $zero, .L49C
/* 0070 */ lw     $ra, 0x2C($sp)
.L74:
/* 0074 */ lw     $t9, GOT_mtxfFromTransform($gp)
/* 0078 */ addiu  $a0, $sp, 0x4C
/* 007C */ sw     $a1, 0x90($sp)
/* 0080 */ jalr   $t9
/* 0084 */ nop
/* 0088 */ lw     $gp, 0x28($sp)
/* 008C */ mtc1   $zero, $f12
/* 0090 */ lui    $at, 0x447A
/* 0094 */ addiu  $t9, $sp, 0x44
/* 0098 */ mtc1   $at, $f2
/* 009C */ sw     $t9, 0x14($sp)
/* 00A0 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 00A4 */ addiu  $t8, $sp, 0x40
/* 00A8 */ addiu  $t0, $sp, 0x48
/* 00AC */ mfc1   $a1, $f12
/* 00B0 */ mfc1   $a2, $f12
/* 00B4 */ mfc1   $a3, $f2
/* 00B8 */ sw     $t0, 0x18($sp)
/* 00BC */ sw     $t8, 0x10($sp)
/* 00C0 */ addiu  $a0, $sp, 0x4C
/* 00C4 */ swc1   $f12, 0x40($sp)
/* 00C8 */ swc1   $f12, 0x44($sp)
/* 00CC */ jalr   $t9
/* 00D0 */ swc1   $f2, 0x48($sp)
/* 00D4 */ lw     $gp, 0x28($sp)
/* 00D8 */ lw     $a0, 0x90($sp)
/* 00DC */ addiu  $a1, $sp, 0x40
/* 00E0 */ lw     $t9, GOT_text($gp)
/* 00E4 */ addiu  $t9, $t9, %lo(BossDrakor_Lase_hitObjects)
/* 00E8 */ jalr   $t9
/* 00EC */ nop
/* 00F0 */ lh     $v0, 0x4($s0)
/* 00F4 */ lw     $gp, 0x28($sp)
/* 00F8 */ beql   $v0, $zero, .L1D0
/* 00FC */ lh     $v0, 0x2($s0)
/* 0100 */ lw     $at, GOT_D_8008C958($gp)
/* 0104 */ lwc1   $f4, 0x0($at)
/* 0108 */ trunc.w.s $f6, $f4
/* 010C */ mfc1   $t4, $f6
/* 0110 */ nop
/* 0114 */ subu   $t5, $v0, $t4
/* 0118 */ sh     $t5, 0x4($s0)
/* 011C */ lh     $t6, 0x4($s0)
/* 0120 */ bgtzl  $t6, .L1D0
/* 0124 */ lh     $v0, 0x2($s0)
/* 0128 */ lw     $t7, GOT_gDLL_modgfx($gp)
/* 012C */ sh     $zero, 0x4($s0)
/* 0130 */ lw     $a0, 0x90($sp)
/* 0134 */ lw     $t7, 0x0($t7)
/* 0138 */ lw     $t8, 0x0($t7)
/* 013C */ lw     $t9, 0x2C($t8)  # gDLL_modgfx[10]
/* 0140 */ jalr   $t9
/* 0144 */ nop
/* 0148 */ lw     $gp, 0x28($sp)
/* 014C */ lw     $a0, 0x8($s0)
/* 0150 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0154 */ lw     $t0, 0x0($t0)
/* 0158 */ lw     $t1, 0x0($t0)
/* 015C */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0160 */ jalr   $t9
/* 0164 */ nop
/* 0168 */ lw     $gp, 0x28($sp)
/* 016C */ lw     $a0, 0xC($s0)
/* 0170 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0174 */ lw     $t2, 0x0($t2)
/* 0178 */ lw     $t3, 0x0($t2)
/* 017C */ lw     $t9, 0x1C($t3)  # gDLL_amsfx[6]
/* 0180 */ jalr   $t9
/* 0184 */ nop
/* 0188 */ lw     $gp, 0x28($sp)
/* 018C */ sw     $zero, 0x8($s0)
/* 0190 */ sw     $zero, 0xC($s0)
/* 0194 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 0198 */ sw     $zero, 0x18($sp)
/* 019C */ sw     $zero, 0x14($sp)
/* 01A0 */ lw     $t4, 0x0($t4)
/* 01A4 */ sw     $zero, 0x10($sp)
/* 01A8 */ lw     $a0, 0x90($sp)
/* 01AC */ lw     $t5, 0x0($t4)
/* 01B0 */ addiu  $a1, $zero, 0x9A1
/* 01B4 */ addiu  $a2, $zero, 0x7F
/* 01B8 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 01BC */ or     $a3, $zero, $zero
/* 01C0 */ jalr   $t9
/* 01C4 */ nop
/* 01C8 */ lw     $gp, 0x28($sp)
/* 01CC */ lh     $v0, 0x2($s0)
.L1D0:
/* 01D0 */ beql   $v0, $zero, .L230
/* 01D4 */ lw     $t6, 0x8($s0)
/* 01D8 */ lw     $at, GOT_D_8008C958($gp)
/* 01DC */ lwc1   $f8, 0x0($at)
/* 01E0 */ trunc.w.s $f10, $f8
/* 01E4 */ mfc1   $t0, $f10
/* 01E8 */ nop
/* 01EC */ subu   $t1, $v0, $t0
/* 01F0 */ sh     $t1, 0x2($s0)
/* 01F4 */ lh     $t2, 0x2($s0)
/* 01F8 */ bgtzl  $t2, .L230
/* 01FC */ lw     $t6, 0x8($s0)
/* 0200 */ lh     $t3, 0x0($s0)
/* 0204 */ lw     $t4, GOT_gDLL_modgfx($gp)
/* 0208 */ sh     $zero, 0x2($s0)
/* 020C */ sh     $t3, 0x4($s0)
/* 0210 */ lw     $t4, 0x0($t4)
/* 0214 */ lw     $a0, 0x90($sp)
/* 0218 */ lw     $t5, 0x0($t4)
/* 021C */ lw     $t9, 0x2C($t5)  # gDLL_modgfx[10]
/* 0220 */ jalr   $t9
/* 0224 */ nop
/* 0228 */ lw     $gp, 0x28($sp)
/* 022C */ lw     $t6, 0x8($s0)
.L230:
/* 0230 */ bnez   $t6, .L244
/* 0234 */ nop
/* 0238 */ lw     $t7, 0xC($s0)
/* 023C */ beql   $t7, $zero, .L49C
/* 0240 */ lw     $ra, 0x2C($sp)
.L244:
/* 0244 */ lw     $t9, GOT_camGetView($gp)
/* 0248 */ jalr   $t9
/* 024C */ nop
/* 0250 */ lw     $gp, 0x28($sp)
/* 0254 */ mtc1   $zero, $f12
/* 0258 */ lw     $a0, 0x90($sp)
/* 025C */ lw     $t9, GOT_vec3fDistance($gp)
/* 0260 */ sw     $v0, 0x3C($sp)
/* 0264 */ addiu  $a1, $v0, 0x44
/* 0268 */ addiu  $a0, $a0, 0xC
/* 026C */ swc1   $f12, 0x40($sp)
/* 0270 */ jalr   $t9
/* 0274 */ swc1   $f12, 0x44($sp)
/* 0278 */ lw     $gp, 0x28($sp)
/* 027C */ lwc1   $f12, 0x40($sp)
/* 0280 */ lwc1   $f14, 0x44($sp)
/* 0284 */ lw     $t9, GOT_mtxfTransformPoint($gp)
/* 0288 */ mfc1   $a3, $f0
/* 028C */ addiu  $t8, $sp, 0x40
/* 0290 */ addiu  $t0, $sp, 0x44
/* 0294 */ addiu  $t1, $sp, 0x48
/* 0298 */ mfc1   $a1, $f12
/* 029C */ mfc1   $a2, $f14
/* 02A0 */ swc1   $f0, 0x34($sp)
/* 02A4 */ sw     $t1, 0x18($sp)
/* 02A8 */ sw     $t0, 0x14($sp)
/* 02AC */ sw     $t8, 0x10($sp)
/* 02B0 */ addiu  $a0, $sp, 0x4C
/* 02B4 */ jalr   $t9
/* 02B8 */ swc1   $f0, 0x48($sp)
/* 02BC */ lw     $gp, 0x28($sp)
/* 02C0 */ lw     $a1, 0x3C($sp)
/* 02C4 */ addiu  $a0, $sp, 0x40
/* 02C8 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 02CC */ addiu  $a1, $a1, 0xC
/* 02D0 */ jalr   $t9
/* 02D4 */ nop
/* 02D8 */ swc1   $f0, 0x38($sp)
/* 02DC */ lw     $t2, 0x8($s0)
/* 02E0 */ lw     $gp, 0x28($sp)
/* 02E4 */ beql   $t2, $zero, .L3BC
/* 02E8 */ lw     $t1, 0xC($s0)
/* 02EC */ add.s  $f16, $f0, $f0
/* 02F0 */ lwc1   $f18, 0x34($sp)
/* 02F4 */ lui    $at, 0x4000
/* 02F8 */ mtc1   $at, $f6
/* 02FC */ div.s  $f4, $f16, $f18
/* 0300 */ lui    $at, 0x42FE
/* 0304 */ mtc1   $at, $f10
/* 0308 */ addiu  $t5, $zero, 0x7F
/* 030C */ sub.s  $f8, $f6, $f4
/* 0310 */ mul.s  $f16, $f8, $f10
/* 0314 */ trunc.w.s $f18, $f16
/* 0318 */ mfc1   $t4, $f18
/* 031C */ nop
/* 0320 */ sh     $t4, 0x10($s0)
/* 0324 */ lh     $v0, 0x10($s0)
/* 0328 */ bgezl  $v0, .L33C
/* 032C */ slti   $at, $v0, 0x80
/* 0330 */ sh     $zero, 0x10($s0)
/* 0334 */ lh     $v0, 0x10($s0)
/* 0338 */ slti   $at, $v0, 0x80
.L33C:
/* 033C */ bnez   $at, .L34C
/* 0340 */ nop
/* 0344 */ sh     $t5, 0x10($s0)
/* 0348 */ lh     $v0, 0x10($s0)
.L34C:
/* 034C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0350 */ lw     $a0, 0x8($s0)
/* 0354 */ andi   $a1, $v0, 0xFF
/* 0358 */ lw     $t9, 0x0($t9)
/* 035C */ lw     $t6, 0x0($t9)
/* 0360 */ lw     $t9, 0x14($t6)  # gDLL_amsfx[4]
/* 0364 */ jalr   $t9
/* 0368 */ nop
/* 036C */ lh     $t7, 0x10($s0)
/* 0370 */ lui    $at, 0x3A80
/* 0374 */ lw     $gp, 0x28($sp)
/* 0378 */ mtc1   $t7, $f6
/* 037C */ mtc1   $at, $f8
/* 0380 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0384 */ cvt.s.w $f4, $f6
/* 0388 */ lui    $at, 0x3F88
/* 038C */ lw     $t8, 0x0($t8)
/* 0390 */ mtc1   $at, $f16
/* 0394 */ lw     $a0, 0x8($s0)
/* 0398 */ lw     $t0, 0x0($t8)
/* 039C */ mul.s  $f10, $f4, $f8
/* 03A0 */ lw     $t9, 0x18($t0)  # gDLL_amsfx[5]
/* 03A4 */ sub.s  $f18, $f16, $f10
/* 03A8 */ mfc1   $a1, $f18
/* 03AC */ jalr   $t9
/* 03B0 */ nop
/* 03B4 */ lw     $gp, 0x28($sp)
/* 03B8 */ lw     $t1, 0xC($s0)
.L3BC:
/* 03BC */ lwc1   $f6, 0x38($sp)
/* 03C0 */ lwc1   $f4, 0x34($sp)
/* 03C4 */ beql   $t1, $zero, .L49C
/* 03C8 */ lw     $ra, 0x2C($sp)
/* 03CC */ div.s  $f8, $f6, $f4
/* 03D0 */ lui    $at, 0x4000
/* 03D4 */ mtc1   $at, $f16
/* 03D8 */ lui    $at, 0x42FE
/* 03DC */ mtc1   $at, $f18
/* 03E0 */ addiu  $t4, $zero, 0x7F
/* 03E4 */ sub.s  $f10, $f16, $f8
/* 03E8 */ mul.s  $f6, $f10, $f18
/* 03EC */ trunc.w.s $f4, $f6
/* 03F0 */ mfc1   $t3, $f4
/* 03F4 */ nop
/* 03F8 */ sh     $t3, 0x12($s0)
/* 03FC */ lh     $v0, 0x12($s0)
/* 0400 */ bgezl  $v0, .L414
/* 0404 */ slti   $at, $v0, 0x80
/* 0408 */ sh     $zero, 0x12($s0)
/* 040C */ lh     $v0, 0x12($s0)
/* 0410 */ slti   $at, $v0, 0x80
.L414:
/* 0414 */ bnez   $at, .L424
/* 0418 */ nop
/* 041C */ sh     $t4, 0x12($s0)
/* 0420 */ lh     $v0, 0x12($s0)
.L424:
/* 0424 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0428 */ sra    $a1, $v0, 1
/* 042C */ andi   $t5, $a1, 0xFF
/* 0430 */ lw     $t6, 0x0($t6)
/* 0434 */ or     $a1, $t5, $zero
/* 0438 */ lw     $a0, 0xC($s0)
/* 043C */ lw     $t7, 0x0($t6)
/* 0440 */ lw     $t9, 0x14($t7)  # gDLL_amsfx[4]
/* 0444 */ jalr   $t9
/* 0448 */ nop
/* 044C */ lh     $t8, 0x12($s0)
/* 0450 */ lui    $at, 0x3A80
/* 0454 */ lw     $gp, 0x28($sp)
/* 0458 */ mtc1   $t8, $f16
/* 045C */ mtc1   $at, $f10
/* 0460 */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0464 */ cvt.s.w $f8, $f16
/* 0468 */ lw     $at, GOT_ro($gp)
/* 046C */ lw     $t0, 0x0($t0)
/* 0470 */ lw     $a0, 0xC($s0)
/* 0474 */ lwc1   $f6, %lo(ro_0)($at)
/* 0478 */ lw     $t1, 0x0($t0)
/* 047C */ mul.s  $f18, $f8, $f10
/* 0480 */ lw     $t9, 0x18($t1)  # gDLL_amsfx[5]
/* 0484 */ add.s  $f4, $f18, $f6
/* 0488 */ mfc1   $a1, $f4
/* 048C */ jalr   $t9
/* 0490 */ nop
/* 0494 */ lw     $gp, 0x28($sp)
/* 0498 */ lw     $ra, 0x2C($sp)
.L49C:
/* 049C */ lw     $s0, 0x24($sp)
/* 04A0 */ addiu  $sp, $sp, 0x90
/* 04A4 */ jr     $ra
/* 04A8 */ nop

# export 2
glabel BossDrakor_Lase_update
/* 04AC */ sw     $a0, 0x0($sp)
/* 04B0 */ jr     $ra
/* 04B4 */ nop

# export 3
glabel BossDrakor_Lase_print
/* 04B8 */ sw     $a0, 0x0($sp)
/* 04BC */ sw     $a1, 0x4($sp)
/* 04C0 */ sw     $a2, 0x8($sp)
/* 04C4 */ sw     $a3, 0xC($sp)
/* 04C8 */ jr     $ra
/* 04CC */ nop

# export 4
glabel BossDrakor_Lase_free
/* 04D0 */ lui    $gp, 0x0
/* 04D4 */ ori    $gp, $gp, 0x0
/* 04D8 */ nop
/* 04DC */ addiu  $sp, $sp, -0x20
/* 04E0 */ sw     $ra, 0x1C($sp)
/* 04E4 */ sw     $gp, 0x18($sp)
/* 04E8 */ sw     $a0, 0x20($sp)
/* 04EC */ sw     $a1, 0x24($sp)
/* 04F0 */ lw     $t6, GOT_gDLL_expgfx($gp)
/* 04F4 */ lw     $a0, 0x20($sp)
/* 04F8 */ lw     $t6, 0x0($t6)
/* 04FC */ lw     $t7, 0x0($t6)
/* 0500 */ lw     $t9, 0x18($t7)  # gDLL_expgfx[5]
/* 0504 */ jalr   $t9
/* 0508 */ nop
/* 050C */ lw     $gp, 0x18($sp)
/* 0510 */ lw     $a0, 0x20($sp)
/* 0514 */ lw     $t8, GOT_gDLL_modgfx($gp)
/* 0518 */ lw     $t8, 0x0($t8)
/* 051C */ lw     $t0, 0x0($t8)
/* 0520 */ lw     $t9, 0x14($t0)  # gDLL_modgfx[4]
/* 0524 */ jalr   $t9
/* 0528 */ nop
/* 052C */ lw     $gp, 0x18($sp)
/* 0530 */ lw     $ra, 0x1C($sp)
/* 0534 */ addiu  $sp, $sp, 0x20
/* 0538 */ jr     $ra
/* 053C */ nop

# export 5
glabel BossDrakor_Lase_getModelFlags
/* 0540 */ sw     $a0, 0x0($sp)
/* 0544 */ or     $v0, $zero, $zero
/* 0548 */ jr     $ra
/* 054C */ nop

# export 6
glabel BossDrakor_Lase_getStateSize
/* 0550 */ sw     $a0, 0x0($sp)
/* 0554 */ sw     $a1, 0x4($sp)
/* 0558 */ addiu  $v0, $zero, 0x14
/* 055C */ jr     $ra
/* 0560 */ nop

# export 7; durations of the two parts, starts effect 0x1049 and sounds; 0 switches it off
# export 7
glabel BossDrakor_Lase_fire
/* 0564 */ lui    $gp, 0x0
/* 0568 */ ori    $gp, $gp, 0x0
/* 056C */ nop
/* 0570 */ addiu  $sp, $sp, -0x38
/* 0574 */ sw     $ra, 0x2C($sp)
/* 0578 */ sw     $gp, 0x28($sp)
/* 057C */ sw     $s0, 0x24($sp)
/* 0580 */ sw     $a0, 0x38($sp)
/* 0584 */ or     $a3, $a1, $zero
/* 0588 */ lw     $t6, 0x38($sp)
/* 058C */ blez   $a3, .L59C
/* 0590 */ lw     $s0, 0xB8($t6)
/* 0594 */ bgtzl  $a2, .L5B0
/* 0598 */ sh     $a2, 0x0($s0)
.L59C:
/* 059C */ sh     $zero, 0x0($s0)
/* 05A0 */ sh     $zero, 0x2($s0)
/* 05A4 */ b      .L6D0
/* 05A8 */ sh     $zero, 0x4($s0)
/* 05AC */ sh     $a2, 0x0($s0)
.L5B0:
/* 05B0 */ sh     $a3, 0x2($s0)
/* 05B4 */ sh     $zero, 0x4($s0)
/* 05B8 */ lw     $t9, GOT_dllLoad($gp)
/* 05BC */ addiu  $a0, $zero, 0x1049
/* 05C0 */ addiu  $a1, $zero, 0x1
/* 05C4 */ jalr   $t9
/* 05C8 */ nop
/* 05CC */ addiu  $t7, $zero, -0x1
/* 05D0 */ sw     $v0, 0x30($sp)
/* 05D4 */ sw     $t7, 0x10($sp)
/* 05D8 */ sw     $zero, 0x14($sp)
/* 05DC */ lw     $t8, 0x0($v0)
/* 05E0 */ lw     $gp, 0x28($sp)
/* 05E4 */ lw     $a0, 0x38($sp)
/* 05E8 */ lw     $t9, 0x4($t8)
/* 05EC */ or     $a1, $zero, $zero
/* 05F0 */ or     $a2, $zero, $zero
/* 05F4 */ jalr   $t9
/* 05F8 */ addiu  $a3, $zero, 0x4
/* 05FC */ lw     $gp, 0x28($sp)
/* 0600 */ lw     $a0, 0x30($sp)
/* 0604 */ lw     $t9, GOT_dllFree($gp)
/* 0608 */ jalr   $t9
/* 060C */ nop
/* 0610 */ lw     $gp, 0x28($sp)
/* 0614 */ addiu  $v1, $zero, 0x1
/* 0618 */ sh     $v1, 0x10($s0)
/* 061C */ lw     $t0, GOT_gDLL_amsfx($gp)
/* 0620 */ sh     $v1, 0x12($s0)
/* 0624 */ lbu    $a2, 0x11($s0)
/* 0628 */ lw     $t0, 0x0($t0)
/* 062C */ sw     $zero, 0x18($sp)
/* 0630 */ sw     $zero, 0x14($sp)
/* 0634 */ sw     $zero, 0x10($sp)
/* 0638 */ lw     $t1, 0x0($t0)
/* 063C */ or     $a0, $zero, $zero
/* 0640 */ addiu  $a1, $zero, 0x98F
/* 0644 */ lw     $t9, 0xC($t1)  # gDLL_amsfx[2]
/* 0648 */ or     $a3, $zero, $zero
/* 064C */ jalr   $t9
/* 0650 */ nop
/* 0654 */ lw     $gp, 0x28($sp)
/* 0658 */ sw     $v0, 0x8($s0)
/* 065C */ lbu    $a2, 0x13($s0)
/* 0660 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0664 */ sw     $zero, 0x18($sp)
/* 0668 */ sw     $zero, 0x14($sp)
/* 066C */ lw     $t2, 0x0($t2)
/* 0670 */ sw     $zero, 0x10($sp)
/* 0674 */ or     $a0, $zero, $zero
/* 0678 */ lw     $t3, 0x0($t2)
/* 067C */ addiu  $a1, $zero, 0x990
/* 0680 */ or     $a3, $zero, $zero
/* 0684 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0688 */ jalr   $t9
/* 068C */ nop
/* 0690 */ lw     $gp, 0x28($sp)
/* 0694 */ sw     $v0, 0xC($s0)
/* 0698 */ sw     $zero, 0x18($sp)
/* 069C */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 06A0 */ sw     $zero, 0x14($sp)
/* 06A4 */ sw     $zero, 0x10($sp)
/* 06A8 */ lw     $t4, 0x0($t4)
/* 06AC */ lw     $a0, 0x38($sp)
/* 06B0 */ addiu  $a1, $zero, 0x9A0
/* 06B4 */ lw     $t5, 0x0($t4)
/* 06B8 */ addiu  $a2, $zero, 0x7F
/* 06BC */ or     $a3, $zero, $zero
/* 06C0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 06C4 */ jalr   $t9
/* 06C8 */ nop
/* 06CC */ lw     $gp, 0x28($sp)
.L6D0:
/* 06D0 */ lw     $ra, 0x2C($sp)
/* 06D4 */ lw     $s0, 0x24($sp)
/* 06D8 */ addiu  $sp, $sp, 0x38
/* 06DC */ jr     $ra
/* 06E0 */ nop

# line against all objects: hit type 0xA, sparks where it meets the flat rock
glabel BossDrakor_Lase_hitObjects
/* 06E4 */ lui    $gp, 0x0
/* 06E8 */ ori    $gp, $gp, 0x0
/* 06EC */ nop
/* 06F0 */ addiu  $sp, $sp, -0xE0
/* 06F4 */ sw     $s7, 0x60($sp)
/* 06F8 */ sw     $s1, 0x48($sp)
/* 06FC */ or     $s1, $a0, $zero
/* 0700 */ or     $s7, $a1, $zero
/* 0704 */ sw     $ra, 0x6C($sp)
/* 0708 */ sw     $fp, 0x68($sp)
/* 070C */ sw     $gp, 0x64($sp)
/* 0710 */ sw     $s6, 0x5C($sp)
/* 0714 */ sw     $s5, 0x58($sp)
/* 0718 */ sw     $s4, 0x54($sp)
/* 071C */ sw     $s3, 0x50($sp)
/* 0720 */ sw     $s2, 0x4C($sp)
/* 0724 */ sw     $s0, 0x44($sp)
/* 0728 */ sdc1   $f28, 0x38($sp)
/* 072C */ sdc1   $f26, 0x30($sp)
/* 0730 */ sdc1   $f24, 0x28($sp)
/* 0734 */ sdc1   $f22, 0x20($sp)
/* 0738 */ sdc1   $f20, 0x18($sp)
/* 073C */ lw     $t9, GOT_objGetList($gp)
/* 0740 */ addiu  $a0, $sp, 0xDC
/* 0744 */ addiu  $a1, $sp, 0xD8
/* 0748 */ jalr   $t9
/* 074C */ nop
/* 0750 */ lw     $t6, 0xDC($sp)
/* 0754 */ lw     $t7, 0xD8($sp)
/* 0758 */ lw     $gp, 0x64($sp)
/* 075C */ or     $s6, $v0, $zero
/* 0760 */ slt    $at, $t6, $t7
/* 0764 */ beqz   $at, .LA18
/* 0768 */ addiu  $fp, $sp, 0x9C
/* 076C */ lui    $at, 0x4080
/* 0770 */ mtc1   $at, $f28
/* 0774 */ lui    $at, 0x3F80
/* 0778 */ mtc1   $at, $f26
/* 077C */ lui    $at, 0x42C8
/* 0780 */ mtc1   $at, $f24
/* 0784 */ lui    $at, 0xBF80
/* 0788 */ lui    $s3, 0x20
/* 078C */ mtc1   $at, $f22
/* 0790 */ mtc1   $zero, $f20
/* 0794 */ ori    $s3, $s3, 0x1
/* 0798 */ addiu  $s5, $zero, 0xA
/* 079C */ lw     $s4, GOT_gDLL_partfx($gp)
/* 07A0 */ addiu  $s2, $sp, 0x84
.L7A4:
/* 07A4 */ lw     $t8, 0xDC($sp)
/* 07A8 */ sll    $t9, $t8, 2
/* 07AC */ addu   $v1, $s6, $t9
/* 07B0 */ lw     $v0, 0x0($v1)
/* 07B4 */ beql   $s1, $v0, .LA04
/* 07B8 */ lw     $t5, 0xDC($sp)
/* 07BC */ lh     $a0, 0x46($v0)
/* 07C0 */ addiu  $at, $zero, 0x4DB
/* 07C4 */ beq    $a0, $at, .L948
/* 07C8 */ addiu  $at, $zero, 0x4DC
/* 07CC */ bne    $a0, $at, .LA00
/* 07D0 */ or     $a1, $s7, $zero
/* 07D4 */ swc1   $f20, 0xC0($sp)
/* 07D8 */ swc1   $f22, 0xC4($sp)
/* 07DC */ swc1   $f20, 0xC8($sp)
/* 07E0 */ lw     $t0, 0x0($v1)
/* 07E4 */ lw     $t9, GOT_geomLinePlane($gp)
/* 07E8 */ addiu  $a0, $s1, 0xC
/* 07EC */ lwc1   $f4, 0x10($t0)
/* 07F0 */ or     $a2, $fp, $zero
/* 07F4 */ addiu  $a3, $sp, 0xC0
/* 07F8 */ jalr   $t9
/* 07FC */ swc1   $f4, 0xCC($sp)
/* 0800 */ lw     $t1, 0xDC($sp)
/* 0804 */ lwc1   $f6, 0x10($s1)
/* 0808 */ lw     $gp, 0x64($sp)
/* 080C */ sll    $t2, $t1, 2
/* 0810 */ addu   $t3, $s6, $t2
/* 0814 */ lw     $v0, 0x0($t3)
/* 0818 */ mov.s  $f2, $f0
/* 081C */ lwc1   $f8, 0x10($v0)
/* 0820 */ c.lt.s $f6, $f8
/* 0824 */ nop
/* 0828 */ bc1fl  .L838
/* 082C */ c.le.s $f20, $f2
/* 0830 */ neg.s  $f2, $f0
/* 0834 */ c.le.s $f20, $f2
.L838:
/* 0838 */ nop
/* 083C */ bc1fl  .L940
/* 0840 */ lw     $t5, 0xDC($sp)
/* 0844 */ lw     $t9, GOT_vec3fDistance($gp)
/* 0848 */ addiu  $a0, $v0, 0xC
/* 084C */ or     $a1, $fp, $zero
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ c.lt.s $f0, $f24
/* 085C */ lw     $gp, 0x64($sp)
/* 0860 */ lwc1   $f10, 0x9C($sp)
/* 0864 */ or     $s0, $zero, $zero
/* 0868 */ bc1fl  .L940
/* 086C */ lw     $t5, 0xDC($sp)
/* 0870 */ lwc1   $f16, 0xA0($sp)
/* 0874 */ lwc1   $f18, 0xA4($sp)
/* 0878 */ swc1   $f10, 0x90($sp)
/* 087C */ swc1   $f26, 0x8C($sp)
/* 0880 */ sh     $zero, 0x88($sp)
/* 0884 */ sh     $zero, 0x86($sp)
/* 0888 */ sh     $zero, 0x84($sp)
/* 088C */ swc1   $f16, 0x94($sp)
/* 0890 */ swc1   $f18, 0x98($sp)
.L894:
/* 0894 */ lw     $t6, 0x0($s4)
/* 0898 */ addiu  $t4, $zero, -0x1
/* 089C */ addiu  $t5, $zero, 0x1
/* 08A0 */ sw     $t5, 0x14($sp)
/* 08A4 */ sw     $t4, 0x10($sp)
/* 08A8 */ lw     $t7, 0x0($t6)
/* 08AC */ or     $a0, $s1, $zero
/* 08B0 */ addiu  $a1, $zero, 0x6DB
/* 08B4 */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 08B8 */ or     $a2, $s2, $zero
/* 08BC */ or     $a3, $s3, $zero
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ addiu  $s0, $s0, 0x1
/* 08CC */ bne    $s0, $s5, .L894
/* 08D0 */ lw     $gp, 0x64($sp)
/* 08D4 */ lw     $t0, 0x0($s4)
/* 08D8 */ addiu  $t8, $zero, -0x1
/* 08DC */ sw     $t8, 0x10($sp)
/* 08E0 */ sw     $zero, 0x14($sp)
/* 08E4 */ lw     $t1, 0x0($t0)
/* 08E8 */ or     $a0, $s1, $zero
/* 08EC */ addiu  $a1, $zero, 0x6DB
/* 08F0 */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 08F4 */ or     $a2, $s2, $zero
/* 08F8 */ or     $a3, $s3, $zero
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $t3, 0x0($s4)
/* 0908 */ addiu  $t2, $zero, -0x1
/* 090C */ sw     $t2, 0x10($sp)
/* 0910 */ sw     $zero, 0x14($sp)
/* 0914 */ lw     $t4, 0x0($t3)
/* 0918 */ lw     $gp, 0x64($sp)
/* 091C */ or     $a0, $s1, $zero
/* 0920 */ lw     $t9, 0x8($t4)  # gDLL_partfx[1]
/* 0924 */ addiu  $a1, $zero, 0x6DC
/* 0928 */ or     $a2, $s2, $zero
/* 092C */ jalr   $t9
/* 0930 */ or     $a3, $s3, $zero
/* 0934 */ b      .LA00
/* 0938 */ lw     $gp, 0x64($sp)
/* 093C */ lw     $t5, 0xDC($sp)
.L940:
/* 0940 */ sll    $t6, $t5, 2
/* 0944 */ addu   $v1, $s6, $t6
.L948:
/* 0948 */ lwc1   $f4, 0x0($s7)
/* 094C */ lwc1   $f6, 0xC($s1)
/* 0950 */ lw     $t9, GOT_geomLineSphere($gp)
/* 0954 */ addiu  $a0, $s1, 0xC
/* 0958 */ sub.s  $f8, $f4, $f6
/* 095C */ addiu  $a1, $sp, 0xA8
/* 0960 */ addiu  $a2, $sp, 0xB4
/* 0964 */ addiu  $a3, $sp, 0xC0
/* 0968 */ swc1   $f8, 0xA8($sp)
/* 096C */ lwc1   $f16, 0x10($s1)
/* 0970 */ lwc1   $f10, 0x4($s7)
/* 0974 */ sub.s  $f18, $f10, $f16
/* 0978 */ swc1   $f18, 0xAC($sp)
/* 097C */ lwc1   $f6, 0x14($s1)
/* 0980 */ lwc1   $f4, 0x8($s7)
/* 0984 */ sub.s  $f8, $f4, $f6
/* 0988 */ swc1   $f8, 0xB0($sp)
/* 098C */ lw     $v0, 0x0($v1)
/* 0990 */ addiu  $t7, $v0, 0xC
/* 0994 */ sw     $t7, 0x10($sp)
/* 0998 */ lw     $t8, 0x54($v0)
/* 099C */ lh     $t0, 0x52($t8)
/* 09A0 */ mtc1   $t0, $f10
/* 09A4 */ nop
/* 09A8 */ cvt.s.w $f16, $f10
/* 09AC */ mul.s  $f0, $f16, $f28
/* 09B0 */ nop
/* 09B4 */ mul.s  $f18, $f0, $f0
/* 09B8 */ jalr   $t9
/* 09BC */ swc1   $f18, 0x14($sp)
/* 09C0 */ beqz   $v0, .LA00
/* 09C4 */ lw     $gp, 0x64($sp)
/* 09C8 */ lw     $t1, 0xDC($sp)
/* 09CC */ addiu  $t9, $zero, 0x1
/* 09D0 */ sll    $a2, $s5, 24
/* 09D4 */ sll    $t2, $t1, 2
/* 09D8 */ addu   $t3, $s6, $t2
/* 09DC */ lw     $a0, 0x0($t3)
/* 09E0 */ sw     $t9, 0x10($sp)
/* 09E4 */ lw     $t9, GOT_objAddHit($gp)
/* 09E8 */ sra    $t4, $a2, 24
/* 09EC */ or     $a2, $t4, $zero
/* 09F0 */ or     $a1, $s1, $zero
/* 09F4 */ jalr   $t9
/* 09F8 */ addiu  $a3, $zero, 0x1
/* 09FC */ lw     $gp, 0x64($sp)
.LA00:
/* 0A00 */ lw     $t5, 0xDC($sp)
.LA04:
/* 0A04 */ lw     $t7, 0xD8($sp)
/* 0A08 */ addiu  $t6, $t5, 0x1
/* 0A0C */ slt    $at, $t6, $t7
/* 0A10 */ bnez   $at, .L7A4
/* 0A14 */ sw     $t6, 0xDC($sp)
.LA18:
/* 0A18 */ lw     $ra, 0x6C($sp)
/* 0A1C */ ldc1   $f20, 0x18($sp)
/* 0A20 */ ldc1   $f22, 0x20($sp)
/* 0A24 */ ldc1   $f24, 0x28($sp)
/* 0A28 */ ldc1   $f26, 0x30($sp)
/* 0A2C */ ldc1   $f28, 0x38($sp)
/* 0A30 */ lw     $s0, 0x44($sp)
/* 0A34 */ lw     $s1, 0x48($sp)
/* 0A38 */ lw     $s2, 0x4C($sp)
/* 0A3C */ lw     $s3, 0x50($sp)
/* 0A40 */ lw     $s4, 0x54($sp)
/* 0A44 */ lw     $s5, 0x58($sp)
/* 0A48 */ lw     $s6, 0x5C($sp)
/* 0A4C */ lw     $s7, 0x60($sp)
/* 0A50 */ lw     $fp, 0x68($sp)
/* 0A54 */ jr     $ra
/* 0A58 */ addiu  $sp, $sp, 0xE0
/* 0A5C */ nop

dll_rodata
ro_0:
    .word 0x3F6FBE77  # 0.9365f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
