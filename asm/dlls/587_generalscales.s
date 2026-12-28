# DLL 587 (id 0x817A): generalscales (objects: generalscales)
# text 0xC90, rodata 0x150, data 0x0, bss 0x10
.include "dll.inc"

dll_header 7, 1, 0
dll_ctor   generalscales_ctor
dll_dtor   generalscales_dtor
dll_export generalscales_setup  # 0
dll_export generalscales_control  # 1
dll_export generalscales_update  # 2
dll_export generalscales_print  # 3
dll_export generalscales_free  # 4
dll_export generalscales_getModelFlags  # 5
dll_export generalscales_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_animseq, 0x10
got_import D_8008C954, 0x14
got_import objGetList, 0x18
got_import objFreeObject, 0x1C
got_import objDrawModel, 0x20
got_import gDLL_amsfx, 0x24
got_import gDLL_amseq2, 0x28
got_import gDLL_partfx, 0x2C
got_import dlSetEnvColour, 0x30
got_import dlSetPrimColour, 0x34
got_import dlSetGeometryMode, 0x38
got_import dlSetCombine, 0x3C
got_import dlSetOtherMode, 0x40
got_import camPushTransform, 0x44
got_import dlTriangles, 0x48
got_import D_8008C958, 0x4C
dll_gp_relocs
    .word generalscales_setup
    .word generalscales_control
    .word generalscales_print
    .word generalscales_free
    .word generalscales_handleSeqCommand
    .word generalscales_drawBeam
dll_data_relocs
dll_got_end

dll_text

glabel generalscales_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel generalscales_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel generalscales_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x28
/* 0028 */ lui    $at, 0x3F80
/* 002C */ sw     $s0, 0x14($sp)
/* 0030 */ mtc1   $at, $f0
/* 0034 */ or     $s0, $a1, $zero
/* 0038 */ sw     $ra, 0x1C($sp)
/* 003C */ sw     $gp, 0x18($sp)
/* 0040 */ sw     $a2, 0x30($sp)
/* 0044 */ or     $a3, $a0, $zero
/* 0048 */ addiu  $v1, $zero, -0x1
/* 004C */ lw     $a2, 0xB8($a3)
/* 0050 */ lh     $t6, 0x1A($s0)
/* 0054 */ lui    $at, 0x4F80
/* 0058 */ sh     $v1, 0x7A($a2)
/* 005C */ sh     $t6, 0x76($a2)
/* 0060 */ lbu    $t7, 0x24($s0)
/* 0064 */ mtc1   $t7, $f4
/* 0068 */ bgez   $t7, .L7C
/* 006C */ cvt.s.w $f6, $f4
/* 0070 */ mtc1   $at, $f8
/* 0074 */ nop
/* 0078 */ add.s  $f6, $f6, $f8
.L7C:
/* 007C */ add.s  $f10, $f6, $f0
/* 0080 */ sw     $v1, 0x28($a2)
/* 0084 */ div.s  $f16, $f0, $f10
/* 0088 */ swc1   $f16, 0x24($a2)
/* 008C */ lw     $v0, 0xDC($a3)
/* 0090 */ bnez   $v0, .LE4
/* 0094 */ nop
/* 0098 */ lh     $t8, 0x18($s0)
/* 009C */ addiu  $at, $zero, 0x1
/* 00A0 */ beq    $t8, $at, .LE4
/* 00A4 */ nop
/* 00A8 */ lw     $t9, GOT_gDLL_animseq($gp)
/* 00AC */ sw     $a3, 0x28($sp)
/* 00B0 */ or     $a0, $a2, $zero
/* 00B4 */ lw     $t9, 0x0($t9)
/* 00B8 */ or     $a1, $s0, $zero
/* 00BC */ lw     $t0, 0x0($t9)
/* 00C0 */ lw     $t9, 0x1C($t0)  # gDLL_animseq[6]
/* 00C4 */ jalr   $t9
/* 00C8 */ nop
/* 00CC */ lh     $t1, 0x18($s0)
/* 00D0 */ lw     $a3, 0x28($sp)
/* 00D4 */ lw     $gp, 0x18($sp)
/* 00D8 */ addiu  $t2, $t1, 0x1
/* 00DC */ b      .L170
/* 00E0 */ sw     $t2, 0xDC($a3)
.LE4:
/* 00E4 */ beqz   $v0, .L170
/* 00E8 */ nop
/* 00EC */ lh     $t3, 0x18($s0)
/* 00F0 */ addiu  $t4, $t3, 0x1
/* 00F4 */ beq    $v0, $t4, .L170
/* 00F8 */ nop
/* 00FC */ lw     $t5, GOT_gDLL_animseq($gp)
/* 0100 */ sw     $a2, 0x24($sp)
/* 0104 */ sw     $a3, 0x28($sp)
/* 0108 */ lw     $t5, 0x0($t5)
/* 010C */ or     $a0, $a2, $zero
/* 0110 */ lw     $t6, 0x0($t5)
/* 0114 */ lw     $t9, 0x24($t6)  # gDLL_animseq[8]
/* 0118 */ jalr   $t9
/* 011C */ nop
/* 0120 */ lh     $v0, 0x18($s0)
/* 0124 */ addiu  $v1, $zero, -0x1
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ lw     $a2, 0x24($sp)
/* 0130 */ beq    $v1, $v0, .L168
/* 0134 */ lw     $a3, 0x28($sp)
/* 0138 */ lw     $t7, GOT_gDLL_animseq($gp)
/* 013C */ sw     $a3, 0x28($sp)
/* 0140 */ or     $a0, $a2, $zero
/* 0144 */ lw     $t7, 0x0($t7)
/* 0148 */ or     $a1, $s0, $zero
/* 014C */ lw     $t8, 0x0($t7)
/* 0150 */ lw     $t9, 0x1C($t8)  # gDLL_animseq[6]
/* 0154 */ jalr   $t9
/* 0158 */ nop
/* 015C */ lw     $gp, 0x18($sp)
/* 0160 */ lw     $a3, 0x28($sp)
/* 0164 */ lh     $v0, 0x18($s0)
.L168:
/* 0168 */ addiu  $t0, $v0, 0x1
/* 016C */ sw     $t0, 0xDC($a3)
.L170:
/* 0170 */ lw     $v0, GOT_bss($gp)
/* 0174 */ mtc1   $zero, $f18
/* 0178 */ addiu  $v0, $v0, %lo(bss_0)
/* 017C */ sb     $zero, 0x4($v0)
/* 0180 */ swc1   $f18, 0x0($v0)
/* 0184 */ lw     $ra, 0x1C($sp)
/* 0188 */ lw     $s0, 0x14($sp)
/* 018C */ jr     $ra
/* 0190 */ addiu  $sp, $sp, 0x28

# export 1
glabel generalscales_control
/* 0194 */ lui    $gp, 0x0
/* 0198 */ ori    $gp, $gp, 0x0
/* 019C */ nop
/* 01A0 */ addiu  $sp, $sp, -0x50
/* 01A4 */ sw     $ra, 0x1C($sp)
/* 01A8 */ sw     $gp, 0x18($sp)
/* 01AC */ sw     $s0, 0x14($sp)
/* 01B0 */ lw     $v0, 0x4C($a0)
/* 01B4 */ beql   $v0, $zero, .L330
/* 01B8 */ lw     $ra, 0x1C($sp)
/* 01BC */ lh     $t6, 0x18($v0)
/* 01C0 */ addiu  $at, $zero, -0x1
/* 01C4 */ beql   $t6, $at, .L330
/* 01C8 */ lw     $ra, 0x1C($sp)
/* 01CC */ lw     $t7, GOT_gDLL_animseq($gp)
/* 01D0 */ sw     $a0, 0x50($sp)
/* 01D4 */ lw     $a1, GOT_D_8008C954($gp)
/* 01D8 */ lw     $t7, 0x0($t7)
/* 01DC */ lbu    $a1, 0x0($a1)
/* 01E0 */ lw     $t8, 0x0($t7)
/* 01E4 */ lw     $t9, 0x14($t8)  # gDLL_animseq[4]
/* 01E8 */ jalr   $t9
/* 01EC */ nop
/* 01F0 */ lw     $gp, 0x18($sp)
/* 01F4 */ sw     $v0, 0x4C($sp)
/* 01F8 */ lw     $a0, 0x50($sp)
/* 01FC */ lw     $t9, GOT_text($gp)
/* 0200 */ addiu  $t9, $t9, %lo(generalscales_handleSeqCommand)
/* 0204 */ jalr   $t9
/* 0208 */ nop
/* 020C */ lw     $t3, 0x4C($sp)
/* 0210 */ lw     $gp, 0x18($sp)
/* 0214 */ lw     $v0, 0x50($sp)
/* 0218 */ beql   $t3, $zero, .L330
/* 021C */ lw     $ra, 0x1C($sp)
/* 0220 */ lh     $t4, 0xB4($v0)
/* 0224 */ addiu  $t2, $zero, -0x2
/* 0228 */ addiu  $a0, $sp, 0x4C
/* 022C */ bnel   $t2, $t4, .L330
/* 0230 */ lw     $ra, 0x1C($sp)
/* 0234 */ lw     $a2, 0xB8($v0)
/* 0238 */ lw     $t9, GOT_objGetList($gp)
/* 023C */ addiu  $a1, $sp, 0x30
/* 0240 */ lb     $s0, 0x63($a2)
/* 0244 */ jalr   $t9
/* 0248 */ sw     $zero, 0x38($sp)
/* 024C */ lw     $t5, 0x30($sp)
/* 0250 */ lw     $gp, 0x18($sp)
/* 0254 */ lw     $t1, 0x38($sp)
/* 0258 */ addiu  $t2, $zero, -0x2
/* 025C */ or     $a3, $zero, $zero
/* 0260 */ blez   $t5, .L2C8
/* 0264 */ sw     $zero, 0x4C($sp)
/* 0268 */ or     $a1, $v0, $zero
/* 026C */ addiu  $t0, $zero, 0x10
.L270:
/* 0270 */ lw     $v1, 0x0($a1)
/* 0274 */ lw     $t8, 0x4C($sp)
/* 0278 */ lh     $a0, 0xB4($v1)
/* 027C */ bne    $s0, $a0, .L288
/* 0280 */ nop
/* 0284 */ or     $t1, $v1, $zero
.L288:
/* 0288 */ bnel   $t2, $a0, .L2B4
/* 028C */ lw     $t3, 0x30($sp)
/* 0290 */ lh     $t6, 0x44($v1)
/* 0294 */ bnel   $t0, $t6, .L2B4
/* 0298 */ lw     $t3, 0x30($sp)
/* 029C */ lw     $a2, 0xB8($v1)
/* 02A0 */ lb     $t7, 0x63($a2)
/* 02A4 */ bnel   $s0, $t7, .L2B4
/* 02A8 */ lw     $t3, 0x30($sp)
/* 02AC */ addiu  $a3, $a3, 0x1
/* 02B0 */ lw     $t3, 0x30($sp)
.L2B4:
/* 02B4 */ addiu  $t9, $t8, 0x1
/* 02B8 */ sw     $t9, 0x4C($sp)
/* 02BC */ slt    $at, $t9, $t3
/* 02C0 */ bnez   $at, .L270
/* 02C4 */ addiu  $a1, $a1, 0x4
.L2C8:
/* 02C8 */ slti   $at, $a3, 0x2
/* 02CC */ beql   $at, $zero, .L314
/* 02D0 */ lw     $a0, 0x50($sp)
/* 02D4 */ beql   $t1, $zero, .L314
/* 02D8 */ lw     $a0, 0x50($sp)
/* 02DC */ lh     $t4, 0xB4($t1)
/* 02E0 */ addiu  $v0, $zero, -0x1
/* 02E4 */ beql   $v0, $t4, .L314
/* 02E8 */ lw     $a0, 0x50($sp)
/* 02EC */ lw     $t5, GOT_gDLL_animseq($gp)
/* 02F0 */ sh     $v0, 0xB4($t1)
/* 02F4 */ or     $a0, $s0, $zero
/* 02F8 */ lw     $t5, 0x0($t5)
/* 02FC */ lw     $t6, 0x0($t5)
/* 0300 */ lw     $t9, 0x4C($t6)  # gDLL_animseq[18]
/* 0304 */ jalr   $t9
/* 0308 */ nop
/* 030C */ lw     $gp, 0x18($sp)
/* 0310 */ lw     $a0, 0x50($sp)
.L314:
/* 0314 */ addiu  $v0, $zero, -0x1
/* 0318 */ sh     $v0, 0xB4($a0)
/* 031C */ lw     $t9, GOT_objFreeObject($gp)
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ lw     $gp, 0x18($sp)
/* 032C */ lw     $ra, 0x1C($sp)
.L330:
/* 0330 */ lw     $s0, 0x14($sp)
/* 0334 */ addiu  $sp, $sp, 0x50
/* 0338 */ jr     $ra
/* 033C */ nop

# export 2
glabel generalscales_update
/* 0340 */ sw     $a0, 0x0($sp)
/* 0344 */ jr     $ra
/* 0348 */ nop

# export 3
glabel generalscales_print
/* 034C */ lui    $gp, 0x0
/* 0350 */ ori    $gp, $gp, 0x0
/* 0354 */ nop
/* 0358 */ addiu  $sp, $sp, -0x28
/* 035C */ sw     $ra, 0x24($sp)
/* 0360 */ sw     $gp, 0x20($sp)
/* 0364 */ sw     $a0, 0x28($sp)
/* 0368 */ sw     $a1, 0x2C($sp)
/* 036C */ sw     $a2, 0x30($sp)
/* 0370 */ sw     $a3, 0x34($sp)
/* 0374 */ lb     $t6, 0x3F($sp)
/* 0378 */ beql   $t6, $zero, .L40C
/* 037C */ lw     $ra, 0x24($sp)
/* 0380 */ lw     $v0, GOT_bss($gp)
/* 0384 */ addiu  $at, $zero, 0x1
/* 0388 */ lbu    $v0, %lo(bss_4)($v0)
/* 038C */ beq    $v0, $at, .L408
/* 0390 */ addiu  $at, $zero, 0x2
/* 0394 */ beq    $v0, $at, .L3A8
/* 0398 */ lw     $a0, 0x28($sp)
/* 039C */ addiu  $at, $zero, 0x3
/* 03A0 */ bnel   $v0, $at, .L3D0
/* 03A4 */ lb     $t8, 0x3F($sp)
.L3A8:
/* 03A8 */ lw     $t9, GOT_text($gp)
/* 03AC */ lw     $t7, 0x38($sp)
/* 03B0 */ lw     $a1, 0x2C($sp)
/* 03B4 */ addiu  $t9, $t9, %lo(generalscales_drawBeam)
/* 03B8 */ lw     $a2, 0x30($sp)
/* 03BC */ lw     $a3, 0x34($sp)
/* 03C0 */ jalr   $t9
/* 03C4 */ sw     $t7, 0x10($sp)
/* 03C8 */ lw     $gp, 0x20($sp)
/* 03CC */ lb     $t8, 0x3F($sp)
.L3D0:
/* 03D0 */ lw     $a0, 0x28($sp)
/* 03D4 */ lw     $a1, 0x2C($sp)
/* 03D8 */ beql   $t8, $zero, .L40C
/* 03DC */ lw     $ra, 0x24($sp)
/* 03E0 */ lw     $t9, 0x38($sp)
/* 03E4 */ lui    $at, 0x3F80
/* 03E8 */ mtc1   $at, $f4
/* 03EC */ sw     $t9, 0x10($sp)
/* 03F0 */ lw     $t9, GOT_objDrawModel($gp)
/* 03F4 */ lw     $a2, 0x30($sp)
/* 03F8 */ lw     $a3, 0x34($sp)
/* 03FC */ jalr   $t9
/* 0400 */ swc1   $f4, 0x14($sp)
/* 0404 */ lw     $gp, 0x20($sp)
.L408:
/* 0408 */ lw     $ra, 0x24($sp)
.L40C:
/* 040C */ addiu  $sp, $sp, 0x28
/* 0410 */ jr     $ra
/* 0414 */ nop

# export 4
glabel generalscales_free
/* 0418 */ lui    $gp, 0x0
/* 041C */ ori    $gp, $gp, 0x0
/* 0420 */ nop
/* 0424 */ addiu  $sp, $sp, -0x40
/* 0428 */ sw     $ra, 0x34($sp)
/* 042C */ sw     $gp, 0x30($sp)
/* 0430 */ sw     $s3, 0x2C($sp)
/* 0434 */ sw     $s2, 0x28($sp)
/* 0438 */ sw     $s1, 0x24($sp)
/* 043C */ sw     $s0, 0x20($sp)
/* 0440 */ sw     $a0, 0x40($sp)
/* 0444 */ sw     $a1, 0x44($sp)
/* 0448 */ lw     $t6, 0x40($sp)
/* 044C */ lw     $t7, GOT_gDLL_animseq($gp)
/* 0450 */ lw     $a0, 0xB8($t6)
/* 0454 */ lw     $t7, 0x0($t7)
/* 0458 */ sw     $a0, 0x3C($sp)
/* 045C */ lw     $t8, 0x0($t7)
/* 0460 */ lw     $t9, 0x24($t8)  # gDLL_animseq[8]
/* 0464 */ jalr   $t9
/* 0468 */ nop
/* 046C */ lw     $gp, 0x30($sp)
/* 0470 */ or     $s0, $zero, $zero
/* 0474 */ lw     $s1, 0x3C($sp)
/* 0478 */ addiu  $s2, $zero, 0x10
/* 047C */ lw     $s3, GOT_gDLL_amsfx($gp)
.L480:
/* 0480 */ lw     $a0, 0x34($s1)
/* 0484 */ beql   $a0, $zero, .L4A8
/* 0488 */ addiu  $s0, $s0, 0x4
/* 048C */ lw     $t0, 0x0($s3)
/* 0490 */ lw     $t1, 0x0($t0)
/* 0494 */ lw     $t9, 0x1C($t1)  # gDLL_amsfx[6]
/* 0498 */ jalr   $t9
/* 049C */ nop
/* 04A0 */ lw     $gp, 0x30($sp)
/* 04A4 */ addiu  $s0, $s0, 0x4
.L4A8:
/* 04A8 */ bne    $s0, $s2, .L480
/* 04AC */ addiu  $s1, $s1, 0x4
/* 04B0 */ lw     $t2, GOT_gDLL_amseq2($gp)
/* 04B4 */ sw     $zero, 0x10($sp)
/* 04B8 */ lw     $a0, 0x40($sp)
/* 04BC */ lw     $t2, 0x0($t2)
/* 04C0 */ ori    $a1, $zero, 0xFFFF
/* 04C4 */ or     $a2, $zero, $zero
/* 04C8 */ lw     $t3, 0x0($t2)
/* 04CC */ or     $a3, $zero, $zero
/* 04D0 */ lw     $t9, 0x8($t3)  # gDLL_amseq2[1]
/* 04D4 */ jalr   $t9
/* 04D8 */ nop
/* 04DC */ lw     $t4, 0x3C($sp)
/* 04E0 */ lw     $gp, 0x30($sp)
/* 04E4 */ lw     $a0, 0x30($t4)
/* 04E8 */ beql   $a0, $zero, .L50C
/* 04EC */ lw     $ra, 0x34($sp)
/* 04F0 */ lw     $t5, 0x0($s3)
/* 04F4 */ lw     $t6, 0x0($t5)
/* 04F8 */ lw     $t9, 0x1C($t6)  # gDLL_amsfx[6]
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ lw     $gp, 0x30($sp)
/* 0508 */ lw     $ra, 0x34($sp)
.L50C:
/* 050C */ lw     $s0, 0x20($sp)
/* 0510 */ lw     $s1, 0x24($sp)
/* 0514 */ lw     $s2, 0x28($sp)
/* 0518 */ lw     $s3, 0x2C($sp)
/* 051C */ jr     $ra
/* 0520 */ addiu  $sp, $sp, 0x40

# export 5
glabel generalscales_getModelFlags
/* 0524 */ sw     $a0, 0x0($sp)
/* 0528 */ addiu  $v0, $zero, 0xB
/* 052C */ jr     $ra
/* 0530 */ nop

# export 6
glabel generalscales_getStateSize
/* 0534 */ sw     $a0, 0x0($sp)
/* 0538 */ sw     $a1, 0x4($sp)
/* 053C */ addiu  $v0, $zero, 0x144
/* 0540 */ jr     $ra
/* 0544 */ nop

# reads the command 0-4 of the sequence record (0x8D): starts, opens or closes the light with sounds
glabel generalscales_handleSeqCommand
/* 0548 */ lui    $gp, 0x0
/* 054C */ ori    $gp, $gp, 0x0
/* 0550 */ nop
/* 0554 */ addiu  $sp, $sp, -0x38
/* 0558 */ sw     $s0, 0x24($sp)
/* 055C */ or     $s0, $a0, $zero
/* 0560 */ sw     $ra, 0x2C($sp)
/* 0564 */ sw     $gp, 0x28($sp)
/* 0568 */ lw     $t6, 0xB8($s0)
/* 056C */ sw     $t6, 0x34($sp)
/* 0570 */ lbu    $t8, 0x8D($t6)
/* 0574 */ sltiu  $at, $t8, 0x5
/* 0578 */ beql   $at, $zero, .L748
/* 057C */ lw     $t8, 0x34($sp)
/* 0580 */ lw     $at, GOT_ro($gp)
/* 0584 */ sll    $t8, $t8, 2
/* 0588 */ addu   $at, $at, $t8
/* 058C */ lw     $t8, %lo(jtbl_120)($at)
/* 0590 */ addu   $t8, $t8, $gp
/* 0594 */ jr     $t8
/* 0598 */ nop
.L59C:
/* 059C */ lw     $at, GOT_bss($gp)
/* 05A0 */ addiu  $t9, $zero, 0x1
/* 05A4 */ b      .L744
/* 05A8 */ sb     $t9, %lo(bss_4)($at)
.L5AC:
/* 05AC */ lw     $t2, GOT_gDLL_partfx($gp)
/* 05B0 */ lw     $at, GOT_bss($gp)
/* 05B4 */ addiu  $t0, $zero, 0x2
/* 05B8 */ lw     $t2, 0x0($t2)
/* 05BC */ addiu  $t1, $zero, -0x1
/* 05C0 */ sw     $t1, 0x10($sp)
/* 05C4 */ sw     $zero, 0x14($sp)
/* 05C8 */ sb     $t0, %lo(bss_4)($at)
/* 05CC */ lw     $t3, 0x0($t2)
/* 05D0 */ or     $a0, $s0, $zero
/* 05D4 */ addiu  $a1, $zero, 0x556
/* 05D8 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 05DC */ or     $a2, $zero, $zero
/* 05E0 */ addiu  $a3, $zero, 0x2
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ lw     $gp, 0x28($sp)
/* 05F0 */ sw     $zero, 0x10($sp)
/* 05F4 */ sw     $zero, 0x14($sp)
/* 05F8 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 05FC */ sw     $zero, 0x18($sp)
/* 0600 */ or     $a0, $s0, $zero
/* 0604 */ lw     $t4, 0x0($t4)
/* 0608 */ addiu  $a1, $zero, 0xB63
/* 060C */ addiu  $a2, $zero, 0x7F
/* 0610 */ lw     $t5, 0x0($t4)
/* 0614 */ or     $a3, $zero, $zero
/* 0618 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 061C */ jalr   $t9
/* 0620 */ nop
/* 0624 */ lw     $gp, 0x28($sp)
/* 0628 */ sw     $zero, 0x10($sp)
/* 062C */ sw     $zero, 0x14($sp)
/* 0630 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0634 */ sw     $zero, 0x18($sp)
/* 0638 */ or     $a0, $s0, $zero
/* 063C */ lw     $t6, 0x0($t6)
/* 0640 */ addiu  $a1, $zero, 0xB64
/* 0644 */ addiu  $a2, $zero, 0x7F
/* 0648 */ lw     $t7, 0x0($t6)
/* 064C */ or     $a3, $zero, $zero
/* 0650 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 0654 */ jalr   $t9
/* 0658 */ nop
/* 065C */ lw     $gp, 0x28($sp)
/* 0660 */ mtc1   $zero, $f4
/* 0664 */ lw     $at, GOT_bss($gp)
/* 0668 */ b      .L744
/* 066C */ swc1   $f4, %lo(bss_0)($at)
.L670:
/* 0670 */ lw     $t2, GOT_gDLL_partfx($gp)
/* 0674 */ lw     $at, GOT_bss($gp)
/* 0678 */ addiu  $t8, $zero, 0x3
/* 067C */ lw     $t2, 0x0($t2)
/* 0680 */ addiu  $t0, $zero, -0x1
/* 0684 */ addiu  $t1, $sp, 0x30
/* 0688 */ sw     $t1, 0x14($sp)
/* 068C */ sw     $t0, 0x10($sp)
/* 0690 */ sb     $t8, %lo(bss_4)($at)
/* 0694 */ lw     $t3, 0x0($t2)
/* 0698 */ or     $a0, $s0, $zero
/* 069C */ addiu  $a1, $zero, 0x556
/* 06A0 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 06A4 */ or     $a2, $zero, $zero
/* 06A8 */ addiu  $a3, $zero, 0x2
/* 06AC */ jalr   $t9
/* 06B0 */ nop
/* 06B4 */ lw     $gp, 0x28($sp)
/* 06B8 */ sw     $zero, 0x10($sp)
/* 06BC */ sw     $zero, 0x14($sp)
/* 06C0 */ lw     $t4, GOT_gDLL_amsfx($gp)
/* 06C4 */ sw     $zero, 0x18($sp)
/* 06C8 */ or     $a0, $s0, $zero
/* 06CC */ lw     $t4, 0x0($t4)
/* 06D0 */ addiu  $a1, $zero, 0xB63
/* 06D4 */ addiu  $a2, $zero, 0x7F
/* 06D8 */ lw     $t5, 0x0($t4)
/* 06DC */ or     $a3, $zero, $zero
/* 06E0 */ lw     $t9, 0xC($t5)  # gDLL_amsfx[2]
/* 06E4 */ jalr   $t9
/* 06E8 */ nop
/* 06EC */ lw     $gp, 0x28($sp)
/* 06F0 */ sw     $zero, 0x10($sp)
/* 06F4 */ sw     $zero, 0x14($sp)
/* 06F8 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 06FC */ sw     $zero, 0x18($sp)
/* 0700 */ or     $a0, $s0, $zero
/* 0704 */ lw     $t6, 0x0($t6)
/* 0708 */ addiu  $a1, $zero, 0xB64
/* 070C */ addiu  $a2, $zero, 0x7F
/* 0710 */ lw     $t7, 0x0($t6)
/* 0714 */ or     $a3, $zero, $zero
/* 0718 */ lw     $t9, 0xC($t7)  # gDLL_amsfx[2]
/* 071C */ jalr   $t9
/* 0720 */ nop
/* 0724 */ lw     $gp, 0x28($sp)
/* 0728 */ lui    $at, 0x4448
/* 072C */ mtc1   $at, $f6
/* 0730 */ lw     $at, GOT_bss($gp)
/* 0734 */ b      .L744
/* 0738 */ swc1   $f6, %lo(bss_0)($at)
.L73C:
/* 073C */ lw     $at, GOT_bss($gp)
/* 0740 */ sb     $zero, %lo(bss_4)($at)
.L744:
/* 0744 */ lw     $t8, 0x34($sp)
.L748:
/* 0748 */ sb     $zero, 0x8D($t8)
/* 074C */ lw     $ra, 0x2C($sp)
/* 0750 */ lw     $s0, 0x24($sp)
/* 0754 */ jr     $ra
/* 0758 */ addiu  $sp, $sp, 0x38

# draws two mirrored cones of light whose length bss_0 grows or shrinks, and particles at the ends
glabel generalscales_drawBeam
/* 075C */ lui    $gp, 0x0
/* 0760 */ ori    $gp, $gp, 0x0
/* 0764 */ nop
/* 0768 */ addiu  $sp, $sp, -0x80
/* 076C */ sw     $s4, 0x30($sp)
/* 0770 */ sw     $s2, 0x28($sp)
/* 0774 */ or     $s2, $a1, $zero
/* 0778 */ or     $s4, $a0, $zero
/* 077C */ sw     $ra, 0x3C($sp)
/* 0780 */ sw     $gp, 0x38($sp)
/* 0784 */ sw     $s5, 0x34($sp)
/* 0788 */ sw     $s3, 0x2C($sp)
/* 078C */ sw     $s1, 0x24($sp)
/* 0790 */ sw     $s0, 0x20($sp)
/* 0794 */ sw     $a2, 0x88($sp)
/* 0798 */ sw     $a3, 0x8C($sp)
/* 079C */ lw     $t6, 0x8C($sp)
/* 07A0 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 07A4 */ addiu  $t7, $zero, 0xFF
/* 07A8 */ lw     $s1, 0x0($t6)
/* 07AC */ sw     $t7, 0x10($sp)
/* 07B0 */ or     $a0, $s2, $zero
/* 07B4 */ addiu  $a1, $zero, 0xFF
/* 07B8 */ addiu  $a2, $zero, 0xFF
/* 07BC */ addiu  $a3, $zero, 0xFF
/* 07C0 */ jalr   $t9
/* 07C4 */ sw     $s1, 0x7C($sp)
/* 07C8 */ lw     $gp, 0x38($sp)
/* 07CC */ addiu  $t8, $zero, 0x80
/* 07D0 */ sw     $t8, 0x10($sp)
/* 07D4 */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 07D8 */ or     $a0, $s2, $zero
/* 07DC */ addiu  $a1, $zero, 0xFF
/* 07E0 */ addiu  $a2, $zero, 0xFF
/* 07E4 */ jalr   $t9
/* 07E8 */ addiu  $a3, $zero, 0xFF
/* 07EC */ lw     $gp, 0x38($sp)
/* 07F0 */ lw     $v0, 0x0($s2)
/* 07F4 */ lui    $t1, 0x21
/* 07F8 */ ori    $t1, $t1, 0x5
/* 07FC */ lui    $t9, 0xD900
/* 0800 */ sw     $t9, 0x0($v0)
/* 0804 */ sw     $t1, 0x4($v0)
/* 0808 */ lw     $t9, GOT_dlSetGeometryMode($gp)
/* 080C */ or     $a0, $s2, $zero
/* 0810 */ jalr   $t9
/* 0814 */ nop
/* 0818 */ lw     $gp, 0x38($sp)
/* 081C */ lw     $v0, 0x0($s2)
/* 0820 */ lui    $t2, 0xFC12
/* 0824 */ ori    $t2, $t2, 0x1603
/* 0828 */ addiu  $t3, $zero, -0x8
/* 082C */ sw     $t3, 0x4($v0)
/* 0830 */ sw     $t2, 0x0($v0)
/* 0834 */ lw     $t9, GOT_dlSetCombine($gp)
/* 0838 */ or     $a0, $s2, $zero
/* 083C */ jalr   $t9
/* 0840 */ nop
/* 0844 */ lw     $gp, 0x38($sp)
/* 0848 */ lui    $at, 0x4040
/* 084C */ mtc1   $at, $f0
/* 0850 */ lw     $t4, GOT_ro($gp)
/* 0854 */ lw     $v0, GOT_ro($gp)
/* 0858 */ lw     $s5, GOT_bss($gp)
/* 085C */ lw     $a3, GOT_ro($gp)
/* 0860 */ addiu  $v1, $t4, %lo(ro_F0)
/* 0864 */ or     $a0, $v1, $zero
/* 0868 */ addiu  $t0, $zero, 0x320
/* 086C */ addiu  $a2, $zero, 0x40
/* 0870 */ addiu  $a1, $zero, 0xFF
/* 0874 */ addiu  $v0, $v0, %lo(ro_C0)
/* 0878 */ addiu  $s5, $s5, %lo(bss_0)
/* 087C */ addiu  $a3, $a3, %lo(jtbl_120)
.L880:
/* 0880 */ sltu   $at, $v0, $v1
/* 0884 */ beql   $at, $zero, .L8A4
/* 0888 */ sh     $t0, 0x2($s1)
/* 088C */ lwc1   $f4, 0x0($s5)
/* 0890 */ trunc.w.s $f6, $f4
/* 0894 */ mfc1   $t6, $f6
/* 0898 */ b      .L8A4
/* 089C */ sh     $t6, 0x2($s1)
/* 08A0 */ sh     $t0, 0x2($s1)
.L8A4:
/* 08A4 */ sltu   $at, $v0, $a0
/* 08A8 */ beql   $at, $zero, .L8E4
/* 08AC */ lwc1   $f8, 0x0($v0)
/* 08B0 */ lwc1   $f8, 0x0($v0)
/* 08B4 */ mul.s  $f10, $f8, $f0
/* 08B8 */ trunc.w.s $f16, $f10
/* 08BC */ mfc1   $t8, $f16
/* 08C0 */ nop
/* 08C4 */ sh     $t8, 0x0($s1)
/* 08C8 */ lwc1   $f18, 0x8($v0)
/* 08CC */ mul.s  $f4, $f18, $f0
/* 08D0 */ trunc.w.s $f6, $f4
/* 08D4 */ mfc1   $t1, $f6
/* 08D8 */ b      .L910
/* 08DC */ sh     $t1, 0x4($s1)
/* 08E0 */ lwc1   $f8, 0x0($v0)
.L8E4:
/* 08E4 */ mul.s  $f10, $f8, $f0
/* 08E8 */ trunc.w.s $f16, $f10
/* 08EC */ mfc1   $t3, $f16
/* 08F0 */ nop
/* 08F4 */ sh     $t3, 0x0($s1)
/* 08F8 */ lwc1   $f18, 0x8($v0)
/* 08FC */ mul.s  $f4, $f18, $f0
/* 0900 */ trunc.w.s $f6, $f4
/* 0904 */ mfc1   $t5, $f6
/* 0908 */ nop
/* 090C */ sh     $t5, 0x4($s1)
.L910:
/* 0910 */ addiu  $v0, $v0, 0xC
/* 0914 */ sltu   $at, $v0, $a3
/* 0918 */ sb     $a1, 0xC($s1)
/* 091C */ sb     $zero, 0xD($s1)
/* 0920 */ sb     $zero, 0xE($s1)
/* 0924 */ sb     $a2, 0xF($s1)
/* 0928 */ bnez   $at, .L880
/* 092C */ addiu  $s1, $s1, 0x10
/* 0930 */ lw     $v0, 0x0($s2)
/* 0934 */ lui    $t6, 0xEF18
/* 0938 */ lui    $t7, 0xCB10
/* 093C */ ori    $t7, $t7, 0x4B70
/* 0940 */ ori    $t6, $t6, 0x2C00
/* 0944 */ sw     $t6, 0x0($v0)
/* 0948 */ sw     $t7, 0x4($v0)
/* 094C */ lw     $t9, GOT_dlSetOtherMode($gp)
/* 0950 */ or     $a0, $s2, $zero
/* 0954 */ jalr   $t9
/* 0958 */ nop
/* 095C */ lwc1   $f8, 0x18($s4)
/* 0960 */ lui    $at, 0x41F0
/* 0964 */ mtc1   $at, $f16
/* 0968 */ swc1   $f8, 0x68($sp)
/* 096C */ lwc1   $f10, 0x1C($s4)
/* 0970 */ lw     $gp, 0x38($sp)
/* 0974 */ mtc1   $zero, $f8
/* 0978 */ add.s  $f18, $f10, $f16
/* 097C */ lw     $at, GOT_ro($gp)
/* 0980 */ lw     $t9, GOT_camPushTransform($gp)
/* 0984 */ addiu  $s3, $sp, 0x5C
/* 0988 */ swc1   $f18, 0x6C($sp)
/* 098C */ lwc1   $f4, 0x20($s4)
/* 0990 */ lwc1   $f6, %lo(ro_134)($at)
/* 0994 */ or     $a2, $s3, $zero
/* 0998 */ swc1   $f4, 0x70($sp)
/* 099C */ lh     $t8, 0x0($s4)
/* 09A0 */ sh     $zero, 0x5E($sp)
/* 09A4 */ sh     $zero, 0x60($sp)
/* 09A8 */ sw     $zero, 0x14($sp)
/* 09AC */ or     $a0, $s2, $zero
/* 09B0 */ lw     $a1, 0x88($sp)
/* 09B4 */ lui    $a3, 0x3F80
/* 09B8 */ swc1   $f8, 0x10($sp)
/* 09BC */ swc1   $f6, 0x64($sp)
/* 09C0 */ jalr   $t9
/* 09C4 */ sh     $t8, 0x5C($sp)
/* 09C8 */ lw     $gp, 0x38($sp)
/* 09CC */ lw     $v0, 0x0($s2)
/* 09D0 */ lui    $t1, 0x100
/* 09D4 */ ori    $t1, $t1, 0x8010
/* 09D8 */ addiu  $t9, $v0, 0x8
/* 09DC */ sw     $t9, 0x0($s2)
/* 09E0 */ sw     $t1, 0x0($v0)
/* 09E4 */ lw     $s0, 0x7C($sp)
/* 09E8 */ lui    $at, 0x8000
/* 09EC */ or     $a0, $s2, $zero
/* 09F0 */ addu   $s0, $s0, $at
/* 09F4 */ sw     $s0, 0x4($v0)
/* 09F8 */ lw     $t9, GOT_dlTriangles($gp)
/* 09FC */ lw     $a1, GOT_ro($gp)
/* 0A00 */ addiu  $a2, $zero, 0xC
/* 0A04 */ jalr   $t9
/* 0A08 */ addiu  $a1, $a1, %lo(ro_0)
/* 0A0C */ lwc1   $f10, 0x18($s4)
/* 0A10 */ lui    $at, 0x41F0
/* 0A14 */ mtc1   $at, $f18
/* 0A18 */ swc1   $f10, 0x68($sp)
/* 0A1C */ lwc1   $f16, 0x1C($s4)
/* 0A20 */ lw     $gp, 0x38($sp)
/* 0A24 */ mtc1   $zero, $f10
/* 0A28 */ add.s  $f4, $f16, $f18
/* 0A2C */ lw     $at, GOT_ro($gp)
/* 0A30 */ lw     $t9, GOT_camPushTransform($gp)
/* 0A34 */ addiu  $t3, $zero, 0x7FFF
/* 0A38 */ swc1   $f4, 0x6C($sp)
/* 0A3C */ lwc1   $f6, 0x20($s4)
/* 0A40 */ lwc1   $f8, %lo(ro_138)($at)
/* 0A44 */ or     $a0, $s2, $zero
/* 0A48 */ swc1   $f6, 0x70($sp)
/* 0A4C */ lh     $t2, 0x0($s4)
/* 0A50 */ sh     $t3, 0x5E($sp)
/* 0A54 */ sh     $zero, 0x60($sp)
/* 0A58 */ sw     $zero, 0x14($sp)
/* 0A5C */ lw     $a1, 0x88($sp)
/* 0A60 */ or     $a2, $s3, $zero
/* 0A64 */ lui    $a3, 0x3F80
/* 0A68 */ swc1   $f10, 0x10($sp)
/* 0A6C */ swc1   $f8, 0x64($sp)
/* 0A70 */ jalr   $t9
/* 0A74 */ sh     $t2, 0x5C($sp)
/* 0A78 */ lw     $gp, 0x38($sp)
/* 0A7C */ lw     $v0, 0x0($s2)
/* 0A80 */ lui    $t5, 0x100
/* 0A84 */ ori    $t5, $t5, 0x8010
/* 0A88 */ addiu  $t4, $v0, 0x8
/* 0A8C */ sw     $t4, 0x0($s2)
/* 0A90 */ sw     $s0, 0x4($v0)
/* 0A94 */ sw     $t5, 0x0($v0)
/* 0A98 */ lw     $t9, GOT_dlTriangles($gp)
/* 0A9C */ lw     $a1, GOT_ro($gp)
/* 0AA0 */ or     $a0, $s2, $zero
/* 0AA4 */ addiu  $a2, $zero, 0xC
/* 0AA8 */ jalr   $t9
/* 0AAC */ addiu  $a1, $a1, %lo(ro_0)
/* 0AB0 */ lw     $gp, 0x38($sp)
/* 0AB4 */ lwc1   $f16, 0x0($s5)
/* 0AB8 */ mtc1   $zero, $f0
/* 0ABC */ lw     $at, GOT_ro($gp)
/* 0AC0 */ sh     $zero, 0x5C($sp)
/* 0AC4 */ sh     $zero, 0x5E($sp)
/* 0AC8 */ lwc1   $f18, %lo(ro_13C)($at)
/* 0ACC */ lui    $at, 0x41F0
/* 0AD0 */ mtc1   $at, $f6
/* 0AD4 */ mul.s  $f4, $f16, $f18
/* 0AD8 */ lui    $at, 0x3F80
/* 0ADC */ mtc1   $at, $f10
/* 0AE0 */ sh     $zero, 0x60($sp)
/* 0AE4 */ addiu  $s0, $zero, 0x7
/* 0AE8 */ lw     $s2, GOT_gDLL_partfx($gp)
/* 0AEC */ swc1   $f0, 0x68($sp)
/* 0AF0 */ add.s  $f8, $f4, $f6
/* 0AF4 */ swc1   $f0, 0x70($sp)
/* 0AF8 */ swc1   $f10, 0x64($sp)
/* 0AFC */ swc1   $f8, 0x6C($sp)
.LB00:
/* 0B00 */ lw     $t7, 0x0($s2)
/* 0B04 */ addiu  $t6, $zero, -0x1
/* 0B08 */ sw     $t6, 0x10($sp)
/* 0B0C */ sw     $zero, 0x14($sp)
/* 0B10 */ lw     $t8, 0x0($t7)
/* 0B14 */ or     $a0, $s4, $zero
/* 0B18 */ addiu  $a1, $zero, 0x55E
/* 0B1C */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0B20 */ or     $a2, $s3, $zero
/* 0B24 */ addiu  $a3, $zero, 0x2
/* 0B28 */ jalr   $t9
/* 0B2C */ nop
/* 0B30 */ or     $v0, $s0, $zero
/* 0B34 */ lw     $gp, 0x38($sp)
/* 0B38 */ bnez   $s0, .LB00
/* 0B3C */ addiu  $s0, $s0, -0x1
/* 0B40 */ lw     $at, GOT_ro($gp)
/* 0B44 */ lwc1   $f16, 0x0($s5)
/* 0B48 */ addiu  $s0, $zero, 0x7
/* 0B4C */ lwc1   $f18, %lo(ro_140)($at)
/* 0B50 */ lui    $at, 0x41F0
/* 0B54 */ mtc1   $at, $f6
/* 0B58 */ mul.s  $f4, $f16, $f18
/* 0B5C */ sub.s  $f8, $f6, $f4
/* 0B60 */ swc1   $f8, 0x6C($sp)
.LB64:
/* 0B64 */ lw     $t2, 0x0($s2)
/* 0B68 */ addiu  $t1, $zero, -0x1
/* 0B6C */ sw     $t1, 0x10($sp)
/* 0B70 */ sw     $zero, 0x14($sp)
/* 0B74 */ lw     $t3, 0x0($t2)
/* 0B78 */ or     $a0, $s4, $zero
/* 0B7C */ addiu  $a1, $zero, 0x55E
/* 0B80 */ lw     $t9, 0x8($t3)  # gDLL_partfx[1]
/* 0B84 */ or     $a2, $s3, $zero
/* 0B88 */ addiu  $a3, $zero, 0x2
/* 0B8C */ jalr   $t9
/* 0B90 */ nop
/* 0B94 */ or     $v0, $s0, $zero
/* 0B98 */ lw     $gp, 0x38($sp)
/* 0B9C */ bnez   $s0, .LB64
/* 0BA0 */ addiu  $s0, $s0, -0x1
/* 0BA4 */ lbu    $v0, 0x4($s5)
/* 0BA8 */ addiu  $v1, $zero, 0x2
/* 0BAC */ addiu  $at, $zero, 0x3
/* 0BB0 */ bne    $v1, $v0, .LBDC
/* 0BB4 */ nop
/* 0BB8 */ lui    $at, 0x4080
/* 0BBC */ mtc1   $at, $f10
/* 0BC0 */ lw     $at, GOT_D_8008C958($gp)
/* 0BC4 */ lwc1   $f6, 0x0($s5)
/* 0BC8 */ lwc1   $f16, 0x0($at)
/* 0BCC */ mul.s  $f18, $f10, $f16
/* 0BD0 */ add.s  $f4, $f6, $f18
/* 0BD4 */ b      .LC00
/* 0BD8 */ swc1   $f4, 0x0($s5)
.LBDC:
/* 0BDC */ bne    $v0, $at, .LC00
/* 0BE0 */ lui    $at, 0x4080
/* 0BE4 */ mtc1   $at, $f8
/* 0BE8 */ lw     $at, GOT_D_8008C958($gp)
/* 0BEC */ lwc1   $f6, 0x0($s5)
/* 0BF0 */ lwc1   $f10, 0x0($at)
/* 0BF4 */ mul.s  $f16, $f8, $f10
/* 0BF8 */ sub.s  $f18, $f6, $f16
/* 0BFC */ swc1   $f18, 0x0($s5)
.LC00:
/* 0C00 */ bne    $v1, $v0, .LC2C
/* 0C04 */ lui    $at, 0x4448
/* 0C08 */ mtc1   $at, $f0
/* 0C0C */ lwc1   $f4, 0x0($s5)
/* 0C10 */ c.le.s $f0, $f4
/* 0C14 */ nop
/* 0C18 */ bc1fl  .LC30
/* 0C1C */ addiu  $at, $zero, 0x3
/* 0C20 */ swc1   $f0, 0x0($s5)
/* 0C24 */ b      .LC60
/* 0C28 */ sb     $zero, 0x4($s5)
.LC2C:
/* 0C2C */ addiu  $at, $zero, 0x3
.LC30:
/* 0C30 */ bnel   $v0, $at, .LC64
/* 0C34 */ lw     $t5, 0x8C($sp)
/* 0C38 */ mtc1   $zero, $f8
/* 0C3C */ lwc1   $f10, 0x0($s5)
/* 0C40 */ c.le.s $f10, $f8
/* 0C44 */ nop
/* 0C48 */ bc1fl  .LC64
/* 0C4C */ lw     $t5, 0x8C($sp)
/* 0C50 */ mtc1   $zero, $f6
/* 0C54 */ addiu  $t4, $zero, 0x1
/* 0C58 */ sb     $t4, 0x4($s5)
/* 0C5C */ swc1   $f6, 0x0($s5)
.LC60:
/* 0C60 */ lw     $t5, 0x8C($sp)
.LC64:
/* 0C64 */ sw     $s1, 0x0($t5)
/* 0C68 */ lw     $ra, 0x3C($sp)
/* 0C6C */ lw     $s0, 0x20($sp)
/* 0C70 */ lw     $s1, 0x24($sp)
/* 0C74 */ lw     $s2, 0x28($sp)
/* 0C78 */ lw     $s3, 0x2C($sp)
/* 0C7C */ lw     $s4, 0x30($sp)
/* 0C80 */ lw     $s5, 0x34($sp)
/* 0C84 */ jr     $ra
/* 0C88 */ addiu  $sp, $sp, 0x80
/* 0C8C */ nop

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
    .gpword .L744
    .gpword .L59C
    .gpword .L5AC
    .gpword .L670
    .gpword .L73C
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

dll_bss
bss_0: .space 0x4
bss_4: .space 0xC
