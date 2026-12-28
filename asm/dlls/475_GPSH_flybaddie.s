# DLL 475 (id 0x810A): GPSH_flybaddie (objects: GPSH_flybaddie)
# text 0xA70, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   GPSH_flybaddie_ctor
dll_dtor   GPSH_flybaddie_dtor
dll_export GPSH_flybaddie_setup  # 0
dll_export GPSH_flybaddie_control  # 1
dll_export GPSH_flybaddie_update  # 2
dll_export GPSH_flybaddie_print  # 3
dll_export GPSH_flybaddie_free  # 4
dll_export GPSH_flybaddie_getModelFlags  # 5
dll_export GPSH_flybaddie_getStateSize  # 6
dll_header_end

dll_got
got_import mathRnd, 0x10
got_import D_8008C958, 0x14
got_import gDLL_amsfx, 0x18
got_import curveEvalBSpline, 0x1C
got_import gDLL_partfx, 0x20
got_import objGetHit, 0x24
got_import objFreeObject, 0x28
got_import bitTableSet, 0x2C
got_import objSetModelNo, 0x30
got_import objDrawModel, 0x34
got_import vec3fRotate, 0x38
got_import objGetPlayer, 0x3C
got_import mmAlloc, 0x40
got_import bzero, 0x44
got_import objSetupObject, 0x48
got_import sqrtf, 0x4C
dll_gp_relocs
    .word GPSH_flybaddie_setup
    .word GPSH_flybaddie_control
    .word GPSH_flybaddie_print
    .word GPSH_flybaddie_nextCurvePoint
    .word GPSH_flybaddie_shoot
dll_data_relocs
dll_got_end

dll_text

glabel GPSH_flybaddie_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel GPSH_flybaddie_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel GPSH_flybaddie_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $ra, 0x1C($sp)
/* 002C */ sw     $gp, 0x18($sp)
/* 0030 */ sw     $s0, 0x14($sp)
/* 0034 */ sw     $a1, 0x34($sp)
/* 0038 */ sw     $a2, 0x38($sp)
/* 003C */ lw     $s0, 0xB8($a0)
/* 0040 */ lwc1   $f4, 0xC($a0)
/* 0044 */ lw     $at, GOT_ro($gp)
/* 0048 */ ori    $a1, $zero, 0xFDE8
/* 004C */ swc1   $f4, 0x38($s0)
/* 0050 */ lwc1   $f6, 0x10($a0)
/* 0054 */ swc1   $f6, 0x3C($s0)
/* 0058 */ lwc1   $f8, 0x14($a0)
/* 005C */ swc1   $f8, 0x40($s0)
/* 0060 */ lwc1   $f10, 0xC($a0)
/* 0064 */ swc1   $f10, 0x20($sp)
/* 0068 */ lwc1   $f16, 0x10($a0)
/* 006C */ lwc1   $f4, 0x20($sp)
/* 0070 */ swc1   $f16, 0x24($sp)
/* 0074 */ lwc1   $f18, 0x14($a0)
/* 0078 */ or     $a0, $zero, $zero
/* 007C */ swc1   $f18, 0x28($sp)
/* 0080 */ swc1   $f4, 0x0($s0)
/* 0084 */ lwc1   $f6, 0x24($sp)
/* 0088 */ swc1   $f6, 0x10($s0)
/* 008C */ lwc1   $f8, 0x28($sp)
/* 0090 */ swc1   $f8, 0x20($s0)
/* 0094 */ lwc1   $f10, 0x20($sp)
/* 0098 */ swc1   $f10, 0x4($s0)
/* 009C */ lwc1   $f16, 0x24($sp)
/* 00A0 */ swc1   $f16, 0x14($s0)
/* 00A4 */ lwc1   $f18, 0x28($sp)
/* 00A8 */ swc1   $f18, 0x24($s0)
/* 00AC */ lwc1   $f4, 0x20($sp)
/* 00B0 */ swc1   $f4, 0x8($s0)
/* 00B4 */ lwc1   $f6, 0x24($sp)
/* 00B8 */ swc1   $f6, 0x18($s0)
/* 00BC */ lwc1   $f8, 0x28($sp)
/* 00C0 */ swc1   $f8, 0x28($s0)
/* 00C4 */ lwc1   $f10, 0x20($sp)
/* 00C8 */ swc1   $f10, 0xC($s0)
/* 00CC */ lwc1   $f16, 0x24($sp)
/* 00D0 */ swc1   $f16, 0x1C($s0)
/* 00D4 */ lwc1   $f18, 0x28($sp)
/* 00D8 */ swc1   $f18, 0x2C($s0)
/* 00DC */ lwc1   $f4, %lo(ro_0)($at)
/* 00E0 */ lui    $at, 0x3F80
/* 00E4 */ mtc1   $at, $f6
/* 00E8 */ sb     $zero, 0x51($s0)
/* 00EC */ sb     $zero, 0x50($s0)
/* 00F0 */ swc1   $f4, 0x34($s0)
/* 00F4 */ swc1   $f6, 0x30($s0)
/* 00F8 */ lw     $t9, GOT_mathRnd($gp)
/* 00FC */ jalr   $t9
/* 0100 */ nop
/* 0104 */ lw     $gp, 0x18($sp)
/* 0108 */ addiu  $t6, $zero, 0x2710
/* 010C */ addiu  $t7, $zero, 0x1
/* 0110 */ sh     $v0, 0x48($s0)
/* 0114 */ sh     $t6, 0x4A($s0)
/* 0118 */ sb     $t7, 0x53($s0)
/* 011C */ lw     $t9, GOT_mathRnd($gp)
/* 0120 */ or     $a0, $zero, $zero
/* 0124 */ addiu  $a1, $zero, 0x3E8
/* 0128 */ jalr   $t9
/* 012C */ nop
/* 0130 */ lw     $gp, 0x18($sp)
/* 0134 */ addiu  $t8, $v0, 0x3E8
/* 0138 */ sh     $t8, 0x4C($s0)
/* 013C */ lw     $t9, GOT_mathRnd($gp)
/* 0140 */ or     $a0, $zero, $zero
/* 0144 */ addiu  $a1, $zero, 0x3E8
/* 0148 */ jalr   $t9
/* 014C */ nop
/* 0150 */ lw     $gp, 0x18($sp)
/* 0154 */ sh     $v0, 0x4E($s0)
/* 0158 */ lw     $t9, 0x34($sp)
/* 015C */ lui    $at, 0xC302
/* 0160 */ lh     $v1, 0x1A($t9)
/* 0164 */ bnel   $v1, $zero, .L17C
/* 0168 */ mtc1   $v1, $f10
/* 016C */ mtc1   $at, $f8
/* 0170 */ b      .L188
/* 0174 */ swc1   $f8, 0x44($s0)
/* 0178 */ mtc1   $v1, $f10
.L17C:
/* 017C */ nop
/* 0180 */ cvt.s.w $f16, $f10
/* 0184 */ swc1   $f16, 0x44($s0)
.L188:
/* 0188 */ lw     $ra, 0x1C($sp)
/* 018C */ lw     $s0, 0x14($sp)
/* 0190 */ addiu  $sp, $sp, 0x30
/* 0194 */ jr     $ra
/* 0198 */ nop

# export 1
glabel GPSH_flybaddie_control
/* 019C */ lui    $gp, 0x0
/* 01A0 */ ori    $gp, $gp, 0x0
/* 01A4 */ nop
/* 01A8 */ addiu  $sp, $sp, -0x58
/* 01AC */ sw     $s1, 0x2C($sp)
/* 01B0 */ or     $s1, $a0, $zero
/* 01B4 */ sw     $ra, 0x3C($sp)
/* 01B8 */ sw     $gp, 0x38($sp)
/* 01BC */ sw     $s3, 0x34($sp)
/* 01C0 */ sw     $s2, 0x30($sp)
/* 01C4 */ sw     $s0, 0x28($sp)
/* 01C8 */ lw     $s3, 0xB8($s1)
/* 01CC */ addiu  $s0, $zero, -0x3E7
/* 01D0 */ lh     $v0, 0x4E($s3)
/* 01D4 */ blez   $v0, .L204
/* 01D8 */ nop
/* 01DC */ lw     $at, GOT_D_8008C958($gp)
/* 01E0 */ lwc1   $f4, 0x0($at)
/* 01E4 */ trunc.w.s $f6, $f4
/* 01E8 */ mfc1   $t7, $f6
/* 01EC */ nop
/* 01F0 */ sll    $t8, $t7, 16
/* 01F4 */ sra    $t9, $t8, 16
/* 01F8 */ subu   $t0, $v0, $t9
/* 01FC */ sh     $t0, 0x4E($s3)
/* 0200 */ lh     $v0, 0x4E($s3)
.L204:
/* 0204 */ beql   $s0, $v0, .L254
/* 0208 */ lh     $t4, 0x48($s3)
/* 020C */ bgtzl  $v0, .L254
/* 0210 */ lh     $t4, 0x48($s3)
/* 0214 */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 0218 */ sw     $zero, 0x10($sp)
/* 021C */ sw     $zero, 0x14($sp)
/* 0220 */ lw     $t1, 0x0($t1)
/* 0224 */ sw     $zero, 0x18($sp)
/* 0228 */ or     $a0, $s1, $zero
/* 022C */ lw     $t2, 0x0($t1)
/* 0230 */ addiu  $a1, $zero, 0x72F
/* 0234 */ addiu  $a2, $zero, 0x28
/* 0238 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 023C */ or     $a3, $zero, $zero
/* 0240 */ jalr   $t9
/* 0244 */ nop
/* 0248 */ lw     $gp, 0x38($sp)
/* 024C */ sh     $s0, 0x4E($s3)
/* 0250 */ lh     $t4, 0x48($s3)
.L254:
/* 0254 */ addiu  $v1, $zero, 0xA
/* 0258 */ lh     $t3, 0x0($s1)
/* 025C */ div    $zero, $t4, $v1
/* 0260 */ mflo   $t5
/* 0264 */ sll    $t6, $t5, 16
/* 0268 */ sra    $t7, $t6, 16
/* 026C */ addu   $t8, $t3, $t7
/* 0270 */ sh     $t8, 0x0($s1)
/* 0274 */ lh     $t1, 0x4A($s3)
/* 0278 */ bnez   $v1, .L284
/* 027C */ nop
/* 0280 */ break  7
.L284:
/* 0284 */ addiu  $at, $zero, -0x1
/* 0288 */ bne    $v1, $at, .L29C
/* 028C */ lui    $at, 0x8000
/* 0290 */ bne    $t4, $at, .L29C
/* 0294 */ nop
/* 0298 */ break  6
.L29C:
/* 029C */ div    $zero, $t1, $v1
/* 02A0 */ lh     $t0, 0x2($s1)
/* 02A4 */ mflo   $t2
/* 02A8 */ sll    $t9, $t2, 16
/* 02AC */ sra    $t4, $t9, 16
/* 02B0 */ addu   $t5, $t0, $t4
/* 02B4 */ sh     $t5, 0x2($s1)
/* 02B8 */ lh     $v0, 0x4C($s3)
/* 02BC */ bnez   $v1, .L2C8
/* 02C0 */ nop
/* 02C4 */ break  7
.L2C8:
/* 02C8 */ addiu  $at, $zero, -0x1
/* 02CC */ bne    $v1, $at, .L2E0
/* 02D0 */ lui    $at, 0x8000
/* 02D4 */ bne    $t1, $at, .L2E0
/* 02D8 */ nop
/* 02DC */ break  6
.L2E0:
/* 02E0 */ beqz   $v0, .L308
/* 02E4 */ nop
/* 02E8 */ lw     $at, GOT_D_8008C958($gp)
/* 02EC */ lwc1   $f8, 0x0($at)
/* 02F0 */ trunc.w.s $f10, $f8
/* 02F4 */ mfc1   $t8, $f10
/* 02F8 */ nop
/* 02FC */ subu   $t1, $v0, $t8
/* 0300 */ sh     $t1, 0x4C($s3)
/* 0304 */ lh     $v0, 0x4C($s3)
.L308:
/* 0308 */ bgtzl  $v0, .L34C
/* 030C */ lui    $at, 0x3F80
/* 0310 */ lw     $t9, GOT_text($gp)
/* 0314 */ or     $a0, $s1, $zero
/* 0318 */ addiu  $t9, $t9, %lo(GPSH_flybaddie_shoot)
/* 031C */ jalr   $t9
/* 0320 */ nop
/* 0324 */ lw     $gp, 0x38($sp)
/* 0328 */ or     $a0, $zero, $zero
/* 032C */ addiu  $a1, $zero, 0x3E8
/* 0330 */ lw     $t9, GOT_mathRnd($gp)
/* 0334 */ jalr   $t9
/* 0338 */ nop
/* 033C */ lw     $gp, 0x38($sp)
/* 0340 */ addiu  $t2, $v0, 0x3E8
/* 0344 */ sh     $t2, 0x4C($s3)
/* 0348 */ lui    $at, 0x3F80
.L34C:
/* 034C */ mtc1   $at, $f2
/* 0350 */ lwc1   $f0, 0x30($s3)
/* 0354 */ c.lt.s $f2, $f0
/* 0358 */ nop
/* 035C */ bc1f   .L384
/* 0360 */ nop
/* 0364 */ lw     $t9, GOT_text($gp)
/* 0368 */ sub.s  $f16, $f0, $f2
/* 036C */ or     $a0, $s1, $zero
/* 0370 */ addiu  $t9, $t9, %lo(GPSH_flybaddie_nextCurvePoint)
/* 0374 */ jalr   $t9
/* 0378 */ swc1   $f16, 0x30($s3)
/* 037C */ lw     $gp, 0x38($sp)
/* 0380 */ lwc1   $f0, 0x30($s3)
.L384:
/* 0384 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0388 */ mfc1   $a1, $f0
/* 038C */ or     $a0, $s3, $zero
/* 0390 */ jalr   $t9
/* 0394 */ or     $a2, $zero, $zero
/* 0398 */ lw     $gp, 0x38($sp)
/* 039C */ swc1   $f0, 0xC($s1)
/* 03A0 */ lw     $a1, 0x30($s3)
/* 03A4 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 03A8 */ addiu  $a0, $s3, 0x10
/* 03AC */ or     $a2, $zero, $zero
/* 03B0 */ jalr   $t9
/* 03B4 */ nop
/* 03B8 */ lw     $gp, 0x38($sp)
/* 03BC */ swc1   $f0, 0x10($s1)
/* 03C0 */ lw     $a1, 0x30($s3)
/* 03C4 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 03C8 */ addiu  $a0, $s3, 0x20
/* 03CC */ or     $a2, $zero, $zero
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x38($sp)
/* 03DC */ swc1   $f0, 0x14($s1)
/* 03E0 */ lwc1   $f18, 0x34($s3)
/* 03E4 */ lw     $t9, GOT_data($gp)
/* 03E8 */ lw     $at, GOT_D_8008C958($gp)
/* 03EC */ lw     $s2, GOT_gDLL_partfx($gp)
/* 03F0 */ lbu    $t9, %lo(data_0)($t9)
/* 03F4 */ lwc1   $f10, 0x0($at)
/* 03F8 */ addiu  $t4, $zero, -0x1
/* 03FC */ addiu  $t0, $t9, 0x1
/* 0400 */ mtc1   $t0, $f4
/* 0404 */ or     $a0, $s1, $zero
/* 0408 */ or     $a2, $zero, $zero
/* 040C */ cvt.s.w $f6, $f4
/* 0410 */ lwc1   $f4, 0x30($s3)
/* 0414 */ addiu  $a3, $zero, 0x1
/* 0418 */ mul.s  $f8, $f18, $f6
/* 041C */ nop
/* 0420 */ mul.s  $f16, $f8, $f10
/* 0424 */ add.s  $f18, $f4, $f16
/* 0428 */ swc1   $f18, 0x30($s3)
/* 042C */ lb     $a1, 0xAD($s1)
/* 0430 */ lw     $t5, 0x0($s2)
/* 0434 */ sw     $zero, 0x14($sp)
/* 0438 */ sw     $t4, 0x10($sp)
/* 043C */ lw     $t6, 0x0($t5)
/* 0440 */ addiu  $a1, $a1, 0x286
/* 0444 */ lw     $t9, 0x8($t6)  # gDLL_partfx[1]
/* 0448 */ jalr   $t9
/* 044C */ nop
/* 0450 */ lb     $a1, 0xAD($s1)
/* 0454 */ lw     $t7, 0x0($s2)
/* 0458 */ addiu  $t3, $zero, -0x1
/* 045C */ sw     $t3, 0x10($sp)
/* 0460 */ sw     $zero, 0x14($sp)
/* 0464 */ lw     $t8, 0x0($t7)
/* 0468 */ lw     $gp, 0x38($sp)
/* 046C */ or     $a0, $s1, $zero
/* 0470 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 0474 */ or     $a2, $zero, $zero
/* 0478 */ addiu  $a3, $zero, 0x1
/* 047C */ jalr   $t9
/* 0480 */ addiu  $a1, $a1, 0x286
/* 0484 */ lw     $gp, 0x38($sp)
/* 0488 */ or     $a0, $s1, $zero
/* 048C */ addiu  $a1, $sp, 0x48
/* 0490 */ lw     $t9, GOT_objGetHit($gp)
/* 0494 */ or     $a2, $zero, $zero
/* 0498 */ or     $a3, $zero, $zero
/* 049C */ jalr   $t9
/* 04A0 */ nop
/* 04A4 */ addiu  $at, $zero, 0xF
/* 04A8 */ bne    $v0, $at, .L5A4
/* 04AC */ lw     $gp, 0x38($sp)
/* 04B0 */ lw     $t1, 0x48($sp)
/* 04B4 */ beql   $t1, $zero, .L5A8
/* 04B8 */ lw     $ra, 0x3C($sp)
/* 04BC */ lh     $t2, 0x46($t1)
/* 04C0 */ addiu  $at, $zero, 0x3FC
/* 04C4 */ addiu  $s0, $zero, 0xF
/* 04C8 */ beql   $t2, $at, .L5A8
/* 04CC */ lw     $ra, 0x3C($sp)
.L4D0:
/* 04D0 */ lb     $a1, 0xAD($s1)
/* 04D4 */ lw     $t4, 0x0($s2)
/* 04D8 */ addiu  $t0, $zero, -0x1
/* 04DC */ sw     $t0, 0x10($sp)
/* 04E0 */ sw     $zero, 0x14($sp)
/* 04E4 */ lw     $t5, 0x0($t4)
/* 04E8 */ or     $a0, $s1, $zero
/* 04EC */ or     $a2, $zero, $zero
/* 04F0 */ lw     $t9, 0x8($t5)  # gDLL_partfx[1]
/* 04F4 */ addiu  $a3, $zero, 0x1
/* 04F8 */ addiu  $a1, $a1, 0x286
/* 04FC */ jalr   $t9
/* 0500 */ nop
/* 0504 */ addiu  $s0, $s0, -0x1
/* 0508 */ bnez   $s0, .L4D0
/* 050C */ lw     $gp, 0x38($sp)
/* 0510 */ lbu    $t6, 0x52($s3)
/* 0514 */ lw     $at, GOT_ro($gp)
/* 0518 */ lwc1   $f6, 0x34($s3)
/* 051C */ addiu  $t3, $t6, 0x1
/* 0520 */ sb     $t3, 0x52($s3)
/* 0524 */ lwc1   $f8, %lo(ro_4)($at)
/* 0528 */ andi   $t7, $t3, 0xFF
/* 052C */ slti   $at, $t7, 0x3
/* 0530 */ mul.s  $f10, $f6, $f8
/* 0534 */ bnez   $at, .L58C
/* 0538 */ swc1   $f10, 0x34($s3)
/* 053C */ lw     $t9, GOT_objFreeObject($gp)
/* 0540 */ or     $a0, $s1, $zero
/* 0544 */ jalr   $t9
/* 0548 */ nop
/* 054C */ lw     $gp, 0x38($sp)
/* 0550 */ lw     $v0, GOT_data($gp)
/* 0554 */ addiu  $v0, $v0, %lo(data_0)
/* 0558 */ lbu    $t8, 0x0($v0)
/* 055C */ addiu  $t1, $t8, 0x1
/* 0560 */ andi   $t2, $t1, 0xFF
/* 0564 */ slti   $at, $t2, 0x3
/* 0568 */ bnez   $at, .L5A4
/* 056C */ sb     $t1, 0x0($v0)
/* 0570 */ lw     $t9, GOT_bitTableSet($gp)
/* 0574 */ addiu  $a0, $zero, 0x5A9
/* 0578 */ addiu  $a1, $zero, 0x1
/* 057C */ jalr   $t9
/* 0580 */ nop
/* 0584 */ b      .L5A4
/* 0588 */ lw     $gp, 0x38($sp)
.L58C:
/* 058C */ lw     $t9, GOT_objSetModelNo($gp)
/* 0590 */ lb     $a1, 0xAD($s1)
/* 0594 */ or     $a0, $s1, $zero
/* 0598 */ jalr   $t9
/* 059C */ addiu  $a1, $a1, 0x1
/* 05A0 */ lw     $gp, 0x38($sp)
.L5A4:
/* 05A4 */ lw     $ra, 0x3C($sp)
.L5A8:
/* 05A8 */ lw     $s0, 0x28($sp)
/* 05AC */ lw     $s1, 0x2C($sp)
/* 05B0 */ lw     $s2, 0x30($sp)
/* 05B4 */ lw     $s3, 0x34($sp)
/* 05B8 */ jr     $ra
/* 05BC */ addiu  $sp, $sp, 0x58

# export 2
glabel GPSH_flybaddie_update
/* 05C0 */ sw     $a0, 0x0($sp)
/* 05C4 */ jr     $ra
/* 05C8 */ nop

# export 3
glabel GPSH_flybaddie_print
/* 05CC */ lui    $gp, 0x0
/* 05D0 */ ori    $gp, $gp, 0x0
/* 05D4 */ nop
/* 05D8 */ addiu  $sp, $sp, -0x28
/* 05DC */ sw     $ra, 0x24($sp)
/* 05E0 */ sw     $gp, 0x20($sp)
/* 05E4 */ lb     $t6, 0x3F($sp)
/* 05E8 */ lw     $t7, 0x38($sp)
/* 05EC */ lui    $at, 0x3F80
/* 05F0 */ beql   $t6, $zero, .L614
/* 05F4 */ lw     $ra, 0x24($sp)
/* 05F8 */ lw     $t9, GOT_objDrawModel($gp)
/* 05FC */ mtc1   $at, $f18
/* 0600 */ sw     $t7, 0x10($sp)
/* 0604 */ jalr   $t9
/* 0608 */ swc1   $f18, 0x14($sp)
/* 060C */ lw     $gp, 0x20($sp)
/* 0610 */ lw     $ra, 0x24($sp)
.L614:
/* 0614 */ addiu  $sp, $sp, 0x28
/* 0618 */ jr     $ra
/* 061C */ nop

# export 4
glabel GPSH_flybaddie_free
/* 0620 */ sw     $a0, 0x0($sp)
/* 0624 */ sw     $a1, 0x4($sp)
/* 0628 */ jr     $ra
/* 062C */ nop

# export 5
glabel GPSH_flybaddie_getModelFlags
/* 0630 */ sw     $a0, 0x0($sp)
/* 0634 */ or     $v0, $zero, $zero
/* 0638 */ jr     $ra
/* 063C */ nop

# export 6
glabel GPSH_flybaddie_getStateSize
/* 0640 */ sw     $a0, 0x0($sp)
/* 0644 */ sw     $a1, 0x4($sp)
/* 0648 */ addiu  $v0, $zero, 0x54
/* 064C */ jr     $ra
/* 0650 */ nop

# Shifts the four spline points and adds a new one at a random angle around its centre.
glabel GPSH_flybaddie_nextCurvePoint
/* 0654 */ lui    $gp, 0x0
/* 0658 */ ori    $gp, $gp, 0x0
/* 065C */ nop
/* 0660 */ addiu  $sp, $sp, -0x58
/* 0664 */ mtc1   $zero, $f0
/* 0668 */ sw     $ra, 0x1C($sp)
/* 066C */ sw     $gp, 0x18($sp)
/* 0670 */ lw     $v1, 0xB8($a0)
/* 0674 */ addiu  $a0, $zero, 0x3E8
/* 0678 */ addiu  $a1, $zero, 0x7D0
/* 067C */ lwc1   $f4, 0x4($v1)
/* 0680 */ lwc1   $f6, 0x14($v1)
/* 0684 */ lwc1   $f8, 0x24($v1)
/* 0688 */ swc1   $f4, 0x0($v1)
/* 068C */ swc1   $f6, 0x10($v1)
/* 0690 */ swc1   $f8, 0x20($v1)
/* 0694 */ lwc1   $f10, 0x8($v1)
/* 0698 */ lwc1   $f16, 0x18($v1)
/* 069C */ lwc1   $f18, 0x28($v1)
/* 06A0 */ lwc1   $f4, 0xC($v1)
/* 06A4 */ lwc1   $f6, 0x1C($v1)
/* 06A8 */ lwc1   $f8, 0x2C($v1)
/* 06AC */ swc1   $f10, 0x4($v1)
/* 06B0 */ swc1   $f16, 0x14($v1)
/* 06B4 */ swc1   $f18, 0x24($v1)
/* 06B8 */ swc1   $f4, 0x8($v1)
/* 06BC */ swc1   $f6, 0x18($v1)
/* 06C0 */ swc1   $f8, 0x28($v1)
/* 06C4 */ lw     $t9, GOT_mathRnd($gp)
/* 06C8 */ swc1   $f0, 0x48($sp)
/* 06CC */ swc1   $f0, 0x4C($sp)
/* 06D0 */ lwc1   $f10, 0x44($v1)
/* 06D4 */ sw     $v1, 0x54($sp)
/* 06D8 */ jalr   $t9
/* 06DC */ swc1   $f10, 0x50($sp)
/* 06E0 */ lw     $v1, 0x54($sp)
/* 06E4 */ lw     $gp, 0x18($sp)
/* 06E8 */ lh     $t6, 0x48($v1)
/* 06EC */ lh     $a0, 0x4A($v1)
/* 06F0 */ addu   $t9, $t6, $v0
/* 06F4 */ slti   $at, $a0, 0xFA1
/* 06F8 */ beqz   $at, .L70C
/* 06FC */ sh     $t9, 0x48($v1)
/* 0700 */ lb     $v0, 0x53($v1)
/* 0704 */ addiu  $at, $zero, -0x1
/* 0708 */ beq    $v0, $at, .L724
.L70C:
/* 070C */ slti   $at, $a0, 0x6D60
/* 0710 */ bnez   $at, .L72C
/* 0714 */ nop
/* 0718 */ lb     $v0, 0x53($v1)
/* 071C */ addiu  $at, $zero, 0x1
/* 0720 */ bne    $v0, $at, .L72C
.L724:
/* 0724 */ negu   $t0, $v0
/* 0728 */ sb     $t0, 0x53($v1)
.L72C:
/* 072C */ lw     $t9, GOT_mathRnd($gp)
/* 0730 */ addiu  $a0, $zero, 0x7D0
/* 0734 */ addiu  $a1, $zero, 0xBB8
/* 0738 */ jalr   $t9
/* 073C */ sw     $v1, 0x54($sp)
/* 0740 */ lw     $v1, 0x54($sp)
/* 0744 */ sll    $t1, $v0, 16
/* 0748 */ sra    $t2, $t1, 16
/* 074C */ lb     $t3, 0x53($v1)
/* 0750 */ lh     $t5, 0x4A($v1)
/* 0754 */ lw     $gp, 0x18($sp)
/* 0758 */ multu  $t2, $t3
/* 075C */ mtc1   $zero, $f0
/* 0760 */ lui    $at, 0x3F80
/* 0764 */ mtc1   $at, $f16
/* 0768 */ addiu  $a0, $sp, 0x30
/* 076C */ addiu  $a1, $sp, 0x48
/* 0770 */ mflo   $t4
/* 0774 */ addu   $t7, $t5, $t4
/* 0778 */ sh     $t7, 0x4A($v1)
/* 077C */ sh     $zero, 0x34($sp)
/* 0780 */ swc1   $f0, 0x3C($sp)
/* 0784 */ swc1   $f0, 0x40($sp)
/* 0788 */ swc1   $f0, 0x44($sp)
/* 078C */ swc1   $f16, 0x38($sp)
/* 0790 */ lh     $t6, 0x4A($v1)
/* 0794 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0798 */ sh     $t6, 0x32($sp)
/* 079C */ lh     $t8, 0x48($v1)
/* 07A0 */ jalr   $t9
/* 07A4 */ sh     $t8, 0x30($sp)
/* 07A8 */ lw     $v1, 0x54($sp)
/* 07AC */ lwc1   $f18, 0x48($sp)
/* 07B0 */ lui    $at, 0x41A0
/* 07B4 */ lwc1   $f4, 0x38($v1)
/* 07B8 */ mtc1   $at, $f10
/* 07BC */ lwc1   $f8, 0x3C($v1)
/* 07C0 */ add.s  $f6, $f18, $f4
/* 07C4 */ lw     $gp, 0x18($sp)
/* 07C8 */ add.s  $f16, $f8, $f10
/* 07CC */ swc1   $f6, 0xC($v1)
/* 07D0 */ lwc1   $f18, 0x4C($sp)
/* 07D4 */ lwc1   $f8, 0x40($v1)
/* 07D8 */ add.s  $f4, $f18, $f16
/* 07DC */ swc1   $f4, 0x1C($v1)
/* 07E0 */ lwc1   $f6, 0x50($sp)
/* 07E4 */ add.s  $f10, $f6, $f8
/* 07E8 */ swc1   $f10, 0x2C($v1)
/* 07EC */ lw     $ra, 0x1C($sp)
/* 07F0 */ jr     $ra
/* 07F4 */ addiu  $sp, $sp, 0x58

# Creates a projectile that flies to 20 above the player's position.
glabel GPSH_flybaddie_shoot
/* 07F8 */ lui    $gp, 0x0
/* 07FC */ ori    $gp, $gp, 0x0
/* 0800 */ nop
/* 0804 */ addiu  $sp, $sp, -0x50
/* 0808 */ sw     $s1, 0x2C($sp)
/* 080C */ or     $s1, $a0, $zero
/* 0810 */ sw     $ra, 0x34($sp)
/* 0814 */ sw     $gp, 0x30($sp)
/* 0818 */ sw     $s0, 0x28($sp)
/* 081C */ lw     $t9, GOT_objGetPlayer($gp)
/* 0820 */ jalr   $t9
/* 0824 */ nop
/* 0828 */ sw     $v0, 0x44($sp)
/* 082C */ lw     $gp, 0x30($sp)
/* 0830 */ lwc1   $f4, 0xC($s1)
/* 0834 */ lwc1   $f6, 0x10($s1)
/* 0838 */ lwc1   $f8, 0x14($s1)
/* 083C */ swc1   $f4, 0x18($s1)
/* 0840 */ swc1   $f6, 0x1C($s1)
/* 0844 */ swc1   $f8, 0x20($s1)
/* 0848 */ lw     $t9, GOT_mmAlloc($gp)
/* 084C */ addiu  $a0, $zero, 0x24
/* 0850 */ addiu  $a1, $zero, 0xE
/* 0854 */ jalr   $t9
/* 0858 */ or     $a2, $zero, $zero
/* 085C */ lw     $gp, 0x30($sp)
/* 0860 */ or     $s0, $v0, $zero
/* 0864 */ or     $a0, $v0, $zero
/* 0868 */ lw     $t9, GOT_bzero($gp)
/* 086C */ addiu  $a1, $zero, 0x24
/* 0870 */ jalr   $t9
/* 0874 */ nop
/* 0878 */ lw     $gp, 0x30($sp)
/* 087C */ addiu  $v0, $zero, 0xFF
/* 0880 */ addiu  $t6, $zero, 0x2
/* 0884 */ addiu  $t7, $zero, 0x1
/* 0888 */ sb     $t6, 0x4($s0)
/* 088C */ sb     $t7, 0x5($s0)
/* 0890 */ sb     $v0, 0x6($s0)
/* 0894 */ sb     $v0, 0x7($s0)
/* 0898 */ lwc1   $f10, 0xC($s1)
/* 089C */ or     $a0, $s0, $zero
/* 08A0 */ addiu  $a1, $zero, 0x1
/* 08A4 */ swc1   $f10, 0x8($s0)
/* 08A8 */ lwc1   $f16, 0x10($s1)
/* 08AC */ addiu  $a2, $zero, -0x1
/* 08B0 */ addiu  $a3, $zero, -0x1
/* 08B4 */ swc1   $f16, 0xC($s0)
/* 08B8 */ lwc1   $f18, 0x14($s1)
/* 08BC */ swc1   $f18, 0x10($s0)
/* 08C0 */ lw     $t9, GOT_objSetupObject($gp)
/* 08C4 */ sw     $zero, 0x10($sp)
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lw     $gp, 0x30($sp)
/* 08D4 */ beqz   $v0, .LA54
/* 08D8 */ or     $a0, $v0, $zero
/* 08DC */ lh     $t8, 0x6($v0)
/* 08E0 */ lw     $v1, 0x44($sp)
/* 08E4 */ lui    $at, 0x41A0
/* 08E8 */ ori    $t9, $t8, 0x2000
/* 08EC */ sh     $t9, 0x6($v0)
/* 08F0 */ lwc1   $f6, 0xC($s1)
/* 08F4 */ lwc1   $f4, 0xC($v1)
/* 08F8 */ mtc1   $at, $f16
/* 08FC */ sub.s  $f8, $f4, $f6
/* 0900 */ swc1   $f8, 0x38($sp)
/* 0904 */ lwc1   $f10, 0x10($v1)
/* 0908 */ lwc1   $f4, 0x10($s1)
/* 090C */ add.s  $f18, $f10, $f16
/* 0910 */ sub.s  $f6, $f18, $f4
/* 0914 */ lwc1   $f4, 0x38($sp)
/* 0918 */ swc1   $f6, 0x3C($sp)
/* 091C */ lwc1   $f10, 0x14($s1)
/* 0920 */ lwc1   $f8, 0x14($v1)
/* 0924 */ mul.s  $f18, $f6, $f6
/* 0928 */ sub.s  $f16, $f8, $f10
/* 092C */ mul.s  $f8, $f4, $f4
/* 0930 */ mtc1   $zero, $f4
/* 0934 */ swc1   $f16, 0x40($sp)
/* 0938 */ lwc1   $f16, 0x40($sp)
/* 093C */ mul.s  $f6, $f16, $f16
/* 0940 */ add.s  $f10, $f8, $f18
/* 0944 */ add.s  $f12, $f6, $f10
/* 0948 */ c.eq.s $f12, $f4
/* 094C */ nop
/* 0950 */ bc1tl  .L998
/* 0954 */ lui    $at, 0x4120
/* 0958 */ lw     $t9, GOT_sqrtf($gp)
/* 095C */ sw     $v0, 0x48($sp)
/* 0960 */ jalr   $t9
/* 0964 */ nop
/* 0968 */ lwc1   $f8, 0x38($sp)
/* 096C */ lwc1   $f16, 0x3C($sp)
/* 0970 */ lwc1   $f10, 0x40($sp)
/* 0974 */ div.s  $f18, $f8, $f0
/* 0978 */ lw     $gp, 0x30($sp)
/* 097C */ lw     $a0, 0x48($sp)
/* 0980 */ div.s  $f6, $f16, $f0
/* 0984 */ swc1   $f18, 0x38($sp)
/* 0988 */ div.s  $f4, $f10, $f0
/* 098C */ swc1   $f6, 0x3C($sp)
/* 0990 */ swc1   $f4, 0x40($sp)
/* 0994 */ lui    $at, 0x4120
.L998:
/* 0998 */ mtc1   $at, $f0
/* 099C */ lwc1   $f18, 0x38($sp)
/* 09A0 */ lwc1   $f8, 0xC($a0)
/* 09A4 */ lwc1   $f10, 0x10($a0)
/* 09A8 */ mul.s  $f16, $f18, $f0
/* 09AC */ lw     $t1, GOT_gDLL_amsfx($gp)
/* 09B0 */ addiu  $t0, $zero, 0xBE
/* 09B4 */ addiu  $a1, $zero, 0x730
/* 09B8 */ addiu  $a2, $zero, 0x50
/* 09BC */ or     $a3, $zero, $zero
/* 09C0 */ add.s  $f6, $f8, $f16
/* 09C4 */ lwc1   $f16, 0x14($a0)
/* 09C8 */ swc1   $f6, 0xC($a0)
/* 09CC */ lwc1   $f4, 0x3C($sp)
/* 09D0 */ mul.s  $f18, $f4, $f0
/* 09D4 */ add.s  $f8, $f10, $f18
/* 09D8 */ swc1   $f8, 0x10($a0)
/* 09DC */ lwc1   $f6, 0x40($sp)
/* 09E0 */ mul.s  $f4, $f6, $f0
/* 09E4 */ add.s  $f10, $f16, $f4
/* 09E8 */ swc1   $f10, 0x14($a0)
/* 09EC */ lwc1   $f18, 0x38($sp)
/* 09F0 */ add.s  $f8, $f18, $f18
/* 09F4 */ lwc1   $f18, 0xC($a0)
/* 09F8 */ swc1   $f8, 0x24($a0)
/* 09FC */ lwc1   $f6, 0x3C($sp)
/* 0A00 */ lwc1   $f8, 0x10($a0)
/* 0A04 */ add.s  $f16, $f6, $f6
/* 0A08 */ lwc1   $f6, 0x14($a0)
/* 0A0C */ swc1   $f16, 0x28($a0)
/* 0A10 */ lwc1   $f4, 0x40($sp)
/* 0A14 */ sw     $t0, 0xDC($a0)
/* 0A18 */ sw     $zero, 0xE0($a0)
/* 0A1C */ add.s  $f10, $f4, $f4
/* 0A20 */ swc1   $f18, 0x18($a0)
/* 0A24 */ swc1   $f8, 0x1C($a0)
/* 0A28 */ swc1   $f6, 0x20($a0)
/* 0A2C */ swc1   $f10, 0x2C($a0)
/* 0A30 */ lw     $t1, 0x0($t1)
/* 0A34 */ sw     $zero, 0x18($sp)
/* 0A38 */ sw     $zero, 0x14($sp)
/* 0A3C */ sw     $zero, 0x10($sp)
/* 0A40 */ lw     $t2, 0x0($t1)
/* 0A44 */ lw     $t9, 0xC($t2)  # gDLL_amsfx[2]
/* 0A48 */ jalr   $t9
/* 0A4C */ nop
/* 0A50 */ lw     $gp, 0x30($sp)
.LA54:
/* 0A54 */ lw     $ra, 0x34($sp)
/* 0A58 */ lw     $s0, 0x28($sp)
/* 0A5C */ lw     $s1, 0x2C($sp)
/* 0A60 */ jr     $ra
/* 0A64 */ addiu  $sp, $sp, 0x50
/* 0A68 */ nop
/* 0A6C */ nop

dll_rodata
ro_0:
    .word 0x3BB43958  # 0.0055f
ro_4:
    .word 0x3F99999A  # 1.2f
    .word 0x00000000
    .word 0x00000000

dll_data
data_0:
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
    .word 0x00000000
