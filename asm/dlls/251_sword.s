# DLL 251 (id 0x802A): sword (objects: sword, staff, club)
# text 0x2650, rodata 0x10, data 0xC0, bss 0x10
.include "dll.inc"

dll_header 20, 1, 1
dll_ctor   sword_ctor
dll_dtor   sword_dtor
dll_export sword_setup  # 0
dll_export sword_control  # 1
dll_export sword_update  # 2
dll_export sword_print  # 3
dll_export sword_free  # 4
dll_export sword_getModelFlags  # 5
dll_export sword_getStateSize  # 6
dll_export sword_setStaffAnimSpeed  # 7
dll_export sword_foldStaff  # 8
dll_export sword_updateTrail  # 9
dll_export sword_draw  # 10
dll_export sword_toggleTrail  # 11
dll_export sword_setTrailOn  # 12
dll_export sword_setField8C  # 13
dll_export sword_setCharge  # 14
dll_export sword_addCharge  # 15
dll_export sword_getCharge  # 16
dll_export sword_getEndPoints  # 17
dll_export sword_setTrailRange  # 18
dll_export sword_getTrailType  # 19
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import texLoadActual, 0x14
got_import dllLoadActual, 0x18
got_import texFreeTexture, 0x1C
got_import dllFree, 0x20
got_import mmAlloc, 0x24
got_import gDLL_amsfx, 0x28
got_import D_8008C958, 0x2C
got_import objAdvanceAnim, 0x30
got_import envLightFxStart, 0x34
got_import D_8008C950, 0x38
got_import mmFree, 0x3C
got_import gDLL_expgfx, 0x40
got_import mathSinF, 0x44
got_import mathCosF, 0x48
got_import sqrtf, 0x4C
got_import curveEvalBSpline, 0x50
got_import dlSetPrimColour, 0x54
got_import texSetup, 0x58
got_import dlSetEnvColour, 0x5C
got_import camPushTransform, 0x60
got_import dlTriangles, 0x64
got_import lightSetPrimColour, 0x68
dll_gp_relocs
    .word sword_ctor
    .word sword_dtor
    .word sword_setup
    .word sword_control
    .word sword_free
    .word sword_foldStaff
    .word sword_updateTrail
    .word sword_draw
    .word sword_addTrailPoints
    .word sword_trailAlpha
    .word sword_drawTrail
dll_data_relocs
dll_got_end

dll_text

glabel sword_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ addiu  $sp, $sp, -0x30
/* 0010 */ sw     $ra, 0x2C($sp)
/* 0014 */ sw     $gp, 0x28($sp)
/* 0018 */ sw     $s3, 0x24($sp)
/* 001C */ sw     $s2, 0x20($sp)
/* 0020 */ sw     $s1, 0x1C($sp)
/* 0024 */ sw     $s0, 0x18($sp)
/* 0028 */ sw     $a0, 0x30($sp)
/* 002C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0030 */ jalr   $t9
/* 0034 */ nop
/* 0038 */ lh     $t6, 0x46($v0)
/* 003C */ lw     $gp, 0x28($sp)
/* 0040 */ bnez   $t6, .L60
/* 0044 */ nop
/* 0048 */ lw     $s3, GOT_bss($gp)
/* 004C */ lw     $t7, GOT_data($gp)
/* 0050 */ addiu  $s3, $s3, %lo(bss_8)
/* 0054 */ addiu  $t7, $t7, %lo(data_4)
/* 0058 */ b      .L74
/* 005C */ sw     $t7, 0x0($s3)
.L60:
/* 0060 */ lw     $s3, GOT_bss($gp)
/* 0064 */ lw     $t8, GOT_data($gp)
/* 0068 */ addiu  $s3, $s3, %lo(bss_8)
/* 006C */ addiu  $t8, $t8, %lo(data_0)
/* 0070 */ sw     $t8, 0x0($s3)
.L74:
/* 0074 */ lw     $t9, GOT_bss($gp)
/* 0078 */ lw     $t9, %lo(bss_0)($t9)
/* 007C */ bnez   $t9, .LC4
/* 0080 */ nop
/* 0084 */ lw     $s0, GOT_bss($gp)
/* 0088 */ lw     $s2, GOT_bss($gp)
/* 008C */ or     $s1, $zero, $zero
/* 0090 */ addiu  $s0, $s0, %lo(bss_0)
/* 0094 */ addiu  $s2, $s2, %lo(bss_8)
.L98:
/* 0098 */ lw     $t0, 0x0($s3)
/* 009C */ lw     $t9, GOT_texLoadActual($gp)
/* 00A0 */ or     $a1, $zero, $zero
/* 00A4 */ addu   $t1, $t0, $s1
/* 00A8 */ jalr   $t9
/* 00AC */ lh     $a0, 0x0($t1)
/* 00B0 */ addiu  $s0, $s0, 0x4
/* 00B4 */ lw     $gp, 0x28($sp)
/* 00B8 */ sw     $v0, -0x4($s0)
/* 00BC */ bne    $s0, $s2, .L98
/* 00C0 */ addiu  $s1, $s1, 0x2
.LC4:
/* 00C4 */ lw     $s0, GOT_data($gp)
/* 00C8 */ addiu  $s0, $s0, %lo(data_78)
/* 00CC */ lw     $t2, 0x0($s0)
/* 00D0 */ bnez   $t2, .LF4
/* 00D4 */ nop
/* 00D8 */ lw     $t9, GOT_dllLoadActual($gp)
/* 00DC */ addiu  $a0, $zero, 0x1002
/* 00E0 */ addiu  $a1, $zero, 0x1
/* 00E4 */ jalr   $t9
/* 00E8 */ or     $a2, $zero, $zero
/* 00EC */ lw     $gp, 0x28($sp)
/* 00F0 */ sw     $v0, 0x0($s0)
.LF4:
/* 00F4 */ lw     $s0, GOT_data($gp)
/* 00F8 */ addiu  $s0, $s0, %lo(data_7C)
/* 00FC */ lw     $t3, 0x0($s0)
/* 0100 */ bnel   $t3, $zero, .L128
/* 0104 */ lw     $ra, 0x2C($sp)
/* 0108 */ lw     $t9, GOT_dllLoadActual($gp)
/* 010C */ addiu  $a0, $zero, 0x1040
/* 0110 */ addiu  $a1, $zero, 0x1
/* 0114 */ jalr   $t9
/* 0118 */ or     $a2, $zero, $zero
/* 011C */ lw     $gp, 0x28($sp)
/* 0120 */ sw     $v0, 0x0($s0)
/* 0124 */ lw     $ra, 0x2C($sp)
.L128:
/* 0128 */ lw     $s0, 0x18($sp)
/* 012C */ lw     $s1, 0x1C($sp)
/* 0130 */ lw     $s2, 0x20($sp)
/* 0134 */ lw     $s3, 0x24($sp)
/* 0138 */ jr     $ra
/* 013C */ addiu  $sp, $sp, 0x30

glabel sword_dtor
/* 0140 */ lui    $gp, 0x0
/* 0144 */ ori    $gp, $gp, 0x0
/* 0148 */ nop
/* 014C */ addiu  $sp, $sp, -0x28
/* 0150 */ sw     $ra, 0x24($sp)
/* 0154 */ sw     $gp, 0x20($sp)
/* 0158 */ sw     $s1, 0x1C($sp)
/* 015C */ sw     $s0, 0x18($sp)
/* 0160 */ sw     $a0, 0x28($sp)
/* 0164 */ lw     $t6, GOT_bss($gp)
/* 0168 */ lw     $t6, %lo(bss_0)($t6)
/* 016C */ beqz   $t6, .L1A0
/* 0170 */ nop
/* 0174 */ lw     $s0, GOT_bss($gp)
/* 0178 */ lw     $s1, GOT_bss($gp)
/* 017C */ addiu  $s0, $s0, %lo(bss_0)
/* 0180 */ addiu  $s1, $s1, %lo(bss_8)
.L184:
/* 0184 */ lw     $t9, GOT_texFreeTexture($gp)
/* 0188 */ lw     $a0, 0x0($s0)
/* 018C */ jalr   $t9
/* 0190 */ nop
/* 0194 */ addiu  $s0, $s0, 0x4
/* 0198 */ bne    $s0, $s1, .L184
/* 019C */ lw     $gp, 0x20($sp)
.L1A0:
/* 01A0 */ lw     $a0, GOT_data($gp)
/* 01A4 */ lw     $a0, %lo(data_78)($a0)
/* 01A8 */ beqz   $a0, .L1C0
/* 01AC */ nop
/* 01B0 */ lw     $t9, GOT_dllFree($gp)
/* 01B4 */ jalr   $t9
/* 01B8 */ nop
/* 01BC */ lw     $gp, 0x20($sp)
.L1C0:
/* 01C0 */ lw     $a0, GOT_data($gp)
/* 01C4 */ lw     $a0, %lo(data_7C)($a0)
/* 01C8 */ beql   $a0, $zero, .L1E4
/* 01CC */ lw     $ra, 0x24($sp)
/* 01D0 */ lw     $t9, GOT_dllFree($gp)
/* 01D4 */ jalr   $t9
/* 01D8 */ nop
/* 01DC */ lw     $gp, 0x20($sp)
/* 01E0 */ lw     $ra, 0x24($sp)
.L1E4:
/* 01E4 */ lw     $s0, 0x18($sp)
/* 01E8 */ lw     $s1, 0x1C($sp)
/* 01EC */ jr     $ra
/* 01F0 */ addiu  $sp, $sp, 0x28

# export 0
glabel sword_setup
/* 01F4 */ lui    $gp, 0x0
/* 01F8 */ ori    $gp, $gp, 0x0
/* 01FC */ nop
/* 0200 */ addiu  $sp, $sp, -0x50
/* 0204 */ lui    $at, 0x3F80
/* 0208 */ mtc1   $at, $f0
/* 020C */ sw     $ra, 0x1C($sp)
/* 0210 */ sw     $gp, 0x18($sp)
/* 0214 */ sw     $a0, 0x50($sp)
/* 0218 */ sw     $a1, 0x54($sp)
/* 021C */ sw     $a2, 0x58($sp)
/* 0220 */ lw     $t6, 0x50($sp)
/* 0224 */ lui    $at, 0xBF80
/* 0228 */ mtc1   $at, $f4
/* 022C */ lw     $t2, 0xB8($t6)
/* 0230 */ addiu  $t7, $zero, -0x1
/* 0234 */ addiu  $t8, $zero, 0x10
/* 0238 */ swc1   $f4, 0x58($t2)
/* 023C */ sh     $t7, 0x70($t2)
/* 0240 */ sh     $t8, 0x82($t2)
/* 0244 */ swc1   $f0, 0x5C($t2)
/* 0248 */ swc1   $f0, 0x60($t2)
/* 024C */ lw     $t9, 0x50($sp)
/* 0250 */ addiu  $at, $zero, 0x23
/* 0254 */ addiu  $t7, $zero, 0x1
/* 0258 */ lh     $v0, 0x46($t9)
/* 025C */ addiu  $t5, $zero, 0x96
/* 0260 */ addiu  $t3, $zero, 0x96
/* 0264 */ beq    $v0, $at, .L2A4
/* 0268 */ addiu  $a1, $zero, 0x1A
/* 026C */ addiu  $at, $zero, 0x69
/* 0270 */ beq    $v0, $at, .L284
/* 0274 */ addiu  $t6, $zero, 0x2
/* 0278 */ or     $t5, $zero, $zero
/* 027C */ b      .L2B8
/* 0280 */ or     $t3, $zero, $zero
.L284:
/* 0284 */ addiu  $v0, $zero, 0xFF
/* 0288 */ sh     $t6, 0x8A($t2)
/* 028C */ sh     $v0, 0x7A($t2)
/* 0290 */ sh     $v0, 0x7C($t2)
/* 0294 */ sh     $v0, 0x7E($t2)
/* 0298 */ addiu  $t5, $zero, 0x96
/* 029C */ b      .L2B8
/* 02A0 */ addiu  $t3, $zero, 0x96
.L2A4:
/* 02A4 */ addiu  $v0, $zero, 0xFF
/* 02A8 */ sh     $t7, 0x8A($t2)
/* 02AC */ sh     $v0, 0x7A($t2)
/* 02B0 */ sh     $v0, 0x7C($t2)
/* 02B4 */ sh     $v0, 0x7E($t2)
.L2B8:
/* 02B8 */ beqz   $t5, .L4B0
/* 02BC */ sll    $t0, $t5, 4
/* 02C0 */ sll    $t1, $t3, 4
/* 02C4 */ sll    $t9, $t1, 1
/* 02C8 */ sll    $t8, $t0, 1
/* 02CC */ addu   $t6, $t8, $t9
/* 02D0 */ lw     $t9, GOT_mmAlloc($gp)
/* 02D4 */ sll    $t7, $t5, 3
/* 02D8 */ addu   $t7, $t7, $t5
/* 02DC */ sll    $t7, $t7, 2
/* 02E0 */ addu   $a0, $t6, $t7
/* 02E4 */ sw     $t1, 0x24($sp)
/* 02E8 */ or     $a2, $zero, $zero
/* 02EC */ sw     $t0, 0x28($sp)
/* 02F0 */ sw     $t2, 0x4C($sp)
/* 02F4 */ sw     $t3, 0x40($sp)
/* 02F8 */ jalr   $t9
/* 02FC */ sw     $t5, 0x44($sp)
/* 0300 */ lw     $t1, 0x24($sp)
/* 0304 */ lw     $t0, 0x28($sp)
/* 0308 */ lw     $t2, 0x4C($sp)
/* 030C */ lw     $t3, 0x40($sp)
/* 0310 */ lw     $gp, 0x18($sp)
/* 0314 */ lw     $t5, 0x44($sp)
/* 0318 */ addu   $v1, $v0, $t1
/* 031C */ addu   $a0, $v1, $t1
/* 0320 */ addu   $a1, $a0, $t0
/* 0324 */ addu   $t8, $a1, $t0
/* 0328 */ sll    $t4, $t3, 1
/* 032C */ or     $a3, $zero, $zero
/* 0330 */ sw     $v0, 0x8($t2)
/* 0334 */ sw     $v1, 0xC($t2)
/* 0338 */ sw     $a0, 0x0($t2)
/* 033C */ sw     $a1, 0x4($t2)
/* 0340 */ blez   $t4, .L4B4
/* 0344 */ sw     $t8, 0x10($t2)
/* 0348 */ andi   $v0, $t4, 0x3
/* 034C */ beqz   $v0, .L3AC
/* 0350 */ or     $t3, $v0, $zero
/* 0354 */ sll    $a0, $zero, 4
/* 0358 */ addiu  $t1, $zero, 0x40
/* 035C */ addiu  $t0, $zero, 0x3
/* 0360 */ addiu  $a2, $zero, 0x2
/* 0364 */ addiu  $a1, $zero, 0x1
.L368:
/* 0368 */ andi   $t9, $a3, 0x1
/* 036C */ beqz   $t9, .L388
/* 0370 */ lw     $v1, 0x8($t2)
/* 0374 */ addu   $v0, $v1, $a0
/* 0378 */ sb     $a1, 0x1($v0)
/* 037C */ sb     $a2, 0x2($v0)
/* 0380 */ b      .L398
/* 0384 */ sb     $t0, 0x3($v0)
.L388:
/* 0388 */ addu   $v0, $v1, $a0
/* 038C */ sb     $zero, 0x1($v0)
/* 0390 */ sb     $a2, 0x2($v0)
/* 0394 */ sb     $a1, 0x3($v0)
.L398:
/* 0398 */ addiu  $a3, $a3, 0x1
/* 039C */ sb     $t1, 0x0($v0)
/* 03A0 */ bne    $t3, $a3, .L368
/* 03A4 */ addiu  $a0, $a0, 0x10
/* 03A8 */ beq    $a3, $t4, .L4B4
.L3AC:
/* 03AC */ addiu  $a1, $zero, 0x1
/* 03B0 */ addiu  $a2, $zero, 0x2
/* 03B4 */ addiu  $t0, $zero, 0x3
/* 03B8 */ addiu  $t1, $zero, 0x40
/* 03BC */ sll    $a0, $a3, 4
.L3C0:
/* 03C0 */ andi   $t6, $a3, 0x1
/* 03C4 */ beqz   $t6, .L3E0
/* 03C8 */ lw     $v1, 0x8($t2)
/* 03CC */ addu   $v0, $v1, $a0
/* 03D0 */ sb     $a1, 0x1($v0)
/* 03D4 */ sb     $a2, 0x2($v0)
/* 03D8 */ b      .L3F0
/* 03DC */ sb     $t0, 0x3($v0)
.L3E0:
/* 03E0 */ addu   $v0, $v1, $a0
/* 03E4 */ sb     $zero, 0x1($v0)
/* 03E8 */ sb     $a2, 0x2($v0)
/* 03EC */ sb     $a1, 0x3($v0)
.L3F0:
/* 03F0 */ addiu  $t7, $a3, 0x1
/* 03F4 */ andi   $t8, $t7, 0x1
/* 03F8 */ sb     $t1, 0x0($v0)
/* 03FC */ beqz   $t8, .L418
/* 0400 */ lw     $v1, 0x8($t2)
/* 0404 */ addu   $v0, $v1, $a0
/* 0408 */ sb     $a1, 0x11($v0)
/* 040C */ sb     $a2, 0x12($v0)
/* 0410 */ b      .L428
/* 0414 */ sb     $t0, 0x13($v0)
.L418:
/* 0418 */ addu   $v0, $v1, $a0
/* 041C */ sb     $zero, 0x11($v0)
/* 0420 */ sb     $a2, 0x12($v0)
/* 0424 */ sb     $a1, 0x13($v0)
.L428:
/* 0428 */ addiu  $t9, $a3, 0x2
/* 042C */ andi   $t6, $t9, 0x1
/* 0430 */ sb     $t1, 0x10($v0)
/* 0434 */ beqz   $t6, .L450
/* 0438 */ lw     $v1, 0x8($t2)
/* 043C */ addu   $v0, $v1, $a0
/* 0440 */ sb     $a1, 0x21($v0)
/* 0444 */ sb     $a2, 0x22($v0)
/* 0448 */ b      .L460
/* 044C */ sb     $t0, 0x23($v0)
.L450:
/* 0450 */ addu   $v0, $v1, $a0
/* 0454 */ sb     $zero, 0x21($v0)
/* 0458 */ sb     $a2, 0x22($v0)
/* 045C */ sb     $a1, 0x23($v0)
.L460:
/* 0460 */ addiu  $t7, $a3, 0x3
/* 0464 */ andi   $t8, $t7, 0x1
/* 0468 */ sb     $t1, 0x20($v0)
/* 046C */ beqz   $t8, .L488
/* 0470 */ lw     $v1, 0x8($t2)
/* 0474 */ addu   $v0, $v1, $a0
/* 0478 */ sb     $a1, 0x31($v0)
/* 047C */ sb     $a2, 0x32($v0)
/* 0480 */ b      .L498
/* 0484 */ sb     $t0, 0x33($v0)
.L488:
/* 0488 */ addu   $v0, $v1, $a0
/* 048C */ sb     $zero, 0x31($v0)
/* 0490 */ sb     $a2, 0x32($v0)
/* 0494 */ sb     $a1, 0x33($v0)
.L498:
/* 0498 */ addiu  $a3, $a3, 0x4
/* 049C */ sb     $t1, 0x30($v0)
/* 04A0 */ bne    $a3, $t4, .L3C0
/* 04A4 */ addiu  $a0, $a0, 0x40
/* 04A8 */ b      .L4B8
/* 04AC */ lw     $t9, 0x50($sp)
.L4B0:
/* 04B0 */ sw     $zero, 0x8($t2)
.L4B4:
/* 04B4 */ lw     $t9, 0x50($sp)
.L4B8:
/* 04B8 */ addiu  $t6, $zero, 0x29
/* 04BC */ lw     $v0, 0x54($t9)
/* 04C0 */ beql   $v0, $zero, .L4D0
/* 04C4 */ sh     $t5, 0x80($t2)
/* 04C8 */ sb     $t6, 0xA1($v0)
/* 04CC */ sh     $t5, 0x80($t2)
.L4D0:
/* 04D0 */ lw     $ra, 0x1C($sp)
/* 04D4 */ addiu  $sp, $sp, 0x50
/* 04D8 */ jr     $ra
/* 04DC */ nop

# export 1
glabel sword_control
/* 04E0 */ lui    $gp, 0x0
/* 04E4 */ ori    $gp, $gp, 0x0
/* 04E8 */ nop
/* 04EC */ addiu  $sp, $sp, -0x40
/* 04F0 */ sw     $ra, 0x2C($sp)
/* 04F4 */ sw     $gp, 0x28($sp)
/* 04F8 */ sw     $a0, 0x40($sp)
/* 04FC */ lw     $t9, GOT_objGetPlayer($gp)
/* 0500 */ jalr   $t9
/* 0504 */ nop
/* 0508 */ lw     $t6, 0x40($sp)
/* 050C */ sw     $v0, 0x30($sp)
/* 0510 */ addiu  $at, $zero, 0x23
/* 0514 */ lh     $v1, 0x46($t6)
/* 0518 */ lw     $gp, 0x28($sp)
/* 051C */ lw     $t7, 0x40($sp)
/* 0520 */ beq    $v1, $at, .L52C
/* 0524 */ addiu  $at, $zero, 0x69
/* 0528 */ bne    $v1, $at, .L9D0
.L52C:
/* 052C */ addiu  $at, $zero, 0x69
/* 0530 */ bne    $v1, $at, .L650
/* 0534 */ lw     $t0, 0xB8($t7)
/* 0538 */ lw     $t8, 0x40($sp)
/* 053C */ mtc1   $zero, $f12
/* 0540 */ lui    $at, 0x3F80
/* 0544 */ lwc1   $f2, 0x98($t8)
/* 0548 */ c.eq.s $f12, $f2
/* 054C */ nop
/* 0550 */ bc1fl  .L5B8
/* 0554 */ mtc1   $at, $f6
/* 0558 */ lwc1   $f4, 0x14($t0)
/* 055C */ c.lt.s $f12, $f4
/* 0560 */ nop
/* 0564 */ bc1fl  .L5B8
/* 0568 */ mtc1   $at, $f6
/* 056C */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 0570 */ sw     $zero, 0x10($sp)
/* 0574 */ sw     $zero, 0x14($sp)
/* 0578 */ lw     $t9, 0x0($t9)
/* 057C */ sw     $zero, 0x18($sp)
/* 0580 */ sw     $t0, 0x3C($sp)
/* 0584 */ lw     $t2, 0x0($t9)
/* 0588 */ or     $a0, $zero, $zero
/* 058C */ addiu  $a1, $zero, 0xAF
/* 0590 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0594 */ addiu  $a2, $zero, 0x7F
/* 0598 */ or     $a3, $zero, $zero
/* 059C */ jalr   $t9
/* 05A0 */ nop
/* 05A4 */ lw     $t0, 0x3C($sp)
/* 05A8 */ lw     $gp, 0x28($sp)
/* 05AC */ b      .L620
/* 05B0 */ lwc1   $f0, 0x14($t0)
/* 05B4 */ mtc1   $at, $f6
.L5B8:
/* 05B8 */ lwc1   $f0, 0x14($t0)
/* 05BC */ c.eq.s $f6, $f2
/* 05C0 */ nop
/* 05C4 */ bc1f   .L620
/* 05C8 */ nop
/* 05CC */ c.lt.s $f0, $f12
/* 05D0 */ nop
/* 05D4 */ bc1f   .L620
/* 05D8 */ nop
/* 05DC */ lw     $t3, GOT_gDLL_amsfx($gp)
/* 05E0 */ sw     $zero, 0x10($sp)
/* 05E4 */ sw     $zero, 0x14($sp)
/* 05E8 */ lw     $t3, 0x0($t3)
/* 05EC */ sw     $zero, 0x18($sp)
/* 05F0 */ sw     $t0, 0x3C($sp)
/* 05F4 */ lw     $t4, 0x0($t3)
/* 05F8 */ or     $a0, $zero, $zero
/* 05FC */ addiu  $a1, $zero, 0xB0
/* 0600 */ lw     $t9, 0xC($t4)  # gDLL_amsfx[2]
/* 0604 */ addiu  $a2, $zero, 0x7F
/* 0608 */ or     $a3, $zero, $zero
/* 060C */ jalr   $t9
/* 0610 */ nop
/* 0614 */ lw     $t0, 0x3C($sp)
/* 0618 */ lw     $gp, 0x28($sp)
/* 061C */ lwc1   $f0, 0x14($t0)
.L620:
/* 0620 */ lw     $t9, GOT_objAdvanceAnim($gp)
/* 0624 */ lw     $t1, GOT_D_8008C958($gp)
/* 0628 */ mfc1   $a1, $f0
/* 062C */ lw     $a0, 0x40($sp)
/* 0630 */ or     $a3, $zero, $zero
/* 0634 */ sw     $t0, 0x3C($sp)
/* 0638 */ jalr   $t9
/* 063C */ lw     $a2, 0x0($t1)
/* 0640 */ lw     $gp, 0x28($sp)
/* 0644 */ lw     $t0, 0x3C($sp)
/* 0648 */ b      .L654
/* 064C */ lw     $t1, GOT_D_8008C958($gp)
.L650:
/* 0650 */ lw     $t1, GOT_D_8008C958($gp)
.L654:
/* 0654 */ lh     $a0, 0x76($t0)
/* 0658 */ lh     $t5, 0x78($t0)
/* 065C */ beql   $a0, $t5, .L7C4
/* 0660 */ lbu    $t8, 0x84($t0)
/* 0664 */ mtc1   $zero, $f0
/* 0668 */ addiu  $a1, $zero, 0x24
.L66C:
/* 066C */ multu  $a0, $a1
/* 0670 */ lh     $t7, 0x82($t0)
/* 0674 */ lw     $t6, 0x10($t0)
/* 0678 */ lwc1   $f8, 0x0($t1)
/* 067C */ mtc1   $t7, $f10
/* 0680 */ nop
/* 0684 */ cvt.s.w $f16, $f10
/* 0688 */ mflo   $v1
/* 068C */ addu   $v0, $t6, $v1
/* 0690 */ lh     $t8, 0x1C($v0)
/* 0694 */ mul.s  $f18, $f8, $f16
/* 0698 */ mtc1   $t8, $f4
/* 069C */ nop
/* 06A0 */ cvt.s.w $f6, $f4
/* 06A4 */ sub.s  $f10, $f6, $f18
/* 06A8 */ trunc.w.s $f8, $f10
/* 06AC */ mfc1   $t3, $f8
/* 06B0 */ nop
/* 06B4 */ sh     $t3, 0x1C($v0)
/* 06B8 */ lh     $t9, 0x82($t0)
/* 06BC */ lw     $t4, 0x10($t0)
/* 06C0 */ lwc1   $f16, 0x0($t1)
/* 06C4 */ mtc1   $t9, $f4
/* 06C8 */ addu   $v0, $t4, $v1
/* 06CC */ lh     $t5, 0x40($v0)
/* 06D0 */ cvt.s.w $f6, $f4
/* 06D4 */ mtc1   $t5, $f10
/* 06D8 */ nop
/* 06DC */ cvt.s.w $f8, $f10
/* 06E0 */ mul.s  $f18, $f16, $f6
/* 06E4 */ sub.s  $f4, $f8, $f18
/* 06E8 */ trunc.w.s $f16, $f4
/* 06EC */ mfc1   $t7, $f16
/* 06F0 */ nop
/* 06F4 */ sh     $t7, 0x40($v0)
/* 06F8 */ lw     $t8, 0x10($t0)
/* 06FC */ addu   $v0, $t8, $v1
/* 0700 */ lh     $t2, 0x1C($v0)
/* 0704 */ bgezl  $t2, .L71C
/* 0708 */ lh     $t4, 0x40($v0)
/* 070C */ sh     $zero, 0x1C($v0)
/* 0710 */ lw     $t3, 0x10($t0)
/* 0714 */ addu   $v0, $t3, $v1
/* 0718 */ lh     $t4, 0x40($v0)
.L71C:
/* 071C */ bgezl  $t4, .L734
/* 0720 */ lwc1   $f6, 0x18($v0)
/* 0724 */ sh     $zero, 0x40($v0)
/* 0728 */ lw     $t9, 0x10($t0)
/* 072C */ addu   $v0, $t9, $v1
/* 0730 */ lwc1   $f6, 0x18($v0)
.L734:
/* 0734 */ lwc1   $f10, 0x0($t1)
/* 0738 */ sub.s  $f8, $f6, $f10
/* 073C */ swc1   $f8, 0x18($v0)
/* 0740 */ lw     $t5, 0x10($t0)
/* 0744 */ addu   $t6, $t5, $v1
/* 0748 */ lwc1   $f18, 0x18($t6)
/* 074C */ c.lt.s $f18, $f0
/* 0750 */ nop
/* 0754 */ bc1fl  .L7A0
/* 0758 */ lh     $t6, 0x80($t0)
/* 075C */ lh     $t7, 0x88($t0)
/* 0760 */ addiu  $t8, $t7, -0x2
/* 0764 */ sh     $t8, 0x88($t0)
/* 0768 */ lh     $t2, 0x88($t0)
/* 076C */ bgezl  $t2, .L77C
/* 0770 */ lh     $t3, 0x76($t0)
/* 0774 */ sh     $zero, 0x88($t0)
/* 0778 */ lh     $t3, 0x76($t0)
.L77C:
/* 077C */ lh     $t5, 0x80($t0)
/* 0780 */ addiu  $t4, $t3, 0x2
/* 0784 */ sh     $t4, 0x76($t0)
/* 0788 */ lh     $t9, 0x76($t0)
/* 078C */ slt    $at, $t9, $t5
/* 0790 */ bnel   $at, $zero, .L7A0
/* 0794 */ lh     $t6, 0x80($t0)
/* 0798 */ sh     $zero, 0x76($t0)
/* 079C */ lh     $t6, 0x80($t0)
.L7A0:
/* 07A0 */ addiu  $a0, $a0, 0x2
/* 07A4 */ slt    $at, $a0, $t6
/* 07A8 */ bnel   $at, $zero, .L7B8
/* 07AC */ lh     $t7, 0x78($t0)
/* 07B0 */ or     $a0, $zero, $zero
/* 07B4 */ lh     $t7, 0x78($t0)
.L7B8:
/* 07B8 */ bne    $a0, $t7, .L66C
/* 07BC */ nop
/* 07C0 */ lbu    $t8, 0x84($t0)
.L7C4:
/* 07C4 */ andi   $t2, $t8, 0x1
/* 07C8 */ bnel   $t2, $zero, .L7F8
/* 07CC */ lw     $a0, 0x30($sp)
/* 07D0 */ lh     $t3, 0x88($t0)
/* 07D4 */ addiu  $t4, $zero, -0x1
/* 07D8 */ lui    $at, 0xBF80
/* 07DC */ bnez   $t3, .L7F4
/* 07E0 */ addiu  $t9, $zero, 0x10
/* 07E4 */ mtc1   $at, $f4
/* 07E8 */ sh     $t4, 0x70($t0)
/* 07EC */ sh     $t9, 0x82($t0)
/* 07F0 */ swc1   $f4, 0x58($t0)
.L7F4:
/* 07F4 */ lw     $a0, 0x30($sp)
.L7F8:
/* 07F8 */ sw     $t0, 0x3C($sp)
/* 07FC */ lw     $t6, 0x68($a0)
/* 0800 */ lw     $t7, 0x0($t6)
/* 0804 */ lw     $t9, 0xCC($t7)
/* 0808 */ jalr   $t9
/* 080C */ nop
/* 0810 */ addiu  $at, $zero, 0x2D
/* 0814 */ lw     $gp, 0x28($sp)
/* 0818 */ lw     $a0, 0x40($sp)
/* 081C */ bne    $v0, $at, .L830
/* 0820 */ lw     $t0, 0x3C($sp)
/* 0824 */ addiu  $t8, $zero, 0x1
/* 0828 */ b      .L834
/* 082C */ sb     $t8, 0x8F($t0)
.L830:
/* 0830 */ sb     $zero, 0x8F($t0)
.L834:
/* 0834 */ lb     $t2, 0x8F($t0)
/* 0838 */ beql   $t2, $zero, .L9A0
/* 083C */ lh     $t3, 0x74($t0)
/* 0840 */ lh     $t4, 0x72($t0)
/* 0844 */ lw     $t6, GOT_data($gp)
/* 0848 */ lh     $t3, 0x74($t0)
/* 084C */ sll    $t5, $t4, 1
/* 0850 */ addiu  $t6, $t6, %lo(data_70)
/* 0854 */ addu   $t7, $t5, $t6
/* 0858 */ lh     $t9, 0x0($t7)
/* 085C */ or     $a1, $a0, $zero
/* 0860 */ addiu  $a2, $zero, 0x2
/* 0864 */ beq    $t3, $t9, .L8E4
/* 0868 */ or     $a3, $zero, $zero
/* 086C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0870 */ sw     $zero, 0x10($sp)
/* 0874 */ sw     $zero, 0x14($sp)
/* 0878 */ jalr   $t9
/* 087C */ sw     $t0, 0x3C($sp)
/* 0880 */ lw     $gp, 0x28($sp)
/* 0884 */ lw     $t0, 0x3C($sp)
/* 0888 */ lw     $a0, 0x40($sp)
/* 088C */ lw     $t4, GOT_data($gp)
/* 0890 */ lh     $t8, 0x72($t0)
/* 0894 */ lw     $t9, GOT_envLightFxStart($gp)
/* 0898 */ addiu  $t4, $t4, %lo(data_70)
/* 089C */ sll    $t2, $t8, 1
/* 08A0 */ addu   $t5, $t2, $t4
/* 08A4 */ lhu    $a2, 0x0($t5)
/* 08A8 */ sw     $zero, 0x14($sp)
/* 08AC */ sw     $zero, 0x10($sp)
/* 08B0 */ or     $a3, $zero, $zero
/* 08B4 */ jalr   $t9
/* 08B8 */ or     $a1, $a0, $zero
/* 08BC */ lw     $gp, 0x28($sp)
/* 08C0 */ lw     $t0, 0x3C($sp)
/* 08C4 */ lw     $a0, 0x40($sp)
/* 08C8 */ lw     $t3, GOT_data($gp)
/* 08CC */ lh     $t6, 0x72($t0)
/* 08D0 */ addiu  $t3, $t3, %lo(data_70)
/* 08D4 */ sll    $t7, $t6, 1
/* 08D8 */ addu   $t9, $t7, $t3
/* 08DC */ lh     $t8, 0x0($t9)
/* 08E0 */ sh     $t8, 0x74($t0)
.L8E4:
/* 08E4 */ lw     $t4, GOT_D_8008C950($gp)
/* 08E8 */ lb     $t2, 0x8E($t0)
/* 08EC */ lbu    $t4, 0x0($t4)
/* 08F0 */ subu   $t5, $t2, $t4
/* 08F4 */ sb     $t5, 0x8E($t0)
/* 08F8 */ lb     $t6, 0x8E($t0)
/* 08FC */ bgtzl  $t6, .L9D4
/* 0900 */ lw     $ra, 0x2C($sp)
/* 0904 */ lh     $t7, 0x46($a0)
/* 0908 */ addiu  $at, $zero, 0x69
/* 090C */ addiu  $t3, $zero, -0x1
/* 0910 */ bne    $t7, $at, .L958
/* 0914 */ addiu  $t4, $zero, -0x1
/* 0918 */ lw     $t8, GOT_data($gp)
/* 091C */ lh     $a1, 0x72($t0)
/* 0920 */ addiu  $t9, $zero, 0x1
/* 0924 */ lw     $t8, %lo(data_7C)($t8)
/* 0928 */ sw     $t9, 0x14($sp)
/* 092C */ sw     $t0, 0x3C($sp)
/* 0930 */ sw     $t3, 0x10($sp)
/* 0934 */ lw     $t2, 0x0($t8)
/* 0938 */ or     $a2, $zero, $zero
/* 093C */ addiu  $a3, $zero, 0x2004
/* 0940 */ lw     $t9, 0x4($t2)
/* 0944 */ jalr   $t9
/* 0948 */ nop
/* 094C */ lw     $gp, 0x28($sp)
/* 0950 */ b      .L990
/* 0954 */ lw     $t0, 0x3C($sp)
.L958:
/* 0958 */ lw     $t5, GOT_data($gp)
/* 095C */ lh     $a1, 0x72($t0)
/* 0960 */ sw     $t0, 0x3C($sp)
/* 0964 */ lw     $t5, %lo(data_7C)($t5)
/* 0968 */ sw     $zero, 0x14($sp)
/* 096C */ sw     $t4, 0x10($sp)
/* 0970 */ lw     $t6, 0x0($t5)
/* 0974 */ or     $a2, $zero, $zero
/* 0978 */ addiu  $a3, $zero, 0x2004
/* 097C */ lw     $t9, 0x4($t6)
/* 0980 */ jalr   $t9
/* 0984 */ nop
/* 0988 */ lw     $gp, 0x28($sp)
/* 098C */ lw     $t0, 0x3C($sp)
.L990:
/* 0990 */ addiu  $t7, $zero, 0x12
/* 0994 */ b      .L9D0
/* 0998 */ sb     $t7, 0x8E($t0)
/* 099C */ lh     $t3, 0x74($t0)
.L9A0:
/* 09A0 */ or     $a1, $a0, $zero
/* 09A4 */ addiu  $a2, $zero, 0x2
/* 09A8 */ beqz   $t3, .L9D0
/* 09AC */ or     $a3, $zero, $zero
/* 09B0 */ lw     $t9, GOT_envLightFxStart($gp)
/* 09B4 */ sw     $zero, 0x10($sp)
/* 09B8 */ sw     $zero, 0x14($sp)
/* 09BC */ jalr   $t9
/* 09C0 */ sw     $t0, 0x3C($sp)
/* 09C4 */ lw     $t0, 0x3C($sp)
/* 09C8 */ lw     $gp, 0x28($sp)
/* 09CC */ sh     $zero, 0x74($t0)
.L9D0:
/* 09D0 */ lw     $ra, 0x2C($sp)
.L9D4:
/* 09D4 */ addiu  $sp, $sp, 0x40
/* 09D8 */ jr     $ra
/* 09DC */ nop

# export 2
glabel sword_update
/* 09E0 */ sw     $a0, 0x0($sp)
/* 09E4 */ jr     $ra
/* 09E8 */ nop

# export 3
glabel sword_print
/* 09EC */ sw     $a0, 0x0($sp)
/* 09F0 */ sw     $a1, 0x4($sp)
/* 09F4 */ sw     $a2, 0x8($sp)
/* 09F8 */ sw     $a3, 0xC($sp)
/* 09FC */ jr     $ra
/* 0A00 */ nop

# export 4
glabel sword_free
/* 0A04 */ lui    $gp, 0x0
/* 0A08 */ ori    $gp, $gp, 0x0
/* 0A0C */ nop
/* 0A10 */ addiu  $sp, $sp, -0x30
/* 0A14 */ sw     $ra, 0x24($sp)
/* 0A18 */ sw     $gp, 0x20($sp)
/* 0A1C */ sw     $a0, 0x30($sp)
/* 0A20 */ sw     $a1, 0x34($sp)
/* 0A24 */ lw     $t6, 0x30($sp)
/* 0A28 */ lw     $v0, 0xB8($t6)
/* 0A2C */ lw     $a1, 0x8($v0)
/* 0A30 */ beql   $a1, $zero, .LA58
/* 0A34 */ lw     $a0, 0x6C($v0)
/* 0A38 */ lw     $t9, GOT_mmFree($gp)
/* 0A3C */ or     $a0, $a1, $zero
/* 0A40 */ sw     $v0, 0x2C($sp)
/* 0A44 */ jalr   $t9
/* 0A48 */ nop
/* 0A4C */ lw     $gp, 0x20($sp)
/* 0A50 */ lw     $v0, 0x2C($sp)
/* 0A54 */ lw     $a0, 0x6C($v0)
.LA58:
/* 0A58 */ beql   $a0, $zero, .LA8C
/* 0A5C */ lh     $t0, 0x74($v0)
/* 0A60 */ lw     $t7, GOT_gDLL_amsfx($gp)
/* 0A64 */ sw     $v0, 0x2C($sp)
/* 0A68 */ lw     $t7, 0x0($t7)
/* 0A6C */ lw     $t8, 0x0($t7)
/* 0A70 */ lw     $t9, 0x1C($t8)  # gDLL_amsfx[6]
/* 0A74 */ jalr   $t9
/* 0A78 */ nop
/* 0A7C */ lw     $v0, 0x2C($sp)
/* 0A80 */ lw     $gp, 0x20($sp)
/* 0A84 */ sw     $zero, 0x6C($v0)
/* 0A88 */ lh     $t0, 0x74($v0)
.LA8C:
/* 0A8C */ lw     $a1, 0x30($sp)
/* 0A90 */ addiu  $a2, $zero, 0x1
/* 0A94 */ beqz   $t0, .LAB4
/* 0A98 */ or     $a0, $a1, $zero
/* 0A9C */ lw     $t9, GOT_envLightFxStart($gp)
/* 0AA0 */ or     $a3, $zero, $zero
/* 0AA4 */ sw     $zero, 0x10($sp)
/* 0AA8 */ jalr   $t9
/* 0AAC */ sw     $zero, 0x14($sp)
/* 0AB0 */ lw     $gp, 0x20($sp)
.LAB4:
/* 0AB4 */ lw     $t2, GOT_gDLL_expgfx($gp)
/* 0AB8 */ lw     $a0, 0x30($sp)
/* 0ABC */ lw     $t2, 0x0($t2)
/* 0AC0 */ lw     $t3, 0x0($t2)
/* 0AC4 */ lw     $t9, 0x18($t3)  # gDLL_expgfx[5]
/* 0AC8 */ jalr   $t9
/* 0ACC */ nop
/* 0AD0 */ lw     $gp, 0x20($sp)
/* 0AD4 */ lw     $ra, 0x24($sp)
/* 0AD8 */ addiu  $sp, $sp, 0x30
/* 0ADC */ jr     $ra
/* 0AE0 */ nop

# export 5
glabel sword_getModelFlags
/* 0AE4 */ sw     $a0, 0x0($sp)
/* 0AE8 */ addiu  $v0, $zero, 0x9
/* 0AEC */ jr     $ra
/* 0AF0 */ nop

# export 6
glabel sword_getStateSize
/* 0AF4 */ sw     $a0, 0x0($sp)
/* 0AF8 */ sw     $a1, 0x4($sp)
/* 0AFC */ addiu  $v0, $zero, 0x94
/* 0B00 */ jr     $ra
/* 0B04 */ nop

# staff only: sets the speed of its animation (above 0 extends it, below 0 folds it)
# export 7
glabel sword_setStaffAnimSpeed
/* 0B08 */ mtc1   $a1, $f12
/* 0B0C */ nop
/* 0B10 */ lh     $t6, 0x46($a0)
/* 0B14 */ addiu  $at, $zero, 0x69
/* 0B18 */ lw     $v0, 0xB8($a0)
/* 0B1C */ bne    $t6, $at, .LB28
/* 0B20 */ nop
/* 0B24 */ swc1   $f12, 0x14($v0)
.LB28:
/* 0B28 */ jr     $ra
/* 0B2C */ nop

# staff only: animation speed -0.15
# export 8
glabel sword_foldStaff
/* 0B30 */ lui    $gp, 0x0
/* 0B34 */ ori    $gp, $gp, 0x0
/* 0B38 */ nop
/* 0B3C */ lh     $t6, 0x46($a0)
/* 0B40 */ addiu  $at, $zero, 0x69
/* 0B44 */ lw     $v0, 0xB8($a0)
/* 0B48 */ bne    $t6, $at, .LB5C
/* 0B4C */ nop
/* 0B50 */ lw     $at, GOT_ro($gp)
/* 0B54 */ lwc1   $f4, %lo(ro_0)($at)
/* 0B58 */ swc1   $f4, 0x14($v0)
.LB5C:
/* 0B5C */ jr     $ra
/* 0B60 */ nop

# adds to the trail of the blade while the trail is switched on
# export 9
glabel sword_updateTrail
/* 0B64 */ lui    $gp, 0x0
/* 0B68 */ ori    $gp, $gp, 0x0
/* 0B6C */ nop
/* 0B70 */ addiu  $sp, $sp, -0x28
/* 0B74 */ sw     $ra, 0x1C($sp)
/* 0B78 */ sw     $gp, 0x18($sp)
/* 0B7C */ or     $a3, $a1, $zero
/* 0B80 */ lw     $t6, 0xB8($a0)
/* 0B84 */ sw     $t6, 0x24($sp)
/* 0B88 */ lbu    $t8, 0x84($t6)
/* 0B8C */ andi   $t9, $t8, 0x1
/* 0B90 */ beql   $t9, $zero, .LBB4
/* 0B94 */ lw     $ra, 0x1C($sp)
/* 0B98 */ lw     $t9, GOT_text($gp)
/* 0B9C */ or     $a1, $t6, $zero
/* 0BA0 */ addiu  $t9, $t9, %lo(sword_addTrailPoints)
/* 0BA4 */ jalr   $t9
/* 0BA8 */ nop
/* 0BAC */ lw     $gp, 0x18($sp)
/* 0BB0 */ lw     $ra, 0x1C($sp)
.LBB4:
/* 0BB4 */ addiu  $sp, $sp, 0x28
/* 0BB8 */ jr     $ra
/* 0BBC */ nop

# draws the trail; after a contact shows sparks and plays a sound by the surface type
# export 10
glabel sword_draw
/* 0BC0 */ lui    $gp, 0x0
/* 0BC4 */ ori    $gp, $gp, 0x0
/* 0BC8 */ nop
/* 0BCC */ addiu  $sp, $sp, -0x98
/* 0BD0 */ sw     $s0, 0x24($sp)
/* 0BD4 */ or     $s0, $a0, $zero
/* 0BD8 */ sw     $ra, 0x2C($sp)
/* 0BDC */ sw     $gp, 0x28($sp)
/* 0BE0 */ sw     $a1, 0x9C($sp)
/* 0BE4 */ sw     $a2, 0xA0($sp)
/* 0BE8 */ sw     $a3, 0xA4($sp)
/* 0BEC */ lw     $t8, GOT_data($gp)
/* 0BF0 */ lw     $t6, 0xB8($s0)
/* 0BF4 */ lw     $v1, 0x54($s0)
/* 0BF8 */ addiu  $t8, $t8, %lo(data_80)
/* 0BFC */ addiu  $t1, $t8, 0x3C
/* 0C00 */ addiu  $t7, $sp, 0x50
/* 0C04 */ sw     $t6, 0x90($sp)
.LC08:
/* 0C08 */ lw     $at, 0x0($t8)
/* 0C0C */ addiu  $t8, $t8, 0xC
/* 0C10 */ addiu  $t7, $t7, 0xC
/* 0C14 */ sw     $at, -0xC($t7)
/* 0C18 */ lw     $at, -0x8($t8)
/* 0C1C */ sw     $at, -0x8($t7)
/* 0C20 */ lw     $at, -0x4($t8)
/* 0C24 */ bne    $t8, $t1, .LC08
/* 0C28 */ sw     $at, -0x4($t7)
/* 0C2C */ lw     $at, 0x0($t8)
/* 0C30 */ or     $a0, $s0, $zero
/* 0C34 */ sw     $at, 0x0($t7)
/* 0C38 */ lh     $v0, 0x46($s0)
/* 0C3C */ addiu  $at, $zero, 0x23
/* 0C40 */ lw     $a2, 0x9C($sp)
/* 0C44 */ beq    $v0, $at, .LC58
/* 0C48 */ lw     $a1, 0x90($sp)
/* 0C4C */ addiu  $at, $zero, 0x69
/* 0C50 */ bnel   $v0, $at, .LD88
/* 0C54 */ lw     $ra, 0x2C($sp)
.LC58:
/* 0C58 */ lw     $t9, GOT_text($gp)
/* 0C5C */ lw     $t2, 0xA4($sp)
/* 0C60 */ lw     $t3, 0xA8($sp)
/* 0C64 */ addiu  $t9, $t9, %lo(sword_drawTrail)
/* 0C68 */ lw     $a3, 0xA0($sp)
/* 0C6C */ sw     $v1, 0x94($sp)
/* 0C70 */ sw     $t2, 0x10($sp)
/* 0C74 */ jalr   $t9
/* 0C78 */ sw     $t3, 0x14($sp)
/* 0C7C */ lw     $v1, 0x94($sp)
/* 0C80 */ lw     $gp, 0x28($sp)
/* 0C84 */ addiu  $t5, $zero, -0x1
/* 0C88 */ lb     $t4, 0x9D($v1)
/* 0C8C */ beql   $t4, $zero, .LD88
/* 0C90 */ lw     $ra, 0x2C($sp)
/* 0C94 */ lb     $v0, 0x9C($v1)
/* 0C98 */ bgez   $v0, .LCA8
/* 0C9C */ slti   $at, $v0, 0x22
/* 0CA0 */ b      .LCB4
/* 0CA4 */ or     $v0, $zero, $zero
.LCA8:
/* 0CA8 */ bnel   $at, $zero, .LCB8
/* 0CAC */ lui    $at, 0x3F80
/* 0CB0 */ addiu  $v0, $zero, 0x21
.LCB4:
/* 0CB4 */ lui    $at, 0x3F80
.LCB8:
/* 0CB8 */ mtc1   $at, $f4
/* 0CBC */ sh     $zero, 0x38($sp)
/* 0CC0 */ sh     $zero, 0x36($sp)
/* 0CC4 */ sh     $zero, 0x34($sp)
/* 0CC8 */ swc1   $f4, 0x3C($sp)
/* 0CCC */ lwc1   $f6, 0x34($v1)
/* 0CD0 */ lw     $t6, GOT_data($gp)
/* 0CD4 */ lw     $t3, GOT_data($gp)
/* 0CD8 */ swc1   $f6, 0x40($sp)
/* 0CDC */ lwc1   $f8, 0x38($v1)
/* 0CE0 */ addiu  $t6, $t6, %lo(data_4C)
/* 0CE4 */ addu   $t0, $v0, $t6
/* 0CE8 */ swc1   $f8, 0x44($sp)
/* 0CEC */ lwc1   $f10, 0x3C($v1)
/* 0CF0 */ sw     $t5, 0x10($sp)
/* 0CF4 */ lw     $t3, %lo(data_78)($t3)
/* 0CF8 */ swc1   $f10, 0x48($sp)
/* 0CFC */ lbu    $t1, 0x0($t0)
/* 0D00 */ addiu  $t7, $sp, 0x50
/* 0D04 */ sw     $v0, 0x4C($sp)
/* 0D08 */ sll    $t8, $t1, 4
/* 0D0C */ addu   $t2, $t8, $t7
/* 0D10 */ sw     $t2, 0x14($sp)
/* 0D14 */ lw     $t4, 0x0($t3)
/* 0D18 */ or     $a0, $zero, $zero
/* 0D1C */ addiu  $a1, $zero, 0x1
/* 0D20 */ lw     $t9, 0x4($t4)
/* 0D24 */ addiu  $a2, $sp, 0x34
/* 0D28 */ addiu  $a3, $zero, 0x401
/* 0D2C */ jalr   $t9
/* 0D30 */ nop
/* 0D34 */ lw     $gp, 0x28($sp)
/* 0D38 */ lw     $v0, 0x4C($sp)
/* 0D3C */ or     $a0, $s0, $zero
/* 0D40 */ lw     $t6, GOT_data($gp)
/* 0D44 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0D48 */ sll    $t5, $v0, 1
/* 0D4C */ addiu  $t6, $t6, %lo(data_8)
/* 0D50 */ addu   $t0, $t5, $t6
/* 0D54 */ lhu    $a1, 0x0($t0)
/* 0D58 */ lw     $t1, 0x0($t1)
/* 0D5C */ sw     $zero, 0x18($sp)
/* 0D60 */ sw     $zero, 0x14($sp)
/* 0D64 */ sw     $zero, 0x10($sp)
/* 0D68 */ lw     $t8, 0x0($t1)
/* 0D6C */ addiu  $a2, $zero, 0x7F
/* 0D70 */ or     $a3, $zero, $zero
/* 0D74 */ lw     $t9, 0xC($t8)  # gDLL_amsfx[2]
/* 0D78 */ jalr   $t9
/* 0D7C */ nop
/* 0D80 */ lw     $gp, 0x28($sp)
/* 0D84 */ lw     $ra, 0x2C($sp)
.LD88:
/* 0D88 */ lw     $s0, 0x24($sp)
/* 0D8C */ addiu  $sp, $sp, 0x98
/* 0D90 */ jr     $ra
/* 0D94 */ nop

# flips the bit that switches the trail on
# export 11
glabel sword_toggleTrail
/* 0D98 */ lw     $v0, 0xB8($a0)
/* 0D9C */ lbu    $t6, 0x84($v0)
/* 0DA0 */ xori   $t7, $t6, 0x1
/* 0DA4 */ sb     $t7, 0x84($v0)
/* 0DA8 */ jr     $ra
/* 0DAC */ nop

# switches the trail on or off
# export 12
glabel sword_setTrailOn
/* 0DB0 */ beqz   $a1, .LDC8
/* 0DB4 */ lw     $v0, 0xB8($a0)
/* 0DB8 */ lbu    $t6, 0x84($v0)
/* 0DBC */ ori    $t7, $t6, 0x1
/* 0DC0 */ jr     $ra
/* 0DC4 */ sb     $t7, 0x84($v0)
.LDC8:
/* 0DC8 */ lbu    $t8, 0x84($v0)
/* 0DCC */ addiu  $at, $zero, -0x2
/* 0DD0 */ and    $t9, $t8, $at
/* 0DD4 */ sb     $t9, 0x84($v0)
/* 0DD8 */ jr     $ra
/* 0DDC */ nop

# stores a value of the attack table that the sword itself never reads
# export 13
glabel sword_setField8C
/* 0DE0 */ lw     $v0, 0xB8($a0)
/* 0DE4 */ sh     $a1, 0x8C($v0)
/* 0DE8 */ jr     $ra
/* 0DEC */ nop

# charge of the spell shot; at most 255
# export 14
glabel sword_setCharge
/* 0DF0 */ slti   $at, $a1, 0x100
/* 0DF4 */ bnez   $at, .LE00
/* 0DF8 */ lw     $v0, 0xB8($a0)
/* 0DFC */ addiu  $a1, $zero, 0xFF
.LE00:
/* 0E00 */ sh     $a1, 0x72($v0)
/* 0E04 */ jr     $ra
/* 0E08 */ nop

# part of the swing (from, to) in which the trail is visible
# export 18
glabel sword_setTrailRange
/* 0E0C */ mtc1   $a1, $f12
/* 0E10 */ mtc1   $a2, $f14
/* 0E14 */ nop
/* 0E18 */ lw     $v0, 0xB8($a0)
/* 0E1C */ swc1   $f12, 0x5C($v0)
/* 0E20 */ swc1   $f14, 0x60($v0)
/* 0E24 */ jr     $ra
/* 0E28 */ nop

# adds to the charge, kept within 0 to 255
# export 15
glabel sword_addCharge
/* 0E2C */ lw     $v0, 0xB8($a0)
/* 0E30 */ lh     $t6, 0x72($v0)
/* 0E34 */ addu   $t7, $t6, $a1
/* 0E38 */ sh     $t7, 0x72($v0)
/* 0E3C */ lh     $v1, 0x72($v0)
/* 0E40 */ bgez   $v1, .LE50
/* 0E44 */ slti   $at, $v1, 0x100
/* 0E48 */ jr     $ra
/* 0E4C */ sh     $zero, 0x72($v0)
.LE50:
/* 0E50 */ bnez   $at, .LE5C
/* 0E54 */ addiu  $t8, $zero, 0xFF
/* 0E58 */ sh     $t8, 0x72($v0)
.LE5C:
/* 0E5C */ jr     $ra
/* 0E60 */ nop

# returns the charge
# export 16
glabel sword_getCharge
/* 0E64 */ lw     $v1, 0xB8($a0)
/* 0E68 */ lh     $v0, 0x72($v1)
/* 0E6C */ jr     $ra
/* 0E70 */ nop

# 1 while the player has item 0x2D selected; picks trail texture and hit colour
# export 19
glabel sword_getTrailType
/* 0E74 */ lw     $v1, 0xB8($a0)
/* 0E78 */ lb     $v0, 0x8F($v1)
/* 0E7C */ jr     $ra
/* 0E80 */ nop

# copies two points of the state; nothing in the DLL fills them
# export 17
glabel sword_getEndPoints
/* 0E84 */ lw     $v0, 0xB8($a0)
/* 0E88 */ lwc1   $f4, 0x18($v0)
/* 0E8C */ swc1   $f4, 0x0($a1)
/* 0E90 */ lwc1   $f6, 0x20($v0)
/* 0E94 */ swc1   $f6, 0x4($a1)
/* 0E98 */ lwc1   $f8, 0x28($v0)
/* 0E9C */ swc1   $f8, 0x8($a1)
/* 0EA0 */ lwc1   $f10, 0x30($v0)
/* 0EA4 */ swc1   $f10, 0x0($a2)
/* 0EA8 */ lwc1   $f16, 0x38($v0)
/* 0EAC */ swc1   $f16, 0x4($a2)
/* 0EB0 */ lwc1   $f18, 0x40($v0)
/* 0EB4 */ swc1   $f18, 0x8($a2)
/* 0EB8 */ jr     $ra
/* 0EBC */ nop

# blade ends from the curve of the animation, with extra points in between for fast swings
glabel sword_addTrailPoints
/* 0EC0 */ lui    $gp, 0x0
/* 0EC4 */ ori    $gp, $gp, 0x0
/* 0EC8 */ nop
/* 0ECC */ addiu  $sp, $sp, -0x180
/* 0ED0 */ sw     $s3, 0x48($sp)
/* 0ED4 */ sw     $s1, 0x40($sp)
/* 0ED8 */ or     $s1, $a1, $zero
/* 0EDC */ or     $s3, $a3, $zero
/* 0EE0 */ sw     $ra, 0x64($sp)
/* 0EE4 */ sw     $fp, 0x60($sp)
/* 0EE8 */ sw     $gp, 0x5C($sp)
/* 0EEC */ sw     $s7, 0x58($sp)
/* 0EF0 */ sw     $s6, 0x54($sp)
/* 0EF4 */ sw     $s5, 0x50($sp)
/* 0EF8 */ sw     $s4, 0x4C($sp)
/* 0EFC */ sw     $s2, 0x44($sp)
/* 0F00 */ sw     $s0, 0x3C($sp)
/* 0F04 */ sdc1   $f28, 0x30($sp)
/* 0F08 */ sdc1   $f26, 0x28($sp)
/* 0F0C */ sdc1   $f24, 0x20($sp)
/* 0F10 */ sdc1   $f22, 0x18($sp)
/* 0F14 */ sdc1   $f20, 0x10($sp)
/* 0F18 */ sw     $a0, 0x180($sp)
/* 0F1C */ sw     $a2, 0x188($sp)
/* 0F20 */ lw     $v1, 0x30($s3)
/* 0F24 */ lh     $v0, 0x0($s3)
/* 0F28 */ beql   $v1, $zero, .LF3C
/* 0F2C */ negu   $s0, $v0
/* 0F30 */ lh     $t6, 0x0($v1)
/* 0F34 */ addu   $v0, $v0, $t6
/* 0F38 */ negu   $s0, $v0
.LF3C:
/* 0F3C */ sll    $t7, $s0, 16
/* 0F40 */ sra    $s0, $t7, 16
/* 0F44 */ sll    $a0, $s0, 16
/* 0F48 */ sra    $t9, $a0, 16
/* 0F4C */ or     $a0, $t9, $zero
/* 0F50 */ lw     $t9, GOT_mathSinF($gp)
/* 0F54 */ jalr   $t9
/* 0F58 */ nop
/* 0F5C */ lw     $gp, 0x5C($sp)
/* 0F60 */ sll    $a0, $s0, 16
/* 0F64 */ sra    $t4, $a0, 16
/* 0F68 */ lw     $t9, GOT_mathCosF($gp)
/* 0F6C */ mov.s  $f24, $f0
/* 0F70 */ or     $a0, $t4, $zero
/* 0F74 */ jalr   $t9
/* 0F78 */ nop
/* 0F7C */ lw     $a0, 0x5C($s3)
/* 0F80 */ lw     $gp, 0x5C($sp)
/* 0F84 */ mov.s  $f22, $f0
/* 0F88 */ beql   $a0, $zero, .L1F0C
/* 0F8C */ lw     $t5, 0x188($sp)
/* 0F90 */ lw     $t5, 0x0($a0)
/* 0F94 */ blezl  $t5, .L1F0C
/* 0F98 */ lw     $t5, 0x188($sp)
/* 0F9C */ lh     $t6, 0x44($s3)
/* 0FA0 */ addiu  $at, $zero, 0x1
/* 0FA4 */ bne    $t6, $at, .LFB8
/* 0FA8 */ lui    $at, 0x4040
/* 0FAC */ mtc1   $at, $f26
/* 0FB0 */ b      .LFC8
/* 0FB4 */ lh     $t7, 0xA0($s3)
.LFB8:
/* 0FB8 */ lui    $at, 0x4100
/* 0FBC */ mtc1   $at, $f26
/* 0FC0 */ nop
/* 0FC4 */ lh     $t7, 0xA0($s3)
.LFC8:
/* 0FC8 */ lh     $t8, 0x70($s1)
/* 0FCC */ beql   $t7, $t8, .L100C
/* 0FD0 */ lb     $t5, 0xAD($s3)
/* 0FD4 */ lw     $a2, 0x188($sp)
/* 0FD8 */ lui    $at, 0xBF80
/* 0FDC */ mtc1   $at, $f10
/* 0FE0 */ lwc1   $f4, 0xC($a2)
/* 0FE4 */ swc1   $f4, 0x48($s1)
/* 0FE8 */ lwc1   $f6, 0x10($a2)
/* 0FEC */ swc1   $f6, 0x4C($s1)
/* 0FF0 */ lwc1   $f8, 0x14($a2)
/* 0FF4 */ swc1   $f10, 0x58($s1)
/* 0FF8 */ swc1   $f8, 0x50($s1)
/* 0FFC */ lh     $t9, 0xA0($s3)
/* 1000 */ sh     $t9, 0x70($s1)
/* 1004 */ lw     $a0, 0x5C($s3)
/* 1008 */ lb     $t5, 0xAD($s3)
.L100C:
/* 100C */ lw     $t4, 0x7C($s3)
/* 1010 */ lwc1   $f20, 0x58($s1)
/* 1014 */ sll    $t6, $t5, 2
/* 1018 */ addu   $t7, $t4, $t6
/* 101C */ lw     $v1, 0x0($t7)
/* 1020 */ lw     $a2, 0x188($sp)
/* 1024 */ lw     $s7, 0x4($a0)
/* 1028 */ lw     $a1, 0x28($v1)
/* 102C */ lwc1   $f4, 0x14($a1)
/* 1030 */ lwc1   $f0, 0x4($a1)
/* 1034 */ trunc.w.s $f6, $f4
/* 1038 */ c.lt.s $f0, $f20
/* 103C */ mfc1   $s6, $f6
/* 1040 */ nop
/* 1044 */ mtc1   $s6, $f4
/* 1048 */ bc1f   .L1060
/* 104C */ cvt.s.w $f6, $f4
/* 1050 */ mtc1   $s6, $f8
/* 1054 */ nop
/* 1058 */ cvt.s.w $f10, $f8
/* 105C */ add.s  $f0, $f0, $f10
.L1060:
/* 1060 */ swc1   $f6, 0x9C($sp)
/* 1064 */ lwc1   $f8, 0x9C($sp)
/* 1068 */ div.s  $f10, $f20, $f8
/* 106C */ swc1   $f10, 0xA4($sp)
/* 1070 */ lh     $t9, 0x88($s1)
/* 1074 */ slti   $at, $t9, 0x3
/* 1078 */ bnel   $at, $zero, .L10E0
/* 107C */ mtc1   $zero, $f16
/* 1080 */ lh     $fp, 0x78($s1)
/* 1084 */ addiu  $fp, $fp, -0x2
/* 1088 */ bgezl  $fp, .L109C
/* 108C */ lw     $t5, 0x10($s1)
/* 1090 */ lh     $fp, 0x80($s1)
/* 1094 */ addiu  $fp, $fp, -0x2
/* 1098 */ lw     $t5, 0x10($s1)
.L109C:
/* 109C */ sll    $t4, $fp, 3
/* 10A0 */ addu   $t4, $t4, $fp
/* 10A4 */ sll    $t4, $t4, 2
/* 10A8 */ addu   $v0, $t5, $t4
/* 10AC */ lh     $t6, 0x1C($v0)
/* 10B0 */ mtc1   $zero, $f16
/* 10B4 */ mtc1   $t6, $f4
/* 10B8 */ nop
/* 10BC */ cvt.s.w $f6, $f4
/* 10C0 */ swc1   $f6, 0xB0($sp)
/* 10C4 */ lh     $t7, 0x40($v0)
/* 10C8 */ mtc1   $t7, $f8
/* 10CC */ nop
/* 10D0 */ cvt.s.w $f10, $f8
/* 10D4 */ b      .L10EC
/* 10D8 */ swc1   $f10, 0xAC($sp)
/* 10DC */ mtc1   $zero, $f16
.L10E0:
/* 10E0 */ nop
/* 10E4 */ swc1   $f16, 0xB0($sp)
/* 10E8 */ swc1   $f16, 0xAC($sp)
.L10EC:
/* 10EC */ c.le.s $f16, $f20
/* 10F0 */ sw     $a1, 0xE8($sp)
/* 10F4 */ swc1   $f0, 0xE0($sp)
/* 10F8 */ bc1fl  .L18A0
/* 10FC */ lwc1   $f0, 0xE0($sp)
/* 1100 */ lwc1   $f4, 0xC($a2)
/* 1104 */ lwc1   $f6, 0x48($s1)
/* 1108 */ lwc1   $f8, 0x10($a2)
/* 110C */ lwc1   $f10, 0x4C($s1)
/* 1110 */ sub.s  $f0, $f4, $f6
/* 1114 */ lwc1   $f6, 0x50($s1)
/* 1118 */ lwc1   $f4, 0x14($a2)
/* 111C */ sub.s  $f14, $f8, $f10
/* 1120 */ mul.s  $f8, $f0, $f0
/* 1124 */ lw     $t9, GOT_sqrtf($gp)
/* 1128 */ sub.s  $f2, $f4, $f6
/* 112C */ mul.s  $f10, $f14, $f14
/* 1130 */ sw     $a1, 0xE8($sp)
/* 1134 */ mul.s  $f6, $f2, $f2
/* 1138 */ add.s  $f4, $f8, $f10
/* 113C */ jalr   $t9
/* 1140 */ add.s  $f12, $f4, $f6
/* 1144 */ c.lt.s $f26, $f0
/* 1148 */ mtc1   $zero, $f16
/* 114C */ lw     $gp, 0x5C($sp)
/* 1150 */ lwc1   $f6, 0xE0($sp)
/* 1154 */ bc1fl  .L18A0
/* 1158 */ lwc1   $f0, 0xE0($sp)
/* 115C */ div.s  $f8, $f0, $f26
/* 1160 */ trunc.w.s $f10, $f8
/* 1164 */ sub.s  $f8, $f6, $f20
/* 1168 */ mfc1   $fp, $f10
/* 116C */ nop
/* 1170 */ slti   $at, $fp, 0x10
/* 1174 */ bnel   $at, $zero, .L1184
/* 1178 */ addiu  $t9, $fp, 0x1
/* 117C */ addiu  $fp, $zero, 0xF
/* 1180 */ addiu  $t9, $fp, 0x1
.L1184:
/* 1184 */ mtc1   $t9, $f4
/* 1188 */ lui    $at, 0x3F80
/* 118C */ addiu  $t4, $zero, 0x1
/* 1190 */ cvt.s.w $f0, $f4
/* 1194 */ mtc1   $at, $f4
/* 1198 */ mov.s  $f26, $f16
/* 119C */ sw     $t4, 0x154($sp)
/* 11A0 */ div.s  $f10, $f8, $f0
/* 11A4 */ div.s  $f8, $f4, $f0
/* 11A8 */ swc1   $f10, 0xD0($sp)
/* 11AC */ trunc.w.s $f10, $f20
/* 11B0 */ mfc1   $s4, $f10
/* 11B4 */ lwc1   $f10, 0x9C($sp)
/* 11B8 */ mtc1   $s4, $f4
/* 11BC */ swc1   $f8, 0xCC($sp)
/* 11C0 */ cvt.s.w $f8, $f4
/* 11C4 */ beqz   $fp, .L189C
/* 11C8 */ sub.s  $f28, $f20, $f8
/* 11CC */ div.s  $f4, $f6, $f10
/* 11D0 */ lui    $at, 0x437F
/* 11D4 */ mtc1   $at, $f20
/* 11D8 */ addiu  $s5, $zero, 0xC
/* 11DC */ addiu  $s2, $sp, 0x100
/* 11E0 */ swc1   $f4, 0x70($sp)
/* 11E4 */ lwc1   $f8, 0xD0($sp)
.L11E8:
/* 11E8 */ lui    $at, 0x3F80
/* 11EC */ mtc1   $at, $f6
/* 11F0 */ add.s  $f28, $f28, $f8
/* 11F4 */ lui    $at, 0x3F80
/* 11F8 */ addiu  $t6, $zero, 0x1
/* 11FC */ addiu  $a0, $sp, 0x140
/* 1200 */ c.le.s $f6, $f28
/* 1204 */ addiu  $t1, $sp, 0x168
/* 1208 */ addiu  $a3, $sp, 0x130
/* 120C */ addiu  $a1, $sp, 0x120
/* 1210 */ bc1f   .L1228
/* 1214 */ addiu  $a2, $sp, 0x110
/* 1218 */ mtc1   $at, $f10
/* 121C */ addiu  $s4, $s4, 0x1
/* 1220 */ sw     $t6, 0x154($sp)
/* 1224 */ sub.s  $f28, $f28, $f10
.L1228:
/* 1228 */ lw     $t7, 0x154($sp)
/* 122C */ lwc1   $f4, 0xCC($sp)
/* 1230 */ addiu  $v0, $s4, -0x1
/* 1234 */ beqz   $t7, .L1520
/* 1238 */ add.s  $f26, $f26, $f4
/* 123C */ addiu  $t8, $s4, 0x1
/* 1240 */ addiu  $t9, $s4, 0x2
/* 1244 */ sw     $s4, 0x16C($sp)
/* 1248 */ sw     $t8, 0x170($sp)
/* 124C */ sw     $t9, 0x174($sp)
/* 1250 */ bgez   $v0, .L1280
/* 1254 */ sw     $zero, 0x154($sp)
/* 1258 */ lw     $v1, 0xE8($sp)
/* 125C */ sw     $v0, 0x168($sp)
/* 1260 */ addiu  $v0, $s6, -0x1
/* 1264 */ lb     $t5, 0x60($v1)
/* 1268 */ bnez   $t5, .L1278
/* 126C */ nop
/* 1270 */ b      .L1294
/* 1274 */ sw     $zero, 0x168($sp)
.L1278:
/* 1278 */ b      .L1294
/* 127C */ sw     $v0, 0x168($sp)
.L1280:
/* 1280 */ slt    $at, $v0, $s6
/* 1284 */ bnez   $at, .L1294
/* 1288 */ sw     $v0, 0x168($sp)
/* 128C */ subu   $v0, $v0, $s6
/* 1290 */ sw     $v0, 0x168($sp)
.L1294:
/* 1294 */ slt    $at, $s4, $s6
/* 1298 */ bnez   $at, .L12A8
/* 129C */ lw     $v1, 0xE8($sp)
/* 12A0 */ subu   $t4, $s4, $s6
/* 12A4 */ sw     $t4, 0x16C($sp)
.L12A8:
/* 12A8 */ lw     $t6, 0x170($sp)
/* 12AC */ addiu  $t0, $sp, 0x100
/* 12B0 */ slt    $at, $t6, $s6
/* 12B4 */ bnel   $at, $zero, .L12DC
/* 12B8 */ lw     $t5, 0x174($sp)
/* 12BC */ lb     $t7, 0x60($v1)
/* 12C0 */ lw     $t8, 0x170($sp)
/* 12C4 */ bnez   $t7, .L12D4
/* 12C8 */ subu   $t9, $t8, $s6
/* 12CC */ b      .L12D8
/* 12D0 */ sw     $s6, 0x170($sp)
.L12D4:
/* 12D4 */ sw     $t9, 0x170($sp)
.L12D8:
/* 12D8 */ lw     $t5, 0x174($sp)
.L12DC:
/* 12DC */ slt    $at, $t5, $s6
/* 12E0 */ bnel   $at, $zero, .L1308
/* 12E4 */ addiu  $v1, $sp, 0xF0
/* 12E8 */ lb     $t4, 0x60($v1)
/* 12EC */ lw     $t6, 0x174($sp)
/* 12F0 */ bnez   $t4, .L1300
/* 12F4 */ subu   $t7, $t6, $s6
/* 12F8 */ b      .L1304
/* 12FC */ sw     $s6, 0x174($sp)
.L1300:
/* 1300 */ sw     $t7, 0x174($sp)
.L1304:
/* 1304 */ addiu  $v1, $sp, 0xF0
.L1308:
/* 1308 */ lw     $t8, 0x0($t1)
/* 130C */ addiu  $v1, $v1, 0x4
/* 1310 */ multu  $t8, $s5
/* 1314 */ mflo   $t9
/* 1318 */ addu   $v0, $s7, $t9
/* 131C */ beq    $v1, $s2, .L1428
/* 1320 */ lh     $t5, 0x0($v0)
.L1324:
/* 1324 */ mtc1   $t5, $f18
/* 1328 */ addiu  $v1, $v1, 0x4
/* 132C */ addiu  $a0, $a0, 0x4
/* 1330 */ cvt.s.w $f18, $f18
/* 1334 */ addiu  $t1, $t1, 0x4
/* 1338 */ addiu  $a3, $a3, 0x4
/* 133C */ addiu  $a1, $a1, 0x4
/* 1340 */ addiu  $a2, $a2, 0x4
/* 1344 */ addiu  $t0, $t0, 0x4
/* 1348 */ div.s  $f18, $f18, $f20
/* 134C */ swc1   $f18, -0x4($a0)
/* 1350 */ lh     $t4, 0x2($v0)
/* 1354 */ lwc1   $f18, -0x4($a0)
/* 1358 */ mtc1   $t4, $f16
/* 135C */ nop
/* 1360 */ cvt.s.w $f16, $f16
/* 1364 */ div.s  $f16, $f16, $f20
/* 1368 */ swc1   $f16, -0x4($a3)
/* 136C */ lh     $t6, 0x4($v0)
/* 1370 */ mtc1   $t6, $f16
/* 1374 */ nop
/* 1378 */ cvt.s.w $f16, $f16
/* 137C */ div.s  $f16, $f16, $f20
/* 1380 */ swc1   $f16, -0x4($a1)
/* 1384 */ lh     $t7, 0x6($v0)
/* 1388 */ lwc1   $f16, -0x4($a1)
/* 138C */ mtc1   $t7, $f14
/* 1390 */ nop
/* 1394 */ cvt.s.w $f14, $f14
/* 1398 */ div.s  $f14, $f14, $f20
/* 139C */ mul.s  $f12, $f16, $f24
/* 13A0 */ swc1   $f14, -0x4($a2)
/* 13A4 */ lh     $t8, 0x8($v0)
/* 13A8 */ lwc1   $f14, -0x4($a2)
/* 13AC */ mtc1   $t8, $f10
/* 13B0 */ lw     $t8, 0x0($t1)
/* 13B4 */ cvt.s.w $f10, $f10
/* 13B8 */ multu  $t8, $s5
/* 13BC */ div.s  $f10, $f10, $f20
/* 13C0 */ mul.s  $f8, $f18, $f22
/* 13C4 */ sub.s  $f12, $f8, $f12
/* 13C8 */ mul.s  $f8, $f14, $f22
/* 13CC */ swc1   $f10, -0x4($t0)
/* 13D0 */ lh     $t9, 0xA($v0)
/* 13D4 */ swc1   $f12, -0x4($a0)
/* 13D8 */ mtc1   $t9, $f12
/* 13DC */ mflo   $t9
/* 13E0 */ addu   $v0, $s7, $t9
/* 13E4 */ cvt.s.w $f12, $f12
/* 13E8 */ mul.s  $f16, $f16, $f22
/* 13EC */ div.s  $f12, $f12, $f20
/* 13F0 */ mul.s  $f18, $f18, $f24
/* 13F4 */ add.s  $f18, $f16, $f18
/* 13F8 */ mul.s  $f14, $f14, $f24
/* 13FC */ swc1   $f12, -0x8($v1)
/* 1400 */ lwc1   $f12, -0x8($v1)
/* 1404 */ swc1   $f18, -0x4($a1)
/* 1408 */ mul.s  $f18, $f12, $f24
/* 140C */ sub.s  $f18, $f8, $f18
/* 1410 */ mul.s  $f12, $f12, $f22
/* 1414 */ swc1   $f18, -0x4($a2)
/* 1418 */ add.s  $f14, $f12, $f14
/* 141C */ swc1   $f14, -0x8($v1)
/* 1420 */ bne    $v1, $s2, .L1324
/* 1424 */ lh     $t5, 0x0($v0)
.L1428:
/* 1428 */ mtc1   $t5, $f18
/* 142C */ addiu  $a0, $a0, 0x4
/* 1430 */ addiu  $t1, $t1, 0x4
/* 1434 */ cvt.s.w $f18, $f18
/* 1438 */ addiu  $a3, $a3, 0x4
/* 143C */ addiu  $a1, $a1, 0x4
/* 1440 */ addiu  $a2, $a2, 0x4
/* 1444 */ addiu  $t0, $t0, 0x4
/* 1448 */ div.s  $f18, $f18, $f20
/* 144C */ swc1   $f18, -0x4($a0)
/* 1450 */ lh     $t4, 0x2($v0)
/* 1454 */ lwc1   $f18, -0x4($a0)
/* 1458 */ mtc1   $t4, $f16
/* 145C */ nop
/* 1460 */ cvt.s.w $f16, $f16
/* 1464 */ div.s  $f16, $f16, $f20
/* 1468 */ swc1   $f16, -0x4($a3)
/* 146C */ lh     $t6, 0x4($v0)
/* 1470 */ mtc1   $t6, $f16
/* 1474 */ nop
/* 1478 */ cvt.s.w $f16, $f16
/* 147C */ div.s  $f16, $f16, $f20
/* 1480 */ swc1   $f16, -0x4($a1)
/* 1484 */ lh     $t7, 0x6($v0)
/* 1488 */ lwc1   $f16, -0x4($a1)
/* 148C */ mtc1   $t7, $f14
/* 1490 */ mul.s  $f12, $f16, $f24
/* 1494 */ nop
/* 1498 */ mul.s  $f8, $f18, $f22
/* 149C */ cvt.s.w $f14, $f14
/* 14A0 */ sub.s  $f12, $f8, $f12
/* 14A4 */ div.s  $f14, $f14, $f20
/* 14A8 */ swc1   $f14, -0x4($a2)
/* 14AC */ lh     $t8, 0x8($v0)
/* 14B0 */ lwc1   $f14, -0x4($a2)
/* 14B4 */ mtc1   $t8, $f10
/* 14B8 */ mul.s  $f8, $f14, $f22
/* 14BC */ nop
/* 14C0 */ mul.s  $f16, $f16, $f22
/* 14C4 */ nop
/* 14C8 */ mul.s  $f18, $f18, $f24
/* 14CC */ cvt.s.w $f10, $f10
/* 14D0 */ mul.s  $f14, $f14, $f24
/* 14D4 */ add.s  $f18, $f16, $f18
/* 14D8 */ div.s  $f10, $f10, $f20
/* 14DC */ swc1   $f10, -0x4($t0)
/* 14E0 */ lh     $t9, 0xA($v0)
/* 14E4 */ swc1   $f12, -0x4($a0)
/* 14E8 */ swc1   $f18, -0x4($a1)
/* 14EC */ mtc1   $t9, $f12
/* 14F0 */ nop
/* 14F4 */ cvt.s.w $f12, $f12
/* 14F8 */ div.s  $f12, $f12, $f20
/* 14FC */ swc1   $f12, -0x4($v1)
/* 1500 */ lwc1   $f12, -0x4($v1)
/* 1504 */ mul.s  $f18, $f12, $f24
/* 1508 */ nop
/* 150C */ mul.s  $f12, $f12, $f22
/* 1510 */ sub.s  $f18, $f8, $f18
/* 1514 */ add.s  $f14, $f12, $f14
/* 1518 */ swc1   $f18, -0x4($a2)
/* 151C */ swc1   $f14, -0x4($v1)
.L1520:
/* 1520 */ lh     $t4, 0x78($s1)
/* 1524 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 1528 */ lw     $t5, 0x10($s1)
/* 152C */ sll    $t6, $t4, 3
/* 1530 */ addu   $t6, $t6, $t4
/* 1534 */ sll    $t6, $t6, 2
/* 1538 */ mfc1   $a1, $f28
/* 153C */ addiu  $a0, $sp, 0x110
/* 1540 */ or     $a2, $zero, $zero
/* 1544 */ jalr   $t9
/* 1548 */ addu   $s0, $t5, $t6
/* 154C */ lw     $gp, 0x5C($sp)
/* 1550 */ swc1   $f0, 0x0($s0)
/* 1554 */ mfc1   $a1, $f28
/* 1558 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 155C */ addiu  $a0, $sp, 0x100
/* 1560 */ or     $a2, $zero, $zero
/* 1564 */ jalr   $t9
/* 1568 */ nop
/* 156C */ lw     $gp, 0x5C($sp)
/* 1570 */ swc1   $f0, 0x4($s0)
/* 1574 */ mfc1   $a1, $f28
/* 1578 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 157C */ addiu  $a0, $sp, 0xF0
/* 1580 */ or     $a2, $zero, $zero
/* 1584 */ jalr   $t9
/* 1588 */ nop
/* 158C */ lw     $gp, 0x5C($sp)
/* 1590 */ swc1   $f0, 0x8($s0)
/* 1594 */ lwc1   $f4, 0x18($s3)
/* 1598 */ lwc1   $f2, 0x8C($s3)
/* 159C */ lwc1   $f10, 0x0($s0)
/* 15A0 */ lui    $at, 0x4300
/* 15A4 */ sub.s  $f8, $f4, $f2
/* 15A8 */ mul.s  $f6, $f8, $f26
/* 15AC */ add.s  $f4, $f2, $f6
/* 15B0 */ lwc1   $f6, 0x4($s0)
/* 15B4 */ add.s  $f8, $f10, $f4
/* 15B8 */ swc1   $f8, 0x0($s0)
/* 15BC */ lwc1   $f10, 0x1C($s3)
/* 15C0 */ lwc1   $f12, 0x90($s3)
/* 15C4 */ sub.s  $f4, $f10, $f12
/* 15C8 */ mul.s  $f8, $f4, $f26
/* 15CC */ add.s  $f10, $f12, $f8
/* 15D0 */ add.s  $f4, $f6, $f10
/* 15D4 */ swc1   $f4, 0x4($s0)
/* 15D8 */ lwc1   $f8, 0x20($s3)
/* 15DC */ lwc1   $f14, 0x94($s3)
/* 15E0 */ sub.s  $f6, $f8, $f14
/* 15E4 */ mul.s  $f10, $f6, $f26
/* 15E8 */ lwc1   $f6, 0x0($s0)
/* 15EC */ swc1   $f6, 0xC($s0)
/* 15F0 */ add.s  $f4, $f14, $f10
/* 15F4 */ lwc1   $f10, 0x4($s0)
/* 15F8 */ add.s  $f8, $f0, $f4
/* 15FC */ swc1   $f10, 0x10($s0)
/* 1600 */ swc1   $f8, 0x8($s0)
/* 1604 */ lwc1   $f4, 0x8($s0)
/* 1608 */ swc1   $f4, 0x14($s0)
/* 160C */ lh     $t7, 0x88($s1)
/* 1610 */ lwc1   $f0, 0xB0($sp)
/* 1614 */ bnel   $t7, $zero, .L1628
/* 1618 */ mtc1   $at, $f8
/* 161C */ b      .L1648
/* 1620 */ sh     $zero, 0x1C($s0)
/* 1624 */ mtc1   $at, $f8
.L1628:
/* 1628 */ nop
/* 162C */ sub.s  $f6, $f8, $f0
/* 1630 */ mul.s  $f10, $f6, $f26
/* 1634 */ add.s  $f4, $f10, $f0
/* 1638 */ trunc.w.s $f8, $f4
/* 163C */ mfc1   $t9, $f8
/* 1640 */ nop
/* 1644 */ sh     $t9, 0x1C($s0)
.L1648:
/* 1648 */ lui    $at, 0x3F80
/* 164C */ mtc1   $at, $f10
/* 1650 */ lwc1   $f6, 0xA4($sp)
/* 1654 */ lh     $t4, 0x1C($s0)
/* 1658 */ sub.s  $f4, $f10, $f26
/* 165C */ lwc1   $f10, 0x70($sp)
/* 1660 */ lw     $t9, GOT_text($gp)
/* 1664 */ lwc1   $f14, 0x5C($s1)
/* 1668 */ mul.s  $f8, $f6, $f4
/* 166C */ mtc1   $t4, $f4
/* 1670 */ lw     $a2, 0x60($s1)
/* 1674 */ mul.s  $f6, $f10, $f26
/* 1678 */ addiu  $t9, $t9, %lo(sword_trailAlpha)
/* 167C */ cvt.s.w $f4, $f4
/* 1680 */ add.s  $f12, $f8, $f6
/* 1684 */ mfc1   $a3, $f4
/* 1688 */ jalr   $t9
/* 168C */ swc1   $f12, 0x98($sp)
/* 1690 */ trunc.w.s $f10, $f0
/* 1694 */ lw     $gp, 0x5C($sp)
/* 1698 */ lui    $at, 0x4190
/* 169C */ mtc1   $at, $f8
/* 16A0 */ mfc1   $t6, $f10
/* 16A4 */ mfc1   $a1, $f28
/* 16A8 */ addiu  $s0, $s0, 0x24
/* 16AC */ sh     $t6, -0x8($s0)
/* 16B0 */ lh     $t7, 0xA0($s3)
/* 16B4 */ sb     $zero, -0x4($s0)
/* 16B8 */ swc1   $f8, -0xC($s0)
/* 16BC */ sh     $t7, -0x6($s0)
/* 16C0 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 16C4 */ addiu  $a0, $sp, 0x140
/* 16C8 */ or     $a2, $zero, $zero
/* 16CC */ jalr   $t9
/* 16D0 */ nop
/* 16D4 */ lw     $gp, 0x5C($sp)
/* 16D8 */ swc1   $f0, 0x0($s0)
/* 16DC */ mfc1   $a1, $f28
/* 16E0 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 16E4 */ addiu  $a0, $sp, 0x130
/* 16E8 */ or     $a2, $zero, $zero
/* 16EC */ jalr   $t9
/* 16F0 */ nop
/* 16F4 */ lw     $gp, 0x5C($sp)
/* 16F8 */ swc1   $f0, 0x4($s0)
/* 16FC */ mfc1   $a1, $f28
/* 1700 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 1704 */ addiu  $a0, $sp, 0x120
/* 1708 */ or     $a2, $zero, $zero
/* 170C */ jalr   $t9
/* 1710 */ nop
/* 1714 */ lw     $gp, 0x5C($sp)
/* 1718 */ swc1   $f0, 0x8($s0)
/* 171C */ lwc1   $f4, 0x18($s3)
/* 1720 */ lwc1   $f2, 0x8C($s3)
/* 1724 */ lwc1   $f6, 0x0($s0)
/* 1728 */ sub.s  $f10, $f4, $f2
/* 172C */ mul.s  $f8, $f10, $f26
/* 1730 */ add.s  $f4, $f2, $f8
/* 1734 */ lwc1   $f8, 0x4($s0)
/* 1738 */ add.s  $f10, $f6, $f4
/* 173C */ swc1   $f10, 0x0($s0)
/* 1740 */ lwc1   $f6, 0x1C($s3)
/* 1744 */ lwc1   $f12, 0x90($s3)
/* 1748 */ sub.s  $f4, $f6, $f12
/* 174C */ mul.s  $f10, $f4, $f26
/* 1750 */ add.s  $f6, $f12, $f10
/* 1754 */ add.s  $f4, $f8, $f6
/* 1758 */ swc1   $f4, 0x4($s0)
/* 175C */ lwc1   $f10, 0x20($s3)
/* 1760 */ lwc1   $f14, 0x94($s3)
/* 1764 */ sub.s  $f8, $f10, $f14
/* 1768 */ mul.s  $f6, $f8, $f26
/* 176C */ lwc1   $f8, 0x0($s0)
/* 1770 */ swc1   $f8, 0xC($s0)
/* 1774 */ add.s  $f4, $f14, $f6
/* 1778 */ lwc1   $f6, 0x4($s0)
/* 177C */ add.s  $f10, $f0, $f4
/* 1780 */ swc1   $f6, 0x10($s0)
/* 1784 */ swc1   $f10, 0x8($s0)
/* 1788 */ lwc1   $f4, 0x8($s0)
/* 178C */ swc1   $f4, 0x14($s0)
/* 1790 */ lh     $t8, 0x88($s1)
/* 1794 */ lwc1   $f0, 0xAC($sp)
/* 1798 */ bnel   $t8, $zero, .L17AC
/* 179C */ sub.s  $f10, $f20, $f0
/* 17A0 */ b      .L17C4
/* 17A4 */ sh     $zero, 0x1C($s0)
/* 17A8 */ sub.s  $f10, $f20, $f0
.L17AC:
/* 17AC */ mul.s  $f8, $f10, $f26
/* 17B0 */ add.s  $f6, $f8, $f0
/* 17B4 */ trunc.w.s $f4, $f6
/* 17B8 */ mfc1   $t4, $f4
/* 17BC */ nop
/* 17C0 */ sh     $t4, 0x1C($s0)
.L17C4:
/* 17C4 */ lh     $t5, 0x1C($s0)
/* 17C8 */ lw     $t9, GOT_text($gp)
/* 17CC */ lwc1   $f12, 0x98($sp)
/* 17D0 */ mtc1   $t5, $f10
/* 17D4 */ addiu  $t9, $t9, %lo(sword_trailAlpha)
/* 17D8 */ lwc1   $f14, 0x5C($s1)
/* 17DC */ cvt.s.w $f10, $f10
/* 17E0 */ lw     $a2, 0x60($s1)
/* 17E4 */ mfc1   $a3, $f10
/* 17E8 */ jalr   $t9
/* 17EC */ nop
/* 17F0 */ trunc.w.s $f8, $f0
/* 17F4 */ lui    $at, 0x4190
/* 17F8 */ mtc1   $at, $f6
/* 17FC */ lw     $gp, 0x5C($sp)
/* 1800 */ mfc1   $t7, $f8
/* 1804 */ addiu  $t8, $zero, 0x1
/* 1808 */ sb     $t8, 0x20($s0)
/* 180C */ swc1   $f6, 0x18($s0)
/* 1810 */ sh     $t7, 0x1C($s0)
/* 1814 */ lh     $t9, 0xA0($s3)
/* 1818 */ addiu  $fp, $fp, -0x1
/* 181C */ sh     $t9, 0x1E($s0)
/* 1820 */ lh     $t4, 0x88($s1)
/* 1824 */ lh     $v1, 0x80($s1)
/* 1828 */ addiu  $t5, $t4, 0x2
/* 182C */ sh     $t5, 0x88($s1)
/* 1830 */ lh     $t6, 0x88($s1)
/* 1834 */ slt    $at, $v1, $t6
/* 1838 */ beql   $at, $zero, .L1848
/* 183C */ lh     $t7, 0x78($s1)
/* 1840 */ sh     $v1, 0x88($s1)
/* 1844 */ lh     $t7, 0x78($s1)
.L1848:
/* 1848 */ addiu  $t8, $t7, 0x2
/* 184C */ sh     $t8, 0x78($s1)
/* 1850 */ lh     $v0, 0x78($s1)
/* 1854 */ slt    $at, $v0, $v1
/* 1858 */ bnel   $at, $zero, .L186C
/* 185C */ lh     $t9, 0x76($s1)
/* 1860 */ sh     $zero, 0x78($s1)
/* 1864 */ lh     $v0, 0x78($s1)
/* 1868 */ lh     $t9, 0x76($s1)
.L186C:
/* 186C */ addiu  $t4, $v0, 0x2
/* 1870 */ bne    $t9, $v0, .L1894
/* 1874 */ nop
/* 1878 */ sh     $t4, 0x76($s1)
/* 187C */ lh     $t5, 0x76($s1)
/* 1880 */ lh     $t6, 0x80($s1)
/* 1884 */ slt    $at, $t5, $t6
/* 1888 */ bnez   $at, .L1894
/* 188C */ nop
/* 1890 */ sh     $zero, 0x76($s1)
.L1894:
/* 1894 */ bnel   $fp, $zero, .L11E8
/* 1898 */ lwc1   $f8, 0xD0($sp)
.L189C:
/* 189C */ lwc1   $f0, 0xE0($sp)
.L18A0:
/* 18A0 */ lwc1   $f10, 0x9C($sp)
/* 18A4 */ lui    $at, 0x437F
/* 18A8 */ trunc.w.s $f4, $f0
/* 18AC */ mtc1   $at, $f20
/* 18B0 */ lw     $a1, 0xE8($sp)
/* 18B4 */ div.s  $f8, $f0, $f10
/* 18B8 */ mfc1   $t3, $f4
/* 18BC */ addiu  $s5, $zero, 0xC
/* 18C0 */ addiu  $a0, $sp, 0x140
/* 18C4 */ addiu  $v0, $t3, -0x1
/* 18C8 */ addiu  $t8, $t3, 0x1
/* 18CC */ addiu  $t9, $t3, 0x2
/* 18D0 */ sw     $t8, 0x170($sp)
/* 18D4 */ sw     $t9, 0x174($sp)
/* 18D8 */ addiu  $t1, $sp, 0x168
/* 18DC */ addiu  $a3, $sp, 0x130
/* 18E0 */ addiu  $a2, $sp, 0x110
/* 18E4 */ addiu  $t0, $sp, 0x100
/* 18E8 */ addiu  $v1, $sp, 0xF0
/* 18EC */ addiu  $t2, $sp, 0x100
/* 18F0 */ sw     $t3, 0x16C($sp)
/* 18F4 */ bgez   $v0, .L1920
/* 18F8 */ swc1   $f8, 0x70($sp)
/* 18FC */ sw     $v0, 0x168($sp)
/* 1900 */ lb     $t4, 0x60($a1)
/* 1904 */ addiu  $v0, $s6, -0x1
/* 1908 */ bnez   $t4, .L1918
/* 190C */ nop
/* 1910 */ b      .L1934
/* 1914 */ sw     $zero, 0x168($sp)
.L1918:
/* 1918 */ b      .L1934
/* 191C */ sw     $v0, 0x168($sp)
.L1920:
/* 1920 */ slt    $at, $v0, $s6
/* 1924 */ bnez   $at, .L1934
/* 1928 */ sw     $v0, 0x168($sp)
/* 192C */ subu   $v0, $v0, $s6
/* 1930 */ sw     $v0, 0x168($sp)
.L1934:
/* 1934 */ lw     $t5, 0x16C($sp)
/* 1938 */ slt    $at, $t5, $s6
/* 193C */ bnez   $at, .L1948
/* 1940 */ subu   $t6, $t5, $s6
/* 1944 */ sw     $t6, 0x16C($sp)
.L1948:
/* 1948 */ lw     $t7, 0x170($sp)
/* 194C */ slt    $at, $t7, $s6
/* 1950 */ bnel   $at, $zero, .L1978
/* 1954 */ lw     $t5, 0x174($sp)
/* 1958 */ lb     $t8, 0x60($a1)
/* 195C */ lw     $t9, 0x170($sp)
/* 1960 */ bnez   $t8, .L1970
/* 1964 */ subu   $t4, $t9, $s6
/* 1968 */ b      .L1974
/* 196C */ sw     $s6, 0x170($sp)
.L1970:
/* 1970 */ sw     $t4, 0x170($sp)
.L1974:
/* 1974 */ lw     $t5, 0x174($sp)
.L1978:
/* 1978 */ slt    $at, $t5, $s6
/* 197C */ bnel   $at, $zero, .L19A4
/* 1980 */ addiu  $a1, $sp, 0x120
/* 1984 */ lb     $t6, 0x60($a1)
/* 1988 */ lw     $t7, 0x174($sp)
/* 198C */ bnez   $t6, .L199C
/* 1990 */ subu   $t8, $t7, $s6
/* 1994 */ b      .L19A0
/* 1998 */ sw     $s6, 0x174($sp)
.L199C:
/* 199C */ sw     $t8, 0x174($sp)
.L19A0:
/* 19A0 */ addiu  $a1, $sp, 0x120
.L19A4:
/* 19A4 */ swc1   $f0, 0xE0($sp)
/* 19A8 */ lw     $t9, 0x0($t1)
/* 19AC */ addiu  $v1, $v1, 0x4
/* 19B0 */ multu  $t9, $s5
/* 19B4 */ mflo   $t4
/* 19B8 */ addu   $v0, $s7, $t4
/* 19BC */ beq    $v1, $t2, .L1B28
/* 19C0 */ lh     $t5, 0x0($v0)
.L19C4:
/* 19C4 */ mtc1   $t5, $f28
/* 19C8 */ addiu  $v1, $v1, 0x4
/* 19CC */ addiu  $a0, $a0, 0x4
/* 19D0 */ cvt.s.w $f28, $f28
/* 19D4 */ addiu  $t1, $t1, 0x4
/* 19D8 */ addiu  $a3, $a3, 0x4
/* 19DC */ addiu  $a1, $a1, 0x4
/* 19E0 */ addiu  $a2, $a2, 0x4
/* 19E4 */ addiu  $t0, $t0, 0x4
/* 19E8 */ div.s  $f28, $f28, $f20
/* 19EC */ swc1   $f28, -0x4($a0)
/* 19F0 */ lh     $t6, 0x2($v0)
/* 19F4 */ lwc1   $f28, -0x4($a0)
/* 19F8 */ mtc1   $t6, $f26
/* 19FC */ nop
/* 1A00 */ cvt.s.w $f26, $f26
/* 1A04 */ div.s  $f26, $f26, $f20
/* 1A08 */ swc1   $f26, -0x4($a3)
/* 1A0C */ lh     $t7, 0x4($v0)
/* 1A10 */ lwc1   $f26, -0x4($a3)
/* 1A14 */ mtc1   $t7, $f18
/* 1A18 */ nop
/* 1A1C */ cvt.s.w $f18, $f18
/* 1A20 */ div.s  $f18, $f18, $f20
/* 1A24 */ swc1   $f18, -0x4($a1)
/* 1A28 */ lh     $t8, 0x6($v0)
/* 1A2C */ lwc1   $f18, -0x4($a1)
/* 1A30 */ mtc1   $t8, $f16
/* 1A34 */ nop
/* 1A38 */ cvt.s.w $f16, $f16
/* 1A3C */ div.s  $f16, $f16, $f20
/* 1A40 */ mul.s  $f14, $f18, $f24
/* 1A44 */ swc1   $f16, -0x4($a2)
/* 1A48 */ lh     $t9, 0x8($v0)
/* 1A4C */ lwc1   $f16, -0x4($a2)
/* 1A50 */ mtc1   $t9, $f12
/* 1A54 */ lw     $t9, 0x0($t1)
/* 1A58 */ cvt.s.w $f12, $f12
/* 1A5C */ multu  $t9, $s5
/* 1A60 */ div.s  $f12, $f12, $f20
/* 1A64 */ mul.s  $f10, $f28, $f22
/* 1A68 */ sub.s  $f14, $f10, $f14
/* 1A6C */ mul.s  $f10, $f16, $f22
/* 1A70 */ swc1   $f12, -0x4($t0)
/* 1A74 */ lh     $t4, 0xA($v0)
/* 1A78 */ swc1   $f14, -0x4($a0)
/* 1A7C */ lwc1   $f14, -0x4($a0)
/* 1A80 */ mtc1   $t4, $f12
/* 1A84 */ lwc1   $f8, -0x4($t0)
/* 1A88 */ mflo   $t4
/* 1A8C */ cvt.s.w $f12, $f12
/* 1A90 */ mul.s  $f18, $f18, $f22
/* 1A94 */ addu   $v0, $s7, $t4
/* 1A98 */ div.s  $f12, $f12, $f20
/* 1A9C */ mul.s  $f28, $f28, $f24
/* 1AA0 */ add.s  $f28, $f18, $f28
/* 1AA4 */ mul.s  $f16, $f16, $f24
/* 1AA8 */ swc1   $f12, -0x8($v1)
/* 1AAC */ lwc1   $f12, -0x8($v1)
/* 1AB0 */ swc1   $f28, -0x4($a1)
/* 1AB4 */ lwc1   $f28, -0x4($a1)
/* 1AB8 */ mul.s  $f18, $f12, $f24
/* 1ABC */ sub.s  $f18, $f10, $f18
/* 1AC0 */ mul.s  $f12, $f12, $f22
/* 1AC4 */ swc1   $f18, -0x4($a2)
/* 1AC8 */ lwc1   $f18, -0x4($a2)
/* 1ACC */ add.s  $f16, $f12, $f16
/* 1AD0 */ swc1   $f16, -0x8($v1)
/* 1AD4 */ lwc1   $f16, 0x18($s3)
/* 1AD8 */ lwc1   $f12, -0x8($v1)
/* 1ADC */ add.s  $f16, $f14, $f16
/* 1AE0 */ swc1   $f16, -0x4($a0)
/* 1AE4 */ lwc1   $f16, 0x1C($s3)
/* 1AE8 */ add.s  $f16, $f26, $f16
/* 1AEC */ swc1   $f16, -0x4($a3)
/* 1AF0 */ lwc1   $f16, 0x20($s3)
/* 1AF4 */ add.s  $f16, $f28, $f16
/* 1AF8 */ swc1   $f16, -0x4($a1)
/* 1AFC */ lwc1   $f16, 0x18($s3)
/* 1B00 */ add.s  $f16, $f18, $f16
/* 1B04 */ swc1   $f16, -0x4($a2)
/* 1B08 */ lwc1   $f16, 0x1C($s3)
/* 1B0C */ add.s  $f16, $f8, $f16
/* 1B10 */ swc1   $f16, -0x4($t0)
/* 1B14 */ lwc1   $f16, 0x20($s3)
/* 1B18 */ add.s  $f16, $f12, $f16
/* 1B1C */ swc1   $f16, -0x8($v1)
/* 1B20 */ bne    $v1, $t2, .L19C4
/* 1B24 */ lh     $t5, 0x0($v0)
.L1B28:
/* 1B28 */ mtc1   $t5, $f28
/* 1B2C */ addiu  $t0, $t0, 0x4
/* 1B30 */ addiu  $a0, $a0, 0x4
/* 1B34 */ cvt.s.w $f28, $f28
/* 1B38 */ addiu  $t1, $t1, 0x4
/* 1B3C */ addiu  $a3, $a3, 0x4
/* 1B40 */ addiu  $a1, $a1, 0x4
/* 1B44 */ addiu  $a2, $a2, 0x4
/* 1B48 */ div.s  $f28, $f28, $f20
/* 1B4C */ swc1   $f28, -0x4($a0)
/* 1B50 */ lh     $t6, 0x2($v0)
/* 1B54 */ lwc1   $f28, -0x4($a0)
/* 1B58 */ mtc1   $t6, $f26
/* 1B5C */ nop
/* 1B60 */ cvt.s.w $f26, $f26
/* 1B64 */ div.s  $f26, $f26, $f20
/* 1B68 */ swc1   $f26, -0x4($a3)
/* 1B6C */ lh     $t7, 0x4($v0)
/* 1B70 */ lwc1   $f26, -0x4($a3)
/* 1B74 */ mtc1   $t7, $f18
/* 1B78 */ nop
/* 1B7C */ cvt.s.w $f18, $f18
/* 1B80 */ div.s  $f18, $f18, $f20
/* 1B84 */ swc1   $f18, -0x4($a1)
/* 1B88 */ lh     $t8, 0x6($v0)
/* 1B8C */ lwc1   $f18, -0x4($a1)
/* 1B90 */ mtc1   $t8, $f16
/* 1B94 */ mul.s  $f14, $f18, $f24
/* 1B98 */ nop
/* 1B9C */ mul.s  $f10, $f28, $f22
/* 1BA0 */ cvt.s.w $f16, $f16
/* 1BA4 */ sub.s  $f14, $f10, $f14
/* 1BA8 */ div.s  $f16, $f16, $f20
/* 1BAC */ swc1   $f16, -0x4($a2)
/* 1BB0 */ lh     $t9, 0x8($v0)
/* 1BB4 */ lwc1   $f16, -0x4($a2)
/* 1BB8 */ mtc1   $t9, $f12
/* 1BBC */ mul.s  $f10, $f16, $f22
/* 1BC0 */ nop
/* 1BC4 */ mul.s  $f18, $f18, $f22
/* 1BC8 */ nop
/* 1BCC */ mul.s  $f28, $f28, $f24
/* 1BD0 */ cvt.s.w $f12, $f12
/* 1BD4 */ mul.s  $f16, $f16, $f24
/* 1BD8 */ add.s  $f28, $f18, $f28
/* 1BDC */ div.s  $f12, $f12, $f20
/* 1BE0 */ swc1   $f12, -0x4($t0)
/* 1BE4 */ lh     $t4, 0xA($v0)
/* 1BE8 */ swc1   $f14, -0x4($a0)
/* 1BEC */ swc1   $f28, -0x4($a1)
/* 1BF0 */ mtc1   $t4, $f12
/* 1BF4 */ lwc1   $f14, -0x4($a0)
/* 1BF8 */ lwc1   $f28, -0x4($a1)
/* 1BFC */ cvt.s.w $f12, $f12
/* 1C00 */ lwc1   $f8, -0x4($t0)
/* 1C04 */ div.s  $f12, $f12, $f20
/* 1C08 */ swc1   $f12, -0x4($v1)
/* 1C0C */ lwc1   $f12, -0x4($v1)
/* 1C10 */ mul.s  $f18, $f12, $f24
/* 1C14 */ nop
/* 1C18 */ mul.s  $f12, $f12, $f22
/* 1C1C */ sub.s  $f18, $f10, $f18
/* 1C20 */ add.s  $f16, $f12, $f16
/* 1C24 */ swc1   $f18, -0x4($a2)
/* 1C28 */ lwc1   $f18, -0x4($a2)
/* 1C2C */ swc1   $f16, -0x4($v1)
/* 1C30 */ lwc1   $f16, 0x18($s3)
/* 1C34 */ lwc1   $f12, -0x4($v1)
/* 1C38 */ add.s  $f16, $f14, $f16
/* 1C3C */ swc1   $f16, -0x4($a0)
/* 1C40 */ lwc1   $f16, 0x1C($s3)
/* 1C44 */ add.s  $f16, $f26, $f16
/* 1C48 */ swc1   $f16, -0x4($a3)
/* 1C4C */ lwc1   $f16, 0x20($s3)
/* 1C50 */ add.s  $f16, $f28, $f16
/* 1C54 */ swc1   $f16, -0x4($a1)
/* 1C58 */ lwc1   $f16, 0x18($s3)
/* 1C5C */ add.s  $f16, $f18, $f16
/* 1C60 */ swc1   $f16, -0x4($a2)
/* 1C64 */ lwc1   $f16, 0x1C($s3)
/* 1C68 */ add.s  $f16, $f8, $f16
/* 1C6C */ swc1   $f16, -0x4($t0)
/* 1C70 */ lwc1   $f16, 0x20($s3)
/* 1C74 */ add.s  $f16, $f12, $f16
/* 1C78 */ swc1   $f16, -0x4($v1)
/* 1C7C */ mtc1   $t3, $f4
/* 1C80 */ lwc1   $f6, 0xE0($sp)
/* 1C84 */ lh     $t6, 0x78($s1)
/* 1C88 */ cvt.s.w $f10, $f4
/* 1C8C */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 1C90 */ sll    $t7, $t6, 3
/* 1C94 */ lw     $t5, 0x10($s1)
/* 1C98 */ addu   $t7, $t7, $t6
/* 1C9C */ sll    $t7, $t7, 2
/* 1CA0 */ sub.s  $f20, $f6, $f10
/* 1CA4 */ addiu  $a0, $sp, 0x110
/* 1CA8 */ or     $a2, $zero, $zero
/* 1CAC */ addu   $s0, $t5, $t7
/* 1CB0 */ mfc1   $a1, $f20
/* 1CB4 */ jalr   $t9
/* 1CB8 */ nop
/* 1CBC */ lw     $gp, 0x5C($sp)
/* 1CC0 */ swc1   $f0, 0x0($s0)
/* 1CC4 */ mfc1   $a1, $f20
/* 1CC8 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 1CCC */ addiu  $a0, $sp, 0x100
/* 1CD0 */ or     $a2, $zero, $zero
/* 1CD4 */ jalr   $t9
/* 1CD8 */ nop
/* 1CDC */ lw     $gp, 0x5C($sp)
/* 1CE0 */ swc1   $f0, 0x4($s0)
/* 1CE4 */ mfc1   $a1, $f20
/* 1CE8 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 1CEC */ addiu  $a0, $sp, 0xF0
/* 1CF0 */ or     $a2, $zero, $zero
/* 1CF4 */ jalr   $t9
/* 1CF8 */ nop
/* 1CFC */ lw     $gp, 0x5C($sp)
/* 1D00 */ lwc1   $f8, 0x0($s0)
/* 1D04 */ lwc1   $f4, 0x4($s0)
/* 1D08 */ swc1   $f0, 0x8($s0)
/* 1D0C */ swc1   $f0, 0x14($s0)
/* 1D10 */ swc1   $f8, 0xC($s0)
/* 1D14 */ swc1   $f4, 0x10($s0)
/* 1D18 */ lh     $t8, 0x88($s1)
/* 1D1C */ addiu  $t9, $zero, 0x80
/* 1D20 */ bnel   $t8, $zero, .L1D34
/* 1D24 */ sh     $t9, 0x1C($s0)
/* 1D28 */ b      .L1D34
/* 1D2C */ sh     $zero, 0x1C($s0)
/* 1D30 */ sh     $t9, 0x1C($s0)
.L1D34:
/* 1D34 */ lh     $t4, 0x1C($s0)
/* 1D38 */ lw     $t9, GOT_text($gp)
/* 1D3C */ lwc1   $f12, 0x70($sp)
/* 1D40 */ mtc1   $t4, $f6
/* 1D44 */ addiu  $t9, $t9, %lo(sword_trailAlpha)
/* 1D48 */ lwc1   $f14, 0x5C($s1)
/* 1D4C */ cvt.s.w $f6, $f6
/* 1D50 */ lw     $a2, 0x60($s1)
/* 1D54 */ mfc1   $a3, $f6
/* 1D58 */ jalr   $t9
/* 1D5C */ nop
/* 1D60 */ trunc.w.s $f10, $f0
/* 1D64 */ lw     $gp, 0x5C($sp)
/* 1D68 */ lui    $at, 0x4190
/* 1D6C */ mtc1   $at, $f8
/* 1D70 */ mfc1   $t5, $f10
/* 1D74 */ mfc1   $a1, $f20
/* 1D78 */ addiu  $s0, $s0, 0x24
/* 1D7C */ sh     $t5, -0x8($s0)
/* 1D80 */ lh     $t7, 0xA0($s3)
/* 1D84 */ sb     $zero, -0x4($s0)
/* 1D88 */ swc1   $f8, -0xC($s0)
/* 1D8C */ sh     $t7, -0x6($s0)
/* 1D90 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 1D94 */ addiu  $a0, $sp, 0x140
/* 1D98 */ or     $a2, $zero, $zero
/* 1D9C */ jalr   $t9
/* 1DA0 */ nop
/* 1DA4 */ lw     $gp, 0x5C($sp)
/* 1DA8 */ swc1   $f0, 0x0($s0)
/* 1DAC */ mfc1   $a1, $f20
/* 1DB0 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 1DB4 */ addiu  $a0, $sp, 0x130
/* 1DB8 */ or     $a2, $zero, $zero
/* 1DBC */ jalr   $t9
/* 1DC0 */ nop
/* 1DC4 */ lw     $gp, 0x5C($sp)
/* 1DC8 */ swc1   $f0, 0x4($s0)
/* 1DCC */ mfc1   $a1, $f20
/* 1DD0 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 1DD4 */ addiu  $a0, $sp, 0x120
/* 1DD8 */ or     $a2, $zero, $zero
/* 1DDC */ jalr   $t9
/* 1DE0 */ nop
/* 1DE4 */ lw     $gp, 0x5C($sp)
/* 1DE8 */ lwc1   $f4, 0x0($s0)
/* 1DEC */ lwc1   $f6, 0x4($s0)
/* 1DF0 */ swc1   $f0, 0x8($s0)
/* 1DF4 */ swc1   $f0, 0x14($s0)
/* 1DF8 */ swc1   $f4, 0xC($s0)
/* 1DFC */ swc1   $f6, 0x10($s0)
/* 1E00 */ lh     $t8, 0x88($s1)
/* 1E04 */ addiu  $t9, $zero, 0xFF
/* 1E08 */ bnel   $t8, $zero, .L1E1C
/* 1E0C */ sh     $t9, 0x1C($s0)
/* 1E10 */ b      .L1E1C
/* 1E14 */ sh     $zero, 0x1C($s0)
/* 1E18 */ sh     $t9, 0x1C($s0)
.L1E1C:
/* 1E1C */ lh     $t4, 0x1C($s0)
/* 1E20 */ lw     $t9, GOT_text($gp)
/* 1E24 */ lwc1   $f12, 0x70($sp)
/* 1E28 */ mtc1   $t4, $f10
/* 1E2C */ addiu  $t9, $t9, %lo(sword_trailAlpha)
/* 1E30 */ lwc1   $f14, 0x5C($s1)
/* 1E34 */ cvt.s.w $f10, $f10
/* 1E38 */ lw     $a2, 0x60($s1)
/* 1E3C */ mfc1   $a3, $f10
/* 1E40 */ jalr   $t9
/* 1E44 */ nop
/* 1E48 */ trunc.w.s $f8, $f0
/* 1E4C */ lui    $at, 0x4190
/* 1E50 */ mtc1   $at, $f4
/* 1E54 */ lw     $gp, 0x5C($sp)
/* 1E58 */ mfc1   $t5, $f8
/* 1E5C */ addiu  $t7, $zero, 0x1
/* 1E60 */ sb     $t7, 0x20($s0)
/* 1E64 */ swc1   $f4, 0x18($s0)
/* 1E68 */ sh     $t5, 0x1C($s0)
/* 1E6C */ lh     $t8, 0xA0($s3)
/* 1E70 */ sh     $t8, 0x1E($s0)
/* 1E74 */ lh     $t9, 0x88($s1)
/* 1E78 */ lh     $v1, 0x80($s1)
/* 1E7C */ addiu  $t4, $t9, 0x2
/* 1E80 */ sh     $t4, 0x88($s1)
/* 1E84 */ lh     $t6, 0x88($s1)
/* 1E88 */ slt    $at, $v1, $t6
/* 1E8C */ beql   $at, $zero, .L1E9C
/* 1E90 */ lh     $t5, 0x78($s1)
/* 1E94 */ sh     $v1, 0x88($s1)
/* 1E98 */ lh     $t5, 0x78($s1)
.L1E9C:
/* 1E9C */ addiu  $t7, $t5, 0x2
/* 1EA0 */ sh     $t7, 0x78($s1)
/* 1EA4 */ lh     $v0, 0x78($s1)
/* 1EA8 */ slt    $at, $v0, $v1
/* 1EAC */ bnel   $at, $zero, .L1EC0
/* 1EB0 */ lh     $t8, 0x76($s1)
/* 1EB4 */ sh     $zero, 0x78($s1)
/* 1EB8 */ lh     $v0, 0x78($s1)
/* 1EBC */ lh     $t8, 0x76($s1)
.L1EC0:
/* 1EC0 */ bnel   $t8, $v0, .L1EEC
/* 1EC4 */ lwc1   $f6, 0xE0($sp)
/* 1EC8 */ addiu  $t9, $v0, 0x2
/* 1ECC */ sh     $t9, 0x76($s1)
/* 1ED0 */ lh     $t4, 0x76($s1)
/* 1ED4 */ lh     $t6, 0x80($s1)
/* 1ED8 */ slt    $at, $t4, $t6
/* 1EDC */ bnel   $at, $zero, .L1EEC
/* 1EE0 */ lwc1   $f6, 0xE0($sp)
/* 1EE4 */ sh     $zero, 0x76($s1)
/* 1EE8 */ lwc1   $f6, 0xE0($sp)
.L1EEC:
/* 1EEC */ lwc1   $f10, 0x9C($sp)
/* 1EF0 */ c.le.s $f10, $f6
/* 1EF4 */ nop
/* 1EF8 */ bc1fl  .L1F0C
/* 1EFC */ lw     $t5, 0x188($sp)
/* 1F00 */ sub.s  $f8, $f6, $f10
/* 1F04 */ swc1   $f8, 0xE0($sp)
/* 1F08 */ lw     $t5, 0x188($sp)
.L1F0C:
/* 1F0C */ lwc1   $f4, 0xC($t5)
/* 1F10 */ swc1   $f4, 0x48($s1)
/* 1F14 */ lw     $t7, 0x188($sp)
/* 1F18 */ lwc1   $f6, 0x10($t7)
/* 1F1C */ swc1   $f6, 0x4C($s1)
/* 1F20 */ lw     $t8, 0x188($sp)
/* 1F24 */ lwc1   $f10, 0x14($t8)
/* 1F28 */ swc1   $f10, 0x50($s1)
/* 1F2C */ lwc1   $f8, 0xE0($sp)
/* 1F30 */ swc1   $f8, 0x58($s1)
/* 1F34 */ lw     $ra, 0x64($sp)
/* 1F38 */ ldc1   $f20, 0x10($sp)
/* 1F3C */ ldc1   $f22, 0x18($sp)
/* 1F40 */ ldc1   $f24, 0x20($sp)
/* 1F44 */ ldc1   $f26, 0x28($sp)
/* 1F48 */ ldc1   $f28, 0x30($sp)
/* 1F4C */ lw     $s0, 0x3C($sp)
/* 1F50 */ lw     $s1, 0x40($sp)
/* 1F54 */ lw     $s2, 0x44($sp)
/* 1F58 */ lw     $s3, 0x48($sp)
/* 1F5C */ lw     $s4, 0x4C($sp)
/* 1F60 */ lw     $s5, 0x50($sp)
/* 1F64 */ lw     $s6, 0x54($sp)
/* 1F68 */ lw     $s7, 0x58($sp)
/* 1F6C */ lw     $fp, 0x60($sp)
/* 1F70 */ jr     $ra
/* 1F74 */ addiu  $sp, $sp, 0x180

# returns the alpha inside the visible part of the swing, else 0
glabel sword_trailAlpha
/* 1F78 */ lui    $gp, 0x0
/* 1F7C */ ori    $gp, $gp, 0x0
/* 1F80 */ nop
/* 1F84 */ sw     $a2, 0x8($sp)
/* 1F88 */ sw     $a3, 0xC($sp)
/* 1F8C */ c.lt.s $f14, $f12
/* 1F90 */ lwc1   $f4, 0x8($sp)
/* 1F94 */ bc1fl  .L1FB8
/* 1F98 */ mtc1   $zero, $f0
/* 1F9C */ c.lt.s $f12, $f4
/* 1FA0 */ nop
/* 1FA4 */ bc1fl  .L1FB8
/* 1FA8 */ mtc1   $zero, $f0
/* 1FAC */ jr     $ra
/* 1FB0 */ lwc1   $f0, 0xC($sp)
/* 1FB4 */ mtc1   $zero, $f0
.L1FB8:
/* 1FB8 */ nop
/* 1FBC */ jr     $ra
/* 1FC0 */ nop

# turns the ring buffer of points into vertices and draws the textured ribbon
glabel sword_drawTrail
/* 1FC4 */ lui    $gp, 0x0
/* 1FC8 */ ori    $gp, $gp, 0x0
/* 1FCC */ nop
/* 1FD0 */ addiu  $sp, $sp, -0x318
/* 1FD4 */ sw     $s4, 0x44($sp)
/* 1FD8 */ sw     $s0, 0x34($sp)
/* 1FDC */ or     $s0, $a1, $zero
/* 1FE0 */ or     $s4, $a0, $zero
/* 1FE4 */ sw     $ra, 0x4C($sp)
/* 1FE8 */ sw     $gp, 0x48($sp)
/* 1FEC */ sw     $s3, 0x40($sp)
/* 1FF0 */ sw     $s2, 0x3C($sp)
/* 1FF4 */ sw     $s1, 0x38($sp)
/* 1FF8 */ sdc1   $f22, 0x28($sp)
/* 1FFC */ sdc1   $f20, 0x20($sp)
/* 2000 */ sw     $a2, 0x320($sp)
/* 2004 */ sw     $a3, 0x324($sp)
/* 2008 */ lw     $t6, 0x320($sp)
/* 200C */ lw     $t7, 0x0($t6)
/* 2010 */ sh     $zero, 0x88($sp)
/* 2014 */ sw     $t7, 0x308($sp)
/* 2018 */ lh     $t8, 0x88($s0)
/* 201C */ slti   $at, $t8, 0x5
/* 2020 */ bnel   $at, $zero, .L2558
/* 2024 */ lh     $t9, 0x88($sp)
/* 2028 */ lbu    $t9, 0x85($s0)
/* 202C */ lh     $a2, 0x76($s0)
/* 2030 */ lwc1   $f4, 0x18($s4)
/* 2034 */ sll    $t2, $t9, 2
/* 2038 */ addu   $v0, $s0, $t2
/* 203C */ lwc1   $f6, 0x20($s4)
/* 2040 */ lw     $s1, 0x0($v0)
/* 2044 */ lw     $s3, 0x8($v0)
/* 2048 */ lui    $at, 0x42C8
/* 204C */ sw     $a2, 0x64($sp)
/* 2050 */ mtc1   $at, $f0
/* 2054 */ lh     $a3, 0x78($s0)
/* 2058 */ lui    $at, 0x437F
/* 205C */ sub.s  $f20, $f4, $f0
/* 2060 */ beq    $a2, $a3, .L21A0
/* 2064 */ sub.s  $f22, $f6, $f0
/* 2068 */ mtc1   $at, $f18
/* 206C */ addiu  $s2, $zero, 0x24
/* 2070 */ sll    $v1, $a2, 3
.L2074:
/* 2074 */ addu   $v1, $v1, $a2
/* 2078 */ andi   $t4, $a2, 0x1
/* 207C */ bnez   $t4, .L2134
/* 2080 */ sll    $v1, $v1, 2
/* 2084 */ lh     $t5, 0x80($s0)
/* 2088 */ addiu  $a3, $a2, 0x1
/* 208C */ slt    $at, $a3, $t5
/* 2090 */ bnez   $at, .L209C
/* 2094 */ nop
/* 2098 */ or     $a3, $zero, $zero
.L209C:
/* 209C */ multu  $a3, $s2
/* 20A0 */ lw     $a1, 0x10($s0)
/* 20A4 */ lui    $at, 0x3F00
/* 20A8 */ addu   $v0, $a1, $v1
/* 20AC */ lwc1   $f4, 0x10($v0)
/* 20B0 */ lwc1   $f16, 0xC($v0)
/* 20B4 */ mflo   $t6
/* 20B8 */ addu   $a0, $a1, $t6
/* 20BC */ lwc1   $f10, 0x10($a0)
/* 20C0 */ lh     $t7, 0x1C($a0)
/* 20C4 */ lwc1   $f8, 0xC($a0)
/* 20C8 */ sub.s  $f12, $f10, $f4
/* 20CC */ mtc1   $t7, $f10
/* 20D0 */ lwc1   $f6, 0x14($a0)
/* 20D4 */ sub.s  $f2, $f8, $f16
/* 20D8 */ lwc1   $f8, 0x14($v0)
/* 20DC */ cvt.s.w $f4, $f10
/* 20E0 */ sub.s  $f14, $f6, $f8
/* 20E4 */ mtc1   $at, $f8
/* 20E8 */ sub.s  $f6, $f18, $f4
/* 20EC */ div.s  $f0, $f6, $f18
/* 20F0 */ mul.s  $f0, $f0, $f8
/* 20F4 */ nop
/* 20F8 */ mul.s  $f2, $f2, $f0
/* 20FC */ add.s  $f10, $f16, $f2
/* 2100 */ mul.s  $f12, $f12, $f0
/* 2104 */ swc1   $f10, 0x0($v0)
/* 2108 */ lw     $t8, 0x10($s0)
/* 210C */ mul.s  $f14, $f14, $f0
/* 2110 */ addu   $v0, $t8, $v1
/* 2114 */ lwc1   $f4, 0x10($v0)
/* 2118 */ add.s  $f6, $f4, $f12
/* 211C */ swc1   $f6, 0x4($v0)
/* 2120 */ lw     $t9, 0x10($s0)
/* 2124 */ addu   $v0, $t9, $v1
/* 2128 */ lwc1   $f8, 0x14($v0)
/* 212C */ add.s  $f10, $f8, $f14
/* 2130 */ swc1   $f10, 0x8($v0)
.L2134:
/* 2134 */ lw     $t2, 0x10($s0)
/* 2138 */ addiu  $a2, $a2, 0x1
/* 213C */ addu   $v0, $t2, $v1
/* 2140 */ lwc1   $f4, 0x0($v0)
/* 2144 */ sub.s  $f6, $f4, $f20
/* 2148 */ swc1   $f6, 0x0($v0)
/* 214C */ lw     $t3, 0x10($s0)
/* 2150 */ lwc1   $f10, 0x1C($s4)
/* 2154 */ addu   $v0, $t3, $v1
/* 2158 */ lwc1   $f8, 0x4($v0)
/* 215C */ sub.s  $f4, $f8, $f10
/* 2160 */ swc1   $f4, 0x4($v0)
/* 2164 */ lw     $t4, 0x10($s0)
/* 2168 */ addu   $v0, $t4, $v1
/* 216C */ lwc1   $f6, 0x8($v0)
/* 2170 */ sub.s  $f8, $f6, $f22
/* 2174 */ swc1   $f8, 0x8($v0)
/* 2178 */ lh     $t5, 0x80($s0)
/* 217C */ slt    $at, $a2, $t5
/* 2180 */ bnel   $at, $zero, .L2190
/* 2184 */ lh     $a3, 0x78($s0)
/* 2188 */ or     $a2, $zero, $zero
/* 218C */ lh     $a3, 0x78($s0)
.L2190:
/* 2190 */ bnel   $a2, $a3, .L2074
/* 2194 */ sll    $v1, $a2, 3
/* 2198 */ lh     $t6, 0x76($s0)
/* 219C */ sw     $t6, 0x64($sp)
.L21A0:
/* 21A0 */ lw     $t9, GOT_text($gp)
/* 21A4 */ lw     $a0, 0x10($s0)
/* 21A8 */ lh     $a1, 0x80($s0)
/* 21AC */ addiu  $t7, $sp, 0x1B8
/* 21B0 */ addiu  $t8, $sp, 0x8C
/* 21B4 */ addiu  $t9, $t9, %lo(sword_trailTexCoords)
/* 21B8 */ addiu  $s2, $zero, 0x24
/* 21BC */ sw     $t8, 0x14($sp)
/* 21C0 */ sw     $t7, 0x10($sp)
/* 21C4 */ jalr   $t9
/* 21C8 */ lw     $a2, 0x64($sp)
/* 21CC */ lh     $a2, 0x76($s0)
/* 21D0 */ lh     $t9, 0x78($s0)
/* 21D4 */ lw     $gp, 0x48($sp)
/* 21D8 */ or     $v0, $s1, $zero
/* 21DC */ beq    $a2, $t9, .L22C4
/* 21E0 */ addiu  $a3, $zero, 0xFF
/* 21E4 */ lui    $at, 0x41A0
/* 21E8 */ mtc1   $at, $f0
/* 21EC */ addiu  $a0, $sp, 0x1B8
/* 21F0 */ addiu  $a1, $sp, 0x8C
.L21F4:
/* 21F4 */ multu  $a2, $s2
/* 21F8 */ lw     $t2, 0x10($s0)
/* 21FC */ addiu  $a2, $a2, 0x1
/* 2200 */ addiu  $v0, $v0, 0x10
/* 2204 */ addiu  $a0, $a0, 0x2
/* 2208 */ addiu  $a1, $a1, 0x2
/* 220C */ mflo   $v1
/* 2210 */ addu   $t3, $t2, $v1
/* 2214 */ lwc1   $f10, 0x0($t3)
/* 2218 */ mul.s  $f4, $f10, $f0
/* 221C */ trunc.w.s $f6, $f4
/* 2220 */ mfc1   $t5, $f6
/* 2224 */ nop
/* 2228 */ sh     $t5, -0x10($v0)
/* 222C */ lw     $t6, 0x10($s0)
/* 2230 */ addu   $t7, $t6, $v1
/* 2234 */ lwc1   $f8, 0x4($t7)
/* 2238 */ mul.s  $f10, $f8, $f0
/* 223C */ trunc.w.s $f4, $f10
/* 2240 */ mfc1   $t9, $f4
/* 2244 */ nop
/* 2248 */ sh     $t9, -0xE($v0)
/* 224C */ lw     $t2, 0x10($s0)
/* 2250 */ addu   $t3, $t2, $v1
/* 2254 */ lwc1   $f6, 0x8($t3)
/* 2258 */ mul.s  $f8, $f6, $f0
/* 225C */ trunc.w.s $f10, $f8
/* 2260 */ mfc1   $t5, $f10
/* 2264 */ nop
/* 2268 */ sh     $t5, -0xC($v0)
/* 226C */ lh     $t6, 0x7A($s0)
/* 2270 */ sb     $t6, -0x4($v0)
/* 2274 */ lh     $t7, 0x7C($s0)
/* 2278 */ sb     $t7, -0x3($v0)
/* 227C */ lh     $t8, 0x7E($s0)
/* 2280 */ sb     $t8, -0x2($v0)
/* 2284 */ lw     $t9, 0x10($s0)
/* 2288 */ addu   $t2, $t9, $v1
/* 228C */ lh     $t3, 0x1C($t2)
/* 2290 */ sb     $t3, -0x1($v0)
/* 2294 */ lh     $t4, -0x2($a0)
/* 2298 */ sh     $t4, -0x8($v0)
/* 229C */ lh     $t5, -0x2($a1)
/* 22A0 */ sh     $t5, -0x6($v0)
/* 22A4 */ lh     $t6, 0x80($s0)
/* 22A8 */ slt    $at, $a2, $t6
/* 22AC */ bnel   $at, $zero, .L22BC
/* 22B0 */ lh     $t7, 0x78($s0)
/* 22B4 */ or     $a2, $zero, $zero
/* 22B8 */ lh     $t7, 0x78($s0)
.L22BC:
/* 22BC */ bne    $a2, $t7, .L21F4
/* 22C0 */ nop
.L22C4:
/* 22C4 */ addiu  $t9, $zero, 0xFF
/* 22C8 */ sw     $t9, 0x10($sp)
/* 22CC */ lw     $t9, GOT_dlSetPrimColour($gp)
/* 22D0 */ addiu  $t8, $zero, 0x1
/* 22D4 */ sh     $t8, 0x88($sp)
/* 22D8 */ addiu  $a0, $sp, 0x308
/* 22DC */ addiu  $a1, $zero, 0xFF
/* 22E0 */ jalr   $t9
/* 22E4 */ addiu  $a2, $zero, 0xFF
/* 22E8 */ lw     $gp, 0x48($sp)
/* 22EC */ lb     $t3, 0x8F($s0)
/* 22F0 */ lui    $t2, 0x4
/* 22F4 */ lw     $t5, GOT_bss($gp)
/* 22F8 */ sw     $t2, 0x68($s0)
/* 22FC */ sll    $t4, $t3, 2
/* 2300 */ addiu  $t5, $t5, %lo(bss_0)
/* 2304 */ lw     $t9, GOT_texSetup($gp)
/* 2308 */ addu   $t6, $t4, $t5
/* 230C */ lw     $a1, 0x0($t6)
/* 2310 */ lui    $a3, 0x8000
/* 2314 */ addiu  $t7, $zero, 0x1
/* 2318 */ sw     $t7, 0x18($sp)
/* 231C */ ori    $a3, $a3, 0x13
/* 2320 */ sw     $zero, 0x14($sp)
/* 2324 */ sw     $zero, 0x10($sp)
/* 2328 */ addiu  $a0, $sp, 0x308
/* 232C */ jalr   $t9
/* 2330 */ or     $a2, $zero, $zero
/* 2334 */ lw     $gp, 0x48($sp)
/* 2338 */ addiu  $a0, $sp, 0x308
/* 233C */ or     $a1, $zero, $zero
/* 2340 */ lw     $t9, GOT_dlSetEnvColour($gp)
/* 2344 */ or     $a2, $zero, $zero
/* 2348 */ or     $a3, $zero, $zero
/* 234C */ jalr   $t9
/* 2350 */ sw     $zero, 0x10($sp)
/* 2354 */ lw     $gp, 0x48($sp)
/* 2358 */ swc1   $f20, 0x2F0($sp)
/* 235C */ lwc1   $f4, 0x1C($s4)
/* 2360 */ lw     $at, GOT_ro($gp)
/* 2364 */ lw     $t9, GOT_camPushTransform($gp)
/* 2368 */ mtc1   $zero, $f8
/* 236C */ lwc1   $f6, %lo(ro_4)($at)
/* 2370 */ swc1   $f22, 0x2F8($sp)
/* 2374 */ sh     $zero, 0x2E4($sp)
/* 2378 */ sh     $zero, 0x2E6($sp)
/* 237C */ sh     $zero, 0x2E8($sp)
/* 2380 */ sw     $zero, 0x14($sp)
/* 2384 */ addiu  $a0, $sp, 0x308
/* 2388 */ lw     $a1, 0x324($sp)
/* 238C */ addiu  $a2, $sp, 0x2E4
/* 2390 */ lui    $a3, 0x3F80
/* 2394 */ swc1   $f4, 0x2F4($sp)
/* 2398 */ swc1   $f6, 0x2EC($sp)
/* 239C */ jalr   $t9
/* 23A0 */ swc1   $f8, 0x10($sp)
/* 23A4 */ lh     $t8, 0x88($s0)
/* 23A8 */ lw     $gp, 0x48($sp)
/* 23AC */ lh     $a2, 0x76($s0)
/* 23B0 */ addiu  $t9, $t8, -0x2
/* 23B4 */ sll    $t2, $t9, 4
/* 23B8 */ addu   $t1, $t2, $s1
/* 23BC */ sltu   $at, $s1, $t1
/* 23C0 */ beql   $at, $zero, .L24D4
/* 23C4 */ lh     $t9, 0x78($s0)
/* 23C8 */ lbu    $v0, 0xF($s1)
.L23CC:
/* 23CC */ lw     $t7, 0x308($sp)
/* 23D0 */ lui    $t9, 0x100
/* 23D4 */ sltu   $t3, $zero, $v0
/* 23D8 */ bnez   $t3, .L240C
/* 23DC */ or     $v0, $t3, $zero
/* 23E0 */ lbu    $v0, 0x1F($s1)
/* 23E4 */ sltu   $t4, $zero, $v0
/* 23E8 */ bnez   $t4, .L240C
/* 23EC */ or     $v0, $t4, $zero
/* 23F0 */ lbu    $v0, 0x2F($s1)
/* 23F4 */ sltu   $t5, $zero, $v0
/* 23F8 */ bnez   $t5, .L240C
/* 23FC */ or     $v0, $t5, $zero
/* 2400 */ lbu    $v0, 0x3F($s1)
/* 2404 */ sltu   $t6, $zero, $v0
/* 2408 */ or     $v0, $t6, $zero
.L240C:
/* 240C */ beqz   $v0, .L242C
/* 2410 */ addiu  $t8, $t7, 0x8
/* 2414 */ sw     $t8, 0x308($sp)
/* 2418 */ lui    $at, 0x8000
/* 241C */ addu   $t2, $s1, $at
/* 2420 */ ori    $t9, $t9, 0x4008
/* 2424 */ sw     $t9, 0x0($t7)
/* 2428 */ sw     $t2, 0x4($t7)
.L242C:
/* 242C */ lh     $v1, 0x80($s0)
/* 2430 */ addiu  $t0, $a2, 0x2
/* 2434 */ or     $a3, $t0, $zero
/* 2438 */ slt    $at, $t0, $v1
/* 243C */ bnez   $at, .L2448
/* 2440 */ nop
/* 2444 */ or     $a3, $zero, $zero
.L2448:
/* 2448 */ beql   $v0, $zero, .L24AC
/* 244C */ slt    $at, $t0, $v1
/* 2450 */ multu  $a2, $s2
/* 2454 */ lw     $a1, 0x10($s0)
/* 2458 */ addiu  $a0, $sp, 0x308
/* 245C */ mflo   $t3
/* 2460 */ addu   $t4, $a1, $t3
/* 2464 */ lh     $t5, 0x1E($t4)
/* 2468 */ multu  $a3, $s2
/* 246C */ mflo   $t6
/* 2470 */ addu   $t7, $a1, $t6
/* 2474 */ lh     $t8, 0x1E($t7)
/* 2478 */ or     $a1, $s3, $zero
/* 247C */ bnel   $t5, $t8, .L24AC
/* 2480 */ slt    $at, $t0, $v1
/* 2484 */ lw     $t9, GOT_dlTriangles($gp)
/* 2488 */ addiu  $a2, $zero, 0x2
/* 248C */ sw     $t0, 0x60($sp)
/* 2490 */ jalr   $t9
/* 2494 */ sw     $t1, 0x310($sp)
/* 2498 */ lw     $gp, 0x48($sp)
/* 249C */ lw     $t0, 0x60($sp)
/* 24A0 */ lw     $t1, 0x310($sp)
/* 24A4 */ lh     $v1, 0x80($s0)
/* 24A8 */ slt    $at, $t0, $v1
.L24AC:
/* 24AC */ addiu  $s1, $s1, 0x20
/* 24B0 */ addiu  $s3, $s3, 0x20
/* 24B4 */ bnez   $at, .L24C0
/* 24B8 */ or     $a2, $t0, $zero
/* 24BC */ or     $a2, $zero, $zero
.L24C0:
/* 24C0 */ sltu   $at, $s1, $t1
/* 24C4 */ bnel   $at, $zero, .L23CC
/* 24C8 */ lbu    $v0, 0xF($s1)
/* 24CC */ lh     $a2, 0x76($s0)
/* 24D0 */ lh     $t9, 0x78($s0)
.L24D4:
/* 24D4 */ beql   $a2, $t9, .L254C
/* 24D8 */ lbu    $t5, 0x85($s0)
.L24DC:
/* 24DC */ multu  $a2, $s2
/* 24E0 */ lw     $t2, 0x10($s0)
/* 24E4 */ addiu  $a2, $a2, 0x1
/* 24E8 */ mflo   $v1
/* 24EC */ addu   $v0, $t2, $v1
/* 24F0 */ lwc1   $f10, 0x0($v0)
/* 24F4 */ add.s  $f4, $f10, $f20
/* 24F8 */ swc1   $f4, 0x0($v0)
/* 24FC */ lw     $t3, 0x10($s0)
/* 2500 */ lwc1   $f8, 0x1C($s4)
/* 2504 */ addu   $v0, $t3, $v1
/* 2508 */ lwc1   $f6, 0x4($v0)
/* 250C */ add.s  $f10, $f6, $f8
/* 2510 */ swc1   $f10, 0x4($v0)
/* 2514 */ lw     $t4, 0x10($s0)
/* 2518 */ addu   $v0, $t4, $v1
/* 251C */ lwc1   $f4, 0x8($v0)
/* 2520 */ add.s  $f6, $f4, $f22
/* 2524 */ swc1   $f6, 0x8($v0)
/* 2528 */ lh     $t6, 0x80($s0)
/* 252C */ slt    $at, $a2, $t6
/* 2530 */ bnel   $at, $zero, .L2540
/* 2534 */ lh     $t7, 0x78($s0)
/* 2538 */ or     $a2, $zero, $zero
/* 253C */ lh     $t7, 0x78($s0)
.L2540:
/* 2540 */ bne    $a2, $t7, .L24DC
/* 2544 */ nop
/* 2548 */ lbu    $t5, 0x85($s0)
.L254C:
/* 254C */ xori   $t8, $t5, 0x1
/* 2550 */ sb     $t8, 0x85($s0)
/* 2554 */ lh     $t9, 0x88($sp)
.L2558:
/* 2558 */ beql   $t9, $zero, .L2578
/* 255C */ lw     $t2, 0x308($sp)
/* 2560 */ lw     $t9, GOT_lightSetPrimColour($gp)
/* 2564 */ addiu  $a0, $sp, 0x308
/* 2568 */ jalr   $t9
/* 256C */ nop
/* 2570 */ lw     $gp, 0x48($sp)
/* 2574 */ lw     $t2, 0x308($sp)
.L2578:
/* 2578 */ lw     $t3, 0x320($sp)
/* 257C */ sw     $t2, 0x0($t3)
/* 2580 */ lw     $ra, 0x4C($sp)
/* 2584 */ ldc1   $f20, 0x20($sp)
/* 2588 */ ldc1   $f22, 0x28($sp)
/* 258C */ lw     $s0, 0x34($sp)
/* 2590 */ lw     $s1, 0x38($sp)
/* 2594 */ lw     $s2, 0x3C($sp)
/* 2598 */ lw     $s3, 0x40($sp)
/* 259C */ lw     $s4, 0x44($sp)
/* 25A0 */ jr     $ra
/* 25A4 */ addiu  $sp, $sp, 0x318

# texture coordinates of the trail points: 0 or 0x400 by the side
glabel sword_trailTexCoords
/* 25A8 */ addiu  $sp, $sp, -0x8
/* 25AC */ sw     $s0, 0x4($sp)
/* 25B0 */ or     $s0, $a1, $zero
/* 25B4 */ or     $v0, $zero, $zero
/* 25B8 */ beq    $a2, $a3, .L2638
/* 25BC */ or     $v1, $a2, $zero
/* 25C0 */ addiu  $t4, $zero, 0x400
/* 25C4 */ addiu  $t3, $zero, 0x24
/* 25C8 */ lw     $t1, 0x1C($sp)
/* 25CC */ lw     $a1, 0x18($sp)
.L25D0:
/* 25D0 */ multu  $v1, $t3
/* 25D4 */ sll    $a2, $v0, 1
/* 25D8 */ addiu  $v0, $v0, 0x1
/* 25DC */ addu   $t0, $a1, $a2
/* 25E0 */ addu   $t2, $t1, $a2
/* 25E4 */ slti   $at, $v0, 0x96
/* 25E8 */ addiu  $v1, $v1, 0x1
/* 25EC */ mflo   $t6
/* 25F0 */ addu   $t7, $a0, $t6
/* 25F4 */ lbu    $t8, 0x20($t7)
/* 25F8 */ beql   $t8, $zero, .L2610
/* 25FC */ sh     $zero, 0x0($t0)
/* 2600 */ sh     $zero, 0x0($t0)
/* 2604 */ b      .L2614
/* 2608 */ sh     $t4, 0x0($t2)
/* 260C */ sh     $zero, 0x0($t0)
.L2610:
/* 2610 */ sh     $zero, 0x0($t2)
.L2614:
/* 2614 */ bnel   $at, $zero, .L2624
/* 2618 */ slt    $at, $v1, $s0
/* 261C */ or     $v0, $zero, $zero
/* 2620 */ slt    $at, $v1, $s0
.L2624:
/* 2624 */ bnez   $at, .L2630
/* 2628 */ nop
/* 262C */ or     $v1, $zero, $zero
.L2630:
/* 2630 */ bne    $v1, $a3, .L25D0
/* 2634 */ nop
.L2638:
/* 2638 */ lw     $s0, 0x4($sp)
/* 263C */ jr     $ra
/* 2640 */ addiu  $sp, $sp, 0x8
/* 2644 */ nop
/* 2648 */ nop
/* 264C */ nop

dll_rodata
ro_0:
    .word 0xBE19999A  # -0.15f
ro_4:
    .word 0x3D4CCCCD  # 0.05f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x03ED03EC
data_4:
    .word 0x03E803EC
data_8:
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06790679
    .word 0x06780677
    .word 0x06790679
    .word 0x06790679
    .word 0x00000000
    .word 0x00000000
data_4C:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x01020000
    .word 0x00000000
    .word 0x00000000
data_70:
    .word 0x02050206
    .word 0x02070000
data_78:
    .word 0x00000000
data_7C:
    .word 0x00000000
data_80:
    .word 0x00000008
    .word 0x000000FF
    .word 0x000000BE
    .word 0x00000078
    .word 0x00000008
    .word 0x000000FF
    .word 0x000000FF
    .word 0x00000078
    .word 0x00000008
    .word 0x000000B4
    .word 0x000000F0
    .word 0x000000FF
    .word 0x00000008
    .word 0x000000AA
    .word 0x000000FF
    .word 0x000000AA

dll_bss
bss_0: .space 0x8
bss_8: .space 0x8
