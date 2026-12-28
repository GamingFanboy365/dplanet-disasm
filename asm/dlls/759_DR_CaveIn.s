# DLL 759 (id 0x8226): DR_CaveIn (objects: DR_CaveIn, DR_CaveInFlow)
# text 0xB00, rodata 0x30, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   DR_CaveIn_ctor
dll_dtor   DR_CaveIn_dtor
dll_export DR_CaveIn_setup  # 0
dll_export DR_CaveIn_control  # 1
dll_export DR_CaveIn_update  # 2
dll_export DR_CaveIn_print  # 3
dll_export DR_CaveIn_free  # 4
dll_export DR_CaveIn_getModelFlags  # 5
dll_export DR_CaveIn_getStateSize  # 6
dll_header_end

dll_got
got_import gDLL_curves, 0x10
got_import bitTableGet, 0x14
got_import func_800267A4, 0x18
got_import objHitsOn, 0x1C
got_import gDLL_amsfx, 0x20
got_import objSetAttack, 0x24
got_import arctan2f, 0x28
got_import curveMoveAdvance, 0x2C
got_import objDrawModel, 0x30
got_import objFindTexture, 0x34
got_import mathRnd, 0x38
got_import camEnableShakeOffset, 0x3C
got_import objGetPlayer, 0x40
got_import vec3fDistanceXZ, 0x44
got_import camSetShake, 0x48
got_import gDLL_partfx, 0x4C
got_import func_80060B20, 0x50
got_import bitTableSet, 0x54
got_import objSetModelNo, 0x58
got_import func_800269CC, 0x5C
got_import objSetHitRadius, 0x60
got_import objHitsClearFlag40, 0x64
got_import func_80026160, 0x68
dll_gp_relocs
    .word DR_CaveIn_setup
    .word DR_CaveIn_control
    .word DR_CaveIn_print
    .word DR_CaveIn_scrollTextures
    .word DR_CaveIn_scrollTexture
    .word DR_CaveIn_shakeCamera
    .word DR_CaveIn_emitDust
    .word DR_CaveIn_seqCallback
    .word DR_CaveIn_collapse
dll_data_relocs
dll_got_end

dll_text

glabel DR_CaveIn_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel DR_CaveIn_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel DR_CaveIn_setup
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
/* 0044 */ lw     $t7, GOT_text($gp)
/* 0048 */ lw     $s1, 0xB8($s0)
/* 004C */ addiu  $t6, $zero, 0x1
/* 0050 */ sw     $t6, 0x30($sp)
/* 0054 */ addiu  $t7, $t7, %lo(DR_CaveIn_seqCallback)
/* 0058 */ sw     $t7, 0xBC($s0)
/* 005C */ lw     $t8, 0x3C($sp)
/* 0060 */ lw     $t2, GOT_gDLL_curves($gp)
/* 0064 */ addiu  $t1, $zero, -0x1
/* 0068 */ lb     $t9, 0x18($t8)
/* 006C */ or     $a1, $s0, $zero
/* 0070 */ lui    $a2, 0x4396
/* 0074 */ sll    $t0, $t9, 8
/* 0078 */ sh     $t0, 0x0($s0)
/* 007C */ lw     $t2, 0x0($t2)
/* 0080 */ sw     $t1, 0x10($sp)
/* 0084 */ addiu  $a3, $sp, 0x30
/* 0088 */ lw     $t3, 0x0($t2)
/* 008C */ or     $a0, $s1, $zero
/* 0090 */ lw     $t9, 0x8C($t3)  # gDLL_curves[34]
/* 0094 */ jalr   $t9
/* 0098 */ nop
/* 009C */ lw     $v1, 0x3C($sp)
/* 00A0 */ lui    $at, 0x4120
/* 00A4 */ mtc1   $at, $f8
/* 00A8 */ lh     $t4, 0x1A($v1)
/* 00AC */ lw     $gp, 0x28($sp)
/* 00B0 */ mtc1   $t4, $f4
/* 00B4 */ nop
/* 00B8 */ cvt.s.w $f6, $f4
/* 00BC */ div.s  $f10, $f6, $f8
/* 00C0 */ swc1   $f10, 0x108($s1)
/* 00C4 */ lw     $t9, GOT_bitTableGet($gp)
/* 00C8 */ lh     $a0, 0x1E($v1)
/* 00CC */ jalr   $t9
/* 00D0 */ nop
/* 00D4 */ beqz   $v0, .LE8
/* 00D8 */ lw     $gp, 0x28($sp)
/* 00DC */ addiu  $t5, $zero, 0x1
/* 00E0 */ b      .L10C
/* 00E4 */ sb     $t5, 0x114($s1)
.LE8:
/* 00E8 */ lh     $t6, 0x6($s0)
/* 00EC */ or     $a0, $s0, $zero
/* 00F0 */ ori    $t7, $t6, 0x4000
/* 00F4 */ sh     $t7, 0x6($s0)
/* 00F8 */ lw     $t9, GOT_func_800267A4($gp)
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x28($sp)
/* 0108 */ sb     $zero, 0x114($s1)
.L10C:
/* 010C */ lhu    $t8, 0xB0($s0)
/* 0110 */ ori    $t0, $t8, 0x2000
/* 0114 */ sh     $t0, 0xB0($s0)
/* 0118 */ lw     $ra, 0x2C($sp)
/* 011C */ lw     $s0, 0x20($sp)
/* 0120 */ lw     $s1, 0x24($sp)
/* 0124 */ jr     $ra
/* 0128 */ addiu  $sp, $sp, 0x38

# export 1
glabel DR_CaveIn_control
/* 012C */ lui    $gp, 0x0
/* 0130 */ ori    $gp, $gp, 0x0
/* 0134 */ nop
/* 0138 */ addiu  $sp, $sp, -0x48
/* 013C */ sw     $s0, 0x28($sp)
/* 0140 */ or     $s0, $a0, $zero
/* 0144 */ sw     $ra, 0x34($sp)
/* 0148 */ sw     $gp, 0x30($sp)
/* 014C */ sw     $s1, 0x2C($sp)
/* 0150 */ lw     $s1, 0xB8($s0)
/* 0154 */ lw     $v1, 0x4C($s0)
/* 0158 */ addiu  $at, $zero, 0x1
/* 015C */ lbu    $v0, 0x114($s1)
/* 0160 */ beqz   $v0, .L180
/* 0164 */ nop
/* 0168 */ beq    $v0, $at, .L39C
/* 016C */ addiu  $at, $zero, 0x2
/* 0170 */ beq    $v0, $at, .L234
/* 0174 */ or     $a0, $s0, $zero
/* 0178 */ b      .L3A0
/* 017C */ lw     $ra, 0x34($sp)
.L180:
/* 0180 */ lw     $t9, GOT_bitTableGet($gp)
/* 0184 */ lh     $a0, 0x20($v1)
/* 0188 */ jalr   $t9
/* 018C */ nop
/* 0190 */ beqz   $v0, .L39C
/* 0194 */ lw     $gp, 0x30($sp)
/* 0198 */ addiu  $t6, $zero, 0x2
/* 019C */ sb     $t6, 0x114($s1)
/* 01A0 */ lh     $t7, 0x6($s0)
/* 01A4 */ or     $a0, $s0, $zero
/* 01A8 */ andi   $t8, $t7, 0xBFFF
/* 01AC */ sh     $t8, 0x6($s0)
/* 01B0 */ lw     $t9, GOT_objHitsOn($gp)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x30($sp)
/* 01C0 */ sw     $zero, 0x10($sp)
/* 01C4 */ sw     $zero, 0x14($sp)
/* 01C8 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 01CC */ sw     $zero, 0x18($sp)
/* 01D0 */ or     $a0, $s0, $zero
/* 01D4 */ lw     $t9, 0x0($t9)
/* 01D8 */ addiu  $a1, $zero, 0x8BE
/* 01DC */ addiu  $a2, $zero, 0x7F
/* 01E0 */ lw     $t0, 0x0($t9)
/* 01E4 */ addiu  $a3, $s1, 0x10C
/* 01E8 */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 01EC */ jalr   $t9
/* 01F0 */ nop
/* 01F4 */ lw     $gp, 0x30($sp)
/* 01F8 */ sw     $zero, 0x10($sp)
/* 01FC */ sw     $zero, 0x14($sp)
/* 0200 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0204 */ sw     $zero, 0x18($sp)
/* 0208 */ or     $a0, $s0, $zero
/* 020C */ lw     $t1, 0x0($t1)
/* 0210 */ addiu  $a1, $zero, 0x8BF
/* 0214 */ addiu  $a2, $zero, 0x7F
/* 0218 */ lw     $t2, 0x0($t1)
/* 021C */ addiu  $a3, $s1, 0x110
/* 0220 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0224 */ jalr   $t9
/* 0228 */ nop
/* 022C */ b      .L39C
/* 0230 */ lw     $gp, 0x30($sp)
.L234:
/* 0234 */ lw     $t9, GOT_objSetAttack($gp)
/* 0238 */ addiu  $a1, $zero, 0xB
/* 023C */ addiu  $a2, $zero, 0x1
/* 0240 */ or     $a3, $zero, $zero
/* 0244 */ jalr   $t9
/* 0248 */ sw     $v1, 0x3C($sp)
/* 024C */ lw     $gp, 0x30($sp)
/* 0250 */ lwc1   $f12, 0x74($s1)
/* 0254 */ lwc1   $f14, 0x7C($s1)
/* 0258 */ lw     $t9, GOT_arctan2f($gp)
/* 025C */ jalr   $t9
/* 0260 */ nop
/* 0264 */ lw     $v1, 0x3C($sp)
/* 0268 */ lw     $gp, 0x30($sp)
/* 026C */ sh     $v0, 0x0($s0)
/* 0270 */ lb     $t3, 0x19($v1)
/* 0274 */ addiu  $at, $zero, 0x1
/* 0278 */ bnel   $t3, $at, .L2BC
/* 027C */ lwc1   $f4, 0x68($s1)
/* 0280 */ lw     $t9, GOT_objHitsOn($gp)
/* 0284 */ or     $a0, $s0, $zero
/* 0288 */ jalr   $t9
/* 028C */ nop
/* 0290 */ lw     $gp, 0x30($sp)
/* 0294 */ addiu  $t4, $zero, -0x8000
/* 0298 */ sh     $t4, 0x0($s0)
/* 029C */ lw     $t9, GOT_objSetAttack($gp)
/* 02A0 */ or     $a0, $s0, $zero
/* 02A4 */ addiu  $a1, $zero, 0x1
/* 02A8 */ addiu  $a2, $zero, 0x1
/* 02AC */ jalr   $t9
/* 02B0 */ or     $a3, $zero, $zero
/* 02B4 */ lw     $gp, 0x30($sp)
/* 02B8 */ lwc1   $f4, 0x68($s1)
.L2BC:
/* 02BC */ or     $a0, $s1, $zero
/* 02C0 */ swc1   $f4, 0xC($s0)
/* 02C4 */ lwc1   $f6, 0x6C($s1)
/* 02C8 */ swc1   $f6, 0x10($s0)
/* 02CC */ lwc1   $f8, 0x70($s1)
/* 02D0 */ swc1   $f8, 0x14($s0)
/* 02D4 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 02D8 */ lw     $a1, 0x108($s1)
/* 02DC */ jalr   $t9
/* 02E0 */ nop
/* 02E4 */ bnez   $v0, .L2F8
/* 02E8 */ lw     $gp, 0x30($sp)
/* 02EC */ lw     $t5, 0x10($s1)
/* 02F0 */ beqz   $t5, .L348
/* 02F4 */ nop
.L2F8:
/* 02F8 */ lw     $t6, 0xA0($s1)
/* 02FC */ addiu  $at, $zero, 0x7F
/* 0300 */ lb     $t7, 0x18($t6)
/* 0304 */ beq    $t7, $at, .L330
/* 0308 */ nop
/* 030C */ lw     $t8, GOT_gDLL_curves($gp)
/* 0310 */ or     $a0, $s1, $zero
/* 0314 */ lw     $t8, 0x0($t8)
/* 0318 */ lw     $t0, 0x0($t8)
/* 031C */ lw     $t9, 0x90($t0)  # gDLL_curves[35]
/* 0320 */ jalr   $t9
/* 0324 */ nop
/* 0328 */ beqz   $v0, .L348
/* 032C */ lw     $gp, 0x30($sp)
.L330:
/* 0330 */ lw     $t9, GOT_text($gp)
/* 0334 */ or     $a0, $s0, $zero
/* 0338 */ addiu  $t9, $t9, %lo(DR_CaveIn_collapse)
/* 033C */ jalr   $t9
/* 0340 */ nop
/* 0344 */ lw     $gp, 0x30($sp)
.L348:
/* 0348 */ lw     $t9, GOT_text($gp)
/* 034C */ or     $a0, $s0, $zero
/* 0350 */ lw     $a1, 0x108($s1)
/* 0354 */ addiu  $t9, $t9, %lo(DR_CaveIn_scrollTextures)
/* 0358 */ jalr   $t9
/* 035C */ nop
/* 0360 */ lw     $gp, 0x30($sp)
/* 0364 */ or     $a0, $s0, $zero
/* 0368 */ addiu  $a1, $s1, 0x68
/* 036C */ lw     $t9, GOT_text($gp)
/* 0370 */ or     $a2, $zero, $zero
/* 0374 */ addiu  $t9, $t9, %lo(DR_CaveIn_emitDust)
/* 0378 */ jalr   $t9
/* 037C */ nop
/* 0380 */ lw     $gp, 0x30($sp)
/* 0384 */ or     $a0, $s0, $zero
/* 0388 */ lw     $t9, GOT_text($gp)
/* 038C */ addiu  $t9, $t9, %lo(DR_CaveIn_shakeCamera)
/* 0390 */ jalr   $t9
/* 0394 */ nop
/* 0398 */ lw     $gp, 0x30($sp)
.L39C:
/* 039C */ lw     $ra, 0x34($sp)
.L3A0:
/* 03A0 */ lw     $s0, 0x28($sp)
/* 03A4 */ lw     $s1, 0x2C($sp)
/* 03A8 */ jr     $ra
/* 03AC */ addiu  $sp, $sp, 0x48

# export 2
glabel DR_CaveIn_update
/* 03B0 */ sw     $a0, 0x0($sp)
/* 03B4 */ jr     $ra
/* 03B8 */ nop

# export 3
glabel DR_CaveIn_print
/* 03BC */ lui    $gp, 0x0
/* 03C0 */ ori    $gp, $gp, 0x0
/* 03C4 */ nop
/* 03C8 */ addiu  $sp, $sp, -0x30
/* 03CC */ sw     $ra, 0x24($sp)
/* 03D0 */ sw     $gp, 0x20($sp)
/* 03D4 */ lb     $t6, 0x47($sp)
/* 03D8 */ addiu  $v0, $zero, 0xFF
/* 03DC */ beql   $t6, $zero, .L428
/* 03E0 */ lw     $ra, 0x24($sp)
/* 03E4 */ lbu    $t7, 0x36($a0)
/* 03E8 */ lui    $at, 0x3F80
/* 03EC */ mtc1   $at, $f4
/* 03F0 */ sb     $t7, 0x2F($sp)
/* 03F4 */ sb     $v0, 0x36($a0)
/* 03F8 */ sb     $v0, 0x37($a0)
/* 03FC */ lw     $t9, GOT_objDrawModel($gp)
/* 0400 */ lw     $t8, 0x40($sp)
/* 0404 */ sw     $a0, 0x30($sp)
/* 0408 */ swc1   $f4, 0x14($sp)
/* 040C */ jalr   $t9
/* 0410 */ sw     $t8, 0x10($sp)
/* 0414 */ lw     $a0, 0x30($sp)
/* 0418 */ lbu    $t9, 0x2F($sp)
/* 041C */ lw     $gp, 0x20($sp)
/* 0420 */ sb     $t9, 0x36($a0)
/* 0424 */ lw     $ra, 0x24($sp)
.L428:
/* 0428 */ addiu  $sp, $sp, 0x30
/* 042C */ jr     $ra
/* 0430 */ nop

# export 4
glabel DR_CaveIn_free
/* 0434 */ sw     $a0, 0x0($sp)
/* 0438 */ sw     $a1, 0x4($sp)
/* 043C */ jr     $ra
/* 0440 */ nop

# export 5
glabel DR_CaveIn_getModelFlags
/* 0444 */ sw     $a0, 0x0($sp)
/* 0448 */ or     $v0, $zero, $zero
/* 044C */ jr     $ra
/* 0450 */ nop

# export 6
glabel DR_CaveIn_getStateSize
/* 0454 */ sw     $a0, 0x0($sp)
/* 0458 */ sw     $a1, 0x4($sp)
/* 045C */ addiu  $v0, $zero, 0x118
/* 0460 */ jr     $ra
/* 0464 */ nop

# moves all its textures at their own speed times a factor
glabel DR_CaveIn_scrollTextures
/* 0468 */ lui    $gp, 0x0
/* 046C */ ori    $gp, $gp, 0x0
/* 0470 */ nop
/* 0474 */ addiu  $sp, $sp, -0x38
/* 0478 */ sdc1   $f20, 0x18($sp)
/* 047C */ sw     $s2, 0x28($sp)
/* 0480 */ mtc1   $a1, $f20
/* 0484 */ or     $s2, $a0, $zero
/* 0488 */ sw     $ra, 0x34($sp)
/* 048C */ sw     $gp, 0x30($sp)
/* 0490 */ sw     $s3, 0x2C($sp)
/* 0494 */ sw     $s1, 0x24($sp)
/* 0498 */ sw     $s0, 0x20($sp)
/* 049C */ lw     $s1, GOT_data($gp)
/* 04A0 */ lw     $s0, GOT_data($gp)
/* 04A4 */ lw     $s3, GOT_data($gp)
/* 04A8 */ addiu  $s1, $s1, %lo(data_0)
/* 04AC */ addiu  $s0, $s0, %lo(data_8)
/* 04B0 */ addiu  $s3, $s3, %lo(data_8+3)
.L4B4:
/* 04B4 */ lbu    $t6, 0x0($s0)
/* 04B8 */ or     $a0, $s2, $zero
/* 04BC */ lbu    $a1, 0x0($s1)
/* 04C0 */ mtc1   $t6, $f4
/* 04C4 */ lui    $at, 0x4F80
/* 04C8 */ bgez   $t6, .L4DC
/* 04CC */ cvt.s.w $f6, $f4
/* 04D0 */ mtc1   $at, $f8
/* 04D4 */ nop
/* 04D8 */ add.s  $f6, $f6, $f8
.L4DC:
/* 04DC */ mul.s  $f10, $f6, $f20
/* 04E0 */ lw     $t9, GOT_text($gp)
/* 04E4 */ addiu  $t9, $t9, %lo(DR_CaveIn_scrollTexture)
/* 04E8 */ trunc.w.s $f16, $f10
/* 04EC */ mfc1   $a2, $f16
/* 04F0 */ jalr   $t9
/* 04F4 */ nop
/* 04F8 */ addiu  $s0, $s0, 0x1
/* 04FC */ addiu  $s1, $s1, 0x1
/* 0500 */ bne    $s0, $s3, .L4B4
/* 0504 */ lw     $gp, 0x30($sp)
/* 0508 */ lw     $ra, 0x34($sp)
/* 050C */ ldc1   $f20, 0x18($sp)
/* 0510 */ lw     $s0, 0x20($sp)
/* 0514 */ lw     $s1, 0x24($sp)
/* 0518 */ lw     $s2, 0x28($sp)
/* 051C */ lw     $s3, 0x2C($sp)
/* 0520 */ jr     $ra
/* 0524 */ addiu  $sp, $sp, 0x38

# moves one texture, wraps at 2048
glabel DR_CaveIn_scrollTexture
/* 0528 */ lui    $gp, 0x0
/* 052C */ ori    $gp, $gp, 0x0
/* 0530 */ nop
/* 0534 */ addiu  $sp, $sp, -0x20
/* 0538 */ sw     $ra, 0x1C($sp)
/* 053C */ sw     $gp, 0x18($sp)
/* 0540 */ sw     $a2, 0x28($sp)
/* 0544 */ or     $a3, $a1, $zero
/* 0548 */ lw     $t9, GOT_objFindTexture($gp)
/* 054C */ addiu  $a1, $a3, -0x1
/* 0550 */ or     $a2, $zero, $zero
/* 0554 */ jalr   $t9
/* 0558 */ nop
/* 055C */ beqz   $v0, .L588
/* 0560 */ lw     $gp, 0x18($sp)
/* 0564 */ lh     $t6, 0xA($v0)
/* 0568 */ lw     $t7, 0x28($sp)
/* 056C */ addu   $t8, $t6, $t7
/* 0570 */ bgez   $t8, .L584
/* 0574 */ andi   $t9, $t8, 0x7FF
/* 0578 */ beqz   $t9, .L584
/* 057C */ nop
/* 0580 */ addiu  $t9, $t9, -0x800
.L584:
/* 0584 */ sh     $t9, 0xA($v0)
.L588:
/* 0588 */ lw     $ra, 0x1C($sp)
/* 058C */ addiu  $sp, $sp, 0x20
/* 0590 */ jr     $ra
/* 0594 */ nop

# now and then shakes the camera, less when the player is far
glabel DR_CaveIn_shakeCamera
/* 0598 */ lui    $gp, 0x0
/* 059C */ ori    $gp, $gp, 0x0
/* 05A0 */ nop
/* 05A4 */ addiu  $sp, $sp, -0x20
/* 05A8 */ sw     $ra, 0x1C($sp)
/* 05AC */ sw     $gp, 0x18($sp)
/* 05B0 */ sw     $a0, 0x20($sp)
/* 05B4 */ lw     $t9, GOT_mathRnd($gp)
/* 05B8 */ or     $a0, $zero, $zero
/* 05BC */ addiu  $a1, $zero, 0xA
/* 05C0 */ jalr   $t9
/* 05C4 */ nop
/* 05C8 */ bnez   $v0, .L67C
/* 05CC */ lw     $gp, 0x18($sp)
/* 05D0 */ lw     $t9, GOT_camEnableShakeOffset($gp)
/* 05D4 */ jalr   $t9
/* 05D8 */ nop
/* 05DC */ lw     $gp, 0x18($sp)
/* 05E0 */ lw     $t9, GOT_objGetPlayer($gp)
/* 05E4 */ jalr   $t9
/* 05E8 */ nop
/* 05EC */ beqz   $v0, .L67C
/* 05F0 */ lw     $gp, 0x18($sp)
/* 05F4 */ lw     $t9, GOT_vec3fDistanceXZ($gp)
/* 05F8 */ lw     $a1, 0x20($sp)
/* 05FC */ addiu  $a0, $v0, 0x18
/* 0600 */ jalr   $t9
/* 0604 */ addiu  $a1, $a1, 0x18
/* 0608 */ lui    $at, 0x4040
/* 060C */ mtc1   $at, $f14
/* 0610 */ lui    $at, 0x447A
/* 0614 */ mtc1   $at, $f4
/* 0618 */ lw     $gp, 0x18($sp)
/* 061C */ lui    $at, 0x4248
/* 0620 */ c.lt.s $f0, $f4
/* 0624 */ mov.s  $f12, $f14
/* 0628 */ bc1fl  .L680
/* 062C */ lw     $ra, 0x1C($sp)
/* 0630 */ mtc1   $at, $f16
/* 0634 */ nop
/* 0638 */ c.lt.s $f16, $f0
/* 063C */ nop
/* 0640 */ bc1f   .L66C
/* 0644 */ nop
/* 0648 */ lw     $at, GOT_ro($gp)
/* 064C */ sub.s  $f6, $f0, $f16
/* 0650 */ lwc1   $f8, %lo(ro_1C)($at)
/* 0654 */ lui    $at, 0x3F80
/* 0658 */ mtc1   $at, $f10
/* 065C */ div.s  $f2, $f6, $f8
/* 0660 */ sub.s  $f18, $f10, $f2
/* 0664 */ mul.s  $f12, $f14, $f18
/* 0668 */ nop
.L66C:
/* 066C */ lw     $t9, GOT_camSetShake($gp)
/* 0670 */ jalr   $t9
/* 0674 */ nop
/* 0678 */ lw     $gp, 0x18($sp)
.L67C:
/* 067C */ lw     $ra, 0x1C($sp)
.L680:
/* 0680 */ addiu  $sp, $sp, 0x20
/* 0684 */ jr     $ra
/* 0688 */ nop

# dust particles on the way from it to a point
glabel DR_CaveIn_emitDust
/* 068C */ lui    $gp, 0x0
/* 0690 */ ori    $gp, $gp, 0x0
/* 0694 */ nop
/* 0698 */ addiu  $sp, $sp, -0x48
/* 069C */ sw     $s0, 0x1C($sp)
/* 06A0 */ or     $s0, $a0, $zero
/* 06A4 */ sw     $ra, 0x24($sp)
/* 06A8 */ sw     $gp, 0x20($sp)
/* 06AC */ lwc1   $f4, 0x0($a1)
/* 06B0 */ lwc1   $f6, 0xC($s0)
/* 06B4 */ lw     $at, GOT_ro($gp)
/* 06B8 */ sub.s  $f8, $f4, $f6
/* 06BC */ swc1   $f8, 0x3C($sp)
/* 06C0 */ lwc1   $f16, 0x10($s0)
/* 06C4 */ lwc1   $f10, 0x4($a1)
/* 06C8 */ sub.s  $f18, $f10, $f16
/* 06CC */ lwc1   $f10, %lo(ro_20)($at)
/* 06D0 */ lui    $at, 0x41A0
/* 06D4 */ swc1   $f18, 0x40($sp)
/* 06D8 */ lwc1   $f6, 0x14($s0)
/* 06DC */ lwc1   $f4, 0x8($a1)
/* 06E0 */ sh     $zero, 0x32($sp)
/* 06E4 */ sh     $zero, 0x34($sp)
/* 06E8 */ sub.s  $f8, $f4, $f6
/* 06EC */ sh     $zero, 0x30($sp)
/* 06F0 */ swc1   $f10, 0x38($sp)
/* 06F4 */ bnez   $a2, .L72C
/* 06F8 */ swc1   $f8, 0x44($sp)
/* 06FC */ lw     $t9, GOT_mathRnd($gp)
/* 0700 */ or     $a0, $zero, $zero
/* 0704 */ addiu  $a1, $zero, 0x32
/* 0708 */ jalr   $t9
/* 070C */ nop
/* 0710 */ mtc1   $v0, $f16
/* 0714 */ lui    $at, 0x4220
/* 0718 */ mtc1   $at, $f4
/* 071C */ cvt.s.w $f18, $f16
/* 0720 */ lw     $gp, 0x20($sp)
/* 0724 */ b      .L734
/* 0728 */ add.s  $f0, $f18, $f4
.L72C:
/* 072C */ mtc1   $at, $f0
/* 0730 */ nop
.L734:
/* 0734 */ lwc1   $f6, 0x3C($sp)
/* 0738 */ lwc1   $f10, 0x40($sp)
/* 073C */ lwc1   $f18, 0x44($sp)
/* 0740 */ mul.s  $f8, $f6, $f0
/* 0744 */ lw     $t9, GOT_mathRnd($gp)
/* 0748 */ or     $a0, $zero, $zero
/* 074C */ mul.s  $f16, $f10, $f0
/* 0750 */ addiu  $a1, $zero, 0x5
/* 0754 */ mul.s  $f4, $f18, $f0
/* 0758 */ swc1   $f8, 0x3C($sp)
/* 075C */ swc1   $f16, 0x40($sp)
/* 0760 */ swc1   $f4, 0x44($sp)
/* 0764 */ lwc1   $f6, 0xC($s0)
/* 0768 */ add.s  $f10, $f8, $f6
/* 076C */ swc1   $f10, 0x3C($sp)
/* 0770 */ lwc1   $f18, 0x10($s0)
/* 0774 */ add.s  $f8, $f16, $f18
/* 0778 */ swc1   $f8, 0x40($sp)
/* 077C */ lwc1   $f6, 0x14($s0)
/* 0780 */ add.s  $f10, $f4, $f6
/* 0784 */ jalr   $t9
/* 0788 */ swc1   $f10, 0x44($sp)
/* 078C */ bnez   $v0, .L7D0
/* 0790 */ lw     $gp, 0x20($sp)
/* 0794 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 0798 */ addiu  $t6, $zero, -0x1
/* 079C */ sw     $t6, 0x10($sp)
/* 07A0 */ lw     $t7, 0x0($t7)
/* 07A4 */ sw     $zero, 0x14($sp)
/* 07A8 */ lui    $a3, 0x20
/* 07AC */ lw     $t8, 0x0($t7)
/* 07B0 */ ori    $a3, $a3, 0x1
/* 07B4 */ or     $a0, $s0, $zero
/* 07B8 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 07BC */ addiu  $a1, $zero, 0x67A
/* 07C0 */ addiu  $a2, $sp, 0x30
/* 07C4 */ jalr   $t9
/* 07C8 */ nop
/* 07CC */ lw     $gp, 0x20($sp)
.L7D0:
/* 07D0 */ lw     $at, GOT_ro($gp)
/* 07D4 */ lw     $t1, GOT_gDLL_partfx($gp)
/* 07D8 */ addiu  $t0, $zero, -0x1
/* 07DC */ lwc1   $f16, %lo(ro_24)($at)
/* 07E0 */ lw     $t1, 0x0($t1)
/* 07E4 */ sw     $t0, 0x10($sp)
/* 07E8 */ sw     $zero, 0x14($sp)
/* 07EC */ swc1   $f16, 0x38($sp)
/* 07F0 */ lw     $t2, 0x0($t1)
/* 07F4 */ lui    $a3, 0x20
/* 07F8 */ ori    $a3, $a3, 0x1
/* 07FC */ lw     $t9, 0x8($t2)  # gDLL_partfx[1]
/* 0800 */ or     $a0, $s0, $zero
/* 0804 */ addiu  $a1, $zero, 0x67B
/* 0808 */ jalr   $t9
/* 080C */ addiu  $a2, $sp, 0x30
/* 0810 */ lw     $gp, 0x20($sp)
/* 0814 */ lw     $ra, 0x24($sp)
/* 0818 */ lw     $s0, 0x1C($sp)
/* 081C */ addiu  $sp, $sp, 0x48
/* 0820 */ jr     $ra
/* 0824 */ nop

# speed from its opacity value (" CaveIn Speed : "); command 1 makes it collapse
glabel DR_CaveIn_seqCallback
/* 0828 */ lui    $gp, 0x0
/* 082C */ ori    $gp, $gp, 0x0
/* 0830 */ nop
/* 0834 */ addiu  $sp, $sp, -0x50
/* 0838 */ sw     $s3, 0x24($sp)
/* 083C */ sw     $s2, 0x20($sp)
/* 0840 */ or     $s2, $a2, $zero
/* 0844 */ or     $s3, $a0, $zero
/* 0848 */ sw     $ra, 0x2C($sp)
/* 084C */ sw     $gp, 0x28($sp)
/* 0850 */ sw     $s1, 0x1C($sp)
/* 0854 */ sw     $s0, 0x18($sp)
/* 0858 */ sw     $a1, 0x54($sp)
/* 085C */ sw     $a3, 0x5C($sp)
/* 0860 */ lbu    $t6, 0x36($s3)
/* 0864 */ lui    $at, 0x4F80
/* 0868 */ mtc1   $t6, $f4
/* 086C */ bgez   $t6, .L880
/* 0870 */ cvt.s.w $f6, $f4
/* 0874 */ mtc1   $at, $f8
/* 0878 */ nop
/* 087C */ add.s  $f6, $f6, $f8
.L880:
/* 0880 */ swc1   $f6, 0x4C($sp)
/* 0884 */ lui    $at, 0x3D80
/* 0888 */ mtc1   $at, $f16
/* 088C */ lwc1   $f10, 0x4C($sp)
/* 0890 */ lw     $t9, GOT_func_80060B20($gp)
/* 0894 */ lw     $a0, GOT_ro($gp)
/* 0898 */ mul.s  $f18, $f10, $f16
/* 089C */ addiu  $a1, $sp, 0x4C
/* 08A0 */ addiu  $a0, $a0, %lo(ro_0)
/* 08A4 */ swc1   $f18, 0x4C($sp)
/* 08A8 */ jalr   $t9
/* 08AC */ lbu    $a2, 0x36($s3)
/* 08B0 */ lui    $at, 0x3D80
/* 08B4 */ mtc1   $at, $f8
/* 08B8 */ lwc1   $f4, 0x4C($sp)
/* 08BC */ lw     $gp, 0x28($sp)
/* 08C0 */ or     $a0, $s3, $zero
/* 08C4 */ mul.s  $f6, $f4, $f8
/* 08C8 */ lw     $t9, GOT_text($gp)
/* 08CC */ addiu  $t9, $t9, %lo(DR_CaveIn_scrollTextures)
/* 08D0 */ mfc1   $a1, $f6
/* 08D4 */ jalr   $t9
/* 08D8 */ nop
/* 08DC */ lw     $gp, 0x28($sp)
/* 08E0 */ addiu  $t7, $zero, 0xFF
/* 08E4 */ sb     $t7, 0x36($s3)
/* 08E8 */ lbu    $s1, 0x98($s2)
/* 08EC */ or     $v0, $s1, $zero
/* 08F0 */ beqz   $s1, .L934
/* 08F4 */ addiu  $s1, $s1, -0x1
/* 08F8 */ addu   $s0, $s2, $s1
/* 08FC */ addiu  $s2, $zero, 0x1
.L900:
/* 0900 */ lbu    $t8, 0x8E($s0)
/* 0904 */ bnel   $s2, $t8, .L928
/* 0908 */ or     $v0, $s1, $zero
/* 090C */ lw     $t9, GOT_text($gp)
/* 0910 */ or     $a0, $s3, $zero
/* 0914 */ addiu  $t9, $t9, %lo(DR_CaveIn_collapse)
/* 0918 */ jalr   $t9
/* 091C */ nop
/* 0920 */ lw     $gp, 0x28($sp)
/* 0924 */ or     $v0, $s1, $zero
.L928:
/* 0928 */ addiu  $s0, $s0, -0x1
/* 092C */ bnez   $s1, .L900
/* 0930 */ addiu  $s1, $s1, -0x1
.L934:
/* 0934 */ lwc1   $f10, 0xC($s3)
/* 0938 */ lui    $at, 0x4248
/* 093C */ mtc1   $at, $f18
/* 0940 */ swc1   $f10, 0x3C($sp)
/* 0944 */ lwc1   $f16, 0x10($s3)
/* 0948 */ or     $v0, $zero, $zero
/* 094C */ lw     $s0, 0x18($sp)
/* 0950 */ add.s  $f4, $f16, $f18
/* 0954 */ lw     $s1, 0x1C($sp)
/* 0958 */ lw     $ra, 0x2C($sp)
/* 095C */ swc1   $f4, 0x40($sp)
/* 0960 */ lw     $s2, 0x20($sp)
/* 0964 */ lw     $s3, 0x24($sp)
/* 0968 */ jr     $ra
/* 096C */ addiu  $sp, $sp, 0x50

# sets its bit, second model, no more hits, stops the sounds
glabel DR_CaveIn_collapse
/* 0970 */ lui    $gp, 0x0
/* 0974 */ ori    $gp, $gp, 0x0
/* 0978 */ nop
/* 097C */ addiu  $sp, $sp, -0x38
/* 0980 */ sw     $s0, 0x18($sp)
/* 0984 */ or     $s0, $a0, $zero
/* 0988 */ sw     $ra, 0x24($sp)
/* 098C */ sw     $gp, 0x20($sp)
/* 0990 */ sw     $s1, 0x1C($sp)
/* 0994 */ lw     $t9, GOT_bitTableSet($gp)
/* 0998 */ lw     $v0, 0x4C($s0)
/* 099C */ lw     $s1, 0xB8($s0)
/* 09A0 */ addiu  $a1, $zero, 0x1
/* 09A4 */ jalr   $t9
/* 09A8 */ lh     $a0, 0x1E($v0)
/* 09AC */ lw     $gp, 0x20($sp)
/* 09B0 */ addiu  $a1, $s1, 0x68
/* 09B4 */ sw     $a1, 0x28($sp)
/* 09B8 */ lw     $t9, GOT_text($gp)
/* 09BC */ or     $a0, $s0, $zero
/* 09C0 */ addiu  $a2, $zero, 0x1
/* 09C4 */ addiu  $t9, $t9, %lo(DR_CaveIn_emitDust)
/* 09C8 */ jalr   $t9
/* 09CC */ nop
/* 09D0 */ lw     $gp, 0x20($sp)
/* 09D4 */ or     $a0, $s0, $zero
/* 09D8 */ lw     $a1, 0x28($sp)
/* 09DC */ lw     $t9, GOT_text($gp)
/* 09E0 */ addiu  $a2, $zero, 0x1
/* 09E4 */ addiu  $t9, $t9, %lo(DR_CaveIn_emitDust)
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lw     $gp, 0x20($sp)
/* 09F4 */ or     $a0, $s0, $zero
/* 09F8 */ lw     $a1, 0x28($sp)
/* 09FC */ lw     $t9, GOT_text($gp)
/* 0A00 */ addiu  $a2, $zero, 0x1
/* 0A04 */ addiu  $t9, $t9, %lo(DR_CaveIn_emitDust)
/* 0A08 */ jalr   $t9
/* 0A0C */ nop
/* 0A10 */ lw     $gp, 0x20($sp)
/* 0A14 */ or     $a0, $s0, $zero
/* 0A18 */ addiu  $a1, $zero, 0x1
/* 0A1C */ lw     $t9, GOT_objSetModelNo($gp)
/* 0A20 */ jalr   $t9
/* 0A24 */ nop
/* 0A28 */ lw     $gp, 0x20($sp)
/* 0A2C */ or     $a0, $s0, $zero
/* 0A30 */ lw     $a1, 0x54($s0)
/* 0A34 */ lw     $t9, GOT_func_800269CC($gp)
/* 0A38 */ addiu  $a2, $zero, 0x1
/* 0A3C */ jalr   $t9
/* 0A40 */ nop
/* 0A44 */ lw     $gp, 0x20($sp)
/* 0A48 */ or     $a0, $s0, $zero
/* 0A4C */ or     $a1, $zero, $zero
/* 0A50 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0A54 */ jalr   $t9
/* 0A58 */ nop
/* 0A5C */ lw     $gp, 0x20($sp)
/* 0A60 */ or     $a0, $s0, $zero
/* 0A64 */ lw     $t9, GOT_objHitsClearFlag40($gp)
/* 0A68 */ jalr   $t9
/* 0A6C */ nop
/* 0A70 */ lw     $gp, 0x20($sp)
/* 0A74 */ lw     $a0, 0x10C($s1)
/* 0A78 */ lw     $t6, GOT_gDLL_amsfx($gp)
/* 0A7C */ lw     $t6, 0x0($t6)
/* 0A80 */ lw     $t7, 0x0($t6)
/* 0A84 */ lw     $t9, 0x1C($t7)  # gDLL_amsfx[6]
/* 0A88 */ jalr   $t9
/* 0A8C */ nop
/* 0A90 */ lw     $gp, 0x20($sp)
/* 0A94 */ lw     $a0, 0x110($s1)
/* 0A98 */ lw     $t8, GOT_gDLL_amsfx($gp)
/* 0A9C */ lw     $t8, 0x0($t8)
/* 0AA0 */ lw     $t0, 0x0($t8)
/* 0AA4 */ lw     $t9, 0x1C($t0)  # gDLL_amsfx[6]
/* 0AA8 */ jalr   $t9
/* 0AAC */ nop
/* 0AB0 */ lw     $gp, 0x20($sp)
/* 0AB4 */ or     $a0, $s0, $zero
/* 0AB8 */ lw     $t9, GOT_func_80026160($gp)
/* 0ABC */ jalr   $t9
/* 0AC0 */ nop
/* 0AC4 */ lw     $gp, 0x20($sp)
/* 0AC8 */ or     $a0, $s0, $zero
/* 0ACC */ lw     $t9, GOT_objHitsClearFlag40($gp)
/* 0AD0 */ jalr   $t9
/* 0AD4 */ nop
/* 0AD8 */ lw     $gp, 0x20($sp)
/* 0ADC */ addiu  $t1, $zero, 0x1
/* 0AE0 */ sb     $t1, 0x114($s1)
/* 0AE4 */ lw     $ra, 0x24($sp)
/* 0AE8 */ lw     $s0, 0x18($sp)
/* 0AEC */ lw     $s1, 0x1C($sp)
/* 0AF0 */ jr     $ra
/* 0AF4 */ addiu  $sp, $sp, 0x38
/* 0AF8 */ nop
/* 0AFC */ nop

dll_rodata
ro_0:
    .asciz " CaveIn Speed : %f %i  \n"
    .balign 4
ro_1C:
    .word 0x446D8000  # 950f
ro_20:
    .word 0x3BC49BA6  # 0.006f
ro_24:
    .word 0x3CF5C28F  # 0.03f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x01020300
    .word 0x96FAFA00
data_8:
    .word 0xC8E6FA00
    .word 0x00000000
