# DLL 608 (id 0x818F): WM_GeneralScale (objects: WM_GeneralScale)
# text 0x8F0, rodata 0x150, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WM_GeneralScale_ctor
dll_dtor   WM_GeneralScale_dtor
dll_export WM_GeneralScale_setup  # 0
dll_export WM_GeneralScale_control  # 1
dll_export WM_GeneralScale_update  # 2
dll_export WM_GeneralScale_print  # 3
dll_export WM_GeneralScale_free  # 4
dll_export WM_GeneralScale_getModelFlags  # 5
dll_export WM_GeneralScale_getStateSize  # 6
dll_header_end

dll_got
got_import objDrawModel, 0x10
got_import gDLL_partfx, 0x14
got_import gDLL_amsfx, 0x18
got_import dlSetEnvColour, 0x1C
got_import dlSetPrimColour, 0x20
got_import dlSetGeometryMode, 0x24
got_import dlSetCombine, 0x28
got_import dlSetOtherMode, 0x2C
got_import camPushTransform, 0x30
got_import dlTriangles, 0x34
got_import D_8008C958, 0x38
dll_gp_relocs
    .word WM_GeneralScale_setup
    .word WM_GeneralScale_print
    .word WM_GeneralScale_seqCallback
    .word WM_GeneralScale_drawBeam
dll_data_relocs
dll_got_end

dll_text

glabel WM_GeneralScale_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WM_GeneralScale_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WM_GeneralScale_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ sw     $a1, 0x4($sp)
/* 0028 */ sw     $a2, 0x8($sp)
/* 002C */ lw     $t6, GOT_text($gp)
/* 0030 */ lw     $v0, 0xB8($a0)
/* 0034 */ mtc1   $zero, $f4
/* 0038 */ addiu  $t6, $t6, %lo(WM_GeneralScale_seqCallback)
/* 003C */ sw     $t6, 0xBC($a0)
/* 0040 */ addiu  $t7, $zero, 0x1
/* 0044 */ sb     $t7, 0x4($v0)
/* 0048 */ swc1   $f4, 0x0($v0)
/* 004C */ jr     $ra
/* 0050 */ nop

# export 1
glabel WM_GeneralScale_control
/* 0054 */ sw     $a0, 0x0($sp)
/* 0058 */ jr     $ra
/* 005C */ nop

# export 2
glabel WM_GeneralScale_update
/* 0060 */ sw     $a0, 0x0($sp)
/* 0064 */ jr     $ra
/* 0068 */ nop

# export 3
glabel WM_GeneralScale_print
/* 006C */ lui    $gp, 0x0
/* 0070 */ ori    $gp, $gp, 0x0
/* 0074 */ nop
/* 0078 */ addiu  $sp, $sp, -0x28
/* 007C */ sw     $ra, 0x24($sp)
/* 0080 */ sw     $gp, 0x20($sp)
/* 0084 */ sw     $a1, 0x2C($sp)
/* 0088 */ sw     $a2, 0x30($sp)
/* 008C */ sw     $a3, 0x34($sp)
/* 0090 */ lw     $v0, 0xB8($a0)
/* 0094 */ addiu  $at, $zero, 0x1
/* 0098 */ lbu    $v1, 0x4($v0)
/* 009C */ beq    $v1, $at, .L114
/* 00A0 */ addiu  $at, $zero, 0x2
/* 00A4 */ beq    $v1, $at, .LB8
/* 00A8 */ lw     $a1, 0x2C($sp)
/* 00AC */ addiu  $at, $zero, 0x3
/* 00B0 */ bnel   $v1, $at, .LE4
/* 00B4 */ lb     $t7, 0x3F($sp)
.LB8:
/* 00B8 */ lw     $t9, GOT_text($gp)
/* 00BC */ lw     $t6, 0x38($sp)
/* 00C0 */ lw     $a2, 0x30($sp)
/* 00C4 */ addiu  $t9, $t9, %lo(WM_GeneralScale_drawBeam)
/* 00C8 */ lw     $a3, 0x34($sp)
/* 00CC */ sw     $a0, 0x28($sp)
/* 00D0 */ jalr   $t9
/* 00D4 */ sw     $t6, 0x10($sp)
/* 00D8 */ lw     $gp, 0x20($sp)
/* 00DC */ lw     $a0, 0x28($sp)
/* 00E0 */ lb     $t7, 0x3F($sp)
.LE4:
/* 00E4 */ lw     $a1, 0x2C($sp)
/* 00E8 */ lw     $a2, 0x30($sp)
/* 00EC */ beqz   $t7, .L114
/* 00F0 */ lw     $t8, 0x38($sp)
/* 00F4 */ lw     $t9, GOT_objDrawModel($gp)
/* 00F8 */ lui    $at, 0x3F80
/* 00FC */ mtc1   $at, $f4
/* 0100 */ lw     $a3, 0x34($sp)
/* 0104 */ sw     $t8, 0x10($sp)
/* 0108 */ jalr   $t9
/* 010C */ swc1   $f4, 0x14($sp)
/* 0110 */ lw     $gp, 0x20($sp)
.L114:
/* 0114 */ lw     $ra, 0x24($sp)
/* 0118 */ addiu  $sp, $sp, 0x28
/* 011C */ jr     $ra
/* 0120 */ nop

# export 4
glabel WM_GeneralScale_free
/* 0124 */ sw     $a0, 0x0($sp)
/* 0128 */ sw     $a1, 0x4($sp)
/* 012C */ jr     $ra
/* 0130 */ nop

# export 5
glabel WM_GeneralScale_getModelFlags
/* 0134 */ sw     $a0, 0x0($sp)
/* 0138 */ addiu  $v0, $zero, 0x9
/* 013C */ jr     $ra
/* 0140 */ nop

# export 6
glabel WM_GeneralScale_getStateSize
/* 0144 */ sw     $a0, 0x0($sp)
/* 0148 */ sw     $a1, 0x4($sp)
/* 014C */ addiu  $v0, $zero, 0x8
/* 0150 */ jr     $ra
/* 0154 */ nop

# sequence callback; events 1-4 open, close or stop the light beam with sounds
glabel WM_GeneralScale_seqCallback
/* 0158 */ lui    $gp, 0x0
/* 015C */ ori    $gp, $gp, 0x0
/* 0160 */ nop
/* 0164 */ addiu  $sp, $sp, -0x70
/* 0168 */ sw     $s6, 0x4C($sp)
/* 016C */ sw     $s1, 0x38($sp)
/* 0170 */ or     $s1, $a0, $zero
/* 0174 */ or     $s6, $a2, $zero
/* 0178 */ sw     $ra, 0x5C($sp)
/* 017C */ sw     $fp, 0x58($sp)
/* 0180 */ sw     $gp, 0x54($sp)
/* 0184 */ sw     $s7, 0x50($sp)
/* 0188 */ sw     $s5, 0x48($sp)
/* 018C */ sw     $s4, 0x44($sp)
/* 0190 */ sw     $s3, 0x40($sp)
/* 0194 */ sw     $s2, 0x3C($sp)
/* 0198 */ sw     $s0, 0x34($sp)
/* 019C */ sdc1   $f22, 0x28($sp)
/* 01A0 */ sdc1   $f20, 0x20($sp)
/* 01A4 */ sw     $a1, 0x74($sp)
/* 01A8 */ sw     $a3, 0x7C($sp)
/* 01AC */ lbu    $t6, 0x98($s6)
/* 01B0 */ lw     $s0, 0xB8($s1)
/* 01B4 */ or     $s4, $zero, $zero
/* 01B8 */ blez   $t6, .L378
/* 01BC */ or     $s2, $s6, $zero
/* 01C0 */ lui    $at, 0x4448
/* 01C4 */ mtc1   $at, $f20
/* 01C8 */ mtc1   $zero, $f22
/* 01CC */ addiu  $fp, $zero, 0x2
/* 01D0 */ addiu  $s7, $zero, 0x3
/* 01D4 */ lw     $s5, GOT_gDLL_partfx($gp)
/* 01D8 */ lw     $s3, GOT_gDLL_amsfx($gp)
/* 01DC */ lbu    $t7, 0x8E($s2)
.L1E0:
/* 01E0 */ sltiu  $at, $t7, 0x5
/* 01E4 */ beql   $at, $zero, .L360
/* 01E8 */ sb     $zero, 0x8E($s2)
/* 01EC */ lw     $at, GOT_ro($gp)
/* 01F0 */ sll    $t7, $t7, 2
/* 01F4 */ addu   $at, $at, $t7
/* 01F8 */ lw     $t7, %lo(jtbl_120)($at)
/* 01FC */ addu   $t7, $t7, $gp
/* 0200 */ jr     $t7
/* 0204 */ nop
.L208:
/* 0208 */ addiu  $t8, $zero, 0x1
/* 020C */ b      .L35C
/* 0210 */ sb     $t8, 0x4($s0)
.L214:
/* 0214 */ sb     $fp, 0x4($s0)
/* 0218 */ lw     $t1, 0x0($s5)
/* 021C */ addiu  $t9, $zero, -0x1
/* 0220 */ addiu  $t0, $sp, 0x64
/* 0224 */ sw     $t0, 0x14($sp)
/* 0228 */ sw     $t9, 0x10($sp)
/* 022C */ lw     $t2, 0x0($t1)
/* 0230 */ or     $a0, $s1, $zero
/* 0234 */ addiu  $a1, $zero, 0x556
/* 0238 */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 023C */ or     $a2, $zero, $zero
/* 0240 */ or     $a3, $fp, $zero
/* 0244 */ jalr   $t9
/* 0248 */ nop
/* 024C */ lw     $t3, 0x0($s3)
/* 0250 */ sw     $zero, 0x10($sp)
/* 0254 */ sw     $zero, 0x14($sp)
/* 0258 */ sw     $zero, 0x18($sp)
/* 025C */ lw     $t4, 0x0($t3)
/* 0260 */ lw     $gp, 0x54($sp)
/* 0264 */ or     $a0, $s1, $zero
/* 0268 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 026C */ addiu  $a1, $zero, 0xB63
/* 0270 */ addiu  $a2, $zero, 0x7F
/* 0274 */ jalr   $t9
/* 0278 */ or     $a3, $zero, $zero
/* 027C */ lw     $t5, 0x0($s3)
/* 0280 */ sw     $zero, 0x10($sp)
/* 0284 */ sw     $zero, 0x14($sp)
/* 0288 */ sw     $zero, 0x18($sp)
/* 028C */ lw     $t6, 0x0($t5)
/* 0290 */ lw     $gp, 0x54($sp)
/* 0294 */ or     $a0, $s1, $zero
/* 0298 */ lw     $t9, 0xC($t6)  # gDLL_amsfx[2]
/* 029C */ addiu  $a1, $zero, 0xB64
/* 02A0 */ addiu  $a2, $zero, 0x7F
/* 02A4 */ jalr   $t9
/* 02A8 */ or     $a3, $zero, $zero
/* 02AC */ lw     $gp, 0x54($sp)
/* 02B0 */ b      .L35C
/* 02B4 */ swc1   $f22, 0x0($s0)
.L2B8:
/* 02B8 */ sb     $s7, 0x4($s0)
/* 02BC */ lw     $t8, 0x0($s5)
/* 02C0 */ addiu  $t7, $zero, -0x1
/* 02C4 */ sw     $t7, 0x10($sp)
/* 02C8 */ sw     $zero, 0x14($sp)
/* 02CC */ lw     $t0, 0x0($t8)
/* 02D0 */ or     $a0, $s1, $zero
/* 02D4 */ addiu  $a1, $zero, 0x556
/* 02D8 */ lw     $t9, 0x8($t0)  # gDLL_partfx[1]
/* 02DC */ or     $a2, $zero, $zero
/* 02E0 */ or     $a3, $fp, $zero
/* 02E4 */ jalr   $t9
/* 02E8 */ nop
/* 02EC */ lw     $t1, 0x0($s3)
/* 02F0 */ sw     $zero, 0x10($sp)
/* 02F4 */ sw     $zero, 0x14($sp)
/* 02F8 */ sw     $zero, 0x18($sp)
/* 02FC */ lw     $t2, 0x0($t1)
/* 0300 */ lw     $gp, 0x54($sp)
/* 0304 */ or     $a0, $s1, $zero
/* 0308 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 030C */ addiu  $a1, $zero, 0xB63
/* 0310 */ addiu  $a2, $zero, 0x7F
/* 0314 */ jalr   $t9
/* 0318 */ or     $a3, $zero, $zero
/* 031C */ lw     $t3, 0x0($s3)
/* 0320 */ sw     $zero, 0x10($sp)
/* 0324 */ sw     $zero, 0x14($sp)
/* 0328 */ sw     $zero, 0x18($sp)
/* 032C */ lw     $t4, 0x0($t3)
/* 0330 */ lw     $gp, 0x54($sp)
/* 0334 */ or     $a0, $s1, $zero
/* 0338 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 033C */ addiu  $a1, $zero, 0xB64
/* 0340 */ addiu  $a2, $zero, 0x7F
/* 0344 */ jalr   $t9
/* 0348 */ or     $a3, $zero, $zero
/* 034C */ lw     $gp, 0x54($sp)
/* 0350 */ b      .L35C
/* 0354 */ swc1   $f20, 0x0($s0)
.L358:
/* 0358 */ sb     $zero, 0x4($s0)
.L35C:
/* 035C */ sb     $zero, 0x8E($s2)
.L360:
/* 0360 */ lbu    $t5, 0x98($s6)
/* 0364 */ addiu  $s4, $s4, 0x1
/* 0368 */ addiu  $s2, $s2, 0x1
/* 036C */ slt    $at, $s4, $t5
/* 0370 */ bnel   $at, $zero, .L1E0
/* 0374 */ lbu    $t7, 0x8E($s2)
.L378:
/* 0378 */ or     $v0, $zero, $zero
/* 037C */ lw     $ra, 0x5C($sp)
/* 0380 */ ldc1   $f20, 0x20($sp)
/* 0384 */ ldc1   $f22, 0x28($sp)
/* 0388 */ lw     $s0, 0x34($sp)
/* 038C */ lw     $s1, 0x38($sp)
/* 0390 */ lw     $s2, 0x3C($sp)
/* 0394 */ lw     $s3, 0x40($sp)
/* 0398 */ lw     $s4, 0x44($sp)
/* 039C */ lw     $s5, 0x48($sp)
/* 03A0 */ lw     $s6, 0x4C($sp)
/* 03A4 */ lw     $s7, 0x50($sp)
/* 03A8 */ lw     $fp, 0x58($sp)
/* 03AC */ jr     $ra
/* 03B0 */ addiu  $sp, $sp, 0x70

# draws two mirrored cones of light whose length grows or shrinks, and particles at the ends
glabel WM_GeneralScale_drawBeam
/* 03B4 */ lui    $gp, 0x0
/* 03B8 */ ori    $gp, $gp, 0x0
/* 03BC */ nop
/* 03C0 */ addiu  $sp, $sp, -0x88
/* 03C4 */ sw     $s4, 0x30($sp)
/* 03C8 */ sw     $s2, 0x28($sp)
/* 03CC */ or     $s2, $a1, $zero
/* 03D0 */ or     $s4, $a0, $zero
/* 03D4 */ sw     $ra, 0x3C($sp)
/* 03D8 */ sw     $gp, 0x38($sp)
/* 03DC */ sw     $s5, 0x34($sp)
/* 03E0 */ sw     $s3, 0x2C($sp)
/* 03E4 */ sw     $s1, 0x24($sp)
/* 03E8 */ sw     $s0, 0x20($sp)
/* 03EC */ sw     $a2, 0x90($sp)
/* 03F0 */ sw     $a3, 0x94($sp)
/* 03F4 */ lw     $t6, 0x94($sp)
/* 03F8 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 03FC */ lw     $s5, 0xB8($s4)
/* 0400 */ lw     $s1, 0x0($t6)
/* 0404 */ addiu  $t7, $zero, 0xFF
/* 0408 */ sw     $t7, 0x10($sp)
/* 040C */ or     $a0, $s2, $zero
/* 0410 */ addiu  $a1, $zero, 0xFF
/* 0414 */ addiu  $a2, $zero, 0xFF
/* 0418 */ addiu  $a3, $zero, 0xFF
/* 041C */ jalr   $t9
/* 0420 */ sw     $s1, 0x84($sp)
/* 0424 */ lw     $gp, 0x38($sp)
/* 0428 */ addiu  $t8, $zero, 0x80
/* 042C */ sw     $t8, 0x10($sp)
/* 0430 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 0434 */ or     $a0, $s2, $zero
/* 0438 */ addiu  $a1, $zero, 0xFF
/* 043C */ addiu  $a2, $zero, 0xFF
/* 0440 */ jalr   $t9
/* 0444 */ addiu  $a3, $zero, 0xFF
/* 0448 */ lw     $gp, 0x38($sp)
/* 044C */ lw     $v0, 0x0($s2)
/* 0450 */ lui    $t1, 0x21
/* 0454 */ ori    $t1, $t1, 0x5
/* 0458 */ lui    $t9, 0xD900
/* 045C */ sw     $t9, 0x0($v0)
/* 0460 */ sw     $t1, 0x4($v0)
/* 0464 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 0468 */ or     $a0, $s2, $zero
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x38($sp)
/* 0478 */ lw     $v0, 0x0($s2)
/* 047C */ lui    $t2, 0xFC12
/* 0480 */ ori    $t2, $t2, 0x1603
/* 0484 */ addiu  $t3, $zero, -0x8
/* 0488 */ sw     $t3, 0x4($v0)
/* 048C */ sw     $t2, 0x0($v0)
/* 0490 */ lw     $t9, GOT_dlSetCombine($gp)
/* 0494 */ or     $a0, $s2, $zero
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ lw     $gp, 0x38($sp)
/* 04A4 */ lui    $at, 0x4040
/* 04A8 */ mtc1   $at, $f0
/* 04AC */ lw     $t4, GOT_ro($gp)
/* 04B0 */ lw     $v0, GOT_ro($gp)
/* 04B4 */ lw     $a3, GOT_ro($gp)
/* 04B8 */ addiu  $v1, $t4, %lo(ro_F0)
/* 04BC */ or     $a0, $v1, $zero
/* 04C0 */ addiu  $t0, $zero, 0x320
/* 04C4 */ addiu  $a2, $zero, 0x40
/* 04C8 */ addiu  $a1, $zero, 0xFF
/* 04CC */ addiu  $v0, $v0, %lo(ro_C0)
/* 04D0 */ addiu  $a3, $a3, %lo(jtbl_120)
.L4D4:
/* 04D4 */ sltu   $at, $v0, $v1
/* 04D8 */ beql   $at, $zero, .L4F8
/* 04DC */ sh     $t0, 0x2($s1)
/* 04E0 */ lwc1   $f4, 0x0($s5)
/* 04E4 */ trunc.w.s $f6, $f4
/* 04E8 */ mfc1   $t6, $f6
/* 04EC */ b      .L4F8
/* 04F0 */ sh     $t6, 0x2($s1)
/* 04F4 */ sh     $t0, 0x2($s1)
.L4F8:
/* 04F8 */ sltu   $at, $v0, $a0
/* 04FC */ beql   $at, $zero, .L538
/* 0500 */ lwc1   $f8, 0x0($v0)
/* 0504 */ lwc1   $f8, 0x0($v0)
/* 0508 */ mul.s  $f10, $f8, $f0
/* 050C */ trunc.w.s $f16, $f10
/* 0510 */ mfc1   $t8, $f16
/* 0514 */ nop
/* 0518 */ sh     $t8, 0x0($s1)
/* 051C */ lwc1   $f18, 0x8($v0)
/* 0520 */ mul.s  $f4, $f18, $f0
/* 0524 */ trunc.w.s $f6, $f4
/* 0528 */ mfc1   $t1, $f6
/* 052C */ b      .L564
/* 0530 */ sh     $t1, 0x4($s1)
/* 0534 */ lwc1   $f8, 0x0($v0)
.L538:
/* 0538 */ mul.s  $f10, $f8, $f0
/* 053C */ trunc.w.s $f16, $f10
/* 0540 */ mfc1   $t3, $f16
/* 0544 */ nop
/* 0548 */ sh     $t3, 0x0($s1)
/* 054C */ lwc1   $f18, 0x8($v0)
/* 0550 */ mul.s  $f4, $f18, $f0
/* 0554 */ trunc.w.s $f6, $f4
/* 0558 */ mfc1   $t5, $f6
/* 055C */ nop
/* 0560 */ sh     $t5, 0x4($s1)
.L564:
/* 0564 */ addiu  $v0, $v0, 0xC
/* 0568 */ sltu   $at, $v0, $a3
/* 056C */ sb     $a1, 0xC($s1)
/* 0570 */ sb     $zero, 0xD($s1)
/* 0574 */ sb     $zero, 0xE($s1)
/* 0578 */ sb     $a2, 0xF($s1)
/* 057C */ bnez   $at, .L4D4
/* 0580 */ addiu  $s1, $s1, 0x10
/* 0584 */ lw     $v0, 0x0($s2)
/* 0588 */ lui    $t6, 0xEF18
/* 058C */ lui    $t7, 0xCB10
/* 0590 */ ori    $t7, $t7, 0x4B70
/* 0594 */ ori    $t6, $t6, 0x2C00
/* 0598 */ sw     $t6, 0x0($v0)
/* 059C */ sw     $t7, 0x4($v0)
/* 05A0 */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 05A4 */ or     $a0, $s2, $zero
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lwc1   $f8, 0x18($s4)
/* 05B4 */ lui    $at, 0x41F0
/* 05B8 */ mtc1   $at, $f16
/* 05BC */ swc1   $f8, 0x70($sp)
/* 05C0 */ lwc1   $f10, 0x1C($s4)
/* 05C4 */ lw     $gp, 0x38($sp)
/* 05C8 */ mtc1   $zero, $f8
/* 05CC */ add.s  $f18, $f10, $f16
/* 05D0 */ lw     $at, GOT_ro($gp)
/* 05D4 */ lw     $t9, GOT_camPushTransform($gp)
/* 05D8 */ addiu  $s3, $sp, 0x64
/* 05DC */ swc1   $f18, 0x74($sp)
/* 05E0 */ lwc1   $f4, 0x20($s4)
/* 05E4 */ lwc1   $f6, %lo(ro_134)($at)
/* 05E8 */ or     $a2, $s3, $zero
/* 05EC */ swc1   $f4, 0x78($sp)
/* 05F0 */ lh     $t8, 0x0($s4)
/* 05F4 */ sh     $zero, 0x66($sp)
/* 05F8 */ sh     $zero, 0x68($sp)
/* 05FC */ sw     $zero, 0x14($sp)
/* 0600 */ or     $a0, $s2, $zero
/* 0604 */ lw     $a1, 0x90($sp)
/* 0608 */ lui    $a3, 0x3F80
/* 060C */ swc1   $f8, 0x10($sp)
/* 0610 */ swc1   $f6, 0x6C($sp)
/* 0614 */ jalr   $t9
/* 0618 */ sh     $t8, 0x64($sp)
/* 061C */ lw     $gp, 0x38($sp)
/* 0620 */ lw     $v0, 0x0($s2)
/* 0624 */ lui    $t1, 0x100
/* 0628 */ ori    $t1, $t1, 0x8010
/* 062C */ addiu  $t9, $v0, 0x8
/* 0630 */ sw     $t9, 0x0($s2)
/* 0634 */ sw     $t1, 0x0($v0)
/* 0638 */ lw     $s0, 0x84($sp)
/* 063C */ lui    $at, 0x8000
/* 0640 */ or     $a0, $s2, $zero
/* 0644 */ addu   $s0, $s0, $at
/* 0648 */ sw     $s0, 0x4($v0)
/* 064C */ lw     $t9, GOT_dlTriangles($gp)
/* 0650 */ lw     $a1, GOT_ro($gp)
/* 0654 */ addiu  $a2, $zero, 0xC
/* 0658 */ jalr   $t9
/* 065C */ addiu  $a1, $a1, %lo(ro_0)
/* 0660 */ lwc1   $f10, 0x18($s4)
/* 0664 */ lui    $at, 0x41F0
/* 0668 */ mtc1   $at, $f18
/* 066C */ swc1   $f10, 0x70($sp)
/* 0670 */ lwc1   $f16, 0x1C($s4)
/* 0674 */ lw     $gp, 0x38($sp)
/* 0678 */ mtc1   $zero, $f10
/* 067C */ add.s  $f4, $f16, $f18
/* 0680 */ lw     $at, GOT_ro($gp)
/* 0684 */ lw     $t9, GOT_camPushTransform($gp)
/* 0688 */ addiu  $t3, $zero, 0x7FFF
/* 068C */ swc1   $f4, 0x74($sp)
/* 0690 */ lwc1   $f6, 0x20($s4)
/* 0694 */ lwc1   $f8, %lo(ro_138)($at)
/* 0698 */ or     $a0, $s2, $zero
/* 069C */ swc1   $f6, 0x78($sp)
/* 06A0 */ lh     $t2, 0x0($s4)
/* 06A4 */ sh     $t3, 0x66($sp)
/* 06A8 */ sh     $zero, 0x68($sp)
/* 06AC */ sw     $zero, 0x14($sp)
/* 06B0 */ lw     $a1, 0x90($sp)
/* 06B4 */ or     $a2, $s3, $zero
/* 06B8 */ lui    $a3, 0x3F80
/* 06BC */ swc1   $f10, 0x10($sp)
/* 06C0 */ swc1   $f8, 0x6C($sp)
/* 06C4 */ jalr   $t9
/* 06C8 */ sh     $t2, 0x64($sp)
/* 06CC */ lw     $gp, 0x38($sp)
/* 06D0 */ lw     $v0, 0x0($s2)
/* 06D4 */ lui    $t5, 0x100
/* 06D8 */ ori    $t5, $t5, 0x8010
/* 06DC */ addiu  $t4, $v0, 0x8
/* 06E0 */ sw     $t4, 0x0($s2)
/* 06E4 */ sw     $s0, 0x4($v0)
/* 06E8 */ sw     $t5, 0x0($v0)
/* 06EC */ lw     $t9, GOT_dlTriangles($gp)
/* 06F0 */ lw     $a1, GOT_ro($gp)
/* 06F4 */ or     $a0, $s2, $zero
/* 06F8 */ addiu  $a2, $zero, 0xC
/* 06FC */ jalr   $t9
/* 0700 */ addiu  $a1, $a1, %lo(ro_0)
/* 0704 */ lw     $gp, 0x38($sp)
/* 0708 */ mtc1   $zero, $f0
/* 070C */ addiu  $s0, $zero, 0x7
/* 0710 */ lw     $at, GOT_ro($gp)
/* 0714 */ swc1   $f0, 0x70($sp)
/* 0718 */ lwc1   $f16, 0x0($s5)
/* 071C */ lwc1   $f18, %lo(ro_13C)($at)
/* 0720 */ lui    $at, 0x41F0
/* 0724 */ mtc1   $at, $f6
/* 0728 */ mul.s  $f4, $f16, $f18
/* 072C */ lui    $at, 0x3F80
/* 0730 */ mtc1   $at, $f10
/* 0734 */ sh     $zero, 0x64($sp)
/* 0738 */ sh     $zero, 0x66($sp)
/* 073C */ sh     $zero, 0x68($sp)
/* 0740 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 0744 */ add.s  $f8, $f4, $f6
/* 0748 */ swc1   $f0, 0x78($sp)
/* 074C */ swc1   $f10, 0x6C($sp)
/* 0750 */ swc1   $f8, 0x74($sp)
.L754:
/* 0754 */ lw     $t7, 0x0($s2)
/* 0758 */ addiu  $t6, $zero, -0x1
/* 075C */ sw     $t6, 0x10($sp)
/* 0760 */ sw     $zero, 0x14($sp)
/* 0764 */ lw     $t8, 0x0($t7)
/* 0768 */ or     $a0, $s4, $zero
/* 076C */ addiu  $a1, $zero, 0x55E
/* 0770 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0774 */ or     $a2, $s3, $zero
/* 0778 */ addiu  $a3, $zero, 0x2
/* 077C */ jalr   $t9
/* 0780 */ nop
/* 0784 */ or     $v0, $s0, $zero
/* 0788 */ lw     $gp, 0x38($sp)
/* 078C */ bnez   $s0, .L754
/* 0790 */ addiu  $s0, $s0, -0x1
/* 0794 */ lw     $at, GOT_ro($gp)
/* 0798 */ lwc1   $f16, 0x0($s5)
/* 079C */ addiu  $s0, $zero, 0x7
/* 07A0 */ lwc1   $f18, %lo(ro_140)($at)
/* 07A4 */ lui    $at, 0x41F0
/* 07A8 */ mtc1   $at, $f6
/* 07AC */ mul.s  $f4, $f16, $f18
/* 07B0 */ sub.s  $f8, $f6, $f4
/* 07B4 */ swc1   $f8, 0x74($sp)
.L7B8:
/* 07B8 */ lw     $t2, 0x0($s2)
/* 07BC */ addiu  $t1, $zero, -0x1
/* 07C0 */ sw     $t1, 0x10($sp)
/* 07C4 */ sw     $zero, 0x14($sp)
/* 07C8 */ lw     $t3, 0x0($t2)
/* 07CC */ or     $a0, $s4, $zero
/* 07D0 */ addiu  $a1, $zero, 0x55E
/* 07D4 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 07D8 */ or     $a2, $s3, $zero
/* 07DC */ addiu  $a3, $zero, 0x2
/* 07E0 */ jalr   $t9
/* 07E4 */ nop
/* 07E8 */ or     $v0, $s0, $zero
/* 07EC */ lw     $gp, 0x38($sp)
/* 07F0 */ bnez   $s0, .L7B8
/* 07F4 */ addiu  $s0, $s0, -0x1
/* 07F8 */ lbu    $v0, 0x4($s5)
/* 07FC */ addiu  $v1, $zero, 0x2
/* 0800 */ addiu  $at, $zero, 0x3
/* 0804 */ bne    $v1, $v0, .L834
/* 0808 */ nop
/* 080C */ lui    $at, 0x4080
/* 0810 */ mtc1   $at, $f10
/* 0814 */ lw     $at, GOT_D_8008C958($gp)
/* 0818 */ lwc1   $f6, 0x0($s5)
/* 081C */ lbu    $v0, 0x4($s5)
/* 0820 */ lwc1   $f16, 0x0($at)
/* 0824 */ mul.s  $f18, $f10, $f16
/* 0828 */ add.s  $f4, $f6, $f18
/* 082C */ b      .L85C
/* 0830 */ swc1   $f4, 0x0($s5)
.L834:
/* 0834 */ bne    $v0, $at, .L85C
/* 0838 */ lui    $at, 0x4080
/* 083C */ mtc1   $at, $f8
/* 0840 */ lw     $at, GOT_D_8008C958($gp)
/* 0844 */ lwc1   $f6, 0x0($s5)
/* 0848 */ lbu    $v0, 0x4($s5)
/* 084C */ lwc1   $f10, 0x0($at)
/* 0850 */ mul.s  $f16, $f8, $f10
/* 0854 */ sub.s  $f18, $f6, $f16
/* 0858 */ swc1   $f18, 0x0($s5)
.L85C:
/* 085C */ bne    $v1, $v0, .L888
/* 0860 */ lui    $at, 0x4448
/* 0864 */ mtc1   $at, $f0
/* 0868 */ lwc1   $f4, 0x0($s5)
/* 086C */ c.le.s $f0, $f4
/* 0870 */ nop
/* 0874 */ bc1fl  .L88C
/* 0878 */ addiu  $at, $zero, 0x3
/* 087C */ swc1   $f0, 0x0($s5)
/* 0880 */ b      .L8BC
/* 0884 */ sb     $zero, 0x4($s5)
.L888:
/* 0888 */ addiu  $at, $zero, 0x3
.L88C:
/* 088C */ bnel   $v0, $at, .L8C0
/* 0890 */ lw     $t5, 0x94($sp)
/* 0894 */ mtc1   $zero, $f8
/* 0898 */ lwc1   $f10, 0x0($s5)
/* 089C */ c.le.s $f10, $f8
/* 08A0 */ nop
/* 08A4 */ bc1fl  .L8C0
/* 08A8 */ lw     $t5, 0x94($sp)
/* 08AC */ mtc1   $zero, $f6
/* 08B0 */ addiu  $t4, $zero, 0x1
/* 08B4 */ sb     $t4, 0x4($s5)
/* 08B8 */ swc1   $f6, 0x0($s5)
.L8BC:
/* 08BC */ lw     $t5, 0x94($sp)
.L8C0:
/* 08C0 */ sw     $s1, 0x0($t5)
/* 08C4 */ lw     $ra, 0x3C($sp)
/* 08C8 */ lw     $s0, 0x20($sp)
/* 08CC */ lw     $s1, 0x24($sp)
/* 08D0 */ lw     $s2, 0x28($sp)
/* 08D4 */ lw     $s3, 0x2C($sp)
/* 08D8 */ lw     $s4, 0x30($sp)
/* 08DC */ lw     $s5, 0x34($sp)
/* 08E0 */ jr     $ra
/* 08E4 */ addiu  $sp, $sp, 0x88
/* 08E8 */ nop
/* 08EC */ nop

dll_rodata
ro_0:
    .word 0x41020001  # 8.125f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41030201  # 8.18799f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41040605  # 8.25147f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41060705  # 8.37671f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41060203  # 8.37549f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41030706  # 8.18921f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41030107  # 8.18775f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41070105  # 8.43775f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41040100  # 8.25024f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41040501  # 8.25122f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41000204  # 8.00049f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x41020604  # 8.12647f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
ro_C0:
    .word 0xC3160000  # -150f
    .word 0x00000000
    .word 0xC3160000  # -150f
    .word 0x43160000  # 150f
    .word 0x00000000
    .word 0xC3160000  # -150f
    .word 0xC3160000  # -150f
    .word 0x00000000
    .word 0x43160000  # 150f
    .word 0x43160000  # 150f
    .word 0x00000000
    .word 0x43160000  # 150f
ro_F0:
    .word 0xC3160000  # -150f
    .word 0x43480000  # 200f
    .word 0xC3160000  # -150f
    .word 0x43160000  # 150f
    .word 0x43480000  # 200f
    .word 0xC3160000  # -150f
    .word 0xC3160000  # -150f
    .word 0x43480000  # 200f
    .word 0x43160000  # 150f
    .word 0x43160000  # 150f
    .word 0x43480000  # 200f
    .word 0x43160000  # 150f
jtbl_120:
    .gpword .L35C
    .gpword .L208
    .gpword .L214
    .gpword .L2B8
    .gpword .L358
ro_134:
    .word 0x3D4CCCCD  # 0.05f
ro_138:
    .word 0x3D4CCCCD  # 0.05f
ro_13C:
    .word 0x3D4CCCCD  # 0.05f
ro_140:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
