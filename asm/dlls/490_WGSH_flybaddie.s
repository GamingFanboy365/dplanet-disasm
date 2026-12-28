# DLL 490 (id 0x8119): WGSH_flybaddie (objects: WGSH_flybaddie)
# text 0xAF0, rodata 0x10, data 0x10, bss 0x0
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   WGSH_flybaddie_ctor
dll_dtor   WGSH_flybaddie_dtor
dll_export WGSH_flybaddie_setup  # 0
dll_export WGSH_flybaddie_control  # 1
dll_export WGSH_flybaddie_update  # 2
dll_export WGSH_flybaddie_print  # 3
dll_export WGSH_flybaddie_free  # 4
dll_export WGSH_flybaddie_getModelFlags  # 5
dll_export WGSH_flybaddie_getStateSize  # 6
dll_header_end

dll_got
got_import objGetPlayer, 0x10
got_import mathRnd, 0x14
got_import bitTableGet, 0x18
got_import objFreeObject, 0x1C
got_import D_8008C958, 0x20
got_import gDLL_amsfx, 0x24
got_import curveEvalBSpline, 0x28
got_import gDLL_partfx, 0x2C
got_import objGetHit, 0x30
got_import bitTableSet, 0x34
got_import objSetModelNo, 0x38
got_import objDrawModel, 0x3C
got_import vec3fRotate, 0x40
got_import objNewPlacement, 0x44
got_import objSetupObject, 0x48
got_import sqrtf, 0x4C
dll_gp_relocs
    .word WGSH_flybaddie_setup
    .word WGSH_flybaddie_control
    .word WGSH_flybaddie_print
    .word WGSH_flybaddie_nextCurvePoint
    .word WGSH_flybaddie_shoot
dll_data_relocs
dll_got_end

dll_text

glabel WGSH_flybaddie_ctor
/* 0000 */ sw     $a0, 0x0($sp)
/* 0004 */ jr     $ra
/* 0008 */ nop

glabel WGSH_flybaddie_dtor
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ jr     $ra
/* 0014 */ nop

# export 0
glabel WGSH_flybaddie_setup
/* 0018 */ lui    $gp, 0x0
/* 001C */ ori    $gp, $gp, 0x0
/* 0020 */ nop
/* 0024 */ addiu  $sp, $sp, -0x30
/* 0028 */ sw     $a2, 0x38($sp)
/* 002C */ or     $a2, $a0, $zero
/* 0030 */ sw     $ra, 0x1C($sp)
/* 0034 */ sw     $gp, 0x18($sp)
/* 0038 */ sw     $s0, 0x14($sp)
/* 003C */ sw     $a0, 0x30($sp)
/* 0040 */ sw     $a1, 0x34($sp)
/* 0044 */ lw     $t9, GOT_objGetPlayer($gp)
/* 0048 */ lw     $s0, 0xB8($a2)
/* 004C */ sw     $a2, 0x30($sp)
/* 0050 */ jalr   $t9
/* 0054 */ nop
/* 0058 */ lw     $gp, 0x18($sp)
/* 005C */ beqz   $v0, .L7C
/* 0060 */ lw     $a2, 0x30($sp)
/* 0064 */ lwc1   $f4, 0xC($v0)
/* 0068 */ swc1   $f4, 0x38($s0)
/* 006C */ lwc1   $f6, 0x10($v0)
/* 0070 */ swc1   $f6, 0x3C($s0)
/* 0074 */ lwc1   $f8, 0x14($v0)
/* 0078 */ swc1   $f8, 0x40($s0)
.L7C:
/* 007C */ lwc1   $f10, 0xC($a2)
/* 0080 */ lw     $at, GOT_ro($gp)
/* 0084 */ or     $a0, $zero, $zero
/* 0088 */ swc1   $f10, 0x20($sp)
/* 008C */ lwc1   $f16, 0x10($a2)
/* 0090 */ lwc1   $f4, 0x20($sp)
/* 0094 */ ori    $a1, $zero, 0xFDE8
/* 0098 */ swc1   $f16, 0x24($sp)
/* 009C */ lwc1   $f18, 0x14($a2)
/* 00A0 */ swc1   $f18, 0x28($sp)
/* 00A4 */ swc1   $f4, 0x0($s0)
/* 00A8 */ lwc1   $f6, 0x24($sp)
/* 00AC */ swc1   $f6, 0x10($s0)
/* 00B0 */ lwc1   $f8, 0x28($sp)
/* 00B4 */ swc1   $f8, 0x20($s0)
/* 00B8 */ lwc1   $f10, 0x20($sp)
/* 00BC */ swc1   $f10, 0x4($s0)
/* 00C0 */ lwc1   $f16, 0x24($sp)
/* 00C4 */ swc1   $f16, 0x14($s0)
/* 00C8 */ lwc1   $f18, 0x28($sp)
/* 00CC */ swc1   $f18, 0x24($s0)
/* 00D0 */ lwc1   $f4, 0x20($sp)
/* 00D4 */ swc1   $f4, 0x8($s0)
/* 00D8 */ lwc1   $f6, 0x24($sp)
/* 00DC */ swc1   $f6, 0x18($s0)
/* 00E0 */ lwc1   $f8, 0x28($sp)
/* 00E4 */ swc1   $f8, 0x28($s0)
/* 00E8 */ lwc1   $f10, 0x20($sp)
/* 00EC */ swc1   $f10, 0xC($s0)
/* 00F0 */ lwc1   $f16, 0x24($sp)
/* 00F4 */ swc1   $f16, 0x1C($s0)
/* 00F8 */ lwc1   $f18, 0x28($sp)
/* 00FC */ swc1   $f18, 0x2C($s0)
/* 0100 */ lwc1   $f4, %lo(ro_0)($at)
/* 0104 */ lui    $at, 0x3F80
/* 0108 */ mtc1   $at, $f6
/* 010C */ sb     $zero, 0x51($s0)
/* 0110 */ sb     $zero, 0x50($s0)
/* 0114 */ swc1   $f4, 0x34($s0)
/* 0118 */ swc1   $f6, 0x30($s0)
/* 011C */ lw     $t9, GOT_mathRnd($gp)
/* 0120 */ jalr   $t9
/* 0124 */ nop
/* 0128 */ lw     $gp, 0x18($sp)
/* 012C */ addiu  $t6, $zero, 0x2710
/* 0130 */ addiu  $t7, $zero, 0x1
/* 0134 */ sh     $v0, 0x48($s0)
/* 0138 */ sh     $t6, 0x4A($s0)
/* 013C */ sb     $t7, 0x53($s0)
/* 0140 */ lw     $t9, GOT_mathRnd($gp)
/* 0144 */ or     $a0, $zero, $zero
/* 0148 */ addiu  $a1, $zero, 0x3E8
/* 014C */ jalr   $t9
/* 0150 */ nop
/* 0154 */ lw     $gp, 0x18($sp)
/* 0158 */ addiu  $t8, $v0, 0x3E8
/* 015C */ sh     $t8, 0x4C($s0)
/* 0160 */ lw     $t9, GOT_mathRnd($gp)
/* 0164 */ or     $a0, $zero, $zero
/* 0168 */ addiu  $a1, $zero, 0x3E8
/* 016C */ jalr   $t9
/* 0170 */ nop
/* 0174 */ lw     $gp, 0x18($sp)
/* 0178 */ sh     $v0, 0x4E($s0)
/* 017C */ lw     $t9, 0x34($sp)
/* 0180 */ lui    $at, 0xC302
/* 0184 */ lh     $v1, 0x1A($t9)
/* 0188 */ bnel   $v1, $zero, .L1A0
/* 018C */ mtc1   $v1, $f10
/* 0190 */ mtc1   $at, $f8
/* 0194 */ b      .L1AC
/* 0198 */ swc1   $f8, 0x44($s0)
/* 019C */ mtc1   $v1, $f10
.L1A0:
/* 01A0 */ nop
/* 01A4 */ cvt.s.w $f16, $f10
/* 01A8 */ swc1   $f16, 0x44($s0)
.L1AC:
/* 01AC */ lw     $ra, 0x1C($sp)
/* 01B0 */ lw     $s0, 0x14($sp)
/* 01B4 */ addiu  $sp, $sp, 0x30
/* 01B8 */ jr     $ra
/* 01BC */ nop

# export 1
glabel WGSH_flybaddie_control
/* 01C0 */ lui    $gp, 0x0
/* 01C4 */ ori    $gp, $gp, 0x0
/* 01C8 */ nop
/* 01CC */ addiu  $sp, $sp, -0x50
/* 01D0 */ sw     $s0, 0x28($sp)
/* 01D4 */ or     $s0, $a0, $zero
/* 01D8 */ sw     $ra, 0x34($sp)
/* 01DC */ sw     $gp, 0x30($sp)
/* 01E0 */ sw     $s1, 0x2C($sp)
/* 01E4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 01E8 */ lw     $s1, 0xB8($s0)
/* 01EC */ sw     $zero, 0x44($sp)
/* 01F0 */ jalr   $t9
/* 01F4 */ nop
/* 01F8 */ lw     $gp, 0x30($sp)
/* 01FC */ lw     $t6, GOT_data($gp)
/* 0200 */ lbu    $t6, %lo(data_4)($t6)
/* 0204 */ beqz   $t6, .L234
/* 0208 */ nop
/* 020C */ beqz   $v0, .L234
/* 0210 */ nop
/* 0214 */ lwc1   $f4, 0xC($v0)
/* 0218 */ lw     $at, GOT_data($gp)
/* 021C */ swc1   $f4, 0x38($s1)
/* 0220 */ lwc1   $f6, 0x10($v0)
/* 0224 */ swc1   $f6, 0x3C($s1)
/* 0228 */ lwc1   $f8, 0x14($v0)
/* 022C */ swc1   $f8, 0x40($s1)
/* 0230 */ sb     $zero, %lo(data_4)($at)
.L234:
/* 0234 */ lw     $t9, GOT_bitTableGet($gp)
/* 0238 */ addiu  $a0, $zero, 0x1D4
/* 023C */ jalr   $t9
/* 0240 */ nop
/* 0244 */ beqz   $v0, .L264
/* 0248 */ lw     $gp, 0x30($sp)
/* 024C */ lw     $t9, GOT_objFreeObject($gp)
/* 0250 */ or     $a0, $s0, $zero
/* 0254 */ jalr   $t9
/* 0258 */ nop
/* 025C */ b      .L658
/* 0260 */ lw     $gp, 0x30($sp)
.L264:
/* 0264 */ lh     $v0, 0x4E($s1)
/* 0268 */ blezl  $v0, .L29C
/* 026C */ addiu  $at, $zero, -0x3E7
/* 0270 */ lw     $at, GOT_D_8008C958($gp)
/* 0274 */ lwc1   $f10, 0x0($at)
/* 0278 */ trunc.w.s $f16, $f10
/* 027C */ mfc1   $t8, $f16
/* 0280 */ nop
/* 0284 */ sll    $t9, $t8, 16
/* 0288 */ sra    $t0, $t9, 16
/* 028C */ subu   $t1, $v0, $t0
/* 0290 */ sh     $t1, 0x4E($s1)
/* 0294 */ lh     $v0, 0x4E($s1)
/* 0298 */ addiu  $at, $zero, -0x3E7
.L29C:
/* 029C */ beql   $v0, $at, .L2F0
/* 02A0 */ lh     $t6, 0x48($s1)
/* 02A4 */ bgtzl  $v0, .L2F0
/* 02A8 */ lh     $t6, 0x48($s1)
/* 02AC */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 02B0 */ sw     $zero, 0x10($sp)
/* 02B4 */ sw     $zero, 0x14($sp)
/* 02B8 */ lw     $t2, 0x0($t2)
/* 02BC */ sw     $zero, 0x18($sp)
/* 02C0 */ or     $a0, $s0, $zero
/* 02C4 */ lw     $t3, 0x0($t2)
/* 02C8 */ addiu  $a1, $zero, 0x72F
/* 02CC */ addiu  $a2, $zero, 0x28
/* 02D0 */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 02D4 */ or     $a3, $zero, $zero
/* 02D8 */ jalr   $t9
/* 02DC */ nop
/* 02E0 */ lw     $gp, 0x30($sp)
/* 02E4 */ addiu  $t4, $zero, -0x3E7
/* 02E8 */ sh     $t4, 0x4E($s1)
/* 02EC */ lh     $t6, 0x48($s1)
.L2F0:
/* 02F0 */ addiu  $v1, $zero, 0xA
/* 02F4 */ lh     $t5, 0x0($s0)
/* 02F8 */ div    $zero, $t6, $v1
/* 02FC */ mflo   $t7
/* 0300 */ sll    $t8, $t7, 16
/* 0304 */ sra    $t0, $t8, 16
/* 0308 */ addu   $t1, $t5, $t0
/* 030C */ sh     $t1, 0x0($s0)
/* 0310 */ lh     $t3, 0x4A($s1)
/* 0314 */ bnez   $v1, .L320
/* 0318 */ nop
/* 031C */ break  7
.L320:
/* 0320 */ addiu  $at, $zero, -0x1
/* 0324 */ bne    $v1, $at, .L338
/* 0328 */ lui    $at, 0x8000
/* 032C */ bne    $t6, $at, .L338
/* 0330 */ nop
/* 0334 */ break  6
.L338:
/* 0338 */ div    $zero, $t3, $v1
/* 033C */ lh     $t2, 0x2($s0)
/* 0340 */ mflo   $t9
/* 0344 */ sll    $t4, $t9, 16
/* 0348 */ sra    $t6, $t4, 16
/* 034C */ addu   $t7, $t2, $t6
/* 0350 */ sh     $t7, 0x2($s0)
/* 0354 */ lh     $v0, 0x4C($s1)
/* 0358 */ bnez   $v1, .L364
/* 035C */ nop
/* 0360 */ break  7
.L364:
/* 0364 */ addiu  $at, $zero, -0x1
/* 0368 */ bne    $v1, $at, .L37C
/* 036C */ lui    $at, 0x8000
/* 0370 */ bne    $t3, $at, .L37C
/* 0374 */ nop
/* 0378 */ break  6
.L37C:
/* 037C */ beqz   $v0, .L3A4
/* 0380 */ nop
/* 0384 */ lw     $at, GOT_D_8008C958($gp)
/* 0388 */ lwc1   $f18, 0x0($at)
/* 038C */ trunc.w.s $f4, $f18
/* 0390 */ mfc1   $t1, $f4
/* 0394 */ nop
/* 0398 */ subu   $t3, $v0, $t1
/* 039C */ sh     $t3, 0x4C($s1)
/* 03A0 */ lh     $v0, 0x4C($s1)
.L3A4:
/* 03A4 */ bgtzl  $v0, .L3E8
/* 03A8 */ lui    $at, 0x3F80
/* 03AC */ lw     $t9, GOT_text($gp)
/* 03B0 */ or     $a0, $s0, $zero
/* 03B4 */ addiu  $t9, $t9, %lo(WGSH_flybaddie_shoot)
/* 03B8 */ jalr   $t9
/* 03BC */ nop
/* 03C0 */ lw     $gp, 0x30($sp)
/* 03C4 */ or     $a0, $zero, $zero
/* 03C8 */ addiu  $a1, $zero, 0x3E8
/* 03CC */ lw     $t9, GOT_mathRnd($gp)
/* 03D0 */ jalr   $t9
/* 03D4 */ nop
/* 03D8 */ lw     $gp, 0x30($sp)
/* 03DC */ addiu  $t9, $v0, 0x3E8
/* 03E0 */ sh     $t9, 0x4C($s1)
/* 03E4 */ lui    $at, 0x3F80
.L3E8:
/* 03E8 */ mtc1   $at, $f2
/* 03EC */ lwc1   $f0, 0x30($s1)
/* 03F0 */ c.lt.s $f2, $f0
/* 03F4 */ nop
/* 03F8 */ bc1f   .L420
/* 03FC */ nop
/* 0400 */ lw     $t9, GOT_text($gp)
/* 0404 */ sub.s  $f6, $f0, $f2
/* 0408 */ or     $a0, $s0, $zero
/* 040C */ addiu  $t9, $t9, %lo(WGSH_flybaddie_nextCurvePoint)
/* 0410 */ jalr   $t9
/* 0414 */ swc1   $f6, 0x30($s1)
/* 0418 */ lw     $gp, 0x30($sp)
/* 041C */ lwc1   $f0, 0x30($s1)
.L420:
/* 0420 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0424 */ mfc1   $a1, $f0
/* 0428 */ or     $a0, $s1, $zero
/* 042C */ jalr   $t9
/* 0430 */ or     $a2, $zero, $zero
/* 0434 */ lw     $gp, 0x30($sp)
/* 0438 */ swc1   $f0, 0xC($s0)
/* 043C */ lw     $a1, 0x30($s1)
/* 0440 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0444 */ addiu  $a0, $s1, 0x10
/* 0448 */ or     $a2, $zero, $zero
/* 044C */ jalr   $t9
/* 0450 */ nop
/* 0454 */ lw     $gp, 0x30($sp)
/* 0458 */ swc1   $f0, 0x10($s0)
/* 045C */ lw     $a1, 0x30($s1)
/* 0460 */ lw     $t9, GOT_curveEvalBSpline($gp)
/* 0464 */ addiu  $a0, $s1, 0x20
/* 0468 */ or     $a2, $zero, $zero
/* 046C */ jalr   $t9
/* 0470 */ nop
/* 0474 */ lw     $gp, 0x30($sp)
/* 0478 */ swc1   $f0, 0x14($s0)
/* 047C */ lwc1   $f8, 0x34($s1)
/* 0480 */ lw     $t4, GOT_data($gp)
/* 0484 */ lw     $at, GOT_D_8008C958($gp)
/* 0488 */ lw     $t7, GOT_gDLL_partfx($gp)
/* 048C */ lbu    $t4, %lo(data_0)($t4)
/* 0490 */ lwc1   $f4, 0x0($at)
/* 0494 */ addiu  $t6, $zero, -0x1
/* 0498 */ addiu  $t2, $t4, 0x1
/* 049C */ mtc1   $t2, $f10
/* 04A0 */ or     $a0, $s0, $zero
/* 04A4 */ or     $a2, $zero, $zero
/* 04A8 */ cvt.s.w $f16, $f10
/* 04AC */ lwc1   $f10, 0x30($s1)
/* 04B0 */ addiu  $a3, $zero, 0x1
/* 04B4 */ mul.s  $f18, $f8, $f16
/* 04B8 */ nop
/* 04BC */ mul.s  $f6, $f18, $f4
/* 04C0 */ add.s  $f8, $f10, $f6
/* 04C4 */ swc1   $f8, 0x30($s1)
/* 04C8 */ lb     $a1, 0xAD($s0)
/* 04CC */ lw     $t7, 0x0($t7)
/* 04D0 */ sw     $zero, 0x14($sp)
/* 04D4 */ sw     $t6, 0x10($sp)
/* 04D8 */ lw     $t8, 0x0($t7)
/* 04DC */ addiu  $a1, $a1, 0x286
/* 04E0 */ lw     $t9, 0x8($t8)  # gDLL_partfx[1]
/* 04E4 */ jalr   $t9
/* 04E8 */ nop
/* 04EC */ lw     $gp, 0x30($sp)
/* 04F0 */ lb     $a1, 0xAD($s0)
/* 04F4 */ addiu  $t5, $zero, -0x1
/* 04F8 */ lw     $t0, GOT_gDLL_partfx($gp)
/* 04FC */ sw     $t5, 0x10($sp)
/* 0500 */ sw     $zero, 0x14($sp)
/* 0504 */ lw     $t0, 0x0($t0)
/* 0508 */ or     $a0, $s0, $zero
/* 050C */ or     $a2, $zero, $zero
/* 0510 */ lw     $t1, 0x0($t0)
/* 0514 */ addiu  $a3, $zero, 0x1
/* 0518 */ addiu  $a1, $a1, 0x286
/* 051C */ lw     $t9, 0x8($t1)  # gDLL_partfx[1]
/* 0520 */ jalr   $t9
/* 0524 */ nop
/* 0528 */ lw     $gp, 0x30($sp)
/* 052C */ or     $a0, $s0, $zero
/* 0530 */ addiu  $a1, $sp, 0x44
/* 0534 */ lw     $t9, GOT_objGetHit($gp)
/* 0538 */ or     $a2, $zero, $zero
/* 053C */ or     $a3, $zero, $zero
/* 0540 */ jalr   $t9
/* 0544 */ nop
/* 0548 */ addiu  $at, $zero, 0xF
/* 054C */ bne    $v0, $at, .L658
/* 0550 */ lw     $gp, 0x30($sp)
/* 0554 */ lw     $t3, 0x44($sp)
/* 0558 */ beql   $t3, $zero, .L65C
/* 055C */ lw     $ra, 0x34($sp)
/* 0560 */ lh     $t4, 0x46($t3)
/* 0564 */ addiu  $at, $zero, 0x3FC
/* 0568 */ addiu  $v1, $zero, 0xF
/* 056C */ beql   $t4, $at, .L65C
/* 0570 */ lw     $ra, 0x34($sp)
.L574:
/* 0574 */ lw     $t6, GOT_gDLL_partfx($gp)
/* 0578 */ lb     $a1, 0xAD($s0)
/* 057C */ addiu  $t2, $zero, -0x1
/* 0580 */ lw     $t6, 0x0($t6)
/* 0584 */ sw     $t2, 0x10($sp)
/* 0588 */ sw     $v1, 0x3C($sp)
/* 058C */ sw     $zero, 0x14($sp)
/* 0590 */ lw     $t7, 0x0($t6)
/* 0594 */ or     $a0, $s0, $zero
/* 0598 */ or     $a2, $zero, $zero
/* 059C */ lw     $t9, 0x8($t7)  # gDLL_partfx[1]
/* 05A0 */ addiu  $a3, $zero, 0x1
/* 05A4 */ addiu  $a1, $a1, 0x286
/* 05A8 */ jalr   $t9
/* 05AC */ nop
/* 05B0 */ lw     $v1, 0x3C($sp)
/* 05B4 */ lw     $gp, 0x30($sp)
/* 05B8 */ addiu  $v1, $v1, -0x1
/* 05BC */ bnez   $v1, .L574
/* 05C0 */ nop
/* 05C4 */ lbu    $t8, 0x52($s1)
/* 05C8 */ lw     $at, GOT_ro($gp)
/* 05CC */ lwc1   $f16, 0x34($s1)
/* 05D0 */ addiu  $t5, $t8, 0x1
/* 05D4 */ sb     $t5, 0x52($s1)
/* 05D8 */ lwc1   $f18, %lo(ro_4)($at)
/* 05DC */ andi   $t0, $t5, 0xFF
/* 05E0 */ slti   $at, $t0, 0x3
/* 05E4 */ mul.s  $f4, $f16, $f18
/* 05E8 */ bnez   $at, .L640
/* 05EC */ swc1   $f4, 0x34($s1)
/* 05F0 */ lw     $t9, GOT_objFreeObject($gp)
/* 05F4 */ or     $a0, $s0, $zero
/* 05F8 */ jalr   $t9
/* 05FC */ nop
/* 0600 */ lw     $gp, 0x30($sp)
/* 0604 */ lw     $v0, GOT_data($gp)
/* 0608 */ addiu  $v0, $v0, %lo(data_0)
/* 060C */ lbu    $t1, 0x0($v0)
/* 0610 */ addiu  $t3, $t1, 0x1
/* 0614 */ andi   $t4, $t3, 0xFF
/* 0618 */ slti   $at, $t4, 0x3
/* 061C */ bnez   $at, .L658
/* 0620 */ sb     $t3, 0x0($v0)
/* 0624 */ lw     $t9, GOT_bitTableSet($gp)
/* 0628 */ addiu  $a0, $zero, 0x1D8
/* 062C */ addiu  $a1, $zero, 0x1
/* 0630 */ jalr   $t9
/* 0634 */ nop
/* 0638 */ b      .L658
/* 063C */ lw     $gp, 0x30($sp)
.L640:
/* 0640 */ lw     $t9, GOT_objSetModelNo($gp)
/* 0644 */ lb     $a1, 0xAD($s0)
/* 0648 */ or     $a0, $s0, $zero
/* 064C */ jalr   $t9
/* 0650 */ addiu  $a1, $a1, 0x1
/* 0654 */ lw     $gp, 0x30($sp)
.L658:
/* 0658 */ lw     $ra, 0x34($sp)
.L65C:
/* 065C */ lw     $s0, 0x28($sp)
/* 0660 */ lw     $s1, 0x2C($sp)
/* 0664 */ jr     $ra
/* 0668 */ addiu  $sp, $sp, 0x50

# export 2
glabel WGSH_flybaddie_update
/* 066C */ sw     $a0, 0x0($sp)
/* 0670 */ jr     $ra
/* 0674 */ nop

# export 3
glabel WGSH_flybaddie_print
/* 0678 */ lui    $gp, 0x0
/* 067C */ ori    $gp, $gp, 0x0
/* 0680 */ nop
/* 0684 */ addiu  $sp, $sp, -0x28
/* 0688 */ sw     $ra, 0x24($sp)
/* 068C */ sw     $gp, 0x20($sp)
/* 0690 */ lb     $t6, 0x3F($sp)
/* 0694 */ lw     $t7, 0x38($sp)
/* 0698 */ lui    $at, 0x3F80
/* 069C */ beql   $t6, $zero, .L6C0
/* 06A0 */ lw     $ra, 0x24($sp)
/* 06A4 */ lw     $t9, GOT_objDrawModel($gp)
/* 06A8 */ mtc1   $at, $f18
/* 06AC */ sw     $t7, 0x10($sp)
/* 06B0 */ jalr   $t9
/* 06B4 */ swc1   $f18, 0x14($sp)
/* 06B8 */ lw     $gp, 0x20($sp)
/* 06BC */ lw     $ra, 0x24($sp)
.L6C0:
/* 06C0 */ addiu  $sp, $sp, 0x28
/* 06C4 */ jr     $ra
/* 06C8 */ nop

# export 4
glabel WGSH_flybaddie_free
/* 06CC */ sw     $a0, 0x0($sp)
/* 06D0 */ sw     $a1, 0x4($sp)
/* 06D4 */ jr     $ra
/* 06D8 */ nop

# export 5
glabel WGSH_flybaddie_getModelFlags
/* 06DC */ sw     $a0, 0x0($sp)
/* 06E0 */ or     $v0, $zero, $zero
/* 06E4 */ jr     $ra
/* 06E8 */ nop

# export 6
glabel WGSH_flybaddie_getStateSize
/* 06EC */ sw     $a0, 0x0($sp)
/* 06F0 */ sw     $a1, 0x4($sp)
/* 06F4 */ addiu  $v0, $zero, 0x54
/* 06F8 */ jr     $ra
/* 06FC */ nop

# same code as GPSH_flybaddie_nextCurvePoint: Shifts the four spline points and adds a new one at a random angle around its centre.
glabel WGSH_flybaddie_nextCurvePoint
/* 0700 */ lui    $gp, 0x0
/* 0704 */ ori    $gp, $gp, 0x0
/* 0708 */ nop
/* 070C */ addiu  $sp, $sp, -0x58
/* 0710 */ mtc1   $zero, $f0
/* 0714 */ sw     $ra, 0x1C($sp)
/* 0718 */ sw     $gp, 0x18($sp)
/* 071C */ lw     $v1, 0xB8($a0)
/* 0720 */ addiu  $a0, $zero, 0x3E8
/* 0724 */ addiu  $a1, $zero, 0x7D0
/* 0728 */ lwc1   $f4, 0x4($v1)
/* 072C */ lwc1   $f6, 0x14($v1)
/* 0730 */ lwc1   $f8, 0x24($v1)
/* 0734 */ swc1   $f4, 0x0($v1)
/* 0738 */ swc1   $f6, 0x10($v1)
/* 073C */ swc1   $f8, 0x20($v1)
/* 0740 */ lwc1   $f10, 0x8($v1)
/* 0744 */ lwc1   $f16, 0x18($v1)
/* 0748 */ lwc1   $f18, 0x28($v1)
/* 074C */ lwc1   $f4, 0xC($v1)
/* 0750 */ lwc1   $f6, 0x1C($v1)
/* 0754 */ lwc1   $f8, 0x2C($v1)
/* 0758 */ swc1   $f10, 0x4($v1)
/* 075C */ swc1   $f16, 0x14($v1)
/* 0760 */ swc1   $f18, 0x24($v1)
/* 0764 */ swc1   $f4, 0x8($v1)
/* 0768 */ swc1   $f6, 0x18($v1)
/* 076C */ swc1   $f8, 0x28($v1)
/* 0770 */ lw     $t9, GOT_mathRnd($gp)
/* 0774 */ swc1   $f0, 0x48($sp)
/* 0778 */ swc1   $f0, 0x4C($sp)
/* 077C */ lwc1   $f10, 0x44($v1)
/* 0780 */ sw     $v1, 0x54($sp)
/* 0784 */ jalr   $t9
/* 0788 */ swc1   $f10, 0x50($sp)
/* 078C */ lw     $v1, 0x54($sp)
/* 0790 */ lw     $gp, 0x18($sp)
/* 0794 */ lh     $t6, 0x48($v1)
/* 0798 */ lh     $a0, 0x4A($v1)
/* 079C */ addu   $t9, $t6, $v0
/* 07A0 */ slti   $at, $a0, 0xFA1
/* 07A4 */ beqz   $at, .L7B8
/* 07A8 */ sh     $t9, 0x48($v1)
/* 07AC */ lb     $v0, 0x53($v1)
/* 07B0 */ addiu  $at, $zero, -0x1
/* 07B4 */ beq    $v0, $at, .L7D0
.L7B8:
/* 07B8 */ slti   $at, $a0, 0x6D60
/* 07BC */ bnez   $at, .L7D8
/* 07C0 */ nop
/* 07C4 */ lb     $v0, 0x53($v1)
/* 07C8 */ addiu  $at, $zero, 0x1
/* 07CC */ bne    $v0, $at, .L7D8
.L7D0:
/* 07D0 */ negu   $t0, $v0
/* 07D4 */ sb     $t0, 0x53($v1)
.L7D8:
/* 07D8 */ lw     $t9, GOT_mathRnd($gp)
/* 07DC */ addiu  $a0, $zero, 0x7D0
/* 07E0 */ addiu  $a1, $zero, 0xBB8
/* 07E4 */ jalr   $t9
/* 07E8 */ sw     $v1, 0x54($sp)
/* 07EC */ lw     $v1, 0x54($sp)
/* 07F0 */ sll    $t1, $v0, 16
/* 07F4 */ sra    $t2, $t1, 16
/* 07F8 */ lb     $t3, 0x53($v1)
/* 07FC */ lh     $t5, 0x4A($v1)
/* 0800 */ lw     $gp, 0x18($sp)
/* 0804 */ multu  $t2, $t3
/* 0808 */ mtc1   $zero, $f0
/* 080C */ lui    $at, 0x3F80
/* 0810 */ mtc1   $at, $f16
/* 0814 */ addiu  $a0, $sp, 0x30
/* 0818 */ addiu  $a1, $sp, 0x48
/* 081C */ mflo   $t4
/* 0820 */ addu   $t7, $t5, $t4
/* 0824 */ sh     $t7, 0x4A($v1)
/* 0828 */ sh     $zero, 0x34($sp)
/* 082C */ swc1   $f0, 0x3C($sp)
/* 0830 */ swc1   $f0, 0x40($sp)
/* 0834 */ swc1   $f0, 0x44($sp)
/* 0838 */ swc1   $f16, 0x38($sp)
/* 083C */ lh     $t6, 0x4A($v1)
/* 0840 */ lw     $t9, GOT_vec3fRotate($gp)
/* 0844 */ sh     $t6, 0x32($sp)
/* 0848 */ lh     $t8, 0x48($v1)
/* 084C */ jalr   $t9
/* 0850 */ sh     $t8, 0x30($sp)
/* 0854 */ lw     $v1, 0x54($sp)
/* 0858 */ lwc1   $f18, 0x48($sp)
/* 085C */ lui    $at, 0x41A0
/* 0860 */ lwc1   $f4, 0x38($v1)
/* 0864 */ mtc1   $at, $f10
/* 0868 */ lwc1   $f8, 0x3C($v1)
/* 086C */ add.s  $f6, $f18, $f4
/* 0870 */ lw     $gp, 0x18($sp)
/* 0874 */ add.s  $f16, $f8, $f10
/* 0878 */ swc1   $f6, 0xC($v1)
/* 087C */ lwc1   $f18, 0x4C($sp)
/* 0880 */ lwc1   $f8, 0x40($v1)
/* 0884 */ add.s  $f4, $f18, $f16
/* 0888 */ swc1   $f4, 0x1C($v1)
/* 088C */ lwc1   $f6, 0x50($sp)
/* 0890 */ add.s  $f10, $f6, $f8
/* 0894 */ swc1   $f10, 0x2C($v1)
/* 0898 */ lw     $ra, 0x1C($sp)
/* 089C */ jr     $ra
/* 08A0 */ addiu  $sp, $sp, 0x58

# Creates a WGSH_projball that flies to 20 above the player's position.
glabel WGSH_flybaddie_shoot
/* 08A4 */ lui    $gp, 0x0
/* 08A8 */ ori    $gp, $gp, 0x0
/* 08AC */ nop
/* 08B0 */ addiu  $sp, $sp, -0x48
/* 08B4 */ sw     $s0, 0x24($sp)
/* 08B8 */ or     $s0, $a0, $zero
/* 08BC */ sw     $ra, 0x2C($sp)
/* 08C0 */ sw     $gp, 0x28($sp)
/* 08C4 */ lw     $t9, GOT_objGetPlayer($gp)
/* 08C8 */ jalr   $t9
/* 08CC */ nop
/* 08D0 */ lw     $gp, 0x28($sp)
/* 08D4 */ lwc1   $f4, 0xC($s0)
/* 08D8 */ lwc1   $f6, 0x10($s0)
/* 08DC */ lwc1   $f8, 0x14($s0)
/* 08E0 */ swc1   $f4, 0x18($s0)
/* 08E4 */ swc1   $f6, 0x1C($s0)
/* 08E8 */ swc1   $f8, 0x20($s0)
/* 08EC */ lw     $t9, GOT_objNewPlacement($gp)
/* 08F0 */ sw     $v0, 0x3C($sp)
/* 08F4 */ addiu  $a0, $zero, 0x24
/* 08F8 */ jalr   $t9
/* 08FC */ addiu  $a1, $zero, 0x3FC
/* 0900 */ lw     $gp, 0x28($sp)
/* 0904 */ addiu  $t0, $zero, 0xFF
/* 0908 */ addiu  $t6, $zero, 0x2
/* 090C */ addiu  $t7, $zero, 0x1
/* 0910 */ sb     $t6, 0x4($v0)
/* 0914 */ sb     $t7, 0x5($v0)
/* 0918 */ sb     $t0, 0x6($v0)
/* 091C */ sb     $t0, 0x7($v0)
/* 0920 */ lwc1   $f10, 0xC($s0)
/* 0924 */ or     $a0, $v0, $zero
/* 0928 */ addiu  $a1, $zero, 0x1
/* 092C */ swc1   $f10, 0x8($v0)
/* 0930 */ lwc1   $f16, 0x10($s0)
/* 0934 */ addiu  $a2, $zero, -0x1
/* 0938 */ addiu  $a3, $zero, -0x1
/* 093C */ swc1   $f16, 0xC($v0)
/* 0940 */ lwc1   $f18, 0x14($s0)
/* 0944 */ swc1   $f18, 0x10($v0)
/* 0948 */ lw     $t9, GOT_objSetupObject($gp)
/* 094C */ sw     $zero, 0x10($sp)
/* 0950 */ jalr   $t9
/* 0954 */ nop
/* 0958 */ lw     $gp, 0x28($sp)
/* 095C */ lw     $v1, 0x3C($sp)
/* 0960 */ beqz   $v0, .LADC
/* 0964 */ or     $a0, $v0, $zero
/* 0968 */ lh     $t8, 0x6($v0)
/* 096C */ lui    $at, 0x41A0
/* 0970 */ mtc1   $at, $f16
/* 0974 */ ori    $t9, $t8, 0x2000
/* 0978 */ sh     $t9, 0x6($v0)
/* 097C */ lwc1   $f6, 0xC($s0)
/* 0980 */ lwc1   $f4, 0xC($v1)
/* 0984 */ sub.s  $f8, $f4, $f6
/* 0988 */ swc1   $f8, 0x30($sp)
/* 098C */ lwc1   $f10, 0x10($v1)
/* 0990 */ lwc1   $f4, 0x10($s0)
/* 0994 */ add.s  $f18, $f10, $f16
/* 0998 */ sub.s  $f6, $f18, $f4
/* 099C */ lwc1   $f4, 0x30($sp)
/* 09A0 */ swc1   $f6, 0x34($sp)
/* 09A4 */ lwc1   $f10, 0x14($s0)
/* 09A8 */ lwc1   $f8, 0x14($v1)
/* 09AC */ mul.s  $f18, $f6, $f6
/* 09B0 */ sub.s  $f16, $f8, $f10
/* 09B4 */ mul.s  $f8, $f4, $f4
/* 09B8 */ mtc1   $zero, $f4
/* 09BC */ swc1   $f16, 0x38($sp)
/* 09C0 */ lwc1   $f16, 0x38($sp)
/* 09C4 */ mul.s  $f6, $f16, $f16
/* 09C8 */ add.s  $f10, $f8, $f18
/* 09CC */ add.s  $f12, $f6, $f10
/* 09D0 */ c.eq.s $f12, $f4
/* 09D4 */ nop
/* 09D8 */ bc1tl  .LA20
/* 09DC */ lui    $at, 0x4120
/* 09E0 */ lw     $t9, GOT_sqrtf($gp)
/* 09E4 */ sw     $v0, 0x40($sp)
/* 09E8 */ jalr   $t9
/* 09EC */ nop
/* 09F0 */ lwc1   $f8, 0x30($sp)
/* 09F4 */ lwc1   $f16, 0x34($sp)
/* 09F8 */ lwc1   $f10, 0x38($sp)
/* 09FC */ div.s  $f18, $f8, $f0
/* 0A00 */ lw     $gp, 0x28($sp)
/* 0A04 */ lw     $a0, 0x40($sp)
/* 0A08 */ div.s  $f6, $f16, $f0
/* 0A0C */ swc1   $f18, 0x30($sp)
/* 0A10 */ div.s  $f4, $f10, $f0
/* 0A14 */ swc1   $f6, 0x34($sp)
/* 0A18 */ swc1   $f4, 0x38($sp)
/* 0A1C */ lui    $at, 0x4120
.LA20:
/* 0A20 */ mtc1   $at, $f0
/* 0A24 */ lwc1   $f18, 0x30($sp)
/* 0A28 */ lwc1   $f8, 0xC($a0)
/* 0A2C */ lwc1   $f10, 0x10($a0)
/* 0A30 */ mul.s  $f16, $f18, $f0
/* 0A34 */ lw     $t2, GOT_gDLL_amsfx($gp)
/* 0A38 */ addiu  $t1, $zero, 0xBE
/* 0A3C */ addiu  $a1, $zero, 0x730
/* 0A40 */ addiu  $a2, $zero, 0x50
/* 0A44 */ or     $a3, $zero, $zero
/* 0A48 */ add.s  $f6, $f8, $f16
/* 0A4C */ lwc1   $f16, 0x14($a0)
/* 0A50 */ swc1   $f6, 0xC($a0)
/* 0A54 */ lwc1   $f4, 0x34($sp)
/* 0A58 */ mul.s  $f18, $f4, $f0
/* 0A5C */ add.s  $f8, $f10, $f18
/* 0A60 */ swc1   $f8, 0x10($a0)
/* 0A64 */ lwc1   $f6, 0x38($sp)
/* 0A68 */ mul.s  $f4, $f6, $f0
/* 0A6C */ add.s  $f10, $f16, $f4
/* 0A70 */ swc1   $f10, 0x14($a0)
/* 0A74 */ lwc1   $f18, 0x30($sp)
/* 0A78 */ add.s  $f8, $f18, $f18
/* 0A7C */ lwc1   $f18, 0xC($a0)
/* 0A80 */ swc1   $f8, 0x24($a0)
/* 0A84 */ lwc1   $f6, 0x34($sp)
/* 0A88 */ lwc1   $f8, 0x10($a0)
/* 0A8C */ add.s  $f16, $f6, $f6
/* 0A90 */ lwc1   $f6, 0x14($a0)
/* 0A94 */ swc1   $f16, 0x28($a0)
/* 0A98 */ lwc1   $f4, 0x38($sp)
/* 0A9C */ sw     $t1, 0xDC($a0)
/* 0AA0 */ sw     $zero, 0xE0($a0)
/* 0AA4 */ add.s  $f10, $f4, $f4
/* 0AA8 */ swc1   $f18, 0x18($a0)
/* 0AAC */ swc1   $f8, 0x1C($a0)
/* 0AB0 */ swc1   $f6, 0x20($a0)
/* 0AB4 */ swc1   $f10, 0x2C($a0)
/* 0AB8 */ lw     $t2, 0x0($t2)
/* 0ABC */ sw     $zero, 0x18($sp)
/* 0AC0 */ sw     $zero, 0x14($sp)
/* 0AC4 */ sw     $zero, 0x10($sp)
/* 0AC8 */ lw     $t3, 0x0($t2)
/* 0ACC */ lw     $t9, 0xC($t3)  # gDLL_amsfx[2]
/* 0AD0 */ jalr   $t9
/* 0AD4 */ nop
/* 0AD8 */ lw     $gp, 0x28($sp)
.LADC:
/* 0ADC */ lw     $ra, 0x2C($sp)
/* 0AE0 */ lw     $s0, 0x24($sp)
/* 0AE4 */ addiu  $sp, $sp, 0x48
/* 0AE8 */ jr     $ra
/* 0AEC */ nop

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
data_4:
    .word 0x01000000
    .word 0x00000000
    .word 0x00000000
