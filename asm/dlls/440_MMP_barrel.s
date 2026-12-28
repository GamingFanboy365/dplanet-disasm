# DLL 440 (id 0x80E7): MMP_barrel (objects: MMP_barrel)
# text 0xB20, rodata 0x10, data 0x10, bss 0x10
.include "dll.inc"

dll_header 7, 1, 1
dll_ctor   MMP_barrel_ctor
dll_dtor   MMP_barrel_dtor
dll_export MMP_barrel_setup  # 0
dll_export MMP_barrel_control  # 1
dll_export MMP_barrel_update  # 2
dll_export MMP_barrel_print  # 3
dll_export MMP_barrel_free  # 4
dll_export MMP_barrel_getModelFlags  # 5
dll_export MMP_barrel_getStateSize  # 6
dll_header_end

dll_got
got_import objHitsOn, 0x10
got_import objSetHitRadius, 0x14
got_import objSetAttack, 0x18
got_import gDLL_curves, 0x1C
got_import mmAlloc, 0x20
got_import queueReadFilePart, 0x24
got_import dllLoad, 0x28
got_import curveMoveAdvance, 0x2C
got_import D_8008C958, 0x30
got_import arctan2f, 0x34
got_import objGetPlayer, 0x38
got_import objGetHit, 0x3C
got_import mathRnd, 0x40
got_import objHitsOff, 0x44
got_import gDLL_newlfx, 0x48
got_import objAddObjectType, 0x4C
got_import objFreeObject, 0x50
got_import objDrawModel, 0x54
got_import objGetGroup, 0x58
got_import objFreeObjectType, 0x5C
got_import mmFree, 0x60
got_import dllFree, 0x64
got_import gDLL_amsfx, 0x68
dll_gp_relocs
    .word MMP_barrel_ctor
    .word MMP_barrel_setup
    .word MMP_barrel_control
    .word MMP_barrel_print
    .word MMP_barrel_free
    .word MMP_barrel_explode
dll_data_relocs
dll_got_end

dll_text

glabel MMP_barrel_ctor
/* 0000 */ lui    $gp, 0x0
/* 0004 */ ori    $gp, $gp, 0x0
/* 0008 */ nop
/* 000C */ sw     $a0, 0x0($sp)
/* 0010 */ lw     $at, GOT_bss($gp)
/* 0014 */ sh     $zero, %lo(bss_0)($at)
/* 0018 */ jr     $ra
/* 001C */ nop

glabel MMP_barrel_dtor
/* 0020 */ sw     $a0, 0x0($sp)
/* 0024 */ jr     $ra
/* 0028 */ nop

# export 0
glabel MMP_barrel_setup
/* 002C */ lui    $gp, 0x0
/* 0030 */ ori    $gp, $gp, 0x0
/* 0034 */ nop
/* 0038 */ addiu  $sp, $sp, -0x40
/* 003C */ sw     $s1, 0x20($sp)
/* 0040 */ sw     $s0, 0x1C($sp)
/* 0044 */ or     $s0, $a0, $zero
/* 0048 */ or     $s1, $a1, $zero
/* 004C */ sw     $ra, 0x2C($sp)
/* 0050 */ sw     $gp, 0x28($sp)
/* 0054 */ sw     $s2, 0x24($sp)
/* 0058 */ sw     $a2, 0x48($sp)
/* 005C */ lw     $t7, GOT_data($gp)
/* 0060 */ lw     $s2, 0xB8($s0)
/* 0064 */ addiu  $t6, $sp, 0x30
/* 0068 */ addiu  $t7, $t7, %lo(data_0)
/* 006C */ lw     $at, 0x0($t7)
/* 0070 */ lw     $t0, 0x4($t7)
/* 0074 */ addiu  $t1, $zero, -0x1
/* 0078 */ sw     $at, 0x0($t6)
/* 007C */ sw     $t0, 0x4($t6)
/* 0080 */ sw     $t1, 0x14($s1)
/* 0084 */ lw     $t9, GOT_objHitsOn($gp)
/* 0088 */ or     $a0, $s0, $zero
/* 008C */ jalr   $t9
/* 0090 */ nop
/* 0094 */ lw     $gp, 0x28($sp)
/* 0098 */ lw     $t2, 0x50($s0)
/* 009C */ or     $a0, $s0, $zero
/* 00A0 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 00A4 */ lbu    $a1, 0x90($t2)
/* 00A8 */ jalr   $t9
/* 00AC */ nop
/* 00B0 */ lw     $gp, 0x28($sp)
/* 00B4 */ or     $a0, $s0, $zero
/* 00B8 */ addiu  $a1, $zero, 0x4
/* 00BC */ lw     $t9, GOT_objSetAttack($gp)
/* 00C0 */ addiu  $a2, $zero, 0x2
/* 00C4 */ addiu  $a3, $zero, 0x1
/* 00C8 */ jalr   $t9
/* 00CC */ nop
/* 00D0 */ lw     $gp, 0x28($sp)
/* 00D4 */ addiu  $t3, $zero, 0x4000
/* 00D8 */ sh     $t3, 0x4($s0)
/* 00DC */ lwc1   $f4, 0x8($s1)
/* 00E0 */ lui    $at, 0x4120
/* 00E4 */ mtc1   $at, $f0
/* 00E8 */ swc1   $f4, 0xC($s0)
/* 00EC */ lwc1   $f6, 0x8($s1)
/* 00F0 */ lw     $t6, GOT_gDLL_curves($gp)
/* 00F4 */ addiu  $t9, $zero, 0x1
/* 00F8 */ swc1   $f6, 0x18($s0)
/* 00FC */ lwc1   $f8, 0xC($s1)
/* 0100 */ addiu  $t8, $zero, -0x1
/* 0104 */ or     $a0, $s2, $zero
/* 0108 */ swc1   $f8, 0x10($s0)
/* 010C */ lwc1   $f10, 0xC($s1)
/* 0110 */ or     $a1, $s0, $zero
/* 0114 */ lui    $a2, 0x42C8
/* 0118 */ swc1   $f10, 0x1C($s0)
/* 011C */ lwc1   $f16, 0x10($s1)
/* 0120 */ addiu  $a3, $sp, 0x30
/* 0124 */ swc1   $f16, 0x14($s0)
/* 0128 */ lwc1   $f18, 0x10($s1)
/* 012C */ swc1   $f18, 0x20($s0)
/* 0130 */ lh     $t4, 0x1A($s1)
/* 0134 */ mtc1   $t4, $f4
/* 0138 */ nop
/* 013C */ cvt.s.w $f6, $f4
/* 0140 */ mtc1   $zero, $f4
/* 0144 */ div.s  $f8, $f6, $f0
/* 0148 */ swc1   $f8, 0x10C($s2)
/* 014C */ lh     $t5, 0x1C($s1)
/* 0150 */ sb     $zero, 0x110($s2)
/* 0154 */ sb     $t9, 0x111($s2)
/* 0158 */ mtc1   $t5, $f10
/* 015C */ swc1   $f4, 0x114($s2)
/* 0160 */ cvt.s.w $f16, $f10
/* 0164 */ div.s  $f18, $f16, $f0
/* 0168 */ swc1   $f18, 0x108($s2)
/* 016C */ lw     $t6, 0x0($t6)
/* 0170 */ sw     $t8, 0x10($sp)
/* 0174 */ lw     $t7, 0x0($t6)
/* 0178 */ lw     $t9, 0x8C($t7)  # gDLL_curves[34]
/* 017C */ jalr   $t9
/* 0180 */ nop
/* 0184 */ lw     $v1, 0x64($s0)
/* 0188 */ lw     $gp, 0x28($sp)
/* 018C */ beql   $v1, $zero, .L1D0
/* 0190 */ lw     $t4, 0x48($sp)
/* 0194 */ lw     $t0, 0x30($v1)
/* 0198 */ lui    $at, 0xFFFD
/* 019C */ ori    $at, $at, 0xFFFF
/* 01A0 */ ori    $t1, $t0, 0x830
/* 01A4 */ sw     $t1, 0x30($v1)
/* 01A8 */ and    $t3, $t1, $at
/* 01AC */ sw     $t3, 0x30($v1)
/* 01B0 */ lwc1   $f6, 0xC($s0)
/* 01B4 */ swc1   $f6, 0x20($v1)
/* 01B8 */ lwc1   $f8, 0x10($s0)
/* 01BC */ swc1   $f8, 0x24($v1)
/* 01C0 */ lwc1   $f10, 0x14($s0)
/* 01C4 */ sb     $zero, 0x40($v1)
/* 01C8 */ swc1   $f10, 0x28($v1)
/* 01CC */ lw     $t4, 0x48($sp)
.L1D0:
/* 01D0 */ bnel   $t4, $zero, .L230
/* 01D4 */ lw     $ra, 0x2C($sp)
/* 01D8 */ lw     $t9, GOT_mmAlloc($gp)
/* 01DC */ addiu  $a0, $zero, 0x28
/* 01E0 */ addiu  $a1, $zero, 0x12
/* 01E4 */ jalr   $t9
/* 01E8 */ or     $a2, $zero, $zero
/* 01EC */ lw     $gp, 0x28($sp)
/* 01F0 */ sw     $v0, 0x11C($s2)
/* 01F4 */ or     $a0, $v0, $zero
/* 01F8 */ lw     $t9, GOT_queueReadFilePart($gp)
/* 01FC */ addiu  $a1, $zero, 0xC
/* 0200 */ addiu  $a2, $zero, 0x4A38
/* 0204 */ jalr   $t9
/* 0208 */ addiu  $a3, $zero, 0x28
/* 020C */ lw     $gp, 0x28($sp)
/* 0210 */ addiu  $a0, $zero, 0x1003
/* 0214 */ addiu  $a1, $zero, 0x1
/* 0218 */ lw     $t9, GOT_dllLoad($gp)
/* 021C */ jalr   $t9
/* 0220 */ nop
/* 0224 */ lw     $gp, 0x28($sp)
/* 0228 */ sw     $v0, 0x118($s2)
/* 022C */ lw     $ra, 0x2C($sp)
.L230:
/* 0230 */ lw     $s0, 0x1C($sp)
/* 0234 */ lw     $s1, 0x20($sp)
/* 0238 */ lw     $s2, 0x24($sp)
/* 023C */ jr     $ra
/* 0240 */ addiu  $sp, $sp, 0x40

# export 1
glabel MMP_barrel_control
/* 0244 */ lui    $gp, 0x0
/* 0248 */ ori    $gp, $gp, 0x0
/* 024C */ nop
/* 0250 */ addiu  $sp, $sp, -0x48
/* 0254 */ sw     $s1, 0x24($sp)
/* 0258 */ or     $s1, $a0, $zero
/* 025C */ sw     $ra, 0x2C($sp)
/* 0260 */ sw     $gp, 0x28($sp)
/* 0264 */ sw     $s0, 0x20($sp)
/* 0268 */ lw     $s0, 0xB8($s1)
/* 026C */ lw     $a2, 0x64($s1)
/* 0270 */ addiu  $at, $zero, 0x1
/* 0274 */ lbu    $v0, 0x110($s0)
/* 0278 */ beqz   $v0, .L2A0
/* 027C */ nop
/* 0280 */ beq    $v0, $at, .L5B0
/* 0284 */ addiu  $at, $zero, 0x2
/* 0288 */ beq    $v0, $at, .L6A0
/* 028C */ addiu  $at, $zero, 0x3
/* 0290 */ beq    $v0, $at, .L71C
/* 0294 */ nop
/* 0298 */ b      .L764
/* 029C */ lw     $ra, 0x2C($sp)
.L2A0:
/* 02A0 */ lw     $t9, GOT_curveMoveAdvance($gp)
/* 02A4 */ lw     $a1, 0x108($s0)
/* 02A8 */ sw     $a2, 0x44($sp)
/* 02AC */ jalr   $t9
/* 02B0 */ or     $a0, $s0, $zero
/* 02B4 */ lw     $gp, 0x28($sp)
/* 02B8 */ lw     $a2, 0x44($sp)
/* 02BC */ bnez   $v0, .L2F8
/* 02C0 */ sw     $v0, 0x38($sp)
/* 02C4 */ lw     $t6, 0x10($s0)
/* 02C8 */ beql   $t6, $zero, .L2FC
/* 02CC */ lui    $at, 0x40A0
/* 02D0 */ lw     $t7, GOT_gDLL_curves($gp)
/* 02D4 */ sw     $a2, 0x44($sp)
/* 02D8 */ or     $a0, $s0, $zero
/* 02DC */ lw     $t7, 0x0($t7)
/* 02E0 */ lw     $t8, 0x0($t7)
/* 02E4 */ lw     $t9, 0x90($t8)  # gDLL_curves[35]
/* 02E8 */ jalr   $t9
/* 02EC */ nop
/* 02F0 */ lw     $gp, 0x28($sp)
/* 02F4 */ lw     $a2, 0x44($sp)
.L2F8:
/* 02F8 */ lui    $at, 0x40A0
.L2FC:
/* 02FC */ mtc1   $at, $f6
/* 0300 */ lw     $a0, GOT_D_8008C958($gp)
/* 0304 */ lw     $at, GOT_ro($gp)
/* 0308 */ lwc1   $f4, 0x6C($s0)
/* 030C */ lwc1   $f10, 0x0($a0)
/* 0310 */ lwc1   $f8, %lo(ro_0)($at)
/* 0314 */ lwc1   $f18, 0x10C($s0)
/* 0318 */ add.s  $f0, $f4, $f6
/* 031C */ mul.s  $f16, $f8, $f10
/* 0320 */ add.s  $f4, $f18, $f16
/* 0324 */ swc1   $f4, 0x10C($s0)
/* 0328 */ lwc1   $f6, 0x10C($s0)
/* 032C */ lwc1   $f8, 0x0($a0)
/* 0330 */ lwc1   $f18, 0x10($s1)
/* 0334 */ mul.s  $f10, $f6, $f8
/* 0338 */ add.s  $f16, $f18, $f10
/* 033C */ swc1   $f16, 0x10($s1)
/* 0340 */ lwc1   $f4, 0x10($s1)
/* 0344 */ c.lt.s $f4, $f0
/* 0348 */ nop
/* 034C */ bc1fl  .L384
/* 0350 */ lwc1   $f8, 0x68($s0)
/* 0354 */ lw     $at, GOT_ro($gp)
/* 0358 */ lwc1   $f6, 0x10C($s0)
/* 035C */ lwc1   $f8, %lo(ro_4)($at)
/* 0360 */ lui    $at, 0x4000
/* 0364 */ mtc1   $at, $f10
/* 0368 */ mul.s  $f18, $f6, $f8
/* 036C */ swc1   $f18, 0x10C($s0)
/* 0370 */ mul.s  $f16, $f0, $f10
/* 0374 */ lwc1   $f4, 0x10($s1)
/* 0378 */ sub.s  $f6, $f16, $f4
/* 037C */ swc1   $f6, 0x10($s1)
/* 0380 */ lwc1   $f8, 0x68($s0)
.L384:
/* 0384 */ swc1   $f8, 0xC($s1)
/* 0388 */ lwc1   $f18, 0x70($s0)
/* 038C */ swc1   $f18, 0x14($s1)
/* 0390 */ lw     $t9, GOT_arctan2f($gp)
/* 0394 */ lwc1   $f14, 0x7C($s0)
/* 0398 */ lwc1   $f12, 0x74($s0)
/* 039C */ jalr   $t9
/* 03A0 */ sw     $a2, 0x44($sp)
/* 03A4 */ lw     $gp, 0x28($sp)
/* 03A8 */ lw     $a2, 0x44($sp)
/* 03AC */ sh     $v0, 0x0($s1)
/* 03B0 */ lbu    $t0, 0x111($s0)
/* 03B4 */ lui    $at, 0x4200
/* 03B8 */ lw     $a0, GOT_D_8008C958($gp)
/* 03BC */ beql   $t0, $zero, .L410
/* 03C0 */ lh     $t5, 0x4($s1)
/* 03C4 */ lh     $t1, 0x4($s1)
/* 03C8 */ lui    $at, 0x4200
/* 03CC */ mtc1   $at, $f16
/* 03D0 */ lwc1   $f10, 0x0($a0)
/* 03D4 */ mtc1   $t1, $f6
/* 03D8 */ mul.s  $f4, $f10, $f16
/* 03DC */ cvt.s.w $f8, $f6
/* 03E0 */ add.s  $f18, $f8, $f4
/* 03E4 */ trunc.w.s $f10, $f18
/* 03E8 */ mfc1   $t3, $f10
/* 03EC */ nop
/* 03F0 */ sh     $t3, 0x4($s1)
/* 03F4 */ lh     $t4, 0x4($s1)
/* 03F8 */ slti   $at, $t4, 0x5001
/* 03FC */ bnel   $at, $zero, .L454
/* 0400 */ lui    $at, 0x4400
/* 0404 */ b      .L450
/* 0408 */ sb     $zero, 0x111($s0)
/* 040C */ lh     $t5, 0x4($s1)
.L410:
/* 0410 */ lwc1   $f16, 0x0($a0)
/* 0414 */ mtc1   $at, $f6
/* 0418 */ mtc1   $t5, $f4
/* 041C */ addiu  $t9, $zero, 0x1
/* 0420 */ mul.s  $f8, $f16, $f6
/* 0424 */ cvt.s.w $f18, $f4
/* 0428 */ sub.s  $f10, $f18, $f8
/* 042C */ trunc.w.s $f16, $f10
/* 0430 */ mfc1   $t7, $f16
/* 0434 */ nop
/* 0438 */ sh     $t7, 0x4($s1)
/* 043C */ lh     $t8, 0x4($s1)
/* 0440 */ slti   $at, $t8, 0x3A00
/* 0444 */ beql   $at, $zero, .L454
/* 0448 */ lui    $at, 0x4400
/* 044C */ sb     $t9, 0x111($s0)
.L450:
/* 0450 */ lui    $at, 0x4400
.L454:
/* 0454 */ mtc1   $at, $f4
/* 0458 */ lwc1   $f6, 0x0($a0)
/* 045C */ lh     $t0, 0x2($s1)
/* 0460 */ lwc1   $f8, 0x108($s0)
/* 0464 */ mul.s  $f18, $f6, $f4
/* 0468 */ mtc1   $t0, $f16
/* 046C */ lui    $at, 0x40E0
/* 0470 */ cvt.s.w $f6, $f16
/* 0474 */ mul.s  $f10, $f18, $f8
/* 0478 */ lwc1   $f8, 0xC($s1)
/* 047C */ add.s  $f4, $f6, $f10
/* 0480 */ mtc1   $at, $f10
/* 0484 */ trunc.w.s $f18, $f4
/* 0488 */ mfc1   $t2, $f18
/* 048C */ nop
/* 0490 */ sh     $t2, 0x2($s1)
/* 0494 */ swc1   $f8, 0x20($a2)
/* 0498 */ lwc1   $f16, 0x14($s1)
/* 049C */ swc1   $f16, 0x28($a2)
/* 04A0 */ lwc1   $f6, 0x6C($s0)
/* 04A4 */ add.s  $f4, $f6, $f10
/* 04A8 */ swc1   $f4, 0x24($a2)
/* 04AC */ lw     $t4, 0x38($sp)
/* 04B0 */ lw     $t3, 0x54($s1)
/* 04B4 */ bnez   $t4, .L500
/* 04B8 */ lw     $v1, 0x48($t3)
/* 04BC */ lw     $t9, GOT_objGetPlayer($gp)
/* 04C0 */ sw     $v1, 0x3C($sp)
/* 04C4 */ jalr   $t9
/* 04C8 */ nop
/* 04CC */ lw     $v1, 0x3C($sp)
/* 04D0 */ lw     $gp, 0x28($sp)
/* 04D4 */ or     $a0, $s1, $zero
/* 04D8 */ beq    $v0, $v1, .L500
/* 04DC */ or     $a1, $zero, $zero
/* 04E0 */ lw     $t9, GOT_objGetHit($gp)
/* 04E4 */ or     $a2, $zero, $zero
/* 04E8 */ or     $a3, $zero, $zero
/* 04EC */ jalr   $t9
/* 04F0 */ sw     $v1, 0x3C($sp)
/* 04F4 */ lw     $gp, 0x28($sp)
/* 04F8 */ beqz   $v0, .L760
/* 04FC */ lw     $v1, 0x3C($sp)
.L500:
/* 0500 */ beqz   $v1, .L578
/* 0504 */ nop
/* 0508 */ lh     $t5, 0x46($v1)
/* 050C */ addiu  $at, $zero, 0x2C5
/* 0510 */ bne    $t5, $at, .L578
/* 0514 */ sltu   $at, $s1, $v1
/* 0518 */ beqz   $at, .L540
/* 051C */ nop
/* 0520 */ lw     $t9, GOT_text($gp)
/* 0524 */ or     $a0, $s1, $zero
/* 0528 */ addiu  $a1, $zero, 0x3
/* 052C */ addiu  $t9, $t9, %lo(MMP_barrel_explode)
/* 0530 */ jalr   $t9
/* 0534 */ nop
/* 0538 */ b      .L760
/* 053C */ lw     $gp, 0x28($sp)
.L540:
/* 0540 */ lw     $t9, GOT_mathRnd($gp)
/* 0544 */ or     $a0, $zero, $zero
/* 0548 */ addiu  $a1, $zero, 0x2
/* 054C */ jalr   $t9
/* 0550 */ nop
/* 0554 */ lw     $gp, 0x28($sp)
/* 0558 */ or     $a0, $s1, $zero
/* 055C */ or     $a1, $v0, $zero
/* 0560 */ lw     $t9, GOT_text($gp)
/* 0564 */ addiu  $t9, $t9, %lo(MMP_barrel_explode)
/* 0568 */ jalr   $t9
/* 056C */ nop
/* 0570 */ b      .L760
/* 0574 */ lw     $gp, 0x28($sp)
.L578:
/* 0578 */ lw     $t9, GOT_mathRnd($gp)
/* 057C */ or     $a0, $zero, $zero
/* 0580 */ addiu  $a1, $zero, 0x2
/* 0584 */ jalr   $t9
/* 0588 */ nop
/* 058C */ lw     $gp, 0x28($sp)
/* 0590 */ or     $a0, $s1, $zero
/* 0594 */ or     $a1, $v0, $zero
/* 0598 */ lw     $t9, GOT_text($gp)
/* 059C */ addiu  $t9, $t9, %lo(MMP_barrel_explode)
/* 05A0 */ jalr   $t9
/* 05A4 */ nop
/* 05A8 */ b      .L760
/* 05AC */ lw     $gp, 0x28($sp)
.L5B0:
/* 05B0 */ lw     $t9, GOT_objHitsOff($gp)
/* 05B4 */ or     $a0, $s1, $zero
/* 05B8 */ jalr   $t9
/* 05BC */ nop
/* 05C0 */ lw     $gp, 0x28($sp)
/* 05C4 */ lwc1   $f18, 0x114($s0)
/* 05C8 */ lui    $at, 0x41F0
/* 05CC */ lw     $a0, GOT_D_8008C958($gp)
/* 05D0 */ mtc1   $at, $f10
/* 05D4 */ lwc1   $f8, 0x0($a0)
/* 05D8 */ add.s  $f16, $f18, $f8
/* 05DC */ swc1   $f16, 0x114($s0)
/* 05E0 */ lwc1   $f6, 0x114($s0)
/* 05E4 */ c.le.s $f10, $f6
/* 05E8 */ nop
/* 05EC */ bc1fl  .L764
/* 05F0 */ lw     $ra, 0x2C($sp)
/* 05F4 */ lw     $v0, 0x11C($s0)
/* 05F8 */ addiu  $t9, $zero, 0x2
/* 05FC */ lw     $t2, GOT_gDLL_newlfx($gp)
/* 0600 */ lbu    $t6, 0x12($v0)
/* 0604 */ or     $a0, $s1, $zero
/* 0608 */ or     $a1, $s1, $zero
/* 060C */ sb     $t6, 0x33($sp)
/* 0610 */ lhu    $t7, 0xE($v0)
/* 0614 */ or     $a3, $zero, $zero
/* 0618 */ sh     $t7, 0x30($sp)
/* 061C */ lbu    $t8, 0x1B($v0)
/* 0620 */ sb     $t8, 0x32($sp)
/* 0624 */ sb     $t9, 0x12($v0)
/* 0628 */ lw     $t0, 0x11C($s0)
/* 062C */ sh     $zero, 0xE($t0)
/* 0630 */ lw     $t1, 0x11C($s0)
/* 0634 */ sb     $zero, 0x1B($t1)
/* 0638 */ lw     $t2, 0x0($t2)
/* 063C */ lw     $a2, 0x11C($s0)
/* 0640 */ sw     $zero, 0x14($sp)
/* 0644 */ sw     $zero, 0x10($sp)
/* 0648 */ lw     $t3, 0x0($t2)
/* 064C */ lw     $t9, 0x4($t3)  # gDLL_newlfx[0]
/* 0650 */ jalr   $t9
/* 0654 */ nop
/* 0658 */ lbu    $t4, 0x33($sp)
/* 065C */ lw     $t5, 0x11C($s0)
/* 0660 */ lw     $gp, 0x28($sp)
/* 0664 */ lui    $at, 0x41F0
/* 0668 */ sb     $t4, 0x12($t5)
/* 066C */ lw     $t7, 0x11C($s0)
/* 0670 */ lhu    $t6, 0x30($sp)
/* 0674 */ mtc1   $at, $f18
/* 0678 */ addiu  $t1, $zero, 0x2
/* 067C */ sh     $t6, 0xE($t7)
/* 0680 */ lw     $t0, 0x11C($s0)
/* 0684 */ lbu    $t8, 0x32($sp)
/* 0688 */ sb     $t8, 0x1B($t0)
/* 068C */ lwc1   $f4, 0x114($s0)
/* 0690 */ sb     $t1, 0x110($s0)
/* 0694 */ sub.s  $f8, $f4, $f18
/* 0698 */ b      .L760
/* 069C */ swc1   $f8, 0x114($s0)
.L6A0:
/* 06A0 */ lw     $a0, GOT_D_8008C958($gp)
/* 06A4 */ lwc1   $f16, 0x114($s0)
/* 06A8 */ lui    $at, 0x4270
/* 06AC */ lwc1   $f6, 0x0($a0)
/* 06B0 */ mtc1   $at, $f18
/* 06B4 */ add.s  $f10, $f16, $f6
/* 06B8 */ swc1   $f10, 0x114($s0)
/* 06BC */ lwc1   $f4, 0x114($s0)
/* 06C0 */ c.le.s $f18, $f4
/* 06C4 */ nop
/* 06C8 */ bc1fl  .L764
/* 06CC */ lw     $ra, 0x2C($sp)
/* 06D0 */ lw     $t9, GOT_objAddObjectType($gp)
/* 06D4 */ or     $a0, $s1, $zero
/* 06D8 */ addiu  $a1, $zero, 0x31
/* 06DC */ jalr   $t9
/* 06E0 */ nop
/* 06E4 */ lw     $gp, 0x28($sp)
/* 06E8 */ lui    $at, 0x4270
/* 06EC */ mtc1   $at, $f16
/* 06F0 */ lw     $v0, GOT_bss($gp)
/* 06F4 */ addiu  $t9, $zero, 0x3
/* 06F8 */ addiu  $v0, $v0, %lo(bss_0)
/* 06FC */ lh     $t2, 0x0($v0)
/* 0700 */ addiu  $t3, $t2, -0x1
/* 0704 */ sh     $t3, 0x0($v0)
/* 0708 */ lwc1   $f8, 0x114($s0)
/* 070C */ sb     $t9, 0x110($s0)
/* 0710 */ sub.s  $f6, $f8, $f16
/* 0714 */ b      .L760
/* 0718 */ swc1   $f6, 0x114($s0)
.L71C:
/* 071C */ lw     $a0, GOT_D_8008C958($gp)
/* 0720 */ lwc1   $f10, 0x114($s0)
/* 0724 */ lw     $at, GOT_ro($gp)
/* 0728 */ lwc1   $f4, 0x0($a0)
/* 072C */ add.s  $f18, $f10, $f4
/* 0730 */ swc1   $f18, 0x114($s0)
/* 0734 */ lwc1   $f8, 0x114($s0)
/* 0738 */ lwc1   $f16, %lo(ro_8)($at)
/* 073C */ c.le.s $f16, $f8
/* 0740 */ nop
/* 0744 */ bc1fl  .L764
/* 0748 */ lw     $ra, 0x2C($sp)
/* 074C */ lw     $t9, GOT_objFreeObject($gp)
/* 0750 */ or     $a0, $s1, $zero
/* 0754 */ jalr   $t9
/* 0758 */ nop
/* 075C */ lw     $gp, 0x28($sp)
.L760:
/* 0760 */ lw     $ra, 0x2C($sp)
.L764:
/* 0764 */ lw     $s0, 0x20($sp)
/* 0768 */ lw     $s1, 0x24($sp)
/* 076C */ jr     $ra
/* 0770 */ addiu  $sp, $sp, 0x48

# export 2
glabel MMP_barrel_update
/* 0774 */ sw     $a0, 0x0($sp)
/* 0778 */ jr     $ra
/* 077C */ nop

# export 3
glabel MMP_barrel_print
/* 0780 */ lui    $gp, 0x0
/* 0784 */ ori    $gp, $gp, 0x0
/* 0788 */ nop
/* 078C */ addiu  $sp, $sp, -0x28
/* 0790 */ sw     $ra, 0x24($sp)
/* 0794 */ sw     $gp, 0x20($sp)
/* 0798 */ lb     $t6, 0x3F($sp)
/* 079C */ lw     $v0, 0xB8($a0)
/* 07A0 */ beql   $t6, $zero, .L7D8
/* 07A4 */ lw     $ra, 0x24($sp)
/* 07A8 */ lbu    $t7, 0x110($v0)
/* 07AC */ lw     $t8, 0x38($sp)
/* 07B0 */ lui    $at, 0x3F80
/* 07B4 */ bgtzl  $t7, .L7D8
/* 07B8 */ lw     $ra, 0x24($sp)
/* 07BC */ lw     $t9, GOT_objDrawModel($gp)
/* 07C0 */ mtc1   $at, $f18
/* 07C4 */ sw     $t8, 0x10($sp)
/* 07C8 */ jalr   $t9
/* 07CC */ swc1   $f18, 0x14($sp)
/* 07D0 */ lw     $gp, 0x20($sp)
/* 07D4 */ lw     $ra, 0x24($sp)
.L7D8:
/* 07D8 */ addiu  $sp, $sp, 0x28
/* 07DC */ jr     $ra
/* 07E0 */ nop

# export 4
glabel MMP_barrel_free
/* 07E4 */ lui    $gp, 0x0
/* 07E8 */ ori    $gp, $gp, 0x0
/* 07EC */ nop
/* 07F0 */ addiu  $sp, $sp, -0x48
/* 07F4 */ sw     $s0, 0x20($sp)
/* 07F8 */ or     $s0, $a0, $zero
/* 07FC */ sw     $ra, 0x2C($sp)
/* 0800 */ sw     $gp, 0x28($sp)
/* 0804 */ sw     $s1, 0x24($sp)
/* 0808 */ sw     $a1, 0x4C($sp)
/* 080C */ lw     $t9, GOT_objGetGroup($gp)
/* 0810 */ lw     $s1, 0xB8($s0)
/* 0814 */ addiu  $a0, $zero, 0x31
/* 0818 */ jalr   $t9
/* 081C */ addiu  $a1, $sp, 0x40
/* 0820 */ lw     $t6, 0x40($sp)
/* 0824 */ lw     $gp, 0x28($sp)
/* 0828 */ or     $v1, $zero, $zero
/* 082C */ blez   $t6, .L86C
/* 0830 */ or     $a0, $v0, $zero
.L834:
/* 0834 */ lw     $t7, 0x0($a0)
/* 0838 */ lw     $t8, 0x40($sp)
/* 083C */ bnel   $s0, $t7, .L864
/* 0840 */ addiu  $v1, $v1, 0x1
/* 0844 */ lw     $t9, GOT_objFreeObjectType($gp)
/* 0848 */ or     $a0, $s0, $zero
/* 084C */ addiu  $a1, $zero, 0x31
/* 0850 */ jalr   $t9
/* 0854 */ nop
/* 0858 */ b      .L86C
/* 085C */ lw     $gp, 0x28($sp)
/* 0860 */ addiu  $v1, $v1, 0x1
.L864:
/* 0864 */ bne    $v1, $t8, .L834
/* 0868 */ addiu  $a0, $a0, 0x4
.L86C:
/* 086C */ lbu    $t9, 0x110($s1)
/* 0870 */ addiu  $at, $zero, 0x1
/* 0874 */ bne    $t9, $at, .L8E0
/* 0878 */ nop
/* 087C */ lw     $t1, 0x11C($s1)
/* 0880 */ addiu  $t0, $zero, 0x2
/* 0884 */ lw     $t4, GOT_gDLL_newlfx($gp)
/* 0888 */ sb     $t0, 0x12($t1)
/* 088C */ lw     $t2, 0x11C($s1)
/* 0890 */ or     $a0, $s0, $zero
/* 0894 */ or     $a1, $s0, $zero
/* 0898 */ sh     $zero, 0xE($t2)
/* 089C */ lw     $t3, 0x11C($s1)
/* 08A0 */ or     $a3, $zero, $zero
/* 08A4 */ sb     $zero, 0x1B($t3)
/* 08A8 */ lw     $t4, 0x0($t4)
/* 08AC */ lw     $a2, 0x11C($s1)
/* 08B0 */ sw     $zero, 0x14($sp)
/* 08B4 */ sw     $zero, 0x10($sp)
/* 08B8 */ lw     $t5, 0x0($t4)
/* 08BC */ lw     $t9, 0x4($t5)  # gDLL_newlfx[0]
/* 08C0 */ jalr   $t9
/* 08C4 */ nop
/* 08C8 */ lw     $gp, 0x28($sp)
/* 08CC */ lw     $v0, GOT_bss($gp)
/* 08D0 */ addiu  $v0, $v0, %lo(bss_0)
/* 08D4 */ lh     $t6, 0x0($v0)
/* 08D8 */ addiu  $t7, $t6, -0x1
/* 08DC */ sh     $t7, 0x0($v0)
.L8E0:
/* 08E0 */ lw     $t9, GOT_mmFree($gp)
/* 08E4 */ lw     $a0, 0x11C($s1)
/* 08E8 */ jalr   $t9
/* 08EC */ nop
/* 08F0 */ lw     $gp, 0x28($sp)
/* 08F4 */ lw     $a0, 0x118($s1)
/* 08F8 */ lw     $t9, GOT_dllFree($gp)
/* 08FC */ jalr   $t9
/* 0900 */ nop
/* 0904 */ lw     $gp, 0x28($sp)
/* 0908 */ lw     $ra, 0x2C($sp)
/* 090C */ lw     $s0, 0x20($sp)
/* 0910 */ lw     $s1, 0x24($sp)
/* 0914 */ jr     $ra
/* 0918 */ addiu  $sp, $sp, 0x48

# export 5
glabel MMP_barrel_getModelFlags
/* 091C */ sw     $a0, 0x0($sp)
/* 0920 */ or     $v0, $zero, $zero
/* 0924 */ jr     $ra
/* 0928 */ nop

# export 6
glabel MMP_barrel_getStateSize
/* 092C */ sw     $a0, 0x0($sp)
/* 0930 */ sw     $a1, 0x4($sp)
/* 0934 */ addiu  $v0, $zero, 0x120
/* 0938 */ jr     $ra
/* 093C */ nop

# Sound, explosion (smaller from the fourth barrel at a time), light effect and a large hit radius.
glabel MMP_barrel_explode
/* 0940 */ lui    $gp, 0x0
/* 0944 */ ori    $gp, $gp, 0x0
/* 0948 */ nop
/* 094C */ addiu  $sp, $sp, -0x40
/* 0950 */ lw     $v0, GOT_bss($gp)
/* 0954 */ sw     $s0, 0x28($sp)
/* 0958 */ or     $s0, $a0, $zero
/* 095C */ sw     $ra, 0x34($sp)
/* 0960 */ sw     $gp, 0x30($sp)
/* 0964 */ sw     $s1, 0x2C($sp)
/* 0968 */ sw     $a1, 0x44($sp)
/* 096C */ addiu  $v0, $v0, %lo(bss_0)
/* 0970 */ lw     $t6, GOT_data($gp)
/* 0974 */ lh     $t7, 0x0($v0)
/* 0978 */ lw     $t9, GOT_gDLL_amsfx($gp)
/* 097C */ lw     $s1, 0xB8($s0)
/* 0980 */ lw     $t6, %lo(data_8)($t6)
/* 0984 */ addiu  $t8, $t7, 0x1
/* 0988 */ sh     $t8, 0x0($v0)
/* 098C */ lw     $t9, 0x0($t9)
/* 0990 */ sw     $zero, 0x18($sp)
/* 0994 */ sw     $zero, 0x14($sp)
/* 0998 */ sw     $zero, 0x10($sp)
/* 099C */ sw     $t6, 0x38($sp)
/* 09A0 */ lw     $t0, 0x0($t9)
/* 09A4 */ or     $a0, $s0, $zero
/* 09A8 */ addiu  $a1, $zero, 0x603
/* 09AC */ lw     $t9, 0xC($t0)  # gDLL_amsfx[2]
/* 09B0 */ addiu  $a2, $zero, 0x7F
/* 09B4 */ or     $a3, $zero, $zero
/* 09B8 */ jalr   $t9
/* 09BC */ nop
/* 09C0 */ lw     $gp, 0x30($sp)
/* 09C4 */ addiu  $v0, $sp, 0x38
/* 09C8 */ addiu  $t2, $zero, 0x3
/* 09CC */ lw     $t1, GOT_bss($gp)
/* 09D0 */ addiu  $t3, $zero, 0x5
/* 09D4 */ addiu  $t4, $zero, -0x1
/* 09D8 */ lh     $t1, %lo(bss_0)($t1)
/* 09DC */ addiu  $t7, $zero, 0x5
/* 09E0 */ addiu  $t8, $zero, 0xA
/* 09E4 */ slti   $at, $t1, 0x4
/* 09E8 */ bnez   $at, .LA2C
/* 09EC */ addiu  $t0, $zero, -0x1
/* 09F0 */ sh     $t2, 0x38($sp)
/* 09F4 */ sh     $t3, 0x3A($sp)
/* 09F8 */ sw     $t4, 0x10($sp)
/* 09FC */ sw     $v0, 0x14($sp)
/* 0A00 */ lw     $t5, 0x118($s1)
/* 0A04 */ or     $a0, $s0, $zero
/* 0A08 */ addiu  $a1, $zero, 0x1
/* 0A0C */ lw     $t6, 0x0($t5)
/* 0A10 */ or     $a2, $zero, $zero
/* 0A14 */ addiu  $a3, $zero, 0x2
/* 0A18 */ lw     $t9, 0x4($t6)
/* 0A1C */ jalr   $t9
/* 0A20 */ nop
/* 0A24 */ b      .LA64
/* 0A28 */ lw     $gp, 0x30($sp)
.LA2C:
/* 0A2C */ sh     $t7, 0x38($sp)
/* 0A30 */ sh     $t8, 0x3A($sp)
/* 0A34 */ sw     $t0, 0x10($sp)
/* 0A38 */ sw     $v0, 0x14($sp)
/* 0A3C */ lw     $t1, 0x118($s1)
/* 0A40 */ or     $a0, $s0, $zero
/* 0A44 */ lw     $a1, 0x44($sp)
/* 0A48 */ lw     $t2, 0x0($t1)
/* 0A4C */ or     $a2, $zero, $zero
/* 0A50 */ addiu  $a3, $zero, 0x2
/* 0A54 */ lw     $t9, 0x4($t2)
/* 0A58 */ jalr   $t9
/* 0A5C */ nop
/* 0A60 */ lw     $gp, 0x30($sp)
.LA64:
/* 0A64 */ lw     $t4, 0x11C($s1)
/* 0A68 */ lw     $t5, GOT_gDLL_newlfx($gp)
/* 0A6C */ ori    $t3, $zero, 0xFFFE
/* 0A70 */ sh     $t3, 0x10($t4)
/* 0A74 */ lw     $t5, 0x0($t5)
/* 0A78 */ lw     $a2, 0x11C($s1)
/* 0A7C */ sw     $zero, 0x14($sp)
/* 0A80 */ sw     $zero, 0x10($sp)
/* 0A84 */ lw     $t6, 0x0($t5)
/* 0A88 */ or     $a0, $s0, $zero
/* 0A8C */ or     $a1, $s0, $zero
/* 0A90 */ lw     $t9, 0x4($t6)  # gDLL_newlfx[0]
/* 0A94 */ or     $a3, $zero, $zero
/* 0A98 */ jalr   $t9
/* 0A9C */ nop
/* 0AA0 */ mtc1   $zero, $f4
/* 0AA4 */ lw     $gp, 0x30($sp)
/* 0AA8 */ addiu  $t7, $zero, 0x1
/* 0AAC */ sb     $t7, 0x110($s1)
/* 0AB0 */ swc1   $f4, 0x114($s1)
/* 0AB4 */ lw     $t8, 0x50($s0)
/* 0AB8 */ lw     $t9, GOT_objSetHitRadius($gp)
/* 0ABC */ or     $a0, $s0, $zero
/* 0AC0 */ lbu    $t0, 0x90($t8)
/* 0AC4 */ sll    $t1, $t0, 18
/* 0AC8 */ jalr   $t9
/* 0ACC */ sra    $a1, $t1, 16
/* 0AD0 */ lw     $gp, 0x30($sp)
/* 0AD4 */ or     $a0, $s0, $zero
/* 0AD8 */ addiu  $a1, $zero, 0x5
/* 0ADC */ lw     $t9, GOT_objSetAttack($gp)
/* 0AE0 */ addiu  $a2, $zero, 0x2
/* 0AE4 */ addiu  $a3, $zero, 0x1
/* 0AE8 */ jalr   $t9
/* 0AEC */ nop
/* 0AF0 */ lw     $v0, 0x64($s0)
/* 0AF4 */ lui    $at, 0xFFFD
/* 0AF8 */ ori    $at, $at, 0xFFFF
/* 0AFC */ lw     $t3, 0x30($v0)
/* 0B00 */ lw     $gp, 0x30($sp)
/* 0B04 */ and    $t4, $t3, $at
/* 0B08 */ sw     $t4, 0x30($v0)
/* 0B0C */ lw     $ra, 0x34($sp)
/* 0B10 */ lw     $s0, 0x28($sp)
/* 0B14 */ lw     $s1, 0x2C($sp)
/* 0B18 */ jr     $ra
/* 0B1C */ addiu  $sp, $sp, 0x40

dll_rodata
ro_0:
    .word 0xBDCCCCCD  # -0.1f
ro_4:
    .word 0xBF19999A  # -0.6f
ro_8:
    .word 0x453B8000  # 3000f
    .word 0x00000000

dll_data
data_0:
    .word 0x00000015
    .word 0x00000000
data_8:
    .word 0x0005000A
    .word 0x00000000

dll_bss
bss_0: .space 0x10
